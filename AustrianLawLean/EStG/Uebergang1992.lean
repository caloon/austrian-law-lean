import AustrianLawLean.EStG.Uebergang1991

/-!
# Übergangsbestimmungen aus BGBl. Nr. 312/1992 (Art. 1 Z 27 bis 30): Anwendung, Steuersatz 1993/1994, § 106, Kindervermerke

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): Art. 1 (`NOR12160654`) aus BGBl. Nr. 312/1992. Die Nummer „Art. 1“ kommt beim EStG 1988 im RIS mehrfach vor; die Zuordnung zur Novelle stammt aus den Metadaten. Der Schlüssel trägt die Dokumentnummer (`art1@NOR12160654/…`).

Der Artikel ändert in Z 1 bis 26 (im RIS nur als Anmerkung) das EStG 1988 und regelt in Z 27 bis 30 den Übergang: wann die Novelle anzuwenden ist (Z 27), einen einheitlichen Steuersatz für sonstige Bezüge von Steuerpflichtigen mit Kindern in den Jahren 1993 und 1994 (Z 28), den Wortlaut des § 106 für das zweite Halbjahr 1992 (Z 29) und das Schicksal der Kindervermerke und der Vermerke über Absetzbeträge auf der Lohnsteuerkarte (Z 30). Zu den Sätzen für sonstige Bezüge nach der geltenden Fassung von § 67 siehe `EStG.Sonderzahlungen` und `EStG.SonstigeBezuegeSteuersaetze`, zu den Absetzbeträgen `EStG.Absetzbetraege`, zum Kinderzuschlag in § 106 `EStG.Kinderzuschlag`, zum Baustein der Anknüpfungen `EStG.NovellenAnwendung`.

Zitate:
* **Art. 1 EStG (BGBl. Nr. 312/1992):**
  * Art 1 Satz 1: „Das Einkommensteuergesetz 1988, BGBl. Nr. 400, zuletzt geändert mit BGBl. Nr. 699/1991, wird wie folgt geändert:“
  * Art 1 Z 27 Satz 1: „Dieses Bundesgesetz ist anzuwenden,“
  * Art 1 Z 27 Z 1: „wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für das Kalenderjahr 1993,“
  * Art 1 Z 27 Z 2: „wenn die Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Jahresausgleich festgesetzt wird, für Lohnzahlungszeiträume, die nach dem 31. Dezember 1992 enden“
  * Art 1 Z 27 Z 3: „wenn Anspruch auf Kinderabsetzbeträge im Wege der gemeinsamen Auszahlung mit der Familienbeihilfe besteht, für Zeiträume nach dem 31. Dezember 1992.“
  * Art 1 Z 28: „Abweichend von § 67 Abs. 1 in der Fassung dieses Bundesgesetzes beträgt der Steuersatz bei Steuerpflichtigen mit mindestens einem Kind im Sinne des § 106 in der Fassung dieses Bundesgesetzes für sonstige Bezüge im Sinne des § 67 Abs. 3 und 4 für das Kalenderjahr 1993 einheitlich 3% und für das Kalenderjahr 1994 einheitlich 5%.“
  * Art 1 Z 29 Satz 1: „Für Lohnzahlungszeiträume, die nach dem 30. Juni 1992 beginnen und vor dem 1. Jänner 1993 enden, sowie für die Veranlagung und den Jahresausgleich für das Kalenderjahr 1992 gilt folgendes: § 106 erhält in einem Abs. 1 den Wortlaut der bis zum 30. Juni 1992 geltenden Fassung.“
  * Art 1 Z 29 Satz 2: „Als Abs. 2 wird angefügt:“
  * Art 1 Z 30 Satz 1: „Auf der Lohnsteuerkarte angebrachte Kindervermerke sowie Bescheinigungen über Kinder verlieren mit 1. Jänner 1993 ihre Wirkung.“
  * Art 1 Z 30 Satz 2: „Vermerke über den Alleinverdienerabsetzbetrag oder den Alleinerhalterabsetzbetrag gelten als Vermerke über den Alleinverdienerabsetzbetrag oder den Alleinerzieherabsetzbetrag weiter.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt (VwGH, VfGH und Justiz): Das RIS führt Rechtsprechung zu den Übergangsbestimmungen eines Änderungsgesetzes nicht unter der Normbezeichnung dieses Artikels (eine solche Abfrage ergibt 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘); eine Suche über das Änderungsgesetz (BGBl. Nr. 312/1992) wurde nicht gemacht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Z 27 Z 3 sagt „für Zeiträume nach dem 31. Dezember 1992“ für die gemeinsame Auszahlung von Kinderabsetzbeträgen mit der Familienbeihilfe, nicht, ob ein Zeitraum erfasst ist, der den Stichtag überspannt. Das Modell gibt dafür `Greifen.offen`.
* Z 28 nennt Steuerpflichtige mit „mindestens einem Kind im Sinne des § 106 in der Fassung dieses Bundesgesetzes“; das Modell nimmt die Zahl dieser Kinder als Eingabe und prüft nicht, wer Kind im Sinne des § 106 ist. Für Jahre außer 1993 und 1994, für Bezüge außerhalb von § 67 Abs. 3 und 4 und für Steuerpflichtige ohne ein solches Kind sagt Z 28 nichts (`none`).
* Z 30 Satz 2 sagt „gelten als Vermerke über den Alleinverdienerabsetzbetrag oder den Alleinerzieherabsetzbetrag weiter“. Das Modell liest das paarweise (Vermerk über den Alleinverdienerabsetzbetrag bleibt ein solcher, der über den Alleinerhalterabsetzbetrag wird einer über den Alleinerzieherabsetzbetrag); der Wortlaut sagt das nicht ausdrücklich (Annahme).
* Z 29 Satz 1 sagt, § 106 erhalte „in einem Abs. 1 den Wortlaut der bis zum 30. Juni 1992 geltenden Fassung“; der Wortlaut dieser Fassung steht nicht im Dokument und ist nicht modelliert.

## Befunde

* **Anwendung (Z 27; `z27_anwendung`, `z27_grenzen`):** Die Novelle gilt bei Veranlagung ab 1993, beim Abzug oder Jahresausgleich für Lohnzahlungszeiträume, die nach dem 31. Dezember 1992 enden, und bei gemeinsamer Auszahlung der Kinderabsetzbeträge mit der Familienbeihilfe für Zeiträume nach diesem Tag.
* **Einheitlicher Steuersatz (Z 28; `z28_steuersatz`, `z28_grenzen`):** Für sonstige Bezüge nach § 67 Abs. 3 und 4 beträgt der Steuersatz bei Steuerpflichtigen mit mindestens einem Kind 1993 einheitlich 3 % und 1994 einheitlich 5 %.
* **§ 106 für das zweite Halbjahr 1992 (Z 29 Satz 1; `z29_alteFassung106`, `z29_grenzen`):** Lohnzahlungszeiträume, die nach dem 30. Juni 1992 beginnen und vor dem 1. Jänner 1993 enden, und die Veranlagung und der Jahresausgleich für 1992 folgen dem alten Wortlaut des § 106 Abs. 1.
* **Kindervermerke (Z 30; `kindervermerk_verlust`, `vermerkWeiter`, `vermerk_grenzen`):** Kindervermerke und Bescheinigungen über Kinder verlieren mit 1. Jänner 1993 ihre Wirkung; ein Vermerk über den Alleinerhalterabsetzbetrag gilt als einer über den Alleinerzieherabsetzbetrag weiter.

**Annahmen:** Die Tage sind Eingaben und werden nicht auf gültige Kalendertage geprüft. Steuersätze sind ganze Prozent. Die Zahl der Kinder im Sinne des § 106 ist Eingabe.

## Nicht modelliert

* @nicht-modelliert art1@NOR12160654/t1/satz1: Änderungsanordnung (Eingangsformel samt Anmerkung zu Z 1 bis 26); ohne eigene Voraussetzung oder Rechtsfolge, der Inhalt der Änderungen steht in den geänderten Paragraphen.
* @nicht-modelliert art1@NOR12160654/z29/satz2: Anordnung, als Abs. 2 des § 106 einen Text anzufügen; der Text selbst steht nur als Anmerkung (nächste Stelle) und ist im Dokument nicht enthalten.
* @nicht-modelliert art1@NOR12160654/s1: Anmerkung des RIS „es folgt der Text des § 106 Abs. 2“; der Text des Absatzes fehlt im Dokument, nichts zu modellieren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 1 Z 27 bis 30 EStG 1988 (BGBl. Nr. 312/1992: Anwendung, Steuersatz 1993 und 1994, § 106, Kindervermerke) | `z27_grenzen`, `z28_grenzen`, `z29_grenzen`, `vermerk_grenzen`

namespace AustrianLawLean.EStG.Uebergang1992

open AustrianLawLean.Grundlagen
open AustrianLawLean.EStG.NovellenAnwendung

/-- Der Weg, auf dem Steuer oder Absetzbetrag nach Art. 1 Z 27 zu behandeln ist. -/
inductive Weg where
  /-- Die Einkommensteuer wird veranlagt; Veranlagungsjahr. -/
  | veranlagt (jahr : Nat)
  /-- Lohnsteuer durch Abzug oder Jahresausgleich; Lohnzahlungszeitraum. -/
  | lohnsteuer (zeitraum : Zeitraum)
  /-- Kinderabsetzbetrag durch gemeinsame Auszahlung mit der Familienbeihilfe; Zeitraum. -/
  | kinderabsetzbetrag (zeitraum : Zeitraum)
  deriving DecidableEq, Repr

/-- Art. 1 Z 27 (BGBl. Nr. 312/1992):
    @key art1@NOR12160654/z27/satz1
    @key art1@NOR12160654/z27/z1
    @key art1@NOR12160654/z27/z2
    @key art1@NOR12160654/z27/z3
    Dieses Bundesgesetz ist anzuwenden: bei Veranlagung erstmalig für das Kalenderjahr 1993, beim Abzug oder Jahresausgleich für
    Lohnzahlungszeiträume, die nach dem 31. Dezember 1992 enden, bei Anspruch auf Kinderabsetzbeträge im Wege der gemeinsamen
    Auszahlung mit der Familienbeihilfe für Zeiträume nach dem 31. Dezember 1992. -/
def z27_anwendung : Weg → Greifen
  | .veranlagt j => veranlagung 1993 j
  | .lohnsteuer z => endetNach ⟨1992, 12, 31⟩ z
  | .kinderabsetzbetrag z => zeitraumNach ⟨1992, 12, 31⟩ z

/-- Art. 1 Z 28 (BGBl. Nr. 312/1992):
    @key art1@NOR12160654/z28
    Abweichend von § 67 Abs. 1 beträgt der Steuersatz bei Steuerpflichtigen mit mindestens einem Kind im Sinne des § 106 für sonstige
    Bezüge im Sinne des § 67 Abs. 3 und 4 für das Kalenderjahr 1993 einheitlich 3 % und für das Kalenderjahr 1994 einheitlich 5 %.
    Ergebnis in ganzen Prozent; für alle anderen Fälle sagt Z 28 nichts (`none`). -/
def z28_steuersatz (kalenderjahr kinder : Nat) (bezugNachAbs3Oder4 : Bool) : Option Nat :=
  if bezugNachAbs3Oder4 && 1 ≤ kinder then
    (if kalenderjahr = 1993 then some 3 else if kalenderjahr = 1994 then some 5 else none)
  else none

/-- Die Fälle der Z 29 Satz 1. -/
inductive Fall106 where
  /-- Lohnzahlungszeitraum. -/
  | lohnzahlungszeitraum (zeitraum : Zeitraum)
  /-- Veranlagung für ein Kalenderjahr. -/
  | veranlagung (jahr : Nat)
  /-- Jahresausgleich für ein Kalenderjahr. -/
  | jahresausgleich (jahr : Nat)
  deriving DecidableEq, Repr

/-- Art. 1 Z 29 Satz 1 (BGBl. Nr. 312/1992):
    @key art1@NOR12160654/z29/satz1
    Für Lohnzahlungszeiträume, die nach dem 30. Juni 1992 beginnen und vor dem 1. Jänner 1993 enden, sowie für die Veranlagung und
    den Jahresausgleich für das Kalenderjahr 1992 erhält § 106 in einem Abs. 1 den Wortlaut der bis zum 30. Juni 1992 geltenden
    Fassung. `greift` heißt: Abs. 1 hat in diesem Fall den alten Wortlaut. -/
def z29_alteFassung106 : Fall106 → Greifen
  | .lohnzahlungszeitraum z =>
    if Datum.lt ⟨1992, 6, 30⟩ z.beginn && Datum.lt z.ende ⟨1993, 1, 1⟩ then .greift else .greiftNicht
  | .veranlagung j => if j = 1992 then .greift else .greiftNicht
  | .jahresausgleich j => if j = 1992 then .greift else .greiftNicht

/-- Art. 1 Z 30 Satz 1 (BGBl. Nr. 312/1992):
    @key art1@NOR12160654/z30/satz1
    Auf der Lohnsteuerkarte angebrachte Kindervermerke sowie Bescheinigungen über Kinder verlieren mit 1. Jänner 1993 ihre Wirkung.
    `greift` heißt: Der Vermerk hat an diesem Tag seine Wirkung verloren; davor sagt Z 30 nichts über die Wirkung (`greiftNicht`
    bedeutet hier nur, dass der Verlust noch nicht eingetreten ist). -/
def kindervermerk_verlust (tag : Datum) : Greifen := if Datum.le ⟨1993, 1, 1⟩ tag then .greift else .greiftNicht

/-- Die Vermerke auf der Lohnsteuerkarte, die Z 30 Satz 2 nennt, und sonstige. -/
inductive Vermerk where
  /-- Vermerk über den Alleinverdienerabsetzbetrag. -/
  | alleinverdiener
  /-- Vermerk über den Alleinerhalterabsetzbetrag. -/
  | alleinerhalter
  /-- Vermerk über den Alleinerzieherabsetzbetrag. -/
  | alleinerzieher
  /-- Ein anderer Vermerk (Z 30 Satz 2 sagt dazu nichts). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Art. 1 Z 30 Satz 2 (BGBl. Nr. 312/1992):
    @key art1@NOR12160654/z30/satz2
    Vermerke über den Alleinverdienerabsetzbetrag oder den Alleinerhalterabsetzbetrag gelten als Vermerke über den
    Alleinverdienerabsetzbetrag oder den Alleinerzieherabsetzbetrag weiter (paarweise gelesen); für andere Vermerke `none`. -/
def vermerkWeiter : Vermerk → Option Vermerk
  | .alleinverdiener => some .alleinverdiener
  | .alleinerhalter => some .alleinerzieher
  | .alleinerzieher => none
  | .sonstiger => none

/-- **Satz (Z 27, beidseitig):** Veranlagung 1992 gegen 1993; Lohnzahlungszeitraum bis 31. Dezember 1992 gegen bis 1. Jänner 1993;
    Familienbeihilfe im Dezember 1992, ab Jänner 1993 und über den Stichtag. -/
theorem z27_grenzen :
    z27_anwendung (.veranlagt 1992) = .greiftNicht ∧ z27_anwendung (.veranlagt 1993) = .greift ∧
    z27_anwendung (.lohnsteuer ⟨⟨1992, 12, 1⟩, ⟨1992, 12, 31⟩⟩) = .greiftNicht ∧
    z27_anwendung (.lohnsteuer ⟨⟨1992, 12, 2⟩, ⟨1993, 1, 1⟩⟩) = .greift ∧
    z27_anwendung (.kinderabsetzbetrag ⟨⟨1992, 12, 1⟩, ⟨1992, 12, 31⟩⟩) = .greiftNicht ∧
    z27_anwendung (.kinderabsetzbetrag ⟨⟨1993, 1, 1⟩, ⟨1993, 1, 31⟩⟩) = .greift ∧
    z27_anwendung (.kinderabsetzbetrag ⟨⟨1992, 12, 31⟩, ⟨1993, 1, 31⟩⟩) = .offen := by
  decide

/-- **Satz (Z 28, beidseitig):** 3 % für 1993, 5 % für 1994, kein Satz für 1992 und 1995, keiner ohne Kind, keiner für einen Bezug
    außerhalb von § 67 Abs. 3 und 4. -/
theorem z28_grenzen :
    z28_steuersatz 1993 1 true = some 3 ∧ z28_steuersatz 1994 1 true = some 5 ∧ z28_steuersatz 1993 3 true = some 3 ∧
    z28_steuersatz 1992 1 true = none ∧ z28_steuersatz 1995 1 true = none ∧
    z28_steuersatz 1993 0 true = none ∧ z28_steuersatz 1994 0 true = none ∧
    z28_steuersatz 1993 1 false = none ∧ z28_steuersatz 1994 2 false = none := by
  decide

/-- **Satz (Z 29, beidseitig):** Ein Zeitraum vom 1. Juli bis 31. Dezember 1992 greift; einer ab dem 30. Juni 1992 oder mit Ende am
    1. Jänner 1993 nicht; Veranlagung und Jahresausgleich nur für 1992. -/
theorem z29_grenzen :
    z29_alteFassung106 (.lohnzahlungszeitraum ⟨⟨1992, 7, 1⟩, ⟨1992, 7, 31⟩⟩) = .greift ∧
    z29_alteFassung106 (.lohnzahlungszeitraum ⟨⟨1992, 12, 1⟩, ⟨1992, 12, 31⟩⟩) = .greift ∧
    z29_alteFassung106 (.lohnzahlungszeitraum ⟨⟨1992, 6, 30⟩, ⟨1992, 7, 30⟩⟩) = .greiftNicht ∧
    z29_alteFassung106 (.lohnzahlungszeitraum ⟨⟨1992, 12, 2⟩, ⟨1993, 1, 1⟩⟩) = .greiftNicht ∧
    z29_alteFassung106 (.veranlagung 1992) = .greift ∧ z29_alteFassung106 (.veranlagung 1991) = .greiftNicht ∧
    z29_alteFassung106 (.veranlagung 1993) = .greiftNicht ∧
    z29_alteFassung106 (.jahresausgleich 1992) = .greift ∧ z29_alteFassung106 (.jahresausgleich 1993) = .greiftNicht := by
  decide

/-- **Satz (Z 30, beidseitig):** Der 31. Dezember 1992 liegt vor dem Verlust, der 1. Jänner 1993 und spätere Tage nicht; ein Vermerk
    über den Alleinerhalterabsetzbetrag gilt als Vermerk über den Alleinerzieherabsetzbetrag weiter, einer über den
    Alleinverdienerabsetzbetrag bleibt einer; für den Alleinerzieherabsetzbetrag und sonstige Vermerke sagt Satz 2 nichts. -/
theorem vermerk_grenzen :
    kindervermerk_verlust ⟨1992, 12, 31⟩ = .greiftNicht ∧ kindervermerk_verlust ⟨1993, 1, 1⟩ = .greift ∧
    kindervermerk_verlust ⟨1993, 1, 2⟩ = .greift ∧
    vermerkWeiter .alleinerhalter = some .alleinerzieher ∧ vermerkWeiter .alleinverdiener = some .alleinverdiener ∧
    vermerkWeiter .alleinerzieher = none ∧ vermerkWeiter .sonstiger = none := by
  decide

end AustrianLawLean.EStG.Uebergang1992
