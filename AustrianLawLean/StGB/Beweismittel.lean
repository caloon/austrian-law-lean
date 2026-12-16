import AustrianLawLean.Grundlagen.Wertung

/-!
# Beweismittel: Fälschung, Unterdrückung und tätige Reue (§§ 293 bis 296 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgefragt am 15. Dezember 2026), CC BY 4.0. Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 293 (`NOR40234382`), § 294 (`NOR12029843`), § 295 (`NOR40234383`), § 296 (`NOR40234384`).

Das Modul prüft die beiden Vergehen gegen die Beweisführung im Verfahren (Fälschung nach § 293, Unterdrückung nach § 295) und die beiden Strafaufhebungsgründe der tätigen Reue (§ 294, § 296). Der Strafrahmen ist beide Male *Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen*. Das Ergebnis trennt, was der Text trennt: Tatbestand nicht erfüllt, nach einer anderen Strafnorm zu bestrafen (Subsidiarität), tätige Reue (nicht zu bestrafen), strafbar mit Rahmen, offen. „Tatbestand nicht erfüllt“ heißt nie „straflos“. Rechtswidrigkeit, Schuld und Konkurrenzen sind nicht Teil dieses Moduls (Allgemeiner Teil, `StGB.AllgemeinerTeil`).

Zitate (je Absatz wörtlich, RIS, CC BY 4.0):
* **§ 293 Abs 1 StGB:** „Wer ein falsches Beweismittel herstellt oder ein echtes Beweismittel verfälscht, ist, wenn er mit dem Vorsatz handelt, daß das Beweismittel in einem gerichtlichen oder verwaltungsbehördlichen Verfahren, in einem Ermittlungsverfahren nach der Strafprozessordnung, nach der Verordnung (EU) 2017/1939 oder im Verfahren vor einem Untersuchungsausschuss des Nationalrates gebraucht werde, mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen, wenn die Tat nicht nach den §§ 223, 224, 225 oder 230 mit Strafe bedroht ist.“
* **§ 293 Abs 2 StGB:** „Ebenso ist zu bestrafen, wer ein falsches oder verfälschtes Beweismittel in einem gerichtlichen oder verwaltungsbehördlichen Verfahren, in einem Ermittlungsverfahren nach der Strafprozessordnung, nach der Verordnung (EU) 2017/1939 oder im Verfahren vor einem Untersuchungsausschuss des Nationalrates gebraucht.“
* **§ 294 Abs 1 StGB:** „Wegen Fälschung eines Beweismittels (§ 293) ist nicht zu bestrafen, wer freiwillig den Gebrauch des falschen oder verfälschten Beweismittels im Verfahren unterläßt oder verhindert oder die zur Irreführung geeignete Veränderung am Beweismittel vor dessen Verwendung im Verfahren beseitigt.“
* **§ 294 Abs 2 StGB:** „Besteht die Gefahr eines solchen Gebrauches nicht oder ist sie ohne Zutun des Täters beseitigt worden, so ist er nicht zu bestrafen, wenn er sich in Unkenntnis dessen freiwillig und ernstlich bemüht, sie zu beseitigen.“
* **§ 295 StGB:** „Wer ein Beweismittel, das zur Verwendung in einem gerichtlichen oder verwaltungsbehördlichen Verfahren oder in einem Ermittlungsverfahren nach der Strafprozessordnung oder nach der Verordnung (EU) 2017/1939 bestimmt ist und über das er nicht oder nicht allein verfügen darf, vernichtet, beschädigt oder unterdrückt, ist, wenn er mit dem Vorsatz handelt, zu verhindern, daß das Beweismittel im Verfahren gebraucht werde, mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen, wenn die Tat nicht nach den §§ 229 oder 230 mit Strafe bedroht ist.“
* **§ 296 StGB:** „Wegen Unterdrückung eines Beweismittels (§ 295) ist nicht zu bestrafen, wer freiwillig das Beweismittel dem Gericht, der Staatsanwaltschaft, der Europäischen Staatsanwaltschaft, der Verwaltungsbehörde oder der Kriminalpolizei (§ 18 StPO) zu einer Zeit vorlegt, da es bei der zu treffenden Entscheidung oder Verfügung noch berücksichtigt werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 293 (40 Treffer), § 294 (0 Treffer), § 295 (22 Treffer), § 296 (1 Treffer); bei § 293 und § 295 sind mehr als zehn Treffer vorhanden, die übrigen nicht gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 293, OGH **RS0104980** (`ECLI:AT:OGH0002:1996:RS0104980`): »Falsch im Sinne dieser Gesetzesstelle ist ein Beweismittel dann, wenn es bei seinem Gebrauch geeignet ist, die daraus zu ziehenden Schlussfolgerungen in eine falsche Richtung zu lenken, sei es, weil es unecht ist, sei es, weil es einen unrichtigen Inhalt hat.« Das ist die Wertung `Tat293.falsch` (unechtes und inhaltlich unrichtiges Beweismittel gleich behandelt).
* § 293, OGH **RS0103663** (`ECLI:AT:OGH0002:1994:RS0103663`): »Echte Urkunden mit unwahrem Inhalt (sogenannte Lugurkunden) sind Deliktsobjekte des Vergehens der Beweismittelfälschung nach § 293 StGB.« Auslegung zu „falsch“; im Modell steht sie in `Tat293.falsch`.
* § 293, OGH **RS0104974** (`ECLI:AT:OGH0002:1996:RS0104974`): »Aus dem Begriff des verwaltungsbehördlichen Verfahrens, auf den § 293 StGB abstellt, scheidet die Privatwirtschaftsverwaltung aus.« Das begrenzt die Wertung `Tat293.verfahren`.
* § 293, OGH **RS0117739** (`ECLI:AT:OGH0002:2003:RS0117739`): »Unwahre Vorbringen oder Behauptungen von Verfahrensparteien kommen im Allgemeinen nicht als tatbildlich nach § 293 Abs 2 in Betracht, weil sie in der Regel nicht als Beweismittel (geeignet und) bestimmt sind.« Begrenzt „Beweismittel“ (Wertung `Tat293.beweismittel`).
* § 293, OGH **RS0096383** (`ECLI:AT:OGH0002:1994:RS0096383`): Der Beweismittelbegriff umfasse »alles, was dazu dienen kann, ein Gericht oder eine Behörde von der Wahrheit oder Unwahrheit einer Behauptung zu überzeugen«, § 293 schränke aber auf Sachbeweise ein, da nur diese »"hergestellt" oder "verfälscht" werden können.« Ebenfalls zu `Tat293.beweismittel`.
* § 293, OGH **RS0120003** (`ECLI:AT:OGH0002:2005:RS0120003`): »Wenn der Täter des § 293 Abs 2 StGB auch die Beweismittelfälschung nach § 293 Abs 1 StGB zu vertreten hat, wird dieser Tatbestand durch den Schuldspruch nach Abs2 des § 293 StGB zufolge Scheinkonkurrenz verdrängt.« Konkurrenz, nicht modelliert.
* § 293, OGH **RS0120886** (`ECLI:AT:OGH0002:2006:RS0120886`): »Wird mit entsprechendem Vorsatz ein falsches oder verfälschtes Beweismittel zu einem Behörden- oder Prozessbetrug gebraucht, ist ein Beweismittelbetrug gegeben, der § 293 StGB verdrängt (WK-StGB § 147 Rz 44).« Konkurrenz mit § 147, nicht modelliert.
* § 295, OGH **RS0096446** (`ECLI:AT:OGH0002:1993:RS0096446`): »Für die Eignung einer Sache als Tatobjekt im Sinn des § 295 StGB ist allein deren Verwendungsbestimmung als Beweismittel maßgeblich.« Wertung `Tat295.bestimmt`.
* § 295, OGH **RS0096449** (`ECLI:AT:OGH0002:1984:RS0096449`): »Es ist nicht erforderlich, daß im Tatzeitpunkt ein gerichtliches oder verwaltungsbehördliches Verfahren bereits in Gang war, soferne nur der Gegenstand in einem derartigen Verfahren (künftig) als Beweismittel benützt werden sollte.« Daher hat `Tat295` kein Feld „Verfahren anhängig“.
* § 295, OGH **RS0118500** (`ECLI:AT:OGH0002:2004:RS0118500`): Eine gesetzliche Aufbewahrungspflicht für ein nur allfällig stattfindendes Verwaltungsverfahren genüge nicht; es könne »jedenfalls noch nicht von einer Bestimmung dieses Beweismittels in einem solcherart bloß möglichen Verwaltungsverfahren im Sinne des § 295 StGB gesprochen werden«. Begrenzt `Tat295.bestimmt`.
* § 295, OGH **RS0118181** (`ECLI:AT:OGH0002:2003:RS0118181`): »Die alleinige Verfügungsbefugnis erlischt, wenn das Beweismittel beschlagnahmt oder vorläufig sichergestellt wird oder der Täter unter Androhung von Beugemitteln zu dessen Herausgabe aufgefordert wird (§ 143 StPO).« Wertung `Tat295.nichtAlleinVerfuegt`.
* § 295, OGH **RS0128875** (`ECLI:AT:OGH0002:2013:RS0128875`): Wer »bloß die zweckentsprechende Herstellung eines Beweismittels verhindert«, verwirkliche den Tatbestand nicht (Hängen einer Schachtel über die Optik eines Radarmessgeräts). Das ist der Ausgang `Handlung295.andere` (kein Tatbestand).
* § 296, OGH **RS0115039** (`ECLI:AT:OGH0002:2001:RS0115039`): »Der Umstand, dass der Täter zur Rückstellung aufgefordert worden war, vermag die Freiwilligkeit noch nicht auszuschließen.« Zu `Reue296.freiwillig`: Die Aufforderung allein macht nicht unfreiwillig.
* Gelesen, nicht eingearbeitet (Randfragen, Verfahrensrecht oder Nachbarnormen): § 293 RS0118718 (Urkundenunterdrückung nach § 229), RS0133495 (Subsidiarität nach FinStrG), RS0096420 (zu § 311, siehe `Amtsmissbrauch`); § 295 RS0096478, RS0096498, RS0096452, RS0096463 (Einzelheiten zur Verwendungsbestimmung und zum Vorsatz, im Modell nur als Wertung `bestimmt` und `vorsatz`), RS0131006 (nemo tenetur).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 293 Abs 2 nennt kein ausdrückliches Vorsatzerfordernis; nach § 7 Abs 1 StGB ist nur vorsätzliches Handeln strafbar, wenn das Gesetz nichts anderes bestimmt. Das Modell führt `vorsatz` daher für beide Absätze (zu § 7 siehe `StGB.AllgemeinerTeil`).
* § 294 Abs 2 verlangt ein Bemühen „in Unkenntnis dessen“; das Modell führt dafür ein eigenes Feld (`Reue294.unkenntnis`), weil der Text eine Voraussetzung nennt, aber nicht sagt, wie sie sich zur Freiwilligkeit verhält.

## Befunde

* **Gebrauch ist nie nach den §§ 223 bis 230 verdrängt (`gebrauch_ohne_subsidiaritaet`):** Die Subsidiaritätsklausel steht in § 293 Abs 1; für den Gebrauch nach Abs 2 spielt `Tat293.andereStrafbar` keine Rolle.
* **Feststehende Ausschlüsse vor offenen Wertungen (`feststehend_vor_offen`):** Steht ein Tatbestandsmerkmal fest als nicht erfüllt, ist das Ergebnis `keinTatbestand`, auch wenn andere Merkmale offen sind.
* **Tätige Reue hebt nur auf, was strafbar wäre (`reue_nur_bei_strafbar`):** Die Strafaufhebung gilt „wegen Fälschung eines Beweismittels (§ 293)“; ohne Tatbestand gibt es nichts aufzuheben (`keinTatbestand` bleibt).
* **Strafrahmen:** § 293 und § 295 drohen gleich: Freiheitsstrafe bis zu einem Jahr (12 Monate) oder Geldstrafe bis zu 720 Tagessätzen (`rahmenBeweismittel`).

**Annahmen:**
* Alle Begriffe, die der Wortlaut offen lässt (falsch, Beweismittel, Verfahren, Vorsatz, Freiwilligkeit), sind Wertungen des Aufrufers; die Voreinstellung ist `offen`. `.strafbar` setzt ausdrücklich alle ein.
* Der Strafrahmen ist in ganzen Monaten angegeben (Jahr gleich 12 Monate); die Untergrenze 0 heißt: keine besondere Untergrenze.
* Dass die Tat „nicht nach den §§ 223, 224, 225 oder 230 mit Strafe bedroht ist“, ist eine Wertung des Aufrufers (`andereStrafbar`); das Modell prüft die genannten Paragraphen nicht (nicht Teil dieses Pakets).
* Der Katalog der Verfahrensarten (gerichtlich, verwaltungsbehördlich, Ermittlungsverfahren nach StPO, Verordnung (EU) 2017/1939, Untersuchungsausschuss) steht im Wortlaut; das Modell führt ihn als eine Wertung `Tat293.verfahren`, die Zuordnung eines Verfahrens zu einer Art ist Sache des Aufrufers.

## Nicht modelliert

* Konkurrenzen (Scheinkonkurrenz Abs 1 und Abs 2, Beweismittelbetrug), Verfahrensrecht und Beweiswürdigung; Tagessatzhöhe (§ 19 StGB), Verjährung und Beteiligung (§ 12 StGB), die in `StGB.AllgemeinerTeil` stehen oder nicht Teil dieses Pakets sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 293 bis 296 StGB (Beweismittel, Reue), OGH RS0096383, RS0096420, RS0096446, RS0096449, RS0096452, RS0096463, RS0096478, RS0096498, RS0103663, RS0104974, RS0104980, RS0115039, RS0117739, RS0118181, RS0118500, RS0118718, RS0120003, RS0120886, RS0128875, RS0131006, RS0133495 | `gebrauch_ohne_subsidiaritaet`, `feststehend_vor_offen`, `andere_handlung_kein_tatbestand`, `reue_nur_bei_strafbar`, `reue_beispiele`

namespace AustrianLawLean.StGB.Beweismittel

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafrahmen (lokal, schmal): Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0: keine besondere Untergrenze). -/
  vonMonate : Nat
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen (`none`: keine Geldstrafe angedroht). -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Strafrahmen von § 293 und § 295: Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen.
    @key p293/abs1, p293/abs2, p295/t1 -/
def rahmenBeweismittel : Rahmen := ⟨0, 12, some 720⟩

/-- Ergebnis der Prüfung (gemeinsam für §§ 293 bis 296 in diesem Modul). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (nie „straflos“). -/
  | keinTatbestand
  /-- Der Tatbestand ist erfüllt, die Tat ist aber nach einer anderen Strafnorm zu bestrafen (Subsidiaritätsklausel). -/
  | nachAndererNorm
  /-- Wegen tätiger Reue nicht zu bestrafen (§ 294, § 296). -/
  | nichtZuBestrafen
  /-- Strafbar mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Tathandlung nach § 293. -/
inductive Handlung293 where
  /-- Abs 1: ein falsches Beweismittel herstellen. -/
  | herstellen
  /-- Abs 1: ein echtes Beweismittel verfälschen. -/
  | verfaelschen
  /-- Abs 2: ein falsches oder verfälschtes Beweismittel gebrauchen. -/
  | gebrauchen
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 293: Wertungen haben die Voreinstellung `offen`. -/
structure Tat293 where
  /-- Die Tathandlung. -/
  handlung : Handlung293
  /-- Es handelt sich um ein Beweismittel (Sachbeweis, RS0096383, RS0117739; Wertung). -/
  beweismittel : Wertung := .offen
  /-- Das Beweismittel ist falsch oder verfälscht (RS0104980; Wertung). -/
  falsch : Wertung := .offen
  /-- Das Verfahren ist ein gerichtliches, verwaltungsbehördliches (nicht Privatwirtschaftsverwaltung, RS0104974), ein Ermittlungsverfahren
      nach StPO oder nach VO (EU) 2017/1939 oder ein Verfahren vor dem Untersuchungsausschuss (Wertung). -/
  verfahren : Wertung := .offen
  /-- Vorsatz (Abs 1: dass das Beweismittel im Verfahren gebraucht werde; Abs 2: Vorsatz nach § 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Tat ist nach den §§ 223, 224, 225 oder 230 mit Strafe bedroht (nur für Abs 1 maßgebend; Wertung). -/
  andereStrafbar : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 293 Abs 1 und 2: Tatbestand (Beweismittel, falsch, Verfahren, Vorsatz), dann bei Herstellen und Verfälschen die
    Subsidiaritätsklausel („wenn die Tat nicht nach den §§ 223, 224, 225 oder 230 mit Strafe bedroht ist“), dann der Rahmen.
    Ein feststehendes `nein` im Tatbestand schlägt ein offenes Merkmal.
    @key p293/abs1, p293/abs2 -/
def beurteile293 (t : Tat293) : Ergebnis :=
  match und (und t.beweismittel t.falsch) (und t.verfahren t.vorsatz) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match t.handlung with
    | .gebrauchen => .strafbar rahmenBeweismittel
    | _ =>
      match t.andereStrafbar with
      | ja => .nachAndererNorm
      | offen => .offen
      | nein => .strafbar rahmenBeweismittel

/-- Ein Sachverhalt, in dem alle Merkmale von § 293 erfüllt sind (Beispiel). -/
def muster293 (h : Handlung293) : Tat293 :=
  { handlung := h, beweismittel := .ja, falsch := .ja, verfahren := .ja, vorsatz := .ja, andereStrafbar := .nein }

/-- Befund (§ 293, alle Ausgänge): Herstellen, Verfälschen und Gebrauch sind strafbar mit einem Jahr oder 720 Tagessätzen; kein
    Beweismittel, nicht falsch, kein Verfahren oder kein Vorsatz: kein Tatbestand; bei Abs 1 mit §§ 223 bis 230 nach anderer Norm;
    offene Wertung: offen. -/
theorem beispiele293 :
    beurteile293 (muster293 .herstellen) = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile293 (muster293 .verfaelschen) = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile293 (muster293 .gebrauchen) = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile293 { muster293 .herstellen with beweismittel := .nein } = .keinTatbestand ∧
    beurteile293 { muster293 .herstellen with falsch := .nein } = .keinTatbestand ∧
    beurteile293 { muster293 .gebrauchen with verfahren := .nein } = .keinTatbestand ∧
    beurteile293 { muster293 .gebrauchen with vorsatz := .nein } = .keinTatbestand ∧
    beurteile293 { muster293 .herstellen with andereStrafbar := .ja } = .nachAndererNorm ∧
    beurteile293 { muster293 .herstellen with andereStrafbar := .offen } = .offen ∧
    beurteile293 { muster293 .gebrauchen with falsch := .offen } = .offen := by
  decide

/-- **Satz (Gebrauch ohne Subsidiarität):** Beim Gebrauch (Abs 2) ändert `andereStrafbar` das Ergebnis nicht; die Klausel steht nur
    in Abs 1. -/
theorem gebrauch_ohne_subsidiaritaet (t : Tat293) (h : t.handlung = .gebrauchen) (w : Wertung) :
    beurteile293 { t with andereStrafbar := w } = beurteile293 t := by
  unfold beurteile293
  simp [h]

/-- Nicht-Leerheit von `gebrauch_ohne_subsidiaritaet`: Der volle Gebrauchsfall mit zwei verschiedenen Werten von `andereStrafbar`. -/
example : beurteile293 { muster293 .gebrauchen with andereStrafbar := .ja } = beurteile293 { muster293 .gebrauchen with andereStrafbar := .nein } ∧
    beurteile293 { muster293 .gebrauchen with andereStrafbar := .ja } = .strafbar ⟨0, 12, some 720⟩ := by
  decide

/-- **Satz (feststehend vor offen):** Steht fest, dass das Verfahren fehlt (`nein`), ist das Ergebnis `keinTatbestand`, gleich wie
    die anderen Wertungen stehen, auch wenn sie offen sind. -/
theorem feststehend_vor_offen (t : Tat293) (h : t.verfahren = .nein) : beurteile293 t = .keinTatbestand := by
  unfold beurteile293
  cases hb : t.beweismittel <;> cases hf : t.falsch <;> cases hv : t.vorsatz <;> simp [h, und]

/-- Nicht-Leerheit von `feststehend_vor_offen`: Alle übrigen Merkmale offen, das Verfahren fehlt. -/
example : beurteile293 { handlung := .herstellen, verfahren := .nein } = .keinTatbestand := by decide

/-- Die Maßnahme des Täters bei der tätigen Reue nach § 294 Abs 1. -/
inductive Massnahme294 where
  /-- Der Gebrauch des falschen oder verfälschten Beweismittels im Verfahren wird unterlassen. -/
  | gebrauchUnterlassen
  /-- Der Gebrauch wird verhindert. -/
  | gebrauchVerhindert
  /-- Die zur Irreführung geeignete Veränderung wird vor der Verwendung im Verfahren beseitigt. -/
  | veraenderungBeseitigt
  /-- Keine dieser Maßnahmen. -/
  | keine
  deriving DecidableEq, Repr

/-- Sachverhalt der tätigen Reue nach § 294. -/
structure Reue294 where
  /-- Die Maßnahme nach Abs 1. -/
  massnahme : Massnahme294
  /-- Die Maßnahme geschah freiwillig (Wertung). -/
  freiwillig : Wertung := .offen
  /-- Abs 2: Die Gefahr eines Gebrauchs besteht nicht oder ist ohne Zutun des Täters beseitigt worden (Wertung). -/
  gefahrOhneZutunWeg : Wertung := .offen
  /-- Abs 2: Der Täter wusste das nicht (handelt „in Unkenntnis dessen“; Wertung, ein innerer Zustand). -/
  unkenntnis : Wertung := .offen
  /-- Abs 2: Er bemüht sich ernstlich, die Gefahr zu beseitigen (Wertung). -/
  bemuehtErnstlich : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 294: Strafaufhebung wegen tätiger Reue. Abs 1: freiwillig Gebrauch unterlassen, verhindern oder die Veränderung beseitigen.
    Abs 2: besteht die Gefahr nicht oder ist sie ohne Zutun beseitigt, genügt freiwilliges und ernstliches Bemühen in Unkenntnis
    dessen. `ja`: nicht zu bestrafen; `nein`: Reue greift nicht; `offen`: eine Wertung fehlt.
    @key p294/abs1, p294/abs2 -/
def aufhebung294 (r : Reue294) : Wertung :=
  let abs1 := match r.massnahme with
    | .keine => nein
    | _ => r.freiwillig
  let abs2 := und (und r.gefahrOhneZutunWeg r.unkenntnis) (und r.freiwillig r.bemuehtErnstlich)
  oder abs1 abs2

/-- Befund (§ 294): Abs 1 mit freiwilliger Maßnahme hebt auf; Abs 2 nur bei Gefahr ohne Zutun beseitigt, Unkenntnis und ernstlichem Bemühen;
    ohne Maßnahme und ohne Abs 2 keine Aufhebung; offene Freiwilligkeit: offen. -/
theorem beispiele294 :
    aufhebung294 ⟨.gebrauchUnterlassen, .ja, .nein, .nein, .nein⟩ = .ja ∧
    aufhebung294 ⟨.gebrauchVerhindert, .ja, .nein, .nein, .nein⟩ = .ja ∧
    aufhebung294 ⟨.veraenderungBeseitigt, .ja, .nein, .nein, .nein⟩ = .ja ∧
    aufhebung294 ⟨.keine, .ja, .nein, .nein, .ja⟩ = .nein ∧
    aufhebung294 ⟨.gebrauchUnterlassen, .nein, .nein, .nein, .nein⟩ = .nein ∧
    aufhebung294 ⟨.keine, .ja, .ja, .ja, .ja⟩ = .ja ∧
    aufhebung294 ⟨.keine, .ja, .ja, .ja, .nein⟩ = .nein ∧
    aufhebung294 ⟨.keine, .ja, .ja, .nein, .ja⟩ = .nein ∧
    aufhebung294 ⟨.keine, .ja, .nein, .ja, .ja⟩ = .nein ∧
    aufhebung294 ⟨.gebrauchUnterlassen, .offen, .nein, .nein, .nein⟩ = .offen ∧
    aufhebung294 ⟨.keine, .ja, .offen, .ja, .ja⟩ = .offen ∧
    aufhebung294 ⟨.keine, .ja, .ja, .offen, .ja⟩ = .offen := by
  decide

/-- Handlung bei § 295. -/
inductive Handlung295 where
  /-- Vernichten. -/
  | vernichtet
  /-- Beschädigen. -/
  | beschaedigt
  /-- Unterdrücken. -/
  | unterdrueckt
  /-- Eine andere Handlung (etwa bloß die Herstellung eines Beweismittels verhindern, RS0128875): keine Tathandlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 295. -/
structure Tat295 where
  /-- Die Handlung am Beweismittel. -/
  handlung : Handlung295
  /-- Das Beweismittel ist zur Verwendung in einem gerichtlichen oder verwaltungsbehördlichen Verfahren oder einem Ermittlungsverfahren
      bestimmt (RS0096446, RS0118500; Wertung). -/
  bestimmt : Wertung := .offen
  /-- Der Täter darf über das Beweismittel nicht oder nicht allein verfügen (RS0118181; Wertung). -/
  nichtAlleinVerfuegt : Wertung := .offen
  /-- Vorsatz, zu verhindern, dass das Beweismittel im Verfahren gebraucht werde (Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Tat ist nach den §§ 229 oder 230 mit Strafe bedroht (Wertung). -/
  andereStrafbar : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 295: Unterdrückung eines Beweismittels. Tathandlung vernichten, beschädigen, unterdrücken; Tatobjekt bestimmt und nicht allein
    verfügbar; Vorsatz; Subsidiarität gegenüber den §§ 229 und 230.
    @key p295/t1 -/
def beurteile295 (t : Tat295) : Ergebnis :=
  match und (ofBool (decide (t.handlung ≠ .andere))) (und (und t.bestimmt t.nichtAlleinVerfuegt) t.vorsatz) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match t.andereStrafbar with
    | ja => .nachAndererNorm
    | offen => .offen
    | nein => .strafbar rahmenBeweismittel

/-- Ein Sachverhalt, in dem alle Merkmale von § 295 erfüllt sind (Beispiel). -/
def muster295 : Tat295 :=
  { handlung := .vernichtet, bestimmt := .ja, nichtAlleinVerfuegt := .ja, vorsatz := .ja, andereStrafbar := .nein }

/-- Befund (§ 295, alle Ausgänge). -/
theorem beispiele295 :
    beurteile295 muster295 = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile295 { muster295 with handlung := .beschaedigt } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile295 { muster295 with handlung := .unterdrueckt } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile295 { muster295 with handlung := .andere } = .keinTatbestand ∧
    beurteile295 { muster295 with bestimmt := .nein } = .keinTatbestand ∧
    beurteile295 { muster295 with nichtAlleinVerfuegt := .nein } = .keinTatbestand ∧
    beurteile295 { muster295 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile295 { muster295 with andereStrafbar := .ja } = .nachAndererNorm ∧
    beurteile295 { muster295 with andereStrafbar := .offen } = .offen ∧
    beurteile295 { muster295 with bestimmt := .offen } = .offen := by
  decide

/-- **Satz (andere Handlung):** Eine andere Handlung als Vernichten, Beschädigen oder Unterdrücken ergibt nie den Tatbestand, gleich wie
    die Wertungen stehen (RS0128875). -/
theorem andere_handlung_kein_tatbestand (t : Tat295) (h : t.handlung = .andere) : beurteile295 t = .keinTatbestand := by
  unfold beurteile295
  simp [h, ofBool, und]

/-- Nicht-Leerheit von `andere_handlung_kein_tatbestand`: Alle Wertungen offen, die Handlung ist eine andere. -/
example : beurteile295 { handlung := .andere } = .keinTatbestand := by decide

/-- Sachverhalt der tätigen Reue nach § 296. -/
structure Reue296 where
  /-- Der Täter hat das Beweismittel dem Gericht, der Staatsanwaltschaft, der Europäischen Staatsanwaltschaft, der Verwaltungsbehörde
      oder der Kriminalpolizei vorgelegt (Wertung). -/
  vorgelegt : Wertung := .offen
  /-- Freiwillig (RS0115039: eine Aufforderung zur Rückstellung schließt die Freiwilligkeit noch nicht aus; Wertung). -/
  freiwillig : Wertung := .offen
  /-- Zu einer Zeit, da das Beweismittel bei der zu treffenden Entscheidung oder Verfügung noch berücksichtigt werden kann (Wertung). -/
  nochBeruecksichtigbar : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 296: Wer freiwillig das Beweismittel vorlegt, zu einer Zeit, da es noch berücksichtigt werden kann, ist wegen Unterdrückung
    (§ 295) nicht zu bestrafen.
    @key p296/t1 -/
def aufhebung296 (r : Reue296) : Wertung :=
  und r.vorgelegt (und r.freiwillig r.nochBeruecksichtigbar)

/-- Befund (§ 296): Nur Vorlage, freiwillig und noch berücksichtigbar hebt auf. -/
theorem beispiele296 :
    aufhebung296 ⟨.ja, .ja, .ja⟩ = .ja ∧
    aufhebung296 ⟨.nein, .ja, .ja⟩ = .nein ∧
    aufhebung296 ⟨.ja, .nein, .ja⟩ = .nein ∧
    aufhebung296 ⟨.ja, .ja, .nein⟩ = .nein ∧
    aufhebung296 ⟨.ja, .offen, .ja⟩ = .offen ∧
    aufhebung296 ⟨.offen, .ja, .ja⟩ = .offen := by
  decide

/-- Verbindung von § 293 und § 294 oder § 295 und § 296: Ist die Tat strafbar, hebt die Reue sie auf (`ja`), lässt sie bei `nein` bestehen
    oder macht das Ergebnis offen; alle anderen Ergebnisse bleiben. -/
def mitReue (e : Ergebnis) (reue : Wertung) : Ergebnis :=
  match e with
  | .strafbar r =>
    match reue with
    | ja => .nichtZuBestrafen
    | nein => .strafbar r
    | offen => .offen
  | e => e

/-- **Satz (Reue nur bei strafbarer Tat):** Ohne Tatbestand bleibt es bei `keinTatbestand`, gleich wie die Reue ausfällt. -/
theorem reue_nur_bei_strafbar (r : Wertung) : mitReue .keinTatbestand r = .keinTatbestand := by
  rfl

/-- Nicht-Leerheit von `reue_nur_bei_strafbar`: Auch bei voller Reue bleibt ohne Tatbestand `keinTatbestand`, und bei strafbarer Tat wirkt dieselbe Reue. -/
example : mitReue .keinTatbestand (aufhebung294 ⟨.gebrauchVerhindert, .ja, .nein, .nein, .nein⟩) = .keinTatbestand ∧
    mitReue (beurteile293 (muster293 .herstellen)) (aufhebung294 ⟨.gebrauchVerhindert, .ja, .nein, .nein, .nein⟩) = .nichtZuBestrafen := by
  decide

/-- Befund (Reue): Voller Fall von § 293 mit freiwillig verhindertem Gebrauch ist nicht zu bestrafen; ohne Reue strafbar; offene Reue: offen. -/
theorem reue_beispiele :
    mitReue (beurteile293 (muster293 .herstellen)) (aufhebung294 ⟨.gebrauchVerhindert, .ja, .nein, .nein, .nein⟩) = .nichtZuBestrafen ∧
    mitReue (beurteile293 (muster293 .herstellen)) (aufhebung294 ⟨.keine, .ja, .nein, .nein, .nein⟩) = .strafbar ⟨0, 12, some 720⟩ ∧
    mitReue (beurteile293 (muster293 .herstellen)) (aufhebung294 ⟨.gebrauchVerhindert, .offen, .nein, .nein, .nein⟩) = .offen ∧
    mitReue (beurteile295 muster295) (aufhebung296 ⟨.ja, .ja, .ja⟩) = .nichtZuBestrafen ∧
    mitReue (beurteile295 { muster295 with andereStrafbar := .ja }) (aufhebung296 ⟨.ja, .ja, .ja⟩) = .nachAndererNorm := by
  decide

end AustrianLawLean.StGB.Beweismittel
