import AustrianLawLean.Grundlagen.Wertung

/-!
# Fixgeschäft, Vereitelung der Erfüllung und Folgen des Rücktritts (§§ 919, 920, 921 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 919 (`NOR12018644`), § 920 (`NOR12018645`), § 921 (`NOR12018646`). Verzug mit Nachfrist (§ 918): siehe `ABGB.Verzug`.

Zitate:
* **§ 919 ABGB:** „Ist die Erfüllung zu einer festbestimmten Zeit oder binnen einer festbestimmten Frist bei sonstigem Rücktritt bedungen, so muß der Rücktrittsberechtigte, wenn er auf der Erfüllung bestehen will, das nach Ablauf der Zeit dem andern ohne Verzug anzeigen; unterläßt er dies, so kann er später nicht mehr auf der Erfüllung bestehen. Dasselbe gilt, wenn die Natur des Geschäftes oder der dem Verpflichteten bekannte Zweck der Leistung entnehmen läßt, daß die verspätete Leistung oder, im Falle der Verspätung einer Teilleistung, die noch übrigen Leistungen für den Empfänger kein Interesse haben.“
* **§ 920 ABGB:** „Wird die Erfüllung durch Verschulden des Verpflichteten oder einen von ihm zu vertretenden Zufall vereitelt, so kann der andere Teil entweder Schadenersatz wegen Nichterfüllung fordern oder vom Vertrage zurücktreten. Bei teilweiser Vereitlung steht ihm der Rücktritt zu, falls die Natur des Geschäftes oder der dem Verpflichteten bekannte Zweck der Leistung entnehmen läßt, daß die teilweise Erfüllung für ihn kein Interesse hat.“
* **§ 921 ABGB:** „Der Rücktritt vom Vertrage läßt den Anspruch auf Ersatz des durch verschuldete Nichterfüllung verursachten Schadens unberührt. Das bereits empfangene Entgelt ist auf solche Art zurückzustellen oder zu vergüten, daß kein Teil aus dem Schaden des anderen Gewinn zieht.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §919"` (35 Treffer), `"ABGB §920"` (89 Treffer), `"ABGB §921"` (147 Treffer); von jeder Abfrage die ersten zehn Treffer mit Text gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Ein Rechtssatz des LG Korneuburg (RKO0000023) und einer des Handelsgerichts Wien (RWH0000070) zu Flugreisen wurden gelesen, sind keine Höchstgerichtsentscheidungen und werden nicht verwendet.
* **§ 919, OGH RS0018381** (`ECLI:AT:OGH0002:1980:RS0018381`, 6 Entscheidungen, zuletzt 2020): Beim Fixgeschäft komme zur Terminisierung die Vereinbarung hinzu, dass eine verspätete Erfüllung nicht mehr als solche angenommen wird und der Gläubiger für den Fall der Verspätung den Rücktritt erklärt; dieser Feststellung bedürfe es nur dann nicht, wenn sich schon aus der Natur des Geschäftes oder dem dem Verpflichteten bekannten Zweck ergibt, dass kein Interesse besteht (§ 919). Das entspricht den beiden Voraussetzungen des Modells (`bestehen919`).
* **§ 919, OGH RS0018399** (`ECLI:AT:OGH0002:1984:RS0018399`, 4 Entscheidungen, zuletzt 2020): »Das Wesen des Fixgeschäftes liegt darin, dass es bei Verzug automatisch wegfällt, ohne dass der Gläubiger eine Nachfrist setzen oder den Rücktritt erklären müsste.« **RS0018396** (`ECLI:AT:OGH0002:1980:RS0018396`, 3 Entscheidungen, zuletzt 2022): Der Parteiwille, dass nur eine rechtzeitige Leistung als Erfüllung gelten soll, könne auch durch Zusätze wie fix, prompt, genau, präzise oder dadurch zum Ausdruck kommen, dass die Fertigstellung bis zu einem Termin zur ausdrücklichen Bedingung für die Auftragserteilung gemacht wurde. Das Modell führt die Vereinbarung als Wertung (`fixbedungen`).
* **§ 919, OGH RS0018434** (`ECLI:AT:OGH0002:1989:RS0018434`, 5 Entscheidungen, zuletzt 2022): Ein Personenbeförderungsvertrag mittels Luftfahrzeugen mit bestimmten Hin- und Rückflugterminen im Linienverkehr sei ein relatives Fixgeschäft im Sinn des § 919 zweiter Satz, weil Natur und Zweck der Flugtermine schon im Allgemeinen erkennen lassen, dass der Gläubiger an einer verspäteten Leistung kein Interesse mehr hat. Das ist ein Beispiel für `keinInteresse`. **RS0134234** (`ECLI:AT:OGH0002:2023:RS0134234`, 1 Entscheidung, 2022): »Nach Annahme der verspäteten Leistung scheidet eine Berufung auf Vertragsunwirksamkeit infolge Versäumung des Fixtermins aus.« Nicht modelliert.
* **§ 919, OGH RS0128905** (`ECLI:AT:OGH0002:2013:RS0128905`, 2 Entscheidungen, zuletzt 2017): Bei verschuldetem Verzug bei einem Fixgeschäft komme nur ein auf das Erfüllungsinteresse gerichteter Schadenersatzanspruch nach § 921 in Betracht. Das Modell führt das Erfüllungsinteresse als Differenz (`erfuellungsinteresse`).
* **§ 920, OGH RS0018446** (`ECLI:AT:OGH0002:1951:RS0018446`, 13 Entscheidungen, zuletzt 2024): Unmöglichkeit liege bei einer Herausgabepflicht nicht schon im Nichtbesitz der Sache; ein Herausgabeanspruch, dessen Erfüllung durch einen vom Schuldner zu vertretenden Umstand unmöglich wird, verwandle sich in einen Schadenersatzanspruch. **RS0016423** (`ECLI:AT:OGH0002:1985:RS0016423`, 41 Entscheidungen, zuletzt 2025): Eine Verurteilung zur Leistung setze eine ernst zu nehmende, irgendwie ins Gewicht fallende Chance voraus, dass die Leistung wenigstens später erbracht werden kann; fehlt sie, könne der Gläubiger nicht auf dem Erfüllungsanspruch beharren. Beide Sätze betreffen die Frage, wann Vereitelung vorliegt; das Modell nimmt sie als Wertung (`verschulden`, `zufallZuVertreten`).
* **§§ 920, 921, OGH RS0018239** (`ECLI:AT:OGH0002:1980:RS0018239`, 42 Entscheidungen, zuletzt 2025): Haftet der Schuldner für den Nichterfüllungsschaden, habe er dem Gläubiger den Schaden zu ersetzen, der diesem durch die pflichtwidrige Nichterfüllung entstand (positives Vertragsinteresse); der Gläubiger müsse vermögensmäßig so gestellt werden, wie wenn ordnungsgemäß erfüllt worden wäre. Das Modell rechnet es als Differenz (`erfuellungsinteresse`).
* **§§ 920, 921, OGH RS0018293** (`ECLI:AT:OGH0002:1966:RS0018293`, 10 Entscheidungen, zuletzt 2025): Die §§ 918 bis 921 seien einschränkend dahin auszulegen, dass die Verzögerung und Vereitlung von Nebenpflichten durch die Vorschriften, nach denen die Verzögerung oder Vereitlung der Erfüllung den Gläubiger stets zum Rücktritt vom ganzen Vertrag berechtigt, nicht getroffen wird. Siehe Spannungen.
* **§ 921, OGH RS0016362** (`ECLI:AT:OGH0002:1980:RS0016362`, 13 Entscheidungen, zuletzt 2025): Aus dem Vertragsrücktritt ergebe sich die wechselseitige Verpflichtung zur Rückabwicklung im Sinn der §§ 921 Satz 2 und 877; diese Kondiktionsansprüche seien Zug um Zug zu erfüllen, eine entsprechende Einwendung sei aber erforderlich. Das Modell führt es als `Verurteilung`.
* **§ 921, OGH RS0018414** (`ECLI:AT:OGH0002:1969:RS0018414`, 23 Entscheidungen, zuletzt 2025): Der begründete und wirksame Rücktritt vom Kaufvertrag habe die Auflösung des Vertrages ex tunc zur Folge. Der Satz betrifft den Kaufvertrag und wird nicht auf andere Verträge übertragen; nicht modelliert. **RS0018309** (`ECLI:AT:OGH0002:1976:RS0018309`, 26 Entscheidungen, zuletzt 2025): Bei verschuldeter Nichterfüllung richte sich die Ersatzpflicht nach den allgemeinen Regeln des Schadenersatzes; nach § 1298 obliege dem Schuldner der Beweis, ohne sein Verschulden verhindert gewesen zu sein. Die Beweislast ist nicht modelliert.
* **Weitere gelesene Rechtssätze, nicht modelliert:** RS0018262 (Deckungsgeschäft als Fall der Schadensminderungspflicht), RS0018263 (§§ 918 bis 921 seien nachgiebiges Recht; der übereinstimmende Parteiwille habe entscheidende Bedeutung), RS0018488 (Erfüllungsinteresse umfasst reine Vermögensschäden), RS0018398 (Wahlrecht konkrete oder abstrakte Schadensberechnung), RS0017850 (Schutzzweck des Vertrages), RS0016377 (Vertrauensschaden gegen Erfüllungsinteresse), RS0108739 (Vertragsstrafe und Nichterfüllungsschaden), RS0018290 (Verbesserung durch den Käufer selbst), RS0011210, RS0106431, RS0017471, RS0109496.

## Spannungen

### §§ 920, 921: Rücktritt wegen Verletzung von Nebenpflichten
**Art:** Einschränkung

**Wortlaut:** § 920 „Wird die Erfüllung durch Verschulden des Verpflichteten oder einen von ihm zu vertretenden Zufall vereitelt, so kann der andere Teil entweder Schadenersatz wegen Nichterfüllung fordern oder vom Vertrage zurücktreten.“ (`NOR12018645`)

**Rechtsprechung:** OGH RS0018293: Die §§ 918 bis 921 seien einschränkend dahin auszulegen, dass die Verzögerung und Vereitlung von Nebenpflichten nicht durch die Vorschriften getroffen werde, nach denen sie den Gläubiger stets zum Rücktritt vom ganzen Vertrag berechtigt.

**Modell:** Der Wortlaut unterscheidet nicht zwischen Haupt- und Nebenpflichten. Beide Lesarten sind als `LesartPflicht` geführt; sie weichen nur beim Rücktritt wegen einer Nebenpflicht ab (`lesarten_weichen_nur_ab`, `nebenpflicht_beispiele`). In der Lesart der Rechtsprechung gilt der Rücktritt allein aus § 920 bei einer Nebenpflicht als nicht gegeben (`nein`); ob er aus anderen Gründen möglich ist, sagt der Rechtssatz nicht und bleibt außerhalb des Modells.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 920 Satz 1 sagt „entweder“ Schadenersatz „oder“ Rücktritt; § 921 Satz 1 sagt, der Rücktritt lasse den Anspruch auf Ersatz des durch verschuldete Nichterfüllung verursachten Schadens unberührt. Das Modell liest beides nebeneinander: Der Schadenersatz neben dem Rücktritt besteht nur bei Verschulden (`schadenersatz_nach_ruecktritt`, `zufall_ruecktritt_ohne_schadenersatz`). Ob die gelesenen Rechtssätze diese Abgrenzung bestätigen, ist nicht geprüft.
* § 920 Satz 2 nennt den Rücktritt bei teilweiser Vereitlung, nicht den Schadenersatz. Das Modell lässt den Schadenersatz bei Teilvereitelung unter Satz 1 (Annahme 3).

## Befunde

* **§ 919: Ist die Erfüllung zu fester Zeit bei sonstigem Rücktritt bedungen, oder lässt die Natur des Geschäfts oder der bekannte Zweck erkennen, dass die verspätete Leistung kein Interesse hat, muss der Berechtigte nach Ablauf der Zeit ohne Verzug anzeigen, dass er auf Erfüllung besteht; unterlässt er das, kann er nicht mehr darauf bestehen (`ohne_anzeige_verloren`, `mit_anzeige_besteht`, `vor_ablauf_nicht_erfasst`, `weder_noch_nicht_erfasst`, `kein_interesse_wie_fix`).**
* **§ 920: Ist die Erfüllung durch Verschulden oder zu vertretenden Zufall vereitelt, stehen Schadenersatz und Rücktritt offen (`vereitelung_beide_behelfe`, `zufall_genuegt`, `ohne_vereitelung_kein_behelf`); bei teilweiser Vereitlung der Rücktritt nur, wenn die Teilerfüllung kein Interesse hat (`teilweise_ruecktritt_nur_bei_keinem_interesse`, `teilweise_schadenersatz_bleibt`).**
* **§ 921 Satz 1: Der Schadenersatz bleibt neben dem Rücktritt nur bei verschuldeter Nichterfüllung (`schadenersatz_nach_ruecktritt`, `zufall_ruecktritt_ohne_schadenersatz`).**
* **§ 921 Satz 2: Die Rückabwicklung erfolgt auf Einwendung Zug um Zug (`rueckabwicklung_zug_um_zug`, `rueckabwicklung_ohne_einwendung`); der Schaden aus der Nichterfüllung ist die Differenz zum Vermögen bei ordnungsgemäßer Erfüllung, danach steht der Gläubiger weder schlechter noch besser (`erfuellungsinteresse_gleichstellung`, `kein_ueberersatz`, `erfuellungsinteresse_beispiele`).**

**Annahmen:** (1) Ob die Erfüllung zu fester Zeit bei sonstigem Rücktritt bedungen ist, ob die verspätete Leistung nach Natur oder bekanntem Zweck kein Interesse hat, ob die Anzeige ohne Verzug erfolgte, ob die Vereitelung verschuldet oder durch zu vertretenden Zufall eingetreten ist und ob die teilweise Erfüllung kein Interesse hat, sind Wertungen (`ja`, `nein`, `offen`); „ohne Verzug“ hat keine Tagezahl (Annahme gegen eine feste Frist). (2) Ob die Zeit abgelaufen ist, ob die Vereitelung teilweise ist, ob die Verpflichtung Haupt- oder Nebenpflicht ist, ob eine Einwendung erhoben wurde, und die Vermögenswerte (ganze Cent) sind Eingaben. (3) Der Schadenersatz wegen Nichterfüllung steht bei teilweiser Vereitlung unter denselben Voraussetzungen wie bei voller Vereitlung (§ 920 Satz 1); Satz 2 regelt nur den Rücktritt. (4) `nichtErfasst` und `nein` heißen nur: Die Vorschrift trifft dazu keine Aussage.

## Nicht modelliert

* § 919: Annahme der verspäteten Leistung (RS0134234), das Fixgeschäft als Vertragsabrede (RS0018381, RS0018396), Flugreisen und Pauschalreisen (RS0018434), die Anzeige bei Teilleistungen im Einzelnen.
* § 920: Wann die Erfüllung vereitelt ist (RS0016423, RS0018446, RS0109496), Doppelverkauf (RS0011210), Zwangsvollstreckung (RS0106431), Vertragsstrafe (RS0017471).
* § 921: Auflösung ex tunc beim Kaufvertrag (RS0018414), Rückforderung nach § 877, Schadensminderung und Deckungsgeschäft (RS0018262), Schutzzweck, Vertrauensschaden gegen Erfüllungsinteresse, konkrete oder abstrakte Berechnung, Beweislast (RS0018309), nachgiebiges Recht (RS0018263).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 919, 920, 921 ABGB, OGH RS0018381, RS0018293, RS0016362, RS0018239 | `ohne_anzeige_verloren`, `lesarten_weichen_nur_ab`, `teilweise_ruecktritt_nur_bei_keinem_interesse`, `kein_ueberersatz`

namespace AustrianLawLean.ABGB.RuecktrittVereitelung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Fixgeschäft (§ 919 ABGB) -/

/-- Ergebnis zu § 919: Kann der Rücktrittsberechtigte auf der Erfüllung bestehen? -/
inductive Bestehen where
  /-- Er hat angezeigt und kann auf der Erfüllung bestehen. -/
  | kannBestehen
  /-- Er hat nicht angezeigt und kann später nicht mehr auf der Erfüllung bestehen. -/
  | kannNichtMehrBestehen
  /-- § 919 trifft keine Aussage. -/
  | nichtErfasst
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 919: Ist die Erfüllung zu fester Zeit oder binnen fester Frist bei sonstigem Rücktritt bedungen (`fixbedungen`), oder lässt die Natur des Geschäfts oder der dem Verpflichteten bekannte Zweck erkennen, dass die verspätete Leistung kein Interesse hat (`keinInteresse`), muss der Berechtigte nach Ablauf der Zeit (`zeitAbgelaufen`) ohne Verzug anzeigen, dass er auf Erfüllung besteht (`ohneVerzugAngezeigt`). -/
def bestehen919 (fixbedungen keinInteresse : Wertung) (zeitAbgelaufen : Bool) (ohneVerzugAngezeigt : Wertung) : Bestehen :=
  if !zeitAbgelaufen then .nichtErfasst
  else
    match fixbedungen.oder keinInteresse with
    | .nein => .nichtErfasst
    | .offen => .offen
    | .ja =>
      match ohneVerzugAngezeigt with
      | .ja => .kannBestehen
      | .nein => .kannNichtMehrBestehen
      | .offen => .offen

/-- **Befund (§ 919 Satz 1):** Unterlässt der Berechtigte die Anzeige nach Ablauf der Zeit, kann er nicht mehr auf der Erfüllung bestehen. -/
theorem ohne_anzeige_verloren (k : Wertung) : bestehen919 .ja k true .nein = .kannNichtMehrBestehen := by
  cases k <;> simp [bestehen919, Wertung.oder]

/-- **Befund (§ 919 Satz 1):** Zeigt er ohne Verzug an, kann er bestehen. -/
theorem mit_anzeige_besteht (k : Wertung) : bestehen919 .ja k true .ja = .kannBestehen := by
  cases k <;> simp [bestehen919, Wertung.oder]

/-- **Befund (§ 919):** Vor Ablauf der Zeit ist die Anzeige nicht verlangt: § 919 trifft keine Aussage. -/
theorem vor_ablauf_nicht_erfasst (f k a : Wertung) : bestehen919 f k false a = .nichtErfasst := by
  simp [bestehen919]

/-- **Befund (§ 919):** Ist weder die Zeit bei sonstigem Rücktritt bedungen noch das Interesse an der verspäteten Leistung weggefallen, trifft § 919 keine Aussage. -/
theorem weder_noch_nicht_erfasst (a : Wertung) : bestehen919 .nein .nein true a = .nichtErfasst := by
  simp [bestehen919, Wertung.oder]

/-- **Befund (§ 919 Satz 2, „Dasselbe gilt“):** Fehlt das Interesse an der verspäteten Leistung, gilt dasselbe wie beim Fixtermin: Das Ergebnis ist dasselbe, wenn nur eines von beiden vorliegt. -/
theorem kein_interesse_wie_fix (z : Bool) (a : Wertung) : bestehen919 .ja .nein z a = bestehen919 .nein .ja z a := by
  cases z <;> cases a <;> simp [bestehen919, Wertung.oder]

/-- **Befund (§ 919):** Ist die Anzeige offen, ist das Ergebnis offen. -/
theorem anzeige_offen_bleibt_offen : bestehen919 .ja .nein true .offen = .offen := by decide

/-! ## Vereitelung der Erfüllung (§ 920 ABGB) -/

/-- Die Behelfe bei Vereitelung. -/
inductive Behelf where
  | schadenersatz
  | ruecktritt
  deriving DecidableEq, Repr

/-- Art der vereitelten Pflicht. -/
inductive Pflichtart where
  | haupt
  | neben
  deriving DecidableEq, Repr

/-- Lesart zu §§ 920, 921: Wortlaut oder mit RS0018293 (Nebenpflichten). -/
inductive LesartPflicht where
  | wortlaut
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 920: Ist die Erfüllung durch Verschulden (`verschulden`) oder einen vom Verpflichteten zu vertretenden Zufall (`zufallZuVertreten`) vereitelt, kann der andere Teil Schadenersatz wegen Nichterfüllung fordern oder zurücktreten. Bei teilweiser Vereitlung (`teilweise`) steht der Rücktritt nur zu, wenn die teilweise Erfüllung kein Interesse hat (`keinInteresseAnTeil`). Die Lesart der Rechtsprechung (RS0018293) nimmt den Rücktritt wegen einer Nebenpflicht aus. Ergebnis: Ist der Behelf nach § 920 gegeben? -/
def behelf920 (l : LesartPflicht) (b : Behelf) (art : Pflichtart) (verschulden zufallZuVertreten : Wertung)
    (teilweise : Bool) (keinInteresseAnTeil : Wertung) : Wertung :=
  let vereitelt := verschulden.oder zufallZuVertreten
  match b with
  | .schadenersatz => vereitelt
  | .ruecktritt =>
    let base := if teilweise then vereitelt.und keinInteresseAnTeil else vereitelt
    match l, art with
    | .mitRechtsprechung, .neben => .nein
    | _, _ => base

/-- **Befund (§ 920 Satz 1):** Bei Verschulden und voller Vereitelung stehen Schadenersatz und Rücktritt offen. -/
theorem vereitelung_beide_behelfe (z k : Wertung) :
    behelf920 .wortlaut .schadenersatz .haupt .ja z false k = .ja ∧ behelf920 .wortlaut .ruecktritt .haupt .ja z false k = .ja := by
  simp [behelf920, Wertung.oder]

/-- **Befund (§ 920 Satz 1):** Auch ein vom Verpflichteten zu vertretender Zufall genügt. -/
theorem zufall_genuegt (v k : Wertung) (hv : v ≠ .ja) :
    behelf920 .wortlaut .ruecktritt .haupt v .ja false k = .ja := by
  cases v <;> simp_all [behelf920, Wertung.oder]

/-- **Befund (§ 920 Satz 1):** Steht fest, dass weder Verschulden noch zu vertretender Zufall vorliegt, ist kein Behelf aus § 920 gegeben. -/
theorem ohne_vereitelung_kein_behelf (b : Behelf) (a : Pflichtart) (t : Bool) (k : Wertung) :
    behelf920 .wortlaut b a .nein .nein t k = .nein := by
  cases b <;> cases t <;> simp [behelf920, Wertung.oder, Wertung.und]

/-- **Befund (§ 920 Satz 2):** Bei teilweiser Vereitlung steht der Rücktritt genau dann (feststehend) zu, wenn die Vereitlung feststeht und die Teilerfüllung kein Interesse hat. -/
theorem teilweise_ruecktritt_nur_bei_keinem_interesse (v z k : Wertung) :
    behelf920 .wortlaut .ruecktritt .haupt v z true k = .ja ↔ (v = .ja ∨ z = .ja) ∧ k = .ja := by
  cases v <;> cases z <;> cases k <;> simp [behelf920, Wertung.oder, Wertung.und]

/-- **Befund (§ 920 Satz 1, Annahme 3):** Der Schadenersatz bleibt bei teilweiser Vereitlung wie bei voller, auch wenn die Teilerfüllung Interesse hat. -/
theorem teilweise_schadenersatz_bleibt (v z : Wertung) :
    behelf920 .wortlaut .schadenersatz .haupt v z true .nein = behelf920 .wortlaut .schadenersatz .haupt v z false .nein := by
  simp [behelf920]

/-- **Befund (Lesarten zu §§ 920, 921):** Die Lesarten weichen nur beim Rücktritt wegen einer Nebenpflicht ab, und nur, wenn der Rücktritt im Wortlaut nicht ohnehin ausgeschlossen ist. -/
theorem lesarten_weichen_nur_ab (b : Behelf) (a : Pflichtart) (v z : Wertung) (t : Bool) (k : Wertung)
    (h : behelf920 .wortlaut b a v z t k ≠ behelf920 .mitRechtsprechung b a v z t k) :
    b = .ruecktritt ∧ a = .neben ∧ behelf920 .wortlaut b a v z t k ≠ .nein := by
  cases b <;> cases a <;> simp_all [behelf920]

/-- Beispiele (Spannung zu RS0018293): Bei Verschulden gibt der Wortlaut den Rücktritt auch bei einer Nebenpflicht, die Lesart der Rechtsprechung nicht; bei einer Hauptpflicht
    und bei dem Schadenersatz stimmen beide überein. -/
theorem nebenpflicht_beispiele :
    behelf920 .wortlaut .ruecktritt .neben .ja .nein false .nein = .ja ∧ behelf920 .mitRechtsprechung .ruecktritt .neben .ja .nein false .nein = .nein ∧
    behelf920 .mitRechtsprechung .ruecktritt .haupt .ja .nein false .nein = .ja ∧ behelf920 .mitRechtsprechung .schadenersatz .neben .ja .nein false .nein = .ja := by
  decide

/-! ## Folgen des Rücktritts (§ 921 ABGB) -/

/-- § 921 Satz 1: Der Rücktritt lässt den Anspruch auf Ersatz des durch verschuldete Nichterfüllung verursachten Schadens unberührt (`verschuldet`, Wertung). Ergebnis: Besteht der Schadenersatzanspruch neben dem Rücktritt nach § 921? -/
def schadenersatzNachRuecktritt (verschuldet : Wertung) : Wertung := verschuldet

/-- **Befund (§ 921 Satz 1):** Bei verschuldeter Nichterfüllung bleibt der Schadenersatz neben dem Rücktritt. -/
theorem schadenersatz_nach_ruecktritt : schadenersatzNachRuecktritt .ja = .ja := by decide

/-- **Befund (§ 920 und § 921 Satz 1 nebeneinander):** Bei bloß zu vertretendem Zufall ohne Verschulden steht der Rücktritt nach § 920 offen, aber § 921 Satz 1 erfasst den Schadenersatz daneben nicht. -/
theorem zufall_ruecktritt_ohne_schadenersatz :
    behelf920 .wortlaut .ruecktritt .haupt .nein .ja false .nein = .ja ∧ schadenersatzNachRuecktritt .nein = .nein := by
  decide

/-- Urteil über die Rückabwicklung. -/
inductive Verurteilung where
  /-- Die Rückabwicklung ist Zug um Zug zu erfüllen. -/
  | zugUmZug
  /-- Ohne Einwendung wird nicht Zug um Zug erkannt. -/
  | ohneZugUmZug
  deriving DecidableEq, Repr

/-- § 921 Satz 2 mit RS0016362: Die wechselseitigen Rückabwicklungsansprüche sind Zug um Zug zu erfüllen; eine entsprechende Einwendung ist erforderlich. -/
def rueckabwicklung (einwendungErhoben : Bool) : Verurteilung :=
  if einwendungErhoben then .zugUmZug else .ohneZugUmZug

/-- **Befund (§ 921 Satz 2, RS0016362):** Mit der Einwendung wird Zug um Zug erkannt. -/
theorem rueckabwicklung_zug_um_zug : rueckabwicklung true = .zugUmZug := by decide

/-- **Befund (RS0016362):** Ohne die Einwendung nicht. -/
theorem rueckabwicklung_ohne_einwendung : rueckabwicklung false = .ohneZugUmZug := by decide

/-- Schaden aus der Nichterfüllung (Erfüllungsinteresse, RS0018239) in Cent: der Unterschied zwischen dem Vermögen bei ordnungsgemäßer Erfüllung und dem tatsächlichen. -/
def erfuellungsinteresse (mitErfuellung tatsaechlich : Nat) : Nat := mitErfuellung - tatsaechlich

/-- **Befund (RS0018239):** Nach dem Ersatz ist der Gläubiger vermögensmäßig so gestellt, wie wenn ordnungsgemäß erfüllt worden wäre. -/
theorem erfuellungsinteresse_gleichstellung (m t : Nat) (h : t ≤ m) : t + erfuellungsinteresse m t = m := by
  simp only [erfuellungsinteresse]
  omega

/-- **Befund (§ 921 Satz 2, Gewinnverbot):** Der Ersatz übersteigt den Stand bei ordnungsgemäßer Erfüllung nie: Bei einem Vermögen, das schon höher ist als bei Erfüllung, ist der Schaden null. -/
theorem kein_ueberersatz (m t : Nat) : erfuellungsinteresse m t = 0 ∨ t + erfuellungsinteresse m t = m := by
  simp only [erfuellungsinteresse]
  omega

/-- Beispiele (Grenzen): Vermögen 70 bei Erfüllung 100: 30; bei 100 und 100: 0; bei 120 und 100: 0. -/
theorem erfuellungsinteresse_beispiele :
    erfuellungsinteresse 100 70 = 30 ∧ erfuellungsinteresse 100 100 = 0 ∧ erfuellungsinteresse 100 120 = 0 := by
  decide

/-- **Befund (§ 919):** Steht nicht fest, ob die Zeit bei sonstigem Rücktritt bedungen oder das Interesse weggefallen ist, ist auch das Ergebnis offen. -/
theorem fix_offen_bleibt_offen : bestehen919 .offen .nein true .ja = .offen ∧ bestehen919 .nein .offen true .nein = .offen := by
  decide

end AustrianLawLean.ABGB.RuecktrittVereitelung
