import AustrianLawLean.Grundlagen.Wertung

/-!
# Wahlen und Volksabstimmungen: Anwendungsbereich des Abschnitts (§ 261 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, (Gesetzesnummer `10002296`): § 261 (`NOR40254283`).

Das Modul prüft nur die Frage, ob ein Vorgang zu den Veranstaltungen gehört, für die der Abschnitt über Wahlen und Volksabstimmungen gilt: die in Abs 1 genannten Wahlen und
Volksabstimmungen und die in Abs 2 gleichgestellten Vorgänge. Die Straftatbestände des Abschnitts selbst sind nicht Teil dieses Moduls. Der Vorbehalt „soweit im Folgenden nichts anderes bestimmt ist“
ist nicht geprüft.

Zitate:
* **§ 261 StGB:** Abs 1: „Die Bestimmungen dieses Abschnitts gelten, soweit im Folgenden nichts anderes bestimmt ist, für die Wahl des Bundespräsidenten, für die Wahlen zu den allgemeinen Vertretungskörpern und zu den satzungsgebenden Organen (Vertretungskörpern) der gesetzlichen beruflichen Vertretungen, für die allgemeinen und unmittelbaren Wahlen in die mit der Vollziehung betrauten Organe einer Gemeinde, für die Wahl zum Europäischen Parlament sowie für Volksabstimmungen.“ Abs 2: „Einer Wahl oder Volksabstimmung steht eine Volksbefragung, das Unterschreiben eines Wahlvorschlags oder einer Unterstützungserklärung für einen Wahlvorschlag, das Verfahren für ein Volksbegehren und die Abgabe einer Unterstützungsbekundung für eine Europäische Bürgerinitiative gleich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 261 (2 Treffer); beide gelesen. Nicht abgefragt: VwGH und VfGH. Im Wortlaut:
* § 261, OGH **RS0095685** (`ECLI:AT:OGH0002:1992:RS0095685`, 14Os139/92; 1992-11-24): »Die Bestimmung des § 266 Abs 1 StGB gilt gemäß § 261 Abs 1 StGB unter anderem auch für Wahlen zu den mit der Vollziehung betrauten Organen einer Gemeinde, zu denen auch die Wahl des Bürgermeisters unter Mitwirkung des Volkes - wie dies die Tir GdWO 1991 (siehe §§ 40, 49) vorsieht - zählt. Gemäß § 261 Abs 2 StGB steht einer Wahl auch das Unterschreiben eines Wahlvorschlages gleich. Wer daher vorsätzlich einen derartigen Wahlvorschlag namens eines anderen ohne dessen Auftrag unterschreibt ist nach § 266 Abs 1 StGB strafbar. Die Meinung, ermächtigt zu sein, für jemand anderen die Unterschrift leisten zu dürfen, bedeutet nicht, von dieser Person auch zur Unterschrift beauftragt zu sein.« Einordnung: Modelliert als Beispiel (`bg_beispiele`): Die Wahl in die mit der Vollziehung betrauten Organe einer Gemeinde, auch die Wahl des Bürgermeisters unter Mitwirkung des Volkes, und das Unterschreiben eines Wahlvorschlags gehören zum Anwendungsbereich; die Strafbarkeit nach § 266 Abs 1 ist nicht Gegenstand dieses Moduls.
* § 261, OGH **RS0095686** (`ECLI:AT:OGH0002:1985:RS0095686`, 11Os145/85; 17Os33/15d; 2016-03-07): »Bei Wahlmanipulationen, welche ein Beamter (Mitglied bzw Vorsitzender einer Wahlbehörde) als Organ in Vollziehung der Gesetze vornimmt, geht § 302 Abs 1 StGB als eine speziell für Beamte erlassene Vorschrift dem mit einer milderen Strafe bedrohten (allenfalls konkurrierenden) Tatbestand der Fälschung bei einer Wahl oder Volksabstimmung nach § 266 StGB vor.« Einordnung: Nicht modelliert: Der Rechtssatz betrifft das Verhältnis des § 302 Abs 1 zu § 266 und damit die Konkurrenz.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* **Gemeinde-Wahlen:** Abs 1 nennt die allgemeinen und unmittelbaren Wahlen in die mit der Vollziehung betrauten Organe einer Gemeinde. Ob eine bestimmte Wahl (etwa die Bürgermeisterwahl) allgemein und unmittelbar ist, ergibt sich aus dem Landesrecht; das Modell führt es als Tatsache.
* **Berufliche Vertretungen:** Erfasst sind nur Wahlen zu den satzungsgebenden Organen (Vertretungskörpern) der gesetzlichen beruflichen Vertretungen; das Modell führt das als Tatsache.

## Befunde

* **Abs 1 (`abs1_beispiele`):** Die genannten Wahlen und die Volksabstimmung sind erfasst.
* **Abs 2 (`abs2_gleichgestellt`):** Volksbefragung, Unterschreiben eines Wahlvorschlags oder einer Unterstützungserklärung, Verfahren für ein Volksbegehren und Unterstützungsbekundung für eine Europäische Bürgerinitiative sind einer Wahl oder Volksabstimmung gleichgestellt.
* **Andere Vorgänge (`andere_nicht_erfasst`):** Alle übrigen Vorgänge und Wahlen sind nicht erfasst (das heißt nicht straflos, nur nicht von diesem Anwendungsbereich).
* **Gemeinde und Beruf (`bg_beispiele`):** Nur allgemeine und unmittelbare Gemeindewahlen und nur Wahlen zu den satzungsgebenden Organen der beruflichen Vertretungen sind erfasst.

**Annahmen:**
* Der Vorbehalt in Abs 1, dass der Abschnitt nur gilt, soweit nichts anderes bestimmt ist, ist nicht geprüft; `erfasst` sagt nur, ob die Veranstaltung zu den genannten gehört.
* Der Anwendungsbereich ist eine Tatsachenfrage mit Bool-Ergebnis; es gibt keine Wertung.

## Nicht modelliert

* Die Tatbestände des Abschnitts; der Vorbehalt anderer Bestimmungen im Abschnitt.
* Welche Wahlen das Landes- oder Bundesrecht im Einzelnen vorsieht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 261 StGB (Anwendungsbereich Wahlen und Volksabstimmungen), OGH RS0095685, RS0095686 | `abs1_beispiele`, `abs2_gleichgestellt`, `bg_beispiele`

namespace AustrianLawLean.StGB.WahlenGeltungsbereich

/-- Die Veranstaltung, auf die sich der Abschnitt beziehen soll. -/
inductive Veranstaltung where
  /-- Die Wahl des Bundespräsidenten (Abs 1). -/
  | bundespraesidentenwahl
  /-- Die Wahl zu allgemeinen Vertretungskörpern (Abs 1). -/
  | allgemeinerVertretungskoerper
  /-- Die Wahl zu den Organen einer gesetzlichen beruflichen Vertretung; `satzungsgebend`: zu den satzungsgebenden Organen (Vertretungskörpern) (Abs 1). -/
  | berufsvertretung (satzungsgebend : Bool)
  /-- Die Wahl in die mit der Vollziehung betrauten Organe einer Gemeinde; `allgemeinUnmittelbar`: sie ist allgemein und unmittelbar (Abs 1). -/
  | gemeindeorgane (allgemeinUnmittelbar : Bool)
  /-- Die Wahl zum Europäischen Parlament (Abs 1). -/
  | europaparlament
  /-- Eine Volksabstimmung (Abs 1). -/
  | volksabstimmung
  /-- Eine Volksbefragung (Abs 2). -/
  | volksbefragung
  /-- Das Unterschreiben eines Wahlvorschlags (Abs 2). -/
  | wahlvorschlagUnterschreiben
  /-- Das Unterschreiben einer Unterstützungserklärung für einen Wahlvorschlag (Abs 2). -/
  | unterstuetzungserklaerung
  /-- Das Verfahren für ein Volksbegehren (Abs 2). -/
  | volksbegehren
  /-- Die Abgabe einer Unterstützungsbekundung für eine Europäische Bürgerinitiative (Abs 2). -/
  | buergerinitiative
  /-- Ein anderer Vorgang. -/
  | andere
  deriving DecidableEq, Repr

/-- Abs 1: Die Wahlen und Volksabstimmungen, für die der Abschnitt gilt. -/
def inAbs1 : Veranstaltung → Bool
  | .bundespraesidentenwahl | .allgemeinerVertretungskoerper | .europaparlament | .volksabstimmung => true
  | .berufsvertretung satzungsgebend => satzungsgebend
  | .gemeindeorgane allgemeinUnmittelbar => allgemeinUnmittelbar
  | _ => false

/-- Abs 2: Die gleichgestellten Vorgänge. -/
def inAbs2 : Veranstaltung → Bool
  | .volksbefragung | .wahlvorschlagUnterschreiben | .unterstuetzungserklaerung | .volksbegehren | .buergerinitiative => true
  | _ => false

/-- Fällt die Veranstaltung in den Anwendungsbereich des Abschnitts (Abs 1 und 2; der Vorbehalt „soweit im Folgenden nichts anderes bestimmt ist“ ist nicht geprüft)?

    @key p261/abs1, p261/abs2 -/
def erfasst (v : Veranstaltung) : Bool := inAbs1 v || inAbs2 v

/-- Befund (Abs 1): Die genannten Wahlen und die Volksabstimmung sind erfasst. -/
theorem abs1_beispiele :
    erfasst .bundespraesidentenwahl = true ∧
    erfasst .allgemeinerVertretungskoerper = true ∧
    erfasst .europaparlament = true ∧
    erfasst .volksabstimmung = true := by
  decide

/-- Befund (Abs 2): Die gleichgestellten Vorgänge sind erfasst. -/
theorem abs2_gleichgestellt :
    erfasst .volksbefragung = true ∧
    erfasst .wahlvorschlagUnterschreiben = true ∧
    erfasst .unterstuetzungserklaerung = true ∧
    erfasst .volksbegehren = true ∧
    erfasst .buergerinitiative = true := by
  decide

/-- Befund: Ein anderer Vorgang ist nicht erfasst. -/
theorem andere_nicht_erfasst : erfasst .andere = false := by decide

/-- Befund (RS0095685): Gemeinde- und Berufsvertretungswahlen nur unter den Bedingungen des Abs 1. -/
theorem bg_beispiele :
    erfasst (.gemeindeorgane true) = true ∧
    erfasst (.gemeindeorgane false) = false ∧
    erfasst (.berufsvertretung true) = true ∧
    erfasst (.berufsvertretung false) = false := by
  decide

/-- **Satz:** Jeder in Abs 2 gleichgestellte Vorgang ist erfasst, und kein Vorgang ist in beiden Absätzen genannt. -/
theorem abs2_erfasst_und_getrennt (v : Veranstaltung) : (inAbs2 v = true → erfasst v = true) ∧ ¬ (inAbs1 v = true ∧ inAbs2 v = true) := by
  cases v <;> simp [inAbs1, inAbs2, erfasst]

end AustrianLawLean.StGB.WahlenGeltungsbereich
