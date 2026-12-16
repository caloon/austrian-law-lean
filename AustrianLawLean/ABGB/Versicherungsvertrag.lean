/-!
# Versicherungsvertrag im ABGB: Begriff, Anzeige des Schadens, Ungültigkeit bei Kenntnis (§§ 1288 bis 1292 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1288 (`NOR12019030`), § 1289 (`NOR12019031`), § 1290 (`NOR12019032`), § 1291 (`NOR12019033`), § 1292 (`NOR12019034`). Zum Vergleich gelesen und wörtlich zitiert: § 2 Versicherungsvertragsgesetz (VersVG, `NOR12037658`) und § 33 VersVG (`NOR12026448`). Die Paragraphen stehen im ABGB unter der Überschrift „7) Versicherungsvertrag“ und „8) Bodmerey- und See-Assecuranzen“ am Ende des Abschnitts über die Glücksverträge.

Zitate:
* **§ 1288 ABGB:** „Wenn jemand die Gefahr des Schadens, welcher einen Andern ohne dessen Verschulden treffen könnte, auf sich nimmt, und ihm gegen einen gewissen Preis den bedungenen Ersatz zu leisten verspricht; so entsteht der Versicherungsvertrag. Der Versicherer haftet dabey für den zufälligen Schaden, und der Versicherte für den versprochenen Preis.“
* **§ 1289 ABGB:** „Der gewöhnliche Gegenstand dieses Vertrages sind Waaren, die zu Wasser oder zu Lande verführt werden. Es können aber auch andere Sachen, z. B. Häuser und Grundstücke gegen Feuer- Wasser- und andere Gefahren versichert werden.“
* **§ 1290 ABGB:** „Ereignet sich der zufällige Schade, wofür die Entschädigung versichert worden ist; so muß der Versicherte, wenn kein unüberwindliches Hinderniß dazwischen kommt, oder nichts anderes verabredet worden ist, dem Versicherer, wenn sie sich im nähmlichen Orte befinden, binnen drey Tagen, sonst aber in derjenigen Zeitfrist davon Nachricht geben, welche zur Bekanntmachung der Annahme eines von einem Abwesenden gemachten Versprechens bestimmt worden ist (§. 862). Unterläßt er die Anzeige; kann er den Unfall nicht erweisen; oder kann der Versicherer beweisen, daß der Schade aus Verschulden des Versicherten entstanden ist; so hat dieser auch keinen Anspruch auf die versicherte Summe.“
* **§ 1291 ABGB:** „Wenn der Untergang der Sache dem Versicherten; oder der gefahrlose Zustand derselben dem Versicherer zur Zeit des geschlossenen Vertrages schon bekannt war; so ist der Vertrag ungültig.“
* **§ 1292 ABGB:** „Die Bestimmungen in Rücksicht der Versicherungen zur See; so wie die Vorschriften über den Bodmerey-Vertrag sind ein Gegenstand der Seegesetze.“
* **§ 33 Abs 1 VersVG:** „Der Versicherungsnehmer hat den Eintritt des Versicherungsfalles, nachdem er von ihm Kenntnis erlangt hat, unverzüglich dem Versicherer anzuzeigen.“
* **§ 2 Abs 2 VersVG:** „Weiß der Versicherungsnehmer beim Abschluß des Vertrages, daß der Versicherungsfall schon eingetreten ist, so ist der Versicherer von der Verpflichtung zur Leistung frei.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1288 (1 Treffer, gelesen), §§ 1289, 1290, 1291, 1292 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH.
* **§ 1288, OGH RS0110936** (`ECLI:AT:OGH0002:1998:RS0110936`, 5 Ob 177/98k, 5 Ob 119/01p, 23. 10. 2001): »Ein Versicherungsunternehmen, das zugleich Liegenschaftseigentümer ist, kann zufolge der Regelung des § 861 ABGB mit sich selbst nicht wirksam einen Versicherungsvertrag abschließen. Der Abschluß eines Versicherungsvertrages setzt das Vorhandensein von mindestens zwei verschiedenen Rechtspersonen voraus.« Der Satz bestätigt den Wortlaut („einen Andern“) und das Erfordernis zweier Personen; das Modell führt es als Tatsache `verschiedenePersonen`.

## Spannungen

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt, zu §§ 1289 bis 1292 gibt es keinen gefundenen Rechtssatz):
* § 1290 sagt „binnen drey Tagen“, nennt aber den Beginn der Frist nicht ausdrücklich; der Satz beginnt mit „Ereignet sich der zufällige Schade“. Das Modell rechnet die Frist ab dem Tag des Ereignisses (nicht ab Kenntnis) und zählt diesen Tag nicht mit. § 33 Abs 1 VersVG knüpft die Anzeige dagegen an die Kenntnis („nachdem er von ihm Kenntnis erlangt hat“) und verlangt sie „unverzüglich“. Wie sich das heute geltende VersVG zu den §§ 1288 bis 1291 ABGB verhält, wurde nicht geprüft und wird nicht entschieden.
* § 1290 sagt, der Versicherte müsse „wenn kein unüberwindliches Hinderniß dazwischen kommt, oder nichts anderes verabredet worden ist“ Nachricht geben, und anschließend „Unterläßt er die Anzeige“. Ob auch eine unterlassene Anzeige den Anspruch kostet, die wegen eines Hindernisses oder einer Abrede gar nicht geschuldet war, sagt der Wortlaut nicht. Das Modell führt beide Lesarten (`LesartUnterlassen`, `lesarten_unterlassen_weichen_nur_bei_entfallener_pflicht`).
* § 1290 Satz 2 nennt drei Verlustgründe, verknüpft mit „oder“ (Unterlassen der Anzeige, Unfall nicht erwiesen, Verschulden des Versicherten vom Versicherer bewiesen). Wer den Unfall nach Satz 2 „erweisen“ muss, sagt der Wortlaut nicht; das Modell nimmt den Versicherten (Annahme).
* § 1291 sagt „zur Zeit des geschlossenen Vertrages schon bekannt war“; wessen Kenntnis bei Vertretern oder juristischen Personen zählt, sagt der Wortlaut nicht (Tatsache als Parameter). § 2 Abs 2 VersVG enthält für den Fall der Vorverlegung des Beginns eine verwandte, aber andere Rechtsfolge (Leistungsfreiheit statt Ungültigkeit); das ist kein belegter Widerspruch und wird nicht gewertet.

## Befunde

* **§ 1288: Der Versicherungsvertrag entsteht genau dann, wenn jemand die Gefahr eines zufälligen Schadens eines anderen übernimmt, den bedungenen Ersatz gegen einen Preis verspricht und es zwei verschiedene Personen sind (`entsteht_gdw`).** Der Versicherer haftet für den zufälligen Schaden, der Versicherte für den Preis (`haftungen_sind_genau_die_pflichten`).
* **§ 1290 Satz 1: Die Anzeigefrist beträgt am selben Ort drei Tage, sonst die Frist des § 862 (Eingabe); am vierten Tag ist die Anzeige am selben Ort zu spät (`frist_am_selben_ort_grenze`).**
* **§ 1290 Satz 2: Die Summe gebührt genau dann, wenn der Vertrag wirksam ist, der Schaden sich ereignet hat, die Anzeige nicht unterlassen wurde, der Unfall erwiesen ist und der Versicherer kein Verschulden beweist (`summe_gebuehrt_gdw`); jeder einzelne Verlustgrund schließt den Anspruch aus (`jeder_verlustgrund_schliesst_aus`).**
* **§ 1291: Der Vertrag ist ungültig, sobald der Untergang dem Versicherten oder der gefahrlose Zustand dem Versicherer bei Vertragsschluss bekannt war (`gueltig_gdw`); er ist auch ungültig, wenn beide Kenntnisse vorliegen (`beide_kenntnisse_ungueltig`).**

**Annahmen:** (1) Tage sind ganze Tage als Zahl; die Frist des § 862 für Abwesende ist eine Eingabe in Tagen (zu § 862 siehe `ABGB.Vertragsschluss`). (2) Ob ein unüberwindliches Hindernis vorliegt, ob etwas anderes verabredet wurde, ob der Unfall erwiesen ist und ob der Versicherer das Verschulden beweist, sind Tatsachen als Eingabe. (3) Die Frist läuft ab dem Tag des Ereignisses; der Tag des Ereignisses zählt nicht mit (siehe Spannungen).

## Nicht modelliert

* § 1289: Die Aufzählung der versicherbaren Gegenstände ist beispielhaft („z. B.“) und schränkt nichts ein; ohne Rechenregel nur zitiert.
* § 1292: Verweisvorschrift auf die Seegesetze; keine eigene Regel, nur zitiert.
* Das Versicherungsvertragsgesetz (siehe `VersVG.Obliegenheit`, `VersVG.Beendigung`, `VersVG.Praemienverzug`), die Höhe der Versicherungssumme, der Preis (Prämie) und seine Zahlung, die Bestimmtheit des „bedungenen Ersatzes“ und die Abgrenzung zum Glücksvertrag (§§ 1267 bis 1271 ABGB) sind nicht modelliert.
* Wer die Kenntnis von Untergang oder gefahrlosem Zustand hat, wenn ein Vertreter handelt (§ 1291): Tatsache als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1288–1292 ABGB (§§ 2, 33 VersVG zitiert), OGH RS0110936 | `entsteht_gdw`, `gueltig_gdw`, `frist_an_verschiedenen_orten_grenze`, `summe_gebuehrt_gdw`, `lesarten_unterlassen_weichen_nur_bei_entfallener_pflicht`

namespace AustrianLawLean.ABGB.Versicherungsvertrag

/-! ## Entstehen des Versicherungsvertrages (§ 1288 ABGB) -/

/-- Tatsachen zu § 1288 Satz 1: Gefahr des zufälligen Schadens eines anderen, Versprechen des bedungenen Ersatzes gegen einen Preis. -/
structure Versicherungsabschluss where
  /-- Jemand nimmt die Gefahr des Schadens auf sich, der einen Andern ohne dessen Verschulden treffen könnte. -/
  gefahrUebernommen : Bool
  /-- Er verspricht dem anderen den bedungenen Ersatz. -/
  ersatzVersprochen : Bool
  /-- Gegen einen gewissen Preis. -/
  preisBedungen : Bool
  /-- Versicherer und Versicherter sind zwei verschiedene Personen (OGH RS0110936). -/
  verschiedenePersonen : Bool
  deriving DecidableEq, Repr

/-- § 1288 Satz 1: „so entsteht der Versicherungsvertrag“, wenn alle Voraussetzungen vorliegen. -/
def Versicherungsabschluss.entsteht (a : Versicherungsabschluss) : Bool :=
  a.gefahrUebernommen && a.ersatzVersprochen && a.preisBedungen && a.verschiedenePersonen

/-- **Befund (§ 1288 Satz 1, RS0110936):** Der Versicherungsvertrag entsteht genau dann, wenn alle vier Voraussetzungen vorliegen. -/
theorem entsteht_gdw (a : Versicherungsabschluss) :
    a.entsteht = true ↔
      a.gefahrUebernommen = true ∧ a.ersatzVersprochen = true ∧ a.preisBedungen = true ∧ a.verschiedenePersonen = true := by
  obtain ⟨a1, a2, a3, a4⟩ := a
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> simp [Versicherungsabschluss.entsteht]

/-- Die Hauptpflichten nach § 1288 Satz 2. -/
structure Pflichten where
  /-- Der Versicherer haftet für den zufälligen Schaden. -/
  versichererHaftetFuerZufall : Bool
  /-- Der Versicherte haftet für den versprochenen Preis. -/
  versicherterSchuldetPreis : Bool
  deriving DecidableEq, Repr

/-- § 1288 Satz 2: Besteht der Vertrag, haftet der Versicherer für den zufälligen Schaden und der Versicherte für den versprochenen Preis;
    sonst keine dieser Pflichten. -/
def pflichten (a : Versicherungsabschluss) : Pflichten :=
  ⟨a.entsteht, a.entsteht⟩

/-- **Befund (§ 1288 Satz 2):** Beide Pflichten bestehen genau dann, wenn der Vertrag entsteht; es gibt nie nur die eine. -/
theorem haftungen_sind_genau_die_pflichten (a : Versicherungsabschluss) :
    ((pflichten a).versichererHaftetFuerZufall = true ↔ a.entsteht = true) ∧
    ((pflichten a).versicherterSchuldetPreis = true ↔ a.entsteht = true) ∧
    (pflichten a).versichererHaftetFuerZufall = (pflichten a).versicherterSchuldetPreis := by
  simp [pflichten]

/-- Beispiele (beide Ausgänge): Vertrag ohne Preis entsteht nicht; mit allen Voraussetzungen entsteht er; ein Versicherer, der zugleich der
    Versicherte ist, schließt keinen Vertrag (RS0110936). -/
theorem entsteht_beispiele :
    (Versicherungsabschluss.mk true true true true).entsteht = true ∧ (Versicherungsabschluss.mk true true false true).entsteht = false ∧
    (Versicherungsabschluss.mk true true true false).entsteht = false ∧ (Versicherungsabschluss.mk false true true true).entsteht = false := by
  decide

/-! ## Ungültigkeit bei Kenntnis (§ 1291 ABGB) -/

/-- § 1291: Der Vertrag ist ungültig, wenn der Untergang der Sache dem Versicherten oder der gefahrlose Zustand derselben dem Versicherer zur
    Zeit des Vertragsschlusses schon bekannt war. -/
def gueltig1291 (untergangDemVersichertenBekannt gefahrlosDemVersichererBekannt : Bool) : Bool :=
  !untergangDemVersichertenBekannt && !gefahrlosDemVersichererBekannt

/-- **Befund (§ 1291):** Gültig genau dann, wenn keine der beiden Kenntnisse vorlag. -/
theorem gueltig_gdw (a b : Bool) : gueltig1291 a b = true ↔ a = false ∧ b = false := by
  cases a <;> cases b <;> simp [gueltig1291]

/-- **Befund (§ 1291):** Sind beide Kenntnisse vorhanden, ist der Vertrag erst recht ungültig; jede für sich genügt. -/
theorem beide_kenntnisse_ungueltig :
    gueltig1291 true true = false ∧ gueltig1291 true false = false ∧ gueltig1291 false true = false ∧ gueltig1291 false false = true := by
  decide

/-! ## Anzeige und Verlust des Anspruchs (§ 1290 ABGB) -/

/-- Frist für die Nachricht an den Versicherer (in Tagen ab dem Ereignis): drei Tage, wenn beide im selben Ort sind, sonst die Frist
    der Annahme eines Antrags unter Abwesenden (§ 862, als Eingabe `frist862Tage`). -/
def anzeigefristTage (selberOrt : Bool) (frist862Tage : Nat) : Nat :=
  if selberOrt then 3 else frist862Tage

/-- Ist die Anzeige am Tag `anzeigeTag` rechtzeitig, wenn das Ereignis am Tag `ereignisTag` war? -/
def anzeigeRechtzeitig (selberOrt : Bool) (frist862Tage ereignisTag anzeigeTag : Nat) : Bool :=
  decide (anzeigeTag ≤ ereignisTag + anzeigefristTage selberOrt frist862Tage)

/-- **Befund (§ 1290 Satz 1, Grenze):** Am selben Ort ist die Anzeige am dritten Tag nach dem Ereignis noch rechtzeitig, am vierten zu spät;
    am Tag des Ereignisses selbst ist sie rechtzeitig. -/
theorem frist_am_selben_ort_grenze (e : Nat) (f : Nat) :
    anzeigeRechtzeitig true f e e = true ∧ anzeigeRechtzeitig true f e (e + 3) = true ∧ anzeigeRechtzeitig true f e (e + 4) = false := by
  simp [anzeigeRechtzeitig, anzeigefristTage]

/-- **Befund (§ 1290 Satz 1):** An verschiedenen Orten gilt die Frist des § 862; die Grenze liegt dort, nicht bei drei Tagen. -/
theorem frist_an_verschiedenen_orten_grenze :
    anzeigeRechtzeitig false 10 0 10 = true ∧ anzeigeRechtzeitig false 10 0 11 = false ∧ anzeigeRechtzeitig false 10 0 4 = true := by
  decide

/-- Wie „Unterläßt er die Anzeige“ gelesen wird (siehe Spannungen). -/
inductive LesartUnterlassen where
  /-- Nur eine geschuldete Anzeige zählt: Bei unüberwindlichem Hindernis oder anderer Abrede entfällt die Pflicht und damit der Verlust. -/
  | nurGeschuldete
  /-- Jede unterlassene oder verspätete Anzeige kostet den Anspruch, auch wenn sie nicht geschuldet war. -/
  | jede
  deriving DecidableEq, Repr

/-- Tatsachen zum Anspruch auf die versicherte Summe (§ 1290 Satz 2). -/
structure Anspruchslage where
  /-- Der Versicherungsvertrag ist entstanden (§ 1288) und nicht nach § 1291 ungültig. -/
  vertragWirksam : Bool
  /-- Der zufällige Schade, wofür die Entschädigung versichert wurde, hat sich ereignet. -/
  schadeEreignet : Bool
  /-- Versicherter und Versicherer befinden sich im selben Ort. -/
  selberOrt : Bool
  /-- Die Frist des § 862 für Abwesende in Tagen. -/
  frist862Tage : Nat
  /-- Tag des Ereignisses. -/
  ereignisTag : Nat
  /-- Tag der Anzeige, wenn eine erfolgte (`none`: unterlassen). -/
  anzeigeTag : Option Nat
  /-- Ein unüberwindliches Hindernis stand der Anzeige entgegen. -/
  hindernis : Bool
  /-- Es wurde etwas anderes verabredet. -/
  andereAbrede : Bool
  /-- Der Unfall ist erwiesen. -/
  unfallErwiesen : Bool
  /-- Der Versicherer beweist, dass der Schade aus Verschulden des Versicherten entstanden ist. -/
  verschuldenBewiesen : Bool
  deriving DecidableEq, Repr

/-- Grund, aus dem der Anspruch auf die versicherte Summe verloren ist (§ 1290 Satz 2). -/
inductive Verlustgrund where
  /-- „Unterläßt er die Anzeige“. -/
  | anzeigeUnterlassen
  /-- „kann er den Unfall nicht erweisen“. -/
  | unfallNichtErwiesen
  /-- „kann der Versicherer beweisen, daß der Schade aus Verschulden des Versicherten entstanden ist“. -/
  | verschuldenBewiesen
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach den §§ 1288, 1290, 1291. -/
inductive Ausgang where
  /-- Kein wirksamer Versicherungsvertrag oder der versicherte Schade hat sich nicht ereignet: § 1290 Satz 2 trifft keine Aussage. -/
  | nichtErfasst
  /-- Der Anspruch auf die versicherte Summe besteht. -/
  | summeGebuehrt
  /-- Der Anspruch ist aus dem genannten Grund verloren. -/
  | anspruchVerloren (grund : Verlustgrund)
  deriving DecidableEq, Repr

/-- Ist die Anzeige geschuldet? Ohne unüberwindliches Hindernis und ohne andere Abrede. -/
def Anspruchslage.anzeigeGeschuldet (l : Anspruchslage) : Bool := !l.hindernis && !l.andereAbrede

/-- Wurde die Anzeige unterlassen oder verspätet erstattet (ohne Rücksicht darauf, ob sie geschuldet war)? -/
def Anspruchslage.verspaetet (l : Anspruchslage) : Bool :=
  match l.anzeigeTag with
  | none => true
  | some t => !anzeigeRechtzeitig l.selberOrt l.frist862Tage l.ereignisTag t

/-- Wurde die Anzeige unterlassen oder verspätet erstattet, soweit sie nach der Lesart zählt? -/
def Anspruchslage.anzeigeVersaeumt (lesart : LesartUnterlassen) (l : Anspruchslage) : Bool :=
  match lesart with
  | .nurGeschuldete => l.anzeigeGeschuldet && l.verspaetet
  | .jede => l.verspaetet

/-- § 1290 Satz 2: Wer die Anzeige unterlässt, den Unfall nicht erweisen kann oder dessen Verschulden der Versicherer beweist, hat keinen
    Anspruch auf die versicherte Summe. Reihenfolge der Prüfung: wie im Wortlaut. -/
def pruefe (lesart : LesartUnterlassen) (l : Anspruchslage) : Ausgang :=
  if !l.vertragWirksam || !l.schadeEreignet then .nichtErfasst
  else if l.anzeigeVersaeumt lesart then .anspruchVerloren .anzeigeUnterlassen
  else if !l.unfallErwiesen then .anspruchVerloren .unfallNichtErwiesen
  else if l.verschuldenBewiesen then .anspruchVerloren .verschuldenBewiesen
  else .summeGebuehrt

/-- **Befund (§ 1290 Satz 2):** Die versicherte Summe gebührt genau dann, wenn der Vertrag wirksam ist, der Schade sich ereignet hat, die
    Anzeige nicht versäumt wurde, der Unfall erwiesen ist und der Versicherer kein Verschulden beweist. -/
theorem summe_gebuehrt_gdw (lesart : LesartUnterlassen) (l : Anspruchslage) :
    pruefe lesart l = .summeGebuehrt ↔
      l.vertragWirksam = true ∧ l.schadeEreignet = true ∧ l.anzeigeVersaeumt lesart = false ∧
        l.unfallErwiesen = true ∧ l.verschuldenBewiesen = false := by
  unfold pruefe
  cases h1 : l.vertragWirksam <;> cases h2 : l.schadeEreignet <;> cases h3 : l.anzeigeVersaeumt lesart <;>
    cases h4 : l.unfallErwiesen <;> cases h5 : l.verschuldenBewiesen <;> simp

/-- **Befund (§ 1290 Satz 2):** Jeder der drei Verlustgründe schließt den Anspruch auf die Summe aus, wenn Vertrag und Schaden vorliegen. -/
theorem jeder_verlustgrund_schliesst_aus (lesart : LesartUnterlassen) (l : Anspruchslage)
    (_hv : l.vertragWirksam = true) (_hs : l.schadeEreignet = true)
    (h : l.anzeigeVersaeumt lesart = true ∨ l.unfallErwiesen = false ∨ l.verschuldenBewiesen = true) :
    pruefe lesart l ≠ .summeGebuehrt := by
  intro hp
  unfold pruefe at hp
  rcases h with h | h | h <;> by_cases h1 : l.anzeigeVersaeumt lesart = true <;> by_cases h2 : l.unfallErwiesen = true <;> simp_all

/-- **Befund (Lesarten zu § 1290):** Die beiden Lesarten weichen nur ab, wenn die Anzeige nicht geschuldet war (Hindernis oder andere Abrede)
    und sie versäumt wurde. -/
theorem lesarten_unterlassen_weichen_nur_bei_entfallener_pflicht (l : Anspruchslage)
    (h : pruefe .nurGeschuldete l ≠ pruefe .jede l) :
    l.anzeigeGeschuldet = false ∧ l.anzeigeVersaeumt .jede = true := by
  constructor
  · cases hg : l.anzeigeGeschuldet
    · rfl
    · exact absurd (by simp [pruefe, Anspruchslage.anzeigeVersaeumt, hg]) h
  · cases hv : l.verspaetet
    · exact absurd (by simp [pruefe, Anspruchslage.anzeigeVersaeumt, hv]) h
    · simp [Anspruchslage.anzeigeVersaeumt, hv]

/-- Beispiele (alle Ausgänge): Summe gebührt; Anzeige verspätet; Unfall nicht erwiesen; Verschulden bewiesen; ohne wirksamen Vertrag; bei
    Hindernis ohne Anzeige hängt der Ausgang von der Lesart ab. -/
theorem pruefe_beispiele :
    pruefe .nurGeschuldete ⟨true, true, true, 10, 0, some 3, false, false, true, false⟩ = .summeGebuehrt ∧
    pruefe .nurGeschuldete ⟨true, true, true, 10, 0, some 4, false, false, true, false⟩ = .anspruchVerloren .anzeigeUnterlassen ∧
    pruefe .nurGeschuldete ⟨true, true, true, 10, 0, some 0, false, false, false, false⟩ = .anspruchVerloren .unfallNichtErwiesen ∧
    pruefe .nurGeschuldete ⟨true, true, true, 10, 0, some 0, false, false, true, true⟩ = .anspruchVerloren .verschuldenBewiesen ∧
    pruefe .nurGeschuldete ⟨false, true, true, 10, 0, some 0, false, false, true, false⟩ = .nichtErfasst ∧
    pruefe .nurGeschuldete ⟨true, true, true, 10, 0, none, true, false, true, false⟩ = .summeGebuehrt ∧
    pruefe .jede ⟨true, true, true, 10, 0, none, true, false, true, false⟩ = .anspruchVerloren .anzeigeUnterlassen := by
  decide

end AustrianLawLean.ABGB.Versicherungsvertrag
