# DEM Häufigkeit (5-stufig) (Codes) - PCOR-MII Implementation Guide v1.0.0

## CodeSystem: DEM Häufigkeit (5-stufig) (Codes) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [DEM Häufigkeit (5-stufig)](ValueSet-dem-haeufigkeit-5-vs.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "dem-haeufigkeit-5",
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
  "url" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/dem-haeufigkeit-5",
  "version" : "1.0.0",
  "name" : "DemHaeufigkeit5CS",
  "title" : "DEM Häufigkeit (5-stufig) (Codes)",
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
  "description" : "5-stufige Häufigkeitsskala für finanzielle Sorgen (MONMEAL/MONRENT/MONBILLS). Quelle: Commonwealth Fund 2017.",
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
    "code" : "staendig",
    "display" : "Always",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Ständig"
    }]
  },
  {
    "code" : "meistens",
    "display" : "Often",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Meistens"
    }]
  },
  {
    "code" : "manchmal",
    "display" : "Sometimes",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Manchmal"
    }]
  },
  {
    "code" : "selten",
    "display" : "Rarely",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Selten"
    }]
  },
  {
    "code" : "nie",
    "display" : "Never",
    "designation" : [{
      "language" : "de-DE",
      "value" : "Nie"
    }]
  }]
}

```
