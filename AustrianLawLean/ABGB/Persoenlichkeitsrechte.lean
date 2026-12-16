import AustrianLawLean.Grundlagen.Wertung

/-!
# Persönlichkeitsrechte: Vermutung, Einwilligung, Andenken, Selbsthilfe, Unterlassungsanspruch und Namensschutz (§§ 17, 17a, 18, 19, 20, 43 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 17 (`NOR12017707`), § 17a (`NOR40229401`), § 18 (`NOR12017708`), § 19 (`NOR12017709`), § 20 (`NOR40258351`), § 43 (`NOR12017733`). Die Schadenersatzvorschriften zu Ehre und Privatsphäre (§§ 1328a, 1330) stehen in `SelbstbestimmungPrivatsphaere` und `Ehre`; die Familiennamen bei Ehe und Geburt in `Name`.

Zitate:
* **§ 17 ABGB:** „Was den angebornen natürlichen Rechten angemessen ist, dieses wird so lange als bestehend angenommen, als die gesetzmäßige Beschränkung dieser Rechte nicht bewiesen wird.“
* **§ 17a Abs 1 und 2 ABGB:** „Persönlichkeitsrechte sind im Kern nicht übertragbar.“ „In den Eingriff in ein Persönlichkeitsrecht kann nur eingewilligt werden, soweit dies nicht gegen die guten Sitten verstößt. Die Einwilligung in den Eingriff in den Kernbereich eines Persönlichkeitsrechts kann nur vom entscheidungsfähigen Träger des Persönlichkeitsrechts selbst erteilt werden, soweit gesetzlich nichts anderes bestimmt ist.“
* **§ 17a Abs 3 ABGB:** „Die Persönlichkeitsrechte einer Person wirken nach dem Tod in ihrem Andenken fort. Verletzungen des Andenkens können die mit dem Verstorbenen im ersten Grad Verwandten und der überlebende Ehegatte, eingetragene Partner oder Lebensgefährte Zeit ihres Lebens geltend machen, andere Verwandte in auf- oder absteigender Linie nur für zehn Jahre nach dem Ablauf des Todesjahres. Jedenfalls zulässig sind im öffentlichen Interesse liegende Eingriffe zu Archivzwecken, zu wissenschaftlichen und zu künstlerischen Zwecken.“
* **§ 18 ABGB:** „Jedermann ist unter den von den Gesetzen vorgeschriebenen Bedingungen fähig, Rechte zu erwerben.“
* **§ 19 ABGB:** „Jedem, der sich in seinem Rechte gekränkt zu seyn erachtet, steht es frey, seine Beschwerde vor der durch die Gesetze bestimmten Behörde anzubringen. Wer sich aber mit Hintansetzung derselben der eigenmächtigen Hülfe bedienet, oder, wer die Gränzen der Nothwehre überschreitet, ist dafür verantwortlich.“
* **§ 20 Abs 1 ABGB:** „Wer in einem Persönlichkeitsrecht verletzt worden ist oder eine solche Verletzung zu besorgen hat, kann auf Unterlassung und auf Beseitigung des widerrechtlichen Zustandes klagen. Der Anspruch auf Unterlassung umfasst auch den Anspruch auf Beseitigung eines der Unterlassungsverpflichtung widerstreitenden Zustandes. Unter den Voraussetzungen des § 17a Abs. 3 können auch die dort genannten Personen klagen.“
* **§ 20 Abs 2 ABGB:** „Wird in einem Medium im Zusammenhang mit der Tätigkeit eines Arbeit- oder Dienstnehmers dieser in seinem Ansehen oder seiner Privatsphäre verletzt und ist dieses Verhalten geeignet, die Möglichkeiten des Arbeit- oder Dienstgebers, den Arbeit- oder Dienstnehmer einzusetzen, nicht unerheblich zu beeinträchtigen oder das Ansehen des Arbeit- oder Dienstgebers erheblich zu schädigen, so hat dieser unabhängig vom Anspruch des Arbeit- oder Dienstnehmers einen eigenen Anspruch auf Unterlassung und Beseitigung. Entsprechendes gilt für ehrenamtlich Tätige und Organe einer Körperschaft. Die Geltendmachung des Anspruchs des Arbeit- oder Dienstgebers ist nicht von der Zustimmung des Arbeit- oder Dienstnehmers abhängig.“
* **§ 20 Abs 3 ABGB:** „Bedient sich derjenige, der eine Verletzung eines Persönlichkeitsrechts begangen hat oder von dem eine solche Verletzung droht, hiezu der Dienste eines Vermittlers, so kann auch dieser auf Unterlassung und Beseitigung geklagt werden.“ „Liegen beim Vermittler die Voraussetzungen für einen Ausschluss der Verantwortlichkeit nach den Art. 5 und 6 der Verordnung (EU) 2022/2065 vor, kann er erst nach Abmahnung geklagt werden.“
* **§ 43 ABGB:** „Wird jemandem das Recht zur Führung seines Namens bestritten oder wird er durch unbefugten Gebrauch seines Namens (Decknamens) beeinträchtigt, so kann er auf Unterlassung und bei Verschulden auf Schadenersatz klagen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 17 (0 Treffer), § 17a (0), § 18 (5 Treffer, alle gelesen), § 19 (67 Treffer, die ersten zehn gelesen), § 20 (2 Treffer, beide gelesen), § 43 (93 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen Treffer zu §§ 19 und 43, VwGH und VfGH.
* **§ 19, OGH RS0009027** (`ECLI:AT:OGH0002:1970:RS0009027`): »Selbsthilfe ist nur dann erlaubt, wenn staatliche Hilfe zu spät käme und die Grenzen der Notwehr nicht überschritten werden.« Siehe Spannungen.
* **§ 19, OGH RS0009019** (`ECLI:AT:OGH0002:1967:RS0009019`): »Selbsthilfe (d.h. eigenmächtige Herstellung eines dem Rechte entsprechenden Zustandes) ist im allgemeinen nicht gestattet.« Wenn die Hilfe der Behörde zu spät käme und die Grenzen des Angemessenen eingehalten werden, könne sie gerechtfertigt sein. **RS0009034** (`ECLI:AT:OGH0002:1973:RS0009034`): »Wer sich auf Selbsthilfe beruft, den trifft die Beweislast, dass er rechtgemäß handelte.« Nicht modelliert.
* **§ 19, OGH RS0009048** (`ECLI:AT:OGH0002:1972:RS0009048`): »Notwehr schließt eine Schadenersatzverpflichtung aus.« **RS0132943** (`ECLI:AT:OGH0002:2019:RS0132943`): Das Überschreiten der notwendigen Verteidigung oder eine offensichtlich unangemessene Verteidigung verpflichte zum Ersatz, »wenn sie vorsätzlich oder sorgfaltswidrig geschahen und subjektive Vorwerfbarkeit gegeben ist.« Siehe Spannungen.
* **§ 19, weitere gelesene Rechtssätze:** RS0009046 (Notwehr nur im Rahmen der nötigen Verteidigung, keine Waffengleichheit), RS0009026 (offensive Selbsthilfe), RS0009069 (eigenmächtige Räumung eines Bestandobjekts), RS0009029 (Interessenabwägung bei nicht notwehrfähigen Gütern), RS0005350 (drohende Gewalt): nicht modelliert.
* **§ 18, OGH RS0106921, RS0009010, RS0105709, RS0009011, RS0009012:** Teilrechtsfähigkeit, Rechtsfähigkeit von Personenkreisen und Vermögensmassen im Verfahren (Parteifähigkeit). Nicht modelliert.
* **§ 20, OGH RS0134717** (`ECLI:AT:OGH0002:2024:RS0134717`): »Das Recht auf Datenschutz ist ein Persönlichkeitsrecht.« Der zweite Treffer (RS0004172) betrifft die Fortsetzung eines Verfahrens nach § 168 ZPO und gehört nicht zu § 20 in der heutigen Fassung.
* **§ 43, OGH RS0009446** (`ECLI:AT:OGH0002:1990:RS0009446`): »Der Namensschutz des § 43 ABGB begründet nur dann einen Abwehranspruch, wenn schutzwürdige Interessen des Namensträgers beeinträchtigt sind.« **RS0009336** (`ECLI:AT:OGH0002:1962:RS0009336`): Es sei erforderlich, »dass der Anschein erweckt wird, als bestünden ideelle oder wirtschaftliche Beziehungen zwischen dem verletzten Namensträger und dem benannten Gegenstand oder der genannten Person.«
* **§ 43, weitere gelesene Rechtssätze:** RS0009319 (kein allgemeines Recht, die bloße Namensnennung im geschäftlichen Verkehr zu unterlassen), RS0135282 (Täuschung des Publikums und Meinungsäußerung), RS0134947 (Gebäudebezeichnung und Domains), RS0009440 und RS0009338 (Führung des eigenen Namens, unterscheidende Zusätze), RS0133947 (Domain-Namensverwalter), RS0032201 (Meinungsäußerung und Herabsetzung), RS0009357 (vorbeugende Unterlassungsklage): nicht modelliert.

## Spannungen

### Selbsthilfe ist nach der Rechtsprechung erlaubt, wenn staatliche Hilfe zu spät käme und die Grenzen der Notwehr eingehalten werden
**Art:** Höchstgericht

**Wortlaut:** § 19 „Wer sich aber mit Hintansetzung derselben der eigenmächtigen Hülfe bedienet, oder, wer die Gränzen der Nothwehre überschreitet, ist dafür verantwortlich.“ (`NOR12017709`): Der Wortlaut nennt keine Ausnahme für den Fall, dass die Hilfe der Behörde zu spät käme.

**Rechtsprechung:** OGH RS0009027 (`ECLI:AT:OGH0002:1970:RS0009027`): »Selbsthilfe ist nur dann erlaubt, wenn staatliche Hilfe zu spät käme und die Grenzen der Notwehr nicht überschritten werden.«

**Modell:** `Lesart19` führt beide: Nach dem Wortlaut ist jede eigenmächtige Hilfe verantwortlich, nach der Rechtsprechung nicht, wenn die Hilfe der Behörde zu spät käme und die Grenzen nicht überschritten sind. Sie weichen nur in diesem Fall ab (`lesarten19_weichen_nur_ab`, `selbsthilfe_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 17 sagt „Was den angebornen natürlichen Rechten angemessen ist“; was angemessen ist, sagt der Wortlaut nicht; das Modell führt es als Wertung und trennt die Beschränkung, die bewiesen sein muss (`angenommenBesteht17`).
* § 17a Abs 1 sagt „im Kern nicht übertragbar“; was der Kern ist, sagt der Wortlaut nicht. Das Modell führt „Kernbereich“ als Wertung (`Einwilligung17a`); Abs 1 selbst ist nur zitiert.
* § 17a Abs 3 sagt „nur für zehn Jahre nach dem Ablauf des Todesjahres“; das Modell zählt das Kalenderjahr der Geltendmachung und lässt das Jahr zehn Jahre nach dem Todesjahr noch zu (`andenkenKlage_zehn_jahre`); eine Entscheidung dazu wurde nicht gefunden (0 Treffer zu § 17a).
* § 19: RS0132943 hält fest, dass der Notwehrexzess nur bei Vorsatz oder Sorgfaltswidrigkeit und subjektiver Vorwerfbarkeit zum Ersatz verpflichtet; der Wortlaut „ist dafür verantwortlich“ nennt das nicht. Das Modell führt nur die Überschreitung der Grenzen als Tatsache (`verantwortlich19`) und lässt die subjektive Vorwerfbarkeit offen (Nicht modelliert).
* § 20 Abs 3 nennt „Anbieter von Vermittlungsdiensten nach Art. 4“ der Verordnung (EU) 2022/2065; ob ein Anbieter unter Art 4 fällt, ist eine Tatsache der Eingabe (`Vermittler20`).
* § 43: „durch unbefugten Gebrauch seines Namens (Decknamens) beeinträchtigt“; RS0009446 versteht die Beeinträchtigung als Beeinträchtigung schutzwürdiger Interessen. Das Modell führt „beeinträchtigt“ als Tatsache und liest sie mit RS0009446 (Annahme 3).

## Befunde

* **§ 17: Die Vermutung des Bestehens fällt mit dem Beweis der gesetzmäßigen Beschränkung (`vermutung17_bewiesen_nein`); ohne diesen Beweis hängt sie allein an der Angemessenheit (`vermutung17_unbewiesen_folgt_angemessenheit`).**
* **§ 17a Abs 2: Die Einwilligung ist wirksam, wenn sie nicht sittenwidrig ist und, wo der Kernbereich berührt wird, der entscheidungsfähige Träger selbst oder eine gesetzliche Ausnahme sie trägt (`einwilligung_sittenwidrig_unwirksam`, `einwilligung_kern_braucht_traeger`, `einwilligung_ausserhalb_kern`).**
* **§ 17a Abs 3: Engste Angehörige klagen lebenslang, andere Verwandte in gerader Linie bis zum Ende des zehnten Jahres nach dem Todesjahr (`andenkenKlage_zehn_jahre`, `andenkenKlage_engste_immer`); sonstige Personen erfasst die Vorschrift nicht (`andenkenKlage_sonstige_keine_aussage`).**
* **§ 19: Notwehr verpflichtet nur bei Überschreitung der Grenzen (`notwehr_nur_ueberschritten`); eigenmächtige Hilfe ist nach dem Wortlaut stets verantwortlich, nach der Rechtsprechung nicht, wenn staatliche Hilfe zu spät käme und die Grenzen eingehalten sind (`selbsthilfe_wortlaut_immer`, `lesarten19_weichen_nur_ab`).**
* **§ 20 Abs 2: Der Arbeitgeber hat einen eigenen Anspruch, wenn in einem Medium der Arbeitnehmer im Zusammenhang mit der Tätigkeit verletzt wird und das Verhalten geeignet ist, die Einsatzmöglichkeiten oder das Ansehen zu beeinträchtigen; die Zustimmung des Arbeitnehmers ist unerheblich (`arbeitgeberAnspruch_fehlt_ohne_medium`, `arbeitgeberAnspruch_eignung_genuegt_eine`, `zustimmung_unerheblich`).**
* **§ 20 Abs 3: Anbieter nach Art 4 der Verordnung gelten nicht als Vermittler; liegt ein Haftungsausschluss nach Art 5 und 6 vor, ist die Klage erst nach Abmahnung möglich (`art4_kein_vermittler`, `haftungsausschluss_erst_nach_abmahnung`, `ohne_haftungsausschluss_klagbar`).**
* **§ 43: Wer in seinem Namensrecht bestritten oder durch unbefugten Gebrauch beeinträchtigt wird, kann auf Unterlassung klagen, und bei Verschulden auch auf Schadenersatz (`unterlassung43_gdw`, `schadenersatz43_gdw`, `schadenersatz_ohne_verschulden_nein`).**

**Annahmen:** (1) Alle Tatsachen (Medium, Zusammenhang mit der Tätigkeit, Zustimmung, Verschulden, Abmahnung, Art des Anbieters, Jahre) sind Eingaben ohne Voreinstellung. (2) Wertungen („angemessen“, „gegen die guten Sitten“, „Kernbereich“, „nicht unerheblich“, „erheblich“) sind `Wertung` (`ja`, `nein`, `offen`); Kleene-Verknüpfungen lassen ein feststehendes Ergebnis feststehen, auch wenn eine andere Wertung offen ist. (3) „Beeinträchtigt“ in § 43 wird mit RS0009446 als Beeinträchtigung schutzwürdiger Interessen gelesen und als Tatsache eingegeben. (4) „Nicht erfasst“ und „kein Vermittler im Sinn der Bestimmung“ heißen nur: Die Vorschrift trifft diese Aussage nicht; andere Anspruchsgrundlagen bleiben unberührt.

## Nicht modelliert

* § 17a Abs 1 (Kern nicht übertragbar) nur zitiert; § 17a Abs 3 Satz 3 (im öffentlichen Interesse liegende Eingriffe zu Archivzwecken, wissenschaftlichen und künstlerischen Zwecken: „jedenfalls zulässig“) nur zitiert.
* § 18: Grundsatz der Rechtserwerbsfähigkeit „unter den von den Gesetzen vorgeschriebenen Bedingungen“; nur zitiert, die Bedingungen stehen in den Einzelgesetzen. Rechtsprechung zur Parteifähigkeit von Personenkreisen nicht modelliert.
* § 19 Satz 1 (Beschwerde bei der Behörde): Recht ohne Rechenregel. Beweislast der Selbsthilfe (RS0009034), Interessenabwägung bei nicht notwehrfähigen Gütern (RS0009029), subjektive Vorwerfbarkeit beim Notwehrexzess (RS0132943), die Notwehr selbst (siehe Strafrecht und Notwehr in den StGB-Modulen).
* § 20 Abs 1 und Abs 2: Voraussetzungen der Verletzung selbst (Ehre, Privatsphäre, Datenschutz: RS0134717) und Pflicht des Arbeitgebers zur Geltendmachung (Satz 4 verneint sie) nicht modelliert; Abs 3 Satz 2: Art 4 bis 6 der Verordnung (EU) 2022/2065 nur als Tatsachen der Eingabe.
* § 43: Voraussetzungen der Beeinträchtigung im Einzelfall (RS0009336, RS0009319), Verhältnis zu UWG und Markenrecht (RS0009440, RS0009338), Domains (RS0134947, RS0133947), Meinungsäußerung (RS0135282, RS0032201), vorbeugende Unterlassung (RS0009357).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 17a, 18, 19, 20, 43 ABGB, OGH RS0009027, RS0009019, RS0009048, RS0005350 | `vermutung17_bewiesen_nein`, `einwilligung_kern_braucht_traeger`, `andenkenKlage_zehn_jahre`, `lesarten19_weichen_nur_ab`

namespace AustrianLawLean.ABGB.Persoenlichkeitsrechte

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Vermutung der angeborenen Rechte (§ 17 ABGB) -/

/-- § 17: Was den angeborenen natürlichen Rechten angemessen ist, wird so lange als bestehend angenommen, als die gesetzmäßige Beschränkung
    nicht bewiesen wird. Ergebnis `ja`: Das Bestehen wird angenommen; `nein`: Es wird nicht angenommen (die Beschränkung ist bewiesen oder der
    Zustand ist nicht angemessen); `offen`: Die Angemessenheit ist offen und die Beschränkung nicht bewiesen. -/
def angenommenBesteht17 (angemessen : Wertung) (beschraenkungBewiesen : Bool) : Wertung :=
  und angemessen (ofBool (!beschraenkungBewiesen))

/-- **Befund (§ 17):** Ist die gesetzmäßige Beschränkung bewiesen, wird das Bestehen nicht mehr angenommen, gleich wie die Angemessenheit bewertet wird. -/
theorem vermutung17_bewiesen_nein (a : Wertung) : angenommenBesteht17 a true = nein := by
  cases a <;> rfl

/-- **Befund (§ 17):** Ist die Beschränkung nicht bewiesen, hängt die Vermutung allein an der Angemessenheit. -/
theorem vermutung17_unbewiesen_folgt_angemessenheit (a : Wertung) : angenommenBesteht17 a false = a := by
  cases a <;> rfl

/-! ## Einwilligung in den Eingriff und Andenken (§ 17a ABGB) -/

/-- Die Lage einer Einwilligung in einen Eingriff in ein Persönlichkeitsrecht (§ 17a Abs 2). Keine Voreinstellungen. -/
structure Einwilligung17a where
  /-- Die Einwilligung verstößt gegen die guten Sitten (Wertung). -/
  sittenwidrig : Wertung
  /-- Der Eingriff trifft den Kernbereich des Persönlichkeitsrechts (Wertung). -/
  kernbereich : Wertung
  /-- Die Einwilligung wurde vom Träger des Persönlichkeitsrechts selbst erteilt. -/
  vomTraegerSelbst : Bool
  /-- Der Träger ist entscheidungsfähig. -/
  traegerEntscheidungsfaehig : Bool
  /-- Gesetzlich ist anderes bestimmt. -/
  gesetzlichAnderes : Bool
  deriving DecidableEq, Repr

/-- § 17a Abs 2: Die Einwilligung ist wirksam, soweit sie nicht gegen die guten Sitten verstößt; die Einwilligung in den Eingriff in den
    Kernbereich kann nur vom entscheidungsfähigen Träger selbst erteilt werden, soweit gesetzlich nichts anderes bestimmt ist. -/
def Einwilligung17a.wirksam (e : Einwilligung17a) : Wertung :=
  und (nicht e.sittenwidrig)
    (oder (nicht e.kernbereich)
      (ofBool ((e.vomTraegerSelbst && e.traegerEntscheidungsfaehig) || e.gesetzlichAnderes)))

/-- **Befund (§ 17a Abs 2 Satz 1):** Eine sittenwidrige Einwilligung ist unwirksam, auch wenn der Kernbereich offen ist. -/
theorem einwilligung_sittenwidrig_unwirksam (e : Einwilligung17a) (h : e.sittenwidrig = ja) :
    e.wirksam = nein := by
  obtain ⟨s, k, a, b, c⟩ := e
  simp only at h
  subst h
  cases k <;> cases a <;> cases b <;> cases c <;> rfl

/-- **Befund (§ 17a Abs 2 Satz 2):** Betrifft der Eingriff den Kernbereich und ist er nicht sittenwidrig, ist die Einwilligung genau dann wirksam,
    wenn sie der entscheidungsfähige Träger selbst erteilt hat oder gesetzlich anderes bestimmt ist. -/
theorem einwilligung_kern_braucht_traeger (a b c : Bool) :
    (Einwilligung17a.mk nein ja a b c).wirksam = ofBool ((a && b) || c) := by
  cases a <;> cases b <;> cases c <;> rfl

/-- **Befund (§ 17a Abs 2):** Außerhalb des Kernbereichs und ohne Sittenwidrigkeit ist die Einwilligung wirksam, auch von einem Dritten oder
    einem nicht entscheidungsfähigen Träger. -/
theorem einwilligung_ausserhalb_kern (a b c : Bool) :
    (Einwilligung17a.mk nein nein a b c).wirksam = ja := by
  cases a <;> cases b <;> cases c <;> rfl

/-- Beispiele (Nicht-Leerheit): Alle drei Ausgänge treten auf. -/
theorem einwilligung_beispiele :
    (Einwilligung17a.mk nein ja true true false).wirksam = ja ∧
    (Einwilligung17a.mk nein ja false true false).wirksam = nein ∧
    (Einwilligung17a.mk nein offen false true false).wirksam = offen ∧
    (Einwilligung17a.mk nein ja false false true).wirksam = ja := by
  decide

/-- Die Gruppen der Klageberechtigten für das Andenken (§ 17a Abs 3 Satz 2). -/
inductive Angehoerigkeit17a where
  /-- Die mit dem Verstorbenen im ersten Grad Verwandten. -/
  | ersterGrad
  /-- Der überlebende Ehegatte, eingetragene Partner oder Lebensgefährte. -/
  | ueberlebenderPartner
  /-- Andere Verwandte in auf- oder absteigender Linie. -/
  | andereVerwandteGeraderLinie
  /-- Alle übrigen Personen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 17a Abs 3 Satz 2: Verletzungen des Andenkens können die im ersten Grad Verwandten und der überlebende Ehegatte, eingetragene Partner oder
    Lebensgefährte Zeit ihres Lebens geltend machen, andere Verwandte in auf- oder absteigender Linie nur für zehn Jahre nach dem Ablauf des
    Todesjahres. `klagejahr` ist das Kalenderjahr der Geltendmachung. `none`: Für sonstige Personen trifft die Vorschrift keine Aussage. -/
def andenkenKlage (a : Angehoerigkeit17a) (todesjahr klagejahr : Nat) : Option Bool :=
  match a with
  | .ersterGrad => some true
  | .ueberlebenderPartner => some true
  | .andereVerwandteGeraderLinie => some (decide (klagejahr ≤ todesjahr + 10))
  | .sonstige => none

/-- **Befund (§ 17a Abs 3):** Andere Verwandte in gerader Linie können bis zum Ende des zehnten Jahres nach dem Todesjahr klagen, danach nicht
    mehr (Grenzfall beidseitig: im Jahr `todesjahr + 10` ja, im Jahr `todesjahr + 11` nein). -/
theorem andenkenKlage_zehn_jahre (t : Nat) :
    andenkenKlage .andereVerwandteGeraderLinie t (t + 10) = some true ∧
    andenkenKlage .andereVerwandteGeraderLinie t (t + 11) = some false := by
  simp [andenkenKlage]

/-- **Befund (§ 17a Abs 3):** Die im ersten Grad Verwandten und der überlebende Partner können in jedem Jahr klagen. -/
theorem andenkenKlage_engste_immer (t j : Nat) :
    andenkenKlage .ersterGrad t j = some true ∧ andenkenKlage .ueberlebenderPartner t j = some true := by
  simp [andenkenKlage]

/-- **Befund (§ 17a Abs 3):** Für sonstige Personen trifft die Vorschrift keine Aussage (nicht „kein Klagerecht“). -/
theorem andenkenKlage_sonstige_keine_aussage (t j : Nat) : andenkenKlage .sonstige t j = none := rfl

/-! ## Selbsthilfe und Notwehr (§ 19 ABGB) -/

/-- Wie § 19 gelesen wird (siehe Spannungen). -/
inductive Lesart19 where
  /-- Wortlaut: Wer sich der eigenmächtigen Hilfe bedient, ist verantwortlich. -/
  | wortlaut
  /-- Rechtsprechung (RS0009027): Selbsthilfe ist erlaubt, wenn staatliche Hilfe zu spät käme und die Grenzen der Notwehr nicht überschritten werden. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Art des Handelns nach § 19. -/
inductive Art19 where
  /-- Eigenmächtige Hilfe unter Hintansetzung der Behörde. -/
  | selbsthilfe
  /-- Abwehr eines Angriffs (Notwehr). -/
  | notwehr
  deriving DecidableEq, Repr

/-- § 19 Satz 2: Wer sich mit Hintansetzung der Behörde der eigenmächtigen Hilfe bedient oder die Grenzen der Notwehr überschreitet, ist dafür
    verantwortlich. Bei der Notwehr entscheidet nur die Überschreitung der Grenzen; bei der Selbsthilfe der Wortlaut stets, die Rechtsprechung
    nur, wenn staatliche Hilfe nicht zu spät käme oder die Grenzen überschritten sind. -/
def verantwortlich19 (l : Lesart19) (art : Art19) (grenzenUeberschritten behoerdeHilfeZuSpaet : Bool) : Bool :=
  match art, l with
  | .notwehr, _ => grenzenUeberschritten
  | .selbsthilfe, .wortlaut => true
  | .selbsthilfe, .rechtsprechung => !(behoerdeHilfeZuSpaet && !grenzenUeberschritten)

/-- **Befund (§ 19):** Notwehr verpflichtet genau dann, wenn die Grenzen überschritten sind, in beiden Lesarten. -/
theorem notwehr_nur_ueberschritten (l : Lesart19) (g z : Bool) :
    verantwortlich19 l .notwehr g z = g := by
  cases l <;> rfl

/-- **Befund (§ 19):** Nach dem Wortlaut ist jede eigenmächtige Hilfe verantwortlich. -/
theorem selbsthilfe_wortlaut_immer (g z : Bool) : verantwortlich19 .wortlaut .selbsthilfe g z = true := rfl

/-- **Befund (Lesarten zu § 19):** Die Lesarten weichen nur ab, wenn eigenmächtige Hilfe geübt wird, staatliche Hilfe zu spät käme und die Grenzen
    nicht überschritten sind. -/
theorem lesarten19_weichen_nur_ab (art : Art19) (g z : Bool)
    (h : verantwortlich19 .wortlaut art g z ≠ verantwortlich19 .rechtsprechung art g z) :
    art = .selbsthilfe ∧ g = false ∧ z = true := by
  cases art <;> cases g <;> cases z <;> simp_all [verantwortlich19]

/-- Beispiele (alle Ausgänge): Selbsthilfe nach beiden Lesarten, Notwehr mit und ohne Überschreitung. -/
theorem selbsthilfe_beispiele :
    verantwortlich19 .wortlaut .selbsthilfe false true = true ∧
    verantwortlich19 .rechtsprechung .selbsthilfe false true = false ∧
    verantwortlich19 .rechtsprechung .selbsthilfe false false = true ∧
    verantwortlich19 .rechtsprechung .selbsthilfe true true = true ∧
    verantwortlich19 .wortlaut .notwehr true false = true ∧
    verantwortlich19 .wortlaut .notwehr false true = false := by
  decide

/-! ## Unterlassungs- und Beseitigungsanspruch (§ 20 ABGB) -/

/-- Die Lage nach § 20 Abs 2 (Verletzung des Arbeitnehmers in einem Medium). Keine Voreinstellungen. -/
structure Medienverletzung20 where
  /-- Die Verletzung geschieht in einem Medium. -/
  imMedium : Bool
  /-- Sie geschieht im Zusammenhang mit der Tätigkeit des Arbeit- oder Dienstnehmers. -/
  imZusammenhangMitTaetigkeit : Bool
  /-- Der Arbeit- oder Dienstnehmer wird in seinem Ansehen oder seiner Privatsphäre verletzt. -/
  ansehenOderPrivatsphaereVerletzt : Bool
  /-- Das Verhalten ist geeignet, die Einsatzmöglichkeiten des Arbeit- oder Dienstgebers nicht unerheblich zu beeinträchtigen (Wertung). -/
  einsatzmoeglichkeitenBeeintraechtigt : Wertung
  /-- Das Verhalten ist geeignet, das Ansehen des Arbeit- oder Dienstgebers erheblich zu schädigen (Wertung). -/
  ansehenErheblichGeschaedigt : Wertung
  deriving DecidableEq, Repr

/-- § 20 Abs 2 Satz 1: Der Arbeit- oder Dienstgeber hat einen eigenen Anspruch auf Unterlassung und Beseitigung. -/
def Medienverletzung20.eigenerAnspruch (m : Medienverletzung20) : Wertung :=
  und (ofBool (m.imMedium && m.imZusammenhangMitTaetigkeit && m.ansehenOderPrivatsphaereVerletzt))
    (oder m.einsatzmoeglichkeitenBeeintraechtigt m.ansehenErheblichGeschaedigt)

/-- § 20 Abs 2 Satz 4: Die Geltendmachung des Anspruchs des Arbeit- oder Dienstgebers ist nicht von der Zustimmung des Arbeit- oder
    Dienstnehmers abhängig. -/
def Medienverletzung20.geltendMachbar (m : Medienverletzung20) (_zustimmungArbeitnehmer : Bool) : Wertung :=
  m.eigenerAnspruch

/-- **Befund (§ 20 Abs 2):** Ohne Medium, ohne Zusammenhang mit der Tätigkeit oder ohne Verletzung des Arbeitnehmers besteht der eigene Anspruch nicht,
    auch wenn die Eignung offen ist. -/
theorem arbeitgeberAnspruch_fehlt_ohne_medium (z e : Wertung) (a b : Bool) :
    (Medienverletzung20.mk false a b z e).eigenerAnspruch = nein ∧
    (Medienverletzung20.mk true false b z e).eigenerAnspruch = nein ∧
    (Medienverletzung20.mk true true false z e).eigenerAnspruch = nein := by
  refine ⟨?_, ?_, ?_⟩ <;> cases z <;> cases e <;> cases a <;> cases b <;> rfl

/-- **Befund (§ 20 Abs 2):** Die Eignung genügt in einer der beiden Formen: Beeinträchtigt das Verhalten die Einsatzmöglichkeiten oder schädigt es das
    Ansehen, besteht der Anspruch, auch wenn die andere Form offen oder verneint ist. -/
theorem arbeitgeberAnspruch_eignung_genuegt_eine (e : Wertung) :
    (Medienverletzung20.mk true true true ja e).eigenerAnspruch = ja ∧
    (Medienverletzung20.mk true true true e ja).eigenerAnspruch = ja ∧
    (Medienverletzung20.mk true true true nein nein).eigenerAnspruch = nein := by
  refine ⟨?_, ?_, ?_⟩ <;> cases e <;> rfl

/-- **Befund (§ 20 Abs 2 Satz 4):** Die Zustimmung des Arbeitnehmers ändert nichts. -/
theorem zustimmung_unerheblich (m : Medienverletzung20) (z z' : Bool) :
    m.geltendMachbar z = m.geltendMachbar z' := rfl

/-- Die Lage nach § 20 Abs 3 (Klage gegen einen Vermittler). Keine Voreinstellungen. -/
structure Vermittler20 where
  /-- Der Verletzer bedient sich der Dienste des Vermittlers. -/
  bedientSich : Bool
  /-- Der Vermittler ist Anbieter von Vermittlungsdiensten nach Art 4 der Verordnung (EU) 2022/2065. -/
  dsaArt4Anbieter : Bool
  /-- Beim Vermittler liegen die Voraussetzungen eines Ausschlusses der Verantwortlichkeit nach Art 5 und 6 der Verordnung vor. -/
  haftungsausschlussArt5Und6 : Bool
  /-- Der Vermittler wurde abgemahnt. -/
  abgemahnt : Bool
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach § 20 Abs 3. -/
inductive Vermittlerklage where
  /-- Der Verletzer bedient sich keines Vermittlers: Abs 3 trifft keine Aussage. -/
  | nichtErfasst
  /-- Der Anbieter gilt nach Abs 3 Satz 2 nicht als Vermittler im Sinne der Bestimmung. -/
  | keinVermittlerImSinn
  /-- Der Vermittler kann auf Unterlassung und Beseitigung geklagt werden. -/
  | klagbar
  /-- Der Vermittler kann erst nach Abmahnung geklagt werden. -/
  | erstNachAbmahnung
  deriving DecidableEq, Repr

/-- § 20 Abs 3: Bedient sich der Verletzer eines Vermittlers, kann auch dieser geklagt werden; Anbieter nach Art 4 gelten nicht als Vermittler;
    liegt ein Haftungsausschluss nach Art 5 und 6 vor, kann er erst nach Abmahnung geklagt werden. -/
def Vermittler20.klage (v : Vermittler20) : Vermittlerklage :=
  if !v.bedientSich then .nichtErfasst
  else if v.dsaArt4Anbieter then .keinVermittlerImSinn
  else if v.haftungsausschlussArt5Und6 && !v.abgemahnt then .erstNachAbmahnung
  else .klagbar

/-- **Befund (§ 20 Abs 3 Satz 2):** Ein Anbieter nach Art 4 gilt nie als Vermittler im Sinn der Bestimmung, sobald sich der Verletzer seiner bedient. -/
theorem art4_kein_vermittler (h ab : Bool) :
    (Vermittler20.mk true true h ab).klage = .keinVermittlerImSinn := by
  simp [Vermittler20.klage]

/-- **Befund (§ 20 Abs 3 Satz 3):** Bei Haftungsausschluss ist die Klage erst nach Abmahnung möglich, danach ist der Vermittler klagbar. -/
theorem haftungsausschluss_erst_nach_abmahnung :
    (Vermittler20.mk true false true false).klage = .erstNachAbmahnung ∧
    (Vermittler20.mk true false true true).klage = .klagbar := by
  decide

/-- **Befund (§ 20 Abs 3 Satz 1):** Ohne Haftungsausschluss ist der Vermittler (kein Art-4-Anbieter) klagbar, mit oder ohne Abmahnung. -/
theorem ohne_haftungsausschluss_klagbar (ab : Bool) :
    (Vermittler20.mk true false false ab).klage = .klagbar := by
  cases ab <;> rfl

/-- Beispiele (alle Ausgänge): Kein Vermittler verwendet, Art-4-Anbieter, klagbar, erst nach Abmahnung. -/
theorem vermittler_beispiele :
    (Vermittler20.mk false false false false).klage = .nichtErfasst ∧
    (Vermittler20.mk true true false false).klage = .keinVermittlerImSinn ∧
    (Vermittler20.mk true false false false).klage = .klagbar ∧
    (Vermittler20.mk true false true false).klage = .erstNachAbmahnung := by
  decide

/-! ## Namensschutz (§ 43 ABGB) -/

/-- § 43 (Unterlassung): Wird jemandem das Recht zur Führung seines Namens bestritten oder wird er durch unbefugten Gebrauch seines Namens
    beeinträchtigt, kann er auf Unterlassung klagen. -/
def unterlassung43 (bestritten beeintraechtigt : Bool) : Bool := bestritten || beeintraechtigt

/-- § 43 (Schadenersatz): Bei Verschulden kann er auch auf Schadenersatz klagen. -/
def schadenersatz43 (bestritten beeintraechtigt verschulden : Bool) : Bool :=
  unterlassung43 bestritten beeintraechtigt && verschulden

/-- **Befund (§ 43):** Die Unterlassungsklage besteht genau dann, wenn das Namensrecht bestritten oder der Name beeinträchtigt wird. -/
theorem unterlassung43_gdw (b e : Bool) : unterlassung43 b e = true ↔ b = true ∨ e = true := by
  cases b <;> cases e <;> simp [unterlassung43]

/-- **Befund (§ 43):** Schadenersatz genau dann, wenn das Recht bestritten oder der Name beeinträchtigt wird und Verschulden vorliegt. -/
theorem schadenersatz43_gdw (b e v : Bool) :
    schadenersatz43 b e v = true ↔ (b = true ∨ e = true) ∧ v = true := by
  cases b <;> cases e <;> cases v <;> simp [schadenersatz43, unterlassung43]

/-- **Befund (§ 43):** Ohne Verschulden gibt es keinen Schadenersatz nach § 43, die Unterlassungsklage bleibt. -/
theorem schadenersatz_ohne_verschulden_nein (b e : Bool) :
    schadenersatz43 b e false = false ∧ unterlassung43 b e = (b || e) := by
  simp [schadenersatz43, unterlassung43]

/-- Beispiele (alle Ausgänge). -/
theorem namensschutz_beispiele :
    unterlassung43 true false = true ∧ unterlassung43 false false = false ∧
    schadenersatz43 false true true = true ∧ schadenersatz43 false true false = false ∧
    schadenersatz43 false false true = false := by
  decide

end AustrianLawLean.ABGB.Persoenlichkeitsrechte
