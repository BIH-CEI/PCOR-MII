# MHI Diagnosegruppe (CPCOR) (Codes) - PCOR-MII Implementation Guide v1.0.0

## CodeSystem: MHI Diagnosegruppe (CPCOR) (Codes) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [MHI Diagnosegruppe (CPCOR)](ValueSet-mhi-cpcor-diag-vs.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "mhi-cpcor-diag",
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
  "url" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/mhi-cpcor-diag",
  "version" : "1.0.0",
  "name" : "MhiCpcorDiagCS",
  "title" : "MHI Diagnosegruppe (CPCOR) (Codes)",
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
  "description" : "Diagnosegruppe zur Selbstzuordnung (CPCOR-DIAG).",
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
    "code" : "1",
    "display" : "Essstörung"
  },
  {
    "code" : "2",
    "display" : "Nierenerkrankung"
  },
  {
    "code" : "3",
    "display" : "Nierenspender"
  },
  {
    "code" : "4",
    "display" : "Anhaltende körperliche Beschwerden"
  }]
}

```
