import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Verfahrenshilfe (§ 8a VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 8a (`NOR40265848`).

Zitate:
* **§ 8a VwGVG:**
  * § 8a Abs 1 Satz 1: „Soweit durch Bundes- oder Landesgesetz nicht anderes bestimmt ist, ist einer Partei Verfahrenshilfe zu bewilligen, soweit die Partei außerstande ist, die Kosten der Führung des Verfahrens ohne Beeinträchtigung des notwendigen Unterhalts zu bestreiten, und die beabsichtigte Rechtsverfolgung oder Rechtsverteidigung nicht als offenbar mutwillig oder aussichtslos erscheint.“
  * § 8a Abs 1 Satz 2: „Juristischen Personen ist Verfahrenshilfe sinngemäß mit der Maßgabe zu bewilligen, dass an die Stelle des Bestreitens der Kosten der Führung des Verfahrens ohne Beeinträchtigung des notwendigen Unterhalts das Aufbringen der zur Führung des Verfahrens erforderlichen Mittel durch die Partei oder die an der Führung des Verfahrens wirtschaftlich Beteiligten tritt.“
  * § 8a Abs 2 Satz 1: „Soweit in diesem Paragraphen nicht anderes bestimmt ist, sind die Voraussetzungen und die Wirkungen der Bewilligung der Verfahrenshilfe nach den Vorschriften der Zivilprozessordnung – ZPO, RGBl. Nr. 113/1895, zu beurteilen.“
  * § 8a Abs 2 Satz 2: „Die Bewilligung der Verfahrenshilfe schließt das Recht ein, dass der Partei ohne weiteres Begehren zur Abfassung und Einbringung der Beschwerde, des Vorlageantrags, des Antrags auf Wiederaufnahme des Verfahrens oder des Antrags auf Wiedereinsetzung in den vorigen Stand oder zur Vertretung bei der Verhandlung ein Rechtsanwalt beigegeben wird.“
  * § 8a Abs 3 Satz 1: „Der Antrag auf Bewilligung der Verfahrenshilfe ist schriftlich zu stellen.“
  * § 8a Abs 3 Satz 2: „Der Antrag ist bis zur Vorlage der Beschwerde bei der Behörde und ab Vorlage der Beschwerde beim Verwaltungsgericht einzubringen; ein ab Vorlage der Beschwerde vor Zustellung der Mitteilung über deren Vorlage an das Verwaltungsgericht bei der Behörde gestellter Antrag gilt als beim Verwaltungsgericht gestellt und ist diesem unverzüglich vorzulegen.“
  * § 8a Abs 3 Satz 3: „Für Verfahren über Beschwerden gemäß Art. 130 Abs. 1 Z 2 B-VG ist der Antrag unmittelbar beim Verwaltungsgericht einzubringen.“
  * § 8a Abs 4 Satz 1: „Der Antrag auf Bewilligung der Verfahrenshilfe kann ab Erlassung des Bescheides bzw. ab dem Zeitpunkt, in dem der Betroffene Kenntnis von der Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt erlangt hat, gestellt werden.“
  * § 8a Abs 4 Satz 2: „Wird die Bewilligung der Verfahrenshilfe zur Abfassung und Einbringung einer Säumnisbeschwerde beantragt, kann dieser Antrag erst nach Ablauf der Entscheidungsfrist gestellt werden.“
  * § 8a Abs 4 Satz 3: „Sobald eine Partei Säumnisbeschwerde erhoben hat, kann der Antrag auf Bewilligung der Verfahrenshilfe auch von den anderen Parteien gestellt werden.“
  * § 8a Abs 5: „In dem Antrag auf Bewilligung der Verfahrenshilfe ist die Rechtssache bestimmt zu bezeichnen, für die die Bewilligung der Verfahrenshilfe begehrt wird.“
  * § 8a Abs 6 Satz 1: „Die Behörde hat dem Verwaltungsgericht den Antrag auf Bewilligung der Verfahrenshilfe und die Akten des Verfahrens unverzüglich vorzulegen.“
  * § 8a Abs 6 Satz 2: „Hat das Verwaltungsgericht die Bewilligung der Verfahrenshilfe beschlossen, so hat es den Ausschuss der zuständigen Rechtsanwaltskammer zu benachrichtigen, damit der Ausschuss einen Rechtsanwalt zum Vertreter bestelle.“
  * § 8a Abs 6 Satz 3: „Dabei hat der Ausschuss Wünschen der Partei zur Auswahl der Person des Vertreters im Einvernehmen mit dem namhaft gemachten Rechtsanwalt nach Möglichkeit zu entsprechen.“
  * § 8a Abs 7 Satz 1: „Hat die Partei innerhalb der Beschwerdefrist die Bewilligung der Verfahrenshilfe beantragt, so beginnt für sie die Beschwerdefrist mit dem Zeitpunkt zu laufen, in dem der Beschluss über die Bestellung des Rechtsanwalts zum Vertreter und der anzufechtende Bescheid diesem zugestellt sind.“
  * § 8a Abs 7 Satz 2: „Wird der rechtzeitig gestellte Antrag abgewiesen, so beginnt die Beschwerdefrist mit der Zustellung des abweisenden Beschlusses an die Partei zu laufen.“
  * § 8a Abs 7 Satz 3: „Entsprechendes gilt für die Fristen, die sich auf die sonstigen in Abs. 2 genannten Anträge beziehen.“
  * § 8a Abs 8: „Die Bestellung des Rechtsanwalts zum Vertreter erlischt mit dem Einschreiten eines Bevollmächtigten.“
  * § 8a Abs 9: „In Verfahrenshilfesachen ist die Wiederaufnahme des Verfahrens nicht zulässig.“
  * § 8a Abs 10: „Der Aufwand ist von jenem Rechtsträger zu tragen, in dessen Namen das Verwaltungsgericht in der Angelegenheit handelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 8a (0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur,
dass im RIS (Justiz) unter „VwGVG §8a“ nichts verzeichnet ist; die Verfahrenshilfe vor den Verwaltungsgerichten ist ein Gegenstand
des VwGH und des VfGH, den dieses Paket nicht abgefragt hat. Das Modell stützt sich allein auf den Wortlaut.

## Spannungen

**Wortlautfragen, die das Modell nicht entscheidet:**
* **„Ab“ in Abs 4 Satz 1:** Der Antrag „kann ab Erlassung des Bescheides“ gestellt werden. Ob er davor unzulässig ist oder
  bloß verfrüht (und wie § 13 AVG damit umgeht), sagt § 8a nicht. Das Modell liest „ab“ als frühesten Zeitpunkt
  (`Zeitpunkt.nochNichtMoeglich`) und sagt nichts über die Rechtsfolge eines verfrühten Antrags.
* **Abs 7 Satz 1 und die zwei Zustellungen:** Die Frist beginnt, wenn Beschluss und Bescheid dem Rechtsanwalt „zugestellt sind“.
  Das Modell nimmt den späteren der beiden Tage (`Ausgang.bestellt`).
* **Abs 7 Satz 3 „Entsprechendes“:** Welche Fristen der sonstigen in Abs 2 genannten Anträge gemeint sind (Vorlageantrag,
  Wiederaufnahme, Wiedereinsetzung) und wie lang sie sind, regeln andere Paragraphen; die Länge ist Parameter (`wochen`).
* **Rechtsfolge fehlender Voraussetzungen in Abs 1:** Der Satz sagt, wann Verfahrenshilfe „zu bewilligen“ ist. Er sagt nicht
  ausdrücklich, dass sie sonst nicht bewilligt wird; das Modell nennt den Ausgang `keinAnspruchNachAbs1`.

## Befunde

* **Bewilligung (`bewilligung_beispiele`, `bewilligung_monoton_exakt`):** Mittellosigkeit und fehlende offenbare Mutwilligkeit oder
  Aussichtslosigkeit müssen beide vorliegen; ein feststehendes „nein“ schlägt ein offenes. Für juristische Personen gilt dieselbe
  Prüfung mit dem Maßstab der Mittelaufbringung (`juristische_person_gleiche_pruefung`).
* **Beigabe eines Rechtsanwalts (`ra_beigabe_beispiele`):** Für Beschwerde, Vorlageantrag, Wiederaufnahme, Wiedereinsetzung und
  die Verhandlung wird ohne weiteres Begehren ein Rechtsanwalt beigegeben; für andere Handlungen sagt der Satz nichts (`none`).
* **Adressat des Antrags (`antrag_adressat_beispiele`):** Bei Zwangsgewalt immer das Verwaltungsgericht, sonst bis zur Vorlage die
  Behörde und danach das Verwaltungsgericht; ein nach der Vorlage, aber vor Zustellung der Mitteilung bei der Behörde gestellter Antrag
  gilt als beim Verwaltungsgericht gestellt (`gilt_als_gestellt_beispiele`).
* **Zeitpunkt (`zeitpunkt_beispiele`, `saeumnis_antrag_gdw_erhebbar`):** Der Antrag zur Säumnisbeschwerde ist genau dann möglich,
  wenn die Säumnisbeschwerde selbst erhebbar wäre; die anderen Parteien können erst nach erhobener Säumnisbeschwerde.
* **Beschwerdefrist beginnt neu (`frist_neu_beispiele`, `neubeginn_nicht_vor_zustellung`):** Hat die Partei rechtzeitig die
  Verfahrenshilfe beantragt, läuft die Beschwerdefrist ab der Zustellung des Bestellungsbeschlusses und des Bescheides an den
  Rechtsanwalt bzw. des abweisenden Beschlusses an die Partei; ohne rechtzeitigen Antrag sagt Abs 7 nichts (`none`).
* **Wiederaufnahme (`wiederaufnahme_beispiele`):** In Verfahrenshilfesachen ist sie nicht zulässig; sonst regelt § 8a nichts.

**Annahmen:** Die Wertungen (Mittellosigkeit, Mutwilligkeit, Aussichtslosigkeit) entscheidet der Aufrufer; Tage sind
Tageszahlen (`AVG/Fristen.lean`). Die Voraussetzungen und Wirkungen der Verfahrenshilfe im Übrigen richten sich nach der ZPO.

## Nicht modelliert

* Die ZPO-Vorschriften über Voraussetzungen und Wirkungen der Verfahrenshilfe (§ 8a Abs 2 Satz 1 verweist darauf; das ZPO-Recht
  ist nicht Teil dieses Moduls).
* @nicht-modelliert p8a/abs2/satz1: Verweis auf die ZPO für Voraussetzungen und Wirkungen; die ZPO-Vorschriften sind nicht Teil des Moduls.
* @nicht-modelliert p8a/abs6/satz1: Pflicht der Behörde zur unverzüglichen Vorlage ohne Zahl oder Frist; nur ein Vorgang zwischen Behörde und Verwaltungsgericht.
* @nicht-modelliert p8a/abs6/satz2: Benachrichtigung des Ausschusses der Rechtsanwaltskammer: Organisationsvorgang ohne Frist oder Zahl.
* @nicht-modelliert p8a/abs6/satz3: Auswahl des Vertreters im Einvernehmen mit dem namhaft gemachten Rechtsanwalt „nach Möglichkeit“: Ermessen der Rechtsanwaltskammer, keine prüfbare Voraussetzung.
* @nicht-modelliert p8a/abs10: Zuordnung des Aufwands an den Rechtsträger, in dessen Namen das Verwaltungsgericht handelt: eine Zuordnung ohne Betrag oder Frist.

## Mutationstest

`tools/mutiere.py`, 16. Dezember 2026: 68 Mutanten, 62 gültig (6 ungültig), 61 getötet, 1 überlebt. Der Überlebende vertauscht in `bewilligung` die Operanden eines Kleene-`und`; die Verknüpfung ist kommutativ, der Mutant ist gleichwertig. `juristische_person_gleiche_pruefung` bricht keinen Mutanten (Gleichheitsaussage über alle Eingaben), `mittellos` hat keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8a VwGVG (Verfahrenshilfe) | `bewilligung_monoton_exakt`, `saeumnis_antrag_gdw_erhebbar`, `frist_neu_wie_beschwerdefrist`, `neubeginn_nicht_vor_zustellung`

namespace AustrianLawLean.VwGVG.Verfahrenshilfe

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt flach_monoton_exakt exakt_wertung)
open AustrianLawLean.VwGVG.Beschwerde (beschwerdefristWochen beschwerdefristEnde entscheidungsfristEnde saeumnisErhebbar)

/-! ## Bewilligung (Abs 1) -/

/-- Der Bedarf nach der Art der Partei: Bei natürlichen Personen entscheidet, ob die Kosten ohne Beeinträchtigung des notwendigen
    Unterhalts bestritten werden können, bei juristischen Personen, ob die Mittel durch die Partei oder die wirtschaftlich
    Beteiligten aufgebracht werden können. Beides sind Wertungen. -/
inductive Bedarf where
  /-- Natürliche Person: Kann sie die Kosten ohne Beeinträchtigung des notwendigen Unterhalts bestreiten? -/
  | natuerlichePerson (kostenOhneBeeintraechtigungDesUnterhalts : Wertung)
  /-- Juristische Person: Können Partei oder wirtschaftlich Beteiligte die erforderlichen Mittel aufbringen? -/
  | juristischePerson (mittelAufbringbar : Wertung)
  deriving DecidableEq, Repr

/-- § 8a Abs 1 Satz 1 und 2 VwGVG: Die Partei ist außerstande, die Kosten zu tragen (natürliche Person) bzw. die Mittel aufzubringen
    (juristische Person, „sinngemäß mit der Maßgabe“). Die Prüfung ist dieselbe, der Maßstab ein anderer.
    @key p8a/abs1/satz2 -/
def mittellos : Bedarf → Wertung
  | .natuerlichePerson w => Wertung.nicht w
  | .juristischePerson w => Wertung.nicht w

/-- Befund (Abs 1 Satz 2): Bei juristischen Personen wird dieselbe Prüfung mit dem Maßstab der Mittelaufbringung geführt. -/
theorem juristische_person_gleiche_pruefung (w : Wertung) :
    mittellos (.juristischePerson w) = mittellos (.natuerlichePerson w) := rfl

/-- Der Ausgang der Prüfung nach Abs 1. -/
inductive Bewilligung where
  /-- Verfahrenshilfe ist zu bewilligen. -/
  | bewilligen
  /-- Ein Bundes- oder Landesgesetz bestimmt anderes (Abs 1 Satz 1 „soweit … nicht anderes bestimmt ist“). -/
  | nachSondergesetz
  /-- Abs 1 begründet keinen Anspruch (der Satz sagt nicht, dass sonst nicht bewilligt wird). -/
  | keinAnspruchNachAbs1
  /-- Mittellosigkeit oder Mutwilligkeit bzw. Aussichtslosigkeit sind nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Bewilligung := Verfeinerbar.flach Bewilligung.offen

/-- § 8a Abs 1 VwGVG: Verfahrenshilfe ist zu bewilligen, soweit die Partei außerstande ist, die Kosten zu tragen (`mittellos`), und die
    beabsichtigte Rechtsverfolgung oder -verteidigung nicht als offenbar mutwillig oder aussichtslos erscheint
    (`mutwilligOderAussichtslos`, Wertung). Beides muss vorliegen (Kleene-`und`); ein feststehendes „nein“ schlägt ein offenes.
    Bestimmt ein Bundes- oder Landesgesetz anderes (`sondergesetz`), gilt Abs 1 nicht.
    @key p8a/abs1/satz1 -/
def bewilligung (sondergesetz : Bool) (b : Bedarf) (mutwilligOderAussichtslos : Wertung) : Bewilligung :=
  if sondergesetz then .nachSondergesetz
  else
    match Wertung.und (mittellos b) (Wertung.nicht mutwilligOderAussichtslos) with
    | .ja => .bewilligen
    | .nein => .keinAnspruchNachAbs1
    | .offen => .offen

/-- Befund (Abs 1, alle Ausgänge): Mittellos und nicht mutwillig: bewilligen; vermögend oder aussichtslos: kein Anspruch; Sondergesetz geht
    vor; offene Mittellosigkeit bei feststehender Aussichtslosigkeit: kein Anspruch (feststehend schlägt offen); offene Mittellosigkeit
    bei nicht mutwilliger Rechtsverfolgung: offen. -/
theorem bewilligung_beispiele :
    bewilligung false (.natuerlichePerson .nein) .nein = .bewilligen ∧
    bewilligung false (.natuerlichePerson .ja) .nein = .keinAnspruchNachAbs1 ∧
    bewilligung false (.natuerlichePerson .nein) .ja = .keinAnspruchNachAbs1 ∧
    bewilligung true (.natuerlichePerson .nein) .nein = .nachSondergesetz ∧
    bewilligung false (.natuerlichePerson .offen) .ja = .keinAnspruchNachAbs1 ∧
    bewilligung false (.natuerlichePerson .offen) .nein = .offen ∧
    bewilligung false (.juristischePerson .nein) .offen = .offen ∧
    bewilligung false (.juristischePerson .nein) .nein = .bewilligen := by
  decide

/-- **Satz (Monotonie und Exaktheit):** Ohne Sondergesetz ist die Bewilligung monoton in beiden Wertungen, und sie bleibt nur
    offen, wenn eine der beiden Wertungen wirklich die Entscheidung trägt (zwei Verfeinerungen führen zu `bewilligen` und
    `keinAnspruchNachAbs1`). -/
theorem bewilligung_monoton_exakt :
    letI := Verfeinerbar.flach Bewilligung.offen
    Monoton (fun p : Wertung × Wertung => bewilligung false (.natuerlichePerson p.1) p.2) ∧
    Exakt (fun p : Wertung × Wertung => bewilligung false (.natuerlichePerson p.1) p.2) := by
  refine flach_monoton_exakt Bewilligung.offen (fun p : Wertung × Wertung => Wertung.und (Wertung.nicht p.1) (Wertung.nicht p.2))
    (fun _ => Bewilligung.bewilligen) (fun _ => Bewilligung.keinAnspruchNachAbs1) (fun p => ?_) ?_ ?_
    (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by simp) (fun _ => by simp) (fun _ _ => by simp)
  · obtain ⟨a, b⟩ := p
    cases a <;> cases b <;> rfl
  · intro ⟨a, b⟩ ⟨a', b'⟩ ⟨ha, hb⟩
    exact Wertung.und_mono (Wertung.nicht_mono ha) (Wertung.nicht_mono hb)
  · exact Exakt.prod_und Wertung.verfeinert_refl Wertung.verfeinert_refl (Exakt.nicht exakt_wertung)
      (Exakt.nicht exakt_wertung)

/-! ## Beigabe eines Rechtsanwalts (Abs 2 Satz 2) -/

/-- Verfahrenshandlungen, für die Abs 2 Satz 2 die Beigabe eines Rechtsanwalts nennt, und sonstige. -/
inductive Handlung where
  /-- Abfassung und Einbringung der Beschwerde. -/
  | beschwerde
  /-- Abfassung und Einbringung des Vorlageantrags. -/
  | vorlageantrag
  /-- Antrag auf Wiederaufnahme des Verfahrens. -/
  | wiederaufnahme
  /-- Antrag auf Wiedereinsetzung in den vorigen Stand. -/
  | wiedereinsetzung
  /-- Vertretung bei der Verhandlung. -/
  | verhandlung
  /-- Jede andere Handlung (etwa die Revision), die Abs 2 Satz 2 nicht nennt. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 8a Abs 2 Satz 2 VwGVG: Die Bewilligung schließt das Recht ein, dass der Partei ohne weiteres Begehren zur Abfassung und
    Einbringung der Beschwerde, des Vorlageantrags, des Antrags auf Wiederaufnahme oder Wiedereinsetzung oder zur Vertretung bei der
    Verhandlung ein Rechtsanwalt beigegeben wird. Für andere Handlungen sagt der Satz nichts (`none`).
    @key p8a/abs2/satz2 -/
def raBeigabe : Handlung → Option Bool
  | .sonstige => none
  | _ => some true

/-- Befund (Abs 2 Satz 2): Alle fünf genannten Handlungen schließen die Beigabe ein, für sonstige sagt der Satz nichts. -/
theorem ra_beigabe_beispiele :
    raBeigabe .beschwerde = some true ∧ raBeigabe .vorlageantrag = some true ∧ raBeigabe .wiederaufnahme = some true ∧
    raBeigabe .wiedereinsetzung = some true ∧ raBeigabe .verhandlung = some true ∧ raBeigabe .sonstige = none := by
  decide

/-! ## Antrag: Form, Adressat und Zeitpunkt (Abs 3 bis 5) -/

/-- Mängel des Antrags nach Abs 3 Satz 1 und Abs 5. Die Rechtsfolge nennt § 8a nicht. -/
inductive Mangel where
  /-- Der Antrag ist nicht schriftlich gestellt (Abs 3 Satz 1). -/
  | nichtSchriftlich
  /-- Die Rechtssache ist nicht bestimmt bezeichnet (Abs 5). -/
  | rechtssacheNichtBestimmt
  deriving DecidableEq, Repr

/-- § 8a Abs 3 Satz 1 und Abs 5 VwGVG: Der Antrag ist schriftlich zu stellen und muss die Rechtssache bestimmt bezeichnen. Die
    Liste nennt die Mängel in der Reihenfolge des Gesetzes.
    @key p8a/abs3/satz1
    @key p8a/abs5 -/
def maengel (schriftlich rechtssacheBestimmt : Bool) : List Mangel :=
  (if schriftlich then [] else [.nichtSchriftlich]) ++ (if rechtssacheBestimmt then [] else [.rechtssacheNichtBestimmt])

/-- Befund (Abs 3 Satz 1, Abs 5): Ein schriftlicher, bestimmter Antrag hat keine Mängel; jeder Mangel erscheint einzeln und gemeinsam. -/
theorem maengel_beispiele :
    maengel true true = [] ∧ maengel false true = [.nichtSchriftlich] ∧ maengel true false = [.rechtssacheNichtBestimmt] ∧
    maengel false false = [.nichtSchriftlich, .rechtssacheNichtBestimmt] := by
  decide

/-- Bei wem der Antrag einzubringen ist. -/
inductive Adressat where
  /-- Bei der Behörde. -/
  | behoerde
  /-- Beim Verwaltungsgericht. -/
  | verwaltungsgericht
  deriving DecidableEq, Repr

/-- § 8a Abs 3 Satz 2 und 3 VwGVG: Der Antrag ist bis zur Vorlage der Beschwerde bei der Behörde, ab Vorlage beim Verwaltungsgericht
    einzubringen; für Beschwerden nach Art 130 Abs 1 Z 2 B-VG (`zwangsgewalt`) unmittelbar beim Verwaltungsgericht.
    @key p8a/abs3/satz3 -/
def antragAdressat (zwangsgewalt beschwerdeVorgelegt : Bool) : Adressat :=
  if zwangsgewalt || beschwerdeVorgelegt then .verwaltungsgericht else .behoerde

/-- § 8a Abs 3 Satz 2 zweiter Halbsatz VwGVG: Ein ab Vorlage der Beschwerde, aber vor Zustellung der Mitteilung über die Vorlage
    bei der Behörde gestellter Antrag gilt als beim Verwaltungsgericht gestellt (`some true`); in den anderen Fällen sagt der Halbsatz
    nichts (`none`).
    @key p8a/abs3/satz2 -/
def giltAlsBeimVerwaltungsgerichtGestellt (beiBehoerdeGestellt nachVorlage mitteilungZugestellt : Bool) : Option Bool :=
  if beiBehoerdeGestellt && nachVorlage && !mitteilungZugestellt then some true else none

/-- Beispiele (Abs 3): Vor der Vorlage bei der Behörde, danach beim Verwaltungsgericht, bei Zwangsgewalt stets beim
    Verwaltungsgericht. -/
theorem antrag_adressat_beispiele :
    antragAdressat false false = .behoerde ∧ antragAdressat false true = .verwaltungsgericht ∧
    antragAdressat true false = .verwaltungsgericht ∧ antragAdressat true true = .verwaltungsgericht := by
  decide

/-- Beispiele (Abs 3 Satz 2): Nach der Vorlage und vor der Mitteilung bei der Behörde gestellt: gilt als beim Verwaltungsgericht
    gestellt; nach der Mitteilung oder vor der Vorlage: nichts. -/
theorem gilt_als_gestellt_beispiele :
    giltAlsBeimVerwaltungsgerichtGestellt true true false = some true ∧
    giltAlsBeimVerwaltungsgerichtGestellt true true true = none ∧
    giltAlsBeimVerwaltungsgerichtGestellt true false false = none ∧
    giltAlsBeimVerwaltungsgerichtGestellt false true false = none := by
  decide

/-- Der Fall des Abs 4, in dem sich der früheste Zeitpunkt bestimmt. -/
inductive Antragsfall where
  /-- Beschwerde gegen einen Bescheid: ab dem Tag der Erlassung (Satz 1). -/
  | bescheid (erlassen : Tag)
  /-- Beschwerde gegen Zwangsgewalt: ab dem Tag der Kenntnis des Betroffenen (Satz 1). -/
  | zwangsgewalt (kenntnis : Tag)
  /-- Säumnisbeschwerde, Antrag des Beschwerdeführers: erst nach Ablauf der Entscheidungsfrist (Satz 2). -/
  | saeumnisBeschwerdefuehrer (eingelangt : Datum) (monate nichtEingerechnet : Nat)
  /-- Säumnisbeschwerde, Antrag einer anderen Partei: sobald eine Partei Säumnisbeschwerde erhoben hat (Satz 3). -/
  | saeumnisAnderePartei (saeumnisbeschwerdeErhoben : Bool)

/-- Ob der Antrag zeitlich gestellt werden kann. -/
inductive Zeitpunkt where
  /-- Der Antrag kann gestellt werden. -/
  | moeglich
  /-- Der Zeitpunkt ist noch nicht erreicht (Lesart von „ab“ bzw. „erst nach“, siehe Spannungen). -/
  | nochNichtMoeglich
  deriving DecidableEq, Repr

/-- § 8a Abs 4 VwGVG: Der früheste Zeitpunkt des Antrags. Beim Bescheid ab der Erlassung, bei Zwangsgewalt ab der Kenntnis (jeweils
    einschließlich dieses Tages), bei der Säumnisbeschwerde erst nach Ablauf der Entscheidungsfrist (§ 8 Abs 1 und 2, das Fristende
    gehört noch nicht dazu), für andere Parteien erst nach erhobener Säumnisbeschwerde.
    @key p8a/abs4/satz1
    @key p8a/abs4/satz2
    @key p8a/abs4/satz3 -/
def zeitpunkt (k : Kalender) (f : Antragsfall) (heute : Tag) : Zeitpunkt :=
  match f with
  | .bescheid erlassen => if erlassen ≤ heute then .moeglich else .nochNichtMoeglich
  | .zwangsgewalt kenntnis => if kenntnis ≤ heute then .moeglich else .nochNichtMoeglich
  | .saeumnisBeschwerdefuehrer eingelangt monate nichtEingerechnet =>
      if entscheidungsfristEnde k eingelangt monate nichtEingerechnet < heute then .moeglich else .nochNichtMoeglich
  | .saeumnisAnderePartei erhoben => if erhoben then .moeglich else .nochNichtMoeglich

/-- Befund (Abs 4, beidseitige Grenzfälle): Am Tag der Erlassung ist der Antrag möglich, am Tag davor nicht; die Säumnisfrist
    (sechs Monate ab 4. Dezember 2026, Ende Freitag 4. Juni 2027) erlaubt den Antrag erst am Tag danach (im Kalender des Beispiels
    am Montag, 7. Juni 2027); andere Parteien erst nach erhobener Säumnisbeschwerde. -/
theorem zeitpunkt_beispiele :
    zeitpunkt kalender2026 (.bescheid (tagNr 2026 12 4)) (tagNr 2026 12 4) = .moeglich ∧
    zeitpunkt kalender2026 (.bescheid (tagNr 2026 12 4)) (tagNr 2026 12 3) = .nochNichtMoeglich ∧
    zeitpunkt kalender2026 (.zwangsgewalt (tagNr 2026 12 4)) (tagNr 2026 12 4) = .moeglich ∧
    zeitpunkt kalender2026 (.zwangsgewalt (tagNr 2026 12 4)) (tagNr 2026 12 3) = .nochNichtMoeglich ∧
    zeitpunkt kalender2026 (.saeumnisBeschwerdefuehrer ⟨2026, 12, 4⟩ 6 0) (tagNr 2027 6 4) = .nochNichtMoeglich ∧
    zeitpunkt kalender2026 (.saeumnisBeschwerdefuehrer ⟨2026, 12, 4⟩ 6 0) (tagNr 2027 6 7) = .moeglich ∧
    zeitpunkt kalender2026 (.saeumnisAnderePartei false) (tagNr 2027 6 7) = .nochNichtMoeglich ∧
    zeitpunkt kalender2026 (.saeumnisAnderePartei true) (tagNr 2026 12 4) = .moeglich := by
  decide

/-- Befund (Abs 4 Satz 2, § 8 Abs 1): Der Antrag zur Säumnisbeschwerde ist genau dann möglich, wenn die Säumnisbeschwerde selbst
    erhebbar ist (die Behörde hat nicht entschieden). -/
theorem saeumnis_antrag_gdw_erhebbar (k : Kalender) (e : Datum) (m n : Nat) (heute : Tag) :
    zeitpunkt k (.saeumnisBeschwerdefuehrer e m n) heute = .moeglich ↔ saeumnisErhebbar k e m n false heute = true := by
  simp [zeitpunkt, saeumnisErhebbar]

/-! ## Beschwerdefrist und Bestellung (Abs 7 bis 9) -/

/-- Der Ausgang des rechtzeitig gestellten Antrags. -/
inductive Ausgang where
  /-- Ein Rechtsanwalt wurde bestellt; der Beschluss und der Bescheid wurden ihm an den angegebenen Tagen zugestellt. -/
  | bestellt (beschlussZugestellt bescheidZugestellt : Tag)
  /-- Der Antrag wurde abgewiesen; der Beschluss wurde der Partei am angegebenen Tag zugestellt. -/
  | abgewiesen (beschlussZugestellt : Tag)
  deriving DecidableEq, Repr

/-- § 8a Abs 7 Satz 1 und 2 VwGVG: Hat die Partei innerhalb der Beschwerdefrist die Bewilligung beantragt, beginnt die Frist mit dem
    Zeitpunkt, in dem Beschluss und Bescheid dem Rechtsanwalt zugestellt sind (der spätere der beiden Tage), bei Abweisung mit der
    Zustellung des abweisenden Beschlusses an die Partei. Ohne rechtzeitigen Antrag sagt Abs 7 nichts (`none`).
    @key p8a/abs7/satz1
    @key p8a/abs7/satz2 -/
def neuerFristbeginn (rechtzeitigBeantragt : Bool) : Ausgang → Option Tag
  | .bestellt b s => if rechtzeitigBeantragt then some (max b s) else none
  | .abgewiesen b => if rechtzeitigBeantragt then some b else none

/-- § 8a Abs 7 Satz 3 VwGVG: Entsprechendes gilt für die Fristen der sonstigen in Abs 2 genannten Anträge; deren Dauer in Wochen ist
    Parameter. Ende der Frist nach § 32 Abs 2 und § 33 Abs 2 AVG.
    @key p8a/abs7/satz3 -/
def fristEndeNeu (k : Kalender) (wochen : Nat) (rechtzeitigBeantragt : Bool) (a : Ausgang) : Option Tag :=
  (neuerFristbeginn rechtzeitigBeantragt a).map fun b => fristEndeWochen k b wochen

/-- Befund (Abs 7): Für die Beschwerdefrist von vier Wochen (Bescheid) endet die Frist bei Abweisung wie die Beschwerdefrist
    ab Zustellung des abweisenden Beschlusses. -/
theorem frist_neu_wie_beschwerdefrist (k : Kalender) (art : Beschwerde.Art) (t : Tag) :
    fristEndeNeu k (beschwerdefristWochen art) true (.abgewiesen t) = some (beschwerdefristEnde k art t) := rfl

/-- Befund (Abs 7): Die neue Frist beginnt nie vor der Zustellung des Beschlusses an den Rechtsanwalt und nie vor der
    Zustellung des Bescheides an ihn. -/
theorem neubeginn_nicht_vor_zustellung (b s : Tag) :
    ∃ t, neuerFristbeginn true (.bestellt b s) = some t ∧ b ≤ t ∧ s ≤ t := by
  exact ⟨max b s, rfl, Nat.le_max_left _ _, Nat.le_max_right _ _⟩

/-- Beispiele (Abs 7, alle Ausgänge): Bestellung (Beschluss am 7. Dezember, Bescheid am 10. Dezember 2026): Beginn am 10. Dezember,
    vier Wochen später Donnerstag 7. Jänner 2027; Abweisung am Freitag 4. Dezember: das Ende am Freitag 1. Jänner 2027 (Neujahr)
    verschiebt sich auf Montag 4. Jänner 2027; ohne rechtzeitigen Antrag: nichts. -/
theorem frist_neu_beispiele :
    neuerFristbeginn true (.bestellt (tagNr 2026 12 7) (tagNr 2026 12 10)) = some (tagNr 2026 12 10) ∧
    fristEndeNeu kalender2026 4 true (.bestellt (tagNr 2026 12 7) (tagNr 2026 12 10)) = some (tagNr 2027 1 7) ∧
    neuerFristbeginn true (.abgewiesen (tagNr 2026 12 7)) = some (tagNr 2026 12 7) ∧
    fristEndeNeu kalender2026 4 true (.abgewiesen (tagNr 2026 12 4)) = some (tagNr 2027 1 4) ∧
    neuerFristbeginn false (.abgewiesen (tagNr 2026 12 7)) = none ∧
    fristEndeNeu kalender2026 2 false (.bestellt 0 0) = none := by
  decide

/-- § 8a Abs 8 VwGVG: Die Bestellung des Rechtsanwalts zum Vertreter erlischt mit dem Einschreiten eines Bevollmächtigten.
    @key p8a/abs8 -/
def bestellungBesteht (bevollmaechtigterEingeschritten : Bool) : Bool := !bevollmaechtigterEingeschritten

/-- Befund (Abs 8): Mit dem Einschreiten eines Bevollmächtigten erlischt die Bestellung, ohne bleibt sie. -/
theorem bestellung_erlischt : bestellungBesteht true = false ∧ bestellungBesteht false = true := by decide

/-- § 8a Abs 9 VwGVG: In Verfahrenshilfesachen ist die Wiederaufnahme des Verfahrens nicht zulässig (`some false`); für andere
    Sachen sagt § 8a nichts (`none`).
    @key p8a/abs9 -/
def wiederaufnahmeZulaessig (verfahrenshilfesache : Bool) : Option Bool :=
  if verfahrenshilfesache then some false else none

/-- Befund (Abs 9): In Verfahrenshilfesachen ausgeschlossen, sonst nicht geregelt (nicht „zulässig“). -/
theorem wiederaufnahme_beispiele : wiederaufnahmeZulaessig true = some false ∧ wiederaufnahmeZulaessig false = none := by
  decide

end AustrianLawLean.VwGVG.Verfahrenshilfe
