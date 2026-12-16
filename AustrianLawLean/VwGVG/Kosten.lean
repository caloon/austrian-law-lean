import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Aufwandersatz und Kosten in Verwaltungsstrafsachen (§§ 35, 52 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 35 (`NOR40235313`), § 52 (`NOR40205679`).

Zitate:
* **§ 35 VwGVG:**
  * § 35 Abs 1: „Die im Verfahren über Beschwerden wegen Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt (Art. 130 Abs. 1 Z 2 B-VG) obsiegende Partei hat Anspruch auf Ersatz ihrer Aufwendungen durch die unterlegene Partei.“
  * § 35 Abs 2: „Wenn die angefochtene Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt für rechtswidrig erklärt wird, dann ist der Beschwerdeführer die obsiegende und die Behörde die unterlegene Partei.“
  * § 35 Abs 3: „Wenn die Beschwerde zurückgewiesen oder abgewiesen wird oder vom Beschwerdeführer vor der Entscheidung durch das Verwaltungsgericht zurückgezogen wird, dann ist die Behörde die obsiegende und der Beschwerdeführer die unterlegene Partei.“
  * § 35 Abs 3a: „§ 47 Abs. 5 VwGG ist sinngemäß anzuwenden.“
  * § 35 Abs 4 Satz 1: „Als Aufwendungen gemäß Abs. 1 gelten:“
  * § 35 Abs 4 Z 1: „die Kommissionsgebühren sowie die Barauslagen, für die der Beschwerdeführer aufzukommen hat,“
  * § 35 Abs 4 Z 2: „die Fahrtkosten, die mit der Wahrnehmung seiner Parteirechte in Verhandlungen vor dem Verwaltungsgericht verbunden waren, sowie“
  * § 35 Abs 4 Z 3: „die durch Verordnung des Bundeskanzlers festzusetzenden Pauschalbeträge für den Schriftsatz-, den Verhandlungs- und den Vorlageaufwand.“
  * § 35 Abs 5 Satz 1: „Die Höhe des Schriftsatz- und des Verhandlungsaufwands hat den durchschnittlichen Kosten der Vertretung bzw. der Einbringung des Schriftsatzes durch einen Rechtsanwalt zu entsprechen.“
  * § 35 Abs 5 Satz 2: „Für den Ersatz der den Behörden erwachsenden Kosten ist ein Pauschalbetrag festzusetzen, der dem durchschnittlichen Vorlage-, Schriftsatz- und Verhandlungsaufwand der Behörden entspricht.“
  * § 35 Abs 6: „Die §§ 52 bis 54 VwGG sind auf den Anspruch auf Aufwandersatz gemäß Abs. 1 sinngemäß anzuwenden.“
  * § 35 Abs 7 Satz 1: „Aufwandersatz ist auf Antrag der Partei zu leisten.“
  * § 35 Abs 7 Satz 2: „Der Antrag kann bis zum Schluss der mündlichen Verhandlung gestellt werden.“
* **§ 52 VwGVG:**
  * § 52 Abs 1: „In jedem Erkenntnis des Verwaltungsgerichtes, mit dem ein Straferkenntnis bestätigt wird, ist auszusprechen, dass der Bestrafte einen Beitrag zu den Kosten des Strafverfahrens zu leisten hat.“
  * § 52 Abs 2 Satz 1: „Dieser Beitrag ist für das Beschwerdeverfahren mit 20% der verhängten Strafe, mindestens jedoch mit zehn Euro zu bemessen; bei Freiheitsstrafen ist zur Berechnung der Kosten ein Tag Freiheitsstrafe gleich 100 Euro anzurechnen.“
  * § 52 Abs 2 Satz 2: „Der Kostenbeitrag fließt der Gebietskörperschaft zu, die den Aufwand des Verwaltungsgerichtes zu tragen hat.“
  * § 52 Abs 3 Satz 1: „Sind im verwaltungsgerichtlichen Verfahren Barauslagen erwachsen (§ 76 AVG), so ist dem Bestraften der Ersatz dieser Auslagen aufzuerlegen, soweit sie nicht durch Verschulden einer anderen Person verursacht sind; der hiernach zu ersetzende Betrag ist, wenn tunlich, im Erkenntnis, sonst durch besonderen Beschluss ziffernmäßig festzusetzen.“
  * § 52 Abs 3 Satz 2: „Dies gilt nicht für Gebühren, die dem Dolmetscher und Übersetzer zustehen, der dem Beschuldigten beigestellt wurde.“
  * § 52 Abs 4 Satz 1: „Einem nach § 40 beigegebenen Verfahrenshilfeverteidiger sind die Kosten eines Dolmetschers, soweit dessen Beiziehung zu den Besprechungen zwischen dem Verteidiger und dem Beschuldigten notwendig war, von jenem Rechtsträger, in dessen Vollziehungsbereich das Verwaltungsgericht in der Angelegenheit gehandelt hat, in der Höhe der für Dolmetscher geltenden Bestimmungen des GebAG, zu vergüten.“
  * § 52 Abs 4 Satz 2: „Die Gebühr ist beim Verwaltungsgericht, das über den Antrag auf Beigebung eines Verteidigers entschieden hat, geltend zu machen.“
  * § 52 Abs 5: „Von der Eintreibung der Kostenbeiträge (Abs. 1 und § 54d VStG) und der Barauslagen ist abzusehen, wenn mit Grund angenommen werden darf, dass sie erfolglos wäre.“
  * § 52 Abs 6: „Die §§ 14 und 54b Abs. 1 und 1a VStG sind sinngemäß anzuwenden.“
  * § 52 Abs 7: „Wird einem Antrag des Bestraften auf Wiederaufnahme des verwaltungsgerichtlichen Strafverfahrens nicht stattgegeben, so gelten hinsichtlich der Verpflichtung zur Tragung der Verfahrenskosten sinngemäß die vorangehenden Bestimmungen.“
  * § 52 Abs 8: „Die Kosten des Beschwerdeverfahrens sind dem Beschwerdeführer nicht aufzuerlegen, wenn der Beschwerde auch nur teilweise Folge gegeben worden ist.“
  * § 52 Abs 9: „Wird eine verhängte Strafe infolge Beschwerde aufgehoben, so sind die Kosten des Verfahrens von der Behörde zu tragen, falls sie aber schon gezahlt sind, zurückzuerstatten.“
  * § 52 Abs 10: „Dem Privatankläger sind in solchen Fällen nur die durch sein Einschreiten tatsächlich verursachten Kosten aufzuerlegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: Justiz am 15. Dezember 2026 (`ris.py judikatur "VwGVG §35"` und `"VwGVG §52"`, je 0 Treffer; das heißt nur, dass unter diesen Normen
nichts verzeichnet ist). VwGH am 15. Dezember 2026 (`ris.py judikatur "VwGVG §35" --gericht Vwgh --text`, 96 Treffer, und `"VwGVG §52"`, 81 Treffer,
je die ersten zehn gelesen). VfGH nicht abgefragt.
* **VwGH Ra 2023/21/0059 (ECLI:AT:VWGH:2025:RA2023210059.L01), zu § 35 Abs 7:** »Aufwandersatz nur auf Antrag der Partei zu leisten« und, zum Ausmaß, »ziffernmäßig verzeichnete Kosten sind nur in der beantragten Höhe zuzusprechen« (`aufwandersatz_beispiele`; die Höhe ist nicht modelliert).
* **VwGH Ra 2022/21/0204 (ECLI:AT:VWGH:2024:RA2022210204.L01), zu § 35:** Ein Anspruch auf Kostenersatz besteht, »wenn sich eine Maßnahmenbeschwerde gegen mehrere Verwaltungsakte richtet und mit der Bekämpfung zumindest eines davon erfolgreich ist«. Für den Ersatzanspruch komme es darauf an, wie viele Verwaltungsakte erfolgreich angefochten wurden. Das Modell kennt je Beschwerde nur einen Ausgang (`Ausgang`); die Zahl der Akte ist außerhalb.
* **VwGH Ra 2024/01/0289 (ECLI:AT:VWGH:2024:RA2024010289.L03), zu § 35 Abs 4 Z 3:** »Es besteht ein Anspruch des (erfolgreichen) Beschwerdeführers auf mehrfachen Schriftsatzaufwand selbst für den Fall, dass sich eine Maßnahmenbeschwerde (eines Beschwerdeführers) gegen mehrere Verwaltungsakte richtet.«
* **VwGH Ra 2024/01/0289 (ECLI:AT:VWGH:2024:RA2024010289.L02), zu § 35 Abs 4 Z 3:** »Es entspricht dem Wesen der Pauschalierung des Verhandlungsaufwandes, dass es [bloß] auf die Dauer der Verhandlung und auf die Zahl der Verhandlungstermine nicht ankommt.« Die Pauschalbeträge sind nicht modelliert (Verordnung).
* **VwGH Ra 2024/03/0002 (ECLI:AT:VWGH:2025:RA2024030002.L05), zu § 35 Abs 3a:** »Die Zurechnung einer Behörde zu einem nach § 35 Abs. 3a VwGVG iVm § 47 Abs. 5 VwGG zum Aufwandersatz berechtigten oder verpflichteten Rechtsträger erfolgt nach funktionellen Kriterien d.h. abhängig davon, in wessen Vollziehungsbereich gehandelt wurde«. Der Rechtsträger ist nicht modelliert (Verweis auf das VwGG).
* **VwGH Ra 2026/01/0098 (ECLI:AT:VWGH:2026:RA2026010098.L02), zu § 35 Abs 4 Z 1:** »So gelten gemäß § 35 Abs. 4 Z 1 VwGVG die Barauslagen, "für die der Beschwerdeführer aufzukommen hat" als ersatzfähige Aufwendungen gemäß Abs. 1 leg. cit.« Die Vorschreibung von Barauslagen sei vom Ersatz zu trennen (`Aufwandsart`).
* **VwGH Ra 2024/02/0183 (ECLI:AT:VWGH:2025:RA2024020183.L04), zu § 52 Abs 8:** »Es ist unzulässig, dem Beschuldigten die Kosten des Beschwerdeverfahrens aufzuerlegen, wenn das VwG eine Änderung zu dessen Gunsten (§ 52 Abs. 8 VwGVG) vorgenommen hat«; eine solche Änderung findet statt, »wenn infolge einer Beschwerde eine Strafe herabgesetzt, in eine mildere Strafart umgewandelt oder, bei aufrechterhaltenem Schuldspruch, ganz nachgesehen wird, aber auch dann, wenn infolge einer Beschwerde ein Teil eines strafbaren Tatbestandes aus dem Spruch ausgeschieden wird« (`kostenbeitrag_beispiele`). Das Modell nimmt „Änderung zu Gunsten“ als Eingabe (`aenderungZuGunsten`).
* **VwGH Ra 2025/11/0084 (ECLI:AT:VWGH:2026:RA2025110084.L04), zu § 52:** Richtet sich eine Revision ausschließlich gegen die Bestätigung eines Straferkenntnisses im Umfang einzelner Übertretungen, ist auch der damit untrennbar verbundene einheitliche Ausspruch über den Beitrag des Bestraften zu den Kosten von der Anfechtung umfasst. Betrifft die Revision, nicht die Höhe des Beitrags; nicht modelliert.
* **VwGH Ra 2026/09/0023 (ECLI:AT:VWGH:2026:RA2026090023.L03), zu § 52:** Das VwGVG kenne wie das VStG eine zweiteilige Kostenersatzpflicht des Bestraften (für das Verfahren vor der Behörde und vor dem Verwaltungsgericht); gemeint ist der Vergleich mit § 117 BDG 1979. Das Modell rechnet nur den Beitrag für das Beschwerdeverfahren (`beitragCent`).
* Gelesen und nicht übernommen: Ra 2026/03/0022 (Zahl der Verwaltungsakte), Ra 2024/04/0321 (Beschwerdekosten im Verfahren nach Art 130 Abs 2a B-VG), Ra 2025/02/0002 (Rechtsträger nach § 47 Abs 5 VwGG), Ra 2024/11/0158 (Tod des Bestraften, Vollstreckbarkeit der Kosten, § 52 Abs 6), Ro 2025/04/0007 (Verhältnismäßigkeit des Kostenbeitrags nach Unionsrecht) sowie Ra 2024/01/0149, Ra 2025/11/0044, Ra 2025/11/0085 und Ra 2025/11/0035 (Anfechtung des Kostenausspruchs mit der Amtsrevision): keine Rechenregel, die das Modell nicht schon trägt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 52 Abs 2 Satz 1 sagt „20% der verhängten Strafe, mindestens jedoch mit zehn Euro“ und „bei Freiheitsstrafen ist zur Berechnung der Kosten ein Tag Freiheitsstrafe gleich 100 Euro anzurechnen“. Ob eine Ersatzfreiheitsstrafe neben der Geldstrafe zählt, sagt der Text nicht; das Modell rechnet nur die Geldstrafe und die verhängten Freiheitsstrafen (`Strafe`), die Ersatzfreiheitsstrafe nicht. Ob bei Beträgen mit Cent-Bruchteilen auf- oder abgerundet wird, sagt der Text ebenfalls nicht; das Modell rundet ab (`beitragCent`) und zeigt, dass bei Strafen in Vielfachen von fünf Euro nichts zu runden ist (`beitrag_ohne_rundung`).
* § 52 Abs 1 spricht von einem Erkenntnis, „mit dem ein Straferkenntnis bestätigt wird“; Abs 8 nimmt den Beschwerdeführer aus, wenn „der Beschwerde auch nur teilweise Folge gegeben worden ist“. Beides kann zusammentreffen (Schuldspruch bestätigt, Strafe herabgesetzt); das Modell lässt Abs 8 vorgehen (VwGH Ra 2024/02/0183, L04).
* § 52 Abs 3 Satz 1 „soweit sie nicht durch Verschulden einer anderen Person verursacht sind“: ob und wie ein Verschulden anteilig zu berücksichtigen ist, sagt der Text nicht; das Modell nimmt den anteiligen Betrag (Cent) als Eingabe und rechnet überschneidungsfrei.
* § 35 Abs 3 nennt die Zurückweisung, die Abweisung und die Zurückziehung vor der Entscheidung als Fälle, in denen die Behörde obsiegt, und Abs 2 die Rechtswidrigerklärung als Fall, in dem der Beschwerdeführer obsiegt. Für jeden anderen Ausgang (etwa die teilweise Rechtswidrigerklärung oder die Einstellung aus anderem Grund) sagt der Text nichts; das Modell sagt `none`, nicht „kein Anspruch“.
* § 35 Abs 7 Satz 2 lässt den Antrag „bis zum Schluss der mündlichen Verhandlung“ zu; wird keine Verhandlung durchgeführt, sagt der Text nicht, bis wann der Antrag gestellt werden kann; das Modell sagt dann `none`.

## Befunde

* **Wer obsiegt (`obsiegend_beispiele`):** Der Beschwerdeführer, wenn die Ausübung der Befehls- und Zwangsgewalt für rechtswidrig erklärt wird; die Behörde bei Zurückweisung, Abweisung und Zurückziehung vor der Entscheidung; für alles andere sagt § 35 nichts.
* **Antrag (`aufwandersatz_beispiele`):** Der Aufwandersatz setzt einen Antrag voraus, der bis zum Schluss der Verhandlung gestellt werden kann (Endtag mitgezählt).
* **Beitrag zu den Kosten des Beschwerdeverfahrens (`beitrag_beispiele`, `beitrag_mindestens_zehn_euro`, `beitrag_ohne_rundung`):** 20 % der Strafe, mindestens zehn Euro, ein Tag Freiheitsstrafe zu 100 Euro; der Mindestbetrag gilt bis zu einer Strafe von 50 Euro (bei 49,99 Euro ist der Beitrag zehn Euro, bei 50 Euro noch zehn, bei 55 Euro elf).
* **Wann der Beitrag entfällt (`kostenbeitrag_beispiele`):** Nicht bei auch nur teilweisem Erfolg (Abs 8); bei Aufhebung der Strafe trägt die Behörde die Kosten und erstattet gezahlte zurück (Abs 9).
* **Barauslagen (`barauslagen_beispiele`):** Dem Bestraften werden die Barauslagen aufgetragen, soweit sie nicht von anderen verschuldet sind; die Gebühren des beigestellten Dolmetschers und Übersetzers nie.

**Annahmen:**
* Beträge in ganzen Cent; ein Tag Freiheitsstrafe zählt 10 000 Cent (100 Euro, Text des Abs 2). Das Modell nimmt die Höhe der Strafe als Eingabe (die Strafbemessung steht in `VStG/Strafverfahren.lean`).
* Teile der Barauslagen, die auf Verschulden anderer oder auf den Dolmetscher des Beschuldigten entfallen, werden überschneidungsfrei angegeben (sonst wird bei null gedeckelt).
* Wer Rechtsträger des Aufwandersatzes ist (§ 35 Abs 3a, § 47 Abs 5 VwGG) und die Höhe der Pauschalbeträge (Verordnung des Bundeskanzlers) liegen außerhalb.

## Nicht modelliert

* @nicht-modelliert p35/abs3a: Verweis auf § 47 Abs 5 VwGG (Rechtsträger des Aufwandersatzes, funktionell nach dem Vollziehungsbereich, VwGH Ra 2024/03/0002); das VwGG ist hier nur in `VwGG/Eingabengebuehr.lean` erfasst, der Inhalt des Verweises steht nicht im VwGVG.
* @nicht-modelliert p35/abs4/z3: Höhe der Pauschalbeträge für Schriftsatz-, Verhandlungs- und Vorlageaufwand per Verordnung des Bundeskanzlers; die Zahlen stehen nicht im Gesetzestext (die Art der Aufwendung und ihre Pauschalierung ist in `pauschaliert` erfasst).
* @nicht-modelliert p35/abs5/satz1: Höhe des Schriftsatz- und Verhandlungsaufwands nach den durchschnittlichen Kosten eines Rechtsanwalts, ein Richtwert ohne Zahl im Text.
* @nicht-modelliert p35/abs5/satz2: Pauschalbetrag für die Behörde nach dem durchschnittlichen Aufwand, Höhe nicht im Text.
* @nicht-modelliert p35/abs6: sinngemäße Anwendung der §§ 52 bis 54 VwGG. Diese enthalten Rechenregeln (nach dem Zwischenspeicher: § 52 VwGG bei mehreren Erkenntnissen Fahrtkosten nur einmal, Verhandlungsaufwand je Verhandlung, Rechtsträger zu gleichen Teilen; § 53 VwGG mehrere Revisionswerber, gleiche Teile; § 54 VwGG Aufwandersatz bei Wiederaufnahme), die dieses Modell nicht übernimmt, weil es kein VwGG-Modul dafür gibt (das VwGG ist nur in `VwGG/Eingabengebuehr.lean` erfasst) und „sinngemäß“ offen lässt, wie sie auf das Verwaltungsgericht zu übertragen sind. Das ist eine Lücke des Modells, kein Fehlen einer Rechenregel im Ziel.
* @nicht-modelliert p52/abs2/satz2: Der Kostenbeitrag fließt der Gebietskörperschaft zu, die den Aufwand des Verwaltungsgerichts zu tragen hat; Zuordnung des Rechtsträgers ohne Rechenregel.
* @nicht-modelliert p52/abs4/satz1: Vergütung der Dolmetscherkosten des Verfahrenshilfeverteidigers in der Höhe der Bestimmungen des GebAG; Verweis auf ein hier nicht erfasstes Gesetz, die Höhe steht nicht im Text.
* @nicht-modelliert p52/abs4/satz2: Zuständigkeit für die Geltendmachung der Gebühr (das Verwaltungsgericht, das über die Beigebung entschieden hat); Zuständigkeitsregel ohne Frist oder Betrag.
* @nicht-modelliert p52/abs6: Verweis auf §§ 14 und 54b Abs 1 und 1a VStG; die Bestimmungen des VStG stehen nicht in diesem Paket.
* @nicht-modelliert p52/abs7: sinngemäße Anwendung der vorangehenden Bestimmungen auf den abgewiesenen Antrag auf Wiederaufnahme; was „sinngemäß“ hier bedeutet (welcher Beitrag, welche Bemessung), sagt der Text nicht.

## Mutationstest

Lauf mit `tools/mutiere.py` (`-j 4`): 56 Mutanten, 47 gültig, 47 getötet, 0 überlebt, 9 ungültig.
* Satz ohne brechenden Mutanten: `eintreibung_beispiele`; die Definition `eintreibungAbzusehen` gibt die Wertung des Aufrufers unverändert weiter (§ 52 Abs 5 ist eine reine Wertungsvorschrift), daher gibt es keinen gültigen Mutanten, der etwas anderes täte, als zu übersetzen.
* Definition ohne gültigen Mutanten: `eintreibungAbzusehen`, aus demselben Grund; der Satz hält fest, dass die drei Ausgänge unverändert durchgehen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 52 VwGVG | `obsiegend_beispiele`, `aufwandersatz_beispiele`, `pauschaliert_beispiele`, `beitrag_beispiele`

namespace AustrianLawLean.VwGVG.Kosten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag)

/-! ## § 35 VwGVG: Aufwandersatz bei Beschwerden wegen Befehls- und Zwangsgewalt -/

/-- Die Parteien des Aufwandersatzes. -/
inductive Partei where
  /-- Der Beschwerdeführer. -/
  | beschwerdefuehrer
  /-- Die belangte Behörde (bzw. ihr Rechtsträger, § 35 Abs 3a). -/
  | behoerde
  deriving DecidableEq, Repr

/-- Die Gegenpartei. -/
def Partei.gegenpartei : Partei → Partei
  | .beschwerdefuehrer => .behoerde
  | .behoerde => .beschwerdefuehrer

/-- Der Ausgang einer Beschwerde wegen Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt. -/
inductive Ausgang where
  /-- Die angefochtene Ausübung wird für rechtswidrig erklärt (Abs 2). -/
  | rechtswidrigErklaert
  /-- Die Beschwerde wird zurückgewiesen (Abs 3). -/
  | zurueckgewiesen
  /-- Die Beschwerde wird abgewiesen (Abs 3). -/
  | abgewiesen
  /-- Der Beschwerdeführer zieht die Beschwerde vor der Entscheidung durch das Verwaltungsgericht zurück (Abs 3). -/
  | zurueckgezogen
  /-- Jeder andere Ausgang (zum Beispiel teilweise Rechtswidrigerklärung): § 35 sagt dazu nichts. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 35 Abs 2 und 3 VwGVG: Wer obsiegt. Wird die Ausübung für rechtswidrig erklärt, ist der Beschwerdeführer die obsiegende und die Behörde
    die unterlegene Partei; wird die Beschwerde zurückgewiesen, abgewiesen oder vor der Entscheidung zurückgezogen, ist es umgekehrt;
    für jeden anderen Ausgang sagt das Gesetz nichts (`none`).
    @key p35/abs2
    @key p35/abs3 -/
def obsiegend : Ausgang → Option Partei
  | .rechtswidrigErklaert => some .beschwerdefuehrer
  | .zurueckgewiesen => some .behoerde
  | .abgewiesen => some .behoerde
  | .zurueckgezogen => some .behoerde
  | .sonstiger => none

/-- **Satz (Beispiele, alle Ausgänge):** Jeder Ausgang führt zur im Text genannten Partei; der sonstige Ausgang bleibt ungeregelt, die
    unterlegene Partei ist die Gegenpartei. -/
theorem obsiegend_beispiele :
    obsiegend .rechtswidrigErklaert = some .beschwerdefuehrer ∧ obsiegend .zurueckgewiesen = some .behoerde ∧
    obsiegend .abgewiesen = some .behoerde ∧ obsiegend .zurueckgezogen = some .behoerde ∧ obsiegend .sonstiger = none ∧
    Partei.gegenpartei .beschwerdefuehrer = .behoerde ∧ Partei.gegenpartei .behoerde = .beschwerdefuehrer := by
  decide

/-- Wie der Antrag auf Aufwandersatz zu behandeln ist. -/
inductive Anspruch where
  /-- Es wurde kein Antrag gestellt: kein Aufwandersatz (Abs 7 Satz 1). -/
  | keinAntrag
  /-- Der Antrag kam nach dem Schluss der mündlichen Verhandlung (Abs 7 Satz 2). -/
  | antragVerspaetet
  /-- Die obsiegende Partei hat Anspruch auf Ersatz ihrer Aufwendungen durch die unterlegene (Abs 1). -/
  | ersatzFuer (obsiegend : Partei)
  deriving DecidableEq, Repr

/-- § 35 Abs 1 und Abs 7 Satz 1 und 2 VwGVG: Die obsiegende Partei hat Anspruch auf Ersatz ihrer Aufwendungen durch die unterlegene Partei;
    der Aufwandersatz ist auf Antrag der Partei zu leisten, der bis zum Schluss der mündlichen Verhandlung gestellt werden kann.
    `antrag` ist der Tag des Antrags (`none`: bis zum Schluss der Verhandlung, im Aufruf festgestellt, wurde keiner gestellt; die Eingabe ist zeitabhängig), `schlussVerhandlung` der Tag des Schlusses der mündlichen Verhandlung (`none`:
    keine Verhandlung). Ohne Antrag steht fest, dass kein Ersatz geleistet wird; ohne Verhandlung oder bei sonstigem Ausgang sagt der Text
    zur Rechtzeitigkeit beziehungsweise zum Obsiegen nichts (`none`).
    @key p35/abs1
    @key p35/abs7/satz1
    @key p35/abs7/satz2 -/
def aufwandersatz (ausgang : Ausgang) (antrag : Option Tag) (schlussVerhandlung : Option Tag) : Option Anspruch :=
  match antrag with
  | none => some .keinAntrag
  | some a =>
    match schlussVerhandlung with
    | none => none
    | some s =>
      if s < a then some .antragVerspaetet
      else (obsiegend ausgang).map Anspruch.ersatzFuer

/-- **Satz (Grenzfälle, beidseitig):** Ohne Antrag kein Ersatz, auch bei Obsiegen (und auch bei sonstigem Ausgang, denn der fehlende Antrag
    steht fest); der Antrag am Tag des Schlusses der Verhandlung ist noch rechtzeitig, am Tag danach verspätet, auch bei Obsiegen; ohne
    Verhandlung oder bei sonstigem Ausgang antwortet das Modell `none`. -/
theorem aufwandersatz_beispiele :
    aufwandersatz .rechtswidrigErklaert none (some 10) = some .keinAntrag ∧ aufwandersatz .sonstiger none (some 10) = some .keinAntrag ∧
    aufwandersatz .rechtswidrigErklaert (some 10) (some 10) = some (.ersatzFuer .beschwerdefuehrer) ∧
    aufwandersatz .abgewiesen (some 9) (some 10) = some (.ersatzFuer .behoerde) ∧
    aufwandersatz .rechtswidrigErklaert (some 11) (some 10) = some .antragVerspaetet ∧
    aufwandersatz .sonstiger (some 11) (some 10) = some .antragVerspaetet ∧
    aufwandersatz .rechtswidrigErklaert (some 5) none = none ∧ aufwandersatz .sonstiger (some 5) (some 10) = none := by
  decide

/-- Die Arten von Aufwendungen nach § 35 Abs 4. -/
inductive Aufwandsart where
  /-- Kommissionsgebühren und Barauslagen, für die der Beschwerdeführer aufzukommen hat (Z 1). -/
  | kommissionsgebuehrenBarauslagen
  /-- Fahrtkosten, die mit der Wahrnehmung seiner Parteirechte in Verhandlungen vor dem Verwaltungsgericht verbunden waren (Z 2). -/
  | fahrtkosten
  /-- Pauschalbetrag für den Schriftsatzaufwand (Z 3). -/
  | schriftsatzaufwand
  /-- Pauschalbetrag für den Verhandlungsaufwand (Z 3). -/
  | verhandlungsaufwand
  /-- Pauschalbetrag für den Vorlageaufwand (Z 3). -/
  | vorlageaufwand
  deriving DecidableEq, Repr

/-- § 35 Abs 4 Satz 1 und Z 1 bis 3 VwGVG: Als Aufwendungen gelten die Kommissionsgebühren und Barauslagen und die Fahrtkosten (nach den
    tatsächlichen Beträgen) sowie die durch Verordnung des Bundeskanzlers festzusetzenden Pauschalbeträge für den Schriftsatz-, den
    Verhandlungs- und den Vorlageaufwand. `true`: der Aufwand wird pauschaliert.
    @key p35/abs4/satz1
    @key p35/abs4/z1
    @key p35/abs4/z2 -/
def pauschaliert : Aufwandsart → Bool
  | .kommissionsgebuehrenBarauslagen => false
  | .fahrtkosten => false
  | .schriftsatzaufwand => true
  | .verhandlungsaufwand => true
  | .vorlageaufwand => true

/-- **Satz (beidseitig):** Kommissionsgebühren, Barauslagen und Fahrtkosten werden nach den tatsächlichen Beträgen ersetzt, die drei
    Aufwandsarten der Z 3 pauschaliert. -/
theorem pauschaliert_beispiele :
    pauschaliert .kommissionsgebuehrenBarauslagen = false ∧ pauschaliert .fahrtkosten = false ∧
    pauschaliert .schriftsatzaufwand = true ∧ pauschaliert .verhandlungsaufwand = true ∧ pauschaliert .vorlageaufwand = true := by
  decide

/-! ## § 52 VwGVG: Kosten in Verwaltungsstrafsachen -/

/-- Die verhängte Strafe, soweit § 52 Abs 2 sie für den Beitrag anrechnet: die Geldstrafe in Cent und die Freiheitsstrafe in Tagen (die
    Ersatzfreiheitsstrafe nicht, siehe „Spannungen“). -/
structure Strafe where
  /-- Die Geldstrafe in Cent. -/
  geldCent : Nat
  /-- Die verhängte Freiheitsstrafe in Tagen. -/
  freiheitsTage : Nat
  deriving DecidableEq, Repr

/-- § 52 Abs 2 Satz 1 zweiter Halbsatz VwGVG: Bei Freiheitsstrafen ist zur Berechnung der Kosten ein Tag Freiheitsstrafe gleich 100 Euro
    anzurechnen (10 000 Cent). -/
def anrechenbarCent (s : Strafe) : Nat := s.geldCent + 10000 * s.freiheitsTage

/-- § 52 Abs 2 Satz 1 erster Halbsatz VwGVG: Der Beitrag zu den Kosten des Beschwerdeverfahrens ist mit 20 % der verhängten Strafe, mindestens
    jedoch mit zehn Euro (1 000 Cent) zu bemessen (abgerundet auf ganze Cent).
    @key p52/abs2/satz1 -/
def beitragCent (s : Strafe) : Nat := max 1000 (anrechenbarCent s * 20 / 100)

/-- **Satz (Grenzfälle, beidseitig):** Geldstrafe von 49,99 Euro und von 50 Euro: zehn Euro (Mindestbetrag); 55 Euro: elf Euro; 100 Euro: 20 Euro;
    ein Tag Freiheitsstrafe: 20 Euro (20 % von 100 Euro); drei Tage und 50 Euro Geldstrafe: 70 Euro (20 % von 350 Euro); keine Strafe:
    zehn Euro. -/
theorem beitrag_beispiele :
    beitragCent ⟨4999, 0⟩ = 1000 ∧ beitragCent ⟨5000, 0⟩ = 1000 ∧ beitragCent ⟨5500, 0⟩ = 1100 ∧ beitragCent ⟨10000, 0⟩ = 2000 ∧
    beitragCent ⟨0, 1⟩ = 2000 ∧ beitragCent ⟨5000, 3⟩ = 7000 ∧ beitragCent ⟨0, 0⟩ = 1000 := by
  decide

/-- **Satz:** Der Beitrag beträgt immer mindestens zehn Euro. -/
theorem beitrag_mindestens_zehn_euro (s : Strafe) : 1000 ≤ beitragCent s := by
  unfold beitragCent
  exact Nat.le_max_left _ _

/-- **Satz:** Bei einer Strafe, die ein Vielfaches von fünf Euro ist, ist der Beitrag ohne Rundung der fünfte Teil der Strafe, soweit er den
    Mindestbetrag überschreitet; die Abrundung auf Cent spielt dann keine Rolle. -/
theorem beitrag_ohne_rundung (s : Strafe) (h : anrechenbarCent s % 500 = 0) (h2 : 1000 ≤ anrechenbarCent s / 5) :
    5 * beitragCent s = anrechenbarCent s := by
  unfold beitragCent
  have h3 : anrechenbarCent s * 20 / 100 = anrechenbarCent s / 5 := by omega
  rw [h3]
  have : max 1000 (anrechenbarCent s / 5) = anrechenbarCent s / 5 := Nat.max_eq_right h2
  rw [this]
  omega

/-- Wie das Verwaltungsgericht über die Strafe entschieden hat. -/
inductive Erledigung where
  /-- Das Straferkenntnis wird (auch teilweise) bestätigt (Abs 1). -/
  | straferkenntnisBestaetigt
  /-- Die verhängte Strafe wird infolge der Beschwerde aufgehoben (Abs 9). -/
  | strafeAufgehoben
  /-- Jede andere Erledigung (zum Beispiel Zurückweisung der Beschwerde): § 52 sagt dazu nichts. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Was § 52 zum Kostenbeitrag bestimmt. -/
inductive Kostenausgang where
  /-- Der Bestrafte hat einen Beitrag zu den Kosten des Beschwerdeverfahrens zu leisten (Abs 1, 2), in Cent. -/
  | beitrag (cent : Nat)
  /-- Die Kosten sind dem Beschwerdeführer nicht aufzuerlegen, weil der Beschwerde auch nur teilweise Folge gegeben wurde (Abs 8). -/
  | keinBeitragTeilerfolg
  /-- Die Kosten des Verfahrens trägt die Behörde, gezahlte sind zurückzuerstatten (Abs 9). -/
  | behoerdeTraegtKosten
  deriving DecidableEq, Repr

/-- § 52 Abs 1, 2, 8 und 9 VwGVG: Bestätigt das Verwaltungsgericht ein Straferkenntnis, ist auszusprechen, dass der Bestrafte einen Beitrag zu
    den Kosten zu leisten hat (20 %, mindestens zehn Euro); die Kosten des Beschwerdeverfahrens sind dem Beschwerdeführer aber nicht
    aufzuerlegen, wenn der Beschwerde auch nur teilweise Folge gegeben wurde (`aenderungZuGunsten`: Strafe herabgesetzt oder Teil des
    Tatbestandes ausgeschieden, VwGH Ra 2024/02/0183); wird die Strafe aufgehoben, trägt die Behörde die Kosten. Für sonstige Erledigungen
    sagt der Text nichts (`none`).
    @key p52/abs1
    @key p52/abs8
    @key p52/abs9 -/
def kostenbeitrag (e : Erledigung) (aenderungZuGunsten : Bool) (s : Strafe) : Option Kostenausgang :=
  match e with
  | .strafeAufgehoben => some .behoerdeTraegtKosten
  | .straferkenntnisBestaetigt =>
      if aenderungZuGunsten then some .keinBeitragTeilerfolg else some (.beitrag (beitragCent s))
  | .sonstige => none

/-- **Satz (Beispiele, alle Ausgänge):** Bestätigt ohne Änderung zu Gunsten: der Beitrag (20 % von 100 Euro); mit Änderung zu Gunsten (Strafe
    herabgesetzt): kein Beitrag; Strafe aufgehoben: die Behörde trägt (auch bei „Änderung“); sonstige Erledigung: nichts geregelt. -/
theorem kostenbeitrag_beispiele :
    kostenbeitrag .straferkenntnisBestaetigt false ⟨10000, 0⟩ = some (.beitrag 2000) ∧
    kostenbeitrag .straferkenntnisBestaetigt true ⟨10000, 0⟩ = some .keinBeitragTeilerfolg ∧
    kostenbeitrag .strafeAufgehoben false ⟨10000, 0⟩ = some .behoerdeTraegtKosten ∧
    kostenbeitrag .strafeAufgehoben true ⟨10000, 0⟩ = some .behoerdeTraegtKosten ∧
    kostenbeitrag .sonstige false ⟨10000, 0⟩ = none ∧ kostenbeitrag .sonstige true ⟨10000, 0⟩ = none ∧
    kostenbeitrag .straferkenntnisBestaetigt false ⟨0, 5⟩ = some (.beitrag 10000) := by
  decide

/-- § 52 Abs 9 VwGVG: Wird eine verhängte Strafe infolge Beschwerde aufgehoben, sind die Kosten des Verfahrens von der Behörde zu tragen, falls
    sie aber schon gezahlt sind, zurückzuerstatten. Der Betrag, den der Bestrafte zurückerhält.
    @key p52/abs9 -/
def rueckerstattungCent (e : Erledigung) (bereitsGezahltCent : Nat) : Nat :=
  match e with
  | .strafeAufgehoben => bereitsGezahltCent
  | _ => 0

/-- **Satz (beidseitig):** Nur bei Aufhebung der Strafe wird erstattet, und zwar alles Gezahlte. -/
theorem rueckerstattung_beispiele :
    rueckerstattungCent .strafeAufgehoben 2500 = 2500 ∧ rueckerstattungCent .straferkenntnisBestaetigt 2500 = 0 ∧
    rueckerstattungCent .sonstige 2500 = 0 := by
  decide

/-- § 52 Abs 3 Satz 1 und 2 VwGVG: Sind im verwaltungsgerichtlichen Verfahren Barauslagen erwachsen (§ 76 AVG), ist dem Bestraften der Ersatz
    aufzuerlegen, soweit sie nicht durch Verschulden einer anderen Person verursacht sind; dies gilt nicht für die Gebühren des dem
    Beschuldigten beigestellten Dolmetschers und Übersetzers. Beträge in Cent, die Teile werden überschneidungsfrei angegeben.
    @key p52/abs3/satz1
    @key p52/abs3/satz2 -/
def barauslagenErsatzCent (gesamt dolmetscherDesBeschuldigten durchFremdesVerschulden : Nat) : Nat :=
  gesamt - dolmetscherDesBeschuldigten - durchFremdesVerschulden

/-- **Satz (Beispiele, beidseitig):** Von 1 000 Cent Barauslagen entfallen 300 auf den Dolmetscher des Beschuldigten und 200 auf fremdes
    Verschulden: 500 sind zu ersetzen; ohne Abzüge alles; sind die Abzüge höher, bleibt nichts (nie ein negativer Betrag). -/
theorem barauslagen_beispiele :
    barauslagenErsatzCent 1000 300 200 = 500 ∧ barauslagenErsatzCent 1000 0 0 = 1000 ∧ barauslagenErsatzCent 1000 600 600 = 0 ∧
    barauslagenErsatzCent 1000 1000 0 = 0 ∧ barauslagenErsatzCent 1000 0 1000 = 0 := by
  decide

/-- **Satz:** Der Ersatz der Barauslagen übersteigt nie die Barauslagen; passen die Abzüge in die Barauslagen, bleibt vom Ersatz genau der
    Rest übrig (die Gebühren des Dolmetschers des Beschuldigten und der fremd verschuldete Teil werden nie auf den Bestraften überwälzt). -/
theorem barauslagen_nie_mehr_als_gesamt (g d f : Nat) :
    barauslagenErsatzCent g d f ≤ g ∧ (d + f ≤ g → barauslagenErsatzCent g d f + d + f = g) := by
  unfold barauslagenErsatzCent
  omega

/-- § 52 Abs 5 VwGVG: Von der Eintreibung der Kostenbeiträge (Abs 1 und § 54d VStG) und der Barauslagen ist abzusehen, wenn mit Grund
    angenommen werden darf, dass sie erfolglos wäre. Ob das anzunehmen ist, ist eine Wertung des Aufrufers; das Ergebnis sagt, ob
    abzusehen ist.
    @key p52/abs5 -/
def eintreibungAbzusehen (erfolglosAnzunehmen : Wertung) : Wertung := erfolglosAnzunehmen
-- Hilfsfunktion ohne eigene Rechenregel: Abs 5 ist eine reine Wertungsvorschrift, das Modell gibt die Wertung des Aufrufers unverändert weiter.

/-- **Satz (alle Ausgänge):** Die Wertung geht unverändert durch: Ist Erfolglosigkeit anzunehmen, ist abzusehen; ist sie nicht anzunehmen, ist
    nicht abzusehen; ist sie offen, bleibt es offen. -/
theorem eintreibung_beispiele :
    eintreibungAbzusehen .ja = .ja ∧ eintreibungAbzusehen .nein = .nein ∧ eintreibungAbzusehen .offen = .offen := by
  decide

/-- § 52 Abs 10 VwGVG: Dem Privatankläger sind in solchen Fällen (Aufhebung der Strafe infolge Beschwerde, Abs 9) nur die durch sein Einschreiten
    tatsächlich verursachten Kosten aufzuerlegen (Cent; nie mehr als die gesamten Kosten). In anderen Fällen sagt Abs 10 nichts (`none`).
    @key p52/abs10 -/
def privatanklaegerKostenCent (strafeAufgehoben : Bool) (gesamt verursachtDurchEinschreiten : Nat) : Option Nat :=
  if strafeAufgehoben then some (min gesamt verursachtDurchEinschreiten) else none

/-- **Satz (beidseitig):** Der Privatankläger trägt nur den verursachten Teil, höchstens aber die gesamten Kosten. -/
theorem privatanklaeger_beispiele :
    privatanklaegerKostenCent true 1000 300 = some 300 ∧ privatanklaegerKostenCent true 1000 0 = some 0 ∧
    privatanklaegerKostenCent true 200 300 = some 200 ∧ privatanklaegerKostenCent false 1000 300 = none := by
  decide

end AustrianLawLean.VwGVG.Kosten
