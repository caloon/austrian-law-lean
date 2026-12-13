# Review BauRG (Gemini, zwei Durchgänge)

Zwei unabhängige Durchgänge durch Gemini 4 Neon (medium) nach `.agents/skills/semantische-pruefung/SKILL.md`: Teil 1 Gesetzestext gegen Modell, Teil 2 nur die Lean-Aussagen. Die Berichte folgen unverändert, danach die Erledigung.

## Teil 1: Gesetz und Modell


Geprüfte Dateien:
* `AustrianLawLean/BauRG/Bestellung.lean`
* `AustrianLawLean/BauRG/Erloeschen.lean`
* `AustrianLawLean/BauRG/Wert.lean`
* `AustrianLawLean/Fragen/Baurecht.lean`
* (ergänzend: Einträge in `site/befunde.md` und `site/module.md`)

Prüfgrundlage: `sources/NOR12035382.txt` (§ 1), `NOR12035380.txt` (§ 3), `NOR12035383.txt` (§ 4), `NOR12035384.txt` (§ 5), `NOR12023178.txt` (§ 7), `NOR12035386.txt` (§ 9), `NOR40138422.txt` (§ 13), `NOR12023206.txt` (§ 15), `NOR12023186.txt` (§ 16), `NOR12023187.txt` (§ 17), `NOR12023188.txt` (§ 18) sowie `NOR40013404.txt` (§ 1374 ABGB).
Hinweis zu Prüfauftrag 4 (Rechtsprechung): Die RIS-Rechtssatzseiten liegen in `sources/` nicht als eigene Dateien vor; die Prüfung der Rechtssätze (RS0052489, RS0118459, RS0118460, RS0118461, RS0052476, RS0129004, RS0134681) erfolgt daher anhand der in den Dateiköpfen zitierten Wortlaute gegen die daraus abgeleiteten Definitionen, Docstrings und den Abschnitt `## Spannungen`.

---

#### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungsrichtungen (`dauerZulaessig`, `verfallZulaessig`, `bescheinigungAktuell`, `verfall_mono`, `bescheinigung_spaeter_antrag`, `entschaedigung_viertel`, `entschaedigung_mono`, `verzugsfolge`, `kein_titel_unter_zwei_jahren`, `titel_gdw`, `pfandsicherheitErfuellt`, `lesartStreng_impl_lax`, `jahreGerundet`, `wertBaurecht_le`, `wertBaurecht_mono`, `wertGrundstueck_anti`, `bauzinsWert`, `bauzinsWertLang`, `bauzins_konstant_mono`, `massgebendesEnde_hoechstes`) sind formal und inhaltlich richtig herum formuliert und bewiesen.

---

#### Klasse 2 — Direkte sachliche Widersprüche

#### 2.1 `Wert.lean`: „das Modell rundet in Cent ab“ widerspricht `wertGrundstueck` (Rundung nach oben)
* **Datei / Stelle:** `AustrianLawLean/BauRG/Wert.lean`, `## Nicht modelliert` (Z. 77) vs. `wertGrundstueck` (Z. 99–101)
* **Klasse:** 2
* **Behauptung in der Prosa (Z. 77):** „Die Rundung der Beträge: Das Gesetz regelt sie nicht; das Modell rundet in Cent ab (*Lesart*).“
* **Tatsächlich im Lean-Code:** `wertBaurecht` (Z. 97) rundet durch `Nat`-Division auf ganze Cent ab. `wertGrundstueck gesamtwert restMonate := gesamtwert - wertBaurecht gesamtwert restMonate` (Z. 101) subtrahiert jedoch diesen abgerundeten Betrag vom Gesamtwert. Dadurch wird der Wert des belasteten Grundstücks bei jedem nicht durch 100 teilbaren Produkt **aufgerundet** (was § 16 Satz 3 BauRG und `wert_summe` entspricht, aber der pauschalen Aussage in Z. 77 widerspricht).
* **Gegenbeispiel:** `gesamtwert = 100001` Cent, `restMonate = 396` (33 Jahre): exakt `wertBaurecht = 33000,33` Cent → `33000` Cent (abgerundet); exakt `wertGrundstueck = 67000,67` Cent → `100001 - 33000 = 67001` Cent (**aufgerundet**).
* **Vorschlag:** In Z. 77 präzisieren: „`wertBaurecht`, `durchschnitt` und die Summe in `bauzinsKonstant` runden auf ganze Cent ab (*Lesart*); `wertGrundstueck` zieht den abgerundeten Baurechtswert vom Gesamtwert ab (§ 16 Satz 3) und rundet dadurch bei Resten auf.“

---

#### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile / übersehene Ausnahmen

#### 3.1 `Bestellung.lean`: Verkürzte Wiedergabe von RS0118460 Satz 1 in `## Spannungen`
* **Datei / Stelle:** `AustrianLawLean/BauRG/Bestellung.lean`, `## Spannungen` (Z. 74–81), `weitererBeendigungsgrund` (Z. 161–164)
* **Klasse:** 3
* **Behauptung in der Prosa (Z. 81):** „Satz 1 von RS0118460 („zunächst einmal als unzulässig“) wird als Vermutung gelesen, nicht als feststehender Mangel (*Lesart*; eine Aufspaltung in Tatsache „Kündigung vereinbart“ und Wertung „Gewicht“ ist nicht gemacht).“
* **Tatsächlich laut zitiertem Rechtssatz (Z. 45–49):** RS0118460 Satz 1 lautet: „Jede in einem Baurechtsvertrag vereinbarte, über den Tatbestand des § 4 Abs 2 BauRG hinausgehende Kündigungsmöglichkeit ist zunächst einmal als unzulässig zu betrachten **und verhindert damit die Verbücherung des Baurechts.**“ Der OGH trennt zwischen **Grundbuchsverfahren** (zwingendes Eintragungshindernis bei der Bestellung) und **Streitverfahren** (Beurteilung des Gewichts wichtiger Auflösungsgründe durch den Streitrichter). Für die Verbücherung ist Satz 1 also keine bloße widerlegbare Vermutung, sondern ein feststehendes Hindernis.
* **Vorschlag:** In `## Spannungen` den zweiten Halbsatz („verhindert damit die Verbücherung des Baurechts“) und die verfahrensrechtliche Trennung (Grundbuchsgericht vs. Streitrichter) ausdrücklich nennen und klarstellen, dass das Modell nicht die Grundbuchseintragung nach Satz 1, sondern die materiell-rechtliche Gewichtsschranke nach Satz 2–3 abbildet.

#### 3.2 `Fragen/Baurecht.lean`: `frage_wert` verschweigt den gesetzlichen Vorbehalt des § 16 Satz 1 BauRG
* **Datei / Stelle:** `AustrianLawLean/Fragen/Baurecht.lean`, `frage_wert` (Z. 54–60)
* **Klasse:** 3
* **Behauptung in der Prosa (Z. 56–57):** „Nach § 16 BauRG sind es so viele Hundertstel des Gesamtwerts, wie die Restdauer Jahre hat: 60 Hundertstel, also 180 000 € für das Baurecht und 120 000 € für das Grundstück.“
* **Tatsächlich im Gesetz (`NOR12023186`):** § 16 Satz 1 BauRG gilt nur, **„soweit nicht das bedungene Entgelt die Grundlage der Gebührenbemessung bildet“**. Während `Wert.lean` (Z. 75–76) diesen Vorbehalt unter `## Nicht modelliert` nennt, fehlt er in der Antwort von `frage_wert` vollständig.
* **Vorschlag:** In der Antwort von `frage_wert` ergänzen: „(soweit nicht das bedungene Entgelt die Grundlage der Gebührenbemessung bildet, nicht modelliert)“.

#### 3.3 `Erloeschen.lean`: `lesarten_unterscheiden_sich` beweist „beide erfüllt“ nicht mit und benennt das Gegenbeispiel missverständlich
* **Datei / Stelle:** `AustrianLawLean/BauRG/Erloeschen.lean`, `lesarten_unterscheiden_sich` (Z. 208–214)
* **Klasse:** 3
* **Behauptung im Docstring (Z. 209–210):** „am 28. 2. 2100 ein Tag zu spät auch in der laxen Lesart; letzte Rate 1. 3. 2095: **beide** erfüllt.“
* **Tatsächlich im Lean-Satz (Z. 213–214):**
  1. Für `⟨2095, 3, 1⟩` beweist der Satz nur `tilgungRechtzeitig .streng ⟨2095, 3, 1⟩ ⟨2100, 3, 1⟩ = true`, nicht aber den zweiten Teil `tilgungRechtzeitig .lax ⟨2095, 3, 1⟩ ⟨2100, 3, 1⟩ = true` (dieser folgt zwar aus `lesartStreng_impl_lax`, steht aber nicht im Satz).
  2. In `tilgungRechtzeitig .lax ⟨2096, 3, 1⟩ ⟨2100, 2, 28⟩ = false` (Z. 213) ist der `28. 2. 2100` das **Erlöschensdatum**, nicht das Datum der letzten Rate; die Formulierung „am 28. 2. 2100 ein Tag zu spät“ liest sich dagegen wie ein Datum der letzten Rate.
* **Vorschlag:** `tilgungRechtzeitig .lax ⟨2095, 3, 1⟩ ⟨2100, 3, 1⟩ = true` in die Konjunktion aufnehmen und im Docstring klarstellen: „bei Erlöschen am 28. 2. 2100 ein Tag zu spät“ (oder stattdessen `⟨2096, 3, 2⟩ ⟨2100, 3, 1⟩` prüfen).

#### 3.4 `Wert.lean`: `massgebendesEnde` begrenzt vertragliche Höchstdauer bei `.bedingt (some h)` nicht auf 100 Jahre (§ 18 iVm § 3 Abs 1)
* **Datei / Stelle:** `AustrianLawLean/BauRG/Wert.lean`, `massgebendesEnde` (Z. 215–221)
* **Klasse:** 3
* **Tatsächlich im Gesetz (`NOR12023188`):** § 18 BauRG verlangt „die längste nach dem Vertrag oder, in Ermanglung einer die höchstdauer festsetzenden Vertragsbestimmung, nach § 3, Absatz 1, dieses Gesetzes **mögliche** Dauer“.
* **Tatsächlich im Lean-Code:** `massgebendesEnde beginn (.bedingt (some h))` gibt ungeprüft `h` zurück, auch wenn `h` mehr als 100 Jahre nach `beginn` liegt.
* **Gegenbeispiel:** `massgebendesEnde ⟨2027, 3, 1⟩ (.bedingt (some ⟨2200, 3, 1⟩)) = ⟨2200, 3, 1⟩` (173 Jahre, obwohl nach § 3 Abs 1 höchstens 100 Jahre möglich sind).
* **Vorschlag:** Entweder `h` bei `Datum.plusJahre beginn 100` deckeln oder in `## Nicht modelliert` und im Docstring ausdrücklich vermerken, dass `.bedingt (some h)` eine nach § 3 Abs 1 zulässige vertragliche Höchstdauer voraussetzt.

#### 3.5 Fehlende Bestimmungen und Übergangsrecht in `## Nicht modelliert`
* **Datei / Stelle:** `AustrianLawLean/BauRG/Bestellung.lean` (`## Nicht modelliert`, Z. 101–114), `AustrianLawLean/BauRG/Erloeschen.lean` (Z. 53–63), `AustrianLawLean/BauRG/Wert.lean` (Z. 64–79)
* **Klasse:** 3
* **Tatsächlich:** Folgende Bestimmungen des BauRG bzw. das Übergangsrecht fehlen in `## Nicht modelliert`:
  1. **§ 13 Satz 1 BauRG** (Vorlagepflicht und Inhalt der steuerlichen Unbedenklichkeitsbescheinigungen — dass keine Ansprüche mit Vorzugsrecht vor eingetragenen Pfandrechten bestehen): `Bestellung.lean` modelliert nur Satz 2 (Dreimonatsfrist), nennt Satz 1 aber nicht unter `## Nicht modelliert`.
  2. **§ 14 BauRG** (grundbuchsrechtliches Eintragungsverfahren / Verständigung) und **§ 20 BauRG** (Inkrafttreten, Vollziehung) fehlen in allen drei Modulen.
  3. **Übergangsrecht der BauRG-Novelle 1990 (BGBl. Nr. 258/1990, Art. III):** Die modellierten Fassungen von §§ 1, 3, 4, 5, 9 gelten erst seit 1. Juli 1990; davor galten für § 3 Abs 1 eine Dauer von 30 bis 80 Jahren und der aufgehobene § 2 (eingeschränkter Kreis möglicher Baurechtsbesteller). Für Altverträge vor dem 1. Juli 1990 ändert das Übergangsrecht die Bedeutung der modellierten Bestimmungen und gehört unter `## Nicht modelliert`.
* **Vorschlag:** § 13 Satz 1, § 14, § 20 BauRG sowie das Übergangsrecht für vor dem 1. Juli 1990 bestellte Baurechte (BGBl. Nr. 258/1990) in `Bestellung.lean` (und soweit einschlägig in `Erloeschen.lean`) unter `## Nicht modelliert` aufnehmen.

---

#### Klasse 4 — Kleinere Unschärfen

#### 4.1 `Bestellung.lean`: Falsche Satzzahl für § 5 Abs 2 BauRG („Sätze 2 bis 5“ statt „2 bis 4“)
* **Datei / Stelle:** `AustrianLawLean/BauRG/Bestellung.lean`, `## Nicht modelliert` (Z. 103–104)
* **Klasse:** 4
* **Behauptung:** „Abs 2 Sätze 2 bis 5 (Rang von Pfandrechten, eigene Grundbuchseinlage)“
* **Tatsächlich (`NOR12035384`):** § 5 Abs 2 BauRG hat genau **vier** Sätze (Satz 1: Teil eines Grundbuchskörpers; Satz 2: Rang von Pfand- und anderen Belastungsrechten; Satz 3: besondere Grundbuchseinlage; Satz 4: alle Eintragungen gegen den Bauberechtigten). Es gibt keinen Satz 5.
* **Vorschlag:** „Sätze 2 bis 4“ schreiben.

#### 4.2 Fehlende `.gueltig`-Prüfung in `bescheinigungAktuell`, `tilgungRechtzeitig` und `pfandsicherheitErfuellt`
* **Datei / Stelle:** `AustrianLawLean/BauRG/Bestellung.lean`, `bescheinigungAktuell` (Z. 190–191); `AustrianLawLean/BauRG/Erloeschen.lean`, `tilgungRechtzeitig` (Z. 162–165), `pfandsicherheitErfuellt` (Z. 172–174)
* **Klasse:** 4
* **Tatsächlich:** Anders als `dauerZulaessig` (`Bestellung.lean` Z. 173: `beginn.gueltig && ende.gueltig && ...`) prüfen `bescheinigungAktuell`, `tilgungRechtzeitig` und `pfandsicherheitErfuellt` nicht, ob die übergebenen `Datum`-Werte gültige Kalendertage sind.
* **Gegenbeispiel:** `bescheinigungAktuell ⟨2027, 2, 30⟩ ⟨2027, 2, 30⟩ = true` und `tilgungRechtzeitig .lax ⟨2050, 2, 31⟩ ⟨2100, 3, 1⟩ = true`.
* **Vorschlag:** `bescheinigung.gueltig && antrag.gueltig` bzw. `letzteRate.gueltig && erloschen.gueltig` ergänzen (oder im Docstring der Funktionen festhalten, dass gültige Kalendertage vorausgesetzt werden).

#### 4.3 `Erloeschen.lean`: Fehlende beidseitige 1-Tages-Grenzprüfung für `Lesart.streng` in `lesarten_unterscheiden_sich`
* **Datei / Stelle:** `AustrianLawLean/BauRG/Erloeschen.lean`, `lesarten_unterscheiden_sich` (Z. 211–214)
* **Klasse:** 4
* **Tatsächlich:** Bei `erloschen = ⟨2100, 3, 1⟩` wird für `.streng` zwar der letzte zulässige Tag (`⟨2095, 3, 1⟩`) geprüft, nicht aber der erste unzulässige Tag (`⟨2095, 3, 2⟩`); das einzige Gegenbeispiel für `.streng` (`⟨2096, 3, 1⟩`) liegt ein ganzes Jahr später.
* **Vorschlag:** `tilgungRechtzeitig .streng ⟨2095, 3, 2⟩ ⟨2100, 3, 1⟩ = false` ergänzen.

#### 4.4 `Wert.lean`: Unvollständige Satzangabe und „stetig“ in `## Befunde`
* **Datei / Stelle:** `AustrianLawLean/BauRG/Wert.lean`, `## Befunde` (Z. 52–53 und Z. 55–56)
* **Klasse:** 4
* **Tatsächlich:**
  1. Z. 52–53 („**Je länger, desto mehr (`wertBaurecht_mono`):** Bei gleichem Gesamtwert nimmt der Wert des Baurechts mit der Restdauer nie ab, der des Grundstücks nie zu.“): Der zweite Teil wird nicht von `wertBaurecht_mono`, sondern von `wertGrundstueck_anti` bewiesen (Bezeichner fehlt im Befund; zudem fehlt dort die im Satz geforderte Hypothese `b ≤ 1200`).
  2. Z. 55–56 („die Schwelle bei zehn Jahren ist stetig“): Stetigkeit ist für die diskrete Funktion `bauzinsKonstant` nicht bewiesen; bewiesen sind nur die beiden Randwerte (`119` und `120` Monate in `bauzins_sprung`) und die schwache Monotonie (`bauzins_konstant_mono`).
* **Vorschlag:** `wertGrundstueck_anti` (samt „bis 100 Jahre“) in Z. 52–53 ergänzen und „ist stetig“ in Z. 56 streichen (der nachfolgende Halbsatz „kein Sprung nach unten“ beschreibt das Bewiesene genau).

#### 4.5 `Wert.lean`: Kein konkretes Rechenbeispiel für `durchschnitt` (mit Rundungsrest) und stille Division durch `0`
* **Datei / Stelle:** `AustrianLawLean/BauRG/Wert.lean`, `durchschnitt` (Z. 170–178)
* **Klasse:** 4
* **Tatsächlich:** Für `durchschnitt` gibt es nur das algebraische Lemma `durchschnitt_konstant` (ohne Rest), aber kein konkretes Zahlenbeispiel mit ungleichen Jahresbauzinsen oder nicht aufgehender Division, das die Rundungs-Lesart (Z. 171) belegt. Außerdem ergibt `durchschnitt summe 0` durch `Nat`-Division stillschweigend `0`.
* **Vorschlag:** Ein Rechenbeispiel (z. B. `durchschnitt 1000000 30 = 33333`) ergänzen und im Docstring auf `0 < gesamtdauerJahre` hinweisen.

#### 4.6 Kleinere Prosa- und Referenzunschärfen
* **Datei / Stelle:**
  * `AustrianLawLean/BauRG/Erloeschen.lean`, `## Befunde` (Z. 42): „die Entschädigung wächst mit dem Bauwert (`entschaedigung_mono`)“ — für schwache Monotonie (`≤`, Treppenfunktion: `bauwert = 4` und `bauwert = 5` ergeben beide `1` Cent) präziser „nimmt mit dem Bauwert nie ab“ (wie im Theorem-Docstring Z. 89).
  * `AustrianLawLean/BauRG/Bestellung.lean`, `## Befunde` (Z. 85–86): „ist bis zum 1. 3. 2037 (zehn Jahre) und von dort bis zum 1. 3. 2127 (hundert Jahre) zulässig“ — `dauer_grenzen` prüft nur die vier konkreten Randpunkte, keinen `∀`-Satz über das Intervall.
  * `AustrianLawLean/BauRG/Erloeschen.lean` (Z. 58: `(Review, Punkt 4.5)`) und `AustrianLawLean/BauRG/Wert.lean` (Z. 42: `Review`): unbenannte Verweise auf ein externes Review im Modul-Dateikopf.
  * `AustrianLawLean/BauRG/Bestellung.lean`, `weitererBeendigungsgrund` (Z. 161) und `site/module.md` (Z. 1098): `RS0118461` (sowie in `site/module.md` auch `RS0134681`) fehlen in der Aufzählung, obwohl sie im Dateikopf von `Bestellung.lean` herangezogen werden.
* **Klasse:** 4

---

### Geprüft und nicht beanstandet

* **Gesetzeswortlaut & Grenzen:** § 1 Abs 3, § 3 Abs 1 (10 und 100 Jahre inklusive), § 3 Abs 2 (Ausmaß, Fälligkeit, Wertsicherung ohne Grundwertbindung, kein Bauzins zulässig), § 4 Abs 2 („wenigstens zwei aufeindanderfolgende Jahre“, `2 ≤ n`), § 5 Abs 2 Satz 1, § 7 (`2 * belastung ≤ wert`, `ratenAbstandMonate ≤ 12`, zwei Lesarten für „spätestens im fünften Jahre vor Erlöschen“ sauber als `Lesart` markiert), § 9 Abs 2 (Viertelteil, Vereinbarung geht vor), § 13 Satz 2 (3 Monate inklusive), § 16 (Hundertstel, 6 Monate zählen als volles Jahr), § 17 (`< 120`, `120 ≤ … ≤ 540` inkl. 45 Jahre, `> 540`).
* **Ehrliche Ergebnistypen:** `zulaessig` liefert `Wertung` (kein `Bool`), `mangel_schlaegt_offen`, `zulaessig_ja_gdw` und `zulaessig_monoton` sichern „feststehend schlägt offen“ und Verfeinerungsmonotonie; `Verzugsfolge.klauselUnzulaessig` entscheidet bei unzulässiger Klausel ausdrücklich nicht. Keine stillen Struktur-Defaults in `Bestellung` oder `Bauzins`.
* **Nachgerechnete Zahlenbeispiele:** Alle konkreten Euro-/Cent- und Monatsrechnungen in `Bestellung.lean` (`muster`, `ausgaenge`, `maengel_beispiele`, `dauer_grenzen`, `verfall_grenze`, `bauzins_wertsicherung`, `bescheinigung_grenze`), `Erloeschen.lean` (`viertel_grenzen`, `verzugsfolge_ausgaenge`, `pfand_grenzen`), `Wert.lean` (`jahre_grenzen`, `wertBaurecht_beispiele`, `bauzins_sprung`, `massgebendesEnde_beispiele`) und `Fragen/Baurecht.lean` (`frage_dauer`, `frage_bauzins_wertsicherung`, `frage_verzug`, `frage_entschaedigung`, `frage_wert`) sind rechnerisch korrekt.
* **Rechtssätze (abgesehen von Fund 3.1 zu RS0118460):** RS0052489, RS0118459, RS0118461, RS0052476, RS0129004 und RS0134681 decken die im jeweiligen Dateikopf und in den Definitionen zugeschriebenen Aussagen.
* **Prosa gegen Theoreme (`site/befunde.md`):** Der Eintrag zum Baurecht in `site/befunde.md` ist durch die bewiesenen Sätze gedeckt.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 5, Klasse 4: 6

## Teil 2: Lean-Aussagen


Geprüfte Module:
- `AustrianLawLean/BauRG/Bestellung.lean`
- `AustrianLawLean/BauRG/Erloeschen.lean`
- `AustrianLawLean/BauRG/Wert.lean`
- `AustrianLawLean/Fragen/Baurecht.lean`

Prüfgegenstand: ausschließlich die Lean-Aussagen (Typen, Definitionen, Sätze, Beispiele) und ihre Übereinstimmung mit Docstrings und `## Befunde` (keine Rechtsauslegung).

### Überblick zu den Prüfpunkten (a)–(f)

- **(a) Leere Hypothesen / Sätze ohne Beispiel:** Keine der geprüften Hypothesen ist unerfüllbar (keine leeren Hypothesen). Ohne eigenes Rechen- bzw. Anwendungsbeispiel stehen jedoch `bescheinigung_spaeter_antrag` (`Bestellung.lean`), `verfall_mono` für `n < m` (`Bestellung.lean`), `wertGrundstueck_anti` (`Wert.lean`) sowie `durchschnitt` / `durchschnitt_konstant` (`Wert.lean`).
- **(b) Definitionsentfaltungen als Befund:** `vereinbarung_geht_vor` (`Erloeschen.lean`), `mangel_schlaegt_offen` (`Bestellung.lean`), `durchschnitt_konstant` (`Wert.lean`), `verfall_mono` (`Bestellung.lean`) und in `## Befunde` auch `massgebendesEnde_hoechstes` (`Wert.lean`).
- **(c) Überzogene Prosa vs. Satz:** Intervallbehauptungen ohne `∀` (`dauer_grenzen`, `frage_dauer`, `bescheinigung_grenze`), fehlender Satzname und fehlende Hypothese bei `wertBaurecht_mono`/`wertGrundstueck_anti`, ausgelassene `gueltig`-Hypothesen bei `bescheinigung_spaeter_antrag`, fehlendes Konjunktionsglied in `lesarten_unterscheiden_sich`, „wächst“ statt schwacher Monotonie bei `entschaedigung_mono`.
- **(d) Entscheidungsfunktionen:** Alle wesentlichen Entscheidungsfunktionen (`dauerZulaessig`, `bauzinsZulaessig`, `verfallZulaessig`, `bescheinigungAktuell`, `maengel`, `zulaessig`, `verzugsfolge`, `tilgungRechtzeitig`, `pfandsicherheitErfuellt`, `bauzinsWert`/`bauzinsKonstant`, `massgebendesEnde`) erreichen in den Beispielen jeden Ausgang bzw. jeden Konstruktor. (`tatsachenOk` wird nur mittelbar über `zulaessig` und `maengel_leer_gdw` abgedeckt.)
- **(e) Typen:** Keine `Bool`-Voreinstellungen in den Strukturen (`Bauzins`, `Bestellung`); `zulaessig` gibt `Wertung` zurück und behandelt `offen` nicht wie `nein` (abgesichert in `ausgaenge`); `Verzugsfolge` besitzt mit `.klauselUnzulaessig` einen eigenen Ausgang für unzulässige Klauseln.
- **(f) `Nat`-Subtraktion / Division:** `wertGrundstueck` rundet durch Subtraktion eines abgerundeten Werts effektiv auf (Widerspruch zu `## Nicht modelliert`); `durchschnitt` liefert bei `gesamtdauerJahre = 0` stillschweigend `0` und verstärkt Rundungsverluste bei anschließender Multiplikation mit `10` oder `15`.

---

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen und Implikationen zeigen in die im jeweiligen Satz-Docstring angegebene Richtung.

---

### Klasse 2 — Direkte sachliche Widersprüche

### 1. `AustrianLawLean/BauRG/Wert.lean` — `wertGrundstueck` (Z. 99–101) vs. `## Nicht modelliert` (Z. 77)
- **Klasse:** 2
- **Behauptung:** `## Nicht modelliert` (Z. 77) erklärt pauschal: „Die Rundung der Beträge: Das Gesetz regelt sie nicht; das Modell rundet in Cent ab (*Lesart*).“
- **Tatsächliche Aussage im Lean-Code:** `wertGrundstueck gesamtwert restMonate := gesamtwert - wertBaurecht gesamtwert restMonate`. Da `wertBaurecht` per `Nat`-Division abgerundet wird (`⌊gesamtwert · j / 100⌋`), wird der Abzug abgerundet und `wertGrundstueck` damit **aufgerundet** (`⌈gesamtwert · (100 − j) / 100⌉`).
- **Gegenbeispiel:** Für das bereits in `wertBaurecht_beispiele` (Z. 155) verwendete Wertepaar `gesamtwert = 100001`, `restMonate = 396` (33 Jahre) gilt `wertBaurecht 100001 396 = 33000` (abgerundet von `33000,33`), aber `wertGrundstueck 100001 396 = 100001 - 33000 = 67001` (aufgerundet von `67000,67`). Als Differenz entspricht das § 16 Satz 3, widerspricht aber der pauschalen Aussage in Z. 77.

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/BauRG/Bestellung.lean` — `## Befunde` (Z. 85–87) vs. `dauer_grenzen` (Z. 318–320)
- **Klasse:** 3
- **Behauptung:** „Ein Baurecht ab 1. 3. 2027 ist bis zum 1. 3. 2037 (zehn Jahre) und von dort bis zum 1. 3. 2127 (hundert Jahre) zulässig; ein Tag weniger oder mehr ist es nicht.“
- **Tatsächliche Aussage im Lean-Code:** `dauer_grenzen` beweist per `decide` nur vier Einzelpunkte (`⟨2037, 3, 1⟩`, `⟨2037, 2, 28⟩`, `⟨2127, 3, 1⟩`, `⟨2127, 3, 2⟩`). Die Intervallbehauptung („und von dort bis zum 1. 3. 2127“) ist nicht durch einen `∀`-Satz gedeckt.

### 2. `AustrianLawLean/BauRG/Bestellung.lean` — `## Befunde` (Z. 97–99) vs. `bescheinigung_grenze` (Z. 337–340) und `bescheinigung_spaeter_antrag` (Z. 273–275)
- **Klasse:** 3
- **Behauptung:** „Die Bescheinigung nach § 13 ist am Tag drei Monate nach ihrem Datum noch jung genug, am Tag danach nicht mehr; für jedes spätere Antragsdatum gilt: Ist die Bescheinigung beim späteren Antrag noch aktuell, war sie es auch bei jedem früheren Antrag, an dem sie schon existierte.“
- **Tatsächliche Aussage im Lean-Code:**
  1. Der erste Teil ist allgemein formuliert, während `bescheinigung_grenze` nur zwei konkrete Ausgangsdaten (`⟨2026, 12, 31⟩` und `⟨2026, 11, 30⟩`) ohne `∀` prüft.
  2. Der zweite Teil verschweigt die drei Gültigkeitshypothesen `hb : b.gueltig = true`, `ha : a.gueltig = true`, `ha' : a'.gueltig = true` von `bescheinigung_spaeter_antrag` (im Docstring Z. 272 genannt, in `## Befunde` weggelassen).
  3. `bescheinigung_spaeter_antrag` steht ohne konkretes Anwendungsbeispiel da: In `bescheinigung_grenze` gibt es kein Paar `a < a'` mit `bescheinigungAktuell b a' = true` und `bescheinigungAktuell b a = true`.

### 3. `AustrianLawLean/BauRG/Wert.lean` — `## Befunde` (Z. 52–53) vs. `wertBaurecht_mono` (Z. 131–137) und `wertGrundstueck_anti` (Z. 141–146)
- **Klasse:** 3
- **Behauptung:** „**Je länger, desto mehr (`wertBaurecht_mono`):** Bei gleichem Gesamtwert nimmt der Wert des Baurechts mit der Restdauer nie ab, der des Grundstücks nie zu.“
- **Tatsächliche Aussage im Lean-Code:** Der angeführte Satz `wertBaurecht_mono` beweist nur den ersten Teil (`wertBaurecht gesamtwert a ≤ wertBaurecht gesamtwert b`). Der zweite Teil („der des Grundstücks nie zu“) wird erst durch `wertGrundstueck_anti` (Z. 141) bewiesen, das in `## Befunde` nicht genannt wird und zusätzlich die dort verschwiegene Voraussetzung `hb : b ≤ 1200` trägt. Zudem enthält `wertBaurecht_beispiele` (Z. 153–155) nur einen einzigen Wert für `wertGrundstueck` (`restMonate = 720`), also kein Vergleichsbeispiel für `wertGrundstueck_anti`.

### 4. `AustrianLawLean/Fragen/Baurecht.lean` — `frage_dauer` (Z. 16–22)
- **Klasse:** 3
- **Behauptung:** „ab dem 1. März 2037 (zehn Jahre) wäre es zulässig, ebenso bis zum 1. März 2127 (hundert Jahre).“
- **Tatsächliche Aussage im Lean-Code:** `frage_dauer` prüft nur drei Einzeldaten (`⟨2035, 3, 1⟩` → `false`, `⟨2037, 3, 1⟩` → `true`, `⟨2127, 3, 1⟩` → `true`). Weder der Bereich dazwischen (`∀`) noch die Ablehnung jenseits der Obergrenze (`⟨2127, 3, 2⟩`) wird im Satz bewiesen.

---

### Klasse 4 — Kleinere Unschärfen

### 1. `AustrianLawLean/BauRG/Erloeschen.lean` — `vereinbarung_geht_vor` (Z. 94–95) und `## Befunde` (Z. 43)
- **Klasse:** 4
- **Grund:** Der Satz wird mit `:= rfl` bewiesen (unmittelbare Entfaltung des Zweigs `| some e => e` in `entschaedigung`), ist aber im Docstring nicht als Definitionsentfaltung ausgewiesen und wird in `## Befunde` (Z. 43) als Befund geführt. Außerdem testen die beiden `some`-Beispiele in `viertel_grenzen` (Z. 101) denselben Bauwert (`24000000`) statt zweier verschiedener Bauwerte `a ≠ b`.

### 2. `AustrianLawLean/BauRG/Bestellung.lean` — `mangel_schlaegt_offen` (Z. 238–243) und `## Befunde` (Z. 91–93)
- **Klasse:** 4
- **Grund:** Der Beweis (`unfold zulaessig; rw [h]; rfl`) entfaltet unmittelbar `Wertung.und (Wertung.ofBool false) _ = Wertung.nein`. Im Docstring ist dies nicht als Definitionsentfaltung ausgewiesen, während der Satz in `## Befunde` (Z. 91–93) als eigener Befund dargestellt wird.

### 3. `AustrianLawLean/BauRG/Wert.lean` — `durchschnitt` (Z. 170–172) und `durchschnitt_konstant` (Z. 174–178)
- **Klasse:** 4
- **Grund:**
  1. `durchschnitt_konstant` beweist nur `(z * jahre) / jahre = z` (`Nat.mul_div_cancel`) ohne Kennzeichnung als unmittelbare Eigenschaft der Definition und wird in `## Befunde` (Z. 58–59) als Befund geführt.
  2. `durchschnitt` besitzt in keinem Modul ein Rechenbeispiel (weder für konstanten noch für ungleichen Bauzins).
  3. `Nat`-Division: `durchschnitt summeGesamt 0 = 0` liefert stillschweigend `0`. Bei ungleichen Jahresbauzinsen verstärkt die anschließende Multiplikation in `bauzinsWertLang` die Abrundung von `durchschnitt` bis zum 15-Fachen (Gegenbeispiel: `summeGesamt = 100`, `gesamtdauerJahre = 3` → `durchschnitt 100 3 = 33`, `bauzinsWertLang 600 33 = 495` statt `15 * 100 / 3 = 500`, Abweichung 5 Cent, allgemein bis 14 Cent).

### 4. `AustrianLawLean/BauRG/Bestellung.lean` — `verfall_mono` (Z. 264–269) und `## Befunde` (Z. 89–90)
- **Klasse:** 4
- **Grund:** `verfall_mono` folgt nach Entfaltung von `verfallZulaessig (some n) = decide (2 ≤ n)` unmittelbar aus der Transitivität von `≤` (`omega`), ohne im Docstring als direkte Definitionsfolge gekennzeichnet zu sein. Zudem enthält `verfall_grenze` (Z. 323–325) nur `some 0`, `some 1`, `some 2` und `none`, also kein Beispiel mit `2 < m` (etwa `some 3`).

### 5. `AustrianLawLean/BauRG/Wert.lean` — `massgebendesEnde_hoechstes` (Z. 223–228) und `## Befunde` (Z. 60–62)
- **Klasse:** 4
- **Grund:** Der Beweis projiziert lediglich `h.2` aus `dauerZulaessig`. Im Docstring (Z. 223) ist das ehrlich ausgewiesen („entfaltet `dauerZulaessig`“), in `## Befunde` (Z. 60–62) fehlt dieser Hinweis jedoch.

### 6. `AustrianLawLean/BauRG/Erloeschen.lean` — `lesarten_unterscheiden_sich` (Z. 208–214)
- **Klasse:** 4
- **Grund:** Der Docstring (Z. 210) sagt „letzte Rate 1. 3. 2095: beide erfüllt“, im Satz (Z. 214) steht aber nur `tilgungRechtzeitig .streng ⟨2095, 3, 1⟩ ⟨2100, 3, 1⟩ = true` (nicht auch `.lax`, selbst wenn dies aus `lesartStreng_impl_lax` folgt). Ferner ist die Grenze der strengen Lesart (`⟨2095, 3, 1⟩` / `⟨2100, 3, 1⟩`) nicht unmittelbar am Folgetag abgesichert (es fehlt z. B. `tilgungRechtzeitig .streng ⟨2095, 3, 2⟩ ⟨2100, 3, 1⟩ = false` oder `tilgungRechtzeitig .streng ⟨2095, 3, 1⟩ ⟨2100, 2, 28⟩ = false`; der einzige Gegenpunkt liegt ein ganzes Jahr später bei `⟨2096, 3, 1⟩`).

### 7. `AustrianLawLean/BauRG/Erloeschen.lean` — `## Befunde` (Z. 42–43) vs. `entschaedigung_mono` (Z. 89–92)
- **Klasse:** 4
- **Grund:** `## Befunde` (Z. 42) schreibt „die Entschädigung wächst mit dem Bauwert (`entschaedigung_mono`)“, obwohl `entschaedigung_mono` nur schwache Monotonie (`≤`, Treppenfunktion) beweist (Gegenbeispiel: `entschaedigung none 4 = 1 = entschaedigung none 5`). Der Satz-Docstring (Z. 89: „führt … nie zu einer niedrigeren Entschädigung“) ist präziser.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 7

## Erledigung

Jeder Fund wurde gegen Code und RIS-Text geprüft.

| Fund | Erledigung |
|---|---|
| T1 2.1, T2 Kl. 2 (Rundung in `wertGrundstueck`) | Berechtigt. „Nicht modelliert“ in `BauRG/Wert.lean` nennt jetzt, welche Funktion abrundet und dass `wertGrundstueck` nach § 16 Satz 3 den abgerundeten Wert abzieht; Beispiel `wertGrundstueck 100001 396 = 67001` in `wertBaurecht_beispiele`. |
| T1 3.1 (RS0118460 Satz 1, Verbücherung) | Berechtigt. Die Spannung zitiert Satz 1 jetzt ganz und sagt, dass das Modell nicht die Eintragung, sondern die Gewichtsschranke der Sätze 2 und 3 abbildet. |
| T1 3.2 (§ 16 Satz 1 in `frage_wert`) | Berechtigt. Vorbehalt in der Antwort ergänzt, dazu der Hinweis auf die Rechtsprechung des VwGH zur Grunderwerbsteuer (im Dateikopf von `BauRG/Wert.lean`, VwGH 82/16/0047 und 2005/16/0276). |
| T1 3.3, T2 4.6 (`lesarten_unterscheiden_sich`) | Berechtigt. Satz um die laxe Lesart bei 1. 3. 2095 und den Tag danach in der strengen Lesart (2. 3. 2095) ergänzt; Docstring nennt den 28. 2. 2100 als Tag des Erlöschens. |
| T1 3.4 (`massgebendesEnde` mit vertraglicher Höchstdauer) | Docstring sagt jetzt, dass die vertragliche Höchstdauer ungeprüft übernommen wird und `Bestellung.dauerZulaessig` die Grenze des § 3 Abs 1 prüft. Der Code bleibt: § 18 verweist auf die Dauer „nach dem Vertrag“. |
| T1 3.5 (fehlende Bestimmungen, Übergangsrecht) | § 13 Satz 1, § 14 (nach § 21 außer Kraft seit Ablauf des 30. 4. 2012) und § 20 unter „Nicht modelliert“; Art. III BGBl. Nr. 258/1990 (NOR12160263, im RIS gelesen) und § 21 als Übergangsrecht ergänzt. Die Behauptung zur Dauer vor 1990 (30 bis 80 Jahre) ist nicht belegt und nicht übernommen. |
| T1 4.1 (§ 5 Abs 2 hat vier Sätze) | Berechtigt, „Sätze 2 bis 4“. |
| T1 4.2 (gültige Kalendertage) | Docstrings von `bescheinigungAktuell` und `tilgungRechtzeitig` sagen, dass gültige Kalendertage vorausgesetzt und nicht geprüft werden. |
| T1 4.4, T2 3.3 (Befund Monotonie, „stetig“) | Befund nennt `wertGrundstueck_anti` mit der Grenze von hundert Jahren; „stetig“ gestrichen, die beiden Werte an der Schwelle stehen da. |
| T1 4.5, T2 4.3 (`durchschnitt`) | Beispiel mit Rest `durchschnitt_beispiel`; Docstring nennt die Voraussetzung einer Gesamtdauer von mindestens einem Jahr; Abweichung bei ungleichem Bauzins unter „Nicht modelliert“. |
| T1 4.6, T2 4.1, 4.5, 4.7 (Prosa) | „nimmt nie ab“ statt „wächst“; `vereinbarung_geht_vor` und `massgebendesEnde_hoechstes` im Befund als Folge der Definition gekennzeichnet; Verweis „(Review, Punkt 4.5)“ gestrichen; RS0118461 im Docstring von `weitererBeendigungsgrund`. |
| T2 3.1, 3.4 (Intervall ohne ∀) | Befund und `frage_dauer` sprechen jetzt von Enden an bestimmten Tagen; `frage_dauer` zeigt auch den Tag nach hundert Jahren. |
| T2 3.2 (Bescheinigung) | Befund sagt „im Beispiel“ und „für alle gültigen Kalendertage“. |
| T2 4.2 (`mangel_schlaegt_offen` als Befund) | Keine Änderung: Der Satz ist die von `AGENTS.md` verlangte Eigenschaft „feststehend schlägt offen“, kurz bewiesen, aber kein Befund über das Gesetz hinaus; der Befund nennt ihn als Eigenschaft des Modells. |
| T2 4.4 (`verfall_mono`) | Keine Änderung: als Satz über alle Jahreszahlen ausgewiesen, Beweis kurz. |
