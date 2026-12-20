import AustrianLawLean.GmbHG.Vertragsaenderung49

/-!
# Gerichtliches Verfahren und Staatskommissär (§§ 102, 104 GmbHG)

Das Modul erfasst die Zuweisung der Angelegenheiten, die das GmbHG dem Gericht zuweist, an den Gerichtshof erster Instanz in Handelssachen am Sitz der Gesellschaft im Verfahren außer Streitsachen, mit Ausnahme der bürgerlichen Rechtsstreitigkeiten, die dem Prozessgericht zugewiesen sind (§ 102), und die Befugnis des Bundesministers für Finanzen, auch bei Gesellschaften mit beschränkter Haftung Staatskommissäre zu bestellen (§ 104). Der Abgleich mit der Anfechtungsklage rechnet über `Beschlussanfechtung41.zustaendig42`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 102 (`NOR12023100`), § 104 (`NOR12023102`).

Zitate:
* **§ 102 GmbHG:**
  * § 102: „Über Angelegenheiten, die in diesem Gesetz dem Gericht zugewiesen sind, verhandelt und entscheidet, sofern es sich nicht um bürgerliche Rechtsstreitigkeiten handelt, die dem Prozeßgericht zugewiesen sind, der für den Sitz der Gesellschaft zuständige, zur Ausübung der Gerichtbarkeit in Handelssachen berufene Gerichtshof erster Instanz im Verfahren außer Streitsachen.“
* **§ 104 GmbHG:**
  * § 104: „Der Bundesminister für Finanzen kann auch bei Gesellschaften mit beschränkter Haftung in den Fällen, in denen sonst kein Staatskommissär und Stellvertreter gemäß § 26 Abs. 1 Kreditwesengesetz zu bestellen ist, diese Aufsichtsorgane bestellen, wenn dies zur Ausübung des Aufsichtsrechtes des Bundesministers für Finanzen nach dem Kreditwesengesetz erforderlich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 102 (6 Treffer, alle gelesen), § 104 (0 Treffer). Bei § 104 heißen 0 Treffer nur, dass unter „GmbHG §104“ nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 102, OGH **RS0005933** (`ECLI:AT:OGH0002:1979:RS0005933`, 6Ob14/78; 6Ob17/91; 6Ob193/97v; 6Ob330/98t; 6Ob33/20a; 6Ob77/25d; 2026-04-22): »Der Geschäftsführer einer Gesellschaft mbH, der gemäß § 51 GmbHG die Abänderung des Gesellschaftsvertrages zum Handelsregister anmeldet, kann in dieser Eigenschaft auch im eigenen Namen gegen den Beschluß des Registergerichtes Rekurs erheben. Die hiezu von ihm erteilte Vollmacht muß er daher nicht firmenmäßig zeichnen.« Einordnung: Rekurs des Geschäftsführers im Firmenbuchverfahren im eigenen Namen; Verfahrensrecht des Firmenbuchs, nicht modelliert.
* § 102, OGH **RS0005796** (`ECLI:AT:OGH0002:1990:RS0005796`, 2Ob612/90; 1Ob518/91; 6Ob1039/95; 6Ob33/97i; 10Ob269/98a; 6Ob155/11d; 2012-01-12): »Der behauptete Anspruch eines Gesellschafters gegen eine Gesellschaft mit beschränkter Haftung auf Aufstellung und Übersendung von Jahresabschlüssen ist im außerstreitigen Verfahren geltend zu machen.« Einordnung: Anspruch auf Aufstellung und Übersendung der Jahresabschlüsse (§ 22 Abs 2 Satz 1) im Außerstreitverfahren; siehe Spannungen (`zuweisungNach102`, `Anspruch102.jahresabschluss`).
* § 102, OGH **RS0060104** (`ECLI:AT:OGH0002:1989:RS0060104`, 6Ob14/89; 1Ob518/91; 10Ob269/98a; 6Ob323/98p; 6Ob314/03z; 6Ob50/04b; 6Ob182/06t; 3Ob138/06z; 6Ob155/11d; 2012-01-12): »Der Anspruch des Gesellschafters gegen die Gesellschaft auf Bucheinsicht ist im Verfahren außer Streitsachen zu verfolgen.« Einordnung: Anspruch auf Bucheinsicht (§ 22 Abs 2 Satz 2) im Außerstreitverfahren; siehe Spannungen (`zuweisungNach102`, `Anspruch102.bucheinsicht`).
* § 102, OGH **RS0045921** (`ECLI:AT:OGH0002:1991:RS0045921`, 6Ob2/91; 6Ob20/07w; 2007-09-13): »Zu den außerstreitigen gesellschaftsrechtlichen Angelegenheiten, die nach § 7 a Abs 3 JN idF des Bundesgesetzes BGBl 1991/10 in Einzelrichterbesetzung zu erledigen sind, zählen auch die nach § 14 AktG und § 102 GmbHG in das Verfahren außer Streitsachen gewiesenen Angelegenheiten.« Einordnung: Besetzung (Einzelrichter) nach § 7a Abs 3 JN in der Fassung von 1991; bestätigt, dass § 102 die Angelegenheiten in das Verfahren außer Streitsachen weist. Die Besetzung ist nicht modelliert.
* § 102, OGH **RS0045823** (`ECLI:AT:OGH0002:1991:RS0045823`, 6Ob2/91; 1991-02-28): »Ein auf § 139 Abs 3 AktG gegründetes Begehren eines Aufsichtsratsmitgliedes auf Ausfolgung einer Ausfertigung des Prüfungsberichts ist im Sinne der §§ 14 AktG und 102 GmbHG im außstrVerf zu verfolgen.« Einordnung: Anspruch eines Aufsichtsratsmitglieds nach § 139 Abs 3 AktG; betrifft die Aktiengesellschaft (§ 14 AktG), nicht modelliert.
* § 102, OGH **RS0059165** (`ECLI:AT:OGH0002:1966:RS0059165`, 1Ob75/66; 8Ob237/66; 8Ob133/67; 6Ob79/69; 6Ob4/73; 6Ob96/73; 1973-04-26): »Genossenschaften ist eine Beteiligung an Gesellschaften (hier: GmbH) insoweit gestattet, als diese der Förderung des Erwerbes oder der Wirtschaft der Mitglieder der Genossenschaft zu dienen bestimmt ist.« Einordnung: Beteiligung von Genossenschaften an Gesellschaften; betrifft § 102 nicht (Treffer ohne Bezug), nicht modelliert.

## Spannungen

### Ansprüche der Gesellschafter auf Information im Verfahren außer Streitsachen
**Art:** Ergänzung

**Wortlaut:** § 102 GmbHG: „Über Angelegenheiten, die in diesem Gesetz dem Gericht zugewiesen sind, verhandelt und entscheidet, sofern es sich nicht um bürgerliche Rechtsstreitigkeiten handelt, die dem Prozeßgericht zugewiesen sind, der für den Sitz der Gesellschaft zuständige, zur Ausübung der Gerichtbarkeit in Handelssachen berufene Gerichtshof erster Instanz im Verfahren außer Streitsachen.“ (`NOR12023100`)

**Rechtsprechung:** OGH RS0060104, Entscheidungen von 1989 bis 2012: »Der Anspruch des Gesellschafters gegen die Gesellschaft auf Bucheinsicht ist im Verfahren außer Streitsachen zu verfolgen.« OGH RS0005796, Entscheidungen von 1990 bis 2012: »Der behauptete Anspruch eines Gesellschafters gegen eine Gesellschaft mit beschränkter Haftung auf Aufstellung und Übersendung von Jahresabschlüssen ist im außerstreitigen Verfahren geltend zu machen.«

**Modell:** § 22 Abs 2 gibt die Ansprüche, weist sie aber nicht ausdrücklich dem Gericht zu. `zuweisungNach102` rechnet nach dem Wortlaut mit der Zuweisung im Gesetz und der Ausnahme für Rechtsstreitigkeiten des Prozessgerichts (beides Eingaben), nach der Rechtsprechung sind die beiden Ansprüche stets dem Gerichtshof im Verfahren außer Streitsachen zugewiesen. `zuweisung102_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Kreditwesengesetz (§ 104):** § 104 verweist auf § 26 Abs 1 des Kreditwesengesetzes und das Aufsichtsrecht nach diesem Gesetz. Die Bestellung von Staatskommissären regelt heute § 76 des Bankwesengesetzes 1993 (`NOR40198745`, Staatskommissäre als Organe der FMA). Ob § 104 als Verweis auf das Bankwesengesetz zu lesen ist (`Lesart104.bankwesengesetz`) oder mit dem Kreditwesengesetz ins Leere geht (`Lesart104.kreditwesengesetz`; dass das Kreditwesengesetz außer Kraft ist, ist nur aus dem Text des BWG erschlossen, eine Annahme), sagt der Text nicht; beide rechnen (`bestellungNach104`), zusammen `bestellung104`; `lesarten104_abweichung`.
* **Andere Gerichte und Verfahren (§ 102):** § 102 bestimmt Gericht und Verfahren, sagt aber nicht ‚ausschließlich‘ (anders als § 42 Abs 2 für die Anfechtungsklage). Das Modell rechnet die Zuweisung an den Gerichtshof im Verfahren außer Streitsachen; die Unzuständigkeit anderer Gerichte folgt aus der Jurisdiktionsnorm und ist nicht modelliert.

## Befunde

Das Modul `Verfahren102` bildet §§ 102 und 104 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Abgleich mit `GmbHG.Beschlussanfechtung41` (`zuweisung102_und_42`):** Die Anfechtungsklage nach § 41 ist eine bürgerliche Rechtsstreitigkeit, die § 42 Abs 2 dem Prozessgericht zuweist: § 102 regelt sie nicht (‚nicht geregelt‘), § 42 Abs 2 macht denselben Gerichtshof am Sitz ‚ausschließlich‘ zuständig, im streitigen Verfahren.
* **§ 14 AktG:** Der Text ist bis auf ‚Bundesgesetz‘ statt ‚Gesetz‘ und ‚Gerichtsbarkeit‘ statt ‚Gerichtbarkeit‘ gleich; RS0045921 und RS0045823 behandeln beide Bestimmungen zusammen. Kein eigener Satz (das AktG ist hier nicht modelliert).
* **Zuweisung (`zuweisung102_beispiele`):** Eine im GmbHG dem Gericht zugewiesene Angelegenheit, die keine Rechtsstreitigkeit des Prozessgerichts ist, geht an den Gerichtshof im Verfahren außer Streitsachen; ist sie eine, oder ist sie nicht zugewiesen, ‚nicht geregelt‘; offen bleibt `offen`.
* **Staatskommissär (`bestellung104_beispiele`, `lesarten104_abweichung`):** Ist sonst kein Staatskommissär zu bestellen und die Bestellung erforderlich, besteht die Befugnis nach der Lesart des Bankwesengesetzes, nach der des Kreditwesengesetzes nicht; zusammen `offen`.

**Annahmen:**

* Kodierung: Befugnis oder Zuweisung = `besteht`, Norm schweigt = ‚nicht geregelt‘. Ob eine Angelegenheit ‚in diesem Gesetz dem Gericht zugewiesen‘ ist und ob sie eine bürgerliche Rechtsstreitigkeit des Prozessgerichts ist, sind Eingaben (Wertung für die Rechtsstreitigkeit).
* Ob die Bestellung zur Ausübung des Aufsichtsrechts ‚erforderlich‘ ist, ist eine Wertung.

## Mutationstest

`tools/mutiere.py` mit `-j 1` (voller Lauf): 10 Mutanten, 10 gültig, 7 getötet, 3 überlebt, 0 ungültig.

Gleichwertig und deshalb überlebend:
* `zuweisungNach102` und `zuweisung102` mit vertauschten Argumenten des Kleene-‚und‘ und von `Vertragsaenderung49.beide49` (kommutativ).
* `bestellung104` mit verneinter Eingabe ‚sonst zu bestellen‘ in der Lesart `Lesart104.kreditwesengesetz`: Diese Lesart ergibt für jede Eingabe ‚nicht geregelt‘ (`lesarten104_abweichung`).

## Nicht modelliert

Nicht abgebildet sind die Besetzung des Gerichts (RS0045921), das Rekursrecht des Geschäftsführers im Firmenbuchverfahren (RS0005933), die Ansprüche nach dem AktG (RS0045823, § 14 AktG), die Aufgaben des Staatskommissärs und der Rechtssatz RS0059165 ohne Bezug zu § 102.

Alle Stellen der §§ 102 und 104 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 102, 104 GmbHG, OGH RS0060104, RS0005796 | `zuweisung102_wortlaut_und_rechtsprechung`, `zuweisung102_und_42`, `lesarten104_abweichung`

namespace AustrianLawLean.GmbHG.Verfahren102

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht102 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Welcher Anspruch geltend gemacht wird. -/
inductive Anspruch102 where
  /-- Bucheinsicht des Gesellschafters (§ 22 Abs 2 Satz 2; OGH RS0060104). -/
  | bucheinsicht
  /-- Aufstellung und Übersendung der Jahresabschlüsse (§ 22 Abs 2 Satz 1; OGH RS0005796). -/
  | jahresabschluss
  /-- Eine andere Angelegenheit. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Eine Angelegenheit vor Gericht (jedes Merkmal ohne Voreinstellung). -/
structure Angelegenheit102 where
  /-- Der Anspruch. -/
  anspruch : Anspruch102
  /-- Das GmbHG weist die Angelegenheit dem Gericht zu. -/
  demGerichtZugewiesen : Bool
  /-- Wertung: Es handelt sich um eine bürgerliche Rechtsstreitigkeit, die dem Prozessgericht zugewiesen ist. -/
  rechtsstreitigkeitDesProzessgerichts : Wertung
  deriving DecidableEq, Repr

/-- **§ 102 (eine Sicht):** Verhandelt und entscheidet der für den Sitz zuständige Gerichtshof erster Instanz in Handelssachen im Verfahren außer Streitsachen? Nach dem **Wortlaut** für Angelegenheiten, die ‚in diesem Gesetz dem Gericht zugewiesen sind‘, ‚sofern es sich nicht um bürgerliche Rechtsstreitigkeiten handelt, die dem Prozeßgericht zugewiesen sind‘ (Kleene-‚und‘, `folgeWenn`); sonst ‚nicht geregelt‘. Nach der **Rechtsprechung** sind Bucheinsicht (RS0060104) und Jahresabschlüsse (RS0005796) stets im Verfahren außer Streitsachen zu verfolgen. Siehe Spannungen.
    * @key p102/t1 -/
def zuweisungNach102 (s : Sicht102) (a : Angelegenheit102) : Ausgang :=
  match s, a.anspruch with
  | .rechtsprechung, .bucheinsicht | .rechtsprechung, .jahresabschluss => .besteht
  | _, _ => folgeWenn (Wertung.und (Wertung.ofBool a.demGerichtZugewiesen) (Wertung.nicht a.rechtsstreitigkeitDesProzessgerichts))

/-- **§ 102 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen` (`Vertragsaenderung49.beide49`).
    * @key p102/t1 -/
def zuweisung102 (a : Angelegenheit102) : Ausgang :=
  Vertragsaenderung49.beide49 (zuweisungNach102 .wortlaut a) (zuweisungNach102 .rechtsprechung a)

/-- Was § 104 mit dem Kreditwesengesetz meint (Lesart, keine Voreinstellung). -/
inductive Lesart104 where
  /-- Wörtlich das Kreditwesengesetz. Unter der Annahme, dass es außer Kraft ist (nur aus dem Text des BWG erschlossen, nicht förmlich geprüft), ist nach ihm heute kein Aufsichtsrecht auszuüben, und der Verweis geht ins Leere. -/
  | kreditwesengesetz
  /-- Sinngemäß das Bankwesengesetz 1993, das die Staatskommissäre in § 76 regelt. -/
  | bankwesengesetz
  deriving DecidableEq, Repr

/-- **§ 104 (eine Lesart):** Kann der Bundesminister für Finanzen bei der Gesellschaft einen Staatskommissär und Stellvertreter bestellen? Befugnis (‚kann auch‘), wenn sonst keiner zu bestellen ist und die Bestellung zur Ausübung des Aufsichtsrechts ‚erforderlich ist‘ (Wertung, `folgeWenn`). Ist sonst einer zu bestellen, ‚nicht geregelt‘ (dann gilt die Bestellung nach dem Aufsichtsgesetz). Nach der Lesart `kreditwesengesetz` gibt es kein Aufsichtsrecht nach dem Kreditwesengesetz mehr: ‚nicht geregelt‘.
    * @key p104/t1 -/
def bestellungNach104 (l : Lesart104) (sonstZuBestellen : Bool) (erforderlich : Wertung) : Ausgang :=
  if sonstZuBestellen then .nichtGeregelt
  else match l with
    | .kreditwesengesetz => .nichtGeregelt
    | .bankwesengesetz => folgeWenn erforderlich

/-- **§ 104 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p104/t1 -/
def bestellung104 (sonstZuBestellen : Bool) (erforderlich : Wertung) : Ausgang :=
  Vertragsaenderung49.beide49 (bestellungNach104 .kreditwesengesetz sonstZuBestellen erforderlich)
    (bestellungNach104 .bankwesengesetz sonstZuBestellen erforderlich)

/-! ## Sätze -/

/-- **§ 102:** Eine zugewiesene Angelegenheit, die keine Rechtsstreitigkeit des Prozessgerichts ist: Gerichtshof im Verfahren außer Streitsachen; eine Rechtsstreitigkeit des Prozessgerichts oder eine nicht zugewiesene Angelegenheit ‚nicht geregelt‘; offene Wertung `offen`. -/
theorem zuweisung102_beispiele :
    zuweisung102 ⟨.sonstige, true, .nein⟩ = .besteht ∧ zuweisung102 ⟨.sonstige, true, .ja⟩ = .nichtGeregelt ∧
    zuweisung102 ⟨.sonstige, false, .nein⟩ = .nichtGeregelt ∧ zuweisung102 ⟨.sonstige, true, .offen⟩ = .offen := by decide

/-- **Spannung (RS0060104, RS0005796):** Bucheinsicht, nach dem Wortlaut nicht ausdrücklich dem Gericht zugewiesen: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung außer Streitsachen, zusammen `offen`; als zugewiesen eingegeben stimmen beide überein. Ebenso der Jahresabschluss. -/
theorem zuweisung102_wortlaut_und_rechtsprechung :
    zuweisungNach102 .wortlaut ⟨.bucheinsicht, false, .nein⟩ = .nichtGeregelt ∧
    zuweisungNach102 .rechtsprechung ⟨.bucheinsicht, false, .nein⟩ = .besteht ∧
    zuweisung102 ⟨.bucheinsicht, false, .nein⟩ = .offen ∧ zuweisung102 ⟨.bucheinsicht, true, .nein⟩ = .besteht ∧
    zuweisung102 ⟨.jahresabschluss, false, .ja⟩ = .offen ∧ zuweisungNach102 .rechtsprechung ⟨.jahresabschluss, false, .ja⟩ = .besteht := by
  decide

/-- **Abgleich mit `GmbHG.Beschlussanfechtung41` (§ 102 und § 42 Abs 2):** Die Anfechtungsklage ist eine Rechtsstreitigkeit des Prozessgerichts: § 102 regelt sie nicht, § 42 Abs 2 macht den Gerichtshof am Sitz ausschließlich zuständig und andere Gerichte unzuständig. -/
theorem zuweisung102_und_42 :
    zuweisung102 ⟨.sonstige, true, .ja⟩ = .nichtGeregelt ∧
    Beschlussanfechtung41.zustaendig42 .wortlaut .gerichtshofAmSitz .nein = .besteht ∧
    Beschlussanfechtung41.zustaendig42 .wortlaut .anderesGericht .nein = .ausgeschlossen := by decide

/-- **§ 104:** Sonst kein Staatskommissär, Bestellung erforderlich: nach dem Bankwesengesetz befugt, nach dem Kreditwesengesetz ‚nicht geregelt‘, zusammen `offen`; nicht erforderlich oder sonst ohnehin zu bestellen: ‚nicht geregelt‘. -/
theorem bestellung104_beispiele :
    bestellungNach104 .bankwesengesetz false .ja = .besteht ∧ bestellungNach104 .kreditwesengesetz false .ja = .nichtGeregelt ∧
    bestellung104 false .ja = .offen ∧ bestellung104 false .nein = .nichtGeregelt ∧ bestellung104 false .offen = .offen ∧
    bestellung104 true .ja = .nichtGeregelt := by decide

/-- **§ 104, Lesarten (für alle Eingaben):** Die Lesarten weichen genau dann ab, wenn sonst kein Staatskommissär zu bestellen ist und die Bestellung nicht verneint ist. -/
theorem lesarten104_abweichung (sonstZuBestellen : Bool) (erforderlich : Wertung) :
    (bestellungNach104 .kreditwesengesetz sonstZuBestellen erforderlich ≠ bestellungNach104 .bankwesengesetz sonstZuBestellen erforderlich ↔
      sonstZuBestellen = false ∧ erforderlich ≠ .nein) := by
  cases sonstZuBestellen <;> cases erforderlich <;> decide

end AustrianLawLean.GmbHG.Verfahren102
