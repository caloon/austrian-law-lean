# Halten und Parken: Ausnahmen für kurzes Halten, Restbreite links in der Einbahnstraße (#1001, #1002)

Module: `StVO/HaltenParken.lean`, `StVO/HaltenParkenAllaussagen.lean`, `Fragen/HaltenParkenAllgemein.lean`. Quellen am 16. 12. 2026 im RIS gelesen: § 23 (`NOR40245674`), § 24 (`NOR40261448`) StVO;
alle Treffer des VwGH zu ‚StVO 1960 §24 Abs3 lite‘ (4), ‚§24 Abs3 litd‘ (15), ‚§24 Abs2a‘ (5), ‚§23 Abs3a‘ (6); die Volltexte von 93/02/0042, 2003/02/0240, 97/02/0489 und Ra 2017/02/0272.

## Was geändert wurde

**#1002, Ausnahmen**

* § 24 Abs 2a: neues Feld `Lage.kurzAusEinsteigen : Wertung := .offen`. Es wirkt nur beim Halten und nur gegen Abs 1 lit e. Ladezone und Taxistandplatz kommen im Modell nicht als eigenes Verbot vor und bleiben unter „Nicht modelliert“.
* § 23 Abs 3a: neues Feld `Lage.kurzAnhaltenAbs3a : Wertung := .offen`, dazu `Abs3aLage` und `abs3aAusnahme` mit den fünf Voraussetzungen des Wortlauts (begünstigtes Fahrzeug als Pflichtfeld, die übrigen dreiwertig). Es wirkt nur beim Halten und nur gegen Abs 1 lit d. „Angehalten“ meint hier Halten (VwGH 2001/02/0102).
* Sätze je Ausnahme: greift (`abs2a_greift`, `abs3a_greift`), greift nicht beim Parken (`abs2a_nicht_beim_parken`, `abs3a_nicht_beim_parken`), offen bleibt offen (`abs2a_offen`, `abs3a_offen`), je ein `example` mit Zahlen; dazu `abs2a_nur_lit_e` (VwGH 93/02/0071) und `abs3a_ja_gdw`.
* § 24 Abs 2: `verboten_nur_ohne_ausnahme` zeigt für jede Lage und alle 25 Verbote, dass „verboten“ nur herauskommt, wenn (wo Abs 2 gilt) `zeichenAnders = nein` ist und keine Ausnahme für kurzes Halten greift. Dazu `zeichen_hebt_auf` und `zeichen_offen_nie_verboten`.
* Die vier `…_pruefe`-Sätze galten nur für `lageNur`, das `zeichenAnders := nein` still setzte. Sie gelten jetzt für jede Lage, in der nur das eine Verbot in Frage steht, und nennen `zeichenAnders = nein` (und `kurzAusEinsteigen = nein` bzw. `kurzAnhaltenAbs3a = nein`) als Voraussetzung. Das Ergebnis ist bei Kreuzung, Schutzweg und Haltestelle gleich geblieben.
* Fragen: `frage_haltestelle` ergänzt, `frage_aussteigen` und `frage_taxi` neu.

**#1001, Restbreite**

* `EinbahnLinks` und `parkenLinksZuWenig` rechnen die Restbreite neben einem rechts **zulässigerweise** abgestellten Fahrzeug, nicht neben dem, was gerade dort steht (`rechts_frei_genuegt_nicht`, `links_breiteres_fahrzeug`, `links_schon_allein_zu_eng`). Ist nicht bekannt, was rechts stehen darf, bleibt das Ergebnis offen, außer es ist schon ohne Fahrzeug rechts zu eng.
* `freibleibendeFahrstreifen` (Restbreite geteilt durch 2,50 m) ist entfernt, ebenso `fahrstreifen_gdw` und `fahrstreifen_monoton`. Ersatz: `zuWenigRestbreite` mit der Wertung `restbreiteReicht` und `restbreite_monoton`.
* Die Altaussage `zuWenigFahrstreifen .einbahnLinks (some 1) = nein` bleibt: Sie rechnet mit der Zahl der Fahrstreifen und gibt nur den Wortlaut wieder. Falsch war der Weg von Zentimetern zu dieser Zahl.
* Frage `frage_einbahn_links` neu.

## Ergebnisänderungen

| Eingabe | bisher | jetzt | Beleg |
|---|---|---|---|
| Einbahnstraße links, 2,50 m bis 2,60 m Restbreite, gerade | lit e trifft nicht zu | **verboten** | VwGH 2003/02/0240 (`JWR_2003020240_20031121X02`): »… insofern zu korrigieren ist, dass nunmehr 2,60 m samt zusätzlichem Sicherheitsabstand frei zu bleiben haben« |
| Einbahnstraße links, über 2,60 m, gerade | lit e trifft nicht zu | Wertung `restbreiteReicht` (ohne Angabe offen) | derselbe; die Breite des Sicherheitsabstands nennt er nicht |
| Einbahnstraße links, rechts frei oder nur ein schmaler Pkw | nach der gerade freien Breite | nach der Breite neben einem rechts zulässigen, auch breiteren Fahrzeug | VwGH 93/02/0042 (`JWR_1993020042_19930630X04`): »… so hätte der Lenker angesichts der Subsidiarität des Parkens am linken Fahrbahnrand davon ausgehen müssen, daß am rechten Fahrbahnrand in der Folge ein breiteres Fahrzeug abgestellt werden …« |
| Gegenverkehr, ab 5,00 m Restbreite, gerade | lit d trifft nicht zu | Wertung `restbreiteReicht` (ohne Angabe offen) | VwGH 1352/67 (VwSlg 7356 A/1968): »… nur dann gesprochen werden, wenn die restliche Fahrbahnbreite mindestens 5 m beträgt« (notwendig, nicht hinreichend); Korrektur der 2,50 m in 2003/02/0240 |
| Halten im Haltestellen- oder Kreuzungsbereich, Ausnahme nicht angegeben (bisher bei `lageNur` bzw. `zeichenAnders = nein`) | verboten | offen | § 24 Abs 2a, § 23 Abs 3a |

Unverändert: Gegenverkehr unter 5 m ist verboten, jetzt mit dem Rechtssatz zu lit d selbst belegt.

**Zitatfehler behoben:** Der Dateikopf führte VwGH 2003/02/0240 als Bestätigung (‚ebenso‘) der 2,50 m an. Der Rechtssatz korrigiert sie. Eingetragen in `CORRECTIONS.md` (drei Zeilen).

## Offene Rechtsfragen

1. Wie breit muss der zusätzliche Sicherheitsabstand sein? VwGH 2006/02/0165 und 2007/02/0296 (`.X02`) sagen, dass 10 cm in Summe kein »risikoloses« Vorbeifahren erlauben, aber zum Abschleppen (§ 89a Abs 2 StVO); `.X01` bestätigt dort die 2,60 m samt Sicherheitsabstand. Im Kopf als starker Anhaltspunkt zitiert, der Sicherheitsabstand bleibt eine Wertung (`restbreiteReicht`), keine feste Grenze.
2. Gilt die Korrektur auf 2,60 m je Fahrstreifen auch bei Gegenverkehr (dann mehr als 5,20 m)? Dazu wurde kein Rechtssatz gefunden; VwGH 81/03/0051 (`.X01`: 4,40 m Restbreite auf einer Durchzugsstraße mit Bussen, zwei Fahrstreifen à 2,50 m, zu wenig) liegt noch unter 5 m und beantwortet es nicht. Im Modell ab 5 m Wertung; auch 9 m ohne Angabe von `restbreiteReicht` bleiben offen (`frage_fahrstreifen`).
3. Welche Breite ist rechts anzusetzen, wenn dort kein Lkw zu erwarten ist? Im Entscheidungstext von 93/02/0042 (`JWT_1993020042_19930630X00`, nicht im Rechtssatz) steht, der Beschwerdeführer habe »umsomehr« damit rechnen müssen, als sich auf der rechten Straßenseite eine Ladezone für Lastkraftwagen befand; ebenso die Fahrbahnbreite von 5,90 m. Der Rechtssatz beschränkt den Satz nicht auf eine Ladezone. Im Modell Eingabe.
4. VwGH 97/02/0489 sagt zu lit d, auf »eine konkrete Mindestbreite der beiden Fahrstreifen« werde »nicht abgestellt«, und hält 4,83 m Fahrbahnbreite in einer Nebengasse für in der Regel ausreichend. Das Modell versteht das als Aussage zur ganzen Fahrbahn (ob dort Gegenverkehr stattfindet), gestützt auf Ra 2017/02/0272. Wer es auf die Restbreite bezieht, käme zwischen 4,83 m und 5 m zu „offen“.

## Nicht erfasst

* Abs 2a für Ladezonen und Taxistandplätze; § 23 Abs 3a, soweit er das Halten in zweiter Spur erlaubt.
* Eine Bodenmarkierung, die den Haltestellenbereich über 15 m hinaus ausdehnt (Vorbehalt in Abs 1 lit e selbst, nicht Abs 2).

Inoffiziell, keine Rechtsauskunft.
