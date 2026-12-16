import AustrianLawLean.StVO.HaltenParken

/-!
# Allaussagen zu Halten und Parken (Ergänzung zu `StVO/HaltenParken.lean`)

Fassung: wie `StVO/HaltenParken.lean` (RIS, geltende Fassung vom 10. Dezember 2026; StVO 1960, Gesetzesnummer 10011336; § 2 Abs 1 Z 26 bis 28 `NOR40276985`,
§ 23 `NOR40245674`, § 24 `NOR40261448`). Wortlaut und Rechtsprechung stehen im Kopf von `StVO/HaltenParken.lean`; dieses Modul fügt **nur Sätze** hinzu und ändert
keine Definition. Die Befunde in `StVO/HaltenParken.lean` (`art_grenzen`, `schutzweg_grenze`, `kreuzung_grenze`, `restbreite_grenze`, `hineinragen_grenze`,
`gehsteig_beispiele`) prüfen einzelne Werte mit `decide`; hier stehen die Aussagen **für jede Eingabe** (jede Dauer, jeden Abstand, jede Restbreite, jedes Gewicht).

Es ist keine eigene Rechtsprechung nötig: Jeder Satz sagt nur, wo die Zahl des Wortlauts (10 Minuten, 5 m, 15 m, 1,5 m, 3 500 kg) und die Lesart des Moduls
(Randpunkt „genau 5 m“ vor dem Schutzweg und „genau 15 m“ an der Haltestelle offen; Restbreite links in der Einbahnstraße nach VwGH 93/02/0042, 30. 6. 1993,
`ECLI:AT:VWGH:1993:1993020042.X04`, und 2003/02/0240, 21. 11. 2003, `ECLI:AT:VWGH:2003:2003020240.X02`; bei Gegenverkehr nach VwGH 1352/67, 20. 5. 1968, `ECLI:AT:VWGH:1968:1967001352.X01`) den Ausgang ändern, und zwar auf beiden Seiten und für alle Werte. Das Verbot auf dem Schutzweg selbst (`schutzweg_auf`)
stützt sich auf VwGH 86/02/0056, 3. 7. 1986, `ECLI:AT:VWGH:1986:1986020056.X01`; alle Rechtssätze stehen wörtlich im Kopf von `StVO/HaltenParken.lean`.

## Was bewiesen ist (Aussagen mit `∀`)

* **Halten oder Parken (§ 2 Abs 1 Z 26 bis 28):** Ohne erzwungenes Anhalten ist es Halten genau dann, wenn eine Ladetätigkeit läuft oder die Dauer höchstens 600 Sekunden
  beträgt (`art_halten_gdw`), und Parken genau sonst (`art_parken_gdw`). Vollständigkeit: ohne erzwungenes Anhalten tritt immer Halten oder Parken ein (`art_halten_oder_parken`); erzwungenes Anhalten bleibt für jede Dauer Anhalten (`art_anhalten`).
* **Kreuzung (Abs 1 lit d):** `kreuzungsBereich d = ja` genau dann, wenn `d < 500` (`kreuzung_gdw`), sonst `nein` (`kreuzung_nein_gdw`); wer näher steht, steht
  ebenfalls im Verbotsbereich (`kreuzung_monoton`); in der Prüfung `pruefe` (`kreuzung_pruefe`) ist das Ergebnis das Verbot lit d genau unter 500 cm, wenn feststeht, dass kein Zeichen nach Abs 2 und keine Ausnahme nach § 23 Abs 3a greift.
* **Schutzweg (Abs 1 lit c):** Ohne Lichtzeichen und mit Abstand `d > 0` gilt: `ja` genau für `d < 500`, `offen` genau für `d = 500`, `nein` genau für `d > 500`
  (`schutzweg_ohne_licht`); mit Lichtzeichen nie (`schutzweg_mit_licht`); auf dem Schutzweg immer (`schutzweg_auf`). Durch `pruefe` gereicht: `schutzweg_pruefe`.
* **Haltestelle (Abs 1 lit e):** In der Betriebszeit `ja` genau für `d < 1500`, `offen` genau für `d = 1500`, `nein` genau darüber (`haltestelle_betrieb`);
  außerhalb der Betriebszeit nie (`haltestelle_ohne_betrieb`); durch `pruefe` gereicht in `haltestelle_pruefe`; wer näher steht, steht ebenfalls im Verbotsbereich
  (`schutzweg_monoton`, `haltestelle_monoton`).
* **Restbreite (Abs 3 lit d und e, gerader Verlauf):** Bei Gegenverkehr ist sie unter 500 cm sicher zu klein, ab 500 cm entscheidet die Wertung `restbreiteReicht` (`gegenverkehr_gdw`, `gegenverkehr_nein_gdw`); links in der Einbahnstraße ist sie bis 260 cm sicher zu klein, darüber entscheidet die
  Wertung (`einbahn_gdw`, `einbahn_nein_gdw`). Mehr Restbreite schadet nie (`restbreite_monoton`). Bei nicht geradem Verlauf bleibt es für beide offen (`kurvig_offen`), auf der rechten Seite einer Einbahnstraße trifft es nie zu (`andere_nie`). Durch `pruefe` gereicht: Gegenverkehr ist ein reines Parkverbot (`gegenverkehr_pruefe`).
* **Subsidiarität links (Abs 3 lit e, VwGH 93/02/0042):** Was rechts zulässigerweise stehen darf, zählt mit: Ist es links neben einem Fahrzeug rechts zu eng, dann auch neben jedem breiteren (`links_breiteres_fahrzeug`), und ist es schon ohne Fahrzeug rechts zu eng, dann neben jedem (`links_schon_allein_zu_eng`).
* **Hineinragen (§ 23 Abs 1):** Auf Radverkehrsflächen nie erlaubt (`rad_nie`); auf Fußgängerflächen unter 150 cm Querschnitt nie (`fuss_unter`), ab 150 cm hängt das
  Ergebnis nicht mehr vom Querschnitt ab (`fuss_quer_egal`) und ist `ja` genau dann, wenn die Ausnahme (geringfügig oder Ladetätigkeit bis 600 Sekunden) feststeht
  (`fuss_ja_gdw`).
* **Zeichen und Bodenmarkierungen (§ 24 Abs 2):** Welche Verbote ein Zeichen aufheben kann, ist für jedes der 25 Verbote festgelegt (`zeichen_ausnahme_gdw`; Beispiele in der Prüfung: `zeichen_abs2_beispiele`). Ergibt ein Zeichen etwas anderes, sagt `pruefe` nie „verboten“ nach einem dieser Verbote (`zeichen_hebt_auf`); ist das nicht entschieden, auch nicht (`zeichen_offen_nie_verboten`).
* **Gehsteig (§ 8 Abs 4, § 23 Abs 2 Satz 4):** Mit Bodenmarkierung ist es genau bis 3 500 kg zulässig (`gehsteig_gewicht`, Lesart des Moduls: siehe dort die Spannung)
  und genau darüber verboten (`gehsteig_verbot_gewicht`); ohne Markierung nie zulässig, für jedes Gewicht (`gehsteig_ohne`); offen bleibt offen (`gehsteig_offen`).

`beispiele_allaussagen` (unten) gibt Zahlenbeispiele zu den Sätzen mit Zahlengrenzen (auf beiden Seiten der Grenze, wo es zwei Seiten gibt) und zu `schutzweg_mit_licht`,
`schutzweg_auf`, `haltestelle_ohne_betrieb`, `rad_nie`, `andere_nie`, `gehsteig_offen`; die reinen Monotonie- und Unabhängigkeitssätze (`kreuzung_monoton`,
`schutzweg_monoton`, `haltestelle_monoton`, `restbreite_monoton`, `fuss_quer_egal`) haben kein eigenes Beispiel. Die Sätze sind Aussagen über die **Definitionen des Moduls**; ob diese den Gesetzestext
treffen, zeigen die Zitate in `StVO/HaltenParken.lean`.

**Was davon nur ausgewiesen ist:** Die `…_gdw`-Sätze zu den Zahlengrenzen (`art_halten_gdw`, `art_parken_gdw`, `kreuzung_gdw`, `kreuzung_nein_gdw`, `schutzweg_ohne_licht`, `haltestelle_betrieb`, `gegenverkehr_gdw`,
`gegenverkehr_nein_gdw`, `einbahn_gdw`, `einbahn_nein_gdw`, `fuss_ja_gdw`, `gehsteig_gewicht`, `gehsteig_verbot_gewicht`) und die Fallsätze (`art_anhalten`, `schutzweg_mit_licht`, `schutzweg_auf`, `haltestelle_ohne_betrieb`, `rad_nie`,
`andere_nie`, `gehsteig_ohne`, `gehsteig_offen`) entfalten je eine Definition für alle Eingaben: Sie sagen nicht mehr, als dort steht, und ersetzen die Einzelwerte der Befunde durch die Aussage für jeden Wert. Eigene Folgerungen
(mehr als die Definition) sind die Monotoniesätze, `art_halten_oder_parken`, `fuss_quer_egal`, `kurvig_offen`, die Sätze zur Subsidiarität, `zeichen_hebt_auf`, `zeichen_offen_nie_verboten` und die `…_pruefe`-Sätze, die die Definitionen mit `pruefe` verbinden.

## Nicht modelliert, Vorbehalte

Wie in `StVO/HaltenParken.lean`; die Grenzen messen alle den Abstand des nächsten Fahrzeugteils in Zentimetern, wie dort angenommen. Für die Sätze gelten zusätzlich:

* **Die Sätze mit `pruefe` (`kreuzung_pruefe`, `schutzweg_pruefe`, `haltestelle_pruefe`, `gegenverkehr_pruefe`)** gelten für jede Lage außerhalb von Autobahnen und Autostraßen, in der nur das eine Verbot in Frage steht. Sie nennen als Voraussetzung, dass kein Straßenverkehrszeichen und keine Bodenmarkierung nach § 24 Abs 2
  etwas anderes ergibt (`zeichenAnders = nein`) und dass beim Halten die Ausnahme für kurzes Halten nicht greift (lit d: `kurzAnhaltenAbs3a = nein`, lit e: `kurzAusEinsteigen = nein`). „Verboten nach lit …“ heißt dann nur, dass dieses Verbot der Abs 1 und 3 wirkt. Was sonst gilt, sagen `abs2a_greift`, `abs2a_offen`,
  `abs3a_greift` und `abs3a_offen` in `StVO/HaltenParken.lean`. Die Ausnahme des § 24 Abs 5 (Arzt im Dienst) prüft `pruefe` nicht.
* **Ladetätigkeit (`art_halten_gdw`):** Das Modell nimmt an, dass die ganze Fahrtunterbrechung der Durchführung der Ladetätigkeit dient (`l = true`); steht das Fahrzeug nach dem Laden weiter, ist die Dauer ohne Ladetätigkeit zu rechnen.
* **Einbahnstraße links (`einbahn_gdw`, `einbahn_nein_gdw`):** Die Restbreite ist dort schon die neben einem rechts zulässigerweise abgestellten Fahrzeug (VwGH 93/02/0042, Lesart 1 in `StVO/HaltenParken.lean`); aus den Breiten der Fahrbahn und der Fahrzeuge berechnet sie `parkenLinksZuWenig`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23, 24 StVO, § 2 Abs 1 Z 26–28 (Ergänzung zu `StVO/HaltenParken.lean`; keine eigene Rechtsprechung) | `art_halten_gdw`, `kreuzung_gdw`, `schutzweg_ohne_licht`, `haltestelle_betrieb`, `gegenverkehr_gdw`, `links_breiteres_fahrzeug`, `zeichen_hebt_auf`, `fuss_ja_gdw`, `gehsteig_gewicht`

namespace AustrianLawLean.StVO.HaltenParken

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 2 Abs 1 Z 27, 28: Halten und Parken -/

/-- **Satz (Halten, für jede Dauer):** Nicht erzwungen ist es Halten genau dann, wenn eine Ladetätigkeit läuft oder die Dauer höchstens zehn Minuten (600 Sekunden)
    beträgt (§ 2 Abs 1 Z 27). -/
theorem art_halten_gdw (d : Nat) (l : Bool) : art nein d l = .halten ↔ (l = true ∨ d ≤ 600) := by
  unfold art
  cases l <;> simp <;> split <;> simp_all <;> omega

/-- **Satz (Parken, für jede Dauer):** Nicht erzwungen ist es Parken genau dann, wenn keine Ladetätigkeit läuft und die Dauer über 600 Sekunden liegt
    (§ 2 Abs 1 Z 28: „längere als die in Z 27 angeführte Zeitdauer“). -/
theorem art_parken_gdw (d : Nat) (l : Bool) : art nein d l = .parken ↔ (l = false ∧ 600 < d) := by
  unfold art
  cases l <;> simp <;> split <;> simp_all <;> omega

/-- **Satz:** Wer nicht erzwungen steht, hält oder parkt, für jede Dauer und jede Ladetätigkeit: kein `anhalten`, kein `offen`. -/
theorem art_halten_oder_parken (d : Nat) (l : Bool) : art nein d l = .halten ∨ art nein d l = .parken := by
  unfold art
  cases l <;> by_cases h : d ≤ 600 <;> simp [h]

/-- **Satz (erzwungenes Anhalten):** Ist das Stehenbleiben durch Verkehrslage oder sonstige wichtige Umstände erzwungen (§ 2 Abs 1 Z 26), ist es für jede Dauer und
    jede Ladetätigkeit Anhalten, weder Halten noch Parken. -/
theorem art_anhalten (d : Nat) (l : Bool) : art ja d l = .anhalten := by simp [art]

/-! ## Abstände: Kreuzung, Schutzweg, Haltestelle -/

/-- **Satz (Kreuzung, scharf):** § 24 Abs 1 lit d („weniger als 5 m“) verbietet genau unter 500 cm. -/
theorem kreuzung_gdw (d : Nat) : kreuzungsBereich d = ja ↔ d < 500 := by
  unfold kreuzungsBereich; split <;> simp_all

/-- **Satz (Kreuzung, Gegenseite):** Ab 500 cm trifft das Verbot sicher nicht zu (`nein`, nie `offen`). -/
theorem kreuzung_nein_gdw (d : Nat) : kreuzungsBereich d = nein ↔ 500 ≤ d := by
  unfold kreuzungsBereich; split <;> simp_all <;> omega

/-- **Satz (Monotonie):** Wer näher an der Kreuzung steht als jemand, für den das Verbot zutrifft, steht ebenfalls im Verbotsbereich. -/
theorem kreuzung_monoton (d d' : Nat) (h : d ≤ d') (h' : kreuzungsBereich d' = ja) : kreuzungsBereich d = ja := by
  rw [kreuzung_gdw] at *; omega

/-- **Satz (Kreuzung in der Prüfung):** Steht an der Kreuzung nur das Verbot lit d in Frage, ergibt kein Zeichen und keine Bodenmarkierung etwas anderes (Abs 2) und greift § 23 Abs 3a nicht, so ist der Ausgang von `pruefe` für Halten für jeden Abstand: unter 500 cm
    verboten nach lit d, sonst kein Verbot der Abs 1 und 3. -/
theorem kreuzung_pruefe (d : Nat) (l : Lage) (hauto : l.autobahnOderAutostrasse = false) (hs : ∀ x, x ≠ .abs1d → l.trifft x = nein)
    (hz : l.zeichenAnders .abs1d = nein) (hk : l.kurzAnhaltenAbs3a = nein) (ht : l.trifft .abs1d = kreuzungsBereich d) :
    (pruefe .halten l = .verboten .abs1d ↔ d < 500) ∧ (pruefe .halten l = .keinVerbotNachAbs1Und3 ↔ 500 ≤ d) := by
  rw [pruefe_nur .halten l .abs1d (by decide) hauto hs]
  by_cases h : d < 500
  · simp [verbotWirkt, Verbot.zeichenAusnahmefaehig, ausnahmeKurz, ht, hz, hk, (kreuzung_gdw d).2 h, und, nicht, ergebnisAus, h]
  · simp [verbotWirkt, Verbot.zeichenAusnahmefaehig, ausnahmeKurz, ht, hz, hk, (kreuzung_nein_gdw d).2 (by omega), und, nicht, ergebnisAus, h]; omega

/-- **Satz (Schutzweg ohne Lichtzeichen, jeder Abstand `d > 0`):** `ja` genau unter 500 cm, `offen` genau bei 500 cm (Randpunkt nicht zugeordnet: Lesart des Moduls),
    `nein` genau darüber (§ 24 Abs 1 lit c, „5 m davor“). -/
theorem schutzweg_ohne_licht (d : Nat) (hd : 0 < d) :
    (schutzwegBereich (some d) false = ja ↔ d < 500) ∧ (schutzwegBereich (some d) false = offen ↔ d = 500) ∧
    (schutzwegBereich (some d) false = nein ↔ 500 < d) := by
  cases d with
  | zero => omega
  | succ n => unfold schutzwegBereich; by_cases h1 : n + 1 < 500 <;> by_cases h2 : n + 1 = 500 <;> simp [h1, h2] <;> omega

/-- **Satz (Lichtzeichen):** Ist die Benützung des Schutzwegs durch Lichtzeichen geregelt, gilt der Bereich davor für keinen Abstand `d > 0`. -/
theorem schutzweg_mit_licht (d : Nat) (hd : 0 < d) : schutzwegBereich (some d) true = nein := by
  cases d with
  | zero => omega
  | succ n => simp [schutzwegBereich]

/-- **Satz (auf dem Schutzweg):** Steht das Fahrzeug auf dem Schutzweg oder ragt hinein (`some 0`), ist es verboten, mit und ohne Lichtzeichen (VwGH 86/02/0056). -/
theorem schutzweg_auf (l : Bool) : schutzwegBereich (some 0) l = ja := by simp [schutzwegBereich]

/-- **Satz (Schutzweg in der Prüfung):** Für Halten (lit c verbietet Halten und Parken), nur lit c in Frage, kein anderslautendes Zeichen (Abs 2), und jeden Abstand `d > 0` ohne Lichtzeichen: verboten nach lit c genau unter 500 cm, kein Verbot genau über 500 cm; bei genau
    500 cm bleibt das Ergebnis `offen`. -/
theorem schutzweg_pruefe (d : Nat) (hd : 0 < d) (l : Lage) (hauto : l.autobahnOderAutostrasse = false) (hs : ∀ x, x ≠ .abs1c → l.trifft x = nein)
    (hz : l.zeichenAnders .abs1c = nein) (ht : l.trifft .abs1c = schutzwegBereich (some d) false) :
    (pruefe .halten l = .verboten .abs1c ↔ d < 500) ∧ (pruefe .halten l = .offen ↔ d = 500) ∧
    (pruefe .halten l = .keinVerbotNachAbs1Und3 ↔ 500 < d) := by
  obtain ⟨h1, h2, h3⟩ := schutzweg_ohne_licht d hd
  rw [pruefe_nur .halten l .abs1c (by decide) hauto hs]
  by_cases a : d < 500
  · rw [h1.2 a] at ht; simp [verbotWirkt, Verbot.zeichenAusnahmefaehig, ausnahmeKurz, ht, hz, und, nicht, ergebnisAus, a]; omega
  · by_cases b : d = 500
    · rw [h2.2 b] at ht; simp [verbotWirkt, Verbot.zeichenAusnahmefaehig, ausnahmeKurz, ht, hz, und, nicht, ergebnisAus, b]
    · have c : 500 < d := by omega
      rw [h3.2 c] at ht; simp [verbotWirkt, Verbot.zeichenAusnahmefaehig, ausnahmeKurz, ht, hz, und, nicht, ergebnisAus, a, b, c]

/-- **Satz (Haltestelle):** In der Betriebszeit `ja` genau unter 1500 cm, `offen` genau bei 1500 cm (Randpunkt: Lesart des Moduls), `nein` genau darüber
    (§ 24 Abs 1 lit e, „innerhalb von 15 m“). -/
theorem haltestelle_betrieb (d : Nat) :
    (haltestellenBereich d true = ja ↔ d < 1500) ∧ (haltestellenBereich d true = offen ↔ d = 1500) ∧
    (haltestellenBereich d true = nein ↔ 1500 < d) := by
  unfold haltestellenBereich
  by_cases h1 : d < 1500 <;> by_cases h2 : d = 1500 <;> simp [h1, h2] <;> omega

/-- **Satz (außerhalb der Betriebszeit):** Für jeden Abstand trifft lit e nicht zu. -/
theorem haltestelle_ohne_betrieb (d : Nat) : haltestellenBereich d false = nein := by
  simp [haltestellenBereich]

/-- **Satz (Monotonie, Schutzweg):** Ohne Lichtzeichen steht ebenfalls im Verbotsbereich, wer näher steht (`0 < d ≤ d'`) als jemand, für den das Verbot zutrifft. -/
theorem schutzweg_monoton (d d' : Nat) (hd : 0 < d) (h : d ≤ d') (h' : schutzwegBereich (some d') false = ja) :
    schutzwegBereich (some d) false = ja := by
  have := ((schutzweg_ohne_licht d' (by omega)).1).1 h'
  exact ((schutzweg_ohne_licht d hd).1).2 (by omega)

/-- **Satz (Monotonie, Haltestelle):** In der Betriebszeit steht ebenfalls im Verbotsbereich, wer näher an der Haltestellentafel steht. -/
theorem haltestelle_monoton (d d' : Nat) (h : d ≤ d') (h' : haltestellenBereich d' true = ja) : haltestellenBereich d true = ja := by
  have := ((haltestelle_betrieb d').1).1 h'
  exact ((haltestelle_betrieb d).1).2 (by omega)

/-- **Satz (Haltestelle in der Prüfung):** In der Betriebszeit, nur lit e in Frage, kein anderslautendes Zeichen (Abs 2) und kein kurzes Halten zum Aus- oder Einsteigen (Abs 2a): Halten ist für jeden Abstand unter 1500 cm nach lit e verboten, ab 1501 cm gilt kein
    Verbot der Abs 1 und 3; bei genau 1500 cm bleibt das Ergebnis `offen`. Wer nur kurz zum Aus- oder Einsteigen hält, verstößt nicht gegen lit e (`abs2a_greift`). -/
theorem haltestelle_pruefe (d : Nat) (l : Lage) (hauto : l.autobahnOderAutostrasse = false) (hs : ∀ x, x ≠ .abs1e → l.trifft x = nein)
    (hz : l.zeichenAnders .abs1e = nein) (hk : l.kurzAusEinsteigen = nein) (ht : l.trifft .abs1e = haltestellenBereich d true) :
    (pruefe .halten l = .verboten .abs1e ↔ d < 1500) ∧ (pruefe .halten l = .offen ↔ d = 1500) ∧
    (pruefe .halten l = .keinVerbotNachAbs1Und3 ↔ 1500 < d) := by
  obtain ⟨h1, h2, h3⟩ := haltestelle_betrieb d
  rw [pruefe_nur .halten l .abs1e (by decide) hauto hs]
  by_cases a : d < 1500
  · rw [h1.2 a] at ht; simp [verbotWirkt, Verbot.zeichenAusnahmefaehig, ausnahmeKurz, ht, hz, hk, und, nicht, ergebnisAus, a]; omega
  · by_cases b : d = 1500
    · rw [h2.2 b] at ht; simp [verbotWirkt, Verbot.zeichenAusnahmefaehig, ausnahmeKurz, ht, hz, hk, und, nicht, ergebnisAus, b]
    · have c : 1500 < d := by omega
      rw [h3.2 c] at ht; simp [verbotWirkt, Verbot.zeichenAusnahmefaehig, ausnahmeKurz, ht, hz, hk, und, nicht, ergebnisAus, a, b, c]

/-! ## § 24 Abs 3 lit d und e: Restbreite -/

/-- **Satz (Gegenverkehr):** Bei geradem Verlauf trifft das Verbot des Abs 3 lit d genau dann zu, wenn die Restbreite unter 500 cm liegt (VwGH 1352/67, 88/03/0138) oder nach der Wertung nicht reicht. -/
theorem gegenverkehr_gdw (r : Nat) (w : Wertung) : zuWenigRestbreite .gegenverkehr true r w = ja ↔ r < 500 ∨ w = nein := by
  by_cases h : r < 500 <;> cases w <;> simp [zuWenigRestbreite, restbreiteSicherZuWenig, h, nicht]

/-- **Satz (Gegenverkehr, Gegenseite):** Sicher nicht zu trifft es genau dann, wenn mindestens 500 cm bleiben **und** die Wertung bejaht, dass das reicht. Die 5 m allein genügen dem Modell nicht (Lesart 2). -/
theorem gegenverkehr_nein_gdw (r : Nat) (w : Wertung) : zuWenigRestbreite .gegenverkehr true r w = nein ↔ 500 ≤ r ∧ w = ja := by
  by_cases h : r < 500 <;> cases w <;> simp [zuWenigRestbreite, restbreiteSicherZuWenig, h, nicht] <;> omega

/-- **Satz (linke Seite einer Einbahnstraße):** Bei geradem Verlauf trifft Abs 3 lit e genau dann zu, wenn höchstens 260 cm bleiben (VwGH 2003/02/0240) oder die Breite nach der Wertung nicht reicht. Restbreite: neben einem rechts zulässigerweise
    abgestellten Fahrzeug (VwGH 93/02/0042). -/
theorem einbahn_gdw (r : Nat) (w : Wertung) : zuWenigRestbreite .einbahnLinks true r w = ja ↔ r ≤ 260 ∨ w = nein := by
  by_cases h : r ≤ 260 <;> cases w <;> simp [zuWenigRestbreite, restbreiteSicherZuWenig, h, nicht]

/-- **Satz (Gegenseite, linke Seite einer Einbahnstraße):** Sicher nicht zu trifft lit e genau dann, wenn mehr als 260 cm bleiben **und** die Wertung bejaht, dass das samt Sicherheitsabstand reicht. -/
theorem einbahn_nein_gdw (r : Nat) (w : Wertung) : zuWenigRestbreite .einbahnLinks true r w = nein ↔ 260 < r ∧ w = ja := by
  by_cases h : r ≤ 260 <;> cases w <;> simp [zuWenigRestbreite, restbreiteSicherZuWenig, h, nicht] <;> omega

/-- **Satz (Monotonie):** Ist eine Restbreite zu klein, dann bei gleicher Wertung auch jede kleinere, für jede Fahrbahn und jeden Verlauf. -/
theorem restbreite_monoton (f : Fahrbahn) (g : Bool) (r r' : Nat) (w : Wertung) (h : r ≤ r') (h' : zuWenigRestbreite f g r' w = ja) :
    zuWenigRestbreite f g r w = ja := by
  cases g with
  | false => cases f <;> simp [zuWenigRestbreite] at h'
  | true =>
    cases f with
    | gegenverkehr => rw [gegenverkehr_gdw] at *; exact h'.imp (by omega) id
    | einbahnLinks => rw [einbahn_gdw] at *; exact h'.imp (by omega) id
    | andere => simp [zuWenigRestbreite] at h'

/-- **Satz (Subsidiarität, breiteres Fahrzeug rechts; VwGH 93/02/0042):** Ist das Parken links neben einem rechts zulässigen Fahrzeug der Breite `b` verboten, dann auch neben jedem breiteren. -/
theorem links_breiteres_fahrzeug (e : EinbahnLinks) (b b' : Nat) (h : b ≤ b') (h' : parkenLinksZuWenig { e with rechtsZulaessigCm := some b } = ja) :
    parkenLinksZuWenig { e with rechtsZulaessigCm := some b' } = ja :=
  restbreite_monoton .einbahnLinks e.geraderVerlauf _ _ e.restbreiteReicht (Nat.sub_le_sub_left h (e.fahrbahnCm - e.eigenesCm)) h'

/-- **Satz (schon allein zu eng):** Steht das Verbot fest, obwohl unbekannt ist, was rechts stehen darf, so gilt es für jede Breite rechts. Ist die Breite rechts unbekannt, kommt nie `nein` heraus (zweiter Teil). -/
theorem links_schon_allein_zu_eng (e : EinbahnLinks) :
    (parkenLinksZuWenig { e with rechtsZulaessigCm := none } = ja → ∀ b, parkenLinksZuWenig { e with rechtsZulaessigCm := some b } = ja) ∧
    parkenLinksZuWenig { e with rechtsZulaessigCm := none } ≠ nein := by
  obtain ⟨f, o, _, g, w⟩ := e
  cases g with
  | false => simp [parkenLinksZuWenig, zuWenigRestbreite]
  | true =>
    simp only [parkenLinksZuWenig]
    refine ⟨fun h b => ?_, fun h => ?_⟩
    · rw [einbahn_gdw] at *
      rcases h with h | h
      · left; omega
      · cases h
    · rw [einbahn_nein_gdw] at h; cases h.2

/-- **Satz (nicht gerader Verlauf):** Für jede Restbreite und jede Wertung bleiben lit d und lit e offen (die Rechtssätze geben für Kurven nichts her); für die rechte Seite einer
    Einbahnstraße (`andere`) gilt der Satz nicht, dort siehe `andere_nie`. -/
theorem kurvig_offen (f : Fahrbahn) (h : f ≠ .andere) (r : Nat) (w : Wertung) : zuWenigRestbreite f false r w = offen := by
  cases f <;> simp_all [zuWenigRestbreite]

/-- **Satz (rechte Seite einer Einbahnstraße):** Für jeden Verlauf und jede Restbreite treffen lit d und lit e nicht zu (`nein`, auch nicht `offen`). -/
theorem andere_nie (g : Bool) (r : Nat) (w : Wertung) : zuWenigRestbreite .andere g r w = nein := rfl

/-- **Satz (Gegenverkehr in der Prüfung, Parken gegen Halten):** Bei geradem Verlauf, nur lit d in Frage und ohne anderslautendes Zeichen (Abs 2): Parken ist nach Abs 3 lit d genau dann verboten, wenn die Restbreite unter 500 cm liegt oder nach der Wertung nicht reicht; kein
    Verbot der Abs 1 und 3 gilt genau ab 500 cm mit bejahter Wertung. **Halten** trifft lit d nie (Abs 3 verbietet nur das Parken), für jede Restbreite. -/
theorem gegenverkehr_pruefe (r : Nat) (w : Wertung) (l : Lage) (hauto : l.autobahnOderAutostrasse = false) (hs : ∀ x, x ≠ .abs3d → l.trifft x = nein)
    (hz : l.zeichenAnders .abs3d = nein) (ht : l.trifft .abs3d = zuWenigRestbreite .gegenverkehr true r w) :
    (pruefe .parken l = .verboten .abs3d ↔ r < 500 ∨ w = nein) ∧ (pruefe .parken l = .keinVerbotNachAbs1Und3 ↔ 500 ≤ r ∧ w = ja) ∧
    pruefe .halten l = .keinVerbotNachAbs1Und3 := by
  have hw : verbotWirkt .parken l .abs3d = zuWenigRestbreite .gegenverkehr true r w := by
    simp only [verbotWirkt, Verbot.zeichenAusnahmefaehig, ausnahmeKurz, ht, hz]
    cases zuWenigRestbreite .gegenverkehr true r w <;> rfl
  refine ⟨?_, ?_, ?_⟩
  · rw [pruefe_nur .parken l .abs3d (by decide) hauto hs, hw, ← gegenverkehr_gdw]
    cases zuWenigRestbreite .gegenverkehr true r w <;> simp [ergebnisAus]
  · rw [pruefe_nur .parken l .abs3d (by decide) hauto hs, hw, ← gegenverkehr_nein_gdw]
    cases zuWenigRestbreite .gegenverkehr true r w <;> simp [ergebnisAus]
  · have hn : ∀ v ∈ verbote1, verbotWirkt .halten l v = nein := by
      intro v hv
      have : v ≠ .abs3d := by intro h; subst h; revert hv; decide
      unfold verbotWirkt
      rw [hs v this]
      split <;> simp [und]
    have he : erstesJa .halten l verbote1 = none := by
      cases h : erstesJa .halten l verbote1 with
      | none => rfl
      | some v => have h := erstesJa_mem _ _ _ _ h; rw [hn v h.1] at h; cases h.2
    simp [pruefe, hauto, verboteFuer, pruefeListe, he, (alleNein_iff .halten l verbote1).2 hn]

/-! ## § 23 Abs 1 Satz 2 bis 4: Hineinragen -/

/-- **Satz (Radverkehr):** Das Hineinragen in Flächen des Fahrradverkehrs ist für jede Wertung, jede Ladedauer und jeden Querschnitt nicht ausgenommen (`nein`). -/
theorem rad_nie (g : Wertung) (s : Option Nat) (c : Nat) : hineinragenErlaubt .fahrrad g s c = nein := by
  simp [hineinragenErlaubt]

/-- **Satz (Mindestquerschnitt „in jedem Fall“):** Unter 150 cm freibleibendem Querschnitt ist das Hineinragen in Fußgängerflächen nie ausgenommen, auch nicht
    geringfügig und nicht bei kurzer Ladetätigkeit. -/
theorem fuss_unter (g : Wertung) (s : Option Nat) (q : Nat) (h : q < 150) : hineinragenErlaubt .fussgaenger g s q = nein := by
  simp [hineinragenErlaubt, h]

/-- **Satz (kein weiterer Einfluss des Querschnitts):** Ab 150 cm hängt das Ergebnis nur noch von der Ausnahme ab, nicht vom Querschnitt. -/
theorem fuss_quer_egal (g : Wertung) (s : Option Nat) (q q' : Nat) (h : 150 ≤ q) (h' : 150 ≤ q') :
    hineinragenErlaubt .fussgaenger g s q = hineinragenErlaubt .fussgaenger g s q' := by
  have a : ¬ q < 150 := by omega
  have b : ¬ q' < 150 := by omega
  simp [hineinragenErlaubt, a, b]

/-- **Satz (Ausnahme sicher erfüllt):** Auf Fußgängerflächen ist das Hineinragen ausgenommen (`ja`) genau dann, wenn der Querschnitt mindestens 150 cm beträgt und das
    Hineinragen geringfügig ist oder eine Ladetätigkeit von höchstens 600 Sekunden vorliegt. -/
theorem fuss_ja_gdw (g : Wertung) (s : Option Nat) (q : Nat) :
    hineinragenErlaubt .fussgaenger g s q = ja ↔ 150 ≤ q ∧ (g = ja ∨ ∃ t, s = some t ∧ t ≤ 600) := by
  unfold hineinragenErlaubt
  by_cases h : q < 150
  · simp [h]; omega
  · have h' : 150 ≤ q := by omega
    simp only [h, ↓reduceIte]
    cases g <;> rcases s with _ | t <;> simp [oder, ofBool, h'] <;> by_cases ht : t ≤ 600 <;> simp [ht]

/-! ## § 8 Abs 4, § 23 Abs 2 Satz 4: Gehsteig -/

/-- **Satz (3 500 kg, jedes Gewicht):** Sieht eine Bodenmarkierung das Aufstellen vor, ist es nach der Lesart des Moduls genau bis 3 500 kg zulässig
    (§ 23 Abs 2 Satz 4: „nicht mehr als 3 500 kg“). -/
theorem gehsteig_gewicht (kg : Nat) : gehsteigAufstellen ja kg = .zulaessigNachAbs2Satz4 ↔ kg ≤ 3500 := by
  unfold gehsteigAufstellen; split <;> simp_all <;> omega

/-- **Satz (3 500 kg, Gegenseite):** Mit Bodenmarkierung ist es genau über 3 500 kg verboten. -/
theorem gehsteig_verbot_gewicht (kg : Nat) : gehsteigAufstellen ja kg = .verbotenGewicht ↔ 3500 < kg := by
  unfold gehsteigAufstellen; split <;> simp_all <;> omega

/-- **Satz (ohne Bodenmarkierung):** Für jedes Gewicht verboten nach § 8 Abs 4. -/
theorem gehsteig_ohne (kg : Nat) : gehsteigAufstellen nein kg = .verbotenAbs8Abs4 := by simp [gehsteigAufstellen]

/-- **Satz (offene Markierung):** Für jedes Gewicht bleibt das Ergebnis offen. -/
theorem gehsteig_offen (kg : Nat) : gehsteigAufstellen offen kg = .offen := by simp [gehsteigAufstellen]

/-! ## § 24 Abs 2: Zeichen und Bodenmarkierungen -/

/-- **Satz (Abs 2, für jedes Verbot):** Ein Straßenverkehrszeichen oder eine Bodenmarkierung kann ein Verbot nur aufheben, wenn es in Abs 1 lit b bis n oder Abs 3 lit d steht (§ 24 Abs 2: „Die in Abs. 1 lit. b bis n und
    Abs. 3 lit. d angeführten Verbote gelten nicht, wenn sich aus Straßenverkehrszeichen oder Bodenmarkierungen etwas anderes ergibt.“). Entfaltung der Definition `Verbot.zeichenAusnahmefaehig` für alle 25 Verbote (ausgewiesen). -/
theorem zeichen_ausnahme_gdw (v : Verbot) :
    v.zeichenAusnahmefaehig = true ↔
      (v = .abs1b ∨ v = .abs1c ∨ v = .abs1d ∨ v = .abs1e ∨ v = .abs1f ∨ v = .abs1g ∨ v = .abs1h ∨ v = .abs1i ∨ v = .abs1j ∨
        v = .abs1k ∨ v = .abs1l ∨ v = .abs1m ∨ v = .abs1n ∨ v = .abs3d) := by
  cases v <;> decide

/-- **Satz (Abs 2 hebt auf):** Ergibt ein Zeichen oder eine Bodenmarkierung etwas anderes, sagt `pruefe` nie „verboten“ nach einem der Verbote des Abs 1 lit b bis n und Abs 3 lit d, für Halten und Parken und jede Lage. -/
theorem zeichen_hebt_auf (a : Art) (l : Lage) (v : Verbot) (hv : v.zeichenAusnahmefaehig = true) (h : l.zeichenAnders v = ja) : pruefe a l ≠ .verboten v := by
  intro hp
  have := (verboten_nur_ohne_ausnahme a l v hp).2.1 hv
  rw [h] at this; cases this

/-- **Satz (Abs 2, offen):** Ist nicht entschieden, ob ein Zeichen etwas anderes ergibt, sagt `pruefe` ebenfalls nie „verboten“ nach diesem Verbot. -/
theorem zeichen_offen_nie_verboten (a : Art) (l : Lage) (v : Verbot) (hv : v.zeichenAusnahmefaehig = true) (h : l.zeichenAnders v = offen) : pruefe a l ≠ .verboten v := by
  intro hp
  have := (verboten_nur_ohne_ausnahme a l v hp).2.1 hv
  rw [h] at this; cases this

/-- Beispiele zu `zeichen_ausnahme_gdw` in der Prüfung: Ordnet ein Zeichen etwas anderes an, entfällt das Verbot nach Abs 1 lit c und Abs 3 lit d (kein Verbot der Abs 1 und 3), nicht aber das nach Abs 1 lit o,
    Abs 3 lit b (vor einer Einfahrt) und Abs 3 lit e (linke Seite einer Einbahnstraße). -/
theorem zeichen_abs2_beispiele :
    pruefe .parken { lageNur .abs1c ja with zeichenAnders := fun x => if x = .abs1c then ja else nein } = .keinVerbotNachAbs1Und3 ∧
    pruefe .parken { lageNur .abs3d ja with zeichenAnders := fun x => if x = .abs3d then ja else nein } = .keinVerbotNachAbs1Und3 ∧
    pruefe .parken { lageNur .abs1o ja with zeichenAnders := fun x => if x = .abs1o then ja else nein } = .verboten .abs1o ∧
    pruefe .parken { lageNur .abs3b ja with zeichenAnders := fun x => if x = .abs3b then ja else nein } = .verboten .abs3b ∧
    pruefe .parken { lageNur .abs3e ja with zeichenAnders := fun x => if x = .abs3e then ja else nein } = .verboten .abs3e := by
  decide

/-! ## Beispiele mit Zahlen -/

/-- Beispiele zu den Sätzen: Ein Pkw steht 20 Minuten (1200 Sekunden) ohne Ladetätigkeit (parkt), 10 Minuten (hält), 20 Minuten beim Ausladen (hält);
    4,99 m, 5 m und 5,01 m vor dem Schutzweg; 4,99 m und 5 m von der Kreuzung; 14,99 m, 15 m, 15,01 m von der Haltestellentafel; Restbreite 4,60 m, 5,10 m
    (Gegenverkehr) und 2,40 m, 2,60 m, 3,00 m (Einbahnstraße links; über der Grenze je nach Wertung); Querschnitt 1,45 m und 1,60 m; Gewicht 3 501 kg. -/
theorem beispiele_allaussagen :
    art nein 1200 false = .parken ∧ art nein 600 false = .halten ∧ art nein 1200 true = .halten ∧
    pruefe .halten (lageNur .abs1d (kreuzungsBereich 499)) = .verboten .abs1d ∧
    pruefe .halten (lageNur .abs1d (kreuzungsBereich 500)) = .keinVerbotNachAbs1Und3 ∧
    pruefe .halten (lageNur .abs1c (schutzwegBereich (some 499) false)) = .verboten .abs1c ∧
    pruefe .halten (lageNur .abs1c (schutzwegBereich (some 500) false)) = .offen ∧
    pruefe .halten (lageNur .abs1c (schutzwegBereich (some 501) false)) = .keinVerbotNachAbs1Und3 ∧
    haltestellenBereich 1499 true = ja ∧ haltestellenBereich 1500 true = offen ∧ haltestellenBereich 1501 true = nein ∧
    zuWenigRestbreite .gegenverkehr true 460 ja = ja ∧
    zuWenigRestbreite .gegenverkehr true 510 ja = nein ∧ zuWenigRestbreite .gegenverkehr true 510 offen = offen ∧
    zuWenigRestbreite .einbahnLinks true 240 ja = ja ∧
    zuWenigRestbreite .einbahnLinks true 260 ja = ja ∧ zuWenigRestbreite .einbahnLinks true 300 ja = nein ∧
    zuWenigRestbreite .gegenverkehr false 700 ja = offen ∧
    hineinragenErlaubt .fussgaenger ja none 145 = nein ∧ hineinragenErlaubt .fussgaenger ja none 160 = ja ∧
    hineinragenErlaubt .fussgaenger ja none 400 = ja ∧
    gehsteigAufstellen ja 3501 = .verbotenGewicht ∧ gehsteigAufstellen ja 3500 = .zulaessigNachAbs2Satz4 ∧
    gehsteigAufstellen nein 100 = .verbotenAbs8Abs4 ∧ gehsteigAufstellen offen 100 = .offen ∧
    art ja 1200 false = .anhalten ∧ schutzwegBereich (some 100) true = nein ∧ schutzwegBereich (some 0) true = ja ∧
    haltestellenBereich 100 false = nein ∧ hineinragenErlaubt .fahrrad ja none 400 = nein ∧
    zuWenigRestbreite .einbahnLinks true 300 offen = offen ∧
    zuWenigRestbreite .andere true 100 offen = nein ∧
    pruefe .halten (lageNur .abs3d (zuWenigRestbreite .gegenverkehr true 460 ja)) = .keinVerbotNachAbs1Und3 ∧
    pruefe .parken (lageNur .abs3d (zuWenigRestbreite .gegenverkehr true 460 ja)) = .verboten .abs3d ∧
    pruefe .halten (lageNur .abs1e (haltestellenBereich 1499 true)) = .verboten .abs1e ∧
    pruefe .halten (lageNur .abs1e (haltestellenBereich 1500 true)) = .offen ∧
    pruefe .halten (lageNur .abs1e (haltestellenBereich 1501 true)) = .keinVerbotNachAbs1Und3 ∧
    pruefe .parken (lageNur .abs3d (zuWenigRestbreite .gegenverkehr true 500 ja)) = .keinVerbotNachAbs1Und3 := by
  decide

end AustrianLawLean.StVO.HaltenParken
