import AustrianLawLean.Grundlagen.Wertung

/-!
# Verletzung der Unterhaltspflicht, Vernachlässigung, Unterschiebung eines Kindes (§§ 198, 199, 200 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 198 (`NOR40173695`), § 199 (`NOR12029748`), § 200 (`NOR40173696`).

Zitate:
* **§ 198 StGB:** „Wer seine im Familienrecht begründete Unterhaltspflicht gröblich verletzt und dadurch bewirkt, daß der Unterhalt oder die Erziehung des Unterhaltsberechtigten gefährdet wird oder ohne Hilfe von anderer Seite gefährdet wäre, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen. Seine Unterhaltspflicht verletzt insbesondere auch, wer es unterläßt, einem Erwerb nachzugehen, der ihm die Erfüllung dieser Pflicht ermöglichen würde. […] Ist der Täter rückfällig (§ 39) oder hat die Tat die Verwahrlosung oder eine beträchtliche Schädigung der Gesundheit oder der körperlichen oder geistigen Entwicklung des Unterhaltsberechtigten zur Folge, so ist der Täter mit Freiheitsstrafe bis zu zwei Jahren, hat die Tat aber den Tod des Unterhaltsberechtigten zur Folge, mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. […] Der Täter ist nicht nach Abs. 1 zu bestrafen, wenn er bis zum Schluss der Verhandlung die vom Verfolgungsantrag umfassten Unterhaltsbeträge zur Gänze bezahlt.“
* **§ 199 StGB:** „Wer die ihm auf Grund eines Gesetzes obliegende Pflege, Erziehung oder Beaufsichtigung einer minderjährigen Person gröblich vernachlässigt und dadurch, wenn auch nur fahrlässig, deren Verwahrlosung bewirkt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 200 StGB:** „Wer ein Kind unterschiebt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modell gibt je Paragraph an, ob der Tatbestand erfüllt ist, welche Strafdrohung gilt (bei § 198 mit den Stufen des Abs 2) und ob der
Strafausschluss des § 198 Abs 3 eingreift. „Tatbestand nicht erfüllt“ ist ein eigener Ausgang und nie „straflos“; fehlende Angaben (Wertungen)
führen zu `offen`, eine offene Qualifikation zu „strafbar, Rahmen offen“. Das Modul legt keinen allgemeinen Baustein an; `Rahmen` und `Ergebnis`
sind lokal und schmal (später ersetzbar durch `Strafrahmen` und `qualifiziere` des Allgemeinen Teils, Paket 1).

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 198 (60 Treffer, zehn gelesen; die übrigen 50 nicht gelesen), § 199 (0 Treffer),
§ 200 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 198, OGH **RS0095108** (`ECLI:AT:OGH0002:1975:RS0095108`, 11Os141/75; 9Os84/76; 11Os58/77 (11Os59/77); 9Os3/79; 9Os128/79; 11Os13/80; 10Os74/80 (10Os75/80); 13Os172/80; 13Os186/80; 10Os60/82; 12Os91/83; 12Os180/83; 12Os121/84; 12Os163/84; 10Os92/85; 11Os203/85; 9Os52/86; 9Os88/86; 15Os189/87; 11Os17/91; 14Os43/91; 11Os123/98 (11Os124/98); 13Os140/99; 15Os185/99; 15Os64/00; 15Os103/00 (15Os104/00; 15Os105/00; 15Os106/00; 15Os107/00; 15Os108/00; 15Os109/00); 11Os105/06k; 10Ob49/25s; 2025-10-21): »Keine gröbliche Vernachlässigung der Unterhaltspflicht während der Dauer einer Inhaftierung.« Auslegung von „gröblich“ (Abs 1): Während einer Inhaftierung liegt keine gröbliche Vernachlässigung vor. Das Modell führt „gröblich“ als Wertung `groeblich`; dieser Rechtssatz ist ein Beispiel für `nein`.
* § 198, OGH **RS0091317** (`ECLI:AT:OGH0002:1979:RS0091317`, 9Os66/79; 14Os3/97; 11Os83/14m; 2014-08-26): »Ob die Rückfallsvoraussetzungen vorliegen, ist nach dem Zeitpunkt der Urteilsfällung zu beurteilen.« Zu „rückfällig (§ 39)“ (Abs 2): Maßgebender Zeitpunkt ist die Urteilsfällung. Wertung `rueckfaellig`; § 39 selbst ist hier nicht modelliert.
* § 198, OGH **RS0106661** (`ECLI:AT:OGH0002:1997:RS0106661`, 14Os3/97; 13Os106/97 (13Os107/97); 11Os83/14m; 2014-08-26): »Die vor Urteilsfällung erfolgte Tilgung der (zum Tatzeitpunkt noch ungetilgten) früheren Verurteilungen wegen Verletzung der Unterhaltspflicht bewirkt ein Beweisthemenverbot hinsichtlich des Rückfalles (§ 39 StGB) und steht somit der Annahme der Qualifikation nach § 198 Abs 2 StGB entgegen.« Zu „rückfällig (§ 39)“ (Abs 2): Eine vor der Urteilsfällung erfolgte Tilgung steht der Qualifikation nach Abs 2 entgegen. Wertung `rueckfaellig`.
* § 198, OGH **RS0153186** (`ECLI:AT:OGH0002:2026:RS0153186`, 11Os70/26t; 2026-08-25): »§ 39 Abs 1 StGB verlangt, dass der Angeklagte vor der den Rückfall begründenden Tat nicht bloß eine, sondern mindestens zwei wegen auf der gleichen schädlichen Neigung beruhender Taten verhängte Freiheitsstrafen jeweils wenigstens zum Teil verbüßt hat.« Zu „rückfällig (§ 39)“ (Abs 2): Voraussetzung sind zwei verbüßte einschlägige Freiheitsstrafen; § 39 ist nicht Gegenstand dieses Moduls, die Voraussetzung steht in der Wertung `rueckfaellig`.
* § 198, OGH **RS0128941** (`ECLI:AT:OGH0002:2013:RS0128941`, 15Os37/13z (15Os38/13x); 12Os103/13h; 15Os88/14a (15Os89/14y); 12Os138/14g (12Os139/14d); 12Os64/15a (12Os65/15y; 12Os66/15w); 15Os84/15i; 13Os119/15x; 14Ns25/17p; 12Os27/17p (12Os42/17v); 17Os19/17y; 13Os99/17h; 14Os59/20p; 11Ns51/21w; 15Os49/21a; 15Os81/24m; 11Os113/25i; 12Os44/26a; 2026-08-05): »Unmittelbar aufeinander folgende Zeiträume bilden ein und dieselbe Unterhaltsverletzung; ein Freispruch von einem zeitlichen Teil dieser Tat ist daher verfehlt.« Zur Tateinheit: Aufeinander folgende Zeiträume bilden eine Verletzung; Konkurrenz und Tatbegriff sind nicht modelliert.
* § 198, OGH **RS0091802** (`ECLI:AT:OGH0002:1979:RS0091802`, 13Os78/79 (13Os79/79); 9Os140/79 (9Os141/79); 13Nds190/79; 9Os114/86; 13Ns9/11v; 11Ns19/11z; 13Os27/12p; 11Ns8/14m; 11Ns38/14y; 13Ns12/15s; 14Ns25/17p; 12Ns59/19a; 15Ns69/24a; 15Ns58/26m; 2026-10-06): »Die Verletzung der Unterhaltspflicht ist (auch) im Inland begangen, wenn der Wohnsitz des Unterhaltsberechtigten in Österreich ist.« Zum Tatort (Geltungsbereich, § 62 und folgende StGB, nicht in diesem Paket): Die Verletzung gilt auch im Inland begangen, wenn der Unterhaltsberechtigte in Österreich wohnt. Nicht modelliert.
* § 198, OGH **RS0127231** (`ECLI:AT:OGH0002:2011:RS0127231`, 12Ns74/11w; 11Ns18/12d; 13Ns31/12f; 15Ns40/13w; 11Ns8/14m; 14Ns44/14b; 11Ns38/14y; 12Ns69/14i; 11Ns66/14s; 14Ns21/15x; 13Ns12/15s; 15Ns6/16z; 14Ns67/17i; 14Ns91/17v; 14Ns52/18k; 12Ns59/19a; 11Ns78/19p; 11Ns14/20b; 11Ns30/21g; 14Ns37/21h; 11Ns53/21i; 11Ns77/21v; 15Ns47/22p; 13Ns47/22y; 14Ns93/22w; 14Ns50/23y; 11Ns78/23v; 11Ns21/24p; 15Ns69/24a; 13Ns11/25h; 14Ns11/25s; 13Ns25/25t; 15Ns49/25m; 12Ns58/25p; 13Ns15/26y; 13Ns30/26d; 11Ns51/26b; 15Ns58/26m; 13Ns53/26m; 2026-10-06): »Für das Hauptverfahren ist gemäß § 36 Abs 3 erster Satz StPO primär jenes Gericht zuständig, in dessen Sprengel die Straftat ausgeführt wurde oder ausgeführt werden sollte. Der (geplante) Erfolgseintritt ist demgegenüber subsidiär.« Örtliche Zuständigkeit (§ 36 StPO), Verfahrensrecht; nicht modelliert.
* Gelesen und gestrichen (kein Bezug zu einem Merkmal oder bloßes Dauerdeliktsrecht): § 198, RS0090582 (fortgesetztes Delikt bei Haft), RS0076137 (allgemeiner Begriff des Dauerdelikts, nennt § 198 nicht), RS0113143 (Krida kein Dauerdelikt).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 198 Abs 3 sagt „nicht nach Abs. 1 zu bestrafen“. Ob die Zahlung bis zum Schluss der Verhandlung auch die Qualifikationen des Abs 2 (rückfällig, Verwahrlosung, Tod) beseitigt, sagt der
  Wortlaut nicht. Das Modell führt beide Lesarten (Lesart.nurAbs1: der Strafausschluss gilt nur, wenn Abs 2 nicht erfüllt ist; Lesart.auchAbs2: er gilt für die ganze Tat) und beweist, wo sie sich
  unterscheiden (lesarten_unterscheiden_sich, lesarten_gleich_ohne_qualifikation).
* § 198 Abs 1 Satz 2 nennt das Unterlassen eines Erwerbs als Form der Verletzung („verletzt insbesondere auch“). Ob damit auch das Merkmal „gröblich“ entfällt, sagt der Wortlaut nicht;
  das Modell verlangt groeblich weiterhin (Satz 2 erweitert nur die Verletzungshandlung).
* § 199 verlangt Fahrlässigkeit hinsichtlich der Verwahrlosung („wenn auch nur fahrlässig“); der Vorsatz bezieht sich nach § 7 Abs 1 auf die gröbliche Vernachlässigung.

## Befunde

* **Stufen des § 198 (`beispiele198`):** Grundrahmen 6 Monate oder 360 Tagessätze, bei Rückfall oder Verwahrlosung 24 Monate (ohne Geldstrafe), bei Todesfolge 36 Monate; eine offene Qualifikation
  ergibt „strafbar, Rahmen offen“ mit dem Grundrahmen als Untergrenze der Aussage.
* **Zahlung bis zum Schluss der Verhandlung (`lesarten_unterscheiden_sich`):** Bei Verwahrlosung unterscheiden sich die Lesarten: `nurAbs1` bleibt strafbar mit 24 Monaten, `auchAbs2`
  ist nicht zu bestrafen. Ohne Qualifikation sind beide gleich (`lesarten_gleich_ohne_qualifikation`).
* **§ 199 und § 200 (`beispiele199`, `beispiele200`):** § 199 nur gegenüber Minderjährigen (unter 18; Grenzfall 17/18); beide mit 6 Monaten oder 360 Tagessätzen (§ 199) und einem Jahr oder 720 Tagessätzen (§ 200).

**Annahmen:**
* Unbestimmte Begriffe (Unterhaltspflicht im Familienrecht, gröblich, Gefährdung, Verwahrlosung, Rückfall, Unterschieben) sind Wertungen mit der Voreinstellung `offen`.
* Vorsatz: § 7 Abs 1 StGB; die Fahrlässigkeit hinsichtlich der Folge in § 199 ist eine eigene Wertung.

## Nicht modelliert

* Rückfall (§ 39) und Tilgung im Einzelnen, Tatort und Zuständigkeit, Tateinheit und Dauerdelikt, Verfolgungsantrag (Abs 3 erwähnt ihn, das Modell regelt ihn nicht), Verjährung, Tagessatzhöhe (§ 19 StGB).
* Die Höhe der Unterhaltspflicht nach Familienrecht (ABGB) und die Bemessung der „vom Verfolgungsantrag umfassten Unterhaltsbeträge“.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 198, 199, 200 StGB (Lesarten von Abs 3, Zahlung, Rahmen), OGH RS0095108, RS0091317, RS0106661, RS0153186, RS0128941, RS0091802, RS0127231 | `beispiele198`, `zahlung198`, `lesarten_unterscheiden_sich`, `lesarten_gleich_ohne_qualifikation`

namespace AustrianLawLean.StGB.Familienpflichten

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe bis zu so vielen Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen (`none`: keine Geldstrafe). -/
structure Rahmen where
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ergebnis einer Prüfung. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt. -/
  | keinTatbestand
  /-- Ein Strafausschluss greift ein: der Täter ist nicht zu bestrafen (gleich, ob der Tatbestand erfüllt wäre). -/
  | nichtZuBestrafen
  /-- Strafbar mit dem angegebenen Strafrahmen. -/
  | strafbar (r : Rahmen)
  /-- Strafbar; die Qualifikation ist offen, mindestens gilt der Grundrahmen. -/
  | strafbarRahmenOffen (grund : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Zusammenführung: Tatbestand nein: kein Tatbestand; Strafausschluss ja: nicht zu bestrafen; Tatbestand ja und Ausschluss nein: die Strafe; sonst offen. -/
def entscheide (tatbestand ausschluss : Wertung) (strafe : Ergebnis) : Ergebnis :=
  match tatbestand, ausschluss with
  | nein, _ => .keinTatbestand
  | _, ja => .nichtZuBestrafen
  | ja, nein => strafe
  | _, _ => .offen

/-- Antwort auf „strafbar?“ als Wertung: `ja` bei jeder Strafbarkeit (auch mit offenem Rahmen), `nein` bei keinem Tatbestand und Ausschluss, sonst `offen`. -/
def strafbarW : Ergebnis → Wertung
  | .strafbar _ => ja
  | .strafbarRahmenOffen _ => ja
  | .offen => offen
  | .keinTatbestand => nein
  | .nichtZuBestrafen => nein

/-! ## § 198: Verletzung der Unterhaltspflicht -/

/-- Lesart des Abs 3 („nicht nach Abs. 1 zu bestrafen“): gilt der Strafausschluss nur für den Grundtatbestand oder auch für die Qualifikationen des Abs 2? -/
inductive Lesart where
  /-- Wörtlich: nur nach Abs 1; ist Abs 2 erfüllt, bleibt der Täter strafbar. -/
  | nurAbs1
  /-- Weit: die Zahlung beseitigt die Strafbarkeit insgesamt. -/
  | auchAbs2
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 198. -/
structure Sachverhalt198 where
  /-- Die im Familienrecht begründete Unterhaltspflicht besteht (Abs 1; Wertung). -/
  unterhaltspflicht : Wertung := .offen
  /-- Die Unterhaltspflicht wird verletzt (etwa durch Nichtzahlung; Abs 1 Satz 1; Wertung). -/
  verletzung : Wertung := .offen
  /-- Der Täter unterlässt es, einem Erwerb nachzugehen, der ihm die Erfüllung der Pflicht ermöglichen würde (Abs 1 Satz 2; Wertung). -/
  erwerbUnterlassen : Wertung := .offen
  /-- Die Verletzung ist gröblich (Abs 1 Satz 1; Wertung; nicht bei Inhaftierung, OGH RS0095108). -/
  groeblich : Wertung := .offen
  /-- Dadurch wird der Unterhalt oder die Erziehung gefährdet oder wäre ohne Hilfe von anderer Seite gefährdet (Abs 1; Wertung). -/
  gefaehrdung : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Der Täter ist rückfällig (§ 39; Abs 2; Wertung). -/
  rueckfaellig : Wertung := .offen
  /-- Die Tat hat Verwahrlosung oder beträchtliche Schädigung der Gesundheit oder der Entwicklung zur Folge (Abs 2; Wertung). -/
  verwahrlosungOderSchaedigung : Wertung := .offen
  /-- Die Tat hat den Tod des Unterhaltsberechtigten zur Folge (Abs 2; Wertung). -/
  todesfolge : Wertung := .offen
  /-- Der Täter hat bis zum Schluss der Verhandlung die vom Verfolgungsantrag umfassten Unterhaltsbeträge zur Gänze bezahlt (Abs 3; Wertung). -/
  unterhaltBezahlt : Wertung := .offen
  deriving Repr

/-- Tatbestand des Abs 1: Pflicht, Verletzung (auch durch Unterlassen eines Erwerbs), gröblich, Gefährdung, Vorsatz.
    @key p198/abs1/satz1
    @key p198/abs1/satz2 -/
def tatbestand198 (s : Sachverhalt198) : Wertung :=
  und (und (und s.unterhaltspflicht (oder s.verletzung s.erwerbUnterlassen)) (und s.groeblich s.gefaehrdung)) s.vorsatz

/-- Strafrahmen nach Abs 1 und Abs 2: Grundrahmen sechs Monate oder 360 Tagessätze; rückfällig oder Verwahrlosung oder beträchtliche Schädigung: zwei Jahre; Tod: drei Jahre.
    Eine offene Qualifikation ergibt „strafbar, Rahmen offen“.
    @key p198/abs1/satz1
    @key p198/abs2 -/
def strafe198 (s : Sachverhalt198) : Ergebnis :=
  match s.todesfolge, oder s.rueckfaellig s.verwahrlosungOderSchaedigung with
  | ja, _ => .strafbar ⟨36, none⟩
  | nein, ja => .strafbar ⟨24, none⟩
  | nein, nein => .strafbar ⟨6, some 360⟩
  | offen, ja => .strafbarRahmenOffen ⟨24, none⟩
  | _, _ => .strafbarRahmenOffen ⟨6, some 360⟩

/-- Ist eine Qualifikation des Abs 2 erfüllt (Rückfall, Verwahrlosung, Schädigung oder Tod)? -/
def qualifiziert198 (s : Sachverhalt198) : Wertung :=
  oder (oder s.rueckfaellig s.verwahrlosungOderSchaedigung) s.todesfolge

/-- Strafausschluss des Abs 3 je Lesart: bei `nurAbs1` nur, wenn keine Qualifikation des Abs 2 vorliegt (Kleene-Und mit der Verneinung der Qualifikation).
    @key p198/abs3 -/
def ausschluss198 (l : Lesart) (s : Sachverhalt198) : Wertung :=
  match l with
  | .nurAbs1 => und s.unterhaltBezahlt (nicht (qualifiziert198 s))
  | .auchAbs2 => s.unterhaltBezahlt

/-- Prüfung von § 198 nach der gewählten Lesart des Abs 3.
    @key p198/abs1/satz1 -/
def beurteile198 (l : Lesart) (s : Sachverhalt198) : Ergebnis :=
  entscheide (tatbestand198 s) (ausschluss198 l s) (strafe198 s)

/-- Ein Sachverhalt, in dem der Grundtatbestand voll erfüllt ist, ohne Qualifikation und ohne Zahlung (Beispiel). -/
def voll198 : Sachverhalt198 :=
  { unterhaltspflicht := .ja, verletzung := .ja, erwerbUnterlassen := .nein, groeblich := .ja, gefaehrdung := .ja, vorsatz := .ja,
    rueckfaellig := .nein, verwahrlosungOderSchaedigung := .nein, todesfolge := .nein, unterhaltBezahlt := .nein }

/-- Befund (§ 198, Grundtatbestand und Stufen): sechs Monate oder 360 Tagessätze; Rückfall oder Verwahrlosung 24 Monate; Tod 36 Monate; Unterlassen des Erwerbs ersetzt die Verletzung (Satz 2),
    aber nicht „gröblich“; offene Qualifikation lässt den Rahmen offen. -/
theorem beispiele198 :
    beurteile198 .nurAbs1 voll198 = .strafbar ⟨6, some 360⟩ ∧
    beurteile198 .nurAbs1 { voll198 with rueckfaellig := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile198 .nurAbs1 { voll198 with verwahrlosungOderSchaedigung := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile198 .nurAbs1 { voll198 with todesfolge := .ja } = .strafbar ⟨36, none⟩ ∧
    beurteile198 .nurAbs1 { voll198 with todesfolge := .ja, rueckfaellig := .ja } = .strafbar ⟨36, none⟩ ∧
    beurteile198 .nurAbs1 { voll198 with todesfolge := .offen, rueckfaellig := .ja } = .strafbarRahmenOffen ⟨24, none⟩ ∧
    beurteile198 .nurAbs1 { voll198 with todesfolge := .offen } = .strafbarRahmenOffen ⟨6, some 360⟩ ∧
    beurteile198 .nurAbs1 { voll198 with rueckfaellig := .offen } = .strafbarRahmenOffen ⟨6, some 360⟩ ∧
    beurteile198 .nurAbs1 { voll198 with verletzung := .nein, erwerbUnterlassen := .ja } = .strafbar ⟨6, some 360⟩ ∧
    beurteile198 .nurAbs1 { voll198 with verletzung := .nein, erwerbUnterlassen := .nein } = .keinTatbestand ∧
    beurteile198 .nurAbs1 { voll198 with erwerbUnterlassen := .ja, groeblich := .nein } = .keinTatbestand ∧
    beurteile198 .nurAbs1 { voll198 with unterhaltspflicht := .nein } = .keinTatbestand ∧
    beurteile198 .nurAbs1 { voll198 with gefaehrdung := .nein } = .keinTatbestand ∧
    beurteile198 .nurAbs1 { voll198 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile198 .nurAbs1 { voll198 with vorsatz := .offen } = .offen ∧
    beurteile198 .nurAbs1 { voll198 with groeblich := .offen } = .offen := by
  decide

/-- Befund (§ 198 Abs 3): Die Zahlung beseitigt die Strafbarkeit nach Abs 1 in beiden Lesarten; offene Zahlung lässt das Ergebnis offen; feststehender fehlender Tatbestand bleibt. -/
theorem zahlung198 :
    beurteile198 .nurAbs1 { voll198 with unterhaltBezahlt := .ja } = .nichtZuBestrafen ∧
    beurteile198 .auchAbs2 { voll198 with unterhaltBezahlt := .ja } = .nichtZuBestrafen ∧
    beurteile198 .nurAbs1 { voll198 with unterhaltBezahlt := .offen } = .offen ∧
    beurteile198 .nurAbs1 { voll198 with unterhaltBezahlt := .ja, vorsatz := .nein } = .keinTatbestand := by
  decide

/-- **Satz (Lesarten des Abs 3):** Bei Verwahrlosung oder Todesfolge bleibt der Täter nach der wörtlichen Lesart trotz Zahlung strafbar, nach der weiten Lesart nicht. -/
theorem lesarten_unterscheiden_sich :
    beurteile198 .nurAbs1 { voll198 with unterhaltBezahlt := .ja, verwahrlosungOderSchaedigung := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile198 .auchAbs2 { voll198 with unterhaltBezahlt := .ja, verwahrlosungOderSchaedigung := .ja } = .nichtZuBestrafen ∧
    beurteile198 .nurAbs1 { voll198 with unterhaltBezahlt := .ja, todesfolge := .ja } = .strafbar ⟨36, none⟩ ∧
    beurteile198 .auchAbs2 { voll198 with unterhaltBezahlt := .ja, todesfolge := .ja } = .nichtZuBestrafen ∧
    beurteile198 .nurAbs1 { voll198 with unterhaltBezahlt := .ja, rueckfaellig := .ja } = .strafbar ⟨24, none⟩ := by
  decide

/-- **Satz (Lesarten stimmen ohne Qualifikation überein):** Ist keine Qualifikation des Abs 2 erfüllt, ergeben beide Lesarten dasselbe. -/
theorem lesarten_gleich_ohne_qualifikation (s : Sachverhalt198) (h : qualifiziert198 s = nein) :
    beurteile198 .nurAbs1 s = beurteile198 .auchAbs2 s := by
  unfold beurteile198 ausschluss198
  simp only [h]
  cases s.unterhaltBezahlt <;> simp [und, nicht]

/-- Nicht-Leerheit von `lesarten_gleich_ohne_qualifikation`: Der volle Sachverhalt mit Zahlung erfüllt die Voraussetzung und liefert in beiden Lesarten `nichtZuBestrafen`. -/
example : qualifiziert198 { voll198 with unterhaltBezahlt := .ja } = nein ∧
    beurteile198 .nurAbs1 { voll198 with unterhaltBezahlt := .ja } = beurteile198 .auchAbs2 { voll198 with unterhaltBezahlt := .ja } := by
  decide

/-! ## § 199: Vernachlässigung der Pflege, Erziehung oder Beaufsichtigung -/

/-- Sachverhalt zu § 199. -/
structure Sachverhalt199 where
  /-- Alter der betreuten Person in vollendeten Lebensjahren (minderjährig: unter 18). -/
  alter : Nat
  /-- Dem Täter obliegt auf Grund eines Gesetzes Pflege, Erziehung oder Beaufsichtigung der Person (Wertung). -/
  pflichtAufGrundGesetz : Wertung := .offen
  /-- Der Täter hat die Pflicht gröblich vernachlässigt (Wertung). -/
  groeblichVernachlaessigt : Wertung := .offen
  /-- Vorsatz hinsichtlich der gröblichen Vernachlässigung (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Vernachlässigung hat die Verwahrlosung bewirkt (Wertung). -/
  verwahrlosungBewirkt : Wertung := .offen
  /-- Dem Täter fällt hinsichtlich der Verwahrlosung zumindest Fahrlässigkeit zur Last („wenn auch nur fahrlässig“; Wertung). -/
  fahrlaessigkeitFolge : Wertung := .offen
  deriving Repr

/-- Tatbestand des § 199 (im Wortlaut ein einziger Satz ohne Absätze).
    @key p199/t1 -/
def tatbestand199 (s : Sachverhalt199) : Wertung :=
  und (und (und (ofBool (decide (s.alter < 18))) s.pflichtAufGrundGesetz) (und s.groeblichVernachlaessigt s.vorsatz))
    (und s.verwahrlosungBewirkt s.fahrlaessigkeitFolge)

/-- Prüfung von § 199: Freiheitsstrafe bis zu sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen.
    @key p199/t1 -/
def beurteile199 (s : Sachverhalt199) : Ergebnis :=
  entscheide (tatbestand199 s) nein (.strafbar ⟨6, some 360⟩)

/-- Ein Sachverhalt, in dem alles erfüllt ist (Beispiel). -/
def voll199 : Sachverhalt199 :=
  { alter := 17, pflichtAufGrundGesetz := .ja, groeblichVernachlaessigt := .ja, vorsatz := .ja, verwahrlosungBewirkt := .ja, fahrlaessigkeitFolge := .ja }

/-- Befund (§ 199): sechs Monate oder 360 Tagessätze; mit 18 Jahren kein Tatbestand; jedes Merkmal einzeln verneint oder offen. -/
theorem beispiele199 :
    beurteile199 voll199 = .strafbar ⟨6, some 360⟩ ∧
    beurteile199 { voll199 with alter := 18 } = .keinTatbestand ∧
    beurteile199 { voll199 with alter := 0 } = .strafbar ⟨6, some 360⟩ ∧
    beurteile199 { voll199 with pflichtAufGrundGesetz := .nein } = .keinTatbestand ∧
    beurteile199 { voll199 with groeblichVernachlaessigt := .nein } = .keinTatbestand ∧
    beurteile199 { voll199 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile199 { voll199 with verwahrlosungBewirkt := .nein } = .keinTatbestand ∧
    beurteile199 { voll199 with fahrlaessigkeitFolge := .nein } = .keinTatbestand ∧
    beurteile199 { voll199 with verwahrlosungBewirkt := .offen } = .offen ∧
    beurteile199 { voll199 with fahrlaessigkeitFolge := .offen } = .offen := by
  decide

/-! ## § 200: Unterschiebung eines Kindes -/

/-- Sachverhalt zu § 200. -/
structure Sachverhalt200 where
  /-- Der Täter unterschiebt ein Kind (Wertung). -/
  kindUnterschoben : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Prüfung von § 200: Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen.
    @key p200/t1 -/
def beurteile200 (s : Sachverhalt200) : Ergebnis :=
  entscheide (und s.kindUnterschoben s.vorsatz) nein (.strafbar ⟨12, some 720⟩)

/-- Befund (§ 200): ein Jahr oder 720 Tagessätze; ohne Unterschieben oder ohne Vorsatz kein Tatbestand; offene Angaben ergeben `offen`. -/
theorem beispiele200 :
    beurteile200 { kindUnterschoben := .ja, vorsatz := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile200 { kindUnterschoben := .nein, vorsatz := .ja } = .keinTatbestand ∧
    beurteile200 { kindUnterschoben := .ja, vorsatz := .nein } = .keinTatbestand ∧
    beurteile200 { kindUnterschoben := .ja, vorsatz := .offen } = .offen ∧
    beurteile200 { kindUnterschoben := .offen, vorsatz := .ja } = .offen ∧
    beurteile200 { kindUnterschoben := .offen, vorsatz := .nein } = .keinTatbestand := by
  decide

/-- Befund: Die Ausgänge als Wertung (`strafbarW`): jede Form der Strafbarkeit ist `ja`, fehlender Tatbestand und Strafausschluss sind `nein`, offen bleibt offen. -/
theorem strafbarW_ausgaenge :
    strafbarW (.keinTatbestand) = nein ∧
    strafbarW (.nichtZuBestrafen) = nein ∧
    strafbarW (.strafbar ⟨12, none⟩) = ja ∧
    strafbarW (.strafbarRahmenOffen ⟨12, none⟩) = ja ∧
    strafbarW .offen = offen := by
  decide

end AustrianLawLean.StGB.Familienpflichten
