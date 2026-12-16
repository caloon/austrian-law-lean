import AustrianLawLean.Grundlagen.Wertung

/-!
# Abtretung und Schuldner: Zahlung an den bisherigen Gläubiger, Anerkenntnis, Zessionsverbot (§§ 1395, 1396, 1396a ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1395 (`NOR12019140`), § 1396 (`NOR12019141`), § 1396a (`NOR40070133`, Überschrift „Zessionsverbot“). Begriff und Gegenstand der Abtretung stehen im Modul ABGB.Zession, die Haftung des Überträgers im Modul ABGB.ZessionHaftung.

Zitate:
* **§ 1395 ABGB:** „Durch den Abtretungsvertrag entsteht nur zwischen dem Ueberträger (Cedent) und dem Uebernehmer der Forderung (Cessionar); nicht aber zwischen dem Letzten und dem übernommenen Schuldner (Cessus) eine neue Verbindlichkeit. Daher ist der Schuldner, so lange ihm der Uebernehmer nicht bekannt wird, berechtiget, den ersten Gläubiger zu bezahlen, oder sich sonst mit ihm abzufinden.“
* **§ 1396 ABGB:** „Dieses kann der Schuldner nicht mehr, so bald ihm der Uebernehmer bekannt gemacht worden ist; allein es bleibt ihm das Recht, seine Einwendungen gegen die Forderung anzubringen. Hat er die Forderung gegen den redlichen Uebernehmer für richtig erkannt; so ist er verbunden, denselben als seinen Gläubiger zu befriedigen.“
* **§ 1396a ABGB:** „(1) Eine Vereinbarung, dass eine Geldforderung zwischen Unternehmern aus unternehmerischen Geschäften nicht abgetreten werden darf (Zessionsverbot), ist nur verbindlich, wenn sie im Einzelnen ausgehandelt worden ist und den Gläubiger unter Berücksichtigung aller Umstände des Falles nicht gröblich benachteiligt. Auch ein solches Zessionsverbot steht der Wirksamkeit einer Abtretung aber nicht entgegen; sobald die Abtretung und der Übernehmer dem Schuldner bekannt gemacht worden sind, kann dieser nicht mehr mit schuldbefreiender Wirkung an den Überträger leisten, es sei denn, dass ihm dabei nur leichte Fahrlässigkeit zur Last fällt. (2) Rechte des Schuldners gegen den Überträger wegen der Verletzung eines verbindlichen Zessionsverbots bleiben unberührt, sie können aber gegen die Forderung nicht eingewendet werden. Der Übernehmer haftet dem Schuldner nicht allein deshalb, weil er das Zessionsverbot gekannt hat. (3) Die Abs. 1 und 2 gelten nicht für Zessionsverbote, die zwischen einer juristischen Person des öffentlichen Rechts oder einer von dieser gegründeten Einrichtung und einem Förderungswerber vereinbart werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §1395" --text --anzahl 10`: 89 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1396: 92 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1396a: 1 Treffer, gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0032954** (`ECLI:AT:OGH0002:1980:RS0032954`, 1 Ob 538/80 und weitere, zuletzt 1 Ob 166/24d): »Zweifel über eine erfolgte Zession bewirken, daß der Schuldner seinem ursprünglichen Gläubiger mit schuldbefreiender Wirkung zahlen darf.« Siehe Spannungen.
* **OGH RS0032911** (`ECLI:AT:OGH0002:1963:RS0032911`, 2 Ob 170/63 und weitere, zuletzt 1 Ob 166/24d): Ein Ersatzpflichtiger, der von der Leistung des Kaskoversicherers nicht rechtzeitig Kenntnis erlangt hat und sich mit dem Geschädigten abgefunden hat, müsse nicht neuerlich an den Legalzessionar zahlen; bloßes Wissenmüssen komme nicht in Betracht. Nicht modelliert.
* **OGH RS0032780** (`ECLI:AT:OGH0002:1980:RS0032780`, 1 Ob 675/80 und weitere, zuletzt 2 Ob 87/25w): Liegt eine Zession vor, sei die Forderung aus dem Vermögen des Zedenten ausgeschieden, und der Zedent sei nicht mehr berechtigt, den Schuldner im eigenen Namen auf Zahlung zu klagen. **RS0032667** (`ECLI:AT:OGH0002:1989:RS0032667`, zuletzt 2 Ob 87/25w): Bei der stillen Abtretung sei der Zedent im eigenen Namen forderungslegitimiert. Nicht modelliert.
* **OGH RS0014071** (`ECLI:AT:OGH0002:1980:RS0014071`, 1 Ob 675/80 und weitere, zuletzt 7 Ob 95/25h): Nach der Empfangstheorie sei eine Erklärung zugekommen, wenn sie so in den Lebensbereich des Adressaten gelangt ist, dass die Kenntnisnahme unter normalen Umständen erwartet werden kann. Nicht modelliert.
* **OGH RS0032740** (`ECLI:AT:OGH0002:1986:RS0032740`, 6 Ob 561/86 und weitere, zuletzt 17 Ob 1/26k): »Die Rechtsstellung des Schuldners darf durch die Abtretung nicht verschlechtert werden.« **RS0032783** (`ECLI:AT:OGH0002:1982:RS0032783`, zuletzt 17 Ob 1/26k): Der Schuldner könne dem Zessionar auch Forderungen gegen den Zedenten entgegensetzen, soweit sie vor der Zession entstanden sind und er sie bei Abgabe eines Anerkenntnisses nicht kannte. **RS0032790** (`ECLI:AT:OGH0002:1980:RS0032790`, zuletzt 17 Ob 1/26k): Auch eine im Zeitpunkt der Abtretung erst bedingt entstandene Gegenforderung könne aufgerechnet werden. Nicht modelliert.
* **OGH RS0032781** (`ECLI:AT:OGH0002:1983:RS0032781`, 8 Ob 158/82, zuletzt 10 Ob 29/25z): Der abgetretene Schuldner könne Einwendungen aus dem Verhältnis zwischen Zedent und Zessionar nur geltend machen, soweit dadurch die Gläubigerstellung des Zessionars in Frage gestellt wird; er könne sich nicht auf ein noch nicht ausgeübtes Rücktritts- oder Anfechtungsrecht berufen. **RS0032652** (`ECLI:AT:OGH0002:1983:RS0032652`, zuletzt 10 Ob 29/25z): Der Zessionar müsse den Rechtsgrund der Zession nennen und beweisen, wenn der Schuldner die Wirksamkeit der Abtretung wegen Fehlens eines tauglichen Titels bestreitet. Nicht modelliert.
* **OGH RS0121030** (`ECLI:AT:OGH0002:2006:RS0121030`, 6 Ob 113/06w, 9 Ob 34/12h): Zessionsverbote, die vor dem 1. 6. 2005 vereinbart wurden, blieben zwischen Gläubiger und Schuldner verbindlich und drittwirksam; ein davor vereinbartes Verbot habe nur dann relative Wirkung, wenn es sich auf nach diesem Zeitpunkt entstandene Forderungen bezieht. Übergangsrecht, nicht modelliert.

## Spannungen

### Zweifel über die Zession erlauben nach der Rechtsprechung die Zahlung an den bisherigen Gläubiger
**Art:** Ergänzung

**Wortlaut:** § 1395 Satz 2 „Daher ist der Schuldner, so lange ihm der Uebernehmer nicht bekannt wird, berechtiget, den ersten Gläubiger zu bezahlen, oder sich sonst mit ihm abzufinden.“ (`NOR12019140`), § 1396 Satz 1 „Dieses kann der Schuldner nicht mehr, so bald ihm der Uebernehmer bekannt gemacht worden ist“ (`NOR12019141`): Der Wortlaut knüpft an die Kenntnis des Übernehmers, nicht an Zweifel darüber.

**Rechtsprechung:** OGH RS0032954 (`ECLI:AT:OGH0002:1980:RS0032954`): »Zweifel über eine erfolgte Zession bewirken, daß der Schuldner seinem ursprünglichen Gläubiger mit schuldbefreiender Wirkung zahlen darf.«

**Modell:** `LesartBekanntmachung` führt beide: Ist die Kenntnis des Übernehmers zweifelhaft (`offen`), sagt der Wortlaut nichts, die Rechtsprechung erlaubt die befreiende Zahlung. Die Lesarten weichen genau bei offener Kenntnis ab (`lesarten_bekanntmachung_weichen_nur_ab`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1396a Abs 1 Satz 1 sagt „ist nur verbindlich, wenn“; das ist eine notwendige Bedingung. Ob sie genügt, sagt der Wortlaut nicht; das Modell nimmt an, dass das Verbot unter den genannten Voraussetzungen verbindlich ist (Annahme 1).
* § 1396a Abs 1 Satz 2 sagt „nur leichte Fahrlässigkeit“; ob auch das Fehlen jedes Verschuldens gemeint ist, sagt der Wortlaut nicht. Das Modell behandelt „kein Verschulden“ wie leichte Fahrlässigkeit (die Schwelle ist leichte Fahrlässigkeit).
* § 1396a Abs 1 Satz 1 sagt „unter Berücksichtigung aller Umstände des Falles“ und „gröblich benachteiligt“; das Modell nimmt das als Wertung (Eingabe).
* § 1396 Satz 2 sagt „redlichen Uebernehmer“; die Redlichkeit ist Eingabe (Tatsache).
* § 1396 Satz 1 sagt „bekannt gemacht“, § 1395 Satz 2 „bekannt wird“; das Modell behandelt beides als Kenntnis des Schuldners vom Übernehmer. Zum Zugang einer Erklärung siehe RS0014071 (nicht modelliert).

## Befunde

* **§§ 1395, 1396: Solange dem Schuldner der Übernehmer nicht bekannt ist, darf er an den bisherigen Gläubiger befreiend leisten (`unbekannt_darf_zahlen`); nach der Bekanntmachung nicht mehr (`bekannt_ohne_verbot_nie_befreit`), im Zweifel nach der Rechtsprechung doch (`lesarten_bekanntmachung_weichen_nur_ab`); ein Schuldner, der die Forderung gegenüber dem redlichen Übernehmer anerkannt hat, muss ihn befriedigen (`anerkenntnis_gdw`).**
* **§ 1396a: Das Verbot ist verbindlich, wenn es im Anwendungsbereich liegt, ausgehandelt ist und nicht gröblich benachteiligt (`verbot_verbindlich_gdw`); steht fest, dass es nicht ausgehandelt ist, ist es nicht verbindlich, auch wenn die Benachteiligung offen ist (`nicht_ausgehandelt_nicht_verbindlich`); ein Förderungsverbot der öffentlichen Hand liegt außerhalb (`foerderung_ausserhalb`); die Abtretung ist trotz Verbot wirksam (`abtretung_trotz_verbot_gdw`); nach Bekanntmachung befreit die Leistung an den Überträger bei einem verbindlichen Verbot nur bei höchstens leichter Fahrlässigkeit (`verbindliches_verbot_leichte_fahrlaessigkeit`).**

**Annahmen:** (1) Ein Zessionsverbot im Anwendungsbereich von Abs 1 ist verbindlich, wenn es ausgehandelt ist und nicht gröblich benachteiligt. (2) Die Kenntnis des Schuldners vom Übernehmer ist Wertung (`offen`: zweifelhaft). (3) Die Verschuldensgrade sind drei (kein, leicht, schwerer); schwerer umfasst grobe Fahrlässigkeit und Vorsatz.

## Nicht modelliert

* § 1395: die Einzelheiten des Zugangs (RS0014071), der Zahlungen an einen Legalzessionar (RS0032911), die Rechtsstellung des Zedenten bei stiller Abtretung und Klage (RS0032780, RS0032667), der Beweis des Rechtsgrundes (RS0032652).
* § 1396: die Einwendungen des Schuldners im Einzelnen (Satz 1 „seine Einwendungen“), besonders Aufrechnung und Einwendungen aus dem Verhältnis Zedent und Zessionar (RS0032783, RS0032790, RS0032781), die Verschlechterung der Stellung des Schuldners (RS0032740).
* § 1396a: der Anwendungsbereich im Einzelnen („Unternehmer“, „unternehmerischen Geschäften“, „Geldforderung“), die Rechte des Schuldners gegen den Überträger (Abs 2), die Haftung des Übernehmers wegen Kenntnis des Verbots (Abs 2 Satz 2), das Übergangsrecht (RS0121030).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1395, 1396, 1396a ABGB, OGH RS0032954, RS0032911 | `unbekannt_darf_zahlen`, `lesarten_bekanntmachung_weichen_nur_ab`, `verbot_verbindlich_gdw`, `abtretung_trotz_verbot_gdw`

namespace AustrianLawLean.ABGB.ZessionSchuldner

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Zahlung an den bisherigen Gläubiger (§§ 1395, 1396 ABGB, § 1396a Abs 1 Satz 2 ABGB) -/

/-- Verschuldensgrad des Schuldners bei der Leistung an den Überträger (§ 1396a Abs 1 Satz 2): kein, leichte Fahrlässigkeit oder schwerer (grobe Fahrlässigkeit, Vorsatz). -/
inductive Verschulden where
  | keines
  | leicht
  | schwerer
  deriving DecidableEq, Repr

/-- Fällt dem Schuldner höchstens leichte Fahrlässigkeit zur Last? -/
def hoechstensLeicht : Verschulden → Bool
  | .keines => true
  | .leicht => true
  | .schwerer => false

/-- Zwei Lesarten zu §§ 1395, 1396: Wortlaut (Kenntnis des Übernehmers) und Rechtsprechung (RS0032954: Zweifel über die Zession erlauben die Zahlung an den bisherigen Gläubiger). -/
inductive LesartBekanntmachung where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ergebnis zum Zessionsverbot nach § 1396a Abs 1 Satz 1: verbindlich, nicht verbindlich, offen oder außerhalb des Anwendungsbereichs von Abs 1 (§ 1396a trifft dann keine Aussage). -/
inductive Verbindlichkeit where
  | verbindlich
  | nichtVerbindlich
  | offen
  | ausserhalb
  deriving DecidableEq, Repr

/-- Kann der Schuldner mit schuldbefreiender Wirkung an den bisherigen Gläubiger leisten? `bekannt`: Ist dem Schuldner der Übernehmer bekannt (`ja`), nicht bekannt (`nein`) oder zweifelhaft (`offen`)?
    Solange der Übernehmer nicht bekannt ist: ja (§ 1395); nach Bekanntmachung: nein (§ 1396 Satz 1), außer bei einem verbindlichen Zessionsverbot und höchstens leichter Fahrlässigkeit
    (§ 1396a Abs 1 Satz 2). `none`: nicht entschieden. -/
def befreiendLeisten (l : LesartBekanntmachung) (bekannt : Wertung) (verbot : Verbindlichkeit) (v : Verschulden) : Option Bool :=
  match bekannt with
  | nein => some true
  | ja =>
    match verbot with
    | .verbindlich => some (hoechstensLeicht v)
    | .offen => none
    | .nichtVerbindlich => some false
    | .ausserhalb => some false
  | offen =>
    match l with
    | .wortlaut => none
    | .rechtsprechung => some true

/-- **Befund (§ 1395 Satz 2):** Solange dem Schuldner der Übernehmer nicht bekannt ist, darf er dem ersten Gläubiger mit befreiender Wirkung zahlen. -/
theorem unbekannt_darf_zahlen (l : LesartBekanntmachung) (vb : Verbindlichkeit) (v : Verschulden) :
    befreiendLeisten l nein vb v = some true := by
  rfl

/-- **Befund (§ 1396 Satz 1):** Nach der Bekanntmachung kann der Schuldner ohne verbindliches Zessionsverbot nicht mehr befreiend an den bisherigen Gläubiger zahlen. -/
theorem bekannt_ohne_verbot_nie_befreit (l : LesartBekanntmachung) (vb : Verbindlichkeit) (v : Verschulden)
    (h : vb = .nichtVerbindlich ∨ vb = .ausserhalb) : befreiendLeisten l ja vb v = some false := by
  cases vb <;> simp_all [befreiendLeisten]

/-- **Befund (§ 1396a Abs 1 Satz 2):** Bei bekanntgemachter Abtretung und verbindlichem Zessionsverbot befreit die Leistung an den Überträger genau bei höchstens leichter Fahrlässigkeit. -/
theorem verbindliches_verbot_leichte_fahrlaessigkeit (l : LesartBekanntmachung) (v : Verschulden) :
    befreiendLeisten l ja .verbindlich v = some true ↔ v ≠ .schwerer := by
  cases v <;> simp [befreiendLeisten, hoechstensLeicht]

/-- **Befund (Spannung zu §§ 1395, 1396):** Die Lesarten weichen genau ab, wenn die Kenntnis des Übernehmers zweifelhaft ist. -/
theorem lesarten_bekanntmachung_weichen_nur_ab (b : Wertung) (vb : Verbindlichkeit) (v : Verschulden) :
    befreiendLeisten .wortlaut b vb v ≠ befreiendLeisten .rechtsprechung b vb v ↔ b = offen := by
  cases b <;> cases vb <;> cases v <;> simp [befreiendLeisten, hoechstensLeicht]

/-- § 1396 Satz 2: Hat der Schuldner die Forderung gegen den redlichen Übernehmer für richtig erkannt, ist er verbunden, ihn als seinen Gläubiger zu befriedigen (`some true`); sonst sagt der Wortlaut
    nichts (`none`). -/
def mussUebernehmerBefriedigen (forderungAnerkannt uebernehmerRedlich : Bool) : Option Bool :=
  if forderungAnerkannt && uebernehmerRedlich then some true else none

/-- **Befund (§ 1396 Satz 2):** Befriedigen muss der Schuldner den Übernehmer genau bei Anerkenntnis gegenüber dem redlichen Übernehmer. -/
theorem anerkenntnis_gdw (a r : Bool) : mussUebernehmerBefriedigen a r = some true ↔ (a = true ∧ r = true) := by
  cases a <;> cases r <;> simp [mussUebernehmerBefriedigen]

/-! ## Zessionsverbot (§ 1396a ABGB) -/

/-- Ein Zessionsverbot: Es wird zwischen Unternehmern (`zwischenUnternehmern`) über eine Geldforderung (`geldforderung`) aus unternehmerischen Geschäften (`unternehmerischesGeschaeft`) vereinbart; es ist
    im Einzelnen ausgehandelt (`ausgehandelt`) und benachteiligt den Gläubiger gröblich (`groeblichBenachteiligt`, Wertung) oder nicht; es wird zwischen einer juristischen Person des öffentlichen Rechts
    und einem Förderungswerber vereinbart (`foerderung`, Abs 3). -/
structure Zessionsverbot where
  zwischenUnternehmern : Bool
  geldforderung : Bool
  unternehmerischesGeschaeft : Bool
  ausgehandelt : Bool
  groeblichBenachteiligt : Wertung
  foerderung : Bool
  deriving DecidableEq, Repr

/-- Liegt das Verbot im Anwendungsbereich von Abs 1 und 2 (Unternehmer, Geldforderung, unternehmerisches Geschäft, kein Förderungsverbot nach Abs 3)? -/
def imAnwendungsbereich (z : Zessionsverbot) : Bool :=
  z.zwischenUnternehmern && z.geldforderung && z.unternehmerischesGeschaeft && !z.foerderung

/-- § 1396a Abs 1 Satz 1: Das Verbot ist verbindlich, wenn es ausgehandelt ist und den Gläubiger nicht gröblich benachteiligt. Außerhalb des Anwendungsbereichs trifft die Norm keine Aussage;
    ist es nicht ausgehandelt, ist es nicht verbindlich, gleich wie die Benachteiligung ausfällt. -/
def verbotVerbindlich (z : Zessionsverbot) : Verbindlichkeit :=
  if !imAnwendungsbereich z then .ausserhalb
  else if !z.ausgehandelt then .nichtVerbindlich
  else match z.groeblichBenachteiligt with
    | ja => .nichtVerbindlich
    | nein => .verbindlich
    | offen => .offen

/-- **Befund (§ 1396a Abs 1 Satz 1):** Das Verbot ist genau verbindlich, wenn es im Anwendungsbereich liegt, ausgehandelt ist und feststeht, dass es nicht gröblich benachteiligt. -/
theorem verbot_verbindlich_gdw (z : Zessionsverbot) :
    verbotVerbindlich z = .verbindlich ↔
      (imAnwendungsbereich z = true ∧ z.ausgehandelt = true ∧ z.groeblichBenachteiligt = nein) := by
  rcases z with ⟨a, b, c, d, e, f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> simp [verbotVerbindlich, imAnwendungsbereich]

/-- **Befund (§ 1396a Abs 1 Satz 1):** Steht fest, dass das Verbot nicht ausgehandelt ist, ist es nicht verbindlich, auch wenn die gröbliche Benachteiligung offen ist. -/
theorem nicht_ausgehandelt_nicht_verbindlich (z : Zessionsverbot) (h : imAnwendungsbereich z = true) (n : z.ausgehandelt = false) :
    verbotVerbindlich z = .nichtVerbindlich := by
  simp [verbotVerbindlich, h, n]

/-- **Befund (§ 1396a Abs 3):** Ein Zessionsverbot zwischen einer juristischen Person des öffentlichen Rechts und einem Förderungswerber liegt außerhalb von Abs 1 und 2. -/
theorem foerderung_ausserhalb (z : Zessionsverbot) (h : z.foerderung = true) : verbotVerbindlich z = .ausserhalb := by
  simp [verbotVerbindlich, imAnwendungsbereich, h]

/-- § 1396a Abs 1 Satz 2: Auch ein solches Zessionsverbot steht der Wirksamkeit einer Abtretung nicht entgegen (`some true`); außerhalb des Anwendungsbereichs sagt die Norm nichts (`none`). -/
def abtretungTrotzVerbotWirksam (z : Zessionsverbot) : Option Bool :=
  if imAnwendungsbereich z then some true else none

/-- **Befund (§ 1396a Abs 1 Satz 2):** Die Abtretung ist trotz Verbot genau im Anwendungsbereich als wirksam bestimmt. -/
theorem abtretung_trotz_verbot_gdw (z : Zessionsverbot) :
    abtretungTrotzVerbotWirksam z = some true ↔ imAnwendungsbereich z = true := by
  cases h : imAnwendungsbereich z <;> simp [abtretungTrotzVerbotWirksam, h]

/-- Beispiele: Der Schuldner kennt den Übernehmer noch nicht: Zahlung befreit; kennt ihn und leistet bei einem verbindlichen Verbot mit leichter Fahrlässigkeit: befreit, mit schwererer Schuld: nicht;
    zweifelhafte Kenntnis: Wortlaut keine Antwort, Rechtsprechung befreit. Ein ausgehandeltes Verbot zwischen Unternehmern ohne gröbliche Benachteiligung ist verbindlich, ein nicht ausgehandeltes nicht,
    ein Förderungsverbot liegt außerhalb. -/
theorem zessionsverbot_beispiele :
    befreiendLeisten .wortlaut nein .ausserhalb .schwerer = some true ∧
    befreiendLeisten .wortlaut ja .verbindlich .leicht = some true ∧ befreiendLeisten .wortlaut ja .verbindlich .schwerer = some false ∧
    befreiendLeisten .wortlaut ja .nichtVerbindlich .keines = some false ∧
    befreiendLeisten .wortlaut offen .ausserhalb .keines = none ∧ befreiendLeisten .rechtsprechung offen .ausserhalb .keines = some true ∧
    mussUebernehmerBefriedigen true true = some true ∧ mussUebernehmerBefriedigen true false = none ∧
    verbotVerbindlich ⟨true, true, true, true, nein, false⟩ = .verbindlich ∧
    verbotVerbindlich ⟨true, true, true, false, offen, false⟩ = .nichtVerbindlich ∧
    verbotVerbindlich ⟨true, true, true, true, offen, false⟩ = .offen ∧
    verbotVerbindlich ⟨true, true, true, true, ja, false⟩ = .nichtVerbindlich ∧
    verbotVerbindlich ⟨true, true, true, true, nein, true⟩ = .ausserhalb ∧
    abtretungTrotzVerbotWirksam ⟨true, true, true, true, nein, false⟩ = some true := by
  decide

end AustrianLawLean.ABGB.ZessionSchuldner
