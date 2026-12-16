import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte

/-!
# Gewerbsmäßiger Diebstahl und räuberischer Diebstahl (§§ 130, 131 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 130 (`NOR40173646`), § 131 (`NOR12029675`).

§ 130 hebt den Strafrahmen eines Diebstahls, wenn der Täter ihn gewerbsmäßig oder als Mitglied einer kriminellen Vereinigung unter Mitwirkung eines anderen Mitglieds begeht. § 131 erfasst den Dieb, der auf frischer Tat betreten wird und Gewalt
anwendet oder mit gegenwärtiger Gefahr für Leib oder Leben droht, um die Beute zu behalten. Der Grunddiebstahl (§§ 127 bis 129) wird nicht neu modelliert: Das Modul nimmt ihn als Eingabe (Art und Erfüllung) und baut die Stufen darauf; die
Prüfung des Grunddelikts selbst steht in `StGB.Delikte`. Das Modell trennt den **Tatbestand** (Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen). Rechtswidrigkeit und Schuld,
Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden. Die Verweise auf den Allgemeinen Teil (§ 5 Abs 2 Absicht, § 7 Abs 2 Folgenzurechnung, § 12 Beteiligung, § 70 Gewerbsmäßigkeit,
§ 89 gegenwärtige Gefahr, § 85 schwere Dauerfolgen) sind Wertungen des Aufrufers.

Zitate:
* **§ 130 Abs 1 StGB:** „Wer einen Diebstahl gewerbsmäßig oder als Mitglied einer kriminellen Vereinigung unter Mitwirkung (§ 12) eines anderen Mitglieds dieser Vereinigung begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 130 Abs 2 StGB:** „Wer auf die in Abs. 1 bezeichnete Weise einen schweren Diebstahl nach § 128 Abs. 1 oder einen Diebstahl nach § 129 Abs. 1 begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 130 Abs 3 StGB:** „Wer auf die in Abs. 1 bezeichnete Weise einen Diebstahl nach § 129 Abs. 2 begeht, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 131 StGB:** „Wer, bei einem Diebstahl auf frischer Tat betreten, Gewalt gegen eine Person anwendet oder sie mit einer gegenwärtigen Gefahr für Leib oder Leben (§ 89) bedroht, um sich oder einem Dritten die weggenommene Sache zu erhalten, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren, wenn die Gewaltanwendung jedoch eine Körperverletzung mit schweren Dauerfolgen (§ 85) oder den Tod eines Menschen zur Folge hat, mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 130 (60 Treffer, 10 gelesen), § 131 (47 Treffer, 10 gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 130, OGH RS0108366** (`ECLI:AT:OGH0002:1997:RS0108366`, 15Os100/97; 15Os181/98; 14Os44/00; …; 2022-03-30): »Für die Annahme der Gewerbsmäßigkeit genügt eine einzige (auch nur versuchte) Tat, sofern darin unter Berücksichtigung ihrer Begleitumstände und Nebenumstände die begriffsessentielle Absicht (Tendenz) des Täters klar augenfällig und unmissverständlich zum Ausdruck kommt, sich durch die wiederkehrende Begehung von Straftaten des selben Deliktstypus (hier: von sieben Einbruchsdiebstählen zwischen ca 22 Uhr bis 10.15 Uhr des folgenden Tages) eine fortlaufende Einnahme verschaffen zu wollen.« Das trägt, dass für die Gewerbsmäßigkeit eine einzige Tat genügen kann (Feld `gewerbsmaessig`; die Wertung bleibt beim Aufrufer).
* **§ 130, OGH RS0092210** (`ECLI:AT:OGH0002:1990:RS0092210`, 15Os130/90; 14Os78/94 (14Os80/94); 15Os133/95; …; 2024-06-26): »Die Annahme der Deliktsqualifikation nach § 130 vierter Fall StGB setzt im Sinne des § 70 StGB voraus, daß der Täter eine derartige strafbare Handlung in der Absicht begeht, sich speziell durch ihre wiederkehrende Begehung, also durch das wiederholte Verüben von Einbruchsdiebstählen, eine fortlaufende Einnahme zu verschaffen.« Auslegung der gewerbsmäßigen Absicht (§ 70) beim vierten Fall; im Modell die Wertung `gewerbsmaessig`.
* **§ 130, OGH RS0092527** (`ECLI:AT:OGH0002:1989:RS0092527`, 13Os49/89; 11Os32/92; 14Os122/92; …; 2022-03-24): »"Wiederkehrend" und "fortlaufend" bedeutet nicht zeitlich unbegrenzt, sondern nur die Erstreckung über einen längeren Zeitraum (hier: drei Monate). Dabei war der Tatplan von vornherein auf drei Monate beschränkt.« „Wiederkehrend“ und „fortlaufend“ verlangen keine zeitlich unbegrenzte Absicht (Wertung `gewerbsmaessig`).
* **§ 130, OGH RS0131765** (`ECLI:AT:OGH0002:2017:RS0131765`, 15Os113/17g; 14Os102/20m; 2020-11-03): »„Solche Taten“ iSd § 70 Abs 1 Z 3 StGB meint die Verwirklichung jenes Tatbestands, dessen gewerbsmäßige Begehung geprüft wird. Im Fall des § 130 Abs 2 StGB hat sich diese Prüfung auf (irgend-)eine der dort nebeneinander gleichwertig genannten Qualifikationen des § 128 Abs 1 (Z 1 bis 5) StGB und des § 129 Abs 1 (Z 1 bis 4) StGB zu beziehen. Jede der in einer dieser Begehungsformen verwirklichten – dadurch für sich mit bis zu drei Jahren Freiheitsstrafe bedrohten – Taten kommt daher als Vortat iSd § 70 Abs 1 Z 3 StGB zur Begründung eines nach § 130 Abs 2 (gleichgültig ob erster oder zweiter Fall) StGB qualifizierten Diebstahls in Frage.« Das trägt, dass bei Abs 2 jede der nebeneinander gleichwertig genannten Qualifikationen als Grunddiebstahl in Frage kommt (Wert `Basis.schwer128Abs1`, `Basis.einbruch129Abs1`).
* **§ 130, OGH RS0132113** (`ECLI:AT:OGH0002:2018:RS0132113`, 14Os50/18m; 2018-07-03): »Auch nach § 129 Abs 2 Z 1 StGB qualifizierte Diebstähle sind taugliche Vortaten (§ 70 Abs 2 Z 3 StGB) für die Annahme der Gewerbsmäßigkeitsqualifikation nach § 130 Abs 2 StGB eines nach § 129 Abs 1 StGB qualifizierten Diebstahls.« Auch ein nach § 129 Abs 2 Z 1 qualifizierter Diebstahl ist tauglicher Vortat für die Gewerbsmäßigkeit (Abs 2); im Modell die Wertung `gewerbsmaessig`.
* **§ 130, OGH RS0086543** (`ECLI:AT:OGH0002:1977:RS0086543`, 12Os13/76 (12Os14/76); 9Os174/78 (9Os175/78); 11Os29/80; …; 2023-11-15): »Kenntnis vom gewerbsmäßigen Handeln des unmittelbaren Täters genügt für gleichartige strafrechtliche Beurteilung der übrigen Beteiligten nicht.« Für die Beteiligten kommt es nicht nur auf die Kenntnis an (Beteiligung, § 12; nicht modelliert).
* **§ 130, OGH RS0133638** (`ECLI:AT:OGH0002:2021:RS0133638`, 12Os25/21z; 2021-04-22): »Die Qualifikation nach § 130 Abs 3 StGB erfasst nach ihrem Telos (ähnlich den an die Gewerbsmäßigkeit anknüpfenden Diebstahlsqualifikationen) allein kriminelle Vereinigungen, die sich auf eine bestimmte Art qualifizierter Diebstähle festgelegt haben. Urteilsfeststellungen, wonach die kriminelle Vereinigung erkennbar auf die Begehung von Raubtaten ausgelegt war, reichen sohin für die Qualifikation nach § 130 Abs 3 StGB nicht aus.« Das trägt das Feld `vereinigungAufDiebstahlAusgerichtet` (nur Abs 3).
* **§ 130, OGH RS0113904** (`ECLI:AT:OGH0002:2000:RS0113904`, 13Os68/00; 13Os53/02; 11Os14/04; …; 2025-10-15): »Anders als im Fall von Idealkonkurrenz können im Fall von Realkonkurrenz die Qualifikationen nach § 130 erster und vierter Fall StGB zusammentreffen.« Konkurrenz der Qualifikationen; nicht modelliert.
* **§ 130, OGH RS0116020** (`ECLI:AT:OGH0002:2002:RS0116020`, 15Os164/01; 13Os53/02; 13Os18/03; …; 2025-09-17): »Hat der Angeklagte aber mehrere (hier: drei) selbständige, als (gewerbsmäßig schwerer) Diebstahl abgeurteilte Taten, verübt, ist der Erschwerungsgrund des § 33 Z 1 StGB schon durch die Wiederholung der Tat erfüllt.« Strafzumessung; nicht modelliert.
* **§ 130, OGH RS0090687** (`ECLI:AT:OGH0002:1976:RS0090687`, 9Os65/76; 13Os145/76; 10Os20/76; …; 2026-06-30): »Für gewerbsmäßigen schweren Betrug (zweiter Strafsatz) muss jede einzelne beabsichtigte wiederkehrende Begehung für sich allein ein schwerer Betrug (§ 147 StGB) sein.« Betrifft § 148 (Betrug), nicht § 130; nicht modelliert.
* **§ 131, OGH RS0093828** (`ECLI:AT:OGH0002:1977:RS0093828`, 12Os166/77; 12Os11/80; 11Os51/82; …; 2022-11-07): »§ 131 StGB setzt als Grunddelikt einen Diebstahl, somit Sachwegnahme mit Bereicherungsvorsatz (Gewahrsamsübergang vom Opfer auf den Täter) vor der Gewaltanwendung oder Drohung voraus.« Das trägt das Feld `grunddiebstahl`: § 131 setzt einen Diebstahl voraus, also Sachwegnahme mit Bereicherungsvorsatz (Gewahrsamsübergang vor der Gewalt).
* **§ 131, OGH RS0093667** (`ECLI:AT:OGH0002:1987:RS0093667`, 15Os103/87; 16Os50/91; 13Os73/05t; …; 2023-10-24): »auf der subjektiven Tatseite« Das trägt das Feld `absichtBeuteErhalten`: § 5 Abs 2 verlangt Absicht.
* **§ 131, OGH RS0093597** (`ECLI:AT:OGH0002:1992:RS0093597`, 14Os140/92; 14Os81/95; 13Os142/96; …; 2026-05-06): »Unter den Begriff der Gewalt im Sinne des § 131 StGB fällt jeder Einsatz einer physischen Kraft zur Überwindung eines wirklichen oder vermeintlichen Widerstandes, wobei eine besondere körperliche Kraftanstrengung nicht erforderlich ist; genug daran, dass es gerade der tätergewollte Krafteinsatz ist, der das Opfer dazu veranlasst, von seinem Bestreben, die weggenommene Sache wieder zu erlangen, Abstand zu nehmen und der solcherart dazu führt, dass der Dieb den Gewahrsam an der Diebsbeute aufrecht erhalten kann. Dass die Intensität der aufgewendeten physischen Kraft eine zur Willensbrechung beim Opfer geeignete Schwere erreicht hat, ist nicht erforderlich.« Auslegung von „Gewalt“ (Wertung `gewalt`).
* **§ 131, OGH RS0124007** (`ECLI:AT:OGH0002:2008:RS0124007`, 14Os113/08m; 14Os165/10y; 12Os150/12v; …; 2026-02-17): »Bei von vornherein auf die Anwendung räuberischer Mittel zum Zweck der Sachwegnahme gerichtetem Tätervorsatz, ist die Tat auch dann als Raub zu beurteilen, wenn der Täter dem Opfer die Beute unter einem Vorwand herauslockte und die unmittelbar nachfolgende Gewaltanwendung gegen den zu erwartenden Widerstand des Opfers beim Wegnahmevorgang einkalkulierte. Hingegen käme räuberischer Diebstahl in Betracht, wenn der Täter die Gewalt erst einsetzte, nachdem er bei einem Diebstahl auf frischer Tat betreten wurde, sich die Gewaltübung also erst für den Täter überraschend aus der Situation ergab.« Das trägt das Feld `tatplanVonVornhereinRaeuberisch`: War der Tatplan von vornherein auf räuberische Mittel gerichtet, kommt Raub (§ 142) statt § 131 in Betracht; im Modell `keinTatbestand` für § 131.
* **§ 131, OGH RS0093727** (`ECLI:AT:OGH0002:1984:RS0093727`, 10Os40/84; 11Os28/85; 10Os182/86; …; 2022-09-29): »im Zug der heimlichen Tatbegehung einen Mitgewahrsam daran erlangt hat« Das trägt die Auslegung von „weggenommen“ (Wertung `grunddiebstahl`).
* **§ 131, OGH RS0093704** (`ECLI:AT:OGH0002:1994:RS0093704`, 11Os52/94; 14Os81/95; 15Os38/96; …; 2022-09-29): »Nach herrschender Rechtsprechung kann die Qualifikation des Diebstahls als räuberisch im Sinn des § 131 StGB bereits nach Erlangung bloßen Mitgewahrsams durch den Dieb, also noch im Versuchsstadium, verwirklicht werden. Hat der Täter durch eine Versuchshandlung bereits Mitgewahrsam an einer Sache erlangt, so schließt seine mit der Gewaltanwendung (oder Drohung) verbundene Absicht auf Umwandlung seines Mitgewahrsams in einen Alleingewahrsam auch die - für die Erfüllung der inneren Tatseite des § 131 StGB erforderliche - Absicht auf Erhaltung des Mitgewahrsams ein. Unverzichtbare Voraussetzung für die Anwendbarkeit der - gegenüber § 142 StGB privilegierten - Strafbestimmung des § 131 StGB bleibt freilich, dass der Täter Gewalt (oder Drohung) erst einsetzt, nachdem er "bei einem Diebstahl auf frischer Tat betreten" wurde, was bedingt, dass sein Tatplan nicht von vornherein auf die Anwendung räuberischer Mittel zum Zweck der Sachwegnahme gerichtet war. In diesem Umstand - dass "sich die Gewaltanwendung typischerweise aus der Situation für den Täter überraschend ergibt" (EBRV 1971,278) - liegt auch das unwertvermindernde Charakteristikum des räuberischen Diebstahls gegenüber dem Raub.« Bestätigt, dass die Qualifikation schon nach bloßem Mitgewahrsam, also im Versuchsstadium, möglich ist; die Wertung `grunddiebstahl` bleibt beim Aufrufer.
* **§ 131, OGH RS0093767** (`ECLI:AT:OGH0002:1981:RS0093767`, 10Os192/80; 11Os143/81; 12Os137/84; …; 2020-09-10): »Das Ergreifen einer Sache durch den Täter muss nicht zwangsläufig zum Gewahrsamsverlust des bisherigen Inhabers führen. Bleibt sie vorderhand nichtsdestoweniger noch in dessen tatsächlichem Machtbereich, so kann sie durchaus Objekt eines durch nachfolgende Gewalt oder (tatbestandsmäßige) Drohung begangenen Raubes sein.« Zur Abgrenzung zum Raub; nicht modelliert.
* **§ 131, OGH RS0093652** (`ECLI:AT:OGH0002:1978:RS0093652`, 12Os68/78; 10Os188/78; 9Os131/79; …; 2019-06-27): »Räuberischer Diebstahl, wenn die Gewalt zur Erhaltung der bereits weggenommenen, aber noch nicht in Sicherheit gebrachten Sache dient.« Gewalt zur Erhaltung der schon weggenommenen, noch nicht in Sicherheit gebrachten Sache (Wertung `gewalt`).
* **§ 131, OGH RS0092816** (`ECLI:AT:OGH0002:1975:RS0092816`, 10Os110/75; 9Os12/76; 10Os61/76; …; 2026-05-06): »Körperverletzungen bei räuberischen Diebstahl, die nicht schwere Dauerfolgen oder den Tod eines Menschen zur Folge haben, sind nicht gesondert nach § 83 Abs 1 StGB zuzurechnen, sondern nur als Erschwerungsumstand im Rahmen des ersten Strafsatzes des § 131 StGB zu berücksichtigen.« Konkurrenz: Körperverletzungen ohne schwere Dauerfolgen sind nur Erschwerungsumstand; nicht modelliert.
* **§ 131, OGH RS0120379** (`ECLI:AT:OGH0002:2005:RS0120379`, 13Os102/05g; 15Os6/11p; 15Os98/11t; …; 2026-05-19): »Der Einsatz betäubender Mittel ist als Gewalt« Zur Auslegung von „Gewalt“ (Wertung `gewalt`); die weiteren Voraussetzungen dieses Rechtssatzes sind nicht modelliert.

## Spannungen

* **§ 128 Abs 2 in § 130:** § 130 Abs 2 nennt „einen schweren Diebstahl nach § 128 Abs. 1“ und „einen Diebstahl nach § 129 Abs. 1“; ein Diebstahl nach § 128 Abs 2 (Wert über 300 000 Euro) ist nicht genannt. Abs 1 sagt dagegen „einen Diebstahl“ und erfasst nach dem Wortlaut auch den Diebstahl nach § 128 Abs 2. Ob für diesen Grunddiebstahl der Rahmen des Abs 1 gilt oder ein höherer, sagt der Wortlaut nicht und eine Rechtsprechung dazu wurde nicht gelesen; das Modell entscheidet das nicht und gibt bei erfülltem Tatbestand `rahmenOffen` (`abs128_2_rahmen_offen`), nie `keinTatbestand` aus dem Schweigen der Abs 2 und 3. § 128 Abs 2 hat einen eigenen Rahmen, der davon unberührt bleibt.
* **Telos des Abs 3 (RS0133638):** Der Rechtssatz beschränkt die kriminelle Vereinigung in Abs 3 auf solche, die sich auf eine bestimmte Art qualifizierter Diebstähle festgelegt haben. Der Wortlaut des Abs 3 sagt das nicht. Das Modell folgt dem Rechtssatz beim Abs 3 und prüft den Vereinigungsweg der Abs 1 und 2 nicht darauf (keine Rechtsprechung dazu abgefragt).
* **Gewalt bei § 131 (RS0120379, RS0093597):** Der erweiterte Gewaltbegriff bei Betäubungsmitteln hat strenge Voraussetzungen; das Modell überlässt die Wertung `gewalt` dem Aufrufer.

## Befunde

* **§ 130 hat drei Stufen (`beurteile130_ausgaenge`):** Einfacher Diebstahl: bis drei Jahre; schwerer Diebstahl nach § 128 Abs 1 oder Einbruch nach § 129 Abs 1: sechs Monate bis fünf Jahre; Diebstahl nach § 129 Abs 2: ein bis zehn Jahre. Die beiden letzten sind Verbrechen. Beim Diebstahl nach § 128 Abs 2 ist der Tatbestand nach Abs 1 erfüllt, der Rahmen aber `rahmenOffen` (siehe Spannungen).
* **Zwei Wege (`beurteile130_ausgaenge`):** Gewerbsmäßigkeit oder Vereinigung mit Mitwirkung genügen je allein; ohne beide ist § 130 nicht erfüllt.
* **§ 131 hat zwei Stufen (`beurteile131_ausgaenge`):** sechs Monate bis fünf Jahre; mit schweren Dauerfolgen oder Tod fünf bis fünfzehn Jahre; beides Verbrechen.
* **Ohne Betreten auf frischer Tat oder bei vorgefasstem Raubplan kein § 131 (`ohne_frische_tat_kein_tatbestand131`, `raubplan_kein_tatbestand131`):** Das sagt nichts über Raub oder Nötigung.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Gewerbsmäßigkeit, Mitwirkung, Gewalt, Drohung, gegenwärtige Gefahr, frische Tat, Absicht, Zurechnung der Folge), sind Wertungen des Aufrufers.

## Nicht modelliert

* Der Grunddiebstahl (siehe `StGB.Delikte`), § 142 (Raub), § 70, § 12, Konkurrenz (RS0113904, RS0092816), Strafzumessung (RS0116020), Rechtswidrigkeit und Schuld, Versuch (§ 15), Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 130, 131 StGB, OGH RS0108366, RS0092210, RS0092527, RS0131765, RS0132113, RS0086543, RS0133638, RS0113904 | `rahmen_grenzen`, `rahmen_deliktsart`, `beurteile130_ausgaenge`, `abs128_2_rahmen_offen`, `ohne_diebstahl_kein_tatbestand130`, `beurteile131_ausgaenge`

namespace AustrianLawLean.StGB.Diebstahlsqualifikation

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen (und, wo das Gesetz sie nennt, wahlweise Geldstrafe). -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob ein höherer oder niedrigerer Rahmen gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  deriving DecidableEq, Repr

/-- § 130 Abs 1: bis zu drei Jahren.
    @key p130/abs1 -/
def rahmen130Abs1 : Strafrahmen := ⟨0, 36, none⟩

/-- § 130 Abs 2 und § 131 erster Strafsatz: sechs Monate bis fünf Jahre.
    @key p130/abs2 @key p131/t1 -/
def rahmenSechsMonateBisFuenfJahre : Strafrahmen := ⟨6, 60, none⟩

/-- § 130 Abs 3: ein Jahr bis zehn Jahre.
    @key p130/abs3 -/
def rahmen130Abs3 : Strafrahmen := ⟨12, 120, none⟩

/-- § 131 zweiter Strafsatz: fünf bis fünfzehn Jahre. -/
def rahmen131Folge : Strafrahmen := ⟨60, 180, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt Unter- und Obergrenze zu und weder einen Monat darunter noch darüber. -/
theorem rahmen_grenzen :
    rahmen130Abs1.zulaessig 36 = true ∧ rahmen130Abs1.zulaessig 37 = false ∧
    rahmenSechsMonateBisFuenfJahre.zulaessig 5 = false ∧ rahmenSechsMonateBisFuenfJahre.zulaessig 6 = true ∧
    rahmenSechsMonateBisFuenfJahre.zulaessig 60 = true ∧ rahmenSechsMonateBisFuenfJahre.zulaessig 61 = false ∧
    rahmen130Abs3.zulaessig 11 = false ∧ rahmen130Abs3.zulaessig 12 = true ∧ rahmen130Abs3.zulaessig 120 = true ∧ rahmen130Abs3.zulaessig 121 = false ∧
    rahmen131Folge.zulaessig 59 = false ∧ rahmen131Folge.zulaessig 60 = true ∧ rahmen131Folge.zulaessig 180 = true ∧ rahmen131Folge.zulaessig 181 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmen130Abs1.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17):** Der Rahmen des Abs 1 ist ein Vergehen, die anderen drei sind Verbrechen. -/
theorem rahmen_deliktsart :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen130Abs1) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmenSechsMonateBisFuenfJahre) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen130Abs3) = .verbrechen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmen131Folge) = .verbrechen := by
  decide

/-- Hilfssatz: Ein verneintes rechtes Glied macht das Kleene-„und“ zu `nein`, gleich wie das linke ausfällt. -/
theorem und_nein_rechts (a : Wertung) : und a .nein = .nein := by
  cases a <;> rfl

/-- Hilfssatz: Ein verneintes linkes Glied macht das Kleene-„und“ zu `nein`, gleich wie das rechte ausfällt. -/
theorem und_nein_links (a : Wertung) : und .nein a = .nein := by
  cases a <;> rfl

/-- Aus einer Liste von Bedingungen mit Rahmen (höchster zuerst) wählt die Rechtsfolge: Der erste Rahmen, dessen Bedingung `ja` ist, gilt, wenn vorher keine Bedingung offen war; war vorher eine offen, ist
    der Rahmen offen; sonst gilt der Grundrahmen (auch hier `rahmenOffen`, wenn eine Bedingung offen war). -/
def waehleRahmen (stufen : List (Wertung × Strafrahmen)) (grund : Strafrahmen) (offenGesehen : Bool) : Ergebnis :=
  match stufen with
  | [] => if offenGesehen then .rahmenOffen else .strafbar grund
  | (.ja, r) :: _ => if offenGesehen then .rahmenOffen else .strafbar r
  | (.nein, _) :: rest => waehleRahmen rest grund offenGesehen
  | (.offen, _) :: rest => waehleRahmen rest grund true

/-- **Satz (Wirkung offener Bedingungen):** Eine offene Bedingung vor einer erfüllten macht den Rahmen offen; steht eine Bedingung offen, bleibt es auch ohne weitere Stufe offen; ohne offene Bedingung gilt die erste erfüllte Stufe, sonst der Grundrahmen. -/
theorem waehleRahmen_offen_wirkt (a b g : Strafrahmen) :
    waehleRahmen [(.offen, a), (.ja, b)] g false = .rahmenOffen ∧ waehleRahmen [(.nein, a)] g true = .rahmenOffen ∧ waehleRahmen [(.ja, a)] g true = .rahmenOffen ∧
    waehleRahmen [(.ja, a), (.ja, b)] g false = .strafbar a ∧ waehleRahmen [(.nein, a), (.ja, b)] g false = .strafbar b ∧ waehleRahmen [(.nein, a)] g false = .strafbar g := by
  simp [waehleRahmen]

/-! ## § 130: Gewerbsmäßiger Diebstahl und Diebstahl im Rahmen einer kriminellen Vereinigung -/

/-- Die Art des Grunddiebstahls (Eingabe aus der Prüfung nach `StGB.Delikte`). -/
inductive Basis where
  /-- Einfacher Diebstahl (§ 127). -/
  | einfach127
  /-- Schwerer Diebstahl nach § 128 Abs 1. -/
  | schwer128Abs1
  /-- Diebstahl durch Einbruch nach § 129 Abs 1. -/
  | einbruch129Abs1
  /-- Diebstahl nach § 129 Abs 2 (Wohnstätte, Waffe). -/
  | einbruch129Abs2
  /-- Schwerer Diebstahl nach § 128 Abs 2 (Wert über 300 000 Euro); von Abs 2 und 3 des § 130 nicht genannt, von Abs 1 („einen Diebstahl“) erfasst; der Rahmen ist offen. -/
  | schwer128Abs2
  deriving DecidableEq, Repr

/-- Der Sachverhalt für § 130. -/
structure Gewerbsmaessig where
  /-- Die Art des Grunddiebstahls (Tatsache des Aufrufers). -/
  basis : Basis
  /-- Der Grunddiebstahl ist erfüllt (Wertung; Eingabe aus `StGB.Delikte`). -/
  diebstahlErfuellt : Wertung := .offen
  /-- Der Täter handelt gewerbsmäßig (§ 70; Wertung; RS0108366, RS0092210, RS0092527). -/
  gewerbsmaessig : Wertung := .offen
  /-- Der Täter handelt als Mitglied einer kriminellen Vereinigung unter Mitwirkung (§ 12) eines anderen Mitglieds (Wertung). -/
  vereinigungMitMitwirkung : Wertung := .offen
  /-- Abs 3: Die Vereinigung ist auf eine bestimmte Art qualifizierter Diebstähle festgelegt (Wertung; RS0133638). -/
  vereinigungAufDiebstahlAusgerichtet : Wertung := .offen
  deriving Repr

/-- Der Weg der Qualifikation: Gewerbsmäßigkeit oder (beim Abs 3 nur bei auf Diebstähle ausgerichteter) Vereinigung mit Mitwirkung (Kleene-„oder“).
    @key p130/abs1 @key p130/abs2 @key p130/abs3 -/
def weg (s : Gewerbsmaessig) : Wertung :=
  match s.basis with
  | .einbruch129Abs2 => oder s.gewerbsmaessig (und s.vereinigungMitMitwirkung s.vereinigungAufDiebstahlAusgerichtet)
  | _ => oder s.gewerbsmaessig s.vereinigungMitMitwirkung

/-- Der Rahmen je Art des Grunddiebstahls; für den Diebstahl nach § 128 Abs 2 sagt der Wortlaut des § 130 nichts (`none`, Rahmen offen). -/
def rahmenJeBasis (b : Basis) : Option Strafrahmen :=
  match b with
  | .einfach127 => some rahmen130Abs1
  | .schwer128Abs1 => some rahmenSechsMonateBisFuenfJahre
  | .einbruch129Abs1 => some rahmenSechsMonateBisFuenfJahre
  | .einbruch129Abs2 => some rahmen130Abs3
  | .schwer128Abs2 => none

/-- § 130: Grunddiebstahl erfüllt und Weg der Qualifikation, mit dem Rahmen je nach Grunddiebstahl; ohne Rahmen im Wortlaut (§ 128 Abs 2) `rahmenOffen`.
    @key p130/abs1 -/
def beurteile130 (s : Gewerbsmaessig) : Ergebnis :=
  match und s.diebstahlErfuellt (weg s) with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match rahmenJeBasis s.basis with
    | some r => .strafbar r
    | none => .rahmenOffen

/-- Ein Sachverhalt, in dem § 130 Abs 1 voll erfüllt ist (Beispiel): einfacher Diebstahl, gewerbsmäßig. -/
def voll130 : Gewerbsmaessig :=
  { basis := .einfach127, diebstahlErfuellt := .ja, gewerbsmaessig := .ja, vereinigungMitMitwirkung := .nein, vereinigungAufDiebstahlAusgerichtet := .nein }

/-- Das Beispiel `voll130` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll130_entschieden :
    voll130.diebstahlErfuellt ≠ .offen ∧ voll130.gewerbsmaessig ≠ .offen ∧ voll130.vereinigungMitMitwirkung ≠ .offen ∧ voll130.vereinigungAufDiebstahlAusgerichtet ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll130` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll130_beispieldaten :
    voll130.basis = .einfach127 :=
  rfl

/-- Befund (§ 130, alle Ausgänge): drei Stufen je nach Grunddiebstahl; beide Wege genügen je allein; kein Weg oder Grunddiebstahl nicht erfüllt: kein Tatbestand; Diebstahl nach § 128 Abs 2: Tatbestand erfüllt, Rahmen offen (nicht genannt in Abs 2 und 3); Abs 3 verlangt die Ausrichtung der Vereinigung; offene Wertungen: `offen`. -/
theorem beurteile130_ausgaenge :
    beurteile130 voll130 = .strafbar rahmen130Abs1 ∧
    beurteile130 { voll130 with gewerbsmaessig := .nein, vereinigungMitMitwirkung := .ja } = .strafbar rahmen130Abs1 ∧
    beurteile130 { voll130 with gewerbsmaessig := .nein } = .keinTatbestand ∧
    beurteile130 { voll130 with diebstahlErfuellt := .nein } = .keinTatbestand ∧
    beurteile130 { voll130 with basis := .schwer128Abs1 } = .strafbar rahmenSechsMonateBisFuenfJahre ∧
    beurteile130 { voll130 with basis := .einbruch129Abs1 } = .strafbar rahmenSechsMonateBisFuenfJahre ∧
    beurteile130 { voll130 with basis := .einbruch129Abs2 } = .strafbar rahmen130Abs3 ∧
    beurteile130 { voll130 with basis := .einbruch129Abs2, gewerbsmaessig := .nein, vereinigungMitMitwirkung := .ja } = .keinTatbestand ∧
    beurteile130 { voll130 with basis := .einbruch129Abs2, gewerbsmaessig := .nein, vereinigungMitMitwirkung := .ja, vereinigungAufDiebstahlAusgerichtet := .ja } = .strafbar rahmen130Abs3 ∧
    beurteile130 { voll130 with basis := .schwer128Abs2 } = .rahmenOffen ∧
    beurteile130 { voll130 with basis := .schwer128Abs2, diebstahlErfuellt := .nein } = .keinTatbestand ∧
    beurteile130 { voll130 with basis := .schwer128Abs2, diebstahlErfuellt := .offen } = .offen ∧
    beurteile130 { voll130 with basis := .schwer128Abs2, gewerbsmaessig := .nein } = .keinTatbestand ∧
    beurteile130 { voll130 with gewerbsmaessig := .offen } = .offen ∧
    beurteile130 { voll130 with diebstahlErfuellt := .offen } = .offen ∧
    beurteile130 { voll130 with gewerbsmaessig := .offen, vereinigungMitMitwirkung := .ja } = .strafbar rahmen130Abs1 := by
  decide

/-- **Satz (§ 128 Abs 2 in § 130):** Beim Diebstahl nach § 128 Abs 2 ist das Ergebnis bei erfülltem Grunddiebstahl und erfülltem Weg `rahmenOffen`, nie `keinTatbestand` aus dem Schweigen des Wortlauts. -/
theorem abs128_2_rahmen_offen (s : Gewerbsmaessig) (h : s.basis = .schwer128Abs2) (hj : und s.diebstahlErfuellt (weg s) = .ja) :
    beurteile130 s = .rahmenOffen := by
  simp [beurteile130, hj, rahmenJeBasis, h]

/-- **Satz (nie ohne Grunddiebstahl):** Ist der Grunddiebstahl nicht erfüllt, ist § 130 nicht erfüllt. -/
theorem ohne_diebstahl_kein_tatbestand130 (s : Gewerbsmaessig) (h : s.diebstahlErfuellt = .nein) : beurteile130 s = .keinTatbestand := by
  unfold beurteile130
  simp [h, und_nein_links]

/-! ## § 131: Räuberischer Diebstahl -/

/-- Der Sachverhalt für § 131. -/
structure Raeuberisch where
  /-- Der Grunddiebstahl liegt vor: Sachwegnahme (auch Mitgewahrsam) mit Bereicherungsvorsatz (Wertung; RS0093828, RS0093727). -/
  grunddiebstahl : Wertung := .offen
  /-- Der Täter wird auf frischer Tat betreten (Wertung). -/
  aufFrischerTatBetreten : Wertung := .offen
  /-- Der Täter wendet Gewalt gegen eine Person an (Wertung; RS0093597, RS0093652). -/
  gewalt : Wertung := .offen
  /-- Der Täter bedroht die Person mit gegenwärtiger Gefahr für Leib oder Leben (§ 89; Wertung). -/
  drohungMitGefahr : Wertung := .offen
  /-- Der Täter handelt in der Absicht (§ 5 Abs 2), sich oder einem Dritten die weggenommene Sache zu erhalten (Wertung; RS0093667). -/
  absichtBeuteErhalten : Wertung := .offen
  /-- Der Tatplan war von vornherein auf räuberische Mittel zur Wegnahme gerichtet (Wertung; RS0124007): dann kein § 131, sondern Raub. -/
  tatplanVonVornhereinRaeuberisch : Wertung := .offen
  /-- Die Gewaltanwendung hat eine Körperverletzung mit schweren Dauerfolgen (§ 85) oder den Tod zur Folge (Wertung). -/
  schwereFolge : Wertung := .offen
  /-- Die schwere Folge ist dem Täter zuzurechnen (Wertung; § 7 Abs 2). -/
  folgeZuzurechnen : Wertung := .offen
  deriving Repr

/-- § 131: Grunddiebstahl, auf frischer Tat betreten, Gewalt oder Drohung, Absicht, kein von vornherein räuberischer Tatplan (Kleene-„und“).
    @key p131/t1 -/
def tatbestand131 (s : Raeuberisch) : Wertung :=
  und (und s.grunddiebstahl s.aufFrischerTatBetreten) (und (oder s.gewalt s.drohungMitGefahr) (und s.absichtBeuteErhalten (nicht s.tatplanVonVornhereinRaeuberisch)))

/-- § 131 mit den zwei Strafsätzen. -/
def beurteile131 (s : Raeuberisch) : Ergebnis :=
  match tatbestand131 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => waehleRahmen [(und s.schwereFolge s.folgeZuzurechnen, rahmen131Folge)] rahmenSechsMonateBisFuenfJahre false

/-- Ein Sachverhalt, in dem § 131 voll erfüllt ist (Beispiel). -/
def voll131 : Raeuberisch :=
  { grunddiebstahl := .ja, aufFrischerTatBetreten := .ja, gewalt := .ja, drohungMitGefahr := .nein, absichtBeuteErhalten := .ja,
    tatplanVonVornhereinRaeuberisch := .nein, schwereFolge := .nein, folgeZuzurechnen := .nein }

/-- Das Beispiel `voll131` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll131_entschieden :
    voll131.grunddiebstahl ≠ .offen ∧ voll131.aufFrischerTatBetreten ≠ .offen ∧ voll131.gewalt ≠ .offen ∧ voll131.drohungMitGefahr ≠ .offen ∧ voll131.absichtBeuteErhalten ≠ .offen ∧ voll131.tatplanVonVornhereinRaeuberisch ≠ .offen ∧ voll131.schwereFolge ≠ .offen ∧ voll131.folgeZuzurechnen ≠ .offen := by
  decide

/-- Befund (§ 131, alle Ausgänge): sechs Monate bis fünf Jahre; Drohung statt Gewalt genügt; mit schwerer Folge: fünf bis fünfzehn Jahre; ohne Grunddiebstahl, ohne frische Tat, ohne Gewalt oder Drohung, ohne Absicht oder bei von vornherein räuberischem Plan: kein Tatbestand; offene Wertungen: `offen`, offene Folge: `rahmenOffen`. -/
theorem beurteile131_ausgaenge :
    beurteile131 voll131 = .strafbar rahmenSechsMonateBisFuenfJahre ∧
    beurteile131 { voll131 with gewalt := .nein, drohungMitGefahr := .ja } = .strafbar rahmenSechsMonateBisFuenfJahre ∧
    beurteile131 { voll131 with schwereFolge := .ja, folgeZuzurechnen := .ja } = .strafbar rahmen131Folge ∧
    beurteile131 { voll131 with schwereFolge := .ja, folgeZuzurechnen := .nein } = .strafbar rahmenSechsMonateBisFuenfJahre ∧
    beurteile131 { voll131 with schwereFolge := .nein, folgeZuzurechnen := .ja } = .strafbar rahmenSechsMonateBisFuenfJahre ∧
    beurteile131 { voll131 with schwereFolge := .ja, folgeZuzurechnen := .offen } = .rahmenOffen ∧
    beurteile131 { voll131 with schwereFolge := .offen, folgeZuzurechnen := .ja } = .rahmenOffen ∧
    beurteile131 { voll131 with grunddiebstahl := .nein } = .keinTatbestand ∧
    beurteile131 { voll131 with aufFrischerTatBetreten := .nein } = .keinTatbestand ∧
    beurteile131 { voll131 with gewalt := .nein } = .keinTatbestand ∧
    beurteile131 { voll131 with absichtBeuteErhalten := .nein } = .keinTatbestand ∧
    beurteile131 { voll131 with tatplanVonVornhereinRaeuberisch := .ja } = .keinTatbestand ∧
    beurteile131 { voll131 with grunddiebstahl := .offen } = .offen ∧
    beurteile131 { voll131 with aufFrischerTatBetreten := .offen } = .offen ∧
    beurteile131 { voll131 with gewalt := .offen } = .offen ∧
    beurteile131 { voll131 with absichtBeuteErhalten := .offen } = .offen ∧
    beurteile131 { voll131 with tatplanVonVornhereinRaeuberisch := .offen } = .offen ∧
    beurteile131 { voll131 with gewalt := .offen, drohungMitGefahr := .ja } = .strafbar rahmenSechsMonateBisFuenfJahre := by
  decide

/-- **Satz (RS0124007):** Ohne Betreten auf frischer Tat ist § 131 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem ohne_frische_tat_kein_tatbestand131 (s : Raeuberisch) (h : s.aufFrischerTatBetreten = .nein) : beurteile131 s = .keinTatbestand := by
  unfold beurteile131 tatbestand131
  simp [h, und]
  cases s.grunddiebstahl <;> simp

/-- **Satz (RS0124007):** War der Tatplan von vornherein räuberisch, ist § 131 nicht erfüllt (in Betracht kommt Raub); das sagt nichts über den Raub. -/
theorem raubplan_kein_tatbestand131 (s : Raeuberisch) (h : s.tatplanVonVornhereinRaeuberisch = .ja) : beurteile131 s = .keinTatbestand := by
  unfold beurteile131 tatbestand131
  have hn : nicht s.tatplanVonVornhereinRaeuberisch = .nein := by simp [h, nicht]
  rw [hn, und_nein_rechts, und_nein_rechts, und_nein_rechts]

end AustrianLawLean.StGB.Diebstahlsqualifikation
