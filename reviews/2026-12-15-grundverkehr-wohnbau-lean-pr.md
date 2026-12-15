# Semantische Prüfung der Lean-Aussagen (Grundverkehr & Wohnbauförderung)

Geprüfte Module:
- `AustrianLawLean/OoeGVG/Genehmigung.lean`
- `AustrianLawLean/BglGVG/Genehmigung.lean`
- `AustrianLawLean/NoeGVG/Genehmigung.lean`
- `AustrianLawLean/KGVG/Genehmigung.lean`
- `AustrianLawLean/Fragen/Grundverkehr4.lean`
- `AustrianLawLean/StmkWFG/Foerderungswerber.lean`
- `AustrianLawLean/OoeWBFG/Foerderungswerber.lean`
- `AustrianLawLean/BgldWFG/Grundsaetze.lean`
- `AustrianLawLean/Fragen/WohnbaufoerderungLaender.lean`

## Gesamtbild der Prüfkriterien

- **Leere Voraussetzungen (unerfüllbare Hypothesen):** Keine gefunden; alle quantifizierten Sätze besitzen erfüllbare Voraussetzungen.
- **Richtung von Ungleichungen:** Keine Fehler gefunden (Klasse 1: 0). Alle geprüften Schwellen (`≤ 1000`, `> 50000`, `≤ 3000`, `≤ 20000`, `≤ 500`, `3 ≤ n`, `gesamtbaukostenCent ≤ 10 * eigenmittelCent`, `bestehend + 1 ≤ 2`) entsprechen in Richtung und Randwert dem zitierten Normtext.
- **Stille `Bool`-Voreinstellungen:** Keine gefunden. Alle Tatsachen-Strukturen haben Pflichtfelder ohne Default; alle `Wertungen`-Strukturen nutzen `:= .offen`.
- **Schwerpunkte der Funde:** Direkte Widersprüche zwischen Docstring und Beispielcode bzw. Projektion von Wertungen auf `Bool` (Klasse 2), Prosa und `## Befunde`, die mehr versprechen als der Lean-Satz beweist — einschließlich Allquantor-Behauptungen über einzelnen `example`s, unterschlagener Zusatzhypothesen und unausgewiesener Definitionsentfaltungen (Klasse 3) — sowie fehlende Nicht-Leerheit eines Ergebnis-Konstruktors und kleinere Unschärfen in `## Befunde` und Beispieltexten (Klasse 4).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/BglGVG/Genehmigung.lean` (Z. 229–240, anonyme `example`s unter `## Satz 3: Grenzen`)
- **Behauptung im Docstring (Z. 229):** „Bestandnahme: genau fünf ha überschreiten die Grenze nicht (kein Erwerb nach Z 4), 5,01 ha schon.“
- **Tatsächliche Aussage im Lean-Code:** Das erste `example` (Z. 230–234) prüft `ueberlassungM2 := 0` statt `50000` (5 ha). Das zweite `example` (Z. 236–240) prüft `ueberlassungM2 := 50001`; das sind **5,0001 ha**, nicht **5,01 ha** (5,01 ha wären 50.100 m²).
- **Warum Klasse 2:** Direkter Widerspruch zwischen dem im Docstring behaupteten Grenzfall („genau fünf ha“) und dem geprüften Eingabewert (`0`), verbunden mit einem Umrechnungsfehler (`5,01 ha` vs. `50.001 m²`).

### 2.2 `AustrianLawLean/BglGVG/Genehmigung.lean` (Z. 62–63, Z. 122–125, Z. 145–148, `Erwerb.gartenflaeche`, `Erwerb.anhaengendeFlaeche`, `ausnahmeFestgestellt`)
- **Behauptung im Docstring / `## Befunde`:** `ausnahmeFestgestellt` deklariert alle Felder als „Feststehende Ausnahme nach § 5 Abs 1 (Tatsachen, daher Bool)“ (Z. 145); `## Befunde` (Z. 62–63) spricht nur von der 0,2-ha-Grenze als Tatsache.
- **Tatsächliche Aussage im Lean-Code:** Die Felder `gartenflaeche : Bool` (§ 5 Abs 1 Z 9: „lediglich zur gartenmäßigen Bewirtschaftung geeignet“) und `anhaengendeFlaeche : Bool` (§ 5 Abs 1 Z 10: „räumliche und wirtschaftliche Einheit“ sowie „ihr Wert gegenüber dem Wert der Baufläche wesentlich geringer ist“) projizieren wertende unbestimmte Gesetzesbegriffe auf `Bool`, obwohl das Modul sonst für Wertungen durchgehend den dreiwertigen Typ `Wertung` verwendet.
- **Warum Klasse 2:** Wertung auf `Bool` projiziert im direkten Widerspruch zur Kennzeichnung als bloße „Tatsachen, daher Bool“.

### 2.3 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` (Z. 246–252, `nahestehend_nur_eigenheim`)
- **Behauptung im Docstring (Z. 246–247):** „§ 7 Abs 2 Satz 2 gilt nur für natürliche Personen bei Eigenheimen: bei einer Gemeinde ohne Eigentum gibt es keine Ausnahme, auch wenn die Eigentumsfrage bejaht würde.“
- **Tatsächliche Aussage im Lean-Code:** Der Satz prüft `eigentumsNachweis false true .gemeinde .mietwohnungen = .fehlt` und `eigentumsNachweis false true .gemeinde .eigenheim = .fehlt`. Dabei ist das erste Argument (`eigentumOderBaurecht`) `false` und das zweite (`naheStehendeEigentuemer`) `true`.
- **Gegenbeispiel:** Wird tatsächlich die Eigentumsfrage (`eigentumOderBaurecht`) bejaht, liefert `eigentumsNachweis true true .gemeinde .mietwohnungen = .nachgewiesen`, nicht `.fehlt`. Gemeint war das Bejahen von `naheStehendeEigentuemer`.
- **Warum Klasse 2:** Direkter sachlicher Widerspruch zwischen Docstring und Argumentbelegung von `eigentumsNachweis`.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/OoeGVG/Genehmigung.lean` (Z. 70–72, Z. 294–300, `zweitwohnsitz_ohne_ausnahme_nicht_frei`)
- **Behauptung im Docstring / `## Befunde`:** Beide Stellen nennen für `zweitwohnsitz_ohne_ausnahme_nicht_frei` zwei Aussagen: (1) bei verneinter Ortslage (`.nein`) ist der Freizeitwohnsitz unzulässig, und (2) „Bei offener Ortslage (`.offen`) entscheidet das Modell nicht“ / „bleibt das Ergebnis `offen`“.
- **Tatsächliche Aussage im Lean-Code:** `zweitwohnsitz_ohne_ausnahme_nicht_frei` beweist ausschließlich `freizeitErgebnis f .nein = .unzulaessig`. Der zweite Teil (`freizeitErgebnis f .offen = .offen`) fehlt im Theorem und ist nur durch ein einzelnes konkretes `example` (Z. 303–307) belegt.
- **Warum Klasse 3:** Zweiter Teil einer Doppelaussage im Satz nicht mitbewiesen.

### 3.2 `AustrianLawLean/BglGVG/Genehmigung.lean` (Z. 52–54, Z. 198–209, `versagen_wenn_keine_voraussetzung`)
- **Behauptung im Docstring / `## Befunde`:** „Gilt keine der drei Voraussetzungen, ist das Ergebnis `versagen`, auch wenn ein Untersagungsgrund nach Abs 3 offen ist.“
- **Tatsächliche Aussage im Lean-Code:** Der Satz verlangt zusätzlich `hp : genehmigungspflichtFestgestellt e = true` sowie vier weitere Hypothesen `h4 : w.spekulation ≠ .ja`, `h5 : w.verkehrswertUeberschritten ≠ .ja`, `h6 : w.agrarStoerung ≠ .ja`, `h7 : w.umgehung ≠ .ja`.
- **Gegenbeispiel:** Gilt keine der drei Voraussetzungen (`zielGewahrt := .nein`, `neueVerwendung := .nein`, `geldinstitut := .nein`), aber `spekulation := .ja` (bei genehmigungspflichtigem Erwerb), so ist `ergebnis e w = .untersagen`, nicht `.versagen`; bei einer §-5-Ausnahme (z. B. `miteigentuemer := true`) ist `ergebnis e w = .frei`.
- **Warum Klasse 3:** Wesentliche Zusatzhypothesen sind in Prosa und `## Befunde` unterschlagen.

### 3.3 `AustrianLawLean/OoeGVG/Genehmigung.lean` (Z. 68–69, Z. 208–212, `untersagung_geht_vor`), `AustrianLawLean/BglGVG/Genehmigung.lean` (Z. 55–56, Z. 213–225, `untersagen_geht_vor`, `untersagen_geht_vor_verkehrswert`), `AustrianLawLean/NoeGVG/Genehmigung.lean` (Z. 64–65, Z. 249–254, `versagen_geht_vor`), `AustrianLawLean/KGVG/Genehmigung.lean` (Z. 58–59, Z. 188–193, `spekulation_versagt`)
- **Behauptung im Docstring / `## Befunde`:** Alle vier Module formulieren den Vorrang der Untersagung bzw. Versagung absolut (z. B. „Ist ein Untersagungsgrund nach § 4 Abs 6 festgestellt, ist das Ergebnis `untersagen`, auch wenn Abs 2 erfüllt wäre“).
- **Tatsächliche Aussage im Lean-Code:** Alle fünf Sätze tragen die wesentliche Zusatzhypothese `hp : genehmigungspflichtFestgestellt ... = true`.
- **Gegenbeispiel:** Trifft eine feststehende Ausnahme zu (etwa `freigebiet := true` in `OoeGVG`, `miteigentuemer := true` in `BglGVG`, `angehoerige := true` in `NoeGVG` oder `agrarverfahren := true` in `KGVG`), so liefert `ergebnis` trotz feststehendem Untersagungsgrund `.frei`, nicht `.untersagen` bzw. `.versagen`.
- **Warum Klasse 3:** Die Prosa verschweigt die im Satz erforderliche Einschränkung auf genehmigungspflichtige Erwerbe.

### 3.4 `AustrianLawLean/NoeGVG/Genehmigung.lean` (Z. 282–287, anonymes `example`)
- **Behauptung im Docstring (Z. 282):** „Ausnahme nach § 5 Abs 1 Z 5 (Angehörige): `frei`, unabhängig von den Wertungen.“
- **Tatsächliche Aussage im Lean-Code:** Ein konkretes `example` für genau eine Wertungsbelegung `{ preisUeberhoeht := .ja }`, kein Satz mit `∀ w : Wertungen`.
- **Warum Klasse 3:** Prosa verspricht eine Allaussage („unabhängig von den Wertungen“) ohne Allquantor.

### 3.5 `AustrianLawLean/KGVG/Genehmigung.lean` (Z. 249–255, anonymes `example`)
- **Behauptung im Docstring (Z. 249):** „Ein Agrarverfahren (§ 8 Abs 2 lit a): `frei`, unabhängig von den Wertungen.“
- **Tatsächliche Aussage im Lean-Code:** Ein konkretes `example` für genau eine Wertungsbelegung `{ spekulativ := .ja }`, kein Satz mit `∀ w : Wertungen`.
- **Warum Klasse 3:** Prosa verspricht eine Allaussage („unabhängig von den Wertungen“) ohne Allquantor.

### 3.6 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` (Z. 254–261, `ergebnis_nahestehend_offen`)
- **Behauptung im Docstring (Z. 254–255):** „Eine natürliche Person, Eigenheim, ohne eigenes Eigentum, aber mit nahestehendem Eigentümer, mit Staatsbürgerschaft, Begünstigung und Wohnversorgung ergibt `offen` (Ermessen), nie `ja` und nie `nein`.“
- **Tatsächliche Aussage im Lean-Code:** Der Satz trägt zusätzlich die im Docstring nicht erwähnte Hypothese `h3 : f.wohnungenImBauvorhaben = 1`. Da alle acht Felder von `Fall` durch `h1` bis `h8` auf feste Konstanten fixiert werden, gilt der scheinbar über `(f : Fall)` allquantifizierte Satz nur für einen einzigen Wert (`beispielEigenheimNahestehend`), obwohl `wohnungenImBauvorhaben` bei Eigenheimen gar nicht ausgewertet wird.
- **Warum Klasse 3:** Im Docstring verschwiegene Zusatzhypothese schränkt den Satz grundlos auf einen Einzelfall ein.

### 3.7 `AustrianLawLean/OoeWBFG/Foerderungswerber.lean` (Z. 34–36, Z. 179–183, `ergebnis_nie_ja`)
- **Behauptung in `## Befunde` (Z. 34–36):** „Die Förderung bleibt `offen`, wo die Werbervoraussetzung erfüllt ist. Das gilt für alle Fälle …“
- **Tatsächliche Aussage im Lean-Code:** `ergebnis_nie_ja (f : Fall) : ergebnis f ≠ .ja` beweist nur, dass `.ja` nicht vorkommt — nicht, dass bei erfüllter Werbervoraussetzung `.offen` herauskommt (die Aussage wäre auch bei konstant `.nein` wahr). Außerdem folgt `ergebnis f ≠ .ja` unmittelbar daraus, dass die Definition `ergebnis` (Z. 131–136) keinen `.ja`-Zweig enthält, ohne dass dies als bloße Definitionsentfaltung *ausgewiesen* ist.
- **Warum Klasse 3:** Teil der Behauptung im Befund ist nicht mitbewiesen, und der Satz verkauft eine direkte Definitionsentfaltung als Befund ohne Ausweisung.

### 3.8 `AustrianLawLean/OoeWBFG/Foerderungswerber.lean` (Z. 37–38, Z. 43–45, Z. 191–204, `natuerlich_kein_wohnheim`, `verwandter_eigentumserwerb_ohne_grenze`, `verwandter_miete_mit_grenze`)
- **Behauptung im Docstring / `## Befunde`:**
  - Zu `natuerlich_kein_wohnheim`: „Natürliche Personen kommen nicht für Wohnheime in Frage, auch wenn sie förderbar sind“ (Z. 191); `## Befunde` (Z. 37–38): „Wohnheime sind nur für Z 2 genannt … Natürliche Personen (Z 1) kommen nur für Wohnungen, Wohnhäuser, Eigenheime und Reihenhäuser in Frage, nicht für Wohnheime.“
  - Zu `verwandter_miete_mit_grenze` (Z. 201): „Abs 1a gilt nur für den Eigentumserwerb: Miete durch einen Verwandten bleibt unter der Grenze.“ In `## Befunde` (Z. 43–45) wird diese Aussage dem Satz `verwandter_eigentumserwerb_ohne_grenze` zugeordnet.
- **Tatsächliche Aussage im Lean-Code:**
  - `natuerlich_kein_wohnheim` prüft nur `inAbs1 .natuerlichePerson .wohnheime = false ∧ inAbs1 .gemeinde .wohnheime = true` — weder `foerderbar` noch `ergebnis`, weder die übrigen Vorhaben noch die anderen Z-2-Werber (`.gemeinnuetzigeBauvereinigung`, `.privaterBautraeger`) kommen darin vor; zudem entfaltet der Satz nur die 2-zeilige Definition `inAbs1` ohne Ausweisung.
  - `verwandter_eigentumserwerb_ohne_grenze` beweist nur den Eigentumserwerb (direkt aus dem 2-zeiligen `match` in `einkommensgrenzeAnwendbar`, ohne Ausweisung), nicht den Miete-Teil. `verwandter_miete_mit_grenze` prüft nur zwei konkrete Beispiele (`beispielElternMiete`, `beispielElternEigentum`) ohne `∀ f`.
- **Warum Klasse 3:** Prosa und `## Befunde` versprechen allgemeine bzw. weitergehende Aussagen als die jeweiligen Sätze tatsächlich beweisen, und direkte Definitionsentfaltungen werden nicht ausgewiesen.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/OoeGVG/Genehmigung.lean` (Z. 168–189, Z. 200–243, `ergebnis`)
- **Befund:** Der Ergebnistyp `Ergebnis` hat vier Konstruktoren (`.frei`, `.genehmigen`, `.untersagen`, `.offen`), aber kein einziges `example` und kein `theorem` in `OoeGVG/Genehmigung.lean` (und auch nicht in `Fragen/Grundverkehr4.lean`) zeigt die Nicht-Leerheit des Ausgangs `ergebnis ... = .genehmigen`. (Getestet wird nur `FreizeitErgebnis.genehmigen` für `freizeitErgebnis`.)
- **Vorschlag:** Ein konkretes Beispiel ergänzen, in dem `ergebnis` mit `oeffentlicheInteressen := .ja`, `selbstBewirtschaftet := .ja`, `untersagungsgrund := .nein` den Wert `.genehmigen` erreicht.

### 4.2 `AustrianLawLean/BglGVG/Genehmigung.lean` (Z. 60, Z. 227–240 vs. Z. 284–296)
- **Befund:** `## Befunde` (Z. 60) nennt `ergebnis`-Beispiele für die 5-ha-Grenze; die tatsächlichen Beispiele prüfen jedoch `genehmigungspflichtFestgestellt`, nicht `ergebnis`. Zudem ist die Abschnittsüberschrift `## Satz 3` zweimal vorhanden (Z. 227 und Z. 284), wobei Z. 284–296 die eigentlichen Grenzwerte `50000` und `50001` dupliziert.

### 4.3 `AustrianLawLean/BglGVG/Genehmigung.lean` (Z. 259–265, anonymes `example`)
- **Befund:** Der Docstring lautet „Keine Voraussetzung nach Abs 2 (alle drei nein), kein Untersagungsgrund: `versagen`“. Im Beispielcode werden die Untersagungsgründe jedoch nicht auf `.nein` gesetzt, sondern bleiben auf ihrer Voreinstellung `.offen`.

### 4.4 `AustrianLawLean/NoeGVG/Genehmigung.lean` (Z. 59–61, `## Befunde`)
- **Befund:** Off-by-one im Befundtext: „Dieselbe Fläche von 3.000 m² bis 2 ha ist also als Überlassung zur Nutzung genehmigungsfrei, als Eigentumsübertragung dagegen nicht“. Tatsächlich sind genau 3.000 m² (außerhalb von Weinbaufluren) auch bei Eigentumsübertragung noch genehmigungsfrei (`eigentum_grenze_3000`); der Unterschied gilt erst ab 3.001 m² bis 20.000 m².

### 4.5 `AustrianLawLean/NoeGVG/Genehmigung.lean` (Z. 73, `## Befunde`, Z. 267–273)
- **Befund:** `## Befunde` verweist für einen Gewerbebetrieb mit überhöhtem Preis auf „(Beispiel `versagen`)“. Eine Deklaration namens `versagen` existiert nicht; das anonyme Beispiel in Z. 267–273 verwendet zudem `wohnbauOderOeffentlich := .ja`, nicht `gewerblich := .ja` (das Gewerbebetrieb-Beispiel steht erst in `Fragen/Grundverkehr4.lean` als `frage_noe_ueberhoehter_preis`).

### 4.6 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` (Z. 56–57, Z. 280–282, `gemeindeverband_keine_eigentumswohnung`) und `AustrianLawLean/BgldWFG/Grundsaetze.lean` (Z. 74–78, `Bauvorhaben.finanzierungGesichert`)
- **Befund:** In `StmkWFG` fehlt in `## Befunde` (Z. 56–57) bei `gemeindeverband_keine_eigentumswohnung` — anders als bei `mietwohnung_keine_natuerliche_person` eine Zeile darüber — der Hinweis `(ausgewiesen)` für den `rfl`-Beweis. In `BgldWFG` wird die prognostische Beurteilungsfrage `finanzierungGesichert` (§ 4 Abs 1 Z 1: „gesichert sein“) als `Bool`-Tatsache modelliert, ohne dies unter `## Nicht modelliert` oder `Annahmen` offenzulegen.

---

Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 8, Klasse 4: 6

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1, 4.2 Bgld Beispiele | Wie im Bericht zum Gesetz: Wert 50.000 und 50.001 m², Doppelung entfernt, Verweis auf `genehmigungspflichtFestgestellt`. |
| 2.2 Bgld `Bool`-Felder | Als Annahme im Befund ausgewiesen: Der Aufrufer entscheidet die wertenden Teile der Z 9 und 10. Typ nicht geändert. |
| 2.3 Stmk `nahestehend_nur_eigenheim` | Kein Fehler im Satz: das zweite Argument von `eigentumsNachweis` ist der nahestehende Eigentümer. Docstring präzisiert. |
| 3.1 Oö Ortslage offen | Prosa gesagt, dass der Fall `offen` nur ein Beispiel belegt, kein Satz. |
| 3.2, 3.3 Voraussetzungen der Vorrangsätze | Prosa in allen vier Modulen nennt die Einschränkung auf genehmigungspflichtige Erwerbe ohne feststehende Ausnahme. Für Niederösterreich ist `versagen_geht_vor` bei der Schlussprüfung durch `abs1_traegt` und `versagen_ohne_abs1` ersetzt (siehe Bericht zum Gesetz, Fund 3.1). |
| 3.4, 3.5 „unabhängig von den Wertungen“ | Docstrings auf „nur dieses Beispiel“ geändert. |
| 3.6 Stmk h3 | Hypothese entfernt. |
| 3.7, 3.8 Oö. WBFG | Befunde sagen nun, was der Satz beweist (nie `ja`, ausgewiesen) und was nur Beispiele zeigen. |
| 4.1 Oö `genehmigen` | Beispiel ergänzt. |
| 4.3 Bgld Docstring, 4.4, 4.5 NÖ | Docstrings und Befundtext korrigiert. |
| 4.6 Stmk „ausgewiesen“, Bgld `finanzierungGesichert` | Zusatz „ausgewiesen“ und Eintrag unter „Nicht modelliert“ ergänzt. |
