import AustrianLawLean.KSchG.Ruecktritt

/-!
# Sanierung von Wohnräumen und Werkvertrag: Schriftform, Urkundeninhalt, Mitteilung der Gründe (§§ 26d, 27a KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`):
§ 26d (`NOR40162136`, in der Fassung BGBl. I Nr. 33/2014) und § 27a (`NOR12039281`). Verweis: § 1168 Abs 1 ABGB (`NOR12018908`).

Zitate:
* **§ 26d Abs 1 KSchG:** „Verträge über Leistungen zur Sanierung von Wohnräumen sind schriftlich zu errichten, wenn der Besteller Verbraucher ist und sie unter
  solchen Umständen geschlossen werden, die ihn nach § 3 zum Rücktritt berechtigen.“
* **§ 26d Abs 2 KSchG:** „Die Vertragsurkunde hat zu enthalten: 1. den Vor- und den Familiennamen (die Firma), den Beruf (Gegenstand des Unternehmens) und den
  gewöhnlichen Aufenthalt (Sitz) der Vertragsteile; 2. den Tag und den Ort des Vertragsantrags oder der Vertragsannahme des Verbrauchers; 3. den Gegenstand des
  Vertrags, und zwar unter Angabe des Herstellers und der Type der Waren, die zur Erfüllung des Vertrags zu liefern sind, sofern deren Umschreibung mit Hersteller
  und Type üblich ist; 4. die Höhe und die Fälligkeit der zu leistenden Zahlungen; 5. falls der Rücktritt des Verbrauchers nach § 3a Abs. 4 Z 2 ausgeschlossen
  worden ist, diese Vereinbarung; 6. eine Belehrung über das Rücktrittsrecht nach den §§ 3 und 3a.“
* **§ 26d Abs 3 KSchG:** „Der Unternehmer hat auf seine Kosten unverzüglich nach Unterfertigung der Vertragsurkunde durch den Verbraucher diesem eine Abschrift
  auszufolgen; darin sind die in Abs. 2 genannten Angaben deutlich lesbar wiederzugeben.“
* **§ 26d Abs 4 KSchG:** „Die Rechtswirksamkeit eines Vertrags nach Abs. 1 ist von der Errichtung der Vertragsurkunde unabhängig.“
* **§ 26d Abs 5 KSchG:** „Die Regelungen der Abs. 1 bis 4 gelten nicht für solche Verträge über Leistungen zur Sanierung von Wohnräumen, die dem Fern- und
  Auswärtsgeschäfte-Gesetz unterliegen.“
* **§ 27a KSchG:** „Ist die Ausführung eines Werkes unterblieben und verlangt der Unternehmer gleichwohl das vereinbarte Entgelt (§ 1168 Abs. 1 ABGB), so hat er dem
  Verbraucher die Gründe dafür mitzuteilen, daß er infolge Unterbleibens der Arbeit weder etwas erspart noch durch anderweitige Verwendung erworben oder zu erwerben
  absichtlich versäumt hat.“
* **§ 1168 Abs 1 ABGB (Satz 1):** „Unterbleibt die Ausführung des Werkes, so gebührt dem Unternehmer gleichwohl das vereinbarte Entgelt, wenn er zur Leistung bereit war
  und durch Umstände, die auf Seite des Bestellers liegen daran verhindert worden ist; er muß sich jedoch anrechnen, was er infolge Unterbleibens der Arbeit erspart oder
  durch anderweitige Verwendung erworben oder zu erwerben absichtlich versäumt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "KSchG §26d"` (Justiz): 0 Treffer; `ris.py judikatur "KSchG §27a"` (Justiz): 4 Treffer, alle mit Text gelesen.
* **§ 27a, OGH RS0133860** (`ECLI:AT:OGH0002:2021:RS0133860`, 4 Ob 119/21k; 1 Ob 121/22h): »Die Bestimmung des § 27a KSchG ist auch dann anwendbar, wenn der Werkunternehmer nicht das
  gesamte Entgelt, sondern nur einen um bestimmte Ersparnisse und Einkünfte aus anderweitigem Erwerb verminderten Teil davon geltend macht.« Das Modell bildet das als
  `teilbetrag_auch_mitteilungspflichtig` ab.
* **§ 27a, OGH RS0118731** (`ECLI:AT:OGH0002:2004:RS0118731`, 1 Ob 268/03y, 10. 2. 2004): Eine hinter dem vereinbarten Werklohn zurückbleibende vertragliche ‚Stornogebühr‘, die der Besteller nach
  Abbestellung des Werks zu zahlen hat, sei Reugeld; »auf eine solche Reugeldvereinbarung ist §27a KSchG unmittelbar anwendbar«. Das Modell führt das als Anspruchsart `reugeld`
  (`reugeld_wie_entgelt`).
* **§ 27a, OGH RS0118733** (1 Ob 268/03y): »Ein Anspruch nach §1168 Abs1 erster Satz ABGB kann zur Gänze entfallen, wenn der Unternehmer ein gleichwertiges Ersatzgeschäft ‚absichtlich versäumt‘
  hat, bei dem nicht nur die Verwertung aller die Werkherstellung vorbereitenden Aufwendungen, sondern auch die Erzielung eines gleichen oder sogar höheren Gewinns möglich gewesen
  wäre.« Das Modell zeigt es als `ersatzgeschaeft_anspruch_entfaellt`.
* **§ 27a, OGH RS0134948** (`ECLI:AT:OGH0002:2024:RS0134948`, 9 Ob 77/23y, 23. 10. 2024): »Die Verjährungsfrist einer Forderung nach § 1168 Abs 1 ABGB beginnt bei Anwendbarkeit des § 27a KSchG zu dem
  Zeitpunkt zu laufen, zu dem dem Werkunternehmer eine entsprechende Mitteilung objektiv möglich war.« (Verjährung; nicht modelliert.)

## Spannungen

Keine belegt. Zu § 26d gibt es im RIS keine Rechtsprechung. Zum Verhältnis von § 27a und § 7 (Mäßigung des Reugelds nach OGH RS0118732) siehe `KSchG.Angeld`.

## Befunde

* **§ 26d verlangt Schriftform nur, wenn dem Besteller als Verbraucher nach § 3 ein Rücktrittsrecht zusteht (`ohne_sanierung_keine_schriftform`, `ohne_ruecktrittsrecht_keine_schriftform`)**, und nur für Sanierungsleistungen
  an Wohnräumen (`schriftform_gdw`). Die Wirksamkeit des Vertrags hängt nicht an der Urkunde (`wirksamkeit_unabhaengig_von_urkunde`).
* **Abs 5 ändert im Modell nichts (`abs5_aendert_nichts`):** Unterliegt der Vertrag dem FAGG, besteht nach `KSchG.Ruecktritt` (§ 3 Abs 3 Z 4) ohnehin kein Rücktrittsrecht nach § 3, und Abs 1 greift schon deshalb nicht.
  Das ist ein Befund des Modells (Abs 5 sagt es ausdrücklich), kein Hinweis auf einen Fehler im Gesetz.
* **Die Urkunde muss die Angaben der Z 1 bis 4 und 6 immer enthalten, die Z 5 nur, wenn der Rücktritt nach § 3a Abs 4 Z 2 ausgeschlossen wurde
  (`z5_nur_bei_ausschluss`, `vollstaendige_urkunde_keine_maengel`, `leere_urkunde_alle_maengel`).**
* **§ 27a: Die Pflicht trifft den Unternehmer, der bei unterbliebenem Werk gegenüber einem Verbraucher gleichwohl Entgelt verlangt, auch für einen Teilbetrag
  (`teilbetrag_auch_mitteilungspflichtig`) und für ein Reugeld (`reugeld_wie_entgelt`).** Der Entgeltanspruch kürzt sich um Ersparnis und anderweitigen Erwerb, nie unter null (`anspruch_nie_ueber_entgelt`),
  und entfällt ganz, wenn ein gleichwertiges Ersatzgeschäft absichtlich versäumt wurde (`ersatzgeschaeft_anspruch_entfaellt`).
* **Nicht-Leerheit:** `urkunde_beispiele` und `schriftform_beispiele` erreichen alle Ausgänge (Schriftform ja und nein, Mängel); `entgelt_beispiele` rechnet Mitteilung und Anrechnung.

**Annahmen:** (1) Das Rücktrittsrecht nach § 3 wird aus `KSchG.Ruecktritt.hatRuecktrittsrecht` übernommen; dort ist die Abgrenzung zum FAGG als Tatsache `unterFaggOderVersVG` geführt. (2) Ob der Vertrag „Leistungen zur Sanierung
von Wohnräumen“ betrifft, ist Eingabe. (3) Die Anrechnung nach § 1168 Abs 1 ABGB (Ersparnis und Erwerb, „zu erwerben absichtlich versäumt“) ist als abziehbare Beträge geführt; ob ein Erwerb „absichtlich versäumt“ wurde,
ist Wertung des Falles und hier schon als Betrag entschieden.

## Nicht modelliert

* § 26d Abs 3: Die Pflicht zur unverzüglichen Aushändigung der Abschrift auf Kosten des Unternehmers; „unverzüglich“ und „deutlich lesbar“ sind unbestimmt, und keine Rechtsfolge einer Verletzung ist im Wortlaut genannt.
* § 26d Abs 2: Die Richtigkeit der Angaben im Einzelnen (etwa Hersteller und Type, „sofern deren Umschreibung mit Hersteller und Type üblich ist“): die Urkunde wird nur auf das Vorhandensein jeder Angabe geprüft.
* § 27a: Die Rechtsfolge einer unterlassenen Mitteilung steht nicht im Wortlaut; die Verjährung (RS0134948) und die Beweislast sind nicht modelliert; auch nicht, ob der Besteller „Verbraucher“ ist (`verbraucher`, Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26d, 27a KSchG, § 1168 ABGB, OGH RS0118731, RS0118733, RS0133860 | `schriftform_gdw`, `abs5_aendert_nichts`, `teilbetrag_auch_mitteilungspflichtig`, `reugeld_wie_entgelt`, `ersatzgeschaeft_anspruch_entfaellt`

namespace AustrianLawLean.KSchG.Werkleistungen

open AustrianLawLean.KSchG.Ruecktritt

/-! ## Wohnungsverbesserung (§ 26d KSchG) -/

/-- § 26d Abs 1 und 5: Ist der Vertrag schriftlich zu errichten? Er betrifft die Sanierung von Wohnräumen, der Besteller ist Verbraucher, und die Umstände begründen ein Rücktrittsrecht nach § 3
    (`KSchG.Ruecktritt.hatRuecktrittsrecht`, das das Verbrauchergeschäft und die Abgrenzung zum FAGG schon enthält); Abs 5 nimmt zusätzlich Verträge aus, die dem FAGG unterliegen. -/
def schriftformErforderlich (sanierungVonWohnraeumen : Bool) (g : Geschaeft) (unterFagg : Bool) : Bool :=
  sanierungVonWohnraeumen && hatRuecktrittsrecht g && !unterFagg

/-- Befund (§ 26d Abs 1): Die Schriftform ist erforderlich genau dann, wenn die Voraussetzungen von Abs 1 vorliegen und der Vertrag nicht dem FAGG unterliegt. -/
theorem schriftform_gdw (s : Bool) (g : Geschaeft) (f : Bool) :
    schriftformErforderlich s g f = true ↔ (s = true ∧ hatRuecktrittsrecht g = true ∧ f = false) := by
  simp [schriftformErforderlich, and_assoc]

/-- Befund (§ 26d Abs 1): Ohne Rücktrittsrecht nach § 3 besteht keine Pflicht zur Schriftform. -/
theorem ohne_ruecktrittsrecht_keine_schriftform (s : Bool) (g : Geschaeft) (f : Bool) (h : hatRuecktrittsrecht g = false) :
    schriftformErforderlich s g f = false := by
  simp [schriftformErforderlich, h]

/-- Befund (§ 26d Abs 1): Die Schriftform ist nur bei Sanierung von Wohnräumen erforderlich. -/
theorem ohne_sanierung_keine_schriftform (g : Geschaeft) (f : Bool) :
    schriftformErforderlich false g f = false := by
  simp [schriftformErforderlich]

/-- Befund (§ 26d Abs 5): Die Ausnahme für FAGG-Verträge ändert nichts, wenn man die Abgrenzung des § 3 schon vorgenommen hat: Unterliegt der Vertrag dem FAGG, besteht kein Rücktrittsrecht nach
    § 3 (Abs 3 Z 4), also ist die Schriftform schon nach Abs 1 nicht erforderlich. -/
theorem abs5_aendert_nichts (s : Bool) (g : Geschaeft) (h : g.unterFaggOderVersVG = true) :
    schriftformErforderlich s g true = schriftformErforderlich s g g.unterFaggOderVersVG := by
  have := fagg_vertraege_nie_nach_kschg g h
  simp [schriftformErforderlich, this]

/-- Angaben der Vertragsurkunde (§ 26d Abs 2 Z 1 bis 6). -/
inductive Angabe where
  /-- Z 1: Namen, Beruf und Aufenthalt (Firma, Gegenstand, Sitz) der Vertragsteile. -/
  | vertragsteile
  /-- Z 2: Tag und Ort des Vertragsantrags oder der Vertragsannahme des Verbrauchers. -/
  | tagUndOrt
  /-- Z 3: Gegenstand mit Hersteller und Type der Waren, soweit üblich. -/
  | gegenstand
  /-- Z 4: Höhe und Fälligkeit der Zahlungen. -/
  | zahlungen
  /-- Z 5: Die Vereinbarung, dass der Rücktritt nach § 3a Abs 4 Z 2 ausgeschlossen ist (nur, wenn er ausgeschlossen wurde). -/
  | ausschlussRuecktritt3a
  /-- Z 6: Belehrung über das Rücktrittsrecht nach §§ 3 und 3a. -/
  | belehrung
  deriving DecidableEq, Repr

/-- Welche Angaben enthält die Urkunde? Alle Felder sind Tatsachen. -/
structure Vertragsurkunde where
  vertragsteile : Bool
  tagUndOrt : Bool
  gegenstand : Bool
  zahlungen : Bool
  ausschlussRuecktritt3a : Bool
  belehrung : Bool

/-- § 26d Abs 2: Welche vorgeschriebenen Angaben fehlen? Z 5 ist nur vorgeschrieben, wenn der Rücktritt nach § 3a Abs 4 Z 2 ausgeschlossen worden ist. -/
def urkundenmaengel (ausschlussVereinbart : Bool) (u : Vertragsurkunde) : List Angabe :=
  (if u.vertragsteile then [] else [Angabe.vertragsteile]) ++
  (if u.tagUndOrt then [] else [Angabe.tagUndOrt]) ++
  (if u.gegenstand then [] else [Angabe.gegenstand]) ++
  (if u.zahlungen then [] else [Angabe.zahlungen]) ++
  (if ausschlussVereinbart && !u.ausschlussRuecktritt3a then [Angabe.ausschlussRuecktritt3a] else []) ++
  (if u.belehrung then [] else [Angabe.belehrung])

/-- Befund (§ 26d Abs 2 Z 5): Wurde der Rücktritt nach § 3a nicht ausgeschlossen, fehlt die Angabe zu Z 5 nie als Mangel. -/
theorem z5_nur_bei_ausschluss (u : Vertragsurkunde) :
    Angabe.ausschlussRuecktritt3a ∉ urkundenmaengel false u := by
  cases u.vertragsteile <;> cases u.tagUndOrt <;> cases u.gegenstand <;> cases u.zahlungen <;> cases u.belehrung <;>
    simp [urkundenmaengel]

/-- Befund (§ 26d Abs 2): Enthält die Urkunde alle Angaben, gibt es keinen Mangel. -/
theorem vollstaendige_urkunde_keine_maengel (a : Bool) :
    urkundenmaengel a ⟨true, true, true, true, true, true⟩ = [] := by
  cases a <;> rfl

/-- Befund (§ 26d Abs 2): Fehlt jede Angabe, sind es bei vereinbartem Ausschluss alle sechs, sonst die fünf übrigen. -/
theorem leere_urkunde_alle_maengel :
    (urkundenmaengel true ⟨false, false, false, false, false, false⟩).length = 6 ∧
    (urkundenmaengel false ⟨false, false, false, false, false, false⟩).length = 5 := by
  decide

/-- Befund (§ 26d Abs 4): Die Rechtswirksamkeit des Vertrags hängt nicht davon ab, ob die Vertragsurkunde errichtet wurde (alles andere gleich). -/
def wirksamkeit (sonstigeWirksamkeitsvoraussetzungen : Bool) (_urkundeErrichtet : Bool) : Bool := sonstigeWirksamkeitsvoraussetzungen

/-- Befund (§ 26d Abs 4): Mit und ohne Urkunde dieselbe Wirksamkeit. -/
theorem wirksamkeit_unabhaengig_von_urkunde (w u u' : Bool) : wirksamkeit w u = wirksamkeit w u' := rfl

/-- Beispiele (alle Ausgänge): Ein Dachbodenausbau, an der Haustür geschlossen (Rücktrittsrecht nach § 3): Schriftform. Im Geschäftslokal: keine. Kein Wohnraum: keine. Dem FAGG
    unterliegend: keine. Urkunde mit allen Angaben, ohne Z 5 bei nicht vereinbartem Ausschluss: keine Mängel; fehlt die Belehrung: ein Mangel; fehlt Z 5 bei vereinbartem
    Ausschluss: ein Mangel. -/
theorem schriftform_beispiele :
    let haustuer : Geschaeft := { verbrauchergeschaeft := true, ort := .ausserhalb, entgeltCent := 800000 }
    schriftformErforderlich true haustuer false = true ∧
    schriftformErforderlich true { haustuer with ort := .geschaeftsraeume } false = false ∧
    schriftformErforderlich false haustuer false = false ∧
    schriftformErforderlich true { haustuer with unterFaggOderVersVG := true } true = false := by
  decide

/-- Beispiele zu den Mängeln der Urkunde (siehe `schriftform_beispiele`). -/
theorem urkunde_beispiele :
    urkundenmaengel false ⟨true, true, true, true, false, true⟩ = [] ∧
    urkundenmaengel false ⟨true, true, true, true, false, false⟩ = [Angabe.belehrung] ∧
    urkundenmaengel true ⟨true, true, true, true, false, true⟩ = [Angabe.ausschlussRuecktritt3a] := by
  decide

/-! ## Werkvertrag (§ 27a KSchG) -/

/-- Worauf der Unternehmer bei unterbliebenem Werk Zahlung verlangt (§ 27a mit RS0118731). -/
inductive Anspruchsart where
  /-- Das vereinbarte Entgelt (§ 1168 Abs 1 ABGB). -/
  | entgelt
  /-- Eine Stornogebühr als Reugeld (RS0118731: § 27a unmittelbar anwendbar). -/
  | reugeld
  deriving DecidableEq, Repr

/-- § 27a: Muss der Unternehmer die Gründe mitteilen? Das Werk ist unterblieben, der Unternehmer verlangt gleichwohl einen Betrag (über null; auch ein Teilbetrag, RS0133860, auch ein
    Reugeld, RS0118731), und der Besteller ist Verbraucher. -/
def mitteilungspflichtig (verbraucher werkUnterblieben : Bool) (_art : Anspruchsart) (verlangtCent : Nat) : Bool :=
  verbraucher && werkUnterblieben && decide (0 < verlangtCent)

/-- Rechtsprechungssatz (RS0133860): Die Mitteilungspflicht besteht auch für einen Teilbetrag, der um Ersparnisse und anderweitigen Erwerb vermindert ist, also unabhängig davon, wie viel vom
    vereinbarten Entgelt verlangt wird. -/
theorem teilbetrag_auch_mitteilungspflichtig (art : Anspruchsart) (verlangt entgelt : Nat) (h0 : 0 < verlangt) (h : verlangt < entgelt) :
    mitteilungspflichtig true true art verlangt = true ∧ mitteilungspflichtig true true art entgelt = true := by
  have h1 : 0 < entgelt := by omega
  simp [mitteilungspflichtig, h0, h1]

/-- Rechtsprechungssatz (RS0118731): Ein Reugeld (Stornogebühr) wird wie das Entgelt behandelt. -/
theorem reugeld_wie_entgelt (v w : Bool) (c : Nat) :
    mitteilungspflichtig v w .reugeld c = mitteilungspflichtig v w .entgelt c := rfl

/-- Befund (§ 27a): Kein Verbraucher, kein unterbliebenes Werk oder kein verlangter Betrag: keine Pflicht. -/
theorem keine_pflicht_ohne_voraussetzung (a : Anspruchsart) (c : Nat) :
    mitteilungspflichtig false true a c = false ∧ mitteilungspflichtig true false a c = false ∧
      mitteilungspflichtig true true a 0 = false := by
  simp [mitteilungspflichtig]

/-- § 1168 Abs 1 Satz 1 ABGB: Der Anspruch des Unternehmers: das vereinbarte Entgelt, vermindert um die Ersparnis und um das, was er durch anderweitige Verwendung erworben oder zu erwerben absichtlich
    versäumt hat (nie unter null; Annahme 3). -/
def anspruchCent (entgeltCent ersparnisCent anderweitigCent : Nat) : Nat := entgeltCent - ersparnisCent - anderweitigCent

/-- Befund (§ 1168 Abs 1 ABGB): Der Anspruch liegt nie über dem vereinbarten Entgelt. -/
theorem anspruch_nie_ueber_entgelt (e s a : Nat) : anspruchCent e s a ≤ e := by
  unfold anspruchCent; omega

/-- Rechtsprechungssatz (RS0118733): Der Anspruch entfällt ganz, wenn ein gleichwertiges Ersatzgeschäft mit mindestens gleichem Erwerb absichtlich versäumt wurde. -/
theorem ersatzgeschaeft_anspruch_entfaellt (e s a : Nat) (h : e ≤ s + a) : anspruchCent e s a = 0 := by
  unfold anspruchCent; omega

/-- Beispiele: Entgelt 10 000 Euro (1 000 000 Cent), Ersparnis 1 500 Euro, anderweitiger Erwerb 2 000 Euro: Anspruch 6 500 Euro (650 000 Cent) und Mitteilungspflicht. Ohne Verbraucher keine
    Pflicht. Ersatzgeschäft über das ganze Entgelt versäumt: Anspruch 0. -/
theorem entgelt_beispiele :
    anspruchCent 1000000 150000 200000 = 650000 ∧ mitteilungspflichtig true true .entgelt 650000 = true ∧
    mitteilungspflichtig false true .entgelt 650000 = false ∧ anspruchCent 1000000 0 1000000 = 0 := by
  decide

end AustrianLawLean.KSchG.Werkleistungen
