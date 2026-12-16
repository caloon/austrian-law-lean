import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.AnmeldungAufloesungAusscheiden

/-!
# Anmeldung des Erlöschens, Verwahrung der Bücher, andere Art der Auseinandersetzung (§§ 157, 158 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 157 (`NOR40069897`), § 158 (`NOR40069898`).

Zitate:
* **§ 157 UGB:**
  * § 157 Abs 1: „Nach der Beendigung der Liquidation ist das Erlöschen der Firma von den Liquidatoren zur Eintragung in das Firmenbuch anzumelden.“
  * § 157 Abs 2 Satz 1: „Die Bücher und Papiere der aufgelösten Gesellschaft werden einem der Gesellschafter oder einem Dritten in Verwahrung gegeben.“
  * § 157 Abs 2 Satz 2: „Der Gesellschafter oder der Dritte wird in Ermangelung einer Verständigung durch das Gericht bestimmt, in dessen Sprengel die Gesellschaft ihren Sitz hat.“
  * § 157 Abs 3: „Die Gesellschafter und deren Erben behalten das Recht auf Einsicht und Benutzung der Bücher und Papiere.“
* **§ 158 UGB:**
  * § 158: „Vereinbaren die Gesellschafter statt der Liquidation eine andere Art der Auseinandersetzung, so finden, solange noch ungeteiltes Gesellschaftsvermögen vorhanden ist, im Verhältnisse zu Dritten die für die Liquidation geltenden Vorschriften entsprechende Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 157 (0 Treffer), § 158 (0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur: Unter den Normen „UGB §157“ und „UGB §158“ ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die sie anders zitiert, ist nicht geprüft. Keine Rechtssätze gelesen.

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 157 Abs 1 verlangt die Anmeldung des Erlöschens „nach der Beendigung der Liquidation“ durch die Liquidatoren (anders als § 148 Abs 1, wo sämtliche Gesellschafter anmelden). Ob vor der Beendigung schon eine Anmeldung zulässig oder fällig ist, sagt der Absatz nicht; das Modell gibt dann `offen` (`erloeschenAnzumelden`).
* § 157 Abs 2 Satz 1 sagt, wer die Bücher und Papiere verwahrt (ein Gesellschafter oder ein Dritter), aber nicht, wer sie in Verwahrung gibt; Satz 2 nennt die „Verständigung“, ohne zu sagen, unter wem. Das Modell nimmt die Verständigung als Tatsache.
* § 157 Abs 3 sagt, die Gesellschafter und deren Erben „behalten“ das Recht auf Einsicht und Benutzung; für andere Personen (etwa Gläubiger, den Verwahrer) sagt die Vorschrift nichts (`offen`).
* § 158: Wie weit „entsprechende Anwendung“ der Liquidationsvorschriften im Verhältnis zu Dritten reicht (welche Vorschriften), sagt der Wortlaut nicht; das Modell führt nur, dass sie anzuwenden sind (`ja`), nicht welche. Wann das Gesellschaftsvermögen „ungeteilt“ ist, ist eine Tatfrage.

## Befunde

* **Erlöschen (`anmeldekreisErloeschen`, `erloeschen157_erloeschen_beispiele`):** Anmelden müssen die Liquidatoren, nicht die Gesellschafter; das unterscheidet § 157 von § 148 (`anmeldekreise_verschieden`).
* **Bücher (`verwahrung`):** Verwahrt werden sie von einem Gesellschafter oder Dritten; ohne Verständigung bestimmt ihn das Gericht des Sitzes.
* **Einsicht (`einsichtsrecht`):** Gesellschafter und ihre Erben behalten das Recht; für andere Personen ist es offen, nicht „nein“.
* **Andere Auseinandersetzung (`liquidationsvorschriftenGegenueberDritten`):** Solange noch ungeteiltes Vermögen vorhanden ist, gelten im Verhältnis zu Dritten die Liquidationsvorschriften entsprechend; unter den Gesellschaftern sagt § 158 nichts.

**Annahmen:**
* Die Beendigung der Liquidation (§ 157 Abs 1) und die Verständigung der Gesellschafter über den Verwahrer (§ 157 Abs 2) sind Tatsachen im Sachverhalt.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 18 Mutanten, 17 gültig, 17 getötet, 0 überlebt, 1 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: `anmeldekreise_verschieden` (Strukturbeweis über zwei Konstanten; `anmeldekreisErloeschen` ist eine Konstante ohne Werkzeug-Mutanten, siehe Handmutant).
* Von Hand geschriebene Mutanten für Definitionen ohne gültigen Werkzeug-Mutanten (je eine Abwandlung der Definition, alle von einem Beispielsatz getötet, einzeln übersetzt und geprüft): `anmeldekreisErloeschen` (Gesellschafter statt Liquidatoren), getötet von `erloeschen157_erloeschen_beispiele`.

## Nicht modelliert

* Das Verfahren der Eintragung des Erlöschens, die Dauer der Aufbewahrung der Bücher (die Vorschrift nennt keine) und die Einzelheiten der entsprechenden Anwendung nach § 158.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 157, 158 UGB (Anmeldung des Erlöschens, Verwahrung der Bücher, Einsichtsrecht) | `erloeschen157_erloeschen_beispiele`, `anmeldekreise_verschieden`, `verwahrung_beispiele`, `erloeschen157_einsicht_beispiele`, `einsicht_nie_nein`, `andere_art_beispiele`

namespace AustrianLawLean.UGB.AnmeldungErloeschensEinsichtsrecht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.AnmeldungAufloesungAusscheiden (Anmeldekreis anmeldekreisAusscheiden)

/-! ## § 157: Erlöschen und Bücher -/

/-- § 157 Abs 1: Der Kreis, der das Erlöschen der Firma anmeldet: die Liquidatoren.
    @key p157/abs1 -/
def anmeldekreisErloeschen : Anmeldekreis := .liquidatoren

/-- § 157 Abs 1: Nach der Beendigung der Liquidation ist das Erlöschen der Firma zur Eintragung anzumelden (`ja`); vor der Beendigung sagt der Absatz nichts (`offen`).
    @key p157/abs1 -/
def erloeschenAnzumelden (liquidationBeendet : Bool) : Wertung := if liquidationBeendet then .ja else .offen

/-- Wer die Bücher und Papiere verwahrt. -/
inductive Verwahrer where
  /-- Einer der Gesellschafter. -/
  | gesellschafter
  /-- Ein Dritter. -/
  | dritter
  deriving DecidableEq, Repr

/-- Wie der Verwahrer bestimmt wird. -/
inductive Bestimmung where
  /-- Durch Verständigung der Beteiligten. -/
  | verstaendigung
  /-- Durch das Gericht, in dessen Sprengel die Gesellschaft ihren Sitz hat. -/
  | gerichtDesSitzes
  deriving DecidableEq, Repr

/-- Verwahrung der Bücher und Papiere. -/
structure Verwahrung where
  verwahrer : Verwahrer
  bestimmung : Bestimmung
  deriving DecidableEq, Repr

/-- § 157 Abs 2: Die Bücher und Papiere der aufgelösten Gesellschaft werden einem der Gesellschafter oder einem Dritten in Verwahrung gegeben (Satz 1); der Gesellschafter oder Dritte wird in Ermangelung einer Verständigung durch das Gericht bestimmt,
    in dessen Sprengel die Gesellschaft ihren Sitz hat (Satz 2).
    @key p157/abs2/satz1
    @key p157/abs2/satz2 -/
def verwahrung (verstaendigung : Bool) (v : Verwahrer) : Verwahrung :=
  { verwahrer := v, bestimmung := if verstaendigung then .verstaendigung else .gerichtDesSitzes }

/-- Person, die Einsicht verlangt. -/
inductive Person where
  /-- Ein Gesellschafter der aufgelösten Gesellschaft. -/
  | gesellschafter
  /-- Der Erbe eines Gesellschafters. -/
  | erbeEinesGesellschafters
  /-- Der Verwahrer, der Dritter ist. -/
  | verwahrerDritter
  /-- Jede andere Person. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 157 Abs 3: Die Gesellschafter und deren Erben behalten das Recht auf Einsicht und Benutzung der Bücher und Papiere (`ja`); für andere Personen sagt die Vorschrift nichts (`offen`, nicht `nein`).
    @key p157/abs3 -/
def einsichtsrecht (p : Person) : Wertung :=
  match p with
  | .gesellschafter | .erbeEinesGesellschafters => .ja
  | .verwahrerDritter | .sonstiger => .offen

/-! ## § 158: Andere Art der Auseinandersetzung -/

/-- Verhältnis, in dem die Liquidationsvorschriften zur Anwendung kommen. -/
inductive Verhaeltnis where
  /-- Im Verhältnis zu Dritten. -/
  | zuDritten
  /-- Unter den Gesellschaftern. -/
  | untereinander
  deriving DecidableEq, Repr

/-- § 158: Vereinbaren die Gesellschafter statt der Liquidation eine andere Art der Auseinandersetzung, finden, solange noch ungeteiltes Gesellschaftsvermögen vorhanden ist, im Verhältnis zu Dritten die für die Liquidation geltenden Vorschriften entsprechende Anwendung (`ja`);
    in allen anderen Fällen sagt die Vorschrift nichts (`offen`).
    @key p158/t1 -/
def liquidationsvorschriftenGegenueberDritten (andereArtVereinbart ungeteiltesVermoegenVorhanden : Bool) (v : Verhaeltnis) : Wertung :=
  if andereArtVereinbart && ungeteiltesVermoegenVorhanden && v = .zuDritten then .ja else .offen

/-! ## Sätze -/

/-- § 157 Abs 1: Nach der Beendigung anzumelden, vorher offen; die Liquidatoren melden an. -/
theorem erloeschen157_erloeschen_beispiele :
    erloeschenAnzumelden true = .ja ∧ erloeschenAnzumelden false = .offen ∧ anmeldekreisErloeschen = .liquidatoren := by decide

/-- Das Erlöschen melden die Liquidatoren an, Auflösung und Ausscheiden (§ 143) sämtliche Gesellschafter: Die Kreise sind verschieden. -/
theorem anmeldekreise_verschieden : anmeldekreisErloeschen ≠ anmeldekreisAusscheiden := by decide

/-- § 157 Abs 2: Mit Verständigung bestimmt sie den Verwahrer, ohne bestimmt ihn das Gericht des Sitzes. -/
theorem verwahrung_beispiele :
    verwahrung true .gesellschafter = ⟨.gesellschafter, .verstaendigung⟩ ∧ verwahrung false .dritter = ⟨.dritter, .gerichtDesSitzes⟩ ∧
    verwahrung true .dritter = ⟨.dritter, .verstaendigung⟩ ∧ verwahrung false .gesellschafter = ⟨.gesellschafter, .gerichtDesSitzes⟩ := by decide

/-- § 157 Abs 3: Gesellschafter und Erben `ja`, andere `offen`. -/
theorem erloeschen157_einsicht_beispiele :
    einsichtsrecht .gesellschafter = .ja ∧ einsichtsrecht .erbeEinesGesellschafters = .ja ∧ einsichtsrecht .verwahrerDritter = .offen ∧ einsichtsrecht .sonstiger = .offen := by decide

/-- § 157 Abs 3: Das Ergebnis ist nie `nein` (kein Umkehrschluss, dass andere Personen kein Einsichtsrecht hätten). -/
theorem einsicht_nie_nein (p : Person) : einsichtsrecht p ≠ .nein := by
  cases p <;> decide

/-- § 158: Nur bei vereinbarter anderer Art, ungeteiltem Vermögen und im Verhältnis zu Dritten `ja` (Grenzfälle beidseitig); sonst `offen`. -/
theorem andere_art_beispiele :
    liquidationsvorschriftenGegenueberDritten true true .zuDritten = .ja ∧ liquidationsvorschriftenGegenueberDritten true false .zuDritten = .offen ∧
    liquidationsvorschriftenGegenueberDritten false true .zuDritten = .offen ∧ liquidationsvorschriftenGegenueberDritten true true .untereinander = .offen := by decide

end AustrianLawLean.UGB.AnmeldungErloeschensEinsichtsrecht
