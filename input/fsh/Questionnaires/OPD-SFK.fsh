// ─────────────────────────────────────────────────────────────────────────────
// OPD-SFK — OPD-Strukturfragebogen, 12-Item-Kurzversion
// Quelle: Ehrenthal JC, Dinger U, Schauenburg H, Horsch L, Dahlbender RW, Gierk B.
//   "Entwicklung einer Zwölf-Item-Version des OPD-Strukturfragebogens (OPD-SFK)."
//   Z Psychosom Med Psychother 2015; 61(3):262-274. doi:10.13109/zptm.2015.61.3.262
// Rechtehinweise: siehe `copyright` auf dem Questionnaire unten.
//
// STRUKTUR: 12 Items, 5-stufige Skala (0-4): trifft gar nicht zu ... trifft
//   völlig zu. Item 1 trägt im Original einen für alle 12 Items geltenden
//   Instruktionstext -> hier als eigenständiges display-Item vorangestellt.
//
// ANTWORT-MUSTER: item.answerValueSet -> lokales ValueSet (analog DEM/MHI).
//   Eigenes CodeSystem OpdSfkAntwortCS mit itemWeight-Property je Konzept
//   (0-4) für SDC-Summenscoring via .weight() (Muster: mii-cs-pro-whodas-12
//   im MII-PRO-Modul). Display-Werte deutsch (Fragebogensprache); keine
//   erfundenen englischen designations ergänzt, da keine belegte offizielle
//   englische Übersetzung dieser Kurzskala vorliegt.
//
// SCORING: Laut Publikation (S. 271) wird primär der Globalwert empfohlen;
//   die drei Subskalen (Selbstwahrnehmung, Beziehungsmodell, Kontaktgestaltung,
//   je 4 Items) sind laut Autor:innen nur explorativ auszuwerten.
//   Globalwert = SUMMENWERT über alle 12 Items (nicht Mittelwert), belegt durch
//   Tabelle 2 (S. 269): "Summenwert (Cronbachs α=0.88;0.89) 18.32 9.16 21.82 9.93"
//   bei Item-Mittelwerten von ca. 1.0-2.1 je Item über 12 Items - nur als Summe
//   (nicht Mittelwert) konsistent mit diesen Werten. Zusätzlich Diskussion (S. 270):
//   "[...] beim Zusammenfassen aller 12 Items zu einer einzigen Skala scheint das
//   Aggregieren der einzelnen Itemwerte zu einem Summenwert gerechtfertigt" und
//   Fazit (S. 271): "Primär wird empfohlen, den Globalwert zu verwenden [...]
//   Ebenso ist er durch die Bildung von Summen- anstelle von Mittelwerten leichter
//   auszuwerten als die Vollversion des OPD-SF." -> Range 0-48 (12 Items x 0-4).
//   Globalwert-Item unten als SDC calculatedExpression (Summe via .weight()) umgesetzt.
//   Subskalen (explorativ, Summenwert 0-16) nach Abbildung 1 (S. 268, Faktorstruktur,
//   am 2026-11-05 aus dem Original-PDF abgelesen):
//     Selbstwahrnehmung  = OPD-SFK-Items 1, 2, 5, 8   (opdsf3, opdsf27, opdsf41, opdsf73)
//     Beziehungsmodell   = OPD-SFK-Items 3, 7, 9, 12  (opdsf32, opdsf50, opdsf78, opdsf90)
//     Kontaktgestaltung  = OPD-SFK-Items 4, 6, 10, 11 (opdsf81, opdsf49, opdsf79, opdsf40)
//
// LINKIDS = OPD-SF-ITEMNUMMERN (linkId-Regel, ADR-003/ADR-008): Tabelle 2 der
//   Publikation nennt zu jedem OPD-SFK-Item die Nummer in der 95-Item-Langform OPD-SF.
//   Die linkIds tragen diese Langform-Nummer (opdsf3 ... opdsf90), damit dasselbe Item
//   in Kurz- und Langform denselben linkId hat (Itembank-Prinzip). prefix = OPD-SFK-
//   Nummer 1-12 (Formularreihenfolge). Zuordnung OPD-SFK -> OPD-SF:
//     1->3, 2->27, 3->32, 4->81, 5->41, 6->49, 7->50, 8->73, 9->78, 10->79, 11->40, 12->90
//   Bis 0.3.0 waren die linkIds die Dictionary-IDs OPDSFK01-12; Migration und
//   Dictionary-Abbildung: ConceptMap pcor-cm-opd-sfk-linkids.
// ─────────────────────────────────────────────────────────────────────────────

CodeSystem: OpdSfkAntwortCS
Id: opd-sfk-antwort
Title: "OPD-SFK Antwortskala (Codes)"
Description: "5-stufige Antwortskala des OPD-SFK (0 = trifft gar nicht zu ... 4 = trifft völlig zu). itemWeight-Property je Konzept für SDC-Summenscoring via .weight()."
* insert PR_CS_VS_Version
* insert CrmiCodeSystem
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^property[+].code = #itemWeight
* ^property[=].uri = "http://hl7.org/fhir/concept-properties#itemWeight"
* ^property[=].description = "Numerischer Ordinalwert (0-4) für SDC-Summenscoring über .weight()."
* ^property[=].type = #decimal
* #trifft-gar-nicht-zu "Trifft gar nicht zu"
  * ^property[+].code = #itemWeight
  * ^property[=].valueDecimal = 0
* #trifft-eher-nicht-zu "Trifft eher nicht zu"
  * ^property[+].code = #itemWeight
  * ^property[=].valueDecimal = 1
* #teils-teils "Teils/teils"
  * ^property[+].code = #itemWeight
  * ^property[=].valueDecimal = 2
* #trifft-eher-zu "Trifft eher zu"
  * ^property[+].code = #itemWeight
  * ^property[=].valueDecimal = 3
* #trifft-voellig-zu "Trifft völlig zu"
  * ^property[+].code = #itemWeight
  * ^property[=].valueDecimal = 4

ValueSet: OpdSfkAntwortVS
Id: opd-sfk-antwort-vs
Title: "OPD-SFK Antwortskala"
Description: "5-stufige Antwortskala des OPD-SFK (0 = trifft gar nicht zu ... 4 = trifft völlig zu)."
* insert PR_CS_VS_Version
* insert CrmiValueSet
* ^status = #active
* ^experimental = false
* include codes from system OpdSfkAntwortCS
* ^expansion.timestamp = "2026-09-01T00:00:00Z"
* ^expansion.parameter[0].name = "used-codesystem"
* ^expansion.parameter[0].valueUri = "https://bih-cei.github.io/PCOR-MII/CodeSystem/opd-sfk-antwort|1.0.0"
* ^expansion.contains[0].system = "https://bih-cei.github.io/PCOR-MII/CodeSystem/opd-sfk-antwort"
* ^expansion.contains[=].code = #trifft-gar-nicht-zu
* ^expansion.contains[=].display = "Trifft gar nicht zu"
* ^expansion.contains[+].system = "https://bih-cei.github.io/PCOR-MII/CodeSystem/opd-sfk-antwort"
* ^expansion.contains[=].code = #trifft-eher-nicht-zu
* ^expansion.contains[=].display = "Trifft eher nicht zu"
* ^expansion.contains[+].system = "https://bih-cei.github.io/PCOR-MII/CodeSystem/opd-sfk-antwort"
* ^expansion.contains[=].code = #teils-teils
* ^expansion.contains[=].display = "Teils/teils"
* ^expansion.contains[+].system = "https://bih-cei.github.io/PCOR-MII/CodeSystem/opd-sfk-antwort"
* ^expansion.contains[=].code = #trifft-eher-zu
* ^expansion.contains[=].display = "Trifft eher zu"
* ^expansion.contains[+].system = "https://bih-cei.github.io/PCOR-MII/CodeSystem/opd-sfk-antwort"
* ^expansion.contains[=].code = #trifft-voellig-zu
* ^expansion.contains[=].display = "Trifft völlig zu"

Instance: OPDSFK
InstanceOf: Questionnaire
Usage: #definition
Title: "OPD-SFK — OPD-Strukturfragebogen, 12-Item-Kurzversion"
Description: "OPD-Strukturfragebogen Kurzform (OPD-SFK): 12 Items, 5-stufige Skala (trifft gar nicht zu ... trifft völlig zu). Screeninginstrument für strukturelle Persönlichkeitsfunktion (Ehrenthal et al. 2015). Globalwert = Summe über alle 12 Items (0-48); die drei Subskalen (Selbstwahrnehmung, Beziehungsmodell, Kontaktgestaltung; je 4 Items, 0-16) sind laut Autor:innen nur explorativ und als zusätzliche berechnete Items umgesetzt. linkIds = OPD-SF-Itemnummern der Langform. Rechtehinweise siehe `copyright`."
// Kein PRO-Instrument -> nicht das MII-PRO-Profil, sondern ISiKFormularDefinition.
// Das SDC-Profil wird NICHT mehr deklariert; SDC bleibt als Dependency erhalten,
// die verwendeten SDC-Extensions sind davon unberührt.
* meta.profile = $isik-formulardefinition
* url = "https://bih-cei.github.io/PCOR-MII/Questionnaire/OPDSFK"
* name = "OPDSFK"
* language = #de-DE
* insert Version
* code[+] = PcorQuestionnaireCatalogueCS#opd-sfk "OPD-SFK"
* status = #active
* experimental = false
* subjectType = #Patient
* date = "2026-09-01"
* publisher = "BIH-CEI"
* copyright = "Quelle: Ehrenthal JC, Dinger U, Schauenburg H, Horsch L, Dahlbender RW, Gierk B. Entwicklung einer Zwölf-Item-Version des OPD-Strukturfragebogens (OPD-SFK). Z Psychosom Med Psychother 2015; 61(3):262-274. doi:10.13109/zptm.2015.61.3.262. Verlagsrechte: © 2015 Vandenhoeck & Ruprecht GmbH & Co. KG, Göttingen. Der Artikel ist beim Verlag als Open Access verfügbar; eine explizite Creative-Commons-Lizenz ist dort nicht ausgewiesen. Nutzungsstatus laut DIZ-Implementierungsliste PCOR-MII: frei verfügbar, nach erfolgter Rücksprache mit den Autor:innen. Die Rechte an Instrument und Item-Formulierungen verbleiben bei den Autor:innen bzw. beim Verlag; Nachnutzende müssen die Nutzungsbedingungen für den eigenen Anwendungsfall eigenständig prüfen. Nur der PCOR-MII-eigene FHIR-Inhalt (Profile, Codes, Kodierung) unterliegt der Repository-Lizenz (CC-BY-4.0)."

// FHIR variable: Globalwert = Summe der 12 Item-Antworten (itemWeight 0-4).
// Beleg für Summe (statt Mittelwert): siehe Kopfkommentar / Ehrenthal et al. 2015, Tab. 2 + S. 271.
* extension[+].url = "http://hl7.org/fhir/StructureDefinition/variable"
* extension[=].valueExpression.name = "opdSfkSumme"
* extension[=].valueExpression.language = #text/fhirpath
* extension[=].valueExpression.expression = "%resource.item.where(linkId.matches('^opdsf(3|27|32|81|41|49|50|73|78|79|40|90)$')).answer.value.weight().sum()"

// FHIR variable: Subskala Selbstwahrnehmung = Summe der OPD-SFK-Items 1, 2, 5, 8 (Abbildung 1, S. 268), 0-16.
* extension[+].url = "http://hl7.org/fhir/StructureDefinition/variable"
* extension[=].valueExpression.name = "opdSfkSelbstwahrnehmung"
* extension[=].valueExpression.language = #text/fhirpath
* extension[=].valueExpression.expression = "%resource.item.where(linkId.matches('^opdsf(3|27|41|73)$')).answer.value.weight().sum()"

// FHIR variable: Subskala Beziehungsmodell = Summe der OPD-SFK-Items 3, 7, 9, 12 (Abbildung 1, S. 268), 0-16.
* extension[+].url = "http://hl7.org/fhir/StructureDefinition/variable"
* extension[=].valueExpression.name = "opdSfkBeziehungsmodell"
* extension[=].valueExpression.language = #text/fhirpath
* extension[=].valueExpression.expression = "%resource.item.where(linkId.matches('^opdsf(32|50|78|90)$')).answer.value.weight().sum()"

// FHIR variable: Subskala Kontaktgestaltung = Summe der OPD-SFK-Items 4, 6, 10, 11 (Abbildung 1, S. 268), 0-16.
* extension[+].url = "http://hl7.org/fhir/StructureDefinition/variable"
* extension[=].valueExpression.name = "opdSfkKontaktgestaltung"
* extension[=].valueExpression.language = #text/fhirpath
* extension[=].valueExpression.expression = "%resource.item.where(linkId.matches('^opdsf(81|49|79|40)$')).answer.value.weight().sum()"

// ── Instruktionstext (gilt für alle 12 Items) ─────────────────────────────────
* item[+]
  * linkId = "opd-sfk-intro"
  * text = "Auf der folgenden Seite finden Sie eine Reihe von Aussagen, mit denen verschiedene Eigenschaften von Personen beschrieben werden. Bitte geben Sie an, wie sehr diese Aussagen auf Sie zutreffen. Kreuzen Sie bitte diejenige Antwort an, die im Allgemeinen auf Sie am besten zutrifft. Dabei gibt es keine richtigen oder falschen Antworten, weil jeder Mensch im Erleben anders ist."
  * type = #display

// ── 12 Items (linkId = OPD-SF-Itemnummer der Langform, prefix = OPD-SFK-Nr. 1-12) ──
// item.code = PCOR-Variablen-ID (Dictionary), siehe ADR-011; Mapping Dictionary -> linkId:
// Mappings/OPD-SFK-LinkIds.fsh
* item[+]
  * linkId = "opdsf3"
  * prefix = "1"
  * code[+] = PcorItemDictionaryCS#OPDSFK01
  * text = "Ich erlebe mich manchmal wie eine fremde Person."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)
* item[+]
  * linkId = "opdsf27"
  * prefix = "2"
  * code[+] = PcorItemDictionaryCS#OPDSFK02
  * text = "Wenn ich viel über mich nachdenke, gerate ich eher in Verwirrung."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)
* item[+]
  * linkId = "opdsf32"
  * prefix = "3"
  * code[+] = PcorItemDictionaryCS#OPDSFK03
  * text = "Wenn man andere zu nahe an sich heran lässt, kann das gefährlich werden."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)
* item[+]
  * linkId = "opdsf81"
  * prefix = "4"
  * code[+] = PcorItemDictionaryCS#OPDSFK04
  * text = "Ich kann mich anderen oft schwer verständlich machen."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)
* item[+]
  * linkId = "opdsf41"
  * prefix = "5"
  * code[+] = PcorItemDictionaryCS#OPDSFK05
  * text = "In mir herrscht oft ein solches Gefühlschaos, dass ich es gar nicht beschreiben könnte."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)
* item[+]
  * linkId = "opdsf49"
  * prefix = "6"
  * code[+] = PcorItemDictionaryCS#OPDSFK06
  * text = "Ich schätze manchmal falsch ein, wie mein Verhalten auf andere wirkt."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)
* item[+]
  * linkId = "opdsf50"
  * prefix = "7"
  * code[+] = PcorItemDictionaryCS#OPDSFK07
  * text = "Wenn andere viel über mich wissen, fühle ich mich oft irgendwie kontrolliert oder beobachtet."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)
* item[+]
  * linkId = "opdsf73"
  * prefix = "8"
  * code[+] = PcorItemDictionaryCS#OPDSFK08
  * text = "Meine Gefühle sind manchmal so intensiv, dass ich Angst bekomme."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)
* item[+]
  * linkId = "opdsf78"
  * prefix = "9"
  * code[+] = PcorItemDictionaryCS#OPDSFK09
  * text = "Ich bin schon sehr verletzt worden, weil ich mich in einem Menschen getäuscht hatte."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)
* item[+]
  * linkId = "opdsf79"
  * prefix = "10"
  * code[+] = PcorItemDictionaryCS#OPDSFK10
  * text = "Es fällt mir schwer, zu anderen Kontakt aufzunehmen."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)
* item[+]
  * linkId = "opdsf40"
  * prefix = "11"
  * code[+] = PcorItemDictionaryCS#OPDSFK11
  * text = "Ich habe kein gutes Selbstbewusstsein."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)
* item[+]
  * linkId = "opdsf90"
  * prefix = "12"
  * code[+] = PcorItemDictionaryCS#OPDSFK12
  * text = "Meine Erfahrung ist: Wenn man Menschen zu sehr vertraut, kann man böse Überraschungen erleben."
  * type = #choice
  * answerValueSet = Canonical(OpdSfkAntwortVS)

// ── Globalwert (Summenwert, primäre Auswertung laut Publikation) ─────────────
* item[+]
  * linkId = "opd-sfk-globalwert"
  * text = "OPD-SFK Globalwert (Summenwert, 0-48)"
  * type = #decimal
  * readOnly = true
  * extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-calculatedExpression"
  * extension[=].valueExpression.name = "opdSfkGlobalwert"
  * extension[=].valueExpression.language = #text/fhirpath
  * extension[=].valueExpression.expression = "%opdSfkSumme"

// ── Subskalen (explorativ, je 4 Items, Summenwert 0-16; Zuordnung: Abbildung 1) ──
* item[+]
  * linkId = "opd-sfk-selbstwahrnehmung"
  * text = "OPD-SFK Subskala Selbstwahrnehmung (Summenwert, 0-16; explorativ)"
  * type = #decimal
  * readOnly = true
  * extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-calculatedExpression"
  * extension[=].valueExpression.name = "opdSfkSelbstwahrnehmungScore"
  * extension[=].valueExpression.language = #text/fhirpath
  * extension[=].valueExpression.expression = "%opdSfkSelbstwahrnehmung"
* item[+]
  * linkId = "opd-sfk-beziehungsmodell"
  * text = "OPD-SFK Subskala Beziehungsmodell (Summenwert, 0-16; explorativ)"
  * type = #decimal
  * readOnly = true
  * extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-calculatedExpression"
  * extension[=].valueExpression.name = "opdSfkBeziehungsmodellScore"
  * extension[=].valueExpression.language = #text/fhirpath
  * extension[=].valueExpression.expression = "%opdSfkBeziehungsmodell"
* item[+]
  * linkId = "opd-sfk-kontaktgestaltung"
  * text = "OPD-SFK Subskala Kontaktgestaltung (Summenwert, 0-16; explorativ)"
  * type = #decimal
  * readOnly = true
  * extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-calculatedExpression"
  * extension[=].valueExpression.name = "opdSfkKontaktgestaltungScore"
  * extension[=].valueExpression.language = #text/fhirpath
  * extension[=].valueExpression.expression = "%opdSfkKontaktgestaltung"
