import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertrag zugunsten Dritter: Recht des Dritten, Zurückweisung und Einwendungen (§§ 881, 882 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 881 (`NOR12018605`), § 882 (`NOR12018606`).

Zitate:
* **§ 881 ABGB:** „(1) Hat sich jemand eine Leistung an einen Dritten versprechen lassen, so kann er fordern, daß an den Dritten geleistet werde. (2) Ob und in welchem Zeitpunkt auch der Dritte unmittelbar das Recht erwirbt, vom Versprechenden Erfüllung zu fordern, ist aus der Vereinbarung und der Natur und dem Zwecke des Vertrages zu beurteilen. Im Zweifel erwirbt der Dritte dieses Recht, wenn die Leistung hauptsächlich ihm zum Vorteile gereichen soll. (3) Das Recht auf die bei einer Gutsabtretung vom Übernehmer zugunsten eines Dritten versprochenen Leistungen gilt mangels anderer Vereinbarung dem Dritten als mit der Übergabe des Gutes erworben.“
* **§ 882 ABGB:** „(1) Weist der Dritte das aus dem Vertrag erworbene Recht zurück, so gilt das Recht als nicht erworben. (2) Einwendungen aus dem Vertrage stehen dem Versprechenden auch gegen den Dritten zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §881"` (188 Treffer, die ersten zehn mit Text gelesen), `"ABGB §882"` (10 Treffer, alle gelesen). Nicht abgefragt: die übrigen 178 Treffer, VwGH und VfGH.
* **§ 881, OGH RS0017137** (`ECLI:AT:OGH0002:1980:RS0017137`, 16 Entscheidungen, zuletzt 2026): »Ob, unter welchen Voraussetzungen und in welchem Zeitpunkt auch der Dritte unmittelbar das Recht erwirbt, vom Versprechenden die Erfüllung des zu seinen Gunsten abgegebenen Versprechens zu fordern, hängt von dem - aus der Vereinbarung und der Natur und dem Zweck des Vertrages zu ermittelnden - Parteiwillen ab«. Das stützt die Gliederung des Abs 2 im Modell: zuerst die Wertung `unmittelbarerErwerbVereinbart`, erst bei Zweifel die Zweifelsregel.
* **§ 881, OGH RS0017113** (`ECLI:AT:OGH0002:1982:RS0017113`, 14 Entscheidungen, zuletzt 2026): »Ob ein echter Vertrag zugunsten Dritter vorliegt ist eine Auslegungsfrage, wobei der mit dem Vertrag verfolgte Zweck ein wichtiges objektives Element darstellt.«
* **§ 881, OGH RS0133352** (`ECLI:AT:OGH0002:2020:RS0133352`, 2 Entscheidungen, zuletzt 2026): »Der Versprechensempfänger und der Versprechende können den Anspruch des Dritten von vornherein als widerruflich und/oder abänderbar ausgestalten.« **RS0017143** (`ECLI:AT:OGH0002:1980:RS0017143`, 2 Entscheidungen, zuletzt 2026): Von der zugunsten des Dritten getroffenen Vereinbarung könne keiner der übrigen Vertragspartner ohne dessen Zustimmung abgehen. Widerruflichkeit und Abänderbarkeit sind nicht modelliert; beide Sätze sind im Wortlaut nicht enthalten.
* **§ 881, OGH RS0017078** (`ECLI:AT:OGH0002:1977:RS0017078`, 18 Entscheidungen, zuletzt 2025): Bei Ausübung des Optionsrechtes werde das im Voraus bestimmte Schuldverhältnis in Geltung gesetzt; bei einem Vertrag zugunsten Dritter erwerbe der Dritte mit diesem Zeitpunkt sein unmittelbares Recht. Das ist ein Beispiel für „in welchem Zeitpunkt“ in Abs 2.
* **§ 881, OGH RS0015148, RS0017118, RS0083797, RS0017049, RS0014090** (je gelesen): Pfandbestellung zugunsten des Gläubigers (RS0015148), Teilbarkeit des Schadenersatzanspruchs (RS0017118), Fideikommiss-Eintragung (RS0083797), Schutzpflichten (RS0017049), Verzicht durch Vertrag zugunsten Dritter (RS0014090). Nicht modelliert.
* **§ 882, OGH RS0110762** (`ECLI:AT:OGH0002:1998:RS0110762`, 5 Entscheidungen, zuletzt 2023): »Bei einem Vertrag zugunsten Dritter ist der Begünstigte auf sein Zurückweisungsrecht nach § 882 ABGB beschränkt«. Weitere Folgen dieser Beschränkung im Grundbuchsrecht nicht modelliert.
* **§ 882, OGH RS0023679** (`ECLI:AT:OGH0002:1964:RS0023679`, 1 Entscheidung, 1964): »Der Versprechende kann dem Dritten gegenüber nur Einwendungen aus dem Vertrag mit dem Versprechensempfänger und dem Verhältnis zwischen ihm und dem Dritten erheben, nicht aber aus dem Verhältnis zwischen Versprechensempfänger und Drittem.« **RS0026165** (`ECLI:AT:OGH0002:1961:RS0026165`, 2 Entscheidungen, 1995): »Dem Versprechenden stehen gegenüber dem Dritten alle aus dem Deckungsverhältnis selbst entspringenden Einwendungen jederzeit an.« Der Wortlaut nennt nur Einwendungen „aus dem Vertrage“; das Modell trifft zu anderen Einwendungen keine Aussage.
* **§ 882, OGH RS0017142** (`ECLI:AT:OGH0002:1983:RS0017142`, 4 Entscheidungen, zuletzt 1996) und **RS0103617** (`ECLI:AT:OGH0002:1996:RS0103617`, 1 Entscheidung, 1996): Bei einem unechten Vertrag zugunsten Dritter unterliege die Aufrechnung des Schuldners mit Gegenforderungen gegen den Gläubiger »nicht der Beschränkung des § 882 Abs 2 ABGB auf solche aus dem Vertrag«; in der Regel dürfe der Schuldner mit einer nicht im Vertrag zugunsten des Dritten begründeten Forderung nicht aufrechnen.
* **§ 882, OGH RS0013961, RS0029448, RS0053109, RS0017063, RS0023889** (je gelesen): Vertrag mit Schutzwirkung zugunsten Dritter (RS0013961, RS0029448), Schiedsklausel gegenüber dem Dritten (RS0053109), befreiende Verträge (RS0017063), Unwiderruflichkeit nach Annahme (RS0023889). Nicht modelliert.

## Spannungen

* § 881 Abs 2 verlangt die Beurteilung „aus der Vereinbarung und der Natur und dem Zwecke des Vertrages“; die Rechtsprechung nennt das eine Auslegungsfrage (RS0017113, RS0017137). Das Modell nimmt das Ergebnis als Wertung (`ja`, `nein`, `offen`) und wertet nicht selbst.
* § 882 Abs 2 sagt „Einwendungen aus dem Vertrage stehen dem Versprechenden auch gegen den Dritten zu“. Die Rechtsprechung nennt auch Einwendungen aus dem Verhältnis zwischen Versprechendem und Drittem (RS0023679) und nimmt die Aufrechnung bei unechtem Vertrag zugunsten Dritter von der Beschränkung aus (RS0017142). Das Modell setzt `stehtGegenDritten .sonstige = none` und sagt dazu nichts; ob das eine Erweiterung oder nur eine andere Einordnung der Einwendungen ist, wurde nicht entschieden.
* Widerruflichkeit und Abänderbarkeit des Rechts des Dritten (RS0133352, RS0017143) stehen nicht im Wortlaut und sind nicht modelliert.

## Befunde

* **§ 881 Abs 2: Im Zweifel erwirbt der Dritte das Recht, wenn die Leistung hauptsächlich ihm zum Vorteil gereichen soll (`zweifelsregel`); steht die Vereinbarung fest, entscheidet sie (`vereinbarung_geht_vor`); bleibt Zweifel und gereicht die Leistung nicht hauptsächlich dem Dritten zum Vorteil, trifft der Absatz keine Aussage (`zweifel_ohne_vorteil_keine_aussage`).**
* **§ 882 Abs 1: Weist der Dritte das Recht zurück, gilt es als nicht erworben, gleich wie die Wertungen stehen (`zurueckweisung_geht_vor`).**
* **§ 881 Abs 1: Der Versprechensempfänger kann in jedem Ausgang fordern, dass an den Dritten geleistet werde (`empfaenger_kann_immer`); der Dritte kann nur fordern, wenn er das Recht erwirbt (`dritter_kann_nach_erwerb`, `dritter_im_zweifel_und_nicht`).**
* **§ 881 Abs 3: Bei der Gutsabtretung erwirbt der Dritte mangels anderer Vereinbarung mit der Übergabe des Gutes; eine andere Vereinbarung geht vor (`gutsabtretung_uebergabe`).**
* **§ 882 Abs 2: Einwendungen aus dem Vertrag stehen dem Versprechenden auch gegen den Dritten zu; über sonstige Einwendungen sagt der Absatz nichts (`einwendungen_gegen_dritten`).**
* **Nicht-Leerheit:** `erwerb_beispiele` (alle sechs Ausgänge).

**Annahmen:** (1) Ob der Dritte das Recht zurückgewiesen hat, ob eine Gutsabtretung vorliegt und der Zeitpunkt der Übergabe und einer anderen Vereinbarung sind Tatsachen und Eingaben. (2) Der unmittelbare Erwerb nach Vereinbarung, Natur und Zweck und der hauptsächliche Vorteil des Dritten sind Wertungen (`ja`, `nein`, `offen`). (3) `keineAussage` heißt: Die Zweifelsregel greift nicht und der Absatz sagt nichts; es heißt nicht „erwirbt nicht“. (4) Zeitpunkte sind Zahlen auf einer frei gewählten Zeitachse, keine Kalenderdaten.

## Nicht modelliert

* § 881: Auslegung des Parteiwillens, echter und unechter Vertrag zugunsten Dritter (RS0017113), Widerruflichkeit und Abänderbarkeit (RS0133352, RS0017143), Option (RS0017078), Verzicht (RS0014090), Vertrag mit Schutzwirkung zugunsten Dritter (siehe § 882, RS0013961).
* § 882: Zurückweisung im Einzelnen (Form, Frist), Einwendungen aus dem Deckungsverhältnis und Aufrechnung (RS0026165, RS0017142, RS0103617), Schiedsklausel (RS0053109), Grundbuch (RS0110762).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 881, 882 ABGB, OGH RS0017137, RS0023679, RS0017142 | `zweifelsregel`, `zurueckweisung_geht_vor`, `gutsabtretung_uebergabe`, `einwendungen_gegen_dritten`

namespace AustrianLawLean.ABGB.VertragZugunstenDritter

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Recht des Dritten (§§ 881, 882 ABGB) -/

/-- Wer fordert (§ 881 Abs 1 und 2). -/
inductive Rolle where
  /-- Der Versprechensempfänger („hat sich jemand eine Leistung an einen Dritten versprechen lassen“). -/
  | versprechensempfaenger
  /-- Der Dritte, zu dessen Gunsten versprochen wurde. -/
  | dritter
  deriving DecidableEq, Repr

/-- Die Lage eines Vertrages zugunsten Dritter. Keine Voreinstellungen. -/
structure Lage where
  /-- Aus der Vereinbarung und der Natur und dem Zweck des Vertrages ergibt sich, dass der Dritte unmittelbar das Recht erwirbt, vom
      Versprechenden Erfüllung zu fordern (Wertung; `offen` heißt: es bleibt Zweifel). -/
  unmittelbarerErwerbVereinbart : Wertung
  /-- Die Leistung soll hauptsächlich dem Dritten zum Vorteil gereichen (Wertung). -/
  hauptsaechlichVorteilDritter : Wertung
  /-- Der Dritte hat das aus dem Vertrag erworbene Recht zurückgewiesen (§ 882 Abs 1). -/
  zurueckgewiesen : Bool
  deriving DecidableEq, Repr

/-- Ob der Dritte das Recht unmittelbar erwirbt. -/
inductive Erwerb where
  /-- Der Dritte erwirbt das Recht (aus Vereinbarung, Natur und Zweck). -/
  | erwirbt
  /-- Der Dritte erwirbt es im Zweifel, weil die Leistung hauptsächlich ihm zum Vorteil gereichen soll (Abs 2 Satz 2). -/
  | erwirbtImZweifel
  /-- Der Dritte erwirbt das Recht nicht unmittelbar. -/
  | erwirbtNicht
  /-- Zweifel, und die Zweifelsregel greift nicht: Abs 2 sagt dann nichts. -/
  | keineAussage
  /-- Es hängt an offenen Wertungen. -/
  | offen
  /-- Das Recht gilt als nicht erworben, weil der Dritte es zurückgewiesen hat (§ 882 Abs 1). -/
  | alsNichtErworben
  deriving DecidableEq, Repr

/-- § 881 Abs 2 und § 882 Abs 1. Die Zurückweisung geht vor; sonst entscheidet die Vereinbarung nach Natur und Zweck, im Zweifel
    die Zweifelsregel. -/
def Lage.erwerb (l : Lage) : Erwerb :=
  if l.zurueckgewiesen then .alsNichtErworben
  else match l.unmittelbarerErwerbVereinbart with
    | .ja => .erwirbt
    | .nein => .erwirbtNicht
    | .offen =>
      match l.hauptsaechlichVorteilDritter with
      | .ja => .erwirbtImZweifel
      | .nein => .keineAussage
      | .offen => .offen

/-- **Befund (§ 881 Abs 2):** Im Zweifel erwirbt der Dritte das Recht, wenn die Leistung hauptsächlich ihm zum Vorteil gereichen soll. -/
theorem zweifelsregel : (Lage.mk .offen .ja false).erwerb = .erwirbtImZweifel := by decide

/-- **Befund (§ 881 Abs 2):** Steht die Vereinbarung fest, ist die Zweifelsregel ohne Bedeutung. -/
theorem vereinbarung_geht_vor (h : Wertung) :
    (Lage.mk .ja h false).erwerb = .erwirbt ∧ (Lage.mk .nein h false).erwerb = .erwirbtNicht := by
  cases h <;> decide

/-- **Befund (§ 881 Abs 2):** Bleibt Zweifel und gereicht die Leistung nicht hauptsächlich dem Dritten zum Vorteil, trifft die Zweifelsregel
    nicht zu und der Absatz sagt nichts (nicht „erwirbt nicht“). -/
theorem zweifel_ohne_vorteil_keine_aussage : (Lage.mk .offen .nein false).erwerb = .keineAussage := by decide

/-- **Befund (§ 882 Abs 1):** Weist der Dritte das Recht zurück, gilt es als nicht erworben, gleich wie die Wertungen stehen. -/
theorem zurueckweisung_geht_vor (a b : Wertung) : (Lage.mk a b true).erwerb = .alsNichtErworben := by
  simp [Lage.erwerb]

/-- **Befund (§ 881 Abs 2, Nicht-Leerheit):** Jeder Ausgang kommt vor. -/
theorem erwerb_beispiele :
    (Lage.mk .ja .nein false).erwerb = .erwirbt ∧ (Lage.mk .offen .ja false).erwerb = .erwirbtImZweifel ∧
    (Lage.mk .nein .ja false).erwerb = .erwirbtNicht ∧ (Lage.mk .offen .nein false).erwerb = .keineAussage ∧
    (Lage.mk .offen .offen false).erwerb = .offen ∧ (Lage.mk .ja .ja true).erwerb = .alsNichtErworben := by
  decide

/-- § 881 Abs 1: Kann die Person fordern, dass an den Dritten geleistet werde? Der Versprechensempfänger stets; ob auch der Dritte
    unmittelbar fordern kann, folgt aus Abs 2 (`none`: offen oder keine Aussage). -/
def kannLeistungAnDrittenFordern (r : Rolle) (e : Erwerb) : Option Bool :=
  match r with
  | .versprechensempfaenger => some true
  | .dritter =>
    match e with
    | .erwirbt => some true
    | .erwirbtImZweifel => some true
    | .erwirbtNicht => some false
    | .alsNichtErworben => some false
    | .keineAussage => none
    | .offen => none

/-- **Befund (§ 881 Abs 1):** Der Versprechensempfänger kann in jedem Ausgang fordern, dass an den Dritten geleistet werde. -/
theorem empfaenger_kann_immer (e : Erwerb) : kannLeistungAnDrittenFordern .versprechensempfaenger e = some true := rfl

/-- **Befund (§ 881 Abs 2, § 882 Abs 1):** Der Dritte kann nur fordern, wenn er das Recht erwirbt; weist er es zurück, kann er es nicht. -/
theorem dritter_kann_nach_erwerb :
    kannLeistungAnDrittenFordern .dritter .erwirbt = some true ∧ kannLeistungAnDrittenFordern .dritter .alsNichtErworben = some false ∧
    kannLeistungAnDrittenFordern .dritter .keineAussage = none := by
  decide

/-- **Befund (§ 881 Abs 2):** Im Zweifel kann der Dritte fordern; erwirbt er das Recht nicht, kann er es nicht; bei offenem Erwerb ist es offen. -/
theorem dritter_im_zweifel_und_nicht :
    kannLeistungAnDrittenFordern .dritter .erwirbtImZweifel = some true ∧ kannLeistungAnDrittenFordern .dritter .erwirbtNicht = some false ∧
    kannLeistungAnDrittenFordern .dritter .offen = none := by
  decide

/-- Zeitpunkt des Rechtserwerbs bei der Gutsabtretung (§ 881 Abs 3): mangels anderer Vereinbarung mit der Übergabe des Gutes. Ohne
    Gutsabtretung folgt der Zeitpunkt aus der Vereinbarung (Abs 2): `none`. `anderer` ist ein vereinbarter anderer Zeitpunkt. -/
def erwerbszeitpunkt (gutsabtretung : Bool) (anderer : Option Nat) (uebergabe : Nat) : Option Nat :=
  if gutsabtretung then some (anderer.getD uebergabe) else none

/-- **Befund (§ 881 Abs 3):** Bei der Gutsabtretung erwirbt der Dritte mangels anderer Vereinbarung mit der Übergabe; eine andere Vereinbarung geht vor. -/
theorem gutsabtretung_uebergabe (u : Nat) :
    erwerbszeitpunkt true none u = some u ∧ erwerbszeitpunkt true (some (u + 3)) u = some (u + 3) ∧ erwerbszeitpunkt false none u = none := by
  simp [erwerbszeitpunkt]

/-- Einwendungen des Versprechenden gegen den Dritten (§ 882 Abs 2). -/
inductive Einwendung where
  /-- Einwendung aus dem Vertrag (zwischen Versprechendem und Versprechensempfänger). -/
  | ausDemVertrag
  /-- Sonstige Einwendung (zum Beispiel aus dem Verhältnis des Versprechensempfängers zum Dritten). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 882 Abs 2: Einwendungen aus dem Vertrag stehen dem Versprechenden auch gegen den Dritten zu. `none` bei sonstigen Einwendungen: Abs 2
    trifft keine Aussage. -/
def stehtGegenDritten : Einwendung → Option Bool
  | .ausDemVertrag => some true
  | .sonstige => none

/-- **Befund (§ 882 Abs 2):** Einwendungen aus dem Vertrag stehen dem Versprechenden auch gegen den Dritten zu; über sonstige sagt Abs 2 nichts. -/
theorem einwendungen_gegen_dritten :
    stehtGegenDritten .ausDemVertrag = some true ∧ stehtGegenDritten .sonstige = none := by
  decide

end AustrianLawLean.ABGB.VertragZugunstenDritter
