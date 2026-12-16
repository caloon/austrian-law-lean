import AustrianLawLean.Grundlagen.Wertung

/-!
# Eheverlöbnis: keine Verbindlichkeit und Ersatz des wirklichen Schadens beim Rücktritt (§§ 45, 46 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 45 (`NOR12017735`), § 46 (`NOR12017736`). Die Eheschließung (§ 44) ist in einem anderen Modul erfasst; Angeld und Reugeld (§§ 908 bis 911) stehen in `AngeldReugeld`.

Zitate:
* **§ 45 ABGB:** „Ein Eheverlöbniß oder ein vorläufiges Versprechen, sich zu ehelichen, unter was für Umständen oder Bedingungen es gegeben oder erhalten worden, zieht keine rechtliche Verbindlichkeit nach sich, weder zur Schließung der Ehe selbst, noch zur Leistung desjenigen, was auf den Fall des Rücktrittes bedungen worden ist.“
* **§ 46 ABGB:** „Nur bleibt dem Theile, von dessen Seite keine gegründete Ursache zu dem Rücktritte entstanden ist, der Anspruch auf den Ersatz des wirklichen Schadens vorbehalten, welchen er aus diesem Rücktritte zu leiden beweisen kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 45 (10 Treffer, alle gelesen), § 46 (29 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen 19 Treffer zu § 46, VwGH und VfGH.
* **§ 45, OGH RS0009359** (`ECLI:AT:OGH0002:1967:RS0009359`): »Ein Verlöbnis nach § 45 ABGB setzt mehr voraus als die bloße Absicht, einander zu ehelichen. Vielmehr ist das Verlöbnis ein gegenseitiges Versprechen, einander zu ehelichen, also eine zweiseitige Willenserklärung und damit ein Vertrag oder ein Vorvertrag, dessen Auflösung die im § 46 ABGB festgesetzten Folgen hat.« **RS0009360**: »Ein Verlöbnis kann auch konkludent zustandekommen.« **RS0009361**: Es sei nicht notwendig, die Einzelheiten der gemeinsamen Zukunft vorauszubestimmen.
* **§ 45, OGH RS0009366** (`ECLI:AT:OGH0002:1952:RS0009366`): »Ein ehebrecherisches Verhältnis kann nicht durch ein Heiratsversprechen legitimiert werden, weil sich ein Verheirateter nicht verloben kann.« **RS0009363**: Eine „Hochzeitszeremonie“, die als endgültige Verbindung angesehen wird, sei kein Verlöbnis im Sinn des § 45. **RS0009364**: Ein Eheverlöbnis trete durch einen (auch konkludenten) Aufhebungsvertrag außer Kraft, der auch die Schadenersatzpflicht wegen Nichteingehens der Ehe beseitige. **RS0009371**: Eine wegen Nichteinhaltung eines Eheversprechens übernommene Verpflichtung zur Zahlung einer Abfertigung und eines Unterhaltes sei weder eine Schenkung noch sittenwidrig.
* **§ 45 und § 46, OGH RS0009362** (`ECLI:AT:OGH0002:1967:RS0009362`): »Der Ersatzanspruch für Leistungen, die im Hinblick auf eine später nicht zustandegekommene Ehe mit dem Empfänger erbracht werden, richtet sich bei bloßer Absicht sich zu ehelichen nach dem § 1435 ABGB und nur bei einem gegenseitigen Versprechen, sich zu ehelichen, nach § 46 ABGB.« **RS0009373**: Brautleuten stehe daneben der Bereicherungsanspruch nach § 1435 zu; § 46 gewähre zusätzlich Schadenersatzansprüche.
* **§ 46, OGH RS0009391** (`ECLI:AT:OGH0002:1950:RS0009391`): Die verlassene Verlobte, die infolge der Verlobung eine Dauerstellung verloren hat, könne nur das ersetzt verlangen, was sie während der Verlobung zu verdienen unterlassen hat, und nach Auflösung für eine weitere Zeitperiode, bis sie einen Verdienst gefunden hat, »vorausgesetzt, daß sie sich darum bemüht hat.« **RS0009377**: Rückforderung eines Betrages für eine Genossenschaftswohnung, wenn der Bräutigam das Verlöbnis zwar selbst, aber nicht im Widerspruch zu Treu und Glauben aufgelöst hat. **RS0009341**, **RS0009380**, **RS0009382**, **RS0009401**: Leistungen zwischen Ehegatten, Lebensgefährten und Verlobten (Bereicherung nach § 1435, Konkubinat). Nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 45 nennt „Ein Eheverlöbniß oder ein vorläufiges Versprechen, sich zu ehelichen“, ohne die Voraussetzungen zu bestimmen; RS0009359 verlangt ein gegenseitiges Versprechen, nicht bloße Absicht, RS0009366 schließt ein Verlöbnis eines Verheirateten aus. Das Modell führt das als Eingaben (`istVerloebnis`).
* § 46 sagt ‚Anspruch auf den Ersatz des wirklichen Schadens, welchen er zu leiden beweisen kann‘; ob davon auch entgangener Verdienst erfasst ist, sagt der Wortlaut nicht; RS0009391 spricht ihn für die verlassene Verlobte in bestimmtem Umfang zu. Das Modell begrenzt den Ersatz nur durch den bewiesenen Schaden (`ersatz46`) und lässt die Höhe im Einzelfall offen.
* § 46 sagt „keine gegründete Ursache zu dem Rücktritte“; was eine gegründete Ursache ist, sagt der Wortlaut nicht (RS0009377 spricht von der Auflösung ‚nicht im Widerspruch zu Treu und Glauben‘). Das Modell führt es als Wertung (`anspruch46`).
* § 46 sagt „Nur bleibt dem Theile, von dessen Seite keine gegründete Ursache … entstanden ist“; das Modell liest das als den Teil, bei dem die Ursache nicht liegt (also den Teil, der nicht zurückgetreten ist oder der keine gegründete Ursache gegeben hat).
* § 46: RS0009362 ordnet Leistungen im Hinblick auf eine später nicht zustandegekommene Ehe bei bloßer Absicht dem § 1435 zu und nur beim gegenseitigen Versprechen dem § 46; das Modell führt nur § 46.

## Befunde

* **§ 45: Ein Verlöbnis liegt nach der Rechtsprechung nur bei einem gegenseitigen Versprechen vor, und ein Verheirateter kann sich nicht verloben (`verloebnis_gdw`); es verpflichtet weder zur Eheschließung noch zur bedungenen Rücktrittsleistung, unter welchen Bedingungen immer (`verloebnis_keine_verbindlichkeit`); ohne Verlöbnis trifft § 45 keine Aussage (`kein_verloebnis_keine_aussage`).**
* **§ 46: Den Ersatz des wirklichen Schadens hat nur, wer bei bestehendem Verlöbnis nach Rücktritt keine gegründete Ursache gegeben hat und der Rücktritt nicht durch Aufhebungsvertrag beseitigt wurde (`anspruch46_gdw`); eine gegründete Ursache schließt ihn aus, auch wenn anderes offen ist (`gegruendete_ursache_schliesst_aus`); ersetzt wird höchstens der bewiesene Schaden (`ersatz46_hoechstens_bewiesen`, `ersatz46_gleich_bewiesen`).**

**Annahmen:** (1) Gegenseitiges Versprechen, Verheiratetsein, Rücktritt, Aufhebungsvertrag und Beträge in Cent sind Tatsachen der Eingabe ohne Voreinstellung. (2) „Gegründete Ursache“ ist eine Wertung (`ja`, `nein`, `offen`). (3) Der Ersatz ist durch den bewiesenen Schaden begrenzt und nicht höher als der geltend gemachte Betrag. (4) „Keine Aussage“ heißt nur: Die Vorschrift selbst sagt dazu nichts.

## Nicht modelliert

* § 45: Form und Zustandekommen des Verlöbnisses im Einzelfall (RS0009360, RS0009361, RS0009363), internationale Aspekte (RS0103043: Entscheidung eines ausländischen Gerichts, nicht verwertet), Zahlungsversprechen für den Fall der Nichteinhaltung (RS0009371).
* § 46: Höhe des Schadens im Einzelfall, insbesondere entgangener Verdienst (RS0009391), Rückforderung von Zuwendungen nach § 1435 und § 1247 (RS0009377, RS0009362, RS0009373, RS0009341, RS0009380); Konkubinat und Lebensgemeinschaft (RS0009382, RS0009401).
* Die Nachweise außerhalb der ersten zehn Treffer zu § 46 sind nicht abgefragt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45, 46 ABGB, OGH RS0009359, RS0009360, RS0009361, RS0009366 | `verloebnis_keine_verbindlichkeit`, `gegruendete_ursache_schliesst_aus`, `ersatz46_hoechstens_bewiesen`, `anspruch46_gdw`

namespace AustrianLawLean.ABGB.Verloebnis

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Das Verlöbnis und seine Unverbindlichkeit (§ 45 ABGB) -/

/-- Verlöbnis nach der Rechtsprechung (RS0009359, RS0009366): ein gegenseitiges Versprechen, einander zu ehelichen; ein Verheirateter kann sich
    nicht verloben. -/
def istVerloebnis (gegenseitigesVersprechen einerVerheiratet : Bool) : Bool :=
  gegenseitigesVersprechen && !einerVerheiratet

/-- Gegenstand einer möglichen Verbindlichkeit aus dem Verlöbnis. -/
inductive Gegenstand45 where
  /-- Die Schließung der Ehe selbst. -/
  | eheschliessung
  /-- Die Leistung desjenigen, was auf den Fall des Rücktrittes bedungen worden ist. -/
  | leistungBeiRuecktritt
  /-- Anderes (etwa Schadenersatz nach § 46). -/
  | anderes
  deriving DecidableEq, Repr

/-- § 45: Ein Eheverlöbnis zieht, unter was für Umständen oder Bedingungen es gegeben oder erhalten wurde, keine rechtliche Verbindlichkeit nach sich,
    weder zur Schließung der Ehe noch zur Leistung dessen, was auf den Fall des Rücktrittes bedungen worden ist. `some false`: keine
    Verbindlichkeit; `none`: § 45 trifft keine Aussage (kein Verlöbnis oder anderer Gegenstand). Die Bedingungen sind unerheblich. -/
def verbindlichkeit45 (verloebnis : Bool) (_bedingungenVereinbart : Bool) (g : Gegenstand45) : Option Bool :=
  if !verloebnis then none
  else match g with
    | .eheschliessung => some false
    | .leistungBeiRuecktritt => some false
    | .anderes => none

/-- **Befund (RS0009359, RS0009366):** Ein Verlöbnis liegt genau dann vor, wenn ein gegenseitiges Versprechen besteht und keiner der Verlobten verheiratet ist. -/
theorem verloebnis_gdw (v e : Bool) : istVerloebnis v e = true ↔ v = true ∧ e = false := by
  cases v <;> cases e <;> simp [istVerloebnis]

/-- **Befund (§ 45):** Das Verlöbnis verpflichtet weder zur Eheschließung noch zur bedungenen Rücktrittsleistung, gleich unter welchen Bedingungen. -/
theorem verloebnis_keine_verbindlichkeit (b : Bool) :
    verbindlichkeit45 true b .eheschliessung = some false ∧ verbindlichkeit45 true b .leistungBeiRuecktritt = some false := by
  cases b <;> exact ⟨rfl, rfl⟩

/-- **Befund (§ 45):** Ohne Verlöbnis (und für anderen Gegenstand) trifft § 45 keine Aussage. -/
theorem kein_verloebnis_keine_aussage (b : Bool) (g : Gegenstand45) :
    verbindlichkeit45 false b g = none ∧ verbindlichkeit45 true b .anderes = none := by
  cases b <;> cases g <;> exact ⟨rfl, rfl⟩

/-! ## Ersatz des wirklichen Schadens beim Rücktritt (§ 46 ABGB) -/

/-- § 46: Dem Teil, von dessen Seite keine gegründete Ursache zum Rücktritt entstanden ist, bleibt der Anspruch auf den Ersatz des wirklichen Schadens
    vorbehalten, den er aus dem Rücktritt zu leiden beweisen kann. `aufgehoben` ist ein Aufhebungsvertrag (RS0009364). `ja`: Der Anspruch besteht dem
    Grunde nach, `nein`: er besteht nicht, `offen`: Die gegründete Ursache ist offen. -/
def anspruch46 (verloebnis ruecktritt aufgehoben : Bool) (gegruendeteUrsacheVonSeinerSeite : Wertung) : Wertung :=
  und (ofBool (verloebnis && ruecktritt && !aufgehoben)) (nicht gegruendeteUrsacheVonSeinerSeite)

/-- **Befund (§ 46):** Der Anspruch besteht genau dann dem Grunde nach, wenn ein Verlöbnis bestand, zurückgetreten wurde, kein Aufhebungsvertrag vorliegt und
    von seiner Seite keine gegründete Ursache entstanden ist. -/
theorem anspruch46_gdw (v r a : Bool) (u : Wertung) :
    anspruch46 v r a u = ja ↔ v = true ∧ r = true ∧ a = false ∧ u = nein := by
  cases v <;> cases r <;> cases a <;> cases u <;> decide

/-- **Befund (§ 46):** Eine gegründete Ursache von seiner Seite schließt den Anspruch aus, auch wenn Verlöbnis, Rücktritt und Aufhebungsvertrag feststehen. -/
theorem gegruendete_ursache_schliesst_aus (v r a : Bool) :
    anspruch46 v r a ja = nein := by
  cases v <;> cases r <;> cases a <;> rfl

/-- **Befund (§ 46):** Ohne Verlöbnis, Rücktritt oder bei Aufhebungsvertrag ist der Anspruch verneint, auch wenn die Ursache offen ist. -/
theorem kein_anspruch_ohne_voraussetzung (u : Wertung) :
    anspruch46 false true false u = nein ∧ anspruch46 true false false u = nein ∧ anspruch46 true true true u = nein := by
  cases u <;> exact ⟨rfl, rfl, rfl⟩

/-- Beispiele (alle Ausgänge): Anspruch, kein Anspruch, offen. -/
theorem anspruch46_beispiele :
    anspruch46 true true false nein = ja ∧ anspruch46 true true false ja = nein ∧
    anspruch46 true true false offen = offen ∧ anspruch46 false true false nein = nein := by
  decide

/-- § 46: Ersetzt wird der wirkliche Schaden, den der Berechtigte zu leiden beweisen kann (in Cent); nicht mehr, als geltend gemacht wird. -/
def ersatz46 (bewiesenerSchaden geltendGemacht : Nat) : Nat := min geltendGemacht bewiesenerSchaden

/-- **Befund (§ 46):** Ersetzt wird höchstens der bewiesene Schaden und höchstens der geltend gemachte Betrag. -/
theorem ersatz46_hoechstens_bewiesen (b g : Nat) : ersatz46 b g ≤ b ∧ ersatz46 b g ≤ g := by
  unfold ersatz46; omega

/-- **Befund (§ 46):** Wird nicht mehr geltend gemacht, als bewiesen ist, wird der geltend gemachte Betrag ersetzt; wird mehr geltend gemacht, der bewiesene
    Schaden (Grenzfall: genau gleich beides). -/
theorem ersatz46_gleich_bewiesen (b g : Nat) :
    (g ≤ b → ersatz46 b g = g) ∧ (b ≤ g → ersatz46 b g = b) := by
  unfold ersatz46; omega

/-- Beispiele (Nicht-Leerheit und Grenzen). -/
theorem ersatz46_beispiele :
    ersatz46 100000 150000 = 100000 ∧ ersatz46 100000 100000 = 100000 ∧ ersatz46 100000 99999 = 99999 ∧ ersatz46 0 5 = 0 := by
  decide

end AustrianLawLean.ABGB.Verloebnis
