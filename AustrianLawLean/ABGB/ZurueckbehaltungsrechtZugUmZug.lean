import AustrianLawLean.ABGB.BesitzerRechte
import AustrianLawLean.ABGB.Pfandrecht
import AustrianLawLean.Grundlagen.Wertung



/-!
# Zurückbehaltungsrecht (Retentionsrecht): Voraussetzungen, Zug um Zug und Abwendung (§ 471 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 471 (`NOR12018199`), Überschrift „Von dem Retentions-Rechte“. Den Aufwandersatz des Besitzers (§§ 331 ff) behandelt `BesitzerRechte`, das Pfandrecht `ABGB.Pfandrecht`; dieses Modul regelt nur das Zurückbehaltungsrecht des § 471.

Zitate:
* **§ 471 ABGB:** „(1) Wer zur Herausgabe einer Sache verpflichtet ist, kann sie zur Sicherung seiner fälligen Forderungen wegen des für die Sache gemachten Aufwandes oder des durch die Sache ihm verursachten Schadens mit der Wirkung zurückbehalten, daß er zur Herausgabe nur gegen die Zug um Zug zu bewirkende Gegenleistung verurteilt werden kann. (2) Die Ausübung des Zurückbehaltungsrechtes kann durch Sicherheitsleistung abgewendet werden; Sicherheitsleistung durch Bürgen ist ausgeschlossen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text: § 471 (81 Treffer): die ersten zehn gelesen. Nicht abgefragt: die übrigen 71 Treffer, VwGH und VfGH.
* **§ 471, OGH RS0011499** (`ECLI:AT:OGH0002:1958:RS0011499`, zuletzt 9 Ob 57/25k): »Das Bestehen eines Zurückbehaltungsrechtes ist nicht von Amts wegen wahrzunehmen. Es ist vielmehr Sache des Beklagten, dem Herausgabeanspruch des Klägers die Einwendung entgegenzusetzen, daß er an der Sache ein Zurückbehaltungsrecht ausübe.« Im Modell: `verurteilung471`, `nicht_von_amts_wegen`.
* **§ 471, OGH RS0011525** (`ECLI:AT:OGH0002:1959:RS0011525`): »Eine Sicherheitsleistung im Sinn des § 471 ABGB kann nicht durch Auswechseln von Bestandteilen erbracht werden.« Im Modell: `abgewendet471`, `bestandteile_keine_sicherheit`. Der Rechtssatz betrifft die Sicherheitsleistung, nicht die Gutgläubigkeit des Reparateurs.
* **§ 471, OGH RS0011507** (`ECLI:AT:OGH0002:1975:RS0011507`): Das Retentionsrecht des Werkstätteninhabers für die Reparaturkosten eines Autos, das ohne Einwilligung des Eigentümers von einem Dritten in Reparatur gegeben wurde, komme gegenüber dem die Herausgabe fordernden Eigentümer nur zur Geltung, wenn der Reparateur in Ansehung der Befugnis des Auftraggebers gutgläubig war. Im Modell: `wirktGegenEigentuemer` (der Rechtssatz sagt „nur“, also eine notwendige Bedingung).
* **§ 471, OGH RS0011487** (`ECLI:AT:OGH0002:1926:RS0011487`): »Zurückbehaltungsrecht an einer Liegenschaft wegen Aufwendungen für sie. Zu den Aufwendungen gehört der für die Liegenschaft gezahlte Kaufpreis.« Siehe Spannungen.
* **§ 471, OGH RS0010234** (`ECLI:AT:OGH0002:1990:RS0010234`): »Die Höhe des Aufwandersatzes kann nicht aus der Vorschrift des § 471 ABGB abgeleitet werden, sie ergibt sich aus dem jeweiligen Rechtstitel des Besitzers, etwa aus den Vorschriften der §§ 331 ff ABGB.« Das Zurückbehaltungsrecht sei zweifach begrenzt: durch die Höhe und durch den verbliebenen Wert der getätigten Aufwendungen. Nicht modelliert (Höhe des Aufwandersatzes: `BesitzerRechte`).
* **§ 471, OGH RS0011518** (`ECLI:AT:OGH0002:1992:RS0011518`): »Das Zurückbehaltungsrecht hat auch der unredliche Besitzer, soweit dem nicht § 1440 ABGB entgegensteht.« Er dürfe es nur zugunsten des Ersatzes jenes notwendigen Aufwandes ausüben, der noch fortwirkt. **RS0011489**: Der Verwahrer könne die Zurückstellung nicht unter Berufung auf ein ihm zustehendes Zurückbehaltungsrecht verweigern. **RS0011529**: Ein vertragliches Zurückbehaltungsrecht habe rein obligatorischen Charakter. **RS0016632**, **RS0011490**: Reparatur von Leasing- und Vorbehaltsgut, Vertrauensschutz gegenüber dem Eigentümer. Nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder ausdrücklich liest:**
* § 471 Abs 1: „wegen des für die Sache gemachten Aufwandes“ sagt nicht, was Aufwand ist; die Höhe und der Rechtsgrund des Aufwandersatzes ergeben sich nach RS0010234 aus dem Titel des Besitzers, nicht aus § 471. Das Modell nimmt den Grund der Forderung als Eingabe (`Forderungsgrund`).
* § 471 Abs 1: „fälligen Forderungen“: Das Modell fordert die Fälligkeit der Forderung des Zurückbehaltenden (`forderungFaellig`); die Fälligkeit der Herausgabepflicht ist nicht verlangt.
* § 471 Abs 2 schließt nur die Sicherheit durch Bürgen aus; welche andere Sicherheit genügt und in welcher Höhe, sagt der Wortlaut nicht. „Ausreichend“ ist ein unbestimmter Rechtsbegriff und im Modell eine Wertung der Eingabe (`ausreichend` in `abgewendet471`); ist sie offen, bleibt die Verurteilung offen (`offene_sicherheit_offen`).
* § 471 Abs 1 nennt den Kaufpreis einer Liegenschaft und andere Forderungen nicht. Das Modell liest das als Schweigen des Wortlauts (`keineAussage`), nicht als „besteht nicht“: Zurückbehaltungsrechte aus anderem Rechtsgrund (UGB, Vertrag) bleiben unberührt (`wortlaut_schweigt_kaufpreis_und_andere`, `ohne_recht_keine_aussage`). Ebenso gibt § 471 bei fehlender Herausgabepflicht oder nicht fälliger Forderung das Recht nicht; das Modell sagt dann nur `keineAussage`.
* § 471 Abs 1 spricht vom Verurteilen „Zug um Zug“; ob das Gericht die Gegenleistung selbst bestimmt, regelt § 471 nicht (die Höhe der Gegenleistung ist nicht modelliert).

### Kaufpreis einer Liegenschaft als Aufwand
**Art:** Ergänzung

**Wortlaut:** § 471 Abs 1 ABGB: „wegen des für die Sache gemachten Aufwandes oder des durch die Sache ihm verursachten Schadens“ (`NOR12018199`).

**Rechtsprechung:** OGH RS0011487 (`ECLI:AT:OGH0002:1926:RS0011487`): »Zurückbehaltungsrecht an einer Liegenschaft wegen Aufwendungen für sie. Zu den Aufwendungen gehört der für die Liegenschaft gezahlte Kaufpreis.«

**Modell:** Der Wortlaut nennt Aufwand für die Sache und Schaden durch die Sache; der Kaufpreis ist darin nicht ausdrücklich genannt. Die Rechtsprechung zählt ihn bei der Liegenschaft zu den Aufwendungen. `Lesart471` führt beide Lesarten; sie weichen nur beim Kaufpreis einer Liegenschaft ab (`lesarten_471_weichen_nur_ab`, `beispiele_zurueckbehaltung`).

## Befunde

* **§ 471 Abs 1: Das Zurückbehaltungsrecht gibt § 471, wenn eine Herausgabepflicht und eine fällige Forderung wegen Aufwands für die Sache oder Schadens durch die Sache zusammenkommen (`besteht_wortlaut_gdw`); zum Kaufpreis einer Liegenschaft und zu anderen Forderungen schweigt der Wortlaut (`wortlaut_schweigt_kaufpreis_und_andere`), die Rechtsprechung zählt den Kaufpreis zum Aufwand (`lesarten_471_weichen_nur_ab`).**
* **§ 471 Abs 1: Verurteilt wird nur Zug um Zug, wenn das Recht besteht, eingewendet und die Abwendung durch Sicherheit verneint wurde (`zug_um_zug_gdw`); ohne Einwendung wird ohne Gegenleistung verurteilt (`nicht_von_amts_wegen`); nennt § 471 den Grund nicht, trifft er keine Aussage (`ohne_recht_keine_aussage`).**
* **§ 471 Abs 2: Eine Bürgschaft wendet die Zurückbehaltung nie ab (`buergschaft_wendet_nicht_ab`), das Auswechseln von Bestandteilen ebenso wenig (`bestandteile_keine_sicherheit`); eine ausreichende sachliche Sicherheit beendet die Wirkung (`sicherheit_wendet_ab`), eine offene Wertung lässt das Ergebnis offen (`offene_sicherheit_offen`).**
* **RS0011507: Gegen den Eigentümer wirkt das Retentionsrecht des Reparateurs, der die Sache von einem Dritten bekam, „nur“ bei gutem Glauben: Fehlt er, wirkt es nicht; bei gutem Glauben sagt der Rechtssatz nichts weiter (`eigentuemer_nur_bei_gutem_glauben`).**

**Annahmen:** (1) Alle Tatsachen (Herausgabepflicht, Fälligkeit, Grund der Forderung, Einwendung, guter Glaube) sind Eingaben ohne Voreinstellung; ob die Sicherheit ausreicht, ist eine Wertung. (2) `none` und `keineAussage` heißen nur: Die Vorschrift regelt den Fall nicht; sie heißen nicht, dass kein Zurückbehaltungsrecht besteht. `keineHerausgabepflicht` heißt: Es ist nichts herauszugeben. (3) Die Höhe der Gegenleistung und die Zwangsvollstreckung sind nicht Teil des Modells.

## Nicht modelliert

* Die Höhe des Aufwandersatzes und seine Begrenzung durch den verbliebenen Wert (RS0010234), das Zurückbehaltungsrecht des unredlichen Besitzers (RS0011518), des Verwahrers (RS0011489) und das vertragliche Zurückbehaltungsrecht (RS0011529).
* Retentionsrecht bei Leasing und Vorbehaltseigentum (RS0016632, RS0011490), andere Zurückbehaltungsrechte außerhalb des ABGB (etwa nach dem UGB).
* Die Form der Einwendung im Prozess und die Kosten.
* Die Rechtsfolge bei gutgläubigem Reparateur: RS0011507 nennt nur die notwendige Bedingung; wann das Retentionsrecht gegen den Eigentümer wirkt, ist nicht modelliert.
* Rechtsprechung zu § 471 jenseits der ersten zehn gelesenen Treffer, VwGH und VfGH.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 471 ABGB (Zurückbehaltungsrecht, Sicherheit, Zug um Zug, Lesarten zum Aufwand), OGH RS0011487 | `besteht_wortlaut_gdw`, `wortlaut_schweigt_kaufpreis_und_andere`, `nicht_von_amts_wegen`, `zug_um_zug_gdw`, `buergschaft_wendet_nicht_ab`, `lesarten_471_weichen_nur_ab`

namespace AustrianLawLean.ABGB.ZurueckbehaltungsrechtZugUmZug

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Der Grund der Forderung, die durch das Zurückbehaltungsrecht gesichert werden soll (§ 471 Abs 1). -/
inductive Forderungsgrund where
  /-- „wegen des für die Sache gemachten Aufwandes“. -/
  | aufwandFuerDieSache
  /-- „des durch die Sache ihm verursachten Schadens“. -/
  | schadenDurchDieSache
  /-- Der für die Liegenschaft gezahlte Kaufpreis (RS0011487 zählt ihn zu den Aufwendungen). -/
  | kaufpreisFuerLiegenschaft
  /-- Jede andere Forderung. -/
  | andere
  deriving DecidableEq, Repr

/-- Lesart des Aufwands in § 471: nur der Wortlaut oder auch die Rechtsprechung (siehe Spannungen). -/
inductive Lesart471 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ob § 471 Abs 1 den Grund der Forderung ausdrücklich trägt: Aufwand für die Sache und Schaden durch die Sache; mit der Rechtsprechung auch der
    Kaufpreis einer Liegenschaft (RS0011487). Eine andere Forderung nennt § 471 nicht, der Kaufpreis nach dem Wortlaut auch nicht: Das ist Schweigen des
    Wortlauts, kein „nein“; § 471 schließt andere Zurückbehaltungsrechte (etwa nach dem UGB oder aus Vertrag) nicht aus. -/
def Forderungsgrund.traegt (l : Lesart471) : Forderungsgrund → Bool
  | .aufwandFuerDieSache => true
  | .schadenDurchDieSache => true
  | .kaufpreisFuerLiegenschaft => decide (l = .rechtsprechung)
  | .andere => false

/-- Die Lage des Zurückbehaltenden. Keine Voreinstellungen. -/
structure Retention where
  /-- Er ist zur Herausgabe der Sache verpflichtet („Wer zur Herausgabe einer Sache verpflichtet ist“). -/
  zurHerausgabeVerpflichtet : Bool
  /-- Seine Forderung ist fällig („fälligen Forderungen“). -/
  forderungFaellig : Bool
  /-- Der Grund seiner Forderung. -/
  grund : Forderungsgrund
  deriving DecidableEq, Repr

/-- Ausgang der Frage, ob das Zurückbehaltungsrecht des § 471 besteht. -/
inductive Bestand471 where
  /-- § 471 Abs 1 gibt das Zurückbehaltungsrecht. -/
  | besteht
  /-- § 471 gibt das Recht nicht und sagt auch nicht, dass es fehlt (ein Tatbestandsmerkmal fehlt oder der Grund der Forderung wird nicht genannt);
      Zurückbehaltungsrechte aus anderem Rechtsgrund bleiben unberührt. -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 471 Abs 1 ABGB: Wer zur Herausgabe einer Sache verpflichtet ist, kann sie zur Sicherung seiner fälligen Forderungen wegen des für die Sache
    gemachten Aufwandes oder des durch die Sache ihm verursachten Schadens zurückbehalten. Fehlt eine Voraussetzung oder nennt § 471 den Grund der Forderung
    nicht, regelt § 471 den Fall nicht (`keineAussage`), das ist kein „besteht nicht“. -/
def besteht471 (l : Lesart471) (r : Retention) : Bestand471 :=
  if r.zurHerausgabeVerpflichtet && r.forderungFaellig && r.grund.traegt l then .besteht else .keineAussage

/-- Die Form der Sicherheitsleistung (§ 471 Abs 2 und RS0011525). -/
inductive Sicherheit where
  /-- Eine Sicherheit an einer Sache oder Geld (etwa Pfand oder Hinterlegung). -/
  | sachlicheSicherheit
  /-- „Sicherheitsleistung durch Bürgen ist ausgeschlossen“. -/
  | buergschaft
  /-- Das Auswechseln von Bestandteilen ist keine Sicherheitsleistung im Sinn des § 471 (RS0011525). -/
  | auswechselnVonBestandteilen
  deriving DecidableEq, Repr

/-- § 471 Abs 2 ABGB: Die Ausübung des Zurückbehaltungsrechts kann durch Sicherheitsleistung abgewendet werden, nicht durch Bürgen; ebenso
    wenig durch das Auswechseln von Bestandteilen (RS0011525). `ausreichend` ist die Wertung, ob die sachliche Sicherheit genügt (Eingabe; der Wortlaut
    nennt keinen Maßstab). -/
def abgewendet471 (s : Sicherheit) (ausreichend : Wertung) : Wertung :=
  match s with
  | .sachlicheSicherheit => ausreichend
  | .buergschaft => nein
  | .auswechselnVonBestandteilen => nein

/-- Der Inhalt der Verurteilung zur Herausgabe. -/
inductive Verurteilung where
  /-- „nur gegen die Zug um Zug zu bewirkende Gegenleistung“. -/
  | zugUmZug
  /-- Herausgabe ohne Gegenleistung. -/
  | ohneGegenleistung
  /-- Es besteht keine Herausgabepflicht, über die zu urteilen wäre. -/
  | keineHerausgabepflicht
  /-- § 471 regelt den Fall nicht (das Zurückbehaltungsrecht des § 471 besteht nicht oder wird nicht genannt). -/
  | keineAussage
  /-- Offen, weil die Wertung, ob die Sicherheit ausreicht, offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 471 Abs 1 ABGB mit RS0011499: Ob das Zurückbehaltungsrecht besteht und der Beklagte es als Einwendung erhoben hat, bestimmt, ob nur Zug um
    Zug verurteilt wird; eine Abwendung durch Sicherheit beendet die Wirkung. Das Gericht nimmt es nicht von Amts wegen wahr. Ohne Herausgabepflicht
    steht fest, dass keine Herausgabe zu verurteilen ist; ohne Einwendung wird ohne Gegenleistung verurteilt. Ist der Bestand nicht von § 471 gegeben,
    trifft § 471 keine Aussage; ist die Sicherheit nach der Wertung offen, bleibt das Ergebnis offen. -/
def verurteilung471 (l : Lesart471) (r : Retention) (eingewendet : Bool) (abgewendet : Wertung) : Verurteilung :=
  if !r.zurHerausgabeVerpflichtet then .keineHerausgabepflicht
  else if !eingewendet then .ohneGegenleistung
  else match besteht471 l r with
    | .keineAussage => .keineAussage
    | .besteht =>
      match abgewendet with
      | ja => .ohneGegenleistung
      | nein => .zugUmZug
      | offen => .offen

/-- RS0011507: Hat ein Dritter, der nicht der Eigentümer ist, die Sache in Reparatur gegeben, kommt das Retentionsrecht des Reparateurs gegenüber dem
    herausverlangenden Eigentümer „nur“ zur Geltung, wenn der Reparateur in Ansehung der Befugnis des Auftraggebers gutgläubig war: War er nicht
    gutgläubig, wirkt es nicht (`some false`). War er gutgläubig, nennt der Rechtssatz nur die notwendige Bedingung, nicht die hinreichende (`none`). Hat der
    Eigentümer selbst die Sache gegeben, regelt der Rechtssatz nichts (`none`). -/
def wirktGegenEigentuemer (vonDrittemInReparatur gutglaeubigAnBefugnis : Bool) : Option Bool :=
  if vonDrittemInReparatur && !gutglaeubigAnBefugnis then some false else none

/-- **Befund (§ 471 Abs 1):** Nach dem Wortlaut gibt § 471 das Zurückbehaltungsrecht genau dann, wenn der Zurückbehaltende zur Herausgabe verpflichtet
    ist, seine Forderung fällig ist und sie auf Aufwand für die Sache oder Schaden durch die Sache beruht. -/
theorem besteht_wortlaut_gdw (r : Retention) :
    besteht471 .wortlaut r = .besteht ↔
      r.zurHerausgabeVerpflichtet = true ∧ r.forderungFaellig = true ∧
        (r.grund = .aufwandFuerDieSache ∨ r.grund = .schadenDurchDieSache) := by
  obtain ⟨a, b, g⟩ := r
  cases a <;> cases b <;> cases g <;> simp [besteht471, Forderungsgrund.traegt]

/-- **Befund (§ 471 Abs 1):** Der Wortlaut schweigt zum Kaufpreis einer Liegenschaft und zu anderen Forderungen: Auch bei Herausgabepflicht und
    fälliger Forderung gibt § 471 nach dem Wortlaut kein Recht und sagt nicht, dass es fehlt (`keineAussage`); die Rechtsprechung nennt den Kaufpreis (RS0011487), eine
    andere Forderung bleibt in beiden Lesarten ungenannt. -/
theorem wortlaut_schweigt_kaufpreis_und_andere :
    besteht471 .wortlaut ⟨true, true, .kaufpreisFuerLiegenschaft⟩ = .keineAussage ∧
    besteht471 .rechtsprechung ⟨true, true, .kaufpreisFuerLiegenschaft⟩ = .besteht ∧
    besteht471 .wortlaut ⟨true, true, .andere⟩ = .keineAussage ∧ besteht471 .rechtsprechung ⟨true, true, .andere⟩ = .keineAussage := by
  decide

/-- **Befund (Lesarten zu § 471):** Die Lesarten weichen nur ab, wenn der Zurückbehaltende zur Herausgabe verpflichtet ist, seine Forderung fällig
    ist und sie der Kaufpreis einer Liegenschaft ist. -/
theorem lesarten_471_weichen_nur_ab (r : Retention) (h : besteht471 .wortlaut r ≠ besteht471 .rechtsprechung r) :
    r.zurHerausgabeVerpflichtet = true ∧ r.forderungFaellig = true ∧ r.grund = .kaufpreisFuerLiegenschaft := by
  obtain ⟨a, b, g⟩ := r
  cases a <;> cases b <;> cases g <;> simp_all [besteht471, Forderungsgrund.traegt]

/-- **Befund (§ 471 Abs 1 und RS0011499):** Wird das Zurückbehaltungsrecht nicht eingewendet, wird ohne Gegenleistung verurteilt, auch wenn es
    bestünde. -/
theorem nicht_von_amts_wegen (l : Lesart471) (r : Retention) (ab : Wertung) (h : r.zurHerausgabeVerpflichtet = true) :
    verurteilung471 l r false ab = .ohneGegenleistung := by
  unfold verurteilung471
  simp [h]

/-- **Befund (§ 471 Abs 1):** Zug um Zug wird genau dann verurteilt, wenn eine Herausgabepflicht besteht, das Zurückbehaltungsrecht besteht, es
    eingewendet und die Abwendung durch Sicherheit verneint wurde. -/
theorem zug_um_zug_gdw (l : Lesart471) (r : Retention) (e : Bool) (ab : Wertung) :
    verurteilung471 l r e ab = .zugUmZug ↔
      r.zurHerausgabeVerpflichtet = true ∧ besteht471 l r = .besteht ∧ e = true ∧ ab = nein := by
  unfold verurteilung471
  cases h : r.zurHerausgabeVerpflichtet <;> cases e <;> cases hb : besteht471 l r <;> cases ab <;> simp

/-- **Befund (§ 471 Abs 1):** Besteht das Zurückbehaltungsrecht des § 471 nicht oder nennt es den Grund nicht, wird bei Herausgabepflicht und
    Einwendung nicht „ohne Gegenleistung“ verurteilt: § 471 trifft keine Aussage (anderer Rechtsgrund, etwa UGB, bleibt offen). -/
theorem ohne_recht_keine_aussage (l : Lesart471) (r : Retention) (ab : Wertung) (h : r.zurHerausgabeVerpflichtet = true)
    (hb : besteht471 l r = .keineAussage) : verurteilung471 l r true ab = .keineAussage := by
  unfold verurteilung471
  simp [h, hb]

/-- **Befund (§ 471 Abs 2):** Eine Bürgschaft wendet die Zurückbehaltung nie ab, auch wenn sie der Höhe nach ausreichte. -/
theorem buergschaft_wendet_nicht_ab (ausreichend : Wertung) : abgewendet471 .buergschaft ausreichend = nein := rfl

/-- **Befund (RS0011525):** Auch das Auswechseln von Bestandteilen ist keine Sicherheitsleistung. -/
theorem bestandteile_keine_sicherheit (ausreichend : Wertung) : abgewendet471 .auswechselnVonBestandteilen ausreichend = nein := rfl

/-- **Befund (§ 471 Abs 2):** Eine ausreichende sachliche Sicherheit wendet die Zurückbehaltung ab; dann wird nicht mehr Zug um Zug verurteilt. -/
theorem sicherheit_wendet_ab (l : Lesart471) (r : Retention) (e : Bool) :
    abgewendet471 .sachlicheSicherheit ja = ja ∧
      verurteilung471 l r e (abgewendet471 .sachlicheSicherheit ja) ≠ .zugUmZug := by
  refine ⟨rfl, ?_⟩
  unfold verurteilung471 abgewendet471
  cases r.zurHerausgabeVerpflichtet <;> cases e <;> cases besteht471 l r <;> simp

/-- **Befund (§ 471 Abs 2):** Ist offen, ob die Sicherheit ausreicht, bleibt die Verurteilung bei bestehendem, eingewendetem Zurückbehaltungsrecht offen. -/
theorem offene_sicherheit_offen (l : Lesart471) (r : Retention) (h : r.zurHerausgabeVerpflichtet = true) (hb : besteht471 l r = .besteht) :
    verurteilung471 l r true (abgewendet471 .sachlicheSicherheit offen) = .offen := by
  unfold verurteilung471 abgewendet471
  simp [h, hb]

/-- **Befund (RS0011507):** Gegen den Eigentümer wirkt das Retentionsrecht des Reparateurs, der die Sache von einem Dritten bekam, nur bei gutem
    Glauben: War der Reparateur nicht gutgläubig, wirkt es nicht; war er es, sagt der Rechtssatz nichts weiter. -/
theorem eigentuemer_nur_bei_gutem_glauben :
    wirktGegenEigentuemer true false = some false ∧ wirktGegenEigentuemer true true = none ∧
      wirktGegenEigentuemer false false = none ∧ wirktGegenEigentuemer false true = none := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen. -/
theorem beispiele_zurueckbehaltung :
    besteht471 .wortlaut ⟨true, true, .aufwandFuerDieSache⟩ = .besteht ∧
    besteht471 .wortlaut ⟨true, true, .schadenDurchDieSache⟩ = .besteht ∧
    besteht471 .wortlaut ⟨true, false, .aufwandFuerDieSache⟩ = .keineAussage ∧
    besteht471 .wortlaut ⟨false, true, .aufwandFuerDieSache⟩ = .keineAussage ∧
    besteht471 .wortlaut ⟨true, true, .andere⟩ = .keineAussage ∧
    besteht471 .wortlaut ⟨true, true, .kaufpreisFuerLiegenschaft⟩ = .keineAussage ∧
    besteht471 .rechtsprechung ⟨true, true, .kaufpreisFuerLiegenschaft⟩ = .besteht ∧
    verurteilung471 .wortlaut ⟨true, true, .aufwandFuerDieSache⟩ true nein = .zugUmZug ∧
    verurteilung471 .wortlaut ⟨true, true, .aufwandFuerDieSache⟩ false nein = .ohneGegenleistung ∧
    verurteilung471 .wortlaut ⟨true, true, .aufwandFuerDieSache⟩ true ja = .ohneGegenleistung ∧
    verurteilung471 .wortlaut ⟨true, true, .aufwandFuerDieSache⟩ true offen = .offen ∧
    verurteilung471 .wortlaut ⟨true, true, .andere⟩ true nein = .keineAussage ∧
    verurteilung471 .wortlaut ⟨false, true, .aufwandFuerDieSache⟩ true nein = .keineHerausgabepflicht ∧
    abgewendet471 .sachlicheSicherheit ja = ja ∧ abgewendet471 .sachlicheSicherheit nein = nein ∧
    abgewendet471 .sachlicheSicherheit offen = offen ∧ abgewendet471 .buergschaft ja = nein ∧
    wirktGegenEigentuemer true false = some false ∧ wirktGegenEigentuemer true true = none ∧
    wirktGegenEigentuemer false true = none := by
  decide

end AustrianLawLean.ABGB.ZurueckbehaltungsrechtZugUmZug
