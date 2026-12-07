# MHI Anorexia-nervosa-Subtyp (Codes) - PCOR-MII Implementation Guide v1.0.0

## CodeSystem: MHI Anorexia-nervosa-Subtyp (Codes) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [MHI Anorexia-nervosa-Subtyp](ValueSet-mhi-an-subtyp-vs.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "mhi-an-subtyp",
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
  "url" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/mhi-an-subtyp",
  "version" : "1.0.0",
  "name" : "MhiAnSubtypCS",
  "title" : "MHI Anorexia-nervosa-Subtyp (Codes)",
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
  "description" : "Subtyp der Anorexia nervosa (AN_subtyp).",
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
    "display" : "restriktiver Typ (Kontrolle des Gewichts vorwiegend über geringe Nahrungsaufnahme und/oder Sport)"
  },
  {
    "code" : "2",
    "display" : "Binge-Eating/Purging-Typ (Kontrolle des Gewichts z.B. durch Erbrechen, Abführmittel, exzessiven Sport mit Essanfällen)"
  },
  {
    "code" : "3",
    "display" : "Kenne beide Subtypen, aktuell eher restriktiver Subtyp"
  },
  {
    "code" : "4",
    "display" : "Kenne beide Subtypen, derzeit eher Binge-Eating/Purging-Typ"
  }]
}

```
