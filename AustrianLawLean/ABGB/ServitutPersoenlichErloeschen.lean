import AustrianLawLean.Grundlagen.Wertung

/-!
# Erlöschen der persönlichen Servituten und Abgrenzung der beständigen Renten (§§ 529, 530 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 529 (`NOR12018256`) und § 530 (`NOR12018257`). Die allgemeinen Erlöschensgründe der Dienstbarkeiten (§§ 524 bis 528) stehen in `ABGB.ServitutErloeschenGruende`, die Tragweite des Todes für Rechte und Verbindlichkeiten allgemein (§ 1448) in `ABGB.ErloeschenUntergang`.

Zitate:
* **§ 529 ABGB:** „Persönliche Servituten hören mit dem Tode auf. Werden sie ausdrücklich auf die Erben ausgedehnt; so sind im Zweifel nur die ersten gesetzlichen Erben darunter verstanden. Das einer Familie verliehene Recht aber geht auf alle Mitglieder derselben über. Die von einer Gemeinde oder einer andern moralischen Person erworbene persönliche Servitut dauert so lange, als die moralische Person besteht.“
* **§ 530 ABGB:** „Beständige jährliche Renten sind keine persönliche Servitut, und können also ihrer Natur nach auf alle Nachfolger übertragen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 529 (15 Treffer, die ersten zehn gelesen, die übrigen fünf nicht abgefragt) und § 530 (57 Treffer, die ersten zehn gelesen, die übrigen 47 nicht abgefragt). Nicht abgefragt: VwGH und VfGH.
* **§ 529, OGH RS0011556** (`ECLI:AT:OGH0002:1980:RS0011556`, zuletzt 2026): »Persönliche Dienstbarkeiten haben als Subjekt eine bestimmte Person, der ein Vorteil verschafft werden soll. Das aus der Dienstbarkeit erfließende Recht endet daher spätestens mit dem Tod des Berechtigten, wenn nicht die Erstreckung des Rechtes auf die Erben ausdrücklich bedungen wurde. Bei den Grunddienstbarkeiten steht das Recht hingegen dem jeweiligen Eigentümer einer bestimmten Liegenschaft (des herrschenden Gutes) zu.« Das Modell führt es (`Servitutart`, `endetMitTod`).
* **§ 529, OGH RS0062349** (`ECLI:AT:OGH0002:1995:RS0062349`, zuletzt 2014): »Die Erstreckung einer persönlichen Dienstbarkeit ist jedoch nur für die (ersten) gesetzlichen Erben vorgesehen.« Das Modell führt es (`geltungAufErben`).
* **§ 529, OGH RS0011587** (`ECLI:AT:OGH0002:1958:RS0011587`, zuletzt 2010): Die enge Verwandtschaft zwischen den unregelmäßigen (§ 479) und den persönlichen (§ 478) Dienstbarkeiten rechtfertige es, auf sie die für die persönlichen Servituten geltenden Rechtsvorschriften anzuwenden, insbesondere § 529; »Daher erlischt im Zweifel auch eine unregelmäßige Dienstbarkeit mit dem Tode des Berechtigten.« Siehe Spannungen. **RS0011607** (`ECLI:AT:OGH0002:1958:RS0011607`, zuletzt 2026): Die Rechtsvermutung zugunsten der regelmäßigen Servitut (§ 479 Schlusssatz) werde nur bei eindeutiger Urkundenauslegung widerlegt; »Erst wenn die Rechtsvermutung des § 479 Schlusssatz widerlegt ist, können die Bestimmungen des § 529 ABGB eine Rolle spielen.«
* **§ 529, OGH RS0011619** (`ECLI:AT:OGH0002:1982:RS0011619`, zuletzt 2021): Im Falle der Übertragung einer Personalservitut ihrer Ausübung nach als dingliches Recht bleibe allein der ursprünglich dinglich Berechtigte dem Eigentümer gegenüber berechtigt und verpflichtet; »mit seinem Tode ( bei einer juristischen Person: dem Ende ihres Bestehens ) erlischt das Recht.« Das Modell führt es als Folge des Endes (`endetMitTod`, `endeDerJuristischenPerson`). **RS0106151** (`ECLI:AT:OGH0002:1996:RS0106151`, zuletzt 2010): »Persönliche Dienstbarkeiten enden erst mit dem Tod des Berechtigten. Vorübergehender Nichtgebrauch - etwa aus gesundheitlichen Gründen - bedeutet noch nicht die völlige Zwecklosigkeit der Servitut für den Berechtigten und auch noch keinen (schlüssigen) Verzicht darauf.« Das Modell führt es (`nichtgebrauch_beendet_nicht`).
* **§ 529, OGH RS0030723, RS0011626, RS0011000, RS0103056** (je gelesen): Vorausvermächtnis an der Ehewohnung bei erlöschender persönlicher Dienstbarkeit (RS0030723), Übertragung der Ausübung des Fruchtnießungsrechts (RS0011626), Fischereirecht (RS0011000), entgeltliche Dienstbarkeit des Tourismusverbandes (RS0103056). Nicht modelliert.
* **§ 530, OGH RS0105768** (`ECLI:AT:OGH0002:1996:RS0105768`, zuletzt 2024): »Typischer Inhalt einer Servitut ist die Verpflichtung des Eigentümers der dienenden Sache nur zu einem Dulden oder Unterlassen. Im Unterschied zur Reallast darf die Pflicht zu positiven Leistungen nicht Hauptinhalt sein, sondern nur Mittel zum Zweck; bei Dienstbarkeiten ist also ein Tun des Verpflichteten nur insoweit ausgeschlossen, als es den Hauptinhalt des Rechts bilden soll.« Das Modell führt es als Abgrenzung (`artNachHauptinhalt`). **RS0012180** (`ECLI:AT:OGH0002:1972:RS0012180`, zuletzt 2021): »Die Reallast ist die Belastung eines Grundstückes mit der Haftung des jeweiligen Eigentümers für die Leistungen.« **RS0011670:** § 482 sei nicht zwingendes Recht; wo der Eigentümer zu einer Leistung verpflichtet sei, enthalte die Dienstbarkeit reallastartige Elemente, ohne dass deshalb eine Reallast neben der Dienstbarkeit anzunehmen sei.
* **§ 530, OGH RS0128561, RS0116184, RS0012178, RS0012190, RS0016305, RS0012170, RS0012193** (je gelesen): Begründung neuer Reallasten, wesentliche Merkmale der Reallast, Ertragsbezug, Wasserzufuhr, Fruchtgenuss neben dem Ausgedinge, Ausgedinge. Nicht modelliert.

## Spannungen

### § 529: Unregelmäßige Dienstbarkeit und Tod des Berechtigten
**Art:** Analogie

**Wortlaut:** § 529 „Persönliche Servituten hören mit dem Tode auf.“ (`NOR12018256`)

**Rechtsprechung:** OGH RS0011587 (5 Ob 54/58, zuletzt 2 Ob 124/09p, 22. 4. 2010): Auf die unregelmäßigen Dienstbarkeiten (§ 479) seien die für die persönlichen Servituten geltenden Rechtsvorschriften, insbesondere § 529, anzuwenden; »Daher erlischt im Zweifel auch eine unregelmäßige Dienstbarkeit mit dem Tode des Berechtigten.«

**Modell:** Der Wortlaut spricht nur von persönlichen Servituten; zur unregelmäßigen Dienstbarkeit sagt er nichts (`Lesart529.wortlaut` gibt `offen`). Der Rechtssatz wendet § 529 im Zweifel entsprechend an (`Lesart529.rechtsprechung` gibt `ja`). Für die regelmäßige Grunddienstbarkeit sagt RS0011556, das Recht stehe dem jeweiligen Eigentümer zu (`nein` in beiden Lesarten). Die Lesarten gehen genau bei der unregelmäßigen Dienstbarkeit auseinander (`lesarten_529_weichen_ab`). Dass die Anwendung auf die unregelmäßige Dienstbarkeit eine Analogie ist, sagt der Rechtssatz selbst (enge Verwandtschaft).

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 529 sagt „im Zweifel nur die ersten gesetzlichen Erben“; was der Zweifel ist und wer die „ersten“ gesetzlichen Erben sind (Parentelen, siehe `ABGB.Erbrecht`), regelt § 529 nicht. Das Modell nimmt die Eigenschaft „erster gesetzlicher Erbe“ als Eingabe.
* § 529 sagt „ausdrücklich auf die Erben ausgedehnt“; ob eine stillschweigende Erstreckung genügt, sagt der Wortlaut nicht (RS0011556: „ausdrücklich bedungen“). Das Modell verlangt die ausdrückliche Erstreckung.
* § 529 sagt „Familie“; wer Mitglied ist und bis wann das Recht besteht, sagt der Wortlaut nicht.
* § 530 sagt „beständige jährliche Renten“; wann eine Rente beständig ist und was in der Rechtsprechung zur Reallast gehört (RS0128561), ist nicht modelliert.

## Befunde

* **§ 529: Persönliche Servituten enden mit dem Tod des Berechtigten, vorübergehender Nichtgebrauch beendet sie nicht; ausdrücklich auf Erben ausgedehnt gehen sie im Zweifel nur auf die ersten gesetzlichen Erben über, das Recht der Familie auf alle Mitglieder, das der moralischen Person gilt, solange sie besteht (`endetMitTod`, `geltung_auf_erben_gdw`, `familie_alle_mitglieder`, `nichtgebrauch_beendet_nicht`, `lesarten_529_weichen_ab`).**
* **§ 530: Eine beständige jährliche Rente ist keine persönliche Servitut und geht auf alle Nachfolger über; eine Pflicht zu positiven Leistungen im Hauptinhalt macht ein Recht zur Reallast, nicht zur Dienstbarkeit (`rente_nicht_persoenlich`, `rente_auf_nachfolger`, `art_nach_hauptinhalt_gdw`).**
* **Nicht-Leerheit:** `beispiele_529` und `beispiele_530` erreichen jeden Ausgang.

**Annahmen:** (1) Alle Tatsachen sind Eingaben. (2) Ein Recht besteht „im Zweifel“, wenn nichts anderes bedungen ist; abweichende Bedingungen lässt das Modell als Eingabe zu. (3) Die Lesart der Rechtsprechung zur unregelmäßigen Dienstbarkeit gilt „im Zweifel“.

## Nicht modelliert

* § 529: die Bestimmung des Berechtigten bei Familie und moralischer Person, die Fortdauer nach Wegfall der moralischen Person, die Übertragung der Ausübung (RS0011619, RS0011626), Wohnungsrecht und Vorausvermächtnis (RS0030723).
* § 530: Reallast und Ausgedinge im Einzelnen (siehe Rechtssätze), Eintragung im Grundbuch, Übertragung beständiger Renten im Detail.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.ServitutPersoenlichErloeschen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 529: Persönliche Servituten -/

/-- Art der Dienstbarkeit für die Frage, ob sie mit dem Tod endet. -/
inductive Servitutart where
  /-- Persönliche Dienstbarkeit (§ 478). -/
  | persoenlich
  /-- Unregelmäßige Dienstbarkeit (§ 479). -/
  | unregelmaessig
  /-- Regelmäßige Dienstbarkeit (Grunddienstbarkeit): Das Recht steht dem jeweiligen Eigentümer des herrschenden Gutes zu. -/
  | grunddienstbarkeit
  deriving DecidableEq, Repr

/-- Lesarten zur unregelmäßigen Dienstbarkeit (siehe Spannungen). -/
inductive Lesart529 where
  /-- Wortlaut: § 529 nennt nur persönliche Servituten. -/
  | wortlaut
  /-- OGH RS0011587: Im Zweifel auch die unregelmäßige Dienstbarkeit. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 529 Satz 1: Endet die Dienstbarkeit mit dem Tod des Berechtigten? Persönlich `ja`; Grunddienstbarkeit `nein` (RS0011556); unregelmäßig: Wortlaut `offen`, Rechtsprechung `ja`. -/
def endetMitTod (l : Lesart529) : Servitutart → Wertung
  | .persoenlich => ja
  | .grunddienstbarkeit => nein
  | .unregelmaessig =>
      match l with
      | .wortlaut => offen
      | .rechtsprechung => ja

/-- **Befund (§ 529 Satz 1):** Die persönliche Servitut endet mit dem Tod in beiden Lesarten, die Grunddienstbarkeit in keiner. -/
theorem persoenlich_endet_grund_nie (l : Lesart529) :
    endetMitTod l .persoenlich = ja ∧ endetMitTod l .grunddienstbarkeit = nein := by
  cases l <;> decide

/-- **Befund (Spannung Analogie):** Die Lesarten gehen genau bei der unregelmäßigen Dienstbarkeit auseinander. -/
theorem lesarten_529_weichen_ab (a : Servitutart) :
    endetMitTod .wortlaut a ≠ endetMitTod .rechtsprechung a ↔ a = .unregelmaessig := by
  cases a <;> decide

/-- **Befund (RS0106151):** Vorübergehender Nichtgebrauch (etwa aus gesundheitlichen Gründen) beendet die persönliche Dienstbarkeit nicht: Ihr Ende hängt allein vom Tod ab, nicht vom Gebrauch. Das Modell führt es als Unabhängigkeit des Endes vom Gebrauch. -/
theorem nichtgebrauch_beendet_nicht (l : Lesart529) (_gebrauch : Bool) : endetMitTod l .persoenlich = ja := by
  cases l <;> rfl

/-- § 529 Satz 2: Gilt die persönliche Servitut nach dem Tod für die Erben? Nur bei ausdrücklicher Ausdehnung und nur für die ersten gesetzlichen Erben „im Zweifel“; ist abweichend bestimmt, trifft § 529 keine Aussage (`offen`). -/
def geltungAufErben (ausdruecklichErstreckt ersterGesetzlicherErbe abweichendBestimmt : Bool) : Wertung :=
  if !ausdruecklichErstreckt then nein
  else if abweichendBestimmt then offen
  else ofBool ersterGesetzlicherErbe

/-- **Befund (§ 529 Satz 2, RS0062349):** Der Erbe tritt feststehend genau dann ein, wenn die Ausdehnung ausdrücklich ist, nichts Abweichendes bestimmt ist und er erster gesetzlicher Erbe ist. -/
theorem geltung_auf_erben_gdw (a e b : Bool) :
    geltungAufErben a e b = ja ↔ (a = true ∧ e = true ∧ b = false) := by
  cases a <;> cases e <;> cases b <;> decide

/-- **Befund (§ 529 Satz 2, Grenze):** Ohne ausdrückliche Ausdehnung gilt die Servitut nicht für die Erben, auch nicht für die ersten gesetzlichen. -/
theorem ohne_ausdehnung_nie (e b : Bool) : geltungAufErben false e b = nein := by
  cases e <;> cases b <;> rfl

/-- § 529 Satz 3: Das einer Familie verliehene Recht geht auf alle Mitglieder über. -/
def familieAlleMitglieder (mitgliedDerFamilie : Bool) : Wertung := ofBool mitgliedDerFamilie

/-- **Befund (§ 529 Satz 3):** Jedes Mitglied der Familie, und kein Außenstehender, tritt in das Recht ein. -/
theorem familie_alle_mitglieder :
    familieAlleMitglieder true = ja ∧ familieAlleMitglieder false = nein := by
  decide

/-- § 529 Satz 4: Die von einer Gemeinde oder einer anderen moralischen Person erworbene persönliche Servitut dauert, solange die Person besteht (Tage als natürliche Zahlen; die Servitut besteht, solange der Tag vor dem Ende des Bestehens liegt). -/
def endeDerJuristischenPerson (heute endeDesBestehens : Nat) : Bool := decide (heute < endeDesBestehens)

/-- **Beispiele (§ 529, jeder Ausgang, Grenzen beidseitig):** Tod beendet die persönliche Servitut; die ersten gesetzlichen Erben erben bei ausdrücklicher Ausdehnung, andere nicht, bei abweichender Bestimmung offen; die juristische Person: im letzten Tag davor besteht das Recht, am Ende nicht mehr. -/
theorem beispiele_529 :
    endetMitTod .rechtsprechung .unregelmaessig = ja ∧ endetMitTod .wortlaut .unregelmaessig = offen ∧
    geltungAufErben true true false = ja ∧ geltungAufErben true false false = nein ∧
    geltungAufErben true true true = offen ∧ geltungAufErben false true false = nein ∧
    endeDerJuristischenPerson 99 100 = true ∧ endeDerJuristischenPerson 100 100 = false := by
  decide

/-! ## § 530: Beständige jährliche Renten -/

/-- Art des Rechts an der belasteten Sache nach der Abgrenzung der Rechtsprechung. -/
inductive Rechtsart where
  /-- Dienstbarkeit: Dulden oder Unterlassen im Hauptinhalt. -/
  | dienstbarkeit
  /-- Reallast: wiederkehrende positive Leistungen im Hauptinhalt, Schuldnerschaft knüpft an das Eigentum. -/
  | reallast
  deriving DecidableEq, Repr

/-- RS0105768: Die Art nach dem Hauptinhalt: Ist die Pflicht zu positiven Leistungen Hauptinhalt, liegt eine Reallast vor, ist sie nur Mittel zum Zweck, eine Dienstbarkeit. -/
def artNachHauptinhalt (positiveLeistungIstHauptinhalt : Bool) : Rechtsart :=
  if positiveLeistungIstHauptinhalt then .reallast else .dienstbarkeit

/-- **Befund (RS0105768):** Reallast genau dann, wenn die positive Leistung der Hauptinhalt ist. -/
theorem art_nach_hauptinhalt_gdw (b : Bool) : artNachHauptinhalt b = .reallast ↔ b = true := by
  cases b <;> decide

/-- § 530: Ist die beständige jährliche Rente eine persönliche Servitut? Nie. -/
def renteIstPersoenlicheServitut : Bool := false

/-- § 530: Kann die beständige jährliche Rente auf alle Nachfolger übertragen werden? „ihrer Natur nach“ ja. -/
def renteAufNachfolger : Bool := true

/-- **Befund (§ 530):** Die beständige jährliche Rente ist keine persönliche Servitut. -/
theorem rente_nicht_persoenlich : renteIstPersoenlicheServitut = false := rfl

/-- **Befund (§ 530):** Sie kann also auf alle Nachfolger übertragen werden, anders als die persönliche Servitut, die mit dem Tod endet. -/
theorem rente_auf_nachfolger :
    renteAufNachfolger = true ∧ endetMitTod .wortlaut .persoenlich = ja := by
  decide

/-- **Beispiele (§ 530, jeder Ausgang):** Hauptinhalt positive Leistung: Reallast; nur Mittel zum Zweck: Dienstbarkeit. -/
theorem beispiele_530 :
    artNachHauptinhalt true = .reallast ∧ artNachHauptinhalt false = .dienstbarkeit ∧
    renteIstPersoenlicheServitut = false ∧ renteAufNachfolger = true := by
  decide

end AustrianLawLean.ABGB.ServitutPersoenlichErloeschen
