import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.VwGG.AufwandersatzMehrere

/-!
# Aufwandersatz bei Wiederaufnahme, Klaglosstellung und Fristsetzungsantrag (§§ 54 bis 57 VwGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Verwaltungsgerichtshofgesetz 1985 (VwGG, Gesetzesnummer `10000795`): § 54 (`NOR40148143`), § 55 (`NOR40148091`), § 56 (`NOR40148092`), § 57 (`NOR40095697`).

Zitate:
* **§ 54 VwGG:**
  * § 54 Abs 1 Satz 1: „Wird die Wiederaufnahme eines Verfahrens gemäß § 45 Abs. 1 Z 1 oder gemäß § 45 Abs. 4 dieses Bundesgesetzes in Verbindung mit § 69 Abs. 1 Z 1 AVG bewilligt, so hat die Partei, die die Wiederaufnahme beantragt hat, gegen jene Partei, die das Erkenntnis beziehungsweise den Beschluss durch eine gerichtlich strafbare Handlung herbeigeführt oder sonstwie erschlichen hat, einen Anspruch“
  * § 54 Abs 1 Z 1: „auf Ersatz des Aufwandes, der für sie mit dem Antrag auf Wiederaufnahme des Verfahrens verbunden war (Schriftsatzaufwand);“
  * § 54 Abs 1 Z 2: „auf Ersatz der Geldleistungen, die sie auf Grund der §§ 47 bis 59 dieses Bundesgesetzes im anhängigen Verfahren vor dessen Wiederaufnahme zu erbringen hatte.“
  * § 54 Abs 2: „Auf den Schriftsatzaufwand gemäß Abs. 1 Z 1 sind die Bestimmungen des § 49 Abs. 1 und 2 über den Schriftsatzaufwand mit der Maßgabe sinngemäß anzuwenden, dass der Pauschalbetrag für den Ersatz des Schriftsatzaufwandes in der Verordnung gemäß § 49 Abs. 1 um die Hälfte niedriger festzusetzen ist als der sonst auf Grund dieser Bestimmung für den Ersatz des Schriftsatzaufwandes festzustellende Pauschalbetrag.“
  * § 54 Abs 3 Satz 1: „Wurde die Wiederaufnahme des Verfahrens von mehreren Parteien beantragt, so hat jede von ihnen einen Anspruch auf Aufwandersatz gemäß den Abs. 1 und 2.“
  * § 54 Abs 3 Satz 2: „Wurde jedoch von mehreren Parteien ein gemeinsamer Wiederaufnahmeantrag gestellt oder wurden getrennte Wiederaufnahmeanträge von mehreren Parteien durch denselben Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) eingebracht, so gilt § 53 Abs. 1 und 2 sinngemäß.“
  * § 54 Abs 4: „Soweit die Abs. 1 und 2 nicht anderes bestimmen, gelten die allgemeinen Bestimmungen über den Aufwandersatz auch für das wiederaufgenommene Verfahren.“
* **§ 55 VwGG:**
  * § 55 Satz 1: „Wurde der Revisionswerber hinsichtlich einzelner oder aller Revisionspunkte (§ 28 Abs. 1 Z 4) klaglos gestellt (§ 33), ist die Frage des Anspruches auf Aufwandersatz (§ 47) so zu beurteilen, wie im Fall des § 47 Abs. 2 Z 1.“
  * § 55 Satz 2: „Für jene Fälle, in denen die Klaglosstellung hinsichtlich aller Revisionspunkte (§ 28 Abs. 1 Z 4) innerhalb der gemäß § 30a Abs. 4 oder § 36 Abs. 1 gesetzten Frist erfolgte, ist jedoch der Pauschalbetrag für den Ersatz des Schriftsatzaufwandes in der Verordnung gemäß § 49 Abs. 1 um ein Viertel niedriger festzusetzen als der allein auf Grund dieser Bestimmung für den Ersatz des Schriftsatzaufwandes festzustellende Pauschalbetrag.“
* **§ 56 VwGG:**
  * § 56 Abs 1 Satz 1: „Im Fall eines Fristsetzungsantrages, in dem der Verwaltungsgerichtshof gemäß § 42a vorgeht, ist die Frage des Anspruches auf Aufwandersatz (§ 47) so zu beurteilen, wie im Fall des § 47 Abs. 2 Z 1.“
  * § 56 Abs 1 Satz 2: „Im Fall eines Fristsetzungsantrages, in dem das Verfahren wegen Nachholung des versäumten Erkenntnisses oder Beschlusses eingestellt wurde, ist der Pauschalbetrag für den Ersatz des Schriftsatzaufwandes in der Verordnung gemäß § 49 Abs. 1 um die Hälfte niedriger festzusetzen als der sonst auf Grund dieser Bestimmung für den Ersatz des Schriftsatzaufwandes festzustellende Pauschalbetrag.“
  * § 56 Abs 2 Satz 1: „Abs. 1 ist nicht anzuwenden, wenn“
  * § 56 Abs 2 Z 1: „das Verwaltungsgericht Gründe nachzuweisen vermag, die eine fristgerechte Erlassung des Erkenntnisses oder Beschlusses unmöglich gemacht haben, und diese Gründe dem Antragsteller vor Einbringung des Fristsetzungsantrages bekannt gegeben hat,“
  * § 56 Abs 2 Z 2: „die Verzögerung der verwaltungsgerichtlichen Entscheidung ausschließlich auf das Verschulden des Antragstellers zurückzuführen war oder“
  * § 56 Abs 2 Z 3: „die dem Fristsetzungsantrag zugrunde liegende Rechtssache mutwillig betrieben wird.“
* **§ 57 VwGG:**
  * § 57: „Durch die §§ 47 bis 56 wird der Entlohnungsanspruch der Rechtsanwälte (Steuerberater oder Wirtschaftsprüfer) gegenüber den von ihnen vertretenen Parteien nicht berührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz (OGH) und VwGH, mit Text, erste 10 Treffer je Paragraph (VwGH: § 54 22 Treffer, § 55 270, § 56 396, § 57 0; OGH: § 54 ein Treffer, § 55 bis § 57 keiner; mehr als zehn: nur die ersten zehn gesichtet; VfGH nicht abgefragt). Der OGH-Treffer zu § 54 (RS0106806, Vertretungskosten im Amtshaftungsverfahren) betrifft die Bestimmung nicht und wurde nicht übernommen. Gelesen und nicht übernommen: die älteren VwGH-Entscheidungen zu § 54 (zur früheren Gesetzeslage, X-Dokumente), die Rechtssätze zu § 55 über § 58 Abs 2 (bei Gegenstandslosigkeit; siehe `AustrianLawLean.VwGG.AufwandersatzAntrag`). Im Modell:
* **§ 54, VwGH Fr 2025/02/0001, 27. 5. 2025** (`ECLI:AT:VWGH:2025:FR2025020001.F03`, Stammrechtssatz 0272/77 vom 19. 12. 1977): »Wird dem Antrag auf Wiederaufnahme des Verfahrens nicht stattgegeben, hat der Einschreiter keinen Anspruch auf Aufwandersatz.« Im Modell der Ausgang `Anspruch.nichtBewilligt`.
* **§ 55 Satz 2, VwGH Ra 2025/03/0070, 4. 12. 2025** (`ECLI:AT:VWGH:2025:RA2025030070.L01`, Stammrechtssatz Ra 2015/20/0212): »Dies ist dem in § 55 VwGG geregelten Fall (Klaglosstellung innerhalb der vom VwGH gemäß § 36 Abs. 1 gesetzten Frist) gleichzuhalten« (Klaglosstellung schon vor Einleitung des Vorverfahrens), und der Aufwandersatz sei »nur im Ausmaß der reduzierten Pauschalsumme jeweils zuzuerkennen«. Im Modell `Frist.vorVorverfahren` (Analogie, siehe Spannungen).
* **§ 56, VwGH Fr 2026/12/0024, 12. 11. 2026** (`ECLI:AT:VWGH:2026:FR2026120024.F02`): »Gemäß § 56 iVm § 47 Abs. 5 VwGG ist der einem Antragsteller zu leistende Aufwandersatz von jenem Rechtsträger zu tragen, in dessen Namen die Behörde in dem dem Verfahren vor dem Verwaltungsgericht vorangegangenen Verwaltungsverfahren gehandelt hat.« Wer zahlt, ist hier nicht modelliert (§ 47 Abs 5).
* **§ 56 Abs 1, VwGH Fr 2024/11/0006, 18. 2. 2025** (`ECLI:AT:VWGH:2025:FR2024110006.F02`, Stammrechtssatz Fr 2024/02/0010): »Der Antrag auf Aufwandersatz ist hinsichtlich des Schriftsatzaufwandes abzuweisen, wenn der Antragsteller nicht durch einen Rechtsanwalt vertreten war« (`schriftsatzbetrag`).
* **§ 56 Abs 1, VwGH Fr 2026/04/0025, 6. 11. 2026** (`ECLI:AT:VWGH:2026:FR2026040025.F01`): zur sinngemäßen Anwendung des § 53 Abs 2 im Fristsetzungsverfahren (`abs3`; siehe `AustrianLawLean.VwGG.AufwandersatzMehrere`).

## Spannungen

### Klaglosstellung vor Einleitung des Vorverfahrens: nach dem Wortlaut gibt es keine Frist, nach der Rechtsprechung gilt die Kürzung dennoch
**Art:** Analogie

**Wortlaut:** § 55 Satz 2: „Für jene Fälle, in denen die Klaglosstellung hinsichtlich aller Revisionspunkte (§ 28 Abs. 1 Z 4) innerhalb der gemäß § 30a Abs. 4 oder § 36 Abs. 1 gesetzten Frist erfolgte, ist jedoch der Pauschalbetrag für den Ersatz des Schriftsatzaufwandes in der Verordnung gemäß § 49 Abs. 1 um ein Viertel niedriger festzusetzen“ (`NOR40148091`)

**Rechtsprechung:** VwGH Ra 2025/03/0070, 4. 12. 2025 (`ECLI:AT:VWGH:2025:RA2025030070.L01`): »Dies ist dem in § 55 VwGG geregelten Fall (Klaglosstellung innerhalb der vom VwGH gemäß § 36 Abs. 1 gesetzten Frist) gleichzuhalten«

**Modell:** Das Modell folgt der Rechtsprechung: `Frist.vorVorverfahren` gilt als rechtzeitig. `klaglosstellung_vor_vorverfahren` zeigt es an einem Beispiel; nach dem Wortlaut allein bliebe der Fall ohne Kürzung.

### Antrag auf Wiederaufnahme ohne Bewilligung: kein Anspruch
**Art:** Ergänzung

**Wortlaut:** § 54 Abs 1 Satz 1: „Wird die Wiederaufnahme eines Verfahrens gemäß § 45 Abs. 1 Z 1 oder gemäß § 45 Abs. 4 dieses Bundesgesetzes in Verbindung mit § 69 Abs. 1 Z 1 AVG bewilligt, so hat die Partei, die die Wiederaufnahme beantragt hat, gegen jene Partei, die das Erkenntnis beziehungsweise den Beschluss durch eine gerichtlich strafbare Handlung herbeigeführt oder sonstwie erschlichen hat, einen Anspruch“ (`NOR40148143`)

**Rechtsprechung:** VwGH Fr 2025/02/0001, 27. 5. 2025 (`ECLI:AT:VWGH:2025:FR2025020001.F03`): »Wird dem Antrag auf Wiederaufnahme des Verfahrens nicht stattgegeben, hat der Einschreiter keinen Anspruch auf Aufwandersatz.«

**Modell:** Der Wortlaut sagt nur, was bei Bewilligung gilt; der Rechtssatz sagt, was bei Nichtstattgabe gilt. `wiederaufnahme` liefert dort `Anspruch.nichtBewilligt` (`wiederaufnahme_nicht_bewilligt`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 54 Abs 2: „um die Hälfte niedriger festzusetzen“, § 55 Satz 2 „um ein Viertel“ und § 56 Abs 1 Satz 2 „um die Hälfte“: Das Gesetz sagt nicht, wie ein Pauschalbetrag zu runden ist, der sich nicht ganzzahlig kürzen lässt. Das Modell rechnet keine gekürzte Zahl, sondern prüft, ob ein festgesetzter Betrag der Kürzung entspricht (`Kuerzung.entspricht`, ohne Rundung).
* § 55 Satz 1 und § 56 Abs 1 Satz 1: „so zu beurteilen, wie im Fall des § 47 Abs. 2 Z 1“: Ob damit der Anspruch auf alle Teile des Aufwandersatzes gemeint ist oder nur auf die Revisionspunkte, hinsichtlich derer klaglos gestellt wurde, sagt der Wortlaut nicht; das Modell trägt nur den Verweis (`Grundlage.wieAufhebung`).
* § 55 Satz 2: Welche der beiden Fristen (§ 30a Abs 4 oder § 36 Abs 1) gemeint ist, wenn beide gesetzt wurden, sagt der Text nicht; das Modell nimmt eine einzige Frist als Eingabe.
* § 56 Abs 1 Satz 2 regelt nur die Höhe des Pauschalbetrags bei Einstellung wegen Nachholung; ob und wem Aufwandersatz dem Grunde nach zusteht, folgt nicht aus diesem Satz (`Grundlage.nurHoehe`).
* § 56 Abs 2 Z 1: „Gründe nachzuweisen vermag“ und „unmöglich gemacht haben“ sind Wertungen; Z 2 „ausschließlich auf das Verschulden“ und Z 3 „mutwillig“ ebenso.

## Befunde

* **Gekürzte Pauschalbeträge prüfen, nicht runden (`Kuerzung.entspricht`, `kuerzung_beispiele`):** Eine Hälfte ist genau die Hälfte, ein Viertel weniger genau drei Viertel; ein Betrag, der nicht ganzzahlig teilbar ist, entspricht keiner Kürzung.
* **Klaglosstellung (`klaglosstellung_beispiele`):** Die Kürzung um ein Viertel gilt nur, wenn hinsichtlich aller Revisionspunkte und innerhalb der Frist klaglos gestellt wurde; am letzten Tag der Frist noch, einen Tag danach nicht mehr (`klaglosstellung_grenze`).
* **Wiederaufnahme (`wiederaufnahme_beispiele`):** Anspruch nur bei Bewilligung aus den Gründen des Abs 1 und feststehender Erschleichung; der Schriftsatzaufwand hat dann den halben Pauschalbetrag (`wiederaufnahme_schriftsatz_haelfte`).
* **Fristsetzungsantrag (`fristsetzung_beispiele`):** Hat der Gerichtshof nach § 42a vorgegangen, gilt die Beurteilung wie bei Aufhebung, ohne Kürzung; bei Einstellung nach Nachholung ist der Pauschalbetrag zur Hälfte zu bemessen. Eine feststehende Ausnahme nach Abs 2 schlägt eine offene (`fristsetzung_feststehend_schlaegt_offen`), und ein Fall außerhalb von Abs 1 ist nie offen (`fristsetzung_sonst_nie_offen`).
* **Schriftsatzaufwand nur mit Anwalt (`schriftsatzbetrag_ohne_anwalt`):** Wer im Fristsetzungsverfahren nicht anwaltlich vertreten war, bekommt keinen Schriftsatzaufwand (Fr 2024/11/0006).
* **Entlohnungsanspruch unberührt (`entlohnung_unabhaengig`):** Der Aufwandersatz ändert den Anspruch des Vertreters gegen die Partei nicht, nur den, den die Partei am Ende selbst trägt.

**Annahmen:**
* Geld in ganzen Cent, Pauschalbeträge als Eingaben (Verordnung nach § 49 Abs 1).
* Die Wiederaufnahme nach § 54 wird nur als Anspruch der antragstellenden Partei gegen die andere Partei geprüft; die Erschleichung ist eine Wertung (Voreinstellung offen gibt es nicht, der Aufrufer muss sie angeben).
* Ein Antrag nach § 54 Abs 3 mit gleichem Schicksal aller Antragsteller (Eingabe von `abs3`).

## Nicht modelliert

* **Wer den Aufwandersatz trägt (§ 47 Abs 5, Fr 2026/12/0024):** eine Zuordnung zu Rechtsträgern ohne Rechenregel; nur im Text.
* **Höhe der Geldleistungen nach § 54 Abs 1 Z 2:** die Summe der Geldleistungen nach den §§ 47 bis 59 im früheren Verfahren ist eine Eingabe, nicht selbst gerechnet.
* @nicht-modelliert p54/abs4: Verweis auf die allgemeinen Bestimmungen über den Aufwandersatz (§§ 47 ff); keine eigene Rechtsfolge.
* @nicht-modelliert p57/t1: Der Entlohnungsanspruch des Vertreters gegen die Partei ist eine zivilrechtliche Frage; modelliert ist nur, dass der Aufwandersatz ihn nicht ändert (`entlohnung_unabhaengig`), nicht seine Höhe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VwGG.AufwandersatzSonderfaelle

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.VwGG.AufwandersatzMehrere (Revision Zahlung abs1 abs2)

/-! ## Kürzungen des Pauschalbetrags -/

/-- Um wie viel der Pauschalbetrag der Verordnung nach § 49 Abs 1 niedriger festzusetzen ist. -/
inductive Kuerzung where
  /-- Keine Kürzung. -/
  | keine
  /-- Um die Hälfte niedriger (§ 54 Abs 2, § 56 Abs 1 Satz 2). -/
  | haelfte
  /-- Um ein Viertel niedriger (§ 55 Satz 2). -/
  | viertel
  deriving DecidableEq, Repr

/-- Der Anteil des Grundbetrags, der übrig bleibt, als Bruch (Zähler, Nenner). -/
def Kuerzung.faktor : Kuerzung → Nat × Nat
  | .keine => (1, 1)
  | .haelfte => (1, 2)
  | .viertel => (3, 4)

/-- Prüft, ob ein festgesetzter Betrag genau der Kürzung des Grundbetrags entspricht (ohne Rundung: das Gesetz regelt sie nicht).
@key p54/abs2
@key p55/t1/satz2
@key p56/abs1/satz2 -/
def Kuerzung.entspricht (k : Kuerzung) (grund festgesetzt : Nat) : Bool :=
  festgesetzt * k.faktor.2 == grund * k.faktor.1

/-! ## Beurteilungsergebnis -/

/-- Worauf die Beurteilung des Aufwandersatzes beruht. -/
inductive Grundlage where
  /-- Zu beurteilen wie im Fall der Aufhebung oder Entscheidung in der Sache selbst (§ 47 Abs 2 Z 1). -/
  | wieAufhebung
  /-- Die Stelle regelt nur die Höhe des Pauschalbetrags; ob ein Anspruch besteht, folgt nicht aus ihr. -/
  | nurHoehe
  /-- Von diesen Stellen nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Beurteilung: Grundlage und Kürzung des Pauschalbetrags für den Schriftsatzaufwand. -/
structure Beurteilung where
  /-- Worauf die Beurteilung beruht. -/
  grundlage : Grundlage
  /-- Wie der Pauschalbetrag zu kürzen ist. -/
  kuerzung : Kuerzung
  deriving DecidableEq, Repr

/-! ## § 54: Wiederaufnahme -/

/-- Der Ausgang bei einem Antrag auf Wiederaufnahme nach § 54. -/
inductive Anspruch where
  /-- Die Wiederaufnahme wurde nicht bewilligt: kein Anspruch auf Aufwandersatz (Fr 2025/02/0001). -/
  | nichtBewilligt
  /-- Bewilligt, aber nicht aus einem Grund des Abs 1 oder keine Erschleichung: § 54 Abs 1 gibt keinen Anspruch (es gelten die
  allgemeinen Bestimmungen, Abs 4). -/
  | keinAnspruchNachAbs1
  /-- Ob die Partei das Erkenntnis erschlichen hat, ist offen. -/
  | offen
  /-- Anspruch der antragstellenden Partei gegen jene, die das Erkenntnis erschlichen hat: Kürzung des Schriftsatzaufwandes und
  die Geldleistungen aus dem früheren Verfahren in Cent. -/
  | anspruch (schriftsatz : Kuerzung) (geldleistungen : Nat)
  deriving DecidableEq, Repr

/-- Anspruch bei bewilligter Wiederaufnahme: nur wenn der Grund § 45 Abs 1 Z 1 (oder Abs 4 mit § 69 Abs 1 Z 1 AVG) vorliegt und die
andere Partei das Erkenntnis durch eine gerichtlich strafbare Handlung herbeigeführt oder sonst erschlichen hat (Wertung).
Der Schriftsatzaufwand hat die halbe Pauschale (Abs 2), dazu die Geldleistungen des früheren Verfahrens (Z 2). Feststehend
schlägt offen: Fehlt der Grund oder die Bewilligung, ist die Erschleichung gleichgültig.
@key p54/abs1/satz1
@key p54/abs1/z1
@key p54/abs1/z2 -/
def wiederaufnahme (bewilligt grundNachAbs1 : Bool) (erschlichen : Wertung) (geldleistungen : Nat) : Anspruch :=
  if !bewilligt then .nichtBewilligt
  else if !grundNachAbs1 then .keinAnspruchNachAbs1
  else match erschlichen with
    | .ja => .anspruch .haelfte geldleistungen
    | .nein => .keinAnspruchNachAbs1
    | .offen => .offen

/-- Mehrere Antragsteller: jede Partei hat einen eigenen Anspruch; bei gemeinsamem Antrag oder getrennten Anträgen durch denselben
Vertreter gilt § 53 Abs 1 und 2 sinngemäß (`AufwandersatzMehrere.abs1`, `AufwandersatzMehrere.abs2`). Die Anträge sind als
`Revision` (Kennung der Partei, Geschäftszahl) geführt.
@key p54/abs3/satz1
@key p54/abs3/satz2 -/
def abs3 (gemeinsamerAntrag derselbeVertreter gleichesSchicksal : Bool) (antraege : List Revision) : Zahlung :=
  if gemeinsamerAntrag then abs1 gleichesSchicksal (antraege.map (·.rw))
  else abs2 derselbeVertreter gleichesSchicksal antraege

/-! ## § 55: Klaglosstellung -/

/-- Die Frist, innerhalb der die Klaglosstellung erfolgt sein muss. -/
inductive Frist where
  /-- Die Klaglosstellung erfolgte vor Einleitung des Vorverfahrens; es gibt keine gesetzte Frist (Ra 2025/03/0070). -/
  | vorVorverfahren
  /-- Die nach § 30a Abs 4 oder § 36 Abs 1 gesetzte Frist läuft bis zu diesem Tag (einschließlich). -/
  | gesetzt (ende : Datum)

/-- Ob die Klaglosstellung am Tag `klaglosAm` rechtzeitig war. -/
def Frist.eingehalten (klaglosAm : Datum) : Frist → Bool
  | .vorVorverfahren => true
  | .gesetzt e => Datum.le klaglosAm e

/-- Die Beurteilung nach einer Klaglosstellung (§ 33): wie bei Aufhebung (§ 47 Abs 2 Z 1); die Pauschale für den Schriftsatzaufwand
ist um ein Viertel niedriger, wenn hinsichtlich aller Revisionspunkte innerhalb der Frist klaglos gestellt wurde. Ohne
Klaglosstellung (kein Revisionspunkt klaglos) ist § 55 nicht anzuwenden.
@key p55/t1/satz1
@key p55/t1/satz2 -/
def klaglosstellung (revisionspunkte klagloseP : Nat) (klaglosAm : Datum) (frist : Frist) : Beurteilung :=
  if klagloseP == 0 || revisionspunkte < klagloseP then ⟨.nichtGeregelt, .keine⟩
  else ⟨.wieAufhebung, if klagloseP == revisionspunkte && frist.eingehalten klaglosAm then .viertel else .keine⟩

/-! ## § 56: Fristsetzungsantrag -/

/-- Wie der Gerichtshof über den Fristsetzungsantrag entschieden hat. -/
inductive Erledigung where
  /-- Der Gerichtshof ging nach § 42a vor (trug dem Verwaltungsgericht die Nachholung auf). -/
  | vorgegangenNach42a
  /-- Das Verfahren wurde wegen Nachholung des versäumten Erkenntnisses oder Beschlusses eingestellt. -/
  | eingestelltNachholung
  /-- Eine andere Erledigung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Beurteilung nach Abs 1, wenn Abs 1 anzuwenden ist.
@key p56/abs1/satz1
@key p56/abs1/satz2 -/
def abs1Beurteilung : Erledigung → Beurteilung
  | .vorgegangenNach42a => ⟨.wieAufhebung, .keine⟩
  | .eingestelltNachholung => ⟨.nurHoehe, .haelfte⟩
  | .sonstige => ⟨.nichtGeregelt, .keine⟩

/-- Die Ausnahmen des Abs 2, alle als Wertung außer den Tatsachen zu Z 1. -/
structure Ausnahmen where
  /-- Z 1: Das Verwaltungsgericht vermag Gründe nachzuweisen, die eine fristgerechte Erlassung unmöglich gemacht haben. -/
  gruendeNachgewiesen : Wertung
  /-- Z 1: Tag, an dem das Verwaltungsgericht die Gründe dem Antragsteller bekannt gab (`none`: nicht bekannt gegeben). -/
  bekanntgegeben : Option Datum
  /-- Z 2: Die Verzögerung ist ausschließlich auf das Verschulden des Antragstellers zurückzuführen. -/
  verschuldenAntragsteller : Wertung
  /-- Z 3: Die Rechtssache wird mutwillig betrieben. -/
  mutwillig : Wertung

/-- Z 1 mit Tatsachen: Gründe nachgewiesen und vor Einbringung des Fristsetzungsantrags (`eingebracht`) bekannt gegeben.
@key p56/abs2/z1 -/
def Ausnahmen.z1 (a : Ausnahmen) (eingebracht : Datum) : Wertung :=
  Wertung.und a.gruendeNachgewiesen
    (match a.bekanntgegeben with
      | none => .nein
      | some d => Wertung.ofBool (Datum.lt d eingebracht))

/-- Ob Abs 1 zu Gunsten der Ausnahme nicht anzuwenden ist: eine der drei Ausnahmen (oder-verknüpft).
@key p56/abs2/satz1
@key p56/abs2/z2
@key p56/abs2/z3 -/
def Ausnahmen.greift (a : Ausnahmen) (eingebracht : Datum) : Wertung :=
  Wertung.oder (Wertung.oder (a.z1 eingebracht) a.verschuldenAntragsteller) a.mutwillig

/-- Das Ergebnis über Abs 1 und Abs 2. -/
inductive Folge where
  /-- Abs 1 ist anzuwenden: die Beurteilung. -/
  | beurteilung (b : Beurteilung)
  /-- Abs 1 ist nach Abs 2 nicht anzuwenden; was dann gilt, regelt § 56 nicht. -/
  | abs1Entfaellt
  /-- Ob eine Ausnahme greift, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 1 mit dem Ergebnis der Ausnahmen: Greift eine Ausnahme (`ja`), entfällt Abs 1; greift keine (`nein`), gilt die Beurteilung;
sonst ist es offen. Ein Fall außerhalb von Abs 1 (`sonstige`) ist nie offen: Die Ausnahmen sind dann gleichgültig.
@key p56/abs1/satz1
@key p56/abs2/satz1 -/
def fristsetzungW (e : Erledigung) (greift : Wertung) : Folge :=
  match e with
  | .sonstige => .beurteilung (abs1Beurteilung .sonstige)
  | _ =>
    match greift with
    | .ja => .abs1Entfaellt
    | .nein => .beurteilung (abs1Beurteilung e)
    | .offen => .offen

/-- Abs 1 und Abs 2 für einen Fristsetzungsantrag, der am Tag `eingebracht` eingebracht wurde. -/
def fristsetzung (e : Erledigung) (a : Ausnahmen) (eingebracht : Datum) : Folge :=
  fristsetzungW e (a.greift eingebracht)

/-- Der Schriftsatzaufwand in Cent im Fristsetzungsverfahren: nur, wenn der Antragsteller anwaltlich vertreten war
(Fr 2024/11/0006); `pauschale` ist die nach Abs 1 schon gekürzte festgesetzte Pauschale. -/
def schriftsatzbetrag (anwaltlichVertreten : Bool) (pauschale : Nat) : Nat :=
  if anwaltlichVertreten then pauschale else 0

/-! ## § 57: Entlohnung des Vertreters -/

/-- Die Abrechnung zwischen Vertreter und Partei in Cent. -/
structure Abrechnung where
  /-- Was der Vertreter von der Partei verlangen kann. -/
  anwalt : Nat
  /-- Was die Partei nach Aufwandersatz selbst trägt. -/
  partei : Nat
  deriving DecidableEq, Repr

/-- Der Entlohnungsanspruch des Vertreters gegen die Partei bleibt unberührt; der Aufwandersatz mindert nur, was die Partei
selbst trägt.
@key p57/t1 -/
def abrechnung (honorar aufwandersatz : Nat) : Abrechnung :=
  ⟨honorar, honorar - aufwandersatz⟩

/-! ## Beispiele -/

/-- Beispiel (Kürzungen, beidseitig): Eine Hälfte von 1000 ist 500, nicht 499 oder 501; drei Viertel von 1000 sind 750; ein Betrag,
der sich nicht ganzzahlig kürzen lässt (ein Viertel weniger von 1001), entspricht keinem ganzzahligen Wert. -/
theorem kuerzung_beispiele :
    Kuerzung.haelfte.entspricht 1000 500 = true ∧ Kuerzung.haelfte.entspricht 1000 499 = false ∧
    Kuerzung.haelfte.entspricht 1000 501 = false ∧ Kuerzung.viertel.entspricht 1000 750 = true ∧
    Kuerzung.viertel.entspricht 1000 751 = false ∧ Kuerzung.keine.entspricht 1000 1000 = true ∧
    Kuerzung.haelfte.entspricht 1001 500 = false ∧ Kuerzung.haelfte.entspricht 1001 501 = false := by
  decide

/-- Beispiel (alle Ausgänge von `klaglosstellung`): alle Punkte rechtzeitig: wie Aufhebung mit Kürzung um ein Viertel; nur ein Punkt
von zwei: ohne Kürzung; verspätet: ohne Kürzung; kein Punkt klaglos: nicht geregelt. -/
theorem klaglosstellung_beispiele :
    klaglosstellung 2 2 ⟨2026, 5, 1⟩ (.gesetzt ⟨2026, 5, 10⟩) = ⟨.wieAufhebung, .viertel⟩ ∧
    klaglosstellung 2 1 ⟨2026, 5, 1⟩ (.gesetzt ⟨2026, 5, 10⟩) = ⟨.wieAufhebung, .keine⟩ ∧
    klaglosstellung 2 2 ⟨2026, 5, 11⟩ (.gesetzt ⟨2026, 5, 10⟩) = ⟨.wieAufhebung, .keine⟩ ∧
    klaglosstellung 2 0 ⟨2026, 5, 1⟩ (.gesetzt ⟨2026, 5, 10⟩) = ⟨.nichtGeregelt, .keine⟩ ∧
    klaglosstellung 2 3 ⟨2026, 5, 1⟩ (.gesetzt ⟨2026, 5, 10⟩) = ⟨.nichtGeregelt, .keine⟩ := by
  decide

/-- Grenzfall: Am letzten Tag der Frist ist die Klaglosstellung noch rechtzeitig, einen Tag danach nicht mehr. -/
theorem klaglosstellung_grenze :
    (klaglosstellung 1 1 ⟨2026, 5, 10⟩ (.gesetzt ⟨2026, 5, 10⟩)).kuerzung = .viertel ∧
    (klaglosstellung 1 1 ⟨2026, 5, 11⟩ (.gesetzt ⟨2026, 5, 10⟩)).kuerzung = .keine := by
  decide

/-- Beispiel zur Analogie (Ra 2025/03/0070): Eine Klaglosstellung vor Einleitung des Vorverfahrens bekommt die Kürzung, obwohl
keine Frist gesetzt war (Lesart der Rechtsprechung, nicht des Wortlauts). -/
theorem klaglosstellung_vor_vorverfahren :
    klaglosstellung 1 1 ⟨2026, 5, 1⟩ .vorVorverfahren = ⟨.wieAufhebung, .viertel⟩ := by
  decide

/-- Beispiel (alle Ausgänge von `wiederaufnahme`): nicht bewilligt, kein Grund, keine Erschleichung, Anspruch, offen. -/
theorem wiederaufnahme_beispiele :
    wiederaufnahme false true .ja 500 = .nichtBewilligt ∧
    wiederaufnahme true false .ja 500 = .keinAnspruchNachAbs1 ∧
    wiederaufnahme true true .nein 500 = .keinAnspruchNachAbs1 ∧
    wiederaufnahme true true .ja 500 = .anspruch .haelfte 500 ∧
    wiederaufnahme true true .offen 500 = .offen := by
  decide

/-- Beispiel zu `fristsetzung` (alle Ausgänge): Vorgehen nach § 42a ohne Ausnahme; Einstellung mit halber Pauschale; Ausnahme nach Z 3;
offene Ausnahme; sonstige Erledigung nie offen. -/
theorem fristsetzung_beispiele :
    fristsetzung .vorgegangenNach42a ⟨.nein, none, .nein, .nein⟩ ⟨2026, 3, 1⟩ = .beurteilung ⟨.wieAufhebung, .keine⟩ ∧
    fristsetzung .eingestelltNachholung ⟨.nein, none, .nein, .nein⟩ ⟨2026, 3, 1⟩ = .beurteilung ⟨.nurHoehe, .haelfte⟩ ∧
    fristsetzung .vorgegangenNach42a ⟨.nein, none, .nein, .ja⟩ ⟨2026, 3, 1⟩ = .abs1Entfaellt ∧
    fristsetzung .vorgegangenNach42a ⟨.nein, none, .offen, .nein⟩ ⟨2026, 3, 1⟩ = .offen ∧
    fristsetzung .sonstige ⟨.nein, none, .offen, .offen⟩ ⟨2026, 3, 1⟩ = .beurteilung ⟨.nichtGeregelt, .keine⟩ := by
  decide

/-- Beispiel zu Z 1 (beide Seiten): Gründe nachgewiesen und vor Einbringung bekannt gegeben ist die Ausnahme; am Tag der
Einbringung bekannt gegeben ist es nicht („vor Einbringung“); nicht bekannt gegeben macht Z 1 feststehend falsch, auch bei offenem
Nachweis. -/
theorem ausnahme_z1_beispiele :
    (Ausnahmen.mk .ja (some ⟨2026, 2, 28⟩) .nein .nein).greift ⟨2026, 3, 1⟩ = .ja ∧
    (Ausnahmen.mk .ja (some ⟨2026, 3, 1⟩) .nein .nein).greift ⟨2026, 3, 1⟩ = .nein ∧
    (Ausnahmen.mk .offen none .nein .nein).greift ⟨2026, 3, 1⟩ = .nein := by
  decide

/-! ## Sätze -/

/-- Halbe Pauschale ist kleiner als der Grundbetrag, drei Viertel ebenso (bei positivem Grundbetrag). -/
theorem kuerzung_kleiner (grund f : Nat) (hg : 0 < grund) :
    (Kuerzung.haelfte.entspricht grund f = true → f < grund) ∧
    (Kuerzung.viertel.entspricht grund f = true → f < grund) := by
  unfold Kuerzung.entspricht Kuerzung.faktor
  constructor <;> intro h <;> simp at h <;> omega

/-- Ohne Bewilligung gibt es keinen Anspruch, auch bei feststehender Erschleichung (Fr 2025/02/0001). -/
theorem wiederaufnahme_nicht_bewilligt (g : Bool) (e : Wertung) (n : Nat) :
    wiederaufnahme false g e n = .nichtBewilligt := by
  rfl

/-- Der Schriftsatzaufwand nach Wiederaufnahme hat die halbe Pauschale (Abs 2). -/
theorem wiederaufnahme_schriftsatz_haelfte (n : Nat) :
    wiederaufnahme true true .ja n = .anspruch .haelfte n := by
  rfl

/-- Monotonie (AGENTS.md 3.2): Wird die Erschleichung entschieden, bleibt ein entschiedenes Ergebnis gleich. -/
theorem wiederaufnahme_monoton (b g : Bool) (n : Nat) :
    letI := Verfeinerbar.flach Anspruch.offen
    Monoton (fun e : Wertung => wiederaufnahme b g e n) := by
  letI := Verfeinerbar.flach Anspruch.offen
  intro a a' h
  have h' : a = Wertung.offen ∨ a = a' := h
  show wiederaufnahme b g a n = Anspruch.offen ∨ wiederaufnahme b g a n = wiederaufnahme b g a' n
  rcases h' with h' | h'
  · subst h'
    cases b <;> cases g <;> simp [wiederaufnahme]
  · subst h'
    exact Or.inr rfl

private theorem oder_ja_rechts (x : Wertung) : Wertung.oder x .ja = .ja := by
  cases x <;> rfl

/-- Feststehend schlägt offen (Abs 2): Eine feststehende Ausnahme (hier Z 3 mutwillig) entscheidet, auch wenn Z 1 und Z 2 offen
sind. -/
theorem fristsetzung_feststehend_schlaegt_offen (e : Erledigung) (ne : e ≠ .sonstige) (d : Datum) (b : Option Datum) :
    fristsetzung e ⟨.offen, b, .offen, .ja⟩ d = .abs1Entfaellt := by
  have h : Ausnahmen.greift ⟨.offen, b, .offen, .ja⟩ d = .ja := oder_ja_rechts _
  show fristsetzungW e (Ausnahmen.greift ⟨.offen, b, .offen, .ja⟩ d) = _
  rw [h]
  cases e
  · rfl
  · rfl
  · exact absurd rfl ne

/-- Ein Fall außerhalb von Abs 1 ist nie offen, wie auch immer die Ausnahmen stehen. -/
theorem fristsetzung_sonst_nie_offen (a : Ausnahmen) (d : Datum) :
    fristsetzung .sonstige a d ≠ .offen := by
  intro h
  cases h

/-- Monotonie (AGENTS.md 3.2): Wird die Wertung, ob eine Ausnahme greift, entschieden, bleibt ein entschiedenes Ergebnis gleich. -/
theorem fristsetzungW_monoton (e : Erledigung) :
    letI := Verfeinerbar.flach Folge.offen
    Monoton (fristsetzungW e) := by
  letI := Verfeinerbar.flach Folge.offen
  intro a a' h
  have h' : a = Wertung.offen ∨ a = a' := h
  show fristsetzungW e a = Folge.offen ∨ fristsetzungW e a = fristsetzungW e a'
  rcases h' with h' | h'
  · subst h'
    cases e
    · exact Or.inl rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
  · subst h'
    exact Or.inr rfl

/-- Monotonie in der Ausnahme „mutwillig“ (Z 3): Entscheidet man sie, bleibt ein entschiedenes Ergebnis gleich. -/
theorem fristsetzung_monoton (e : Erledigung) (g : Wertung) (b : Option Datum) (v : Wertung) (d : Datum) :
    letI := Verfeinerbar.flach Folge.offen
    Monoton (fun m : Wertung => fristsetzung e ⟨g, b, v, m⟩ d) := by
  letI := Verfeinerbar.flach Folge.offen
  intro a a' h
  exact fristsetzungW_monoton e _ _ (Wertung.oder_mono (Wertung.verfeinert_refl _) h)

/-- Ohne Anwalt kein Schriftsatzaufwand (Fr 2024/11/0006). -/
theorem schriftsatzbetrag_ohne_anwalt (p : Nat) : schriftsatzbetrag false p = 0 ∧ schriftsatzbetrag true p = p := by
  exact ⟨rfl, rfl⟩

/-- Der Entlohnungsanspruch des Vertreters hängt nicht vom Aufwandersatz ab (§ 57); die Partei trägt nur, was nicht ersetzt wird. -/
theorem entlohnung_unabhaengig (h a b : Nat) : (abrechnung h a).anwalt = (abrechnung h b).anwalt := by
  rfl

/-- Beispiel zu § 57: Bei 1000 Cent Honorar und 600 Cent Aufwandersatz verlangt der Vertreter 1000 Cent, die Partei trägt 400. -/
theorem abrechnung_beispiel : abrechnung 1000 600 = ⟨1000, 400⟩ ∧ abrechnung 1000 1200 = ⟨1000, 0⟩ := by
  decide

/-- Beispiel zu Abs 3 (sinngemäß § 53): bei gemeinsamem Antrag an den Erstangeführten; getrennt durch denselben Vertreter an die
niedrigste Geschäftszahl; getrennt durch verschiedene Vertreter gesondert. -/
theorem abs3_beispiele :
    abs3 true false true [⟨7, 2026, 4, 9⟩, ⟨8, 2026, 4, 1⟩] = .an 7 ∧
    abs3 false true true [⟨7, 2026, 4, 9⟩, ⟨8, 2026, 4, 1⟩] = .an 8 ∧
    abs3 false false true [⟨7, 2026, 4, 9⟩, ⟨8, 2026, 4, 1⟩] = .gesondert := by
  decide

end AustrianLawLean.VwGG.AufwandersatzSonderfaelle
