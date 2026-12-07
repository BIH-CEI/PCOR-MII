# PCOR-MII Questionnaire-Katalog - PCOR-MII Implementation Guide v1.0.0

## CodeSystem: PCOR-MII Questionnaire-Katalog 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "pcor-questionnaire-catalogue",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-shareablecodesystem|2.0.0",
    "http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-publishablecodesystem|2.0.0"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-versionAlgorithm",
    "valueCoding" : {
      "system" : "http://hl7.org/fhir/version-algorithm",
      "code" : "semver",
      "display" : "SemVer"
    }
  }],
  "url" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/pcor-questionnaire-catalogue",
  "version" : "1.0.0",
  "name" : "PcorQuestionnaireCatalogueCS",
  "title" : "PCOR-MII Questionnaire-Katalog",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-10-01",
  "publisher" : "BIH-CEI",
  "contact" : [{
    "name" : "BIH-CEI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.bihealth.org/"
    }]
  }],
  "description" : "Ein Code je PCOR-MII-eigenem Questionnaire, für `Questionnaire.code`. Anders als die Canonical, die das **Artefakt** identifiziert, bezeichnet der Katalogcode das **Instrument** — damit mehrere Fassungen desselben Bogens als solche erkennbar sind (ADR-007). Lokal vergeben, weil weder LOINC noch SNOMED CT noch der MII-Questionnaire-Katalog Codes für diese Bögen führen; `Questionnaire.code` ist `0..*`, ein späterer Code wird also ergänzt statt ersetzt (ADR-004).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 25,
  "concept" : [{
    "code" : "dem",
    "display" : "PCOR-MII Demographie (DEM)",
    "definition" : "Sammelbogen aus OECD-, GI-PS- und CPCOR-Einzelitems"
  },
  {
    "code" : "mhi",
    "display" : "PCOR-MII Medical History (MHI)",
    "definition" : "Sammelbogen, mit AN-spezifischen Zusatzitems"
  },
  {
    "code" : "opd-sfk",
    "display" : "OPD-SFK",
    "definition" : "Strukturfragebogen, 12 Items"
  },
  {
    "code" : "wai",
    "display" : "WAI / Work Ability Score",
    "definition" : "3-Item-Kurzfassung (metadata-only)"
  },
  {
    "code" : "gsltpaq",
    "display" : "GSLTPAQ",
    "definition" : "Godin-Shephard Leisure-Time Physical Activity Questionnaire, deutsche Übersetzung aus SOMACROSS 2.0 (UKE)"
  },
  {
    "code" : "promis-gh",
    "display" : "PROMIS-GH",
    "definition" : "PROMIS Global Health, 2-Item-Zuschnitt (Global01, Global02) — Übergangslösung bis zur Aufnahme der 10-Item-Skala ins MII-PRO-Modul"
  },
  {
    "code" : "expect",
    "display" : "EXPECT",
    "definition" : "Drei NRS-Einzelitems zur Verlaufserwartung, kein standardisierter Fragebogen"
  },
  {
    "code" : "ipq-s",
    "display" : "IPQ-S",
    "definition" : "Die offene Ursachenfrage des B-IPQ, Einzelitem"
  },
  {
    "code" : "phq-panik",
    "display" : "PHQ-D Panik-Block",
    "definition" : "Die vier Ja/Nein-Screeningitems 3a–3d des PHQ zu Angst-/Panikattacken (PHQ-D-Block 3); in PCOR-MII gepflegt, weil das MII-PRO-Modul kein Artefakt führt (ADR-012)"
  },
  {
    "code" : "erq-6",
    "display" : "ERQ-6",
    "definition" : "6-Item-Zuschnitt des Emotion Regulation Questionnaire (ERQ-Items 1, 2, 3, 6, 8, 9); nicht der ERQ-S"
  },
  {
    "code" : "ede-q6",
    "display" : "EDE-Q6",
    "definition" : "6-Item-Zuschnitt des Eating Disorder Examination-Questionnaire"
  },
  {
    "code" : "ansocq-2",
    "display" : "ANSOCQ-2",
    "definition" : "2-Item-Zuschnitt des Anorexia Nervosa Stages of Change Questionnaire"
  },
  {
    "code" : "ssuk-2",
    "display" : "SSUK-2",
    "definition" : "2-Item-Zuschnitt der Skalen zur Sozialen Unterstützung bei Krankheit"
  },
  {
    "code" : "ace",
    "display" : "ACE + Zeitangaben",
    "definition" : "Die ersten fünf Fragen des Adverse Childhood Experiences Questionnaire plus die sechs UKHD-Items zur zeitlichen Einordnung (PCOR-MII-Komposit)"
  },
  {
    "code" : "ukhd-pt",
    "display" : "UKHD-PT",
    "definition" : "Vorbehandlung, 2 Items (UKHD-Zusatzitems AN)"
  },
  {
    "code" : "ukhd-anb",
    "display" : "UKHD-ANB",
    "definition" : "Essstörungsanamnese, 2 zusammengesetzte Items (UKHD-Zusatzitems AN)"
  },
  {
    "code" : "ukhd-ct",
    "display" : "UKHD-CT",
    "definition" : "Aktuelle Behandlung, 1 Item (UKHD-Zusatzitems AN)"
  },
  {
    "code" : "ukhd-le",
    "display" : "UKHD-LE",
    "definition" : "Belastende Lebensereignisse, 4 Items (UKHD-Zusatzitems AN)"
  },
  {
    "code" : "ukhd-nd",
    "display" : "UKHD-ND",
    "definition" : "Neue Diagnosen, 3 Items (UKHD-Zusatzitems AN)"
  },
  {
    "code" : "ukhd-d",
    "display" : "UKHD-D",
    "definition" : "Diagnosen bei Aufnahme, 2 Items (UKHD-Zusatzitems AN; Dictionary-Schreibweise UKHD_D)"
  },
  {
    "code" : "ukhd-edp",
    "display" : "UKHD-EDP",
    "definition" : "11 Items zur Essstörungspathologie, vermutlich EDI-2-Zuschnitt (metadata-only)"
  },
  {
    "code" : "baasis",
    "display" : "BAASIS",
    "definition" : "Basel Assessment of Adherence to Immunosuppressive Medications Scale, 10 Variablen (metadata-only, © Universität Basel)"
  },
  {
    "code" : "mtsosd-r59",
    "display" : "MTSOSD-R59",
    "definition" : "Modified Transplant Symptom Occurrence and Symptom Distress Scale, 59 Symptome plus 3 Freitextsymptome, je Auftreten und Belastung (metadata-only, © KU Leuven)"
  },
  {
    "code" : "ntx-verlauf",
    "display" : "NTx-Verlaufsbefragung (MHH)",
    "definition" : "Quartalsweise Verlaufsanamnese nach Nierentransplantation des Standorts Hannover, 18 patient-reported Variablen der Dictionary-Gruppen MHH-DIAL, MHH-PTx-DIAB, MHH-T, MHH-UTI, MHH-Infection, MHH-BP, MHH-Medi und MHH_PTH (Sammelbogen nach MHI-Muster, kein PRO-Instrument); die drei Screening-Items MHH-DON/Tx-DATE/PRIOR-TX liegen im Ergänzungsbogen MHI-NTx"
  },
  {
    "code" : "mhi-ntx",
    "display" : "MHI-NTx — Transplantationsanamnese",
    "definition" : "Ergänzung zum MHI für Empfänger einer Nierentransplantation: Spendeart, Transplantationsdatum, wievielte Spenderniere (Dictionary-Gruppen MHH-DON, MHH-Tx-DATE, MHH-PRIOR-TX; Screening, kein PRO-Instrument)"
  }]
}

```
