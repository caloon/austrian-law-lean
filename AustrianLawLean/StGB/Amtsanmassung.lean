import AustrianLawLean.Grundlagen.Wertung

/-!
# Amtsanmaßung und Erschleichung eines Amtes (§§ 314, 315 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgefragt am 15. Dezember 2026), CC BY 4.0. Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 314 (`NOR12029864`), § 315 (`NOR40173738`).

Das Modul prüft die beiden Delikte des Dreiundzwanzigsten Abschnitts: Amtsanmaßung (§ 314, bis zu sechs Monaten oder 360 Tagessätzen, in zwei gleichwertigen Fällen) und Erschleichung eines Amtes (§ 315, bis zu einem Jahr oder 720 Tagessätzen). Das Ergebnis trennt Tatbestand nicht erfüllt, nach anderer Norm (Verdrängung nach der Rechtsprechung), strafbar mit Rahmen und offen; „Tatbestand nicht erfüllt“ ist nie „straflos“.

Zitate (je Absatz wörtlich, RIS, CC BY 4.0):
* **§ 314 StGB:** „Wer sich die Ausübung eines öffentlichen Amtes anmaßt oder, ohne dazu befugt zu sein, eine Handlung vornimmt, die nur kraft eines öffentlichen Amtes vorgenommen werden darf, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 315 StGB:** „Wer wissentlich eine zur Übertragung eines öffentlichen Amtes berufene Stelle über eine Tatsache täuscht, die nach einem Gesetz oder einer Rechtsverordnung die Übertragung eines bestimmten öffentlichen Amtes ausschließen würde, und dadurch bewirkt, daß ihm dieses Amt übertragen wird, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 314 (8 Treffer, alle gelesen), § 315 (3 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 314, OGH **RS0096414** (`ECLI:AT:OGH0002:1990:RS0096414`): »Rechtliche Gleichwertigkeit der beiden Deliktsfälle des § 314 StGB.« Das Modell behandelt beide Fälle mit demselben Rahmen (`Fall314`).
* § 314, OGH **RS0096393** (`ECLI:AT:OGH0002:1949:RS0096393`): »§ 314 StGB erster Deliktsfall verlangt die Vornahme einer Handlung, die sich als Ausübung des angemaßten Amtes darstellt; das bloße Auftreten als Beamter ohne einer (scheinbaren) "Amtshandlung" stellt daher den Tatbestand nicht her.« Wertung `Amtsanmassung.amtshandlung`.
* § 314, OGH **RS0096410** (`ECLI:AT:OGH0002:1992:RS0096410`): »Amtsanmaßung verlangt nicht, daß sich der Täter selbst ausdrücklich als Beamter bezeichnet; konkludentes Erwecken des Eindruckes, Beamter zu sein und als solcher eine "Amtshandlung" vorzunehmen, genügt.« Ebenfalls `amtshandlung`.
* § 314, OGH **RS0096413** (`ECLI:AT:OGH0002:1979:RS0096413`): »§ 314 StGB zweiter Deliktsfall verlangt die unbefugte Vornahme einer den Trägern eines öffentlichen Amtes vorbehaltenen Handlung, ohne daß sich der Täter für einen (hierzu befugten) Beamten ausgibt.« Wertung `Amtsanmassung.vorbehalteneHandlung`.
* § 314, OGH **RS0096416** (`ECLI:AT:OGH0002:1990:RS0096416`): Es komme nicht darauf an, »ob der von einer scheinbaren Amtshandlung Betroffene der Täuschung über die Ausübung eines öffentlichen Amtes (erster Fall) oder über die Nichtbefugnis zur Vornahme einer Handlung, die nur kraft eines öffentlichen Amtes vorgenommen werden kann (zweiter Fall), unterliegt«. Daher kein Feld für die Täuschung des Betroffenen.
* § 314, OGH **RS0095955** (`ECLI:AT:OGH0002:1989:RS0095955`): Der Tatbestand der Amtsanmaßung trete »stets zu Gunsten des Verbrechens des Mißbrauchs der Amtsgewalt zurück, wenn ein Beamter mit Schädigungsvorsatz die Grenzen seiner örtlichen, sachlichen oder funktionellen Zuständigkeit wissentlich überschreitet«. Wertung `Amtsanmassung.verdraengt`.
* § 314, OGH **RS0094635** (`ECLI:AT:OGH0002:1993:RS0094635`): »Die Betrugsqualifikation nach § 147 Abs 1 Z 3 StGB verdrängt als Spezialnorm das Vergehen der Amtsanmaßung nach § 314 StGB.« Ebenfalls `verdraengt`.
* § 314, OGH **RS0095478** (`ECLI:AT:OGH0002:1984:RS0095478`): Eine von einem Beamten vorgetäuschte Amtshandlung begründe weder Amtsmissbrauch noch nütze er dabei eine durch seine Amtstätigkeit gebotene Gelegenheit aus; Anwendungsfall zur Abgrenzung, nicht modelliert (Strafschärfung in `Amtsmissbrauch`, § 313).
* § 315, OGH **RS0096419** (`ECLI:AT:OGH0002:1981:RS0096419`): »§ 315 StGB schützt nicht das Vermögen (des Staates), sondern den öffentlichen Dienst, der von fachlich oder charakterlich ungeeigneten Organwaltern verschont bleiben soll.« Daher hat `Erschleichung` kein Vermögensfeld.
* § 315, OGH **RS0094481** (`ECLI:AT:OGH0002:1981:RS0094481`): Bei einer durch Täuschung bewirkten Anstellung zu einem öffentlichen Amt, für die beim Anstellungswerber eine Voraussetzung nicht gegeben ist, könne nicht von einer durch höheren Gehaltsbezug entstandenen tätergewollten Vermögensschädigung gesprochen werden; »Es kommt jedoch eine Beurteilung als Erschleichung eines Amtes nach § 315 StGB in Betracht.« Ein Anwendungsfall.
* Gelesen, nicht eingearbeitet: § 315 RS0094023 (Anstellungsbetrug in der Privatwirtschaft, kein Amt).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 314 nennt keine Subsidiaritätsklausel; die Verdrängung durch § 302 und § 147 Abs 1 Z 3 ergibt sich nur aus der Rechtsprechung (RS0095955, RS0094635). Das Modell führt sie als Wertung `verdraengt` und nennt sie ausdrücklich als Rechtsprechung, nicht als Wortlaut.
* § 314 nennt den Vorsatz nicht; § 7 Abs 1 StGB verlangt ihn; das Modell führt `vorsatz` als Wertung (für beide Fälle).

## Befunde

* **Zwei gleichwertige Fälle (`beide_faelle_gleich`):** Der erste und der zweite Fall von § 314 ergeben denselben Rahmen (RS0096414).
* **Bloßes Auftreten genügt nicht (`auftreten_ohne_amtshandlung`):** Fehlt die Handlung, die sich als Ausübung des angemaßten Amtes darstellt, ist der erste Fall nicht erfüllt, gleich wie die übrigen Wertungen stehen (RS0096393).
* **Verdrängung ist nicht Straflosigkeit (`verdraengt_ist_nicht_straflos`):** Bei Verdrängung nach der Rechtsprechung lautet das Ergebnis `nachAndererNorm`, nie `keinTatbestand`.
* **Annahmen:** Wertungen mit Voreinstellung `offen`; Rahmen in ganzen Monaten.

## Nicht modelliert

* Die Beamteneigenschaft (§ 74), Beteiligung, Konkurrenzen im Einzelnen, Verjährung, Tagessatzhöhe und die Frage, welche Stelle zur Übertragung eines bestimmten Amtes berufen ist (Wertung `Erschleichung.stelleBerufen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 314, 315 StGB (Amtsanmaßung, Erschleichung eines Amtes), OGH RS0094023, RS0094481, RS0094635, RS0095478, RS0095955, RS0096393, RS0096410, RS0096413, RS0096414, RS0096416, RS0096419 | `beide_faelle_gleich`, `auftreten_ohne_amtshandlung`, `verdraengt_ist_nicht_straflos`

namespace AustrianLawLean.StGB.Amtsanmassung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafrahmen (lokal, schmal): Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0: keine besondere Untergrenze). -/
  vonMonate : Nat
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (nie „straflos“). -/
  | keinTatbestand
  /-- Der Tatbestand ist erfüllt, die Tat wird aber nach der Rechtsprechung durch eine andere Norm verdrängt. -/
  | nachAndererNorm
  /-- Strafbar mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die beiden Fälle des § 314. -/
inductive Fall314 where
  /-- Erster Fall: sich die Ausübung eines öffentlichen Amtes anmaßen. -/
  | anmassen
  /-- Zweiter Fall: ohne befugt zu sein eine Handlung vornehmen, die nur kraft eines öffentlichen Amtes vorgenommen werden darf. -/
  | vorbehalteneHandlung
  /-- Ein anderes Verhalten. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 314. -/
structure Amtsanmassung where
  /-- Der Fall. -/
  fall : Fall314
  /-- Erster Fall: Der Täter nimmt eine Handlung vor, die sich als Ausübung des angemaßten Amtes darstellt (RS0096393, RS0096410; Wertung). -/
  amtshandlung : Wertung := .offen
  /-- Zweiter Fall: Die Handlung darf nur kraft eines öffentlichen Amtes vorgenommen werden, und der Täter ist dazu nicht befugt (RS0096413; Wertung). -/
  vorbehalteneHandlung : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Tat wird nach der Rechtsprechung durch § 302 oder § 147 Abs 1 Z 3 verdrängt (RS0095955, RS0094635; Wertung). -/
  verdraengt : Wertung := .offen
  deriving DecidableEq, Repr

/-- Strafrahmen von § 314: Freiheitsstrafe bis zu sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen.
    @key p314/t1 -/
def rahmen314 : Rahmen := ⟨0, 6, some 360⟩

/-- § 314: Tatbestand (je nach Fall Amtshandlung beziehungsweise vorbehaltene Handlung, dazu Vorsatz), dann Verdrängung nach der Rechtsprechung, sonst Rahmen.
    @key p314/t1 -/
def beurteile314 (a : Amtsanmassung) : Ergebnis :=
  let merkmal : Wertung :=
    match a.fall with
    | .anmassen => a.amtshandlung
    | .vorbehalteneHandlung => a.vorbehalteneHandlung
    | .andere => nein
  match und merkmal a.vorsatz with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match a.verdraengt with
    | ja => .nachAndererNorm
    | offen => .offen
    | nein => .strafbar rahmen314

/-- Ein Sachverhalt, in dem der erste Fall von § 314 erfüllt ist (Beispiel). -/
def muster314 : Amtsanmassung :=
  { fall := .anmassen, amtshandlung := .ja, vorbehalteneHandlung := .nein, vorsatz := .ja, verdraengt := .nein }

/-- Befund (§ 314, alle Ausgänge). -/
theorem beispiele314 :
    beurteile314 muster314 = .strafbar ⟨0, 6, some 360⟩ ∧
    beurteile314 { muster314 with fall := .vorbehalteneHandlung, amtshandlung := .nein, vorbehalteneHandlung := .ja } = .strafbar ⟨0, 6, some 360⟩ ∧
    beurteile314 { muster314 with fall := .andere } = .keinTatbestand ∧
    beurteile314 { muster314 with amtshandlung := .nein } = .keinTatbestand ∧
    beurteile314 { muster314 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile314 { muster314 with verdraengt := .ja } = .nachAndererNorm ∧
    beurteile314 { muster314 with verdraengt := .offen } = .offen ∧
    beurteile314 { muster314 with amtshandlung := .offen } = .offen := by
  decide

/-- **Satz (zwei gleichwertige Fälle, RS0096414):** Beide Fälle ergeben bei erfüllter Wertung denselben Rahmen. -/
theorem beide_faelle_gleich :
    beurteile314 { muster314 with fall := .anmassen } =
    beurteile314 { muster314 with fall := .vorbehalteneHandlung, amtshandlung := .nein, vorbehalteneHandlung := .ja } := by
  decide

/-- **Satz (bloßes Auftreten, RS0096393):** Im ersten Fall ist ohne Handlung, die sich als Ausübung des Amtes darstellt, der Tatbestand nicht erfüllt, gleich wie die übrigen Wertungen stehen. -/
theorem auftreten_ohne_amtshandlung (a : Amtsanmassung) (hf : a.fall = .anmassen) (h : a.amtshandlung = .nein) : beurteile314 a = .keinTatbestand := by
  unfold beurteile314
  simp [hf, h, und]

/-- Nicht-Leerheit von `auftreten_ohne_amtshandlung`: Alle übrigen Wertungen offen, keine Amtshandlung. -/
example : beurteile314 { fall := .anmassen, amtshandlung := .nein } = .keinTatbestand := by decide

/-- Nicht-Leerheit von `beide_faelle_gleich`: Ein anderes Verhalten ergibt dagegen etwas anderes, die Gleichheit ist also nicht trivial. -/
example : beurteile314 { muster314 with fall := .andere } ≠ beurteile314 muster314 := by decide

/-- **Satz (Verdrängung ist nicht Straflosigkeit):** Bei erfüllten Merkmalen und Verdrängung ist das Ergebnis `nachAndererNorm`, nie `keinTatbestand`. -/
theorem verdraengt_ist_nicht_straflos :
    beurteile314 { muster314 with verdraengt := .ja } ≠ .keinTatbestand := by
  decide

/-- Nicht-Leerheit von `verdraengt_ist_nicht_straflos`: Ohne Verdrängung ist die Tat strafbar, mit Verdrängung `nachAndererNorm`. -/
example : beurteile314 { muster314 with verdraengt := .nein } = .strafbar ⟨0, 6, some 360⟩ ∧
    beurteile314 { muster314 with verdraengt := .ja } = .nachAndererNorm := by decide

/-- Sachverhalt zu § 315. -/
structure Erschleichung where
  /-- Die getäuschte Stelle ist zur Übertragung eines öffentlichen Amtes berufen (Wertung). -/
  stelleBerufen : Wertung := .offen
  /-- Der Täter täuscht sie wissentlich über eine Tatsache (Wertung). -/
  taeuschtWissentlich : Wertung := .offen
  /-- Die Tatsache würde nach einem Gesetz oder einer Rechtsverordnung die Übertragung eines bestimmten öffentlichen Amtes ausschließen (Wertung). -/
  schliesstAmtAus : Wertung := .offen
  /-- Dadurch wird dem Täter dieses Amt übertragen (Wertung). -/
  amtUebertragen : Wertung := .offen
  deriving DecidableEq, Repr

/-- Strafrahmen von § 315: Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen.
    @key p315/t1 -/
def rahmen315 : Rahmen := ⟨0, 12, some 720⟩

/-- § 315: Wissentliche Täuschung einer zur Übertragung berufenen Stelle über eine amtsausschließende Tatsache, durch die dem Täter das Amt übertragen wird.
    @key p315/t1 -/
def beurteile315 (e : Erschleichung) : Ergebnis :=
  match und (und e.stelleBerufen e.taeuschtWissentlich) (und e.schliesstAmtAus e.amtUebertragen) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja => .strafbar rahmen315

/-- Befund (§ 315, alle Ausgänge). -/
theorem beispiele315 :
    beurteile315 ⟨.ja, .ja, .ja, .ja⟩ = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile315 ⟨.nein, .ja, .ja, .ja⟩ = .keinTatbestand ∧
    beurteile315 ⟨.ja, .nein, .ja, .ja⟩ = .keinTatbestand ∧
    beurteile315 ⟨.ja, .ja, .nein, .ja⟩ = .keinTatbestand ∧
    beurteile315 ⟨.ja, .ja, .ja, .nein⟩ = .keinTatbestand ∧
    beurteile315 ⟨.ja, .ja, .ja, .offen⟩ = .offen := by
  decide

end AustrianLawLean.StGB.Amtsanmassung
