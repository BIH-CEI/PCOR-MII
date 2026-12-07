# DEM Zigaretten pro Tag (Bänder) - PCOR-MII Implementation Guide v1.0.0

## CodeSystem: DEM Zigaretten pro Tag (Bänder) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [DEM Zigaretten pro Tag](ValueSet-dem-zigaretten-band-vs.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "dem-zigaretten-band",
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
  "url" : "https://bih-cei.github.io/PCOR-MII/CodeSystem/dem-zigaretten-band",
  "version" : "1.0.0",
  "name" : "DemZigarettenBandCS",
  "title" : "DEM Zigaretten pro Tag (Bänder)",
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
  "description" : "Anzahl Zigaretten pro Tag in Bändern (GIPS57b).",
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
    "code" : "b1",
    "display" : "1-10"
  },
  {
    "code" : "b2",
    "display" : "11-20"
  },
  {
    "code" : "b3",
    "display" : "21-30"
  },
  {
    "code" : "b4",
    "display" : "> 30"
  }]
}

```
