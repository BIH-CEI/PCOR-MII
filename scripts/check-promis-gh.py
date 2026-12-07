#!/usr/bin/env python3
"""Definitionspruefung PROMIS-GH gegen die Upstream-GH-10 des MII-PRO-Moduls.

PROMIS-GH ist der 2-Item-Zuschnitt (Global01/Global02) der PROMIS Scale v1.2 -
Global Health, die das MII-PRO-Modul als mii-qst-pro-promis-global-health
fuehrt. Der Zuschnitt darf vom Original nur in den linkIds abweichen
(Entscheidung 2026-12-07: lokale Dictionary-IDs bleiben). Geprueft wird:

  1. derivedFrom pinnt genau die Version der pros-Abhaengigkeit in sushi-config.yaml
  2. genau die Items Global01/Global02 (Global07 bewusst nicht)
  3. je Item: LOINC-Code und deutscher Fragetext wie upstream (promis-global0N)
  4. Antwortskala: Codes und Reihenfolge, deutsche Displays und englische
     Designations wie die answerOptions upstream; Upstream-Gewichte 5..1
  5. Testfaelle (scripts/data/test-cases/promis-gh-cases.json): Antwortcodes
     in der Skala, erwartete Gewichte = Upstream-Gewichte
  6. alle Beispielantworten auf PROMISGH: nur bekannte linkIds, Codes aus der
     Skala, LOINC-Display passend

Voraussetzung: `sushi .` ist gelaufen (liest fsh-generated/resources).
Das Upstream-Paket kommt aus ~/.fhir/packages oder, falls dort nicht
vorhanden, aus der versionierten Publikation des PRO-Moduls.

Aufruf:  python3 scripts/check-promis-gh.py      Exit 1 bei Abweichung
"""
from __future__ import annotations

import glob
import io
import json
import re
import sys
import tarfile
import urllib.request
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
GEN = REPO / "fsh-generated/resources"
PKG = "de.medizininformatikinitiative.kerndatensatz.pros"
PUB = "https://medizininformatik-initiative.github.io/kerndatensatzmodul-proms/{ver}/package.tgz"
UP_ID = "mii-qst-pro-promis-global-health"
LOCAL_URL = "https://bih-cei.github.io/PCOR-MII/Questionnaire/PROMISGH"
LINK_MAP = {"Global01": "promis-global01", "Global02": "promis-global02"}
TRANSLATION = "http://hl7.org/fhir/StructureDefinition/translation"

errors: list[str] = []


def fail(msg: str) -> None:
    errors.append(msg)


def de_of(el: dict | None) -> str | None:
    for ext in (el or {}).get("extension", []):
        if ext.get("url") == TRANSLATION:
            parts = {e["url"]: e.get("valueCode") or e.get("valueString") for e in ext["extension"]}
            if parts.get("lang") == "de":
                return parts.get("content")
    return None


def pros_version() -> str:
    m = re.search(rf"^\s+{re.escape(PKG)}:\s*(\S+)", (REPO / "sushi-config.yaml").read_text(), re.M)
    if not m:
        sys.exit(f"{PKG} nicht in sushi-config.yaml")
    return m.group(1)


def upstream_questionnaire(ver: str) -> dict:
    local = Path.home() / f".fhir/packages/{PKG}#{ver}/package/Questionnaire-{UP_ID}.json"
    if local.exists():
        return json.loads(local.read_text(encoding="utf-8"))
    url = PUB.format(ver=ver)
    with urllib.request.urlopen(url, timeout=60) as r:
        data = r.read()
    with tarfile.open(fileobj=io.BytesIO(data), mode="r:gz") as tf:
        member = tf.getmember(f"package/Questionnaire-{UP_ID}.json")
        doc = json.load(tf.extractfile(member))
    if doc.get("version") not in (None, ver):
        sys.exit(f"Publikation liefert {doc.get('version')}, gepinnt ist {ver}")
    return doc


def walk(items):
    for it in items:
        yield it
        yield from walk(it.get("item", []))


def weight(opt: dict):
    for ext in opt.get("extension", []) + opt.get("valueCoding", {}).get("extension", []):
        if ext["url"].endswith("itemWeight") or ext["url"].endswith("ordinalValue"):
            return ext.get("valueDecimal")
    return None


def main() -> int:
    if not GEN.exists():
        sys.exit("fsh-generated/resources fehlt — erst `sushi .` laufen lassen.")
    ver = pros_version()
    q = json.loads((GEN / "Questionnaire-PROMISGH.json").read_text(encoding="utf-8"))
    vs = json.loads((GEN / "ValueSet-promis-global-skala-5-vs.json").read_text(encoding="utf-8"))
    up = upstream_questionnaire(ver)
    up_items = {i["linkId"]: i for i in walk(up["item"])}

    # 1. derivedFrom
    want = f"https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/Questionnaire/{UP_ID}|{ver}"
    if q.get("derivedFrom") != [want]:
        fail(f"derivedFrom = {q.get('derivedFrom')}, erwartet [{want}]")

    # 2. Itemmenge
    links = [i["linkId"] for i in q["item"]]
    if links != list(LINK_MAP):
        fail(f"Items {links}, erwartet {list(LINK_MAP)}")

    # 4. Skala (einmal, gegen das erste Upstream-Item; die Items teilen die Skala)
    contains = vs["expansion"]["contains"]
    vs_codes = [c["code"] for c in contains]
    vs_de = {c["code"]: c.get("display") for c in contains}
    vs_en = {c["code"]: next((d["value"] for d in c.get("designation", []) if d.get("language") == "en"), None) for c in contains}

    for local_link, up_link in LINK_MAP.items():
        li = next((i for i in q["item"] if i["linkId"] == local_link), None)
        ui = up_items.get(up_link)
        if li is None or ui is None:
            fail(f"{local_link}/{up_link}: Item fehlt lokal oder upstream")
            continue
        # 3. Code und Fragetext
        lc = [(c["system"], c["code"]) for c in li.get("code", [])]
        uc = [(c["system"], c["code"]) for c in ui.get("code", [])]
        if lc != uc:
            fail(f"{local_link}: code {lc} != upstream {uc}")
        if li.get("text") != de_of(ui.get("_text")):
            fail(f"{local_link}: Text „{li.get('text')}“ != upstream de „{de_of(ui.get('_text'))}“")
        # 4. Antwortoptionen
        opts = ui.get("answerOption", [])
        up_codes = [o["valueCoding"]["code"] for o in opts]
        if vs_codes != up_codes:
            fail(f"{local_link}: Skala {vs_codes} != upstream {up_codes}")
        weights = [weight(o) for o in opts]
        if weights != [5, 4, 3, 2, 1]:
            fail(f"{up_link}: Upstream-Gewichte {weights}, erwartet 5..1")
        for o in opts:
            c = o["valueCoding"]
            if vs_de.get(c["code"]) != de_of(c.get("_display")):
                fail(f"{c['code']}: Display „{vs_de.get(c['code'])}“ != upstream de „{de_of(c.get('_display'))}“")
            if vs_en.get(c["code"]) != c.get("display"):
                fail(f"{c['code']}: en-Designation „{vs_en.get(c['code'])}“ != upstream „{c.get('display')}“")

    up_weight = {o["valueCoding"]["code"]: weight(o) for o in up_items["promis-global01"].get("answerOption", [])}

    # 5. Testfaelle
    cases = json.loads((REPO / "scripts/data/test-cases/promis-gh-cases.json").read_text(encoding="utf-8"))
    for c in cases["cases"]:
        for link, code in c["answers"].items():
            if link not in LINK_MAP:
                fail(f"Fall {c['id']}: unbekannte linkId {link}")
            if code not in vs_codes:
                fail(f"Fall {c['id']}: {code} nicht in der Skala")
            elif up_weight.get(code) != c["expectedWeight"].get(link):
                fail(f"Fall {c['id']}/{link}: erwartetes Gewicht {c['expectedWeight'].get(link)} != upstream {up_weight.get(code)}")

    # 6. Beispielantworten
    n = 0
    for f in sorted(glob.glob(str(GEN / "QuestionnaireResponse-*.json"))):
        qr = json.loads(Path(f).read_text(encoding="utf-8"))
        if qr.get("questionnaire", "").split("|")[0] != LOCAL_URL:
            continue
        n += 1
        for it in qr.get("item", []):
            if it["linkId"] not in LINK_MAP:
                fail(f"{qr['id']}: unbekannte linkId {it['linkId']}")
            for a in it.get("answer", []):
                vc = a.get("valueCoding", {})
                if vc.get("code") not in vs_codes:
                    fail(f"{qr['id']}/{it['linkId']}: {vc.get('code')} nicht in der Skala")
                elif vc.get("display") not in (None, vs_en[vc["code"]], vs_de[vc["code"]]):
                    fail(f"{qr['id']}/{it['linkId']}: Display „{vc.get('display')}“ passt nicht zu {vc['code']}")
    if n == 0:
        fail("keine Beispielantwort auf PROMISGH gefunden")

    if errors:
        print(f"PROMIS-GH gegen {UP_ID}|{ver}: {len(errors)} Abweichung(en)", file=sys.stderr)
        for e in errors:
            print("  - " + e, file=sys.stderr)
        return 1
    print(f"PROMIS-GH gegen {UP_ID}|{ver}: ok ({len(LINK_MAP)} Items, {len(vs_codes)} Antwortstufen, "
          f"{len(cases['cases'])} Testfälle, {n} Beispielantworten)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
