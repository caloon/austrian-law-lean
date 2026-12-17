import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Ladeschein

/-!
# Wirkungen der Übergabe des Ladescheins und Beförderung von Briefen (§§ 450, 451 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 450 (`NOR40070074`), § 451 (`NOR40098024`), § 454 (`NOR40165295`).

Viertes Buch, Sechster Abschnitt „Frachtgeschäft“, Schluss des Ladescheinrechts. Modelliert ist, dass die Übergabe des Ladescheins an den durch den Schein zur Empfangnahme Legitimierten für den Erwerb von Rechten am Gut dieselben Wirkungen hat wie die Übergabe des Gutes, sobald der Frachtführer das Gut übernommen hat (§ 450), und dass auf die Beförderung von Briefen und briefähnlichen Sendungen nicht der Abschnitt über das Frachtgeschäft, sondern das allgemeine Zivil- und Unternehmensrecht anzuwenden ist (§ 451). Wer zum Empfang legitimiert ist, rechnet das Modul `Ladeschein` (`Ladeschein.legitimiert`), das hier wiederverwendet wird. Was die Übergabe des Gutes selbst für den Rechtserwerb bewirkt, steht im ABGB und ist hier eine Eingabe, nicht nachgebildet. Der Investitionsersatz des § 454 steht im Modul `Investitionsersatz`. Wo der Text zu einem Fall schweigt, ist das Ergebnis `offen`, nie `nein`, es sei denn, eine notwendige Bedingung fehlt feststehend.

Zitate:
* **§ 450 UGB:**
  * § 450: „Die Übergabe des Ladescheins an denjenigen, welcher durch den Schein zur Empfangnahme des Gutes legitimiert wird, hat, wenn das Gut von dem Frachtführer übernommen ist, für den Erwerb von Rechten an dem Gute dieselben Wirkungen wie die Übergabe des Gutes.“
* **§ 451 UGB:**
  * § 451: „Auf die Beförderung von Briefen und briefähnlichen Sendungen sind nicht die Bestimmungen des sechsten Abschnitts (Frachtgeschäft), sondern jene des allgemeinen Zivil- und Unternehmensrechts anzuwenden.“
* **§ 454 UGB:**
  * § 454 Abs 1: „Ein Unternehmer, der an einem vertikalen Vertriebsbindungssystem als gebundener Unternehmer oder als selbständiger Handelsvertreter (§ 1 HVertrG) teilnimmt, hat bei Beendigung des Vertragsverhältnisses mit dem bindenden Unternehmer Anspruch auf Ersatz von Investitionen, die er nach dem Vertriebsbindungsvertrag für einen einheitlichen Vertrieb zu tätigen verpflichtet war, soweit sie bei der Vertragsbeendigung weder amortisiert noch angemessen verwertbar sind.“
  * § 454 Abs 2 Satz 1: „Der Anspruch besteht nicht, wenn“
  * § 454 Abs 2 lit a: „der gebundene Unternehmer das Vertragsverhältnis gekündigt oder vorzeitig aufgelöst hat, es sei denn, dass dafür ein dem bindenden Unternehmer zurechenbarer wichtiger Grund vorlag,“
  * § 454 Abs 2 lit b: „der bindende Unternehmer das Vertragsverhältnis aus einem dem gebundenen Unternehmer zurechenbaren wichtigen Grund gekündigt oder vorzeitig aufgelöst hat oder“
  * § 454 Abs 2 lit c: „der gebundene Unternehmer gemäß einer Vereinbarung mit dem bindenden Unternehmer die Rechte und Pflichten, die er nach dem Vertrag hat, einem Dritten überbindet.“
  * § 454 Abs 3: „Der gebundene Unternehmer verliert den Anspruch, wenn er dem bindenden Unternehmer nicht innerhalb eines Jahres nach Beendigung des Vertragsverhältnisses mitgeteilt hat, dass er seine Rechte geltend macht.“
  * § 454 Abs 4: „Ansprüche nach Abs. 1 können zum Nachteil des gebundenen Unternehmers im Voraus durch Vereinbarung weder aufgehoben noch beschränkt werden.“
  * § 454 Abs 5: „Der Ausgleichsanspruch nach § 24 HVertrG bleibt von dieser Bestimmung unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 450 (0 Treffer), § 451 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu §§ 450 und 451 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §450“ und „UGB §451“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 450 knüpft die Gleichstellung an die Übergabe an „denjenigen, welcher durch den Schein zur Empfangnahme des Gutes legitimiert wird“ und an die Bedingung „wenn das Gut von dem Frachtführer übernommen ist“. Fehlt eine der beiden Bedingungen, sagt § 450 nichts (`offen`, nicht `nein`): Der Text bestimmt nur die Wirkung im genannten Fall, er schließt andere Wege des Rechtserwerbs nicht aus.
* „dieselben Wirkungen … für den Erwerb von Rechten“ nennt nur den Rechtserwerb am Gut. Ob die Übergabe des Scheins auch andere Wirkungen der Übergabe des Gutes (etwa den Übergang der Gefahr) hat, sagt der Text nicht; das Modell rechnet nur die Gleichstellung für den Rechtserwerb.
* Welche Rechte am Gut erworben werden und was die Übergabe des Gutes dafür bewirkt (Titel und Modus nach ABGB), sagt § 450 nicht; das Modell nimmt die Wirkung der Gutübergabe als Eingabe und gibt sie bei Gleichstellung unverändert weiter.
* § 451 sagt, auf die Beförderung von Briefen und briefähnlichen Sendungen seien „nicht die Bestimmungen des sechsten Abschnitts (Frachtgeschäft), sondern jene des allgemeinen Zivil- und Unternehmensrechts anzuwenden“. Was eine „briefähnliche“ Sendung ist, sagt der Text nicht (Wertung, Voreinstellung `offen`). Für Sendungen, die keine Briefe sind, sagt § 451 nichts: Ob dann der Abschnitt über das Frachtgeschäft gilt, folgt aus dessen eigenem Anwendungsbereich (nicht aus § 451), das Ergebnis ist `offen`.

## Befunde

* **Gleichstellung (`gleichstellung_gdw`, `uebernahme_noetig`, `gleichstellung_beispiele`):** Die Übergabe des Ladescheins an den Legitimierten ist der Übergabe des Gutes für den Rechtserwerb genau dann gleichgestellt, wenn das Gut übernommen ist und der Empfänger legitimiert ist; sonst bleibt es offen.
* **Dieselbe Wirkung (`dieselbe_wirkung`, `ohne_gleichstellung_offen`, `wirkung_beispiele`):** Bei Gleichstellung ist die Wirkung der Scheinübergabe genau die der Gutübergabe (auch wenn diese offen ist); ohne Gleichstellung sagt § 450 nichts.
* **Briefbeförderung (`brief_gdw`, `brief_beispiele`):** Bei einem Brief oder einer briefähnlichen Sendung gilt der Abschnitt über das Frachtgeschäft nicht und das allgemeine Recht gilt; bei einer anderen Sendung sagt § 451 nichts, bei offener Einordnung ist das Ergebnis offen.

**Annahmen:**
* Die Legitimation des Empfängers kommt aus `Ladeschein.legitimiert` (§ 447 Abs 1) oder ist eine Eingabe; „Übernahme des Gutes“ ist eine Tatsache (Bool). Ob ein Gut vom Frachtführer „übernommen“ ist, wird nicht weiter geprüft (die Übernahme regelt der Abschnitt über das Frachtgeschäft).
* Ob eine Sendung ein Brief oder briefähnlich ist, ist eine Wertung (Eingabe).

## Nicht modelliert

* Die Rechtsfolgen der Gutübergabe im ABGB (Titel und Modus, Erwerb vom Nichtberechtigten), andere Wirkungen der Scheinübergabe als der Rechtserwerb und die Bestimmungen des allgemeinen Zivil- und Unternehmensrechts, die für die Beförderung von Briefen gelten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 450, 451 UGB (Übergabe des Ladescheins gleich Übergabe des Gutes für den Rechtserwerb; Beförderung von Briefen außerhalb des Frachtgeschäfts) | `gleichstellung_gdw`, `dieselbe_wirkung`, `ohne_gleichstellung_offen`, `brief_gdw`

namespace AustrianLawLean.UGB.WirkungenUebergabeLadescheins

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 450: Übergabe des Ladescheins -/

/-- § 450: Die Übergabe des Ladescheins an denjenigen, der durch den Schein zur Empfangnahme des Gutes legitimiert wird, hat, wenn das Gut von dem Frachtführer übernommen ist, für den Erwerb von Rechten am Gut dieselben Wirkungen wie die Übergabe des Gutes: Ist der Empfänger legitimiert (`ja`) und das Gut übernommen, ist die Übergabe des Scheins gleichgestellt (`ja`); in jedem anderen Fall sagt § 450 nichts (`offen`, nie `nein`).
    @key p450/t1 -/
def scheinuebergabeGleichgestellt (legitimiert : Wertung) (gutVomFrachtfuehrerUebernommen : Bool) : Wertung :=
  match legitimiert with
  | .ja => if gutVomFrachtfuehrerUebernommen then .ja else .offen
  | _ => .offen

/-- § 450 („dieselben Wirkungen“): Die Wirkung der Übergabe des Ladescheins für den Erwerb von Rechten am Gut: bei Gleichstellung genau die Wirkung der Übergabe des Gutes (Eingabe), sonst sagt § 450 nichts (`offen`).
    @key p450/t1 -/
def wirkungDerScheinuebergabe (legitimiert : Wertung) (gutVomFrachtfuehrerUebernommen : Bool) (wirkungDerGutuebergabe : Wertung) : Wertung :=
  match scheinuebergabeGleichgestellt legitimiert gutVomFrachtfuehrerUebernommen with
  | .ja => wirkungDerGutuebergabe
  | _ => .offen

/-- **Befund (§ 450):** Gleichgestellt ist die Scheinübergabe genau dann, wenn der Empfänger legitimiert ist und das Gut übernommen ist. -/
theorem gleichstellung_gdw (l : Wertung) (u : Bool) :
    scheinuebergabeGleichgestellt l u = .ja ↔ l = .ja ∧ u = true := by
  cases l <;> cases u <;> simp [scheinuebergabeGleichgestellt]

/-- **Befund (§ 450):** Ohne Übernahme des Gutes bleibt es offen, auch bei feststehender Legitimation: Die Bedingung „wenn das Gut von dem Frachtführer übernommen ist“ ist nicht erfüllt, der Text sagt nichts (`offen`, nicht `nein`). -/
theorem uebernahme_noetig (l : Wertung) : scheinuebergabeGleichgestellt l false = .offen := by
  cases l <;> rfl

/-- **Befund (§ 450):** Bei Gleichstellung hat die Übergabe des Ladescheins dieselbe Wirkung wie die Übergabe des Gutes, welche immer diese ist (auch `offen`). -/
theorem dieselbe_wirkung (w : Wertung) : wirkungDerScheinuebergabe .ja true w = w := by
  rfl

/-- **Befund (§ 450):** Ohne Gleichstellung sagt § 450 über die Wirkung nichts, gleichgültig, was die Übergabe des Gutes bewirkt. -/
theorem ohne_gleichstellung_offen (l : Wertung) (u : Bool) (w : Wertung) (h : scheinuebergabeGleichgestellt l u ≠ .ja) :
    wirkungDerScheinuebergabe l u w = .offen := by
  unfold wirkungDerScheinuebergabe
  cases hg : scheinuebergabeGleichgestellt l u <;> simp_all

/-- Beispiele (beidseitig): legitimiert nach `Ladeschein.legitimiert` (genannt, oder Orderladeschein mit Indossament) und Gut übernommen: gleichgestellt; jede der beiden Bedingungen allein genügt nicht. -/
theorem gleichstellung_beispiele :
    scheinuebergabeGleichgestellt (Ladeschein.legitimiert true false false) true = .ja ∧
    scheinuebergabeGleichgestellt (Ladeschein.legitimiert false true true) true = .ja ∧
    scheinuebergabeGleichgestellt (Ladeschein.legitimiert false true false) true = .offen ∧
    scheinuebergabeGleichgestellt (Ladeschein.legitimiert true false false) false = .offen ∧
    scheinuebergabeGleichgestellt .nein true = .offen ∧ scheinuebergabeGleichgestellt .offen true = .offen := by decide

/-- Beispiele zur Wirkung: Die Gutübergabe führt zum Erwerb (`ja`), die Scheinübergabe an den Legitimierten bei übernommenem Gut ebenso; ohne Übernahme ist es offen; bei offener Wirkung der Gutübergabe bleibt es offen. -/
theorem wirkung_beispiele :
    wirkungDerScheinuebergabe .ja true .ja = .ja ∧ wirkungDerScheinuebergabe .ja false .ja = .offen ∧
    wirkungDerScheinuebergabe .offen true .ja = .offen ∧ wirkungDerScheinuebergabe .ja true .offen = .offen ∧
    wirkungDerScheinuebergabe .ja true .nein = .nein := by decide

/-! ## § 451: Beförderung von Briefen -/

/-- § 451: Auf die Beförderung von Briefen und briefähnlichen Sendungen sind nicht die Bestimmungen des sechsten Abschnitts (Frachtgeschäft) anzuwenden: bei einem Brief oder einer briefähnlichen Sendung gilt der Abschnitt nicht (`nein`); bei einer anderen Sendung sagt § 451 nichts (`offen`, nicht `ja`: der Abschnitt gilt dann nur, wenn sein eigener Anwendungsbereich es sagt); bei offener Einordnung ist es offen.
    @key p451/t1 -/
def frachtgeschaeftAbschnittAnwendbar (briefOderBriefaehnlich : Wertung) : Wertung :=
  match briefOderBriefaehnlich with
  | .ja => .nein
  | _ => .offen

/-- § 451: ... „sondern jene des allgemeinen Zivil- und Unternehmensrechts anzuwenden“: bei einem Brief oder einer briefähnlichen Sendung gilt das allgemeine Recht (`ja`); sonst sagt § 451 nichts (`offen`).
    @key p451/t1 -/
def allgemeinesRechtAnwendbar (briefOderBriefaehnlich : Wertung) : Wertung :=
  match briefOderBriefaehnlich with
  | .ja => .ja
  | _ => .offen

/-- **Befund (§ 451):** Genau bei Briefen und briefähnlichen Sendungen steht fest, dass der Abschnitt über das Frachtgeschäft nicht und das allgemeine Recht gilt. -/
theorem brief_gdw (b : Wertung) :
    (frachtgeschaeftAbschnittAnwendbar b = .nein ↔ b = .ja) ∧ (allgemeinesRechtAnwendbar b = .ja ↔ b = .ja) := by
  cases b <;> simp [frachtgeschaeftAbschnittAnwendbar, allgemeinesRechtAnwendbar]

/-- **Befund (§ 451):** Für eine Sendung, die kein Brief ist, sagt § 451 nichts: Der Abschnitt über das Frachtgeschäft wird nicht für anwendbar erklärt (`offen`), und das allgemeine Recht wird nicht ausgeschlossen. -/
theorem kein_brief_schweigen :
    frachtgeschaeftAbschnittAnwendbar .nein = .offen ∧ allgemeinesRechtAnwendbar .nein = .offen := by
  decide

theorem brief_beispiele :
    frachtgeschaeftAbschnittAnwendbar .ja = .nein ∧ allgemeinesRechtAnwendbar .ja = .ja ∧
    frachtgeschaeftAbschnittAnwendbar .offen = .offen ∧ allgemeinesRechtAnwendbar .offen = .offen := by decide

end AustrianLawLean.UGB.WirkungenUebergabeLadescheins
