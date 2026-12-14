import AustrianLawLean.Grundlagen.Datum

/-!
# Verkauf mit Vorbehalt eines besseren Käufers (§§ 1083 bis 1085 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), im Vierundzwanzigsten Hauptstück „Von dem Kaufvertrage“: § 1083 (`NOR12018812`, Überschrift „Verkauf mit Vorbehalt eines besseren Käufers.“), § 1084 (`NOR12018813`), § 1085 (`NOR12018814`). Zum Kauf auf Probe siehe `ABGB.KaufAufProbe`, zur Bedingung `ABGB.Bedingung`.

Zitate:
* **§ 1083 ABGB:** „Wird das Kaufgeschäft mit dem Vorbehalte verabredet, daß der Verkäufer, wenn sich binnen einer bestimmten Zeit ein besserer Käufer meldet, denselben vorzuziehen befugt sey; so bleibt in dem Falle, daß das Kaufstück nicht übergeben worden, die Wirklichkeit des Vertrages bis zum Eintritte der Bedingung aufgeschoben.“
* **§ 1084 ABGB:** „Ist das Kaufstück übergeben worden, so ist der Kaufvertrag abgeschlossen; er wird aber durch den Eintritt der Bedingung wieder aufgelöset. Bey dem Mangel einer ausdrücklichen Zeitbestimmung wird der bey dem Kaufe auf die Probe angenommene Zeitraum vermuthet.“
* **§ 1085 ABGB:** „Ob der neue Käufer besser sey, beurtheilet der Verkäufer. Er kann den zweyten Käufer, wenn der erste auch noch mehr zahlen wollte, vorziehen. Bey der Auflösung des Vertrages heben sich die Nutzungen der Sache und des Geldes gegen einander auf. In Rücksicht der Verbesserungen oder Verschlimmerungen wird der Käufer gleich einem redlichen Besitzer behandelt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1083" --text --anzahl 10`, `"ABGB §1084"` und `"ABGB §1085"`: je 0 Treffer. Zu diesen Paragraphen steht im RIS (Justiz) kein Rechtssatz, der sie als Norm nennt; es gibt daher nichts zu zitieren. Nicht abgefragt: VwGH und VfGH, und Entscheidungen, die den Vorbehalt eines besseren Käufers ohne Normangabe behandeln (Volltextsuche nicht versucht).

## Spannungen

**Wortlautfragen** (nicht als Spannung geführt, es gibt keine Rechtsprechung):
* **Welcher Eintritt „der Bedingung“?** § 1083 lässt die Wirklichkeit des Vertrages „bis zum Eintritte der Bedingung“ aufgeschoben sein, § 1084 lässt den übergebenen Vertrag „durch den Eintritt der Bedingung“ wieder aufgelöst werden. Die Bedingung des Vorbehalts ist, dass sich binnen der Zeit ein besserer Käufer meldet und der Verkäufer ihn vorzieht. Liest man „Eintritt“ in beiden Paragraphen gleich, wird der nicht übergebene Vertrag mit dem Vorziehen wirksam (Lesart eintrittIstVorziehen). Liest man § 1083 dahin, dass der Aufschub erst mit dem Ablauf der Zeit ohne Vorziehen endet, wird er dann wirksam und entfällt mit dem Vorziehen (Lesart eintrittIstAusbleiben). Das Modell führt beide Lesarten (`lesarten_aufschub_weichen_nur_ab`) und entscheidet nicht; sie unterscheiden sich nur beim nicht übergebenen Kaufstück und entschiedener Bedingung. Rechtsprechung dazu gibt es im RIS nicht.
* **Wann steht die Bedingung fest?** § 1083 nennt eine „bestimmte Zeit“, binnen der sich ein besserer Käufer meldet; § 1084 Satz 2 vermutet ohne ausdrückliche Zeitbestimmung den Zeitraum des Kaufs auf Probe. Das Modell nimmt das Ende dieser Zeit als Eingabe (`zeitende1084`) und die Probezeit als Eingabe aus `ABGB.KaufAufProbe`.
* **Befugnis, keine Pflicht:** § 1083 gibt dem Verkäufer die Befugnis, den besseren Käufer „vorzuziehen“. Das Modell lässt die Bedingung nur eintreten, wenn der Verkäufer den neuen Käufer wirklich vorzieht (Eingabe), nicht schon mit der Meldung.
* **Verhältnis der Gebote:** § 1085 Satz 2 erlaubt dem Verkäufer, den zweiten Käufer auch dann vorzuziehen, wenn der erste noch mehr zahlen wollte; das Modell lässt die Entscheidung allein vom Urteil des Verkäufers abhängen (`vorzug_unabhaengig_vom_mehrgebot`).
* **Meldung nach der Zeit:** § 1083 nennt nur die Meldung „binnen“ der bestimmten Zeit. Eine spätere Meldung lässt das Modell die Bedingung nicht eintreten lassen (Annahme 3).

## Befunde

* **§ 1084 Satz 1: Ist das Kaufstück übergeben, ist der Kaufvertrag abgeschlossen und wird durch den Eintritt der Bedingung (Vorziehen eines besseren Käufers) wieder aufgelöst (`uebergeben_wirksam_bis_eintritt`, `uebergeben_aufgeloest_bei_eintritt`).**
* **§ 1083: Ist das Kaufstück nicht übergeben, bleibt die Wirklichkeit des Vertrages aufgeschoben, solange die Bedingung aussteht (`nicht_uebergeben_aufgeschoben`).**
* **§ 1084 Satz 2: Ohne ausdrückliche Zeitbestimmung gilt der Zeitraum des Kaufs auf Probe (`zeitende_ausdruecklich`, `zeitende_vermutet`).**
* **§ 1085 Satz 1 und 2: Ob der neue Käufer besser ist, beurteilt der Verkäufer; er kann den zweiten Käufer auch vorziehen, wenn der erste mehr zahlen wollte (`bedingung_eingetreten_gdw`, `vorzug_unabhaengig_vom_mehrgebot`, `meldung_zu_spaet_kein_eintritt`).**
* **§ 1085 Satz 3: Bei der Auflösung heben sich die Nutzungen der Sache und des Geldes gegeneinander auf: Der Käufer behält die Nutzungen der Sache, der Verkäufer die des Geldes, keine Zahlung dafür (`nutzungen_heben_sich_auf`, `rueckabwicklung_beispiel`).**
* **Lesarten zu § 1083 (Wortlautfrage):** `lesarten_aufschub_weichen_nur_ab`.

**Annahmen:** (1) Ob der Verkäufer den neuen Käufer für besser hält und ob er ihn vorzieht, sind Tatsachen und Eingaben; der Verkäufer entscheidet (§ 1085 Satz 1), das Modell prüft kein objektives „besser“. (2) Der Vorbehalt wurde verabredet; die Zeit ist ein gültiger Kalendertag und Eingabe. Der letzte Tag der bestimmten Zeit gehört noch zur Zeit. (3) Eine Meldung nach dem letzten Tag der bestimmten Zeit lässt die Bedingung nicht eintreten. (4) Beträge sind ganze Cent. (5) „Auflösung des Vertrages“ in § 1085 Satz 3 ist die Auflösung nach § 1084 durch den Eintritt der Bedingung.

## Nicht modelliert

* § 1083: Die Wirkungen des aufgeschobenen Vertrages im Schwebezustand (Pflichten, Verfügungen), die Übergabe selbst (Besitz, Eigentum).
* § 1084: Die Höhe der Kaufpreisrückzahlung im Einzelnen, die Verweisung auf die Probezeit im Einzelnen (siehe `ABGB.KaufAufProbe`).
* § 1085: Der Ersatz von Verbesserungen und Verschlimmerungen („gleich einem redlichen Besitzer“; die Behandlung des redlichen Besitzers regeln andere Vorschriften), die Beschaffenheit des „besseren“ Angebots.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.BessererKaeufer

open AustrianLawLean.Grundlagen (Datum)

/-! ## Eintritt der Bedingung (§§ 1083, 1085) -/

/-- Stand der Bedingung „besserer Käufer“. -/
inductive Bedingungsstand where
  /-- Die bestimmte Zeit läuft noch und der Verkäufer hat niemanden vorgezogen. -/
  | ausstehend
  /-- Ein besserer Käufer hat sich binnen der Zeit gemeldet und der Verkäufer hat ihn vorgezogen. -/
  | eingetreten
  /-- Die Zeit ist abgelaufen, ohne dass der Verkäufer einen besseren Käufer vorgezogen hätte. -/
  | ausgefallen
  deriving DecidableEq, Repr

/-- § 1085 Satz 1 und 2: Der Verkäufer beurteilt, ob der neue Käufer besser ist, und kann ihn auch vorziehen, wenn der erste noch mehr zahlen wollte; das Mehrgebot des ersten Käufers (zweites Argument) ändert daran nichts. -/
def vorzieht1085 (verkaeuferHaeltFuerBesser : Bool) (_ersterWolltMehrZahlen : Bool) : Bool := verkaeuferHaeltFuerBesser

/-- **Befund (§ 1085 Satz 2):** Ob der Verkäufer den zweiten Käufer vorzieht, hängt nicht davon ab, ob der erste noch mehr zahlen wollte. -/
theorem vorzug_unabhaengig_vom_mehrgebot (u m m' : Bool) : vorzieht1085 u m = vorzieht1085 u m' := rfl

/-- Letzter Tag der bestimmten Zeit nach § 1083 und § 1084 Satz 2: die ausdrücklich bestimmte Zeit, sonst (Vermutung) die Probezeit des Kaufs auf Probe. -/
def zeitende1084 (ausdruecklich : Option Datum) (probezeitEnde : Datum) : Datum :=
  match ausdruecklich with
  | some d => d
  | none => probezeitEnde

/-- **Befund (§ 1084 Satz 2):** Eine ausdrückliche Zeitbestimmung geht vor. -/
theorem zeitende_ausdruecklich (d p : Datum) : zeitende1084 (some d) p = d := rfl

/-- **Befund (§ 1084 Satz 2):** Ohne ausdrückliche Zeitbestimmung gilt die Probezeit. -/
theorem zeitende_vermutet (p : Datum) : zeitende1084 none p = p := rfl

/-- §§ 1083, 1085: Stand der Bedingung. `ende`: letzter Tag der bestimmten Zeit; `stichtag`: Tag der Betrachtung; `meldungAm`: Tag, an dem sich ein neuer Käufer gemeldet hat; `vorgezogen`: Der Verkäufer zieht ihn vor (Ergebnis von vorzieht1085). Eingetreten ist die Bedingung, wenn sich binnen der Zeit ein Käufer meldet und der Verkäufer ihn vorzieht (Annahmen 1 bis 3). -/
def bedingungsstand (ende stichtag : Datum) (meldungAm : Option Datum) (vorgezogen : Bool) : Bedingungsstand :=
  match meldungAm with
  | some d =>
    if Datum.le d ende && vorgezogen then .eingetreten
    else if Datum.le stichtag ende then .ausstehend else .ausgefallen
  | none => if Datum.le stichtag ende then .ausstehend else .ausgefallen

/-- **Befund (§ 1083, § 1085):** Meldet sich binnen der Zeit ein neuer Käufer und zieht der Verkäufer ihn vor, ist die Bedingung eingetreten (nur dann, wenn beides zutrifft). -/
theorem bedingung_eingetreten_gdw (ende s d : Datum) (v : Bool) (h : Datum.le d ende = true) :
    bedingungsstand ende s (some d) v = .eingetreten ↔ v = true := by
  cases v <;> simp [bedingungsstand, h] <;> split <;> simp

/-- **Befund (§ 1083):** Meldet sich ein Käufer erst nach dem letzten Tag der bestimmten Zeit, tritt die Bedingung nicht ein, auch wenn der Verkäufer ihn vorziehen wollte. -/
theorem meldung_zu_spaet_kein_eintritt (ende s d : Datum) (v : Bool) (h : Datum.lt ende d = true) :
    bedingungsstand ende s (some d) v ≠ .eingetreten := by
  have h' : Datum.le d ende = false := Datum.le_eq_false_of_lt d _ h
  cases v <;> simp [bedingungsstand, h'] <;> split <;> simp

/-- **Befund (§ 1083, Grenze):** Ohne Meldung steht die Bedingung am letzten Tag der Zeit noch aus, am Tag danach ist sie ausgefallen; ebenso nach einer Meldung ohne Vorziehen. -/
theorem ausstehend_bis_letzter_tag :
    bedingungsstand ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ none false = .ausstehend ∧
    bedingungsstand ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ none false = .ausgefallen ∧
    bedingungsstand ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ (some ⟨2027, 3, 10⟩) false = .ausstehend ∧
    bedingungsstand ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 10⟩) false = .ausgefallen ∧
    bedingungsstand ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 10⟩) true = .eingetreten := by
  decide +kernel

/-! ## Wirkung auf den Vertrag (§§ 1083, 1084) -/

/-- Lesart zum Aufschub nach § 1083: Der Aufschub endet mit dem Vorziehen (der „Eintritt der Bedingung“ ist das Vorziehen) oder mit dem Ablauf der Zeit ohne Vorziehen. -/
inductive LesartAufschub where
  /-- Eintritt der Bedingung ist das Vorziehen des besseren Käufers (wie in § 1084). -/
  | eintrittIstVorziehen
  /-- Die Wirksamkeit tritt ein, wenn die Zeit ohne Vorziehen abläuft. -/
  | eintrittIstAusbleiben
  deriving DecidableEq, Repr

/-- Lage des Vertrags mit dem ersten Käufer. -/
inductive Lage where
  /-- Die Wirklichkeit des Vertrages ist aufgeschoben (§ 1083). -/
  | aufgeschoben
  /-- Der Vertrag ist wirksam. -/
  | wirksam
  /-- Der Vertrag war abgeschlossen und ist durch den Eintritt der Bedingung wieder aufgelöst (§ 1084). -/
  | aufgeloest
  /-- Der nicht übergebene Vertrag wird nicht wirksam. -/
  | nichtWirksam
  deriving DecidableEq, Repr

/-- §§ 1083, 1084: Lage des Vertrags mit dem ersten Käufer. Übergeben: Der Vertrag ist abgeschlossen und wird durch den Eintritt aufgelöst. Nicht übergeben: Der Vertrag bleibt bis zum Eintritt aufgeschoben (nach der Lesart wird er danach wirksam oder wirksam nur ohne Eintritt). -/
def lage1083 (l : LesartAufschub) (uebergeben : Bool) (b : Bedingungsstand) : Lage :=
  if uebergeben then
    match b with
    | .eingetreten => .aufgeloest
    | _ => .wirksam
  else
    match l, b with
    | _, .ausstehend => .aufgeschoben
    | .eintrittIstVorziehen, .eingetreten => .wirksam
    | .eintrittIstVorziehen, .ausgefallen => .nichtWirksam
    | .eintrittIstAusbleiben, .eingetreten => .nichtWirksam
    | .eintrittIstAusbleiben, .ausgefallen => .wirksam

/-- **Befund (§ 1084 Satz 1):** Ist das Kaufstück übergeben, ist der Kaufvertrag abgeschlossen und bleibt es, solange die Bedingung nicht eintritt (in beiden Lesarten). -/
theorem uebergeben_wirksam_bis_eintritt (l : LesartAufschub) :
    lage1083 l true .ausstehend = .wirksam ∧ lage1083 l true .ausgefallen = .wirksam := by
  cases l <;> decide

/-- **Befund (§ 1084 Satz 1):** Mit dem Eintritt der Bedingung wird der übergebene Vertrag wieder aufgelöst (in beiden Lesarten). -/
theorem uebergeben_aufgeloest_bei_eintritt (l : LesartAufschub) : lage1083 l true .eingetreten = .aufgeloest := by
  cases l <;> decide

/-- **Befund (§ 1083):** Ist das Kaufstück nicht übergeben, bleibt die Wirklichkeit des Vertrages aufgeschoben, solange die Bedingung aussteht (in beiden Lesarten). -/
theorem nicht_uebergeben_aufgeschoben (l : LesartAufschub) : lage1083 l false .ausstehend = .aufgeschoben := by
  cases l <;> decide

/-- **Befund (Lesarten zu § 1083):** Die Lesarten weichen nur ab, wenn das Kaufstück nicht übergeben und die Bedingung entschieden ist (eingetreten oder ausgefallen); dann sind sie gerade vertauscht. -/
theorem lesarten_aufschub_weichen_nur_ab (u : Bool) (b : Bedingungsstand)
    (h : lage1083 .eintrittIstVorziehen u b ≠ lage1083 .eintrittIstAusbleiben u b) :
    u = false ∧ b ≠ .ausstehend := by
  cases u <;> cases b <;> simp_all [lage1083]

/-! ## Auflösung und Nutzungen (§ 1085 Satz 3) -/

/-- Abwicklung bei der Auflösung des Vertrages. -/
structure Rueckabwicklung where
  /-- Der Käufer gibt die Sache zurück. -/
  sacheZurueck : Bool
  /-- Der Verkäufer gibt den Kaufpreis zurück (Cent). -/
  preisZurueck : Nat
  /-- Nutzungen der Sache, die der Käufer behält (Cent). -/
  kaeuferBehaelt : Nat
  /-- Nutzungen des Geldes, die der Verkäufer behält (Cent). -/
  verkaeuferBehaelt : Nat
  /-- Zahlung für die Nutzungen (Cent); die Nutzungen heben sich auf. -/
  zahlungFuerNutzungen : Nat
  deriving DecidableEq, Repr

/-- § 1085 Satz 3: Bei der Auflösung heben sich die Nutzungen der Sache und des Geldes gegeneinander auf. -/
def rueckabwicklung1085 (preis nutzungSache nutzungGeld : Nat) : Rueckabwicklung :=
  ⟨true, preis, nutzungSache, nutzungGeld, 0⟩

/-- **Befund (§ 1085 Satz 3):** Der Käufer behält die Nutzungen der Sache, der Verkäufer die des Geldes; für die Nutzungen wird nichts gezahlt, gleich wie die beiden Beträge ausfallen. -/
theorem nutzungen_heben_sich_auf (p a b : Nat) :
    (rueckabwicklung1085 p a b).zahlungFuerNutzungen = 0 ∧ (rueckabwicklung1085 p a b).kaeuferBehaelt = a ∧
    (rueckabwicklung1085 p a b).verkaeuferBehaelt = b ∧ (rueckabwicklung1085 p a b).preisZurueck = p := ⟨rfl, rfl, rfl, rfl⟩

/-- Beispiel (Nicht-Leerheit): Kaufpreis 100 000 Cent, Nutzung der Sache 7 000 Cent, Nutzung des Geldes 3 000 Cent: Der Käufer behält 7 000, der Verkäufer 3 000, nichts wird gezahlt. -/
theorem rueckabwicklung_beispiel :
    rueckabwicklung1085 100000 7000 3000 = ⟨true, 100000, 7000, 3000, 0⟩ := by decide

/-! ## Ein durchgerechneter Fall -/

/-- Beispiel (Nicht-Leerheit, Grenzen): Zeit bis 31. 3. 2027. Meldung am 31. 3. und Vorziehen: eingetreten; Meldung am 1. 4. oder Verkäufer zieht nicht vor: nicht eingetreten; ohne Meldung am 31. 3. ausstehend, am 1. 4. ausgefallen. Dazu die Lage übergeben und nicht übergeben in beiden Lesarten. -/
theorem durchgerechneter_fall :
    bedingungsstand ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ (some ⟨2027, 3, 31⟩) true = .eingetreten ∧
    bedingungsstand ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 4, 1⟩) true = .ausgefallen ∧
    bedingungsstand ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 31⟩) false = .ausgefallen ∧
    bedingungsstand ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ none false = .ausstehend ∧
    bedingungsstand ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ none false = .ausgefallen ∧
    lage1083 .eintrittIstVorziehen true .eingetreten = .aufgeloest ∧
    lage1083 .eintrittIstVorziehen false .eingetreten = .wirksam ∧ lage1083 .eintrittIstAusbleiben false .eingetreten = .nichtWirksam ∧
    lage1083 .eintrittIstVorziehen false .ausgefallen = .nichtWirksam ∧ lage1083 .eintrittIstAusbleiben false .ausgefallen = .wirksam := by
  decide +kernel

end AustrianLawLean.ABGB.BessererKaeufer
