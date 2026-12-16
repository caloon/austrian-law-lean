import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Zuständigkeit der Behörden im Verwaltungsverfahren (§§ 1 bis 6 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 1 (`NOR12062987`), § 2 (`NOR40148214`), § 3 (`NOR40132473`), § 4 (`NOR12062990`), § 5 (`NOR12062991`), § 6 (`NOR12062992`).

Zitate:
* **§ 1 AVG:**
  * § 1: „Die sachliche und örtliche Zuständigkeit der Behörden richtet sich nach den Vorschriften über ihren Wirkungsbereich und nach den Verwaltungsvorschriften.“
* **§ 2 AVG:**
  * § 2: „Enthalten die in § 1 erwähnten Vorschriften über die sachliche Zuständigkeit keine Bestimmungen, so sind in den Angelegenheiten der Bundesverwaltung die Bezirksverwaltungsbehörden sachlich zuständig.“
* **§ 3 AVG:**
  * § 3 Satz 1: „Soweit die in § 1 erwähnten Vorschriften über die örtliche Zuständigkeit nichts bestimmen, richtet sich diese“
  * § 3 Z 1: „in Sachen, die sich auf ein unbewegliches Gut beziehen: nach der Lage des Gutes;“
  * § 3 Z 2: „in Sachen, die sich auf den Betrieb eines Unternehmens oder einer sonstigen dauernden Tätigkeit beziehen: nach dem Ort, an dem das Unternehmen betrieben oder die Tätigkeit ausgeübt wird oder werden soll;“
  * § 3 Z 3: „in sonstigen Sachen: zunächst nach dem Hauptwohnsitz (Sitz) des Beteiligten, und zwar im Zweifelsfall des belangten oder verpflichteten Teiles, dann nach seinem Aufenthalt, dann nach seinem letzten Hauptwohnsitz (Sitz) im Inland, schließlich nach seinem letzten Aufenthalt im Inland, wenn aber keiner dieser Zuständigkeitsgründe in Betracht kommen kann oder Gefahr im Verzug ist, nach dem Anlaß zum Einschreiten; kann jedoch auch danach die Zuständigkeit nicht bestimmt werden, so ist die sachlich in Betracht kommende oberste Behörde zuständig.“
* **§ 4 AVG:**
  * § 4 Abs 1: „Ist gemäß den in § 1 erwähnten Vorschriften die örtliche Zuständigkeit mehrerer Behörden gegeben und für diesen Fall nicht anderes bestimmt oder begründen die in § 3 Z 1 und 2 angeführten Umstände die örtliche Zuständigkeit mehrerer Behörden, so haben diese Behörden einvernehmlich vorzugehen.“
  * § 4 Abs 2: „Gelangen sie in der Sache zu keinem Einvernehmen, so geht die Zuständigkeit auf die sachlich in Betracht kommende Oberbehörde und, wenn danach verschiedene Behörden berufen sind und auch diese sich nicht zu einigen vermögen, auf die sachlich in Betracht kommende gemeinsame Oberbehörde über.“
  * § 4 Abs 3: „Bei Gefahr im Verzug hat jede der in Abs. 1 bezeichneten Behörden in ihrem Amtsbereich die notwendigen Amtshandlungen unter gleichzeitiger Verständigung der anderen Behörden vorzunehmen.“
* **§ 5 AVG:**
  * § 5 Abs 1: „Über Zuständigkeitsstreite zwischen Behörden entscheidet die sachlich in Betracht kommende gemeinsame Oberbehörde.“
  * § 5 Abs 2: „§ 4 Abs. 3 gilt auch in diesem Fall.“
* **§ 6 AVG:**
  * § 6 Abs 1: „Die Behörde hat ihre sachliche und örtliche Zuständigkeit von Amts wegen wahrzunehmen; langen bei ihr Anbringen ein, zu deren Behandlung sie nicht zuständig ist, so hat sie diese ohne unnötigen Aufschub auf Gefahr des Einschreiters an die zuständige Stelle weiterzuleiten oder den Einschreiter an diese zu weisen.“
  * § 6 Abs 2: „Durch Vereinbarung der Parteien kann die Zuständigkeit der Behörde weder begründet noch geändert werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 1 (4 Treffer), § 2 (0), § 3 (0), § 4 (1), § 5 (0), § 6 (1). Das RIS führt dort fast nur OGH-Entscheidungen
zu Amtshaftung und Strafrecht; was ich gelesen und nicht übernommen habe, steht am Ende. VwGH: `ris.py judikatur "AVG §3" --gericht Vwgh --text` (182 Treffer) und `"AVG §6"` (715 Treffer), je die
ersten zehn gelesen; zu §§ 1, 2, 4, 5 nicht abgefragt. VfGH: nicht abgefragt.
* **VwGH Ro 2024/03/0019** (7. Oktober 2024, ECLI:AT:VWGH:2024:RO2024030019.J03, Stammrechtssatz), zu § 3: »Soweit in den Verwaltungsvorschriften besondere Zuständigkeitsbestimmungen für das verwaltungsbehördliche Verfahren enthalten sind, die den subsidiär geltenden Bestimmungen in § 3 Z 1 bis 3 AVG vorgehen« Das bestätigt den Vorrang der Vorschriften (`oertlich_nach_vorschrift`); der Rest des Satzes betrifft das Verwaltungsgericht und ist nicht modelliert.
* **VwGH Ro 2023/02/0019** (19. März 2024, ECLI:AT:VWGH:2024:RO2023020019.J01), zu § 3 Z 2: »Die Beurteilung, ob sich eine Sache auf den Betrieb eines Unternehmens oder einer sonstigen dauernden Tätigkeit bezieht, richtet sich nach der den jeweiligen Gegenstand des Verfahrens bildenden Verwaltungsangelegenheit« Welche Art von Sache vorliegt, liefert im Modell der Aufrufer (`Sachart`); die Frage ist eine des materiellen Rechts.
* **VwGH Ra 2026/05/0105** (23. Oktober 2026, ECLI:AT:VWGH:2026:RA2026050105.L03, Stammrechtssatz), zu § 6 Abs 1: »Wird ein fristgebundenes Anbringen bei einer unzuständigen Stelle eingebracht, so erfolgt die Weiterleitung auf Gefahr des Einschreiters.« Das ist die Rechtsfolge im Ausgang `weiterleitenAufGefahrDesEinschreiters`; die weiteren Voraussetzungen der Fristwahrung (Postaufgabe am letzten Tag) sind nicht modelliert.
* **VwGH Ra 2026/15/0035** (1. Juli 2026, ECLI:AT:VWGH:2026:RA2026150035.L01, Stammrechtssatz), zu § 6: »Dadurch, dass eine Partei die Unzuständigkeit nicht geltend macht, wird die Zuständigkeit nicht begründet« Das stützt § 6 Abs 1 (Wahrnehmung von Amts wegen) und Abs 2; im Modell hängt die Behandlung nur von der Wertung der Zuständigkeit ab (`unzustaendig_nie_selbst`), nicht von einer Rüge.
* § 1, OGH **RS0105556** (`ECLI:AT:OGH0002:1996:RS0105556`, 1Ob2191/96d; 1996-06-25): »Lediglich im Mehrparteienverfahren gilt der Bescheid bereits mit seiner Zustellung an eine der Verfahrensparteien als erlassen und ist damit auch bei der Prüfung der Zuständigkeit auf diesen Zeitpunkt abzustellen (VwGH 94/02/0424; 94/03/0058).« Einordnung: Anwendung auf § 1 (die Zuständigkeit richtet sich nach der Rechtslage zur Zeit der Erlassung des Bescheids). Das Modell fragt die Zuständigkeit nur für einen gegebenen Zeitpunkt und enthält keinen Zeitbezug (nicht modelliert).
* § 1, OGH **RS0105555** (`ECLI:AT:OGH0002:1996:RS0105555`, 1Ob2191/96d; 1996-06-25): »Hat ein monokratisches Organ entschieden, ist es nach Lehre und Rechtsprechung unzweifelhaft, daß sich die Zuständigkeit der Behörde nach der verfahrensrechtlichen Lage im Zeitpunkt der Bescheiderlassung und somit der Zustellung an die Partei richtet.« Einordnung: Anwendung auf § 1 wie vorher; nur der Zeitpunkt der Zustellung ist hier nicht modelliert.
* § 4, OGH **RS0116484** (`ECLI:AT:OGH0002:2002:RS0116484`, Bkv2/02; Bkv2/07; 2007-12-03): »In Verfahren vor den Rechtsanwaltskammern gibt es keine sachlich in Betracht kommende Oberbehörde iS des § 4 Abs 2 AVG, welche aufgrund einer generellen Zuständigkeitsvorschrift zur Entscheidung über Rechtsmittel gegen Verfügungen der Organe der Selbstverwaltungskörperschaft allgemein zuständig wäre und damit auch keine sachlich in Betracht kommende Oberbehörde, auf welche die Zuständigkeit zur Entscheidung gemäß § 73 Abs 2 AVG übergehen könnte. In derartigen Verfahren findet das Allgemeine Verwaltungsverfahrensgesetz 1991 keine Anwendung; ein Antrag auf Devolution der Entscheidung an die Oberste Berufungs- und Disziplinarkommission ist daher nicht zulässig.« Einordnung: zu § 4 Abs 2 (und § 73 Abs 2 AVG): Gibt es keine sachlich in Betracht kommende Oberbehörde, kann die Zuständigkeit nicht auf sie übergehen; im Modell der Ausgang `keineOberbehoerde`. Dass das AVG dort nicht anzuwenden ist, ist die Anwendungsfrage (§ 1 EGVG), nicht modelliert.
Gelesen und gestrichen (ohne Beitrag zu den Regeln dieses Moduls): RS0106806 (Kosten im Amtshaftungsverfahren), RS0015877 (Vereinbarung über Gegenleistung für eine Amtshandlung unterliegt dem öffentlichen Recht), RW0000866 (OLG Wien, Rechtsmittel gegen Entscheidungen der Patentanwaltskammer).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung in den gelesenen Stellen.

## Befunde

* **Das AVG füllt nur Lücken (`oertlich_nach_vorschrift`, `sachlich_nach_vorschrift`):** Bestimmen die Verwaltungsvorschriften die Zuständigkeit, sagt das Modell nichts anderes; § 2 AVG und § 3 AVG greifen nur, „soweit“ sie schweigen.
* **Die Stufenleiter des § 3 Z 3 (`z3_leiter_beispiele`):** Die erste Stufe, für die ein Zuständigkeitsgrund vorliegt, entscheidet. Fehlt jede Stufe, ist die Behörde nach dem Anlass zum Einschreiten zuständig (`z3_ohne_grund_anlass`); ist auch das nicht bestimmbar, die oberste Behörde (`z3_ohne_anlass_oberste`).
* **Gefahr im Verzug schlägt die Leiter (`gefahr_schlaegt_leiter`):** Bei feststehender Gefahr im Verzug gilt der Anlass auch dann, wenn ein Wohnsitz bekannt ist; bei feststehend keiner Gefahr bleibt es bei der Leiter (`keine_gefahr_leiter`); bei offener Gefahr ist das Ergebnis nur dann offen, wenn die Antwort davon abhängt (`oertlich_monoton`, `gefahr_offen_nur_wenn_grund`).
* **Eine unzuständige Behörde behandelt nie selbst (`unzustaendig_nie_selbst`, `zustaendig_selbst`).**
* **Mehrere Behörden (`mehrere_stufen`):** Einvernehmen, dann Oberbehörde, dann gemeinsame Oberbehörde; ohne Oberbehörde bleibt das ausdrücklich ungeregelt (`ohne_oberbehoerde_ungeregelt`), nicht „keine Zuständigkeit“.

**Annahmen:** Welche Verwaltungsvorschriften die Zuständigkeit bestimmen und ob es eine Bundes- oder Landesangelegenheit ist, liefert der Aufrufer als Tatsache. „Gefahr im Verzug“ und „notwendig“ sind unbestimmte Rechtsbegriffe und daher Wertungen ohne Voreinstellung. Die Rangfolge des § 3 Z 3 ist so modelliert, dass Gefahr im Verzug die Leiter überspringt („wenn aber keiner dieser Zuständigkeitsgründe in Betracht kommen kann oder Gefahr im Verzug ist, nach dem Anlaß zum Einschreiten“); zu dieser Lesart habe ich keine Rechtsprechung gelesen. Behörden sind im Modell Zahlen (Kennungen). Dass mehrere Behörden örtlich zuständig sind und die Verwaltungsvorschriften dazu nichts anderes bestimmen (§ 4 Abs 1), ist eine Tatsache des Aufrufers (`nichtsAnderesBestimmt`).

## Nicht modelliert

* Die Zuständigkeitsvorschriften der Verwaltungsvorschriften selbst (§ 1): Das Modell hat nur den Ausgang „nach den Vorschriften“.
* Der Zeitpunkt, auf den es für die Zuständigkeit ankommt (RS0105556, RS0105555), und der Zuständigkeitsübergang nach § 73 Abs 2 AVG (anderes Paket).
* Der Verfahrensablauf einer Entscheidung über einen Zuständigkeitsstreit (§ 5 Abs 1): Das Modell gibt nur an, wer entscheidet.
* @nicht-modelliert p1/t1: Verweisvorschrift; die Zuständigkeit richtet sich nach den Vorschriften, im Modell der Ausgang `nachVorschrift`. Welche Vorschrift gilt, regelt anderes Recht.
* @nicht-modelliert p6/abs2: Dass eine Vereinbarung der Parteien die Zuständigkeit weder begründet noch ändert, ist keine Rechenregel (die gesetzliche Zuständigkeit steht ohnehin fest; eine Funktion, die ihre Eingabe zurückgibt, würde nichts prüfen).
* @nicht-modelliert p6/abs1: Die Pflicht, Anbringen „ohne unnötigen Aufschub“ weiterzuleiten, hat keine Zahl; das Modell hält nur die Art der Behandlung fest.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 6 AVG (sachliche und örtliche Zuständigkeit, mehrere Behörden, Notmaßnahmen, Streit, Unzuständigkeit) | `gefahr_schlaegt_leiter`, `notmassnahme_ohne_voraussetzung_nie_gedeckt`, `unzustaendig_nie_selbst`, `anders_bestimmt_geht_vor`

namespace AustrianLawLean.AVG.Zustaendigkeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## Sachliche Zuständigkeit (§§ 1, 2) -/

/-- Wer sachlich zuständig ist. `nichtGeregelt` heißt: Weder die Verwaltungsvorschriften noch § 2 AVG bestimmen es (Angelegenheit der Landesverwaltung ohne
    Vorschrift); das ist kein „unzuständig“. -/
inductive Sachlich where
  /-- § 1: Die Vorschriften über den Wirkungsbereich bestimmen die Zuständigkeit. -/
  | nachVorschrift
  /-- § 2: Bundesverwaltung ohne Vorschrift: die Bezirksverwaltungsbehörden. -/
  | bezirksverwaltungsbehoerde
  /-- Das AVG bestimmt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1 und § 2 AVG: Die sachliche Zuständigkeit richtet sich nach den Vorschriften über den Wirkungsbereich (`vorschrift`: sie enthalten Bestimmungen);
    enthalten sie keine, sind in Angelegenheiten der Bundesverwaltung die Bezirksverwaltungsbehörden zuständig.
    @key p1/t1
    @key p2/t1 -/
def sachlich (vorschrift bundesverwaltung : Bool) : Sachlich :=
  if vorschrift then .nachVorschrift
  else if bundesverwaltung then .bezirksverwaltungsbehoerde
  else .nichtGeregelt

/-- **Satz (§ 1):** Gibt es eine Vorschrift, gilt sie, gleich ob Bundes- oder Landesverwaltung. -/
theorem sachlich_nach_vorschrift (b : Bool) : sachlich true b = .nachVorschrift := by
  cases b <;> rfl

/-- **Grenzfälle (§ 2):** Ohne Vorschrift sind in der Bundesverwaltung die Bezirksverwaltungsbehörden zuständig; in der Landesverwaltung bleibt es ungeregelt. -/
theorem sachlich_grenzfaelle :
    sachlich false true = .bezirksverwaltungsbehoerde ∧ sachlich false false = .nichtGeregelt ∧
    sachlich true false = .nachVorschrift := by
  decide

/-! ## Örtliche Zuständigkeit (§ 3) -/

/-- Art der Sache nach § 3 Z 1 bis 3. -/
inductive Sachart where
  /-- Z 1: Sache, die sich auf ein unbewegliches Gut bezieht. -/
  | unbewegliches
  /-- Z 2: Sache, die sich auf den Betrieb eines Unternehmens oder eine sonstige dauernde Tätigkeit bezieht. -/
  | betriebTaetigkeit
  /-- Z 3: sonstige Sachen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Anknüpfungspunkte der örtlichen Zuständigkeit. -/
inductive Anknuepfung where
  | lageDesGutes
  | betriebsort
  | hauptwohnsitz
  | aufenthalt
  | letzterHauptwohnsitzInland
  | letzterAufenthaltInland
  | anlassZumEinschreiten
  | obersteBehoerde
  deriving DecidableEq, Repr

/-- Welche Zuständigkeitsgründe des § 3 Z 3 für den Beteiligten (im Zweifelsfall den belangten oder verpflichteten Teil) vorliegen, und ob die Zuständigkeit
    nach dem Anlass bestimmt werden kann. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Z3Lage where
  hauptwohnsitzSitz : Bool
  aufenthalt : Bool
  letzterHauptwohnsitzInland : Bool
  letzterAufenthaltInland : Bool
  /-- Kann die Zuständigkeit nach dem Anlass zum Einschreiten bestimmt werden? -/
  anlassBestimmbar : Bool
  deriving DecidableEq, Repr

/-- § 3 Z 3 (erster Teil): die Stufenleiter „zunächst nach dem Hauptwohnsitz (Sitz) …, dann nach seinem Aufenthalt, dann nach seinem letzten Hauptwohnsitz
    (Sitz) im Inland, schließlich nach seinem letzten Aufenthalt im Inland“; `none`, wenn keine Stufe vorliegt.
    @key p3/z3 -/
def leiter (l : Z3Lage) : Option Anknuepfung :=
  if l.hauptwohnsitzSitz then some .hauptwohnsitz
  else if l.aufenthalt then some .aufenthalt
  else if l.letzterHauptwohnsitzInland then some .letzterHauptwohnsitzInland
  else if l.letzterAufenthaltInland then some .letzterAufenthaltInland
  else none

/-- § 3 Z 3 (Schluss): „nach dem Anlaß zum Einschreiten; kann jedoch auch danach die Zuständigkeit nicht bestimmt werden, so ist die sachlich in Betracht
    kommende oberste Behörde zuständig“. -/
def anlassStufe (l : Z3Lage) : Anknuepfung :=
  if l.anlassBestimmbar then .anlassZumEinschreiten else .obersteBehoerde

/-- Ergebnis der Prüfung der örtlichen Zuständigkeit. -/
inductive Oertlich where
  /-- Die Verwaltungsvorschriften bestimmen die örtliche Zuständigkeit (§ 3 Satz 1: „soweit … nichts bestimmen“). -/
  | nachVorschrift
  /-- Zuständig ist die Behörde, die sich aus diesem Anknüpfungspunkt ergibt. -/
  | zustaendig (a : Anknuepfung)
  /-- Nicht entschieden: hängt an der offenen Wertung „Gefahr im Verzug“. -/
  | offen
  deriving DecidableEq, Repr

/-- § 3 Z 3 vollständig: Bei Gefahr im Verzug oder wenn keine Stufe vorliegt, gilt der Anlass (Stufe `anlassStufe`); sonst die erste vorliegende Stufe. `gefahr` ist die
    Wertung „Gefahr im Verzug“; ist sie offen und gäbe es eine Stufe, ist das Ergebnis offen.
    @key p3/z3 -/
def z3 (l : Z3Lage) (gefahr : Wertung) : Oertlich :=
  match gefahr with
  | .ja => .zustaendig (anlassStufe l)
  | .nein => .zustaendig ((leiter l).getD (anlassStufe l))
  | .offen =>
    match leiter l with
    | none => .zustaendig (anlassStufe l)
    | some _ => .offen

/-- § 3 AVG: Soweit die Verwaltungsvorschriften (`vorschrift`) nichts bestimmen, richtet sich die örtliche Zuständigkeit nach Z 1 (unbewegliches Gut: Lage), Z 2
    (Unternehmen oder dauernde Tätigkeit: Ort) oder Z 3 (sonstige Sachen: Leiter, Anlass, oberste Behörde).
    @key p3/t1/satz1
    @key p3/z1
    @key p3/z2 -/
def oertlich (vorschrift : Bool) (art : Sachart) (l : Z3Lage) (gefahr : Wertung) : Oertlich :=
  if vorschrift then .nachVorschrift
  else
    match art with
    | .unbewegliches => .zustaendig .lageDesGutes
    | .betriebTaetigkeit => .zustaendig .betriebsort
    | .sonstige => z3 l gefahr

/-- Eine Lage ohne jeden Zuständigkeitsgrund der Z 3, aber mit bestimmbarem Anlass. -/
def lageNurAnlass : Z3Lage :=
  { hauptwohnsitzSitz := false, aufenthalt := false, letzterHauptwohnsitzInland := false, letzterAufenthaltInland := false,
    anlassBestimmbar := true }

/-- **Satz (Vorrang der Vorschriften, § 3 Satz 1):** Bestimmen die Verwaltungsvorschriften die örtliche Zuständigkeit, ändern weder Art der Sache noch Lage noch Gefahr
    etwas. -/
theorem oertlich_nach_vorschrift (a : Sachart) (l : Z3Lage) (g : Wertung) : oertlich true a l g = .nachVorschrift := by
  rfl

/-- **Grenzfälle (Z 1, Z 2):** Lage des Gutes und Betriebsort, unabhängig vom Wohnsitz des Beteiligten. -/
theorem z1_z2_unabhaengig_vom_wohnsitz (l : Z3Lage) (g : Wertung) :
    oertlich false .unbewegliches l g = .zustaendig .lageDesGutes ∧ oertlich false .betriebTaetigkeit l g = .zustaendig .betriebsort := by
  exact ⟨rfl, rfl⟩

/-- **Grenzfälle (die Stufenleiter, beidseitig):** Jede Stufe gilt, wenn die vorangehenden fehlen, und tritt zurück, wenn eine vorangehende vorliegt. -/
theorem z3_leiter_beispiele :
    leiter { hauptwohnsitzSitz := true, aufenthalt := true, letzterHauptwohnsitzInland := true, letzterAufenthaltInland := true,
             anlassBestimmbar := true } = some .hauptwohnsitz ∧
    leiter { hauptwohnsitzSitz := false, aufenthalt := true, letzterHauptwohnsitzInland := true, letzterAufenthaltInland := true,
             anlassBestimmbar := true } = some .aufenthalt ∧
    leiter { hauptwohnsitzSitz := false, aufenthalt := false, letzterHauptwohnsitzInland := true, letzterAufenthaltInland := true,
             anlassBestimmbar := true } = some .letzterHauptwohnsitzInland ∧
    leiter { hauptwohnsitzSitz := false, aufenthalt := false, letzterHauptwohnsitzInland := false, letzterAufenthaltInland := true,
             anlassBestimmbar := true } = some .letzterAufenthaltInland ∧
    leiter lageNurAnlass = none := by
  decide

/-- **Satz (Anlass, Z 3 Schluss):** Liegt keine Stufe vor, ist die Behörde nach dem Anlass zuständig, ohne dass es auf Gefahr im Verzug ankommt, wenn der Anlass bestimmbar ist. -/
theorem z3_ohne_grund_anlass (g : Wertung) : oertlich false .sonstige lageNurAnlass g = .zustaendig .anlassZumEinschreiten := by
  cases g <;> rfl

/-- **Satz (oberste Behörde, Z 3 Schluss):** Ist auch der Anlass nicht bestimmbar, ist die sachlich in Betracht kommende oberste Behörde zuständig. -/
theorem z3_ohne_anlass_oberste (g : Wertung) :
    oertlich false .sonstige { lageNurAnlass with anlassBestimmbar := false } g = .zustaendig .obersteBehoerde := by
  cases g <;> rfl

/-- **Satz (Gefahr im Verzug schlägt die Leiter):** Bei feststehender Gefahr im Verzug gilt der Anlass, auch wenn ein Hauptwohnsitz vorliegt. -/
theorem gefahr_schlaegt_leiter (l : Z3Lage) : oertlich false .sonstige l .ja = .zustaendig (anlassStufe l) := by
  rfl

/-- **Satz (keine Gefahr):** Bei feststehend keiner Gefahr gilt die Stufenleiter; ein Hauptwohnsitz geht dem Anlass vor. -/
theorem keine_gefahr_leiter (l : Z3Lage) (h : l.hauptwohnsitzSitz = true) :
    oertlich false .sonstige l .nein = .zustaendig .hauptwohnsitz := by
  simp [oertlich, z3, leiter, h]

/-- **Satz (Offen nur, wenn es darauf ankommt):** Ist die Gefahr offen, ist das Ergebnis genau dann offen, wenn eine Stufe der Leiter vorliegt; sonst gilt der Anlass. -/
theorem gefahr_offen_nur_wenn_grund (l : Z3Lage) :
    oertlich false .sonstige l .offen = .offen ↔ (leiter l).isSome = true := by
  unfold oertlich z3
  cases h : leiter l <;> simp

/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Oertlich.offen`. -/
instance : Verfeinerbar Oertlich := Verfeinerbar.flach Oertlich.offen

/-- **Satz (Monotonie):** Wer die Gefahr im Verzug entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem oertlich_monoton (v : Bool) (a : Sachart) (l : Z3Lage) : Monoton (oertlich v a l) := by
  intro g g' h
  show oertlich v a l g = .offen ∨ oertlich v a l g = oertlich v a l g'
  rcases h with rfl | rfl
  · rcases hl : leiter l with _ | x <;> cases v <;> cases a <;> cases g' <;> simp [oertlich, z3, hl]
  · exact Or.inr rfl

/-! ## Mehrere zuständige Behörden (§ 4) und Zuständigkeitsstreit (§ 5) -/

/-- Wer bei mehreren örtlich zuständigen Behörden vorgeht. -/
inductive Mehrere where
  /-- Die Verwaltungsvorschriften bestimmen etwas anderes: § 4 Abs 1 und 2 greifen nicht. -/
  | andersBestimmt
  /-- Abs 1: die Behörden gehen einvernehmlich vor. -/
  | einvernehmlich
  /-- Abs 2 erster Teil: Die Zuständigkeit geht auf die sachlich in Betracht kommende Oberbehörde über. -/
  | oberbehoerde
  /-- Abs 2 zweiter Teil: Verschiedene Oberbehörden einigen sich (das Gesetz sagt dazu nichts weiter; das Modell hält nur fest, dass die Stufe nicht erreicht wird). -/
  | verschiedeneOberbehoerdenEinig
  /-- Abs 2 zweiter Teil: Die Zuständigkeit geht auf die gemeinsame Oberbehörde über. -/
  | gemeinsameOberbehoerde
  /-- Es gibt keine sachlich in Betracht kommende Oberbehörde (RS0116484): Das AVG sagt dann nicht, wer zuständig ist. -/
  | keineOberbehoerde
  deriving DecidableEq, Repr

/-- Die Tatsachen für § 4 Abs 1 und 2. -/
structure MehrereLage where
  /-- Mehrere Behörden sind örtlich zuständig und die Verwaltungsvorschriften bestimmen für diesen Fall nichts anderes (Abs 1, Vorbehalt anderer Bestimmungen). -/
  nichtsAnderesBestimmt : Bool
  /-- Die Behörden kommen zu einem Einvernehmen. -/
  einvernehmen : Bool
  /-- Es gibt eine sachlich in Betracht kommende Oberbehörde. -/
  oberbehoerdeVorhanden : Bool
  /-- Es sind danach verschiedene Behörden (Oberbehörden) berufen. -/
  verschiedeneOberbehoerden : Bool
  /-- Diese verschiedenen Oberbehörden einigen sich. -/
  oberbehoerdenEinig : Bool

/-- § 4 Abs 1 und 2 AVG: Einvernehmen der Behörden; sonst die sachlich in Betracht kommende Oberbehörde; sind danach verschiedene Behörden berufen und einigen sie sich nicht, die
    gemeinsame Oberbehörde.
    @key p4/abs1
    @key p4/abs2 -/
def mehrere (l : MehrereLage) : Mehrere :=
  if !l.nichtsAnderesBestimmt then .andersBestimmt
  else if l.einvernehmen then .einvernehmlich
  else if !l.oberbehoerdeVorhanden then .keineOberbehoerde
  else if !l.verschiedeneOberbehoerden then .oberbehoerde
  else if l.oberbehoerdenEinig then .verschiedeneOberbehoerdenEinig
  else .gemeinsameOberbehoerde

/-- **Satz (jede Stufe, beidseitig):** Mit Einvernehmen entscheiden die Behörden selbst; ohne Einvernehmen die Oberbehörde; ohne Einigung auch der Oberbehörden die gemeinsame; ohne Oberbehörde bleibt es
    ungeregelt. -/
theorem mehrere_stufen :
    mehrere { nichtsAnderesBestimmt := true, einvernehmen := true, oberbehoerdeVorhanden := true, verschiedeneOberbehoerden := true, oberbehoerdenEinig := false } = .einvernehmlich ∧
    mehrere { nichtsAnderesBestimmt := true, einvernehmen := false, oberbehoerdeVorhanden := true, verschiedeneOberbehoerden := false, oberbehoerdenEinig := false } = .oberbehoerde ∧
    mehrere { nichtsAnderesBestimmt := true, einvernehmen := false, oberbehoerdeVorhanden := true, verschiedeneOberbehoerden := true, oberbehoerdenEinig := true } =
      .verschiedeneOberbehoerdenEinig ∧
    mehrere { nichtsAnderesBestimmt := true, einvernehmen := false, oberbehoerdeVorhanden := true, verschiedeneOberbehoerden := true, oberbehoerdenEinig := false } =
      .gemeinsameOberbehoerde := by
  decide

/-- **Satz (Abs 1, Vorrang anderer Bestimmungen):** Bestimmen die Verwaltungsvorschriften etwas anderes, greift weder das Einvernehmen noch die Oberbehörde. -/
theorem anders_bestimmt_geht_vor (e o v g : Bool) :
    mehrere { nichtsAnderesBestimmt := false, einvernehmen := e, oberbehoerdeVorhanden := o, verschiedeneOberbehoerden := v, oberbehoerdenEinig := g } =
      .andersBestimmt := by
  rfl

/-- **Satz (RS0116484):** Ohne sachlich in Betracht kommende Oberbehörde geht ohne Einvernehmen nichts über; das Modell sagt „ungeregelt“ und nicht „unzuständig“. -/
theorem ohne_oberbehoerde_ungeregelt (v e : Bool) :
    mehrere { nichtsAnderesBestimmt := true, einvernehmen := false, oberbehoerdeVorhanden := false, verschiedeneOberbehoerden := v, oberbehoerdenEinig := e } =
      .keineOberbehoerde := by
  cases v <;> cases e <;> rfl

/-- Eine Amtshandlung bei Gefahr im Verzug nach § 4 Abs 3. -/
structure Notmassnahme where
  /-- Die Handlung erfolgt im Amtsbereich der handelnden Behörde. -/
  inIhremAmtsbereich : Bool
  /-- Die Handlung ist notwendig und unaufschiebbar (unbestimmter Rechtsbegriff). -/
  notwendig : Wertung
  /-- Die anderen Behörden werden gleichzeitig verständigt. -/
  andereVerstaendigt : Bool

/-- § 4 Abs 3 AVG: Bei Gefahr im Verzug darf jede der Behörden in ihrem Amtsbereich die notwendigen Amtshandlungen vornehmen, wenn sie die anderen Behörden gleichzeitig verständigt.
    Ein Verstoß gegen Amtsbereich oder Verständigung schließt die Deckung aus, auch wenn die Gefahr offen ist.
    @key p4/abs3 -/
def notmassnahmeGedeckt (gefahr : Wertung) (n : Notmassnahme) : Wertung :=
  Wertung.und gefahr (Wertung.und n.notwendig (Wertung.ofBool (n.inIhremAmtsbereich && n.andereVerstaendigt)))

/-- **Satz (feststehend schlägt offen):** Fehlt die Verständigung, ist die Maßnahme nicht gedeckt, gleichgültig, wie die Wertungen ausgehen; ebenso, wenn die Handlung außerhalb des Amtsbereichs liegt. -/
theorem notmassnahme_ohne_voraussetzung_nie_gedeckt (g w : Wertung) (b : Bool) :
    notmassnahmeGedeckt g { inIhremAmtsbereich := b, notwendig := w, andereVerstaendigt := false } = .nein ∧
    notmassnahmeGedeckt g { inIhremAmtsbereich := false, notwendig := w, andereVerstaendigt := b } = .nein := by
  cases g <;> cases w <;> cases b <;> decide

/-- **Satz (Deckung, beidseitig):** Mit Gefahr, Notwendigkeit, Amtsbereich und Verständigung ist die Maßnahme gedeckt; ohne Gefahr nicht; bei offener Gefahr offen. -/
theorem notmassnahme_beispiele :
    notmassnahmeGedeckt .ja { inIhremAmtsbereich := true, notwendig := .ja, andereVerstaendigt := true } = .ja ∧
    notmassnahmeGedeckt .nein { inIhremAmtsbereich := true, notwendig := .ja, andereVerstaendigt := true } = .nein ∧
    notmassnahmeGedeckt .offen { inIhremAmtsbereich := true, notwendig := .ja, andereVerstaendigt := true } = .offen ∧
    notmassnahmeGedeckt .ja { inIhremAmtsbereich := true, notwendig := .ja, andereVerstaendigt := false } = .nein ∧
    notmassnahmeGedeckt .offen { inIhremAmtsbereich := false, notwendig := .offen, andereVerstaendigt := true } = .nein := by
  decide

/-- Wer einen Zuständigkeitsstreit entscheidet. -/
inductive Entscheider where
  /-- § 5 Abs 1: die sachlich in Betracht kommende gemeinsame Oberbehörde. -/
  | gemeinsameOberbehoerde
  /-- Es gibt keine gemeinsame Oberbehörde: Das AVG sagt nicht, wer entscheidet. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 5 Abs 1 AVG: Über Zuständigkeitsstreite zwischen Behörden entscheidet die sachlich in Betracht kommende gemeinsame Oberbehörde (`gemeinsameVorhanden`).
    @key p5/abs1 -/
def streitEntscheider (gemeinsameVorhanden : Bool) : Entscheider :=
  if gemeinsameVorhanden then .gemeinsameOberbehoerde else .nichtGeregelt

/-- **Grenzfälle (§ 5 Abs 1).** -/
theorem streit_entscheider_beispiele :
    streitEntscheider true = .gemeinsameOberbehoerde ∧ streitEntscheider false = .nichtGeregelt := by
  decide

/-- § 5 Abs 2 AVG: „§ 4 Abs. 3 gilt auch in diesem Fall“: Auch während eines Zuständigkeitsstreits dürfen die Behörden bei Gefahr im Verzug im eigenen Amtsbereich handeln.
    @key p5/abs2 -/
def streitNotmassnahmeGedeckt (gefahr : Wertung) (n : Notmassnahme) : Wertung := notmassnahmeGedeckt gefahr n

/-- **Satz (§ 5 Abs 2):** Im Streit gilt für die Notmaßnahme dasselbe wie nach § 4 Abs 3. -/
theorem streit_wie_mehrere (g : Wertung) (n : Notmassnahme) : streitNotmassnahmeGedeckt g n = notmassnahmeGedeckt g n := by
  rfl

/-! ## Zuständigkeit von Amts wegen (§ 6) -/

/-- Wie die Behörde ein Anbringen behandelt. -/
inductive Behandlung where
  /-- Die Behörde ist zuständig und behandelt es. -/
  | selbstBehandeln
  /-- § 6 Abs 1: ohne unnötigen Aufschub auf Gefahr des Einschreiters an die zuständige Stelle weiterleiten. -/
  | weiterleitenAufGefahrDesEinschreiters
  /-- § 6 Abs 1: den Einschreiter an die zuständige Stelle weisen. -/
  | anStelleWeisen
  /-- Ob die Behörde zuständig ist, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Weg, den die Behörde wählt, wenn sie nicht zuständig ist (§ 6 Abs 1: „oder“). -/
inductive Weg where
  | weiterleiten
  | weisen
  deriving DecidableEq, Repr

/-- § 6 Abs 1 AVG: Die Behörde nimmt ihre Zuständigkeit (`zustaendig`, eine Rechtsfrage) von Amts wegen wahr; ist sie nicht zuständig, leitet sie das Anbringen auf Gefahr des
    Einschreiters weiter oder weist den Einschreiter an die zuständige Stelle (`weg`).
    @key p6/abs1 -/
def behandlung (zustaendig : Wertung) (weg : Weg) : Behandlung :=
  match zustaendig with
  | .ja => .selbstBehandeln
  | .nein =>
    match weg with
    | .weiterleiten => .weiterleitenAufGefahrDesEinschreiters
    | .weisen => .anStelleWeisen
  | .offen => .offen

/-- **Satz (§ 6 Abs 1):** Eine feststehend unzuständige Behörde behandelt das Anbringen nie selbst. -/
theorem unzustaendig_nie_selbst (w : Weg) : behandlung .nein w ≠ .selbstBehandeln := by
  cases w <;> decide

/-- **Satz (§ 6 Abs 1):** Eine zuständige Behörde behandelt, gleich welchen Weg sie für den Fall der Unzuständigkeit vorsähe. -/
theorem zustaendig_selbst (w : Weg) : behandlung .ja w = .selbstBehandeln := by
  cases w <;> rfl

/-- **Grenzfälle (alle Ausgänge).** -/
theorem behandlung_beispiele :
    behandlung .nein .weiterleiten = .weiterleitenAufGefahrDesEinschreiters ∧ behandlung .nein .weisen = .anStelleWeisen ∧
    behandlung .offen .weisen = .offen := by
  decide

instance : Verfeinerbar Behandlung := Verfeinerbar.flach Behandlung.offen

/-- **Satz (Monotonie):** Wer die Zuständigkeit entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem behandlung_monoton (w : Weg) : Monoton (fun z => behandlung z w) := by
  intro a a' h
  show behandlung a w = .offen ∨ behandlung a w = behandlung a' w
  rcases h with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr rfl

end AustrianLawLean.AVG.Zustaendigkeit

