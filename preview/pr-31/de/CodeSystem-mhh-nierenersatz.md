# NTx-Verlaufsbefragung Nierenersatztherapie vor Transplantation (Codes) - PCOR-MII Implementation Guide v1.0.0

## CodeSystem: NTx-Verlaufsbefragung Nierenersatztherapie vor Transplantation (Codes) (Experimentell) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [NTx-Verlaufsbefragung Nierenersatztherapie vor Transplantation](ValueSet-mhh-nierenersatz-vs.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "mhh-nierenersatz",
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
  "url" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/mhh-nierenersatz",
  "version" : "1.0.0",
  "name" : "MhhNierenersatzCS",
  "title" : "NTx-Verlaufsbefragung Nierenersatztherapie vor Transplantation (Codes)",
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
  "description" : "Zuletzt vor der Transplantation durchgeführte Form der Nierenersatztherapie (`MHH_DIAL2`). Nominal, Dictionary-Codes 1–4; Option 4 = präemptive Transplantation ohne vorherige Dialyse.",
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
    "display" : "Heim-Hämodialyse (Dialyse zu Hause)"
  },
  {
    "code" : "2",
    "display" : "Bauchfelldialyse"
  },
  {
    "code" : "3",
    "display" : "Hämodialyse in der Dialysepraxis"
  },
  {
    "code" : "4",
    "display" : "Ich war vor Transplantation nicht dialysepflichtig (nur bei präemptiver Lebendspende)"
  }]
}

```
