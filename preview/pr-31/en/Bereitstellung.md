# Bereitstellung - PCOR-MII Implementation Guide v1.0.0

## Bereitstellung

**Translated page. Original language: German.**

This page describes **how implementers can consume the PCOR-MII data definitions** — questionnaire definitions, ValueSets, the PRO QuestionnaireResponse profile and the examples.

### What you get

| | |
| :--- | :--- |
| Profiles (structural constraints) | `MII PR PRO QuestionnaireResponse`,`MII PR PRO Questionnaire`(from the MII PRO module) |
| Questionnaire definitions | **25 PCOR-MII questionnaires**(DEM, MHI, OPD-SFK, WAI, GSLTPAQ, EXPECT, IPQ-S, PHQ-D panic block, PROMIS-GH, the five AN instruments, the six UKHD questionnaires, UKHD-EDP, BAASIS, MTSOSD-R59, MHI-NTx, NTx follow-up) — full table:[Questionnaire library](Fragebogen-Bibliothek.md); the PRO instruments of the MII PRO module are referenced |
| ValueSets | frequency, intensity and physical-function response scales plus the local PCOR-MII ValueSets |
| Examples | three example patients,**four visit bundles**and 46 validated`QuestionnaireResponse`s (see[Examples](Beispiele.md)) |

### Ways to get it

#### 1. PCOR-MII container (for mapper development and local testing)

A prebuilt HAPI FHIR server with MII PRO and PCOR-MII preloaded. Best for checking a bundle against `$validate` and pulling definitions ad hoc over the FHIR API.

```
flowchart LR
    PUB[("MII PRO publication")] -->|"mii-pro@2027.0.0-ballot.2"| HAPI
    REPO[("PCOR-MII repo")] -->|"as a package"| HAPI
    HAPI_BASE["hapiproject/hapi:v8.12.0"] --> HAPI["PCOR-MII container<br/>localhost:8097"]
    HAPI -->|"$validate, GET Questionnaire?…"| CLIENT["Implementer"]

    style HAPI fill:#ffe1e1
    style PUB fill:#e1f5ff
    style REPO fill:#e1f5ff

```

```
docker run -p 8097:8080 ghcr.io/bih-cei/pcor-mii-fhir-server:1.0.0   # prebuilt image (linux/amd64)
# or build it yourself:
docker compose -f docker/docker-compose.yml up --build
curl http://localhost:8097/fhir/Questionnaire?_summary=true            # all definitions
curl http://localhost:8097/fhir/Questionnaire?url=…/mii-qst-pro-promis-16   # one specific

```

Details: [docker/README.md](https://github.com/BIH-CEI/PCOR-MII/tree/main/docker)

#### 2. MII PRO package via Simplifier (for build pipelines)

The MII PRO module is published as a FHIR NPM package on Simplifier. Best for integration into SUSHI, IG Publisher and FHIR validator builds.

```
fhir install de.medizininformatikinitiative.kerndatensatz.pros 2027.0.0-ballot.2
# unpacks into ~/.fhir/packages/de.medizininformatikinitiative.kerndatensatz.pros#2027.0.0-ballot.2/

```

Example `sushi-config.yaml`:

```
dependencies:
  de.medizininformatikinitiative.kerndatensatz.pros: 2027.0.0-ballot.2
  hl7.fhir.uv.sdc: 4.0.0

```

PCOR-MII itself is **not** published as a package — anyone who only needs the PCOR-MII definitions should take route 1 or 3.

#### 3. Direct repository access (for scripting and documentation tools)

Clone the repository, run SUSHI, and the FHIR JSON files are in `fsh-generated/resources/`:

```
git clone https://github.com/BIH-CEI/PCOR-MII
cd PCOR-MII && sushi .
ls fsh-generated/resources/

```

Best for ad-hoc lookups, scripts (such as our [extract-qst-translations](https://github.com/BIH-CEI/PCOR-MII/tree/main/scripts)) and CI integrations.

#### 4. The $package operation (for populating someone else's FHIR server)

If a producing server supports FHIR CRMI:

```
GET [producer]/Questionnaire/mii-qst-pro-promis-16/$package

```

returns a transaction-ready bundle with the questionnaire and every referenced ValueSet, CodeSystem and profile, all versioned. The consumer PUTs that onto its own server.

ValueSets come in `compose` form. For PROMIS that is sufficient because the concepts are defined inline. For `$package`, HAPI needs the clinical-reasoning module, which is not enabled out of the box in the PCOR-MII container.

### Version coexistence on recipient servers

On a stock HAPI server, `PUT Questionnaire/promis-29` with a new `Questionnaire.version` **overwrites** the existing entry. An older response referencing `…|2026.3.0` can then no longer be resolved cleanly — only one version coexists per `id`.

For the PCOR-MII pilot this does not matter: one PRO version (2027.0.0-ballot.2) throughout. For a later migration, either put a version suffix in the `id` (for example `promis-29-v2026-4-1`) or run HAPI in multi-version mode. In responses, always carry the version in the reference (`…|2027.0.0-ballot.2`).

This is also why every PCOR-MII response pins its questionnaire version: `QuestionnaireResponse.questionnaire` is the only place where the wording actually shown to the respondent is recorded.

### Pilot data flow, "50 First Patients"

Which questionnaires the pilot exchanges is machine-readable in [Library/pilot-50fp](Library-pilot-50fp.md): the intersection of all use cases, pinned with versions (derivation on the [questionnaire library](Fragebogen-Bibliothek.md#use-cases) page). Senders and receivers load exactly these versions, so every `QuestionnaireResponse.questionnaire` reference resolves unambiguously.

The capture system may sit outside FHIR (REDCap, LimeSurvey, an in-house app) **or** run directly in FHIR (LHC-Forms or similar). FHIR is primarily the **storage and exchange form**:

```
flowchart LR
    subgraph Sites ["Partner sites"]
        direction TB
        SiteA["Site A<br/>REDCap"]
        SiteB["Site B<br/>LimeSurvey"]
        SiteC["Site C<br/>in-house app"]
    end

    Mapper["Mapper / ETL<br/>source → MII PRO bundle"]
    Validator["PCOR-MII container<br/>$validate"]
    FDPG["Recipient<br/>(FDPG / KDS node)"]

    SiteA --> Mapper
    SiteB --> Mapper
    SiteC --> Mapper
    Mapper -->|"FHIR bundle"| Validator
    Validator -->|"0 errors → continue"| Mapper
    Mapper -->|"POST validated bundle"| FDPG

    style SiteA fill:#e1f5ff
    style SiteB fill:#e1f5ff
    style SiteC fill:#e1f5ff
    style Mapper fill:#fff4e1
    style Validator fill:#ffe1e1
    style FDPG fill:#e1ffe1

```

The site exports from its source system, the mapper builds a FHIR bundle, that bundle is validated against the container, and the result is sent to the FDPG or KDS node. Where capture happens directly in FHIR the mapper step falls away; both paths meet at `$validate`.

One step deserves attention when the source is a single large form rather than one form per instrument: the mapper has to **split** it into one `QuestionnaireResponse` per instrument. Each PCOR-MII item carries its dictionary variable in `Questionnaire.item.code`, so that split is a lookup rather than a hand-maintained table — see [ADR-011](Designentscheidungen.md).

