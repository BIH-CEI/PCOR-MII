# DEM Leichtigkeit Unterstützung (6-stufig) (Codes) - PCOR-MII Implementation Guide v1.0.0

## CodeSystem: DEM Leichtigkeit Unterstützung (6-stufig) (Codes) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [DEM Leichtigkeit Unterstützung (6-stufig)](ValueSet-dem-leichtigkeit-6-vs.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "dem-leichtigkeit-6",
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
  "url" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/dem-leichtigkeit-6",
  "version" : "1.0.0",
  "name" : "DemLeichtigkeit6CS",
  "title" : "DEM Leichtigkeit Unterstützung (6-stufig) (Codes)",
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
  "description" : "Skala zur erlebten Leichtigkeit, Unterstützung zu erhalten (WHODIS1/WHODIS2).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 6,
  "concept" : [{
    "code" : "sehr-einfach",
    "display" : "Very easy",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Sehr einfach"
    }]
  },
  {
    "code" : "einfach",
    "display" : "Easy",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Einfach"
    }]
  },
  {
    "code" : "weder-noch",
    "display" : "Neither easy nor difficult",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Weder einfach noch schwierig"
    }]
  },
  {
    "code" : "schwierig",
    "display" : "Difficult",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Schwierig"
    }]
  },
  {
    "code" : "sehr-schwierig",
    "display" : "Very difficult",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Sehr schwierig"
    }]
  },
  {
    "code" : "nicht-zutreffend",
    "display" : "Not applicable",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Nicht zutreffend"
    }]
  }]
}

```
