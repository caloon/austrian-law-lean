import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

/-!
# Beweisanträge des Beschuldigten (§ 55 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 55 (`NOR40050514`).

Das Modul rechnet, **was ein Beweisantrag enthalten muss** (Abs 1: Beweisthema, Beweismittel, Informationen, Begründung der Eignung), **wann der beantragte Beweis nicht aufzunehmen ist und wann die Aufnahme unterbleiben darf** (Abs 2), **wann die Aufnahme im Ermittlungsverfahren der Hauptverhandlung vorbehalten werden kann** (Abs 3) und **was Kriminalpolizei und Staatsanwaltschaft nach einem Antrag zu tun haben** (Abs 4).

Zitate:
* **§ 55 StPO:**
  * § 55 Abs 1 Satz 1: „Der Beschuldigte ist berechtigt, die Aufnahme von Beweisen zu beantragen.“
  * § 55 Abs 1 Satz 2: „Im Antrag sind Beweisthema, Beweismittel und jene Informationen, die für die Durchführung der Beweisaufnahme erforderlich sind, zu bezeichnen.“
  * § 55 Abs 1 Satz 3: „Soweit dies nicht offensichtlich ist, ist zu begründen, weswegen das Beweismittel geeignet sein könnte, das Beweisthema zu klären.“
  * § 55 Abs 2 Satz 1: „Unzulässige, unverwertbare und unmögliche Beweise sind nicht aufzunehmen.“
  * § 55 Abs 2 Satz 2: „Im Übrigen darf eine Beweisaufnahme auf Antrag des Beschuldigten nur unterbleiben, wenn“
  * § 55 Abs 2 Z 1: „das Beweisthema offenkundig oder für die Beurteilung des Tatverdachts ohne Bedeutung ist,“
  * § 55 Abs 2 Z 2: „das beantragte Beweismittel nicht geeignet ist, eine erhebliche Tatsache zu beweisen, oder“
  * § 55 Abs 2 Z 3: „das Beweisthema als erwiesen gelten kann.“
  * § 55 Abs 3 Satz 1: „Im Ermittlungsverfahren kann die Aufnahme eines Beweises der Hauptverhandlung vorbehalten werden.“
  * § 55 Abs 3 Satz 2: „Dies ist unzulässig, wenn das Ergebnis der Beweisaufnahme geeignet sein kann, den Tatverdacht unmittelbar zu beseitigen, oder die Gefahr des Verlustes des Beweises einer erheblichen Tatsache besteht.“
  * § 55 Abs 4 Satz 1: „Die Kriminalpolizei hat im Ermittlungsverfahren den beantragten Beweis aufzunehmen oder den Antrag mit Anlassbericht (§ 100 Abs. 2 Z 2) der Staatsanwaltschaft vorzulegen.“
  * § 55 Abs 4 Satz 2: „Die Staatsanwaltschaft hat ihrerseits die Beweisaufnahme zu veranlassen oder den Beschuldigten zu verständigen, aus welchen Gründen sie unterbleibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text (§ 55: 17 Treffer, die ersten zehn gelesen). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: RS0132807 (Antrag zur Befragung des Belastungszeugen bei verlesenem Sachverständigenbefund; Nichtigkeitsgrund § 281 Abs 1 Z 4, späteres Paket), RS0132298 (Berufungsgericht und nicht verlesene Urkunden; Berufungsverfahren, späteres Paket), RS0129286 und RS0129608 (Sachverständiger der Staatsanwaltschaft ohne Beweisthema als Organ der Ermittlungsbehörde, Befangenheit nach § 126 Abs 4; sie sagen nichts zu § 55 Abs 2 und sind weder im Code noch in einem Docstring herangezogen; ob eine fehlende Begründung der Eignung (Abs 1 Satz 3) die Aufnahme nach Abs 2 Z 2 unterbleiben lässt, ist eine Wertung der Eignung und steht nur in `Beweisantrag.eignungBegruendet` und `antragFormgerecht`), RS0130320 (Rettungspflicht nach § 2 Abs 2 AHG, Amtshaftung).

* **OGH RS0124908** (`ECLI:AT:OGH0002:2009:RS0124908`): »Nach § 55 Abs 1 StPO ist der Beschuldigte im Ermittlungsverfahren berechtigt, die Aufnahme von Beweisen zu beantragen, wobei Beweisthema, Beweismittel und jene Informationen, die für die Durchführung der Beweisaufnahme erforderlich sind, zu bezeichnen sind und, soweit dies nicht offensichtlich ist, zu begründen ist, weswegen das Beweismittel geeignet sein könnte, das Beweisthema zu klären. Unzulässige, unverwertbare und unmögliche Beweise sind nicht aufzunehmen. Im Übrigen darf eine beantragte Beweisaufnahme nur unterbleiben, wenn das Beweisthema offenkundig oder für die Beurteilung des Tatverdachts ohne Bedeutung ist, das beantragte Beweismittel nicht geeignet ist, eine erhebliche Tatsache zu beweisen oder das Beweisthema als erwiesen gelten kann. Diese Grundsätze gelten auch für in der Hauptverhandlung gestellte Beweisanträge (§ 238 Abs 1 StPO).«
* **OGH RS0118444** (`ECLI:AT:OGH0002:2004:RS0118444`): »Einem Beweisantrag muss neben Beweismittel und Beweisthema stets zu entnehmen sein, warum die beantragte Beweisaufnahme das vom Antragsteller behauptete Ergebnis erwarten lasse (WK-StPO § 281 Rz 330) und inwieweit dieses für die Schuldfrage und Subsumtionsfrage von Bedeutung ist.«
* **OGH RS0099099** (`ECLI:AT:OGH0002:1991:RS0099099`): »Nur Beweisanträge, die während der Hauptverhandlung gestellt wurden, können Grundlage einer Verfahrensrüge sein. Anträge, die in Schriftsätzen außerhalb der Hauptverhandlung eingebracht wurden, erfüllen diese Voraussetzungen nur, wenn sie vom Antragsteller in der Hauptverhandlung wiederholt wurden. Eine bloße Verlesung (durch das Gericht) ersetzt die Antragstellung in der Hauptverhandlung nicht. Das gilt auch, wenn sich das Gericht - demnach überflüssig - in einem Zwischenerkenntnis mit dem in den Schriftsätzen enthaltenen Beweisanträgen auseinandersetzte.«
* **OGH RS0132297** (`ECLI:AT:OGH0002:2018:RS0132297`): »Auch im Berufungsverfahren gestellte Beweisanträge müssen gemäß § 473 Abs 1 erster Satz iVm § 222 Abs 1 StPO die Erfordernisse des § 55 Abs 1 StPO erfüllen, um im Fall ihrer Ablehnung eine aus Art 6 MRK ableitbare Begründungspflicht des Berufungsgerichts (zwar nicht in Form einer Entscheidung im Rahmen der Berufungsverhandlung, jedoch) im Berufungsurteil auszulösen. Ein Antrag ist ein deutlich und bestimmt formuliertes Begehren.«
* **OGH RS0125728** (`ECLI:AT:OGH0002:2010:RS0125728`): »Aufgrund der amtswegigen Aufklärungspflicht nach § 2 Abs 2 StPO ist das Gericht durch die ihm gemäß §§ 232 Abs 2, 254 StPO eingeräumte diskretionäre Gewalt ermächtigt, (gerade) auch ohne Antrag der Beteiligten des Verfahrens nicht nur Zeugen und Sachverständige zu laden, sondern ganz allgemein (und auch schon vor der Hauptverhandlung) die Aufnahme von Beweisen anzuordnen, auch wenn dies mit Grundrechtseingriffen verbunden ist. Dabei ist es nicht an die für die Antragstellung der Beteiligten geltenden Regeln des § 55 Abs 1 StPO gebunden. Vielmehr ist maßgebend, dass die Beweisaufnahme Aufklärung über erhebliche Tatsachen erwarten lässt, wobei das Gericht nicht willkürlich von einer solchen Erwartung ausgehen darf.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nur unterbleiben, wenn‘ (Abs 2 Satz 2):** Die Bedingungen der Z 1 bis 3 sind notwendig (`unterbleibenDarf`): Liegt keine vor, darf die Aufnahme nicht unterbleiben; liegt eine vor, sagt der Text nicht, ob sie unterbleiben muss. Das gilt nur für Beweise, die nicht schon nach Satz 1 (unzulässig, unverwertbar, unmöglich) nicht aufzunehmen sind; für sie steht die Prüfung des Satzes 2 nicht an (‚im Übrigen‘), `unterbleibenDarf` ist dort `besteht`.
* **‚Erhebliche Tatsache‘ und ‚offenkundig‘ (Abs 2 Satz 2 Z 1, 2):** Wertungen (Eingaben); gerechnet wird die Rechtsfolge.
* **‚Soweit dies nicht offensichtlich ist‘ (Abs 1 Satz 3):** Die Begründung der Eignung entfällt nur, wenn die Eignung offensichtlich ist (`antragFormgerecht`).

## Befunde

* **Antrag (`antrag_beispiele`):** Beweisthema, Beweismittel und Informationen müssen bezeichnet sein; die Eignung ist zu begründen, außer sie ist offensichtlich (RS0118444: auch, warum das Ergebnis zu erwarten ist). Die Grundsätze gelten auch für Anträge in der Hauptverhandlung (RS0124908) und im Berufungsverfahren (RS0132297).
* **Verfahrensrüge (`antrag_beispiele`):** Nur in der Hauptverhandlung gestellte oder dort wiederholte Anträge können Grundlage einer Verfahrensrüge sein; die bloße Verlesung genügt nicht (RS0099099).
* **Aufnahme (`aufnahme_beispiele`, `unaufnehmbarer_beweis_unterbleibt`, `unterbleiben_nur_bei_z1_bis_z3`):** Unzulässige, unverwertbare und unmögliche Beweise sind nicht aufzunehmen (Satz 1; für sie unterbleibt die Aufnahme ohne weitere Prüfung); im Übrigen darf die Aufnahme nur bei offenkundigem oder bedeutungslosem Thema, ungeeignetem Beweismittel oder bereits erwiesenem Thema unterbleiben; ein Vorbehalt für die Hauptverhandlung scheidet aus, wenn der Beweis den Tatverdacht unmittelbar beseitigen kann oder Verlust droht.
* **Pflichten (`pflichten_beispiele`):** Die Kriminalpolizei nimmt auf oder legt mit Anlassbericht vor; die Staatsanwaltschaft veranlasst oder verständigt den Beschuldigten mit Gründen.
* **Amtswegige Aufnahme (`aufnahme_beispiele`):** Das Gericht ist dazu ermächtigt und nicht an Abs 1 gebunden, wenn Aufklärung über erhebliche Tatsachen zu erwarten ist (RS0125728).

**Annahmen:** Alle Wertungen (‚erhebliche Tatsache‘, ‚erwiesen‘, ‚Verlust‘) sind Eingaben.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-19-stpo-paket-02.md`).

## Nicht modelliert

Keine; alle Sätze des § 55 sind gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 55 StPO, OGH RS0124908, RS0118444, RS0099099, RS0132297, RS0125728 | `antrag_beispiele`, `aufnahme_beispiele`, `pflichten_beispiele`

namespace AustrianLawLean.StPO.Beweisantraege

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Ein Beweisantrag des Beschuldigten mit dem Inhalt, den § 55 Abs 1 verlangt. -/
structure Beweisantrag where
  /-- Das Beweisthema ist bezeichnet. -/
  beweisthemaBezeichnet : Bool
  /-- Das Beweismittel ist bezeichnet. -/
  beweismittelBezeichnet : Bool
  /-- Die für die Durchführung erforderlichen Informationen sind bezeichnet. -/
  informationenBezeichnet : Bool
  /-- Die Eignung des Beweismittels, das Beweisthema zu klären, ist offensichtlich. -/
  eignungOffensichtlich : Bool
  /-- Es ist begründet, weswegen das Beweismittel geeignet sein könnte, das Beweisthema zu klären (nach RS0118444 auch, welches Ergebnis zu erwarten ist und wie bedeutsam es ist). -/
  eignungBegruendet : Bool
  deriving DecidableEq, Repr

/-- § 55 Abs 1 Satz 1: Der Beschuldigte ist berechtigt, die Aufnahme von Beweisen zu beantragen.
    * @key p55/abs1/satz1 -/
def antragsrecht (istBeschuldigter : Bool) : Ausgang := hinreichend istBeschuldigter

/-- § 55 Abs 1 Satz 2 und 3: Im Antrag sind Beweisthema, Beweismittel und die für die Durchführung erforderlichen Informationen zu bezeichnen; soweit die Eignung nicht offensichtlich ist, ist zu begründen, weswegen
    das Beweismittel geeignet sein könnte, das Beweisthema zu klären. Alle Bestandteile sind notwendig; dasselbe gilt für Anträge in der Hauptverhandlung (RS0124908) und im Berufungsverfahren (RS0132297).
    * @key p55/abs1/satz2
    * @key p55/abs1/satz3 -/
def antragFormgerecht (a : Beweisantrag) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (a.beweisthemaBezeichnet && a.beweismittelBezeichnet && a.informationenBezeichnet && (a.eignungOffensichtlich || a.eignungBegruendet)))

/-- Nur in der Hauptverhandlung gestellte Beweisanträge können Grundlage einer Verfahrensrüge sein; in Schriftsätzen außerhalb der Hauptverhandlung eingebrachte nur, wenn der Antragsteller sie dort wiederholt hat.
    Eine bloße Verlesung durch das Gericht ersetzt die Antragstellung nicht (RS0099099). Notwendige Bedingung.
    * Rechtsprechung zu § 55 Abs 1. -/
def grundlageVerfahrensruege (inHauptverhandlungGestellt vomAntragstellerInHauptverhandlungWiederholt : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (inHauptverhandlungGestellt || vomAntragstellerInHauptverhandlungWiederholt))

/-- Beispiele zu § 55 Abs 1. -/
theorem antrag_beispiele :
    antragsrecht true = .besteht ∧ antragsrecht false = .nichtGeregelt ∧
    antragFormgerecht ⟨true, true, true, true, false⟩ = .nichtGeregelt ∧ antragFormgerecht ⟨true, true, true, false, true⟩ = .nichtGeregelt ∧
    antragFormgerecht ⟨true, true, true, false, false⟩ = .ausgeschlossen ∧ antragFormgerecht ⟨false, true, true, true, true⟩ = .ausgeschlossen ∧
    antragFormgerecht ⟨true, false, true, true, true⟩ = .ausgeschlossen ∧ antragFormgerecht ⟨true, true, false, true, true⟩ = .ausgeschlossen ∧
    grundlageVerfahrensruege true false = .nichtGeregelt ∧ grundlageVerfahrensruege false true = .nichtGeregelt ∧ grundlageVerfahrensruege false false = .ausgeschlossen := by
  decide

/-- § 55 Abs 2 Satz 1: Unzulässige, unverwertbare und unmögliche Beweise sind nicht aufzunehmen.
    * @key p55/abs2/satz1 -/
def nichtAufzunehmen (unzulaessig unverwertbar unmoeglich : Bool) : Ausgang :=
  if unzulaessig || unverwertbar || unmoeglich then .ausgeschlossen else .nichtGeregelt

/-- § 55 Abs 2 Satz 1 und 2: Ob die Aufnahme eines beantragten Beweises unterbleiben darf (`besteht`: sie darf, bei Satz 1 sogar: sie ist nicht aufzunehmen).
    * Satz 1: Unzulässige, unverwertbare und unmögliche Beweise sind nicht aufzunehmen; das Unterbleiben besteht dann ohne weitere Prüfung (`nichtAufzunehmen`).
    * Satz 2 („im Übrigen“, also nur für die nicht von Satz 1 erfassten Beweise): Die Aufnahme darf auf Antrag des Beschuldigten nur unterbleiben, wenn das Beweisthema offenkundig oder für die Beurteilung des Tatverdachts
      ohne Bedeutung ist (Z 1), das beantragte Beweismittel nicht geeignet ist, eine erhebliche Tatsache zu beweisen (Z 2), oder das Beweisthema als erwiesen gelten kann (Z 3). Die Bedingungen sind notwendig:
      Liegt keine vor, ist das Unterbleiben `ausgeschlossen`; liegt eine vor, sagt der Text nicht, ob die Aufnahme unterbleiben muss (`nichtGeregelt`).
    * @key p55/abs2/satz1
    * @key p55/abs2/satz2
    * @key p55/abs2/z1
    * @key p55/abs2/z2
    * @key p55/abs2/z3 -/
def unterbleibenDarf (unzulaessig unverwertbar unmoeglich : Bool)
    (themaOffenkundigOderOhneBedeutung mittelUngeeignet themaAlsErwiesen : Wertung) : Ausgang :=
  if unzulaessig || unverwertbar || unmoeglich then .besteht
  else vonWertungNotwendig (Wertung.oder themaOffenkundigOderOhneBedeutung (Wertung.oder mittelUngeeignet themaAlsErwiesen))

/-- Das Gericht darf auch ohne Antrag Beweise aufnehmen lassen (amtswegige Aufklärungspflicht); es ist nicht an die Regeln des § 55 Abs 1 gebunden, sondern es genügt, dass die Beweisaufnahme Aufklärung über
    erhebliche Tatsachen erwarten lässt; es darf davon nicht willkürlich ausgehen (RS0125728).
    * Rechtsprechung zu § 55. -/
def gerichtNimmtVonAmtsWegenAuf (aufklaerungUeberErheblicheTatsachenZuErwarten : Wertung) : Ausgang := vonWertungHinreichend aufklaerungUeberErheblicheTatsachenZuErwarten

/-- § 55 Abs 3 Satz 1 und 2: Im Ermittlungsverfahren kann die Aufnahme eines Beweises der Hauptverhandlung vorbehalten werden (Satz 1); das ist unzulässig, wenn das Ergebnis geeignet sein kann, den Tatverdacht
    unmittelbar zu beseitigen, oder die Gefahr des Verlustes des Beweises einer erheblichen Tatsache besteht (Satz 2).
    * @key p55/abs3/satz1
    * @key p55/abs3/satz2 -/
def vorbehaltFuerHauptverhandlung (imErmittlungsverfahren : Bool) (kannTatverdachtUnmittelbarBeseitigen verlustGefahr : Wertung) : Ausgang :=
  if imErmittlungsverfahren then
    match Wertung.oder kannTatverdachtUnmittelbarBeseitigen verlustGefahr with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen
  else .nichtGeregelt

/-- Beispiele zur Aufnahme. -/
theorem aufnahme_beispiele :
    nichtAufzunehmen true false false = .ausgeschlossen ∧ nichtAufzunehmen false true false = .ausgeschlossen ∧ nichtAufzunehmen false false true = .ausgeschlossen ∧
    nichtAufzunehmen false false false = .nichtGeregelt ∧
    unterbleibenDarf false false false .ja .nein .nein = .nichtGeregelt ∧ unterbleibenDarf false false false .nein .ja .nein = .nichtGeregelt ∧
    unterbleibenDarf false false false .nein .nein .ja = .nichtGeregelt ∧
    unterbleibenDarf false false false .nein .nein .nein = .ausgeschlossen ∧ unterbleibenDarf false false false .nein .offen .nein = .offen ∧
    unterbleibenDarf true false false .nein .nein .nein = .besteht ∧ unterbleibenDarf false true false .nein .nein .nein = .besteht ∧
    unterbleibenDarf false false true .nein .nein .nein = .besteht ∧
    gerichtNimmtVonAmtsWegenAuf .ja = .besteht ∧ gerichtNimmtVonAmtsWegenAuf .nein = .nichtGeregelt ∧
    vorbehaltFuerHauptverhandlung true .nein .nein = .besteht ∧ vorbehaltFuerHauptverhandlung true .ja .nein = .ausgeschlossen ∧
    vorbehaltFuerHauptverhandlung true .nein .ja = .ausgeschlossen ∧ vorbehaltFuerHauptverhandlung true .nein .offen = .offen ∧
    vorbehaltFuerHauptverhandlung false .nein .nein = .nichtGeregelt := by
  decide

/-- § 55 Abs 2 Satz 1 vor Satz 2 („im Übrigen“): Ein unzulässiger, unverwertbarer oder unmöglicher Beweis ist nicht aufzunehmen, gleichgültig, was die Wertungen der Z 1 bis 3 sagen; das Unterbleiben besteht dann
    (Allsatz über die drei Wertungen). Gegenprobe: Ohne Satz-1-Grund ist `unterbleibenDarf` die notwendige Bedingung der Z 1 bis 3 (`ausgeschlossen`, wenn keine vorliegt).
    * Rechtsfolge und Rangfolge: Satz 1 geht der Prüfung des Satzes 2 vor. -/
theorem unaufnehmbarer_beweis_unterbleibt (unzulaessig unverwertbar unmoeglich : Bool) (h : (unzulaessig || unverwertbar || unmoeglich) = true) (z1 z2 z3 : Wertung) :
    unterbleibenDarf unzulaessig unverwertbar unmoeglich z1 z2 z3 = .besteht ∧ nichtAufzunehmen unzulaessig unverwertbar unmoeglich = .ausgeschlossen := by
  simp [unterbleibenDarf, nichtAufzunehmen, h]

/-- § 55 Abs 2 Satz 2 („nur unterbleiben, wenn“): Ist der Beweis nicht schon nach Satz 1 auszuschließen, ist das Unterbleiben `ausgeschlossen`, sobald keine der Bedingungen Z 1 bis 3 vorliegt; liegt eine vor, entscheidet
    der Text nicht (`nichtGeregelt`).
    * Notwendige Bedingung. -/
theorem unterbleiben_nur_bei_z1_bis_z3 (z1 z2 z3 : Wertung) :
    (z1 = .nein → z2 = .nein → z3 = .nein → unterbleibenDarf false false false z1 z2 z3 = .ausgeschlossen) ∧
    (z1 = .ja ∨ z2 = .ja ∨ z3 = .ja → unterbleibenDarf false false false z1 z2 z3 = .nichtGeregelt) := by
  cases z1 <;> cases z2 <;> cases z3 <;> simp [unterbleibenDarf, vonWertungNotwendig, Wertung.oder]

/-- § 55 Abs 4 Satz 1: Die Kriminalpolizei hat im Ermittlungsverfahren den beantragten Beweis aufzunehmen oder den Antrag mit Anlassbericht (§ 100 Abs 2 Z 2) der Staatsanwaltschaft vorzulegen; eines von beiden
    erfüllt die Pflicht.
    * @key p55/abs4/satz1 -/
def kriminalpolizeiPflichtErfuellt (beweisAufgenommen antragMitAnlassberichtVorgelegt : Bool) : Ausgang := hinreichend (beweisAufgenommen || antragMitAnlassberichtVorgelegt)

/-- § 55 Abs 4 Satz 2: Die Staatsanwaltschaft hat ihrerseits die Beweisaufnahme zu veranlassen oder den Beschuldigten zu verständigen, aus welchen Gründen sie unterbleibt; eines von beiden erfüllt die Pflicht.
    * @key p55/abs4/satz2 -/
def staatsanwaltschaftPflichtErfuellt (beweisaufnahmeVeranlasst beschuldigterMitGruendenVerstaendigt : Bool) : Ausgang :=
  hinreichend (beweisaufnahmeVeranlasst || beschuldigterMitGruendenVerstaendigt)

/-- Beispiele zu den Pflichten. -/
theorem pflichten_beispiele :
    kriminalpolizeiPflichtErfuellt true false = .besteht ∧ kriminalpolizeiPflichtErfuellt false true = .besteht ∧ kriminalpolizeiPflichtErfuellt false false = .nichtGeregelt ∧
    staatsanwaltschaftPflichtErfuellt true false = .besteht ∧ staatsanwaltschaftPflichtErfuellt false true = .besteht ∧ staatsanwaltschaftPflichtErfuellt false false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.Beweisantraege
