import AustrianLawLean.VwGG.AufwandersatzAntrag

/-!
# Kompetenzkonflikte zwischen Verwaltungsgerichten (§ 71 VwGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Verwaltungsgerichtshofgesetz 1985 (VwGG, Gesetzesnummer `10000795`): § 71 (`NOR40148104`).

Zitate:
* **§ 71 VwGG:**
  * § 71: „Im Verfahren zur Entscheidung von Kompetenzkonflikten zwischen Verwaltungsgerichten oder zwischen einem Verwaltungsgericht und dem Verwaltungsgerichtshof gemäß Art. 133 Abs. 1 Z 3 B-VG sind die §§ 43 bis 46, 48, 49, 51 und 52 des Verfassungsgerichtshofgesetzes 1953 – VfGG, BGBl. Nr. 85/1953, sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz (OGH) und VwGH, mit Text, erste 10 Treffer (VwGH: 57 Treffer; OGH: kein Treffer; mehr als zehn: nur die ersten zehn gesichtet, im Wortlaut gelesen sind die genannten; VfGH nicht abgefragt). Im Modell:
* **§ 71, VwGH Ko 2025/03/0001, 10. 3. 2026** (`ECLI:AT:VWGH:2026:KO2025030001.K01`): »Ein Antrag auf Entscheidung des Kompetenzkonfliktes ist zulässig, wenn beide beteiligten Verwaltungsgerichte ihre Zuständigkeit mit Beschluss förmlich abgelehnt haben« (und die Revisionsverfahren gegen beide Unzuständigkeitsentscheidungen abgeschlossen sind, ohne dass die Zuständigkeit eines der beiden rechtsverbindlich festgestellt worden wäre). Im Modell `antragZulaessig`.
* **§ 71, VwGH Ko 2025/03/0002, 28. 1. 2026** (`ECLI:AT:VWGH:2026:KO2025030002.K01`, Stammrechtssatz): »Solange die Frage der Zuständigkeit im Rahmen eines Revisionsverfahrens durch den Verwaltungsgerichtshof bindend beurteilt werden kann oder beurteilt wurde, bedarf es einer Entscheidung im Kompetenzverfahren nicht.« Im Modell die Eingabe, ob die Zuständigkeit bindend beurteilt wurde, von `antragZulaessig`.
* **§ 71, VwGH Ko 2023/03/0002, 20. 12. 2023** (`ECLI:AT:VWGH:2023:KO2023030002.K01`): »kann als beteiligte Partei iSd gemäß § 71 VwGG sinngemäß anzuwendenden § 46 Abs. 1 VerfGG den Antrag auf Entscheidung eines verneinenden Kompetenzkonfliktes stellen« (die belangte Behörde). Im Modell nicht gerechnet (Antragsberechtigung, Rolle).
* **§ 71, VwGH Ko 2026/03/0002, 18. 6. 2026** (`ECLI:AT:VWGH:2026:KO2026030002.K06`, Stammrechtssatz Ko 2014/03/0001): »Damit kann ein Aufwandersatz im Rahmen des § 71 VwGG jedenfalls nur dann Platz greifen, wenn ein entsprechender Antrag auf Aufwandersatz gestellt wurde (vgl § 59 Abs 1 VwGG).« Im Modell `aufwandersatz`.

## Spannungen

### Der Wortlaut des § 71 nennt keine Zulässigkeitsvoraussetzungen des Antrags; sie stammen aus der Rechtsprechung
**Art:** Ergänzung

**Wortlaut:** § 71: „Im Verfahren zur Entscheidung von Kompetenzkonflikten zwischen Verwaltungsgerichten oder zwischen einem Verwaltungsgericht und dem Verwaltungsgerichtshof gemäß Art. 133 Abs. 1 Z 3 B-VG sind die §§ 43 bis 46, 48, 49, 51 und 52 des Verfassungsgerichtshofgesetzes 1953 – VfGG, BGBl. Nr. 85/1953, sinngemäß anzuwenden.“ (`NOR40148104`)

**Rechtsprechung:** VwGH Ko 2025/03/0001, 10. 3. 2026 (`ECLI:AT:VWGH:2026:KO2025030001.K01`): »Ein Antrag auf Entscheidung des Kompetenzkonfliktes ist zulässig, wenn beide beteiligten Verwaltungsgerichte ihre Zuständigkeit mit Beschluss förmlich abgelehnt haben«

**Modell:** `verweisung` trägt nur den Wortlaut (welche Bestimmungen des VfGG verwiesen sind); `antragZulaessig` die Zulässigkeit nach der Rechtsprechung. Beide sind getrennt (`verweisung_unabhaengig_von_eingaben`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 71: „sinngemäß“ lässt offen, wie die verwiesenen Bestimmungen im Einzelnen anzupassen sind; das Modell führt nur die Liste der verwiesenen Paragraphen des VfGG.
* § 71 verweist nicht auf die §§ 47 und 50 VfGG; ob sie aus anderem Grund gelten, sagt § 71 nicht (`Anwendung.nichtVerwiesen`, nicht „unanwendbar“).

## Befunde

* **Verweisliste (`verweisung_beispiele`):** Verwiesen sind die §§ 43 bis 46, 48, 49, 51 und 52 VfGG, nicht aber § 47 und § 50; beidseitig an den Grenzen (42, 43, 46, 47, 52, 53).
* **Zulässigkeit nach der Rechtsprechung (`zulaessig_beispiele`):** Zulässig nur bei förmlicher Ablehnung durch beide Gerichte, abgeschlossenen Revisionsverfahren und ohne bindende Zuständigkeitsbeurteilung; jede der drei Bedingungen ändert das Ergebnis (`zulaessig_jede_bedingung`).
* **Aufwandersatz nur auf Antrag (`aufwandersatz_ohne_antrag`):** wie in § 59 Abs 1 (siehe `AustrianLawLean.VwGG.AufwandersatzAntrag`).

**Annahmen:**
* Die Eingaben sind Tatsachen des Verfahrens.
* Der Paragraph wird als Zahl geführt, `Zusatz`-Paragraphen des VfGG (etwa „a“) kommen in der Liste nicht vor.

## Nicht modelliert

* **Die Kompetenzentscheidung selbst (welches Gericht zuständig ist):** eine Rechtsfrage des Einzelfalls ohne Rechenregel; die §§ 43 bis 52 VfGG sind in `AustrianLawLean.VfGG` nur zum Teil modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 71 VwGG (Kompetenzkonflikte zwischen Verwaltungsgerichten: Verweisliste des VfGG, Zulässigkeit nach der Rechtsprechung, Aufwandersatz nur auf Antrag), VwGH Ko 2025/03/0001, Ko 2026/03/0002 | `zulaessig_jede_bedingung`, `aufwandersatz_ohne_antrag`, `verweisung_beispiele`

namespace AustrianLawLean.VwGG.Kompetenzkonflikt

open AustrianLawLean.AVG.Fristen (Kalender)
open AustrianLawLean.VwGG.AufwandersatzAntrag (Antragslage Antragsart Kostenart Entscheidung entscheidung musterLage ohneFeiertage)

/-- Ob eine Bestimmung des VfGG durch § 71 verwiesen ist. -/
inductive Anwendung where
  /-- Sinngemäß anzuwenden. -/
  | sinngemaess
  /-- Von § 71 nicht verwiesen (nicht: unanwendbar). -/
  | nichtVerwiesen
  deriving DecidableEq, Repr

/-- Die verwiesenen Paragraphen des Verfassungsgerichtshofgesetzes 1953: 43 bis 46, 48, 49, 51 und 52.
@key p71/t1 -/
def verweisung (par : Nat) : Anwendung :=
  if (43 ≤ par && par ≤ 46) || par == 48 || par == 49 || par == 51 || par == 52 then .sinngemaess else .nichtVerwiesen

/-- Die Zulässigkeit eines Antrags auf Entscheidung eines verneinenden Kompetenzkonfliktes nach der Rechtsprechung: beide
beteiligten Verwaltungsgerichte haben ihre Zuständigkeit mit Beschluss förmlich abgelehnt, die Revisionsverfahren sind
abgeschlossen, und die Zuständigkeit wurde im Revisionsverfahren nicht bindend beurteilt (Ko 2025/03/0001, Ko 2025/03/0002).
Das ist keine Aussage des Wortlauts von § 71.
@key p71/t1 -/
def antragZulaessig (beideAblehnend revisionAbgeschlossen zustaendigkeitBindendBeurteilt : Bool) : Bool :=
  beideAblehnend && revisionAbgeschlossen && !zustaendigkeitBindendBeurteilt

/-- Aufwandersatz im Kompetenzkonflikt: nur auf Antrag (Ko 2026/03/0002 mit § 59 Abs 1 VwGG); ohne Antrag kein Zuspruch.
Mit Antrag richtet sich die Entscheidung nach `AustrianLawLean.VwGG.AufwandersatzAntrag.entscheidung`. -/
def aufwandersatz (k : Kalender) (antrag : Antragsart) (art : Kostenart) (l : Antragslage) : Entscheidung :=
  entscheidung k antrag art l

/-! ## Beispiele und Sätze -/

/-- Beispiel (Grenzen beidseitig): 42 und 47 und 50 und 53 sind nicht verwiesen, 43, 46, 48, 49, 51 und 52 schon. -/
theorem verweisung_beispiele :
    verweisung 42 = .nichtVerwiesen ∧ verweisung 43 = .sinngemaess ∧ verweisung 46 = .sinngemaess ∧
    verweisung 47 = .nichtVerwiesen ∧ verweisung 48 = .sinngemaess ∧ verweisung 49 = .sinngemaess ∧
    verweisung 50 = .nichtVerwiesen ∧ verweisung 51 = .sinngemaess ∧ verweisung 52 = .sinngemaess ∧
    verweisung 53 = .nichtVerwiesen := by
  decide

/-- Beispiel (alle Ausgänge von `antragZulaessig`): nur eine Kombination ist zulässig. -/
theorem zulaessig_beispiele :
    antragZulaessig true true false = true ∧ antragZulaessig false true false = false ∧
    antragZulaessig true false false = false ∧ antragZulaessig true true true = false := by
  decide

/-- Jede der drei Bedingungen ist nötig: Fehlt eine, ist der Antrag nicht zulässig. -/
theorem zulaessig_jede_bedingung (a b c : Bool) :
    antragZulaessig a b c = true ↔ (a = true ∧ b = true ∧ c = false) := by
  cases a <;> cases b <;> cases c <;> decide

/-- Nicht-Leerheit: Es gibt eine Lage, in der der Antrag zulässig ist. -/
theorem zulaessig_nicht_leer : ∃ a b c, antragZulaessig a b c = true := ⟨true, true, false, rfl⟩

/-- Beispiel (der allgemeine Antrag wirkt): Eine Eingabengebühr ohne Frist wird mit allgemeinem Antrag jedenfalls zugesprochen,
ohne ihn ist es nicht geregelt. -/
theorem aufwandersatz_beispiele :
    aufwandersatz ohneFeiertage .allgemein .eingabengebuehr musterLage = .jedenfalls ∧
    aufwandersatz ohneFeiertage .bestimmt .eingabengebuehr musterLage = .nichtGeregelt := by
  decide +kernel

/-- Ohne Antrag kein Aufwandersatz im Kompetenzkonflikt. -/
theorem aufwandersatz_ohne_antrag (kal : Kalender) (k : Kostenart) (l : Antragslage) :
    aufwandersatz kal .keiner k l = .keinZuspruch := by
  simp [aufwandersatz, entscheidung]

/-- Die Verweisliste und die Zulässigkeit sind getrennte Größen: Dieselbe Verweisung gilt bei jeder Eingabelage. -/
theorem verweisung_unabhaengig_von_eingaben (a b c : Bool) :
    verweisung 43 = .sinngemaess ∧ (antragZulaessig a b c = true ∨ antragZulaessig a b c = false) := by
  cases h : antragZulaessig a b c <;> simp [verweisung]

end AustrianLawLean.VwGG.Kompetenzkonflikt
