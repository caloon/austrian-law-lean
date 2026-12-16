import AustrianLawLean.Grundlagen.Wertung

/-!
# Schaden ohne Verschulden: Rechtsgebrauch, schuldlose Handlung, Notstand, selbstverschuldeter Zustand, Zufall, Nothelfer (§§ 1305, 1306, 1306a, 1307, 1311, 1312 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1305 (`NOR12019046`, Überschrift „2) aus dem Gebrauche des Rechtes“), § 1306 (`NOR12019047`, „3. aus einer schuldlosen oder unwillkührlichen Handlung“), § 1306a (`NOR12019048`), § 1307 (`NOR12019049`), § 1311 (`NOR12019053`, „4. durch Zufall“), § 1312 (`NOR12019054`). Die Verschuldensregeln stehen in `ABGB.Schadenersatz`, die Haftung Deliktsunfähiger (§§ 1308 bis 1310) in `ABGB.Deliktsunfaehigkeit`.

Zitate:
* **§ 1305 ABGB:** „Wer von seinem Rechte innerhalb der rechtlichen Schranken (§ 1295, Absatz 2) Gebrauch macht, hat den für einen anderen daraus entspringenden Nachteil nicht zu verantworten.“
* **§ 1306 ABGB:** „Den Schaden, welchen jemand ohne Verschulden oder durch eine unwillkührliche Handlung verursachet hat, ist er in der Regel zu ersetzen nicht schuldig.“
* **§ 1306a ABGB:** „Wenn jemand im Notstand einen Schaden verursacht, um eine unmittelbar drohende Gefahr von sich oder anderen abzuwenden, hat der Richter unter Erwägung, ob der Beschädigte die Abwehr aus Rücksicht auf die dem anderen drohende Gefahr unterlassen hat, sowie des Verhältnisses der Größe der Beschädigung zu dieser Gefahr oder endlich des Vermögens des Beschädigers und des Beschädigten zu erkennen, ob und in welchem Umfange der Schaden zu ersetzen ist.“
* **§ 1307 ABGB:** „Wenn sich jemand aus eigenem Verschulden in einen Zustand der Sinnesverwirrung oder in einen Notstand versetzt hat, so ist auch der in demselben verursachte Schade seinem Verschulden zuzuschreiben. Eben dieses gilt auch von einem Dritten, der durch sein Verschulden diese Lage bei dem Beschädiger veranlaßt hat.“
* **§ 1311 ABGB:** „Der bloße Zufall trifft denjenigen, in dessen Vermögen oder Person er sich ereignet. Hat aber jemand den Zufall durch ein Verschulden veranlaßt; hat er ein Gesetz, das den zufälligen Beschädigungen vorzubeugen sucht, übertreten; oder sich ohne Noth in fremde Geschäfte gemengt, so haftet er für allen Nachtheil, welcher außer dem nicht erfolgt wäre.“
* **§ 1312 ABGB:** „Wer in einem Nothfalle jemanden einen Dienst geleistet hat, dem wird der Schade, welchen er nicht verhüthet hat, nicht zugerechnet; es wäre denn, daß er einen Anderen, der noch mehr geleistet haben würde, durch seine Schuld daran verhindert hätte. Aber auch in diesem Falle kann er den sicher verschafften Nutzen gegen den verursachten Schaden in Rechnung bringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1305 (19 Treffer), § 1306a (21 Treffer), § 1311 (614 Treffer): je die ersten zehn gelesen, weitere nicht abgefragt; § 1306 (3 Treffer), § 1307 (9 Treffer), § 1312 (8 Treffer): alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **§ 1305, OGH RS0027159** (`ECLI:AT:OGH0002:1986:RS0027159`, 1 Ob 600/86, 3 Ob 87/93 und weitere, zuletzt 1 Ob 198/99w): »Die Bestimmung des § 1305 ABGB findet nur auf materiellrechtliche Ansprüche, nicht aber auf Rechtspflegeansprüche Anwendung. Die Inanspruchnahme verfahrensrechtlicher Möglichkeiten stellt daher nicht schlechthin einen Rechtfertigungsgrund dar.« **RS0027146**: Bei der Prüfung der Rechtswidrigkeit von Verfahrenshandlungen sei der auch sonst geltende materiellrechtliche Maßstab anzulegen. Siehe Spannungen.
* **§ 1305, OGH RS0022832** (`ECLI:AT:OGH0002:1955:RS0022832`): »Wer von einem Urteil Gebrauch macht, übt nur ein ihm zustehendes Recht aus.« Daraus könne nur bei einem Verstoß gegen das Schikaneverbot oder bei Arglist ein Ersatzanspruch abgeleitet werden. **RS0022840** (`ECLI:AT:OGH0002:1955:RS0022840`): Wer sich in einen aussichtslosen Prozess einlasse, obwohl er bei nötiger Aufmerksamkeit (§ 1297) die Aussichtslosigkeit hätte erkennen müssen, handle rechtswidrig und schuldhaft.
* **§ 1306, OGH RS0132587** (`ECLI:AT:OGH0002:2019:RS0132587`, 6 Ob 232/18p, 21. 3. 2019): Haben Ersttäter und Zweittäter beigetragen, »haften beide Täter in der Regel solidarisch«; der Satz behandelt Mehrere Schädiger (siehe `ABGB.SchadenMehrere`), nicht die Regel des § 1306. **RS0085160**: Nicht jeder Industriebetrieb sei ein gefährlicher Betrieb. **RS0019047**: Wer einen Raum in Leihe gebe, sei als Zuschauer nicht verpflichtet, gegen eine gefährliche Einzelhandlung eines Beteiligten einzuschreiten. Keiner der drei Rechtssätze legt § 1306 Satz 1 aus; nicht modelliert.
* **§ 1306a, OGH RS0027175** (`ECLI:AT:OGH0002:1979:RS0027175`, 8 Ob 50/79, 10. 5. 1979): »Notstand im Sinne des § 1306 a ABGB liegt vor, wenn sich jemand aus einer gefährlichen Situation, die nicht unmittelbar durch rechtswidrigen Angriff hervorgerufen wird, nur durch den Eingriff in rechtlich geschützte Interessen eines anderen retten kann. Unter dem gleichen Gesichtspunkt ist auch die Abwendung der einem anderen drohenden Gefahr - die sogenannte Nothilfe - dem Notstand gleichzuhalten.« **RS0027179** (`ECLI:AT:OGH0002:1979:RS0027179`): Der Eingriff sei nur erlaubt und entschuldbar, wenn er »die geringste mögliche Verletzung der fremden Interessen darstellt, objektiv geeignet ist, drohende Gefahr abzuwenden und außerdem der letzte Ausweg ist«. **RS0022990**: Notstand rechtfertige nur, wenn eine umfassende, ex ante vorzunehmende Interessenabwägung die Handlung als rechtmäßig erscheinen lasse. **RS0009056**: Eine Geruchsbelästigung sei keine »unmittelbar drohende Gefahr«. **RS0027208**: Auf Notstand könne sich berufen, wer fahrlässig einen Schaden herbeigeführt habe, um eine unmittelbar drohende Gefahr abzuwehren. **RS0010649**: Die Ersatzpflicht nach § 364a werde durch Notstand nicht berührt.
* **§ 1307, OGH RS0027244** (`ECLI:AT:OGH0002:1972:RS0027244`, zuletzt 4 Ob 107/24z): Die Vorschrift gelte auch, wenn jemand »absichtlich oder sonst schuldhaft den Zustand der Sinnesverwirrung herbeigeführte und in diesem Zustand einen Schaden zufügte«. »Das Verschulden, für das der Schädiger haftet, liegt in der Herbeiführung der Sinnesverwirrung an sich.« **RS0135376** (`ECLI:AT:OGH0002:2025:RS0135376`, 4 Ob 107/24z, 11. 4. 2025): Die Haftung erfasse »lediglich Schäden, die in einem daraus folgenden Rauschzustand verursacht wurden«; keine Grundlage für Handlungen aufgrund einer psychischen Erkrankung aus Rauschmittelmissbrauch.
* **§ 1307, OGH RS0027280** (`ECLI:AT:OGH0002:1964:RS0027280`): »Die Bestimmung des § 1307 ABGB, wonach der im Zustand der Sinnesverwirrung verursachte Schaden dem als Verschulden zuzurechnen ist, der sich aus eigenem Verschulden in diesen Zustand versetzt hat, muß auch auf den Geschädigten selbst angewendet werden, der in diesem Zustand den ihm zugefügten Schaden mitverursacht.« **RS0026843**: Auch ein Geschädigter, der sich vor der Fahrt sinnlos betrunken habe, trage Mitverschulden. Siehe Spannungen.
* **§ 1311, OGH RS0027415** (`ECLI:AT:OGH0002:1969:RS0027415`, 2 Ob 393/68, 1 Ob 208/71 und weitere, zuletzt 9 Ob 62/26x): »Schutzgesetz im Sinne des § 1311 ABGB ist nicht nur ein Gesetz im formellen Sinn, sondern jede Rechtsvorschrift, die inhaltlich einen Schutzzweck verfolgt«. **RS0027710**: Schutzgesetze seien »abstrakte Gefährdungsverbote, die dazu bestimmt sind, die Mitglieder eines Personenkreises gegen die Verletzung von Rechtsgütern zu schützen«. **RS0038622**: ÖNormen, die nicht durch konkrete Rechtsvorschriften für verbindlich erklärt wurden, könnten »nicht als Gesetz im Sinne des § 1311 ABGB angesehen werden«. **RS0022933** (`ECLI:AT:OGH0002:1975:RS0022933`): Das Wesen des Rechtswidrigkeitszusammenhanges liege darin, dass »nur für jene verursachten Schäden zu haften ist, die die übertretene Verhaltensnorm nach ihrem Schutzzweck gerade verhindern sollte«. Siehe Spannungen.
* **§ 1312, OGH RS0023517** (`ECLI:AT:OGH0002:1956:RS0023517`, 3 Ob 289/56): »§ 1312 ABGB enthält einen allgemeinen Rechtssatz!« **RS0118820** (`ECLI:AT:OGH0002:2004:RS0118820`): Voraussetzung für eine Vorteilsausgleichung sei »die Kausalität des haftbar machenden Ereignisses für den Nachteil und einen entstandenen Vorteil«. **RS0111864**: »Eine generelle Pflicht, Schädigungen anderer durch Tätigwerden zu verhindern, besteht nicht.« Die übrigen Rechtssätze zu § 1312 betreffen Sozialversicherung und Legalzession (Vorteilsausgleich), nicht modelliert.

## Spannungen

### § 1305 gilt nach der Rechtsprechung nicht für Rechtspflegeansprüche
**Art:** Einschränkung

**Wortlaut:** § 1305 „Wer von seinem Rechte innerhalb der rechtlichen Schranken (§ 1295, Absatz 2) Gebrauch macht, hat den für einen anderen daraus entspringenden Nachteil nicht zu verantworten.“ (`NOR12019046`)

**Rechtsprechung:** OGH RS0027159 (`ECLI:AT:OGH0002:1986:RS0027159`): »Die Bestimmung des § 1305 ABGB findet nur auf materiellrechtliche Ansprüche, nicht aber auf Rechtspflegeansprüche Anwendung.«

**Modell:** `LesartRecht` führt beide: Nach dem Wortlaut gilt die Regel für jedes Recht, nach der Rechtsprechung nicht für Rechtspflegeansprüche (die Inanspruchnahme verfahrensrechtlicher Möglichkeiten). Sie weichen nur ab, wenn die Rechtsausübung innerhalb der Schranken in einem Rechtspflegeanspruch besteht (`lesarten_recht_weichen_nur_ab`).

### § 1307 wird nach der Rechtsprechung auch auf den Geschädigten angewendet
**Art:** Analogie

**Wortlaut:** § 1307 „Wenn sich jemand aus eigenem Verschulden in einen Zustand der Sinnesverwirrung oder in einen Notstand versetzt hat, so ist auch der in demselben verursachte Schade seinem Verschulden zuzuschreiben.“ (`NOR12019049`)

**Rechtsprechung:** OGH RS0027280 (`ECLI:AT:OGH0002:1964:RS0027280`): »muß auch auf den Geschädigten selbst angewendet werden, der in diesem Zustand den ihm zugefügten Schaden mitverursacht.«

**Modell:** `LesartRolle` führt beide: Nach dem Wortlaut gilt die Zurechnung beim Schädiger („dem Beschädiger“, „der in demselben verursachte Schade“), nach der Rechtsprechung auch beim Geschädigten (für sein Mitverschulden nach § 1304). Sie weichen nur beim Geschädigten ab (`lesarten_rolle_weichen_nur_beim_geschaedigten`).

### Schutzgesetz im Sinn des § 1311 ist jede Rechtsvorschrift mit Schutzzweck, nicht nur ein Gesetz im formellen Sinn
**Art:** Ergänzung

**Wortlaut:** § 1311 „hat er ein Gesetz, das den zufälligen Beschädigungen vorzubeugen sucht, übertreten“ (`NOR12019053`)

**Rechtsprechung:** OGH RS0027415 (`ECLI:AT:OGH0002:1969:RS0027415`): »Schutzgesetz im Sinne des § 1311 ABGB ist nicht nur ein Gesetz im formellen Sinn, sondern jede Rechtsvorschrift, die inhaltlich einen Schutzzweck verfolgt«; RS0038622: ÖNormen, die nicht für verbindlich erklärt wurden, seien kein Gesetz im Sinn des § 1311.

**Modell:** `LesartGesetz` führt beide: Der Wortlaut „Gesetz“ als Gesetz im formellen Sinn, die Rechtsprechung als jede Rechtsvorschrift mit Schutzzweck. Sie weichen nur ab, wenn die übertretene Vorschrift ein Gesetz im materiellen, aber nicht im formellen Sinn ist (`lesarten_gesetz_weichen_nur_ab`). Der Rechtswidrigkeitszusammenhang (RS0022933) gilt als Voraussetzung in beiden Lesarten.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 1306 sagt „in der Regel“ und nennt die Ausnahmen nicht; das Modell nimmt eine Ausnahme als Tatsache der Lage (Parameter ausnahmeGreift) und sagt dann nichts.
* § 1306a nennt die Umstände, die der Richter erwägt, aber kein Gewicht; Ob und Umfang des Ersatzes sind Ermessen (Parameter `zuerkannt`).
* § 1311 sagt „allen Nachtheil, welcher außer dem nicht erfolgt wäre“; das Modell rechnet den Betrag als Differenz des Nachteils mit und ohne den Anlass (Anwendung).
* § 1312 sagt „in diesem Falle“ für die Anrechnung des Nutzens und nennt keine Höchstgrenze; das Modell rechnet den Ersatz als Schaden minus Nutzen, nicht unter null.

## Befunde

* **§ 1305: Wer sein Recht innerhalb der Schranken ausübt, verantwortet den Nachteil nicht; nach der Rechtsprechung gilt das nicht für Rechtspflegeansprüche (`entlastet1305_gdw`, `lesarten_recht_weichen_nur_ab`).**
* **§ 1306: Ohne Verschulden oder bei unwillkürlicher Handlung besteht in der Regel keine Ersatzpflicht; greift eine Ausnahme, sagt § 1306 nichts; bei Verschulden und willkürlicher Handlung gilt § 1306 nicht (`regel1306_gdw`).**
* **§ 1306a: Beim Notstand liegt der Ersatz im Ermessen des Richters, nie über dem Schaden (`ersatz_notstand_nie_ueber_schaden`); ohne unmittelbar drohende Gefahr liegt kein Notstand vor (`notstand_gdw`).**
* **§ 1307: Wer sich schuldhaft in Sinnesverwirrung oder Notstand versetzt, dem ist der darin verursachte Schade zuzurechnen; nach der Rechtsprechung auch dem Geschädigten für das Mitverschulden (`zugerechnet_gdw`); der Dritte, der die Lage schuldhaft veranlasst hat, haftet ebenso (`dritter_haftet_gdw`).**
* **§ 1311: Zufall trifft den Betroffenen; wer ihn schuldhaft veranlasst, ein Schutzgesetz mit passendem Schutzzweck übertritt oder sich ohne Not in fremde Geschäfte mengt, haftet für allen Nachteil, der sonst nicht erfolgt wäre (`haftet1311_gdw`); der Betrag ist die Differenz (`haftungsbetrag_grenzen`).**
* **§ 1312: Dem Nothelfer wird der Schade nicht zugerechnet, außer er hat einen anderen, der mehr geleistet hätte, schuldhaft daran gehindert; der sicher verschaffte Nutzen mindert den Ersatz (`zugerechnet1312_gdw`, `ersatz1312_grenzen`).**

**Annahmen:** (1) Beträge in ganzen Cent. (2) Alle unbestimmten Begriffe (unmittelbar drohende Gefahr, Verschulden, Notfall, Gesetz mit Schutzzweck) sind Tatsachen oder Wertungen als Eingabe. (3) Der Betrag nach § 1311 und die Anrechnung nach § 1312 sind Anwendungen des Wortlauts („allen Nachtheil, welcher außer dem nicht erfolgt wäre“, „in Rechnung bringen“).

## Nicht modelliert

* § 1305: die Grenze der rechtlichen Schranken nach § 1295 Abs 2 (Schikane, Sittenwidrigkeit) und die Rechtfertigung von Äußerungen in Prozessen (RS0022781, RS0022784).
* § 1306: die gesetzlichen Ausnahmen (etwa §§ 1306a, 1310, 364a), die Gefahrenquellen- und Betriebshaftung (RS0085160).
* § 1306a: die Abwägung des Richters im Einzelnen (RS0027172, RS0022990), Putativnotwehr (RS0009040), Beweisnotstand (RS0115828).
* § 1307: der Nachweis der Sinnesverwirrung, Voraussehbarkeit des Schadens (RS0027244 sagt, sie sei nicht erforderlich), Fahrzeughalter (RS0038749), Alkohol und Mitverschulden des Mitfahrers (RS0026843, RS0027120).
* § 1311: Adäquanz und Normadäquanz (RS0110361), der Rechtswidrigkeitszusammenhang im Einzelnen (RS0022933 nur als Tatsache `schutzzweckErfasst`), Haftung von Geschäftsführern (RS0023887).
* § 1312: Vorteilsausgleich und Sozialleistungen (RS0031426, RS0030384, RS0122114), Schmerzen (RS0118821).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1305–1307, 1311, 1312 ABGB, OGH RS0027159, RS0027146, RS0022832, RS0022840, RS0132587, RS0085160 | `entlastet1305_gdw`, `regel1306_nie_pflicht`, `notstand_gdw`, `haftet1311_gdw`, `ersatz1312_grenzen`

namespace AustrianLawLean.ABGB.SchadenOhneVerschulden

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Gebrauch des Rechts (§ 1305 ABGB) -/

/-- Wie „von seinem Rechte“ gelesen wird (siehe Spannungen). -/
inductive LesartRecht where
  /-- Wortlaut: jedes Recht. -/
  | jedesRecht
  /-- Rechtsprechung (RS0027159): nur materiellrechtliche Ansprüche, nicht Rechtspflegeansprüche. -/
  | nurMateriellrechtliche
  deriving DecidableEq, Repr

/-- § 1305: Wer von seinem Recht innerhalb der rechtlichen Schranken Gebrauch macht, hat den für einen anderen daraus entspringenden Nachteil nicht
    zu verantworten. Ergebnis: Ist der Rechtsausübende entlastet (die Regel des § 1305 greift)? -/
def entlastet1305 (l : LesartRecht) (rechtAusgeuebt innerhalbDerSchranken rechtspflegeanspruch : Bool) : Bool :=
  rechtAusgeuebt && innerhalbDerSchranken &&
    match l with
    | .jedesRecht => true
    | .nurMateriellrechtliche => !rechtspflegeanspruch

/-- **Befund (§ 1305):** Entlastet ist genau, wer sein Recht ausübt, innerhalb der Schranken bleibt und (in der zweiten Lesart) kein
    Rechtspflegeanspruch vorliegt. -/
theorem entlastet1305_gdw (l : LesartRecht) (a b c : Bool) :
    entlastet1305 l a b c = true ↔ a = true ∧ b = true ∧ (l = .nurMateriellrechtliche → c = false) := by
  cases l <;> cases a <;> cases b <;> cases c <;> simp [entlastet1305]

/-- **Befund (Lesarten zu § 1305):** Die Lesarten weichen nur ab, wenn das Recht innerhalb der Schranken ausgeübt wird und es ein Rechtspflegeanspruch
    ist. -/
theorem lesarten_recht_weichen_nur_ab (a b c : Bool)
    (h : entlastet1305 .jedesRecht a b c ≠ entlastet1305 .nurMateriellrechtliche a b c) :
    a = true ∧ b = true ∧ c = true := by
  cases a <;> cases b <;> cases c <;> simp_all [entlastet1305]

/-! ## Schuldlose und unwillkürliche Handlung (§ 1306 ABGB) -/

/-- § 1306: Den Schaden, den jemand ohne Verschulden oder durch eine unwillkürliche Handlung verursacht hat, ist er in der Regel nicht zu ersetzen
    schuldig. `some false`: Regel (keine Ersatzpflicht nach § 1306); `none`: § 1306 sagt nichts (verschuldete und willkürliche Handlung, oder eine
    Ausnahme von der Regel greift). Es gibt nie `some true`: § 1306 begründet keine Ersatzpflicht. -/
def regel1306 (verschuldet unwillkuerlich ausnahmeGreift : Bool) : Option Bool :=
  if (!verschuldet || unwillkuerlich) && !ausnahmeGreift then some false else none

/-- **Befund (§ 1306):** Die Regel (keine Ersatzpflicht) gilt genau, wenn die Handlung schuldlos oder unwillkürlich war und keine Ausnahme greift. -/
theorem regel1306_gdw (v u a : Bool) :
    regel1306 v u a = some false ↔ (v = false ∨ u = true) ∧ a = false := by
  cases v <;> cases u <;> cases a <;> simp [regel1306]

/-- **Befund (§ 1306):** § 1306 begründet nie eine Ersatzpflicht. -/
theorem regel1306_nie_pflicht (v u a : Bool) : regel1306 v u a ≠ some true := by
  cases v <;> cases u <;> cases a <;> simp [regel1306]

/-! ## Notstand (§ 1306a ABGB) -/

/-- Liegt ein Notstand im Sinn des § 1306a vor? Der Schaden wird verursacht, um eine unmittelbar drohende Gefahr von sich oder anderen abzuwenden.
    Die „unmittelbar drohende Gefahr“ ist eine Wertung (RS0009056, RS0027175). Feststehendes Fehlen schlägt offen. -/
def notstand (schadenVerursacht abwehrAbsicht : Bool) (gefahrUnmittelbar : Wertung) : Wertung :=
  if !schadenVerursacht || !abwehrAbsicht then nein else gefahrUnmittelbar

/-- **Befund (§ 1306a):** Notstand liegt genau dann vor, wenn der Schaden zur Abwehr verursacht wurde und die Gefahr unmittelbar drohte; fehlt eine
    feststehende Voraussetzung, ist das Ergebnis „nein“ auch bei offener Gefahr. -/
theorem notstand_gdw (a b : Bool) (g : Wertung) :
    (notstand a b g = ja ↔ a = true ∧ b = true ∧ g = ja) ∧ ((a = false ∨ b = false) → notstand a b g = nein) := by
  constructor
  · cases a <;> cases b <;> cases g <;> simp [notstand]
  · intro h
    cases a <;> cases b <;> simp_all [notstand]

/-- § 1306a: Der Richter erkennt, ob und in welchem Umfang der Schaden zu ersetzen ist (Ermessen): Der zuerkannte Betrag (Eingabe) ist höchstens der
    Schaden. -/
def ersatzNotstandCent (schadenCent zuerkanntCent : Nat) : Nat := min zuerkanntCent schadenCent

/-- **Befund (§ 1306a):** Der Ersatz übersteigt nie den Schaden; der Richter kann bis zum ganzen Schaden zusprechen oder nichts. -/
theorem ersatz_notstand_nie_ueber_schaden (s z : Nat) :
    ersatzNotstandCent s z ≤ s ∧ ersatzNotstandCent s s = s ∧ ersatzNotstandCent s 0 = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [ersatzNotstandCent]
  omega

/-! ## Selbstverschuldeter Zustand (§ 1307 ABGB) -/

/-- Wie die Rolle gelesen wird, in der § 1307 gilt (siehe Spannungen). -/
inductive LesartRolle where
  /-- Wortlaut: beim Beschädiger. -/
  | nurBeschaediger
  /-- Rechtsprechung (RS0027280): auch beim Geschädigten. -/
  | auchGeschaedigter
  deriving DecidableEq, Repr

/-- Rolle des Verwirrten im Schadensfall. -/
inductive Rolle where
  /-- Er hat den Schaden zugefügt. -/
  | beschaediger
  /-- Er hat den ihm zugefügten Schaden mitverursacht. -/
  | geschaedigter
  deriving DecidableEq, Repr

/-- § 1307 Satz 1: Wer sich aus eigenem Verschulden in einen Zustand der Sinnesverwirrung oder in einen Notstand versetzt hat, dem ist auch der in diesem
    Zustand verursachte Schade als Verschulden zuzuschreiben. -/
def zugerechnet (l : LesartRolle) (r : Rolle) (selbstverschuldeterZustand schadenImZustandVerursacht : Bool) : Bool :=
  selbstverschuldeterZustand && schadenImZustandVerursacht &&
    match l, r with
    | _, .beschaediger => true
    | .nurBeschaediger, .geschaedigter => false
    | .auchGeschaedigter, .geschaedigter => true

/-- **Befund (§ 1307 Satz 1):** Beim Beschädiger ist der Schade genau dann zuzurechnen, wenn er den Zustand selbst verschuldet hat und der Schade in diesem
    Zustand verursacht wurde, in beiden Lesarten. -/
theorem zugerechnet_gdw (l : LesartRolle) (a b : Bool) :
    zugerechnet l .beschaediger a b = true ↔ a = true ∧ b = true := by
  cases l <;> cases a <;> cases b <;> simp [zugerechnet]

/-- **Befund (Lesarten zu § 1307):** Die Lesarten weichen genau beim Geschädigten ab, und nur wenn Zustand und Verursachung vorliegen. -/
theorem lesarten_rolle_weichen_nur_beim_geschaedigten (r : Rolle) (a b : Bool) :
    zugerechnet .nurBeschaediger r a b ≠ zugerechnet .auchGeschaedigter r a b ↔
      (r = .geschaedigter ∧ a = true ∧ b = true) := by
  cases r <;> cases a <;> cases b <;> simp [zugerechnet]

/-- § 1307 Satz 2: Dasselbe gilt für einen Dritten, der durch sein Verschulden die Lage bei dem Beschädiger veranlasst hat. -/
def drittZugerechnet (dritterVeranlasstSchuldhaft schadenImZustandVerursacht : Bool) : Bool :=
  dritterVeranlasstSchuldhaft && schadenImZustandVerursacht

/-- **Befund (§ 1307 Satz 2):** Der Dritte haftet genau dann, wenn er die Lage schuldhaft veranlasst hat und der Schade im Zustand verursacht wurde. -/
theorem dritter_haftet_gdw (a b : Bool) : drittZugerechnet a b = true ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> simp [drittZugerechnet]

/-! ## Zufall (§ 1311 ABGB) -/

/-- Wie „ein Gesetz, das den zufälligen Beschädigungen vorzubeugen sucht“ gelesen wird (siehe Spannungen). -/
inductive LesartGesetz where
  /-- Wortlaut: Gesetz im formellen Sinn. -/
  | formellesGesetz
  /-- Rechtsprechung (RS0027415): jede Rechtsvorschrift, die inhaltlich einen Schutzzweck verfolgt. -/
  | jedeSchutzvorschrift
  deriving DecidableEq, Repr

/-- Art der übertretenen Vorschrift. -/
inductive Vorschrift where
  /-- Gesetz im formellen Sinn. -/
  | formellesGesetz
  /-- Rechtsvorschrift mit Schutzzweck, aber nicht Gesetz im formellen Sinn (etwa eine Verordnung). -/
  | sonstigeSchutzvorschrift
  /-- Keine Rechtsvorschrift (etwa eine nicht für verbindlich erklärte ÖNorm, RS0038622). -/
  | keineRechtsvorschrift
  deriving DecidableEq, Repr

/-- Zählt die Vorschrift nach der Lesart als „Gesetz“? -/
def Vorschrift.istGesetz (l : LesartGesetz) (v : Vorschrift) : Bool :=
  match l, v with
  | _, .formellesGesetz => true
  | .formellesGesetz, _ => false
  | .jedeSchutzvorschrift, .sonstigeSchutzvorschrift => true
  | .jedeSchutzvorschrift, .keineRechtsvorschrift => false

/-- Tatsachen zu § 1311 Satz 2. -/
structure Zufallslage where
  /-- „den Zufall durch ein Verschulden veranlaßt“. -/
  veranlasstDurchVerschulden : Bool
  /-- Die übertretene Vorschrift, falls eine übertreten wurde. -/
  uebertreten : Option Vorschrift
  /-- Der Schaden fällt in den Schutzzweck der übertretenen Vorschrift (Rechtswidrigkeitszusammenhang, RS0022933). -/
  schutzzweckErfasst : Bool
  /-- „sich ohne Noth in fremde Geschäfte gemengt“. -/
  ohneNotEingemengt : Bool
  deriving DecidableEq, Repr

/-- § 1311 Satz 2: Der bloße Zufall trifft den Betroffenen; wer ihn aber durch ein Verschulden veranlasst, ein Gesetz übertritt, das zufälligen Beschädigungen
    vorzubeugen sucht (mit Schutzzweck, der den Schaden erfasst), oder sich ohne Not in fremde Geschäfte mengt, haftet. -/
def haftet1311 (l : LesartGesetz) (z : Zufallslage) : Bool :=
  z.veranlasstDurchVerschulden ||
    (match z.uebertreten with
      | none => false
      | some v => v.istGesetz l && z.schutzzweckErfasst) ||
    z.ohneNotEingemengt

/-- **Befund (§ 1311):** Der Zufall trifft den Betroffenen, wenn keiner der drei Haftungsgründe vorliegt. -/
theorem zufall_trifft_betroffenen (l : LesartGesetz) :
    haftet1311 l ⟨false, none, false, false⟩ = false := by
  rfl

/-- **Befund (§ 1311):** Jeder der drei Gründe genügt für die Haftung (Verschulden, Schutzgesetz mit Schutzzweck, Einmischung ohne Not). -/
theorem haftet1311_gdw (l : LesartGesetz) (z : Zufallslage) :
    haftet1311 l z = true ↔
      z.veranlasstDurchVerschulden = true ∨
      (∃ v, z.uebertreten = some v ∧ v.istGesetz l = true ∧ z.schutzzweckErfasst = true) ∨
      z.ohneNotEingemengt = true := by
  obtain ⟨a, u, s, e⟩ := z
  cases u with
  | none => cases a <;> cases s <;> cases e <;> simp [haftet1311]
  | some v => cases a <;> cases s <;> cases e <;> simp [haftet1311]

/-- **Befund (Lesarten zu § 1311):** Die Lesarten weichen nur ab, wenn nur der Schutzgesetz-Grund vorliegt, die Vorschrift eine sonstige Schutzvorschrift
    ist und der Schutzzweck den Schaden erfasst. -/
theorem lesarten_gesetz_weichen_nur_ab (z : Zufallslage) (h : haftet1311 .formellesGesetz z ≠ haftet1311 .jedeSchutzvorschrift z) :
    z.veranlasstDurchVerschulden = false ∧ z.ohneNotEingemengt = false ∧ z.uebertreten = some .sonstigeSchutzvorschrift ∧
      z.schutzzweckErfasst = true := by
  obtain ⟨a, u, s, e⟩ := z
  cases u with
  | none => cases a <;> cases s <;> cases e <;> simp_all [haftet1311]
  | some v => cases v <;> cases a <;> cases s <;> cases e <;> simp_all [haftet1311, Vorschrift.istGesetz]

/-- Der Betrag nach § 1311 Satz 2: allen Nachteil, der außer dem nicht erfolgt wäre, also den Nachteil mit dem Anlass abzüglich desjenigen, der auch ohne ihn
    eingetreten wäre. -/
def haftungsbetrag1311Cent (nachteilGesamtCent nachteilOhneAnlassCent : Nat) : Nat := nachteilGesamtCent - nachteilOhneAnlassCent

/-- **Befund (§ 1311):** Der Betrag ist null, wenn der Nachteil auch ohne den Anlass eingetreten wäre; er ist nie höher als der gesamte Nachteil. -/
theorem haftungsbetrag_grenzen (g o : Nat) :
    haftungsbetrag1311Cent g g = 0 ∧ haftungsbetrag1311Cent g 0 = g ∧ haftungsbetrag1311Cent g o ≤ g := by
  simp [haftungsbetrag1311Cent]

/-- Beispiele (alle Ausgänge und Grenzen): Schutzvorschrift außerhalb des Gesetzes im formellen Sinn: nur in der zweiten Lesart; ÖNorm nie; Schutzzweck
    nicht erfasst: nein; Einmischung genügt allein. -/
theorem haftet1311_beispiele :
    haftet1311 .formellesGesetz ⟨false, some .formellesGesetz, true, false⟩ = true ∧
    haftet1311 .formellesGesetz ⟨false, some .sonstigeSchutzvorschrift, true, false⟩ = false ∧
    haftet1311 .jedeSchutzvorschrift ⟨false, some .sonstigeSchutzvorschrift, true, false⟩ = true ∧
    haftet1311 .jedeSchutzvorschrift ⟨false, some .keineRechtsvorschrift, true, false⟩ = false ∧
    haftet1311 .jedeSchutzvorschrift ⟨false, some .formellesGesetz, false, false⟩ = false ∧
    haftet1311 .formellesGesetz ⟨false, none, false, true⟩ = true ∧
    haftet1311 .formellesGesetz ⟨true, none, false, false⟩ = true := by
  decide

/-! ## Nothelfer (§ 1312 ABGB) -/

/-- § 1312 Satz 1: Wer in einem Notfall jemandem einen Dienst geleistet hat, dem wird der Schade, den er nicht verhütet hat, nicht zugerechnet, es sei denn, er
    hat einen Anderen, der noch mehr geleistet haben würde, durch seine Schuld daran verhindert. -/
def zugerechnet1312 (dienstImNotfallGeleistet anderenSchuldhaftVerhindert : Bool) : Bool :=
  !dienstImNotfallGeleistet || anderenSchuldhaftVerhindert

/-- **Befund (§ 1312 Satz 1):** Der nicht verhütete Schade wird dem Nothelfer genau dann nicht zugerechnet, wenn er einen Dienst im Notfall geleistet und niemanden
    schuldhaft verhindert hat (für andere Personen trifft § 1312 keine Aussage: dort `true`, hier als „nicht entlastet“ geführt). -/
theorem zugerechnet1312_gdw (a b : Bool) :
    zugerechnet1312 a b = false ↔ a = true ∧ b = false := by
  cases a <;> cases b <;> simp [zugerechnet1312]

/-- § 1312 Satz 2: Auch im Fall der Zurechnung kann der Helfer den sicher verschafften Nutzen gegen den verursachten Schaden in Rechnung bringen
    (Ersatz: Schaden abzüglich Nutzen, nicht unter null). -/
def ersatz1312Cent (schadenCent nutzenCent : Nat) : Nat := schadenCent - nutzenCent

/-- **Befund (§ 1312 Satz 2):** Der Ersatz ist nie höher als der Schaden, mindert sich um den Nutzen und ist null, sobald der Nutzen den Schaden deckt. -/
theorem ersatz1312_grenzen (s n : Nat) :
    ersatz1312Cent s n ≤ s ∧ ersatz1312Cent s s = 0 ∧ ersatz1312Cent s 0 = s ∧ (n ≤ s → ersatz1312Cent s n + n = s) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [ersatz1312Cent]
  intro h; omega

/-- Beispiele (Grenzen): Schaden 1000, Nutzen 400: 600; Nutzen 1000: 0; Nutzen 1500: 0 (nicht negativ). -/
theorem ersatz1312_beispiele :
    ersatz1312Cent 1000 400 = 600 ∧ ersatz1312Cent 1000 1000 = 0 ∧ ersatz1312Cent 1000 1500 = 0 ∧ ersatz1312Cent 1000 999 = 1 := by
  decide

end AustrianLawLean.ABGB.SchadenOhneVerschulden
