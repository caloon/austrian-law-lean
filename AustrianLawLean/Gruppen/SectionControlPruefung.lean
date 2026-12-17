import AustrianLawLean.Gruppen.SectionControlDaten

/-!
# Gruppe ‚Section Control-Messstreckenverordnungen‘: Sätze über die ganze Liste

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Instanzen (`SectionControl.daten`, erzeugt von `tools/gruppen_formal.py` aus dem RIS, Fassung vom 17. 12. 2026)
und die Prüffunktionen (`AustrianLawLean/Gruppen/SectionControl.lean`) sind getrennt von diesen Sätzen. Die Rechtsgrundlagen (§ 98a StVO 1960, § 11 Abs 1 BGBlG 2004) stehen im Kopf von
`AustrianLawLean/Gruppen/SectionControl.lean`. Jeder Satz hat drei Ausgänge (`ja`, `nein`, `offen`); was die Verordnung nicht sagt, ist `offen`, nicht ‚erfüllt‘. Ein `nein` ist nur ein
Kandidat (am Text und am BGBl-PDF zu prüfen), kein Fund. Die Reihenfolge der Liste ist das Inkrafttreten, bei gleichem Tag die Gesetzesnummer des RIS.

## Befunde

* **Bestand (`bestand_zaehlt`):** 44 Verordnungen (BGBl. II Nr. 168/2007 bis 278/2026), je mit Gesetzesnummer und Dokumentnummern (Kopf, § 1 bis § 4). 37 mit gelesenen Abschnitten (59 Abschnitte, davon
  12 für ‚beide‘ Richtungen), 7 teilweise erfasst (`abschnitte := none`: Rampen, ‚bzw.‘, eine Anmerkung des RIS, ein Schreibfehler ‚k 2,745‘): BGBl. II Nr. 287/2014 (Linz-Hummelhof), 273/2021 (S 33), 12/2023 (A 7 Urfahr–Dornach),
  49/2023 (Nordbrücke), 173/2024 (Stockerau), 95/2025 (Prater Hochstraße), 278/2026 (A 7 Franzosenhausweg). Bei 3 davon (Nordbrücke, Stockerau, Franzosenhausweg) nennt § 1 mehrere Straßen. Keine Verordnung nennt eine Länge der Strecke
  oder eine zulässige Höchstgeschwindigkeit.
* **Kundmachung (`inkraft_stimmt`, `inkraft_nach_kundmachung`):** Bei allen 44 ist das Inkrafttreten nach dem RIS der Folgetag der Ausgabe des Stücks (BGBl authentisch, § 11 Abs 1 BGBlG 2004) oder der Tag, den der Wortlaut nennt
  (4 Verordnungen: BGBl. II Nr. 307/2015 und 224/2017 mit dem Folgetag, 238/2024 am 20. 9. und 239/2024 am 4. 10. 2024, jeweils nach der Ausgabe am 3. 9. 2024). Der Tag der Kundmachung ist der Ausgabetag aus dem BGBl-Kopf, nicht das Inkrafttreten des RIS.
* **Ermächtigung (`ermaechtigung_98a`):** 42 Verordnungen stützen sich im Eingang auf § 98a Abs 1 StVO 1960. Zwei nennen § 100 Abs 5b StVO 1960: BGBl. II Nr. 168/2007 (Gesetzesnummer 20005387; 2007 war Abs 5b alt der Tatort, § 98a
  stand noch nicht in dieser Form, siehe Kopf) und BGBl. II Nr. 307/2015 (20009312, ‚Wechselabschnitt 2015‘): Für 2015 ist das ein **Kandidat** (der Eingang nennt eine Bestimmung, die keine Messstrecke festlegt; am BGBl-PDF zu prüfen).
* **StVO-Fundstelle (`stvo_fundstelle`):** 13 Eingänge zitieren die StVO als ‚BGBl. Nr. 159/1960‘ (richtig), 6 als ‚BGBl. Nr. 159/1969‘: BGBl. II Nr. 273/2021, 12/2023, 41/2023, 239/2024, 95/2025, 97/2025 (**Kandidaten**, ein Schreibfehler im Eingang;
  die Fassung ‚zuletzt geändert durch …‘ ist bei allen 19 nicht jünger als die Verordnung, `fassung_nicht_juenger`). 25 nennen keine Fundstelle (`offen`).
* **Einrichtung und Ankündigung (`einrichtung_wortlaut`, `ankuendigung_abs4`):** § 98a nennt eine ‚bildverarbeitende technische Einrichtung‘; so heißt sie nur in BGBl. II Nr. 28/2018, 43 Verordnungen schreiben ‚bildgebend‘ oder
  ‚automatisches Geschwindigkeitsmesssystem‘ (Abweichung im Wortlaut, `offen`, nie `nein`). Die Ankündigung heißt bei 42 ‚anzukündigen‘ (wie § 98a Abs 4), bei 2 ‚anzuzeigen‘ (dieselben beiden Verordnungen wie bei § 100 Abs 5b: **Kandidaten**).
* **Straße (`strasse_im_titel`):** Bei 17 Verordnungen nennt der Kurztitel eine Straße, und sie steht auch in § 1; bei 27 nennt er keine (`offen`).
* **Länge (`strecke_positiv`, `laenge_stimmt`):** Alle 59 gelesenen Strecken haben positive Länge. Eine genannte Länge gibt es nirgends: `laenge_stimmt` ist bei allen 44 `offen`; der Satz ist an einer Mustervorlage mit genannter Länge geprüft (Gegenproben).
* **Zählrichtung (`zaehlrichtung`):** Jeder Straße und Richtung ordnet das Modell die Zählung der Straßenkilometer zu (A 2 Richtung Wien fallend, Richtung Italien steigend, …). Bei 21 ist das einheitlich, bei 19 gibt es nichts zu vergleichen.
  Vier sind `nein`: BGBl. II Nr. 28/2018, 33/2018, 243/2018 und 244/2018 (alle A 2). **Kandidat:** BGBl. II Nr. 33/2018 (Tunnel Kollmann) nennt für die Fahrtrichtung Italien den Abschnitt ‚von km 272,52 bis km 271,67‘, also fallend,
  während alle anderen Verordnungen die Richtung Italien steigend zählen; ändert man nur diesen Abschnitt, sind alle 4 `ja` (`zaehlrichtung_ein_ausreisser`). Die anderen drei sind nur deshalb `nein`, weil sie in der Gegenprobe denselben Richtungsnamen haben.
* **Doppel (`doppel_zwei`):** Zwei Verordnungen legen auf derselben Straße und in derselben Richtung überlappende Messstrecken fest: A 8, BGBl. II Nr. 282/2014 (Weibern–Haag, km 37,60 bis 41,80, beide Richtungen) und BGBl. II Nr. 374/2016 (Haag–Ried, ab km 41,46):
  Überlappung 340 m. Beide gelten laut RIS (keine Aufhebung der einen durch die andere): **Kandidat** (am Text und BGBl-PDF zu prüfen). 31 sind frei von Doppeln, 11 `offen` (7 nicht gelesen, 4 mit einer ungelesenen Verordnung auf derselben Straße).
* **Aufhebungen (`aufhebung_aelter`, `ersatz_nahtlos`, `ersetzt_nicht_im_bestand`):** 23 Verordnungen heben 25 ältere Verordnungen auf (keine ist im Bestand der 44 mehr; sie sind im RIS nicht geltend). Bei 2 nennt die Aufhebung einen Tag (‚mit Ablauf des 15. 10. 2015‘ und ‚des 23. 8. 2017‘), und die neue tritt am Folgetag in Kraft.
* **Fassung (`fassung_unveraendert`):** 4 Verordnungen führt das RIS in geänderter Fassung (BGBl. II Nr. 168/2007 geändert durch 32/2018, 154/2015 durch 189/2015, 12/2023 durch 39/2023, 248/2025 durch 87/2026); die Daten stammen aus der geänderten Fassung (`offen`).
* **Ortsangaben:** 62 Namen aus Titel und Text (31 Orte, 4 Knoten, 3 Anschlussstellen, 24 Bauwerke; 2 stammen nur aus dem Text); BGBl. II Nr. 212/2016 (A 4 Generalerneuerung) nennt keinen. Sie sind Quelle der Gruppenkarte; kein Satz.

## Nicht modelliert

* Ob eine Messstrecke ‚dringend erforderlich‘ war (§ 98a Abs 1), die Verständigung der Landespolizeidirektion (Satz 4) und die tatsächliche Ankündigung (Abs 4): steht in keiner Verordnung.
* Die zulässige Höchstgeschwindigkeit (§ 43 StVO) und die Länge der Messstrecke als eigene Angabe: nicht im Wortlaut; deshalb auch kein Satz zu einer Mindest- oder Höchstlänge (§ 98a nennt keine).
* Eine Beschränkung auf Autobahnen oder Schnellstraßen: § 98a hat keine, deshalb gibt es keinen Satz ‚erlaubte Straße‘.
* Die Stammfassung der 4 geänderten Verordnungen; die Abschnitte der 7 nicht gelesenen Verordnungen; ein befristetes Außerkrafttreten, das nicht im Text der Verordnung selbst steht (z. B. ‚2017-2018‘ im Kurztitel).
* Ob die Straßenkilometer im Gelände dort liegen, wo der Name steht (Karte nur als Namensliste).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 44 Section Control-Messstreckenverordnungen, Kundmachung, Ermächtigung, Zählrichtung und Doppel als Sätze über die ganze Liste | `bestand_zaehlt`, `inkraft_stimmt`, `ermaechtigung_98a`, `zaehlrichtung`, `doppel_zwei`

namespace AustrianLawLean.Gruppen.SectionControl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gesetzesnummern der Verordnungen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def nummern (l : List Verordnung) (p : Verordnung → Wertung) (w : Wertung) : List String :=
  (l.filter fun v => p v == w).map (·.gesetzesnummer)

/-- Alle gelesenen Abschnitte der Liste. -/
def alleAbschnitte (l : List Verordnung) : List Abschnitt := l.flatMap fun v => v.abschnitte.getD []

/-- Keine Zeichenkette kommt in der Liste zweimal vor. -/
def ohneDoppelte (l : List String) : Bool := l.eraseDups.length == l.length

/-- Eine Verordnung mit `f` verändern, wo die Gesetzesnummer `n` stimmt. -/
def aendere (n : String) (f : Verordnung → Verordnung) (l : List Verordnung) : List Verordnung :=
  l.map fun v => if v.gesetzesnummer == n then f v else v

/-- Die Abschnitte jeder Verordnung mit `f` verändern. -/
def mutiereAbschnitte (f : Abschnitt → Abschnitt) (l : List Verordnung) : List Verordnung :=
  l.map fun v => { v with abschnitte := v.abschnitte.map (·.map f) }

/-- Ein Abschnitt mit vertauschtem Beginn und Ende. -/
def Abschnitt.umgekehrt (a : Abschnitt) : Abschnitt := { a with beginn := a.ende, ende := a.beginn }

/-- Eine erfundene Verordnung für Gegenproben (nicht aus dem RIS): Ausgabe am 10. 1. 2020, Inkrafttreten am 11. 1., § 98a Abs 1, A 9, ein steigender Abschnitt Richtung Wien von km 1,0 bis km 3,0. -/
def muster : Verordnung :=
  { titel := "Muster", bgbl := ⟨BglTeil.ii, 10, 2020⟩, gesetzesnummer := "1", nor := "N0", bestimmungen := ["N1", "N2"],
    ausgabe := some ⟨2020, 1, 10⟩, inkraft := ⟨2020, 1, 11⟩, inkraftText := none,
    grundlage := some ⟨"98a", "1", some ⟨BglTeil.alt, 159, 1960⟩, some ⟨BglTeil.i, 52, 2019⟩⟩,
    einrichtung := some .bildverarbeitend, ankuendigung := some .ankuendigen, titelStrasse := some ⟨.autobahn, 9⟩,
    strassen := some [⟨.autobahn, 9⟩], abschnitte := some [⟨some "Wien", false, none, 1000, 3000, none⟩], ersetzt := [], orte := [], geaendertDurch := none }

/-- Ein zweiter Abschnitt für die Doppelproben. -/
def abschnittAb (von bis : Nat) : Abschnitt := ⟨some "Wien", false, none, von, bis, none⟩

/-- Eine zweite Verordnung (andere Nummern) mit einem Abschnitt `a` auf derselben Straße. -/
def zweite (a : Abschnitt) : Verordnung :=
  { muster with gesetzesnummer := "2", nor := "M0", bgbl := ⟨BglTeil.ii, 11, 2020⟩, abschnitte := some [a] }

/-- Die Verordnung der Daten mit dieser Gesetzesnummer (`muster`, wo es keine gibt). -/
def vo (n : String) : Verordnung := (daten.find? (·.gesetzesnummer == n)).getD muster

/-- **Bestand:** 44 Verordnungen; Gesetzesnummer, Dokumentnummer des Kopfs und Fundstelle kommen nicht doppelt vor, auch keine Dokumentnummer der Bestimmungen; 37 mit gelesenen Abschnitten (59 Abschnitte),
7 ohne; 41 mit genau einer Straße; alle Verordnungen sind im BGBl. II kundgemacht. -/
theorem bestand_zaehlt :
    daten.length = 44 ∧ ohneDoppelte (daten.map (·.gesetzesnummer)) = true ∧ ohneDoppelte (daten.map (·.nor)) = true ∧
    ohneDoppelte (daten.flatMap (·.bestimmungen)) = true ∧
    ohneDoppelte (daten.map fun v => s!"{v.bgbl.nr}/{v.bgbl.jahr}") = true ∧ daten.all (·.bgbl.teil == BglTeil.ii) = true ∧
    (daten.filter (·.abschnitte.isSome)).length = 37 ∧ (alleAbschnitte daten).length = 59 ∧ ((alleAbschnitte daten).filter (·.beide)).length = 12 ∧
    (daten.filter fun v => v.einzigeStrasse.isSome).length = 41 ∧
    nummern daten (fun v => if v.abschnitte.isSome then ja else offen) offen =
      ["20008982", "20011573", "20012156", "20012180", "20012624", "20012890", "20013299"] ∧
    ((alleAbschnitte daten).filter fun a => a.laenge.isSome).length = 0 := by decide +kernel

/-- **Satz (Kundmachung und Inkrafttreten):** Bei allen 44 Verordnungen tritt die Verordnung am Folgetag der Ausgabe in Kraft oder an dem Tag, den ihr Wortlaut nennt. Keine verletzt es. -/
theorem inkraft_stimmt :
    zaehle daten inkraftStimmt ja = 44 ∧ zaehle daten inkraftStimmt nein = 0 ∧ zaehle daten inkraftStimmt offen = 0 := by decide +kernel

/-- Vier Verordnungen nennen einen eigenen Tag des Inkrafttretens im Wortlaut. -/
theorem inkraft_text_vier :
    nummern daten (fun v => if v.inkraftText.isSome then ja else nein) ja = ["20009312", "20009966", "20012676", "20012677"] := by decide +kernel

/-- **Satz (Inkrafttreten nach der Kundmachung):** Bei allen 44 Verordnungen liegt das Inkrafttreten nach dem Tag der Ausgabe. -/
theorem inkraft_nach_kundmachung :
    zaehle daten inkraftNachKundmachung ja = 44 ∧ zaehle daten inkraftNachKundmachung nein = 0 ∧ zaehle daten inkraftNachKundmachung offen = 0 := by decide +kernel

/-- **Satz (Ermächtigung):** 42 Eingänge nennen § 98a Abs 1 StVO 1960; BGBl. II Nr. 168/2007 und 307/2015 nennen § 100 Abs 5b (Kandidat für 2015). -/
theorem ermaechtigung_98a :
    zaehle daten ermaechtigung98a ja = 42 ∧ zaehle daten ermaechtigung98a nein = 2 ∧ zaehle daten ermaechtigung98a offen = 0 ∧
    nummern daten ermaechtigung98a nein = ["20005387", "20009312"] := by decide +kernel

/-- **Satz (Fundstelle der StVO):** 13 Eingänge zitieren BGBl. Nr. 159/1960, 6 zitieren 159/1969 (Kandidaten), 25 nennen keine Fundstelle. -/
theorem stvo_fundstelle :
    zaehle daten stvoFundstelle ja = 13 ∧ zaehle daten stvoFundstelle nein = 6 ∧ zaehle daten stvoFundstelle offen = 25 ∧
    nummern daten stvoFundstelle nein = ["20011573", "20012156", "20012174", "20012677", "20012890", "20012892"] := by decide +kernel

/-- Die im Eingang genannte Fassung der StVO ist bei allen 19 Verordnungen, die eine nennen, nicht jünger als die Verordnung. -/
theorem fassung_nicht_juenger :
    zaehle daten fassungNichtJuenger ja = 19 ∧ zaehle daten fassungNichtJuenger nein = 0 ∧ zaehle daten fassungNichtJuenger offen = 25 := by decide +kernel

/-- **Satz (Einrichtung):** Nur BGBl. II Nr. 28/2018 sagt ‚bildverarbeitende technische Einrichtung‘ wie § 98a Abs 1; 43 sagen anderes (`offen`). -/
theorem einrichtung_wortlaut :
    zaehle daten einrichtungWortlaut ja = 1 ∧ zaehle daten einrichtungWortlaut nein = 0 ∧ zaehle daten einrichtungWortlaut offen = 43 ∧
    nummern daten einrichtungWortlaut ja = ["20010150"] := by decide +kernel

/-- **Satz (Ankündigung):** 42 sagen wie § 98a Abs 4 ‚anzukündigen‘, 2 ‚anzuzeigen‘ (dieselben wie bei der Ermächtigung nach § 100 Abs 5b). -/
theorem ankuendigung_abs4 :
    zaehle daten ankuendigungAbs4 ja = 42 ∧ zaehle daten ankuendigungAbs4 nein = 2 ∧ zaehle daten ankuendigungAbs4 offen = 0 ∧
    nummern daten ankuendigungAbs4 nein = ["20005387", "20009312"] := by decide +kernel

/-- **Satz (Straße im Titel):** Bei 17 Verordnungen steht die Straße des Kurztitels in § 1; bei 27 nennt der Kurztitel keine Straße. -/
theorem strasse_im_titel :
    zaehle daten strasseImTitel ja = 17 ∧ zaehle daten strasseImTitel nein = 0 ∧ zaehle daten strasseImTitel offen = 27 := by decide +kernel

/-- **Satz (Länge):** Alle 37 Verordnungen mit gelesenen Abschnitten haben nur Strecken mit positiver Länge; 7 sind nicht gelesen (`offen`). -/
theorem strecke_positiv :
    zaehle daten streckePositiv ja = 37 ∧ zaehle daten streckePositiv nein = 0 ∧ zaehle daten streckePositiv offen = 7 := by decide +kernel

/-- **Satz (genannte Länge):** Keine Verordnung nennt eine Länge: alle 44 `offen`; der Satz ist an der Mustervorlage geprüft (`laenge_gegenproben`). -/
theorem laenge_stimmt :
    zaehle daten laengeStimmt ja = 0 ∧ zaehle daten laengeStimmt nein = 0 ∧ zaehle daten laengeStimmt offen = 44 := by decide +kernel

/-- **Satz (Zählrichtung):** 21 Verordnungen zählen die Richtungen einheitlich, 19 haben nichts zu vergleichen; 4 sind `nein` (A 2, BGBl. II Nr. 28/2018, 33/2018, 243/2018, 244/2018). -/
theorem zaehlrichtung :
    zaehle daten (zaehlrichtungStimmt daten) ja = 21 ∧ zaehle daten (zaehlrichtungStimmt daten) nein = 4 ∧ zaehle daten (zaehlrichtungStimmt daten) offen = 19 ∧
    nummern daten (zaehlrichtungStimmt daten) nein = ["20010150", "20010152", "20010308", "20010309"] := by decide +kernel

/-- Der Ausreißer ist BGBl. II Nr. 33/2018 (Tunnel Kollmann, Fahrtrichtung Italien ‚von km 272,52 bis km 271,67‘): Mit vertauschtem Beginn und Ende dieses Abschnitts allein sind alle 44 `ja` oder `offen`. -/
theorem zaehlrichtung_ein_ausreisser :
    let d := aendere "20010152" (fun v => { v with abschnitte := v.abschnitte.map (·.map fun a => if a.fahrtrichtung == some "Italien" then a.umgekehrt else a) }) daten
    zaehle d (zaehlrichtungStimmt d) nein = 0 ∧ zaehle d (zaehlrichtungStimmt d) ja = 25 := by decide +kernel

/-- **Satz (Doppel):** 31 Verordnungen sind frei von Doppeln, 2 haben eines (A 8, BGBl. II Nr. 282/2014 und 374/2016, Überlappung 340 m, beide laut RIS geltend), 11 sind `offen` (7 nicht gelesen, 4 mit
ungelesener Verordnung auf derselben Straße). -/
theorem doppel_zwei :
    zaehle daten (doppelFrei daten) ja = 31 ∧ zaehle daten (doppelFrei daten) nein = 2 ∧ zaehle daten (doppelFrei daten) offen = 11 ∧
    nummern daten (doppelFrei daten) nein = ["20008978", "20009723"] := by decide +kernel

/-- Die Überlappung der beiden A-8-Verordnungen ist 340 m lang (km 41,46 bis 41,80). -/
theorem doppel_ueberlappung_340 :
    ((daten.filter fun v => v.gesetzesnummer == "20008978").flatMap (·.abschnitte.getD [])).map (fun a => (a.untere, a.obere)) = [(37600, 41800)] ∧
    ((daten.filter fun v => v.gesetzesnummer == "20009723").flatMap (·.abschnitte.getD [])).map (fun a => (a.untere, a.obere)) = [(41460, 52820), (41580, 52820)] ∧
    min 41800 52820 - max 37600 41460 = 340 := by decide +kernel

/-- Die Doppel liegen im Bestand der RIS-Verordnungen nicht im Zeitverlauf getrennt: Keine Verordnung der Liste hebt eine andere der Liste auf (`ersetzt_nicht_im_bestand`). -/
theorem doppel_beide_geltend :
    (daten.filter fun v => v.gesetzesnummer == "20008978" || v.gesetzesnummer == "20009723").all (fun v => (endeTag daten v).isNone) = true ∧
    zeitlichUeberlappt daten (vo "20008978") (vo "20009723") = true := by decide +kernel

/-- **Satz (Aufhebung):** 23 Verordnungen heben ältere Verordnungen auf, jede aufgehobene ist älter; die übrigen 21 heben keine auf (`offen`). -/
theorem aufhebung_aelter :
    zaehle daten aufhebungAelter ja = 23 ∧ zaehle daten aufhebungAelter nein = 0 ∧ zaehle daten aufhebungAelter offen = 21 ∧
    (daten.map fun v => v.ersetzt.length).foldl (· + ·) 0 = 25 := by decide +kernel

/-- **Satz (nahtloser Ersatz):** Wo die Aufhebung einen Tag nennt (2 Verordnungen: BGBl. II Nr. 307/2015 und 224/2017), tritt die neue Verordnung am Folgetag in Kraft. -/
theorem ersatz_nahtlos :
    zaehle daten ersatzNahtlos ja = 2 ∧ zaehle daten ersatzNahtlos nein = 0 ∧ zaehle daten ersatzNahtlos offen = 42 ∧
    nummern daten ersatzNahtlos ja = ["20009312", "20009966"] := by decide +kernel

/-- **Satz (aufgehoben, nicht mehr im Bestand):** Keine aufgehobene Verordnung steht noch im Bestand der 44. -/
theorem ersetzt_nicht_im_bestand :
    zaehle daten (ersetztNichtImBestand daten) ja = 23 ∧ zaehle daten (ersetztNichtImBestand daten) nein = 0 ∧
    zaehle daten (ersetztNichtImBestand daten) offen = 21 := by decide +kernel

/-- **Satz (Fassung):** 40 Verordnungen sind laut RIS unverändert, 4 geändert (`offen`; BGBl. II Nr. 168/2007, 154/2015, 12/2023, 248/2025). -/
theorem fassung_unveraendert :
    zaehle daten fassungUnveraendert ja = 40 ∧ zaehle daten fassungUnveraendert nein = 0 ∧ zaehle daten fassungUnveraendert offen = 4 ∧
    (daten.filter (·.geaendertDurch.isSome)).map (fun v => (v.gesetzesnummer, v.geaendertDurch)) =
      [("20005387", some "BGBl. II Nr. 32/2018"), ("20009199", some "BGBl. II Nr. 189/2015"), ("20012156", some "BGBl. II Nr. 39/2023"),
       ("20013010", some "BGBl. II Nr. 87/2026")] := by decide +kernel

/-! ## Gegenproben an einer Mustervorlage -/

/-- Die Prüfungen von Kundmachung, Ermächtigung, Fundstelle, Einrichtung und Ankündigung an der Mustervorlage: das Ergebnis der Vorlage, dann die Abweichungen. -/
theorem muster_gegenproben :
    inkraftStimmt muster = ja ∧ inkraftStimmt { muster with inkraft := ⟨2020, 1, 10⟩ } = nein ∧ inkraftStimmt { muster with inkraft := ⟨2020, 1, 12⟩ } = nein ∧
    inkraftStimmt { muster with ausgabe := none } = offen ∧
    inkraftStimmt { muster with inkraftText := some ⟨2020, 1, 15⟩, inkraft := ⟨2020, 1, 15⟩ } = ja ∧
    inkraftStimmt { muster with inkraftText := some ⟨2020, 1, 15⟩ } = nein ∧
    inkraftStimmt { muster with ausgabe := some ⟨2020, 1, 31⟩, inkraft := ⟨2020, 2, 1⟩ } = ja ∧
    inkraftStimmt { muster with ausgabe := some ⟨2020, 2, 28⟩, inkraft := ⟨2020, 2, 29⟩ } = ja ∧
    inkraftStimmt { muster with ausgabe := some ⟨2019, 2, 28⟩, inkraft := ⟨2019, 3, 1⟩ } = ja ∧
    inkraftNachKundmachung muster = ja ∧ inkraftNachKundmachung { muster with inkraft := ⟨2020, 1, 10⟩ } = nein ∧
    inkraftNachKundmachung { muster with inkraft := ⟨2020, 1, 9⟩ } = nein ∧ inkraftNachKundmachung { muster with inkraft := ⟨2020, 2, 1⟩ } = ja ∧
    inkraftNachKundmachung { muster with ausgabe := none } = offen ∧
    ermaechtigung98a muster = ja ∧ ermaechtigung98a { muster with grundlage := some ⟨"100", "5b", none, none⟩ } = nein ∧
    ermaechtigung98a { muster with grundlage := some ⟨"98a", "2", none, none⟩ } = nein ∧ ermaechtigung98a { muster with grundlage := none } = offen ∧
    stvoFundstelle muster = ja ∧ stvoFundstelle { muster with grundlage := some ⟨"98a", "1", some ⟨BglTeil.alt, 159, 1969⟩, none⟩ } = nein ∧
    stvoFundstelle { muster with grundlage := some ⟨"98a", "1", some ⟨BglTeil.ii, 159, 1960⟩, none⟩ } = nein ∧
    stvoFundstelle { muster with grundlage := some ⟨"98a", "1", none, none⟩ } = offen ∧ stvoFundstelle { muster with grundlage := none } = offen ∧
    fassungNichtJuenger muster = ja ∧ fassungNichtJuenger { muster with grundlage := some ⟨"98a", "1", none, some ⟨BglTeil.i, 1, 2021⟩⟩ } = nein ∧
    fassungNichtJuenger { muster with grundlage := some ⟨"98a", "1", none, some ⟨BglTeil.i, 1, 2020⟩⟩ } = ja ∧
    fassungNichtJuenger { muster with grundlage := some ⟨"98a", "1", none, none⟩ } = offen ∧
    einrichtungWortlaut muster = ja ∧ einrichtungWortlaut { muster with einrichtung := some .bildgebend } = offen ∧
    einrichtungWortlaut { muster with einrichtung := none } = offen ∧
    ankuendigungAbs4 muster = ja ∧ ankuendigungAbs4 { muster with ankuendigung := some .anzeigen } = nein ∧ ankuendigungAbs4 { muster with ankuendigung := none } = offen ∧
    fassungUnveraendert muster = ja ∧ fassungUnveraendert { muster with geaendertDurch := some "BGBl. II Nr. 1/2021" } = offen ∧
    strasseImTitel muster = ja ∧ strasseImTitel { muster with titelStrasse := some ⟨.autobahn, 10⟩ } = nein ∧
    strasseImTitel { muster with titelStrasse := some ⟨.schnellstrasse, 9⟩ } = nein ∧ strasseImTitel { muster with titelStrasse := none } = offen ∧
    strasseImTitel { muster with strassen := none } = offen ∧
    strasseImTitel { muster with strassen := some [⟨.autobahn, 10⟩, ⟨.autobahn, 9⟩] } = ja := by decide +kernel

/-- Streckenlänge und genannte Länge: Positive Länge ja, Beginn gleich Ende nein, kein Abschnitt nein, nicht gelesen offen; die genannte Länge stimmt (steigend wie fallend) ja, weicht um einen Meter ab
nein, fehlt offen; bei zwei Abschnitten entscheidet der abweichende. -/
theorem laenge_gegenproben :
    streckePositiv muster = ja ∧ streckePositiv { muster with abschnitte := some [abschnittAb 2000 2000] } = nein ∧
    streckePositiv { muster with abschnitte := some [] } = nein ∧ streckePositiv { muster with abschnitte := none } = offen ∧
    streckePositiv { muster with abschnitte := some [abschnittAb 1000 3000, abschnittAb 2000 2000] } = nein ∧
    laengeStimmt muster = offen ∧
    laengeStimmt { muster with abschnitte := some [{ abschnittAb 1000 3000 with laenge := some 2000 }] } = ja ∧
    laengeStimmt { muster with abschnitte := some [{ abschnittAb 3000 1000 with laenge := some 2000 }] } = ja ∧
    laengeStimmt { muster with abschnitte := some [{ abschnittAb 1000 3000 with laenge := some 1999 }] } = nein ∧
    laengeStimmt { muster with abschnitte := some [{ abschnittAb 1000 3000 with laenge := some 2001 }] } = nein ∧
    laengeStimmt { muster with abschnitte := some [{ abschnittAb 1000 3000 with laenge := some 2000 }, { abschnittAb 5000 4000 with laenge := some 999 }] } = nein ∧
    laengeStimmt { muster with abschnitte := some [{ abschnittAb 1000 3000 with laenge := some 2000 }, abschnittAb 5000 4000] } = ja ∧
    laengeStimmt { muster with abschnitte := none } = offen := by decide +kernel

/-- Aufhebungen: Die aufgehobene Verordnung ist älter (früherer Jahrgang oder kleinere Nummer im selben Teil und Jahrgang) `ja`; dieselbe, spätere oder jüngere Jahrgänge `nein`; im selben Jahrgang in einem
anderen Teil `offen`; keine Aufhebung `offen`. Der Ersatz ist nahtlos, wenn das Inkrafttreten der Folgetag des genannten Tages ist (auch über Monats- und Jahresgrenzen), sonst `nein`. -/
theorem aufhebung_gegenproben :
    aufhebungAelter muster = offen ∧
    aufhebungAelter { muster with ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, none⟩] } = ja ∧
    aufhebungAelter { muster with ersetzt := [⟨⟨BglTeil.ii, 999, 2019⟩, none⟩] } = ja ∧
    aufhebungAelter { muster with ersetzt := [⟨⟨BglTeil.ii, 10, 2020⟩, none⟩] } = nein ∧
    aufhebungAelter { muster with ersetzt := [⟨⟨BglTeil.ii, 11, 2020⟩, none⟩] } = nein ∧
    aufhebungAelter { muster with ersetzt := [⟨⟨BglTeil.ii, 5, 2021⟩, none⟩] } = nein ∧
    aufhebungAelter { muster with ersetzt := [⟨⟨BglTeil.i, 99, 2020⟩, none⟩] } = offen ∧
    aufhebungAelter { muster with ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, none⟩, ⟨⟨BglTeil.ii, 11, 2020⟩, none⟩] } = nein ∧
    aufhebungAelter { muster with ersetzt := [⟨⟨BglTeil.alt, 200, 1996⟩, none⟩, ⟨⟨BglTeil.ii, 9, 2020⟩, none⟩] } = ja ∧
    ersatzNahtlos muster = offen ∧
    ersatzNahtlos { muster with ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 1, 10⟩⟩] } = ja ∧
    ersatzNahtlos { muster with ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 1, 9⟩⟩] } = nein ∧
    ersatzNahtlos { muster with ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 1, 11⟩⟩] } = nein ∧
    ersatzNahtlos { muster with ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, none⟩] } = offen ∧
    ersatzNahtlos { muster with inkraft := ⟨2020, 2, 1⟩, ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 1, 31⟩⟩] } = ja ∧
    ersatzNahtlos { muster with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 12, 31⟩⟩] } = ja ∧
    ersatzNahtlos { muster with inkraft := ⟨2020, 3, 1⟩, ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 2, 29⟩⟩] } = ja ∧
    ersatzNahtlos { muster with inkraft := ⟨2020, 3, 1⟩, ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 2, 28⟩⟩] } = nein ∧
    ersetztNichtImBestand [muster] muster = offen ∧
    ersetztNichtImBestand [muster, zweite (abschnittAb 0 1)] { zweite (abschnittAb 0 1) with ersetzt := [⟨muster.bgbl, none⟩] } = nein ∧
    ersetztNichtImBestand [zweite (abschnittAb 0 1)] { zweite (abschnittAb 0 1) with ersetzt := [⟨muster.bgbl, none⟩] } = ja := by decide +kernel

/-- Zählrichtung: Gleiche Richtung, gleiche Zählung `ja`; gleiche Richtung, Gegenzählung `nein` (für beide); verschiedene Richtungen, eine Straße, ‚beide‘, andere Straße oder kein Abschnitt `offen` oder `ja`
ohne Vergleich. Die Fahrtrichtung geht vor der Richtungsfahrbahn. -/
theorem zaehlrichtung_gegenproben :
    let b := zweite (abschnittAb 5000 7000)
    let c := zweite (abschnittAb 7000 5000)
    zaehlrichtungStimmt [muster, b] muster = ja ∧ zaehlrichtungStimmt [muster, b] b = ja ∧
    zaehlrichtungStimmt [muster, c] muster = nein ∧ zaehlrichtungStimmt [muster, c] c = nein ∧
    zaehlrichtungStimmt [muster, zweite { abschnittAb 7000 5000 with fahrbahn := some "Salzburg" }] muster = ja ∧
    zaehlrichtungStimmt [muster, zweite { abschnittAb 7000 5000 with beide := true }] muster = ja ∧
    zaehlrichtungStimmt [muster, { c with strassen := some [⟨.autobahn, 10⟩] }] muster = ja ∧
    zaehlrichtungStimmt [muster, { c with strassen := some [⟨.autobahn, 10⟩, ⟨.autobahn, 9⟩] }] muster = ja ∧
    zaehlrichtungStimmt [muster] { muster with abschnitte := some [{ abschnittAb 1000 3000 with fahrbahn := none }] } = offen ∧
    zaehlrichtungStimmt [muster] { muster with abschnitte := some [abschnittAb 1000 1000] } = offen ∧
    zaehlrichtungStimmt [muster] { muster with abschnitte := none } = offen ∧
    zaehlrichtungStimmt [muster, zweite { abschnittAb 7000 5000 with fahrtrichtung := some "Salzburg" }] muster = ja ∧
    zaehlrichtungStimmt [muster, zweite { abschnittAb 7000 5000 with fahrtrichtung := some "Wien" }] muster = nein ∧
    zaehlrichtungStimmt [muster, zweite { abschnittAb 7000 5000 with fahrbahn := some "Salzburg", fahrtrichtung := some "Wien" }] muster = nein := by decide +kernel

/-- Doppel: Überlappung auf derselben Straße und Richtung zu gleicher Zeit ist `nein` (für beide); nur ein gemeinsamer Punkt, die Gegenrichtung, eine andere Straße, ein zeitlicher Abstand durch die Aufhebung der
einen durch die andere oder Abschnitte nach dem Ende sind `ja`; ‚beide‘ überlappt in beiden Richtungen; eine ungelesene Verordnung auf derselben oder einer unbekannten Straße ist `offen`. -/
theorem doppel_gegenproben :
    doppelFrei [muster] muster = ja ∧
    doppelFrei [muster, zweite (abschnittAb 2000 4000)] muster = nein ∧ doppelFrei [muster, zweite (abschnittAb 2000 4000)] (zweite (abschnittAb 2000 4000)) = nein ∧
    doppelFrei [muster, zweite (abschnittAb 0 1500)] muster = nein ∧ doppelFrei [muster, zweite (abschnittAb 1200 1800)] muster = nein ∧
    doppelFrei [muster, zweite (abschnittAb 3000 4000)] muster = ja ∧ doppelFrei [muster, zweite (abschnittAb 0 1000)] muster = ja ∧
    doppelFrei [muster, zweite (abschnittAb 4000 2000)] muster = ja ∧ doppelFrei [muster, zweite (abschnittAb 3000 1000)] muster = ja ∧
    doppelFrei [muster, zweite { abschnittAb 4000 2000 with beide := true }] muster = nein ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with strassen := some [⟨.autobahn, 10⟩] }] muster = ja ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with strassen := some [⟨.schnellstrasse, 9⟩] }] muster = ja ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with abschnitte := none }] muster = offen ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with strassen := some [⟨.autobahn, 9⟩, ⟨.autobahn, 10⟩] }] muster = offen ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with strassen := some [⟨.autobahn, 10⟩, ⟨.autobahn, 11⟩], abschnitte := none }] muster = ja ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with strassen := none }] muster = offen ∧
    doppelFrei [{ muster with abschnitte := none }, zweite (abschnittAb 2000 4000)] { muster with abschnitte := none } = offen ∧
    doppelFrei [{ muster with strassen := none }, zweite (abschnittAb 2000 4000)] { muster with strassen := none } = offen ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, none⟩] }] muster = ja ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, some ⟨2020, 12, 31⟩⟩] }] muster = ja ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, some ⟨2021, 1, 1⟩⟩] }] muster = nein ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, some ⟨2021, 1, 1⟩⟩] }]
      { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, some ⟨2021, 1, 1⟩⟩] } = nein ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2019, 1, 1⟩ }] muster = nein ∧
    doppelFrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2019, 1, 1⟩, ersetzt := [⟨muster.bgbl, none⟩] }] muster = ja ∧
    endeTag [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, none⟩] }] muster = some ⟨2021, 1, 1⟩ ∧
    endeTag [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, some ⟨2021, 1, 5⟩⟩] }] muster = some ⟨2021, 1, 6⟩ ∧
    endeTag [muster] muster = none := by decide +kernel

/-! ## Mutanten der Daten: Jeder Satz über die ganze Liste schlägt an einer Änderung der Daten an -/

/-- **Kundmachung (Mutanten):** Das Inkrafttreten einen Tag später, ohne Ausgabe oder mit einem falschen Tag im Wortlaut (`inkraft_stimmt`); Inkrafttreten am Tag der Ausgabe oder ohne Ausgabe
(`inkraft_nach_kundmachung`); der Tag im Wortlaut bei allen oder bei keiner Verordnung (`inkraft_text_vier`). Jeder Satz ändert sich. -/
theorem kundmachung_mutanten :
    (zaehle (daten.map fun v => { v with inkraft := Datum.folgetag v.inkraft }) inkraftStimmt ja ≠ 44) ∧
    (zaehle (daten.map fun v => { v with ausgabe := none }) inkraftStimmt ja ≠ 44) ∧
    (zaehle (daten.map fun v => { v with inkraftText := some ⟨1900, 1, 1⟩ }) inkraftStimmt ja ≠ 44) ∧
    (zaehle (daten.map fun v => { v with inkraft := v.ausgabe.getD v.inkraft }) inkraftNachKundmachung nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ausgabe := none }) inkraftNachKundmachung offen ≠ 0) ∧
    (nummern (daten.map fun v => { v with inkraftText := some ⟨1900, 1, 1⟩ }) (fun v => if v.inkraftText.isSome then ja else nein) ja ≠
      ["20009312", "20009966", "20012676", "20012677"]) ∧
    (nummern (daten.map fun v => { v with inkraftText := none }) (fun v => if v.inkraftText.isSome then ja else nein) ja ≠
      ["20009312", "20009966", "20012676", "20012677"]) := by decide +kernel

/-- **Ermächtigung, Fundstelle, Einrichtung, Ankündigung (Mutanten):** Paragraph 100 statt 98a bei allen, fehlender Eingang (`ermaechtigung_98a`); die StVO 1969 bei allen oder die Fundstelle 1960 bei allen
(`stvo_fundstelle`); die Fassung im Jahr 2100 oder die Verordnung im Jahr 1800 (`fassung_nicht_juenger`); alle ‚bildverarbeitend‘ oder alle ‚bildgebend‘ (`einrichtung_wortlaut`); alle ‚anzuzeigen‘ oder keine
(`ankuendigung_abs4`); die Änderung des RIS bei allen oder bei keiner Verordnung (`fassung_unveraendert`). -/
theorem grundlage_mutanten :
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with paragraph := "100" } }) ermaechtigung98a ja ≠ 42) ∧
    (zaehle (daten.map fun v => { v with grundlage := none }) ermaechtigung98a ja ≠ 42) ∧
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with paragraph := "98a", absatz := "1" } }) ermaechtigung98a nein ≠ 2) ∧
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with stvo := some ⟨BglTeil.alt, 159, 1969⟩ } }) stvoFundstelle ja ≠ 13) ∧
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with stvo := some ⟨BglTeil.alt, 159, 1960⟩ } }) stvoFundstelle nein ≠ 6) ∧
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with fassung := g.fassung.map fun f => { f with jahr := 2100 } } }) fassungNichtJuenger ja ≠ 19) ∧
    (zaehle (daten.map fun v => { v with bgbl := { v.bgbl with jahr := 1800 } }) fassungNichtJuenger ja ≠ 19) ∧
    (zaehle (daten.map fun v => { v with einrichtung := some .bildverarbeitend }) einrichtungWortlaut ja ≠ 1) ∧
    (zaehle (daten.map fun v => { v with einrichtung := some .bildgebend }) einrichtungWortlaut ja ≠ 1) ∧
    (zaehle (daten.map fun v => { v with ankuendigung := some .anzeigen }) ankuendigungAbs4 nein ≠ 2) ∧
    (zaehle (daten.map fun v => { v with ankuendigung := none }) ankuendigungAbs4 ja ≠ 42) ∧
    (zaehle (daten.map fun v => { v with geaendertDurch := some "BGBl. II Nr. 1/1900" }) fassungUnveraendert ja ≠ 40) ∧
    (zaehle (daten.map fun v => { v with geaendertDurch := none }) fassungUnveraendert offen ≠ 4) := by decide +kernel

/-- **Straße und Strecke (Mutanten):** Die Straße im Kurztitel eine andere (`strasse_im_titel`); jeder Abschnitt mit Beginn gleich Ende (`strecke_positiv`); jede Länge ‚1 m‘ oder die berechnete Länge bei allen
(`laenge_stimmt`: ändert sich von `offen` zu `nein` oder `ja`); der Bestand der Abschnitte um einen verkleinert (`bestand_zaehlt`). -/
theorem strecke_mutanten :
    (zaehle (daten.map fun v => { v with titelStrasse := v.titelStrasse.map fun s => { s with nr := 999 } }) strasseImTitel ja ≠ 17) ∧
    (zaehle (daten.map fun v => { v with strassen := none }) strasseImTitel ja ≠ 17) ∧
    (zaehle (mutiereAbschnitte (fun a => { a with ende := a.beginn }) daten) streckePositiv ja ≠ 37) ∧
    (zaehle (mutiereAbschnitte (fun a => { a with laenge := some 1 }) daten) laengeStimmt nein ≠ 0) ∧
    (zaehle (mutiereAbschnitte (fun a => { a with laenge := some a.laengeBerechnet }) daten) laengeStimmt ja ≠ 0) ∧
    (zaehle (mutiereAbschnitte (fun a => { a with laenge := some (a.laengeBerechnet + 1) }) daten) laengeStimmt nein ≠ 0) ∧
    (alleAbschnitte (daten.map fun v => { v with abschnitte := v.abschnitte.map (·.drop 1) })).length ≠ 59 := by decide +kernel

/-- **Zählrichtung (Mutanten):** Beginn und Ende bei allen Abschnitten vertauscht (alle bleiben einheitlich: die Zahl der `nein` ändert sich nicht, nur die Richtung); der Ausreißer BGBl. II Nr. 33/2018 behoben
(`zaehlrichtung_ein_ausreisser`: 0 statt 4); eine fremde Richtung bei allen Abschnitten (alle `offen`, kein Vergleich); eine zweite A-2-Verordnung, die Richtung Wien steigend zählt (neues `nein`); ein
Abschnitt, bei dem nur Beginn und Ende von Wien vertauscht sind. -/
theorem zaehlrichtung_mutanten :
    (zaehle (aendere "20010150" (fun v => { v with abschnitte := v.abschnitte.map (·.map fun a => if a.fahrtrichtung == some "Wien" then a.umgekehrt else a) }) daten)
      (zaehlrichtungStimmt (aendere "20010150" (fun v => { v with abschnitte := v.abschnitte.map (·.map fun a => if a.fahrtrichtung == some "Wien" then a.umgekehrt else a) }) daten))
      nein ≠ 4) ∧
    (zaehle (mutiereAbschnitte (fun a => { a with fahrbahn := some "Atlantis", fahrtrichtung := none }) daten)
      (zaehlrichtungStimmt (mutiereAbschnitte (fun a => { a with fahrbahn := some "Atlantis", fahrtrichtung := none }) daten)) nein ≠ 4) ∧
    (zaehle (aendere "20006307" (fun v => { v with abschnitte := v.abschnitte.map (·.map Abschnitt.umgekehrt) }) daten)
      (zaehlrichtungStimmt (aendere "20006307" (fun v => { v with abschnitte := v.abschnitte.map (·.map Abschnitt.umgekehrt) }) daten)) nein ≠ 4) := by decide +kernel

/-- **Doppel (Mutanten):** Die zweite A-8-Verordnung um 400 m verschoben (`doppel_zwei`: 0 statt 2); die erste von der zweiten aufgehoben (zeitlich getrennt: 0 statt 2); eine beliebige Verordnung unter anderer
Nummer doppelt aufgenommen (neue `nein`); alle Straßen unbekannt (kein `ja` mehr); jede Strecke der zweiten Verordnung auf dieselbe Richtung gedreht, kein Unterschied (Gegenprobe zur Richtung). -/
theorem doppel_mutanten :
    (zaehle (aendere "20008978" (fun v => { v with abschnitte := v.abschnitte.map (·.map fun a => { a with ende := 40000 }) }) daten)
      (doppelFrei (aendere "20008978" (fun v => { v with abschnitte := v.abschnitte.map (·.map fun a => { a with ende := 40000 }) }) daten)) nein ≠ 2) ∧
    (zaehle (aendere "20009723" (fun v => { v with ersetzt := [⟨(vo "20008978").bgbl, none⟩] }) daten)
      (doppelFrei (aendere "20009723" (fun v => { v with ersetzt := [⟨(vo "20008978").bgbl, none⟩] }) daten)) nein ≠ 2) ∧
    (zaehle (daten ++ [{ vo "20012173" with gesetzesnummer := "x", nor := "x" }])
      (doppelFrei (daten ++ [{ vo "20012173" with gesetzesnummer := "x", nor := "x" }])) nein ≠ 2) ∧
    (zaehle (daten.map fun v => { v with strassen := none }) (doppelFrei (daten.map fun v => { v with strassen := none })) ja ≠ 31) ∧
    (zaehle (daten.map fun v => { v with abschnitte := none }) (doppelFrei (daten.map fun v => { v with abschnitte := none })) ja ≠ 31) := by decide +kernel

/-- **Aufhebung (Mutanten):** Die aufgehobene Verordnung ist die Verordnung selbst, oder eine aus dem Jahr 2100 (`aufhebung_aelter`); ein Tag der Aufhebung einen Tag später oder früher (`ersatz_nahtlos`);
eine aufgehobene Verordnung, die im Bestand noch steht (`ersetzt_nicht_im_bestand`). -/
theorem aufhebung_mutanten :
    (zaehle (daten.map fun v => { v with ersetzt := v.ersetzt.map fun a => { a with bgbl := v.bgbl } }) aufhebungAelter nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ersetzt := v.ersetzt.map fun a => { a with bgbl := { a.bgbl with jahr := 2100 } } }) aufhebungAelter nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ersetzt := v.ersetzt.map fun a => { a with mitAblauf := a.mitAblauf.map Datum.folgetag } }) ersatzNahtlos nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ersetzt := v.ersetzt.map fun a => { a with mitAblauf := a.mitAblauf.map Datum.vortag } }) ersatzNahtlos nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ersetzt := v.ersetzt.map fun a => { a with mitAblauf := some ⟨1900, 1, 1⟩ } }) ersatzNahtlos ja ≠ 2) ∧
    (zaehle (daten.map fun v => { v with ersetzt := [⟨(vo "20005387").bgbl, none⟩] }) (ersetztNichtImBestand (daten.map fun v => { v with ersetzt := [⟨(vo "20005387").bgbl, none⟩] })) nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ersetzt := [] }) aufhebungAelter ja ≠ 23) := by decide +kernel

end AustrianLawLean.Gruppen.SectionControl
