import AustrianLawLean.Grundlagen.Wertung

/-!
# Nebengebühren (§§ 912, 913 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 912 (`NOR12018636`), § 913 (`NOR12018637`).

Zitate:
* **§ 912 ABGB** (Überschrift „6) Nebengebühren.“): „Der Gläubiger ist von seinem Schuldner außer der Hauptschuld zuweilen auch Nebengebühren zu fordern berechtiget. Sie bestehen in dem Zuwachse, und in den Früchten der Hauptsache, in den bestimmten oder in den Zögerungs-Zinsen; oder in dem Ersatze des verursachten Schadens; oder dessen, was dem Andern daran liegt, daß die Verbindlichkeit nicht gehörig erfüllet worden; endlich in dem Betrage, welchen ein Theil sich auf diesen Fall bedungen hat.“
* **§ 913 ABGB:** „In wie weit mit einem dinglichen Rechte das Recht auf den Zuwachs, oder auf die Früchte verbunden sey, ist in dem ersten und vierten Hauptstücke des zweyten Theiles bestimmet worden. Wegen eines bloß persönlichen Rechtes hat der Berechtigte noch keinen Anspruch auf Nebengebühren. In wie weit dem Gläubiger ein Recht auf diese zukomme, ist theils aus den besondern Arten und Bestimmungen der Verträge; theils aus dem Hauptstücke, von dem Rechte des Schadenersatzes und der Genugthuung, zu entnehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §912"` (12 Treffer, die ersten zehn mit Text gelesen), `"ABGB §913"` (0 Treffer). Nicht abgefragt: die übrigen zwei Treffer zu § 912, VwGH und VfGH.
* **§ 912, OGH RS0017733** (`ECLI:AT:OGH0002:1978:RS0017733`, 3 Entscheidungen, zuletzt 2015): »Verzugszinsen sind Nebengebühren, die aus dem Titel des Schadenersatzes zustehen.«
* **§ 912, OGH RS0017737** (`ECLI:AT:OGH0002:1968:RS0017737`, 2 Entscheidungen, zuletzt 1978): »Prozeßkosten sind Nebengebühren im Sinne des § 912 ABGB und teilen als Teil des Hauptanspruches dessen Schicksal«. Siehe Spannungen.
* **§ 912, OGH RS0009938** (`ECLI:AT:OGH0002:1983:RS0009938`, 1983): »Zinsen teilen im Zwiefel als Nebengebühren das rechtliche Schicksal der Hauptsache.« Das Modell führt das nicht als Rechenregel.
* **§ 912, OGH RS0081745** (`ECLI:AT:OGH0002:1995:RS0081745`, 1998): Die gesetzliche Definition der Nebengebühren in § 912 diene bei der grundbücherlichen Nebengebührensicherstellung der Spezifizierung; es bedürfe dann noch weiterer Angaben, etwa über Art und Höhe der Zinsen. **RS0017738, RS0013595** (je gelesen): Höchstbetragspfandrecht für Schadenersatzbeträge, Verzugs- und Prozesszinsen. Nicht modelliert.
* **§ 912, OGH RS0004658, RS0004736, RS0033068, RS0004850** (je gelesen): Schaden gleich Interesse (RS0004658), Interesse statt der geschuldeten Leistung bei deren Verweigerung (RS0004736), Interesse in Höhe des Wertes der Leistung (RS0033068), Ersatz des Interesses bei Vereitelung eines Erbanspruchs (RS0004850). Schadenersatz im Einzelnen nicht modelliert.

## Spannungen

* § 912 Satz 2 zählt die Nebengebühren auf; die Aufzählung sagt nicht, ob sie abschließend ist (Prozesskosten stehen nicht darin). Siehe den Eintrag unten.
* § 912: „in den bestimmten oder in den Zögerungs-Zinsen“ nennt Zinsen als eigene Art; nach RS0017733 stehen Verzugszinsen aus dem Titel des Schadenersatzes zu. Der Wortlaut führt „dem Ersatze des verursachten Schadens“ daneben getrennt auf. Das Modell führt die Arten getrennt und ordnet die Zögerungszinsen dem Schadenersatz als Titel zu (`titel_zoegerungszinsen`, `titel_schadenersatz`).
* § 913 Satz 3: „In wie weit dem Gläubiger ein Recht auf diese zukomme“; „diese“ steht nach Satz 2 und bezieht sich auf die Nebengebühren. Ob das auch für ein dingliches Recht gilt, wenn es nicht um Zuwachs und Früchte geht, sagt der Wortlaut nicht; das Modell trifft dort keine Aussage (`nichtErfasst`).

### § 912: Prozesskosten als Nebengebühr
**Art:** Ergänzung

**Wortlaut:** § 912 „Sie bestehen in dem Zuwachse, und in den Früchten der Hauptsache, in den bestimmten oder in den Zögerungs-Zinsen; oder in dem Ersatze des verursachten Schadens; oder dessen, was dem Andern daran liegt, daß die Verbindlichkeit nicht gehörig erfüllet worden; endlich in dem Betrage, welchen ein Theil sich auf diesen Fall bedungen hat.“ (`NOR12018636`)

**Rechtsprechung:** OGH RS0017737: »Prozeßkosten sind Nebengebühren im Sinne des § 912 ABGB und teilen als Teil des Hauptanspruches dessen Schicksal«.

**Modell:** Der Wortlaut nennt Prozesskosten nicht; die Rechtsprechung zählt sie zu den Nebengebühren. Beide Lesarten sind als `LesartNebengebuehr` geführt; sie weichen nur bei den Prozesskosten ab (`lesarten_weichen_nur_ab`, `prozesskosten_beispiele`).

## Befunde

* **§ 912: Der Wortlaut nennt Zuwachs, Früchte, bestimmte Zinsen, Zögerungszinsen, Schadenersatz, das Interesse und den bedungenen Betrag; nach der Rechtsprechung kommen die Prozesskosten hinzu (`nebengebuehr_wortlaut`, `prozesskosten_nur_rechtsprechung`, `lesarten_weichen_nur_ab`). Zögerungszinsen stehen aus dem Titel des Schadenersatzes zu (`titel_zoegerungszinsen`, `titel_schadenersatz`).**
* **§ 913: Für Zuwachs und Früchte bei einem dinglichen Recht verweist das Gesetz auf das Sachenrecht (`dinglich_verweist`); aus einem bloß persönlichen Recht folgt kein Anspruch auf Nebengebühren (`persoenlich_kein_anspruch_ohne_titel`); ob ein Anspruch besteht, folgt aus Vertrag oder Schadenersatz, und steht der Titel fest, besteht er (`persoenlich_mit_titel`); bei offener Wertung ist es offen (`persoenlich_titel_offen`).**

**Annahmen:** (1) Ob das Recht dinglich oder persönlich ist und welche Art der Nebengebühr vorliegt, sind Eingaben. (2) Ob sich ein Anspruch aus den „besondern Arten und Bestimmungen der Verträge“ oder aus dem Schadenersatzrecht ergibt, ist eine Wertung (`ja`, `nein`, `offen`); das Modell prüft sie nicht. (3) Die Arten sind die des Wortlauts; die Aufzählung ist nicht als abschließend gelesen. (4) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 912: Die Höhe von Zinsen und Schadenersatz, das Schicksal der Nebengebühren (RS0009938), die Sicherung im Grundbuch (RS0081745, RS0017738, RS0013595), die Berechnung des Interesses (RS0004658, RS0004736, RS0033068).
* § 913: Zuwachs und Früchte nach dem ersten und vierten Hauptstück des zweiten Teils (Sachenrecht, siehe `ABGB.Eigentum`), die Verträge und das Schadenersatzrecht im Einzelnen (siehe `ABGB.Schadenersatz`); keine Rechtsprechung abgefragt (0 Treffer).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 912, 913 ABGB, OGH RS0017737, RS0017733, RS0009938 | `lesarten_weichen_nur_ab`, `titel_zoegerungszinsen`, `persoenlich_kein_anspruch_ohne_titel`, `dinglich_verweist`

namespace AustrianLawLean.ABGB.Nebengebuehren

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Arten (§ 912 ABGB) -/

/-- Die Arten der Nebengebühren. Die ersten sieben nennt § 912; `prozesskosten` nennt nur die Rechtsprechung (RS0017737). -/
inductive Nebengebuehr where
  /-- „dem Zuwachse“. -/
  | zuwachs
  /-- „den Früchten der Hauptsache“. -/
  | fruechte
  /-- „den bestimmten … Zinsen“. -/
  | bestimmteZinsen
  /-- „den … Zögerungs-Zinsen“. -/
  | zoegerungszinsen
  /-- „dem Ersatze des verursachten Schadens“. -/
  | schadenersatz
  /-- „dessen, was dem Andern daran liegt, daß die Verbindlichkeit nicht gehörig erfüllet worden“. -/
  | interesse
  /-- „dem Betrage, welchen ein Theil sich auf diesen Fall bedungen hat“. -/
  | bedungenerBetrag
  /-- Nur nach der Rechtsprechung (RS0017737). -/
  | prozesskosten
  deriving DecidableEq, Repr

/-- Lesart zur Frage, was eine Nebengebühr ist. -/
inductive LesartNebengebuehr where
  /-- Nur die Arten, die § 912 nennt. -/
  | wortlaut
  /-- Mit der Rechtsprechung: auch die Prozesskosten. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Ist `n` eine Nebengebühr im Sinn des § 912, in der Lesart `l`? -/
def istNebengebuehr (l : LesartNebengebuehr) (n : Nebengebuehr) : Bool :=
  match n with
  | .prozesskosten => l == .mitRechtsprechung
  | _ => true

/-- **Befund (§ 912):** Alle im Wortlaut genannten Arten sind Nebengebühren, in beiden Lesarten. -/
theorem nebengebuehr_wortlaut (l : LesartNebengebuehr) (n : Nebengebuehr) (h : n ≠ .prozesskosten) : istNebengebuehr l n = true := by
  cases n <;> simp_all [istNebengebuehr]

/-- **Befund (§ 912):** Prozesskosten sind es nur mit der Rechtsprechung. -/
theorem prozesskosten_nur_rechtsprechung :
    istNebengebuehr .wortlaut .prozesskosten = false ∧ istNebengebuehr .mitRechtsprechung .prozesskosten = true := by
  decide

/-- **Befund (Lesarten zu § 912):** Die Lesarten weichen nur bei den Prozesskosten ab. -/
theorem lesarten_weichen_nur_ab (n : Nebengebuehr) (h : istNebengebuehr .wortlaut n ≠ istNebengebuehr .mitRechtsprechung n) :
    n = .prozesskosten := by
  cases n <;> simp_all [istNebengebuehr]

/-- Beispiele: Zinsen sind in beiden Lesarten Nebengebühren, Prozesskosten nur mit der Rechtsprechung. -/
theorem prozesskosten_beispiele :
    istNebengebuehr .wortlaut .zoegerungszinsen = true ∧ istNebengebuehr .mitRechtsprechung .zoegerungszinsen = true ∧
    istNebengebuehr .wortlaut .prozesskosten = false ∧ istNebengebuehr .mitRechtsprechung .prozesskosten = true := by
  decide

/-- Der Titel, aus dem eine Nebengebühr zusteht (soweit die gelesene Rechtsprechung ihn nennt). -/
inductive Titel where
  | schadenersatz
  | sonstiger
  deriving DecidableEq, Repr

/-- Rechtsprechungssatz (RS0017733): Verzugszinsen stehen aus dem Titel des Schadenersatzes zu. -/
def titel (n : Nebengebuehr) : Titel :=
  match n with
  | .zoegerungszinsen => .schadenersatz
  | .schadenersatz => .schadenersatz
  | _ => .sonstiger

/-- **Rechtsprechungssatz (RS0017733):** Zögerungszinsen (Verzugszinsen) stehen aus dem Titel des Schadenersatzes zu; für bestimmte Zinsen nennt der gelesene Rechtssatz keinen Titel (`sonstiger` heißt: kein Titel aus dieser Rechtsprechung). -/
theorem titel_zoegerungszinsen : titel .zoegerungszinsen = .schadenersatz ∧ titel .bestimmteZinsen = .sonstiger := by
  decide

/-! ## Anspruch (§ 913 ABGB) -/

/-- Art des Rechts, auf dem die Hauptschuld beruht. -/
inductive Recht where
  | dinglich
  | persoenlich
  deriving DecidableEq, Repr

/-- Ob ein Anspruch auf die Nebengebühr besteht. -/
inductive Anspruch where
  /-- Das Gesetz verweist auf das Sachenrecht (ersten und vierten Hauptstück des zweiten Teils). -/
  | verweistAufSachenrecht
  /-- Es besteht ein Anspruch (aus Vertrag oder Schadenersatzrecht). -/
  | besteht
  /-- Es besteht kein Anspruch („noch keinen Anspruch“). -/
  | keinAnspruch
  /-- Es hängt an der offenen Wertung. -/
  | offen
  /-- § 913 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 913: Bei einem dinglichen Recht sind Zuwachs und Früchte im Sachenrecht bestimmt; wegen eines bloß persönlichen Rechtes besteht noch kein Anspruch auf Nebengebühren,
    ob einer besteht, ergibt sich aus den Verträgen oder dem Schadenersatzrecht (`ausVertragOderSchadenersatz`, Wertung). Bei einem dinglichen Recht und anderen Nebengebühren
    trifft § 913 keine Aussage. -/
def anspruch913 (r : Recht) (n : Nebengebuehr) (ausVertragOderSchadenersatz : Wertung) : Anspruch :=
  match r with
  | .dinglich =>
    if n == .zuwachs || n == .fruechte then .verweistAufSachenrecht else .nichtErfasst
  | .persoenlich =>
    match ausVertragOderSchadenersatz with
    | .ja => .besteht
    | .nein => .keinAnspruch
    | .offen => .offen

/-- **Befund (§ 913 Satz 1):** Für Zuwachs und Früchte bei einem dinglichen Recht verweist das Gesetz auf das Sachenrecht, für andere Nebengebühren trifft § 913 dort keine Aussage. -/
theorem dinglich_verweist (w : Wertung) :
    anspruch913 .dinglich .zuwachs w = .verweistAufSachenrecht ∧ anspruch913 .dinglich .fruechte w = .verweistAufSachenrecht ∧
    anspruch913 .dinglich .bestimmteZinsen w = .nichtErfasst := by
  simp [anspruch913]

/-- **Befund (§ 913 Satz 2):** Aus einem bloß persönlichen Recht allein folgt kein Anspruch: Steht ein Titel aus Vertrag oder Schadenersatzrecht nicht fest (`nein`), besteht keiner. -/
theorem persoenlich_kein_anspruch_ohne_titel (n : Nebengebuehr) : anspruch913 .persoenlich n .nein = .keinAnspruch := by
  simp [anspruch913]

/-- **Befund (§ 913 Satz 3):** Steht der Titel aus Vertrag oder Schadenersatzrecht fest, besteht der Anspruch. -/
theorem persoenlich_mit_titel (n : Nebengebuehr) : anspruch913 .persoenlich n .ja = .besteht := by
  simp [anspruch913]

/-- **Befund (§ 913 Satz 3):** Ist offen, ob es einen Titel gibt, ist der Anspruch offen. -/
theorem persoenlich_titel_offen (n : Nebengebuehr) : anspruch913 .persoenlich n .offen = .offen := by
  simp [anspruch913]

/-- **Befund (Zuordnung nach dem Namen, nicht nach RS0017733):** Die Nebengebühr ‚Ersatz des verursachten Schadens‘ hat selbst den Titel Schadenersatz; für die übrigen Arten (hier der Zuwachs) nennt der gelesene Rechtssatz keinen Titel. -/
theorem titel_schadenersatz : titel .schadenersatz = .schadenersatz ∧ titel .zuwachs = .sonstiger := by
  decide

end AustrianLawLean.ABGB.Nebengebuehren
