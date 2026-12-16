import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten

/-!
# Übergangsbestimmungen aus BGBl. Nr. 800/1993 (Art. 2 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): Art. 2 (`NOR12160290`).

Zitate:
* **Art. 2 MRG (BGBl. Nr. 800/1993):**
  * Art 2 Z 1: „Insoweit im folgenden nichts anderes bestimmt ist, gilt der I. Abschnitt auch für Miet- und Nutzungsverträge, die vor seinem Inkrafttreten geschlossen worden sind.“
  * Art 2 Z 2 Satz 1: „Bei bestehenden Hauptmietverträgen mit Wohnungseigentümern oder Wohnungseigentumsbewerbern über eine Wohnung der Ausstattungskategorie D (§ 15a Abs. 1 Z 4) und bei Mietverträgen, die mit dem Mieter oder Pächter eines ganzen Hauses abgeschlossen wurden, richtet sich die Auflösung des Mietvertrages nach den bisher in Geltung gestandenen Regelungen der §§ 29 bis 36.“
  * Art 2 Z 2 Satz 2: „Gleiches gilt für die Regeln über die Verwendung und Verrechnung des Hauptmietzinses (§ 18 und § 20).“
  * Art 2 Z 3: „Ermäßigungen des Hauptmietzinses nach den bisher in Geltung gestandenen Regelungen des § 44 Abs. 2 und 3 MRG bleiben aufrecht.“
  * Art 2 Z 4 Satz 1: „Vor dem Inkrafttreten des I. Abschnittes entrichtete und noch nicht bestimmungsgemäß verbrauchte Erhaltungs- und Verbesserungsbeiträge sind bis zum 31. Mai 1994 jedenfalls nicht zurückzuerstatten.“
  * Art 2 Z 4 Satz 2: „Sie sind auch nach diesem Zeitpunkt nicht zurückzuerstatten, wenn sich der Vermieter gegenüber den rückforderungsberechtigten Mietern bis spätestens 31. Mai 1994 durch Anschlag im Haus dazu verpflichtet, sämtliche noch nicht verbrauchte Erhaltungs- und Verbesserungsbeiträge einschließlich jener, die nach den Regelungen des § 45 MRG in der bis zum Inkrafttreten des I. Abschnittes in Geltung gestandenen Fassung am 1. März 1994 noch nicht zur Rückzahlung fällig waren, bis spätestens 31. Dezember 1996 vollständig zur Finanzierung von Erhaltungs- und Verbesserungsarbeiten zu verwenden.“
  * Art 2 Z 4 Satz 3: „Kommt der Vermieter dieser Verwendungspflicht nach, so darf er die zwischen 1. März 1994 und 31. Dezember 1996 verbrauchten Erhaltungs- und Verbesserungsbeiträge auch für die Finanzierung solcher Erhaltungs- und Verbesserungsarbeiten verrechnen, deren Kosten bereits durch die anrechenbare Mietzinsreserve gedeckt wären.“
  * Art 2 Z 4 Satz 4: „Kommt er hingegen dieser Verwendungspflicht nicht bis spätestens 31. Dezember 1996 nach, so hat er sämtliche vor dem Inkrafttreten des I. Abschnittes entrichteten und noch nicht bestimmungsgemäß verbrauchten Erhaltungs- und Verbesserungsbeiträge – ungeachtet der bisher in Geltung gestandenen Bestimmungen über deren Rückzahlung – bis spätestens 31. Jänner 1997 zurückzuerstatten.“
  * Art 2 Z 4 Satz 5: „Wenn der Vermieter bis spätestens 31. Mai 1994 keine Verpflichtungserklärung im Sinn des zweiten Satzes abgibt, gelten für die Verwendung, Verrechnung und Rückerstattung der Erhaltungs- und Verbesserungsbeiträge die Regelungen des § 45 MRG in der bis zum Inkrafttreten des I. Abschnittes in Geltung gestandenen Fassung weiter.“
  * Art 2 Z 4 Satz 6: „In allen Fällen einer Rückerstattung von Erhaltungs- und Verbesserungsbeiträgen ist rückforderungsberechtigt derjenige, der die jeweiligen Erhaltungs- und Verbesserungsbeiträge als Hauptmieter entrichtet hat, und rückzahlungspflichtig derjenige, der zum Zeitpunkt der Fälligkeit der Rückzahlung Vermieter ist.“
  * Art 2 Z 5 Satz 1: „Eine vor dem Inkrafttreten des I. Abschnittes geschlossene und nach den damaligen Bestimmungen rechtswirksame Vereinbarung über die Höhe des Mietzinses oder ein Begehren nach § 46 Abs. 2 in der bisherigen Fassung und deren (dessen) Wertsicherung behält ihre (seine) Rechtswirksamkeit.“
  * Art 2 Z 5 Satz 2: „Eine nach den damaligen Bestimmungen rechtsunwirksame Vereinbarung über die Höhe des Mietzinses bleibt rechtsunwirksam.“
  * Art 2 Z 6: „§ 18 Abs. 5 MRG gilt nicht für solche Mietverträge, die vor dem 1. März 1994 geschlossen wurden.“
  * Art 2 Z 7 Satz 1: „§ 20 Abs. 1 Z 1 lit. b bis d MRG in der Fassung des I. Abschnittes ist nur auf solche Abrechnungszeiträume anzuwenden, die nach dem Inkrafttreten des I. Abschnitts gelegen sind.“
  * Art 2 Z 7 Satz 2: „Für Zeiträume davor ist § 20 Abs. 1 Z 1 lit. b und c MRG in der bisherigen Fassung anzuwenden.“
  * Art 2 Z 8 Satz 1: „§ 20 Abs. 1 Z 1 lit. g und § 27 Abs. 3 und 4 MRG in der Fassung des I. Abschnitts sind auf Leistungen, die vor dem 1. März 1994 erbracht wurden, nicht anzuwenden.“
  * Art 2 Z 8 Satz 2: „Auf Leistungen, die vor dem 1. März 1994 erbracht wurden, ist § 27 Abs. 3 und 4 MRG in der bis zum Zeitpunkt des Inkrafttretens des I. Abschnitts in Geltung gestandenen Fassung anzuwenden.“
  * Art 2 Z 9 Satz 1: „§ 20 Abs. 1 Z 2 lit. e MRG in der Fassung des I. Abschnitts ist nur auf solche Abrechnungszeiträume anzuwenden, die nach dem Inkrafttreten des I. Abschnitts gelegen sind.“
  * Art 2 Z 9 Satz 2: „Für Zeiträume davor ist § 20 Abs. 1 Z 2 lit. e MRG in der bisherigen Fassung anzuwenden.“
  * Art 2 Z 10 Satz 1: „Die im Zeitpunkt des Inkrafttretens des I. Abschnittes bei Gericht (der Gemeinde, § 39) anhängigen Verfahren – ausgenommen Verfahren nach Maßgabe der Z 4 – sind nach den bisher in Geltung gestandenen Bestimmungen durchzuführen.“
  * Art 2 Z 10 Satz 2: „Die Regelung der Z 4 ist auch auf die im Zeitpunkt des Inkrafttretens des I. Abschnittes noch nicht rechtskräftig abgeschlossenen Verfahren anzuwenden, sofern das Verfahren nach dem 30. Juni 1993 anhängig gemacht wurde.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das RIS führt keine Rechtsprechung zu dieser Übergangsbestimmung unter „MRG Art. 2“ (eine Abfrage ergibt dort keine Treffer, was nicht »keine Rechtsprechung« hieße); eine Suche unter dem Änderungsgesetz (BGBl. Nr. 800/1993, 3. Wohnrechtsänderungsgesetz) wurde nicht gemacht. VwGH und VfGH nicht abgefragt. In der Rechtsprechung zu anderen Paragraphen in diesem Paket (Modul `BestimmungenBestehendeMietvertraege`: RS0128661) wird dieses Gesetz als Quelle von § 46b genannt, ohne diese Übergangsbestimmung auszulegen.
* Art. 2: nicht abgefragt (Übergangsbestimmung aus BGBl. I Nr. 19/1999. Das RIS führt Rechtsprechung dazu nicht unter „MRG Art. 2“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; von Hand suchen, etwa `python3 tools/ris.py judikatur --suchworte "BGBl. I Nr. 19/1999" --text`, oder als nicht abgefragt vermerken)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Z 2 spricht von „bestehenden“ Hauptmietverträgen; das Modell liest das als vor dem Inkrafttreten (1. März 1994) geschlossen (`bisherigeRegelnFuerAltvertrag`).
* Z 7 und Z 9 sprechen von Abrechnungszeiträumen, „die nach dem Inkrafttreten … gelegen sind“, beziehungsweise „Zeiträumen davor“; ein Zeitraum, der den 1. März 1994 überspannt, ist vom Wortlaut nicht erfasst (`.ungeregelt`, `z5_bis_z10_grenzen`).
* Z 4 Satz 2 knüpft die Befreiung von der Rückerstattung an die Verpflichtung durch Anschlag „bis spätestens 31. Mai 1994“ und an die vollständige Verwendung „bis spätestens 31. Dezember 1996“. Zwischen den beiden Tagen sind die Beiträge nicht zurückzuerstatten, solange die Frist läuft; das sagt der Wortlaut nicht ausdrücklich, folgt aber aus der Verbindung mit Satz 4 (Rückerstattung bis 31. Jänner 1997, wenn die Pflicht nicht bis 31. Dezember 1996 erfüllt wird).
* Z 4 Satz 6 (Rückforderungsberechtigter, Rückzahlungspflichtiger) benennt Personen, keine Rechenregel; Satz 5 lässt bei fehlender Verpflichtungserklärung § 45 alt „weiter“ gelten, ohne dessen Inhalt zu wiederholen.
* Z 10 Satz 1 lässt die anhängigen Verfahren „ausgenommen Verfahren nach Maßgabe der Z 4“ nach bisherigem Recht laufen; Satz 2 erstreckt die Z 4 auf „noch nicht rechtskräftig abgeschlossene“ Verfahren, die nach dem 30. Juni 1993 anhängig gemacht wurden. Ob Z 4 für Verfahren gilt, die vor dem 1. Juli 1993 anhängig gemacht wurden, sagt Satz 2 nicht (das Modell: `.ungeregelt`).

## Befunde

* **Frühere Verträge und Auflösung (Z 1 bis 3, 6; `z1_z2_z3_z6_grenzen`):** Der I. Abschnitt gilt ab 1. März 1994 auch für frühere Verträge; Wohnungseigentümer-Verträge der Kategorie D und Verträge über ganze Häuser behalten die bisherigen Auflösungs- und Verrechnungsregeln; bestehende Ermäßigungen bleiben; § 18 Abs. 5 gilt nicht für Altverträge.
* **Erhaltungs- und Verbesserungsbeiträge (Z 4; `z4_grenzen`):** Rückerstattung nur, wenn der Vermieter nicht bis 31. Mai 1994 erklärt und bis 31. Dezember 1996 verwendet hat (dann bis 31. Jänner 1997); ohne Erklärung gilt § 45 alt.
* **Mietzinsvereinbarungen, Abrechnung, Leistungen, Verfahren (Z 5 und 7 bis 10; `z5_bis_z10_grenzen`):** Damals wirksame Vereinbarungen bleiben wirksam, damals unwirksame unwirksam; neue Abrechnungsregeln erst ab dem Inkrafttreten; Leistungen davor nach bisherigem Recht; anhängige Verfahren bisherig, mit der Ausnahme der Z 4.

**Annahmen:** Alle Tage sind Eingaben ohne Voreinstellung; Tatsachen (`abweichend`, `pflichtErfuellt`, `nachZ4`, `nochNichtRechtskraeftig`) sind Pflichtfelder. Die Wirksamkeit nach damaligem Recht ist eine Wertung (`damalsWirksam`). Die Höhe der Rückerstattung und die Berechnung der Beiträge sind nicht modelliert.

## Nicht modelliert

* @nicht-modelliert art2@NOR12160290/z4/satz6: Bezeichnung der Berechtigten und Verpflichteten (Hauptmieter, der entrichtet hat; Vermieter bei Fälligkeit), Zuordnung von Personen ohne Rechenregel; nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen aus BGBl. Nr. 800/1993 (Art. 2 MRG) (Übergang, Stichtage) | `z1_z2_z3_z6_grenzen`, `z4_grenzen`, `z5_bis_z10_grenzen`

namespace AustrianLawLean.MRG.Uebergang1993

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung vor nach)
open AustrianLawLean.MRG.Ausserkrafttreten (auchVorherBegruendet anhaengigZumStichtag Bestand wirksamkeitBleibt)

/-- Der Tag des Inkrafttretens des I. Abschnitts (Art. 2 Z 4 und 6 nennen den 1. März 1994). -/
def inkraft1994 : Datum := ⟨1994, 3, 1⟩

/-- Art. 2 Z 1 (BGBl. Nr. 800/1993):
    @key art2@NOR12160290/z1
    Soweit im Folgenden nichts anderes bestimmt ist (`abweichend`), gilt der I. Abschnitt auch für Miet- und Nutzungsverträge, die vor seinem Inkrafttreten geschlossen worden sind (Baustein `auchVorherBegruendet`). -/
def auchFruehereVertraege (abschluss tag : Datum) (abweichend : Bool) : Anwendung :=
  auchVorherBegruendet inkraft1994 abschluss tag abweichend

/-- Die Vertragsarten der Z 2. -/
inductive Vertragsart where
  /-- Hauptmietvertrag mit Wohnungseigentümern oder Wohnungseigentumsbewerbern über eine Wohnung der Ausstattungskategorie D (§ 15a Abs. 1 Z 4). -/
  | wohnungseigentuemerKategorieD
  /-- Vertrag mit dem Mieter oder Pächter eines ganzen Hauses. -/
  | ganzesHaus
  /-- Jeder andere Vertrag. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Art. 2 Z 2 Satz 1 und 2:
    @key art2@NOR12160290/z2/satz1
    @key art2@NOR12160290/z2/satz2
    Bei bestehenden Hauptmietverträgen mit Wohnungseigentümern oder -bewerbern über eine Wohnung der Kategorie D und bei Verträgen mit dem Mieter oder Pächter eines ganzen Hauses richtet sich die Auflösung des Mietvertrags nach den bisherigen §§ 29 bis 36
    (Satz 1); gleiches gilt für die Regeln über die Verwendung und Verrechnung des Hauptmietzinses (§§ 18 und 20; Satz 2). Bestehend: vor dem Inkrafttreten geschlossen. -/
def bisherigeRegelnFuerAltvertrag (abschluss : Datum) (art : Vertragsart) : Anwendung :=
  if vor abschluss inkraft1994 && art != .sonstiger then .bisherig else .ungeregelt

/-- Art. 2 Z 3:
    @key art2@NOR12160290/z3
    Ermäßigungen des Hauptmietzinses nach den bisherigen Regelungen des § 44 Abs. 2 und 3 MRG bleiben aufrecht (`.bleibtUnberuehrt`), wenn sie nach dem bisherigen Recht bestanden (`nachBisherigemRechtBestehend`); sonst sagt Z 3 nichts. -/
def ermaessigungBleibt (nachBisherigemRechtBestehend : Bool) : Anwendung :=
  if nachBisherigemRechtBestehend then .bleibtUnberuehrt else .ungeregelt

/-- Der Ausgang für vor dem Inkrafttreten entrichtete, noch nicht verbrauchte Erhaltungs- und Verbesserungsbeiträge (Z 4). -/
inductive Rueckerstattung where
  /-- Satz 1 und 2: Die Beiträge sind (noch) nicht zurückzuerstatten. -/
  | nichtZurueckzuerstatten
  /-- Satz 4: Die Beiträge sind bis spätestens zu diesem Tag zurückzuerstatten. -/
  | zurueckzuerstattenBis (frist : Datum)
  /-- Satz 5: § 45 MRG in der bisherigen Fassung gilt weiter für Verwendung, Verrechnung und Rückerstattung. -/
  | bisherigesRecht
  deriving DecidableEq, Repr

/-- Art. 2 Z 4 Satz 1, 2, 4 und 5:
    @key art2@NOR12160290/z4/satz1
    @key art2@NOR12160290/z4/satz2
    @key art2@NOR12160290/z4/satz4
    @key art2@NOR12160290/z4/satz5
    Der Stand am `tag`: Bis 31. Mai 1994 sind die Beiträge jedenfalls nicht zurückzuerstatten (Satz 1). Hat der Vermieter bis spätestens 31. Mai 1994 durch Anschlag im Haus erklärt, sämtliche noch nicht verbrauchten Beiträge bis spätestens 31. Dezember 1996
    vollständig zu verwenden (`anschlagAm`), sind sie auch danach nicht zurückzuerstatten (Satz 2), solange die Frist läuft oder er der Pflicht nachkam (`vollstaendigVerwendetAm`). Kommt er der Pflicht nicht bis 31. Dezember 1996 nach, sind sie bis spätestens 31. Jänner 1997 zurückzuerstatten
    (Satz 4). Gibt er bis 31. Mai 1994 keine Verpflichtungserklärung ab, gilt für Verwendung, Verrechnung und Rückerstattung § 45 MRG in der bisherigen Fassung weiter (Satz 5). -/
def rueckerstattung (anschlagAm vollstaendigVerwendetAm : Option Datum) (tag : Datum) : Rueckerstattung :=
  if Datum.le tag ⟨1994, 5, 31⟩ then .nichtZurueckzuerstatten
  else match anschlagAm with
    | none => .bisherigesRecht
    | some a =>
      if nach ⟨1994, 5, 31⟩ a then .bisherigesRecht
      else if Datum.le tag ⟨1996, 12, 31⟩ then .nichtZurueckzuerstatten
      else match vollstaendigVerwendetAm with
        | some v => if Datum.le v ⟨1996, 12, 31⟩ then .nichtZurueckzuerstatten else .zurueckzuerstattenBis ⟨1997, 1, 31⟩
        | none => .zurueckzuerstattenBis ⟨1997, 1, 31⟩

/-- Art. 2 Z 4 Satz 3:
    @key art2@NOR12160290/z4/satz3
    Kommt der Vermieter der Verwendungspflicht nach, darf er die zwischen 1. März 1994 und 31. Dezember 1996 verbrauchten Beiträge auch für Arbeiten verrechnen, deren Kosten bereits durch die anrechenbare Mietzinsreserve gedeckt wären (`ja`); sonst ordnet Satz 3 nichts an (`nein`). -/
def verrechnungAuchGedeckterArbeiten (pflichtErfuellt : Bool) (verbrauchtAm : Datum) : Wertung :=
  ofBool (pflichtErfuellt && Datum.le inkraft1994 verbrauchtAm && Datum.le verbrauchtAm ⟨1996, 12, 31⟩)

/-- Art. 2 Z 5 Satz 1 und 2:
    @key art2@NOR12160290/z5/satz1
    @key art2@NOR12160290/z5/satz2
    Eine vor dem Inkrafttreten geschlossene und nach den damaligen Bestimmungen rechtswirksame Vereinbarung über die Höhe des Mietzinses (oder ein Begehren nach § 46 Abs. 2 alt) behält ihre Rechtswirksamkeit; eine nach den damaligen Bestimmungen rechtsunwirksame bleibt rechtsunwirksam. -/
def mietzinsvereinbarung (abschluss : Datum) (damalsWirksam : Wertung) : Bestand :=
  wirksamkeitBleibt inkraft1994 abschluss damalsWirksam

/-- Art. 2 Z 6:
    @key art2@NOR12160290/z6
    § 18 Abs. 5 MRG gilt nicht für Mietverträge, die vor dem 1. März 1994 geschlossen wurden (`.neuGiltNicht`); für spätere ordnet Z 6 nichts an. -/
def p18Abs5 (abschluss : Datum) : Anwendung :=
  if vor abschluss inkraft1994 then .neuGiltNicht else .ungeregelt

/-- Ein Abrechnungszeitraum von `beginn` bis `ende`. -/
structure Zeitraum where
  /-- Erster Tag. -/
  beginn : Datum
  /-- Letzter Tag. -/
  ende : Datum
  deriving DecidableEq, Repr

/-- Art. 2 Z 7 und Z 9 (je Satz 1 und 2):
    @key art2@NOR12160290/z7/satz1
    @key art2@NOR12160290/z7/satz2
    @key art2@NOR12160290/z9/satz1
    @key art2@NOR12160290/z9/satz2
    § 20 Abs. 1 Z 1 lit b bis d (Z 7) und Z 2 lit e (Z 9) in der neuen Fassung sind nur auf Abrechnungszeiträume anzuwenden, die nach dem Inkrafttreten gelegen sind (`.neu`: Beginn nicht vor dem Inkrafttreten); für Zeiträume davor gilt die bisherige Fassung
    (`.bisherig`: Ende vor dem Inkrafttreten). Ein Zeitraum, der den Stichtag überspannt, ist vom Wortlaut nicht erfasst (`.ungeregelt`). -/
def abrechnungszeitraum (z : Zeitraum) : Anwendung :=
  if Datum.le inkraft1994 z.beginn then .neu
  else if vor z.ende inkraft1994 then .bisherig
  else .ungeregelt

/-- Art. 2 Z 8 Satz 1:
    @key art2@NOR12160290/z8/satz1
    § 20 Abs. 1 Z 1 lit g und § 27 Abs. 3 und 4 MRG in der neuen Fassung sind auf Leistungen, die vor dem 1. März 1994 erbracht wurden, nicht anzuwenden (`.neuGiltNicht`). -/
def leistungNeuGiltNicht (erbrachtAm : Datum) : Anwendung :=
  if vor erbrachtAm inkraft1994 then .neuGiltNicht else .ungeregelt

/-- Art. 2 Z 8 Satz 2:
    @key art2@NOR12160290/z8/satz2
    Auf Leistungen, die vor dem 1. März 1994 erbracht wurden, ist § 27 Abs. 3 und 4 MRG in der bisherigen Fassung anzuwenden (`.bisherig`). -/
def leistungBisherig (erbrachtAm : Datum) : Anwendung :=
  if vor erbrachtAm inkraft1994 then .bisherig else .ungeregelt

/-- Art. 2 Z 10 Satz 1:
    @key art2@NOR12160290/z10/satz1
    Die im Zeitpunkt des Inkrafttretens bei Gericht (der Gemeinde) anhängigen Verfahren sind, ausgenommen Verfahren nach Maßgabe der Z 4 (`nachZ4`), nach den bisherigen Bestimmungen durchzuführen (Baustein `anhaengigZumStichtag`). -/
def anhaengigeVerfahren (anhaengigGemacht : Datum) (beendet : Option Datum) (nachZ4 : Bool) : Anwendung :=
  if nachZ4 then .ungeregelt else anhaengigZumStichtag inkraft1994 anhaengigGemacht beendet

/-- Art. 2 Z 10 Satz 2:
    @key art2@NOR12160290/z10/satz2
    Die Regelung der Z 4 ist auch auf die im Zeitpunkt des Inkrafttretens noch nicht rechtskräftig abgeschlossenen Verfahren anzuwenden, sofern das Verfahren nach dem 30. Juni 1993 anhängig gemacht wurde. -/
def z4AufOffeneVerfahren (nochNichtRechtskraeftig : Bool) (anhaengigGemacht : Datum) : Anwendung :=
  if nochNichtRechtskraeftig && nach ⟨1993, 6, 30⟩ anhaengigGemacht then .neu else .ungeregelt

/-- **Befund (Z 1, 2, 3, 6):** Verträge vom 28. Februar 1994 sind vom I. Abschnitt erfasst, vom 1. März 1994 nicht; Wohnungseigentümer-D-Verträge und Ganzhausverträge vom 28. Februar 1994 behalten die bisherigen Auflösungsregeln, sonstige und spätere nicht;
    Ermäßigungen bleiben; § 18 Abs. 5 gilt nicht für Altverträge. -/
theorem z1_z2_z3_z6_grenzen :
    auchFruehereVertraege ⟨1994, 2, 28⟩ ⟨1994, 3, 1⟩ false = .neu ∧ auchFruehereVertraege ⟨1994, 3, 1⟩ ⟨1994, 3, 1⟩ false = .ungeregelt ∧
    bisherigeRegelnFuerAltvertrag ⟨1994, 2, 28⟩ .wohnungseigentuemerKategorieD = .bisherig ∧ bisherigeRegelnFuerAltvertrag ⟨1994, 2, 28⟩ .ganzesHaus = .bisherig ∧
    bisherigeRegelnFuerAltvertrag ⟨1994, 2, 28⟩ .sonstiger = .ungeregelt ∧ bisherigeRegelnFuerAltvertrag ⟨1994, 3, 1⟩ .ganzesHaus = .ungeregelt ∧
    ermaessigungBleibt true = .bleibtUnberuehrt ∧ ermaessigungBleibt false = .ungeregelt ∧
    p18Abs5 ⟨1994, 2, 28⟩ = .neuGiltNicht ∧ p18Abs5 ⟨1994, 3, 1⟩ = .ungeregelt := by
  decide

/-- **Befund (Z 4):** Bis 31. Mai 1994 nichts zurückzuerstatten; wer bis 31. Mai 1994 den Anschlag macht und bis 31. Dezember 1996 alles verwendet hat, muss nie zurückerstatten; wer bis 31. Dezember 1996 nicht alles verwendet hat, bis 31. Jänner 1997;
    ohne Anschlag oder bei Anschlag am 1. Juni 1994 gilt § 45 alt weiter; Verrechnung auch bereits gedeckter Arbeiten nur bei erfüllter Pflicht und Verbrauch zwischen 1. März 1994 und 31. Dezember 1996. -/
theorem z4_grenzen :
    rueckerstattung none none ⟨1994, 5, 31⟩ = .nichtZurueckzuerstatten ∧ rueckerstattung none none ⟨1994, 6, 1⟩ = .bisherigesRecht ∧
    rueckerstattung (some ⟨1994, 5, 31⟩) none ⟨1994, 6, 1⟩ = .nichtZurueckzuerstatten ∧ rueckerstattung (some ⟨1994, 6, 1⟩) none ⟨1994, 6, 2⟩ = .bisherigesRecht ∧
    rueckerstattung (some ⟨1994, 5, 31⟩) none ⟨1996, 12, 31⟩ = .nichtZurueckzuerstatten ∧ rueckerstattung (some ⟨1994, 5, 31⟩) none ⟨1997, 1, 1⟩ = .zurueckzuerstattenBis ⟨1997, 1, 31⟩ ∧
    rueckerstattung (some ⟨1994, 5, 31⟩) (some ⟨1996, 12, 31⟩) ⟨1997, 1, 1⟩ = .nichtZurueckzuerstatten ∧
    rueckerstattung (some ⟨1994, 5, 31⟩) (some ⟨1997, 1, 1⟩) ⟨1997, 1, 2⟩ = .zurueckzuerstattenBis ⟨1997, 1, 31⟩ ∧
    verrechnungAuchGedeckterArbeiten true ⟨1994, 3, 1⟩ = ja ∧ verrechnungAuchGedeckterArbeiten true ⟨1994, 2, 28⟩ = nein ∧
    verrechnungAuchGedeckterArbeiten true ⟨1996, 12, 31⟩ = ja ∧ verrechnungAuchGedeckterArbeiten true ⟨1997, 1, 1⟩ = nein ∧
    verrechnungAuchGedeckterArbeiten false ⟨1995, 1, 1⟩ = nein := by
  decide

/-- **Befund (Z 5, 7, 8, 9, 10):** Eine vor dem Inkrafttreten wirksame Mietzinsvereinbarung bleibt wirksam, eine unwirksame unwirksam, eine mit offener damaliger Wirksamkeit offen; Abrechnungszeiträume ab 1. März 1994 neu, bis 28. Februar 1994 bisherig, ein überspannender
    ungeregelt; Leistungen vor dem 1. März 1994 bisherig; anhängige Verfahren bisherig, außer nach Z 4; Z 4 auch für offene Verfahren, die nach dem 30. Juni 1993 anhängig gemacht wurden. -/
theorem z5_bis_z10_grenzen :
    mietzinsvereinbarung ⟨1994, 2, 28⟩ ja = .bleibtWirksam ∧ mietzinsvereinbarung ⟨1994, 2, 28⟩ nein = .bleibtUnwirksam ∧
    mietzinsvereinbarung ⟨1994, 2, 28⟩ offen = .offen ∧ mietzinsvereinbarung ⟨1994, 3, 1⟩ ja = .ungeregelt ∧
    abrechnungszeitraum ⟨⟨1994, 3, 1⟩, ⟨1994, 12, 31⟩⟩ = .neu ∧ abrechnungszeitraum ⟨⟨1993, 1, 1⟩, ⟨1993, 12, 31⟩⟩ = .bisherig ∧
    abrechnungszeitraum ⟨⟨1994, 1, 1⟩, ⟨1994, 12, 31⟩⟩ = .ungeregelt ∧ abrechnungszeitraum ⟨⟨1993, 3, 1⟩, ⟨1994, 2, 28⟩⟩ = .bisherig ∧
    leistungNeuGiltNicht ⟨1994, 2, 28⟩ = .neuGiltNicht ∧ leistungNeuGiltNicht ⟨1994, 3, 1⟩ = .ungeregelt ∧
    leistungBisherig ⟨1994, 2, 28⟩ = .bisherig ∧ leistungBisherig ⟨1994, 3, 1⟩ = .ungeregelt ∧
    anhaengigeVerfahren ⟨1994, 2, 28⟩ none false = .bisherig ∧ anhaengigeVerfahren ⟨1994, 3, 1⟩ none false = .ungeregelt ∧
    anhaengigeVerfahren ⟨1994, 2, 28⟩ none true = .ungeregelt ∧
    z4AufOffeneVerfahren true ⟨1993, 7, 1⟩ = .neu ∧ z4AufOffeneVerfahren true ⟨1993, 6, 30⟩ = .ungeregelt ∧ z4AufOffeneVerfahren false ⟨1993, 7, 1⟩ = .ungeregelt := by
  decide

end AustrianLawLean.MRG.Uebergang1993
