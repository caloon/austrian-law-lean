# Semantische Prüfung: Wiener Kleingartengesetz 1996 (WKlG 1996)

Geprüfte Dateien:
* `AustrianLawLean/WKlG/Bebauung.lean`
* `AustrianLawLean/WKlG/Verfahren.lean`
* `AustrianLawLean/Faelle/Kleingarten.lean`
* `AustrianLawLean/Fragen/Kleingarten.lean`

Prüfgrundlage: Normtexte des WKlG 1996 (LGBl. für Wien Nr. 57/1996) aus `sources/` (`LWI40001398`, `LWI40016492`, `LWI40001400`, `LWI40013150`, `LWI40001402`, `LWI40001404`, `LWI40016493`, `LWI40001408`, `LWI40016494`, `LWI40001410`, `LWI40001411`, `LWI40013152`, `LWI40016495`).

## Gesamtbild

Die vier Dateien sind sorgfältig aufgebaut:
* **Gesetzeszitate:** Alle im Kopf von `Bebauung.lean` und `Verfahren.lean` zitierten Stellen des WKlG 1996 stimmen wörtlich mit den Dateien in `sources/` überein. (Die zitierten VwGH-Rechtssätze lagen nicht in `sources/` vor und konnten daher nicht wörtlich gegengeprüft werden.)
* **Ungleichungen, Operatoren und Arithmetik:** Alle numerischen Grenzen (§§ 2, 12, 13, 14 Abs 3, 16) und Fristen (§§ 4 Abs 3, 7 Abs 3, 8, 11 Abs 1) treffen inklusive/exklusive Grenzen (`≤` vs. `<`) sowie `und`/`oder` korrekt. Die Monotonie-, Äquivalenz- und Richtungssätze (`flaeche_zulaessig_gdw`, `volle_flaeche_ab`, `zulaessigeFlaeche_monoton`, `balkon_freibetrag`, `abstand_sprung_10m`, `haus_terrasse_drittel`, `aufschuettung_hilft_nie`, `passt_ohne_aufschuettung`, `einwendungsfrist_nicht_frueher`, `baubeginn_vor_fristende`) haben durchgehend die richtige Richtung.
* **Fall und Fragen:** `Faelle/Kleingarten.lean` und `Fragen/Kleingarten.lean` stimmen in allen Zahlen, Berechnungen, Datumsangaben und Antworten mit dem Modell und dem Gesetz überein.

Im Detail ergeben sich zwei sachliche Modellierungsfehler (Klasse 2), eine nicht vollständig gedeckte Befundbehauptung (Klasse 3) und sieben kleinere Unschärfen (Klasse 4).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. `AustrianLawLean/WKlG/Bebauung.lean` — `Vorhaben.hausflaeche` (Z. 485–486) und `maengel` (Z. 588–598)
* **Klasse:** 2
* **Behauptung in Normtext und Docstring:** § 16 Abs 2 Satz 2 und 3 WKlG 1996 bemisst die zulässige Größe von Terrassen (höchstens zwei Drittel) und Terrassenüberdachungen (höchstens ein Viertel) ausdrücklich nach dem „Ausmaß der bebauten Fläche des **Kleingartenhauses oder Kleingartenwohnhauses**“. Ebenso der Docstring von `nebenflaechenEingehalten` (Z. 428–430): „`haus` ist die bebaute Fläche des Kleingartenhauses oder Kleingartenwohnhauses selbst […] ohne Haus ist keine Terrasse zulässig.“
* **Tatsächliche Aussage im Lean-Code:** `Vorhaben.hausflaeche` gibt für `v.haus = some x` stets `x.flaeche` zurück, ohne über `art k.gebiet x` zu prüfen, ob `x` tatsächlich ein `.kleingartenhaus` oder `.kleingartenwohnhaus` ist (und kein `.nebengebaeude`). Auch `maengel` erzwingt nicht, dass `v.haus` kein Nebengebäude ist (und umgekehrt nicht, dass `v.nebengebaeude` kein Kleingartenhaus enthält, das dann die Abstandsprüfung umgehen könnte).
* **Gegenbeispiel:** Mit `k := mustergarten`, einem zulässigen Nebengebäude `n : Gebaeude := ⟨false, false, quadratmeter 5, 250, 12500⟩` und
  `v : Vorhaben := ⟨some n, [], none, [], [200, 200], 0, false, quadratmeter 3, quadratmeter 1, 0, quadratmeter 200, quadratmeter 100, []⟩`
  ergibt sich `art k.gebiet n = .nebengebaeude`, `v.hausflaeche = quadratmeter 5`, `nebenflaechenEingehalten (quadratmeter 5) (quadratmeter 3) (quadratmeter 1) 0 = true` und `maengel k v = []`, obwohl kein Kleingartenhaus oder Kleingartenwohnhaus existiert und daher nach § 16 Abs 2 weder Terrasse noch Terrassenüberdachung zulässig sind.

### 2. `AustrianLawLean/WKlG/Verfahren.lean` — `einreichungWirksam` (Z. 220–231) und `ausgang` (Z. 294–310)
* **Klasse:** 2
* **Behauptung im Docstring:** `einreichungWirksam` (Z. 220–221): „Die Einreichung bleibt wirksam, solange (am `stichtag`) nicht feststeht, dass binnen zwei Jahren ab der Vorlage nicht begonnen oder binnen zwei Jahren ab Baubeginn nicht vollendet wurde.“ Und `ausgang` (Z. 294): „Der Ausgang am `stichtag` (nach seinem Ende, gezählt in ganzen Tagen).“
* **Tatsächliche Aussage im Lean-Code:** Sobald `baubeginn = some b` und `vollendung = some v` angegeben sind, wertet `einreichungWirksam` ausschließlich `le b (plusJahre vorlage 2) && le v (plusJahre b 2)` aus und ignoriert `stichtag` vollständig. Eine erst in der Zukunft liegende Fristüberschreitung schlägt damit rückwirkend auf frühere Stichtage durch.
* **Gegenbeispiel:** Für `e := { mustereinreichung with vollendung := some ⟨2029, 5, 1⟩ }` (Vorlage 15. 3. 2027, Baubeginn 1. 4. 2027, Vollendungsfrist bis 1. 4. 2029, verspätete Vollendung am 1. 5. 2029) liefert `einreichungWirksam ⟨2027, 3, 15⟩ ⟨2027, 8, 1⟩ (some ⟨2027, 4, 1⟩) (some ⟨2029, 5, 1⟩) = false` und `ausgang e ⟨2027, 8, 1⟩ = .unwirksam`, obwohl am Stichtag 1. 8. 2027 die Zweijahresfrist zur Vollendung noch fast zwanzig Monate offen ist und die Bewilligungsfiktion bereits eingetreten wäre. (Analog bei verspätetem Baubeginn `some ⟨2029, 3, 16⟩` an einem Stichtag vor dem 16. 3. 2029.)

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3. `AustrianLawLean/WKlG/Bebauung.lean` — `## Befunde` (Z. 133–135) vs. `huette_mit_fenster_ist_nebengebaeude` (Z. 682–686)
* **Klasse:** 3
* **Behauptung in `## Befunde`:** „Verfehlt eine Hütte bis 5 m² und 3 m Abs 4 nur wegen Fenster, Keller oder Höhe über 2,20 m, bleibt sie ein zulässiges Nebengebäude und zählt in die bebaute Fläche (`huette_mit_fenster_ist_nebengebaeude`).“
* **Tatsächliche Aussage im Lean-Code:** `huette_mit_fenster_ist_nebengebaeude` beweist nur ein einzelnes konkretes Beispiel (`hausMitHuette`: 4 m², 2 m hoch, mit Fenster, nicht unterkellert). Weder ein allgemeiner Satz für alle Hütten bis 5 m² und 3 m noch die beiden weiteren genannten Fälle (Keller `unterkellert := true` und Höhe zwischen 2,21 m und 3 m) werden bewiesen.

---

## Klasse 4 — Kleinere Unschärfen

### 4. `AustrianLawLean/WKlG/Bebauung.lean` — `maengel_ausgaenge` (Docstring Z. 657 vs. Z. 662)
* **Klasse:** 4
* **Behauptung im Docstring:** „zu großes Haus (**161 m³**)“.
* **Tatsächliche Aussage im Lean-Code:** Z. 662 prüft `kubikmeter 160 + 1`. Da `kubikmeter` in Kubikdezimetern (`dm³`) rechnet, ist das **160,001 m³** (160 m³ + 1 dm³), nicht 161 m³ (wie in `groesse_grenzen` Z. 546 zutreffend als „ein dm³ […] mehr“ beschrieben).

### 5. `AustrianLawLean/WKlG/Bebauung.lean` — `grenzen_wohnen_voruebergehend` (Z. 327–333)
* **Klasse:** 4
* **Befund:** Für die 25-%-Grenze beim ganzjährigen Wohnen (200 m²) prüft Z. 329 `quadratmeter 200 - 4` (`199,9996 m²`) statt `quadratmeter 200 - 1` (`199,9999 m²`), obwohl `flaecheEingehalten ⟨.ganzjaehrigesWohnen, quadratmeter 200 - 1, 1200, none⟩ (quadratmeter 50) = false` bereits unmittelbar 1 cm² unter der Grenze gilt (analog zu `viertel_grenze_kleingartengebiet` Z. 320 mit `quadratmeter 140 - 1`). Abgeschwächter Randfall.

### 6. `AustrianLawLean/WKlG/Bebauung.lean` — `viertel_bindet_gdw` (Z. 310–315)
* **Klasse:** 4
* **Befund:** Der Bezeichner `viertel_bindet_gdw` suggeriert eine Äquivalenz („genau dann, wenn“), der Satz beweist aber nur die einseitige Implikation `f < quadratmeter 140 → …` bzw. `f < quadratmeter 200 → …` (eine Äquivalenz gälte wegen der Abrundung bei `/ 4` auch nicht exakt bei `< 140 m²`, sondern bis `140 m² + 3 cm²`). Der Docstring selbst ist korrekt („Unter 140 m² …“).

### 7. `AustrianLawLean/WKlG/Bebauung.lean` — `zustimmung_grenzen` (Z. 706–710)
* **Klasse:** 4
* **Befund:** Die 10-m-Breitenschwelle in `zustimmungNoetig` (`1000 ≤ breite`, § 14 Abs 3 Satz 5) wird nicht unmittelbar beidseitig abgesichert: `zustimmung_grenzen` prüft `999` (`false`) und `1200` (`true`), nicht jedoch den ersten zulässigen Wert der Gegenseite (`1000`).
* **Vorschlag:** Ergänzung um `zustimmungNoetig 1000 0 301 = true`.

### 8. `AustrianLawLean/WKlG/Bebauung.lean` — `## Nicht modelliert` (Z. 161–162)
* **Klasse:** 4
* **Befund:** `## Nicht modelliert` nennt „§ 15 außer Abs 1“ als über die Wertung `uebrige` abgedeckt. Tatsächlich sind auch § 15 Abs 1 Satz 2 (äußerlich nicht in Erscheinung tretende Abdichtungs-Baustoffe wie Dachpappe) und Satz 3 („Balkone dürfen nur an einer Front des Kleingartenhauses oder des Kleingartenwohnhauses errichtet werden“) nicht als eigene Prüfungen modelliert — insbesondere Satz 3 betrifft direkt die modellierte `List Bauteil` — und fallen wie Abs 1 Satz 1 und 4 vollständig in `uebrige`.

### 9. `AustrianLawLean/WKlG/Verfahren.lean` — `einwendung_grenzen` (Z. 199–205)
* **Klasse:** 4
* **Befund:** Die Untergrenze von `einwendungRechtzeitig` („ab Einreichung“, § 8 Abs 8 Satz 1) ist nicht beidseitig abgesichert: `einwendung_grenzen` prüft nur den Tag vor der Vorlage (`⟨2027, 3, 14⟩` → `false`), nicht aber den Tag der Vorlage selbst (`⟨2027, 3, 15⟩` → `true`).
* **Vorschlag:** Ergänzung um `einwendungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 3, 15⟩ = true`.

### 10. `AustrianLawLean/WKlG/Verfahren.lean` — `zehnJahreInKraft` (Z. 365–369)
* **Klasse:** 4
* **Befund:** `zehnJahreInKraft beginn stichtag := le stichtag (plusJahre beginn 10)` prüft keine Untergrenze `le beginn stichtag`. Für einen Stichtag *vor* der Beschlussfassung bzw. Erteilung (z. B. `zehnJahreInKraft ⟨2026, 7, 1⟩ ⟨2020, 1, 1⟩`) liefert die Funktion `true` („noch in Kraft“). Da der Docstring die Semantik einschränkend präzisiert („`true` heißt nur: die zehn Jahre sind nicht abgelaufen“), handelt es sich um eine kleinere Unschärfe.

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 1, Klasse 4: 7

## Erledigung

* Klasse 2, Fund 1 (`Vorhaben.hausflaeche`): behoben. `hausflaeche` nimmt jetzt das Gebiet und liefert `0`, wenn das als Haus Angegebene nach `art` kein Kleingartenhaus oder Kleingartenwohnhaus ist; `maengel` verwendet `v.hausflaeche k.gebiet`. Beispiel am Ende von `WKlG/Bebauung.lean`.
* Klasse 2, Fund 2 (`einreichungWirksam`): behoben. Ereignisse (Baubeginn, Vollendung) nach dem Stichtag zählen an diesem Tag als nicht eingetreten; Beispiel in `WKlG/Verfahren.lean`, die bisherigen Grenzbeispiele bestehen unverändert.
* Klasse 3, Fund 3 und Klasse 4, Fund 4: Prosa angepasst (Befund nennt das Beispiel als Beleg; „160 m³ und ein dm³“).
* Übrige Klasse-4-Funde (Randwerte, Name `viertel_bindet_gdw`, § 15 Abs 1 Satz 2 und 3 unter `uebrige`, `zehnJahreInKraft`): kein Fehler im Ergebnis; Docstrings sagen es bereits oder die Annahme steht im Kopf, bewusst nicht geändert.
