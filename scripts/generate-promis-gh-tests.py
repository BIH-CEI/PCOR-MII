#!/usr/bin/env python3
"""Erzeugt die PROMIS-GH-Testartefakte aus der Fall-Datei.

Quelle:  scripts/data/test-cases/promis-gh-cases.json
Ziel:    input/fsh/Tests/PROMIS-GH-Tests.fsh
         - je Fall eine QuestionnaireResponse promis-gh-<id> (Usage #example,
           vom IG Publisher bei jedem Build gegen den Bogen validiert)
         - den TestScript promis-gh: je Fall $validate ohne Fehler + create

Muster wie im MII-PRO-Modul (scripts/generate-promis29-testscripts.py):
eine Fall-Datei, daraus generiert, nie von Hand editieren.

Aufruf:
    python3 scripts/generate-promis-gh-tests.py          # schreibt die FSH-Datei
    python3 scripts/generate-promis-gh-tests.py --check  # Exit 1, wenn die Datei veraltet ist (CI)
"""
import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
CASES = REPO / "scripts/data/test-cases/promis-gh-cases.json"
OUT = REPO / "input/fsh/Tests/PROMIS-GH-Tests.fsh"

# LOINC-Displays der Antwortskala (Answerlist LL4280-5), wie in den uebrigen
# Beispielen mit LOINC-Antwortcodes. check-promis-gh.py prueft sie gegen die
# englischen Designations der ValueSet-Expansion und gegen das Upstream-GH-10.
DISPLAY = {
    "LA9206-9": "Excellent",
    "LA13913-1": "Very Good",
    "LA8967-7": "Good",
    "LA8968-5": "Fair",
    "LA8969-3": "Poor",
}
QR_PROFILE = "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-pr-pro-questionnaire-response"


def render(doc: dict) -> str:
    out = [
        "// ═══════════════════════════════════════════════════════════════════",
        "// GENERIERT aus scripts/data/test-cases/promis-gh-cases.json durch",
        "// scripts/generate-promis-gh-tests.py — NICHT von Hand editieren.",
        "// Faelle aendern = Fall-Datei aendern und neu generieren.",
        "// ═══════════════════════════════════════════════════════════════════",
        "",
    ]
    for c in doc["cases"]:
        out += [
            f"Instance: promis-gh-{c['id']}",
            "InstanceOf: QuestionnaireResponse",
            "Usage: #example",
            f"Title: \"PROMIS-GH Testfall — {c['title']}\"",
            f"Description: \"Fixture des TestScripts promis-gh. {c['description']}\"",
            f"* meta.profile = \"{QR_PROFILE}\"",
            "* language = #de-DE",
            f"* insert QuestionnaireRef({doc['questionnaire']})",
            "* status = #completed",
            f"* subject = Reference({doc['patient']})",
            f"* authored = \"{doc['authored']}\"",
        ]
        for link, code in c["answers"].items():
            out += [
                "* item[+]",
                f"  * linkId = \"{link}\"",
                f"  * answer.valueCoding = $LOINC#{code} \"{DISPLAY[code]}\"",
            ]
        out.append("")

    out += [
        "Instance: promis-gh",
        "InstanceOf: TestScript",
        "Usage: #definition",
        "Title: \"PROMIS-GH — Validierung und Persistenz\"",
        "Description: \"Je Testfall: QuestionnaireResponse serverseitig validieren ($validate, keine Fehler) und anlegen. Die Fixtures sind die IG-Beispiele promis-gh-*. Voraussetzung am Ziel: der Questionnaire PROMISGH samt ValueSet ist geladen. Muster wie die TestScripts des MII-PRO-Moduls.\"",
        "* url = \"https://bih-cei.github.io/PCOR-MII/TestScript/promis-gh\"",
        "* insert InstanceVersion  // ohne artifact-versionAlgorithm: die Extension ist an TestScript nicht erlaubt",
        "* name = \"PROMISGHTestScript\"",
        "* status = #draft",
        "* experimental = true",
        "* publisher = \"BIH-CEI\"",
        "* metadata.capability[+].required = true",
        "* metadata.capability[=].validated = false",
        "* metadata.capability[=].description = \"FHIR R4 Server, PROMISGH-Questionnaire geladen\"",
        "* metadata.capability[=].capabilities = \"http://hl7.org/fhir/CapabilityStatement/base\"",
    ]
    for c in doc["cases"]:
        out += [
            f"* fixture[+].id = \"qr-{c['id']}\"",
            "* fixture[=].autocreate = false",
            "* fixture[=].autodelete = false",
            f"* fixture[=].resource = Reference(QuestionnaireResponse/promis-gh-{c['id']})",
        ]
    for c in doc["cases"]:
        fid = f"qr-{c['id']}"
        out += [
            f"* test[+].name = \"case-{c['id']}\"",
            f"* test[=].description = \"{c['description']}\"",
            "* test[=].action[+].operation.method = #post",
            "* test[=].action[=].operation.url = \"/QuestionnaireResponse/$validate\"",
            f"* test[=].action[=].operation.sourceId = \"{fid}\"",
            "* test[=].action[=].operation.encodeRequestUrl = true",
            "* test[=].action[+].assert.description = \"keine Validierungsfehler\"",
            "* test[=].action[=].assert.expression = \"OperationOutcome.issue.where(severity = 'error')\"",
            "* test[=].action[=].assert.operator = #empty",
            "* test[=].action[=].assert.warningOnly = false",
            "* test[=].action[+].operation.type = http://terminology.hl7.org/CodeSystem/testscript-operation-codes#create",
            "* test[=].action[=].operation.resource = #QuestionnaireResponse",
            f"* test[=].action[=].operation.sourceId = \"{fid}\"",
            "* test[=].action[=].operation.encodeRequestUrl = true",
            "* test[=].action[+].assert.description = \"angelegt\"",
            "* test[=].action[=].assert.response = #created",
            "* test[=].action[=].assert.warningOnly = false",
        ]
    return "\n".join(out) + "\n"


def main() -> int:
    text = render(json.loads(CASES.read_text(encoding="utf-8")))
    if "--check" in sys.argv:
        if not OUT.exists() or OUT.read_text(encoding="utf-8") != text:
            print(f"{OUT.relative_to(REPO)} ist veraltet — scripts/generate-promis-gh-tests.py laufen lassen.", file=sys.stderr)
            return 1
        print(f"{OUT.relative_to(REPO)} ist aktuell.")
        return 0
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(text, encoding="utf-8")
    print(f"geschrieben: {OUT.relative_to(REPO)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
