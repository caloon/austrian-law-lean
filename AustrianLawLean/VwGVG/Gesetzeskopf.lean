/-!
# Kopf des Verwaltungsgerichtsverfahrensgesetzes (§ 0 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Verwaltungsgerichtsverfahrensgesetz (VwGVG,
BGBl. I Nr. 33/2013, Gesetzesnummer `20008255`): § 0 (`NOR40254640`, Kopfdokument des Gesetzes: Titel, Fundstellen,
Inhaltsverzeichnis).

Zitate:
* **§ 0 VwGVG (Kopfdokument), Titel:** „Bundesgesetz über das Verfahren der Verwaltungsgerichte (Verwaltungsgerichtsverfahrensgesetz – VwGVG)“.
* **§ 0 VwGVG, Stammfassung:** „StF: BGBl. I Nr. 33/2013“.
* **§ 0 VwGVG, Änderungen:** „BGBl. I Nr. 122/2013“, „BGBl. I Nr. 82/2015 (VfGH)“, „BGBl. I Nr. 2/2017 (VfGH)“, „BGBl. I Nr. 24/2017 idF BGBl. I Nr. 27/2019 (VFB)“,
  „BGBl. I Nr. 138/2017“, „BGBl. I Nr. 57/2018“, „BGBl. I Nr. 119/2020 (VfGH)“, „BGBl. I Nr. 109/2021“, „BGBl. I Nr. 88/2023“,
  „BGBl. I Nr. 147/2024 (VfGH)“.
* **§ 0 VwGVG, Vermerk:** „zuletzt geändert durch BGBl. I Nr. 88/2023“.
* **§ 0 VwGVG, Fußnote 1:** „Das Verwaltungsgerichtsverfahrensgesetz wurde in Artikel 1 des Verwaltungsgerichtsbarkeits-Ausführungsgesetzes 2013, BGBl. I Nr. 33/2013, kundgemacht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

* **Zwei Angaben zur letzten Änderung:** Der Vermerk „zuletzt geändert durch BGBl. I Nr. 88/2023“ nennt nicht die jüngste im Kopf aufgeführte
  Kundmachung: Die Liste endet mit „BGBl. I Nr. 147/2024 (VfGH)“. Die jüngste trägt den Zusatz „(VfGH)“; der Kopf erklärt den Zusatz nicht,
  das Modul liest ihn als Kennzeichnung einer Kundmachung des Verfassungsgerichtshofes (Lesart) und führt beide getrennt
  (`zuletztGeaendertBgbl`, `juengsteKundmachungBgbl`); es beweist ihre Reihenfolge (`vermerk_nicht_juengste`).

## Befunde

* **Die Kundmachungen sind nach Jahr geordnet (`kundmachungen_nach_jahr_geordnet`):** Die Liste der Änderungen aus dem Kopf läuft von 2013 bis 2024
  ohne Rücksprung.
* **Die Stammfassung steht am Anfang (`stammfassung_vor_aenderungen`).**
* **Der Vermerk „zuletzt geändert“ zeigt die jüngste Novelle des Gesetzgebers (`vermerk_ist_juengste_ohne_vfgh`):** Ohne die Kundmachungen
  des Verfassungsgerichtshofes ist die Novelle 88/2023 die jüngste.
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Nummern, Jahre und die Zahl der Änderungen.

**Annahme:** Die Angaben stammen aus dem im RIS angezeigten Kopfdokument; ein Inkrafttretensdatum des Gesetzes ist im Kopf nicht als
Datum angegeben, die Inkrafttretensbestimmungen (§ 59) sind nicht Teil dieses Moduls.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten Kundmachungen; die Fundstellen im
  Nationalrat und Bundesrat, die CELEX-Nummern, das Inhaltsverzeichnis und der Hinweis auf die englische Übersetzung sind nur zitiert, nicht als Daten
  geführt.

## Mutationstest

`tools/mutiere.py`, 16. Dezember 2026: 73 Mutanten, alle gültig und alle getötet, keiner überlebt; die Datentabelle ist durch `aenderungen_wie_im_kopf` und `idf_zu_24_2017` festgenagelt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 VwGVG (Kopf: Titel, Fundstellen) | `kundmachungen_nach_jahr_geordnet`, `stammfassung_vor_aenderungen`, `vermerk_nicht_juengste`, `vermerk_ist_juengste_ohne_vfgh`

namespace AustrianLawLean.VwGVG.Gesetzeskopf

/-- Eine im Kopf genannte Kundmachung: Nummer und Jahr im Bundesgesetzblatt I, und ob der Zusatz „(VfGH)“ dabeisteht (Lesart: Kundmachung
    des Verfassungsgerichtshofes). -/
structure Kundmachung where
  /-- Nummer. -/
  nummer : Nat
  /-- Jahr. -/
  jahr : Nat
  /-- Der Zusatz „(VfGH)“ steht dabei. -/
  vfgh : Bool
  deriving DecidableEq, Repr

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. I Nr. 33/2013“). -/
def stammfassungBgbl : Kundmachung := ⟨33, 2013, false⟩

/-- Die Änderungen, die der Kopf nennt, in der Reihenfolge des Kopfs (§ 0). -/
def aenderungen : List Kundmachung :=
  [⟨122, 2013, false⟩, ⟨82, 2015, true⟩, ⟨2, 2017, true⟩, ⟨24, 2017, false⟩, ⟨138, 2017, false⟩, ⟨57, 2018, false⟩,
   ⟨119, 2020, true⟩, ⟨109, 2021, false⟩, ⟨88, 2023, false⟩, ⟨147, 2024, true⟩]

/-- Die Fassung, in der der Kopf die Änderung BGBl. I Nr. 24/2017 nennt: „idF BGBl. I Nr. 27/2019 (VFB)“. Der Kopf erklärt den Zusatz „(VFB)“
    nicht; das Modul deutet ihn nicht und führt ihn nicht als Feld. -/
def idfZu24Bgbl : Kundmachung := ⟨27, 2019, false⟩

/-- Die im Vermerk „zuletzt geändert durch“ genannte Kundmachung (§ 0): BGBl. I Nr. 88/2023. -/
def zuletztGeaendertBgbl : Kundmachung := ⟨88, 2023, false⟩

/-- Die jüngste im Kopf genannte Kundmachung (§ 0): BGBl. I Nr. 147/2024 (VfGH). -/
def juengsteKundmachungBgbl : Kundmachung := ⟨147, 2024, true⟩

/-- Hilfsprüfung: Die Jahre einer Liste von Kundmachungen steigen nicht ab. -/
def jahreGeordnet : List Kundmachung → Bool
  | a :: b :: rest => decide (a.jahr ≤ b.jahr) && jahreGeordnet (b :: rest)
  | _ => true

/-- Befund (§ 0): Die Kundmachungen des Kopfs sind nach Jahr geordnet, mit der Stammfassung an der Spitze. -/
theorem kundmachungen_nach_jahr_geordnet : jahreGeordnet (stammfassungBgbl :: aenderungen) = true := by decide

/-- Befund (§ 0): Die Stammfassung liegt nicht nach der ersten Änderung. -/
theorem stammfassung_vor_aenderungen : ∀ a ∈ aenderungen, stammfassungBgbl.jahr ≤ a.jahr := by decide

/-- Befund (§ 0, Spannung): Der Vermerk „zuletzt geändert“ nennt nicht die jüngste Kundmachung des Kopfs; diese ist später und trägt den
    Zusatz „(VfGH)“. -/
theorem vermerk_nicht_juengste :
    zuletztGeaendertBgbl.jahr < juengsteKundmachungBgbl.jahr ∧ juengsteKundmachungBgbl.vfgh = true ∧
      zuletztGeaendertBgbl ≠ juengsteKundmachungBgbl := by decide

/-- Befund (§ 0): Ohne die Kundmachungen des Verfassungsgerichtshofes ist die im Vermerk genannte Novelle die jüngste. -/
theorem vermerk_ist_juengste_ohne_vfgh :
    (aenderungen.filter (fun a => !a.vfgh)).getLast? = some zuletztGeaendertBgbl := by decide

/-- Befund (§ 0, gegen den zitierten Text): Nummern und Jahre der zehn Änderungen so, wie der Kopf sie nennt (die „idF“-Angabe zu 24/2017 siehe `idf_zu_24_2017`) (Zusatz „(VfGH)“ siehe
    `kopf_beispiel`), und die zuletzt aufgeführte Kundmachung. -/
theorem aenderungen_wie_im_kopf :
    aenderungen.map (fun a => (a.nummer, a.jahr)) =
      [(122, 2013), (82, 2015), (2, 2017), (24, 2017), (138, 2017), (57, 2018), (119, 2020), (109, 2021), (88, 2023), (147, 2024)] ∧
    aenderungen.getLast? = some juengsteKundmachungBgbl ∧ zuletztGeaendertBgbl = ⟨88, 2023, false⟩ ∧
    juengsteKundmachungBgbl = ⟨147, 2024, true⟩ := by decide

/-- Befund (§ 0): Die Kundmachung 27/2019, in deren Fassung der Kopf die Änderung 24/2017 nennt, liegt zwei Jahre nach dieser Änderung und
    ist nicht selbst in der Liste der Änderungen aufgeführt. -/
theorem idf_zu_24_2017 :
    idfZu24Bgbl = ⟨27, 2019, false⟩ ∧ (aenderungen.any fun a => a.nummer == 24 && a.jahr == 2017) = true ∧
    (aenderungen.any fun a => a.nummer == idfZu24Bgbl.nummer && a.jahr == idfZu24Bgbl.jahr) = false := by decide

/-- Gegenprobe der Hilfsprüfung: Eine Liste mit absteigendem Jahr ist nicht geordnet, eine mit gleichen Jahren schon. -/
theorem jahre_geordnet_gegenprobe :
    jahreGeordnet [⟨1, 2015, false⟩, ⟨2, 2014, false⟩] = false ∧ jahreGeordnet [⟨1, 2015, false⟩, ⟨2, 2015, false⟩] = true ∧
    jahreGeordnet [⟨1, 2013, false⟩, ⟨2, 2015, false⟩, ⟨3, 2014, false⟩] = false := by decide

/-- Nicht-Leerheit: Nummer 33 und Jahr 2013 für die Stammfassung, zehn Änderungen, davon vier des Verfassungsgerichtshofes. -/
theorem kopf_beispiel :
    stammfassungBgbl = ⟨33, 2013, false⟩ ∧ aenderungen.length = 10 ∧ (aenderungen.filter (fun a => a.vfgh)).length = 4 := by decide

end AustrianLawLean.VwGVG.Gesetzeskopf
