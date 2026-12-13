# Review BauRG (Vorbereitung für den PR), Gemini nicht verfügbar

Zwei unabhängige Durchgänge durch frische Claude-Subagenten (Gemini: Kontingent erschöpft), nach `.agents/skills/semantische-pruefung/SKILL.md`. Teil 1: Gesetzestext gegen Modell; Teil 2: nur die Lean-Aussagen.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2, Teil 1: „`dauer_grenzen` mit beiden Zählweisen vereinbar“ | Falsch; Bullet unter „Nicht modelliert“ in `BauRG/Bestellung.lean` umgeschrieben: Sätze gelten nur für Erlöschen mit Beginn des Tages `ende`, sonst Grenzen um einen Tag verschoben. |
| Klasse 3: `pfandsicherheitErfuellt` und Annuitäten | Unter „Nicht modelliert“ in `BauRG/Erloeschen.lean` als Lesart vermerkt. |
| Klasse 3: Befund zu `verfall_mono` („Rückstand“) | Formulierung auf die Schwelle der Klausel geändert. |
| Klasse 3: `nurTeilEinesGebaeudes` Bool; Veräußerungsbeschränkungen | Unter „Nicht modelliert“ ergänzt (Eingabe ist das Ergebnis der Abgrenzung nach RS0134681; RS0134681 inzwischen im Wortlaut gelesen). |
| Klasse 3, Teil 2: `frage_verzug`, `frage_entschaedigung` Antworten über dem Satz | Antworten eingeschränkt (Folge der unzulässigen Klausel offen; § 9 Abs 1 nicht modelliert). |
| Klasse 4 | Nicht einzeln aufgeführt; Berichte unten im Wortlaut. |

## Bericht Teil 1 (Gesetzestext)

# Review BauRG-Paket (Bestellung, Erloeschen, Wert, Fragen/Baurecht)

Maßstab: Skill semantische-pruefung. Geprüft gegen die RIS-Texte in `.ris-cache/` (NOR12035382, 12035380, 12035383, 12035384, 12023178, 12035386, 12023186/87/88, 40138422, 40013404) und gegen `judikatur.txt`. Jede Zahl der Sätze, Docstrings, Fragen und Befunde ist nachgerechnet.

## Was stimmt (Kurzprotokoll)

* Zitate der §§ 1, 3, 4, 5, 7, 9, 13, 16, 17, 18 und § 1374 ABGB stehen wortgleich im Cache (auch das „aufeindanderfolgende“ des Gesetzes).
* § 3 Abs 1: beide Grenzen inklusive (`≤` auf beiden Seiten), Klemmregel über `Datum.plusJahre`. Rechenbeispiele stimmen.
* § 9 Abs 2: `bauwert / 4` rundet ab. 24 000 000 Cent ergeben 6 000 000 Cent, 7 Cent ergeben 1 Cent, 3 Cent ergeben 0 Cent. `entschaedigung_viertel` (4E ≤ B < 4E+4) stimmt, die Prosa „weniger als einen Cent darunter“ ebenfalls.
* § 13: `bescheinigung_grenze` stimmt. 31. 12. 2026 plus 3 Monate ergibt 31. 3. 2027, 30. 11. 2026 ergibt wegen der Klemmregel den 28. 2. 2027. `bescheinigung_spaeter_antrag` sagt, was die Prosa sagt.
* § 16: `(m+6)/12` ergibt 5 Monate gleich 0, 6 gleich 1, 17 gleich 1, 18 gleich 2. 697 Monate (58 Jahre) ergeben 17 400 000 Cent, 702 Monate (59 Jahre) ergeben 17 700 000 Cent, und 100001·33/100 ergibt 33 000 (nicht 33 000,33). `wert_summe` hat die Hypothese `≤ 1200`, und die Prosa nennt sie.
* § 17: Schwellen `< 120`, `≤ 540` und `> 540` entsprechen Z 1 bis 3. Die vier Werte in `bauzins_sprung` stimmen (11 900 000 / 12 000 000 / 12 000 000 / 18 000 000).
* § 18 und `massgebendesEnde`: stimmt, und der Docstring weist aus, dass `massgebendesEnde_hoechstes` nur `dauerZulaessig` entfaltet.
* Ergebnistypen: `zulaessig` wertet Tatsachenmängel vor den Wertungen aus (feststehend schlägt offen). Es gibt keine Bool-Voreinstellungen und keine Projektion von `Wertung` auf `Bool`. Die Eingabestruktur trägt keine Defaults.
* Rechtssätze RS0052489 (zwei Sätze), RS0118459, RS0118460, RS0118461, RS0052476, RS0129004, RS0052450, RS0103290 und RS0108048 sind wörtlich wie in `judikatur.txt` bzw. im Erloeschen-Kopf zitiert. ECLI-Jahre und Geschäftszahlen passen. Die Spannung zu § 4 Abs 2 ist richtig beschrieben: RS0052489 „einziger Grund“ gegen RS0118460 „nicht gesagt, dass nicht wichtige Auflösungsgründe…“.
* Nicht prüfbar: RS0134681 (Wortlaut, Geschäftszahl, Datum). Es steht nicht in `judikatur.txt`. Der Wortlaut wurde nicht verglichen.

## Funde

### Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung)

Keine. Richtungen und Rundungen sind in beiden Richtungen mit Zahlen geprüft. Der Abzug in `wertGrundstueck` ist exakt, weil `wertBaurecht ≤ gesamtwert` gilt. Die Abrundung in `wertBaurecht` und `entschaedigung` ist als Lesart ausgewiesen.

### Klasse 2 (direkter sachlicher Widerspruch Prosa gegen Satz)

**2.1 `Bestellung.lean`, Abschnitt „Nicht modelliert“, vorletzter Punkt: „`dauer_grenzen` ist mit beiden Zählweisen vereinbar“ ist falsch.**
Das Modell setzt `ende` als Tag des Erlöschens und rechnet `plusJahre beginn 10 ≤ ende ≤ plusJahre beginn 100`. Das passt nur zur Zählweise „Erlöschen mit Beginn des Tages `ende`“. Erlischt das Baurecht mit Ablauf des Tages `ende`, was bei einem Vertrag „zehn Jahre ab 1. 3. 2027, bis 28. 2. 2037“ die übliche Lesart ist, kehren sich beide Grenzfälle um:
* `⟨2037, 2, 28⟩` hätte genau zehn Jahre (zulässig), das Modell sagt `false` (`dauer_grenzen`, zweites Glied).
* `⟨2127, 3, 1⟩` hätte hundert Jahre und einen Tag (unzulässig), das Modell sagt `true` (drittes Glied und `frage_dauer`).

Die Grenzsätze, der Befund „ein Tag weniger oder mehr ist es nicht“ und die Frage gelten also nur für die eine Zählweise. Vorschlag: den Satz im Abschnitt „Nicht modelliert“ umkehren (nur mit Zählweise „Beginn“ vereinbar). Alternativ im Docstring von `Bestellung.ende` festschreiben, dass `ende` der erste Tag ohne Baurecht ist, und die Frage so formulieren („Baurecht endet am 1. März 2037“).

### Klasse 3 (überzogen, nicht mitbewiesen, Typfrage)

**3.1 `Erloeschen.lean`, `pfandsicherheitErfuellt` (Zeilen 166 bis 173): Das Raten-Intervall `≤ 12` Monate gilt im Modell auch für Annuitäten.**
§ 7 lautet: „durch die vereinbarten Annuitäten oder durch gleichmäßige in Zeitabschnitten von höchstens einem Jahre fällige Ratenzahlungen“. Der Zeitabschnitt hängt nach dem Wortlaut an den Ratenzahlungen. Der Docstring ordnet beide Alternativen dem Feld `tilgungswieVorgeschrieben` zu, die Funktion verlangt aber zusätzlich immer `ratenAbstandMonate ≤ 12`. Eine Annuität mit 18 Monaten Abstand ergibt damit `false`. Das ist nur eine Lesart, die weder als Lesart noch unter „Nicht modelliert“ steht. Vorschlag: die Tatsache in zwei Felder teilen (Annuitäten oder gleichmäßige Raten) und das Intervall nur bei den Raten prüfen, oder die Enge ausdrücklich als Lesart nennen.

**3.2 `Bestellung.lean`, Befund „Zwei Jahre Rückstand“ (`verfall_mono`): Die Prosa sagt etwas anderes als der Satz.**
Der Befund schreibt, `verfall_mono` zeige, „dass ein längerer Rückstand nie wieder unzulässig macht“. Der Satz handelt von der Schwelle der Klausel (`verfallNachJahren`, `n ≤ m`), nicht vom tatsächlichen Rückstand. Ein Rückstand ist nicht unzulässig. Der Satz sagt: Eine Klausel mit höherer Schwelle ist nie unzulässig, wenn eine mit niedrigerer zulässig ist. Der Befund soll das sagen. Der Satz `verzugsfolge` bzw. `titel_gdw` ist der zum tatsächlichen Rückstand.

**3.3 `Bestellung.lean`, Feld `nurTeilEinesGebaeudes : Bool` gegen RS0134681 und AGENTS 3.2.**
Der Kopf zitiert RS0134681: Die Abgrenzung selbständiges Gebäude gegen Gebäudeteil hänge von bautechnischen Umständen ab, und `nurTeilEinesGebaeudes` sei „das Ergebnis dieser Abgrenzung als Eingabe“. Eine Abgrenzung nach einem unbestimmten Rechtsbegriff ist eine Wertung. Nach den Repo-Regeln gehört dafür `Wertung` hin, nie `Bool`. Mit `Bool false` ist „Gebäudeteil“ ein feststehender Mangel, und `.offen` ist nicht ausdrückbar. Dieselbe Frage stellt sich bei `Bauzins.ausmassBestimmt` und `faelligkeitBestimmt`, die allerdings eher Tatsachen sind. Vorschlag: `Wertung` oder eine Begründung als Tatsache im Docstring. Der Verstoß ist nicht ratchet-relevant (kein Default).

**3.4 Veräußerungsbeschränkungen (RS0118459, im Kopf zitiert) fehlen im Modell und unter „Nicht modelliert“.**
RS0118459 nennt ausdrücklich Veräußerungsbeschränkungen, die ein Zuwiderhandeln mit dem Erlöschen sanktionieren, als Verstoß gegen § 4. In `judikatur.txt` stehen RS0052496 und RS0110788: Veräußerungsbeschränkungen ohne Auflösungsfolge sind zulässig. Das Feld `weitererBeendigungsgrund` spricht nur von „Kündigungs- oder Verwirkungsmöglichkeit“, und der Abschnitt „Nicht modelliert“ nennt die Veräußerungsbeschränkung nicht. Ein Leser erwartet, dass das Modell eine solche Klausel erfasst. Vorschlag: im Feld-Docstring ausdrücklich einschließen (RS0118459 trägt es) oder unter „Nicht modelliert“ aufführen. RS0052496 und RS0110788 als Quelle nennen.

### Klasse 4 (kleinere Unschärfen)

**4.1 `Bestellung.lean`, Übergangsrecht nicht genannt.**
`judikatur.txt` enthält RS0052453 und RS0052469: Nach § 3 Abs 2 aF waren Wertsicherungen verboten, Art III Abs 2 BauRGNov 1990 behandelt Altverträge. Das Modell hat keinen Stichtag und wendet die Fassung ab 1. 7. 1990 auf jeden Vertrag an. Unter „Nicht modelliert“ fehlt „Verträge vor dem 1. 7. 1990 (BauRGNov 1990, Art III)“. Die Dauergrenzen vor 1990 konnte ich ohne RIS nicht prüfen, sie sind ebenfalls nicht erwähnt.

**4.2 `Bestellung.lean`, § 13 Satz 1 nicht unter „Nicht modelliert“.**
Modelliert ist nur die Frist von Satz 2. Satz 1 (Inhalt der Bescheinigungen: keine Ansprüche mit Vorzugsrecht) fehlt in der Liste. Die Liste nennt „8, 10 bis 12“, aber nicht § 13 Satz 1 und nicht § 14.

**4.3 `Bestellung.lean`, `dauerZulaessig`/`maengel`: ungültige Kalenderdaten werden als `Mangel.dauer` ausgegeben.**
Ein ungültiges Datum (31. 2.) liefert `false` und damit „Mangel Dauer“, obwohl es keine Aussage über die Dauer ist („nicht modelliert“ als „nein“). Das ist im Docstring zwar genannt („beide Daten müssen gültige Kalendertage sein“), aber nicht als eigener Ausgang. Kein Satz zeigt es.

**4.4 `Bestellung.lean`, RS0052489 im Kopf: dritter Satz weggelassen.**
Der Rechtssatz endet mit „Andere Interessen des Grundeigentümers, etwa die vertragsgemäße Errichtung und Nutzung des Gebäudes, können eine Verwirkungsklausel oder Kündigungsklausel nicht gültig machen.“ Der Satz ist für `weitererBeendigungsgrund` einschlägig. Er stünde in Spannung zur Deutung der RS0052476 (Rückübertragungsvorbehalt bei Nichtvollendung des Bauwerks, „keine unzulässige auflösende Bedingung“), die der Kopf als „Grenze der Wertung `aufloesendeBedingung`“ liest. Die Verallgemeinerung auf „nicht jede Klausel mit Bedingungscharakter“ geht über RS0052476 hinaus und gehört als Analogie bzw. Lesart gekennzeichnet. Die Leser sollten den dritten Satz sehen.

**4.4a** Die Spannung nennt nicht, dass RS0052489 laut RIS-Fundstellenliste bis 5 Ob 174/25m (2026) bestätigt wird. Das stärkt die Darstellung nur, ist aber eine Vollständigkeitsfrage.

**4.5 `Wert.lean`, Befund „Je länger, desto mehr“.**
Die Aussage „der des Grundstücks nie zu“ trägt die Hypothese `b ≤ 1200` (`wertGrundstueck_anti`). Der Befund nennt sie nicht, sie steht nur im Docstring des Satzes.

**4.6 `Wert.lean`, `durchschnitt`.**
`durchschnitt s 0 = 0` (Nat-Division durch null) ergibt still 0, und die Gesamtdauer ist nur in ganzen Jahren eingebbar. Das ist weder als Annahme noch unter „Nicht modelliert“ vermerkt. Der Satz `durchschnitt_konstant` setzt `0 < jahre` voraus, die Funktion ist aber total. `durchschnitt` geht außerdem in keine andere Definition ein (`bauzinsWert` nimmt den Durchschnitt als Eingabe), die Verbindung ist reine Prosa.

**4.7 `Erloeschen.lean`, `pfandsicherheitErfuellt` als `Bool`.**
Der Docstring weist „kein Umkehrschluss“ aus. Das `false` heißt aber nur „Bedingungen nicht erfüllt“, nicht „nicht sicher“. Der Name ist ehrlich genug, ein Hinweis in der Frage fehlt, weil es keine Frage zu § 7 gibt. Optional: eine Frage mit der Antwort „§ 7 sagt nur, wann es als sicher anzusehen ist“.

**4.8 `Fragen/Baurecht.lean`.**
* `frage_entschaedigung`: Die Antwort behauptet „das Haus fällt an den Grundeigentümer (§ 9 Abs 1)“, was nicht modelliert und nicht bewiesen ist (§ 9 Abs 1 steht unter „Nicht modelliert“). Der Satz trägt nur die 60 000 €. Es fehlt auch, dass der Grundeigentümer zahlt und dass Pfandgläubiger (§ 10) betroffen sein können.
* `frage_dauer`: Die Antwort „ab dem 1. März 2037 (zehn Jahre) wäre es zulässig“ vermischt Beginn und Ende. Gemeint ist ein Ende nicht vor dem 1. 3. 2037 (siehe 2.1, abhängig von der Zählweise).
* `frage_verzug`: „Gilt das? Nein“. Das Modell zeigt nur `verfallZulaessig = false`. Die Rechtsfolge (Unwirksamkeit der Klausel, Eintragungshindernis nach RS0118460) ist nicht modelliert.
* `frage_wert`: § 16 gilt laut Gesetz nur, „soweit nicht das bedungene Entgelt die Grundlage der Gebührenbemessung bildet“. Der Kopf des Moduls nennt das, die Antwort nicht.
* `frage_bauzins_wertsicherung`: In Ordnung. Die Begriffe des Gesetzes stehen drin („Wert von Grund und Boden“).

**4.9 `Bestellung.lean`, Verfeinerbar/Exakt.**
Nach AGENTS 3.2 (Schnittstelle für Offen-Ausgänge) fehlen Instanz und `Exakt`-Satz. `zulaessig` ist read-once in den beiden Wertungen, `einmalig_exakt` würde greifen. Die Regel erzwingt es für neue Fach-Ergebnistypen mit eigenem Offen-Ausgang, hier ist das Ergebnis ein bloßer `Wertung`-Wert, daher nur Hinweis.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 9


## Bericht Teil 2 (Lean-Aussagen)

# Review 2: Lean-Aussagen BauRG (Bestellung, Erloeschen, Wert, Fragen/Baurecht)

Umfang: nur die Lean-Aussagen (Sätze, Beispiele, Typen) der Module `AustrianLawLean/BauRG/Bestellung.lean`,
`Erloeschen.lean`, `Wert.lean` und `AustrianLawLean/Fragen/Baurecht.lean`, nicht die Rechtsauslegung. Gelesen und von Hand
nachgerechnet, nicht gebaut (die Beweise sind nicht geprüft; geprüft sind Aussagen, Zahlenbeispiele, Richtungen).

## Was ohne Fund durchgegangen ist

* Alle Ungleichungsrichtungen (`entschaedigung_viertel`, `lesartStreng_impl_lax`, `wertBaurecht_mono`,
  `wertGrundstueck_anti`, `bauzins_konstant_mono`) stimmen mit ihrem Docstring und dem Befund überein. Zahlenproben:
  `4E ≤ B < 4E+4` richtig gelesen (Rest höchstens 3 Cent, also weniger als ein Cent Abstand zum Viertel);
  streng impliziert lax (plusJahre 5 ≤ erloschen impliziert plusJahre 4 ≤ erloschen); `jahreGerundet` (n+6)/12 gibt
  5 Monate 0, 6 Monate 1, 17 Monate 1, 18 Monate 2.
* Alle Rechenbeispiele nachgerechnet und richtig: `wertBaurecht 100001 396 = 33000` (33 Jahre, 3300033/100),
  697 Monate gibt 58 Jahre, 702 Monate gibt 59 Jahre, `bauzinsKonstant 1200000 119 = 11900000`, 120 gibt 12000000,
  540 gibt 12000000, 541 gibt 18000000; `pfand_grenzen` (2·10000001 > 20000000); `lesarten_unterscheiden_sich`.
* Voraussetzungen der Sätze sind erfüllbar (keine leeren Hypothesen): `verfall_mono` (n ≥ 2), `titel_gdw` (n ≥ 2),
  `wertBaurecht_le` und Folgesätze (Restmonate ≤ 1200), `durchschnitt_konstant` (jahre > 0),
  `bescheinigung_spaeter_antrag` (etwa Bescheinigung 31. 12. 2026, a = 1. 2. 2027, a' = 31. 3. 2027).
* Typen: Keine Bool-Voreinstellungen, Wertungen sind `Wertung` ohne Voreinstellung, `muster` setzt die Beispielwerte
  ausdrücklich. `zulaessig` wertet den feststehenden Mangel vor den offenen Wertungen aus (`mangel_schlaegt_offen`),
  projiziert keine Wertung auf `Bool`, `offen` wird nirgends wie `nein` behandelt.
* `verzugsfolge_ausgaenge` erreicht alle vier Ausgänge von `Verzugsfolge`. `ausgaenge` erreicht `ja`, `offen`, `nein`
  von `zulaessig`. `massgebendesEnde_beispiele` erreicht alle drei Zweige.

## Klasse 1 (verdrehte Ungleichungen, falsche Rundungsrichtung)

Keine.

## Klasse 2 (direkte sachliche Widersprüche)

Keine.

## Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

1. `Fragen/Baurecht.lean`, `frage_verzug` (Frage „Gilt das?“, Antwort „Nein“). Der Satz beweist nur
   `verfallZulaessig (some 1) = false`, also dass eine Klausel mit einem Jahr Schwelle nicht den Anforderungen des § 4 Abs 2
   entspricht. „Gilt das?“ fragt nach der Wirkung. `BauRG/Erloeschen.lean` sagt für diesen Fall ausdrücklich, das Modell
   entscheide die Folge nicht (`Verzugsfolge.klauselUnzulaessig`: „Die Folge entscheidet das Modell nicht“). Die Antwort
   „Nein, … kann nur … vereinbart werden“ ist der Gesetzestext, ein „Nein, das gilt nicht“ ist durch den Satz nicht gedeckt.
   Vorschlag: Antwort auf „Das entspricht nicht § 4 Abs 2; welche Folge das hat, sagt das Modell nicht“ ändern oder die
   Frage auf die Zulässigkeit der Klausel („Ist eine solche Klausel zulässig?“) umstellen.
2. `Fragen/Baurecht.lean`, `frage_entschaedigung`. Die Antwort enthält zwei weitere Aussagen, die der Satz nicht beweist
   und die das Modell ausdrücklich nicht hat: „das Haus fällt an den Grundeigentümer (§ 9 Abs 1)“ (in `Erloeschen.lean` unter
   „Nicht modelliert“) und „Steht eine andere Entschädigung im Vertrag, gilt diese“ (nur der Einzelwert `some 0 = 0` ist
   bewiesen, `vereinbarung_geht_vor` wird nicht herangezogen). Der Satz beweist nur `entschaedigung none 24000000 = 6000000`
   und `entschaedigung (some 0) 24000000 = 0`. Vorschlag: die Aussage zu § 9 Abs 1 als „nicht modelliert“ kennzeichnen
   oder streichen, `vereinbarung_geht_vor` in den Satz aufnehmen.

## Klasse 4 (kleinere Unschärfen)

1. `Bestellung.lean`, Befund „Zwei Jahre Rückstand“ / `verfall_mono`: Die Prosa sagt, der Satz zeige „für alle
   Jahreszahlen, dass ein längerer Rückstand nie wieder unzulässig macht“. Der Satz handelt von der Schwelle der Klausel
   (`verfallZulaessig (some n)`, `n ≤ m`), nicht von einem tatsächlichen Rückstand; für den tatsächlichen Rückstand ist
   `Erloeschen.titel_gdw` zuständig. Prosa an den Satz angleichen („eine Klausel mit längerer Schwelle bleibt zulässig“).
2. `Bestellung.lean`, Befund „Dauer, beide Grenzen“: „ist bis zum 1. 3. 2037 (zehn Jahre) und von dort bis zum 1. 3. 2127
   zulässig“ liest sich wie „Ende bis 2037 zulässig“. Gemeint ist: Ende frühestens 1. 3. 2037 und spätestens 1. 3. 2127.
   Satz `dauer_grenzen` ist richtig, nur die Prosa ist missverständlich.
3. `Wert.lean`, Befund „Sprung bei fünfundvierzig Jahren“: „die Schwelle bei zehn Jahren ist stetig“ ist aus einem
   einzigen Zahlenbeispiel (`bauzins_sprung`, 119 gegen 120 Monate bei 1 200 000 Cent) verallgemeinert. Bewiesen ist die
   Monotonie (`bauzins_konstant_mono`), nicht Stetigkeit (Sprung von `z·119/12` auf `10·z`, etwa ein Zwölftel des
   Jahresbauzinses). „stetig“ durch „ohne Sprung nach unten“ ersetzen.
4. `Wert.lean`, Befund „Je länger, desto mehr“: Der Teil „der des Grundstücks nie zu“ gilt nur für Restdauern bis
   100 Jahre (`wertGrundstueck_anti` hat `hb : b ≤ 1200`; der Docstring nennt die Grenze, der Befund nicht).
5. `Wert.lean`, `massgebendesEnde_hoechstes`: Der Satz ist `h.2` aus `dauerZulaessig` und im Docstring als „entfaltet
   `dauerZulaessig`“ ausgewiesen, steht aber im Befund „Längste mögliche Dauer“ wie ein Ergebnis. Im Befund den
   Entfaltungscharakter nennen; der fachliche Gehalt liegt in `massgebendesEnde_beispiele`.
6. `Wert.lean`, `wertGrundstueck`: Das Modell rundet nur den Wert des Baurechts ab, der Wert des Grundstücks entsteht durch
   Subtraktion und wird dadurch bei nicht aufgehendem Betrag aufgerundet (Beispiel Gesamtwert 100 001, 396 Monate: Baurecht
   33 000, Grundstück 67 001 statt 67 000,67). Das entspricht dem Gesetz (Abzug), aber „Das Modell rundet in Cent ab“
   (Abschnitt „Nicht modelliert“) stimmt für das Grundstück nicht; im Docstring von `wertGrundstueck` ergänzen.
7. `Wert.lean`, `durchschnitt`: Bei `gesamtdauerJahre = 0` liefert die Nat-Division stillschweigend 0 (ein Bauzinsdurchschnitt
   von null), und die Gesamtdauer geht nur in ganzen Jahren ein, obwohl § 3 Abs 1 auch Bruchteile von Jahren zulässt
   (Beginn 1. 3. 2027, Ende 1. 9. 2040). Weder Hypothese noch Hinweis; `durchschnitt` wird zudem von `bauzinsKonstant` nicht
   verwendet (dort geht der Jahresbauzins direkt ein). Im Docstring oder unter „Nicht modelliert“ nennen.
8. Fehlende Beispiele zu Hauptsätzen (Nicht-Leerheit, AGENTS Abschnitt 4 Nr. 4): `bescheinigung_spaeter_antrag`,
   `zulaessig_monoton`, `wertGrundstueck_anti`, `massgebendesEnde_hoechstes`, `verfall_mono` haben keine
   Instanz, die ihre Hypothesen ausdrücklich erfüllt (die Hypothesen sind erfüllbar, aber kein `decide`-Beispiel zeigt es).
9. `Bestellung.lean`, `ausgaenge`: Nicht jeder Ausgang jedes Zweigs ist erreicht. Der Ausgang `offen` kommt nur über
   `aufloesendeBedingung := .offen`, nie über `weitererBeendigungsgrund := .offen` bei sauberen Tatsachen; die Bejahung
   `weitererBeendigungsgrund := .ja` allein fehlt (nur `aufloesendeBedingung := .ja`).
10. `Bestellung.lean`, `bescheinigungAktuell`, und `Erloeschen.lean`, `tilgungRechtzeitig`: Im Gegensatz zu `dauerZulaessig`
    prüfen sie nicht `gueltig`; bei einem ungültigen Datum (etwa 30. 2.) ist das Ergebnis nicht gedeckt (die Sätze nehmen
    `gueltig` als Hypothese). Kein Beispiel mit ungültigem Datum, auch nicht für `dauerZulaessig`.
11. `Bestellung.lean`, Typ `Bestellung`: `nurTeilEinesGebaeudes : Bool` ist laut Kopf (RS0134681) das Ergebnis einer
    Abgrenzung „selbständiges Gebäude oder Gebäudeteil“, also einer Wertung nach bautechnischen Umständen; als `Bool`
    steht dort bei `false` „kein Mangel“, und `zulaessig` kann so `ja` liefern, ohne dass die Abgrenzung offen bleiben
    könnte. Im Kopf ist es als Eingabe ehrlich deklariert; AGENTS verlangt für unbestimmte Rechtsbegriffe `Wertung`.
12. `Bestellung.lean`: `zulaessig` hat den Typ `Wertung` mit `zulaessig_monoton`, aber keine Instanz `Verfeinerbar` und
    keinen Satz `… : Monoton …` / `Exakt …` aus `Grundlagen.WertungSchnittstelle` (AGENTS Abschnitt 3.2, „Schnittstelle für
    Offen-Ausgänge“); `zulaessig` ist read-once in den beiden Wertungen, Exaktheit wäre also über `einmalig_exakt` zu haben.
    Zudem verweist `Erloeschen.lean` im Kopf auf „Review, Punkt 4.5“ (ein Verweis auf eine Review-Datei im Modul, die
    Aussage selbst gehört in den Text).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 12

