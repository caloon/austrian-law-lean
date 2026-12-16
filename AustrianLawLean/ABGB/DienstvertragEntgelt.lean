import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Dienstvertrag: Fälligkeit des Entgelts, Vorschuss und Entgelt bei verhinderter Dienstleistung (§§ 1154, 1154a, 1155 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1154 (`NOR12018883`, Überschrift „Anspruch auf das Entgelt“), § 1154a (`NOR12018884`) und § 1155 (`NOR40221526`), im Sechsundzwanzigsten Hauptstück ‚Von Verträgen über Dienstleistungen‘, Abschnitt ‚1. Dienstvertrag‘. Die Entgeltfortzahlung bei Krankheit (§§ 1154b, 1156) steht in `ABGB.DienstvertragVerhinderung`, die Beendigung in `ABGB.DienstvertragAufloesung`. Das Gegenstück beim Werkvertrag ist § 1168 Abs 1 (siehe `KSchG.Werkleistungen`).

Zitate:
* **§ 1154 ABGB:** „(1) Wenn nichts anderes vereinbart oder bei Diensten der betreffenden Art üblich ist, ist das Entgelt nach Leistung der Dienste zu entrichten. (2) Ist das Entgelt nach Monaten oder kürzeren Zeiträumen bemessen, so ist es am Schlusse des einzelnen Zeitraumes; ist es nach längeren Zeiträumen bemessen, am Schlusse eines jeden Kalendermonats zu entrichten. Ein nach Stunden, nach Stück oder Einzelleistungen bemessenes Entgelt ist für die schon vollendeten Leistungen am Schlusse einer jeden Kalenderwoche, wenn es sich jedoch um Dienste höherer Art handelt, am Schlusse eines jeden Kalendermonats zu entrichten. (3) In jedem Falle wird das bereits verdiente Entgelt mit der Beendigung des Dienstverhältnisses fällig.“
* **§ 1154a ABGB:** „Der nach Stück oder Einzelleistungen entlohnte Dienstnehmer kann einen den geleisteten Diensten und seinen Auslagen entsprechenden Vorschuß vor Fälligkeit des Entgelts verlangen.“
* **§ 1155 ABGB:** „(1) Auch für Dienstleistungen, die nicht zustande gekommen sind, gebührt dem Dienstnehmer das Entgelt, wenn er zur Leistung bereit war und durch Umstände, die auf Seite des Dienstgebers liegen, daran verhindert worden ist; er muß sich jedoch anrechnen, was er infolge Unterbleibens der Dienstleistung erspart oder durch anderweitige Verwendung erworben oder zu erwerben absichtlich versäumt hat. (2) Wurde er infolge solcher Umstände durch Zeitverlust bei der Dienstleistung verkürzt, so gebührt ihm angemessene Entschädigung.“ Die Abs 3 und 4 sind nach der Anmerkung des RIS mit Ablauf des 31. 12. 2020 außer Kraft getreten.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1154 (45 Treffer), § 1154a (6 Treffer, alle gelesen) und § 1155 (92 Treffer): jeweils die ersten zehn gelesen (einige nur im Anfang), die übrigen nicht abgefragt. Nicht abgefragt: VwGH und VfGH.
* **§ 1154, OGH RS0020176** (`ECLI:AT:OGH0002:1994:RS0020176`, zuletzt 8 ObA 70/19f): »Für die Zahlung des Entgeltes aus früheren Lohnperioden ist der Arbeitgeber vorleistungspflichtig. Der Arbeitnehmer ist berechtigt, seine Arbeitsleistung solange zurückzuhalten, bis der Arbeitgeber den bereits fällig gewordenen Lohnrückstand gezahlt hat.« **RS0021402** (`ECLI:AT:OGH0002:1987:RS0021402`): »Die Verpflichtung des Arbeitgebers zur Zahlung des Arbeitsentgelts ist nach der Verkehrssitte eine Holschuld.« **RS0020103** (`ECLI:AT:OGH0002:1960:RS0020103`): Ansprüche auf die Differenz zwischen bezahltem und angemessenem Entgelt seien Lohnansprüche und keine Bereicherungsansprüche (Anfang des Rechtssatzes). **RS0027862** (`ECLI:AT:OGH0002:1993:RS0027862`): Der wichtigste Anspruch des Arbeitnehmers im Rahmen der synallagmatischen Beziehung sei der auf das Entgelt (Anfang des Rechtssatzes).
* **§ 1154a, OGH RS0021417** (`ECLI:AT:OGH0002:1981:RS0021417`, zuletzt über 2025): »Von einem Vorschuss wird auch gesprochen, wenn ein Werklohn vor dem üblichen Fälligkeitstermin des § 1170 ABGB zu leisten ist.« **RS0021435** (`ECLI:AT:OGH0002:1991:RS0021435`): »Mangels einer besonderen Vereinbarung tritt bei Beendigung des Arbeitsverhältnisses die Fälligkeit des gesamten noch aushaftenden (Lohnvorschusses) Vorschusses ein.« **RS0021411** (`ECLI:AT:OGH0002:1991:RS0021411`): Wird der Vorschuss nicht bestimmungsgemäß verwendet, ist der Empfänger nach § 1435 ABGB zur Rückzahlung verpflichtet.
* **§ 1155, OGH RS0021428** (`ECLI:AT:OGH0002:1980:RS0021428`, zuletzt über 2024): »Für den Entgeltanspruch des Dienstnehmers nach § 1155 ABGB ist allein entscheidend, ob er zur Leistung bereit war und durch Umstände, die auf Seiten des Dienstgebers lagen, daran verhindert worden ist.« **RS0021543** (`ECLI:AT:OGH0002:1975:RS0021543`): »Die anzurechnende Ersparnis oder den anrechnungspflichtigen Erwerb muß der Dienstgeber behaupten und beweisen«. **RS0126226** (`ECLI:AT:OGH0002:2010:RS0126226`): In anderen Dienstverhältnissen tatsächlich verdientes Entgelt sei ungeachtet der Motive für den Annahmeverzug des Dienstgebers anzurechnen, außer wenn der Einwand rechtsmissbräuchlich erhoben wird (Wortlaut gekürzt). **RS0118917** (`ECLI:AT:OGH0002:2004:RS0118917`): Selbst bei vorsätzlicher Verhinderung der Arbeitsleistung durch den Arbeitgeber sei ein tatsächlich bezogenes Entgelt anzurechnen (Anfang des Rechtssatzes).
* **§ 1155, OGH RS0021631** (`ECLI:AT:OGH0002:1987:RS0021631`, zuletzt 8 ObA 58/23x): Zur Sphäre des Arbeitgebers gehörten alle die Dienstverhinderung auslösenden Ereignisse, welche unter anderem sein Unternehmen, Organisation und Ablauf des Betriebes, die Zufuhr von Betriebsmitteln, die Auftragslage und »die rechtliche Zulässigkeit der betrieblichen und unternehmerischen Tätigkeit« betreffen, auch Fälle höherer Gewalt, soweit nur das Unternehmen, nicht die Allgemeinheit berührt ist (Wortlaut gekürzt). **RS0021583** (`ECLI:AT:OGH0002:1981:RS0021583`): Wenn der Arbeitgeber die Dienste willkürlich und erkennbar endgültig nicht zulässt, ist der Arbeitnehmer nicht mehr zur jederzeitigen Arbeitsbereitschaft verpflichtet (Anfang des Rechtssatzes). **RS0113094** und **RS0113095** (1999) betreffen den vorläufigen Weiterbestand nach einer Kündigungsanfechtungsklage (nicht modelliert).

## Spannungen

**Wortlautfragen ohne Rechtssatz, die das Modell offenlässt oder nach dem Wortlaut entscheidet** (nicht als Spannung geführt):
* § 1154 Abs 2 nennt „Kalenderwoche“, „Kalendermonat“ und „Dienste höherer Art“, ohne sie zu bestimmen. Das Modell führt die Bemessung und die höhere Art als Eingaben und für den Kalendermonat das Datum des letzten Tages (`schlussKalendermonat`); ein Wochenende am Fristende (Grundlagen.Fristende) ist nicht modelliert.
* § 1154 Abs 1 und Abs 2 verhalten sich zueinander wie Regel (Entgelt nach Leistung) und Ausformung für bemessene Entgelte. Das Modell führt Abs 1 nur für ein nicht bemessenes Entgelt (`unbemessen`), Abs 2 für bemessenes.
* § 1154a nennt den Vorschuss „den geleisteten Diensten und seinen Auslagen entsprechend“; ob bereits gezahlte Beträge abzuziehen sind, sagt der Wortlaut nicht. Das Modell rechnet den Vorschuss als Wert der geleisteten Dienste plus Auslagen und zieht nichts ab.
* § 1155 Abs 1: Was „Umstände, die auf Seite des Dienstgebers liegen“ sind, sagt der Wortlaut nicht; RS0021631 beschreibt die Sphäre. Das Modell führt die Zurechnung als Wertung.
* § 1155 Abs 1: „zu erwerben absichtlich versäumt“ zählt der Wortlaut zur Anrechnung; das Modell nimmt den Betrag als Eingabe.

## Befunde

* **§ 1154: Das Entgelt ist ohne Abrede nach Leistung zu zahlen; bemessene Entgelte sind nach Monat oder kürzerem Zeitraum am Zeitraumende, nach längerem Zeitraum am Monatsende, nach Stunde, Stück oder Einzelleistung wöchentlich oder bei höheren Diensten monatlich fällig; verdientes Entgelt wird mit der Beendigung in jedem Fall fällig, der Monatsletzte ist nie vor dem Leistungstag (`faelligkeit_unbemessen`, `faelligkeit_zeitraum`, `faelligkeit_stueck`, `faellig_spaetestens_bei_beendigung`, `schlusstag_nicht_vor_leistungstag`).**
* **§ 1154a: Der nach Stück oder Einzelleistung entlohnte Dienstnehmer kann vor Fälligkeit einen Vorschuss in Höhe des Werts der Dienste und der Auslagen verlangen; wer anders entlohnt wird oder dessen Entgelt schon fällig ist, hat keinen Vorschussanspruch nach § 1154a (`vorschuss_stueck`, `vorschuss_nur_bei_stueck_vor_faelligkeit`).**
* **§ 1155: Der Dienstnehmer behält das Entgelt für ausgefallene Dienste, wenn er bereit war und die Verhinderung aus der Sphäre des Dienstgebers stammt, vermindert um Ersparnis, anderweitigen und absichtlich versäumten Erwerb, aber nie unter null und nie über das Entgelt; war er nicht bereit, besteht der Anspruch nie, auch wenn die Sphärenfrage offen ist (`anspruch_nie_ueber_entgelt`, `anrechnung_zehrt_auf`, `nicht_bereit_kein_anspruch`, `offene_sphaere_bleibt_offen`, `entschaedigung_zeitverlust`).**

**Annahmen:** (1) Alle Tatsachen (Bemessung, Vereinbarung oder Üblichkeit, Beendigung, Bereitschaft, Beträge) sind Eingaben; Geld in ganzen Cent. (2) Die Zurechnung zur Sphäre des Dienstgebers ist eine Wertung (`ja`, `nein`, `offen`). (3) Die Anrechnung ist nach unten bei null abgeschnitten (natürliche Subtraktion). (4) Tage sind fortlaufend gezählte Kalendertage, für die Beendigung als Zahl; Daten sind gültige Kalendertage. (5) Ob Abs 2 des § 1155 („infolge solcher Umstände“) die Bereitschaft verlangt, sagt der Wortlaut nicht; das Modell verlangt nur die Dienstgebersphäre und den Zeitverlust.

## Nicht modelliert

* § 1154: Entgeltbestandteile, Verfall und Verjährung (KV, § 1162d für die Entlassung), Zurückbehaltungsrecht (RS0020176), Gleichbehandlung, Ist-Lohn-Klauseln und Mindestlohn; die Zwingendstellung des Abs 3 durch § 1164 steht in `ABGB.DienstvertragPflichten`.
* § 1154a: Rückzahlung und Aufrechnung von Vorschüssen (RS0021411, RS0021435), Fälligkeit bei Beendigung.
* § 1155: Die Höhe der „angemessene Entschädigung“ nach Abs 2, die Beweislast der Anrechnung (RS0021543), Annahmeverzug bei Betriebsstörungen im Einzelnen, Kurzarbeit und Stilllegung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1154–1155 ABGB | `faellig_spaetestens_bei_beendigung`, `schlusstag_nicht_vor_leistungstag`, `vorschuss_nur_bei_stueck_vor_faelligkeit`, `anspruch_nie_ueber_entgelt`

namespace AustrianLawLean.ABGB.DienstvertragEntgelt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Fälligkeit des Entgelts (§ 1154) -/

/-- Bemessung des Entgelts nach § 1154 Abs 2. -/
inductive Bemessung where
  /-- Das Entgelt ist nicht nach einem Zeitraum oder einer Leistung bemessen (Abs 1). -/
  | unbemessen
  /-- „nach Monaten oder kürzeren Zeiträumen bemessen“. -/
  | monatOderKuerzer
  /-- „nach längeren Zeiträumen bemessen“. -/
  | laenger
  /-- „nach Stunden, nach Stück oder Einzelleistungen bemessen“; `hoehereArt`: „Dienste höherer Art“. -/
  | stundeStueckEinzel (hoehereArt : Bool)
  deriving DecidableEq, Repr

/-- Zeitpunkt der Fälligkeit nach § 1154. -/
inductive Faelligkeit where
  /-- Abweichend vereinbart oder üblich; die gesetzliche Regel greift nicht (Abs 1). -/
  | vereinbartOderUeblich
  /-- „nach Leistung der Dienste“ (Abs 1). -/
  | nachLeistung
  /-- „am Schlusse des einzelnen Zeitraumes“ (Abs 2 Satz 1). -/
  | schlussDesZeitraums
  /-- „am Schlusse eines jeden Kalendermonats“ (Abs 2). -/
  | schlussKalendermonat
  /-- „am Schlusse einer jeden Kalenderwoche“ (Abs 2 Satz 2). -/
  | schlussKalenderwoche
  deriving DecidableEq, Repr

/-- § 1154 Abs 1 und 2: Ist nichts anderes vereinbart und nichts anderes üblich, ist das Entgelt nach Leistung zu entrichten; ist es nach Monaten oder kürzeren Zeiträumen bemessen, am Schluss des Zeitraums, nach längeren Zeiträumen am Schluss jedes Kalendermonats, nach Stunden, Stück oder Einzelleistungen bemessen wöchentlich, bei Diensten höherer Art monatlich. -/
def faelligkeit1154 (abweichendOderUeblich : Bool) (b : Bemessung) : Faelligkeit :=
  if abweichendOderUeblich then .vereinbartOderUeblich
  else match b with
    | .unbemessen => .nachLeistung
    | .monatOderKuerzer => .schlussDesZeitraums
    | .laenger => .schlussKalendermonat
    | .stundeStueckEinzel hoehere => if hoehere then .schlussKalendermonat else .schlussKalenderwoche

/-- § 1154 Abs 3: „In jedem Falle“ wird das bereits verdiente Entgelt mit der Beendigung fällig; der spätere Termin der Abs 1 und 2 rückt auf den Tag der Beendigung vor. `regulaerTag` ist der Fälligkeitstag nach Abs 1 oder 2, `beendigungTag` der Tag der Beendigung (falls beendet), beide als fortlaufende Tageszahl. -/
def faelligkeitstag1154 (regulaerTag : Nat) (beendigungTag : Option Nat) : Nat :=
  match beendigungTag with
  | some e => min regulaerTag e
  | none => regulaerTag

/-- Der letzte Tag des Kalendermonats, in den der Tag `d` fällt („am Schlusse eines jeden Kalendermonats“). -/
def schlussKalendermonat (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- **Befund (§ 1154 Abs 1):** Ohne Abweichung und ohne Bemessung ist das Entgelt nach Leistung der Dienste zu entrichten. -/
theorem faelligkeit_unbemessen : faelligkeit1154 false .unbemessen = .nachLeistung := rfl

/-- **Befund (§ 1154 Abs 2):** Nach Monaten oder kürzeren Zeiträumen bemessen: Fälligkeit am Schluss des Zeitraums; nach längeren: am Schluss des Kalendermonats; eine Abweichung geht vor. -/
theorem faelligkeit_zeitraum :
    faelligkeit1154 false .monatOderKuerzer = .schlussDesZeitraums ∧ faelligkeit1154 false .laenger = .schlussKalendermonat ∧
    faelligkeit1154 true .laenger = .vereinbartOderUeblich := by
  decide

/-- **Befund (§ 1154 Abs 2 Satz 2):** Nach Stunden, Stück oder Einzelleistungen: wöchentlich, bei Diensten höherer Art monatlich. -/
theorem faelligkeit_stueck :
    faelligkeit1154 false (.stundeStueckEinzel false) = .schlussKalenderwoche ∧
    faelligkeit1154 false (.stundeStueckEinzel true) = .schlussKalendermonat := by
  decide

/-- **Befund (§ 1154 Abs 3):** Das verdiente Entgelt ist spätestens mit der Beendigung fällig, nie später. -/
theorem faellig_spaetestens_bei_beendigung (r e : Nat) : faelligkeitstag1154 r (some e) ≤ e := by
  simp only [faelligkeitstag1154]
  exact Nat.min_le_right r e

/-- **Befund (§ 1154 Abs 3):** Ohne Beendigung bleibt es beim regulären Tag; endet das Dienstverhältnis vor dem regulären Tag, ist der Tag der Beendigung maßgebend, danach der reguläre. -/
theorem faelligkeitstag_beendigung (r e : Nat) :
    faelligkeitstag1154 r none = r ∧ (e < r → faelligkeitstag1154 r (some e) = e) ∧ (r ≤ e → faelligkeitstag1154 r (some e) = r) := by
  refine ⟨rfl, fun h => ?_, fun h => ?_⟩ <;> simp [faelligkeitstag1154] <;> omega

/-- **Befund (§ 1154 Abs 2):** Der Schlusstag des Kalendermonats liegt nie vor dem Tag, in den die Leistung fällt, und ist ein gültiger Kalendertag. -/
theorem schlusstag_nicht_vor_leistungstag (d : Datum) (h : d.gueltig = true) :
    Datum.le d (schlussKalendermonat d) = true ∧ (schlussKalendermonat d).gueltig = true := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  have h5 : 1 ≤ Datum.tageImMonat d.jahr d.monat := by omega
  simp [Datum.le, Datum.gueltig, schlussKalendermonat, h1, h2, h5]
  exact decide_eq_true h4

/-- Beispiele (Grenzen): Der Kalendermonat endet im Februar 2027 am 28., im Februar 2028 (Schaltjahr) am 29., im April am 30. und im Dezember am 31. -/
theorem schlusstag_beispiele :
    schlussKalendermonat ⟨2027, 2, 10⟩ = ⟨2027, 2, 28⟩ ∧ schlussKalendermonat ⟨2028, 2, 1⟩ = ⟨2028, 2, 29⟩ ∧
    schlussKalendermonat ⟨2027, 4, 30⟩ = ⟨2027, 4, 30⟩ ∧ schlussKalendermonat ⟨2027, 12, 15⟩ = ⟨2027, 12, 31⟩ := by
  decide

/-! ## Vorschuss (§ 1154a) -/

/-- § 1154a: Der nach Stück oder Einzelleistungen entlohnte Dienstnehmer kann vor Fälligkeit des Entgelts einen Vorschuss in Höhe des Werts der geleisteten Dienste und seiner Auslagen verlangen (Cent). `none`: § 1154a gibt keinen Anspruch (ob anderweitig, bleibt offen). -/
def vorschuss1154a (stueckOderEinzelEntlohnt entgeltSchonFaellig : Bool) (wertDienstCent auslagenCent : Nat) : Option Nat :=
  if stueckOderEinzelEntlohnt && !entgeltSchonFaellig then some (wertDienstCent + auslagenCent) else none

/-- **Befund (§ 1154a):** Der Stücklohnempfänger kann vor Fälligkeit Dienste und Auslagen als Vorschuss verlangen. -/
theorem vorschuss_stueck (w a : Nat) : vorschuss1154a true false w a = some (w + a) := rfl

/-- **Befund (§ 1154a):** Ohne Stück- oder Einzelentlohnung oder nach Fälligkeit gibt § 1154a keinen Vorschussanspruch. -/
theorem vorschuss_nur_bei_stueck_vor_faelligkeit (s f : Bool) (w a : Nat) :
    vorschuss1154a s f w a ≠ none ↔ (s = true ∧ f = false) := by
  cases s <;> cases f <;> simp [vorschuss1154a]

/-! ## Entgelt bei verhinderter Dienstleistung (§ 1155) -/

/-- Ergebnis nach § 1155 Abs 1. -/
inductive Anspruch1155 where
  /-- Das Entgelt gebührt in dieser Höhe (Cent, nach Anrechnung). -/
  | betrag (cent : Nat)
  /-- Kein Anspruch nach § 1155 (der Dienstnehmer war nicht bereit oder die Sphäre ist verneint). -/
  | keinAnspruch
  /-- Die Zurechnung zur Sphäre des Dienstgebers ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1155 Abs 1: Der Dienstnehmer behält das Entgelt für nicht zustande gekommene Dienste, wenn er zur Leistung bereit war und durch Umstände auf Seite des Dienstgebers verhindert worden ist; er muss sich anrechnen, was er erspart, anderweitig erworben oder zu erwerben absichtlich versäumt hat (nie unter null). -/
def anspruch1155 (bereit : Bool) (sphaereDienstgeber : Wertung) (entgeltCent ersparnisCent erwerbCent versaeumtCent : Nat) : Anspruch1155 :=
  match (if bereit then sphaereDienstgeber else Wertung.nein) with
  | .ja => .betrag (entgeltCent - ersparnisCent - erwerbCent - versaeumtCent)
  | .nein => .keinAnspruch
  | .offen => .offen

/-- § 1155 Abs 2: Wurde der Dienstnehmer infolge von Umständen auf Seite des Dienstgebers durch Zeitverlust bei der Dienstleistung verkürzt, gebührt ihm angemessene Entschädigung (dem Grunde nach). -/
def entschaedigung1155 (sphaereDienstgeber : Wertung) (zeitverlust : Bool) : Wertung :=
  Wertung.und sphaereDienstgeber (Wertung.ofBool zeitverlust)

/-- **Befund (§ 1155 Abs 1):** Der Anspruch liegt nie über dem vereinbarten Entgelt. -/
theorem anspruch_nie_ueber_entgelt (b : Bool) (w : Wertung) (e s a v : Nat) :
    ∀ c, anspruch1155 b w e s a v = .betrag c → c ≤ e := by
  intro c h
  cases b <;> cases w <;> simp [anspruch1155] at h <;> omega

/-- **Befund (§ 1155 Abs 1):** Übersteigen Ersparnis und Erwerb zusammen das Entgelt, bleibt nichts übrig. -/
theorem anrechnung_zehrt_auf (e s a v : Nat) (h : e ≤ s + a) :
    anspruch1155 true .ja e s a v = .betrag 0 := by
  simp only [anspruch1155, ite_true]
  have : e - s - a - v = 0 := by omega
  rw [this]

/-- **Befund (§ 1155 Abs 1, Grenze):** Ohne Anrechnung gebührt das ganze Entgelt, mit einem Cent Ersparnis ein Cent weniger. -/
theorem entgelt_ohne_und_mit_ersparnis :
    anspruch1155 true .ja 100000 0 0 0 = .betrag 100000 ∧ anspruch1155 true .ja 100000 1 0 0 = .betrag 99999 := by
  decide

/-- **Befund (§ 1155 Abs 1):** War der Dienstnehmer nicht bereit, besteht kein Anspruch, gleich wie die Sphärenfrage steht (feststehend schlägt offen). -/
theorem nicht_bereit_kein_anspruch (w : Wertung) (e s a v : Nat) : anspruch1155 false w e s a v = .keinAnspruch := by
  cases w <;> rfl

/-- **Befund (§ 1155 Abs 1):** War er bereit und ist die Zurechnung offen, bleibt das Ergebnis offen. -/
theorem offene_sphaere_bleibt_offen (e s a v : Nat) : anspruch1155 true .offen e s a v = .offen := rfl

/-- **Befund (§ 1155 Abs 2):** Zeitverlust gibt dem Grunde nach Entschädigung, wenn die Sphäre dem Dienstgeber zuzurechnen ist; ohne Zeitverlust nie. -/
theorem entschaedigung_zeitverlust :
    entschaedigung1155 .ja true = .ja ∧ entschaedigung1155 .ja false = .nein ∧ entschaedigung1155 .nein true = .nein := by
  decide

end AustrianLawLean.ABGB.DienstvertragEntgelt
