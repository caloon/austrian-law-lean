import AustrianLawLean.Gruppen.NotarstellenDaten

/-!
# Gruppe ‚Notarstellen-Verordnungen‘: Sätze über die ganze Liste

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Instanzen (`Notarstellen.daten`, erzeugt von `tools/gruppen_formal.py` aus dem RIS,
Fassung vom 16. 12. 2026) und die Prüffunktionen (`AustrianLawLean/Gruppen/Notarstellen.lean`) sind getrennt von diesen Sätzen. Die Rechtsgrundlagen
(§ 9 NO, § 11 Abs 1 BGBlG 2004) stehen im Kopf von `AustrianLawLean/Gruppen/Notarstellen.lean`. Jeder Satz hat drei Ausgänge (`ja`, `nein`, `offen`); was die
Verordnung nicht sagt, ist `offen`, nicht ‚erfüllt‘. Die Reihenfolge der Liste ist das Inkrafttreten, bei gleichem Tag die Gesetzesnummer des RIS.

## Befunde

* **Bestand (`bestand_zaehlt`):** 244 Verordnungen (242 im BGBl, 2 im JMVBl von 1885 und 1887), 255 Maßnahmen (239 Errichtungen, 10 Verlegungen,
  6 Auflassungen) und 2 Verfahrensverordnungen. Alle 244 Wortlaute sind gelesen (`massnahmen` ist nie `none`). Kein Amtssitz wird in dieser Gruppe mit
  Ordnungszahl und Zahl doppelt errichtet.
* **Inkrafttreten (`inkraft_stimmt`, `inkraft_nach_kundmachung`):** Bei allen 242 Verordnungen im BGBl ist das Inkrafttreten nach dem RIS der Folgetag der
  Ausgabe des Stücks (§ 11 Abs 1 BGBlG 2004; für die Jahrgänge davor als Annahme, siehe Modulkopf), außer bei einer: BGBl. Nr. 276/1963 (Gesetzesnummer 20010390)
  sagt selbst ‚mit 1. Juli 1964‘, und das RIS führt diesen Tag. Die 2 Verordnungen im JMVBl haben keinen Tag der Ausgabe (`offen`).
* **Rückwirkung (`rueckwirkung_genau_eine`):** Genau eine Maßnahme wirkt auf einen Tag vor dem Inkrafttreten ihrer Verordnung zurück: Die Auflassung der
  Notarstelle in Geras in BGBl. II Nr. 374/2001 gilt ‚mit Ablauf des 16. Oktober 2001‘ (also ab 17. 10.), die Verordnung ist am 23. 10. 2001
  ausgegeben und tritt am 24. 10. 2001 in Kraft. Ob eine Verordnung nach § 9 NO zurückwirken darf, sagt das Gesetz nicht: Das Ergebnis ist `offen`, kein Fund für
  `site/fehler/`. 7 Maßnahmen in 5 Verordnungen von 1947 bis 1963 nennen keinen Tag der Wirksamkeit (`offen`).
* **Ermächtigung (`ermaechtigung_9`, `fassung_nicht_juenger`):** Alle 242 Verordnungen im BGBl nennen § 9 NO; bei 82 steht die Fassung (BGBl. der letzten Änderung) im
  Eingang, keine ist jünger als die Verordnung selbst.
* **Kurztitel gegen Wortlaut (`titel_art_stimmt`, `titel_nennt_orte`):** Die Art im Kurztitel stimmt bei 243 von 244; ‚Notarstellen im Sprengel des
  Landesgerichtes für Zivilrechtssachen Wien‘ (BGBl. Nr. 81/1959) nennt keine Art. Die Orte im Kurztitel decken alle Amtssitze und alten Orte
  im Wortlaut (241, 3 offen). Bei BGBl. II Nr. 55/2007 nennt der Kurztitel nur ‚Graz‘, der Wortlaut die Amtssitze Gratkorn, Kalsdorf bei Graz und Unterpremstätten im Sprengel Graz (gedeckt nur nach einer Lesart, siehe `ortImTitel`).
* **Stellenzahl je Sprengel (`sprengel_bedarf`, `sprengel_nie_negativ`):** In 15 von 16 Sprengeln (Kreisgerichte von vor 1993 mit den Landesgerichten
  zusammengeführt) bleibt die Fortschreibung (Errichtungen plus, Auflassungen minus, Verlegungen neutral) ohne Anfangsbestand nicht negativ. Im Sprengel
  ‚Landesgericht für Zivilrechtssachen Wien‘ setzen die Auflassungen voraus, dass dort vor der ersten Verordnung der Gruppe mindestens 3 Stellen bestanden;
  der Anfangsbestand ist unbekannt, das Ergebnis dort ist `offen`, nicht ‚erfüllt‘. Mit Anfangsbestand 3 wäre es `ja`, mit 2 `nein`.
* **Stelle vorhanden (`stelle_vorhanden`):** Von 14 Verordnungen mit Verlegung oder Auflassung setzen 4 eine Stelle am alten Ort voraus, die eine frühere
  Verordnung der Gruppe errichtet hat (`ja`), 10 nicht (`offen`: Anfangsbestand unbekannt). Keine verletzt es.
* **Ordnungszahl (`ordnung_lesart`):** Liest man die Ordnungszahl im Kurztitel (‚einer vierten Notarstelle‘) als Zahl der Stellen am Amtssitz nach der
  Errichtung (Lesart `ordnungIstStellenzahl`, das Gesetz sagt es nicht), ist sie bei 46 Verordnungen mit der Fortschreibung vereinbar (`ja`), bei 184 nicht prüfbar
  (`offen`: der Stand am Amtssitz ist vorher nicht bekannt) und bei keiner widersprüchlich. Ohne die Lesart sind alle 230 Errichtungen `offen`.
* **Doppelte (`doppelte_sichtbar`):** Genau ein Schlüssel (Art, Sprengel, Amtssitz, Tag) kommt zweimal vor: die Errichtung einer Notarstelle in Wien-Döbling mit
  Wirksamkeit am 1. 2. 1992. Es sind zwei Verordnungen mit verschiedener Ordnungszahl (dritte und vierte Stelle), kein Doppel derselben Maßnahme. Mit der
  Ordnungszahl im Schlüssel gibt es keine Doppelten, auch nicht bei der Fundstelle, der Gesetzesnummer und der Dokumentnummer.
* **Sprengel ist Gerichtsbezirk (`sprengel_ohne_liste_offen`):** Die Verordnungen nennen den Sprengel eines Landesgerichts, nicht eines Gerichtsbezirks, und im Projekt
  gibt es keine Liste der Gerichte: alle 244 Ergebnisse sind `offen`. Mit einer Liste (Gegenprobe) schlägt die Prüfung an.

## Nicht modelliert

* Ob eine Maßnahme ‚erforderlich‘ war (§ 9 Abs 1 NO) und ob das Gutachten der Notariatskammer vorlag (§ 9 Abs 2 NO): steht in keiner Verordnung.
* Der Anfangsbestand der Stellen vor der ersten Verordnung der Gruppe; die Zahl der Stellen eines Sprengels heute.
* Ob eine Verlegung innerhalb eines Sprengels bleibt: Die Verordnung nennt einen Sprengel; die Stellenzahl des Sprengels ändert eine Verlegung deshalb nicht.
* Die Reihenfolge innerhalb eines Tages: Zwei Maßnahmen mit gleichem Inkrafttreten werden in der Reihenfolge der Gesetzesnummer fortgeschrieben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 244 Notarstellen-Verordnungen, Kundmachung, Rückwirkung, Stellenzahl und Doppelte als Sätze über die ganze Liste | `bestand_zaehlt`, `inkraft_stimmt`, `rueckwirkung_genau_eine`, `sprengel_bedarf_wien`, `doppelte_sichtbar`

namespace AustrianLawLean.Gruppen.Notarstellen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Bestand:** 244 Verordnungen, alle gelesen, 255 Maßnahmen an Stellen (239 Errichtungen, 10 Verlegungen, 6 Auflassungen), 2 Verfahrensverordnungen. -/
theorem bestand_zaehlt :
    daten.length = 244 ∧ daten.all (·.massnahmen.isSome) = true ∧ (alleMassnahmen daten).length = 255 ∧
    ((alleMassnahmen daten).filter (·.art == Art.errichten)).length = 239 ∧
    ((alleMassnahmen daten).filter (·.art == Art.verlegen)).length = 10 ∧
    ((alleMassnahmen daten).filter (·.art == Art.auflassen)).length = 6 ∧
    (daten.filter fun v => (v.massnahmen.getD []).any (·.art == Art.verfahren)).length = 2 := by decide +kernel

/-- **Satz (Kundmachung und Inkrafttreten):** Bei 242 Verordnungen tritt die Verordnung am Folgetag der Ausgabe in Kraft (oder an dem Tag, den ihr Wortlaut nennt);
bei den 2 Verordnungen im JMVBl gibt es keinen Tag der Ausgabe. Keine verletzt es. -/
theorem inkraft_stimmt :
    zaehle daten inkraftStimmt ja = 242 ∧ zaehle daten inkraftStimmt nein = 0 ∧ zaehle daten inkraftStimmt offen = 2 := by decide +kernel

/-- **Satz (Inkrafttreten nach der Kundmachung):** Bei allen 242 Verordnungen im BGBl liegt das Inkrafttreten nach dem Tag der Ausgabe. -/
theorem inkraft_nach_kundmachung :
    zaehle daten inkraftNachKundmachung ja = 242 ∧ zaehle daten inkraftNachKundmachung nein = 0 ∧
    zaehle daten inkraftNachKundmachung offen = 2 := by decide +kernel

/-- Wo der Titel ein Datum der Verordnung trägt (57 Verordnungen bis 1996), liegt es nicht nach dem Tag der Ausgabe; die Verordnungen ab 1997 tragen kein Datum (`offen`). -/
theorem verordnet_vor_ausgabe :
    zaehle daten verordnetVorAusgabe ja = 57 ∧ zaehle daten verordnetVorAusgabe nein = 0 ∧
    zaehle daten verordnetVorAusgabe offen = 187 := by decide +kernel

/-- Die einzige Verordnung, deren Wortlaut einen eigenen Tag des Inkrafttretens nennt, ist BGBl. Nr. 276/1963. -/
theorem inkraft_text_nur_276_1963 : (daten.filter fun v => v.inkraftText.isSome).map (·.gesetzesnummer) = ["20010390"] := by decide +kernel

/-- **Satz (Wirksamkeit nicht vor dem Inkrafttreten):** 236 Verordnungen haben nur Maßnahmen, die ab dem Inkrafttreten wirken; 8 sind `offen` (2 Verfahren, 5 mit
Maßnahmen ohne Tag der Wirksamkeit, 1 mit Rückwirkung); keine ist verletzt. -/
theorem wirksam_nach_inkraft :
    zaehle daten wirksamNachInkraft ja = 236 ∧ zaehle daten wirksamNachInkraft nein = 0 ∧ zaehle daten wirksamNachInkraft offen = 8 := by decide +kernel

/-- **Satz (Rückwirkung):** Genau eine Verordnung (BGBl. II Nr. 374/2001, Auflassung Geras) wirkt zurück. -/
theorem rueckwirkung_genau_eine : (daten.filter wirktZurueck).map (·.gesetzesnummer) = ["20001615"] := by decide +kernel

/-- Sieben Maßnahmen haben keinen Tag der Wirksamkeit im Wortlaut (fünf Verordnungen von 1947 bis 1963). -/
theorem massnahmen_ohne_tag :
    ((alleMassnahmen daten).filter (·.wirkung.isNone)).length = 7 ∧
    (daten.filter fun v => (alleMassnahmen [v]).any (·.wirkung.isNone)).length = 5 := by decide +kernel

/-- **Satz (Ermächtigung):** Alle 242 Verordnungen im BGBl nennen § 9 NO; die 2 im JMVBl haben keinen Eingang. -/
theorem ermaechtigung_9 :
    zaehle daten ermaechtigungParagraph9 ja = 242 ∧ zaehle daten ermaechtigungParagraph9 nein = 0 ∧
    zaehle daten ermaechtigungParagraph9 offen = 2 := by decide +kernel

/-- Wo der Eingang eine Fassung nennt (82), ist sie nicht jünger als die Verordnung; 162 nennen keine. -/
theorem fassung_nicht_juenger :
    zaehle daten fassungNichtJuenger ja = 82 ∧ zaehle daten fassungNichtJuenger nein = 0 ∧
    zaehle daten fassungNichtJuenger offen = 162 := by decide +kernel

/-- **Satz (Kurztitel, Art):** Die Art im Kurztitel stimmt mit dem Wortlaut bei 243 Verordnungen; BGBl. Nr. 81/1959 nennt im Kurztitel keine Art (`offen`). -/
theorem titel_art_stimmt :
    zaehle daten titelArtStimmt ja = 243 ∧ zaehle daten titelArtStimmt nein = 0 ∧ zaehle daten titelArtStimmt offen = 1 := by decide +kernel

/-- **Satz (Kurztitel, Orte):** Alle Orte des Wortlauts stehen im Kurztitel (241); die 2 Verfahrensverordnungen und BGBl. Nr. 81/1959 nennen keine (`offen`). -/
theorem titel_nennt_orte :
    zaehle daten titelNenntOrte ja = 241 ∧ zaehle daten titelNenntOrte nein = 0 ∧ zaehle daten titelNenntOrte offen = 3 := by decide +kernel

/-! ## Stellenzahl -/

/-- **Satz (Stellenzahl je Sprengel):** Nur im Sprengel ‚Landesgericht für Zivilrechtssachen Wien‘ setzt die Fortschreibung einen Anfangsbestand voraus, und zwar
mindestens 3 Stellen. -/
theorem sprengel_bedarf_wien : sprengelBedarf daten = [("Landesgericht für Zivilrechtssachen Wien", 3)] := by decide +kernel

/-- Ohne bekannten Anfangsbestand sind 15 der 16 Sprengel `ja` und Wien `offen`, keiner `nein`; mit Anfangsbestand 3 in Wien sind alle 16 `ja`, mit 2 ist Wien `nein`. -/
theorem sprengel_nie_negativ :
    (sprengelErgebnisse (fun _ => none) daten).length = 16 ∧
    anzahlW (sprengelErgebnisse (fun _ => none) daten) ja = 15 ∧
    anzahlW (sprengelErgebnisse (fun _ => none) daten) offen = 1 ∧
    anzahlW (sprengelErgebnisse (fun _ => none) daten) nein = 0 ∧
    anzahlW (sprengelErgebnisse (fun s => if s == "Landesgericht für Zivilrechtssachen Wien" then some 3 else none) daten) ja = 16 ∧
    anzahlW (sprengelErgebnisse (fun s => if s == "Landesgericht für Zivilrechtssachen Wien" then some 2 else none) daten) nein = 1 := by
  decide +kernel

/-- **Satz (Stelle vorhanden):** Bei Verlegung und Auflassung sind von 14 Verordnungen 4 durch eine frühere Errichtung der Gruppe gedeckt (`ja`), 10 `offen`
(Anfangsbestand unbekannt), keine `nein`. Die Lesart der Ordnungszahl ändert daran nichts. -/
theorem stelle_vorhanden :
    anzahl (stelleErgebnisse .ohne daten) ja = 4 ∧ anzahl (stelleErgebnisse .ohne daten) nein = 0 ∧
    anzahl (stelleErgebnisse .ohne daten) offen = 10 ∧
    anzahl (stelleErgebnisse .ordnungIstStellenzahl daten) ja = 4 ∧ anzahl (stelleErgebnisse .ordnungIstStellenzahl daten) nein = 0 ∧
    anzahl (stelleErgebnisse .ordnungIstStellenzahl daten) offen = 10 := by decide +kernel

/-- **Satz (Ordnungszahl, ausdrückliche Lesart):** Unter der Lesart `ordnungIstStellenzahl` ist die Ordnungszahl bei 46 Errichtungs-Verordnungen mit der
Fortschreibung vereinbar, bei 184 nicht prüfbar und bei keiner widersprüchlich; ohne die Lesart sind alle 230 `offen`. -/
theorem ordnung_lesart :
    anzahl (ordnungErgebnisse .ordnungIstStellenzahl daten) ja = 46 ∧ anzahl (ordnungErgebnisse .ordnungIstStellenzahl daten) nein = 0 ∧
    anzahl (ordnungErgebnisse .ordnungIstStellenzahl daten) offen = 184 ∧
    anzahl (ordnungErgebnisse .ohne daten) ja = 0 ∧ anzahl (ordnungErgebnisse .ohne daten) nein = 0 ∧
    anzahl (ordnungErgebnisse .ohne daten) offen = 230 := by decide +kernel

/-! ## Doppelte -/

/-- Der Schlüssel der Errichtung in Wien-Döbling am 1. 2. 1992. -/
def doeblingSchluessel : Option Wirkung × Art × Option String × Option String × Option String :=
  (some (.ab ⟨1992, 2, 1⟩), .errichten, some "Landesgericht für Zivilrechtssachen Wien", some "Wien-Döbling", none)

/-- **Satz (Doppelte sichtbar):** Genau ein Schlüssel (Art, Sprengel, Amtssitz, alter Ort, Tag) kommt mehr als einmal vor, die Errichtung in Wien-Döbling
am 1. 2. 1992. Mit Ordnungszahl und Nummer der alten Stelle im Schlüssel gibt es keine Doppelten, und Fundstelle, Gesetzesnummer (mit Inkrafttreten) und Dokumentnummer (mit Inkrafttreten) sind
je Verordnung einmalig. -/
theorem doppelte_sichtbar :
    mehrfach schluesselNr ((alleMassnahmen daten).map schluessel) = [doeblingSchluessel] ∧
    ohneDoppelte schluesselGenauNr ((alleMassnahmen daten).map schluesselGenau) = true ∧
    ohneDoppelte verordnungNr (daten.map verordnungSchluessel) = true ∧ ohneDoppelte verordnungNr (daten.map norSchluessel) = true ∧
    ohneDoppelte organNr (daten.map (·.organ)) = true := by decide +kernel

/-! ## Sprengel -/

/-- **Satz (Sprengel ist Gerichtsbezirk, ohne Liste):** Ohne Liste der Gerichte im Projekt sind alle 244 Ergebnisse `offen`. -/
theorem sprengel_ohne_liste_offen :
    zaehle daten (sprengelGeprueft none) offen = 244 ∧ zaehle daten (sprengelGeprueft none) ja = 0 ∧
    zaehle daten (sprengelGeprueft none) nein = 0 := by decide +kernel

/-- Alle 255 Maßnahmen haben einen Sprengel. -/
theorem alle_haben_sprengel : (alleMassnahmen daten).all (·.sprengel.isSome) = true := by decide +kernel

/-! ## Gegenproben: Die Prüfungen erreichen jeden Ausgang -/

/-- Eine erfundene Verordnung vom 2. 5. 1990 (ausgegeben am 12. 5. 1990, in Kraft am 13. 5. 1990), die am 1. 6. 1990 eine zweite Notarstelle in ‚Musterstadt‘ errichtet. -/
def muster : Verordnung :=
  { titel := "Errichtung einer zweiten Notarstelle in Musterstadt", organ := .bgbl ⟨BglTeil.alt, 1, 1990⟩, gesetzesnummer := "0", nor := "NOR0",
    bestimmungen := [], verordnet := some ⟨1990, 5, 2⟩, ausgabe := some ⟨1990, 5, 12⟩, inkraft := ⟨1990, 5, 13⟩, inkraftText := none,
    grundlage := some ⟨9, some ⟨BglTeil.alt, 5, 1989⟩⟩, titelArten := some [.errichten], titelOrte := some ["Musterstadt"],
    massnahmen := some [⟨.errichten, some "Landesgericht Muster", some "Musterstadt", none, none, some 1, some 2, some (.ab ⟨1990, 6, 1⟩)⟩] }

/-- Die Maßnahme des Musters. -/
def musterMassnahme : Massnahme := ⟨.errichten, some "Landesgericht Muster", some "Musterstadt", none, none, some 1, some 2, some (.ab ⟨1990, 6, 1⟩)⟩

/-- Kundmachung und Inkrafttreten: das Muster stimmt; ein Tag daneben (vor oder nach), ein eigener Tag im Wortlaut, fehlende Ausgabe, Ausgabe nach dem Inkrafttreten. -/
theorem kundmachung_gegenproben :
    inkraftStimmt muster = ja ∧ inkraftStimmt { muster with inkraft := ⟨1990, 5, 14⟩ } = nein ∧
    inkraftStimmt { muster with inkraft := ⟨1990, 5, 12⟩ } = nein ∧
    inkraftStimmt { muster with inkraft := ⟨1990, 7, 1⟩, inkraftText := some ⟨1990, 7, 1⟩ } = ja ∧
    inkraftStimmt { muster with inkraft := ⟨1990, 7, 1⟩, inkraftText := some ⟨1990, 7, 2⟩ } = nein ∧
    inkraftStimmt { muster with ausgabe := none } = offen ∧
    inkraftNachKundmachung muster = ja ∧ inkraftNachKundmachung { muster with inkraft := ⟨1990, 5, 12⟩ } = nein ∧
    inkraftNachKundmachung { muster with ausgabe := none } = offen ∧
    verordnetVorAusgabe muster = ja ∧ verordnetVorAusgabe { muster with verordnet := some ⟨1990, 5, 12⟩ } = ja ∧
    verordnetVorAusgabe { muster with verordnet := some ⟨1990, 5, 13⟩ } = nein ∧ verordnetVorAusgabe { muster with verordnet := none } = offen ∧
    -- Jahreswechsel und Schalttag: der Folgetag wird nach dem Kalender gebildet
    inkraftStimmt { muster with ausgabe := some ⟨1990, 12, 31⟩, inkraft := ⟨1991, 1, 1⟩ } = ja ∧
    inkraftStimmt { muster with ausgabe := some ⟨1992, 2, 28⟩, inkraft := ⟨1992, 2, 29⟩ } = ja ∧
    inkraftStimmt { muster with ausgabe := some ⟨1991, 2, 28⟩, inkraft := ⟨1991, 3, 1⟩ } = ja := by decide +kernel

/-- Wirksamkeit gegen Inkrafttreten, Grenztage: ‚ab 13. 5.‘ und ‚mit Ablauf des 12. 5.‘ treffen genau das Inkrafttreten (`ja`); ‚ab 12. 5.‘ und ‚mit Ablauf des 11. 5.‘ liegen
einen Tag davor (Rückwirkung, `offen`, nie `nein`); ohne Tag `offen`; die Rückwirkung wird als solche erkannt. -/
theorem wirkung_gegenproben :
    wirksamNachInkraft muster = ja ∧
    wirksamNachInkraft { muster with massnahmen := some [{ musterMassnahme with wirkung := some (.ab ⟨1990, 5, 13⟩) }] } = ja ∧
    wirksamNachInkraft { muster with massnahmen := some [{ musterMassnahme with wirkung := some (.nachAblauf ⟨1990, 5, 12⟩) }] } = ja ∧
    wirksamNachInkraft { muster with massnahmen := some [{ musterMassnahme with wirkung := some (.ab ⟨1990, 5, 12⟩) }] } = offen ∧
    wirksamNachInkraft { muster with massnahmen := some [{ musterMassnahme with wirkung := some (.nachAblauf ⟨1990, 5, 11⟩) }] } = offen ∧
    wirksamNachInkraft { muster with massnahmen := some [{ musterMassnahme with wirkung := none }] } = offen ∧
    wirksamNachInkraft { muster with massnahmen := none } = offen ∧
    wirktZurueck muster = false ∧
    wirktZurueck { muster with massnahmen := some [{ musterMassnahme with wirkung := some (.ab ⟨1990, 5, 12⟩) }] } = true ∧
    wirktZurueck { muster with massnahmen := some [{ musterMassnahme with wirkung := some (.nachAblauf ⟨1990, 5, 11⟩) }] } = true ∧
    wirktZurueck { muster with massnahmen := some [{ musterMassnahme with wirkung := some (.nachAblauf ⟨1990, 5, 12⟩) }] } = false ∧
    (Wirkung.nachAblauf ⟨1990, 12, 31⟩).tag = ⟨1991, 1, 1⟩ ∧ (Wirkung.nachAblauf ⟨1992, 2, 28⟩).tag = ⟨1992, 2, 29⟩ := by decide +kernel

/-- Ermächtigung, Fassung, Kurztitel: das Muster stimmt; ein anderer Paragraph, eine jüngere Fassung, eine andere Art oder ein fremder Ort im Wortlaut schlagen an;
fehlender Eingang oder Kurztitel ohne Angabe sind `offen`. Der Ort ‚Wien-Innere Stadt‘ im Wortlaut deckt der Kurztitel ‚Wien‘ ab, und ein Ort im Sprengel, dessen Namen der Kurztitel nennt, ebenso. -/
theorem titel_gegenproben :
    ermaechtigungParagraph9 muster = ja ∧ ermaechtigungParagraph9 { muster with grundlage := some ⟨10, none⟩ } = nein ∧
    ermaechtigungParagraph9 { muster with grundlage := none } = offen ∧
    ermaechtigungParagraph9 { muster with massnahmen := some [⟨.verfahren, none, none, none, none, none, none, none⟩] } = offen ∧
    fassungNichtJuenger muster = ja ∧ fassungNichtJuenger { muster with grundlage := some ⟨9, some ⟨BglTeil.alt, 5, 1990⟩⟩ } = ja ∧
    fassungNichtJuenger { muster with grundlage := some ⟨9, some ⟨BglTeil.alt, 5, 1991⟩⟩ } = nein ∧
    fassungNichtJuenger { muster with grundlage := some ⟨9, none⟩ } = offen ∧
    titelArtStimmt muster = ja ∧ titelArtStimmt { muster with titelArten := some [.auflassen] } = nein ∧
    titelArtStimmt { muster with titelArten := some [.errichten, .auflassen] } = nein ∧ titelArtStimmt { muster with titelArten := none } = offen ∧
    titelNenntOrte muster = ja ∧ titelNenntOrte { muster with titelOrte := some ["Nirgendwo"] } = nein ∧
    titelNenntOrte { muster with titelOrte := none } = offen ∧
    titelNenntOrte { muster with titelOrte := some ["Wien"], massnahmen := some [{ musterMassnahme with ort := some "Wien-Innere Stadt" }] } = ja ∧
    titelNenntOrte { muster with titelOrte := some ["Wien"], massnahmen := some [{ musterMassnahme with ort := some "Wienerwald" }] } = nein ∧
    titelNenntOrte { muster with titelOrte := some ["Graz"], massnahmen := some [{ musterMassnahme with sprengel := some "Landesgericht für Zivilrechtssachen Graz", ort := some "Gratkorn" }] } = ja ∧
    titelNenntOrte { muster with titelOrte := some ["Graz"], massnahmen := some [{ musterMassnahme with sprengel := some "Landesgericht Linz", ort := some "Gratkorn" }] } = nein := by decide +kernel

/-- Eine Errichtung (Ordnungszahl 1, Zahl 1) in `o`. -/
def errichtungIn (o : String) (n : Nat) : Verordnung := { muster with massnahmen := some [{ musterMassnahme with ort := some o, ordnung := some n }] }

/-- Eine Verlegung der Stelle von `von` nach `nach`. -/
def verlegungVon (von nach : String) : Verordnung :=
  { muster with massnahmen := some [{ musterMassnahme with art := .verlegen, ort := some nach, von := some von, ordnung := none }] }

/-- Eine Auflassung der Stelle in `von`. -/
def auflassungVon (von : String) : Verordnung :=
  { muster with massnahmen := some [{ musterMassnahme with art := .auflassen, ort := none, von := some von, ordnung := none }] }

/-- Fortschreibung am Amtssitz mit erfundenen Folgen: Die erste Errichtung ist `offen` (Stand unbekannt), die zweite mit Ordnungszahl 2 `ja`, mit Ordnungszahl 3
`nein`; ohne die Lesart bleibt alles `offen`. Eine Verlegung aus einem Ort, an dem nichts bekannt ist, ist `offen`; nach einer Errichtung `ja`; aus einem Ort, dessen
Stand genau 0 ist (die einzige Stelle ist schon verlegt), `nein`. Die verlegte Stelle erscheint am neuen Ort (eine Auflassung dort ist `ja`). -/
theorem fortschreibung_gegenproben :
    ordnungErgebnisse .ordnungIstStellenzahl [errichtungIn "A" 1, errichtungIn "A" 2] = [some offen, some ja] ∧
    ordnungErgebnisse .ordnungIstStellenzahl [errichtungIn "A" 1, errichtungIn "A" 3] = [some offen, some nein] ∧
    ordnungErgebnisse .ordnungIstStellenzahl [errichtungIn "A" 1, errichtungIn "B" 2] = [some offen, some offen] ∧
    ordnungErgebnisse .ohne [errichtungIn "A" 1, errichtungIn "A" 2] = [some offen, some offen] ∧
    stelleErgebnisse .ohne [verlegungVon "A" "B"] = [some offen] ∧
    stelleErgebnisse .ohne [errichtungIn "A" 1, verlegungVon "A" "B"] = [none, some ja] ∧
    stelleErgebnisse .ordnungIstStellenzahl [errichtungIn "A" 1, verlegungVon "A" "B", verlegungVon "A" "C"] = [none, some ja, some nein] ∧
    stelleErgebnisse .ordnungIstStellenzahl [errichtungIn "A" 1, verlegungVon "A" "B", auflassungVon "B"] = [none, some ja, some ja] ∧
    stelleErgebnisse .ohne [errichtungIn "A" 1, auflassungVon "A", auflassungVon "A"] = [none, some ja, some offen] ∧
    stelleErgebnisse .ordnungIstStellenzahl [errichtungIn "A" 1, auflassungVon "A", auflassungVon "A"] = [none, some ja, some nein] := by decide +kernel

/-- Stellenzahl im Sprengel mit erfundenen Folgen: Zuerst eine Auflassung, dann eine Errichtung verlangt Anfangsbestand 1; erst die Errichtung, dann die Auflassung nicht;
die Verlegung ändert nichts; ‚Kreisgericht X‘ und ‚Landesgericht X‘ sind derselbe Sprengel; fehlt die Zahl, ist das Ergebnis `offen`. -/
theorem sprengel_gegenproben :
    sprengelBedarf [auflassungVon "A", errichtungIn "A" 1] = [("Landesgericht Muster", 1)] ∧
    sprengelBedarf [errichtungIn "A" 1, auflassungVon "A"] = [] ∧
    sprengelBedarf [errichtungIn "A" 1, verlegungVon "A" "B", auflassungVon "B"] = [] ∧
    sprengelBedarf [auflassungVon "A", { errichtungIn "A" 1 with massnahmen := some [{ musterMassnahme with sprengel := some "Kreisgericht Muster" }] }] = [("Landesgericht Muster", 1)] ∧
    (sprengelZustand [auflassungVon "A", auflassungVon "A", errichtungIn "A" 1]).map (·.2.mind) = [-2] ∧
    sprengelErgebnisse (fun _ => some 5) [{ muster with massnahmen := some [{ musterMassnahme with zahl := none }] }] = [offen] ∧
    sprengelErgebnisse (fun _ => some 1) [auflassungVon "A"] = [ja] ∧
    sprengelErgebnisse (fun _ => some 0) [auflassungVon "A"] = [nein] ∧
    sprengelErgebnisse (fun _ => none) [auflassungVon "A"] = [offen] ∧
    sprengelSchluessel "Kreisgericht Wels" = "Landesgericht Wels" ∧ sprengelSchluessel "Landesgericht Wels" = "Landesgericht Wels" := by decide +kernel

/-- Sprengel gegen eine Liste: In der Liste `ja`, nicht in der Liste `nein`, ohne Liste oder ohne Sprengel `offen`; die Verfahrensverordnung ist `offen`. -/
theorem sprengel_liste_gegenproben :
    sprengelGeprueft (some ["Landesgericht Muster"]) muster = ja ∧ sprengelGeprueft (some ["Landesgericht Linz"]) muster = nein ∧
    sprengelGeprueft (some ["Landesgericht Muster"]) { muster with massnahmen := some [{ musterMassnahme with sprengel := some "Kreisgericht Muster" }] } = ja ∧
    sprengelGeprueft none muster = offen ∧
    sprengelGeprueft (some ["Landesgericht Muster"]) { muster with massnahmen := some [{ musterMassnahme with sprengel := none }] } = offen ∧
    sprengelGeprueft (some ["Landesgericht Muster"]) { muster with massnahmen := some [⟨.verfahren, none, none, none, none, none, none, none⟩] } = offen := by decide +kernel

/-- Doppelte: Zwei gleiche Maßnahmen (nur die Ordnungszahl verschieden) erscheinen in `mehrfach` des groben Schlüssels, nicht des genauen; zwei ganz gleiche in beiden. -/
theorem doppelte_gegenproben :
    (mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with ordnung := some 3 }].map schluessel)).length = 1 ∧
    (mehrfach schluesselGenauNr ([musterMassnahme, { musterMassnahme with ordnung := some 3 }].map schluesselGenau)).length = 0 ∧
    (mehrfach schluesselGenauNr ([musterMassnahme, musterMassnahme].map schluesselGenau)).length = 1 ∧
    (mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with ort := some "Andere" }].map schluessel)).length = 0 ∧
    (mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with wirkung := some (.ab ⟨1990, 6, 2⟩) }].map schluessel)).length = 0 ∧
    -- nicht benachbarte Doppelte mit gleicher Zahl, und ‚ab‘ gegen ‚mit Ablauf‘ am selben Tag sind verschieden
    (mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with ort := some "Andere" }, musterMassnahme].map schluessel)).length = 1 ∧
    (mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with wirkung := some (.nachAblauf ⟨1990, 6, 1⟩) }].map schluessel)).length = 0 ∧
    mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with ort := some "A" }, musterMassnahme, { musterMassnahme with ort := some "A" }].map schluessel) =
      mehrfachQuadrat ([musterMassnahme, { musterMassnahme with ort := some "A" }, musterMassnahme, { musterMassnahme with ort := some "A" }].map schluessel) := by decide +kernel

/-! ## Mutanten der Daten: Jeder Satz über die ganze Liste schlägt an einer Änderung der Daten an -/

/-- Die Maßnahmen aller Verordnungen mit `f` verändern. -/
def mutiere (f : Massnahme → Massnahme) (l : List Verordnung) : List Verordnung :=
  l.map fun v => { v with massnahmen := v.massnahmen.map (·.map f) }

/-! Die Sätze über die ganze Liste reagieren auf von Hand veränderte Kopien der echten Daten (der Befund ändert sich oder `ja` geht verloren), je zwei bis sechs
Mutanten je Satz. Die Mutanten sind auf mehrere Sätze verteilt, damit jeder für sich schnell geprüft wird. -/

/-- **Kundmachung (Mutanten):** Das Inkrafttreten einen Tag später, ohne Ausgabe oder mit einem falschen Tag im Wortlaut (`inkraft_stimmt`); Inkrafttreten am Tag der Ausgabe oder ohne Ausgabe (`inkraft_nach_kundmachung`); Datum der Verordnung nach der Ausgabe (`verordnet_vor_ausgabe`). Jeder Satz ändert sich. -/
theorem kundmachung_mutanten :
    (zaehle (daten.map fun v => { v with inkraft := Datum.folgetag v.inkraft }) inkraftStimmt ja ≠ 242) ∧
    (zaehle (daten.map fun v => { v with ausgabe := none }) inkraftStimmt ja ≠ 242) ∧
    (zaehle (daten.map fun v => { v with inkraftText := some ⟨1900, 1, 1⟩ }) inkraftStimmt ja ≠ 242) ∧
    (zaehle (daten.map fun v => { v with inkraft := v.ausgabe.getD v.inkraft }) inkraftNachKundmachung nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ausgabe := none }) inkraftNachKundmachung offen ≠ 2) ∧
    (zaehle (daten.map fun v => { v with verordnet := v.ausgabe.map Datum.folgetag }) verordnetVorAusgabe nein ≠ 0) := by decide +kernel

/-- **Wirksamkeit (Mutanten):** Alle Maßnahmen zum 1. 1. 1900 oder das Inkrafttreten im Jahr 2100 (`wirksam_nach_inkraft`: die Rückwirkung bleibt `offen`, nie `nein`); Rückwirkung bei allen (`rueckwirkung_genau_eine`); ein fehlender Tag (`massnahmen_ohne_tag`). -/
theorem wirkung_mutanten :
    (zaehle (mutiere (fun m => { m with wirkung := some (.ab ⟨1900, 1, 1⟩) }) daten) wirksamNachInkraft ja ≠ 236) ∧
    (zaehle (daten.map fun v => { v with inkraft := ⟨2100, 1, 1⟩ }) wirksamNachInkraft ja ≠ 236) ∧
    ((mutiere (fun m => { m with wirkung := some (.ab ⟨1900, 1, 1⟩) }) daten).filter wirktZurueck).length ≠ 1 ∧
    (((mutiere (fun m => { m with wirkung := none }) daten).filter fun v => (alleMassnahmen [v]).any (·.wirkung.isNone)).length ≠ 5) := by decide +kernel

/-- **Ermächtigung und Kurztitel (Mutanten):** Paragraph 10, fehlender Eingang oder Fassung im Jahr 2100 (`ermaechtigung_9`, `fassung_nicht_juenger`); Art vertauscht oder fremder Ort (`titel_art_stimmt`, `titel_nennt_orte`). -/
theorem titel_mutanten :
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with paragraph := 10 } }) ermaechtigungParagraph9 ja ≠ 242) ∧
    (zaehle (daten.map fun v => { v with grundlage := none }) ermaechtigungParagraph9 ja ≠ 242) ∧
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with fassung := g.fassung.map fun f => { f with jahr := 2100 } } })
        fassungNichtJuenger ja ≠ 82) ∧
    (zaehle (mutiere (fun m => { m with art := if m.art == Art.errichten then Art.auflassen else m.art }) daten) titelArtStimmt ja ≠ 243) ∧
    (zaehle (daten.map fun v => { v with titelArten := some [Art.verlegen] }) titelArtStimmt ja ≠ 243) ∧
    (zaehle (mutiere (fun m => { m with ort := some "Atlantis" }) daten) titelNenntOrte ja ≠ 241) := by decide +kernel

/-- **Stellenzahl je Sprengel (Mutanten):** Alle Errichtungen als Verlegung, alle Auflassungen mit Zahl 10, alle Errichtungen entfernt (`sprengel_bedarf_wien` ändert sich); fehlende Zahlen bei Auflassungen machen den Sprengel `offen` (`sprengel_nie_negativ`). -/
theorem sprengel_mutanten :
    (sprengelBedarf (mutiere (fun m => { m with art := if m.art == Art.errichten then Art.verlegen else m.art }) daten) ≠
        [("Landesgericht für Zivilrechtssachen Wien", 3)]) ∧
    (sprengelBedarf (mutiere (fun m => { m with zahl := if m.art == Art.auflassen then some 10 else m.zahl }) daten) ≠
        [("Landesgericht für Zivilrechtssachen Wien", 3)]) ∧
    (sprengelBedarf (daten.map fun v => { v with massnahmen := v.massnahmen.map (·.filter fun m => m.art != Art.errichten) }) ≠
        [("Landesgericht für Zivilrechtssachen Wien", 3)]) ∧
    (anzahlW (sprengelErgebnisse (fun _ => some 100) (mutiere (fun m => { m with zahl := if m.art == Art.auflassen then none else m.zahl }) daten)) ja ≠ 16) := by decide +kernel

/-- **Stelle vorhanden und Ordnungszahl (Mutanten):** Ein fremder Ort als alter Ort oder alle Errichtungen entfernt (`stelle_vorhanden`); die Ordnungszahl 2 durch 7 ersetzt, die Zahl 2 statt 1 oder keine Ordnungszahl (`ordnung_lesart`). -/
theorem stelle_ordnung_mutanten :
    (anzahl (stelleErgebnisse .ohne (mutiere (fun m => { m with von := m.von.map fun _ => "Atlantis" }) daten)) ja = 0) ∧
    (anzahl (stelleErgebnisse .ohne (daten.map fun v => { v with massnahmen := v.massnahmen.map (·.filter fun m => m.art != Art.errichten) })) ja = 0) ∧
    (anzahl (ordnungErgebnisse .ordnungIstStellenzahl (mutiere (fun m => { m with ordnung := m.ordnung.map fun n => if n == 2 then 7 else n }) daten)) nein ≠ 0) ∧
    (anzahl (ordnungErgebnisse .ordnungIstStellenzahl (mutiere (fun m => { m with zahl := some 2 }) daten)) nein ≠ 0) ∧
    (anzahl (ordnungErgebnisse .ordnungIstStellenzahl (mutiere (fun m => { m with ordnung := none }) daten)) ja = 0) := by decide +kernel

/-- **Doppelte (Mutanten):** Drei Maßnahmen doppelt aufgenommen, alle Ordnungszahlen und Nummern entfernt, eine Verordnung, ein Dokument oder eine Fundstelle doppelt aufgenommen (`doppelte_sichtbar`). -/
theorem doppelte_mutanten :
    (ohneDoppelte schluesselGenauNr ((alleMassnahmen (daten ++ daten.take 3)).map schluesselGenau) = false) ∧
    (ohneDoppelte schluesselGenauNr ((alleMassnahmen (mutiere (fun m => { m with ordnung := none, vonNr := none }) daten)).map schluesselGenau) = false) ∧
    (ohneDoppelte schluesselGenauNr ((alleMassnahmen (mutiere (fun m => { m with ordnung := none }) daten)).map schluesselGenau) = false) ∧
    (ohneDoppelte verordnungNr ((daten ++ daten.take 1).map verordnungSchluessel) = false) ∧
    (ohneDoppelte verordnungNr ((daten ++ daten.take 5).map norSchluessel) = false) ∧
    (ohneDoppelte organNr ((daten ++ daten.take 3).map (·.organ)) = false) := by decide +kernel

/-- **Sprengel gegen Liste (Mutanten):** Mit allen 16 Sprengeln in der Liste sind alle 244 Ergebnisse nicht `ja` (Verfahrensverordnungen `offen`), fehlt ein Sprengel in der Liste, schlägt die Prüfung an (`sprengel_ohne_liste_offen`); ein fehlender Sprengel in den Daten wird gefunden (`alle_haben_sprengel`). -/
theorem liste_mutanten :
    ((alleMassnahmen (mutiere (fun m => { m with sprengel := none }) daten)).all (·.sprengel.isSome) = false) ∧
    (zaehle daten (sprengelGeprueft (some ((sprengelZustand daten).map (·.1)))) ja ≠ 244) ∧
    (zaehle daten (sprengelGeprueft (some (((sprengelZustand daten).map (·.1)).drop 1))) nein ≠ 0) := by decide +kernel

end AustrianLawLean.Gruppen.Notarstellen
