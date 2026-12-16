import AustrianLawLean.Grundlagen.Wertung

/-!
# Schenkung auf den Todesfall: Vertrag nach dem Tod, Notariatsakt, Eigentumserwerb (§ 603 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Erbrecht, „Schenkung auf den Todesfall“: § 603 (`NOR40172868`). Der Kreis der Vertragspartner bei Erbverträgen (§ 602), der in der Fassung ebenfalls vorkommt, und das reine Viertel (§ 1253, auf das § 603 Satz 2 verweist) stehen in `ABGB.Erbvertrag`; die Schenkung unter Lebenden, der Widerruf und die Anrechnung in `ABGB.Schenkung`, `ABGB.SchenkungRueckforderung` und `ABGB.Schenkungsanrechnung`; die Verweisnorm der letztwilligen Verfügungen in `ABGB.LetzterWilleVoraussetzungen`.

Zitat:
* **§ 603 ABGB:** „Eine Schenkung auf den Todesfall ist auch nach dem Tod des Geschenkgebers als Vertrag anzusehen, wenn er sich kein Widerrufsrecht vertraglich vorbehalten hat und der Vertrag als Notariatsakt aufgenommen wurde. Die Bestimmungen des Achtzehnten Hauptstücks von Schenkungen und § 1253 sind anzuwenden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, `ris.py judikatur "ABGB §603" --text --anzahl 10`: 9 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0012517** (`ECLI:AT:OGH0002:1981:RS0012517`, zuletzt 27. 10. 2016): »Nach dem Tod des Erblassers ist die Schenkung auf den Todesfall jedenfalls als Vermächtnis zu behandeln.« Von der Schenkung, die nach dem Tod erfüllt werden soll und nach § 956 erster Satz ABGB als Vermächtnis aufzufassen ist, unterscheide sich die Schenkung auf den Todesfall mit Widerrufsverzicht und Notariatsakt dadurch, dass der Widerruf »nicht im Belieben des Erblassers steht, weil er vertraglich gebunden ist«. Siehe Spannungen.
* **OGH RS0019129** (`ECLI:AT:OGH0002:1986:RS0019129`, zuletzt 16. 5. 2023): Die Schenkung auf den Todesfall sei eine unbedingte, mit dem Tod des Geschenkgebers als Anfangstermin terminisierte Schenkung, die erst aus dem Nachlass erfüllt werden soll; der Geschenkgeber bleibe in aller Regel bis zum Tod im Genuss der Sache.
* **OGH RS0103394** (`ECLI:AT:OGH0002:1996:RS0103394`, zuletzt 16. 5. 2023): Die geschenkten, noch nicht übergebenen Sachen seien Teil des Nachlassvermögens; sie gingen mit dem Tod »nicht ohne Übergabe in das Eigentum des Beschenkten über«; bei Liegenschaften sei die Einverleibung erforderlich. **RS0019080** (`ECLI:AT:OGH0002:1992:RS0019080`, zuletzt 30. 9. 2020): Die Einverleibung könne aufgrund des mit einer Aufsandungserklärung versehenen Schenkungsvertrages und der Sterbeurkunde begehrt werden; ein besonderer Beschluss des Abhandlungsgerichts sei nicht erforderlich.
* **OGH RS0018840** (`ECLI:AT:OGH0002:1959:RS0018840`, zuletzt 20. 6. 2017): Vollzieht der Schenker die Schenkung schon bei Lebzeiten durch Leistung des Gegenstandes, liege eine Schenkung unter Lebenden vor, auch wenn etwas unter einer auflösenden Bedingung verschenkt wird.
* **OGH RS0019122** (`ECLI:AT:OGH0002:1984:RS0019122`, zuletzt 20. 6. 2017): Durch die Bestimmungen eines Schenkungsvertrags auf den Todesfall dürften die im § 956 Satz 2 ABGB angeordneten Bestimmungen nicht umgangen werden, etwa durch eine Potestativbedingung, deren Erfüllung im Belieben des Geschenkgebers steht, weil dies den dort angeordneten Widerrufsverzicht umgehen könnte.
* **OGH RS0134367** (`ECLI:AT:OGH0002:2023:RS0134367`, 2Ob59/23z, 16. 5. 2023, zuletzt 19. 9. 2023): Die Bestimmungen des ErbRÄG 2015 seien hinsichtlich der materiellrechtlichen Folgen einer Schenkung auf den Todesfall (zum Beispiel für das Pflichtteilsrecht und das Anrechnungsrecht) auch für vor 2017 errichtete Schenkungen anzuwenden, »wenn der Erblasser nach dem 31.12.2016 verstorben ist«.
* **OGH RS0134514** (`ECLI:AT:OGH0002:2023:RS0134514`, 2Ob107/23h, 19. 9. 2023): Aufgrund der durch das ErbRÄG 2015 eingeführten „Vertragslösung“ führe das Bestehen einer einen Erbhof betreffenden Schenkung auf den Todesfall nicht zur Anwendung des AnerbenG im Verlassenschaftsverfahren selbst. Nicht modelliert.
* **OGH RS0012516** (`ECLI:AT:OGH0002:1954:RS0012516`, zuletzt 28. 5. 2002): Die einmal vorgenommene grundbücherliche Einverleibung der durch eine Schenkung auf den Todesfall begründeten Beschränkung des Eigentumsrechts des Geschenkgebers sei wirksam; der Geschenknehmer sei für eine Klage nach § 830 ABGB neben dem Eigentümer passiv legitimiert. Nicht modelliert.

## Spannungen

### § 603: Der Wortlaut nennt nur den Vertrag, die Rechtsprechung behandelt den Rest als Vermächtnis
**Art:** Ergänzung

**Wortlaut:** § 603 „Eine Schenkung auf den Todesfall ist auch nach dem Tod des Geschenkgebers als Vertrag anzusehen, wenn er sich kein Widerrufsrecht vertraglich vorbehalten hat und der Vertrag als Notariatsakt aufgenommen wurde.“ (`NOR40172868`)

**Rechtsprechung:** OGH RS0012517 (6Ob731/81 u. a., zuletzt 2Ob231/15g, 27. 10. 2016): »Nach dem Tod des Erblassers ist die Schenkung auf den Todesfall jedenfalls als Vermächtnis zu behandeln.«

**Modell:** `behandlung603 .wortlaut` trifft für die Schenkung ohne Notariatsakt oder mit Widerrufsvorbehalt keine Aussage; `behandlung603 .mitRechtsprechung` behandelt sie als Vermächtnis (`lesarten_603_weichen_nur_ab`, `rechtsprechung_vermaechtnis`).

**Wortlautfragen, die das Modell offenlässt:**
* § 603 Satz 1 „kein Widerrufsrecht vertraglich vorbehalten“: Ob eine Potestativbedingung, deren Eintritt im Belieben des Geschenkgebers steht, einem Widerrufsvorbehalt gleichsteht, sagt der Wortlaut nicht; RS0019122 verneint die Umgehung des Widerrufsverzichts. Das Modell zählt sie wie einen Vorbehalt (Eingabe potestativbedingung).
* § 603 Satz 1 „als Notariatsakt aufgenommen“: Das Modell nimmt es als Eingabe und prüft die Form nicht.
* § 603 Satz 1 „Schenkung auf den Todesfall“: Wann eine Schenkung auf den Todesfall vorliegt und wann sie unter Lebenden vollzogen ist, sagt der Wortlaut nicht; das Modell nimmt den Vollzug zu Lebzeiten als Eingabe (RS0018840).
* § 603 Satz 2 „sind anzuwenden“: Der Wortlaut sagt nicht, welche Bestimmungen im Einzelnen; das Modell bildet sie nicht ab (siehe die Verweise im Kopf).
* § 603 gegen den Todeszeitpunkt: Der Wortlaut sagt nichts zum zeitlichen Anwendungsbereich; RS0134367 stellt auf den Tod nach dem 31. 12. 2016 ab (`erbRAeGAnwendbar`).

## Befunde

* **§ 603: Die Schenkung auf den Todesfall ist auch nach dem Tod als Vertrag anzusehen, wenn kein Widerrufsrecht vorbehalten ist und sie als Notariatsakt aufgenommen wurde; fehlt eines von beiden, trifft der Wortlaut keine Aussage (`vertrag_bei_notariatsakt_ohne_vorbehalt`, `ohne_notariatsakt_kein_vertrag`, `widerrufsvorbehalt_kein_vertrag`, `potestativbedingung_wie_vorbehalt`).**
* **RS0018840: Ist die Schenkung zu Lebzeiten vollzogen, liegt eine Schenkung unter Lebenden vor (`vollzogen_unter_lebenden`).**
* **RS0103394: Ohne Übergabe, bei Liegenschaften ohne Einverleibung, geht das Eigentum auch mit dem Tod nicht über (`eigentum_nur_mit_uebergabe`, `eigentum_liegenschaft_nur_mit_einverleibung`); der Tod ist im Modell keine Eingabe des Eigentumserwerbs, er ersetzt Übergabe und Einverleibung also nicht (durch die Eingaben ausgedrückt, nicht als eigener Satz bewiesen); sind Übergabe oder Einverleibung vorhanden, trifft der Rechtssatz keine Aussage über die weiteren Voraussetzungen des Erwerbs.**
* **RS0134367: Die Folgen des ErbRÄG 2015 gelten auch für vor 2017 errichtete Schenkungen, wenn der Erblasser nach dem 31. 12. 2016 starb (`erbRAeGAnwendbar_grenze`).**

**Annahmen:** (1) Alle Tatsachen sind Eingaben ohne Voreinstellung: Notariatsakt, Widerrufsvorbehalt, Potestativbedingung, Vollzug zu Lebzeiten, Übergabe, Einverleibung, Art der Sache und das Todesjahr. Der Eintritt des Todes ist für den Eigentumserwerb (RS0103394) keine Eingabe. (2) Der Tod tritt vor dem Vertragsschluss nie ein: Die Eingabe „Vollzug zu Lebzeiten“ schließt die Schenkung auf den Todesfall aus. (3) Ausgang `none`: § 603 trifft die Aussage nicht.

## Nicht modelliert

* Die Anwendung der Bestimmungen des Achtzehnten Hauptstücks (Schenkung) und des § 1253 (reines Viertel) im Einzelnen: die Verweisung ist nur zitiert; siehe `ABGB.Schenkung`, `ABGB.SchenkungRueckforderung`, `ABGB.Schenkungsanrechnung` und `ABGB.Erbvertrag`.
* Pflichtteil und Anrechnung der Schenkung auf den Todesfall (RS0134367: nur zum zeitlichen Anwendungsbereich).
* Der Erbhof und das AnerbenG (RS0134514), die Streitgenossenschaft bei Klagen nach § 830 (RS0012516), das Verfahren der Einverleibung (RS0019080).
* Die Vertragspartner: § 602 gilt für Erbverträge, § 603 enthält keine Beschränkung des Personenkreises.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 603 ABGB, OGH RS0012517, RS0103394, RS0134367 | `vertrag_bei_notariatsakt_ohne_vorbehalt`, `lesarten_603_weichen_nur_ab`, `eigentum_nur_mit_uebergabe`, `erbRAeGAnwendbar_grenze`

namespace AustrianLawLean.ABGB.SchenkungTodesfallNotariatsakt

/-- Wie die Schenkung behandelt wird. -/
inductive Behandlung603 where
  /-- Als Vertrag auch nach dem Tod des Geschenkgebers (§ 603 Satz 1). -/
  | vertrag
  /-- Als Vermächtnis (RS0012517). -/
  | vermaechtnis
  /-- Als Schenkung unter Lebenden, weil sie zu Lebzeiten vollzogen ist (RS0018840). -/
  | unterLebenden
  deriving DecidableEq, Repr

/-- Wie § 603 gelesen wird (siehe Spannungen). -/
inductive Lesart603 where
  /-- Wortlaut: Nur der Vertrag ist geregelt. -/
  | wortlaut
  /-- Rechtsprechung (RS0012517): Der Rest wird als Vermächtnis behandelt. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 603 Satz 1: Behandlung der Schenkung. `vollzogen`: zu Lebzeiten durch Leistung des Gegenstandes vollzogen; `notariatsakt`: als Notariatsakt
    aufgenommen; `widerrufVorbehalten`: Widerrufsrecht vertraglich vorbehalten; `potestativ`: Potestativbedingung, die im Belieben des Geschenkgebers
    steht. Ohne Vertrag trifft der Wortlaut keine Aussage (`none`). -/
def behandlung603 (les : Lesart603) (vollzogen notariatsakt widerrufVorbehalten potestativ : Bool) : Option Behandlung603 :=
  if vollzogen then some .unterLebenden
  else if notariatsakt && !widerrufVorbehalten && !potestativ then some .vertrag
  else
    match les with
    | .wortlaut => none
    | .mitRechtsprechung => some .vermaechtnis

/-- **Befund (§ 603 Satz 1):** Das Modell (nicht das Gesetz) ergibt `vertrag` genau dann, wenn ein Notariatsakt vorliegt und kein
    Widerrufsrecht vorbehalten ist (und keine Potestativbedingung die Bindung umgeht); § 603 Satz 1 sagt nur „wenn“, in den anderen Fällen gibt die Funktion nicht `vertrag`
    (laut Kopf trifft der Wortlaut dort keine Aussage). -/
theorem vertrag_bei_notariatsakt_ohne_vorbehalt (les : Lesart603) (n w p : Bool) :
    behandlung603 les false n w p = some .vertrag ↔ n = true ∧ w = false ∧ p = false := by
  cases les <;> cases n <;> cases w <;> cases p <;> simp [behandlung603]

/-- **Befund (§ 603 Satz 1):** Ohne Notariatsakt ergibt das Modell nicht `vertrag` (§ 603 Satz 1 sagt dazu nichts; keine Aussage des Gesetzes über das Gegenteil). -/
theorem ohne_notariatsakt_kein_vertrag (les : Lesart603) (w p : Bool) : behandlung603 les false false w p ≠ some .vertrag := by
  cases les <;> cases w <;> cases p <;> simp [behandlung603]

/-- **Befund (§ 603 Satz 1):** Mit vorbehaltenem Widerrufsrecht ergibt das Modell nicht `vertrag`, auch mit Notariatsakt. -/
theorem widerrufsvorbehalt_kein_vertrag (les : Lesart603) (p : Bool) : behandlung603 les false true true p ≠ some .vertrag := by
  cases les <;> cases p <;> simp [behandlung603]

/-- **Befund (RS0019122):** Eine Potestativbedingung steht einem Widerrufsvorbehalt gleich: Mit ihr ist die Schenkung auch bei Notariatsakt kein Vertrag. -/
theorem potestativbedingung_wie_vorbehalt (les : Lesart603) : behandlung603 les false true false true = behandlung603 les false true true false := by
  cases les <;> simp [behandlung603]

/-- **Befund (RS0018840):** Eine zu Lebzeiten vollzogene Schenkung ist eine Schenkung unter Lebenden, gleich ob Notariatsakt oder Vorbehalt vorliegen. -/
theorem vollzogen_unter_lebenden (les : Lesart603) (n w p : Bool) : behandlung603 les true n w p = some .unterLebenden := by
  simp [behandlung603]

/-- **Befund (Lesarten):** Die Lesarten weichen nur ab, wenn die Schenkung nicht vollzogen und kein Vertrag ist; dann trifft der Wortlaut keine Aussage,
    die Rechtsprechung sagt Vermächtnis. -/
theorem lesarten_603_weichen_nur_ab (v n w p : Bool) :
    behandlung603 .wortlaut v n w p ≠ behandlung603 .mitRechtsprechung v n w p ↔
      v = false ∧ ¬ (n = true ∧ w = false ∧ p = false) := by
  cases v <;> cases n <;> cases w <;> cases p <;> simp [behandlung603]

/-- **Befund (RS0012517):** Nach der Rechtsprechung ist die nicht als Vertrag zustande gekommene Schenkung auf den Todesfall ein Vermächtnis. -/
theorem rechtsprechung_vermaechtnis :
    behandlung603 .mitRechtsprechung false false false false = some .vermaechtnis ∧ behandlung603 .wortlaut false false false false = none := by
  decide

/-- Nicht-Leerheit: alle Ausgänge in beiden Lesarten. -/
theorem behandlung603_beispiele :
    behandlung603 .wortlaut false true false false = some .vertrag ∧ behandlung603 .mitRechtsprechung false true false false = some .vertrag ∧
    behandlung603 .wortlaut false true true false = none ∧ behandlung603 .mitRechtsprechung false true true false = some .vermaechtnis ∧
    behandlung603 .wortlaut true true false false = some .unterLebenden := by
  decide

/-! ## Eigentumserwerb des Beschenkten (RS0103394) -/

/-- Art der geschenkten Sache. -/
inductive Sachart where
  | beweglich
  | liegenschaft
  deriving DecidableEq, Repr

/-- RS0103394: Notwendige Voraussetzung des Eigentumserwerbs durch den Beschenkten: bei beweglichen Sachen die Übergabe, bei Liegenschaften die Einverleibung. `some false`:
    Die Voraussetzung fehlt, das Eigentum ist (auch nach dem Tod des Geschenkgebers) nicht übergegangen. `none`: Die Voraussetzung ist erfüllt; ob damit das Eigentum
    übergeht, sagt der Rechtssatz nicht (weitere Voraussetzungen nicht modelliert). Der Tod ist keine Eingabe. -/
def erwirbtEigentum (art : Sachart) (uebergeben einverleibt : Bool) : Option Bool :=
  match art with
  | .beweglich => if uebergeben then none else some false
  | .liegenschaft => if einverleibt then none else some false

/-- **Befund (RS0103394):** Bewegliche Sachen gehen nur mit Übergabe über: ohne Übergabe nicht; mit Übergabe trifft der Rechtssatz keine Aussage über den Erwerb. -/
theorem eigentum_nur_mit_uebergabe (e : Bool) : erwirbtEigentum .beweglich false e = some false ∧ erwirbtEigentum .beweglich true e = none := by
  simp [erwirbtEigentum]

/-- **Befund (RS0103394):** Liegenschaften gehen nur mit Einverleibung über, nicht schon mit der Übergabe. -/
theorem eigentum_liegenschaft_nur_mit_einverleibung (u : Bool) :
    erwirbtEigentum .liegenschaft u false = some false ∧ erwirbtEigentum .liegenschaft u true = none := by
  simp [erwirbtEigentum]

/-- Nicht-Leerheit: beide Sachen, beide Voraussetzungen. -/
theorem erwirbtEigentum_beispiele :
    erwirbtEigentum .beweglich false true = some false ∧ erwirbtEigentum .beweglich true false = none ∧
    erwirbtEigentum .liegenschaft true false = some false ∧ erwirbtEigentum .liegenschaft false true = none := by
  decide

/-! ## Zeitlicher Anwendungsbereich (RS0134367) -/

/-- RS0134367: Die Folgen des ErbRÄG 2015 gelten, wenn der Erblasser nach dem 31. 12. 2016 verstorben ist, gleich wann die Schenkung errichtet wurde. -/
def erbRAeGAnwendbar (todesjahr : Nat) : Bool := decide (2017 ≤ todesjahr)

/-- **Befund (RS0134367):** Grenze beidseitig: Tod 2016 nein, Tod 2017 ja. -/
theorem erbRAeGAnwendbar_grenze :
    erbRAeGAnwendbar 2016 = false ∧ erbRAeGAnwendbar 2017 = true ∧ erbRAeGAnwendbar 2026 = true ∧ erbRAeGAnwendbar 1999 = false := by
  decide

end AustrianLawLean.ABGB.SchenkungTodesfallNotariatsakt
