import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.VwGVG.AllgemeineBestimmungen

/-!
# Inhalt und Mitteilung der Beschwerde (§§ 9, 10 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 9 (`NOR40254641`), § 10 (`NOR40147923`).

Zitate:
* **§ 9 VwGVG:**
  * § 9 Abs 1 Satz 1: „Die Beschwerde hat zu enthalten:“
  * § 9 Abs 1 Z 1: „die Bezeichnung des angefochtenen Bescheides oder der angefochtenen Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt,“
  * § 9 Abs 1 Z 2: „die Bezeichnung der belangten Behörde,“
  * § 9 Abs 1 Z 3: „die Gründe, auf die sich die Behauptung der Rechtswidrigkeit stützt,“
  * § 9 Abs 1 Z 4: „das Begehren und“
  * § 9 Abs 1 Z 5: „die Angaben, die erforderlich sind, um zu beurteilen, ob die Beschwerde rechtzeitig eingebracht ist.“
  * § 9 Abs 2 Satz 1: „Belangte Behörde ist“
  * § 9 Abs 2 Z 1: „in den Fällen des Art. 130 Abs. 1 Z 1 B-VG jene Behörde, die den angefochtenen Bescheid erlassen hat,“
  * § 9 Abs 2 Z 2: „in den Fällen des Art. 130 Abs. 1 Z 2 B-VG jene Behörde, der die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt zuzurechnen ist,“
  * § 9 Abs 2 Z 3: „in den Fällen des Art. 130 Abs. 1 Z 3 B-VG jene Behörde, die den Bescheid nicht erlassen hat, und“
  * § 9 Abs 2 Z 4: „in den Fällen des Art. 130 Abs. 2 Z 1 B-VG jene Behörde, die das Verhalten gesetzt hat.“
  * § 9 Abs 4: „Bei Beschwerden gegen die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt gemäß Art. 130 Abs. 1 Z 2 B-VG tritt an die Stelle der Bezeichnung der belangten Behörde, soweit dies zumutbar ist, eine Angabe darüber, welches Organ die Maßnahme gesetzt hat.“
  * § 9 Abs 5 Satz 1: „Bei Beschwerden wegen Verletzung der Entscheidungspflicht gemäß Art. 130 Abs. 1 Z 3 B-VG entfallen die Angaben nach Abs. 1 Z 1 bis 3 und 5.“
  * § 9 Abs 5 Satz 2: „Als belangte Behörde ist die Behörde zu bezeichnen, deren Entscheidung in der Rechtssache begehrt wurde.“
  * § 9 Abs 5 Satz 3: „Ferner ist glaubhaft zu machen, dass die Frist zur Erhebung der Säumnisbeschwerde gemäß § 8 Abs. 1 abgelaufen ist.“
* **§ 10 VwGVG:**
  * § 10: „Werden in einer Beschwerde neue Tatsachen oder Beweise, die der Behörde oder dem Verwaltungsgericht erheblich scheinen, vorgebracht, so hat sie bzw. hat es hievon unverzüglich den sonstigen Parteien Mitteilung zu machen und ihnen Gelegenheit zu geben, binnen angemessener, zwei Wochen nicht übersteigender Frist vom Inhalt der Beschwerde Kenntnis zu nehmen und sich dazu zu äußern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 9 (0 Treffer), § 10 (0 Treffer). Nicht abgefragt: VwGH und VfGH. 0
Treffer heißt nur, dass im RIS (Justiz) unter „VwGVG §9“ und „VwGVG §10“ nichts verzeichnet ist. Der Inhalt der Beschwerde und die
Folgen von Mängeln (Verbesserungsauftrag nach § 13 Abs 3 AVG) sind VwGH-Gegenstand und nicht abgefragt.

## Spannungen

**Wortlautfragen, die das Modell nicht entscheidet:**
* **Beschwerde wegen Verhaltens (Art 130 Abs 2 Z 1 B-VG):** § 9 Abs 1 Z 1 nennt als Gegenstand nur den Bescheid und die Ausübung
  unmittelbarer Befehls- und Zwangsgewalt; Abs 2 Z 4 bestimmt aber auch die belangte Behörde für das Verhalten. Ob die
  Bezeichnung nach Z 1 beim Verhalten verlangt ist, sagt der Wortlaut nicht; das Modell lässt sie `offen`.
* **Säumnisbeschwerde, Abs 5 Satz 1 und 2:** Satz 1 lässt die Angaben nach Abs 1 Z 1 bis 3 und 5 entfallen, also auch die der belangten
  Behörde (Z 2); Satz 2 verlangt aber, die Behörde zu bezeichnen, deren Entscheidung begehrt wurde. Das Modell führt die Bezeichnung
  aufgrund von Satz 2 als erforderlich (`Angabe.bezeichnungBehoerde`).
* **Zumutbarkeit in Abs 4:** Ob die Angabe des Organs zumutbar ist, ist eine Wertung; die Bezeichnung der Behörde entfällt nur
  insoweit.

## Befunde

* **Pflichtangaben je Beschwerdeart (`erforderlich_bescheid`, `erforderlich_saeumnis`, `erforderlich_verhalten`):** Bei der
  Beschwerde gegen einen Bescheid und bei Zwangsgewalt sind alle fünf Angaben nötig (bei Zwangsgewalt tritt die Angabe des Organs an
  die Stelle der Behördenbezeichnung, soweit zumutbar); bei der Säumnisbeschwerde nur Behörde, Begehren und die Glaubhaftmachung
  des Fristablaufs.
* **Fehlende Angaben (`fehlende_angaben_beispiele`):** Das Modell trennt feststehend fehlende von offenen Angaben.
* **Belangte Behörde (`belangte_behoerde_beispiele`):** Je nach Gegenstand die erlassende, die zurechenbare, die nicht erlassende
  oder die handelnde Behörde.
* **Mitteilung der Beschwerde (`mitteilung_beispiele`, `aeusserungsfrist_grenze`):** Die Pflicht besteht bei neuen, erheblich
  scheinenden Tatsachen oder Beweisen; die Äußerungsfrist darf zwei Wochen nicht übersteigen (14 Tage ja, 15 Tage nein).

**Annahmen:** Die Wertungen (Zumutbarkeit, „erheblich scheinen“, „angemessen“) entscheidet der Aufrufer. Die Rechtsfolge fehlender
Angaben (Mängelbehebung, Zurückweisung) nennt § 9 nicht und ist hier nicht modelliert.

## Nicht modelliert

* Rechtsfolge eines Mangels der Beschwerde (Verbesserungsauftrag, Zurückweisung, § 13 Abs 3 AVG); § 9 selbst nennt keine.
* Die Aufhebung des § 9 Abs 3 (Anmerkung im RIS) hat keinen Norminhalt.


## Mutationstest

`tools/mutiere.py`, 16. Dezember 2026: 40 Mutanten, 38 gültig (2 ungültig), alle 38 getötet, keiner überlebt. `organ_statt_behoerde` und `organ_und_behoerde_nie_beide` brechen für sich keinen Mutanten (Aussagen über alle Eingaben); die Tabellenzeilen und die Vollständigkeit der Aufzählung töten sie über `erforderlich_zeilen_zwangsgewalt_verhalten`, `alle_angaben_vollstaendig` und die Beispiele.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 10 VwGVG (Inhalt der Beschwerde, Mitteilung) | `organ_und_behoerde_nie_beide`, `belangte_behoerde_injektiv`, `aeusserungsfrist_grenze`, `mitteilungPflicht_monoton_exakt`

namespace AustrianLawLean.VwGVG.BeschwerdeInhalt

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt exakt_wertung)
open AustrianLawLean.VwGVG.AllgemeineBestimmungen (Gegenstand)

/-! ## Inhalt der Beschwerde (Abs 1, 4, 5) -/

/-- Die Angaben, die eine Beschwerde enthalten kann: die fünf Ziffern des Abs 1 samt der Angabe des Organs (Abs 4) und der
    Glaubhaftmachung des Fristablaufs (Abs 5 Satz 3). -/
inductive Angabe where
  /-- Z 1: Bezeichnung des angefochtenen Bescheides bzw. der angefochtenen Ausübung der Zwangsgewalt. -/
  | bezeichnungAngefochten
  /-- Z 2: Bezeichnung der belangten Behörde. -/
  | bezeichnungBehoerde
  /-- Abs 4: Angabe, welches Organ die Zwangsgewalt ausgeübt hat. -/
  | organ
  /-- Z 3: Die Gründe, auf die sich die Behauptung der Rechtswidrigkeit stützt. -/
  | gruende
  /-- Z 4: Das Begehren. -/
  | begehren
  /-- Z 5: Angaben zur Beurteilung der Rechtzeitigkeit. -/
  | rechtzeitigkeit
  /-- Abs 5 Satz 3: Glaubhaftmachung, dass die Frist der Säumnisbeschwerde abgelaufen ist. -/
  | fristablaufGlaubhaft
  deriving DecidableEq, Repr

/-- Alle Angaben, in der Reihenfolge des Gesetzes. -/
def alleAngaben : List Angabe :=
  [.bezeichnungAngefochten, .bezeichnungBehoerde, .organ, .gruende, .begehren, .rechtzeitigkeit, .fristablaufGlaubhaft]

/-- § 9 Abs 1, 4 und 5 VwGVG: Ist die Angabe in einer Beschwerde dieses Gegenstands erforderlich (`ja`), nicht erforderlich (`nein`) oder
    offen? `organZumutbar` ist die Wertung des Abs 4 („soweit dies zumutbar ist“).
    * Bescheid (Abs 1): Z 1 bis 5.
    * Zwangsgewalt (Abs 1 und 4): Z 1, 3, 4, 5; an die Stelle der Behördenbezeichnung tritt, soweit zumutbar, die Angabe des Organs.
    * Säumnis (Abs 5): Z 1 bis 3 und 5 entfallen; die Behörde ist zu bezeichnen (Satz 2), das Begehren (Z 4) und der Fristablauf
      (Satz 3) sind erforderlich.
    * Verhalten: Abs 1 Z 2 bis 5; ob Z 1 gilt, sagt der Wortlaut nicht (`offen`).
    @key p9/abs1/satz1
    @key p9/abs1/z1
    @key p9/abs1/z2
    @key p9/abs1/z3
    @key p9/abs1/z4
    @key p9/abs1/z5
    @key p9/abs4
    @key p9/abs5/satz1
    @key p9/abs5/satz2
    @key p9/abs5/satz3 -/
def erforderlich (g : Gegenstand) (organZumutbar : Wertung) (a : Angabe) : Wertung :=
  match g, a with
  | .bescheid, .organ => .nein
  | .bescheid, .fristablaufGlaubhaft => .nein
  | .bescheid, _ => .ja
  | .zwangsgewalt, .bezeichnungBehoerde => Wertung.nicht organZumutbar
  | .zwangsgewalt, .organ => organZumutbar
  | .zwangsgewalt, .fristablaufGlaubhaft => .nein
  | .zwangsgewalt, _ => .ja
  | .saeumnis, .bezeichnungBehoerde => .ja
  | .saeumnis, .begehren => .ja
  | .saeumnis, .fristablaufGlaubhaft => .ja
  | .saeumnis, _ => .nein
  | .verhalten, .bezeichnungAngefochten => .offen
  | .verhalten, .organ => .nein
  | .verhalten, .fristablaufGlaubhaft => .nein
  | .verhalten, _ => .ja

/-- Befund (Abs 1): Bei der Beschwerde gegen einen Bescheid sind die fünf Angaben der Z 1 bis 5 erforderlich. -/
theorem erforderlich_bescheid (z : Wertung) :
    erforderlich .bescheid z .bezeichnungAngefochten = .ja ∧ erforderlich .bescheid z .bezeichnungBehoerde = .ja ∧
    erforderlich .bescheid z .gruende = .ja ∧ erforderlich .bescheid z .begehren = .ja ∧
    erforderlich .bescheid z .rechtzeitigkeit = .ja ∧ erforderlich .bescheid z .organ = .nein ∧
    erforderlich .bescheid z .fristablaufGlaubhaft = .nein := by
  cases z <;> decide

/-- Befund (Abs 5): Bei der Säumnisbeschwerde entfallen Z 1 bis 3 und Z 5; Behörde (Satz 2), Begehren (Z 4) und Fristablauf (Satz 3)
    sind erforderlich. -/
theorem erforderlich_saeumnis (z : Wertung) :
    erforderlich .saeumnis z .bezeichnungAngefochten = .nein ∧ erforderlich .saeumnis z .gruende = .nein ∧
    erforderlich .saeumnis z .rechtzeitigkeit = .nein ∧ erforderlich .saeumnis z .bezeichnungBehoerde = .ja ∧
    erforderlich .saeumnis z .begehren = .ja ∧ erforderlich .saeumnis z .fristablaufGlaubhaft = .ja := by
  cases z <;> decide

/-- Befund (Spannung zu Abs 1 Z 1): Beim Verhalten einer Behörde ist die Bezeichnung nach Z 1 offen, alles andere nach Abs 1 erforderlich. -/
theorem erforderlich_verhalten (z : Wertung) :
    erforderlich .verhalten z .bezeichnungAngefochten = .offen ∧ erforderlich .verhalten z .gruende = .ja ∧
    erforderlich .verhalten z .begehren = .ja := by
  cases z <;> decide

/-- Befund (Abs 4): Bei Zwangsgewalt tritt die Angabe des Organs an die Stelle der Behördenbezeichnung, soweit zumutbar: Ist die
    Organangabe zumutbar, ist sie erforderlich und die Behördenbezeichnung nicht; ist sie unzumutbar, gilt das Umgekehrte; ist die
    Zumutbarkeit offen, sind beide offen. -/
theorem organ_statt_behoerde :
    erforderlich .zwangsgewalt .ja .organ = .ja ∧ erforderlich .zwangsgewalt .ja .bezeichnungBehoerde = .nein ∧
    erforderlich .zwangsgewalt .nein .organ = .nein ∧ erforderlich .zwangsgewalt .nein .bezeichnungBehoerde = .ja ∧
    erforderlich .zwangsgewalt .offen .organ = .offen ∧ erforderlich .zwangsgewalt .offen .bezeichnungBehoerde = .offen := by
  decide

/-- Befund (Abs 4): Die Organangabe und die Behördenbezeichnung schließen einander aus (nie beide `ja`), gleich wie die
    Zumutbarkeit ausgeht. -/
theorem organ_und_behoerde_nie_beide (z : Wertung) :
    ¬ (erforderlich .zwangsgewalt z .organ = .ja ∧ erforderlich .zwangsgewalt z .bezeichnungBehoerde = .ja) := by
  cases z <;> decide

/-- § 9 Abs 1 und 4 und 5 VwGVG: Die Angaben, die in einer Beschwerde fehlen (`vorhanden a = false`), getrennt in die feststehend
    erforderlichen (erste Liste) und die offenen (zweite Liste); nicht erforderliche zählen nicht. -/
def fehlendeAngaben (g : Gegenstand) (organZumutbar : Wertung) (vorhanden : Angabe → Bool) : List Angabe × List Angabe :=
  let fehlt := alleAngaben.filter fun a => !vorhanden a
  (fehlt.filter fun a => erforderlich g organZumutbar a == .ja, fehlt.filter fun a => erforderlich g organZumutbar a == .offen)

/-- Beispiele: Eine Beschwerde gegen einen Bescheid ohne Gründe und ohne Begehren: beide fehlen; eine vollständige Säumnisbeschwerde:
    nichts; bei Zwangsgewalt ohne Organ und ohne Behörde bei offener Zumutbarkeit: beide offen; beim Verhalten ohne Bezeichnung:
    offen. -/
theorem fehlende_angaben_beispiele :
    fehlendeAngaben .bescheid .nein (fun a => a != .gruende && a != .begehren) = ([.gruende, .begehren], []) ∧
    fehlendeAngaben .saeumnis .nein (fun a => a == .bezeichnungBehoerde || a == .begehren || a == .fristablaufGlaubhaft) = ([], []) ∧
    fehlendeAngaben .zwangsgewalt .offen (fun a => a != .organ && a != .bezeichnungBehoerde) = ([], [.bezeichnungBehoerde, .organ]) ∧
    fehlendeAngaben .verhalten .nein (fun a => a != .bezeichnungAngefochten) = ([], [.bezeichnungAngefochten]) := by
  decide

/-- Vollständigkeit der Aufzählung: Jede der sieben Angaben kommt vor, und es gibt keine Doppelten (sieben Einträge). -/
theorem alle_angaben_vollstaendig :
    alleAngaben.length = 7 ∧ Angabe.bezeichnungAngefochten ∈ alleAngaben ∧ Angabe.bezeichnungBehoerde ∈ alleAngaben ∧
    Angabe.organ ∈ alleAngaben ∧ Angabe.gruende ∈ alleAngaben ∧ Angabe.begehren ∈ alleAngaben ∧
    Angabe.rechtzeitigkeit ∈ alleAngaben ∧ Angabe.fristablaufGlaubhaft ∈ alleAngaben := by
  decide

/-- Befund (Abs 1, 4, 5, Zeilen der Zwangsgewalt und des Verhaltens): Bei Zwangsgewalt sind Bezeichnung, Gründe, Begehren und
    Rechtzeitigkeit erforderlich, die Frist-Glaubhaftmachung nicht; das Organ hängt an der Zumutbarkeit. Beim Verhalten sind Organ und
    Frist-Glaubhaftmachung nicht erforderlich, die Bezeichnung des Angefochtenen offen. -/
theorem erforderlich_zeilen_zwangsgewalt_verhalten :
    erforderlich .zwangsgewalt .nein .bezeichnungAngefochten = .ja ∧ erforderlich .zwangsgewalt .nein .gruende = .ja ∧
    erforderlich .zwangsgewalt .nein .begehren = .ja ∧ erforderlich .zwangsgewalt .nein .rechtzeitigkeit = .ja ∧
    erforderlich .zwangsgewalt .nein .fristablaufGlaubhaft = .nein ∧ erforderlich .zwangsgewalt .nein .organ = .nein ∧
    erforderlich .zwangsgewalt .ja .organ = .ja ∧
    erforderlich .verhalten .nein .organ = .nein ∧ erforderlich .verhalten .nein .fristablaufGlaubhaft = .nein ∧
    erforderlich .verhalten .nein .bezeichnungAngefochten = .offen := by
  decide

/-! ## Belangte Behörde (Abs 2) -/

/-- Die belangte Behörde nach Abs 2. -/
inductive BelangteBehoerde where
  /-- Z 1: Die Behörde, die den angefochtenen Bescheid erlassen hat. -/
  | erlassendeBehoerde
  /-- Z 2: Die Behörde, der die Ausübung unmittelbarer Befehls- und Zwangsgewalt zuzurechnen ist. -/
  | zurechnungsbehoerde
  /-- Z 3: Die Behörde, die den Bescheid nicht erlassen hat. -/
  | nichterlassendeBehoerde
  /-- Z 4: Die Behörde, die das Verhalten gesetzt hat. -/
  | handelndeBehoerde
  deriving DecidableEq, Repr

/-- § 9 Abs 2 VwGVG: Die belangte Behörde je Gegenstand (Art 130 Abs 1 Z 1, Z 2, Z 3 und Abs 2 Z 1 B-VG).
    @key p9/abs2/satz1
    @key p9/abs2/z1
    @key p9/abs2/z2
    @key p9/abs2/z3
    @key p9/abs2/z4 -/
def belangteBehoerde : Gegenstand → BelangteBehoerde
  | .bescheid => .erlassendeBehoerde
  | .zwangsgewalt => .zurechnungsbehoerde
  | .saeumnis => .nichterlassendeBehoerde
  | .verhalten => .handelndeBehoerde

/-- Befund (Abs 2): Jedem Gegenstand ist eine andere Behörde zugeordnet (Abbildung ist einstellig). -/
theorem belangte_behoerde_beispiele :
    belangteBehoerde .bescheid = .erlassendeBehoerde ∧ belangteBehoerde .zwangsgewalt = .zurechnungsbehoerde ∧
    belangteBehoerde .saeumnis = .nichterlassendeBehoerde ∧ belangteBehoerde .verhalten = .handelndeBehoerde := by
  decide

/-- Befund (Abs 2, injektiv): Verschiedene Gegenstände haben verschiedene belangte Behörden. -/
theorem belangte_behoerde_injektiv (a b : Gegenstand) (h : belangteBehoerde a = belangteBehoerde b) : a = b := by
  cases a <;> cases b <;> simp_all [belangteBehoerde]

/-! ## Mitteilung der Beschwerde (§ 10) -/

/-- § 10 VwGVG: Werden in einer Beschwerde neue Tatsachen oder Beweise vorgebracht (`neu`), die der Behörde oder dem Verwaltungsgericht
    erheblich scheinen (`erheblichScheinend`, Wertung), besteht die Pflicht, den sonstigen Parteien unverzüglich Mitteilung zu machen.
    Ohne neue Tatsachen besteht die Pflicht nach § 10 nicht (`nein`); ein feststehendes „nein“ schlägt ein offenes „erheblich“.
    @key p10/t1 -/
def mitteilungPflicht (neu : Bool) (erheblichScheinend : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool neu) erheblichScheinend

/-- Die Frist zur Äußerung: angemessen und höchstens zwei Wochen (14 Tage). `angemessen` ist eine Wertung. -/
def aeusserungsfristGeeignet (tage : Nat) (angemessen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (tage ≤ 14))) angemessen

/-- Beispiele (alle Ausgänge): Neue erhebliche Tatsachen: Pflicht; keine neuen Tatsachen: keine Pflicht, auch wenn „erheblich“ offen ist;
    neue Tatsachen mit offener Erheblichkeit: offen; neue Tatsachen, nicht erheblich: keine Pflicht. -/
theorem mitteilung_beispiele :
    mitteilungPflicht true .ja = .ja ∧ mitteilungPflicht false .offen = .nein ∧ mitteilungPflicht true .offen = .offen ∧
    mitteilungPflicht true .nein = .nein := by
  decide

/-- Befund (§ 10, Grenzfälle der Frist): 14 Tage sind noch zulässig, 15 nicht mehr; Angemessenheit ist eine eigene Voraussetzung. -/
theorem aeusserungsfrist_grenze :
    aeusserungsfristGeeignet 14 .ja = .ja ∧ aeusserungsfristGeeignet 15 .ja = .nein ∧ aeusserungsfristGeeignet 15 .offen = .nein ∧
    aeusserungsfristGeeignet 14 .offen = .offen ∧ aeusserungsfristGeeignet 7 .nein = .nein := by
  decide

/-- **Satz (Monotonie und Exaktheit der Mitteilungspflicht):** Wer die Erheblichkeit entscheidet, ändert kein entschiedenes Ergebnis;
    offen bleibt die Pflicht nur, solange neue Tatsachen vorgebracht sind und die Erheblichkeit offen ist. -/
theorem mitteilungPflicht_monoton_exakt (neu : Bool) :
    Monoton (mitteilungPflicht neu) ∧ Exakt (mitteilungPflicht neu) :=
  ⟨fun _ _ h => Wertung.und_mono (Wertung.verfeinert_refl _) h, Exakt.ofBool_und neu exakt_wertung⟩

/-- **Satz (Monotonie und Exaktheit der Fristprüfung):** Ebenso für die Angemessenheit der Äußerungsfrist. -/
theorem aeusserungsfrist_monoton_exakt (tage : Nat) :
    Monoton (aeusserungsfristGeeignet tage) ∧ Exakt (aeusserungsfristGeeignet tage) :=
  ⟨fun _ _ h => Wertung.und_mono (Wertung.verfeinert_refl _) h, Exakt.ofBool_und _ exakt_wertung⟩

end AustrianLawLean.VwGVG.BeschwerdeInhalt
