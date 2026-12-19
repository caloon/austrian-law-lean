## Review GmbHG Paket 3

Unabhängiges Review: kein falsches Recht; §§ 41 Abs 4, 39, 50, 55, 59, § 48 mit § 38 Abs 3 und die Abgleiche mit Paket 1/2 sind in Ordnung, stand/AktG passt. Bitte als Fix-Commit beheben und den Bericht als `reviews/2026-12-19-gmbhg-paket-3-review.md` mitcommitten:

1. Drei `rfl`-Sätze über wirkungslose Parameter (`gefaehrdung_unerheblich55`, `zulassung52_person_unerheblich`, `ausspruch44_unerheblich`): Parameter streichen, Unerheblichkeit im Docstring sagen.
2. `abs4_wie_flex50`: zweites Konjunkt über eine Identitätsfunktion ist leer – streichen oder echten Vergleich.
3. Unmögliche Eingaben abfangen (`none`): `minderheit37` mit Teil (0, n) bzw. 0 Einlagen, `minderheitErreicht48` mit `some 0`, `beschlussfassungZulaessig60` (leere Liste, `eingezahlt > betrag`), `zustimmungNach50` mit Eingriff und `betroffene = 0`.
4. `verfuegung60`: Eingabe, ob ein Guthaben nach Satz 3 besteht; ohne Bankguthaben kein Pfändungsausschluss.

Zu den Fristen (Samstag `offen` zwischen `abgb903` und `art5`): bleibt wie in Paket 1 und 2, kein Änderungsbedarf in diesem PR.

<details><summary>Review-Bericht</summary>

# Review GmbHG Paket 3 (PR #1180, Head 0161392e)

Worktree `/home/hsy/p/austrian-law-lean-p1180`, nur gelesen. Gelesen: alle Definitionen der §§ 35, 37 bis 39, 41, 45, 48 bis 50, 52, 54 bis 56, 59, 60 (Code, nicht nur Kommentar), die Spannungen zu §§ 41 und 49, die Mutationsabschnitte aller sieben Köpfe, der Bericht `reviews/2026-12-19-gmbhg-paket-3.md`. Kein Gate, kein Vollbau, keine RIS-Abfrage.

## Befunde

1. **Klasse 3, rfl-Sätze über wirkungslose Parameter (Hausregel „keine rfl über wirkungslose Parameter“), dreimal:**
   * `gefaehrdung_unerheblich55` (§ 55 Abs 2 Satz 2, `p55/abs2/satz2`), `Kapitalherabsetzung54.lean:689`; der Parameter `_gefaehrdungBescheinigt` steht in `anspruch55`, `:338`, und wird nicht gelesen. Richtig wäre: Parameter streichen und die Unerheblichkeit (RS0112750) im Docstring sagen, oder einen Satz, der etwas beweist. Der Modulkopf nennt den Satz selbst „ohne brechenden Mutanten“ (Zeile 116).
   * `zulassung52_person_unerheblich` (§ 52 Abs 2), `Kapitalerhoehung52.lean:428`; Parameter `_p` in `zulassung52`, `:141`. Wie oben.
   * `ausspruch44_unerheblich` (§ 44 Abs 1), `Beschlussanfechtung41.lean:870`; Parameter `_a` in `loeschung44`, `:581`. Wie oben.
   * `tools/hinweise.py` meldet diese drei nicht (Unterstrich-Namen); der Hinweis „wirkungsloser Parameter“ greift hier nicht.
2. **Klasse 3, schwacher Satz:** `abs4_wie_flex50` (§ 50 Abs 4), `Vertragsaenderung49.lean:748`. Das zweite Konjunkt `FlexKapGG.Anteile.zustimmungUwaNoetig true = true` ist eine Identitätsfunktion (`Anteile.lean:174`), also `rfl` ohne Aussage; „wie“ ist nur durch das erste Konjunkt getragen. Richtig: Das Flex-Konjunkt streichen oder an eine echte Flex-Definition binden.
3. **Klasse 2, unmögliche Eingaben nicht abgefangen (gering):**
   * `minderheit37` (§ 37 Abs 1, § 38 Abs 3), `Generalversammlung34.lean:547`: Mit vertraglichem Teil `(0, n)` ergibt sich bei 0 Einlagen `some true` (per `#eval` bestätigt: `minderheit37 3500000 0 (some (0,10)) = some true`, ohne Vertragsteil `some false`). Richtig: Zähler 0 als unmöglich (`none`).
   * `minderheitErreicht48` (§ 48 Abs 1), `Minderheitsrechte45.lean:189`: Vertragsbetrag `some 0` ergibt bei 0 Einlagen `some true` (per `#eval` bestätigt). Richtig: `none`.
   * `beschlussfassungZulaessig60` (§ 60 Abs 1 Satz 2), `VereinfachteHerabsetzung59.lean:326`: Leere Liste neuer Stammeinlagen ergibt `nichtGeregelt` (leere Allaussage, per `#eval`); `eingezahlt > betrag` in `NeueEinlage60` (`:308`) wird nicht abgefangen. Richtig: beides `none`.
   * `zustimmungNach50` (§ 50 Abs 4), `Vertragsaenderung49.lean:404`: Ein Eingriff ungleich `keiner` mit `betroffene = 0` zählt als „alle Betroffenen stimmen zu“ (nach Code, nicht gerechnet).
4. **Klasse 2, Hinweis (gering, unsicher):** `verfuegung60` (§ 60 Abs 1 Satz 3 bis 5), `VereinfachteHerabsetzung59.lean:356`, hat keine Eingabe dafür, ob ein Guthaben nach Satz 3 besteht; die Pfändung ist „immer ausgeschlossen“, auch ohne Zahlung auf ein Bankkonto. Der Satz 5 („Das Guthaben ist nicht pfändbar“) setzt das Guthaben voraus. Richtig wäre ein Eingang `guthabenBesteht` oder ein Hinweis im Docstring.
5. **Hinweis, kein Befund:** Alle Klage- und Meldefristen rechnen den Samstag als `offen` zwischen `abgb903` und `art5` (§ 41 Abs 4, § 48 Abs 2, § 52 Abs 3, § 55 Abs 2, § 38 Abs 3). Das folgt der Hausregel und den Paketen 1/2 (`Haftung25.fuenfJahreAb25`, `Anmeldung9`). `Grundlagen/Fristende.lean:131-132` nennt aber für Verjährungs-, Erklärungs- und Zahlungsfristen `art5` als Voreinstellung. Ob § 41 Abs 4 (Gestaltungsklage) als solche Frist gilt, ist nicht entschieden; der Hauptagent sollte die Linie einmal übergreifend festlegen.

## Werkzeuge

* **stellen** `--streng` über die sieben Module: 89/89 Absätze, 158/158 Sätze, 0 Fehler, 0 Warnungen. Die eine `@nicht-modelliert`-Stelle `p60/abs1/satz6` (Nachweis der Übernahme und Einzahlung gegenüber dem Notar, `VereinfachteHerabsetzung59.lean:105`): trägt. Es ist ein Beweisvorgang ohne Rechenregel und ohne genannte Rechtsfolge; die Vorgaben der übrigen Sätze (Mindestzahlung, Übernahme, keine Sacheinlagen) sind in `beschlussfassungZulaessig60` gerechnet.
* **hinweise:** 0 Fehler, 1 Hinweis, 238 Rechtssatz-Zitate geprüft. `[umkehrschluss]` zu `abs4_nicht_einstimmig50` (`Vertragsaenderung49.lean:742`): begründet. Das `false` ist `Gesellschafter.angenommen .einstimmig 4 1`, also ein Vergleich mit dem Kommentar des alten Moduls, kein Umkehrschluss aus dem Gesetz; die Einstufung des Berichts stimmt.
* **mutiere:** nicht neu gelaufen. Die Endstände stehen in den Köpfen und sind plausibel: 365/269/254/15/96, 174/130/124/6/44, 198/161/158/3/37, 112/78/73/5/34, 128/99/96/3/29, 147/116/112/4/31, 141/114/110/4/27 (Mutanten, gültig, getötet, überlebt, ungültig). Alle Überlebenden sind erklärt (vertauschte Operanden kommutativer `und`/`oder`/`kombiniere`/`beide49`, ungelesene Argumente, symmetrische Gleichheit). „Definitionen ohne Killer“ ist überall „keine“. Unbehandelt: nichts, außer dass die drei `rfl`-Sätze aus Befund 1 als „ohne brechenden Mutanten“ nur benannt, nicht behoben sind.
* **Namen:** 226 `theorem`-Namen in den sieben Modulen, keine Dopplung, keine Kollision mit anderen GmbHG-Modulen oder dem übrigen Projekt (def und theorem verglichen). Der Schlusssatz „Keine Rechtsauskunft. Siehe README.“ steht in allen sieben Köpfen.

## Satz für Satz

* § 35: in Ordnung. Z 7 `stammkapital < 5 * verguetung` ist „übersteigt den fünften Teil“. Z 1 acht Monate (Beginn plus 8 Monate minus 1, Rahmen `keine`/`art5` offen), `zwingend35` für Z 1, 3, 6 immer, Z 7 zwei Jahre (Zeitablauf).
* § 37: in Ordnung bis auf Befund 3 (Vertragsteil null). Vierzehn Tage, Rahmen `abgb903`/`art5`.
* § 38: in Ordnung. Abs 1 Satz 2: acht Tage vor der Versammlung (beide Tage zählen nicht, Annahme gekennzeichnet), rückwärts. Abs 3: drei Tage nach dem Ausgangstag, Rahmen offen. Abs 4: drei Tage rückwärts, notwendige Bedingung „mangelfrei oder alle anwesend“. Abs 6: `stammkapital ≤ 10 * vertreten`.
* § 39: in Ordnung. Abs 4/5 mit Vorrang der Bestellung, Abs 2 Mindestens eine Stimme (`none` bei 0), Enthaltungen als offene Lesart.
* **§ 41 Abs 4 (Anfechtungsfrist), in Ordnung:**
  * Beginn ist die Absendung der Kopie nach § 40 Abs 2, nicht der Zugang (`fristbeginn41`, `Beschlussanfechtung41.lean:391`). Nach dem Wortlaut gibt es nur mit eingeschriebenem Brief einen Beginn; sonst `none`.
  * Nach RS0108032 (Wortlaut geprüft) auch bei nicht eingeschriebenem, aber erhaltenem und unbestrittenem Brief.
  * Ende ist der gleiche Tag einen Monat später (`plusMonate`, Klemmregel Monatsende); der Rahmen ist offen: Sonntag und Feiertag verschieben beide, der Samstag ist `offen` (`fristende41`, `:407`).
  * Eine Klage vor dem Beginn ergibt `none`, am Tag des Beginns ist sie rechtzeitig.
  * Die Frist ist notwendige Bedingung (`nichtigerklaerung41`): feststehend versäumt gibt `ausgeschlossen`, Rest `offen`.
  * Zwei Sichten sind sauber getrennt, und `none` (Frist läuft noch nicht) wird je Sicht verschieden behandelt.
* § 41 Abs 1 bis 3, § 40, § 42, § 44: in Ordnung bis auf Befund 1 (`loeschung44`). Z 1 schriftlich: nicht abgegebene Ja-Stimmen zählen wie Nein (§ 34 Abs 2). Z 2: drei Viertel als Gesellschafter-Mehrheit. Widerspruchszeitpunkt je Sicht.
* § 45, § 46, § 47: in Ordnung. Minderheit „zehnter Teil oder 700 000 Euro“ (`stammkapital ≤ 10 * e || 70 000 000 ≤ e`), `zehntel45_wie_30b` bewiesen.
* **§ 48:** in Ordnung bis auf Befund 3.
  * Abs 1 mit § 38 Abs 3: `anlassNachAnmeldung48` rechnet die Rechtzeitigkeit aus `ergaenzungsfrist38`. Die Lesart des Verweises steht im Kopf; der Anlass mit Wertung bleibt als Eingabe abrufbar. Eine Anmeldung vor dem Ausgangstag ist rechtzeitig (dokumentiert).
  * Abs 2: ein Jahr, `plusJahre` mit Klemmregel, Rahmen offen.
  * Abs 4: Pflicht statt Befugnis, dieselbe Rechnung wie § 42 Abs 3 (`sicherheit48_wie_42`).
  * `minderheit48_wie_37` ist für alle Eingaben richtig bewiesen (die erste Hälfte folgt aus der zweiten oberhalb des Nennbetrags, die zweite für `e < nennbetrag45`) und trägt den Namen.
* § 49: in Ordnung. Notwendige Bedingung „muß“ in `formBeschlussNach49`, Wirkung erst mit Eintragung, Ergebnisabführungsvertrag nach RS0112182.
* § 50: in Ordnung bis auf Befund 2 und 3.
  * Abs 1 drei Viertel, Abs 2 einfache Mehrheit als Befugnis (ohne Mehrheit `ausgeschlossen`, konsistent, weil drei Viertel die einfache Mehrheit impliziert).
  * Abs 3 Einstimmigkeit „wenn im Vertrag nichts anderes festgesetzt“ mit zwei Lesarten.
  * **Abs 4 (nach Wortlaut drei Viertel plus Zustimmung aller Betroffenen, nicht Einstimmigkeit):** durch den Wortlaut gedeckt. Die Abweichung zum Kommentar in `Gesellschafter` ist als Satz ausgewiesen.
  * Die Folge fehlender Zustimmung ist je Sicht (RS0060086) ausgewiesen.
* § 51: in Ordnung (`anmeldung51_wie_9`, Abweichung ausgewiesen).
* § 52: in Ordnung bis auf Befund 1. Vier Wochen: Tag 28 nach dem Beschluss, Rahmen offen; Verhältnis als Kreuzmultiplikation; Notariatsakt als notwendige Bedingung; Heilung nach RS0049494 je Sicht.
* § 53: in Ordnung.
* **§ 54:**
  * In Ordnung. Abs 1 „nur“ ist `notwendigeBedingung`, Abs 3 mit 10 000 Euro und 70 Euro (FlexKapG 1 Euro), Abs 4 mit der zugleich beschlossenen Erhöhung ohne Sacheinlagen.
  * Sechs Monate aus § 181 Abs 2 AktG, Rahmen `keine`/`art5` (gerichtliche Eintragung), Hemmung als Tage.
* **§ 55 (Gläubigerschutz):**
  * Aufruf: Veröffentlichung unverzüglich nach der Benachrichtigung, bekannte Gläubiger unmittelbar.
  * Frist: drei Monate ab der letzten Veröffentlichung, Rahmen offen.
  * Forderungen „am Tage der letzten Veröffentlichung bestehend“ (`≤`); im Gegensatz dazu in § 59 mit § 187 Abs 2 AktG „vor der Veröffentlichung begründet“ (`<`), als Abweichung ausgewiesen.
  * Zustimmungsfiktion bei Schweigen, Anspruch nur bei rechtzeitiger Meldung, Befriedigung oder Sicherstellung (Zählung).
  * In Ordnung bis auf Befund 1.
* § 56 und § 57: in Ordnung. Abs 1 „erst nach Ablauf“: am letzten Tag der Frist `ausgeschlossen`, am Tag danach nicht. Haftung mit Entlastungsbeweis, Höchstbetrag als Minimum, Eintragungszeitpunkt „am Tag selbst offen“.
* § 58: in Ordnung (Lesart: Abs 1 und Mindestkapital treten beim Vorbehalt zurück, ausgewiesen).
* **§ 59:**
  * In Ordnung.
  * Satz 3 und AktG § 183 als `kombiniere` zweier notwendiger Bedingungen: ohne Bilanzverlust `nichtGeregelt`.
  * § 186 mit der Basis „Nennbetrag nach Herabsetzung, mindestens der Mindestnennbetrag“; § 183 ohne Mindestnennbetrag, weil der Wortlaut ihn nicht nennt.
  * § 187 Abs 2: „mehr als vier vom Hundert“ als `25 * g > s`; Frist „später als zwei Jahre nach dem Beschluss“ als `<`; Ausnahme als Wertung.
  * § 185: Fenster Geschäftsjahr des Beschlusses plus zwei. § 188 Abs 3: drei Monate.
* **§ 60:**
  * In Ordnung bis auf Befund 3 und 4.
  * Abs 1 Satz 2 mit zwei Lesarten (je Stammeinlage, zusätzlich 5 000 Euro insgesamt).
  * Abs 1 Satz 7 ist „frühestens“ (`nein` vor dem frühesten Ende, `ja` ab dem spätesten).
  * Abs 2 drei Monate, später Eintragungstag, Hemmung.
  * § 190/§ 191 AktG sinngemäß; § 191 mit Fall ohne und mit Erhöhung.
* Abgleich Paket 1/2: Zusammenführung stimmig. `Haftung25.ersatzpflicht25`, `klageRechtzeitig25` und `Aufsichtsrat30k.beide33` werden in `minderheitsklage48` wiederverwendet, nicht gedoppelt. `Pflichten21` wird nur als Grund eingesetzt. `Aufsichtsrat30a` und `Anmeldung9` werden über Sätze verglichen (Abweichungen ausgewiesen). Kein Widerspruch gefunden. `Gesellschafter` und `FlexKapGG`: die Abweichungen (Frist § 35 in ganzen Monaten, unter zehn Euro null Stimmen, § 50 Abs 4) sind je als Satz ausgewiesen; nur das Flex-Konjunkt in Befund 2 ist leer.
* **`stand/AktG-10002070.json`:** acht neue Normen (§§ 181, 183, 185, 186, 187, 188, 190, 191), je mit `dokumentnummer`, `hash`, `hash_art`, `hash_stand`, `dateien`; Feldsatz gleich dem Bestand (`Pflichten21`-Eintrag). Die Reihenfolge ist angehängt statt sortiert, wie schon im Bestand (GmbHG-Stand ist ebenfalls unsortiert). Die Dokumentnummern stimmen mit den Verweisziel-Zeilen in den Köpfen überein.
* **Spannungen (Stichprobe aus 34, §§ 41 und 49 ganz gelesen, 8 + 11):** Alle tragen Art, Wortlaut, Rechtsprechung, Modell mit Satznamen. Die Modelle stimmen mit dem Code überein (`fristbeginn41`, `klageberechtigt41` Widerspruchszeitpunkt, `anfechtungsgrund41` Kausalität, `unwirksam42`, `formBeschlussNach49`, `wirkung49`, `rumpfgeschaeftsjahr49`, `zustimmungNach50`). Der Wortlaut ist zitiert, nicht umschrieben. In `Vertragsaenderung49` steht „Eingabe `betroffene`“ in Code-Schrift im Spannungstext (Feld von `Beschluss49`); ob der Name in der API eindeutig auflösbar ist, habe ich nicht geprüft (Linkprüfung laut Bericht Exit 0).

## Eigene Mutanten

* Keine Kopien mutiert. Stattdessen drei gezielte Sondierungen mit `#eval` in `/home/hsy/scratch/mut/p1180-review/probe.lean` (Originale unverändert): `minderheit37` mit Vertragsteil `(0,10)` und 0 Einlagen, `minderheitErreicht48` mit Vertragsbetrag `some 0`, `beschlussfassungZulaessig60` mit leerer und mit überzahlter Einlage. Ergebnis: Befund 3.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Keine Vollmutation und kein `tools/mutiere.py`-Lauf. Die Endstände der Köpfe sind nur auf Plausibilität gelesen, nicht nachgerechnet.
* Die Rechtsprechungszeilen sind nur dort gelesen, wo sie in Definitionen oder Spannungen einflossen. Wörtlichkeit und Fassung hat die Automatik geprüft (`hinweise`, 238 Zitate).
* Die Sätze (Beweise) sind nicht einzeln gelesen. Gelesen sind nur `abs2_leichter50`, `abs4_nicht_einstimmig50`, `abs4_wie_flex50`, `zustimmung50_beispiele`, `minderheit48_wie_37` und die Sätze der Befunde 1 und 2.
* § 36, § 40 (Zusendung), § 42 Abs 3 bis 7, § 46, § 47 Abs 2 und 3, § 51 Abs 2 und 3, § 53: nur Köpfe und Zuordnung.
* Der Bericht nennt Durchführung von `lake build --wfail`; ein Bau lief hier nicht.

</details>

🤖 Generated with [Claude Code](https://claude.com/claude-code)

