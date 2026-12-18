import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Offene Gesellschaft: Auflösungsgründe, Kündigung und gerichtliche Auflösung (§§ 131 bis 134 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 131 (`NOR40167589`), § 132 (`NOR40069848`), § 133 (`NOR40165288`), § 134 (`NOR40069850`).

Der vierte Titel regelt, wann die offene Gesellschaft aufgelöst wird: nach der Liste des § 131 (Zeitablauf, Beschluss, Insolvenz der Gesellschaft oder eines Gesellschafters, Tod, Kündigung, gerichtliche Entscheidung), durch Kündigung zum Ende eines Geschäftsjahres mit sechs Monaten Vorlauf (§ 132) oder durch gerichtliche Entscheidung bei wichtigem Grund (§ 133); § 134 stellt die Gesellschaft auf Lebenszeit und die stillschweigend fortgesetzte einer Gesellschaft auf unbestimmte Zeit gleich. Die Folgen der Auflösung (Abwicklung, Liquidation) stehen in den folgenden Paragraphen, die dieses Paket nicht abdeckt.

Zitate:
* **§ 131 UGB:**
  * § 131 Satz 1: „Die offene Gesellschaft wird aufgelöst:“
  * § 131 Z 1: „durch den Ablauf der Zeit, für welche sie eingegangen ist;“
  * § 131 Z 2: „durch Beschluß der Gesellschafter;“
  * § 131 Z 3: „durch die rechtskräftige Eröffnung des Konkursverfahrens über das Vermögen der Gesellschaft, durch die Abänderung der Bezeichnung Sanierungsverfahren in Konkursverfahren oder durch die rechtskräftige Nichteröffnung oder Aufhebung des Insolvenzverfahrens mangels kostendeckenden Vermögens;“
  * § 131 Z 4: „durch den Tod eines Gesellschafters, sofern sich aus dem Gesellschaftsvertrag nichts anderes ergibt;“
  * § 131 Z 5: „durch die rechtskräftige Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters, durch die Abänderung der Bezeichnung Sanierungsverfahren in Konkursverfahren oder durch die rechtskräftige Nichteröffnung oder Aufhebung des Insolvenzverfahrens mangels kostendeckenden Vermögens;“
  * § 131 Z 6: „durch Kündigung oder durch gerichtliche Entscheidung.“
* **§ 132 UGB:**
  * § 132 Abs 1: „Die Kündigung eines Gesellschafters kann, wenn die Gesellschaft für unbestimmte Zeit eingegangen ist, nur für den Schluß eines Geschäftsjahrs erfolgen; sie muß mindestens sechs Monate vor diesem Zeitpunkte stattfinden.“
  * § 132 Abs 2: „Eine Vereinbarung, durch die das Kündigungsrecht ausgeschlossen oder in anderer Weise als durch angemessene Verlängerung der Kündigungsfrist erschwert wird, ist nichtig.“
* **§ 133 UGB:**
  * § 133 Abs 1: „Aufgrund der Klage eines Gesellschafters kann die Auflösung der Gesellschaft vor dem Ablaufe der für ihre Dauer bestimmten Zeit oder bei einer für unbestimmte Zeit eingegangenen Gesellschaft ohne Kündigung durch gerichtliche Entscheidung ausgesprochen werden, wenn ein wichtiger Grund vorliegt.“
  * § 133 Abs 2: „Ein solcher Grund ist insbesondere vorhanden, wenn ein anderer Gesellschafter eine ihm nach dem Gesellschaftsvertrag obliegende wesentliche Verpflichtung vorsätzlich oder aus grober Fahrlässigkeit verletzt oder wenn die Erfüllung einer solchen Verpflichtung unmöglich wird.“
  * § 133 Abs 3: „Eine Vereinbarung, durch welche das Recht des Gesellschafters, die Auflösung der Gesellschaft zu verlangen, ausgeschlossen oder diesen Vorschriften zuwider beschränkt wird, ist nichtig.“
* **§ 134 UGB:**
  * § 134: „Eine Gesellschaft, die für die Lebenszeit eines Gesellschafters eingegangen ist oder nach dem Ablaufe der für ihre Dauer bestimmten Zeit stillschweigend fortgesetzt wird, steht im Sinne der Vorschriften der §§ 132, 133 einer für unbestimmte Zeit eingegangenen Gesellschaft gleich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 131 (2 Treffer), § 132 (0), § 133 (0), § 134 (0). Nicht abgefragt: VwGH und VfGH.
* **RS0061918** (`ECLI:AT:OGH0002:1956:RS0061918`, 3Ob450/56; 6Ob11/91; 7Ob183/03t; 7Ob50/04k; 6Ob60/17t; 2017-05-29), zu § 131 Z 5: »Der Konkurs über das Vermögen eines Kommanditisten führt zur Auflösung der Gesellschaft, es sei denn, der Gesellschaftsvertrag enthält die Bestimmung, daß der in Konkurs verfallene Gesellschafter auszuscheiden hat.« Das geht über den Wortlaut der Z 5 hinaus (Z 5 nennt die Ausnahme nicht); das Modell nimmt die Ausnahme als Eingabe (`OGAufloesung.aufloesung`, Ereignis `insolvenzGesellschafter`) und kennzeichnet sie als Rechtsprechungssatz. Der Rechtssatz betrifft den Kommanditisten; die Übertragung auf die offene Gesellschaft ist Analogie, nicht belegt.
* **RS0132580** (`ECLI:AT:OGH0002:2019:RS0132580`, 6Ob55/18h; 2019-01-24), zu § 131: Rechtssatz zu diskriminierenden Geschlechterklauseln im Gesellschaftsvertrag einer Kommanditgesellschaft (§ 879 ABGB); betrifft nicht die Auflösungsgründe, nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 131 Satz 1: „wird aufgelöst“ nennt Gründe, ohne zu sagen, dass es keine anderen gibt; für ein Ereignis außerhalb der Liste gibt das Modell kein Auflösungsgrund nach § 131, nicht „keine Auflösung“.
* § 131 Z 1 und § 134: Läuft die Zeit ab und wird die Gesellschaft stillschweigend fortgesetzt, behandelt § 134 sie für die §§ 132 und 133 wie eine Gesellschaft auf unbestimmte Zeit. Ob dann dennoch die Auflösung nach Z 1 eintritt, sagt der Text nicht; das Modell gibt `offen` (`OGAufloesung.og_aufloesung_aufloesung_beispiele`).
* § 131 Z 3 und 5: Die vier Formen („rechtskräftige Eröffnung“, „Abänderung der Bezeichnung“, „rechtskräftige Nichteröffnung“, „Aufhebung“) lösen auf; andere Insolvenzereignisse (etwa die Eröffnung ohne Rechtskraft) nennt der Text nicht und das Modell wertet sie als kein Grund nach Z 3 oder 5.
* § 131 Z 4: „sofern sich aus dem Gesellschaftsvertrag nichts anderes ergibt“: Der Vertrag kann etwas anderes bestimmen (Fortsetzung mit den Erben, Ausscheiden); das Modell nimmt das als Eingabe.
* § 131 Z 6: Die Kündigung löst auf, wenn sie nach § 132 zulässig und rechtzeitig ist; die Wertung wird in das Ereignis übernommen.
* § 132 Abs 1: „mindestens sechs Monate vor diesem Zeitpunkte“ ist eine zurückgerechnete Frist (vom Schluss des Geschäftsjahres). Art 1 Abs 1 EuFrÜb nimmt zurückberechnete Fristen aus, Art 5 gilt also nicht; für rückzurechnende materiellrechtliche Fristen des Privatrechts gelten die §§ 902 bis 904 ABGB. Wie ein Ende an einem freien Tag zurückzurechnen ist, ließ der OGH offen (10 ObS 90/20p, Rn 25: ‚spiegelbildliche‘ Anwendung des § 903 Satz 3 ABGB, also der **vorangehende** Werktag, nach den Vorinstanzen und der überwiegenden Lehre; so die Darstellung in `Grundlagen.Fristende`). Das Modell rechnet den spätesten rechnerischen Tag (`Datum.plusMonate` mit Klemmregel, § 902 Abs 2 ABGB: Kündigung zum 31. 12. spätestens am 30. 6.) und kennt zwei Lesarten (`Fristfunktion.rueckwaerts`): das rechnerische Ende (der freie Tag ändert nichts) und der vorangehende Werktag; dazwischen gibt es `Wertung.offen` (wie bei § 113 Abs 3 in `OGGesellschafterpflichten`). Der nächste Werktag ist keine Lesart: Eine Kündigung, die erst dann zugeht, ist jedenfalls verspätet. Der Samstag zählt dabei als Werktag (wie in § 903 Satz 3 ABGB): Fällt der späteste Tag auf einen Samstag, lassen beide Lesarten ihn stehen. Beispiel: Schluss 31. 12. 2029, spätester rechnerischer Tag Samstag, 30. 6. 2029; eine Kündigung bis Samstag, 30. 6. 2029 ist `Wertung.ja`, am Montag, 2. 7. 2029 `Wertung.nein`. Schluss 31. 12. 2024, spätester Tag Sonntag, 30. 6. 2024: bis zum Samstag, 29. 6. `ja`, am Sonntag `offen`, am Montag, 1. 7. `nein`. Dass für rückzurechnende materiellrechtliche Fristen des Privatrechts die §§ 902 bis 904 ABGB gelten, sagt RS0116194.
* § 132 Abs 1: „nur für den Schluß eines Geschäftsjahrs erfolgen“ und „sie muß mindestens sechs Monate vor diesem Zeitpunkte stattfinden“ nennen notwendige Bedingungen und sagt nicht, dass sie genügen: Fehlt eine, ist das Ergebnis `Wertung.nein`; sind beide erfüllt, `Wertung.offen` (kein Umkehrschluss).
* § 132 Abs 1: „Gesellschaft für unbestimmte Zeit“: Für eine befristete Gesellschaft sagt § 132 Abs 1 nichts (`Wertung.offen`); § 134 stellt die Gesellschaft auf Lebenszeit und die stillschweigend fortgesetzte gleich.
* § 132 Abs 2: „angemessene Verlängerung der Kündigungsfrist“ ist eine Wertung; eine unangemessene Verlängerung ist eine Erschwerung „in anderer Weise“ und nichtig.
* § 133 Abs 1: „wichtiger Grund“ ist eine Wertung; die Entscheidung trifft das Gericht („kann … ausgesprochen werden“). Das Modell prüft die Voraussetzungen, nicht die Entscheidung. Für andere Kläger als Gesellschafter sagt Abs 1 nichts (`offen`).
* § 133 Abs 2: Die Beispiele („insbesondere“) sind wichtige Gründe; weitere sind möglich. Das Beispiel „wesentliche Verpflichtung“ ist eine Wertung, Vorsatz oder grobe Fahrlässigkeit ist feststehende Eingabe, die Unmöglichkeit der Erfüllung ersetzt das Verschulden.
* § 133 Abs 3: „diesen Vorschriften zuwider beschränkt“ ist eine Wertung; der Ausschluss des Rechts ist nichtig, eine Beschränkung nur, wenn sie den Vorschriften zuwiderläuft.

## Befunde

* **Auflösungsgründe der Liste mit den Ausnahmen (Zeitablauf, Beschluss, Insolvenz, Tod, Kündigung, Entscheidung) (`OGAufloesung.og_aufloesung_aufloesung_beispiele`, `OGAufloesung.og_aufloesung_insolvenz_beispiele`).**
* **Kündigung nur zum Schluss des Geschäftsjahres mit sechs Monaten Vorlauf, beidseitige Grenzfälle, Gleichstellung nach § 134 (`OGAufloesung.og_aufloesung_kuendigung_beispiele`, `OGAufloesung.og_aufloesung_dauer_beispiele`).**
* **Erschwerung des Kündigungsrechts nichtig, Auflösung durch Gericht bei wichtigem Grund, Abrede nichtig (`OGAufloesung.erschwerung_beispiele`, `OGAufloesung.wichtiger_grund_beispiele`, `OGAufloesung.og_aufloesung_klage_beispiele`, `OGAufloesung.og_aufloesung_abrede_beispiele`).**

**Annahmen:** (1) Die Kündigung wirkt zum Tag des Zugangs; der Schluss des Geschäftsjahres ist ein Datum. (2) Wertungen („wichtiger Grund“, „wesentlich“, „angemessen“, „zuwider“) sind Eingaben oder bleiben `offen`; Tatsachen („Vorsatz“, „Rechtskraft“, „vertragliches Ausscheiden“) sind feststehende Eingaben. (3) Die Ausnahme im Gesellschaftsvertrag nach RS0061918 gilt hier auch für die offene Gesellschaft (Annahme, Analogie).

## Mutationstest

Geprüft am 16. Dezember 2026 und nach der Umstellung auf `Fristfunktion.rueckwaerts` am 18. Dezember 2026 mit `tools/mutiere.py`: 54 Mutanten, 48 gültig, 44 getötet, 4 überlebt, 6 ungültig. Die Überlebenden sind gleichwertig: Der Suchlauf in `spaetesterKuendigungstag` hat 400 Schritte Vorrat, gebraucht werden höchstens rund 190, ein Schritt mehr oder weniger ändert nichts (zwei Mutanten); `kuendigungsfristEnde` mit `argKalender .ja` statt `.offen` ändert nichts, weil die Rückwärtsrechnung (`vorangehenderWerktag`) den Karfreitag nicht als freien Tag kennt und die Wertung zur Notifikation dort keine Rolle spielt; `kuendigungZulaessig` vertauscht die Argumente von `Wertung.und` (kommutativ). Für `kuendigungRechtzeitig` gab es keinen gültigen Werkzeug-Mutanten; Handmutant (Tag um 30 verschoben) wird getötet. Alle Sätze haben einen brechenden Mutanten. Ungültige Mutanten übersetzen nicht und zählen nicht.

## Nicht modelliert

* Keine: Alle Absätze und Sätze der §§ 131 bis 134 sind einer Definition zugeordnet. Die Entscheidung des Gerichts, die Abwicklung und die Folgen der Auflösung stehen außerhalb dieser Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 131 bis 134 UGB (Auflösungsgründe, Kündigung zum Geschäftsjahresschluss mit sechs Monaten, wichtiger Grund, Dauer), OGH RS0061918 | `og_aufloesung_aufloesung_beispiele`, `og_aufloesung_insolvenz_beispiele`, `og_aufloesung_kuendigung_beispiele`, `erschwerung_beispiele`, `wichtiger_grund_beispiele`

namespace AustrianLawLean.UGB.OGAufloesung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende argKalender)

/-! ## § 131: Auflösungsgründe -/

/-- Die Formen der Insolvenz, die § 131 Z 3 und 5 nennen, und sonstige Ereignisse. -/
inductive Insolvenzereignis where
  /-- Die Eröffnung des Konkursverfahrens; `rechtskraeftig` sagt, ob sie rechtskräftig ist. -/
  | konkurseroeffnung (rechtskraeftig : Bool)
  /-- Die Abänderung der Bezeichnung Sanierungsverfahren in Konkursverfahren. -/
  | abaenderungSanierungInKonkurs
  /-- Die Nichteröffnung des Insolvenzverfahrens mangels kostendeckenden Vermögens; `rechtskraeftig`. -/
  | nichteroeffnungMangelsVermoegen (rechtskraeftig : Bool)
  /-- Die Aufhebung des Insolvenzverfahrens mangels kostendeckenden Vermögens; `rechtskraeftig`. -/
  | aufhebungMangelsVermoegen (rechtskraeftig : Bool)
  /-- Ein anderes Insolvenzereignis. -/
  | andere
  deriving DecidableEq, Repr

/-- Ob das Insolvenzereignis zu den Gründen der Z 3 und Z 5 gehört: die rechtskräftige Eröffnung, die Abänderung, die rechtskräftige Nichteröffnung, die rechtskräftige Aufhebung.
    @key p131/z3, p131/z5 -/
def Insolvenzereignis.istGrund : Insolvenzereignis → Bool
  | .konkurseroeffnung r => r
  | .abaenderungSanierungInKonkurs => true
  | .nichteroeffnungMangelsVermoegen r => r
  | .aufhebungMangelsVermoegen r => r
  | .andere => false

/-- Die Ereignisse, deren Auflösungswirkung § 131 regelt. -/
inductive Ereignis where
  /-- Z 1: Ablauf der Zeit, für die die Gesellschaft eingegangen ist; `stillschweigendFortgesetzt` (§ 134). -/
  | zeitablauf (stillschweigendFortgesetzt : Bool)
  /-- Z 2: Beschluss der Gesellschafter (die Wertung sagt, ob ein wirksamer Beschluss gefasst ist, Modul `OGBeschlussfassung`). -/
  | gesellschafterbeschluss (gefasst : Wertung)
  /-- Z 3: Insolvenzereignis über das Vermögen der Gesellschaft. -/
  | insolvenzGesellschaft (ereignis : Insolvenzereignis)
  /-- Z 4: Tod eines Gesellschafters; `vertraglichAnderes`: der Gesellschaftsvertrag bestimmt etwas anderes. -/
  | todEinesGesellschafters (vertraglichAnderes : Bool)
  /-- Z 5: Insolvenzereignis über das Vermögen eines Gesellschafters; `vertraglichesAusscheiden`: der Vertrag bestimmt, dass er ausscheidet (RS0061918). -/
  | insolvenzGesellschafter (ereignis : Insolvenzereignis) (vertraglichesAusscheiden : Bool)
  /-- Z 6: Kündigung; die Wertung sagt, ob sie wirksam ist (§ 132). -/
  | kuendigung (wirksam : Wertung)
  /-- Z 6: Gerichtliche Entscheidung (§ 133); `ergangen` sagt, ob sie ergangen ist. -/
  | gerichtlicheEntscheidung (ergangen : Bool)
  /-- Ein anderes Ereignis. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Der Ausgang der Prüfung. -/
inductive Ausgang where
  /-- Die Gesellschaft wird nach § 131 aufgelöst. -/
  | aufgeloest
  /-- Das Ereignis ist kein Auflösungsgrund nach § 131 (ob andere Vorschriften auflösen, bleibt offen). -/
  | keinGrundNachP131
  /-- Das hängt von einer offenen Frage ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Ausgang aus einer Bedingung. -/
def Ausgang.ofBool (b : Bool) : Ausgang := if b then .aufgeloest else .keinGrundNachP131

/-- § 131: Die offene Gesellschaft wird aufgelöst durch den Ablauf der Zeit (Z 1), durch Beschluss der Gesellschafter (Z 2), durch die rechtskräftige Konkurseröffnung, die Abänderung oder die
    rechtskräftige Nichteröffnung oder Aufhebung mangels kostendeckenden Vermögens (Z 3, über die Gesellschaft; Z 5, über einen Gesellschafter), durch den Tod eines Gesellschafters, sofern sich aus
    dem Vertrag nichts anderes ergibt (Z 4), durch Kündigung oder durch gerichtliche Entscheidung (Z 6). Bei stillschweigender Fortsetzung nach Zeitablauf ist das Ergebnis offen (§ 134).
    Nach RS0061918 gilt Z 5 nicht, wenn der Vertrag das Ausscheiden bestimmt.
    @key p131/t1/satz1, p131/z1, p131/z2, p131/z3, p131/z4, p131/z5, p131/z6 -/
def aufloesung : Ereignis → Ausgang
  | .zeitablauf fortgesetzt => if fortgesetzt then .offen else .aufgeloest
  | .gesellschafterbeschluss gefasst =>
    match gefasst with
    | .ja => .aufgeloest
    | .nein => .keinGrundNachP131
    | .offen => .offen
  | .insolvenzGesellschaft e => Ausgang.ofBool e.istGrund
  | .todEinesGesellschafters anders => Ausgang.ofBool (!anders)
  | .insolvenzGesellschafter e ausscheiden => Ausgang.ofBool (e.istGrund && !ausscheiden)
  | .kuendigung wirksam =>
    match wirksam with
    | .ja => .aufgeloest
    | .nein => .keinGrundNachP131
    | .offen => .offen
  | .gerichtlicheEntscheidung ergangen => Ausgang.ofBool ergangen
  | .sonstiges => .keinGrundNachP131

theorem og_aufloesung_aufloesung_beispiele :
    aufloesung (.zeitablauf false) = .aufgeloest ∧ aufloesung (.zeitablauf true) = .offen ∧
    aufloesung (.gesellschafterbeschluss .ja) = .aufgeloest ∧ aufloesung (.gesellschafterbeschluss .nein) = .keinGrundNachP131 ∧
    aufloesung (.gesellschafterbeschluss .offen) = .offen ∧
    aufloesung (.todEinesGesellschafters false) = .aufgeloest ∧ aufloesung (.todEinesGesellschafters true) = .keinGrundNachP131 ∧
    aufloesung (.kuendigung .ja) = .aufgeloest ∧ aufloesung (.kuendigung .nein) = .keinGrundNachP131 ∧
    aufloesung (.kuendigung .offen) = .offen ∧
    aufloesung (.gerichtlicheEntscheidung true) = .aufgeloest ∧ aufloesung (.gerichtlicheEntscheidung false) = .keinGrundNachP131 ∧
    aufloesung .sonstiges = .keinGrundNachP131 := by
  decide

theorem og_aufloesung_insolvenz_beispiele :
    -- Gesellschaft: die vier Formen lösen auf, wenn rechtskräftig bzw. immer bei der Abänderung
    aufloesung (.insolvenzGesellschaft (.konkurseroeffnung true)) = .aufgeloest ∧
    aufloesung (.insolvenzGesellschaft (.konkurseroeffnung false)) = .keinGrundNachP131 ∧
    aufloesung (.insolvenzGesellschaft .abaenderungSanierungInKonkurs) = .aufgeloest ∧
    aufloesung (.insolvenzGesellschaft (.nichteroeffnungMangelsVermoegen true)) = .aufgeloest ∧
    aufloesung (.insolvenzGesellschaft (.nichteroeffnungMangelsVermoegen false)) = .keinGrundNachP131 ∧
    aufloesung (.insolvenzGesellschaft (.aufhebungMangelsVermoegen true)) = .aufgeloest ∧
    aufloesung (.insolvenzGesellschaft (.aufhebungMangelsVermoegen false)) = .keinGrundNachP131 ∧
    aufloesung (.insolvenzGesellschaft .andere) = .keinGrundNachP131 ∧
    -- Gesellschafter: ebenso, außer der Vertrag bestimmt das Ausscheiden (RS0061918)
    aufloesung (.insolvenzGesellschafter (.konkurseroeffnung true) false) = .aufgeloest ∧
    aufloesung (.insolvenzGesellschafter (.konkurseroeffnung true) true) = .keinGrundNachP131 ∧
    aufloesung (.insolvenzGesellschafter (.konkurseroeffnung false) false) = .keinGrundNachP131 ∧
    aufloesung (.insolvenzGesellschafter .abaenderungSanierungInKonkurs false) = .aufgeloest ∧
    aufloesung (.insolvenzGesellschafter .andere false) = .keinGrundNachP131 := by
  decide

/-! ## §§ 132 und 134: Kündigung -/

/-- Die Dauer der Gesellschaft. -/
inductive Dauer where
  /-- Für unbestimmte Zeit eingegangen. -/
  | unbestimmt
  /-- Für bestimmte Zeit eingegangen (Ablauf an einem Datum). -/
  | bestimmt (ablauf : Datum)
  /-- Für die Lebenszeit eines Gesellschafters eingegangen. -/
  | lebenszeit
  /-- Nach dem Ablauf der bestimmten Zeit stillschweigend fortgesetzt. -/
  | stillschweigendFortgesetzt
  deriving DecidableEq, Repr

/-- § 134: Eine Gesellschaft, die für die Lebenszeit eines Gesellschafters eingegangen ist oder nach dem Ablauf der bestimmten Zeit stillschweigend fortgesetzt wird, steht im Sinne der §§ 132 und 133
    einer für unbestimmte Zeit eingegangenen gleich.
    @key p134/t1 -/
def Dauer.gleichUnbestimmterZeit : Dauer → Bool
  | .unbestimmt => true
  | .bestimmt _ => false
  | .lebenszeit => true
  | .stillschweigendFortgesetzt => true

theorem og_aufloesung_dauer_beispiele :
    Dauer.unbestimmt.gleichUnbestimmterZeit = true ∧ Dauer.lebenszeit.gleichUnbestimmterZeit = true ∧
    Dauer.stillschweigendFortgesetzt.gleichUnbestimmterZeit = true ∧ (Dauer.bestimmt ⟨2030, 1, 1⟩).gleichUnbestimmterZeit = false := by
  decide

/-- Ohne Verschiebung: Sechs Monate nach dem Tag der Kündigung liegen nicht nach dem Schluss des Geschäftsjahrs (`Datum.plusMonate` mit Klemmregel, § 902 Abs 2 ABGB).
    Das ist die erste Lesart der zurückgerechneten Frist (der freie Tag ändert nichts), das späteste Ende von `kuendigungsfristEnde`. -/
def kuendigungRechtzeitigOhneVerschiebung (kuendigung schlussDesGeschaeftsjahrs : Datum) : Bool :=
  Datum.le (Datum.plusMonate kuendigung 6) schlussDesGeschaeftsjahrs

/-- Der Tageszähler des spätesten rechnerischen Kündigungstags: der späteste Tag, dessen sechs Monate nicht nach dem Schluss enden, von hinten gesucht (höchstens
    400 Tage zurück). -/
def spaetesterKuendigungstagSuche : Nat → Datum → Nat → Nat
  | 0, _, t => t
  | n + 1, schluss, t =>
    if Datum.le (Datum.plusMonate (Datum.ofTag t) 6) schluss then t else spaetesterKuendigungstagSuche n schluss (t - 1)

/-- Der späteste rechnerische Tag der Kündigung zum Schluss des Geschäftsjahrs (als Tageszahl). -/
def spaetesterKuendigungstag (schluss : Datum) : Nat := spaetesterKuendigungstagSuche 400 schluss schluss.toTag

/-- § 132 Abs 1: Das Ende der Frist, innerhalb deren die Kündigung zu erfolgen hat (zurückberechnet, `Fristfunktion.rueckwaerts`): zwischen dem **vorangehenden Werktag** (spiegelbildlich zu § 903 Satz 3 ABGB, 10 ObS 90/20p)
    als frühestem und dem rechnerischen Tag (der freie Tag ändert nichts) als spätestem Ende; Art 5 EuFrÜb gilt nicht (Art 1 Abs 1 letzter Satz), der nächste Werktag ist keine Lesart. -/
def kuendigungsfristEnde (schluss : Datum) : Ende :=
  Fristfunktion.rueckwaerts.ende (argKalender .offen) (spaetesterKuendigungstag schluss)

/-- § 132 Abs 1: Ob die Kündigung am Tag `kuendigung` mindestens sechs Monate vor dem Schluss des Geschäftsjahrs erfolgt: `ja` bis zum vorangehenden Werktag, `nein` nach dem
    rechnerischen Ende, dazwischen `offen`. -/
def kuendigungRechtzeitig (kuendigung schlussDesGeschaeftsjahrs : Datum) : Wertung :=
  (kuendigungsfristEnde schlussDesGeschaeftsjahrs).rechtzeitig kuendigung.toTag

/-- § 132 Abs 1: Ist die Gesellschaft für unbestimmte Zeit eingegangen (oder gleichgestellt, § 134), kann die Kündigung nur für den Schluss eines Geschäftsjahres erfolgen
    (`istSchlussEinesGeschaeftsjahrs`) und muss mindestens sechs Monate davor stattfinden. Beides sind notwendige Bedingungen: fehlt eine, `nein`; sind beide erfüllt, `offen`
    (kein Umkehrschluss auf die Zulässigkeit). Für eine befristete Gesellschaft sagt § 132 Abs 1 nichts (`offen`).
    @key p132/abs1 -/
def kuendigungZulaessig (d : Dauer) (istSchlussEinesGeschaeftsjahrs : Bool) (kuendigung schluss : Datum) : Wertung :=
  if d.gleichUnbestimmterZeit then
    match Wertung.und (Wertung.ofBool istSchlussEinesGeschaeftsjahrs) (kuendigungRechtzeitig kuendigung schluss) with
    | .nein => .nein
    | _ => .offen
  else .offen

theorem og_aufloesung_kuendigung_beispiele :
    -- Schluss 31. 12. 2026 (Donnerstag): spätester Tag 30. 6. 2026 (Dienstag, kein freier Tag); am 1. 7. zu spät (beidseitig)
    kuendigungRechtzeitig ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = .ja ∧ kuendigungRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
    kuendigungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = .ja ∧
    -- Schluss 30. 6. 2026: die Kündigung am 31. 12. 2025 (Klemmregel auf den 30. 6.) ist rechtzeitig, am 1. 1. 2026 nicht
    kuendigungRechtzeitig ⟨2025, 12, 30⟩ ⟨2026, 6, 30⟩ = .ja ∧ kuendigungRechtzeitig ⟨2025, 12, 31⟩ ⟨2026, 6, 30⟩ = .ja ∧
    kuendigungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 6, 30⟩ = .nein ∧
    -- Schluss Ende Februar: Kündigung bis zum 31. 8. rechtzeitig (Klemmregel: 29. bis 31. 8. enden am 28. 2.), am 1. 9. nicht
    kuendigungRechtzeitig ⟨2026, 8, 28⟩ ⟨2027, 2, 28⟩ = .ja ∧ kuendigungRechtzeitig ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = .ja ∧
    kuendigungRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 2, 28⟩ = .nein ∧
    -- am Schluss selbst und danach nicht
    kuendigungRechtzeitig ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = .nein ∧
    -- Schluss 31. 12. 2029: spätester rechnerischer Tag Samstag, 30. 6. 2029; beide Lesarten lassen ihn auf dem Samstag: Freitag, der 29. 6., und Samstag sind rechtzeitig, Sonntag, 1. 7., und Montag, 2. 7., sind zu spät
    -- (der nächste Werktag, Montag, 2. 7., ist keine Lesart: `nein`)
    spaetesterKuendigungstag ⟨2029, 12, 31⟩ = (Datum.toTag ⟨2029, 6, 30⟩) ∧
    kuendigungRechtzeitig ⟨2029, 6, 29⟩ ⟨2029, 12, 31⟩ = .ja ∧ kuendigungRechtzeitig ⟨2029, 6, 30⟩ ⟨2029, 12, 31⟩ = .ja ∧
    kuendigungRechtzeitig ⟨2029, 7, 1⟩ ⟨2029, 12, 31⟩ = .nein ∧
    kuendigungRechtzeitig ⟨2029, 7, 2⟩ ⟨2029, 12, 31⟩ = .nein ∧
    -- Schluss 31. 12. 2024: spätester rechnerischer Tag Sonntag, 30. 6. 2024; vorangehender Werktag Samstag, 29. 6.: der Samstag ist rechtzeitig, der Sonntag offen, Montag, 1. 7., zu spät
    kuendigungRechtzeitig ⟨2024, 6, 28⟩ ⟨2024, 12, 31⟩ = .ja ∧ kuendigungRechtzeitig ⟨2024, 6, 29⟩ ⟨2024, 12, 31⟩ = .ja ∧
    kuendigungRechtzeitig ⟨2024, 6, 30⟩ ⟨2024, 12, 31⟩ = .offen ∧ kuendigungRechtzeitig ⟨2024, 7, 1⟩ ⟨2024, 12, 31⟩ = .nein ∧
    -- Karfreitag als spätester Tag (Schluss 3. 10. 2026, spätester Tag Freitag, 3. 4. 2026): rückwärts kein freier Tag, bis dahin rechtzeitig, danach nicht
    kuendigungRechtzeitig ⟨2026, 4, 3⟩ ⟨2026, 10, 3⟩ = .ja ∧ kuendigungRechtzeitig ⟨2026, 4, 4⟩ ⟨2026, 10, 3⟩ = .nein ∧
    -- die erste Lesart (ohne Verschiebung) ist die frühere Grenze; am Grenztag selbst (sechs Monate genau bis zum Schluss) rechtzeitig
    kuendigungRechtzeitigOhneVerschiebung ⟨2025, 12, 31⟩ ⟨2026, 6, 30⟩ = true ∧
    kuendigungRechtzeitigOhneVerschiebung ⟨2029, 6, 30⟩ ⟨2029, 12, 31⟩ = true ∧ kuendigungRechtzeitigOhneVerschiebung ⟨2029, 7, 1⟩ ⟨2029, 12, 31⟩ = false ∧
    -- Zusammen mit Dauer und Termin: notwendige Bedingungen erfüllt ist offen, nicht erfüllt ist nein
    kuendigungZulaessig .unbestimmt true ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = .offen ∧
    kuendigungZulaessig .unbestimmt true ⟨2026, 7, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
    kuendigungZulaessig .unbestimmt false ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = .nein ∧
    kuendigungZulaessig .unbestimmt true ⟨2029, 6, 30⟩ ⟨2029, 12, 31⟩ = .offen ∧
    kuendigungZulaessig .unbestimmt true ⟨2029, 7, 2⟩ ⟨2029, 12, 31⟩ = .nein ∧
    kuendigungZulaessig .lebenszeit true ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = .offen ∧
    kuendigungZulaessig .stillschweigendFortgesetzt true ⟨2026, 7, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
    kuendigungZulaessig (.bestimmt ⟨2030, 1, 1⟩) true ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = .offen := by
  decide +kernel

/-- Eine Vereinbarung über das Kündigungsrecht (§ 132 Abs 2). -/
inductive Erschwerung where
  /-- Das Kündigungsrecht wird ausgeschlossen. -/
  | ausschluss
  /-- Es wird durch eine Verlängerung der Kündigungsfrist erschwert; `angemessen` ist die Wertung, ob die Verlängerung angemessen ist. -/
  | fristverlaengerung (angemessen : Wertung)
  /-- Es wird in anderer Weise erschwert. -/
  | andere
  deriving DecidableEq, Repr

/-- § 132 Abs 2: Eine Vereinbarung, durch die das Kündigungsrecht ausgeschlossen oder in anderer Weise als durch angemessene Verlängerung der Kündigungsfrist erschwert wird, ist nichtig.
    @key p132/abs2 -/
def vereinbarungNichtig : Erschwerung → Wertung
  | .ausschluss => .ja
  | .fristverlaengerung angemessen => Wertung.nicht angemessen
  | .andere => .ja

theorem erschwerung_beispiele :
    vereinbarungNichtig .ausschluss = .ja ∧ vereinbarungNichtig .andere = .ja ∧
    vereinbarungNichtig (.fristverlaengerung .ja) = .nein ∧ vereinbarungNichtig (.fristverlaengerung .nein) = .ja ∧
    vereinbarungNichtig (.fristverlaengerung .offen) = .offen := by
  decide

/-! ## § 133: Auflösung durch gerichtliche Entscheidung -/

/-- Eine Pflichtverletzung nach § 133 Abs 2. -/
structure Pflichtverstoss where
  /-- Die Verpflichtung obliegt dem Gesellschafter nach dem Gesellschaftsvertrag und ist wesentlich (Wertung). -/
  wesentlicheVerpflichtung : Wertung
  /-- Die Verletzung war vorsätzlich. -/
  vorsatz : Bool
  /-- Die Verletzung beruhte auf grober Fahrlässigkeit. -/
  groberFahrlaessigkeit : Bool
  /-- Die Erfüllung der Verpflichtung ist unmöglich geworden. -/
  erfuellungUnmoeglich : Bool
  deriving DecidableEq, Repr

/-- § 133 Abs 2: Ein wichtiger Grund ist insbesondere vorhanden, wenn ein anderer Gesellschafter eine ihm nach dem Gesellschaftsvertrag obliegende wesentliche Verpflichtung vorsätzlich oder aus grober
    Fahrlässigkeit verletzt oder wenn die Erfüllung einer solchen Verpflichtung unmöglich wird. Sonst entscheidet die Wertung `sonstigerGrund` („insbesondere“ nennt Beispiele).
    @key p133/abs2 -/
def wichtigerGrund (p : Pflichtverstoss) (sonstigerGrund : Wertung) : Wertung :=
  Wertung.oder (Wertung.und p.wesentlicheVerpflichtung (Wertung.ofBool (p.vorsatz || p.groberFahrlaessigkeit || p.erfuellungUnmoeglich))) sonstigerGrund

theorem wichtiger_grund_beispiele :
    wichtigerGrund ⟨.ja, true, false, false⟩ .nein = .ja ∧ wichtigerGrund ⟨.ja, false, true, false⟩ .nein = .ja ∧
    wichtigerGrund ⟨.ja, false, false, true⟩ .nein = .ja ∧
    -- einfache Fahrlässigkeit genügt nicht
    wichtigerGrund ⟨.ja, false, false, false⟩ .nein = .nein ∧
    -- nicht wesentliche Verpflichtung
    wichtigerGrund ⟨.nein, true, true, true⟩ .nein = .nein ∧ wichtigerGrund ⟨.offen, true, false, false⟩ .nein = .offen ∧
    wichtigerGrund ⟨.offen, false, false, false⟩ .nein = .nein ∧
    -- ein sonstiger wichtiger Grund genügt
    wichtigerGrund ⟨.nein, false, false, false⟩ .ja = .ja ∧ wichtigerGrund ⟨.nein, false, false, false⟩ .offen = .offen := by
  decide

/-- Wer die Auflösung beantragt. -/
inductive Klaeger where
  /-- Ein Gesellschafter. -/
  | gesellschafter
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 133 Abs 1: Aufgrund der Klage eines Gesellschafters kann die Auflösung vor dem Ablauf der bestimmten Zeit oder bei einer für unbestimmte Zeit eingegangenen Gesellschaft ohne Kündigung durch
    gerichtliche Entscheidung ausgesprochen werden, wenn ein wichtiger Grund vorliegt. Das Ergebnis sagt, ob die Voraussetzungen vorliegen; für andere Kläger sagt Abs 1 nichts (`offen`).
    @key p133/abs1 -/
def klageVoraussetzungen (k : Klaeger) (wichtigerGrund : Wertung) : Wertung :=
  match k with
  | .gesellschafter => wichtigerGrund
  | .andere => .offen

theorem og_aufloesung_klage_beispiele :
    klageVoraussetzungen .gesellschafter .ja = .ja ∧ klageVoraussetzungen .gesellschafter .nein = .nein ∧
    klageVoraussetzungen .gesellschafter .offen = .offen ∧ klageVoraussetzungen .andere .ja = .offen := by
  decide

/-- Eine Vereinbarung über das Recht, die Auflösung zu verlangen. -/
inductive Abrede where
  /-- Das Recht wird ausgeschlossen. -/
  | ausschluss
  /-- Das Recht wird beschränkt; `zuwider` ist die Wertung, ob die Beschränkung diesen Vorschriften zuwiderläuft. -/
  | beschraenkung (zuwider : Wertung)
  deriving DecidableEq, Repr

/-- § 133 Abs 3: Eine Vereinbarung, durch die das Recht des Gesellschafters, die Auflösung zu verlangen, ausgeschlossen oder diesen Vorschriften zuwider beschränkt wird, ist nichtig.
    @key p133/abs3 -/
def abredeNichtig : Abrede → Wertung
  | .ausschluss => .ja
  | .beschraenkung zuwider => zuwider

theorem og_aufloesung_abrede_beispiele :
    abredeNichtig .ausschluss = .ja ∧ abredeNichtig (.beschraenkung .ja) = .ja ∧ abredeNichtig (.beschraenkung .nein) = .nein ∧
    abredeNichtig (.beschraenkung .offen) = .offen := by
  decide

end AustrianLawLean.UGB.OGAufloesung
