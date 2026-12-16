import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EStG.UebergangEinkuenfte

/-!
# Übergangsbestimmungen zu Vorauszahlungen und Freibetragsbescheiden (§§ 121, 122 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): § 121 (`NOR40038680`), § 122 (`NOR12056871`).

§ 121 regelt für die Vorauszahlungen (§ 45) Zuschläge von 5 %, die Sondervorauszahlung für Investitionsfreibeträge ab 1995 (3 %, für 1993
4 %), die Grundlage der Vorauszahlungen 1996 bis 1998 und ab 2001. § 122 enthält die Übergangsregeln für die Freibetragsbescheide 1996 bis 1998
(Stichtage 31. 5. 1996, 30. 9. 1996, 30. 10. und 3. 11. 1997). Beide stehen in der Reihe der Übergangsbestimmungen; den Typ `Anordnung` („ordnet an“ oder „sagt
dazu nichts“) liefert `UebergangEinkuenfte`. Die Vorauszahlungen selbst (§ 45) und die Freibetragsbescheide (§ 63) stehen nicht in diesem Modul.

Zitate:
* **§ 121 EStG 1988:**
  * § 121 Abs 1: „Die nach § 45 EStG 1972 für Kalenderjahre ab 1989 festgesetzten Vorauszahlungen sind um 5% zu erhöhen.“
  * § 121 Abs 2 Satz 1: „Werden die Vorauszahlungen für das Kalenderjahr 1995 und die folgenden Kalenderjahre nicht“
  * § 121 Abs 2 lit a: „erstmals oder“
  * § 121 Abs 2 lit b: „auf Grund einer nach dem 1. Mai 1995 erfolgten Anpassung oder“
  * § 121 Abs 2 lit c Satz 1: „auf der Grundlage der Einkommensteuerschuld für das veranlagte Kalenderjahr 1995“
  * § 121 Abs 2 Schlussteil: „festgesetzt, so gilt folgendes:“
  * § 121 Abs 2 lit c Z 1 Satz 1: „Ein Investitionsfreibetrag gemäß § 10 kann von Anschaffungs- oder Herstellungskosten (Teilbeträgen), die in einem Betrieb in Wirtschaftsjahren im Sinne der Z 2 anfallen, nur dann gewinnmindernd oder durch Verwendung einer Investitionsrücklage (eines steuerfreien Betrages) geltend gemacht werden, wenn neben den Vorauszahlungen gemäß § 45 bis zum 15. Oktober des betreffenden Kalenderjahres eine Sondervorauszahlung entrichtet wird.“
  * § 121 Abs 2 lit c Z 1 Satz 2: „Dies gilt auch dann, wenn der betreffende Betrieb unter Fortführung der Buchwerte erworben worden ist.“
  * § 121 Abs 2 lit c Z 1 Satz 3: „Bei Mitunternehmerschaften sind die Verhältnisse des jeweiligen Mitunternehmers in Beziehung auf die seinem Mitunternehmeranteil betraglich zuzuordnenden Investitionsfreibeträge maßgeblich.“
  * § 121 Abs 2 lit c Z 2: „Wirtschaftsjahre gemäß Z 1 sind jene, die im Kalenderjahr, in dem die Sondervorauszahlung zu entrichten ist, sowie im folgenden Kalenderjahr enden.“
  * § 121 Abs 2 lit c Z 3 Satz 1: „Die Sondervorauszahlung errechnet sich von jenen Anschaffungs- oder Herstellungskosten (Teilbeträgen) im betreffenden Betrieb, für die bisher ein Investitionsfreibetrag geltend gemacht worden ist.“
  * § 121 Abs 2 lit c Z 3 Satz 2: „Maßgeblich ist dabei die gewinnmindernd oder durch Verwendung einer Investitionsrücklage (eines steuerfreien Betrages) erfolgte Geltendmachung eines Investitionsfreibetrags für jene Wirtschaftsjahre, die im letztveranlagten Kalenderjahr, dessen Einkommensteuerschuld Grundlage für die Vorauszahlungen gemäß § 45 ist, enden.“
  * § 121 Abs 2 lit c Z 3 Satz 3: „Es sind dabei die steuerlichen Beurteilungen zum 30. September des betreffenden Jahres zu berücksichtigen.“
  * § 121 Abs 2 lit c Z 4: „Die Sondervorauszahlung beträgt 3% von den Anschaffungs- oder Herstellungskosten (Teilbeträgen), hinsichtlich der dem Kalenderjahr 1993 zuzuordnenden Investitionsfreibeträgen 4% der Anschaffungs- oder Herstellungskosten (Teilbeträge).“
  * § 121 Abs 2 lit c Z 5 Satz 1: „Die Steuerschuld für die Sondervorauszahlung entsteht mit der Einreichung der Anmeldung der selbst berechneten Sondervorauszahlung im Ausmaß des angemeldeten Betrages.“
  * § 121 Abs 2 lit c Z 5 Satz 2: „Die Anmeldung ist nach einem amtlichen Vordruck einzureichen.“
  * § 121 Abs 2 lit c Z 5 Satz 3: „Die Sondervorauszahlung wird am 15. Oktober des betreffenden Jahres fällig.“
  * § 121 Abs 2 lit c Z 5 Satz 4: „§ 221a Abs. 3 der Bundesabgabenordnung gilt sinngemäß für die Z 1.“
  * § 121 Abs 2 lit c Z 6: „Die Sondervorauszahlung ist auf die Einkommensteuerschuld des betreffenden Kalenderjahres anzurechnen.“
  * § 121 Abs 3 Satz 1: „Für die Vorauszahlungen der Jahre 1996 bis 1998 gilt folgendes:“
  * § 121 Abs 3 Z 1: „Bei der Festsetzung (§ 45 Abs. 1) der Vorauszahlungen ist von jener Einkommensteuerschuld für das letztveranlagte Kalenderjahr auszugehen, die sich ohne Vornahme eines Verlustabzugs (§ 18 Abs. 6 und 7) ergibt.“
  * § 121 Abs 3 Z 2 Satz 1: „Erfolgt für ein Kalenderjahr keine Festsetzung im Sinne der Z 1 oder ergibt sich auch ohne Vornahme eines Verlustabzugs für das letztveranlagte Kalenderjahr keine aus einem Einkommen abgeleitete Einkommensteuerschuld, so sind die Vorauszahlungen entsprechend der Z 1 anzupassen.“
  * § 121 Abs 3 Z 2 Satz 2: „Über Aufforderung des Finanzamtes hat der Steuerpflichtige bis zum 15. Oktober eines Jahres eine Abgabenerklärung einzureichen, in der die für die Anpassung erforderlichen Angaben enthalten sind.“
  * § 121 Abs 3 Z 2 Satz 3: „Wird die Erklärung nicht eingereicht, so ist die Höhe der Vorauszahlungen von Amts wegen zu ermitteln.“
  * § 121 Abs 3 Z 3: „Bescheide über Festsetzungen (Z 1) und Anpassungen (Z 2) können abweichend von § 45 Abs. 3 jedenfalls bis zum 15. November erlassen werden.“
  * § 121 Abs 3 Z 4: „Der nach § 45 unter Beachtung der Z 1 und 2 ermittelte Betrag an Vorauszahlungen ist um 5% zu erhöhen.“
  * § 121 Abs 4: „Bei den Vorauszahlungen des Jahres 1999 ist der nach § 45 ermittelte Betrag um 5% zu erhöhen.“
  * § 121 Abs 5 Satz 1: „Sind die Verhältnisse des Kalenderjahres 2000 oder eines früheren Kalenderjahres für die Festsetzung oder Nichtfestsetzung einer Vorauszahlung für das Kalenderjahr 2001 oder ein späteres Kalenderjahr maßgeblich oder sind Vorauszahlungen für diese Zeiträume vor dem Inkrafttreten dieser Bestimmung erstmalig festgesetzt worden, so gilt Folgendes:“
  * § 121 Abs 5 Z 1: „Bei der Festsetzung (§ 45) der Vorauszahlungen ist von jener Einkommensteuerschuld für das letztveranlagte Kalenderjahr auszugehen, die sich bei Anwendung der Bestimmungen des § 2 Abs. 2b ergibt.“
  * § 121 Abs 5 Z 2: nur Anmerkung (Anm.: aufgehoben durch VfGH, BGBl. I Nr. 4/2003)
  * § 121 Abs 5 Z 3: nur Anmerkung (Anm.: aufgehoben durch VfGH, BGBl. I Nr. 4/2003)
  * § 121 Abs 5 Z 4: „Beantragt der Steuerpflichtige, die Vorauszahlung mit einem geringeren als dem sich aus den Z 1 bis 3 ergebenden Betrag festzusetzen, so darf diesem Antrag nur stattgegeben werden, wenn die Voraussetzungen dafür an Hand einer konkreten und detaillierten Einschätzung seines voraussichtlichen Einkommens vollständig offengelegt und nachgewiesen werden.“
  * § 121 Abs 5 Z 5: „Die Z 1 bis 4 sind nicht anzuwenden, wenn der Vorauszahlung keine anderen als lohnsteuerpflichtige Einkünfte zu Grunde liegen.“
* **§ 122 EStG 1988:**
  * § 122 Abs 1 Satz 1: „Für das Jahr 1996 ausgestellte Freibetragsbescheide und Mitteilungen für den Arbeitgeber verlieren mit Ablauf des 31. Mai 1996 ihre Wirksamkeit.“
  * § 122 Abs 1 Satz 2: „Das Finanzamt hat für den Zeitraum 1. Juni 1996 bis 31. Dezember 1996 einen besonderen Freibetragsbescheid sowie eine Mitteilung für den Arbeitgeber nach den Vorschriften des § 63 Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 zu erlassen.“
  * § 122 Abs 1 Satz 3: „Ein Freibetrag gemäß § 35 Abs. 3 in der Fassung BGBl. Nr. 499/1995 bei Bezug von Pflege- oder Blindenzulage (Pflege- oder Blindengeld, Pflege- oder Blindenbeihilfe) oder Hilflosenzuschuß (Hilflosenzulage) ist nicht zu berücksichtigen.“
  * § 122 Abs 1 Satz 4: „Für Freibetragsbescheide, die für die Jahre 1996 und 1997 ausgestellt werden, gilt folgendes: Als Sonderausgaben sind nur solche im Sinne des § 18 Abs. 1 Z 1, 6 und 7 sowie die Beiträge für eine freiwillige Weiterversicherung einschließlich des Nachkaufs von Versicherungszeiten in der gesetzlichen Pensionsversicherung und vergleichbarer Beiträge an Versorgungs- und Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen zu berücksichtigen.“
  * § 122 Abs 2: „Aus einem Einkommensteuerbescheid 1995 gemäß § 63 Abs. 1 abgeleitete Freibetragsbescheide dürfen vor dem 30. September 1996 nicht erlassen werden.“
  * § 122 Abs 3: „§ 16 Abs. 1 Z 6 in der Fassung des Bundesgesetzes BGBl. Nr. 297/1995 ist auf Lohnzahlungszeiträume anzuwenden, die nach dem 30. April 1995 enden.“
  * § 122 Abs 4 Satz 1: „Die Vorschußzahlung gemäß § 563 Abs. 3 ASVG, § 266 Abs. 2 GSVG bzw. § 255 Abs. 2 BSVG ist dem Kalenderjahr 1996 zuzuordnen.“
  * § 122 Abs 4 Satz 2: „Die Vorschußzahlung ist als sonstiger Bezug gemäß § 67 Abs. 10 zu versteuern; dabei sind die besonderen Verhältnisse gemäß § 62 zu berücksichtigen.“
  * § 122 Abs 4 Satz 3: „Die Vorschußzahlung bleibt bei der Ermittlung der Einkünfte aus nichtselbständiger Arbeit außer Ansatz und ist in den Lohnzettel für das Kalenderjahr 1996 nicht aufzunehmen.“
  * § 122 Abs 5 Satz 1: „Freibetragsbescheide und Mitteilungen zur Vorlage beim Arbeitgeber gemäß § 63 Abs. 1 oder 4 in der Fassung BGBl. Nr. 798/1996 für das Jahr 1998 sind ab 30. Oktober 1997 nicht mehr auszustellen.“
  * § 122 Abs 5 Satz 2: „Die bis zu diesem Zeitpunkt ausgestellten Freibetragsbescheide und Mitteilungen für den Arbeitgeber für das Jahr 1998 verlieren ihre Wirkung.“
  * § 122 Abs 5 Satz 3: „Das Finanzamt hat für das Kalenderjahr 1998 frühestens ab 3. November 1997 neue Freibetragsbescheide und Mitteilungen zur Vorlage beim Arbeitgeber für das Jahr 1998 gemäß § 63 Abs. 1 oder 4 in der Fassung BGBl. I Nr. 122/1997 zu erlassen.“
  * § 122 Abs 5 Satz 4: „Freibetragsbescheide, die für Kalenderjahre ab 1999 ausgestellt werden, sind gemäß § 63 Abs. 1 oder 4 in der Fassung BGBl. Nr. 201/1996 zu erlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `EStG §121`, `EStG §122`, mit Text, erste 10 Treffer): jeweils 0 Treffer. 0 Treffer heißt nur, dass
unter dieser Norm im RIS (Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft.
VwGH und VfGH: nicht abgefragt. Dass der VfGH § 121 Abs 5 Z 2 und 3 aufgehoben hat, steht im Gesetzestext als Anmerkung („aufgehoben durch VfGH,
BGBl. I Nr. 4/2003“); die Entscheidung selbst ist nicht abgefragt.

## Spannungen

**Wortlautfragen, nicht entschieden:**

* **„nicht erstmals oder … oder …“ (§ 121 Abs 2):** Der Text lässt „Werden die Vorauszahlungen … nicht a) erstmals oder b) auf Grund einer … Anpassung
  oder c) auf der Grundlage der Einkommensteuerschuld … festgesetzt“ zwei Lesarten zu. Das Modell liest es als: keiner der drei Fälle liegt vor
  (`abs2Anwendbar`) und führt die Lesart: nicht jeder der drei Fälle liegt vor als `abs2AnwendbarLesartB`; beide gehen auseinander, wenn zwei der Fälle
  zugleich vorliegen (`lesarten_gehen_auseinander`).
* **Mehrfache 5-%-Zuschläge (§ 121 Abs 1, Abs 3 Z 4, Abs 4):** Abs 1 nennt Kalenderjahre „ab 1989“ ohne Ende, Abs 3 Z 4 und Abs 4 ordnen für 1996 bis 1998 und
  für 1999 nochmals 5 % an. Ob die Zuschläge für dieselben Jahre zusammenwirken, sagt der Text nicht. Das Modell nennt je Jahr die Gründe
  (`erhoehungsgruende`) und rechnet nicht zusammen.
* **Verspätete Erklärung (§ 121 Abs 3 Z 2):** Der Text sagt, was geschieht, wenn die Erklärung „nicht eingereicht“ wird, nicht, was bei verspäteter
  Einreichung gilt; das Modell liefert dafür `Erklaerungsfolge.verspaetetOffen`.
* **Gleichmäßiger Satz der Sondervorauszahlung (§ 121 Abs 2 lit c Z 4):** Der Wortlaut „hinsichtlich der dem Kalenderjahr 1993 zuzuordnenden Investitionsfreibeträgen 4%“ ist grammatisch holprig; das Modell liest ihn als 4 % für die Teilbeträge, die dem Kalenderjahr 1993 zuzuordnen sind.

## Befunde

* **Sondervorauszahlung (`sondervorauszahlungHundertstelCent`):** 3 % je Teilbetrag, 4 % für die dem Kalenderjahr 1993 zuzuordnenden; die Summe ist
  die Summe der Teile (`sondervorauszahlung_append`).
* **Frist (`rechtzeitigEntrichtet`):** Der 15. Oktober ist noch rechtzeitig, der 16. nicht.
* **Investitionsfreibetrag (`ifbSperre`, `ifb_buchwert_unerheblich`):** Ohne rechtzeitige Sondervorauszahlung ist der Investitionsfreibetrag nach Z 1
  ausgeschlossen; ob der Betrieb unter Fortführung der Buchwerte erworben wurde, ändert daran nichts (Satz 2). Bei Mitunternehmerschaften wird
  je Mitunternehmer geprüft (`ifbSperreJeMitunternehmer`).
* **Wirtschaftsjahre (`wirtschaftsjahrErfasst`):** Es zählen die, die im Jahr der Sondervorauszahlung und im folgenden Jahr enden.
* **Anrechnung (`nachAnrechnung_eq`):** Die Sondervorauszahlung mindert die Einkommensteuerschuld um genau ihren Betrag.
* **Stichtage der Freibetragsbescheide 1996 bis 1998:** `freibetrag1996_luecke` (31. 5. und 1. 6. 1996 schließen lückenlos aneinander), `sperre1997_luecke`
  (30. 10. bis 2. 11. 1997 darf weder ausgestellt noch neu erlassen werden).
* **Vorschußzahlung 1996 (`vorschuss_unerheblich_fuer_ansatz`):** Die Höhe der Vorschußzahlung ändert weder den Ansatz der Einkünfte noch den Lohnzettel.
* **Nicht-Leerheit:** `beispiel_sondervorauszahlung`, `beispiel_vorschuss` und `beispiel_herabsetzung` rechnen Fälle durch.

**Annahmen:** Beträge in ganzen Cent; Prozentsätze rechnet das Modell in Hundertstel Cent (`…HundertstelCent`), weil der Text keine Rundung nennt. „Verlustabzug“,
„Einkommensteuerschuld“ und „Anschaffungs- oder Herstellungskosten“ sind Eingaben. Die steuerlichen Beurteilungen zum 30. September
(Z 3 Satz 3) sind nur als Stichtag geführt. Die besonderen Verhältnisse nach § 62 (§ 122 Abs 4 Satz 2) sind nicht nachgebaut.

## Mutationstest

Lauf mit `tools/mutiere.py` am 15. Dezember 2026: 224 Mutanten, 206 gültig, 204 getötet, 2 überlebt, 18 ungültig (Fehler in einer Definition).

* **Überlebender 1, `ifbSperreJeMitunternehmer` (letztes Argument `false` zu `true`):** Das Argument von `ifbSperre` ist der Parameter `_buchwertFortfuehrung`, der nach `ifb_buchwert_unerheblich` ohne Wirkung ist; der Mutant ist gleichwertig. Die Mutante, die stattdessen `abs2Gilt` durch `true` ersetzt, wird von `mitunternehmer_einzeln` gebrochen (Fälle mit `abs2Gilt = false`).
* **Überlebender 2, `stattgabeNichtAusgeschlossen` (andere Klammerung von `Wertung.und`):** `Wertung.und` ist assoziativ; der Mutant ist gleichwertig.
* **Sätze ohne brechenden Mutanten:** `ifb_buchwert_unerheblich`, `grundlage_unabhaengig_vom_verlustabzug` und `vorschuss_unerheblich_fuer_ansatz` sind Beweise (`rfl` oder Umformung) für bewusst wirkungslose Parameter und können nur brechen, wenn der Parameter eine Wirkung bekommt, was gerade ihr Inhalt ist; `sondervorauszahlung_append` ist eine Aussage über das Anfügen von Listen und gilt für jede Wahl der Gewichte je Teilbetrag; ein Mutant der Gewichte (3 und 4 vertauscht, von Hand geprüft) bricht andere Sätze (die Beispiele), nicht ihn.
* **Definition ohne Killer:** Nur `ifbSperreJeMitunternehmer` (siehe Überlebender 1); die Definition selbst ist durch `mitunternehmer_einzeln` mit Fällen `abs2Gilt = true` und `false` festgelegt.

## Nicht modelliert

* @nicht-modelliert p121/abs2/litc/z5/satz2: Formvorschrift („nach einem amtlichen Vordruck“); der Text knüpft keine Rechtsfolge an eine Abweichung, es gibt keine Frist und keine Rechenregel.
* @nicht-modelliert p121/abs2/litc/z5/satz4: Verweis auf § 221a Abs 3 BAO („sinngemäß“) ohne eigenen Inhalt; die Bundesabgabenordnung ist nicht Gegenstand dieses Pakets.
* @nicht-modelliert p121/abs5/z2: Anmerkung des RIS („aufgehoben durch VfGH, BGBl. I Nr. 4/2003“), keine geltende Regel.
* @nicht-modelliert p121/abs5/z3: Anmerkung des RIS („aufgehoben durch VfGH, BGBl. I Nr. 4/2003“), keine geltende Regel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 121, 122 EStG 1988 (Sondervorauszahlung, Investitionsfreibetrag, Übergang 1996 bis 1999) | `lesarten_tabelle`, `steuerschuld_grenzen`, `anpassung_tabelle`, `ifb_buchwert_unerheblich`

namespace AustrianLawLean.EStG.UebergangVorauszahlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.EStG.UebergangEinkuenfte

/-! ## § 121 Abs 1, Abs 3 Z 4, Abs 4: Zuschläge von 5 % -/

/-- Auf welche Bestimmung sich ein Zuschlag von 5 % auf die nach § 45 ermittelten Vorauszahlungen stützt. -/
inductive Erhoehungsgrund where
  /-- § 121 Abs 1: nach § 45 EStG 1972 für Kalenderjahre ab 1989 festgesetzte Vorauszahlungen. -/
  | abs1
  /-- § 121 Abs 3 Z 4: Vorauszahlungen der Jahre 1996 bis 1998. -/
  | abs3Z4
  /-- § 121 Abs 4: Vorauszahlungen des Jahres 1999. -/
  | abs4
  deriving DecidableEq, Repr

/-- § 121 Abs 1, Abs 3 Z 4 und Abs 4: Die Bestimmungen, die für die Vorauszahlungen des Kalenderjahres `kj` eine Erhöhung um 5 % anordnen. Abs 1 gilt für
    nach § 45 EStG 1972 festgesetzte Vorauszahlungen ab 1989, Abs 3 Z 4 für 1996 bis 1998, Abs 4 für 1999.
    @key p121/abs1
    @key p121/abs3/satz1
    @key p121/abs3/z4
    @key p121/abs4 -/
def erhoehungsgruende (kj : Nat) (nachEStG1972Festgesetzt : Bool) : List Erhoehungsgrund :=
  (if nachEStG1972Festgesetzt && 1989 ≤ kj then [Erhoehungsgrund.abs1] else []) ++
  (if 1996 ≤ kj && kj ≤ 1998 then [Erhoehungsgrund.abs3Z4] else []) ++
  (if kj == 1999 then [Erhoehungsgrund.abs4] else [])

/-- Ein Zuschlag von 5 % auf einen Betrag in Cent, in Hundertstel Cent (Betrag mal 105); der Text nennt keine Rundung. -/
def erhoehtHundertstelCent (betragCent : Nat) : Nat := betragCent * 105

/-- Grenzfälle der Jahre: 1995 hat keinen Grund aus Abs 3 Z 4, 1996 und 1998 haben einen, 1999 nur Abs 4, 2000 keinen (ohne Abs 1);
    mit Abs 1 hat 1996 zwei Gründe (siehe Spannung „Mehrfache Zuschläge“). -/
theorem erhoehungsgruende_grenzen :
    erhoehungsgruende 1995 false = [] ∧ erhoehungsgruende 1996 false = [.abs3Z4] ∧ erhoehungsgruende 1998 false = [.abs3Z4] ∧
    erhoehungsgruende 1999 false = [.abs4] ∧ erhoehungsgruende 2000 false = [] ∧ erhoehungsgruende 1988 true = [] ∧
    erhoehungsgruende 1989 true = [.abs1] ∧ erhoehungsgruende 1996 true = [.abs1, .abs3Z4] := by decide

/-- Nicht-Leerheit: 1 000 Cent mit 5 % Zuschlag sind 1 050 Cent (105 000 Hundertstel Cent). -/
theorem erhoeht_beispiel : erhoehtHundertstelCent 1000 = 105000 := by decide

/-! ## § 121 Abs 2: Sondervorauszahlung für Investitionsfreibeträge -/

/-- Wie die Vorauszahlungen für ein Kalenderjahr ab 1995 festgesetzt wurden (Tatsachen als Pflichtfelder). -/
structure Festsetzung where
  /-- Das Kalenderjahr, für das die Vorauszahlungen festgesetzt wurden. -/
  kalenderjahr : Nat
  /-- lit a: erstmals festgesetzt. -/
  erstmals : Bool
  /-- lit b: auf Grund einer nach dem 1. Mai 1995 erfolgten Anpassung festgesetzt. -/
  anpassungNach1Mai1995 : Bool
  /-- lit c: auf der Grundlage der Einkommensteuerschuld für das veranlagte Kalenderjahr 1995 festgesetzt. -/
  grundlageEStSchuld1995 : Bool

/-- § 121 Abs 2 Satz 1 mit lit a bis c: Die Vorschriften der Z 1 bis 6 gelten, wenn die Vorauszahlungen für 1995 und die folgenden Kalenderjahre „nicht“
    erstmals, nicht auf Grund einer Anpassung nach dem 1. Mai 1995 und nicht auf der Grundlage der Einkommensteuerschuld 1995 festgesetzt werden.
    Lesart A (Hauptlesart): keiner der drei Fälle liegt vor.
    @key p121/abs2/satz1
    @key p121/abs2/lita
    @key p121/abs2/litb
    @key p121/abs2/litc/satz1
    @key p121/abs2/s1 -/
def abs2Anwendbar (f : Festsetzung) : Bool :=
  1995 ≤ f.kalenderjahr && !(f.erstmals || f.anpassungNach1Mai1995 || f.grundlageEStSchuld1995)

/-- Lesart B zu Abs 2: Es liegt nicht jeder der drei Fälle vor (mindestens einer fehlt). -/
def abs2AnwendbarLesartB (f : Festsetzung) : Bool :=
  1995 ≤ f.kalenderjahr && (!f.erstmals || !f.anpassungNach1Mai1995 || !f.grundlageEStSchuld1995)

/-- Die Lesarten gehen auseinander: Liegen zwei Fälle zugleich vor (hier erstmals und Anpassung), gilt Abs 2 nach Lesart A nicht, nach Lesart B aber;
    liegt kein Fall vor, gelten beide, und vor 1995 keine. -/
theorem lesarten_gehen_auseinander :
    abs2Anwendbar ⟨1996, true, true, false⟩ = false ∧ abs2AnwendbarLesartB ⟨1996, true, true, false⟩ = true ∧
    abs2Anwendbar ⟨1996, false, false, false⟩ = true ∧ abs2AnwendbarLesartB ⟨1996, false, false, false⟩ = true ∧
    abs2Anwendbar ⟨1994, false, false, false⟩ = false ∧ abs2AnwendbarLesartB ⟨1994, false, false, false⟩ = false := by decide

/-- Alle acht Kombinationen der drei Fälle für 1996: Lesart A gilt nur ohne jeden Fall, Lesart B gilt, solange nicht alle drei zugleich vorliegen. -/
theorem lesarten_tabelle :
    abs2Anwendbar ⟨1996, false, false, false⟩ = true ∧ abs2Anwendbar ⟨1996, true, false, false⟩ = false ∧
    abs2Anwendbar ⟨1996, false, true, false⟩ = false ∧ abs2Anwendbar ⟨1996, false, false, true⟩ = false ∧
    abs2Anwendbar ⟨1996, true, true, false⟩ = false ∧ abs2Anwendbar ⟨1996, true, false, true⟩ = false ∧
    abs2Anwendbar ⟨1996, false, true, true⟩ = false ∧ abs2Anwendbar ⟨1996, true, true, true⟩ = false ∧
    abs2AnwendbarLesartB ⟨1996, false, false, false⟩ = true ∧ abs2AnwendbarLesartB ⟨1996, true, false, false⟩ = true ∧
    abs2AnwendbarLesartB ⟨1996, false, true, false⟩ = true ∧ abs2AnwendbarLesartB ⟨1996, false, false, true⟩ = true ∧
    abs2AnwendbarLesartB ⟨1996, true, true, false⟩ = true ∧ abs2AnwendbarLesartB ⟨1996, true, false, true⟩ = true ∧
    abs2AnwendbarLesartB ⟨1996, false, true, true⟩ = true ∧ abs2AnwendbarLesartB ⟨1996, true, true, true⟩ = false ∧
    abs2Anwendbar ⟨1995, false, false, false⟩ = true ∧ abs2AnwendbarLesartB ⟨1995, false, false, false⟩ = true := by decide

/-- Lesart A ist stets enger als Lesart B (was nach A gilt, gilt auch nach B). -/
theorem lesartA_enger (f : Festsetzung) : abs2Anwendbar f = true → abs2AnwendbarLesartB f = true := by
  unfold abs2Anwendbar abs2AnwendbarLesartB
  cases f.erstmals <;> cases f.anpassungNach1Mai1995 <;> cases f.grundlageEStSchuld1995 <;> simp

/-- § 121 Abs 2 lit c Z 5 Satz 3: Die Sondervorauszahlung wird am 15. Oktober des betreffenden Jahres fällig.
    @key p121/abs2/litc/z5/satz3 -/
def faelligkeit (kj : Nat) : Datum := ⟨kj, 10, 15⟩

/-- Wurde die Sondervorauszahlung bis zum 15. Oktober (Z 1 Satz 1) entrichtet? -/
def rechtzeitigEntrichtet (kj : Nat) (entrichtetAm : Datum) : Bool := Datum.le entrichtetAm (faelligkeit kj)

/-- Grenzfälle: Der 15. Oktober ist rechtzeitig, der 16. nicht. -/
theorem rechtzeitig_grenzen :
    rechtzeitigEntrichtet 1996 ⟨1996, 10, 15⟩ = true ∧ rechtzeitigEntrichtet 1996 ⟨1996, 10, 16⟩ = false ∧
    rechtzeitigEntrichtet 1996 ⟨1996, 10, 14⟩ = true := by decide

/-- Was Z 1 zur Geltendmachung des Investitionsfreibetrags sagt. -/
inductive IfbAusgang where
  /-- Z 1 schließt die Geltendmachung aus: Die Sondervorauszahlung wurde nicht bis zum 15. Oktober entrichtet. -/
  | ausgeschlossen
  /-- Z 1 schließt die Geltendmachung nicht aus (die übrigen Voraussetzungen des § 10 sind damit nicht geprüft). -/
  | nichtAusgeschlossen
  /-- Z 1 sagt nichts, weil die Voraussetzungen des Abs 2 nicht vorliegen. -/
  | hierNichtGeregelt
  deriving DecidableEq, Repr

/-- § 121 Abs 2 lit c Z 1 Sätze 1 und 2: Ein Investitionsfreibetrag gemäß § 10 kann von Anschaffungs- oder Herstellungskosten in Wirtschaftsjahren nach Z 2 nur
    geltend gemacht werden, wenn neben den Vorauszahlungen bis zum 15. Oktober des Kalenderjahres eine Sondervorauszahlung entrichtet wird; das gilt auch,
    wenn der Betrieb unter Fortführung der Buchwerte erworben wurde (`buchwertFortfuehrung` ist unerheblich).
    @key p121/abs2/litc/z1/satz1
    @key p121/abs2/litc/z1/satz2 -/
def ifbSperre (abs2Gilt : Bool) (kj : Nat) (entrichtetAm : Option Datum) (_buchwertFortfuehrung : Bool) : IfbAusgang :=
  if abs2Gilt then
    match entrichtetAm with
    | some d => if rechtzeitigEntrichtet kj d then .nichtAusgeschlossen else .ausgeschlossen
    | none => .ausgeschlossen
  else .hierNichtGeregelt

/-- Befund zu Satz 2: Die Buchwertfortführung ändert das Ergebnis nicht. -/
theorem ifb_buchwert_unerheblich (a : Bool) (kj : Nat) (e : Option Datum) :
    ifbSperre a kj e true = ifbSperre a kj e false := rfl

/-- Grenzfälle der Sperre: rechtzeitig am 15. 10., verspätet am 16. 10., nie entrichtet; ohne Abs 2 sagt Z 1 nichts. -/
theorem ifb_sperre_grenzen :
    ifbSperre true 1996 (some ⟨1996, 10, 15⟩) false = .nichtAusgeschlossen ∧
    ifbSperre true 1996 (some ⟨1996, 10, 16⟩) false = .ausgeschlossen ∧
    ifbSperre true 1996 none false = .ausgeschlossen ∧ ifbSperre false 1996 none false = .hierNichtGeregelt := by decide

/-- Ein Mitunternehmer mit seinem Anteil am Investitionsfreibetrag (Z 1 Satz 3). -/
structure Mitunternehmer where
  /-- Für ihn gelten die Voraussetzungen des Abs 2. -/
  abs2Gilt : Bool
  /-- Wann er die Sondervorauszahlung entrichtet hat, falls überhaupt. -/
  entrichtetAm : Option Datum

/-- § 121 Abs 2 lit c Z 1 Satz 3: Bei Mitunternehmerschaften sind die Verhältnisse des jeweiligen Mitunternehmers maßgeblich: Jeder Mitunternehmer wird
    für sich geprüft.
    @key p121/abs2/litc/z1/satz3 -/
def ifbSperreJeMitunternehmer (kj : Nat) (l : List Mitunternehmer) : List IfbAusgang :=
  l.map fun m => ifbSperre m.abs2Gilt kj m.entrichtetAm false

/-- Befund zu Satz 3: Das Ergebnis eines Mitunternehmers hängt nicht von den anderen ab; zwei Mitunternehmer können verschieden ausgehen. -/
theorem mitunternehmer_einzeln :
    ifbSperreJeMitunternehmer 1996 [⟨true, some ⟨1996, 10, 1⟩⟩, ⟨true, none⟩] = [.nichtAusgeschlossen, .ausgeschlossen] ∧
    ifbSperreJeMitunternehmer 1996 [⟨true, none⟩, ⟨true, some ⟨1996, 10, 1⟩⟩] = [.ausgeschlossen, .nichtAusgeschlossen] ∧
    ifbSperreJeMitunternehmer 1996 [⟨false, none⟩, ⟨true, none⟩, ⟨false, some ⟨1996, 10, 1⟩⟩] = [.hierNichtGeregelt, .ausgeschlossen, .hierNichtGeregelt] := by decide

/-- § 121 Abs 2 lit c Z 2: Die Wirtschaftsjahre nach Z 1 sind die, die im Kalenderjahr der Sondervorauszahlung und im folgenden Kalenderjahr enden.
    @key p121/abs2/litc/z2 -/
def wirtschaftsjahrErfasst (kjSondervorauszahlung wirtschaftsjahrEndetImJahr : Nat) : Bool :=
  wirtschaftsjahrEndetImJahr == kjSondervorauszahlung || wirtschaftsjahrEndetImJahr == kjSondervorauszahlung + 1

/-- Grenzfälle: das Vorjahr und das übernächste Jahr zählen nicht. -/
theorem wirtschaftsjahr_grenzen :
    wirtschaftsjahrErfasst 1996 1995 = false ∧ wirtschaftsjahrErfasst 1996 1996 = true ∧ wirtschaftsjahrErfasst 1996 1997 = true ∧
    wirtschaftsjahrErfasst 1996 1998 = false := by decide

/-- Stichtag der steuerlichen Beurteilung für die Sondervorauszahlung: 30. September des betreffenden Jahres (Z 3 Satz 3).
    @key p121/abs2/litc/z3/satz3 -/
def beurteilungsstichtag (kj : Nat) : Datum := ⟨kj, 9, 30⟩

/-- Der Stichtag ist der 30. September; der Oktober-Stichtag der Zahlung (`faelligkeit`) und der Beurteilungsstichtag sind verschiedene Tage. -/
theorem beurteilungsstichtag_grenzen :
    beurteilungsstichtag 1996 = ⟨1996, 9, 30⟩ ∧ beurteilungsstichtag 1997 = ⟨1997, 9, 30⟩ ∧ faelligkeit 1996 = ⟨1996, 10, 15⟩ := by decide

/-- Ein Teilbetrag der Anschaffungs- oder Herstellungskosten, für den bisher ein Investitionsfreibetrag geltend gemacht wurde (Z 3). -/
structure IfbTeilbetrag where
  /-- Betrag in Cent. -/
  betragCent : Nat
  /-- Das Wirtschaftsjahr endet in diesem Kalenderjahr. -/
  wirtschaftsjahrEndetImJahr : Nat
  /-- Der Investitionsfreibetrag wurde gewinnmindernd oder durch Verwendung einer Investitionsrücklage geltend gemacht. -/
  freibetragGeltendGemacht : Bool
  /-- Der Investitionsfreibetrag ist dem Kalenderjahr 1993 zuzuordnen (Z 4: 4 % statt 3 %). -/
  zugeordnetZu1993 : Bool
  deriving DecidableEq, Repr

/-- § 121 Abs 2 lit c Z 3 Sätze 1 und 2: Bemessungsgrundlage der Sondervorauszahlung sind die Teilbeträge, für die ein Investitionsfreibetrag geltend gemacht
    worden ist, und zwar für die Wirtschaftsjahre, die im letztveranlagten Kalenderjahr enden, dessen Einkommensteuerschuld Grundlage der Vorauszahlungen ist.
    @key p121/abs2/litc/z3/satz1
    @key p121/abs2/litc/z3/satz2 -/
def bemessungsgrundlage (letztveranlagtesKj : Nat) (l : List IfbTeilbetrag) : List IfbTeilbetrag :=
  l.filter fun t => t.freibetragGeltendGemacht && t.wirtschaftsjahrEndetImJahr == letztveranlagtesKj

/-- § 121 Abs 2 lit c Z 4: Die Sondervorauszahlung beträgt 3 % der Anschaffungs- oder Herstellungskosten, für die dem Kalenderjahr 1993 zuzuordnenden
    Investitionsfreibeträge 4 %; Ergebnis in Hundertstel Cent (Betrag mal Prozentsatz), weil der Text keine Rundung nennt.
    @key p121/abs2/litc/z4 -/
def sondervorauszahlungHundertstelCent (l : List IfbTeilbetrag) : Nat :=
  (l.map fun t => t.betragCent * (if t.zugeordnetZu1993 then 4 else 3)).sum

/-- Die Sondervorauszahlung einer Liste ist die Summe der Sondervorauszahlungen der Teile. -/
theorem sondervorauszahlung_append (a b : List IfbTeilbetrag) :
    sondervorauszahlungHundertstelCent (a ++ b) = sondervorauszahlungHundertstelCent a + sondervorauszahlungHundertstelCent b := by
  simp [sondervorauszahlungHundertstelCent, List.map_append, List.sum_append]

/-- Nicht-Leerheit zu Z 3 und Z 4: Drei Teilbeträge (100 000 Cent für 1995 mit Freibetrag, 50 000 Cent für 1993 mit Freibetrag, 70 000 Cent ohne
    Freibetrag), letztveranlagtes Jahr 1995 für den ersten und dritten, 1993 für den zweiten: Bemessung nur der Teilbetrag mit Freibetrag im Jahr
    1995, 3 % davon sind 300 000 Hundertstel Cent; der 1993er Teilbetrag trüge 4 %. -/
theorem beispiel_sondervorauszahlung :
    let a : IfbTeilbetrag := ⟨100000, 1995, true, false⟩
    let b : IfbTeilbetrag := ⟨50000, 1993, true, true⟩
    let c : IfbTeilbetrag := ⟨70000, 1995, false, false⟩
    bemessungsgrundlage 1995 [a, b, c] = [a] ∧ sondervorauszahlungHundertstelCent (bemessungsgrundlage 1995 [a, b, c]) = 300000 ∧
    sondervorauszahlungHundertstelCent [b] = 200000 := by decide

/-- § 121 Abs 2 lit c Z 5 Satz 1: Die Steuerschuld für die Sondervorauszahlung entsteht mit der Einreichung der Anmeldung der selbst berechneten
    Sondervorauszahlung im Ausmaß des angemeldeten Betrages. `none`: Nach Z 5 noch nicht entstanden (die Anmeldung ist nicht eingereicht).
    @key p121/abs2/litc/z5/satz1 -/
def steuerschuldSondervorauszahlung (angemeldetCent : Nat) (eingereicht : Bool) : Option Nat :=
  if eingereicht then some angemeldetCent else none

/-- Befund zu Z 5 Satz 1: Ohne eingereichte Anmeldung ist nach Z 5 keine Steuerschuld entstanden, mit ihr im angemeldeten Betrag (auch 0). -/
theorem steuerschuld_grenzen :
    steuerschuldSondervorauszahlung 5000 true = some 5000 ∧ steuerschuldSondervorauszahlung 5000 false = none ∧
    steuerschuldSondervorauszahlung 0 true = some 0 := by decide

/-- § 121 Abs 2 lit c Z 6: Die Sondervorauszahlung ist auf die Einkommensteuerschuld des betreffenden Kalenderjahres anzurechnen; die Einkommensteuerschuld
    nach Anrechnung (kann negativ werden, der Text sagt zu einer Erstattung nichts).
    @key p121/abs2/litc/z6 -/
def nachAnrechnung (estSchuldCent : Int) (sondervorauszahlungCent : Nat) : Int := estSchuldCent - sondervorauszahlungCent

/-- Befund zu Z 6: Die Anrechnung mindert um genau den Betrag der Sondervorauszahlung, und nichts entsteht ohne Anmeldung. -/
theorem nachAnrechnung_eq (est : Int) (s : Nat) : nachAnrechnung est s + s = est := by
  unfold nachAnrechnung
  omega

/-! ## § 121 Abs 3: Vorauszahlungen 1996 bis 1998 -/

/-- Abs 3 Satz 1 gilt nur für die Vorauszahlungen der Jahre 1996 bis 1998; für andere Jahre sagt Abs 3 nichts. -/
def abs3Jahr (vorauszahlungsKj : Nat) : Bool := 1996 ≤ vorauszahlungsKj && vorauszahlungsKj ≤ 1998

/-- Zwischenstand von Z 1: Für Vorauszahlungen der Jahre 1996 bis 1998 ist von der Einkommensteuerschuld für das letztveranlagte Kalenderjahr
    auszugehen, die sich ohne Vornahme eines Verlustabzugs (§ 18 Abs 6 und 7) ergibt. Für andere Jahre sagt Abs 3 nichts (`none`).
    @key p121/abs3/z1 -/
def grundlageAbs3Cent (vorauszahlungsKj : Nat) (_mitVerlustabzugCent ohneVerlustabzugCent : Nat) : Option Nat :=
  if abs3Jahr vorauszahlungsKj then some ohneVerlustabzugCent else none

/-- Befund zu Z 1: Der Verlustabzug mindert die Grundlage 1996 bis 1998 nicht; 1995 und 1999 sagt Abs 3 nichts. -/
theorem grundlage_ohne_verlustabzug :
    grundlageAbs3Cent 1996 70 100 = some 100 ∧ grundlageAbs3Cent 1998 70 100 = some 100 ∧
    grundlageAbs3Cent 1995 70 100 = none ∧ grundlageAbs3Cent 1999 70 100 = none := by decide

/-- Die Höhe der Einkommensteuerschuld mit Verlustabzug ist für die Grundlage unerheblich (der Parameter dokumentiert den Gegensatz der Z 1). -/
theorem grundlage_unabhaengig_vom_verlustabzug (kj a b o : Nat) : grundlageAbs3Cent kj a o = grundlageAbs3Cent kj b o := rfl

/-- § 121 Abs 3 Z 2 Satz 1: Die Vorauszahlungen sind entsprechend Z 1 anzupassen, wenn für ein Kalenderjahr keine Festsetzung im Sinne der Z 1
    erfolgt oder sich auch ohne Verlustabzug für das letztveranlagte Jahr keine aus einem Einkommen abgeleitete Einkommensteuerschuld ergibt.
    @key p121/abs3/z2/satz1 -/
def anpassungNoetig (vorauszahlungsKj : Nat) (festsetzungNachZ1 abgeleiteteSchuldVorhanden : Bool) : Option Bool :=
  if abs3Jahr vorauszahlungsKj then some (!festsetzungNachZ1 || !abgeleiteteSchuldVorhanden) else none

/-- Befund zu Z 2 Satz 1: Anzupassen ist, wenn keine Festsetzung nach Z 1 erfolgt oder keine abgeleitete Einkommensteuerschuld vorhanden ist (jeder der beiden Gründe genügt). -/
theorem anpassung_tabelle :
    anpassungNoetig 1997 true true = some false ∧ anpassungNoetig 1997 false true = some true ∧ anpassungNoetig 1997 true false = some true ∧
    anpassungNoetig 1997 false false = some true ∧ anpassungNoetig 1995 false false = none ∧ anpassungNoetig 1999 false false = none ∧
    anpassungNoetig 1996 false false = some true ∧ anpassungNoetig 1998 false false = some true := by decide

/-- Was nach Z 2 Sätze 2 und 3 mit der Abgabenerklärung geschieht. -/
inductive Erklaerungsfolge where
  /-- Abs 3 gilt für dieses Vorauszahlungsjahr nicht (nur 1996 bis 1998): Z 2 sagt nichts. -/
  | ausserhalbAbs3
  /-- Das Finanzamt hat nicht aufgefordert: Z 2 Satz 2 verlangt nichts. -/
  | keineAufforderung
  /-- Auf Aufforderung bis zum 15. Oktober eingereicht. -/
  | rechtzeitig
  /-- Auf Aufforderung nicht eingereicht: Die Höhe der Vorauszahlungen ist von Amts wegen zu ermitteln. -/
  | vonAmtsWegen
  /-- Auf Aufforderung nach dem 15. Oktober eingereicht: Der Text sagt nicht, ob das wie „nicht eingereicht“ gilt. -/
  | verspaetetOffen
  deriving DecidableEq, Repr

/-- § 121 Abs 3 Z 2 Sätze 2 und 3: Über Aufforderung des Finanzamtes hat der Steuerpflichtige bis zum 15. Oktober eines Jahres eine Abgabenerklärung
    einzureichen; wird sie nicht eingereicht, ist die Höhe der Vorauszahlungen von Amts wegen zu ermitteln.
    @key p121/abs3/z2/satz2
    @key p121/abs3/z2/satz3 -/
def erklaerungsfolge (aufgefordert : Bool) (kj : Nat) (eingereichtAm : Option Datum) : Erklaerungsfolge :=
  if !abs3Jahr kj then .ausserhalbAbs3
  else if aufgefordert then
    match eingereichtAm with
    | none => .vonAmtsWegen
    | some d => if Datum.le d ⟨kj, 10, 15⟩ then .rechtzeitig else .verspaetetOffen
  else .keineAufforderung

/-- Grenzfälle: 15. 10. rechtzeitig, 16. 10. offen, nie eingereicht von Amts wegen, ohne Aufforderung nichts. -/
theorem erklaerung_grenzen :
    erklaerungsfolge true 1997 (some ⟨1997, 10, 15⟩) = .rechtzeitig ∧ erklaerungsfolge true 1997 (some ⟨1997, 10, 16⟩) = .verspaetetOffen ∧
    erklaerungsfolge true 1997 none = .vonAmtsWegen ∧ erklaerungsfolge false 1997 none = .keineAufforderung ∧
    erklaerungsfolge true 2010 none = .ausserhalbAbs3 ∧ erklaerungsfolge true 1995 none = .ausserhalbAbs3 ∧ erklaerungsfolge true 1999 none = .ausserhalbAbs3 ∧
    erklaerungsfolge true 1996 none = .vonAmtsWegen ∧ erklaerungsfolge true 1998 none = .vonAmtsWegen := by decide

/-- § 121 Abs 3 Z 3: Bescheide über Festsetzungen (Z 1) und Anpassungen (Z 2) können abweichend von § 45 Abs 3 jedenfalls bis zum 15. November erlassen
    werden; für spätere Tage sagt Z 3 nichts.
    @key p121/abs3/z3 -/
def bescheidJedenfalls (kj : Nat) (erlassen : Datum) : Anordnung :=
  if abs3Jahr kj && Datum.le erlassen ⟨kj, 11, 15⟩ then .angeordnet else .hierNichtGeregelt

/-- Grenzfälle: Der 15. November ist noch „jedenfalls“, der 16. nicht. -/
theorem bescheid_grenzen :
    bescheidJedenfalls 1997 ⟨1997, 11, 15⟩ = .angeordnet ∧ bescheidJedenfalls 1997 ⟨1997, 11, 16⟩ = .hierNichtGeregelt ∧
    bescheidJedenfalls 2010 ⟨2010, 11, 15⟩ = .hierNichtGeregelt ∧ bescheidJedenfalls 1995 ⟨1995, 11, 15⟩ = .hierNichtGeregelt ∧
    bescheidJedenfalls 1996 ⟨1996, 11, 15⟩ = .angeordnet ∧ bescheidJedenfalls 1998 ⟨1998, 11, 15⟩ = .angeordnet ∧
    bescheidJedenfalls 1999 ⟨1999, 11, 15⟩ = .hierNichtGeregelt := by decide

/-! ## § 121 Abs 5: Vorauszahlungen ab 2001 -/

/-- § 121 Abs 5 Satz 1: Die Z 1 bis 5 gelten, wenn die Verhältnisse des Kalenderjahres 2000 oder eines früheren für die Festsetzung oder Nichtfestsetzung
    einer Vorauszahlung für 2001 oder ein späteres Jahr maßgeblich sind oder wenn Vorauszahlungen für diese Zeiträume vor dem Inkrafttreten der Bestimmung
    erstmalig festgesetzt wurden.
    @key p121/abs5/satz1 -/
def abs5Voraussetzung (verhaeltnisseJahr vorauszahlungsKj : Nat) (vorInkrafttretenErstmalsFestgesetzt : Bool) : Bool :=
  2001 ≤ vorauszahlungsKj && (verhaeltnisseJahr ≤ 2000 || vorInkrafttretenErstmalsFestgesetzt)

/-- Grenzfälle: Verhältnisse 2000 und Vorauszahlung 2001 genügen, Vorauszahlung 2000 nicht; Verhältnisse 2001 genügen nur bei früherer erstmaliger Festsetzung. -/
theorem abs5_grenzen :
    abs5Voraussetzung 2000 2001 false = true ∧ abs5Voraussetzung 2000 2000 false = false ∧
    abs5Voraussetzung 2001 2002 false = false ∧ abs5Voraussetzung 2001 2002 true = true := by decide

/-- § 121 Abs 5 Z 1: Bei der Festsetzung ist von der Einkommensteuerschuld für das letztveranlagte Kalenderjahr auszugehen, die sich bei Anwendung des § 2
    Abs 2b ergibt. Die Z 5 nimmt Fälle aus, in denen der Vorauszahlung nur lohnsteuerpflichtige Einkünfte zu Grunde liegen. Das Ergebnis ist die Grundlage;
    `none` heißt, dass Abs 5 nicht gilt (Voraussetzung fehlt oder Z 5).
    @key p121/abs5/z1
    @key p121/abs5/z5 -/
def grundlageAbs5Cent (voraussetzungErfuellt nurLohnsteuerpflichtigeEinkuenfte : Bool) (nachParagraph2Abs2bCent : Nat) : Option Nat :=
  if voraussetzungErfuellt && !nurLohnsteuerpflichtigeEinkuenfte then some nachParagraph2Abs2bCent else none

/-- Befund zu Z 5: Liegen nur lohnsteuerpflichtige Einkünfte zu Grunde, gilt die Grundlage nach Z 1 nicht. -/
theorem lohnsteuerpflichtig_ausgenommen (b : Nat) :
    grundlageAbs5Cent true true b = none ∧ grundlageAbs5Cent true false b = some b ∧ grundlageAbs5Cent false false b = none := by
  simp [grundlageAbs5Cent]

/-- § 121 Abs 5 Z 4: Beantragt der Steuerpflichtige eine geringere Vorauszahlung, darf dem Antrag nur stattgegeben werden, wenn die Voraussetzungen an Hand
    einer konkreten und detaillierten Einschätzung seines voraussichtlichen Einkommens vollständig offengelegt und nachgewiesen werden. `ja`: Die Bedingung
    ist erfüllt, Z 4 steht der Stattgabe nicht entgegen (die übrigen Voraussetzungen bleiben unberührt); `nein`: Z 4 verbietet die Stattgabe; `offen`:
    unbestimmte Begriffe („konkret und detailliert“, „vollständig“) nicht entschieden.
    @key p121/abs5/z4 -/
def stattgabeNichtAusgeschlossen (einschaetzungKonkretUndDetailliert vollstaendigOffengelegt nachgewiesen : Wertung) : Wertung :=
  Wertung.und einschaetzungKonkretUndDetailliert (Wertung.und vollstaendigOffengelegt nachgewiesen)

/-- Nicht-Leerheit und Grenzfälle zu Z 4: nur bei allem „ja“ nicht ausgeschlossen, ein „nein“ entscheidet (feststehend schlägt offen), sonst offen. -/
theorem beispiel_herabsetzung :
    stattgabeNichtAusgeschlossen .ja .ja .ja = .ja ∧ stattgabeNichtAusgeschlossen .ja .nein .offen = .nein ∧
    stattgabeNichtAusgeschlossen .ja .offen .ja = .offen := by decide

/-! ## § 122: Freibetragsbescheide 1996 bis 1998 -/

/-- Letzter Tag der Wirksamkeit der für 1996 ausgestellten Freibetragsbescheide: 31. Mai 1996 (§ 122 Abs 1 Satz 1, „mit Ablauf des 31. Mai 1996“). -/
def freibetrag1996Ende : Datum := ⟨1996, 5, 31⟩

/-- § 122 Abs 1 Satz 1: Für 1996 ausgestellte Freibetragsbescheide und Mitteilungen für den Arbeitgeber verlieren mit Ablauf des 31. Mai 1996 ihre
    Wirksamkeit; für Tage bis dahin sagt Satz 1 nichts.
    @key p122/abs1/satz1 -/
def verliertWirksamkeit1996 (tag : Datum) : Anordnung :=
  if Datum.lt freibetrag1996Ende tag then .angeordnet else .hierNichtGeregelt

/-- § 122 Abs 1 Satz 2: Der Zeitraum, für den das Finanzamt einen besonderen Freibetragsbescheid und eine Mitteilung für den Arbeitgeber zu erlassen
    hat: 1. Juni bis 31. Dezember 1996.
    @key p122/abs1/satz2 -/
def besondererBescheidZeitraum : Datum × Datum := (⟨1996, 6, 1⟩, ⟨1996, 12, 31⟩)

/-- Liegt der Tag im Zeitraum des besonderen Freibetragsbescheides (beide Grenzen eingeschlossen)? -/
def imBesonderenZeitraum (tag : Datum) : Bool :=
  Datum.le besondererBescheidZeitraum.1 tag && Datum.le tag besondererBescheidZeitraum.2

/-- Befund zu Satz 1 und 2: Der besondere Zeitraum schließt lückenlos an die Wirksamkeit an (der 1. Juni ist der Folgetag des 31. Mai), 31. Mai ist nicht
    mehr und 1. Juni schon im besonderen Zeitraum, 31. Dezember noch drin, 1. Jänner 1997 nicht. -/
theorem freibetrag1996_luecke :
    Datum.folgetag freibetrag1996Ende = besondererBescheidZeitraum.1 ∧ verliertWirksamkeit1996 ⟨1996, 5, 31⟩ = .hierNichtGeregelt ∧
    verliertWirksamkeit1996 ⟨1996, 6, 1⟩ = .angeordnet ∧ imBesonderenZeitraum ⟨1996, 5, 31⟩ = false ∧
    imBesonderenZeitraum ⟨1996, 6, 1⟩ = true ∧ imBesonderenZeitraum ⟨1996, 12, 31⟩ = true ∧ imBesonderenZeitraum ⟨1997, 1, 1⟩ = false := by decide

/-- § 122 Abs 1 Satz 3: Ein Freibetrag nach § 35 Abs 3 in der Fassung BGBl. Nr. 499/1995 bei Bezug von Pflege- oder Blindenzulage (Pflege- oder
    Blindengeld, Pflege- oder Blindenbeihilfe) oder Hilflosenzuschuß (Hilflosenzulage) ist nicht zu berücksichtigen; ohne einen solchen Bezug sagt Satz 3 nichts.
    @key p122/abs1/satz3 -/
def freibetragNichtZuBeruecksichtigen (beziehtPflegeBlindenoderHilflosenleistung : Bool) : Anordnung :=
  if beziehtPflegeBlindenoderHilflosenleistung then .angeordnet else .hierNichtGeregelt

/-- Befund zu Satz 3: Nur bei Bezug einer Pflege-, Blinden- oder Hilflosenleistung ist der Freibetrag nicht zu berücksichtigen. -/
theorem freibetrag_nicht_beruecksichtigen_grenzen :
    freibetragNichtZuBeruecksichtigen true = .angeordnet ∧ freibetragNichtZuBeruecksichtigen false = .hierNichtGeregelt := by decide

/-- Sonderausgaben nach der Einteilung des § 122 Abs 1 Satz 4. -/
inductive Sonderausgabe where
  /-- § 18 Abs 1 Z 1. -/
  | z1
  /-- § 18 Abs 1 Z 6. -/
  | z6
  /-- § 18 Abs 1 Z 7. -/
  | z7
  /-- Beiträge für eine freiwillige Weiterversicherung einschließlich des Nachkaufs von Versicherungszeiten in der gesetzlichen Pensionsversicherung
      und vergleichbare Beiträge an Versorgungs- und Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen. -/
  | weiterversicherung
  /-- Jede andere Sonderausgabe. -/
  | andere
  deriving DecidableEq, Repr

/-- § 122 Abs 1 Satz 4: Für Freibetragsbescheide der Jahre 1996 und 1997 sind als Sonderausgaben nur die genannten zu berücksichtigen (`some true`), alle
    anderen nicht (`some false`, wegen „nur“). Für andere Jahre sagt Satz 4 nichts (`none`).
    @key p122/abs1/satz4 -/
def sonderausgabeZaehlt (freibetragsbescheidJahr : Nat) (s : Sonderausgabe) : Option Bool :=
  if freibetragsbescheidJahr == 1996 || freibetragsbescheidJahr == 1997 then
    match s with
    | .z1 | .z6 | .z7 | .weiterversicherung => some true
    | .andere => some false
  else none

/-- Grenzfälle zu Satz 4: 1996 und 1997 begrenzt, 1995 und 1998 keine Aussage. -/
theorem sonderausgabe_grenzen :
    sonderausgabeZaehlt 1996 .z6 = some true ∧ sonderausgabeZaehlt 1997 .andere = some false ∧ sonderausgabeZaehlt 1995 .andere = none ∧
    sonderausgabeZaehlt 1998 .andere = none ∧ sonderausgabeZaehlt 1996 .weiterversicherung = some true := by decide

/-- § 122 Abs 2: Aus einem Einkommensteuerbescheid 1995 gemäß § 63 Abs 1 abgeleitete Freibetragsbescheide dürfen vor dem 30. September 1996 nicht erlassen
    werden; ab dem 30. September sagt Abs 2 nichts.
    @key p122/abs2 -/
def abgeleiteterBescheidGesperrt (erlassen : Datum) : Anordnung :=
  if Datum.lt erlassen ⟨1996, 9, 30⟩ then .angeordnet else .hierNichtGeregelt

/-- Grenzfälle zu Abs 2: Der 29. September ist gesperrt, der 30. nicht. -/
theorem sperre1996_grenzen :
    abgeleiteterBescheidGesperrt ⟨1996, 9, 29⟩ = .angeordnet ∧ abgeleiteterBescheidGesperrt ⟨1996, 9, 30⟩ = .hierNichtGeregelt := by decide

/-- § 122 Abs 3: § 16 Abs 1 Z 6 in der Fassung BGBl. Nr. 297/1995 ist auf Lohnzahlungszeiträume anzuwenden, die nach dem 30. April 1995 enden.
    @key p122/abs3 -/
def paragraph16Abs1Z6Anzuwenden (lohnzahlungszeitraumEnde : Datum) : Anordnung :=
  if Datum.lt ⟨1995, 4, 30⟩ lohnzahlungszeitraumEnde then .angeordnet else .hierNichtGeregelt

/-- Grenzfälle zu Abs 3: Ein Zeitraum, der am 30. April 1995 endet, ist nicht erfasst, am 1. Mai 1995 schon. -/
theorem abs3_grenzen :
    paragraph16Abs1Z6Anzuwenden ⟨1995, 4, 30⟩ = .hierNichtGeregelt ∧ paragraph16Abs1Z6Anzuwenden ⟨1995, 5, 1⟩ = .angeordnet := by decide

/-- Die steuerliche Behandlung der Vorschußzahlung nach § 563 Abs 3 ASVG, § 266 Abs 2 GSVG und § 255 Abs 2 BSVG (§ 122 Abs 4). -/
structure Vorschussbehandlung where
  /-- Satz 1: dem Kalenderjahr zuzuordnen. -/
  kalenderjahr : Nat
  /-- Satz 3: Betrag, der bei der Ermittlung der Einkünfte aus nichtselbständiger Arbeit angesetzt wird (ohne die Vorschußzahlung). -/
  einkuenfteAnsatzCent : Nat
  /-- Satz 2: Betrag, der als sonstiger Bezug gemäß § 67 Abs 10 zu versteuern ist. -/
  sonstigerBezugCent : Nat
  /-- Satz 3: Betrag im Lohnzettel für das Kalenderjahr 1996 (ohne die Vorschußzahlung). -/
  lohnzettelCent : Nat
  deriving DecidableEq, Repr

/-- § 122 Abs 4 Sätze 1 bis 3: Die Vorschußzahlung ist dem Kalenderjahr 1996 zuzuordnen, als sonstiger Bezug nach § 67 Abs 10 zu versteuern, bleibt bei der
    Ermittlung der Einkünfte aus nichtselbständiger Arbeit außer Ansatz und ist nicht in den Lohnzettel aufzunehmen.
    @key p122/abs4/satz1
    @key p122/abs4/satz2
    @key p122/abs4/satz3 -/
def behandleVorschuss (laufenderArbeitslohnCent vorschussCent : Nat) : Vorschussbehandlung :=
  ⟨1996, laufenderArbeitslohnCent, vorschussCent, laufenderArbeitslohnCent⟩

/-- Befund zu Satz 3: Die Höhe der Vorschußzahlung ändert Ansatz und Lohnzettel nicht (sie wirkt nur über den sonstigen Bezug). -/
theorem vorschuss_unerheblich_fuer_ansatz (l v w : Nat) :
    (behandleVorschuss l v).einkuenfteAnsatzCent = (behandleVorschuss l w).einkuenfteAnsatzCent ∧
    (behandleVorschuss l v).lohnzettelCent = (behandleVorschuss l w).lohnzettelCent ∧ (behandleVorschuss l v).sonstigerBezugCent = v := by
  simp [behandleVorschuss]

/-- Nicht-Leerheit zu Abs 4: Bei 30 000 Euro Arbeitslohn und 1 000 Euro Vorschuß (in Cent) bleibt der Ansatz bei 3 000 000, der Vorschuß wird mit 100 000 als
    sonstiger Bezug versteuert, im Jahr 1996. -/
theorem beispiel_vorschuss : behandleVorschuss 3000000 100000 = ⟨1996, 3000000, 100000, 3000000⟩ := by decide

/-- Stichtag, ab dem Freibetragsbescheide für 1998 nicht mehr auszustellen sind: 30. Oktober 1997 (§ 122 Abs 5 Satz 1). -/
def ausstellungsende1998 : Datum := ⟨1997, 10, 30⟩

/-- Frühester Tag der neuen Freibetragsbescheide für 1998: 3. November 1997 (§ 122 Abs 5 Satz 3). -/
def neuerlassungFruehestens1998 : Datum := ⟨1997, 11, 3⟩

/-- § 122 Abs 5 Satz 1: Freibetragsbescheide und Mitteilungen für 1998 sind ab dem 30. Oktober 1997 nicht mehr auszustellen; davor sagt Satz 1 nichts.
    @key p122/abs5/satz1 -/
def ausstellungGesperrt1998 (tag : Datum) : Anordnung :=
  if Datum.le ausstellungsende1998 tag then .angeordnet else .hierNichtGeregelt

/-- § 122 Abs 5 Satz 2: Die bis zu diesem Zeitpunkt ausgestellten Freibetragsbescheide und Mitteilungen für 1998 verlieren ihre Wirkung (mit der Sperre).
    @key p122/abs5/satz2 -/
def verliertWirkung1998 (ausgestelltAm : Datum) : Anordnung :=
  if Datum.lt ausgestelltAm ausstellungsende1998 then .angeordnet else .hierNichtGeregelt

/-- § 122 Abs 5 Satz 3: Das Finanzamt hat für 1998 frühestens ab dem 3. November 1997 neue Freibetragsbescheide und Mitteilungen zu erlassen: Der Erlass darf frühestens an diesem Tag erfolgen.
    @key p122/abs5/satz3 -/
def neuerlassungErlaubt1998 (tag : Datum) : Bool := Datum.le neuerlassungFruehestens1998 tag

/-- Befund zu Abs 5 Satz 1 bis 3: Vom 30. Oktober bis 2. November 1997 darf weder ausgestellt noch neu erlassen werden; am 3. November darf neu erlassen
    werden; der 29. Oktober liegt noch vor der Sperre (ausgestellte Bescheide verlieren erst „bis zu diesem Zeitpunkt“ die Wirkung). -/
theorem sperre1997_luecke :
    ausstellungGesperrt1998 ⟨1997, 10, 29⟩ = .hierNichtGeregelt ∧ ausstellungGesperrt1998 ⟨1997, 10, 30⟩ = .angeordnet ∧
    neuerlassungErlaubt1998 ⟨1997, 11, 2⟩ = false ∧ neuerlassungErlaubt1998 ⟨1997, 11, 3⟩ = true ∧
    verliertWirkung1998 ⟨1997, 10, 29⟩ = .angeordnet ∧ verliertWirkung1998 ⟨1997, 10, 30⟩ = .hierNichtGeregelt := by decide

/-- Die Fassung des § 63, nach der Freibetragsbescheide erlassen werden (§ 122 Abs 5 Sätze 3 und 4). -/
inductive Fassung63 where
  /-- BGBl. I Nr. 122/1997 (Satz 3, für 1998 neu erlassene Bescheide). -/
  | bgblI122_1997
  /-- BGBl. Nr. 201/1996 (Satz 4, für Kalenderjahre ab 1999). -/
  | bgbl201_1996
  deriving DecidableEq, Repr

/-- § 122 Abs 5 Sätze 3 und 4: Für 1998 gilt die Fassung BGBl. I Nr. 122/1997 nur für die frühestens ab 3. November 1997 neu erlassenen Freibetragsbescheide (Satz 3);
    für Kalenderjahre ab 1999 ausgestellte gelten gemäß der Fassung BGBl. Nr. 201/1996 (Satz 4). Für andere Jahre und für 1998 vor dem 3. November 1997 erlassene sagt
    Abs 5 hier nichts (`none`).
    @key p122/abs5/satz4 -/
def anzuwendendeFassung63 (kalenderjahr : Nat) (erlassenAm : Datum) : Option Fassung63 :=
  if kalenderjahr == 1998 && neuerlassungErlaubt1998 erlassenAm then some .bgblI122_1997
  else if 1999 ≤ kalenderjahr then some .bgbl201_1996 else none

/-- Grenzfälle: 1997 keine Aussage; 1998 die Fassung 122/1997 erst für am 3. 11. 1997 oder später erlassene Bescheide; 1999 die Fassung 201/1996. -/
theorem fassung63_grenzen :
    anzuwendendeFassung63 1997 ⟨1997, 12, 1⟩ = none ∧ anzuwendendeFassung63 1998 ⟨1997, 11, 3⟩ = some .bgblI122_1997 ∧
    anzuwendendeFassung63 1998 ⟨1997, 11, 2⟩ = none ∧ anzuwendendeFassung63 1998 ⟨1998, 2, 1⟩ = some .bgblI122_1997 ∧
    anzuwendendeFassung63 1999 ⟨1998, 12, 1⟩ = some .bgbl201_1996 ∧ anzuwendendeFassung63 1999 ⟨1997, 11, 2⟩ = some .bgbl201_1996 := by decide

end AustrianLawLean.EStG.UebergangVorauszahlung
