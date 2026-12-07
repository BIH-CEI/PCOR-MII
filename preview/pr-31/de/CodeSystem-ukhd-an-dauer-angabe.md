# UKHD-AN Dauer der Essstoerung — Einheit/Angabe-Status (Codes) - PCOR-MII Implementation Guide v1.0.0

## CodeSystem: UKHD-AN Dauer der Essstoerung — Einheit/Angabe-Status (Codes) (Experimentell) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [UKHD-AN Dauer der Essstoerung — Einheit/Angabe-Status](ValueSet-ukhd-an-dauer-angabe-vs.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ukhd-an-dauer-angabe",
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
  "url" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/ukhd-an-dauer-angabe",
  "version" : "1.0.0",
  "name" : "UkhdAnDauerAngabeCS",
  "title" : "UKHD-AN Dauer der Essstoerung — Einheit/Angabe-Status (Codes)",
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
  "description" : "Einheit bzw. Angabe-Status für die Dauer der Essstörung (`AN_biography`): Monate, Jahre oder „weiß ich nicht“. Der Zahlenwert steht im Hilfsitem `AN_biography-wert`.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "1",
    "display" : "seit … Monaten"
  },
  {
    "code" : "2",
    "display" : "seit … Jahren"
  },
  {
    "code" : "3",
    "display" : "weiß ich nicht"
  }]
}

```
