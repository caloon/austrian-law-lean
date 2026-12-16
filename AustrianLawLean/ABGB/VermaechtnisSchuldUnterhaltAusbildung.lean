import AustrianLawLean.Grundlagen.Wertung

/-!
# Vermächtnis der Schuld, des Unterhalts und der Ausbildung (§§ 667, 672, 673 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 667 (`NOR40172902`), § 672 (`NOR40172903`), § 673 (`NOR40172904`). Die Vermächtnisse im Allgemeinen (Voraus-, Hinein-, Unter- und Verteilungsvermächtnis, § 653) stehen in `ABGB.TestamentVermaechtnis`; Auslegungsregeln zu anderen Vermächtnissen (Behältnis, Möbel, Personengruppen) und der Rang des Unterhaltsvermächtnisses bei Überschuldung (§ 691) in den Modulen `VermaechtnisMoebelBehaeltnis`, `VermaechtnisBegriffeAuslegung` und `VermaechtnisFreiwerdenKuerzung` desselben Pakets. Der Unterhalt zwischen Ehegatten und Kindern steht in `ABGB.Unterhalt`.

Zitate:
* **§ 667 ABGB:** „Wenn der Verstorbene einer Person den gleichen Betrag vermacht hat, den er ihr geschuldet hat, wird nicht vermutet, dass er die Schuld mit dem Vermächtnis erfüllen wollte.“
* **§ 672 ABGB** (Überschrift „5. Vermächtnis des Unterhalts oder der Ausbildung“): „(1) Das Vermächtnis des Unterhalts umfasst im Zweifel Nahrung, Kleidung, Wohnung, die nötige Ausbildung und die übrigen Bedürfnisse des Vermächtnisnehmers. Das Ausmaß richtet sich im Zweifel nach den bisherigen Lebensverhältnissen des Vermächtnisnehmers. (2) Das Unterhaltsvermächtnis gewährt im Zweifel Unterhalt bis zur Selbsterhaltungsfähigkeit des Vermächtnisnehmers, wenn dieser im Zeitpunkt der Errichtung des Vermächtnisses nicht selbsterhaltungsfähig war. Das einem selbsterhaltungsfähigen Vermächtnisnehmer eingeräumte Unterhaltsvermächtnis gewährt im Zweifel Unterhalt bis zum Lebensende.“
* **§ 673 ABGB:** „Das Vermächtnis der Ausbildung umfasst im Zweifel alle Kosten einer den Fähigkeiten und Neigungen des Vermächtnisnehmers entsprechenden Ausbildung nach denselben Grundsätzen, wie sie für die Verpflichtung von Eltern gegenüber ihren Kindern gelten. Die Kosten des notwendigen Lebensunterhalts sind im Zweifel insoweit mit umfasst, als dem Vermächtnisnehmer wegen seiner Ausbildung eine Erwerbstätigkeit nicht zuzumuten ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 667 (0 Treffer), § 672 (18 Treffer, die ersten zehn gelesen, **die übrigen acht nicht gelesen**), § 673 (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH. Die Rechtssätze zu § 672 stammen großteils aus Entscheidungen vor dem Erbrechts-Änderungsgesetz 2015; ob sie zur geltenden Fassung des Paragraphen unverändert fortgelten, sagen sie nicht. Rechtssätze im Wortlaut:
* **§ 672, OGH RS0012622** (`ECLI:AT:OGH0002:1975:RS0012622`, 8 Ob 35/75; 12. 3. 1975; zugleich zu § 673): »Das Vermächtnis des Unterhalts iS des § 672 ABGB umfaßt den anständigen und nicht bloß den notwendigen Unterhalt« (mit Hinweis auf Weis in Klang). **RS0009535** (`ECLI:AT:OGH0002:1980:RS0009535`, 3 Ob 613/79 u. a.; zuletzt 29. 6. 1983): »Der Unterhalt umfaßt sämtliche Bedürfnisse des Unterhaltsberechtigten, auch die Krankheitskosten.« **RS0012631** (`ECLI:AT:OGH0002:1981:RS0012631`, 6 Ob 8/81; 14. 10. 1981): In § 672 seien »nur die den Umfang des Unterhaltes bestimmenden Komponenten aufgezählt aber nicht die Art des Anspruches, nämlich ob diese Komponenten naturaliter oder durch Geldleistung zu befriedigen sind.« **RS0012362** (`ECLI:AT:OGH0002:1978:RS0012362`, 6 Ob 722/78; 23. 11. 1978): Naturalobligationen könnten auch letztwillig begründet werden, »nicht jedoch ein Unterhaltslegat iS des § 672 ABGB, zu dessen Wesen die gerichtliche Durchsetzbarkeit durch den Berechtigten unabdingbar gehört.« **RS0012623** (`ECLI:AT:OGH0002:1970:RS0012623`, 7 Ob 149/70 u. a.; zuletzt 22. 12. 1976): »Nach der Auslegungsregel des § 672 ABGB ist der Unterhalt dem Bedachten, solange er lebt, zu leisten. Dies gilt aber grundsätzlich nicht für Vermächtnisnehmer, die wegen ihres niederen Alters noch unversorgte Kinder sind.« **RS0047333** (`ECLI:AT:OGH0002:1973:RS0047333`, 6 Ob 243/73; 6. 12. 1973): Die Kosten rechtsfreundlicher Beratung und Vertretung oder ärztlicher Behandlung der Ehefrau könnten zu den »besonderen Bedürfnissen« (§ 672 ABGB) gehören. Nicht modelliert: Krankheitskosten im Einzelnen, die Art der Erfüllung (Natural oder Geld), die Durchsetzbarkeit, der Wegfall bei Wiederverehelichung (RS0012621), die Aufwertung von Renten (RS0015305, RS0015302) und die Sicherstellung (RS0008223, siehe `ABGB.TestamentVermaechtnis` und das Modul `VermaechtnisAnfallFaelligkeit` desselben Pakets).
* **§ 673:** Der einzige Treffer ist RS0012622 (siehe oben); die Ausbildung nennt kein Rechtssatz.
* **§ 667:** keine Rechtsprechung im RIS (0 Treffer, kein Rechtssatz und keine Entscheidung).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 672 Abs 1 Satz 2 nennt als Maßstab „nach den bisherigen Lebensverhältnissen des Vermächtnisnehmers“; RS0012622 spricht vom »anständigen« und nicht bloß »notwendigen« Unterhalt. Ob beides dasselbe meint, sagen die gelesenen Texte nicht; das Modell führt den Maßstab als gesetzlichen Regelmaßstab und rechnet keinen Betrag aus.
* § 672 Abs 2 knüpft Satz 1 an die Selbsterhaltungsfähigkeit „im Zeitpunkt der Errichtung des Vermächtnisses“ und Satz 2 an das Verhältnis des Vermächtnisnehmers („selbsterhaltungsfähigen Vermächtnisnehmer“) ohne Zeitpunkt; ob der Zeitpunkt der Errichtung auch dort gemeint ist, sagt der Wortlaut nicht. Das Modell nimmt in beiden Sätzen den Zeitpunkt der Errichtung an und führt die Selbsterhaltungsfähigkeit als Wertung.
* § 672 Abs 2 Satz 1 sagt bei nicht selbsterhaltungsfähigem Vermächtnisnehmer Unterhalt „bis zur Selbsterhaltungsfähigkeit“; was gilt, wenn sie nie eintritt, sagt der Wortlaut nicht. Das Modell stellt nur die Dauerart fest.
* § 673 Satz 1 „alle Kosten einer den Fähigkeiten und Neigungen … entsprechenden Ausbildung“: Zu Ausbildungen, die diesen Maßstab nicht erfüllen, sagt § 673 nichts; das Modell gibt dafür keine Aussage aus (kein Umkehrschluss, die Ausbildung sei nicht umfasst).
* § 673 Satz 2 „insoweit mit umfasst, als … eine Erwerbstätigkeit nicht zuzumuten ist“: Das Modell stellt nur fest, ob die Kosten des Lebensunterhalts ganz oder gar nicht im Umfang liegen; die Teilung nach „insoweit“ steht unter „Nicht modelliert“. Ist eine Erwerbstätigkeit zumutbar, trifft Satz 2 keine Aussage (auch nicht, dass der Lebensunterhalt nicht umfasst sei).
* § 667 spricht von dem „gleichen Betrag“, den der Verstorbene „geschuldet hat“. Bei einem anderen Betrag oder ohne Schuld trifft die Norm keine Aussage; „nicht vermutet“ heißt nicht, dass die Schuld nicht erfüllt werden sollte. Das Modell gibt in diesen Fällen keine Aussage (none) aus.

## Befunde

* **Schuld gleich Vermächtnis (`gleicher_betrag_keine_vermutung`, `anderer_betrag_keine_aussage`, `ohne_schuld_keine_aussage`, `beispiel_667`):** Vermacht der Verstorbene genau den geschuldeten Betrag, wird nicht vermutet, dass er die Schuld damit erfüllen wollte; bei einem anderen Betrag oder ohne Schuld trifft § 667 keine Aussage.
* **Unterhaltsvermächtnis (`ohne_anordnung_regelumfang`, `anordnung_geht_vor`, `regelumfang_enthaelt_alle`, `massstab_ohne_anordnung`, `dauer_nicht_selbsterhaltungsfaehig`, `dauer_selbsterhaltungsfaehig`, `dauer_offen_ohne_anordnung`, `dauer_anordnung_geht_vor`, `beispiel_672`):** Im Zweifel umfasst es alle fünf Bedarfe, richtet sich nach den bisherigen Lebensverhältnissen und läuft bis zur Selbsterhaltungsfähigkeit oder bis zum Lebensende, je nach Selbsterhaltungsfähigkeit bei der Errichtung; was der Verstorbene anders angeordnet hat, geht vor.
* **Ausbildungsvermächtnis (`ausbildung_umfasst_passende`, `ausbildung_unpassende_keine_aussage`, `ausbildung_offen_bleibt_offen`, `ausbildung_abweichender_wille`, `lebensunterhalt_bei_unzumutbarer_erwerbstaetigkeit`, `lebensunterhalt_zumutbar_keine_aussage`, `beispiel_673`):** Im Zweifel sind die Kosten einer zu Fähigkeiten und Neigungen passenden Ausbildung umfasst, der notwendige Lebensunterhalt, soweit wegen der Ausbildung keine Erwerbstätigkeit zumutbar ist; sonst trifft § 673 keine Aussage.

**Annahmen:** „Im Zweifel“ ist als Regel für den Fall modelliert, dass der Verstorbene nichts anderes angeordnet hat: Eine Anordnung geht in § 672 vor; in § 673 gibt es bei abweichendem Willen keine Aussage. Selbsterhaltungsfähigkeit bei der Errichtung, Übereinstimmung der Ausbildung mit Fähigkeiten und Neigungen und die Zumutbarkeit einer Erwerbstätigkeit sind Wertungen (`Wertung`), keine Tatsachen; das Ergebnis lässt `offen` zu. Ob der Verstorbene etwas anderes wollte (`willeAbweichend`), ist eine Tatsache (Eingabe, Annahme: keine Wertung, obwohl die Auslegung des Willens im Einzelfall eine Wertung sein kann; das Modell führt sie nicht als offen). Beträge werden nicht gerechnet. Die Maßstäbe (Lebensverhältnisse, Grundsätze der Elternpflicht) sind nur benannt.

## Nicht modelliert

* § 667: ob der Verstorbene die Schuld erfüllen wollte (Auslegung), und die Frage, was bei Vermächtnissen anderer Gegenstände als eines Geldbetrags gilt.
* § 672: die Höhe des Unterhalts nach den bisherigen Lebensverhältnissen (kein Betrag), die Erfüllung in Natur oder in Geld (RS0012631), Krankheitskosten (RS0009535, RS0047333), das Erlöschen bei Wiederverehelichung (RS0012621, 1 Ob 778/76; 22. 12. 1976: »Hat der Erblasser in seinem Testament das Erlöschen des Legats nur für den Fall der Wiederverehelichung verfügt, so bleibt die Aufnahme einer Wohnungs- und Wirtschaftsgemeinschaft mit nachfolgender Adoption unerheblich.«), die Aufwertung eines Rentenlegats (RS0015305, 1 Ob 605/52 u. a.: »Zur Frage der Aufwertbarkeit eines Rentenlegates gegenüber dem unbedingt erbserklärten Erben ( Berechnungsgrundsätze ).«), die Sicherstellung (RS0008223, 8 Ob 202/74; 12. 11. 1974: Deren eigene Vermögensstücke »können ihren Sicherstellungsanspruch nicht entkräften«), die gerichtliche Durchsetzbarkeit (RS0012362).
* § 673: die Grundsätze der Elternpflicht gegenüber Kindern (Verweis auf das Unterhaltsrecht, `ABGB.Unterhalt` und `ABGB.UnterhaltVerwandte`), die teilweise Umfassung des Lebensunterhalts („insoweit“) und der Wortlaut „alle Kosten“ im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 667, 672, 673 ABGB, OGH RS0012622, RS0009535, RS0012631, RS0012362 | `gleicher_betrag_keine_vermutung`, `anordnung_geht_vor`, `ausbildung_umfasst_passende`, `lebensunterhalt_bei_unzumutbarer_erwerbstaetigkeit`

namespace AustrianLawLean.ABGB.VermaechtnisSchuldUnterhaltAusbildung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 667: Vermächtnis eines geschuldeten Betrags -/

/-- Was § 667 zum Willen des Verstorbenen bei gleichem Betrag sagt. -/
inductive Erfuellungsvermutung where
  /-- § 667: Es wird nicht vermutet, dass der Verstorbene die Schuld mit dem Vermächtnis erfüllen wollte. -/
  | keine
  deriving DecidableEq, Repr

/-- § 667 ABGB: Vermacht der Verstorbene einer Person den gleichen Betrag, den er ihr geschuldet hat, gibt es keine Vermutung der Schuldtilgung. Ohne Schuld oder bei einem anderen Betrag trifft § 667 keine Aussage (none); das heißt nicht, dass die Schuld nicht erfüllt werden sollte. Schuld: der geschuldete Betrag in Cent, falls der Verstorbene der Person etwas schuldete. -/
def erfuellungsvermutung (schuld : Option Nat) (vermaechtnis : Nat) : Option Erfuellungsvermutung :=
  match schuld with
  | some s => if s = vermaechtnis then some .keine else none
  | none => none

/-- **Befund (§ 667):** Bei gleichem Betrag gibt es keine Vermutung der Schuldtilgung. -/
theorem gleicher_betrag_keine_vermutung (s : Nat) : erfuellungsvermutung (some s) s = some .keine := by
  simp [erfuellungsvermutung]

/-- **Befund (§ 667):** Bei einem anderen Betrag trifft die Norm keine Aussage. -/
theorem anderer_betrag_keine_aussage (s v : Nat) (h : s ≠ v) : erfuellungsvermutung (some s) v = none := by
  simp [erfuellungsvermutung, h]

/-- **Befund (§ 667):** Ohne Schuld trifft die Norm keine Aussage. -/
theorem ohne_schuld_keine_aussage (v : Nat) : erfuellungsvermutung none v = none := rfl

/-- Nicht-Leerheit: 5 000 Euro geschuldet und 5 000 Euro vermacht: keine Vermutung. 5 000 geschuldet, 6 000 vermacht (ein Cent mehr oder weniger genügt): keine Aussage. -/
theorem beispiel_667 :
    erfuellungsvermutung (some 500000) 500000 = some .keine ∧ erfuellungsvermutung (some 500000) 600000 = none ∧
    erfuellungsvermutung (some 500000) 500001 = none ∧ erfuellungsvermutung (some 500000) 499999 = none ∧
    erfuellungsvermutung none 500000 = none := by
  decide

/-! ## § 672: Vermächtnis des Unterhalts -/

/-- Bedarfe, die ein Unterhaltsvermächtnis im Zweifel umfasst (§ 672 Abs 1 Satz 1). -/
inductive Bedarf where
  | nahrung
  | kleidung
  | wohnung
  /-- Die nötige Ausbildung. -/
  | ausbildung
  /-- Die übrigen Bedürfnisse des Vermächtnisnehmers. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Der Umfang im Zweifel: alle fünf Bedarfe (§ 672 Abs 1 Satz 1). -/
def regelumfang : List Bedarf := [.nahrung, .kleidung, .wohnung, .ausbildung, .uebrige]

/-- § 672 Abs 1 Satz 1 ABGB: Der Umfang des Unterhaltsvermächtnisses; hat der Verstorbene etwas anderes angeordnet, gilt das, sonst die Regel „im Zweifel“. -/
def unterhaltsumfang (angeordnet : Option (List Bedarf)) : List Bedarf :=
  angeordnet.getD regelumfang

/-- Der Maßstab für das Ausmaß des Unterhalts. -/
inductive Massstab where
  /-- Der Verstorbene hat ein Ausmaß (einen Betrag in Cent) angeordnet. -/
  | angeordnet (betrag : Nat)
  /-- Im Zweifel: die bisherigen Lebensverhältnisse des Vermächtnisnehmers (§ 672 Abs 1 Satz 2). -/
  | bisherigeLebensverhaeltnisse
  deriving DecidableEq, Repr

/-- § 672 Abs 1 Satz 2 ABGB: Das Ausmaß richtet sich im Zweifel nach den bisherigen Lebensverhältnissen; ein angeordnetes Ausmaß geht vor. -/
def unterhaltsmassstab (angeordnet : Option Nat) : Massstab :=
  match angeordnet with
  | some b => .angeordnet b
  | none => .bisherigeLebensverhaeltnisse

/-- Die Dauer des Unterhaltsvermächtnisses. -/
inductive Dauer where
  /-- § 672 Abs 2 Satz 1: bis zur Selbsterhaltungsfähigkeit. -/
  | bisSelbsterhaltungsfaehigkeit
  /-- § 672 Abs 2 Satz 2: bis zum Lebensende. -/
  | bisLebensende
  deriving DecidableEq, Repr

/-- § 672 Abs 2 ABGB: Die Dauer im Zweifel. Hat der Verstorbene eine Dauer angeordnet, gilt sie. Sonst: war der Vermächtnisnehmer bei der Errichtung nicht selbsterhaltungsfähig, bis zur Selbsterhaltungsfähigkeit (Satz 1); war er es, bis zum Lebensende (Satz 2). Ist die Selbsterhaltungsfähigkeit bei der Errichtung offen und nichts angeordnet, gibt es keine Aussage (none). -/
def unterhaltsdauer (angeordnet : Option Dauer) (selbsterhaltungsfaehigBeiErrichtung : Wertung) : Option Dauer :=
  match angeordnet with
  | some d => some d
  | none =>
    match selbsterhaltungsfaehigBeiErrichtung with
    | .nein => some .bisSelbsterhaltungsfaehigkeit
    | .ja => some .bisLebensende
    | .offen => none

/-- **Befund (§ 672 Abs 1 Satz 1):** Ohne Anordnung umfasst das Unterhaltsvermächtnis im Zweifel die fünf Bedarfe. -/
theorem ohne_anordnung_regelumfang : unterhaltsumfang none = regelumfang := rfl

/-- **Befund (§ 672 Abs 1 Satz 1):** Eine Anordnung des Verstorbenen geht der Regel vor. -/
theorem anordnung_geht_vor (l : List Bedarf) : unterhaltsumfang (some l) = l := rfl

/-- **Befund (§ 672 Abs 1 Satz 1):** Jeder der genannten Bedarfe ist im Regelumfang enthalten. -/
theorem regelumfang_enthaelt_alle (b : Bedarf) : b ∈ regelumfang := by
  cases b <;> decide

/-- **Befund (§ 672 Abs 1 Satz 2):** Ohne angeordnetes Ausmaß gelten die bisherigen Lebensverhältnisse; ein angeordnetes Ausmaß geht vor. -/
theorem massstab_ohne_anordnung (b : Nat) :
    unterhaltsmassstab none = .bisherigeLebensverhaeltnisse ∧ unterhaltsmassstab (some b) = .angeordnet b :=
  ⟨rfl, rfl⟩

/-- **Befund (§ 672 Abs 2 Satz 1):** War der Vermächtnisnehmer bei der Errichtung nicht selbsterhaltungsfähig und ist nichts angeordnet, gilt Unterhalt bis zur Selbsterhaltungsfähigkeit. -/
theorem dauer_nicht_selbsterhaltungsfaehig : unterhaltsdauer none nein = some .bisSelbsterhaltungsfaehigkeit := rfl

/-- **Befund (§ 672 Abs 2 Satz 2):** War er selbsterhaltungsfähig und ist nichts angeordnet, gilt Unterhalt bis zum Lebensende. -/
theorem dauer_selbsterhaltungsfaehig : unterhaltsdauer none ja = some .bisLebensende := rfl

/-- **Befund (§ 672 Abs 2):** Ist die Selbsterhaltungsfähigkeit offen und nichts angeordnet, gibt es keine Aussage; die offene Wertung wird nicht stillschweigend entschieden. -/
theorem dauer_offen_ohne_anordnung : unterhaltsdauer none offen = none := rfl

/-- **Befund (§ 672 Abs 2 „im Zweifel“):** Eine angeordnete Dauer geht vor, welche Wertung auch zur Selbsterhaltungsfähigkeit vorliegt. -/
theorem dauer_anordnung_geht_vor (d : Dauer) (w : Wertung) : unterhaltsdauer (some d) w = some d := rfl

/-- Nicht-Leerheit: Unterhalt für ein Kind (nicht selbsterhaltungsfähig) bis zur Selbsterhaltungsfähigkeit, für einen Erwachsenen bis zum Lebensende, bei offener Wertung keine Aussage; der Verstorbene ordnet Lebensende auch für das Kind an: Lebensende; der Verstorbene ordnet nur Nahrung und Wohnung an: genau diese Bedarfe. -/
theorem beispiel_672 :
    unterhaltsdauer none nein = some .bisSelbsterhaltungsfaehigkeit ∧ unterhaltsdauer none ja = some .bisLebensende ∧
    unterhaltsdauer none offen = none ∧ unterhaltsdauer (some .bisLebensende) nein = some .bisLebensende ∧
    unterhaltsumfang (some [.nahrung, .wohnung]) = [.nahrung, .wohnung] ∧ unterhaltsumfang none ≠ [.nahrung, .wohnung] := by
  decide

/-! ## § 673: Vermächtnis der Ausbildung -/

/-- § 673 Satz 1 ABGB: Sind die Kosten dieser Ausbildung im Umfang des Ausbildungsvermächtnisses? Ja im Zweifel, wenn die Ausbildung den Fähigkeiten und Neigungen des Vermächtnisnehmers entspricht (Wertung). Entspricht sie ihnen nicht, trifft § 673 keine Aussage (none); ist die Wertung offen, ist das Ergebnis offen. Hat der Verstorbene etwas anderes gewollt, greift die Regel „im Zweifel“ nicht: keine Aussage. -/
def ausbildungskostenUmfasst (willeAbweichend : Bool) (entsprichtFaehigkeitenNeigungen : Wertung) : Option Wertung :=
  if willeAbweichend then none
  else
    match entsprichtFaehigkeitenNeigungen with
    | .ja => some ja
    | .offen => some offen
    | .nein => none

/-- § 673 Satz 2 ABGB: Sind die Kosten des notwendigen Lebensunterhalts im Umfang? Im Zweifel ja, wenn dem Vermächtnisnehmer wegen seiner Ausbildung eine Erwerbstätigkeit nicht zuzumuten ist (Wertung). Ist sie zumutbar, trifft Satz 2 keine Aussage (none); ist die Wertung offen, ist das Ergebnis offen. Bei abweichendem Willen des Verstorbenen: keine Aussage. -/
def lebensunterhaltUmfasst (willeAbweichend : Bool) (erwerbstaetigkeitZumutbar : Wertung) : Option Wertung :=
  if willeAbweichend then none
  else
    match erwerbstaetigkeitZumutbar with
    | .nein => some ja
    | .offen => some offen
    | .ja => none

/-- **Befund (§ 673 Satz 1):** Passt die Ausbildung zu Fähigkeiten und Neigungen, sind ihre Kosten im Zweifel umfasst. -/
theorem ausbildung_umfasst_passende : ausbildungskostenUmfasst false ja = some ja := rfl

/-- **Befund (§ 673 Satz 1):** Passt sie nicht, trifft § 673 keine Aussage; die Kosten sind nicht als „nicht umfasst“ gewertet. -/
theorem ausbildung_unpassende_keine_aussage : ausbildungskostenUmfasst false nein = none := rfl

/-- **Befund (§ 673 Satz 1):** Ist die Wertung offen, bleibt das Ergebnis offen. -/
theorem ausbildung_offen_bleibt_offen : ausbildungskostenUmfasst false offen = some offen := rfl

/-- **Befund (§ 673 „im Zweifel“):** Bei abweichendem Willen des Verstorbenen trifft die Regel nichts, welche Wertung auch vorliegt. -/
theorem ausbildung_abweichender_wille (w : Wertung) :
    ausbildungskostenUmfasst true w = none ∧ lebensunterhaltUmfasst true w = none := by
  simp [ausbildungskostenUmfasst, lebensunterhaltUmfasst]

/-- **Befund (§ 673 Satz 2):** Ist wegen der Ausbildung keine Erwerbstätigkeit zumutbar, ist der notwendige Lebensunterhalt im Zweifel umfasst. -/
theorem lebensunterhalt_bei_unzumutbarer_erwerbstaetigkeit : lebensunterhaltUmfasst false nein = some ja := rfl

/-- **Befund (§ 673 Satz 2):** Ist eine Erwerbstätigkeit zumutbar, trifft Satz 2 keine Aussage; der Lebensunterhalt ist nicht als „nicht umfasst“ gewertet. -/
theorem lebensunterhalt_zumutbar_keine_aussage : lebensunterhaltUmfasst false ja = none := rfl

/-- Nicht-Leerheit: Studium nach Neigung, Erwerb unzumutbar: Ausbildung und Lebensunterhalt umfasst. Ausbildung gegen die Neigung: keine Aussage. Offene Wertungen bleiben offen. Abweichender Wille: keine Aussage. -/
theorem beispiel_673 :
    ausbildungskostenUmfasst false ja = some ja ∧ lebensunterhaltUmfasst false nein = some ja ∧
    ausbildungskostenUmfasst false nein = none ∧ lebensunterhaltUmfasst false ja = none ∧
    ausbildungskostenUmfasst false offen = some offen ∧ lebensunterhaltUmfasst false offen = some offen ∧
    ausbildungskostenUmfasst true ja = none ∧ lebensunterhaltUmfasst true nein = none := by
  decide

end AustrianLawLean.ABGB.VermaechtnisSchuldUnterhaltAusbildung
