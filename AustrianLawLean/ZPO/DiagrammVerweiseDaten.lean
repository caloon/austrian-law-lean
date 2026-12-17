/-!
# Verweise zwischen den Modulen der ZPO (erzeugt)

**Diese Datei ist erzeugt** von `tools/zpo_verweise.py`; nicht von Hand ändern (`python3 tools/zpo_verweise.py --pruefen` vergleicht sie mit dem Erzeuger).
Quellen: die Zeilen `-- Modultabelle:` der Module unter `AustrianLawLean/ZPO/` (welche Paragraphen ein Modul modelliert) und die Verweise zwischen den Paragraphen im
Text der ZPO (`tools/verweisgraph.py`, offline aus der Gesamtfassung im Zwischenspeicher, nur sichere Verweise). Eine Kante von `a` nach `b` heißt: Ein Paragraph
von `a` zitiert einen Paragraphen von `b`; `anzahl` zählt die verschiedenen Paare (zitierender Paragraph, zitierter Paragraph). Das ist eine Darstellung von Textverweisen,
keine Rechtsaussage.

Keine Rechtsauskunft. Siehe README.
-/

-- Fassung des Gesetzestextes: 2026-12-17

namespace AustrianLawLean.ZPO.DiagrammVerweiseDaten

/-- Ein Modul der ZPO: Dateiname (ohne Endung), die Bestimmungen aus der Modultabelle (Kurzform für die Beschriftung), die Dokumentnummer der ersten Bestimmung. -/
structure Modul where
  /-- Dateiname ohne Endung (auch die Kennung im Diagramm). -/
  name : String
  /-- Die Bestimmungen aus der Modultabelle, als Text. -/
  bestimmungen : String
  /-- Kurzform für die Beschriftung im Diagramm: bis zu drei Paragraphen, sonst die ersten zwei und ‚…‘. -/
  kurz : String
  /-- Dokumentnummer (`NOR…`) der ersten Bestimmung im RIS. -/
  nor : String
  deriving DecidableEq, Repr

/-- Ein Verweis: Ein Paragraph des Moduls `von` zitiert einen des Moduls `nach`; `anzahl` zählt die verschiedenen Paare, `beispiel` nennt das erste (zitierend → zitiert). -/
structure Verweis where
  /-- Modul des zitierenden Paragraphen. -/
  von : String
  /-- Modul des zitierten Paragraphen. -/
  nach : String
  /-- Zahl der verschiedenen Paare (zitierender, zitierter Paragraph). -/
  anzahl : Nat
  /-- Das erste Paar, als Text (‚§ 194 → § 180‘). -/
  beispiel : String
  deriving DecidableEq, Repr

/-- Die 83 Module der ZPO mit Modultabelle. -/
def module : List Modul :=
  [ { name := "Akten218", bestimmungen := "§§ 218, 219", kurz := "§§ 218, 219", nor := "NOR12020352" },
    { name := "Augenschein368", bestimmungen := "§§ 368, 369, 370", kurz := "§§ 368, 369, 370", nor := "NOR12020504" },
    { name := "Auktorbenennung", bestimmungen := "§§ 22 bis 25", kurz := "§§ 22 bis 25", nor := "NOR40030158" },
    { name := "Auslandszustellung", bestimmungen := "§ 121", kurz := "§ 121", nor := "NOR40271316" },
    { name := "Bevollmaechtigte34", bestimmungen := "§§ 34 bis 39", kurz := "§§ 34 bis 39", nor := "NOR12020165" },
    { name := "Beweisaufnahme276", bestimmungen := "§§ 276, 277, 278, 279, 280, 281, 281a", kurz := "§§ 276, 277, …", nor := "NOR12020411" },
    { name := "BeweisaufnahmeAkten286", bestimmungen := "§§ 286, 287, 288, 289, 289a, 289b", kurz := "§§ 286, 287, …", nor := "NOR40243660" },
    { name := "BeweisaufnahmeAusland290", bestimmungen := "§§ 290, 291, 291a, 291b, 291c", kurz := "§§ 290, 291, …", nor := "NOR12020426" },
    { name := "BeweisaufnahmeRichter282", bestimmungen := "§§ 282, 283, 284, 285", kurz := "§§ 282, 283, 284, 285", nor := "NOR12020418" },
    { name := "Beweisregeln266", bestimmungen := "§§ 266, 267, 269, 270, 271, 272, 273, 274, 275", kurz := "§§ 266, 267, …", nor := "NOR12020401" },
    { name := "Beweissicherung384", bestimmungen := "§§ 384, 385, 386, 387, 388, 389", kurz := "§§ 384, 385, …", nor := "NOR12020520" },
    { name := "Endurteil390", bestimmungen := "§ 390", kurz := "§ 390", nor := "NOR12020526" },
    { name := "ErneuerungUrkunden317", bestimmungen := "§§ 317, 318, 319", kurz := "§§ 317, 318, 319", nor := "NOR40072250" },
    { name := "EuropaeischesMahnverfahren252", bestimmungen := "§ 252", kurz := "§ 252", nor := "NOR40105047" },
    { name := "Feiertagsruhe221", bestimmungen := "§ 221", kurz := "§ 221", nor := "NOR40125514" },
    { name := "FristenFestsetzung", bestimmungen := "§§ 123, 124, 128, 129", kurz := "§§ 123, 124, 128, 129", nor := "NOR12020256" },
    { name := "FristenTagsatzungenGemeinsam", bestimmungen := "§§ 140 bis 143", kurz := "§§ 140 bis 143", nor := "NOR12020273" },
    { name := "Gebaerdensprachdolmetscher", bestimmungen := "§ 73a", kurz := "§ 73a", nor := "NOR40105041" },
    { name := "Gesetzeskopf", bestimmungen := "§ 0", kurz := "§ 0", nor := "NOR30004070" },
    { name := "Gutachtenserstattung357", bestimmungen := "§§ 357, 358, 359, 360, 361, 362, 363", kurz := "§§ 357, 358, …", nor := "NOR40243666" },
    { name := "Klage226", bestimmungen := "§§ 226, 227, 228, 229, 230, 230a", kurz := "§§ 226, 227, …", nor := "NOR12020360" },
    { name := "Klagebeantwortung239", bestimmungen := "§§ 239, 240", kurz := "§§ 239, 240", nor := "NOR40030218" },
    { name := "Klagsaenderung235", bestimmungen := "§§ 235, 236", kurz := "§§ 235, 236", nor := "NOR12020370" },
    { name := "Klagsruecknahme237", bestimmungen := "§§ 237, 238", kurz := "§§ 237, 238", nor := "NOR40030216" },
    { name := "Kosten", bestimmungen := "§§ 41, 43, 45", kurz := "§§ 41, 43, 45", nor := "NOR12020172" },
    { name := "Kostenentscheidung48", bestimmungen := "§§ 48, 50, 51, 52, 53, 54", kurz := "§§ 48, 50, …", nor := "NOR12020180" },
    { name := "Kostentragung40", bestimmungen := "§§ 40, 42, 44, 45a, 46, 47", kurz := "§§ 40, 42, …", nor := "NOR12020171" },
    { name := "Kostenzinsen54a", bestimmungen := "§§ 54a, 55", kurz := "§§ 54a, 55", nor := "NOR12020187" },
    { name := "Mahnverfahren245", bestimmungen := "§§ 245 bis 251", kurz := "§§ 245 bis 251", nor := "NOR40106063" },
    { name := "Nebenintervention", bestimmungen := "§§ 17 bis 21", kurz := "§§ 17 bis 21", nor := "NOR12020148" },
    { name := "Parteieneid377", bestimmungen := "§§ 377, 379, 380, 381, 382, 383", kurz := "§§ 377, 379, …", nor := "NOR12020513" },
    { name := "Parteienvortraege176", bestimmungen := "§§ 176 bis 179", kurz := "§§ 176 bis 179", nor := "NOR12020309" },
    { name := "Parteivernehmung371", bestimmungen := "§§ 371, 372, 373, 374, 375, 376", kurz := "§§ 371, 372, …", nor := "NOR40106065" },
    { name := "ProtokollWiderspruch210", bestimmungen := "§§ 210, 211, 212, 213", kurz := "§§ 210, 211, 212, 213", nor := "NOR40243652" },
    { name := "Prozesseinreden260", bestimmungen := "§§ 260, 261, 265", kurz := "§§ 260, 261, 265", nor := "NOR40172759" },
    { name := "Prozessfaehigkeit", bestimmungen := "§§ 1 bis 5", kurz := "§§ 1 bis 5", nor := "NOR40192647" },
    { name := "Prozessfaehigkeitsmangel", bestimmungen := "§§ 6 bis 10", kurz := "§§ 6 bis 10", nor := "NOR12020136" },
    { name := "Prozessleitung180", bestimmungen := "§§ 180 bis 186", kurz := "§§ 180 bis 186", nor := "NOR40243647" },
    { name := "Prozessvertretung", bestimmungen := "§§ 26, 28, 29", kurz := "§§ 26, 28, 29", nor := "NOR12020157" },
    { name := "Prozessvollmacht", bestimmungen := "§§ 30 bis 33", kurz := "§§ 30 bis 33", nor := "NOR40192651" },
    { name := "PsychosozialeProzessbegleitung", bestimmungen := "§ 73b", kurz := "§ 73b", nor := "NOR40243642" },
    { name := "RuhenVerfahren168", bestimmungen := "§§ 168 bis 170", kurz := "§§ 168 bis 170", nor := "NOR12020301" },
    { name := "Sachverstaendige351", bestimmungen := "§§ 351, 352, 353, 354", kurz := "§§ 351, 352, 353, 354", nor := "NOR12020487" },
    { name := "SachverstaendigenAblehnung355", bestimmungen := "§§ 355, 356", kurz := "§§ 355, 356", nor := "NOR12020491" },
    { name := "SachverstaendigenVerfahren364", bestimmungen := "§§ 364, 365, 366, 367", kurz := "§§ 364, 365, 366, 367", nor := "NOR12020500" },
    { name := "SchriftsatzBeleidigung", bestimmungen := "§§ 86, 86a", kurz := "§§ 86, 86a", nor := "NOR12020219" },
    { name := "SchriftsatzInhalt", bestimmungen := "§§ 74 bis 78", kurz := "§§ 74 bis 78", nor := "NOR12020207" },
    { name := "SchriftsatzVerbesserung", bestimmungen := "§§ 79, 81 bis 85", kurz := "§§ 79, 81 bis 85", nor := "NOR12020212" },
    { name := "Sicherheitsleistung56", bestimmungen := "§§ 56 bis 61", kurz := "§§ 56 bis 61", nor := "NOR12020189" },
    { name := "Sitzungspolizei197", bestimmungen := "§§ 197 bis 201, 203", kurz := "§§ 197 bis 201, 203", nor := "NOR12020330" },
    { name := "Strafen220", bestimmungen := "§ 220", kurz := "§ 220", nor := "NOR40106061" },
    { name := "Streitanhaengigkeit232", bestimmungen := "§§ 232, 233, 234", kurz := "§§ 232, 233, 234", nor := "NOR12020367" },
    { name := "Streitgenossenschaft", bestimmungen := "§§ 11 bis 16", kurz := "§§ 11 bis 16", nor := "NOR12020142" },
    { name := "TagsatzungAnberaumung", bestimmungen := "§§ 130, 131, 132, 132a, 133", kurz := "§§ 130, 131, …", nor := "NOR12020263" },
    { name := "TagsatzungErstreckung", bestimmungen := "§§ 134 bis 139", kurz := "§§ 134 bis 139", nor := "NOR40254131" },
    { name := "UnterbrechungAnwalt160", bestimmungen := "§§ 160 bis 162", kurz := "§§ 160 bis 162", nor := "NOR12020293" },
    { name := "UnterbrechungVerfahren", bestimmungen := "§§ 155 bis 159", kurz := "§§ 155 bis 159", nor := "NOR12020288" },
    { name := "UnterbrechungWirkung163", bestimmungen := "§§ 163 bis 167", kurz := "§§ 163 bis 167", nor := "NOR12020296" },
    { name := "UrkundenEchtheit311", bestimmungen := "§§ 311, 312, 313, 314, 315, 316", kurz := "§§ 311, 312, …", nor := "NOR40105049" },
    { name := "UrkundenVorlage299", bestimmungen := "§§ 299, 300, 301, 302, 303, 304", kurz := "§§ 299, 300, …", nor := "NOR40243662" },
    { name := "UrkundenVorlageVerweigerung305", bestimmungen := "§§ 305, 306, 307, 308, 309, 310", kurz := "§§ 305, 306, …", nor := "NOR12020441" },
    { name := "Urkundenbeweis292", bestimmungen := "§§ 292, 293, 294, 296, 297, 298", kurz := "§§ 292, 293, …", nor := "NOR40072247" },
    { name := "Verbindung187", bestimmungen := "§§ 187 bis 192", kurz := "§§ 187 bis 192", nor := "NOR12020320" },
    { name := "Verfahrensgang", bestimmungen := "§§ 27, 125, 126, 222, 244, 248, 464, 501, 502", kurz := "§§ 27, 125, …", nor := "NOR40106053" },
    { name := "Verfahrenshilfe", bestimmungen := "§§ 63, 64, 66, 71", kurz := "§§ 63, 64, 66, 71", nor := "NOR40132674" },
    { name := "Verfahrenshilfe69", bestimmungen := "§§ 69, 70, 72", kurz := "§§ 69, 70, 72", nor := "NOR40022187" },
    { name := "VerfahrenshilfeFristlauf", bestimmungen := "§ 73", kurz := "§ 73", nor := "NOR40030166" },
    { name := "Verfahrenshilfeverlauf62", bestimmungen := "§§ 62, 64a, 64b, 65, 67, 68", kurz := "§§ 62, 64a, …", nor := "NOR12020195" },
    { name := "Vergleich204", bestimmungen := "§§ 204, 206", kurz := "§§ 204, 206", nor := "NOR40041448" },
    { name := "VerhandlungsSchluss193", bestimmungen := "§ 193", kurz := "§ 193", nor := "NOR40030178" },
    { name := "Verhandlungsoeffentlichkeit171", bestimmungen := "§§ 171 bis 175", kurz := "§§ 171 bis 175", nor := "NOR12039002" },
    { name := "Verhandlungsprotokoll207", bestimmungen := "§§ 207, 208, 209", kurz := "§§ 207, 208, 209", nor := "NOR40243649" },
    { name := "VersaeumungWiedereinsetzung", bestimmungen := "§§ 144 bis 150, 152 bis 154", kurz := "§§ 144, 145, …", nor := "NOR12020277" },
    { name := "VorbereitendeTagsatzung257", bestimmungen := "§§ 257, 258, 259", kurz := "§§ 257, 258, 259", nor := "NOR40030237" },
    { name := "Wiedereroeffnung194", bestimmungen := "§§ 194, 195, 196", kurz := "§§ 194, 195, 196", nor := "NOR12020327" },
    { name := "ZeugenAusbleiben333", bestimmungen := "§§ 333, 334, 335, 336, 337, 338", kurz := "§§ 333, 334, …", nor := "NOR12020469" },
    { name := "ZeugenLadung327", bestimmungen := "§§ 327, 328, 329, 330, 331, 332", kurz := "§§ 327, 328, …", nor := "NOR12020463" },
    { name := "ZeugenRechtsmittel345", bestimmungen := "§§ 345, 348, 349, 350", kurz := "§§ 345, 348, 349, 350", nor := "NOR12020481" },
    { name := "ZeugenVernehmung339", bestimmungen := "§§ 339, 340, 341, 342, 343, 344", kurz := "§§ 339, 340, …", nor := "NOR12020475" },
    { name := "ZeugnisVerweigerung320", bestimmungen := "§§ 320, 322, 323, 324, 325, 326", kurz := "§§ 320, 322, …", nor := "NOR40271318" },
    { name := "ZustellungOeffentlichKurator", bestimmungen := "§§ 112, 115 bis 119", kurz := "§§ 112, 115 bis 119", nor := "NOR40007669" },
    { name := "ZustellungZivilprozess", bestimmungen := "§§ 87 bis 93", kurz := "§§ 87 bis 93", nor := "NOR40124563" },
    { name := "Zustellungsbevollmaechtigter", bestimmungen := "§§ 97 bis 100, 103, 106", kurz := "§§ 97 bis 100, 103, 106", nor := "NOR40105042" } ]

/-- Die 111 Verweise zwischen verschiedenen Modulen. -/
def verweise : List Verweis :=
  [ { von := "Augenschein368", nach := "UrkundenVorlage299", anzahl := 3, beispiel := "§ 369 → § 301" },
    { von := "Augenschein368", nach := "UrkundenVorlageVerweigerung305", anzahl := 3, beispiel := "§ 369 → § 305" },
    { von := "Augenschein368", nach := "ZeugenLadung327", anzahl := 1, beispiel := "§ 368 → § 332" },
    { von := "Auktorbenennung", nach := "Nebenintervention", anzahl := 2, beispiel := "§ 25 → § 18" },
    { von := "Bevollmaechtigte34", nach := "Auktorbenennung", anzahl := 1, beispiel := "§ 36 → § 25" },
    { von := "Beweisaufnahme276", nach := "VerhandlungsSchluss193", anzahl := 1, beispiel := "§ 278 → § 193" },
    { von := "BeweisaufnahmeAkten286", nach := "VerhandlungsSchluss193", anzahl := 1, beispiel := "§ 286 → § 193" },
    { von := "BeweisaufnahmeAusland290", nach := "Beweisaufnahme276", anzahl := 1, beispiel := "§ 291 → § 279" },
    { von := "BeweisaufnahmeAusland290", nach := "BeweisaufnahmeAkten286", anzahl := 1, beispiel := "§ 291 → § 286" },
    { von := "BeweisaufnahmeAusland290", nach := "BeweisaufnahmeRichter282", anzahl := 1, beispiel := "§ 291 → § 283" },
    { von := "BeweisaufnahmeRichter282", nach := "Beweisaufnahme276", anzahl := 1, beispiel := "§ 283 → § 279" },
    { von := "Beweisregeln266", nach := "Parteivernehmung371", anzahl := 1, beispiel := "§ 270 → § 371" },
    { von := "Beweissicherung384", nach := "Beweisregeln266", anzahl := 1, beispiel := "§ 389 → § 272" },
    { von := "ErneuerungUrkunden317", nach := "Prozessfaehigkeit", anzahl := 1, beispiel := "§ 319 → § 2" },
    { von := "ErneuerungUrkunden317", nach := "UrkundenEchtheit311", anzahl := 3, beispiel := "§ 319 → § 314" },
    { von := "ErneuerungUrkunden317", nach := "UrkundenVorlage299", anzahl := 6, beispiel := "§ 318 → § 303" },
    { von := "ErneuerungUrkunden317", nach := "UrkundenVorlageVerweigerung305", anzahl := 8, beispiel := "§ 318 → § 305" },
    { von := "ErneuerungUrkunden317", nach := "Urkundenbeweis292", anzahl := 1, beispiel := "§ 319 → § 298" },
    { von := "EuropaeischesMahnverfahren252", nach := "Klagebeantwortung239", anzahl := 1, beispiel := "§ 252 → § 240" },
    { von := "EuropaeischesMahnverfahren252", nach := "VersaeumungWiedereinsetzung", anzahl := 3, beispiel := "§ 252 → § 146" },
    { von := "EuropaeischesMahnverfahren252", nach := "VorbereitendeTagsatzung257", anzahl := 1, beispiel := "§ 252 → § 257" },
    { von := "Gutachtenserstattung357", nach := "BeweisaufnahmeAkten286", anzahl := 1, beispiel := "§ 360 → § 286" },
    { von := "Gutachtenserstattung357", nach := "Prozessleitung180", anzahl := 1, beispiel := "§ 363 → § 183" },
    { von := "Klage226", nach := "Prozesseinreden260", anzahl := 1, beispiel := "§ 230a → § 261" },
    { von := "Klage226", nach := "Prozessfaehigkeitsmangel", anzahl := 1, beispiel := "§ 230 → § 6" },
    { von := "Klagebeantwortung239", nach := "Klage226", anzahl := 2, beispiel := "§ 239 → § 229" },
    { von := "Klagsaenderung235", nach := "SchriftsatzVerbesserung", anzahl := 2, beispiel := "§ 235 → § 84" },
    { von := "Kosten", nach := "Prozessfaehigkeitsmangel", anzahl := 1, beispiel := "§ 43 → § 10" },
    { von := "Kostenentscheidung48", nach := "Beweisregeln266", anzahl := 2, beispiel := "§ 48 → § 273" },
    { von := "Kostenentscheidung48", nach := "Kosten", anzahl := 3, beispiel := "§ 50 → § 41" },
    { von := "Kostenentscheidung48", nach := "Kostentragung40", anzahl := 6, beispiel := "§ 50 → § 40" },
    { von := "Kostenentscheidung48", nach := "VerhandlungsSchluss193", anzahl := 1, beispiel := "§ 54 → § 193" },
    { von := "Kostentragung40", nach := "Kosten", anzahl := 1, beispiel := "§ 45a → § 43" },
    { von := "Mahnverfahren245", nach := "SchriftsatzInhalt", anzahl := 1, beispiel := "§ 250 → § 74" },
    { von := "Mahnverfahren245", nach := "SchriftsatzVerbesserung", anzahl := 1, beispiel := "§ 251 → § 84" },
    { von := "Mahnverfahren245", nach := "VorbereitendeTagsatzung257", anzahl := 1, beispiel := "§ 249 → § 257" },
    { von := "Nebenintervention", nach := "Streitgenossenschaft", anzahl := 1, beispiel := "§ 20 → § 14" },
    { von := "Parteieneid377", nach := "Beweisregeln266", anzahl := 1, beispiel := "§ 383 → § 272" },
    { von := "Parteieneid377", nach := "Parteivernehmung371", anzahl := 6, beispiel := "§ 380 → § 375" },
    { von := "Parteieneid377", nach := "ZeugenAusbleiben333", anzahl := 1, beispiel := "§ 377 → § 336" },
    { von := "Parteienvortraege176", nach := "Prozessleitung180", anzahl := 1, beispiel := "§ 179 → § 182a" },
    { von := "Parteienvortraege176", nach := "SchriftsatzInhalt", anzahl := 1, beispiel := "§ 177 → § 76" },
    { von := "Parteivernehmung371", nach := "ZeugenVernehmung339", anzahl := 4, beispiel := "§ 375 → § 340" },
    { von := "Parteivernehmung371", nach := "ZeugnisVerweigerung320", anzahl := 1, beispiel := "§ 372 → § 320" },
    { von := "Prozesseinreden260", nach := "Klagebeantwortung239", anzahl := 2, beispiel := "§ 260 → § 239" },
    { von := "Prozesseinreden260", nach := "TagsatzungErstreckung", anzahl := 1, beispiel := "§ 261 → § 138" },
    { von := "Prozesseinreden260", nach := "Verhandlungsprotokoll207", anzahl := 2, beispiel := "§ 265 → § 208" },
    { von := "Prozessfaehigkeitsmangel", nach := "Kosten", anzahl := 1, beispiel := "§ 10 → § 41" },
    { von := "Prozessleitung180", nach := "Parteieneid377", anzahl := 1, beispiel := "§ 180 → § 381" },
    { von := "Prozessleitung180", nach := "Prozesseinreden260", anzahl := 1, beispiel := "§ 182 → § 261" },
    { von := "Prozessleitung180", nach := "Verfahrensgang", anzahl := 1, beispiel := "§ 185 → § 27" },
    { von := "Prozessvertretung", nach := "Verfahrensgang", anzahl := 1, beispiel := "§ 29 → § 27" },
    { von := "Prozessvollmacht", nach := "Streitgenossenschaft", anzahl := 1, beispiel := "§ 31 → § 16" },
    { von := "Sachverstaendige351", nach := "ZeugenAusbleiben333", anzahl := 2, beispiel := "§ 354 → § 333" },
    { von := "Sachverstaendige351", nach := "ZeugnisVerweigerung320", anzahl := 1, beispiel := "§ 354 → § 326" },
    { von := "SachverstaendigenVerfahren364", nach := "Gutachtenserstattung357", anzahl := 1, beispiel := "§ 366 → § 360" },
    { von := "SachverstaendigenVerfahren364", nach := "Sachverstaendige351", anzahl := 1, beispiel := "§ 366 → § 352" },
    { von := "SachverstaendigenVerfahren364", nach := "ZeugenLadung327", anzahl := 1, beispiel := "§ 365 → § 332" },
    { von := "SchriftsatzInhalt", nach := "Prozessvertretung", anzahl := 1, beispiel := "§ 75 → § 28" },
    { von := "SchriftsatzVerbesserung", nach := "SchriftsatzInhalt", anzahl := 2, beispiel := "§ 84 → § 75" },
    { von := "SchriftsatzVerbesserung", nach := "VerfahrenshilfeFristlauf", anzahl := 1, beispiel := "§ 85 → § 73" },
    { von := "Sicherheitsleistung56", nach := "SchriftsatzInhalt", anzahl := 1, beispiel := "§ 59 → § 74" },
    { von := "TagsatzungAnberaumung", nach := "Beweisaufnahme276", anzahl := 1, beispiel := "§ 132a → § 277" },
    { von := "TagsatzungAnberaumung", nach := "Kostenentscheidung48", anzahl := 1, beispiel := "§ 132a → § 54" },
    { von := "TagsatzungAnberaumung", nach := "Verhandlungsprotokoll207", anzahl := 1, beispiel := "§ 132a → § 209" },
    { von := "TagsatzungAnberaumung", nach := "VorbereitendeTagsatzung257", anzahl := 1, beispiel := "§ 132a → § 258" },
    { von := "TagsatzungErstreckung", nach := "FristenFestsetzung", anzahl := 1, beispiel := "§ 136 → § 128" },
    { von := "TagsatzungErstreckung", nach := "TagsatzungAnberaumung", anzahl := 1, beispiel := "§ 134 → § 132a" },
    { von := "UnterbrechungAnwalt160", nach := "Bevollmaechtigte34", anzahl := 1, beispiel := "§ 160 → § 37" },
    { von := "UnterbrechungWirkung163", nach := "UnterbrechungAnwalt160", anzahl := 4, beispiel := "§ 165 → § 160" },
    { von := "UnterbrechungWirkung163", nach := "UnterbrechungVerfahren", anzahl := 6, beispiel := "§ 165 → § 155" },
    { von := "UrkundenVorlageVerweigerung305", nach := "Beweisaufnahme276", anzahl := 1, beispiel := "§ 309 → § 279" },
    { von := "UrkundenVorlageVerweigerung305", nach := "UrkundenVorlage299", anzahl := 2, beispiel := "§ 306 → § 299" },
    { von := "Urkundenbeweis292", nach := "Beweisregeln266", anzahl := 1, beispiel := "§ 296 → § 272" },
    { von := "Urkundenbeweis292", nach := "SchriftsatzInhalt", anzahl := 1, beispiel := "§ 297 → § 75" },
    { von := "Verbindung187", nach := "Klagebeantwortung239", anzahl := 1, beispiel := "§ 189 → § 239" },
    { von := "Verbindung187", nach := "Streitgenossenschaft", anzahl := 1, beispiel := "§ 190 → § 16" },
    { von := "Verfahrensgang", nach := "Beweisregeln266", anzahl := 1, beispiel := "§ 244 → § 269" },
    { von := "Verfahrensgang", nach := "Prozessvertretung", anzahl := 1, beispiel := "§ 27 → § 29" },
    { von := "Verfahrensgang", nach := "TagsatzungErstreckung", anzahl := 1, beispiel := "§ 222 → § 134" },
    { von := "Verfahrensgang", nach := "VerfahrenshilfeFristlauf", anzahl := 1, beispiel := "§ 464 → § 73" },
    { von := "Verfahrenshilfe", nach := "Parteieneid377", anzahl := 2, beispiel := "§ 66 → § 381" },
    { von := "Verfahrenshilfe", nach := "Prozessfaehigkeitsmangel", anzahl := 1, beispiel := "§ 64 → § 10" },
    { von := "Verfahrenshilfe", nach := "Prozessvollmacht", anzahl := 1, beispiel := "§ 64 → § 31" },
    { von := "Verfahrenshilfe", nach := "SchriftsatzVerbesserung", anzahl := 2, beispiel := "§ 66 → § 84" },
    { von := "Verfahrenshilfe69", nach := "Verfahrenshilfe", anzahl := 2, beispiel := "§ 69 → § 66" },
    { von := "Verfahrenshilfe69", nach := "Verfahrenshilfeverlauf62", anzahl := 3, beispiel := "§ 69 → § 68" },
    { von := "Verfahrenshilfeverlauf62", nach := "Parteieneid377", anzahl := 1, beispiel := "§ 68 → § 381" },
    { von := "Verfahrenshilfeverlauf62", nach := "Verfahrenshilfe", anzahl := 5, beispiel := "§ 64a → § 64" },
    { von := "Vergleich204", nach := "FristenFestsetzung", anzahl := 1, beispiel := "§ 204 → § 128" },
    { von := "Vergleich204", nach := "TagsatzungErstreckung", anzahl := 1, beispiel := "§ 204 → § 134" },
    { von := "Verhandlungsoeffentlichkeit171", nach := "TagsatzungAnberaumung", anzahl := 1, beispiel := "§ 171 → § 132" },
    { von := "Verhandlungsprotokoll207", nach := "ProtokollWiderspruch210", anzahl := 1, beispiel := "§ 207 → § 210" },
    { von := "VorbereitendeTagsatzung257", nach := "Klage226", anzahl := 1, beispiel := "§ 257 → § 229" },
    { von := "VorbereitendeTagsatzung257", nach := "Klagsaenderung235", anzahl := 1, beispiel := "§ 259 → § 236" },
    { von := "VorbereitendeTagsatzung257", nach := "Parteienvortraege176", anzahl := 3, beispiel := "§ 258 → § 177" },
    { von := "VorbereitendeTagsatzung257", nach := "Prozessleitung180", anzahl := 1, beispiel := "§ 257 → § 180" },
    { von := "Wiedereroeffnung194", nach := "Prozessleitung180", anzahl := 8, beispiel := "§ 195 → § 180" },
    { von := "Wiedereroeffnung194", nach := "Verbindung187", anzahl := 6, beispiel := "§ 195 → § 187" },
    { von := "Wiedereroeffnung194", nach := "VerhandlungsSchluss193", anzahl := 2, beispiel := "§ 194 → § 193" },
    { von := "ZeugenAusbleiben333", nach := "Beweisaufnahme276", anzahl := 1, beispiel := "§ 335 → § 279" },
    { von := "ZeugenAusbleiben333", nach := "ZeugnisVerweigerung320", anzahl := 1, beispiel := "§ 334 → § 326" },
    { von := "ZeugenLadung327", nach := "Beweisaufnahme276", anzahl := 1, beispiel := "§ 332 → § 279" },
    { von := "ZeugenRechtsmittel345", nach := "ZeugenAusbleiben333", anzahl := 2, beispiel := "§ 349 → § 335" },
    { von := "ZeugenRechtsmittel345", nach := "ZeugenLadung327", anzahl := 1, beispiel := "§ 349 → § 332" },
    { von := "ZeugenRechtsmittel345", nach := "ZeugenVernehmung339", anzahl := 4, beispiel := "§ 349 → § 339" },
    { von := "ZeugenVernehmung339", nach := "BeweisaufnahmeAkten286", anzahl := 1, beispiel := "§ 341 → § 289" },
    { von := "ZeugenVernehmung339", nach := "SchriftsatzInhalt", anzahl := 1, beispiel := "§ 340 → § 76" },
    { von := "ZustellungOeffentlichKurator", nach := "Prozessfaehigkeitsmangel", anzahl := 1, beispiel := "§ 116 → § 9" },
    { von := "ZustellungZivilprozess", nach := "Bevollmaechtigte34", anzahl := 1, beispiel := "§ 93 → § 36" },
    { von := "ZustellungZivilprozess", nach := "ZustellungOeffentlichKurator", anzahl := 1, beispiel := "§ 92 → § 115" } ]

end AustrianLawLean.ZPO.DiagrammVerweiseDaten
