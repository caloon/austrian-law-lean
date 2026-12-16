import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Befestigung von Rechten: Sicherung durch Verpflichtung eines Dritten oder Verpfändung (§§ 1342, 1343, 1344, 1345, 1347 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Dritter Theil, Erstes Hauptstück „Von Befestigung der Rechte und Verbindlichkeiten“: § 1342 (`NOR12019087`), § 1343 (`NOR12019088`), § 1344 (`NOR12019089`), § 1345 (`NOR12019090`), § 1347 (`NOR12019092`). Die Bürgschaft (§ 1346) steht in `ABGB.BuergschaftVertrag`, die Gesamtschuld (§§ 888 bis 896) in `ABGB.Solidarschuld` und `ABGB.Teilschuld`, der Pfandvertrag in `ABGB.Pfandvertrag`.

Zitate:
* **§ 1342 ABGB:** „Sowohl Personenrechte als Sachenrechte, und daraus entspringende Verbindlichkeiten können gleichförmig befestiget, umgeändert und aufgehoben werden.“
* **§ 1343 ABGB (Arten der Befestigung eines Rechtes):** „Die rechtlichen Arten der Sicherstellung einer Verbindlichkeit und der Befestigung eines Rechtes, durch welche dem Berechtigten ein neues Recht eingeräumet wird, sind: die Verpflichtung eines Dritten für den Schuldner, und die Verpfändung.“
* **§ 1344 ABGB:** „Ein Dritter kann sich dem Gläubiger für den Schuldner auf dreyerley Art verpflichten: ein Mahl, wenn er mit Einwilligung des Gläubigers die Schuld als Alleinzahler übernimmt; dann, wenn er der Verbindlichkeit als Mitschuldner beytritt; endlich, wenn er sich für die Befriedigung des Gläubigers auf den Fall verbindet, daß der erste Schuldner die Verbindlichkeit nicht erfülle.“
* **§ 1345 ABGB:** „Wenn jemand mit Einwilligung des Gläubigers die ganze Schuld eines Andern übernimmt; so geschieht keine Befestigung, sondern eine Umänderung der Verbindlichkeit, wovon in dem folgenden Hauptstücke gehandelt wird.“
* **§ 1347 ABGB (b) Als Mitschuldner):** „Wenn jemand, ohne die den Bürgen zu Statten kommende Bedingung, einer Verbindlichkeit als Mitschuldner beytritt; so entsteht eine Gemeinschaft mehrerer Mitschuldner; deren rechtliche Folgen nach den in dem Hauptstücke von Verträgen überhaupt gegebenen Vorschriften zu beurtheilen sind (§§. 888 – 896).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1342"` (0 Treffer), `"ABGB §1343"` (1 Treffer, gelesen), `"ABGB §1344"` (3 Treffer, alle gelesen), `"ABGB §1345"` (0 Treffer), `"ABGB §1347"` (17 Treffer, die ersten zehn mit Text gelesen). Nicht abgefragt: die übrigen 7 Treffer zu § 1347, VwGH und VfGH.
* **§ 1344, OGH RS0032011** (`ECLI:AT:OGH0002:1976:RS0032011`, 1 Ob 568/76 u. a.; zuletzt 17. 12. 2010; auch zu § 1347): »Im Zweifel ist Bürgschaft, nicht Schuldbeitritt anzunehmen, letzterer zumindest in der Regel nur dann, wenn ein unmittelbares rechtliches oder wirtschaftliches Interesse an der Erfüllung der Verbindlichkeit des ersten Schuldners besteht.« Das ist `deutungImZweifel`.
* **§ 1344, OGH RS0032041** (`ECLI:AT:OGH0002:1958:RS0032041`, 3 Ob 471/58): § 1344, zweiter Fall, setze voraus, »daß die Verbindlichkeit des Schuldners aufrecht bleibt und neben diesen ein weiterer Schuldner tritt«. Das ist die Bedingung, dass der Altschuldner verpflichtet bleibt (Eingabe von `beitrittArt`). **RS0018120** (`ECLI:AT:OGH0002:1986:RS0018120`, 1 Ob 634/86): »Unter Interzession ist das Einstehen für eine materiell fremde Verbindlichkeit zu verstehen.« Begriff, nicht modelliert (siehe `KSchG.Interzession`).
* **§ 1347, OGH RS0032137** (`ECLI:AT:OGH0002:1976:RS0032137`, 1 Ob 568/76 u. a.; zuletzt 21. 11. 2023): »Der Unterschied zwischen Bürgschaft und Beitritt als Mitschuldner liegt in der für die erstgenannte Verpflichtung geltenden Subsidiarität und Akzessorität.« Die Schuld des Beitretenden sei im Zeitpunkt der Entstehung davon abhängig, dass die Schuld besteht, »in ihrem Fortbestand ist sie aber als Solidarschuld eine selbständige Schuld«. Das sind `subsidiaer` und `akzessorisch`.
* **§ 1347, OGH RS0108117** (`ECLI:AT:OGH0002:1997:RS0108117`, 1 Ob 138/97v u. a.; zuletzt 29. 6. 2020): Der Schuldbeitritt (kumulative Schuldübernahme) begründe »eine Solidarverpflichtung des Beitretenden und bedarf keiner Zustimmung des Gläubigers«. Er unterliege »keinen besonderen Formvorschriften«. Erfolge er durch Schuldnervertrag, sei er ein echter Vertrag zugunsten Dritter mit Ablehnungsrecht des Gläubigers. Siehe `ABGB.VertragZugunstenDritter`; die Formfrage steht unter Spannungen in `ABGB.BuergschaftVertrag`.
* **§ 1347, OGH RS0032220** (`ECLI:AT:OGH0002:1976:RS0032220`, 1 Ob 568/76 u. a.; zuletzt 20. 4. 2010): »Der Schuldbeitritt setzt keine schriftliche Verpflichtungserklärung voraus.« **RS0126111** (`ECLI:AT:OGH0002:2010:RS0126111`, 4 Ob 205/09i, 20. 4. 2010): »Die Rechtsprechung zur Formfreiheit eines zum Zweck der Gutstehung erklärten Schuldbeitritts kann nicht aufrecht erhalten werden.« **RS0126112, RS0126113** (zuletzt 6 Ob 71/24w, 26. 3. 2025): analoge Anwendung des Schriftformerfordernisses des § 1346 Abs 2 auf die Interzession (siehe `KSchG.Interzession`).
* **§ 1347, OGH RS0032130, RS0127523, RS0016949** (je gelesen): Sorgfaltspflichten des Gläubigers auch gegenüber dem Solidarschuldner einer materiell fremden Schuld (RS0032130), Teilzahlung bei teilweiser Interzession (RS0127523), Patronatserklärung (RS0016949). Nicht modelliert.
* **§ 1343, OGH RS0124691** (`ECLI:AT:OGH0002:2009:RS0124691`, 9 Ob 85/08b): Abtretung eines Konkurrenzverbots im Rahmen des § 1393. Nicht modelliert (betrifft die Abtretung, nicht die Befestigung).
* Zu den §§ 1342 und 1345 gibt es unter „Justiz“ keinen Rechtssatz im RIS.

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1344 verlangt für den Alleinzahler die „Einwilligung des Gläubigers“; § 1345 spricht von der „ganzen Schuld“. Ohne Einwilligung oder bei einem Teil sagt § 1345 nichts; das Modell gibt dort keine Wirkung an (`uebernahmeWirkung` ist `none`).
* § 1347 spricht von „die den Bürgen zu Statten kommende Bedingung“ und meint die Bedingung des § 1344 dritte Art („auf den Fall verbindet, daß der erste Schuldner die Verbindlichkeit nicht erfülle“). Das Modell liest sie so (`beitrittArt`).
* § 1347 sagt, die Folgen seien nach den §§ 888 bis 896 zu beurteilen. Diese umfassen die teilbare und die unteilbare Verbindlichkeit (`ABGB.Teilschuld`) und die Gesamtschuld (`ABGB.Solidarschuld`); welche gilt, sagt § 1347 nicht. Die Rechtsprechung nennt den Beitretenden einen Solidarschuldner (RS0108117, RS0032137).

### § 1344: Im Zweifel Bürgschaft statt Schuldbeitritt
**Art:** Ergänzung

**Wortlaut:** § 1344 „Ein Dritter kann sich dem Gläubiger für den Schuldner auf dreyerley Art verpflichten: ein Mahl, wenn er mit Einwilligung des Gläubigers die Schuld als Alleinzahler übernimmt; dann, wenn er der Verbindlichkeit als Mitschuldner beytritt; endlich, wenn er sich für die Befriedigung des Gläubigers auf den Fall verbindet, daß der erste Schuldner die Verbindlichkeit nicht erfülle.“ (`NOR12019089`)

**Rechtsprechung:** OGH RS0032011: »Im Zweifel ist Bürgschaft, nicht Schuldbeitritt anzunehmen, letzterer zumindest in der Regel nur dann, wenn ein unmittelbares rechtliches oder wirtschaftliches Interesse an der Erfüllung der Verbindlichkeit des ersten Schuldners besteht.«

**Modell:** Der Wortlaut nennt die drei Arten, aber keine Regel für den Zweifel. Das Modell führt die Zweifelsregel als Deutung nach dem Interesse (`deutungImZweifel`): Ohne Interesse Bürgschaft (`zweifel_ohne_interesse_buergschaft`), mit Interesse bleibt der Beitritt möglich (`zweifel_mit_interesse_beitritt_moeglich`), ist das Interesse offen, bleibt die Deutung offen (`zweifel_offen_bleibt_offen`). Das Interesse ist eine Wertung (unbestimmter Rechtsbegriff).

## Befunde

* **§ 1343: Sicherung gibt es als Verpflichtung eines Dritten oder als Verpfändung (`sicherungsart_beispiele`); § 1345: Wer mit Einwilligung des Gläubigers die ganze Schuld übernimmt, befestigt nicht, sondern ändert um (`alleinzahler_keine_befestigung`, `uebernahme_ist_umaenderung`); Mitschuldner, Bürge und Pfand befestigen (`andere_mittel_befestigen`).**
* **§ 1344: Ohne Einwilligung des Gläubigers oder bei nur teilweiser Übernahme ist § 1345 nicht anwendbar (`uebernahme_braucht_einwilligung_und_ganze_schuld`).**
* **§ 1347: Der Beitritt ohne Bedingung begründet die Mitschuldnerschaft, der Beitritt mit Bedingung für den Fall der Nichterfüllung die Bürgschaft (`beitritt_ohne_bedingung_mitschuldner`, `beitritt_mit_bedingung_buerge`); beide nehmen den Altschuldner nicht heraus (`beitritt_braucht_bleibenden_altschuldner`).**
* **Rechtsprechung: Bürgschaft ist subsidiär und akzessorisch, der Beitritt nicht (`buerge_subsidiaer_akzessorisch`, `mitschuldner_weder_noch`); im Zweifel Bürgschaft (`deutung_monoton`, `deutung_exakt`), siehe Spannungen.**
* **Nicht-Leerheit:** `befestigung_beispiele` erreicht jeden Ausgang von `befestigung`, `uebernahmeWirkung`, `beitrittArt` und `deutungImZweifel`.

**Annahmen:** (1) Ob die ganze Schuld übernommen wird, ob der Gläubiger einwilligt, ob die Bedingung der Nichterfüllung des ersten Schuldners vereinbart ist und ob der Altschuldner verpflichtet bleibt, sind Tatsachen als Eingaben. (2) Das unmittelbare rechtliche oder wirtschaftliche Interesse an der Erfüllung (RS0032011) ist eine Wertung (`ja`, `nein`, `offen`). (3) Die Rechtsfolgen der Mitschuldnerschaft sind nicht gerechnet, sondern in `ABGB.Solidarschuld` und `ABGB.Teilschuld` nachzulesen. (4) § 1342 sagt nur, dass Rechte und Verbindlichkeiten „befestiget, umgeändert und aufgehoben werden“ können; das Modell gibt dazu keine Rechenregel.

## Nicht modelliert

* § 1342: nur zitiert (Aussage über die Möglichkeit der Befestigung, Umänderung und Aufhebung ohne Rechenregel).
* § 1343: Begriff der Sicherung im Einzelnen, Garantie und Patronatserklärung als nicht genannte Sicherungen (RS0016949), Abtretung (RS0124691).
* § 1344: Schuldübernahme im Einzelnen (§§ 1405 ff), Interzession als Begriff (RS0018120, `KSchG.Interzession`).
* § 1345: Umänderung der Verbindlichkeit im folgenden Hauptstück (§ 1375 ff, siehe `ABGB.Novation`).
* § 1347: Rechtsfolgen der Gesamtschuld (`ABGB.Solidarschuld`), Sorgfaltspflichten des Gläubigers (RS0032130), Teilinterzession (RS0127523), Beitritt als Vertrag zugunsten Dritter (RS0108117), Formpflicht (RS0126111 bis RS0126113, siehe `ABGB.BuergschaftVertrag`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1342–1345, 1347 ABGB, OGH RS0032011, RS0032130 | `uebernahme_ist_umaenderung`, `beitritt_ohne_bedingung_mitschuldner`, `buerge_subsidiaer_akzessorisch`, `deutung_exakt`

namespace AustrianLawLean.ABGB.Befestigung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Arten der Sicherung (§§ 1343, 1344, 1345 ABGB) -/

/-- § 1343: Die rechtlichen Arten der Sicherstellung und Befestigung sind die Verpflichtung eines Dritten für den Schuldner und die Verpfändung. -/
inductive Sicherungsart where
  /-- Die Verpflichtung eines Dritten für den Schuldner. -/
  | verpflichtungDritter
  /-- Die Verpfändung. -/
  | verpfaendung
  deriving DecidableEq, Repr

/-- Die Mittel, mit denen jemand für eine fremde Verbindlichkeit einstehen kann: die drei Arten des § 1344 und das Pfand des § 1343. -/
inductive Mittel where
  /-- Der Dritte übernimmt mit Einwilligung des Gläubigers die Schuld als Alleinzahler (§ 1344 erste Art). -/
  | alleinzahler
  /-- Der Dritte tritt der Verbindlichkeit als Mitschuldner bei (§ 1344 zweite Art). -/
  | mitschuldner
  /-- Der Dritte verbindet sich auf den Fall, dass der erste Schuldner nicht erfüllt: Bürge (§ 1344 dritte Art). -/
  | buerge
  /-- Verpfändung (§ 1343). -/
  | pfand
  deriving DecidableEq, Repr

/-- § 1343 mit § 1345: Welche Sicherungsart ein Mittel darstellt. Der Alleinzahler befestigt nicht: „so geschieht keine Befestigung, sondern eine Umänderung der Verbindlichkeit“; dann ist keine Sicherungsart zu nennen (`none`). -/
def befestigung : Mittel → Option Sicherungsart
  | .alleinzahler => none
  | .mitschuldner => some .verpflichtungDritter
  | .buerge => some .verpflichtungDritter
  | .pfand => some .verpfaendung

/-- **Befund (§ 1345):** Der Alleinzahler befestigt nicht. -/
theorem alleinzahler_keine_befestigung : befestigung .alleinzahler = none := rfl

/-- **Befund (§§ 1343, 1344):** Mitschuldner, Bürge und Pfand befestigen: die ersten beiden durch Verpflichtung eines Dritten, das Pfand durch Verpfändung. -/
theorem andere_mittel_befestigen (m : Mittel) (h : m ≠ .alleinzahler) :
    (befestigung m).isSome = true ∧ (befestigung m = some .verpfaendung ↔ m = .pfand) := by
  cases m <;> simp_all [befestigung]

/-- Wirkung einer Übernahme der Schuld. -/
inductive Wirkung where
  /-- Keine Befestigung, sondern Umänderung der Verbindlichkeit (§ 1345). -/
  | umaenderung
  deriving DecidableEq, Repr

/-- § 1345: Übernimmt jemand mit Einwilligung des Gläubigers die ganze Schuld eines Anderen, so ist das eine Umänderung der Verbindlichkeit. Fehlt die Einwilligung oder wird nur ein Teil übernommen, sagt § 1345 nichts (`none`). -/
def uebernahmeWirkung (ganzeSchuld einwilligungGlaeubiger : Bool) : Option Wirkung :=
  if ganzeSchuld && einwilligungGlaeubiger then some .umaenderung else none

/-- **Befund (§ 1345):** Mit Einwilligung und ganzer Schuld ist die Übernahme eine Umänderung, nicht Befestigung. -/
theorem uebernahme_ist_umaenderung : uebernahmeWirkung true true = some .umaenderung := rfl

/-- **Befund (§ 1344 erste Art, § 1345, Grenze beidseitig):** Fehlt die Einwilligung oder wird nur ein Teil übernommen, trifft § 1345 keine Aussage; beides ist nötig. -/
theorem uebernahme_braucht_einwilligung_und_ganze_schuld :
    uebernahmeWirkung true false = none ∧ uebernahmeWirkung false true = none ∧ uebernahmeWirkung false false = none := by
  decide

/-! ## Beitritt: Mitschuldner oder Bürge (§§ 1344, 1347 ABGB) -/

/-- Die Verpflichtung eines Dritten, die befestigt: Mitschuldner oder Bürge. -/
inductive Verpflichtung where
  /-- Mitschuldner (§ 1347). -/
  | mitschuldner
  /-- Bürge (§ 1344 dritte Art, § 1346). -/
  | buerge
  deriving DecidableEq, Repr

/-- § 1347 mit § 1344: Tritt jemand ohne die den Bürgen zustatten kommende Bedingung bei, entsteht eine Mitschuldnerschaft; mit der Bedingung („auf den Fall verbindet, daß der erste Schuldner die Verbindlichkeit nicht erfülle“) ist es die Bürgschaft. Voraussetzung ist, dass der Altschuldner verpflichtet bleibt (RS0032041); sonst ist es keiner der beiden Fälle (`none`). -/
def beitrittArt (altschuldnerBleibt ohneBuergenbedingung : Bool) : Option Verpflichtung :=
  if altschuldnerBleibt then some (if ohneBuergenbedingung then .mitschuldner else .buerge) else none

/-- **Befund (§ 1347):** Beitritt ohne die Bedingung des Bürgen: Mitschuldner. -/
theorem beitritt_ohne_bedingung_mitschuldner : beitrittArt true true = some .mitschuldner := rfl

/-- **Befund (§ 1344 dritte Art):** Beitritt mit der Bedingung für den Fall der Nichterfüllung: Bürge. -/
theorem beitritt_mit_bedingung_buerge : beitrittArt true false = some .buerge := rfl

/-- **Befund (RS0032041):** Bleibt der Altschuldner nicht verpflichtet, liegt weder Mitschuldnerschaft noch Bürgschaft vor, gleich wie die Bedingung lautet. -/
theorem beitritt_braucht_bleibenden_altschuldner (b : Bool) : beitrittArt false b = none := rfl

/-- Subsidiär: Der Dritte kommt nur als Nachschuldner hinzu. Der Bürge ist subsidiär (§ 1346 Abs 1 und RS0032137), der Mitschuldner nicht. -/
def subsidiaer : Verpflichtung → Bool
  | .buerge => true
  | .mitschuldner => false

/-- Akzessorisch: Die Schuld hängt auch in ihrem Fortbestand von der Hauptschuld ab. Bei der Bürgschaft ja, beim Mitschuldner nur in der Entstehung, nicht im Fortbestand (RS0032137). -/
def akzessorisch : Verpflichtung → Bool
  | .buerge => true
  | .mitschuldner => false

/-- **Befund (RS0032137):** Die Bürgschaft ist subsidiär und akzessorisch. -/
theorem buerge_subsidiaer_akzessorisch : subsidiaer .buerge = true ∧ akzessorisch .buerge = true := by decide

/-- **Befund (RS0032137, Gegenprobe):** Der Mitschuldner ist weder subsidiär noch (im Fortbestand) akzessorisch; das unterscheidet ihn vom Bürgen. -/
theorem mitschuldner_weder_noch : subsidiaer .mitschuldner = false ∧ akzessorisch .mitschuldner = false := by decide

/-! ## Der Zweifelsfall (RS0032011) -/

/-- Wie ein zweifelhaftes Einstehen des Dritten gedeutet wird. -/
inductive Deutung where
  /-- Im Zweifel Bürgschaft. -/
  | buergschaft
  /-- Der Beitritt als Mitschuldner ist nicht ausgeschlossen, weil ein Interesse an der Erfüllung besteht. -/
  | beitrittMoeglich
  /-- Ob die Ausnahme (Interesse) vorliegt, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- RS0032011: »Im Zweifel ist Bürgschaft, nicht Schuldbeitritt anzunehmen, letzterer zumindest in der Regel nur dann, wenn ein unmittelbares rechtliches oder wirtschaftliches Interesse an der Erfüllung der Verbindlichkeit des ersten Schuldners besteht.« Das Interesse ist eine Wertung; mit Interesse ist der Beitritt nur möglich, nicht zwingend (»zumindest in der Regel nur dann«). -/
def deutungImZweifel (interesse : Wertung) : Deutung :=
  match interesse with
  | .nein => .buergschaft
  | .ja => .beitrittMoeglich
  | .offen => .offen

/-- **Befund (RS0032011):** Ohne Interesse an der Erfüllung gilt im Zweifel die Bürgschaft. -/
theorem zweifel_ohne_interesse_buergschaft : deutungImZweifel .nein = .buergschaft := rfl

/-- **Befund (RS0032011):** Mit Interesse ist der Beitritt möglich, aber nicht zwingend: Das Ergebnis ist nicht die Bürgschaft und auch nicht „offen“. -/
theorem zweifel_mit_interesse_beitritt_moeglich :
    deutungImZweifel .ja = .beitrittMoeglich ∧ deutungImZweifel .ja ≠ .buergschaft := by decide

/-- **Befund (RS0032011, offene Wertung):** Ist das Interesse nicht entschieden, bleibt die Deutung offen; sie wird nicht stillschweigend zur Bürgschaft. -/
theorem zweifel_offen_bleibt_offen : deutungImZweifel .offen = .offen := rfl

/-- Die Deutung als flacher Ergebnistyp mit dem Offen-Ausgang `Deutung.offen`. -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Deutung :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Deutung.offen

/-- **Satz (Monotonie, Schnittstelle):** Entscheidet man das Interesse, verfeinert sich die Deutung: Eine entschiedene Deutung bleibt gleich, die offene darf sich entscheiden. -/
theorem deutung_monoton : AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton deutungImZweifel := by
  intro a a' h
  show deutungImZweifel a = .offen ∨ deutungImZweifel a = deutungImZweifel a'
  rcases h with h | h
  · left; subst h; rfl
  · right; rw [h]

/-- **Satz (Exaktheit, Schnittstelle):** Die Deutung ist offen nur, wenn das Interesse offen ist und beide Entscheidungen verschieden ausgehen: Ja führt zu „Beitritt möglich“, Nein zur Bürgschaft. -/
theorem deutung_exakt : AustrianLawLean.Grundlagen.WertungSchnittstelle.Exakt deutungImZweifel := by
  intro a ha
  cases a with
  | ja => exact absurd (show deutungImZweifel .ja ≠ .offen by decide) ha
  | nein => exact absurd (show deutungImZweifel .nein ≠ .offen by decide) ha
  | offen =>
    refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩
    · show deutungImZweifel .ja ≠ .offen; decide
    · show deutungImZweifel .nein ≠ .offen; decide
    · show ¬ (deutungImZweifel .ja = .offen ∨ deutungImZweifel .ja = deutungImZweifel .nein); decide

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang von `befestigung`, `uebernahmeWirkung`, `beitrittArt` und `deutungImZweifel` kommt vor, die Sicherungsarten beider Arten eingeschlossen. -/
theorem befestigung_beispiele :
    befestigung .mitschuldner = some .verpflichtungDritter ∧ befestigung .buerge = some .verpflichtungDritter ∧
    befestigung .pfand = some .verpfaendung ∧ befestigung .alleinzahler = none ∧
    uebernahmeWirkung true true = some .umaenderung ∧ uebernahmeWirkung true false = none ∧
    beitrittArt true true = some .mitschuldner ∧ beitrittArt true false = some .buerge ∧ beitrittArt false true = none ∧
    deutungImZweifel .nein = .buergschaft ∧ deutungImZweifel .ja = .beitrittMoeglich ∧ deutungImZweifel .offen = .offen := by
  decide

/-- **Befund (Sicherungsarten, § 1343):** Es gibt genau die zwei genannten Arten; beide kommen als Ergebnis vor. -/
theorem sicherungsart_beispiele :
    (∀ s : Sicherungsart, s = .verpflichtungDritter ∨ s = .verpfaendung) ∧
    (∃ m, befestigung m = some .verpflichtungDritter) ∧ (∃ m, befestigung m = some .verpfaendung) := by
  refine ⟨fun s => by cases s <;> simp, ⟨.buerge, rfl⟩, ⟨.pfand, rfl⟩⟩

end AustrianLawLean.ABGB.Befestigung
