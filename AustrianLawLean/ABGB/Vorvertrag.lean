import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorvertrag und Verzicht auf Einwendungen (§§ 936, 937 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 936 (`NOR12018662`, Überschrift „Von der Verabredung eines künftigen Vertrages“), § 937 (`NOR12018663`, Überschrift „Von dem Verzicht auf Einwendungen“). Zum Vertragsschluss siehe `ABGB.Vertragsschluss`, zur Form `ABGB.Vertragsform`, zum Reugeld `ABGB.AngeldReugeld`.

Zitate:
* **§ 936 ABGB:** „Die Verabredung, künftig erst einen Vertrag schließen zu wollen, ist nur dann verbindlich, wenn sowohl die Zeit der Abschließung, als die wesentlichen Stücke des Vertrages bestimmt, und die Umstände inzwischen nicht dergestalt verändert worden sind, daß dadurch der ausdrücklich bestimmte, oder aus den Umständen hervorleuchtende Zweck vereitelt, oder das Zutrauen des einen oder andern Theiles verloren wird. Ueberhaupt muß auf die Vollziehung solcher Zusagen längstens in einem Jahre nach dem bedungenen Zeitpuncte gedrungen werden; widrigen Falls ist das Recht erloschen.“
* **§ 937 ABGB:** „Allgemeine, unbestimmte Verzichtleistungen auf Einwendungen gegen die Gültigkeit eines Vertrages sind ohne Wirkung.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §936"` (337 Treffer, die ersten zehn mit Text gelesen; sie betreffen fast alle die Umstandsklausel bei Unterhaltsvergleichen und sind nicht modelliert), dazu `ris.py judikatur "ABGB §936" --suchworte Vorvertrag` (55 Treffer, die ersten zwanzig mit Text gelesen), `"ABGB §937"` (6 Treffer, alle gelesen). Nicht abgefragt: die übrigen Treffer zu § 936, VwGH und VfGH.
* **§ 936, OGH RS0019160** (`ECLI:AT:OGH0002:1975:RS0019160`, 6 Entscheidungen, zuletzt 2016): »Vorvertrag ist die Verabredung, künftig einen Vertrag mit bestimmten Zeitpunkt schließen zu wollen.« **RS0018034** (`ECLI:AT:OGH0002:1957:RS0018034`, 7 Entscheidungen, zuletzt 2019): Ein Vorvertrag müsse so bestimmt sein, dass er jederzeit als Hauptvertrag verbindlich wäre; er müsse alle wesentlichen Vertragsbestimmungen des Hauptvertrages schon enthalten. **RS0019096** (`ECLI:AT:OGH0002:1976:RS0019096`, 2 Entscheidungen, zuletzt 2014): ebenso, der Vorvertrag müsse so bestimmt sein, dass er auch als Hauptvertrag verbindlich wäre. Das Modell führt die Bestimmtheit der Zeit und der wesentlichen Stücke als Wertungen (`zeitBestimmt`, `stueckeBestimmt`).
* **§ 936, OGH RS0018780** (`ECLI:AT:OGH0002:1957:RS0018780`, 9 Entscheidungen, zuletzt 2025): »Auf die Vollziehung eines Vorvertrages muß längstens in einem Jahr nach dem bedungenen Zeitpunkt gedrungen werden, widrigenfalls das Recht erloschen ist.« Das gibt den Wortlaut des Satzes 2 wieder.
* **§ 936, OGH RS0019079** (`ECLI:AT:OGH0002:1969:RS0019079`, 13 Entscheidungen, zuletzt 2019): Bei Vorliegen eines Vorvertrages könne nur der Abschluss des Hauptvertrages und nicht unmittelbar Erfüllung begehrt werden. **RS0017974** (`ECLI:AT:OGH0002:1994:RS0017974`, 10 Entscheidungen, zuletzt 2019) und **RS0031487** (`ECLI:AT:OGH0002:1990:RS0031487`, 10 Entscheidungen, zuletzt 2019): Liegt eine Einigung über Ware und Preis vor, sei bei Konsensualverträgen im Zweifel kein Vorvertrag anzunehmen. **RS0017217** (`ECLI:AT:OGH0002:1954:RS0017217`): mündliche Einigung über Kaufgegenstand und Preis begründe schon einen perfekten Kaufvertrag, nicht erst einen Vorvertrag. Die drei Sätze betreffen die Einordnung und die Rechtsfolge und sind nicht modelliert.
* **§ 936, OGH RS0019195** (`ECLI:AT:OGH0002:1949:RS0019195`, 16 Entscheidungen, zuletzt 2023): Für einen Optionsvertrag gelte ebenso wie für einen Vorvertrag die clausula rebus sic stantibus. **RS0016413** (`ECLI:AT:OGH0002:1991:RS0016413`, 5 Entscheidungen, zuletzt 2022): Die Bindung an die bloß faktische Vertrauenslage könne nicht stärker sein als die Bindung an einen Vorvertrag; der Vertragsabschluss könne daher auch bei Wegfall einer bloß bei einer Partei bestehenden Zweckvorstellung im Sinn des § 936 sanktionslos verweigert werden. Das entspricht dem Teil des Satzes 1 über die veränderten Umstände (`umstaende936`); die Reichweite im Einzelnen ist nicht modelliert.
* **§ 936, OGH RS0019140** (`ECLI:AT:OGH0002:1968:RS0019140`, 25 Entscheidungen, zuletzt 2024) und **RS0115633** (`ECLI:AT:OGH0002:2001:RS0115633`): Abgrenzung des Vorvertrags von der Option. **RS0017717** (`ECLI:AT:OGH0002:1968:RS0017717`, 3 Entscheidungen, zuletzt 2016): »Reugeld kann auch bei einem Vorvertrag bedungen werden.« Nicht modelliert.
* **§ 937, OGH RS0014945** (`ECLI:AT:OGH0002:1983:RS0014945`, 4 Entscheidungen, zuletzt 1999): Ein Verzicht auf die Anfechtung des Vertrages aus einem sonstigen Grunde sei als allgemeiner unbestimmter Einwendungsverzicht unverbindlich und vermöge auch die Vertragsanfechtung wegen Irrtums nicht auszuschließen. Das ist ein Fall des Wortlauts (Einwendungen gegen die Gültigkeit).
* **§ 937, OGH RS0018774** (`ECLI:AT:OGH0002:1980:RS0018774`, 2 Entscheidungen, zuletzt 1990): »Der unbestimmte Verzicht auf alle, dem Bürgen nach dem Gesetze zustehenden Einwendungen ist unwirksam.« **RS0018776** (`ECLI:AT:OGH0002:1985:RS0018776`, 1 Entscheidung, 1985): »§ 937 ABGB wird auch bei Verzicht auf ein Recht angewendet.« Siehe Spannungen.
* **§ 937, OGH RS0014027, RS0122227, RS0117756** (je gelesen): Schuldbekenntnis ohne Rechtsgrund, Gutbuchung auf dem Konto, AGB der Telefondienste. Nicht modelliert.

## Spannungen

### § 937: Reichweite des Verzichts
**Art:** Ergänzung

**Wortlaut:** § 937 „Allgemeine, unbestimmte Verzichtleistungen auf Einwendungen gegen die Gültigkeit eines Vertrages sind ohne Wirkung.“ (`NOR12018663`)

**Rechtsprechung:** OGH RS0018774: »Der unbestimmte Verzicht auf alle, dem Bürgen nach dem Gesetze zustehenden Einwendungen ist unwirksam.« OGH RS0018776: »§ 937 ABGB wird auch bei Verzicht auf ein Recht angewendet.«

**Modell:** Der Wortlaut nennt nur Einwendungen gegen die Gültigkeit eines Vertrages; die Rechtsprechung wendet § 937 auch auf den unbestimmten Verzicht auf die Einwendungen des Bürgen und auf den Verzicht auf ein Recht an. Beide Lesarten sind als `LesartVerzicht937` geführt; sie weichen nur bei diesen beiden Gegenständen ab (`lesarten_verzicht_weichen_nur_ab`, `verzicht_beispiele`). Ob die Rechtssätze über die beiden genannten Gegenstände hinaus reichen, sagen sie nicht.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 936 Satz 2 sagt, auf die Vollziehung müsse „gedrungen“ werden. Was als Dringen gilt (Klage oder auch eine außergerichtliche Aufforderung), sagen die gelesenen Rechtssätze nicht. Das Modell nimmt den Tag des Dringens als Eingabe (Parameter gedrungenAm).
* § 936 Satz 2 nennt die Frist „in einem Jahre nach dem bedungenen Zeitpuncte“. Das Modell lässt sie am gleichnamigen Tag des folgenden Jahres enden (`plusJahre`, Annahme 4) und rechnet das Dringen am letzten Tag noch als rechtzeitig.
* § 936 Satz 1 verlangt, dass „sowohl die Zeit der Abschließung, als die wesentlichen Stücke“ bestimmt sind. RS0018034 geht weiter (alle wesentlichen Bestimmungen des Hauptvertrags); das Modell hält beides als Bestimmtheit der wesentlichen Stücke.

## Befunde

* **§ 936 Satz 1: Die Verabredung eines künftigen Vertrages ist nur verbindlich, wenn Zeit der Abschließung und wesentliche Stücke bestimmt sind und die Umstände inzwischen nicht so verändert wurden, dass der Zweck vereitelt oder das Zutrauen verloren wird (`verbindlich_gdw`, `unbestimmt_nicht_verbindlich`, `umstaende_veraendert_nicht_verbindlich`, `verbindlich_beispiele`).**
* **§ 936 Satz 2: Auf die Vollziehung muss längstens in einem Jahr nach dem bedungenen Zeitpunkt gedrungen werden, sonst ist das Recht erloschen (`dringen_am_letzten_tag`, `dringen_zu_spaet`, `ohne_dringen_nach_frist`, `ohne_dringen_in_frist`, `frist_beispiele`).**
* **§ 937: Allgemeine, unbestimmte Verzichtleistungen auf Einwendungen gegen die Gültigkeit eines Vertrages sind ohne Wirkung; ein bestimmter Verzicht nicht (`allgemeiner_verzicht_wirkungslos`, `bestimmter_verzicht_nicht_erfasst`, `lesarten_verzicht_weichen_nur_ab`, `verzicht_beispiele`).**

**Annahmen:** (1) Ob die Zeit der Abschließung und die wesentlichen Stücke bestimmt sind, ob der Zweck vereitelt oder das Zutrauen verloren wurde, ob der Verzicht allgemein und unbestimmt ist, sind Wertungen (`ja`, `nein`, `offen`). (2) Der bedungene Zeitpunkt, der Tag des Dringens und der Stichtag sind gültige Kalendertage und Eingaben. (3) Der Gegenstand des Verzichts (Einwendung gegen die Gültigkeit, Einwendung des Bürgen, Recht) ist eine Eingabe. (4) Die Jahresfrist endet am gleichnamigen Tag des Folgejahres (bei fehlendem Tag am Monatsletzten); der Fristablauf an einem Samstag, Sonntag oder Feiertag ist nicht modelliert (siehe `Grundlagen.Fristende`). (5) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 936: Die Einordnung als Vorvertrag, Option oder Hauptvertrag (RS0019140, RS0115633, RS0017974, RS0031487, RS0017217, RS0019117), die Rechtsfolge (Abschluss des Hauptvertrags, RS0019079), Reugeld (RS0017717), Schriftform bei Vorverträgen zu Wohnungseigentum, die Umstandsklausel bei Unterhaltsvergleichen (alle zehn Treffer der ersten Abfrage), die Clausula rebus sic stantibus im Einzelnen (RS0019195, RS0016413).
* § 937: Der Verzicht im Einzelfall, Schuldbekenntnisse (RS0014027), AGB-Kontrolle (RS0117756), Gutbuchungen (RS0122227).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 936, 937 ABGB, OGH RS0019160, RS0018780, RS0018776 | `verbindlich_gdw`, `dringen_am_letzten_tag`, `ohne_dringen_nach_frist`, `lesarten_verzicht_weichen_nur_ab`

namespace AustrianLawLean.ABGB.Vorvertrag

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Verbindlichkeit (§ 936 Satz 1) -/

/-- § 936 Satz 1: Die Verabredung ist nur verbindlich, wenn die Zeit der Abschließung (`zeitBestimmt`) und die wesentlichen Stücke (`stueckeBestimmt`) bestimmt sind und die Umstände inzwischen nicht so verändert wurden, dass der Zweck vereitelt (`zweckVereitelt`) oder das Zutrauen verloren wird (`zutrauenVerloren`). -/
def verbindlich936 (zeitBestimmt stueckeBestimmt zweckVereitelt zutrauenVerloren : Wertung) : Wertung :=
  (zeitBestimmt.und stueckeBestimmt).und (umstaende936 zweckVereitelt zutrauenVerloren).nicht
where
  /-- Die Umstände haben sich so verändert, dass der Zweck vereitelt oder das Zutrauen verloren wird. -/
  umstaende936 (zweckVereitelt zutrauenVerloren : Wertung) : Wertung := zweckVereitelt.oder zutrauenVerloren

/-- **Befund (§ 936 Satz 1):** Die Verabredung ist genau dann (feststehend) verbindlich, wenn Zeit und Stücke bestimmt sind und weder Zweck vereitelt noch Zutrauen verloren ist. -/
theorem verbindlich_gdw (a b c d : Wertung) :
    verbindlich936 a b c d = .ja ↔ a = .ja ∧ b = .ja ∧ c = .nein ∧ d = .nein := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [verbindlich936, verbindlich936.umstaende936, Wertung.und, Wertung.oder, Wertung.nicht]

/-- **Befund (§ 936 Satz 1):** Ist die Zeit der Abschließung oder sind die wesentlichen Stücke nicht bestimmt, ist die Verabredung nicht verbindlich. -/
theorem unbestimmt_nicht_verbindlich (c d : Wertung) :
    verbindlich936 .nein .ja c d = .nein ∧ verbindlich936 .ja .nein c d = .nein := by
  cases c <;> cases d <;> simp [verbindlich936, verbindlich936.umstaende936, Wertung.und, Wertung.oder, Wertung.nicht]

/-- **Befund (§ 936 Satz 1):** Haben sich die Umstände so verändert, dass der Zweck vereitelt wird oder das Zutrauen verloren geht, ist die Verabredung nicht verbindlich, auch wenn Zeit und Stücke bestimmt sind. -/
theorem umstaende_veraendert_nicht_verbindlich :
    verbindlich936 .ja .ja .ja .nein = .nein ∧ verbindlich936 .ja .ja .nein .ja = .nein := by
  decide

/-- Beispiele (Grenzen): alles bestimmt und unverändert: verbindlich; Umstände offen: offen. -/
theorem verbindlich_beispiele :
    verbindlich936 .ja .ja .nein .nein = .ja ∧ verbindlich936 .ja .ja .offen .nein = .offen := by
  decide

/-! ## Jahresfrist (§ 936 Satz 2) -/

/-- Stand des Rechts auf Vollziehung. -/
inductive Recht where
  /-- Es wurde rechtzeitig gedrungen: Das Recht ist gewahrt. -/
  | gewahrt
  /-- Die Frist läuft noch. -/
  | frist
  /-- Das Recht ist erloschen. -/
  | erloschen
  deriving DecidableEq, Repr

/-- § 936 Satz 2: Auf die Vollziehung muss längstens in einem Jahr nach dem bedungenen Zeitpunkt gedrungen werden; sonst ist das Recht erloschen. `gedrungenAm`: der Tag des Dringens, falls vorhanden; `stichtag`: der Tag der Betrachtung. Der Fristablauftag gehört noch zur Frist. -/
def recht936 (bedungen stichtag : Datum) (gedrungenAm : Option Datum) : Recht :=
  let ende := Datum.plusJahre bedungen 1
  match gedrungenAm with
  | some g => if Datum.le g ende then .gewahrt else .erloschen
  | none => if Datum.le stichtag ende then .frist else .erloschen

/-- **Befund (§ 936 Satz 2):** Wird am letzten Tag der Jahresfrist gedrungen, ist das Recht gewahrt. -/
theorem dringen_am_letzten_tag (b s : Datum) : recht936 b s (some (Datum.plusJahre b 1)) = .gewahrt := by
  have h : Datum.le (Datum.plusJahre b 1) (Datum.plusJahre b 1) = true := by
    simp [Datum.le]
  simp [recht936, h]

/-- **Befund (§ 936 Satz 2):** Wird erst nach dem letzten Tag gedrungen, ist das Recht erloschen. -/
theorem dringen_zu_spaet (b s g : Datum) (h : Datum.lt (Datum.plusJahre b 1) g = true) : recht936 b s (some g) = .erloschen := by
  have h' : Datum.le g (Datum.plusJahre b 1) = false := Datum.le_eq_false_of_lt g _ h
  simp [recht936, h']

/-- **Befund (§ 936 Satz 2):** Ohne Dringen ist das Recht nach Ablauf der Jahresfrist erloschen. -/
theorem ohne_dringen_nach_frist (b s : Datum) (h : Datum.lt (Datum.plusJahre b 1) s = true) : recht936 b s none = .erloschen := by
  have h' : Datum.le s (Datum.plusJahre b 1) = false := Datum.le_eq_false_of_lt s _ h
  simp [recht936, h']

/-- **Befund (§ 936 Satz 2):** Ohne Dringen läuft die Frist bis zum letzten Tag noch. -/
theorem ohne_dringen_in_frist (b s : Datum) (h : Datum.le s (Datum.plusJahre b 1) = true) : recht936 b s none = .frist := by
  simp [recht936, h]

/-- Beispiele (Grenzen): bedungener Zeitpunkt 15. 3. 2027: Dringen am 15. 3. 2028 gewahrt, am 16. 3. 2028 erloschen; ohne Dringen am 15. 3. 2028 noch Frist, am 16. 3. 2028 erloschen; bedungen 29. 2. 2028: Ende 28. 2. 2029 (Annahme 4). -/
theorem frist_beispiele :
    recht936 ⟨2027, 3, 15⟩ ⟨2028, 1, 1⟩ (some ⟨2028, 3, 15⟩) = .gewahrt ∧ recht936 ⟨2027, 3, 15⟩ ⟨2028, 1, 1⟩ (some ⟨2028, 3, 16⟩) = .erloschen ∧
    recht936 ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ none = .frist ∧ recht936 ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ none = .erloschen ∧
    recht936 ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ none = .frist ∧ recht936 ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ none = .erloschen := by
  decide +kernel

/-! ## Verzicht auf Einwendungen (§ 937) -/

/-- Gegenstand des Verzichts. -/
inductive Gegenstand where
  /-- Einwendungen gegen die Gültigkeit eines Vertrages. -/
  | gueltigkeit
  /-- Die dem Bürgen nach dem Gesetz zustehenden Einwendungen (RS0018774). -/
  | buergeneinwendungen
  /-- Ein Recht (RS0018776). -/
  | recht
  deriving DecidableEq, Repr

/-- Lesart zu § 937: Wortlaut oder mit RS0018774 und RS0018776. -/
inductive LesartVerzicht937 where
  | wortlaut
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 937: Ist der Verzicht allgemein (`allgemein`) und unbestimmt (`unbestimmt`) und betrifft er den Gegenstand, ist er ohne Wirkung. Ergebnis: Ist der Verzicht ohne Wirkung? -/
def ohneWirkung937 (l : LesartVerzicht937) (g : Gegenstand) (allgemein unbestimmt : Wertung) : Wertung :=
  let erfasst := match l, g with
    | .wortlaut, .gueltigkeit => true
    | .wortlaut, _ => false
    | .mitRechtsprechung, _ => true
  if erfasst then allgemein.und unbestimmt else .nein

/-- **Befund (§ 937):** Ein allgemeiner und unbestimmter Verzicht auf Einwendungen gegen die Gültigkeit eines Vertrages ist ohne Wirkung, in beiden Lesarten. -/
theorem allgemeiner_verzicht_wirkungslos (l : LesartVerzicht937) :
    ohneWirkung937 l .gueltigkeit .ja .ja = .ja := by
  cases l <;> decide

/-- **Befund (§ 937):** Ist der Verzicht bestimmt oder nicht allgemein, trifft § 937 keine Aussage (die Wirkung steht nicht fest, sie wird nicht verneint). -/
theorem bestimmter_verzicht_nicht_erfasst (l : LesartVerzicht937) (a : Wertung) :
    ohneWirkung937 l .gueltigkeit a .nein = .nein ∧ ohneWirkung937 l .gueltigkeit .nein a = .nein := by
  cases l <;> cases a <;> simp [ohneWirkung937, Wertung.und]

/-- **Befund (Lesarten zu § 937):** Die Lesarten weichen nur ab, wenn der Gegenstand nicht die Gültigkeit betrifft und der Verzicht nicht ausgeschlossen allgemein und unbestimmt ist. -/
theorem lesarten_verzicht_weichen_nur_ab (g : Gegenstand) (a u : Wertung)
    (h : ohneWirkung937 .wortlaut g a u ≠ ohneWirkung937 .mitRechtsprechung g a u) :
    g ≠ .gueltigkeit ∧ a ≠ .nein ∧ u ≠ .nein := by
  cases g <;> cases a <;> cases u <;> simp_all [ohneWirkung937, Wertung.und]

/-- Beispiele (Spannung zu RS0018774, RS0018776): Der unbestimmte allgemeine Verzicht auf die Einwendungen des Bürgen oder auf ein Recht: nach dem Wortlaut nicht erfasst, mit der Rechtsprechung ohne Wirkung. -/
theorem verzicht_beispiele :
    ohneWirkung937 .wortlaut .buergeneinwendungen .ja .ja = .nein ∧ ohneWirkung937 .mitRechtsprechung .buergeneinwendungen .ja .ja = .ja ∧
    ohneWirkung937 .wortlaut .recht .ja .ja = .nein ∧ ohneWirkung937 .mitRechtsprechung .recht .ja .ja = .ja := by
  decide

end AustrianLawLean.ABGB.Vorvertrag
