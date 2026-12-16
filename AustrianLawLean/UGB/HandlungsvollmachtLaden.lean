import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.ProkuraUmfangWiderruf

/-!
# Handlungsvollmacht und Ladenvollmacht (§§ 54 bis 58 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 54 (`NOR40069816`), § 55 (`NOR40069817`), § 56 (`NOR40069818`), § 57 (`NOR40069819`), § 58 (`NOR40069820`).

Die Handlungsvollmacht ist die Vollmacht ohne Prokura zum Betrieb eines Unternehmens, zu einer Art von Geschäften oder zu einzelnen Geschäften. § 54 gibt ihr den Umfang des Gewöhnlichen und nimmt vier Geschäftsarten aus, § 55 schützt Dritte vor sonstigen Beschränkungen, § 56 macht Ladenangestellte zu Ermächtigten für Verkäufe und Empfangnahmen, § 57 regelt die Zeichnung, § 58 Widerruf, Übertragung und Tod des Unternehmers. Das Gegenstück, die Prokura, steht im Modul `ProkuraUmfangWiderruf`; dessen Zeichnung wird hier mit der des Handlungsbevollmächtigten verglichen.

Zitate:
* **§ 54 UGB:**
  * § 54 Abs 1 Satz 1: „Ist jemand ohne Erteilung der Prokura zum Betrieb eines Unternehmens oder zur Vornahme einer bestimmten zu einem Unternehmen gehörigen Art von Geschäften oder zur Vornahme einzelner zu einem Unternehmen gehöriger Geschäfte ermächtigt, so erstreckt sich die Vollmacht (Handlungsvollmacht) auf alle Geschäfte und Rechtshandlungen, die der Betrieb eines derartigen Unternehmens oder die Vornahme derartiger Geschäfte gewöhnlich mit sich bringt; dies umfasst auch den Abschluss von Schiedsvereinbarungen.“
  * § 54 Abs 1 Satz 2: „Für solche Geschäfte und Rechtshandlungen bedarf es keiner besonderen Vollmacht nach § 1008 ABGB.“
  * § 54 Abs 2: „Zur Veräußerung oder Belastung von Grundstücken, zur Eingehung von Wechselverbindlichkeiten, zur Aufnahme von Darlehen und zur Prozessführung ist der Handlungsbevollmächtigte nur ermächtigt, wenn ihm eine solche Befugnis besonders erteilt ist.“
* **§ 55 UGB:**
  * § 55: „Sonstige Beschränkungen der Handlungsvollmacht braucht ein Dritter nur dann gegen sich gelten zu lassen, wenn er sie kannte oder kennen musste.“
* **§ 56 UGB:**
  * § 56: „Wer in einem Laden oder in einem offenen Warenlager angestellt ist, gilt als ermächtigt zu Verkäufen und Empfangnahmen, die in einem derartigen Laden oder Warenlager gewöhnlich geschehen.“
* **§ 57 UGB:**
  * § 57: „Der Handlungsbevollmächtigte hat sich bei der Zeichnung jedes eine Prokura andeutenden Zusatzes zu enthalten; er hat mit einem das Vollmachtsverhältnis ausdrückenden Zusatze zu zeichnen.“
* **§ 58 UGB:**
  * § 58 Abs 1: „Die Handlungsvollmacht ist unbeschadet des Anspruchs auf die vertragsmäßige Vergütung jederzeit widerruflich, sofern sich aus dem ihrer Erteilung zugrunde liegenden Rechtsverhältnis nicht das Gegenteil ergibt.“
  * § 58 Abs 2: „Die Handlungsvollmacht ist nur mit Zustimmung des Unternehmers auf einen anderen übertragbar.“
  * § 58 Abs 3: „Die Handlungsvollmacht erlischt im Zweifel nicht durch den Tod des Unternehmers.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 54 (9 Treffer), § 55 (0), § 56 (1), § 57 (0), § 58 (0). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (nur die gelesenen Teile, jeweils ein oder mehrere ganze Sätze):
* **OGH RS0019707** (`ECLI:AT:OGH0002:1974:RS0019707`, 3Ob55/74 u. a.), zu § 54 Abs 1 Satz 1: »Der Bevollmächtigte ist zu allen Handlungen ermächtigt, welche nach dem Geschäftsgebrauch oder nach den Umständen des Falles in den Bereich des aufgetragenen Geschäftes gehören oder anders ausgedrückt, welche die Vornahme eines derartigen Geschäftes gewöhnlich mit sich bringt, wobei das "gewöhnliche" nicht zu eng aufgefasst werden darf.« Das ist der Maßstab für die Wertung `gewoehnlich` (`HandlungsvollmachtLaden.ermaechtigung`).
* **OGH RS0061457** (`ECLI:AT:OGH0002:1988:RS0061457`, 7Ob694/87 u. a.), zu § 54 Abs 1 Satz 1: »Die Frage der Ungewöhnlichkeit eines Geschäftes ist nach den örtlichen, zeitlichen und branchenmäßigen Anschauungen zu beurteilen.« Bestätigt, dass die Wertung eine Einzelfallfrage ist; das Modell entscheidet sie nicht.
* **OGH RS0019636** (`ECLI:AT:OGH0002:1991:RS0019636`, 1Ob618/91 u. a.), zu § 54 UGB: »Beim Umfang der Handelsvollmacht kommt es in erster Linie auf die Branchenüblichkeit an, deren Ausmittlung (allenfalls durch ein Sachverständigengutachten) Tatfrage ist.« Die Eingabe `gewoehnlich` ist daher eine Tatsachenfeststellung des Gerichts, keine Rechtsfrage.
* **OGH RS0126309** (`ECLI:AT:OGH0002:2010:RS0126309`, 2Ob238/09b; 2010-09-15), zu § 54 Abs 1 Satz 1: »Wird zwischen zwei Gesellschaften vereinbart, dass wechselseitig keine Forderungen mehr zustehen sollen, so ist eine Vereinbarung dieses Inhalts im Zweifel zu den maßgeblichen« Rechtshandlungen zu zählen (Schluss des Satzes hier nicht wörtlich wiedergegeben). Ein Beispiel für „gewöhnlich“; nicht eigens modelliert.
* **OGH RS0019376** (`ECLI:AT:OGH0002:1979:RS0019376`, 5Ob26/79; 5Ob153/10a; 5Ob181/11w; 2011-10-07), zu § 1008 ABGB: »Lautet die Vollmacht nicht auf das bestimmte Geschäft, so muss sie neben dem Erfordernis, dass sie nicht älter als drei Jahre sein darf, mit Rücksicht auf die Bestimmungen des § 1008 ABGB vom Vollmachtgeber bei der Veräußerung von Liegenschaften auf diese Gattung der Geschäfte ausdrücklich ausgestellt sein.« Betrifft die Vollmacht nach ABGB und die grundbuchsrechtliche Form; für die Handlungsvollmacht trifft § 54 Abs 2 Satz 1 dieselbe Aussage für die Veräußerung und Belastung von Grundstücken (besondere Erteilung). Das Modell übernimmt die Form- und Dreijahresfrage nicht.
* **OGH RS0019346** (`ECLI:AT:OGH0002:1962:RS0019346`, 4Ob134/62; 2018-01-17), zu § 577 Abs 3 ZPO: »Wenn sich ein Vertragsteil bei Abschluß eines Schiedsvertrages vertreten läßt, gilt das in § 577 Abs 3 ZPO verankerte Erfordernis der Schriftlichkeit des Schiedsvertrages auch für die Vollmacht (SZ 10/303).« Der Rechtssatz fragt nach der Form der Vollmacht für einen Schiedsvertrag; der Satzteil „dies umfasst auch den Abschluss von Schiedsvereinbarungen“ in § 54 Abs 1 Satz 1 spricht vom Umfang. Wie beides zusammenwirkt, ist nicht abgefragt (siehe Spannungen).
* **OGH RS0126257** (`ECLI:AT:OGH0002:2010:RS0126257`, 2Ob43/10b; 2010-08-24), zu § 56: »§ 56 UGB ist nur ein Spezialfall des § 54 UGB.« Das Modell zeigt es für Verkäufe (`HandlungsvollmachtLaden.laden_spezialfall_von_p54`).
* **Gelesen und als nicht einschlägig gestrichen:** RS0126307 (faktischer Geschäftsführer einer GmbH, vollmachtsrechtliche Grundsätze), RS0125508 (grundbuchsrechtliche Legitimation einer Vollmacht, § 31 GBG), RS0059587 (Vollmachtsumfang nach § 26 GenG, deckt sich „im wesentlichen“ mit § 54 Abs 1 HGB: eine Analogie auf das Genossenschaftsrecht).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 54 Abs 1 Satz 1: „gewöhnlich“ ist ein unbestimmter Rechtsbegriff, der nach Ort, Zeit und Branche zu beurteilen ist (RS0061457, RS0019636); das Modell führt ihn als `Wertung` mit `Wertung.offen` als Ausgang.
* § 54 Abs 1: Der Text sagt, wozu die Vollmacht sich erstreckt, nicht, dass ungewöhnliche Geschäfte ausgeschlossen sind; das Modell gibt dort `Ermaechtigung.nichtGeregelt`, nicht `Ermaechtigung.nichtErmaechtigt` (`HandlungsvollmachtLaden.handlungsvollmacht_ermaechtigung_beispiele`). Für die vier Geschäftsarten des Abs 2 sagt der Text „nur ermächtigt, wenn“; fehlt die besondere Erteilung, gibt das Modell `Ermaechtigung.nichtErmaechtigt`, ist sie erteilt, `Ermaechtigung.offen`.
* § 54 Abs 1 Satz 1 zweiter Halbsatz: Der Abschluss von Schiedsvereinbarungen folgt im Modell dem Hauptgeschäft (die Wertung „gewöhnlich“ bezieht sich auf das Geschäft, zu dem die Schiedsvereinbarung gehört). Ob zusätzlich die Form des § 577 Abs 3 ZPO für die Vollmacht gilt (RS0019346, Entscheidungen zu einer Zeit, in der der Satzteil nach dem Text noch nicht galt), sagt § 54 nicht; nicht modelliert und nicht abgefragt, ob der Satzteil die Rechtsprechung ändert.
* § 54 Abs 2: „nur … wenn ihm eine solche Befugnis besonders erteilt ist“ nennt eine notwendige Bedingung und sagt nicht, dass sie genügt; das Modell gibt bei besonderer Erteilung `Ermaechtigung.offen` (kein Umkehrschluss, wie `ProkuraErteilungUmfang.ermaechtigt` zu § 49 Abs 2). Zu § 49 Abs 2 und § 54 Abs 2 sagt das Modell nichts zum Verhältnis zwischen der Handlungsvollmacht und der Prokura.
* § 55: „Sonstige Beschränkungen“ sind die, die weder die Geschäfte nach Abs 2 noch den gewöhnlichen Umfang betreffen; das Modell prüft nur das Kennen und das Kennenmüssen, nicht, ob die Beschränkung „sonstig“ ist. „Kennen musste“ ist eine Wertung (Fahrlässigkeit). Kennen oder Kennenmüssen ist eine notwendige Bedingung (Text: „nur dann“); sind sie gegeben, ist das Ergebnis `Wertung.offen`, fehlen sie, `Wertung.nein`.
* § 56: Die Vorschrift enthält eine Fiktion („gilt als ermächtigt“) für Verkäufe und Empfangnahmen, die im Laden oder offenen Warenlager „gewöhnlich geschehen“. Für andere Geschäfte, andere Angestellte oder andere Orte sagt sie nichts (`Ermaechtigung.nichtGeregelt`); § 54 kann dort gelten.
* § 57: Der Text verbietet jeden Prokurazusatz und verlangt einen Zusatz, der das Vollmachtsverhältnis ausdrückt; eine Aussage zu Firma und Name der Zeichnung enthält er nicht. Das Modell prüft nur die Zusätze.
* § 58 Abs 1: „sofern sich aus dem … Rechtsverhältnis nicht das Gegenteil ergibt“ ist Auslegung des Grundverhältnisses; die Eingabe ist eine `Wertung`.
* § 58 Abs 2: „nur mit Zustimmung … übertragbar“ nennt die notwendige Bedingung und sagt nicht, dass die Zustimmung genügt; das Modell gibt ohne Zustimmung `Wertung.nein` und mit Zustimmung `Wertung.offen`.
* § 58 Abs 3: „im Zweifel“: Das Modell gibt „erlischt nicht“ (`Wertung.nein`), solange nicht feststeht, dass das Erlöschen vereinbart ist. Das ist eine Zweifelsregel statt eines offenen Ausgangs: Bei offener Lage gibt das Modell `Wertung.nein`, bei feststehender Vereinbarung `Wertung.ja`; die Funktion ist deshalb nicht verfeinerbar im Sinn der offenen Ergebnistypen, was der Text („im Zweifel“) deckt.

## Befunde

* **Umfang der Handlungsvollmacht: gewöhnlich, vier Ausnahmen mit besonderer Erteilung, Schiedsvereinbarungen, Entfall der Vollmacht nach § 1008 ABGB (`HandlungsvollmachtLaden.handlungsvollmacht_ermaechtigung_beispiele`, `HandlungsvollmachtLaden.schiedsvereinbarung_folgt_hauptgeschaeft`, `HandlungsvollmachtLaden.p1008_beispiele`).**
* **Sonstige Beschränkungen gegen Dritte nur bei Kennen oder Kennenmüssen (`HandlungsvollmachtLaden.handlungsvollmacht_beschraenkung_beispiele`).**
* **Ladenvollmacht als Spezialfall der Handlungsvollmacht (`HandlungsvollmachtLaden.laden_beispiele`, `HandlungsvollmachtLaden.laden_spezialfall_von_p54`).**
* **Zeichnung ohne Prokurazusatz, mit Vollmachtszusatz (`HandlungsvollmachtLaden.handlungsvollmacht_zeichnung_beispiele`).**
* **Widerruf, Übertragung und Tod des Unternehmers (`HandlungsvollmachtLaden.handlungsvollmacht_widerruf_beispiele`, `HandlungsvollmachtLaden.handlungsvollmacht_uebertragung_beispiele`, `HandlungsvollmachtLaden.handlungsvollmacht_tod_beispiele`).**

**Annahmen:** (1) „Gewöhnlich“ und „kennen musste“ sind Eingaben als `Wertung`; das Modell entscheidet sie nicht. (2) Ob eine Person „angestellt“ ist und ob es ein Laden oder offenes Warenlager ist, ist feststehende Eingabe. (3) Besondere Erteilung nach Abs 2 ist notwendig, nicht hinreichend (Ergebnis `Ermaechtigung.offen`). (4) Beträge sind Cent.

## Mutationstest

Geprüft am 16. Dezember 2026 mit `tools/mutiere.py`: 30 Mutanten, 27 gültig, 26 getötet, 1 überlebt, 3 ungültig. Der Überlebende vertauscht die Argumente von `Wertung.oder` in `beschraenkungGiltGegenDritten` und ist gleichwertig (kommutativ). Für `widerruf` gab es keinen gültigen Werkzeug-Mutanten; Handmutant (`Wertung.nicht` entfernt) wird von `handlungsvollmacht_widerruf_beispiele` getötet. Satz ohne Werkzeug-Mutanten: `schiedsvereinbarung_folgt_hauptgeschaeft` (allgemeine Aussage, durch die Beispiele der Ermächtigung mitgeprüft). Ungültige Mutanten übersetzen nicht und zählen nicht.

## Nicht modelliert

* Keine: Alle Absätze und Sätze der §§ 54 bis 58 sind einer Definition zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54 bis 58 UGB (Handlungsvollmacht: Umfang mit Wertung „gewöhnlich“, vier Ausnahmen, sonstige Beschränkungen, Ladenvollmacht, Zeichnung, Widerruf), OGH RS0019707, RS0126257 | `handlungsvollmacht_ermaechtigung_beispiele`, `schiedsvereinbarung_folgt_hauptgeschaeft`, `laden_spezialfall_von_p54`, `handlungsvollmacht_beschraenkung_beispiele`

namespace AustrianLawLean.UGB.HandlungsvollmachtLaden

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.ProkuraUmfangWiderruf (Zeichnung)

/-! ## § 54: Umfang -/

/-- Die Geschäftsarten, die § 54 Abs 2 nennt, die Schiedsvereinbarung nach Abs 1 Satz 1 und alle übrigen Geschäfte und Rechtshandlungen. -/
inductive Geschaeftsart where
  /-- Veräußerung von Grundstücken (Abs 2). -/
  | grundstuecksveraeusserung
  /-- Belastung von Grundstücken (Abs 2). -/
  | grundstuecksbelastung
  /-- Eingehung von Wechselverbindlichkeiten (Abs 2). -/
  | wechselverbindlichkeit
  /-- Aufnahme von Darlehen (Abs 2). -/
  | darlehensaufnahme
  /-- Prozessführung (Abs 2). -/
  | prozessfuehrung
  /-- Abschluss einer Schiedsvereinbarung (Abs 1 Satz 1, zweiter Halbsatz). -/
  | schiedsvereinbarung
  /-- Ein anderes Geschäft oder eine andere Rechtshandlung. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ob eine Ermächtigung besteht. -/
inductive Ermaechtigung where
  /-- Der Handlungsbevollmächtigte ist ermächtigt. -/
  | ermaechtigt
  /-- Der Handlungsbevollmächtigte ist nicht ermächtigt. -/
  | nichtErmaechtigt
  /-- Das hängt von einer offenen Wertung ab. -/
  | offen
  /-- Die Vorschrift sagt dazu nichts; es gilt die erteilte Vollmacht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Abs 2: Die vier Geschäftsarten (Grundstücksveräußerung und -belastung, Wechselverbindlichkeiten, Darlehen, Prozessführung), zu denen der
    Handlungsbevollmächtigte nur ermächtigt ist, wenn ihm die Befugnis besonders erteilt ist.
    @key p54/abs2 -/
def Geschaeftsart.brauchtBesondereErteilung : Geschaeftsart → Bool
  | .grundstuecksveraeusserung | .grundstuecksbelastung | .wechselverbindlichkeit | .darlehensaufnahme | .prozessfuehrung => true
  | .schiedsvereinbarung | .sonstiges => false

/-- § 54 Abs 1 Satz 1 und Abs 2: Die Handlungsvollmacht erstreckt sich auf alle Geschäfte und Rechtshandlungen, die der Betrieb eines solchen Unternehmens oder
    die Vornahme solcher Geschäfte gewöhnlich mit sich bringt (`gewoehnlich`: Wertung), auch auf den Abschluss von Schiedsvereinbarungen (sie folgen dem
    Hauptgeschäft); zu den Geschäften des Abs 2 ist der Handlungsbevollmächtigte nur ermächtigt, wenn ihm die Befugnis besonders erteilt ist (notwendige Bedingung: ohne besondere Erteilung `nichtErmaechtigt`, mit ihr `offen`). Ein
    ungewöhnliches Geschäft außerhalb des Abs 2 regelt § 54 nicht (`nichtGeregelt`).
    @key p54/abs1/satz1, p54/abs2 -/
def ermaechtigung (art : Geschaeftsart) (besondersErteilt : Bool) (gewoehnlich : Wertung) : Ermaechtigung :=
  if art.brauchtBesondereErteilung then
    (if besondersErteilt then .offen else .nichtErmaechtigt)
  else
    match gewoehnlich with
    | .ja => .ermaechtigt
    | .nein => .nichtGeregelt
    | .offen => .offen

theorem handlungsvollmacht_ermaechtigung_beispiele :
    -- gewöhnliches Geschäft: ermächtigt; ungewöhnlich: nicht geregelt; offen: offen
    ermaechtigung .sonstiges false .ja = .ermaechtigt ∧
    ermaechtigung .sonstiges false .nein = .nichtGeregelt ∧
    ermaechtigung .sonstiges false .offen = .offen ∧
    -- Abs 2: ohne besondere Erteilung nicht ermächtigt, gleich wie gewöhnlich es ist; mit besonderer Erteilung offen (notwendige Bedingung erfüllt)
    ermaechtigung .grundstuecksveraeusserung false .ja = .nichtErmaechtigt ∧
    ermaechtigung .grundstuecksveraeusserung true .nein = .offen ∧
    ermaechtigung .grundstuecksbelastung false .offen = .nichtErmaechtigt ∧
    ermaechtigung .wechselverbindlichkeit false .ja = .nichtErmaechtigt ∧
    ermaechtigung .darlehensaufnahme false .ja = .nichtErmaechtigt ∧
    ermaechtigung .prozessfuehrung false .ja = .nichtErmaechtigt ∧
    ermaechtigung .prozessfuehrung true .offen = .offen := by
  decide

/-- Der Abschluss einer Schiedsvereinbarung folgt dem Hauptgeschäft: dieselbe Ermächtigung wie bei einem sonstigen Geschäft. -/
theorem schiedsvereinbarung_folgt_hauptgeschaeft (b : Bool) (w : Wertung) :
    ermaechtigung .schiedsvereinbarung b w = ermaechtigung .sonstiges b w := by
  cases w <;> rfl

/-- § 54 Abs 1 Satz 2: Für Geschäfte und Rechtshandlungen im Umfang des Satzes 1 bedarf es keiner besonderen Vollmacht nach § 1008 ABGB. Das Ergebnis ist
    `ja`, wenn das Geschäft gewöhnlich ist und nicht zu Abs 2 gehört; sonst steht nichts fest (`offen`), denn für andere Geschäfte sagt Satz 2 nichts (die
    Frage bleibt bei § 1008 ABGB).
    @key p54/abs1/satz2 -/
def ersetztVollmachtNachP1008 (art : Geschaeftsart) (gewoehnlich : Wertung) : Wertung :=
  if art.brauchtBesondereErteilung then .offen
  else
    match gewoehnlich with
    | .ja => .ja
    | _ => .offen

theorem p1008_beispiele :
    ersetztVollmachtNachP1008 .sonstiges .ja = .ja ∧
    ersetztVollmachtNachP1008 .sonstiges .nein = .offen ∧
    ersetztVollmachtNachP1008 .sonstiges .offen = .offen ∧
    ersetztVollmachtNachP1008 .schiedsvereinbarung .ja = .ja ∧
    ersetztVollmachtNachP1008 .grundstuecksveraeusserung .ja = .offen ∧
    ersetztVollmachtNachP1008 .prozessfuehrung .ja = .offen := by
  decide

/-! ## § 55: Sonstige Beschränkungen -/

/-- § 55: Sonstige Beschränkungen der Handlungsvollmacht braucht ein Dritter nur gegen sich gelten zu lassen, wenn er sie kannte (`kannte`) oder kennen musste
    (`kennenMusste`: Wertung der Fahrlässigkeit). Das Kennen oder Kennenmüssen ist eine notwendige Bedingung; ob die Beschränkung dann gilt, sagt § 55 nicht (Wirksamkeit nach § 54 Abs 1 und § 1008 ABGB
    bleibt): fehlen beide, `nein`, sonst `offen`.
    @key p55/t1 -/
def beschraenkungGiltGegenDritten (kannte : Bool) (kennenMusste : Wertung) : Wertung :=
  match Wertung.oder (Wertung.ofBool kannte) kennenMusste with
  | .nein => .nein
  | _ => .offen

theorem handlungsvollmacht_beschraenkung_beispiele :
    beschraenkungGiltGegenDritten true .nein = .offen ∧
    beschraenkungGiltGegenDritten false .ja = .offen ∧
    beschraenkungGiltGegenDritten false .nein = .nein ∧
    beschraenkungGiltGegenDritten false .offen = .offen := by
  decide

/-! ## § 56: Ladenvollmacht -/

/-- Verkäufe und Empfangnahmen sind die Geschäfte des § 56; alles andere ist ein sonstiges Geschäft. -/
inductive Ladengeschaeft where
  /-- Ein Verkauf. -/
  | verkauf
  /-- Eine Empfangnahme (etwa von Zahlungen oder Waren). -/
  | empfangnahme
  /-- Ein anderes Geschäft. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 56: Wer in einem Laden oder in einem offenen Warenlager angestellt ist, gilt als ermächtigt zu Verkäufen und Empfangnahmen, die in einem derartigen
    Laden oder Warenlager gewöhnlich geschehen (`gewoehnlichImLaden`: Wertung). Für andere Angestellte und andere Geschäfte sagt § 56 nichts.
    @key p56/t1 -/
def ladenermaechtigung (angestelltImLadenOderOffenemWarenlager : Bool) (geschaeft : Ladengeschaeft) (gewoehnlichImLaden : Wertung) :
    Ermaechtigung :=
  if !angestelltImLadenOderOffenemWarenlager then .nichtGeregelt
  else
    match geschaeft with
    | .sonstiges => .nichtGeregelt
    | .verkauf | .empfangnahme =>
      match gewoehnlichImLaden with
      | .ja => .ermaechtigt
      | .nein => .nichtGeregelt
      | .offen => .offen

theorem laden_beispiele :
    ladenermaechtigung true .verkauf .ja = .ermaechtigt ∧
    ladenermaechtigung true .empfangnahme .ja = .ermaechtigt ∧
    ladenermaechtigung true .verkauf .nein = .nichtGeregelt ∧
    ladenermaechtigung true .verkauf .offen = .offen ∧
    ladenermaechtigung true .sonstiges .ja = .nichtGeregelt ∧
    ladenermaechtigung false .verkauf .ja = .nichtGeregelt := by
  decide

/-- **Spezialfall (RS0126257):** Für Verkäufe und Empfangnahmen im Laden liefert § 56 bei jedem Ergebnis der Wertung dasselbe wie die allgemeine Regel des
    § 54 Abs 1 für ein sonstiges Geschäft; § 56 ist nur ein Spezialfall des § 54. -/
theorem laden_spezialfall_von_p54 (g : Ladengeschaeft) (h : g ≠ .sonstiges) (w : Wertung) :
    ladenermaechtigung true g w = ermaechtigung .sonstiges false w := by
  cases g <;> cases w <;> simp_all [ladenermaechtigung, ermaechtigung, Geschaeftsart.brauchtBesondereErteilung]

/-! ## § 57: Zeichnung -/

/-- § 57: Der Handlungsbevollmächtigte hat sich bei der Zeichnung jedes eine Prokura andeutenden Zusatzes zu enthalten und mit einem das Vollmachtsverhältnis
    ausdrückenden Zusatz zu zeichnen. Das Ergebnis sagt nur, ob die Zeichnung der Vorschrift entspricht; eine Rechtsfolge nennt § 57 nicht.
    @key p57/t1 -/
def zeichnungEntsprichtP57 (z : Zeichnung) : Bool := !z.prokuraZusatz && z.vollmachtsZusatz

theorem handlungsvollmacht_zeichnung_beispiele :
    zeichnungEntsprichtP57 ⟨true, true, false, true⟩ = true ∧
    -- ein Prokurazusatz verfehlt die Vorschrift, auch mit Vollmachtszusatz
    zeichnungEntsprichtP57 ⟨true, true, true, true⟩ = false ∧
    -- ohne Zusatz fehlt der Vollmachtszusatz
    zeichnungEntsprichtP57 ⟨true, true, false, false⟩ = false ∧
    zeichnungEntsprichtP57 ⟨true, true, true, false⟩ = false := by
  decide

/-! ## § 58: Widerruf, Übertragung, Tod -/

/-- Die Folge eines Widerrufs der Handlungsvollmacht: ob sie endet (Wertung) und der Vergütungsanspruch in Cent. -/
structure Widerrufsfolge where
  /-- Ob die Handlungsvollmacht durch den Widerruf endet. -/
  vollmachtEndet : Wertung
  /-- Der Anspruch auf die vertragsmäßige Vergütung (Cent). -/
  verguetungsanspruch : Nat
  deriving DecidableEq, Repr

/-- § 58 Abs 1: Die Handlungsvollmacht ist unbeschadet des Anspruchs auf die vertragsmäßige Vergütung jederzeit widerruflich, sofern sich aus dem Rechtsverhältnis
    der Erteilung nicht das Gegenteil ergibt (`gegenteilAusGrundverhaeltnis`: Wertung der Auslegung). Anders als bei der Prokura (§ 52 Abs 1) kann das Grundverhältnis
    den Widerruf ausschließen.
    @key p58/abs1 -/
def widerruf (gegenteilAusGrundverhaeltnis : Wertung) (vertraglicheVerguetung : Nat) : Widerrufsfolge :=
  { vollmachtEndet := Wertung.nicht gegenteilAusGrundverhaeltnis, verguetungsanspruch := vertraglicheVerguetung }

theorem handlungsvollmacht_widerruf_beispiele :
    widerruf .nein 700 = ⟨.ja, 700⟩ ∧ widerruf .ja 700 = ⟨.nein, 700⟩ ∧ widerruf .offen 0 = ⟨.offen, 0⟩ := by
  decide

/-- § 58 Abs 2: Die Handlungsvollmacht ist nur mit Zustimmung des Unternehmers auf einen anderen übertragbar: ohne Zustimmung `nein`, mit Zustimmung
    (die Zustimmung ist notwendig; ob sie genügt, sagt der Text nicht, daher `offen`).
    @key p58/abs2 -/
def uebertragbar (zustimmungDesUnternehmers : Bool) : Wertung := if zustimmungDesUnternehmers then .offen else .nein

theorem handlungsvollmacht_uebertragung_beispiele : uebertragbar true = .offen ∧ uebertragbar false = .nein := by decide

/-- § 58 Abs 3: Die Handlungsvollmacht erlischt im Zweifel nicht durch den Tod des Unternehmers. Nur wenn feststeht, dass das Erlöschen vereinbart oder sonst
    gewollt ist (`erloeschenGewollt` ist `ja`), erlischt sie; bei `offen` entscheidet die Zweifelsregel (sie erlischt nicht).
    @key p58/abs3 -/
def erlischtBeiTodDesUnternehmers (erloeschenGewollt : Wertung) : Wertung :=
  match erloeschenGewollt with
  | .ja => .ja
  | _ => .nein

theorem handlungsvollmacht_tod_beispiele :
    erlischtBeiTodDesUnternehmers .ja = .ja ∧ erlischtBeiTodDesUnternehmers .nein = .nein ∧
    erlischtBeiTodDesUnternehmers .offen = .nein := by
  decide

end AustrianLawLean.UGB.HandlungsvollmachtLaden
