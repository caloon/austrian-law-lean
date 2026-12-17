import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Zahlungsverzug
import AustrianLawLean.ABGB.Verzugszinsen

/-!
# Entschädigung für Betreibungskosten, grob nachteilige Bestimmungen und Verbandsklage (§§ 458 bis 460 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 458 (`NOR40148646`), § 459 (`NOR40148647`), § 460 (`NOR40148648`).

Viertes Buch, Achter Abschnitt „Zahlungsverzug“ (Fortsetzung von `Zahlungsverzug`). Modelliert ist der Pauschalbetrag von 40 Euro für Betreibungskosten bei verzögerter Zahlung einer Geldforderung (§ 458 Satz 1) und der Ersatz der darüber hinausgehenden Betreibungskosten nach § 1333 Abs 2 ABGB, für den das Modul `ABGB.Verzugszinsen` wiederverwendet wird (§ 458 Satz 2); die Nichtigkeit grob nachteiliger Vertragsbestimmungen über Zahlungstermin, Zahlungsfrist, Verzugszinssatz und Entschädigung für Betreibungskosten und die fehlende Rechtswirkung entsprechender Geschäftspraktiken mit den Regeln für die Beurteilung (§ 459: Abwägungskriterien, Zahlungsfrist bis zu 60 Tagen, Ausschluss der Verzugszinsen, Ausschluss der Entschädigung) und die Unterlassungsklage von Vereinigungen und Kammern mit dem Wegfall der Gefahr nach Abmahnung und Unterlassungserklärung (§ 460). Die Verweise auf §§ 24, 25 Abs 3 bis 7 und 26 UWG 1984 (§ 460 Abs 1 Satz 3) und auf § 1336 ABGB (Konventionalstrafe, § 460 Abs 2) sind nicht nachgebildet. Wo der Text zu einem Fall schweigt, ist das Ergebnis `offen`, nie `nein`, es sei denn, eine notwendige Bedingung fehlt feststehend; „grob nachteilig“, „sachlich gerechtfertigt“, „angemessen“ und „berührt“ sind Wertungen als Eingabe.

Zitate:
* **§ 458 UGB:**
  * § 458 Satz 1: „Bei der Verzögerung der Zahlung von Geldforderungen ist der Gläubiger berechtigt, als Entschädigung für etwaige Betreibungskosten vom Schuldner einen Pauschalbetrag von 40 Euro zu fordern.“
  * § 458 Satz 2: „Für den Ersatz von Betreibungskosten, die diesen Pauschalbetrag übersteigen, ist § 1333 Abs. 2 ABGB anzuwenden.“
* **§ 459 UGB:**
  * § 459 Abs 1 Satz 1: „Eine Vertragsbestimmung über den Zahlungstermin, die Zahlungsfrist, den Verzugszinssatz oder die Entschädigung für Betreibungskosten ist nichtig, wenn sie für den Gläubiger grob nachteilig ist.“
  * § 459 Abs 1 Satz 2: „Ebenso wenig können aus einer diese Fragen betreffenden Geschäftspraktik rechtliche Wirkungen abgeleitet werden, wenn sie für den Gläubiger grob nachteilig ist.“
  * § 459 Abs 2 Satz 1: „Für die Beurteilung der groben Nachteiligkeit einer Vertragsbestimmung oder Geschäftspraktik ist insbesondere zu berücksichtigen, inwieweit diese von der Übung des redlichen Verkehrs abweicht, ob es einen sachlichen Grund für diese Abweichung gibt und um welche Vertragsleistung es sich handelt.“
  * § 459 Abs 2 Satz 2: „Bei einer zu Lasten des Gläubigers vereinbarten Vertragsbestimmung über eine von § 456 abweichende Höhe der Verzugszinsen oder über eine von § 458 erster Satz abweichende Höhe des pauschalen Entschädigungsbetrags ist auch zu berücksichtigen, ob es einen sachlichen Grund für diese Abweichung gibt.“
  * § 459 Abs 3: „Die Vereinbarung einer Zahlungsfrist von bis zu 60 Tagen ist keinesfalls grob nachteilig.“
  * § 459 Abs 4: „Der Ausschluss von Verzugszinsen ist jedenfalls grob nachteilig.“
  * § 459 Abs 5: „Der Ausschluss der Entschädigung für Betreibungskosten nach § 458 gilt als grob nachteilig, sofern er nicht ausnahmsweise nach den Umständen des jeweiligen Rechtsgeschäfts sachlich gerechtfertigt ist.“
* **§ 460 UGB:**
  * § 460 Abs 1 Satz 1: „Ein Unternehmer, der im geschäftlichen Verkehr ohne sachliche Rechtfertigung grob nachteilige Vertragsbestimmungen im Sinn des § 459 verwendet oder grob nachteilige Geschäftspraktiken in diesem Sinn ausübt, kann von Vereinigungen zur Förderung wirtschaftlicher Interessen von Unternehmern auf Unterlassung geklagt werden, soweit diese Vereinigungen Interessen vertreten, die durch die Handlung berührt werden.“
  * § 460 Abs 1 Satz 2: „Der Unterlassungsanspruch kann auch von der Wirtschaftskammer Österreich und der Präsidentenkonferenz der Landwirtschaftskammern Österreichs geltend gemacht werden.“
  * § 460 Abs 1 Satz 3: „Die §§ 24, 25 Abs. 3 bis 7 und 26 UWG 1984 sind sinngemäß anzuwenden.“
  * § 460 Abs 2: „Die Gefahr einer Verwendung derartiger Vertragsbestimmungen oder einer Ausübung derartiger Geschäftspraktiken besteht nicht mehr, wenn der Unternehmer nach Abmahnung durch eine nach Abs. 1 klagebefugte Vereinigung binnen angemessener Frist eine mit angemessener Konventionalstrafe (§ 1336 ABGB) besicherte Unterlassungserklärung abgibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 458 (0 Treffer), § 459 (0 Treffer), § 460 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu §§ 458 bis 460 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §458“ bis „UGB §460“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft). Die Rechtssätze zu § 1333 Abs 2 ABGB (Betreibungskosten, Pauschalen von 20 bis 60 EUR in Klauseln) stehen im Modul `ABGB.Verzugszinsen`; sie betreffen eine Klausel zwischen anderen Parteien und werden hier nicht auf § 458 übertragen.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 458 Satz 1 nennt den Pauschalbetrag „als Entschädigung für etwaige Betreibungskosten“. Ob der Anspruch auch besteht, wenn tatsächlich keine Betreibungskosten entstanden sind („etwaige“), sagt der Text nicht ausdrücklich: Das Modell führt die Frage als Eingabe (Wertung, Voreinstellung `offen`); sind Kosten entstanden, besteht der Anspruch nach beiden Lesarten. Ob die Pauschale auf weitere Kosten angerechnet wird, regelt Satz 2.
* § 458 Satz 2 sagt „Für den Ersatz von Betreibungskosten, die diesen Pauschalbetrag übersteigen, ist § 1333 Abs. 2 ABGB anzuwenden“. § 1333 Abs 2 ABGB verlangt, dass die Kosten ‚in einem angemessenen Verhältnis zur betriebenen Forderung stehen‘; ob dieses Verhältnis an den gesamten Betreibungskosten oder nur an den übersteigenden zu messen ist, sagt der Text nicht. Das Modell nimmt den angemessenen Teil der übersteigenden Kosten als Eingabe; die Lesarten zum Verschulden („verschuldet“ im Wortlaut gegen die engere Fassung eines Rechtssatzes) stehen in `ABGB.Verzugszinsen` und werden als Eingabe weitergereicht.
* § 459 Abs 1 Satz 1 sagt „nichtig, wenn sie für den Gläubiger grob nachteilig ist“: eine hinreichende Bedingung. Ist die Bestimmung nicht grob nachteilig, folgt aus § 459 Abs 1 nicht, dass sie wirksam ist (andere Nichtigkeitsgründe bleiben unberührt); das Modell sagt dann `nein` zur Nichtigkeit nach § 459 (nur dazu), bei offener grober Nachteiligkeit `offen`. Was Satz 2 mit „Ebenso wenig können … rechtliche Wirkungen abgeleitet werden“ für Geschäftspraktiken meint (Unwirksamkeit, Unbeachtlichkeit), sagt der Text nicht genauer; das Modell führt dieselbe Bedingung wie in Satz 1.
* § 459 Abs 2 Satz 1 nennt Gesichtspunkte „insbesondere“ (Abweichung von der Übung des redlichen Verkehrs, sachlicher Grund, Vertragsleistung); die Aufzählung ist nicht abschließend, und der Text nennt weder Gewichte noch eine Rechenregel. Das Modell gibt die Abwägung als Eingabe (Wertung) und zählt nur die zu berücksichtigenden Gesichtspunkte. Satz 2 nennt für Abweichungen bei der Höhe der Verzugszinsen und des Pauschalbetrags „auch“ den sachlichen Grund, der schon in Satz 1 steht: Satz 2 fügt der Liste im Modell keinen Gesichtspunkt hinzu (`satz2_fuegt_nichts_hinzu`); was „auch“ dann bedeutet (Hervorhebung, besonderes Gewicht), sagt der Text nicht.
* § 459 Abs 3 sagt „Die Vereinbarung einer Zahlungsfrist von bis zu 60 Tagen ist keinesfalls grob nachteilig“: Eine Frist von höchstens 60 Tagen ist feststehend nicht grob nachteilig; für längere Fristen sagt Abs 3 nichts (`offen`, nicht `ja`). Wovon die Frist läuft (Empfang der Rechnung, Leistung), sagt der Text nicht; das Modell nimmt die Dauer in Tagen als Eingabe.
* § 459 Abs 4 sagt „Der Ausschluss von Verzugszinsen ist jedenfalls grob nachteilig“: feststehend grob nachteilig. Ob eine Herabsetzung auf einen geringeren, aber positiven Satz ein „Ausschluss“ ist, sagt der Text nicht; das Modell rechnet nur den vollständigen Ausschluss.
* § 459 Abs 5 sagt „gilt als grob nachteilig, sofern er nicht ausnahmsweise nach den Umständen des jeweiligen Rechtsgeschäfts sachlich gerechtfertigt ist“: Eine Vermutung mit Ausnahme. Fehlt die sachliche Rechtfertigung feststehend, ist der Ausschluss grob nachteilig (`ja`); ist er gerechtfertigt, greift die Regel nicht und es entscheidet die Abwägung nach Abs 1 und 2; ist es offen, bleibt es `offen`, soweit nicht schon die Abwägung `ja` ergibt.
* § 460 Abs 1 Satz 1 sagt, die Vereinigungen können klagen, „soweit diese Vereinigungen Interessen vertreten, die durch die Handlung berührt werden“. Satz 2 sagt, der Unterlassungsanspruch könne auch von der Wirtschaftskammer Österreich und der Präsidentenkonferenz der Landwirtschaftskammern Österreichs geltend gemacht werden; ob für sie dieselbe Einschränkung gilt, sagt der Text nicht ausdrücklich (die Einschränkung steht in Satz 1 an die „Vereinigungen“ geknüpft). Das Modell wendet sie nur auf die Vereinigungen nach Satz 1 an (Lesart nach dem Satzbau; `kammer_ohne_interessenpruefung`) und weist das aus.
* § 460 Abs 2 sagt „Die Gefahr … besteht nicht mehr, wenn“: eine hinreichende Bedingung für den Wegfall der Gefahr. Sind die Bedingungen nicht alle erfüllt, folgt nicht, dass die Gefahr besteht (`offen`). „binnen angemessener Frist“ und „angemessener Konventionalstrafe“ sind Wertungen; ob auch eine nicht „besicherte“ Erklärung genügen kann, sagt der Text nicht.

## Befunde

* **Pauschale (`pauschale_beispiele`, `pauschale_gdw`, `etwaige_kosten_spannung`):** Bei verzögerter Zahlung einer Geldforderung zwischen Unternehmern (oder mit einer juristischen Person des öffentlichen Rechts) besteht der Anspruch auf 40 Euro (4 000 Cent); bei fehlenden tatsächlichen Kosten hängt er von der Lesart zu „etwaige“ ab.
* **Übersteigende Kosten (`uebersteigend_beispiele`, `uebersteigend_nie_ueber_kosten`):** Die über 40 Euro hinausgehenden Kosten sind nach § 1333 Abs 2 ABGB zu ersetzen (Verschulden, notwendig und zweckentsprechend, angemessenes Verhältnis); der Ersatz übersteigt nie die übersteigenden Kosten und nie den angemessenen Teil.
* **Nichtigkeit (`nichtig_beispiele`, `satz2_wie_satz1`):** Eine grob nachteilige Bestimmung über Zahlungsfrist, Verzugszinssatz oder Entschädigung für Betreibungskosten ist nichtig; eine Geschäftspraktik hat dann keine Rechtswirkung (Satz 2 gleich Satz 1).
* **Regeln zur groben Nachteiligkeit (`frist_60_grenze`, `ausschluss_zinsen_ja`, `ausschluss_entschaedigung_beispiele`, `grob_nachteilig_beispiele`):** Eine Frist bis 60 Tage ist keinesfalls grob nachteilig (60 Tage ja, 61 Tage offen), der Ausschluss der Verzugszinsen immer, der Ausschluss der Entschädigung, sofern nicht sachlich gerechtfertigt.
* **Gesichtspunkte (`satz2_fuegt_nichts_hinzu`, `kriterien_beispiele`):** Die Abwägung nennt drei Gesichtspunkte; Satz 2 fügt keinen neuen hinzu.
* **Unterlassungsklage (`klagebefugt_beispiele`, `kammer_ohne_interessenpruefung`, `anspruch_beispiele`):** Klagebefugt sind Vereinigungen, deren Interessen berührt sind, und die beiden Kammern ohne diese Prüfung; Voraussetzung ist die Verwendung grob nachteiliger Bestimmungen ohne sachliche Rechtfertigung im geschäftlichen Verkehr.
* **Wegfall der Gefahr (`gefahr_gdw`, `gefahr_beispiele`):** Die Gefahr fällt weg, wenn nach Abmahnung durch eine klagebefugte Vereinigung binnen angemessener Frist eine mit angemessener Konventionalstrafe besicherte Unterlassungserklärung abgegeben wird; sonst sagt § 460 Abs 2 nichts.

**Annahmen:**
* Beträge in ganzen Cent; der Pauschalbetrag ist die im Text genannte Zahl (40 Euro). Wer Gläubiger und Schuldner ist, welche Vereinigung klagt und ob eine Bestimmung zu einem der genannten Gegenstände gehört, bestimmt der Aufrufer.
* Die Rechtsfolge „nichtig“ gilt für die Bestimmung, soweit sie grob nachteilig ist (der Text sagt nicht, ob Teilnichtigkeit eintritt; das Modell rechnet die Bestimmung als Ganzes).

## Nicht modelliert

* Die Verweise auf §§ 24, 25 Abs 3 bis 7 und 26 UWG 1984 (Unterlassungsanspruch, Verfahren, Urteilsveröffentlichung) und auf § 1336 ABGB (Konventionalstrafe), das Gewicht der einzelnen Abwägungsgesichtspunkte, der Begriff der „Geschäftspraktik“, Teilnichtigkeit und die Verteilung der Beweislast.

* @nicht-modelliert p460/abs1/satz3: Verweis auf §§ 24, 25 Abs 3 bis 7 und 26 UWG 1984 (Unterlassungsanspruch und Verfahren): Das Zielgesetz hat eigene Voraussetzungen und Rechtsfolgen (UWG 1984), die dieses Paket nicht abfragt und nicht liest; „sinngemäß“ lässt offen, was von ihnen für die Verbandsklage nach § 460 gilt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 458 bis 460 UGB (Pauschale von 40 Euro, übersteigende Betreibungskosten nach § 1333 Abs 2 ABGB, grob nachteilige Bestimmungen mit Frist bis 60 Tage, Verbandsklage und Wegfall der Gefahr) | `pauschale_beispiele`, `uebersteigend_beispiele`, `frist_60_grenze`, `ausschluss_zinsen_ja`, `ausschluss_entschaedigung_beispiele`, `satz2_fuegt_nichts_hinzu`, `kammer_ohne_interessenpruefung`, `gefahr_gdw`

namespace AustrianLawLean.UGB.EntschaedigungBetreibungskosten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Zahlungsverzug (Partei abschnittGilt)
open AustrianLawLean.ABGB.Verzugszinsen (LesartVerschulden betreibungskosten betreibungskostenErsatzCent)
open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)

/-! ## § 458: Pauschale und übersteigende Kosten -/

/-- Der Pauschalbetrag in Cent: 40 Euro (§ 458 Satz 1). -/
def pauschaleCent : Nat := 4000

/-- § 458 Satz 1: Bei der Verzögerung der Zahlung von Geldforderungen ist der Gläubiger berechtigt, als Entschädigung für etwaige Betreibungskosten den Pauschalbetrag zu fordern. Der Anspruch besteht (`ja`), wenn der Abschnitt gilt (§ 455), eine Geldforderung verzögert bezahlt wird und, nach der Lesart zu „etwaige“, tatsächliche Kosten entstanden sind oder nicht vorausgesetzt werden; ist die Lesart offen und keine Kosten entstanden, ist es `offen`.
    @key p458/t1/satz1 -/
def pauschaleAnspruch (a b : Partei) (geldforderung : Bool) (verzoegerung : Wertung) (tatsaechlicheKostenCent : Nat)
    (tatsaechlicheKostenVorausgesetzt : Wertung := .offen) : Wertung :=
  Wertung.und (abschnittGilt a b)
    (Wertung.und (Wertung.ofBool geldforderung)
      (Wertung.und verzoegerung (if 0 < tatsaechlicheKostenCent then .ja else Wertung.nicht tatsaechlicheKostenVorausgesetzt)))

/-- Der Betrag der Pauschale in Cent: 4 000 bei bestehendem, 0 bei feststehend nicht bestehendem Anspruch, `none`, solange es offen ist.
    @key p458/t1/satz1 -/
def pauschaleBetragCent (anspruch : Wertung) : Option Nat :=
  match anspruch with
  | .ja => some pauschaleCent
  | .nein => some 0
  | .offen => none

/-- **Befund (§ 458 Satz 1):** Die Pauschale besteht genau, wenn alle Voraussetzungen erfüllt sind. -/
theorem pauschale_gdw (a b : Partei) (g : Bool) (v : Wertung) (k : Nat) (l : Wertung) (h : 0 < k) :
    pauschaleAnspruch a b g v k l = .ja ↔ abschnittGilt a b = .ja ∧ g = true ∧ v = .ja := by
  unfold pauschaleAnspruch
  cases hs : abschnittGilt a b <;> cases g <;> cases v <;> simp [Wertung.und, Wertung.ofBool, h]

/-- Beispiele: zwischen Unternehmern bei Verzögerung einer Geldforderung 40 Euro; keine Geldforderung oder keine Verzögerung: `nein`; ein Verbraucher: offen; mit Kosten gilt die Pauschale bei jeder Lesart; ohne tatsächliche Kosten hängt sie von der Lesart ab. -/
theorem pauschale_beispiele :
    pauschaleBetragCent (pauschaleAnspruch .unternehmer .unternehmer true .ja 1) = some 4000 ∧
    pauschaleBetragCent (pauschaleAnspruch .unternehmer .unternehmer false .ja 1) = some 0 ∧
    pauschaleBetragCent (pauschaleAnspruch .unternehmer .unternehmer true .nein 1) = some 0 ∧
    pauschaleBetragCent (pauschaleAnspruch .unternehmer .andere true .ja 1) = none ∧
    pauschaleBetragCent (pauschaleAnspruch .unternehmer .juristischePersonOeffentlichenRechts true .ja 1) = some 4000 ∧
    pauschaleBetragCent (pauschaleAnspruch .unternehmer .unternehmer true .offen 1) = none := by decide

/-- **Befund (Wortlautfrage „etwaige“):** Ohne tatsächliche Betreibungskosten besteht die Pauschale, wenn sie nicht vorausgesetzt werden, nicht, wenn sie vorausgesetzt werden; ist die Lesart offen, ist es offen; mit tatsächlichen Kosten besteht sie bei jeder Lesart. -/
theorem etwaige_kosten_spannung :
    pauschaleAnspruch .unternehmer .unternehmer true .ja 0 .nein = .ja ∧ pauschaleAnspruch .unternehmer .unternehmer true .ja 0 .ja = .nein ∧
    pauschaleAnspruch .unternehmer .unternehmer true .ja 0 .offen = .offen ∧
    pauschaleAnspruch .unternehmer .unternehmer true .ja 1 .nein = .ja ∧ pauschaleAnspruch .unternehmer .unternehmer true .ja 1 .ja = .ja ∧
    pauschaleAnspruch .unternehmer .unternehmer true .ja 1 .offen = .ja := by decide

/-- § 458 Satz 2: Für den Ersatz von Betreibungskosten, die den Pauschalbetrag übersteigen, ist § 1333 Abs 2 ABGB anzuwenden: Die übersteigenden Kosten sind die Kosten abzüglich der Pauschale (nie unter null).
    @key p458/t1/satz2 -/
def uebersteigendeKostenCent (kostenCent : Nat) : Nat := kostenCent - pauschaleCent

/-- § 458 Satz 2 mit § 1333 Abs 2 ABGB (`ABGB.Verzugszinsen.betreibungskosten`): Der Ersatz der übersteigenden Kosten in Cent: bei Vorliegen der Voraussetzungen (Verschulden nach der Lesart, Schaden erwachsen, notwendig und zweckentsprechend, angemessenes Verhältnis) höchstens die übersteigenden Kosten und der angemessene Teil; `some 0`, wenn eine Voraussetzung feststehend fehlt; `none`, solange es offen ist.
    @key p458/t1/satz2 -/
def uebersteigenderErsatzCent (l : LesartVerschulden) (g : Verschuldensgrad) (erwachsen : Bool) (notwendigZweckentsprechend angemessen : Wertung)
    (kostenCent angemessenerTeilDerUebersteigendenCent : Nat) : Option Nat :=
  match betreibungskosten l g erwachsen notwendigZweckentsprechend angemessen with
  | .ja => some (betreibungskostenErsatzCent (uebersteigendeKostenCent kostenCent) angemessenerTeilDerUebersteigendenCent)
  | .nein => some 0
  | .offen => none

/-- **Befund (§ 458 Satz 2):** Der Ersatz der übersteigenden Kosten übersteigt weder diese Kosten noch den angemessenen Teil. -/
theorem uebersteigend_nie_ueber_kosten (l : LesartVerschulden) (g : Verschuldensgrad) (e : Bool) (nz a : Wertung) (k t r : Nat)
    (h : uebersteigenderErsatzCent l g e nz a k t = some r) : r ≤ uebersteigendeKostenCent k ∧ (r ≤ t ∨ r = 0) := by
  unfold uebersteigenderErsatzCent at h
  split at h
  · simp only [Option.some.injEq] at h
    subst h
    exact ⟨Nat.min_le_left _ _, Or.inl (Nat.min_le_right _ _)⟩
  · simp only [Option.some.injEq] at h
    subst h
    exact ⟨Nat.zero_le _, Or.inr rfl⟩
  · cases h

/-- Beispiele (Grenzfälle): Kosten bis zu 40 Euro übersteigen nichts (4 000 Cent: 0; 4 001: 1); bei Vorsatz und bejahten Wertungen: 6 000 Cent Kosten, davon 2 000 übersteigend, angemessen 1 500: 1 500; ohne Schaden oder bei verneinter Notwendigkeit `some 0`; offene Wertung `none`. -/
theorem uebersteigend_beispiele :
    uebersteigendeKostenCent 4000 = 0 ∧ uebersteigendeKostenCent 4001 = 1 ∧ uebersteigendeKostenCent 0 = 0 ∧
    uebersteigenderErsatzCent .wortlaut .vorsatz true .ja .ja 6000 1500 = some 1500 ∧
    uebersteigenderErsatzCent .wortlaut .vorsatz true .ja .ja 6000 3000 = some 2000 ∧
    uebersteigenderErsatzCent .wortlaut .vorsatz true .ja .ja 4000 1500 = some 0 ∧
    uebersteigenderErsatzCent .wortlaut .vorsatz false .ja .ja 6000 1500 = some 0 ∧
    uebersteigenderErsatzCent .wortlaut .vorsatz true .nein .ja 6000 1500 = some 0 ∧
    uebersteigenderErsatzCent .wortlaut .vorsatz true .offen .ja 6000 1500 = none ∧
    uebersteigenderErsatzCent .wortlaut .leicht true .ja .ja 6000 1500 = some 1500 ∧
    uebersteigenderErsatzCent .rechtssatz .leicht true .ja .ja 6000 1500 = some 0 := by decide

/-! ## § 459: Grob nachteilige Vertragsbestimmungen -/

/-- Die Bestimmung oder Geschäftspraktik, die geprüft wird (§ 459 Abs 1): über den Zahlungstermin, die Zahlungsfrist (mit der Dauer in Tagen), den Verzugszinssatz (`ausgeschlossen`: die Verzugszinsen sind ganz ausgeschlossen) oder die Entschädigung für Betreibungskosten (`ausgeschlossen`: ganz ausgeschlossen; `sachlichGerechtfertigt`: Wertung zur Ausnahme des Abs 5), oder eine andere Bestimmung, die Abs 1 nicht nennt. -/
inductive Bestimmung where
  | zahlungstermin
  | zahlungsfrist (tage : Nat)
  | verzugszinssatz (ausgeschlossen : Bool)
  | betreibungskostenEntschaedigung (ausgeschlossen : Bool) (sachlichGerechtfertigt : Wertung)
  | andere
  deriving DecidableEq, Repr

/-- Die höchste Zahlungsfrist in Tagen, die „keinesfalls grob nachteilig“ ist (§ 459 Abs 3). -/
def keinesfallsGrobNachteiligBisTage : Nat := 60

/-- § 459 Abs 3: Die Vereinbarung einer Zahlungsfrist von bis zu 60 Tagen ist keinesfalls grob nachteilig (`nein`); für längere Fristen sagt Abs 3 nichts (`offen`).
    @key p459/abs3 -/
def zahlungsfristNachAbs3 (tage : Nat) : Wertung := if tage ≤ keinesfallsGrobNachteiligBisTage then .nein else .offen

/-- § 459 Abs 4: Der Ausschluss von Verzugszinsen ist jedenfalls grob nachteilig (`ja`); sonst sagt Abs 4 nichts (`offen`).
    @key p459/abs4 -/
def zinsenAusschlussNachAbs4 (ausgeschlossen : Bool) : Wertung := if ausgeschlossen then .ja else .offen

/-- § 459 Abs 5: Der Ausschluss der Entschädigung für Betreibungskosten gilt als grob nachteilig, sofern er nicht ausnahmsweise nach den Umständen sachlich gerechtfertigt ist: Ist er ausgeschlossen und nicht gerechtfertigt, `ja`; ist er gerechtfertigt, greift die Regel nicht (`nein` zur Regel, das Ergebnis bestimmt dann die Abwägung nach Abs 1 und 2); ist die Rechtfertigung offen, ist es offen; ohne Ausschluss sagt Abs 5 nichts (`offen`).
    @key p459/abs5 -/
def entschaedigungAusschlussNachAbs5 (ausgeschlossen : Bool) (sachlichGerechtfertigt : Wertung) : Wertung :=
  if ausgeschlossen then Wertung.nicht sachlichGerechtfertigt else .offen

/-- § 459 Abs 1 bis 5: Ist die Bestimmung für den Gläubiger grob nachteilig? Die Sonderregeln der Abs 3 bis 5 gehen vor (Frist bis 60 Tage `nein`, Ausschluss der Verzugszinsen `ja`, Ausschluss der Entschädigung `ja`, wenn nicht gerechtfertigt); sonst und neben ihnen entscheidet die Abwägung nach Abs 2 (Eingabe, Voreinstellung `offen`). Für Bestimmungen, die Abs 1 nicht nennt, sagt § 459 nichts (`offen`).
    @key p459/abs3, p459/abs4, p459/abs5 -/
def grobNachteilig (b : Bestimmung) (abwaegung : Wertung := .offen) : Wertung :=
  match b with
  | .zahlungstermin => abwaegung
  | .zahlungsfrist tage => if tage ≤ keinesfallsGrobNachteiligBisTage then zahlungsfristNachAbs3 tage else abwaegung
  | .verzugszinssatz ausgeschlossen => if ausgeschlossen then zinsenAusschlussNachAbs4 true else abwaegung
  | .betreibungskostenEntschaedigung ausgeschlossen g =>
      if ausgeschlossen then Wertung.oder (entschaedigungAusschlussNachAbs5 true g) abwaegung else abwaegung
  | .andere => .offen

/-- § 459 Abs 1 Satz 1: Eine Vertragsbestimmung über den Zahlungstermin, die Zahlungsfrist, den Verzugszinssatz oder die Entschädigung für Betreibungskosten ist nichtig, wenn sie für den Gläubiger grob nachteilig ist: `ja` bei feststehender grober Nachteiligkeit; `nein` heißt nur, dass § 459 Abs 1 nicht zur Nichtigkeit führt (andere Nichtigkeitsgründe sind nicht geprüft); `offen`, solange die grobe Nachteiligkeit offen ist.
    @key p459/abs1/satz1 -/
def nichtigNachAbs1 (b : Bestimmung) (abwaegung : Wertung := .offen) : Wertung := grobNachteilig b abwaegung

/-- § 459 Abs 1 Satz 2: Ebenso wenig können aus einer diese Fragen betreffenden Geschäftspraktik rechtliche Wirkungen abgeleitet werden, wenn sie für den Gläubiger grob nachteilig ist: `ja` heißt, die Geschäftspraktik hat keine rechtliche Wirkung.
    @key p459/abs1/satz2 -/
def geschaeftspraktikOhneWirkung (b : Bestimmung) (abwaegung : Wertung := .offen) : Wertung := grobNachteilig b abwaegung

/-- **Befund (§ 459 Abs 1 Satz 2):** Für die Geschäftspraktik gilt dieselbe Bedingung wie für die Vertragsbestimmung („Ebenso“). -/
theorem satz2_wie_satz1 (b : Bestimmung) (w : Wertung) : geschaeftspraktikOhneWirkung b w = nichtigNachAbs1 b w := rfl

/-- Gesichtspunkte der Abwägung (§ 459 Abs 2): die Abweichung von der Übung des redlichen Verkehrs, ein sachlicher Grund für die Abweichung, die Art der Vertragsleistung. „Insbesondere“: nicht abschließend. -/
inductive Kriterium where
  | abweichungVonDerUebungDesRedlichenVerkehrs
  | sachlicherGrundFuerDieAbweichung
  | artDerVertragsleistung
  deriving DecidableEq, Repr

/-- § 459 Abs 2: Die Gesichtspunkte, die zu berücksichtigen sind: Satz 1 nennt drei; bei einer von § 456 abweichenden Höhe der Verzugszinsen oder einer von § 458 Satz 1 abweichenden Höhe der Pauschale zu Lasten des Gläubigers nennt Satz 2 „auch“ den sachlichen Grund (der schon in Satz 1 steht).
    @key p459/abs2/satz1, p459/abs2/satz2 -/
def kriterien (hoeheAbweichtZuLastenDesGlaeubigers : Bool) : List Kriterium :=
  [.abweichungVonDerUebungDesRedlichenVerkehrs, .sachlicherGrundFuerDieAbweichung, .artDerVertragsleistung] ++
    (if hoeheAbweichtZuLastenDesGlaeubigers then [.sachlicherGrundFuerDieAbweichung] else [])

/-- **Befund (§ 459 Abs 2):** Satz 2 fügt der Liste der Gesichtspunkte keinen neuen hinzu: dieselben Gesichtspunkte mit und ohne abweichende Höhe. -/
theorem satz2_fuegt_nichts_hinzu (k : Kriterium) : k ∈ kriterien true ↔ k ∈ kriterien false := by
  cases k <;> decide

theorem kriterien_beispiele :
    (kriterien false).length = 3 ∧ (kriterien true).length = 4 ∧ Kriterium.artDerVertragsleistung ∈ kriterien false ∧
    Kriterium.sachlicherGrundFuerDieAbweichung ∈ kriterien true := by decide

/-- Grenzfälle der Zahlungsfrist (beidseitig): 60 Tage keinesfalls grob nachteilig, 61 Tage offen (ohne Abwägung). -/
theorem frist_60_grenze :
    zahlungsfristNachAbs3 60 = .nein ∧ zahlungsfristNachAbs3 61 = .offen ∧ zahlungsfristNachAbs3 0 = .nein ∧
    grobNachteilig (.zahlungsfrist 60) .ja = .nein ∧ grobNachteilig (.zahlungsfrist 61) .ja = .ja ∧ grobNachteilig (.zahlungsfrist 61) = .offen := by decide

/-- **Befund (§ 459 Abs 4):** Ein Ausschluss der Verzugszinsen ist grob nachteilig, auch wenn die Abwägung dagegen spricht; ohne Ausschluss entscheidet die Abwägung. -/
theorem ausschluss_zinsen_ja (w : Wertung) : grobNachteilig (.verzugszinssatz true) w = .ja ∧ grobNachteilig (.verzugszinssatz false) w = w := by
  cases w <;> decide

/-- Beispiele zu Abs 5: Der Ausschluss der Entschädigung ohne sachliche Rechtfertigung ist grob nachteilig; mit Rechtfertigung entscheidet die Abwägung; ohne Ausschluss ebenso. -/
theorem ausschluss_entschaedigung_beispiele :
    grobNachteilig (.betreibungskostenEntschaedigung true .nein) .nein = .ja ∧ grobNachteilig (.betreibungskostenEntschaedigung true .ja) .nein = .nein ∧
    grobNachteilig (.betreibungskostenEntschaedigung true .ja) .ja = .ja ∧ grobNachteilig (.betreibungskostenEntschaedigung true .offen) .nein = .offen ∧
    grobNachteilig (.betreibungskostenEntschaedigung true .offen) .ja = .ja ∧ grobNachteilig (.betreibungskostenEntschaedigung false .nein) .ja = .ja ∧
    grobNachteilig (.betreibungskostenEntschaedigung false .nein) .nein = .nein := by decide

/-- Beispiele zur Nichtigkeit: Der Ausschluss der Verzugszinsen ist nichtig; eine Zahlungsfrist von 90 Tagen nur, wenn die Abwägung grobe Nachteiligkeit ergibt (sonst offen); eine andere Bestimmung: offen; der Zahlungstermin folgt der Abwägung. -/
theorem nichtig_beispiele :
    nichtigNachAbs1 (.verzugszinssatz true) = .ja ∧ nichtigNachAbs1 (.zahlungsfrist 90) .ja = .ja ∧ nichtigNachAbs1 (.zahlungsfrist 90) .nein = .nein ∧
    nichtigNachAbs1 (.zahlungsfrist 90) = .offen ∧ nichtigNachAbs1 .andere .ja = .offen ∧ nichtigNachAbs1 .zahlungstermin .ja = .ja ∧
    geschaeftspraktikOhneWirkung (.zahlungsfrist 30) .ja = .nein := by decide

theorem grob_nachteilig_beispiele :
    grobNachteilig (.zahlungsfrist 60) = .nein ∧ grobNachteilig (.verzugszinssatz true) = .ja ∧ grobNachteilig (.verzugszinssatz false) .nein = .nein ∧
    grobNachteilig .zahlungstermin .ja = .ja ∧ grobNachteilig .zahlungstermin = .offen := by decide

/-! ## § 460: Verbandsklage -/

/-- Wer den Unterlassungsanspruch geltend macht (§ 460 Abs 1). -/
inductive Klaeger where
  /-- Eine Vereinigung zur Förderung wirtschaftlicher Interessen von Unternehmern (Satz 1). -/
  | vereinigung
  /-- Die Wirtschaftskammer Österreich (Satz 2). -/
  | wirtschaftskammerOesterreich
  /-- Die Präsidentenkonferenz der Landwirtschaftskammern Österreichs (Satz 2). -/
  | praesidentenkonferenzLandwirtschaftskammern
  /-- Jede andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 460 Abs 1 Satz 1 (Tatbestand des Unterlassungsanspruchs): Ein Unternehmer verwendet im geschäftlichen Verkehr ohne sachliche Rechtfertigung grob nachteilige Vertragsbestimmungen im Sinn des § 459 oder übt grob nachteilige Geschäftspraktiken aus: `ja`, wenn alle Voraussetzungen feststehen; `nein`, wenn eine feststehend fehlt; sonst offen.
    @key p460/abs1/satz1 -/
def unterlassungsanspruch (imGeschaeftlichenVerkehr : Bool) (grobNachteiligVerwendetOderAusgeuebt ohneSachlicheRechtfertigung : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool imGeschaeftlichenVerkehr) (Wertung.und grobNachteiligVerwendetOderAusgeuebt ohneSachlicheRechtfertigung)

/-- § 460 Abs 1 Satz 1 und 2: Wer klagen kann: Eine Vereinigung, soweit sie Interessen vertritt, die durch die Handlung berührt werden (Satz 1); die Wirtschaftskammer Österreich und die Präsidentenkonferenz der Landwirtschaftskammern Österreichs ohne diese Prüfung (Satz 2, Lesart nach dem Satzbau, siehe Wortlautfragen); jede andere Person: § 460 sagt nichts (`offen`).
    @key p460/abs1/satz1, p460/abs1/satz2 -/
def klagebefugt (k : Klaeger) (anspruch interessenBeruehrt : Wertung) : Wertung :=
  match k with
  | .vereinigung => Wertung.und anspruch interessenBeruehrt
  | .wirtschaftskammerOesterreich => anspruch
  | .praesidentenkonferenzLandwirtschaftskammern => anspruch
  | .andere => .offen

/-- **Befund (§ 460 Abs 1 Satz 2):** Für die beiden Kammern ändert die Berührung von Interessen das Ergebnis nicht (Lesart nach dem Satzbau; ausgewiesen: das Ergebnis ist der Anspruch selbst). -/
theorem kammer_ohne_interessenpruefung (anspruch i i' : Wertung) :
    klagebefugt .wirtschaftskammerOesterreich anspruch i = klagebefugt .wirtschaftskammerOesterreich anspruch i' ∧
    klagebefugt .praesidentenkonferenzLandwirtschaftskammern anspruch i = klagebefugt .praesidentenkonferenzLandwirtschaftskammern anspruch i' ∧
    klagebefugt .wirtschaftskammerOesterreich anspruch i = anspruch := by
  exact ⟨rfl, rfl, rfl⟩

theorem anspruch_beispiele :
    unterlassungsanspruch true .ja .ja = .ja ∧ unterlassungsanspruch false .ja .ja = .nein ∧ unterlassungsanspruch true .nein .ja = .nein ∧
    unterlassungsanspruch true .ja .nein = .nein ∧ unterlassungsanspruch true .ja .offen = .offen ∧ unterlassungsanspruch true .offen .ja = .offen := by decide

theorem klagebefugt_beispiele :
    klagebefugt .vereinigung .ja .ja = .ja ∧ klagebefugt .vereinigung .ja .nein = .nein ∧ klagebefugt .vereinigung .ja .offen = .offen ∧
    klagebefugt .vereinigung .nein .ja = .nein ∧
    klagebefugt .wirtschaftskammerOesterreich .ja .nein = .ja ∧ klagebefugt .praesidentenkonferenzLandwirtschaftskammern .ja .nein = .ja ∧
    klagebefugt .wirtschaftskammerOesterreich .nein .ja = .nein ∧ klagebefugt .andere .ja .ja = .offen := by decide

/-- § 460 Abs 2: Die Gefahr einer Verwendung derartiger Vertragsbestimmungen oder einer Ausübung derartiger Geschäftspraktiken besteht nicht mehr (`ja`), wenn der Unternehmer nach Abmahnung durch eine klagebefugte Vereinigung binnen angemessener Frist eine mit angemessener Konventionalstrafe (§ 1336 ABGB) besicherte Unterlassungserklärung abgibt; fehlt eine Bedingung, sagt Abs 2 nichts (`offen`, nicht „Gefahr besteht“).
    @key p460/abs2 -/
def gefahrEntfaellt (abgemahnt : Bool) (abmahnendeIstKlagebefugt : Wertung) (unterlassungserklaerungAbgegeben : Bool)
    (binnenAngemessenerFrist konventionalstrafeAngemessen : Wertung) : Wertung :=
  match Wertung.und (Wertung.ofBool abgemahnt)
      (Wertung.und abmahnendeIstKlagebefugt
        (Wertung.und (Wertung.ofBool unterlassungserklaerungAbgegeben) (Wertung.und binnenAngemessenerFrist konventionalstrafeAngemessen))) with
  | .ja => .ja
  | _ => .offen

/-- **Befund (§ 460 Abs 2):** Die Gefahr entfällt genau, wenn alle fünf Voraussetzungen erfüllt sind; sonst sagt Abs 2 nichts. -/
theorem gefahr_gdw (a : Bool) (k : Wertung) (u : Bool) (f s : Wertung) :
    gefahrEntfaellt a k u f s = .ja ↔ a = true ∧ k = .ja ∧ u = true ∧ f = .ja ∧ s = .ja := by
  cases a <;> cases k <;> cases u <;> cases f <;> cases s <;> simp [gefahrEntfaellt, Wertung.und, Wertung.ofBool]

theorem gefahr_beispiele :
    gefahrEntfaellt true .ja true .ja .ja = .ja ∧ gefahrEntfaellt false .ja true .ja .ja = .offen ∧ gefahrEntfaellt true .nein true .ja .ja = .offen ∧
    gefahrEntfaellt true .ja false .ja .ja = .offen ∧ gefahrEntfaellt true .ja true .nein .ja = .offen ∧ gefahrEntfaellt true .ja true .ja .nein = .offen ∧
    gefahrEntfaellt true .ja true .offen .ja = .offen := by decide

/-- Voreinstellungen (offen) und Sonderregeln der Abs 4 und 5 (Gegenproben zur Mutationsprüfung): ohne Angabe bleibt die Lesart „etwaige“ und die Abwägung offen; ohne Ausschluss sagen Abs 4 und 5 nichts. -/
theorem voreinstellungen_offen :
    pauschaleAnspruch .unternehmer .unternehmer true .ja 0 = .offen ∧ geschaeftspraktikOhneWirkung .zahlungstermin = .offen ∧
    nichtigNachAbs1 .zahlungstermin = .offen := by decide

theorem sonderregeln_beispiele :
    zinsenAusschlussNachAbs4 true = .ja ∧ zinsenAusschlussNachAbs4 false = .offen ∧
    entschaedigungAusschlussNachAbs5 true .nein = .ja ∧ entschaedigungAusschlussNachAbs5 true .ja = .nein ∧
    entschaedigungAusschlussNachAbs5 false .nein = .offen ∧
    geschaeftspraktikOhneWirkung (.zahlungsfrist 30) = .nein ∧ geschaeftspraktikOhneWirkung (.verzugszinssatz true) = .ja ∧
    geschaeftspraktikOhneWirkung (.verzugszinssatz false) = .offen ∧ geschaeftspraktikOhneWirkung .zahlungstermin .ja = .ja ∧
    geschaeftspraktikOhneWirkung .andere .ja = .offen := by decide

/-- Die Gesichtspunkte in der Reihenfolge des Wortlauts; Satz 2 fügt den sachlichen Grund „auch“ ein weiteres Mal an. -/
theorem kriterien_reihenfolge :
    kriterien false = [.abweichungVonDerUebungDesRedlichenVerkehrs, .sachlicherGrundFuerDieAbweichung, .artDerVertragsleistung] ∧
    kriterien true = [.abweichungVonDerUebungDesRedlichenVerkehrs, .sachlicherGrundFuerDieAbweichung, .artDerVertragsleistung,
      .sachlicherGrundFuerDieAbweichung] := by decide

end AustrianLawLean.UGB.EntschaedigungBetreibungskosten
