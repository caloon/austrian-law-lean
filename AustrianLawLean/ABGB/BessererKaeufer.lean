import AustrianLawLean.Grundlagen.Datum

/-!
# Verkauf mit Vorbehalt eines besseren Käufers (§§ 1083 bis 1085 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), im Vierundzwanzigsten Hauptstück „Von dem Kaufvertrage“: § 1083 (`NOR12018812`, Überschrift „Verkauf mit Vorbehalt eines besseren Käufers.“), § 1084 (`NOR12018813`), § 1085 (`NOR12018814`). Zum Kauf auf Probe siehe `ABGB.KaufAufProbe`, zur Bedingung `ABGB.Bedingung`.

Zitate:
* **§ 1083 ABGB:** „Wird das Kaufgeschäft mit dem Vorbehalte verabredet, daß der Verkäufer, wenn sich binnen einer bestimmten Zeit ein besserer Käufer meldet, denselben vorzuziehen befugt sey; so bleibt in dem Falle, daß das Kaufstück nicht übergeben worden, die Wirklichkeit des Vertrages bis zum Eintritte der Bedingung aufgeschoben.“
* **§ 1084 ABGB:** „Ist das Kaufstück übergeben worden, so ist der Kaufvertrag abgeschlossen; er wird aber durch den Eintritt der Bedingung wieder aufgelöset. Bey dem Mangel einer ausdrücklichen Zeitbestimmung wird der bey dem Kaufe auf die Probe angenommene Zeitraum vermuthet.“
* **§ 1085 ABGB:** „Ob der neue Käufer besser sey, beurtheilet der Verkäufer. Er kann den zweyten Käufer, wenn der erste auch noch mehr zahlen wollte, vorziehen. Bey der Auflösung des Vertrages heben sich die Nutzungen der Sache und des Geldes gegen einander auf. In Rücksicht der Verbesserungen oder Verschlimmerungen wird der Käufer gleich einem redlichen Besitzer behandelt.“

* **§ 1082 ABGB** (seit 1. Jänner 2007, BGBl. I Nr. 120/2005, `NOR40070128`): „Ist bei einem Kauf auf Probe keine Probezeit vereinbart worden, so kann der Verkäufer dem Käufer eine angemessene Frist als Probezeit setzen.“
* **§ 1082 ABGB** (bis 31. Dezember 2006, `NOR12018811`, am RIS mit `--datum 2006-12-31` gelesen): „Ist die Probezeit durch Verabredung nicht bestimmt worden, so wird sie bey beweglichen Sachen auf drey Tage, bey unbeweglichen aber auf ein Jahr angenommen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1083" --text --anzahl 10`, `"ABGB §1084"` und `"ABGB §1085"`: je 0 Treffer. Zu diesen Paragraphen steht im RIS (Justiz) kein Rechtssatz, der sie als Norm nennt; es gibt daher nichts zu zitieren. Volltextsuche am 15. 12. 2026 (Justiz): ‚besserer Käufer‘ 0 Treffer, ‚besseren Käufer‘ 2 Treffer (RS0081747 zur Vaterschaft, RS0018312 zur Gewährleistung, beide ohne Bezug), „§ 1084 ABGB“ 3 Treffer ohne Bezug (Grundbuch, Revisionsrekurs, Anfechtung); „ABGB §1082“ 2 Treffer (RS0018183, RS0024833, beide zur Zeit vor 2007 bzw. zum Handelsrecht, nicht zu § 1084). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen** (nicht als Spannung geführt, es gibt keine Rechtsprechung):
* **Welcher Eintritt „der Bedingung“?** § 1083 lässt die Wirklichkeit des Vertrages „bis zum Eintritte der Bedingung“ aufgeschoben sein, § 1084 lässt den übergebenen Vertrag „durch den Eintritt der Bedingung“ wieder aufgelöst werden. Die Bedingung des Vorbehalts ist, dass sich binnen der Zeit ein besserer Käufer meldet und der Verkäufer ihn vorzieht. Liest man „Eintritt“ in beiden Paragraphen gleich, wird der nicht übergebene Vertrag mit dem Vorziehen wirksam (Lesart eintrittIstVorziehen). Liest man § 1083 dahin, dass der Aufschub erst mit dem Ablauf der Zeit ohne Vorziehen endet, wird er dann wirksam und entfällt mit dem Vorziehen (Lesart eintrittIstAusbleiben). Das Modell führt beide Lesarten (`lesarten_aufschub_weichen_nur_ab`) und entscheidet nicht; sie unterscheiden sich nur beim nicht übergebenen Kaufstück und entschiedener Bedingung. Rechtsprechung dazu gibt es im RIS nicht.
* **Wann steht die Bedingung fest?** § 1083 nennt eine „bestimmte Zeit“, binnen der sich ein besserer Käufer meldet; § 1084 Satz 2 vermutet ohne ausdrückliche Zeitbestimmung den Zeitraum des Kaufs auf Probe. Das Modell nimmt das Ende dieser Zeit als Eingabe (`zeitende1084`) und die Probezeit als Eingabe (nach Lesart A die vom Verkäufer gesetzte Frist, siehe `ABGB.KaufAufProbe`); welche Probezeit es seit 2007 überhaupt gibt, ist die folgende Frage.
* **Welcher „bey dem Kaufe auf die Probe angenommene Zeitraum“ gilt, seit § 1082 keine gesetzliche Probezeit mehr nennt?** (Befund 14 von Offenes Recht, im Wortlaut offen.) Bis 31. 12. 2006 sagte § 1082, die Probezeit „wird“ bei beweglichen Sachen auf drei Tage, bei unbeweglichen auf ein Jahr „angenommen“; § 1084 Satz 2 verweist mit „angenommene Zeitraum“ erkennbar darauf. Seit 1. 1. 2007 sagt § 1082 nur, dass der Verkäufer eine angemessene Frist als Probezeit setzen „kann“; § 1084 wurde nicht geändert. **Lesart A** (`gesetzteFrist`): Gilt die Frist, die der Verkäufer entsprechend § 1082 setzt (als angemessen vorausgesetzt). **Lesart B** (`leerlauf`): Es gibt keinen angenommenen Zeitraum mehr, die Vermutung läuft leer, aus § 1084 ergibt sich ohne ausdrückliche Zeitbestimmung keine Frist. Beide lassen eine ausdrückliche Zeitbestimmung vorgehen und unterscheiden sich nur, wenn keine ausdrücklich bestimmt ist und der Verkäufer eine Frist gesetzt hat (`lesarten_zeit_weichen_ab_gdw`). **Belege:** Die Erläuterungen zur Regierungsvorlage des HaRÄG (ErläutRV 1058 BlgNR XXII. GP, Materialien, zu Z 11, § 1082 ABGB) sagen nur: »Mit dieser Regelung soll Art. 8 Nr. 18 EVHGB übernommen werden« und die »flexible Frist« in das ABGB zu verlagern; § 1084 kommt in den Materialien nicht vor (Volltextsuche im PDF nach „1084“ und „1083“: kein Treffer). Der Justizausschussbericht (1078 BlgNR XXII. GP) enthält zu den Paragraphen nichts. Eine Entscheidung gibt es nicht (siehe oben). Der Gesetzgeber hat also weder die Verweisung angepasst noch gesagt, was sie jetzt bedeutet. Das Modell entscheidet nicht; `zeitende1084` rechnet mit der Eingabe der Probezeit und entspricht damit Lesart A (`zeitende1084_ist_lesart_a`); die Eingabe ist hier die vom Verkäufer gesetzte Frist. Ob auch eine vereinbarte Probezeit (§ 1080 ff, `ABGB.KaufAufProbe`) ein „angenommener Zeitraum“ ist, regelt der Wortlaut nicht und ist eine weitere offene Frage. **Dritte Lesart, nicht geführt:** Gilt ohne Fristsetzung eine objektiv angemessene Zeit (Wertung des § 1082)? Sie ließe sich nur als Wertung ohne Tatsachengrundlage rechnen; das Modell führt A und B und sagt, dass auch diese Lesart denkbar ist.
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
* **Lesarten zu § 1084 Satz 2 (Wortlautfrage, Befund 14 von Offenes Recht):** Ohne ausdrückliche Zeitbestimmung gilt nach Lesart A die vom Verkäufer gesetzte Frist, nach Lesart B keine; sie weichen genau dann ab, wenn keine ausdrückliche Zeit bestimmt ist und eine Frist gesetzt wurde (`lesarten_zeit_weichen_ab_gdw`, Grenzen beidseitig in `lesarten_zeit_beispiel`). Wo keine Zeit bestimmbar ist, bleibt der Stand der Bedingung offen (`bedingungsstandL`, `ohne_zeit_offen`).

**Annahmen:** (1) Ob der Verkäufer den neuen Käufer für besser hält und ob er ihn vorzieht, sind Tatsachen und Eingaben; der Verkäufer entscheidet (§ 1085 Satz 1), das Modell prüft kein objektives „besser“. (2) Der Vorbehalt wurde verabredet; die Zeit ist ein gültiger Kalendertag und Eingabe. Der letzte Tag der bestimmten Zeit gehört noch zur Zeit. (3) Eine Meldung nach dem letzten Tag der bestimmten Zeit lässt die Bedingung nicht eintreten. (4) Beträge sind ganze Cent. (5) „Auflösung des Vertrages“ in § 1085 Satz 3 ist die Auflösung nach § 1084 durch den Eintritt der Bedingung.

## Nicht modelliert

* § 1083: Die Wirkungen des aufgeschobenen Vertrages im Schwebezustand (Pflichten, Verfügungen), die Übergabe selbst (Besitz, Eigentum).
* § 1084: Die Höhe der Kaufpreisrückzahlung im Einzelnen, die Verweisung auf die Probezeit im Einzelnen (siehe `ABGB.KaufAufProbe`).
* § 1085: Der Ersatz von Verbesserungen und Verschlimmerungen („gleich einem redlichen Besitzer“; die Behandlung des redlichen Besitzers regeln andere Vorschriften), die Beschaffenheit des „besseren“ Angebots.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1083 bis 1085 ABGB | `vorzug_unabhaengig_vom_mehrgebot`, `zeitende_ausdruecklich`, `zeitende_vermutet`, `bedingung_eingetreten_gdw`, `meldung_zu_spaet_kein_eintritt`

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

/-! ## Der vermutete Zeitraum seit 2007 (§ 1084 Satz 2, § 1082): zwei Lesarten -/

/-- Lesart zu § 1084 Satz 2: Was ist der „bey dem Kaufe auf die Probe angenommene Zeitraum“, seit § 1082 keine gesetzliche Probezeit mehr nennt? Das Gesetz sagt es nicht; keine Entscheidung (siehe Spannungen). -/
inductive Lesart1084 where
  /-- A: Es gilt die Frist, die der Verkäufer entsprechend § 1082 als Probezeit setzt (als angemessen vorausgesetzt). -/
  | gesetzteFrist
  /-- B: Es gibt keinen angenommenen Zeitraum mehr; die Vermutung läuft leer. -/
  | leerlauf
  deriving DecidableEq, Repr

/-- § 1084 Satz 2 nach Lesart `l`: letzter Tag der bestimmten Zeit, falls bestimmbar. `ausdruecklich`: die ausdrücklich bestimmte Zeit; `gesetzteFristEnde`: Ende der vom Verkäufer nach § 1082 gesetzten Frist (angemessen vorausgesetzt), falls er eine gesetzt hat. `none`: Aus § 1084 ergibt sich keine Zeit. Eine ausdrückliche Zeitbestimmung geht in beiden Lesarten vor. -/
def zeitende1084L (l : Lesart1084) (ausdruecklich gesetzteFristEnde : Option Datum) : Option Datum :=
  match ausdruecklich with
  | some d => some d
  | none =>
    match l with
    | .gesetzteFrist => gesetzteFristEnde
    | .leerlauf => none

/-- **Befund (§ 1084 Satz 2):** Eine ausdrückliche Zeitbestimmung geht in beiden Lesarten vor. -/
theorem zeitende_L_ausdruecklich (l : Lesart1084) (d : Datum) (f : Option Datum) :
    zeitende1084L l (some d) f = some d := by
  cases l <;> rfl

/-- **Befund (Lesarten zu § 1084 Satz 2):** Die Lesarten weichen genau dann ab, wenn keine ausdrückliche Zeit bestimmt ist und der Verkäufer eine Frist gesetzt hat. -/
theorem lesarten_zeit_weichen_ab_gdw (a f : Option Datum) :
    zeitende1084L .gesetzteFrist a f ≠ zeitende1084L .leerlauf a f ↔ a = none ∧ f ≠ none := by
  cases a <;> cases f <;> simp [zeitende1084L]

/-- Die bisherige Funktion `zeitende1084` ist Lesart A: Sie nimmt die Probezeit als gegeben. -/
theorem zeitende1084_ist_lesart_a (a : Option Datum) (p : Datum) :
    some (zeitende1084 a p) = zeitende1084L .gesetzteFrist a (some p) := by
  cases a <;> rfl

/-- Beispiel (Nicht-Leerheit, Grenzen): Ohne ausdrückliche Zeit und mit gesetzter Frist bis 14. 3. 2027 ergibt A den 14. 3. 2027, B nichts; mit ausdrücklicher Zeit bis 31. 3. 2027 beide den 31. 3.; ohne ausdrückliche Zeit und ohne gesetzte Frist beide nichts. -/
theorem lesarten_zeit_beispiel :
    zeitende1084L .gesetzteFrist none (some ⟨2027, 3, 14⟩) = some ⟨2027, 3, 14⟩ ∧
    zeitende1084L .leerlauf none (some ⟨2027, 3, 14⟩) = none ∧
    zeitende1084L .gesetzteFrist (some ⟨2027, 3, 31⟩) (some ⟨2027, 3, 14⟩) = some ⟨2027, 3, 31⟩ ∧
    zeitende1084L .leerlauf (some ⟨2027, 3, 31⟩) (some ⟨2027, 3, 14⟩) = some ⟨2027, 3, 31⟩ ∧
    zeitende1084L .gesetzteFrist none none = none ∧ zeitende1084L .leerlauf none none = none := by
  decide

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

/-- §§ 1083, 1084 Satz 2, 1085 nach Lesart `l` der Zeit: Stand der Bedingung, wenn die Zeit aus `zeitende1084L` hervorgeht; `none`, wenn keine Zeit bestimmbar ist (dann ist offen, ob die Bedingung aussteht oder ausgefallen ist; das Modell entscheidet nicht). Die übrigen Eingaben wie bei `bedingungsstand`. -/
def bedingungsstandL (l : Lesart1084) (ausdruecklich gesetzteFristEnde : Option Datum) (stichtag : Datum)
    (meldungAm : Option Datum) (vorgezogen : Bool) : Option Bedingungsstand :=
  (zeitende1084L l ausdruecklich gesetzteFristEnde).map fun ende => bedingungsstand ende stichtag meldungAm vorgezogen

/-- **Befund (§ 1084 Satz 2):** Der Stand der Bedingung bleibt genau dann offen (`none`), wenn keine Zeit bestimmbar ist (keine ausdrückliche, und nach Lesart B oder ohne gesetzte Frist auch keine vermutete). -/
theorem ohne_zeit_offen (l : Lesart1084) (a f : Option Datum) (s : Datum) (m : Option Datum) (v : Bool) :
    bedingungsstandL l a f s m v = none ↔ zeitende1084L l a f = none := by
  simp [bedingungsstandL]

/-- Beispiel (Grenzen, beide Lesarten): Ohne ausdrückliche Zeit und mit gesetzter Frist bis 14. 3. 2027 steht die Bedingung am 14. 3. nach Lesart A aus, am 15. 3. ist sie ausgefallen; nach Lesart B ist sie an beiden Tagen offen; mit Meldung am 14. 3. und Vorziehen ist sie nach A eingetreten, ohne Vorziehen oder bei Meldung am 15. 3. nicht. -/
theorem lesarten_zeit_stand_beispiel :
    bedingungsstandL .gesetzteFrist none (some ⟨2027, 3, 14⟩) ⟨2027, 3, 14⟩ none false = some .ausstehend ∧
    bedingungsstandL .gesetzteFrist none (some ⟨2027, 3, 14⟩) ⟨2027, 3, 15⟩ none false = some .ausgefallen ∧
    bedingungsstandL .leerlauf none (some ⟨2027, 3, 14⟩) ⟨2027, 3, 14⟩ none false = none ∧
    bedingungsstandL .leerlauf none (some ⟨2027, 3, 14⟩) ⟨2027, 3, 15⟩ none false = none ∧
    bedingungsstandL .gesetzteFrist none (some ⟨2027, 3, 14⟩) ⟨2027, 3, 15⟩ (some ⟨2027, 3, 14⟩) true = some .eingetreten ∧
    bedingungsstandL .gesetzteFrist none (some ⟨2027, 3, 14⟩) ⟨2027, 3, 15⟩ (some ⟨2027, 3, 14⟩) false = some .ausgefallen ∧
    bedingungsstandL .gesetzteFrist none (some ⟨2027, 3, 14⟩) ⟨2027, 3, 15⟩ (some ⟨2027, 3, 15⟩) true = some .ausgefallen ∧
    bedingungsstandL .leerlauf none (some ⟨2027, 3, 14⟩) ⟨2027, 3, 15⟩ (some ⟨2027, 3, 14⟩) true = none := by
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
