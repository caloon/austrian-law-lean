import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.EinschraenkungBedingungArten

/-!
# Einschränkung des letzten Willens: Auflage, Beweggründe, Strafvermächtnis und Bestreitungsverbot (§§ 709 bis 712 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 709 (`NOR40172936`), § 710 (`NOR40172937`), § 711 (`NOR40172938`), § 712 (`NOR40172939`). Dieses Modul importiert `EinschraenkungBedingungArten` (§§ 695 bis 699, Wirkung der auflösenden Bedingung) desselben Pakets. Das Vermächtnis im Allgemeinen steht in `ABGB.TestamentVermaechtnis`, die Auflage bei der Schenkung in `ABGB.SchenkungRueckforderung`, die Befristung in `EinschraenkungBefristung` (nur im Text erwähnt).

Zitate:
* **§ 709 ABGB** (Überschrift: 3. Auflage): „Hat der Verstorbene die Verlassenschaft einer Person unter einer Auflage zugewendet, so muss der Belastete die Auflage möglichst genau erfüllen.“
* **§ 710 ABGB:** „Wenn der Belastete die Auflage aus seinem Alleinverschulden nicht oder nicht vollständig erfüllt hat, ist die Auflage im Zweifel als auflösende Bedingung (§ 696) zu behandeln.“
* **§ 711 ABGB:** „Ob der Verstorbene mit der Schilderung der Beweggründe oder des Zwecks seiner Verfügung eine Verpflichtung auferlegen wollte oder seine Erklärung nur ein Rat, ein Wunsch oder eine Bitte ist, dessen oder deren Nichteinhaltung keinen Nachteil bewirkt, ist durch Auslegung zu ermitteln.“
* **§ 712 ABGB** (Überschrift: Strafvermächtnis und Bestreitungsverbot): „(1) Die Anordnung des Verstorbenen, dass der Erbe einem Dritten ein Vermächtnis entrichten soll, wenn er eine Auflage nicht befolgt, ist insoweit gültig, als die Auflage möglich und erlaubt ist. (2) Eine Anordnung des Verstorbenen, mit der er dem Erben oder Vermächtnisnehmer unter angedrohter Entziehung eines Vorteils verboten hat, den letzten Willen zu bestreiten, ist insoweit unwirksam, als nur die Echtheit oder der Sinn der letztwilligen Verfügung und die Auslegung des Bestreitungsverbots angefochten, sittenwidrige oder gesetzlich verbotene Anordnungen bekämpft oder Verstöße gegen zwingende Formvorschriften eingewendet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 709 (19 Treffer, die ersten zehn gelesen, **die übrigen neun nicht gelesen**), § 710 (4 Treffer, alle gelesen), § 711 (4 Treffer, alle gelesen), § 712 (2 Treffer, beide gelesen). Nicht abgefragt: VwGH und VfGH. Mehrere Rechtssätze stammen aus den Jahren 1952 bis 2010 und nennen Paragraphen der Fassung vor dem Erbrechts-Änderungsgesetz 2015 (§§ 552, 608, 614, 655 und andere); die heute geltenden Entsprechungen sind in diesem Modul nicht geprüft. Rechtssätze im Wortlaut:
* **§ 709, OGH RS0012650** (`ECLI:AT:OGH0002:1978:RS0012650`, 1 Ob 503/78 u. a.; zuletzt 18. 12. 2025, zu §§ 695, 709, 938, 956): »Unter einer Auflage wird die einer letztwilligen Verfügung oder einem unentgeltlichen Geschäft beigefügte Nebenbestimmung verstanden, durch die ein Zuwendungsempfänger zu einem bestimmten Verhalten verpflichtet wird. Bei der Schenkung unter Auflage haben aber sowohl der Geschenkgeber als auch im Zweifel der begünstigte Dritte ein Klagerecht.« **RS0122290** (`ECLI:AT:OGH0002:2007:RS0122290`, 2 Ob 258/05p u. a.; zuletzt 18. 12. 2025): »Die in § 709 ABGB vorgesehene Verwirkung des Nachlasses bei Nichterfüllung der Auflage ist nur als Zweifelsregel zu verstehen (so schon 3 Ob 961/30 = NZ 1930, 135); ein anderer, allenfalls auch durch Auslegung ermittelter Wille des Erblassers geht vor. Die Verwirkung tritt zudem nur ein, wenn der Belastete die Auflage vorwerfbar (schuldhaft) nicht erfüllt.« **RS0012600** (`ECLI:AT:OGH0002:1952:RS0012600`, 1 Ob 567/52 u. a.; zuletzt 25. 2. 2021, zu §§ 647 und 709): »Wenn den Beschwerten ein Berechtigter gegenübersteht, der einen Anspruch auf die Leistung hat, dann handelt es sich um keinen Auftrag, um keine Auflage, sondern um ein Vermächtnis eines Rechtes.« **RS0123304** (`ECLI:AT:OGH0002:2008:RS0123304`, 3 Ob 272/07g; 27. 2. 2008): »Eine Auflage kann nie vor dem Erhalt der Zuwendung fällig werden. Bei einer Erbschaft erfolgt der Erhalt mit Einantwortung.« **RS0107757** (`ECLI:AT:OGH0002:1997:RS0107757`, 2 Ob 588/95 u. a.; zuletzt 25. 2. 2021): Eine als „Auflage“ bezeichnete Anordnung, einem Dritten an der gesamten Liegenschaft das Nachvermächtnis einzuräumen, sei inhaltlich ein Nachvermächtnis und Untervermächtnis. **RS0012394** (`ECLI:AT:OGH0002:1960:RS0012394`, 3 Ob 353/60 u. a.; zuletzt 15. 5. 2014): »Der Erblasser kann die Auswahl des Nacherben nicht dem Vorerben überlassen. Tut er es dennoch, dann liegt in dieser Verfügung nur eine Auflage.« **RS0006335** (`ECLI:AT:OGH0002:1975:RS0006335`, 8 Ob 112/75 u. a.; zuletzt 22. 6. 2012): »Der auf Grund einer Auflage (§ 709 ABGB) Begünstigte ist im Verlassenschaftsverfahren nicht rekursberechtigt.« **RS0126383** (`ECLI:AT:OGH0002:2010:RS0126383`, 2 Ob 128/10b; 11. 11. 2010, zu §§ 552, 655, 709, 711): »Nicht jede im letzten Willen des Erblassers enthaltene Äußerung ist als rechtlich bindende Anordnung zu verstehen; sie kann auch Rat, Wunsch oder Bitte sein.« **RS0012356** (`ECLI:AT:OGH0002:1980:RS0012356`, 3 Ob 585/79 u. a.; zuletzt 11. 11. 2010, zu §§ 552, 655, 709, 711): »Eine bestimmt ausgedrückte letztwillige Anordnung ist wirksam, wenn sie auch in "Wunschform" gefasst ist.« **RS0106746** (`ECLI:AT:OGH0002:1996:RS0106746`, 1 Ob 2138/96k u. a.; zuletzt 25. 8. 2005): Der Erblasser könne die Errichtung der letztlich bedachten Stiftung als Auftrag (Auflage) in die Hände des Erben oder Vermächtnisnehmers legen. **RS0008976** (siehe das Modul `EinschraenkungBedingungArten`, § 695): Auflagen bei unentgeltlichen Geschäften unter Lebenden; nicht modelliert.
* **§ 710, OGH RS0112797** (`ECLI:AT:OGH0002:1999:RS0112797`, 6 Ob 244/99x; 25. 11. 1999): Bei rechtlicher Unmöglichkeit der Erfüllung des Auftrags (oder des Verschaffungslegats) sei § 710 ABGB »unmittelbar oder sinngemäß maßgeblich, dass getrachtet werden muss, dem Auftrag möglichst nahe zu kommen.« **RS0085859** (`ECLI:AT:OGH0002:1971:RS0085859`, 5 Ob 172/71 u. a.; 14. 7. 1971): Die Frage, ob der Belastete im Sinne des § 710 ABGB dem Auftrag des Erblassers »möglichst nahe gekommen« ist, könne nicht offenbar gesetzwidrig im Sinne des § 16 AußStrG sein (Verfahrensrecht). **RS0018194** (`ECLI:AT:OGH0002:1977:RS0018194`, 5 Ob 618/77; 28. 6. 1977) betrifft die Rechtsform der Apothekenkonzession; nicht modelliert. Die Rechtssätze RS0112797 und RS0085859 nennen für § 710 »möglichst nahe«; der geltende § 710 sagt dies nicht, er behandelt die Auflage im Zweifel als auflösende Bedingung; das Modell führt den Inhalt dieser Rechtssätze nicht.
* **§ 711, OGH RS0012540** (`ECLI:AT:OGH0002:1952:RS0012540`, 2 Ob 272/52 u. a.; zuletzt 15. 5. 2014, zu §§ 608, 614, 711): »Ein bloßer Rat oder eine einfache Empfehlung an den Erben, den Nachlass später einer anderen Person zu überlassen, begründet noch keine Substitution.« **RS0099316** (`ECLI:AT:OGH0002:1966:RS0099316`, 1 Ob 220/66; 15. 9. 1966): »Sperrverfügung nur bei bindender Verwendungsverpflichtung in der letztwilligen Verfügung zulässig.« **RS0126383** und **RS0012356**: siehe bei § 709.
* **§ 712, OGH RS0134706** (`ECLI:AT:OGH0002:2023:RS0134706`, 2 Ob 170/23y; 21. 11. 2023, zu § 712 Abs 2 in der Fassung des Erbrechts-Änderungsgesetzes 2015 und § 720 der Fassung davor): »Das Geltendmachen von Verstößen gegen zwingende Formvorschriften bleibt bei einer kassatorischen Klausel nur dann sanktionslos, wenn die die letztwillige Verfügung betreffenden Formvorschriften betroffen sind.« **RS0134704** (`ECLI:AT:OGH0002:2023:RS0134704`, 2 Ob 170/23y; 21. 11. 2023): »Durch eine kassatorische Klausel (Verwirkungsklausel), also eine im Rahmen der Testierfreiheit grundsätzlich zulässige auflösende Bedingung oder Auflage, können auch gesetzliche Erben von ihrem Erbrecht ausgeschlossen und auf ihre Pflichtteilsansprüche beschränkt werden.«

## Spannungen

### § 712 Abs 2: Das Bestreitungsverbot ist nach dem Wortlaut bei Verstößen gegen zwingende Formvorschriften unwirksam, nach der Rechtsprechung nur bei Formvorschriften, die die letztwillige Verfügung betreffen
**Art:** Einschränkung

**Wortlaut:** § 712 Abs 2 „oder Verstöße gegen zwingende Formvorschriften eingewendet werden“ (`NOR40172939`)

**Rechtsprechung:** OGH RS0134706 (2 Ob 170/23y; 21. 11. 2023): »Das Geltendmachen von Verstößen gegen zwingende Formvorschriften bleibt bei einer kassatorischen Klausel nur dann sanktionslos, wenn die die letztwillige Verfügung betreffenden Formvorschriften betroffen sind.«

**Modell:** `unwirksam712` hat zwei Lesarten (`Lesart712`): `wortlaut` (jeder Verstoß gegen zwingende Formvorschriften) und `rechtsprechung` (nur wenn die Formvorschrift die letztwillige Verfügung betrifft). Sie gehen genau dann auseinander, wenn der Verstoß eine Formvorschrift betrifft, von der nicht sicher ist, dass sie die letztwillige Verfügung betrifft (`lesarten_712_weichen_ab_gdw`, `beispiel_712`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 709 „möglichst genau“: Wann eine Erfüllung möglichst genau ist, sagt der Wortlaut nicht; das Modell sagt nur, dass der Belastete die Auflage möglichst genau erfüllen muss (Pflicht), nicht, wie genau. Für die Auflage unter unmöglicher oder unerlaubter Bedingung siehe `EinschraenkungBedingungArten`. Die Rechtssätze zu § 710 (RS0112797, RS0085859) sprechen vom »möglichst nahe Kommen«; sie beziehen sich auf § 710 und nicht auf den Inhalt der Pflicht aus § 709.
* § 709 Satz 1 sagt nicht, welche Folge die Nichterfüllung hat (die Verwirkung der Fassung vor 2017 steht dort nicht mehr); die Folge regelt § 710. RS0122290 spricht von der in § 709 vorgesehenen Verwirkung des Nachlasses und von der Vorwerfbarkeit; der geltende § 710 verlangt „Alleinverschulden“. Ob „vorwerfbar (schuldhaft)“ nach RS0122290 und „Alleinverschulden“ nach § 710 dasselbe meinen oder die Mitwirkung eines anderen (etwa eines Dritten) verschieden behandeln, ist aus dem Rechtssatz nicht ersichtlich; das Modell nimmt das Alleinverschulden als Wertung (Eingabe).
* § 709 „Auflage“: Wann eine Anordnung eine Auflage und kein Vermächtnis ist, sagt der Wortlaut nicht; RS0012600 sagt, es sei kein Auftrag, wenn dem Beschwerten ein Berechtigter mit Anspruch gegenübersteht. Das Modell führt dies als eigene Funktion (`istAuflage`) nach dem Rechtssatz.
* § 710 „im Zweifel“: Das Modell lässt die Regel nur gelten, wenn sich kein anderer Wille des Erblassers ergibt (Eingabe willeAbweichend); RS0122290 sagt dasselbe zur alten Verwirkungsregel (»ein anderer, allenfalls auch durch Auslegung ermittelter Wille des Erblassers geht vor«).
* § 710 „nicht oder nicht vollständig erfüllt“: Ob eine teilweise Erfüllung die Auflage nur teilweise auflösend bedingt macht, sagt § 710 nicht; das Modell trennt nicht zwischen „nicht“ und „nicht vollständig“.
* § 710 „als auflösende Bedingung (§ 696) zu behandeln“: Wann die Auflage zu „behandeln“ ist (mit der Nichterfüllung oder erst mit dem Alleinverschulden), sagt § 710 nicht ausdrücklich; das Modell verbindet beides in einer Wertung und lässt die Wirkung nach § 696 eintreten (Verlust des Rechts, `rechtWirksamNach710`).
* § 711 „durch Auslegung zu ermitteln“: Das Ergebnis der Auslegung ist eine Eingabe; der Wortlaut sagt nicht, was im Zweifel gilt. Bei einer Verpflichtung sagt § 711 nichts über die Folge der Nichteinhaltung (keine Aussage, none); nur beim Rat, Wunsch oder der Bitte „keinen Nachteil“.
* § 712 Abs 1 „wenn er eine Auflage nicht befolgt“: Ob die Nichtbefolgung verschuldet sein muss, sagt der Wortlaut nicht (anders § 710 „Alleinverschulden“); das Modell sagt zur Verschuldensfrage nichts.
* § 712 Abs 1 „insoweit gültig, als die Auflage möglich und erlaubt ist“: Das Modell liest es als hinreichende Bedingung der Gültigkeit; sind Möglichkeit und Erlaubtheit nicht gegeben, sagt es nichts (none); die Teilgültigkeit („insoweit“) bildet es nicht ab.
* § 712 Abs 2 „insoweit unwirksam, als nur …“: Das Modell prüft jede Bestreitung einzeln (Teilunwirksamkeit „insoweit“) und sagt nichts über die ganze Klausel, wenn gemischte Bestreitungen vorliegen; ob das Bestreitungsverbot dann als Ganzes wirksam bleibt, sagt der Wortlaut nicht.

## Befunde

* **Auflage (`auflage_pflicht`, `ohne_auflage_keine_aussage`, `ohne_erhalt_nicht_faellig`, `vor_erhalt_nicht_faellig`, `ab_erhalt_keine_aussage`, `anspruch_des_berechtigten_keine_auflage`, `kein_anspruch_keine_aussage_709`, `beispiel_709`):** Wer die Verlassenschaft unter Auflage erhält, muss sie möglichst genau erfüllen; sie wird nach der Rechtsprechung nie vor dem Erhalt der Zuwendung fällig; hat ein Berechtigter einen Anspruch auf die Leistung, ist es keine Auflage.
* **Nichterfüllung (`alleinverschulden_im_zweifel_aufloesend`, `abweichender_wille_keine_aussage`, `ohne_alleinverschulden_keine_aussage`, `erfuellt_keine_aussage_710`, `nichterfuellung_ist_verlust`, `beispiel_710`):** Bei Nichterfüllung aus Alleinverschulden ist die Auflage im Zweifel eine auflösende Bedingung und das Recht geht verloren; bei abweichendem Willen oder fehlendem Alleinverschulden sagt § 710 nichts.
* **Beweggründe (`rat_ohne_nachteil`, `verpflichtung_keine_aussage_711`, `ohne_auslegungsergebnis_keine_aussage`, `bestimmte_anordnung_wirksam`, `wunschform_ohne_einfluss`, `beispiel_711`):** Ob eine Erklärung eine Verpflichtung ist oder nur Rat, Wunsch oder Bitte, ist durch Auslegung zu ermitteln; nur beim Rat, Wunsch oder der Bitte bewirkt die Nichteinhaltung keinen Nachteil; eine bestimmt ausgedrückte Anordnung bleibt in Wunschform wirksam.
* **Strafvermächtnis und Bestreitungsverbot (`strafvermaechtnis_gueltig`, `strafvermaechtnis_unmoeglich_keine_aussage`, `lesarten_712_weichen_ab_gdw`, `ohne_verbot_keine_aussage_712`, `echtheit_unwirksam`, `sonstiges_keine_aussage`, `beispiel_712`):** Das Strafvermächtnis ist gültig, soweit die Auflage möglich und erlaubt ist; das Bestreitungsverbot ist unwirksam, soweit nur Echtheit, Sinn, Auslegung, Sittenwidrigkeit, gesetzliche Verbote oder Formverstöße geltend gemacht werden (Spannung zu den Formvorschriften).

**Annahmen:** Rechtliche Merkmale (Zuwendung unter Auflage, Anspruch des Berechtigten, Alleinverschulden, nicht oder nicht vollständig erfüllt, möglich, erlaubt, Bestreitungsverbot mit Entziehungsandrohung, Formvorschrift betrifft die letztwillige Verfügung) sind Wertungen (`Wertung`, mit `offen`) und Eingaben ohne Voreinstellung. Der Erhalt der Zuwendung ist ein Kalendertag (`Datum`, gültige Daten angenommen); bei der Erbschaft ist es die Einantwortung (RS0123304). Ergebnisse der Form `Option Wertung` oder `Option Bool` sagen mit `none`, dass die Norm nichts sagt.

## Nicht modelliert

* § 709: der Inhalt der Auflage und die Art der Erfüllung, die Klagebefugnis (RS0012650), das Verlassenschaftsverfahren (RS0006335), die Abgrenzung zum Nachvermächtnis und zur Substitution (RS0107757, RS0012394), die Stiftung als Auflage (RS0106746), die Auflage bei der Schenkung (siehe `ABGB.SchenkungRueckforderung`).
* § 710: das Trachten nach dem Auftrag bei Unmöglichkeit (RS0112797, RS0085859), die Wirkung auf Dritte und die Rückabwicklung, die Teilverwirkung.
* § 711: die Methode der Auslegung (siehe die allgemeinen Regeln), die Sperrverfügung (RS0099316), die Substitution (RS0012540).
* § 712: die Folgen der Verwirkung bei kassatorischen Klauseln für gesetzliche Erben (RS0134704), Pflichtteilsansprüche, die Teilgültigkeit des Strafvermächtnisses im Einzelnen, die Verschuldensfrage.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.EinschraenkungAuflage

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ABGB.EinschraenkungBedingungArten (Wirkung rechtWirksam uebernehmen)

/-! ## § 709: Auflage -/

/-- § 709 ABGB: Muss der Belastete die Auflage möglichst genau erfüllen? Hat der Verstorbene die Verlassenschaft unter einer Auflage zugewendet, ja (some true); sonst trifft § 709 keine Aussage (none). -/
def mussErfuellen709 (unterAuflageZugewendet : Wertung) : Option Bool :=
  match unterAuflageZugewendet with
  | .ja => some true
  | _ => none

/-- Nach RS0123304: Ist die Auflage schon fällig? Hat der Belastete die Zuwendung noch nicht erhalten oder ist der Tag des Erhalts noch nicht erreicht, nein (some false); ab dem Erhalt trifft die Aussage nichts (none); der Erhalt bei einer Erbschaft ist die Einantwortung. -/
def auflageFaellig (erhaltAm : Option Datum) (heute : Datum) : Option Bool :=
  match erhaltAm with
  | none => some false
  | some e => if Datum.lt heute e then some false else none

/-- Nach RS0012600: Ist die Anordnung eine Auflage? Steht dem Beschwerten ein Berechtigter mit Anspruch auf die Leistung gegenüber, nein (some nein, es ist ein Vermächtnis eines Rechts); sonst keine Aussage (none); ist es offen, ob ein solcher Berechtigter besteht, offen. -/
def istAuflage (berechtigterMitAnspruch : Wertung) : Option Wertung :=
  match berechtigterMitAnspruch with
  | .ja => some nein
  | .offen => some offen
  | .nein => none

/-- **Befund (§ 709):** Wer die Verlassenschaft unter einer Auflage erhält, muss sie möglichst genau erfüllen. -/
theorem auflage_pflicht : mussErfuellen709 ja = some true := rfl

/-- **Befund (§ 709):** Ohne Zuwendung unter Auflage (oder offen) trifft § 709 keine Aussage. -/
theorem ohne_auflage_keine_aussage : mussErfuellen709 nein = none ∧ mussErfuellen709 offen = none := ⟨rfl, rfl⟩

/-- **Befund (RS0123304):** Ohne Erhalt der Zuwendung ist die Auflage nicht fällig. -/
theorem ohne_erhalt_nicht_faellig (h : Datum) : auflageFaellig none h = some false := rfl

/-- **Befund (RS0123304):** Vor dem Tag des Erhalts ist die Auflage nicht fällig. -/
theorem vor_erhalt_nicht_faellig (e h : Datum) (hlt : Datum.lt h e = true) : auflageFaellig (some e) h = some false := by
  simp [auflageFaellig, hlt]

/-- **Befund (RS0123304):** Ab dem Tag des Erhalts sagt die Regel nichts über die Fälligkeit (notwendige Bedingung). -/
theorem ab_erhalt_keine_aussage (e h : Datum) (hlt : Datum.lt h e = false) : auflageFaellig (some e) h = none := by
  simp [auflageFaellig, hlt]

/-- **Befund (RS0012600):** Steht dem Beschwerten ein Berechtigter mit Anspruch gegenüber, ist es keine Auflage. -/
theorem anspruch_des_berechtigten_keine_auflage : istAuflage ja = some nein := rfl

/-- **Befund (RS0012600):** Gibt es keinen solchen Berechtigten, trifft der Rechtssatz keine Aussage. -/
theorem kein_anspruch_keine_aussage_709 : istAuflage nein = none := rfl

/-- Nicht-Leerheit: Die Einantwortung ist am 1. 6. 2030; am 31. 5. 2030 ist die Auflage nicht fällig; am 1. 6. 2030 keine Aussage; ohne Einantwortung nicht fällig. Gibt es einen Berechtigten mit Anspruch: keine Auflage, sondern Vermächtnis. -/
theorem beispiel_709 :
    auflageFaellig (some ⟨2030, 6, 1⟩) ⟨2030, 5, 31⟩ = some false ∧ auflageFaellig (some ⟨2030, 6, 1⟩) ⟨2030, 6, 1⟩ = none ∧
    auflageFaellig none ⟨2031, 1, 1⟩ = some false ∧ istAuflage ja = some nein ∧ istAuflage offen = some offen ∧
    mussErfuellen709 ja = some true := by
  decide

/-! ## § 710: Nichterfüllung der Auflage -/

/-- § 710 ABGB: Ist die Auflage als auflösende Bedingung zu behandeln? Im Zweifel ja, wenn der Belastete sie aus Alleinverschulden nicht oder nicht vollständig erfüllt hat (Kleene-Und beider Merkmale); bei abweichendem Willen des Erblassers oder fehlendem Merkmal sagt § 710 nichts (none). -/
def giltAlsAufloesendeBedingung710 (willeAbweichend : Bool) (nichtOderUnvollstaendigErfuellt alleinverschulden : Wertung) : Option Wertung :=
  if willeAbweichend then none else uebernehmen (und nichtOderUnvollstaendigErfuellt alleinverschulden)

/-- § 710 mit § 696 ABGB: Ist das Recht des Belasteten noch wirksam? Gilt die Auflage als auflösende Bedingung, ist sie mit der Nichterfüllung eingetreten und das Recht ist verloren (some false); sonst keine Aussage (none). -/
def rechtWirksamNach710 (gilt : Option Wertung) : Option Bool :=
  match gilt with
  | some .ja => rechtWirksam .aufloesend .erfuellt
  | _ => none

/-- **Befund (§ 710):** Bei Alleinverschulden und Nichterfüllung gilt die Auflage im Zweifel als auflösende Bedingung. -/
theorem alleinverschulden_im_zweifel_aufloesend : giltAlsAufloesendeBedingung710 false ja ja = some ja := rfl

/-- **Befund (§ 710):** Hat der Erblasser etwas anderes gewollt, trifft § 710 keine Aussage. -/
theorem abweichender_wille_keine_aussage (n a : Wertung) : giltAlsAufloesendeBedingung710 true n a = none := rfl

/-- **Befund (§ 710):** Ohne Alleinverschulden trifft § 710 keine Aussage (auch wenn die Auflage nicht erfüllt ist). -/
theorem ohne_alleinverschulden_keine_aussage (n : Wertung) : giltAlsAufloesendeBedingung710 false n nein = none := by
  cases n <;> rfl

/-- **Befund (§ 710):** Hat der Belastete die Auflage erfüllt, trifft § 710 keine Aussage. -/
theorem erfuellt_keine_aussage_710 (a : Wertung) : giltAlsAufloesendeBedingung710 false nein a = none := by
  cases a <;> rfl

/-- **Befund (§ 710 mit § 696):** Gilt die Auflage als auflösende Bedingung, ist das Recht verloren. -/
theorem nichterfuellung_ist_verlust :
    rechtWirksamNach710 (giltAlsAufloesendeBedingung710 false ja ja) = some false := rfl

/-- Nicht-Leerheit: Der Belastete erfüllt die Auflage aus Alleinverschulden nicht: auflösende Bedingung und Verlust des Rechts. Ist unklar, ob es sein Alleinverschulden war: offen. Wollte der Erblasser etwas anderes: keine Aussage. Hat er sie erfüllt: keine Aussage. -/
theorem beispiel_710 :
    giltAlsAufloesendeBedingung710 false ja ja = some ja ∧ giltAlsAufloesendeBedingung710 false ja offen = some offen ∧
    giltAlsAufloesendeBedingung710 true ja ja = none ∧ giltAlsAufloesendeBedingung710 false nein ja = none ∧
    rechtWirksamNach710 (giltAlsAufloesendeBedingung710 false ja ja) = some false ∧
    rechtWirksamNach710 (giltAlsAufloesendeBedingung710 false ja offen) = none := by
  decide

/-! ## § 711: Beweggründe, Rat, Wunsch und Bitte -/

/-- Das Ergebnis der Auslegung einer Schilderung von Beweggründen oder Zweck. -/
inductive Erklaerungsart where
  /-- Der Verstorbene wollte eine Verpflichtung auferlegen. -/
  | verpflichtung
  /-- Die Erklärung ist nur ein Rat, ein Wunsch oder eine Bitte. -/
  | ratWunschBitte
  deriving DecidableEq, Repr

/-- § 711 ABGB: Bewirkt die Nichteinhaltung der Erklärung einen Nachteil? Ist sie nach der Auslegung nur ein Rat, ein Wunsch oder eine Bitte, nein (some false); bei einer Verpflichtung sagt § 711 nichts über die Folge (none); ist die Auslegung ergebnislos, ebenfalls nichts (none). -/
def nachteilBeiNichteinhaltung711 (auslegung : Option Erklaerungsart) : Option Bool :=
  match auslegung with
  | some .ratWunschBitte => some false
  | _ => none

/-- Nach RS0012356: Ist die bestimmt ausgedrückte Anordnung wirksam? Ist sie bestimmt ausgedrückt, ja, auch in Wunschform (some true); sonst keine Aussage (none). Ob sie in Wunschform gefasst ist, ändert nichts. -/
def anordnungWirksam (bestimmtAusgedrueckt : Wertung) (inWunschform : Bool) : Option Bool :=
  let _ := inWunschform
  match bestimmtAusgedrueckt with
  | .ja => some true
  | _ => none

/-- **Befund (§ 711):** Ein bloßer Rat, Wunsch oder eine Bitte bewirkt bei Nichteinhaltung keinen Nachteil. -/
theorem rat_ohne_nachteil : nachteilBeiNichteinhaltung711 (some .ratWunschBitte) = some false := rfl

/-- **Befund (§ 711):** Bei einer Verpflichtung sagt § 711 nichts über die Folge der Nichteinhaltung. -/
theorem verpflichtung_keine_aussage_711 : nachteilBeiNichteinhaltung711 (some .verpflichtung) = none := rfl

/-- **Befund (§ 711):** Ohne Auslegungsergebnis trifft § 711 keine Aussage. -/
theorem ohne_auslegungsergebnis_keine_aussage : nachteilBeiNichteinhaltung711 none = none := rfl

/-- **Befund (RS0012356):** Eine bestimmt ausgedrückte Anordnung ist wirksam. -/
theorem bestimmte_anordnung_wirksam (w : Bool) : anordnungWirksam ja w = some true := rfl

/-- **Befund (RS0012356, kein Beleg für eine Rechtsfrage, sondern die Aussage, dass das Modell die Wunschform ignoriert):** Die Wunschform ändert nichts. -/
theorem wunschform_ohne_einfluss (b : Wertung) : anordnungWirksam b true = anordnungWirksam b false := by
  cases b <;> rfl

/-- Nicht-Leerheit: Die Auslegung ergibt einen Wunsch: kein Nachteil. Sie ergibt eine Verpflichtung: keine Aussage. Eine bestimmt formulierte Anordnung in Wunschform (etwa: Ich wünsche, dass mein Neffe das Haus bekommt) ist wirksam. -/
theorem beispiel_711 :
    nachteilBeiNichteinhaltung711 (some .ratWunschBitte) = some false ∧ nachteilBeiNichteinhaltung711 (some .verpflichtung) = none ∧
    nachteilBeiNichteinhaltung711 none = none ∧ anordnungWirksam ja true = some true ∧ anordnungWirksam nein true = none := by
  decide

/-! ## § 712: Strafvermächtnis und Bestreitungsverbot -/

/-- § 712 Abs 1 ABGB: Ist die Anordnung eines Vermächtnisses an einen Dritten für den Fall, dass der Erbe eine Auflage nicht befolgt, gültig? Insoweit ja, als die Auflage möglich und erlaubt ist (Kleene-Und beider Merkmale); ist sie es nicht, sagt § 712 Abs 1 nichts (none). -/
def strafvermaechtnisGueltig (auflageMoeglich auflageErlaubt : Wertung) : Option Wertung :=
  uebernehmen (und auflageMoeglich auflageErlaubt)

/-- Die Lesarten zu § 712 Abs 2 (siehe Spannung im Dateikopf). -/
inductive Lesart712 where
  /-- Wortlaut: jeder Verstoß gegen zwingende Formvorschriften. -/
  | wortlaut
  /-- RS0134706: nur Verstöße gegen Formvorschriften, die die letztwillige Verfügung betreffen. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Was bestritten wird (§ 712 Abs 2). -/
inductive Bestreitung where
  /-- Nur die Echtheit der letztwilligen Verfügung. -/
  | echtheit
  /-- Nur der Sinn der letztwilligen Verfügung. -/
  | sinnDerVerfuegung
  /-- Nur die Auslegung des Bestreitungsverbots. -/
  | auslegungDesVerbots
  /-- Sittenwidrige Anordnungen werden bekämpft. -/
  | sittenwidrigeAnordnung
  /-- Gesetzlich verbotene Anordnungen werden bekämpft. -/
  | verboteneAnordnung
  /-- Verstöße gegen zwingende Formvorschriften werden eingewendet; die Wertung sagt, ob sie die letztwillige Verfügung betreffen. -/
  | formverstoss (betrifftLetztwilligeVerfuegung : Wertung)
  /-- Jede andere Bestreitung. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 712 Abs 2 ABGB: Wird die Bestreitung von der Ausnahme erfasst? Die Echtheit, der Sinn, die Auslegung des Verbots, sittenwidrige und verbotene Anordnungen: ja; Verstöße gegen zwingende Formvorschriften: nach dem Wortlaut ja, nach der Rechtsprechung nur, wenn die Formvorschrift die letztwillige Verfügung betrifft; jede andere Bestreitung nein. -/
def erfasst712 (l : Lesart712) (b : Bestreitung) : Wertung :=
  match b, l with
  | .echtheit, _ => ja
  | .sinnDerVerfuegung, _ => ja
  | .auslegungDesVerbots, _ => ja
  | .sittenwidrigeAnordnung, _ => ja
  | .verboteneAnordnung, _ => ja
  | .formverstoss _, .wortlaut => ja
  | .formverstoss w, .rechtsprechung => w
  | .anderes, _ => nein

/-- § 712 Abs 2 ABGB: Ist das Bestreitungsverbot für diese Bestreitung unwirksam? Ist es ein Verbot unter angedrohter Entziehung eines Vorteils und wird die Bestreitung von der Ausnahme erfasst, ja (some ja, offen bei offener Wertung); sonst sagt § 712 Abs 2 nichts (none). -/
def unwirksam712 (l : Lesart712) (verbotMitEntziehungsandrohung : Wertung) (b : Bestreitung) : Option Wertung :=
  uebernehmen (und verbotMitEntziehungsandrohung (erfasst712 l b))

/-- **Befund (§ 712 Abs 1):** Das Strafvermächtnis ist gültig, soweit die Auflage möglich und erlaubt ist. -/
theorem strafvermaechtnis_gueltig : strafvermaechtnisGueltig ja ja = some ja := rfl

/-- **Befund (§ 712 Abs 1):** Ist die Auflage unmöglich oder unerlaubt, sagt § 712 Abs 1 nichts (keine Aussage über Ungültigkeit). -/
theorem strafvermaechtnis_unmoeglich_keine_aussage (e : Wertung) : strafvermaechtnisGueltig nein e = none := by
  cases e <;> rfl

/-- **Befund (Spannung zu § 712 Abs 2, RS0134706):** Die Lesarten gehen bei Formverstößen genau dann auseinander, wenn nicht sicher ist, dass die Formvorschrift die letztwillige Verfügung betrifft. Bei den anderen Bestreitungen stimmen sie überein. -/
theorem lesarten_712_weichen_ab_gdw (v : Wertung) (w : Wertung) :
    unwirksam712 .wortlaut v (.formverstoss w) ≠ unwirksam712 .rechtsprechung v (.formverstoss w) ↔
      (v ≠ nein ∧ w ≠ ja ∧ ¬ (v = offen ∧ w = offen)) := by
  cases v <;> cases w <;> simp [unwirksam712, erfasst712, uebernehmen, und]

/-- **Befund (Spannung zu § 712 Abs 2):** Bei den anderen Bestreitungen stimmen die Lesarten überein. -/
theorem andere_bestreitungen_gleich (v : Wertung) (b : Bestreitung) (h : ∀ w, b ≠ .formverstoss w) :
    unwirksam712 .wortlaut v b = unwirksam712 .rechtsprechung v b := by
  cases b with
  | formverstoss w => exact absurd rfl (h w)
  | _ => rfl

/-- **Befund (§ 712 Abs 2):** Ohne Bestreitungsverbot mit Entziehungsandrohung trifft § 712 Abs 2 keine Aussage. -/
theorem ohne_verbot_keine_aussage_712 (l : Lesart712) (b : Bestreitung) : unwirksam712 l nein b = none := by
  unfold unwirksam712
  cases erfasst712 l b <;> rfl

/-- **Befund (§ 712 Abs 2):** Wird nur die Echtheit der letztwilligen Verfügung bestritten, ist das Verbot unwirksam. -/
theorem echtheit_unwirksam (l : Lesart712) : unwirksam712 l ja .echtheit = some ja := by
  cases l <;> rfl

/-- **Befund (§ 712 Abs 2):** Jede andere Bestreitung wird von der Ausnahme nicht erfasst (keine Aussage). -/
theorem sonstiges_keine_aussage (l : Lesart712) (v : Wertung) : unwirksam712 l v .anderes = none := by
  cases l <;> cases v <;> rfl

/-- Nicht-Leerheit: Ein Pflichtteilsberechtigter bestreitet nur die Echtheit: das Verbot ist unwirksam. Er wendet einen Verstoß gegen die Formvorschriften der Verfügung ein: unwirksam (beide Lesarten). Er wendet einen Verstoß gegen eine Formvorschrift ein, die die Verfügung nicht betrifft: nach dem Wortlaut unwirksam, nach der Rechtsprechung keine Aussage. -/
theorem beispiel_712 :
    unwirksam712 .wortlaut ja .echtheit = some ja ∧ unwirksam712 .rechtsprechung ja (.formverstoss ja) = some ja ∧
    unwirksam712 .wortlaut ja (.formverstoss ja) = some ja ∧ unwirksam712 .wortlaut ja (.formverstoss nein) = some ja ∧
    unwirksam712 .rechtsprechung ja (.formverstoss nein) = none ∧ unwirksam712 .rechtsprechung ja .anderes = none ∧
    strafvermaechtnisGueltig ja offen = some offen := by
  decide

end AustrianLawLean.ABGB.EinschraenkungAuflage
