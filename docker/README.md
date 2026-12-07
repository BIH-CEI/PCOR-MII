# PCOR-MII FHIR Server (Docker)

Pre-built HAPI FHIR Server mit **MII PRO-Modul 2027.0.0-ballot.2** und **PCOR-MII** vorinstalliert. Kein Cold-Start, kein Online-Package-Download zur Laufzeit.

## Quick Start

Fertiges Image (nur `linux/amd64`; auf Apple Silicon mit `--platform linux/amd64`):

```bash
docker run -p 8097:8080 ghcr.io/bih-cei/pcor-mii-fhir-server:1.0.0
```

Selbst bauen:

```bash
cd docker/
docker compose up --build
```

Dann erreichbar unter:
- **Web UI**: <http://localhost:8097/>
- **FHIR API**: <http://localhost:8097/fhir>
- **CapabilityStatement**: <http://localhost:8097/fhir/metadata>

## Was ist drin?

| Package | Version | Quelle |
|---------|---------|--------|
| `de.medizininformatikinitiative.kerndatensatz.pros` | 2027.0.0-ballot.2 | versionierte Publikation des Moduls (Build-Time-Download) |
| `hl7.fhir.uv.sdc` | 4.0.0 | über MII PRO als Dependency |
| `pcor-mii` | 1.0.0 | aus diesem Repo (FSH → SUSHI → in den Container) |

Konkrete Ressourcen ad-hoc anzeigen:
- `GET /fhir/Questionnaire?_summary=true` — alle Questionnaires
- `GET /fhir/Questionnaire?url=https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/Questionnaire/mii-qst-pro-promis-16` — direkter Canonical-Lookup
- `GET /fhir/ValueSet/mii-vs-pro-promis-frequency-response-scale/$expand` — VS expandieren

## Image-Build (CI)

Bei jedem Push auf `main` wird das Image gebaut und nach GitHub Container Registry gepushed:
- `ghcr.io/bih-cei/pcor-mii-fhir-server:latest` (main)
- `ghcr.io/bih-cei/pcor-mii-fhir-server:vX.Y.Z` (bei Tags)
- `ghcr.io/bih-cei/pcor-mii-fhir-server:main-<sha>` (jeder main-Commit)

## Tests

Dieselben Prüfungen laufen in der CI (Smoke-Test im PR) und lokal: `scripts/container-checks.sh [BASE_URL]` prüft einen laufenden Container — erreichbar, PRO- und PCOR-MII-Questionnaires geladen, Suche funktioniert, alle eigenen Beispielantworten per `$validate` ohne Fehler, eine Negativprobe wird abgelehnt.

Lokal ohne Image-Build (z. B. wenn Docker Hub hängt): `scripts/container-local.sh` baut die Pakete auf dem Host wie das `Dockerfile`, mountet sie in das HAPI-Basis-Image, startet es auf Port 8097 und ruft die Prüfungen auf; mit `--keep` bleibt der Server danach laufen.

## Validierung gegen den laufenden Server

```bash
curl -X POST http://localhost:8097/fhir/QuestionnaireResponse/\$validate \
  -H "Content-Type: application/fhir+json" \
  -d @../input/examples/QuestionnaireResponse-pcor-mii-exa-promis-16-response.json
```

Erwartet: `OperationOutcome` mit issue-severity `information` (alle drei PCOR-MII QR-Beispiele validieren clean gegen das PRO-QR-Profil).

## Anpassen / Erweitern

### MII PRO Version bumpen

`MII_PRO_VERSION` im `Dockerfile` (bzw. `args` in `docker-compose.yml`) **und** `version` unter `implementationguides.mii-pro` in `application.yaml` setzen, dann neu builden. Beide Stellen müssen übereinstimmen.

### HAPI-Konfig

`application.yaml` editieren. Konfigurations-Optionen siehe [HAPI FHIR Starter Reference](https://github.com/hapifhir/hapi-fhir-jpaserver-starter).

### Persistenz statt H2

In `application.yaml` einen Postgres/MySQL-Datasource-Block ergänzen und entsprechenden Service in `docker-compose.yml` aufnehmen.

## Limitations

- **Nur Ressourcen mit `status = active`** — HAPI übernimmt aus Paketen keine `draft`-Ressourcen. Seit 1.0.0 sind alle PCOR-MII-Questionnaires `active`; vom MII-PRO-Modul fehlen die dort noch als `draft` geführten Bögen (z. B. die vollständige PROMIS Global Health).
- **Kein Terminologieserver** — LOINC- und SNOMED-Codes werden nicht gegen das Codesystem geprüft (Warnung „codeSystem … is not supported“); Codes aus den Antwortoptionen der Questionnaires und aus den eigenen CodeSystems schon.

- **Kein Auth** — Pilot-Setup. Für produktive Daten muss mindestens HTTPS + Basic Auth oder OIDC ergänzt werden.
- **H2 in-memory DB** — Restarts löschen alle Daten. Für Persistence externe DB anbinden.
- **Single-Version-Lookup** — siehe [Bereitstellung](../input/pagecontent/Bereitstellung.md) für die Diskussion zu Multi-Version-Canonical-Resolution.

## Lizenzierung & Attribution

Der Container packt mehrere Inhaltsschichten mit unterschiedlichen Lizenzen zusammen:

| Inhalt | Lizenz | Hinweis |
|--------|--------|---------|
| HAPI FHIR (Base-Image) | Apache 2.0 | Quelle: [hapiproject/hapi](https://hub.docker.com/r/hapiproject/hapi) |
| MII PRO-Modul (Profile, Definitionen, Beispiele) | CC-BY 4.0 | Attribution erfüllt durch [IG-Dokumentation](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.pros/2026.4.1) |
| PROMIS-Items (Wordings) | PHO Lizenz | Re-Distribution erlaubt, aber **Nutzung registrationspflichtig** über PROMIS National Center Deutschland (CPCOR Charité). [Lizenz-Details + CPCOR-Kontakt](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.pros/2026.4.1) |
| Offizielle deutsche PROMIS-Übersetzungen | PCOR-MII Kuration | bereitgestellt durch [PROMIS National Center Deutschland (CPCOR Charité)](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.pros/2026.4.1), Leitung Felix Fischer |
| LOINC Codes | LOINC License | Free for use, Quelle: [Regenstrief Institute](https://loinc.org) |
| PCOR-MII Implementation Guide | CC-BY 4.0 | Quelle: [BIH-CEI/PCOR-MII](https://github.com/BIH-CEI/PCOR-MII) |

Die `meta.copyright`-Felder und das 4-Schichten Copyright-RuleSet (`PROMIS_Copyright_DE`) sind in allen ausgelieferten PROMIS-Resources eingebettet — Attribution erfolgt also automatisch durch FHIR-konformes Resource-Handling.

**Vor produktivem Einsatz mit echten Daten**:

1. PROMIS-Nutzungs-Anfrage beim [PROMIS National Center DE](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.pros/2026.4.1) stellen
2. Wenn Container public deployed: README-Hinweis zur Lizenzkette + Attribution sichtbar machen

## Verhältnis zu fhir-sdc-questionnaire-service

[BIH-CEI/fhir-sdc-questionnaire-service](https://github.com/BIH-CEI/fhir-sdc-questionnaire-service) bietet eine parallele HAPI-Image-Variante mit MII PRO (aktuell 2026.3.0). Wir haben uns hier bewusst für einen **eigenständigen Build von HAPI-Base** entschieden, um:

- die MII PRO Version unabhängig pinnen zu können (2027.0.0-ballot.2)
- PCOR-MII direkt aus dem gleichen Repo ohne externe Package-Veröffentlichung mit reinzuziehen
- Spec, IG-Doku und Deployable im gleichen Commit zu halten
