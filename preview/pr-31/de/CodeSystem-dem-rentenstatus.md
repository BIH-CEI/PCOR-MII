# DEM Rentenstatus (Codes) - PCOR-MII Implementation Guide v1.0.0

## CodeSystem: DEM Rentenstatus (Codes) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [DEM Rentenstatus](ValueSet-dem-rentenstatus-vs.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "dem-rentenstatus",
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
  "url" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/dem-rentenstatus",
  "version" : "1.0.0",
  "name" : "DemRentenstatusCS",
  "title" : "DEM Rentenstatus (Codes)",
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
  "description" : "Rentenstatus (GIPS10).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 4,
  "concept" : [{
    "code" : "keine",
    "display" : "Keine Rente"
  },
  {
    "code" : "laufend",
    "display" : "Laufendes Rentenverfahren"
  },
  {
    "code" : "auf-zeit",
    "display" : "Rente auf Zeit"
  },
  {
    "code" : "auf-dauer",
    "display" : "Rente auf Dauer"
  }]
}

```
