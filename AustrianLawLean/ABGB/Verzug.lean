import AustrianLawLean.Grundlagen.Pflichtschablone

/-!
# Nicht rechtzeitige Erfüllung, Nachfrist und Rücktritt (§ 918 Abs 1 ABGB) als Pflichten-Ablauf

Fassung: RIS, geltende Fassung vom 11. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (Gesetzesnummer `10001622`):
§ 918 (`NOR12018643`). Künftige Fassungen (Abfrage mit `--datum 2028-01-01`): nicht abgefragt.

Zitat (ganzer Paragraph):
* **§ 918 Abs 1 ABGB:** „Wenn ein entgeltlicher Vertrag von einem Teil entweder nicht zur gehörigen Zeit, am gehörigen Ort oder auf die
  bedungene Weise erfüllt wird, kann der andere entweder Erfüllung und Schadenersatz wegen der Verspätung begehren oder unter Festsetzung
  einer angemessenen Frist zur Nachholung den Rücktritt vom Vertrag erklären.“
* **§ 918 Abs 2 ABGB:** „Ist die Erfüllung für beide Seiten teilbar, so kann wegen Verzögerung einer Teilleistung der Rücktritt nur
  hinsichtlich der einzelnen oder auch aller noch ausstehenden Teilleistungen erklärt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §918" --gericht Justiz` (409 Treffer) und mit dem Suchwort „Nachfrist“ (41 Treffer, 20 gesichtet, Rechtssätze
mit Text gelesen). Das Modul rechnet nur den Ablauf nach dem Wortlaut; die Rechtssätze bestimmen, wie der Ereignis „Nachfrist gesetzt“ zu lesen ist:
* **OGH RS0018362** (`ECLI:AT:OGH0002:1955:RS0018362`): „Die Nachfrist kann immer nur eine von der Rücktrittserklärung an laufende
  angemessene Frist zur Nachholung der Leistung sein. Der Gläubiger muß in voraus erklären, daß er im Fall der Versäumung zurücktrete. Die
  Erklärung, daß er sich den Rücktritt vorbehalte, genügt nicht. Der Gläubiger, der daraufhin zurücktreten wollte, müßte zugleich eine
  zweite Nachfrist gewähren.“ Im Modell gehört zur Nachfristsetzung die Androhung des Rücktritts (`Lage.androhung`, Wertung).
* **OGH RS0018375** (`ECLI:AT:OGH0002:1985:RS0018375`): „Rücktrittserklärung und Nachfristsetzung müssen insofern eine Einheit bilden, als
  der Gläubiger dem säumigen Schuldner bei der Einräumung einer letzten Chance zur Vertragserfüllung auch die anderenfalls drohende
  Vertragsauflösung anzeigen muss.“ Dieselbe Wertung `androhung`.
* **OGH RS0018340** (`ECLI:AT:OGH0002:1949:RS0018340`): „Der Ausdruck "festsetzen" ist nicht wörtlich zu nehmen. Dem Gesetze ist Genüge getan,
  wenn der nichtsäumige dem säumigen Vertragspartner eine angemessene Frist zur Nachholung seiner Leistung tatsächlich gewährt hat.“ Das Modell
  kennt die Nachfrist deshalb als Ereignis mit Anfang und Ende (`Ereignisart.nachfristGesetzt`), nicht als Förmlichkeit.
* **Zur Frage, ob eine vor dem Ende der Leistungszeit gesetzte Nachfrist zählt (#740): kein Rechtssatz gefunden.** Abgefragt (Justiz, Norm `ABGB §918`)
  mit den Suchworten »Nachfrist vor Fälligkeit«, »Nachfristsetzung Fälligkeit«, »Nachfrist Verzug Eintritt«, »Nachfristsetzung vorzeitig«,
  »Nachfrist verfrüht«, »Nachfrist noch nicht fällig«: kein Rechtssatz sagt, ob eine Nachfrist genügt, die vor dem Ende der Leistungszeit endet oder gesetzt wird.
  Gelesen (Rechtssatz im Volltext) und nur als Hinweise auf die Lesart verwendet, nicht als Entscheidung der Frage: **RS0018385** („Bei der Beurteilung der
  Angemessenheit der Nachfrist kommt auch deren Verhältnis zur ursprünglichen Lieferzeit in Betracht. Die Nachfrist dient nur zur Beschleunigung und Vollendung der
  bereits vorbereiteten Erfüllung, nicht aber zur Bewirkung einer noch gar nicht in Angriff genommenen Erfüllung.“) und **RS0018336** (sinngemäß: Befand sich der
  Beklagte zur Zeit der Klagszustellung im Verzug, steht ihm eine von diesem Zeitpunkt an zu berechnende angemessene Nachfrist offen; sie knüpft an den Verzug an,
  sagt aber nichts über eine Nachfrist vor dem Verzug). **RS0024465** betrifft nur den Rücktritt ohne Nachfrist, wenn der Schuldner schon vor der Fälligkeit zu
  erkennen gibt, dass er nicht erfüllen will oder kann; das ist die nicht modellierte Ausnahme (siehe unten), nicht die vorzeitige Nachfrist.
* **Nicht übernommen** (siehe „Nicht modelliert“): OGH RS0018371 (Nachfristsetzung kann unterbleiben, „da sie sinnlos wäre“, wenn der Vertragspartner die Erfüllung
  ausdrücklich verweigert oder durch sein Verhalten vereitelt hat), RS0018428 (keine Nachfristsetzung, wenn der Schuldner zur Erfüllung auf die bedungene Weise nicht
  bereit ist), RS0018400 (keine Nachfristsetzung, wenn der Beklagte offensichtlich nicht in der Lage war, die Erfüllung nachzuholen) und RS0018395 („Rücktritt ohne Nachfrist
  erlangt erst nach Ablauf einer angemessenen Frist Wirksamkeit“).

## Was modelliert ist

Der Ablauf ist die Pflichten-Schablone (`Grundlagen/Pflichtschablone.lean`), zweimal und verkettet:
1. **Erfüllung zur gehörigen Zeit** (`Lage.leistung`, eine `Pflicht`: Schuldner, Erfüllung, Frist bis zum Tag der Leistungszeit). Der Fall der nicht zur
   gehörigen Zeit erfolgten Erfüllung (Abs 1) ist im Modell der Zustand `verletzt` dieser Pflicht (`nein`); das ist der Zeitfall des Abs 1 (Ort und Weise der
   Erfüllung sind nicht modelliert).
2. **Nachholung innerhalb der Nachfrist** (`Lage.nachholung`, eine `Pflicht`, die aus dem Ereignis `nachfristGesetzt` entsteht: Beginn ist der Tag der
   Setzung, Ende das Ende der Nachfrist).
3. **Voraussetzungen des Rücktritts** (`Lage.ruecktrittsvoraussetzungen`, eine `Wertung`): entgeltlicher Vertrag (`entgeltlich`), die Leistung nicht
   zur gehörigen Zeit erfüllt (Zustand `nein`), die Rücktrittsandrohung (`androhung`), und eine **angemessene** Nachfrist (`nachfristAngemessen`),
   die **fruchtlos** abgelaufen ist (Zustand der Nachholung `nein`) und **nach der Leistungszeit gesetzt** wurde (Lesart, `Lage.nachfristNachLeistungszeit`). Die Verknüpfung ist das Kleene-Und: Eine offene Wertung macht das Ergebnis
   offen, ein feststehendes `nein` macht es `nein`.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

`entgeltlich`, `androhung`, `nachfristAngemessen` und die beiden Hinderungsgründe (`Lage.hinderungNachfrist`, `Pflicht.hinderung`) sind `Wertung`
mit der **Voreinstellung `offen`**. Ein Ergebnis `offen` heißt: Das Modell entscheidet nicht. Es ist nie „Rücktritt möglich“ und nie „kein Rücktritt“.
Wer die Wertungen auf `ja` und `nein` setzt, nennt die Annahme dort, wo der Leser das Ergebnis liest (siehe `beispiel`). Ob eine Frist
**angemessen** ist, bleibt eine Wertung; eine Zahl für die Angemessenheit nennt der Wortlaut nicht, und das Modell erfindet keine.

## Befunde

* **Wer rechtzeitig leistet, gibt keinen Rücktrittsgrund (`kein_ruecktritt_bei_rechtzeitiger_leistung`):** Ist die Leistung zur gehörigen Zeit erfolgt, ist
  das Ergebnis `nein`, gleich wie die übrigen Wertungen entschieden oder offen sind (ein feststehender Mangel schlägt Offen).
* **Wer in der Nachfrist leistet, beendet den Rücktritt (`nachholung_in_nachfrist_vermeidet_ruecktritt`):** Liegt die Leistung zwischen der Setzung und dem
  Ende der einzigen Nachfrist, sind die Voraussetzungen nie erfüllt. Eine Leistung nach dem Ende der Nachfrist heilt nichts (`beispiel_ablauf`).
* **Genau die Merkmale entscheiden (`ruecktritt_ja_iff`):** `ja` genau dann, wenn Entgeltlichkeit, Androhung und Angemessenheit `ja` sind, die Leistung
  verletzt ist und eine nach der Leistungszeit gesetzte Nachfrist fruchtlos abgelaufen ist.
* **Grenzen der Nachfrist (`ruecktritt_nach_fruchtloser_nachfrist`, `ruecktritt_am_letzten_tag_nicht`):** Am letzten Tag der Nachfrist sind die Voraussetzungen
  nie `ja` (je nach Wertungen `nein` oder `offen`); am Tag danach ohne Leistung (und mit allen Wertungen entschieden) sind sie erfüllt.
* **Eine Nachfrist vor dem Ende der Leistungszeit gibt nie `ja` (`vorzeitige_nachfrist_nie_ja`, `ruecktritt_nach_fruchtloser_nachfrist`):** Wurde die Nachfrist
  am oder vor dem letzten Tag der Leistungszeit gesetzt, sind die Voraussetzungen nie `ja` (Lesart, siehe unten); gesetzt nach dem Ende der Leistungszeit gilt `ruecktritt_ja_iff` wie bisher.
* **Monotonie (`ruecktritt_mono`, `ruecktritt_bestimmt_bleibt`):** Entscheidet man offene Wertungen, verfeinert sich das Ergebnis; ein entschiedenes Ergebnis
  bleibt gleich (Anschluss an `Wertung.bestimmt_bleibt`).
* **Das Diagramm zeigt den Zustand (`ablauf_diagramm_aufbau`):** sechs Knoten, genau einer markiert; Beispiel in `ablaufBeispiel`.

## Nicht modelliert

* Der **Ort** und die **Weise** der Erfüllung (Abs 1), die **Teilbarkeit** und die Teilleistungen (Abs 2), das Begehren von Erfüllung und
  Schadenersatz wegen der Verspätung, das Verschulden, die Rückabwicklung nach dem Rücktritt, und `§ 919 ABGB` (Erfüllung zu einer festbestimmten Zeit
  bei sonstigem Rücktritt).
* Die Fälle, in denen die **Nachfristsetzung unterbleiben kann** (OGH RS0018371, RS0018428, RS0018400) und der Rücktritt ohne Nachfrist (RS0018395):
  Das Modell verlangt immer die Nachfrist und wertet ihr Ausbleiben als `nein`, nicht als „entbehrlich“.
* Dass die Rücktrittserklärung die Nachfristsetzung begleitet, ist die Wertung `androhung`; wann genau (am selben Tag, im selben Schreiben) erklärt wird, rechnet
  das Modell nicht. Mehrere Nachfristen: Das Modell nimmt jede als Möglichkeit und wertet sie mit Kleene-Oder (`nachfristFruchtlos`).
* **Lesart zur vorzeitigen Nachfrist (#740, ersetzt die frühere Annahme »zählt wie jede andere«):** Abs 1 verlangt eine angemessene „Frist zur Nachholung“, und
  »Nachholung« setzt eine Leistung voraus, die zur gehörigen Zeit nicht erbracht wurde (die erste Voraussetzung des Abs 1). Eine Nachfrist, die am oder vor dem letzten Tag der
  Leistungszeit (`Lage.leistung`, Ende) gesetzt wird, holt nach dem Wortlaut noch nichts nach: Die Leistungszeit läuft noch. Das Modell zählt sie deshalb **nicht** als
  Nachfrist des Rücktritts, sondern nennt das Ergebnis `offen` (`Lage.nachfristNachLeistungszeit`), nicht `nein`: Die Rechtsprechung entscheidet die Frage nicht (siehe oben), und
  ein `nein` wäre eine Entscheidung ohne Beleg. Die frühere Probe (Leistungszeit bis 31. 3. 2027, Nachfrist 10. bis 20. 3. 2027, Stichtag 1. 4. 2027) ergab `ja`; sie ergibt jetzt `offen`
  (`beispiel_vorzeitige_nachfrist`). Eine Nachfrist, die erst **am Tag nach** dem Ende der Leistungszeit gesetzt wird, zählt (`beispiel_grenze_leistungszeit`). Verwandt ist #741
  (Gemini: ständige Rechtsprechung zur purgatio morae, ohne Fundstelle; im RIS nicht gefunden, bleibt offen); es ist nicht Gegenstand dieser Lesart.
* Eine Leistung nach dem Ende der Leistungszeit, aber **vor** der Setzung der Nachfrist: Sie zählt für die Nachholung nicht (`vorzeitig` bleibt `offen`), das Ergebnis ist `offen`, nicht `nein`.
* Eine Mahnung (kein Merkmal des Abs 1, deshalb keine Voraussetzung), Verzug im Sinn des Schuldnerverzugs und das Fristende bei Samstag, Sonntag oder Feiertag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 918 Abs 1 ABGB (Zeitfall): nicht zur gehörigen Zeit erfüllt, Nachfrist, Rücktrittsvoraussetzungen als Wertung; OGH RS0018362, RS0018375, RS0018340; Diagramm des Ablaufs | `ruecktritt_ja_iff`, `kein_ruecktritt_bei_rechtzeitiger_leistung`, `nachholung_in_nachfrist_vermeidet_ruecktritt`, `ruecktritt_bestimmt_bleibt`, `ruecktritt_nach_fruchtloser_nachfrist`, `vorzeitige_nachfrist_nie_ja`, `beispiel_grenze_leistungszeit`, `ablauf_diagramm_aufbau`

namespace AustrianLawLean.ABGB.Verzug

open Grundlagen Grundlagen.Wertung Grundlagen.Pflichtschablone Grundlagen.Diagramm

/-- Die Parteien des Ablaufs nach § 918 Abs 1 ABGB. -/
inductive Partei where
  /-- Der Teil, der zu erfüllen hat. -/
  | schuldner
  /-- „Der andere“ Teil. -/
  | glaeubiger
  deriving DecidableEq, Repr

instance : ToString Partei where
  toString
    | .schuldner => "Schuldner"
    | .glaeubiger => "Gläubiger"

/-- Die Handlung des Schuldners: die Erfüllung des Vertrags (die Leistung, auch als Nachholung in der Nachfrist). -/
inductive Handlung where
  /-- Erfüllung. -/
  | erfuellung
  deriving DecidableEq, Repr

instance : ToString Handlung where
  toString
    | .erfuellung => "Erfüllung"

/-- Die Lage des Vertrags: die Pflicht zur Erfüllung zur gehörigen Zeit und die Wertungen des Abs 1.

    **Wertungen und Voreinstellung (AGENTS.md 3.2):** Alle Wertungen sind `Wertung` mit der Voreinstellung `Wertung.offen`; die Hinderungsgründe
    stecken in `leistung.hinderung` und `hinderungNachfrist`. -/
structure Lage where
  /-- Die Pflicht zur Erfüllung zur gehörigen Zeit (Frist bis zum Tag der Leistungszeit). -/
  leistung : Pflicht Partei Handlung
  /-- § 918 Abs 1: Ist der Vertrag entgeltlich? Wertung, Voreinstellung offen. -/
  entgeltlich : Wertung := .offen
  /-- OGH RS0018362 und RS0018375: Hat der Gläubiger bei der Nachfristsetzung den Rücktritt für den Fall der Versäumung erklärt (die drohende
      Vertragsauflösung angezeigt)? Wertung, Voreinstellung offen. -/
  androhung : Wertung := .offen
  /-- § 918 Abs 1: Ist die gesetzte Frist angemessen? Wertung, Voreinstellung offen; der Wortlaut nennt keine Zahl. -/
  nachfristAngemessen : Wertung := .offen
  /-- Liegt ein Hinderungsgrund vor, der das Ende der Nachfrist folgenlos macht? Wertung, Voreinstellung offen. -/
  hinderungNachfrist : Wertung := .offen

/-- Die Nachfrist als Pflicht: der Schuldner holt die Erfüllung nach, vom Tag der Setzung (`gesetzt`) bis zum Ende der Nachfrist (`bis`, der
    letzte Tag, an dem noch nachgeholt werden kann). Eine Erfüllung vor der Setzung zählt hier nicht (`vorzeitig` bleibt `offen`). -/
def Lage.nachholung (l : Lage) (gesetzt bis : Datum) : Pflicht Partei Handlung :=
  { partei := .schuldner, handlung := .erfuellung, beginn := gesetzt, ende := bis,
    folgeErfuellt := "Nachholung rechtzeitig", folgeVerletzt := "Nachfrist fruchtlos", hinderung := l.hinderungNachfrist }

/-- Die Nachfristsetzungen der Ereignisliste bis zum Stichtag: Tag der Setzung und Ende der Nachfrist (Abs 1: „unter Festsetzung einer angemessenen
    Frist zur Nachholung“). -/
def nachfristen (evs : List (Ereignis Handlung)) (s : Datum) : List (Datum × Datum) :=
  evs.filterMap fun e =>
    match e.art with
    | .nachfristGesetzt bis => if Datum.le e.tag s then some (e.tag, bis) else none
    | _ => none

/-- **Lesart (#740):** Zählt eine am Tag `g` gesetzte Nachfrist als „Frist zur Nachholung“ im Sinn des Abs 1? `ja`, wenn sie **nach** dem letzten Tag der Leistungszeit
    (`leistung.ende`) gesetzt wurde; sonst `offen`: Eine Nachfrist, die am oder vor dem letzten Tag der Leistungszeit gesetzt wird, holt nach dem Wortlaut noch nichts nach, und
    ob sie trotzdem genügt, entscheidet die Rechtsprechung nicht (siehe Kopf). Nie `nein`: Dafür gibt es keinen Beleg. Das ist ein Tag-Vergleich (Tatsache), dessen Folge die
    offene Rechtsfrage ist. -/
def Lage.nachfristNachLeistungszeit (l : Lage) (g : Datum) : Wertung :=
  if Datum.lt l.leistung.ende g then .ja else .offen

/-- Ist eine angemessene Nachfrist fruchtlos abgelaufen? Kleene-Oder über alle Nachfristen: nach der Leistungszeit gesetzt (`nachfristNachLeistungszeit`),
    `angemessen` und die Nachholung nicht erfüllt (`nicht` des Zustands). Ohne Nachfrist `nein`. -/
def Lage.nachfristFruchtlos (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) : Wertung :=
  oderListe ((nachfristen evs s).map fun n =>
    Wertung.und (l.nachfristNachLeistungszeit n.1)
      (Wertung.und l.nachfristAngemessen (Wertung.nicht ((l.nachholung n.1 n.2).zustand evs s))))

/-- **Die Voraussetzungen des Rücktritts nach § 918 Abs 1 ABGB (im Modell):** Kleene-Und aus Entgeltlichkeit, Leistung nicht zur gehörigen Zeit
    (Zustand `nein`), Androhung und fruchtlos abgelaufener angemessener Nachfrist, die nach der Leistungszeit gesetzt wurde (Lesart #740). `ja` heißt: alle Merkmale des Modells sind erfüllt; `nein`: eines steht
    fest nicht; `offen`: das Modell entscheidet nicht (nie als „Rücktritt möglich“ zu lesen). -/
def Lage.ruecktrittsvoraussetzungen (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) : Wertung :=
  Wertung.und l.entgeltlich
    (Wertung.und (Wertung.nicht (l.leistung.zustand evs s))
      (Wertung.und l.androhung (l.nachfristFruchtlos evs s)))

/-- Die Lesart ist `ja` genau dann, wenn die Nachfrist nach dem letzten Tag der Leistungszeit gesetzt wurde; sonst `offen`, nie `nein`. -/
theorem nachfristNachLeistungszeit_eq (l : Lage) (g : Datum) :
    (l.nachfristNachLeistungszeit g = .ja ↔ Datum.lt l.leistung.ende g = true) ∧
    (Datum.lt l.leistung.ende g = false → l.nachfristNachLeistungszeit g = .offen) := by
  unfold Lage.nachfristNachLeistungszeit
  constructor
  · by_cases h : Datum.lt l.leistung.ende g = true <;> simp [h]
  · intro h; simp [h]

theorem mem_nachfristen {evs : List (Ereignis Handlung)} {s g bis : Datum} (h : (g, bis) ∈ nachfristen evs s) :
    (⟨g, .nachfristGesetzt bis⟩ : Ereignis Handlung) ∈ evs ∧ Datum.le g s = true := by
  unfold nachfristen at h
  rw [List.mem_filterMap] at h
  obtain ⟨⟨t, art⟩, he, h2⟩ := h
  cases art with
  | handlung x => simp at h2
  | gemahnt => simp at h2
  | zurueckgetreten => simp at h2
  | nachfristGesetzt b =>
    by_cases hl : Datum.le t s = true
    · simp [hl] at h2
      obtain ⟨rfl, rfl⟩ := h2
      exact ⟨he, hl⟩
    · simp [hl] at h2

/-- **Satz (Merkmale):** Die Voraussetzungen sind `ja` genau dann, wenn der Vertrag entgeltlich ist, die Leistung nicht zur gehörigen Zeit
    erfüllt wurde (Zustand `nein`), die Androhung vorliegt und eine Nachfrist besteht, die angemessen ist und deren Nachholung verletzt
    ist (Zustand `nein`) und die nach dem letzten Tag der Leistungszeit gesetzt wurde (Lesart #740). -/
theorem ruecktritt_ja_iff (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) :
    l.ruecktrittsvoraussetzungen evs s = .ja ↔
      l.entgeltlich = .ja ∧ l.leistung.zustand evs s = .nein ∧ l.androhung = .ja ∧
      ∃ n ∈ nachfristen evs s, Datum.lt l.leistung.ende n.1 = true ∧ l.nachfristAngemessen = .ja ∧
        (l.nachholung n.1 n.2).zustand evs s = .nein := by
  unfold Lage.ruecktrittsvoraussetzungen Lage.nachfristFruchtlos
  simp only [Pflicht.und_eq_ja, Pflicht.nicht_eq_ja, oderListe_eq_ja, List.mem_map, (nachfristNachLeistungszeit_eq l _).1]

/-- **Satz (Wer rechtzeitig leistet, gibt keinen Rücktrittsgrund):** Ist die Pflicht zur Erfüllung zum Stichtag erfüllt (`ja`), ist das Ergebnis `nein`,
    gleich wie die übrigen Wertungen ausfallen, auch wenn sie alle offen sind: ein feststehender Mangel schlägt Offen. -/
theorem kein_ruecktritt_bei_rechtzeitiger_leistung (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum)
    (h : l.leistung.zustand evs s = .ja) : l.ruecktrittsvoraussetzungen evs s = .nein := by
  unfold Lage.ruecktrittsvoraussetzungen
  rw [h]
  cases l.entgeltlich <;> cases l.androhung <;> cases l.nachfristFruchtlos evs s <;> simp [Wertung.und, Wertung.nicht]

/-- **Satz (Wer in der Nachfrist leistet, beendet den Rücktritt):** Gibt es genau eine Nachfrist (Setzung `g`, Ende `bis`) und liegt eine Erfüllung
    zwischen `g` und `bis` (beide Grenztage eingeschlossen) bis zum Stichtag, sind die Voraussetzungen nie `ja`. -/
theorem nachholung_in_nachfrist_vermeidet_ruecktritt (l : Lage) (evs : List (Ereignis Handlung)) (s g bis t : Datum)
    (hn : nachfristen evs s = [(g, bis)]) (he : (⟨t, .handlung .erfuellung⟩ : Ereignis Handlung) ∈ evs)
    (h1 : Datum.le g t = true) (h2 : Datum.le t bis = true) (h3 : Datum.le t s = true) :
    l.ruecktrittsvoraussetzungen evs s ≠ .ja := by
  intro h
  obtain ⟨_, _, _, n, hn', _, _, h5⟩ := (ruecktritt_ja_iff l evs s).1 h
  rw [hn] at hn'
  simp only [List.mem_singleton] at hn'
  subst hn'
  have hja : (l.nachholung g bis).zustand evs s = .ja :=
    (Pflicht.zustand_ja_iff _ _ _).2 ⟨_, he, rfl, h3, Pflicht.rechtzeitig_im_zeitraum _ _ h1 h2⟩
  rw [hja] at h5
  exact absurd h5 (by decide)

/-! ### Monotonie -/

/-- `l'` entsteht aus `l`, indem man die offenen Wertungen entscheidet (`⊑`); die Leistungspflicht verfeinert sich wie in `Pflicht.Verfeinert`. -/
structure Lage.Verfeinert (l l' : Lage) : Prop where
  /-- Die Leistungspflicht verfeinert sich. -/
  leistung : Pflicht.Verfeinert l.leistung l'.leistung
  /-- `entgeltlich`. -/
  entgeltlich : Wertung.Verfeinert l.entgeltlich l'.entgeltlich
  /-- `androhung`. -/
  androhung : Wertung.Verfeinert l.androhung l'.androhung
  /-- `nachfristAngemessen`. -/
  nachfristAngemessen : Wertung.Verfeinert l.nachfristAngemessen l'.nachfristAngemessen
  /-- `hinderungNachfrist`. -/
  hinderungNachfrist : Wertung.Verfeinert l.hinderungNachfrist l'.hinderungNachfrist

/-- **Satz (Monotonie):** Entscheidet man offene Wertungen, verfeinert sich das Ergebnis. -/
theorem ruecktritt_mono {l l' : Lage} (h : Lage.Verfeinert l l') (evs : List (Ereignis Handlung)) (s : Datum) :
    Wertung.Verfeinert (l.ruecktrittsvoraussetzungen evs s) (l'.ruecktrittsvoraussetzungen evs s) := by
  unfold Lage.ruecktrittsvoraussetzungen Lage.nachfristFruchtlos
  refine Wertung.und_mono h.entgeltlich (Wertung.und_mono (Wertung.nicht_mono (Pflicht.zustand_mono h.leistung evs s))
    (Wertung.und_mono h.androhung (oderListe_map_mono _ _ _ ?_)))
  intro n _
  have hz : l'.nachfristNachLeistungszeit n.1 = l.nachfristNachLeistungszeit n.1 := by
    unfold Lage.nachfristNachLeistungszeit
    rw [h.leistung.ende]
  refine Wertung.und_mono (hz ▸ Wertung.verfeinert_refl _) (Wertung.und_mono h.nachfristAngemessen
    (Wertung.nicht_mono (Pflicht.zustand_mono ?_ evs s)))
  exact ⟨rfl, rfl, rfl, Wertung.verfeinert_refl _, h.hinderungNachfrist⟩

/-- **Satz (bestimmt bleibt bestimmt):** Ist das Ergebnis bei offenen Wertungen schon `ja` oder `nein`, bleibt es bei jeder Entscheidung der
    offenen Wertungen gleich (Anschluss an `Wertung.gleich_wenn_bestimmt`, die Grundlage von `Wertung.bestimmt_bleibt`). -/
theorem ruecktritt_bestimmt_bleibt {l l' : Lage} (h : Lage.Verfeinert l l') (evs : List (Ereignis Handlung)) (s : Datum)
    (hb : l.ruecktrittsvoraussetzungen evs s ≠ .offen) :
    l'.ruecktrittsvoraussetzungen evs s = l.ruecktrittsvoraussetzungen evs s :=
  (Wertung.gleich_wenn_bestimmt (ruecktritt_mono h evs s) hb).symm

/-! ### Grenzen der Nachfrist, für jede Lage mit entschiedenen Wertungen -/

/-- Hilfssatz: Die Nachfristen einer Liste mit genau einem Ereignis `nachfristGesetzt` sind, ab dem Tag der Setzung, genau dieses eine. -/
theorem nachfristen_einzeln (g bis s : Datum) (h : Datum.le g s = true) :
    nachfristen [⟨g, .nachfristGesetzt bis⟩] s = [(g, bis)] := by
  simp [nachfristen, h]

/-- Die Annahmen der Grenzsätze: alle Wertungen entschieden (`ja`, bei den Hinderungsgründen `nein`). -/
structure Entschieden (l : Lage) : Prop where
  /-- Der Vertrag ist entgeltlich. -/
  entgeltlich : l.entgeltlich = .ja
  /-- Der Gläubiger hat den Rücktritt für den Fall der Versäumung erklärt. -/
  androhung : l.androhung = .ja
  /-- Die Nachfrist ist angemessen. -/
  nachfristAngemessen : l.nachfristAngemessen = .ja
  /-- Kein Hinderungsgrund bei der Leistung. -/
  hinderungLeistung : l.leistung.hinderung = .nein
  /-- Kein Hinderungsgrund bei der Nachfrist. -/
  hinderungNachfrist : l.hinderungNachfrist = .nein

/-- **Grenze (Tag nach dem Ende der Nachfrist):** Wurde die Nachfrist am Tag `g` **nach dem letzten Tag der Leistungszeit** gesetzt (`g` nicht nach `bis`; Lesart #740)
    und nie geleistet, sind bei entschiedenen Wertungen die Voraussetzungen des Rücktritts am Tag nach dem Ende der Nachfrist erfüllt (`ja`). -/
theorem ruecktritt_nach_fruchtloser_nachfrist (l : Lage) (hl : Entschieden l) (g bis : Datum) (hg : Datum.le g bis = true)
    (hv : Datum.lt l.leistung.ende g = true) :
    l.ruecktrittsvoraussetzungen [⟨g, .nachfristGesetzt bis⟩] (Datum.folgetag bis) = .ja := by
  have hs : Datum.le g (Datum.folgetag bis) = true := le_trans hg (le_of_lt (lt_folgetag bis))
  have hz : Datum.lt l.leistung.ende (Datum.folgetag bis) = true := lt_of_lt_of_le hv hs
  refine (ruecktritt_ja_iff l _ _).2 ⟨hl.entgeltlich, ?_, hl.androhung, (g, bis), ?_, hv, hl.nachfristAngemessen, ?_⟩
  · exact (Pflicht.zustand_nein_iff _ _ _).2 ⟨hz, hl.hinderungLeistung, by simp⟩
  · rw [nachfristen_einzeln g bis _ hs]; simp
  · exact (Pflicht.zustand_nein_iff _ _ _).2 ⟨lt_folgetag bis, hl.hinderungNachfrist, by simp⟩

/-- **Grenze (letzter Tag der Nachfrist):** Am letzten Tag der Nachfrist (und ab ihrer Setzung) sind die Voraussetzungen noch nicht erfüllt: das Ergebnis ist nie `ja`,
    gleich wie die Wertungen ausfallen (die Nachfrist läuft noch); je nach Wertungen ist es `nein` oder `offen`. -/
theorem ruecktritt_am_letzten_tag_nicht (l : Lage) (g bis : Datum) (hg : Datum.le g bis = true) :
    l.ruecktrittsvoraussetzungen [⟨g, .nachfristGesetzt bis⟩] bis ≠ .ja := by
  intro h
  obtain ⟨_, _, _, n, hn, _, _, h5⟩ := (ruecktritt_ja_iff l _ _).1 h
  rw [nachfristen_einzeln g bis bis hg] at hn
  simp only [List.mem_singleton] at hn
  subst hn
  have := ((Pflicht.zustand_nein_iff _ _ _).1 h5).1
  simp [Lage.nachholung, lt_irrefl] at this

/-- **Satz (Lesart zur vorzeitigen Nachfrist, #740):** Wurde keine der Nachfristen nach dem letzten Tag der Leistungszeit gesetzt (jede am oder vor `leistung.ende`),
    sind die Voraussetzungen des Rücktritts nie `ja`, gleich wie die Wertungen ausfallen und wann der Stichtag liegt. Das ist die Lesart des Modells (siehe Kopf), keine
    Entscheidung der Rechtsfrage: Das Ergebnis ist dann `nein` oder `offen`. -/
theorem vorzeitige_nachfrist_nie_ja (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum)
    (hv : ∀ n ∈ nachfristen evs s, Datum.lt l.leistung.ende n.1 = false) :
    l.ruecktrittsvoraussetzungen evs s ≠ .ja := by
  intro h
  obtain ⟨_, _, _, n, hn, hlt, _⟩ := (ruecktritt_ja_iff l evs s).1 h
  rw [hv n hn] at hlt
  exact Bool.false_ne_true hlt

/-! ### Beispiel (Nicht-Leerheit und Grenzen an Daten) -/

/-- Beispiel einer Lage: Leistungszeit 30 Tage ab dem Vertragsabschluss am 1. März 2027 (Ende 31. März 2027, Tagesfrist der Grundlagen).
    **Annahmen dieses Beispiels:** entgeltlicher Vertrag, Rücktritt für den Fall der Versäumung erklärt, Nachfrist angemessen, kein Hinderungsgrund. -/
def beispiel : Lage :=
  { leistung := { Pflicht.tagesfrist Partei.schuldner Handlung.erfuellung ⟨2027, 3, 1⟩ 30 with
      folgeErfuellt := "Erfüllung zur gehörigen Zeit", folgeVerletzt := "nicht zur gehörigen Zeit erfüllt (Abs 1)",
      hinderung := .nein },
    entgeltlich := .ja, androhung := .ja, nachfristAngemessen := .ja, hinderungNachfrist := .nein }

/-- Die Ereignisse des Beispiels: Am 6. April 2027 setzt der Gläubiger eine Nachfrist bis zum 20. April 2027. -/
def nachfristEreignis : Ereignis Handlung := ⟨⟨2027, 4, 6⟩, .nachfristGesetzt ⟨2027, 4, 20⟩⟩

/-- Grenzen beidseitig der Leistungszeit im Beispiel: Das Ende der Leistungszeit ist der 31. März 2027. -/
theorem beispiel_leistungszeit : beispiel.leistung.ende = ⟨2027, 3, 31⟩ := by decide +kernel

/-- **Ablauf im Beispiel, Stichtag für Stichtag:** Am 31. März (letzter Tag der Leistungszeit) ist die Leistung noch offen, am 1. April verletzt
    (die Voraussetzungen sind `nein`, weil noch keine Nachfrist gesetzt ist); am 6. und am 20. April (letzter Tag der Nachfrist) stehen sie nicht
    fest (`offen`); am 21. April, dem Tag nach dem Ende der Nachfrist, sind sie erfüllt (`ja`). -/
theorem beispiel_ablauf :
    beispiel.leistung.zustand [nachfristEreignis] ⟨2027, 3, 31⟩ = .offen ∧
    beispiel.leistung.zustand [nachfristEreignis] ⟨2027, 4, 1⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 1⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 6⟩ = .offen ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 20⟩ = .offen ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .ja := by decide +kernel

/-- **Nachholung in der Nachfrist, am letzten Tag und danach:** Leistet der Schuldner am 20. April (letzter Tag der Nachfrist), sind die Voraussetzungen
    am 21. April `nein` (Anwendung von `nachholung_in_nachfrist_vermeidet_ruecktritt`); leistet er erst am 21. April, ist die Nachfrist fruchtlos
    abgelaufen und die Voraussetzungen sind `ja`: Eine verspätete Leistung heilt nicht. -/
theorem beispiel_nachholung :
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis, ⟨⟨2027, 4, 20⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis, ⟨⟨2027, 4, 21⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .ja := by decide +kernel

/-- **Vorzeitige Nachfrist (#740):** Die Nachfrist wurde am 10. März 2027 gesetzt (bis 20. März), also vor dem Ende der Leistungszeit (31. März); am 1. April ist sie
    abgelaufen, die Leistung nicht erbracht. Früher ergab das `ja`, jetzt `offen` (die Rechtsfrage ist offen, siehe Kopf), nie `ja` (`vorzeitige_nachfrist_nie_ja`). Eine
    Nachfrist nach der Leistungszeit gibt `ja` (`beispiel_ablauf`). -/
theorem beispiel_vorzeitige_nachfrist :
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 3, 10⟩, .nachfristGesetzt ⟨2027, 3, 20⟩⟩] ⟨2027, 4, 1⟩ = .offen ∧
    ({ beispiel with nachfristAngemessen := .nein } : Lage).ruecktrittsvoraussetzungen
      [⟨⟨2027, 3, 10⟩, .nachfristGesetzt ⟨2027, 3, 20⟩⟩] ⟨2027, 4, 1⟩ = .nein := by
  decide +kernel

/-- **Grenze der Leistungszeit (#740), beidseitig:** Eine Nachfrist, die am letzten Tag der Leistungszeit (31. März 2027) gesetzt wird (bis 10. April), gibt am 11. April
    `offen`; am Tag danach, dem 1. April, gesetzt (bis 10. April), gibt sie am 11. April `ja`. -/
theorem beispiel_grenze_leistungszeit :
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 3, 31⟩, .nachfristGesetzt ⟨2027, 4, 10⟩⟩] ⟨2027, 4, 11⟩ = .offen ∧
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 4, 1⟩, .nachfristGesetzt ⟨2027, 4, 10⟩⟩] ⟨2027, 4, 11⟩ = .ja := by
  decide +kernel

/-- **Mehrere Nachfristen (#740):** Gibt es neben einer vorzeitigen auch eine nach der Leistungszeit gesetzte, fruchtlos abgelaufene Nachfrist, zählt diese (Kleene-Oder):
    das Ergebnis ist `ja`. -/
theorem beispiel_zwei_nachfristen :
    beispiel.ruecktrittsvoraussetzungen
      [⟨⟨2027, 3, 10⟩, .nachfristGesetzt ⟨2027, 3, 20⟩⟩, nachfristEreignis] ⟨2027, 4, 21⟩ = .ja := by
  decide +kernel

/-- **Nicht-Leerheit von `kein_ruecktritt_bei_rechtzeitiger_leistung`:** Die Leistung am 31. März ist rechtzeitig; das Ergebnis ist `nein`, auch wenn alle Wertungen offen
    sind (Lage mit nur der Leistungspflicht, Voreinstellung offen). -/
theorem beispiel_rechtzeitig :
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 3, 31⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .nein ∧
    ({ leistung := beispiel.leistung } : Lage).ruecktrittsvoraussetzungen [⟨⟨2027, 3, 31⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .nein := by
  decide +kernel

/-- **Voreinstellung offen:** Ohne Angabe der Wertungen ist das Ergebnis nach Fristablauf `offen`, nie `ja` oder `nein`. -/
theorem beispiel_offen :
    ({ leistung := beispiel.leistung } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .offen := by
  decide +kernel

/-- Nicht-Leerheit von `ruecktritt_nach_fruchtloser_nachfrist` und `ruecktritt_am_letzten_tag_nicht`: Das Beispiel erfüllt die Annahmen. -/
example : beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 4, 6⟩, .nachfristGesetzt ⟨2027, 4, 20⟩⟩] (Datum.folgetag ⟨2027, 4, 20⟩) = .ja :=
  ruecktritt_nach_fruchtloser_nachfrist beispiel ⟨rfl, rfl, rfl, rfl, rfl⟩ _ _ (by decide +kernel) (by decide +kernel)

example : beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 4, 6⟩, .nachfristGesetzt ⟨2027, 4, 20⟩⟩] ⟨2027, 4, 20⟩ ≠ .ja :=
  ruecktritt_am_letzten_tag_nicht beispiel _ _ (by decide)

/-- **Verfeinerung an einem Beispiel:** Aus `entgeltlich := offen` entsteht mit `ja` die `ja`-Lage; das offene Ergebnis wird `ja`. -/
theorem beispiel_verfeinerung :
    ({ beispiel with entgeltlich := .offen } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .offen ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .ja ∧
    ({ beispiel with entgeltlich := .nein } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .nein := by
  decide +kernel

/-! ### Das Diagramm des Ablaufs -/

/-- Die Phase des Ablaufs zum Stichtag, für das Diagramm: Leistung offen, rechtzeitig erfüllt, Nachfrist noch nicht gesetzt, Nachfrist läuft,
    in der Nachfrist nachgeholt, Nachfrist fruchtlos abgelaufen. -/
inductive Phase where
  /-- Die Leistung ist noch nicht verletzt und nicht erfüllt. -/
  | leistungOffen
  /-- Zur gehörigen Zeit erfüllt. -/
  | rechtzeitigErfuellt
  /-- Nicht zur gehörigen Zeit erfüllt, keine Nachfrist gesetzt. -/
  | nachfristFehlt
  /-- Nachfrist gesetzt, Nachholung weder erfüllt noch verletzt: die Nachfrist läuft noch, oder sie ist abgelaufen und der Hinderungsgrund ist `offen`. -/
  | nachfristLaeuft
  /-- In der Nachfrist nachgeholt. -/
  | nachgeholt
  /-- Nachfrist fruchtlos abgelaufen. -/
  | nachfristFruchtlos
  deriving DecidableEq, Repr

/-- Die Phase zum Stichtag für die Nachfrist, die am Tag `g` bis `bis` gesetzt wurde. -/
def phase (l : Lage) (g bis : Datum) (evs : List (Ereignis Handlung)) (s : Datum) : Phase :=
  match l.leistung.zustand evs s with
  | .ja => .rechtzeitigErfuellt
  | .offen => .leistungOffen
  | .nein =>
    if Datum.le g s then
      match (l.nachholung g bis).zustand evs s with
      | .ja => .nachgeholt
      | .offen => .nachfristLaeuft
      | .nein => .nachfristFruchtlos
    else .nachfristFehlt

/-- Die Kennung des Knotens zu einer Phase. -/
def Phase.knotenId : Phase → String
  | .leistungOffen => "leistungOffen"
  | .rechtzeitigErfuellt => "rechtzeitig"
  | .nachfristFehlt => "nachfristFehlt"
  | .nachfristLaeuft => "nachfristLaeuft"
  | .nachgeholt => "nachgeholt"
  | .nachfristFruchtlos => "fruchtlos"

/-- Die Adresse einer Deklaration dieses Moduls in der API-Dokumentation (Link der Knoten des Diagramms, `Grundlagen/DiagrammLinks.lean`). -/
def ziel (decl : Lean.Name) : String :=
  Grundlagen.DiagrammLinks.docs `AustrianLawLean.ABGB.Verzug decl

/-- Das Diagramm des Ablaufs nach § 918 Abs 1 ABGB mit der Nachfrist `g` bis `bis` und dem Zustand zum Stichtag als markiertem Knoten.
    Knoten: Leistung offen; rechtzeitig erfüllt (Ende: erfüllt); nicht zur gehörigen Zeit erfüllt, keine Nachfrist; Nachfrist läuft; in der Nachfrist
    nachgeholt (Ende: erfüllt); Nachfrist fruchtlos (Ende: verletzt, der Zeitpunkt, ab dem die Rücktrittsvoraussetzungen des Modells gelten, wenn die Wertungen `ja` sind).
    Kanten: Handlungen, Fristabläufe (gestrichelt) und das Ereignis der Nachfristsetzung. -/
def ablaufDiagramm (l : Lage) (g bis : Datum) (evs : List (Ereignis Handlung)) (s : Datum) : Diagramm :=
  let p := phase l g bis evs s
  { titel := "§ 918 Abs 1 ABGB: Erfüllung, Nachfrist, Rücktritt"
    knoten :=
      [ { id := "leistungOffen", art := .anfang, aktuell := p == .leistungOffen,
          beschriftung := s!"Leistung offen\nFrist bis {Pflicht.datumText l.leistung.ende}",
          url := ziel ``Lage, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" },
        { id := "rechtzeitig", art := .erfuellt, aktuell := p == .rechtzeitigErfuellt,
          beschriftung := "zur gehörigen Zeit erfüllt\n(Abs 1 nicht anwendbar)",
          url := ziel ``kein_ruecktritt_bei_rechtzeitiger_leistung, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" },
        { id := "nachfristFehlt", art := .zwischen, aktuell := p == .nachfristFehlt,
          beschriftung := "nicht zur gehörigen Zeit erfüllt\n(Abs 1), keine Nachfrist",
          url := ziel ``phase, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" },
        { id := "nachfristLaeuft", art := .zwischen, aktuell := p == .nachfristLaeuft,
          beschriftung := s!"Nachfrist läuft\nvom {Pflicht.datumText g} bis {Pflicht.datumText bis}",
          url := ziel ``Lage.nachholung, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" },
        { id := "nachgeholt", art := .erfuellt, aktuell := p == .nachgeholt,
          beschriftung := "in der Nachfrist nachgeholt\n(kein Rücktritt)",
          url := ziel ``nachholung_in_nachfrist_vermeidet_ruecktritt, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" },
        { id := "fruchtlos", art := .verletzt, aktuell := p == .nachfristFruchtlos,
          beschriftung := "Nachfrist fruchtlos abgelaufen\nRücktritt, wenn entgeltlich,\nangemessen und angedroht (Wertungen)",
          url := ziel ``ruecktritt_nach_fruchtloser_nachfrist, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" } ]
    kanten :=
      [ { von := "leistungOffen", nach := "rechtzeitig", beschriftung := s!"Erfüllung bis {Pflicht.datumText l.leistung.ende}" },
        { von := "leistungOffen", nach := "nachfristFehlt", frist := true,
          beschriftung := s!"Fristablauf {Pflicht.datumText l.leistung.ende}\nohne Erfüllung, kein Hinderungsgrund" },
        { von := "nachfristFehlt", nach := "nachfristLaeuft",
          beschriftung := s!"Nachfrist gesetzt und Rücktritt\nangedroht ({Pflicht.datumText g})" },
        { von := "nachfristLaeuft", nach := "nachgeholt", beschriftung := s!"Erfüllung bis {Pflicht.datumText bis}" },
        { von := "nachfristLaeuft", nach := "fruchtlos", frist := true,
          beschriftung := s!"Fristablauf {Pflicht.datumText bis}\nohne Erfüllung, kein Hinderungsgrund" } ] }

/-- **Satz (Aufbau und Markierung):** Das Diagramm hat sechs Knoten, fünf Kanten, ist wohlgeformt, und genau ein Knoten ist markiert: der zur Phase gehörende. -/
theorem ablauf_diagramm_aufbau (l : Lage) (g bis : Datum) (evs : List (Ereignis Handlung)) (s : Datum) :
    (ablaufDiagramm l g bis evs s).knoten.length = 6 ∧ (ablaufDiagramm l g bis evs s).kanten.length = 5 ∧
    (ablaufDiagramm l g bis evs s).Wohlgeformt ∧
    ((ablaufDiagramm l g bis evs s).knoten.filter (·.aktuell)).map (·.id) = [(phase l g bis evs s).knotenId] := by
  refine ⟨rfl, rfl, ?_, ?_⟩
  · unfold ablaufDiagramm Diagramm.Wohlgeformt
    simp
  · unfold ablaufDiagramm
    cases phase l g bis evs s <;> simp [Phase.knotenId]

/-- Das Ergebnis des Beispiels am 21. April 2027: Die Nachfrist ist fruchtlos abgelaufen, der letzte Knoten ist markiert. -/
def ablaufBeispiel : Diagramm :=
  ablaufDiagramm beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 21⟩

/-- **Das Diagramm zeigt den Zustand an Daten:** Am 21. April 2027 ist der Knoten `fruchtlos` markiert, am 10. April und schon am Tag der
    Nachfristsetzung (6. April) `nachfristLaeuft`, am 5. April noch `nachfristFehlt`, am 20. April mit Erfüllung `nachgeholt`; die
    Voraussetzungen sind im ersten Fall `ja`, im zweiten `offen`, im dritten `nein`. -/
theorem beispiel_phasen :
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 21⟩ = .nachfristFruchtlos ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 10⟩ = .nachfristLaeuft ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 6⟩ = .nachfristLaeuft ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 5⟩ = .nachfristFehlt ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis, ⟨⟨2027, 4, 20⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .nachgeholt ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 1⟩ = .nachfristFehlt ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 3, 31⟩ = .leistungOffen ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [⟨⟨2027, 3, 31⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .rechtzeitigErfuellt := by
  decide +kernel

/-- **Am Tag der Nachfristsetzung gilt die Nachfrist bereits:** Ist die Leistung am Tag der Nachfristsetzung nicht zur gehörigen Zeit
    erfüllt (`nein`), liefert `phase` an genau diesem Tag nicht mehr `Phase.nachfristFehlt`, sondern wertet bereits die Nachholung aus
    (Grenze `Datum.le`). -/
theorem phase_am_tag_der_nachfristsetzung (l : Lage) (g bis : Datum) (evs : List (Ereignis Handlung))
    (hl : l.leistung.zustand evs g = .nein) :
    phase l g bis evs g ≠ .nachfristFehlt := by
  have hle : Datum.le g g = true := by
    unfold Datum.le
    simp
  simp only [phase, hl, hle, ↓reduceIte]
  cases (l.nachholung g bis).zustand evs g <;> simp

end AustrianLawLean.ABGB.Verzug
