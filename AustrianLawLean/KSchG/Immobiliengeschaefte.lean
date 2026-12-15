import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Immobiliengeschäfte: Rücktritt, Aufklärung des Maklers, Alleinvermittlung, Schriftform (§§ 30a, 30b, 30c, 31 KSchG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`): § 30a (`NOR40162138`), § 30b (`NOR40045314`), § 30c (`NOR12038561`), § 31 (`NOR12039285`).
Verweise: § 3 Abs 4 KSchG (Form und Absendung des Rücktritts, `KSchG.Ruecktritt`), §§ 2, 3, 9, 10, 14, 15, 28 und 39 MaklerG (ihr Wortlaut ist hier nicht gelesen; die Provision steht in `MaklerG.Provision`).

Zitate:
* **§ 30a KSchG:**
  * § 30a Abs 1: „Gibt ein Verbraucher eine Vertragserklärung, die auf den Erwerb eines Bestandrechts, eines sonstigen Gebrauchs- oder Nutzungsrechts oder des Eigentums an einer Wohnung, an einem Einfamilienwohnhaus oder an einer Liegenschaft, die zum Bau eines Einfamilienwohnhauses geeignet ist, am selben Tag ab, an dem er das Vertragsobjekt das erste Mal besichtigt hat, so kann er von seiner Vertragserklärung zurücktreten, sofern der Erwerb der Deckung des dringenden Wohnbedürfnisses des Verbrauchers oder eines nahen Angehörigen dienen soll.“
  * § 30a Abs 2 Satz 1: „Der Rücktritt kann binnen einer Woche nach der Vertragserklärung des Verbrauchers erklärt werden.“
  * § 30a Abs 2 Satz 2: „Ist ein Makler eingeschritten und wird die Rücktrittserklärung an diesen gerichtet, so gilt der Rücktritt auch für einen im Zug der Vertragserklärung geschlossenen Maklervertrag.“
  * § 30a Abs 2 Satz 3: „Im übrigen gilt für die Rücktrittserklärung § 3 Abs. 4.“
  * § 30a Abs 3 Satz 1: „Die Frist des Abs. 2 beginnt erst zu laufen, sobald der Verbraucher eine Zweitschrift seiner Vertragserklärung und eine schriftliche Belehrung über das Rücktrittsrecht erhalten hat.“
  * § 30a Abs 3 Satz 2: „Das Rücktrittsrecht erlischt jedoch spätestens einen Monat nach dem Tag der erstmaligen Besichtigung.“
  * § 30a Abs 3 Satz 3: „Rücktrittsrechte, die dem Verbraucher nach anderen Bestimmungen – insbesondere nach §§ 11 ff. FAGG – zustehen, bleiben unberührt.“
  * § 30a Abs 4: „Die Zahlung eines Angelds, Reugelds oder einer Anzahlung vor Ablauf der Rücktrittsfrist kann nicht wirksam vereinbart werden.“
* **§ 30b KSchG:**
  * § 30b Abs 1 Satz 1: „Der Immobilienmakler hat vor Abschluß des Maklervertrags dem Auftraggeber, der Verbraucher ist, mit der Sorgfalt eines ordentlichen Immobilienmaklers eine schriftliche Übersicht zu geben, aus der hervorgeht, daß er als Makler einschreitet, und die sämtliche dem Verbraucher durch den Abschluß des zu vermittelnden Geschäfts voraussichtlich erwachsenden Kosten, einschließlich der Vermittlungsprovision, ausweist.“
  * § 30b Abs 1 Satz 2: „Die Höhe der Vermittlungsprovision ist gesondert anzuführen; auf ein allfälliges wirtschaftliches oder familiäres Naheverhältnis im Sinn des § 6 Abs. 4 dritter Satz MaklerG ist hinzuweisen.“
  * § 30b Abs 1 Satz 3: „Wenn der Immobilienmakler kraft Geschäftsgebrauchs als Doppelmakler tätig sein kann, hat diese Übersicht auch einen Hinweis darauf zu enthalten.“
  * § 30b Abs 1 Satz 4: „Bei erheblicher Änderung der Verhältnisse hat der Immobilienmakler die Übersicht entsprechend richtigzustellen.“
  * § 30b Abs 1 Satz 5: „Erfüllt der Makler diese Pflichten nicht spätestens vor einer Vertragserklärung des Auftraggebers zum vermittelten Geschäft, so gilt § 3 Abs. 4 MaklerG.“
  * § 30b Abs 2 Satz 1: „Der Immobilienmakler hat dem Auftraggeber die nach § 3 Abs. 3 MaklerG erforderlichen Nachrichten schriftlich mitzuteilen.“
  * § 30b Abs 2 Satz 2: „Zu diesen zählen jedenfalls auch sämtliche Umstände, die für die Beurteilung des zu vermittelnden Geschäfts wesentlich sind.“
* **§ 30c KSchG:**
  * § 30c Abs 1 Satz 1: „Die Dauer von Alleinvermittlungsaufträgen (§ 14 Abs. 2 MaklerG) von Verbrauchern darf höchstens vereinbart werden mit“
  * § 30c Abs 1 Z 1: „drei Monaten für die Vermittlung von Bestandverträgen über Wohnungen oder sonstigen den Gebrauch oder die Nutzung von Wohnungen betreffenden Verträgen;“
  * § 30c Abs 1 Z 2: „sechs Monaten für die Vermittlung von Verträgen zur Veräußerung oder zum Erwerb des Eigentums an Wohnungen, Einfamilienwohnhäusern und einzelnen Grundstücken, die zum Bau eines Einfamilienwohnhauses geeignet sind.“
  * § 30c Abs 2: „Wenn besondere Umstände vorliegen, die die Vermittlung wesentlich erschweren oder verzögern, darf auch eine entsprechend längere als die in Abs. 1 bestimmte Frist vereinbart werden.“
* **§ 31 KSchG:**
  * § 31 Abs 1 Satz 1: „Die folgenden Vereinbarungen sind nur rechtswirksam, wenn sie ausdrücklich und schriftlich erfolgen:“
  * § 31 Abs 1 Z 1: „Vereinbarung des Ersatzes von Aufwendungen auf Grund von zusätzlichen Aufträgen (§ 9 MaklerG);“
  * § 31 Abs 1 Z 2: „Abschluß und Verlängerung von Alleinvermittlungsaufträgen (§ 14 MaklerG);“
  * § 31 Abs 1 Z 3: „besondere Vereinbarungen für Fälle fehlenden Vermittlungserfolgs (§ 15 MaklerG).“
  * § 31 Abs 2: „Von den Bestimmungen der §§ 30a bis 31 Abs. 1 sowie von § 2 Abs. 2, § 3, § 9, § 10, § 28 Z 4 und Z 5 sowie § 39 MaklerG darf nicht zum Nachteil des Verbrauchers abgegangen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul prüft den Rücktritt bei Besichtigung und Vertragserklärung am selben Tag samt seinen Fristen (§ 30a), die schriftliche Übersicht des Immobilienmaklers samt Rechtsfolge (§ 30b),
die Höchstdauer von Alleinvermittlungsaufträgen (§ 30c) und die Schriftform und Unabdingbarkeit (§ 31). Unbestimmte Merkmale (dringendes Wohnbedürfnis, Vollständigkeit der Kostenübersicht, Ausdrücklichkeit,
besondere Umstände, Nachteil) sind Wertungen; fehlt ein Tatsachenmerkmal feststehend, ist das Ergebnis nein.

## Rechtsprechung

Abfragen am 15. 12. 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text): § 30a (4 Treffer), § 30b (18 Treffer, zehn abgerufen), § 30c (0), § 31 (5). VwGH und VfGH: nicht abgefragt.
Zu § 30c: 0 Treffer heißt nur, dass das RIS unter „KSchG §30c“ nichts verzeichnet; ob die Bestimmung anders zitiert wird, ist nicht geprüft. Jeder abgerufene Rechtssatz wurde gelesen.

**Im Modell abgebildet:**
* **OGH RS0124951** (`ECLI:AT:OGH0002:2009:RS0124951`): »grundsätzlich der Kalendertag der erstmaligen persönlichen Besichtigung des Kaufobjekts und der Abgabe der Vertragserklärung zu verstehen ist«;
  ausnahmsweise besteht das Recht auch, wenn die Vertragserklärung am folgenden Kalendertag abgegeben wird und der Verbraucher »aufgrund besonderer Umstände keine Gelegenheit hatte, zwischen Besichtigung und Vertragserklärung die Vor- und Nachteile des Geschäfts abzuwägen«.
  Das Modell: `tagesBezug` (derselbe Tag: ja; Folgetag: Wertung `keineGelegenheitZumAbwaegen`; sonst nein).
* **OGH RS0116951** (`ECLI:AT:OGH0002:2002:RS0116951`): »Beim Rücktrittsrecht nach §30a Abs1 KSchG kommt es nur auf die erstmalige Besichtigung des Objekts durch den präsumptiven Erwerber an.« Eine frühere Besichtigung durch einen Dritten (hier: Ehegatten) wird nicht zugerechnet.
  Das Modell: `erstbesichtigung` ist die des Verbrauchers selbst.
* **OGH RS0111058** (`ECLI:AT:OGH0002:1998:RS0111058`): »Eine Mäßigung des Provisionsanspruches nach § 30b KSchG in Verbindung mit § 3 Abs 4 MaklerG hat nur dann zu erfolgen, wenn die Verdienstlichkeit des Maklers durch diesen Pflichtverstoß geringer als ohne diesen einzustufen ist«.
  Das Modell: `maessigungMoeglich`.
* **OGH RS0115514** (`ECLI:AT:OGH0002:2001:RS0115514`): »Die Provisionsminderung wegen eines Verstoßes gegen § 30b Abs 1 KSchG kann nicht deshalb abgelehnt werden, weil das Geschäft nicht anders abgewickelt worden wäre, hätte der Auftraggeber ein Hinweisblatt ausgefolgt erhalten.«
  Das Modell kennt dieses Merkmal nicht; die Minderung hängt nur von der Verdienstlichkeit ab.
* **OGH RS0131958** (`ECLI:AT:OGH0002:2018:RS0131958`): »Eine Unterfertigung der schriftlichen Übersicht durch den Verbraucher ist somit nicht erforderlich.« Das Modell: `unterfertigung_unerheblich`.
* **OGH RS0129488** (`ECLI:AT:OGH0002:2014:RS0129488`): Schriftform nach § 31 Abs 1 verlangt »einen geschriebenen Text und die Unterschriften der Parteien«; die Ausdrücklichkeit ist dahin zu verstehen, »dass die schriftliche Vereinbarung eine dem Verbraucher deutlich erkennbare und eindeutige Regelung enthalten muss«;
  die Vereinbarung ist sonst »rechtsunwirksam«. Das Modell: `wirksamAbs1`.
* **OGH RS0130739** (`ECLI:AT:OGH0002:2016:RS0130739`): »Das Abgehen der Parteien von einer von ihnen vereinbarten aufschiebenden Bedingung ist mangels Einhaltung der in § 31 Abs 1 KSchG normierten Form nicht wirksam.« Das Modell führt es als zusätzliche Vereinbarungsart (`wegfallAufschiebenderBedingung`), die der Wortlaut der Z 1 bis 3 nicht nennt.
* **OGH RS0111055** (`ECLI:AT:OGH0002:1998:RS0111055`): »§ 30b KSchG ist insoweit zwingendes Recht, als von dieser Bestimmung nicht zu Lasten des Verbrauchers abgewichen werden darf.« und **OGH RS0114076** (`ECLI:AT:OGH0002:2000:RS0114076`): »Diese Regelung stellt gemäß § 31 Abs 2 KSchG zwingendes Recht dar«. Bestätigt den Wortlaut des § 31 Abs 2; Modell `abweichungWirksam`.

**Gelesen, im Modell nicht abgebildet (Einordnung):**
* **OGH RS0128134** (`ECLI:AT:OGH0002:2012:RS0128134`): »Das Rücktrittsrecht nach § 30a KSchG steht dem Verbraucher im Gegensatz zu jenem nach § 3 KSchG unabhängig davon zu, ob er den geschäftlichen Kontakt selbst angebahnt hat«. Das Modell hat kein Merkmal der Anbahnung.
* **OGH RS0128133** (`ECLI:AT:OGH0002:2012:RS0128133`): »Auch die Bestimmung des § 30a KSchG bezweckt den Schutz des Verbrauchers vor einer unüberlegten Vertragsentscheidung«. Zweck, nicht modelliert.
* **OGH RS0115515** (`ECLI:AT:OGH0002:2001:RS0115515`): »§ 30b KSchG ist nur anzuwenden, wenn der Käufer die Liegenschaft gekauft hat, um dort seinen Hauptwohnsitz und nicht auch die Betriebsstätte seines Unternehmens zu begründen.« Das gemischte Geschäft steht in `KSchG.GemischterZweck`; hier ist `auftraggeberVerbraucher` Eingabe.
* **OGH RS0109995** (`ECLI:AT:OGH0002:1998:RS0109995`): »Ähnlich der Vertragsstrafe gemäß § 1336 ABGB ist der Provisionsanspruch des Maklers bei schuldhafter Pflichtverletzung auch dann zu mäßigen, wenn kein Schade eingetreten ist.« Ergänzt die Mäßigung; die Höhe bleibt Ermessen.
* **OGH RS0109996** (`ECLI:AT:OGH0002:1998:RS0109996`): »Der Immobilienmakler ist Sachverständiger im Sinne des § 1299 ABGB.« und **OGH RS0116465** (`ECLI:AT:OGH0002:2002:RS0116465`): Aufklärung (zumindest) von Verbrauchern, »ob der Nutzung der Gebäude zu Wohnzwecken keine rechtlichen, möglicherweise gar nicht behebbare Hindernisse entgegenstehen«.
  Inhalt der Aufklärungspflicht nach § 3 Abs 3 MaklerG, nicht modelliert.
* **OGH RS0112587** (`ECLI:AT:OGH0002:1999:RS0112587`): »Aus der Lehre und der Judikatur ist eine besondere Nachforschungspflicht des Maklers nicht ableitbar.« Inhalt der Aufklärungspflicht, nicht modelliert.

**Gelesen und gestrichen:** RS0118179 (beachtenswerter Grund nach § 15 Abs 1 Z 1 MaklerG, betrifft nicht § 30b) und RWH0000025 (Pauschalreise, Abflugverspätung; nicht einschlägig).
Bei § 30b (18 Treffer) sind nur zehn Rechtssätze abgerufen; die übrigen sind nicht gelesen.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, die ein Auseinandergehen belegt.

**Wortlautfragen** (nicht als Spannung geführt):
* § 30a Abs 3 Satz 2 nennt das Erlöschen „einen Monat nach dem Tag der erstmaligen Besichtigung“. Das Modell nimmt als letzten Tag den gleichnamigen Tag des Folgemonats (Klemmregel am Monatsende, wie `Grundlagen.Datum.plusMonate`), Annahme 2.
* § 30a Abs 3 Satz 1 lässt die Frist des Abs 2 erst laufen, „sobald“ der Verbraucher Zweitschrift und Belehrung erhalten hat; die Frist läuft nach Abs 2 „nach der Vertragserklärung“. Das Modell beginnt sie mit dem späteren der beiden Tage und
  lässt sie ohne Erhalt von Zweitschrift und Belehrung gar nicht laufen (dann gilt nur die Monatsfrist).
* § 31 Abs 1 verlangt „ausdrücklich und schriftlich“, nennt aber keine Unterschrift. Nach RS0129488 gehören die Unterschriften der Parteien zur Schriftform; bei der Übersicht nach § 30b verlangt RS0131958 keine Unterfertigung. Das Modell trennt beides:
  die Vereinbarung nach § 31 Abs 1 braucht die Unterschriften (Rechtsprechung), die Übersicht nach § 30b nicht (`unterfertigung_unerheblich`).
* § 30b Abs 1 Satz 5 sagt nur, es gelte § 3 Abs 4 MaklerG. Dessen Wortlaut ist hier nicht gelesen; das Modell führt als Rechtsfolge, dass diese Bestimmung gilt (`folgeParagraph3Abs4MaklerG`), und die Mäßigung nach RS0111058 als Wertung.
* § 30a Abs 4 spricht vom „Ablauf der Rücktrittsfrist“. Läuft die Wochenfrist des Abs 2 (noch) nicht, weil Zweitschrift und Belehrung fehlen, bleibt offen, welche Frist gemeint ist. Das Modell nimmt den früheren
  der beiden Tage, Wochenfrist und Erlöschen (`ruecktrittsfristEnde`).
* § 30c Abs 1 spricht von „Monaten“, ohne Beginn und Berechnung zu nennen; das Modell rechnet in ganzen Monaten (Annahme 4).

## Befunde

* **Rücktritt (§ 30a): Dasselbe Datum von Besichtigung und Vertragserklärung begründet das Recht, der Folgetag nur bei fehlender Gelegenheit zum Abwägen, später nie (`tagesBezug_selber_tag`, `tagesBezug_spaeter_nein`, `tagesBezug_folgetag`).**
  Ohne Verbraucher, ohne einen Erwerb der genannten Art oder ohne Wohnung, Einfamilienwohnhaus oder geeignetes Grundstück gibt es das Recht nicht (`kein_verbraucher_kein_recht`).
* **Frist (§ 30a Abs 2 und 3): eine Woche ab dem späteren von Vertragserklärung und Erhalt der Belehrung, nie über einen Monat nach der Besichtigung (`nach_erloeschen_kein_ruecktritt`, `ohne_belehrung_nur_monatsfrist`, `frist_grenzfaelle`).**
* **Übersicht (§ 30b): Ohne Schriftlichkeit oder Zeitpunkt vor Vertragserklärung ist die Pflicht nicht erfüllt (`nicht_schriftlich_nicht_erfuellt`); die Unterschrift des Verbrauchers ist unerheblich (`unterfertigung_unerheblich`);
  die Rechtsfolge des Satzes 5 tritt bei verspäteter Übergabe ein, was sonst der Inhalt sagt (`verspaetet_folge_ja`).** Der Abs 2 Satz 2 sagt „jedenfalls“: wesentliche Umstände gehören zu den Nachrichten, unwesentliche sind offen, nicht nein (`unwesentlich_nicht_nein`).
* **Alleinvermittlung (§ 30c): drei Monate für Bestand an Wohnungen, sechs für Veräußerung und Erwerb; länger nur bei besonderen Umständen, und dann bleibt das Maß offen (`dauer_grenzfaelle`, `laenger_ohne_umstaende_nein`, `laenger_mit_umstaenden_offen`).**
* **Schriftform (§ 31): ohne Schriftform oder Unterschriften sind die Vereinbarungen unwirksam (`ohne_schriftform_unwirksam`); sonstige Vereinbarungen regelt § 31 nicht (`sonstige_offen`).**
  Nachteilige Abweichung von den zwingenden Bestimmungen ist unwirksam, vorteilhafte nicht (`nachteil_unwirksam`, `vorteil_wirksam`).
* **Nicht-Leerheit:** `beispiele_ruecktritt`, `beispiele_dauer`, `beispiele_form` erreichen alle drei Ausgänge.

**Annahmen:** (1) Die Rücktrittserklärung ist an keine Form gebunden und die Frist gewahrt, wenn die Erklärung bis zum letzten Tag abgesendet wird (§ 30a Abs 2 Satz 3 mit § 3 Abs 4, `kannErklaeren`).
(2) Der letzte Tag der Monatsfrist ist der gleichnamige Tag des Folgemonats (`Grundlagen.Datum.plusMonate`); der letzte Tag der Wochenfrist ist der siebte Tag nach dem Beginn (der Tag des Beginns zählt nicht mit).
(3) Zeitpunkte des § 30b sind natürliche Zahlen in beliebiger Einheit, kleiner heißt früher; gleichzeitig ist nicht „vor“. (4) Die Dauer eines Alleinvermittlungsauftrags wird in ganzen Monaten angegeben.
(5) Ob die Voraussetzungen des Abs 1 des § 30a durch den Verbraucher oder einen nahen Angehörigen erfüllt sind (dringendes Wohnbedürfnis), ist Wertung.

## Nicht modelliert

* @nicht-modelliert p30a/abs3/satz3: Rücktrittsrechte nach anderen Bestimmungen (§§ 11 ff FAGG) bleiben unberührt; das FAGG-Recht steht in `FAGG.Verbraucherkauf`, die Vorschrift enthält keine eigene Rechenregel.
* Die Aufklärungspflicht des Maklers nach § 3 Abs 3 MaklerG selbst (Inhalt der „erforderlichen Nachrichten“) und der Wortlaut des § 3 Abs 4 MaklerG; die Alleinvermittlung nach § 14 MaklerG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KSchG.Immobiliengeschaefte

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Rücktritt bei Besichtigung und Vertragserklärung am selben Tag (§ 30a) -/

/-- @key p30a/abs1

    Das Objekt des Erwerbs nach § 30a Abs 1: Wohnung, Einfamilienwohnhaus oder eine zum Bau eines Einfamilienwohnhauses geeignete Liegenschaft; `sonstiges` für alles andere. -/
inductive Objekt where
  | wohnung
  | einfamilienwohnhaus
  | liegenschaftGeeignetFuerEinfamilienwohnhaus
  | sonstiges
  deriving DecidableEq, Repr

/-- @key p30a/abs1

    Sachverhalt des Rücktrittsrechts nach § 30a Abs 1. Alle Felder sind Pflichtfelder. -/
structure Lage30a where
  /-- Der Erklärende ist Verbraucher. -/
  verbraucher : Bool
  /-- Die Vertragserklärung ist auf den Erwerb eines Bestandrechts, eines sonstigen Gebrauchs- oder Nutzungsrechts oder des Eigentums gerichtet. -/
  erwerbVonRecht : Bool
  /-- Das Objekt. -/
  objekt : Objekt
  /-- Der Tag der erstmaligen Besichtigung durch den Verbraucher selbst (RS0116951). -/
  erstbesichtigung : Datum
  /-- Der Tag der Vertragserklärung des Verbrauchers. -/
  vertragserklaerung : Datum
  /-- Der Verbraucher hatte wegen besonderer Umstände keine Gelegenheit, zwischen Besichtigung und Vertragserklärung abzuwägen (RS0124951; nur beim Folgetag erheblich). -/
  keineGelegenheitZumAbwaegen : Wertung
  /-- Der Erwerb soll der Deckung des dringenden Wohnbedürfnisses des Verbrauchers oder eines nahen Angehörigen dienen. -/
  dringendesWohnbeduerfnis : Wertung

/-- @key p30a/abs1

    § 30a Abs 1 mit RS0124951: „am selben Tag“ ist der Kalendertag; ausnahmsweise der Folgetag, wenn der Verbraucher wegen besonderer Umstände keine Gelegenheit zum Abwägen hatte (Wertung); sonst `nein`. -/
def tagesBezug (l : Lage30a) : Wertung :=
  if l.vertragserklaerung = l.erstbesichtigung then .ja
  else if l.vertragserklaerung = Datum.folgetag l.erstbesichtigung then l.keineGelegenheitZumAbwaegen
  else .nein

/-- @key p30a/abs1

    § 30a Abs 1: Besteht das Rücktrittsrecht dem Grunde nach? Verbraucher, Erwerb der genannten Art, geeignetes Objekt, Tagesbezug und dringendes Wohnbedürfnis. -/
def hatRuecktrittsrecht (l : Lage30a) : Wertung :=
  und (ofBool (l.verbraucher && l.erwerbVonRecht && decide (l.objekt ≠ .sonstiges))) (und (tagesBezug l) l.dringendesWohnbeduerfnis)

/-- Rechtsprechungssatz (RS0124951): Am selben Kalendertag wie die Besichtigung begründet die Vertragserklärung das Tagesmerkmal. -/
theorem tagesBezug_selber_tag (l : Lage30a) (h : l.vertragserklaerung = l.erstbesichtigung) : tagesBezug l = .ja := by
  simp [tagesBezug, h]

/-- Rechtsprechungssatz (RS0124951): Am Folgetag hängt das Merkmal an den besonderen Umständen, nicht am Datum allein. -/
theorem tagesBezug_folgetag (l : Lage30a) (h : l.vertragserklaerung = Datum.folgetag l.erstbesichtigung)
    (h2 : Datum.folgetag l.erstbesichtigung ≠ l.erstbesichtigung) : tagesBezug l = l.keineGelegenheitZumAbwaegen := by
  simp [tagesBezug, h, h2]

/-- Befund (§ 30a Abs 1): Mehr als einen Tag danach gibt es das Recht nicht (sofern die Vertragserklärung weder am Tag noch am Folgetag liegt). -/
theorem tagesBezug_spaeter_nein (l : Lage30a) (h1 : l.vertragserklaerung ≠ l.erstbesichtigung)
    (h2 : l.vertragserklaerung ≠ Datum.folgetag l.erstbesichtigung) : tagesBezug l = .nein := by
  simp [tagesBezug, h1, h2]

/-- Befund (§ 30a Abs 1): Wer nicht Verbraucher ist, hat kein Rücktrittsrecht. -/
theorem kein_verbraucher_kein_recht (l : Lage30a) (h : l.verbraucher = false) : hatRuecktrittsrecht l = .nein := by
  simp [hatRuecktrittsrecht, h, ofBool, und]

/-- @key p30a/abs2/satz1, p30a/abs2/satz3, p30a/abs3/satz1, p30a/abs3/satz2

    Die zeitliche Lage nach § 30a Abs 2 und 3. -/
structure Frist30a where
  /-- Der Tag der erstmaligen Besichtigung. -/
  erstbesichtigung : Datum
  /-- Der Tag der Vertragserklärung des Verbrauchers. -/
  vertragserklaerung : Datum
  /-- Der Tag, an dem der Verbraucher Zweitschrift und schriftliche Belehrung erhalten hat (`none`: noch nicht). -/
  zweitschriftUndBelehrung : Option Datum

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- § 30a Abs 2 Satz 1 und Abs 3 Satz 1: Letzter Tag der Wochenfrist: sieben Tage nach dem späteren von Vertragserklärung und Erhalt von Zweitschrift und Belehrung; `none`, solange beides nicht erhalten ist (die Frist läuft nicht). -/
def wochenfristEnde (f : Frist30a) : Option Datum :=
  f.zweitschriftUndBelehrung.map fun b => Datum.plusTage (spaeter f.vertragserklaerung b) 7

/-- § 30a Abs 3 Satz 2: Letzter Tag des Rücktrittsrechts: einen Monat nach dem Tag der erstmaligen Besichtigung (Annahme 2). -/
def erloeschenEnde (f : Frist30a) : Datum := Datum.plusMonate f.erstbesichtigung 1

/-- @key p30a/abs2/satz3

    § 30a Abs 2 Satz 3 mit § 3 Abs 4: Ist die Rücktrittserklärung am Absendetag noch rechtzeitig? Formfrei; die Frist ist gewahrt, wenn bis zum letzten Tag abgesendet wird. -/
def kannErklaeren (f : Frist30a) (absendetag : Datum) : Bool :=
  (match wochenfristEnde f with
    | none => true
    | some e => Datum.le absendetag e) &&
  Datum.le absendetag (erloeschenEnde f)

/-- Befund (§ 30a Abs 3 Satz 2): Nach dem Erlöschen ist der Rücktritt nie rechtzeitig, auch wenn die Belehrung fehlt oder spät kam. -/
theorem nach_erloeschen_kein_ruecktritt (f : Frist30a) (t : Datum) (h : Datum.le t (erloeschenEnde f) = false) :
    kannErklaeren f t = false := by
  simp [kannErklaeren, h]

/-- Befund (§ 30a Abs 3 Satz 1 und 2): Ohne Zweitschrift und Belehrung läuft die Wochenfrist nicht; es gilt nur die Monatsfrist. -/
theorem ohne_belehrung_nur_monatsfrist (f : Frist30a) (h : f.zweitschriftUndBelehrung = none) (t : Datum) :
    kannErklaeren f t = Datum.le t (erloeschenEnde f) := by
  simp [kannErklaeren, wochenfristEnde, h]

/-- § 30a Abs 4: Letzter Tag der Rücktrittsfrist, die für das Verbot der Zahlungsvereinbarung maßgeblich ist: der frühere von Ende der Wochenfrist und Erlöschen; läuft die Wochenfrist nicht, das Erlöschen (Wortlautfrage). -/
def ruecktrittsfristEnde (f : Frist30a) : Datum :=
  match wochenfristEnde f with
  | none => erloeschenEnde f
  | some e => if Datum.le e (erloeschenEnde f) then e else erloeschenEnde f

/-- @key p30a/abs4

    § 30a Abs 4: Eine Vereinbarung über die Zahlung eines Angelds, Reugelds oder einer Anzahlung vor Ablauf der Rücktrittsfrist ist nicht wirksam (`nein`, bis einschließlich zum letzten Tag der Frist);
    danach sagt die Bestimmung nichts (`offen`, nie `ja`). -/
def zahlungsvereinbarungWirksam (f : Frist30a) (vereinbartAm : Datum) : Wertung :=
  if Datum.le vereinbartAm (ruecktrittsfristEnde f) then .nein else .offen

/-- Befund (§ 30a Abs 4, beidseitig): Besichtigung, Vertragserklärung und Belehrung am 1. 10. 2026: Eine Zahlungsvereinbarung bis zum 8. 10. ist unwirksam, am 9. 10. bleibt die Wirksamkeit offen. -/
theorem zahlungsvereinbarung_grenzfall :
    zahlungsvereinbarungWirksam ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 1⟩⟩ ⟨2026, 10, 8⟩ = .nein ∧
    zahlungsvereinbarungWirksam ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 1⟩⟩ ⟨2026, 10, 9⟩ = .offen := by
  decide +kernel

/-- Grenzfälle (§ 30a Abs 2 und 3, beidseitig): Besichtigung, Vertragserklärung und Belehrung am 1. 10. 2026: am 8. 10. rechtzeitig, am 9. 10. nicht. Belehrung erst am 20. 10.: Wochenfrist bis 27. 10., Ende der
    Monatsfrist 1. 11. 2026: am 27. 10. rechtzeitig, am 28. 10. nicht. Belehrung erst am 30. 10.: die Wochenfrist reicht über das Ende der Monatsfrist hinaus; am 1. 11. rechtzeitig, am 2. 11. nicht. -/
theorem frist_grenzfaelle :
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 1⟩⟩ ⟨2026, 10, 8⟩ = true ∧
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 1⟩⟩ ⟨2026, 10, 9⟩ = false ∧
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 20⟩⟩ ⟨2026, 10, 27⟩ = true ∧
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 20⟩⟩ ⟨2026, 10, 28⟩ = false ∧
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 30⟩⟩ ⟨2026, 11, 1⟩ = true ∧
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 30⟩⟩ ⟨2026, 11, 2⟩ = false := by
  decide +kernel

/-- @key p30a/abs2/satz2

    § 30a Abs 2 Satz 2: Ist ein Makler eingeschritten und wird die Rücktrittserklärung an ihn gerichtet, gilt der Rücktritt auch für den im Zug der Vertragserklärung geschlossenen Maklervertrag (`ja`);
    sonst sagt der Text nichts (`offen`). -/
def erstrecktAufMaklervertrag (maklerEingeschritten erklaerungAnMakler maklervertragImZugDerVertragserklaerung : Bool) : Wertung :=
  if maklerEingeschritten && erklaerungAnMakler && maklervertragImZugDerVertragserklaerung then .ja else .offen

/-- Befund (§ 30a Abs 2 Satz 2): Ohne Erklärung an den Makler folgt aus der Bestimmung nichts, auch nicht das Gegenteil. -/
theorem ohne_erklaerung_an_makler_offen (a c : Bool) : erstrecktAufMaklervertrag a false c = .offen := by
  simp [erstrecktAufMaklervertrag]

/-- Befund (§ 30a Abs 2 Satz 2): Nur wenn alle drei Voraussetzungen vorliegen, erstreckt sich der Rücktritt auf den Maklervertrag (`ja`), fehlt eine, ist es offen. -/
theorem erstreckt_beispiele :
    erstrecktAufMaklervertrag true true true = .ja ∧ erstrecktAufMaklervertrag false true true = .offen ∧
    erstrecktAufMaklervertrag true true false = .offen ∧ erstrecktAufMaklervertrag true false true = .offen := by
  decide

/-- Beispiele (alle Ausgänge des Rücktrittsrechts): Besichtigung und Erklärung am selben Tag, Verbraucher, Wohnung, dringendes Bedürfnis: ja. Am Folgetag ohne besondere Umstände: nein. Wohnbedürfnis offen: offen. -/
theorem beispiele_ruecktritt :
    hatRuecktrittsrecht ⟨true, true, .wohnung, ⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, .nein, .ja⟩ = .ja ∧
    hatRuecktrittsrecht ⟨true, true, .wohnung, ⟨2026, 10, 1⟩, ⟨2026, 10, 2⟩, .nein, .ja⟩ = .nein ∧
    hatRuecktrittsrecht ⟨true, true, .wohnung, ⟨2026, 10, 1⟩, ⟨2026, 10, 2⟩, .ja, .ja⟩ = .ja ∧
    hatRuecktrittsrecht ⟨true, true, .einfamilienwohnhaus, ⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, .nein, .offen⟩ = .offen := by
  decide +kernel

/-! ## Aufklärung des Immobilienmaklers (§ 30b) -/

/-- @key p30b/abs1/satz1, p30b/abs1/satz2, p30b/abs1/satz3, p30b/abs1/satz4

    Die schriftliche Übersicht des Immobilienmaklers und ihre Lage in der Zeit (§ 30b Abs 1). Alle Felder sind Pflichtfelder. -/
structure Uebersicht where
  /-- Der Auftraggeber ist Verbraucher (RS0115515). -/
  auftraggeberVerbraucher : Bool
  /-- Die Übersicht ist schriftlich (RS0131958: ohne Unterschrift des Verbrauchers). -/
  schriftlich : Bool
  /-- Zeitpunkt der Übergabe (`none`: nicht übergeben). -/
  uebergabe : Option Nat
  /-- Zeitpunkt des Abschlusses des Maklervertrags. -/
  maklervertrag : Nat
  /-- Zeitpunkt der Vertragserklärung des Auftraggebers zum vermittelten Geschäft. -/
  vertragserklaerungZumGeschaeft : Nat
  /-- Die Übersicht sagt, dass der Makler als Makler einschreitet. -/
  einschreitenAusgewiesen : Bool
  /-- Die Übersicht weist sämtliche voraussichtlich erwachsenden Kosten einschließlich der Provision aus (mit der Sorgfalt eines ordentlichen Immobilienmaklers). -/
  kostenVollstaendig : Wertung
  /-- Die Höhe der Vermittlungsprovision ist gesondert angeführt. -/
  provisionGesondert : Bool
  /-- Es besteht ein wirtschaftliches oder familiäres Naheverhältnis im Sinn des § 6 Abs 4 dritter Satz MaklerG, und die Übersicht weist darauf hin. -/
  naheverhaeltnisBestehtUndHinweis : Option Bool
  /-- Der Makler kann kraft Geschäftsgebrauchs als Doppelmakler tätig sein, und die Übersicht weist darauf hin. -/
  doppelmaklerMoeglichUndHinweis : Option Bool
  /-- Die Verhältnisse haben sich erheblich geändert, und die Übersicht wurde richtiggestellt. -/
  erheblicheAenderungUndRichtigstellung : Option Bool
  /-- Der Verbraucher hat die Übersicht unterfertigt (unerheblich, RS0131958). -/
  vomVerbraucherUnterfertigt : Bool

/-- Das Merkmal „Hinweis nötig und gegeben“: `none`, wenn der Hinweis nicht nötig ist; `some b`, wenn er nötig ist und (nicht) gegeben wurde. Nicht nötig heißt erfüllt. -/
def hinweisErfuellt : Option Bool → Bool
  | none => true
  | some b => b

/-- @key p30b/abs1/satz1, p30b/abs1/satz2, p30b/abs1/satz3, p30b/abs1/satz4

    § 30b Abs 1 Satz 1 bis 4 (Inhalt): schriftlich, Einschreiten als Makler, Kosten samt Provision, Provision gesondert, Hinweise auf Naheverhältnis und Doppelmakler, Richtigstellung. -/
def inhaltErfuellt (u : Uebersicht) : Wertung :=
  und (ofBool (u.schriftlich && u.einschreitenAusgewiesen && u.provisionGesondert && hinweisErfuellt u.naheverhaeltnisBestehtUndHinweis &&
      hinweisErfuellt u.doppelmaklerMoeglichUndHinweis && hinweisErfuellt u.erheblicheAenderungUndRichtigstellung))
    u.kostenVollstaendig

/-- § 30b Abs 1 Satz 1 und Satz 5: Die Übersicht liegt vor, bevor der Auftraggeber die Vertragserklärung zum vermittelten Geschäft abgibt (spätestens vor, nicht gleichzeitig), und vor Abschluss des Maklervertrags. -/
def zeitErfuellt (u : Uebersicht) : Bool :=
  match u.uebergabe with
  | none => false
  | some t => decide (t < u.maklervertrag) && decide (t < u.vertragserklaerungZumGeschaeft)

/-- @key p30b/abs1/satz1, p30b/abs1/satz5

    § 30b Abs 1: Hat der Makler die Pflichten erfüllt (Inhalt und Zeit)? Für einen Auftraggeber, der nicht Verbraucher ist, gilt § 30b nicht (`offen`). -/
def pflichtErfuellt (u : Uebersicht) : Wertung :=
  if u.auftraggeberVerbraucher then und (ofBool (zeitErfuellt u)) (inhaltErfuellt u) else .offen

/-- @key p30b/abs1/satz5

    § 30b Abs 1 Satz 5: Erfüllt der Makler die Pflichten nicht, gilt § 3 Abs 4 MaklerG (`ja`: die Rechtsfolge tritt ein; `nein`: die Pflichten sind erfüllt). -/
def folgeParagraph3Abs4MaklerG (u : Uebersicht) : Wertung := nicht (pflichtErfuellt u)

/-- Rechtsprechungssatz (RS0111058): Mäßigung des Provisionsanspruchs nur, wenn die Verdienstlichkeit durch den Pflichtverstoß geringer ist als ohne ihn (Wertung). -/
def maessigungMoeglich (u : Uebersicht) (verdienstlichkeitGeringer : Wertung) : Wertung :=
  und (folgeParagraph3Abs4MaklerG u) verdienstlichkeitGeringer

/-- Befund (§ 30b Abs 1 Satz 1): Ohne Schriftlichkeit ist die Pflicht nicht erfüllt. -/
theorem nicht_schriftlich_nicht_erfuellt (u : Uebersicht) (h1 : u.auftraggeberVerbraucher = true) (h : u.schriftlich = false) :
    pflichtErfuellt u = .nein := by
  simp [pflichtErfuellt, inhaltErfuellt, h1, h, und, ofBool]
  cases zeitErfuellt u <;> cases u.kostenVollstaendig <;> rfl

/-- Befund (§ 30b Abs 1 Satz 5): Wurde die Übersicht verspätet oder nicht übergeben, tritt die Rechtsfolge ein, was der Inhalt sagt. -/
theorem verspaetet_folge_ja (u : Uebersicht) (h1 : u.auftraggeberVerbraucher = true) (h : zeitErfuellt u = false) :
    folgeParagraph3Abs4MaklerG u = .ja := by
  simp [folgeParagraph3Abs4MaklerG, pflichtErfuellt, h1, h, und, ofBool, nicht]

/-- Rechtsprechungssatz (RS0131958): Die Unterschrift des Verbrauchers ist für die Pflicht nicht erforderlich. -/
theorem unterfertigung_unerheblich (u : Uebersicht) :
    pflichtErfuellt { u with vomVerbraucherUnterfertigt := true } = pflichtErfuellt { u with vomVerbraucherUnterfertigt := false } := rfl

/-- Befund (§ 30b Abs 1 Satz 5): Gleichzeitig mit der Vertragserklärung genügt nicht („spätestens vor“). -/
theorem gleichzeitig_nicht_rechtzeitig (u : Uebersicht) (t : Nat) (h : u.uebergabe = some t)
    (h2 : t = u.vertragserklaerungZumGeschaeft) : zeitErfuellt u = false := by
  simp [zeitErfuellt, h, h2]

/-- Muster einer vollständigen Übersicht (Beispiel, nicht mutiert): Verbraucher, schriftlich, Übergabe zum Zeitpunkt 1 vor Maklervertrag (5) und Vertragserklärung (10), Kosten vollständig, Provision gesondert,
    Naheverhältnis und Doppelmakler nicht gegeben, keine erhebliche Änderung. -/
def musterUebersicht : Uebersicht :=
  { auftraggeberVerbraucher := true, schriftlich := true, uebergabe := some 1, maklervertrag := 5, vertragserklaerungZumGeschaeft := 10,
    einschreitenAusgewiesen := true, kostenVollstaendig := .ja, provisionGesondert := true, naheverhaeltnisBestehtUndHinweis := none,
    doppelmaklerMoeglichUndHinweis := none, erheblicheAenderungUndRichtigstellung := none, vomVerbraucherUnterfertigt := false }

/-- Beispiele (§ 30b Abs 1, alle Ausgänge): Die vollständige Übersicht erfüllt die Pflicht (`ja`), die Rechtsfolge des Satzes 5 tritt nicht ein (`nein`) und eine Mäßigung ist ausgeschlossen. Fehlt der Hinweis auf das Naheverhältnis: nicht erfüllt.
    Ohne Übergabe: nicht erfüllt, Rechtsfolge `ja`, Mäßigung hängt an der Verdienstlichkeit. Gleichzeitig mit dem Maklervertrag oder der Vertragserklärung: nicht rechtzeitig. Kosten offen: offen. Kein Verbraucher: offen. -/
theorem beispiele_uebersicht :
    pflichtErfuellt musterUebersicht = .ja ∧ folgeParagraph3Abs4MaklerG musterUebersicht = .nein ∧
    maessigungMoeglich musterUebersicht .ja = .nein ∧
    pflichtErfuellt { musterUebersicht with naheverhaeltnisBestehtUndHinweis := some false } = .nein ∧
    pflichtErfuellt { musterUebersicht with naheverhaeltnisBestehtUndHinweis := some true } = .ja ∧
    pflichtErfuellt { musterUebersicht with doppelmaklerMoeglichUndHinweis := some false } = .nein ∧
    pflichtErfuellt { musterUebersicht with erheblicheAenderungUndRichtigstellung := some false } = .nein ∧
    pflichtErfuellt { musterUebersicht with uebergabe := none } = .nein ∧
    folgeParagraph3Abs4MaklerG { musterUebersicht with uebergabe := none } = .ja ∧
    maessigungMoeglich { musterUebersicht with uebergabe := none } .ja = .ja ∧
    maessigungMoeglich { musterUebersicht with uebergabe := none } .nein = .nein ∧
    pflichtErfuellt { musterUebersicht with uebergabe := some 5 } = .nein ∧
    pflichtErfuellt { musterUebersicht with uebergabe := some 4 } = .ja ∧
    pflichtErfuellt { musterUebersicht with uebergabe := some 10, maklervertrag := 20 } = .nein ∧
    pflichtErfuellt { musterUebersicht with kostenVollstaendig := .offen } = .offen ∧
    pflichtErfuellt { musterUebersicht with auftraggeberVerbraucher := false } = .offen := by
  decide

/-- Befund (§ 30b Abs 1 Satz 2 bis 4): Ein Hinweis, der nicht nötig ist, fehlt nicht; ein nötiger, aber nicht gegebener, fehlt. -/
theorem hinweis_nicht_noetig_erfuellt :
    hinweisErfuellt none = true ∧ hinweisErfuellt (some true) = true ∧ hinweisErfuellt (some false) = false := by
  decide

/-- @key p30b/abs2/satz1

    § 30b Abs 2 Satz 1: Die nach § 3 Abs 3 MaklerG erforderlichen Nachrichten sind dem Auftraggeber schriftlich mitzuteilen. `ja`, wenn sie schriftlich mitgeteilt wurden, `nein`, wenn nicht; für einen Auftraggeber,
    der nicht Verbraucher ist, gilt § 30b nicht (`offen`). -/
def nachrichtenPflichtErfuellt (auftraggeberVerbraucher schriftlichMitgeteilt : Bool) : Wertung :=
  if auftraggeberVerbraucher then ofBool schriftlichMitgeteilt else .offen

/-- Befund (§ 30b Abs 2 Satz 1): Mündlich mitgeteilte Nachrichten genügen beim Verbraucher nicht. -/
theorem muendliche_nachrichten_nicht_erfuellt : nachrichtenPflichtErfuellt true false = .nein ∧ nachrichtenPflichtErfuellt true true = .ja ∧
    nachrichtenPflichtErfuellt false true = .offen := by
  decide

/-- @key p30b/abs2/satz2

    § 30b Abs 2 Satz 2: Zu den Nachrichten zählen jedenfalls die für die Beurteilung des Geschäfts wesentlichen Umstände (`ja`); sonst sagt der Text nichts (`offen`, nie `nein`). -/
def gehoertZuNachrichten (wesentlich : Wertung) : Wertung :=
  match wesentlich with
  | .ja => .ja
  | _ => .offen

/-- Befund (§ 30b Abs 2 Satz 2): Ein nicht wesentlicher Umstand gehört nicht „nicht“ dazu, es bleibt offen. -/
theorem unwesentlich_nicht_nein : gehoertZuNachrichten .nein = .offen ∧ gehoertZuNachrichten .ja = .ja ∧ gehoertZuNachrichten .offen = .offen := by
  decide

/-! ## Höchstdauer von Alleinvermittlungsaufträgen (§ 30c) -/

/-- @key p30c/abs1/satz1, p30c/abs1/z1, p30c/abs1/z2

    Die Art der vermittelten Verträge (§ 30c Abs 1): `sonstige` für alles, was Abs 1 nicht nennt. -/
inductive Vermittlung where
  /-- Z 1: Bestandverträge über Wohnungen oder sonstige den Gebrauch oder die Nutzung von Wohnungen betreffende Verträge. -/
  | bestandWohnung
  /-- Z 2: Veräußerung oder Erwerb des Eigentums an Wohnungen, Einfamilienwohnhäusern und einzelnen Grundstücken, die zum Bau eines Einfamilienwohnhauses geeignet sind. -/
  | eigentumWohnungEinfamilienhausGrundstueck
  | sonstige
  deriving DecidableEq, Repr

/-- @key p30c/abs1/satz1, p30c/abs1/z1, p30c/abs1/z2

    § 30c Abs 1: Die Höchstdauer in Monaten; `none`, wenn § 30c die Vermittlung nicht nennt. -/
def hoechstdauerMonate : Vermittlung → Option Nat
  | .bestandWohnung => some 3
  | .eigentumWohnungEinfamilienhausGrundstueck => some 6
  | .sonstige => none

/-- @key p30c/abs1/satz1, p30c/abs2

    § 30c Abs 1 und 2: Darf diese Dauer (in ganzen Monaten) mit einem Verbraucher vereinbart werden? `ja` bis zur Höchstdauer; darüber `nein`, außer es liegen besondere Umstände vor, die die Vermittlung wesentlich erschweren
    oder verzögern: dann ist eine „entsprechend längere“ Frist erlaubt, deren Maß der Text nicht bestimmt (`offen`). Gilt nicht für Nicht-Verbraucher und nicht für andere Vermittlungen (`offen`). -/
def dauerZulaessig (verbraucher : Bool) (v : Vermittlung) (monate : Nat) (besondereUmstaende : Wertung) : Wertung :=
  if !verbraucher then .offen
  else match hoechstdauerMonate v with
    | none => .offen
    | some m =>
      if monate ≤ m then .ja
      else match besondereUmstaende with
        | .nein => .nein
        | _ => .offen

/-- Befund (§ 30c Abs 1, beidseitig): Bestand an Wohnungen: drei Monate ja, vier nein. Eigentum: sechs Monate ja, sieben nein (ohne besondere Umstände). -/
theorem dauer_grenzfaelle :
    dauerZulaessig true .bestandWohnung 3 .nein = .ja ∧ dauerZulaessig true .bestandWohnung 4 .nein = .nein ∧
    dauerZulaessig true .eigentumWohnungEinfamilienhausGrundstueck 6 .nein = .ja ∧
    dauerZulaessig true .eigentumWohnungEinfamilienhausGrundstueck 7 .nein = .nein := by
  decide

/-- Befund (§ 30c Abs 2): Ohne besondere Umstände ist eine längere Dauer nicht zulässig. -/
theorem laenger_ohne_umstaende_nein (v : Vermittlung) (m h : Nat) (hm : hoechstdauerMonate v = some h) (hl : h < m) :
    dauerZulaessig true v m .nein = .nein := by
  simp [dauerZulaessig, hm]
  omega

/-- Befund (§ 30c Abs 2): Bei besonderen Umständen ist die längere Dauer nicht verboten, ihr Maß bleibt offen. -/
theorem laenger_mit_umstaenden_offen (v : Vermittlung) (m h : Nat) (hm : hoechstdauerMonate v = some h) (hl : h < m) :
    dauerZulaessig true v m .ja = .offen := by
  simp [dauerZulaessig, hm]
  omega

/-- Befund (§ 30c): Für Nicht-Verbraucher und für Vermittlungen, die § 30c nicht nennt, sagt die Bestimmung nichts (`offen`, nie `ja` oder `nein`). -/
theorem dauer_nicht_geregelt (m : Nat) (w : Wertung) :
    dauerZulaessig false .bestandWohnung m w = .offen ∧ dauerZulaessig true .sonstige m w = .offen := by
  simp [dauerZulaessig, hoechstdauerMonate]

/-- Beispiele (alle Ausgänge): zwei Monate Bestand: ja; fünf Monate Bestand ohne Umstände: nein; fünf Monate mit Umständen: offen. -/
theorem beispiele_dauer :
    dauerZulaessig true .bestandWohnung 2 .nein = .ja ∧ dauerZulaessig true .bestandWohnung 5 .nein = .nein ∧
    dauerZulaessig true .bestandWohnung 5 .ja = .offen := by
  decide

/-! ## Schriftform und Unabdingbarkeit (§ 31) -/

/-- @key p31/abs1/satz1, p31/abs1/z1, p31/abs1/z2, p31/abs1/z3

    Die Vereinbarungen des § 31 Abs 1; `wegfallAufschiebenderBedingung` kommt aus RS0130739 (vom Formzweck erfasst), `sonstige` ist alles andere. -/
inductive Vereinbarung where
  /-- Z 1: Ersatz von Aufwendungen auf Grund zusätzlicher Aufträge (§ 9 MaklerG). -/
  | aufwendungsersatzZusaetzlicheAuftraege
  /-- Z 2: Abschluss und Verlängerung von Alleinvermittlungsaufträgen (§ 14 MaklerG). -/
  | alleinvermittlungsauftrag
  /-- Z 3: besondere Vereinbarungen für Fälle fehlenden Vermittlungserfolgs (§ 15 MaklerG). -/
  | fehlenderVermittlungserfolg
  /-- RS0130739: Abgehen von einer vereinbarten aufschiebenden Bedingung. -/
  | wegfallAufschiebenderBedingung
  | sonstige
  deriving DecidableEq, Repr

/-- @key p31/abs1/satz1

    Die Form der Vereinbarung (§ 31 Abs 1; RS0129488). Alle Felder sind Pflichtfelder. -/
structure Form where
  /-- Ein geschriebener Text. -/
  geschriebenerText : Bool
  /-- Die Unterschriften der Parteien (RS0129488). -/
  unterschriftenDerParteien : Bool
  /-- Die Regelung ist dem Verbraucher deutlich erkennbar und eindeutig (Ausdrücklichkeit nach RS0129488). -/
  ausdruecklich : Wertung

/-- @key p31/abs1/satz1, p31/abs1/z1, p31/abs1/z2, p31/abs1/z3

    § 31 Abs 1: Die Vereinbarung ist nur rechtswirksam, wenn sie ausdrücklich und schriftlich erfolgt; Schriftform nach RS0129488 mit Unterschriften der Parteien. Andere Vereinbarungen regelt § 31 Abs 1 nicht (`offen`). -/
def wirksamAbs1 (v : Vereinbarung) (f : Form) : Wertung :=
  match v with
  | .sonstige => .offen
  | _ => und (ofBool (f.geschriebenerText && f.unterschriftenDerParteien)) f.ausdruecklich

/-- Befund (§ 31 Abs 1): Ohne geschriebenen Text ist die Vereinbarung unwirksam. -/
theorem ohne_schriftform_unwirksam (v : Vereinbarung) (f : Form) (hv : v ≠ .sonstige) (h : f.geschriebenerText = false) :
    wirksamAbs1 v f = .nein := by
  cases v <;> simp_all [wirksamAbs1, ofBool, und]

/-- Befund (§ 31 Abs 1): Sonstige Vereinbarungen regelt die Bestimmung nicht. -/
theorem sonstige_offen (f : Form) : wirksamAbs1 .sonstige f = .offen := rfl

/-- Die Bestimmungen, von denen § 31 Abs 2 nicht zum Nachteil des Verbrauchers abgegangen werden darf. -/
inductive Vorschrift where
  /-- §§ 30a bis 31 Abs 1 KSchG. -/
  | kschgParagraph30aBis31Abs1
  /-- § 2 Abs 2 MaklerG. -/
  | maklerGParagraph2Abs2
  /-- § 3 MaklerG. -/
  | maklerGParagraph3
  /-- § 9 MaklerG. -/
  | maklerGParagraph9
  /-- § 10 MaklerG. -/
  | maklerGParagraph10
  /-- § 28 Z 4 und Z 5 MaklerG. -/
  | maklerGParagraph28Z4Z5
  /-- § 39 MaklerG. -/
  | maklerGParagraph39
  /-- Jede andere Vorschrift. -/
  | andere
  deriving DecidableEq, Repr

/-- @key p31/abs2

    § 31 Abs 2: Darf von der Vorschrift abgegangen werden, wenn die Abweichung (`nachteil`) für den Verbraucher nachteilig ist? Bei den genannten Vorschriften: nachteilig `nein`, sonst `ja` (nur der Nachteil ist verboten); sonst regelt § 31 Abs 2 nichts (`offen`). -/
def abweichungWirksam (verbrauchervertrag : Bool) (v : Vorschrift) (nachteil : Wertung) : Wertung :=
  if !verbrauchervertrag then .offen
  else match v with
    | .andere => .offen
    | _ => nicht nachteil

/-- Befund (§ 31 Abs 2): Eine nachteilige Abweichung von einer zwingenden Bestimmung ist unwirksam. -/
theorem nachteil_unwirksam (v : Vorschrift) (h : v ≠ .andere) : abweichungWirksam true v .ja = .nein := by
  cases v <;> simp_all [abweichungWirksam, nicht]

/-- Befund (§ 31 Abs 2): Eine Abweichung, die den Verbraucher nicht benachteiligt, ist nicht ausgeschlossen. -/
theorem vorteil_wirksam (v : Vorschrift) (h : v ≠ .andere) : abweichungWirksam true v .nein = .ja := by
  cases v <;> simp_all [abweichungWirksam, nicht]

/-- Befund (§ 31 Abs 2): Außerhalb des Verbrauchervertrags und für andere Vorschriften sagt die Bestimmung nichts (`offen`). -/
theorem abweichung_nicht_geregelt (v : Vorschrift) (n : Wertung) :
    abweichungWirksam false v n = .offen ∧ abweichungWirksam true .andere n = .offen := by
  simp [abweichungWirksam]

/-- Beispiele (alle Ausgänge): schriftlich, unterschrieben, ausdrücklich: ja. Nicht geschrieben: nein. Ausdrücklichkeit offen: offen. -/
theorem beispiele_form :
    wirksamAbs1 .alleinvermittlungsauftrag ⟨true, true, .ja⟩ = .ja ∧ wirksamAbs1 .alleinvermittlungsauftrag ⟨false, true, .ja⟩ = .nein ∧
    wirksamAbs1 .alleinvermittlungsauftrag ⟨true, true, .offen⟩ = .offen ∧ wirksamAbs1 .sonstige ⟨true, true, .ja⟩ = .offen := by
  decide

end AustrianLawLean.KSchG.Immobiliengeschaefte
