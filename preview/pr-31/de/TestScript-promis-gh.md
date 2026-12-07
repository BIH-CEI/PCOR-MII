# PROMIS-GH — Validierung und Persistenz - PCOR-MII Implementation Guide v1.0.0

## TestScript: PROMIS-GH — Validierung und Persistenz (Experimentell) 



## Resource Content

```json
{
  "resourceType" : "TestScript",
  "id" : "promis-gh",
  "url" : "https://bih-cei.github.io/PCOR-MII/TestScript/promis-gh",
  "version" : "1.0.0",
  "name" : "PROMISGHTestScript",
  "title" : "PROMIS-GH — Validierung und Persistenz",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-12-07T10:07:03+00:00",
  "publisher" : "BIH-CEI",
  "contact" : [{
    "name" : "BIH-CEI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.bihealth.org/"
    }]
  }],
  "description" : "Je Testfall: QuestionnaireResponse serverseitig validieren ($validate, keine Fehler) und anlegen. Die Fixtures sind die IG-Beispiele promis-gh-*. Voraussetzung am Ziel: der Questionnaire PROMISGH samt ValueSet ist geladen. Muster wie die TestScripts des MII-PRO-Moduls.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "metadata" : {
    "capability" : [{
      "required" : true,
      "validated" : false,
      "description" : "FHIR R4 Server, PROMISGH-Questionnaire geladen",
      "capabilities" : "http://hl7.org/fhir/CapabilityStatement/base"
    }]
  },
  "fixture" : [{
    "id" : "qr-floor",
    "autocreate" : false,
    "autodelete" : false,
    "resource" : {
      "reference" : "QuestionnaireResponse/promis-gh-floor"
    }
  },
  {
    "id" : "qr-ceil",
    "autocreate" : false,
    "autodelete" : false,
    "resource" : {
      "reference" : "QuestionnaireResponse/promis-gh-ceil"
    }
  },
  {
    "id" : "qr-asym",
    "autocreate" : false,
    "autodelete" : false,
    "resource" : {
      "reference" : "QuestionnaireResponse/promis-gh-asym"
    }
  }],
  "test" : [{
    "name" : "case-floor",
    "description" : "Beide Items am unteren Rand der Skala (Schlecht, LOINC Poor, Gewicht 1).",
    "action" : [{
      "operation" : {
        "encodeRequestUrl" : true,
        "method" : "post",
        "sourceId" : "qr-floor",
        "url" : "/QuestionnaireResponse/$validate"
      }
    },
    {
      "assert" : {
        "description" : "keine Validierungsfehler",
        "expression" : "OperationOutcome.issue.where(severity = 'error')",
        "_expression" : {
          "extension" : [{
            "url" : "http://hl7.org/fhir/4.0/StructureDefinition/extension-Expression.language",
            "valueCode" : "text/fhirpath"
          }]
        },
        "operator" : "empty",
        "warningOnly" : false
      }
    },
    {
      "operation" : {
        "type" : {
          "system" : "http://terminology.hl7.org/CodeSystem/testscript-operation-codes",
          "code" : "create"
        },
        "resource" : "QuestionnaireResponse",
        "encodeRequestUrl" : true,
        "sourceId" : "qr-floor"
      }
    },
    {
      "assert" : {
        "description" : "angelegt",
        "response" : "created",
        "warningOnly" : false
      }
    }]
  },
  {
    "name" : "case-ceil",
    "description" : "Beide Items am oberen Rand der Skala (Ausgezeichnet, LOINC Excellent, Gewicht 5).",
    "action" : [{
      "operation" : {
        "encodeRequestUrl" : true,
        "method" : "post",
        "sourceId" : "qr-ceil",
        "url" : "/QuestionnaireResponse/$validate"
      }
    },
    {
      "assert" : {
        "description" : "keine Validierungsfehler",
        "expression" : "OperationOutcome.issue.where(severity = 'error')",
        "_expression" : {
          "extension" : [{
            "url" : "http://hl7.org/fhir/4.0/StructureDefinition/extension-Expression.language",
            "valueCode" : "text/fhirpath"
          }]
        },
        "operator" : "empty",
        "warningOnly" : false
      }
    },
    {
      "operation" : {
        "type" : {
          "system" : "http://terminology.hl7.org/CodeSystem/testscript-operation-codes",
          "code" : "create"
        },
        "resource" : "QuestionnaireResponse",
        "encodeRequestUrl" : true,
        "sourceId" : "qr-ceil"
      }
    },
    {
      "assert" : {
        "description" : "angelegt",
        "response" : "created",
        "warningOnly" : false
      }
    }]
  },
  {
    "name" : "case-asym",
    "description" : "Verschiedene Werte je Item (Sehr gut / Einigermaßen), damit vertauschte Items oder verschobene Stufen auffallen.",
    "action" : [{
      "operation" : {
        "encodeRequestUrl" : true,
        "method" : "post",
        "sourceId" : "qr-asym",
        "url" : "/QuestionnaireResponse/$validate"
      }
    },
    {
      "assert" : {
        "description" : "keine Validierungsfehler",
        "expression" : "OperationOutcome.issue.where(severity = 'error')",
        "_expression" : {
          "extension" : [{
            "url" : "http://hl7.org/fhir/4.0/StructureDefinition/extension-Expression.language",
            "valueCode" : "text/fhirpath"
          }]
        },
        "operator" : "empty",
        "warningOnly" : false
      }
    },
    {
      "operation" : {
        "type" : {
          "system" : "http://terminology.hl7.org/CodeSystem/testscript-operation-codes",
          "code" : "create"
        },
        "resource" : "QuestionnaireResponse",
        "encodeRequestUrl" : true,
        "sourceId" : "qr-asym"
      }
    },
    {
      "assert" : {
        "description" : "angelegt",
        "response" : "created",
        "warningOnly" : false
      }
    }]
  }]
}

```
