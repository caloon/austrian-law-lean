import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Tausch
import AustrianLawLean.ABGB.Wahlschuld

/-!
# Pflichten aus dem Kauf: Verkäufer, Borgkauf, Kosten, vorbehaltene Bestimmung, Gefahr, gehoffte Sache, Nebenverträge (§§ 1061 bis 1067 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1061 (`NOR12018790`), § 1063 (`NOR12018792`), § 1063a (`NOR40070126`), § 1063b (`NOR40070127`), § 1064 (`NOR12018793`), § 1065 (`NOR12018794`), § 1066 (`NOR12018795`), § 1067 (`NOR12018796`). Die Vorschriften des Tauschvertrages (§§ 1047 bis 1051) stehen in `Tausch`, die Wahlschuld (§ 906) in `Wahlschuld`.

Zitate:
* **§ 1061 ABGB:** „Der Verkäufer ist schuldig, die Sache bis zur Zeit der Uebergabe sorgfältig zu verwahren und sie dem Käufer nach eben den Vorschriften zu übergeben, welche oben bey dem Tausche (§. 1047) aufgestellt worden sind.“
* **§ 1063 ABGB:** „Wird die Sache dem Käufer von dem Verkäufer ohne das Kaufgeld zu erhalten, übergeben; so ist die Sache auf Borg verkauft, und das Eigenthum derselben geht gleich auf den Käufer über.“
* **§ 1063a ABGB:** „Die Kosten der Übergabe der verkauften Ware, insbesondere die Kosten des Messens und des Wägens, fallen dem Verkäufer zur Last, die Kosten der Abnahme und der Versendung der Sache an einen anderen Ort als den Erfüllungsort aber dem Käufer.“
* **§ 1063b ABGB:** „Wenn dem Käufer beim Kauf einer beweglichen Sache die nähere Bestimmung der Form, des Maßes oder ähnlicher Verhältnisse vorbehalten ist, ist er verpflichtet, die vorbehaltene Bestimmung zu treffen. Im Übrigen gilt § 906 Abs. 2 sinngemäß.“
* **§ 1064 ABGB:** „In Rücksicht der Gefahr und Nutzungen einer zwar gekauften, aber noch nicht übergebenen Sache gelten die nähmlichen Vorschriften, die bey dem Tauschvertrage gegeben worden sind (§§. 1048 – 1051).“
* **§ 1065 ABGB:** „Wenn Sachen, die noch zu erwarten stehen, gekauft werden; so sind die in dem Hauptstücke von gewagten Geschäften gegebenen Anordnungen anzuwenden.“
* **§ 1066 ABGB:** „In allen bey einem Kaufvertrage vorkommenden Fällen, welche in dem Gesetze nicht ausdrücklich entschieden werden, sind die in den Hauptstücken von Verträgen überhaupt, und von dem Tauschvertrage insbesondere aufgestellten Vorschriften anzuwenden.“
* **§ 1067 ABGB:** „Besondere Arten oder Nebenverträge eines Kaufvertrages sind: der Vorbehalt des Wiederkaufes, des Rückverkaufes, des Vorkaufes; der Verkauf auf die Probe; der Verkauf mit Vorbehalt eines bessern Käufers; und der Verkaufsauftrag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text: § 1061 (67 Treffer), § 1063 (184 Treffer) und § 1064 (14 Treffer): die ersten zehn gelesen. § 1065 (1 Treffer), § 1066 (1 Treffer), § 1067 (5 Treffer): alle gelesen. § 1063a und § 1063b: je 0 Treffer. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 1061, OGH RS0011232** (`ECLI:AT:OGH0002:1978:RS0011232`): Aus dem gültigen Kaufvertrag über eine Liegenschaft ergebe sich die durch § 1061 mittels Verweisung auf § 1047 definierte »vertragstypische Hauptpflicht des Verkäufers, dem Käufer das Eigentum an der gekauften Liegenschaft zu verschaffen.« **RS0008963** (`ECLI:AT:OGH0002:1973:RS0008963`): Die Nebenpflicht zur Verwahrung fremder Sachen sei dem Kauf (§ 1061) eigen, so dass sie als allgemeiner Rechtsgrundsatz (§ 7) gelten könne. **RS0020061**: Unselbständige Nebenleistungspflichten könnten selbständig eingeklagt werden. **RS0020129**: Der Verkäufer einer Liegenschaft müsse einen vorhandenen Rangordnungsbescheid ausfolgen.
* **§ 1061, OGH RS0014823** (`ECLI:AT:OGH0002:1982:RS0014823`) und **RS0048335**: Aufklärungspflicht des Verkäufers, wenn der Käufer auf einen Punkt besonderen Wert legt oder der Verkäufer überlegene Fachkenntnis hat; **RS0020063**: Anleitung und Bedienungsanweisung bei erklärungsbedürftigen Maschinen; **RS0011210**: Doppelveräußerung; **RS0017433**: aufschiebend bedingter Vertrag; **RS0011337**: Verbücherung. Nicht modelliert.
* **§ 1063, OGH RS0020502** (`ECLI:AT:OGH0002:1975:RS0020502`): Begriff des einfachen Eigentumsvorbehalts: Vereinbarung, »daß das Eigentum bis zur folgenden Zahlung des Kaufpreises trotz Übergabe der Kaufsache beim Verkäufer bleiben soll und die Eigentumsübertragung unter der aufschiebenden Bedingung der Kaufpreiszahlung erfolgt.« **RS0020420** (`ECLI:AT:OGH0002:1972:RS0020420`): Der im Gesetz nicht besonders geregelte Eigentumsvorbehalt stelle den Eigentumsübergang unter die Bedingung der vollständigen Bezahlung; der Kauf selbst sei unbedingt abgeschlossen; der Verkäufer könne nur bei Verzug des Käufers zurücktreten. **RS0011124** (`ECLI:AT:OGH0002:1986:RS0011124`): Die Übergabe sei nur ein Realakt, der auf einer Einigung über den Eigentumsübergang beruhen müsse. **RS0020473, RS0020504**: Schadenersatz bei Beschädigung der unter Eigentumsvorbehalt stehenden Sache. **RS0112394**: Gutgläubigkeit beim bedingten Erwerb nur bei Einigung und Übergabe. **RS0010891, RS0010904**: Gutglaube beim Autokauf ohne Typenschein, Nachforschungspflicht des Kaufmanns. **RS0016317, RS0028149**: Drittfinanzierung und Einwendungsdurchgriff. Der Durchgriff ist nicht modelliert.
* **§ 1064, OGH RS0019859** (`ECLI:AT:OGH0002:1993:RS0019859`): Wird der Kaufgegenstand vor der Übergabe durch Zufall weniger als bis zur Hälfte seines Wertes verschlechtert, so bleibe der Kaufvertrag aufrecht und der Kaufpreis sei verhältnismäßig zu mindern. **RS0025258** (`ECLI:AT:OGH0002:1947:RS0025258`): Auch bei Eigentumsvorbehalt gehe die Gefahr mit der Übergabe auf den Käufer über. **RS0020132**: Bei Liegenschaften gehe die Gefahr mit der physischen Übergabe über, bei vertraglicher Regelung in der Regel mit dem Vertragsabschluss. **RS0019867**: Zu den Nutzungen gehören im Zweifel auch Versicherungsentschädigungen. **RS0018330, RS0018124, RS0033313, RS0015985, RS0038658, RS0025246**: Pfändung, Lasten, Aufschließungsbeiträge, Gefahrübergang bei Holz und bei Vorausfaktura (je gelesen, nicht modelliert).
* **§ 1065, OGH RS0024837** (`ECLI:AT:OGH0002:1966:RS0024837`): »Gehoffte Sache« sei nur eine Sache, die im Zeitpunkt des Vertragsabschlusses noch nicht vorhanden ist, sondern erst in Zukunft entstehen soll.
* **§ 1066, OGH RS0025352** (`ECLI:AT:OGH0002:1965:RS0025352`): Der Käufer, der nicht zur Vorleistung verpflichtet ist, sei zur Zahlung des Kaufpreises nur unter der Voraussetzung der gehörigen Erfüllung durch den Verkäufer verhalten (siehe `darfVerweigern` in `Tausch`).
* **§ 1067, OGH RS0025545** (`ECLI:AT:OGH0002:1960:RS0025545`): Der Kauf auf Probe sei ein perfektes Rechtsgeschäft, bei dem der Verkäufer unbedingt, der Käufer bedingt verpflichtet sei. **RS0107687**: Die Begründung von Familieneinstandsrechten sei unzulässig. **RS0025537, RS0024371, RS0025540**: Schadenersatz bei Vereitelung des Wiederkaufsrechts, Rücktritt beim Kauf auf Probe, Heimfallsrecht. Nicht modelliert.

## Spannungen

Keine Einträge. **Wortlautfragen, die das Modell offenlässt:**
* § 1061: „die Sache bis zur Zeit der Uebergabe sorgfältig zu verwahren“: Das Modell führt die Verwahrung als Tatsache, nicht den Maßstab der Sorgfalt (§ 1297, § 1299 sind nicht Teil dieses Moduls).
* § 1063: „ohne das Kaufgeld zu erhalten“ und „das Eigenthum derselben geht gleich auf den Käufer über“: Der Eigentumsübergang auf Borg ist die Regel, die Vereinbarung eines Eigentumsvorbehalts ist keine Ausnahme im Gesetz; die Rechtsprechung (RS0020420: »im Gesetz nicht besonders geregelt«) behandelt sie als Parteiabrede, die den Eigentumsübergang bis zur Zahlung aufschiebt. Das Modell führt den Vorbehalt als Tatsache (`eigentumsfolge`, `vorbehalt_schiebt_auf`). Ob § 1063 (mangels Vorbehalts) bei Liegenschaften gilt, sagt der Wortlaut nicht; das Modell trifft dazu keine Aussage (Eintragung nach dem Grundbuchsrecht ist nicht Teil dieses Moduls).
* § 1063a: Die Versendung „an einen anderen Ort als den Erfüllungsort“ trifft der Käufer; die Versendung an den Erfüllungsort selbst regelt der Wortlaut nicht; das Modell sagt `nichtGeregelt` (`versendung_zum_erfuellungsort_offen`).
* § 1063b: „Im Übrigen gilt § 906 Abs. 2 sinngemäß“: Das Modell liest den Käufer als „Gläubiger der Wahl“ und den Verkäufer als „Schuldner“ der Wahlschuld und verwendet `Wahlschuld.Glaeubigerwahl` mit dem Käufer an der Stelle des Gläubigers; ob die sinngemäße Anwendung weitere Abweichungen verlangt, sagt der Wortlaut nicht.
* § 1065: Die Rechtsprechung (RS0024837) verlangt für die „gehoffte Sache“, dass sie erst in Zukunft entsteht; ein vorhandenes Grundstück, mit dessen Erwerb der Verkäufer rechnet, ist keine.
* § 1066: „nicht ausdrücklich entschieden“ ist eine Wertung; das Modell führt es als Eingabe.

## Befunde

* **§ 1061: Der Verkäufer erfüllt seine Pflicht genau dann, wenn er die Sache bis zur Übergabe sorgfältig verwahrt hat und die Übergabe keine Abweichung nach § 1047 aufweist (`erfuellt_gdw`, `abweichung_unerfuellt`).**
* **§ 1063: Wird die Sache ohne Erhalt des Kaufgeldes übergeben, ist auf Borg verkauft und das Eigentum geht gleich über, außer es ist ein Eigentumsvorbehalt vereinbart (dann bleibt es bis zur Zahlung beim Verkäufer); bei Zahlung oder ohne Übergabe trifft die Vorschrift keine Aussage (`borgkauf_gdw`, `eigentum_gleich`, `vorbehalt_schiebt_auf`, `ohne_borg_nicht_erfasst`).**
* **§ 1063a: Übergabe, Messen und Wägen trägt der Verkäufer; Abnahme und Versendung an einen anderen Ort als den Erfüllungsort der Käufer; Versendung zum Erfüllungsort ist nicht geregelt (`kosten_verkaeufer`, `kosten_kaeufer`, `versendung_zum_erfuellungsort_offen`).**
* **§ 1063b: Dem Käufer ist die vorbehaltene Bestimmung auferlegt, wenn er eine bewegliche Sache kauft (`pflicht_bestimmung_gdw`); im Übrigen entscheidet § 906 Abs 2 (`bestimmung_wie_wahlschuld`, `bestimmung_schuldnerwahl`).**
* **§ 1064: Für Gefahr und Nutzungen gelten die Vorschriften des Tausches; die Gefahr geht ohne anderen Stichtag mit der Übergabe über (`folge_wie_tausch`, `stichtag_uebergabe`, `minderung_wie_tausch`).**
* **§ 1065: Gehofft ist, was bei Abschluss nicht vorhanden ist und erst entstehen soll; dafür gelten die Vorschriften über gewagte Geschäfte (`gehofft_gdw`).**
* **§ 1066: Was das Kaufrecht nicht ausdrücklich entscheidet, folgt den Vorschriften über Verträge und den Tausch (`ergaenzung_gdw`).**
* **§ 1067: Es gibt sechs besondere Arten oder Nebenverträge (`sechs_nebenvertraege`, `nebenvertrag_aufgezaehlt`).**

**Annahmen:** (1) Ob die Verwahrung sorgfältig war, ob die Sache übergeben und das Kaufgeld erhalten wurde, ob ein Eigentumsvorbehalt vereinbart ist, ob eine bewegliche Sache vorliegt, ob die Sache bei Abschluss vorhanden ist: Tatsachen und Eingaben. (2) Der Käufer wird in § 1063b als Gläubiger der Wahl im Sinn von `Wahlschuld.Glaeubigerwahl` gelesen. (3) „Gewagte Geschäfte“ und „Verträge überhaupt“ sind nur als Verweisziele benannt; ihr Inhalt ist nicht Teil dieses Moduls. (4) `nichtErfasst` und `nichtGeregelt` heißen nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 1061: Aufklärungspflichten (RS0014823, RS0048335, RS0020063), Doppelveräußerung (RS0011210), Rangordnungsbescheid, Verbücherung (RS0020129, RS0011337, RS0011232), Nebenleistungspflichten (RS0020061); Verwahrung nach § 1297.
* § 1063: Wirkung des Eigentumsvorbehalts gegenüber Dritten, Gutglaubenserwerb und Schadenersatz (RS0010891, RS0010904, RS0112394, RS0020473, RS0020504), Drittfinanzierung und Einwendungsdurchgriff (RS0016317, RS0028149).
* § 1063a, § 1063b: keine Rechtsprechung abgefragt gefunden (0 Treffer); die Frist- und Verzugsfragen folgen aus `Wahlschuld`.
* § 1064: Pfändung und Lasten (RS0018330, RS0018124, RS0033313, RS0015985), Holzhandelsusancen und Vorausfaktura (RS0038658, RS0025246), Gefahrübergang bei Liegenschaften (RS0020132), Versicherungsentschädigung (RS0019867); die Rechtsfolgen selbst stehen in `Tausch`.
* § 1065 bis § 1067: Inhalt der gewagten Geschäfte (§§ 1267 ff), der Verträge überhaupt, des Kaufs auf Probe (RS0025545, RS0024371), des Wiederkaufs (Wiederkauf), des Vorkaufs, des Verkaufs mit Vorbehalt eines besseren Käufers und des Verkaufsauftrags; Familieneinstandsrechte (RS0107687), Heimfallsrecht (RS0025540), Vereitelung (RS0025537).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1061, 1063, 1063a, 1063b bis 1067 ABGB, OGH RS0020420, RS0019859, RS0024837 | `erfuellt_gdw`, `borgkauf_gdw`, `bestimmung_wie_wahlschuld`

namespace AustrianLawLean.ABGB.KaufPflichten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Pflichten des Verkäufers (§ 1061 ABGB) -/

/-- Die Erfüllung der Verkäuferpflicht. Keine Voreinstellungen. -/
structure Verkaeuferpflicht where
  /-- Die Sache wurde bis zur Übergabe sorgfältig verwahrt. -/
  sorgfaeltigVerwahrt : Bool
  /-- Die Übergabe nach § 1047. -/
  uebergabe : AustrianLawLean.ABGB.Tausch.Uebergabe
  deriving DecidableEq, Repr

/-- § 1061: Sorgfältig verwahrt und nach den Vorschriften des Tausches (§ 1047) übergeben. -/
def Verkaeuferpflicht.erfuellt (v : Verkaeuferpflicht) : Bool :=
  v.sorgfaeltigVerwahrt && v.uebergabe.abweichungen.isEmpty

/-- **Befund (§ 1061):** Erfüllt genau dann, wenn sorgfältig verwahrt wurde und die Übergabe keine Abweichung nach § 1047 aufweist. -/
theorem erfuellt_gdw (v : Verkaeuferpflicht) :
    v.erfuellt = true ↔ v.sorgfaeltigVerwahrt = true ∧ v.uebergabe.abweichungen = [] := by
  simp [Verkaeuferpflicht.erfuellt]

/-- **Befund (§ 1061):** Auch bei sorgfältiger Verwahrung ist eine Übergabe an einem falschen Ort nicht ordnungsgemäß; und eine mangelhafte Verwahrung genügt trotz tadelloser
    Übergabe nicht. -/
theorem abweichung_unerfuellt :
    (Verkaeuferpflicht.mk true ⟨true, true, true, false, true, true⟩).erfuellt = false ∧
    (Verkaeuferpflicht.mk false ⟨true, true, true, true, true, true⟩).erfuellt = false ∧
    (Verkaeuferpflicht.mk true ⟨true, true, true, true, true, true⟩).erfuellt = true := by
  decide

/-! ## Borgkauf und Eigentumsübergang (§ 1063 ABGB) -/

/-- Die Lage bei der Übergabe der Kaufsache. Keine Voreinstellungen. -/
structure Borglage where
  /-- Die Sache wurde dem Käufer übergeben. -/
  uebergeben : Bool
  /-- Der Verkäufer hat das Kaufgeld erhalten. -/
  kaufgeldErhalten : Bool
  /-- Es wurde ein Eigentumsvorbehalt vereinbart (RS0020502). -/
  eigentumsvorbehalt : Bool
  deriving DecidableEq, Repr

/-- Das Eigentum nach der Übergabe. -/
inductive Eigentumsfolge where
  /-- „das Eigenthum derselben geht gleich auf den Käufer über“. -/
  | gleichAufKaeufer
  /-- Das Eigentum bleibt bis zur Zahlung beim Verkäufer (Eigentumsvorbehalt). -/
  | bleibtBisZahlungBeimVerkaeufer
  /-- Die Vorschrift trifft keine Aussage (nicht auf Borg übergeben). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1063: Wird die Sache ohne Erhalt des Kaufgeldes übergeben, so ist sie auf Borg verkauft. -/
def Borglage.aufBorg (b : Borglage) : Bool := b.uebergeben && !b.kaufgeldErhalten

/-- § 1063: Eigentum bei einem Borgkauf; mit einem Eigentumsvorbehalt (RS0020420) erst bei vollständiger Zahlung. -/
def eigentumsfolge (b : Borglage) : Eigentumsfolge :=
  if b.aufBorg then (if b.eigentumsvorbehalt then .bleibtBisZahlungBeimVerkaeufer else .gleichAufKaeufer) else .nichtErfasst

/-- **Befund (§ 1063):** Auf Borg verkauft ist genau, wenn übergeben und das Kaufgeld nicht erhalten wurde. -/
theorem borgkauf_gdw (b : Borglage) : b.aufBorg = true ↔ b.uebergeben = true ∧ b.kaufgeldErhalten = false := by
  simp [Borglage.aufBorg]

/-- **Befund (§ 1063):** Ohne Eigentumsvorbehalt geht das Eigentum gleich auf den Käufer über. -/
theorem eigentum_gleich : eigentumsfolge ⟨true, false, false⟩ = .gleichAufKaeufer := by
  decide

/-- **Befund (§ 1063, RS0020420):** Mit Eigentumsvorbehalt schiebt sich der Eigentumsübergang bis zur Zahlung auf. -/
theorem vorbehalt_schiebt_auf : eigentumsfolge ⟨true, false, true⟩ = .bleibtBisZahlungBeimVerkaeufer := by
  decide

/-- **Befund (§ 1063):** Ohne Übergabe oder bei bezahltem Kaufgeld trifft die Vorschrift keine Aussage. -/
theorem ohne_borg_nicht_erfasst (v : Bool) :
    eigentumsfolge ⟨false, false, v⟩ = .nichtErfasst ∧ eigentumsfolge ⟨true, true, v⟩ = .nichtErfasst := by
  cases v <;> decide

/-! ## Kosten (§ 1063a ABGB) -/

/-- Eine Kostenart bei der Erfüllung des Kaufs. -/
inductive Kostenart where
  /-- Die Übergabe der verkauften Ware. -/
  | uebergabe
  /-- Das Messen. -/
  | messen
  /-- Das Wägen. -/
  | waegen
  /-- Die Abnahme der Sache. -/
  | abnahme
  /-- Die Versendung der Sache; `anAnderenOrt`: an einen anderen Ort als den Erfüllungsort. -/
  | versendung (anAnderenOrt : Bool)
  deriving DecidableEq, Repr

/-- Wer die Kosten trägt. -/
inductive Kostentraeger where
  /-- Der Verkäufer. -/
  | verkaeufer
  /-- Der Käufer. -/
  | kaeufer
  /-- Die Vorschrift trifft keine Aussage. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1063a: Die Kosten der Übergabe (Messen, Wägen) fallen dem Verkäufer zur Last, die der Abnahme und der Versendung an einen anderen Ort als den Erfüllungsort dem Käufer. -/
def kostentraeger : Kostenart → Kostentraeger
  | .uebergabe => .verkaeufer
  | .messen => .verkaeufer
  | .waegen => .verkaeufer
  | .abnahme => .kaeufer
  | .versendung true => .kaeufer
  | .versendung false => .nichtGeregelt

/-- **Befund (§ 1063a):** Übergabe, Messen und Wägen tragen den Verkäufer. -/
theorem kosten_verkaeufer :
    kostentraeger .uebergabe = .verkaeufer ∧ kostentraeger .messen = .verkaeufer ∧ kostentraeger .waegen = .verkaeufer := by
  decide

/-- **Befund (§ 1063a):** Abnahme und Versendung an einen anderen Ort als den Erfüllungsort tragen den Käufer. -/
theorem kosten_kaeufer : kostentraeger .abnahme = .kaeufer ∧ kostentraeger (.versendung true) = .kaeufer := by
  decide

/-- **Befund (§ 1063a):** Die Versendung zum Erfüllungsort selbst regelt die Vorschrift nicht. -/
theorem versendung_zum_erfuellungsort_offen : kostentraeger (.versendung false) = .nichtGeregelt := by
  decide

/-! ## Vorbehaltene Bestimmung beim Kauf einer beweglichen Sache (§ 1063b ABGB) -/

/-- Ein Kauf mit vorbehaltener Bestimmung. Keine Voreinstellungen. -/
structure Bestimmungsvorbehalt where
  /-- Es wird eine bewegliche Sache gekauft. -/
  beweglicheSache : Bool
  /-- Dem Käufer ist die nähere Bestimmung der Form, des Maßes oder ähnlicher Verhältnisse vorbehalten. -/
  bestimmungVorbehalten : Bool
  deriving DecidableEq, Repr

/-- § 1063b Satz 1: Der Käufer ist verpflichtet, die vorbehaltene Bestimmung zu treffen. -/
def Bestimmungsvorbehalt.kaeuferVerpflichtet (b : Bestimmungsvorbehalt) : Bool := b.beweglicheSache && b.bestimmungVorbehalten

/-- **Befund (§ 1063b):** Verpflichtet ist der Käufer genau dann, wenn eine bewegliche Sache gekauft wurde und ihm die Bestimmung vorbehalten ist. -/
theorem pflicht_bestimmung_gdw (b : Bestimmungsvorbehalt) :
    b.kaeuferVerpflichtet = true ↔ b.beweglicheSache = true ∧ b.bestimmungVorbehalten = true := by
  simp [Bestimmungsvorbehalt.kaeuferVerpflichtet]

/-- § 1063b Satz 2: Im Übrigen gilt § 906 Abs 2 sinngemäß; der Käufer steht an der Stelle des Gläubigers der Wahl, der Verkäufer an der des Schuldners (siehe Annahmen). -/
def bestimmungNachWahlschuld (g : AustrianLawLean.ABGB.Wahlschuld.Glaeubigerwahl) : AustrianLawLean.ABGB.Wahlschuld.Massgebend :=
  g.massgebendeWahl

/-- **Befund (§ 1063b Satz 2):** Trifft der Käufer in Verzug keine andere Bestimmung, ist die des Verkäufers maßgebend. -/
theorem bestimmung_schuldnerwahl (f : Nat) :
    bestimmungNachWahlschuld ⟨true, true, true, true, f, none⟩ = .schuldnerWahl := by
  simp [bestimmungNachWahlschuld, AustrianLawLean.ABGB.Wahlschuld.Glaeubigerwahl.massgebendeWahl]

/-- **Befund (§ 1063b Satz 2):** Die Grenze liegt beim Fristende: Wahl am letzten Tag zählt, einen Tag danach nicht mehr; ohne Verständigung bleibt es offen. -/
theorem bestimmung_wie_wahlschuld :
    bestimmungNachWahlschuld ⟨true, true, true, true, 10, some 10⟩ = .glaeubigerWahl ∧
    bestimmungNachWahlschuld ⟨true, true, true, true, 10, some 11⟩ = .schuldnerWahl ∧
    bestimmungNachWahlschuld ⟨true, true, true, false, 10, none⟩ = .nochOffen := by
  decide

/-! ## Gefahr und Nutzungen (§ 1064 ABGB) -/

/-- § 1064: Für Gefahr und Nutzungen einer gekauften, aber noch nicht übergebenen Sache gelten die Vorschriften des Tausches (§§ 1048 bis 1051). -/
def folgeKauf := AustrianLawLean.ABGB.Tausch.folge

/-- **Befund (§ 1064):** Das Kaufrecht verweist wörtlich auf die Folgen des Tauschs: Bei zufälliger Verschlimmerung unter der Hälfte trägt der Besitzer (Verkäufer). -/
theorem folge_wie_tausch (ls : AustrianLawLean.ABGB.Tausch.LesartStichtag) (st z : Nat)
    (hz : AustrianLawLean.ABGB.Tausch.inZwischenzeit ls st z = true) :
    folgeKauf ls .ueberDieHaelfte (some st) z ⟨false, false, 1000, 700⟩ = .besitzerTraegt := by
  simp [folgeKauf, AustrianLawLean.ABGB.Tausch.folge, hz, AustrianLawLean.ABGB.Tausch.Ereignis.hoeherAlsGrenze,
    AustrianLawLean.ABGB.Tausch.Ereignis.verlust]

/-- § 1064 mit § 1051: Der Stichtag für Gefahr und Nutzungen des Kaufs ist der des Tausches. -/
def stichtagKauf := AustrianLawLean.ABGB.Tausch.stichtag

/-- § 1064 mit § 1049 (RS0019859): Der Kaufpreis wird bei zufälliger Verschlechterung wie die Gegenleistung beim Tausch gemindert. -/
def kaufpreisMinderung := AustrianLawLean.ABGB.Tausch.gegenleistung

/-- **Befund (§ 1064 mit § 1051, RS0025258):** Ohne bedungene Zeit und ohne anderen Stichtag geht die Gefahr mit der Übergabe über, auch bei Eigentumsvorbehalt; ein anderer
    Stichtag der Parteien geht vor, ein Versehen lässt die Frage offen. -/
theorem stichtag_uebergabe (u t : Nat) :
    stichtagKauf none u false none = .uebergabe u ∧ stichtagKauf none u false (some t) = .vereinbart t ∧
    stichtagKauf none u true none = .nichtGeregelt := by
  simp [stichtagKauf, AustrianLawLean.ABGB.Tausch.stichtag]

/-- **Befund (§ 1064, RS0019859):** Wird die Sache vor der Übergabe auf 300 von 600 verschlechtert (unter der Hälfte nicht erreicht), mindert sich der Kaufpreis
    verhältnismäßig: 1000 auf 500; unverändert bleibt der Preis ohne Verschlechterung. -/
theorem minderung_wie_tausch :
    kaufpreisMinderung 1000 600 300 = 500 ∧ kaufpreisMinderung 1000 600 600 = 1000 := by
  decide

/-! ## Kauf einer gehofften Sache (§ 1065 ABGB) -/

/-- Eine gekaufte Sache. Keine Voreinstellungen. -/
structure KaufSache where
  /-- Die Sache ist bei Abschluss bereits vorhanden. -/
  vorhandenBeiAbschluss : Bool
  /-- Die Sache soll erst in Zukunft entstehen (steht noch zu erwarten). -/
  entstehtErstInZukunft : Bool
  deriving DecidableEq, Repr

/-- Welche Regeln gelten. -/
inductive Regelwerk where
  /-- Die Anordnungen über gewagte Geschäfte. -/
  | gewagteGeschaefte
  /-- Das gewöhnliche Kaufrecht. -/
  | gewoehnlichesKaufrecht
  deriving DecidableEq, Repr

/-- § 1065: Sachen, die noch zu erwarten stehen (bei Abschluss nicht vorhanden, erst in Zukunft entstehend; RS0024837). -/
def KaufSache.gehofft (k : KaufSache) : Bool := !k.vorhandenBeiAbschluss && k.entstehtErstInZukunft

/-- § 1065: Regeln über gewagte Geschäfte für gehoffte Sachen, sonst das gewöhnliche Kaufrecht. -/
def regelwerk (k : KaufSache) : Regelwerk := if k.gehofft then .gewagteGeschaefte else .gewoehnlichesKaufrecht

/-- **Befund (§ 1065, RS0024837):** Gehofft ist genau, was bei Abschluss nicht vorhanden ist und erst entstehen soll; ein vorhandenes Grundstück, mit dessen Erwerb der
    Verkäufer rechnet, ist es nicht. -/
theorem gehofft_gdw (v e : Bool) :
    regelwerk ⟨v, e⟩ = .gewagteGeschaefte ↔ v = false ∧ e = true := by
  cases v <;> cases e <;> simp [regelwerk, KaufSache.gehofft]

/-! ## Allgemeine Vorschrift (§ 1066 ABGB) -/

/-- Woher die Regel kommt. -/
inductive Regelquelle where
  /-- Die ausdrückliche Entscheidung des Kaufrechts. -/
  | kaufrecht
  /-- Die Hauptstücke über Verträge überhaupt und über den Tausch. -/
  | vertraegeUndTausch
  deriving DecidableEq, Repr

/-- § 1066: Was das Kaufrecht ausdrücklich entscheidet, gilt; sonst Verträge überhaupt und Tausch. -/
def quelle (ausdruecklichEntschieden : Bool) : Regelquelle :=
  if ausdruecklichEntschieden then .kaufrecht else .vertraegeUndTausch

/-- **Befund (§ 1066):** Subsidiär gelten Verträge überhaupt und Tausch genau dann, wenn das Kaufrecht nicht ausdrücklich entscheidet. -/
theorem ergaenzung_gdw (b : Bool) : quelle b = .vertraegeUndTausch ↔ b = false := by
  cases b <;> simp [quelle]

/-! ## Besondere Arten und Nebenverträge (§ 1067 ABGB) -/

/-- Die besonderen Arten oder Nebenverträge eines Kaufvertrages. -/
inductive Nebenvertrag where
  /-- Vorbehalt des Wiederkaufes. -/
  | wiederkauf
  /-- Vorbehalt des Rückverkaufes. -/
  | rueckverkauf
  /-- Vorbehalt des Vorkaufes. -/
  | vorkauf
  /-- Verkauf auf die Probe. -/
  | aufProbe
  /-- Verkauf mit Vorbehalt eines bessern Käufers. -/
  | besserKaeufer
  /-- Verkaufsauftrag. -/
  | verkaufsauftrag
  deriving DecidableEq, Repr

/-- § 1067: Die Aufzählung. -/
def alleNebenvertraege : List Nebenvertrag :=
  [.wiederkauf, .rueckverkauf, .vorkauf, .aufProbe, .besserKaeufer, .verkaufsauftrag]

/-- **Befund (§ 1067):** Es sind sechs. -/
theorem sechs_nebenvertraege : alleNebenvertraege.length = 6 ∧ alleNebenvertraege.Nodup := by
  decide

/-- **Befund (§ 1067):** Jede Art ist aufgezählt. -/
theorem nebenvertrag_aufgezaehlt (n : Nebenvertrag) : n ∈ alleNebenvertraege := by
  cases n <;> simp [alleNebenvertraege]

/-- Beispiele (alle Ausgänge) zu §§ 1063 und 1066. -/
theorem kauf_beispiele :
    eigentumsfolge ⟨true, false, false⟩ = .gleichAufKaeufer ∧
    eigentumsfolge ⟨true, false, true⟩ = .bleibtBisZahlungBeimVerkaeufer ∧
    eigentumsfolge ⟨true, true, false⟩ = .nichtErfasst ∧
    quelle true = .kaufrecht ∧ quelle false = .vertraegeUndTausch ∧
    regelwerk ⟨false, true⟩ = .gewagteGeschaefte ∧ regelwerk ⟨true, true⟩ = .gewoehnlichesKaufrecht := by
  decide

end AustrianLawLean.ABGB.KaufPflichten
