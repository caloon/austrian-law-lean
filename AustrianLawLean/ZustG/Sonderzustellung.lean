import AustrianLawLean.ZustG.Zustellung

/-!
# Nachsendung, Rücksendung, Verweigerung der Annahme, Hinterlegung ohne Zustellversuch, Zustellung am Ort des Antreffens (§§ 18, 19, 20, 23, 24a ZustG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026, CC BY 4.0. Zustellgesetz (ZustG, BGBl. Nr. 200/1982, Gesetzesnummer `10005522`): § 18 (`NOR40148258`) und § 19 (`NOR40148259`) in der Fassung BGBl. I Nr. 33/2013
(seit 1. 3. 2013), § 20 (`NOR40096034`), § 23 (`NOR40096037`) und § 24a (`NOR40096039`) in der Fassung BGBl. I Nr. 5/2008 (seit 1. 1. 2008); dazu § 17 (`NOR40096031`).

Zitate:
* **§ 18 Abs 1 ZustG:** „Hält sich der Empfänger nicht regelmäßig (§ 17 Abs. 1) an der Abgabestelle auf, so ist das Dokument an eine andere inländische Abgabestelle nachzusenden, wenn es 1. durch Organe eines Zustelldienstes
  zugestellt werden soll und nach den für die Beförderung von Postsendungen geltenden Vorschriften die Nachsendung vorgesehen ist; in diesem Fall ist die neue Anschrift des Empfängers auf dem Zustellnachweis (Zustellschein,
  Rückschein) zu vermerken; 2. durch Organe der Behörde oder einer Gemeinde zugestellt werden soll, die neue Abgabestelle ohne Schwierigkeit festgestellt werden kann und im örtlichen Wirkungsbereich der Behörde oder der
  Gemeinde liegt.“
* **§ 18 Abs 2 ZustG:** „Dokumente, deren Nachsendung durch einen auf ihnen angebrachten Vermerk ausgeschlossen ist, sind nicht nachzusenden.“
* **§ 19 Abs 1 ZustG:** „Dokumente, die weder zugestellt werden können, noch nachzusenden sind oder die zwar durch Hinterlegung zugestellt, aber nicht abgeholt worden sind, sind entweder an den Absender zurückzusenden, an eine
  vom Absender zu diesem Zweck bekanntgegebene Stelle zu senden oder auf Anordnung des Absenders nachweislich zu vernichten.“
* **§ 19 Abs 2 ZustG:** „Auf dem Zustellnachweis (Zustellschein, Rückschein) ist der Grund der Rücksendung, Weitersendung oder Vernichtung zu vermerken.“
* **§ 20 Abs 1 ZustG:** „Verweigert der Empfänger oder ein im gemeinsamen Haushalt mit dem Empfänger lebender Ersatzempfänger die Annahme ohne Vorliegen eines gesetzlichen Grundes, so ist das Dokument an der Abgabestelle
  zurückzulassen oder, wenn dies nicht möglich ist, nach § 17 ohne die dort vorgesehene schriftliche Verständigung zu hinterlegen.“
* **§ 20 Abs 2 ZustG:** „Zurückgelassene Dokumente gelten damit als zugestellt.“
* **§ 20 Abs 3 ZustG:** „Wird dem Zusteller der Zugang zur Abgabestelle verwehrt, verleugnet der Empfänger seine Anwesenheit, oder läßt er sich verleugnen, so gilt dies als Verweigerung der Annahme.“
* **§ 23 Abs 1 ZustG:** „Hat die Behörde auf Grund einer gesetzlichen Vorschrift angeordnet, daß ein Dokument ohne vorhergehenden Zustellversuch zu hinterlegen ist, so ist dieses sofort bei der zuständigen Geschäftsstelle
  des Zustelldienstes, beim Gemeindeamt oder bei der Behörde selbst zur Abholung bereitzuhalten.“
* **§ 23 Abs 2 ZustG:** „Die Hinterlegung ist von der zuständigen Geschäftsstelle des Zustelldienstes oder vom Gemeindeamt auf dem Zustellnachweis, von der Behörde auch auf andere Weise zu beurkunden.“
* **§ 23 Abs 3 ZustG:** „Soweit dies zweckmäßig ist, ist der Empfänger durch eine an die angegebene inländische Abgabestelle zuzustellende schriftliche Verständigung oder durch mündliche Mitteilung an Personen, von denen der
  Zusteller annehmen kann, daß sie mit dem Empfänger in Verbindung treten können, von der Hinterlegung zu unterrichten.“
* **§ 23 Abs 4 ZustG:** „Das so hinterlegte Dokument gilt mit dem ersten Tag der Hinterlegung als zugestellt.“
* **§ 24a ZustG:** „Dem Empfänger kann an jedem Ort zugestellt werden, an dem er angetroffen wird, wenn er 1. zur Annahme bereit ist oder 2. über keine inländische Abgabestelle verfügt.“
* **§ 17 Abs 3 Satz 3 ZustG (zum Vergleich):** „Hinterlegte Dokumente gelten mit dem ersten Tag dieser Frist als zugestellt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026 (beim VwGH, jeweils die ersten zehn Treffer mit Text gelesen): `ris.py judikatur "ZustG §20"` (8 Treffer), `"ZustG §23"` (58 Treffer) und `"ZustG §24a"` (3 Treffer). Zu §§ 18 und 19 wurde nicht abgefragt.
* **§ 20, Folge der Zurücklassung oder Hinterlegung (VwGH Ra 2015/11/0079, 1. 3. 2016; Stammrechtssatz 91/05/0137):** »§ 20 ZustG normiert, dass im Falle der Verweigerung der Annahme das Dokument entweder an der Abgabestelle
  zurückzulassen oder, soweit dies nicht möglich ist, nach § 17 ZustG ohne schriftliche Verständigung zu hinterlegen ist. Unterbleibt die Zurücklassung bzw. Hinterlegung, treten die Zustellwirkungen nicht ein«
  (ECLI:AT:VWGH:2016:RA2015110079.L03).
* **§ 20, Verständigung nicht nötig (VwGH 2001/02/0078, 21. 12. 2001):** »Ein Vermerk über die erfolgte Hinterlegung ist gemäß § 20 Abs. 1 ZustG nicht vorgeschrieben, und ist eine Verständigung gemäß § 17 Abs. 2 ZustG im
  Fall einer Hinterlegung nach § 20 ZustG nicht erforderlich« (ECLI:AT:VWGH:2001:2001020078.X03).
* **§ 20, nur Verweigerung gegenüber dem Zusteller (VwGH 2011/21/0244, 19. 3. 2013):** »§ 20 ZustG umfasst dem klaren Wortlaut nach nur Fälle der Annahmeverweigerung gegenüber einem Zusteller. Dem ist das Nichtbefolgen
  einer Ladung zur Behörde, die der Zustellung eines Schriftstückes dienen soll, nicht gleichzuhalten« (ECLI:AT:VWGH:2013:2011210244.X06). Dort auch: Für eine analoge Heranziehung des § 23 ZustG fehle es im Hinblick auf § 25
  Abs 1 an der Voraussetzung einer Lücke im Gesetz.
* **§ 20, was keine Verweigerung ist (VwGH 99/06/0139, 5. 12. 2000):** Ein Empfänger, der sich einen Teil einer offen zugestellten Verständigung vorlesen ließ und den Zusteller dann an einen Dritten weiterverwies, habe damit
  über das Schriftstück verfügt; das sei »nicht als Annahmeverweigerung im Sinne des § 20 ZustellG zu werten, sondern vielmehr als wirksame Zustellung« (ECLI:AT:VWGH:2000:1999060139.X02).
* **§ 20, Kreis der Ersatzempfänger (VwGH 96/02/0139, 4. 10. 1996):** Der Angestellte eines Parteienvertreters falle nicht unter den Kreis der Ersatzempfänger nach § 20 Abs 1 (ECLI:AT:VWGH:1996:1996020139.X01; zur
  damaligen Fassung des Gesetzes, die Rechtssatzaussage beschränkt sich hier auf diesen Teil).
* **§ 23, Hinterlegung bei der Behörde (VwGH Ra 2025/20/0530, 17. 11. 2025; Stammrechtssatz Ra 2018/19/0708):** Wird die Mitteilung über die Änderung der Abgabestelle nach § 8 Abs 1 unterlassen, sei nach § 8 Abs 2 »die Zustellung
  durch Hinterlegung ohne vorausgehenden Zustellversuch vorzunehmen, falls eine Abgabestelle nicht ohne Schwierigkeiten festgestellt werden kann«; sie dürfe nach § 23 Abs 1 auch bei der Behörde erfolgen
  (ECLI:AT:VWGH:2025:RA2025200530.L03).
* **§ 24a Z 1 (VwGH Ra 2019/19/0199, 25. 9. 2019):** »Gemäß § 24a Z 1 ZustG kann dem Empfänger an jedem Ort zugestellt werden, an dem er angetroffen wird, wenn er zur Annahme bereit ist. Erhält der Empfänger das hinterlegte
  Dokument vor Beginn der Abholfrist ausgefolgt, ist die Zustellung damit wirksam« (ECLI:AT:VWGH:2019:RA2019190199.L01; mit Hinweis auf OGH 10 ObS 35/14s und 4 Ob 186/17g).

## Spannungen

* **Wann wirkt die Hinterlegung nach § 20 Abs 1?** Abs 2 sagt nur, zurückgelassene Dokumente „gelten damit als zugestellt“. Für das Dokument, das stattdessen „nach § 17“ hinterlegt wird, nennt § 20 keinen Zustellzeitpunkt;
  § 17 Abs 3 Satz 3 (erster Tag der Abholfrist) setzt die schriftliche Verständigung voraus, auf die § 20 Abs 1 verzichtet. Eine Entscheidung zum Zeitpunkt der Zustellung bei Hinterlegung nach § 20 wurde nicht gefunden (die
  gelesenen Rechtssätze betreffen die Verständigung und die Voraussetzung, dass hinterlegt wird). Das Modell rechnet die Zustellung mit dem Beginn der Hinterlegung (Anwendung von § 17 Abs 3 Satz 3, `verweigerung_hinterlegung_wie_17`),
  und die Frage bleibt offen.
* **Verständigung bei Hinterlegung.** Nach der Rechtsprechung zu § 17 Abs 2 (VwGH Ra 2026/19/0315, siehe `ZustG.Zustellung`) ist die Verständigung unabdingbar; § 20 Abs 1 schließt sie ausdrücklich aus (»ohne die dort
  vorgesehene schriftliche Verständigung«), ebenso § 23 Abs 3 („soweit dies zweckmäßig ist“). Das ist kein Widerspruch, sondern eine Ausnahme im Wortlaut; das Modell hält den Unterschied fest
  (`ohne_verstaendigung_unterschied`).

## Befunde

* **Nachsendung (`nachzusenden_gdw`, `ausschluss_nie_nachsenden`, `regelmaessig_nie_nachsenden`):** Nachzusenden ist, wenn sich der Empfänger nicht regelmäßig aufhält, die neue Abgabestelle inländisch ist, kein Ausschlussvermerk
  auf dem Dokument steht und je nach Zusteller die Postvorschriften die Nachsendung vorsehen oder die neue Abgabestelle ohne Schwierigkeit feststellbar ist und im örtlichen Wirkungsbereich liegt.
* **Rücksendung (`rueckverfuegung_gdw`, `hinterlegt_nicht_abgeholt_bleibt_zugestellt`):** Ein Dokument ist zurückzusenden, weiterzusenden oder zu vernichten, wenn es weder zugestellt werden kann noch nachzusenden ist, oder
  wenn es hinterlegt, aber nicht abgeholt wurde; im zweiten Fall ändert das nichts an der Zustellung (sie wirkt mit dem ersten Tag der Abholfrist).
* **Verweigerung (`zurueckgelassen_gilt_sofort`, `unterbleiben_keine_wirkung`, `gesetzlicher_grund_keine_verweigerung`, `dritter_keine_verweigerung`, `ladung_keine_verweigerung`, `abs3_verhalten_zaehlen`):** Zugestellt ist am
  Tag der Zurücklassung oder (Anwendung) am ersten Tag der Hinterlegung; unterbleibt beides, treten keine Zustellwirkungen ein.
* **Hinterlegung ohne Zustellversuch (`ohne_versuch_zugestellt_am_ersten_tag`, `ohne_anordnung_nie`, `ohne_verstaendigung_unterschied_23`):** Wirkt am ersten Tag der Hinterlegung, auch ohne Verständigung (Gegensatz zu § 17).
* **Ort des Antreffens (`ort_antreffen_gdw`, `ausfolgung_vor_abholfrist_beispiel`):** Zulässig bei Annahmebereitschaft oder ohne inländische Abgabestelle; wirksam auch vor dem Beginn der Abholfrist eines hinterlegten
  Dokuments.

**Annahmen:** (1) `Zustellung.nichtZugestellt` heißt bei diesen Regeln: die Regel greift nicht (nicht: endgültig nicht zugestellt). (2) Die Wirkung der Zustellung am Ort des Antreffens tritt am Tag der Ausfolgung ein
(Anwendung; der Rechtssatz sagt nur „wirksam“). (3) ‚Verweigerung ohne gesetzlichen Grund‘: ob ein gesetzlicher Grund vorliegt, ist eine Tatsache des Falles (Eingabe), ebenso, ob das Zurücklassen möglich war; das Modell prüft
die Rangfolge ‚zurücklassen, sonst hinterlegen‘ nicht.

## Nicht modelliert

* § 18: Was die Postvorschriften zur Nachsendung vorsehen (`nachsendungNachPostvorschriften` ist Eingabe), das Vermerken der neuen Anschrift auf dem Zustellnachweis, die Wirkung der Nachsendung auf die Zustellung (sie
  geschieht an der neuen Abgabestelle nach den üblichen Regeln).
* § 19: Wer das Dokument zurücksendet oder vernichtet, wohin es weitergeleitet wird (Anordnung des Absenders) und der Vermerk des Grundes auf dem Zustellnachweis; die Frist, nach der ein nicht abgeholtes Dokument
  zurückzusenden ist (steht nicht im Text von § 19).
* § 20: Ob der Empfänger oder ein Ersatzempfänger „die Annahme verweigert“ (Tatsachenfrage), die Form des Zurücklassens, die Rangfolge ‚zurücklassen, sonst hinterlegen‘.
* § 23: Die gesetzlichen Vorschriften, die die Hinterlegung ohne Zustellversuch anordnen (das ist hier die Eingabe `angeordnet`; § 8 Abs 2 ZustG ist ein Beispiel), die Beurkundung und die zweckmäßige Verständigung (Abs 2
  und 3), die Dauer der Abholfrist (Abs 1 sagt nur „sofort … bereitzuhalten“).
* § 24a: Ob der Empfänger „zur Annahme bereit“ ist oder keine inländische Abgabestelle hat (Tatsachen), das Antreffen selbst.
* Der Abwesenheitsvorbehalt (§ 17 Abs 3 Satz 4) steht in § 20 und § 23 nicht; ob er dort entsprechend gilt, wurde nicht gesucht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 19, 20, 23, 24a ZustG (Nachsendung, Rücksendung, Verweigerung der Annahme, Hinterlegung ohne Zustellversuch, Zustellung am Ort des Antreffens), § 17 Abs 3, VwGH Ra 2015/11/0079, Ra 2025/20/0530 | `nachzusenden_gdw`, `rueckverfuegung_gdw`, `zurueckgelassen_gilt_sofort`, `ohne_versuch_zugestellt_am_ersten_tag`, `ort_antreffen_gdw`

namespace AustrianLawLean.ZustG.Sonderzustellung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.ZustG.Zustellung

/-! ## Nachsendung (§ 18 ZustG) -/

/-- Wer zustellt (Abs 1 Z 1 und Z 2). -/
inductive Zusteller where
  /-- Durch Organe eines Zustelldienstes (Abs 1 Z 1). -/
  | zustelldienst
  /-- Durch Organe der Behörde oder einer Gemeinde (Abs 1 Z 2). -/
  | behoerdeOderGemeinde
  deriving DecidableEq, Repr

/-- Der Sachverhalt der Nachsendung. Alle Felder sind Tatsachen des Falles (keine Voreinstellungen). -/
structure Nachsendung where
  /-- Der Empfänger hält sich regelmäßig an der Abgabestelle auf (§ 17 Abs 1). -/
  regelmaessigerAufenthalt : Bool
  /-- Wer zustellt. -/
  zusteller : Zusteller
  /-- Die andere Abgabestelle liegt im Inland (Abs 1). -/
  neueAbgabestelleInland : Bool
  /-- Nach den für die Beförderung von Postsendungen geltenden Vorschriften ist die Nachsendung vorgesehen (Z 1). -/
  nachsendungNachPostvorschriften : Bool
  /-- Die neue Abgabestelle kann ohne Schwierigkeit festgestellt werden (Z 2). -/
  neueAbgabestelleOhneSchwierigkeit : Bool
  /-- Die neue Abgabestelle liegt im örtlichen Wirkungsbereich der Behörde oder der Gemeinde (Z 2). -/
  neueAbgabestelleImWirkungsbereich : Bool
  /-- Ein auf dem Dokument angebrachter Vermerk schließt die Nachsendung aus (Abs 2). -/
  ausschlussVermerk : Bool
  deriving DecidableEq, Repr

/-- § 18 ZustG: Das Dokument ist nachzusenden, wenn sich der Empfänger nicht regelmäßig an der Abgabestelle
    aufhält, die andere Abgabestelle im Inland liegt, kein Ausschlussvermerk (Abs 2) angebracht ist und entweder
    ein Zustelldienst zustellt und die Postvorschriften die Nachsendung vorsehen (Z 1) oder Organe der Behörde oder
    einer Gemeinde zustellen, die neue Abgabestelle ohne Schwierigkeit festgestellt werden kann und im örtlichen
    Wirkungsbereich liegt (Z 2). -/
def nachzusenden (n : Nachsendung) : Bool :=
  !n.regelmaessigerAufenthalt && n.neueAbgabestelleInland && !n.ausschlussVermerk &&
    (match n.zusteller with
     | .zustelldienst => n.nachsendungNachPostvorschriften
     | .behoerdeOderGemeinde => n.neueAbgabestelleOhneSchwierigkeit && n.neueAbgabestelleImWirkungsbereich)

/-- Befund (§ 18 Abs 2): Ein Ausschlussvermerk verhindert die Nachsendung in jedem Fall. -/
theorem ausschluss_nie_nachsenden (n : Nachsendung) (h : n.ausschlussVermerk = true) : nachzusenden n = false := by
  simp [nachzusenden, h]

/-- Befund (§ 18 Abs 1): Wer sich regelmäßig an der Abgabestelle aufhält, dem wird nicht nachgesendet. -/
theorem regelmaessig_nie_nachsenden (n : Nachsendung) (h : n.regelmaessigerAufenthalt = true) :
    nachzusenden n = false := by
  simp [nachzusenden, h]

/-- Befund (§ 18 Abs 1): Die Nachsendung hängt je nach Zusteller von verschiedenen Voraussetzungen ab: Bei einem
    Zustelldienst zählen nur die Postvorschriften (die Feststellbarkeit der Abgabestelle ist gleichgültig), bei
    Organen der Behörde oder Gemeinde nur Feststellbarkeit und Wirkungsbereich. -/
theorem nachzusenden_gdw (n : Nachsendung) :
    nachzusenden n = true ↔
      (n.regelmaessigerAufenthalt = false ∧ n.neueAbgabestelleInland = true ∧ n.ausschlussVermerk = false ∧
        (match n.zusteller with
         | .zustelldienst => n.nachsendungNachPostvorschriften = true
         | .behoerdeOderGemeinde =>
           n.neueAbgabestelleOhneSchwierigkeit = true ∧ n.neueAbgabestelleImWirkungsbereich = true)) := by
  obtain ⟨a, z, i, p, s, w, v⟩ := n
  cases z <;> cases a <;> cases i <;> cases p <;> cases s <;> cases w <;> cases v <;> simp [nachzusenden]

/-- Beispiele (alle Ausgänge): Ein Zustelldienst sendet nach, wenn die Postvorschriften es vorsehen; eine Behörde nur,
    wenn die neue Abgabestelle leicht feststellbar ist und in ihrem Wirkungsbereich liegt; ein Ausschlussvermerk, ein
    regelmäßiger Aufenthalt oder eine Abgabestelle im Ausland verhindern es. -/
theorem nachsendung_beispiele :
    let z : Nachsendung := { regelmaessigerAufenthalt := false, zusteller := .zustelldienst, neueAbgabestelleInland := true,
                             nachsendungNachPostvorschriften := true, neueAbgabestelleOhneSchwierigkeit := false,
                             neueAbgabestelleImWirkungsbereich := false, ausschlussVermerk := false }
    let b : Nachsendung := { regelmaessigerAufenthalt := false, zusteller := .behoerdeOderGemeinde,
                             neueAbgabestelleInland := true, nachsendungNachPostvorschriften := false,
                             neueAbgabestelleOhneSchwierigkeit := true, neueAbgabestelleImWirkungsbereich := true,
                             ausschlussVermerk := false }
    nachzusenden z = true ∧ nachzusenden b = true ∧
    nachzusenden { z with nachsendungNachPostvorschriften := false } = false ∧
    nachzusenden { b with neueAbgabestelleImWirkungsbereich := false } = false ∧
    nachzusenden { b with neueAbgabestelleOhneSchwierigkeit := false } = false ∧
    nachzusenden { z with ausschlussVermerk := true } = false ∧
    nachzusenden { z with regelmaessigerAufenthalt := true } = false ∧
    nachzusenden { z with neueAbgabestelleInland := false } = false := by
  decide

/-! ## Rücksendung, Weitersendung und Vernichtung (§ 19 ZustG) -/

/-- § 19 Abs 1 ZustG: Ein Dokument ist zurückzusenden, an eine vom Absender bekanntgegebene Stelle weiterzusenden oder
    auf Anordnung des Absenders nachweislich zu vernichten, wenn es weder zugestellt werden kann noch nachzusenden ist
    oder wenn es zwar durch Hinterlegung zugestellt, aber nicht abgeholt wurde. Welche der drei Möglichkeiten gilt,
    bestimmt der Absender (nicht modelliert). -/
def rueckverfuegung (zustellbar nachzusenden hinterlegtNichtAbgeholt : Bool) : Bool :=
  (!zustellbar && !nachzusenden) || hinterlegtNichtAbgeholt

/-- Befund (§ 19 Abs 1): Rücksendung, Weitersendung oder Vernichtung ist genau dann vorgesehen, wenn das Dokument
    weder zustellbar noch nachzusenden ist oder hinterlegt und nicht abgeholt wurde. -/
theorem rueckverfuegung_gdw (z n h : Bool) :
    rueckverfuegung z n h = true ↔ ((z = false ∧ n = false) ∨ h = true) := by
  cases z <;> cases n <;> cases h <;> simp [rueckverfuegung]

/-- Befund (§ 19 Abs 1 mit § 17 Abs 3): Ein Dokument, das durch Hinterlegung (mit Verständigung) zugestellt wurde
    und nicht abgeholt wird, ist zurückzusenden, und die Zustellung bleibt trotzdem mit dem ersten Tag der
    Abholfrist bewirkt. Ein nachzusendendes Dokument wird nicht zurückgesendet. -/
theorem hinterlegt_nicht_abgeholt_bleibt_zugestellt (k : Kalender) (b : Tag) :
    rueckverfuegung true false true = true ∧
    zustellungHinterlegung k { beginn := b, rueckkehr := .keine } = .zugestellt b ∧
    rueckverfuegung false true false = false := by
  exact ⟨rfl, hinterlegung_beginnt_am_ersten_tag k b 14, rfl⟩

/-! ## Verweigerung der Annahme (§ 20 ZustG) -/

/-- Wer die Annahme verweigert (Abs 1: der Empfänger oder ein im gemeinsamen Haushalt mit ihm lebender Ersatzempfänger). -/
inductive Verweigernder where
  /-- Der Empfänger. -/
  | empfaenger
  /-- Ein Ersatzempfänger, der mit dem Empfänger im gemeinsamen Haushalt lebt. -/
  | ersatzempfaengerImHaushalt
  /-- Ein anderer Ersatzempfänger (etwa Arbeitnehmer oder Arbeitgeber, nicht im gemeinsamen Haushalt). -/
  | andererErsatzempfaenger
  /-- Eine dritte Person (kein Ersatzempfänger, etwa der Angestellte eines Parteienvertreters). -/
  | dritter
  deriving DecidableEq, Repr

/-- Wie sich der Empfänger verhält (Abs 1 und 3). -/
inductive Verhalten where
  /-- Die Annahme wird verweigert (Abs 1). -/
  | annahmeVerweigert
  /-- Dem Zusteller wird der Zugang zur Abgabestelle verwehrt (Abs 3). -/
  | zugangVerwehrt
  /-- Der Empfänger verleugnet seine Anwesenheit (Abs 3). -/
  | anwesenheitVerleugnet
  /-- Der Empfänger lässt sich verleugnen (Abs 3). -/
  | sichVerleugnenLassen
  /-- Der Empfänger befolgt eine Ladung zur Behörde nicht, die der Zustellung dienen soll (keine Verweigerung nach
      VwGH 2011/21/0244). -/
  | ladungNichtBefolgt
  deriving DecidableEq, Repr

/-- Was der Zusteller tut (Abs 1 und 2). -/
inductive Vorgang where
  /-- Das Dokument wird an der Abgabestelle zurückgelassen, am genannten Tag. -/
  | zurueckgelassen (tag : Tag)
  /-- Das Dokument wird nach § 17 ohne Verständigung hinterlegt; Beginn der Hinterlegung am genannten Tag. -/
  | hinterlegt (beginn : Tag)
  /-- Weder zurückgelassen noch hinterlegt. -/
  | unterblieben
  deriving DecidableEq, Repr

/-- § 20 Abs 1 ZustG: Verweigern kann nur der Empfänger oder ein Ersatzempfänger im gemeinsamen Haushalt. -/
def Verweigernder.erfasst : Verweigernder → Bool
  | .empfaenger => true
  | .ersatzempfaengerImHaushalt => true
  | .andererErsatzempfaenger => false
  | .dritter => false

/-- § 20 Abs 1 und 3 ZustG: Das Verhalten gilt als Verweigerung der Annahme (Abs 3: Zugang verwehren, Anwesenheit
    verleugnen, sich verleugnen lassen); das Nichtbefolgen einer Ladung gehört nach VwGH 2011/21/0244 nicht dazu. -/
def Verhalten.giltAlsVerweigerung : Verhalten → Bool
  | .annahmeVerweigert => true
  | .zugangVerwehrt => true
  | .anwesenheitVerleugnet => true
  | .sichVerleugnenLassen => true
  | .ladungNichtBefolgt => false

/-- § 20 ZustG: Zustellung nach einer Verweigerung der Annahme. Liegt eine Verweigerung ohne gesetzlichen Grund
    durch eine erfasste Person vor, ist das Dokument zurückzulassen (gilt damit als zugestellt, Abs 2) oder nach
    § 17 ohne Verständigung zu hinterlegen (gilt mit dem ersten Tag der Hinterlegung als zugestellt, § 17 Abs 3
    Satz 3: Anwendung). Unterbleibt beides, treten keine Zustellwirkungen ein (VwGH Ra 2015/11/0079). `nichtZugestellt`
    heißt auch: § 20 greift nicht. -/
def zustellungNachVerweigerung (v : Verweigernder) (h : Verhalten) (gesetzlicherGrund : Bool) (g : Vorgang) :
    Zustellung :=
  if v.erfasst = true ∧ h.giltAlsVerweigerung = true ∧ gesetzlicherGrund = false then
    match g with
    | .zurueckgelassen t => .zugestellt t
    | .hinterlegt b => .zugestellt b
    | .unterblieben => .nichtZugestellt
  else .nichtZugestellt

/-- Befund (§ 20 Abs 2): Ein zurückgelassenes Dokument gilt mit dem Zurücklassen als zugestellt. -/
theorem zurueckgelassen_gilt_sofort (t : Tag) :
    zustellungNachVerweigerung .empfaenger .annahmeVerweigert false (.zurueckgelassen t) = .zugestellt t := by
  simp [zustellungNachVerweigerung, Verweigernder.erfasst, Verhalten.giltAlsVerweigerung]

/-- Befund (Rechtsprechung, VwGH Ra 2015/11/0079): Unterbleibt die Zurücklassung und die Hinterlegung, treten die
    Zustellwirkungen nicht ein. -/
theorem unterbleiben_keine_wirkung (v : Verweigernder) (h : Verhalten) (g : Bool) :
    zustellungNachVerweigerung v h g .unterblieben = .nichtZugestellt := by
  unfold zustellungNachVerweigerung
  split <;> rfl

/-- Befund (§ 20 Abs 1): Mit gesetzlichem Grund für die Verweigerung kommt § 20 nicht zum Zug. -/
theorem gesetzlicher_grund_keine_verweigerung (v : Verweigernder) (h : Verhalten) (g : Vorgang) :
    zustellungNachVerweigerung v h true g = .nichtZugestellt := by
  simp [zustellungNachVerweigerung]

/-- Befund (§ 20 Abs 1): Die Verweigerung durch einen anderen Ersatzempfänger oder eine dritte Person führt nicht
    zur Zustellung nach § 20. -/
theorem dritter_keine_verweigerung (v : Verweigernder) (hv : v.erfasst = false) (h : Verhalten) (gr : Bool)
    (g : Vorgang) : zustellungNachVerweigerung v h gr g = .nichtZugestellt := by
  simp [zustellungNachVerweigerung, hv]

/-- Befund (VwGH 2011/21/0244): Das Nichtbefolgen einer Ladung ist keine Verweigerung der Annahme. -/
theorem ladung_keine_verweigerung (v : Verweigernder) (gr : Bool) (g : Vorgang) :
    zustellungNachVerweigerung v .ladungNichtBefolgt gr g = .nichtZugestellt := by
  simp [zustellungNachVerweigerung, Verhalten.giltAlsVerweigerung]

/-- Befund (§ 20 Abs 3): Zugang verwehren, Anwesenheit verleugnen und sich verleugnen lassen zählen wie die
    Verweigerung der Annahme; alle anderen Eingaben gleich, ist das Ergebnis dasselbe. -/
theorem abs3_verhalten_zaehlen (v : Verweigernder) (gr : Bool) (g : Vorgang) :
    zustellungNachVerweigerung v .zugangVerwehrt gr g = zustellungNachVerweigerung v .annahmeVerweigert gr g ∧
    zustellungNachVerweigerung v .anwesenheitVerleugnet gr g = zustellungNachVerweigerung v .annahmeVerweigert gr g ∧
    zustellungNachVerweigerung v .sichVerleugnenLassen gr g = zustellungNachVerweigerung v .annahmeVerweigert gr g := by
  simp [zustellungNachVerweigerung, Verhalten.giltAlsVerweigerung]

/-- Befund (Spannungen, Anwendung): Bei Hinterlegung nach § 20 gilt die Zustellung am Beginn der Hinterlegung, gleich
    wie bei einer ordnungsgemäßen Hinterlegung nach § 17 Abs 3 Satz 3 (`zustellungHinterlegung` mit Verständigung). -/
theorem verweigerung_hinterlegung_wie_17 (k : Kalender) (b : Tag) :
    zustellungNachVerweigerung .empfaenger .annahmeVerweigert false (.hinterlegt b) =
      zustellungHinterlegung k { beginn := b, rueckkehr := .keine } := by
  simp [zustellungNachVerweigerung, Verweigernder.erfasst, Verhalten.giltAlsVerweigerung, zustellungHinterlegung]

/-- Befund (Rechtsprechung, VwGH 2001/02/0078, im Gegensatz zu `hinterlegung_ohne_verstaendigung_wirkungslos`): Bei der
    Hinterlegung nach § 20 ist die Verständigung nicht erforderlich: Die Hinterlegung nach § 17 ohne Verständigung
    ist wirkungslos, die nach § 20 am selben Tag wirksam. -/
theorem ohne_verstaendigung_unterschied (k : Kalender) (b : Tag) :
    zustellungHinterlegung k { beginn := b, verstaendigungOk := false, rueckkehr := .keine } = .nichtZugestellt ∧
    zustellungNachVerweigerung .empfaenger .annahmeVerweigert false (.hinterlegt b) = .zugestellt b := by
  refine ⟨?_, ?_⟩
  · exact hinterlegung_ohne_verstaendigung_wirkungslos k _ rfl
  · simp [zustellungNachVerweigerung, Verweigernder.erfasst, Verhalten.giltAlsVerweigerung]

/-- Beispiele (alle Ausgänge): Der Empfänger verweigert am Montag 7. Dezember 2026 die Annahme: Zurücklassen am
    7. Dezember, Hinterlegung ab 7. Dezember, Unterbleiben beider; die Mitbewohnerin im Haushalt zählt wie der
    Empfänger, die Arbeitnehmerin nicht; ein gesetzlicher Grund (zum Beispiel ein offenbar nicht an ihn gerichtetes
    Dokument, hier als Eingabe `true`) nimmt der Verweigerung die Wirkung; wer die Anwesenheit verleugnet, steht
    gleich. -/
theorem verweigerung_beispiele :
    let t := tagNr 2026 12 7
    zustellungNachVerweigerung .empfaenger .annahmeVerweigert false (.zurueckgelassen t) = .zugestellt t ∧
    zustellungNachVerweigerung .empfaenger .annahmeVerweigert false (.hinterlegt t) = .zugestellt t ∧
    zustellungNachVerweigerung .empfaenger .annahmeVerweigert false .unterblieben = .nichtZugestellt ∧
    zustellungNachVerweigerung .ersatzempfaengerImHaushalt .annahmeVerweigert false (.zurueckgelassen t) = .zugestellt t ∧
    zustellungNachVerweigerung .andererErsatzempfaenger .annahmeVerweigert false (.zurueckgelassen t) = .nichtZugestellt ∧
    zustellungNachVerweigerung .empfaenger .annahmeVerweigert true (.zurueckgelassen t) = .nichtZugestellt ∧
    zustellungNachVerweigerung .empfaenger .anwesenheitVerleugnet false (.zurueckgelassen t) = .zugestellt t ∧
    zustellungNachVerweigerung .empfaenger .ladungNichtBefolgt false (.zurueckgelassen t) = .nichtZugestellt := by
  decide

/-! ## Hinterlegung ohne Zustellversuch (§ 23 ZustG) -/

/-- § 23 ZustG: Hat die Behörde auf Grund einer gesetzlichen Vorschrift angeordnet, dass ohne vorhergehenden
    Zustellversuch zu hinterlegen ist (`angeordnet`), gilt das Dokument mit dem ersten Tag der Hinterlegung als
    zugestellt (Abs 4); die Verständigung (Abs 3) ist nur „soweit zweckmäßig“ vorgesehen und keine Voraussetzung.
    Ohne Anordnung greift § 23 nicht (VwGH 2011/21/0244: keine Analogie); `nichtZugestellt` heißt: die Regel greift nicht. -/
def zustellungOhneVersuch (angeordnet : Bool) (beginn : Tag) : Zustellung :=
  if angeordnet = true then .zugestellt beginn else .nichtZugestellt

/-- Befund (§ 23 Abs 4): Das Dokument gilt mit dem ersten Tag der Hinterlegung als zugestellt. -/
theorem ohne_versuch_zugestellt_am_ersten_tag (b : Tag) : zustellungOhneVersuch true b = .zugestellt b := by
  simp [zustellungOhneVersuch]

/-- Befund (§ 23 Abs 1, VwGH 2011/21/0244): Ohne Anordnung auf Grund einer gesetzlichen Vorschrift wirkt die
    Hinterlegung nach § 23 nicht. -/
theorem ohne_anordnung_nie (b : Tag) : zustellungOhneVersuch false b = .nichtZugestellt := by
  simp [zustellungOhneVersuch]

/-- Befund (§ 23 Abs 3 und 4 gegen § 17 Abs 2 und 3): Fehlt die schriftliche Verständigung, ist die Hinterlegung
    nach § 17 wirkungslos (VwGH Ra 2026/19/0315), die Hinterlegung nach § 23 aber wirksam. -/
theorem ohne_verstaendigung_unterschied_23 (k : Kalender) (b : Tag) :
    zustellungHinterlegung k { beginn := b, verstaendigungOk := false, rueckkehr := .keine } = .nichtZugestellt ∧
    zustellungOhneVersuch true b = .zugestellt b := by
  refine ⟨hinterlegung_ohne_verstaendigung_wirkungslos k _ rfl, rfl⟩

/-! ## Zustellung am Ort des Antreffens (§ 24a ZustG) -/

/-- § 24a ZustG: Dem Empfänger kann an jedem Ort zugestellt werden, an dem er angetroffen wird, wenn er zur Annahme
    bereit ist (Z 1) oder über keine inländische Abgabestelle verfügt (Z 2). -/
def ortDesAntreffens (annahmebereit inlaendischeAbgabestelle : Bool) : Bool :=
  annahmebereit || !inlaendischeAbgabestelle

/-- Befund (§ 24a): Zulässig genau dann, wenn der Empfänger annahmebereit ist oder keine inländische Abgabestelle
    hat; mit Abgabestelle und ohne Bereitschaft nicht. -/
theorem ort_antreffen_gdw (a i : Bool) :
    ortDesAntreffens a i = true ↔ (a = true ∨ i = false) := by
  cases a <;> cases i <;> simp [ortDesAntreffens]

/-- § 24a ZustG mit VwGH Ra 2019/19/0199: Die Zustellung am Ort des Antreffens wirkt, wenn sie nach § 24a zulässig
    ist, am Tag des Antreffens und der Ausfolgung (Anwendung); sonst greift die Regel nicht. -/
def zustellungAmOrt (annahmebereit inlaendischeAbgabestelle : Bool) (tag : Tag) : Zustellung :=
  if ortDesAntreffens annahmebereit inlaendischeAbgabestelle = true then .zugestellt tag else .nichtZugestellt

/-- Beispiele (alle Ausgänge): Wer annahmebereit ist oder keine inländische Abgabestelle hat, dem wird am Ort des
    Antreffens zugestellt. Hat er eine Abgabestelle und ist nicht bereit, nicht. Das hinterlegte Dokument (Abholfrist
    ab 18. Dezember 2026) wird dem bereiten Empfänger am 16. Dezember ausgefolgt: zugestellt am 16. Dezember, vor dem
    Beginn der Abholfrist (VwGH Ra 2019/19/0199). -/
theorem ort_antreffen_beispiele :
    zustellungAmOrt true true (tagNr 2026 12 16) = .zugestellt (tagNr 2026 12 16) ∧
    zustellungAmOrt false false (tagNr 2026 12 16) = .zugestellt (tagNr 2026 12 16) ∧
    zustellungAmOrt true false (tagNr 2026 12 16) = .zugestellt (tagNr 2026 12 16) ∧
    zustellungAmOrt false true (tagNr 2026 12 16) = .nichtZugestellt := by
  decide

/-- Der Vergleich mit der Abholfrist: Die Ausfolgung am 16. Dezember liegt vor dem ersten Tag der Abholfrist
    (18. Dezember). -/
theorem ausfolgung_vor_abholfrist_beispiel :
    (tagNr 2026 12 16 < tagNr 2026 12 18) ∧
    zustellungAmOrt true true (tagNr 2026 12 16) = .zugestellt (tagNr 2026 12 16) := by
  decide

end AustrianLawLean.ZustG.Sonderzustellung
