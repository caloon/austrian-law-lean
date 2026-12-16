import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter
import AustrianLawLean.UGB.OGAufloesung

/-!
# Anmeldung von Auflösung und Ausscheiden; Fortsetzung nach Insolvenz (§§ 143, 144 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 143 (`NOR40120179`), § 144 (`NOR40120180`).

Zitate:
* **§ 143 UGB:**
  * § 143 Abs 1: „Die Auflösung der Gesellschaft ist, wenn sie nicht in Folge der Eröffnung des Konkursverfahrens über das Vermögen der Gesellschaft eintritt, von sämtlichen Gesellschaftern zur Eintragung in das Firmenbuch anzumelden.“
  * § 143 Abs 2: „Das Gleiche gilt von dem Ausscheiden eines Gesellschafters aus der Gesellschaft.“
  * § 143 Abs 3: „Ist anzunehmen, dass der Tod eines Gesellschafters die Auflösung oder das Ausscheiden zur Folge gehabt hat, so kann die Eintragung auch ohne Mitwirkung der Erben bei der Anmeldung erfolgen, soweit einer solchen Mitwirkung besondere Hindernisse entgegenstehen.“
* **§ 144 UGB:**
  * § 144 Abs 1: „Ist die Gesellschaft durch die Eröffnung des Konkursverfahrens über ihr Vermögen aufgelöst, das Insolvenzverfahren aber durch Bestätigung eines Sanierungsplans (§ 152 IO) oder mit Einverständnis der Gläubiger (§ 123b IO) aufgehoben worden, so können die Gesellschafter die Fortsetzung der Gesellschaft beschließen.“
  * § 144 Abs 2: „Die Fortsetzung ist von sämtlichen Gesellschaftern zur Eintragung in das Firmenbuch anzumelden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 143 (0 Treffer), § 144 (0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur: Unter der Norm „UGB §143“ und „UGB §144“ ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die sie anders zitiert, ist nicht geprüft. Keine Rechtssätze gelesen.

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 143 Abs 1 und 2 verlangen die Anmeldung „von sämtlichen Gesellschaftern“; wer „sämtliche“ sind, wenn ein Gesellschafter verstorben ist oder ausscheidet, sagt Abs 3 nur für den Tod eines Gesellschafters. Für andere Hindernisse sagt die Vorschrift nichts; das Modell gibt dann `offen` (`eintragungOhneErben`), nicht `nein`.
* § 143 Abs 3: „Ist anzunehmen, dass der Tod ... zur Folge gehabt hat“ und „besondere Hindernisse“ sind Wertungen des Aufrufers; fehlt eine davon, folgt aus der Vorschrift nicht, dass die Mitwirkung der Erben erforderlich ist (`offen`).
* § 143 Abs 1 nimmt die Auflösung durch Konkurs der Gesellschaft aus; wer sie dann anmeldet, regelt die Vorschrift nicht (`Anmeldekreis.keineAnmeldungNachDieserNorm`).
* § 144 Abs 1 spricht von der Eröffnung des „Konkursverfahrens“ und der Aufhebung des „Insolvenzverfahrens“; das Modell liest beides als dasselbe Verfahren. § 131 Z 3 nennt daneben die Abänderung der Bezeichnung Sanierungsverfahren in Konkursverfahren, die Nichteröffnung und die Aufhebung mangels Vermögens; der Wortlaut der §§ 143 und 144 nennt nur die Eröffnung, die anderen Formen fallen danach nicht unter die Ausnahme (`OGAufloesung.Insolvenzereignis`, Satz `anmeldekreis_andere_insolvenzformen`). Die Wortlautfrage steht auch bei § 141. Mit welcher Mehrheit die Gesellschafter die Fortsetzung beschließen, sagt die Vorschrift nicht (nicht modelliert).
* § 144 Abs 1: Für andere Arten der Aufhebung als die zwei genannten sagt die Vorschrift nichts; das Modell gibt `Fortsetzungsrecht.nichtVon144Geregelt`, nicht „kein Fortsetzungsrecht“.

## Befunde

* **Anmeldung (`anmeldekreisAufloesung`, `anmeldekreis_beispiele`):** Die Auflösung und das Ausscheiden meldet jeweils der Kreis „sämtliche Gesellschafter“ an; bei Auflösung infolge Konkurses der Gesellschaft gilt die Vorschrift nicht.
* **Tod (`eintragungOhneErben`):** Die Eintragung ohne Mitwirkung der Erben ist nur bei beiden Voraussetzungen `ja`, sonst `offen`, nie `nein`.
* **Fortsetzung nach Konkurs (`fortsetzungNachKonkurs`, `konkurs_nur_ueber_144`):** Nach einer Aufhebung durch Sanierungsplan oder Einverständnis der Gläubiger kann die Fortsetzung beschlossen werden; § 141 erfasst diesen Fall ausdrücklich nicht (`fortsetzungsberechtigte`), wer ihn anmeldet, sagt § 144 Abs 2 (sämtliche Gesellschafter).

**Annahmen:**
* Die Aufhebung des Verfahrens wird als Tatsache übergeben (Art der Aufhebung); die Voraussetzungen der §§ 152 und 123b IO werden nicht geprüft.
* `Anmeldekreis` ist der Kreis derer, die die Anmeldung nach der Vorschrift vornehmen; ob die Anmeldung vollständig ist (alle haben mitgewirkt), ist Sache des Aufrufers.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 17 Mutanten, 16 gültig, 16 getötet, 0 überlebt, 1 ungültig (Fehler in einer Definition).
* Keine Überlebenden, keine Sätze ohne brechenden Mutanten.
* Handmutanten `anmeldekreisErloeschen`, `anmeldekreisHaftsumme` (kein gültiger automatischer Mutant): beide getötet.

## Nicht modelliert

* Das Verfahren der Firmenbucheintragung selbst und die Beschlussmehrheit nach § 144 Abs 1 (die Vorschrift nennt keine).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 143, 144 UGB (Anmeldung der Auflösung und des Ausscheidens, Fortsetzung nach Insolvenzverfahren) | `anmeldekreis_beispiele`, `anmeldekreis_andere_insolvenzformen`, `eintragung_ohne_erben_beispiele`, `eintragung_ohne_erben_nie_nein`, `anmeldung_fortsetzung_konkurs_beispiele`, `konkurs_nur_ueber_144`

namespace AustrianLawLean.UGB.AnmeldungAufloesungAusscheiden

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter (konkursDerGesellschaft)
open AustrianLawLean.UGB.OGAufloesung (Ereignis aufloesung)

/-- Wer eine Eintragung in das Firmenbuch anmeldet. -/
inductive Anmeldekreis where
  /-- Sämtliche Gesellschafter. -/
  | saemtlicheGesellschafter
  /-- Die Liquidatoren. -/
  | liquidatoren
  /-- Die Vorschrift regelt es nicht. -/
  | keineAnmeldungNachDieserNorm
  /-- Es liegt keine Auflösung nach § 131 vor; § 143 Abs 1 sagt dazu nichts. -/
  | keineAufloesung
  /-- Ob eine Auflösung vorliegt, hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 143 Abs 1: Die Auflösung der Gesellschaft ist von sämtlichen Gesellschaftern zur Eintragung anzumelden, wenn sie nicht infolge der Eröffnung des Konkursverfahrens über das Vermögen der Gesellschaft eintritt; für diesen Fall sagt die Vorschrift nichts. Das Ereignis ist das des § 131 (`OGAufloesung.aufloesung`); die anderen Formen der Z 3 nimmt der Wortlaut nicht aus (Wortlautlesart, Spannungen).
    @key p143/abs1 -/
def anmeldekreisAufloesung (e : Ereignis) : Anmeldekreis :=
  match aufloesung e with
  | .keinGrundNachP131 => .keineAufloesung
  | .offen => .offen
  | .aufgeloest => if konkursDerGesellschaft e then .keineAnmeldungNachDieserNorm else .saemtlicheGesellschafter

/-- § 143 Abs 2: Das Gleiche gilt von dem Ausscheiden eines Gesellschafters: Anmeldung durch sämtliche Gesellschafter.
    @key p143/abs2 -/
def anmeldekreisAusscheiden : Anmeldekreis := .saemtlicheGesellschafter

/-- § 143 Abs 3: Ist anzunehmen, dass der Tod eines Gesellschafters die Auflösung oder das Ausscheiden zur Folge gehabt hat, kann die Eintragung auch ohne Mitwirkung der Erben erfolgen, soweit besondere Hindernisse entgegenstehen:
    `ja`, wenn beide Wertungen `ja` sind; sonst `offen` (der Absatz sagt nicht, dass die Mitwirkung dann erforderlich ist).
    @key p143/abs3 -/
def eintragungOhneErben (todFolgeAnzunehmen besondereHindernisse : Wertung) : Wertung :=
  if todFolgeAnzunehmen = .ja && besondereHindernisse = .ja then .ja else .offen

/-- Art der Aufhebung des Insolvenzverfahrens über das Vermögen der Gesellschaft. -/
inductive Aufhebung where
  /-- Durch Bestätigung eines Sanierungsplans (§ 152 IO). -/
  | sanierungsplanBestaetigt
  /-- Mit Einverständnis der Gläubiger (§ 123b IO). -/
  | einverstaendnisGlaeubiger
  /-- Auf andere Weise. -/
  | andere
  deriving DecidableEq, Repr

/-- Ergebnis zu § 144 Abs 1. -/
inductive Fortsetzungsrecht where
  /-- Die Gesellschafter können die Fortsetzung beschließen. -/
  | besteht
  /-- Die Vorschrift sagt nichts. -/
  | nichtVon144Geregelt
  deriving DecidableEq, Repr

/-- § 144 Abs 1: Ist die Gesellschaft durch die Eröffnung des Konkursverfahrens aufgelöst und das Verfahren durch Bestätigung eines Sanierungsplans oder mit Einverständnis der Gläubiger aufgehoben worden, können die Gesellschafter die Fortsetzung beschließen;
    für andere Fälle sagt die Vorschrift nichts.
    @key p144/abs1 -/
def fortsetzungNachKonkurs (e : Ereignis) (a : Aufhebung) : Fortsetzungsrecht :=
  if aufloesung e = .aufgeloest && konkursDerGesellschaft e then
    match a with
    | .sanierungsplanBestaetigt | .einverstaendnisGlaeubiger => .besteht
    | .andere => .nichtVon144Geregelt
  else .nichtVon144Geregelt

/-- § 144 Abs 2: Die Fortsetzung ist von sämtlichen Gesellschaftern zur Eintragung anzumelden.
    @key p144/abs2 -/
def anmeldekreisFortsetzung : Anmeldekreis := .saemtlicheGesellschafter

/-! ## Sätze -/

/-- Anmeldekreis: Bei jeder Auflösung außer durch Konkurs der Gesellschaft sämtliche Gesellschafter, beim Ausscheiden ebenso, bei Konkurs der Gesellschaft keine Anmeldung nach dieser Norm, ohne Auflösung keine Aussage. -/
theorem anmeldekreis_beispiele :
    anmeldekreisAufloesung (.gesellschafterbeschluss .ja) = .saemtlicheGesellschafter ∧ anmeldekreisAufloesung (.todEinesGesellschafters false) = .saemtlicheGesellschafter ∧
    anmeldekreisAufloesung (.insolvenzGesellschaft (.konkurseroeffnung true)) = .keineAnmeldungNachDieserNorm ∧
    anmeldekreisAufloesung (.todEinesGesellschafters true) = .keineAufloesung ∧ anmeldekreisAufloesung (.kuendigung .offen) = .offen ∧
    anmeldekreisAusscheiden = .saemtlicheGesellschafter := by decide

/-- Wortlautlesart zu § 143 Abs 1: Nur die „Eröffnung des Konkursverfahrens“ ist ausgenommen; die anderen Formen der Z 3 (Abänderung, Nichteröffnung, Aufhebung mangels Vermögens, rechtskräftig) melden sämtliche Gesellschafter an. -/
theorem anmeldekreis_andere_insolvenzformen :
    anmeldekreisAufloesung (.insolvenzGesellschaft .abaenderungSanierungInKonkurs) = .saemtlicheGesellschafter ∧
    anmeldekreisAufloesung (.insolvenzGesellschaft (.nichteroeffnungMangelsVermoegen true)) = .saemtlicheGesellschafter ∧
    anmeldekreisAufloesung (.insolvenzGesellschaft (.aufhebungMangelsVermoegen true)) = .saemtlicheGesellschafter := by decide

/-- § 143 Abs 3: Ohne Mitwirkung der Erben nur bei beiden Voraussetzungen `ja`; fehlt eine, `offen`, auch wenn die andere feststeht (die Vorschrift sagt nicht `nein`). -/
theorem eintragung_ohne_erben_beispiele :
    eintragungOhneErben .ja .ja = .ja ∧ eintragungOhneErben .ja .nein = .offen ∧ eintragungOhneErben .nein .ja = .offen ∧
    eintragungOhneErben .offen .ja = .offen ∧ eintragungOhneErben .ja .offen = .offen := by decide

/-- § 143 Abs 3: Das Ergebnis ist nie `nein` (kein Umkehrschluss, dass die Mitwirkung der Erben erforderlich ist). -/
theorem eintragung_ohne_erben_nie_nein (a b : Wertung) : eintragungOhneErben a b ≠ .nein := by
  unfold eintragungOhneErben
  split <;> simp

/-- § 144 Abs 1: Aufhebung durch Sanierungsplan oder Einverständnis: Fortsetzungsrecht; andere Aufhebung oder keine Auflösung durch Konkurs: nicht geregelt. -/
theorem anmeldung_fortsetzung_konkurs_beispiele :
    fortsetzungNachKonkurs (.insolvenzGesellschaft (.konkurseroeffnung true)) .sanierungsplanBestaetigt = .besteht ∧
    fortsetzungNachKonkurs (.insolvenzGesellschaft (.konkurseroeffnung true)) .einverstaendnisGlaeubiger = .besteht ∧
    fortsetzungNachKonkurs (.insolvenzGesellschaft (.konkurseroeffnung true)) .andere = .nichtVon144Geregelt ∧
    fortsetzungNachKonkurs (.gesellschafterbeschluss .ja) .sanierungsplanBestaetigt = .nichtVon144Geregelt ∧
    fortsetzungNachKonkurs (.insolvenzGesellschaft (.konkurseroeffnung false)) .sanierungsplanBestaetigt = .nichtVon144Geregelt ∧
    fortsetzungNachKonkurs (.insolvenzGesellschaft .abaenderungSanierungInKonkurs) .sanierungsplanBestaetigt = .nichtVon144Geregelt := by decide

/-- Zusammenspiel von § 141 Abs 1 Satz 1, § 143 Abs 1 und § 144 Abs 1 am selben Ereignis (rechtskräftige Konkurseröffnung über die Gesellschaft, § 131 Z 3): Nicht § 141, keine Anmeldung nach § 143, aber das Fortsetzungsrecht nach § 144 bei Aufhebung durch Sanierungsplan. -/
theorem konkurs_nur_ueber_144 :
    AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter.fortsetzungsberechtigte (.insolvenzGesellschaft (.konkurseroeffnung true)) = .nichtNachParagraph141 ∧
    anmeldekreisAufloesung (.insolvenzGesellschaft (.konkurseroeffnung true)) = .keineAnmeldungNachDieserNorm ∧
    fortsetzungNachKonkurs (.insolvenzGesellschaft (.konkurseroeffnung true)) .sanierungsplanBestaetigt = .besteht := by decide

/-- § 144 Abs 2 und § 143: Die Anmeldung der Fortsetzung wie die der Auflösung durch sämtliche Gesellschafter. -/
theorem anmeldung_fortsetzung : anmeldekreisFortsetzung = anmeldekreisAusscheiden := rfl

end AustrianLawLean.UGB.AnmeldungAufloesungAusscheiden
