# Semantische Prüfung: Landes-Veranstaltungsgesetze (Niederösterreich, Steiermark, Kärnten)

Geprüfte Dateien:
- `AustrianLawLean/NOeVAG/Anzeige.lean` (NÖ Veranstaltungsgesetz §§ 4, 12, 14; RIS: `LNO40082633`, `LNO40005254`, `LNO40082646`)
- `AustrianLawLean/StmkVAG/Anzeige.lean` (Stmk. Veranstaltungsgesetz 2012 §§ 2, 7, 8, 9, 29; RIS: `LST40013095`, `LST40004493`, `LST40013085`, `LST40013086`, `LST40013093`)
- `AustrianLawLean/KtnVAG/Anzeige.lean` (Kärntner Veranstaltungsgesetz 2010 §§ 6, 15, 30; RIS: `LKT40011783`, `LKT40011790`, `LKT40020973`)
- `AustrianLawLean/Fragen/LandesVeranstaltungen.lean`

---

## Überblick zu den Prüfpunkten

1. **Zitate, Paragraphen, Dokumentnummern:** Alle Dokumentnummern (`LNO…`, `LST…`, `LKT…`), Gesetzesnummern, Inkrafttretensdaten sowie Paragraphen- und Absatzangaben stimmen mit den RIS-Quellen überein. Die Zitate sind inhaltlich wörtlich; lediglich bei Gliederungszeichen (`a)/b)/c)` bzw. `lit.`) gibt es geringfügige Abweichungen (Klasse 4).
2. **Ungleichungen, Schwellen und Fristen:** Die Personengrenzen (`3000`/`3001`, `50000`/`50001`, `300`/`301`, `20000`/`20001`), die Tagesgrenze (`3`/`4` Tage), die Einzelgrenzen `7`/`8` und `23`/`24` Uhr sowie die Wochenfristen (`14`, `28`, `42`, `56` Tage) entsprechen dem Wortlaut. Zwei inhaltliche Mängel bestehen jedoch bei der Zeitspanne in `StmkVAG.Anzeige.kleinveranstaltung` (fehlendes `beginnStunde ≤ endeStunde`, Klasse 2) und bei der Verwendung der 28-Tage-Monatsuntergrenze als hinreichende Rechtzeitigkeitsgrenze in `KtnVAG.Anzeige.antragRechtzeitigMindest` (Klasse 2).
3. **„oder“-Lesarten:** Die Lesarten in `NOeVAG/Anzeige.lean` (Zuständigkeitsrangfolge, Alternativen) und `StmkVAG/Anzeige.lean` (`grossveranstaltung` mit `∨`, `kleinveranstaltung` mit `∧` für beide Zahlen `≤ 300`) sind klar als Lesarten ausgewiesen und begründet. Die strengere Lesart für die steirische Kleinveranstaltung ist vertretbar (sie verhindert insbesondere Überschneidungen mit `grossveranstaltung` bei > 20 000 Gesamtbesuchern und ≤ 300 gleichzeitig) und die Alternative ist offen benannt.
4. **Strafhöhen:** Alle Strafrahmen stimmen mit dem RIS-Wortlaut überein: NÖ § 14 Abs 1 (`hoechstStrafeEuro = 7000`, `ersatzfreiheitsstrafeWochen = 6`), Stmk § 29 Abs 2 (`hoechstStrafeEuro = 15000`), Ktn § 30 Abs 2 (`hoechstStrafeEuro = 7260`).
5. **Zuordnung § 4 Abs 1 NÖ und fehlende Ausnahmen:** In `NOeVAG/Anzeige.lean` sind alle Ziffern und Buchstaben des § 4 Abs 1 NÖ VAG (Z 1 Gemeinde; Z 2 lit a–c Bezirksverwaltungsbehörde; Z 3 lit a–d Landesregierung) vollständig und richtig zugeordnet. Die Gastgewerbe-Alternative des § 2 Z 9 lit b Stmk. VAG sowie die Ausnahmen nach § 7 Abs 1 Z 1–3, § 9 Abs 1 Stmk. VAG und § 15 Abs 1 letzter Satz, Abs 6, Abs 7 Ktn. VAG sind unter „Nicht modelliert“ genannt (zu § 15 Abs 7 Ktn. Fristverlängerung siehe Fund 4.5).
6. **Fragen:** Alle sechs Antworten in `Fragen/LandesVeranstaltungen.lean` beginnen mit **Ja** oder **Nein** und passen grundsätzlich zum Modell; in `frage_stmk_kinderfest_melden` bleibt jedoch eine tragende Zusatzannahme (`gefaehrdungZuErwarten := false`) ungenannt (Klasse 3).

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

### Klasse 2 — Direkte sachliche Widersprüche

#### 2.1 `AustrianLawLean/StmkVAG/Anzeige.lean`, `kleinveranstaltung` (Z. 102–106)
- **Behauptung (Gesetz / Docstring):** Nach § 2 Z 9 lit b Stmk. VAG liegt eine Kleinveranstaltung nur vor, wenn „die Veranstaltungszeit zwischen 8 und 23 Uhr […] liegt“ (Docstring: „Zeit 8 bis 23 Uhr“).
- **Lean-Code:** `kleinveranstaltung` prüft `8 ≤ v.beginnStunde ∧ v.endeStunde ≤ 23`, verlangt aber nicht `v.beginnStunde ≤ v.endeStunde` (und auch nicht `v.beginnStunde ≤ 23` bzw. `8 ≤ v.endeStunde`).
- **Gegenbeispiel:** Eine Nachtveranstaltung von 22 Uhr bis 2 Uhr des Folgetags (nach § 2 Z 16 Stmk. VAG ausdrücklich ein einziger Veranstaltungstag), modelliert als `v := ⟨100, 100, 22, 2, 1, false⟩`, erfüllt `8 ≤ 22` und `2 ≤ 23`. Damit gilt `kleinveranstaltung v` und `verfahren v = .melden`, obwohl die Veranstaltung mitten in der Nacht stattfindet. Ebenso wird `⟨100, 100, 25, 10, 1, false⟩` als `kleinveranstaltung` akzeptiert.
- **Abhilfe:** `v.beginnStunde ≤ v.endeStunde` in `kleinveranstaltung` aufnehmen (damit folgt `8 ≤ v.beginnStunde ≤ v.endeStunde ≤ 23`).

#### 2.2 `AustrianLawLean/KtnVAG/Anzeige.lean`, `antragRechtzeitigMindest` (Z. 107–110) und `antrag_grenzen` (Z. 112–117)
- **Behauptung (Docstring / Befunde):** `tageMindest` rechnet einen Monat mit 28 Tagen und zwei Monate mit 56 Tagen und wird in Annahme 1 (Z. 43–45) sowie `## Befunde` (Z. 38–39) zutreffend als *Untergrenze* („kürzeste mögliche Dauer“) beschrieben. Im Docstring von `antragRechtzeitigMindest` (Z. 107–108) heißt es jedoch: „Ein Antrag, der `tage` Tage vor Beginn einlangt, ist rechtzeitig, wenn die Mindestfrist der Gruppe eingehalten ist (§ 15 Abs 1)“, und `antrag_grenzen` (Z. 112–117) weist `28/27` (`defgh`) und `56/55` (`abc`) als beidseitige Grenzen aus.
- **Widerspruch:** Für `versagung_in_antragszeit` (`42 < 56`) und für den Nachweis sicherer *Verspätung* (`tage < tageMindest`, wie in `frage_ktn_antrag_zu_spaet`) ist die Untergrenze tragfähig. Für die *Rechtzeitigkeit* (`tageMindest ≤ tage`) wirkt eine Untergrenze jedoch in die falsche Richtung — sie ist nur notwendig, nicht hinreichend.
- **Gegenbeispiel:**
  - Gruppe `abc` (zwei Monate, § 15 Abs 1 lit c): Zwei aufeinanderfolgende Kalendermonate haben immer mindestens **59 Tage** (z. B. Jänner + Februar oder Februar + März im Nicht-Schaltjahr: 31 + 28 = 59) und bis zu **62 Tage** (Juli + August). Ein Antrag **56 Tage** vor Beginn ist kalendarisch *nie* rechtzeitig — dennoch liefert `antragRechtzeitigMindest .abc 56 = true`.
  - Gruppe `defgh` (ein Monat, § 15 Abs 1 lit b): Bei Beginn am 15. August ist ein Monat vorher der 15. Juli (31 Tage); ein Antrag 28 Tage vorher (18. Juli) ist verspätet — dennoch liefert `antragRechtzeitigMindest .defgh 28 = true`.
- **Abhilfe:** Statt `antragRechtzeitigMindest` entweder ein Prädikat `antragSicherVerspaetet` (`tage < tageMindest (antragsfrist k)`) oder ein dreiwertiges Ergebnis (`Option Bool` mit Untergrenze 28/59 und Obergrenze 31/62 für Monatsfristen) verwenden.

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

#### 3.1 `AustrianLawLean/NOeVAG/Anzeige.lean`, `## Befunde` (Z. 33–36) i. V. m. `landesregierung_bedingungen` (Z. 166–170) und `musikfestival_grenze` (Z. 180–185)
- **Behauptung in `## Befunde` (Z. 33–36):** „Die Landesregierung ist zuständig, sobald sich die Veranstaltung über mehrere Bezirke erstreckt, ein Motorsport außerhalb der StVO oder ein Freizeitpark hinzukommt (`landesregierung_bedingungen`) oder ein Musikfestival über 50 000 Besucher hat (`musikfestival_grenze`)“.
- **Lean-Code:** Anders als das allquantifizierte `ueber_3000_nicht_gemeinde` (Z. 154) sind weder `landesregierung_bedingungen` noch `musikfestival_grenze` allquantifiziert (`∀ v : Veranstaltung, ...`). Sie prüfen nur einzelne Varianten von `beispielBasis` (bei `musikfestival_grenze` genau 50 000 und 50 001 Besucher). Zudem lässt der Befundsatz bei § 4 Abs 1 Z 3 lit c den zweiten Tatbestand („gefährliche Tiere“) weg.
- **Abhilfe:** Entweder Allquantor-Sätze beweisen (`∀ v, v.mehrereBezirke = true → zustaendigkeit v = .landesregierung` usw. sowie `∀ v, v.musikfestival = true → 50000 < v.besucherGleichzeitig → zustaendigkeit v = .landesregierung`) oder `## Befunde` klar als Beispiel-/Grenzaussagen formulieren.

#### 3.2 `AustrianLawLean/Fragen/LandesVeranstaltungen.lean`, `frage_stmk_kinderfest_melden` (Z. 34–40)
- **Behauptung in Frage/Antwort:** Frage und Antwort (Z. 34–37) nennen Gästezahl (250), Dauer (1 Tag) und Zeit (10 bis 20 Uhr) und beantworten die Frage nach der Meldepflicht uneingeschränkt mit „Ja: Das ist eine Kleinveranstaltung (§ 2 Z 9 Stmk. Veranstaltungsgesetz).“
- **Lean-Code:** `StmkVAG.Anzeige.verfahren ⟨250, 250, 10, 20, 1, false⟩ = .melden` setzt stillschweigend `gefaehrdungZuErwarten := false` (§ 2 Z 9 lit a).
- **Gegenbeispiel:** Bei identischen Angaben aus der Frage, aber zu erwartender Gefährdung (`⟨250, 250, 10, 20, 1, true⟩`), liefert `StmkVAG.Anzeige.verfahren` `.anzeigen` statt `.melden`. Die ungenannte Voraussetzung ist also ergebnisbestimmend. (Zudem nennt die Antwort die Zwei-Wochen-Frist nach § 7 Abs 2, die der Satz nicht mitbeweist.)
- **Abhilfe:** In Frage oder Antwort ausdrücklich festhalten, dass keine Gefährdung im Sinn des § 4 Abs 2 Z 1 zu erwarten ist.

---

### Klasse 4 — Kleinere Unschärfen

#### 4.1 `AustrianLawLean/NOeVAG/Anzeige.lean`, `nachreichungsfristTage` (Z. 120–124) — fehlende beidseitige Grenzabsicherung
- **Befund:** Während die Anmeldefristen (§ 4 Abs 2) beidseitig abgesichert sind (`gemeinde_frist_grenze`, `bezirk_frist_grenze`, `landesregierung_frist_grenze`), fehlt für die Nachreichungsfristen (§ 12 Abs 1 Z 1: 14 Tage Gemeinde, 28 Tage übrige Stellen) eine beidseitige Grenzprüfung (14/13 bzw. 28/27 Tage); `nachreichung_spaeter_als_anmeldung` (Z. 149–151) zeigt nur `< anmeldefristTage s`.
- **Vorschlag:** Prädikat `nachreichungRechtzeitig (s : Stelle) (tage : Nat) : Bool := decide (nachreichungsfristTage s ≤ tage)` samt Grenzsätzen für 14/13 (`.gemeinde`) und 28/27 (`.bezirksverwaltungsbehoerde`, `.landesregierung`).

#### 4.2 `AustrianLawLean/StmkVAG/Anzeige.lean`, `frist` (Z. 121–126) — fehlende beidseitige Fristen-Absicherung
- **Befund:** Alle Personen-, Zeit- und Dauergrenzen sind beidseitig abgesichert, die Fristen in Tagen (§ 7 Abs 2: 14 Tage; § 8 Abs 2: 42 Tage) jedoch nicht; `fristen_stufen` (Z. 187–189) entfaltet nur die Konstanten `some 14` und `some 42`.
- **Vorschlag:** Rechtzeitigkeitsprädikat (z. B. `Option Bool`, `none` für `.bewilligen`) mit beidseitigen Grenzsätzen für 14/13 (`.melden`) und 42/41 (`.anzeigen`).

#### 4.3 `AustrianLawLean/StmkVAG/Anzeige.lean` (Z. 15–18) und `AustrianLawLean/KtnVAG/Anzeige.lean` (Z. 12, 22–23) — Gliederungszeichen in Wortlaut-Zitaten
- **Befund:**
  - In `StmkVAG/Anzeige.lean` (Z. 17–18) fehlen im wörtlichen Zitat von § 2 Z 9 die Buchstaben `a)`, `b)`, `c)` ohne Auslassungszeichen `[…]` (`LST40013095`: „und bei denen a) keine Gefährdung … ist, b) die Veranstaltungszeit … liegt und c) die Veranstaltungsdauer …“).
  - In `KtnVAG/Anzeige.lean` (Z. 12, 22–23) stehen innerhalb der Anführungszeichen `lit b:` bzw. `lit. a`, `lit. b`, `lit. c`, während der RIS-Text (`LKT40011783`, `LKT40011790`) `b)` bzw. `a)`, `b)`, `c)` verwendet.

#### 4.4 `AustrianLawLean/KtnVAG/Anzeige.lean`, `antragsfrist_werte` (Z. 125–130) — nicht ausgewiesene Definitionsentfaltung
- **Befund:** `antragsfrist_werte` entfaltet lediglich `tageMindest` und `antragsfrist` zu `14`, `28` und `56`, weist dies im Docstring aber — anders als `abc_fristen` (Z. 103) und `StmkVAG.Anzeige.fristen_stufen` (Z. 186) — nicht als Definitionsentfaltung aus.

#### 4.5 `AustrianLawLean/Fragen/LandesVeranstaltungen.lean`, `frage_noe_konzert_nicht_gemeinde` (Z. 17–24) und `frage_ktn_versagung_sechs_wochen` (Z. 59–65)
- **Befund:**
  - In `frage_noe_konzert_nicht_gemeinde` (Z. 19–24) nennt die Antwort neben „Nein“ (nicht Gemeinde) ausdrücklich die Zuständigkeit der Bezirksverwaltungsbehörde und die Grenze bei 3 000 Besuchern; der Lean-Satz zeigt aber nur `≠ .gemeinde` (statt `= .bezirksverwaltungsbehoerde`).
  - In `frage_ktn_versagung_sechs_wochen` (Z. 59–65) fragt die Frage nach „höchstens sechs Wochen“ ab Einlangen und die Antwort bejaht ohne Einschränkung; nach § 15 Abs 7 K-VAG kann die Behörde aber eine Mitteilung über die Verlängerung der Entscheidungsfrist machen, und nach § 15 Abs 6 i. V. m. § 16 Abs 4 kann sich der Fristbeginn verschieben. (In `KtnVAG/Anzeige.lean` Z. 53 sollte unter „Nicht modelliert“ bei § 15 Abs 7 neben der Genehmigungsfiktion auch die Fristverlängerung ausdrücklich genannt werden.)

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 2, Klasse 4: 5

---

## Erledigung

* **2.1 (Stmk. `kleinveranstaltung`, Nachtveranstaltung):** richtig, behoben. Die Bedingung `beginnStunde ≤ endeStunde` ist aufgenommen,
  `klein_nacht_nicht` zeigt die Nachtveranstaltung von 22 bis 2 Uhr als nicht klein.
* **2.2 (Ktn. `antragRechtzeitigMindest`):** richtig, behoben. Die Untergrenze von 28 Tagen je Monat beweist nur Verspätung, nicht Rechtzeitigkeit.
  Ersetzt durch `antragSicherVerspaetet` und `antrag_sicher_verspaetet_grenzen` (13/14, 27/28, 55/56).
* **3.1 (NÖ, Befund ohne Allaussage):** behoben. `landesregierung_bedingungen` und `musikfestival_landesregierung` sind für alle Veranstaltungen bewiesen.
* **3.2 (Frage Kinderfest):** behoben. Frage nennt die Annahmen (keine Gefährdung, kein Gastgewerbebetrieb).
* **4.1 (NÖ, Nachreichung ohne Grenzen):** unverändert. Die Fristen sind Werte (14 und 28 Tage), der Satz `nachreichung_spaeter_als_anmeldung` zeigt die
  Ordnung; ein Rechtzeitigkeitsprädikat ist für § 12 (Kann-Bestimmung zur Untersagung) nicht das, was das Gesetz regelt.
* **4.2 (Stmk., Fristen ohne Grenzen):** unverändert, aus demselben Grund (`fristen_stufen` weist sich als Definitionsentfaltung aus).
* **4.3 (Gliederungszeichen in Zitaten):** unverändert. Die Zitate sind Auszüge mit Auslassungen, die Gliederungszeichen (`a)`, `lit.`) sind
  Zählungen des RIS, nicht Wortlaut; die Wörter stehen in der Reihenfolge des Gesetzes.
* **4.4 (`antragsfrist_werte`):** als Definitionsentfaltung gekennzeichnet.
* **4.5 (Fragen, Fristverlängerung Ktn.):** `frage_noe_konzert_nicht_gemeinde` beweist jetzt `= .bezirksverwaltungsbehoerde`. § 15 Abs 7, Abs 6 und
  § 16 Abs 4 Ktn. stehen unter „Nicht modelliert“.

## Nachtrag aus der Endprüfung

* **2.2, schärfer:** Die Untergrenze für Monate ist jetzt die scharfe Schranke `Datum.monateUntergrenze` (ein Monat 28, zwei
  Monate 59 Tage, wie der Bericht unter 2.2 rechnet) statt 28 Tage je Monat; die Grenzen der sicheren Verspätung sind 13/14,
  27/28 und 58/59 (`KtnVAG.Anzeige.antrag_sicher_verspaetet_grenzen`), die Begründung für die Rechnung rückwärts vom Beginn
  steht in Annahme 1.
* **Ktn., Beginn der Versagungsfrist:** Befund, Satz `KtnVAG.Anzeige.versagung_in_antragszeit` und die Frage zur
  Versagungsfrist nennen jetzt § 16 Abs 4 (Beginn erst mit vollständigem, mängelfreiem Antrag; einmalige Verlängerung).
  Die Frage hieß vorher „höchstens sechs Wochen“ mit „Ja“; das sagte mehr, als § 15 Abs 4 mit § 16 Abs 4 trägt.
* **Stmk., Gefährdung:** „keine Gefährdung zu erwarten“ (§ 2 Z 9 lit a) ist eine Prognose und jetzt eine `Wertung`
  (`gefaehrdung`) statt eines Bool-Felds. `StmkVAG.Anzeige.verfahren` hat den Ausgang `Verfahren.offen`; feststehende
  Großveranstaltung und fehlende Tatsachen gehen vor (`StmkVAG.Anzeige.feststehend_schlaegt_offen`), Monotonie und
  Exaktheit über die Schnittstelle (`StmkVAG.Anzeige.verfahren_monoton_exakt`).
* **4.3 (Gliederungszeichen in Zitaten):** doch geändert: Die Bezeichnungen der Buchstaben (lit a, lit b) stehen jetzt außerhalb
  der Anführungszeichen, damit jedes Zitat nur Wortlaut enthält.
* **NÖ, Schlussbestimmungen:** Der Kopf nennt jetzt auch § 19 Abs 6 (Inkrafttreten 2018), nicht nur den Übergang 2007.
