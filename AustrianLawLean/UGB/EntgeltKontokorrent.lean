import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Entgelt, Zinsen, Kontokorrent und Pfändung des Saldos (§§ 354 bis 357 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 354 (`NOR40069966`), § 355 (`NOR40069967`), § 356 (`NOR40069968`), § 357 (`NOR40069969`).

Viertes Buch, Erster Abschnitt „Allgemeine Vorschriften“. Modelliert sind die Entgeltvermutung (§ 354 Abs 1), die Zinsen für Darlehen, Vorschüsse, Auslagen und Verwendungen vom Tag der Leistung an (§ 354 Abs 2), das Kontokorrent mit Rechnungsperiode, Verrechnung, Feststellung, Überschuss, Zinsen und Kündigung (§ 355), das Schicksal von Sicherheiten (§ 356) und die Pfändung des Saldos (§ 357). Die Anwendung des Vierten Buchs auf unternehmensbezogene Geschäfte (§ 343) und die Gebräuche (§ 346, Rechtssatz RS0127772 zur Kreditzinsbasis) stehen in anderen Modulen (`UnternehmensbezogeneGeschaefte`), die Anrechnungsregeln der §§ 1415 und 1416 ABGB im ABGB; hier werden sie nur genannt. Beträge in Cent. Wo der Text „im Zweifel“ oder „soweit nicht ein anderes vereinbart ist“ sagt, ist das Ergebnis nur eine Auslegungsregel: Ist anderes vereinbart, sagt die Norm nichts mehr (`none` oder `offen`).

Zitate:
* **§ 354 UGB:**
  * § 354 Abs 1: „Ist in einem Geschäft kein Entgelt bestimmt und auch nicht Unentgeltlichkeit vereinbart, so gilt ein angemessenes Entgelt als bedungen.“
  * § 354 Abs 2: „Für Darlehen, Vorschüsse, Auslagen und andere Verwendungen können vom Tag der Leistung an Zinsen berechnet werden.“
* **§ 355 UGB:**
  * § 355 Abs 1: „Vereinbart jemand mit einem Unternehmer, mit dem er in Geschäftsverbindung steht, dass die aus der Verbindung entspringenden beiderseitigen Ansprüche und Leistungen nebst Zinsen in Rechnung gestellt und in regelmäßigen Zeitabschnitten durch Verrechnung und Feststellung des für den einen oder anderen Teil sich ergebenden Überschusses ausgeglichen werden (laufende Rechnung, Kontokorrent), so treten, soweit nicht ein anderes vereinbart ist, die in den folgenden Bestimmungen geregelten Rechtswirkungen ein.“
  * § 355 Abs 2: „Die Rechnungsperiode beträgt ein Jahr.“
  * § 355 Abs 3 Satz 1: „Zum Ende der Rechnungsperiode kommt es zur Verrechnung der beiderseitigen Ansprüche und Leistungen nebst Zinsen.“
  * § 355 Abs 3 Satz 2: „Die §§ 1415 und 1416 ABGB sind anzuwenden.“
  * § 355 Abs 4 Satz 1: „Jeder Teil hat gegen den anderen einen Anspruch auf Feststellung des Rechnungsabschlusses.“
  * § 355 Abs 4 Satz 2: „Liegt ein festgestellter Rechnungsabschluss vor, so kann derjenige, dem daraus ein Überschuss zusteht, sich zur Begründung seines Anspruchs auch auf diesen berufen.“
  * § 355 Abs 4 Satz 3: „Die Einwendung des anderen Teils, der Gläubiger werde dadurch ungerechtfertigt bereichert, bleibt unberührt.“
  * § 355 Abs 4 Satz 4: „Derjenige, dem beim Rechnungsabschluss ein Überschuss gebührt, kann vom Tag des Abschlusses an Zinsen vom Überschuss verlangen, auch soweit in der Rechnung Zinsen enthalten sind.“
  * § 355 Abs 5: „Die laufende Rechnung kann im Zweifel auch während der Dauer einer Rechnungsperiode jederzeit mit der Wirkung gekündigt werden, dass derjenige, dem nach der Rechnung ein Überschuss gebührt, dessen Zahlung beanspruchen kann.“
  * § 355 Abs 6: „Das Sich-Berufen auf einen Rechnungsabschluss, der unter Verwendung einer gegen ein gesetzliches Verbot oder gegen die guten Sitten verstoßenden Bedingung in Allgemeinen Geschäftsbedingungen oder Formblättern für Verträge aufgestellt wurde, steht einem Sich-Berufen auf eine solche Bedingung im Sinn des § 28 Abs. 1 letzter Satz KSchG gleich.“
* **§ 356 UGB:**
  * § 356 Abs 1: „Wird eine Forderung, die durch Pfand, Bürgschaft oder in anderer Weise gesichert ist, in die laufende Rechnung aufgenommen, so wird der Gläubiger durch die Anerkennung des Rechnungsabschlusses nicht gehindert, aus der Sicherheit insoweit Befriedigung zu suchen, soweit die gesicherte Forderung nach § 355 Abs. 3 fortbesteht.“
  * § 356 Abs 2: „Haftet ein Dritter für eine in die laufende Rechnung aufgenommene Forderung als Gesamtschuldner, so findet auf die Geltendmachung der Forderung gegen ihn die Vorschrift des Abs. 1 entsprechende Anwendung.“

* **§ 357 UGB:**
  * § 357 Satz 1: „Hat der Gläubiger eines Beteiligten die Pfändung und Überweisung des Anspruchs auf dasjenige erwirkt, was seinem Schuldner als Überschuß aus der laufenden Rechnung zukommt, so können dem Gläubiger gegenüber Schuldposten, die nach der Pfändung durch neue Geschäfte entstehen, nicht in Rechnung gestellt werden.“
  * § 357 Satz 2: „Geschäfte, die auf Grund eines schon vor der Pfändung bestehenden Rechtes oder einer schon vor diesem Zeitpunkte bestehenden Verpflichtung des Drittschuldners vorgenommen werden, gelten nicht als neue Geschäfte im Sinne dieser Vorschrift.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 354 (3 Treffer, alle gelesen), § 355 (0), § 356 (0), § 357 (0). Nicht abgefragt: VwGH und VfGH. Keine Rechtssätze gefunden zu §§ 355, 356, 357 (0 Treffer heißt nur: unter „UGB §355“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).
* § 354, OGH **RS0062354** (`ECLI:AT:OGH0002:1985:RS0062354`, 4Ob504/85; 4Ob610/88; 6Ob562/92; 4Ob2322/96s; 8Ob37/20d; 2020-08-25), zu § 354 Abs 1 HGB: »Die Entgeltvermutung des § 354 Abs 1 HGB erstreckt sich auf jeden Kaufmann, der in Ausübung seines Handelsgewerbes für einen anderen Geschäfte besorgt oder Dienste leistet. Dieser Bestimmung liegt der der Verkehrssitte zu entnehmende Gedanke zugrunde, daß ein Kaufmann einem anderen nicht umsonst Dienste leistet.« Im Modell setzt `entgeltNach354` ein unternehmensbezogenes Geschäft voraus; den Satz überträgt es nicht über das UGB hinaus.
* § 354, OGH **RS0127772** (`ECLI:AT:OGH0002:2012:RS0127772`, 8Ob31/12k; 2012-03-28): Der Rechtssatz zur Kreditzinsbasis (360 Tage, Vertragslücke, Unternehmensbrauch) steht auch unter § 346 und ist im Modul `UnternehmensbezogeneGeschaefte` modelliert (`kreditzinsBasis`); hier nicht noch einmal.
* § 354, OGH **RS0127773** (`ECLI:AT:OGH0002:2012:RS0127773`, 8Ob31/12k; 2012-03-28): »Die Bestimmung des § 354 Abs 2 UGB, wonach für Darlehen (bzw Kredite) lediglich die Zinsen verlangt werden dürfen, bezieht sich nur auf die Gegenleistung (das Entgelt) für die Hauptleistung, die in der Kapitalüberlassung besteht. Jedenfalls beim Unternehmergeschäft ist die Vereinbarung eines gesonderten Entgelts für Nebenleistungen für die Kreditgewährung grundsätzlich - bis zur Grenze der Sittenwidrigkeit - zulässig. Für Sonderleistungen, die über das übliche Ausmaß des mit der ordnungsgemäßen Geschäftsabwicklung verbundenen Dienste und Geschäftsbesorgungen hinausgehen, besteht nach § 354 Abs 1 UGB ein gesetzlicher Vergütungsanspruch auf das angemessene Entgelt.« Im Modell `nebenentgeltZulaessig` und `sonderleistungVerguetung`.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt. Zu § 354 Abs 2 sagt RS0127773, die Bestimmung beziehe sich nur auf das Entgelt für die Hauptleistung; der Wortlaut „Zinsen berechnet werden“ allein schließt ein gesondertes Entgelt für Nebenleistungen nicht ausdrücklich aus oder zu, der Rechtssatz zieht die Grenze (Sittenwidrigkeit). Das Modell folgt dem Rechtssatz.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 354 Abs 1 sagt „ein angemessenes Entgelt“; die Höhe ist keine Rechenregel und steht nicht im Text (Eingabe). § 354 Abs 2 nennt keinen Zinssatz („können … Zinsen berechnet werden“); die Höhe der Zinsen (ABGB) ist nicht modelliert.
* § 355 Abs 2 sagt „Die Rechnungsperiode beträgt ein Jahr“, nicht, wann sie beginnt (Kalenderjahr oder Jahr ab Vereinbarung) und wie das Ende berechnet wird; das Modell rechnet vom Beginn ein Jahr und nennt als letzten Tag den Vortag (`periodenende`). Abs 1 stellt die Regeln unter den Vorbehalt „soweit nicht ein anderes vereinbart ist“; das Modell lässt eine abweichende Länge zu (`periodenMonate`).
* § 355 Abs 4 Satz 4 spricht von Zinsen vom Überschuss „vom Tag des Abschlusses an“, „auch soweit in der Rechnung Zinsen enthalten sind“; das Modell verzinst den ganzen Überschuss einschließlich der darin enthaltenen Zinsen (`zinsenAufUeberschuss`). Den Zinssatz nennt der Text nicht.
* § 355 Abs 5 sagt „im Zweifel“ auch während der Rechnungsperiode jederzeit kündbar; ob die Zweifelsregel auch bei einer vereinbarten längeren Periode gilt, steht nicht im Text (das Modell: `none`, wenn anderes vereinbart ist).
* § 355 Abs 3 Satz 2 verweist auf §§ 1415, 1416 ABGB; deren Inhalt ist nicht Teil dieses Moduls.
* § 357 Satz 1 sagt „nach der Pfändung“; für einen Posten am Tag der Pfändung selbst sagt der Text nichts (das Modell: `offen`).

## Befunde

* **Entgelt (`entgelt_beispiele`):** Ist in einem unternehmensbezogenen Geschäft kein Entgelt bestimmt und Unentgeltlichkeit nicht vereinbart, gilt ein angemessenes Entgelt als bedungen; ein bestimmtes oder ein ausdrücklich unentgeltliches Geschäft bleibt davon unberührt (RS0062354 zum HGB).
* **Zinsen und Nebenleistungen (`zinsen_beispiele`, `nebenentgelt_beispiele`):** Zinsen laufen von dem Tag der Leistung an; ein gesondertes Entgelt für Nebenleistungen ist beim Unternehmergeschäft bis zur Sittenwidrigkeit zulässig, Sonderleistungen über das übliche Ausmaß hinaus begründen den Anspruch auf angemessenes Entgelt (RS0127773).
* **Kontokorrent (`kontokorrent_beispiele`, `periode_beispiele`, `saldo_beispiele`):** Die Rechtswirkungen treten nur bei laufender Rechnung mit einem Unternehmer in Geschäftsverbindung ein und nur, soweit nichts anderes vereinbart ist; Periode ein Jahr; die Verrechnung ergibt den Überschuss für die eine oder die andere Seite oder Ausgleich.
* **Feststellung, Zinsen, Kündigung (`feststellung_beispiele`, `zinsen_ueberschuss_beispiele`, `kuendigung_beispiele`):** Jeder Teil kann die Feststellung verlangen; auf den festgestellten Abschluss kann sich der Berechtigte berufen, der Bereicherungseinwand bleibt; der Überschuss wird vom Tag des Abschlusses an verzinst, einschließlich der in der Rechnung enthaltenen Zinsen (`zinsen_ueberschuss_ohne_zinsenanteil`); im Zweifel ist jederzeit kündbar, und der Überschussberechtigte kann Zahlung verlangen.
* **AGB (`agb_beispiele`):** Das Berufen auf einen Rechnungsabschluss, der unter einer gesetz- oder sittenwidrigen Bedingung aufgestellt wurde, steht dem Berufen auf diese Bedingung gleich (§ 28 Abs 1 letzter Satz KSchG).
* **Sicherheiten (`sicherheit_beispiele`, `sicherheit_anerkennung_egal`):** Die Anerkennung des Rechnungsabschlusses hindert die Befriedigung aus der Sicherheit nicht, soweit die Forderung fortbesteht; ein Gesamtschuldner steht gleich (`sicherheit_dritter_wie_sicherheit`).
* **Pfändung des Saldos (`pfaendung_beispiele`, `pfaendung_grenzen`):** Nach der Pfändung durch neue Geschäfte entstandene Schuldposten sind dem Pfandgläubiger gegenüber nicht in Rechnung zu stellen, wohl aber solche aus schon bestehenden Rechten oder Pflichten.

**Annahmen:**
* Der Unternehmensbezug des Geschäfts (§ 343) ist eine Tatsache, die der Aufrufer feststellt; der Beginn der Rechnungsperiode ist ein Datum aus dem Vertrag.
* Das Modell rechnet Beträge in ganzen Cent; Zinssätze, Rundung und die Anrechnungsregeln der §§ 1415, 1416 ABGB sind nicht modelliert.
* Die Sittenwidrigkeit (RS0127773) und die Rechtswidrigkeit der Bedingung (Abs 6) sind Wertungen (Eingaben) ohne Voreinstellung.

## Nicht modelliert

* @nicht-modelliert p355/abs3/satz2: Verweis auf §§ 1415 und 1416 ABGB (Anrechnung), die nicht gelesen sind; der Satz enthält keine eigene Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 354 bis 357 UGB, OGH RS0062354, RS0127773 (angemessenes Entgelt, Zinsen ab Leistung, Kontokorrent mit Jahresperiode, Saldo, Feststellung, Kündigung, Sicherheiten, Pfändung des Saldos) | `entgelt_beispiele`, `nebenentgelt_beispiele`, `periode_beispiele`, `saldo_beispiele`, `kuendigung_beispiele`, `sicherheit_beispiele`, `pfaendung_grenzen`

namespace AustrianLawLean.UGB.EntgeltKontokorrent

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Der Ausgang der Entgeltregel (§ 354 Abs 1). -/
inductive EntgeltAusgang where
  /-- Das Geschäft ist nicht unternehmensbezogen oder die Eingaben widersprechen sich: § 354 sagt nichts. -/
  | nichtGeregelt
  /-- Ein Entgelt ist bestimmt; die Vermutung greift nicht. -/
  | bestimmt
  /-- Unentgeltlichkeit ist vereinbart; die Vermutung greift nicht. -/
  | unentgeltlich
  /-- Ein angemessenes Entgelt gilt als bedungen. -/
  | angemessenGilt
  deriving DecidableEq, Repr

/-- § 354 Abs 1: Ist in einem Geschäft kein Entgelt bestimmt und auch nicht Unentgeltlichkeit vereinbart, so gilt ein angemessenes Entgelt als bedungen.
    Das Modell setzt ein unternehmensbezogenes Geschäft voraus (Anwendungsbereich des Vierten Buchs); bestimmen die Parteien sowohl ein Entgelt als auch Unentgeltlichkeit, widersprechen sich die Eingaben (`nichtGeregelt`).
    @key 10001702/p354/abs1 -/
def entgeltNach354 (unternehmensbezogen entgeltBestimmt unentgeltlichVereinbart : Bool) : EntgeltAusgang :=
  if !unternehmensbezogen then .nichtGeregelt
  else if entgeltBestimmt && unentgeltlichVereinbart then .nichtGeregelt
  else if entgeltBestimmt then .bestimmt
  else if unentgeltlichVereinbart then .unentgeltlich
  else .angemessenGilt

theorem entgelt_beispiele :
    entgeltNach354 true false false = .angemessenGilt ∧ entgeltNach354 true true false = .bestimmt ∧ entgeltNach354 true false true = .unentgeltlich ∧
    entgeltNach354 true true true = .nichtGeregelt ∧ entgeltNach354 false false false = .nichtGeregelt ∧ entgeltNach354 false true false = .nichtGeregelt := by decide

/-- Der Grund einer Leistung, für die nach § 354 Abs 2 Zinsen berechnet werden können. -/
inductive Zinsgrund where
  | darlehen
  | vorschuss
  | auslagen
  | andereVerwendung
  /-- eine andere Leistung (Kaufpreis, Werklohn): § 354 Abs 2 nennt sie nicht. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 354 Abs 2: Für Darlehen, Vorschüsse, Auslagen und andere Verwendungen können vom Tag der Leistung an Zinsen berechnet werden. Der Zinsbeginn ist der Tag der Leistung (nicht der Folgetag);
    für andere Leistungen sagt der Absatz nichts (`none`). Der Zinssatz steht nicht im Text.
    @key 10001702/p354/abs2 -/
def zinsbeginn354 (grund : Zinsgrund) (tagDerLeistung : Datum) : Option Datum :=
  match grund with
  | .sonstige => none
  | _ => some tagDerLeistung

theorem zinsen_beispiele :
    zinsbeginn354 .darlehen ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ ∧ zinsbeginn354 .vorschuss ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ ∧ zinsbeginn354 .auslagen ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ ∧
    zinsbeginn354 .andereVerwendung ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ ∧ zinsbeginn354 .sonstige ⟨2027, 3, 1⟩ = none ∧
    zinsbeginn354 .darlehen ⟨2027, 3, 1⟩ ≠ some ⟨2027, 3, 2⟩ := by decide

/-- RS0127773: Ein gesondertes Entgelt für Nebenleistungen der Kreditgewährung ist jedenfalls beim Unternehmergeschäft grundsätzlich bis zur Grenze der Sittenwidrigkeit zulässig (`nicht sittenwidrig`);
    für andere Geschäfte sagt der Rechtssatz nichts (`offen`).
    @key 10001702/p354/abs2 -/
def nebenentgeltZulaessig (unternehmergeschaeft : Bool) (sittenwidrig : Wertung) : Wertung :=
  if unternehmergeschaeft then Wertung.nicht sittenwidrig else .offen

/-- RS0127773: Für Sonderleistungen, die über das übliche Ausmaß der ordnungsgemäßen Geschäftsabwicklung hinausgehen, besteht nach § 354 Abs 1 ein gesetzlicher Vergütungsanspruch auf das angemessene Entgelt.
    @key 10001702/p354/abs1 -/
def sonderleistungVerguetung (unternehmensbezogen : Bool) (ueberUeblichesAusmass : Wertung) : Wertung :=
  if unternehmensbezogen then ueberUeblichesAusmass else .offen

theorem nebenentgelt_beispiele :
    nebenentgeltZulaessig true .nein = .ja ∧ nebenentgeltZulaessig true .ja = .nein ∧ nebenentgeltZulaessig true .offen = .offen ∧ nebenentgeltZulaessig false .nein = .offen ∧
    sonderleistungVerguetung true .ja = .ja ∧ sonderleistungVerguetung true .nein = .nein ∧ sonderleistungVerguetung true .offen = .offen ∧ sonderleistungVerguetung false .ja = .offen := by decide

/-- § 355 Abs 1: Haben jemand und ein Unternehmer, mit dem er in Geschäftsverbindung steht, vereinbart, dass die aus der Verbindung entspringenden beiderseitigen Ansprüche und Leistungen nebst Zinsen in Rechnung gestellt
    und in regelmäßigen Zeitabschnitten durch Verrechnung und Feststellung des Überschusses ausgeglichen werden (laufende Rechnung, Kontokorrent), treten die Rechtswirkungen der folgenden Bestimmungen ein, soweit nicht ein anderes vereinbart ist.
    Fehlen die Voraussetzungen, sagt § 355 nichts (`none`); ist anderes vereinbart, bleibt es für diese Wirkung offen.
    @key 10001702/p355/abs1 -/
def kontokorrentWirkungen (verrechnungVereinbart geschaeftsverbindung mitUnternehmer : Bool) (anderesVereinbart : Wertung) : Option Wertung :=
  if verrechnungVereinbart && geschaeftsverbindung && mitUnternehmer then some (Wertung.nicht anderesVereinbart) else none

theorem kontokorrent_beispiele :
    kontokorrentWirkungen true true true .nein = some .ja ∧ kontokorrentWirkungen true true true .ja = some .nein ∧ kontokorrentWirkungen true true true .offen = some .offen ∧
    kontokorrentWirkungen false true true .nein = none ∧ kontokorrentWirkungen true false true .nein = none ∧ kontokorrentWirkungen true true false .nein = none := by decide

/-- § 355 Abs 2: Die Rechnungsperiode beträgt ein Jahr (zwölf Monate), soweit nicht ein anderes vereinbart ist (Abs 1).
    @key 10001702/p355/abs2 -/
def periodenMonate (vereinbarteMonate : Option Nat) : Nat := vereinbarteMonate.getD 12

/-- Der letzte Tag einer Rechnungsperiode: der Tag vor dem gleichen Tag nach den Monaten der Periode (Klemmregel bei Monatsenden). -/
def periodenende (beginn : Datum) (monate : Nat) : Datum := (beginn.plusMonate monate).vortag

theorem periode_beispiele :
    periodenMonate none = 12 ∧ periodenMonate (some 6) = 6 ∧ periodenende ⟨2027, 1, 1⟩ 12 = ⟨2027, 12, 31⟩ ∧ periodenende ⟨2027, 3, 1⟩ 12 = ⟨2028, 2, 29⟩ ∧
    periodenende ⟨2027, 7, 15⟩ 12 = ⟨2028, 7, 14⟩ ∧ periodenende ⟨2027, 1, 1⟩ 6 = ⟨2027, 6, 30⟩ := by decide +kernel

/-- Der Überschuss einer Verrechnung (§ 355 Abs 3 Satz 1): für einen Teil oder ausgeglichen. -/
inductive Saldo where
  | ueberschussFuerA (cent : Nat)
  | ueberschussFuerB (cent : Nat)
  | ausgeglichen
  deriving DecidableEq, Repr

/-- § 355 Abs 3 Satz 1: Zum Ende der Rechnungsperiode kommt es zur Verrechnung der beiderseitigen Ansprüche und Leistungen nebst Zinsen (Beträge in Cent): Überschuss für den Teil mit dem größeren Betrag.
    @key 10001702/p355/abs3/satz1 -/
def verrechnen (ansprueche_A ansprueche_B : Nat) : Saldo :=
  if ansprueche_B < ansprueche_A then .ueberschussFuerA (ansprueche_A - ansprueche_B)
  else if ansprueche_A < ansprueche_B then .ueberschussFuerB (ansprueche_B - ansprueche_A)
  else .ausgeglichen

theorem saldo_beispiele :
    verrechnen 10000 4000 = .ueberschussFuerA 6000 ∧ verrechnen 4000 10000 = .ueberschussFuerB 6000 ∧ verrechnen 5000 5000 = .ausgeglichen ∧
    verrechnen 5001 5000 = .ueberschussFuerA 1 ∧ verrechnen 5000 5001 = .ueberschussFuerB 1 ∧ verrechnen 0 0 = .ausgeglichen := by decide

/-- Eine Seite des Kontokorrents. -/
inductive Teil where
  | a
  | b
  deriving DecidableEq, Repr

/-- § 355 Abs 4 Satz 1: Jeder Teil hat gegen den anderen einen Anspruch auf Feststellung des Rechnungsabschlusses (beide Seiten gleich); ohne Kontokorrent sagt der Satz nichts (`none`).
    @key 10001702/p355/abs4/satz1 -/
def feststellungsanspruch (kontokorrentBesteht : Bool) (_t : Teil) : Option Bool :=
  if kontokorrentBesteht then some true else none

theorem feststellung_beispiele :
    feststellungsanspruch true .a = some true ∧ feststellungsanspruch true .b = some true ∧ feststellungsanspruch false .a = none := by decide

/-- Die Wirkung eines festgestellten Rechnungsabschlusses (§ 355 Abs 4 Satz 2 und 3). -/
structure Berufung where
  /-- Der Überschussberechtigte kann sich zur Begründung seines Anspruchs auf den Abschluss berufen. -/
  moeglich : Bool
  /-- Die Einwendung der ungerechtfertigten Bereicherung bleibt unberührt. -/
  bereicherungseinwandBleibt : Bool
  deriving DecidableEq, Repr

/-- § 355 Abs 4 Satz 2 und 3: Liegt ein festgestellter Rechnungsabschluss vor, kann sich derjenige, dem daraus ein Überschuss zusteht, zur Begründung seines Anspruchs auch auf diesen berufen; die Einwendung des anderen Teils,
    der Gläubiger werde dadurch ungerechtfertigt bereichert, bleibt unberührt. Ohne festgestellten Abschluss oder ohne Überschuss sagt der Satz nichts (`none`).
    @key 10001702/p355/abs4/satz2, 10001702/p355/abs4/satz3 -/
def berufungAufAbschluss (festgestellt hatUeberschuss : Bool) : Option Berufung :=
  if festgestellt && hatUeberschuss then some { moeglich := true, bereicherungseinwandBleibt := true } else none

theorem berufung_beispiele :
    berufungAufAbschluss true true = some { moeglich := true, bereicherungseinwandBleibt := true } ∧ berufungAufAbschluss false true = none ∧
    berufungAufAbschluss true false = none ∧ berufungAufAbschluss false false = none := by decide

/-- § 355 Abs 4 Satz 4: Wem beim Rechnungsabschluss ein Überschuss gebührt, kann vom Tag des Abschlusses an Zinsen vom Überschuss verlangen, auch soweit in der Rechnung Zinsen enthalten sind:
    Zinsbeginn ist der Tag des Abschlusses, Zinsbasis der ganze Überschuss (Cent). Der in der Rechnung enthaltene Zinsanteil ändert die Basis nicht (`zinsen_ueberschuss_ohne_zinsenanteil`).
    Ohne festgestellten Abschluss oder ohne Überschuss (0 Cent) sagt der Satz nichts (`none`).
    @key 10001702/p355/abs4/satz4 -/
def zinsenAufUeberschuss (festgestellt : Bool) (abschlusstag : Datum) (ueberschussCent : Nat) (_darinEnthalteneZinsenCent : Nat) : Option (Datum × Nat) :=
  if festgestellt && 0 < ueberschussCent then some (abschlusstag, ueberschussCent) else none

theorem zinsen_ueberschuss_ohne_zinsenanteil (f : Bool) (d : Datum) (u z z' : Nat) : zinsenAufUeberschuss f d u z = zinsenAufUeberschuss f d u z' := rfl

theorem zinsen_ueberschuss_beispiele :
    zinsenAufUeberschuss true ⟨2027, 12, 31⟩ 6000 500 = some (⟨2027, 12, 31⟩, 6000) ∧ (zinsenAufUeberschuss true ⟨2027, 12, 31⟩ 6000 0).map (·.2) = some 6000 ∧
    (zinsenAufUeberschuss true ⟨2027, 12, 31⟩ 6000 0).map (·.1) ≠ some ⟨2028, 1, 1⟩ ∧
    zinsenAufUeberschuss false ⟨2027, 12, 31⟩ 6000 0 = none ∧ zinsenAufUeberschuss true ⟨2027, 12, 31⟩ 0 0 = none ∧
    zinsenAufUeberschuss true ⟨2027, 12, 31⟩ 1 0 = some (⟨2027, 12, 31⟩, 1) := by decide

/-- § 355 Abs 5: Die laufende Rechnung kann im Zweifel auch während der Dauer einer Rechnungsperiode jederzeit gekündigt werden. Ist anderes vereinbart, sagt die Zweifelsregel nichts mehr (`none` für diesen Fall: offen).
    @key 10001702/p355/abs5 -/
def jederzeitKuendbar (kontokorrentBesteht : Bool) (anderesVereinbart : Wertung) : Option Wertung :=
  if kontokorrentBesteht then some (Wertung.nicht anderesVereinbart) else none

/-- § 355 Abs 5: Mit der Kündigung kann derjenige, dem nach der Rechnung ein Überschuss gebührt, dessen Zahlung beanspruchen: der Betrag des Überschusses für ihn, für den anderen Teil nichts (0).
    @key 10001702/p355/abs5 -/
def zahlungsanspruchNachKuendigung (s : Saldo) : Teil → Nat
  | .a => match s with | .ueberschussFuerA c => c | _ => 0
  | .b => match s with | .ueberschussFuerB c => c | _ => 0

theorem kuendigung_beispiele :
    jederzeitKuendbar true .nein = some .ja ∧ jederzeitKuendbar true .ja = some .nein ∧ jederzeitKuendbar true .offen = some .offen ∧ jederzeitKuendbar false .nein = none ∧
    zahlungsanspruchNachKuendigung (.ueberschussFuerA 6000) .a = 6000 ∧ zahlungsanspruchNachKuendigung (.ueberschussFuerA 6000) .b = 0 ∧
    zahlungsanspruchNachKuendigung (.ueberschussFuerB 700) .b = 700 ∧ zahlungsanspruchNachKuendigung (.ueberschussFuerB 700) .a = 0 ∧
    zahlungsanspruchNachKuendigung .ausgeglichen .a = 0 := by decide

/-- § 355 Abs 6: Das Sich-Berufen auf einen Rechnungsabschluss, der unter Verwendung einer gegen ein gesetzliches Verbot oder gegen die guten Sitten verstoßenden Bedingung in Allgemeinen Geschäftsbedingungen oder Formblättern
    für Verträge aufgestellt wurde, steht einem Sich-Berufen auf eine solche Bedingung im Sinn des § 28 Abs 1 letzter Satz KSchG gleich: Es gilt als Sich-Berufen auf die Bedingung, wenn man sich auf den Abschluss beruft und die Bedingung
    gesetz- oder sittenwidrig ist (Wertung).
    @key 10001702/p355/abs6 -/
def gleichSichBerufenAufBedingung (beruftSichAufAbschluss : Bool) (bedingungVerboten : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool beruftSichAufAbschluss) bedingungVerboten

theorem agb_beispiele :
    gleichSichBerufenAufBedingung true .ja = .ja ∧ gleichSichBerufenAufBedingung true .nein = .nein ∧ gleichSichBerufenAufBedingung true .offen = .offen ∧
    gleichSichBerufenAufBedingung false .ja = .nein := by decide

/-- § 356 Abs 1 und 2: Wird eine Forderung, die durch Pfand, Bürgschaft oder in anderer Weise gesichert ist, in die laufende Rechnung aufgenommen, hindert die Anerkennung des Rechnungsabschlusses den Gläubiger nicht, aus der Sicherheit
    insoweit Befriedigung zu suchen, soweit die gesicherte Forderung nach § 355 Abs 3 fortbesteht (Betrag in Cent); gleiches gilt gegen einen Dritten, der als Gesamtschuldner haftet. Die Anerkennung ändert den Betrag nicht
    (`sicherheit_anerkennung_egal`). Ist die Forderung nicht gesichert oder nicht in die laufende Rechnung aufgenommen, sagt die Bestimmung nichts (`none`).
    @key 10001702/p356/abs1, 10001702/p356/abs2 -/
def befriedigungAusSicherheit (gesichertUndInRechnungAufgenommen : Bool) (fortbestehendeForderungCent : Nat) (_abschlussAnerkannt : Bool) (_gegenGesamtschuldner : Bool) : Option Nat :=
  if gesichertUndInRechnungAufgenommen then some fortbestehendeForderungCent else none

theorem sicherheit_beispiele :
    befriedigungAusSicherheit true 8000 true false = some 8000 ∧ befriedigungAusSicherheit true 0 true false = some 0 ∧ befriedigungAusSicherheit true 8000 false true = some 8000 ∧
    befriedigungAusSicherheit true 1 true true = some 1 ∧ befriedigungAusSicherheit false 8000 true false = none := by decide

theorem sicherheit_anerkennung_egal (s : Bool) (f : Nat) (g : Bool) : befriedigungAusSicherheit s f true g = befriedigungAusSicherheit s f false g := rfl

theorem sicherheit_dritter_wie_sicherheit (s : Bool) (f : Nat) (a : Bool) : befriedigungAusSicherheit s f a true = befriedigungAusSicherheit s f a false := rfl

/-- Ob ein Posten nach dem Tag der Pfändung entstanden ist: `ja` am Tag danach oder später, `nein` davor, am Tag der Pfändung selbst `offen` (der Text sagt „nach der Pfändung“). -/
def entstandenNachPfaendung (pfaendung entstanden : Datum) : Wertung :=
  if Datum.lt pfaendung entstanden then .ja else if Datum.lt entstanden pfaendung then .nein else .offen

/-- § 357: Hat der Gläubiger eines Beteiligten die Pfändung und Überweisung des Anspruchs auf den Überschuss aus der laufenden Rechnung erwirkt, können ihm gegenüber Schuldposten, die nach der Pfändung durch neue Geschäfte
    entstehen, nicht in Rechnung gestellt werden (Satz 1); Geschäfte auf Grund eines schon vor der Pfändung bestehenden Rechts oder einer schon vor diesem Zeitpunkt bestehenden Verpflichtung des Drittschuldners gelten
    nicht als neue Geschäfte (Satz 2). Das Ergebnis `ja` heißt: Der Posten kann dem Pfandgläubiger gegenüber nicht in Rechnung gestellt werden; `nein`: § 357 schließt ihn nicht aus (andere Regeln unberührt).
    @key 10001702/p357/t1/satz1, 10001702/p357/t1/satz2 -/
def ausschlussGegenPfandglaeubiger (pfaendungUndUeberweisung : Bool) (pfaendung entstanden : Datum) (aufAltemRechtOderAlterPflicht : Bool) : Wertung :=
  if !pfaendungUndUeberweisung || aufAltemRechtOderAlterPflicht then .nein else entstandenNachPfaendung pfaendung entstanden

theorem pfaendung_beispiele :
    ausschlussGegenPfandglaeubiger true ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ false = .ja ∧ ausschlussGegenPfandglaeubiger true ⟨2027, 5, 1⟩ ⟨2027, 4, 1⟩ false = .nein ∧
    ausschlussGegenPfandglaeubiger true ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ true = .nein ∧ ausschlussGegenPfandglaeubiger false ⟨2027, 5, 1⟩ ⟨2027, 6, 1⟩ false = .nein := by decide

theorem pfaendung_grenzen :
    ausschlussGegenPfandglaeubiger true ⟨2027, 5, 1⟩ ⟨2027, 5, 2⟩ false = .ja ∧ ausschlussGegenPfandglaeubiger true ⟨2027, 5, 1⟩ ⟨2027, 5, 1⟩ false = .offen ∧
    ausschlussGegenPfandglaeubiger true ⟨2027, 5, 1⟩ ⟨2027, 4, 30⟩ false = .nein ∧ ausschlussGegenPfandglaeubiger true ⟨2027, 5, 1⟩ ⟨2027, 5, 1⟩ true = .nein := by decide

end AustrianLawLean.UGB.EntgeltKontokorrent
