import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.ErsatzerbschaftRegeln

/-!
# Vermächtnis: Unmöglichkeit, Gattungsvermächtnis, Wahl, bestimmte Sache und Erwerb durch den Vermächtnisnehmer (§§ 652, 654, 656 bis 661 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Erbrecht: § 652 (`NOR40172888`, „Ersatz- und Nachvermächtnis“), § 654 (`NOR40172890`, „Unmöglichkeit“), § 656 (`NOR40172891`, „Gattungsvermächtnisse“), § 657 (`NOR40172892`), § 658 (`NOR40172893`), § 659 (`NOR40172894`), § 660 (`NOR40172895`, „Vermächtnis einer bestimmten Sache“), § 661 (`NOR40172896`). Das Vermächtnis der Forderung, der Schuld und der fremden Sache (§§ 662 bis 666) steht in `ABGB.VermaechtnisFremdeSacheSchuld`; Voraus- und Hineinvermächtnis, Untervermächtnis und Verteilung (§§ 647 bis 651, 653) in `ABGB.TestamentVermaechtnis`; die Ersatz- und Nacherbschaft, die § 652 für sinngemäß anwendbar erklärt, in `ABGB.ErsatzerbschaftRegeln`, `ABGB.NacherbschaftVorerbe` und `ABGB.NacherbschaftAuslegungErloeschen`.

Zitate:
* **§ 652 ABGB:** „Es kann auch ein Ersatz- oder Nachvermächtnis angeordnet werden; die Bestimmungen des Zehnten Hauptstücks sind darauf sinngemäß anzuwenden.“
* **§ 654 ABGB:** „Ist die Leistung des Vermächtnisses ohne Verschulden des Vermächtnisschuldners oder eines Dritten unmöglich, so erhält der Vermächtnisnehmer keinen Ersatz. Werden aber verkehrsfähige Sachen vermacht, die der Vermächtnisnehmer aus rechtlichen Gründen nicht erwerben kann, so gebührt ihm der Verkehrswert.“
* **§ 656 ABGB:** „Wenn eine oder mehrere Sachen einer Gattung ohne eine nähere Bestimmung vermacht werden und sich mehrere solche Sachen in der Verlassenschaft befinden, kann die Wahl dem Erben, einem Dritten oder dem Vermächtnisnehmer überlassen werden. Im Zweifel steht dem Erben die Wahl zu. Der Erbe und der Dritte müssen ein Stück wählen, das unter Beachtung des letzten Willens den Bedürfnissen des Vermächtnisnehmers entspricht. Der Vermächtnisnehmer kann auch das beste Stück wählen.“
* **§ 657 ABGB:** „Wenn eine oder mehrere Sachen einer Gattung nach dem Willen des Verstorbenen dessen Eigentum entstammen sollen, sich aber nicht in der Verlassenschaft befinden, ist das Vermächtnis ungültig. Finden sie sich nicht in der bestimmten Zahl, so muss sich der Vermächtnisnehmer mit den vorhandenen begnügen.“
* **§ 658 ABGB:** „(1) Wenn hingegen solche Sachen nach dem Willen des Verstorbenen nicht ausdrücklich aus seinem Eigentum stammen sollen und sich nicht in der Verlassenschaft befinden, muss sie der Erbe dem Vermächtnisnehmer in einer dessen Bedürfnissen entsprechenden Eigenschaft verschaffen. (2) Ein Geldvermächtnis verpflichtet den Erben zur Zahlung der bestimmten Summe ohne Rücksicht darauf, ob Bargeld in der Verlassenschaft vorhanden ist oder nicht.“
* **§ 659 ABGB:** „Kann oder will der Dritte oder der wahlberechtigte Vermächtnisnehmer nicht wählen, so hat das Gericht das Vermächtnis mit Rücksicht auf die Bedürfnisse des Vermächtnisnehmers zu bestimmen.“
* **§ 660 ABGB:** „(1) Der Vermächtnisnehmer kann die Erfüllung des Vermächtnisses einer bestimmten Sache nicht zugleich in Natur und dem Wert nach verlangen, auch wenn der Verstorbene ihm diese Sache mehrfach, sei dies in einer oder in mehreren letztwilligen Verfügungen, vermacht hat. Andere Vermächtnisse, die eine Sache derselben Art oder denselben Betrag betreffen, gebühren dem Vermächtnisnehmer im Zweifel so oft, wie sie der Verstorbene wiederholt hat. (2) Wie beim Gattungsvermächtnis kann auch einem Erben, Vermächtnisnehmer oder Dritten die Wahl überlassen werden, aus mehreren bestimmten Sachen auszuwählen.“
* **§ 661 ABGB:** „Das Vermächtnis ist ungültig, wenn die vermachte Sache im Zeitpunkt der Errichtung der letztwilligen Verfügung schon im Eigentum des Vermächtnisnehmers stand. Hat er sie später erworben, so gebührt ihm der Verkehrswert. Wenn er sie aber vom Verstorbenen vor dessen Tod unentgeltlich erhalten hat, gilt das Vermächtnis als aufgehoben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 652 (34 Treffer): die ersten zehn gelesen; § 656 (2 Treffer), § 657 (1 Treffer) und § 658 (3 Treffer): alle gelesen; § 654, § 659, § 660 und § 661: je 0 Treffer. Nicht abgefragt: die übrigen Treffer zu § 652, VwGH und VfGH.
* **§ 658, OGH RS0012607** (`ECLI:AT:OGH0002:1952:RS0012607`, 5 Entscheidungen, zuletzt 2017): »Geldvermächtnisse sind in der Regel Gattungsvermächtnisse. Hat der Erblasser einen bestimmten Geldbetrag aus einem näher bestimmten Teil seines Vermögens vermacht und wird der Betrag derart im Nachlaß nicht vorgefunden, so ist das Vermächtnis wirkungslos und kann nicht aus einem anderen Vermögensteil verlangt werden; § 658 ABGB ist unanwendbar.« Siehe Spannungen.
* **§ 656, OGH RS0012612** (`ECLI:AT:OGH0002:1974:RS0012612`, 6 Entscheidungen, zuletzt 2018): »Zur Gültigkeit eines Vermächtnisses ist, wie dies aus dem Gesetz mehrfach ( §§ 656, 658, 659, 665 ABGB ) hervorgeht, nicht erforderlich, daß der Vermächtnisgegenstand fest bestimmt ist, sondern es genügt, wenn er bestimmtbar ist.« **RS0012605** (`ECLI:AT:OGH0002:1965:RS0012605`): Zum Wahlrecht des Legatars beim Gattungsvermächtnis (nur Leitsatz gelesen, kein Wortlaut).
* **§ 658, OGH RS0012236** (`ECLI:AT:OGH0002:1975:RS0012236`, 6 Entscheidungen, zuletzt 2025): »Nur ein Vermächtnis liegt vor, wenn der Erblasser bloß über Teile seines vorhandenen oder vermeintlichen Vermögens verfügen will und/oder in dieser Absicht die Verschaffung fremder Sachen aufträgt ( §§ 658, 662 ABGB ).« **RS0015286** (`ECLI:AT:OGH0002:1955:RS0015286`): Eine in der Legatsordnung auferlegte Verpflichtung, einer Großmutter eine kostenlose Wohnung zur Verfügung zu stellen, sei ein Sublegat; auch wenn eine sofort beziehbare Wohnung nicht vorhanden sei, sei sie »in einer deren Bedürfnissen angemessenen Eigenschaft zu beschaffen«. Nicht modelliert (Abgrenzung Auflage, Bedingung).
* **§ 652, OGH RS0107196** (`ECLI:AT:OGH0002:1997:RS0107196`, 13 Entscheidungen, zuletzt 2026): Bei einem „uneigentlichen Nachlegat“ gelte § 652 sinngemäß, damit seien die §§ 604 bis 617 anzuwenden, »soweit sich aus der Natur des Vermächtnisses nichts anderes ergibt«. **RS0007574** (`ECLI:AT:OGH0002:1987:RS0007574`, 11 Entscheidungen, zuletzt 2020): Dem uneigentlichen Nachlegatar stehe anders als dem Nacherben gegen den belasteten Erben nur ein schuldrechtlicher Herausgabeanspruch zu. **RS0015275** (`ECLI:AT:OGH0002:1955:RS0015275`): Bei einem Vermächtnis mit fideikommissarischer Substitution könne im Gegensatz zur Nacherbschaft die Bestimmung des Bedachten auch durch einen Dritten erfolgen. **RS0125473** (`ECLI:AT:OGH0002:2009:RS0125473`): Ein durch ein Nachvermächtnis belastetes Vermächtnis sei gegenüber einem unbelasteten ein „Aliud“. **RS0012593** (`ECLI:AT:OGH0002:1979:RS0012593`): Zum Erwerb des Nachvermächtnisses bedürfe es ebensowenig der Annahmeerklärung wie zum Erwerb des Vermächtnisses. Nicht modelliert (siehe Nicht modelliert).
* **§ 652, OGH RS0153209** (`ECLI:AT:OGH0002:2026:RS0153209`, 2Ob113/26w, 15. 9. 2026): »Den für die Pflichtteilsberechnung maßgeblichen Nachlass bilden auf Aktivseite nur die frei vererblichen Vermögenswerte des Erblassers im Todeszeitpunkt.« **RS0153210** (`ECLI:AT:OGH0002:2026:RS0153210`): Der Pflichtteil nach dem mit einem uneigentlichen Nachlegat belasteten Erben sei ohne Einbeziehung des Vermögenswerts zu berechnen, der Gegenstand des Nachlegats ist. Nicht modelliert (Pflichtteil: `ABGB.Erbrecht`). **RS0107757**, **RS0005997**: Nachvermächtnis, Untervermächtnis, Rechtsweg: gelesen.

## Spannungen

### § 658 Abs 2: Der Wortlaut verpflichtet zur Zahlung ohne Rücksicht auf vorhandenes Bargeld, die Rechtsprechung nimmt das Vermächtnis aus einem bestimmten Vermögensteil aus
**Art:** Einschränkung

**Wortlaut:** § 658 Abs 2 „Ein Geldvermächtnis verpflichtet den Erben zur Zahlung der bestimmten Summe ohne Rücksicht darauf, ob Bargeld in der Verlassenschaft vorhanden ist oder nicht.“ (`NOR40172893`)

**Rechtsprechung:** OGH RS0012607 (2Ob162/52 u. a., zuletzt 2Ob124/17z, 27. 7. 2017): »Hat der Erblasser einen bestimmten Geldbetrag aus einem näher bestimmten Teil seines Vermögens vermacht und wird der Betrag derart im Nachlaß nicht vorgefunden, so ist das Vermächtnis wirkungslos und kann nicht aus einem anderen Vermögensteil verlangt werden; § 658 ABGB ist unanwendbar.«

**Modell:** `geldvermaechtnis` mit der Lesart Wortlaut schuldet die Summe in jedem Fall, das Bargeld in der Verlassenschaft ist keine Eingabe (`geld_wortlaut_zahlt_summe`); mit der Lesart Rechtsprechung ist das Vermächtnis wirkungslos, wenn es aus einem bestimmten Vermögensteil vermacht und der Betrag dort nicht vorgefunden wird (`lesarten_geld_weichen_nur_ab`).

**Wortlautfragen, die das Modell offenlässt:**
* § 654 Satz 2 gegen Satz 1: Satz 2 knüpft nicht an das Fehlen eines Verschuldens an; das Modell wendet Satz 2 daher unabhängig vom Verschulden an (Eingabe). Ob bei Verschulden außerdem Schadenersatz gebührt, regelt § 654 nicht (Ausgang „keine Aussage“).
* § 654 Satz 1 „ohne Verschulden des Vermächtnisschuldners oder eines Dritten“: Ob das Verschulden des Vermächtnisnehmers selbst gemeint ist, sagt der Wortlaut nicht; das Modell nimmt es mit dem Verschulden des Dritten zusammen.
* § 656 „mehrere solche Sachen in der Verlassenschaft“: Der Wortlaut sagt nicht, was gilt, wenn nur eine solche Sache vorhanden ist (§ 657: nicht vorhanden); das Modell führt es nicht als Wahl (Ausgang „keine Aussage“).
* § 656 Satz 3, Bedürfnisse des Vermächtnisnehmers „unter Beachtung des letzten Willens“: ein unbestimmter Rechtsbegriff; das Modell führt ihn als Wertung. Die Beachtung des letzten Willens ist nicht gesondert abgebildet; sie geht in diese Wertung ein (Eingabe).
* § 656 Satz 2, im Zweifel: Das Modell nimmt als Eingabe, ob jemand als Wahlberechtigter bestimmt wurde; ohne Bestimmung wählt der Erbe. Dieses „im Zweifel“ hat keinen Willensparameter (anders § 660 Abs 1 Satz 2: Zweifelsregel).
* § 660 Abs 2 „Wie beim Gattungsvermächtnis“: Der Wortlaut sagt nur, dass die Wahl aus mehreren bestimmten Sachen einem Erben, Vermächtnisnehmer oder Dritten überlassen werden kann; er sagt nicht, ob auch das „im Zweifel“ des § 656 Satz 2 und die Bindung an die Bedürfnisse (Satz 3) oder § 659 entsprechend gelten. Das Modell nimmt die Bestimmung des Wahlberechtigten als Eingabe und gibt ohne Bestimmung bei bestimmten Sachen keine Aussage (`none`); die Zweifelsregel des § 656 Satz 2 gilt dort nur für das Gattungsvermächtnis.
* § 658 Abs 1 „in einer dessen Bedürfnissen entsprechenden Eigenschaft“ und § 659 „mit Rücksicht auf die Bedürfnisse des Vermächtnisnehmers“: Der Maßstab für die Eigenschaft der zu verschaffenden Stücke und für die gerichtliche Bestimmung ist ein unbestimmter Rechtsbegriff; das Modell zählt nur Stücke und nennt den Maßstab unter Nicht modelliert.
* § 657 Satz 2, § 658 Abs 1 „solche Sachen […] nicht in der Verlassenschaft“: Ob der Erbe nur beschaffen muss, wenn keine der vermachten Sachen vorhanden ist, oder nur die fehlenden, wenn ein Teil vorhanden ist, sagt der Wortlaut nicht ausdrücklich. Das Modell führt beide Lesarten (`lesarten_658_weichen_nur_ab`).
* § 658 Abs 1 „nicht ausdrücklich aus seinem Eigentum“ gegen § 657 „nach dem Willen des Verstorbenen dessen Eigentum entstammen sollen“: Der Wortlaut unterscheidet „ausdrücklich“ in § 658 und „nach dem Willen“ in § 657; ob der Wille ohne Ausdrücklichkeit genügt, sagt er nicht. Das Modell führt die Herkunft aus dem Eigentum als eine Eingabe (Herkunft).
* § 659, Dritter oder Vermächtnisnehmer kann oder will nicht wählen: Der Wortlaut nennt den Erben nicht; das Modell lässt für den Erben, der nicht wählen kann oder will, die Antwort offen (`gericht_nur_bei_dritten_und_nehmer`).
* § 660 Abs 1 Satz 1 „in Natur und dem Wert nach“: Der Wortlaut sagt nicht, ob der Nehmer zwischen beiden wählen kann; das Modell zählt nur, wie oft das Vermächtnis gebührt (höchstens einmal).
* § 661 Satz 2 und 3: Satz 3 beginnt mit „aber“ und sagt nicht ausdrücklich, dass er Satz 2 vorgeht, wenn der Vermächtnisnehmer die Sache später unentgeltlich vom Verstorbenen erhalten hat; das Modell liest den Satz 3 als Ausnahme von Satz 2 (`unentgeltlich_hebt_auf`).
* § 661 Satz 2 „später erworben“: Der Wortlaut sagt nicht, ob auch ein Erwerb nach dem Tod gemeint ist.

## Befunde

* **§ 654: Ist die Leistung ohne Verschulden unmöglich, gibt es keinen Ersatz; verkehrsfähige Sachen, die der Nehmer aus rechtlichen Gründen nicht erwerben kann, werden mit dem Verkehrswert ersetzt (`unmoeglich_ohne_verschulden_kein_ersatz`, `rechtlich_nicht_erwerbbar_verkehrswert`, `verschuldet_keine_aussage`).**
* **§ 656: Im Zweifel wählt der Erbe (`wahl_im_zweifel_erbe`); Erbe und Dritter müssen ein bedürfnisgerechtes Stück wählen, der Vermächtnisnehmer jedes (`nehmer_waehlt_frei`, `erbe_dritter_bedarfsgerecht`). § 660 Abs 2: Auch bei mehreren bestimmten Sachen kann die Wahl überlassen werden; ohne Bestimmung trifft der Wortlaut keine Aussage, wer wählt (`bestimmte_sachen_wahl_ueberlassen`, `bestimmte_sachen_im_zweifel_keine_aussage`).**
* **§§ 657, 658: Soll die Gattung aus dem Eigentum des Verstorbenen stammen, ist das Vermächtnis ungültig, wenn nichts vorhanden ist, sonst gebührt das Vorhandene; stammt sie nicht ausdrücklich daraus, muss der Erbe das Fehlende verschaffen (`eigentum_nichts_vorhanden_ungueltig`, `eigentum_nur_vorhandene`, `ohne_bestimmung_vollstaendig`); ein Geldvermächtnis ist nach dem Wortlaut in jedem Fall in der bestimmten Summe zu zahlen (`geld_wortlaut_zahlt_summe`).**
* **§ 659: Das Gericht bestimmt, wenn der Dritte oder der wahlberechtigte Vermächtnisnehmer nicht wählen kann oder will, beim Erben gibt das Modell keine Aussage (`gericht_nur_bei_dritten_und_nehmer`; das Modell ergibt `gericht` nur in den beiden ersten Fällen).**
* **§ 660: Eine bestimmte Sache gebührt höchstens einmal, auch wenn sie mehrfach vermacht ist (`bestimmte_sache_hoechstens_einmal`); andere Vermächtnisse gebühren im Zweifel so oft, wie sie wiederholt wurden (`andere_im_zweifel_so_oft`, `ausdruecklich_einmal`).**
* **§ 661: Stand die Sache bei Errichtung schon im Eigentum des Nehmers, ist das Vermächtnis ungültig; hat er sie später erworben, gebührt der Verkehrswert; hat er sie vom Verstorbenen unentgeltlich erhalten, ist es aufgehoben (`erwerb661_beispiele`, `unentgeltlich_hebt_auf`).**

**Annahmen:** (1) Ob die Leistung unmöglich und verschuldet ist, ob die Sache verkehrsfähig und rechtlich nicht erwerbbar ist, die Zahlen vermachter und vorhandener Sachen, die Herkunft aus dem Eigentum des Verstorbenen, die Zahl der Wiederholungen, der Zeitpunkt und die Art des Erwerbs durch den Nehmer und der Verkehrswert in Cent sind Tatsachen und Eingaben ohne Voreinstellung. (2) Ob ein Stück den Bedürfnissen des Nehmers entspricht, ist eine Wertung (ja, nein, offen). (3) „Im Zweifel“ folgt in § 660 Abs 1 Satz 2 der Zweifelsregel aus `ABGB.ErsatzerbschaftRegeln` (ein feststehender Wille geht vor; der Wille wird auf die Rechtsfolge, dass das Vermächtnis so oft gebührt, wie es wiederholt wurde, bezogen); in § 656 Satz 2 steht das „im Zweifel“ als Eingabe (ist ein Wahlberechtigter bestimmt?). (4) Ausgang `none` oder „keine Aussage“: Die Vorschrift trifft die Aussage nicht.

## Nicht modelliert

* § 652: Nur zitiert. Die Vorschrift verweist sinngemäß auf das Zehnte Hauptstück (§§ 604 bis 617: Ersatzerbschaft, Nacherbschaft; siehe die drei Module oben) und enthält selbst keine Rechenregel. Die Rechtsprechung (uneigentliches Nachlegat, RS0107196, RS0007574; Pflichtteil, RS0153209, RS0153210; Annahme, RS0012593) ist gelesen; ihre Anwendung auf die einzelnen Vorschriften ist nicht modelliert.
* § 654: Wann Unmöglichkeit vorliegt, Verschulden, Schadenersatz nach allgemeinen Regeln (`ABGB.Unmoeglichkeit`).
* § 656: Die Bedürfnisse des Vermächtnisnehmers im Einzelfall (nur als Wertung als Eingabe), die Beachtung des letzten Willens bei der Wahl, das Wahlrecht des Legatars im Einzelnen (RS0012605), das beste Stück.
* § 658 Abs 1: Der Maßstab „in einer dessen Bedürfnissen entsprechenden Eigenschaft“ für die zu verschaffenden Stücke (das Modell zählt nur Stücke).
* §§ 657, 658: Bestimmbarkeit des Vermächtnisgegenstandes (RS0012612), Abgrenzung Vermächtnis, Auflage und Bedingung (RS0012236, RS0015286), Verschaffung im Einzelnen.
* § 659: Verfahren der gerichtlichen Bestimmung und der Maßstab „mit Rücksicht auf die Bedürfnisse des Vermächtnisnehmers“.
* § 660 Abs 2: Welche Regeln des Gattungsvermächtnisses (§§ 656, 659) bei der Wahl aus bestimmten Sachen entsprechend gelten (siehe Wortlautfragen); die Wahl selbst und ihre Bindung an die Bedürfnisse sind für bestimmte Sachen nicht abgebildet.
* §§ 660, 661: Wert und Form der Erfüllung in Natur oder Wert; Verkehrswert im Einzelfall. §§ 654, 659, 660, 661: keine Rechtsprechung abgefragt gefunden (0 Treffer).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 652, 654, 656 bis 661 ABGB, OGH RS0012607, RS0012612 | `gericht_nur_bei_dritten_und_nehmer`, `lesarten_658_weichen_nur_ab`, `lesarten_geld_weichen_nur_ab`, `unentgeltlich_hebt_auf`

namespace AustrianLawLean.ABGB.VermaechtnisGattungWahl

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.ErsatzerbschaftRegeln

/-! ## Unmöglichkeit (§ 654 ABGB) -/

/-- Folge der Unmöglichkeit nach § 654. -/
inductive Folge654 where
  /-- Der Vermächtnisnehmer erhält keinen Ersatz (Satz 1). -/
  | keinErsatz
  /-- Der Vermächtnisnehmer erhält den Verkehrswert (Satz 2), in Cent. -/
  | verkehrswert (cent : Nat)
  /-- § 654 trifft keine Aussage (die Leistung ist möglich oder das Hindernis ist verschuldet). -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 654: Folge der Unmöglichkeit. Satz 2: Verkehrsfähige Sachen, die der Nehmer aus rechtlichen Gründen nicht erwerben kann, werden mit dem
    Verkehrswert ersetzt. Satz 1: Ist die Leistung ohne Verschulden des Vermächtnisschuldners oder eines Dritten unmöglich, gibt es keinen Ersatz. -/
def folge654 (leistungUnmoeglich verschuldet verkehrsfaehig rechtlichNichtErwerbbar : Bool) (verkehrswertCent : Nat) : Folge654 :=
  if verkehrsfaehig && rechtlichNichtErwerbbar then .verkehrswert verkehrswertCent
  else if leistungUnmoeglich && !verschuldet then .keinErsatz
  else .keineAussage

/-- **Befund (§ 654 Satz 1):** Ist die Leistung ohne Verschulden unmöglich und liegt kein Fall des Satzes 2 vor, gibt es keinen Ersatz. -/
theorem unmoeglich_ohne_verschulden_kein_ersatz (vf r : Bool) (w : Nat) (h : (vf && r) = false) :
    folge654 true false vf r w = .keinErsatz := by
  simp [folge654, h]

/-- **Befund (§ 654 Satz 2):** Verkehrsfähige, rechtlich nicht erwerbbare Sachen werden mit dem Verkehrswert ersetzt. -/
theorem rechtlich_nicht_erwerbbar_verkehrswert (u v : Bool) (w : Nat) :
    folge654 u v true true w = .verkehrswert w := by
  simp [folge654]

/-- **Befund (§ 654):** Ist das Hindernis verschuldet (und kein Fall des Satzes 2), trifft § 654 keine Aussage; ist die Leistung möglich, ebenso. -/
theorem verschuldet_keine_aussage (vf r : Bool) (w : Nat) (h : (vf && r) = false) :
    folge654 true true vf r w = .keineAussage ∧ folge654 false false vf r w = .keineAussage := by
  simp [folge654, h]

/-- Nicht-Leerheit: Grenze beidseitig; auch nicht verkehrsfähige Sachen, die der Nehmer nicht erwerben kann, werden nicht ersetzt. -/
theorem folge654_beispiele :
    folge654 true false false true 500 = .keinErsatz ∧ folge654 true false true true 500 = .verkehrswert 500 ∧
    folge654 true true false false 500 = .keineAussage ∧ folge654 false false false false 500 = .keineAussage := by
  decide

/-! ## Wahl beim Gattungsvermächtnis (§§ 656, 659, 660 ABGB) -/

/-- Wer wählt (§ 656, § 660 Abs 2). -/
inductive Wer where
  | erbe
  | dritter
  | vermaechtnisnehmer
  deriving DecidableEq, Repr

/-- Woraus gewählt wird. -/
inductive Wahlgegenstand where
  /-- Eine oder mehrere Sachen einer Gattung ohne nähere Bestimmung (§ 656). -/
  | gattung
  /-- Mehrere bestimmte Sachen (§ 660 Abs 2). -/
  | bestimmteSachen
  deriving DecidableEq, Repr

/-- § 656 Satz 2 und § 660 Abs 2: Wer wählt? Wurde die Wahl jemandem überlassen (`bestimmt`), dem; beim Gattungsvermächtnis steht die Wahl im Zweifel dem Erben zu
    (§ 656 Satz 2). Bei mehreren bestimmten Sachen sagt § 660 Abs 2 nur, dass die Wahl überlassen werden kann, nicht, wer sonst wählt (`none`). -/
def wahlberechtigter (g : Wahlgegenstand) (bestimmt : Option Wer) : Option Wer :=
  match g, bestimmt with
  | _, some w => some w
  | .gattung, none => some .erbe
  | .bestimmteSachen, none => none

/-- **Befund (§ 656 Satz 2):** Beim Gattungsvermächtnis wählt ohne Bestimmung der Erbe; eine Bestimmung geht vor. -/
theorem wahl_im_zweifel_erbe (w : Wer) : wahlberechtigter .gattung none = some .erbe ∧ wahlberechtigter .gattung (some w) = some w := by
  exact ⟨rfl, rfl⟩

/-- **Befund (§ 660 Abs 2):** Die Wahl aus mehreren bestimmten Sachen kann einem Erben, Vermächtnisnehmer oder Dritten überlassen werden. -/
theorem bestimmte_sachen_wahl_ueberlassen (w : Wer) : wahlberechtigter .bestimmteSachen (some w) = some w := rfl

/-- **Befund (§ 660 Abs 2):** Ohne Bestimmung trifft der Wortlaut des Abs 2 keine Aussage, wer aus bestimmten Sachen wählt (die Zweifelsregel des § 656 Satz 2 gilt
    nach dem Wortlaut für das Gattungsvermächtnis). -/
theorem bestimmte_sachen_im_zweifel_keine_aussage : wahlberechtigter .bestimmteSachen none = none := rfl

/-- § 656 Satz 1, 3, 4: Darf die gewählte Sache gewählt werden? Voraussetzung ist, dass sich mehrere solche Sachen in der Verlassenschaft befinden
    (sonst `none`: keine Aussage). Erbe und Dritter müssen ein Stück wählen, das unter Beachtung des letzten Willens den Bedürfnissen des Vermächtnisnehmers
    entspricht (Wertung `entsprichtBeduerfnissen`, die den letzten Willen einschließt); der Vermächtnisnehmer kann auch das beste Stück wählen. -/
def wahlZulaessig (wer : Wer) (mehrereVorhanden : Bool) (entsprichtBeduerfnissen : Wertung) : Option Wertung :=
  if mehrereVorhanden then
    match wer with
    | .vermaechtnisnehmer => some ja
    | .erbe => some entsprichtBeduerfnissen
    | .dritter => some entsprichtBeduerfnissen
  else none

/-- **Befund (§ 656 Satz 4):** Der Vermächtnisnehmer kann jedes Stück wählen, auch bei offener oder verneinter Bedürfnislage. -/
theorem nehmer_waehlt_frei (b : Wertung) : wahlZulaessig .vermaechtnisnehmer true b = some ja := rfl

/-- **Befund (§ 656 Satz 3):** Erbe und Dritter dürfen nur bedürfnisgerecht wählen; das Ergebnis folgt der Wertung, auch wenn sie offen ist. -/
theorem erbe_dritter_bedarfsgerecht (w : Wer) (hw : w ≠ .vermaechtnisnehmer) (b : Wertung) :
    wahlZulaessig w true b = some b := by
  cases w <;> simp_all [wahlZulaessig]

/-- **Befund (§ 656 Satz 1):** Befinden sich nicht mehrere solche Sachen in der Verlassenschaft, trifft die Vorschrift keine Aussage. -/
theorem wahl_ohne_mehrere_keine_aussage (w : Wer) (b : Wertung) : wahlZulaessig w false b = none := by
  cases w <;> rfl

/-- Wer entscheidet tatsächlich (§ 659)? -/
inductive Wahlende where
  | erbe
  | dritter
  | vermaechtnisnehmer
  | gericht
  deriving DecidableEq, Repr

/-- § 659: Kann oder will der Dritte oder der wahlberechtigte Vermächtnisnehmer nicht wählen, bestimmt das Gericht. `kannUndWill`: Der Wahlberechtigte kann
    wählen und will es (`false`: er kann nicht oder will nicht, das ist die Verneinung von „kann und will“ des Wortlauts „kann oder will nicht“). Für den Erben,
    der nicht wählen kann oder will, trifft § 659 keine Aussage (`none`). -/
def wahlende659 (wer : Wer) (kannUndWill : Bool) : Option Wahlende :=
  match wer with
  | .erbe => if kannUndWill then some .erbe else none
  | .dritter => some (if kannUndWill then .dritter else .gericht)
  | .vermaechtnisnehmer => some (if kannUndWill then .vermaechtnisnehmer else .gericht)

/-- **Befund (§ 659):** Modell: `gericht` ergibt sich genau dann, wenn der Dritte oder der Vermächtnisnehmer nicht wählt; § 659 sagt nur „wenn“, für den Erben gibt `wahlende659` `none`. -/
theorem gericht_nur_bei_dritten_und_nehmer (w : Wer) (k : Bool) :
    wahlende659 w k = some .gericht ↔ (w = .dritter ∨ w = .vermaechtnisnehmer) ∧ k = false := by
  cases w <;> cases k <;> simp [wahlende659]

/-- **Befund (§ 659, Grenze):** Für den Erben, der nicht wählt, trifft § 659 keine Aussage. -/
theorem erbe_nicht_erfasst : wahlende659 .erbe false = none := rfl

/-- § 660 Abs 1: Wie oft gebührt das Vermächtnis, wenn es `wiederholungen`-mal angeordnet wurde? Eine bestimmte Sache: höchstens einmal. Andere
    Vermächtnisse (Sache derselben Art oder derselbe Betrag): im Zweifel so oft, wie sie wiederholt wurden; `w` ist der Wille, dass das Vermächtnis so oft gebührt,
    wie es wiederholt wurde. -/
def gebuehrtSooft (bestimmteSache : Bool) (wiederholungen : Nat) (w : WilleZweifel) : Nat :=
  if bestimmteSache then min wiederholungen 1
  else if folgeImZweifel true w then wiederholungen else min wiederholungen 1

/-- **Befund (§ 660 Abs 1 Satz 1):** Eine bestimmte Sache gebührt höchstens einmal, auch wenn sie mehrfach vermacht ist. -/
theorem bestimmte_sache_hoechstens_einmal (n : Nat) (w : WilleZweifel) : gebuehrtSooft true n w ≤ 1 := by
  simp only [gebuehrtSooft, ite_true]
  exact Nat.min_le_right _ _

/-- **Befund (§ 660 Abs 1 Satz 2):** Andere Vermächtnisse gebühren im Zweifel so oft, wie sie wiederholt wurden. -/
theorem andere_im_zweifel_so_oft (n : Nat) : gebuehrtSooft false n .unklar = n := by
  simp [gebuehrtSooft, folgeImZweifel]

/-- **Befund (§ 660 Abs 1 Satz 2):** Ein erkennbarer Wille, es nur einmal zu geben, geht vor. -/
theorem ausdruecklich_einmal (n : Nat) : gebuehrtSooft false n .gegenFolge ≤ 1 := by
  simp [gebuehrtSooft, folgeImZweifel]
  exact Nat.min_le_right _ _

/-- Nicht-Leerheit: dreimal vermacht. -/
theorem gebuehrt_beispiele :
    gebuehrtSooft true 3 .unklar = 1 ∧ gebuehrtSooft false 3 .unklar = 3 ∧ gebuehrtSooft false 3 .gegenFolge = 1 ∧
    gebuehrtSooft false 0 .unklar = 0 := by
  decide

/-! ## Gattungsvermächtnis ohne und mit Herkunft aus dem Eigentum (§§ 657, 658 ABGB) -/

/-- Woher die Sachen stammen sollen. -/
inductive Herkunft where
  /-- Nach dem Willen des Verstorbenen aus seinem Eigentum (§ 657). -/
  | ausEigentumDesVerstorbenen
  /-- Nicht ausdrücklich aus seinem Eigentum (§ 658 Abs 1). -/
  | ohneBestimmung
  deriving DecidableEq, Repr

/-- Wie § 658 Abs 1 gelesen wird, wenn nur ein Teil der vermachten Sachen vorhanden ist (siehe Wortlautfragen). -/
inductive Lesart658 where
  /-- Der Erbe verschafft die fehlenden Stücke und liefert die vorhandenen. -/
  | restVerschaffen
  /-- Der Erbe muss nur verschaffen, wenn gar keine der vermachten Sachen vorhanden ist; bei teilweisem Vorhandensein trifft § 658 keine Aussage. -/
  | nurBeiGaenzlichemFehlen
  deriving DecidableEq, Repr

/-- Was der Vermächtnisnehmer erhält. -/
structure Leistung where
  /-- Das Vermächtnis ist gültig. -/
  gueltig : Bool
  /-- Zahl der Stücke aus der Verlassenschaft. -/
  ausNachlass : Nat
  /-- Zahl der Stücke, die der Erbe verschaffen muss. -/
  verschaffen : Nat
  deriving DecidableEq, Repr

/-- §§ 657, 658 Abs 1: Leistung beim Gattungsvermächtnis; `vermacht` ist die Zahl der vermachten, `vorhanden` die der in der Verlassenschaft
    vorhandenen Sachen der Gattung. -/
def gattungsleistung (les : Lesart658) (h : Herkunft) (vermacht vorhanden : Nat) : Option Leistung :=
  match h with
  | .ausEigentumDesVerstorbenen =>
    if vorhanden == 0 then some ⟨false, 0, 0⟩ else some ⟨true, min vermacht vorhanden, 0⟩
  | .ohneBestimmung =>
    if vermacht ≤ vorhanden then some ⟨true, vermacht, 0⟩
    else if vorhanden == 0 then some ⟨true, 0, vermacht⟩
    else
      match les with
      | .restVerschaffen => some ⟨true, vorhanden, vermacht - vorhanden⟩
      | .nurBeiGaenzlichemFehlen => none

/-- **Befund (§ 657 Satz 1):** Soll die Gattung aus dem Eigentum des Verstorbenen stammen und befindet sich keine in der Verlassenschaft, ist das
    Vermächtnis ungültig. -/
theorem eigentum_nichts_vorhanden_ungueltig (les : Lesart658) (v : Nat) :
    gattungsleistung les .ausEigentumDesVerstorbenen v 0 = some ⟨false, 0, 0⟩ := by
  simp [gattungsleistung]

/-- **Befund (§ 657 Satz 2):** Findet sich ein Teil, muss sich der Nehmer mit den vorhandenen begnügen. -/
theorem eigentum_nur_vorhandene (les : Lesart658) (v n : Nat) (hn : 0 < n) :
    gattungsleistung les .ausEigentumDesVerstorbenen v n = some ⟨true, min v n, 0⟩ := by
  have : (n == 0) = false := by simpa using Nat.pos_iff_ne_zero.mp hn
  simp [gattungsleistung, this]

/-- **Befund (§ 658 Abs 1):** Ohne Bestimmung der Herkunft erhält der Nehmer genau die vermachte Zahl: das Vorhandene und das vom Erben Verschaffte,
    in der Lesart „Rest verschaffen“ immer; das Vermächtnis ist nie ungültig. -/
theorem ohne_bestimmung_vollstaendig (v n : Nat) :
    ∃ l, gattungsleistung .restVerschaffen .ohneBestimmung v n = some l ∧ l.gueltig = true ∧ l.ausNachlass + l.verschaffen = v := by
  unfold gattungsleistung
  by_cases h1 : v ≤ n
  · exact ⟨⟨true, v, 0⟩, by simp [h1], rfl, rfl⟩
  · by_cases h2 : n = 0
    · subst h2; exact ⟨⟨true, 0, v⟩, by simp [h1], rfl, by simp⟩
    · have h2' : (n == 0) = false := by simpa using h2
      exact ⟨⟨true, n, v - n⟩, by simp [h1, h2'], rfl, by simp; omega⟩

/-- **Befund (Lesarten):** Die Lesarten weichen nur ab, wenn die Herkunft nicht bestimmt ist und die Zahl der vorhandenen Sachen zwischen 0 und der
    vermachten liegt (ausschließlich). -/
theorem lesarten_658_weichen_nur_ab (h : Herkunft) (v n : Nat) :
    gattungsleistung .restVerschaffen h v n ≠ gattungsleistung .nurBeiGaenzlichemFehlen h v n ↔
      h = .ohneBestimmung ∧ 0 < n ∧ n < v := by
  cases h with
  | ausEigentumDesVerstorbenen => simp [gattungsleistung]
  | ohneBestimmung =>
    by_cases h1 : v ≤ n
    · have : ¬ n < v := Nat.not_lt.2 h1
      simp [gattungsleistung, h1, this]
    · by_cases h2 : n = 0
      · subst h2; simp [gattungsleistung, h1]
      · have h2' : (n == 0) = false := by simpa using h2
        have : n < v := Nat.lt_of_not_le h1
        simp [gattungsleistung, h1, h2', this, Nat.pos_iff_ne_zero.2 h2]

/-- Nicht-Leerheit: zehn Stücke vermacht, null, vier, zehn und zwölf vorhanden. -/
theorem gattungsleistung_beispiele :
    gattungsleistung .restVerschaffen .ausEigentumDesVerstorbenen 10 0 = some ⟨false, 0, 0⟩ ∧
    gattungsleistung .restVerschaffen .ausEigentumDesVerstorbenen 10 4 = some ⟨true, 4, 0⟩ ∧
    gattungsleistung .restVerschaffen .ohneBestimmung 10 0 = some ⟨true, 0, 10⟩ ∧
    gattungsleistung .restVerschaffen .ohneBestimmung 10 4 = some ⟨true, 4, 6⟩ ∧
    gattungsleistung .nurBeiGaenzlichemFehlen .ohneBestimmung 10 4 = none ∧
    gattungsleistung .restVerschaffen .ohneBestimmung 10 12 = some ⟨true, 10, 0⟩ := by
  decide

/-! ## Geldvermächtnis (§ 658 Abs 2 ABGB, siehe Spannungen) -/

/-- Wie § 658 Abs 2 gelesen wird. -/
inductive LesartGeld where
  /-- Wortlaut: Zahlung der Summe ohne Rücksicht auf das Bargeld. -/
  | wortlaut
  /-- Rechtsprechung (RS0012607): Das Vermächtnis aus einem bestimmten Vermögensteil ist wirkungslos, wenn der Betrag dort nicht vorgefunden wird. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 658 Abs 2: Welche Summe schuldet der Erbe (in Cent)? `ausBestimmtemTeil`: Der Betrag wurde aus einem näher bestimmten Teil des Vermögens
    vermacht; `betragVorgefunden`: Er wird dort vorgefunden. Das Bargeld in der Verlassenschaft ist keine Eingabe: Der Wortlaut verpflichtet „ohne Rücksicht“ darauf. -/
def geldvermaechtnis (les : LesartGeld) (summe : Nat) (ausBestimmtemTeil betragVorgefunden : Bool) : Nat :=
  match les with
  | .wortlaut => summe
  | .mitRechtsprechung => if ausBestimmtemTeil && !betragVorgefunden then 0 else summe

/-- **Befund (§ 658 Abs 2):** Nach dem Wortlaut schuldet der Erbe die bestimmte Summe in jedem Fall, auch wenn der Betrag nicht vorgefunden wird. -/
theorem geld_wortlaut_zahlt_summe (s : Nat) (a v : Bool) : geldvermaechtnis .wortlaut s a v = s := rfl

/-- **Befund (Lesarten):** Die Lesarten weichen nur ab, wenn die Summe größer als 0 ist, das Vermächtnis aus einem bestimmten Vermögensteil
    stammt und der Betrag dort nicht vorgefunden wird. -/
theorem lesarten_geld_weichen_nur_ab (s : Nat) (a v : Bool) :
    geldvermaechtnis .wortlaut s a v ≠ geldvermaechtnis .mitRechtsprechung s a v ↔
      0 < s ∧ a = true ∧ v = false := by
  cases a <;> cases v <;> simp [geldvermaechtnis, Nat.pos_iff_ne_zero]

/-- Nicht-Leerheit: 10 000 Cent aus einem bestimmten Konto, das leer ist: Wortlaut zahlt, Rechtsprechung wirkungslos. -/
theorem geld_beispiele :
    geldvermaechtnis .wortlaut 10000 true false = 10000 ∧ geldvermaechtnis .mitRechtsprechung 10000 true false = 0 ∧
    geldvermaechtnis .mitRechtsprechung 10000 true true = 10000 ∧ geldvermaechtnis .mitRechtsprechung 10000 false false = 10000 := by
  decide

/-! ## Erwerb der vermachten Sache durch den Vermächtnisnehmer (§ 661 ABGB) -/

/-- Wie und wann der Vermächtnisnehmer die vermachte Sache erworben hat. -/
inductive Erwerb661 where
  /-- Die Sache stand bei Errichtung schon in seinem Eigentum. -/
  | schonBeiErrichtung
  /-- Er hat sie später vom Verstorbenen vor dessen Tod unentgeltlich erhalten. -/
  | spaeterVomVerstorbenenUnentgeltlich
  /-- Er hat sie später erworben (anders). -/
  | spaeterAnders
  /-- Er hat sie nicht erworben. -/
  | nichtErworben
  deriving DecidableEq, Repr

/-- Folge nach § 661. -/
inductive Folge661 where
  /-- Das Vermächtnis ist ungültig. -/
  | ungueltig
  /-- Dem Nehmer gebührt der Verkehrswert. -/
  | verkehrswert
  /-- Das Vermächtnis gilt als aufgehoben. -/
  | aufgehoben
  /-- Es bleibt unverändert (§ 661 trifft keine Änderung an). -/
  | unveraendert
  deriving DecidableEq, Repr

/-- § 661. -/
def folge661 : Erwerb661 → Folge661
  | .schonBeiErrichtung => .ungueltig
  | .spaeterVomVerstorbenenUnentgeltlich => .aufgehoben
  | .spaeterAnders => .verkehrswert
  | .nichtErworben => .unveraendert

/-- **Befund (§ 661 Satz 3):** Hat der Nehmer die Sache später vom Verstorbenen unentgeltlich erhalten, gilt das Vermächtnis als aufgehoben und es
    gebührt nicht zusätzlich der Verkehrswert. -/
theorem unentgeltlich_hebt_auf :
    folge661 .spaeterVomVerstorbenenUnentgeltlich = .aufgehoben ∧ folge661 .spaeterVomVerstorbenenUnentgeltlich ≠ .verkehrswert := by
  decide

/-- Nicht-Leerheit: alle vier Ausgänge. -/
theorem erwerb661_beispiele :
    folge661 .schonBeiErrichtung = .ungueltig ∧ folge661 .spaeterAnders = .verkehrswert ∧
    folge661 .spaeterVomVerstorbenenUnentgeltlich = .aufgehoben ∧ folge661 .nichtErworben = .unveraendert := by
  decide

end AustrianLawLean.ABGB.VermaechtnisGattungWahl
