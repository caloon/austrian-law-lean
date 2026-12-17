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
* **Fassung der Verordnung (`fassung_unveraendert`):** Bei 242 Verordnungen führt das RIS keine Änderung. Zwei sind geändert: JMVBl. Nr. 36/1887 (geändert durch StGBl. Nr. 95/1919,
  nur das Verfahren, keine Maßnahme) und BGBl. II Nr. 20/2015 (Braunau, geändert durch BGBl. II Nr. 39/2015: Die Stammfassung lautete ‚Braunau Schärding‘, die Änderung berichtigt auf
  ‚Braunau‘). Die Daten stammen aus der geänderten Fassung; das Ergebnis ist dort `offen`.
* **Inkrafttreten (`inkraft_stimmt`, `inkraft_nach_kundmachung`):** Bei allen 242 Verordnungen im BGBl ist das Inkrafttreten nach dem RIS der Folgetag der
  Ausgabe des Stücks (§ 11 Abs 1 BGBlG 2004; für die Jahrgänge davor als Annahme, siehe Modulkopf), außer bei einer: BGBl. Nr. 276/1963 (Gesetzesnummer 20010390)
  sagt selbst ‚mit 1. Juli 1964‘, und das RIS führt diesen Tag. Die 2 Verordnungen im JMVBl haben keinen Tag der Ausgabe (`offen`).
* **Rückwirkung (`rueckwirkung_genau_eine`):** Genau eine Maßnahme wirkt auf einen Tag vor dem Inkrafttreten ihrer Verordnung zurück: Die Auflassung der
  Notarstelle in Geras in BGBl. II Nr. 374/2001 gilt ‚mit Ablauf des 16. Oktober 2001‘ (also ab 17. 10.), die Verordnung ist am 23. 10. 2001
  ausgegeben und tritt am 24. 10. 2001 in Kraft. Ob eine Verordnung nach § 9 NO zurückwirken darf, sagt das Gesetz nicht: Das Ergebnis ist `offen`, kein Fund für
  `site/fehler/`. 7 Maßnahmen in 5 Verordnungen von 1947 bis 1963 nennen keinen Tag der Wirksamkeit (`offen`).
* **Ermächtigung (`ermaechtigung_9`, `grenze_juni_1999`, `fassung_nicht_juenger`):** Alle 242 Verordnungen im BGBl nennen § 9 NO. Das RIS führt § 9 NO nur in der Fassung seit
  1. 6. 1999: Nur für die 137 Verordnungen ab BGBl. II Nr. 190/1999 (in Kraft am 25. 6. 1999) ist belegt, dass § 9 Abs 1 Errichten, Verlegen und Auflassen enthält; für die 105
  davor (die letzte ist BGBl. II Nr. 154/1999, in Kraft am 15. 5. 1999) heißt `ja` nur ‚der Eingang nennt § 9‘. Bei 82 steht die Fassung (BGBl. der letzten Änderung) im Eingang,
  keine ist jünger als die Verordnung selbst.
* **Kurztitel gegen Wortlaut (`titel_art_stimmt`, `titel_nennt_orte`):** Die Art im Kurztitel stimmt bei 243 von 244; ‚Notarstellen im Sprengel des
  Landesgerichtes für Zivilrechtssachen Wien‘ (BGBl. Nr. 81/1959) nennt keine Art. Die Orte im Kurztitel decken alle Amtssitze und alten Orte
  im Wortlaut (241, 3 offen). Bei BGBl. II Nr. 55/2007 nennt der Kurztitel nur ‚Graz‘, der Wortlaut die Amtssitze Gratkorn, Kalsdorf bei Graz und Unterpremstätten im Sprengel Graz (gedeckt nur nach einer Lesart, siehe `ortImTitel`).
* **Stellenzahl je Sprengel (`sprengel_bedarf`, `sprengel_nie_negativ`):** Errichtungen zählen plus, Auflassungen minus. Eine Verlegung nennt einen Sprengel; die Stelle am alten Ort
  liegt darin (Annahme), der neue Ort kann im Sprengel liegen (Stellenzahl bleibt) oder außerhalb (minus 1): Eine Liste der Orte je Sprengel gibt es nicht. BGBl. Nr. 81/1959
  verlegt im Sprengel des Landesgerichts für Zivilrechtssachen Wien eine Stelle von Wien-Innere Stadt nach Mödling, also aus dem Sprengel hinaus. Deshalb rechnet das Modell zwei
  Fälle (günstigster: jede Verlegung bleibt im Sprengel, ungünstigster: jede verlässt ihn). In 13 von 16 Sprengeln bleibt die Stellenzahl auch im ungünstigsten Fall ohne Anfangsbestand
  nicht negativ (`ja`). In dreien setzt die Fortschreibung einen Anfangsbestand voraus (`offen`, nicht ‚erfüllt‘): im Sprengel Wien mindestens 3, höchstens 5 Stellen, im
  Sprengel Korneuburg 0 bis 1, im Sprengel Leoben 0 bis 2. Mit dem Anfangsbestand Wien 5, Korneuburg 1, Leoben 2 sind alle 16 `ja`; mit Wien 3 bleibt Wien `offen` (die
  Verlegungen), mit Wien 2 ist es `nein`.
* **Stelle vorhanden (`stelle_vorhanden`):** Von 14 Verordnungen mit Verlegung oder Auflassung setzen 4 eine Stelle am alten Ort voraus, die eine frühere
  Verordnung der Gruppe errichtet hat (`ja`), 10 nicht (`offen`: Anfangsbestand unbekannt). Keine verletzt es.
* **Ordnungszahl (`ordnung_lesart`):** Liest man die Ordnungszahl im Kurztitel (‚einer vierten Notarstelle‘) als Zahl der Stellen am Amtssitz nach der
  Errichtung (Lesart `ordnungIstStellenzahl`, das Gesetz sagt es nicht), ist sie bei 46 Verordnungen mit der Fortschreibung vereinbar (`ja`), bei 184 nicht prüfbar
  (`offen`: der Stand am Amtssitz ist vorher nicht bekannt) und bei keiner widersprüchlich. Ohne die Lesart sind alle 230 Verordnungen mit Errichtung `offen`.
* **Doppelte (`doppelte_sichtbar`):** Genau ein Schlüssel (Art, Sprengel, Amtssitz, Tag der Wirksamkeit; ‚mit Wirksamkeit vom 1. Jänner‘ und ‚mit Ablauf des 31. Dezember‘ sind derselbe Tag) kommt zweimal vor: die Errichtung einer Notarstelle in Wien-Döbling mit
  Wirksamkeit am 1. 2. 1992. Es sind zwei Verordnungen mit verschiedener Ordnungszahl (dritte und vierte Stelle), kein Doppel derselben Maßnahme. Mit der
  Ordnungszahl im Schlüssel gibt es keine Doppelten, auch nicht bei der Fundstelle, der Gesetzesnummer und der Dokumentnummer.
* **Sprengel ist Gerichtsbezirk (`sprengel_gegen_liste`):** Die Verordnungen nennen den Sprengel eines Landesgerichts, nicht eines Gerichtsbezirks, und im Projekt
  gibt es keine Liste der Gerichte: alle 244 Ergebnisse sind `offen`. Mit einer Liste schlägt die Prüfung an (Gegenprobe); mit der Liste der 16 Sprengel aus den Daten selbst
  (nur der Weg zu `ja`, kein Beleg, dass die 16 Gerichtsbezirke sind) sind 242 `ja` und die 2 Verfahrensverordnungen `offen`.

## Nicht modelliert

* Ob eine Maßnahme ‚erforderlich‘ war (§ 9 Abs 1 NO) und ob das Gutachten der Notariatskammer vorlag (§ 9 Abs 2 NO): steht in keiner Verordnung.
* Der Anfangsbestand der Stellen vor der ersten Verordnung der Gruppe; die Zahl der Stellen eines Sprengels heute.
* Ob eine Verlegung innerhalb eines Sprengels bleibt: Die Verordnung nennt einen Sprengel, aber keine Liste der Orte. Das Modell rechnet beide Fälle (siehe oben) und nimmt an, dass die Stelle am alten Ort im
  genannten Sprengel liegt und keine Stelle von außen in ihn verlegt wird.
* Wortlaut der Stammfassung bei den zwei geänderten Verordnungen (`fassung_unveraendert`): nur für BGBl. II Nr. 20/2015 ist der Unterschied bekannt (nicht in den Daten).
* Eine nicht gelesene Verordnung (heute keine): Sie macht den Stand der Amtssitze und der Sprengel unbekannt (alle Ergebnisse danach `offen`), schreibt aber nichts fort.
* Die Reihenfolge innerhalb eines Tages: Zwei Maßnahmen mit gleichem Inkrafttreten werden in der Reihenfolge der Gesetzesnummer fortgeschrieben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 244 Notarstellen-Verordnungen, Kundmachung, Rückwirkung, Stellenzahl und Doppelte als Sätze über die ganze Liste | `bestand_zaehlt`, `inkraft_stimmt`, `rueckwirkung_genau_eine`, `sprengel_bedarf`, `doppelte_sichtbar`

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

/-- **Satz (Ermächtigung):** Alle 242 Verordnungen im BGBl nennen § 9 NO; die 2 im JMVBl haben keinen Eingang. `ja` heißt: Der Eingang nennt § 9; was § 9 vor dem 1. 6. 1999 bestimmte, ist im RIS
nicht abrufbar (siehe `grenze_juni_1999`). -/
theorem ermaechtigung_9 :
    zaehle daten ermaechtigungParagraph9 ja = 242 ∧ zaehle daten ermaechtigungParagraph9 nein = 0 ∧
    zaehle daten ermaechtigungParagraph9 offen = 2 := by decide +kernel

/-- **Grenze 1. 6. 1999:** Das RIS führt § 9 NO erst in der Fassung seit 1. 6. 1999. 105 BGBl-Verordnungen treten davor in Kraft (die letzte ist BGBl. II Nr. 154/1999, am 15. 5. 1999), 137 danach (die
erste ist BGBl. II Nr. 190/1999, am 25. 6. 1999); für die 105 ist die damalige Fassung von § 9 NO unbekannt. -/
theorem grenze_juni_1999 :
    (daten.filter fun v => (match v.organ with | .bgbl _ => true | _ => false) && Datum.lt v.inkraft ⟨1999, 6, 1⟩).length = 105 ∧
    (daten.filter fun v => (match v.organ with | .bgbl _ => true | _ => false) && !Datum.lt v.inkraft ⟨1999, 6, 1⟩).length = 137 ∧
    ((daten.filter fun v => (match v.organ with | .bgbl _ => true | _ => false) && Datum.lt v.inkraft ⟨1999, 6, 1⟩).getLast?.map fun v => (v.organ, v.inkraft)) =
      some (.bgbl ⟨BglTeil.ii, 154, 1999⟩, ⟨1999, 5, 15⟩) ∧
    ((daten.filter fun v => (match v.organ with | .bgbl _ => true | _ => false) && !Datum.lt v.inkraft ⟨1999, 6, 1⟩).head?.map fun v => (v.organ, v.inkraft)) =
      some (.bgbl ⟨BglTeil.ii, 190, 1999⟩, ⟨1999, 6, 25⟩) := by decide +kernel

/-- **Satz (Fassung der Verordnung):** Bei 242 Verordnungen führt das RIS keine Änderung, bei 2 (JMVBl. Nr. 36/1887, BGBl. II Nr. 20/2015) schon; deren Daten stammen aus der geänderten Fassung (`offen`). -/
theorem fassung_unveraendert :
    zaehle daten fassungUnveraendert ja = 242 ∧ zaehle daten fassungUnveraendert nein = 0 ∧ zaehle daten fassungUnveraendert offen = 2 ∧
    (daten.filter (·.geaendertDurch.isSome)).map (fun v => (v.gesetzesnummer, v.geaendertDurch)) =
      [("10001691", some "StGBl. Nr. 95/1919"), ("20009088", some "BGBl. II Nr. 39/2015")] := by decide +kernel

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

/-- **Satz (Stellenzahl je Sprengel):** Drei Sprengel setzen einen Anfangsbestand voraus (mindestens, höchstens nötig): Korneuburg 0 bis 1, Wien 3 bis 5, Leoben 0 bis 2. Die Spanne kommt von den
Verlegungen (jede bleibt im Sprengel oder verlässt ihn). Gegenbeispiel zur Annahme ‚Verlegungen bleiben im Sprengel‘: BGBl. Nr. 81/1959 verlegt im Sprengel Wien eine Stelle nach Mödling,
das nicht in Wien liegt. -/
theorem sprengel_bedarf :
    sprengelBedarf daten = [("Landesgericht Korneuburg", 0, 1), ("Landesgericht für Zivilrechtssachen Wien", 3, 5), ("Landesgericht Leoben", 0, 2)] ∧
    ((alleMassnahmen daten).filter fun m => m.art == Art.verlegen && m.ort == some "Mödling").map (·.sprengel) =
      [some "Landesgericht für Zivilrechtssachen Wien"] := by decide +kernel

/-- Der Anfangsbestand in den drei Sprengeln mit Bedarf (Wien, Korneuburg, Leoben), sonst unbekannt. -/
def anfangsbestand (wien korneuburg leoben : Nat) (s : String) : Option Nat :=
  if s == "Landesgericht für Zivilrechtssachen Wien" then some wien
  else if s == "Landesgericht Korneuburg" then some korneuburg
  else if s == "Landesgericht Leoben" then some leoben
  else none

/-- Ohne bekannten Anfangsbestand sind 13 der 16 Sprengel `ja` und 3 `offen`, keiner `nein`. Mit Wien 5, Korneuburg 1, Leoben 2 sind alle 16 `ja`; mit Wien 3 ist Wien `offen` (die Verlegungen
könnten den Sprengel verlassen), mit Wien 2 `nein` (schon im günstigsten Fall zu wenig). -/
theorem sprengel_nie_negativ :
    (sprengelErgebnisse (fun _ => none) daten).length = 16 ∧
    anzahlW (sprengelErgebnisse (fun _ => none) daten) ja = 13 ∧
    anzahlW (sprengelErgebnisse (fun _ => none) daten) offen = 3 ∧
    anzahlW (sprengelErgebnisse (fun _ => none) daten) nein = 0 ∧
    anzahlW (sprengelErgebnisse (anfangsbestand 5 1 2) daten) ja = 16 ∧
    anzahlW (sprengelErgebnisse (anfangsbestand 3 1 2) daten) ja = 15 ∧
    anzahlW (sprengelErgebnisse (anfangsbestand 3 1 2) daten) offen = 1 ∧
    anzahlW (sprengelErgebnisse (anfangsbestand 2 1 2) daten) nein = 1 := by
  decide +kernel

/-- **Satz (Stelle vorhanden):** Bei Verlegung und Auflassung sind von 14 Verordnungen 4 durch eine frühere Errichtung der Gruppe gedeckt (`ja`), 10 `offen`
(Anfangsbestand unbekannt), keine `nein`. Die Lesart der Ordnungszahl ändert daran nichts. -/
theorem stelle_vorhanden :
    anzahl (stelleErgebnisse .ohne daten) ja = 4 ∧ anzahl (stelleErgebnisse .ohne daten) nein = 0 ∧
    anzahl (stelleErgebnisse .ohne daten) offen = 10 ∧
    anzahl (stelleErgebnisse .ordnungIstStellenzahl daten) ja = 4 ∧ anzahl (stelleErgebnisse .ordnungIstStellenzahl daten) nein = 0 ∧
    anzahl (stelleErgebnisse .ordnungIstStellenzahl daten) offen = 10 := by decide +kernel

/-- **Satz (Ordnungszahl, ausdrückliche Lesart):** Unter der Lesart `ordnungIstStellenzahl` ist die Ordnungszahl bei 46 Verordnungen mit Errichtung mit der
Fortschreibung vereinbar, bei 184 nicht prüfbar und bei keiner widersprüchlich; ohne die Lesart sind alle 230 Verordnungen mit Errichtung `offen`. -/
theorem ordnung_lesart :
    anzahl (ordnungErgebnisse .ordnungIstStellenzahl daten) ja = 46 ∧ anzahl (ordnungErgebnisse .ordnungIstStellenzahl daten) nein = 0 ∧
    anzahl (ordnungErgebnisse .ordnungIstStellenzahl daten) offen = 184 ∧
    anzahl (ordnungErgebnisse .ohne daten) ja = 0 ∧ anzahl (ordnungErgebnisse .ohne daten) nein = 0 ∧
    anzahl (ordnungErgebnisse .ohne daten) offen = 230 := by decide +kernel

/-! ## Doppelte -/

/-- Der Schlüssel der Errichtung in Wien-Döbling am 1. 2. 1992. -/
def doeblingSchluessel : Option Datum × Art × Option String × Option String × Option String :=
  (some ⟨1992, 2, 1⟩, .errichten, some "Landesgericht für Zivilrechtssachen Wien", some "Wien-Döbling", none)

/-- **Satz (Doppelte sichtbar):** Genau ein Schlüssel (Art, Sprengel, Amtssitz, alter Ort, erster Tag der Wirksamkeit; ‚ab‘ und ‚mit Ablauf des Vortags‘ sind derselbe Tag) kommt mehr als einmal vor, die Errichtung in Wien-Döbling
am 1. 2. 1992. Mit Ordnungszahl und Nummer der alten Stelle im Schlüssel gibt es keine Doppelten, und Fundstelle, Gesetzesnummer (mit Inkrafttreten) und Dokumentnummer (mit Inkrafttreten) sind
je Verordnung einmalig. -/
theorem doppelte_sichtbar :
    mehrfach schluesselNr ((alleMassnahmen daten).map schluessel) = [doeblingSchluessel] ∧
    ohneDoppelte schluesselGenauNr ((alleMassnahmen daten).map schluesselGenau) = true ∧
    ohneDoppelte verordnungNr (daten.map verordnungSchluessel) = true ∧ ohneDoppelte verordnungNr (daten.map norSchluessel) = true ∧
    ohneDoppelte organNr (daten.map (·.organ)) = true := by decide +kernel

/-! ## Sprengel -/

/-- Die 16 Sprengel, die in den Daten vorkommen (aus den Daten selbst gebildet: Das zeigt nur den Weg zu `ja`, es belegt nicht, dass es Gerichtsbezirke sind). -/
def sprengelListe : List String := (sprengelZustand daten).map (·.1)

/-- **Satz (Sprengel ist Gerichtsbezirk):** Ohne Liste der Gerichte im Projekt sind alle 244 Ergebnisse `offen`. Mit der Liste der 16 Sprengel der Daten sind 242 `ja`, die 2 Verfahrensverordnungen
`offen`, keine `nein`. -/
theorem sprengel_gegen_liste :
    zaehle daten (sprengelGeprueft none) offen = 244 ∧ zaehle daten (sprengelGeprueft none) ja = 0 ∧
    zaehle daten (sprengelGeprueft none) nein = 0 ∧ sprengelListe.length = 16 ∧
    zaehle daten (sprengelGeprueft (some sprengelListe)) ja = 242 ∧ zaehle daten (sprengelGeprueft (some sprengelListe)) offen = 2 ∧
    zaehle daten (sprengelGeprueft (some sprengelListe)) nein = 0 := by decide +kernel

/-- Alle 255 Maßnahmen haben einen Sprengel. -/
theorem alle_haben_sprengel : (alleMassnahmen daten).all (·.sprengel.isSome) = true := by decide +kernel

/-! ## Gegenproben: Die Prüfungen erreichen jeden Ausgang -/

/-- Eine erfundene Verordnung vom 2. 5. 1990 (ausgegeben am 12. 5. 1990, in Kraft am 13. 5. 1990), die am 1. 6. 1990 eine zweite Notarstelle in ‚Musterstadt‘ errichtet. -/
def muster : Verordnung :=
  { titel := "Errichtung einer zweiten Notarstelle in Musterstadt", organ := .bgbl ⟨BglTeil.alt, 1, 1990⟩, gesetzesnummer := "0", nor := "NOR0",
    bestimmungen := [], verordnet := some ⟨1990, 5, 2⟩, ausgabe := some ⟨1990, 5, 12⟩, inkraft := ⟨1990, 5, 13⟩, inkraftText := none,
    grundlage := some ⟨9, some ⟨BglTeil.alt, 5, 1989⟩⟩, titelArten := some [.errichten], titelOrte := some ["Musterstadt"], geaendertDurch := none,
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

/-- Ermächtigung, Fassung, Kurztitel: das Muster stimmt (ohne Änderung im RIS `ja`, mit einer `offen`); ein anderer Paragraph, eine jüngere Fassung, eine andere Art oder ein fremder Ort im Wortlaut schlagen an;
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
    titelNenntOrte { muster with titelOrte := some ["Graz"], massnahmen := some [{ musterMassnahme with sprengel := some "Landesgericht Linz", ort := some "Gratkorn" }] } = nein ∧
    fassungUnveraendert muster = ja ∧ fassungUnveraendert { muster with geaendertDurch := some "BGBl. II Nr. 39/2015" } = offen := by decide +kernel

/-- Eine Errichtung (Ordnungszahl 1, Zahl 1) in `o`. -/
def errichtungIn (o : String) (n : Nat) : Verordnung := { muster with massnahmen := some [{ musterMassnahme with ort := some o, ordnung := some n }] }

/-- Eine Verlegung der Stelle von `von` nach `nach`. -/
def verlegungVon (von nach : String) : Verordnung :=
  { muster with massnahmen := some [{ musterMassnahme with art := .verlegen, ort := some nach, von := some von, ordnung := none }] }

/-- Eine Auflassung der Stelle in `von`. -/
def auflassungVon (von : String) : Verordnung :=
  { muster with massnahmen := some [{ musterMassnahme with art := .auflassen, ort := none, von := some von, ordnung := none }] }

/-- Fortschreibung am Amtssitz mit erfundenen Folgen (auch mit einer nicht gelesenen Verordnung dazwischen): Die erste Errichtung ist `offen` (Stand unbekannt), die zweite mit Ordnungszahl 2 `ja`, mit Ordnungszahl 3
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
    stelleErgebnisse .ordnungIstStellenzahl [errichtungIn "A" 1, auflassungVon "A", auflassungVon "A"] = [none, some ja, some nein] ∧
    -- eine nicht gelesene Verordnung (`massnahmen = none`) ist `offen` und macht den Stand unbekannt: Ohne sie wäre die dritte Errichtung `nein`, die Auflassung `ja`
    ordnungErgebnisse .ordnungIstStellenzahl [errichtungIn "A" 1, { errichtungIn "A" 2 with massnahmen := none }, errichtungIn "A" 3] = [some offen, some offen, some offen] ∧
    stelleErgebnisse .ohne [errichtungIn "A" 1, { errichtungIn "A" 2 with massnahmen := none }, auflassungVon "A"] = [none, some offen, some offen] := by decide +kernel

/-- Stellenzahl im Sprengel mit erfundenen Folgen: Zuerst eine Auflassung, dann eine Errichtung verlangt Anfangsbestand 1; erst die Errichtung, dann die Auflassung nicht. Eine Verlegung kann den
Sprengel verlassen: Sie bleibt im günstigsten Fall neutral und kostet im ungünstigsten eine Stelle (Spanne im Bedarf; ohne Anfangsbestand `offen`, mit Anfangsbestand 1 `ja`, mit 0 `offen`, nicht `nein`).
‚Kreisgericht X‘ und ‚Landesgericht X‘ sind derselbe Sprengel; fehlt die Zahl, ist das Ergebnis `offen`; eine nicht gelesene Verordnung macht alle Sprengel `offen`. -/
theorem sprengel_gegenproben :
    sprengelBedarf [auflassungVon "A", errichtungIn "A" 1] = [("Landesgericht Muster", 1, 1)] ∧
    sprengelBedarf [errichtungIn "A" 1, auflassungVon "A"] = [] ∧
    sprengelBedarf [errichtungIn "A" 1, verlegungVon "A" "B"] = [] ∧
    sprengelBedarf [errichtungIn "A" 1, verlegungVon "A" "B", auflassungVon "B"] = [("Landesgericht Muster", 0, 1)] ∧
    sprengelBedarf [verlegungVon "A" "B"] = [("Landesgericht Muster", 0, 1)] ∧
    sprengelBedarf [auflassungVon "A", { errichtungIn "A" 1 with massnahmen := some [{ musterMassnahme with sprengel := some "Kreisgericht Muster" }] }] = [("Landesgericht Muster", 1, 1)] ∧
    (sprengelZustand [auflassungVon "A", auflassungVon "A", errichtungIn "A" 1]).map (·.2.mind) = [-2] ∧
    sprengelErgebnisse (fun _ => some 5) [{ muster with massnahmen := some [{ musterMassnahme with zahl := none }] }] = [offen] ∧
    sprengelErgebnisse (fun _ => some 1) [auflassungVon "A"] = [ja] ∧
    sprengelErgebnisse (fun _ => some 0) [auflassungVon "A"] = [nein] ∧
    sprengelErgebnisse (fun _ => none) [auflassungVon "A"] = [offen] ∧
    sprengelErgebnisse (fun _ => none) [errichtungIn "A" 1, verlegungVon "A" "B"] = [ja] ∧
    sprengelErgebnisse (fun _ => none) [verlegungVon "A" "B"] = [offen] ∧
    sprengelErgebnisse (fun _ => some 1) [verlegungVon "A" "B"] = [ja] ∧
    sprengelErgebnisse (fun _ => some 0) [verlegungVon "A" "B"] = [offen] ∧
    sprengelErgebnisse (fun _ => some 5) [errichtungIn "A" 1] = [ja] ∧
    sprengelErgebnisse (fun _ => some 5) [errichtungIn "A" 1, { errichtungIn "A" 2 with massnahmen := none }] = [offen] ∧
    sprengelSchluessel "Kreisgericht Wels" = "Landesgericht Wels" ∧ sprengelSchluessel "Landesgericht Wels" = "Landesgericht Wels" := by decide +kernel

/-- Sprengel gegen eine Liste: In der Liste `ja`, nicht in der Liste `nein`, ohne Liste oder ohne Sprengel `offen`; die Verfahrensverordnung ist `offen`. -/
theorem sprengel_liste_gegenproben :
    sprengelGeprueft (some ["Landesgericht Muster"]) muster = ja ∧ sprengelGeprueft (some ["Landesgericht Linz"]) muster = nein ∧
    sprengelGeprueft (some ["Landesgericht Muster"]) { muster with massnahmen := some [{ musterMassnahme with sprengel := some "Kreisgericht Muster" }] } = ja ∧
    sprengelGeprueft none muster = offen ∧
    sprengelGeprueft (some ["Landesgericht Muster"]) { muster with massnahmen := some [{ musterMassnahme with sprengel := none }] } = offen ∧
    sprengelGeprueft (some ["Landesgericht Muster"]) { muster with massnahmen := some [⟨.verfahren, none, none, none, none, none, none, none⟩] } = offen := by decide +kernel

/-- Doppelte: Zwei gleiche Maßnahmen (nur die Ordnungszahl verschieden) erscheinen in `mehrfach` des groben Schlüssels, nicht des genauen; zwei ganz gleiche in beiden. Derselbe Tag in anderer
Schreibweise (‚mit Wirksamkeit vom 1. 6.‘ gegen ‚mit Ablauf des 31. 5.‘) ist ein Doppel, ein anderer Tag (1. 6. gegen 2. 6.) keines. -/
theorem doppelte_gegenproben :
    (mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with ordnung := some 3 }].map schluessel)).length = 1 ∧
    (mehrfach schluesselGenauNr ([musterMassnahme, { musterMassnahme with ordnung := some 3 }].map schluesselGenau)).length = 0 ∧
    (mehrfach schluesselGenauNr ([musterMassnahme, musterMassnahme].map schluesselGenau)).length = 1 ∧
    (mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with ort := some "Andere" }].map schluessel)).length = 0 ∧
    (mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with wirkung := some (.ab ⟨1990, 6, 2⟩) }].map schluessel)).length = 0 ∧
    -- nicht benachbarte Doppelte mit gleicher Zahl; ‚ab 1. 6.‘ gegen ‚mit Ablauf des 1. 6.‘ (= ab 2. 6.) sind verschiedene Tage, ‚ab 1. 6.‘ gegen ‚mit Ablauf des 31. 5.‘ derselbe
    (mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with ort := some "Andere" }, musterMassnahme].map schluessel)).length = 1 ∧
    (mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with wirkung := some (.nachAblauf ⟨1990, 6, 1⟩) }].map schluessel)).length = 0 ∧
    (mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with wirkung := some (.nachAblauf ⟨1990, 5, 31⟩) }].map schluessel)).length = 1 ∧
    (mehrfach schluesselGenauNr ([musterMassnahme, { musterMassnahme with wirkung := some (.nachAblauf ⟨1990, 5, 31⟩) }].map schluesselGenau)).length = 1 ∧
    mehrfach schluesselNr ([musterMassnahme, { musterMassnahme with ort := some "A" }, musterMassnahme, { musterMassnahme with ort := some "A" }].map schluessel) =
      mehrfachQuadrat ([musterMassnahme, { musterMassnahme with ort := some "A" }, musterMassnahme, { musterMassnahme with ort := some "A" }].map schluessel) := by decide +kernel

/-! ## Mutanten der Daten: Jeder Satz über die ganze Liste schlägt an einer Änderung der Daten an -/

/-- Die Maßnahmen aller Verordnungen mit `f` verändern. -/
def mutiere (f : Massnahme → Massnahme) (l : List Verordnung) : List Verordnung :=
  l.map fun v => { v with massnahmen := v.massnahmen.map (·.map f) }

/-- Die Maßnahmen jeder Verordnung mit `f` verändern, wobei `f` die Verordnung kennt. -/
def mutiereMit (f : Verordnung → Massnahme → Massnahme) (l : List Verordnung) : List Verordnung :=
  l.map fun v => { v with massnahmen := v.massnahmen.map (·.map (f v)) }

/-! Die Sätze über die ganze Liste reagieren auf von Hand veränderte Kopien der echten Daten (der Befund ändert sich oder `ja` geht verloren), je zwei bis sechs
Mutanten je Satz (mindestens zwei, außer `bestand_zaehlt`, dessen Zahlen sich bei jeder Änderung an Daten und Maßnahmen ändern). Die Mutanten sind auf mehrere Sätze verteilt, damit jeder für sich schnell geprüft wird.
`sprengel_gegen_liste` hat ohne Liste ein Ergebnis, das nicht an den Daten hängt (alle `offen`); die Mutanten betreffen den Teil mit Liste. -/

/-- **Kundmachung (Mutanten):** Das Inkrafttreten einen Tag später, ohne Ausgabe oder mit einem falschen Tag im Wortlaut (`inkraft_stimmt`); Inkrafttreten am Tag der Ausgabe oder ohne Ausgabe
(`inkraft_nach_kundmachung`); Datum der Verordnung nach der Ausgabe, einmal als Folgetag der Ausgabe, einmal im Jahr 2100 (`verordnet_vor_ausgabe`); der Tag im Wortlaut bei allen oder bei keiner Verordnung
(`inkraft_text_nur_276_1963`). Jeder Satz ändert sich. -/
theorem kundmachung_mutanten :
    (zaehle (daten.map fun v => { v with inkraft := Datum.folgetag v.inkraft }) inkraftStimmt ja ≠ 242) ∧
    (zaehle (daten.map fun v => { v with ausgabe := none }) inkraftStimmt ja ≠ 242) ∧
    (zaehle (daten.map fun v => { v with inkraftText := some ⟨1900, 1, 1⟩ }) inkraftStimmt ja ≠ 242) ∧
    (zaehle (daten.map fun v => { v with inkraft := v.ausgabe.getD v.inkraft }) inkraftNachKundmachung nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ausgabe := none }) inkraftNachKundmachung offen ≠ 2) ∧
    (zaehle (daten.map fun v => { v with verordnet := v.ausgabe.map Datum.folgetag }) verordnetVorAusgabe nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with verordnet := some ⟨2100, 1, 1⟩ }) verordnetVorAusgabe nein ≠ 0) ∧
    ((daten.map fun v => { v with inkraftText := some ⟨1900, 1, 1⟩ }).filter (·.inkraftText.isSome)).map (·.gesetzesnummer) ≠ ["20010390"] ∧
    ((daten.map fun v => { v with inkraftText := none }).filter (·.inkraftText.isSome)).map (·.gesetzesnummer) ≠ ["20010390"] := by decide +kernel

/-- **Wirksamkeit (Mutanten):** Alle Maßnahmen zum 1. 1. 1900 oder das Inkrafttreten im Jahr 2100 (`wirksam_nach_inkraft`: die Rückwirkung bleibt `offen`, nie `nein`); Rückwirkung bei allen oder bei
keiner Maßnahme (`rueckwirkung_genau_eine`); ein fehlender Tag bei allen oder nur bei den Errichtungen (`massnahmen_ohne_tag`). -/
theorem wirkung_mutanten :
    (zaehle (mutiere (fun m => { m with wirkung := some (.ab ⟨1900, 1, 1⟩) }) daten) wirksamNachInkraft ja ≠ 236) ∧
    (zaehle (daten.map fun v => { v with inkraft := ⟨2100, 1, 1⟩ }) wirksamNachInkraft ja ≠ 236) ∧
    ((mutiere (fun m => { m with wirkung := some (.ab ⟨1900, 1, 1⟩) }) daten).filter wirktZurueck).length ≠ 1 ∧
    ((mutiereMit (fun v m => { m with wirkung := some (.nachAblauf v.inkraft) }) daten).filter wirktZurueck).length ≠ 1 ∧
    (((mutiere (fun m => { m with wirkung := none }) daten).filter fun v => (alleMassnahmen [v]).any (·.wirkung.isNone)).length ≠ 5) ∧
    (((alleMassnahmen (mutiere (fun m => { m with wirkung := if m.art == Art.errichten then none else m.wirkung }) daten)).filter (·.wirkung.isNone)).length ≠ 7) := by decide +kernel

/-- **Ermächtigung und Kurztitel (Mutanten):** Paragraph 10, fehlender Eingang oder Fassung im Jahr 2100 (`ermaechtigung_9`, `fassung_nicht_juenger`); Verordnung im Jahr 1800 statt der genannten Fassung
(`fassung_nicht_juenger`); Art vertauscht oder fremder Ort, keine Orte im Kurztitel (`titel_art_stimmt`, `titel_nennt_orte`); die Verordnungen in zwei Hälften vor und nach dem 1. 6. 1999 verschoben
(`grenze_juni_1999`); die Änderung des RIS bei allen oder bei keiner Verordnung (`fassung_unveraendert`). -/
theorem titel_mutanten :
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with paragraph := 10 } }) ermaechtigungParagraph9 ja ≠ 242) ∧
    (zaehle (daten.map fun v => { v with grundlage := none }) ermaechtigungParagraph9 ja ≠ 242) ∧
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with fassung := g.fassung.map fun f => { f with jahr := 2100 } } })
        fassungNichtJuenger ja ≠ 82) ∧
    (zaehle (daten.map fun v => { v with organ := match v.organ with | .bgbl b => .bgbl { b with jahr := 1800 } | o => o }) fassungNichtJuenger ja ≠ 82) ∧
    (zaehle (mutiere (fun m => { m with art := if m.art == Art.errichten then Art.auflassen else m.art }) daten) titelArtStimmt ja ≠ 243) ∧
    (zaehle (daten.map fun v => { v with titelArten := some [Art.verlegen] }) titelArtStimmt ja ≠ 243) ∧
    (zaehle (mutiere (fun m => { m with ort := some "Atlantis" }) daten) titelNenntOrte ja ≠ 241) ∧
    (zaehle (daten.map fun v => { v with titelOrte := some [] }) titelNenntOrte ja ≠ 241) ∧
    ((daten.map fun v => { v with inkraft := ⟨1900, 1, 1⟩ }).filter (fun v => (match v.organ with | .bgbl _ => true | _ => false) && Datum.lt v.inkraft ⟨1999, 6, 1⟩)).length ≠ 105 ∧
    ((daten.map fun v => { v with inkraft := ⟨2100, 1, 1⟩ }).filter (fun v => (match v.organ with | .bgbl _ => true | _ => false) && Datum.lt v.inkraft ⟨1999, 6, 1⟩)).length ≠ 105 ∧
    ((daten.map fun v => if v.gesetzesnummer == "10003700" then { v with inkraft := ⟨1999, 6, 1⟩ } else v).filter
        (fun v => (match v.organ with | .bgbl _ => true | _ => false) && Datum.lt v.inkraft ⟨1999, 6, 1⟩)).length ≠ 105 ∧
    (zaehle (daten.map fun v => { v with geaendertDurch := some "BGBl. Nr. 1/1900" }) fassungUnveraendert ja ≠ 242) ∧
    (zaehle (daten.map fun v => { v with geaendertDurch := none }) fassungUnveraendert offen ≠ 2) := by decide +kernel

/-- **Stellenzahl je Sprengel (Mutanten):** Alle Errichtungen als Verlegung, alle Auflassungen mit Zahl 10, alle Errichtungen entfernt, alle Verlegungen entfernt (`sprengel_bedarf` ändert sich); fehlende
Zahlen bei Auflassungen machen den Sprengel `offen`, Zahl 10 bei Auflassungen macht ihn `nein` (`sprengel_nie_negativ`). -/
theorem sprengel_mutanten :
    (sprengelBedarf (mutiere (fun m => { m with art := if m.art == Art.errichten then Art.verlegen else m.art }) daten) ≠ sprengelBedarf daten) ∧
    (sprengelBedarf (mutiere (fun m => { m with zahl := if m.art == Art.auflassen then some 10 else m.zahl }) daten) ≠ sprengelBedarf daten) ∧
    (sprengelBedarf (daten.map fun v => { v with massnahmen := v.massnahmen.map (·.filter fun m => m.art != Art.errichten) }) ≠ sprengelBedarf daten) ∧
    (sprengelBedarf (daten.map fun v => { v with massnahmen := v.massnahmen.map (·.filter fun m => m.art != Art.verlegen) }) ≠ sprengelBedarf daten) ∧
    (anzahlW (sprengelErgebnisse (anfangsbestand 100 100 100) (mutiere (fun m => { m with zahl := if m.art == Art.auflassen then none else m.zahl }) daten)) ja ≠ 16) ∧
    (anzahlW (sprengelErgebnisse (anfangsbestand 5 1 2) (mutiere (fun m => { m with zahl := if m.art == Art.auflassen then some 10 else m.zahl }) daten)) nein ≠ 0) := by decide +kernel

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

/-- **Doppelte, grober Schlüssel (Mutanten):** Drei Maßnahmen doppelt aufgenommen oder alle Orte entfernt (`doppelte_sichtbar`, erster Teilsatz); dieselben Tage in anderer Schreibweise (alle ‚ab‘) ändern
den groben Schlüssel dagegen nicht. -/
theorem doppelte_grob_mutanten :
    (mehrfach schluesselNr ((alleMassnahmen (daten ++ daten.take 3)).map schluessel) == [doeblingSchluessel]) = false ∧
    (mehrfach schluesselNr ((alleMassnahmen (mutiere (fun m => { m with ort := none }) daten)).map schluessel) == [doeblingSchluessel]) = false ∧
    (mehrfach schluesselNr ((alleMassnahmen (mutiere (fun m => { m with wirkung := m.wirkung.map fun w => Wirkung.ab w.tag }) daten)).map schluessel) == [doeblingSchluessel]) = true := by
  decide +kernel

/-- **Sprengel gegen Liste (Mutanten):** Fehlt ein Sprengel in der Liste, schlägt die Prüfung an; ist ein Sprengel in den Daten ein fremder oder fehlt er, geht `ja` verloren (`sprengel_gegen_liste`); ein
fehlender Sprengel in den Daten wird gefunden, auch wenn er nur bei Verlegungen fehlt (`alle_haben_sprengel`). -/
theorem liste_mutanten :
    ((alleMassnahmen (mutiere (fun m => { m with sprengel := none }) daten)).all (·.sprengel.isSome) = false) ∧
    ((alleMassnahmen (mutiere (fun m => { m with sprengel := if m.art == Art.verlegen then none else m.sprengel }) daten)).all (·.sprengel.isSome) = false) ∧
    (zaehle (mutiere (fun m => { m with sprengel := some "Atlantis" }) daten) (sprengelGeprueft (some sprengelListe)) ja ≠ 242) ∧
    (zaehle (mutiere (fun m => { m with sprengel := none }) daten) (sprengelGeprueft (some sprengelListe)) ja ≠ 242) ∧
    (zaehle daten (sprengelGeprueft (some (sprengelListe.drop 1))) nein ≠ 0) := by decide +kernel

end AustrianLawLean.Gruppen.Notarstellen
