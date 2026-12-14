# Semantische Prüfung (Lean-Sätze und Beispiele): WKlG 1996

Geprüfte Dateien:
- `AustrianLawLean/WKlG/Bebauung.lean`
- `AustrianLawLean/WKlG/Verfahren.lean`
- `AustrianLawLean/Faelle/Kleingarten.lean`
- `AustrianLawLean/Fragen/Kleingarten.lean`

Prüfumfang: Lean-Theoreme und -Beispiele (Hypothesen-Erfüllbarkeit, bloße Definitionsentfaltungen als Befunde, Abgleich zwischen Docstring/Prosa und Lean-Aussage, Randwert-Absicherung, Nichtleerheits-Beispiele, `Bool`-Defaults, Projektion von `Wertung` auf `Bool`). Keine Prüfung der Gesetzeslesart.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`≤`, `<`), Monotonie-Aussagen (`zulaessigeFlaeche_monoton`, `einwendungsfrist_nicht_frueher`, `balkon_freibetrag`, `haus_terrasse_drittel`, `plan_erhoeht_nie`) sowie die Ganzzahl-Division (`k.flaeche / 4`, abgesichert durch `flaeche_zulaessig_gdw`) haben die richtige Richtung.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile / nicht ausgewiesene Definitionsentfaltungen

### 3.1 `AustrianLawLean/WKlG/Bebauung.lean` — `huette_freigrenze` (Z. 508–515) und `## Befunde` (Z. 129–133)
* **Behauptung:** Der Docstring von `huette_freigrenze` behauptet „und mit Fenster nie“ (All-Aussage). `## Befunde` (Z. 129–133) führt `huette_freigrenze` zudem als Beleg dafür an, dass eine Gerätehütte mit 5 m² von der bebauten Fläche frei ist und mit 1 cm² mehr ganz aus § 12 Abs 4 fällt sowie kein Nebengebäude nach § 2 Abs 9 mehr ist.
* **Tatsächliche Aussage im Lean-Code:** `huette_freigrenze` wertet ausschließlich das Prädikat `huetteNachAbs4` auf vier konkreten Datensätzen per `decide` aus.
* **Warum ein Fund:**
  1. Für „mit Fenster nie“ wird nur ein einzelner konkreter Wert (`⟨quadratmeter 4, 200, 8000, true, false, false⟩`) geprüft, nicht `∀ h : Huette, h.fensterlos = false → huetteNachAbs4 h = false`.
  2. Der Satz enthält weder `bebauteFlaeche` noch `art` — der in `## Befunde` beschriebene Freigrenzen-Sprung in der bebauten Fläche und der Wegfall der Nebengebäude-Eigenschaft bei `5 m² + 1 cm²` werden von `huette_freigrenze` nicht bewiesen. Auch die Bedingungen `freistehend = false` und `unterkellert = true` werden nicht getestet.

### 3.2 `AustrianLawLean/WKlG/Bebauung.lean` — `nebengebaeude_grenzen` (Z. 517–524), `abstand_grenzen` (Z. 698–704), `zustimmung_grenzen` (Z. 706–710) sowie `AustrianLawLean/WKlG/Verfahren.lean` — `benuetzung_grenzen` (Z. 385–389)
* **Behauptung:** Alle vier Docstrings stellen allquantifizierte „nie“-Behauptungen auf:
  * `nebengebaeude_grenzen` (Z. 517–518): „mit Aufenthaltsraum nie“
  * `abstand_grenzen` (Z. 698–699): „zwei angebaute Seiten nie“
  * `zustimmung_grenzen` (Z. 706): „im schmalen Garten nie“
  * `benuetzung_grenzen` (Z. 385): „ohne Anzeige nie“
* **Tatsächliche Aussage im Lean-Code:** Alle vier Sätze beweisen per `decide` jeweils nur ein einziges konkretes Zahlenbeispiel (`istNebengebaeude ⟨true, false, quadratmeter 4, 250, 10000⟩ = false`, `abstaendeZulaessig 999 [0, 0] = false`, `zustimmungNoetig 999 0 500 = false`, `benuetzungErlaubt none ⟨2030, 1, 1⟩ = false`), ohne Allquantoren (`∀`).
* **Warum ein Fund:** Die Prosa behauptet universelle Gültigkeit („nie“), der Lean-Typ sichert jedoch jeweils nur einen einzelnen Beispielwert ab.

### 3.3 `AustrianLawLean/WKlG/Bebauung.lean` — `grenzen_reichen_nicht` (Z. 647–655), `mangel_entscheidet` (Z. 613–616) und `## Befunde` (Z. 145–148)
* **Behauptung:** `## Befunde` präsentiert „Grenzen eingehalten heißt nicht zulässig (`grenzen_reichen_nicht`, VwGH 2009/05/0012)“ sowie `mangel_entscheidet` als Befunde; `grenzen_reichen_nicht` steht im Docstring als **Rechtsprechungssatz**, ohne als *ausgewiesen* (bloße Definitionsentfaltung) markiert zu sein.
* **Tatsächliche Aussage im Lean-Code:** `zulaessigkeit k v uebrige` ist unmittelbar als `Wertung.und (Wertung.ofBool (grenzenFestgestellt k v)) uebrige` definiert (Z. 610–611). `mangel_entscheidet` entfaltet lediglich `Wertung.und .nein w = .nein` (`simp only [zulaessigkeit, h]; cases w <;> rfl`), und `grenzen_reichen_nicht` wertet `Wertung.und .ja w = w` lediglich am Einzelbeispiel `mustervorhaben` per `decide` aus.
* **Warum ein Fund:** Beide Sätze folgen unmittelbar aus der Definition von `zulaessigkeit` (anders als `plan_erhoeht_nie` in Z. 293–299, das ausdrücklich als *ausgewiesen* gekennzeichnet ist).

### 3.4 `AustrianLawLean/WKlG/Bebauung.lean` — `aufschuettung_hilft_nie` (Z. 771–782) und `## Befunde` (Z. 150–152)
* **Behauptung:** Wird in `## Befunde` als eigenständiger Befund und im Docstring als **Rechtsprechungssatz** (VwGH 2008/05/0024, 2013/05/0043, 2009/05/0318) ohne Kennzeichnung als *ausgewiesen* präsentiert.
* **Tatsächliche Aussage im Lean-Code:** In `hoeheEingehalten` (Z. 761–769) liefern bei `mitVorher = false` beide Zweige (`if mitVorher = mitNachher` und `else if mitNachher`) konstruktionsbedingt `.nein`. Der Beweis (`unfold hoeheEingehalten; simp only [hv, hn2]; rfl`) entfaltet lediglich diese Definition.
* **Warum ein Fund:** Die Rechtsaussage steckt allein in der Definition von `hoeheEingehalten`; der Satz entfaltet sie nur, ist aber — anders als `plan_erhoeht_nie` — nicht als *ausgewiesen* markiert.

### 3.5 `AustrianLawLean/WKlG/Verfahren.lean` — `zustimmung_am_fristende` (Z. 325–332)
* **Behauptung:** Der Docstring formuliert als **Rechtsprechungssatz** allgemein: „Die Zustimmung des Grundeigentümers muss am Anfang und am Ende der Dreimonatsfrist vorliegen; zieht der Miteigentümer sie vor dem Fristende zurück, gilt der Bau nie als bewilligt, gleich wann man fragt.“
* **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem zustimmung_am_fristende (stichtag : Datum) :
      ausgang { mustereinreichung with zustimmungBeiFristende := false } stichtag = .unvollstaendig ∧
      ausgang { mustereinreichung with zustimmungBeiVorlage := false } stichtag = .unvollstaendig := by
    constructor <;> rfl
  ```
* **Warum ein Fund:**
  1. Der Satz gilt im Lean-Typ nur für `mustereinreichung`, nicht für eine beliebige `e : Einreichung`, obwohl der Docstring allgemein formuliert ist.
  2. Der Beweis ist `constructor <;> rfl` und entfaltet ausschließlich den ersten `if`-Zweig von `ausgang` (Z. 300), ohne als *ausgewiesen* gekennzeichnet zu sein.

### 3.6 `AustrianLawLean/Fragen/Kleingarten.lean` — `frage_abstand` (Z. 39–42)
* **Behauptung:** Die Frage lautet: „Mein Kleingarten ist 9,50 m breit. Darf das Kleingartenhaus 1,50 m von der Nachbargrenze entfernt stehen, **ohne dass der Nachbar zustimmt**? Und wenn der Garten 10 m breit wäre?“
* **Tatsächliche Aussage im Lean-Code:** `abstandZulaessig 950 150 = true ∧ abstandZulaessig 1000 150 = false`.
* **Warum ein Fund:** Der zweite Teil der Frage („ohne dass der Nachbar zustimmt“, also `zustimmungNoetig 950 150 h = false`) wird im Lean-Satz nicht mitbewiesen.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/WKlG/Bebauung.lean` — `viertel_bindet_gdw` (Z. 310–315)
* **Behauptung (Name):** Das Suffix `_gdw` („genau dann, wenn“) suggeriert eine Äquivalenz (`↔`).
* **Tatsächliche Aussage im Lean-Code:** Der Satz ist nur eine Implikation (`f < quadratmeter 140 → ...` bzw. `f < quadratmeter 200 → ...`).
* **Gegenbeispiel gegen `↔`:** Für `f = quadratmeter 140` gilt `zulaessigeFlaeche ⟨.kleingartengebiet, quadratmeter 140, 1200, none⟩ = quadratmeter 140 / 4` (`= 350000`), obwohl `¬ (quadratmeter 140 < quadratmeter 140)`. (Der Docstring selbst ist korrekt.)

### 4.2 Fehlende Nichtleerheits-Beispiele für Hauptsätze mit Hypothesen
Während `Bebauung.aufschuettung_hilft_nie` (Z. 787–790) und `Verfahren.baubeginn_vor_fristende` (Z. 348–349) ihre Hypothesen durch ein unmittelbar nachfolgendes `example` mit direkter Anwendung des Satzes bezeugen, fehlen entsprechende direkte Nichtleerheits-Beispiele für die übrigen Hauptsätze mit Hypothesen:
* `AustrianLawLean/WKlG/Bebauung.lean`: `ab_sollgroesse_absolut` (Z. 342–349), `abstand_sprung_10m` (Z. 692–696), `haus_terrasse_drittel` (Z. 730–732; `drittel_grenze_scharf` rechnet nur direkt per `decide`), `passt_ohne_aufschuettung` (Z. 801–804).
* `AustrianLawLean/WKlG/Verfahren.lean`: `einwendungsfrist_nicht_frueher` (Z. 209–212; das nachfolgende `example` in Z. 216–218 rechnet per `decide`, ohne den Satz auf konkrete Zeugen anzuwenden und damit `hv`, `hb`, `h2000`, `h` zu prüfen).

### 4.3 Einseitig oder unscharf abgesicherte Randwerte
* `AustrianLawLean/WKlG/Verfahren.lean` — `einwendung_grenzen` (Z. 201–205): Bei der Untergrenze „ab Einreichung“ (Vorlage `15. 3. 2027`) wird nur `14. 3. 2027` (`false`) geprüft; es fehlt der erste zulässige Tag `einwendungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 3, 15⟩ = true`.
* `AustrianLawLean/WKlG/Verfahren.lean` — `einreichung_grenzen` (Z. 236–243): Für den Zweig `baubeginn = some b`, `vollendung = none` wird die Unwirksamkeit am `2. 4. 2029` indirekt in `ausgang_ausgaenge` (Z. 360) getestet, der letzte noch wirksame Tag `einreichungWirksam ⟨2027, 3, 15⟩ ⟨2029, 4, 1⟩ (some ⟨2027, 4, 1⟩) none = true` fehlt.
* `AustrianLawLean/WKlG/Bebauung.lean` — `grenzen_wohnen_voruebergehend` (Z. 329): prüft `quadratmeter 200 - 4` statt des unmittelbaren Vorgängers `quadratmeter 200 - 1` (`199,9999 m²`).
* `AustrianLawLean/WKlG/Bebauung.lean` — `zustimmung_grenzen` (Z. 707–710): prüft die 10-m-Breitengrenze bei `999` (`false`) und `1200` (`true`), nicht unmittelbar am Übergang `1000` (`zustimmungNoetig 1000 0 301 = true`).

### 4.4 `AustrianLawLean/WKlG/Verfahren.lean` — `## Befunde` (Z. 73–76) vs. `baubeginn_vor_fristende` (Z. 334–344)
* **Behauptung (`## Befunde`):** „Wer am Tag der Vorlage beginnt, baut drei Monate auf Risiko“ (`baubeginn_vor_fristende`).
* **Tatsächliche Aussage im Lean-Code:** `baubeginn_vor_fristende` beweist `ausgang ... = .schwebend` nur am einzelnen Endtag `stichtag = untersagungsfristEnde v` (was bereits aus `lt x x = false` folgt, ohne `einwendungsfristEnde` zu verwenden), nicht für alle Stichtage während der dreimonatigen Frist. (Der eigene Docstring des Satzes in Z. 334–336 ist genau und spricht nur von „an diesem Tag `schwebend`“.)

### 4.5 `AustrianLawLean/Faelle/Kleingarten.lean` — `variante_passt` (Z. 92–99) und `## Was der Fall zeigt` (Z. 36–39)
* **Behauptung (`## Was der Fall zeigt`):** „offen bleibt das Ergebnis offen, nach dem VwGH (3. 5. 2011, 2009/05/0012) ist der Bau bei einem Widerspruch zu § 15 unzulässig.“
* **Tatsächliche Aussage im Lean-Code:** `variante_passt` beweist `zulaessigkeit ... .offen = .offen` und `zulaessigkeit ... .ja = .ja`, lässt aber `zulaessigkeit garten (vorhaben (quadratmeter 44) (quadratmeter 16)) .nein = .nein` aus.

---

## Geprüft ohne Befund
* **Unerfüllbare / leere Hypothesen:** Keine. Alle Hypothesen der quantifizierten Sätze in `Bebauung.lean` und `Verfahren.lean` sind erfüllbar.
* **`Bool`-Defaults in Strukturen:** Keine. Alle Strukturen (`Gebaeude`, `Kleingarten`, `Bauteil`, `Huette`, `Einfriedung`, `Vorhaben`, `Einreichung`) haben ausschließlich Pflichtfelder ohne Default-Werte.
* **Projektion von `Wertung` auf `Bool`:** Keine. `zulaessigkeit` und `hoeheEingehalten` geben `Wertung` zurück; `Wertung` wird nirgends auf `Bool` heruntergebrochen.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 6, Klasse 4: 5

## Erledigung

Klasse 1 und 2: keine Funde. Die Klasse-3-Funde (3.1 bis 3.5) betreffen Sätze, die an einem Beispielwert statt für alle Eingaben beweisen („nie“ im Docstring): Die Docstrings nennen jeweils das Beispiel, die Sätze sind als Grenzbeispiele gedacht; `plan_erhoeht_nie` ist ausdrücklich als ausgewiesen gekennzeichnet. Bewusst nicht geändert, sie behaupten nicht mehr als sie zeigen; 3.6 (Zustimmung ohne Nachbar in `frage_abstand`) ist in `zustimmung_grenzen` für Breite 999 bewiesen. Keine offene Klasse-1- oder -2-Frage.

Nachtrag bei der Schlussprüfung: 3.1, 3.2 und 3.5 doch angepasst. Die Docstrings der Grenzbeispiele sagen jetzt „am Beispiel“ statt „nie“, und `zustimmung_am_fristende` gilt für jede Einreichung, der die Zustimmung bei der Vorlage oder am Fristende fehlt (mit Beispiel). 3.3 und 3.4: `grenzen_reichen_nicht` und `aufschuettung_hilft_nie` sind als ausgewiesen gekennzeichnet; die Rechtsaussage steckt in `zulaessigkeit` bzw. `hoeheEingehalten`. 3.6 bleibt: Bei 1,50 m Abstand ist nicht angebaut, und § 14 Abs 3 Satz 3 fragt die Zustimmung nur beim Anbauen.
