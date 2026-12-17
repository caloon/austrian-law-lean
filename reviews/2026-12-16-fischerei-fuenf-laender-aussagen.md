# Review 2: Fischerei in fünf Ländern (Fischkarte-Module und Fragen)

Gemini nicht verfügbar; Prüfer: Claude-Subagent

Geprüft: `AustrianLawLean/{KtnFischG,SbgFischG,TirFischG,VbgFischG,WrFischG}/Fischkarte.lean` und
`AustrianLawLean/Fragen/FischereiLaender.lean` gegen die RIS-Texte unter
den RIS-Gesamtfassungen der fünf Gesetze (Fassung 15. 12. 2026) (K-FG § 25 bis 27 und § 30, Sbg § 2 Z 6, § 15, § 16, Tir § 16, § 18, § 28,
Vbg § 12, § 14, Wr § 27, § 28a, § 30). Nur gelesen, nichts gebaut, kein Netz.

Ergebnis: Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 6.

Altersgrenzen: alle Vergleiche stimmen mit dem Wortlaut überein (Ktn 7/10/14 `alter < X` bei „noch nicht vollendet“; Sbg 12 `12 ≤ alter`,
15 `alter < 15`; Tir 14 `14 ≤ alter`; Vbg 7 `7 ≤ alter` bei „noch nicht vollendet“; Wr 6 `6 ≤ alter`, 14 `alter < 14`).
Keine Hypothese ist leer oder unerfüllbar; die Beispiele erreichen jeden Ausgang. Alle Sätze entfalten im Kern ihre Definition
(`simp [def]`); das ist bei Altersschwellen mit beidseitiger Absicherung hinnehmbar und kein eigener Fund.

## Klasse 1: verdrehte Ungleichungen / Rundung

Keine.

## Klasse 2: direkte sachliche Widersprüche

**K2-1. K-FG: „ab 14 greift § 27 nicht“ / „dieser Paragraph nie“.**
`KtnFischG/Fischkarte.lean` Z. 60 bis 62 (Docstring `kartePruefung`: „Ab 14 greift § 27 nicht“) und Z. 85 (Docstring
`kartePruefung_ab_vierzehn`: „ab 14 Jahren verweigert dieser Paragraph nie“).
Das RIS (§ 27 lit c: Entzug durch Straferkenntnis, lit d: Voraussetzungen des § 26 Abs 1 fehlen) verweigert auch ab 14. Bewiesen ist nur,
dass lit a und lit b nicht verweigern (lit c, d stehen unter „Nicht modelliert“). Vorschlag: „ab 14 verweigern lit a und b nie“.
Gegenbeispiel: Person mit 16, der die Karte nach § 63 Abs 5 entzogen wurde: § 27 lit c verweigert, der Satz sagt „nie“.

## Klasse 3: überzogene Behauptungen / nicht mitbewiesene Teile

**K3-1. Vbg: `false` für „nicht modelliert“ (Behinderung), und die Frage antwortet ohne Vorbehalt.**
`VbgFischG/Fischkarte.lean` Z. 54 bis 55, Satz Z. 63 bis 67; `Fragen/FischereiLaender.lean` Z. 243 bis 248.
§ 12 Abs 2 Satz 2 erlaubt Personen mit Behinderung eine Erlaubnis über zwei Wochen ohne Ausweis (in Begleitung). Das Modell gibt dafür
`false` („nicht zulässig“), der Docstring nennt die Lücke, der Ergebnistyp (Bool) nicht. Nach AGENTS.md soll „nicht modelliert“
nicht wie „nein“ aussehen (`Option Bool`/eigener Ausgang). Die Frage „drei Wochen ohne Fischerausweis, ist das möglich?“ antwortet
ein glattes „Nein“, ohne die Ausnahme für Behinderte zu erwähnen. Mindestens den Satz in die Antwort aufnehmen.

**K3-2. Sbg und Vbg: Bool `true` liest sich wie „ausstellbar/zulässig“, ist aber nur die Summe notwendiger Bedingungen.**
`SbgFischG/Fischkarte.lean` Z. 226 bis 229 (`jahresKarteAusstellbar`) und `VbgFischG/Fischkarte.lean` Z. 51 bis 55.
§ 16 Abs 3 Sbg („darf nur ausgestellt werden, wenn“) und § 12 Abs 2 Vbg („darf nur erteilt werden“) nennen notwendige Bedingungen.
Der Name `…Ausstellbar` und `Satz jahresKarteAusstellbar_ab_zwoelf` („wird die Karte ausgestellt“) behaupten hinreichende Bedingungen;
Zuständigkeit (Abs 2), Antrag, Eignungsnachweis (§ 17) fehlen. Tirol hat den Vorbehalt im Docstring („`true` heißt nur …“), Salzburg
und der Vbg-Docstring nicht (Vbg nennt ihn nur in `## Befunde`). Docstring und Satz-Docstring von Sbg angleichen
(„die in lit a bis d geprüften Voraussetzungen liegen vor“).

**K3-3. Sbg: Frage und Befund zu Z 2 und Z 3 stellen sie falsch dar.**
`Fragen/FischereiLaender.lean` Z. 215 bis 218; `SbgFischG/Fischkarte.lean` Z. 164 bis 166 und Z. 189 bis 190, 200 bis 203.
Die Antwort sagt, ohne Karte sei Fischen „nur erlaubt, wenn ein Begleitfall nach § 15 Abs 3 Z 1“ vorliegt, und nennt Z 2, Z 3 als „nicht
modelliert“. Z 2 (Begleitung) und Z 3 (Unterricht mit anwesendem Ausbildner) sind aber ebenfalls Fälle ohne Karte. Das „Nein“ gilt
für „allein“ dennoch, weil beide Fälle Anwesenheit eines Fischereiausübungsberechtigten verlangen; das sagt die Antwort nicht.
Zudem ist `.nichtErlaubt` für „nicht modelliert“ der Ausnahmen ein Ausgang, der wie „verboten“ wirkt (kein Offen-Ausgang);
der Satz `fischenSbg_ab_fuenfzehn_ohne_berechtigung` beweist daher nur „im Modell“. Vorschlag: Antwort umformulieren oder `Fischen`
um `.ungeklaert` ergänzen.

**K3-4. Tir: Frage antwortet „Ja“, Modell prüft nur § 16 Abs 2 und § 18 Abs 1.**
`Fragen/FischereiLaender.lean` Z. 233 bis 237 (`frage_tirol_vierzehn_mit_eignung`). Die Antwort verweist auf § 18 Abs 1, nicht auf
Antrag, Zuständigkeit (§ 16 Abs 1) und Nachweis (§ 16 Abs 3, „Vorlage“ eines Zeugnisses; die Frage unterstellt ihn nur). Das Modul sagt das
selbst („Lesart“). Die Antwort sollte „Ja, die Voraussetzungen von § 16 Abs 2 sind erfüllt“ statt „Bekomme ich sie? Ja“ lauten.

## Klasse 4: kleinere Unschärfen

**K4-1. Ktn: Lesart-Absatz verfehlt die eigentlich offene Stelle.**
`KtnFischG/Fischkarte.lean` Z. 39 bis 40. „Das Gesetz sagt ‚bis zum vollendeten 10. Lebensjahr‘ nicht ausdrücklich; 7, 10, 14 als
`alter < X`“: Abs 2 und 2a formulieren eindeutig („vollendet“, „noch nicht vollendet“), und § 27 lit b sagt „bis zum vollendeten 14.
Lebensjahr“ ausdrücklich. Offen ist nur die Obergrenze in lit b (ein 14-Jähriger ohne Zustimmung des gesetzlichen Vertreters: bei
einem Lesen „bis zum 15. Geburtstag“ würde verweigert; das Modell: `kartePruefung 14 false = .nichtVerweigert`). Das gehört genau
so in die Lesart; ein Satz/Beispiel für 13 gegen 14 ohne Zustimmung fehlt (nur das allgemeine `ab_vierzehn`).

**K4-2. Sbg: Befund nennt den falschen Satz.**
`SbgFischG/Fischkarte.lean` Z. 164. „Ab 15 ohne Karte nicht erlaubt (`fischenSbg_ab_fuenfzehn`)“: dieser Satz beweist nur
`… ≠ .begleitet` (nach `cases berechtigt`), nicht „nicht erlaubt“; das tut `fischenSbg_ab_fuenfzehn_ohne_berechtigung`.

**K4-3. Sbg: Begriffsverschiebung Karte gegen `berechtigt`.**
`SbgFischG/Fischkarte.lean` Z. 161 bis 163. „Das gilt unabhängig davon, ob das Kind eine Karte hat“: Der Satz quantifiziert über
`berechtigt` (Karte und Erlaubnis des Bewirtschafters, § 2 Z 6), nicht über die Karte. Außerdem lässt `begleitet` das Merkmal
„entscheidungsfähig“ (§ 15 Abs 3 Z 1) weg (Docstring Z. 197 bis 198: „volljähriger“ nur).

**K4-4. Wr: Obergrenze von § 27 Abs 2 als „Lesart“ unterbewertet.**
`WrFischG/Fischkarte.lean` Z. 108 bis 111. „Unmündigen … bis zum vollendeten vierzehnten Lebensjahr“: Unmündig ist, wer das 14. Lebensjahr
nicht vollendet hat (§ 21 Abs 2 ABGB); die Grenze `alter < 14` ist daher durch den Begriff getragen, nicht nur Lesart. Das ist
vorsichtig, aber ungenau; Hinweis auf den Begriff „Unmündige“ wäre genauer. (Der Wortlaut von § 30 lit a „Personen bis zum vollendeten 14.“ bleibt echte Lesart.)

**K4-5. Fragen: Vbg Frage 2 hat eine lose Altersangabe.**
`Fragen/FischereiLaender.lean` Z. 251 bis 256. Die Frage nennt kein Alter, der Test setzt 30 ein; „Ab sieben Jahren (§ 12 Abs 2 Satz 3)“ steht
ohne Bezug am Ende der Antwort.

**K4-6. Ktn: Befund behauptet `none` ab 14 ohne Satz.**
`KtnFischG/Fischkarte.lean` Z. 37 bis 38. Für „ab 14 gibt das Modell `none`“ gibt es weder Satz noch Beispiel (nur `unter_sieben` und die
zwei Altersbänder); die Schwelle 14 im Zweig `else none` ist nur durch den Wortlaut des Satzes davor gedeckt. Ein Beispiel
`aufsichtsFischenZulaessig 14 … = none` (und 13/14 beidseitig) fehlt.

## Erledigung

* K2-1 behoben: Docstrings sagen nun, dass lit a und b ab 14 nicht verweigern (lit c und d nicht modelliert).
* K3-1 behoben: Antwort der Vorarlberg-Frage nennt die Ausnahme für Behinderte (nicht modelliert); Docstrings stellen klar, dass `false` dort zu streng sein kann.
* K3-2 behoben: Docstrings Salzburg, Vorarlberg: `true` heißt nur, dass die geprüften Voraussetzungen vorliegen.
* K3-3 behoben: Antwort nennt, dass Z 2 und Z 3 ebenfalls Anwesenheit eines Fischereiausübungsberechtigten voraussetzen; ein Offen-Ausgang für `Fischen` ist nicht ergänzt (Ergebnistyp heißt `nichtErlaubt` ausdrücklich „im Modell“, im Kopf unter „Nicht modelliert“ aufgeführt).
* K3-4 behoben: Antwort nennt, was nicht geprüft ist.
* K4-1, K4-2, K4-3, K4-5, K4-6 behoben (Lesart Kärnten lit b, richtiger Satzname, Begriffe, Alter in der Frage, Beispiele 13/14).
* K4-4 nicht geändert: § 30 lit a bleibt Lesart, im Kopf gekennzeichnet; der Begriff „Unmündige“ trägt die Grenze bei § 27 Abs 2 (Hinweis nicht ergänzt).

## Nachtrag: Endprüfung vor dem PR

Bei der Endprüfung (Text der fünf Gesetze erneut gelesen) wurden diese Punkte geändert, die die Erledigung oben nur in der Prosa
behandelt hatte:

* K3-1 (Vbg): Die Ausnahme des § 12 Abs 2 Satz 2 ist jetzt Eingabe (`behinderungMitBegleitung`); die Funktion heißt
  `VbgFischG.erlaubnisAbs2Erfuellt` (`true` heißt: § 12 Abs 2 steht nicht entgegen), Satz `VbgFischG.erlaubnisAbs2Erfuellt_behinderung`.
* K3-2 (Sbg, Tir): Die Funktionen heißen `SbgFischG.jahresKarteVoraussetzungen` und `TirFischG.tirolKarteVoraussetzungen` und
  liefern eine `Wertung`: § 16 Abs 3 lit c Sbg („nach ihrem bisherigen Verhalten eine ordnungsgemäße Ausübung des Fischfanges
  gewährleisten“) ist eine Wertung, keine `Bool`-Tatsache. In Tirol ist § 18 Abs 1 je Merkmal zerlegt: lit b (Aberkennung) ist eine
  Tatsache ohne Ausnahme, für lit a, c, d und e stehen der Grund (Tatsache), die Dauer und die Ausnahme bei Unverhältnismäßigkeit
  (je eine Wertung) getrennt (`TirFischG.versagungACDE`). Feststehend schlägt offen: Fehlt das Alter, ist das Ergebnis `nein`,
  auch bei offener Wertung.
  Der Satz-Docstring „wird die Karte ausgestellt“ (Tirol) ist entfallen.
* K3-3 (Sbg): Der Ausgang `nichtErlaubt` heißt jetzt `keinModellierterGrund` (Z 2 und Z 3 nicht geprüft). Der Ausgang
  `begleitet` sagt, dass Abs 3 nur von der Fischerkarte befreit; ob die Erlaubnis des Bewirtschafters nötig bleibt (§ 15 Abs 2),
  prüft das Modell nicht.
* K4-1 (Ktn): Lesart-Absatz neu (offen ist nur die Obergrenze von § 27 lit b). Der Kopf sagte, unter 7 regle das Gesetz nichts;
  tatsächlich gilt dort § 25 Abs 1, und § 27 lit a und § 30 Abs 1 schließen unter 10 beide Karten aus. Die Funktion gibt dort
  weiter `none` zurück, der Text sagt jetzt, warum. § 25 Abs 2b ist im Docstring als nicht modelliert genannt.
* K4-4 (Wr): Hinweis auf den Begriff ‚Unmündige‘ (§ 21 Abs 2 ABGB) ergänzt.
* Alle fünf Dateiköpfe nennen jetzt die Dokumentnummern der zitierten Paragraphen.
* Eine weitere Gegenlesung (Claude, nur Diff und Gesetzestexte) fand keine Funde der Klassen 1 und 2. Danach geändert: Antworten
  der Fragen nennen, was nicht geprüft ist (Vbg § 12 Abs 1 und 6, Ktn § 25 Abs 2b), Tirol § 18 Abs 1 wie oben zerlegt, Wien ohne
  „Lesart“ bei § 27 Abs 2, Kärnten Lesart wie in Wien und Salzburg (Tag der Vollendung), Salzburg § 15 Abs 5 als nicht modelliert.
