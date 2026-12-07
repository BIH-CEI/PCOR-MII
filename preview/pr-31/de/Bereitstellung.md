# Bereitstellung - PCOR-MII Implementation Guide v1.0.0

## Bereitstellung

Diese Seite beschreibt, **wie Implementierer die PCOR-MII Datendefinitionen konsumieren können** — Questionnaire-Definitionen, ValueSets, das PRO-QR-Profil und Beispiele.

### Was du bekommst

| | |
| :--- | :--- |
| Profile (Struktur-Constraints) | `MII PR PRO QuestionnaireResponse`,`MII PR PRO Questionnaire`(aus dem MII PRO-Modul) |
| Questionnaire-Definitionen | **25 PCOR-MII-eigene Bögen**(DEM, MHI, OPD-SFK, WAI, GSLTPAQ, EXPECT, IPQ-S, PHQ-D Panik-Block, PROMIS-GH, die fünf AN-Instrumente, die sechs UKHD-Zusatzbögen, UKHD-EDP, BAASIS, MTSOSD-R59, MHI-NTx, NTx-Verlaufsbefragung) — vollständige Tabelle:[Fragebogen-Bibliothek](Fragebogen-Bibliothek.md); die Upstream-Bögen (PHQ, GAD-7, PROMIS, …) kommen aus dem MII-PRO-Paket |
| Terminologie | lokale CodeSystems/ValueSets je Antwortskala,[`pcor-item-dictionary`](CodeSystem-pcor-item-dictionary.md),[`pcor-questionnaire-catalogue`](CodeSystem-pcor-questionnaire-catalogue.md),[`pcor-score-catalogue`](CodeSystem-pcor-score-catalogue.md) |
| Beispiele | drei Beispielpatient:innen,**vier Termin-Bundles**und 46 validierte`QuestionnaireResponse`s (siehe[Beispiele](Beispiele.md)) |
| Scores | [PROPr-ObservationDefinition](ObservationDefinition-PcorObsDefProprUtility.md) |

### Wege, das zu bekommen

#### 1. PCOR-MII Container (für Mapper-Entwicklung, lokales Testen)

Vorgebauter HAPI FHIR Server mit MII PRO + PCOR-MII pre-loaded. Best für: Bundle gegen `$validate` prüfen, Definitionen ad-hoc per FHIR-API ziehen.

```
flowchart LR
    PUB[("MII-PRO-Publikation")] -->|"mii-pro@2027.0.0-ballot.2"| HAPI
    REPO[("PCOR-MII Repo")] -->|"als Package"| HAPI
    HAPI_BASE["hapiproject/hapi:v8.12.0"] --> HAPI["PCOR-MII Container<br/>localhost:8097"]
    HAPI -->|"$validate, GET Questionnaire?…"| CLIENT["Implementierer"]

    style HAPI fill:#ffe1e1
    style PUB fill:#e1f5ff
    style REPO fill:#e1f5ff

```

```
docker run -p 8097:8080 ghcr.io/bih-cei/pcor-mii-fhir-server:1.0.0   # fertiges Image (linux/amd64)
# oder selbst bauen:
docker compose -f docker/docker-compose.yml up --build
curl http://localhost:8097/fhir/Questionnaire?_summary=true            # alle Definitionen
curl http://localhost:8097/fhir/Questionnaire?url=…/mii-qst-pro-promis-16   # gezielt

```

Details: [docker/README.md](https://github.com/BIH-CEI/PCOR-MII/tree/main/docker)

#### 2. MII PRO Package via Simplifier (für Build-Pipelines)

Das MII PRO-Modul liegt als FHIR-NPM-Package auf Simplifier. Best für: Integration in SUSHI/IG Publisher/FHIR Validator-Builds.

```
fhir install de.medizininformatikinitiative.kerndatensatz.pros 2027.0.0-ballot.2
# entpackt nach ~/.fhir/packages/de.medizininformatikinitiative.kerndatensatz.pros#2027.0.0-ballot.2/

```

Beispiel `sushi-config.yaml`:

```
dependencies:
  de.medizininformatikinitiative.kerndatensatz.pros: 2027.0.0-ballot.2
  hl7.fhir.uv.sdc: 4.0.0

```

PCOR-MII selbst liegt in **keinem Package-Register**; das Package jeder Veröffentlichung gibt es als `package.tgz` auf dem IG (`https://bih-cei.github.io/PCOR-MII/package.tgz`) (entpacken nach `~/.fhir/packages/pcor-mii#<version>/package/`). Das MII-PRO-Modul erscheint nach jedem Release zuerst als versioniertes `package.tgz` seiner [formalen Publikation](https://medizininformatik-initiative.github.io/kerndatensatzmodul-proms/2027.0.0-ballot.2/package.tgz) und danach in den Registern; 2027.0.0-ballot.2 liegt inzwischen auf packages.fhir.org und auf dem HL7-Register packages2.fhir.org. Fehlt eine gepinnte Version noch in den Registern, holt die CI dieses IG sie aus der versionierten Publikation — so bleibt der Build unabhängig von Simplifier.

#### 3. Direkter Repo-Zugriff (für Scripting, Doku-Tools)

Repo klonen, SUSHI laufen lassen, FHIR JSONs sind in `fsh-generated/resources/`:

```
git clone https://github.com/BIH-CEI/PCOR-MII
cd PCOR-MII && sushi .
ls fsh-generated/resources/

```

Best für: ad-hoc Lookup, Skripte (wie unser [extract-qst-translations](https://github.com/BIH-CEI/PCOR-MII/tree/main/scripts)), CI-Integrationen.

#### 4. $package-Operation (für Bestückung eines fremden FHIR-Servers)

Wenn ein Producer-Server FHIR Crmi unterstützt:

```
GET [producer]/Questionnaire/mii-qst-pro-promis-16/$package

```

liefert ein transaction-fertiges Bundle mit dem Questionnaire + allen referenzierten ValueSets/CodeSystems/Profilen, versioniert. Konsument PUTet das auf seinen eigenen Server.

ValueSets kommen im `compose`-Format. Für PROMIS reicht das, weil die Konzepte inline definiert sind. HAPI braucht für `$package` das Clinical-Reasoning-Modul (im PCOR-MII Container nicht out-of-the-box).

### Versions-Koexistenz auf Empfänger-Servern

Auf Standard-HAPI: `PUT Questionnaire/promis-29` mit neuer `Questionnaire.version` **überschreibt** den existierenden Eintrag. Eine ältere QR mit `…|2026.3.0`-Referenz ist danach nicht mehr sauber resolvbar — pro `id` koexistiert nur eine Version.

Für den PCOR-MII Pilot ist das egal: eine PRO-Version (2027.0.0-ballot.2) durchgehend. Bei späterer Migration: Versions-Suffix in der `id` (z.B. `promis-29-v2026-4-1`) oder HAPI mit Multi-Version-Mode. In QR-Referenzen die Version immer mitführen (`…|2027.0.0-ballot.2`).

### Pilot-Datenfluss "50 First Patients"

Welche Bögen der Pilot austauscht, steht maschinenlesbar in [Library/pilot-50fp](Library-pilot-50fp.md): die Schnittmenge aller Use Cases, versioniert gepinnt (Herleitung auf der [Fragebogen-Bibliothek](Fragebogen-Bibliothek.md#use-cases)). Sender und Empfänger laden genau diese Versionen; damit löst jede `QuestionnaireResponse.questionnaire`-Referenz eindeutig auf.

Das Erfassungs-System kann außerhalb FHIR liegen (REDCap, LimeSurvey, eigene App) **oder** direkt in FHIR (LHC-Forms o.ä.). FHIR ist primär die **Ablage- und Austausch-Form**:

```
flowchart LR
    subgraph Sites ["Partner-Sites"]
        direction TB
        SiteA["Site A<br/>REDCap"]
        SiteB["Site B<br/>LimeSurvey"]
        SiteC["Site C<br/>eigene App"]
    end

    Mapper["Mapper / ETL<br/>Quelle → MII PRO Bundle"]
    Validator["PCOR-MII Container<br/>$validate"]
    FDPG["Empfänger<br/>(FDPG / KDS-Knoten)"]

    SiteA --> Mapper
    SiteB --> Mapper
    SiteC --> Mapper
    Mapper -->|"FHIR-Bundle"| Validator
    Validator -->|"0 errors → weiter"| Mapper
    Mapper -->|"POST validiertes Bundle"| FDPG

    style SiteA fill:#e1f5ff
    style SiteB fill:#e1f5ff
    style SiteC fill:#e1f5ff
    style Mapper fill:#fff4e1
    style Validator fill:#ffe1e1
    style FDPG fill:#e1ffe1

```

Site exportiert aus Quell-System → Mapper baut FHIR-Bundle → gegen Container validieren → ans FDPG/KDS senden. Bei Direkt-in-FHIR-Erfassung entfällt der Mapper-Schritt; beide Pfade treffen sich bei `$validate`.

