import AustrianLawLean.BPGG.Anpassung
import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.BPGG.Uebergang1993BPGG
import AustrianLawLean.Grundlagen.Datum

/-!
# Ausgleich für den Übergang zum Pflegegeld (§ 44) und Datenabgleich (§ 45 BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 44 (`NOR40245794`), § 45 (`NOR40202372`).

Das Modul erfasst den Ausgleich, der zum 1. Juli 1993 zu leisten ist, wenn das Pflegegeld nach § 38 oder § 40 unter der bisherigen pflegebezogenen Geldleistung liegt, wenn die Anrechnung nach § 7 den Betrag unter die bisherige Leistung drückt oder wenn nach der Anrechnung nichts ausgezahlt wird (Abs 1), die Anrechnung von Erhöhungen und den Mindestbetrag von 1,50 Euro (Abs 2), die Anpassung bei Änderung der Sachlage (Abs 3) und die Erhöhungen 2005, 2009, 2016 und die jährliche Anpassung ab 2020 (Abs 5 bis 8) sowie den Sonderfall der Familienbeihilfe 2023 (Abs 9). Abs 4 (sinngemäße Anwendung der Regeln für das Pflegegeld) ist ein Verweis. Der Datenabgleich des § 45 für die Anrechnung nach § 7 ist als Befugnis und Löschpflicht abgebildet. Beträge in Cent je Monat; die Anpassungsfaktoren stammen aus `AustrianLawLean.BPGG.Anpassung`, die Bausteine der Übergangsbestimmungen aus `AustrianLawLean.BPGG.Uebergang1993BPGG`. Die Anrechnung nach § 7 selbst ist in einem Modul eines anderen Pakets modelliert und wird hier nur als Betrag `angerechnet` übernommen.

Zitate:
* **§ 44 BPGG:**
  * § 44 Abs 1 Satz 1: „Ab 1. Juli 1993 ist ein Ausgleich zu leisten, wenn“
  * § 44 Abs 1 Z 1: „das Pflegegeld gemäß § 38 oder § 40 betragsmäßig geringer ist als die bisherige pflegebezogene Geldleistung (einschließlich allfälliger Sonderzahlungsanteile),“
  * § 44 Abs 1 Z 2: „sich auf Grund der Anrechnung gemäß § 7 ein Betrag ergibt, der unter dem Betrag der bisherigen pflegebezogenen Leistungen liegt oder“
  * § 44 Abs 1 Z 3: „auf Grund der Anrechnung gemäß § 7 kein Pflegegeld ausgezahlt wird.“
  * § 44 Abs 1 Schlussteil: „Der Ausgleich nach Z 1 und 2 ist in Höhe des Unterschiedsbetrages zwischen dem gebührenden Pflegegeld und den bisherigen pflegebezogenen Geldleistungen und der Ausgleich nach Z 3 in Höhe jener Leistung zu erbringen, die auf Grund des Inkrafttretens dieses Bundesgesetzes mit 1. Juli 1993 entfallen ist.“
  * § 44 Abs 2 Satz 1: „Auf die gemäß Abs. 1 gewährten Ausgleiche sind Erhöhungen des Pflegegeldes auf Grund einer Einordnung in eine höhere Stufe entsprechend anzurechnen.“
  * § 44 Abs 2 Satz 2: „Gleiches gilt für die gemäß Abs. 1 Z 3 gewährten Ausgleiche bei Erhöhungen der gemäß § 7 anrechenbaren pflegebezogenen Leistungen, die sich auf Grund einer höheren Einreihung ergeben.“
  * § 44 Abs 2 Satz 3: „Ausgleiche gebühren nicht, wenn die Höhe des Ausgleiches 1,50 Euro monatlich nicht erreicht.“
  * § 44 Abs 3: „Tritt eine Änderung in der Sachlage ein, die nach den bis zum 30. Juni 1993 geltenden gesetzlichen Regelungen die Minderung oder Entziehung jener pflegebezogenen Leistung, an deren Stelle der Ausgleich gewährt wird, zur Folge hätte, ist der Ausgleich entsprechend zu mindern oder zu entziehen.“
  * § 44 Abs 4: „Soweit in den Abs. 1 bis 3 nichts anderes bestimmt ist, sind auf Ausgleiche die für das Pflegegeld geltenden Regelungen sinngemäß anzuwenden.“
  * § 44 Abs 5 Satz 1: „Die Ausgleiche gemäß Abs. 1 sind mit Wirkung vom 1. Jänner 2005 von Amts wegen um 2% zu erhöhen und gemäß § 18 Abs. 4 auf Beträge von vollen 10 Cent zu runden.“
  * § 44 Abs 5 Satz 2: „Der Vervielfachung sind die für das Jahr 2004 gebührenden Beträge zugrunde zu legen.“
  * § 44 Abs 6 Satz 1: „Die Ausgleiche gemäß Abs. 1 sind mit Wirkung vom 1. Jänner 2009 von Amts wegen wie folgt zu erhöhen und gemäß § 18 Abs. 4 auf Beträge von vollen 10 Cent zu runden:“
  * § 44 Abs 6 Z 1: „bei einem Anspruch auf ein Pflegegeld der Stufen 1 oder 2 um 4%,“
  * § 44 Abs 6 Z 2: „bei einem Anspruch auf ein Pflegegeld der Stufen 3 bis 5 um 5% und“
  * § 44 Abs 6 Z 3: „bei einem Anspruch auf ein Pflegegeld der Stufen 6 oder 7 um 6%.“
  * § 44 Abs 6 Schlussteil: „Der Vervielfachung sind die für das Jahr 2008 gebührenden Beträge zugrunde zu legen.“
  * § 44 Abs 7 Satz 1: „Die Ausgleiche gemäß Abs. 1 sind mit Wirkung vom 1. Jänner 2016 von Amts wegen um 2% zu erhöhen und gemäß § 18 Abs. 4 auf Beträge von vollen 10 Cent zu runden.“
  * § 44 Abs 7 Satz 2: „Der Vervielfachung sind die für das Jahr 2015 gebührenden Beträge zugrunde zu legen.“
  * § 44 Abs 8 Satz 1: „Die Ausgleiche gemäß Abs. 1 sind mit Wirkung vom 1. Jänner 2020 und in der Folge mit 1. Jänner jeden Jahres von Amts wegen mit dem Anpassungsfaktor des § 108f ASVG zu vervielfachen und gemäß § 18 Abs. 4 auf Beträge von vollen 10 Cent zu runden.“
  * § 44 Abs 8 Satz 2: „Der Vervielfachung sind die für das jeweils vorangegangene Jahr ermittelten und gerundeten Beträge zugrunde zu legen.“
  * § 44 Abs 9: „Die Ausgleiche gemäß Abs. 1 zu einem Pflegegeld, bei dem die Anrechung der Erhöhung der Familienbeihilfe für erheblich behinderte Kinder aufgrund der Änderung des § 7 entfällt, sind aus diesem Grund mit Wirkung vom 1. Jänner 2023 von Amts wegen nicht neu zu bemessen.“
* **§ 45 BPGG:**
  * § 45 Satz 1: „Zum Zwecke der Anrechnung gemäß § 7 dürfen die personenbezogenen Daten von Anspruchsberechtigten nach den Versorgungsgesetzen vom Bundesamt für Soziales und Behindertenwesen bzw. von den Ämtern der Landesregierungen an die Entscheidungsträger nach diesem Bundesgesetz übermittelt werden.“
  * § 45 Satz 2: „Diejenigen personenbezogenen Daten, die von den Entscheidungsträgern nicht zur Feststellung der Anrechnung nach § 7 benötigt werden, sind nach Durchführung des Abgleichs zu löschen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 44 (6 Treffer), § 45 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 44, OGH **RS0106700** (`ECLI:AT:OGH0002:1996:RS0106700`, 10ObS2354/96s; 1996-11-05): »Da Bundesgesetzgeber und Landesgesetzgeber (schon aus dem in Art 2 B-VG abzuleitenden Bundesstaatsprinzip) untereinander unterschiedliche Regelungen schaffen dürfen, ist es auch grundsätzlich nicht zu beanstanden, wenn Bundesgesetzgeber und Landesgesetzgeber im Zusammenhang mit ihrem jeweiligen Regelungsbereich - zwar die gleiche Rechtsmaterie betreffend und dem gleichen rechtspolitischen Ziel einer möglichst umfassenden, bundesweiten Pflegevorsorge (Art 1 der Vereinbarung zwischen dem Bund und den Ländern, BGBl 1993/866) verpflichtet - übergangsrechtlich jeweils nur Leistungen ihrer eigenen Hoheitsbereiche "auffangen" wollten, ohne gleichzeitig Leistungen des jeweils anderen miteinzubeziehen.«
  * Einordnung: Bund und Länder durften übergangsrechtlich je nur ihre eigenen Leistungen ‚auffangen‘. Grundlage für die Beschränkung des Ausgleichs auf Bundesleistungen; im Modell als `Rechtsgrundlage` (aus dem Modul zum Übergangsrecht 1993) in `Lage.grundlage`.
* § 44, OGH **RS0106695** (`ECLI:AT:OGH0002:1996:RS0106695`, 10ObS2354/96s; 1996-11-05): »Ein Ausgleich nach § 44 Abs 1 Z 1 BPGG darf nur dann gewährt werden, wenn die bisherige pflegebezogene Geldleistung aufgrund bundesgesetzlicher Regelungen zuerkannt war; die Gewährung eines Ausgleiches für eine entfallende landesgesetzliche Leistung ist hingegen weder auf der Grundlage des § 44 BPGG noch einer sonstigen Bestimmung dieses allein maßgeblichen Bundesgesetzes zulässig. (Hier: Entfall einer Ausgleichszulage nach Art IX Abs 1 Z 1 oö PGG ab dem Bezug einer Witwenpension nach dem BSVG.)«
  * Einordnung: Ausgleich nach Abs 1 Z 1 nur, wenn die bisherige Leistung auf bundesgesetzlicher Regelung beruhte; Landesleistungen weder nach § 44 noch sonst. Modelliert: `grund` liefert `keiner` bei `ausschliesslichLandesrecht` (Satz `nicht_erfasst`). Der Rechtssatz nennt Z 1; das Modell überträgt es auf Z 2 und 3, weil ‚bisherige pflegebezogene Leistung‘ in § 38 Abs 1 als Leistung nach den Normen des § 3 bestimmt ist (Annahme, siehe unten).
* § 44, OGH **RS0106697** (`ECLI:AT:OGH0002:1996:RS0106697`, 10ObS2354/96s; 1996-11-05): »Bei § 44 BPGG handelt es sich um eine ausschließlich das übergangsrechtliche Problem eines Minderbezuges zum Datum und damit "aufgrund des Inkrafttretens" (§ 44 Abs 1 letzter Halbsatz leg cit) am 1.7.1993 regelnde Bestimmung, die schon nach ihrem Wortlaut auf spätere Anlaßfälle, die keine Übergangsfälle sind, nicht erweiterbar ist.«
  * Einordnung: § 44 regelt nur das Übergangsproblem eines Minderbezuges zum 1. Juli 1993 und ist auf spätere Anlassfälle nicht erweiterbar. Modelliert als `entstandenMitInkrafttreten`.
* § 44, OGH **RS0106699** (`ECLI:AT:OGH0002:1996:RS0106699`, 10ObS2354/96s; 1996-11-05): »Der Oberste Gerichtshof hat keine verfassungsmäßigen, näherhin gleichheitswidrigen Bedenken gegen die sich aus der klaren Gesetzeslage der Übergangsregelungen im BPGG und in den Landes-Pflegegeldgesetzen ergebende Konsequenz einer Beendigung der landesgesetzlich bezogenen Ausgleichszahlung im Falle der Anspruchsberechtigung nach dem BPGG.«
  * Einordnung: Keine verfassungsrechtlichen Bedenken gegen die Beendigung landesgesetzlicher Ausgleichszahlungen bei Anspruch nach dem BPGG. Verfassungsrechtliche Würdigung, keine Rechenregel; nicht modelliert.
* § 44, OGH **RS0106696** (`ECLI:AT:OGH0002:1996:RS0106696`, 10ObS2354/96s; 1996-11-05): »Wenn das BPGG als Bundesgesetz keine Übergangsregelung hinsichtlich ausschließlich landesgesetzlich gewährter Vorleistungen anordnet, so ist die Regelung des Pflegegeldes deswegen noch nicht lückenhaft. Es ist vielmehr deutlich, daß der Bundesgesetzgeber einen solchen (auch kompetenzmäßig von seiner Gerenz schwerlich beeinflußbaren) Anspruch nicht gewähren wollte, indem er den vom Übergangsrecht begünstigten Personenkreis im § 38 Abs 1 BPGG abschließend umschrieben hat.«
  * Einordnung: Das BPGG ist nicht lückenhaft, weil es keine Übergangsregelung für ausschließlich landesgesetzliche Vorleistungen trifft; der Personenkreis des § 38 Abs 1 ist abschließend. Stützt die Beschränkung auf Leistungen nach den Normen des § 3.
* § 44, OGH **RS0106698** (`ECLI:AT:OGH0002:1996:RS0106698`, 10ObS2354/96s; 1996-11-05): »Ein Versicherter hat einen Rechtsanspruch nur auf die im Gesetz vorgesehenen Leistungen (VfGH Slg 3670).«
  * Einordnung: Ein Versicherter hat Rechtsanspruch nur auf die im Gesetz vorgesehenen Leistungen. Allgemeiner Grundsatz; stützt, dass `ausgleich` ohne gesetzlichen Grund 0 liefert (‚kein Ausgleich nach § 44‘).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung. Die gelesenen Rechtssätze zu § 44 ergänzen den Wortlaut (‚nur Bundesleistungen‘, ‚nur Übergangsfälle‘), widersprechen ihm aber nicht, weil § 38 Abs 1 die ‚bisherige pflegebezogene Leistung‘ ohnehin auf Leistungen nach den Normen des § 3 beschränkt. Zwei Wortlautfragen (Mindestbetrag nach Anrechnung von Erhöhungen, Z 3 bei gleichzeitiger Z 1) stehen unter den Annahmen.

## Befunde

* **Drei Gründe, ein Betrag (`z1_beispiele`, `z2_beispiele`, `z3_beispiele`):** Ein gleich hoher Betrag löst weder Z 1 noch Z 2 aus (1 Cent darunter schon). Wird nach der Anrechnung nichts ausgezahlt, auch bei einer Anrechnung über dem Pflegegeld, gebührt die entfallene Leistung.
* **Höchstens die bisherige Leistung (`ausgleich_hoechstens_bisherig`):** Der Ausgleich nach Z 1 und 2 übersteigt die bisherige Leistung nie.
* **Mindestbetrag im Ausgleich (`mindestbetrag_im_ausgleich`):** `ausgleich` und `ausgleichAm` wenden den Mindestbetrag an (1 Cent gebührt nicht, 150 Cent gebühren); `ausgleichVorMindestbetrag` zeigt den Unterschiedsbetrag davor.
* **Mindestbetrag (`mindestbetrag_grenzen`):** 149 Cent gebühren nicht, 150 Cent gebühren; wie der Mindestbetrag nach Anrechnung von Erhöhungen wirkt, ist eine Lesart (`lesarten_mindestbetrag`).
* **Rundung (`folgejahr_beispiele`):** 2 % von 100,50 Euro sind 102,51 Euro und werden auf 102,50 Euro gerundet; ab 2020 wird jahresweise vom gerundeten Vorjahr aus gerechnet (`nach_jahren_beispiele`).
* **Kein Ausgleich ohne Übergangsfall (`nicht_erfasst`):** Landesleistungen und spätere Anlassfälle ergeben keinen Ausgleich nach § 44.

## Annahmen

**Annahmen:**

* **Mindestbetrag nach Erhöhungen (Abs 2 Satz 3):** ‚Wenn die Höhe des Ausgleiches 1,50 Euro monatlich nicht erreicht‘ lässt offen, ob das für den Ausgleich bei Beginn oder für den jeweiligen Monatsbetrag nach Anrechnung von Erhöhungen gilt. Bei Beginn des Ausgleichs fallen beide Lesarten zusammen (`ausgleich`); nach Erhöhungen führt das Modell beide Lesarten (`Lesart`) und entscheidet nicht; `lesarten_mindestbetrag` zeigt, wo sie auseinandergehen.
* **Z 1 und Z 2 zugleich, Z 3 (Abs 1):** Der Schlussteil bildet bei Z 1 und 2 den Unterschiedsbetrag zum ‚gebührenden Pflegegeld‘; das Modell nimmt dafür den ausbezahlten Betrag nach der Anrechnung. Wird nichts ausgezahlt (Z 3), gilt die entfallene Leistung (`entfallenerBetrag`, vom Aufrufer genannt).
* **RS0106695 gilt für alle Gründe:** Der Rechtssatz nennt Z 1. Das Modell überträgt ihn auf Z 2 und 3, weil § 38 Abs 1 die ‚bisherige pflegebezogene Leistung‘ als Leistung nach den Normen des § 3 einführt und § 44 diesen Begriff verwendet. Das ist eine Folgerung aus dem Wortlaut, kein eigener Rechtssatz.
* **Abs 5 bis 8:** Die Vorjahresbeträge (‚für das Jahr 2004 gebührende Beträge‘ usw.) bringt der Aufrufer mit; die Faktoren der Jahre 2020 bis 2027 liefert `Anpassung.faktor`, für spätere Jahre gibt es keinen (`none`). Dass der Ausgleich zwischen den genannten Jahren sonst unverändert bleibt, folgt nicht aus einem Satz; das Modell liefert dort `none` (‚keine Erhöhung angeordnet‘) und rechnet den Betrag nicht fort.
* **Tatsachen:** Rechtsgrundlage, bisherige Leistung, Pflegegeld, Anrechnung und entfallene Leistung bringt der Aufrufer mit.

## Nicht modelliert

* @nicht-modelliert p44/abs4: Verweis: Auf Ausgleiche gelten sinngemäß die für das Pflegegeld geltenden Regelungen, soweit Abs 1 bis 3 nichts anderes bestimmen; keine eigene Rechenregel, die Pflegegeld-Regeln stehen in anderen Modulen.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul, ein gemeinsamer Lauf nach der Überarbeitung): 119 Mutanten, 106 gültig, 104 getötet, 2 überlebt, 13 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine (0 von 21). Definitionen ohne Killer: keine. Definition ohne gültigen Mutanten: `ausgleich` (Verkettung von `gebuehrend` und `ausgleichVorMindestbetrag`, jeder Mutant ist ein Typfehler; die Teile werden einzeln getötet). Nicht mutiert: `muster` (Beispielwert).
* Überlebende, beide gleichwertig: `erhoehungsfaktor` mit `2 ≤` statt `3 ≤` (Stufe 2 wird im Zweig davor erledigt) und mit `2019 ≤` statt `2020 ≤` (`faktor 2019` ist `none`, wie der Zweig danach).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44, 45 BPGG (Ausgleichszahlungen) | `z1_beispiele`, `z2_beispiele`, `z3_beispiele`, `nicht_erfasst`, `ausgleich_hoechstens_bisherig`, `ausgleich_ab_inkrafttreten`

namespace AustrianLawLean.BPGG.AusgleichBPGG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BPGG.Pflegegeld (Stufe)
open AustrianLawLean.BPGG.Anpassung (anpassen faktor)
open AustrianLawLean.BPGG.Uebergang1993BPGG (Anordnung Rechtsgrundlage beginnNeuesRecht)

/-! ## Der Ausgleich nach § 44 Abs 1 -/

/-- Die Tatsachen für den Ausgleich (alle Beträge in Cent je Monat). -/
structure Lage where
  /-- Worauf die bisherige pflegebezogene Leistung beruht (RS0106695: ein Ausgleich setzt Bundesrecht voraus). -/
  grundlage : Rechtsgrundlage
  /-- Der Ausgleich entsteht ‚auf Grund des Inkrafttretens‘ am 1. Juli 1993, nicht erst aus einem späteren Anlass (RS0106697). -/
  entstandenMitInkrafttreten : Bool
  /-- Die bisherige pflegebezogene Geldleistung einschließlich allfälliger Sonderzahlungsanteile. -/
  bisherigeLeistung : Nat
  /-- Das Pflegegeld, bevor die Anrechnung nach § 7 wirkt. -/
  pflegegeld : Nat
  /-- Das Pflegegeld wurde nach § 38 oder § 40 gewährt (Voraussetzung der Z 1). -/
  pflegegeldNachParagraph38Oder40 : Bool
  /-- Der Betrag, der nach § 7 auf das Pflegegeld angerechnet wird (0: keine Anrechnung). -/
  angerechnet : Nat
  /-- Für Z 3: die Leistung, die auf Grund des Inkrafttretens mit 1. Juli 1993 entfallen ist. -/
  entfallenerBetrag : Nat
  deriving DecidableEq, Repr

/-- Der ausbezahlte Betrag nach der Anrechnung des § 7. -/
def ausbezahlt (l : Lage) : Nat := l.pflegegeld - l.angerechnet

/-- Der Grund, aus dem ein Ausgleich zu leisten ist. -/
inductive Grund where
  /-- Z 1: Das Pflegegeld nach § 38 oder § 40 ist betragsmäßig geringer als die bisherige Leistung. -/
  | z1
  /-- Z 2: Auf Grund der Anrechnung ergibt sich ein Betrag unter dem der bisherigen Leistung. -/
  | z2
  /-- Z 3: Auf Grund der Anrechnung wird kein Pflegegeld ausgezahlt. -/
  | z3
  /-- Keiner der drei Gründe (oder vom Ausgleich nicht erfasst); kein Ausgleich nach § 44 Abs 1. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 44 Abs 1 Satz 1, Z 1 bis 3:** Ab 1. Juli 1993 ist ein Ausgleich zu leisten, wenn das Pflegegeld nach § 38 oder § 40 geringer ist als die bisherige Leistung (Z 1), wenn
sich nach der Anrechnung ein Betrag unter der bisherigen Leistung ergibt (Z 2) oder wenn nach der Anrechnung kein Pflegegeld ausgezahlt wird (Z 3). Nur Leistungen nach den
Normen des § 3 sind erfasst (RS0106695, RS0106696, RS0106699), nur Übergangsfälle (RS0106697). Z 3 hat Vorrang, weil dort nichts ausgezahlt wird; ein gleichzeitig vorliegendes
Z 1 oder Z 2 ändert das Ergebnis nicht (dort wird der Unterschiedsbetrag zum Auszahlungsbetrag gebildet, nicht zum Pflegegeld).
@key p44/abs1/satz1
@key p44/abs1/z1
@key p44/abs1/z2
@key p44/abs1/z3 -/
def grund (l : Lage) : Grund :=
  if l.grundlage = .ausschliesslichLandesrecht || l.entstandenMitInkrafttreten = false then .keiner
  else if 0 < l.angerechnet && ausbezahlt l = 0 then .z3
  else if 0 < l.angerechnet && ausbezahlt l < l.bisherigeLeistung then .z2
  else if l.pflegegeldNachParagraph38Oder40 = true && l.pflegegeld < l.bisherigeLeistung then .z1
  else .keiner

/-- Der Mindestbetrag: **§ 44 Abs 2 Satz 3:** Ausgleiche gebühren nicht, wenn ihre Höhe 1,50 Euro monatlich (150 Cent) nicht erreicht.
@key p44/abs2/satz3 -/
def mindestbetrag : Nat := 150

/-- **§ 44 Abs 2 Satz 3:** Der gebührende Ausgleich: unter 150 Cent gebührt nichts.
@key p44/abs2/satz3 -/
def gebuehrend (a : Nat) : Nat := if mindestbetrag ≤ a then a else 0

/-- **§ 44 Abs 1 Schlussteil:** Der Ausgleich nach Z 1 und 2 ist der Unterschiedsbetrag zwischen dem gebührenden Pflegegeld (dem ausbezahlten Betrag) und den bisherigen
Geldleistungen, der Ausgleich nach Z 3 ist die entfallene Leistung. Ohne Grund: 0 (kein Ausgleich nach § 44 Abs 1).
@key p44/abs1/s1 -/
def ausgleichVorMindestbetrag (l : Lage) : Nat :=
  match grund l with
  | .z3 => l.entfallenerBetrag
  | .z1 | .z2 => l.bisherigeLeistung - ausbezahlt l
  | .keiner => 0

/-- **§ 44 Abs 1 und Abs 2 Satz 3:** Der gebührende Ausgleich bei Beginn: der Unterschiedsbetrag oder die entfallene Leistung, wenn er 1,50 Euro monatlich erreicht, sonst 0. Bei Beginn des Ausgleichs führen
beide Lesarten des Mindestbetrags (`Lesart`) zum selben Ergebnis, weil der Anfangsbetrag der Monatsbetrag ist.
@key p44/abs1/s1
@key p44/abs2/satz3 -/
def ausgleich (l : Lage) : Nat := gebuehrend (ausgleichVorMindestbetrag l)

/-- Der Ausgleich zu einem Tag: vor dem 1. Juli 1993 sagt § 44 Abs 1 nichts (`none`), ab 1. Juli 1993 ist der Ausgleich zu leisten.
@key p44/abs1/satz1
@key p44/abs2/satz3 -/
def ausgleichAm (tag : Datum) (l : Lage) : Option Nat :=
  if Datum.lt tag beginnNeuesRecht then none else some (ausgleich l)

/-! ## Abs 2 und 3: Anrechnung von Erhöhungen, Mindestbetrag, Änderung der Sachlage -/

/-- **§ 44 Abs 2 Satz 1 und 2:** Auf den Ausgleich sind Erhöhungen des Pflegegeldes auf Grund einer höheren Stufe (Z 1 und 2) bzw. Erhöhungen der anrechenbaren Leistungen auf
Grund einer höheren Einreihung (Z 3) anzurechnen; der Ausgleich sinkt um die Erhöhung, höchstens auf 0.
@key p44/abs2/satz1
@key p44/abs2/satz2 -/
def ausgleichNachErhoehung (g : Grund) (a erhoehungPflegegeld erhoehungAnrechenbar : Nat) : Nat :=
  match g with
  | .z1 | .z2 => a - erhoehungPflegegeld
  | .z3 => a - erhoehungAnrechenbar
  | .keiner => a

/-- Die zwei Lesarten des Mindestbetrags nach Anrechnung von Erhöhungen (siehe Annahmen): `monatsbetrag`: Satz 3 prüft den Betrag nach der Anrechnung jedes Monats;
`anfangsbetrag`: Satz 3 prüft nur den ursprünglichen Ausgleich. -/
inductive Lesart where
  /-- Der Mindestbetrag gilt für den jeweiligen Monatsbetrag. -/
  | monatsbetrag
  /-- Der Mindestbetrag gilt nur für den Ausgleich bei Beginn. -/
  | anfangsbetrag
  deriving DecidableEq, Repr

/-- **§ 44 Abs 2 Satz 1 bis 3** zusammen, nach Lesart. -/
def ausgleichMonat (lesart : Lesart) (g : Grund) (anfang erhoehungPflegegeld erhoehungAnrechenbar : Nat) : Nat :=
  let rest := ausgleichNachErhoehung g anfang erhoehungPflegegeld erhoehungAnrechenbar
  match lesart with
  | .monatsbetrag => gebuehrend rest
  | .anfangsbetrag => if mindestbetrag ≤ anfang then rest else 0

/-- Was die Änderung der Sachlage nach dem bis 30. Juni 1993 geltenden Recht bewirkt hätte. -/
inductive Aenderung where
  /-- Keine Änderung, die nach altem Recht zu einer Minderung oder Entziehung geführt hätte. -/
  | keine
  /-- Minderung der bisherigen Leistung um diesen Betrag. -/
  | minderungUm (betrag : Nat)
  /-- Entziehung der bisherigen Leistung. -/
  | entziehung
  deriving DecidableEq, Repr

/-- **§ 44 Abs 3:** Tritt eine Änderung ein, die nach dem bis 30. Juni 1993 geltenden Recht die Minderung oder Entziehung der Leistung zur Folge hätte, an deren Stelle
der Ausgleich gewährt wird, ist der Ausgleich entsprechend zu mindern oder zu entziehen.
@key p44/abs3 -/
def ausgleichNachAenderung (a : Nat) : Aenderung → Nat
  | .keine => a
  | .minderungUm b => a - b
  | .entziehung => 0

/-! ## Abs 5 bis 8: Erhöhungen und Anpassung -/

/-- Der Faktor in Tausendsteln, mit dem der Ausgleich zum 1. Jänner des Jahres zu vervielfachen ist: 2005 plus 2 % (Abs 5), 2009 plus 4 % (Stufen 1 und 2), 5 % (Stufen 3 bis 5)
oder 6 % (Stufen 6 und 7) (Abs 6), 2016 plus 2 % (Abs 7), ab 2020 der Anpassungsfaktor nach § 108f ASVG (Abs 8, Faktoren des Moduls `AustrianLawLean.BPGG.Anpassung`).
`none`: für dieses Jahr ordnet § 44 keine Erhöhung an.
@key p44/abs5/satz1
@key p44/abs6/satz1
@key p44/abs6/z1
@key p44/abs6/z2
@key p44/abs6/z3
@key p44/abs7/satz1
@key p44/abs8/satz1 -/
def erhoehungsfaktor (jahr : Nat) (stufe : Stufe) : Option Nat :=
  if jahr = 2005 then some 1020
  else if jahr = 2009 then
    if stufe.nr = 1 || stufe.nr = 2 then some 1040
    else if 3 ≤ stufe.nr && stufe.nr ≤ 5 then some 1050
    else if stufe.nr = 6 || stufe.nr = 7 then some 1060
    else none
  else if jahr = 2016 then some 1020
  else if 2020 ≤ jahr then faktor jahr
  else none

/-- **§ 44 Abs 5 bis 8:** Der Ausgleich im Jahr `jahr`, ausgehend vom gerundeten Betrag des Vorjahres (Abs 5 Satz 2, Abs 6 Schlussteil, Abs 7 Satz 2, Abs 8 Satz 2),
vervielfacht und auf volle 10 Cent gerundet (§ 18 Abs 4). `none`: keine Erhöhung angeordnet.
@key p44/abs5/satz2
@key p44/abs6/s1
@key p44/abs7/satz2
@key p44/abs8/satz2 -/
def ausgleichFolgejahr (stufe : Stufe) (jahr vorjahr : Nat) : Option Nat :=
  (erhoehungsfaktor jahr stufe).map fun f => anpassen f vorjahr

/-- Fortschreibung über mehrere Jahre mit einem beliebigen Faktor je Jahr: der Betrag nach `n` Jahren ab dem Betrag `b0` des Jahres `jahr0`; `none`, wenn ein Faktor fehlt. -/
def fortschreibenMit (faktorVonJahr : Nat → Option Nat) (jahr0 b0 : Nat) : Nat → Option Nat
  | 0 => some b0
  | n + 1 => (fortschreibenMit faktorVonJahr jahr0 b0 n).bind fun b => (faktorVonJahr (jahr0 + n + 1)).map fun f => anpassen f b

/-- **§ 44 Abs 8:** Der Ausgleich nach `n` Jahren ab dem Betrag `b0` des Jahres `jahr0`, Jahr für Jahr vom gerundeten Vorjahresbetrag aus (Satz 2).
@key p44/abs8/satz1
@key p44/abs8/satz2 -/
def ausgleichNachJahren (stufe : Stufe) (jahr0 b0 n : Nat) : Option Nat :=
  fortschreibenMit (fun j => erhoehungsfaktor j stufe) jahr0 b0 n

/-- Anlass einer Neubemessung des Ausgleichs. -/
inductive Anlass where
  /-- Die Anrechnung der Erhöhung der Familienbeihilfe für erheblich behinderte Kinder entfällt auf Grund der Änderung des § 7 (1. Jänner 2023). -/
  | wegfallAnrechnungFamilienbeihilfe2023
  /-- Jeder andere Anlass. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 44 Abs 9:** Die Ausgleiche zu einem Pflegegeld, bei dem die Anrechnung der Erhöhung der Familienbeihilfe für erheblich behinderte Kinder auf Grund der Änderung des § 7
entfällt, sind aus diesem Grund mit Wirkung vom 1. Jänner 2023 von Amts wegen nicht neu zu bemessen. `some false`: von Amts wegen nicht neu zu bemessen; für andere Anlässe
sagt die Norm nichts (`none`).
@key p44/abs9 -/
def vonAmtsWegenNeuZuBemessen : Anlass → Option Bool
  | .wegfallAnrechnungFamilienbeihilfe2023 => some false
  | .sonstiger => none

/-! ## § 45: Datenübermittlung für die Anrechnung -/

/-- Stellen, die in § 45 vorkommen. -/
inductive Stelle where
  /-- Das Bundesamt für Soziales und Behindertenwesen. -/
  | bundesamtSoziales
  /-- Ein Amt der Landesregierung. -/
  | amtLandesregierung
  /-- Ein Entscheidungsträger nach diesem Bundesgesetz. -/
  | entscheidungstraeger
  /-- Jede andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 45 Satz 1:** Zum Zwecke der Anrechnung nach § 7 dürfen die personenbezogenen Daten von Anspruchsberechtigten nach den Versorgungsgesetzen vom Bundesamt für
Soziales und Behindertenwesen bzw. von den Ämtern der Landesregierungen an die Entscheidungsträger übermittelt werden. Andere Wege oder Zwecke regelt der Satz nicht.
@key p45/t1/satz1 -/
def uebermittlungErlaubt (von nach : Stelle) (zweckAnrechnung : Bool) : Anordnung :=
  if zweckAnrechnung = true && (von = .bundesamtSoziales || von = .amtLandesregierung) && nach = .entscheidungstraeger then .angeordnet
  else .nichtAngeordnet

/-- **§ 45 Satz 2:** Daten, die nicht zur Feststellung der Anrechnung nach § 7 benötigt werden, sind nach Durchführung des Abgleichs zu löschen. Vor dem Abgleich und für
benötigte Daten ordnet die Norm keine Löschung an (`nichtAngeordnet`).
@key p45/t1/satz2 -/
def loeschungNachAbgleich (abgleichDurchgefuehrt benoetigtZurAnrechnung : Bool) : Anordnung :=
  if abgleichDurchgefuehrt = true && benoetigtZurAnrechnung = false then .angeordnet else .nichtAngeordnet

/-! ## Sätze und Beispiele -/

/-- Ein Muster für die Beispiele: Bundesleistung, Ausgleich entsteht mit dem Inkrafttreten, bisherige Leistung 300 Euro, Pflegegeld 280 Euro nach § 38 oder § 40, keine Anrechnung. -/
def muster : Lage :=
  { grundlage := .normenDesParagraph3, entstandenMitInkrafttreten := true, bisherigeLeistung := 30000, pflegegeld := 28000,
    pflegegeldNachParagraph38Oder40 := true, angerechnet := 0, entfallenerBetrag := 12000 }

/-- Z 1: Pflegegeld nach § 38 oder § 40 unter der bisherigen Leistung: der Unterschiedsbetrag; gleich hoch: kein Ausgleich; nicht nach § 38 oder § 40: kein Ausgleich nach Z 1. -/
theorem z1_beispiele :
    grund muster = .z1 ∧ ausgleich muster = 2000 ∧
    grund { muster with pflegegeld := 30000 } = .keiner ∧ ausgleich { muster with pflegegeld := 30000 } = 0 ∧
    grund { muster with pflegegeld := 29999 } = .z1 ∧ ausgleich { muster with pflegegeld := 29999 } = 0 ∧
    grund { muster with pflegegeldNachParagraph38Oder40 := false } = .keiner := by decide

/-- Z 2: Nach der Anrechnung unter der bisherigen Leistung; gleich hoch: kein Ausgleich. -/
theorem z2_beispiele :
    grund { muster with pflegegeld := 40000, angerechnet := 15000 } = .z2 ∧ ausgleich { muster with pflegegeld := 40000, angerechnet := 15000 } = 5000 ∧
    grund { muster with pflegegeld := 40000, angerechnet := 10000 } = .keiner ∧
    grund { muster with pflegegeld := 40000, angerechnet := 10001 } = .z2 ∧ ausgleich { muster with pflegegeld := 40000, angerechnet := 10001 } = 0 ∧ ausgleichVorMindestbetrag { muster with pflegegeld := 40000, angerechnet := 10001 } = 1 := by decide

/-- Z 3: Wird nach der Anrechnung nichts ausgezahlt, gebührt die entfallene Leistung; auch bei einer Anrechnung über dem Pflegegeld. Eine Anrechnung von 1 Cent unter dem Pflegegeld
ist noch kein Z 3. -/
theorem z3_beispiele :
    grund { muster with pflegegeld := 40000, angerechnet := 40000 } = .z3 ∧ ausgleich { muster with pflegegeld := 40000, angerechnet := 40000 } = 12000 ∧
    grund { muster with pflegegeld := 40000, angerechnet := 45000 } = .z3 ∧
    grund { muster with pflegegeld := 40000, angerechnet := 39999 } = .z2 := by decide

/-- Nicht erfasst: ausschließlich Landesrecht (RS0106695) und spätere Anlassfälle (RS0106697) ergeben keinen Ausgleich nach § 44. -/
theorem nicht_erfasst :
    ausgleich { muster with grundlage := .ausschliesslichLandesrecht } = 0 ∧ grund { muster with grundlage := .ausschliesslichLandesrecht } = .keiner ∧
    ausgleich { muster with entstandenMitInkrafttreten := false } = 0 ∧ grund { muster with entstandenMitInkrafttreten := false } = .keiner := by decide

/-- Der Ausgleich nach Z 1 und Z 2 übersteigt die bisherige Leistung nie. -/
theorem ausgleich_hoechstens_bisherig (l : Lage) (h : grund l ≠ .z3) : ausgleich l ≤ l.bisherigeLeistung := by
  have h1 : ausgleichVorMindestbetrag l ≤ l.bisherigeLeistung := by
    unfold ausgleichVorMindestbetrag
    split <;> simp_all <;> omega
  unfold ausgleich gebuehrend
  split <;> omega

/-- Der Mindestbetrag kann den Ausgleich nur streichen, nie erhöhen. -/
theorem ausgleich_hoechstens_vor_mindestbetrag (l : Lage) : ausgleich l ≤ ausgleichVorMindestbetrag l := by
  unfold ausgleich gebuehrend
  split <;> omega

/-- Mindestbetrag beim Beginn des Ausgleichs: 1 Cent und 149 Cent gebühren nicht, 150 Cent gebühren; der Unterschiedsbetrag vor dem Mindestbetrag bleibt sichtbar. -/
theorem mindestbetrag_im_ausgleich :
    ausgleichVorMindestbetrag { muster with pflegegeld := 29999 } = 1 ∧ ausgleich { muster with pflegegeld := 29999 } = 0 ∧
    ausgleich { muster with pflegegeld := 29851 } = 0 ∧ ausgleich { muster with pflegegeld := 29850 } = 150 ∧ ausgleich { muster with pflegegeld := 29849 } = 151 ∧
    ausgleichAm ⟨1993, 7, 1⟩ { muster with pflegegeld := 29999 } = some 0 ∧ ausgleichAm ⟨1993, 7, 1⟩ { muster with pflegegeld := 29850 } = some 150 ∧
    ausgleichAm ⟨1993, 6, 30⟩ { muster with pflegegeld := 29850 } = none ∧
    ausgleich { muster with pflegegeld := 40000, angerechnet := 10001 } = 0 ∧ ausgleich { muster with pflegegeld := 40000, angerechnet := 10150 } = 150 := by decide

/-- Ab dem 1. Juli 1993: am 30. Juni 1993 sagt § 44 nichts, am 1. Juli 1993 ist der Ausgleich zu leisten. -/
theorem ausgleich_ab_inkrafttreten :
    ausgleichAm ⟨1993, 6, 30⟩ muster = none ∧ ausgleichAm ⟨1993, 7, 1⟩ muster = some 2000 ∧ ausgleichAm ⟨1993, 7, 2⟩ muster = some 2000 := by decide

/-- Der Mindestbetrag (Abs 2 Satz 3): 149 Cent gebühren nicht, 150 und 151 Cent gebühren. -/
theorem mindestbetrag_grenzen :
    gebuehrend 149 = 0 ∧ gebuehrend 150 = 150 ∧ gebuehrend 151 = 151 ∧ gebuehrend 0 = 0 := by decide

/-- Abs 2 Satz 1 und 2: Der Ausgleich sinkt um die Erhöhung, nie unter 0; bei Z 3 zählt die Erhöhung der anrechenbaren Leistung, bei Z 1 und 2 die des Pflegegeldes. -/
theorem erhoehung_anrechnen :
    ausgleichNachErhoehung .z1 5000 2000 9999 = 3000 ∧ ausgleichNachErhoehung .z2 5000 2000 9999 = 3000 ∧
    ausgleichNachErhoehung .z3 5000 9999 2000 = 3000 ∧ ausgleichNachErhoehung .z3 5000 2000 9999 = 0 ∧
    ausgleichNachErhoehung .z1 5000 6000 0 = 0 ∧ ausgleichNachErhoehung .keiner 5000 2000 2000 = 5000 := by decide

/-- Die beiden Lesarten des Mindestbetrags gehen auseinander: Sinkt der Ausgleich durch Erhöhungen von 200 auf 100 Cent, gebührt er nach der Monatsbetrag-Lesart nicht mehr, nach der
Anfangsbetrag-Lesart weiter. Ohne Erhöhung und bei Anfangsbetrag unter 150 stimmen sie überein. -/
theorem lesarten_mindestbetrag :
    ausgleichMonat .monatsbetrag .z1 200 100 0 = 0 ∧ ausgleichMonat .anfangsbetrag .z1 200 100 0 = 100 ∧
    ausgleichMonat .monatsbetrag .z1 200 0 0 = 200 ∧ ausgleichMonat .anfangsbetrag .z1 200 0 0 = 200 ∧
    ausgleichMonat .monatsbetrag .z1 149 0 0 = 0 ∧ ausgleichMonat .anfangsbetrag .z1 149 0 0 = 0 ∧
    ausgleichMonat .monatsbetrag .z1 150 0 0 = 150 ∧ ausgleichMonat .anfangsbetrag .z1 150 0 0 = 150 := by decide

/-- Abs 3: Minderung um einen Betrag, Entziehung, keine Änderung. -/
theorem aenderung_beispiele :
    ausgleichNachAenderung 5000 .keine = 5000 ∧ ausgleichNachAenderung 5000 (.minderungUm 1200) = 3800 ∧
    ausgleichNachAenderung 5000 (.minderungUm 6000) = 0 ∧ ausgleichNachAenderung 5000 .entziehung = 0 := by decide

/-- Die Faktoren der Jahre 2005, 2009 (je Stufe), 2016, 2020 und 2021; kein Faktor für 2004, 2006 bis 2008, 2010 bis 2015, 2017 bis 2019; für die Stufe ‚keine‘ 2009 auch keiner. -/
theorem faktoren :
    erhoehungsfaktor 2005 .s4 = some 1020 ∧
    erhoehungsfaktor 2009 .s1 = some 1040 ∧ erhoehungsfaktor 2009 .s2 = some 1040 ∧ erhoehungsfaktor 2009 .s3 = some 1050 ∧
    erhoehungsfaktor 2009 .s4 = some 1050 ∧ erhoehungsfaktor 2009 .s5 = some 1050 ∧ erhoehungsfaktor 2009 .s6 = some 1060 ∧
    erhoehungsfaktor 2009 .s7 = some 1060 ∧ erhoehungsfaktor 2009 .keine = none ∧
    erhoehungsfaktor 2016 .s2 = some 1020 ∧ erhoehungsfaktor 2020 .s2 = some 1018 ∧ erhoehungsfaktor 2021 .s2 = some 1015 ∧
    erhoehungsfaktor 2004 .s2 = none ∧ erhoehungsfaktor 2006 .s2 = none ∧ erhoehungsfaktor 2008 .s2 = none ∧
    erhoehungsfaktor 2010 .s2 = none ∧ erhoehungsfaktor 2015 .s2 = none ∧ erhoehungsfaktor 2017 .s2 = none ∧
    erhoehungsfaktor 2019 .s2 = none ∧ erhoehungsfaktor 2028 .s2 = none := by decide

/-- Abs 5 bis 8 mit Rundung: 2 % von 100,50 Euro sind 102,51 Euro, gerundet 102,50 Euro; 10 000 Cent mal 1,018 sind 10 180 Cent. -/
theorem folgejahr_beispiele :
    ausgleichFolgejahr .s1 2005 10050 = some 10250 ∧ ausgleichFolgejahr .s3 2009 10000 = some 10500 ∧
    ausgleichFolgejahr .s7 2009 10000 = some 10600 ∧ ausgleichFolgejahr .s2 2016 10000 = some 10200 ∧
    ausgleichFolgejahr .s3 2020 10000 = some 10180 ∧ ausgleichFolgejahr .s3 2010 10000 = none := by decide

/-- Abs 8 über mehrere Jahre, Jahr für Jahr vom gerundeten Vorjahresbetrag aus: 100 Euro im Jahr 2019 werden 101,80 Euro (2020) und 103,30 Euro (2021); 2028 fehlt der Faktor. -/
theorem nach_jahren_beispiele :
    ausgleichNachJahren .s3 2019 10000 0 = some 10000 ∧ ausgleichNachJahren .s3 2019 10000 1 = some 10180 ∧
    ausgleichNachJahren .s3 2019 10000 2 = some 10330 ∧ ausgleichNachJahren .s3 2019 10000 9 = none := by decide

/-- Abs 9: Nur der genannte Anlass ist ausdrücklich ausgeschlossen. -/
theorem abs9_beispiele :
    vonAmtsWegenNeuZuBemessen .wegfallAnrechnungFamilienbeihilfe2023 = some false ∧ vonAmtsWegenNeuZuBemessen .sonstiger = none := by decide

/-- § 45 Satz 1: nur Bundesamt oder Land an Entscheidungsträger zum Zweck der Anrechnung. -/
theorem uebermittlung_beispiele :
    uebermittlungErlaubt .bundesamtSoziales .entscheidungstraeger true = .angeordnet ∧
    uebermittlungErlaubt .amtLandesregierung .entscheidungstraeger true = .angeordnet ∧
    uebermittlungErlaubt .bundesamtSoziales .entscheidungstraeger false = .nichtAngeordnet ∧
    uebermittlungErlaubt .andere .entscheidungstraeger true = .nichtAngeordnet ∧
    uebermittlungErlaubt .bundesamtSoziales .andere true = .nichtAngeordnet := by decide

/-- § 45 Satz 2: Löschung nur nach dem Abgleich und nur für nicht benötigte Daten. -/
theorem loeschung_beispiele :
    loeschungNachAbgleich true false = .angeordnet ∧ loeschungNachAbgleich true true = .nichtAngeordnet ∧
    loeschungNachAbgleich false false = .nichtAngeordnet ∧ loeschungNachAbgleich false true = .nichtAngeordnet := by decide
 
/-- § 44 Abs 1: Die Grenzen der Gründe: Anrechnung von 1 Cent (Z 3 bei ausbezahltem Betrag 0, Z 2 bei geringerem Betrag), Anrechnung 0 führt nicht zu Z 2 oder Z 3. -/
theorem grund_grenzen :
    grund { muster with pflegegeld := 1, angerechnet := 1 } = .z3 ∧ grund { muster with pflegegeld := 0, angerechnet := 0 } = .z1 ∧
    grund { muster with pflegegeld := 30000, angerechnet := 1 } = .z2 ∧ grund { muster with pflegegeld := 30000, angerechnet := 0 } = .keiner := by decide

/-- Der Einzelschritt `ausgleichFolgejahr` ist die Fortschreibung um ein Jahr: ein Jahr nach `jahr0` mit dem Betrag `b0` ergibt dasselbe wie die Fortschreibung des Jahres `jahr0 + 1`. -/
theorem folgejahr_ist_ein_schritt (stufe : Stufe) (jahr0 b0 : Nat) : ausgleichNachJahren stufe jahr0 b0 1 = ausgleichFolgejahr stufe (jahr0 + 1) b0 := by
  simp [ausgleichNachJahren, fortschreibenMit, ausgleichFolgejahr]

/-- Beispiele: 2009 ein Schritt bei Stufe 3 (plus 5 %), zwei Schritte 2009 und 2010 (2010 ordnet keine Erhöhung an: `none`). -/
theorem folgejahr_schritte :
    ausgleichNachJahren .s3 2008 10000 1 = some 10500 ∧ ausgleichNachJahren .s3 2008 10000 2 = none ∧ ausgleichNachJahren .s3 2019 10000 1 = some 10180 := by decide

end AustrianLawLean.BPGG.AusgleichBPGG
