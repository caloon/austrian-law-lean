import AustrianLawLean.Grundlagen.Wertung

/-!
# Auslobung: Verbindlichkeit, Widerruf und mehrere Leistende (§§ 860, 860a, 860b ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 860 (`NOR12018580`), § 860a (`NOR12018581`), § 860b (`NOR12018582`).

Zitate:
* **§ 860 ABGB:** „Die nicht an bestimmte Personen gerichtete Zusage einer Belohnung für eine Leistung oder einen Erfolg (Auslobung) wird durch die öffentliche Bekanntmachung verbindlich. Eine Auslobung, die eine Preisbewerbung zum Gegenstande hat, ist nur gültig, wenn in der Bekanntmachung eine Frist für die Bewerbung bestimmt ist.“
* **§ 860a ABGB:** „Bis zur Vollendung der Leistung kann die Auslobung in derselben Form, in welcher sie bekannt gemacht war, oder einer gleich wirksamen Form, oder durch besondere Mitteilung widerrufen werden, wenn anders darauf in der Bekanntmachung nicht ausdrücklich oder durch Bestimmung einer Frist verzichtet ist. Der Widerruf ist aber unwirksam gegenüber demjenigen, der die Leistung im Hinblick auf die Auslobung vollbracht hat, wenn er dartut, daß der Widerruf ihm zu dieser Zeit ohne sein Verschulden nicht bekannt geworden war.“
* **§ 860b ABGB:** „Ist die Leistung von mehreren Personen vollbracht worden, so gebührt, falls nicht aus der Auslobung ein anderer Wille hervorgeht, die Belohnung demjenigen, der die Leistung zuerst vollbracht hat, und bei gleichzeitiger Vollendung allen zu gleichen Theilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "ABGB §860"` (24 Treffer, die ersten zehn mit Text gelesen), `"ABGB §860a"` (0 Treffer) und `"ABGB §860b"` (1 Treffer, gelesen), jeweils Justiz. Nicht abgefragt: VwGH und VfGH.
* **§ 860, OGH RS0105782** (`ECLI:AT:OGH0002:1996:RS0105782`, 4 Entscheidungen, zuletzt 2011): »Die Auslobung begründet ein einseitig verpflichtendes Schuldverhältnis durch einseitige Erklärung. Der einseitige Verpflichtungswille des Auslobenden muss daher schon in seiner Erklärung zum Ausdruck kommen. Die Erklärung ist nach § 914 f ABGB auszulegen.« Der Verpflichtungswille und die Auslegung werden nicht modelliert; das Modell setzt die Zusage als Tatsache voraus.
* **§ 860, OGH RS0015889** (`ECLI:AT:OGH0002:1960:RS0015889`, 3 Entscheidungen): Eine öffentlich kundgemachte, nicht an bestimmte Personen gerichtete Zusage einer Reihe von Belohnungen sei auch dann eine Auslobung, wenn die Auswahl der Preisempfänger durch das Los erfolgt. **RS0015881** (`ECLI:AT:OGH0002:1929:RS0015881`): »Der Name des Auslobenden muß in der Auslobung nicht ausdrücklich angeführt sein.« Beides bestätigt den Wortlaut und wird nicht als eigener Satz modelliert.
* **§ 860, OGH RS0122768** (`ECLI:AT:OGH0002:2007:RS0122768`, 2 Ob 245/06b, 30. 8. 2007): Werden dem Sieger eines Wettbewerbes neben dem Preisgeld weitere Rechte, etwa die Vergabe des Planungsauftrages, in Aussicht gestellt, sei die Ausschreibung »rechtlich nicht als Auslobung, sondern als Aufforderung zur Erstellung von Angeboten zu qualifizieren«. Das Modell fragt nicht, ob eine „Zusage einer Belohnung“ vorliegt, sondern nimmt sie als gegeben.
* **§ 860, OGH RS0122023, RS0122022, RS0013912, RS0013915, RS0013936, RS0122767** (je gelesen): Ausschluss des Rechtswegs bei Preisausschreiben (RS0122023), keine Unklagbarkeit als Glücksvertrag nach § 1271 (RS0122022), Verjährung nach dem schuldrechtlichen Inhalt der Auslobung (RS0013912), Pensionszusagen (RS0013915), Ausschreibung und Bestbieter (RS0013936), zivilrechtliche Natur des Wettbewerbs (RS0122767). Nicht modelliert.
* **§ 860b, OGH RS0015893** (`ECLI:AT:OGH0002:1959:RS0015893`, 5 Ob 203/59, 29. 4. 1959): »Die Frage nach der Zulässigkeit der Teilung des Preises bei gleicher Würdigkeit mehrerer Leistungen ist zu bejahen.« Das betrifft die Teilung bei gleicher Würdigkeit, nicht die gleichzeitige Vollendung; das Modell nimmt es nicht als Beleg für `anteilCent`.
* **§ 860a:** keine Rechtsprechung im RIS gefunden (0 Treffer); der Widerruf ist allein nach dem Wortlaut modelliert.

## Spannungen

* § 860a Satz 1 sagt „Bis zur Vollendung der Leistung“, ohne zu sagen, wessen Leistung (bei mehreren Leistenden). Das Modell prüft den Widerruf je Leistendem (`Widerruf.vorVollendung`); eine Lesart zur Frage ist nicht belegt und nicht modelliert.
* § 860a Satz 2 verlangt, dass der Leistende „dartut“, dass der Widerruf ihm unverschuldet nicht bekannt war. Das Modell führt das als Wertung (`unverschuldetUnbekannt`) und nennt die Beweislast nicht; eine Rechtsprechung dazu wurde nicht gefunden.
* § 860b gilt nur, „falls nicht aus der Auslobung ein anderer Wille hervorgeht“. Wann ein anderer Wille hervorgeht, ist Auslegung; das Modell nimmt es als Tatsache (`andererWille`).

## Befunde

* **§ 860: Die Auslobung ist verbindlich genau dann, wenn sie nicht an bestimmte Personen gerichtet und öffentlich bekannt gemacht ist und, bei Preisbewerbung, eine Bewerbungsfrist bestimmt ist (`bindung_gdw`); die drei Nein-Ausgänge heißen verschieden (`bindung_beispiele`), keiner ist „erlaubt“ oder „nichtig“.**
* **§ 860a: Widerruf ist nur vor der Vollendung, in zugelassener Form und ohne Verzicht möglich (`moeglich_gdw`); eine Frist schließt ihn aus (`frist_schliesst_widerruf_aus`); gegenüber dem Leistenden im Hinblick auf die Auslobung entscheidet die Wertung (`wirkung_nach_wertung`), ohne diesen Hinblick wirkt der Widerruf auch bei offener Wertung (`ohne_hinblick_wirkt`).**
* **§ 860b: Der Erste erhält alles (`erster_erhaelt_alles`), bei gleichzeitiger Vollendung gebührt jedem ein gleicher Teil (`gleichzeitig_zwei_haelften`); der Rest der ganzzahligen Teilung wird von der Norm nicht verteilt; bei anderem Willen oder ohne Leistenden gibt es keine Aussage (`anderer_wille_keine_aussage`, `niemand_keine_aussage`).**
* **Nicht-Leerheit:** `bindung_beispiele`, `widerruf_beispiele`, `anteil_beispiele`.

**Annahmen:** (1) Die Tatsachen (an bestimmte Personen gerichtet, bekannt gemacht, Preisbewerbung, Frist, Form und Zeitpunkt des Widerrufs, Verzicht, Vollendungszeitpunkte) sind Eingaben; ob eine Zusage eine Auslobung ist, prüft das Modell nicht. (2) „Dargetan“ und „unverschuldet“ sind eine Wertung (`ja`, `nein`, `offen`). (3) Zeitpunkte sind ganze Zahlen einer beliebigen Einheit; „gleichzeitig“ heißt gleicher Zahlenwert. (4) § 860b: Beträge in ganzen Cent, abgerundet.

## Nicht modelliert

* § 860: Auslegung der Erklärung (RS0105782), Abgrenzung zu Ausschreibungen mit weiteren Rechten (RS0122768), Rechtswegausschluss und Glücksvertrag (RS0122023, RS0122022), Verjährung (RS0013912).
* § 860a: Beweislast für „dartut“, Wirkung des Widerrufs im Einzelnen (die Rechtsfolge gegenüber dem Leistenden ist als Ausgang `unwirksamGegenLeistenden` festgehalten, nicht darüber hinaus).
* § 860b: Verteilung eines Rests, mehrere Belohnungen, Vollendung durch Mitwirkende, Abgrenzung zum Preisausschreiben mit Preisrichtern (RS0015893).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 860, 860a, 860b ABGB (Auslobung, Widerruf, Anteil bei mehreren Leistenden) | `bindung_gdw`, `moeglich_gdw`, `nach_vollendung_nichtMoeglich`, `erster_erhaelt_alles`

namespace AustrianLawLean.ABGB.Auslobung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Verbindlichkeit der Auslobung (§ 860 ABGB) -/

/-- Die Tatsachen der Zusage einer Belohnung (§ 860 Satz 1 und 2). Keine Voreinstellungen. -/
structure Zusage where
  /-- Die Zusage ist an bestimmte Personen gerichtet (dann keine Auslobung im Sinn des § 860 Satz 1). -/
  anBestimmtePersonen : Bool
  /-- Die Zusage wurde öffentlich bekannt gemacht. -/
  oeffentlichBekanntgemacht : Bool
  /-- Die Auslobung hat eine Preisbewerbung zum Gegenstand (Satz 2). -/
  preisbewerbung : Bool
  /-- In der Bekanntmachung ist eine Frist für die Bewerbung bestimmt (Satz 2). -/
  bewerbungsfristBestimmt : Bool
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach § 860. `keineAuslobung` und die beiden Nein-Fälle sind nicht „erlaubt“ oder „nichtig im Ganzen“,
    sie sagen nur, dass § 860 die Zusage nicht (oder noch nicht) verbindlich macht. -/
inductive Bindung where
  /-- Die Auslobung ist verbindlich (und, wenn sie eine Preisbewerbung ist, gültig). -/
  | verbindlich
  /-- Die Zusage ist an bestimmte Personen gerichtet: keine Auslobung im Sinn des Satzes 1. -/
  | keineAuslobung
  /-- Ohne öffentliche Bekanntmachung wird die Zusage nicht verbindlich (Satz 1). -/
  | nichtBekanntgemacht
  /-- Preisbewerbung ohne bestimmte Frist: nach Satz 2 nicht gültig. -/
  | preisbewerbungOhneFrist
  deriving DecidableEq, Repr

/-- § 860 Satz 1 und 2: Verbindlichkeit der Zusage. Die Reihenfolge ist: erst die Abgrenzung (an bestimmte Personen gerichtet),
    dann die Bekanntmachung, dann die Frist bei Preisbewerbungen. -/
def Zusage.bindung (z : Zusage) : Bindung :=
  if z.anBestimmtePersonen then .keineAuslobung
  else if !z.oeffentlichBekanntgemacht then .nichtBekanntgemacht
  else if z.preisbewerbung && !z.bewerbungsfristBestimmt then .preisbewerbungOhneFrist
  else .verbindlich

/-- **Befund (§ 860):** Die Auslobung ist verbindlich genau dann, wenn sie nicht an bestimmte Personen gerichtet, öffentlich
    bekannt gemacht und, falls sie eine Preisbewerbung ist, mit einer Bewerbungsfrist versehen ist. -/
theorem bindung_gdw (z : Zusage) :
    z.bindung = .verbindlich ↔
      z.anBestimmtePersonen = false ∧ z.oeffentlichBekanntgemacht = true ∧
        (z.preisbewerbung = true → z.bewerbungsfristBestimmt = true) := by
  obtain ⟨a, b, c, d⟩ := z
  cases a <;> cases b <;> cases c <;> cases d <;> simp [Zusage.bindung]

/-- **Befund (§ 860 Satz 2):** Eine Preisbewerbung ohne bestimmte Frist ist nicht gültig, auch wenn sie öffentlich bekannt gemacht wurde. -/
theorem preisbewerbung_braucht_frist (a : Bool) :
    (Zusage.mk false true true false).bindung = .preisbewerbungOhneFrist ∧
    (Zusage.mk false true true true).bindung = .verbindlich ∧ (Zusage.mk a true false false).bindung ≠ .preisbewerbungOhneFrist := by
  cases a <;> simp [Zusage.bindung]

/-- **Befund (§ 860 Satz 1):** Ohne öffentliche Bekanntmachung wird eine nicht an bestimmte Personen gerichtete Zusage nicht verbindlich. -/
theorem ohne_bekanntmachung_nicht_verbindlich (p f : Bool) :
    (Zusage.mk false false p f).bindung = .nichtBekanntgemacht := by
  simp [Zusage.bindung]

/-- Beispiele (alle Ausgänge): verbindliche Auslobung, an bestimmte Personen gerichtet, nicht bekannt gemacht, Preisbewerbung ohne Frist. -/
theorem bindung_beispiele :
    (Zusage.mk false true false false).bindung = .verbindlich ∧ (Zusage.mk true true false false).bindung = .keineAuslobung ∧
    (Zusage.mk false false false false).bindung = .nichtBekanntgemacht ∧
    (Zusage.mk false true true false).bindung = .preisbewerbungOhneFrist := by
  decide

/-! ## Widerruf (§ 860a ABGB) -/

/-- Die Tatsachen des Widerrufs (§ 860a Satz 1). Keine Voreinstellungen. -/
structure Widerruf where
  /-- Der Widerruf erfolgt vor der Vollendung der Leistung („Bis zur Vollendung der Leistung“). -/
  vorVollendung : Bool
  /-- Der Widerruf erfolgt in derselben Form wie die Bekanntmachung oder in einer gleich wirksamen Form. -/
  gleichwirksameForm : Bool
  /-- Der Widerruf erfolgt durch besondere Mitteilung. -/
  besondereMitteilung : Bool
  /-- In der Bekanntmachung ist auf den Widerruf ausdrücklich verzichtet. -/
  verzichtAusdruecklich : Bool
  /-- In der Bekanntmachung ist durch Bestimmung einer Frist auf den Widerruf verzichtet. -/
  verzichtDurchFrist : Bool
  deriving DecidableEq, Repr

/-- § 860a Satz 1: Der Widerruf ist möglich, wenn er vor der Vollendung der Leistung in einer der drei zugelassenen Weisen erfolgt
    und nicht ausdrücklich oder durch Bestimmung einer Frist verzichtet wurde. -/
def Widerruf.moeglich (w : Widerruf) : Bool :=
  w.vorVollendung && (w.gleichwirksameForm || w.besondereMitteilung) && !(w.verzichtAusdruecklich || w.verzichtDurchFrist)

/-- Wirkung des Widerrufs gegenüber einer Person, die die Leistung vollbracht hat (§ 860a Satz 1 und 2). -/
inductive Wirkung where
  /-- Der Widerruf ist nach Satz 1 nicht möglich (zu spät, falsche Form oder Verzicht). -/
  | nichtMoeglich
  /-- Der Widerruf wirkt auch gegenüber dieser Person. -/
  | wirksam
  /-- Der Widerruf ist ihr gegenüber unwirksam (Satz 2). -/
  | unwirksamGegenLeistenden
  /-- Ob der Widerruf ihr gegenüber wirkt, hängt an der offenen Frage, ob er ihr ohne ihr Verschulden unbekannt war. -/
  | offen
  deriving DecidableEq, Repr

/-- § 860a Satz 2: Gegenüber demjenigen, der die Leistung im Hinblick auf die Auslobung vollbracht hat, ist der Widerruf unwirksam,
    wenn er dartut, dass er ihm zu dieser Zeit ohne sein Verschulden nicht bekannt geworden war. `imHinblickAufAuslobung` ist
    eine Tatsache; `unverschuldetUnbekannt` die Wertung (`ja` heißt: dargetan). Feststehendes (Widerruf nicht möglich, Leistung
    nicht im Hinblick auf die Auslobung) wird vor der offenen Wertung ausgewertet. -/
def Widerruf.wirkung (w : Widerruf) (imHinblickAufAuslobung : Bool) (unverschuldetUnbekannt : Wertung) : Wirkung :=
  if !w.moeglich then .nichtMoeglich
  else if !imHinblickAufAuslobung then .wirksam
  else match unverschuldetUnbekannt with
    | .ja => .unwirksamGegenLeistenden
    | .nein => .wirksam
    | .offen => .offen

/-- **Befund (§ 860a Satz 1):** Der Widerruf ist möglich genau dann, wenn er vor der Vollendung in einer zugelassenen Form erfolgt
    und kein Verzicht vorliegt. -/
theorem moeglich_gdw (w : Widerruf) :
    w.moeglich = true ↔
      w.vorVollendung = true ∧ (w.gleichwirksameForm = true ∨ w.besondereMitteilung = true) ∧
        w.verzichtAusdruecklich = false ∧ w.verzichtDurchFrist = false := by
  obtain ⟨a, b, c, d, e⟩ := w
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp [Widerruf.moeglich]

/-- **Befund (§ 860a Satz 1):** Wer eine Frist bestimmt hat, kann nicht mehr widerrufen (Verzicht durch Bestimmung einer Frist). -/
theorem frist_schliesst_widerruf_aus (w : Widerruf) (h : w.verzichtDurchFrist = true) : w.moeglich = false := by
  obtain ⟨a, b, c, d, e⟩ := w
  simp at h
  subst h
  cases a <;> cases b <;> cases c <;> cases d <;> simp [Widerruf.moeglich]

/-- **Befund (§ 860a Satz 2):** Nach der Vollendung der Leistung ist der Widerruf nicht mehr möglich, auch nicht gegenüber einem
    Leistenden, der ihn nicht kannte. -/
theorem nach_vollendung_nichtMoeglich (w : Widerruf) (h : w.vorVollendung = false) (i : Bool) (u : Wertung) :
    w.wirkung i u = .nichtMoeglich := by
  obtain ⟨a, b, c, d, e⟩ := w
  simp at h
  subst h
  simp [Widerruf.wirkung, Widerruf.moeglich]

/-- **Befund (§ 860a Satz 2):** Ist der Widerruf möglich und hat jemand die Leistung im Hinblick auf die Auslobung vollbracht, so
    entscheidet die Wertung: dargetan, dass der Widerruf ihm unverschuldet unbekannt war, heißt unwirksam; nicht dargetan, wirksam;
    sonst offen. -/
theorem wirkung_nach_wertung (w : Widerruf) (h : w.moeglich = true) :
    w.wirkung true .ja = .unwirksamGegenLeistenden ∧ w.wirkung true .nein = .wirksam ∧ w.wirkung true .offen = .offen := by
  simp [Widerruf.wirkung, h]

/-- **Befund (§ 860a Satz 2):** Wer die Leistung nicht im Hinblick auf die Auslobung vollbracht hat, genießt den Schutz des
    Satzes 2 nicht: Der mögliche Widerruf wirkt, auch wenn die Wertung offen ist (feststehend schlägt offen). -/
theorem ohne_hinblick_wirkt (w : Widerruf) (h : w.moeglich = true) (u : Wertung) : w.wirkung false u = .wirksam := by
  simp [Widerruf.wirkung, h]

/-- Ein Widerruf in gleicher Form vor der Vollendung, ohne Verzicht. -/
def widerrufMuster : Widerruf := ⟨true, true, false, false, false⟩

/-- Beispiele (alle Ausgänge): möglich und wirksam; unwirksam gegenüber dem Leistenden; offen; nicht möglich nach Vollendung; nicht
    möglich bei Verzicht durch Frist; durch besondere Mitteilung statt Form möglich. -/
theorem widerruf_beispiele :
    widerrufMuster.wirkung false .nein = .wirksam ∧ widerrufMuster.wirkung true .ja = .unwirksamGegenLeistenden ∧
    widerrufMuster.wirkung true .offen = .offen ∧ { widerrufMuster with vorVollendung := false }.wirkung true .ja = .nichtMoeglich ∧
    { widerrufMuster with verzichtDurchFrist := true }.wirkung false .nein = .nichtMoeglich ∧
    { widerrufMuster with gleichwirksameForm := false, besondereMitteilung := true }.moeglich = true ∧
    { widerrufMuster with gleichwirksameForm := false }.moeglich = false := by
  decide

/-! ## Mehrere Leistende (§ 860b ABGB) -/

/-- Eine Person, die die Leistung vollbracht hat, mit dem Zeitpunkt der Vollendung (in einer beliebigen ganzzahligen Zeiteinheit). -/
structure Leistender where
  /-- Kennung der Person. -/
  person : Nat
  /-- Zeitpunkt der Vollendung der Leistung. -/
  vollendung : Nat
  deriving DecidableEq, Repr

/-- Der früheste Vollendungszeitpunkt, falls es Leistende gibt. -/
def fruehesteVollendung (ls : List Leistender) : Option Nat :=
  (ls.map (·.vollendung)).min?

/-- Die Personen, die die Leistung zuerst vollbracht haben; bei gleichzeitiger Vollendung mehrere. -/
def erstvollender (ls : List Leistender) : List Nat :=
  match fruehesteVollendung ls with
  | none => []
  | some m => (ls.filter (·.vollendung == m)).map (·.person)

/-- § 860b: Anteil jedes Berechtigten in Cent, wenn die Belohnung den Erstvollendern zu gleichen Teilen gebührt (ganzzahlig, ein
    Rest wird von der Norm nicht verteilt). `none`, wenn aus der Auslobung ein anderer Wille hervorgeht (dann gilt § 860b nicht)
    oder niemand die Leistung vollbracht hat. -/
def anteilCent (belohnungCent : Nat) (ls : List Leistender) (andererWille : Bool) : Option Nat :=
  if andererWille || (erstvollender ls).isEmpty then none else some (belohnungCent / (erstvollender ls).length)

/-- **Befund (§ 860b):** Hat eine Person die Leistung zuerst vollbracht, gebührt ihr die ganze Belohnung. -/
theorem erster_erhaelt_alles (b p t : Nat) (andere : List Leistender) (h : ∀ l ∈ andere, t < l.vollendung) :
    anteilCent b (⟨p, t⟩ :: andere) false = some b := by
  have hm : fruehesteVollendung (⟨p, t⟩ :: andere) = some t := by
    simp only [fruehesteVollendung, List.map_cons]
    rw [List.min?_cons]
    cases hmin : (andere.map (·.vollendung)).min? with
    | none => rfl
    | some m =>
      have hmem : m ∈ andere.map (·.vollendung) := List.min?_mem hmin
      obtain ⟨l, hl, rfl⟩ := List.mem_map.mp hmem
      have := h l hl
      simp [Nat.min_def]
      omega
  have hf : (andere.filter (fun l => l.vollendung == t)) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro l hl
    have := h l hl
    simp
    omega
  simp [anteilCent, erstvollender, hm, hf]

/-- **Befund (§ 860b, gleichzeitige Vollendung):** Vollenden zwei Personen gleichzeitig als Erste, gebührt jeder die Hälfte (ganzzahlig). -/
theorem gleichzeitig_zwei_haelften :
    anteilCent 1000 [⟨1, 5⟩, ⟨2, 5⟩, ⟨3, 9⟩] false = some 500 ∧ anteilCent 1000 [⟨1, 5⟩, ⟨2, 5⟩, ⟨3, 5⟩] false = some 333 := by
  decide

/-- **Befund (§ 860b, anderer Wille):** Geht aus der Auslobung ein anderer Wille hervor, trifft § 860b keine Aussage. -/
theorem anderer_wille_keine_aussage (b : Nat) (ls : List Leistender) : anteilCent b ls true = none := by
  simp [anteilCent]

/-- **Befund (§ 860b):** Niemand hat die Leistung vollbracht: keine Aussage über einen Anteil (kein Anteil von null als Ersatz). -/
theorem niemand_keine_aussage (b : Nat) (w : Bool) : anteilCent b [] w = none := by
  cases w <;> simp [anteilCent, erstvollender, fruehesteVollendung]

/-- **Befund (§ 860b):** Wer nicht als Erster vollendet hat, gehört nicht zu den Berechtigten. -/
theorem spaeter_nicht_berechtigt : erstvollender [⟨1, 5⟩, ⟨2, 6⟩] = [1] ∧ erstvollender [⟨1, 6⟩, ⟨2, 5⟩] = [2] := by
  decide

/-- Beispiele (alle Ausgänge): ein Erster, zwei gleichzeitig, anderer Wille, niemand. -/
theorem anteil_beispiele :
    anteilCent 1000 [⟨1, 5⟩, ⟨2, 6⟩] false = some 1000 ∧ anteilCent 1000 [⟨1, 5⟩, ⟨2, 5⟩] false = some 500 ∧
    anteilCent 1000 [⟨1, 5⟩] true = none ∧ anteilCent 1000 [] false = none := by
  decide

end AustrianLawLean.ABGB.Auslobung
