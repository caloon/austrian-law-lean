import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KBGG.Kinderbetreuungsgeld
import AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto
import AustrianLawLean.KBGG.MassgeblicheEinkuenfte

/-!
# Beihilfe zum pauschalen Kinderbetreuungsgeld (§§ 9 bis 14 KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Kinderbetreuungsgeldgesetz (KBGG, Gesetzesnummer `20001474`):
§ 9 (`NOR40268782`), § 10 (`NOR40111563`), § 11 (`NOR40111564`), § 12 (`NOR40249542`), § 13 (`NOR40111566`), § 14 (`NOR40182286`).

Zitate:
* **§ 9 KBGG:**
  * § 9 Abs 1 Satz 1: „Anspruch auf Beihilfe zum pauschalen Kinderbetreuungsgeld haben“
  * § 9 Abs 1 Z 1: „alleinstehende Elternteile (§ 11),“
  * § 9 Abs 1 Z 2: „verheiratete Mütter oder verheiratete Väter nach Maßgabe des § 12,“
  * § 9 Abs 1 Z 3: „nicht alleinstehende Mütter oder Väter nach Maßgabe des § 13 und“
  * § 9 Abs 1 Z 4: „Frauen oder Männer, die allein oder gemeinsam mit dem anderen Elternteil ein Kind, welches das dritte Lebensjahr noch nicht vollendet hat, an Kindes Statt angenommen oder in Pflege genommen haben, nach Maßgabe der §§ 11, 12 oder 13.“
  * § 9 Abs 2 Satz 1: „Voraussetzung für den Anspruch auf Beihilfe zum pauschalen Kinderbetreuungsgeld für ein Kind ist, dass für dieses Kind ein Anspruch auf Auszahlung des pauschalen Kinderbetreuungsgeldes besteht.“
  * § 9 Abs 2 Satz 2: „Während Verlängerungszeiten nach § 5c Abs. 1 und 2 gebührt keine Beihilfe zum pauschalen Kinderbetreuungsgeld.“
  * § 9 Abs 2 Satz 3: „§ 4 Abs. 2 gilt sinngemäß auch für die Beihilfe.“
  * § 9 Abs 3: „Ausgeschlossen von der Beihilfe sind Personen, deren Gesamtbetrag der maßgeblichen Einkünfte (§ 8) den Grenzbetrag von 8 600 Euro übersteigt.“
  * § 9 Abs 4 Satz 1: „Auf den Anspruch auf Beihilfe kann verzichtet werden, wodurch sich der Anspruchszeitraum (§ 8) um den Zeitraum des Verzichtes verkürzt.“
  * § 9 Abs 4 Satz 2: „§ 2 Abs. 5 und § 4a Abs. 2 gelten sinngemäß.“
* **§ 10 KBGG:**
  * § 10: „Die Beihilfe beträgt 6,06 € täglich.“
* **§ 11 KBGG:**
  * § 11 Abs 1 Satz 1: „Alleinstehende Elternteile im Sinne dieses Bundesgesetzes sind Mütter oder Väter, die ledig, geschieden oder verwitwet sind und nicht unter § 13 fallen.“
  * § 11 Abs 1 Satz 2: „Ferner gelten Mütter und Väter als alleinstehend, wenn der getrenntlebende Ehegatte erwiesenermaßen für den Unterhalt des Kindes nicht sorgt.“
  * § 11 Abs 2 Satz 1: „Alleinstehende Elternteile haben nur Anspruch auf Beihilfe zum Kinderbetreuungsgeld, wenn sie eine Urkunde vorlegen, aus der der andere Elternteil hervorgeht.“
  * § 11 Abs 2 Satz 2: „In Ermangelung einer derartigen Urkunde haben sie eine entsprechende Erklärung abzugeben.“
  * § 11 Abs 2 Satz 3: „Weiters haben alleinstehende Elternteile eine Erklärung abzugeben, aus der hervorgeht, dass sie nicht unter § 13 fallen.“
* **§ 12 KBGG:**
  * § 12: „Verheiratete Mütter bzw. Väter erhalten eine Beihilfe, sofern der Gesamtbetrag der maßgeblichen Einkünfte (§ 8) ihres Ehegatten nicht mehr als 18 000 € (Freigrenze) beträgt.“
* **§ 13 KBGG:**
  * § 13 Abs 1: „Eine Beihilfe erhalten nicht alleinstehende Mütter bzw. Väter, das sind Mütter bzw. Väter, die ledig, geschieden oder verwitwet sind und mit dem Vater bzw. der Mutter des Kindes nach den Vorschriften des Meldegesetzes 1991 an derselben Adresse angemeldet sind oder anzumelden wären.“
  * § 13 Abs 2: „Weiters gelten als nicht alleinstehend Mütter bzw. Väter, die in nicht ehelicher Lebensgemeinschaft mit einer anderen Person als der Kindesmutter oder dem Kindesvater leben.“
  * § 13 Abs 3: „Hinsichtlich der Einkünfte gilt § 12 entsprechend.“
* **§ 14 KBGG:**
  * § 14 Satz 1: „Die Beihilfe gebührt längstens für 365 Tage ab erstmaliger Antragstellung und nur solange Anspruch auf pauschales Kinderbetreuungsgeld besteht.“
  * § 14 Satz 2: „Steht diese Leistung nur für einzelne Tage eines Monats zu, gebührt die Beihilfe nur anteilig.“
  * § 14 Satz 3: „Bezugsunterbrechungen, Verzicht auf die Beihilfe oder ein abwechselnder Bezug der Elternteile bewirken keine Verlängerung der Bezugsdauer, weiters kann die Beihilfe jeweils nur in Blöcken von mindestens 61 Tagen beansprucht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zusammenhang: Die Grenzen der Einkünfte (8 600 Euro eigene, 18 000 Euro Ehegatte oder Partner) und die Einschleifung stehen in
`AustrianLawLean.KBGG.MassgeblicheEinkuenfte` (`beihilfeGrenzeEigenCent`, `beihilfeGrenzePartnerCent`, `beihilfeNachEinschleifung`).
Verzicht (§ 9 Abs 4) und Rückwirkung (§ 9 Abs 2 Satz 3) nehmen die Regeln aus
`AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto` sinngemäß auf. Die Beihilfe gebührt nur zum Konto: Das Modell
`AustrianLawLean.KBGG.Kinderbetreuungsgeld.Modell` entscheidet.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 9 (7 Treffer), § 10 (0 Treffer), § 11 (0 Treffer), § 12 (2 Treffer),
§ 13 (2 Treffer), § 14 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 14 Satz 1, OGH **RS0135509** (`ECLI:AT:OGH0002:2025:RS0135509`, 10ObS81/25x, 2025-09-16): »Die Beihilfe zum Kinderbetreuungsgeld gebührt nach § 14 Abs 1 Satz 1 KBGG längstens für 365 Tage ab dem im (erstmaligen) Antrag bezeichneten Bezugsbeginn, sofern die weiteren Voraussetzungen, insbesondere das zeitgleiche Bestehen eines Anspruchs auf pauschales Kinderbetreuungsgeld, erfüllt sind.« Gelesen: Das Fenster von 365 Tagen beginnt mit dem im ersten Antrag bezeichneten Bezugsbeginn (`beihilfeTage`).
* § 12 Abs 1, OGH **RS0124063** (`ECLI:AT:OGH0002:2008:RS0124063`, 10ObS52/08g, 2025-11-18): »Der auch für die Freigrenze nach § 12 Abs 1 KBGG (idF BGBl I 2001/103) maßgebliche Gesamtbetrag der Einkünfte aus nichtselbständiger Arbeit (§ 8 Abs 1 Z 1 KBGG idF BGBl I 2001/103) ist im Wesentlichen wie folgt zu ermitteln: Auszugehen ist von jenen Einkünften,« Gelesen: beschreibt die Berechnung der Einkünfte nach der Fassung BGBl. I Nr. 103/2001 (Freigrenze nach § 12 Abs 1, Zuschuss zum Kinderbetreuungsgeld); die geltende Berechnung steht in `AustrianLawLean.KBGG.MassgeblicheEinkuenfte`.
* § 9, OGH **RS0119470** (`ECLI:AT:OGH0002:2004:RS0119470`, 7Ob170/04g, 2016-12-20): »Es erscheint sachgerecht, einen nach den §§ 9 ff KBGG gewährten Zuschuss zum Kinderbetreuungsgeld nur dann in die Unterhaltsbemessungsgrundlage einzubeziehen, wenn die Zahlung für jenes Kind gewährt wird, dessen Unterhalt zu bemessen wird.« Gelesen: betrifft die Unterhaltsbemessung (Zuschuss nur bei Unterhalt für jenes Kind); das Unterhaltsrecht ist nicht modelliert (siehe § 42 in einem anderen Paket).
* § 9, OGH **RS0047456** (`ECLI:AT:OGH0002:1992:RS0047456`, 1Ob614/92, 2025-08-12): »Auch öffentlich-rechtliche Leistungen sind in die Unterhaltsbemessungsgrundlage einzubeziehen.« Gelesen: öffentlich-rechtliche Leistungen zählen zur Unterhaltsbemessungsgrundlage; Unterhaltsrecht nicht modelliert.
Nicht übernommen, weil sie keine hier modellierte Regel betreffen: RS0122905 (Verordnung (EWG) Nr 1408/71, Familienleistung),
RS0125539 (Zuflussprinzip, siehe `AustrianLawLean.KBGG.MassgeblicheEinkuenfte`), RS0124062 (Antrag des OGH an den Verfassungsgerichtshof
zu § 31 Abs 2 zweiter Satz, Rückforderung), RS0111442 (Kinderzuschüsse zu Pensionen).

## Spannungen

### Das Beihilfefenster beginnt mit dem im Antrag bezeichneten Bezugsbeginn, obwohl der Wortlaut „ab erstmaliger Antragstellung“ sagt
**Art:** Einschränkung

**Wortlaut:** § 14 Satz 1 KBGG (NOR40182286): „Die Beihilfe gebührt längstens für 365 Tage ab erstmaliger Antragstellung und nur solange Anspruch auf pauschales Kinderbetreuungsgeld besteht.“

**Rechtsprechung:** OGH 10ObS81/25x, 16. 9. 2025 (ECLI:AT:OGH0002:2025:RS0135509): »Die Beihilfe zum Kinderbetreuungsgeld gebührt nach § 14 Abs 1 Satz 1 KBGG längstens für 365 Tage ab dem im (erstmaligen) Antrag bezeichneten Bezugsbeginn, sofern die weiteren Voraussetzungen, insbesondere das zeitgleiche Bestehen eines Anspruchs auf pauschales Kinderbetreuungsgeld, erfüllt sind.«

**Modell:** `beihilfeTage` folgt dem Höchstgericht: Das Fenster beginnt mit dem im Erstantrag bezeichneten Bezugsbeginn (erster Eintrag der Liste), nicht mit dem Tag der Antragstellung. Der Wortlaut allein ließe das Fenster am Tag der Antragstellung beginnen; das Modell bildet diese Lesart nicht ab.

## Befunde

* **Beihilfe nur zum Konto (`beihilfe_nur_zum_konto`):** Wer das einkommensabhängige Modell bezieht, hat keinen Anspruch auf die
  Beihilfe (§ 9 Abs 2 Satz 1 in Verbindung mit § 1), auch bei erfüllten übrigen Voraussetzungen.
* **Beträge und Grenzen (`beihilfe_grenzfaelle`):** 6,06 Euro je Tag (606 Cent); die eigenen Einkünfte dürfen 8 600 Euro, die des Ehegatten
  oder Partners 18 000 Euro nicht übersteigen: genau auf der Grenze besteht der Anspruch, ein Cent darüber nicht.
* **Gruppen (`gruppe_beispiele`):** Alleinstehend sind ledige, geschiedene und verwitwete Elternteile ohne gemeinsame Meldeadresse mit dem
  anderen Elternteil und ohne Lebensgemeinschaft mit einer anderen Person (§ 13); verheiratete gelten als alleinstehend, wenn der
  getrenntlebende Ehegatte erwiesenermaßen nicht für den Unterhalt sorgt. Ist das nicht entschieden, bleibt die Gruppe offen
  (`none`). Das Ergebnis ist nur dann offen, wenn genau eine der beiden möglichen Gruppen den Anspruch ergäbe; scheitern beide
  (Freigrenze überschritten und Erklärungen fehlen), steht der Ausschluss fest (`beihilfe_gruppe_offen`).
* **Zeitpunkte (`beihilfe` gegen `beihilfeNachEinschleifung`):** `beihilfe` ist die Prüfung der Voraussetzungen des § 9 mit den
  Gesamtbeträgen der Einkünfte, die der Antragsprüfung vorliegen; wer 8 600 Euro übersteigt, ist nach § 9 Abs 3 ausgeschlossen. Die
  Einschleifung nach § 8a Abs 2 (`AustrianLawLean.KBGG.MassgeblicheEinkuenfte.beihilfeNachEinschleifung`) ist die nachträgliche
  Kürzung nach der Jahresberechnung der Einkünfte und lässt bis 115 Prozent der Grenze eine gekürzte Beihilfe stehen. Beide Funktionen
  beantworten verschiedene Fragen (Anspruch beim Antrag, Höhe nach der Jahresabrechnung); das Modell verbindet sie nicht, weil der
  Text nicht sagt, ob § 9 Abs 3 beim Antrag auf die Einkünfte des laufenden oder des maßgeblichen Jahres abstellt.
* **Feststehend schlägt offen (`feststehend_schlaegt_offen_beihilfe`):** Fehlender Kontoanspruch, eigene Einkünfte über 8 600 Euro
  und die Verlängerungszeit nach § 5c schließen die Beihilfe aus, bevor die offene Gruppenfrage zählt.
* **Dauer (`beihilfe_tage_beispiele`, `beihilfe_hoechstbetrag`):** höchstens 365 Tage ab dem im Erstantrag bezeichneten Bezugsbeginn;
  Unterbrechungen verlängern nichts, die Beihilfe gebührt nur für die Tage mit Anspruch auf das Konto; der Höchstbetrag ist
  365 mal 606 Cent, also 2 211,90 Euro.
* **Blöcke (`block_grenzfaelle`):** mindestens 61 Tage je Block.
* **Verständigung:** siehe `AustrianLawLean.KBGG.Verstaendigung`.

**Annahmen:** (1) Für Adoptiv- und Pflegekinder (§ 9 Abs 1 Z 4) wird das Alter bei der Annahme oder Pflegeaufnahme geprüft (der Text sagt
„angenommen oder in Pflege genommen haben“, nennt den Zeitpunkt aber nicht), und „das dritte Lebensjahr noch nicht vollendet“ heißt
weniger als 36 Monate. (2) Die Einkünfte sind die Gesamtbeträge nach § 8, fertig berechnet in Cent. (3) Die Tage der Beihilfe sind
Kalendertage nach dem Bezugsbeginn laut Antrag. (4) Die Erklärungen und die Urkunde des § 11 Abs 2 sind als Tatsachen (`Bool`)
geführt; ob die Erklärung inhaltlich richtig ist, prüft das Modell nicht. (5) § 11 Abs 1 Satz 2 und § 13 Abs 2 zusammen: Der Text lässt
offen, ob eine verheiratete, getrennt lebende Mutter, deren Ehegatte erwiesenermaßen nicht sorgt, auch dann alleinstehend ist, wenn
sie in nichtehelicher Lebensgemeinschaft mit einer anderen Person lebt (§ 13 Abs 2 nennt den Familienstand nicht) oder mit dem anderen
Elternteil an derselben Adresse gemeldet ist. Das Modell lässt die Gruppe dann offen (`none`; `alleinstehend` oder `nichtAlleinstehend`),
statt eine Lesart zu wählen.

## Nicht modelliert

* Die Prüfung der Wahrheit der Erklärungen und die Rückforderung bei Verstößen (§ 31 KBGG, anderes Paket).
* Zuschlag oder Kürzung bei Mehrlingen (die Beihilfe kennt keine).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 14 KBGG, OGH RS0135509, RS0124063, RS0119470, RS0047456 | `beihilfe_nur_zum_konto`, `beihilfe_grenzfaelle`, `beihilfe_gruppe_offen`, `beihilfe_tage_hoechstens_365`, `beihilfe_hoechstbetrag`

namespace AustrianLawLean.KBGG.Beihilfe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KBGG.Kinderbetreuungsgeld (Modell)
open AustrianLawLean.KBGG.MassgeblicheEinkuenfte (beihilfeGrenzeEigenCent beihilfeGrenzePartnerCent)

/-! ## Beträge und Dauer (§§ 10, 14) -/

/-- § 10: Die Beihilfe beträgt 6,06 Euro täglich, in Cent.
    @key p10/t1 -/
def beihilfeTagesbetragCent : Nat := 606

/-- § 14 Satz 1: Höchstdauer der Beihilfe in Tagen. -/
def beihilfeHoechstTage : Nat := 365

/-- § 14 Satz 1 und 3: Zahl der Tage mit Beihilfe: Innerhalb der 365 Tage ab dem im Erstantrag bezeichneten Bezugsbeginn zählen nur
    die Tage mit Anspruch auf das pauschale Kinderbetreuungsgeld (`kontoAnspruchJeTag`, ein Eintrag je Tag ab Bezugsbeginn);
    Unterbrechungen, Verzicht oder abwechselnder Bezug verlängern das Fenster nicht.
    @key p14/t1/satz1
    @key p14/t1/satz3 -/
def beihilfeTage (kontoAnspruchJeTag : List Bool) : Nat :=
  ((kontoAnspruchJeTag.take beihilfeHoechstTage).filter id).length

/-- § 14 Satz 2: Steht die Leistung nur für einzelne Tage eines Monats zu, gebührt die Beihilfe nur anteilig: Betrag in Cent je
    Tag mit Anspruch.
    @key p14/t1/satz2 -/
def beihilfeBetragCent (tage : Nat) : Nat := tage * beihilfeTagesbetragCent

/-- § 14 Satz 3 zweiter Teil: Die Beihilfe kann jeweils nur in Blöcken von mindestens 61 Tagen beansprucht werden. -/
def blockGueltig (blockTage : Nat) : Bool := decide (61 ≤ blockTage)

/-- Befund: Die Tage sind höchstens 365; eine Unterbrechung verringert sie, verschiebt aber das Fenster nicht. -/
theorem beihilfe_tage_beispiele :
    beihilfeTage (List.replicate 400 true) = 365 ∧ beihilfeTage (List.replicate 100 true) = 100 ∧
    beihilfeTage (List.replicate 30 true ++ List.replicate 10 false ++ List.replicate 400 true) = 355 ∧
    beihilfeTage [] = 0 ∧ beihilfeTage [true, false, true] = 2 := by decide +kernel

/-- Befund: Die Tage sind nie mehr als 365. -/
theorem beihilfe_tage_hoechstens_365 (l : List Bool) : beihilfeTage l ≤ 365 := by
  unfold beihilfeTage beihilfeHoechstTage
  calc ((l.take 365).filter id).length ≤ (l.take 365).length := List.length_filter_le _ _
    _ ≤ 365 := by rw [List.length_take]; exact Nat.min_le_left _ _

/-- Befund: Höchstbetrag 365 mal 606 Cent und Beträge je Tag. -/
theorem beihilfe_hoechstbetrag :
    beihilfeBetragCent beihilfeHoechstTage = 221190 ∧ beihilfeBetragCent 1 = 606 ∧ beihilfeBetragCent 0 = 0 := by decide

/-- Befund (Blöcke): 61 Tage genügen, 60 nicht. -/
theorem block_grenzfaelle : blockGueltig 61 = true ∧ blockGueltig 60 = false ∧ blockGueltig 365 = true := by decide

/-- § 9 Abs 4 Satz 2 und Abs 2 Satz 3: Verzicht und Rückwirkung gelten wie beim Kinderbetreuungsgeld sinngemäß (§ 2 Abs 5, § 4a Abs 2,
    § 4 Abs 2).
    @key p9/abs4/satz1
    @key p9/abs4/satz2
    @key p9/abs2/satz3 -/
def verzichtZulaessig (ganzeKalendermonate : Bool) (bekanntgabeTag verzichtBeginnTag : Nat) : Bool :=
  AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto.verzichtZulaessig ganzeKalendermonate bekanntgabeTag verzichtBeginnTag

/-- Befund: Verzicht und Rückwirkung stimmen mit dem Konto überein (Grenzfälle in beide Richtungen). -/
theorem verzicht_wie_kbg :
    verzichtZulaessig true 9 10 = true ∧ verzichtZulaessig true 10 10 = false ∧ verzichtZulaessig false 9 10 = false ∧
    AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto.bezugsbeginnMoeglich 182 0 = true ∧
    AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto.bezugsbeginnMoeglich 183 0 = false := by decide

/-! ## Gruppen (§§ 11 bis 13) -/

/-- Familienstand des Elternteils. -/
inductive Familienstand where
  | ledig
  | verheiratet
  | geschieden
  | verwitwet
  deriving DecidableEq, Repr

/-- Die drei Gruppen der Beihilfe: alleinstehend (§ 11), verheiratet (§ 12), nicht alleinstehend (§ 13). -/
inductive Gruppe where
  /-- § 11. -/
  | alleinstehend
  /-- § 12. -/
  | verheiratet
  /-- § 13. -/
  | nichtAlleinstehend
  deriving DecidableEq, Repr

/-- Die Familienlage zur Einordnung in eine Gruppe. -/
structure Familienlage where
  /-- Familienstand. -/
  familienstand : Familienstand
  /-- Der Ehegatte lebt getrennt (nur bei Verheirateten von Belang). -/
  getrenntLebend : Bool
  /-- Der getrenntlebende Ehegatte sorgt erwiesenermaßen nicht für den Unterhalt des Kindes (Wertung). -/
  ehegatteSorgtErwiesenermassenNicht : Wertung
  /-- Mit dem Vater oder der Mutter des Kindes an derselben Adresse nach dem Meldegesetz angemeldet oder anzumelden. -/
  gleicheMeldeadresseWieAndererElternteil : Bool
  /-- In nichtehelicher Lebensgemeinschaft mit einer anderen Person als der Kindesmutter oder dem Kindesvater. -/
  lebensgemeinschaftMitAndererPerson : Bool
  deriving DecidableEq, Repr

/-- §§ 11 bis 13: Einordnung in die Gruppe. Verheiratete sind in der Gruppe des § 12, es sei denn, der getrenntlebende Ehegatte sorgt
    erwiesenermaßen nicht für den Unterhalt (dann alleinstehend nach § 11 Abs 1 Satz 2); ledige, geschiedene und verwitwete sind
    nicht alleinstehend (§ 13), wenn sie an derselben Adresse wie der andere Elternteil angemeldet oder anzumelden sind oder in
    Lebensgemeinschaft mit einer anderen Person leben, sonst alleinstehend (§ 11 Abs 1 Satz 1). `none`: Der Unterhalt des
    Ehegatten ist nicht entschieden, oder ein erwiesenermaßen nicht sorgender Ehegatte trifft mit einer Lebensgemeinschaft oder
    gemeinsamen Meldeadresse nach § 13 zusammen (beide Lesarten möglich, siehe Annahme 5 im Kopf).
    @key p11/abs1/satz1
    @key p11/abs1/satz2
    @key p13/abs1
    @key p13/abs2 -/
def gruppe (l : Familienlage) : Option Gruppe :=
  match l.familienstand with
  | .verheiratet =>
    if l.getrenntLebend then
      match l.ehegatteSorgtErwiesenermassenNicht with
      | .ja =>
        if l.gleicheMeldeadresseWieAndererElternteil || l.lebensgemeinschaftMitAndererPerson then none else some .alleinstehend
      | .nein => some .verheiratet
      | .offen => none
    else some .verheiratet
  | _ => if l.gleicheMeldeadresseWieAndererElternteil || l.lebensgemeinschaftMitAndererPerson then some .nichtAlleinstehend
         else some .alleinstehend

/-- Befund: Beispiele zu den Gruppen. -/
theorem gruppe_beispiele :
    gruppe ⟨.ledig, false, .nein, false, false⟩ = some .alleinstehend ∧
    gruppe ⟨.geschieden, false, .nein, true, false⟩ = some .nichtAlleinstehend ∧
    gruppe ⟨.verwitwet, false, .nein, false, true⟩ = some .nichtAlleinstehend ∧
    gruppe ⟨.verheiratet, false, .nein, false, false⟩ = some .verheiratet ∧
    gruppe ⟨.verheiratet, true, .ja, false, false⟩ = some .alleinstehend ∧
    gruppe ⟨.verheiratet, true, .nein, false, false⟩ = some .verheiratet ∧
    gruppe ⟨.verheiratet, true, .offen, false, false⟩ = none ∧
    gruppe ⟨.verheiratet, true, .ja, false, true⟩ = none ∧
    gruppe ⟨.verheiratet, true, .ja, true, false⟩ = none ∧
    gruppe ⟨.verheiratet, false, .offen, false, false⟩ = some .verheiratet ∧
    gruppe ⟨.ledig, false, .nein, true, true⟩ = some .nichtAlleinstehend := by decide

/-! ## Prüfung des Anspruchs (§ 9) -/

/-- Art des Kindes. -/
inductive Kindschaft where
  /-- leibliches Kind. -/
  | leiblich
  /-- Adoptiv- oder Pflegekind, mit dem Alter in Monaten bei der Annahme oder Pflegeaufnahme (§ 9 Abs 1 Z 4). -/
  | adoptivOderPflege (alterMonateBeiAufnahme : Nat)
  deriving DecidableEq, Repr

/-- Die Lage eines Elternteils für die Beihilfe. -/
structure Beihilfelage where
  /-- Das Modell, in dem das Kinderbetreuungsgeld bezogen wird. -/
  modell : Modell
  /-- Es besteht Anspruch auf Auszahlung des Kinderbetreuungsgeldes (§ 9 Abs 2 Satz 1). -/
  anspruchAufAuszahlung : Bool
  /-- Der Zeitraum liegt in einer Verlängerung nach § 5c Abs 1 oder 2 (§ 9 Abs 2 Satz 2). -/
  waehrendVerlaengerungNach5c : Bool
  /-- Gesamtbetrag der eigenen maßgeblichen Einkünfte in Cent (§ 9 Abs 3). -/
  eigeneEinkuenfteCent : Nat
  /-- Familienlage. -/
  familienlage : Familienlage
  /-- Einkünfte des Ehegatten oder Partners in Cent (§ 12, § 13 Abs 3). -/
  partnerEinkuenfteCent : Nat
  /-- Der alleinstehende Elternteil legt eine Urkunde über den anderen Elternteil vor (§ 11 Abs 2 Satz 1). -/
  urkundeAndererElternteil : Bool
  /-- Ersatzweise eine Erklärung über den anderen Elternteil (§ 11 Abs 2 Satz 2). -/
  erklaerungAndererElternteil : Bool
  /-- Erklärung, dass er nicht unter § 13 fällt (§ 11 Abs 2 Satz 3). -/
  erklaerungNichtParagraph13 : Bool
  /-- Art des Kindes. -/
  kind : Kindschaft
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. `gruppeOffen` ist der einzige offene Ausgang. -/
inductive Ergebnis where
  /-- Anspruch auf die Beihilfe. -/
  | anspruch
  /-- Kein Anspruch auf pauschales Kinderbetreuungsgeld (als Konto) oder kein Anspruch auf Auszahlung. -/
  | keinKontoAnspruch
  /-- Während einer Verlängerung nach § 5c gebührt keine Beihilfe. -/
  | verlaengerungszeit
  /-- Das Adoptiv- oder Pflegekind hatte das dritte Lebensjahr bei der Aufnahme vollendet. -/
  | kindZuAlt
  /-- Die eigenen Einkünfte übersteigen 8 600 Euro. -/
  | eigeneEinkuenfteZuHoch
  /-- Die Einkünfte des Ehegatten oder Partners übersteigen 18 000 Euro. -/
  | partnerEinkuenfteZuHoch
  /-- Beim alleinstehenden Elternteil fehlen Urkunde oder Erklärung(en). -/
  | erklaerungFehlt
  /-- Die Gruppe ist offen und entscheidet das Ergebnis. -/
  | gruppeOffen
  deriving DecidableEq, Repr

/-- Alter in Monaten ab dem das dritte Lebensjahr vollendet ist (36). -/
def drittesLebensjahrMonate : Nat := 36

/-- Sind die Erklärungen des alleinstehenden Elternteils vollständig? Urkunde oder ersatzweise Erklärung über den anderen
    Elternteil, und die Erklärung, nicht unter § 13 zu fallen.
    @key p11/abs2/satz1
    @key p11/abs2/satz2
    @key p11/abs2/satz3 -/
def erklaerungenVollstaendig (l : Beihilfelage) : Bool :=
  (l.urkundeAndererElternteil || l.erklaerungAndererElternteil) && l.erklaerungNichtParagraph13

/-- § 9 Abs 1 bis 3, §§ 11 bis 13: Prüfung der Voraussetzungen beim Antrag (die nachträgliche Kürzung nach § 8a Abs 2 steht in
    `MassgeblicheEinkuenfte.beihilfeNachEinschleifung`, siehe Befund Zeitpunkte). Feststehende Ausschlüsse (kein Konto, Verlängerungszeit, Alter des
    Adoptiv- oder Pflegekindes, eigene Einkünfte) schlagen die offene Gruppenfrage.
    @key p9/abs1/satz1
    @key p9/abs1/z1
    @key p9/abs1/z2
    @key p9/abs1/z3
    @key p9/abs1/z4
    @key p9/abs2/satz1
    @key p9/abs2/satz2
    @key p9/abs3
    @key p12/t1
    @key p13/abs3 -/
def beihilfe (l : Beihilfelage) : Ergebnis :=
  if decide (l.modell = .einkommensabhaengig) || !l.anspruchAufAuszahlung then .keinKontoAnspruch
  else if l.waehrendVerlaengerungNach5c then .verlaengerungszeit
  else if (match l.kind with
      | .leiblich => false
      | .adoptivOderPflege m => decide (drittesLebensjahrMonate ≤ m)) then .kindZuAlt
  else if beihilfeGrenzeEigenCent < l.eigeneEinkuenfteCent then .eigeneEinkuenfteZuHoch
  else match gruppe l.familienlage with
    | some .alleinstehend => if erklaerungenVollstaendig l then .anspruch else .erklaerungFehlt
    | some .verheiratet | some .nichtAlleinstehend =>
      if beihilfeGrenzePartnerCent < l.partnerEinkuenfteCent then .partnerEinkuenfteZuHoch else .anspruch
    | none =>
      -- Beide möglichen Gruppen scheitern: das Ergebnis steht fest. Genau eine scheitert: offen.
      if beihilfeGrenzePartnerCent < l.partnerEinkuenfteCent && !erklaerungenVollstaendig l then .partnerEinkuenfteZuHoch
      else if beihilfeGrenzePartnerCent < l.partnerEinkuenfteCent || !erklaerungenVollstaendig l then .gruppeOffen else .anspruch

/-- Muster: eine alleinstehende Mutter im Konto mit allen Voraussetzungen und Erklärungen. -/
def musterAlleinstehend : Beihilfelage :=
  ⟨.konto, true, false, 500000, ⟨.ledig, false, .nein, false, false⟩, 0, true, false, true, .leiblich⟩

/-- Muster: eine verheiratete Mutter im Konto, Ehegatte mit 10 000 Euro. -/
def musterVerheiratet : Beihilfelage :=
  ⟨.konto, true, false, 500000, ⟨.verheiratet, false, .nein, false, false⟩, 1000000, false, false, false, .leiblich⟩

/-- Muster: eine ledige Mutter an derselben Adresse wie der Vater (nicht alleinstehend), Partner mit 18 000 Euro. -/
def musterNichtAlleinstehend : Beihilfelage :=
  ⟨.konto, true, false, 500000, ⟨.ledig, false, .nein, true, false⟩, 1800000, false, false, true, .leiblich⟩

/-- Muster: eine verheiratete Mutter, getrennt lebend, Unterhalt durch den Ehegatten offen, Ehegatte mit 10 000 Euro. -/
def musterGruppeOffen : Beihilfelage :=
  ⟨.konto, true, false, 500000, ⟨.verheiratet, true, .offen, false, false⟩, 1000000, false, false, false, .leiblich⟩

/-- Befund: Alle Ausgänge kommen vor. -/
theorem beihilfe_ausgaenge :
    beihilfe musterAlleinstehend = .anspruch ∧ beihilfe musterVerheiratet = .anspruch ∧
    beihilfe { musterAlleinstehend with modell := .einkommensabhaengig } = .keinKontoAnspruch ∧
    beihilfe { musterAlleinstehend with anspruchAufAuszahlung := false } = .keinKontoAnspruch ∧
    beihilfe { musterAlleinstehend with waehrendVerlaengerungNach5c := true } = .verlaengerungszeit ∧
    beihilfe { musterAlleinstehend with kind := .adoptivOderPflege 36 } = .kindZuAlt ∧
    beihilfe { musterAlleinstehend with kind := .adoptivOderPflege 35 } = .anspruch ∧
    beihilfe { musterAlleinstehend with eigeneEinkuenfteCent := 860001 } = .eigeneEinkuenfteZuHoch ∧
    beihilfe { musterVerheiratet with partnerEinkuenfteCent := 1800001 } = .partnerEinkuenfteZuHoch ∧
    beihilfe { musterAlleinstehend with erklaerungNichtParagraph13 := false } = .erklaerungFehlt ∧
    beihilfe { musterAlleinstehend with urkundeAndererElternteil := false, erklaerungAndererElternteil := false } = .erklaerungFehlt := by
  decide

/-- Befund (Grenzfälle): Genau 8 600 Euro eigene und genau 18 000 Euro des Ehegatten genügen; mit der Erklärung statt der Urkunde
    besteht ebenfalls Anspruch; ein nicht alleinstehender Elternteil braucht keine Erklärungen. -/
theorem beihilfe_grenzfaelle :
    beihilfe { musterAlleinstehend with eigeneEinkuenfteCent := 860000 } = .anspruch ∧
    beihilfe { musterVerheiratet with partnerEinkuenfteCent := 1800000 } = .anspruch ∧
    beihilfe { musterAlleinstehend with urkundeAndererElternteil := false, erklaerungAndererElternteil := true } = .anspruch ∧
    beihilfe { musterVerheiratet with erklaerungNichtParagraph13 := false } = .anspruch ∧
    beihilfe { musterNichtAlleinstehend with erklaerungNichtParagraph13 := false } = .anspruch ∧
    beihilfe { musterNichtAlleinstehend with partnerEinkuenfteCent := 1800001 } = .partnerEinkuenfteZuHoch := by decide

/-- Befund: Beihilfe gibt es nur zum Konto. -/
theorem beihilfe_nur_zum_konto (l : Beihilfelage) (h : l.modell = .einkommensabhaengig) : beihilfe l = .keinKontoAnspruch := by
  simp [beihilfe, h]

/-- Befund: Die Gruppe ist offen, wenn der Unterhalt des getrenntlebenden Ehegatten nicht entschieden ist; dann entscheidet sie
    das Ergebnis nur, wenn genau eine der Gruppen den Anspruch ergäbe. Scheitern beide (Freigrenze überschritten und Erklärungen
    fehlen), steht der Ausschluss fest. -/
theorem beihilfe_gruppe_offen :
    beihilfe { musterGruppeOffen with partnerEinkuenfteCent := 1800001 } = .partnerEinkuenfteZuHoch ∧
    beihilfe { musterGruppeOffen with partnerEinkuenfteCent := 1800000 } = .gruppeOffen ∧
    beihilfe { musterGruppeOffen with partnerEinkuenfteCent := 1800001, urkundeAndererElternteil := true, erklaerungNichtParagraph13 := true } = .gruppeOffen ∧
    beihilfe musterGruppeOffen = .gruppeOffen ∧
    beihilfe { musterGruppeOffen with urkundeAndererElternteil := true, erklaerungNichtParagraph13 := true } = .anspruch ∧
    beihilfe { musterGruppeOffen with erklaerungAndererElternteil := true, erklaerungNichtParagraph13 := true } = .anspruch ∧
    beihilfe { musterGruppeOffen with erklaerungAndererElternteil := true } = .gruppeOffen ∧
    beihilfe { musterGruppeOffen with partnerEinkuenfteCent := 1800000, urkundeAndererElternteil := true, erklaerungNichtParagraph13 := true } = .anspruch := by decide

/-- Befund (feststehend schlägt offen): Ein feststehender Ausschluss gilt auch bei offener Gruppe. -/
theorem feststehend_schlaegt_offen_beihilfe (l : Beihilfelage) (_hg : gruppe l.familienlage = none)
    (h : l.eigeneEinkuenfteCent > beihilfeGrenzeEigenCent) (hm : l.modell = .konto) (ha : l.anspruchAufAuszahlung = true)
    (hv : l.waehrendVerlaengerungNach5c = false) (hk : l.kind = .leiblich) : beihilfe l = .eigeneEinkuenfteZuHoch := by
  simp [beihilfe, hm, ha, hv, hk, h]

end AustrianLawLean.KBGG.Beihilfe
