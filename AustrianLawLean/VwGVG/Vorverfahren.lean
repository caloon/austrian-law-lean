import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VwGVG.AllgemeineBestimmungen
import AustrianLawLean.VwGVG.BeschwerdeInhalt
import AustrianLawLean.VwGVG.Verhandlung

/-!
# Vorverfahren (§§ 11, 12, 14, 15, 16 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 11 (`NOR40147924`), § 12 (`NOR40147925`), § 14 (`NOR40235308`), § 15 (`NOR40235309`), § 16 (`NOR40235310`).

Zitate:
* **§ 11 VwGVG:**
  * § 11: „Soweit in diesem und im vorangehenden Abschnitt nicht anderes bestimmt ist, sind auf das Verfahren nach diesem Abschnitt jene Verfahrensvorschriften anzuwenden, die die Behörde in einem Verfahren anzuwenden hat, das der Beschwerde beim Verwaltungsgericht vorangeht.“
* **§ 12 VwGVG:**
  * § 12 Satz 1: „Bis zur Vorlage der Beschwerde an das Verwaltungsgericht sind die Schriftsätze bei der belangten Behörde einzubringen.“
  * § 12 Satz 2: „Dies gilt nicht in Rechtssachen gemäß Art. 130 Abs. 1 Z 2 B-VG.“
* **§ 14 VwGVG:** „Im Verfahren über Beschwerden gemäß Art. 130 Abs. 1 Z 1 B-VG steht es der Behörde frei, den angefochtenen Bescheid innerhalb von zwei Monaten aufzuheben, abzuändern oder die Beschwerde zurückzuweisen oder abzuweisen (Beschwerdevorentscheidung). § 27 ist sinngemäß anzuwenden. […] Will die Behörde von der Erlassung einer Beschwerdevorentscheidung absehen, hat sie dem Verwaltungsgericht die Beschwerde unter Anschluss der Akten des Verwaltungsverfahrens vorzulegen. Gleichzeitig hat die Behörde den Parteien eine Mitteilung über die Vorlage der Beschwerde an das Verwaltungsgericht zuzustellen; diese Mitteilung hat den Hinweis zu enthalten, dass Schriftsätze ab Vorlage der Beschwerde an das Verwaltungsgericht unmittelbar bei diesem einzubringen sind.“
* **§ 15 VwGVG:**
  * § 15 Abs 1 Satz 1: „Jede Partei kann binnen zwei Wochen nach Zustellung der Beschwerdevorentscheidung bei der Behörde den Antrag stellen, dass die Beschwerde dem Verwaltungsgericht zur Entscheidung vorgelegt wird (Vorlageantrag).“
  * § 15 Abs 1 Satz 2: „Wird der Vorlageantrag von einer anderen Partei als dem Beschwerdeführer gestellt, hat er die Gründe, auf die sich die Behauptung der Rechtswidrigkeit stützt (§ 9 Abs. 1 Z 3), und ein Begehren (§ 9 Abs. 1 Z 4) zu enthalten.“
  * § 15 Abs 2 Satz 1: „Ein rechtzeitig eingebrachter und zulässiger Vorlageantrag hat aufschiebende Wirkung, wenn die Beschwerde“
  * § 15 Abs 2 Z 1: „von Gesetzes wegen aufschiebende Wirkung hatte und die Behörde diese nicht ausgeschlossen hat;“
  * § 15 Abs 2 Z 2: „von Gesetzes wegen keine aufschiebende Wirkung hatte, die Behörde diese jedoch zuerkannt hat.“
  * § 15 Abs 2 Schlussteil Satz 1: „Die Behörde hat dem Verwaltungsgericht den Vorlageantrag und die Beschwerde unter Anschluss der Akten des Verfahrens vorzulegen.“
  * § 15 Abs 2 Schlussteil Satz 2: „Gleichzeitig hat die Behörde den Parteien eine Mitteilung über die Vorlage der Beschwerde an das Verwaltungsgericht zuzustellen; diese Mitteilung hat den Hinweis zu enthalten, dass Schriftsätze ab Vorlage der Beschwerde an das Verwaltungsgericht unmittelbar bei diesem einzubringen sind.“
  * § 15 Abs 3 Satz 1: „Verspätete und unzulässige Vorlageanträge sind von der Behörde mit Bescheid zurückzuweisen.“
  * § 15 Abs 3 Satz 2: „Wird gegen einen solchen Bescheid Beschwerde erhoben, hat die Behörde dem Verwaltungsgericht unverzüglich die Akten des Verfahrens vorzulegen.“
  * § 15 Abs 3 Satz 3: „Gleichzeitig hat die Behörde den Parteien eine Mitteilung über die Vorlage der Beschwerde an das Verwaltungsgericht zuzustellen; diese Mitteilung hat den Hinweis zu enthalten, dass Schriftsätze ab Vorlage der Beschwerde an das Verwaltungsgericht unmittelbar bei diesem einzubringen sind.“
* **§ 16 VwGVG:**
  * § 16 Abs 1 Satz 1: „Im Verfahren über Beschwerden wegen Verletzung der Entscheidungspflicht gemäß Art. 130 Abs. 1 Z 3 B-VG kann die Behörde innerhalb einer Frist von bis zu drei Monaten den Bescheid erlassen.“
  * § 16 Abs 1 Satz 2: „Wird der Bescheid erlassen oder wurde er vor Einleitung des Verfahrens erlassen, ist das Verfahren einzustellen.“
  * § 16 Abs 2 Satz 1: „Holt die Behörde den Bescheid nicht nach, hat sie dem Verwaltungsgericht die Beschwerde unter Anschluss der Akten des Verwaltungsverfahrens vorzulegen.“
  * § 16 Abs 2 Satz 2: „Gleichzeitig hat die Behörde den Parteien eine Mitteilung über die Vorlage der Beschwerde an das Verwaltungsgericht zuzustellen; diese Mitteilung hat den Hinweis zu enthalten, dass Schriftsätze ab Vorlage der Beschwerde an das Verwaltungsgericht unmittelbar bei diesem einzubringen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 11, § 12, § 15 und § 16 je 0 Treffer. Nicht abgefragt: VwGH und
VfGH. 0 Treffer heißt nur, dass im RIS (Justiz) unter „VwGVG §11“, „§12“, „§15“ und „§16“ nichts verzeichnet ist. Das Vorverfahren
(Beschwerdevorentscheidung, Vorlageantrag, Nachholung): Rechtsprechung des VwGH ist hier nicht abgefragt. Das Modell stützt
sich allein auf den Wortlaut.

## Spannungen

**Wortlautfragen, die das Modell nicht entscheidet:**
* **Beginn der Nachholfrist (§ 16 Abs 1 Satz 1):** Der Satz nennt eine „Frist von bis zu drei Monaten“, aber weder ihren Beginn noch
  wer sie bestimmt. Das Modell nimmt Beginn und Dauer (höchstens drei Monate) als Parameter.
* **Bescheid nach Ablauf der Nachholfrist (§ 16 Abs 1 Satz 2 und Abs 2 Satz 1):** Wird der Bescheid erst nach dem Ende der Frist, aber
  vor der Vorlage erlassen, sagt das Gesetz nicht, ob das Verfahren einzustellen ist. Das Modell führt diesen Fall als `nichtGeregelt`.
* **Fristverschiebung (§ 15 Abs 1, § 16 Abs 1):** Ob die Verschiebung eines auf einen Feiertag oder ein Wochenende fallenden Fristendes
  (§ 33 Abs 2 AVG) auch für die Nachholfrist der Behörde gilt, regelt das Gesetz nicht; für die Parteifrist des Vorlageantrags folgt
  sie aus § 17 VwGVG. Das Modell wendet sie auf beide an (Analogie bei der Behördenfrist, wie bei der Entscheidungsfrist in
  `Beschwerde.entscheidungsfristEnde`).

* **Beginn der Frist der Beschwerdevorentscheidung (§ 14 Abs 1 Satz 1):** Der Satz nennt „innerhalb von zwei Monaten“, aber nicht, ab wann. Das
  Modell nimmt den Beginn als Parameter (`bveFristEnde`) und legt keinen fest.

## Befunde

* **Schriftsätze bis zur Vorlage (`einbringung_beispiele`):** Bei der belangten Behörde, außer bei Zwangsgewalt; § 12 sagt dort nichts
  (`none`), § 20 bestimmt das Verwaltungsgericht (siehe `VerfahrenVorVerwaltungsgericht`).
* **Beschwerdevorentscheidung (`bve_frist_beispiele`, `bve_pruefungsumfang_wie_paragraf27`, `vorlage_bei_absehen_beispiele`,
  `mitteilung_maengel_beispiele`):** Zwei Monate, sinngemäß § 27; sieht die Behörde von ihr ab, legt sie vor und stellt gleichzeitig die
  Mitteilung mit dem Hinweis zu.
* **Vorlageantrag (`vorlageantrag_frist_beispiele`, `binnen_14_tagen_rechtzeitig`):** Zwei Wochen ab Zustellung der
  Beschwerdevorentscheidung; wer binnen 14 Tagen einbringt, ist stets rechtzeitig (Verschiebung kann das Ende nur nach hinten rücken).
* **Erledigung des Vorlageantrags (`erledigung_beispiele`, `verspaetet_schlaegt_offen`):** Ein verspäteter Vorlageantrag wird
  zurückgewiesen, auch wenn seine Zulässigkeit sonst offen ist; ein rechtzeitiger und zulässiger wird vorgelegt.
* **Aufschiebende Wirkung des Vorlageantrags (`aufschiebende_wirkung_beispiele`):** Sie folgt der der Beschwerde: hatte die Beschwerde
  sie von Gesetzes wegen und hat die Behörde sie nicht ausgeschlossen oder hatte sie keine und die Behörde hat sie zuerkannt; in den
  anderen Fällen begründet Abs 2 sie nicht (der Satz sagt nicht, dass sie fehlt).
* **Andere Partei (`andere_partei_beispiele`):** Der Vorlageantrag einer anderen Partei als des Beschwerdeführers braucht Gründe und
  Begehren.
* **Nachholung (`nachholung_beispiele`, `nachholfrist_hoechstens_drei_monate`):** Bescheid vor Einleitung oder innerhalb der Frist:
  Verfahren einstellen; keiner und Frist abgelaufen: vorlegen; Frist läuft noch: noch keine Vorlagepflicht.

**Annahmen:** Tage sind Tageszahlen (`AVG/Fristen.lean`); „eingebracht“ ist der Tag der Übergabe an den Zustelldienst bzw. des
Einlangens nach § 33 Abs 3 AVG. Die Wertung „zulässig“ entscheidet der Aufrufer.

## Nicht modelliert

* Die Verfahrensvorschriften der Behörde, die § 11 für das Vorverfahren anwendbar erklärt (Verweis auf andere Gesetze), die
  Beschwerdevorentscheidung (§ 14, nur in `BBG/Verfahren.lean` teilweise zitiert, nicht Teil dieses Pakets) und der Vorgang der Vorlage
  samt Mitteilung an die Parteien (§ 15 Abs 2 Schlussteil, Abs 3 Satz 2 und 3, § 16 Abs 2 Satz 2).
* @nicht-modelliert p11/t1: Verweis auf die Verfahrensvorschriften, die die Behörde im Verfahren vor der Beschwerde anzuwenden hat; diese stehen in anderen Gesetzen und sind je Sache verschieden.
* @nicht-modelliert p15/abs3/satz2: Pflicht der Behörde, bei Beschwerde gegen die Zurückweisung unverzüglich die Akten vorzulegen: Vorgang ohne Frist oder Zahl.
* @nicht-modelliert p14/abs2/satz3: Aufhebungsvermerk des Gesetzgebers (Absatz 3 aufgehoben), keine Norm.

## Mutationstest

`tools/mutiere.py`, 16. Dezember 2026: 60 Mutanten, 50 gültig (10 ungültig), alle 50 getötet, keiner überlebt. `bve_pruefungsumfang_wie_paragraf27` bricht keinen Mutanten: `bvePruefungsumfang` ist die Weitergabe von `Verhandlung.pruefungsumfang` mit festem Ergebnistyp, jede Änderung bricht schon die Übersetzung (kein gültiger Mutant).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12, 15, 16 VwGVG (Einbringung, Vorlageantrag, Beschwerdevorentscheidung) | `binnen_14_tagen_rechtzeitig`, `verspaetet_schlaegt_offen`, `erledigung_monoton_exakt`, `aufschiebende_wirkung_monoton_exakt`, `nachholfrist_hoechstens_drei_monate`

namespace AustrianLawLean.VwGVG.Vorverfahren

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt flach_monoton_exakt exakt_wertung)
open AustrianLawLean.VwGVG.AllgemeineBestimmungen (Gegenstand)
open AustrianLawLean.VwGVG.BeschwerdeInhalt (Angabe)

/-! ## Schriftsätze (§ 12) -/

/-- Bei wem Schriftsätze einzubringen sind. -/
inductive Einbringungsstelle where
  /-- Bei der belangten Behörde. -/
  | belangteBehoerde
  /-- Beim Verwaltungsgericht. -/
  | verwaltungsgericht
  deriving DecidableEq, Repr

/-- § 12 VwGVG: Bis zur Vorlage der Beschwerde an das Verwaltungsgericht sind die Schriftsätze bei der belangten Behörde
    einzubringen (Satz 1), nicht aber in Rechtssachen nach Art 130 Abs 1 Z 2 B-VG (Satz 2). Für diese sagt § 12 nichts
    (`none`; § 20 Satz 1 bestimmt das Verwaltungsgericht).
    @key p12/t1/satz1
    @key p12/t1/satz2 -/
def einbringungBisVorlage : Gegenstand → Option Einbringungsstelle
  | .zwangsgewalt => none
  | _ => some .belangteBehoerde

/-- Befund (§ 12): Bescheid, Säumnis und Verhalten: Behörde; Zwangsgewalt: nichts. -/
theorem einbringung_beispiele :
    einbringungBisVorlage .bescheid = some .belangteBehoerde ∧ einbringungBisVorlage .saeumnis = some .belangteBehoerde ∧
    einbringungBisVorlage .verhalten = some .belangteBehoerde ∧ einbringungBisVorlage .zwangsgewalt = none := by
  decide

/-! ## Beschwerdevorentscheidung (§ 14) und Mitteilung der Vorlage -/

/-- § 14 Abs 1 Satz 1 VwGVG: Ende der Frist, innerhalb der die Behörde die Beschwerdevorentscheidung erlassen kann: zwei Monate ab `beginn`
    (der Beginn steht nicht im Satz, siehe Spannungen), mit der Verschiebung nach § 33 Abs 2 AVG (Analogie, wie bei § 16).
    @key p14/abs1/satz1 -/
def bveFristEnde (k : Kalender) (beginn : Datum) : Tag := fristEndeMonate k beginn 2

/-- § 14 Abs 1 Satz 1 VwGVG: Die Behörde kann den angefochtenen Bescheid nur innerhalb der zwei Monate aufheben, abändern oder die
    Beschwerde zurück- oder abweisen. Es steht ihr frei (`false` heißt: sie darf nicht mehr, nicht: sie muss). -/
def bveMoeglich (k : Kalender) (beginn : Datum) (heute : Tag) : Bool := decide (heute ≤ bveFristEnde k beginn)

/-- Beispiele (Abs 1 Satz 1, beidseitig): Beginn am 4. Dezember 2026, Ende der zwei Monate am Donnerstag 4. Februar 2027; an diesem Tag
    ist die Beschwerdevorentscheidung noch möglich, am Tag danach nicht. -/
theorem bve_frist_beispiele :
    bveFristEnde kalender2026 ⟨2026, 12, 4⟩ = tagNr 2027 2 4 ∧ bveMoeglich kalender2026 ⟨2026, 12, 4⟩ (tagNr 2027 2 4) = true ∧
    bveMoeglich kalender2026 ⟨2026, 12, 4⟩ (tagNr 2027 2 5) = false := by
  decide

/-- Befund (Abs 1 Satz 1): Das Fristende liegt nie vor dem rechnerischen Ende der zwei Monate; die Verschiebung nach § 33 Abs 2 AVG rückt es
    nur nach hinten. -/
theorem bve_frist_nie_frueher (k : Kalender) (beginn : Datum) :
    (plusMonate beginn 2).toTag ≤ bveFristEnde k beginn := by
  unfold bveFristEnde fristEndeMonate
  exact verschiebe_nie_frueher k maxVerschiebung _

/-- § 14 Abs 1 Satz 2 VwGVG: § 27 ist sinngemäß anzuwenden: Der Prüfungsumfang der Beschwerdevorentscheidung folgt dem des
    Verwaltungsgerichts (`Verhandlung.pruefungsumfang`).
    @key p14/abs1/satz2 -/
def bvePruefungsumfang (unzustaendig : Wertung) : Verhandlung.Pruefung := Verhandlung.pruefungsumfang unzustaendig

/-- Befund (Abs 1 Satz 2): Der Umfang ist der des § 27 in allen drei Ausgängen. -/
theorem bve_pruefungsumfang_wie_paragraf27 (w : Wertung) :
    bvePruefungsumfang w = Verhandlung.pruefungsumfang w ∧ bvePruefungsumfang .ja = .auchUnzustaendigkeit ∧
    bvePruefungsumfang .nein = .beschwerdepunkte := by
  exact ⟨rfl, rfl, rfl⟩

/-- § 14 Abs 2 Satz 1 VwGVG: Will die Behörde von der Erlassung einer Beschwerdevorentscheidung absehen, hat sie dem Verwaltungsgericht die
    Beschwerde unter Anschluss der Akten vorzulegen (`some true`). Will sie nicht absehen, sagt der Satz nichts (`none`).
    @key p14/abs2/satz1 -/
def vorlageBeiAbsehen (willAbsehen : Bool) : Option Bool :=
  if willAbsehen then some true else none

/-- Beispiele (Abs 2 Satz 1). -/
theorem vorlage_bei_absehen_beispiele : vorlageBeiAbsehen true = some true ∧ vorlageBeiAbsehen false = none := by
  decide

/-- Mängel der Mitteilung über die Vorlage der Beschwerde. -/
inductive MitteilungMangel where
  /-- Die Mitteilung wurde nicht gleichzeitig mit der Vorlage zugestellt. -/
  | nichtGleichzeitig
  /-- Der Hinweis fehlt, dass Schriftsätze ab Vorlage unmittelbar beim Verwaltungsgericht einzubringen sind. -/
  | hinweisFehlt
  deriving DecidableEq, Repr

/-- § 14 Abs 2 Satz 2, § 15 Abs 2 Schlussteil Satz 2, § 15 Abs 3 Satz 3, § 16 Abs 2 Satz 2 VwGVG: Gleichzeitig mit der Vorlage hat die Behörde den
    Parteien eine Mitteilung über die Vorlage zuzustellen, mit dem Hinweis, dass Schriftsätze ab Vorlage unmittelbar beim
    Verwaltungsgericht einzubringen sind. Die Liste der Mängel der Mitteilung.
    @key p14/abs2/satz2
    @key p15/abs2/s1/satz2
    @key p15/abs3/satz3
    @key p16/abs2/satz2 -/
def mitteilungMaengel (gleichzeitigZugestellt hinweisEnthalten : Bool) : List MitteilungMangel :=
  (if gleichzeitigZugestellt then [] else [.nichtGleichzeitig]) ++ (if hinweisEnthalten then [] else [.hinweisFehlt])

/-- Beispiele (alle Ausgänge). -/
theorem mitteilung_maengel_beispiele :
    mitteilungMaengel true true = [] ∧ mitteilungMaengel false true = [.nichtGleichzeitig] ∧
    mitteilungMaengel true false = [.hinweisFehlt] ∧ mitteilungMaengel false false = [.nichtGleichzeitig, .hinweisFehlt] := by
  decide

/-! ## Vorlageantrag (§ 15) -/

/-- § 15 Abs 1 Satz 1 VwGVG: Ende der Frist zum Vorlageantrag: zwei Wochen nach Zustellung der Beschwerdevorentscheidung
    (§ 32 Abs 2 und § 33 Abs 2 AVG).
    @key p15/abs1/satz1 -/
def vorlageantragFristEnde (k : Kalender) (zugestellt : Tag) : Tag := fristEndeWochen k zugestellt 2

/-- Der Vorlageantrag ist rechtzeitig, wenn er spätestens am Ende der Frist eingebracht wird. -/
def vorlageantragRechtzeitig (k : Kalender) (zugestellt eingebracht : Tag) : Bool :=
  decide (eingebracht ≤ vorlageantragFristEnde k zugestellt)

/-- Befund (Abs 1 Satz 1): Wer binnen 14 Tagen nach Zustellung einbringt, ist stets rechtzeitig. -/
theorem binnen_14_tagen_rechtzeitig (k : Kalender) (z e : Nat) (h : e ≤ z + 14) :
    vorlageantragRechtzeitig k z e = true := by
  have hv := verschiebe_nie_frueher k maxVerschiebung (z + 7 * 2)
  simp only [vorlageantragRechtzeitig, vorlageantragFristEnde, fristEndeWochen]
  have : e ≤ verschiebe k maxVerschiebung (z + 7 * 2) := by omega
  simp [this]

/-- Befund (Abs 1 Satz 1, beidseitige Grenzfälle): Zugestellt am Freitag 11. Dezember 2026: Zwei Wochen später ist Freitag
    25. Dezember (Feiertag), das Fristende verschiebt sich auf Montag 28. Dezember. Einbringen am 28. Dezember ist rechtzeitig, am
    29. Dezember verspätet. -/
theorem vorlageantrag_frist_beispiele :
    vorlageantragFristEnde kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 ∧
    vorlageantragRechtzeitig kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 28) = true ∧
    vorlageantragRechtzeitig kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 29) = false := by
  decide

/-- Was Abs 3 Satz 1 und Abs 2 Schlussteil aus dem Vorlageantrag machen. -/
inductive Erledigung where
  /-- Der Antrag ist von der Behörde dem Verwaltungsgericht vorzulegen (Abs 2 Schlussteil Satz 1). -/
  | vorlegen
  /-- Der Antrag ist als verspätet oder unzulässig mit Bescheid zurückzuweisen (Abs 3 Satz 1). -/
  | zurueckweisen
  /-- Die Zulässigkeit ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Erledigung := Verfeinerbar.flach Erledigung.offen

/-- § 15 Abs 3 Satz 1 und Abs 2 Schlussteil Satz 1 VwGVG: Verspätete und unzulässige Vorlageanträge sind von der Behörde mit Bescheid
    zurückzuweisen; ein rechtzeitiger und zulässiger ist vorzulegen. Ob er sonst zulässig ist (`zulaessig`), ist eine Wertung; die
    Verspätung steht fest und schlägt eine offene Zulässigkeit.
    @key p15/abs3/satz1
    @key p15/abs2/s1/satz1 -/
def erledigung (rechtzeitig : Bool) (zulaessig : Wertung) : Erledigung :=
  match Wertung.und (Wertung.ofBool rechtzeitig) zulaessig with
  | .ja => .vorlegen
  | .nein => .zurueckweisen
  | .offen => .offen

/-- Befund (Abs 3 Satz 1, feststehend schlägt offen): Ein verspäteter Vorlageantrag wird zurückgewiesen, gleich wie die Zulässigkeit
    sonst steht. -/
theorem verspaetet_schlaegt_offen (z : Wertung) : erledigung false z = .zurueckweisen := by
  cases z <;> rfl

/-- Beispiele (alle Ausgänge). -/
theorem erledigung_beispiele :
    erledigung true .ja = .vorlegen ∧ erledigung true .nein = .zurueckweisen ∧ erledigung false .ja = .zurueckweisen ∧
    erledigung true .offen = .offen := by
  decide

/-- **Satz (Monotonie und Exaktheit):** Wer die Zulässigkeit entscheidet, ändert kein entschiedenes Ergebnis; offen bleibt die
    Erledigung nur bei rechtzeitigem Antrag mit offener Zulässigkeit. -/
theorem erledigung_monoton_exakt (r : Bool) :
    letI := Verfeinerbar.flach Erledigung.offen
    Monoton (erledigung r) ∧ Exakt (erledigung r) := by
  refine flach_monoton_exakt Erledigung.offen (fun w : Wertung => Wertung.und (Wertung.ofBool r) w)
    (fun _ => Erledigung.vorlegen) (fun _ => Erledigung.zurueckweisen) (fun w => ?_)
    (fun _ _ h => Wertung.und_mono (Wertung.verfeinert_refl _) h) (Exakt.ofBool_und r exakt_wertung)
    (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by simp) (fun _ => by simp) (fun _ _ => by simp)
  rfl

/-- Der Ausgang der Prüfung der aufschiebenden Wirkung des Vorlageantrags. -/
inductive Wirkung where
  /-- Der Vorlageantrag hat aufschiebende Wirkung (Abs 2 Satz 1). -/
  | hat
  /-- Abs 2 begründet die aufschiebende Wirkung nicht (der Satz sagt nicht, dass sie fehlt). -/
  | nichtNachAbs2
  /-- Es ist offen, ob der Vorlageantrag zulässig ist. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Wirkung := Verfeinerbar.flach Wirkung.offen

/-- § 15 Abs 2 Satz 1 Z 1 und 2 VwGVG: Die Beschwerde hatte von Gesetzes wegen aufschiebende Wirkung und die Behörde hat sie nicht
    ausgeschlossen (Z 1) oder sie hatte von Gesetzes wegen keine und die Behörde hat sie zuerkannt (Z 2).
    @key p15/abs2/z1
    @key p15/abs2/z2 -/
def beschwerdeHatteWirkung (vonGesetzesWegen ausgeschlossen zuerkannt : Bool) : Bool :=
  if vonGesetzesWegen then !ausgeschlossen else zuerkannt

/-- § 15 Abs 2 Satz 1 VwGVG: Ein rechtzeitig eingebrachter und zulässiger Vorlageantrag (`zulaessig`, Wertung; die Rechtzeitigkeit
    folgt aus `vorlageantragRechtzeitig`) hat aufschiebende Wirkung, wenn die Beschwerde sie hatte (`beschwerdeHatteWirkung`). Ist
    das nicht der Fall, begründet Abs 2 sie nicht, auch wenn die Zulässigkeit offen ist.
    @key p15/abs2/satz1 -/
def aufschiebendeWirkung (vonGesetzesWegen ausgeschlossen zuerkannt : Bool) (rechtzeitigUndZulaessig : Wertung) : Wirkung :=
  match Wertung.und (Wertung.ofBool (beschwerdeHatteWirkung vonGesetzesWegen ausgeschlossen zuerkannt)) rechtzeitigUndZulaessig with
  | .ja => .hat
  | .nein => .nichtNachAbs2
  | .offen => .offen

/-- Beispiele (Abs 2, alle Ausgänge): Gesetzliche Wirkung nicht ausgeschlossen (Z 1): hat sie; ausgeschlossen, aber zuerkannt: Z 2
    greift nicht (die Beschwerde hatte sie von Gesetzes wegen), also nicht nach Abs 2; ohne gesetzliche Wirkung und zuerkannt (Z 2):
    hat sie; ohne gesetzliche Wirkung und nicht zuerkannt: nicht nach Abs 2; unzulässig: nicht; offene Zulässigkeit: offen. -/
theorem aufschiebende_wirkung_beispiele :
    aufschiebendeWirkung true false false .ja = .hat ∧ aufschiebendeWirkung true true true .ja = .nichtNachAbs2 ∧
    aufschiebendeWirkung false false true .ja = .hat ∧ aufschiebendeWirkung false false false .ja = .nichtNachAbs2 ∧
    aufschiebendeWirkung true false false .nein = .nichtNachAbs2 ∧ aufschiebendeWirkung true false false .offen = .offen ∧
    aufschiebendeWirkung false false false .offen = .nichtNachAbs2 := by
  decide

/-- **Satz (Monotonie und Exaktheit):** Wie bei der Erledigung. -/
theorem aufschiebende_wirkung_monoton_exakt (g a z : Bool) :
    letI := Verfeinerbar.flach Wirkung.offen
    Monoton (aufschiebendeWirkung g a z) ∧ Exakt (aufschiebendeWirkung g a z) := by
  refine flach_monoton_exakt Wirkung.offen (fun w : Wertung => Wertung.und (Wertung.ofBool (beschwerdeHatteWirkung g a z)) w)
    (fun _ => Wirkung.hat) (fun _ => Wirkung.nichtNachAbs2) (fun w => ?_)
    (fun _ _ h => Wertung.und_mono (Wertung.verfeinert_refl _) h) (Exakt.ofBool_und _ exakt_wertung)
    (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by simp) (fun _ => by simp) (fun _ _ => by simp)
  rfl

/-- § 15 Abs 1 Satz 2 VwGVG: Wird der Vorlageantrag von einer anderen Partei als dem Beschwerdeführer gestellt, hat er die Gründe
    (§ 9 Abs 1 Z 3) und ein Begehren (§ 9 Abs 1 Z 4) zu enthalten. Die Liste nennt die fehlenden Angaben; für den Beschwerdeführer
    verlangt Satz 2 nichts.
    @key p15/abs1/satz2 -/
def fehlendeAngaben (vonBeschwerdefuehrer gruende begehren : Bool) : List Angabe :=
  if vonBeschwerdefuehrer then []
  else (if gruende then [] else [.gruende]) ++ (if begehren then [] else [.begehren])

/-- Befund (Abs 1 Satz 2): Der Beschwerdeführer schuldet nichts, eine andere Partei beides. -/
theorem andere_partei_beispiele :
    fehlendeAngaben true false false = [] ∧ fehlendeAngaben false false false = [.gruende, .begehren] ∧
    fehlendeAngaben false true false = [.begehren] ∧ fehlendeAngaben false false true = [.gruende] ∧
    fehlendeAngaben false true true = [] := by
  decide

/-! ## Nachholung des Bescheides (§ 16) -/

/-- Wann der Bescheid erlassen wurde. -/
inductive BescheidErlass where
  /-- Vor Einleitung des Verfahrens über die Säumnisbeschwerde (Abs 1 Satz 2). -/
  | vorEinleitung
  /-- Am angegebenen Tag nach Einleitung. -/
  | am (tag : Tag)
  /-- Noch nicht erlassen. -/
  | keiner
  deriving DecidableEq, Repr

/-- Der Ausgang nach § 16. -/
inductive Nachholung where
  /-- Das Verfahren ist einzustellen (Abs 1 Satz 2). -/
  | einstellen
  /-- Die Beschwerde ist mit den Akten vorzulegen (Abs 2 Satz 1). -/
  | vorlegen
  /-- Die Frist läuft noch: Die Behörde kann den Bescheid noch erlassen, eine Vorlagepflicht besteht noch nicht. -/
  | fristLaeuft
  /-- Der Bescheid wurde nach Ablauf der Frist erlassen: das Gesetz sagt dazu nichts (siehe Spannungen). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Satz 1 VwGVG: Ende der Frist von bis zu drei Monaten ab dem Beginn (`beginn`, siehe Spannungen); mehr als drei Monate
    kennt das Gesetz nicht (`none`). Das Ende verschiebt sich nach § 33 Abs 2 AVG (Analogie).
    @key p16/abs1/satz1 -/
def nachholfristEnde (k : Kalender) (beginn : Datum) (monate : Nat) : Option Tag :=
  if monate ≤ 3 then some (fristEndeMonate k beginn monate) else none

/-- § 16 Abs 1 Satz 2 und Abs 2 Satz 1 VwGVG: Wurde der Bescheid vor Einleitung des Verfahrens oder innerhalb der Frist erlassen
    (`ende` ist ihr letzter Tag), ist das Verfahren einzustellen. Wurde er nicht erlassen, ist die Beschwerde nach Ablauf der Frist
    (`heute` nach `ende`) vorzulegen; vorher läuft die Frist noch. Ein Bescheid nach Fristablauf ist im Gesetz nicht geregelt.
    @key p16/abs1/satz2
    @key p16/abs2/satz1 -/
def nachholung (ende : Tag) (b : BescheidErlass) (heute : Tag) : Nachholung :=
  match b with
  | .vorEinleitung => .einstellen
  | .am t => if t ≤ ende then .einstellen else .nichtGeregelt
  | .keiner => if ende < heute then .vorlegen else .fristLaeuft

/-- Befund (Abs 1 Satz 1): Mehr als drei Monate sind keine Nachholfrist; bis drei Monate ja. -/
theorem nachholfrist_hoechstens_drei_monate (k : Kalender) (d : Datum) (m : Nat) :
    (nachholfristEnde k d m).isSome = true ↔ m ≤ 3 := by
  by_cases h : m ≤ 3 <;> simp [nachholfristEnde, h]

/-- Befund (Abs 1 und 2, beidseitige Grenzfälle am Fristende): Der Bescheid am letzten Tag stellt das Verfahren ein, einen Tag später
    nicht mehr; ohne Bescheid läuft die Frist am letzten Tag noch, am Tag danach ist vorzulegen. -/
theorem nachholung_beispiele :
    nachholung 100 .vorEinleitung 5 = .einstellen ∧ nachholung 100 (.am 100) 100 = .einstellen ∧
    nachholung 100 (.am 101) 101 = .nichtGeregelt ∧ nachholung 100 .keiner 100 = .fristLaeuft ∧
    nachholung 100 .keiner 101 = .vorlegen := by
  decide

/-- Beispiel (Abs 1 Satz 1): Beginn am 4. Dezember 2026, drei Monate: 4. März 2027 (Donnerstag), vier Monate keine Nachholfrist. -/
theorem nachholfrist_beispiel :
    nachholfristEnde kalender2026 ⟨2026, 12, 4⟩ 3 = some (tagNr 2027 3 4) ∧ nachholfristEnde kalender2026 ⟨2026, 12, 4⟩ 4 = none := by
  decide

end AustrianLawLean.VwGVG.Vorverfahren
