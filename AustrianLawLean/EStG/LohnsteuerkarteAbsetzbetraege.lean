import AustrianLawLean.EStG.LohnsteuerkarteGemeinde

/-!
# Lohnsteuerkarte: Steuerabsetzbeträge und ihre Änderung (§§ 57, 58 und 59 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 57 (`NOR12056912`), § 58 (`NOR12051435`), § 59 (`NOR12051436`).

Die Absetzbeträge in Schilling (allgemeiner Steuerabsetzbetrag, Alleinverdiener-, Alleinerzieher-, Arbeitnehmer-,
Verkehrs- und Pensionistenabsetzbetrag), die Voraussetzungen des Alleinverdiener- und des Alleinerzieherabsetzbetrags,
ihre nachträgliche Bescheinigung und Berichtigung (§ 58) und der Wirksamkeitsbeginn (§ 59). Die Zuständigkeit der Gemeinde und
das Verfahren der Karte stehen in `LohnsteuerkarteGemeinde`; die heutigen Absetzbeträge des § 33 stehen in `Absetzbetraege`.
Die Pakete 1 und 2 (§ 33, § 106) liegen in anderen Worktrees und werden nur genannt.

**Geltungszeitraum.** Nach § 127 Abs 1 EStG 1988 (Wortlaut im Kopf von `LohnsteuerkarteGemeinde`) ist § 57 bis § 59 für Lohnzahlungszeiträume, die nach dem 31. Dezember 1993 enden, nicht mehr anzuwenden; die RIS-Dokumente tragen dazu den Hinweis „Ende des Bezugszeitraums: bis 31.12.1993“.
§ 58 trägt zusätzlich „Bezugszeitraum: Abs. 1 und 2 ab 1.1.1993 (Veranlagungsjahr 1993)“, § 59 „Bezugszeitraum: Abs. 1 ab 1.1.1993 (Veranlagungsjahr 1993)“. Das Prädikat steht in `LohnsteuerkarteGemeinde.anwendbar`;
**die Rechenregeln dieses Moduls prüfen es nicht**, sie beschreiben das Recht des Zeitraums bis 1993 in Schilling, nicht den heutigen § 33.

**Benannte Wortlautfragen.** (1) § 57 Abs 4 Satz 2 verweist für den Werbungskostenpauschbetrag auf „§ 62 Abs. 1“; der geltende § 62 hat keine Absatzgliederung (der Pauschbetrag steht dort in Z 1). Das Modell liest den Verweis als § 62 Z 1 (`werbungskostenPauschbetragSteht`).
(2) § 57 Abs 5 verweist auf „§ 33 Abs. 8“; das gehört zu Paket 2 und ist nur als Verweis zitiert, nicht modelliert (siehe Abschnitt „Nicht modelliert“). Beides ist im Kopf benannt, nicht als Fehler gemeldet.

Zitate:
* **§ 57 EStG 1988:**
  * § 57 Abs 1: „Ein allgemeiner Steuerabsetzbetrag von 5 000 S jährlich steht jedem Arbeitnehmer zu.“
  * § 57 Abs 2 Satz 1: „Zur Abgeltung gesetzlicher Unterhaltsverpflichtungen stehen nachfolgende Absetzbeträge zu:“
  * § 57 Abs 2 Z 1 Satz 1: „Einem Alleinverdiener steht ein Alleinverdienerabsetzbetrag von 5 000 S jährlich zu.“
  * § 57 Abs 2 Z 1 Satz 2: „Alleinverdiener ist ein Steuerpflichtiger, der mehr als sechs Monate im Kalenderjahr verheiratet ist und von seinem unbeschränkt steuerpflichtigen Ehegatten nicht dauernd getrennt lebt.“
  * § 57 Abs 2 Z 1 Satz 3: „Alleinverdiener ist auch ein Steuerpflichtiger mit mindestens einem Kind (§ 106 Abs. 1), der mehr als sechs Monate mit einer unbeschränkt steuerpflichtigen Person in einer anderen Partnerschaft lebt.“
  * § 57 Abs 2 Z 1 Satz 4: „Voraussetzung ist, daß der (Ehe)Partner (§ 106 Abs. 3) bei mindestens einem Kind (§ 106 Abs. 1) Einkünfte von höchstens 40 000 S jährlich, sonst Einkünfte von höchstens 20 000 S jährlich erzielt.“
  * § 57 Abs 2 Z 1 Satz 5: „Die nach § 3 Abs. 1 Z 10 und 11 und auf Grund zwischenstaatlicher Vereinbarungen steuerfreien Einkünfte sind in diese Grenzen mit einzubeziehen.“
  * § 57 Abs 2 Z 1 Satz 6: „Andere steuerfreie Einkünfte sind nicht zu berücksichtigen.“
  * § 57 Abs 2 Z 2 Satz 1: „Einem Alleinerzieher steht ein Alleinerzieherabsetzbetrag von 5 000 S jährlich zu.“
  * § 57 Abs 2 Z 2 Satz 2: „Alleinerzieher ist ein Steuerpflichtiger, der mit mindestens einem Kind (§ 106 Abs. 1) mehr als sechs Monate im Kalenderjahr nicht in einer Gemeinschaft mit einem (Ehe)Partner lebt.“
  * § 57 Abs 3: „Ein Arbeitnehmerabsetzbetrag von 1 500 S jährlich sowie ein Verkehrsabsetzbetrag von 4 000 S jährlich stehen dem Arbeitnehmer zu, wenn er lohnsteuerpflichtige Einkünfte aus einem bestehenden Dienstverhältnis bezieht.“
  * § 57 Abs 4 Satz 1: „Ein Pensionistenabsetzbetrag von 5 500 S jährlich steht dem Steuerpflichtigen zu, wenn er Bezüge oder Vorteile im Sinne des § 25 Abs. 1 Z 1 oder 2 für frühere Dienstverhältnisse, Pensionen und gleichartige Bezüge im Sinne des § 25 Abs. 1 Z 3 oder Ruhe(Versorgungs)bezüge im Sinne des § 25 Abs. 1 Z 4 bezieht.“
  * § 57 Abs 4 Satz 2: „Bei Einkünften, die den Anspruch auf den Pensionistenabsetzbetrag begründen, steht der Werbungskostenpauschbetrag nach § 62 Abs. 1 nicht zu.“
  * § 57 Abs 5: „§ 33 Abs. 8 ist anzuwenden.“
  * § 57 Abs 6: „Für die Bescheinigung des Alleinverdienerabsetzbetrages oder des Alleinerzieherabsetzbetrages sind bei Ausschreibung der Lohnsteuerkarte (§ 49) grundsätzlich die Verhältnisse am Stichtag der Personenstandsaufnahme vor Beginn des Kalenderjahres maßgebend, ab dem die Lohnsteuerkarte zu gelten hat.“
* **§ 58 EStG 1988:**
  * § 58 Abs 1 Satz 1: „Ist auf der Lohnsteuerkarte weder der Alleinverdienerabsetzbetrag noch der Alleinerzieherabsetzbetrag eingetragen, liegen aber die Voraussetzungen des § 57 Abs. 2 vor, so ist der Absetzbetrag auf der Lohnsteuerkarte zu bescheinigen.“
  * § 58 Abs 1 Satz 2: „Dieser Antrag kann nach dem Stichtag der Personenstandsaufnahme beim Wohnsitzfinanzamt oder einem anderen sich aus § 57 Abs. 4 der Bundesabgabenordnung ergebenden Finanzamt gestellt werden.“
  * § 58 Abs 2: „Der Arbeitnehmer ist verpflichtet, die Berichtigung der Eintragungen auf der Lohnsteuerkarte zu beantragen, wenn der Alleinverdienerabsetzbetrag oder der Alleinerzieherabsetzbetrag eingetragen ist, die Voraussetzungen für die Gewährung beider Absetzbeträge aber weggefallen sind.“
  * § 58 Abs 3 Satz 1: „Der Arbeitnehmer hat den entsprechenden Antrag gemäß Abs. 2 innerhalb eines Monats nach dem Eintritt des Ereignisses bei seinem Wohnsitzfinanzamt oder einem anderen sich aus § 57 Abs. 4 Bundesabgabenordnung ergebenden Finanzamt zu stellen.“
  * § 58 Abs 3 Satz 2: „Kommt der Arbeitnehmer seiner Verpflichtung nicht nach, so ist die Berichtigung der Lohnsteuerkarte von Amts wegen vorzunehmen.“
  * § 58 Abs 4: „Verlegt der Arbeitnehmer nach der Ausschreibung der Lohnsteuerkarte seinen Wohnsitz, so hat das Wohnsitzfinanzamt die in den Abs. 1 bis 3 vorgesehenen Änderungen oder Ergänzungen vorzunehmen.“
* **§ 59 EStG 1988:**
  * § 59 Abs 1 Satz 1: „Der Alleinverdienerabsetzbetrag oder der Alleinerzieherabsetzbetrag kann nur für ein gesamtes Kalenderjahr bescheinigt werden.“
  * § 59 Abs 1 Satz 2: „Er darf rückwirkend nur für das laufende Kalenderjahr eingetragen werden.“
  * § 59 Abs 1 Satz 3: „Liegen die Voraussetzungen für den Alleinverdienerabsetzbetrag oder für den Alleinerzieherabsetzbetrag für ein Kalenderjahr voraussichtlich vor, so ist er mit Beginn dieses Kalenderjahres zu bescheinigen.“
  * § 59 Abs 1 Satz 4: „Der Absetzbetrag ist mit Beginn des Kalenderjahres zu streichen, wenn er für dieses Kalenderjahr voraussichtlich nicht zusteht, andernfalls ist er mit Beginn des folgenden Kalenderjahres zu streichen.“
  * § 59 Abs 2: „Hat die Änderung oder die Ergänzung der Lohnsteuerkarte durch Eintragung eines zurückliegenden Zeitpunktes rückwirkende Kraft (Abs. 1), so ist, abgesehen von den Fällen einer Veranlagung, im Zuge der Durchführung eines Jahresausgleichs (§ 72) die zuviel einbehaltene Lohnsteuer zu erstatten, die zu wenig einbehaltene Lohnsteuer nachzufordern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 57, 58, 59 je „EStG 1988 §<Nr>“: 0 Treffer (heißt nur: unter
dieser Zitierung ist im RIS Justiz nichts verzeichnet). VwGH und VfGH: nicht abgefragt. Der Text nennt selbst die Aufhebung von
§ 57 Abs 2 Z 3 lit a und b durch den VfGH (BGBl. I Nr. 128/1997 und BGBl. I Nr. 31/1998); die Entscheidungen wurden nicht abgefragt.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung gefunden).

## Befunde

* **Mehr als sechs Monate heißt sieben (`alleinverdiener`, `alleinerzieher`):** Genau sechs Monate genügen nicht, sieben
  ganze Monate schon (Annahme: Monate sind ganze Monate).
* **Die Einkunftsgrenzen sind Obergrenzen mit Gleichheit (`partnerEinkuenfteOk`):** 40 000 S bei mindestens einem Kind, sonst
  20 000 S, jeweils „höchstens“, also einschließlich der Grenze. Steuerfreie Einkünfte nach § 3 Abs 1 Z 10 und 11 und aus
  zwischenstaatlichen Vereinbarungen zählen mit, andere nicht (`andere_steuerfreie_unerheblich`).
* **Beide Absetzbeträge in einem Jahr?** Der Text schließt nicht aus, dass die Bedingungen von Alleinverdiener und Alleinerzieher
  gleichzeitig erfüllt sind; `Bescheinigung` führt beide Felder getrennt, ohne eine Rangfolge zu erfinden.
* **Berichtigungspflicht nur bei Wegfall beider (`berichtigungspflicht`):** § 58 Abs 2 spricht vom Wegfall der Voraussetzungen „beider
  Absetzbeträge“; fällt nur eine Voraussetzung weg, entsteht aus dem Satz keine Pflicht (das Modell liest den Wortlaut so, die
  andere Lesart, jeder eingetragene Absetzbetrag für sich, ist nicht modelliert).
* **Welches Wohnsitzfinanzamt nach einer Verlegung (`zustaendigesFinanzamt`)?** § 58 Abs 4 sagt nur „das Wohnsitzfinanzamt“. Beide
  Lesarten (neues, bisheriges) sind als Parameter ausgeführt; der Satz `lesarten_verschieden` zeigt den Unterschied.
* **Verweis auf § 62 Abs 1 (`werbungskostenPauschbetragSteht`):** § 57 Abs 4 Satz 2 nennt „§ 62 Abs. 1“; der geltende § 62 hat keine
  Absatzgliederung (Satz 1 und Z 1 bis 11, der Pauschbetrag steht in Z 1). Das Modell gibt den Wortlaut wieder und zeigt auf die
  Bestimmung, ohne den Verweis zu deuten.

**Annahmen:** Beträge in ganzen Schilling. Monate sind ganze Monate. „Kind“ und „(Ehe)Partner“ (§ 106 Abs 1 und 3, Paket 2) sind als
Anzahl bzw. Tatsachen eingegeben. Frist von einem Monat nach § 58 Abs 3: Ende nach dem Kalender mit Klemmregel
(`Datum.plusMonate`, wie § 108 Abs 2 BAO, der nicht gelesen wurde).

## Nicht modelliert

* @nicht-modelliert p57/abs2/z3/lita: Aufgehoben durch den VfGH (Anmerkung im RIS-Text), kein Normtext mehr.
* @nicht-modelliert p57/abs2/z3/litb: Aufgehoben durch den VfGH (Anmerkung im RIS-Text), kein Normtext mehr.
* @nicht-modelliert p57/abs5: Verweisvorschrift („§ 33 Abs. 8 ist anzuwenden“) auf eine Bestimmung des Pakets 2; keine eigene Regel.
* @nicht-modelliert p58/abs1/satz2: Klarstellung, dass der Antrag nach dem Stichtag beim Wohnsitzfinanzamt oder einem Finanzamt nach § 57 Abs 4 BAO gestellt werden kann; ohne Frist, Betrag oder Ausnahme (Zuständigkeit nach Wohnsitzverlegung: `zustaendigesFinanzamt`).

## Mutationstest

`tools/mutiere.py`: 139 Mutanten, 123 gültig, 121 getötet. Überlebende (2), äquivalent: allgemeiner, Alleinverdiener- und Alleinerzieherabsetzbetrag betragen alle 5 000 S, das Vertauschen der Konstanten ändert kein Ergebnis (der Text nennt sie getrennt, deshalb sind sie getrennt geführt).
Sätze ohne brechenden Mutanten: `andere_steuerfreie_unerheblich` (Eigenschaft durch `rfl`; kein Mutator fügt das Feld ein), `nachtraeglich_beispiele` und `lesarten_verschieden` (die geprüften Definitionen `nachtraeglichZuBescheinigen` und `zustaendigesFinanzamt` haben keinen
gültigen Mutanten: jede Änderung ergibt einen Typfehler, die Beispiele bleiben als Rechenprobe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57 bis 59 EStG 1988 (Absetzbeträge auf der Lohnsteuerkarte, bis 1993) | `ausgleich_gleicht_aus`, `partnerschaft_beispiele`

namespace AustrianLawLean.EStG.LohnsteuerkarteAbsetzbetraege

open AustrianLawLean.Grundlagen
open AustrianLawLean.EStG.LohnsteuerkarteGemeinde (Absetzbetragsart)

/-! ## § 57: Die Absetzbeträge -/

/-- Allgemeiner Steuerabsetzbetrag in Schilling jährlich (§ 57 Abs 1). -/
def allgemeinerAbsetzbetragS : Nat := 5000

/-- § 57 Abs 1: Ein allgemeiner Steuerabsetzbetrag von 5 000 S jährlich steht jedem Arbeitnehmer zu. Für Nicht-Arbeitnehmer sagt
    der Satz nichts (`none`).
    @key p57/abs1 -/
def allgemeinerAbsetzbetrag (istArbeitnehmer : Bool) : Option Nat :=
  if istArbeitnehmer then some allgemeinerAbsetzbetragS else none

/-- Die Verhältnisse im Kalenderjahr, von denen Alleinverdiener- und Alleinerzieherabsetzbetrag abhängen. -/
structure Verhaeltnisse where
  /-- Ganze Monate im Kalenderjahr, in denen der Steuerpflichtige verheiratet ist (Z 1 Satz 2). -/
  monateVerheiratet : Nat
  /-- Der Ehegatte ist unbeschränkt steuerpflichtig (Z 1 Satz 2). -/
  ehegatteUnbeschraenktSteuerpflichtig : Bool
  /-- Der Steuerpflichtige lebt vom Ehegatten dauernd getrennt (Z 1 Satz 2). -/
  dauerndGetrennt : Bool
  /-- Zahl der Kinder im Sinne des § 106 Abs 1 (Paket 2). -/
  kinder : Nat
  /-- Ganze Monate im Kalenderjahr, in denen der Steuerpflichtige mit einer unbeschränkt steuerpflichtigen Person in einer anderen
      Partnerschaft lebt (Z 1 Satz 3). -/
  monateAnderePartnerschaft : Nat
  /-- Die Person der anderen Partnerschaft ist unbeschränkt steuerpflichtig (Z 1 Satz 3). -/
  partnerUnbeschraenktSteuerpflichtig : Bool
  /-- Einkünfte des (Ehe)Partners im Kalenderjahr in Schilling (Z 1 Satz 4). -/
  partnerEinkuenfteS : Nat
  /-- Davon unabhängig die steuerfreien Einkünfte des (Ehe)Partners nach § 3 Abs 1 Z 10 und 11 und auf Grund zwischenstaatlicher
      Vereinbarungen in Schilling (Z 1 Satz 5). -/
  partnerSteuerfreiNachZ10Z11UndAbkommenS : Nat
  /-- Andere steuerfreie Einkünfte des (Ehe)Partners in Schilling (Z 1 Satz 6: nicht zu berücksichtigen). -/
  andereSteuerfreieEinkuenfteS : Nat
  /-- Ganze Monate im Kalenderjahr, in denen der Steuerpflichtige nicht in einer Gemeinschaft mit einem (Ehe)Partner lebt (Z 2 Satz 2). -/
  monateOhnePartnergemeinschaft : Nat

/-- Alleinverdienerabsetzbetrag in Schilling jährlich (Z 1 Satz 1). -/
def alleinverdienerBetragS : Nat := 5000

/-- Alleinerzieherabsetzbetrag in Schilling jährlich (Z 2 Satz 1). -/
def alleinerzieherBetragS : Nat := 5000

/-- § 57 Abs 2 Z 1 Satz 4: Die Einkunftsgrenze des (Ehe)Partners in Schilling: 40 000 bei mindestens einem Kind, sonst 20 000. -/
def partnerGrenzeS (kinder : Nat) : Nat := if 1 ≤ kinder then 40000 else 20000

/-- § 57 Abs 2 Z 1 Sätze 4 bis 6: Die Einkünfte des (Ehe)Partners (zuzüglich der steuerfreien Einkünfte nach § 3 Abs 1 Z 10 und 11
    und zwischenstaatlicher Vereinbarungen, nicht der anderen steuerfreien) betragen höchstens die Grenze.
    @key p57/abs2/z1/satz4
    @key p57/abs2/z1/satz5
    @key p57/abs2/z1/satz6 -/
def partnerEinkuenfteOk (v : Verhaeltnisse) : Bool :=
  decide (v.partnerEinkuenfteS + v.partnerSteuerfreiNachZ10Z11UndAbkommenS ≤ partnerGrenzeS v.kinder)

/-- § 57 Abs 2 Z 1 Satz 2: Alleinverdiener ist, wer mehr als sechs Monate im Kalenderjahr verheiratet ist und von seinem
    unbeschränkt steuerpflichtigen Ehegatten nicht dauernd getrennt lebt.
    @key p57/abs2/z1/satz2 -/
def verheiratetAlsAlleinverdiener (v : Verhaeltnisse) : Bool :=
  decide (6 < v.monateVerheiratet) && v.ehegatteUnbeschraenktSteuerpflichtig && !v.dauerndGetrennt

/-- § 57 Abs 2 Z 1 Satz 3: Alleinverdiener ist auch, wer mindestens ein Kind hat und mehr als sechs Monate mit einer
    unbeschränkt steuerpflichtigen Person in einer anderen Partnerschaft lebt.
    @key p57/abs2/z1/satz3 -/
def partnerschaftAlsAlleinverdiener (v : Verhaeltnisse) : Bool :=
  decide (1 ≤ v.kinder) && decide (6 < v.monateAnderePartnerschaft) && v.partnerUnbeschraenktSteuerpflichtig

/-- § 57 Abs 2 Z 1: Alleinverdiener ist, wer nach Satz 2 oder Satz 3 Alleinverdiener ist und dessen (Ehe)Partner die Einkunftsgrenze
    einhält (Satz 4).
    @key p57/abs2/satz1 -/
def alleinverdiener (v : Verhaeltnisse) : Bool :=
  (verheiratetAlsAlleinverdiener v || partnerschaftAlsAlleinverdiener v) && partnerEinkuenfteOk v

/-- § 57 Abs 2 Z 2 Satz 2: Alleinerzieher ist, wer mit mindestens einem Kind mehr als sechs Monate im Kalenderjahr nicht in einer
    Gemeinschaft mit einem (Ehe)Partner lebt.
    @key p57/abs2/z2/satz2 -/
def alleinerzieher (v : Verhaeltnisse) : Bool :=
  decide (1 ≤ v.kinder) && decide (6 < v.monateOhnePartnergemeinschaft)

/-- § 57 Abs 2 Z 1 Satz 1: Einem Alleinverdiener steht ein Alleinverdienerabsetzbetrag von 5 000 S jährlich zu. Wer die Voraussetzungen
    nicht erfüllt, bekommt ihn nach diesem Satz nicht (`none`: der Satz regelt es nicht weiter).
    @key p57/abs2/z1/satz1 -/
def alleinverdienerabsetzbetrag (v : Verhaeltnisse) : Option Nat :=
  if alleinverdiener v then some alleinverdienerBetragS else none

/-- § 57 Abs 2 Z 2 Satz 1: Einem Alleinerzieher steht ein Alleinerzieherabsetzbetrag von 5 000 S jährlich zu.
    @key p57/abs2/z2/satz1 -/
def alleinerzieherabsetzbetrag (v : Verhaeltnisse) : Option Nat :=
  if alleinerzieher v then some alleinerzieherBetragS else none

/-- Ein vollständig ausgefülltes Beispiel: verheiratet 12 Monate, Ehegatte unbeschränkt steuerpflichtig, nicht getrennt, ein Kind,
    Partnereinkünfte 30 000 S. -/
def musterAlleinverdiener : Verhaeltnisse where
  monateVerheiratet := 12
  ehegatteUnbeschraenktSteuerpflichtig := true
  dauerndGetrennt := false
  kinder := 1
  monateAnderePartnerschaft := 0
  partnerUnbeschraenktSteuerpflichtig := false
  partnerEinkuenfteS := 30000
  partnerSteuerfreiNachZ10Z11UndAbkommenS := 0
  andereSteuerfreieEinkuenfteS := 0
  monateOhnePartnergemeinschaft := 0

/-- Grenzfälle der „mehr als sechs Monate“: sechs Monate genügen nicht, sieben schon. -/
theorem sechs_monate_genuegen_nicht :
    alleinverdiener { musterAlleinverdiener with monateVerheiratet := 6 } = false ∧
    alleinverdiener { musterAlleinverdiener with monateVerheiratet := 7 } = true ∧
    alleinverdienerabsetzbetrag musterAlleinverdiener = some 5000 := by
  decide

/-- Grenzfälle der Einkunftsgrenze mit Kind: 40 000 S genügen, 40 001 S nicht; steuerfreie Einkünfte nach Z 10 und 11 zählen mit. -/
theorem einkunftsgrenze_mit_kind :
    alleinverdiener { musterAlleinverdiener with partnerEinkuenfteS := 40000 } = true ∧
    alleinverdiener { musterAlleinverdiener with partnerEinkuenfteS := 40001 } = false ∧
    alleinverdiener { musterAlleinverdiener with partnerEinkuenfteS := 39000, partnerSteuerfreiNachZ10Z11UndAbkommenS := 1000 } = true ∧
    alleinverdiener { musterAlleinverdiener with partnerEinkuenfteS := 39000, partnerSteuerfreiNachZ10Z11UndAbkommenS := 1001 } = false := by
  decide

/-- Grenzfälle der Einkunftsgrenze ohne Kind: 20 000 S genügen, 20 001 S nicht (Satz 4: „sonst Einkünfte von höchstens 20 000 S“). -/
theorem einkunftsgrenze_ohne_kind :
    alleinverdiener { musterAlleinverdiener with kinder := 0, partnerEinkuenfteS := 20000 } = true ∧
    alleinverdiener { musterAlleinverdiener with kinder := 0, partnerEinkuenfteS := 20001 } = false := by
  decide

/-- Satz 6: Andere steuerfreie Einkünfte sind nicht zu berücksichtigen; sie ändern das Ergebnis nie. -/
theorem andere_steuerfreie_unerheblich (v : Verhaeltnisse) (x : Nat) :
    alleinverdiener { v with andereSteuerfreieEinkuenfteS := x } = alleinverdiener v := by
  rfl

/-- Satz 3: Auch ohne Ehe ist man Alleinverdiener mit Kind und über sechs Monaten in einer Partnerschaft; ohne Kind nicht. -/
theorem partnerschaft_beispiele :
    let p : Verhaeltnisse := { musterAlleinverdiener with monateVerheiratet := 0, monateAnderePartnerschaft := 7, partnerUnbeschraenktSteuerpflichtig := true }
    alleinverdiener p = true ∧ alleinverdiener { p with kinder := 0 } = false ∧
    alleinverdiener { p with monateAnderePartnerschaft := 6 } = false ∧
    alleinverdiener { p with partnerUnbeschraenktSteuerpflichtig := false } = false := by
  decide

/-- Satz 2: Dauernde Trennung und beschränkte Steuerpflicht des Ehegatten schließen aus. -/
theorem verheiratet_ausschluesse :
    alleinverdiener { musterAlleinverdiener with dauerndGetrennt := true } = false ∧
    alleinverdiener { musterAlleinverdiener with ehegatteUnbeschraenktSteuerpflichtig := false } = false := by
  decide

/-- Z 2: Alleinerzieher mit Kind und sieben Monaten ohne Partnergemeinschaft; sechs Monate oder kein Kind genügen nicht. -/
theorem alleinerzieher_grenzen :
    let v : Verhaeltnisse := { musterAlleinverdiener with monateVerheiratet := 0, monateOhnePartnergemeinschaft := 7 }
    alleinerzieher v = true ∧ alleinerzieher { v with monateOhnePartnergemeinschaft := 6 } = false ∧
    alleinerzieher { v with kinder := 0 } = false ∧ alleinerzieherabsetzbetrag v = some 5000 ∧
    alleinerzieherabsetzbetrag { v with kinder := 0 } = none := by
  decide

/-- Weitere Randfälle: Der allgemeine Absetzbetrag von 5 000 S steht nur Arbeitnehmern zu (sonst `none`); in der anderen Partnerschaft braucht es ein Kind auch dann, wenn die Einkunftsgrenze
    eingehalten ist; der Alleinerzieherabsetzbetrag hängt nicht von den Einkünften eines Partners ab (es gibt nach Z 2 keinen im Haushalt), der Alleinverdienerabsetzbetrag schon. -/
theorem absetzbetraege_randfaelle :
    let m := musterAlleinverdiener
    let p : Verhaeltnisse := { m with monateVerheiratet := 0, monateAnderePartnerschaft := 7, partnerUnbeschraenktSteuerpflichtig := true, partnerEinkuenfteS := 10000 }
    allgemeinerAbsetzbetragS = 5000 ∧ allgemeinerAbsetzbetrag true = some 5000 ∧ allgemeinerAbsetzbetrag false = none ∧
    alleinerzieherabsetzbetrag { m with monateVerheiratet := 0, monateOhnePartnergemeinschaft := 7, partnerEinkuenfteS := 99999 } = some 5000 ∧
    alleinverdienerabsetzbetrag { m with partnerEinkuenfteS := 99999 } = none ∧
    alleinverdiener { p with kinder := 0 } = false ∧ alleinverdiener { p with kinder := 1 } = true := by
  decide

/-- § 57 Abs 3: Arbeitnehmerabsetzbetrag 1 500 S und Verkehrsabsetzbetrag 4 000 S jährlich, wenn der Arbeitnehmer lohnsteuerpflichtige
    Einkünfte aus einem bestehenden Dienstverhältnis bezieht. Ohne bestehendes Dienstverhältnis sagt der Absatz nichts (`none`).
    @key p57/abs3 -/
def arbeitnehmerUndVerkehrsabsetzbetrag (bestehendesDienstverhaeltnis : Bool) : Option (Nat × Nat) :=
  if bestehendesDienstverhaeltnis then some (1500, 4000) else none

/-- Die Beträge des Absatzes 3 und der Randfall ohne Dienstverhältnis. -/
theorem abs3_beispiele :
    arbeitnehmerUndVerkehrsabsetzbetrag true = some (1500, 4000) ∧ arbeitnehmerUndVerkehrsabsetzbetrag false = none := by
  decide

/-- Die Bezugsarten, die § 57 Abs 4 nennt (§ 25 Abs 1 Z 1 bis 4). -/
inductive Bezugsart where
  /-- Bezüge oder Vorteile für frühere Dienstverhältnisse (§ 25 Abs 1 Z 1 oder 2). -/
  | fruehereDienstverhaeltnisse
  /-- Pensionen und gleichartige Bezüge (§ 25 Abs 1 Z 3). -/
  | pension
  /-- Ruhe(Versorgungs)bezüge (§ 25 Abs 1 Z 4). -/
  | ruhebezug
  /-- Andere Bezüge. -/
  | andere
  deriving DecidableEq, Repr

/-- § 57 Abs 4 Satz 1: Ein Pensionistenabsetzbetrag von 5 500 S jährlich für Bezüge aus früheren Dienstverhältnissen, Pensionen und
    Ruhebezügen; für andere Bezüge sagt der Satz nichts (`none`).
    @key p57/abs4/satz1 -/
def pensionistenabsetzbetrag (b : Bezugsart) : Option Nat :=
  match b with
  | .andere => none
  | _ => some 5500

/-- § 57 Abs 4 Satz 2: Bei Einkünften, die den Anspruch begründen, steht der Werbungskostenpauschbetrag nach § 62 (Verweis auf
    „Abs. 1“, siehe Befunde) nicht zu: `some false`. Für andere Bezüge sagt der Satz nichts (`none`).
    @key p57/abs4/satz2 -/
def werbungskostenPauschbetragSteht (b : Bezugsart) : Option Bool :=
  match b with
  | .andere => none
  | _ => some false

/-- Die drei begünstigten Bezugsarten und der Randfall; der Pauschbetrag steht nie zu, wenn der Pensionistenabsetzbetrag zusteht. -/
theorem pensionist_beispiele :
    pensionistenabsetzbetrag .pension = some 5500 ∧ pensionistenabsetzbetrag .ruhebezug = some 5500 ∧
    pensionistenabsetzbetrag .fruehereDienstverhaeltnisse = some 5500 ∧ pensionistenabsetzbetrag .andere = none ∧
    werbungskostenPauschbetragSteht .pension = some false ∧ werbungskostenPauschbetragSteht .andere = none := by
  decide

/-- Was auf der Karte bescheinigt werden kann: die beiden Absetzbeträge, jeder für sich. -/
structure Bescheinigung where
  alleinverdiener : Bool
  alleinerzieher : Bool
  deriving DecidableEq, Repr

/-- § 57 Abs 6: Für die Bescheinigung sind grundsätzlich die Verhältnisse am Stichtag der Personenstandsaufnahme vor Beginn des
    Kalenderjahres maßgebend, ab dem die Karte gilt. Der Parameter sind die Verhältnisse zu diesem Stichtag.
    @key p57/abs6 -/
def bescheinigungAmStichtag (verhaeltnisseAmStichtag : Verhaeltnisse) : Bescheinigung :=
  { alleinverdiener := alleinverdiener verhaeltnisseAmStichtag, alleinerzieher := alleinerzieher verhaeltnisseAmStichtag }

/-- Nicht-Leerheit: Das Muster ergibt den Alleinverdienerabsetzbetrag und keinen Alleinerzieherabsetzbetrag. -/
theorem bescheinigung_beispiel :
    bescheinigungAmStichtag musterAlleinverdiener = { alleinverdiener := true, alleinerzieher := false } := by
  decide

/-! ## § 58: Änderungen der Bescheinigung -/

/-- Die eingetragenen Absetzbeträge werden bei § 58 als Option geführt: `none` heißt weder noch. -/
abbrev Eintragung := Option Absetzbetragsart

/-- § 58 Abs 1 Satz 1: Ist weder der Alleinverdiener- noch der Alleinerzieherabsetzbetrag eingetragen und liegen die Voraussetzungen
    des § 57 Abs 2 vor, so ist der Absetzbetrag zu bescheinigen. Die Liste enthält die zu bescheinigenden Absetzbeträge.
    @key p58/abs1/satz1 -/
def nachtraeglichZuBescheinigen (e : Eintragung) (b : Bescheinigung) : List Absetzbetragsart :=
  match e with
  | some _ => []
  | none =>
    (if b.alleinverdiener then [Absetzbetragsart.alleinverdiener] else []) ++
    (if b.alleinerzieher then [Absetzbetragsart.alleinerzieher] else [])

/-- Grenzfälle: Nichts eingetragen und Voraussetzungen erfüllt: bescheinigen; bereits eingetragen: nichts mehr zu bescheinigen. -/
theorem nachtraeglich_beispiele :
    nachtraeglichZuBescheinigen none { alleinverdiener := true, alleinerzieher := false } = [.alleinverdiener] ∧
    nachtraeglichZuBescheinigen none { alleinverdiener := false, alleinerzieher := false } = [] ∧
    nachtraeglichZuBescheinigen none { alleinverdiener := true, alleinerzieher := true } = [.alleinverdiener, .alleinerzieher] ∧
    nachtraeglichZuBescheinigen (some .alleinerzieher) { alleinverdiener := true, alleinerzieher := false } = [] := by
  decide

/-- § 58 Abs 2: Der Arbeitnehmer ist verpflichtet, die Berichtigung zu beantragen, wenn ein Absetzbetrag eingetragen ist, die
    Voraussetzungen für beide Absetzbeträge aber weggefallen sind.
    @key p58/abs2 -/
def berichtigungspflicht (e : Eintragung) (b : Bescheinigung) : Bool :=
  e.isSome && !b.alleinverdiener && !b.alleinerzieher

/-- Der Antrag nach Abs 3 Satz 1 ist rechtzeitig, wenn er spätestens einen Monat nach dem Eintritt des Ereignisses gestellt wird
    (Ende nach dem Kalender mit Klemmregel).
    @key p58/abs3/satz1 -/
def antragRechtzeitig (ereignis antrag : Datum) : Bool := antrag.le (ereignis.plusMonate 1)

/-- § 58 Abs 3 Satz 2: Kommt der Arbeitnehmer seiner Verpflichtung nicht nach (kein rechtzeitiger Antrag trotz Pflicht), wird die
    Karte von Amts wegen berichtigt.
    @key p58/abs3/satz2 -/
def vonAmtsWegenZuBerichtigen (pflicht : Bool) (rechtzeitigBeantragt : Bool) : Bool := pflicht && !rechtzeitigBeantragt

/-- Beidseitige Grenzfälle: Berichtigung wird nur bei Wegfall beider geschuldet; Antrag am 15. 3. für ein Ereignis am 15. 2. ist
    rechtzeitig, am 16. 3. nicht; für ein Ereignis am 31. 1. endet die Frist am letzten Februartag. -/
theorem berichtigung_beispiele :
    berichtigungspflicht (some .alleinverdiener) { alleinverdiener := false, alleinerzieher := false } = true ∧
    berichtigungspflicht (some .alleinverdiener) { alleinverdiener := false, alleinerzieher := true } = false ∧
    berichtigungspflicht none { alleinverdiener := false, alleinerzieher := false } = false ∧
    antragRechtzeitig ⟨1993, 2, 15⟩ ⟨1993, 3, 15⟩ = true ∧ antragRechtzeitig ⟨1993, 2, 15⟩ ⟨1993, 3, 16⟩ = false ∧
    antragRechtzeitig ⟨1993, 1, 31⟩ ⟨1993, 2, 28⟩ = true ∧ antragRechtzeitig ⟨1993, 1, 31⟩ ⟨1993, 3, 1⟩ = false ∧
    vonAmtsWegenZuBerichtigen true false = true ∧ vonAmtsWegenZuBerichtigen true true = false ∧
    vonAmtsWegenZuBerichtigen false false = false := by
  decide

/-- Die zwei Lesarten von „das Wohnsitzfinanzamt“ nach der Verlegung des Wohnsitzes (Abs 4). -/
inductive LesartWohnsitzfinanzamt where
  /-- Das Wohnsitzfinanzamt des neuen Wohnsitzes. -/
  | neues
  /-- Das bisherige Wohnsitzfinanzamt (der Ausschreibung). -/
  | bisheriges
  deriving DecidableEq, Repr

/-- § 58 Abs 4: Verlegt der Arbeitnehmer nach der Ausschreibung seinen Wohnsitz, so hat „das Wohnsitzfinanzamt“ die Änderungen
    vorzunehmen. Welches das ist, entscheidet die gewählte Lesart; Finanzämter sind Nummern.
    @key p58/abs4 -/
def zustaendigesFinanzamt (l : LesartWohnsitzfinanzamt) (bisheriges neues : Nat) : Nat :=
  match l with
  | .neues => neues
  | .bisheriges => bisheriges

/-- Die Lesarten gehen auseinander, sobald sich das Finanzamt ändert. -/
theorem lesarten_verschieden :
    zustaendigesFinanzamt .neues 1 2 = 2 ∧ zustaendigesFinanzamt .bisheriges 1 2 = 1 ∧
    zustaendigesFinanzamt .neues 3 3 = zustaendigesFinanzamt .bisheriges 3 3 := by
  decide

/-! ## § 59: Wirksamkeitsbeginn -/

/-- § 59 Abs 1 Satz 1: Der Absetzbetrag kann nur für ein gesamtes Kalenderjahr bescheinigt werden: von 1. Jänner bis 31. Dezember.
    @key p59/abs1/satz1 -/
def nurGanzesKalenderjahr (von bis : Datum) (jahr : Nat) : Bool := von == ⟨jahr, 1, 1⟩ && bis == ⟨jahr, 12, 31⟩

/-- § 59 Abs 1 Satz 2: Rückwirkend darf er nur für das laufende Kalenderjahr eingetragen werden. Gilt die Eintragung für ein früheres
    Jahr als das laufende, ist sie nicht zulässig (`some false`), für das laufende zulässig (`some true`); für künftige Jahre ist sie
    nicht rückwirkend, der Satz sagt dazu nichts (`none`).
    @key p59/abs1/satz2 -/
def rueckwirkendZulaessig (wirkungsjahr laufendesJahr : Nat) : Option Bool :=
  if wirkungsjahr < laufendesJahr then some false
  else if wirkungsjahr = laufendesJahr then some true
  else none

/-- § 59 Abs 1 Satz 3: Liegen die Voraussetzungen für ein Kalenderjahr voraussichtlich vor, so ist der Absetzbetrag mit Beginn dieses
    Kalenderjahres zu bescheinigen. Sonst sagt der Satz nichts (`none`).
    @key p59/abs1/satz3 -/
def bescheinigungsbeginn (voraussichtlichVorliegend : Bool) (jahr : Nat) : Option Datum :=
  if voraussichtlichVorliegend then some ⟨jahr, 1, 1⟩ else none

/-- § 59 Abs 1 Satz 4: Der Absetzbetrag ist mit Beginn des Kalenderjahres zu streichen, wenn er für dieses Kalenderjahr voraussichtlich
    nicht zusteht, andernfalls mit Beginn des folgenden Kalenderjahres.
    @key p59/abs1/satz4 -/
def streichungsbeginn (voraussichtlichZustehend : Bool) (jahr : Nat) : Datum :=
  if voraussichtlichZustehend then ⟨jahr + 1, 1, 1⟩ else ⟨jahr, 1, 1⟩

/-- Grenzfälle: Für das laufende Jahr ja, für ein früheres nein, für ein künftiges nicht geregelt; Streichung am 1. 1. des Jahres oder
    des Folgejahres; nur das volle Kalenderjahr ist bescheinigbar. -/
theorem wirksamkeit_beispiele :
    rueckwirkendZulaessig 1993 1993 = some true ∧ rueckwirkendZulaessig 1992 1993 = some false ∧
    rueckwirkendZulaessig 1994 1993 = none ∧
    bescheinigungsbeginn true 1993 = some ⟨1993, 1, 1⟩ ∧ bescheinigungsbeginn false 1993 = none ∧
    streichungsbeginn false 1993 = ⟨1993, 1, 1⟩ ∧ streichungsbeginn true 1993 = ⟨1994, 1, 1⟩ ∧
    nurGanzesKalenderjahr ⟨1993, 1, 1⟩ ⟨1993, 12, 31⟩ 1993 = true ∧
    nurGanzesKalenderjahr ⟨1993, 1, 2⟩ ⟨1993, 12, 31⟩ 1993 = false ∧
    nurGanzesKalenderjahr ⟨1993, 1, 1⟩ ⟨1993, 6, 30⟩ 1993 = false := by
  decide

/-- Der Ausgleich nach § 59 Abs 2. -/
inductive Ausgleich where
  /-- Die zuviel einbehaltene Lohnsteuer (Betrag) ist zu erstatten. -/
  | erstatten (betrag : Nat)
  /-- Die zu wenig einbehaltene Lohnsteuer (Betrag) ist nachzufordern. -/
  | nachfordern (betrag : Nat)
  /-- Einbehalten und geschuldet stimmen überein. -/
  | keinAusgleich
  /-- Im Fall einer Veranlagung gilt Abs 2 nicht („abgesehen von den Fällen einer Veranlagung“). -/
  | durchVeranlagung
  deriving DecidableEq, Repr

/-- § 59 Abs 2: Wirkt die Änderung der Karte rückwirkend, wird im Zuge des Jahresausgleichs (§ 72) die zuviel einbehaltene Lohnsteuer
    erstattet, die zu wenig einbehaltene nachgefordert, abgesehen von den Fällen einer Veranlagung.
    @key p59/abs2 -/
def ausgleich (einbehalten geschuldet : Nat) (veranlagt : Bool) : Ausgleich :=
  if veranlagt then .durchVeranlagung
  else if geschuldet < einbehalten then .erstatten (einbehalten - geschuldet)
  else if einbehalten < geschuldet then .nachfordern (geschuldet - einbehalten)
  else .keinAusgleich

/-- Alle vier Ausgänge, jeder mit einem Beispiel. -/
theorem ausgleich_beispiele :
    ausgleich 1000 800 false = .erstatten 200 ∧ ausgleich 800 1000 false = .nachfordern 200 ∧
    ausgleich 900 900 false = .keinAusgleich ∧ ausgleich 1000 800 true = .durchVeranlagung := by
  decide

/-- Erstattung und Nachforderung gleichen die Differenz aus: Was einbehalten wird, plus Nachforderung, minus Erstattung, ist die
    geschuldete Lohnsteuer. -/
theorem ausgleich_gleicht_aus (e g : Nat) :
    (match ausgleich e g false with
      | .erstatten b => e - b = g
      | .nachfordern b => e + b = g
      | .keinAusgleich => e = g
      | .durchVeranlagung => False) := by
  unfold ausgleich
  by_cases h1 : g < e
  · simp [h1]
    omega
  · by_cases h2 : e < g
    · simp [h1, h2]
      omega
    · have h3 : e = g := by omega
      subst h3
      simp

end AustrianLawLean.EStG.LohnsteuerkarteAbsetzbetraege
