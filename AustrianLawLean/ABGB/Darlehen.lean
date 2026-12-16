import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Darlehensvertrag: Rückgabe, Entgelt, Dauer und Kündigung (§§ 983 bis 987 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Einundzwanzigstes Hauptstück „Von dem Darleihensvertrage“: § 983 (`NOR40117753`, Überschrift „Darlehensvertrag“), § 984 (`NOR40117754`, „Arten des Darlehensvertrags“), § 985 (`NOR40117755`, „Steigerung und Minderung des Werts“), § 986 (`NOR40117756`, „Dauer und Auflösung des Darlehensvertrags“), § 987 (`NOR40117757`, „Außerordentliche Kündigung des Darlehensvertrags“). Zum Kreditvertrag (§§ 988 bis 991) siehe `ABGB.Kreditvertrag`, zu den Zinsen (§ 1000) `ABGB.Zinsen`, zum Verzug `ABGB.Verzug`, zum Verbraucherkredit `VKrG.Verbraucherkredit`.

Zitate:
* **§ 983 ABGB:** „Im Darlehensvertrag verpflichtet sich der Darlehensgeber, dem Darlehensnehmer vertretbare Sachen mit der Bestimmung zu übergeben, dass der Darlehensnehmer über die Sachen nach seinem Belieben verfügen kann. Der Darlehensnehmer ist verpflichtet, dem Darlehensgeber spätestens nach Vertragsende ebenso viele Sachen derselben Gattung und Güte zurückzugeben.“
* **§ 984 Abs 1 ABGB:** „Gegenstand eines Darlehensvertrags können Geld oder andere vertretbare Sachen sein. Ein Darlehen kann entweder unentgeltlich oder gegen Entgelt gewährt werden. Wenn die Parteien nichts über ein Entgelt vereinbaren, gilt der Darlehensvertrag im Zweifel als entgeltlich.“
* **§ 984 Abs 2 ABGB:** „Ein unentgeltlicher Darlehensvertrag ohne Übergabe der Sachen ist nur wirksam, wenn der Darlehensgeber seine Vertragserklärung schriftlich abgibt.“
* **§ 985 ABGB:** „Der Darlehensnehmer hat, sofern nichts anderes vereinbart ist, bei der Rückgabe der Sachen einen in der Zwischenzeit eingetretenen Wertverlust nicht auszugleichen. Gleichermaßen kann er sich auch nicht auf eine Wertsteigerung zur Minderung seiner Rückgabepflicht berufen.“
* **§ 986 Abs 1 ABGB:** „Der Darlehensvertrag kann auf eine im Voraus bestimmte oder auf unbestimmte Zeit geschlossen werden.“
* **§ 986 Abs 2 ABGB:** „Ein auf unbestimmte Zeit geschlossener Darlehensvertrag kann von jedem Vertragsteil unter Einhaltung einer einmonatigen Kündigungsfrist gekündigt werden.“
* **§ 986 Abs 3 ABGB:** „Ein auf bestimmte Zeit geschlossener Darlehensvertrag endet durch Zeitablauf.“
* **§ 987 ABGB:** „Jeder Vertragsteil kann den Darlehensvertrag jederzeit ohne Einhaltung einer Kündigungsfrist kündigen, wenn ihm die Aufrechterhaltung des Vertrags aus wichtigen Gründen unzumutbar ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §983"` (122 Treffer, die ersten zehn mit Text gelesen), `"ABGB §984"` (5 Treffer, alle gelesen), `"ABGB §985"` (0 Treffer), `"ABGB §986"` (186 Treffer, die ersten zehn mit Text gelesen), `"ABGB §987"` (2 Treffer, beide gelesen). Nicht abgefragt: die übrigen Treffer zu §§ 983 und 986, VwGH und VfGH. Die zitierten Rechtssätze sind ganz gelesen. Von den ersten zehn Treffern zu § 986 betreffen neun nach ihrem Inhalt (Aufwertung und Wertsicherung von Beträgen, Exekutionstitel, Verjährung, Pacht) einen anderen Gegenstand als die heutige Fassung; sie sind nicht übernommen. Beide Treffer zu § 987 betreffen Fremdwährungsforderungen (Schweizer Franken, Dollar) und sind nicht übernommen.
* **§ 983, OGH RS0019325** (`ECLI:AT:OGH0002:1975:RS0019325`, 22 Entscheidungen, zuletzt 1 Ob 190/23g, 20. 12. 2023): »Beim Darlehen werden vertretbare Sachen in das Eigentum des Empfängers mit der Abrede übertragen, dass die gleiche Menge gleicher Art und Güte zurückzugeben ist. Zu den essentiellen Erfordernissen des Darlehens gehört sohin das Versprechen der Rückzahlung.« **RS0019381** (`ECLI:AT:OGH0002:1989:RS0019381`, 4 Entscheidungen, zuletzt 4 Ob 6/24x, 20. 2. 2024): Auch durch Novation könne eine Darlehensschuld begründet werden („Vereinbarungsdarlehen“). Beides ist nicht modelliert.
* **§ 983, OGH RS0017622** (`ECLI:AT:OGH0002:1961:RS0017622`, 13 Entscheidungen, zuletzt 1 Ob 92/23w, 27. 6. 2023): »Ein Darlehen, für dessen Rückzahlung kein bestimmter Termin vereinbart wurde, kann sofort zurückgefordert werden, jedoch nicht früher, als es der Zweck der Darlehensgewährung oder die Parteiabsicht ergeben.« **RS0113098** (`ECLI:AT:OGH0002:2000:RS0113098`, 4 Entscheidungen, zuletzt 1 Ob 92/23w; § 983 und § 984): Bei Fehlen einer Rückzahlungsvereinbarung könne das Darlehen sofort zurückgefordert werden, nicht früher, als es der Zweck der Darlehensgewährung oder die Parteienabsicht ergeben. Siehe Wortlautfragen.
* **§ 983, OGH RS0019365** (`ECLI:AT:OGH0002:1984:RS0019365`, 16 Entscheidungen, zuletzt 9 Ob 73/25p, 18. 3. 2026): »Der Kreditvertrag kann, soweit er ein Dauerschuldverhältnis begründet, bei Vorliegen eines wichtigen Grundes jederzeit gelöst werden; ein solcher liegt vor, wenn einer Partei die Fortsetzung des Vertragsverhältnisses billigerweise nicht zugemutet werden kann.« Das Modell führt die Unzumutbarkeit als Wertung (§ 987).
* **§ 983, OGH RS0019431** (`ECLI:AT:OGH0002:1984:RS0019431`, 3 Entscheidungen, zuletzt 14 Os 102/19k, 7. 10. 2019): Ein Kontokorrentkreditvertrag sei ein vom Darlehensvertrag verschiedener Vertrag. Siehe `ABGB.Kreditvertrag`.
* **§ 984, OGH RS0019541** (`ECLI:AT:OGH0002:1963:RS0019541`, 6 Entscheidungen, zuletzt 7 Ob 507/89): »Der Darlehensvertrag setzt außer der Hingabe des Darlehensbetrages eine Willensübereinstimmung der Vertragspartner voraus, daß der Betrag als Darlehen gegeben und genommen werden soll. Ein Darlehen kann auch in der Form gewährt werden, daß die Schuld des Darlehensnehmers an seinen Gläubiger durch den Darlehensgeber bezahlt wird.« **RS0119134** (`ECLI:AT:OGH0002:2004:RS0119134`, 3 Entscheidungen, zuletzt 6 Ob 56/14z, 10. 4. 2014): »Ein Darlehen kann durch Zahlung einer Schuld des Darlehensnehmers an seinen Gläubiger gewährt werden.« **RS0115473** (`ECLI:AT:OGH0002:2001:RS0115473`, 3 Entscheidungen, zuletzt 6 Ob 56/14z): Bei Überweisung der Kreditvaluta auf das Anderkonto eines mehrseitigen Treuhänders gewähre der Kreditgeber den Kredit schon durch die Überweisung an den Treuhänder. Das betrifft die Übergabe und ist nicht modelliert (das Modell nimmt die Übergabe als Tatsache).
* **§ 984, OGH RS0113100** (`ECLI:AT:OGH0002:2000:RS0113100`, 6 Ob 326/99f, 20. 1. 2000): Die Einstellung jährlicher Zinsen in das Kapital beruhe allein auf der Parteienvereinbarung; die Umwidmung der Zinsen in Kapital dürfe im Wege der Vertragsfreiheit vereinbart werden. Nicht modelliert.
* **§ 986, OGH RS0131783** (`ECLI:AT:OGH0002:2017:RS0131783`, 3 Entscheidungen, zuletzt 7 Ob 176/24v, 15. 4. 2026; das RIS führt die Norm als ‚ABGB idF DaKRÄG (BGBl I Nr 28/2010) §986 Abs1‘): »Der Darlehensvertrag begründet ein Dauerschuldverhältnis. Er kann auf bestimmte oder auf unbestimmte Zeit abgeschlossen werden. Eine Befristungsvereinbarung muss ausreichend bestimmt und unzweifelhaft erfolgen. Der Zeitpunkt der Beendigung des Vertrags muss von vornherein objektiv feststellbar und darf nicht vollkommen ungewiss sein. Die Laufzeit kann sich auch aus dem Zweck des Vertrags oder aus der Parteienabsicht ergeben. Möglich ist auch die Vereinbarung einer Mindestdauer. Auf solche Verträge sind nach Ablauf der Mindestzeit die Regeln über unbefristete Verträge anzuwenden.« Siehe Spannungen.

## Spannungen

### § 986: Mindestdauer und Regeln des unbefristeten Vertrags nach ihrem Ablauf
**Art:** Ergänzung

**Wortlaut:** § 986 Abs 1 „Der Darlehensvertrag kann auf eine im Voraus bestimmte oder auf unbestimmte Zeit geschlossen werden.“ (`NOR40117756`)

**Rechtsprechung:** OGH RS0131783 (7 Ob 176/24v, 15. 4. 2026): »Möglich ist auch die Vereinbarung einer Mindestdauer. Auf solche Verträge sind nach Ablauf der Mindestzeit die Regeln über unbefristete Verträge anzuwenden.«

**Modell:** Das Modell kennt zwei Arten der Dauer: bestimmt (mit Endtag) und unbestimmt. Eine Mindestdauer ist nicht als eigene Dauer geführt; ein Vertrag mit Mindestdauer wäre dort erst nach dem Ablauf der Mindestzeit als unbestimmt zu behandeln (Eingabe des Falles).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu älterem Wortlaut** (nicht als Spannung geführt):
* § 986 Abs 2 verlangt für den Vertrag auf unbestimmte Zeit eine einmonatige Kündigungsfrist. RS0017622 und RS0113098 (zuletzt 1 Ob 92/23w, 27. 6. 2023) sagen, ein Darlehen ohne vereinbarten Rückzahlungstermin könne sofort zurückgefordert werden, nicht früher, als es der Zweck oder die Parteienabsicht ergeben. Ob diese Rechtssätze die heutige Fassung betreffen und wie sie sich zur Kündigungsfrist des Abs 2 verhalten, ist aus den gelesenen Rechtssätzen nicht zu ersehen. Das Modell folgt dem Wortlaut (einmonatige Frist).
* § 986 Abs 2 sagt „von jedem Vertragsteil“; die Frist beginnt nach dem Wortlaut mit der Kündigung. Wann die Kündigung wirksam wird (Zugang), sagt der Wortlaut nicht; das Modell zählt ab dem Tag der Kündigung (Annahme 3).
* § 986 Abs 3 sagt nur, der befristete Vertrag ende durch Zeitablauf; ob er daneben ordentlich kündbar ist, sagt Abs 3 nicht. Das Modell nennt die ordentliche Kündigung nach Abs 2 beim befristeten Vertrag nicht zulässig (`nein`) und lässt § 987 daneben bestehen.
* § 984 Abs 1 Satz 3 sagt „im Zweifel als entgeltlich“; die Gegenvermutung der Unentgeltlichkeit (etwa unter Verwandten) steht nicht im Wortlaut und ist nicht modelliert.
* § 985 sagt „sofern nichts anderes vereinbart ist“; ob auch §§ 983 und 986 dispositiv sind, sagt der Wortlaut nicht (RS0019365: die Lösung aus wichtigem Grund sei „jederzeit“ möglich).

## Befunde

* **§§ 983 Satz 2, 985: Der Darlehensnehmer gibt ebenso viele Sachen derselben Gattung und Güte zurück, ob die Sachen an Wert verloren oder gewonnen haben; eine abweichende Vereinbarung geht vor (`rueckgabe_unabhaengig_vom_wert`, `abweichende_vereinbarung_massgebend`, `rueckgabe_beispiele`).**
* **§ 984 Abs 1: Haben die Parteien nichts über ein Entgelt vereinbart, gilt das Darlehen im Zweifel als entgeltlich und braucht keine Form (`zweifel_entgeltlich`).**
* **§ 984 Abs 2: Ein unentgeltliches Darlehen ohne Übergabe ist nur mit schriftlicher Vertragserklärung des Darlehensgebers wirksam; bei Übergabe oder entgeltlichem Vertrag verlangt Abs 2 keine Form (`unentgeltlich_ohne_uebergabe`, `uebergabe_oder_entgelt_ohne_form`).**
* **§ 986 Abs 2 und 3: Der Vertrag auf unbestimmte Zeit ist von jedem Vertragsteil mit einmonatiger Frist kündbar, der auf bestimmte Zeit endet durch Zeitablauf (`ordentliche_kuendigung_nur_unbefristet`, `kuendigungsfristen`).**
* **§ 987: Die Kündigung aus wichtigen Gründen ist ohne Frist und unabhängig von der Dauer des Vertrags zulässig, wenn die Aufrechterhaltung unzumutbar ist (`ausserordentlich_unabhaengig_von_dauer`, `ausserordentlich_beispiele`).**

**Annahmen:** (1) Die Menge der Sachen und ihr Wert bei der Hingabe und bei der Rückgabe (Cent je Stück) sind Eingaben; geschuldet ist nur die Menge. (2) Die Entgeltvereinbarung, die Übergabe der Sachen und die Schriftlichkeit der Vertragserklärung des Darlehensgebers sind Tatsachen und Eingaben; was „schriftlich“ im Einzelnen heißt, ist nicht modelliert. (3) Die Kündigung gilt an dem Tag als wirksam abgegeben, den die Eingabe nennt; der Zugang ist nicht modelliert. Die einmonatige Frist endet an dem Tag des folgenden Monats, der dem Tag der Kündigung entspricht, sonst am letzten Tag dieses Monats (§ 902 Abs 2 ABGB; `Datum.plusMonate`). Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, tritt nach § 903 Satz 3 der nächste Werktag an die Stelle (siehe `Grundlagen.Fristende`); das ist hier nicht modelliert. (4) Ob die Aufrechterhaltung aus wichtigen Gründen unzumutbar ist, ist eine Wertung (`ja`, `nein`, `offen`). (5) Nur § 985 sagt ausdrücklich „sofern nichts anderes vereinbart ist“; für die übrigen Vorschriften ist die Abdingbarkeit nicht modelliert.

## Nicht modelliert

* § 983: Die Übergabe und der Eigentumsübergang, die essentiellen Erfordernisse des Darlehens (RS0019325), das Vereinbarungsdarlehen durch Novation (RS0019381), die Fälligkeit bei fehlender Rückzahlungsvereinbarung (RS0017622, RS0113098), der Kontokorrentkredit (RS0019431), die Abgrenzung zum Vorschuss (RS0019454, RS0019458, je gelesen und nicht übernommen).
* § 984: Die Gewährung durch Zahlung einer Schuld des Darlehensnehmers (RS0119134, RS0019541) und durch Überweisung an einen Treuhänder (RS0115473), die Einstellung von Zinsen in das Kapital (RS0113100), die Höhe des Entgelts.
* § 986: Die Mindestdauer (RS0131783), Anforderungen an die Bestimmtheit einer Befristung (RS0131783), die Form der Kündigung, die Abdingbarkeit der Frist; für Verbraucherdarlehen siehe `VKrG.Verbraucherkredit`.
* § 987: Was ein wichtiger Grund ist (das Modell nimmt die Unzumutbarkeit als Wertung), die Folgen der fristlosen Kündigung für die Rückzahlung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 983–987 ABGB, OGH RS0019325, RS0017622, RS0019365, RS0131783 | `rueckgabe_unabhaengig_vom_wert`, `zweifel_entgeltlich`, `unentgeltlich_ohne_uebergabe`, `kuendigungsfristen`

namespace AustrianLawLean.ABGB.Darlehen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Rückgabe und Wertentwicklung (§§ 983, 985) -/

/-- Was der Darlehensnehmer bei der Rückgabe schuldet (§§ 983 Satz 2, 985). -/
inductive Rueckgabe where
  /-- „ebenso viele Sachen derselben Gattung und Güte“ (§ 983 Satz 2), ohne Rücksicht auf die Wertentwicklung (§ 985). -/
  | gleicheMenge (menge : Nat)
  /-- „sofern nichts anderes vereinbart ist“ (§ 985 Satz 1): Die Vereinbarung ist maßgebend; ihren Inhalt kennt das Modell nicht. -/
  | vereinbarungMassgebend
  deriving DecidableEq, Repr

/-- Wert einer Sache (in Cent je Stück) bei der Hingabe und bei der Rückgabe. -/
structure Wertlage where
  /-- Wert bei der Hingabe. -/
  beiHingabeCent : Nat
  /-- Wert bei der Rückgabe. -/
  beiRueckgabeCent : Nat
  deriving DecidableEq, Repr

/-- §§ 983 Satz 2, 985: Der Darlehensnehmer gibt ebenso viele Sachen derselben Gattung und Güte zurück. Einen Wertverlust gleicht er nicht aus, auf eine Wertsteigerung kann er sich zur Minderung nicht berufen: Die Wertlage geht in das Ergebnis nicht ein (Parameter `_wert`). Das gilt „sofern nichts anderes vereinbart ist“ (`abweichendVereinbart`). -/
def rueckgabe985 (empfangen : Nat) (abweichendVereinbart : Bool) (_wert : Wertlage) : Rueckgabe :=
  if abweichendVereinbart then .vereinbarungMassgebend else .gleicheMenge empfangen

/-- **Befund (§§ 983 Satz 2, 985):** Ohne abweichende Vereinbarung ist die empfangene Menge zurückzugeben, ob die Sachen an Wert verloren oder gewonnen haben. -/
theorem rueckgabe_unabhaengig_vom_wert (n : Nat) (w w' : Wertlage) :
    rueckgabe985 n false w = .gleicheMenge n ∧ rueckgabe985 n false w = rueckgabe985 n false w' := by
  simp [rueckgabe985]

/-- **Befund (§ 985 Satz 1):** Haben die Parteien etwas anderes vereinbart, gilt § 985 nicht; die Rückgabe richtet sich dann nach der Vereinbarung. -/
theorem abweichende_vereinbarung_massgebend (n : Nat) (w : Wertlage) :
    rueckgabe985 n true w = .vereinbarungMassgebend := by
  simp [rueckgabe985]

/-- Beispiele (Grenzen beidseitig): 100 Stück; Wertverlust (Wert 500 auf 300 Cent) und Wertsteigerung (500 auf 700 Cent) ändern die Menge nicht. -/
theorem rueckgabe_beispiele :
    rueckgabe985 100 false ⟨500, 300⟩ = .gleicheMenge 100 ∧ rueckgabe985 100 false ⟨500, 700⟩ = .gleicheMenge 100 ∧
    rueckgabe985 100 true ⟨500, 300⟩ = .vereinbarungMassgebend := by
  decide

/-! ## Gegenstand und Entgelt (§ 984) -/

/-- Gegenstand des Darlehensvertrags (§ 984 Abs 1 Satz 1). -/
inductive Gegenstand where
  /-- Geld. -/
  | geld
  /-- Andere vertretbare Sachen. -/
  | andereVertretbareSachen
  deriving DecidableEq, Repr

/-- Was die Parteien über das Entgelt vereinbart haben (§ 984 Abs 1 Sätze 2 und 3). -/
inductive Entgeltvereinbarung where
  /-- Gegen Entgelt gewährt. -/
  | entgeltlich
  /-- Unentgeltlich gewährt. -/
  | unentgeltlich
  /-- „Wenn die Parteien nichts über ein Entgelt vereinbaren“. -/
  | nichtsVereinbart
  deriving DecidableEq, Repr

/-- § 984 Abs 1: Ein Darlehen kann unentgeltlich oder gegen Entgelt gewährt werden; wenn die Parteien nichts über ein Entgelt vereinbaren, gilt der Vertrag im Zweifel als entgeltlich. -/
def entgeltlich984 (e : Entgeltvereinbarung) : Bool :=
  match e with
  | .entgeltlich => true
  | .unentgeltlich => false
  | .nichtsVereinbart => true

/-- Ergebnis zur Schriftform nach § 984 Abs 2. -/
inductive Form where
  /-- § 984 Abs 2 verlangt hier keine Form (entgeltlicher Vertrag oder Sachen übergeben). -/
  | keineFormVerlangt
  /-- Unentgeltlich und nicht übergeben, Vertragserklärung des Darlehensgebers schriftlich: wirksam. -/
  | formEingehalten
  /-- Unentgeltlich und nicht übergeben, aber nicht schriftlich: „nur wirksam, wenn“ trifft nicht zu. -/
  | formFehlt
  deriving DecidableEq, Repr

/-- § 984 Abs 2: Ein unentgeltlicher Darlehensvertrag ohne Übergabe der Sachen ist nur wirksam, wenn der Darlehensgeber seine Vertragserklärung schriftlich abgibt. -/
def form984 (e : Entgeltvereinbarung) (uebergeben schriftlichDesGebers : Bool) : Form :=
  if entgeltlich984 e = false ∧ uebergeben = false then
    (if schriftlichDesGebers then .formEingehalten else .formFehlt)
  else .keineFormVerlangt

/-- **Befund (§ 984 Abs 1):** Haben die Parteien nichts über ein Entgelt vereinbart, gilt das Darlehen im Zweifel als entgeltlich, und die Schriftform des Abs 2 wird nicht verlangt, auch ohne Übergabe und ohne Schriftlichkeit. -/
theorem zweifel_entgeltlich (u s : Bool) :
    entgeltlich984 .nichtsVereinbart = true ∧ form984 .nichtsVereinbart u s = .keineFormVerlangt := by
  cases u <;> cases s <;> decide

/-- **Befund (§ 984 Abs 2):** Ein unentgeltlicher Vertrag ohne Übergabe ist ohne schriftliche Erklärung des Darlehensgebers nicht wirksam, mit ihr genügt die Form. -/
theorem unentgeltlich_ohne_uebergabe :
    form984 .unentgeltlich false false = .formFehlt ∧ form984 .unentgeltlich false true = .formEingehalten := by
  decide

/-- **Befund (§ 984 Abs 2):** Wurden die Sachen übergeben, verlangt § 984 Abs 2 keine Form, auch nicht beim unentgeltlichen Vertrag; ebenso nicht beim ausdrücklich entgeltlichen Vertrag ohne Übergabe. -/
theorem uebergabe_oder_entgelt_ohne_form (s : Bool) :
    form984 .unentgeltlich true s = .keineFormVerlangt ∧ form984 .entgeltlich false s = .keineFormVerlangt := by
  cases s <;> decide

/-! ## Dauer und Kündigung (§§ 986, 987) -/

/-- Dauer des Darlehensvertrags (§ 986 Abs 1). -/
inductive Dauer where
  /-- Auf eine im Voraus bestimmte Zeit geschlossen; Ende am genannten Tag. -/
  | bestimmt (ende : Datum)
  /-- Auf unbestimmte Zeit geschlossen. -/
  | unbestimmt
  deriving DecidableEq, Repr

/-- Art der Beendigung durch Kündigung. -/
inductive Kuendigung where
  /-- Kündigung eines unbefristeten Vertrags mit einmonatiger Frist (§ 986 Abs 2). -/
  | ordentlich
  /-- Kündigung ohne Frist aus wichtigen Gründen (§ 987). -/
  | ausserordentlich
  deriving DecidableEq, Repr

/-- § 986 Abs 2 und 3, § 987: Ist die Kündigung zulässig? Ordentlich nur beim Vertrag auf unbestimmte Zeit (Abs 2); beim befristeten Vertrag trägt Abs 2 die Kündigung nicht (Ergebnis `nein`), er endet nach Abs 3 durch Zeitablauf; außerordentlich, wenn dem Vertragsteil die Aufrechterhaltung aus wichtigen Gründen unzumutbar ist (`unzumutbar`, Wertung), gleichgültig, wie lange der Vertrag läuft. Jeder Vertragsteil kann kündigen. -/
def kuendbar (d : Dauer) (k : Kuendigung) (unzumutbar : Wertung) : Wertung :=
  match k with
  | .ordentlich => match d with
    | .unbestimmt => .ja
    | .bestimmt _ => .nein
  | .ausserordentlich => unzumutbar

/-- § 986 Abs 2 (einmonatige Kündigungsfrist, Ende am entsprechenden Tag des folgenden Monats, sonst am Monatsletzten, § 902 Abs 2 ABGB) und § 987 (ohne Einhaltung einer Kündigungsfrist): Tag, an dem der Vertrag nach der Kündigung am `tag` endet. Der Zugang der Kündigung ist nicht modelliert (Annahme 3). -/
def endeNachKuendigung (k : Kuendigung) (tag : Datum) : Datum :=
  match k with
  | .ordentlich => Datum.plusMonate tag 1
  | .ausserordentlich => tag

/-- § 986 Abs 3: Ein auf bestimmte Zeit geschlossener Vertrag endet durch Zeitablauf; bei unbestimmter Zeit gibt es kein Ende ohne Kündigung. -/
def zeitablauf986 (d : Dauer) : Option Datum :=
  match d with
  | .bestimmt e => some e
  | .unbestimmt => none

/-- **Befund (§ 986 Abs 2 und 3):** Der Vertrag auf unbestimmte Zeit ist ordentlich kündbar; der auf bestimmte Zeit nicht (nach Abs 2), er endet durch Zeitablauf. -/
theorem ordentliche_kuendigung_nur_unbefristet (e : Datum) (u : Wertung) :
    kuendbar .unbestimmt .ordentlich u = .ja ∧ kuendbar (.bestimmt e) .ordentlich u = .nein ∧
    zeitablauf986 (.bestimmt e) = some e ∧ zeitablauf986 .unbestimmt = none := by
  simp [kuendbar, zeitablauf986]

/-- **Befund (§ 987):** Die außerordentliche Kündigung hängt allein von der Unzumutbarkeit ab, nicht von der Dauer (befristet oder unbefristet); steht sie nicht fest, bleibt das Ergebnis offen. -/
theorem ausserordentlich_unabhaengig_von_dauer (d d' : Dauer) (u : Wertung) :
    kuendbar d .ausserordentlich u = u ∧ kuendbar d .ausserordentlich u = kuendbar d' .ausserordentlich u := by
  simp [kuendbar]

/-- **Befund (§§ 986 Abs 2, 987):** Die ordentliche Kündigung wirkt nach einem Monat (am entsprechenden Tag, sonst am Monatsletzten), die außerordentliche sofort. -/
theorem kuendigungsfristen :
    endeNachKuendigung .ordentlich ⟨2027, 3, 15⟩ = ⟨2027, 4, 15⟩ ∧ endeNachKuendigung .ordentlich ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ ∧
    endeNachKuendigung .ordentlich ⟨2028, 1, 31⟩ = ⟨2028, 2, 29⟩ ∧ endeNachKuendigung .ausserordentlich ⟨2027, 3, 15⟩ = ⟨2027, 3, 15⟩ := by
  decide +kernel

/-- **Befund (§ 987):** Steht die Unzumutbarkeit fest, ist die Kündigung zulässig; steht das Gegenteil fest, nicht. -/
theorem ausserordentlich_beispiele (d : Dauer) :
    kuendbar d .ausserordentlich .ja = .ja ∧ kuendbar d .ausserordentlich .nein = .nein ∧ kuendbar d .ausserordentlich .offen = .offen := by
  simp [kuendbar]

end AustrianLawLean.ABGB.Darlehen
