import AustrianLawLean.Grundlagen.Wertung

/-!
# Anwachsung und Lasten des frei gewordenen Erbteils (§§ 560, 563 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Neuntes Hauptstück „Gewillkürte Erbfolge“: § 560 (`NOR40172841`, „Anwachsung“), § 563 (`NOR40172842`). Die Einsetzung bestimmter und unbestimmter Erbteile (§§ 554 bis 559) steht in `ABGB.ErbeinsetzungAnteile`, der Vorrang des Erbeserben (§ 537) in `ABGB.ErbeserbenErbfaehigkeit`, die Erbantrittserklärung in `ABGB.Erbantritt`. Die §§ 561, 562 sind aufgehoben beziehungsweise nicht Teil dieses Pakets (nicht modelliert).

Zitate:
* **§ 560 Abs 1 ABGB:** „Wenn der Verstorbene über die gesamte Verlassenschaft verfügt und mehrere Erben eingesetzt hat, einer der Erben aber von seinem Erbrecht keinen Gebrauch machen kann oder will und für diesen kein Ersatzerbe bestimmt ist, wächst der frei gewordene Teil im Zweifel den übrigen eingesetzten Erben im Verhältnis ihrer Erbteile an. Gleiches gilt, wenn die Einsetzung eines von mehreren Erben unwirksam ist.“
* **§ 560 Abs 2 ABGB:** „Kommt es zu keiner Anwachsung, so fällt der frei gewordene Teil an die gesetzlichen Erben.“
* **§ 563 ABGB:** „Wer den frei gewordenen Erbteil erhält, übernimmt auch die damit verknüpften Lasten, soweit sie nicht in höchstpersönlichen Verpflichtungen des eingesetzten Erben bestehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 560 (4 Treffer, alle gelesen), § 563 (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH. Die gelesenen Rechtssätze sind zu den damaligen §§ 560 bis 562 ergangen und großteils vor dem ErbRÄG 2015; ihre Übertragbarkeit auf den geltenden Wortlaut ist an den Rechtssätzen selbst nicht geprüft.
* **§§ 560 bis 563, OGH RS0107602** (`ECLI:AT:OGH0002:1997:RS0107602`, 4Ob88/97p, zuletzt 1Ob208/98i, 28. 7. 1998): »Hat der Erblasser mehrere Erben eingesetzt und gelangen einzelne von ihnen nicht zur Erbschaft, so entscheidet der Wille des Erblassers, wer ihren Teil erhält.« Hat er nichts anderes verfügt, komme es (unter bestimmten Voraussetzungen) zur Anwachsung; diese beruhe auf dem vermuteten Willen des Erblassers, die gesetzlichen Vorschriften über die Anwachsung seien daher Auslegungsregeln, die dem wie immer bewiesenen anderen Willen des Testators weichen. Das Modell führt es als `anderer_wille_geht_vor`.
* **§ 560, OGH RS0015374** (`ECLI:AT:OGH0002:1969:RS0015374`, 6Ob20/69, 5. 2. 1969): Werde für mehrere auf unbestimmte Teile eingesetzte Erben ein Nach- oder ein Ersatzerbe bestimmt, so stehe dies dem Zuwachs nach § 560 ABGB nicht entgegen, wenn nur einer der Testamentserben vor dem Erblasser gestorben ist; die Nach- und Ersatzerbschaft werde erst nach dem Tod aller auf unbestimmte Teile eingesetzten Erben wirksam. Das Modell führt es als `gemeinsamer_ersatzerbe_hindert_nicht`.
* **§ 560, OGH RS0012375** (`ECLI:AT:OGH0002:1984:RS0012375`, zuletzt 2Ob251/12v, 2013): Zur Einordnung einer Einsetzung zu gleichen Teilen als bestimmt; im Einzelnen `ABGB.ErbeinsetzungAnteile`. Nicht modelliert.
* **§ 560, OGH RS0107604** (`ECLI:AT:OGH0002:1997:RS0107604`, 4Ob88/97p, 22. 4. 1997): Wird ein Teil des Nachlasses durch Erbsentschlagung frei, so erhält der gesetzliche Erbe auch dann seine Quote, wenn er im Testament auf einen bestimmten Teil eingesetzt ist; § 562 (alt) betreffe nur die Erbfolge aufgrund des Testamentes. Zur Rechtslage vor dem ErbRÄG 2015; für den geltenden § 560 nicht verwertet.
* **§ 563:** Es ist nur der Rechtssatz RS0107602 zu den §§ 560 bis 563 gefunden, der zur Frage der Lasten nichts sagt.

## Spannungen

Keine Spannung belegt: Die gelesenen Rechtssätze bestätigen den Wortlaut („im Zweifel“) oder ergänzen ihn, ohne ihm zu widersprechen.

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 560 sagt „für diesen kein Ersatzerbe bestimmt ist“; ein Ersatzerbe für den Weggefallenen hindert die Anwachsung. Ob auch ein gemeinsamer Ersatzerbe für mehrere Erben hindert, sagt der Wortlaut nicht (`Lesart560.wortlaut` gibt `offen`). RS0015374 sagt für mehrere auf unbestimmte Teile eingesetzte Erben, ein gemeinsamer Nach- oder Ersatzerbe stehe dem Zuwachs nicht entgegen, wenn nur einer der Testamentserben vor dem Erblasser gestorben ist (`Lesart560.rechtsprechung`, nur für diesen Fall: Eingaben unbestimmte Teile und nur einer vorverstorben, sonst `offen`). Das ist keine Spannung, weil der Wortlaut dazu nichts sagt; die Rechtssätze stammen zum damaligen Recht.
* § 560 sagt »keinen Gebrauch machen kann oder will« und „unwirksam“; die Gründe (Ausschlagung, Vorversterben, Erbunwürdigkeit, Erbverzicht) sind im Einzelnen nicht aufgezählt. Das Modell nimmt das Freiwerden als Wertung.
* § 560 Abs 2 sagt „Kommt es zu keiner Anwachsung, so fällt der frei gewordene Teil an die gesetzlichen Erben“. Buchstäblich gilt das auch, wenn ein Ersatzerbe bestimmt ist oder der Erblasser anders wollte; dort erhält aber der vom Willen des Erblassers Bestimmte den Teil (RS0107602), und der Wortlaut nennt diesen Dritten nicht. Das Modell gibt dann `offen` (`keinAndererGrund`), nicht `ja`.
* § 560 sagt „im Zweifel“; ob ein anderer Wille des Erblassers vorliegt, nimmt das Modell als Wertung andererWille (RS0107602 sagt, die Regeln wichen dem wie immer bewiesenen anderen Willen).
* § 560 sagt „im Verhältnis ihrer Erbteile“; wie gerundet wird, sagt der Wortlaut nicht. Das Modell rechnet über einem neuen Nenner ohne Rundung.
* § 563 sagt „Wer den frei gewordenen Erbteil erhält“; das ist der Anwachsungserbe ebenso wie der gesetzliche Erbe. Das Modell unterscheidet nicht nach dem Erwerber. Was „höchstpersönlichen Verpflichtungen“ sind, sagt der Wortlaut nicht (siehe `ABGB.ErbrechtBegriffeTitel`, § 531).

## Befunde

* **§ 560 Abs 1: Der frei gewordene Teil wächst den übrigen Erben genau dann an, wenn über die gesamte Verlassenschaft verfügt ist, mehrere Erben eingesetzt waren (mindestens ein übriger Erbe bleibt), ein Teil frei wird, kein Ersatzerbe für den Weggefallenen bestimmt ist und kein anderer Wille des Erblassers vorliegt (`anwachsung_gdw`, `anderer_wille_geht_vor`, `ersatzerbe_fuer_diesen_hindert`, `gemeinsamer_ersatzerbe_hindert_nicht`, `gemeinsamer_ersatzerbe_sonst_offen`, `ohne_uebrigen_erben_keine_anwachsung`).**
* **§ 560 Abs 2: Ist ein Teil frei geworden und kommt es zu keiner Anwachsung, fällt der Teil an die gesetzlichen Erben, sofern die Anwachsung nicht wegen eines Ersatzerben oder eines anderen Willens des Erblassers ausbleibt; dann sagt § 560 Abs 2 nichts (`offen`); ohne frei gewordenen Teil fällt nichts an sie; beides zugleich ist nie der Fall (`gesetzliche_gdw_keine_anwachsung`, `ersatzerbe_oder_wille_keine_aussage`, `ohne_freien_teil_nichts`, `anwachsung_und_anfall_nie_beides`).**
* **§ 560 Abs 1: Die Anwachsung erfolgt im Verhältnis der Erbteile: Jeder übrige Erbe gewinnt den Anteil am frei gewordenen Teil im Verhältnis seines Zählers, und niemand verliert (`zuwachs_nie_weniger`, `zuwachs_im_verhaeltnis`, `nenner_nach_anwachsung`).**
* **§ 563: Der Erwerber übernimmt die Lasten, außer sie bestehen in höchstpersönlichen Verpflichtungen; zu dem, der den Teil nicht erhält, sagt § 563 nichts (`last_gdw`, `last_hoechstpersoenlich_nie`, `last_ohne_erwerb_keine_aussage`).**
* **Nicht-Leerheit:** `beispiele_560`, `beispiele_563` erreichen jeden Ausgang.

**Annahmen:** (1) Die Erbteile sind positive Zähler über einem gemeinsamen Nenner `d`; der frei gewordene Teil `frei` ist höchstens `d`. (2) Bei einer Verfügung über die gesamte Verlassenschaft sind die Erbteile erschöpfend (Summe der Zähler gleich `d`). (3) Alle Tatsachen und Wertungen sind Eingaben ohne Voreinstellung. (4) Die Rechtssätze zu § 560 sind auf die geltende Fassung nicht geprüft. (5) Der Anfall an die gesetzlichen Erben setzt einen frei gewordenen Teil voraus (Abs 2 spricht vom „frei gewordenen Teil“); ohne ihn gibt das Modell `nein`. Bleibt die Anwachsung nur wegen eines Ersatzerben oder eines anderen Willens aus, gibt es `offen`.

## Nicht modelliert

* § 560: die Gründe des Freiwerdens im Einzelnen (siehe `ABGB.Erbantritt`, `ABGB.Erbunwuerdigkeit`), der Vorrang des Erbeserben (siehe `ABGB.ErbeserbenErbfaehigkeit`), der Ersatzerbe und der Nacherbe selbst (RS0015374), die Erbsentschlagung und die Quote der gesetzlichen Erben (RS0107604, siehe `ABGB.Erbrecht`), die Einordnung als bestimmte Einsetzung (siehe `ABGB.ErbeinsetzungAnteile`).
* § 563: die Haftung für die Lasten im Einzelnen und die Abgrenzung höchstpersönlicher Verpflichtungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 560, 563 ABGB (Anwachsung, Lasten des frei gewordenen Teils), OGH RS0107602, RS0015374 | `anwachsung_gdw`, `anderer_wille_geht_vor`, `ersatzerbe_fuer_diesen_hindert`, `gemeinsamer_ersatzerbe_hindert_nicht`, `ohne_uebrigen_erben_keine_anwachsung`, `gesetzliche_gdw_keine_anwachsung`, `ersatzerbe_oder_wille_keine_aussage`, `anwachsung_und_anfall_nie_beides`, `zuwachs_nie_weniger`, `zuwachs_im_verhaeltnis`, `nenner_nach_anwachsung`

namespace AustrianLawLean.ABGB.ErbeinsetzungAnwachsung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ob und für wen ein Ersatzerbe bestimmt ist (§ 560 Abs 1). -/
inductive Ersatzerbe where
  /-- Kein Ersatzerbe bestimmt. -/
  | keiner
  /-- Ein Ersatzerbe für den weggefallenen Erben bestimmt (nur für diesen). -/
  | fuerDiesen
  /-- Ein gemeinsamer Ersatzerbe für mehrere Erben bestimmt (RS0015374: wirksam erst nach dem Wegfall aller). -/
  | gemeinsamFuerAlle
  deriving DecidableEq, Repr

/-- Lesarten zum gemeinsamen Ersatzerben (siehe Wortlautfragen). -/
inductive Lesart560 where
  /-- Wortlaut: „für diesen kein Ersatzerbe bestimmt ist“; ob ein gemeinsamer Ersatzerbe darunter fällt, sagt er nicht. -/
  | wortlaut
  /-- OGH RS0015374 (zum damaligen Recht): Ein gemeinsamer Nach- oder Ersatzerbe für mehrere auf unbestimmte Teile eingesetzte Erben steht dem Zuwachs nicht entgegen, wenn nur einer der Testamentserben vor dem Erblasser gestorben ist. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 560 Abs 1: Hindert der Ersatzerbe die Anwachsung? Ein Ersatzerbe für den Weggefallenen: `ja`. Kein Ersatzerbe: `nein`. Ein gemeinsamer Ersatzerbe: Wortlaut `offen`; Rechtsprechung `nein`, wenn alle Erben auf unbestimmte Teile eingesetzt sind und nur einer vor dem Erblasser gestorben ist, sonst `offen` (der Rechtssatz nennt nur diesen Fall). -/
def ersatzerbeHindert (l : Lesart560) (ersatz : Ersatzerbe) (unbestimmteTeile nurEinerVorErblasserGestorben : Bool) : Wertung :=
  match ersatz with
  | .keiner => nein
  | .fuerDiesen => ja
  | .gemeinsamFuerAlle =>
      match l with
      | .wortlaut => offen
      | .rechtsprechung => if unbestimmteTeile && nurEinerVorErblasserGestorben then nein else offen

/-- § 560 Abs 1: Wächst der frei gewordene Teil den übrigen Erben an (`ja`)? Nur wenn über die gesamte Verlassenschaft verfügt ist, mindestens ein übriger Erbe bleibt, der Teil frei wird, kein Ersatzerbe die Anwachsung hindert (`ersatzerbeHindert`) und kein anderer Wille des Erblassers vorliegt (im Zweifel, RS0107602). -/
def anwachsung (l : Lesart560) (verfuegtUeberGesamte freigeworden andererWille : Wertung) (uebrigeErben : Nat)
    (ersatz : Ersatzerbe) (unbestimmteTeile nurEinerVorErblasserGestorben : Bool) : Wertung :=
  und verfuegtUeberGesamte
    (und freigeworden
      (und (ofBool (decide (0 < uebrigeErben)))
        (und (nicht (ersatzerbeHindert l ersatz unbestimmteTeile nurEinerVorErblasserGestorben)) (nicht andererWille))))

/-- Steht fest, dass die Anwachsung nicht wegen eines Ersatzerben oder eines anderen Willens des Erblassers ausbleibt? `ja`, wenn feststeht, dass kein Ersatzerbe hindert und kein anderer Wille vorliegt; sonst `offen` (dann erhält möglicherweise ein Dritter den Teil, was § 560 Abs 2 nicht regelt). -/
def keinAndererGrund (l : Lesart560) (andererWille : Wertung) (ersatz : Ersatzerbe)
    (unbestimmteTeile nurEinerVorErblasserGestorben : Bool) : Wertung :=
  if ersatzerbeHindert l ersatz unbestimmteTeile nurEinerVorErblasserGestorben = nein ∧ andererWille = nein then ja else offen

/-- § 560 Abs 2: Fällt der frei gewordene Teil an die gesetzlichen Erben? `ja`, wenn ein Teil frei geworden ist, es zu keiner Anwachsung kommt und diese nicht nur wegen eines Ersatzerben oder eines anderen Willens des Erblassers ausbleibt. Ohne frei gewordenen Teil (feststehend `nein`) fällt nichts an die gesetzlichen Erben. Bleibt die Anwachsung wegen eines Ersatzerben oder eines anderen Willens aus, sagt § 560 Abs 2 nichts (`offen`): Der Wortlaut „kommt es zu keiner Anwachsung“ nennt den Dritten nicht, dem der Wille des Erblassers den Teil zuweist (RS0107602). -/
def faelltAnGesetzliche (l : Lesart560) (verfuegtUeberGesamte freigeworden andererWille : Wertung) (uebrigeErben : Nat)
    (ersatz : Ersatzerbe) (unbestimmteTeile nurEinerVorErblasserGestorben : Bool) : Wertung :=
  und freigeworden
    (und (nicht (anwachsung l verfuegtUeberGesamte freigeworden andererWille uebrigeErben ersatz unbestimmteTeile nurEinerVorErblasserGestorben))
      (keinAndererGrund l andererWille ersatz unbestimmteTeile nurEinerVorErblasserGestorben))

/-- **Befund (§ 560 Abs 1):** Die Anwachsung steht fest genau dann, wenn alle Voraussetzungen feststehen, kein Ersatzerbe feststehend nicht hindert und kein anderer Wille vorliegt. -/
theorem anwachsung_gdw (l : Lesart560) (v f w : Wertung) (n : Nat) (e : Ersatzerbe) (u t : Bool) :
    anwachsung l v f w n e u t = ja ↔
      (v = ja ∧ f = ja ∧ 0 < n ∧ ersatzerbeHindert l e u t = nein ∧ w = nein) := by
  unfold anwachsung
  generalize ersatzerbeHindert l e u t = h
  cases v <;> cases f <;> cases w <;> cases h <;> by_cases hn : 0 < n <;> simp [hn, ofBool, und, nicht]

/-- **Befund (§ 560 Abs 1, RS0107602):** Ein feststehender anderer Wille des Erblassers schließt die Anwachsung aus. -/
theorem anderer_wille_geht_vor (l : Lesart560) (v f : Wertung) (n : Nat) (e : Ersatzerbe) (u t : Bool) :
    anwachsung l v f ja n e u t = nein := by
  unfold anwachsung
  generalize ersatzerbeHindert l e u t = h
  cases v <;> cases f <;> cases h <;> by_cases hn : 0 < n <;> simp [hn, ofBool, und, nicht]

/-- **Befund (§ 560 Abs 1, Grenze):** Ist ein Ersatzerbe für den Weggefallenen bestimmt, steht die Anwachsung nie fest. -/
theorem ersatzerbe_fuer_diesen_hindert (l : Lesart560) (v f w : Wertung) (n : Nat) (u t : Bool) :
    anwachsung l v f w n .fuerDiesen u t ≠ ja := by
  intro h
  have := (anwachsung_gdw l v f w n .fuerDiesen u t).mp h
  simp [ersatzerbeHindert] at this

/-- **Befund (§ 560 Abs 1, RS0015374):** Nach dem Rechtssatz hindert ein gemeinsamer Ersatzerbe für mehrere auf unbestimmte Teile eingesetzte Erben die Anwachsung nicht, wenn nur einer der Erben vor dem Erblasser gestorben ist: Das Ergebnis ist dasselbe wie ohne Ersatzerben. -/
theorem gemeinsamer_ersatzerbe_hindert_nicht (v f w : Wertung) (n : Nat) (u t : Bool) :
    anwachsung .rechtsprechung v f w n .gemeinsamFuerAlle true true = anwachsung .rechtsprechung v f w n .keiner u t := by
  rfl

/-- **Befund (§ 560 Abs 1, Grenze der Lesart):** Der Rechtssatz gilt nur für unbestimmte Teile und den Vorversterbensfall eines einzigen Erben: Sind die Teile bestimmt oder fällt aus anderem Grund oder fallen mehrere weg, sagt auch die Rechtsprechungslesart nichts (`offen`), und nach dem Wortlaut sagt es nie etwas. -/
theorem gemeinsamer_ersatzerbe_sonst_offen :
    anwachsung .rechtsprechung ja ja nein 2 .gemeinsamFuerAlle false true = offen ∧
    anwachsung .rechtsprechung ja ja nein 2 .gemeinsamFuerAlle true false = offen ∧
    anwachsung .wortlaut ja ja nein 2 .gemeinsamFuerAlle true true = offen := by
  decide

/-- **Befund (§ 560 Abs 1, Grenze beidseitig):** Ohne übrigen Erben (nur ein Erbe eingesetzt) wächst nichts an, mit einem übrigen Erben kann es anwachsen. -/
theorem ohne_uebrigen_erben_keine_anwachsung (l : Lesart560) (v f w : Wertung) (e : Ersatzerbe) (u t : Bool) :
    anwachsung l v f w 0 e u t ≠ ja ∧ anwachsung .wortlaut ja ja nein 1 .keiner false false = ja := by
  constructor
  · intro h
    have := (anwachsung_gdw l v f w 0 e u t).mp h
    exact absurd this.2.2.1 (Nat.lt_irrefl 0)
  · decide

/-- **Befund (§ 560 Abs 2):** Der Teil fällt an die gesetzlichen Erben feststehend genau dann, wenn ein Teil frei geworden ist, feststeht, dass keine Anwachsung eintritt, und feststeht, dass weder ein Ersatzerbe hindert noch ein anderer Wille vorliegt. -/
theorem gesetzliche_gdw_keine_anwachsung (l : Lesart560) (v f w : Wertung) (n : Nat) (e : Ersatzerbe) (u t : Bool) :
    faelltAnGesetzliche l v f w n e u t = ja ↔
      (f = ja ∧ anwachsung l v f w n e u t = nein ∧ ersatzerbeHindert l e u t = nein ∧ w = nein) := by
  unfold faelltAnGesetzliche keinAndererGrund
  generalize anwachsung l v f w n e u t = x
  generalize ersatzerbeHindert l e u t = h
  cases f <;> cases x <;> cases h <;> cases w <;> simp [und, nicht]

/-- **Befund (§ 560 Abs 2, Grenze):** Ist ein Ersatzerbe für den Weggefallenen bestimmt oder liegt feststehend ein anderer Wille des Erblassers vor, sagt § 560 Abs 2 zum Anfall an die gesetzlichen Erben nichts: Er steht nie fest, ist aber bei frei gewordenem Teil auch nicht verneint (`offen`). -/
theorem ersatzerbe_oder_wille_keine_aussage (l : Lesart560) (v w : Wertung) (n : Nat) (u t : Bool) :
    faelltAnGesetzliche l v ja w n .fuerDiesen u t = offen ∧ faelltAnGesetzliche l v ja ja n .keiner u t = offen := by
  constructor <;>
  · unfold faelltAnGesetzliche keinAndererGrund anwachsung
    cases v <;> cases w <;> by_cases hn : 0 < n <;> simp [hn, ersatzerbeHindert, ofBool, und, nicht]

/-- **Befund (§ 560 Abs 2, Grenze):** Ist feststehend kein Teil frei geworden, fällt nichts an die gesetzlichen Erben, was immer die übrigen Voraussetzungen sind. -/
theorem ohne_freien_teil_nichts (l : Lesart560) (v w : Wertung) (n : Nat) (e : Ersatzerbe) (u t : Bool) :
    faelltAnGesetzliche l v nein w n e u t = nein := by
  rfl

/-- **Befund (§ 560):** Anwachsung und Anfall an die gesetzlichen Erben stehen nie beide fest. -/
theorem anwachsung_und_anfall_nie_beides (l : Lesart560) (v f w : Wertung) (n : Nat) (e : Ersatzerbe) (u t : Bool) :
    ¬ (anwachsung l v f w n e u t = ja ∧ faelltAnGesetzliche l v f w n e u t = ja) := by
  intro ⟨h1, h2⟩
  unfold faelltAnGesetzliche at h2
  rw [h1] at h2
  generalize keinAndererGrund l w e u t = k at h2
  cases f <;> cases k <;> exact absurd h2 (by decide)

/-! ## Die Zahlen der Anwachsung -/

/-- Der Nenner nach der Anwachsung, wenn der Teil `frei` über dem Nenner `d` frei wird: Die übrigen Erben teilen die ganze Verlassenschaft im Verhältnis ihrer Zähler. -/
def nennerNachAnwachsung (d frei : Nat) : Nat := d - frei

/-- **Befund (§ 560 Abs 1):** Sind die Erbteile erschöpfend, teilen die übrigen Zähler genau den neuen Nenner. -/
theorem nenner_nach_anwachsung (d frei : Nat) (uebrige : List Nat) (h : uebrige.sum + frei = d) :
    uebrige.sum = nennerNachAnwachsung d frei := by
  unfold nennerNachAnwachsung
  omega

/-- **Befund (§ 560 Abs 1):** Niemand verliert: Der Anteil `a` über dem neuen Nenner ist nicht kleiner als über dem alten (in Kreuzmultiplikation `a * neuer Nenner ≤ a * d`). -/
theorem zuwachs_nie_weniger (a d frei : Nat) : a * nennerNachAnwachsung d frei ≤ a * d :=
  Nat.mul_le_mul_left a (Nat.sub_le d frei)

/-- **Befund (§ 560 Abs 1):** Der Zuwachs eines Erben (`a * d - a * neuer Nenner`) ist genau sein Zähler mal dem frei gewordenen Teil, also im Verhältnis seines Erbteils. -/
theorem zuwachs_im_verhaeltnis (a d frei : Nat) (h : frei ≤ d) :
    a * d - a * nennerNachAnwachsung d frei = a * frei := by
  unfold nennerNachAnwachsung
  obtain ⟨k, rfl⟩ : ∃ k, d = frei + k := ⟨d - frei, by omega⟩
  rw [Nat.add_sub_cancel_left, Nat.mul_add]
  omega

/-- **Beispiele (§ 560, jeder Ausgang):** Drei Erben zu gleichen Teilen (je 1/3), einer fällt weg und kein Ersatzerbe: Die anderen erhalten je die Hälfte (Zähler 1 über neuem Nenner 2); ein Ersatzerbe für den Weggefallenen, ein anderer Wille oder das Fehlen eines übrigen Erben verhindern die Anwachsung, ungeklärte Voraussetzungen lassen sie offen. -/
theorem beispiele_560 :
    anwachsung .wortlaut ja ja nein 2 .keiner false false = ja ∧ faelltAnGesetzliche .wortlaut ja ja nein 2 .keiner false false = nein ∧
    nennerNachAnwachsung 3 1 = 2 ∧
    anwachsung .wortlaut ja ja nein 2 .fuerDiesen false false = nein ∧ anwachsung .wortlaut ja ja ja 2 .keiner false false = nein ∧
    faelltAnGesetzliche .wortlaut ja ja ja 2 .keiner false false = offen ∧ anwachsung .wortlaut ja ja nein 0 .keiner false false = nein ∧
    anwachsung .wortlaut ja offen nein 2 .keiner false false = offen ∧ anwachsung .wortlaut ja ja offen 2 .keiner false false = offen ∧
    faelltAnGesetzliche .wortlaut ja nein nein 2 .keiner false false = nein ∧
    faelltAnGesetzliche .wortlaut ja ja nein 2 .fuerDiesen false false = offen ∧
    faelltAnGesetzliche .wortlaut ja ja nein 0 .keiner false false = ja ∧
    faelltAnGesetzliche .wortlaut nein ja nein 2 .keiner false false = ja ∧
    anwachsung .rechtsprechung ja ja nein 2 .gemeinsamFuerAlle true true = ja ∧
    anwachsung .wortlaut ja ja nein 2 .gemeinsamFuerAlle true true = offen := by
  decide

/-! ## § 563: Lasten -/

/-- § 563: Übernimmt der Erwerber die mit dem frei gewordenen Erbteil verknüpften Lasten? Wer den Teil erhält, übernimmt sie, außer sie bestehen in höchstpersönlichen Verpflichtungen des eingesetzten Erben. Wer den Teil nicht erhält, wird von § 563 nicht erfasst (`offen`; die Norm sagt nur, was „wer den frei gewordenen Erbteil erhält“ übernimmt). -/
def erwerberUebernimmtLast (erhaeltTeil : Bool) (hoechstpersoenlich : Wertung) : Wertung :=
  if erhaeltTeil then nicht hoechstpersoenlich else offen

/-- **Befund (§ 563):** Der Erwerber übernimmt die Last feststehend genau dann, wenn feststeht, dass sie nicht höchstpersönlich ist. -/
theorem last_gdw (h : Wertung) : erwerberUebernimmtLast true h = ja ↔ h = nein := by
  cases h <;> decide

/-- **Befund (§ 563, Grenze):** Höchstpersönliche Verpflichtungen gehen nie über. -/
theorem last_hoechstpersoenlich_nie : erwerberUebernimmtLast true ja = nein := by decide

/-- **Befund (§ 563, Grenze):** Zu dem, der den Teil nicht erhält, sagt § 563 nichts: kein `nein`. -/
theorem last_ohne_erwerb_keine_aussage (h : Wertung) : erwerberUebernimmtLast false h = offen := rfl

/-- **Beispiele (§ 563, jeder Ausgang):** Nicht höchstpersönliche Last `ja`, höchstpersönliche `nein`, ungeklärte `offen`, ohne Erwerb `offen`. -/
theorem beispiele_563 :
    erwerberUebernimmtLast true nein = ja ∧ erwerberUebernimmtLast true ja = nein ∧ erwerberUebernimmtLast true offen = offen ∧
    erwerberUebernimmtLast false nein = offen := by
  decide

end AustrianLawLean.ABGB.ErbeinsetzungAnwachsung
