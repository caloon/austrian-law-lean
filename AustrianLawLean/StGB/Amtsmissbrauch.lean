import AustrianLawLean.Grundlagen.Wertung

/-!
# Missbrauch der Amtsgewalt und weitere Amtsdelikte des Beamten (§§ 302, 303, 310, 311, 313 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgefragt am 15. Dezember 2026), CC BY 4.0. Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 302 (`NOR40140764`), § 303 (`NOR40173737`), § 310 (`NOR40270789`), § 311 (`NOR12029861`), § 313 (`NOR12029863`).

Das Modul prüft die Sonderdelikte des Beamten aus dem Zweiundzwanzigsten Abschnitt, soweit sie nicht Korruption oder Misshandlung von Gefangenen betreffen (siehe `Korruption` und `Gefangenenmisshandlung`): Missbrauch der Amtsgewalt (§ 302, Freiheitsstrafe von sechs Monaten bis zu fünf Jahren, mit Qualifikation bis zu zehn Jahren bei Auslandsbezug oder einem Schaden über 50 000 Euro), die fahrlässige Verletzung der Freiheit der Person oder des Hausrechts (§ 303), die Verletzung einer Pflicht zur Geheimhaltung (§ 310), die falsche Beurkundung im Amt (§ 311) und die Strafschärfung bei Ausnützung der Amtsstellung (§ 313, Höchstmaß um die Hälfte, höchstens 20 Jahre). Geld in Cent. Das Ergebnis trennt Tatbestand nicht erfüllt, nach anderer Norm, strafbar mit Rahmen und offen; „Tatbestand nicht erfüllt“ ist nie „straflos“.

Zitate (je Absatz wörtlich, RIS, CC BY 4.0):
* **§ 302 Abs 1 StGB:** „Ein Beamter, der mit dem Vorsatz, dadurch einen anderen an seinen Rechten zu schädigen, seine Befugnis, im Namen des Bundes, eines Landes, eines Gemeindeverbandes, einer Gemeinde oder einer anderen Person des öffentlichen Rechtes als deren Organ in Vollziehung der Gesetze Amtsgeschäfte vorzunehmen, wissentlich mißbraucht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 302 Abs 2 StGB:** „Wer die Tat bei der Führung eines Amtsgeschäfts mit einer fremden Macht oder einer über- oder zwischenstaatlichen Einrichtung begeht, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen. Ebenso ist zu bestrafen, wer durch die Tat einen 50 000 Euro übersteigenden Schaden herbeiführt.“
* **§ 303 StGB:** „Ein Beamter, der grob fahrlässig (§ 6 Abs. 3) durch eine gesetzwidrige Beeinträchtigung oder Entziehung der persönlichen Freiheit oder durch eine gesetzwidrige Hausdurchsuchung einen anderen an seinen Rechten schädigt, ist mit Freiheitsstrafe bis zu drei Monaten oder mit Geldstrafe bis zu 180 Tagessätzen zu bestrafen.“
* **§ 310 Abs 1 StGB:** „Ein Beamter oder ehemaliger Beamter, der eine ihm ausschließlich kraft seines Amtes anvertraute oder zugänglich gewordene Tatsache offenbart oder verwertet, obwohl er zu deren Geheimhaltung gesetzlich verpflichtet ist, und dadurch ein öffentliches oder ein überwiegendes berechtigtes privates Interesse im Sinn von § 6 Abs. 1 des Informationsfreiheitsgesetzes – IFG, BGBl. I Nr. 5/2024 , in der jeweils geltenden Fassung, gefährdet, ist, wenn die Tat nicht nach einer anderen Bestimmung mit strengerer Strafe bedroht ist, mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 310 Abs 2a StGB:** „Ebenso ist zu bestrafen, wer - sei es auch nach seinem Ausscheiden aus dem Amt oder Dienstverhältnis - als Organwalter oder Bediensteter des Europäischen Polizeiamtes (Europol), als Verbindungsbeamter oder als zur Geheimhaltung besonders Verpflichteter (Art. 32 Abs. 2 des Europol-Übereinkommens, BGBl. III Nr. 123/1998 ) eine Tatsache oder Angelegenheit offenbart oder verwertet, die ihm ausschließlich kraft seines Amtes oder seiner Tätigkeit zugänglich geworden ist und deren Offenbarung oder Verwertung geeignet ist, ein öffentliches oder ein berechtigtes privates Interesse zu verletzen.“
* **§ 310 Abs 3 StGB:** „Betrifft die Offenbarung nach Abs. 1 oder Abs. 2a verfassungsgefährdende Tatsachen (§ 252 Abs. 3), so ist der Täter nur zu bestrafen, wenn er in der Absicht handelt, private Interessen zu verletzen oder der Republik Österreich einen Nachteil zuzufügen. Die irrtümliche Annahme verfassungsgefährdender Tatsachen befreit den Täter nicht von Strafe.“
* **§ 311 StGB:** „Ein Beamter, der in einer öffentlichen Urkunde, deren Ausstellung in den Bereich seines Amtes fällt, ein Recht, ein Rechtsverhältnis oder eine Tatsache fälschlich beurkundet oder der an einer Sache ein öffentliches Beglaubigungszeichen, dessen Anbringung in den Bereich seines Amtes fällt, fälschlich anbringt, ist, wenn er mit dem Vorsatz handelt, daß die Urkunde im Rechtsverkehr zum Beweis des Rechtes, des Rechtsverhältnisses oder der Tatsache gebraucht oder die Sache im Rechtsverkehr gebraucht werde, wenn die Tat nicht nach § 302 mit Strafe bedroht ist, mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 313 StGB:** „Wird eine auch sonst mit Strafe bedrohte vorsätzliche Handlung von einem Beamten unter Ausnützung der ihm durch seine Amtstätigkeit gebotenen Gelegenheit begangen, so kann bei ihm das Höchstmaß der angedrohten Freiheitsstrafe oder Geldstrafe um die Hälfte überschritten werden. Doch darf die zeitliche Freiheitsstrafe die Dauer von zwanzig Jahren nicht überschreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 302 (371 Treffer), § 303 (2 Treffer), § 310 (30 Treffer), § 311 (52 Treffer), § 313 (25 Treffer); bei § 302, § 310, § 311 und § 313 sind mehr als zehn Treffer vorhanden, die übrigen nicht gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 302, OGH **RS0096141** (`ECLI:AT:OGH0002:1978:RS0096141`): »Das zu schädigende Recht muss nicht ein Vermögensrecht betreffen, sondern kann auch in der Schädigung eines konkreten öffentlichen Rechtes bestehen«. Wertung `Tat302.rechtGeschaedigt`.
* § 302, OGH **RS0096270** (`ECLI:AT:OGH0002:1978:RS0096270`): »Schädigung allgemeiner staatlicher Kontrollrechte oder Aufsichtsrechte genügt nicht für § 302 StGB.« Begrenzt `Tat302.rechtGeschaedigt` (Einschränkung gegenüber dem weiten Wort „Rechte“).
* § 302, OGH **RS0096721** (`ECLI:AT:OGH0002:1978:RS0096721`): Als konkretes, von § 302 geschütztes Recht des Staates gelte, die Ausgabe von Begutachtungsplaketten (§ 57a KFG) »von der vorangehenden Überprüfung des Kraftfahrzeuges abhängig zu machen«, unabhängig von der tatsächlichen Betriebssicherheit. Ein Anwendungsbeispiel zu `Tat302.rechtGeschaedigt`.
* § 302, OGH **RS0129855** (`ECLI:AT:OGH0002:2015:RS0129855`): Schreibe das Gesetz vor, »in welcher Weise der Beamte diese Befugnis (aktiv) auszuüben hat«, könne »ein tatbildlicher (also vorsätzlicher) Fehlgebrauch gerade auch in der Nichterfüllung dieser Handlungspflichten liegen.« Der Missbrauch (`Tat302.missbrauch`) kann also in einem Unterlassen liegen.
* § 302, OGH **RS0121981** (`ECLI:AT:OGH0002:2007:RS0121981`): »Seit der Einführung der Schadensqualifikation des § 302 Abs 2 zweiter Satz StGB durch BGBl I 2001/130 gilt für Amtsmissbrauch der Zusammenrechnungsgrundsatz nach § 29 StGB.« Das Modell rechnet die Schäden mehrerer Taten zusammen (`summeSchaeden`).
* § 302, OGH **RS0090968** (`ECLI:AT:OGH0002:1989:RS0090968`): Beim Zusammentreffen eines echten Sonderdelikts mit einem allgemein strafbaren Delikt verdränge ersteres das letztere nur dann, wenn sich das allgemeine Delikt »wenigstens phasenweise als Ausübung der (damit missbrauchten) Befugnis zur Vornahme von Amtsgeschäften darstellt und es außerdem nicht strenger strafbedroht ist«. Konkurrenz, nicht modelliert.
* § 302, OGH **RS0108964** (`ECLI:AT:OGH0002:1997:RS0108964`): Für die Strafbarkeit als Bestimmung zum Amtsmissbrauch müsse der Bestimmende es »für gewiss« halten, der Beamte werde bei bestimmungsgemäßem Verhalten zumindest vorsätzlich seine Befugnis missbrauchen. Beteiligung (§ 12), nicht modelliert.
* § 303, OGH **RS0130985** (`ECLI:AT:OGH0002:2016:RS0130985`): »Tatbildlicher Erfolg ist mit anderen Worten bloß bei Nichtvorliegen der materiellen Haftvoraussetzungen zur Tatzeit gegeben.« Der Erfolg besteht nur in der Schädigung des Rechts auf persönliche Freiheit oder des Hausrechts; Wertung `Tat303.geschaedigt`.
* § 303, OGH **RS0114880** (`ECLI:AT:OGH0002:2001:RS0114880`): »Der bedingt vorsätzlich die Freiheit entziehende Beamte ist nicht wegen § 303 StGB, sondern nach § 99 StGB in Verbindung mit § 313 StGB zu bestrafen.« Im Modell der Ausgang `nachAndererNorm` (Feld `Tat303.vorsaetzlich`).
* § 310, OGH **RS0142747** (`ECLI:AT:OGH0002:2025:RS0142747`): »Kraft seines Amtes anvertraut wird einem Beamten ein Geheimnis, das ihm durch seine amtliche Stellung zur Kenntnis gelangt, zugänglich wird es ihm, wenn er sich durch Ausnützung seiner amtlichen Stellung (rechtmäßig oder rechtswidrig) von diesem Kenntnis verschafft.« Wertung `Tat310.kraftAmtes`.
* § 310, OGH **RS0054107** (`ECLI:AT:OGH0002:1994:RS0054107`): Dem § 310 Abs 1 liege ein »"materieller" und demzufolge "relativer Geheimnisbegriff"« zugrunde; geschützt seien nur Geheimnisse, an deren Wahrung ein schutzwürdiges Interesse besteht. Wertung `Tat310.interesseGefaehrdet`.
* § 310, OGH **RS0096260** (`ECLI:AT:OGH0002:1982:RS0096260`): »Offenbarung gegenüber einer einzigen Person, der das Geheimnis nicht (als sicher) bekannt war, genügt.« Wertung `Tat310.offenbartOderVerwertet`.
* § 310, OGH **RS0142744** (`ECLI:AT:OGH0002:2025:RS0142744`): »Dass ein Journalist bereits Kenntnis von geheimzuhaltenden Informationen erlangt hat, nimmt diesen noch nicht den Geheimnischarakter«. Ebenfalls `Tat310.offenbartOderVerwertet`.
* § 310, OGH **RS0096258** (`ECLI:AT:OGH0002:1980:RS0096258`): »Die abstrakte Eignung der Offenbarung oder Verwertung, ein öffentliches Interesse zu verletzen, genügt.« Ob dieser Rechtssatz auf die Fassung des Abs 1 seit dem IFG (BGBl. I Nr. 5/2024: „und dadurch ein öffentliches oder ein überwiegendes berechtigtes privates Interesse … gefährdet“) übertragbar ist, wurde nicht gelesen (Wortlautfrage unten).
* § 310, OGH **RS0133513** (`ECLI:AT:OGH0002:2021:RS0133513`): »Der Tatbestand erfordert eine – hinsichtlich der zugrunde liegenden tatsächlichen Umstände vom Vorsatz umfasste – Eignung der tatbildlichen Handlung, ein öffentliches oder ein berechtigtes privates Interesse zu verletzen.« Zu Abs 2a und zum Vorsatz; Wertung `Tat310.vorsatz`.
* § 310, OGH **RS0096646** (`ECLI:AT:OGH0002:1979:RS0096646`): »Die bloße Verletzung der Geheimhaltungspflicht durch einen Beamten ist nicht nach § 302 StGB, sondern nach § 310 StGB zu ahnden«. Abgrenzung; das Modell prüft § 302 und § 310 getrennt.
* § 311, OGH **RS0095967** (`ECLI:AT:OGH0002:1982:RS0095967`): Nicht jede von einem Beamten amtlich ausgestellte Urkunde sei eine „öffentliche“, sondern nur eine, der »erhöhte Bestandsgarantie (Beweisgarantie)« zukomme. Wertung `Tat311.oeffentlicheUrkunde`.
* § 311, OGH **RS0096420** (`ECLI:AT:OGH0002:1980:RS0096420`): »Der falschen Beurkundung nach § 311 StGB macht sich ein Beamter (nur) dann schuldig, wenn er fälschlich eine den Anfordernissen des § 74 Z 7 StGB entsprechende Urkunde (Absichtsurkunde) schafft.« Ebenfalls `Tat311.oeffentlicheUrkunde`.
* § 311, OGH **RS0096281** (`ECLI:AT:OGH0002:1995:RS0096281`): § 311 setze voraus, dass die fälschliche Beurkundung von einem Beamten erfolge, in dessen Amtsbereich »die Ausstellung der Urkunde fällt, der mithin funktionell zuständig ist«. Wertung `Tat311.amtsbereich`.
* § 311, OGH **RS0133109** (`ECLI:AT:OGH0002:2020:RS0133109`): »Echte Realkonkurrenz zwischen § 302 StGB und § 311 StGB ist möglich.« Konkurrenz, nicht modelliert; das Modell lässt § 311 nur zurücktreten, wenn die Tat „nach § 302 mit Strafe bedroht ist“ (Wertung `nach302Bedroht`).
* § 313, OGH **RS0091345** (`ECLI:AT:OGH0002:1977:RS0091345`): »§ 313 StGB kann rechtlich nicht anders verstanden werden als § 39 StGB: nämlich als eine bloß fakultativ anzuwendende Strafbemessungsvorschrift.« Daher liefert das Modell eine Obergrenze (`erweitertesHoechstmass`), keinen neuen Strafsatz.
* § 313, OGH **RS0112621** (`ECLI:AT:OGH0002:1999:RS0112621`): § 313 sei eine fakultative Strafbemessungsvorschrift, »die keine Veränderung der gesetzlichen Strafsätze bewirkt, sondern nur dem Gericht die Möglichkeit einräumt, den jeweiligen gesetzlichen Strafrahmen um die Hälfte zu überschreiten«.
* § 313, OGH **RS0096374** (`ECLI:AT:OGH0002:1990:RS0096374`): »Das Handeln eines Beamten im Rahmen der Privatwirtschaftsverwaltung steht der Anwendung des § 313 StGB keineswegs entgegen.«
* § 313, OGH **RS0125293** (`ECLI:AT:OGH0002:2009:RS0125293`): »§§ 28 f StGB nachgelagerte Umstände - wie §§ 39 und 313 StGB - sind für die Anwendung von §§ 17, 21, 37, 57 StGB und § 191 StPO ohne Bedeutung.« Das Modell hat deshalb kein Feld, das § 313 auf die Einteilung nach § 17 wirken ließe.
* § 313, OGH **RS0132029** (`ECLI:AT:OGH0002:2018:RS0132029`): Der Umstand könne auch ohne Gebrauch der Strafschärfungsmöglichkeit »im Rahmen allgemeiner Strafbemessungserwägungen (§ 32 Abs 3 StGB) zu seinem Nachteil berücksichtigt werden.« Strafbemessung, nicht modelliert.
* Gelesen, nicht eingearbeitet (Verfahrensrecht, Konkurrenz, Randfragen): § 302 RS0095844 (Altrecht § 101 StG), RS0131652 (Anzeigepflicht nach § 78 StPO), RS0132829 (Verjährung je Tat); § 310 RS0126993 (Abgrenzung zu § 302 bei Abfragen), RS0133924, RS0133514 (Eignung und Tatbildirrtum, im Modell bei `vorsatz`); § 311 RS0130808, RS0095527, RS0095536, RS0096220, RS0133110, RS0052590; § 313 RS0125294, RS0111831, RS0096388, RS0096380, RS0096828 (Verleumdung, siehe `Verleumdung`).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 310 Abs 1 verlangt, dass die Tat ein Interesse „gefährdet“ (Fassung mit IFG); Abs 2a verlangt, dass die Offenbarung „geeignet ist“, ein Interesse „zu verletzen“. RS0096258 sagt für die Eignung »die abstrakte Eignung … genügt«. Das Modell führt beides als eine Wertung (`Tat310.interesseGefaehrdet`) und entscheidet nicht, ob „gefährdet“ in Abs 1 dasselbe verlangt wie „geeignet“ in Abs 2a.
* § 302 Abs 1 setzt „Wissentlichkeit“ beim Missbrauch und „Vorsatz“ bei der Schädigung voraus; das Modell führt beides getrennt (`Tat302.missbrauch` mit „wissentlich“ im Feldtext, `Tat302.schaedigungsvorsatz`).
* § 313: Der Text sagt „um die Hälfte überschritten werden“; bei ungeraden Monatszahlen ist die Hälfte nicht ganzzahlig; das Modell rundet auf ganze Monate ab (Annahme unten).

## Befunde

* **Schaden zählt zusammen und streng (`schaden_grenze`, `zusammenrechnung_hebt`):** Genau 50 000 Euro (5 000 000 Cent) bleiben im ersten Strafsatz, ein Cent mehr führt zu einem bis zehn Jahren; mehrere Schäden werden nach § 29 (RS0121981) addiert, zwei Schäden zu je 30 000 Euro überschreiten die Grenze.
* **Tatbestand vor Rahmen (`feststehend_vor_offen`):** Ein feststehender Mangel (kein Beamter, kein Schädigungsvorsatz, kein Missbrauch) gibt `keinTatbestand`, auch wenn eine andere Wertung offen ist.
* **§ 303 tritt hinter vorsätzliche Freiheitsentziehung zurück (`bedingter_vorsatz_nach_anderer_norm`):** Bei bedingtem Vorsatz verweist RS0114880 auf § 99 iVm § 313; das Modell liefert `nachAndererNorm`, und zwar vor der Prüfung der groben Fahrlässigkeit. Für die Hausdurchsuchung gibt es keinen Beleg; das Ergebnis bleibt bei Vorsatz `offen`.
* **Irrtum über verfassungsgefährdende Tatsachen hilft nicht (`irrtum_ohne_wirkung_beispiele`):** Abs 3 Satz 2: Die irrtümliche Annahme ändert das Ergebnis von § 310 nicht; maßgebend ist, ob die Tatsache tatsächlich verfassungsgefährdend ist. Das Modell hat dafür kein Feld.
* **§ 313 überschreitet höchstens bis 20 Jahre (`schaerfung_grenze`, `schaerfung_hoechstens_zwanzig`):** 60 Monate werden 90, 180 Monate nicht 270, sondern 240.

**Annahmen:**
* Wertungen (Beamter, Vorsatz, Schädigung, gesetzwidrig, Urkunde, Interesse) sind offen, solange der Aufrufer sie nicht entscheidet; `.strafbar` setzt ausdrücklich alle ein. Wer Beamter ist (§ 74 Abs 1 Z 4), steht in einem anderen Paket und ist hier eine Wertung.
* Rahmen in ganzen Monaten; Geldstrafe nur, wo das Gesetz sie nennt (§ 303: 180 Tagessätze).
* § 313: Das Höchstmaß der Freiheitsstrafe in Monaten wird mit drei multipliziert und durch zwei geteilt (abgerundet), dann auf 240 Monate begrenzt; lebenslange Strafdrohungen erweitert § 313 nicht („zeitliche Freiheitsstrafe“), sie sind hier kein Eingang. Die Geldstrafe (Tagessätze) wird ebenso um die Hälfte erweitert.

## Nicht modelliert

* Beteiligung am Amtsmissbrauch (§ 12 StGB, RS0108964), Konkurrenzen (RS0090968, RS0133109, § 99 iVm § 313), Verjährung, Strafbemessung im Einzelnen (§ 32 StGB), der Beamtenbegriff (§ 74), die Verweise auf § 252 Abs 3, § 6 Abs 1 IFG und das Europol-Übereinkommen als Inhalt (die Wertungen führt der Aufrufer).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 302, 303, 310, 311, 313 StGB (Amtsmissbrauch, fahrlässige Verletzung, Geheimnisverrat, falsche Beurkundung, Schärfung), OGH RS0052590, RS0054107, RS0090968, RS0091345, RS0095527, RS0095536, RS0095844, RS0095967, RS0096141, RS0096220, RS0096258, RS0096260, RS0096270, RS0096281, RS0096374, RS0096380, RS0096388, RS0096420, RS0096646, RS0096721, RS0096828, RS0108964, RS0111831, RS0112621, RS0114880, RS0121981, RS0125293, RS0125294, RS0126993, RS0129855, RS0130808, RS0130985, RS0131652, RS0132029, RS0132829, RS0133109, RS0133110, RS0133513, RS0133514, RS0133924, RS0142744, RS0142747 | `schaden_grenze`, `zusammenrechnung_hebt`, `feststehend_vor_offen`, `bedingter_vorsatz_nach_anderer_norm`, `abs3_beispiele`, `irrtum_ohne_wirkung_beispiele`, `schaerfung_grenze`, `schaerfung_hoechstens_zwanzig`

namespace AustrianLawLean.StGB.Amtsmissbrauch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafrahmen (lokal, schmal): Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0: keine besondere Untergrenze). -/
  vonMonate : Nat
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen (`none`: keine Geldstrafe angedroht). -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Amtsdelikte dieses Moduls. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (nie „straflos“). -/
  | keinTatbestand
  /-- Die Tat ist nach einer anderen Norm zu bestrafen. -/
  | nachAndererNorm
  /-- Strafbar mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Grenze der Schadensqualifikation in § 302 Abs 2 zweiter Satz: 50 000 Euro, in Cent. -/
def schadensgrenzeCent : Nat := 5000000

/-- § 29 StGB (RS0121981): Bei mehreren Taten gilt die Summe der Schadensbeträge (in Cent).
    @key p302/abs2/satz2 -/
def summeSchaeden (schaeden : List Nat) : Nat := schaeden.foldl (· + ·) 0

/-- Sachverhalt zu § 302. -/
structure Tat302 where
  /-- Der Täter ist Beamter (§ 74 Abs 1 Z 4; Wertung). -/
  beamter : Wertung := .offen
  /-- Der Täter missbraucht wissentlich seine Befugnis, im Namen einer Gebietskörperschaft oder einer anderen Person des öffentlichen Rechts als deren Organ in Vollziehung der Gesetze
      Amtsgeschäfte vorzunehmen (auch durch Unterlassen, RS0129855; Wertung). -/
  missbrauch : Wertung := .offen
  /-- Der Täter handelt mit dem Vorsatz, dadurch einen anderen an seinen Rechten zu schädigen (Wertung). -/
  schaedigungsvorsatz : Wertung := .offen
  /-- Das Recht, das geschädigt werden soll, ist ein konkretes (Vermögens- oder konkretes öffentliches) Recht, nicht ein bloß allgemeines Kontroll- oder Aufsichtsrecht (RS0096141, RS0096270; Wertung). -/
  rechtGeschaedigt : Wertung := .offen
  /-- Die Tat wird bei der Führung eines Amtsgeschäfts mit einer fremden Macht oder einer über- oder zwischenstaatlichen Einrichtung begangen (Tatsache). -/
  mitFremderMacht : Bool
  /-- Die durch die Taten herbeigeführten Schäden in Cent (bei mehreren Taten nach § 29 zusammenzurechnen). -/
  schaeden : List Nat
  deriving DecidableEq, Repr

/-- Strafrahmen von § 302 Abs 1: sechs Monate bis zu fünf Jahren; Abs 2: ein bis zu zehn Jahren. -/
def rahmen302 (qualifiziert : Bool) : Rahmen :=
  if qualifiziert then ⟨12, 120, none⟩ else ⟨6, 60, none⟩

/-- § 302: Tatbestand (Beamter, Missbrauch, Schädigungsvorsatz, geschütztes Recht), dann Abs 2 (Auslandsbezug oder Summe der Schäden über 50 000 Euro), sonst Abs 1.
    @key p302/abs1, p302/abs2/satz1, p302/abs2/satz2 -/
def beurteile302 (t : Tat302) : Ergebnis :=
  match und (und t.beamter t.missbrauch) (und t.schaedigungsvorsatz t.rechtGeschaedigt) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja => .strafbar (rahmen302 (t.mitFremderMacht || decide (schadensgrenzeCent < summeSchaeden t.schaeden)))

/-- Ein Sachverhalt, in dem § 302 Abs 1 erfüllt ist, ohne Schaden und ohne Auslandsbezug (Beispiel). -/
def muster302 : Tat302 :=
  { beamter := .ja, missbrauch := .ja, schaedigungsvorsatz := .ja, rechtGeschaedigt := .ja, mitFremderMacht := false, schaeden := [] }

/-- Befund (§ 302, alle Ausgänge). -/
theorem beispiele302 :
    beurteile302 muster302 = .strafbar ⟨6, 60, none⟩ ∧
    beurteile302 { muster302 with mitFremderMacht := true } = .strafbar ⟨12, 120, none⟩ ∧
    beurteile302 { muster302 with schaeden := [5000001] } = .strafbar ⟨12, 120, none⟩ ∧
    beurteile302 { muster302 with beamter := .nein } = .keinTatbestand ∧
    beurteile302 { muster302 with missbrauch := .nein } = .keinTatbestand ∧
    beurteile302 { muster302 with schaedigungsvorsatz := .nein } = .keinTatbestand ∧
    beurteile302 { muster302 with rechtGeschaedigt := .nein } = .keinTatbestand ∧
    beurteile302 { muster302 with missbrauch := .offen } = .offen := by
  decide

/-- Befund (§ 302 Abs 2 Satz 2, Grenze): Genau 50 000 Euro (5 000 000 Cent) bleiben im ersten Strafsatz, ein Cent mehr nicht. -/
theorem schaden_grenze :
    beurteile302 { muster302 with schaeden := [5000000] } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile302 { muster302 with schaeden := [5000001] } = .strafbar ⟨12, 120, none⟩ := by
  decide

/-- Befund (§ 29, RS0121981): Zwei Schäden zu je 30 000 Euro überschreiten zusammen 50 000 Euro, einzeln nicht. -/
theorem zusammenrechnung_hebt :
    beurteile302 { muster302 with schaeden := [3000000] } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile302 { muster302 with schaeden := [3000000, 3000000] } = .strafbar ⟨12, 120, none⟩ := by
  decide

/-- **Satz (feststehend vor offen):** Steht fest, dass der Täter nicht Beamter ist, ist das Ergebnis `keinTatbestand`, auch wenn die übrigen Wertungen offen sind. -/
theorem feststehend_vor_offen (t : Tat302) (h : t.beamter = .nein) : beurteile302 t = .keinTatbestand := by
  unfold beurteile302
  simp [h, und]

/-- Nicht-Leerheit von `feststehend_vor_offen`: kein Beamter, alles andere offen. -/
example : beurteile302 { mitFremderMacht := false, schaeden := [], beamter := .nein } = .keinTatbestand := by decide

/-- Handlung nach § 303. -/
inductive Handlung303 where
  /-- Gesetzwidrige Beeinträchtigung oder Entziehung der persönlichen Freiheit. -/
  | freiheit
  /-- Gesetzwidrige Hausdurchsuchung. -/
  | hausdurchsuchung
  /-- Eine andere Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 303. -/
structure Tat303 where
  /-- Die Handlung. -/
  handlung : Handlung303
  /-- Der Täter ist Beamter (Wertung). -/
  beamter : Wertung := .offen
  /-- Die Handlung ist gesetzwidrig (Wertung). -/
  gesetzwidrig : Wertung := .offen
  /-- Der Täter handelt grob fahrlässig (§ 6 Abs 3; Wertung). -/
  grobFahrlaessig : Wertung := .offen
  /-- Ein anderer wird an seinen Rechten geschädigt: bei Freiheitsentziehung nur bei Nichtvorliegen der materiellen Haftvoraussetzungen (RS0130985; Wertung). -/
  geschaedigt : Wertung := .offen
  /-- Der Beamte handelte (auch nur bedingt) vorsätzlich (RS0114880 betrifft die Freiheitsentziehung: dann § 99 iVm § 313; für die Hausdurchsuchung ist nichts belegt; Wertung). -/
  vorsaetzlich : Wertung := .offen
  deriving DecidableEq, Repr

/-- Strafrahmen von § 303: Freiheitsstrafe bis zu drei Monaten oder Geldstrafe bis zu 180 Tagessätzen.
    @key p303/t1 -/
def rahmen303 : Rahmen := ⟨0, 3, some 180⟩

/-- § 303: Tatbestand (Handlung, Beamter, gesetzwidrig, grob fahrlässig, Schädigung); bei vorsätzlicher Freiheitsentziehung nach anderer Norm (RS0114880).
    @key p303/t1 -/
def beurteile303 (t : Tat303) : Ergebnis :=
  match und (ofBool (decide (t.handlung ≠ .andere))) (und t.beamter t.gesetzwidrig) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match t.vorsaetzlich with
    | ja =>
      match t.handlung with
      | .freiheit => .nachAndererNorm
      | _ => .offen
    | offen => .offen
    | nein =>
      match und t.grobFahrlaessig t.geschaedigt with
      | nein => .keinTatbestand
      | offen => .offen
      | ja => .strafbar rahmen303

/-- Ein Sachverhalt, in dem § 303 erfüllt ist (Beispiel). -/
def muster303 : Tat303 :=
  { handlung := .freiheit, beamter := .ja, gesetzwidrig := .ja, grobFahrlaessig := .ja, geschaedigt := .ja, vorsaetzlich := .nein }

/-- Befund (§ 303, alle Ausgänge). -/
theorem beispiele303 :
    beurteile303 muster303 = .strafbar ⟨0, 3, some 180⟩ ∧
    beurteile303 { muster303 with handlung := .hausdurchsuchung } = .strafbar ⟨0, 3, some 180⟩ ∧
    beurteile303 { muster303 with handlung := .andere } = .keinTatbestand ∧
    beurteile303 { muster303 with beamter := .nein } = .keinTatbestand ∧
    beurteile303 { muster303 with gesetzwidrig := .nein } = .keinTatbestand ∧
    beurteile303 { muster303 with grobFahrlaessig := .nein } = .keinTatbestand ∧
    beurteile303 { muster303 with geschaedigt := .nein } = .keinTatbestand ∧
    beurteile303 { muster303 with grobFahrlaessig := .offen } = .offen ∧
    beurteile303 { muster303 with vorsaetzlich := .offen } = .offen := by
  decide

/-- **Satz (bedingter Vorsatz, RS0114880):** Bei vorsätzlicher Freiheitsentziehung eines gesetzwidrig handelnden Beamten ist das Ergebnis `nachAndererNorm`, gleich wie grobe Fahrlässigkeit und Schädigung stehen; bei der Hausdurchsuchung wird nichts festgelegt (`offen`), weil dazu kein Beleg vorliegt. -/
theorem bedingter_vorsatz_nach_anderer_norm :
    beurteile303 { muster303 with vorsaetzlich := .ja } = .nachAndererNorm ∧
    beurteile303 { muster303 with vorsaetzlich := .ja, grobFahrlaessig := .nein, geschaedigt := .nein } = .nachAndererNorm ∧
    beurteile303 { muster303 with vorsaetzlich := .ja, handlung := .hausdurchsuchung } = .offen := by
  decide

/-- Täterkreis nach § 310. -/
inductive Taeter310 where
  /-- Beamter oder ehemaliger Beamter (Abs 1). -/
  | beamter
  /-- Organwalter, Bediensteter, Verbindungsbeamter oder besonders Verpflichteter von Europol, auch nach dem Ausscheiden (Abs 2a). -/
  | europol
  /-- Ein anderer Täter. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 310. -/
structure Tat310 where
  /-- Der Täter. -/
  taeter : Taeter310
  /-- Die Tatsache wurde ihm ausschließlich kraft seines Amtes anvertraut oder zugänglich (RS0142747; Wertung). -/
  kraftAmtes : Wertung := .offen
  /-- Er ist gesetzlich zur Geheimhaltung verpflichtet (Abs 1; Wertung). -/
  geheimhaltungspflicht : Wertung := .offen
  /-- Er offenbart oder verwertet die Tatsache (RS0096260, RS0142744; Wertung). -/
  offenbartOderVerwertet : Wertung := .offen
  /-- Das öffentliche oder überwiegende berechtigte private Interesse wird gefährdet (Abs 1) beziehungsweise die Handlung ist geeignet, es zu verletzen (Abs 2a; RS0054107, RS0096258; Wertung). -/
  interesseGefaehrdet : Wertung := .offen
  /-- Vorsatz, auch bezogen auf die Umstände der Eignung (RS0133513; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Tat ist nach einer anderen Bestimmung mit strengerer Strafe bedroht (Abs 1; Wertung). -/
  strengerBedroht : Wertung := .offen
  /-- Die Tatsache ist verfassungsgefährdend (§ 252 Abs 3; Wertung). -/
  verfassungsgefaehrdend : Wertung := .offen
  /-- Der Täter handelt in der Absicht, private Interessen zu verletzen oder der Republik Österreich einen Nachteil zuzufügen (Abs 3 Satz 1; Wertung). -/
  schaedigungsabsicht : Wertung := .offen
  deriving DecidableEq, Repr

/-- Strafrahmen von § 310: Freiheitsstrafe bis zu drei Jahren (Abs 1 und, mit „Ebenso“, Abs 2a), keine Geldstrafe.
    @key p310/abs1, p310/abs2a -/
def rahmen310 : Rahmen := ⟨0, 36, none⟩

/-- Abs 3: Betrifft die Offenbarung verfassungsgefährdende Tatsachen, ist der Täter nur zu bestrafen, wenn er in Schädigungsabsicht handelt (Satz 1); die irrtümliche Annahme befreit
    nicht (Satz 2): maßgebend ist nur das objektive Merkmal `verfassungsgefaehrdend`; ein Feld für die irrtümliche Annahme gibt es nicht. `ja`: die Voraussetzung der Strafbarkeit ist erfüllt.
    @key p310/abs3/satz1, p310/abs3/satz2 -/
def abs3Erfuellt (t : Tat310) : Wertung :=
  oder (nicht t.verfassungsgefaehrdend) t.schaedigungsabsicht

/-- § 310: Tatbestand (Täter, Kraft Amtes, Pflicht bei Abs 1, Offenbarung, Interesse, Vorsatz), Abs 3, dann bei Abs 1 die Subsidiarität, dann der Rahmen.
    @key p310/abs1, p310/abs2a -/
def beurteile310 (t : Tat310) : Ergebnis :=
  let pflicht : Wertung := match t.taeter with
    | .beamter => t.geheimhaltungspflicht
    | _ => ja
  match und (ofBool (decide (t.taeter ≠ .andere))) (und (und t.kraftAmtes pflicht) (und (und t.offenbartOderVerwertet t.interesseGefaehrdet) t.vorsatz)) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match abs3Erfuellt t with
    | nein => .keinTatbestand
    | offen => .offen
    | ja =>
      match t.taeter with
      | .beamter =>
        match t.strengerBedroht with
        | ja => .nachAndererNorm
        | offen => .offen
        | nein => .strafbar rahmen310
      | _ => .strafbar rahmen310

/-- Ein Sachverhalt, in dem § 310 Abs 1 erfüllt ist (Beispiel). -/
def muster310 : Tat310 :=
  { taeter := .beamter, kraftAmtes := .ja, geheimhaltungspflicht := .ja, offenbartOderVerwertet := .ja, interesseGefaehrdet := .ja, vorsatz := .ja,
    strengerBedroht := .nein, verfassungsgefaehrdend := .nein, schaedigungsabsicht := .nein }

/-- Befund (§ 310, alle Ausgänge). -/
theorem beispiele310 :
    beurteile310 muster310 = .strafbar ⟨0, 36, none⟩ ∧
    beurteile310 { muster310 with taeter := .europol, geheimhaltungspflicht := .nein } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile310 { muster310 with taeter := .andere } = .keinTatbestand ∧
    beurteile310 { muster310 with kraftAmtes := .nein } = .keinTatbestand ∧
    beurteile310 { muster310 with geheimhaltungspflicht := .nein } = .keinTatbestand ∧
    beurteile310 { muster310 with offenbartOderVerwertet := .nein } = .keinTatbestand ∧
    beurteile310 { muster310 with interesseGefaehrdet := .nein } = .keinTatbestand ∧
    beurteile310 { muster310 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile310 { muster310 with strengerBedroht := .ja } = .nachAndererNorm ∧
    beurteile310 { muster310 with strengerBedroht := .ja, taeter := .europol } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile310 { muster310 with interesseGefaehrdet := .offen } = .offen := by
  decide

/-- Befund (§ 310 Abs 3): Bei verfassungsgefährdender Tatsache nur mit Schädigungsabsicht strafbar (ohne Absicht kein Tatbestand), bei offener Absicht offen. -/
theorem abs3_beispiele :
    beurteile310 { muster310 with verfassungsgefaehrdend := .ja, schaedigungsabsicht := .nein } = .keinTatbestand ∧
    beurteile310 { muster310 with verfassungsgefaehrdend := .ja, schaedigungsabsicht := .ja } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile310 { muster310 with verfassungsgefaehrdend := .ja, schaedigungsabsicht := .offen } = .offen ∧
    beurteile310 { muster310 with verfassungsgefaehrdend := .offen, schaedigungsabsicht := .ja } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile310 { muster310 with verfassungsgefaehrdend := .offen, schaedigungsabsicht := .nein } = .offen := by
  decide

/-- Befund (§ 310 Abs 3 Satz 2): Nur die objektive Verfassungsgefährdung zählt. Ist die Tatsache nicht verfassungsgefährdend, bleibt der Täter strafbar, auch ohne Schädigungsabsicht (er mag sie irrtümlich für verfassungsgefährdend gehalten haben); ist sie es, braucht es die Absicht. -/
theorem irrtum_ohne_wirkung_beispiele :
    beurteile310 { muster310 with verfassungsgefaehrdend := .nein, schaedigungsabsicht := .nein } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile310 { muster310 with verfassungsgefaehrdend := .ja, schaedigungsabsicht := .nein } = .keinTatbestand := by
  decide

/-- Handlung nach § 311. -/
inductive Handlung311 where
  /-- In einer öffentlichen Urkunde ein Recht, ein Rechtsverhältnis oder eine Tatsache fälschlich beurkunden. -/
  | beurkunden
  /-- An einer Sache ein öffentliches Beglaubigungszeichen fälschlich anbringen. -/
  | beglaubigungszeichen
  /-- Eine andere Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 311. -/
structure Tat311 where
  /-- Die Handlung. -/
  handlung : Handlung311
  /-- Der Täter ist Beamter (Wertung). -/
  beamter : Wertung := .offen
  /-- Die Urkunde ist eine öffentliche Urkunde im Sinn des § 74 Z 7 (RS0095967, RS0096420; nur bei Beurkunden maßgebend; Wertung). -/
  oeffentlicheUrkunde : Wertung := .offen
  /-- Ausstellung der Urkunde oder Anbringung des Zeichens fällt in den Bereich seines Amtes (RS0096281; Wertung). -/
  amtsbereich : Wertung := .offen
  /-- Die Beurkundung oder Anbringung ist falsch (Wertung). -/
  falsch : Wertung := .offen
  /-- Vorsatz, dass die Urkunde im Rechtsverkehr zum Beweis oder die Sache im Rechtsverkehr gebraucht werde (Wertung). -/
  gebrauchsvorsatz : Wertung := .offen
  /-- Die Tat ist nach § 302 mit Strafe bedroht (Wertung). -/
  nach302Bedroht : Wertung := .offen
  deriving DecidableEq, Repr

/-- Strafrahmen von § 311: Freiheitsstrafe bis zu drei Jahren.
    @key p311/t1 -/
def rahmen311 : Rahmen := ⟨0, 36, none⟩

/-- § 311: Tatbestand, dann Subsidiarität gegenüber § 302, dann Rahmen.
    @key p311/t1 -/
def beurteile311 (t : Tat311) : Ergebnis :=
  let urkunde : Wertung := match t.handlung with
    | .beurkunden => t.oeffentlicheUrkunde
    | _ => ja
  match und (ofBool (decide (t.handlung ≠ .andere))) (und (und t.beamter urkunde) (und (und t.amtsbereich t.falsch) t.gebrauchsvorsatz)) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match t.nach302Bedroht with
    | ja => .nachAndererNorm
    | offen => .offen
    | nein => .strafbar rahmen311

/-- Ein Sachverhalt, in dem § 311 erfüllt ist (Beispiel). -/
def muster311 : Tat311 :=
  { handlung := .beurkunden, beamter := .ja, oeffentlicheUrkunde := .ja, amtsbereich := .ja, falsch := .ja, gebrauchsvorsatz := .ja, nach302Bedroht := .nein }

/-- Befund (§ 311, alle Ausgänge). -/
theorem beispiele311 :
    beurteile311 muster311 = .strafbar ⟨0, 36, none⟩ ∧
    beurteile311 { muster311 with handlung := .beglaubigungszeichen, oeffentlicheUrkunde := .nein } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile311 { muster311 with handlung := .andere } = .keinTatbestand ∧
    beurteile311 { muster311 with beamter := .nein } = .keinTatbestand ∧
    beurteile311 { muster311 with oeffentlicheUrkunde := .nein } = .keinTatbestand ∧
    beurteile311 { muster311 with amtsbereich := .nein } = .keinTatbestand ∧
    beurteile311 { muster311 with falsch := .nein } = .keinTatbestand ∧
    beurteile311 { muster311 with gebrauchsvorsatz := .nein } = .keinTatbestand ∧
    beurteile311 { muster311 with nach302Bedroht := .ja } = .nachAndererNorm ∧
    beurteile311 { muster311 with nach302Bedroht := .offen } = .offen := by
  decide

/-- § 313 Satz 2: Die zeitliche Freiheitsstrafe darf zwanzig Jahre (240 Monate) nicht überschreiten. -/
def grenzeMonate : Nat := 240

/-- § 313: Erweitertes Höchstmaß der zeitlichen Freiheitsstrafe in Monaten: um die Hälfte überschritten (abgerundet), höchstens 240 Monate.
    @key p313/t1/satz1, p313/t1/satz2 -/
def erweitertesHoechstmass (hoechstMonate : Nat) : Nat :=
  min (hoechstMonate + hoechstMonate / 2) grenzeMonate

/-- § 313 Satz 1: Auch das Höchstmaß der Geldstrafe (Tagessätze) kann um die Hälfte überschritten werden.
    @key p313/t1/satz1 -/
def erweitertesGeldHoechstmass (tagessaetze : Nat) : Nat := tagessaetze + tagessaetze / 2

/-- Ergebnis von § 313. -/
inductive Schaerfung where
  /-- § 313 ist nicht anwendbar (kein Beamter, keine Ausnützung, keine vorsätzliche Handlung). -/
  | nichtAnwendbar
  /-- Das Höchstmaß kann überschritten werden: neue Obergrenze in Monaten. -/
  | moeglich (monate : Nat)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 313: Anwendbar, wenn ein Beamter eine auch sonst mit Strafe bedrohte vorsätzliche Handlung unter Ausnützung der durch seine Amtstätigkeit gebotenen Gelegenheit begeht;
    fakultativ (RS0091345): Das Ergebnis nennt nur die mögliche Obergrenze.
    @key p313/t1/satz1 -/
def schaerfung313 (beamter vorsaetzlich ausgenutzt : Wertung) (hoechstMonate : Nat) : Schaerfung :=
  match und beamter (und vorsaetzlich ausgenutzt) with
  | nein => .nichtAnwendbar
  | offen => .offen
  | ja => .moeglich (erweitertesHoechstmass hoechstMonate)

/-- Befund (§ 313, Grenze): 60 Monate werden 90; 180 Monate würden 270, begrenzt auf 240; genau 160 Monate gäben 240. -/
theorem schaerfung_grenze :
    erweitertesHoechstmass 60 = 90 ∧
    erweitertesHoechstmass 180 = 240 ∧
    erweitertesHoechstmass 160 = 240 ∧
    erweitertesHoechstmass 159 = 238 ∧
    erweitertesGeldHoechstmass 360 = 540 := by
  decide

/-- Befund (§ 313, Ausgänge): Bei Ausnützung der Amtsstellung gilt die erweiterte Obergrenze für die Freiheitsstrafe (hier 180 Monate gleich 240, nicht 270 wie bei der Geldstrafe); sonst nicht anwendbar oder offen. -/
theorem beispiele313_grenze :
    schaerfung313 .ja .ja .ja 180 = .moeglich 240 ∧
    schaerfung313 .nein .ja .ja 180 = .nichtAnwendbar ∧
    schaerfung313 .ja .ja .offen 180 = .offen := by
  decide

/-- **Satz (nie über zwanzig Jahre):** Die erweiterte Obergrenze übersteigt nie 240 Monate. -/
theorem schaerfung_hoechstens_zwanzig (h : Nat) : erweitertesHoechstmass h ≤ 240 := by
  unfold erweitertesHoechstmass grenzeMonate
  exact Nat.min_le_right _ _

/-- Befund (§ 313, Anwendbarkeit): Alle Ausgänge. -/
theorem beispiele313 :
    schaerfung313 .ja .ja .ja 60 = .moeglich 90 ∧
    schaerfung313 .nein .ja .ja 60 = .nichtAnwendbar ∧
    schaerfung313 .ja .nein .ja 60 = .nichtAnwendbar ∧
    schaerfung313 .ja .ja .nein 60 = .nichtAnwendbar ∧
    schaerfung313 .ja .ja .offen 60 = .offen := by
  decide

end AustrianLawLean.StGB.Amtsmissbrauch
