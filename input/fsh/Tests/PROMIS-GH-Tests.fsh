// ═══════════════════════════════════════════════════════════════════
// GENERIERT aus scripts/data/test-cases/promis-gh-cases.json durch
// scripts/generate-promis-gh-tests.py — NICHT von Hand editieren.
// Faelle aendern = Fall-Datei aendern und neu generieren.
// ═══════════════════════════════════════════════════════════════════

Instance: promis-gh-floor
InstanceOf: QuestionnaireResponse
Usage: #example
Title: "PROMIS-GH Testfall — Untergrenze"
Description: "Fixture des TestScripts promis-gh. Beide Items am unteren Rand der Skala (Schlecht, LOINC Poor, Gewicht 1)."
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-pr-pro-questionnaire-response"
* language = #de-DE
* insert QuestionnaireRef(https://bih-cei.github.io/PCOR-MII/Questionnaire/PROMISGH)
* status = #completed
* subject = Reference(pcor-mii-exa-patient-pss)
* authored = "2026-06-25T10:00:00+02:00"
* item[+]
  * linkId = "Global01"
  * answer.valueCoding = $LOINC#LA8969-3 "Poor"
* item[+]
  * linkId = "Global02"
  * answer.valueCoding = $LOINC#LA8969-3 "Poor"

Instance: promis-gh-ceil
InstanceOf: QuestionnaireResponse
Usage: #example
Title: "PROMIS-GH Testfall — Obergrenze"
Description: "Fixture des TestScripts promis-gh. Beide Items am oberen Rand der Skala (Ausgezeichnet, LOINC Excellent, Gewicht 5)."
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-pr-pro-questionnaire-response"
* language = #de-DE
* insert QuestionnaireRef(https://bih-cei.github.io/PCOR-MII/Questionnaire/PROMISGH)
* status = #completed
* subject = Reference(pcor-mii-exa-patient-pss)
* authored = "2026-06-25T10:00:00+02:00"
* item[+]
  * linkId = "Global01"
  * answer.valueCoding = $LOINC#LA9206-9 "Excellent"
* item[+]
  * linkId = "Global02"
  * answer.valueCoding = $LOINC#LA9206-9 "Excellent"

Instance: promis-gh-asym
InstanceOf: QuestionnaireResponse
Usage: #example
Title: "PROMIS-GH Testfall — Asymmetrisch"
Description: "Fixture des TestScripts promis-gh. Verschiedene Werte je Item (Sehr gut / Einigermaßen), damit vertauschte Items oder verschobene Stufen auffallen."
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-pr-pro-questionnaire-response"
* language = #de-DE
* insert QuestionnaireRef(https://bih-cei.github.io/PCOR-MII/Questionnaire/PROMISGH)
* status = #completed
* subject = Reference(pcor-mii-exa-patient-pss)
* authored = "2026-06-25T10:00:00+02:00"
* item[+]
  * linkId = "Global01"
  * answer.valueCoding = $LOINC#LA13913-1 "Very Good"
* item[+]
  * linkId = "Global02"
  * answer.valueCoding = $LOINC#LA8968-5 "Fair"

Instance: promis-gh
InstanceOf: TestScript
Usage: #definition
Title: "PROMIS-GH — Validierung und Persistenz"
Description: "Je Testfall: QuestionnaireResponse serverseitig validieren ($validate, keine Fehler) und anlegen. Die Fixtures sind die IG-Beispiele promis-gh-*. Voraussetzung am Ziel: der Questionnaire PROMISGH samt ValueSet ist geladen. Muster wie die TestScripts des MII-PRO-Moduls."
* url = "https://bih-cei.github.io/PCOR-MII/TestScript/promis-gh"
* insert InstanceVersion  // ohne artifact-versionAlgorithm: die Extension ist an TestScript nicht erlaubt
* name = "PROMISGHTestScript"
* status = #draft
* experimental = true
* publisher = "BIH-CEI"
* metadata.capability[+].required = true
* metadata.capability[=].validated = false
* metadata.capability[=].description = "FHIR R4 Server, PROMISGH-Questionnaire geladen"
* metadata.capability[=].capabilities = "http://hl7.org/fhir/CapabilityStatement/base"
* fixture[+].id = "qr-floor"
* fixture[=].autocreate = false
* fixture[=].autodelete = false
* fixture[=].resource = Reference(QuestionnaireResponse/promis-gh-floor)
* fixture[+].id = "qr-ceil"
* fixture[=].autocreate = false
* fixture[=].autodelete = false
* fixture[=].resource = Reference(QuestionnaireResponse/promis-gh-ceil)
* fixture[+].id = "qr-asym"
* fixture[=].autocreate = false
* fixture[=].autodelete = false
* fixture[=].resource = Reference(QuestionnaireResponse/promis-gh-asym)
* test[+].name = "case-floor"
* test[=].description = "Beide Items am unteren Rand der Skala (Schlecht, LOINC Poor, Gewicht 1)."
* test[=].action[+].operation.method = #post
* test[=].action[=].operation.url = "/QuestionnaireResponse/$validate"
* test[=].action[=].operation.sourceId = "qr-floor"
* test[=].action[=].operation.encodeRequestUrl = true
* test[=].action[+].assert.description = "keine Validierungsfehler"
* test[=].action[=].assert.expression = "OperationOutcome.issue.where(severity = 'error')"
* test[=].action[=].assert.operator = #empty
* test[=].action[=].assert.warningOnly = false
* test[=].action[+].operation.type = http://terminology.hl7.org/CodeSystem/testscript-operation-codes#create
* test[=].action[=].operation.resource = #QuestionnaireResponse
* test[=].action[=].operation.sourceId = "qr-floor"
* test[=].action[=].operation.encodeRequestUrl = true
* test[=].action[+].assert.description = "angelegt"
* test[=].action[=].assert.response = #created
* test[=].action[=].assert.warningOnly = false
* test[+].name = "case-ceil"
* test[=].description = "Beide Items am oberen Rand der Skala (Ausgezeichnet, LOINC Excellent, Gewicht 5)."
* test[=].action[+].operation.method = #post
* test[=].action[=].operation.url = "/QuestionnaireResponse/$validate"
* test[=].action[=].operation.sourceId = "qr-ceil"
* test[=].action[=].operation.encodeRequestUrl = true
* test[=].action[+].assert.description = "keine Validierungsfehler"
* test[=].action[=].assert.expression = "OperationOutcome.issue.where(severity = 'error')"
* test[=].action[=].assert.operator = #empty
* test[=].action[=].assert.warningOnly = false
* test[=].action[+].operation.type = http://terminology.hl7.org/CodeSystem/testscript-operation-codes#create
* test[=].action[=].operation.resource = #QuestionnaireResponse
* test[=].action[=].operation.sourceId = "qr-ceil"
* test[=].action[=].operation.encodeRequestUrl = true
* test[=].action[+].assert.description = "angelegt"
* test[=].action[=].assert.response = #created
* test[=].action[=].assert.warningOnly = false
* test[+].name = "case-asym"
* test[=].description = "Verschiedene Werte je Item (Sehr gut / Einigermaßen), damit vertauschte Items oder verschobene Stufen auffallen."
* test[=].action[+].operation.method = #post
* test[=].action[=].operation.url = "/QuestionnaireResponse/$validate"
* test[=].action[=].operation.sourceId = "qr-asym"
* test[=].action[=].operation.encodeRequestUrl = true
* test[=].action[+].assert.description = "keine Validierungsfehler"
* test[=].action[=].assert.expression = "OperationOutcome.issue.where(severity = 'error')"
* test[=].action[=].assert.operator = #empty
* test[=].action[=].assert.warningOnly = false
* test[=].action[+].operation.type = http://terminology.hl7.org/CodeSystem/testscript-operation-codes#create
* test[=].action[=].operation.resource = #QuestionnaireResponse
* test[=].action[=].operation.sourceId = "qr-asym"
* test[=].action[=].operation.encodeRequestUrl = true
* test[=].action[+].assert.description = "angelegt"
* test[=].action[=].assert.response = #created
* test[=].action[=].assert.warningOnly = false
