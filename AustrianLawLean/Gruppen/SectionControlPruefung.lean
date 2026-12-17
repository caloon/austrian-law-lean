import AustrianLawLean.Gruppen.SectionControlDaten

/-!
# Gruppe ‚Section Control-Messstreckenverordnungen‘: Sätze über die ganze Liste

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Instanzen (`SectionControl.daten`, erzeugt von `tools/gruppen_formal.py` aus dem RIS, Fassung vom 16. 12. 2026)
und die Prüffunktionen (`AustrianLawLean/Gruppen/SectionControl.lean`) sind getrennt von diesen Sätzen. Die Rechtsgrundlagen (§ 98a StVO 1960 in drei Fassungen, § 11 Abs 1 BGBlG 2004) stehen im Kopf von
`AustrianLawLean/Gruppen/SectionControl.lean`, ebenso die **Art jedes Satzes**: Ein **Rechtssatz** hat `nein` für einen Verstoß gegen eine Norm (nur `inkraft_stimmt` und `inkraft_nach_kundmachung`), ein **Hinweis** hat `nein` für eine Auffälligkeit
ohne Verstoß (Eingang, Fundstelle, Ankündigung, Zählrichtung, Überlappung, nahtloser Ersatz, Straße im Titel), eine **Konsistenzprüfung** hat `nein` für einen Datenfehler im Bestand. Jeder Satz hat drei Ausgänge (`ja`, `nein`, `offen`); `offen` heißt ‚nicht gelesen‘ oder
‚nicht anwendbar‘, nie ‚erfüllt‘. Ein `nein` ist nur ein Kandidat (am Text und am BGBl-PDF zu prüfen), kein Fund. Die Reihenfolge der Liste ist das Inkrafttreten, bei gleichem Tag die Gesetzesnummer des RIS.

## Befunde

* **Bestand (`bestand_zaehlt`, Zählsatz ohne Rechtswert, als Ratsche):** 45 Verordnungen (BGBl. II Nr. 168/2007 bis 278/2026), je mit Gesetzesnummer und Dokumentnummern (Kopf, § 1 bis § 4); davon BGBl. II Nr. 278/2022 (‚2. Section Control-Messstreckenverordnung A 4 Fischamend-Bruck 2022‘) seit dem Review vom
  17. 12. 2026 (die Titelregel nahm die Zählung ‚2. ‘ nicht mit). 37 mit gelesenen Abschnitten (59 Abschnitte, davon 12 für ‚beide‘ Richtungen), 8 teilweise erfasst (`abschnitte := none`: Rampen, ‚bzw.‘, ‚einschließlich des im Gegenverkehr zu befahrenden Abschnitts‘, eine Anmerkung des RIS,
  ein Schreibfehler ‚k 2,745‘): BGBl. II Nr. 287/2014 (Linz-Hummelhof), 273/2021 (S 33), 278/2022 (A 4), 12/2023 (A 7 Urfahr–Dornach), 49/2023 (Nordbrücke), 173/2024 (Stockerau), 95/2025 (Prater Hochstraße), 278/2026 (A 7 Franzosenhausweg). Bei 3 davon
  (Nordbrücke, Stockerau, Franzosenhausweg) nennt § 1 mehrere Straßen. Keine Verordnung nennt eine Länge der Strecke oder eine zulässige Höchstgeschwindigkeit. Der Satz hält auch fest, welche vier Verordnungen das RIS in geänderter Fassung führt (die Daten stammen dort aus der geänderten Fassung) und
  dass nur BGBl. II Nr. 28/2018 die ‚bildverarbeitende‘ technische Einrichtung wie § 98a nennt (die übrigen sagen ‚bildgebend‘ oder ‚automatisches Geschwindigkeitsmesssystem‘: Abweichung im Wortlaut, kein Satz).
* **Kundmachung (`inkraft_stimmt`, `inkraft_nach_kundmachung`, Rechtssätze):** Bei allen 45 ist das Inkrafttreten nach dem RIS der Folgetag der Ausgabe des Stücks (BGBl authentisch, § 11 Abs 1 BGBlG 2004) oder der Tag, den der Wortlaut nennt
  (4 Verordnungen: BGBl. II Nr. 307/2015 und 224/2017 mit dem Folgetag, 238/2024 am 20. 9. und 239/2024 am 4. 10. 2024, jeweils nach der Ausgabe am 3. 9. 2024). Der Tag der Kundmachung ist der Ausgabetag aus dem BGBl-Kopf, nicht das Inkrafttreten des RIS. `inkraft_nach_kundmachung` folgt bei den
  41 ohne eigenen Tag schon aus `inkraft_stimmt` und ist nur bei den 4 mit eigenem Tag selbständig; er ist trotzdem eigens bewiesen, damit eine Mutation ihn bricht.
* **Außerkrafttreten im Wortlaut (`befristung_nach_inkraft`, Konsistenzprüfung):** Nur BGBl. II Nr. 273/2021 (S 33) nennt eines: ‚§ 1 Z 1 lit. a tritt mit Ablauf des 22. August 2021 außer Kraft‘ (§ 3), also **teilweise**; das RIS führt dafür nur ein Inkrafttreten (26. 6. 2021). Es liegt nach dem Inkrafttreten (`ja`),
  und ein nur teilweises Außerkrafttreten beendet die Verordnung nicht (`endeTag`).
* **Ermächtigung (`ermaechtigung_98a`, Hinweis):** 43 Verordnungen stützen sich im Eingang auf § 98a Abs 1 StVO 1960. BGBl. II Nr. 307/2015 (20009312, ‚Wechselabschnitt 2015‘) nennt § 100 Abs 5b: ein **Kandidat** (damals war Abs 5b das Organmandat, die Tatortregel stand in Abs 5d, und § 98a Abs 1 gab es längst).
  BGBl. II Nr. 168/2007 (20005387, Kaisermühlentunnel) ist `offen` (nicht anwendbar): Die Verordnung trat am 17. 7. 2007 in Kraft, § 98a gilt erst seit dem 26. 3. 2009 (`beginn98a`); damals stand die Tatortregel für Messstrecken in § 100 Abs 5b (`NOR40065127`),
  und die Verordnung konnte weder § 98a Abs 1 nennen noch dessen Abs 4 verfehlen. Das war im ersten Entwurf ein anachronistisches `nein`.
* **StVO-Fundstelle (`stvo_fundstelle`, Hinweis):** 14 Eingänge zitieren die StVO als ‚BGBl. Nr. 159/1960‘ (richtig), 6 als ‚BGBl. Nr. 159/1969‘: BGBl. II Nr. 273/2021, 12/2023, 41/2023, 239/2024, 95/2025, 97/2025 (am BGBl-PDF bestätigt, Fehler im BGBl, nicht im RIS). 25 nennen keine Fundstelle (`offen`).
* **Ankündigung (`ankuendigung_wie_abs4`, Hinweis):** Die Ankündigung heißt bei 43 ‚anzukündigen‘ (wie § 98a Abs 4), bei BGBl. II Nr. 307/2015 ‚anzuzeigen‘ (dieselbe Verordnung wie bei § 100 Abs 5b; die Verordnung wiederholt das Gesetz nur, `nein` ist keine Rechtswidrigkeit);
  BGBl. II Nr. 168/2007 ist `offen` (Abs 4 gab es damals nicht).
* **Straße (`strasse_im_titel`, Hinweis):** Bei 18 Verordnungen nennt der Kurztitel eine Straße, und sie steht auch in § 1; bei 27 nennt er keine (`offen`).
* **Länge (`strecke_positiv`, Konsistenz; `laenge_gegenproben`):** Alle 59 gelesenen Strecken haben positive Länge. Eine genannte Länge gibt es nirgends: Es gibt keinen Satz über die Daten (er wäre bei allen 45 `offen`, also leer); die Funktion `laengeStimmt` ist an Gegenproben und an Mutanten der Daten geprüft.
* **Zählrichtung (`zaehlrichtung_einheitlich`, Hinweis):** Jeder Straße und Richtung ordnet das Modell die Mehrheit der Zählungen der Straßenkilometer zu (A 2 Richtung Wien fallend, Richtung Italien steigend, …); `nein` trifft nur die Verordnung, die gegen die Mehrheit der anderen zählt, nicht die mit der Mehrheit.
  Sie ist `offen`, wo es nichts zu vergleichen gibt, bei Gleichstand und wo eine nicht gelesene Verordnung dieselbe Straße nennt (dann wird aus einem `ja` nicht später ein `nein`). Ergebnis: 14 `ja`, 1 `nein`, 30 `offen`. **Auffälligkeit:** BGBl. II Nr. 33/2018 (Tunnel Kollmann) nennt für die Fahrtrichtung Italien den Abschnitt ‚von km 272,52 bis km 271,67‘, also fallend,
  während alle anderen Verordnungen die Richtung Italien steigend zählen; ändert man nur diesen Abschnitt, ist kein `nein` mehr (`zaehlrichtung_ein_abweichler`). Dasselbe Muster steht im aufgehobenen Vorgänger BGBl. II Nr. 262/2017 (am BGBl-PDF gelesen; vermutlich ein Schreibfehler im BGBl, der übernommen wurde).
* **Überlappung (`ueberlappung_zwei`, Hinweis):** Zwei Verordnungen legen auf derselben Straße und in derselben Richtung überlappende Messstrecken fest: A 8, BGBl. II Nr. 282/2014 (Weibern–Haag, km 37,60 bis 41,80, beide Richtungen) und BGBl. II Nr. 374/2016 (Haag–Ried): in Richtung Suben km 41,46 bis 41,80 = **340 m**,
  in Richtung Voralpenkreuz km 41,58 bis 41,80 = **220 m**. Beide gelten laut RIS (keine Aufhebung der einen durch die andere); § 98a StVO verbietet das nicht: eine **Auffälligkeit**, kein Verstoß. 28 sind überlappungsfrei, 2 überlappen, 15 `offen` (8 nicht gelesen, 7 mit einer ungelesenen Verordnung auf derselben Straße).
* **Aufhebungen (`aufhebung_aelter`, `ersatz_nahtlos`, `ersetzt_nicht_im_bestand`):** 24 Verordnungen heben 26 ältere Verordnungen auf (keine ist im Bestand der 45 mehr; sie sind im RIS nicht geltend). Bei 2 nennt die Aufhebung einen Tag (‚mit Ablauf des 15. 10. 2015‘ und ‚des 23. 8. 2017‘), und die neue tritt am Folgetag in Kraft.
  Der Satz über den nahtlosen Ersatz verlangt Anschluss bei **jeder** Aufhebung mit Tag (Gegenprobe mit zwei Aufhebungen, eine nicht nahtlos).
* **Ortsangaben:** 64 Namen aus Titel und Text (Orte, Knoten, Anschlussstellen, Bauwerke); BGBl. II Nr. 212/2016 (A 4 Generalerneuerung) nennt keinen. Sie sind Quelle der Gruppenkarte; kein Satz.

## Nicht modelliert

* Ob eine Messstrecke ‚dringend erforderlich‘ war (§ 98a Abs 1), die Verständigung der Landespolizeidirektion (Satz 4) und die tatsächliche Ankündigung (Abs 4): steht in keiner Verordnung.
* Die zulässige Höchstgeschwindigkeit (§ 43 StVO) und die Länge der Messstrecke als eigene Angabe: nicht im Wortlaut; deshalb auch kein Satz zu einer Mindest- oder Höchstlänge (§ 98a nennt keine).
* Eine Beschränkung auf Autobahnen oder Schnellstraßen: § 98a hat keine, deshalb gibt es keinen Satz ‚erlaubte Straße‘.
* Die Stammfassung der 4 geänderten Verordnungen; die Abschnitte der 8 nicht gelesenen Verordnungen; eine Befristung, die nicht im Text der Verordnung selbst steht (z. B. ‚2017-2018‘ im Kurztitel).
* Ob die Straßenkilometer im Gelände dort liegen, wo der Name steht (Karte nur als Namensliste).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 45 Section Control-Messstreckenverordnungen, Kundmachung, Ermächtigung, Zählrichtung und Überlappung als Sätze über die ganze Liste | `bestand_zaehlt`, `inkraft_stimmt`, `ermaechtigung_98a`, `zaehlrichtung_einheitlich`, `ueberlappung_zwei`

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
    ausgabe := some ⟨2020, 1, 10⟩, inkraft := ⟨2020, 1, 11⟩, inkraftText := none, ausserKraftText := none,
    grundlage := some ⟨"98a", "1", some ⟨BglTeil.alt, 159, 1960⟩, some ⟨BglTeil.i, 52, 2019⟩⟩,
    einrichtung := some .bildverarbeitend, ankuendigung := some .ankuendigen, titelStrasse := some ⟨.autobahn, 9⟩,
    strassen := some [⟨.autobahn, 9⟩], abschnitte := some [⟨some "Wien", false, none, 1000, 3000, none⟩], ersetzt := [], orte := [], geaendertDurch := none }

/-- Ein zweiter Abschnitt für die Doppelproben. -/
def abschnittAb (von bis : Nat) : Abschnitt := ⟨some "Wien", false, none, von, bis, none⟩

/-- Eine zweite Verordnung (andere Nummern) mit einem Abschnitt `a` auf derselben Straße. -/
def zweite (a : Abschnitt) : Verordnung :=
  { muster with gesetzesnummer := "2", nor := "M0", bgbl := ⟨BglTeil.ii, 11, 2020⟩, abschnitte := some [a] }

/-- Eine dritte Verordnung (andere Nummern) mit einem Abschnitt `a` auf derselben Straße. -/
def dritte (a : Abschnitt) : Verordnung :=
  { muster with gesetzesnummer := "3", nor := "L0", bgbl := ⟨BglTeil.ii, 12, 2020⟩, abschnitte := some [a] }

/-- Die Verordnung der Daten mit dieser Gesetzesnummer (`muster`, wo es keine gibt). -/
def vo (n : String) : Verordnung := (daten.find? (·.gesetzesnummer == n)).getD muster

/-- **Bestand (Zählsatz, ohne eigenen Rechtswert; als Ratsche):** 45 Verordnungen; Gesetzesnummer, Dokumentnummer des Kopfs und Fundstelle kommen nicht doppelt vor, auch keine Dokumentnummer der Bestimmungen; 37 mit gelesenen Abschnitten (59 Abschnitte),
8 ohne; 42 mit genau einer Straße; alle Verordnungen sind im BGBl. II kundgemacht; keine nennt eine Länge; nur BGBl. II Nr. 28/2018 sagt ‚bildverarbeitende technische Einrichtung‘ wie § 98a Abs 1; 4 sind laut RIS in geänderter Fassung (die Daten stammen dort aus der
geänderten Fassung); BGBl. II Nr. 278/2022 (die ‚2.‘ Verordnung A 4 Fischamend–Bruck) ist im Bestand. -/
theorem bestand_zaehlt :
    daten.length = 45 ∧ ohneDoppelte (daten.map (·.gesetzesnummer)) = true ∧ ohneDoppelte (daten.map (·.nor)) = true ∧
    ohneDoppelte (daten.flatMap (·.bestimmungen)) = true ∧
    ohneDoppelte (daten.map fun v => s!"{v.bgbl.nr}/{v.bgbl.jahr}") = true ∧ daten.all (·.bgbl.teil == BglTeil.ii) = true ∧
    (daten.filter (·.abschnitte.isSome)).length = 37 ∧ (alleAbschnitte daten).length = 59 ∧ ((alleAbschnitte daten).filter (·.beide)).length = 12 ∧
    (daten.filter fun v => v.einzigeStrasse.isSome).length = 42 ∧
    nummern daten (fun v => if v.abschnitte.isSome then ja else offen) offen =
      ["20008982", "20011573", "20011962", "20012156", "20012180", "20012624", "20012890", "20013299"] ∧
    ((alleAbschnitte daten).filter fun a => a.laenge.isSome).length = 0 ∧
    nummern daten (fun v => if v.einrichtung == some .bildverarbeitend then ja else offen) ja = ["20010150"] ∧
    (daten.filter (·.geaendertDurch.isSome)).map (fun v => (v.gesetzesnummer, v.geaendertDurch)) =
      [("20005387", some "BGBl. II Nr. 32/2018"), ("20009199", some "BGBl. II Nr. 189/2015"), ("20012156", some "BGBl. II Nr. 39/2023"),
       ("20013010", some "BGBl. II Nr. 87/2026")] ∧
    (vo "20011962").bgbl == ⟨BglTeil.ii, 278, 2022⟩ := by decide +kernel

/-- **Rechtssatz (Kundmachung und Inkrafttreten, § 11 Abs 1 BGBlG):** Bei allen 45 Verordnungen tritt die Verordnung am Folgetag der Ausgabe in Kraft oder an dem Tag, den ihr Wortlaut nennt. Keine verletzt es. -/
theorem inkraft_stimmt :
    zaehle daten inkraftStimmt ja = 45 ∧ zaehle daten inkraftStimmt nein = 0 ∧ zaehle daten inkraftStimmt offen = 0 := by decide +kernel

/-- Vier Verordnungen nennen einen eigenen Tag des Inkrafttretens im Wortlaut. -/
theorem inkraft_text_vier :
    nummern daten (fun v => if v.inkraftText.isSome then ja else nein) ja = ["20009312", "20009966", "20012676", "20012677"] := by decide +kernel

/-- **Rechtssatz (Inkrafttreten nach der Kundmachung):** Bei allen 45 Verordnungen liegt das Inkrafttreten nach dem Tag der Ausgabe. Bei den 41 ohne eigenen Tag folgt das schon aus `inkraft_stimmt`; selbständig ist es nur bei den 4 mit eigenem Tag. -/
theorem inkraft_nach_kundmachung :
    zaehle daten inkraftNachKundmachung ja = 45 ∧ zaehle daten inkraftNachKundmachung nein = 0 ∧ zaehle daten inkraftNachKundmachung offen = 0 := by decide +kernel

/-- **Konsistenz (Außerkrafttreten im Wortlaut):** Nur BGBl. II Nr. 273/2021 (S 33) nennt eines: § 1 Z 1 lit. a tritt mit Ablauf des 22. 8. 2021 außer Kraft (teilweise); es liegt nach dem Inkrafttreten (26. 6. 2021). Weil nur ein Teil gemeint ist, endet die Verordnung
dadurch nicht (`endeTag` ist `none`). -/
theorem befristung_nach_inkraft :
    zaehle daten befristungNachInkraft ja = 1 ∧ zaehle daten befristungNachInkraft nein = 0 ∧ zaehle daten befristungNachInkraft offen = 44 ∧
    nummern daten befristungNachInkraft ja = ["20011573"] ∧
    (vo "20011573").ausserKraftText = some ⟨⟨2021, 8, 22⟩, true⟩ ∧ (vo "20011573").inkraft = ⟨2021, 6, 26⟩ ∧ endeTag daten (vo "20011573") = none := by decide +kernel

/-- **Hinweis (Ermächtigung):** 43 Eingänge nennen § 98a Abs 1 StVO 1960; BGBl. II Nr. 307/2015 nennt § 100 Abs 5b (Auffälligkeit: Abs 5b war damals das Organmandat); BGBl. II Nr. 168/2007 trat vor dem 26. 3. 2009 in Kraft und ist `offen` (§ 98a gab es noch nicht). -/
theorem ermaechtigung_98a :
    zaehle daten ermaechtigung98a ja = 43 ∧ zaehle daten ermaechtigung98a nein = 1 ∧ zaehle daten ermaechtigung98a offen = 1 ∧
    nummern daten ermaechtigung98a nein = ["20009312"] ∧ nummern daten ermaechtigung98a offen = ["20005387"] := by decide +kernel

/-- Vor dem Beginn von § 98a (26. 3. 2009) ist nur BGBl. II Nr. 168/2007 in Kraft getreten (Kaisermühlentunnel, § 100 Abs 5b alt); alle anderen 44 Verordnungen sind später in Kraft getreten. -/
theorem vor_beginn_98a :
    (daten.filter fun v => Datum.lt v.inkraft beginn98a).map (·.gesetzesnummer) = ["20005387"] ∧
    (daten.filter fun v => !Datum.lt v.inkraft beginn98a).length = 44 := by decide +kernel

/-- **Hinweis (Fundstelle der StVO):** 14 Eingänge zitieren BGBl. Nr. 159/1960, 6 zitieren 159/1969 (am BGBl-PDF bestätigte Schreibfehler), 25 nennen keine Fundstelle. -/
theorem stvo_fundstelle :
    zaehle daten stvoFundstelle ja = 14 ∧ zaehle daten stvoFundstelle nein = 6 ∧ zaehle daten stvoFundstelle offen = 25 ∧
    nummern daten stvoFundstelle nein = ["20011573", "20012156", "20012174", "20012677", "20012890", "20012892"] := by decide +kernel

/-- **Hinweis (Ankündigung):** 43 sagen wie § 98a Abs 4 ‚anzukündigen‘, BGBl. II Nr. 307/2015 ‚anzuzeigen‘ (auffällig, keine Rechtswidrigkeit); BGBl. II Nr. 168/2007 ist `offen` (Abs 4 gab es noch nicht; der Wortlaut ‚anzuzeigen‘ stammt aus der damaligen Wechselabschnitt-Verordnung). -/
theorem ankuendigung_wie_abs4 :
    zaehle daten ankuendigungWieAbs4 ja = 43 ∧ zaehle daten ankuendigungWieAbs4 nein = 1 ∧ zaehle daten ankuendigungWieAbs4 offen = 1 ∧
    nummern daten ankuendigungWieAbs4 nein = ["20009312"] ∧ nummern daten ankuendigungWieAbs4 offen = ["20005387"] := by decide +kernel

/-- **Hinweis (Straße im Titel):** Bei 18 Verordnungen steht die Straße des Kurztitels in § 1; bei 27 nennt der Kurztitel keine Straße. -/
theorem strasse_im_titel :
    zaehle daten strasseImTitel ja = 18 ∧ zaehle daten strasseImTitel nein = 0 ∧ zaehle daten strasseImTitel offen = 27 := by decide +kernel

/-- **Konsistenz (Länge):** Alle 37 Verordnungen mit gelesenen Abschnitten haben nur Strecken mit positiver Länge; 8 sind nicht gelesen (`offen`). (Die genannte Länge hat keinen Satz über die Daten: keine Verordnung nennt eine, siehe `bestand_zaehlt` und `laenge_gegenproben`.) -/
theorem strecke_positiv :
    zaehle daten streckePositiv ja = 37 ∧ zaehle daten streckePositiv nein = 0 ∧ zaehle daten streckePositiv offen = 8 := by decide +kernel

/-- **Hinweis (Zählrichtung):** Nur eine Verordnung zählt gegen die Mehrheit der anderen: BGBl. II Nr. 33/2018 (Tunnel Kollmann, A 2); 14 stehen mit der Mehrheit, 30 sind `offen` (nichts zu vergleichen, Gleichstand oder eine nicht gelesene Verordnung auf derselben Straße). -/
theorem zaehlrichtung_einheitlich :
    zaehle daten (zaehlrichtungEinheitlich daten) ja = 14 ∧ zaehle daten (zaehlrichtungEinheitlich daten) nein = 1 ∧ zaehle daten (zaehlrichtungEinheitlich daten) offen = 30 ∧
    nummern daten (zaehlrichtungEinheitlich daten) nein = ["20010152"] ∧
    nummern daten (zaehlrichtungEinheitlich daten) ja =
      ["20006307", "20006604", "20009312", "20009966", "20010023", "20010150", "20010308", "20010309", "20012173", "20012174", "20012302", "20012676", "20012677", "20013104"] := by decide +kernel

/-- Der Abweichler ist BGBl. II Nr. 33/2018 (Tunnel Kollmann, Fahrtrichtung Italien ‚von km 272,52 bis km 271,67‘): Mit vertauschtem Beginn und Ende dieses Abschnitts allein ist keine Verordnung mehr `nein`; die drei anderen A-2-Verordnungen der Richtung Italien
(28/2018, 243/2018, 244/2018) sind nicht betroffen (`ja` vorher wie nachher). -/
theorem zaehlrichtung_ein_abweichler :
    let d := aendere "20010152" (fun v => { v with abschnitte := v.abschnitte.map (·.map fun a => if a.fahrtrichtung == some "Italien" then a.umgekehrt else a) }) daten
    zaehle d (zaehlrichtungEinheitlich d) nein = 0 ∧ zaehle d (zaehlrichtungEinheitlich d) ja = 15 ∧
    zaehlrichtungEinheitlich daten (vo "20010150") = ja ∧ zaehlrichtungEinheitlich d (vo "20010150") = ja := by decide +kernel

/-- **Hinweis (Überlappung):** 28 Verordnungen überlappen mit keiner anderen, 2 überlappen (A 8, BGBl. II Nr. 282/2014 und 374/2016, beide laut RIS geltend; **kein Verstoß**, § 98a StVO sagt nichts dazu), 15 sind `offen` (8 nicht gelesen, 7 mit
ungelesener Verordnung auf derselben Straße). -/
theorem ueberlappung_zwei :
    zaehle daten (ueberlappungsfrei daten) ja = 28 ∧ zaehle daten (ueberlappungsfrei daten) nein = 2 ∧ zaehle daten (ueberlappungsfrei daten) offen = 15 ∧
    nummern daten (ueberlappungsfrei daten) nein = ["20008978", "20009723"] := by decide +kernel

/-- Die Überlappung der beiden A-8-Verordnungen: in Richtung Suben km 41,46 bis 41,80 (340 m), in Richtung Voralpenkreuz km 41,58 bis 41,80 (220 m); die ältere gilt für beide Richtungen (km 37,60 bis 41,80). -/
theorem ueberlappung_340_und_220 :
    ((daten.filter fun v => v.gesetzesnummer == "20008978").flatMap (·.abschnitte.getD [])).map (fun a => (a.beide, a.untere, a.obere)) = [(true, 37600, 41800)] ∧
    ((daten.filter fun v => v.gesetzesnummer == "20009723").flatMap (·.abschnitte.getD [])).map (fun a => (a.richtungsname, a.zaehlung, a.untere, a.obere)) =
      [(some "Suben", .steigend, 41460, 52820), (some "Voralpenkreuz", .fallend, 41580, 52820)] ∧
    min 41800 52820 - max 37600 41460 = 340 ∧ min 41800 52820 - max 37600 41580 = 220 := by decide +kernel

/-- Die beiden überlappenden Verordnungen sind beide in Kraft: Keine Verordnung der Liste hebt eine andere der Liste auf (`ersetzt_nicht_im_bestand`), und die Geltungszeiträume überschneiden sich. -/
theorem ueberlappung_beide_geltend :
    (daten.filter fun v => v.gesetzesnummer == "20008978" || v.gesetzesnummer == "20009723").all (fun v => (endeTag daten v).isNone) = true ∧
    zeitlichUeberlappt daten (vo "20008978") (vo "20009723") = true := by decide +kernel

/-- **Konsistenz (Aufhebung):** 24 Verordnungen heben ältere Verordnungen auf (26 Aufhebungen), jede aufgehobene ist älter; die übrigen 21 heben keine auf (`offen`). -/
theorem aufhebung_aelter :
    zaehle daten aufhebungAelter ja = 24 ∧ zaehle daten aufhebungAelter nein = 0 ∧ zaehle daten aufhebungAelter offen = 21 ∧
    (daten.map fun v => v.ersetzt.length).foldl (· + ·) 0 = 26 := by decide +kernel

/-- **Hinweis (nahtloser Ersatz):** Wo die Aufhebung einen Tag nennt (2 Verordnungen: BGBl. II Nr. 307/2015 und 224/2017), tritt die neue Verordnung am Folgetag in Kraft. Nahtlos ist kein Gebot; ohne Anschluss wäre es nur auffällig. -/
theorem ersatz_nahtlos :
    zaehle daten ersatzNahtlos ja = 2 ∧ zaehle daten ersatzNahtlos nein = 0 ∧ zaehle daten ersatzNahtlos offen = 43 ∧
    nummern daten ersatzNahtlos ja = ["20009312", "20009966"] := by decide +kernel

/-- **Konsistenz (aufgehoben, nicht mehr im Bestand):** Keine aufgehobene Verordnung steht noch im Bestand der 45. -/
theorem ersetzt_nicht_im_bestand :
    zaehle daten (ersetztNichtImBestand daten) ja = 24 ∧ zaehle daten (ersetztNichtImBestand daten) nein = 0 ∧
    zaehle daten (ersetztNichtImBestand daten) offen = 21 := by decide +kernel

/-! ## Gegenproben an einer Mustervorlage -/

/-- Die Prüfungen von Kundmachung, Außerkrafttreten, Ermächtigung, Fundstelle, Ankündigung und Straße im Titel an der Mustervorlage: das Ergebnis der Vorlage, dann die Abweichungen. Die Grenze von § 98a ist der 26. 3. 2009
(`beginn98a`): davor `offen` (nicht anwendbar), am Tag selbst und danach gilt die Prüfung. -/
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
    befristungNachInkraft muster = offen ∧
    befristungNachInkraft { muster with ausserKraftText := some ⟨⟨2020, 1, 11⟩, false⟩ } = ja ∧
    befristungNachInkraft { muster with ausserKraftText := some ⟨⟨2020, 1, 10⟩, false⟩ } = nein ∧
    befristungNachInkraft { muster with ausserKraftText := some ⟨⟨2020, 1, 10⟩, true⟩ } = nein ∧
    befristungNachInkraft { muster with ausserKraftText := some ⟨⟨2021, 1, 1⟩, true⟩ } = ja ∧
    ermaechtigung98a muster = ja ∧ ermaechtigung98a { muster with grundlage := some ⟨"100", "5b", none, none⟩ } = nein ∧
    ermaechtigung98a { muster with grundlage := some ⟨"98a", "2", none, none⟩ } = nein ∧ ermaechtigung98a { muster with grundlage := none } = offen ∧
    ermaechtigung98a { muster with inkraft := ⟨2009, 3, 25⟩ } = offen ∧ ermaechtigung98a { muster with inkraft := ⟨2009, 3, 26⟩ } = ja ∧
    ermaechtigung98a { muster with inkraft := ⟨2009, 3, 25⟩, grundlage := some ⟨"100", "5b", none, none⟩ } = offen ∧
    ermaechtigung98a { muster with inkraft := ⟨2009, 3, 26⟩, grundlage := some ⟨"100", "5b", none, none⟩ } = nein ∧
    ermaechtigung98a { muster with inkraft := ⟨2007, 7, 17⟩, grundlage := none } = offen ∧
    stvoFundstelle muster = ja ∧ stvoFundstelle { muster with grundlage := some ⟨"98a", "1", some ⟨BglTeil.alt, 159, 1969⟩, none⟩ } = nein ∧
    stvoFundstelle { muster with grundlage := some ⟨"98a", "1", some ⟨BglTeil.ii, 159, 1960⟩, none⟩ } = nein ∧
    stvoFundstelle { muster with grundlage := some ⟨"98a", "1", none, none⟩ } = offen ∧ stvoFundstelle { muster with grundlage := none } = offen ∧
    ankuendigungWieAbs4 muster = ja ∧ ankuendigungWieAbs4 { muster with ankuendigung := some .anzeigen } = nein ∧ ankuendigungWieAbs4 { muster with ankuendigung := none } = offen ∧
    ankuendigungWieAbs4 { muster with inkraft := ⟨2009, 3, 25⟩, ankuendigung := some .anzeigen } = offen ∧
    ankuendigungWieAbs4 { muster with inkraft := ⟨2009, 3, 25⟩ } = offen ∧
    ankuendigungWieAbs4 { muster with inkraft := ⟨2009, 3, 26⟩, ankuendigung := some .anzeigen } = nein ∧
    ankuendigungWieAbs4 { muster with inkraft := ⟨2009, 3, 26⟩ } = ja ∧
    strasseImTitel muster = ja ∧ strasseImTitel { muster with titelStrasse := some ⟨.autobahn, 10⟩ } = nein ∧
    strasseImTitel { muster with titelStrasse := some ⟨.schnellstrasse, 9⟩ } = nein ∧ strasseImTitel { muster with titelStrasse := none } = offen ∧
    strasseImTitel { muster with strassen := none } = offen ∧
    strasseImTitel { muster with strassen := some [⟨.autobahn, 10⟩, ⟨.autobahn, 9⟩] } = ja := by decide +kernel

/-- Streckenlänge und genannte Länge: Positive Länge ja, Beginn gleich Ende nein, kein Abschnitt nein, nicht gelesen offen; die genannte Länge stimmt (steigend wie fallend) ja, weicht um einen Meter ab
nein, fehlt offen; bei zwei Abschnitten entscheidet der abweichende. Da keine Verordnung der Gruppe eine Länge nennt, tragen diese Gegenproben die Funktion allein. -/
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
anderen Teil `offen`; keine Aufhebung `offen`. Der Ersatz ist nahtlos, wenn das Inkrafttreten der Folgetag des genannten Tages ist (auch über Monats- und Jahresgrenzen), sonst `nein`; bei **zwei** Aufhebungen mit Tag muss er bei beiden nahtlos sein
(in jeder Reihenfolge), eine Aufhebung ohne Tag zählt nicht. -/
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
    ersatzNahtlos { muster with ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 1, 10⟩⟩, ⟨⟨BglTeil.ii, 8, 2020⟩, some ⟨2020, 1, 5⟩⟩] } = nein ∧
    ersatzNahtlos { muster with ersetzt := [⟨⟨BglTeil.ii, 8, 2020⟩, some ⟨2020, 1, 5⟩⟩, ⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 1, 10⟩⟩] } = nein ∧
    ersatzNahtlos { muster with ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 1, 10⟩⟩, ⟨⟨BglTeil.ii, 8, 2020⟩, some ⟨2020, 1, 10⟩⟩] } = ja ∧
    ersatzNahtlos { muster with ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 1, 10⟩⟩, ⟨⟨BglTeil.ii, 8, 2020⟩, none⟩] } = ja ∧
    ersatzNahtlos { muster with inkraft := ⟨2020, 2, 1⟩, ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 1, 31⟩⟩] } = ja ∧
    ersatzNahtlos { muster with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 12, 31⟩⟩] } = ja ∧
    ersatzNahtlos { muster with inkraft := ⟨2020, 3, 1⟩, ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 2, 29⟩⟩] } = ja ∧
    ersatzNahtlos { muster with inkraft := ⟨2020, 3, 1⟩, ersetzt := [⟨⟨BglTeil.ii, 9, 2020⟩, some ⟨2020, 2, 28⟩⟩] } = nein ∧
    ersetztNichtImBestand [muster] muster = offen ∧
    ersetztNichtImBestand [muster, zweite (abschnittAb 0 1)] { zweite (abschnittAb 0 1) with ersetzt := [⟨muster.bgbl, none⟩] } = nein ∧
    ersetztNichtImBestand [zweite (abschnittAb 0 1)] { zweite (abschnittAb 0 1) with ersetzt := [⟨muster.bgbl, none⟩] } = ja := by decide +kernel

/-- Zählrichtung (Hinweis): Mit der Mehrheit der anderen `ja`; gegen die Mehrheit `nein`, **nur für den Abweichler**; bei Gleichstand (zwei gegen zwei, oder zwei Verordnungen, die einander widersprechen) alle `offen`; nichts zu vergleichen (andere Richtung, andere Straße,
‚beide‘, kein Abschnitt, nur eine Verordnung) `offen`. Die Fahrtrichtung geht vor der Richtungsfahrbahn; ein Abschnitt ohne Zählung (Beginn = Ende) einer anderen Verordnung zählt nicht mit. Eine nicht gelesene Verordnung auf derselben oder einer unbekannten Straße (auch eine mit mehreren Straßen, darunter dieser) macht alle `offen` (nie `nein`, wo vorher `ja`
stand); auf einer anderen Straße ändert sie nichts. -/
theorem zaehlrichtung_gegenproben :
    let b := zweite (abschnittAb 5000 7000)
    let c := dritte (abschnittAb 7000 5000)
    zaehlrichtungEinheitlich [muster, b] muster = ja ∧ zaehlrichtungEinheitlich [muster, b] b = ja ∧
    zaehlrichtungEinheitlich [muster, c] muster = offen ∧ zaehlrichtungEinheitlich [muster, c] c = offen ∧
    zaehlrichtungEinheitlich [muster, b, c] muster = ja ∧ zaehlrichtungEinheitlich [muster, b, c] b = ja ∧ zaehlrichtungEinheitlich [muster, b, c] c = nein ∧
    zaehlrichtungEinheitlich [muster] muster = offen ∧
    zaehlrichtungEinheitlich [muster, b, c, { c with gesetzesnummer := "4" }] c = offen ∧ zaehlrichtungEinheitlich [muster, b, c, { c with gesetzesnummer := "4" }] muster = offen ∧
    zaehlrichtungEinheitlich [muster, b, c, { b with gesetzesnummer := "5" }] muster = ja ∧ zaehlrichtungEinheitlich [muster, b, c, { b with gesetzesnummer := "5" }] c = nein ∧
    zaehlrichtungEinheitlich [muster, b, { c with strassen := some [⟨.autobahn, 9⟩], abschnitte := none }] muster = offen ∧
    zaehlrichtungEinheitlich [muster, b, { c with strassen := some [⟨.autobahn, 9⟩], abschnitte := none }] b = offen ∧
    zaehlrichtungEinheitlich [muster, b, { c with strassen := some [⟨.autobahn, 9⟩, ⟨.autobahn, 10⟩] }] muster = offen ∧
    zaehlrichtungEinheitlich [muster, b, { c with strassen := none, abschnitte := none }] muster = offen ∧
    zaehlrichtungEinheitlich [muster, b, { c with strassen := some [⟨.autobahn, 10⟩], abschnitte := none }] muster = ja ∧
    zaehlrichtungEinheitlich [muster, b, c, { c with gesetzesnummer := "4", strassen := some [⟨.autobahn, 9⟩], abschnitte := none }] c = offen ∧
    zaehlrichtungEinheitlich [muster, zweite { abschnittAb 7000 5000 with fahrbahn := some "Salzburg" }] muster = offen ∧
    zaehlrichtungEinheitlich [muster, zweite { abschnittAb 7000 5000 with beide := true }] muster = offen ∧
    zaehlrichtungEinheitlich [muster, { c with strassen := some [⟨.autobahn, 10⟩] }] muster = offen ∧
    zaehlrichtungEinheitlich [muster, b, { c with strassen := some [⟨.autobahn, 10⟩] }] muster = ja ∧
    zaehlrichtungEinheitlich [muster, b, { c with strassen := some [⟨.autobahn, 10⟩, ⟨.autobahn, 9⟩] }] muster = offen ∧
    zaehlrichtungEinheitlich [muster, c, { zweite (abschnittAb 7000 7000) with gesetzesnummer := "4" }] muster = offen ∧
    zaehlrichtungEinheitlich [muster] { muster with abschnitte := some [{ abschnittAb 1000 3000 with fahrbahn := none }] } = offen ∧
    zaehlrichtungEinheitlich [muster] { muster with abschnitte := some [abschnittAb 1000 1000] } = offen ∧
    zaehlrichtungEinheitlich [muster] { muster with abschnitte := none } = offen ∧
    zaehlrichtungEinheitlich [muster, b, dritte { abschnittAb 7000 5000 with fahrtrichtung := some "Salzburg" }] muster = ja ∧
    zaehlrichtungEinheitlich [muster, b, dritte { abschnittAb 7000 5000 with fahrtrichtung := some "Wien" }] muster = ja ∧
    zaehlrichtungEinheitlich [muster, b, dritte { abschnittAb 7000 5000 with fahrtrichtung := some "Wien" }] (dritte { abschnittAb 7000 5000 with fahrtrichtung := some "Wien" }) = nein ∧
    zaehlrichtungEinheitlich [muster, b, dritte { abschnittAb 7000 5000 with fahrbahn := some "Salzburg", fahrtrichtung := some "Wien" }]
      (dritte { abschnittAb 7000 5000 with fahrbahn := some "Salzburg", fahrtrichtung := some "Wien" }) = nein := by decide +kernel

/-- Überlappung (Hinweis): Überlappung auf derselben Straße und Richtung zu gleicher Zeit ist `nein` (für beide); nur ein gemeinsamer Punkt, die Gegenrichtung, eine andere Straße, ein zeitlicher Abstand durch die Aufhebung der
einen durch die andere oder durch das eigene Außerkrafttreten im Wortlaut (nicht, wenn es nur einen Teil betrifft) oder Abschnitte nach dem Ende sind `ja`; ‚beide‘ überlappt in beiden Richtungen; eine ungelesene Verordnung auf derselben oder einer unbekannten Straße ist `offen`. -/
theorem ueberlappung_gegenproben :
    ueberlappungsfrei [muster] muster = ja ∧
    ueberlappungsfrei [muster, zweite (abschnittAb 2000 4000)] muster = nein ∧ ueberlappungsfrei [muster, zweite (abschnittAb 2000 4000)] (zweite (abschnittAb 2000 4000)) = nein ∧
    ueberlappungsfrei [muster, zweite (abschnittAb 0 1500)] muster = nein ∧ ueberlappungsfrei [muster, zweite (abschnittAb 1200 1800)] muster = nein ∧
    ueberlappungsfrei [muster, zweite (abschnittAb 3000 4000)] muster = ja ∧ ueberlappungsfrei [muster, zweite (abschnittAb 0 1000)] muster = ja ∧
    ueberlappungsfrei [muster, zweite (abschnittAb 4000 2000)] muster = ja ∧ ueberlappungsfrei [muster, zweite (abschnittAb 3000 1000)] muster = ja ∧
    ueberlappungsfrei [muster, zweite { abschnittAb 4000 2000 with beide := true }] muster = nein ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with strassen := some [⟨.autobahn, 10⟩] }] muster = ja ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with strassen := some [⟨.schnellstrasse, 9⟩] }] muster = ja ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with abschnitte := none }] muster = offen ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with strassen := some [⟨.autobahn, 9⟩, ⟨.autobahn, 10⟩] }] muster = offen ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with strassen := some [⟨.autobahn, 10⟩, ⟨.autobahn, 11⟩], abschnitte := none }] muster = ja ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with strassen := none }] muster = offen ∧
    ueberlappungsfrei [{ muster with abschnitte := none }, zweite (abschnittAb 2000 4000)] { muster with abschnitte := none } = offen ∧
    ueberlappungsfrei [{ muster with strassen := none }, zweite (abschnittAb 2000 4000)] { muster with strassen := none } = offen ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, none⟩] }] muster = ja ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, some ⟨2020, 12, 31⟩⟩] }] muster = ja ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, some ⟨2021, 1, 1⟩⟩] }] muster = nein ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, some ⟨2021, 1, 1⟩⟩] }]
      { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, some ⟨2021, 1, 1⟩⟩] } = nein ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2019, 1, 1⟩ }] muster = nein ∧
    ueberlappungsfrei [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2019, 1, 1⟩, ersetzt := [⟨muster.bgbl, none⟩] }] muster = ja ∧
    ueberlappungsfrei [{ muster with ausserKraftText := some ⟨⟨2020, 12, 31⟩, false⟩ }, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩ }]
      { muster with ausserKraftText := some ⟨⟨2020, 12, 31⟩, false⟩ } = ja ∧
    ueberlappungsfrei [{ muster with ausserKraftText := some ⟨⟨2021, 1, 1⟩, false⟩ }, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩ }]
      { muster with ausserKraftText := some ⟨⟨2021, 1, 1⟩, false⟩ } = nein ∧
    ueberlappungsfrei [{ muster with ausserKraftText := some ⟨⟨2020, 12, 31⟩, true⟩ }, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩ }]
      { muster with ausserKraftText := some ⟨⟨2020, 12, 31⟩, true⟩ } = nein ∧
    endeTag [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, none⟩] }] muster = some ⟨2021, 1, 1⟩ ∧
    endeTag [muster, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, some ⟨2021, 1, 5⟩⟩] }] muster = some ⟨2021, 1, 6⟩ ∧
    endeTag [muster] muster = none ∧
    endeTag [muster] { muster with ausserKraftText := some ⟨⟨2021, 1, 5⟩, false⟩ } = some ⟨2021, 1, 6⟩ ∧
    endeTag [muster] { muster with ausserKraftText := some ⟨⟨2021, 1, 5⟩, true⟩ } = none ∧
    endeTag [{ muster with ausserKraftText := some ⟨⟨2021, 1, 5⟩, false⟩ }, { zweite (abschnittAb 2000 4000) with inkraft := ⟨2021, 1, 1⟩, ersetzt := [⟨muster.bgbl, none⟩] }]
      { muster with ausserKraftText := some ⟨⟨2021, 1, 5⟩, false⟩ } = some ⟨2021, 1, 1⟩ := by decide +kernel

/-! ## Mutanten der Daten: Jeder Satz über die ganze Liste schlägt an einer Änderung der Daten an -/

/-- **Kundmachung (Mutanten):** Das Inkrafttreten einen Tag später, ohne Ausgabe oder mit einem falschen Tag im Wortlaut (`inkraft_stimmt`); Inkrafttreten am Tag der Ausgabe oder ohne Ausgabe
(`inkraft_nach_kundmachung`); der Tag im Wortlaut bei allen oder bei keiner Verordnung (`inkraft_text_vier`). Jeder Satz ändert sich. -/
theorem kundmachung_mutanten :
    (zaehle (daten.map fun v => { v with inkraft := Datum.folgetag v.inkraft }) inkraftStimmt ja ≠ 45) ∧
    (zaehle (daten.map fun v => { v with ausgabe := none }) inkraftStimmt ja ≠ 45) ∧
    (zaehle (daten.map fun v => { v with inkraftText := some ⟨1900, 1, 1⟩ }) inkraftStimmt ja ≠ 45) ∧
    (zaehle (daten.map fun v => { v with inkraft := v.ausgabe.getD v.inkraft }) inkraftNachKundmachung nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ausgabe := none }) inkraftNachKundmachung offen ≠ 0) ∧
    (nummern (daten.map fun v => { v with inkraftText := some ⟨1900, 1, 1⟩ }) (fun v => if v.inkraftText.isSome then ja else nein) ja ≠
      ["20009312", "20009966", "20012676", "20012677"]) ∧
    (nummern (daten.map fun v => { v with inkraftText := none }) (fun v => if v.inkraftText.isSome then ja else nein) ja ≠
      ["20009312", "20009966", "20012676", "20012677"]) := by decide +kernel

/-- **Außerkrafttreten (Mutanten):** Der Tag des Außerkrafttretens bei allen vor dem Inkrafttreten (`nein` bei allen), das Außerkrafttreten bei keiner Verordnung (kein `ja` mehr); das Außerkrafttreten bei BGBl. II Nr. 273/2021 als ganzes statt als Teil (die Verordnung endet:
`endeTag` ist nicht mehr `none`). -/
theorem befristung_mutanten :
    (zaehle (daten.map fun v => { v with ausserKraftText := some ⟨⟨1900, 1, 1⟩, false⟩ }) befristungNachInkraft nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ausserKraftText := none }) befristungNachInkraft ja ≠ 1) ∧
    (zaehle (daten.map fun v => { v with ausserKraftText := v.ausserKraftText.map fun a => { a with mitAblauf := ⟨1900, 1, 1⟩ } }) befristungNachInkraft nein ≠ 0) ∧
    (endeTag daten { vo "20011573" with ausserKraftText := some ⟨⟨2021, 8, 22⟩, false⟩ } ≠ none) := by decide +kernel

/-- **Ermächtigung, Fundstelle, Ankündigung (Mutanten):** Paragraph 100 statt 98a bei allen, fehlender Eingang (`ermaechtigung_98a`); die Verordnung von 2007 erst 2020 in Kraft getreten (ihr `offen` wird `nein`) und alle vor 2009 in Kraft getreten (alle `offen`);
die StVO 1969 bei allen oder die Fundstelle 1960 bei allen (`stvo_fundstelle`); alle ‚anzuzeigen‘ oder keine (`ankuendigung_wie_abs4`), dazu mit Inkrafttreten vor 2009. -/
theorem grundlage_mutanten :
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with paragraph := "100" } }) ermaechtigung98a ja ≠ 43) ∧
    (zaehle (daten.map fun v => { v with grundlage := none }) ermaechtigung98a ja ≠ 43) ∧
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with paragraph := "98a", absatz := "1" } }) ermaechtigung98a nein ≠ 1) ∧
    (zaehle (aendere "20005387" (fun v => { v with inkraft := ⟨2020, 1, 1⟩ }) daten) ermaechtigung98a nein ≠ 1) ∧
    (zaehle (daten.map fun v => { v with inkraft := ⟨2008, 1, 1⟩ }) ermaechtigung98a offen ≠ 1) ∧
    (zaehle (daten.map fun v => { v with inkraft := ⟨2009, 3, 25⟩ }) ermaechtigung98a ja ≠ 43) ∧
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with stvo := some ⟨BglTeil.alt, 159, 1969⟩ } }) stvoFundstelle ja ≠ 14) ∧
    (zaehle (daten.map fun v => { v with grundlage := v.grundlage.map fun g => { g with stvo := some ⟨BglTeil.alt, 159, 1960⟩ } }) stvoFundstelle nein ≠ 6) ∧
    (zaehle (daten.map fun v => { v with ankuendigung := some .anzeigen }) ankuendigungWieAbs4 nein ≠ 1) ∧
    (zaehle (daten.map fun v => { v with ankuendigung := none }) ankuendigungWieAbs4 ja ≠ 43) ∧
    (zaehle (daten.map fun v => { v with inkraft := ⟨2008, 1, 1⟩ }) ankuendigungWieAbs4 offen ≠ 1) ∧
    (zaehle (aendere "20005387" (fun v => { v with inkraft := ⟨2020, 1, 1⟩ }) daten) ankuendigungWieAbs4 offen ≠ 1) := by decide +kernel

/-- **Straße und Strecke (Mutanten):** Die Straße im Kurztitel eine andere (`strasse_im_titel`); jeder Abschnitt mit Beginn gleich Ende (`strecke_positiv`); jede Länge ‚1 m‘ oder die berechnete Länge bei allen
(`laengeStimmt`, keine Länge in den Daten: ändert sich von `offen` zu `nein` oder `ja`); der Bestand der Abschnitte um einen verkleinert (`bestand_zaehlt`). -/
theorem strecke_mutanten :
    (zaehle (daten.map fun v => { v with titelStrasse := v.titelStrasse.map fun s => { s with nr := 999 } }) strasseImTitel ja ≠ 18) ∧
    (zaehle (daten.map fun v => { v with strassen := none }) strasseImTitel ja ≠ 18) ∧
    (zaehle (mutiereAbschnitte (fun a => { a with ende := a.beginn }) daten) streckePositiv ja ≠ 37) ∧
    (zaehle (mutiereAbschnitte (fun a => { a with laenge := some 1 }) daten) laengeStimmt nein ≠ 0) ∧
    (zaehle (mutiereAbschnitte (fun a => { a with laenge := some a.laengeBerechnet }) daten) laengeStimmt ja ≠ 0) ∧
    (zaehle (mutiereAbschnitte (fun a => { a with laenge := some (a.laengeBerechnet + 1) }) daten) laengeStimmt nein ≠ 0) ∧
    (alleAbschnitte (daten.map fun v => { v with abschnitte := v.abschnitte.map (·.drop 1) })).length ≠ 59 := by decide +kernel

/-- **Zählrichtung (Mutanten):** Die Wien-Abschnitte von BGBl. II Nr. 28/2018 vertauscht (zählt jetzt gegen die Mehrheit: zwei `nein` statt eins); Graz Ost (A 2 Wien) vertauscht; eine fremde Richtung bei allen Abschnitten (alle `offen`, kein Vergleich); der Abweichler Kollmann behoben
(`zaehlrichtung_ein_abweichler`: kein `nein`); eine neue A-2-Verordnung, die Richtung Wien steigend zählt (neues `nein`, die anderen unverändert); eine nicht gelesene Verordnung auf der A 2 (die `ja` der A 2 werden `offen`). -/
theorem zaehlrichtung_mutanten :
    (zaehle (aendere "20010150" (fun v => { v with abschnitte := v.abschnitte.map (·.map fun a => if a.fahrtrichtung == some "Wien" then a.umgekehrt else a) }) daten)
      (zaehlrichtungEinheitlich (aendere "20010150" (fun v => { v with abschnitte := v.abschnitte.map (·.map fun a => if a.fahrtrichtung == some "Wien" then a.umgekehrt else a) }) daten))
      nein ≠ 1) ∧
    (zaehle (mutiereAbschnitte (fun a => { a with fahrbahn := some "Atlantis", fahrtrichtung := none }) daten)
      (zaehlrichtungEinheitlich (mutiereAbschnitte (fun a => { a with fahrbahn := some "Atlantis", fahrtrichtung := none }) daten)) nein ≠ 1) ∧
    (zaehle (aendere "20006307" (fun v => { v with abschnitte := v.abschnitte.map (·.map Abschnitt.umgekehrt) }) daten)
      (zaehlrichtungEinheitlich (aendere "20006307" (fun v => { v with abschnitte := v.abschnitte.map (·.map Abschnitt.umgekehrt) }) daten)) nein ≠ 1) ∧
    (zaehle (daten ++ [{ vo "20006307" with gesetzesnummer := "x", nor := "x", abschnitte := some [⟨some "Wien", false, none, 1000, 5000, none⟩] }])
      (zaehlrichtungEinheitlich (daten ++ [{ vo "20006307" with gesetzesnummer := "x", nor := "x", abschnitte := some [⟨some "Wien", false, none, 1000, 5000, none⟩] }])) nein ≠ 1) ∧
    (zaehle (daten ++ [{ vo "20006307" with gesetzesnummer := "y", nor := "y", abschnitte := none }])
      (zaehlrichtungEinheitlich (daten ++ [{ vo "20006307" with gesetzesnummer := "y", nor := "y", abschnitte := none }])) ja ≠ 14) := by decide +kernel

/-- **Überlappung (Mutanten):** Die zweite A-8-Verordnung um 400 m verschoben (`ueberlappung_zwei`: 0 statt 2); die erste von der zweiten aufgehoben (zeitlich getrennt: 0 statt 2); eine beliebige Verordnung unter anderer
Nummer doppelt aufgenommen (neue `nein`); alle Straßen unbekannt (kein `ja` mehr); alle Abschnitte unbekannt. -/
theorem ueberlappung_mutanten :
    (zaehle (aendere "20008978" (fun v => { v with abschnitte := v.abschnitte.map (·.map fun a => { a with ende := 40000 }) }) daten)
      (ueberlappungsfrei (aendere "20008978" (fun v => { v with abschnitte := v.abschnitte.map (·.map fun a => { a with ende := 40000 }) }) daten)) nein ≠ 2) ∧
    (zaehle (aendere "20009723" (fun v => { v with ersetzt := [⟨(vo "20008978").bgbl, none⟩] }) daten)
      (ueberlappungsfrei (aendere "20009723" (fun v => { v with ersetzt := [⟨(vo "20008978").bgbl, none⟩] }) daten)) nein ≠ 2) ∧
    (zaehle (daten ++ [{ vo "20012173" with gesetzesnummer := "x", nor := "x" }])
      (ueberlappungsfrei (daten ++ [{ vo "20012173" with gesetzesnummer := "x", nor := "x" }])) nein ≠ 2) ∧
    (zaehle (daten.map fun v => { v with strassen := none }) (ueberlappungsfrei (daten.map fun v => { v with strassen := none })) ja ≠ 28) ∧
    (zaehle (daten.map fun v => { v with abschnitte := none }) (ueberlappungsfrei (daten.map fun v => { v with abschnitte := none })) ja ≠ 28) := by decide +kernel

/-- **Aufhebung (Mutanten):** Die aufgehobene Verordnung ist die Verordnung selbst, oder eine aus dem Jahr 2100 (`aufhebung_aelter`); ein Tag der Aufhebung einen Tag später oder früher (`ersatz_nahtlos`); eine zweite Aufhebung mit Tag, die nicht nahtlos ist
(bei BGBl. II Nr. 307/2015: `nein`, wo bei `any` statt `all` noch `ja` stünde); eine aufgehobene Verordnung, die im Bestand noch steht (`ersetzt_nicht_im_bestand`). -/
theorem aufhebung_mutanten :
    (zaehle (daten.map fun v => { v with ersetzt := v.ersetzt.map fun a => { a with bgbl := v.bgbl } }) aufhebungAelter nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ersetzt := v.ersetzt.map fun a => { a with bgbl := { a.bgbl with jahr := 2100 } } }) aufhebungAelter nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ersetzt := v.ersetzt.map fun a => { a with mitAblauf := a.mitAblauf.map Datum.folgetag } }) ersatzNahtlos nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ersetzt := v.ersetzt.map fun a => { a with mitAblauf := a.mitAblauf.map Datum.vortag } }) ersatzNahtlos nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ersetzt := v.ersetzt.map fun a => { a with mitAblauf := some ⟨1900, 1, 1⟩ } }) ersatzNahtlos ja ≠ 2) ∧
    (zaehle (aendere "20009312" (fun v => { v with ersetzt := v.ersetzt ++ [⟨⟨BglTeil.ii, 1, 2000⟩, some ⟨2000, 1, 1⟩⟩] }) daten) ersatzNahtlos nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ersetzt := [⟨(vo "20005387").bgbl, none⟩] }) (ersetztNichtImBestand (daten.map fun v => { v with ersetzt := [⟨(vo "20005387").bgbl, none⟩] })) nein ≠ 0) ∧
    (zaehle (daten.map fun v => { v with ersetzt := [] }) aufhebungAelter ja ≠ 24) := by decide +kernel

end AustrianLawLean.Gruppen.SectionControl
