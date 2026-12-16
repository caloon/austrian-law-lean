import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.BPGG.Uebergang1993BPGG
import AustrianLawLean.BPGG.UebergangBis1999BPGG
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergangsbestimmungen der Novellen 2008 bis 2015 (§§ 48a, 48b, 48d, 48e, 48f BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 48a (`NOR40102041`), § 48b (`NOR40124704`), § 48d (`NOR40259053`), § 48e (`NOR40162528`), § 48f (`NOR40168019`).

Das Modul erfasst die Übergangsbestimmungen zu den Novellen BGBl. I Nr. 128/2008 (§ 48a: Antrag auf Erhöhung bis 30. April 2009, laufende Verfahren), BGBl. I Nr. 111/2010 (§ 48b: laufende Verfahren, Verschlechterungsverbot, Vorschuss zum Jahreswechsel 2011/12), BGBl. I Nr. 138/2013 (§ 48d: Vorschuss zum Jahreswechsel 2013/14, Außerkrafttreten des § 21c Abs 6, Familienhospizkarenz), BGBl. I Nr. 40/2014 (§ 48e: Pflegekarenz ab 1. Juli 2014) und BGBl. I Nr. 12/2015 (§ 48f: laufende Verfahren, Verschlechterungsverbot, § 3a Abs 1). § 48c (Übernahme der Landespflegegeldfälle 2012) steht in `AustrianLawLean.BPGG.UebergangLaenderBPGG`, § 48g und § 48h in `AustrianLawLean.BPGG.UebergangAngehoerigenbonusBPGG`.

Die Bausteine kommen aus `AustrianLawLean.BPGG.Uebergang1993BPGG` (`Anordnung`, `Beginn`, `bisherigeBestimmungen`) und `AustrianLawLean.BPGG.UebergangBis1999BPGG` (Verschlechterungsverbot `minderung`, Vorschuss `vorschuss`). Jeder Stichtag ist mit Tag davor, Tag selbst und Tag danach geprüft. Wo das Gesetz ‚nur dann anzuwenden, wenn‘ sagt (§ 48d Abs 2, § 48e), steht ein `Bool`, dessen `false` ausdrücklich ‚nicht anzuwenden‘ heißt; wo es nur anordnet, dass etwas anzuwenden ist (§ 48f Abs 4), steht `Anordnung`. Verfahrensfristen nach § 24 BPGG kommen hier nicht vor; die Stichtage sind Kalendertage des Gesetzes, keine berechneten Fristen.

Zitate:
* **§ 48a BPGG:**
  * § 48a Abs 1: „Bringen Bezieher eines Pflegegeldes nach diesem Bundesgesetz bis 30. April 2009 einen Antrag auf Erhöhung des Pflegegeldes ein und liegen die Voraussetzungen des § 4 Abs. 3 oder 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 128/2008 vor, ist das höhere Pflegegeld ab 1. Jänner 2009 unter der Annahme, dass die Voraussetzungen des § 4 Abs. 3 oder 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 128/2008 auch schon zu diesem Zeitpunkt vorgelegen haben, ohne weitere Prüfung zu leisten.“
  * § 48a Abs 2: „Die Entscheidung in Verfahren nach Abs. 1 hat ohne neuerliche ärztliche Untersuchung zu erfolgen, wenn durch die aktenkundigen Tatsachen und die in früheren Verfahren eingeholten Gutachten der Sachverhalt ausreichend geklärt ist.“
  * § 48a Abs 3: „Allen am 1. Jänner 2009 noch nicht rechtskräftig abgeschlossenen Verfahren auf Zuerkennung oder Erhöhung des Pflegegeldes sind für die Zeit bis zum 31. Dezember 2008 die bis zu diesem Zeitpunkt jeweils für die Beurteilung des Anspruches geltenden Bestimmungen dieses Bundesgesetzes zugrunde zu legen.“
  * § 48a Abs 4: „Die Bestimmungen der Abs. 1 und 3 gelten auch für gerichtliche Verfahren.“
* **§ 48b BPGG:**
  * § 48b Abs 1: „Allen am 1. Jänner 2011 noch nicht rechtskräftig abgeschlossenen Verfahren auf Zuerkennung oder Erhöhung des Pflegegeldes sind die bis zum 31. Dezember 2010 jeweils für die Beurteilung des Anspruches geltenden Bestimmungen dieses Bundesgesetzes zugrunde zu legen.“
  * § 48b Abs 2 Satz 1: „Eine Minderung oder Entziehung eines rechtskräftig zuerkannten Pflegegeldes wegen der gesetzlichen Änderungen der Anspruchsvoraussetzungen gemäß § 4 Abs. 2 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, ist nur dann zulässig, wenn auch eine wesentliche Veränderung im Ausmaß des Pflegebedarfes eingetreten ist.“
  * § 48b Abs 2 Satz 2: „Dies gilt auch in den Fällen einer Befristung gemäß § 9 Abs. 2.“
  * § 48b Abs 3: „In den Fällen des § 9 Abs. 1 zweiter Satz ist eine niedrigere Einstufung gegenüber der Einstufung nach dem jeweiligen Landespflegegeldgesetz wegen der gesetzlichen Änderungen der Anspruchsvoraussetzungen gemäß § 4 Abs. 2 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, nur dann zulässig, wenn auch eine wesentliche Veränderung im Ausmaß des Pflegebedarfes eingetreten ist.“
  * § 48b Abs 4: „Die Bestimmungen der Abs. 1 bis 3 gelten auch für gerichtliche Verfahren.“
  * § 48b Abs 5 Satz 1: „Für Personen gemäß § 3 Abs. 1 Z 4 lit. j und l, die im Dezember 2011 ein Pflegegeld beziehen und bei denen der Leistungsanspruch am 31. Dezember 2011 aufrecht ist, ist ein Vorschuss an Pflegegeld zu leisten.“
  * § 48b Abs 5 Satz 2: „Dieser Vorschuss gebührt anstelle des verhältnismäßigen Teiles des Pflegegeldes gemäß § 9 Abs. 3 für den Kalendermonat, in dem der Anspruch auf Pflegegeld erlischt.“
  * § 48b Abs 5 Satz 3: „Die Vorschusszahlung ist in der Höhe des für Dezember 2011 ausgezahlten Pflegegeldes spätestens am 1. Jänner 2012 flüssig zu machen.“
  * § 48b Abs 5 Satz 4: „Alle auf das Pflegegeld anzuwendenden Bestimmungen gelten auch für die Vorschusszahlung.“
* **§ 48d BPGG:**
  * § 48d Abs 1 Satz 1: „Für Personen gemäß § 3 Z 1 lit. e und g, Z 5 lit. a, b und d, Z 6 lit. a und b sowie Z 8, die im Dezember 2013 ein Pflegegeld beziehen und bei denen der Leistungsanspruch am 31. Dezember 2013 aufrecht ist, ist ein Vorschuss an Pflegegeld zu leisten.“
  * § 48d Abs 1 Satz 2: „Dieser Vorschuss gebührt anstelle des verhältnismäßigen Teiles des Pflegegeldes gemäß § 9 Abs. 3 für den Kalendermonat, in dem der Anspruch auf Pflegegeld erlischt.“
  * § 48d Abs 1 Satz 3: „Die Vorschusszahlung ist in der Höhe des für Dezember 2013 ausbezahlten Pflegegeldes spätestens am 1. Jänner 2014 flüssig zu machen.“
  * § 48d Abs 1 Satz 4: „Alle auf das Pflegegeld anzuwendenden Bestimmungen mit Ausnahme des § 12 gelten auch für die Vorschusszahlung.“
  * § 48d Abs 1 Satz 5: „§ 21c Abs. 6 tritt mit Ablauf des 31. Dezember 2017 außer Kraft.“
  * § 48d Abs 2 Satz 1: „Die Vorschriften des 3b. Abschnittes zur Familienhospizkarenz sind nur dann anzuwenden, wenn die Familienhospizkarenz ab dem 1. Jänner 2014 beginnt.“
* **§ 48e BPGG:**
  * § 48e: „§ 21c Abs. 3a in der Fassung des Budgetbegleitgesetzes 2014, BGBl. I Nr. 40/2014, ist nur dann anzuwenden, wenn die Pflegekarenz oder die Familienhospizkarenz ab dem 1. Juli 2014 beginnt.“
* **§ 48f BPGG:**
  * § 48f Abs 1: „Allen am 1. Jänner 2015 noch nicht rechtskräftig abgeschlossenen Verfahren auf Zuerkennung oder Erhöhung des Pflegegeldes sind die bis zum 31. Dezember 2014 jeweils für die Beurteilung des Anspruches geltenden Bestimmungen dieses Bundesgesetzes zugrunde zu legen.“
  * § 48f Abs 2 Satz 1: „Eine Minderung oder Entziehung eines rechtskräftig zuerkannten Pflegegeldes wegen der gesetzlichen Änderungen der Anspruchsvoraussetzungen gemäß § 4 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 12/2015 ist nur dann zulässig, wenn auch eine wesentliche Veränderung im Ausmaß des Pflegebedarfes eingetreten ist.“
  * § 48f Abs 2 Satz 2: „Eine Veränderung im Ausmaß des Pflegebedarfs ist wesentlich, wenn diese so ein Ausmaß erreicht, dass auch nach der Rechtslage zum 31. Dezember 2014 eine Minderung oder Entziehung zulässig gewesen wäre.“
  * § 48f Abs 2 Satz 3: „Dies gilt auch in den Fällen einer Befristung gemäß § 9 Abs. 2.“
  * § 48f Abs 3: „Die Bestimmungen der Abs. 1 und 2 gelten auch für gerichtliche Verfahren.“
  * § 48f Abs 4: „§ 3a Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 12/2015 ist anzuwenden, wenn der Antrag auf Zuerkennung des Pflegegeldes ab dem 1. Jänner 2015 einlangt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 48a (0 Treffer), § 48b (3 Treffer), § 48d (0 Treffer), § 48e (0 Treffer), § 48f (3 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 48b, OGH **RS0129140;RS0129142** (`ECLI:AT:OGH0002:2013:RS0129140;RS0129142`, 10ObS107/13b; 10ObS146/13p; 10ObS184/13a; 10ObS85/18z; 2018-09-13): »§ 48b Abs 2 BPGG ist ‑ auch im Hinblick auf befristet gewährtes Pflegegeld ‑ vom Grundsatz getragen, dass alleine wegen der Änderungen der Anspruchsvoraussetzungen in § 4 Abs 2 BPGG idF des BudgetbegleitG I 2011/111 eine Minderung oder Entziehung eines rechtskräftig zuerkannten Pflegegeldes nicht zulässig ist. In diesem Sinn kann eine wesentliche Änderung im Ausmaß des Pflegebedarfs, die zur Minderung oder Entziehung berechtigt, nur dann angenommen werden, wenn diese so ein Ausmaß erreicht, dass auch nach der Rechtslage zum 31. 12. 2010 eine Minderung oder Entziehung zulässig wäre. Wenn daher beispielsweise das Ausmaß der Pflegestufe 2 auch nach der früheren Regelung nicht mehr erreicht wird, wohl aber jenes nach Pflegestufe 1 (im Sinne der früheren Regelung), so ist das Pflegegeld nicht zur Gänze zu entziehen, sondern nach der zum 31. 12. 2010 maßgeblichen Rechtslage, also mit Pflegestufe 1, weiter zu gewähren.«
  * Einordnung: Auslegung des Verschlechterungsverbots: eine wesentliche Änderung liegt nur vor, wenn auch nach der Rechtslage zum 31. 12. 2010 eine Minderung oder Entziehung zulässig wäre; sinkt das Ausmaß nur unter eine höhere Stufe, nicht aber unter eine niedrigere, wird in der niedrigeren Stufe nach altem Recht weitergewährt. Modelliert: `wesentlichNachAltemRecht` und `stufeNachVerschlechterungsverbot` (Satz `wesentlich_und_stufe`). Der Rechtssatz übernimmt die Formulierung des § 48f Abs 2 Satz 2 für § 48b; das ist Auslegung des Wortlauts, kein Widerspruch.
* § 48b, OGH **RS0129038** (`ECLI:AT:OGH0002:2013:RS0129038`, 10ObS108/13z; 10ObS107/13b; 10ObS171/13i; 10ObS3/14k; 10ObS85/18z; 2018-09-13): »Nach § 48c Abs 10 BPGG soll Personen, denen von den Ländern zum 31. 12. 2011 ein Pflegegeld zur Vermeidung einer sozialen Härte geleistet wird, von Amts wegen mit Wirkung vom 1. 1. 2012 anstelle des bisher gewährten Pflegegeldes ein Pflegegeld nach den Bestimmungen des BPGG geleistet werden. Dieses Verschlechterungsverbot gilt gemäß § 48c Abs 2 iVm § 48b Abs 2 und 4 BPGG auch im Fall der Weitergewährung eines rechtskräftig befristet gewährten Pflegegeldes in sogenannten Härtefällen.«
  * Einordnung: Das Verschlechterungsverbot gilt über § 48c Abs 2 iVm § 48b Abs 2 und 4 auch bei Weitergewährung rechtskräftig befristet gewährten Pflegegeldes in Härtefällen. Modelliert über `Bestand.rechtskraeftigBefristet` (Satz `befristet_wie_unbefristet`); die Härtefälle selbst stehen im Modul zu § 48c.
* § 48b, OGH **RL0000197** (`ECLI:AT:OLG0459:2018:RL0000197`, 12Rs90/18v; 2018-09-12): »Auch bei Neubemessung des einem Kind noch vor 1. Jänner 2011 (1. Jänner 2015) zuerkannten Pflegegeldes der Stufe 1 oder 2 aus Anlass der Vollendung des 15. Lebensjahres bleibt die im ursprünglichen Gewährungszeitpunkt geltende (günstigere) Rechtslage maßgebend.«
  * Einordnung: Entscheidung eines Oberlandesgerichts (nicht des OGH): Bei der Neubemessung eines Pflegegeldes der Stufe 1 oder 2 eines Kindes aus Anlass der Vollendung des 15. Lebensjahres bleibt die im ursprünglichen Gewährungszeitpunkt geltende günstigere Rechtslage maßgebend. Modelliert als Lesart der Rechtsprechung unterer Instanz in `rechtslageBeiNeubemessungKind`; keine Entscheidung des Höchstgerichts.
* § 48f, OGH **RS0130558** (`ECLI:AT:OGH0002:2015:RS0130558`, 10ObS129/15s; 1Ob228/18p; 2018-12-20): »Die Übergangsbestimmung des § 48f Abs 1 und 3 BPGG ist dahin auszulegen, dass sich in einem zum 1.1.2015 noch nicht rechtskräftig abgeschlossenen Gerichtsverfahren eine erst nach dem 1.1.2015 eingetretene Verschlechterung des Gesundheitszustands und die daraus resultierende Veränderung (Erhöhung) im Ausmaß des Pflegebedarfs nach der ab dem 1.1.2015 geltenden („neuen“) Rechtslage richtet.«
  * Einordnung: Verschlechterung nach dem 1. Jänner 2015 in einem am Stichtag noch nicht rechtskräftig abgeschlossenen Gerichtsverfahren richtet sich nach neuem Recht. Das schränkt § 48f Abs 1 (bisheriges Recht ‚für die Zeit bis zum 31. Dezember 2014‘) nicht ein, sondern sagt, was für die spätere Veränderung gilt. Modelliert in `neueRechtslageFuerVeraenderung`, Gegenprobe in `rs0130558_beispiele`.
* § 48f, OGH **RS0129140;RS0129142** (`ECLI:AT:OGH0002:2013:RS0129140;RS0129142`, 10ObS107/13b; 10ObS146/13p; 10ObS184/13a; 10ObS85/18z; 2018-09-13): »§ 48b Abs 2 BPGG ist ‑ auch im Hinblick auf befristet gewährtes Pflegegeld ‑ vom Grundsatz getragen, dass alleine wegen der Änderungen der Anspruchsvoraussetzungen in § 4 Abs 2 BPGG idF des BudgetbegleitG I 2011/111 eine Minderung oder Entziehung eines rechtskräftig zuerkannten Pflegegeldes nicht zulässig ist. In diesem Sinn kann eine wesentliche Änderung im Ausmaß des Pflegebedarfs, die zur Minderung oder Entziehung berechtigt, nur dann angenommen werden, wenn diese so ein Ausmaß erreicht, dass auch nach der Rechtslage zum 31. 12. 2010 eine Minderung oder Entziehung zulässig wäre. Wenn daher beispielsweise das Ausmaß der Pflegestufe 2 auch nach der früheren Regelung nicht mehr erreicht wird, wohl aber jenes nach Pflegestufe 1 (im Sinne der früheren Regelung), so ist das Pflegegeld nicht zur Gänze zu entziehen, sondern nach der zum 31. 12. 2010 maßgeblichen Rechtslage, also mit Pflegestufe 1, weiter zu gewähren.«
  * Einordnung: Wie bei § 48b; für § 48f Abs 2 Satz 2 steht der Wortlaut im Gesetz selbst (`wesentlichNachAltemRecht`).
* § 48f, OGH **RL0000197** (`ECLI:AT:OLG0459:2018:RL0000197`, 12Rs90/18v; 2018-09-12): »Auch bei Neubemessung des einem Kind noch vor 1. Jänner 2011 (1. Jänner 2015) zuerkannten Pflegegeldes der Stufe 1 oder 2 aus Anlass der Vollendung des 15. Lebensjahres bleibt die im ursprünglichen Gewährungszeitpunkt geltende (günstigere) Rechtslage maßgebend.«
  * Einordnung: Wie bei § 48b: Entscheidung eines Oberlandesgerichts zur maßgebenden Rechtslage bei Neubemessung für Kinder (`rechtslageBeiNeubemessungKind`).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung. Die gelesenen Rechtssätze legen die Verschlechterungsverbote und die Stichtagsregeln aus; sie widersprechen dem Wortlaut nicht. RL0000197 ist die Entscheidung eines Oberlandesgerichts und keine gefestigte höchstgerichtliche Rechtsprechung; das Modell gibt sie als solche wieder.

## Befunde

* **Jeder Stichtag ist beidseitig geprüft (`bisheriges_recht_grenzen`, `erhoehung2009_beispiele`, `karenz_grenzen`, `abs4_grenzen`):** 30. April/1. Mai 2009, 31. Dezember 2008/1. Jänner 2009, 31. Dezember 2010/1. Jänner 2011, 31. Dezember 2014/1. Jänner 2015, 30. Juni/1. Juli 2014. Fällt der Abschluss eines Verfahrens auf den Stichtag, ist das Ergebnis offen.
* **Verschlechterungsverbot als notwendige Bedingung (`minderung_beispiele`):** Ohne wesentliche Veränderung ist die Minderung wegen der Rechtsänderung unzulässig, auch bei Befristung; mit ihr steht die Norm nur nicht entgegen (`bedingungErfuellt`).
* **Stufe nach Verschlechterungsverbot (`wesentlich_und_stufe`, `stufe_nie_hoeher`):** Wo nach altem Recht nur noch eine niedrigere Stufe erreicht wird, bleibt es bei dieser, nicht bei der Entziehung (RS0129140); die Norm hebt nie über die bisherige Stufe.
* **Vorschuss (`vorschuss_beispiele`):** Nur für den genannten Personenkreis, in Höhe des Dezemberbetrags, im Monat des Erlöschens anstelle des Teilbetrags, spätestens am 1. Jänner; für § 12 bei § 48d ausdrücklich ausgenommen, bei § 48b nicht.
* **Zwei Pfade für Verschlechterungen nach 2015 (`rs0130558_beispiele`):** Das bisherige Recht gilt nach § 48f Abs 1 für die Zeit bis 31. Dezember 2014, eine spätere Verschlechterung in einem noch offenen Gerichtsverfahren folgt nach RS0130558 dem neuen Recht.

## Annahmen

**Annahmen:**

* **Gerichtliche Verfahren (§§ 48a, 48b, 48f):** Die Funktionen unterscheiden nicht nach der Verfahrensart; `gerichtlich48a`, `gerichtlich48b` und `gerichtlich48f` zählen nur auf, welche Absätze das Gesetz auch für gerichtliche Verfahren erstreckt. Die Sätze prüfen die Aufzählung, nicht die Anwendung in den Funktionen.

* **Abschluss am Stichtag:** ‚Am Stichtag noch nicht rechtskräftig abgeschlossen‘ lässt die Rechtskraft am Stichtag selbst offen; das Modell liefert dort `offen`.
* **Ursprünglicher Gewährungszeitpunkt (RL0000197):** Das Modell nimmt den Tag der rechtskräftigen Zuerkennung. Ob der Tag des Bescheids oder der Antragstellung gemeint ist, sagt der Rechtssatz nicht.
* **Wesentliche Veränderung (§ 48f Abs 2 Satz 2):** Das Modell setzt ‚nach der Rechtslage zum 31. Dezember 2014 zulässig‘ mit ‚Stufe nach der alten Rechtslage liegt unter der bisherigen‘ gleich; die Stufe nach der alten Rechtslage bringt der Aufrufer mit, die Berechnung der Stufe steht in anderen Modulen.
* **Tatsachen:** Anträge, Bezug im Dezember, Zugehörigkeit zum Personenkreis (§ 3 Abs 1 Z 4 lit j und l, § 3 Z 1 lit e und g usw.), Beginn der Karenz und Wertungen (Voraussetzungen des § 4 Abs 3 oder 5, Sachverhalt geklärt, wesentliche Veränderung) bringt der Aufrufer mit; die Voraussetzungen des § 4 sind hier nicht modelliert.

## Nicht modelliert

* @nicht-modelliert p48d/abs2/satz2: Anmerkung: Hinweis auf die Aufhebung des Abs 3 durch BGBl. I Nr. 170/2023; kein Rechtssatz mit Inhalt.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul, ein gemeinsamer Lauf nach der Überarbeitung): 115 Mutanten, 97 gültig, 95 getötet, 2 überlebt, 18 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: `abs2_beispiele` (die Definition `ohneNeueUntersuchung48a` hat keinen gültigen Mutanten). Definitionen ohne gültigen Mutanten: `ohneNeueUntersuchung48a`, `bisherigesRecht2008`, `bisherigesRecht2010`, `erloeschensmonat2011`, `giltFuerVorschuss2011`, `erloeschensmonat2013` (Aliase auf Bausteine, jeder Mutant ist ein Typfehler).
* Überlebende, beide gleichwertig: In `stufeNachVerschlechterungsverbot` ergibt `≤` statt `<` bei gleicher Stufe dieselbe Stufe; `abschnitt3bAnzuwenden` mit `spaetestensFluessig2013` statt `jaenner2014` ist derselbe Tag (1. Jänner 2014).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48a, 48b, 48d, 48e, 48f BPGG | `erhoehung2009_beispiele`, `abs2_beispiele`, `bisheriges_recht_grenzen`, `gerichtlich_beispiele`, `minderung_beispiele`, `minderung_verfahren_beispiele`

namespace AustrianLawLean.BPGG.UebergangNovellenBPGG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BPGG.Pflegegeld (Stufe)
open AustrianLawLean.BPGG.Uebergang1993BPGG (Anordnung Beginn verfahrensstand bisherigeBestimmungen ohneNeueUntersuchung gerichtlicheVerfahren)
open AustrianLawLean.BPGG.UebergangBis1999BPGG (Bestand Zulaessigkeit minderung Vorschusslage vorschuss spaetestensFluessig leistungImErloeschensmonat
  giltFuerVorschuss jaenner2009)

/-! ## § 48a: Novelle BGBl. I Nr. 128/2008 -/

/-- **§ 48a Abs 1:** Bringen Bezieher von Pflegegeld bis 30. April 2009 einen Antrag auf Erhöhung ein und liegen die Voraussetzungen des § 4 Abs 3 oder 5 in der Fassung BGBl. I Nr. 128/2008
vor (Wertung), ist das höhere Pflegegeld ab 1. Jänner 2009 ohne weitere Prüfung zu leisten, unter der Annahme, dass sie schon zu diesem Zeitpunkt vorlagen.
@key p48a/abs1 -/
def erhoehungAb2009 (bezieherEinesPflegegeldes : Bool) (antrag : Datum) (voraussetzungen : Wertung) : Beginn :=
  if bezieherEinesPflegegeldes = true && Datum.le antrag ⟨2009, 4, 30⟩ then
    match voraussetzungen with
    | .ja => .ab jaenner2009
    | .nein => .nichtAngeordnet
    | .offen => .offen
  else .nichtAngeordnet

/-- **§ 48a Abs 2:** wie § 40 Abs 2: Entscheidung ohne neuerliche ärztliche Untersuchung, wenn der Sachverhalt ausreichend geklärt ist (Wertung).
@key p48a/abs2 -/
def ohneNeueUntersuchung48a (sachverhaltAusreichendGeklaert : Wertung) : Anordnung := ohneNeueUntersuchung sachverhaltAusreichendGeklaert

/-- **§ 48a Abs 3:** Allen am 1. Jänner 2009 noch nicht rechtskräftig abgeschlossenen Verfahren auf Zuerkennung oder Erhöhung sind für die Zeit bis 31. Dezember 2008 die bis dahin geltenden
Bestimmungen zugrunde zu legen.
@key p48a/abs3 -/
def bisherigesRecht2008 (abschluss : Option Datum) (zeitpunkt : Datum) : Anordnung := bisherigeBestimmungen jaenner2009 abschluss zeitpunkt

/-- **§ 48a Abs 4:** Die Bestimmungen der Abs 1 und 3 gelten auch für gerichtliche Verfahren (Abs 2 und andere: nicht geregelt).
@key p48a/abs4 -/
def gerichtlich48a (absatz : Nat) : Option Bool := gerichtlicheVerfahren [1, 3] absatz

/-! ## § 48b: Budgetbegleitgesetz 2011 -/

/-- Der 1. Jänner 2011 (Inkrafttreten der Novelle BGBl. I Nr. 111/2010). -/
def jaenner2011 : Datum := ⟨2011, 1, 1⟩

/-- **§ 48b Abs 1:** Verfahren auf Zuerkennung oder Erhöhung, die am 1. Jänner 2011 nicht rechtskräftig abgeschlossen sind: für die Zeit bis 31. Dezember 2010 die bis dahin geltenden Bestimmungen.
@key p48b/abs1 -/
def bisherigesRecht2010 (abschluss : Option Datum) (zeitpunkt : Datum) : Anordnung := bisherigeBestimmungen jaenner2011 abschluss zeitpunkt

/-- **§ 48b Abs 2 Satz 1 und 2:** Eine Minderung oder Entziehung eines rechtskräftig zuerkannten Pflegegeldes wegen der Änderung der Anspruchsvoraussetzungen des § 4 Abs 2 ist nur zulässig,
wenn auch eine wesentliche Veränderung im Ausmaß des Pflegebedarfes eingetreten ist; auch bei Befristung nach § 9 Abs 2 (RS0129140, RS0129038: `Bestand.rechtskraeftigBefristet`).
@key p48b/abs2/satz1
@key p48b/abs2/satz2 -/
def minderung2011 (b : Bestand) (wegenRechtsaenderung : Bool) (wesentlicheVeraenderung : Wertung) : Zulaessigkeit :=
  minderung jaenner2011 b wegenRechtsaenderung wesentlicheVeraenderung

/-- **§ 48b Abs 3:** In den Fällen des § 9 Abs 1 zweiter Satz ist eine niedrigere Einstufung gegenüber der nach dem jeweiligen Landespflegegeldgesetz wegen der Änderung der
Anspruchsvoraussetzungen nur zulässig, wenn auch eine wesentliche Veränderung eingetreten ist.
@key p48b/abs3 -/
def niedrigereEinstufung2011 (b : Bestand) (wegenRechtsaenderung : Bool) (wesentlicheVeraenderung : Wertung) : Zulaessigkeit :=
  minderung jaenner2011 b wegenRechtsaenderung wesentlicheVeraenderung

/-- **§ 48b Abs 4:** Die Bestimmungen der Abs 1 bis 3 gelten auch für gerichtliche Verfahren.
@key p48b/abs4 -/
def gerichtlich48b (absatz : Nat) : Option Bool := gerichtlicheVerfahren [1, 2, 3] absatz

/-- **Wesentliche Veränderung nach altem Recht** (§ 48f Abs 2 Satz 2; ebenso RS0129140 zu § 48b Abs 2): Eine Veränderung im Ausmaß des Pflegebedarfs ist wesentlich, wenn sie ein Ausmaß
erreicht, dass auch nach der Rechtslage vor der Änderung eine Minderung oder Entziehung zulässig gewesen wäre, das heißt: wenn die Stufe nach der alten Rechtslage unter der bisherigen liegt.
@key p48f/abs2/satz2 -/
def wesentlichNachAltemRecht (bisherigeStufe stufeNachAlterRechtslage : Stufe) : Wertung :=
  if stufeNachAlterRechtslage.nr < bisherigeStufe.nr then .ja else .nein

/-- **RS0129140 (zu § 48b Abs 2):** Wird das Ausmaß der bisherigen Stufe nach der früheren Regelung nicht mehr erreicht, wohl aber das einer niedrigeren Stufe, so ist das Pflegegeld nicht
zur Gänze zu entziehen, sondern mit der niedrigeren Stufe nach der früheren Rechtslage weiter zu gewähren. Die Stufe danach ist also die niedrigere von bisheriger Stufe und Stufe nach alter Rechtslage.
@key p48b/abs2/satz1 -/
def stufeNachVerschlechterungsverbot (bisherigeStufe stufeNachAlterRechtslage : Stufe) : Stufe :=
  if stufeNachAlterRechtslage.nr < bisherigeStufe.nr then stufeNachAlterRechtslage else bisherigeStufe

/-- **§ 48b Abs 5 Satz 1 bis 4:** Personen nach § 3 Abs 1 Z 4 lit j und l, die im Dezember 2011 Pflegegeld beziehen und deren Anspruch am 31. Dezember 2011 aufrecht ist, bekommen einen
Vorschuss in Höhe des Dezemberbetrags (Satz 3), spätestens am 1. Jänner 2012 (Satz 3), anstelle des Teilbetrags im Monat des Erlöschens (Satz 2); alle Bestimmungen gelten auch für den Vorschuss (Satz 4).
@key p48b/abs5/satz1
@key p48b/abs5/satz3 -/
def vorschuss2011 (personenkreisZ4LitJL : Bool) (v : Vorschusslage) : Option Nat := if personenkreisZ4LitJL = true then vorschuss v else none

/-- Der Vorschuss nach § 48b Abs 5 gebührt im Monat des Erlöschens anstelle des Teilbetrags nach § 9 Abs 3.
@key p48b/abs5/satz2 -/
def erloeschensmonat2011 (v : Option Nat) (teilbetrag : Nat) : Nat := leistungImErloeschensmonat v teilbetrag

/-- Der späteste Tag der Zahlbarstellung: 1. Jänner 2012.
@key p48b/abs5/satz3 -/
def spaetestensFluessig2011 : Datum := spaetestensFluessig 2011

/-- Alle auf das Pflegegeld anzuwendenden Bestimmungen gelten auch für den Vorschuss, ohne Ausnahme (§ 48b Abs 5 Satz 4).
@key p48b/abs5/satz4 -/
def giltFuerVorschuss2011 (paragraph : Nat) : Anordnung := giltFuerVorschuss [] paragraph

/-! ## § 48d und § 48e: Familienhospizkarenz und Pflegekarenz -/

/-- Der 1. Jänner 2014 (Inkrafttreten der Novelle BGBl. I Nr. 138/2013). -/
def jaenner2014 : Datum := ⟨2014, 1, 1⟩

/-- **§ 48d Abs 1 Satz 1 bis 3:** Personen nach § 3 Z 1 lit e und g, Z 5 lit a, b und d, Z 6 lit a und b und Z 8, die im Dezember 2013 Pflegegeld beziehen und deren Anspruch am
31. Dezember 2013 aufrecht ist, bekommen einen Vorschuss in Höhe des Dezemberbetrags, spätestens am 1. Jänner 2014 flüssig zu machen.
@key p48d/abs1/satz1
@key p48d/abs1/satz3 -/
def vorschuss2013 (personenkreis : Bool) (v : Vorschusslage) : Option Nat := if personenkreis = true then vorschuss v else none

/-- Der Vorschuss nach § 48d Abs 1 gebührt anstelle des Teilbetrags im Monat des Erlöschens.
@key p48d/abs1/satz2 -/
def erloeschensmonat2013 (v : Option Nat) (teilbetrag : Nat) : Nat := leistungImErloeschensmonat v teilbetrag

/-- Der späteste Tag der Zahlbarstellung: 1. Jänner 2014.
@key p48d/abs1/satz3 -/
def spaetestensFluessig2013 : Datum := spaetestensFluessig 2013

/-- **§ 48d Abs 1 Satz 4:** Alle auf das Pflegegeld anzuwendenden Bestimmungen mit Ausnahme des § 12 gelten auch für den Vorschuss (für § 12 ist das nicht angeordnet).
@key p48d/abs1/satz4 -/
def giltFuerVorschuss2013 (paragraph : Nat) : Anordnung := giltFuerVorschuss [12] paragraph

/-- **§ 48d Abs 1 Satz 5:** § 21c Abs 6 tritt mit Ablauf des 31. Dezember 2017 außer Kraft: ab dem 1. Jänner 2018 ist das Außerkrafttreten eingetreten.
@key p48d/abs1/satz5 -/
def abs6Ausser21cKraft (tag : Datum) : Anordnung := if Datum.lt ⟨2017, 12, 31⟩ tag then .angeordnet else .nichtAngeordnet

/-- **§ 48d Abs 2 Satz 1:** Die Vorschriften des 3b. Abschnitts zur Familienhospizkarenz sind nur anzuwenden, wenn die Familienhospizkarenz ab dem 1. Jänner 2014 beginnt (`false`: nicht anzuwenden).
@key p48d/abs2/satz1 -/
def abschnitt3bAnzuwenden (beginnDerKarenz : Datum) : Bool := Datum.le jaenner2014 beginnDerKarenz

/-- **§ 48e:** § 21c Abs 3a in der Fassung BGBl. I Nr. 40/2014 ist nur anzuwenden, wenn die Pflegekarenz oder die Familienhospizkarenz ab dem 1. Juli 2014 beginnt (`false`: nicht anzuwenden).
@key p48e/t1 -/
def abs3aAnzuwenden (beginnDerKarenz : Datum) : Bool := Datum.le ⟨2014, 7, 1⟩ beginnDerKarenz

/-! ## § 48f: Novelle BGBl. I Nr. 12/2015 -/

/-- Der 1. Jänner 2015 (Inkrafttreten der Novelle BGBl. I Nr. 12/2015). -/
def jaenner2015 : Datum := ⟨2015, 1, 1⟩

/-- **§ 48f Abs 1:** Verfahren auf Zuerkennung oder Erhöhung, die am 1. Jänner 2015 nicht rechtskräftig abgeschlossen sind: für die Zeit bis 31. Dezember 2014 die bis dahin geltenden Bestimmungen.
@key p48f/abs1 -/
def bisherigesRecht2014 (abschluss : Option Datum) (zeitpunkt : Datum) : Anordnung := bisherigeBestimmungen jaenner2015 abschluss zeitpunkt

/-- **§ 48f Abs 2 Satz 1 und 3:** Verschlechterungsverbot bei Änderung des § 4 Abs 2 in der Fassung BGBl. I Nr. 12/2015, auch bei Befristung nach § 9 Abs 2.
@key p48f/abs2/satz1
@key p48f/abs2/satz3 -/
def minderung2015 (b : Bestand) (wegenRechtsaenderung : Bool) (wesentlicheVeraenderung : Wertung) : Zulaessigkeit :=
  minderung jaenner2015 b wegenRechtsaenderung wesentlicheVeraenderung

/-- **§ 48f Abs 3:** Die Bestimmungen der Abs 1 und 2 gelten auch für gerichtliche Verfahren.
@key p48f/abs3 -/
def gerichtlich48f (absatz : Nat) : Option Bool := gerichtlicheVerfahren [1, 2] absatz

/-- **§ 48f Abs 4:** § 3a Abs 1 in der Fassung BGBl. I Nr. 12/2015 ist anzuwenden, wenn der Antrag auf Zuerkennung ab dem 1. Jänner 2015 einlangt. Für frühere Anträge sagt die Norm nichts.
@key p48f/abs4 -/
def abs3aAbs1Anzuwenden (antragLangtEinAm : Datum) : Anordnung := if Datum.le jaenner2015 antragLangtEinAm then .angeordnet else .nichtAngeordnet

/-- **RS0130558 (zu § 48f Abs 1 und 3):** In einem am 1. Jänner 2015 noch nicht rechtskräftig abgeschlossenen Gerichtsverfahren richtet sich eine erst nach dem 1. Jänner 2015 eingetretene
Verschlechterung des Gesundheitszustands samt der Veränderung im Ausmaß des Pflegebedarfs nach der ab 1. Jänner 2015 geltenden (‚neuen‘) Rechtslage.
@key p48f/abs1 -/
def neueRechtslageFuerVeraenderung (veraenderungEingetretenAm : Datum) (abschluss : Option Datum) : Anordnung :=
  if Datum.le jaenner2015 veraenderungEingetretenAm then
    match verfahrensstand jaenner2015 abschluss with
    | .nichtAbgeschlossen => .angeordnet
    | .abgeschlossenVorStichtag => .nichtAngeordnet
    | .amStichtagOffen => .offen
  else .nichtAngeordnet

/-- Welche Rechtslage für ein Pflegegeld der Stufe 1 oder 2 eines Kindes gilt (RL0000197). -/
inductive Rechtslage where
  /-- Die Rechtslage vor dem 1. Jänner 2011. -/
  | vor2011
  /-- Die Rechtslage vom 1. Jänner 2011 bis 31. Dezember 2014. -/
  | von2011Bis2014
  /-- Die Rechtslage ab dem 1. Jänner 2015. -/
  | ab2015
  deriving DecidableEq, Repr

/-- **RL0000197 (OLG-Entscheidung zu § 48b und § 48f):** Auch bei Neubemessung eines Pflegegeldes der Stufe 1 oder 2 eines Kindes aus Anlass der Vollendung des 15. Lebensjahres bleibt die im
ursprünglichen Gewährungszeitpunkt geltende (günstigere) Rechtslage maßgebend. Das Modell nimmt den Tag der rechtskräftigen Zuerkennung als ursprünglichen Gewährungszeitpunkt (Lesart, siehe Annahmen).
@key p48b/abs2/satz1 -/
def rechtslageBeiNeubemessungKind (zuerkanntRechtskraeftigAm : Datum) : Rechtslage :=
  if Datum.lt zuerkanntRechtskraeftigAm jaenner2011 then .vor2011
  else if Datum.lt zuerkanntRechtskraeftigAm jaenner2015 then .von2011Bis2014
  else .ab2015

/-! ## Sätze und Beispiele -/

/-- § 48a Abs 1: Antrag am 30. April 2009 (noch), am 1. Mai 2009 (nicht mehr); Voraussetzungen verneint: kein Beginn; offen: offen; Nicht-Bezieher: nichts. -/
theorem erhoehung2009_beispiele :
    erhoehungAb2009 true ⟨2009, 4, 30⟩ .ja = .ab ⟨2009, 1, 1⟩ ∧ erhoehungAb2009 true ⟨2009, 5, 1⟩ .ja = .nichtAngeordnet ∧
    erhoehungAb2009 true ⟨2009, 4, 30⟩ .nein = .nichtAngeordnet ∧ erhoehungAb2009 true ⟨2009, 4, 30⟩ .offen = .offen ∧
    erhoehungAb2009 false ⟨2009, 4, 30⟩ .ja = .nichtAngeordnet ∧ erhoehungAb2009 true ⟨2009, 1, 1⟩ .ja = .ab ⟨2009, 1, 1⟩ := by decide

/-- § 48a Abs 2: wie § 40 Abs 2. -/
theorem abs2_beispiele :
    ohneNeueUntersuchung48a .ja = .angeordnet ∧ ohneNeueUntersuchung48a .nein = .nichtAngeordnet ∧ ohneNeueUntersuchung48a .offen = .offen := by decide

/-- Bisheriges Recht in laufenden Verfahren: für den 31. Dezember 2008, 2010, 2014 ja; für den 1. Jänner danach nicht; Abschluss am Stichtag offen. -/
theorem bisheriges_recht_grenzen :
    bisherigesRecht2008 none ⟨2008, 12, 31⟩ = .angeordnet ∧ bisherigesRecht2008 none ⟨2009, 1, 1⟩ = .nichtAngeordnet ∧
    bisherigesRecht2008 (some ⟨2008, 12, 31⟩) ⟨2008, 12, 31⟩ = .nichtAngeordnet ∧ bisherigesRecht2008 (some ⟨2009, 1, 1⟩) ⟨2008, 12, 31⟩ = .offen ∧
    bisherigesRecht2010 none ⟨2010, 12, 31⟩ = .angeordnet ∧ bisherigesRecht2010 none ⟨2011, 1, 1⟩ = .nichtAngeordnet ∧
    bisherigesRecht2010 (some ⟨2011, 1, 1⟩) ⟨2010, 12, 31⟩ = .offen ∧
    bisherigesRecht2014 none ⟨2014, 12, 31⟩ = .angeordnet ∧ bisherigesRecht2014 none ⟨2015, 1, 1⟩ = .nichtAngeordnet ∧
    bisherigesRecht2014 (some ⟨2014, 12, 31⟩) ⟨2014, 12, 31⟩ = .nichtAngeordnet ∧ bisherigesRecht2014 (some ⟨2015, 1, 1⟩) ⟨2014, 12, 31⟩ = .offen := by decide

/-- ‚Gilt auch für gerichtliche Verfahren‘: für die genannten Absätze ja, für andere nicht geregelt (nicht `false`). -/
theorem gerichtlich_beispiele :
    gerichtlich48a 1 = some true ∧ gerichtlich48a 3 = some true ∧ gerichtlich48a 2 = none ∧ gerichtlich48a 4 = none ∧
    gerichtlich48b 1 = some true ∧ gerichtlich48b 2 = some true ∧ gerichtlich48b 3 = some true ∧ gerichtlich48b 4 = none ∧ gerichtlich48b 5 = none ∧
    gerichtlich48f 1 = some true ∧ gerichtlich48f 2 = some true ∧ gerichtlich48f 3 = none := by decide

/-- § 48b Abs 2 und § 48f Abs 2: Minderung wegen Rechtsänderung ohne wesentliche Veränderung unzulässig, auch bei Befristung (Satz 2, RS0129038); mit wesentlicher Veränderung steht die Norm nicht entgegen. -/
theorem minderung_beispiele :
    minderung2011 .rechtskraeftigZuerkannt true .nein = .unzulaessig ∧ minderung2011 .rechtskraeftigBefristet true .nein = .unzulaessig ∧
    minderung2011 .rechtskraeftigBefristet true .ja = .bedingungErfuellt ∧ minderung2011 .rechtskraeftigBefristet true .offen = .offen ∧
    minderung2011 .rechtskraeftigBefristet false .nein = .nichtErfasst ∧
    minderung2015 .rechtskraeftigBefristet true .nein = .unzulaessig ∧ minderung2015 .rechtskraeftigZuerkannt true .ja = .bedingungErfuellt ∧
    niedrigereEinstufung2011 .rechtskraeftigZuerkannt true .nein = .unzulaessig := by decide

/-- Laufende Verfahren: eingeleitet am 31. Dezember 2010 (erfasst), am 1. Jänner 2011 (nicht); abgeschlossen am 31. Dezember 2010: nicht erfasst. -/
theorem minderung_verfahren_beispiele :
    minderung2011 (.verfahren ⟨2010, 12, 31⟩ none) true .nein = .unzulaessig ∧ minderung2011 (.verfahren ⟨2011, 1, 1⟩ none) true .nein = .nichtErfasst ∧
    minderung2011 (.verfahren ⟨2010, 12, 31⟩ (some ⟨2010, 12, 31⟩)) true .nein = .nichtErfasst ∧
    minderung2015 (.verfahren ⟨2014, 12, 31⟩ none) true .nein = .unzulaessig ∧ minderung2015 (.verfahren ⟨2015, 1, 1⟩ none) true .nein = .nichtErfasst := by decide

/-- § 48f Abs 2 Satz 2 und RS0129140: Nach altem Recht liegt Stufe 1 vor, bisher Stufe 2: Die Veränderung ist wesentlich, das Pflegegeld wird nicht entzogen, sondern in Stufe 1 weitergewährt; nach
altem Recht weiter Stufe 2: nicht wesentlich, bisherige Stufe bleibt; nach altem Recht höher: bisherige Stufe bleibt; nach altem Recht keine Stufe: Entziehung nach altem Recht. -/
theorem wesentlich_und_stufe :
    wesentlichNachAltemRecht .s2 .s1 = .ja ∧ wesentlichNachAltemRecht .s2 .s2 = .nein ∧ wesentlichNachAltemRecht .s2 .s3 = .nein ∧ wesentlichNachAltemRecht .s2 .keine = .ja ∧
    stufeNachVerschlechterungsverbot .s2 .s1 = .s1 ∧ stufeNachVerschlechterungsverbot .s2 .s2 = .s2 ∧ stufeNachVerschlechterungsverbot .s2 .s3 = .s2 ∧
    stufeNachVerschlechterungsverbot .s2 .keine = .keine := by decide

/-- Die Stufe nach dem Verschlechterungsverbot liegt nie über der bisherigen Stufe (kein Anstieg durch die Norm). -/
theorem stufe_nie_hoeher (a b : Stufe) : (stufeNachVerschlechterungsverbot a b).nr ≤ a.nr := by
  unfold stufeNachVerschlechterungsverbot
  split <;> omega

/-- § 48b Abs 5 und § 48d Abs 1: Vorschuss nur für den Personenkreis; Dezemberbetrag; spätestens 1. Jänner des Folgejahres; § 12 bei § 48d ausgenommen, bei § 48b nicht. -/
theorem vorschuss_beispiele :
    vorschuss2011 true ⟨true, true, 60000⟩ = some 60000 ∧ vorschuss2011 false ⟨true, true, 60000⟩ = none ∧ vorschuss2011 true ⟨true, false, 60000⟩ = none ∧
    vorschuss2013 true ⟨true, true, 70000⟩ = some 70000 ∧ vorschuss2013 false ⟨true, true, 70000⟩ = none ∧
    spaetestensFluessig2011 = ⟨2012, 1, 1⟩ ∧ spaetestensFluessig2013 = ⟨2014, 1, 1⟩ ∧
    erloeschensmonat2011 (some 60000) 25000 = 60000 ∧ erloeschensmonat2011 none 25000 = 25000 ∧
    erloeschensmonat2013 (some 70000) 90000 = 70000 ∧ erloeschensmonat2013 none 90000 = 90000 ∧
    giltFuerVorschuss2011 12 = .angeordnet ∧ giltFuerVorschuss2013 12 = .nichtAngeordnet ∧ giltFuerVorschuss2013 13 = .angeordnet := by decide

/-- § 48d Abs 1 Satz 5: § 21c Abs 6 tritt mit Ablauf des 31. Dezember 2017 außer Kraft: am 31. Dezember 2017 noch nicht, am 1. Jänner 2018 ja. -/
theorem ausserkraft21c_grenzen :
    abs6Ausser21cKraft ⟨2017, 12, 30⟩ = .nichtAngeordnet ∧ abs6Ausser21cKraft ⟨2017, 12, 31⟩ = .nichtAngeordnet ∧ abs6Ausser21cKraft ⟨2018, 1, 1⟩ = .angeordnet := by decide

/-- § 48d Abs 2 und § 48e: Beginn am Tag davor, am Tag und am Tag danach. -/
theorem karenz_grenzen :
    abschnitt3bAnzuwenden ⟨2013, 12, 31⟩ = false ∧ abschnitt3bAnzuwenden ⟨2014, 1, 1⟩ = true ∧ abschnitt3bAnzuwenden ⟨2014, 1, 2⟩ = true ∧
    abs3aAnzuwenden ⟨2014, 6, 30⟩ = false ∧ abs3aAnzuwenden ⟨2014, 7, 1⟩ = true ∧ abs3aAnzuwenden ⟨2014, 7, 2⟩ = true := by decide

/-- § 48f Abs 4: Antrag am 31. Dezember 2014 (nichts angeordnet), am 1. Jänner 2015 und danach (§ 3a Abs 1 neu). -/
theorem abs4_grenzen :
    abs3aAbs1Anzuwenden ⟨2014, 12, 31⟩ = .nichtAngeordnet ∧ abs3aAbs1Anzuwenden ⟨2015, 1, 1⟩ = .angeordnet ∧ abs3aAbs1Anzuwenden ⟨2015, 1, 2⟩ = .angeordnet := by decide

/-- RS0130558: Eine Verschlechterung ab 1. Jänner 2015 im offenen Verfahren folgt dem neuen Recht; am 31. Dezember 2014 nicht; Verfahren abgeschlossen vor dem Stichtag: nichts. Dagegen ordnet § 48f Abs 1
für die Zeit bis 31. Dezember 2014 das bisherige Recht an. -/
theorem rs0130558_beispiele :
    neueRechtslageFuerVeraenderung ⟨2015, 1, 1⟩ none = .angeordnet ∧ neueRechtslageFuerVeraenderung ⟨2014, 12, 31⟩ none = .nichtAngeordnet ∧
    neueRechtslageFuerVeraenderung ⟨2015, 3, 1⟩ (some ⟨2014, 12, 31⟩) = .nichtAngeordnet ∧ neueRechtslageFuerVeraenderung ⟨2015, 3, 1⟩ (some ⟨2015, 1, 1⟩) = .offen ∧
    bisherigesRecht2014 none ⟨2014, 12, 31⟩ = .angeordnet := by decide

/-- RL0000197: Maßgebend ist die Rechtslage zum Zeitpunkt der Zuerkennung: vor 2011, 2011 bis 2014, ab 2015; Randtage. -/
theorem rechtslage_kind_grenzen :
    rechtslageBeiNeubemessungKind ⟨2010, 12, 31⟩ = .vor2011 ∧ rechtslageBeiNeubemessungKind ⟨2011, 1, 1⟩ = .von2011Bis2014 ∧
    rechtslageBeiNeubemessungKind ⟨2014, 12, 31⟩ = .von2011Bis2014 ∧ rechtslageBeiNeubemessungKind ⟨2015, 1, 1⟩ = .ab2015 := by decide

end AustrianLawLean.BPGG.UebergangNovellenBPGG
