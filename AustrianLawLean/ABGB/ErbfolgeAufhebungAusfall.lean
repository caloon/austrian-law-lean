import AustrianLawLean.Grundlagen.Wertung

/-!
# Aufhebung letztwilliger Verfügungen bei Verlust der Angehörigenstellung, Ausfall des eingesetzten Erben, Fälle der gesetzlichen Erbfolge (§§ 725 bis 728 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 725 (`NOR40172951`, „3. durch Verlust der Angehörigenstellung“), § 726 (`NOR40172952`, „4. durch Ausfall des eingesetzten Erben“), § 727 (`NOR40172953`, „Fälle der gesetzlichen Erbfolge“), § 728 (`NOR40172954`). Der Widerruf und die Aufhebung letztwilliger Verfügungen im Übrigen (§§ 713 bis 724) steht in `ABGB.TestamentWiderruf`, die gesetzliche Erbfolge selbst (§§ 730 bis 741, 744 bis 746) in `ABGB.Erbrecht`, die Erbantrittserklärung (§§ 797 bis 805) in `ABGB.Erbantritt`.

Zitate:
* **§ 725 Abs 1 ABGB:** „Mit Auflösung der Ehe, der eingetragenen Partnerschaft oder der Lebensgemeinschaft zu Lebzeiten des Verstorbenen werden davor errichtete letztwillige Verfügungen, soweit sie den früheren Ehegatten, eingetragenen Partner oder Lebensgefährten betreffen, aufgehoben, es sei denn, dass der Verstorbene ausdrücklich das Gegenteil angeordnet hat. Das Gleiche gilt für die Aufhebung der Abstammung oder den Widerruf oder die Aufhebung der Adoption, auch wenn sie nach dem Erbfall erfolgt, für letztwillige Verfügungen zugunsten des früheren Angehörigen.“
* **§ 725 Abs 2 ABGB:** „Die letztwillige Anordnung wird im Zweifel auch dann aufgehoben, wenn der Verstorbene oder die letztwillig bedachte Person das gerichtliche Verfahren zur Auflösung der Ehe oder eingetragenen Partnerschaft oder zum Widerruf oder zur Aufhebung der Adoption eingeleitet hat. Das Gleiche gilt auch für den Fall, dass der Verstorbene das gerichtliche Abstammungsverfahren eingeleitet hat, wenn sich in der Folge herausstellt, dass der vermeintliche Angehörige tatsächlich nicht vom Verstorbenen abstammt.“
* **§ 726 ABGB:** „Wenn weder ein Erbe noch ein Nacherbe die Erbschaft annehmen will oder kann, fällt das Erbrecht auf die gesetzlichen Erben. Diese sind verpflichtet, die übrigen Verfügungen des Verstorbenen zu befolgen.“
* **§ 727 ABGB:** „Wenn der Verstorbene seinen letzten Willen nicht gültig erklärt oder nicht über sein gesamtes Vermögen verfügt hat oder wenn die eingesetzten Erben die Verlassenschaft nicht annehmen können oder wollen, kommt es ganz oder zum Teil zur gesetzlichen Erbfolge.“
* **§ 728 ABGB:** „Mangels einer gültigen Erklärung des letzten Willens fällt die gesamte Verlassenschaft den gesetzlichen Erben zu. Hat der Verstorbene über einen Teil seines Vermögens nicht gültig verfügt, so kommt allein dieser den gesetzlichen Erben zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 725 (8 Treffer, alle gelesen), § 726 (22 Treffer, die ersten zehn gelesen, die übrigen zwölf nicht abgefragt), § 727 (2 Treffer, gelesen), § 728 (0 Treffer). Nicht abgefragt: VwGH und VfGH.
* **§ 725, OGH RS0132603** (`ECLI:AT:OGH0002:2019:RS0132603`, zuletzt 2Ob71/24s, 28. 5. 2024): »Der Wille des Erblassers, eine während aufrechter Ehe, eingetragener Partnerschaft oder Lebensgemeinschaft errichtete letztwillige Verfügung solle betreffend den Partner auch im Fall der Auflösung der Ehe, der eingetragenen Partnerschaft oder der Lebensgemeinschaft zu Lebzeiten des Verstorbenen aufrecht bleiben, muss sich aus der Auslegung einer letztwilligen Verfügung ergeben und daher in deren Wortlaut zumindest angedeutet sein (§ 553 ABGB).« Siehe Spannungen.
* **§ 725, OGH RS0134832** (`ECLI:AT:OGH0002:2024:RS0134832`, 2Ob23/25h, 29. 4. 2025): § 725 Abs 2 sei zur Vermeidung von Wertungswidersprüchen ‚in gleicher Weise wie § 725 Abs 1 ABGB‘ auszulegen; der Ehepartner könne die Begünstigung auch im Fall des Abs 2 »nur beanspruchen, wenn in der letztwilligen Verfügung ein Hinweis enthalten ist, dass die Zuwendungen auch im Fall der Auflösung der Ehe gebühren soll.« Das Modell führt es (`abs2`: ohne Hinweis im Zweifel aufgehoben).
* **§ 725, OGH RS0134818** (`ECLI:AT:OGH0002:2024:RS0134818`, 2Ob71/24s, 28. 5. 2024): Die letztwillige Zuwendung erlösche nach Abs 2 unabhängig davon, ob die Scheidungsklage vom Verstorbenen oder von der bedachten Person eingebracht wurde, und unabhängig davon, wer das Scheitern der Ehe veranlasst hat. Das Modell führt beide Einleiter gleich (`abs2_einleiter_gleich`).
* **§ 725, OGH RS0133760** (`ECLI:AT:OGH0002:2021:RS0133760`, 2Ob71/24s, 28. 5. 2024): »§ 725 Abs 1 Satz 1 ABGB erfasst auch solche letztwillige Verfügungen, die der Erblasser vor Eingehen einer Ehe, eingetragenen Partnerschaft oder Lebensgemeinschaft errichtet hat.« Das Modell verlangt nur, dass die Verfügung vor der Auflösung errichtet wurde, nicht nach dem Eingehen.
* **§ 725, OGH RS0133866** (`ECLI:AT:OGH0002:2021:RS0133866`, zuletzt 2Ob47/24m, 15. 10. 2024) und **RS0134154** (`ECLI:AT:OGH0002:2022:RS0134154`, 2Ob97/22m, 6. 9. 2022): Die Lebensgemeinschaft ist eine eheähnliche Verbindung nach einem beweglichen System aus seelischer Verbundenheit und in der Regel Wohn-, Wirtschafts- und Geschlechtsgemeinschaft; ihre Beendigung lasse sich »nur anhand der konkreten Umstände des Einzelfalls beantworten«. Das Modell führt das Eintreten der Auflösung als Wertung (`Lage1.eingetreten`).
* **§ 725, OGH RS0016304 und RS0025305** (je gelesen): Vermutung des Widerrufs nach § 724 und Veräußerung der vermachten Sache. Nicht modelliert (siehe `ABGB.TestamentWiderruf`).
* **§ 726**: Die gelesenen Rechtssätze (etwa **RS0012811** `ECLI:AT:OGH0002:1970:RS0012811`, **RS0012808**, **RS0109928**, **RS0012810**) betreffen nach ihrem Inhalt das außerordentliche Erbrecht der Vermächtnisnehmer, das nach dem heutigen Wortlaut in § 749 steht (siehe `ABGB.ErbfolgeVerwandtschaftVermaechtnis`); zum Ausfall des eingesetzten Erben nach dem heutigen Wortlaut des § 726 wurde unter den zehn gelesenen kein Rechtssatz gefunden. Ob die Rechtssätze zur früheren Fassung auf § 749 übertragbar sind, ist an den Rechtssätzen selbst nicht geprüft.
* **§ 727, OGH RS0015358** (`ECLI:AT:OGH0002:1931:RS0015358`, zuletzt 9Ob71/00g, 15. 3. 2000): »Die Anordnung in einem Testament, daß die Geschwister des Erblassers in keinem Fall etwas erhalten sollten, behält auch für den Fall des Eintrittes der gesetzlichen Erbfolge ihre Geltung und wirkt auch gegen die Nachkommen der Geschwister.« **RS0012815** (`ECLI:AT:OGH0002:1992:RS0012815`, 4Ob1591/92, 29. 9. 1992): Für die Ansicht, das gesetzliche Verwandtenerbrecht setze ein besonderes Naheverhältnis voraus, fehle »im positiven österreichischen Recht jede Grundlage«. Beide sind vor dem ErbRÄG 2015 ergangen und nicht modelliert.

## Spannungen

### § 725 Abs 1: „ausdrücklich das Gegenteil angeordnet“ gegen „zumindest angedeutet“
**Art:** Ergänzung

**Wortlaut:** § 725 Abs 1 „es sei denn, dass der Verstorbene ausdrücklich das Gegenteil angeordnet hat“ (`NOR40172951`)

**Rechtsprechung:** OGH RS0132603 (2Ob71/24s, 28. 5. 2024): Der Wille, die Verfügung solle auch nach der Auflösung aufrecht bleiben, müsse sich aus der Auslegung ergeben und ‚in deren Wortlaut zumindest angedeutet sein (§ 553 ABGB)‘.

**Modell:** Der Wortlaut nennt als Ausnahme nur die ausdrückliche Anordnung; ob eine bloße Andeutung genügt, sagt er nicht (`Lesart.wortlaut` liefert dort `offen`). Die Rechtsprechung lässt die Andeutung genügen (`Lesart.rechtsprechung` liefert `nein`). Die Lesarten gehen genau bei der Andeutung auseinander (`abs1_lesarten_weichen_ab`, Beispiel `beispiele_725`).

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 725 Abs 1 Satz 1 sagt „davor errichtete“; am Tag der Auflösung selbst sagt der Wortlaut nichts. Das Modell trifft dort keine Aussage (`offen`, `abs1_grenze_errichtung`).
* § 725 Abs 1 Satz 1 sagt „zu Lebzeiten des Verstorbenen“; am Todestag selbst sagt der Wortlaut nichts. Das Modell trifft dort keine Aussage (`abs1_grenze_lebzeiten`).
* § 725 Abs 1 Satz 2 sagt „Das Gleiche gilt“; ob dazu auch das Erfordernis „davor errichtet“ zählt, sagt der Wortlaut nicht. Das Modell wendet es auch auf Satz 2 an.
* § 725 Abs 2 Satz 1 nennt die Lebensgemeinschaft nicht und kein gerichtliches Verfahren zu ihrer Auflösung; das Modell kennt dort kein Verfahren, also keine Aussage.
* § 725 Abs 2 sagt „im Zweifel“; was Zweifel begründet, sagt der Wortlaut nicht. Das Modell folgt RS0134832: ohne Hinweis in der Verfügung wird im Zweifel aufgehoben, mit Hinweis trifft Abs 2 keine Aussage.
* § 726 sagt „annehmen will oder kann“, § 727 „nicht annehmen können oder wollen“; das Modell liest beide gleich: Ein Berufener fällt aus, wenn er nicht will oder nicht kann.

## Befunde

* **§ 725 Abs 1: Mit der Auflösung der Ehe, der eingetragenen Partnerschaft oder der Lebensgemeinschaft zu Lebzeiten sind davor errichtete Verfügungen zugunsten des früheren Partners aufgehoben, es sei denn, der Verstorbene hat das Gegenteil angeordnet (`abs1_ehe_aufgehoben`, `abs1_ausdrueckliches_gegenteil`); Aufhebung der Abstammung oder der Adoption wirkt auch nach dem Erbfall (`abs1_abstammung_nach_erbfall`).**
* **§ 725 Abs 2: Wer ein Auflösungsverfahren einleitet (der Verstorbene oder die bedachte Person), löst im Zweifel dieselbe Aufhebung aus; bei der Abstammung nur, wenn der Verstorbene das Verfahren einleitete und sich die Nichtabstammung herausstellt (`abs2_einleiter_gleich`, `abs2_abstammung_nur_verstorbener`, `abs2_dritter_keine_aussage`).**
* **§ 726: Fallen alle Erben und Nacherben aus, geht das Erbrecht auf die gesetzlichen Erben, die die übrigen Verfügungen zu befolgen haben; sonst trifft § 726 keine Aussage (`ausfall726_gdw`, `ausfall726_ein_annehmender_keine_aussage`).**
* **§§ 727, 728: Ohne gültige Verfügung fällt die gesamte Verlassenschaft den gesetzlichen Erben zu, bei teilweise gültiger Verfügung allein der nicht gültig verfügte Teil (`gesetzlicher_teil_ohne_gueltige`, `gesetzlicher_teil_plus_gueltiger`, `gesetzlicher_teil_grenze`).**
* **Nicht-Leerheit:** `beispiele_725`, `beispiele_726`, `beispiele_727_728` erreichen jeden Ausgang.

**Annahmen:** (1) Zeitpunkte sind Tage als natürliche Zahlen. (2) Beträge sind ganze Cent. (3) Ob die Verfügung den früheren Partner betrifft, ist eine Tatsache als Eingabe (`betrifft`). (4) Das Eintreten einer Auflösung ist eine Wertung (bei Ehe und Partnerschaft eine Tatsache, bei der Lebensgemeinschaft nach RS0134154 Einzelfallsache); eine offene Wertung bleibt offen. (5) Was ein „gültig“ verfügter und von den Erben angenommener Teil der Verlassenschaft ist, ist Eingabe (`gueltigCent`).

## Nicht modelliert

* § 725: der Umfang des „soweit sie … betreffen“ im Einzelnen (das Modell prüft die Verfügung als Ganzes oder gar nicht), die Verfügungen vor dem Eingehen der Beziehung im Einzelnen (RS0133760), die Rechtsfolgen bei Teilaufhebung, die Beweislast, die Vermutung des Widerrufs nach § 724 (siehe `ABGB.TestamentWiderruf`).
* § 726: die Verteilung unter mehreren gesetzlichen Erben (siehe `ABGB.Erbrecht`), die Rangfolge von Erben und Nacherben, der Ausfall nur eines Teils der Erben und die Anwachsung (siehe `ABGB.ErbeinsetzungAnwachsung`), der Gehalt der „übrigen Verfügungen“ im Einzelnen.
* § 725 Abs 2: der Zeitbezug (Verfahren zu Lebzeiten eingeleitet, Verfügung davor errichtet); das Modell nimmt das Vorliegen des Verfahrens als Eingabe.
* § 727: die Gründe der Ungültigkeit des letzten Willens (siehe `ABGB.TestamentForm`, `ABGB.Testierfaehigkeit`), die Gründe des Nichtannehmenkönnens (Erbunfähigkeit, Erbunwürdigkeit, siehe `ABGB.Erbunwuerdigkeit`).
* § 728: die Aufteilung des gesetzlich zufallenden Teils (siehe `ABGB.Erbrecht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 725 bis 728 ABGB (Aufhebung von Verfügungen bei Eheende und Abstammung, Ausfall von Berufenen, gesetzlicher Teil), OGH RS0132603, RS0134832 | `abs1_grenze_errichtung`, `abs1_grenze_lebzeiten`, `abs1_lesarten_weichen_ab`, `ausfall726_gdw`, `gesetzlicher_teil_grenze`

namespace AustrianLawLean.ABGB.ErbfolgeAufhebungAusfall

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 725: Verlust der Angehörigenstellung -/

/-- Das Ereignis, das die Angehörigenstellung beendet (§ 725 Abs 1). Die ersten drei Fälle sind Satz 1, die letzten drei Satz 2. -/
inductive Ereignis where
  /-- Auflösung der Ehe (Satz 1). -/
  | eheAufgeloest
  /-- Auflösung der eingetragenen Partnerschaft (Satz 1). -/
  | partnerschaftAufgeloest
  /-- Auflösung der Lebensgemeinschaft (Satz 1). -/
  | lebensgemeinschaftAufgeloest
  /-- Aufhebung der Abstammung (Satz 2). -/
  | abstammungAufgehoben
  /-- Widerruf der Adoption (Satz 2). -/
  | adoptionWiderrufen
  /-- Aufhebung der Adoption (Satz 2). -/
  | adoptionAufgehoben
  deriving DecidableEq, Repr

/-- Gehört das Ereignis zu Satz 1 („zu Lebzeiten des Verstorbenen“)? -/
def Ereignis.istSatz1 : Ereignis → Bool
  | .eheAufgeloest | .partnerschaftAufgeloest | .lebensgemeinschaftAufgeloest => true
  | _ => false

/-- Was die letztwillige Verfügung zum Fortgelten nach der Auflösung sagt (§ 725 Abs 1 Satz 1 letzter Halbsatz). -/
inductive Hinweis where
  /-- Der Verstorbene hat ausdrücklich das Gegenteil angeordnet. -/
  | ausdruecklich
  /-- Der Wille zum Fortgelten ist im Wortlaut der Verfügung nur angedeutet. -/
  | angedeutet
  /-- Die Verfügung enthält keinen Hinweis. -/
  | keiner
  deriving DecidableEq, Repr

/-- Lesarten der Ausnahme in § 725 Abs 1 (siehe Spannungen). -/
inductive Lesart where
  /-- Wortlaut: nur die ausdrückliche Anordnung ist genannt. -/
  | wortlaut
  /-- OGH RS0132603: der Wille muss im Wortlaut zumindest angedeutet sein. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 725 Abs 1 Satz 1 letzter Halbsatz: Hat der Verstorbene „ausdrücklich das Gegenteil angeordnet“? `ja` bei ausdrücklicher Anordnung, `nein` ohne Hinweis; bei bloßer Andeutung der Wortlaut `offen`, die Rechtsprechung `ja`. -/
def gegenteilAngeordnet (l : Lesart) : Hinweis → Wertung
  | .ausdruecklich => ja
  | .keiner => nein
  | .angedeutet => match l with
    | .wortlaut => offen
    | .rechtsprechung => ja

/-- Die Lage nach § 725 Abs 1. -/
structure Lage1 where
  /-- Das Ereignis, das die Angehörigenstellung beendet. -/
  ereignis : Ereignis
  /-- Ob das Ereignis eingetreten ist (Tatsache, bei der Lebensgemeinschaft Wertung, RS0134154). -/
  eingetreten : Wertung
  /-- Tag des Ereignisses. -/
  ereignisTag : Nat
  /-- Todestag des Verstorbenen. -/
  todestag : Nat
  /-- Tag der Errichtung der letztwilligen Verfügung. -/
  errichtetTag : Nat
  /-- Betrifft die Verfügung den früheren Angehörigen („soweit sie … betreffen“, „zugunsten des früheren Angehörigen“)? -/
  betrifft : Bool
  /-- Hinweis in der Verfügung zum Fortgelten. -/
  hinweis : Hinweis
  deriving Repr

/-- § 725 Abs 1: Sind die zeitlichen Voraussetzungen erfüllt? Die Verfügung ist davor errichtet (Errichtung vor dem Ereignis); bei Satz 1 liegt das Ereignis „zu Lebzeiten“ vor dem Todestag, bei Satz 2 darf es auch nach dem Erbfall liegen. -/
def Lage1.zeitlichErfuellt (l : Lage1) : Bool :=
  l.errichtetTag < l.ereignisTag && (!l.ereignis.istSatz1 || l.ereignisTag < l.todestag)

/-- § 725 Abs 1: Wird die Verfügung aufgehoben? `ja`: aufgehoben. `nein`: Die Aufhebung entfällt wegen des angeordneten Gegenteils. `offen`: Abs 1 trifft keine Aussage (Voraussetzungen nicht erfüllt oder offen, oder der Wortlaut lässt die Andeutung offen). -/
def abs1 (les : Lesart) (l : Lage1) : Wertung :=
  if l.zeitlichErfuellt && l.betrifft then
    match l.eingetreten with
    | ja => nicht (gegenteilAngeordnet les l.hinweis)
    | _ => offen
  else offen

/-- Wer hat das gerichtliche Verfahren eingeleitet (§ 725 Abs 2)? -/
inductive Einleiter where
  /-- Der Verstorbene. -/
  | verstorbener
  /-- Die letztwillig bedachte Person. -/
  | bedachte
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Das eingeleitete gerichtliche Verfahren (§ 725 Abs 2). -/
inductive Verfahren where
  /-- Auflösung der Ehe (Satz 1). -/
  | eheAufloesung
  /-- Auflösung der eingetragenen Partnerschaft (Satz 1). -/
  | partnerschaftAufloesung
  /-- Widerruf der Adoption (Satz 1). -/
  | adoptionWiderruf
  /-- Aufhebung der Adoption (Satz 1). -/
  | adoptionAufhebung
  /-- Abstammungsverfahren (Satz 2). -/
  | abstammung
  deriving DecidableEq, Repr

/-- Die Lage nach § 725 Abs 2. -/
structure Lage2 where
  /-- Das Verfahren. -/
  verfahren : Verfahren
  /-- Wer es eingeleitet hat. -/
  einleiter : Einleiter
  /-- Beim Abstammungsverfahren: Hat sich herausgestellt, dass der vermeintliche Angehörige nicht vom Verstorbenen abstammt? -/
  nichtAbstammungErgeben : Bool
  /-- Betrifft die Anordnung den früheren oder vermeintlichen Angehörigen? -/
  betrifft : Bool
  /-- Hinweis in der Verfügung zum Fortgelten. -/
  hinweis : Hinweis
  deriving Repr

/-- § 725 Abs 2: Sind die Voraussetzungen des Verfahrens erfüllt? Satz 1: Verstorbener oder bedachte Person hat eines der vier Verfahren eingeleitet. Satz 2: der Verstorbene hat das Abstammungsverfahren eingeleitet und die Nichtabstammung hat sich ergeben. -/
def Lage2.verfahrenErfuellt (l : Lage2) : Bool :=
  match l.verfahren with
  | .abstammung => l.einleiter == .verstorbener && l.nichtAbstammungErgeben
  | _ => l.einleiter == .verstorbener || l.einleiter == .bedachte

/-- § 725 Abs 2: Wird die Anordnung im Zweifel aufgehoben? `ja`, wenn das Verfahren die Voraussetzungen erfüllt, die Anordnung den Angehörigen betrifft und die Verfügung keinen Hinweis auf das Fortgelten enthält (RS0134832); sonst trifft Abs 2 keine Aussage (`offen`). -/
def abs2 (l : Lage2) : Wertung :=
  if l.verfahrenErfuellt && l.betrifft then
    match l.hinweis with
    | .keiner => ja
    | _ => offen
  else offen

/-- Beispiel einer Lage nach Abs 1: Ehe aufgelöst an Tag 100, Verfügung am Tag 50 errichtet, Todestag 200. -/
def eheMuster (h : Hinweis) : Lage1 :=
  ⟨.eheAufgeloest, ja, 100, 200, 50, true, h⟩

/-- **Befund (§ 725 Abs 1 Satz 1):** Wird die Ehe zu Lebzeiten aufgelöst und enthält die davor errichtete Verfügung zugunsten des früheren Ehegatten keinen Hinweis, ist sie aufgehoben, in beiden Lesarten. -/
theorem abs1_ehe_aufgehoben (les : Lesart) : abs1 les (eheMuster .keiner) = ja := by
  cases les <;> decide

/-- **Befund (§ 725 Abs 1 Satz 1 letzter Halbsatz):** Hat der Verstorbene ausdrücklich das Gegenteil angeordnet, entfällt die Aufhebung, in beiden Lesarten. -/
theorem abs1_ausdrueckliches_gegenteil (les : Lesart) : abs1 les (eheMuster .ausdruecklich) = nein := by
  cases les <;> decide

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau bei einer bloßen Andeutung auseinander: Der Wortlaut sagt `offen`, die Rechtsprechung `nein`. -/
theorem abs1_lesarten_weichen_ab (h : Hinweis) :
    abs1 .wortlaut (eheMuster h) ≠ abs1 .rechtsprechung (eheMuster h) ↔ h = .angedeutet := by
  cases h <;> decide

/-- **Befund (§ 725 Abs 1 Satz 1, Grenze beidseitig, „davor errichtet“):** Am Tag vor der Auflösung errichtet: aufgehoben; am Tag der Auflösung selbst und danach: keine Aussage. -/
theorem abs1_grenze_errichtung (les : Lesart) :
    abs1 les ⟨.eheAufgeloest, ja, 100, 200, 99, true, .keiner⟩ = ja ∧
    abs1 les ⟨.eheAufgeloest, ja, 100, 200, 100, true, .keiner⟩ = offen ∧
    abs1 les ⟨.eheAufgeloest, ja, 100, 200, 101, true, .keiner⟩ = offen := by
  cases les <;> decide

/-- **Befund (§ 725 Abs 1 Satz 1, Grenze beidseitig, „zu Lebzeiten“):** Einen Tag vor dem Tod aufgelöst: aufgehoben; am Todestag selbst und danach: keine Aussage. -/
theorem abs1_grenze_lebzeiten (les : Lesart) :
    abs1 les ⟨.eheAufgeloest, ja, 199, 200, 50, true, .keiner⟩ = ja ∧
    abs1 les ⟨.eheAufgeloest, ja, 200, 200, 50, true, .keiner⟩ = offen ∧
    abs1 les ⟨.eheAufgeloest, ja, 201, 200, 50, true, .keiner⟩ = offen := by
  cases les <;> decide

/-- **Befund (§ 725 Abs 1 Satz 2):** Die Aufhebung der Abstammung wirkt auch, wenn sie nach dem Erbfall erfolgt (Ereignistag nach dem Todestag). -/
theorem abs1_abstammung_nach_erbfall (les : Lesart) :
    abs1 les ⟨.abstammungAufgehoben, ja, 300, 200, 50, true, .keiner⟩ = ja := by
  cases les <;> decide

/-- **Befund (§ 725 Abs 1):** Betrifft die Verfügung den früheren Angehörigen nicht, trifft Abs 1 keine Aussage; ebenso bei offenem Eintreten oder verneintem Eintreten der Auflösung. -/
theorem abs1_ohne_voraussetzung_keine_aussage (les : Lesart) (h : Hinweis) :
    abs1 les ⟨.eheAufgeloest, ja, 100, 200, 50, false, h⟩ = offen ∧
    abs1 les ⟨.lebensgemeinschaftAufgeloest, offen, 100, 200, 50, true, h⟩ = offen ∧
    abs1 les ⟨.eheAufgeloest, nein, 100, 200, 50, true, h⟩ = offen := by
  cases les <;> cases h <;> decide

/-- Beispiele Abs 2: Ehescheidungsverfahren, vom Verstorbenen eingeleitet, ohne Hinweis. -/
def verfahrenMuster (v : Verfahren) (e : Einleiter) (h : Hinweis) : Lage2 :=
  ⟨v, e, true, true, h⟩

/-- **Befund (§ 725 Abs 2 Satz 1, RS0134818):** Ob der Verstorbene oder die bedachte Person das Verfahren einleitet, ist gleichgültig; ohne Hinweis ist die Anordnung im Zweifel aufgehoben, für jedes der vier Verfahren. -/
theorem abs2_einleiter_gleich (v : Verfahren) (hv : v ≠ .abstammung) :
    abs2 (verfahrenMuster v .verstorbener .keiner) = ja ∧ abs2 (verfahrenMuster v .bedachte .keiner) = ja := by
  cases v <;> first | exact absurd rfl hv | decide

/-- **Befund (§ 725 Abs 2 Satz 2):** Beim Abstammungsverfahren zählt nur der Verstorbene als Einleiter, und die Nichtabstammung muss sich ergeben haben; sonst trifft Abs 2 keine Aussage. -/
theorem abs2_abstammung_nur_verstorbener :
    abs2 ⟨.abstammung, .verstorbener, true, true, .keiner⟩ = ja ∧
    abs2 ⟨.abstammung, .bedachte, true, true, .keiner⟩ = offen ∧
    abs2 ⟨.abstammung, .verstorbener, false, true, .keiner⟩ = offen := by
  decide

/-- **Befund (§ 725 Abs 2):** Hat eine andere Person das Verfahren eingeleitet, trifft Abs 2 keine Aussage (der Text nennt nur den Verstorbenen und die bedachte Person). -/
theorem abs2_dritter_keine_aussage (v : Verfahren) :
    abs2 (verfahrenMuster v .andere .keiner) = offen := by
  cases v <;> decide

/-- **Befund (§ 725 Abs 2, RS0134832):** Mit ausdrücklichem Hinweis oder Andeutung in der Verfügung trifft Abs 2 keine Aussage. -/
theorem abs2_mit_hinweis_keine_aussage (v : Verfahren) :
    abs2 (verfahrenMuster v .verstorbener .ausdruecklich) = offen ∧
    abs2 (verfahrenMuster v .verstorbener .angedeutet) = offen := by
  cases v <;> decide

/-- **Beispiele (§ 725, jeder Ausgang):** Aufgehoben `ja`; ausdrückliches Gegenteil `nein`; Andeutung im Wortlaut `offen`, in der Rechtsprechung `nein`; Abs 2 ohne Hinweis `ja`, mit Hinweis `offen`. -/
theorem beispiele_725 :
    abs1 .wortlaut (eheMuster .keiner) = ja ∧ abs1 .wortlaut (eheMuster .ausdruecklich) = nein ∧
    abs1 .wortlaut (eheMuster .angedeutet) = offen ∧ abs1 .rechtsprechung (eheMuster .angedeutet) = nein ∧
    abs2 (verfahrenMuster .eheAufloesung .bedachte .keiner) = ja ∧
    abs2 (verfahrenMuster .eheAufloesung .bedachte .angedeutet) = offen := by
  decide

/-! ## § 726: Ausfall des eingesetzten Erben -/

/-- Ein eingesetzter Erbe oder Nacherbe (§ 726). -/
structure Berufener where
  /-- Will die Erbschaft annehmen. -/
  will : Bool
  /-- Kann die Erbschaft annehmen. -/
  kann : Bool
  deriving DecidableEq, Repr

/-- § 726, § 727: Der Berufene fällt aus, wenn er die Erbschaft nicht annehmen will oder nicht annehmen kann. -/
def Berufener.faelltAus (b : Berufener) : Bool := !b.will || !b.kann

/-- § 726: Fallen alle eingesetzten Erben und Nacherben aus, fällt das Erbrecht auf die gesetzlichen Erben, die die übrigen Verfügungen zu befolgen haben (`some true`). Nimmt einer an (will und kann), trifft § 726 keine Aussage (`none`); ebenso, wenn kein Erbe oder Nacherbe eingesetzt ist (leere Liste, dafür gelten §§ 727, 728). -/
def ausfall726 (berufene : List Berufener) : Option Bool :=
  if !berufene.isEmpty && berufene.all Berufener.faelltAus then some true else none

/-- **Befund (§ 726):** Die Folge tritt genau dann ein, wenn mindestens ein Erbe oder Nacherbe eingesetzt ist und jeder ausfällt; sonst keine Aussage. -/
theorem ausfall726_gdw (bs : List Berufener) :
    ausfall726 bs = some true ↔ (bs.isEmpty = false ∧ bs.all Berufener.faelltAus = true) := by
  unfold ausfall726
  cases h : bs.isEmpty <;> cases h2 : bs.all Berufener.faelltAus <;> simp_all

/-- **Befund (§ 726):** Nimmt ein Erbe oder Nacherbe an (will und kann), trifft § 726 keine Aussage; auch ein einzelner annehmender unter mehreren ausfallenden genügt. -/
theorem ausfall726_ein_annehmender_keine_aussage :
    ausfall726 [⟨true, true⟩] = none ∧ ausfall726 [⟨false, true⟩, ⟨true, true⟩] = none ∧
    ausfall726 [⟨false, true⟩, ⟨true, false⟩] = some true := by
  decide

/-- **Beispiele (§ 726, jeder Ausgang):** Nimmt keiner an: Folge; will einer, aber kann nicht, ebenso; nimmt einer an, keine Aussage. -/
theorem beispiele_726 :
    ausfall726 [⟨false, false⟩] = some true ∧ ausfall726 [⟨true, false⟩] = some true ∧
    ausfall726 [⟨false, true⟩] = some true ∧ ausfall726 [⟨true, true⟩, ⟨false, false⟩] = none ∧ ausfall726 [] = none := by
  decide

/-! ## §§ 727 und 728: Fälle der gesetzlichen Erbfolge -/

/-- §§ 727, 728: Der Teil der Verlassenschaft in Cent, der den gesetzlichen Erben zufällt: die gesamte Verlassenschaft ohne gültige Verfügung (`gueltigCent = 0`), sonst allein der nicht gültig verfügte oder von den eingesetzten Erben nicht angenommene Teil. Der gültig verfügte Teil kann die Verlassenschaft nicht übersteigen. -/
def gesetzlicherTeil (verlassenschaftCent gueltigCent : Nat) : Nat :=
  verlassenschaftCent - min verlassenschaftCent gueltigCent

/-- **Befund (§ 728 Satz 1):** Ohne gültige Verfügung fällt die gesamte Verlassenschaft den gesetzlichen Erben zu. -/
theorem gesetzlicher_teil_ohne_gueltige (v : Nat) : gesetzlicherTeil v 0 = v := by
  unfold gesetzlicherTeil
  omega

/-- **Befund (§ 728 Satz 2):** Der gesetzliche Teil und der gültig verfügte Teil ergeben zusammen die Verlassenschaft. -/
theorem gesetzlicher_teil_plus_gueltiger (v g : Nat) : gesetzlicherTeil v g + min v g = v := by
  unfold gesetzlicherTeil
  omega

/-- **Befund (§§ 727, 728, Grenze beidseitig):** Ist der gültig verfügte Teil um einen Cent kleiner als die Verlassenschaft, bleibt dieser eine Cent gesetzlich; reicht er genau, bleibt nichts; übersteigt er sie, ebenfalls nichts. -/
theorem gesetzlicher_teil_grenze (v : Nat) (h : 0 < v) :
    gesetzlicherTeil v (v - 1) = 1 ∧ gesetzlicherTeil v v = 0 ∧ gesetzlicherTeil v (v + 1) = 0 := by
  unfold gesetzlicherTeil
  omega

/-- **Beispiele (§§ 727, 728, jeder Ausgang):** Verlassenschaft 100 000 Euro (10 000 000 Cent): ohne gültige Verfügung ganz gesetzlich; bei teilweise gültiger Verfügung (60 000 Euro) 40 000 Euro gesetzlich; bei vollständig gültiger keine gesetzliche Erbfolge. -/
theorem beispiele_727_728 :
    gesetzlicherTeil 10000000 0 = 10000000 ∧ gesetzlicherTeil 10000000 6000000 = 4000000 ∧
    gesetzlicherTeil 10000000 10000000 = 0 := by
  decide

end AustrianLawLean.ABGB.ErbfolgeAufhebungAusfall
