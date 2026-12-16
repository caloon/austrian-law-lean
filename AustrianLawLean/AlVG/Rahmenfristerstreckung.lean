import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Verlängerung der Rahmenfrist und Fortbezug (Art. 2 §§ 15 und 19 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 15 (`NOR40210696`), Art. 2 § 19 (`NOR40262565`).

§ 15 AlVG verlängert die Rahmenfrist des § 14 (24 oder zwölf Monate vor der Geltendmachung) um bestimmte Zeiträume, teils höchstens um fünf Jahre, teils unbeschränkt; § 19 gewährt den Fortbezug des Arbeitslosengeldes für die restliche Bezugsdauer innerhalb von fünf Jahren. Die Anwartschaft selbst (§ 14) und die Bezugsdauer (§ 18) berechnet `AlVG.Arbeitslosengeld`, das die Rahmenfristerstreckung ausdrücklich nicht modelliert; hier steht sie. Die Tatbestände der Abs 1 bis 4 (Z 1 bis 13 und Verwandtes) sind als Tage je Absatz Eingabe, die Tatbestände einzeln nachzurechnen leistet das Modul nicht. § 15 Abs 6 (Verordnungsermächtigung) und § 81 Abs 8 und 10 (Übergangsrecht, anderes Paket) bleiben außen.

Zitate:
* **Art. 2 § 15 AlVG:**
  * § 15 Abs 1 Satz 1: „Die Rahmenfrist (§ 14 Abs. 1 bis 3) verlängert sich um höchstens fünf Jahre um Zeiträume, in denen der Arbeitslose im Inland“
  * § 15 Abs 1 Z 1: „in einem arbeitslosenversicherungsfreien Dienstverhältnis gestanden ist;“
  * § 15 Abs 1 Z 2: „arbeitsuchend bei der regionalen Geschäftsstelle gemeldet gewesen ist, Sondernotstandshilfe bezogen hat oder als Vorschuss auf eine nicht zuerkannte Pension Arbeitslosengeld oder Notstandshilfe bezogen hat;“
  * § 15 Abs 1 Z 3: „eine Abfertigung aus einem Dienstverhältnis bezogen hat;“
  * § 15 Abs 1 Z 4: „Umschulungsgeld bezogen hat oder sich einer Ausbildung oder einer beruflichen Maßnahme der Rehabilitation aus der gesetzlichen Sozialversicherung unterzogen hat, durch die er überwiegend in Anspruch genommen wurde;“
  * § 15 Abs 1 Z 5: „Präsenz- oder Ausbildungs- oder Zivildienst geleistet hat;“
  * § 15 Abs 1 Z 6: „einen Karenzurlaub im Sinne der gesetzlichen Vorschriften zurückgelegt oder Karenzgeld oder Weiterbildungsgeld oder Bildungsteilzeitgeld bezogen hat;“
  * § 15 Abs 1 Z 7: „ein außerordentliches Entgelt im Sinne des § 17 des Hausgehilfen- und Hausangestelltengesetzes, BGBl. Nr. 235/1962, bezogen hat;“
  * § 15 Abs 1 Z 8: „eine Sonderunterstützung nach den Bestimmungen des Sonderunterstützungsgesetzes, BGBl. Nr. 642/1973, bezogen hat;“
  * § 15 Abs 1 Z 9: „auf behördliche Anordnung angehalten worden ist;“
  * § 15 Abs 1 Z 10: „bei Sterbebegleitung eines nahen Verwandten oder bei Begleitung eines schwersterkrankten Kindes gemäß § 29 oder § 32 krankenversichert war oder im Sinne des § 31 Anspruch auf Leistungen der Krankenfürsorge hatte;“
  * § 15 Abs 1 Z 11: „am Freiwilligen Sozialjahr, am Freiwilligen Umweltschutzjahr, am Gedenkdienst oder am Friedens- und Sozialdienst im Ausland nach dem Freiwilligengesetz teilnimmt und gemäß § 4 Abs. 1 Z 11 ASVG versichert ist;“
  * § 15 Abs 1 Z 12: „am Integrationsjahr nach dem Freiwilligengesetz, BGBl. I Nr. 17/2012, teilnimmt und gemäß § 8 Abs. 1 Z 4a ASVG versichert ist;“
  * § 15 Abs 1 Z 13: „Pflegekarenzgeld bezogen hat.“
  * § 15 Abs 2 Satz 1: „Die Rahmenfrist verlängert sich um höchstens fünf Jahre um Zeiträume, in denen der Arbeitslose im Ausland“
  * § 15 Abs 2 Z 1: „sich einer Ausbildung unterzogen hat, durch die er überwiegend in Anspruch genommen wurde;“
  * § 15 Abs 2 Z 2: „eine der in Abs. 1 angeführten vergleichbaren Leistungen wegen Arbeitslosigkeit oder Kindererziehung bezogen hat, soweit mit dem betreffenden Staat zwischenstaatliche Regelungen über Arbeitslosenversicherung getroffen wurden oder dies in internationalen Verträgen festgelegt ist.“
  * § 15 Abs 3 Satz 1: „Die Rahmenfrist verlängert sich weiters um Zeiträume, in denen der Arbeitslose im Inland“
  * § 15 Abs 3 Z 1: „Krankengeld oder Rehabilitationsgeld oder Wochengeld bezogen hat oder in einer Heil- oder Pflegeanstalt untergebracht gewesen ist;“
  * § 15 Abs 3 Z 2: „nach Erschöpfung des Anspruches auf Krankengeld aus der gesetzlichen Krankenversicherung nachweislich arbeitsunfähig gewesen ist;“
  * § 15 Abs 3 Z 3: „wegen Invalidität, Berufsunfähigkeit oder Minderung der Erwerbsfähigkeit, die nach ihrem Ausmaß der Arbeitsunfähigkeit gemäß § 8 gleichkommt, eine Pension aus der gesetzlichen Pensionsversicherung bezogen hat;“
  * § 15 Abs 3 Z 4: „einen nahen Angehörigen (eine nahe Angehörige) mit Anspruch auf Pflegegeld mindestens in Höhe der Stufe 3 gemäß § 5 des Bundespflegegeldgesetzes (BPGG), BGBl. Nr. 110/1993, oder nach den Bestimmungen der Landespflegegeldgesetze in häuslicher Umgebung gepflegt hat und gemäß § 18b ASVG oder § 77 Abs. 6 ASVG oder § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG in der Pensionsversicherung versichert war;“
  * § 15 Abs 3 Z 5: „ein behindertes Kind gepflegt hat und entweder gemäß § 18a ASVG oder gemäß § 8 Abs. 1 Z 2 lit. g ASVG, § 3 Abs. 3 Z 4 GSVG oder § 4a Z 4 BSVG in der Pensionsversicherung versichert war oder Ersatzzeiten für Kindererziehung gemäß § 227a ASVG erworben hat;“
  * § 15 Abs 3 Z 6: „Kinderbetreuungsgeld oder Familienzeitbonus nach dem Familienzeitbonusgesetz (FamZeitbG), BGBl. I Nr. 53/2016, bezogen hat.“
  * § 15 Abs 4: „Die Rahmenfrist verlängert sich weiters um Zeiträume, in denen der Arbeitslose im Ausland eine der in Abs. 3 angeführten vergleichbaren Leistungen wegen Invalidität, Berufsunfähigkeit oder Minderung der Erwerbsfähigkeit oder Krankheit bezogen hat, soweit mit dem betreffenden Staat zwischenstaatliche Regelungen über Arbeitslosenversicherung getroffen wurden oder dies in internationalen Verträgen festgelegt ist.“
  * § 15 Abs 5 Satz 1: „Die Rahmenfrist verlängert sich um Zeiträume einer der Pflichtversicherung in der Pensionsversicherung unterliegenden oder gemäß § 5 GSVG von der Pflichtversicherung in der Pensionsversicherung ausgenommenen Erwerbstätigkeit, wenn davor mindestens fünf Jahre arbeitslosenversicherungspflichtiger Beschäftigung liegen.“
  * § 15 Abs 5 Satz 2: „In den übrigen Fällen verlängert sich die Rahmenfrist um höchstens fünf Jahre um Zeiträume einer der Pflichtversicherung in der Pensionsversicherung unterliegenden oder gemäß § 5 GSVG von der Pflichtversicherung in der Pensionsversicherung ausgenommenen Erwerbstätigkeit.“
  * § 15 Abs 6: „Die Bundesministerin oder der Bundesminister für Arbeit, Soziales, Gesundheit und Konsumentenschutz kann, wenn sich die Notwendigkeit hiezu herausstellt, durch Verordnung bestimmen, daß auch andere Tatbestände eine Verlängerung der Rahmenfrist bewirken.“
  * § 15 Abs 7: „Zeiten, die gemäß § 14 anwartschaftsbegründend sind, können zur Rahmenfristerstreckung nicht mehr herangezogen werden.“
  * § 15 Abs 8 Satz 1: „Die Rahmenfrist verlängert sich um Zeiträume einer Erwerbstätigkeit im Ausland, die auf Grund eines zwischenstaatlichen Abkommens in der Pensionsversicherung zu berücksichtigen sind, wenn davor mindestens fünf Jahre arbeitslosenversicherungspflichtiger Beschäftigung liegen.“
  * § 15 Abs 8 Satz 2: „In den übrigen Fällen verlängert sich die Rahmenfrist um höchstens fünf Jahre um Zeiträume einer Erwerbstätigkeit im Ausland, die auf Grund eines zwischenstaatlichen Abkommens in der Pensionsversicherung zu berücksichtigen sind.“
  * § 15 Abs 9: „Die Rahmenfrist verlängert sich um Zeiträume der Ausübung einer öffentlichen Funktion und um Zeiträume einer Bezugsfortzahlung nach dem Ende einer öffentlichen Funktion.“
  * § 15 Abs 10: „Die Rahmenfrist verlängert sich um Zeiträume eines Aufenthaltes im Ausland als Ehegatte, Ehegattin, eingetragener Partner, eingetragene Partnerin oder minderjähriges Kind von in einem Dienstverhältnis zu einer Körperschaft des öffentlichen Rechts stehenden österreichischen Staatsangehörigen im Sinne des § 26 Abs. 3 der Bundesabgabenordnung (BAO), BGBl. Nr. 194/1961, sofern diese gemeinsam in dauernder Hausgemeinschaft leben oder als minderjährige Kinder zu deren Haushalt gehören.“
* **Art. 2 § 19 AlVG:**
  * § 19 Abs 1 Satz 1: „Arbeitslosen, die das zuerkannte Arbeitslosengeld nicht bis zur zulässigen Höchstdauer in Anspruch nehmen, ist der Fortbezug des Arbeitslosengeldes für die restliche zulässige Bezugsdauer zu gewähren,“
  * § 19 Abs 1 lit a: „wenn die Geltendmachung innerhalb eines Zeitraumes von fünf Jahren, gerechnet vom Tag des letzten Bezuges des Arbeitslosengeldes, erfolgt und“
  * § 19 Abs 1 lit b: „wenn, abgesehen von der Anwartschaft, die Voraussetzungen für den Anspruch erfüllt sind.“
  * § 19 Abs 1 Schlussteil: „Die Frist nach lit. a verlängert sich darüber hinaus um Zeiträume gemäß § 15 und gemäß § 81 Abs. 10 und 8.“
  * § 19 Abs 2: „Der Anspruch auf Fortbezug des Arbeitslosengeldes ist nicht gegeben, wenn der Arbeitslose die Voraussetzungen für eine neue Anwartschaft erfüllt.“
  * § 19 Abs 3: „Durch den Bezug von Karenzgeld ist ein allfälliger Anspruch auf Fortbezug von Arbeitslosengeld nicht mehr gegeben, es sei denn, daß das Kind, dessen Geburt Anlaß für die Gewährung des Karenzgeldes war, während des Bezuges des Karenzgeldes gestorben ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §15“ und „AlVG §19“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): je 0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet. Nicht abgefragt: VwGH und VfGH. Die VwGH-Entscheidung zur Anwartschaft nach § 14 Abs 4 lit b (Ra 2022/08/0057), die auch die Rahmenfristerstreckung nach § 15 berührt, steht in `AlVG.Arbeitslosengeld`; sie wird hier nicht wiederholt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 15 Abs 1 und 2: Beide Absätze sprechen von „höchstens fünf Jahre“. Ob jeder Absatz seine eigene Grenze hat oder beide zusammen fünf Jahre nicht übersteigen dürfen, sagt der Text nicht; das Modell bietet beide Lesarten (`Rahmenfristerstreckung.Lesart`, `Rahmenfristerstreckung.lesarten_unterscheiden_sich`, `Rahmenfristerstreckung.gemeinsam_hoechstens_je_absatz`).
* § 15 Abs 1: „um Zeiträume, in denen“: von welchem Tag die fünf Jahre gerechnet werden, sagt der Text nicht; das Modell rechnet vom Beginn der Rahmenfrist (Eingabe ab).
* § 15 Abs 5 und 8: Auch hier ist offen, ob die fünf Jahre je Absatz oder für beide zusammen gelten; das Modell wendet dieselbe Lesart wie bei Abs 1 und 2 an (`Rahmenfristerstreckung.abs58_lesarten`).
* § 15 Abs 7: Welche Tage „anwartschaftsbegründend“ sind, hängt von der Berechnung der Anwartschaft ab; das Modell zieht eine Eingabe (`Rahmenfristerstreckung.ohneAnwartschaftszeiten`) ab.
* § 19 Abs 1 lit a: „gerechnet vom Tag des letzten Bezuges“. Das Modell zählt den Tag des letzten Bezugs mit (letzter Tag der Frist ist der Tag vor dem fünften Jahrestag, `Rahmenfristerstreckung.fortbezugsfrist_beispiele`); die Gegenlesart (der Tag des Jahrestags selbst) ist ebenso vertretbar. Ob die Geltendmachung des Fortbezugs eine Verfahrensfrist ist (dann § 33 Abs 2 AVG) oder eine materiellrechtliche (dann Art 5 EuFrÜb, nach dem Hinweis in `Grundlagen.Fristende` auf VwGH 95/18/0786; die Entscheidung selbst nicht gelesen), sagt das AlVG nicht. Das Modell rechnet beide Regeln und gibt `offen`, wo sie auseinandergehen (24. Dezember, Karfreitag); endet die Frist an einem Samstag, Sonntag oder Feiertag, rücken beide auf den nächsten Werktag (letzter Bezug am 3. 1. 2022: rechnerisches Ende Samstag, 2. 1. 2027, rechtzeitig bis Montag, 4. 1. 2027). Die Rahmenfristen des § 15 laufen rückwärts von der Geltendmachung und die Fünf-Jahres-Grenzen sind Höchstgrenzen von Zeiträumen; sie werden nicht verschoben.

## Befunde

* **Fünf Jahre sind meist 1826 Tage (`Rahmenfristerstreckung.fuenf_jahre_tage`).**
* **Inland höchstens fünf Jahre, Krankheit und öffentliche Funktion unbegrenzt (`Rahmenfristerstreckung.inland_hoechstens_fuenf_jahre`, `Rahmenfristerstreckung.krankheit_unbegrenzt`).**
* **Selbständige Tätigkeit: unbegrenzt mit fünf Jahren pflichtversicherter Beschäftigung davor, sonst fünf Jahre (`Rahmenfristerstreckung.selbstaendig_mit_und_ohne_vorzeit`).**
* **Zwei Lesarten der Fünf-Jahres-Grenze (`Rahmenfristerstreckung.lesarten_unterscheiden_sich`, `Rahmenfristerstreckung.gemeinsam_hoechstens_je_absatz`).**
* **Abzug anwartschaftsbegründender Zeiten (`Rahmenfristerstreckung.abs7_beispiele`).**
* **Fortbezug: fünf Jahre mit beidseitigen Grenzfällen, vier Ausschlüsse (`Rahmenfristerstreckung.fortbezugsfrist_beispiele`, `Rahmenfristerstreckung.fortbezug_ausschluesse`); Lesarten bei Abs 5 und 8 (`Rahmenfristerstreckung.abs58_lesarten`).**

**Annahmen:** (1) Die Zeiträume der einzelnen Tatbestände sind als Tage je Absatz bereits berechnet (und frei von Doppelzählung); die einzelnen Ziffern des Abs 1 bis 4 sind nicht nachgerechnet. (2) Die Fünf-Jahres-Grenze rechnet ab Beginn der Rahmenfrist. (3) Die Verlängerung nach § 81 Abs 8 und 10 ist Eingabe (Tage).

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 33 Mutanten, 31 gültig, 31 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Nicht mutiert: das Muster musterZeiten (Beispieldaten). Die Bausteine für die Fristen (Grundlagen/Fristende.lean) sind dort durch Sätze gebunden.

## Nicht modelliert

* @nicht-modelliert art2p15/abs6: Verordnungsermächtigung: ohne bekannt gemachte Verordnung keine Regel (keine gelesen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 19 AlVG | `fuenf_jahre_tage`, `inland_hoechstens_fuenf_jahre`, `krankheit_unbegrenzt`, `selbstaendig_mit_und_ohne_vorzeit`, `lesarten_unterscheiden_sich`, `gemeinsam_hoechstens_je_absatz`

namespace AustrianLawLean.AlVG.Rahmenfristerstreckung

open AustrianLawLean.Grundlagen.Fristende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 15: Verlängerung der Rahmenfrist -/

/-- Die Zeiträume (in Tagen), um die sich die Rahmenfrist nach § 15 verlängern kann, nach Absätzen geordnet. Abs 7 (Zeiten, die schon
    anwartschaftsbegründend sind, zählen nicht) hat der Aufrufer mit `ohneAnwartschaftszeiten` berücksichtigt. -/
structure Zeiten where
  /-- Abs 1: Zeiträume im Inland (Z 1 bis 13: arbeitslosenversicherungsfreies Dienstverhältnis, Arbeitsuche, Abfertigung, Umschulungsgeld,
      Präsenz-, Ausbildungs- oder Zivildienst, Karenz, Anhaltung und weitere). -/
  inland : Nat
  /-- Abs 2: Zeiträume im Ausland (Ausbildung, vergleichbare Leistungen bei zwischenstaatlicher Regelung). -/
  ausland : Nat
  /-- Abs 3: Krankengeld, Rehabilitationsgeld, Wochengeld, Heil- oder Pflegeanstalt, Pension wegen Invalidität, Pflege naher Angehöriger,
      Kinderbetreuungsgeld und Weiteres im Inland. -/
  krankheitInland : Nat
  /-- Abs 4: vergleichbare Leistungen im Ausland wegen Invalidität oder Krankheit (bei zwischenstaatlicher Regelung). -/
  krankheitAusland : Nat
  /-- Abs 5: Zeiträume einer der Pensionsversicherung unterliegenden (oder nach § 5 GSVG ausgenommenen) Erwerbstätigkeit. -/
  selbstaendig : Nat
  /-- Abs 8: Zeiträume einer Erwerbstätigkeit im Ausland, die auf Grund eines Abkommens in der Pensionsversicherung zu berücksichtigen sind. -/
  auslandAbkommen : Nat
  /-- Abs 5 Satz 1 und Abs 8 Satz 1: Davor liegen mindestens fünf Jahre arbeitslosenversicherungspflichtiger Beschäftigung. -/
  fuenfJahreBeschaeftigungDavor : Bool
  /-- Abs 9: Ausübung einer öffentlichen Funktion und Bezugsfortzahlung danach. -/
  oeffentlicheFunktion : Nat
  /-- Abs 10: Aufenthalt im Ausland als Ehegatte, Partner oder minderjähriges Kind eines im öffentlichen Dienst stehenden Staatsangehörigen. -/
  ausland10 : Nat

/-- Wie die Höchstgrenzen „um höchstens fünf Jahre“ der Abs 1 und 2 zusammenwirken: jede für sich oder beide gemeinsam. Der Text lässt
    beides zu (siehe Spannungen). -/
inductive Lesart where
  /-- Jeder der beiden Absätze hat seine eigene Grenze von fünf Jahren. -/
  | jeAbsatz
  /-- Abs 1 und 2 zusammen dürfen fünf Jahre nicht übersteigen. -/
  | gemeinsam
  deriving DecidableEq, Repr

/-- Abs 7: Tage, die schon nach § 14 anwartschaftsbegründend sind, können zur Erstreckung nicht mehr herangezogen werden.
    @key art2p15/abs7 -/
def ohneAnwartschaftszeiten (tage ueberlappung : Nat) : Nat := tage - ueberlappung

/-- Die fünf Jahre in Tagen, gerechnet von einem Tag an (Schaltjahre ändern die Zahl).
    @key art2p15/abs1/satz1 -/
def fuenfJahreTage (ab : Datum) : Nat := Datum.toTag (Datum.plusJahre ab 5) - Datum.toTag ab

/-- Die Gesamtverlängerung der Rahmenfrist in Tagen. Abs 1 und 2: je höchstens fünf Jahre (oder gemeinsam, je nach `Lesart`); Abs 3 und 4:
    unbeschränkt („weiters“); Abs 5 und Abs 8: unbeschränkt, wenn davor mindestens fünf Jahre pflichtversicherte Beschäftigung liegen,
    sonst höchstens fünf Jahre (je nach `Lesart` je Absatz oder gemeinsam); Abs 9 und 10: unbeschränkt. `ab` ist der Tag, von dem die fünf Jahre gerechnet werden (Annahme: Beginn der
    Rahmenfrist).
    @key art2p15/abs1/satz1, art2p15/abs1/z1, art2p15/abs1/z2, art2p15/abs1/z3, art2p15/abs1/z4, art2p15/abs1/z5, art2p15/abs1/z6, art2p15/abs1/z7, art2p15/abs1/z8, art2p15/abs1/z9, art2p15/abs1/z10, art2p15/abs1/z11, art2p15/abs1/z12, art2p15/abs1/z13, art2p15/abs2, art2p15/abs3, art2p15/abs4, art2p15/abs5, art2p15/abs8, art2p15/abs9, art2p15/abs10 -/
def verlaengerung (l : Lesart) (ab : Datum) (z : Zeiten) : Nat :=
  let f := fuenfJahreTage ab
  let abs12 : Nat := match l with
    | .jeAbsatz => min z.inland f + min z.ausland f
    | .gemeinsam => min (z.inland + z.ausland) f
  let abs58 : Nat :=
    if z.fuenfJahreBeschaeftigungDavor then z.selbstaendig + z.auslandAbkommen
    else match l with
      | .jeAbsatz => min z.selbstaendig f + min z.auslandAbkommen f
      | .gemeinsam => min (z.selbstaendig + z.auslandAbkommen) f
  abs12 + z.krankheitInland + z.krankheitAusland + abs58 + z.oeffentlicheFunktion + z.ausland10

/-! ## § 19: Fortbezug -/

/-- Abs 1 lit a: Die Frist von fünf Jahren, gerechnet vom Tag des letzten Bezugs (dieser Tag zählt mit: letzter Tag ist der Tag vor dem
    fünften Jahrestag), verlängert sich um Zeiträume nach § 15 und § 81 Abs 10 und 8 (in Tagen).
    @key art2p19/abs1/lita, art2p19/abs1/s1 -/
def fortbezugsfristEnde (letzterBezug : Datum) (verlaengerungTage : Nat) : Datum :=
  Datum.plusTage (Datum.vortag (Datum.plusJahre letzterBezug 5)) verlaengerungTage

/-- § 19: Fortbezug des Arbeitslosengeldes für die restliche zulässige Bezugsdauer: innerhalb der Frist geltend gemacht (Abs 1 lit a),
    übrige Voraussetzungen außer der Anwartschaft erfüllt (lit b); nicht, wenn die Voraussetzungen einer neuen Anwartschaft erfüllt sind
    (Abs 2); nicht nach Bezug von Karenzgeld, außer das Kind ist gestorben (Abs 3). Die Frist ist eine Frist für die Geltendmachung (eine Handlung der
    Partei); `fortbezugsfristEnde` ist das rechnerische Ende. Ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt, ist offen: beide Regeln werden gerechnet, das Ergebnis ist `offen`,
    wo sie auseinandergehen (24. Dezember, Karfreitag).
    @key art2p19/abs1/satz1, art2p19/abs1/litb, art2p19/abs2, art2p19/abs3 -/
def fortbezug (letzterBezug geltendmachung : Datum) (verlaengerungTage : Nat) (uebrigeVoraussetzungen neueAnwartschaft
    karenzgeldBezogen kindGestorben : Bool) : Wertung :=
  Wertung.und (rechtzeitigAvgOderArt5 (fortbezugsfristEnde letzterBezug verlaengerungTage) geltendmachung)
    (Wertung.ofBool (uebrigeVoraussetzungen && !neueAnwartschaft && (!karenzgeldBezogen || kindGestorben)))

/-! ## Sätze -/

/-- Muster: ein Jahr Inland (365 Tage), sonst nichts. -/
def musterZeiten : Zeiten :=
  { inland := 365, ausland := 0, krankheitInland := 0, krankheitAusland := 0, selbstaendig := 0, auslandAbkommen := 0,
    fuenfJahreBeschaeftigungDavor := false, oeffentlicheFunktion := 0, ausland10 := 0 }

/-- Befund: Die fünf Jahre haben 1826 Tage, wenn ein Schalttag hineinfällt (ab 1. 1. 2025: 29. 2. 2028), sonst 1825 (etwa ab 1. 3. 2097, denn 2100 ist kein Schaltjahr). -/
theorem fuenf_jahre_tage : fuenfJahreTage ⟨2025, 1, 1⟩ = 1826 ∧ fuenfJahreTage ⟨2029, 3, 1⟩ = 1826 ∧
    fuenfJahreTage ⟨2097, 3, 1⟩ = 1825 := by
  decide +kernel

/-- Befund (Abs 1, beidseitig): Zeiträume im Inland verlängern bis zu fünf Jahren (1826 Tage ab 1. 1. 2025), mehr nicht. -/
theorem inland_hoechstens_fuenf_jahre :
    verlaengerung .jeAbsatz ⟨2025, 1, 1⟩ { musterZeiten with inland := 1826 } = 1826 ∧
    verlaengerung .jeAbsatz ⟨2025, 1, 1⟩ { musterZeiten with inland := 1827 } = 1826 ∧
    verlaengerung .jeAbsatz ⟨2025, 1, 1⟩ { musterZeiten with inland := 1825 } = 1825 := by
  decide +kernel

/-- Befund: Die Krankheitszeiten (Abs 3 und 4) und die öffentliche Funktion (Abs 9) werden nicht begrenzt, auch weit über fünf Jahre. -/
theorem krankheit_unbegrenzt :
    verlaengerung .jeAbsatz ⟨2025, 1, 1⟩ { musterZeiten with inland := 0, krankheitInland := 4000, krankheitAusland := 1000 } = 5000 ∧
    verlaengerung .jeAbsatz ⟨2025, 1, 1⟩ { musterZeiten with inland := 0, oeffentlicheFunktion := 3000, ausland10 := 3000 } = 6000 := by
  decide +kernel

/-- Befund (Abs 5 und 8): Selbständige Tätigkeit verlängert unbegrenzt, wenn davor fünf Jahre pflichtversicherte Beschäftigung liegen,
    sonst höchstens fünf Jahre. -/
theorem selbstaendig_mit_und_ohne_vorzeit :
    verlaengerung .jeAbsatz ⟨2025, 1, 1⟩ { musterZeiten with inland := 0, selbstaendig := 4000, fuenfJahreBeschaeftigungDavor := true } = 4000 ∧
    verlaengerung .jeAbsatz ⟨2025, 1, 1⟩ { musterZeiten with inland := 0, selbstaendig := 4000, fuenfJahreBeschaeftigungDavor := false } = 1826 ∧
    verlaengerung .jeAbsatz ⟨2025, 1, 1⟩ { musterZeiten with inland := 0, auslandAbkommen := 4000, fuenfJahreBeschaeftigungDavor := true } = 4000 ∧
    verlaengerung .jeAbsatz ⟨2025, 1, 1⟩ { musterZeiten with inland := 0, auslandAbkommen := 4000 } = 1826 := by
  decide +kernel

/-- Befund (Lesarten): Je Absatz begrenzt, sind Inland und Ausland zusammen bis zu zehn Jahre möglich; gemeinsam begrenzt, nur fünf. Die
    gemeinsame Lesart ergibt nie mehr als die andere. -/
theorem lesarten_unterscheiden_sich :
    verlaengerung .jeAbsatz ⟨2025, 1, 1⟩ { musterZeiten with inland := 2000, ausland := 2000 } = 3652 ∧
    verlaengerung .gemeinsam ⟨2025, 1, 1⟩ { musterZeiten with inland := 2000, ausland := 2000 } = 1826 := by
  decide +kernel

/-- Befund: Die gemeinsame Begrenzung verlängert nie mehr als die je Absatz getrennte. -/
theorem gemeinsam_hoechstens_je_absatz (ab : Datum) (z : Zeiten) :
    verlaengerung .gemeinsam ab z ≤ verlaengerung .jeAbsatz ab z := by
  simp only [verlaengerung]
  by_cases h : z.fuenfJahreBeschaeftigungDavor = true <;> simp only [h, ite_true, ite_false, Bool.false_eq_true] <;> omega

/-- Befund (Lesarten bei Abs 5 und 8): Ohne fünf Jahre Beschäftigung davor sind selbständige Tätigkeit und Auslandszeiten nach Abkommen je Absatz bis zu zehn Jahre,
    gemeinsam nur fünf. Mit den fünf Jahren davor sind beide Lesarten gleich unbegrenzt. -/
theorem abs58_lesarten :
    verlaengerung .jeAbsatz ⟨2025, 1, 1⟩ { musterZeiten with inland := 0, selbstaendig := 2000, auslandAbkommen := 2000 } = 3652 ∧
    verlaengerung .gemeinsam ⟨2025, 1, 1⟩ { musterZeiten with inland := 0, selbstaendig := 2000, auslandAbkommen := 2000 } = 1826 ∧
    verlaengerung .gemeinsam ⟨2025, 1, 1⟩ { musterZeiten with inland := 0, selbstaendig := 2000, auslandAbkommen := 2000, fuenfJahreBeschaeftigungDavor := true } = 4000 := by
  decide +kernel

/-- Befund (Abs 7): Schon anwartschaftsbegründende Tage werden abgezogen, ohne unter null zu fallen. -/
theorem abs7_beispiele :
    ohneAnwartschaftszeiten 100 30 = 70 ∧ ohneAnwartschaftszeiten 30 100 = 0 ∧ ohneAnwartschaftszeiten 100 0 = 100 := by
  decide

/-- Befund (§ 19 Abs 1 lit a, beidseitig): Letzter Bezug am 15. 3. 2020: die Frist endet am 14. 3. 2025; um 10 Tage verlängert am 24. 3. 2025. -/
theorem fortbezugsfrist_beispiele :
    fortbezugsfristEnde ⟨2020, 3, 15⟩ 0 = ⟨2025, 3, 14⟩ ∧ fortbezugsfristEnde ⟨2020, 3, 15⟩ 10 = ⟨2025, 3, 24⟩ ∧
    fortbezug ⟨2020, 3, 15⟩ ⟨2025, 3, 14⟩ 0 true false false false = .ja ∧
    fortbezug ⟨2020, 3, 15⟩ ⟨2025, 3, 15⟩ 0 true false false false = .nein ∧
    fortbezugsfristEnde ⟨2022, 1, 3⟩ 0 = ⟨2027, 1, 2⟩ ∧
    fortbezug ⟨2022, 1, 3⟩ ⟨2027, 1, 4⟩ 0 true false false false = .ja ∧
    fortbezug ⟨2022, 1, 3⟩ ⟨2027, 1, 5⟩ 0 true false false false = .nein ∧
    fortbezug ⟨2021, 12, 25⟩ ⟨2026, 12, 24⟩ 0 true false false false = .ja ∧
    fortbezug ⟨2021, 12, 25⟩ ⟨2026, 12, 28⟩ 0 true false false false = .offen ∧
    fortbezug ⟨2021, 12, 25⟩ ⟨2026, 12, 29⟩ 0 true false false false = .nein ∧
    fortbezug ⟨2022, 3, 27⟩ ⟨2027, 3, 26⟩ 0 true false false false = .ja ∧
    fortbezug ⟨2022, 3, 27⟩ ⟨2027, 3, 30⟩ 0 true false false false = .offen ∧
    fortbezug ⟨2022, 3, 27⟩ ⟨2027, 3, 31⟩ 0 true false false false = .nein := by
  decide +kernel

/-- Befund (Abs 1 lit b, Abs 2, Abs 3): Ohne übrige Voraussetzungen, mit neuer Anwartschaft oder nach Karenzgeld (außer das Kind ist
    gestorben) gibt es keinen Fortbezug. -/
theorem fortbezug_ausschluesse :
    fortbezug ⟨2020, 3, 15⟩ ⟨2021, 1, 1⟩ 0 false false false false = .nein ∧
    fortbezug ⟨2020, 3, 15⟩ ⟨2021, 1, 1⟩ 0 true true false false = .nein ∧
    fortbezug ⟨2020, 3, 15⟩ ⟨2021, 1, 1⟩ 0 true false true false = .nein ∧
    fortbezug ⟨2020, 3, 15⟩ ⟨2021, 1, 1⟩ 0 true false true true = .ja ∧
    fortbezug ⟨2020, 3, 15⟩ ⟨2021, 1, 1⟩ 0 true false false false = .ja := by
  decide +kernel

end AustrianLawLean.AlVG.Rahmenfristerstreckung
