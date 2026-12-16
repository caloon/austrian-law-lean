import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten
import AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege
import AustrianLawLean.MRG.Uebergang2021

/-!
# Übergangsregelung zur Mietrechtsnovelle 2001 (§§ 49d, 49e, 49f, 49g, 49h, 49i MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 49d (`NOR40026138`), § 49e (`NOR40080546`), § 49f (`NOR40105105`), § 49g (`NOR40167130`), § 49h (`NOR40204984`), § 49i (`NOR40258240`).

Zitate:
* **§ 49d MRG:**
  * § 49d Abs 1: „Die Änderungen der §§ 1, 2, 9, 16, 20, 30, 37 und 45 durch die Mietrechtsnovelle 2001, BGBl. I Nr. 161/2001, treten mit 1. Jänner 2002 in Kraft.“
  * § 49d Abs 2: „§ 1 Abs. 2 und 4, § 16 und § 30 Abs. 2 jeweils in der Fassung der Mietrechtsnovelle 2001, BGBl. I Nr. 161/2001, gelten für Mietverträge, die nach dem 31. Dezember 2001 geschlossen wurden.“
  * § 49d Abs 3 Satz 1: „Ein Erhaltungs- und Verbesserungsbeitrag, der vor dem 1. Jänner 2002 eingehoben wurde, ist bei der Anhebung des Hauptmietzinses gemäß § 45 in der Fassung der Mietrechtsnovelle 2001, BGBl. I Nr. 161/2001, durch Hinzurechnung zum bisherigen Hauptmietzins zu berücksichtigen, sodass eine Anhebung nur zulässig ist, soweit die Summe aus dem bisherigen Hauptmietzins und dem Erhaltungs- und Verbesserungsbeitrag unter dem jeweils anzuwendenden Betrag nach § 45 Abs. 1 liegt.“
  * § 49d Abs 3 Satz 2: „Ein Erhaltungs- und Verbesserungsbeitrag, der nach dem 28. Februar 1994 und vor dem 1. Jänner 2002 eingehoben wurde, gilt ab 1. Jänner 2002 als Teil des Hauptmietzinses; ein nach dem 28. Februar 1994 und vor dem 1. Jänner 2002 gestelltes Verlangen des Vermieters nach Entrichtung eines Erhaltungs- und Verbesserungsbeitrags gilt ab 1. Jänner 2002 als Anhebungsbegehren gemäß § 45 in der Fassung der Mietrechtsnovelle 2001, BGBl. I Nr. 161/2001.“
  * § 49d Abs 4: „Im Übrigen ist die Mietrechtsnovelle 2001, BGBl. I Nr. 161/2001, ab dem 1. Jänner 2002 auch auf Mietverträge anzuwenden, die vor ihrem In-Kraft-Treten geschlossen worden sind.“
* **§ 49e MRG:**
  * § 49e Abs 1: „Die Änderungen der §§ 1, 3, 6, 8, 10, 12, 12a, 14, 15a, 16, 20, 29, 33, 37, 45, 46 und 46a durch die Wohnrechtsnovelle 2006, BGBl. I Nr. 124, treten mit 1. Oktober 2006 in Kraft.“
  * § 49e Abs 2 Satz 1: „§ 1 Abs. 4 Z 2 in der Fassung der Wohnrechtsnovelle 2006 gilt“
  * § 49e Abs 2 Z 1: „in Ansehung von Mietgegenständen, die durch einen nicht mit einem Dachbodenausbau verbundenen Aufbau neu errichtet worden sind, für Mietverträge, die nach dem 30. September 2006 geschlossen wurden,“
  * § 49e Abs 2 Z 2: „im Übrigen jedoch für Mietverträge, die nach dem 31. Dezember 2001 geschlossen wurden.“
  * § 49e Abs 3: „§ 1 Abs. 4 Z 2a, § 12 Abs. 3, § 14 Abs. 3 und § 15a Abs. 1 und 2 jeweils in der Fassung der Wohnrechtsnovelle 2006 gelten für Mietverträge, die nach dem 30. September 2006 geschlossen wurden.“
  * § 49e Abs 4: „§ 10 Abs. 4 und 4a in der Fassung der Wohnrechtsnovelle 2006 ist anzuwenden, wenn der Mietvertrag nach dem 30. September 2006 aufgelöst wird.“
  * § 49e Abs 5: „§ 12a Abs. 2, § 16 Abs. 9, § 45 Abs. 1 und 2, § 46 Abs. 2 und § 46a Abs. 6 jeweils in der Fassung der Wohnrechtsnovelle 2006 sind auch anzuwenden, wenn die Anhebung vor dem 1. Oktober 2006 stattgefunden hat, doch beginnt die dreijährige Frist in diesen Fällen – ausgenommen jene nach § 16 Abs. 9 – erst mit 1. Oktober 2006 zu laufen.“
  * § 49e Abs 6 Satz 1: „§ 20 Abs. 1 Z 2 lit. f in der Fassung der Wohnrechtsnovelle 2006 ist auf die die Kalenderjahre nach 2004 betreffenden Hauptmietzinsabrechnungen anzuwenden.“
  * § 49e Abs 6 Satz 2: „Auf die die Kalenderjahre vor 2005 betreffenden Hauptmietzinsabrechnungen ist § 20 Abs. 1 Z 2 lit. f in der Fassung vor der Aufhebung durch das Erkenntnis des Verfassungsgerichtshofs vom 11. Dezember 2003, kundgemacht in BGBl. I Nr. 2/2004, anzuwenden.“
  * § 49e Abs 7 Satz 1: „§ 29 Abs. 3 in der Fassung der Wohnrechtsnovelle 2006 ist anzuwenden, wenn die wirksam vereinbarte oder durch Vereinbarung verlängerte Vertragsdauer nach dem 30. September 2006 endet.“
  * § 49e Abs 7 Satz 2: „§ 29 Abs. 4a, 4b und 4c sowie § 34 Abs. 5 jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 sind nicht mehr anzuwenden, wenn die wirksam vereinbarte oder durch Vereinbarung verlängerte Vertragsdauer nach dem 30. September 2006 endet.“
  * § 49e Abs 8: „§ 33 Abs. 1 in der Fassung der Wohnrechtsnovelle 2006 ist auf Kündigungserklärungen anzuwenden, die nach dem 30. September 2006 abgegeben werden.“
  * § 49e Abs 9: „Im Übrigen ist die Wohnrechtsnovelle 2006 ab dem 1. Oktober 2006 auch auf Mietverträge anzuwenden, die vor dem 1. Oktober 2006 geschlossen worden sind.“
* **§ 49f MRG:**
  * § 49f Abs 1: „§ 16b sowie die Änderungen der §§ 1, 29 und 37 durch die Wohnrechtsnovelle 2009, BGBl. I Nr. 25/2009, treten mit 1. April 2009 in Kraft; die Änderung des § 20 durch diese Novelle tritt mit 1. Jänner 2009 in Kraft.“
  * § 49f Abs 2 Satz 1: „Die Wohnrechtsnovelle 2009 ist ab dem 1. April 2009 auch auf Mietverträge anzuwenden, die vor dem 1. April 2009 geschlossen worden sind.“
  * § 49f Abs 2 Satz 2: „Hat im Fall eines vor dem 1. April 2009 geschlossenen Mietvertrags der Vermieter die von ihm entgegengenommene Kaution nicht in der in § 16b Abs. 1 vorgesehenen Weise veranlagt, so hat er dies bis 30. September 2009 nachzuholen.“
  * § 49f Abs 3 Satz 1: „§ 16b Abs. 4 und § 37 Abs. 1 in der Fassung der Wohnrechtsnovelle 2009, BGBl. I Nr. 25/2009, sind anzuwenden, wenn die Sache nach dem 31. März 2009 anhängig geworden ist.“
  * § 49f Abs 3 Satz 2: „Alle vorher anhängig gewordenen Verfahren sind im streitigen Verfahren weiterzuführen.“
* **§ 49g MRG:**
  * § 49g Abs 1: „Die Änderungen der §§ 3, 8, und 16 durch die Wohnrechtsnovelle 2015, BGBl. I Nr. 100/2014, treten mit 1. Jänner 2015 in Kraft.“
  * § 49g Abs 2: „§ 3 Abs. 2 und § 8 Abs. 2 jeweils in der Fassung der Wohnrechtsnovelle 2015 sind auch in gerichtlichen Verfahren anzuwenden, die am 1. Jänner 2015 bereits anhängig geworden, aber noch nicht rechtskräftig entschieden worden sind.“
  * § 49g Abs 3: „Im Übrigen ist die Wohnrechtsnovelle 2015 ab ihrem Inkrafttreten auch auf Mietverträge anzuwenden, die vor dem 1. Jänner 2015 geschlossen wurden.“
* **§ 49h MRG:**
  * § 49h: „§ 37 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2018, tritt mit 1. August 2018 in Kraft und ist auf Verfahren anzuwenden, die nach dem 31. Juli 2018 anhängig sind oder anhängig werden.“
* **§ 49i MRG:**
  * § 49i Abs 1: „Die Änderungen des § 16 durch das 3. Mietrechtliche Inflationslinderungsgesetz treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 49i Abs 2 Satz 1: „§ 16 Abs. 6 in der Fassung des 3. Mietrechtlichen Inflationslinderungsgesetzes, BGBl. I Nr. 176/2023, gilt für Valorisierungen nach der am 1. Juli 2023 mietrechtlich wirksam gewordenen Erhöhung (BGBl. II Nr. 170/2023); für die am 1. Juli 2023 wirksam gewordene Erhöhung und für Valorisierungen vor diesem Zeitpunkt bleibt die bisherige Rechtslage weiter anwendbar.“
  * § 49i Abs 2 Satz 2: „§ 16 Abs. 6a MRG bleibt für die nach dieser Bestimmung vorgenommenen Valorisierungen weiter anwendbar.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gelesen sind die hier aufgeführten Rechtssätze; RS0125840 (Erlöschen der Anhebung bei Abbruchbewilligung) wurde nicht übernommen. Zu den §§ 49f, 49h und 49i hat die Abfrage im RIS keine Treffer ergeben (das heißt nur: unter dieser Norm ist nichts verzeichnet). VwGH und VfGH nicht abgefragt.
Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 49d (4 Treffer), § 49e (2 Treffer), § 49f (0 Treffer), § 49g (1 Treffer), § 49h (0 Treffer), § 49i (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 49d, OGH **RS0125841** (`ECLI:AT:OGH0002:2010:RS0125841`, 5Ob55/10i; 2010-03-25): »Mit dem letzten Halbsatz des § 49d Abs 3 MRG ist klargestellt, dass ein „Verlangen“, wie es bisher der gesetzlichen Terminologie entsprach, nun automatisch als „Anhebungsbegehren“ iSd neuen § 45 MRG zu qualifizieren ist, es also keines neuerlichen Anhebungsbegehrens bedarf.«
* § 49d, OGH **RS0125426** (`ECLI:AT:OGH0002:2009:RS0125426`, 1Ob180/09s; 2009-10-13): »Mietverträge über Einfamilienhäuser, die vor Ablauf des 31. 12. 2001 geschlossen und nach diesem Zeitpunkt stillschweigend verlängert wurden, fallen weiterhin in den Teilanwendungsbereich des MRG im Sinne der Fassung des § 1 MRG vor der MRN 2001.«
* § 49d, OGH **RS0120288** (`ECLI:AT:OGH0002:2005:RS0120288`, 5Ob145/05t; 2005-10-04): »Der bisherige Hauptmietzins, der für die 15-tel Anhebung nach §46a Abs2 MRG maßgeblich ist, umfasst nach der MRN 2001 auch den Erhaltungs- und Verbesserungsbeitrag mit. Darauf ist, sofern vom Vermieter geltend gemacht, bei der alljährlich vorzunehmenden Ermittlung des Anhebungsbetrags Bedacht zu nehmen, was zu einer entsprechenden Änderung der Fünfzehntelschritte führt.«
* § 49e, OGH **RS0130829** (`ECLI:AT:OGH0002:2016:RS0130829`, 3Ob85/15v; 2016-03-16): »Wegen des Fehlens einer der § 43 Abs 2 MRG vergleichbaren intertemporalen Spezialnorm in der Übergangsregelung der WRN 2006 zählt die Beseitigung erheblicher Gesundheitsgefährdungen, die vom Mietgegenstand ausgehen, seit 1. Oktober 2006 auch dann zu den dem Vermieter zwingend zugewiesenen Erhaltungspflichten, wenn bei vor diesem Zeitpunkt abgeschlossenen Verträgen zunächst zulässigerweise anderes vereinbart wurde; gegenteilige Erhaltungsvereinbarungen, die auch in diesem Umfang die Erhaltungspflicht auf den Mieter überwälzen wollen, sind unwirksam geworden.«
* § 49e, OGH **RS0127617** (`ECLI:AT:OGH0002:2011:RS0127617`, 2Ob196/11d; 2011-12-22): »Die Regelung des § 29 Abs 3 lit b MRG idF WRN 2006 führt im Fall des erstmaligen Eintritts einer relocatio tacita nach dem Ablauf eines wirksam vereinbarten Endtermins zu einem auch für den Vermieter durchsetzbaren neuen Endtermin nach drei Jahren.«
* § 49g, OGH **RS0130820** (`ECLI:AT:OGH0002:2016:RS0130820`, 4Ob101/16f; 2016-05-24): »Hat der Mieter bereits vor Inkrafttreten des § 3 Abs 2 Z 2a MRG idF der WRN 2015 den Aufwand zur Erhaltung von mitvermieteten Wärmebereitungsgeräten getragen, kann ein Aufwandersatzanspruch nach §§ 1097, 1036 ABGB nicht auf die damals noch nicht in Geltung stehende, den Vermieter treffende Erhaltungspflicht gestützt werden.«

**Einordnung:** RS0125841 (das „Verlangen“ gilt als Anhebungsbegehren) und RS0120288 (der bisherige Hauptmietzins umfasst nach der Mietrechtsnovelle 2001 auch den Erhaltungs- und Verbesserungsbeitrag) bestätigen § 49d Abs 3 (`verlangenAlsAnhebung`, `beitragAlsMietzins`, `anhebungZulaessig`). RS0125426 und RS0130829 betreffen die Anwendung der Novellen auf früher geschlossene Verträge, RS0127617 und RS0130820 Einzelfragen der Neufassungen; sie sind nicht als eigene Sätze modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 49d Abs 3 Satz 2 nennt Beiträge, die „nach dem 28. Februar 1994 und vor dem 1. Jänner 2002“ eingehoben wurden; das Modell nimmt die Tage 1. März 1994 bis 31. Dezember 2001 (`abs49d_grenzen`).
* § 49e Abs 5 lässt die dreijährige Frist „mit 1. Oktober 2006“ beginnen, wenn die Anhebung früher stattfand; für eine Anhebung am 1. Oktober 2006 oder später sagt die Bestimmung nichts; das Modell nimmt den späteren der beiden Tage (`abs49e_grenzen`).
* § 49g Abs 2 nennt Verfahren, die am 1. Jänner 2015 „bereits anhängig geworden, aber noch nicht rechtskräftig entschieden“ sind; ob eine am 1. Jänner 2015 eintretende Rechtskraft noch erfasst ist, sagt der Wortlaut nicht (das Modell: nicht erfasst, `abs49g_grenzen`).
* § 49i Abs 1 knüpft an die Kundmachung an; der Tag der Kundmachung steht nicht im Text und ist Eingabe.

## Befunde

* **Mietrechtsnovelle 2001 (§ 49d; `abs49d_grenzen`):** Ab 1. Jänner 2002; Beiträge werden dem bisherigen Zins zugerechnet, Verlangen gelten als Anhebungsbegehren.
* **Wohnrechtsnovelle 2006 (§ 49e; `abs49e_grenzen`):** Ab 1. Oktober 2006; Verträge nach dem 30. September 2006 neu, der spätere Fristbeginn bei Anhebungen vor dem Stichtag.
* **Wohnrechtsnovelle 2009 (§ 49f; `abs49f_grenzen`):** Ab 1. April 2009 (§ 20 ab 1. Jänner 2009); Nachholen der Kautionsveranlagung bis 30. September 2009.
* **Wohnrechtsnovelle 2015 und folgende (§§ 49g bis 49i; `abs49g_grenzen`, `abs49h_i_grenzen`):** Stichtage 1. Jänner 2015, 1. August 2018 und 1. Juli 2023.

**Annahmen:** Alle Tage sind Eingaben ohne Voreinstellung. Beträge sind in Cent je Quadratmeter. Der Tag der Kundmachung des 3. Mietrechtlichen Inflationslinderungsgesetzes ist Eingabe (`inkraft2023`).

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49d, 49e, 49f, 49g, 49h, 49i MRG (Übergangsrecht 2001 bis 2023), OGH RS0125841, RS0120288 u. a. | `inkraft2002_tag`, `abs49d_grenzen`, `inkraft2006_tag`, `abs49e_grenzen`, `abs49f_grenzen`, `inkraft2015_tag`, `abs49g_grenzen`, `abs49h_i_grenzen`

namespace AustrianLawLean.MRG.UebergangsregelungMietrechtsnovelle

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung vor nach)
open AustrianLawLean.MRG.Ausserkrafttreten (auchVorherBegruendet neuWennNach neuNachSonstBisherig neuWennAnhaengigNach)
open AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege (fristbeginnAnhebung)
open AustrianLawLean.MRG.Uebergang2021 (abs6aBleibtAnwendbar)

/-! ## § 49d: Mietrechtsnovelle 2001 (BGBl. I Nr. 161/2001) -/

/-- Inkrafttreten nach § 49d Abs 1 und Abs 4. -/
def inkraft2002 : Datum := ⟨2002, 1, 1⟩

/-- § 49d Abs 1 MRG:
    @key p49d/abs1
    Die Änderungen der §§ 1, 2, 9, 16, 20, 30, 37 und 45 treten mit 1. Jänner 2002 in Kraft. -/
theorem inkraft2002_tag : inkraft2002 = ⟨2002, 1, 1⟩ := rfl

/-- § 49d Abs 2 MRG:
    @key p49d/abs2
    § 1 Abs 2 und 4, § 16 und § 30 Abs 2 in der neuen Fassung gelten für Mietverträge, die nach dem 31. Dezember 2001 geschlossen wurden (`neuWennNach`). -/
def neuFuerVertraegeNach2001 (abschluss : Datum) : Anwendung := neuWennNach ⟨2001, 12, 31⟩ abschluss

/-- § 49d Abs 3 Satz 1 MRG:
    @key p49d/abs3/satz1
    Ein vor dem 1. Jänner 2002 eingehobener Erhaltungs- und Verbesserungsbeitrag (`evb`) ist bei der Anhebung nach § 45 dem bisherigen Hauptmietzins hinzuzurechnen; die Anhebung ist nur zulässig, soweit die Summe unter dem anzuwendenden Betrag (`betrag`) liegt. Die zulässige Anhebung ist der Unterschied (Beträge in Cent je Quadratmeter). -/
def moeglicheAnhebung (bisher evb betrag : Nat) : Nat := betrag - (bisher + evb)

/-- § 49d Abs 3 Satz 1 MRG, Folge:
    @key p49d/abs3/satz1
    Eine Anhebung ist nur zulässig, wenn die Summe aus bisherigem Hauptmietzins und Beitrag unter dem Betrag liegt. -/
def anhebungZulaessig (bisher evb betrag : Nat) : Bool := decide (bisher + evb < betrag)

/-- § 49d Abs 3 Satz 2 MRG, erster Halbsatz:
    @key p49d/abs3/satz2
    Ein nach dem 28. Februar 1994 und vor dem 1. Jänner 2002 eingehobener Beitrag gilt ab 1. Jänner 2002 als Teil des Hauptmietzinses (`ja`); sonst sagt die Bestimmung nichts (`offen`). -/
def beitragAlsMietzins (eingehobenAm tag : Datum) : Wertung :=
  if Datum.le ⟨1994, 3, 1⟩ eingehobenAm && Datum.lt eingehobenAm inkraft2002 && Datum.le inkraft2002 tag then ja else offen

/-- § 49d Abs 3 Satz 2 MRG, zweiter Halbsatz:
    @key p49d/abs3/satz2
    Ein im selben Zeitfenster gestelltes Verlangen nach einem Beitrag gilt ab 1. Jänner 2002 als Anhebungsbegehren nach § 45 (`ja`); sonst `offen`. -/
def verlangenAlsAnhebung (verlangtAm tag : Datum) : Wertung := beitragAlsMietzins verlangtAm tag

/-- § 49d Abs 4 MRG:
    @key p49d/abs4
    Im Übrigen gilt die Novelle ab 1. Jänner 2002 auch für früher geschlossene Verträge (Baustein `auchVorherBegruendet`). -/
def auchFruehereVertraege2002 (abschluss tag : Datum) (abweichend : Bool) : Anwendung :=
  auchVorherBegruendet inkraft2002 abschluss tag abweichend

theorem abs49d_grenzen :
    neuFuerVertraegeNach2001 ⟨2002, 1, 1⟩ = .neu ∧ neuFuerVertraegeNach2001 ⟨2001, 12, 31⟩ = .ungeregelt ∧
    moeglicheAnhebung 100 50 175 = 25 ∧ moeglicheAnhebung 100 75 175 = 0 ∧ moeglicheAnhebung 100 80 175 = 0 ∧
    anhebungZulaessig 100 74 175 = true ∧ anhebungZulaessig 100 75 175 = false ∧ anhebungZulaessig 175 0 175 = false ∧
    beitragAlsMietzins ⟨1994, 3, 1⟩ ⟨2002, 1, 1⟩ = ja ∧ beitragAlsMietzins ⟨1994, 2, 28⟩ ⟨2002, 1, 1⟩ = offen ∧
    beitragAlsMietzins ⟨2001, 12, 31⟩ ⟨2002, 1, 1⟩ = ja ∧ beitragAlsMietzins ⟨2002, 1, 1⟩ ⟨2002, 1, 1⟩ = offen ∧
    beitragAlsMietzins ⟨2001, 12, 31⟩ ⟨2001, 12, 31⟩ = offen ∧
    verlangenAlsAnhebung ⟨1995, 1, 1⟩ ⟨2002, 1, 1⟩ = ja ∧ verlangenAlsAnhebung ⟨2002, 1, 1⟩ ⟨2002, 1, 1⟩ = offen ∧
    auchFruehereVertraege2002 ⟨2001, 12, 31⟩ ⟨2002, 1, 1⟩ false = .neu ∧ auchFruehereVertraege2002 ⟨2001, 12, 31⟩ ⟨2002, 1, 1⟩ true = .ungeregelt ∧
    auchFruehereVertraege2002 ⟨2002, 1, 1⟩ ⟨2002, 1, 1⟩ false = .ungeregelt := by
  decide

/-! ## § 49e: Wohnrechtsnovelle 2006 (BGBl. I Nr. 124/2006) -/

/-- Inkrafttreten nach § 49e Abs 1 und Abs 9. -/
def inkraft2006 : Datum := ⟨2006, 10, 1⟩

/-- § 49e Abs 1 MRG:
    @key p49e/abs1
    Die aufgezählten Änderungen treten mit 1. Oktober 2006 in Kraft. -/
theorem inkraft2006_tag : inkraft2006 = ⟨2006, 10, 1⟩ := rfl

/-- § 49e Abs 2 Satz 1, Z 1 und Z 2 MRG:
    @key p49e/abs2/satz1
    @key p49e/abs2/z1
    @key p49e/abs2/z2
    § 1 Abs 4 Z 2: Für Mietgegenstände aus einem Aufbau ohne Dachbodenausbau (`aufbauOhneDachboden`) gilt die neue Fassung für Mietverträge nach dem 30. September 2006, im Übrigen für solche nach dem 31. Dezember 2001. -/
def p1Abs4Z2 (aufbauOhneDachboden : Bool) (abschluss : Datum) : Anwendung :=
  if aufbauOhneDachboden then neuWennNach ⟨2006, 9, 30⟩ abschluss else neuWennNach ⟨2001, 12, 31⟩ abschluss

/-- § 49e Abs 3 MRG:
    @key p49e/abs3
    § 1 Abs 4 Z 2a, § 12 Abs 3, § 14 Abs 3 und § 15a Abs 1 und 2 gelten für Mietverträge, die nach dem 30. September 2006 geschlossen wurden (`neuWennNach`). -/
def neuFuerVertraegeNach2006 (abschluss : Datum) : Anwendung := neuWennNach ⟨2006, 9, 30⟩ abschluss

/-- § 49e Abs 4 MRG:
    @key p49e/abs4
    § 10 Abs 4 und 4a gelten, wenn der Mietvertrag nach dem 30. September 2006 aufgelöst wird (`neuWennNach`). -/
def p10Abs4 (aufgeloestAm : Datum) : Anwendung := neuWennNach ⟨2006, 9, 30⟩ aufgeloestAm

/-- § 49e Abs 5 MRG:
    @key p49e/abs5
    Die neuen Fristen gelten auch, wenn die Anhebung vor dem 1. Oktober 2006 stattgefunden hat; die dreijährige Frist beginnt dann erst mit dem 1. Oktober 2006 (sonst, wie in `fristbeginnAnhebung`, mit dem Anhebungsbegehren), außer bei der Frist nach § 16 Abs 9 (`none`: die Regel steht in § 16 Abs 9). -/
def fristbeginn (anhebungAm : Datum) (nachP16Abs9 : Bool) : Option Datum :=
  if nachP16Abs9 then none else some (if Datum.lt anhebungAm inkraft2006 then inkraft2006 else fristbeginnAnhebung anhebungAm)

/-- § 49e Abs 6 Satz 1 und 2 MRG:
    @key p49e/abs6/satz1
    @key p49e/abs6/satz2
    § 20 Abs 1 Z 2 lit f in der neuen Fassung gilt für Hauptmietzinsabrechnungen der Kalenderjahre nach 2004 (`.neu`), für die Jahre vor 2005 die Fassung vor der Aufhebung durch den Verfassungsgerichtshof (`.bisherig`). -/
def p20Abs1Z2litF (kalenderjahr : Nat) : Anwendung := if 2004 < kalenderjahr then .neu else .bisherig

/-- § 49e Abs 7 Satz 1 MRG:
    @key p49e/abs7/satz1
    § 29 Abs 3 in der neuen Fassung gilt, wenn die Vertragsdauer nach dem 30. September 2006 endet (`neuWennNach`). -/
def p29Abs3 (vertragsdauerEnde : Datum) : Anwendung := neuWennNach ⟨2006, 9, 30⟩ vertragsdauerEnde

/-- § 49e Abs 7 Satz 2 MRG:
    @key p49e/abs7/satz2
    § 29 Abs 4a, 4b, 4c und § 34 Abs 5 in der Fassung von 1997 sind nicht mehr anzuwenden, wenn die Vertragsdauer nach dem 30. September 2006 endet (`nein`); sonst sagt Satz 2 nichts (`offen`). -/
def fassung1997Anwendbar (vertragsdauerEnde : Datum) : Wertung :=
  if nach ⟨2006, 9, 30⟩ vertragsdauerEnde then nein else offen

/-- § 49e Abs 8 MRG:
    @key p49e/abs8
    § 33 Abs 1 gilt für Kündigungserklärungen, die nach dem 30. September 2006 abgegeben werden (`neuWennNach`). -/
def p33Abs1 (abgegebenAm : Datum) : Anwendung := neuWennNach ⟨2006, 9, 30⟩ abgegebenAm

/-- § 49e Abs 9 MRG:
    @key p49e/abs9
    Im Übrigen gilt die Wohnrechtsnovelle 2006 ab dem 1. Oktober 2006 auch für früher geschlossene Verträge (Baustein `auchVorherBegruendet`). -/
def auchFruehereVertraege2006 (abschluss tag : Datum) (abweichend : Bool) : Anwendung :=
  auchVorherBegruendet inkraft2006 abschluss tag abweichend

theorem abs49e_grenzen :
    p1Abs4Z2 true ⟨2006, 10, 1⟩ = .neu ∧ p1Abs4Z2 true ⟨2006, 9, 30⟩ = .ungeregelt ∧
    p1Abs4Z2 false ⟨2002, 1, 1⟩ = .neu ∧ p1Abs4Z2 false ⟨2001, 12, 31⟩ = .ungeregelt ∧
    neuFuerVertraegeNach2006 ⟨2006, 10, 1⟩ = .neu ∧ neuFuerVertraegeNach2006 ⟨2006, 9, 30⟩ = .ungeregelt ∧
    p10Abs4 ⟨2006, 10, 1⟩ = .neu ∧ p10Abs4 ⟨2006, 9, 30⟩ = .ungeregelt ∧
    fristbeginn ⟨2006, 5, 1⟩ false = some ⟨2006, 10, 1⟩ ∧ fristbeginn ⟨2006, 9, 30⟩ false = some ⟨2006, 10, 1⟩ ∧ fristbeginn ⟨2006, 10, 1⟩ false = some ⟨2006, 10, 1⟩ ∧
    fristbeginn ⟨2006, 11, 1⟩ false = some ⟨2006, 11, 1⟩ ∧ fristbeginn ⟨2006, 5, 1⟩ true = none ∧
    p20Abs1Z2litF 2005 = .neu ∧ p20Abs1Z2litF 2004 = .bisherig ∧
    p29Abs3 ⟨2006, 10, 1⟩ = .neu ∧ p29Abs3 ⟨2006, 9, 30⟩ = .ungeregelt ∧
    fassung1997Anwendbar ⟨2006, 10, 1⟩ = nein ∧ fassung1997Anwendbar ⟨2006, 9, 30⟩ = offen ∧
    p33Abs1 ⟨2006, 10, 1⟩ = .neu ∧ p33Abs1 ⟨2006, 9, 30⟩ = .ungeregelt ∧
    auchFruehereVertraege2006 ⟨2006, 9, 30⟩ ⟨2006, 10, 1⟩ false = .neu ∧ auchFruehereVertraege2006 ⟨2006, 9, 30⟩ ⟨2006, 10, 1⟩ true = .ungeregelt ∧
    auchFruehereVertraege2006 ⟨2006, 10, 1⟩ ⟨2006, 10, 1⟩ false = .ungeregelt := by
  decide

/-! ## § 49f: Wohnrechtsnovelle 2009 (BGBl. I Nr. 25/2009) -/

/-- Die in § 49f Abs 1 genannten Änderungen. -/
inductive Aenderung2009 where
  /-- § 16b, §§ 1, 29 und 37. -/
  | uebrige
  /-- § 20. -/
  | p20
  deriving DecidableEq, Repr

/-- § 49f Abs 1 MRG:
    @key p49f/abs1
    § 16b und die Änderungen der §§ 1, 29 und 37 treten mit 1. April 2009 in Kraft, die Änderung des § 20 mit 1. Jänner 2009. -/
def inkraft2009 : Aenderung2009 → Datum
  | .uebrige => ⟨2009, 4, 1⟩
  | .p20 => ⟨2009, 1, 1⟩

/-- § 49f Abs 2 Satz 1 MRG:
    @key p49f/abs2/satz1
    Die Novelle gilt ab 1. April 2009 auch für früher geschlossene Verträge (Baustein `auchVorherBegruendet`). -/
def auchFruehereVertraege2009 (abschluss tag : Datum) (abweichend : Bool) : Anwendung :=
  auchVorherBegruendet ⟨2009, 4, 1⟩ abschluss tag abweichend

/-- § 49f Abs 2 Satz 2 MRG:
    @key p49f/abs2/satz2
    Hat der Vermieter bei einem vor dem 1. April 2009 geschlossenen Vertrag die Kaution nicht in der vorgesehenen Weise veranlagt (`veranlagt` falsch), muss er das bis 30. September 2009 nachholen: Ergebnis ist der letzte Tag der Nachholfrist; sonst keine Pflicht (`none`). -/
def nachholfrist (abschluss : Datum) (veranlagt : Bool) : Option Datum :=
  if vor abschluss ⟨2009, 4, 1⟩ && !veranlagt then some ⟨2009, 9, 30⟩ else none

/-- § 49f Abs 3 Satz 1 MRG:
    @key p49f/abs3/satz1
    § 16b Abs 4 und § 37 Abs 1 gelten, wenn die Sache nach dem 31. März 2009 anhängig geworden ist (`neuWennNach`). -/
def neuFuerSachenNach2009 (anhaengigAm : Datum) : Anwendung := neuWennNach ⟨2009, 3, 31⟩ anhaengigAm

/-- § 49f Abs 3 Satz 2 MRG:
    @key p49f/abs3/satz2
    Alle vorher anhängig gewordenen Verfahren sind im streitigen Verfahren weiterzuführen (`ja`); für später anhängig gewordene sagt Satz 2 nichts (`offen`). -/
def streitigWeiterfuehren (anhaengigAm : Datum) : Wertung :=
  if vor anhaengigAm ⟨2009, 4, 1⟩ then ja else offen

theorem abs49f_grenzen :
    inkraft2009 .uebrige = ⟨2009, 4, 1⟩ ∧ inkraft2009 .p20 = ⟨2009, 1, 1⟩ ∧
    auchFruehereVertraege2009 ⟨2009, 3, 31⟩ ⟨2009, 4, 1⟩ false = .neu ∧ auchFruehereVertraege2009 ⟨2009, 3, 31⟩ ⟨2009, 4, 1⟩ true = .ungeregelt ∧
    auchFruehereVertraege2009 ⟨2009, 4, 1⟩ ⟨2009, 4, 1⟩ false = .ungeregelt ∧
    nachholfrist ⟨2009, 3, 31⟩ false = some ⟨2009, 9, 30⟩ ∧ nachholfrist ⟨2009, 3, 31⟩ true = none ∧ nachholfrist ⟨2009, 4, 1⟩ false = none ∧
    neuFuerSachenNach2009 ⟨2009, 4, 1⟩ = .neu ∧ neuFuerSachenNach2009 ⟨2009, 3, 31⟩ = .ungeregelt ∧
    streitigWeiterfuehren ⟨2009, 3, 31⟩ = ja ∧ streitigWeiterfuehren ⟨2009, 4, 1⟩ = offen := by
  decide

/-! ## § 49g: Wohnrechtsnovelle 2015 (BGBl. I Nr. 100/2014) -/

/-- Inkrafttreten nach § 49g Abs 1 und Abs 3. -/
def inkraft2015 : Datum := ⟨2015, 1, 1⟩

/-- § 49g Abs 1 MRG:
    @key p49g/abs1
    Die Änderungen der §§ 3, 8 und 16 treten mit 1. Jänner 2015 in Kraft. -/
theorem inkraft2015_tag : inkraft2015 = ⟨2015, 1, 1⟩ := rfl

/-- § 49g Abs 2 MRG:
    @key p49g/abs2
    § 3 Abs 2 und § 8 Abs 2 gelten auch in gerichtlichen Verfahren, die am 1. Jänner 2015 bereits anhängig geworden, aber noch nicht rechtskräftig entschieden waren (`.neu`). Rechtskraft am 1. Jänner 2015 selbst ist vom Wortlaut nicht erfasst. -/
def anhaengigeVerfahren2015 (anhaengigGemacht : Datum) (rechtskraftAm : Option Datum) : Anwendung :=
  if Datum.le anhaengigGemacht inkraft2015 && (match rechtskraftAm with | none => true | some r => nach inkraft2015 r) then .neu else .ungeregelt

/-- § 49g Abs 3 MRG:
    @key p49g/abs3
    Im Übrigen gilt die Novelle ab ihrem Inkrafttreten auch für früher geschlossene Verträge (Baustein `auchVorherBegruendet`). -/
def auchFruehereVertraege2015 (abschluss tag : Datum) (abweichend : Bool) : Anwendung :=
  auchVorherBegruendet inkraft2015 abschluss tag abweichend

theorem abs49g_grenzen :
    anhaengigeVerfahren2015 ⟨2014, 6, 1⟩ none = .neu ∧ anhaengigeVerfahren2015 ⟨2015, 1, 1⟩ none = .neu ∧
    anhaengigeVerfahren2015 ⟨2015, 1, 2⟩ none = .ungeregelt ∧
    anhaengigeVerfahren2015 ⟨2014, 6, 1⟩ (some ⟨2015, 1, 2⟩) = .neu ∧ anhaengigeVerfahren2015 ⟨2014, 6, 1⟩ (some ⟨2015, 1, 1⟩) = .ungeregelt ∧
    anhaengigeVerfahren2015 ⟨2014, 6, 1⟩ (some ⟨2014, 12, 31⟩) = .ungeregelt ∧
    auchFruehereVertraege2015 ⟨2014, 12, 31⟩ ⟨2015, 1, 1⟩ false = .neu ∧ auchFruehereVertraege2015 ⟨2014, 12, 31⟩ ⟨2015, 1, 1⟩ true = .ungeregelt ∧
    auchFruehereVertraege2015 ⟨2015, 1, 1⟩ ⟨2015, 1, 1⟩ false = .ungeregelt := by
  decide

/-! ## §§ 49h und 49i -/

/-- Inkrafttreten nach § 49h. -/
def inkraft2018 : Datum := ⟨2018, 8, 1⟩

theorem inkraft2018_tag : inkraft2018 = ⟨2018, 8, 1⟩ := rfl

/-- § 49h MRG:
    @key p49h/t1
    § 37 in der neuen Fassung tritt mit 1. August 2018 in Kraft und gilt für Verfahren, die nach dem 31. Juli 2018 anhängig sind oder anhängig werden (`neuWennAnhaengigNach`; `beendet` ist der Tag der Beendigung, falls das Verfahren schon beendet ist). -/
def verfahren2018 (beendet : Option Datum) : Anwendung := neuWennAnhaengigNach (Datum.vortag inkraft2018) beendet

/-- § 49i Abs 1 MRG:
    @key p49i/abs1
    Die Änderungen des § 16 treten mit dem der Kundmachung folgenden Tag in Kraft: der Folgetag des Tages der Kundmachung (`kundmachung`, Eingabe, nicht aus dem Text bekannt). -/
def inkraft2023 (kundmachung : Datum) : Datum := Datum.folgetag kundmachung

/-- § 49i Abs 2 Satz 1 MRG:
    @key p49i/abs2/satz1
    § 16 Abs 6 in der neuen Fassung gilt für Valorisierungen nach der am 1. Juli 2023 wirksam gewordenen Erhöhung (`.neu`); für diese Erhöhung und für Valorisierungen davor bleibt die bisherige Rechtslage anwendbar (`.bisherig`). -/
def valorisierung (wirksamAm : Datum) : Anwendung := neuNachSonstBisherig ⟨2023, 7, 1⟩ wirksamAm

/-- § 49i Abs 2 Satz 2 MRG:
    @key p49i/abs2/satz2
    § 16 Abs 6a bleibt für die nach dieser Bestimmung vorgenommenen Valorisierungen weiter anwendbar: dieselbe Regel wie Art. 3 § 2 Satz 2 (BGBl. I Nr. 59/2021), daher dieselbe Funktion `abs6aBleibtAnwendbar` des Moduls `Uebergang2021` (`.bisherig` bis zum 31. März 2025, sonst `.ungeregelt`). -/
def abs6aBleibt (vorgenommenAm : Datum) : Anwendung := abs6aBleibtAnwendbar vorgenommenAm

theorem abs49h_i_grenzen :
    verfahren2018 none = .neu ∧ verfahren2018 (some ⟨2018, 8, 1⟩) = .neu ∧ verfahren2018 (some ⟨2018, 7, 31⟩) = .ungeregelt ∧
    inkraft2023 ⟨2023, 12, 31⟩ = ⟨2024, 1, 1⟩ ∧ inkraft2023 ⟨2023, 6, 14⟩ = ⟨2023, 6, 15⟩ ∧
    valorisierung ⟨2023, 7, 2⟩ = .neu ∧ valorisierung ⟨2023, 7, 1⟩ = .bisherig ∧ valorisierung ⟨2022, 4, 1⟩ = .bisherig ∧
    abs6aBleibt ⟨2025, 3, 31⟩ = .bisherig ∧ abs6aBleibt ⟨2025, 4, 1⟩ = .ungeregelt := by
  decide

end AustrianLawLean.MRG.UebergangsregelungMietrechtsnovelle
