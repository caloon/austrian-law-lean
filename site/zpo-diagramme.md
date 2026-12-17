# Zivilprozess (ZPO)

[← Alle Diagramme](diagramme.md)

Diese Seite zeigt die formalisierte Zivilprozessordnung (`AustrianLawLean/ZPO/`, §§ 1 bis 316) in Bildern: den Gang eines Verfahrens erster Instanz mit seinen Fristen,
das Mahnverfahren als Entscheidungsbaum, die Rechtsmittelgrenzen, die Wiedereinsetzung in den vorigen Stand und die Verweise zwischen den Modulen. **Jeder Knoten ist ein Link**:
ein Klick führt zur Lean-Deklaration in der [API-Dokumentation](docs/AustrianLawLean.html), die den Schritt rechnet, und in der Liste unter dem Bild (zum Aufklappen)
zusätzlich zum Gesetzestext im [RIS](https://www.ris.bka.gv.at/). Wie die Links entstehen, steht am Ende der Seite.

Wie alles hier ist es **keine Rechtsauskunft** (siehe [Haftungsausschluss](index.html#haftungsausschluss)). Die Diagramme zeigen, was das Modell rechnet, nicht, wie ein Gericht
entscheiden würde. Sie sind aus den Lean-Funktionen erzeugt, die der Prüfung der Voraussetzungen dienen (`Grundlagen/Diagramm.lean`), nicht von Hand gezeichnet; der Wortlaut der Normen steht in den
Dateiköpfen der Module (Fassung des RIS, geltende Fassung im Dezember 2026, CC BY 4.0).

So sind die Bilder zu lesen:

* Ein **Pfeil** ist ein Übergang; steht an ihm ‚ja‘ oder ‚nein‘, beantwortet er die Frage im Knoten davor. Ein **gestrichelter** Pfeil ist eine **Frist**; an ihm stehen die Länge und die Norm.
* Die **Farbe** der Endknoten: <span class="farbe besteht"></span> grün: die Rechtsfolge tritt ein (besteht); <span class="farbe ausgeschlossen"></span> rot: die Norm schließt aus;
  <span class="farbe offen"></span> gelb: **offen**, das Modell entscheidet nicht (eine Wertung fehlt); <span class="farbe ungeregelt"></span> grau: nicht geregelt, vom Modell nicht abgebildet oder das
  Ende des gezeichneten Ablaufs (im Ablaufbild ‚Berufung‘, deren Prüfung das Berufungsbild zeigt); <span class="farbe start"></span> blau: Anfang.
* Das Modell ist **dreiwertig** (`ja`, `nein`, `offen`): Was nicht aus dem Gesetz folgt, steht als offen da und wird nicht erraten.
* Die **Entscheidungsbäume** (Mahnverfahren, Berufung, Revision, Wiedereinsetzung) zeigen die Entscheidungsstruktur der Funktionen, nicht einen einzelnen Fall. Bewiesen ist dort für jeden Fall: Der Weg, den die
  Funktion nimmt, folgt den Kanten des Bildes, endet im passenden Endknoten, und die ‚ja‘, ‚nein‘ und ‚offen‘ an den durchlaufenen Kanten sind die Antworten auf die Prüfungen der Funktion. Die **Fragetexte** in den Knoten
  sind von Hand geschrieben und über den Link der Prüfung zugeordnet; dass sie die Prüfung richtig wiedergeben, ist nicht bewiesen. Das **Ablaufbild** ist nur an einer Stelle an eine Funktion gebunden (die Verzweigung
  nach der Klage), dazu seine Fristen und zwei Bedingungen; der übrige Hauptweg ist von Hand gesetzt (siehe ‚Was bewiesen ist‘).

## Gang eines Verfahrens erster Instanz

Die Klage (§§ 226, 227, `NOR12020360`) führt in einer Verzweigung entweder zum **bedingten Zahlungsbefehl** (Mahnverfahren, § 244), zum Zahlungsauftrag (§§ 555 ff, hier nicht modelliert)
oder zum **Auftrag zur Klagebeantwortung** (§ 230 Abs 1, `NOR40030213`). Ist die Klage zurückzuweisen (§ 244 Abs 2 Z 1), ergeht der Auftrag nicht ohne Weiteres: Nach § 230 Abs 2 holt der Vorsitzende
die Entscheidung des Senates über Auftrag, Verbesserung oder Zurückweisung ein; das Bild endet dort in einem grauen Knoten (nicht modelliert). Nach der Klagebeantwortung oder dem Einspruch gegen den Zahlungsbefehl ist die **vorbereitende Tagsatzung** anzuberaumen (§ 257, `NOR40030237`);
am Ende des Verfahrens erster Instanz steht das Urteil, gegen das die Berufung (§ 464, `NOR12039811`) mit ihrer Frist offen steht. Die Wertung der Verzweigung nach der Klage ist die Funktion `AustrianLawLean.ZPO.Verfahrensgang.mahnverfahren`.

> **§ 230 Abs 1 ZPO:** „Ist kein Zahlungsbefehl zu erlassen, so hat der Vorsitzende des Senates, welchem die Rechtssache zugewiesen ist, dem Beklagten die Beantwortung der Klage mit Beschluss aufzutragen. Die Frist für die Beantwortung der Klage beträgt vier Wochen.“

Die sechs gestrichelten Kanten sind Fristen: die vier Wochen der Klagebeantwortung (§ 230 Abs 1 Satz 2), die vier Wochen des Einspruchs (§ 248 Abs 2) mit dem Ablauf ohne Einspruch (Rechtskraft des Zahlungsbefehls), die drei Wochen zwischen Zustellung der Ladung
und vorbereitender Tagsatzung (§ 257 Abs 1 Satz 2, zweimal, je nach Weg; die Zählweise ist eine Lesart des Modells) und die vier Wochen der Berufung (§ 464 Abs 1). Ihre Tage stehen **nicht** im Bild als Text, sondern kommen aus den Konstanten der Module
(`AustrianLawLean.ZPO.DiagrammAblauf.beantwortungsfrist_diagramm` und drei weitere Sätze im selben Modul beweisen, dass das Diagramm die Zahl nennt, mit der das Modell rechnet).
Die Knoten ‚Zahlungsbefehl zu erlassen?‘ und ‚Berufung‘ führen zu den beiden folgenden Abschnitten.

**Was in diesem Bild bewiesen ist und was nicht:** Die Verzweigung nach der Klage (Klage, Prüfung, Zahlungsbefehl, Zahlungsauftrag, Zurückweisung oder Auftrag) ist die Funktion `mahnverfahren`; die Kanten nach der Tagsatzung
(Beweisaufnahme, Schluss, Urteil, Berufung) und der Weg ohne Einspruch bis zur Rechtskraft sind der **Hauptweg von Hand**, nicht aus einer Funktion abgeleitet. Gebunden sind dort die Tage der Fristen, die Bedingung der Tagsatzung
(Beantwortung oder Einspruch) und die des Schlusses der Verhandlung (zwei Wertungen); ‚Zahlungsbefehl rechtskräftig‘ und ‚Berufung‘ erreicht kein bewiesener Weg.

<!-- SVG:zpo-ablauf|Diagramm des Gangs eines Verfahrens erster Instanz: Klage, Verzweigung nach § 244 in bedingten Zahlungsbefehl, Zahlungsauftrag, Zurückweisung oder Auftrag zur Klagebeantwortung, Einspruch, vorbereitende Tagsatzung, Schluss der Verhandlung und Urteil, Berufung; sechs gestrichelte Fristkanten -->

## Mahnverfahren

Die Verzweigung der Klage ist ein Entscheidungsbaum über die Hindernisse des § 244 ZPO (`NOR40106062`, Fassung vom 4. Dezember 2026):

> **§ 244 Abs 1 ZPO:** „In Rechtsstreitigkeiten über Klagen, mit denen ausschließlich die Zahlung eines 75 000 Euro nicht übersteigenden Geldbetrags begehrt wird, hat das Gericht ohne vorhergehende mündliche Verhandlung und ohne Vernehmung des Beklagten einen durch die Unterlassung des Einspruchs bedingten Zahlungsbefehl zu erlassen, sofern nicht ein Zahlungsauftrag zu erlassen ist (§§ 555 bis 559).“
>
> **§ 244 Abs 2 ZPO** (Auszug): „Ein Zahlungsbefehl darf nicht erlassen werden, wenn 1. die Klage zurückzuweisen ist; 2. die Forderung nach den Angaben in der Klage oder offenkundig (§ 269) nicht klagbar, noch nicht fällig, von einer Gegenleistung abhängig oder der Beklagte unbekannten Aufenthalts ist; 3. der Beklagte seinen Wohnsitz, gewöhnlichen Aufenthalt oder Sitz im Ausland hat; 4. die Klage unschlüssig ist.“

Jedes Hindernis ist ein Knoten; wer eines erfüllt, landet in einem Endknoten ‚kein Zahlungsbefehl: …‘. Die Hindernisse des **Abs 2** (Zurückweisung, Forderung nicht zahlbar, Ausland, unschlüssig) sind **rot**: Das Gesetz sagt
dort ausdrücklich, dass ein Zahlungsbefehl nicht erlassen werden darf. ‚Nicht nur Zahlung‘ und ‚über der Grenze‘ sind **grau**: Abs 1 sieht den Zahlungsbefehl nur unter diesen Bedingungen vor und regelt für andere Klagen nichts.
Nach dem Endknoten bekommt der Beklagte den Auftrag zur Klagebeantwortung (§ 230 Abs 1), bei einer Klage, die zurückzuweisen ist, entscheidet der Senat (§ 230 Abs 2, im Ablaufbild grau). Der Zahlungsauftrag (§§ 555 bis 559) ist grau,
weil das Modell ihn nicht abbildet. Das Diagramm ist aus der Funktion `AustrianLawLean.ZPO.Verfahrensgang.mahnverfahren` abgeleitet; ‚ja‘ heißt dort immer ‚das Hindernis liegt vor‘ (`AustrianLawLean.ZPO.DiagrammVerfahrensgang.mahnWeg_antworten`).

<!-- SVG:zpo-mahnverfahren|Entscheidungsbaum des Mahnverfahrens nach § 244 ZPO: nicht nur Zahlung, Geldbetrag über 75 000 Euro, Zahlungsauftrag, Klage zurückzuweisen, Forderung nicht zahlbar, Ausland, Klage unschlüssig; Ergebnisse: bedingter Zahlungsbefehl oder kein Zahlungsbefehl aus je einem der Gründe -->

## Rechtsmittel

Welches Rechtsmittel gegen das Urteil erster Instanz offen steht, hängt vom Streitwert ab. Das Modell bildet zwei Grenzen ab, die Berufungsgründe bei kleinen Streitigkeiten (§ 501) und die Unzulässigkeit der Revision (§ 502 Abs 2 und 3).

### Berufung

> **§ 464 Abs 1 ZPO:** „Die Berufungsfrist beträgt vier Wochen, sie kann nicht verlängert werden.“
>
> **§ 501 Abs 1 ZPO** (Fassung bis 31. Dezember 2026, `NOR40106070`): „Hat das Erstgericht über einen Streitgegenstand entschieden, der an Geld oder Geldeswert 2 700 Euro nicht übersteigt, so kann das Urteil nur wegen Nichtigkeit und wegen einer ihm zugrunde liegenden unrichtigen rechtlichen Beurteilung der Sache angefochten werden; der § 473a ist nicht anzuwenden.“

Ab 1. Jänner 2027 gilt für Entscheidungen, deren Datum nach dem 31. Dezember 2026 liegt, die Grenze von 3 500 Euro (§ 501 Abs 1 in der Fassung `NOR40279836`, Übergangsbestimmung § 636 Abs 7);
das Modell rechnet je nach Datum der Entscheidung mit der einen oder der anderen Grenze, im Bild steht die Grenze für beide Zeiträume. Die Streitigkeiten nach § 502 Abs 4 und 5 sind von der Grenze ausgenommen (§ 501 Abs 2).

<!-- SVG:zpo-berufung|Entscheidungsbaum der zulässigen Berufungsgründe nach § 501 ZPO: Urteil erster Instanz, Berufungsgrund, Streitigkeit nach § 502 Abs 4 und 5, Streitgegenstand über der Grenze; Ergebnisse: Berufungsgrund zulässig oder nicht zulässig; gestrichelte Berufungsfrist von 28 Tagen -->

### Revision

> **§ 502 Abs 2 ZPO:** „Die Revision ist jedoch jedenfalls unzulässig, wenn der Streitgegenstand, über den das Berufungsgericht entschieden hat, (Entscheidungsgegenstand) an Geld oder Geldeswert insgesamt 5 000 Euro nicht übersteigt.“
>
> **§ 502 Abs 3 ZPO:** „Weiters ist die Revision – außer im Fall des § 508 Abs. 3 – jedenfalls unzulässig, wenn der Entscheidungsgegenstand an Geld oder Geldeswert zwar 5 000 Euro, nicht aber insgesamt 30 000 Euro übersteigt und das Berufungsgericht die ordentliche Revision nach § 500 Abs. 2 Z 3 für nicht zulässig erklärt hat.“

Das Bild hat bewusst **kein grünes ‚zulässig‘**: Die Zulassung der Revision (§ 502 Abs 1, § 508 Abs 3) ist nicht modelliert, daher endet der Weg, wenn keine der beiden Grenzen greift, im gelben Knoten ‚nicht jedenfalls unzulässig‘ (`NOR40243637`).

<!-- SVG:zpo-revision|Entscheidungsbaum zur Revision nach § 502 ZPO: Ausnahme nach Abs 4 und 5, Entscheidungsgegenstand höchstens 5 000 Euro, nicht zugelassen und höchstens 30 000 Euro; Ergebnisse: jedenfalls unzulässig oder nicht jedenfalls unzulässig (offen) -->

## Wiedereinsetzung in den vorigen Stand

Wer eine Tagsatzung oder eine Frist unverschuldet oder nur leicht fahrlässig versäumt, kann Wiedereinsetzung beantragen (§§ 146, 148, `NOR12020279`, `NOR12020281`):

> **§ 146 Abs 1 Satz 1 ZPO:** „Wenn eine Partei durch ein unvorhergesehenes oder unabwendbares Ereignis […] am rechtzeitigen Erscheinen bei einer Tagsatzung oder an der rechtzeitigen Vornahme einer befristeten Prozeßhandlung verhindert wurde, und die dadurch verursachte Versäumung für die Partei den Rechtsnachtheil des Ausschlusses von der vorzunehmenden Processhandlung zur Folge hatte, so ist dieser Partei, soweit das Gesetz nichts anderes bestimmt, auf Antrag die Wiedereinsetzung in den vorigen Stand zu bewilligen.“
>
> **§ 148 Abs 2 Satz 1 ZPO:** „Der Antrag muss, sofern das Gesetz nichts anderes bestimmt, innerhalb vierzehn Tagen gestellt werden.“

Das Bild ist der **Voraussetzungs-Baum** und zeigt die Dreiwertigkeit: Ob das Ereignis unvorhergesehen oder unabwendbar war und ob ein Verschulden die Bewilligung hindert (§ 146 Abs 1 Satz 1 und 2), sind **Wertungen**, die das Modell nicht
selbst trifft; sind sie `offen`, endet der Weg im gelben Knoten. Verneint das Gesetz die Voraussetzung (Abs 1 gilt nicht), steht dort ‚nicht geregelt: Abs 1 ordnet nichts an‘, nicht ‚ausgeschlossen‘; ausgeschlossen ist nur der Fall des Abs 2
(der Antrag stützt sich auf Umstände, die das Gericht schon für unzureichend befand).

<!-- SVG:zpo-wiedereinsetzung|Voraussetzungs-Baum der Wiedereinsetzung in den vorigen Stand nach §§ 146 und 148 ZPO: Hindernis weggefallen, Antrag binnen 14 Tagen, Antrag auf bereits unzureichende Umstände gestützt, Voraussetzung nach Abs 1, Wertungen; Ergebnisse: besteht, offen, nicht geregelt, ausgeschlossen -->

## Verweise zwischen den Modulen

Das letzte Bild zeigt, **welches Modul der ZPO welches zitiert**: Eine Kante von `a` nach `b` heißt, dass ein Paragraph, den `a` modelliert, einen Paragraphen zitiert, den `b` modelliert; an der Kante steht die Zahl der Paare und ein Beispiel.
Die Knoten sind die Module (Beschriftung: Paragraphen und Dateiname), der Link führt zur Seite des Moduls in der API-Dokumentation, in der Liste unter dem Bild zusätzlich zum ersten Paragraphen im RIS. Es sind **Textverweise**,
keine Aussage über Rechtsfolgen und keine Importe zwischen den Lean-Dateien. Das Bild ist breit; auf einem schmalen Bildschirm lässt es sich seitlich verschieben.

Dieses Bild stammt nicht aus einer Lean-Funktion, sondern aus **erzeugten Daten**: `tools/zpo_verweise.py` liest die Zeilen `-- Modultabelle:` der Module und die Textverweise der ZPO (aus dem Zwischenspeicher der RIS-Gesamtfassung, nur sichere Verweise, `tools/verweisgraph.py`)
und schreibt `AustrianLawLean/ZPO/DiagrammVerweiseDaten.lean`; Lean erzeugt daraus den DOT-Text. Die automatische Prüfung (`verify/check_sources.sh`) vergleicht die Daten mit dem Erzeuger.

<!-- SVG:zpo-verweise|Verweise zwischen den Modulen der ZPO: Knoten sind die Module mit ihren Paragraphen, eine Kante von a nach b bedeutet, dass ein Paragraph von a einen Paragraphen von b zitiert -->

**Module ohne Verweis** zu oder von einem anderen Modul der ZPO (sie stehen nicht im Bild):

<!-- ZPO_OHNE_VERWEIS -->

## Was bewiesen ist

Für jedes Ablaufbild gilt (in den Modulen `DiagrammAblauf`, `DiagrammVerfahrensgang`, `DiagrammWiedereinsetzung` unter `AustrianLawLean/ZPO/`, in den Befunden der Dateiköpfe beschrieben):

* **Bei den Entscheidungsbäumen (Mahnverfahren, Berufung, Revision, Wiedereinsetzung) endet der Weg in einem Endknoten und folgt den Kanten.** Zu jedem Fall (jeder Klage, jedem Antrag, jeder Streitwertlage) liefert die Lean-Funktion einen
  Weg durch das Diagramm; bewiesen ist, dass jeder Schritt des Wegs eine Kante des Bildes ist und dass der letzte Knoten ein Endknoten ist, der zum Ergebnis der Funktion passt (`AustrianLawLean.ZPO.DiagrammVerfahrensgang.mahnWeg_endet_im_ergebnis`,
  `AustrianLawLean.ZPO.DiagrammVerfahrensgang.berufungWeg_endet_im_ergebnis`, `AustrianLawLean.ZPO.DiagrammVerfahrensgang.revisionWeg_endet_im_ergebnis`, `AustrianLawLean.ZPO.DiagrammWiedereinsetzung.weg_endet_im_ergebnis`).
  Ändert jemand die Funktion, ohne das Bild anzupassen, bricht der Beweis.
* **Die Antworten ‚ja‘, ‚nein‘ und ‚offen‘ an den Kanten sind die der Funktion** (`AustrianLawLean.ZPO.DiagrammVerfahrensgang.mahnWeg_antworten`, `berufungWeg_antworten`, `revisionWeg_antworten`, `AustrianLawLean.ZPO.DiagrammWiedereinsetzung.weg_antworten`):
  Die Beschriftungen der Kanten auf dem Weg, aus dem Bild gelesen, sind die Antworten auf die Bedingungen der Prüffunktion. Vertauscht jemand ‚ja‘ und ‚nein‘ an einer Kante, bricht der Beweis. Nicht bewiesen ist, dass der **Text der Frage** in einem
  Knoten dem Prädikat entspricht, auf das der Link des Knotens zeigt.
* **Im Ablaufbild ist nur die erste Phase bewiesen:** Klage, Prüfung und die Verzweigung in Zahlungsbefehl, Zahlungsauftrag, Zurückweisung oder Auftrag folgen der Funktion `mahnverfahren`
  (`AustrianLawLean.ZPO.DiagrammAblauf.ablaufWeg_endet_im_ergebnis`, `AustrianLawLean.ZPO.DiagrammAblauf.ablaufWeg_folgt_kanten`); der Weg ‚Zahlungsbefehl‘ und der Weg ‚Auftrag‘ enden dort in Zwischenknoten, nicht in einem Endknoten.
  Der Hauptweg danach (Einspruch, Tagsatzung, Beweisaufnahme, Schluss, Urteil, Berufung) ist von Hand gesetzt; gebunden sind seine Fristen (`frist_kanten`), die Bedingung der Tagsatzung (`tagsatzung_nach_beantwortung_oder_einspruch`) und die des Schlusses
  (`schluss_zwei_wertungen`).
* **Jeder Endknoten ist erreichbar bei den Entscheidungsbäumen** (z. B. `AustrianLawLean.ZPO.DiagrammVerfahrensgang.mahn_endknoten_erreichbar`, `AustrianLawLean.ZPO.DiagrammWiedereinsetzung.endknoten_erreichbar`): Ein Baum zeigt keinen Ausgang, den die Funktion nie liefert.
* **Die Fristen sind die des Modells** (`AustrianLawLean.ZPO.DiagrammAblauf.frist_kanten`, `AustrianLawLean.ZPO.DiagrammVerfahrensgang.berufungsfrist_diagramm`, `AustrianLawLean.ZPO.DiagrammWiedereinsetzung.antragsfrist_diagramm`): Die Tage an den gestrichelten Kanten werden aus den Konstanten der Module gebildet.
* **Jeder Knoten ist ein Link** (`AustrianLawLean.ZPO.DiagrammAblauf.ablauf_verlinkt`, `AustrianLawLean.ZPO.DiagrammVerfahrensgang.mahn_verlinkt`, `AustrianLawLean.ZPO.DiagrammWiedereinsetzung.wiedereinsetzung_verlinkt`, `AustrianLawLean.ZPO.DiagrammVerweise.diagramm_verlinkt`):
  kein Knoten hat eine leere Adresse. Dass die Adresse auf eine bestehende Seite zeigt, prüft `verify/check_links.sh` über die Webseite.
* **Die Erweiterung ändert keine bestehende Ausgabe**: Ein Knoten oder eine Kante ohne Adresse erzeugt genau die Zeile wie zuvor (`AustrianLawLean.Grundlagen.Diagramm.knoten_zeile_ohne_link`, `AustrianLawLean.Grundlagen.Diagramm.kante_linkTeil_leer`); die eingecheckten Diagramme der anderen Seiten bleiben dadurch Byte für Byte gleich (`tools/dot_export.sh --pruefen`).

## Wie die Links entstehen

* Im Lean-Modul trägt jeder Knoten (`AustrianLawLean.Grundlagen.Diagramm.Knoten`) eine Adresse `url`, gebildet aus dem **Namen der Deklaration**, die den Schritt rechnet (in doppelten Backticks, also vom Compiler geprüft: Ein umbenanntes Prädikat bricht den Build),
  zu `docs/<Modul>.html#<Deklaration>` (API-Dokumentation), und optional eine Dokumentnummer `ris` für den Gesetzestext. Graphviz schreibt `url` als Link in das SVG.
* Das SVG ist in diese Seite **eingebettet** (nicht als Bild), weil Links in einem `<img>` nicht anklickbar sind. Ein Textersatz (`aria-label`) und die aufklappbaren Listen aller Knoten mit ihren Links und aller Übergänge (mit Fristen, ‚ja‘ und ‚nein‘) stehen dabei. Die Hinweistexte der Knoten und Kanten erscheinen beim Darüberfahren (ein `<title>` im Link),
  die Kennungen im SVG tragen den Namen des Bildes als Präfix, damit sie auf der Seite eindeutig sind. Im Dunkelmodus kehrt ein CSS-Filter das Bild um (helle Schrift auf dunklem Grund, die Farbtöne bleiben).
  Die Links des SVG gehen durch dieselbe Auflösung wie alle Links der Seite und sind relativ zu dieser Seite; `verify/check_links.sh` prüft, dass jedes Ziel (auch jede Deklaration der API-Dokumentation) vorhanden ist.
* Das RIS ist **nur als Link** eingebunden, die Seite lädt nichts von fremden Servern.

## Nicht modelliert

* Die **Entscheidung des Senates nach § 230 Abs 2** (Auftrag, Verbesserung oder Zurückweisung bei Mängeln der Gerichtsbarkeit, Zuständigkeit oder Prozessfähigkeit): Das Ablaufbild endet bei einer zurückzuweisenden Klage im grauen Knoten; die Funktion
  für den Auftrag (`beantwortungsAuftrag`) kennt die Einschränkung nicht.
* Das Verfahren **nach** der Klagebeantwortung (die Verhandlung selbst, Beweisaufnahme, Urteil) und alle Rechtsmittel außer den beiden Grenzen oben (Rekurs, Revisionsrekurs, Revisionsfrist, die Zulassung der Revision nach § 502 Abs 1 und § 508 Abs 3).
* Der Zahlungsauftrag (§§ 555 bis 559), das Europäische Mahnverfahren (§ 252) im Entscheidungsbaum, und alle Verfahrensarten außer dem ordentlichen Verfahren erster Instanz.
* Die **Zuständigkeit** (JN) und die Instanzenzüge als Bild: Das Modell der Zuständigkeit steht in `AustrianLawLean/JN/`, ist aber in dieser Seite nicht gezeichnet.
* Bei der Wiedereinsetzung die Rechtzeitigkeit des Antrags (Einlangen beim richtigen Gericht), die Entscheidung über den Antrag (§ 149) und die Wirkungen (§ 150); gezeichnet ist die Voraussetzung.
* Fristen laufen im Bild als Tage; Feiertage, Samstage und die Hemmung zählt das Modell in den Fristfunktionen der Module (§ 125, § 126), nicht im Bild.

Weitere Diagramme stehen auf der Seite [Diagramme](diagramme.md).
