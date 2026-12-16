import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Erfüllung der Bedingung: zu Lebzeiten, durch Nachberufene, Erleben des Eintritts (§§ 701 bis 703 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 701 (`NOR40172929`), § 702 (`NOR40172930`), § 703 (`NOR40172931`). Die Arten und die genaue Erfüllung der Bedingung (§§ 696 bis 699) stehen im Modul `EinschraenkungBedingungArten` desselben Pakets (nur im Text erwähnt, kein `import`); die Bedingung im Vertragsrecht steht in `ABGB.Bedingung` (§§ 898 bis 901).

Zitate:
* **§ 701 ABGB** (Überschrift: d) Erfüllung der Bedingung zu Lebzeiten des Verstorbenen): „Ist die im letzten Willen vorgeschriebene Bedingung schon zu Lebzeiten des Verstorbenen erfüllt worden, so muss sie nach dessen Tod nur dann neuerlich erfüllt werden, wenn sie in einer Handlung des Erben oder Vermächtnisnehmers besteht, die von ihm wiederholt werden kann.“
* **§ 702 ABGB** (Überschrift: e) Keine Erfüllung der Bedingung durch Nachberufene): „Eine den Erben oder Vermächtnisnehmer einschränkende Bedingung ist ohne ausdrückliche Erklärung des Verstorbenen nicht auf den von diesem nachberufenen Erben oder Vermächtnisnehmer auszudehnen.“
* **§ 703 ABGB** (Überschrift: f) Wirkung einer möglichen aufschiebenden Bedingung): „Um eine unter einer aufschiebenden Bedingung zugedachte Verlassenschaft zu erwerben, muss die bedachte Person den Eintritt der Bedingung erleben und in diesem Zeitpunkt erbfähig sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 701 (1 Treffer, gelesen), § 702 (0 Treffer), § 703 (3 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Die Rechtssätze zu § 703 stammen aus den Jahren 1976 bis 2011 und sprechen von § 615 Abs 2 und § 608 ABGB; diese Paragraphennummern bezeichnen die Fassung vor dem Erbrechts-Änderungsgesetz 2015; die heute geltenden Entsprechungen sind in diesem Modul nicht geprüft. Rechtssätze im Wortlaut:
* **§ 701, OGH RS0012603** (`ECLI:AT:OGH0002:1970:RS0012603`, 8 Ob 124/70; 2. 6. 1970, zu §§ 655, 696, 699, 701): »Die einer letztwilligen Verfügung beigesetzte Bedingung der erfolgten Eheschließung mit dem Bedachten kann gem. dem festgestellten Willen des Erblassers unter Umständen auch durch eine bloß kirchliche Trauung erfüllt werden.« Der Rechtssatz betrifft die Erfüllung nach dem Willen des Erblassers (§ 699), nicht die Wiederholung nach § 701; nicht modelliert.
* **§ 703, OGH RS0012568** (`ECLI:AT:OGH0002:1976:RS0012568`, 6 Ob 154/75 u. a.; zuletzt 23. 4. 2024): »Eine Wertungsübereinstimmung zwischen den §§ 703 und 705 ABGB einerseits und der Novellenbestimmung des § 615 Abs 2 ABGB führt zu einer einschränkenden Auslegung des letztgenannten Norm in dem Sinn, dass im Zweifel der in einem ungewissen künftigen Ereignis gelegene Substitutionsfall vom Bedachten erlebt werden muss.« **RS0127624** (`ECLI:AT:OGH0002:2011:RS0127624`, 2 Ob 58/11k; 22. 12. 2011): »Ist die Einsetzung namentlich genannter Nacherben an die Kinderlosigkeit des Vorerben geknüpft, so ist diese aufschiebend bedingt, sodass nicht die Zweifelsregel des § 615 Abs 2 ABGB zur Anwendung gelangen könnte, sondern nur jene des § 703 ABGB.« **RS0012368** (`ECLI:AT:OGH0002:1990:RS0012368`, 6 Ob 1/90 u. a.; zuletzt 22. 12. 2011): »Die Zweifelsregel des § 615 Abs 2 ABGB oder die sie im konkreten Fall etwa verdrängende Regel des § 703 ABGB ist einer konkreten Regelungsabsicht des Erblassers nachgeordnet. Es sind daher alle bei letztwilligen Verfügungen zulässigen Auslegungsmittel auszuschöpfen, ehe auf die zitierten Gesetzesregeln zurückgegriffen werden dar. Zu diesen Auslegungsmitteln gehört auch die Ermittlung des hypothetischen Testierwillens.« Die drei Rechtssätze betreffen die Abgrenzung zur Zweifelsregel der (alten) Substitution und die Auslegung; das Modell führt sie nicht.
* **§ 702:** keine Rechtsprechung im RIS (0 Treffer).

## Spannungen

Keine Spannung im Sinn von AGENTS.md (Wortlaut und Rechtsprechung stehen nicht belegt im Widerspruch). **Wortlautfragen ohne eigenen Rechtssatz:**
* § 701 „nur dann neuerlich erfüllt werden, wenn sie in einer Handlung … besteht, die von ihm wiederholt werden kann“: Der Wortlaut nennt zwei Voraussetzungen, die beide gegeben sein müssen („nur dann … wenn“), und sagt nicht ausdrücklich, dass bei Vorliegen beider die Bedingung neuerlich zu erfüllen ist. Das Modell liest sie als notwendige Bedingung der neuerlichen Erfüllung: fehlt eine, muss nicht neuerlich erfüllt werden (some false); liegen beide vor, keine Aussage (none).
* § 701 „schon zu Lebzeiten des Verstorbenen erfüllt worden“: Der Wortlaut sagt nicht, ob die Erfüllung vor oder nach der Errichtung der letztwilligen Verfügung liegen muss; das Modell lässt es offen und fragt nur, ob die Bedingung zu Lebzeiten erfüllt wurde (Wertung).
* § 701 „Handlung des Erben oder Vermächtnisnehmers“: Ob auch eine Handlung eines Dritten oder ein Ereignis ohne Handlung gemeint sein kann, sagt § 701 nicht; das Modell nimmt die beiden Merkmale als Wertung.
* § 702 „ohne ausdrückliche Erklärung des Verstorbenen nicht auf den … nachberufenen … auszudehnen“: Der Wortlaut sagt nicht, was bei einer ausdrücklichen Erklärung gilt; das Modell sagt dazu nichts (none). Ob eine nicht ausdrückliche, aber durch Auslegung ermittelte Erklärung genügt, sagt § 702 nicht (der Wortlaut verlangt „ausdrückliche“); das Modell führt „ausdrücklich“ als Wertung.
* § 702 „den Erben oder Vermächtnisnehmer einschränkende Bedingung“: Ob jede Bedingung im Sinn des § 696 gemeint ist, sagt § 702 nicht; das Modell nimmt „einschränkend“ als Wertung.
* § 703 „erleben“: Der Wortlaut sagt nicht, wie zu entscheiden ist, wenn der Bedachte am Tag des Eintritts stirbt; das Modell kennt nur Kalendertage und gibt für diesen Fall offen aus.
* § 703 „erbfähig sein“: Die Erbfähigkeit regelt § 703 nicht; das Modell nimmt sie als Wertung (Eingabe).
* § 703 „Um … zu erwerben, muss“: eine notwendige Bedingung; das Modell sagt daher nur: ohne Erleben oder ohne Erbfähigkeit kein Erwerb (some false), sonst keine Aussage (none).

## Befunde

* **Wiederholung (`lebzeiten_nicht_erfuellt_keine_aussage`, `ohne_handlung_keine_wiederholung`, `nicht_wiederholbar_keine_wiederholung`, `handlung_und_wiederholbar_keine_aussage`, `beispiel_701`):** Eine schon zu Lebzeiten erfüllte Bedingung muss nur neuerlich erfüllt werden, wenn sie in einer wiederholbaren Handlung besteht; fehlt eines von beiden, muss sie nicht neuerlich erfüllt werden.
* **Nachberufene (`ohne_erklaerung_nicht_ausgedehnt`, `mit_erklaerung_keine_aussage`, `nicht_einschraenkend_keine_aussage_702`, `beispiel_702`):** Ohne ausdrückliche Erklärung wird eine einschränkende Bedingung nicht auf den Nachberufenen ausgedehnt; mit Erklärung sagt § 702 nichts.
* **Erleben und Erbfähigkeit (`ohne_tod_erlebt`, `tod_vor_eintritt_nicht_erlebt`, `tod_nach_eintritt_erlebt`, `tod_am_eintrittstag_offen`, `nicht_erlebt_kein_erwerb`, `nicht_erbfaehig_kein_erwerb`, `erleben_und_erbfaehig_keine_aussage`, `ohne_aufschiebende_bedingung_keine_aussage`, `beispiel_703`):** Wer den Eintritt der aufschiebenden Bedingung nicht erlebt oder zu dieser Zeit nicht erbfähig ist, erwirbt nicht; sonst sagt § 703 nichts.

**Annahmen:** Rechtliche Merkmale (erfüllt zu Lebzeiten, Handlung, wiederholbar, einschränkend, ausdrücklich, aufschiebend und möglich, erbfähig) sind Wertungen (`Wertung`, mit `offen`) und Eingaben ohne Voreinstellung. Das Erleben folgt aus Todestag und Eintrittstag (Kalendertage, gültige Daten angenommen). Der Eintrittstag der Bedingung ist dabei zwingend eine Eingabe (`eintritt : Datum`): Das Modell kennt keinen Ausgang für den Fall, dass die Bedingung nie eintritt; eine Bedingung ohne bestimmten Eintrittstag und eine Bedingung, die nie eintritt, sind nicht modelliert. Ergebnisse der Form `Option Bool` sagen mit `none`, dass die Norm nichts sagt.

## Nicht modelliert

* § 701: die Frage, ob die Erfüllung vor oder nach Errichtung liegt, die Auslegung der Bedingung als Handlung oder Ereignis, die Wiederholbarkeit im Einzelnen, die Erfüllung nach dem Willen des Erblassers (RS0012603).
* § 702: die Ermittlung einer nicht ausdrücklichen Erklärung durch Auslegung, die Nachberufung selbst (Ersatzerbschaft und Nacherbschaft nach anderen Paragraphen).
* § 703: die Zweifelsregel der alten Substitution (§ 615 Abs 2 in der Fassung vor 2017, RS0012568, RS0127624, RS0012368), die Erbfähigkeit im Einzelnen, die Zeitpunkte unterhalb eines Kalendertages, die Rechtsfolge außerhalb des Erwerbs (etwa an wen die Verlassenschaft fällt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 701, 702, 703 ABGB, OGH RS0012603, RS0012568, RS0012368 | `ohne_handlung_keine_wiederholung`, `ohne_erklaerung_nicht_ausgedehnt`, `tod_am_eintrittstag_offen`

namespace AustrianLawLean.ABGB.EinschraenkungBedingungErfuellung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- Hilfsfunktion: Folgt aus einer Wertung ein Ergebnis? Nur wenn sie sicher zutrifft (ja) liefert sie das Ergebnis `r`; sonst sagt die Norm nichts (none). -/
def nurWennJa (w : Wertung) (r : Bool) : Option Bool :=
  match w with
  | .ja => some r
  | _ => none

/-! ## § 701: Erfüllung zu Lebzeiten des Verstorbenen -/

/-- § 701 ABGB: Muss die Bedingung nach dem Tod neuerlich erfüllt werden? Wurde sie zu Lebzeiten erfüllt und besteht sie nicht in einer Handlung des Erben oder Vermächtnisnehmers, die von ihm wiederholt werden kann, muss sie nicht neuerlich erfüllt werden (some false). Wurde sie nicht zu Lebzeiten erfüllt, trifft § 701 keine Aussage (none); besteht sie in einer wiederholbaren Handlung, ebenfalls keine (none), weil „nur dann“ eine notwendige Bedingung ausdrückt. -/
def neuerlicheErfuellungNoetig (zuLebzeitenErfuellt handlungDesBedachten wiederholbar : Wertung) : Option Bool :=
  nurWennJa (und zuLebzeitenErfuellt (nicht (und handlungDesBedachten wiederholbar))) false

/-- **Befund (§ 701):** Wurde die Bedingung zu Lebzeiten nicht erfüllt, trifft § 701 keine Aussage. -/
theorem lebzeiten_nicht_erfuellt_keine_aussage (h w : Wertung) : neuerlicheErfuellungNoetig nein h w = none := by
  cases h <;> cases w <;> rfl

/-- **Befund (§ 701):** Besteht die schon erfüllte Bedingung nicht in einer Handlung des Erben oder Vermächtnisnehmers, muss sie nicht neuerlich erfüllt werden, wie wiederholbar auch immer. -/
theorem ohne_handlung_keine_wiederholung (w : Wertung) : neuerlicheErfuellungNoetig ja nein w = some false := by
  cases w <;> rfl

/-- **Befund (§ 701):** Ist die Handlung nicht wiederholbar, muss die schon erfüllte Bedingung nicht neuerlich erfüllt werden. -/
theorem nicht_wiederholbar_keine_wiederholung (h : Wertung) : neuerlicheErfuellungNoetig ja h nein = some false := by
  cases h <;> rfl

/-- **Befund (§ 701):** Besteht sie in einer wiederholbaren Handlung, sagt § 701 nichts (notwendige Bedingung der Wiederholung). -/
theorem handlung_und_wiederholbar_keine_aussage : neuerlicheErfuellungNoetig ja ja ja = none := rfl

/-- Nicht-Leerheit: Die Bedingung, ein Studium abzuschließen, wurde schon zu Lebzeiten erfüllt: sie ist eine Handlung des Bedachten, aber nicht wiederholbar: nicht neuerlich zu erfüllen. Die Bedingung, 1000 Euro an die Gemeinde zu zahlen, ist wiederholbar: § 701 sagt nichts. Wurde sie zu Lebzeiten nicht erfüllt: keine Aussage. Die Bedingung, dass die Tochter heiratet, ist keine Handlung des Bedachten (falls dieser nicht die Tochter ist): nicht neuerlich zu erfüllen. -/
theorem beispiel_701 :
    neuerlicheErfuellungNoetig ja ja nein = some false ∧ neuerlicheErfuellungNoetig ja ja ja = none ∧
    neuerlicheErfuellungNoetig nein ja nein = none ∧ neuerlicheErfuellungNoetig ja nein ja = some false ∧
    neuerlicheErfuellungNoetig offen nein ja = none ∧ neuerlicheErfuellungNoetig ja offen ja = none := by
  decide

/-! ## § 702: Keine Erfüllung der Bedingung durch Nachberufene -/

/-- § 702 ABGB: Ist die einschränkende Bedingung auf den Nachberufenen auszudehnen? Ohne ausdrückliche Erklärung des Verstorbenen nicht (some false); mit ausdrücklicher Erklärung sagt § 702 nichts (none); ist die Bedingung nicht einschränkend, ebenfalls nichts (none). -/
def ausdehnungAufNachberufenen (einschraenkend ausdruecklicheErklaerung : Wertung) : Option Bool :=
  nurWennJa (und einschraenkend (nicht ausdruecklicheErklaerung)) false

/-- **Befund (§ 702):** Ohne ausdrückliche Erklärung des Verstorbenen wird die einschränkende Bedingung nicht auf den Nachberufenen ausgedehnt. -/
theorem ohne_erklaerung_nicht_ausgedehnt : ausdehnungAufNachberufenen ja nein = some false := rfl

/-- **Befund (§ 702):** Mit ausdrücklicher Erklärung sagt § 702 nichts; es wird weder ausgedehnt noch nicht ausgedehnt. -/
theorem mit_erklaerung_keine_aussage (e : Wertung) : ausdehnungAufNachberufenen e ja = none := by
  cases e <;> rfl

/-- **Befund (§ 702):** Eine nicht einschränkende Bedingung regelt § 702 nicht. -/
theorem nicht_einschraenkend_keine_aussage_702 (e : Wertung) : ausdehnungAufNachberufenen nein e = none := by
  cases e <;> rfl

/-- Nicht-Leerheit: Einschränkende Bedingung, keine ausdrückliche Erklärung: nicht ausgedehnt. Mit ausdrücklicher Erklärung: keine Aussage. Ist unklar, ob die Erklärung ausdrücklich ist: keine Aussage. -/
theorem beispiel_702 :
    ausdehnungAufNachberufenen ja nein = some false ∧ ausdehnungAufNachberufenen ja ja = none ∧
    ausdehnungAufNachberufenen ja offen = none ∧ ausdehnungAufNachberufenen offen nein = none := by
  decide

/-! ## § 703: Erleben des Eintritts und Erbfähigkeit bei aufschiebender Bedingung -/

/-- § 703 ABGB: Erlebt die bedachte Person den Eintritt der Bedingung? Stirbt sie vor dem Tag des Eintritts, nein; stirbt sie nach dem Tag des Eintritts oder ist sie nicht gestorben, ja; stirbt sie am Tag des Eintritts, ist es offen (der Wortlaut sagt nicht, wie ein Tod am selben Tag zu behandeln ist). -/
def erlebtEintritt (todDerBedachten : Option Datum) (eintritt : Datum) : Wertung :=
  match todDerBedachten with
  | none => ja
  | some t => if Datum.lt t eintritt then nein else if Datum.lt eintritt t then ja else offen

/-- § 703 ABGB: Ist der Erwerb der unter aufschiebender Bedingung zugedachten Verlassenschaft ausgeschlossen? Ist die Bedingung aufschiebend und möglich, und erlebt die Person den Eintritt nicht oder ist sie nicht erbfähig, ja (some true); sonst trifft § 703 keine Aussage (none), weil beides nur notwendig ist. -/
def erwerbAusgeschlossen703 (aufschiebendUndMoeglich erlebt erbfaehigImZeitpunkt : Wertung) : Option Bool :=
  nurWennJa (und aufschiebendUndMoeglich (oder (nicht erlebt) (nicht erbfaehigImZeitpunkt))) true

/-- **Befund (§ 703):** Wer nicht stirbt, erlebt den Eintritt. -/
theorem ohne_tod_erlebt (e : Datum) : erlebtEintritt none e = ja := rfl

/-- **Befund (§ 703):** Stirbt die Person vor dem Eintritt, erlebt sie ihn nicht. -/
theorem tod_vor_eintritt_nicht_erlebt (t e : Datum) (h : Datum.lt t e = true) : erlebtEintritt (some t) e = nein := by
  simp [erlebtEintritt, h]

/-- **Befund (§ 703):** Stirbt die Person nach dem Eintritt, erlebt sie ihn. -/
theorem tod_nach_eintritt_erlebt (t e : Datum) (h : Datum.lt e t = true) : erlebtEintritt (some t) e = ja := by
  have h' : Datum.lt t e = false := Datum.lt_eq_false_of_le t e (by
    unfold Datum.le Datum.lt at *
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
    omega)
  simp [erlebtEintritt, h, h']

/-- **Befund (§ 703):** Stirbt die Person am Tag des Eintritts, ist es offen. -/
theorem tod_am_eintrittstag_offen (t : Datum) : erlebtEintritt (some t) t = offen := by
  simp [erlebtEintritt, Datum.lt]

/-- **Befund (§ 703):** Wer den Eintritt nicht erlebt, erwirbt nicht, wie es um die Erbfähigkeit steht. -/
theorem nicht_erlebt_kein_erwerb (f : Wertung) : erwerbAusgeschlossen703 ja nein f = some true := by
  cases f <;> rfl

/-- **Befund (§ 703):** Wer zu diesem Zeitpunkt nicht erbfähig ist, erwirbt nicht, auch wenn er den Eintritt erlebt. -/
theorem nicht_erbfaehig_kein_erwerb (e : Wertung) : erwerbAusgeschlossen703 ja e nein = some true := by
  cases e <;> rfl

/-- **Befund (§ 703):** Erlebt die Person den Eintritt und ist sie erbfähig, trifft § 703 keine Aussage (notwendige Bedingung). -/
theorem erleben_und_erbfaehig_keine_aussage : erwerbAusgeschlossen703 ja ja ja = none := rfl

/-- **Befund (§ 703):** Ist die Bedingung nicht aufschiebend (oder nicht möglich), trifft § 703 keine Aussage. -/
theorem ohne_aufschiebende_bedingung_keine_aussage (e f : Wertung) : erwerbAusgeschlossen703 nein e f = none := by
  cases e <;> cases f <;> rfl

/-- Nicht-Leerheit: Der Bedachte stirbt am 1. 5. 2030; die Bedingung tritt am 2. 5. 2030 ein: nicht erlebt, Erwerb ausgeschlossen. Tritt sie am 30. 4. 2030 ein: erlebt, keine Aussage. Tritt sie am 1. 5. 2030 ein: offen, kein sicherer Ausschluss. Ist er nicht erbfähig: ausgeschlossen. -/
theorem beispiel_703 :
    erlebtEintritt (some ⟨2030, 5, 1⟩) ⟨2030, 5, 2⟩ = nein ∧ erlebtEintritt (some ⟨2030, 5, 1⟩) ⟨2030, 4, 30⟩ = ja ∧
    erlebtEintritt (some ⟨2030, 5, 1⟩) ⟨2030, 5, 1⟩ = offen ∧ erlebtEintritt (some ⟨2030, 12, 31⟩) ⟨2031, 1, 1⟩ = nein ∧
    erwerbAusgeschlossen703 ja (erlebtEintritt (some ⟨2030, 5, 1⟩) ⟨2030, 5, 2⟩) ja = some true ∧
    erwerbAusgeschlossen703 ja (erlebtEintritt (some ⟨2030, 5, 1⟩) ⟨2030, 4, 30⟩) ja = none ∧
    erwerbAusgeschlossen703 ja (erlebtEintritt (some ⟨2030, 5, 1⟩) ⟨2030, 5, 1⟩) ja = none ∧
    erwerbAusgeschlossen703 ja (erlebtEintritt none ⟨2030, 5, 1⟩) nein = some true := by
  decide

end AustrianLawLean.ABGB.EinschraenkungBedingungErfuellung
