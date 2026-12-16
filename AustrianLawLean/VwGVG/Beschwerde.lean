import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AVG.Bescheid

/-!
# Beschwerde an das Verwaltungsgericht (§§ 7, 8, 13, 33 VwGVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, bei der satzweisen Zuordnung am 16. Dezember 2026 gegen den Text geprüft. VwGVG
(Gesetzesnummer `20008255`): § 7 (`NOR40235305`), § 8 (`NOR40147921`), § 13 (`NOR40235307`), § 33 (`NOR40235311`).

Zitate:
* **§ 7 Abs 1 VwGVG:** „Gegen Verfahrensanordnungen im Verwaltungsverfahren ist eine abgesonderte Beschwerde nicht zulässig. Sie können
  erst in der Beschwerde gegen den die Sache erledigenden Bescheid angefochten werden.“
* **§ 7 Abs 2 VwGVG:** „Eine Beschwerde ist nicht mehr zulässig, wenn die Partei nach der Zustellung oder
  Verkündung des Bescheides ausdrücklich auf die Beschwerde verzichtet hat.“
* **§ 7 Abs 3 VwGVG:** „Ist der Bescheid bereits einer anderen Partei zugestellt oder verkündet worden, kann die Beschwerde bereits ab
  dem Zeitpunkt erhoben werden, in dem der Beschwerdeführer von dem Bescheid Kenntnis erlangt hat.“
* **§ 7 Abs 4 VwGVG:** „Die Frist zur Erhebung einer Beschwerde gegen den Bescheid einer Behörde gemäß
  Art. 130 Abs. 1 Z 1 B-VG oder wegen Rechtswidrigkeit des Verhaltens einer Behörde in Vollziehung der
  Gesetze gemäß Art. 130 Abs. 2 Z 1 B-VG beträgt vier Wochen. Die Frist zur Erhebung einer Beschwerde
  gegen die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt gemäß Art. 130
  Abs. 1 Z 2 B-VG beträgt sechs Wochen. Sie beginnt 1. in den Fällen des Art. 132 Abs. 1 Z 1 B-VG dann,
  wenn der Bescheid dem Beschwerdeführer zugestellt wurde, mit dem Tag der Zustellung, wenn der Bescheid
  dem Beschwerdeführer nur mündlich verkündet wurde, mit dem Tag der Verkündung, […]“
* **§ 8 Abs 1 VwGVG:** „Beschwerde wegen Verletzung der Entscheidungspflicht gemäß Art. 130 Abs. 1 Z 3
  B-VG (Säumnisbeschwerde) kann erst erhoben werden, wenn die Behörde die Sache nicht innerhalb von
  sechs Monaten, wenn gesetzlich eine kürzere oder längere Entscheidungsfrist vorgesehen ist, innerhalb
  dieser entschieden hat. Die Frist beginnt mit dem Zeitpunkt, in dem der Antrag auf Sachentscheidung bei
  der Stelle eingelangt ist, bei der er einzubringen war. Die Beschwerde ist abzuweisen, wenn die
  Verzögerung nicht auf ein überwiegendes Verschulden der Behörde zurückzuführen ist.“
* **§ 8 Abs 2 VwGVG:** „In die Frist werden nicht eingerechnet: 1. die Zeit, während deren das Verfahren
  bis zur rechtskräftigen Entscheidung einer Vorfrage ausgesetzt ist; 2. die Zeit eines Verfahrens vor
  dem Verwaltungsgerichtshof, vor dem Verfassungsgerichtshof oder vor dem Gerichtshof der Europäischen
  Union.“
* **§ 13 Abs 1 VwGVG:** „Eine rechtzeitig eingebrachte und zulässige Beschwerde gemäß Art. 130 Abs. 1
  Z 1 B-VG hat aufschiebende Wirkung.“
* **§ 13 Abs 2 VwGVG:** „Die Behörde kann die aufschiebende Wirkung mit Bescheid ausschließen, wenn nach
  Abwägung der berührten öffentlichen Interessen und Interessen anderer Parteien der vorzeitige Vollzug
  des angefochtenen Bescheides oder die Ausübung der durch den angefochtenen Bescheid eingeräumten
  Berechtigung wegen Gefahr im Verzug dringend geboten ist. […]“
* **§ 13 Abs 4 VwGVG:** „Die Beschwerde gegen einen Bescheid gemäß Abs. 2 hat keine aufschiebende
  Wirkung. […] Sofern die Beschwerde nicht als verspätet oder unzulässig zurückzuweisen ist, hat die Behörde dem Verwaltungsgericht die
  Beschwerde unter Anschluss der Akten des Verfahrens unverzüglich vorzulegen. […]“
* **§ 13 Abs 3 VwGVG:** „Die Behörde kann Bescheide gemäß Abs. 2 von Amts wegen oder auf Antrag einer Partei aufheben oder abändern,
  wenn sich der maßgebliche Sachverhalt so geändert hat, dass seine neuerliche Beurteilung einen im Hauptinhalt des Spruchs
  anderslautenden Bescheid zur Folge hätte.“
* **§ 33 Abs 1 Satz 1 und Abs 3 Satz 1 VwGVG:** „Wenn eine Partei glaubhaft macht, dass sie durch ein
  unvorhergesehenes oder unabwendbares Ereignis – so dadurch, dass sie von einer Zustellung ohne ihr
  Verschulden keine Kenntnis erlangt hat – eine Frist oder eine mündliche Verhandlung versäumt und
  dadurch einen Rechtsnachteil erleidet, so ist dieser Partei auf Antrag die Wiedereinsetzung in den
  vorigen Stand zu bewilligen. […] (3) In den Fällen des Abs. 1 ist der Antrag auf Wiedereinsetzung binnen
  zwei Wochen nach dem Wegfall des Hindernisses zu stellen […]“
* **§ 33 Abs 2 VwGVG:** „Die Wiedereinsetzung in den vorigen Stand wegen Versäumung der Frist zur Stellung eines Vorlageantrags ist auch
  dann zu bewilligen, wenn die Frist versäumt wurde, weil die anzufechtende Beschwerdevorentscheidung fälschlich ein Rechtsmittel
  eingeräumt und die Partei das Rechtsmittel ergriffen hat oder die Beschwerdevorentscheidung keine Belehrung zur Stellung eines
  Vorlageantrags, keine Frist zur Stellung eines Vorlageantrags oder die Angabe enthält, dass kein Rechtsmittel zulässig sei.“
* **§ 33 Abs 4 VwGVG:** „Bis zur Vorlage der Beschwerde hat über den Antrag die Behörde mit Bescheid zu entscheiden. […] Ab Vorlage der
  Beschwerde hat über den Antrag das Verwaltungsgericht mit Beschluss zu entscheiden.“
* **§ 33 Abs 6 VwGVG:** „Gegen die Versäumung der Frist zur Stellung des Wiedereinsetzungsantrags findet keine Wiedereinsetzung statt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "VwGVG §7" --gericht Vwgh` (256 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2023/17/0003 (Rechtssatz, 16. 12. 2026 abgefragt und gelesen):** »Der Verzicht auf die Beschwerde (wobei auch die Rücknahme als
  solcher zu erachten ist) muss eindeutig bzw. zweifelsfrei erklärt werden.« (ECLI:AT:VWGH:2026:RA2023170003.L02). Das Modell nimmt den Verzicht als Eingabe an, die der
  Aufrufer nach dieser Strenge beurteilt.
* **VwGH Ra 2025/02/0242 (Stammrechtssatz, 16. 12. 2026 abgefragt und gelesen):** »Ein Antrag auf Wiedereinsetzung in den vorigen Stand gegen
  die Versäumung der Beschwerdefrist ist unzulässig, wenn keine ordnungsgemäße Zustellung erfolgt ist, weil diesfalls keine
  Fristversäumnis vorliegt« (ECLI:AT:VWGH:2026:RA2025020242.L01). Das Modell lässt die
  Frist ohne Zustellung gar nicht laufen (`beginn = none`).
* **VwGH Ra 2025/10/0162:** Die Frage der Verspätung ist unabhängig von einem bloß anhängigen
  Wiedereinsetzungsantrag sogleich nach der Aktenlage zu entscheiden
  (ECLI:AT:VWGH:2025:RA2025100162.L01).
* **VwGH Ra 2026/02/0092 (Stammrechtssatz):** Für die Frage, ob sich ein Rechtsmittel nur gegen die
  Strafhöhe oder auch gegen die Bestrafung richtet, ist der Inhalt des Rechtsmittels in seiner
  Gesamtheit maßgebend (ECLI:AT:VWGH:2026:RA2026020092.L02). Das Modell der beschränkten Beschwerde
  bleibt außerhalb.
* **VwGH Fr 2025/20/0024:** Auf die Berechnung von Fristen im Anwendungsbereich des VwGVG sind
  wegen § 17 VwGVG §§ 32 und 33 AVG anzuwenden (dort zur Entscheidungsfrist des Verwaltungsgerichts).
  Die Anwendung auf die Säumnisfrist der Behörde nach § 8 Abs 1 und die Beschwerdefrist ist
  **Analogie** zu diesem Satz.

## Befunde

* **Vier Wochen, sechs bei Zwangsgewalt (`fristen_wochen`).** Die Beschwerde gegen den Bescheid und gegen
  das Verhalten der Behörde (Art 130 Abs 2 Z 1 B-VG) hat vier Wochen, die gegen die Ausübung unmittelbarer
  Befehls- und Zwangsgewalt sechs.
* **Binnen 28 Tagen immer rechtzeitig (`binnen_28_tagen_rechtzeitig`):** Wer binnen 28 Tagen nach der
  Zustellung einbringt, ist rechtzeitig, wie auch immer Wochenenden und Feiertage fallen; die
  Verschiebung nach § 33 Abs 2 AVG kann das Fristende nur nach hinten rücken. Ein Beispiel mit dem
  Jahreswechsel steht in `beschwerde_beispiele`.
* **Ohne Zustellung keine Verspätung, aber auch keine zulässige Beschwerde
  (`ohne_zustellung_laeuft_die_frist_nicht`):** Der Ausgang ist `nichtZugestellt`, nicht `zulaessig`; die
  aufschiebende Wirkung ist dann `some false`.
* **Säumnis erst nach sechs Monaten (`saeumnis_nicht_vor_fristende`):** Die Säumnisbeschwerde ist nicht
  erhebbar, solange der rechnerische Ablauf der sechs Monate nicht vorbei ist. Selbst wenn sie erhebbar
  ist, wird sie abgewiesen, wenn die Verzögerung nicht überwiegend auf Verschulden der Behörde beruht
  (`saeumnis_beispiele`). Das ist die Antwort auf die Frage, was zu tun ist, wenn die Behörde nicht
  entscheidet: abwarten, bis die Frist abgelaufen ist, dann Säumnisbeschwerde.
* **Aufschiebende Wirkung (`aufschiebende_wirkung_beispiele`):** Eine rechtzeitige und zulässige
  Beschwerde gegen einen Bescheid hat aufschiebende Wirkung, außer die Behörde hat sie mit Bescheid
  ausgeschlossen; für die anderen Beschwerdearten sagt § 13 Abs 1 nichts (`none`).

* **Verfahrensanordnungen (`verfahrensanordnung_beispiele`):** Eine abgesonderte Beschwerde ist nicht zulässig; angefochten wird sie erst in der
  Beschwerde gegen den erledigenden Bescheid.
* **Beschwerde ab Kenntnis (`erhebbar_beispiele`):** Ist der Bescheid schon einer anderen Partei zugestellt, ist die Beschwerde ab der
  Kenntnis erhebbar; sonst sagt § 7 Abs 3 nichts (`nichtGeregelt`).
* **Fristbeginn (`beginn_beispiele`):** Zustellung vor Verkündung, Kenntnis erst als Ersatz; bei Zwangsgewalt die Kenntnis, bei
  Behinderung der Wegfall, solange sie besteht kein Beginn.
* **Entscheidungsfrist (`entscheidungsfrist_monate_beispiele`, `nicht_eingerechnet_beispiel`):** Sechs Monate, sonst die gesetzliche Frist;
  Aussetzung und Verfahren vor den Höchstgerichten werden nicht eingerechnet.
* **Ausschluss und Änderung (`ausschluss_beispiele`, `aenderung_abs3_beispiele`):** Mit Bescheid und nur bei dringend gebotenem
  vorzeitigem Vollzug (Wertung); Änderung bei geänderter Sachlage.
* **Vorlage nach Ausschluss (`vorlagepflicht_beispiele`):** Unverzügliche Vorlage, sofern die Beschwerde nicht zurückzuweisen ist; die
  Beschwerde gegen den Ausschluss hat keine aufschiebende Wirkung (`keine_wirkung_gegen_ausschluss`).
* **Wiedereinsetzung (`stelle_beispiele`, `entscheidung_abs4_beispiele`, `vorlageantrag_grund_beispiele`, `abs3_frist_beispiele`,
  `abs4a_beispiele`, `gegen_wiedereinsetzungsfrist_nie`):** Zuständig ist bis zur Vorlage die Behörde (Bescheid), danach das
  Verwaltungsgericht (Beschluss); für Vorlageantrag und Ausfertigungsantrag gelten eigene Gründe und Fristbeginne; gegen die Versäumung der
  Wiedereinsetzungsfrist gibt es keine Wiedereinsetzung.

**Spannung (§ 33 Abs 1 und 2):** Abs 1 verlangt für den Grund „Ereignis“ ein Ereignis, Abs 2 und Abs 4a nennen eigene Gründe (fehlende
Belehrung, fehlende Frist). Das Modell führt `wiedereinsetzung` (Abs 1 und 3) wie bisher mit `none` bei Belehrungsmangel und behandelt die
Gründe der Abs 2 und 4a in eigenen Funktionen, ohne sie miteinander zu verrechnen.

**Annahmen:** Zeiten sind Tageszahlen (siehe `AVG/Fristen.lean`); der Beginn der Frist (Zustellung,
Verkündung, Kenntnis) wird vom Aufrufer geliefert (siehe `ZustG/Zustellung.lean`).

## Nicht modelliert

* Beschwerdeinhalt, Mängelbehebung, Beschwerdevorentscheidung (§ 14, siehe `Vorverfahren.lean`), Vorlage (§ 12, § 15), Entscheidung
  des Verwaltungsgerichts (§ 28), Beschwerderecht Dritter und der Amtsbeschwerde (Art 132 Abs 1 Z 2 und
  Abs 4 B-VG), Zuerkennung der aufschiebenden Wirkung durch das Verwaltungsgericht (§ 22), Nachholfrist
  nach Säumnisbeschwerde (§ 16), Verzicht und Zurückziehung im Einzelnen, die gesetzliche Verkürzung der
  Frist in anderen Gesetzen. Fristenbeginn nach Art 132 Abs 2 B-VG (Kenntnis bei Zwangsgewalt) ist nur
  über den Eingabewert abgebildet.
* Beschränkt auf Strafen oder Kosten gerichtete Beschwerden (RS Ra 2026/02/0092), Zuständigkeit des
  Landesverwaltungsgerichts, Revision, Beschwerde an den Verfassungsgerichtshof.

Nicht einzeln modelliert, mit Grund:
* @nicht-modelliert p13/abs2/satz2: Sollvorschrift („tunlichst“) über den Ort des Ausspruchs im Hauptsachebescheid, ohne Zahl, Frist oder prüfbare Rechtsfolge.
* @nicht-modelliert p13/abs4/satz3: Mitteilung über die Vorlage samt Hinweis, wortgleich mit § 14 Abs 2 Satz 2 VwGVG; modelliert in `Vorverfahren.lean`.
* @nicht-modelliert p13/abs4/satz4: Entscheidung des Verwaltungsgerichts „ohne weiteres Verfahren unverzüglich“ und Rückstellung der Akten: Frist ohne Zahl, keine Ausnahme.
* @nicht-modelliert p33/abs4/satz2: Verweisung auf § 15 Abs 3 VwGVG (Zurückweisung verspäteter oder unzulässiger Anträge mit Bescheid, Vorlage der Akten); die Regel des § 15 Abs 3 steht in `Vorverfahren.lean`.
* @nicht-modelliert p33/abs4/satz4: Befugnis, dem Antrag die aufschiebende Wirkung zuzuerkennen, ohne Voraussetzung, Zahl oder Frist.
* @nicht-modelliert p33/abs5: Rechtsfolge der Rückversetzung des Verfahrens in die Lage vor der Versäumung ohne Zahl, Frist oder Ausnahme.

## Mutationstest

`tools/mutiere.py`, 16. Dezember 2026: 90 Mutanten, 81 gültig (9 ungültig), 78 getötet, 3 überlebt. Die Überlebenden vertauschen die Operanden der kommutativen Kleene-Verknüpfung in `ausschlussMoeglich` (`und`), `aenderungAbs3Moeglich` (`und`) und `vorlagepflicht` (`oder`) und sind gleichwertig. Jeder Satz bricht mindestens einen Mutanten, jede Definition hat einen Killer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 13, 33 VwGVG | `fristen_wochen`, `binnen_28_tagen_rechtzeitig`, `saeumnis_nicht_vor_fristende`, `aufschiebende_wirkung_beispiele`

namespace AustrianLawLean.VwGVG.Beschwerde

open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Gegenstand der Beschwerde nach Art 130 B-VG. -/
inductive Art where
  /-- Beschwerde gegen den Bescheid einer Behörde (Art 130 Abs 1 Z 1 B-VG). -/
  | bescheid
  /-- Wegen Rechtswidrigkeit des Verhaltens einer Behörde in Vollziehung der Gesetze (Art 130 Abs 2
      Z 1 B-VG). -/
  | verhalten
  /-- Gegen die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt (Art 130 Abs 1
      Z 2 B-VG). -/
  | zwangsgewalt
  deriving DecidableEq, Repr

/-- § 7 Abs 4 Satz 1 und 2 VwGVG: Frist zur Erhebung der Beschwerde in Wochen.
    @key p7/abs4/satz1
    @key p7/abs4/satz2 -/
def beschwerdefristWochen : Art → Nat
  | .bescheid => 4
  | .verhalten => 4
  | .zwangsgewalt => 6

/-- Befund: Vier Wochen, außer bei unmittelbarer Befehls- und Zwangsgewalt (sechs). -/
theorem fristen_wochen :
    beschwerdefristWochen .bescheid = 4 ∧ beschwerdefristWochen .verhalten = 4 ∧
    beschwerdefristWochen .zwangsgewalt = 6 := by
  decide

/-- Der Ausgang der Prüfung der Rechtzeitigkeit und Zulässigkeit. -/
inductive Zulaessigkeit where
  /-- Rechtzeitig, kein Verzicht. -/
  | zulaessig
  /-- Nach Ablauf der Frist eingebracht (Wiedereinsetzung bleibt offen). -/
  | verspaetet
  /-- Die Partei hat nach Zustellung oder Verkündung ausdrücklich verzichtet (§ 7 Abs 2). -/
  | verzichtet
  /-- Der Bescheid wurde dem Beschwerdeführer weder zugestellt noch verkündet: es fehlt ein tauglicher
      Anfechtungsgegenstand, die Frist läuft nicht. Die Beschwerde ist damit nicht als
      zulässig zu behandeln (Anwendung: ohne Zustellung oder Verkündung ist der Bescheid nicht erlassen,
      eine Rechtsprechungsstelle dazu wurde nicht geprüft); eine Wiedereinsetzung
      scheidet mangels Fristversäumnis aus (VwGH Ra 2025/02/0242). Dazu zählt auch eine noch nicht
      bewirkte Zustellung (`nochNichtZugestellt` in `ZustG/Zustellung.lean`, Abwesenheit dauert an): auch dann läuft
      die Frist (noch) nicht. -/
  | nichtZugestellt
  deriving DecidableEq, Repr

/-- Ende der Beschwerdefrist: § 7 Abs 4 VwGVG, § 32 Abs 2 und § 33 Abs 2 AVG (über § 17 VwGVG). -/
def beschwerdefristEnde (k : Kalender) (art : Art) (beginn : Tag) : Tag :=
  fristEndeWochen k beginn (beschwerdefristWochen art)

/-- § 7 Abs 2 und 4 VwGVG: Zulässigkeit der Beschwerde nach Frist und Verzicht. `beginn` ist der Tag
    der Zustellung (bzw. der Verkündung, des Wegfalls der Behinderung, der Kenntnis); `none` heißt: die
    Frist läuft noch nicht (der Bescheid wurde dem Beschwerdeführer nicht zugestellt oder verkündet);
    dann ist die Beschwerde nicht zulässig (`nichtZugestellt`). `eingebracht`
    ist der Tag der Einbringung (Postlauf: Übergabe an den Zustelldienst, siehe `AVG/Fristen.lean`).
    @key p7/abs2 -/
def zulaessigkeit (k : Kalender) (art : Art) (verzicht : Bool) (beginn : Option Tag)
    (eingebracht : Tag) : Zulaessigkeit :=
  if verzicht then .verzichtet
  else match beginn with
    | none => .nichtZugestellt
    | some b => if eingebracht ≤ beschwerdefristEnde k art b then .zulaessig else .verspaetet

/-- Befund: Wer binnen 28 Tagen nach der Zustellung einbringt, ist bei einer vierwöchigen Frist stets
    rechtzeitig (der Verzicht ist ausgeschlossen vorausgesetzt). -/
theorem binnen_28_tagen_rechtzeitig (k : Kalender) (b e : Nat) (art : Art)
    (hart : art = .bescheid ∨ art = .verhalten) (h : e ≤ b + 28) :
    zulaessigkeit k art false (some b) e = .zulaessig := by
  have hw : beschwerdefristWochen art = 4 := by rcases hart with h | h <;> simp [h, beschwerdefristWochen]
  have hv := verschiebe_nie_frueher k maxVerschiebung (b + 7 * 4)
  simp only [zulaessigkeit, beschwerdefristEnde, fristEndeWochen, hw]
  have : e ≤ verschiebe k maxVerschiebung (b + 7 * 4) := by omega
  simp [this]

/-- Befund: Ohne Zustellung läuft die Frist nicht; die Beschwerde ist nie verspätet, aber auch nicht
    zulässig (`nichtZugestellt`). -/
theorem ohne_zustellung_laeuft_die_frist_nicht (k : Kalender) (art : Art) (e : Tag) :
    zulaessigkeit k art false none e = .nichtZugestellt := by
  simp [zulaessigkeit]

/-- Befund (§ 7 Abs 2): Der Verzicht schließt die Beschwerde stets aus. -/
theorem verzicht_schliesst_aus (k : Kalender) (art : Art) (beginn : Option Tag) (e : Tag) :
    zulaessigkeit k art true beginn e = .verzichtet := by
  simp [zulaessigkeit]

/-- Beispiele (alle drei Ausgänge). Der Bescheid wird am Freitag 4. Dezember 2026 zugestellt: Ende
    der vier Wochen ist Freitag 1. Jänner 2027 (Neujahr), also Montag 4. Jänner 2027. Die Beschwerde am
    4. Jänner ist rechtzeitig, am 5. Jänner verspätet. Bei Zwangsgewalt (sechs Wochen) ist das Ende am
    Freitag 15. Jänner 2027. -/
theorem beschwerde_beispiele :
    let z := tagNr 2026 12 4
    beschwerdefristEnde kalender2026 .bescheid z = tagNr 2027 1 4 ∧
    zulaessigkeit kalender2026 .bescheid false (some z) (tagNr 2027 1 4) = .zulaessig ∧
    zulaessigkeit kalender2026 .bescheid false (some z) (tagNr 2027 1 5) = .verspaetet ∧
    zulaessigkeit kalender2026 .bescheid true (some z) (tagNr 2027 1 4) = .verzichtet ∧
    zulaessigkeit kalender2026 .bescheid false none z = .nichtZugestellt ∧
    zulaessigkeit kalender2026 .zwangsgewalt false (some z) (tagNr 2027 1 15) = .zulaessig ∧
    zulaessigkeit kalender2026 .zwangsgewalt false (some z) (tagNr 2027 1 16) = .verspaetet := by
  decide

/-! ## Verfahrensanordnungen, Erhebung ab Kenntnis, Beginn der Frist (§ 7 Abs 1, 3, 4) -/

/-- Der Weg, auf dem eine Verfahrensanordnung angefochten wird. -/
inductive Anfechtungsweg where
  /-- Mit einer eigenen, abgesonderten Beschwerde. -/
  | abgesondert
  /-- Erst in der Beschwerde gegen den die Sache erledigenden Bescheid. -/
  | mitBeschwerdeGegenErledigung
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Satz 1 und 2 VwGVG: Eine Verfahrensanordnung im Verwaltungsverfahren ist nicht mit einer abgesonderten Beschwerde
    anfechtbar (`false`), sondern erst in der Beschwerde gegen den die Sache erledigenden Bescheid (`true`).
    @key p7/abs1/satz1
    @key p7/abs1/satz2 -/
def verfahrensanordnungAnfechtbar : Anfechtungsweg → Bool
  | .abgesondert => false
  | .mitBeschwerdeGegenErledigung => true

/-- Befund (§ 7 Abs 1, beide Wege). -/
theorem verfahrensanordnung_beispiele :
    verfahrensanordnungAnfechtbar .abgesondert = false ∧ verfahrensanordnungAnfechtbar .mitBeschwerdeGegenErledigung = true := by
  decide

/-- Ab wann die Beschwerde nach § 7 Abs 3 erhebbar ist. -/
inductive ErhebbarAb where
  /-- Ab dem Tag der Kenntnis des Beschwerdeführers vom Bescheid. -/
  | abKenntnis (tag : Tag)
  /-- Der Bescheid wurde einer anderen Partei zugestellt, der Beschwerdeführer hat aber noch keine Kenntnis. -/
  | kenntnisFehlt
  /-- Der Bescheid wurde keiner anderen Partei zugestellt oder verkündet: § 7 Abs 3 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 7 Abs 3 VwGVG: Ist der Bescheid bereits einer anderen Partei zugestellt oder verkündet worden, kann die Beschwerde schon ab der
    Kenntnis des Beschwerdeführers erhoben werden. Sonst sagt der Absatz nichts (`nichtGeregelt`).
    @key p7/abs3 -/
def erhebbarAb (anderenParteiZugestellt : Bool) (kenntnis : Option Tag) : ErhebbarAb :=
  if anderenParteiZugestellt then
    match kenntnis with
    | some t => .abKenntnis t
    | none => .kenntnisFehlt
  else .nichtGeregelt

/-- Beispiele (alle drei Ausgänge). -/
theorem erhebbar_beispiele :
    erhebbarAb true (some 100) = .abKenntnis 100 ∧ erhebbarAb true none = .kenntnisFehlt ∧
    erhebbarAb false (some 100) = .nichtGeregelt ∧ erhebbarAb false none = .nichtGeregelt := by
  decide

/-- Wann der Beschwerdeführer die Zwangsgewalt nicht anfechten konnte (Abs 4 Z 3). -/
inductive Behinderung where
  /-- Keine Behinderung. -/
  | keine
  /-- Die Behinderung besteht noch. -/
  | besteht
  /-- Die Behinderung fiel an diesem Tag weg. -/
  | weggefallen (tag : Tag)
  deriving DecidableEq, Repr

/-- Der Fall des Fristbeginns nach § 7 Abs 4 Satz 3 VwGVG. -/
inductive Fristbeginn where
  /-- Z 1 (Art 132 Abs 1 Z 1 B-VG): Zustellung, sonst (nur mündlich verkündet) Verkündung. -/
  | z1 (zustellung verkuendung : Option Tag)
  /-- Z 2 (Art 132 Abs 1 Z 2 B-VG): Zustellung an den Bundesminister, sonst dessen Kenntnis. -/
  | z2 (zustellungMinister kenntnisMinister : Option Tag)
  /-- Z 3 (Art 132 Abs 2 B-VG): Kenntnis von der Ausübung der Zwangsgewalt, bei Behinderung der Wegfall. -/
  | z3 (kenntnis : Option Tag) (behinderung : Behinderung)
  /-- Z 4 (Art 132 Abs 4 B-VG): Zustellung an das befugte Organ, sonst dessen Kenntnis. -/
  | z4 (zustellungOrgan kenntnisOrgan : Option Tag)
  deriving DecidableEq, Repr

/-- Hilfsfunktion: der erste vorhandene Tag. -/
def ersterTag : Option Tag → Option Tag → Option Tag
  | some t, _ => some t
  | none, b => b

/-- § 7 Abs 4 Satz 3, Z 1 bis 4 VwGVG: Der Beginn der Beschwerdefrist; `none` heißt, dass die Frist noch nicht läuft (kein Tag bekannt, oder
    bei Z 3 die Behinderung besteht noch).
    @key p7/abs4/satz3
    @key p7/abs4/z1
    @key p7/abs4/z2
    @key p7/abs4/z3
    @key p7/abs4/z4 -/
def fristbeginn : Fristbeginn → Option Tag
  | .z1 z v => ersterTag z v
  | .z2 z k => ersterTag z k
  | .z3 k .keine => k
  | .z3 _ .besteht => none
  | .z3 _ (.weggefallen t) => some t
  | .z4 z k => ersterTag z k

/-- Beispiele (Z 1 bis 4, beide Zweige): Zustellung geht der Verkündung vor; nur verkündet: die Verkündung; Minister und Organ: erst
    die Zustellung, sonst die Kenntnis; Zwangsgewalt: die Kenntnis, bei Behinderung deren Wegfall, solange sie besteht kein Beginn. -/
theorem beginn_beispiele :
    fristbeginn (.z1 (some 10) (some 5)) = some 10 ∧ fristbeginn (.z1 none (some 5)) = some 5 ∧ fristbeginn (.z1 none none) = none ∧
    fristbeginn (.z2 (some 10) (some 5)) = some 10 ∧ fristbeginn (.z2 none (some 5)) = some 5 ∧
    fristbeginn (.z3 (some 3) .keine) = some 3 ∧ fristbeginn (.z3 (some 3) .besteht) = none ∧
    fristbeginn (.z3 (some 3) (.weggefallen 8)) = some 8 ∧ fristbeginn (.z3 none .keine) = none ∧
    fristbeginn (.z4 (some 10) (some 5)) = some 10 ∧ fristbeginn (.z4 none (some 5)) = some 5 ∧ fristbeginn (.z4 none none) = none := by
  decide

/-- Befund (§ 7 Abs 4 mit Z 3): Beginnt die Frist nach Z 3 mit der Kenntnis der Zwangsgewalt, läuft die Beschwerdefrist von sechs Wochen
    von diesem Tag; ein Beispiel: Kenntnis am Freitag 4. Dezember 2026, Ende Freitag 15. Jänner 2027, die Beschwerde am 15. Jänner ist
    rechtzeitig, am 16. Jänner verspätet. -/
theorem zwangsgewalt_ab_kenntnis_beispiel :
    zulaessigkeit kalender2026 .zwangsgewalt false (fristbeginn (.z3 (some (tagNr 2026 12 4)) .keine)) (tagNr 2027 1 15) = .zulaessig ∧
    zulaessigkeit kalender2026 .zwangsgewalt false (fristbeginn (.z3 (some (tagNr 2026 12 4)) .keine)) (tagNr 2027 1 16) = .verspaetet ∧
    zulaessigkeit kalender2026 .zwangsgewalt false (fristbeginn (.z3 (some (tagNr 2026 12 4)) .besteht)) (tagNr 2027 1 16) =
      .nichtZugestellt := by
  decide

/-! ## Säumnisbeschwerde (§ 8 VwGVG) -/

/-- § 8 Abs 1 Satz 1 und 2, Abs 2 VwGVG: Letzter Tag der Entscheidungsfrist der Behörde. Die Frist
    beginnt, wenn der Antrag bei der Stelle eingelangt ist, und dauert `monate` (sechs, wenn gesetzlich
    nichts anderes vorgesehen ist); die Zeiten nach Abs 2 (`nichtEingerechnet` Tage) zählen nicht mit.
    Die Verschiebung nach § 33 Abs 2 AVG ist Analogie zu VwGH Fr 2025/20/0024.
    @key p8/abs1/satz2 -/
def entscheidungsfristEnde (k : Kalender) (eingelangt : Datum) (monate nichtEingerechnet : Nat) : Tag :=
  verschiebe k maxVerschiebung ((plusMonate eingelangt monate).toTag + nichtEingerechnet)

/-- § 8 Abs 1 Satz 1 VwGVG: Die Säumnisbeschwerde kann erst erhoben werden, wenn die Behörde nicht
    innerhalb der Frist entschieden hat, also frühestens am Tag nach dem Fristende.
    @key p8/abs1/satz1 -/
def saeumnisErhebbar (k : Kalender) (eingelangt : Datum) (monate nichtEingerechnet : Nat)
    (entschieden : Bool) (heute : Tag) : Bool :=
  !entschieden && decide (entscheidungsfristEnde k eingelangt monate nichtEingerechnet < heute)

/-- Der Ausgang einer Säumnisbeschwerde, soweit § 8 ihn bindet. -/
inductive SaeumnisAusgang where
  /-- Noch nicht erhebbar (Frist läuft oder Behörde hat entschieden). -/
  | nichtErhebbar
  /-- Abzuweisen: die Verzögerung beruht nicht überwiegend auf Verschulden der Behörde (Satz 3). -/
  | abzuweisen
  /-- Nicht abzuweisen: überwiegendes Verschulden der Behörde (das Weitere regelt § 28 VwGVG). -/
  | nichtAbzuweisen
  deriving DecidableEq, Repr

/-- § 8 Abs 1 VwGVG: Ausgang der Säumnisbeschwerde. Ob die Verzögerung überwiegend auf Verschulden
    der Behörde beruht, ist eine Wertung und Parameter.
    @key p8/abs1/satz3 -/
def saeumnisAusgang (erhebbar ueberwiegendesVerschulden : Bool) : SaeumnisAusgang :=
  if !erhebbar then .nichtErhebbar
  else if ueberwiegendesVerschulden then .nichtAbzuweisen else .abzuweisen

/-- Befund: Vor dem rechnerischen Ablauf der Frist ist die Säumnisbeschwerde nicht erhebbar. -/
theorem saeumnis_nicht_vor_fristende (k : Kalender) (e : Datum) (m n : Nat) (ent : Bool) (heute : Nat)
    (h : heute ≤ (plusMonate e m).toTag + n) : saeumnisErhebbar k e m n ent heute = false := by
  have hv := verschiebe_nie_frueher k maxVerschiebung ((plusMonate e m).toTag + n)
  simp only [saeumnisErhebbar, entscheidungsfristEnde]
  have : ¬ (verschiebe k maxVerschiebung ((plusMonate e m).toTag + n) < heute) :=
    Nat.not_lt.mpr (Nat.le_trans h hv)
  simp [this]

/-- Beispiele (alle Ausgänge). Antrag eingelangt am 4. Dezember 2026, Entscheidungsfrist sechs
    Monate: Ende am Freitag 4. Juni 2027, also frühestens am 5. Juni (Samstag, im Beispiel der
    Montag 7. Juni) erhebbar; dann wird abgewiesen, wenn kein überwiegendes Verschulden der Behörde
    vorliegt. Sind 30 Tage nach § 8 Abs 2 nicht eingerechnet (etwa ein Vorfrageverfahren), ist die
    Beschwerde am 7. Juni noch nicht erhebbar. Hat die Behörde entschieden, geht es nicht. -/
theorem saeumnis_beispiele :
    let a : Datum := ⟨2026, 12, 4⟩
    saeumnisErhebbar kalender2026 a 6 0 false (tagNr 2027 6 4) = false ∧
    saeumnisErhebbar kalender2026 a 6 0 false (tagNr 2027 6 7) = true ∧
    saeumnisErhebbar kalender2026 a 6 30 false (tagNr 2027 6 7) = false ∧
    saeumnisErhebbar kalender2026 a 6 0 true (tagNr 2027 6 7) = false ∧
    saeumnisAusgang false true = .nichtErhebbar ∧
    saeumnisAusgang true false = .abzuweisen ∧
    saeumnisAusgang true true = .nichtAbzuweisen := by
  decide

/-- § 8 Abs 1 Satz 1 VwGVG: Die Dauer der Entscheidungsfrist in Monaten: sechs, wenn gesetzlich keine kürzere oder längere Frist vorgesehen
    ist (`gesetzlich`), sonst die gesetzliche.
    @key p8/abs1/satz1 -/
def entscheidungsfristMonate (gesetzlich : Option Nat) : Nat :=
  match gesetzlich with
  | some m => m
  | none => 6

/-- § 8 Abs 2 Satz 1, Z 1 und 2 VwGVG: Die nicht eingerechnete Zeit in Tagen: die Aussetzung bis zur rechtskräftigen Entscheidung einer
    Vorfrage (Z 1) und die Zeit eines Verfahrens vor dem Verwaltungsgerichtshof, dem Verfassungsgerichtshof oder dem Gerichtshof der
    Europäischen Union (Z 2).
    @key p8/abs2/satz1
    @key p8/abs2/z1
    @key p8/abs2/z2 -/
def nichtEingerechnet (vorfrageTage hoechstgerichtTage : Nat) : Nat := vorfrageTage + hoechstgerichtTage

/-- Beispiele (§ 8 Abs 1 und 2): Ohne gesetzliche Frist sechs Monate, mit gesetzlicher die gesetzliche; 10 Tage Vorfrage und 20 Tage
    Höchstgericht ergeben dieselbe Frist wie 30 Tage insgesamt. -/
theorem entscheidungsfrist_monate_beispiele :
    entscheidungsfristMonate none = 6 ∧ entscheidungsfristMonate (some 3) = 3 ∧ entscheidungsfristMonate (some 12) = 12 := by
  decide

/-- Befund (§ 8 Abs 2): Die beiden Zeiten werden zusammengezählt. -/
theorem nicht_eingerechnet_beispiel :
    nichtEingerechnet 10 20 = 30 ∧ nichtEingerechnet 0 0 = 0 ∧
    saeumnisErhebbar kalender2026 ⟨2026, 12, 4⟩ 6 (nichtEingerechnet 10 20) false (tagNr 2027 6 7) = false := by
  decide

/-! ## Aufschiebende Wirkung (§ 13 VwGVG) -/

/-- § 13 Abs 1 und 2 VwGVG: Hat die Beschwerde aufschiebende Wirkung? Nur für die Beschwerde gegen
    einen Bescheid (Art 130 Abs 1 Z 1 B-VG) regelt Abs 1 das: rechtzeitig und zulässig, und die Behörde
    hat die aufschiebende Wirkung nicht mit Bescheid ausgeschlossen (Abs 2). Für andere Beschwerden
    sagt § 13 Abs 1 nichts, das Modell antwortet `none` (nicht „nein“).
    @key p13/abs1 -/
def aufschiebendeWirkung (art : Art) (z : Zulaessigkeit) (ausgeschlossen : Bool) : Option Bool :=
  match art with
  | .bescheid => some (decide (z = .zulaessig) && !ausgeschlossen)
  | _ => none

/-- Befund: Die rechtzeitige, zulässige Beschwerde gegen einen Bescheid hat aufschiebende Wirkung, außer
    die Behörde hat sie ausgeschlossen; verspätet nie. -/
theorem aufschiebende_wirkung_beispiele :
    aufschiebendeWirkung .bescheid .zulaessig false = some true ∧
    aufschiebendeWirkung .bescheid .zulaessig true = some false ∧
    aufschiebendeWirkung .bescheid .verspaetet false = some false ∧
    aufschiebendeWirkung .bescheid .nichtZugestellt false = some false ∧
    aufschiebendeWirkung .zwangsgewalt .zulaessig false = none := by
  decide

/-- § 13 Abs 2 Satz 1 VwGVG: Die Behörde kann die aufschiebende Wirkung mit Bescheid ausschließen, wenn nach Abwägung der berührten
    Interessen der vorzeitige Vollzug wegen Gefahr im Verzug dringend geboten ist (`dringendGeboten`, Wertung). Ohne Bescheid ist der
    Ausschluss nicht möglich.
    @key p13/abs2/satz1 -/
def ausschlussMoeglich (mitBescheid : Bool) (dringendGeboten : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool mitBescheid) dringendGeboten

/-- Beispiele (Abs 2): Mit Bescheid und dringend geboten: möglich; ohne Bescheid: nein, auch wenn dringend; offene Dringlichkeit: offen;
    feststehend nicht geboten: nein. -/
theorem ausschluss_beispiele :
    ausschlussMoeglich true .ja = .ja ∧ ausschlussMoeglich false .ja = .nein ∧ ausschlussMoeglich true .offen = .offen ∧
    ausschlussMoeglich true .nein = .nein ∧ ausschlussMoeglich false .offen = .nein := by
  decide

/-- § 13 Abs 3 VwGVG: Die Behörde kann einen Bescheid nach Abs 2 von Amts wegen oder auf Antrag aufheben oder abändern, wenn sich der
    maßgebliche Sachverhalt so geändert hat, dass die neuerliche Beurteilung einen anderslautenden Bescheid zur Folge hätte
    (`anderslautend`, Wertung). Es muss ein Bescheid nach Abs 2 vorliegen (`hatAbs2Bescheid`); der Antrag ist nicht Voraussetzung.
    @key p13/abs3 -/
def aenderungAbs3Moeglich (hatAbs2Bescheid : Bool) (anderslautend : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool hatAbs2Bescheid) anderslautend

/-- Beispiele (Abs 3). -/
theorem aenderung_abs3_beispiele :
    aenderungAbs3Moeglich true .ja = .ja ∧ aenderungAbs3Moeglich false .ja = .nein ∧
    aenderungAbs3Moeglich true .nein = .nein ∧ aenderungAbs3Moeglich true .offen = .offen := by
  decide

/-- § 13 Abs 4 Satz 1 VwGVG: Die Beschwerde gegen den Ausschluss der aufschiebenden Wirkung hat keine aufschiebende Wirkung.
    @key p13/abs4/satz1 -/
def beschwerdeGegenAusschlussHatWirkung : Bool := false

/-- Befund (Abs 4 Satz 1): Keine aufschiebende Wirkung der Beschwerde gegen den Ausschluss. -/
theorem keine_wirkung_gegen_ausschluss : beschwerdeGegenAusschlussHatWirkung = false := rfl

/-- § 13 Abs 4 Satz 2 VwGVG: Die Behörde hat die Beschwerde unter Anschluss der Akten unverzüglich vorzulegen, sofern sie nicht als
    verspätet oder unzulässig zurückzuweisen ist. Pflicht (`ja`), keine Pflicht (`nein`) oder offen.
    @key p13/abs4/satz2 -/
def vorlagepflicht (verspaetet unzulaessig : Wertung) : Wertung :=
  Wertung.nicht (Wertung.oder verspaetet unzulaessig)

/-- Beispiele (Abs 4 Satz 2). -/
theorem vorlagepflicht_beispiele :
    vorlagepflicht .nein .nein = .ja ∧ vorlagepflicht .ja .nein = .nein ∧ vorlagepflicht .nein .ja = .nein ∧
    vorlagepflicht .nein .offen = .offen ∧ vorlagepflicht .ja .offen = .nein := by
  decide

/-! ## Wiedereinsetzung in die Beschwerdefrist (§ 33 VwGVG) -/

/-- § 33 Abs 1 und 3 VwGVG: Die Wiedereinsetzung gegen die Versäumung der Beschwerdefrist hat im Modell
    dieselben Voraussetzungen wie § 71 Abs 1 Z 1, Abs 2, 3 AVG (zwei Wochen ab Wegfall des Hindernisses,
    Handlung nachholen). Für den Grund „Belehrungsmangel“ (§ 71 Abs 1 Z 2 AVG) kennt § 33 Abs 1 VwGVG
    keinen ausdrücklichen Tatbestand; das Modell sagt dann `none` (offen). Ein minderer Grad des Versehens hindert die Bewilligung nicht
    (Abs 1 Satz 2, über `Bescheid.grundTraegt`); die versäumte Handlung ist gleichzeitig nachzuholen (Abs 3 Schlussteil Satz 2, über
    `Bescheid.Antrag.nachgeholt`); gegen die Versäumung der Frist zur Stellung des Wiedereinsetzungsantrags gibt es keine
    Wiedereinsetzung (Abs 6, über `Bescheid.Antrag.versaeumteFristIstWiedereinsetzungsfrist`).
    @key p33/abs1/satz1
    @key p33/abs1/satz2
    @key p33/abs3/satz1
    @key p33/abs3/s1/satz2
    @key p33/abs6 -/
def wiedereinsetzung (k : Kalender) (a : Bescheid.Antrag) : Option Bescheid.Ausgang :=
  match a.grund with
  | .belehrungsmangel _ => none
  | .ereignis .. => some (Bescheid.entscheide k a)

/-- Beispiele: Der Bescheid wurde hinterlegt, ohne dass die Verständigung den Empfänger erreichte; das
    Hindernis (die Unkenntnis von der Zustellung) fiel am 4. Dezember 2026 weg; der Antrag am 18. Dezember samt nachgeholter Beschwerde wird
    bewilligt; ein Antrag auf den Belehrungsmangel allein bleibt offen. -/
example :
    wiedereinsetzung kalender2026
      { grund := .ereignis true true .keines, wegfall := tagNr 2026 12 4,
        antragTag := tagNr 2026 12 18, rechtsnachteil := .ja } = some .zuBewilligen ∧
    wiedereinsetzung kalender2026
      { grund := .belehrungsmangel .fehlt, wegfall := tagNr 2026 12 4,
        antragTag := tagNr 2026 12 18 } = none := by
  decide


/-- Befund (§ 33 Abs 1 Satz 2 und Abs 6): Ein minderer Grad des Versehens hindert die Bewilligung nicht, ein gröberes Verschulden schon; gegen
    die Versäumung der Frist zur Stellung des Wiedereinsetzungsantrags gibt es keine Wiedereinsetzung. -/
theorem minderer_grad_und_wiedereinsetzungsfrist :
    wiedereinsetzung kalender2026
      { grund := .ereignis true true .mindererGrad, wegfall := tagNr 2026 12 4,
        antragTag := tagNr 2026 12 18, rechtsnachteil := .ja } = some .zuBewilligen ∧
    wiedereinsetzung kalender2026
      { grund := .ereignis true true .grob, wegfall := tagNr 2026 12 4,
        antragTag := tagNr 2026 12 18, rechtsnachteil := .ja } = some .keinGrund ∧
    wiedereinsetzung kalender2026
      { grund := .ereignis true true .keines, wegfall := tagNr 2026 12 4,
        antragTag := tagNr 2026 12 18, rechtsnachteil := .ja, versaeumteFristIstWiedereinsetzungsfrist := true } =
      some .keineWiedereinsetzungGegenWiedereinsetzungsfrist := by
  decide

/-! ### Zuständigkeit und Form, Gründe bei Vorlageantrag und Ausfertigungsantrag (Abs 2, 3, 4, 4a) -/

/-- Die Entscheidungsstelle, bei der oder die über den Antrag entscheidet. -/
inductive Entscheidungsstelle where
  /-- Die Behörde. -/
  | behoerde
  /-- Das Verwaltungsgericht. -/
  | verwaltungsgericht
  deriving DecidableEq, Repr

/-- Der Stand des Beschwerdeverfahrens für die Zuständigkeit. -/
inductive Verfahrensstand where
  /-- Die Beschwerde ist der Behörde noch nicht vorgelegt. -/
  | vorVorlage
  /-- Die Beschwerde ist vorgelegt, die Mitteilung über die Vorlage ist den Parteien noch nicht zugestellt. -/
  | nachVorlageVorMitteilung
  /-- Die Beschwerde ist vorgelegt und die Mitteilung zugestellt. -/
  | nachMitteilung
  deriving DecidableEq, Repr

/-- § 33 Abs 3 Satz 1 und Abs 4 Satz 1 und 3 VwGVG: Bis zur Vorlage der Beschwerde ist die Behörde zuständig und entscheidet mit Bescheid, ab der
    Vorlage das Verwaltungsgericht mit Beschluss. Ein ab Vorlage vor Zustellung der Mitteilung bei der Behörde gestellter Antrag gilt als
    beim Verwaltungsgericht gestellt (`gestelltBeiBehoerde`; er ist diesem unverzüglich vorzulegen).
    @key p33/abs4/satz1
    @key p33/abs4/satz3 -/
def zustaendigeStelle : Verfahrensstand → Entscheidungsstelle
  | .vorVorlage => .behoerde
  | .nachVorlageVorMitteilung => .verwaltungsgericht
  | .nachMitteilung => .verwaltungsgericht

/-- Die Form der Entscheidung über den Antrag (Abs 4). -/
inductive Entscheidungsform where
  /-- Bescheid der Behörde. -/
  | bescheid
  /-- Beschluss des Verwaltungsgerichts. -/
  | beschluss
  deriving DecidableEq, Repr

/-- Die Form der Entscheidung je nach Entscheidungsstelle (Abs 4 Satz 1 und 3). -/
def entscheidungsform : Entscheidungsstelle → Entscheidungsform
  | .behoerde => .bescheid
  | .verwaltungsgericht => .beschluss

/-- Befund (Abs 3 Satz 1 und Abs 4 Satz 1 und 3): Die Zuständigkeit wechselt mit der Vorlage; die Form folgt der Entscheidungsstelle. -/
theorem entscheidung_abs4_beispiele :
    zustaendigeStelle .vorVorlage = .behoerde ∧ zustaendigeStelle .nachVorlageVorMitteilung = .verwaltungsgericht ∧
    zustaendigeStelle .nachMitteilung = .verwaltungsgericht ∧
    entscheidungsform (zustaendigeStelle .vorVorlage) = .bescheid ∧
    entscheidungsform (zustaendigeStelle .nachVorlageVorMitteilung) = .beschluss := by
  decide

/-- § 33 Abs 3 Satz 1 zweiter Halbsatz VwGVG: Ein ab Vorlage vor Zustellung der Mitteilung bei der Behörde gestellter Antrag gilt als beim
    Verwaltungsgericht gestellt. -/
def giltAlsBeimVerwaltungsgerichtGestellt (stand : Verfahrensstand) (gestelltBei : Entscheidungsstelle) : Bool :=
  decide (stand = .nachVorlageVorMitteilung) && decide (gestelltBei = .behoerde)

/-- Beispiele (Abs 3 Satz 1): Nur im Zeitraum nach der Vorlage vor der Mitteilung gilt der bei der Behörde gestellte Antrag als beim
    Verwaltungsgericht gestellt. -/
theorem stelle_beispiele :
    giltAlsBeimVerwaltungsgerichtGestellt .nachVorlageVorMitteilung .behoerde = true ∧
    giltAlsBeimVerwaltungsgerichtGestellt .vorVorlage .behoerde = false ∧
    giltAlsBeimVerwaltungsgerichtGestellt .nachMitteilung .behoerde = false ∧
    giltAlsBeimVerwaltungsgerichtGestellt .nachVorlageVorMitteilung .verwaltungsgericht = false := by
  decide

/-- Der Grund der Wiedereinsetzung gegen die Versäumung der Vorlageantragsfrist (Abs 2). -/
inductive VorlageantragGrund where
  /-- Die Beschwerdevorentscheidung räumte fälschlich ein Rechtsmittel ein, und die Partei ergriff es. -/
  | rechtsmittelFaelschlichEingeraeumt
  /-- Keine Belehrung zur Stellung eines Vorlageantrags. -/
  | keineBelehrung
  /-- Keine Frist zur Stellung eines Vorlageantrags. -/
  | keineFrist
  /-- Die Angabe, dass kein Rechtsmittel zulässig sei. -/
  | keinRechtsmittelAngegeben
  /-- Ein anderer Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- § 33 Abs 2 VwGVG: Die Wiedereinsetzung wegen Versäumung der Vorlageantragsfrist ist „auch dann“ zu bewilligen, wenn die
    Beschwerdevorentscheidung einen der vier genannten Mängel hatte (`some true`); für einen anderen Grund sagt Abs 2 nichts
    (`none`; Abs 1 bleibt unberührt).
    @key p33/abs2 -/
def vorlageantragWiedereinsetzung : VorlageantragGrund → Option Bool
  | .andererGrund => none
  | _ => some true

/-- Beispiele (Abs 2). -/
theorem vorlageantrag_grund_beispiele :
    vorlageantragWiedereinsetzung .rechtsmittelFaelschlichEingeraeumt = some true ∧ vorlageantragWiedereinsetzung .keineBelehrung = some true ∧
    vorlageantragWiedereinsetzung .keineFrist = some true ∧ vorlageantragWiedereinsetzung .keinRechtsmittelAngegeben = some true ∧
    vorlageantragWiedereinsetzung .andererGrund = none := by
  decide

/-- Der Fall, in dem die Frist für den Antrag nach Abs 2 oder 4a beginnt (Z 1 und Z 2). -/
inductive WiedereinsetzungsBeginn where
  /-- Z 1: Zustellung der Entscheidung, die das Rechtsmittel als unzulässig zurückgewiesen hat. -/
  | zurueckweisungZugestellt (tag : Tag)
  /-- Z 2: Kenntnis von der Zulässigkeit des Antrags (auf Vorlage bzw. auf Ausfertigung). -/
  | kenntnisZulaessigkeit (tag : Tag)
  deriving DecidableEq, Repr

/-- § 33 Abs 3 Satz 2 mit Z 1 und 2 sowie Abs 4a Satz 2 mit Z 1 und 2 VwGVG: Der Antrag ist binnen zwei Wochen nach der Zustellung der
    zurückweisenden Entscheidung bzw. nach der Kenntnis von der Zulässigkeit zu stellen; Ende der Frist.
    @key p33/abs3/satz2
    @key p33/abs3/z1
    @key p33/abs3/z2
    @key p33/abs4a/satz2
    @key p33/abs4a/z1
    @key p33/abs4a/z2 -/
def antragsfristEnde (k : Kalender) : WiedereinsetzungsBeginn → Tag
  | .zurueckweisungZugestellt t => fristEndeWochen k t 2
  | .kenntnisZulaessigkeit t => fristEndeWochen k t 2

/-- Beispiele (Abs 3 Satz 2, Abs 4a Satz 2, beide Zweige und beidseitig): Zustellung am Freitag 4. Dezember 2026: Ende Freitag
    18. Dezember 2026; ein Antrag an diesem Tag ist rechtzeitig, am nächsten nicht. -/
theorem abs3_frist_beispiele :
    antragsfristEnde kalender2026 (.zurueckweisungZugestellt (tagNr 2026 12 4)) = tagNr 2026 12 18 ∧
    antragsfristEnde kalender2026 (.kenntnisZulaessigkeit (tagNr 2026 12 4)) = tagNr 2026 12 18 ∧
    decide (tagNr 2026 12 18 ≤ antragsfristEnde kalender2026 (.kenntnisZulaessigkeit (tagNr 2026 12 4))) = true ∧
    decide (tagNr 2026 12 19 ≤ antragsfristEnde kalender2026 (.kenntnisZulaessigkeit (tagNr 2026 12 4))) = false := by
  decide

/-- § 33 Abs 3 Schlussteil Satz 1 und Abs 4a Schlussteil Satz 1 und 3 VwGVG: Der Antrag nach Abs 2 ist bei der Behörde zu stellen, der
    Antrag nach Abs 4a beim Verwaltungsgericht; über den Antrag nach Abs 4a entscheidet das Verwaltungsgericht.
    @key p33/abs3/s1/satz1
    @key p33/abs4a/s1/satz1
    @key p33/abs4a/s1/satz3 -/
def stelleFuerAntrag (ausfertigungsantrag : Bool) : Entscheidungsstelle :=
  if ausfertigungsantrag then .verwaltungsgericht else .behoerde

/-- Der Grund der Wiedereinsetzung gegen die Versäumung der Frist für den Antrag auf Ausfertigung (Abs 4a). -/
inductive AusfertigungGrund where
  /-- Auf das Erfordernis des Antrags wurde nicht hingewiesen. -/
  | keinHinweis
  /-- Die zur Verfügung stehende Frist war nicht angeführt. -/
  | fristNichtAngefuehrt
  /-- Ein anderer Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- § 33 Abs 4a Satz 1 VwGVG: Die Wiedereinsetzung wegen Versäumung der Frist für den Antrag auf Ausfertigung (§ 29 Abs 4) ist „auch dann“ zu
    bewilligen, wenn auf das Erfordernis des Antrags nicht hingewiesen wurde oder die Frist nicht angeführt war (`some true`); für andere
    Gründe sagt Abs 4a nichts (`none`).
    @key p33/abs4a/satz1 -/
def ausfertigungWiedereinsetzung : AusfertigungGrund → Option Bool
  | .andererGrund => none
  | _ => some true

/-- § 33 Abs 4a Satz 2 und Schlussteil Satz 2 VwGVG: Der Antrag auf Wiedereinsetzung gegen die Versäumung der Ausfertigungsfrist ist
    möglich, wenn er binnen zwei Wochen (am Fristende noch rechtzeitig) gestellt und die versäumte Handlung gleichzeitig nachgeholt
    wird (`nachgeholt`).
    @key p33/abs4a/s1/satz2 -/
def ausfertigungAntragMoeglich (k : Kalender) (beginn : WiedereinsetzungsBeginn) (antragTag : Tag) (nachgeholt : Bool) : Bool :=
  decide (antragTag ≤ antragsfristEnde k beginn) && nachgeholt

/-- Beispiele (Abs 4a, Stellen, Gründe und Nachholung). -/
theorem abs4a_beispiele :
    stelleFuerAntrag false = .behoerde ∧ stelleFuerAntrag true = .verwaltungsgericht ∧
    ausfertigungWiedereinsetzung .keinHinweis = some true ∧ ausfertigungWiedereinsetzung .fristNichtAngefuehrt = some true ∧
    ausfertigungWiedereinsetzung .andererGrund = none ∧
    ausfertigungAntragMoeglich kalender2026 (.kenntnisZulaessigkeit (tagNr 2026 12 4)) (tagNr 2026 12 18) true = true ∧
    ausfertigungAntragMoeglich kalender2026 (.kenntnisZulaessigkeit (tagNr 2026 12 4)) (tagNr 2026 12 19) true = false ∧
    ausfertigungAntragMoeglich kalender2026 (.kenntnisZulaessigkeit (tagNr 2026 12 4)) (tagNr 2026 12 18) false = false := by
  decide

end AustrianLawLean.VwGVG.Beschwerde
