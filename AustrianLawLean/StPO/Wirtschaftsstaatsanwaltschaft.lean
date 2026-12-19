import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Staatsanwaltschaft
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

/-!
# Wirtschafts- und Korruptionsstaatsanwaltschaft: Zuständigkeit und Abnahme (§§ 20a, 20b StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 20a (`NOR40258326`), § 20b (`NOR40140750`).

Das Modul rechnet, für welche Straftaten die Wirtschafts- und Korruptionsstaatsanwaltschaft (WKStA) zuständig ist (§ 20a Abs 1 Z 1 bis 9 mit den
Betragsgrenzen), welche Schritte ihr obliegen, die Zusammenarbeit mit dem Bundesamt (Abs 2), die Zuständigkeit für ausländische Ersuchen (Abs 3), das
Abtreten anderer Taten (Abs 4) sowie die Abnahme von Wirtschaftsstrafsachen und die Berichtspflicht der Staatsanwaltschaften (§ 20b).

Zitate:
* **§ 20a StPO:**
  * § 20a Abs 1 Satz 1: „Der WKStA obliegt für das gesamte Bundesgebiet die Leitung des Ermittlungsverfahrens, dessen Beendigung im Sinne des 10. und 11.“
  * § 20a Abs 1 Satz 2: „Hauptstücks sowie die Einbringung der Anklage und deren Vertretung im Hauptverfahren und im Verfahren vor dem Oberlandesgericht wegen folgender Vergehen oder Verbrechen:“
  * § 20a Abs 1 Z 1: „Veruntreuung, schwerer oder gewerbsmäßig schwerer Betrug, betrügerischer Datenverarbeitungsmissbrauch, Untreue, Förderungsmissbrauch, betrügerische Krida, ausgabenseitiger Betrug zum Nachteil der finanziellen Interessen der Europäischen Union und missbräuchliche Verwendung von Mitteln und Vermögenswerten zum Nachteil der finanziellen Interessen der Europäischen Union, soweit auf Grund bestimmter Tatsachen anzunehmen ist, dass der durch die Tat herbeigeführte Schaden 5 000 000 Euro übersteigt oder sich der Vorsatz darauf erstreckt (§ 133 Abs. 2 zweiter Fall, § 147 Abs. 3, § 148 zweiter Fall, § 148a Abs. 2 zweiter Fall, § 153 Abs. 3 zweiter Fall, § 153b Abs. 4, § 156 Abs. 2, § 168c Abs. 4 und § 168d Abs. 3 StGB);“
  * § 20a Abs 1 Z 2: „Betrügerisches Anmelden zur Sozialversicherung oder Bauarbeiter-Urlaubs- und Abfertigungskasse, soweit auf Grund bestimmter Tatsachen anzunehmen ist, dass das Ausmaß der vorenthaltenen Beiträge oder Zuschläge 5 000 000 Euro übersteigt oder sich der Vorsatz darauf erstreckt (§ 153d Abs. 2 und 3 StGB) und Organisierte Schwarzarbeit (§ 153e StGB);“
  * § 20a Abs 1 Z 3: „Grob fahrlässige Beeinträchtigung von Gläubigerinteressen gemäß § 159 Abs. 4 StGB, in den Fällen des § 159 Abs. 4 Z 1 und 2 StGB jedoch nur, soweit auf Grund bestimmter Tatsachen anzunehmen ist, dass der Befriedigungsausfall 5 000 000 Euro übersteigt;“
  * § 20a Abs 1 Z 4: „Ketten- oder Pyramidenspiele gemäß § 168a Abs. 2 StGB;“
  * § 20a Abs 1 Z 5: „Geschenkannahme durch Machthaber (§ 153a StGB), wettbewerbsbeschränkende Absprachen bei Vergabeverfahren (§ 168b StGB) und soweit auf Grund bestimmter Tatsachen anzunehmen ist, dass die Tat in Bezug auf einen 3 000 Euro übersteigenden Wert des Vorteils begangen wurde oder sich der Vorsatz darauf erstreckt, strafbare Verletzungen der Amtspflicht, Korruption und verwandte strafbare Handlungen nach den §§ 304 bis 309 StGB;“
  * § 20a Abs 1 Z 6: „Unvertretbare Darstellung wesentlicher Informationen über bestimmte Verbände (§ 163a StGB) und unvertretbare Berichte von Prüfern bestimmter Verbände (§ 163b StGB) sowie Vergehen nach dem Immobilien-Investmentfondsgesetz, BGBl. I Nr. 80/2003, Investmentfondsgesetz 2011, BGBl. I Nr. 77/2011, Kapitalmarktgesetz, BGBl. Nr. 625/1991, jeweils jedoch nur soweit die betroffene Gesellschaft über ein Stammkapital von zumindest 5 000 000 Euro oder über mehr als 2000 Beschäftigte verfügt, sowie Straftaten nach dem BörseG 2018, BGBl. I Nr. 107/2017, nach dem ElWOG 2010, BGBl. I Nr. 110/2010 und dem GWG 2011, BGBl. I Nr. 107/2011;“
  * § 20a Abs 1 Z 7: „in die Zuständigkeit der Gerichte fallende Finanzvergehen, soweit auf Grund bestimmter Tatsachen anzunehmen ist, dass der strafbestimmende Wertbetrag 5 000 000 Euro übersteigt oder sich der Vorsatz darauf erstreckt;“
  * § 20a Abs 1 Z 8: „Geldwäscherei (§ 165 StGB), soweit die Vermögensbestandteile aus einer in den vorstehenden Ziffern genannten Straftat herrühren;“
  * § 20a Abs 1 Z 9: „Kriminelle Vereinigung oder kriminelle Organisation (§§ 278 und 278a StGB), soweit die Vereinigung oder Organisation auf die Begehung einer in den vorstehenden Ziffern genannten Straftaten ausgerichtet ist.“
  * § 20a Abs 2: „Ermittlungsverfahren wegen der in Abs. 1 Z 5 und in § 20b Abs. 3 erwähnten Straftaten und mit diesen in Zusammenhang stehende Straftaten nach Abs. 1 Z 8 und 9 hat die WKStA nach den Bestimmungen dieses Bundesgesetzes in Zusammenarbeit mit dem Bundesamt zur Korruptionsprävention und Korruptionsbekämpfung zu führen, es sei denn, dass dessen Organe nicht rechtzeitig einschreiten können, das Bundesamt die Ermittlungen einer anderen kriminalpolizeilichen Behörde oder Dienststelle übertragen hat oder sonst ein wichtiger Grund vorliegt, Anordnungen an andere kriminalpolizeiliche Behörden oder Dienststellen zu richten.“
  * § 20a Abs 3 Satz 1: „Wegen der in Abs. 1 erwähnten Straftaten ist die WKStA auch für ausländische Ersuchen um Rechtshilfe und Übernahme der Strafverfolgung nach dem IV.“
  * § 20a Abs 3 Satz 2: „Hauptstück und § 60 ARHG, BGBl. Nr. 529/1979, die Anerkennung und Vollstreckung justizieller Entscheidungen nach § 1 Abs. 1 Z 1 lit. b und lit. h EU-JZG, BGBl. I Nr. 36/2004, und die Rechtshilfe in Strafsachen nach § 1 Abs. 1 Z 2 EU-JZG sowie entsprechende ausländische Ersuchen nach zwischenstaatlichen Übereinkommen zuständig.“
  * § 20a Abs 3 Satz 3: „Sie ist zentrale nationale Verbindungsstelle gegenüber OLAF und Eurojust, soweit Verfahren wegen derartiger Straftaten betroffen sind.“
  * § 20a Abs 4 Satz 1: „In den Fällen des Zusammenhangs mit in Abs. 1 erwähnten Straftaten hat die WKStA gemäß den §§ 25a, 26 und 27 vorzugehen.“
  * § 20a Abs 4 Satz 2: „Hinsichtlich anderer Taten hat die WKStA das Verfahren zu trennen und der danach zuständigen Staatsanwaltschaft abzutreten, soweit ihre Zuständigkeit nicht gemäß § 20b begründet wäre; darüber hinaus kann die WKStA auf diese Weise vorgehen, wenn das Verfahren wegen der ihre Zuständigkeit begründenden Straftaten beendet wird.“
* **§ 20b StPO:**
  * § 20b Abs 1: „Soweit zur wirksamen und zügigen Führung von Wirtschaftsstrafsachen besondere Kenntnisse des Wirtschaftslebens oder Erfahrungen mit solchen Verfahren erforderlich erscheinen, kann die WKStA eine Wirtschaftsstrafsache der zuständigen Staatsanwaltschaft abnehmen und diese an sich ziehen.“
  * § 20b Abs 2: „Wirtschaftsstrafsachen in diesem Sinn sind Verfahren wegen strafbarer Handlungen gegen fremdes Vermögen im Zusammenhang mit unternehmerischer Tätigkeit, die durch ihren Umfang oder die Komplexität oder die Vielzahl der Beteiligten des Verfahrens, die involvierten Wirtschaftskreise oder das besondere öffentliche Interesse an der Aufklärung der zu untersuchenden Sachverhalte gekennzeichnet sind.“
  * § 20b Abs 3: „Die WKStA kann nach Abs. 1 auch Verfahren wegen §§ 302 und 304 bis 309 StGB, soweit die Tat in Bezug auf einen 3 000 Euro nicht übersteigenden Wert des Vorteils begangen wurde, an sich ziehen, an denen wegen der Bedeutung der aufzuklärenden Straftat oder der Person des Tatverdächtigen ein besonderes öffentliches Interesse besteht.“
  * § 20b Abs 4 Satz 1: „Die Staatsanwaltschaften haben der WKStA unverzüglich über anhängige Verfahren nach den vorstehenden Absätzen zu berichten, die von ihr effizienter und zügiger geführt werden könnten.“
  * § 20b Abs 4 Satz 2: „Bis zur Entscheidung der WKStA haben sie ungeachtet dessen die erforderlichen Anordnungen zu treffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text: § 20a und § 20b je 0 Treffer. Das heißt: Im RIS ist dazu keine Rechtsprechung verzeichnet; es heißt nicht, dass es keine gibt. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚soweit auf Grund bestimmter Tatsachen anzunehmen ist‘ (§ 20a Abs 1 Z 1, 2, 5 und 7):** Der Satz steht vor ‚der Schaden übersteigt … oder sich der Vorsatz darauf erstreckt‘. Das Modell liest beide Alternativen als von der Annahme erfasst und nimmt den angenommenen Betrag als Eingabe (`Straftat20a.vermoegen` und die übrigen Konstruktoren mit Betrag).
* **‚übersteigt‘ und ‚zumindest‘ (Z 6):** ‚übersteigt‘ ist größer als (die Schwelle selbst begründet nichts), ‚zumindest‘ ist größer oder gleich (`schwellen_strikt`, `stammkapital_zumindest`). Bei den Beschäftigten (‚mehr als 2000‘) gilt größer als.
* **‚jeweils jedoch nur soweit‘ (Z 6):** Das Modell lässt die Betragsgrenze für die Darstellungs- und Prüferdelikte und die Vergehen nach den Fonds- und Kapitalmarktgesetzen gelten, nicht für die nach ‚sowie‘ angefügten Straftaten nach dem BörseG 2018, ElWOG 2010 und GWG 2011 (`Straftat20a.verbandsdelikt`, `Straftat20a.boerseElwogGwg`). Der Text ist an dieser Stelle mehrdeutig.
* **‚Organisierte Schwarzarbeit‘ (Z 2):** Das Modell lässt die Betragsgrenze nur für das betrügerische Anmelden gelten; die organisierte Schwarzarbeit steht hinter ‚und‘ (`Straftat20a.organisierteSchwarzarbeit`).
* **‚in den vorstehenden Ziffern genannte Straftat‘ (Z 8, Z 9):** Es kann die Straftat nach Art (ohne Betragsgrenze) oder die Straftat gemeint sein, für die die Ziffer die Zuständigkeit begründet (mit Betragsgrenze). Das Modell lässt die Lesart als Wertung offen (`geldwaescherei_lesarten`).
* **‚nach Abs. 1‘ (§ 20b Abs 3):** Abs 3 nennt das Verfahren des Abs 1 für das An-sich-Ziehen, aber eigene Voraussetzungen (Delikte, Wertgrenze, besonderes öffentliches Interesse). Das Modell rechnet Abs 3 mit seinen eigenen Voraussetzungen; die Voraussetzungen des Abs 1 (Wirtschaftsstrafsache) setzt es dafür nicht voraus, weil Amtsdelikte keine Vermögensdelikte im Sinn des Abs 2 sind (`anSichZiehenAbs3`).
* **‚erscheinen‘ und ‚effizienter und zügiger‘ (§ 20b Abs 1, Abs 4):** Wertungen der handelnden Stellen, als Eingabe geführt.
* **Überlappung von § 20a Abs 1 Z 5 und § 20b Abs 3 beim Vorsatz:** Z 5 begründet die Zuständigkeit schon, wenn sich der Vorsatz auf einen Vorteil über 3 000 Euro erstreckt; Abs 3 nennt den Vorsatz nicht und verlangt nur, dass die Tat einen Vorteil bis 3 000 Euro betrifft. Liegt der Wert bei höchstens 3 000 Euro, der Vorsatz aber darüber, trifft dem Wortlaut nach beides zu. Das Modell weist die Überlappung aus: Die Zuständigkeit nach Z 5 besteht, die Befugnis nach Abs 3 ist dann ‚offen‘ (`anSichZiehenAbs3` mit ‚vorsatzUeberGrenze‘, `amtsdelikt_vorsatz_ueberlappung`).
* **Gegenstand der Zusammenarbeit (§ 20a Abs 2):** Abs 2 nennt die Straftaten der Z 5, die des § 20b Abs 3 und die mit ihnen zusammenhängenden der Z 8 und 9. Z 5 ist in `Straftat20a` dargestellt; die Straftaten nach § 20b Abs 3 (auch § 302 StGB) gehören nicht zu den Straftaten der Z 1 bis 9, deshalb hat `Zusammenarbeitsgegenstand` dafür einen eigenen Fall. Ob ‚in Zusammenhang stehende Straftaten nach Abs. 1 Z 8 und 9‘ den Zusammenhang mit Z 5 oder mit § 20b Abs 3 meint, lässt der Text offen; das Modell nimmt beides als einen Eingabewert (‚imZusammenhangMitZ5OderAbs3‘).

## Befunde

* **Zuständigkeit (`schwellen_strikt`, `stammkapital_zumindest`, `amtsdelikt_grenze`, `geldwaescherei_lesarten`):** Die Betragsgrenzen sind scharf; für Amtsdelikte teilen sich § 20a (über 3 000 Euro) und § 20b Abs 3 (bis 3 000 Euro) den Bereich.
* **Schritte (`wksta_wie_staatsanwaltschaft`, `wkstaObliegt_wie_befugnis20`, `wksta_ohne_zustaendigkeit_keine_befugnis`):** Die WKStA hat im ihr zugewiesenen Bereich dieselben Befugnisse wie die Staatsanwaltschaft nach § 20, außerhalb ihrer Zuständigkeit keine.
* **Zusammenhang (`zusammenhang_wksta_beispiele`, `zusammenhang_wksta_trennung_immer`):** In den Fällen des Zusammenhangs geht die WKStA nach §§ 25a, 26 und 27 vor; die Rechenregeln der drei Paragraphen sind in `vorgehenBeiZusammenhang` zusammengeführt (Modul `StPO.ZustaendigkeitStaatsanwaltschaft`).
* **Zusammenarbeit (`gegenstand_zusammenarbeit_beispiele`):** Gegenstand sind die Straftaten der Z 5 und des § 20b Abs 3 sowie die damit zusammenhängende Geldwäscherei und kriminelle Vereinigung.
* **Ausland (`auslandszustaendigkeit_nur_wksta`, `auslandszustaendigkeit_verdraengt_nicht`):** Für ausländische Ersuchen ist nur die WKStA zuständig, soweit Abs 1 ihre Zuständigkeit begründet; die Zuständigkeit der anderen Stellen bleibt unberührt (nicht geregelt).
* **Abnahme (`wirtschaftsstrafsache_beispiele`, `an_sich_ziehen_wksta_beispiele`):** Die Abnahme setzt eine Wirtschaftsstrafsache und die Erforderlichkeit besonderer Kenntnisse voraus; die Wirtschaftsstrafsache hängt an einem Bereich unternehmerischer Tätigkeit und an mindestens einem Merkmal.

**Annahmen:** Die Hauptstücke 10 und 11 für die Beendigung sind dem Gliederungstext nicht entnommen; das Modell rechnet als Beendigung das Einstellen und den Rücktritt von der Verfolgung.

## Mutationstest

`tools/mutiere.py` (`-j 2`, `~/scratch/mut/s01x/`, Stand nach dem Fix vom 19. Dezember 2026): 91 Mutanten, 87 gültig, 84 getötet, 3 überlebt, 4 ungültig. Alle drei Überlebenden sind gleichwertig: Der Zweig für ‚offen‘ in `zustaendigAbs1` gibt für beide Werte dasselbe Ergebnis; der Operandentausch in `wirtschaftsstrafsache` und `anSichZiehenAbs1` betrifft die kommutativen `Wertung.und` und `Wertung.oder` (Satz `wertung_und_oder_vertauschbar` hält die Vertauschbarkeit fest).

Sätze ohne brechenden Mutanten im Werkzeuglauf (6 von 27): `wksta_wie_staatsanwaltschaft`, `wkstaObliegt_wie_befugnis20`, `schritte_beispiele`, `auslandszustaendigkeit_nur_wksta`, `zusammenhang_wksta_trennung_immer`, `wertung_und_oder_vertauschbar`. Definitionen ohne gültigen Werkzeug-Mutanten: `schwelleFuenfMillionen`, `schwelleVorteil`, `wkstaObliegt`, `auslandszustaendigkeit`. Dafür sechs Handmutanten (jede Schwelle um 1 hinauf und hinab, `wkstaObliegt` ohne den Rücktritt, `auslandszustaendigkeit` für alle Stellen wirksam), alle gültig und getötet (`schwellen_strikt`, `schwelle_je_ziffer`, `stammkapital_zumindest`, `amtsdelikt_grenze`, `schritte_beispiele`, `wkstaObliegt_wie_befugnis20`, `auslandszustaendigkeit_nur_wksta`, `auslandszustaendigkeit_verdraengt_nicht`). Die Brücken `wksta_wie_staatsanwaltschaft` und `wkstaObliegt_wie_befugnis20` sind Sätze über `Staatsanwaltschaft.befugnis20`; ein Mutant dort wird in `Staatsanwaltschaft` getötet, nicht hier. ‚auslandsbezug_gleich‘ gibt es nicht mehr.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20a, 20b StPO | `schwellen_strikt`, `stammkapital_zumindest`, `amtsdelikt_grenze`, `geldwaescherei_lesarten`, `wksta_wie_staatsanwaltschaft`

namespace AustrianLawLean.StPO.Wirtschaftsstaatsanwaltschaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)

/-! ## § 20a Abs 1: Zuständigkeit für bestimmte Straftaten -/

/-- Fünf Millionen Euro in Cent (Betragsgrenze der Z 1, 2, 3, 6 und 7). -/
def schwelleFuenfMillionen : Nat := 500_000_000

/-- Dreitausend Euro in Cent (Wertgrenze des Vorteils bei den Amtsdelikten der Z 5 und § 20b Abs 3). -/
def schwelleVorteil : Nat := 300_000

/-- Beschäftigtenzahl, die überschritten werden muss (Z 6). -/
def schwelleBeschaeftigte : Nat := 2000

/-- Die in § 20a Abs 1 Z 1 bis 8 genannten Straftaten mit den Angaben, die die Zuständigkeit bestimmen. Beträge in Cent; ‚Vorsatz‘ heißt: Der Vorsatz
    erstreckt sich auf einen Betrag über der Grenze. -/
inductive Straftat20a where
  /-- Z 1: Veruntreuung, Betrug, Untreue und verwandte Vermögensdelikte (Schaden). -/
  | vermoegen (schadenCent : Nat) (vorsatzUeberGrenze : Bool)
  /-- Z 2: Betrügerisches Anmelden zur Sozialversicherung (vorenthaltene Beiträge). -/
  | sozialversicherung (beitraegeCent : Nat) (vorsatzUeberGrenze : Bool)
  /-- Z 2: Organisierte Schwarzarbeit. -/
  | organisierteSchwarzarbeit
  /-- Z 3: Grob fahrlässige Beeinträchtigung von Gläubigerinteressen in den Fällen des § 159 Abs 4 Z 1 und 2 StGB (Befriedigungsausfall). -/
  | glaeubigerinteressenZ1Z2 (ausfallCent : Nat)
  /-- Z 3: Grob fahrlässige Beeinträchtigung von Gläubigerinteressen in den übrigen Fällen des § 159 Abs 4 StGB. -/
  | glaeubigerinteressenSonst
  /-- Z 4: Ketten- oder Pyramidenspiele. -/
  | kettenOderPyramidenspiele
  /-- Z 5: Geschenkannahme durch Machthaber und wettbewerbsbeschränkende Absprachen bei Vergabeverfahren. -/
  | korruptionOhneGrenze
  /-- Z 5: Amtspflichtverletzung und Korruption nach §§ 304 bis 309 StGB (Wert des Vorteils). -/
  | amtspflichtKorruption (vorteilCent : Nat) (vorsatzUeberGrenze : Bool)
  /-- Z 6: Darstellungs- und Prüferdelikte und Vergehen nach den Fonds- und Kapitalmarktgesetzen (Stammkapital in Cent, Zahl der Beschäftigten). -/
  | verbandsdelikt (stammkapitalCent : Nat) (beschaeftigte : Nat)
  /-- Z 6: Straftaten nach dem BörseG 2018, dem ElWOG 2010 und dem GWG 2011. -/
  | boerseElwogGwg
  /-- Z 7: Finanzvergehen (nur, wenn sie in die Zuständigkeit der Gerichte fallen; strafbestimmender Wertbetrag). -/
  | finanzvergehen (gerichtlich : Bool) (wertbetragCent : Nat) (vorsatzUeberGrenze : Bool)
  /-- Z 8: Geldwäscherei, soweit die Vermögensbestandteile aus einer Straftat der Z 1 bis 7 herrühren. -/
  | geldwaescherei (vortat : Straftat20a)
  deriving DecidableEq, Repr

/-- Ob die Straftat nach ihrer Ziffer (Z 1 bis 7) die Zuständigkeit der WKStA mit der Betragsgrenze begründet. Die Geldwäscherei (Z 8) ist hier nicht erfasst. -/
def schwelleErfuellt : Straftat20a → Bool
  | .vermoegen s v => decide (schwelleFuenfMillionen < s) || v
  | .sozialversicherung b v => decide (schwelleFuenfMillionen < b) || v
  | .organisierteSchwarzarbeit => true
  | .glaeubigerinteressenZ1Z2 a => decide (schwelleFuenfMillionen < a)
  | .glaeubigerinteressenSonst => true
  | .kettenOderPyramidenspiele => true
  | .korruptionOhneGrenze => true
  | .amtspflichtKorruption w v => decide (schwelleVorteil < w) || v
  | .verbandsdelikt k b => decide (schwelleFuenfMillionen ≤ k) || decide (schwelleBeschaeftigte < b)
  | .boerseElwogGwg => true
  | .finanzvergehen g w v => g && (decide (schwelleFuenfMillionen < w) || v)
  | .geldwaescherei _ => false

/-- Ob die Straftat nach ihrer Art in den Z 1 bis 7 genannt ist, ohne Betragsgrenze. -/
def artGenannt : Straftat20a → Bool
  | .finanzvergehen g _ _ => g
  | .geldwaescherei _ => false
  | _ => true

/-- § 20a Abs 1 Z 1 bis 8: Die WKStA ist für die genannten Straftaten zuständig, bei den Betragsgrenzen nur soweit anzunehmen ist, dass die Grenze überschritten
    wird oder sich der Vorsatz darauf erstreckt. Bei der Geldwäscherei (Z 8) hängt es davon ab, ob die Vortat nach Art oder mit Betragsgrenze gemeint ist
    (`vortatMitGrenze`, eine Wertung). Ist die Straftat nicht genannt, regelt Abs 1 nichts (nicht geregelt).
    * @key p20a/abs1/z1
    * @key p20a/abs1/z2
    * @key p20a/abs1/z3
    * @key p20a/abs1/z4
    * @key p20a/abs1/z5
    * @key p20a/abs1/z6
    * @key p20a/abs1/z7
    * @key p20a/abs1/z8 -/
def zustaendigAbs1 (vortatMitGrenze : Wertung) : Straftat20a → Ausgang
  | .geldwaescherei v =>
      match vortatMitGrenze with
      | .ja => hinreichend (schwelleErfuellt v)
      | .nein => hinreichend (artGenannt v)
      | .offen => if schwelleErfuellt v = artGenannt v then hinreichend (schwelleErfuellt v) else .offen
  | d => hinreichend (schwelleErfuellt d)

/-- Die Betragsgrenzen sind scharf: ‚übersteigt‘ heißt größer als, die Grenze selbst begründet nichts; ein Vorsatz darüber genügt. -/
theorem schwellen_strikt :
    zustaendigAbs1 .ja (.vermoegen 500_000_000 false) = .nichtGeregelt ∧
    zustaendigAbs1 .ja (.vermoegen 500_000_001 false) = .besteht ∧
    zustaendigAbs1 .ja (.vermoegen 0 true) = .besteht ∧
    zustaendigAbs1 .ja (.finanzvergehen false 600_000_000 true) = .nichtGeregelt := by
  decide

/-- Z 6: ‚zumindest‘ 5 Millionen Stammkapital genügt mit der Grenze selbst; bei den Beschäftigten muss die Zahl 2000 überschritten werden. -/
theorem stammkapital_zumindest :
    zustaendigAbs1 .ja (.verbandsdelikt 500_000_000 0) = .besteht ∧
    zustaendigAbs1 .ja (.verbandsdelikt 499_999_999 2000) = .nichtGeregelt ∧
    zustaendigAbs1 .ja (.verbandsdelikt 0 2001) = .besteht ∧
    zustaendigAbs1 .ja (.boerseElwogGwg) = .besteht := by
  decide

/-- Z 5: Die Amtsdelikte begründen die Zuständigkeit erst bei einem Vorteil über 3 000 Euro. -/
theorem amtsdelikt_grenze :
    zustaendigAbs1 .ja (.amtspflichtKorruption 300_000 false) = .nichtGeregelt ∧
    zustaendigAbs1 .ja (.amtspflichtKorruption 300_001 false) = .besteht ∧
    zustaendigAbs1 .ja (.korruptionOhneGrenze) = .besteht := by
  decide

/-- Z 8: Liegt die Vortat nach Art, aber nicht mit der Betragsgrenze unter Z 1 bis 7, hängt die Zuständigkeit von der Lesart ab. -/
theorem geldwaescherei_lesarten :
    zustaendigAbs1 .ja (.geldwaescherei (.vermoegen 1 false)) = .nichtGeregelt ∧
    zustaendigAbs1 .nein (.geldwaescherei (.vermoegen 1 false)) = .besteht ∧
    zustaendigAbs1 .offen (.geldwaescherei (.vermoegen 1 false)) = .offen := by
  decide

/-- Z 1 bis 7 je Ziffer an den Grenzen: Die Grenze selbst begründet nichts, ein Cent darüber schon, ein Vorsatz darüber genügt, die Dreitausend-Euro-Grenze der Amtsdelikte
    gilt nicht für die anderen Ziffern, und Finanzvergehen zählen nur, wenn sie gerichtlich zu verfolgen sind. -/
theorem schwelle_je_ziffer :
    schwelleErfuellt (.sozialversicherung 500_000_000 false) = false ∧ schwelleErfuellt (.sozialversicherung 500_000_001 false) = true ∧
    schwelleErfuellt (.sozialversicherung 300_001 false) = false ∧ schwelleErfuellt (.sozialversicherung 0 true) = true ∧
    schwelleErfuellt .organisierteSchwarzarbeit = true ∧
    schwelleErfuellt (.glaeubigerinteressenZ1Z2 500_000_000) = false ∧ schwelleErfuellt (.glaeubigerinteressenZ1Z2 500_000_001) = true ∧
    schwelleErfuellt (.glaeubigerinteressenZ1Z2 300_001) = false ∧
    schwelleErfuellt .glaeubigerinteressenSonst = true ∧ schwelleErfuellt .kettenOderPyramidenspiele = true ∧
    schwelleErfuellt (.vermoegen 300_001 false) = false ∧
    schwelleErfuellt (.finanzvergehen true 500_000_000 false) = false ∧ schwelleErfuellt (.finanzvergehen true 500_000_001 false) = true ∧
    schwelleErfuellt (.finanzvergehen true 300_001 false) = false ∧ schwelleErfuellt (.finanzvergehen true 0 true) = true ∧
    schwelleErfuellt (.finanzvergehen false 0 true) = false ∧ schwelleErfuellt (.geldwaescherei (.vermoegen 0 true)) = false := by
  decide

/-- Nach Art genannt sind alle Ziffern 1 bis 7; die Geldwäscherei als Vortat der Geldwäscherei und das nicht gerichtlich zu verfolgende Finanzvergehen nicht. -/
theorem art_genannt_je_ziffer :
    artGenannt (.vermoegen 0 false) = true ∧ artGenannt (.finanzvergehen true 0 false) = true ∧ artGenannt (.finanzvergehen false 0 true) = false ∧
    artGenannt (.geldwaescherei (.vermoegen 0 true)) = false := by
  decide

/-- Eine Geldwäscherei, deren Vortat selbst eine Geldwäscherei ist, ist in keiner Lesart erfasst. -/
theorem geldwaescherei_aus_geldwaescherei :
    zustaendigAbs1 .ja (.geldwaescherei (.geldwaescherei (.vermoegen 600_000_000 true))) = .nichtGeregelt ∧
    zustaendigAbs1 .nein (.geldwaescherei (.geldwaescherei (.vermoegen 600_000_000 true))) = .nichtGeregelt := by
  decide

/-- Beide Lesarten stimmen überein, wenn die Vortat die Grenze überschreitet: dann hängt das Ergebnis nicht von der Lesart ab. -/
theorem geldwaescherei_ueber_grenze_lesart_egal (w : Wertung) :
    zustaendigAbs1 w (.geldwaescherei (.vermoegen 600_000_000 false)) = .besteht := by
  cases w <;> decide

/-- § 20a Abs 1 Z 9: Die WKStA ist zuständig für die kriminelle Vereinigung oder Organisation, soweit sie auf die Begehung einer der Straftaten der Z 1 bis 8
    ausgerichtet ist. Ist sie auf mindestens eine zuständigkeitsbegründende Straftat ausgerichtet, besteht die Zuständigkeit; sonst sagt Z 9 nichts.
    * @key p20a/abs1/z9 -/
def kriminelleVereinigungZustaendig (vortatMitGrenze : Wertung) (ausgerichtetAuf : List Straftat20a) : Ausgang :=
  if ausgerichtetAuf.any (fun d => zustaendigAbs1 vortatMitGrenze d == .besteht) then .besteht
  else if ausgerichtetAuf.any (fun d => zustaendigAbs1 vortatMitGrenze d == .offen) then .offen
  else .nichtGeregelt

/-- Beispiele zu Z 9: Eine Vereinigung, die auf eine unter der Grenze liegende und eine zuständigkeitsbegründende Tat ausgerichtet ist, ist erfasst; auf nichts
    Genanntes ausgerichtet: nicht. -/
theorem vereinigung_wksta_beispiele :
    kriminelleVereinigungZustaendig .ja [.vermoegen 1 false, .korruptionOhneGrenze] = .besteht ∧
    kriminelleVereinigungZustaendig .ja [.vermoegen 1 false] = .nichtGeregelt ∧
    kriminelleVereinigungZustaendig .ja [] = .nichtGeregelt ∧
    kriminelleVereinigungZustaendig .offen [.geldwaescherei (.vermoegen 1 false)] = .offen := by
  decide

/-! ## § 20a Abs 1 Satz 1 und 2: Schritte der WKStA -/

/-- § 20a Abs 1 Satz 1 und 2: Der WKStA obliegt für das gesamte Bundesgebiet die Leitung des Ermittlungsverfahrens, dessen Beendigung (Einstellen, Rücktritt von
    der Verfolgung) sowie die Einbringung der Anklage wegen der Straftaten des Abs 1. `z` ist das Ergebnis der Zuständigkeit nach Abs 1; für die anderen Schritte
    regelt Satz 1 und 2 nichts (nicht geregelt).
    * @key p20a/abs1/satz1
    * @key p20a/abs1/satz2 -/
def wkstaObliegt (z : Ausgang) (schritt : Verfahrensschritt) : Ausgang :=
  match schritt with
  | .ermittlungsverfahrenLeiten | .einstellen | .ruecktrittVonVerfolgung | .anklageErheben => z
  | _ => .nichtGeregelt

/-- Brücke zu § 20: Im ihr zugewiesenen Bereich (Zuständigkeit nach Abs 1 besteht) hat die WKStA dieselben Befugnisse wie die Staatsanwaltschaft, in jedem
    Abschnitt und für jeden Schritt. -/
theorem wksta_wie_staatsanwaltschaft (ab : Verfahrensabschnitt) (a : Verfahrensschritt) (z : Ausgang) :
    Staatsanwaltschaft.befugnis20 .wksta ab a .besteht = Staatsanwaltschaft.befugnis20 .staatsanwaltschaft ab a z := by
  cases ab <;> cases a <;> rfl

/-- Brücke zu § 20: `wkstaObliegt` und `Staatsanwaltschaft.befugnis20` stimmen für die vier Schritte des Satzes 1 und 2 im Ermittlungsverfahren überein, für jedes
    Ergebnis `z` der Zuständigkeit nach Abs 1: besteht sie, besteht die Befugnis; ist sie offen, ist es auch die Befugnis; schweigt Abs 1, schweigt auch die Befugnis. -/
theorem wkstaObliegt_wie_befugnis20 (z : Ausgang) (a : Verfahrensschritt)
    (h : a = .ermittlungsverfahrenLeiten ∨ a = .einstellen ∨ a = .ruecktrittVonVerfolgung ∨ a = .anklageErheben) :
    wkstaObliegt z a = Staatsanwaltschaft.befugnis20 .wksta .ermittlungsverfahren a z := by
  rcases h with rfl | rfl | rfl | rfl <;> cases z <;> rfl

/-- Ohne Zuständigkeit nach Abs 1 hat die WKStA keine der Befugnisse des § 20: Schweigt Abs 1, schweigt auch die Befugnis (Beispiele aller vier Schritte). -/
theorem wksta_ohne_zustaendigkeit_keine_befugnis :
    Staatsanwaltschaft.befugnis20 .wksta .ermittlungsverfahren .anklageErheben (zustaendigAbs1 .ja (.vermoegen 1 false)) = .nichtGeregelt ∧
    Staatsanwaltschaft.befugnis20 .wksta .ermittlungsverfahren .einstellen (zustaendigAbs1 .ja (.vermoegen 1 false)) = .nichtGeregelt ∧
    Staatsanwaltschaft.befugnis20 .wksta .ermittlungsverfahren .ermittlungsverfahrenLeiten (zustaendigAbs1 .ja (.vermoegen 1 false)) = .nichtGeregelt ∧
    Staatsanwaltschaft.befugnis20 .wksta .ermittlungsverfahren .anklageErheben (zustaendigAbs1 .ja (.vermoegen 500_000_001 false)) = .besteht := by
  decide

/-- Beispiele zu Satz 1 und 2: Ist die Zuständigkeit gegeben, obliegen die genannten Schritte der WKStA; andere Schritte nicht. -/
theorem schritte_beispiele :
    wkstaObliegt .besteht .anklageErheben = .besteht ∧ wkstaObliegt .besteht .einstellen = .besteht ∧
    wkstaObliegt .besteht .ruecktrittVonVerfolgung = .besteht ∧ wkstaObliegt .besteht .ermittlungsverfahrenLeiten = .besteht ∧
    wkstaObliegt .besteht .rechtshilfeErledigen = .nichtGeregelt ∧ wkstaObliegt .nichtGeregelt .anklageErheben = .nichtGeregelt := by
  decide

/-! ## § 20a Abs 2: Zusammenarbeit mit dem Bundesamt -/

/-- Was Abs 2 als Straftat kennt: eine Straftat der Z 1 bis 8 (`Straftat20a`), die Straftaten nach § 20b Abs 3 (§ 302 und §§ 304 bis 309 StGB bei einem
    Vorteil bis 3 000 Euro, für die `Straftat20a` keine Darstellung hat) und die kriminelle Vereinigung oder Organisation der Z 9. -/
inductive Zusammenarbeitsgegenstand where
  /-- Eine Straftat der Z 1 bis 8. -/
  | nachAbs1 (d : Straftat20a)
  /-- Eine Straftat nach § 20b Abs 3: § 302 oder §§ 304 bis 309 StGB (`deliktNachAbs3`), bei einem Vorteil bis 3 000 Euro. -/
  | nachParagraph20bAbs3 (deliktNachAbs3 : Bool)
  /-- Z 9: kriminelle Vereinigung oder Organisation (§§ 278, 278a StGB). -/
  | kriminelleVereinigung
  deriving DecidableEq, Repr

/-- Ob der Gegenstand von Abs 2 vorliegt: Straftaten der Z 5 (Geschenkannahme durch Machthaber, Absprachen bei Vergabeverfahren, Amtspflichtverletzung und Korruption) und
    des § 20b Abs 3 (auch § 302 StGB) sowie die mit ihnen in Zusammenhang stehenden Straftaten der Z 8 (Geldwäscherei) und Z 9 (kriminelle Vereinigung oder Organisation).
    Alle anderen Straftaten gehören nicht zum Gegenstand.
    * @key p20a/abs2 -/
def gegenstandZusammenarbeit (d : Zusammenarbeitsgegenstand) (imZusammenhangMitZ5OderAbs3 : Bool) : Bool :=
  match d with
  | .nachAbs1 .korruptionOhneGrenze | .nachAbs1 (.amtspflichtKorruption _ _) => true
  | .nachAbs1 (.geldwaescherei _) => imZusammenhangMitZ5OderAbs3
  | .nachAbs1 _ => false
  | .nachParagraph20bAbs3 b => b
  | .kriminelleVereinigung => imZusammenhangMitZ5OderAbs3

/-- Beispiele zum Gegenstand von Abs 2: Straftaten der Z 5 und des § 20b Abs 3 (§ 302 StGB), die damit zusammenhängende Geldwäscherei (Z 8) und kriminelle Vereinigung
    (Z 9); ohne Zusammenhang gehören Z 8 und Z 9 nicht dazu. Andere Straftaten gehören nicht zum Gegenstand, denn Abs 2 zählt ihn mit den Ziffern auf; die Folge für
    sie steht in `zusammenarbeitMitBundesamt`. -/
theorem gegenstand_zusammenarbeit_beispiele :
    gegenstandZusammenarbeit (.nachAbs1 .korruptionOhneGrenze) false = true ∧ gegenstandZusammenarbeit (.nachAbs1 (.amtspflichtKorruption 0 false)) false = true ∧
    gegenstandZusammenarbeit (.nachParagraph20bAbs3 true) false = true ∧ gegenstandZusammenarbeit (.nachParagraph20bAbs3 false) true = false ∧
    gegenstandZusammenarbeit (.nachAbs1 (.geldwaescherei (.vermoegen 0 false))) true = true ∧
    gegenstandZusammenarbeit (.nachAbs1 (.geldwaescherei (.vermoegen 0 false))) false = false ∧
    gegenstandZusammenarbeit .kriminelleVereinigung true = true ∧ gegenstandZusammenarbeit .kriminelleVereinigung false = false ∧
    gegenstandZusammenarbeit (.nachAbs1 (.vermoegen 0 false)) true = false ∧ gegenstandZusammenarbeit (.nachAbs1 .boerseElwogGwg) true = false := by
  decide

/-- § 20a Abs 2: Ermittlungsverfahren wegen der in Z 5 und § 20b Abs 3 erwähnten Straftaten und mit diesen in Zusammenhang stehender Straftaten nach Z 8 und 9 hat
    die WKStA in Zusammenarbeit mit dem Bundesamt zur Korruptionsprävention und Korruptionsbekämpfung zu führen, es sei denn, dass dessen Organe nicht rechtzeitig
    einschreiten können, das Bundesamt die Ermittlungen übertragen hat oder sonst ein wichtiger Grund vorliegt. Beim Gegenstand und ohne Ausnahme besteht die Pflicht;
    sonst sagt Abs 2 nichts (nicht geregelt).
    * @key p20a/abs2 -/
def zusammenarbeitMitBundesamt (gegenstand : Bool) (nichtRechtzeitig uebertragen wichtigerGrund : Bool) : Ausgang :=
  if gegenstand && !(nichtRechtzeitig || uebertragen || wichtigerGrund) then .besteht else .nichtGeregelt

/-- Jede der drei Ausnahmen beseitigt die Pflicht. -/
theorem zusammenarbeit_ausnahmen :
    zusammenarbeitMitBundesamt true false false false = .besteht ∧ zusammenarbeitMitBundesamt true true false false = .nichtGeregelt ∧
    zusammenarbeitMitBundesamt true false true false = .nichtGeregelt ∧ zusammenarbeitMitBundesamt true false false true = .nichtGeregelt ∧
    zusammenarbeitMitBundesamt false false false false = .nichtGeregelt := by
  decide

/-! ## § 20a Abs 3: Ausländische Ersuchen und Verbindungsstelle -/

/-- § 20a Abs 3: Wegen der in Abs 1 erwähnten Straftaten ist die WKStA auch für ausländische Ersuchen um Rechtshilfe und Übernahme der Strafverfolgung, für die
    Anerkennung und Vollstreckung justizieller Entscheidungen und die Rechtshilfe nach dem EU-JZG sowie entsprechende Ersuchen nach zwischenstaatlichen
    Übereinkommen zuständig und zentrale nationale Verbindungsstelle gegenüber OLAF und Eurojust. Das gilt für die WKStA, soweit sie nach Abs 1 zuständig ist
    (`zustaendigNachAbs1`), und für alle genannten Gegenstände gleich (der Gegenstand ist deshalb kein Parameter); für andere Stellen sagt Abs 3 nichts („auch“, die
    Zuständigkeit der Staatsanwaltschaft nach § 20 Abs 3 bleibt unberührt: nicht geregelt).
    * @key p20a/abs3/satz1
    * @key p20a/abs3/satz2
    * @key p20a/abs3/satz3 -/
def auslandszustaendigkeit (s : Stelle) (zustaendigNachAbs1 : Ausgang) : Ausgang :=
  match s with
  | .wksta => zustaendigNachAbs1
  | _ => .nichtGeregelt

/-- Nur die WKStA hat die Zuständigkeit des Abs 3, und zwar genau soweit Abs 1 sie begründet; für jede andere Stelle sagt Abs 3 nichts. -/
theorem auslandszustaendigkeit_nur_wksta (s : Stelle) (z : Ausgang) :
    auslandszustaendigkeit .wksta z = z ∧ (s ≠ .wksta → auslandszustaendigkeit s z = .nichtGeregelt) := by
  refine ⟨rfl, ?_⟩
  intro h
  cases s <;> first | rfl | exact absurd rfl h

/-- Brücke zu § 20 Abs 3: Neben der WKStA bleibt die Staatsanwaltschaft für Rechtshilfeersuchen zuständig, soweit nichts anderes bestimmt ist (`Staatsanwaltschaft.rechtshilfeZustaendig`);
    Abs 3 verdrängt sie nicht („auch“). -/
theorem auslandszustaendigkeit_verdraengt_nicht :
    auslandszustaendigkeit .wksta (zustaendigAbs1 .ja (.vermoegen 500_000_001 false)) = .besteht ∧
    auslandszustaendigkeit .staatsanwaltschaft (zustaendigAbs1 .ja (.vermoegen 500_000_001 false)) = .nichtGeregelt ∧
    Staatsanwaltschaft.rechtshilfeZustaendig .staatsanwaltschaft false = .besteht := by
  decide

/-! ## § 20a Abs 4: Andere Taten -/

/-- Das Vorgehen der WKStA bei Zusammenhang mit den Straftaten des Abs 1 (§ 20a Abs 4 Satz 1: „gemäß den §§ 25a, 26 und 27“): die gemeinsame Führung nach § 26, die
    Schritte bei Unzuständigkeit nach § 25a und die Befugnis zur Trennung nach § 27. -/
structure Zusammenhangsvorgehen where
  /-- Pflicht zur gemeinsamen Führung nach § 26 (im Verhältnis zur WKStA, Abs 3). -/
  gemeinsamFuehren : Ausgang
  /-- Die Schritte nach § 25a, wenn sich die WKStA für unzuständig erachtet. -/
  schritte : List Verfahrensschritt
  /-- Befugnis, die Trennung nach § 27 anzuordnen. -/
  trennung : Ausgang
  deriving DecidableEq, Repr

/-- § 20a Abs 4 Satz 1: In den Fällen des Zusammenhangs mit in Abs 1 erwähnten Straftaten hat die WKStA gemäß den §§ 25a, 26 und 27 vorzugehen. Das Modell übernimmt die
    Rechenregeln der Zielnormen (Modul `StPO.ZustaendigkeitStaatsanwaltschaft`): `gemeinsamFuehren` mit dem Verhältnis zur WKStA (§ 26 Abs 3: untergeordnete Bedeutung des
    Verfahrens wegen der zuständigkeitsbegründenden Straftaten schließt den Zusammenhang aus), `schritteBeiUnzustaendigkeit` (§ 25a Abs 1) und `trennungAnordnen` (§ 27, auch
    für die WKStA).
    * @key p20a/abs4/satz1 -/
def vorgehenBeiZusammenhang (mehrereTaten mehrerePersonenBeteiligt : Bool) (engerSachlicherZusammenhang : Wertung) (vorlaeufigerRuecktritt : Bool)
    (untergeordneteBedeutung : Wertung) (getrenntNachParagraph27 : Bool) (erachtetSichFuerUnzustaendig anordnungenDuldenKeinenAufschub : Bool) : Zusammenhangsvorgehen :=
  { gemeinsamFuehren := ZustaendigkeitStaatsanwaltschaft.gemeinsamFuehren mehrereTaten mehrerePersonenBeteiligt engerSachlicherZusammenhang vorlaeufigerRuecktritt true
      untergeordneteBedeutung getrenntNachParagraph27
    schritte := ZustaendigkeitStaatsanwaltschaft.schritteBeiUnzustaendigkeit erachtetSichFuerUnzustaendig anordnungenDuldenKeinenAufschub
    trennung := ZustaendigkeitStaatsanwaltschaft.trennungAnordnen .wksta }

/-- Beispiele zu Abs 4 Satz 1: Bei mehreren Taten führt die WKStA gemeinsam; ist das Verfahren wegen der zuständigkeitsbegründenden Straftaten von untergeordneter Bedeutung, besteht
    der Zusammenhang im Verhältnis zur WKStA nicht (§ 26 Abs 3); erachtet sie sich für unzuständig, trifft sie die dringenden Anordnungen und tritt ab (§ 25a); die Trennung
    kann sie anordnen (§ 27). -/
theorem zusammenhang_wksta_beispiele :
    vorgehenBeiZusammenhang true false .nein false .nein false false false = ⟨.besteht, [], .besteht⟩ ∧
    vorgehenBeiZusammenhang true false .nein false .ja false false false = ⟨.nichtGeregelt, [], .besteht⟩ ∧
    vorgehenBeiZusammenhang true false .nein false .nein false true true = ⟨.besteht, [.dringendeAnordnungenTreffen, .abtreten], .besteht⟩ ∧
    vorgehenBeiZusammenhang true false .nein false .nein true false false = ⟨.nichtGeregelt, [], .besteht⟩ ∧
    vorgehenBeiZusammenhang false true .nein false .nein false false false = ⟨.besteht, [], .besteht⟩ ∧
    vorgehenBeiZusammenhang false false .nein false .nein false false false = ⟨.nichtGeregelt, [], .besteht⟩ ∧
    vorgehenBeiZusammenhang true false .nein false .nein false true false = ⟨.besteht, [.abtreten], .besteht⟩ := by
  decide

/-- Die Trennung nach § 27 hat die WKStA in jedem Fall in der Hand (§ 27, auch für die WKStA), die gemeinsame Führung hängt am Zusammenhang und seinen Ausnahmen. -/
theorem zusammenhang_wksta_trennung_immer (a b : Bool) (c : Wertung) (d : Bool) (e : Wertung) (f g h : Bool) :
    (vorgehenBeiZusammenhang a b c d e f g h).trennung = .besteht := by
  rfl

/-- Ergebnis zu § 20a Abs 4 Satz 2: Pflicht und Befugnis, das Verfahren zu trennen und abzutreten. -/
structure Abtretung where
  pflicht : Ausgang
  befugnis : Ausgang
  deriving DecidableEq, Repr

/-- § 20a Abs 4 Satz 2: Hinsichtlich anderer Taten hat die WKStA das Verfahren zu trennen und der danach zuständigen Staatsanwaltschaft abzutreten, soweit ihre
    Zuständigkeit nicht gemäß § 20b begründet wäre (Pflicht); darüber hinaus kann sie so vorgehen, wenn das Verfahren wegen der ihre Zuständigkeit begründenden
    Straftaten beendet wird (Befugnis). Beides betrifft nur andere Taten.
    * @key p20a/abs4/satz2 -/
def abtretungAndererTaten (andereTat : Bool) (zustaendigNach20b : Bool) (verfahrenWegenAbs1Beendet : Bool) : Abtretung :=
  { pflicht := hinreichend (andereTat && !zustaendigNach20b)
    befugnis := hinreichend (andereTat && verfahrenWegenAbs1Beendet) }

/-- Beispiele zu Abs 4 Satz 2. -/
theorem abtretung_wksta_beispiele :
    abtretungAndererTaten true false false = ⟨.besteht, .nichtGeregelt⟩ ∧
    abtretungAndererTaten true true true = ⟨.nichtGeregelt, .besteht⟩ ∧
    abtretungAndererTaten false false true = ⟨.nichtGeregelt, .nichtGeregelt⟩ := by
  decide

/-! ## § 20b: Abnahme von Wirtschaftsstrafsachen -/

/-- § 20b Abs 2: Wirtschaftsstrafsachen sind Verfahren wegen strafbarer Handlungen gegen fremdes Vermögen im Zusammenhang mit unternehmerischer Tätigkeit, die
    durch Umfang, Komplexität, Vielzahl der Beteiligten, die involvierten Wirtschaftskreise oder das besondere öffentliche Interesse gekennzeichnet sind. Beide
    Voraussetzungen des Bereichs und mindestens ein Merkmal sind nötig; die Merkmale sind Wertungen.
    * @key p20b/abs2 -/
def wirtschaftsstrafsache (gegenFremdesVermoegen imZusammenhangMitUnternehmerischerTaetigkeit : Bool)
    (umfang komplexitaet vielzahlBeteiligte wirtschaftskreise oeffentlichesInteresse : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (gegenFremdesVermoegen && imZusammenhangMitUnternehmerischerTaetigkeit))
    (Wertung.oder umfang (Wertung.oder komplexitaet (Wertung.oder vielzahlBeteiligte (Wertung.oder wirtschaftskreise oeffentlichesInteresse))))

/-- Beispiele zu Abs 2: Bereich nötig, ein Merkmal genügt, ohne Merkmal nein, offene Merkmale lassen es offen. -/
theorem wirtschaftsstrafsache_beispiele :
    wirtschaftsstrafsache true true .ja .nein .nein .nein .nein = .ja ∧
    wirtschaftsstrafsache false true .ja .ja .ja .ja .ja = .nein ∧
    wirtschaftsstrafsache true true .nein .nein .nein .nein .nein = .nein ∧
    wirtschaftsstrafsache true true .nein .offen .nein .nein .nein = .offen := by
  decide

/-- Jedes der fünf Merkmale für sich genügt für eine Wirtschaftsstrafsache, wenn der Bereich vorliegt (‚oder‘ im Text). -/
theorem wirtschaftsstrafsache_jedes_merkmal :
    wirtschaftsstrafsache true true .ja .nein .nein .nein .nein = .ja ∧ wirtschaftsstrafsache true true .nein .ja .nein .nein .nein = .ja ∧
    wirtschaftsstrafsache true true .nein .nein .ja .nein .nein = .ja ∧ wirtschaftsstrafsache true true .nein .nein .nein .ja .nein = .ja ∧
    wirtschaftsstrafsache true true .nein .nein .nein .nein .ja = .ja := by
  decide

/-- § 20b Abs 1: Soweit zur wirksamen und zügigen Führung von Wirtschaftsstrafsachen besondere Kenntnisse des Wirtschaftslebens oder Erfahrungen mit solchen Verfahren
    erforderlich erscheinen, kann die WKStA eine Wirtschaftsstrafsache der zuständigen Staatsanwaltschaft abnehmen und an sich ziehen. Sind beide Voraussetzungen
    gegeben, besteht die Befugnis; fehlt eine, sagt Abs 1 nichts (nicht geregelt: Abs 3 kann eine andere Befugnis geben).
    * @key p20b/abs1 -/
def anSichZiehenAbs1 (wirtschaftsstrafsache besondereKenntnisseErforderlich : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und wirtschaftsstrafsache besondereKenntnisseErforderlich)

/-- § 20b Abs 3: Die WKStA kann auch Verfahren wegen §§ 302 und 304 bis 309 StGB an sich ziehen, soweit die Tat in Bezug auf einen 3 000 Euro nicht übersteigenden Wert
    des Vorteils begangen wurde und wegen der Bedeutung der Straftat oder der Person des Tatverdächtigen ein besonderes öffentliches Interesse besteht. Alle drei
    Voraussetzungen zusammen geben die Befugnis; fehlt eine, sagt Abs 3 nichts (nicht geregelt).
    * @key p20b/abs3 -/
def anSichZiehenAbs3 (deliktNachAbs3 : Bool) (vorteilCent : Nat) (vorsatzUeberGrenze : Bool) (besonderesOeffentlichesInteresse : Wertung) : Ausgang :=
  if deliktNachAbs3 && decide (vorteilCent ≤ schwelleVorteil) then
    match vonWertungHinreichend besonderesOeffentlichesInteresse with
    | .besteht => if vorsatzUeberGrenze then .offen else .besteht
    | andere => andere
  else .nichtGeregelt

/-- ‚und‘ und ‚oder‘ der Wertungen sind vertauschbar: Das Vertauschen der Argumente in `wirtschaftsstrafsache` und `anSichZiehenAbs1` ändert nichts (Gleichwertigkeit der Mutanten, siehe Mutationstest). -/
theorem wertung_und_oder_vertauschbar (a b : Wertung) :
    Wertung.und a b = Wertung.und b a ∧ Wertung.oder a b = Wertung.oder b a := by
  cases a <;> cases b <;> exact ⟨rfl, rfl⟩

/-- Beispiele zu Abs 1 und Abs 3. -/
theorem an_sich_ziehen_wksta_beispiele :
    anSichZiehenAbs1 .ja .ja = .besteht ∧ anSichZiehenAbs1 .ja .nein = .nichtGeregelt ∧ anSichZiehenAbs1 .offen .ja = .offen ∧
    anSichZiehenAbs3 true 300_000 false .ja = .besteht ∧ anSichZiehenAbs3 true 300_001 false .ja = .nichtGeregelt ∧
    anSichZiehenAbs3 false 0 false .ja = .nichtGeregelt ∧ anSichZiehenAbs3 true 0 false .nein = .nichtGeregelt ∧
    anSichZiehenAbs3 true 0 false .offen = .offen := by
  decide

/-- Brücke zwischen § 20a Abs 1 Z 5 und § 20b Abs 3 ohne Vorsatz: Die Amtsdelikte teilen sich am Wert des Vorteils auf. Ist die WKStA nach Z 5 zuständig (Vorteil über
    3 000 Euro, ohne Vorsatz darüber), ist das Verfahren nach § 20b Abs 3 nicht mehr heranzuziehen. (Mit Vorsatz auf einen Vorteil über 3 000 Euro überlappen Z 5 und Abs 3:
    `amtsdelikt_vorsatz_ueberlappung`.) -/
theorem amtsdelikt_zustaendig_oder_an_sich_ziehen (v : Nat) (i : Wertung) :
    zustaendigAbs1 .ja (.amtspflichtKorruption v false) = .besteht → anSichZiehenAbs3 true v false i = .nichtGeregelt := by
  intro h
  have hv : 300_000 < v := by
    by_cases c : 300_000 < v
    · exact c
    · simp [zustaendigAbs1, hinreichend, schwelleErfuellt, schwelleVorteil, c] at h
  have hn : ¬ v ≤ 300_000 := by omega
  simp [anSichZiehenAbs3, schwelleVorteil, hn]

/-- Überlappung bei Vorsatz: Liegt der Wert des Vorteils bei höchstens 3 000 Euro, der Vorsatz erstreckt sich aber auf einen höheren Vorteil, ist die WKStA schon nach Z 5
    zuständig, und die Voraussetzung des § 20b Abs 3 (Wert nicht über 3 000 Euro) liegt dem Wortlaut nach auch vor. Ob Abs 3 dann daneben noch gilt, sagt der Text nicht
    (Abs 3 kennt den Vorsatz nicht): Das Ergebnis des Abs 3 ist dann ‚offen‘, wenn sonst die Befugnis bestünde. Die Zuständigkeit nach Z 5 besteht in jedem Fall. -/
theorem amtsdelikt_vorsatz_ueberlappung (v : Nat) (hv : v ≤ 300_000) :
    zustaendigAbs1 .ja (.amtspflichtKorruption v true) = .besteht ∧ anSichZiehenAbs3 true v true .ja = .offen ∧
    anSichZiehenAbs3 true v true .nein = .nichtGeregelt := by
  simp [zustaendigAbs1, hinreichend, schwelleErfuellt, anSichZiehenAbs3, schwelleVorteil, hv, vonWertungHinreichend]

/-- § 20b Abs 4: Die Staatsanwaltschaften haben der WKStA unverzüglich über anhängige Verfahren nach den vorstehenden Absätzen zu berichten, die von ihr effizienter
    und zügiger geführt werden könnten (Satz 1); bis zur Entscheidung der WKStA haben sie ungeachtet dessen die erforderlichen Anordnungen zu treffen (Satz 2).
    Satz 1: Verfahren nach Abs 1 bis 3 und Wertung ‚effizienter und zügiger‘ ja → Pflicht; Satz 2: solange die WKStA nicht entschieden hat → Pflicht.
    * @key p20b/abs4/satz1
    * @key p20b/abs4/satz2 -/
def berichtspflicht (verfahrenNachAbs1bis3 : Bool) (effizienterUndZuegigerDurchWksta : Wertung) : Ausgang :=
  if verfahrenNachAbs1bis3 then vonWertungHinreichend effizienterUndZuegigerDurchWksta else .nichtGeregelt

/-- Satz 2 von § 20b Abs 4: Bis die WKStA entschieden hat, bleibt die Anordnungspflicht der Staatsanwaltschaft bestehen. -/
def anordnungenBisEntscheidung (wkstaHatEntschieden : Bool) : Ausgang :=
  if wkstaHatEntschieden then .nichtGeregelt else .besteht

/-- Beispiele zu Abs 4. -/
theorem berichtspflicht_beispiele :
    berichtspflicht true .ja = .besteht ∧ berichtspflicht true .nein = .nichtGeregelt ∧ berichtspflicht false .ja = .nichtGeregelt ∧
    berichtspflicht true .offen = .offen ∧ anordnungenBisEntscheidung false = .besteht ∧ anordnungenBisEntscheidung true = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.Wirtschaftsstaatsanwaltschaft
