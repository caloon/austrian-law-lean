Gemini nicht verfügbar (Kontingent erschöpft). Frische Claude-Agenten nach dem Skill, getrennt nach Gesetz und nach den Lean-Aussagen.

# Gegenprüfung 2: Gesetzeswortlaut gegen Modell

# Review (Claude 1): Bauabstand OÖ, Kärnten, Steiermark, Tirol und Fragen/Strassen

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` gegen die RIS-Seiten unter
`fleet/state/ris-web/strassen-bauabstand-vier-laender/A*-par*.html.txt`. Nichts gebaut, keine Datei geändert.

## Allgemein bestätigt (kein Fund)

* Alle Grenzen sind richtig gelesen. „innerhalb“ wird als `abstand ≤ Grenze` gelesen (OÖ 8 m, Ktn 15 m, Stmk 15/5/5/2 m, OÖ Anrainer 25/50 m).
  „mindestens“ und „nicht unterschritten“ werden als `Grenze ≤ abstand` gelesen (Ktn 4/2/1 m, Tir 10/5/3 m, Untergrenze 5 m). Das ist je als Lesart gekennzeichnet.
* Feststehend schlägt offen: Unter der Untergrenze (Ktn, Tir) und bei „nicht geregelt“ (Stmk, Tir) wird vor der Wertung entschieden.
* Keine Projektion einer Wertung auf `Bool`. `Bool` kommt nur bei reinen Abstandsfragen vor (`inZone`, `zustimmungNoetig`).
* Die wörtlichen Zitate und die Dokumentnummern stimmen mit den RIS-Seiten überein. Die Schreibfehler des Gesetzes („Einlagen“, „Straßen-verwaltung“) sind übernommen.
* Die Antworten Ja/Nein/Offen in `Fragen/Strassen.lean` folgen der Konstruktion. Ausnahmen stehen unten.

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Keine.

## Klasse 2 (direkte sachliche Widersprüche)

1. `TirStrG/Bauabstand.lean`, `pruefe` (Zeile 143 bis 145), Satz `bauland_nicht_modelliert` (Zeile 188 bis 192), Befund „Im Bauland gilt die Bauordnung“ und `Lage`-Docstring.
   Der Satz behauptet für jede Straße, „im Bauland entscheidet die Tiroler Bauordnung 2022“, und `pruefe .bauland …` ist für alle `Strasse`-Werte `imBaulandNichtModelliert`.
   § 49 Abs 2 Satz 1 beginnt aber „**Abweichend vom Abs. 1** müssen – unbeschadet des Abs. 4 – oberirdische bauliche Anlagen von Landesstraßen B auf den als Freilandstraßen … geltenden Strecken mindestens 10 m entfernt sein“.
   Für Landesstraßen B auf Freilandstrecken gilt die 10-m-Regel also auch im Bauland und in Gebieten mit Bebauungsplan. Dort verdrängt die Bauordnung sie nicht.
   Das Ergebnis ist nur „nicht modelliert“ und deshalb nicht falsch. Die Prosa im Satz und im Befund stimmt aber nicht mit dem Wortlaut überein.
   „Nicht modelliert“ nennt diesen Punkt nicht. Der Eintrag „Landesstraßen B nur auf Freilandstrecken“ betrifft nur die Strecke, nicht die Lage.
   Vorschlag: den Docstring auf „außer Landesstraße B auf Freilandstrecke (Abs 2 Satz 1, ‚abweichend vom Abs. 1‘)“ einschränken, in „Nicht modelliert“ aufnehmen. Alternativ `.bauland .landesB` rechnen.

## Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

1. `KtnStrG/Bauabstand.lean`, `Ergebnis1.verboten`, `abs1Pruefe`, Befund „ohne Ausnahme verboten“, Frage `frage_ktn_gebaeude_landesstrasse`; „Nicht modelliert“ zu § 49.
   § 49 Abs 1 K-StrG ist im Kopf zitiert, aber nicht modelliert und nicht unter „Nicht modelliert“ aufgeführt. Dort steht nur „§ 49 Abs 2 bis 4“.
   Nach § 49 Abs 1 entscheidet die Straßenbehörde auf Antrag über die Ausnahmebewilligung nach § 48 Abs 1 und 2, wenn die Zustimmung der Straßenverwaltung nicht binnen sechs Wochen erteilt wird.
   Die Wertung `nein` („Straßenverwaltung stimmt nicht zu“) ergibt im Modell endgültig `verboten` bzw. `zuNah`. Der Wortlaut lässt den Weg über die Straßenbehörde offen.
   Der Docstring von `abs1Pruefe` definiert `ausnahme` als „ob die Straßenverwaltung zustimmt“. Das passt nicht zu „verboten“.
   Vorschlag: § 49 Abs 1 (und Abs 2, Verweis auf § 48 Abs 3) unter „Nicht modelliert“ nennen. `verboten` als „ohne Ausnahme der Straßenverwaltung nicht zulässig, Ersatzentscheidung der Behörde nicht modelliert“ beschreiben.
2. `StmkStrG/Bauabstand.lean`, `Ergebnis.nichtVorzunehmen`, Befund „folgt aus Z 2 ohne Ausnahme“.
   Das gleiche Problem wie in Ktn. § 24 Abs 1 Z 4 („Wird die Zustimmung nicht binnen sechs Wochen … entscheidet auf Antrag die Landesregierung bzw. die Gemeinde über die Ausnahmebewilligung“) steht im Kopf, fehlt aber in „Nicht modelliert“.
   Dort stehen Abs 3 und Z 5, aber nicht Z 4.
   Zusätzlich vermischt der Docstring von `pruefe` zwei Fragen: „ob die Straßenverwaltung zustimmt“ und „Rücksichten nicht beeinträchtigt“.
3. `TirStrG/Bauabstand.lean`, `mindestAbstand` (Zeile 113 bis 115) und Satz `mindest_tabelle` (letzte Zeile: `.andere .einfriedung 4 nein = .zuNah`).
   Der Satz beweist als Gesetzesinhalt, dass eine Einfriedung an einer „anderen“ Straße 5 m braucht (`zuNah` bei 4 m). Der Docstring des Satzes nennt Einfriedungen nicht, und der Befund „mindest_tabelle“ enthält keinen Hinweis auf die Lesart.
   Nur „Nicht modelliert“ nennt sie, als „Lesart“. Der Wortlaut spricht eher gegen diese Lesart.
   § 49 Abs 2 lit a nimmt „die Einfriedungen“ aus der festen Tabelle aus. Abs 5 regelt Einfriedungen im Einzelfall, für Landesstraßen höchstens 10 m und „bei den übrigen Straßen höchstens … 5 m“.
   Abs 6 knüpft die Beseitigung an Abs 2 lit a oder b, und Abs 7 regelt die Einfriedung gesondert. Das spricht dafür, dass Einfriedungen insgesamt aus lit a herausfallen. Dann wäre für „andere“ Straßen `nichtGeregelt` ehrlicher, und der Befund (Landesstraße L) behandelt „andere“ und L dann ungleich.
   Das Modell gibt für „andere“ eine feste Grenze und für L nicht. Dasselbe gilt für Einfriedungen an Landesstraßen B (10 m, ebenfalls nur in „Nicht modelliert“ als Lesart erwähnt).
   Vorschlag: den Satz um die Einfriedungszeile kürzen oder als eigenen Lesart-Satz abtrennen. Docstring und Befund anpassen.
4. `Fragen/Strassen.lean`, `frage_stmk_schneezaun`.
   Die Frage lautet „Gilt dafür die Einfriedungsgrenze von 5 m?“, die Antwort „**Offen** (das Modell sagt ‚nicht geregelt‘)“.
   Die Frage nach der Einfriedungsgrenze ist nach dem Wortlaut aber entschieden: Sie gilt nicht, denn solche Zäune sind ausgenommen. Offen ist nur, ob etwas anderes gilt. Die Antwort „Offen“ stimmt nicht mit dem Beweis `nichtGeregelt` überein.
   Außerdem verwendet die Frage „den Schnee nicht am Räumen hindert“. Das Gesetz sagt „Zäune, welche die **Ablagerung** von Schnee nicht behindern“ (Fachbegriff, vgl. die Lehre aus AP 10).
   Vorschlag: „Nein, die Einfriedungsgrenze gilt für solche Zäune nicht; ob eine andere Grenze gilt, regelt § 24 nicht (nicht geregelt)“ und den Gesetzesbegriff übernehmen.
5. `Fragen/Strassen.lean`, `frage_ooe_anrainer_40`.
   Die Frage lautet „Ich **wohne** 40 m neben einer Landesstraße … Bin ich Anrainer?“. Antwort „Ja“.
   § 2 Z 12 definiert Anrainer als „die **Eigentümer** jener Grundstücke“. Ein Mieter oder Bewohner ist es nicht.
   Der Beweis betrifft nur die Entfernung. Die Eigentümereigenschaft ist nicht modelliert und in der Frage nicht angegeben.
   Vorschlag: „Mir gehört ein Grundstück, das 40 m neben …“ oder die Antwort auf „Ja, wenn Sie Eigentümer des Grundstücks sind“ einschränken.
6. `OoeStrG/Bauabstand.lean`, Befund „Die Zone ist 8 m breit“, `zone_grenze`, `zustimmungNoetig`, `frage_ooe_carport_acht_meter`.
   Die Aussage ist unbedingt formuliert. Für Landesstraßen aus übertragenen Bundesstraßen gilt nach § 40a Abs 3 Z 3 eine Zone von 15 m. Das ist unter „Nicht modelliert“ aufgeführt.
   `zustimmungNoetig 9 = false` ist für diese Straßen falsch. Die Funktion hat keinen Parameter für die Straßenart.
   Befund und Satz sollten ausdrücklich sagen „außer Landesstraßen nach § 40a Abs 3 Z 3 (15 m)“. Die Frage nennt zwar „Gemeindestraße“, der Beweis aber nicht.
   Vorschlag: den Vorbehalt in den Docstring von `zone_grenze` und `zustimmungNoetig` übernehmen, oder die Straßenart als Parameter einführen.

## Klasse 4 (kleinere Unschärfen)

1. `StmkStrG/Bauabstand.lean`, „Nicht modelliert“ unvollständig. § 7 Abs 1 kennt neben Landes- und Gemeindestraßen auch Eisenbahn-Zufahrtstraßen, Zufahrtstraßen, Konkurrenzstraßen und Interessentenwege. Die Tabelle in § 24 nennt nur zwei Spalten.
   `Strasse` hat nur zwei Werte. Die Zuordnung der übrigen Gattungen ist nicht erwähnt („Straßenbegriffe: Tatsachenfrage“ ist zu knapp).
2. `StmkStrG/Bauabstand.lean`, Satzname `schneezaun_frei`. „frei“ klingt nach „zulässig“, der Docstring sagt „nicht geregelt“. Besser `schneezaun_nicht_geregelt`.
3. `TirStrG/Bauabstand.lean`, Satzname `einfriedung_landes_l_offen`. Das Ergebnis heißt `nichtGeregelt`, nicht `offen` (Namenskonflikt mit der Wertung `offen`).
4. Fehlende Randfälle (SKILL: beidseitig absichern).
   * Tir: `mindest_tabelle` prüft Landesstraße B oberirdisch (10/9 m) und B unterirdisch (3/2 m) nicht. Der Befund nennt B im selben Satz. Die Ergebniszeile `.andere .unterirdisch → nichtGeregelt` ist ohne Beispiel.
   * OÖ: `istAnrainer` bei 25/26 m im Ortsgebiet und bei 25/26 m ausserorts ohne Landesstraße ist nicht abgesichert. Nur die 26-m-Zeile für Ortsgebiet steht da, die 25-m-Gegenzeile fehlt.
   * Ktn und Tir: Es gibt keinen Satz oder kein Beispiel für `offen` unterhalb der Untergrenze (soll `zuNah` bleiben, „feststehend schlägt offen“). Beispiel: `abs2Pruefe .gebaeude 1 offen = .zuNah`, `pruefe … .landesB .gebaeude 4 offen = .zuNah`.
   * Ktn: `abs1Pruefe` hat kein Beispiel für Abstand genau 15 mit `ja` (ausnahmeZulaessig).
5. `OoeStrG/Bauabstand.lean`, `istAnrainer`. § 2 Z 12 misst „neben der öffentlichen Straße“, § 18 „neben dem Straßenrand“. Die Messbasis des Anrainerbereichs ist nicht unter „Nicht modelliert“ genannt.
6. `KtnStrG/Bauabstand.lean`, `Fragen`-Antwort `frage_ktn_gebaeude_zwei_meter`. „Ja, darf herabgesetzt werden“ beweist der Satz nur mit der Wertung `ja`.
   Die Antwort ist nach dem Wortlaut möglich („darf“). Mit `offen` ergäbe das Modell `offen`. Das ist im Text erklärt, aber die Antwort „Ja“ steht allein.
7. Schnittstelle nach AGENTS.md 3.2: Die vier neuen Ergebnistypen mit offenem Ausgang (`OoeStrG…Ergebnis`, `Ergebnis1/2`, `Ergebnis`, `Ergebnis`) haben keine `Verfeinerbar`-Instanz, keinen `Monoton`-Satz und keine `…W`-Sicht.
   Das ist „Neue Fach-Ergebnistypen … bekommen“, also eine Auflage und kein Fehler im Inhalt.
8. `OoeStrG/Bauabstand.lean`, Datum im Kopf: „gültig ab 1. 2. 2024 bzw. 1. 7. 2008“. Das Datum 1. 7. 2008 gilt nur für § 40a. Die Zuordnung ist nicht ausdrücklich („jeweils die Bestimmung“ deckt es).

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 6, Klasse 4: 8

# Gegenprüfung 3: nur die Aussagen (Statements)

# Review (Claude 2): Statements der Bauabstand-Module (OÖ, Ktn, Stmk, Tir) und Fragen/Strassen.lean

Nur Aussagen (Statements) gelesen, keine Beweise, kein lake/lean. Pfade relativ zu `AustrianLawLean/`.

## OoeStrG/Bauabstand.lean

* `zustimmung_beeintraechtigt_nicht` (Klasse 3): Der Ausgang `Ergebnis.zustimmungNichtErteilbar` wird nur in diesem Satz (für beliebiges a) erreicht, kein konkretes `example` zeigt ihn. Der Satz entfaltet außerdem nur `pruefe` (folgt aus der Definition allein). Der Name nennt nur den Fall `nein`, der Satz deckt alle drei Wertungen ab (Klasse 4, Name).
* `anrainer_landesstrasse_ausserorts` (Klasse 2): Befund und Docstring versprechen „Landesstraßen außerorts 50 m, sonst 25 m“ und „Gemeindestraße im Ortsgebiet nur bis 25 m“. Der Satz prüft nur 50/51 (außerorts, Landesstraße) und `ortsgebiet false 26 = false`. Der Wert 25 (`= true`) und die Kombinationen (ausserhalb, Gemeindestraße) und (Ortsgebiet, Landesstraße) fehlen: Die Aussage „sonst 25 m“ ist nicht bewiesen, `26 = false` würde auch bei Breite 20 gelten.
* `zone_grenze` / `frage_ooe_carport_acht_meter` (Klasse 3): `zustimmungNoetig` ist ein Alias von `inZone`; der Satz ist zwei `decide`-Auswertungen der Definition, als „Befund“ verkauft. Die Frage ist wortgleich derselbe Satz (Doppelung, kein zusätzlicher Wert).
* `zone_nach_innen` (Klasse 3): Monotonie von `≤`; Hypothesen erfüllbar (a=5,b=8), aber inhaltlich trivial. Als Befund „Innen nach außen“ überhöht, ohne Bezug auf die Zustimmung.
* `frage_ooe_anrainer_40` (Klasse 4): Frage fragt nach 40 m, Satz beweist zusätzlich 51 m; die Landesstraßen-Lesart („Verkehrsflächen des Landes“ = Landesstraße) steckt als Annahme in der Frage und ist nur im Modulkopf als Lesart genannt.

## KtnStrG/Bauabstand.lean

* Befund „Die 15-m-Zone gilt nur für Landes- und Eisenbahnzufahrtsstraßen außerhalb des Ortsgebiets (`abs1_grenze`)“ (Klasse 2): `abs1_grenze` beweist nur 15/16 m bei `abs1Pruefe`; „nur für Landesstraßen außerorts“ ist keine Aussage des Satzes (`abs1Pruefe` hat keine Straßenart-Eingabe, wie unter „Nicht modelliert“ selbst steht). Die Zuordnung `abs1_grenze` ist daher irreführend.
* Befund „Die Ausnahme ist nicht unbegrenzt (`ausnahme_untergrenze`) … ob sie erteilt wird … bleibt offen, solange sie es ist“ (Klasse 2): `ausnahme_untergrenze` enthält keinen `offen`-Fall. Dass unter der Untergrenze auch bei offener Wertung `zuNah` kommt (feststehend schlägt offen) und über der Untergrenze `offen` bleibt, ist weder Satz noch Beispiel.
* `Ergebnis1.ausnahmeZulaessig` (Klasse 3): kein Satz und kein Beispiel mit `abs1Pruefe _ ja` in der Zone; der „hat … zuzustimmen“-Zweig (Befund „Abs 1 ohne Ermessen“) ist unbelegt. Ebenso `Ergebnis2.offen`: kein Beispiel (`abs2Pruefe` mit `offen` im Bereich Untergrenze ≤ Abstand < 4); das Beispiel mit `offen` liegt bei 4 m und ergibt `ausreichend`.
* `sonstige_ohne_untergrenze` (Klasse 3): Folgt aus `getD 0` in der Definition; geprüft wird nur Abstand 3, nicht 0 (die behauptete „keine Untergrenze“). Als Lesart gekennzeichnet, aber nicht an der Grenze 0 belegt.
* `zone_nach_innen` (Klasse 3): nur für `nein`, nicht für beliebige Wertung (Stmk-Fassung ist allgemeiner); trivial. Docstring spricht allgemein.
* `frage_ktn_gebaeude_zwei_meter` (Klasse 3): Die Frage „Kann die Straßenverwaltung das zulassen?“ wird mit Eingabe `ja` beantwortet, die Antwort ist in der Eingabe vorweggenommen (zirkulär); belegt wird nur die Untergrenze 2/1 m.
* `Ergebnis1.ausnahmeZulaessig` Docstring „zu erteilen“ vs. Name „zulässig“ (Klasse 4): Name verschleiert den Unterschied zu Abs 2 (Ermessen), der gleichnamige Konstruktor in `Ergebnis2` hat die andere Bedeutung.

## StmkStrG/Bauabstand.lean

* `bauten_landes_15` (Klasse 2): Docstring und Befund nennen auch „Einfriedungen 2 m bei Gemeindestraßen“ sowie „dreimal / zweieinhalbmal so tief“; der Satz prüft aber Gemeindestraße/Einfriedung nicht (2/3 m fehlt; nur ein `offen`-Beispiel bei 2 m). Verhältnisse stehen nur in der Prosa. Name `bauten_landes_15` deckt auch Einfriedungen und Gemeindestraßen nicht ab (Klasse 4, Name).
* `schneezaun_frei` (Klasse 3): Folgt aus der Definition von `grenze` (`none`); Wertung beliebig, aber nur zwei konkrete Punkte, nicht ∀.
* `frage_stmk_schneezaun` (Klasse 2): Frage spricht von einem Zaun, „der den Schnee nicht am Räumen hindert“; Gesetz und Modell: „Ablagerung von Schnee nicht behindern“ (Fachbegriff, siehe AGENTS AP 10). Antwort beginnt mit „Offen“, die Frage „Gilt dafür die Einfriedungsgrenze von 5 m?“ ließe sich nach dem Wortlaut mit „Nein, die Einfriedungsgrenze gilt für solche Zäune nicht“ beantworten; „Offen“ vermischt Rechtsfrage und Modelllücke.
* `zone_nach_innen` (Klasse 3): nur `.bauwerk`, nicht `.einfriedung`; trivial (Monotonie). Hypothese erfüllbar. Im Befund nicht genannt, aber in der Modultabelle als Satz geführt.
* Befund „Zäune, die den Schnee nicht stauen“ (Klasse 4): Wortlaut weicht vom Gesetz ab (stauen statt Ablagerung behindern).

## TirStrG/Bauabstand.lean

* `mindest_tabelle` (Klasse 2): Befund sagt „Landesstraßen B und L … 10 m“; der Satz prüft nur `landesL` (nicht `landesB` oberirdisch 10/9, nicht `landesB` unterirdisch 3/2). Der Docstring nennt nur L, der Befund B und L. `andere`/`unterirdisch = none` (nichtGeregelt) ist weder Satz noch Beispiel.
* `Ergebnis.offen` (Klasse 3): Kein Satz und kein Beispiel erreicht `pruefe .freiland … offen` (einziges `offen`-Beispiel liegt im Bauland und ergibt `imBaulandNichtModelliert`). Der Zweig ist unbelegt; Befund „Die Zustimmung ist dann Wertung (ja/nein/offen)“ ohne `offen`-Beleg.
* `bauland_nicht_modelliert` (Klasse 3): Folgt aus der Definition (`rfl`), als Befund geführt; ehrlich, aber kein Befund. Hypothesenfrei, nicht leer.
* `zustimmung_untergrenze_gebaeude` (Klasse 3): Lesart „andere Straßen ohne Untergrenze“ nur an einem Punkt (2 m, Gebäude) belegt; `landesL .gebaeude 5/4` fehlt, obwohl Docstring „Gebäude an Landesstraßen“ allgemein sagt. Prosa „Landesstraßen“ gegen Satz nur `landesB`.
* `einfriedung_landes_l_offen` (Klasse 4): Name „offen“, Ergebnis `nichtGeregelt`; kollidiert mit `Ergebnis.offen` (Wertung offen).
* `mindestAbstand` (Klasse 4): Zeile `.landesB, .einfriedung => some 10` ist redundant zu `.landesB, _`.
* `frage_tir_gebaeude_vier` (Klasse 4): Klammerzusatz „(die Strecke gilt als Freilandstraße im Sinn der StVO 1960)“ ist im Modell nicht abgebildet; Eingabe `ja` mit Ergebnis `zuNah` ist als Antwort „Nein“ tragfähig (gut).

## Fragen/Strassen.lean

* Kopf (Klasse 4): „Die Antworten gelten im Modell“ vorhanden, gut; `frage_ooe_carport_acht_meter` doppelt `zone_grenze`; `frage_stmk_garage_14` und `frage_tir_carport_neun` sind einzelne `decide`-Punkte, die Fragen sind brauchbar. Je zwei Fragen pro Land, die Anforderung „2–4“ ist erfüllt.
* Siehe oben `frage_ktn_gebaeude_zwei_meter` (zirkulär, Klasse 3) und `frage_stmk_schneezaun` (Begriff und „Offen“, Klasse 2).

## Querschnitt

* Keine unerfüllbaren oder leeren Hypothesen gefunden: `zone_nach_innen` (Ooe: `inZone b = true`; Ktn/Stmk: `≠ .ausserhalbZone`) und `zustimmung_beeintraechtigt_nicht` (`inZone a = true`) sind erfüllbar. Aber keine Datei hat ein Beispiel, das die Hypothese dieser Sätze konkret erfüllt und die Folgerung zeigt (es gibt nur die Beispiele der Beispiel-Abschnitte, die andere Aussagen betreffen); Klasse 3 für Ooe, Ktn, Stmk `zone_nach_innen`.
* Nie erreichte Zweige: Ooe `zustimmungNichtErteilbar` (nur im allgemeinen Satz), Ktn `Ergebnis1.ausnahmeZulaessig`, Ktn `Ergebnis2.offen`, Tir `Ergebnis.offen` (Freiland), Tir `nichtGeregelt` für `andere`/`unterirdisch`.

Funde: Klasse 1: 0, Klasse 2: 6, Klasse 3: 14, Klasse 4: 8

# Erledigung der Gegenprüfungen 2 und 3

Klasse 1: kein Fund in beiden. Behoben: Anrainer-Satz mit 25/26 m und außerhalb/innerhalb ergänzt, Beispiele für die bisher unerreichten Ausgänge
(Oö. `zustimmungNichtErteilbar`, Ktn. `ausnahmeZulaessig`/`offen`), Stmk. Einfriedung an Gemeindestraßen im Satz, Tirol Landesstraße B im Satz;
Befund-Prosa an die Sätze angepasst (Kärnten Abs 1 Straßenart als Annahme, „offen“ nur als Parameter); Tirol Bauland: Hinweis auf Abs 2 Satz 1 und
Landesstraßen B nur auf Freilandstrecken; Kärnten § 49 Abs 1 und Steiermark Z 4 (Ersatzentscheidung), Straßengattungen, Abs 8 Tirol, § 40a Oö. als
„Nicht modelliert“ genannt; Frage Anrainer mit Eigentümereigenschaft, Frage Schneezaun im Wortlaut des Gesetzes. Nicht geändert (Klasse 3/4, bewusst):
Sätze, die aus der Definition folgen, sind als Randfall-Beispiele gedacht; Namen `schneezaun_frei`, `einfriedung_landes_l_offen` bleiben; die Schnittstelle
`Verfeinerbar` (AGENTS.md, „bestehende Module ziehen bei Berührung nach“) ist für diese neuen Ergebnistypen mit Offen-Ausgang nicht umgesetzt: Rückstand.
