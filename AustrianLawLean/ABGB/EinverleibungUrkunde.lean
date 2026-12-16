import AustrianLawLean.Grundlagen.Wertung

/-!
# Erwerbung von Liegenschaften und Bauwerken: Urkunde, Einverleibung und Hinterlegung (§§ 433 bis 437, 445, 446 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 433 (`NOR12018160`), § 434 (`NOR12018161`), § 435 (`NOR12018162`), § 436 (`NOR12018163`), § 437 (`NOR12018164`), § 445 (`NOR12018172`), § 446 (`NOR12018173`). Dass die Einverleibung der Erwerbungsart bei Liegenschaften entspricht (§ 431) und welche Form die Urkunde hat (§ 432), steht in `ABGB.Kauf`; die Aufsandungserklärung und die Urkundenerfordernisse des Grundbuchsgesetzes in `GBG.Eintragung`. Die Vormerkung (§§ 438, 439, 453) steht im Modul `Vormerkung` und die Folgen der Erwerbung (§§ 441, 443, 444) im Modul `EigentumFolgen` desselben Pakets (nur im Text erwähnt, kein `import`).

Zitate:
* **§ 433 ABGB:** „Die Urkunde muß die genaue Angabe der Personen, die das Eigentum übergeben und übernehmen; der Liegenschaft, die übergeben werden soll, mit ihren Bestandteilen; des Rechtsgrundes der Übergabe; ferner des Ortes und der Zeit des Vertragsschlusses enthalten; und es muß von dem Übergeber in dieser oder in einer besonderen Urkunde die ausdrückliche Erklärung abgegeben werden, daß er in die Einverleibung einwillige.“
* **§ 434 ABGB:** „Zur Übertragung des Eigentums an Liegenschaften, die in keinem Grundbuche eingetragen sind, muß eine mit den Erfordernissen der §§ 432 und 433 versehene Urkunde bei Gericht hinterlegt werden. An die Stelle der Bewilligung der Einverleibung tritt die Erklärung der Einwilligung zur Hinterlegung der Urkunde.“
* **§ 435 ABGB:** „Dasselbe gilt auch für die Übertragung des Eigentums an Bauwerken, die auf fremdem Grund in der Absicht aufgeführt sind, daß sie nicht stets darauf bleiben sollen, soferne sie nicht Zugehör eines Baurechtes sind.“
* **§ 436 ABGB:** „Wenn das Eigentum unbeweglicher Sachen oder eines Bauwerkes zufolge rechtskräftigen Urteils, gerichtlicher Teilung oder Einantwortung einer Erbschaft übertragen werden soll, ist ebenfalls die Einverleibung (§§ 431 bis 433) oder die Hinterlegung der Urkunde (§§ 434, 435) erforderlich.“
* **§ 437 ABGB:** „Ebenso ist es, um das Eigentum eines vermachten unbeweglichen Gutes oder eines Bauwerkes zu erwerben, notwendig, daß die Sache dem Vermächtnisnehmer gemäß §§ 431 bis 435 übergeben werde.“
* **§ 445 ABGB:** „Nach den in diesem Hauptstücke über die Erwerbungs- und Erlöschungsart des Eigenthumsrechtes unbeweglicher Sachen gegebenen Vorschriften hat man sich auch bey den übrigen, auf unbewegliche Sachen sich beziehenden, dinglichen Rechten zu verhalten.“
* **§ 446 ABGB:** „Auf was Art und mit welchen Vorsichten überhaupt bey Einverleibung dinglicher Rechte vorzugehen sey, ist in den über die Einrichtung der Landtafeln und Grundbücher bestehenden besondern Anordnungen enthalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 433 (18 Treffer, die ersten zehn gelesen, **die übrigen 8 nicht gelesen**), § 434 (2 Treffer), § 435 (78 Treffer, die ersten zehn gelesen, **die übrigen 68 nicht gelesen**), § 436 (4 Treffer), § 437 (0 Treffer), § 445 (6 Treffer), § 446 (0 Treffer); alle genannten gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* **§ 433, OGH RS0011237** (`ECLI:AT:OGH0002:1987:RS0011237`, 5 Ob 71/87 u. a.; zuletzt 25. 10. 2016): »Angabe der Einlagezahl - und nicht auch der sämtlichen Bestandteile des Grundbuchskörper - reichen als Inhalt der Titelurkunde für den Eigentumserwerb aus. (Hier: Übergabsvertrag)« **RS0117703** (`ECLI:AT:OGH0002:2003:RS0117703`, 5 Ob 10/03m u. a.; zuletzt 25. 3. 2010): Die Ausfertigungsdaten der Urkunde könnten sich »im Lichte des § 433 ABGB (der die Angabe des Ortes und der Zeit des Vertragsabschlusses verlangt) bei zweiseitig verbindlichen Rechtsgeschäften, nur auf die zeitlich letzte, die Willenseinigung dokumentierende Unterschrift der Vertragsparteien beziehen (hier: Pfandbestellungsurkunde)«. **RS0107470** (`ECLI:AT:OGH0002:1997:RS0107470`, 5 Ob 2250/96k u. a.; zuletzt 30. 10. 2015): »Ein offensichtlicher Schreibfehler, der nach der ganzen Gestaltung des Vertrages und der Aufsandungserklärung keinen Zweifel aufkommen lässt, steht der Bewilligung der Einverleibung nicht entgegen.« **RS0004558** (`ECLI:AT:OGH0002:1958:RS0004558`, 2 Ob 129/58 u. a.; zuletzt 20. 12. 2022, zu §§ 433, 436): »Urteile, die Grundlage einer Eigentumseinverleibung bilden sollen, brauchen den Rechtsgrund für die Eigentumsübertragung nicht anzuführen.« **RS0015082** (`ECLI:AT:OGH0002:1957:RS0015082`, 7 Ob 590/57 u. a.; zuletzt 21. 12. 2017): Eine Aufsandungserklärung, die die Einwilligung von einer Bedingung abhängig macht, genüge nur, wenn auch der Eintritt der Bedingung urkundlich in der Form der §§ 31 und 32 Abs 1 lit b GBG nachgewiesen wird. Die weiteren gelesenen Rechtssätze zu § 433 betreffen Aufsandungserklärung und Vollmacht nach dem Grundbuchsgesetz (RS0106107, RS0121908), Mitbenützungsrechte (RS0116401) und den Verkauf einer Liegenschaftshälfte durch den anderen Miteigentümer (RS0015086) und sind nicht modelliert (siehe `GBG.Eintragung`).
* **§ 434, OGH RS0011239** (`ECLI:AT:OGH0002:1979:RS0011239`, 8 Ob 588/78; 25. 1. 1979): Liegenschaftseigentum könne, abgesehen von den im Gesetz besonders geregelten Fällen, nur durch Verbücherung erworben werden; die Parteien seien aber nicht gehindert, bei der Regelung des Innenverhältnisses den Begriff »außerbücherliches Eigentum« zu verwenden. **RS0015088** (3 Ob 43/55; 2. 2. 1955): »Keine Urkundenhinterlegung bei Vernichtung des Grundbuches.« (Nur Schlagwort, nicht modelliert.)
* **§ 435, OGH RS0011252** (`ECLI:AT:OGH0002:1983:RS0011252`, 3 Ob 85/83 u. a.; zuletzt 18. 3. 2026): »Ein Überbau im Sinne des § 435 ABGB liegt vor, wenn auf fremden Grund ein Bauwerk in der Absicht aufgeführt wird, dass es nicht stets darauf bleiben soll. Das Fehlen der Belassungsabsicht muss äußerlich erkennbar sein. Die maßgebliche Absicht tritt im Allgemeinen durch das äußere Erscheinungsbild des Bauwerkes hervor.« **RS0009865** (`ECLI:AT:OGH0002:1980:RS0009865`, 3 Ob 144/80 u. a.; zuletzt 18. 3. 2026): Entscheidend sei die Belassungsabsicht des Erbauers, nicht, ob das Gebäude ohne wesentliche Zerstörung der Substanz wieder demontiert werden kann; es komme nicht auf die »(unkontrollierbare) innere Absicht« an, sondern auf deren äußeres Erscheinungsbild. **RS0011246** (`ECLI:AT:OGH0002:1990:RS0011246`, 3 Ob 516/90 u. a.; zuletzt 18. 3. 2026): Die Beweislast für die Absicht, das Gebäude nicht dauernd auf dem fremden Grundstück zu belassen, treffe »denjenigen, der sich auf die Superädifikatseigenschaft eines in fester und solider Bauweise ausgeführten Gebäudes beruft«. **RS0009887** (`ECLI:AT:OGH0002:1993:RS0009887`, 1 Ob 513/93 u. a.; zuletzt 18. 3. 2026): Ob eine Ausnahme vom Grundsatz »superficies solo cedit« vorliege, habe jene Partei zu behaupten und zu beweisen, die sich darauf beruft; »verbleibende Unklarheiten gehen zu ihren Lasten«. **RS0009939** (`ECLI:AT:OGH0002:1956:RS0009939`, 7 Ob 71/56 u. a.; zuletzt 20. 10. 2026): Der Grundsatz des § 297 ABGB, das Eigentum an dem auf fremden Grund errichteten Gebäude falle dem Grundeigentümer zu, schlage nicht durch, wenn das Gebäude nicht in der Absicht aufgeführt wurde, auf dem Grund zu bleiben (Superädifikat). **RS0009946** (`ECLI:AT:OGH0002:1957:RS0009946`, 3 Ob 86/57 u. a.; zuletzt 18. 3. 2026): Bauwerke, die in der Absicht erbaut wurden, dauernd mit den verbauten Grundstücken verbunden zu bleiben, seien nicht Superädifikate, sondern »Liegenschaftszugehör im Sinne des § 297 ABGB«. **RS0010907** (`ECLI:AT:OGH0002:1993:RS0010907`, 1 Ob 513/93; zuletzt 20. 10. 2026): Als tauglicher Modus komme bei solchen Bauwerken »nur die Urkundenhinterlegung in Betracht«. **RS0009950** (`ECLI:AT:OGH0002:1972:RS0009950`, 6 Ob 9/72 u. a.; zuletzt 20. 10. 2026): Bauwerke auf fremdem Grund gelten »grundsätzlich als bewegliche Sachen«. **RS0011102** (`ECLI:AT:OGH0002:1935:RS0011102`, 1 Ob 907/34 u. a.; zuletzt 29. 1. 2026): Wer auf fremdem Grund mit Zustimmung des Grundeigentümers ein Schrebergartenhaus erbaut, erwerbe daran »auch ohne Hinterlegung einer Urkunde das Eigentum«; zur Übertragung des Eigentums sei dagegen die Urkundenhinterlegung erforderlich. Nicht modelliert: Ersitzungszeit für Superprädifikate (RS0106410).
* **§ 436, OGH RS0011230** (`ECLI:AT:OGH0002:1960:RS0011230`, 6 Ob 356/59 u. a.; zuletzt 12. 8. 2026): Es genüge, wenn das auf Zuhaltung eines Kaufvertrages über eine Liegenschaft gerichtete Klagebegehren »auf Einwilligung in genau angeführte, bestimmte bücherliche Eintragung abgestellt ist«; es müsse nicht auf Errichtung und Unterfertigung eines schriftlichen Vertrages geklagt werden. **RS0004558** (siehe oben). Nicht modelliert: Exekution des Erbengläubigers auf die eingeantwortete, nicht verbücherte Liegenschaft (RS0004268), Einwilligung nach dem Tod des Beklagten (RS0015095).
* **§ 445, OGH RS0011276** (`ECLI:AT:OGH0002:1975:RS0011276`, 5 Ob 158/75 u. a.; zuletzt 20. 10. 2026): Eine Hypothek gehe ohne bücherliche Übertragung gemäß §§ 1358 und 1422 ABGB auf den Zahler über, der die Forderung einlöst; »einer besonderen Traditionshandlung iS der §§ 445, 451 ABGB bedarf es in diesem Falle nicht«; der bücherlichen Eintragung komme nur deklarative Bedeutung zu. **RS0118537** (`ECLI:AT:OGH0002:2003:RS0118537`, 5 Ob 231/03m; 11. 11. 2003): Die Umwandlung einer Dienstbarkeit der Wohnung in ein Fruchtgenussrecht ziele auf die Änderung eines dinglichen Rechts, die »nach § 4 GBG iVm § 445 ABGB einer konstitutiven Eintragung bedarf«. **RS0003415** (`ECLI:AT:OGH0002:1991:RS0003415`, 3 Ob 92/90; 20. 10. 2026): Soll das Pfandrecht nur auf eine andere Forderung des bisherigen Gläubigers übertragen werden, sei »nach der überwiegenden Lehre eine Eintragung im Grundbuch nicht erforderlich«, es genüge zumindest für das Verteilungsverfahren die Vereinbarung zwischen Schuldner und Gläubiger. Nicht modelliert: Rechtssätze zum Verteilungsverfahren und zur Zession der Hypothekarforderung (RS0003367, RS0006670, RS0011275).
* **§§ 437, 446:** keine Rechtssätze gefunden.

## Spannungen

### § 433: Die Einlagezahl genügt als Angabe der Liegenschaft, obwohl § 433 die Angabe „mit ihren Bestandteilen“ verlangt
**Art:** Einschränkung

**Wortlaut:** § 433 „Die Urkunde muß die genaue Angabe der Personen, die das Eigentum übergeben und übernehmen; der Liegenschaft, die übergeben werden soll, mit ihren Bestandteilen; […]“ (`NOR12018160`).

**Rechtsprechung:** OGH RS0011237: »Angabe der Einlagezahl - und nicht auch der sämtlichen Bestandteile des Grundbuchskörper - reichen als Inhalt der Titelurkunde für den Eigentumserwerb aus.«

**Modell:** `liegenschaftsangabeGenuegt` hat zwei Lesarten (`Lesart`): `wortlaut` (nur die Angabe mit Bestandteilen genügt) und `rechtsprechung` (auch die bloße Einlagezahl). Sie gehen genau bei der Angabe `nurEinlagezahl` auseinander (`lesarten_liegenschaftsangabe_weichen_ab_gdw`, `beispiel_einlagezahl`). Wann die Angabe „ungenau“ ist, sagt keiner der beiden Texte; das Modell nimmt es als Tatsache (`Liegenschaftsangabe.ungenau`).

### § 436 mit § 433: Urteile brauchen den Rechtsgrund nicht anzuführen, obwohl § 436 für die Einverleibung auf § 433 verweist
**Art:** Einschränkung

**Wortlaut:** § 436 „Wenn das Eigentum unbeweglicher Sachen oder eines Bauwerkes zufolge rechtskräftigen Urteils, gerichtlicher Teilung oder Einantwortung einer Erbschaft übertragen werden soll, ist ebenfalls die Einverleibung (§§ 431 bis 433) oder die Hinterlegung der Urkunde (§§ 434, 435) erforderlich.“ (`NOR12018163`). § 433 verlangt „des Rechtsgrundes der Übergabe“.

**Rechtsprechung:** OGH RS0004558: »Urteile, die Grundlage einer Eigentumseinverleibung bilden sollen, brauchen den Rechtsgrund für die Eigentumsübertragung nicht anzuführen.«

**Modell:** `rechtsgrundErforderlich` hat zwei Lesarten (`Lesart`): `wortlaut` (der Rechtsgrund ist immer anzugeben) und `rechtsprechung` (nicht bei einem Urteil). Sie gehen genau bei einem Urteil auseinander (`lesarten_rechtsgrund_weichen_ab_gdw`, `beispiel_urteil`). Für gerichtliche Teilung und Einantwortung nennt RS0004558 keine Aussage; das Modell behandelt sie wie die Urkunde im Wortlaut.

### § 435: Die Belassungsabsicht wird nach dem äußeren Erscheinungsbild beurteilt, nicht nach der inneren Absicht des Erbauers
**Art:** Einschränkung

**Wortlaut:** § 435 „Dasselbe gilt auch für die Übertragung des Eigentums an Bauwerken, die auf fremdem Grund in der Absicht aufgeführt sind, daß sie nicht stets darauf bleiben sollen, soferne sie nicht Zugehör eines Baurechtes sind.“ (`NOR12018162`).

**Rechtsprechung:** OGH RS0009865: Es komme nicht auf die »(unkontrollierbare) innere Absicht« des Erbauers an, sondern auf deren äußeres Erscheinungsbild; RS0011252: »Das Fehlen der Belassungsabsicht muss äußerlich erkennbar sein.«

**Modell:** `superaedifikat435` hat zwei Lesarten (`Lesart`): `wortlaut` (die Absicht des Erbauers, innere Absicht) und `rechtsprechung` (das äußerlich erkennbare Fehlen der Belassungsabsicht). Beide Eingaben sind Wertungen. Beispiel: `beispiel_aeussere_absicht`, `lesarten_435_weichen_ab_gdw`. Die Beweislast regelt `unklarheit_zu_lasten`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 433 sagt „in dieser oder in einer besonderen Urkunde“ für die Einwilligungserklärung; das Modell führt die Erklärung als Tatsache (`einwilligungErklaert`) und unterscheidet nicht, in welcher Urkunde sie steht.
* § 433 verlangt „Ortes und der Zeit des Vertragsschlusses“; RS0117703 bezieht das bei zweiseitigen Geschäften auf die zeitlich letzte Unterschrift. Das Modell bestimmt diesen Zeitpunkt aus den Unterschriftszeiten (`spaetesteUnterschrift`).
* § 434 verweist auf eine „mit den Erfordernissen der §§ 432 und 433“ versehene Urkunde; das Modell führt die Form nach § 432 als Tatsache (`form432`), ohne sie zu prüfen. Welche Liegenschaften „in keinem Grundbuche eingetragen“ sind, nimmt das Modell als Tatsache (imGrundbuch).
* § 435 sagt „Dasselbe gilt“; RS0010907 nennt die Urkundenhinterlegung als den einzigen tauglichen Modus. RS0009950 sieht solche Bauwerke als bewegliche Sachen; ob damit § 426 anwendbar bleibt, sagt der Wortlaut nicht, das Modell folgt § 435 (Hinterlegung).
* § 436 nennt rechtskräftiges Urteil, gerichtliche Teilung und Einantwortung nebeneinander, ohne zu sagen, wessen Erwerb gemeint ist; das Modell unterscheidet den Modus nicht nach dem Grund (`titel_aendert_modus_nicht`).
* § 437 sagt „gemäß §§ 431 bis 435 übergeben“; das Modell führt den Vollzug als Tatsache (modusVollzogen).
* § 445 dehnt die Vorschriften auf die „übrigen, auf unbewegliche Sachen sich beziehenden, dinglichen Rechte“ aus. RS0011276 nimmt den Übergang einer Hypothek ohne Eintragung nach den §§ 1358 und 1422 aus, RS0003415 (nach der Lehre) die Übertragung des Pfandrechts auf eine neue Forderung desselben Gläubigers im Verteilungsverfahren. Beides sind gesetzlich oder vertraglich bestimmte Fälle außerhalb der Erwerbung durch Rechtsgeschäft; das Modell führt nur den Normalfall (`dinglichesRecht`).
* § 446 ist eine Verweisnorm auf die Anordnungen über Landtafeln und Grundbücher; das Modell stellt sie nicht dar.

## Befunde

* **Erfordernisse der Urkunde (`jedes_erfordernis_noetig`, `urkunde_genuegt_gdw`, `beispiel_urkunde`):** Fehlt eine Angabe nach § 433, ist die Urkunde mangelhaft; das gilt auch für die Hinterlegungsurkunde nach § 434.
* **Modus je Gegenstand (`im_grundbuch_einverleibung`, `ohne_grundbuch_hinterlegung`, `dingliches_recht_wie_liegenschaft`, `bauwerk_modus_gdw`):** Grundbuchsliegenschaften brauchen die Einverleibung, nicht eingetragene die Hinterlegung der Urkunde; ein Bauwerk auf fremdem Grund braucht die Hinterlegung, wenn es nicht stets bleiben soll und nicht zu einem Baurecht gehört.
* **Zeitpunkt des Vertragsschlusses (`jede_unterschrift_hoechstens_spaeteste`, `spaeteste_ist_unterschrift`):** Als Zeitpunkt zählt die zeitlich letzte Unterschrift (RS0117703).
* **Urteil, Teilung, Einantwortung (`titel_aendert_modus_nicht`):** Der Modus hängt nicht vom Titel ab.
* **Vermächtnis (`vermaechtnis_ohne_modus_kein_eigentum`):** Der Vermächtnisnehmer erwirbt Eigentum an unbeweglichen Sachen und Bauwerken erst mit dem Modus.
* **Lesarten:** `lesarten_liegenschaftsangabe_weichen_ab_gdw`, `lesarten_rechtsgrund_weichen_ab_gdw`, `lesarten_435_weichen_ab_gdw`.

**Annahmen:** Tatsachen (Angaben der Urkunde, Eintragung im Grundbuch, Zugehör zu einem Baurecht, Vollzug des Modus) sind Pflichtfelder ohne Voreinstellung. Wertungen (Absicht des Erbauers, äußeres Erscheinungsbild) sind `Wertung`. Ein „Mangel“ ist die Abweichung von den Angaben der §§ 432, 433; ob der Grundbuchsrichter ihn beachtet, regelt das Grundbuchsgesetz (`GBG.Eintragung`).

## Nicht modelliert

Die Prüfung der Urkunde im Grundbuchsverfahren (GBG), die Aufsandungserklärung im Einzelnen, Vollmacht und Beglaubigung, Bedingungen der Einwilligung (RS0015082), die Folgen von Schreibfehlern (RS0107470), die Klage auf Einwilligung (RS0011230), die Ersitzung bei Bauwerken, die Umwandlung dinglicher Rechte (RS0118537), der gesetzliche Übergang von Hypotheken (RS0011276), die Verweisnorm § 446, die Einantwortung im Verlassenschaftsverfahren und der Erwerb vom Nichtberechtigten bei Superädifikaten (RS0010907).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 433 bis 437, 445, 446 ABGB, OGH RS0011237, RS0004558, RS0009865, RS0011252 | `urkunde_genuegt_gdw`, `jedes_erfordernis_noetig`, `lesarten_435_weichen_ab_gdw`, `bauwerk_modus_gdw`, `lesarten_liegenschaftsangabe_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.EinverleibungUrkunde

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Lesarten zu §§ 433, 435, 436 (siehe Spannungen im Dateikopf). -/
inductive Lesart where
  /-- Der Gesetzestext allein. -/
  | wortlaut
  /-- Die Rechtsprechung (RS0011237, RS0004558, RS0009865, RS0011252). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-! ## § 433: Die Urkunde -/

/-- Wie die Liegenschaft in der Urkunde bezeichnet ist (§ 433: „mit ihren Bestandteilen“). -/
inductive Liegenschaftsangabe where
  /-- Angabe mit allen Bestandteilen. -/
  | mitBestandteilen
  /-- Bloße Angabe der Einlagezahl (RS0011237). -/
  | nurEinlagezahl
  /-- Weder noch: Die Liegenschaft ist nicht genau bezeichnet. -/
  | ungenau
  deriving DecidableEq, Repr

/-- § 433 mit RS0011237: Genügt die Angabe der Liegenschaft? Im Wortlaut nur mit Bestandteilen, nach der Rechtsprechung auch die Einlagezahl. -/
def liegenschaftsangabeGenuegt (l : Lesart) : Liegenschaftsangabe → Bool
  | .mitBestandteilen => true
  | .nurEinlagezahl =>
    match l with
    | .wortlaut => false
    | .rechtsprechung => true
  | .ungenau => false

/-- **Befund (Spannung zu § 433, RS0011237):** Die Lesarten weichen genau bei der bloßen Einlagezahl ab. -/
theorem lesarten_liegenschaftsangabe_weichen_ab_gdw (a : Liegenschaftsangabe) :
    liegenschaftsangabeGenuegt .wortlaut a ≠ liegenschaftsangabeGenuegt .rechtsprechung a ↔ a = .nurEinlagezahl := by
  cases a <;> simp [liegenschaftsangabeGenuegt]

/-- Nicht-Leerheit: Mit Bestandteilen genügt immer, die Einlagezahl nur nach der Rechtsprechung, eine ungenaue Angabe nie. -/
theorem beispiel_einlagezahl :
    liegenschaftsangabeGenuegt .wortlaut .mitBestandteilen = true ∧ liegenschaftsangabeGenuegt .wortlaut .nurEinlagezahl = false ∧
    liegenschaftsangabeGenuegt .rechtsprechung .nurEinlagezahl = true ∧ liegenschaftsangabeGenuegt .rechtsprechung .ungenau = false := by
  decide

/-- § 433 „des Rechtsgrundes der Übergabe“ mit § 436 und RS0004558: Muss die Urkunde den Rechtsgrund angeben? Im Wortlaut immer, nach der Rechtsprechung nicht bei einem Urteil. -/
def rechtsgrundErforderlich (l : Lesart) (urteil : Bool) : Bool :=
  match l with
  | .wortlaut => true
  | .rechtsprechung => !urteil

/-- **Befund (Spannung zu §§ 433, 436, RS0004558):** Die Lesarten weichen genau bei einem Urteil ab. -/
theorem lesarten_rechtsgrund_weichen_ab_gdw (urteil : Bool) :
    rechtsgrundErforderlich .wortlaut urteil ≠ rechtsgrundErforderlich .rechtsprechung urteil ↔ urteil = true := by
  cases urteil <;> simp [rechtsgrundErforderlich]

/-- Nicht-Leerheit: Beim Vertrag ist der Rechtsgrund in beiden Lesarten anzugeben, beim Urteil nur im Wortlaut. -/
theorem beispiel_urteil :
    rechtsgrundErforderlich .rechtsprechung false = true ∧ rechtsgrundErforderlich .wortlaut true = true ∧
    rechtsgrundErforderlich .rechtsprechung true = false := by
  decide

/-- Die Angaben der Urkunde zu §§ 432 bis 434. -/
structure Urkunde where
  /-- § 432: Die Urkunde hat die vorgeschriebene Form (beglaubigt oder öffentlich), nicht geprüft. -/
  form432 : Bool
  /-- § 433: Die Personen, die das Eigentum übergeben und übernehmen, sind genau angegeben. -/
  personenAngegeben : Bool
  /-- § 433: Wie die Liegenschaft angegeben ist. -/
  liegenschaft : Liegenschaftsangabe
  /-- § 433: Der Rechtsgrund der Übergabe ist angegeben. -/
  rechtsgrundAngegeben : Bool
  /-- § 433: Ort und Zeit des Vertragsschlusses sind angegeben. -/
  ortUndZeitAngegeben : Bool
  /-- § 433: Die ausdrückliche Einwilligung in die Einverleibung (nach § 434: in die Hinterlegung der Urkunde) ist erklärt. -/
  einwilligungErklaert : Bool
  /-- Die Urkunde ist ein Urteil (RS0004558). -/
  istUrteil : Bool
  deriving DecidableEq, Repr

/-- Mängel der Urkunde. -/
inductive Mangel where
  | form
  | personen
  | liegenschaft
  | rechtsgrund
  | ortUndZeit
  | einwilligung
  deriving DecidableEq, Repr

/-- Die Mängel der Urkunde nach § 433 (und § 434: Erfordernisse der §§ 432 und 433). -/
def maengel (l : Lesart) (u : Urkunde) : List Mangel :=
  (if u.form432 then [] else [Mangel.form]) ++
  (if u.personenAngegeben then [] else [Mangel.personen]) ++
  (if liegenschaftsangabeGenuegt l u.liegenschaft then [] else [Mangel.liegenschaft]) ++
  (if u.rechtsgrundAngegeben || !rechtsgrundErforderlich l u.istUrteil then [] else [Mangel.rechtsgrund]) ++
  (if u.ortUndZeitAngegeben then [] else [Mangel.ortUndZeit]) ++
  (if u.einwilligungErklaert then [] else [Mangel.einwilligung])

/-- Genügt die Urkunde den Erfordernissen der §§ 432 und 433? -/
def urkundeGenuegt (l : Lesart) (u : Urkunde) : Bool := (maengel l u).isEmpty

/-- **Befund (§ 433):** Die Urkunde genügt genau dann, wenn alle Angaben vorliegen (der Rechtsgrund nur, soweit er erforderlich ist). -/
theorem urkunde_genuegt_gdw (l : Lesart) (u : Urkunde) :
    urkundeGenuegt l u = true ↔
      (u.form432 = true ∧ u.personenAngegeben = true ∧ liegenschaftsangabeGenuegt l u.liegenschaft = true ∧
        (u.rechtsgrundAngegeben = true ∨ rechtsgrundErforderlich l u.istUrteil = false) ∧
        u.ortUndZeitAngegeben = true ∧ u.einwilligungErklaert = true) := by
  cases u with
  | mk f p li r o e ur =>
    cases f <;> cases p <;> cases r <;> cases o <;> cases e <;> cases ur <;> cases l <;> cases li <;>
      simp [urkundeGenuegt, maengel, liegenschaftsangabeGenuegt, rechtsgrundErforderlich]

/-- **Befund (§ 433 Satz 1 und 2):** Fehlt die Einwilligung des Übergebers, die Angabe der Personen oder von Ort und Zeit, genügt die Urkunde in keiner Lesart. -/
theorem jedes_erfordernis_noetig (l : Lesart) (u : Urkunde) :
    (u.einwilligungErklaert = false → urkundeGenuegt l u = false) ∧
    (u.personenAngegeben = false → urkundeGenuegt l u = false) ∧
    (u.ortUndZeitAngegeben = false → urkundeGenuegt l u = false) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro h <;> cases u <;> simp_all [urkundeGenuegt, maengel]

/-- Eine vollständige Urkunde für einen Kaufvertrag, Muster für Beispiele. -/
def musterUrkunde : Urkunde :=
  { form432 := true, personenAngegeben := true, liegenschaft := .mitBestandteilen, rechtsgrundAngegeben := true,
    ortUndZeitAngegeben := true, einwilligungErklaert := true, istUrteil := false }

/-- Nicht-Leerheit: Die Musterurkunde genügt; jede einzelne Auslassung macht sie mangelhaft; ein Urteil ohne Rechtsgrund genügt nur nach der Rechtsprechung; eine Urkunde mit bloßer Einlagezahl nur nach der Rechtsprechung. -/
theorem beispiel_urkunde :
    urkundeGenuegt .wortlaut musterUrkunde = true ∧
    urkundeGenuegt .wortlaut { musterUrkunde with form432 := false } = false ∧
    urkundeGenuegt .wortlaut { musterUrkunde with personenAngegeben := false } = false ∧
    urkundeGenuegt .wortlaut { musterUrkunde with liegenschaft := .ungenau } = false ∧
    urkundeGenuegt .wortlaut { musterUrkunde with rechtsgrundAngegeben := false } = false ∧
    urkundeGenuegt .wortlaut { musterUrkunde with ortUndZeitAngegeben := false } = false ∧
    urkundeGenuegt .wortlaut { musterUrkunde with einwilligungErklaert := false } = false ∧
    urkundeGenuegt .wortlaut { musterUrkunde with rechtsgrundAngegeben := false, istUrteil := true } = false ∧
    urkundeGenuegt .rechtsprechung { musterUrkunde with rechtsgrundAngegeben := false, istUrteil := true } = true ∧
    urkundeGenuegt .wortlaut { musterUrkunde with liegenschaft := .nurEinlagezahl } = false ∧
    urkundeGenuegt .rechtsprechung { musterUrkunde with liegenschaft := .nurEinlagezahl } = true := by
  decide

/-- Die späteste Unterschrift (als Zeitpunkt); `none` bei einer leeren Liste. RS0117703: Bei zweiseitigen Rechtsgeschäften zählt für Ort und Zeit des Vertragsschlusses die zeitlich letzte Unterschrift. -/
def spaetesteUnterschrift : List Nat → Option Nat
  | [] => none
  | t :: ts =>
    match spaetesteUnterschrift ts with
    | none => some t
    | some m => some (max t m)

/-- **Befund (RS0117703):** Keine Unterschrift liegt nach der spätesten. -/
theorem jede_unterschrift_hoechstens_spaeteste (ts : List Nat) (t : Nat) (h : t ∈ ts) :
    ∃ m, spaetesteUnterschrift ts = some m ∧ t ≤ m := by
  induction ts with
  | nil => cases h
  | cons a as ih =>
    cases h with
    | head =>
      cases hs : spaetesteUnterschrift as with
      | none => exact ⟨t, by simp [spaetesteUnterschrift, hs], Nat.le_refl _⟩
      | some m => exact ⟨max t m, by simp [spaetesteUnterschrift, hs], Nat.le_max_left _ _⟩
    | tail _ h' =>
      obtain ⟨m, hm, hle⟩ := ih h'
      exact ⟨max a m, by simp [spaetesteUnterschrift, hm], Nat.le_trans hle (Nat.le_max_right _ _)⟩

/-- **Befund (RS0117703):** Die späteste Unterschrift ist eine der Unterschriften. -/
theorem spaeteste_ist_unterschrift (ts : List Nat) (m : Nat) (h : spaetesteUnterschrift ts = some m) : m ∈ ts := by
  induction ts generalizing m with
  | nil => simp [spaetesteUnterschrift] at h
  | cons a as ih =>
    cases hs : spaetesteUnterschrift as with
    | none => simp [spaetesteUnterschrift, hs] at h; simp [h]
    | some k =>
      simp only [spaetesteUnterschrift, hs, Option.some.injEq] at h
      have hk := ih k hs
      rcases Nat.le_total a k with hle | hle
      · rw [Nat.max_eq_right hle] at h; subst h; exact List.mem_cons_of_mem _ hk
      · rw [Nat.max_eq_left hle] at h; subst h; exact List.mem_cons_self

/-- Nicht-Leerheit: Unterschriften an den Tagen 5, 9 und 7 ergeben den Tag 9; keine Unterschrift ergibt `none`. -/
theorem beispiel_unterschriften : spaetesteUnterschrift [5, 9, 7] = some 9 ∧ spaetesteUnterschrift [] = none := by decide

/-! ## §§ 434, 435, 445: Welcher Modus für welchen Gegenstand -/

/-- Der Gegenstand des Erwerbs. -/
inductive Gegenstand where
  /-- Eine Liegenschaft (§§ 431, 434); `imGrundbuch`: in einem Grundbuch eingetragen. -/
  | liegenschaft (imGrundbuch : Bool)
  /-- Ein sonstiges dingliches Recht an einer unbeweglichen Sache (§ 445). -/
  | dinglichesRecht (imGrundbuch : Bool)
  /-- Ein Bauwerk auf fremdem Grund (§ 435): `innereAbsicht` und `aeussererEindruck`: Wertungen, ob das Bauwerk nicht stets bleiben soll (nach der Absicht des Erbauers bzw. nach dem äußeren Erscheinungsbild); `zugehoerBaurecht`: das Bauwerk ist Zugehör eines Baurechts. -/
  | bauwerkAufFremdemGrund (innereAbsicht aeussererEindruck : Wertung) (zugehoerBaurecht : Bool)
  deriving DecidableEq, Repr

/-- Die für die Übertragung erforderliche Erwerbungsart. -/
inductive Erwerbsmodus where
  /-- Einverleibung in das öffentliche Buch (§§ 431, 433). -/
  | einverleibung
  /-- Hinterlegung der Urkunde bei Gericht (§§ 434, 435). -/
  | urkundenhinterlegung
  /-- Das Bauwerk folgt der Liegenschaft oder dem Baurecht, auf dem es steht (RS0009946); kein eigener Modus nach § 435. -/
  | folgtLiegenschaftOderBaurecht
  /-- Noch nicht entschieden, ob das Bauwerk nach § 435 zu behandeln ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 435: Ist das Bauwerk auf fremdem Grund ein Bauwerk, das nicht stets bleiben soll und nicht Zugehör eines Baurechts ist? Im Wortlaut zählt die innere Absicht, nach der Rechtsprechung das äußere Erscheinungsbild. -/
def superaedifikat435 (l : Lesart) (innereAbsicht aeussererEindruck : Wertung) (zugehoerBaurecht : Bool) : Wertung :=
  und (ofBool !zugehoerBaurecht)
    (match l with
     | .wortlaut => innereAbsicht
     | .rechtsprechung => aeussererEindruck)

/-- **Befund (Spannung zu § 435, RS0009865):** Die Lesarten weichen ab, wenn innere Absicht und äußerer Eindruck verschieden ausfallen. Beispiel: Der Erbauer wollte das Haus nicht stets belassen, nach außen sieht es aber auf Dauer errichtet aus. -/
theorem beispiel_aeussere_absicht :
    superaedifikat435 .wortlaut ja nein false = ja ∧ superaedifikat435 .rechtsprechung ja nein false = nein := ⟨rfl, rfl⟩

/-- **Befund (Spannung zu § 435):** Die Lesarten weichen bei Wertungen genau dann ab, wenn Absicht und Eindruck verschieden sind und kein Baurecht vorliegt. -/
theorem lesarten_435_weichen_ab_gdw (i a : Wertung) (z : Bool) :
    superaedifikat435 .wortlaut i a z ≠ superaedifikat435 .rechtsprechung i a z ↔ (z = false ∧ i ≠ a) := by
  cases i <;> cases a <;> cases z <;> simp [superaedifikat435, Wertung.und, ofBool]

/-- **Befund (§ 435 „soferne sie nicht Zugehör eines Baurechtes sind“):** Gehört das Bauwerk zu einem Baurecht, ist es kein Fall des § 435, welche Absicht der Erbauer auch hatte. -/
theorem baurecht_schliesst_aus (l : Lesart) (i a : Wertung) : superaedifikat435 l i a true = nein := by
  cases l <;> cases i <;> cases a <;> rfl

/-- Gilt das Bauwerk als nach § 435 festgestellt? Eine bloße Unklarheit genügt nicht (RS0009887, RS0011246: Wer sich auf die Ausnahme beruft, trägt die Beweislast). -/
def superaedifikatFestgestellt (w : Wertung) : Bool := w == ja

/-- **Befund (RS0009887, RS0011246):** Bleibt offen, ob die Ausnahme vorliegt, ist sie nicht festgestellt; unklar zu Lasten dessen, der sich darauf beruft. -/
theorem unklarheit_zu_lasten :
    superaedifikatFestgestellt offen = false ∧ superaedifikatFestgestellt nein = false ∧ superaedifikatFestgestellt ja = true := ⟨rfl, rfl, rfl⟩

/-- §§ 431, 434, 435, 445: Die erforderliche Erwerbungsart für den Gegenstand. -/
def erwerbsmodus (l : Lesart) : Gegenstand → Erwerbsmodus
  | .liegenschaft true => .einverleibung
  | .liegenschaft false => .urkundenhinterlegung
  | .dinglichesRecht true => .einverleibung
  | .dinglichesRecht false => .urkundenhinterlegung
  | .bauwerkAufFremdemGrund i a z =>
    match superaedifikat435 l i a z with
    | .ja => .urkundenhinterlegung
    | .nein => .folgtLiegenschaftOderBaurecht
    | .offen => .offen

/-- **Befund (§ 431, § 433):** Eine Liegenschaft im Grundbuch wird durch Einverleibung übertragen. -/
theorem im_grundbuch_einverleibung (l : Lesart) : erwerbsmodus l (.liegenschaft true) = .einverleibung := rfl

/-- **Befund (§ 434):** Eine Liegenschaft, die in keinem Grundbuch eingetragen ist, wird durch Hinterlegung der Urkunde übertragen. -/
theorem ohne_grundbuch_hinterlegung (l : Lesart) : erwerbsmodus l (.liegenschaft false) = .urkundenhinterlegung := rfl

/-- **Befund (§ 445):** Sonstige dingliche Rechte an unbeweglichen Sachen folgen denselben Regeln wie die Liegenschaft. -/
theorem dingliches_recht_wie_liegenschaft (l : Lesart) (b : Bool) :
    erwerbsmodus l (.dinglichesRecht b) = erwerbsmodus l (.liegenschaft b) := by
  cases b <;> rfl

/-- **Befund (§ 435):** Ein Bauwerk auf fremdem Grund braucht nur dann die Hinterlegung der Urkunde, wenn es nicht stets bleiben soll und nicht zu einem Baurecht gehört; steht das fest, folgt es sonst der Liegenschaft oder dem Baurecht. -/
theorem bauwerk_modus_gdw (l : Lesart) (i a : Wertung) (z : Bool) :
    erwerbsmodus l (.bauwerkAufFremdemGrund i a z) = .urkundenhinterlegung ↔ superaedifikat435 l i a z = ja := by
  cases l <;> cases i <;> cases a <;> cases z <;> simp [erwerbsmodus, superaedifikat435, Wertung.und, ofBool]

/-- Nicht-Leerheit: Ein Gartenhaus auf Pachtgrund, das nicht bleiben soll (Hinterlegung); ein Haus, das bleiben soll (folgt dem Grund); ein Bauwerk mit offener Absicht (offen); ein Baurechtshaus (folgt dem Baurecht). -/
theorem beispiel_modus :
    erwerbsmodus .wortlaut (.bauwerkAufFremdemGrund ja ja false) = .urkundenhinterlegung ∧
    erwerbsmodus .wortlaut (.bauwerkAufFremdemGrund nein nein false) = .folgtLiegenschaftOderBaurecht ∧
    erwerbsmodus .wortlaut (.bauwerkAufFremdemGrund offen offen false) = .offen ∧
    erwerbsmodus .wortlaut (.bauwerkAufFremdemGrund ja ja true) = .folgtLiegenschaftOderBaurecht ∧
    erwerbsmodus .rechtsprechung (.bauwerkAufFremdemGrund ja nein false) = .folgtLiegenschaftOderBaurecht := by
  decide

/-! ## § 436: Urteil, Teilung, Einantwortung, § 437: Vermächtnis -/

/-- Die Gründe der Übertragung nach § 436. -/
inductive Uebertragungsgrund where
  /-- Rechtsgeschäft unter Lebenden (§§ 431 bis 435). -/
  | vertrag
  /-- Rechtskräftiges Urteil. -/
  | urteil
  /-- Gerichtliche Teilung. -/
  | teilung
  /-- Einantwortung einer Erbschaft. -/
  | einantwortung
  deriving DecidableEq, Repr

/-- § 436: Die Erwerbungsart bei Übertragung zufolge Urteil, Teilung oder Einantwortung ist dieselbe wie sonst. -/
def erwerbsmodus436 (l : Lesart) (grund : Uebertragungsgrund) (g : Gegenstand) : Erwerbsmodus :=
  match grund with
  | .vertrag => erwerbsmodus l g
  | .urteil => erwerbsmodus l g
  | .teilung => erwerbsmodus l g
  | .einantwortung => erwerbsmodus l g

/-- **Befund (§ 436 „ebenfalls“):** Der Grund der Übertragung ändert die erforderliche Erwerbungsart nicht. -/
theorem titel_aendert_modus_nicht (l : Lesart) (g g' : Uebertragungsgrund) (x : Gegenstand) :
    erwerbsmodus436 l g x = erwerbsmodus436 l g' x := by
  cases g <;> cases g' <;> rfl

/-- § 437: Ist der Vermächtnisnehmer Eigentümer des vermachten unbeweglichen Gutes oder Bauwerkes? Erst, wenn die Sache ihm gemäß §§ 431 bis 435 übergeben ist (`modusVollzogen`). Folgt das Bauwerk der Liegenschaft oder ist das noch offen, trifft § 437 keine Aussage (`offen`). -/
def vermaechtnisnehmerEigentuemer (m : Erwerbsmodus) (modusVollzogen : Bool) : Wertung :=
  match m with
  | .einverleibung => ofBool modusVollzogen
  | .urkundenhinterlegung => ofBool modusVollzogen
  | .folgtLiegenschaftOderBaurecht => offen
  | .offen => offen

/-- **Befund (§ 437):** Ohne Vollzug der Einverleibung oder Hinterlegung wird der Vermächtnisnehmer nicht Eigentümer; mit Vollzug schon. -/
theorem vermaechtnis_ohne_modus_kein_eigentum (m : Erwerbsmodus) (hm : m = .einverleibung ∨ m = .urkundenhinterlegung) :
    vermaechtnisnehmerEigentuemer m false = nein ∧ vermaechtnisnehmerEigentuemer m true = ja := by
  rcases hm with h | h <;> subst h <;> exact ⟨rfl, rfl⟩

/-- Nicht-Leerheit: Vermächtnis einer Liegenschaft im Grundbuch ohne und mit Einverleibung. -/
theorem beispiel_vermaechtnis :
    vermaechtnisnehmerEigentuemer (erwerbsmodus .wortlaut (.liegenschaft true)) false = nein ∧
    vermaechtnisnehmerEigentuemer (erwerbsmodus .wortlaut (.liegenschaft true)) true = ja ∧
    vermaechtnisnehmerEigentuemer .folgtLiegenschaftOderBaurecht true = offen := ⟨rfl, rfl, rfl⟩

end AustrianLawLean.ABGB.EinverleibungUrkunde
