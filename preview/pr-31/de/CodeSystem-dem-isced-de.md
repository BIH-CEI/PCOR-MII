# DEM Bildungsabschluss (ISCED-2011/KMK) - PCOR-MII Implementation Guide v1.0.0

## CodeSystem: DEM Bildungsabschluss (ISCED-2011/KMK) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [DEM Bildungsabschluss (ISCED)](ValueSet-dem-isced-vs.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "dem-isced-de",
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
  "url" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/dem-isced-de",
  "version" : "1.0.0",
  "name" : "DemIscedCS",
  "title" : "DEM Bildungsabschluss (ISCED-2011/KMK)",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-12-07",
  "publisher" : "BIH-CEI",
  "contact" : [{
    "name" : "BIH-CEI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.bihealth.org/"
    }]
  }],
  "description" : "Höchster Bildungsabschluss nach ISCED-2011 / KMK-Systematik (Q_ISCED).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 7,
  "concept" : [{
    "code" : "primar",
    "display" : "Primarstufe (inkl. 4-6 Jahre Grund- o. Förderschule)"
  },
  {
    "code" : "sek1",
    "display" : "Sekundarstufe I (inkl. Hauptschule, Realschule, Gymnasium, Gesamtschule)"
  },
  {
    "code" : "sek2",
    "display" : "Sekundarstufe II (inkl. gymnasiale Oberstufe, (Berufliches) Gymnasium, Berufsschule und Betrieb, Berufsfachschule, Fachoberschule)"
  },
  {
    "code" : "post-sek",
    "display" : "Post-sekundäre, nicht-tertiäre Ausbildungen (inkl. einjährige Fachoberschule, zweijährige Berufsoberschule/Technische Oberschule, Kolleg, Abendgymnasium)"
  },
  {
    "code" : "bachelor",
    "display" : "Bachelor oder berufsqualifizierender Studienabschluss (inkl. Berufsakademie, Abschluss einer beruflichen Aufstiegsfortbildung, Geprüfte:r Berufsspezialist:in)"
  },
  {
    "code" : "master",
    "display" : "Master oder äquivalent (inkl. Diplom, staatl./kirchl. Prüfung)"
  },
  {
    "code" : "promotion",
    "display" : "Promotion oder äquivalent"
  }]
}

```
