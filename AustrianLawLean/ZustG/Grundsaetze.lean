import AustrianLawLean.ZustG.Zustellung

/-!
# Zustellung: Gesetz, Durchführung, Zusteller, Zustellverfügung, mehrmalige Zustellung und Heilung von Zustellmängeln (§§ 0, 3 bis 7 ZustG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026, CC BY 4.0. Zustellgesetz (ZustG, BGBl. Nr. 200/1982, Gesetzesnummer `10005522`):
§ 0 (`NOR40211382`, Kopfdokument des Gesetzes, seit 1. 12. 2019), § 3 (`NOR40096021`), § 4 (`NOR40096022`), § 5 (`NOR40096023`) und § 7 (`NOR40096024`) in der Fassung BGBl. I Nr. 5/2008 (seit
1. 1. 2008), § 6 (`NOR40050288`) in der Fassung BGBl. I Nr. 10/2004 (seit 1. 3. 2004); dazu § 9 (`NOR40096025`).

Zitate:
* **§ 0 ZustG (Kopfdokument):** Das Gesetz heißt „Bundesgesetz über die Zustellung behördlicher Dokumente (Zustellgesetz – ZustG)“; das Kopfdokument enthält außerdem das Inhaltsverzeichnis, die Kundmachungsdaten
  (StF: BGBl. Nr. 200/1982) und die Anmerkung „Inhaltsverzeichnis wurde nicht im BGBl. kundgemacht“.
* **§ 3 ZustG:** „Soweit die für das Verfahren geltenden Vorschriften nicht eine andere Form der Zustellung vorsehen, hat die Zustellung durch einen Zustelldienst, durch Bedienstete der Behörde oder, wenn dies im Interesse der
  Zweckmäßigkeit, Einfachheit und Raschheit gelegen ist, durch Organe der Gemeinden zu erfolgen.“
* **§ 4 ZustG:** „Wer mit der Zustellung betraut ist (Zusteller), handelt hinsichtlich der Wahrung der Gesetzmäßigkeit der Zustellung als Organ der Behörde, deren Dokument zugestellt werden soll.“
* **§ 5 ZustG:** „Die Zustellung ist von der Behörde zu verfügen, deren Dokument zugestellt werden soll. Die Zustellverfügung hat den Empfänger möglichst eindeutig zu bezeichnen und die für die Zustellung erforderlichen
  sonstigen Angaben zu enthalten.“
* **§ 6 ZustG:** „Ist ein Dokument zugestellt, so löst die neuerliche Zustellung des gleichen Dokuments keine Rechtswirkungen aus.“
* **§ 7 ZustG:** „Unterlaufen im Verfahren der Zustellung Mängel, so gilt die Zustellung als in dem Zeitpunkt dennoch bewirkt, in dem das Dokument dem Empfänger tatsächlich zugekommen ist.“
* **§ 9 Abs 3 ZustG:** „Ist ein Zustellungsbevollmächtigter bestellt, so hat die Behörde, soweit gesetzlich nicht anderes bestimmt ist, diesen als Empfänger zu bezeichnen. Geschieht dies nicht, so gilt die Zustellung als in dem
  Zeitpunkt bewirkt, in dem das Dokument dem Zustellungsbevollmächtigten tatsächlich zugekommen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "ZustG §6" --gericht Vwgh` (42 Treffer, die ersten zehn mit Text gelesen) und `ris.py judikatur "ZustG §7" --gericht Vwgh` (333 Treffer, die ersten zehn mit Text gelesen). Zu § 3 bis § 5
wurde nicht abgefragt.
* **§ 6, VwGH 2010/13/0118 (17. 11. 2010; Stammrechtssatz 2001/09/0083, 16. 5. 2001):** »Wird das gleiche Schriftstück mehrmals gültig zugestellt, so ist gemäß § 6 ZustG nur die erste Zustellung maßgebend; der
  zugestellte Akt gilt damit als ‚erlassen‘. Einer neuerlichen Zustellung kommt nach der ständigen Rechtsprechung des Verwaltungsgerichtshofes keine rechtliche Bedeutung mehr zu« (ECLI:AT:VWGH:2010:2010130118.X01).
  Das Modell bildet das als `ersteWirksame` ab.
* **§ 6, VwGH 97/19/0104 (24. 9. 1999):** »Die erste (gültige) Zustellung ist maßgeblich; einer neuerlichen Zustellung an den nunmehr ausgewiesenen Vertreter kommt keine rechtliche Bedeutung mehr zu (§ 6 ZustG)«; die an
  die erste gültige Zustellung geknüpfte Rechtsfolge werde selbst dann nicht aufgehoben, »wenn die erstinstanzliche Behörde die erste Zustellung als ungültig erachtet haben sollte« (ECLI:AT:VWGH:1999:1997190104.X02).
* **§ 7, Zukommen nur im Original (VwGH Ra 2024/18/0543, 9. 10. 2025):** Dass dem Bescheidadressaten »das Dokument selbst im Original - sei es die für ihn bestimmte Ausfertigung in Papierform oder das elektronische Dokument -
  tatsächlich zugekommen ist, wurde nicht festgestellt. Schon deshalb konnte keine Heilung gemäß § 7 ZustG stattfinden« (ECLI:AT:VWGH:2025:RA2024180543.L02). Ebenso, zur Telekopie oder Fotokopie, VwGH Ra 2025/10/0198
  (27. 2. 2026): Maßgeblich sei, »dass der Bescheid im Original vom Vertreter tatsächlich (körperlich) in Empfang genommen wird« (ECLI:AT:VWGH:2026:RA2025100198.L03; Stammrechtssatz 2012/22/0120, dort zum Vertreter).
* **§ 7, formeller Empfängerbegriff (VwGH Ra 2025/10/0198, Stammrechtssatz 2009/01/0049):** »‚Empfänger‘ im Sinne dieser Bestimmung ist jedoch nicht die Person, für die das Dokument inhaltlich bestimmt ist, die es
  betrifft, sondern die Person, an die es die Behörde gerichtet hat, die in der Zustellverfügung von ihr als Empfänger angegeben worden ist (‚formeller Empfängerbegriff‘). Die fehlerhafte Bezeichnung einer Person als
  Empfänger in der Zustellverfügung kann nicht heilen« (ECLI:AT:VWGH:2026:RA2025100198.L01).
* **§ 7 und § 9 Abs 3, Zustellungsbevollmächtigter (VwGH Ra 2025/22/0044, 6. 6. 2025; Stammrechtssatz Ra 2020/22/0102):** »Der Zustellmangel, dass der Zustellungsbevollmächtigte von der Behörde fälschlicherweise nicht
  als Empfänger bezeichnet wird, kann dadurch heilen, dass das zuzustellende Dokument dem Zustellungsbevollmächtigten tatsächlich zukommt« (ECLI:AT:VWGH:2025:RA2025220044.L02).
* **§ 7, unzulässige Übermittlung (VwGH Ra 2024/18/0543, 9. 10. 2025):** Die unzulässige Übermittlung einer behördlichen Entscheidung (dort: an eine nicht bekanntgegebene elektronische Zustelladresse) könne »auch nicht im Wege
  der Heilung nach § 7 ZustG Zustellwirkung entfalten« (ECLI:AT:VWGH:2025:RA2024180543.L01; dort mit Hinweis auf OGH 7 Ob 22/17d und 3 Ob 128/18x).
* **§ 7, Beweislast (VwGH Ra 2020/22/0102, 11. 7. 2023):** »Die Beweislast für die Heilung eines Zustellmangels durch ein tatsächliches Zukommen trägt die Behörde (das Verwaltungsgericht). Diese (dieses) muss durch im
  Verfahren festgestellte Anhaltspunkte belegen können, dass bzw. wann das betreffende Dokument dem Empfänger tatsächlich zugekommen ist« (ECLI:AT:VWGH:2023:RA2020220102.L06). Das Modell bildet das ab, indem nur
  ein **festgestelltes** Zukommen heilt (`Zukommen.originalFestgestellt`).

## Spannungen

* **Heilung bei fehlerhafter Bezeichnung des Empfängers.** Der Stammrechtssatz zu § 7 sagt, »die fehlerhafte Bezeichnung einer Person als Empfänger in der Zustellverfügung kann nicht heilen« (Ra 2025/10/0198), während die
  unterbliebene Bezeichnung des Zustellungsbevollmächtigten durch tatsächliches Zukommen an diesen heilt (§ 9 Abs 3 Satz 2, Ra 2025/22/0044). Beides geht zusammen, wenn „Empfänger“ im Sinn des § 7 die Person ist,
  die die Behörde **richtig** als Empfänger zu bezeichnen hatte (der Zustellungsbevollmächtigte, wenn einer bestellt ist). Das Modell führt das als Tatsachenfeld `anRichtigenAdressaten` und entscheidet nicht, welche
  Person im Einzelfall die richtige ist (Parameter, keine Wertung des Modells). Keine Entscheidung dazu, ob die zweite Aussage eine Ausnahme von der ersten oder nur eine Anwendung des formellen Empfängerbegriffs
  ist, wurde gefunden.
* **Heilung und Hinterlegung ohne Verständigung.** § 7 spricht allgemein von „Mängeln“; der VwGH hält die Verständigung nach § 17 Abs 2 für unabdingbar (Ra 2026/19/0315, siehe `ZustG.Zustellung`). Ob ein tatsächliches
  Zukommen des Dokuments auch diesen Mangel heilt, wurde nicht gefunden (die Abfrage zu § 7 ergab keinen einschlägigen Rechtssatz unter den zehn gelesenen), und das Modell trifft keine Aussage dazu.

## Befunde

* **Mehrmalige Zustellung (`spaetere_aendern_nichts`, `erste_ist_frueheste`):** Maßgebend ist die früheste wirksame Zustellung; weitere, spätere Zustellungen ändern daran nichts (Beispiel `mehrmalige_zustellung_beispiel`).
* **Heilung (`heilung_nur_bei_original`, `kopie_heilt_nicht`, `falscher_adressat_heilt_nicht`, `unzulaessige_uebermittlung_heilt_nicht`, `wirksame_bleibt`):** Die Zustellung gilt als an dem Tag bewirkt, an dem das Original
  der richtigen Person festgestellt zugekommen ist (`heilung_am_tag_des_zukommens`), und nie an einem anderen; eine wirksame Zustellung bleibt, wie sie ist.
* **Nicht-Leerheit:** `heilung_beispiele` erreicht alle Ausgänge der Heilung (geheilt, Kopie, falscher Adressat, unzulässige Übermittlung, nichts festgestellt, schon wirksam).

**Annahmen:** (1) `Zustellung.nichtZugestellt` in `Zustellvorgang.ohneHeilung` heißt: Die Zustellung ist wegen eines Mangels nicht wirksam (Anwendung; sie heißt nicht, dass noch nichts versucht wurde). (2) Der Tag des
Zukommens ist als Tag gerechnet; ob eine Heilung noch am selben Tag zählt, an dem das Dokument zugekommen ist, wurde nicht gesondert geprüft (Anwendung des Wortlauts „in dem Zeitpunkt“). (3) Bei § 6 sind die Tage der
wirksamen Zustellungen die Tage, an denen die Zustellungen nach ihren Regeln wirken (nicht die Tage ihrer Vornahme); „die erste“ ist die früheste (Anwendung).

## Nicht modelliert

* § 0: Das Kopfdokument enthält nur den Titel, das Inhaltsverzeichnis und die Kundmachungsdaten; es hat keine Rechtsfolge, die zu rechnen wäre.
* § 3: Welche Form der Zustellung (Zustelldienst, Bedienstete, Organe der Gemeinden) zu wählen ist, hängt von den Verfahrensvorschriften und von der Zweckmäßigkeit, Einfachheit und Raschheit ab (Ermessen, nicht
  modelliert).
* § 4: Die Organstellung des Zustellers (Zurechnung seines Handelns an die Behörde) ist keine Rechenregel; modelliert ist nur, was ein Mangel im Zustellvorgang bewirkt (§ 7).
* § 5: Ob die Zustellverfügung den Empfänger „möglichst eindeutig“ bezeichnet und welche „sonstigen Angaben“ erforderlich sind, ist ein unbestimmter Rechtsbegriff und nicht modelliert; zum Begriff des Empfängers siehe
  `ZustG.Empfaenger`.
* § 7: Fälle, in denen ein Mangel nicht heilbar ist, außer den hier belegten (Kopie, falscher Adressat, unzulässige Übermittlung); Fristen, die an die Zustellung anknüpfen (Rechtsmittelfristen); das Verhältnis zu § 17
  Abs 2 (siehe Spannungen); Beweisführung im Einzelnen.
* § 9: Nur Abs 3 Satz 2 ist (als Heilungsfall) berührt; die Bevollmächtigung selbst ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 0, 3 bis 7 ZustG (Durchführung, Stellung des Zustellers, Zustellverfügung, mehrmalige Zustellung, Heilung von Zustellmängeln), § 9 Abs 3, VwGH 2010/13/0118, Ra 2024/18/0543, Ra 2025/10/0198 | `spaetere_aendern_nichts`, `heilung_nur_bei_original`, `kopie_heilt_nicht`, `falscher_adressat_heilt_nicht`

namespace AustrianLawLean.ZustG.Grundsaetze

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.ZustG.Zustellung

/-! ## Mehrmalige Zustellung (§ 6 ZustG) -/

/-- § 6 ZustG, mit der Rechtsprechung zu § 6 (VwGH 2010/13/0118, 97/19/0104): Wurde dasselbe Dokument mehrmals
    gültig zugestellt, ist nur die erste Zustellung maßgebend. Die Eingabe ist die Liste der Tage, an denen die
    gültigen Zustellungen wirken; das Ergebnis ist der früheste dieser Tage, oder `none`, wenn es keine
    gültige Zustellung gibt (`none` heißt „keine wirksame Zustellung“, nicht „nicht modelliert“). -/
def ersteWirksame : List Tag → Option Tag
  | [] => none
  | t :: r =>
    match ersteWirksame r with
    | none => some t
    | some s => some (min t s)

/-- Befund (§ 6): Es gibt genau dann eine maßgebende Zustellung, wenn es eine gültige gibt. -/
theorem ersteWirksame_none_gdw (l : List Tag) : ersteWirksame l = none ↔ l = [] := by
  cases l with
  | nil => simp [ersteWirksame]
  | cons t r =>
    simp only [ersteWirksame]
    cases ersteWirksame r <;> simp

/-- Befund (§ 6): Die maßgebende Zustellung ist die früheste: Sie liegt nicht nach einer der gültigen
    Zustellungen, und sie ist selbst eine davon. -/
theorem erste_ist_frueheste (l : List Tag) (s : Tag) (h : ersteWirksame l = some s) :
    s ∈ l ∧ ∀ u ∈ l, s ≤ u := by
  induction l generalizing s with
  | nil => simp [ersteWirksame] at h
  | cons t r ih =>
    simp only [ersteWirksame] at h
    cases hr : ersteWirksame r with
    | none =>
      rw [hr] at h
      have hr' : r = [] := (ersteWirksame_none_gdw r).mp hr
      subst hr'
      simp only [Option.some.injEq] at h
      subst h
      simp
    | some s' =>
      rw [hr] at h
      simp only [Option.some.injEq] at h
      obtain ⟨hm, hle⟩ := ih s' hr
      subst h
      refine ⟨?_, ?_⟩
      · by_cases hts : t ≤ s'
        · rw [Nat.min_eq_left hts]; simp
        · have h2 : s' ≤ t := Nat.le_of_lt (Nat.lt_of_not_le hts)
          rw [Nat.min_eq_right h2]; exact List.mem_cons_of_mem t hm
      · intro u hu
        cases List.mem_cons.mp hu with
        | inl hut => subst hut; exact Nat.min_le_left _ _
        | inr hur => exact Nat.le_trans (Nat.min_le_right _ _) (hle u hur)

/-- Befund (§ 6): Neuerliche Zustellungen, die nicht früher wirken als die maßgebende, ändern an ihr nichts. -/
theorem spaetere_aendern_nichts (l m : List Tag) (s : Tag) (h : ersteWirksame l = some s)
    (hm : ∀ u ∈ m, s ≤ u) : ersteWirksame (m ++ l) = some s := by
  induction m with
  | nil => simpa using h
  | cons u m ih =>
    have ih' := ih (fun v hv => hm v (List.mem_cons_of_mem u hv))
    have hu : s ≤ u := hm u (by simp)
    simp only [List.cons_append, ersteWirksame, ih', Nat.min_eq_right hu]

/-- Beispiel: Ein Bescheid wird am 27. Mai 2026 zugestellt, die Ausfertigung wird am 2. Juni 2026 noch einmal
    zugestellt (so der Sachverhalt in VwGH 2010/13/0118, mit anderen Jahreszahlen): maßgebend ist der 27. Mai.
    Ohne gültige Zustellung gibt es keine maßgebende. Die frühere Zustellung gewinnt in jeder Reihenfolge. -/
theorem mehrmalige_zustellung_beispiel :
    ersteWirksame [tagNr 2026 5 27, tagNr 2026 6 2] = some (tagNr 2026 5 27) ∧
    ersteWirksame [tagNr 2026 6 2, tagNr 2026 5 27] = some (tagNr 2026 5 27) ∧
    ersteWirksame [] = none := by
  decide

/-! ## Heilung von Zustellmängeln (§ 7 ZustG, § 9 Abs 3 Satz 2 ZustG) -/

/-- Ob und wie das Dokument dem Empfänger tatsächlich zugekommen ist (§ 7). Nach der Rechtsprechung heilt nur das
    Zukommen des Dokuments selbst im Original (nicht eine Kopie oder die bloße Kenntnis des Inhalts) und nur ein
    von der Behörde festgestelltes Zukommen (Beweislast bei der Behörde). -/
inductive Zukommen where
  /-- Das Original ist am genannten Tag zugekommen, und das ist festgestellt. -/
  | originalFestgestellt (tag : Tag)
  /-- Nur eine Kopie (Telekopie, Fotokopie) oder die Kenntnis vom Inhalt (etwa durch Akteneinsicht). -/
  | nurKopieOderKenntnis
  /-- Ein Zukommen ist nicht festgestellt. -/
  | nichtFestgestellt
  deriving DecidableEq, Repr

/-- Ein Zustellvorgang mit der Frage der Heilung. Alle Felder sind Tatsachen des Falles (keine Voreinstellungen). -/
structure Zustellvorgang where
  /-- Ergebnis nach den Regeln des ZustG ohne Heilung: `nichtZugestellt` heißt, dass ein Mangel die Zustellung
      unwirksam macht (Annahme 1 im Kopf). -/
  ohneHeilung : Zustellung
  /-- Ob und wie das Dokument zugekommen ist. -/
  zukommen : Zukommen
  /-- Das Dokument ist der Person zugekommen, an die die Behörde richtig zuzustellen hatte: der in der
      Zustellverfügung richtig bezeichnete Empfänger, bei einem Zustellungsbevollmächtigten dieser (§ 9 Abs 3 Satz 2). -/
  anRichtigenAdressaten : Bool
  /-- Die Übermittlung war zulässig (etwa an eine bekanntgegebene elektronische Zustelladresse); sonst heilt § 7 nicht
      (VwGH Ra 2024/18/0543). -/
  uebermittlungZulaessig : Bool
  deriving DecidableEq, Repr

/-- § 7 ZustG, § 9 Abs 3 Satz 2 ZustG: Unterlaufen im Zustellverfahren Mängel, gilt die Zustellung als in dem
    Zeitpunkt (hier: an dem Tag) dennoch bewirkt, in dem das Dokument dem Empfänger tatsächlich zugekommen ist; die
    Voraussetzungen (Original, richtiger Adressat, zulässige Übermittlung, Feststellung) stammen aus der
    Rechtsprechung. Eine ohnehin wirksame Zustellung bleibt, wie sie ist. -/
def mitHeilung (v : Zustellvorgang) : Zustellung :=
  match v.ohneHeilung with
  | .zugestellt t => .zugestellt t
  | .nichtZugestellt =>
    if v.anRichtigenAdressaten = true ∧ v.uebermittlungZulaessig = true then
      match v.zukommen with
      | .originalFestgestellt t => .zugestellt t
      | .nurKopieOderKenntnis => .nichtZugestellt
      | .nichtFestgestellt => .nichtZugestellt
    else .nichtZugestellt
  | .nochNichtZugestellt =>
    if v.anRichtigenAdressaten = true ∧ v.uebermittlungZulaessig = true then
      match v.zukommen with
      | .originalFestgestellt t => .zugestellt t
      | .nurKopieOderKenntnis => .nochNichtZugestellt
      | .nichtFestgestellt => .nochNichtZugestellt
    else .nochNichtZugestellt

/-- Befund (§ 7): Eine schon wirksame Zustellung ändert die Heilung nicht. -/
theorem wirksame_bleibt (v : Zustellvorgang) (t : Tag) (h : v.ohneHeilung = .zugestellt t) :
    mitHeilung v = .zugestellt t := by
  simp [mitHeilung, h]

/-- Befund (§ 7): Eine Zustellung gilt nach der Heilung nur dann als bewirkt, wenn sie es ohnehin war oder das
    Original festgestellt am selben Tag zugekommen ist. -/
theorem heilung_nur_bei_original (v : Zustellvorgang) (t : Tag) (h : mitHeilung v = .zugestellt t) :
    v.ohneHeilung = .zugestellt t ∨ v.zukommen = .originalFestgestellt t := by
  obtain ⟨o, z, a, u⟩ := v
  cases o with
  | zugestellt t' =>
    simp only [mitHeilung, Zustellung.zugestellt.injEq] at h
    exact Or.inl (by simp [h])
  | nichtZugestellt =>
    right
    simp only [mitHeilung] at h
    split at h
    · cases z with
      | originalFestgestellt t' => simp only [Zustellung.zugestellt.injEq] at h; simp [h]
      | nurKopieOderKenntnis => cases h
      | nichtFestgestellt => cases h
    · cases h
  | nochNichtZugestellt =>
    right
    simp only [mitHeilung] at h
    split at h
    · cases z with
      | originalFestgestellt t' => simp only [Zustellung.zugestellt.injEq] at h; simp [h]
      | nurKopieOderKenntnis => cases h
      | nichtFestgestellt => cases h
    · cases h

/-- Befund (Rechtsprechung, VwGH Ra 2024/18/0543, Ra 2025/10/0198): Eine Kopie oder die bloße Kenntnis des
    Inhalts heilt einen Mangel nicht. -/
theorem kopie_heilt_nicht (v : Zustellvorgang) (h : v.ohneHeilung = .nichtZugestellt)
    (hz : v.zukommen = .nurKopieOderKenntnis) : mitHeilung v = .nichtZugestellt := by
  unfold mitHeilung; simp [h, hz]

/-- Befund (Rechtsprechung, VwGH Ra 2025/10/0198 und Ra 2025/22/0044): Kommt das Dokument nicht der richtigen
    Person zu, heilt es nicht. -/
theorem falscher_adressat_heilt_nicht (v : Zustellvorgang) (h : v.ohneHeilung = .nichtZugestellt)
    (ha : v.anRichtigenAdressaten = false) : mitHeilung v = .nichtZugestellt := by
  unfold mitHeilung; simp [h, ha]

/-- Befund (Rechtsprechung, VwGH Ra 2024/18/0543): Eine unzulässige Übermittlung entfaltet auch durch Heilung
    keine Zustellwirkung. -/
theorem unzulaessige_uebermittlung_heilt_nicht (v : Zustellvorgang) (h : v.ohneHeilung = .nichtZugestellt)
    (hu : v.uebermittlungZulaessig = false) : mitHeilung v = .nichtZugestellt := by
  unfold mitHeilung; simp [h, hu]

/-- Befund (§ 7, Rechtsprechung): Sind alle Voraussetzungen erfüllt, gilt die Zustellung genau an dem Tag, an dem das
    Original festgestellt zugekommen ist, als bewirkt (nicht am Tag des Mangels oder der Kenntnis). -/
theorem heilung_am_tag_des_zukommens (t : Tag) :
    mitHeilung { ohneHeilung := .nichtZugestellt, zukommen := .originalFestgestellt t,
                 anRichtigenAdressaten := true, uebermittlungZulaessig := true } = .zugestellt t := by
  simp [mitHeilung]

/-- Beispiele (alle Ausgänge): Ein Bescheid wird mit Mangel versandt und kommt am 10. Dezember 2026 im Original zu:
    geheilt am 10. Dezember. Kommt nur eine Kopie zu, an die falsche Person, über eine unzulässige Übermittlung
    oder ist nichts festgestellt: nicht zugestellt. War die Zustellung ohnehin am 4. Dezember wirksam, bleibt es
    dabei. -/
theorem heilung_beispiele :
    mitHeilung { ohneHeilung := .nichtZugestellt, zukommen := .originalFestgestellt (tagNr 2026 12 10),
                 anRichtigenAdressaten := true, uebermittlungZulaessig := true } = .zugestellt (tagNr 2026 12 10) ∧
    mitHeilung { ohneHeilung := .nichtZugestellt, zukommen := .nurKopieOderKenntnis,
                 anRichtigenAdressaten := true, uebermittlungZulaessig := true } = .nichtZugestellt ∧
    mitHeilung { ohneHeilung := .nichtZugestellt, zukommen := .originalFestgestellt (tagNr 2026 12 10),
                 anRichtigenAdressaten := false, uebermittlungZulaessig := true } = .nichtZugestellt ∧
    mitHeilung { ohneHeilung := .nichtZugestellt, zukommen := .originalFestgestellt (tagNr 2026 12 10),
                 anRichtigenAdressaten := true, uebermittlungZulaessig := false } = .nichtZugestellt ∧
    mitHeilung { ohneHeilung := .nichtZugestellt, zukommen := .nichtFestgestellt,
                 anRichtigenAdressaten := true, uebermittlungZulaessig := true } = .nichtZugestellt ∧
    mitHeilung { ohneHeilung := .zugestellt (tagNr 2026 12 4), zukommen := .originalFestgestellt (tagNr 2026 12 10),
                 anRichtigenAdressaten := true, uebermittlungZulaessig := true } = .zugestellt (tagNr 2026 12 4) := by
  decide

end AustrianLawLean.ZustG.Grundsaetze
