import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.Darlehen

/-!
# Kreditvertrag: Begriff, Dauer, Rückzahlung, Kündigung und Auszahlung (§§ 988 bis 991 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Einundzwanzigstes Hauptstück ‚Von dem Darleihensvertrage‘: § 988 (`NOR40117758`, Überschrift „Kreditvertrag“), § 989 (`NOR40117759`, „Befristung und Ende des Kreditvertrags“), § 990 (`NOR40117760`, „Unwirksame Vereinbarungen über das Kündigungsrecht des Kreditgebers“), § 991 (`NOR40117761`, „Verweigerung der Kreditauszahlung“). Zum Darlehensvertrag (§§ 983 bis 987) siehe `ABGB.Darlehen`, zu den Zinsen (§ 1000) `ABGB.Zinsen`, zum Verbraucherkredit `VKrG.Verbraucherkredit`.

Zitate:
* **§ 988 ABGB:** „Der entgeltliche Darlehensvertrag über Geld heißt Kreditvertrag; dazu zählt auch ein Vertrag, mit dem ein Geldbetrag zum Abruf zur Verfügung gestellt wird. Die Parteien dieses Vertrags heißen Kreditgeber und Kreditnehmer. Das Entgelt besteht in der Regel in den vom Kreditnehmer zu zahlenden Zinsen; für diese gilt § 1000 Abs. 1.“
* **§ 989 Abs 1 ABGB:** „Beim Kreditvertrag kann sich eine bestimmte Vertragsdauer nicht bloß aus der datumsmäßigen Festlegung eines Endtermins ergeben, sondern auch aus den Vereinbarungen über den Kreditbetrag sowie über die Art der Rückzahlung des Kredits und die zu leistenden Zinsen.“
* **§ 989 Abs 2 ABGB:** „Nach Ende des Kreditvertrags hat der Kreditnehmer den Kreditbetrag samt den noch zu leistenden Zinsen zurückzuzahlen.“
* **§ 990 ABGB:** „Vereinbarungen, durch die dem Kreditgeber ein nicht an sachlich gerechtfertigte Gründe geknüpftes Recht zur vorzeitigen Kündigung eines auf bestimmte Zeit geschlossenen und seinerseits schon erfüllten Kreditvertrags eingeräumt wird, sind nicht wirksam.“
* **§ 991 ABGB:** „Der Kreditgeber kann die Auszahlung des Kreditbetrags verweigern, wenn sich nach Vertragsabschluss Umstände ergeben, die eine Verschlechterung der Vermögenslage des Kreditnehmers oder eine Entwertung bedungener Sicherheiten in einem solchen Ausmaß erweisen, dass die Rückzahlung des Kredits oder die Entrichtung der Zinsen selbst bei Verwertung der Sicherheiten gefährdet sind.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §988"` (90 Treffer, die ersten zehn mit Text gelesen), `"ABGB §989"` (2 Treffer), `"ABGB §990"` (2 Treffer), `"ABGB §991"` (7 Treffer), jeweils alle mit Text gelesen. Nicht abgefragt: die übrigen Treffer zu § 988, VwGH und VfGH. Die zitierten Rechtssätze sind ganz gelesen. Von den zehn Treffern zu § 988 betreffen vier Contracting-Verträge, einer die Wertsicherung von Renten, einer den reinen Nachlass und einer Unterhalt; sie sind bis auf RS0126693 (Contracting-Verträge könnten Elemente des Kreditvertrags beinhalten) nicht übernommen. Die elf Treffer zu §§ 989 bis 991 betreffen nach ihrem Inhalt Münzgeld, Schuldscheine, Schuldbekenntnisse, Pfandbriefe, Anleihen und Zug-um-Zug-Verurteilungen, also einen anderen Gegenstand als die heutige Fassung; sie sind nicht übernommen.
* **§ 988, OGH RS0130662** (`ECLI:AT:OGH0002:2016:RS0130662`, 7 Entscheidungen, zuletzt 2 Ob 92/25f, 23. 10. 2025): »Das Entgelt für ein Darlehen besteht ausdrücklich nur ‚in der Regel‘ in der Bezahlung von Zinsen. Die Parteien haben bei der Gestaltung des Entgelts grundsätzlich freie Hand. Daher ist alles, was der Kreditnehmer über die Rückgabe der Valuta hinaus für den Erhalt der Leistung des Kreditgebers zu geben hat, Entgelt im Sinne dieser Bestimmung. Dies gilt auch für laufzeitunabhängige ‚Bearbeitungs-‘ oder ‚Manipulationsgebühren‘.« Das Modell führt das Entgelt nur als Tatsache (Entgeltvereinbarung), nicht seine Höhe oder Zusammensetzung.
* **§ 988, OGH RS0131462** (`ECLI:AT:OGH0002:2017:RS0131462`, 6 Entscheidungen, zuletzt 3 Ob 88/17p, 30. 8. 2017): »Knüpft die Höhe des zu leistenden Kreditzinses an einem Referenzzinssatz als Indikator an, darf der Kreditgeber mangels Vereinbarung diesen nicht mit Null ansetzen, wenn der Referenzzinssatz negativ wird.« Nicht modelliert.
* **§ 988, OGH RS0017053** (`ECLI:AT:OGH0002:1962:RS0017053`, 15 Entscheidungen, zuletzt 8 Ob 107/16t, 30. 5. 2017): »Zum Wesen des Kreditvertrages. Abgrenzung vom Darlehensvertrag, Darlehensvorvertrag und Anweisung. Zur Widerruflichkeit eines Kreditauftrages.« Der Rechtssatz nennt nur das Thema; sein Inhalt ist nicht modelliert.
* **§ 988 (Abruf), OGH RS0019431** (`ECLI:AT:OGH0002:1984:RS0019431`, 3 Entscheidungen, zuletzt 14 Os 102/19k, 7. 10. 2019, geführt zu § 983): Ein Kontokorrentkreditvertrag sei ein vom Darlehensvertrag verschiedener Vertrag, durch den der Kreditgeber sich verpflichtet, dem Kreditnehmer auf Abruf Zahlungsmittel zur Verfügung zu stellen. Siehe Wortlautfragen.

## Spannungen

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu älterem Wortlaut** (nicht als Spannung geführt):
* § 988 Satz 1 sagt: Der entgeltliche Darlehensvertrag über Geld heißt Kreditvertrag, „dazu zählt auch ein Vertrag, mit dem ein Geldbetrag zum Abruf zur Verfügung gestellt wird“. Ob der Abrufvertrag auch dann dazu zählt, wenn er unentgeltlich ist, sagt der Wortlaut nicht. Das Modell hält beide Lesarten (`abruf_beispiel`, `lesarten_abruf_weichen_nur_ab`). RS0019431 nennt den Kontokorrentkreditvertrag einen vom Darlehensvertrag verschiedenen Vertrag; ob der Rechtssatz die heutige Fassung betrifft und wie er sich zu § 988 Satz 1 verhält, ist aus ihm nicht zu ersehen.
* § 989 Abs 1 verlangt für eine aus Vereinbarungen folgende Dauer Vereinbarungen „über den Kreditbetrag sowie über die Art der Rückzahlung des Kredits und die zu leistenden Zinsen“. Ob alle drei oder schon eine genügt, sagt der Wortlaut nicht; das Modell hält beide Lesarten (`lesarten_dauer_weichen_nur_ab`, `dauer_beispiel`). Dass die Vereinbarungen die Dauer ergeben „können“, macht das Ergebnis zur Auslegungsfrage (`offen`); RS0131783 (zu § 986) verlangt für eine Befristung, dass der Zeitpunkt der Beendigung von vornherein objektiv feststellbar ist.
* § 989 Abs 2 sagt „Nach Ende des Kreditvertrags“; ob die Pflicht am Tag des Endes selbst schon besteht, sagt der Wortlaut nicht. Das Modell lässt sie am Tag danach beginnen (Annahme 4).
* § 990 sagt „sachlich gerechtfertigte Gründe“ und „schon erfüllten“ Kreditvertrag. Wann Gründe sachlich gerechtfertigt sind, sagen die gelesenen Rechtssätze nicht; das Modell führt es als Wertung. „Seinerseits schon erfüllt“ nimmt das Modell als Tatsache (Auszahlung durch den Kreditgeber erfolgt).
* § 991 sagt „nach Vertragsabschluss“; ob Umstände am Tag des Abschlusses selbst „danach“ liegen, sagt der Wortlaut nicht; das Modell lässt das Ergebnis dann offen (Annahme 5).

## Befunde

* **§ 988 Satz 1: Ein entgeltlicher Darlehensvertrag über Geld ist ein Kreditvertrag, über andere vertretbare Sachen nicht; beim Abrufvertrag über Geld hängt die Einordnung vom Entgelt ab, wenn man ihn nur entgeltlich als Kreditvertrag liest (`kredit_geld_entgeltlich`, `kredit_unentgeltlich_und_zweifel`, `lesarten_abruf_weichen_nur_ab`, `abruf_beispiel`).**
* **§ 989 Abs 1: Mit datumsmäßig festgelegtem Endtermin steht die bestimmte Dauer fest; ohne Endtermin und ohne die genannten Vereinbarungen ergibt sich keine; mit den Vereinbarungen kann sie sich ergeben (`endtermin_bestimmt`, `ohne_alles_keine_dauer`, `alle_drei_vereinbarungen_offen`, `lesarten_dauer_weichen_nur_ab`, `dauer_beispiel`).**
* **§ 989 Abs 2: Zurückzuzahlen sind Kreditbetrag und offene Zinsen, ab dem Tag nach dem Ende des Vertrags (`rueckzahlung_summe`, `rueckzahlung_am_ende_grenze`).**
* **§ 990: Ein vorzeitiges Kündigungsrecht des Kreditgebers ohne Bindung an sachlich gerechtfertigte Gründe ist beim befristeten, vom Kreditgeber schon erfüllten Kreditvertrag nicht wirksam; fehlt eine Voraussetzung, erfasst § 990 die Vereinbarung nicht (`unwirksam_ohne_sachlichen_grund`, `fehlt_voraussetzung_nicht_erfasst`).**
* **§ 991: Der Kreditgeber darf die Auszahlung verweigern, wenn sich nach dem Vertragsabschluss Umstände ergeben, die die Rückzahlung oder die Zinsen trotz Sicherheiten gefährden (`verweigern_nach_abschluss`, `verweigern_ohne_gefaehrdung`).**

**Annahmen:** (1) Der Gegenstand des Vertrags (Geld oder andere vertretbare Sachen), die Entgeltvereinbarung und ob der Betrag zum Abruf zur Verfügung gestellt wird, sind Tatsachen und Eingaben. (2) Ob ein Endtermin datumsmäßig vereinbart ist und ob Vereinbarungen über Kreditbetrag, Art der Rückzahlung und Zinsen vorliegen, sind Tatsachen; ob sich daraus eine bestimmte Dauer ergibt, bleibt Auslegung (`offen`). (3) Beträge in ganzen Cent; der Kreditbetrag ist der noch zurückzuzahlende Betrag, schon geleistete Raten sind nicht gesondert modelliert. (4) „Nach Ende des Kreditvertrags“ heißt: ab dem Tag nach dem Endtag. (5) „Nach Vertragsabschluss“ wird tagesgenau gelesen; am Tag des Abschlusses selbst bleibt das Ergebnis offen (die Uhrzeit ist nicht modelliert). (6) Ob Gründe sachlich gerechtfertigt sind und ob die Rückzahlung trotz Verwertung der Sicherheiten gefährdet ist, sind Wertungen (`ja`, `nein`, `offen`). Das Ergebnis `nein` bei § 990 heißt nur, dass die Vorschrift die Vereinbarung nicht erfasst, nicht, dass sie wirksam ist.

## Nicht modelliert

* § 988: Die Höhe und Zusammensetzung des Entgelts (RS0130662), negative Referenzzinssätze (RS0131462), die Abgrenzung des Kreditvertrags vom Darlehensvertrag, Darlehensvorvertrag und von der Anweisung (RS0017053), Contracting-Verträge (RS0126693), die Zinsen selbst (siehe `ABGB.Zinsen`).
* § 989: Wie weit eine Vereinbarung die Dauer im Einzelfall bestimmt (Auslegung), die Anrechnung geleisteter Raten, Verzugsfolgen (siehe `ABGB.Verzug`).
* § 990: Was sachlich gerechtfertigte Gründe sind, die Wirksamkeit der Vereinbarung nach anderen Vorschriften, die Rechtsfolge im Einzelnen (Wegfall des Kündigungsrechts, Geltung des Vertrags im Übrigen).
* § 991: Wie die Gefährdung festzustellen ist (Prognose), die Folgen der Verweigerung, Rücktritt des Kreditnehmers.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 988–991 ABGB, OGH RS0130662, RS0131462, RS0017053 | `kredit_geld_entgeltlich`, `lesarten_abruf_weichen_nur_ab`, `lesarten_dauer_weichen_nur_ab`, `rueckzahlung_am_ende_grenze`

namespace AustrianLawLean.ABGB.Kreditvertrag

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ABGB.Darlehen (Gegenstand Entgeltvereinbarung entgeltlich984)

/-! ## Begriff (§ 988) -/

/-- Lesart zu § 988 Satz 1: Gehört der Vertrag, mit dem ein Geldbetrag zum Abruf zur Verfügung gestellt wird, auch dann dazu, wenn er unentgeltlich ist? -/
inductive LesartAbruf where
  /-- „dazu zählt auch“ steht für sich: Der Abrufvertrag über Geld ist stets ein Kreditvertrag. -/
  | abrufStetsKredit
  /-- Der Abrufvertrag zählt nur dazu, wenn er (wie jeder Kreditvertrag) entgeltlich ist. -/
  | abrufNurEntgeltlich
  deriving DecidableEq, Repr

/-- § 988 Satz 1: Der entgeltliche Darlehensvertrag über Geld heißt Kreditvertrag; dazu zählt auch ein Vertrag, mit dem ein Geldbetrag zum Abruf zur Verfügung gestellt wird. `zumAbruf`: Der Geldbetrag wird zum Abruf zur Verfügung gestellt (kein Darlehensvertrag mit sofortiger Übergabe). -/
def istKreditvertrag988 (l : LesartAbruf) (g : Gegenstand) (e : Entgeltvereinbarung) (zumAbruf : Bool) : Bool :=
  match g with
  | .andereVertretbareSachen => false
  | .geld =>
    if zumAbruf then (match l with
      | .abrufStetsKredit => true
      | .abrufNurEntgeltlich => entgeltlich984 e)
    else entgeltlich984 e

/-- **Befund (§ 988 Satz 1):** Ein entgeltlicher Darlehensvertrag über Geld ist ein Kreditvertrag, ein Darlehensvertrag über andere vertretbare Sachen nie. In beiden Lesarten. -/
theorem kredit_geld_entgeltlich (l : LesartAbruf) (z : Bool) :
    istKreditvertrag988 l .geld .entgeltlich z = true ∧ istKreditvertrag988 l .andereVertretbareSachen .entgeltlich z = false := by
  cases l <;> cases z <;> decide

/-- **Befund (§ 988 Satz 1):** Ein unentgeltlicher Darlehensvertrag über Geld mit Übergabe ist kein Kreditvertrag; ist nichts über ein Entgelt vereinbart, gilt § 984 Abs 1 (im Zweifel entgeltlich), also liegt ein Kreditvertrag vor. -/
theorem kredit_unentgeltlich_und_zweifel (l : LesartAbruf) :
    istKreditvertrag988 l .geld .unentgeltlich false = false ∧ istKreditvertrag988 l .geld .nichtsVereinbart false = true := by
  cases l <;> decide

/-- **Befund (Lesarten zu § 988):** Die beiden Lesarten weichen nur beim unentgeltlichen Vertrag über Geld ab, mit dem der Geldbetrag zum Abruf zur Verfügung gestellt wird. -/
theorem lesarten_abruf_weichen_nur_ab (g : Gegenstand) (e : Entgeltvereinbarung) (z : Bool)
    (h : istKreditvertrag988 .abrufStetsKredit g e z ≠ istKreditvertrag988 .abrufNurEntgeltlich g e z) :
    g = .geld ∧ e = .unentgeltlich ∧ z = true := by
  cases g <;> cases e <;> cases z <;> simp_all [istKreditvertrag988, entgeltlich984]

/-- Beispiel (Spannung der Lesarten): Der unentgeltliche Abrufvertrag über Geld ist nach der einen Lesart ein Kreditvertrag, nach der anderen nicht. -/
theorem abruf_beispiel :
    istKreditvertrag988 .abrufStetsKredit .geld .unentgeltlich true = true ∧
    istKreditvertrag988 .abrufNurEntgeltlich .geld .unentgeltlich true = false := by
  decide

/-! ## Befristung und Rückzahlung (§ 989) -/

/-- Lesart zu § 989 Abs 1: Müssen alle drei genannten Vereinbarungen (Kreditbetrag, Art der Rückzahlung, Zinsen) vorliegen, damit sich die Dauer aus ihnen ergeben kann, oder genügt eine? -/
inductive LesartDauer where
  /-- „sowie“ verbindet alle drei: Kreditbetrag, Art der Rückzahlung und Zinsen müssen vereinbart sein. -/
  | alleDrei
  /-- Schon eine dieser Vereinbarungen kann die Dauer ergeben. -/
  | eineGenuegt
  deriving DecidableEq, Repr

/-- § 989 Abs 1: Eine bestimmte Vertragsdauer kann sich nicht bloß aus der datumsmäßigen Festlegung eines Endtermins ergeben, sondern auch aus den Vereinbarungen über den Kreditbetrag sowie über die Art der Rückzahlung und die zu leistenden Zinsen. Ergebnis: `ja` bei vereinbartem Endtermin; sonst `offen`, wenn die Vereinbarungen vorliegen (sie „können“ die Dauer ergeben, das ist Auslegung); sonst `nein` (aus § 989 Abs 1 ergibt sich dann keine bestimmte Dauer). -/
def bestimmteDauer989 (l : LesartDauer) (endtermin betrag rueckzahlungsart zinsen : Bool) : Wertung :=
  if endtermin then .ja
  else
    let vorhanden := match l with
      | .alleDrei => betrag && rueckzahlungsart && zinsen
      | .eineGenuegt => betrag || rueckzahlungsart || zinsen
    if vorhanden then .offen else .nein

/-- **Befund (§ 989 Abs 1):** Mit datumsmäßig festgelegtem Endtermin steht die bestimmte Dauer fest, in beiden Lesarten und unabhängig von den übrigen Vereinbarungen. -/
theorem endtermin_bestimmt (l : LesartDauer) (b r z : Bool) :
    bestimmteDauer989 l true b r z = .ja := by
  simp [bestimmteDauer989]

/-- **Befund (§ 989 Abs 1):** Ohne Endtermin und ohne jede der drei Vereinbarungen ergibt sich aus § 989 Abs 1 keine bestimmte Dauer. -/
theorem ohne_alles_keine_dauer (l : LesartDauer) :
    bestimmteDauer989 l false false false false = .nein := by
  cases l <;> decide

/-- **Befund (§ 989 Abs 1):** Sind alle drei Vereinbarungen getroffen, kann sich die Dauer aus ihnen ergeben (offen), in beiden Lesarten. -/
theorem alle_drei_vereinbarungen_offen (l : LesartDauer) :
    bestimmteDauer989 l false true true true = .offen := by
  cases l <;> decide

/-- **Befund (Lesarten zu § 989 Abs 1):** Die Lesarten weichen nur ab, wenn kein Endtermin vereinbart ist und nur ein Teil der drei Vereinbarungen vorliegt (mindestens eine, aber nicht alle). -/
theorem lesarten_dauer_weichen_nur_ab (e b r z : Bool)
    (h : bestimmteDauer989 .alleDrei e b r z ≠ bestimmteDauer989 .eineGenuegt e b r z) :
    e = false ∧ (b = true ∨ r = true ∨ z = true) ∧ (b = false ∨ r = false ∨ z = false) := by
  cases e <;> cases b <;> cases r <;> cases z <;> simp_all [bestimmteDauer989]

/-- Beispiel (Spannung der Lesarten): Nur Kreditbetrag und Zinsen vereinbart, kein Endtermin. -/
theorem dauer_beispiel :
    bestimmteDauer989 .alleDrei false true false true = .nein ∧ bestimmteDauer989 .eineGenuegt false true false true = .offen := by
  decide

/-- § 989 Abs 2: Nach Ende des Kreditvertrags hat der Kreditnehmer den Kreditbetrag samt den noch zu leistenden Zinsen zurückzuzahlen (Cent). -/
def rueckzahlung989 (kreditbetragCent offeneZinsenCent : Nat) : Nat := kreditbetragCent + offeneZinsenCent

/-- § 989 Abs 2 („Nach Ende des Kreditvertrags“): Die Rückzahlungspflicht besteht ab dem Tag nach dem Ende des Vertrags (Annahme 4). -/
def rueckzahlungspflicht989 (ende stichtag : Datum) : Bool := Datum.lt ende stichtag

/-- **Befund (§ 989 Abs 2):** Zurückzuzahlen sind Kreditbetrag und offene Zinsen, nicht weniger als jeder der beiden Posten. -/
theorem rueckzahlung_summe (k z : Nat) :
    rueckzahlung989 k z = k + z ∧ k ≤ rueckzahlung989 k z ∧ z ≤ rueckzahlung989 k z := by
  exact ⟨rfl, Nat.le_add_right _ _, Nat.le_add_left _ _⟩

/-- **Befund (§ 989 Abs 2):** Am letzten Tag des Vertrags besteht die Rückzahlungspflicht noch nicht, am Tag danach schon. -/
theorem rueckzahlung_am_ende_grenze :
    rueckzahlungspflicht989 ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ = false ∧ rueckzahlungspflicht989 ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩ = true := by
  decide

/-! ## Unwirksame Kündigungsrechte des Kreditgebers (§ 990) -/

/-- § 990: Vereinbarungen, durch die dem Kreditgeber ein nicht an sachlich gerechtfertigte Gründe geknüpftes Recht zur vorzeitigen Kündigung eines auf bestimmte Zeit geschlossenen und seinerseits schon erfüllten Kreditvertrags eingeräumt wird, sind nicht wirksam. Ergebnis: `ja` heißt „nicht wirksam“; `nein` heißt nur, dass § 990 die Vereinbarung nicht erfasst (nicht, dass sie wirksam ist); `offen`, wenn die sachliche Rechtfertigung offen ist. -/
def unwirksam990 (aufBestimmteZeit kreditgeberErfuellt vorzeitigesKuendigungsrecht : Bool) (anSachlicheGruendeGeknuepft : Wertung) : Wertung :=
  if aufBestimmteZeit && kreditgeberErfuellt && vorzeitigesKuendigungsrecht then anSachlicheGruendeGeknuepft.nicht else .nein

/-- **Befund (§ 990):** Sind alle Voraussetzungen erfüllt, ist die Vereinbarung ohne sachlich gerechtfertigte Gründe nicht wirksam; mit Bindung an sachlich gerechtfertigte Gründe erfasst § 990 sie nicht; ist die Rechtfertigung offen, bleibt das Ergebnis offen. -/
theorem unwirksam_ohne_sachlichen_grund :
    unwirksam990 true true true .nein = .ja ∧ unwirksam990 true true true .ja = .nein ∧ unwirksam990 true true true .offen = .offen := by
  decide

/-- **Befund (§ 990):** Fehlt eine der drei Voraussetzungen (bestimmte Zeit, vom Kreditgeber schon erfüllt, vorzeitiges Kündigungsrecht), erfasst § 990 die Vereinbarung nicht, auch ohne sachlichen Grund. -/
theorem fehlt_voraussetzung_nicht_erfasst (w : Wertung) :
    unwirksam990 false true true w = .nein ∧ unwirksam990 true false true w = .nein ∧ unwirksam990 true true false w = .nein := by
  simp [unwirksam990]

/-! ## Verweigerung der Auszahlung (§ 991) -/

/-- § 991 („nach Vertragsabschluss“): Ergeben sich die Umstände an einem Tag nach dem Tag des Vertragsabschlusses, `ja`; vor dem Abschluss `nein`; am selben Tag `offen` (die Reihenfolge innerhalb des Tages ist nicht modelliert, Annahme 5). -/
def nachAbschluss991 (abschluss umstand : Datum) : Wertung :=
  if Datum.lt abschluss umstand then .ja else if Datum.lt umstand abschluss then .nein else .offen

/-- § 991: Der Kreditgeber kann die Auszahlung des Kreditbetrags verweigern, wenn sich nach Vertragsabschluss Umstände ergeben, die eine Verschlechterung der Vermögenslage des Kreditnehmers oder eine Entwertung bedungener Sicherheiten in einem solchen Ausmaß erweisen, dass die Rückzahlung des Kredits oder die Entrichtung der Zinsen selbst bei Verwertung der Sicherheiten gefährdet sind (`gefaehrdet`, Wertung). -/
def darfVerweigern991 (abschluss umstand : Datum) (gefaehrdet : Wertung) : Wertung :=
  (nachAbschluss991 abschluss umstand).und gefaehrdet

/-- **Befund (§ 991):** Ergeben sich die Umstände nach dem Abschluss und ist die Rückzahlung (trotz Sicherheiten) gefährdet, darf der Kreditgeber die Auszahlung verweigern; sind die Umstände vor dem Abschluss eingetreten, nicht (nach § 991). -/
theorem verweigern_nach_abschluss :
    darfVerweigern991 ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .ja = .ja ∧ darfVerweigern991 ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ .ja = .nein ∧
    darfVerweigern991 ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ .ja = .offen := by
  decide +kernel

/-- **Befund (§ 991):** Ist die Gefährdung nicht gegeben, darf der Kreditgeber nicht verweigern; ist sie offen, bleibt das Ergebnis offen (nach dem Abschluss). -/
theorem verweigern_ohne_gefaehrdung :
    darfVerweigern991 ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .nein = .nein ∧ darfVerweigern991 ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .offen = .offen := by
  decide +kernel

end AustrianLawLean.ABGB.Kreditvertrag
