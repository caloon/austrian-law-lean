import AustrianLawLean.AVG.Fristen

/-!
# Teilnehmerverzeichnis, Zustelldienste, Zulassung, Aufsicht und Anzeigemodul (§§ 28a, 29, 30, 31, 37b ZustG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026, CC BY 4.0. Zustellgesetz (ZustG, BGBl. Nr. 200/1982, Gesetzesnummer `10005522`): § 28a (`NOR40211394`, seit 28. 12. 2018), § 29 (`NOR40211384`), § 30 (`NOR40211385`)
und § 31 (`NOR40211386`) in der Fassung BGBl. I Nr. 104/2018 (seit 1. 12. 2019), § 37b (`NOR40249213`) in der Fassung BGBl. I Nr. 205/2022 (seit 1. 7. 2023).

Zitate:
* **§ 28a Abs 1 Satz 1 ZustG:** „Der Bundesminister für Digitalisierung und Wirtschaftsstandort stellt ein elektronisches Teilnehmerverzeichnis mit hoher Zuverlässigkeit zur Verfügung.“
* **§ 28a Abs 2 ZustG:** „Die Leistungen des Teilnehmerverzeichnisses sind durch ein kostendeckendes Entgelt dem Zustellsystem, das die Zustellleistung erbringt, in Rechnung zu stellen.“
* **§ 28a Abs 3 ZustG:** „Die Verfügbarkeit des Teilnehmerverzeichnisses ist vom Bundesminister für Digitalisierung und Wirtschaftsstandort im Bundesgesetzblatt kundzumachen“; die Anmerkung dazu: „Die Verfügbarkeit des
  Teilnehmerverzeichnisses wurde am 28.5.2019 kundgemacht (vgl. BGBl. II Nr. 140/2019).“
* **§ 29 Abs 1 ZustG:** „Jeder Zustelldienst hat die Zustellung behördlicher Dokumente an Teilnehmer vorzunehmen (Zustellleistung).“ Und: „Die Behörde hat für die Erbringung der Leistungen gemäß Z 1 bis 6 ein Entgelt zu
  entrichten.“
* **§ 29 Abs 4 ZustG:** „Der Abschluss eines Vertrags über die Zustellleistung sowie der Inhalt eines solchen Vertrags dürfen nicht von der Einwilligung zur Weitergabe von Daten an Dritte abhängig gemacht werden; eine
  Weitergabe von Daten über Herkunft und Inhalt zuzustellender Dokumente an Dritte darf nicht vereinbart werden.“
* **§ 29 Abs 7 ZustG:** „Die Zustellleistung (Abs. 1) ist so zu erbringen, dass für behinderte Menschen ein barrierefreier Zugang zu dieser Leistung nach dem jeweiligen Stand der Technik gewährleistet ist.“
* **§ 30 Abs 1 ZustG:** „Die Erbringung der Zustellleistung (§ 29 Abs. 1) bedarf einer Zulassung, deren Erteilung beim Bundesminister für Digitalisierung und Wirtschaftsstandort zu beantragen ist.“ Und: „Das Gutachten
  darf nicht älter als zwei Monate sein und ist dem Bundesminister für Digitalisierung und Wirtschaftsstandort vorzulegen.“
* **§ 30 Abs 4 ZustG:** „Wenn eine Zulassungsvoraussetzung wegfällt oder ihr ursprünglicher Mangel nachträglich hervorkommt, hat der Bundesminister für Digitalisierung und Wirtschaftsstandort die Behebung des Mangels
  innerhalb einer angemessenen Frist anzuordnen. Ist die Behebung des Mangels nicht möglich oder erfolgt sie nicht innerhalb der gesetzten Frist, ist die Zulassung durch Bescheid zu widerrufen.“
* **§ 30 Abs 5 ZustG:** „Zugelassene Zustelldienste haben ab der Rechtskraft des Zulassungsbescheids alle zwei Jahre ein Gutachten gemäß Abs. 1 dem Bundesminister für Digitalisierung und Wirtschaftsstandort vorzulegen.“
* **§ 31 Abs 1 ZustG:** „Die Zustelldienste unterliegen der Aufsicht durch den Bundesminister für Digitalisierung und Wirtschaftsstandort.“
* **§ 31 Abs 2 Satz 3 ZustG:** „Die Zustelldienste haben dem Bundesminister für Digitalisierung und Wirtschaftsstandort die geforderten Auskünfte unverzüglich, spätestens jedoch binnen zwei Wochen zu erteilen.“
* **§ 37b Abs 1 ZustG:** „Das Anzeigemodul ermöglicht Empfängern online die Anzeige der das Dokument beschreibenden Daten von zur Abholung für sie bereitgehaltenen Dokumenten, die Verständigung darüber sowie die Abholung dieser
  Dokumente.“
* **§ 37b Abs 7 Satz 2 ZustG:** „Werden Daten im Anzeigemodul eingeliefert, die nach diesem Bundesgesetz keine Rechtswirkungen auslösen, sind die halben Verrechnungssätze anzuwenden.“
* **§ 37b Abs 8 ZustG:** „Die Verfügbarkeit des Anzeigemoduls ist von dem Bundesminister für Digitalisierung und Wirtschaftsstandort im Bundesgesetzblatt kundzumachen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026 (beim VwGH): `ris.py judikatur "ZustG §30"` (1 Treffer, mit Text gelesen: VwGH Ro 2023/02/0017, 12. 12. 2024, L01, der den zugelassenen Zustelldienst nur als Teil des Systems der elektronischen Zustellung
nennt; zitiert in `ZustG.ElektronischeZustellung`), `"ZustG §29"`, `"ZustG §31"`, `"ZustG §37b"` und `"ZustG §28a"` (je kein Treffer). **Zur Zulassung, Aufsicht und zum Anzeigemodul fand sich keine Rechtsprechung.**

## Spannungen

Keine gefunden. Die Verweise zwischen den Bestimmungen (§ 29 Abs 1 Z 4 auf § 35 Abs 3 fünfter Satz und § 30 Abs 3 auf § 31 Abs 2 zweiter Satz) wurden gegen den Text von § 35 und § 31 gelesen und treffen zu; die übrigen
Verweise wurden nicht einzeln geprüft. Ein Verweis ins Leere steht in § 39 (siehe `ZustG.Schlussbestimmungen`).

## Befunde

* **Gutachten (`gutachten_grenze`):** Das Gutachten der Konformitätsbewertungsstelle darf bei der Vorlage nicht älter als zwei Monate sein; am Tag zwei Monate nach seinem Datum ist es noch aktuell, einen Tag später nicht mehr.
* **Wiederkehrende Vorlage (`zweijahresrhythmus_beispiel`):** Die nächsten Gutachten sind alle zwei Jahre nach der Rechtskraft des Zulassungsbescheids vorzulegen; Klemmregel für den 29. Februar (Anwendung).
* **Widerruf der Zulassung (`widerruf_gdw`, `widerruf_beispiele`):** Fällt eine Voraussetzung weg und lässt sich der Mangel nicht beheben oder wird er nicht innerhalb der gesetzten Frist behoben, ist die Zulassung zu widerrufen; wird
  er rechtzeitig behoben, nicht.
* **Auskunft binnen zwei Wochen (`auskunft_grenze`):** Spätestens am 14. Tag nach dem Verlangen; der 15. Tag ist verspätet.

**Annahmen:** (1) Zwei Monate und zwei Jahre rechnen sich wie nach § 32 Abs 2 AVG mit der Klemmregel für kurze Monate (`plusMonate`, `plusJahre`); der Text sagt es nicht (Anwendung). (2) Die Frist von zwei Wochen für Auskünfte
beginnt am Tag nach dem Verlangen (Tag des Verlangens zählt nicht mit); der Text sagt es nicht (Anwendung). (3) ‚Alle zwei Jahre ab der Rechtskraft‘ ist so gelesen, dass das erste Gutachten zwei Jahre nach der Rechtskraft fällig ist
und jedes weitere zwei Jahre nach dem vorigen; der Wortlaut lässt auch zu, dass ein Gutachten schon mit der Rechtskraft vorliegt (dies ist nur im Antrag nach Abs 1 verlangt); nicht entschieden. (4) Was „angemessen“ ist
(Frist nach Abs 4) und was „unverzüglich“ ist (Abs 2), sind unbestimmte Begriffe und Eingaben beziehungsweise nicht modelliert.

## Nicht modelliert

* § 28a: Die Verwaltungsaufgaben des Bundesministers (Teilnehmerverzeichnis bereitstellen, Leistungen erbringen, Daten protokollieren), das Entgelt (Abs 2; der Betrag ist nicht im Gesetz) und die Kundmachung der Verfügbarkeit (Abs 3).
* § 29: Die sechs Leistungen der Zustelldienste (Abs 1 Z 1 bis 6), die Zusendung für Verantwortliche des öffentlichen Bereichs (Abs 3), die datenschutzrechtliche Stellung und Geheimhaltung (Abs 4 und 5), die
  Barrierefreiheit (Abs 7): Pflichten von Unternehmen und Behörden ohne Rechenregel, der Grad der Erfüllung ist eine Tatsachen- und Wertungsfrage.
* § 30: Die Voraussetzungen der Zulassung (technische und organisatorische Leistungsfähigkeit, Verlässlichkeit), das Gutachten selbst, der Zulassungsbescheid und seine Auflagen (Abs 2), die Liste der Zustelldienste im Internet
  (Abs 3). Von Abs 4 ist nur die Widerrufspflicht modelliert, nicht die Anordnung der Behebung.
* § 31: Der Umfang der Aufsicht (Abs 2 Satz 1 und 2), die Auflagen und Auskunftsrechte; „unverzüglich“ in Abs 2 Satz 3.
* § 37b: Die Leistungen des Anzeigemoduls, die Auftragsverarbeitung (Abs 2), die Protokollierung (Abs 3), die Anbindung der Portale (Abs 4), die Barrierefreiheit (Abs 5), die Verordnungsermächtigung (Abs 6), die Verrechnung (Abs 7;
  der halbe Satz hat keine Rundungsregel im Text, daher nicht gerechnet) und die Kundmachung der Verfügbarkeit (Abs 8).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28a, 29, 30, 31, 37b ZustG (Teilnehmerverzeichnis, Leistungen und Zulassung der Zustelldienste, Aufsicht, Anzeigemodul), VwGH Ro 2023/02/0017 | `gutachten_grenze`, `zweijahresrhythmus_beispiel`, `widerruf_gdw`, `auskunft_grenze`

namespace AustrianLawLean.ZustG.Zustelldienste

open AustrianLawLean.AVG.Fristen

/-! ## Gutachten der Konformitätsbewertungsstelle (§ 30 Abs 1 und 5) -/

/-- § 30 Abs 1 ZustG: Das Gutachten darf bei der Vorlage nicht älter als zwei Monate sein. Rechnung wie nach § 32
    Abs 2 AVG (Anwendung): Es ist noch am Tag aktuell, der zwei Monate nach dem Datum des Gutachtens liegt. -/
def gutachtenAktuell (gutachten vorlage : Datum) : Bool :=
  decide (vorlage.toTag ≤ (plusMonate gutachten 2).toTag)

/-- Beispiel (Grenzen beidseitig): Ein Gutachten vom 15. März 2026 ist am 15. Mai 2026 noch aktuell, am 16. Mai nicht
    mehr; ein Gutachten vom 31. Dezember 2026 gilt mit der Klemmregel bis 28. Februar 2027 (nicht bis 3. März). -/
theorem gutachten_grenze :
    gutachtenAktuell ⟨2026, 3, 15⟩ ⟨2026, 5, 15⟩ = true ∧ gutachtenAktuell ⟨2026, 3, 15⟩ ⟨2026, 5, 16⟩ = false ∧
    gutachtenAktuell ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = true ∧ gutachtenAktuell ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = false := by
  decide

/-- § 30 Abs 5 ZustG: Der Tag, an dem das `n`-te wiederkehrende Gutachten spätestens vorzulegen ist (`n` ab 1),
    wenn der Zulassungsbescheid am Tag `rechtskraft` rechtskräftig wurde (alle zwei Jahre; Annahme 3 im Kopf). -/
def gutachtenFaellig (rechtskraft : Datum) (n : Nat) : Datum := plusJahre rechtskraft (2 * n)

/-- Beispiel: Rechtskraft am 1. Juli 2026: das erste Gutachten wird am 1. Juli 2028, das zweite am 1. Juli 2030
    fällig. Rechtskraft am 29. Februar 2028: das erste am 28. Februar 2030 (Klemmregel). -/
theorem zweijahresrhythmus_beispiel :
    gutachtenFaellig ⟨2026, 7, 1⟩ 1 = ⟨2028, 7, 1⟩ ∧ gutachtenFaellig ⟨2026, 7, 1⟩ 2 = ⟨2030, 7, 1⟩ ∧
    gutachtenFaellig ⟨2028, 2, 29⟩ 1 = ⟨2030, 2, 28⟩ := by
  decide

/-! ## Widerruf der Zulassung (§ 30 Abs 4) -/

/-- § 30 Abs 4 Satz 2 ZustG: Ist nach dem Wegfall einer Zulassungsvoraussetzung (oder dem nachträglichen Hervorkommen
    ihres ursprünglichen Mangels) und der Anordnung der Behebung innerhalb angemessener Frist die Behebung nicht
    möglich oder erfolgt sie nicht innerhalb der gesetzten Frist, ist die Zulassung durch Bescheid zu widerrufen. -/
def widerrufsPflicht (behebungMoeglich behobenInnerhalbFrist : Bool) : Bool :=
  !behebungMoeglich || !behobenInnerhalbFrist

/-- Befund (§ 30 Abs 4): Zu widerrufen ist genau dann, wenn die Behebung nicht möglich ist oder nicht innerhalb der
    Frist erfolgt. -/
theorem widerruf_gdw (m b : Bool) : widerrufsPflicht m b = true ↔ (m = false ∨ b = false) := by
  cases m <;> cases b <;> simp [widerrufsPflicht]

/-- Beispiele (alle Ausgänge): Behebung rechtzeitig: kein Widerruf; nicht rechtzeitig, nicht möglich: Widerruf.
    Wurde der Mangel behoben, ist die Behebung auch möglich gewesen (Eingabe `true`/`true`). -/
theorem widerruf_beispiele :
    widerrufsPflicht true true = false ∧ widerrufsPflicht true false = true ∧
    widerrufsPflicht false false = true ∧ widerrufsPflicht false true = true := by
  decide

/-! ## Auskünfte an die Aufsichtsbehörde (§ 31 Abs 2 Satz 3) -/

/-- § 31 Abs 2 Satz 3 ZustG: Auskünfte sind unverzüglich, spätestens jedoch binnen zwei Wochen zu erteilen: Die Frist
    endet am 14. Tag nach dem Verlangen (Anwendung: Tag des Verlangens zählt nicht mit). „Unverzüglich“ ist nicht
    modelliert. -/
def auskunftSpaetestensRechtzeitig (verlangt erteilt : Tag) : Bool := decide (erteilt ≤ verlangt + 14)

/-- Beispiel (Grenzen beidseitig): Auskunft verlangt am Montag 7. Dezember 2026: bis Montag 21. Dezember 2026 rechtzeitig,
    am 22. Dezember verspätet. -/
theorem auskunft_grenze :
    auskunftSpaetestensRechtzeitig (tagNr 2026 12 7) (tagNr 2026 12 21) = true ∧
    auskunftSpaetestensRechtzeitig (tagNr 2026 12 7) (tagNr 2026 12 22) = false := by
  decide

end AustrianLawLean.ZustG.Zustelldienste
