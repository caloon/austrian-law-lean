import AustrianLawLean.ZustG.Zustellung

/-!
# Zustellung durch öffentliche Bekanntmachung: an welchem Tag gilt das Dokument als zugestellt? (§ 25 Abs 1 ZustG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026, CC BY 4.0. Zustellgesetz (ZustG, BGBl. Nr. 200/1982, Gesetzesnummer `10005522`): § 8 (`NOR12060669`), § 24 (`NOR40096038`), § 25 (`NOR40148261`); AVG § 32 (`NOR12063019`); VwGVG § 7 (`NOR40235305`).

Zitate:
* **§ 25 Abs 1 ZustG:** „Zustellungen an Personen, deren Abgabestelle unbekannt ist, oder an eine Mehrheit von Personen, die der Behörde nicht bekannt sind, können, wenn es sich nicht um ein Strafverfahren handelt, kein
  Zustellungsbevollmächtigter bestellt ist und nicht gemäß § 8 vorzugehen ist, durch Kundmachung an der Amtstafel, daß ein zuzustellendes Dokument bei der Behörde liegt, vorgenommen werden. Findet sich der Empfänger zur Empfangnahme
  des Dokuments (§ 24) nicht ein, so gilt, wenn gesetzlich nicht anderes bestimmt ist, die Zustellung als bewirkt, wenn seit der Kundmachung an der Amtstafel der Behörde zwei Wochen verstrichen sind.“
* **§ 25 Abs 2 ZustG:** „Die Behörde kann die öffentliche Bekanntmachung in anderer geeigneter Weise ergänzen.“
* **§ 32 Abs 2 AVG:** „Nach Wochen, Monaten oder Jahren bestimmte Fristen enden mit dem Ablauf desjenigen Tages der letzten Woche oder des letzten Monats, der durch seine Benennung oder Zahl dem Tag entspricht, an dem die Frist begonnen
  hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "ZustG §25" --gericht Vwgh` (56 Treffer, die ersten 50 gesehen, die Rechtssätze gelesen) und `--gericht Justiz` (4 Treffer), dazu die Volltextsuche ‚Amtstafel verstrichen‘, ‚Kundmachung an der Amtstafel
zwei Wochen‘ (beide beim VwGH, 2 und 5 Treffer, gelesen) und „öffentliche Bekanntmachung Amtstafel Ablauf“ (VwGH und OGH, kein Treffer). **Zu der Frage, an welchem Tag die Zustellung nach Ablauf der zwei Wochen gilt, fand sich keine
Entscheidung.** Die Rechtssätze betreffen die Voraussetzungen:
* **VwGH Ra 2025/17/0015** (27. 3. 2026; Stammrechtssätze 2003/11/0056, 2001/05/0295 und 2006/19/0322): Die öffentliche Bekanntmachung ist ein Ausnahmefall und „ultima ratio“; sie setzt voraus, dass die Behörde die ihr zu Gebote stehenden Mittel
  zur Ermittlung der Abgabestelle und die zumutbaren amtswegigen Ermittlungen ausgeschöpft hat (`ermittlungenAusgeschoepft`), und ist wegen der Subsidiarität zu § 8 ZustG nicht anzuwenden, wenn ein Fall des § 8 vorliegt (`fall8`).
* **VwGH 2000/03/0259** (11. 7. 2001): Die Zustellung durch öffentliche Bekanntmachung ist eine besondere Form, die nicht Teil einer Zustellung nach § 23 ZustG sein oder sie ersetzen kann; dort war ein Anschlag, der auf § 25 verwies, ohne
  zulässige Anordnung nach § 25 keine wirksame Zustellung.
* **VwGH 2000/03/0093** (15. 11. 2000): § 17 Abs 3 VStG hebt die Einschränkung für Strafverfahren für den dort geregelten Fall auf (`strafverfahren` ist im Modell deshalb nur eine Voraussetzung, soweit kein Sondergesetz es anders sagt).
Zur Frage dieses Moduls sagt keiner dieser Rechtssätze etwas. Zum Vergleich (kein Beleg für § 25 ZustG): VwGH 698/71 (6. 3. 1973) liest eine Landesnorm, die eine Verordnung „während der Dauer von zwei Wochen“ an der Amtstafel kundmachen lässt, so, dass die
Verordnung „erst mit Ablauf des letzten Tages ihrer Kundmachung“ in Kraft tritt; das ist eine andere Norm mit anderem Wortlaut.

## Lesarten: Tag des Fristendes oder Tag danach?

Der Wortlaut sagt nicht „am vierzehnten Tag“ und nicht „am Tag nach“, sondern „wenn seit der Kundmachung … zwei Wochen verstrichen sind“. Eine nach Wochen bestimmte Frist endet nach § 32 Abs 2 AVG mit dem Ablauf des Tages, der durch seine
Benennung dem Tag der Kundmachung entspricht, also am gleichen Wochentag zwei Wochen später (`zwei_wochen_gleicher_wochentag`; ein Montag bei Kundmachung am Montag). Ob das ZustG das AVG hier zum Vorbild hat, sagt es nicht (§ 1 ZustG: Gerichte und
Verwaltungsbehörden; für andere Verfahren wäre ihre Fristregel zu prüfen, nicht geprüft). Zwei Möglichkeiten (`Zeitpunkt`):
* **`amFristende`:** Die Zustellung gilt am Tag des Fristendes (Kundmachungstag plus 14 Tage) als bewirkt. Dafür spricht, dass die zwei Wochen mit dem Ablauf dieses Tages „verstrichen“ sind und die Zustellung mit diesem Ablauf eintritt.
* **`amTagDanach`:** Die Zustellung gilt erst am Tag nach dem Fristende (Kundmachungstag plus 15 Tage) als bewirkt. Dafür spricht, dass die zwei Wochen erst nach dem Ende des Fristendtags verstrichen sind, die Wirkung also im Tagesraster am folgenden Tag liegt.
Beide sind Lesarten des Modells, keine Entscheidung. Die Plattform Offenes Recht hat dieselbe Frage unabhängig als Mehrdeutigkeit gemeldet (https://offenesrecht.at/#/code/befund/8). Die Prüfung hier: Der Wortlaut bestimmt den Tag nicht, die
Rechtsprechung im RIS auch nicht, und der Unterschied hat Folgen für alle Fristen, die an die Zustellung anknüpfen, etwa die Beschwerdefrist (`folgefrist_verschieden`).

## Befunde

* **Mehrdeutigkeit (`lesarten_weichen_ab`, `beispiel_lesarten`):** Die Lesarten gehen in jedem Fall verschieden aus, und zwar immer um genau einen Tag (anders als bei der Zustellfiktion des § 10 ZustG, `ZustG.Uebersendung`, wo sie an Werktagen übereinstimmen).
  Kundmachung am Montag, 7. 12. 2026: `amFristende` ergibt Montag, 21. 12. 2026, `amTagDanach` Dienstag, 22. 12. 2026.
* **Folgen für die Beschwerdefrist (`folgefrist_verschieden`, `folgefrist_gleich_am_wochenende`):** Die Beschwerdefrist von vier Wochen nach der Zustellung (§ 7 Abs 4 VwGVG, hier als `AVG.Fristen.fristEndeWochen` gerechnet) endet bei Kundmachung am Montag, 7. 12. 2026
  nach `amFristende` am Montag, 18. 1. 2027, nach `amTagDanach` am Dienstag, 19. 1. 2027. Fällt die Zustellung auf ein Wochenende (Kundmachung am Samstag, 5. 12. 2026), enden beide Fristen nach der Verschiebung nach § 33 Abs 2 AVG am Montag, 18. 1. 2027:
  Dann ist die Wahl der Lesart ohne Folge für die Frist. Dass die Zustellung an einem Samstag oder Sonntag gilt, ist kein Hindernis (§ 33 Abs 1 AVG: Samstage, Sonntage und Feiertage hindern den Lauf nicht).
* **Voraussetzungen (`zulaessig_gdw`, `strafverfahren_nie`, `bevollmaechtigter_nie`):** Im Modell greift die Zustellfiktion nur, wenn die Abgabestelle oder die Personen unbekannt sind, die Behörde die zumutbaren Ermittlungen ausgeschöpft hat, es kein
  Strafverfahren und keinen Zustellungsbevollmächtigten gibt, nicht nach § 8 ZustG vorzugehen ist und der Empfänger sich nicht einfindet. Andernfalls gilt das Dokument durch öffentliche Bekanntmachung nicht als zugestellt (`nichtZugestellt` heißt: diese Zustellung greift
  nicht).
* **Der Tag der Kundmachung zählt nicht mit (Annahme):** Die zwei Wochen beginnen am Tag nach der Kundmachung zu laufen (wie bei § 32 Abs 1 AVG), also bei Anschlag am Montag am Dienstag; das ist die Lesart des Modells für beide Zeitpunkte (Anwendung).

**Annahmen:** Der Tag der Kundmachung ist ein Parameter (Tag des Anschlags an der Amtstafel; die Dauer des Anschlags und seine Abnahme sind nicht modelliert). Die Verschiebung der Zustellfiktion bei Samstag, Sonntag oder Feiertag, die bei § 10 ZustG
offen ist (`ZustG.Uebersendung`), wird hier nicht gerechnet. Die Einschränkung „wenn gesetzlich nicht anderes bestimmt ist“ (Satz 2) heißt: Es gibt keine Sondernorm (zum Beispiel § 17 Abs 3 VStG); sie ist ein Parameter.

## Nicht modelliert

* Die Ermittlungen der Behörde selbst und was „zumutbar“ ist (Parameter `ermittlungenAusgeschoepft`), die Ergänzung der Bekanntmachung (Abs 2), das Erscheinen des Empfängers zur Empfangnahme (§ 24; dann gilt das Dokument mit der Ausfolgung als zugestellt), Anschlag an
  der Amtstafel im Einzelnen, Landesrecht mit eigenen Regeln der Kundmachung.
* Heilung von Zustellmängeln (§ 7 ZustG), Rechtsmittelfristen im Einzelnen (nur die vierwöchige Beschwerdefrist als Beispiel).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 25 Abs 1 ZustG (Kundmachung an der Amtstafel), § 8, § 24 ZustG | `zulaessig_gdw`, `strafverfahren_nie`, `lesarten_weichen_ab`, `jede_voraussetzung_wirkt`, `folgefrist_verschieden`

namespace AustrianLawLean.ZustG.OeffentlicheBekanntmachung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.ZustG.Zustellung (Zustellung)

/-! ## Wann die öffentliche Bekanntmachung zulässig ist (§ 25 Abs 1 Satz 1) -/

/-- Die Lage der Behörde bei der öffentlichen Bekanntmachung. Keine Voreinstellungen. -/
structure Lage where
  /-- Die Abgabestelle der Person ist unbekannt, oder es handelt sich um eine Mehrheit der Behörde nicht bekannter Personen (Satz 1). -/
  abgabestelleOderPersonenUnbekannt : Bool
  /-- Die Behörde hat die ihr zu Gebote stehenden und zumutbaren amtswegigen Ermittlungen ausgeschöpft (Rechtsprechung: „ultima ratio“, VwGH Ra 2025/17/0015). -/
  ermittlungenAusgeschoepft : Bool
  /-- Es handelt sich um ein Strafverfahren (Satz 1: dann nicht, soweit nichts anderes bestimmt ist). -/
  strafverfahren : Bool
  /-- Es ist ein Zustellungsbevollmächtigter bestellt (Satz 1). -/
  bevollmaechtigter : Bool
  /-- Es ist nach § 8 ZustG vorzugehen (Änderung der Abgabestelle nicht mitgeteilt; Satz 1 und Rechtsprechung zur Subsidiarität). -/
  fall8 : Bool
  /-- Der Empfänger findet sich zur Empfangnahme des Dokuments (§ 24) ein (Satz 2). -/
  empfaengerFindetSichEin : Bool
  deriving DecidableEq, Repr

/-- § 25 Abs 1 Satz 1 und 2: Die Zustellfiktion greift nur, wenn die öffentliche Bekanntmachung zulässig war und der Empfänger sich nicht eingefunden hat. -/
def zulaessig (l : Lage) : Bool :=
  l.abgabestelleOderPersonenUnbekannt && l.ermittlungenAusgeschoepft && !l.strafverfahren && !l.bevollmaechtigter && !l.fall8 &&
    !l.empfaengerFindetSichEin

/-- *Ausgewiesen:* Zulässig genau dann, wenn alle Voraussetzungen vorliegen (Entfaltung der Definition). -/
theorem zulaessig_gdw (l : Lage) :
    zulaessig l = true ↔
      (l.abgabestelleOderPersonenUnbekannt = true ∧ l.ermittlungenAusgeschoepft = true ∧ l.strafverfahren = false ∧
        l.bevollmaechtigter = false ∧ l.fall8 = false ∧ l.empfaengerFindetSichEin = false) := by
  simp only [zulaessig, Bool.and_eq_true, Bool.not_eq_true']
  constructor
  · rintro ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩
    exact ⟨h1, h2, h3, h4, h5, h6⟩
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩
    exact ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩

/-- **Befund (Strafverfahren):** In einem Strafverfahren greift die Zustellfiktion nie (soweit keine Sondernorm es anders bestimmt, Parameter). -/
theorem strafverfahren_nie (l : Lage) (h : l.strafverfahren = true) : zulaessig l = false := by
  simp [zulaessig, h]

/-- **Befund (Zustellungsbevollmächtigter):** Ist ein Zustellungsbevollmächtigter bestellt, greift die Zustellfiktion nie. -/
theorem bevollmaechtigter_nie (l : Lage) (h : l.bevollmaechtigter = true) : zulaessig l = false := by
  simp [zulaessig, h]

/-! ## Wann das Dokument als zugestellt gilt (§ 25 Abs 1 Satz 2): zwei Lesarten -/

/-- Die Lesarten zu „wenn seit der Kundmachung an der Amtstafel der Behörde zwei Wochen verstrichen sind“ (siehe Dateikopf). -/
inductive Zeitpunkt where
  /-- Die Zustellung gilt am Tag des Fristendes (Kundmachung plus 14 Tage) als bewirkt. -/
  | amFristende
  /-- Die Zustellung gilt am Tag nach dem Fristende (Kundmachung plus 15 Tage) als bewirkt. -/
  | amTagDanach
  deriving DecidableEq, Repr

/-- § 25 Abs 1 Satz 2 ZustG: Der Tag, an dem das Dokument als zugestellt gilt, wenn am Tag `kundmachung` an der Amtstafel kundgemacht wurde, je nach Lesart. -/
def zugestelltAm (z : Zeitpunkt) (kundmachung : Tag) : Tag :=
  match z with
  | .amFristende => kundmachung + 14
  | .amTagDanach => kundmachung + 15

/-- § 25 Abs 1: Die Zustellung durch öffentliche Bekanntmachung. -/
def zustellung (z : Zeitpunkt) (l : Lage) (kundmachung : Tag) : Zustellung :=
  if zulaessig l then .zugestellt (zugestelltAm z kundmachung) else .nichtZugestellt

/-- Zwei Wochen nach der Kundmachung ist derselbe Wochentag. -/
theorem zwei_wochen_gleicher_wochentag (k : Tag) : wtNr (k + 14) = wtNr k := by
  unfold wtNr
  omega

/-- **Befund (Mehrdeutigkeit):** Die Lesarten gehen für jeden Kundmachungstag verschieden aus, und zwar um genau einen Tag. -/
theorem lesarten_weichen_ab (k : Tag) :
    zugestelltAm .amFristende k ≠ zugestelltAm .amTagDanach k ∧ zugestelltAm .amFristende k + 1 = zugestelltAm .amTagDanach k := by
  refine ⟨?_, rfl⟩
  intro h
  exact absurd (Nat.add_left_cancel h) (by decide)

/-- Beispiel: eine zulässige öffentliche Bekanntmachung (Abgabestelle unbekannt, ausgeschöpfte Ermittlungen, kein Strafverfahren, kein Bevollmächtigter, nicht § 8, Empfänger erscheint nicht). -/
def beispielLage : Lage :=
  { abgabestelleOderPersonenUnbekannt := true, ermittlungenAusgeschoepft := true, strafverfahren := false,
    bevollmaechtigter := false, fall8 := false, empfaengerFindetSichEin := false }

/-- **Befund (Beispiel):** Kundmachung am Montag, 7. Dezember 2026: `amFristende` ergibt Montag, 21. Dezember, `amTagDanach` Dienstag, 22. Dezember 2026 (beide Tage keine Feiertage); mit den Beispielwochentagen. -/
theorem beispiel_lesarten :
    zustellung .amFristende beispielLage (tagNr 2026 12 7) = .zugestellt (tagNr 2026 12 21) ∧
    zustellung .amTagDanach beispielLage (tagNr 2026 12 7) = .zugestellt (tagNr 2026 12 22) ∧
    wtNr (tagNr 2026 12 7) = 0 ∧ wtNr (tagNr 2026 12 21) = 0 ∧ wtNr (tagNr 2026 12 22) = 1 := by
  decide

/-- **Befund (Nicht-Leerheit der Voraussetzungen):** Fehlt je eine Voraussetzung, gilt das Dokument durch öffentliche Bekanntmachung nicht als zugestellt. -/
theorem jede_voraussetzung_wirkt :
    zustellung .amFristende { beispielLage with abgabestelleOderPersonenUnbekannt := false } (tagNr 2026 12 7) = .nichtZugestellt ∧
    zustellung .amFristende { beispielLage with ermittlungenAusgeschoepft := false } (tagNr 2026 12 7) = .nichtZugestellt ∧
    zustellung .amFristende { beispielLage with strafverfahren := true } (tagNr 2026 12 7) = .nichtZugestellt ∧
    zustellung .amFristende { beispielLage with bevollmaechtigter := true } (tagNr 2026 12 7) = .nichtZugestellt ∧
    zustellung .amFristende { beispielLage with fall8 := true } (tagNr 2026 12 7) = .nichtZugestellt ∧
    zustellung .amFristende { beispielLage with empfaengerFindetSichEin := true } (tagNr 2026 12 7) = .nichtZugestellt := by
  decide

/-! ## Folgen für eine anknüpfende Frist -/

/-- Ende einer nach vier Wochen bestimmten Frist (etwa der Beschwerdefrist, § 7 Abs 4 VwGVG), die mit der Zustellung am Tag `t` beginnt; Anwendung von § 32 Abs 2 und § 33 Abs 2 AVG (`fristEndeWochen`). -/
def beschwerdefristEnde (k : Kalender) (t : Tag) : Tag := fristEndeWochen k t 4

/-- **Befund (Folgefrist, verschieden):** Kundmachung am Montag, 7. Dezember 2026: Die Beschwerdefrist endet nach `amFristende` am Montag, 18. Jänner 2027, nach `amTagDanach` am Dienstag, 19. Jänner 2027. -/
theorem folgefrist_verschieden :
    beschwerdefristEnde kalender2026 (zugestelltAm .amFristende (tagNr 2026 12 7)) = tagNr 2027 1 18 ∧
    beschwerdefristEnde kalender2026 (zugestelltAm .amTagDanach (tagNr 2026 12 7)) = tagNr 2027 1 19 := by
  decide

/-- **Befund (Folgefrist, gleich am Wochenende):** Kundmachung am Samstag, 5. Dezember 2026: Die Zustellung gilt am Samstag, 19. Dezember, oder am Sonntag, 20. Dezember 2026; die Beschwerdefrist endet in beiden Fällen nach der Verschiebung am Montag, 18. Jänner 2027. -/
theorem folgefrist_gleich_am_wochenende :
    beschwerdefristEnde kalender2026 (zugestelltAm .amFristende (tagNr 2026 12 5)) = tagNr 2027 1 18 ∧
    beschwerdefristEnde kalender2026 (zugestelltAm .amTagDanach (tagNr 2026 12 5)) = tagNr 2027 1 18 := by
  decide

end AustrianLawLean.ZustG.OeffentlicheBekanntmachung
