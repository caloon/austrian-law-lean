import AustrianLawLean.Grundlagen.Wertung

/-!
# Grenzen der Aufrechnung (§§ 1440 bis 1443 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1440 (`NOR12019186`), § 1441 (`NOR12019187`), § 1442 (`NOR12019188`), § 1443 (`NOR12019189`). Die Voraussetzungen und die Wirkung der Aufrechnung (§§ 1438, 1439) stehen in `ABGB.Aufrechnung`.

Zitate:
* **§ 1440 ABGB:** „Ebenso lassen sich Forderungen, welche ungleichartige oder bestimmte und unbestimmte Sachen zum Gegenstande haben, gegeneinander nicht aufheben. Eigenmächtig oder listig entzogene, entlehnte, in Verwahrung oder in Bestand genommene Stücke sind überhaupt kein Gegenstand der Zurückbehaltung oder der Kompensation.“
* **§ 1441 ABGB:** „Ein Schuldner kann seinem Gläubiger dasjenige nicht in Aufrechnung bringen, was dieser einem Dritten und der Dritte dem Schuldner zu zahlen hat. Selbst eine Summe, die jemand an eine Staats-Casse zu fordern hat, kann gegen eine Zahlung, die er an eine andere Staats-Casse leisten muß, nicht abgerechnet werden.“
* **§ 1442 ABGB:** „Wenn eine Forderung allmählich auf mehrere übertragen wird; so kann der Schuldner zwar die Forderung, welche er zur Zeit der Abtretung an den ersten Inhaber derselben hatte, so wie auch jene, die ihm gegen den letzten Inhaber zusteht, in Abrechnung bringen; nicht aber auch diejenige, welche ihm an einen der Zwischeninhaber zustand.“
* **§ 1443 ABGB:** „Gegen eine den öffentlichen Büchern einverleibte Forderung kann die Einwendung der Compensation einem Cessionar nur dann entgegen gesetzt werden, wenn die Gegenforderung ebenfalls und zwar bey der Forderung selbst eingetragen, oder dem Cessionar bey Uebernehmung der letztern bekannt gemacht worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1440"` (78 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1441"` (11 Treffer, die ersten zehn gelesen), `"ABGB §1442"` (12 Treffer, die ersten zehn gelesen), `"ABGB §1443"` (2 Treffer, beide gelesen). Nicht abgefragt: die übrigen 68 Treffer zu § 1440, 1 zu § 1441, 2 zu § 1442, VwGH und VfGH.
* **§ 1440, OGH RS0116433** (`ECLI:AT:OGH0002:2002:RS0116433`, 9 Entscheidungen, zuletzt 2022): »Der Sinn des Zurückbehaltungsverbots und Aufrechnungsverbots des § 1440 ABGB für entliehene, in Bestand oder Verwahrung genommene Sachen kann nur darin gefunden werden, dass in diesen vom Gesetz genannten Fällen der Rückforderungsgläubiger typischerweise nicht mit Gegenansprüchen rechnet. Deshalb muss § 1440 ABGB jedenfalls überall dort außer Betracht bleiben, wo von vornherein Ansprüche des Schuldners aus diesem Rechtsverhältnis zu erwarten sind […]«. Siehe Spannungen.
* **§ 1440, OGH RS0103256** (`ECLI:AT:OGH0002:1996:RS0103256`, 6 Entscheidungen, zuletzt 2022): »Analogie ist daher immer dann geboten, wenn die vorwerfbare Handlung an Gewicht den in der genannten Gesetzesstelle ausdrücklich genannten Fällen gleichkommt.« Siehe Spannungen.
* **§ 1440, OGH RS0033918** (`ECLI:AT:OGH0002:1960:RS0033918`, 9 Entscheidungen, zuletzt 2021): Der Ausdruck ‚Stücke‘ betreffe auch vertretbare Sachen; ‚listig und eigenmächtig entzogen‘ seien auch veruntreute Sachen. Das Modell führt es als Herkunft ‚entzogen‘ (`Herkunft.entzogen`).
* **§ 1440, OGH RS0018102** (`ECLI:AT:OGH0002:1954:RS0018102`, zuletzt 2022): »Vertragsmäßiger Ausschluss der Aufrechnung ist nicht sittenwidrig.« **RS0033992** (`ECLI:AT:OGH0002:1977:RS0033992`, 10 Entscheidungen, zuletzt 2025): »Das Vorliegen eines Aufrechnungsverzichtes führt zur Abweisung der Aufrechnungseinrede.« Das Modell führt den Ausschluss als Eingabe (`vertragsausschluss`).
* **§ 1440, OGH RS0033798** (`ECLI:AT:OGH0002:1960:RS0033798`, 8 Entscheidungen, zuletzt 2025): »Das Aufrechnungsverbot des § 1440 ABGB und § 19 RAO ist nur über Einrede zu berücksichtigen.« **RS0033996** (`ECLI:AT:OGH0002:1977:RS0033996`, 10 Entscheidungen, zuletzt 2024): Ohne Aufrechenbarkeit sei die Aufrechnungseinrede abzuweisen. Das ist Verfahrensrecht und nicht modelliert.
* **§ 1440, OGH RS0011282, RS0110471, RS0110833** (je gelesen): Barkaution (RS0011282), analoge Anwendung auf Wohnungsdienstbarkeiten (RS0110471), Abzugsrecht des Rechtsanwalts nach § 19 RAO (RS0110833). Nicht modelliert.
* **§ 1441, OGH RS0033791** (`ECLI:AT:OGH0002:1981:RS0033791`, 5 Entscheidungen, zuletzt 2015): »Ist aber die Gegenforderung vom Dritten auf den Schuldner übergegangen, sei es im Wege des § 1442 ABGB durch Einlösung der Forderung, sei es durch rechtsgeschäftliche Abtretung, so ist die für die Aufrechnung geforderte Gegenseitigkeit hergestellt.« Das Modell führt es (`uebergang_stellt_gegenseitigkeit_her`).
* **§ 1441, OGH RS0033972** (`ECLI:AT:OGH0002:1935:RS0033972`, 9 Entscheidungen, zuletzt 2007): »Durch die Vorschrift des § 1441 ABGB ist es dem Bundesschatz nicht verwehrt, seine Gegenforderung gegen eine Forderung aufzurechnen, die auf Grund eines privatrechtlichen Titels gegen ihn geltend gemacht wurde.« **RS0105222** (RG, 1942): Die Klage auf Verurteilung einer Staatskasse, für den Kläger bei einer anderen Staatskasse zu zahlen, sei unzulässig. Das Modell führt nur den Wortlaut zu den Staatskassen (`staatskassenVerbot`).
* **§ 1441, OGH RS0119979, RS0022140, RS0022145, RS0034000, RS0031631, RS0003936** (je gelesen): Zwangsverwaltung (RS0119979), Gesellschaft bürgerlichen Rechts (RS0022140, RS0022145), Haftpflichtversicherer (RS0031631), Pfändung (RS0003936). Nicht modelliert.
* **§ 1442, OGH RS0032902** (`ECLI:AT:OGH0002:1951:RS0032902`, 2 Entscheidungen, zuletzt 1981): »Für die Frage der Aufrechenbarkeit gegen eine zedierte Forderung ist nicht der Zeitpunkt der Abtretung maßgebend, sondern der Zeitpunkt, in dem der Übernehmer dem Schuldner bekannt wurde […]«. **RS0032787** (`ECLI:AT:OGH0002:1978:RS0032787`, 6 Entscheidungen, zuletzt 2002): »Mit Forderungen des Schuldners gegen den Zedenten, die nach der Verständigung von der Abtretung entstanden sind, kann nicht aufgerechnet werden.« Siehe Spannungen.
* **§ 1442, OGH RS0032790** (`ECLI:AT:OGH0002:1980:RS0032790`, 15 Entscheidungen, zuletzt 2026): Der Zessus könne auch mit Forderungen aufrechnen, die im Zeitpunkt der Abtretung erst bedingt entstanden waren. **RS0032783, RS0032855, RS0032905, RS0032820, RS0033950, RS0033969** (je gelesen): Gegenforderungen gegen den Zedenten vor der Zession (RS0032783), Aufrechnungsvereinbarung (RS0032855), Konkurs des Zedenten (RS0032905), Leistung an den Zessionar (RS0032820), Werkvertrag (RS0033950), Wechsel (RS0033969). Nicht modelliert.
* **§ 1443, OGH RS0033936** (`ECLI:AT:OGH0002:1978:RS0033936`, 1 Entscheidung, 1978): »Nach § 1443 ABGB kann der Einwand der Kompensation jedem Zessionar entgegengesetzt werden, der die Hypothek in Kenntnis der kompensablen Gegenforderung erworben hat […]«. Siehe Spannungen. **RS0033943** (`ECLI:AT:OGH0002:1936:RS0033943`, 1 Entscheidung, 1936): »Die Vorschrift des § 1443 ABGB bezieht sich nur auf die Aufrechnung von Gegenforderungen aus einem anderen Grunde, nicht auf Einwendungen aus demselben Rechtsgrunde […]«. Das Modell führt es (`selberRechtsgrund`).

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1440 Satz 1 nennt ‚ungleichartige oder bestimmte und unbestimmte Sachen‘; das Modell führt beides als Tatsachen (`gleichartig`, `bestimmtUndUnbestimmt`).
* § 1441 Satz 1 spricht von dem, ‚was dieser einem Dritten und der Dritte dem Schuldner zu zahlen hat‘; das Modell führt die Gegenseitigkeit als Gleichheit der Parteien (`gegenseitig`).
* § 1442 sagt nicht, was für den Fall gilt, dass die Abtretung dem Schuldner nie mitgeteilt wurde; das Modell führt Tage als Eingaben.

### § 1440 Satz 2: Zurückbehaltungsverbot entfällt bei zu erwartenden Gegenansprüchen
**Art:** Einschränkung

**Wortlaut:** § 1440 „Eigenmächtig oder listig entzogene, entlehnte, in Verwahrung oder in Bestand genommene Stücke sind überhaupt kein Gegenstand der Zurückbehaltung oder der Kompensation.“ (`NOR12019186`)

**Rechtsprechung:** OGH RS0116433 (zuletzt 2022): »Deshalb muss § 1440 ABGB jedenfalls überall dort außer Betracht bleiben, wo von vornherein Ansprüche des Schuldners aus diesem Rechtsverhältnis zu erwarten sind […]«

**Modell:** Der Wortlaut kennt keine Ausnahme; die Rechtsprechung nimmt die Fälle aus, in denen von vornherein Gegenansprüche des Schuldners zu erwarten sind. Beide Lesarten sind als `Lesart1440` geführt (`herkunft_genannt`, `lesarten_1440_weichen_ab_bei_gegenanspruechen`).

### § 1440 Satz 2: Analogie bei gleich schwerer vorwerfbarer Handlung
**Art:** Ergänzung

**Wortlaut:** § 1440 „Eigenmächtig oder listig entzogene, entlehnte, in Verwahrung oder in Bestand genommene Stücke sind überhaupt kein Gegenstand der Zurückbehaltung oder der Kompensation.“ (`NOR12019186`)

**Rechtsprechung:** OGH RS0103256 (zuletzt 2022): »Analogie ist daher immer dann geboten, wenn die vorwerfbare Handlung an Gewicht den in der genannten Gesetzesstelle ausdrücklich genannten Fällen gleichkommt.«

**Modell:** Der Wortlaut zählt die Fälle auf; die Rechtsprechung erweitert das Verbot um gleich schwere vorwerfbare Handlungen. Beide Lesarten sind als `Lesart1440` geführt (`herkunft_sonst`).

### § 1442: Zeitpunkt der Kenntnis statt Zeitpunkt der Abtretung
**Art:** Ergänzung

**Wortlaut:** § 1442 „[…] so kann der Schuldner zwar die Forderung, welche er zur Zeit der Abtretung an den ersten Inhaber derselben hatte, so wie auch jene, die ihm gegen den letzten Inhaber zusteht, in Abrechnung bringen […]“ (`NOR12019188`)

**Rechtsprechung:** OGH RS0032902 (zuletzt 1981): »Für die Frage der Aufrechenbarkeit gegen eine zedierte Forderung ist nicht der Zeitpunkt der Abtretung maßgebend, sondern der Zeitpunkt, in dem der Übernehmer dem Schuldner bekannt wurde […]«

**Modell:** Der Wortlaut stellt auf die Zeit der Abtretung ab; die Rechtsprechung auf die Verständigung des Schuldners. Beide Lesarten sind als `Lesart1442` geführt (`lesarten_1442_weichen_ab_gdw`).

### § 1443: Kenntnis des Zessionars statt Bekanntmachung
**Art:** Ergänzung

**Wortlaut:** § 1443 „[…] nur dann entgegen gesetzt werden, wenn die Gegenforderung ebenfalls und zwar bey der Forderung selbst eingetragen, oder dem Cessionar bey Uebernehmung der letztern bekannt gemacht worden ist.“ (`NOR12019189`)

**Rechtsprechung:** OGH RS0033936 (1978): »Nach § 1443 ABGB kann der Einwand der Kompensation jedem Zessionar entgegengesetzt werden, der die Hypothek in Kenntnis der kompensablen Gegenforderung erworben hat […]«

**Modell:** Der Wortlaut verlangt Eintragung oder Bekanntmachung bei der Übernahme; die Rechtsprechung lässt die bloße Kenntnis des Zessionars genügen. Beide Lesarten sind als `Lesart1443` geführt (`lesarten_1443_weichen_bei_kenntnis_ab`).

## Befunde

* **§ 1440 Satz 1: Ungleichartige sowie bestimmte und unbestimmte Sachen lassen sich nicht aufheben (`satz1_noetig`).**
* **§ 1440 Satz 2: Nach dem Wortlaut sind entzogene, entlehnte, verwahrte und in Bestand genommene Stücke immer gesperrt; nach der Rechtsprechung nicht bei zu erwartenden Gegenansprüchen, dafür auch bei gleich schwerer vorwerfbarer Handlung (`herkunft_genannt`, `herkunft_sonst`, `vertragsausschluss_sperrt`).**
* **§ 1441: Die Aufrechnung mit der Forderung eines Dritten ist nicht möglich, wohl aber, wenn die Forderung auf den Schuldner übergegangen ist; zwischen verschiedenen Staatskassen ist sie verboten (`dritter_nicht_gegenseitig`, `forderung_gegen_dritten_nicht_gegenseitig`, `uebergang_stellt_gegenseitigkeit_her`, `staatskassenVerbot_gdw`).**
* **§ 1442: Gegen den Zwischeninhaber nie, gegen den letzten Inhaber immer, gegen den ersten Inhaber nach dem Wortlaut bei Entstehung bis zur Abtretung, nach der Rechtsprechung bis zur Verständigung (`zwischeninhaber_nie`, `letzter_inhaber_immer`, `erster_wortlaut_gdw`, `lesarten_1442_weichen_ab_gdw`).**
* **§ 1443: Bei einverleibter Forderung ist die Aufrechnung dem Zessionar nur bei Eintragung oder Bekanntmachung entgegenzusetzen; nach der Rechtsprechung genügt Kenntnis; ohne Einverleibung oder bei gleichem Rechtsgrund trifft die Norm keine Aussage (`nicht_erfasst_1443`, `eintragung_noetig`, `lesarten_1443_weichen_bei_kenntnis_ab`).**
* **Nicht-Leerheit:** `grenzen_beispiele` erreicht jeden Ausgang.

**Annahmen:** (1) Alle Tatsachen sind Eingaben. (2) Der vertragliche Ausschluss der Aufrechnung gilt in beiden Lesarten (RS0018102 spricht nur von der Sittenwidrigkeit; der Wortlaut hindert Vereinbarungen nicht). (3) Parteien sind Zahlen; zwei Forderungen sind gegenseitig, wenn der Gläubiger der einen der Schuldner der anderen ist und umgekehrt. (4) Staatskassen sind Zahlen; verschieden sind Kassen mit verschiedenen Zahlen. (5) Tage in § 1442 sind Zahlen; eine am Tag der Abtretung oder der Verständigung entstandene Forderung gilt als bis dahin entstanden (Annahme zur Grenze: der Wortlaut ‚zur Zeit der Abtretung‘ und die Wendung der Rechtsprechung ‚nach der Verständigung entstanden‘ lassen den Tag selbst offen). (6) Bei § 1443 steht ‚offen‘ für: Die Norm trifft keine Aussage (nicht einverleibt oder gleicher Rechtsgrund).

## Nicht modelliert

* § 1440: Die Einrede als Verfahrensvoraussetzung (RS0033798, RS0033996), die Barkaution (RS0011282), Wohnungsdienstbarkeiten (RS0110471), § 19 RAO (RS0110833), das Zurückbehaltungsrecht, die übrigen 68 nicht abgefragten Treffer.
* § 1441: Die Bundesschatz-Rechtsprechung (RS0033972, RS0105222), Gesellschaft bürgerlichen Rechts (RS0022140, RS0022145), Zwangsverwaltung (RS0119979), Pfändung (RS0003936), Haftpflichtversicherer (RS0031631), der 1 nicht abgefragte Treffer.
* § 1442: Bedingt entstandene Forderungen (RS0032790), Forderungen vor der Zession (RS0032783), Aufrechnungsvereinbarung (RS0032855), Konkurs (RS0032905), Leistung an den Zessionar (RS0032820), Werkvertrag (RS0033950), Wechsel (RS0033969), Verwahrung (RS0034000), die 2 nicht abgefragten Treffer.
* § 1443: Einwendungen aus demselben Rechtsgrund sind nur als ‚keine Aussage‘ geführt (RS0033943); die Löschungsklage (RS0033936).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1440–1443 ABGB, OGH RS0116433, RS0103256, RS0033918, RS0018102 | `satz1_noetig`, `herkunft_genannt`, `herkunft_sonst`, `lesarten_1440_weichen_ab_bei_gegenanspruechen`

namespace AustrianLawLean.ABGB.AufrechnungGrenzen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 1440 ABGB: Ungleichartiges und gesperrte Stücke -/

/-- Woher stammt die Sache? (§ 1440 Satz 2) -/
inductive Herkunft where
  /-- Eigenmächtig oder listig entzogen (RS0033918: auch veruntreut). -/
  | entzogen
  /-- Entlehnt. -/
  | entlehnt
  /-- In Verwahrung genommen. -/
  | verwahrt
  /-- In Bestand genommen. -/
  | inBestand
  /-- Keiner der genannten Fälle. -/
  | sonst
  deriving DecidableEq, Repr

/-- Wie § 1440 Satz 2 gelesen wird. -/
inductive Lesart1440 where
  /-- Nur der Wortlaut. -/
  | wortlaut
  /-- Mit der Rechtsprechung: Ausnahme bei zu erwartenden Gegenansprüchen (RS0116433), Analogie bei gleich schwerer Handlung (RS0103256). -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Die Lage nach § 1440. Keine Voreinstellungen. -/
structure Lage1440 where
  /-- Die Forderungen sind gleichartig. -/
  gleichartig : Bool
  /-- Eine Forderung geht auf eine bestimmte, die andere auf eine unbestimmte Sache. -/
  bestimmtUndUnbestimmt : Bool
  /-- Woher die Sache stammt. -/
  herkunft : Herkunft
  /-- Es sind von vornherein Gegenansprüche des Schuldners aus dem Rechtsverhältnis zu erwarten (RS0116433). -/
  gegenanspruecheErwartbar : Bool
  /-- Die vorwerfbare Handlung kommt an Gewicht den genannten Fällen gleich (RS0103256). -/
  vorwerfbarGleichesGewicht : Bool
  /-- Die Aufrechnung ist vertraglich ausgeschlossen (RS0018102). -/
  vertragsausschluss : Bool
  deriving DecidableEq, Repr

/-- § 1440 Satz 1: Gleichartig und nicht bestimmt gegen unbestimmt. -/
def Lage1440.satz1 (a : Lage1440) : Bool := a.gleichartig && !a.bestimmtUndUnbestimmt

/-- Ist die Sache ein im Gesetz genannter Fall? -/
def Herkunft.genannt : Herkunft → Bool
  | .sonst => false
  | _ => true

/-- § 1440 Satz 2: Ist das Stück von Zurückbehaltung und Kompensation ausgeschlossen? -/
def Lage1440.stueckeGesperrt (l : Lesart1440) (a : Lage1440) : Bool :=
  match l with
  | .wortlaut => a.herkunft.genannt
  | .mitRechtsprechung =>
      (a.herkunft.genannt && !a.gegenanspruecheErwartbar) || (!a.herkunft.genannt && a.vorwerfbarGleichesGewicht)

/-- Lässt sich aufrechnen? Satz 1, Satz 2 und kein vertraglicher Ausschluss. -/
def Lage1440.aufrechenbar (l : Lesart1440) (a : Lage1440) : Bool :=
  a.satz1 && !a.stueckeGesperrt l && !a.vertragsausschluss

/-- Ein Fall ohne Hindernis. -/
def beispiel1440 : Lage1440 :=
  { gleichartig := true, bestimmtUndUnbestimmt := false, herkunft := .sonst, gegenanspruecheErwartbar := false,
    vorwerfbarGleichesGewicht := false, vertragsausschluss := false }

/-- **Befund (§ 1440 Satz 1):** Ohne Gleichartigkeit oder bei bestimmt gegen unbestimmt ist die Aufrechnung nach keiner Lesart möglich; sonst ist sie es. -/
theorem satz1_noetig (l : Lesart1440) :
    beispiel1440.aufrechenbar l = true ∧
    { beispiel1440 with gleichartig := false }.aufrechenbar l = false ∧
    { beispiel1440 with bestimmtUndUnbestimmt := true }.aufrechenbar l = false := by
  cases l <;> decide

/-- **Befund (§ 1440 Satz 2, Lesarten):** Bei einem genannten Fall ist das Stück nach dem Wortlaut stets gesperrt, nach der Rechtsprechung nur ohne erwartbare Gegenansprüche. -/
theorem herkunft_genannt (a : Lage1440) (h : a.herkunft.genannt = true) :
    a.stueckeGesperrt .wortlaut = true ∧ a.stueckeGesperrt .mitRechtsprechung = !a.gegenanspruecheErwartbar := by
  simp [Lage1440.stueckeGesperrt, h]

/-- **Befund (§ 1440 Satz 2, Lesarten):** Bei keinem genannten Fall ist das Stück nach dem Wortlaut nie gesperrt, nach der Rechtsprechung bei gleich schwerer vorwerfbarer Handlung. -/
theorem herkunft_sonst (a : Lage1440) (h : a.herkunft = .sonst) :
    a.stueckeGesperrt .wortlaut = false ∧ a.stueckeGesperrt .mitRechtsprechung = a.vorwerfbarGleichesGewicht := by
  simp [Lage1440.stueckeGesperrt, h, Herkunft.genannt]

/-- **Befund (Lesarten zu § 1440 Satz 2):** Bei einem entliehenen Stück mit erwartbaren Gegenansprüchen ist die Aufrechnung nur nach der Rechtsprechung möglich. -/
theorem lesarten_1440_weichen_ab_bei_gegenanspruechen :
    { beispiel1440 with herkunft := .entlehnt, gegenanspruecheErwartbar := true }.aufrechenbar .wortlaut = false ∧
    { beispiel1440 with herkunft := .entlehnt, gegenanspruecheErwartbar := true }.aufrechenbar .mitRechtsprechung = true := by
  decide

/-- **Befund (RS0018102):** Ein vertraglicher Ausschluss der Aufrechnung sperrt in beiden Lesarten. -/
theorem vertragsausschluss_sperrt (l : Lesart1440) (a : Lage1440) (h : a.vertragsausschluss = true) :
    a.aufrechenbar l = false := by
  simp [Lage1440.aufrechenbar, h]

/-! ## § 1441 ABGB: Gegenseitigkeit und Staatskassen -/

/-- Eine Forderung zwischen zwei Parteien (Zahlen). -/
structure Forderung where
  /-- Der Gläubiger. -/
  glaeubiger : Nat
  /-- Der Schuldner. -/
  schuldner : Nat
  deriving DecidableEq, Repr

/-- Die Forderung geht auf einen neuen Gläubiger über. -/
def Forderung.uebertragen (f : Forderung) (neu : Nat) : Forderung := { f with glaeubiger := neu }

/-- Gegenseitig zusammentreffen: Der Gläubiger der Gegenforderung ist der Schuldner der Hauptforderung und umgekehrt. -/
def gegenseitig (haupt gegen : Forderung) : Bool :=
  gegen.glaeubiger == haupt.schuldner && gegen.schuldner == haupt.glaeubiger

/-- **Befund (§ 1441 Satz 1):** Die Forderung eines Dritten (Gläubiger `d`) gegen den Gläubiger `g` der Hauptforderung kann der Schuldner `s` nicht aufrechnen. -/
theorem dritter_nicht_gegenseitig (g s d : Nat) (h : d ≠ s) : gegenseitig ⟨g, s⟩ ⟨d, g⟩ = false := by
  simp [gegenseitig, h]

/-- **Befund (§ 1441 Satz 1):** Die Forderung des Schuldners `s` gegen einen Dritten `d` kann er seinem Gläubiger `g` nicht in Aufrechnung bringen. -/
theorem forderung_gegen_dritten_nicht_gegenseitig (g s d : Nat) (h : d ≠ g) : gegenseitig ⟨g, s⟩ ⟨s, d⟩ = false := by
  simp [gegenseitig, h]

/-- **Befund (RS0033791):** Geht die Gegenforderung des Dritten auf den Schuldner über, ist die Gegenseitigkeit hergestellt. -/
theorem uebergang_stellt_gegenseitigkeit_her (g s d : Nat) :
    gegenseitig ⟨g, s⟩ (Forderung.uebertragen ⟨d, g⟩ s) = true := by
  simp [gegenseitig, Forderung.uebertragen]

/-- § 1441 Satz 2: Eine Summe bei einer Staatskasse kann nicht gegen eine Zahlung an eine andere Staatskasse abgerechnet werden. -/
def staatskassenVerbot (forderungsKasse zahlungsKasse : Nat) : Bool := forderungsKasse != zahlungsKasse

/-- **Befund (§ 1441 Satz 2):** Das Verbot besteht genau bei verschiedenen Kassen. -/
theorem staatskassenVerbot_gdw (a b : Nat) : staatskassenVerbot a b = true ↔ a ≠ b := by
  simp [staatskassenVerbot]

/-! ## § 1442 ABGB: Zessionskette -/

/-- Gegen wen in der Kette richtet sich die Forderung des Schuldners? -/
inductive Inhaber where
  /-- Gegen den ersten Inhaber. -/
  | erster
  /-- Gegen einen Zwischeninhaber. -/
  | zwischen
  /-- Gegen den letzten Inhaber. -/
  | letzter
  deriving DecidableEq, Repr

/-- Wie § 1442 gelesen wird. -/
inductive Lesart1442 where
  /-- Nur der Wortlaut: ‚zur Zeit der Abtretung‘. -/
  | wortlaut
  /-- Mit der Rechtsprechung: Zeitpunkt der Verständigung des Schuldners (RS0032902, RS0032787). -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Die Lage nach § 1442. Keine Voreinstellungen. -/
structure Lage1442 where
  /-- Gegen wen die Forderung des Schuldners geht. -/
  gegen : Inhaber
  /-- Tag der Entstehung der Forderung. -/
  entstehungstag : Nat
  /-- Tag der Abtretung. -/
  abtretungstag : Nat
  /-- Tag, an dem der Schuldner von der Abtretung verständigt wurde. -/
  verstaendigungstag : Nat
  deriving DecidableEq, Repr

/-- § 1442: Kann der Schuldner die Forderung in Abrechnung bringen? -/
def Lage1442.abrechenbar (l : Lesart1442) (a : Lage1442) : Bool :=
  match a.gegen with
  | .zwischen => false
  | .letzter => true
  | .erster =>
      match l with
      | .wortlaut => decide (a.entstehungstag ≤ a.abtretungstag)
      | .mitRechtsprechung => decide (a.entstehungstag ≤ a.verstaendigungstag)

/-- **Befund (§ 1442):** Eine Forderung an einen Zwischeninhaber kann nach keiner Lesart abgerechnet werden. -/
theorem zwischeninhaber_nie (l : Lesart1442) (a : Lage1442) (h : a.gegen = .zwischen) : a.abrechenbar l = false := by
  simp [Lage1442.abrechenbar, h]

/-- **Befund (§ 1442):** Eine Forderung gegen den letzten Inhaber kann nach jeder Lesart abgerechnet werden. -/
theorem letzter_inhaber_immer (l : Lesart1442) (a : Lage1442) (h : a.gegen = .letzter) : a.abrechenbar l = true := by
  simp [Lage1442.abrechenbar, h]

/-- **Befund (§ 1442, Wortlaut, Grenze):** Gegen den ersten Inhaber ist nach dem Wortlaut abrechenbar, was bis zum Tag der Abtretung entstanden ist. -/
theorem erster_wortlaut_gdw (a : Lage1442) (h : a.gegen = .erster) :
    a.abrechenbar .wortlaut = true ↔ a.entstehungstag ≤ a.abtretungstag := by
  simp [Lage1442.abrechenbar, h]

/-- **Befund (Lesarten zu § 1442):** Gegen den ersten Inhaber weichen die Lesarten genau dann ab, wenn die Forderung nach der Abtretung, aber nicht nach der Verständigung entstanden ist (bei Verständigung nicht vor der Abtretung). -/
theorem lesarten_1442_weichen_ab_gdw (a : Lage1442) (h : a.gegen = .erster) (hv : a.abtretungstag ≤ a.verstaendigungstag) :
    a.abrechenbar .wortlaut ≠ a.abrechenbar .mitRechtsprechung ↔
      a.abtretungstag < a.entstehungstag ∧ a.entstehungstag ≤ a.verstaendigungstag := by
  simp only [Lage1442.abrechenbar, h]
  by_cases h1 : a.entstehungstag ≤ a.abtretungstag <;> by_cases h2 : a.entstehungstag ≤ a.verstaendigungstag <;> simp [h1, h2] <;> omega

/-! ## § 1443 ABGB: Einverleibte Forderung und Zessionar -/

/-- Wie § 1443 gelesen wird. -/
inductive Lesart1443 where
  /-- Nur der Wortlaut: Eintragung oder Bekanntmachung. -/
  | wortlaut
  /-- Mit der Rechtsprechung: auch Kenntnis des Zessionars (RS0033936). -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Die Lage nach § 1443. Keine Voreinstellungen. -/
structure Lage1443 where
  /-- Die Forderung ist den öffentlichen Büchern einverleibt. -/
  einverleibt : Bool
  /-- Die Gegenforderung ist bei der Forderung selbst eingetragen. -/
  gegenforderungEingetragen : Bool
  /-- Die Gegenforderung wurde dem Zessionar bei der Übernahme bekannt gemacht. -/
  bekanntGemacht : Bool
  /-- Der Zessionar hat die Forderung in Kenntnis der Gegenforderung erworben (ohne Bekanntmachung). -/
  inKenntnisErworben : Bool
  /-- Die Einwendung stammt aus demselben Rechtsgrund (RS0033943). -/
  selberRechtsgrund : Bool
  deriving DecidableEq, Repr

/-- § 1443: Kann die Einwendung der Compensation dem Zessionar entgegengesetzt werden? `offen` heißt: Die Norm trifft keine Aussage (nicht einverleibt oder gleicher Rechtsgrund). -/
def Lage1443.einwendbar (l : Lesart1443) (a : Lage1443) : Wertung :=
  if !a.einverleibt || a.selberRechtsgrund then .offen
  else
    Wertung.ofBool
      (a.gegenforderungEingetragen || a.bekanntGemacht ||
        (match l with
         | .wortlaut => false
         | .mitRechtsprechung => a.inKenntnisErworben))

/-- Ein Fall mit einverleibter Forderung ohne Eintragung, Bekanntmachung oder Kenntnis. -/
def beispiel1443 : Lage1443 :=
  { einverleibt := true, gegenforderungEingetragen := false, bekanntGemacht := false, inKenntnisErworben := false,
    selberRechtsgrund := false }

/-- **Befund (§ 1443):** Ist die Forderung nicht einverleibt oder stammt die Einwendung aus demselben Rechtsgrund, trifft § 1443 keine Aussage. -/
theorem nicht_erfasst_1443 (l : Lesart1443) :
    { beispiel1443 with einverleibt := false }.einwendbar l = .offen ∧ { beispiel1443 with selberRechtsgrund := true }.einwendbar l = .offen := by
  cases l <;> decide

/-- **Befund (§ 1443):** Bei einverleibter Forderung ist ohne Eintragung, Bekanntmachung (und Kenntnis) die Einwendung nicht möglich; mit Eintragung oder Bekanntmachung möglich. -/
theorem eintragung_noetig (l : Lesart1443) :
    beispiel1443.einwendbar l = .nein ∧
    { beispiel1443 with gegenforderungEingetragen := true }.einwendbar l = .ja ∧
    { beispiel1443 with bekanntGemacht := true }.einwendbar l = .ja := by
  cases l <;> decide

/-- **Befund (Lesarten zu § 1443):** Hat der Zessionar bloß Kenntnis, ist die Einwendung nach dem Wortlaut nicht möglich, nach der Rechtsprechung schon. -/
theorem lesarten_1443_weichen_bei_kenntnis_ab :
    { beispiel1443 with inKenntnisErworben := true }.einwendbar .wortlaut = .nein ∧
    { beispiel1443 with inKenntnisErworben := true }.einwendbar .mitRechtsprechung = .ja := by
  decide

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang kommt vor. -/
theorem grenzen_beispiele :
    beispiel1440.aufrechenbar .wortlaut = true ∧ { beispiel1440 with herkunft := .verwahrt }.aufrechenbar .wortlaut = false ∧
    { beispiel1440 with vorwerfbarGleichesGewicht := true }.aufrechenbar .mitRechtsprechung = false ∧
    { beispiel1440 with vertragsausschluss := true }.aufrechenbar .wortlaut = false ∧
    gegenseitig ⟨1, 2⟩ ⟨2, 1⟩ = true ∧ gegenseitig ⟨1, 2⟩ ⟨3, 1⟩ = false ∧ staatskassenVerbot 1 2 = true ∧ staatskassenVerbot 1 1 = false ∧
    ({ gegen := .erster, entstehungstag := 5, abtretungstag := 3, verstaendigungstag := 8 } : Lage1442).abrechenbar .wortlaut = false ∧
    ({ gegen := .erster, entstehungstag := 5, abtretungstag := 3, verstaendigungstag := 8 } : Lage1442).abrechenbar .mitRechtsprechung = true ∧
    beispiel1443.einwendbar .wortlaut = .nein := by
  decide

end AustrianLawLean.ABGB.AufrechnungGrenzen
