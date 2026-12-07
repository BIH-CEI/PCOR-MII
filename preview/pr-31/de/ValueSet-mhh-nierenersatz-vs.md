# NTx-Verlaufsbefragung Nierenersatztherapie vor Transplantation - PCOR-MII Implementation Guide v1.0.0

## ValueSet: NTx-Verlaufsbefragung Nierenersatztherapie vor Transplantation (Experimentell) 

 **References** 

* [NTx-Verlaufsbefragung — Verlaufsanamnese nach Nierentransplantation (MHH)](Questionnaire-NTXVERLAUF.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "mhh-nierenersatz-vs",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-shareablevalueset|2.0.0",
    "http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-publishablevalueset|2.0.0"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-versionAlgorithm",
    "valueCoding" : {
      "system" : "http://hl7.org/fhir/version-algorithm",
      "code" : "semver",
      "display" : "SemVer"
    }
  }],
  "url" : "https://bih-cei.github.io/PCOR-MII/ValueSet/mhh-nierenersatz-vs",
  "version" : "1.0.0",
  "name" : "MhhNierenersatzVS",
  "title" : "NTx-Verlaufsbefragung Nierenersatztherapie vor Transplantation",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-12-07",
  "publisher" : "BIH-CEI",
  "contact" : [{
    "name" : "BIH-CEI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.bihealth.org/"
    }]
  }],
  "description" : "Zuletzt vor der Transplantation durchgeführte Form der Nierenersatztherapie (`MHH_DIAL2`).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/mhh-nierenersatz"
    }]
  }
}

```
