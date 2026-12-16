import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragsschluss: Grund der Schuldverhältnisse, Antrag, Annahmefrist und verspätete Annahme (§§ 859, 861, 862, 862a ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 859 (`NOR12018579`), § 861 (`NOR12018583`), § 862 (`NOR12018584`), § 862a (`NOR12019269`).

Zitate:
* **§ 859 ABGB:** „Die persönlichen Sachenrechte, vermöge welcher eine Person einer andern zu einer Leistung verbunden ist, gründen sich unmittelbar auf ein Gesetz; oder auf ein Rechtsgeschäft; oder auf eine erlittene Beschädigung.“
* **§ 861 ABGB:** „Wer sich erkläret, daß er jemanden sein Recht übertragen, das heißt, daß er ihm etwas gestatten, etwas geben, daß er für ihn etwas thun, oder seinetwegen etwas unterlassen wolle, macht ein Versprechen; nimmt aber der Andere das Versprechen gültig an, so kommt durch den übereinstimmenden Willen beyder Theile ein Vertrag zu Stande. So lange die Unterhandlungen dauern, und das Versprechen noch nicht gemacht, oder weder zum voraus, noch nachher angenommen ist, entsteht kein Vertrag.“
* **§ 862 ABGB:** „Das Versprechen (Antrag) muß innerhalb der vom Antragsteller bestimmten Frist angenommen werden. In Ermanglung einer solchen muß der einem Anwesenden oder mittels Fernsprechers von Person zu Person gemachte Antrag sogleich, der sonst einem Abwesenden gemachte Antrag längstens bis zu dem Zeitpunkte angenommen werden, in welchem der Antragsteller unter der Voraussetzung, daß sein Antrag rechtzeitig angekommen sei, bei rechtzeitiger und ordnungsmäßiger Absendung der Antwort deren Eintreffen erwarten darf; widrigenfalls ist der Antrag erloschen. Vor Ablauf der Annahmefrist kann der Antrag nicht zurückgenommen werden. Er erlischt auch nicht, wenn ein Teil während der Annahmefrist stirbt oder handlungsunfähig wird, sofern nicht ein anderer Wille des Antragstellers aus den Umständen hervorgeht.“
* **§ 862a ABGB:** „Als rechtzeitig gilt die Annahme, wenn die Erklärung innerhalb der Annahmefrist dem Antragsteller zugekommen ist. Trotz ihrer Verspätung kommt jedoch der Vertrag zustande, wenn der Antragsteller erkennen mußte, daß die Annahmeerklärung rechtzeitig abgesendet wurde, und gleichwohl seinen Rücktritt dem andern nicht unverzüglich anzeigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, jeweils die ersten zehn Rechtssätze mit Text gelesen: `ris.py judikatur "ABGB §859"` (64 Treffer), `"ABGB §861"` (206), `"ABGB §862"` (59), `"ABGB §862a"` (64). Nicht abgefragt: VwGH und VfGH, und die weiteren Treffer.
* **§ 859, OGH RS0013940** (`ECLI:AT:OGH0002:1990:RS0013940`, 17 Entscheidungen, zuletzt 2024): »Als Ausdruck des allgemeinen Gedankens der Privatautonomie gilt im Schuldrecht das Prinzip der Vertragsfreiheit, also auch der Entscheidungsfreiheit, ob und mit wem ein Vertrag geschlossen wird.« Ein Grundsatz, kein Rechenfall; nicht modelliert.
* **§ 859, OGH RS0013931** (`ECLI:AT:OGH0002:1977:RS0013931`): »Das mehrgliedrige Schuldverhältnis ist idR unteilbar.« Dazu `Teilschuld`.
* **§ 859, OGH RS0013923** (`ECLI:AT:OGH0002:1974:RS0013923`, 8 Entscheidungen): »Ein Gestaltungsrecht wird regelmäßig durch formlose empfangsbedürftige Willenserklärung ausgeübt, wird mit deren Zugang an den Empfänger wirksam und erlischt mit seiner Ausübung.« Weiter: »Es ist unwiderruflich, aber wegen Willensmängeln anfechtbar.« Das Modell führt die Gestaltungsrechte nicht.
* **§ 859, OGH RS0013941, RS0027780, RS0008869, RS0038475, RS0009357, RS0010540, RS0013936** (je gelesen): gemischte Verträge (RS0013941), wichtiger Grund bei Dauerschuldverhältnissen (RS0027780), Auslegung einer Rechtsschutzklausel (RS0008869), Handlungsformen der Gemeinde (RS0038475), vorbeugende Unterlassungsklage (RS0009357, RS0010540), Ausschreibung (RS0013936). Nicht modelliert.
* **§ 861, OGH RS0013973** (`ECLI:AT:OGH0002:1971:RS0013973`, 82 Entscheidungen, zuletzt 2026): »Zum Zustandekommen eines Kaufvertrages genügt grundsätzlich die Einigung über Kaufpreis und Kaufgegenstand. Dass Nebenpunkte nicht besprochen wurden, steht der Annahme des Zustandekommens eines Kaufvertrages nicht entgegen.« Dagegen **RS0013972** (`ECLI:AT:OGH0002:1959:RS0013972`): Der Vertrag sei »noch nicht abgeschlossen, wenn einzelne Fragen nach der Vereinbarung vorbehalten sind«. Das Modell enthält den Inhalt der Einigung nicht; es nimmt „Versprechen gemacht“ als Tatsache.
* **§ 861, OGH RS0014010** (`ECLI:AT:OGH0002:1962:RS0014010`, 22 Entscheidungen): Die Leistungen müssten sich aus dem Antrag »bei Auslegung nach den §§ 914, 915 ABGB und bei Berücksichtigung der Verkehrssitte wie der gesetzlichen Dispositivnormen feststellen lassen«; »Die Leistung muss mindestens bestimmbar sein.« **RS0042555**: Ob eine Offerte hinreichend bestimmt ist und einen endgültigen Bindungswillen ausdrückt, sei nur nach den Umständen des Einzelfalls zu beurteilen. Beides betrifft den Inhalt des Versprechens; nicht modelliert.
* **§ 861, OGH RS0013947, RS0014005** (je gelesen): Eine konkludente Handlung dürfe nur angenommen werden, wenn kein vernünftiger Grund übrig ist, daran zu zweifeln (RS0013947, dazu `Willenserklaerung`); bei Einigkeit der Parteien verliere der objektive Erklärungswert seine Bedeutung (RS0014005). Weitere gelesene Rechtssätze: RS0013954, RS0014012, RS0117563, RS0013936.
* **§ 862, OGH RS0014082** (`ECLI:AT:OGH0002:1970:RS0014082`, 5 Ob 138/70, zuletzt 2022): »Der Widerruf eines Antrages muß beim Empfänger spätestens gleichzeitig mit dem Anbot eintreffen.« Siehe Spannungen.
* **§ 862, OGH RS0014061** (`ECLI:AT:OGH0002:1976:RS0014061`, 13 Entscheidungen, zuletzt 2025): »Ein Offert erlischt, wenn es der Empfänger ablehnt oder nur unter Einschränkungen annimmt; der Empfänger kann auf den abgelehnten Antrag nicht mehr zurückgreifen.« Die Ablehnung als Erlöschensgrund ist nicht modelliert.
* **§ 862, OGH RS0013955** (`ECLI:AT:OGH0002:1990:RS0013955`): Wird der Offerent während der Bindungsfrist geschäftsunfähig, bleibe er gebunden (§ 862), doch müsse »die Annahmeerklärung des Oblaten als zugangsbedürftige Willenserklärung noch innerhalb der Bindungsfrist dem gesetzlichen Vertreter des Offerenten zugehen«. Der Satz bestätigt § 862 Satz 4 (`tod_ohne_anderen_willen_erlischt_nicht`) und ergänzt, an wen die Annahme zu richten ist (nicht modelliert).
* **§ 862, OGH RS0014094** (`ECLI:AT:OGH0002:1976:RS0014094`, 15 Entscheidungen): »Die Annahmeerklärung ist nach der Zugangstheorie (§ 862a ABGB) eine dem Offerenten zugangsbedürftige Willenserklärung.« Das Modell rechnet entsprechend mit dem Zugang (`Annahmelage.zugegangenAm`).
* **§ 862, OGH RS0014030, RS0014068, RS0014088, RS0013952, RS0014090** (je gelesen): Antrag als empfangsbedürftige Willenserklärung (RS0014030), Zugang bei einem Boten des Empfängers (RS0014068), Fristsetzung analog § 865 bei genehmigungsbedürftigen Vereinbarungen (RS0014088), widersprechende Geschäftsbedingungen (RS0013952), Verzicht und § 862 (RS0014090). Nicht modelliert.
* **§ 862a, OGH RS0014071** (`ECLI:AT:OGH0002:1980:RS0014071`, 26 Entscheidungen, zuletzt 2025): »Nach der Empfangstheorie ist eine Erklärung dem Adressaten dann zugekommen, wenn sie in eine solche Situation gebracht wurde, dass die Kenntnisnahme durch den Adressaten unter normalen Umständen erwartet werden kann«; **RS0014076** (`ECLI:AT:OGH0002:1977:RS0014076`): »Es genügt vielmehr, dass der Adressat die Möglichkeit hatte, die Erklärung zur Kenntnis zu nehmen.« Das Modell nimmt den Zeitpunkt des Zugangs als Eingabe; wann eine Erklärung „zugekommen“ ist, wird nicht berechnet.
* **§ 862a, OGH RS0014065** (`ECLI:AT:OGH0002:1982:RS0014065`): »Wer sich im Prozess auf den Zugang einer empfangsbedürftigen einseitigen Willenserklärung beruft, hat den Zugang dieser Erklärung zu behaupten und zu beweisen.« Beweislast; nicht modelliert.
* **§ 862a, OGH RS0014089, RS0014098, RS0014059, RS0028552, RS0108978, RS0130859** (je gelesen): Zugang nach den Umständen des Einzelfalls (RS0014089), Zugang bei Versicherungsmahnungen und Kündigungen (RS0014098, RS0014059, RS0028552), Annahme ohne Zugang schafft keinen Vertrag im Grundbuchverfahren (RS0108978), Zustimmung durch Unterbleiben der Zurückweisung (RS0130859). Nicht modelliert.
* Zu § 862a Satz 2 (verspätete Annahme trotz Erkennenmüssens) fand sich unter den ersten zehn Rechtssätzen keiner.

## Spannungen

* § 862 Satz 2 knüpft die Annahmefrist an „sogleich“ und an den Zeitpunkt, in dem der Antragsteller das Eintreffen der Antwort „erwarten darf“. Das Modell nimmt beide Zeitpunkte als Eingabe (`Frist.sogleichEnde`, `Frist.erwartetesEintreffen`); eine Rechtsprechung dazu wurde nicht gelesen.
* § 862a Satz 2 verlangt, dass der Antragsteller „erkennen mußte“, dass die Annahme rechtzeitig abgesendet wurde, und „nicht unverzüglich“ zurücktritt. Beides als Wertung bzw. Tatsache; eine Rechtsprechung dazu wurde nicht gelesen.
* **§ 862 Satz 3: Rücknahme des Antrags bis zum Zugang.** Wortlaut: § 862 Satz 3 „Vor Ablauf der Annahmefrist kann der Antrag nicht zurückgenommen werden.“ (`NOR12018584`) Rechtsprechung: OGH RS0014082: »Der Widerruf eines Antrages muß beim Empfänger spätestens gleichzeitig mit dem Anbot eintreffen.« Modell: Der Wortlaut nennt den Beginn der Bindung nicht; nach OGH RS0014082 wirkt eine Rücknahme, die dem Empfänger spätestens gleichzeitig mit dem Antrag zugeht. Beide Lesarten sind als `LesartRuecknahme` geführt (`lesarten_ruecknahme_weichen_nur_ab`, `lesarten_ruecknahme_beispiel`).

## Befunde

* **§ 859: Die drei Gründe sind Gesetz, Rechtsgeschäft und erlittene Beschädigung; das Modell nennt einen Grund, wenn einer vorliegt, und sagt bei keinem nicht „keine Verbindlichkeit“ (`grund_gdw`).**
* **§ 862: Eine bestimmte Frist hat Vorrang (`bestimmte_frist_vorrang`), sonst gilt „sogleich“ oder das erwartete Eintreffen (`ende_ohne_bestimmte_frist`); die Bindung dauert bis einschließlich des Fristendes (`gebunden_grenze`); der Antrag erlischt nicht durch Tod oder Handlungsunfähigkeit, außer bei anderem Willen (`tod_ohne_anderen_willen_erlischt_nicht`, `tod_mit_anderem_willen`).**
* **§ 862a: Rechtzeitig ist die Annahme genau bei Zugang bis zum Fristende (`rechtzeitig_gdw`); verspätet kommt der Vertrag zustande, wenn der Antragsteller erkennen musste, dass sie rechtzeitig abgesendet war, und nicht unverzüglich zurücktritt (`verspaetet_vertrag`, `ruecktritt_verhindert_vertrag`); war nicht rechtzeitig abgesendet, rettet eine offene Wertung nichts (`nicht_rechtzeitig_abgesendet`, `verspaetet_offen`).**
* **§ 861: Ohne Versprechen entsteht kein Vertrag, gleich wie die Annahme steht (`ohne_versprechen_kein_vertrag`); mit Versprechen kommt er zustande genau dann, wenn die Annahme rechtzeitig ist oder trotz Verspätung wirkt (`vertrag_gdw`).**
* **Nicht-Leerheit:** `annahme_beispiele`.

**Annahmen:** (1) Zeitpunkte sind ganze Zahlen einer beliebigen Einheit; „innerhalb der Annahmefrist“ heißt bis einschließlich des Fristendes (Lesart des Modells, im Wortlaut nicht ausdrücklich gesagt). (2) „Versprechen gemacht“, ‚rechtzeitig und ordnungsmäßig abgesendet‘ und „unverzüglich“ sind Tatsachen als Eingaben; „erkennen mußte“ ist eine Wertung. (3) Das Ergebnis `versprochenNichtAngenommen` heißt nur: Auf diesem Weg ist der Vertrag nicht zustande gekommen; andere Wege (Annahme nach § 864, neues Angebot) sind nicht berücksichtigt.

## Nicht modelliert

* § 859: Inhalt und Abgrenzung der Gründe, Vertragsfreiheit (RS0013940), gemischte Verträge (RS0013941).
* § 861: Inhalt und Bestimmtheit der Einigung (RS0013973, RS0013972, RS0014010, RS0042555), Auslegung der Erklärung, Abgrenzung der Aufforderung zur Anbotstellung.
* § 862: Ablehnung und Annahme unter Einschränkungen (RS0014061), an wen die Annahme bei Handlungsunfähigkeit zu richten ist (RS0013955), Fristsetzung bei genehmigungsbedürftigen Vereinbarungen (RS0014088).
* § 862a: Wann eine Erklärung „zugekommen“ ist (RS0014071, RS0014076, RS0014089), Beweislast (RS0014065), Zugang bei Boten und bei treuwidriger Vereitelung (RS0014068, RS0028552).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 859, 861, 862, 862a ABGB, OGH RS0014082 | `lesarten_ruecknahme_weichen_nur_ab`, `annahme_beispiele`

namespace AustrianLawLean.ABGB.Vertragsschluss

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Grund der persönlichen Sachenrechte (§ 859 ABGB) -/

/-- § 859: Die drei Gründe, auf die sich eine persönliche Sachenrechtsverbindlichkeit unmittelbar gründet. -/
inductive Grund where
  /-- „unmittelbar auf ein Gesetz“. -/
  | gesetz
  /-- „auf ein Rechtsgeschäft“. -/
  | rechtsgeschaeft
  /-- „auf eine erlittene Beschädigung“. -/
  | beschaedigung
  deriving DecidableEq, Repr

/-- Der Grund nach § 859, soweit er aus den Tatsachen folgt: Ein Schuldverhältnis hat genau dann einen Grund nach § 859, wenn eine
    der drei Quellen vorliegt. `none` heißt: keine der drei Quellen steht fest; das ist keine Aussage, dass keine Verbindlichkeit
    besteht (der Katalog ist nicht als abschließend modelliert; die Norm sagt „gründen sich unmittelbar auf“). -/
def grundVon (gesetz rechtsgeschaeft beschaedigung : Bool) : Option Grund :=
  if gesetz then some .gesetz
  else if rechtsgeschaeft then some .rechtsgeschaeft
  else if beschaedigung then some .beschaedigung
  else none

/-- **Befund (§ 859):** Liegt eine der drei Quellen vor, nennt das Modell einen Grund; sonst keinen (`none`, nicht „keine Verbindlichkeit“). -/
theorem grund_gdw (g r b : Bool) : (grundVon g r b).isSome = true ↔ g = true ∨ r = true ∨ b = true := by
  cases g <;> cases r <;> cases b <;> simp [grundVon]

/-! ## Antrag und Annahme (§§ 861, 862, 862a ABGB) -/

/-- Wie der Antrag gemacht wurde (§ 862 Satz 2). -/
inductive Antragsart where
  /-- Einem Anwesenden gemacht. -/
  | unterAnwesenden
  /-- Mittels Fernsprechers von Person zu Person gemacht. -/
  | fernsprecher
  /-- Einem Abwesenden gemacht (anders als per Fernsprecher). -/
  | unterAbwesenden
  deriving DecidableEq, Repr

/-- Die Angaben für die Annahmefrist (§ 862 Satz 1 und 2). Zeitpunkte sind ganze Zahlen einer beliebigen Zeiteinheit. -/
structure Frist where
  /-- Ende der vom Antragsteller bestimmten Frist, falls er eine bestimmt hat. -/
  bestimmtesEnde : Option Nat
  /-- Art des Antrags. -/
  art : Antragsart
  /-- Letzter Zeitpunkt, der noch als „sogleich“ gilt (Anwesende, Fernsprecher); Auslegung des Wortes „sogleich“, hier Eingabe. -/
  sogleichEnde : Nat
  /-- Zeitpunkt, in dem der Antragsteller bei rechtzeitiger Ankunft des Antrags und rechtzeitiger, ordnungsmäßiger Absendung der
      Antwort deren Eintreffen erwarten darf (Abwesende). Auslegung, hier Eingabe. -/
  erwartetesEintreffen : Nat
  deriving DecidableEq, Repr

/-- § 862 Satz 1 und 2: Ende der Annahmefrist. Eine bestimmte Frist hat Vorrang; sonst gilt für Anwesende und Fernsprecher
    „sogleich“, für Abwesende das erwartete Eintreffen der Antwort. -/
def Frist.ende (f : Frist) : Nat :=
  match f.bestimmtesEnde with
  | some e => e
  | none =>
    match f.art with
    | .unterAbwesenden => f.erwartetesEintreffen
    | _ => f.sogleichEnde

/-- **Befund (§ 862 Satz 1):** Eine vom Antragsteller bestimmte Frist hat Vorrang vor der Art des Antrags. -/
theorem bestimmte_frist_vorrang (e s w : Nat) (a : Antragsart) : (Frist.mk (some e) a s w).ende = e := by
  simp [Frist.ende]

/-- **Befund (§ 862 Satz 2):** Ohne bestimmte Frist hängt das Ende von der Art des Antrags ab. -/
theorem ende_ohne_bestimmte_frist (s w : Nat) :
    (Frist.mk none .unterAnwesenden s w).ende = s ∧ (Frist.mk none .fernsprecher s w).ende = s ∧
    (Frist.mk none .unterAbwesenden s w).ende = w := by
  simp [Frist.ende]

/-- § 862 Satz 3: Vor Ablauf der Annahmefrist kann der Antrag nicht zurückgenommen werden. `jetzt` ist der Zeitpunkt der
    Rücknahme; die Frist läuft bis einschließlich ihres Endes (wie bei der Rechtzeitigkeit nach § 862a). -/
def Frist.gebunden (f : Frist) (jetzt : Nat) : Bool := jetzt ≤ f.ende

/-- **Befund (§ 862 Satz 3):** Am letzten Tag der Frist ist der Antragsteller noch gebunden, danach nicht mehr (Grenze beidseitig). -/
theorem gebunden_grenze (f : Frist) : f.gebunden f.ende = true ∧ f.gebunden (f.ende + 1) = false := by
  simp [Frist.gebunden]

/-- Wie der Satz „Vor Ablauf der Annahmefrist kann der Antrag nicht zurückgenommen werden“ gelesen wird. Der Wortlaut nennt den Beginn der
    Bindung nicht. -/
inductive LesartRuecknahme where
  /-- Nach dem bloßen Wortlaut ist die Rücknahme erst nach Ablauf der Annahmefrist wirksam. -/
  | nurNachAblauf
  /-- Auch eine Rücknahme, die dem Empfänger spätestens gleichzeitig mit dem Antrag zugeht, ist wirksam (RS0014082). -/
  | auchBisZumZugangDesAntrags
  deriving DecidableEq, Repr

/-- § 862 Satz 3: Ist die Rücknahme des Antrags wirksam? `zugangAntrag` und `zugangRuecknahme` sind die Zeitpunkte, zu denen Antrag und
    Rücknahme dem Empfänger zugehen. -/
def Frist.ruecknahmeWirksam (l : LesartRuecknahme) (f : Frist) (zugangAntrag zugangRuecknahme : Nat) : Bool :=
  decide (f.ende < zugangRuecknahme) || (l == .auchBisZumZugangDesAntrags && decide (zugangRuecknahme ≤ zugangAntrag))

/-- **Befund (§ 862 Satz 3):** Nach Ablauf der Frist ist die Rücknahme in beiden Lesarten wirksam (der Antrag ist dann ohnehin erloschen). -/
theorem ruecknahme_nach_ablauf (l : LesartRuecknahme) (f : Frist) (za zr : Nat) (h : f.ende < zr) :
    f.ruecknahmeWirksam l za zr = true := by
  simp [Frist.ruecknahmeWirksam, h]

/-- **Befund (Lesarten zu § 862 Satz 3):** Die Lesarten weichen nur ab, wenn die Rücknahme spätestens gleichzeitig mit dem Antrag zugeht und die Frist
    nicht abgelaufen ist. -/
theorem lesarten_ruecknahme_weichen_nur_ab (f : Frist) (za zr : Nat)
    (h : f.ruecknahmeWirksam .nurNachAblauf za zr ≠ f.ruecknahmeWirksam .auchBisZumZugangDesAntrags za zr) :
    zr ≤ za ∧ ¬ f.ende < zr := by
  by_cases h1 : f.ende < zr <;> by_cases h2 : zr ≤ za <;> simp_all [Frist.ruecknahmeWirksam]

/-- **Befund (Lesarten zu § 862 Satz 3), Grenze beidseitig:** Frist bis 10; Antrag geht bei 5 zu. Eine Rücknahme bei 5 ist nach der Lesart der
    Rechtsprechung wirksam, bei 6 nicht, nach dem bloßen Wortlaut keine von beiden; bei 11 sind beide Lesarten wirksam. -/
theorem lesarten_ruecknahme_beispiel :
    let f : Frist := ⟨some 10, .unterAbwesenden, 0, 0⟩
    f.ruecknahmeWirksam .auchBisZumZugangDesAntrags 5 5 = true ∧ f.ruecknahmeWirksam .auchBisZumZugangDesAntrags 5 6 = false ∧
    f.ruecknahmeWirksam .nurNachAblauf 5 5 = false ∧ f.ruecknahmeWirksam .nurNachAblauf 5 11 = true := by
  decide

/-- § 862 Satz 4: Der Antrag erlischt nicht, wenn ein Teil während der Annahmefrist stirbt oder handlungsunfähig wird, es sei denn,
    ein anderer Wille des Antragstellers geht aus den Umständen hervor. `true` heißt: Der Antrag erlischt deswegen. -/
def erloeschtDurchTodOderHandlungsunfaehigkeit (teilStirbtOderWirdHandlungsunfaehig : Bool) (andererWille : Bool) : Bool :=
  teilStirbtOderWirdHandlungsunfaehig && andererWille

/-- **Befund (§ 862 Satz 4):** Ohne anderen Willen des Antragstellers erlischt der Antrag durch Tod oder Handlungsunfähigkeit nicht. -/
theorem tod_ohne_anderen_willen_erlischt_nicht (t : Bool) : erloeschtDurchTodOderHandlungsunfaehigkeit t false = false := by
  simp [erloeschtDurchTodOderHandlungsunfaehigkeit]

/-- **Befund (§ 862 Satz 4):** Mit anderem Willen erlischt der Antrag genau dann, wenn ein Teil gestorben oder handlungsunfähig geworden ist. -/
theorem tod_mit_anderem_willen (t : Bool) : erloeschtDurchTodOderHandlungsunfaehigkeit t true = t := by
  simp [erloeschtDurchTodOderHandlungsunfaehigkeit]

/-- Die Lage der Annahmeerklärung (§ 862a). -/
structure Annahmelage where
  /-- Zeitpunkt, zu dem die Annahmeerklärung dem Antragsteller zugekommen ist. -/
  zugegangenAm : Nat
  /-- Die Annahmeerklärung wurde rechtzeitig (und ordnungsmäßig) abgesendet. -/
  rechtzeitigAbgesendet : Bool
  /-- Der Antragsteller musste erkennen, dass die Annahmeerklärung rechtzeitig abgesendet wurde (Wertung). -/
  musstErkennen : Wertung
  /-- Der Antragsteller zeigt seinen Rücktritt dem anderen unverzüglich an. -/
  ruecktrittUnverzueglich : Bool
  deriving DecidableEq, Repr

/-- Ausgang der Annahme nach § 862 und § 862a. -/
inductive Annahme where
  /-- Die Annahme ist rechtzeitig, der Vertrag kommt zustande. -/
  | rechtzeitig
  /-- Trotz Verspätung kommt der Vertrag zustande (§ 862a Satz 2). -/
  | vertragTrotzVerspaetung
  /-- Verspätet, der Antrag ist erloschen (§ 862 Satz 2 „widrigenfalls“). -/
  | verspaetetAntragErloschen
  /-- Verspätet; ob der Vertrag trotzdem zustande kommt, hängt an der offenen Wertung „musste erkennen“. -/
  | offen
  deriving DecidableEq, Repr

/-- § 862a: Rechtzeitig ist die Annahme, wenn die Erklärung innerhalb der Annahmefrist zugekommen ist. Sonst kommt der Vertrag trotz
    Verspätung zustande, wenn der Antragsteller erkennen musste, dass die Annahme rechtzeitig abgesendet wurde, und er den Rücktritt
    nicht unverzüglich anzeigt. Feststehendes (nicht rechtzeitig abgesendet, Rücktritt angezeigt) schlägt die offene Wertung. -/
def Annahmelage.ausgang (f : Frist) (a : Annahmelage) : Annahme :=
  if a.zugegangenAm ≤ f.ende then .rechtzeitig
  else if !a.rechtzeitigAbgesendet || a.ruecktrittUnverzueglich then .verspaetetAntragErloschen
  else match a.musstErkennen with
    | .ja => .vertragTrotzVerspaetung
    | .nein => .verspaetetAntragErloschen
    | .offen => .offen

/-- **Befund (§ 862a Satz 1):** Die Annahme ist rechtzeitig genau dann, wenn sie spätestens am Ende der Frist zugekommen ist (Grenze beidseitig). -/
theorem rechtzeitig_gdw (f : Frist) (a : Annahmelage) : a.ausgang f = .rechtzeitig ↔ a.zugegangenAm ≤ f.ende := by
  obtain ⟨z, r, m, u⟩ := a
  cases r <;> cases m <;> cases u <;> simp [Annahmelage.ausgang] <;> omega

/-- **Befund (§ 862a Satz 2):** Eine verspätete Annahme begründet den Vertrag, wenn der Antragsteller erkennen musste, dass sie
    rechtzeitig abgesendet war, und seinen Rücktritt nicht unverzüglich anzeigt. -/
theorem verspaetet_vertrag (f : Frist) (z : Nat) (h : f.ende < z) :
    (Annahmelage.mk z true .ja false).ausgang f = .vertragTrotzVerspaetung := by
  have : ¬ z ≤ f.ende := by omega
  simp [Annahmelage.ausgang, this]

/-- **Befund (§ 862a Satz 2):** Zeigt der Antragsteller den Rücktritt unverzüglich an, kommt der Vertrag nicht zustande, auch wenn er
    erkennen musste, dass die Annahme rechtzeitig abgesendet war. -/
theorem ruecktritt_verhindert_vertrag (f : Frist) (z : Nat) (h : f.ende < z) (m : Wertung) :
    (Annahmelage.mk z true m true).ausgang f = .verspaetetAntragErloschen := by
  have : ¬ z ≤ f.ende := by omega
  simp [Annahmelage.ausgang, this]

/-- **Befund (§ 862a Satz 2):** War die Annahme nicht rechtzeitig abgesendet, rettet auch eine offene Wertung den Vertrag nicht
    (feststehend schlägt offen). -/
theorem nicht_rechtzeitig_abgesendet (f : Frist) (z : Nat) (h : f.ende < z) (m : Wertung) (u : Bool) :
    (Annahmelage.mk z false m u).ausgang f = .verspaetetAntragErloschen := by
  have : ¬ z ≤ f.ende := by omega
  simp [Annahmelage.ausgang, this]

/-- **Befund (§ 862a Satz 2):** Ob der Antragsteller erkennen musste, ist die einzige offene Frage: Bei offener Wertung (sonst
    unbeanstandet) ist der Ausgang offen, bei `nein` ist der Antrag erloschen. -/
theorem verspaetet_offen (f : Frist) (z : Nat) (h : f.ende < z) :
    (Annahmelage.mk z true .offen false).ausgang f = .offen ∧ (Annahmelage.mk z true .nein false).ausgang f = .verspaetetAntragErloschen := by
  have : ¬ z ≤ f.ende := by omega
  simp [Annahmelage.ausgang, this]

/-! ## Zustandekommen des Vertrages (§ 861 ABGB) -/

/-- Stand der Verhandlung nach § 861. -/
inductive Stand where
  /-- „So lange die Unterhandlungen dauern“ und noch kein Versprechen gemacht: kein Vertrag. -/
  | verhandlung
  /-- Versprechen gemacht, aber (noch) nicht angenommen: kein Vertrag. -/
  | versprochenNichtAngenommen
  /-- Versprechen und gültige Annahme: Vertrag. -/
  | vertrag
  /-- Ob der Vertrag zustande kam, hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 861: Ein Vertrag kommt zustande, wenn ein Versprechen gemacht und gültig angenommen ist. Die Gültigkeit der Annahme folgt
    aus § 862 und § 862a (`Annahme`); eine bloße Verhandlung ist kein Versprechen. -/
def Stand.von (versprechenGemacht : Bool) (annahme : Annahme) : Stand :=
  if !versprechenGemacht then .verhandlung
  else match annahme with
    | .rechtzeitig => .vertrag
    | .vertragTrotzVerspaetung => .vertrag
    | .verspaetetAntragErloschen => .versprochenNichtAngenommen
    | .offen => .offen

/-- **Befund (§ 861 Satz 2):** Ohne Versprechen entsteht kein Vertrag, gleich wie die Annahme steht (auch bei offener Annahme). -/
theorem ohne_versprechen_kein_vertrag (a : Annahme) : Stand.von false a = .verhandlung := by
  simp [Stand.von]

/-- **Befund (§ 861 Satz 1):** Mit Versprechen kommt der Vertrag zustande genau dann, wenn die Annahme rechtzeitig ist oder trotz
    Verspätung zustande kommt. -/
theorem vertrag_gdw (a : Annahme) :
    Stand.von true a = .vertrag ↔ a = .rechtzeitig ∨ a = .vertragTrotzVerspaetung := by
  cases a <;> simp [Stand.von]

/-- Beispiele (alle Ausgänge): Frist bis 10, Annahme am Ende, einen Tick danach, danach mit Erkennenmüssen, mit Rücktritt, offen. -/
theorem annahme_beispiele :
    let f : Frist := ⟨some 10, .unterAbwesenden, 0, 0⟩
    (Annahmelage.mk 10 true .nein false).ausgang f = .rechtzeitig ∧ (Annahmelage.mk 11 true .nein false).ausgang f = .verspaetetAntragErloschen ∧
    (Annahmelage.mk 11 true .ja false).ausgang f = .vertragTrotzVerspaetung ∧ (Annahmelage.mk 11 true .ja true).ausgang f = .verspaetetAntragErloschen ∧
    (Annahmelage.mk 11 true .offen false).ausgang f = .offen ∧
    Stand.von true ((Annahmelage.mk 10 true .nein false).ausgang f) = .vertrag ∧ Stand.von false .rechtzeitig = .verhandlung ∧
    Stand.von true .verspaetetAntragErloschen = .versprochenNichtAngenommen ∧ Stand.von true .offen = .offen := by
  decide

end AustrianLawLean.ABGB.Vertragsschluss
