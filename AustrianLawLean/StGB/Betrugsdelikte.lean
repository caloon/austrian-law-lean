import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen
import AustrianLawLean.StGB.Delikte

/-!
# Betrugsnahe Delikte (§§ 148, 148a, 149, 150, 151, 152 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 148 (`NOR40173655`), § 148a (`NOR40239800`), § 149 (`NOR12029694`), § 150 (`NOR40114223`), § 151 (`NOR12029696`), § 152 (`NOR40173657`).

Das Modul ergänzt `StGB.Delikte` (Betrug und schwerer Betrug, §§ 146, 147) um den gewerbsmäßigen Betrug (§ 148), den
betrügerischen Datenverarbeitungsmissbrauch (§ 148a), die Erschleichung einer Leistung (§ 149), den Notbetrug (§ 150), den
Versicherungsmissbrauch (§ 151) und die Kreditschädigung (§ 152). Der Betrug selbst (§ 146) und die Wertstufen des § 147 stehen
dort; hier erscheinen sie als Wertung `betrug` und als Schaden in Cent mit denselben Wertgrenzen (`Delikte.wertgrenzeKleinCent`,
`Delikte.wertgrenzeGrossCent`). Jedes Delikt gibt den Prüfausgang `Vermoegensrahmen.Ergebnis` mit Strafdrohung aus; „Tatbestand
nicht erfüllt“ ist nie „straflos“. Beteiligung (§ 12), Versuch (§ 15) und Schuld prüft der Aufrufer getrennt.

Zitate:
* **§ 148 StGB:** „Wer einen Betrug gewerbsmäßig begeht, ist mit Freiheitsstrafe bis zu drei Jahren, wer jedoch einen schweren Betrug nach § 147 Abs. 1 bis 2 gewerbsmäßig begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 148a StGB Abs 1:** „Wer mit dem Vorsatz, sich oder einen Dritten unrechtmäßig zu bereichern, einen anderen dadurch am Vermögen schädigt, dass er das Ergebnis einer automationsunterstützten Datenverarbeitung durch Gestaltung des Programms, durch Eingabe, Veränderung, Löschung, Unterdrückung oder Übertragung von Daten oder sonst durch Einwirkung auf den Ablauf des Verarbeitungsvorgangs beeinflusst, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 148a StGB Abs 2:** „Wer die Tat gewerbsmäßig begeht oder durch die Tat einen 5 000 Euro übersteigenden Schaden herbeiführt, ist mit Freiheitsstrafe bis zu drei Jahren, wer durch die Tat einen 300 000 Euro übersteigenden Schaden herbeiführt, mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 148a StGB Abs 3:** „Wer die Tat begeht, indem er Daten unrechtmäßig eingibt, verändert, löscht, unterdrückt oder überträgt oder die Funktionsfähigkeit eines Computersystems unrechtmäßig behindert oder stört, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 148a StGB Abs 4:** „Wer die Tat als Mitglied einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 149 StGB Abs 1:** „Wer die Beförderung durch eine dem öffentlichen Verkehr dienende Anstalt oder den Zutritt zu einer Aufführung, Ausstellung oder einer anderen Veranstaltung oder zu einer Einrichtung durch Täuschung über Tatsachen erschleicht, ohne das festgesetzte Entgelt zu entrichten, ist, wenn das Entgelt nur gering ist, mit Freiheitsstrafe bis zu einem Monat oder mit Geldstrafe bis zu 60 Tagessätzen zu bestrafen.“
* **§ 149 StGB Abs 2:** „Wer sich oder einem anderen die nicht in einer Ware bestehende Leistung eines Automaten verschafft, ohne das Entgelt dafür zu entrichten, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 149 StGB Abs 3:** „Ist im Falle des Abs. 2 das Entgelt nur gering, so ist der Täter mit Freiheitsstrafe bis zu einem Monat oder mit Geldstrafe bis zu 60 Tagessätzen zu bestrafen.“
* **§ 149 StGB Abs 4:** „Der Täter ist nur mit Ermächtigung des Verletzten zu verfolgen.“
* **§ 150 StGB Abs 1:** „Wer einen Betrug mit nur geringem Schaden aus Not begeht, ist, wenn es sich nicht um einen der Fälle der §§ 147 und 148 handelt, mit Freiheitsstrafe bis zu einem Monat oder mit Geldstrafe bis zu 60 Tagessätzen zu bestrafen.“
* **§ 150 StGB Abs 2:** „Der Täter ist nur mit Ermächtigung des Verletzten zu verfolgen.“
* **§ 150 StGB Abs 3:** „Wer die Tat zum Nachteil seines Ehegatten, seines eingetragenen Partners, eines Verwandten in gerader Linie, seines Bruders oder seiner Schwester oder zum Nachteil eines anderen Angehörigen, sofern er mit diesem in Hausgemeinschaft lebt, begeht, ist nicht zu bestrafen.“
* **§ 151 StGB Abs 1:** „Wer mit dem Vorsatz, sich oder einem anderen eine Versicherungsleistung zu verschaffen, […] eine gegen Zerstörung, Beschädigung, Verlust oder Diebstahl versicherte Sache zerstört, beschädigt oder beiseite schafft oder […] sich oder einen anderen am Körper verletzt oder an der Gesundheit schädigt oder verletzen oder schädigen läßt, ist, wenn die Tat nicht nach den §§ 146, 147 und 148 mit Strafe bedroht ist, mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 151 StGB Abs 2:** „Nach Abs. 1 ist nicht zu bestrafen, wer, bevor die Versicherungsleistung erbracht worden ist und bevor eine Behörde (Abs. 3) von seinem Verschulden erfahren hat, freiwillig von der weiteren Verfolgung seines Vorhabens Abstand nimmt.“
* **§ 151 StGB Abs 3:** „Unter einer Behörde im Sinn des Abs. 2 ist eine zur Strafverfolgung berufene Behörde in dieser ihrer Eigenschaft zu verstehen. […] Ihr stehen zur Strafverfolgung berufene öffentliche Sicherheitsorgane in dieser ihrer Eigenschaft gleich.“
* **§ 152 StGB Abs 1:** „Wer unrichtige Tatsachen behauptet und dadurch den Kredit, den Erwerb oder das berufliche Fortkommen eines anderen schädigt oder gefährdet, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 152 StGB Abs 2:** „Der Täter ist nur auf Verlangen des Verletzten zu verfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 148 (39 Treffer), § 148a (13), § 149 (17), § 150 (6),
§ 151 (19), § 152 (0 Treffer). Alle gespeicherten Rechtssätze gelesen; wo mehr als zehn Treffer vorhanden sind, die übrigen nicht
gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* **Gewerbsmäßigkeit (§ 148):** OGH RS0092444: »Gewerbsmäßigkeit in der Bedeutung des § 70 StGB erfordert die Täterabsicht, sich selbst eine fortlaufende Einnahme zu verschaffen«; dass der Täter einen Betrag zugunsten anderer verwenden will, steht dem nicht entgegen. Das ist die Wertung `gewerbsmaessig` (Parameter des Aufrufers; § 70 ist nicht in diesem Paket). OGH RS0130850: »Die Qualifikation des gewerbsmäßigen schweren Betrugs (§§ 146, 147 Abs 2, 148 zweiter Fall StGB) verlangt nach § 70 Abs 1 Z 2 oder 3 StGB, dass der Täter binnen Jahresfrist insgesamt drei schwere Betrugshandlungen gesetzt oder doch bereits zwei weitere schwere Betrugshandlungen schon im Einzelnen geplant hat.«
* **Zweiter Fall verlangt jeweils schweren Betrug (§ 148):** OGH RS0090687: »Für gewerbsmäßigen schweren Betrug (zweiter Strafsatz) muss jede einzelne beabsichtigte wiederkehrende Begehung für sich allein ein schwerer Betrug (§ 147 StGB) sein.« OGH RS0094708 unterscheidet den Fall der wiederkehrenden Begehung von je für sich schweren Betrügereien (zweiter Fall) vom Fall, in dem erst die Zusammenrechnung (§ 29) einen schweren Betrug ergibt (erster Fall); im Modell steht die Einordnung in `schwerAbs1bis2` (Schaden und Qualifikation der einzelnen Tat). Die Zusammenrechnung nach § 29 ist nicht modelliert.
* **Verdrängung:** OGH RS0090968 (§ 302 verdrängt § 146 ff unter Bedingungen) und RS0120530 (Verdrängung des § 241e): Konkurrenz, nicht modelliert.
* **Schaden beim Betrug:** OGH RS0094263: »Die Annahme eines Schadens hängt beim Betrug davon ab, ob der Getäuschte (oder ein Dritter) ein dem hingegebenen wirtschaftlichen Wert gemäßes Äquivalent erlangt.« Der Schaden in Cent ist Eingabe.
* **Datenverarbeitungsmissbrauch, Unmittelbarkeit (§ 148a):** OGH RS0094395: »Wortlaut und Sinn des § 148 a StGB setzen zur Deliktsverwirklichung voraus, dass der tatbestandsmäßige Vermögensschaden (arg "Wer ..... dadurch schädigt, dass er ....... beeinflusst") als unmittelbare Folge einer auf die dort beschriebene Weise vorgenommene Beeinflussung des Ergebnisses einer automationsunterstützten Datenverarbeitung eintritt.« Daher das Feld `unmittelbar`. Wird noch eine Person dazwischengeschaltet, die infolge Täuschung verfügt, liegt nach demselben Rechtssatz Betrug vor.
* **Bankomatkarte:** OGH RS0094718 (zweckwidrige Vermögensverschiebung durch Benützung der technischen Möglichkeiten einer Datenverarbeitungsanlage) und OGH RS0093560 (Geldbehebung mit fremder Bankomatkarte bleibt Diebstahl, »im Hinblick auf deren materielle Subsidiarität«) zeigen die Abgrenzung zu § 127; sie ist nicht modelliert.
* **Wertkarten und Paysafecards:** OGH RS0120280: »Das Aufladen eines Wertkartentelefons oder einer Quickgeldbörse unter Verwendung einer Bankomatkarte ist nicht nach § 127 StGB, sondern nach § 148a StGB zu beurteilen.« OGH RS0094722 (Richtigkeit der Eingabedaten unerheblich); OGH RS0134412: »Der Tatbestand des § 148a Abs 1 StGB erfasst - entsprechend seinem nicht differenzierenden Wortlaut sowie der Legaldefinition des § 74 Abs 2 StGB - nicht nur personenbezogene Daten.« OGH RS0094383: »Der beim Betrug bewirkte Schaden muss kein dauernder sein.« OGH RS0130083 (stillschweigende Subsidiarität zu § 10 ZuKG), RS0108550 (Telefonmanipulation): Einzelfälle.
* **Erschleichung (§ 149):** OGH RS0094753: »§ 149 Abs 1 StGB setzt voraus, daß der Täter über Tatsachen täuscht«; sonst ist der „blinde“ Passagier straflos (RS0094748: »Die ohne listige Täuschungshandlung erfolgende Benützung eines öffentlichen Verkehrsmittels, ohne den Fahrpreis zu bezahlen, ist keine gerichtlich strafbare Handlung.«). Daher ist die Täuschung eine eigene Wertung (`taeuschung`), und ihr Fehlen führt zu `nichtErfuellt` (nicht gerichtlich strafbar, aber nicht „erlaubt“: das Beförderungsentgelt bleibt geschuldet). OGH RS0094758: »Eine Zusammenrechnung der Werte aus mehreren Fahrten findet im Rahmen des § 149 StGB nicht statt.« Zum „geringen“ Entgelt: OGH RS0094478: »Keine Bindung der Geringwertigkeit an eine absolute Grenze.« Der Rechtssatz nennt Schillingbeträge (fünfhundert Schilling, tausend Schilling in RS0094734: »Auch für das "geringe Entgelt" des § 149 StGB gilt derzeit die Geringfügigkeitsgrenze von eintausend Schilling.«); eine Eurogrenze ist daraus nicht abgeleitet, `entgeltGering` ist Wertung. OGH RS0094761: »§ 149 Abs 2 StGB erfaßt den Mißbrauch von Werkleistungsautomaten, bei denen man sich die Leistung nur gegen vorheriges Entgelt verschaffen kann.« OGH RS0094728 (die Täuschung mit gefälschtem Ermäßigungsausweis erst während der Fahrt) und RS0093851 (Kabelfernsehen ist keine Leistungserschleichung nach § 149 Abs 1).
* **Notbetrug (§ 150):** OGH RS0094451: »Ob "Not" vorliegt, ist nach einem objektiven Maßstab zu beurteilen«; RS0094430: »Für die "Not" ist es in der Regel ohne Bedeutung, ob diese verschuldet oder unverschuldet ist.«; RS0094465 (Arbeitsscheu, Flucht vor der Haft begründen keine Not); RS0094777: »Keine Zusammenrechnung (§ 29 StGB) der einzelnen Schadensbeträge.« Not und geringer Schaden sind Wertungen (`not`, `geringerSchaden`); RS0094377 (150 Schilling im Jahr 1975 geringer Wert) ist ein Einzelfall.
* **Versicherungsmissbrauch (§ 151):** OGH RS0094781: »Das Wesen des § 151 StGB besteht darin, daß ansonsten straflose Vorbereitungshandlungen im Vorfeld eines Betruges, mit denen ein Versicherungsfall vorsätzlich herbeigeführt wird, aus rechtspolitischen Erwägungen bereits als selbständig strafbare Handlungen pönalisiert sind.« OGH RS0094800: »Hat das Tatverhalten das Stadium des versuchten Betruges erreicht, so tritt § 151 StGB in jedem Fall zurück.« (und RS0090485 ebenso); das ist das Feld `betrugStrafbar`. OGH RS0094779 (der Vorsatz, sich oder einem Dritten eine Versicherungsleistung zu verschaffen, ist eine Spielart des Bereicherungsvorsatzes mit gleichwertigen Alternativen).
* **Behörde (§ 151 Abs 3):** OGH RS0119506: »Tatkenntnis des Konkursgerichtes, des Ausgleichsgerichtes, des Masseverwalters oder des Ausgleichsverwalters stehen der Rechtzeitigkeit tätiger Reue nicht entgegen«; RS0094809: »Militärbehörden oder militärische Vorgesetzte sind keine zur Strafverfolgung berufene Behörden.«; RS0094812: »Auch eine ausländische Polizeibehörde ist (jedenfalls bei einer der österreichischen Gerichtsbarkeit - hier nach § 65 StGB - unterliegenden Auslandstat) als eine zur Strafverfolgung berufenen Behörde (im Sinne der §§ 167 Abs 2, 151 Abs 3 StGB) anzusehen.« Das sind die Fälle von `Stelle.istBehoerde`.
* Gelesen und gestrichen: RS0094493 (Abgrenzung Betrug und Versicherungsmissbrauch nach dem Tatplan, Einzelfall; die Rechtsfolge ist `betrugStrafbar`), RS0094524 (echte Konkurrenz mit Brandstiftung, Konkurrenz), RS0094534 (Vorbereitungshandlung; wie RS0094781), RS0093208 (Täuschung nur gegenüber natürlichen Personen, Beitrag zum Täuschungsbegriff des § 146), RS0116070 (Einzelfall Telefon). § 152: keine Rechtssätze.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung. Der Rechtssatz zur Geringfügigkeit (OGH RS0094478 und RS0094734) spricht noch von Schillingbeträgen; das Gesetz sagt nur „gering“ (§ 149 Abs 1, § 150 Abs 1), und das Modell entscheidet die Grenze nicht.

**Wortlautfragen:**
* § 149 Abs 1 nennt nur die Strafdrohung für „geringes“ Entgelt. Sagt der Text zu höherem Entgelt nichts, ist Abs 1 nicht erfüllt (`nichtErfuellt`), nicht „straflos“: ein Betrug nach § 146 kann vorliegen.
* § 148 verweist auf § 147 „Abs. 1 bis 2“ und nennt Abs 3 nicht. Das Modell stuft die Tat auch bei einem Schaden über 300 000 Euro nach der Stufe von Abs 2 ein, weil jeder solche Schaden auch 5 000 Euro übersteigt; die Strafdrohung des § 147 Abs 3 bleibt davon unberührt (`StGB.Delikte`).

## Befunde

* **§ 148, die Stufe liegt bei 5 000 Euro, streng (`gewerbsmaessigerBetrug_grenze`):** Ein gewerbsmäßiger Betrug mit genau 5 000 Euro Schaden droht bis zu drei Jahre, mit einem Cent mehr sechs Monate bis fünf Jahre.
* **§ 148a, die strengste Stufe bestimmt (`datenverarbeitung_stufen`):** Die Schadensstufen 5 000 und 300 000 Euro, die Gewerbsmäßigkeit, die Abs-3-Handlung und die Vereinigung wirken über den strengsten Rahmen; über 300 000 Euro gilt ein bis zehn Jahre.
* **§ 148a, Vermögensschaden (`datenverarbeitung_schaden`):** Ohne Schaden am Vermögen ist § 148a nicht erfüllt, auch bei angegebener Schadenszahl.
* **§ 148 über 300 000 Euro (`gewerbsmaessigerBetrug_ueber_300000`):** Das Ergebnis ist nur die Stufe des § 148; die Strafdrohung des § 147 Abs 3 ist gesondert zu prüfen.
* **§ 149 ohne Täuschung nicht erfüllt (`erschleichung_ohne_taeuschung`):** Der blinde Passagier erfüllt Abs 1 nicht.
* **§ 150, § 147 und § 148 gehen vor (`notbetrug_nicht_bei_147`):** Der Notbetrug gilt nur, wenn es sich nicht um einen Fall der §§ 147 und 148 handelt.
* **§ 151 weicht dem Betrug (`versicherungsmissbrauch_subsidiaer`):** Ist die Tat nach §§ 146 bis 148 strafbar, ist § 151 nicht erfüllt.
* **Behörde in § 151 Abs 3 (`stelle_behoerde`):** Strafverfolgungsbehörde und Sicherheitsorgane in dieser Eigenschaft; nicht das Konkursgericht, nicht eine Militärbehörde.

**Annahmen:**
* Der Betrug nach § 146, die Gewerbsmäßigkeit (§ 70) und der Schaden sind Eingaben des Aufrufers.
* Strafdrohungen in ganzen Monaten; Geldstrafen als Obergrenze in Tagessätzen.
* Die Verfolgungsvoraussetzungen (Ermächtigung, Verlangen) sind eine eigene Ausgabe (`Vermoegensrahmen.Verfolgung`), nicht Teil des Prüfausgangs.

## Nicht modelliert

* Ob eine Eingabe oder Veränderung von Daten „unrechtmäßig“ ist (§ 148a Abs 3), bleibt dem Aufrufer überlassen (`abs3Handlung` ist ein Bool).
* Zusammenrechnung nach § 29, Verjährung (§ 57) und Konkurrenzen.
* Der Begriff der Täuschung und der Bereicherung (§ 146) selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 148, 148a, 149, 150, 151, 152 StGB, OGH RS0092444, RS0130850, RS0090687, RS0094708, RS0090968, RS0120530, RS0094263, RS0094395 | `gewerbsmaessigerBetrug_grenze`, `gewerbsmaessigerBetrug_gewerbsmaessigkeit`, `datenverarbeitung_stufen`, `datenverarbeitung_unmittelbarkeit`

namespace AustrianLawLean.StGB.Betrugsdelikte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Rahmen Ergebnis Verfolgung aus ausMitAufhebung uebersteigt)

/-! ## § 148: Gewerbsmäßiger Betrug -/

/-- Sachverhalt eines gewerbsmäßigen Betrugs. -/
structure GewerbsmaessigerBetrug where
  /-- Der Betrug nach § 146 ist erfüllt (Wertung des Aufrufers; siehe `StGB.Delikte`). -/
  betrug : Wertung
  /-- Gewerbsmäßig im Sinn des § 70 (OGH RS0092444). -/
  gewerbsmaessig : Wertung
  /-- Schaden in Cent. -/
  schadenCent : Nat
  /-- Qualifikation nach § 147 Abs 1 (etwa falsche Urkunde; siehe `Delikte.strafrahmenBetrug`). -/
  qualifiziertAbs1 : Bool

/-- Schwerer Betrug nach § 147 Abs 1 bis 2: eine Qualifikation des Abs 1 oder ein 5 000 Euro übersteigender Schaden. -/
def schwerAbs1bis2 (t : GewerbsmaessigerBetrug) : Bool :=
  t.qualifiziertAbs1 || uebersteigt t.schadenCent Delikte.wertgrenzeKleinCent

/-- § 148: bis zu drei Jahre, bei schwerem Betrug nach § 147 Abs 1 bis 2 sechs Monate bis fünf Jahre.
    @key p148/t1 -/
def rahmen148 (t : GewerbsmaessigerBetrug) : Rahmen :=
  if schwerAbs1bis2 t then Rahmen.vonBis 6 60 else Rahmen.bis' 36

/-- § 148: Prüfausgang. -/
def gewerbsmaessigerBetrug (t : GewerbsmaessigerBetrug) : Ergebnis :=
  aus (Wertung.und t.betrug t.gewerbsmaessig) (rahmen148 t)

/-- **Satz (Grenzfall 5 000 Euro):** Genau 5 000 Euro Schaden: bis zu drei Jahre; ein Cent mehr: sechs Monate bis fünf Jahre. -/
theorem gewerbsmaessigerBetrug_grenze :
    gewerbsmaessigerBetrug ⟨.ja, .ja, Delikte.wertgrenzeKleinCent, false⟩ = .strafbar (Rahmen.bis' 36) ∧
    gewerbsmaessigerBetrug ⟨.ja, .ja, Delikte.wertgrenzeKleinCent + 1, false⟩ = .strafbar (Rahmen.vonBis 6 60) ∧
    gewerbsmaessigerBetrug ⟨.ja, .ja, 0, true⟩ = .strafbar (Rahmen.vonBis 6 60) := by decide

/-- **Satz (Stufe des § 148 über 300 000 Euro):** Das Ergebnis dieses Moduls ist nur die Stufe des § 148, der „§ 147 Abs. 1 bis 2“
    nennt (Wortlautfrage, siehe oben): sechs Monate bis fünf Jahre. Es ist **nicht** die Strafdrohung des Betrugs über 300 000 Euro:
    diese ist als § 147 Abs 3 (ein bis zehn Jahre, `Delikte.strafrahmenBetrug`) gesondert zu prüfen und strenger. Der zweite Teil
    des Satzes stellt sie daneben. -/
theorem gewerbsmaessigerBetrug_ueber_300000 :
    gewerbsmaessigerBetrug ⟨.ja, .ja, Delikte.wertgrenzeGrossCent + 1, false⟩ = .strafbar (Rahmen.vonBis 6 60) ∧
    Delikte.strafrahmenBetrug (Delikte.wertgrenzeGrossCent + 1) false = .freiheitsstrafeMonate 12 120 := by decide

/-- **Satz (ohne Gewerbsmäßigkeit nicht erfüllt):** Fehlt die Gewerbsmäßigkeit, ist § 148 nicht erfüllt (der Betrug nach § 146
    bleibt); ist sie offen, bleibt der Ausgang offen. -/
theorem gewerbsmaessigerBetrug_gewerbsmaessigkeit :
    gewerbsmaessigerBetrug ⟨.ja, .nein, 0, false⟩ = .nichtErfuellt ∧
    gewerbsmaessigerBetrug ⟨.ja, .offen, 0, false⟩ = .offen ∧
    gewerbsmaessigerBetrug ⟨.nein, .offen, 0, false⟩ = .nichtErfuellt := by decide

/-! ## § 148a: Betrügerischer Datenverarbeitungsmissbrauch -/

/-- Sachverhalt des § 148a. -/
structure Datenverarbeitung where
  /-- Beeinflussung des Ergebnisses einer automationsunterstützten Datenverarbeitung (Programm, Eingabe, Veränderung, Löschung,
      Unterdrückung, Übertragung, Einwirkung auf den Ablauf). -/
  beeinflusst : Wertung
  /-- Der Vermögensschaden ist die unmittelbare Folge der Beeinflussung (OGH RS0094395). -/
  unmittelbar : Wertung
  /-- Der andere wird dadurch am Vermögen geschädigt. -/
  schaden : Wertung
  /-- Vorsatz, sich oder einen Dritten unrechtmäßig zu bereichern. -/
  bereicherungsvorsatz : Wertung
  /-- Schaden in Cent (für die Stufen; ob ein Schaden vorliegt, sagt `schaden`). -/
  schadenCent : Nat
  /-- Gewerbsmäßig begangen. -/
  gewerbsmaessig : Bool
  /-- Abs 3: Daten unrechtmäßig eingegeben, verändert, gelöscht, unterdrückt oder übertragen oder die Funktionsfähigkeit eines
      Computersystems unrechtmäßig behindert oder gestört. -/
  abs3Handlung : Bool
  /-- Abs 4: als Mitglied einer kriminellen Vereinigung. -/
  vereinigung : Bool

/-- § 148a Abs 1: Tatbestand.
    @key p148a/abs1 -/
def tatbestand148a (t : Datenverarbeitung) : Wertung :=
  Wertung.und t.beeinflusst (Wertung.und t.unmittelbar (Wertung.und t.schaden t.bereicherungsvorsatz))

/-- § 148a Abs 1 bis 4: die strengste erfüllte Stufe bestimmt den Rahmen. Abs 1: bis sechs Monate oder 360 Tagessätze; Abs 2:
    gewerbsmäßig oder Schaden über 5 000 Euro bis drei Jahre, Schaden über 300 000 Euro ein bis zehn Jahre; Abs 3: bis drei
    Jahre; Abs 4: sechs Monate bis fünf Jahre.
    @key p148a/abs2 p148a/abs3 p148a/abs4 -/
def rahmen148a (t : Datenverarbeitung) : Rahmen :=
  let r1 := Rahmen.bisOderGeld 6 360
  let r2 := if uebersteigt t.schadenCent Delikte.wertgrenzeGrossCent then Rahmen.vonBis 12 120
    else if t.gewerbsmaessig || uebersteigt t.schadenCent Delikte.wertgrenzeKleinCent then Rahmen.bis' 36 else r1
  let r3 := if t.abs3Handlung then Rahmen.bis' 36 else r1
  let r4 := if t.vereinigung then Rahmen.vonBis 6 60 else r1
  Rahmen.strenger (Rahmen.strenger r1 r2) (Rahmen.strenger r3 r4)

/-- § 148a: Prüfausgang. -/
def datenverarbeitung (t : Datenverarbeitung) : Ergebnis := aus (tatbestand148a t) (rahmen148a t)

/-- Beispiel: Manipulation einer Abrechnung ohne Qualifikation. -/
def beispielDaten : Datenverarbeitung :=
  { beeinflusst := .ja, unmittelbar := .ja, schaden := .ja, bereicherungsvorsatz := .ja, schadenCent := 100000, gewerbsmaessig := false,
    abs3Handlung := false, vereinigung := false }

/-- **Satz (Stufen):** Grundstrafdrohung bis sechs Monate oder Geldstrafe; bei Schaden über 5 000 Euro bis drei Jahre; über
    300 000 Euro ein bis zehn Jahre (jeweils streng „übersteigt“); Gewerbsmäßigkeit, Abs 3 und Vereinigung wie im Gesetz. -/
theorem datenverarbeitung_stufen :
    datenverarbeitung beispielDaten = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    datenverarbeitung { beispielDaten with schadenCent := Delikte.wertgrenzeKleinCent } = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    datenverarbeitung { beispielDaten with schadenCent := Delikte.wertgrenzeKleinCent + 1 } = .strafbar (Rahmen.bis' 36) ∧
    datenverarbeitung { beispielDaten with schadenCent := Delikte.wertgrenzeGrossCent } = .strafbar (Rahmen.bis' 36) ∧
    datenverarbeitung { beispielDaten with schadenCent := Delikte.wertgrenzeGrossCent + 1 } = .strafbar (Rahmen.vonBis 12 120) ∧
    datenverarbeitung { beispielDaten with gewerbsmaessig := true } = .strafbar (Rahmen.bis' 36) ∧
    datenverarbeitung { beispielDaten with abs3Handlung := true } = .strafbar (Rahmen.bis' 36) ∧
    datenverarbeitung { beispielDaten with vereinigung := true } = .strafbar (Rahmen.vonBis 6 60) ∧
    datenverarbeitung { beispielDaten with vereinigung := true, schadenCent := Delikte.wertgrenzeGrossCent + 1 } =
      .strafbar (Rahmen.vonBis 12 120) := by decide

/-- **Satz (Unmittelbarkeit):** Fehlt die Unmittelbarkeit (dazwischengeschaltete Person: Betrug nach OGH RS0094395), ist § 148a
    nicht erfüllt; ist sie offen, bleibt der Ausgang offen. -/
theorem datenverarbeitung_unmittelbarkeit :
    datenverarbeitung { beispielDaten with unmittelbar := .nein } = .nichtErfuellt ∧
    datenverarbeitung { beispielDaten with unmittelbar := .offen } = .offen := by decide

/-- **Satz (Vermögensschaden):** Ohne Schaden am Vermögen ist § 148a nicht erfüllt, auch wenn eine Zahl für den Schaden angegeben
    ist; ein offener Schaden lässt den Ausgang offen. -/
theorem datenverarbeitung_schaden :
    datenverarbeitung { beispielDaten with schaden := .nein } = .nichtErfuellt ∧
    datenverarbeitung { beispielDaten with schaden := .nein, schadenCent := 0 } = .nichtErfuellt ∧
    datenverarbeitung { beispielDaten with schaden := .offen } = .offen := by decide

/-! ## § 149: Erschleichung einer Leistung -/

/-- Art der erschlichenen Leistung. -/
inductive Leistung where
  /-- Beförderung durch eine dem öffentlichen Verkehr dienende Anstalt oder Zutritt zu einer Veranstaltung oder Einrichtung
      (Abs 1). -/
  | befoerderungOderZutritt
  /-- Leistung eines Automaten (Abs 2), die nicht in einer Ware besteht. -/
  | automat (inWare : Bool)
  deriving DecidableEq, Repr

/-- Sachverhalt der Erschleichung. -/
structure Erschleichung where
  leistung : Leistung
  /-- Täuschung über Tatsachen (nur Abs 1; OGH RS0094753); bei Automaten nicht verlangt. -/
  taeuschung : Wertung
  /-- Das festgesetzte Entgelt wurde nicht entrichtet. -/
  entgeltNichtEntrichtet : Bool
  /-- Das Entgelt ist nur gering (relativ, OGH RS0094478). -/
  entgeltGering : Wertung

/-- § 149 Abs 1 bis 3: Tatbestand und Strafdrohung. Abs 1 droht nur bei geringem Entgelt (bis ein Monat oder 60 Tagessätze); Abs 2:
    Automat, bis sechs Monate oder 360 Tagessätze; Abs 3: bei geringem Entgelt im Fall des Abs 2 bis ein Monat oder 60 Tagessätze.
    @key p149/abs1 p149/abs2 p149/abs3 -/
def erschleichung (t : Erschleichung) : Ergebnis :=
  match t.leistung with
  | .befoerderungOderZutritt =>
    aus (Wertung.und t.taeuschung (Wertung.und (Wertung.ofBool t.entgeltNichtEntrichtet) t.entgeltGering)) (Rahmen.bisOderGeld 1 60)
  | .automat true => .nichtErfuellt
  | .automat false =>
    match Wertung.ofBool t.entgeltNichtEntrichtet with
    | .ja =>
      match t.entgeltGering with
      | .ja => .strafbar (Rahmen.bisOderGeld 1 60)
      | .nein => .strafbar (Rahmen.bisOderGeld 6 360)
      | .offen => .offen
    | _ => .nichtErfuellt

/-- § 149 Abs 4: Verfolgung nur mit Ermächtigung des Verletzten.
    @key p149/abs4 -/
def verfolgung149 : Verfolgung := .nurMitErmaechtigung

/-- **Satz (kein Umkehrschluss):** Der „blinde Passagier“ ohne Täuschung erfüllt Abs 1 nicht; das ist `nichtErfuellt`, nicht
    „erlaubt“. Ist die Täuschung offen, bleibt es offen. -/
theorem erschleichung_ohne_taeuschung :
    erschleichung ⟨.befoerderungOderZutritt, .nein, true, .ja⟩ = .nichtErfuellt ∧
    erschleichung ⟨.befoerderungOderZutritt, .offen, true, .ja⟩ = .offen ∧
    erschleichung ⟨.befoerderungOderZutritt, .ja, true, .ja⟩ = .strafbar (Rahmen.bisOderGeld 1 60) ∧
    erschleichung ⟨.befoerderungOderZutritt, .ja, true, .nein⟩ = .nichtErfuellt := by decide

/-- **Satz (Automat):** Bei einem Automaten ohne Ware: sechs Monate oder 360 Tagessätze, bei geringem Entgelt ein Monat oder
    60 Tagessätze; besteht die Leistung in einer Ware, ist § 149 Abs 2 nicht erfüllt. -/
theorem erschleichung_automat :
    erschleichung ⟨.automat false, .nein, true, .nein⟩ = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    erschleichung ⟨.automat false, .nein, true, .ja⟩ = .strafbar (Rahmen.bisOderGeld 1 60) ∧
    erschleichung ⟨.automat false, .nein, true, .offen⟩ = .offen ∧
    erschleichung ⟨.automat true, .nein, true, .nein⟩ = .nichtErfuellt ∧
    erschleichung ⟨.automat false, .nein, false, .nein⟩ = .nichtErfuellt := by decide

/-! ## § 150: Notbetrug -/

/-- Sachverhalt des Notbetrugs. -/
structure Notbetrug where
  /-- Der Betrug nach § 146 ist erfüllt. -/
  betrug : Wertung
  /-- Aus Not begangen (objektiver Maßstab, OGH RS0094451). -/
  not : Wertung
  /-- Nur geringer Schaden. -/
  geringerSchaden : Wertung
  /-- Es handelt sich um einen der Fälle der §§ 147 und 148. -/
  fall147Oder148 : Bool
  /-- Nachteil eines Ehegatten, eingetragenen Partners, Verwandten in gerader Linie, Bruders oder einer Schwester. -/
  naherAngehoeriger : Bool
  /-- Nachteil eines anderen Angehörigen. -/
  andererAngehoeriger : Bool
  /-- Hausgemeinschaft mit dem anderen Angehörigen. -/
  hausgemeinschaft : Bool

/-- § 150 Abs 3: nicht zu bestrafen bei nahen Angehörigen oder bei anderen Angehörigen in Hausgemeinschaft.
    @key p150/abs3 -/
def angehoerigenprivileg (t : Notbetrug) : Wertung :=
  Wertung.ofBool (t.naherAngehoeriger || (t.andererAngehoeriger && t.hausgemeinschaft))

/-- § 150 Abs 1 und 3: Prüfausgang (Strafdrohung bis ein Monat oder 60 Tagessätze; Abs 3 als Strafaufhebung).
    @key p150/abs1 -/
def notbetrug (t : Notbetrug) : Ergebnis :=
  if t.fall147Oder148 then .nichtErfuellt
  else ausMitAufhebung (Wertung.und t.betrug (Wertung.und t.not t.geringerSchaden)) (angehoerigenprivileg t)
    (Rahmen.bisOderGeld 1 60)

/-- § 150 Abs 2: Verfolgung nur mit Ermächtigung des Verletzten.
    @key p150/abs2 -/
def verfolgung150 : Verfolgung := .nurMitErmaechtigung

/-- Beispiel: Notbetrug gegen einen Dritten. -/
def beispielNot : Notbetrug :=
  { betrug := .ja, not := .ja, geringerSchaden := .ja, fall147Oder148 := false, naherAngehoeriger := false,
    andererAngehoeriger := false, hausgemeinschaft := false }

/-- **Satz (§§ 147 und 148 gehen vor):** In den Fällen der §§ 147 und 148 gilt § 150 nicht. Der Notbetrug gilt für den
    Grundbetrag; Angehörige werden nicht bestraft (Abs 3), andere Angehörige nur in Hausgemeinschaft. -/
theorem notbetrug_nicht_bei_147 :
    notbetrug beispielNot = .strafbar (Rahmen.bisOderGeld 1 60) ∧
    notbetrug { beispielNot with fall147Oder148 := true } = .nichtErfuellt ∧
    notbetrug { beispielNot with naherAngehoeriger := true } = .strafaufgehoben (Rahmen.bisOderGeld 1 60) ∧
    notbetrug { beispielNot with andererAngehoeriger := true } = .strafbar (Rahmen.bisOderGeld 1 60) ∧
    notbetrug { beispielNot with andererAngehoeriger := true, hausgemeinschaft := true } =
      .strafaufgehoben (Rahmen.bisOderGeld 1 60) ∧
    notbetrug { beispielNot with not := .nein } = .nichtErfuellt ∧
    notbetrug { beispielNot with not := .offen } = .offen := by decide

/-! ## § 151: Versicherungsmissbrauch -/

/-- Stellen, deren Kenntnis nach § 151 Abs 3 (und §§ 165a, 167) die tätige Reue ausschließt. -/
inductive Stelle where
  /-- Eine zur Strafverfolgung berufene Behörde in dieser Eigenschaft (Abs 3 Satz 1). -/
  | strafverfolgungsbehoerde
  /-- Ein zur Strafverfolgung berufenes öffentliches Sicherheitsorgan in dieser Eigenschaft (Abs 3 Satz 2). -/
  | sicherheitsorgan
  /-- Konkursgericht, Ausgleichsgericht, Masse- oder Ausgleichsverwalter (OGH RS0119506). -/
  | konkursOderAusgleichsgericht
  /-- Militärbehörde oder militärischer Vorgesetzter (OGH RS0094809). -/
  | militaerbehoerde
  /-- Ausländische Polizeibehörde bei einer der österreichischen Gerichtsbarkeit unterliegenden Auslandstat (OGH RS0094812). -/
  | auslaendischePolizeiBeiAuslandstat
  /-- Jede andere Stelle (etwa der Verletzte, ein Dritter). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 151 Abs 3: Ist die Stelle eine Behörde im Sinn des Abs 2?
    @key p151/abs3 -/
def Stelle.istBehoerde : Stelle → Bool
  | .strafverfolgungsbehoerde => true
  | .sicherheitsorgan => true
  | .auslaendischePolizeiBeiAuslandstat => true
  | _ => false

/-- **Satz:** Welche Stellen eine Behörde im Sinn des § 151 Abs 3 sind. -/
theorem stelle_behoerde :
    Stelle.strafverfolgungsbehoerde.istBehoerde = true ∧ Stelle.sicherheitsorgan.istBehoerde = true ∧
    Stelle.auslaendischePolizeiBeiAuslandstat.istBehoerde = true ∧ Stelle.konkursOderAusgleichsgericht.istBehoerde = false ∧
    Stelle.militaerbehoerde.istBehoerde = false ∧ Stelle.sonstige.istBehoerde = false := by decide

/-- Handlung des Versicherungsmissbrauchs. -/
inductive Handlung151 where
  /-- Z 1: eine gegen Zerstörung, Beschädigung, Verlust oder Diebstahl versicherte Sache zerstört, beschädigt oder beiseite
      schafft. -/
  | sacheZerstoert
  /-- Z 2: sich oder einen anderen am Körper verletzt oder an der Gesundheit schädigt (oder verletzen oder schädigen lässt). -/
  | koerperverletzung
  /-- Keine der beiden Handlungen. -/
  | keine
  deriving DecidableEq, Repr

/-- Sachverhalt des Versicherungsmissbrauchs. -/
structure Versicherungsmissbrauch where
  handlung : Handlung151
  /-- Vorsatz, sich oder einem anderen eine Versicherungsleistung zu verschaffen. -/
  vorsatzLeistung : Wertung
  /-- Die Tat ist nach den §§ 146, 147 und 148 mit Strafe bedroht (auch Versuch, OGH RS0094800). -/
  betrugStrafbar : Bool
  /-- Abs 2: freiwilliger Abstand von der weiteren Verfolgung des Vorhabens. -/
  freiwilligerAbstand : Wertung
  /-- Die Versicherungsleistung ist schon erbracht worden. -/
  leistungErbracht : Bool
  /-- Eine Behörde im Sinn des Abs 3 hat schon vom Verschulden erfahren. -/
  behoerdeKenntnis : Bool

/-- § 151 Abs 2: Strafaufhebung durch freiwilligen Abstand, wenn die Leistung noch nicht erbracht ist und keine Behörde
    Kenntnis hat.
    @key p151/abs2 -/
def abstandWirkt (t : Versicherungsmissbrauch) : Wertung :=
  if t.leistungErbracht || t.behoerdeKenntnis then .nein else t.freiwilligerAbstand

/-- § 151 Abs 1: Prüfausgang. Bis sechs Monate oder 360 Tagessätze, wenn die Tat nicht nach §§ 146, 147 und 148 mit Strafe bedroht
    ist.
    @key p151/abs1/satz1 p151/abs1/z1 p151/abs1/z2 -/
def versicherungsmissbrauch (t : Versicherungsmissbrauch) : Ergebnis :=
  if t.betrugStrafbar then .nichtErfuellt
  else
    ausMitAufhebung
      (match t.handlung with
       | .keine => .nein
       | _ => t.vorsatzLeistung)
      (abstandWirkt t) (Rahmen.bisOderGeld 6 360)

/-- Beispiel: Eine versicherte Sache wird absichtlich beschädigt. -/
def beispielVersicherung : Versicherungsmissbrauch :=
  { handlung := .sacheZerstoert, vorsatzLeistung := .ja, betrugStrafbar := false, freiwilligerAbstand := .nein,
    leistungErbracht := false, behoerdeKenntnis := false }

/-- **Satz (Subsidiarität, Strafaufhebung):** Ist die Tat als Betrug strafbar, ist § 151 nicht erfüllt. Freiwilliger Abstand vor der
    Leistung und vor Kenntnis der Behörde hebt die Strafe auf; nach der Leistung oder der Kenntnis nicht. -/
theorem versicherungsmissbrauch_subsidiaer :
    versicherungsmissbrauch beispielVersicherung = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    versicherungsmissbrauch { beispielVersicherung with betrugStrafbar := true } = .nichtErfuellt ∧
    versicherungsmissbrauch { beispielVersicherung with handlung := .keine } = .nichtErfuellt ∧
    versicherungsmissbrauch { beispielVersicherung with freiwilligerAbstand := .ja } =
      .strafaufgehoben (Rahmen.bisOderGeld 6 360) ∧
    versicherungsmissbrauch { beispielVersicherung with freiwilligerAbstand := .ja, leistungErbracht := true } =
      .strafbar (Rahmen.bisOderGeld 6 360) ∧
    versicherungsmissbrauch { beispielVersicherung with freiwilligerAbstand := .ja, behoerdeKenntnis := true } =
      .strafbar (Rahmen.bisOderGeld 6 360) ∧
    versicherungsmissbrauch { beispielVersicherung with freiwilligerAbstand := .offen } = .offen := by decide

/-! ## § 152: Kreditschädigung -/

/-- Sachverhalt der Kreditschädigung. -/
structure Kreditschaedigung where
  /-- Unrichtige Tatsachen behauptet. -/
  unrichtigeBehauptung : Wertung
  /-- Dadurch Kredit, Erwerb oder berufliches Fortkommen eines anderen geschädigt oder gefährdet. -/
  schaedigungOderGefaehrdung : Wertung

/-- § 152 Abs 1: bis sechs Monate oder 360 Tagessätze.
    @key p152/abs1 -/
def kreditschaedigung (t : Kreditschaedigung) : Ergebnis :=
  aus (Wertung.und t.unrichtigeBehauptung t.schaedigungOderGefaehrdung) (Rahmen.bisOderGeld 6 360)

/-- § 152 Abs 2: Verfolgung nur auf Verlangen des Verletzten.
    @key p152/abs2 -/
def verfolgung152 : Verfolgung := .nurAufVerlangen

/-- **Satz:** Eine bloße Gefährdung genügt (`schaedigungOderGefaehrdung`); ohne unrichtige Behauptung ist der Tatbestand nicht
    erfüllt; die Verfolgung hängt am Verlangen des Verletzten, nicht an einer Ermächtigung. -/
theorem kreditschaedigung_pruefung :
    kreditschaedigung ⟨.ja, .ja⟩ = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    kreditschaedigung ⟨.nein, .ja⟩ = .nichtErfuellt ∧
    kreditschaedigung ⟨.ja, .offen⟩ = .offen ∧
    verfolgung152 = .nurAufVerlangen ∧ verfolgung152 ≠ .nurMitErmaechtigung := by decide

end AustrianLawLean.StGB.Betrugsdelikte
