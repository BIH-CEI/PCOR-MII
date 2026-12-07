# DEM Geschlecht (Selbstbeschreibung) - PCOR-MII Implementation Guide v1.0.0

## CodeSystem: DEM Geschlecht (Selbstbeschreibung) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [DEM Geschlecht](ValueSet-dem-geschlecht-vs.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "dem-geschlecht",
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
  "url" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/dem-geschlecht",
  "version" : "1.0.0",
  "name" : "DemGeschlechtCS",
  "title" : "DEM Geschlecht (Selbstbeschreibung)",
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
  "description" : "Selbstbeschriebenes Geschlecht (Q_SEX). HINWEIS: Im MII-Kontext bevorzugt an das MII-Person-Modul (Geschlecht / gender-amtlich-de) angleichen.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 5,
  "concept" : [{
    "code" : "weiblich",
    "display" : "Female",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Weiblich"
    }]
  },
  {
    "code" : "maennlich",
    "display" : "Male",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Männlich"
    }]
  },
  {
    "code" : "nicht-binaer",
    "display" : "Non-binary",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Nicht-binär"
    }]
  },
  {
    "code" : "andere",
    "display" : "Other",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Andere"
    }]
  },
  {
    "code" : "keine-angabe",
    "display" : "Prefer not to say",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Möchte ich nicht sagen"
    }]
  }]
}

```
