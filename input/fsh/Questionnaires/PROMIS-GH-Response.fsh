// ─────────────────────────────────────────────────────────────────────────────
// PROMIS-GH — Beispiel-QuestionnaireResponse (vollstaendig ausgefuellt)
//
// SZENARIO: pcor-mii-exa-patient-pss, Screening-Termin 25.06.2026 — derselbe
//   Patient wie in PSS-Responses.fsh: persistierende somatische Symptome,
//   mittelgradige somatische Belastung, leichte depressive und aengstliche
//   Symptomatik, maessig reduzierte Arbeitsfaehigkeit.
//
// ANTWORTMUSTER: Global01 (Gesundheitszustand) = "Einigermaßen" (LOINC Fair,
//   Upstream-Gewicht 2), Global02 (Lebensqualitaet) = "Gut" (LOINC Good,
//   Gewicht 3). Die koerperliche Gesundheit wird schlechter eingeschaetzt als
//   die Lebensqualitaet insgesamt — passend zum Bild: Beschwerden im
//   Vordergrund, psychische Belastung nur leicht. Die beiden Items tragen
//   bewusst VERSCHIEDENE Werte, damit vertauschte Items auffallen.
//
// KEIN SCORE: GPH/GMH brauchen je vier Items der GH-10; der 2-Item-Zuschnitt
//   ist nicht auswertbar (capabilities: calculatable = false).
//
// DISPLAYS: LOINC-Displays (englisch) wie in den uebrigen Beispielen mit
//   LOINC-Antwortcodes; die deutschen Formulierungen stehen in der
//   Expansion von PromisGlobalSkala5VS.
//
// TESTFAELLE: Unter- und Obergrenze sowie ein asymmetrischer Fall liegen als
//   generierte Fixtures in input/fsh/Tests/PROMIS-GH-Tests.fsh.
// ─────────────────────────────────────────────────────────────────────────────

Instance: PROMISGHResponse
InstanceOf: QuestionnaireResponse
Usage: #example
Title: "PROMIS-GH — Beispielantwort"
Description: "Vollständig ausgefüllte Beispielantwort zum PROMIS-GH-Questionnaire (2-Item-Zuschnitt der PROMIS Global Health) des PSS-Beispielpatienten am Screening-Termin: Gesundheitszustand „Einigermaßen“, Lebensqualität „Gut“. Kein Score, weil GPH/GMH je vier Items der GH-10 brauchen."
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-pr-pro-questionnaire-response"
* language = #de-DE
* insert QuestionnaireRef(https://bih-cei.github.io/PCOR-MII/Questionnaire/PROMISGH)
* status = #completed
* subject = Reference(pcor-mii-exa-patient-pss)
* authored = "2026-06-25T10:05:00+02:00"
* item[+]
  * linkId = "Global01"
  * answer.valueCoding = $LOINC#LA8968-5 "Fair"
* item[+]
  * linkId = "Global02"
  * answer.valueCoding = $LOINC#LA8967-7 "Good"
