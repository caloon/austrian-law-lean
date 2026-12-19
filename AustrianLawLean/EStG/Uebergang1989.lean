import AustrianLawLean.EStG.NovellenAnwendung
import AustrianLawLean.EStG.Anwendungsbeginn

/-!
# Übergangsbestimmungen aus BGBl. Nr. 660/1989 (Art. 2): erstmalige Anwendung der Novelle 1989

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): Art. 2 (`NOR12160604`). Das RIS führt unter dem EStG 1988 mehrere Artikel mit der Nummer „Art. 2“ (Novellen von 1989, 1990, 1991 und 1994); dieses Dokument ist der Art. 2 des Bundesgesetzes BGBl. Nr. 660/1989 (Kundmachung im RIS-Dokument; die Zuordnung zur Novelle stammt aus den Metadaten). Sein Schlüssel trägt deshalb die Dokumentnummer (`art2@NOR12160604/…`).

Der Artikel regelt nur, **wann** die Änderungen des Artikels I anzuwenden sind (Z 1 und Z 2 die Grundregel und die Abweichung für einzelne Ziffern, Z 2a bis Z 5 weitere Abweichungen, Z 6 Verluste). Was Artikel I inhaltlich geändert hat, steht in den Modulen zu den geänderten Paragraphen (etwa `EStG.Tarif`, `EStG.Lohnsteuer`), nicht hier. Den Rechenbaustein für die drei Anknüpfungen (Veranlagung, Lohnzahlungszeitraum, sonstiger Steuerabzug) liefert `EStG.NovellenAnwendung`. Der Anwendungsbeginn des Gesetzes selbst (§ 125 EStG 1988) hat dieselbe Dreiteilung mit denselben Stichtagen; er steht in `EStG.Anwendungsbeginn` und wird hier nicht gedoppelt, sondern mit `z1_gleich_paragraph125` gleichgesetzt.

Zitate:
* **Art. 2 EStG (BGBl. Nr. 660/1989):**
  * Art 2 Z 1 Satz 1: „Artikel I ist anzuwenden,“
  * Art 2 Z 1 Strich 1: „wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für das Kalenderjahr 1989,“
  * Art 2 Z 1 Strich 2: „wenn die Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Jahresausgleich festgesetzt wird, für Lohnzahlungszeiträume, die nach dem 31. Dezember 1988 enden,“
  * Art 2 Z 1 Strich 3: „beim Steuerabzug in sonstigen Fällen für Zeiträume nach dem 31. Dezember 1988.“
  * Art 2 Z 2 Satz 1: „Abweichend von Z 1 ist Artikel I Z 1, 3, 16, 17, 34, 35, 36 und 38 anzuwenden,“
  * Art 2 Z 2 Strich 1: „wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für das Kalenderjahr 1990,“
  * Art 2 Z 2 Strich 2: „wenn die Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Jahresausgleich festgesetzt wird, für Lohnzahlungszeiträume, die nach dem 31. Dezember 1989 enden.“
  * Art 2 Z 2a: „Abweichend von Z 1 ist Artikel I Z 9 a vorletzter Satz auf gebrauchte Lastkraftwagen anzuwenden, die nach dem 31. Dezember 1989 angeschafft oder hergestellt werden.“
  * Art 2 Z 3: „Abweichend von Z 1 ist Artikel I Z 13 und 14 auf Rentenversicherungsverträge anzuwenden, die nach dem 31. Dezember 1988 abgeschlossen worden sind.“
  * Art 2 Z 4: „Abweichend von Z 1 ist Artikel I Z 19 für Versicherungsverträge anzuwenden, die nach dem 31. Dezember 1989 abgeschlossen worden sind.“
  * Art 2 Z 5: „Abweichend von Z 1 ist Artikel I Z 49 für Zeiträume nach dem 31. Dezember 1989 anzuwenden.“
  * Art 2 Z 6 Satz 1: „§ 102 Abs. 2 Z 2 Einkommensteuergesetz 1988 in der Fassung dieses Bundesgesetzes gilt auch für Verluste (§ 18 Abs. 6), die vor dem 31. Dezember 1988 entstanden sind, soweit diese Verluste nicht bereits für die vorangegangenen Kalenderjahre zu berücksichtigen gewesen waren.“
  * Art 2 Z 6 Satz 2: „§ 102 Abs. 2 in Verbindung mit § 18 Abs. 7 gilt erstmals für Verluste, die im Jahr 1989 entstanden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt (VwGH, VfGH und Justiz): Das RIS führt Rechtsprechung zu den Übergangsbestimmungen eines Änderungsgesetzes nicht unter „EStG 1988 Art. 2“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘); eine Suche über das Änderungsgesetz (BGBl. Nr. 660/1989) wurde nicht gemacht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Z 1 Strich 3 sagt „für Zeiträume nach dem 31. Dezember 1988“, nicht, ob ein Zeitraum erfasst ist, der den Stichtag überspannt. Das Modell gibt dafür `Greifen.offen` (`EStG.NovellenAnwendung.zeitraumNach`).
* Z 2 nennt nur die Veranlagung und den Abzug beziehungsweise Jahresausgleich, nicht den Steuerabzug in sonstigen Fällen. Ob für die Ziffern der Z 2 beim sonstigen Steuerabzug Z 1 Strich 3 (Stichtag 31. Dezember 1988) oder nichts gilt, sagt der Wortlaut nicht; das Modell gibt `offen`.
* Z 6 Satz 1 sagt „vor dem 31. Dezember 1988“, nicht „vor dem 1. Jänner 1989“. Ein Verlust, der am 31. Dezember 1988 entstand, ist vom Wortlaut nicht erfasst (das Modell gibt dafür keinen Betrag, `none`).
* Z 6 Satz 2 knüpft an „Verluste, die im Jahr 1989 entstanden sind“ an; das Modell nimmt das Entstehungsjahr als Eingabe, ohne zu sagen, wann ein Verlust „entsteht“ (Wirtschaftsjahr oder Kalenderjahr).

## Befunde

* **Grundregel (Z 1; `z1_anwendung`, `z1_grenzen`):** Artikel I gilt bei Veranlagung ab 1989, beim Abzug oder Jahresausgleich für Lohnzahlungszeiträume, die nach dem 31. Dezember 1988 enden, und beim sonstigen Steuerabzug für Zeiträume nach diesem Tag. Am 31. Dezember 1988 endet der letzte Zeitraum, der noch nicht erfasst ist.
* **Spätere Ziffern (Z 2; `z2_anwendung`, `z2_spaeter_als_z1`):** Für Artikel I Z 1, 3, 16, 17, 34, 35, 36 und 38 gilt erst die Veranlagung 1990 und der Lohnzahlungszeitraum, der nach dem 31. Dezember 1989 endet; für 1989 gilt dort Z 1 nicht (`ziffer_anwendung`).
* **Weitere Abweichungen (Z 2a bis Z 5):** Lastkraftwagen (angeschafft oder hergestellt nach dem 31. Dezember 1989), Rentenversicherungsverträge (abgeschlossen nach dem 31. Dezember 1988), Versicherungsverträge (abgeschlossen nach dem 31. Dezember 1989) und Zeiträume nach dem 31. Dezember 1989 für Art. I Z 49; jede Grenze ist beidseitig bewiesen.
* **Verluste (Z 6; `verlustErstreckung`, `verlust_abs2_abs7_jahr`):** Ältere Verluste (vor dem 31. Dezember 1988 entstanden) werden einbezogen, soweit sie nicht schon früher zu berücksichtigen waren; der Betrag ist die Differenz, nie negativ.

**Annahmen:** Die Tage sind Eingaben und werden nicht auf gültige Kalendertage geprüft. Die Ziffern des Artikels I stehen nur als Nummern (`Nat`); was sie ändern, ist nicht modelliert. Zeiträume haben Beginn und Ende, der Beginn liegt nicht nach dem Ende. Beträge sind ganze Cent (der Text nennt keine Zahlen).

## Nicht modelliert

Nichts: jede Stelle des Artikels ist einer Definition zugeordnet (Verweise auf Artikel I nur als Ziffernnummern).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 2 EStG 1988 (BGBl. Nr. 660/1989: Anwendung der Novelle 1989, Lastkraftwagen, Versicherungsverträge, Verluste) | `z1_grenzen`, `z2_spaeter_als_z1`, `ziffer_grenzen`, `verlustErstreckung_grenzen`

namespace AustrianLawLean.EStG.Uebergang1989

open AustrianLawLean.Grundlagen
open AustrianLawLean.EStG.NovellenAnwendung

/-- Art. 2 Z 1 (BGBl. Nr. 660/1989):
    @key art2@NOR12160604/z1/satz1
    @key art2@NOR12160604/z1/strich1
    @key art2@NOR12160604/z1/strich2
    @key art2@NOR12160604/z1/strich3
    Artikel I ist anzuwenden: bei Veranlagung erstmalig für das Kalenderjahr 1989, beim Abzug oder Jahresausgleich für
    Lohnzahlungszeiträume, die nach dem 31. Dezember 1988 enden, beim Steuerabzug in sonstigen Fällen für Zeiträume nach dem
    31. Dezember 1988. -/
def z1_anwendung (f : Erhebung) : Greifen := dreiteilung 1989 true f

/-- Art. 2 Z 2 (BGBl. Nr. 660/1989):
    @key art2@NOR12160604/z2/satz1
    @key art2@NOR12160604/z2/strich1
    @key art2@NOR12160604/z2/strich2
    Abweichend von Z 1 ist Artikel I Z 1, 3, 16, 17, 34, 35, 36 und 38 bei Veranlagung erstmalig für das Kalenderjahr 1990 und beim
    Abzug oder Jahresausgleich für Lohnzahlungszeiträume anzuwenden, die nach dem 31. Dezember 1989 enden. Den Steuerabzug in
    sonstigen Fällen nennt Z 2 nicht (`offen`). -/
def z2_anwendung (f : Erhebung) : Greifen := dreiteilung 1990 false f

/-- Die Ziffern des Artikels I, für die Z 2 die spätere Anwendung anordnet. -/
def z2Ziffern : List Nat := [1, 3, 16, 17, 34, 35, 36, 38]

/-- Die Ziffern des Artikels I mit einer eigenen Anknüpfung in Z 3 bis Z 5 (Rentenversicherungsverträge Z 13 und 14, Versicherungsverträge Z 19, Zeiträume Z 49). -/
def sonderziffern : List Nat := [13, 14, 19, 49]

/-- Art. 2 Z 1 und Z 2 (BGBl. Nr. 660/1989), zusammen gelesen für eine Ziffer des Artikels I:
    @key art2@NOR12160604/z2/satz1
    Für die Ziffern der Z 2 gilt Z 2, für die Sonderziffern der Z 3 bis Z 5 gilt keine der beiden Grundregeln (`offen`; siehe die
    eigenen Definitionen unten), für jede andere Ziffer Z 1. -/
def ziffer_anwendung (ziffer : Nat) (f : Erhebung) : Greifen :=
  if ziffer ∈ z2Ziffern then z2_anwendung f
  else if ziffer ∈ sonderziffern then .offen
  else z1_anwendung f

/-- Art. 2 Z 2a (BGBl. Nr. 660/1989):
    @key art2@NOR12160604/z2a
    Abweichend von Z 1 ist Artikel I Z 9 a vorletzter Satz auf gebrauchte Lastkraftwagen anzuwenden, die nach dem 31. Dezember 1989
    angeschafft oder hergestellt werden. Bei einem nicht gebrauchten Lastkraftwagen sagt Z 2a nichts (`offen`). -/
def lkw_anwendung (gebraucht : Bool) (angeschafftOderHergestellt : Datum) : Greifen :=
  if gebraucht then nachTag ⟨1989, 12, 31⟩ angeschafftOderHergestellt else .offen

/-- Art. 2 Z 3 (BGBl. Nr. 660/1989):
    @key art2@NOR12160604/z3
    Abweichend von Z 1 ist Artikel I Z 13 und 14 auf Rentenversicherungsverträge anzuwenden, die nach dem 31. Dezember 1988
    abgeschlossen worden sind. -/
def rentenversicherung_anwendung (abgeschlossen : Datum) : Greifen := nachTag ⟨1988, 12, 31⟩ abgeschlossen

/-- Art. 2 Z 4 (BGBl. Nr. 660/1989):
    @key art2@NOR12160604/z4
    Abweichend von Z 1 ist Artikel I Z 19 für Versicherungsverträge anzuwenden, die nach dem 31. Dezember 1989 abgeschlossen
    worden sind. -/
def versicherung_anwendung (abgeschlossen : Datum) : Greifen := nachTag ⟨1989, 12, 31⟩ abgeschlossen

/-- Art. 2 Z 5 (BGBl. Nr. 660/1989):
    @key art2@NOR12160604/z5
    Abweichend von Z 1 ist Artikel I Z 49 für Zeiträume nach dem 31. Dezember 1989 anzuwenden. -/
def z49_anwendung (z : Zeitraum) : Greifen := zeitraumNach ⟨1989, 12, 31⟩ z

/-- Art. 2 Z 6 Satz 1 (BGBl. Nr. 660/1989):
    @key art2@NOR12160604/z6/satz1
    § 102 Abs. 2 Z 2 in der neuen Fassung gilt auch für Verluste (§ 18 Abs. 6), die vor dem 31. Dezember 1988 entstanden sind,
    soweit diese Verluste nicht bereits für die vorangegangenen Kalenderjahre zu berücksichtigen gewesen waren: Betrag in Cent,
    der danach zusätzlich einzubeziehen ist. Für einen Verlust, der nicht vor dem 31. Dezember 1988 entstand, sagt Satz 1 nichts
    (`none`). -/
def verlustErstreckung (entstanden : Datum) (verlustCent bereitsBeruecksichtigtCent : Nat) : Option Nat :=
  if Datum.lt entstanden ⟨1988, 12, 31⟩ then some (verlustCent - bereitsBeruecksichtigtCent) else none

/-- Art. 2 Z 6 Satz 2 (BGBl. Nr. 660/1989):
    @key art2@NOR12160604/z6/satz2
    § 102 Abs. 2 in Verbindung mit § 18 Abs. 7 gilt erstmals für Verluste, die im Jahr 1989 entstanden sind. -/
def verlust_abs2_abs7_jahr (entstehungsjahr : Nat) : Greifen := abJahr 1989 entstehungsjahr

/-- **Satz (Grundregel Z 1, beidseitig):** Veranlagung 1988 gegen 1989; Lohnzahlungszeitraum bis 31. Dezember 1988 gegen bis
    1. Jänner 1989; sonstiger Steuerabzug im Dezember 1988, im Jänner 1989 und über den Jahreswechsel. -/
theorem z1_grenzen :
    z1_anwendung (.veranlagt 1988) = .greiftNicht ∧ z1_anwendung (.veranlagt 1989) = .greift ∧
    z1_anwendung (.lohnsteuer ⟨⟨1988, 12, 1⟩, ⟨1988, 12, 31⟩⟩) = .greiftNicht ∧
    z1_anwendung (.lohnsteuer ⟨⟨1988, 12, 2⟩, ⟨1989, 1, 1⟩⟩) = .greift ∧
    z1_anwendung (.sonstigerAbzug ⟨⟨1988, 12, 1⟩, ⟨1988, 12, 31⟩⟩) = .greiftNicht ∧
    z1_anwendung (.sonstigerAbzug ⟨⟨1989, 1, 1⟩, ⟨1989, 12, 31⟩⟩) = .greift ∧
    z1_anwendung (.sonstigerAbzug ⟨⟨1988, 7, 1⟩, ⟨1989, 6, 30⟩⟩) = .offen := by
  decide

/-- **Satz (Gleichlauf mit § 125):** Z 1 stimmt mit dem Anwendungsbeginn des Gesetzes nach § 125 (`EStG.Anwendungsbeginn`) überein: Veranlagung
    ab 1989, Lohnzahlungszeitraum, der nach dem 31. Dezember 1988 endet, sonstiger Steuerabzug für Zeiträume nach diesem Tag (bei § 125 ohne
    den Vorbehalt des § 123, also mit der Annahme, dass § 123 nichts anderes ergibt). „Greift“ entspricht „angeordnet“, „greift nicht“ dem „hier nicht geregelt“. -/
theorem z1_gleich_paragraph125 (j : Nat) (z : Zeitraum) (zs : Zeitraum)
    (h : Datum.lt ⟨1988, 12, 31⟩ zs.beginn = true) :
    (z1_anwendung (.veranlagt j) = .greift ↔ AustrianLawLean.EStG.Anwendungsbeginn.veranlagungAnzuwenden j = .angeordnet) ∧
    (z1_anwendung (.veranlagt j) = .greiftNicht ↔ AustrianLawLean.EStG.Anwendungsbeginn.veranlagungAnzuwenden j = .hierNichtGeregelt) ∧
    (z1_anwendung (.lohnsteuer z) = .greift ↔ AustrianLawLean.EStG.Anwendungsbeginn.lohnsteuerAnzuwenden z.ende = .angeordnet) ∧
    (z1_anwendung (.lohnsteuer z) = .greiftNicht ↔ AustrianLawLean.EStG.Anwendungsbeginn.lohnsteuerAnzuwenden z.ende = .hierNichtGeregelt) ∧
    z1_anwendung (.sonstigerAbzug zs) = .greift ∧
    AustrianLawLean.EStG.Anwendungsbeginn.sonstigerAbzugAnzuwenden zs.beginn .nein = some .ja := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [z1_anwendung, dreiteilung, veranlagung, abJahr, AustrianLawLean.EStG.Anwendungsbeginn.veranlagungAnzuwenden,
      AustrianLawLean.EStG.Anwendungsbeginn.veranlagungBeginn]
    split <;> simp_all
  · simp only [z1_anwendung, dreiteilung, veranlagung, abJahr, AustrianLawLean.EStG.Anwendungsbeginn.veranlagungAnzuwenden,
      AustrianLawLean.EStG.Anwendungsbeginn.veranlagungBeginn]
    split <;> simp_all
  · simp only [z1_anwendung, dreiteilung, vorjahresende, endetNach, nachTag, AustrianLawLean.EStG.Anwendungsbeginn.lohnsteuerAnzuwenden,
      AustrianLawLean.EStG.Anwendungsbeginn.lohnBeginn]
    split <;> simp_all
  · simp only [z1_anwendung, dreiteilung, vorjahresende, endetNach, nachTag, AustrianLawLean.EStG.Anwendungsbeginn.lohnsteuerAnzuwenden,
      AustrianLawLean.EStG.Anwendungsbeginn.lohnBeginn]
    split <;> simp_all
  · simp [z1_anwendung, dreiteilung, zeitraumNach, vorjahresende, h]
  · simp [AustrianLawLean.EStG.Anwendungsbeginn.sonstigerAbzugAnzuwenden, AustrianLawLean.EStG.Anwendungsbeginn.vorbehaltParagraph123, h]
    decide

/-- **Satz (Z 2 später als Z 1, beidseitig):** Für 1989 greift Z 1, Z 2 noch nicht; für 1990 greifen beide. Ein Lohnzahlungszeitraum,
    der am 31. Dezember 1989 endet, fällt für die Ziffern der Z 2 noch nicht darunter, einer bis 1. Jänner 1990 schon. -/
theorem z2_spaeter_als_z1 :
    z1_anwendung (.veranlagt 1989) = .greift ∧ z2_anwendung (.veranlagt 1989) = .greiftNicht ∧
    z1_anwendung (.veranlagt 1990) = .greift ∧ z2_anwendung (.veranlagt 1990) = .greift ∧
    z2_anwendung (.lohnsteuer ⟨⟨1989, 12, 1⟩, ⟨1989, 12, 31⟩⟩) = .greiftNicht ∧
    z2_anwendung (.lohnsteuer ⟨⟨1989, 12, 2⟩, ⟨1990, 1, 1⟩⟩) = .greift ∧
    z2_anwendung (.sonstigerAbzug ⟨⟨1990, 1, 1⟩, ⟨1990, 12, 31⟩⟩) = .offen := by
  decide

/-- **Satz (Ziffern, beidseitig):** Ziffer 1 und Ziffer 38 (Z 2) folgen Z 2, Ziffer 2 und Ziffer 39 (nicht in der Aufzählung) folgen
    Z 1, die Sonderziffern 13, 14, 19, 49 keiner der beiden Grundregeln. Bei Veranlagung 1989 greift nur Z 1. -/
theorem ziffer_grenzen :
    ziffer_anwendung 1 (.veranlagt 1989) = .greiftNicht ∧ ziffer_anwendung 38 (.veranlagt 1989) = .greiftNicht ∧
    ziffer_anwendung 2 (.veranlagt 1989) = .greift ∧ ziffer_anwendung 39 (.veranlagt 1989) = .greift ∧
    ziffer_anwendung 37 (.veranlagt 1989) = .greift ∧ ziffer_anwendung 1 (.veranlagt 1990) = .greift ∧
    ziffer_anwendung 13 (.veranlagt 1989) = .offen ∧ ziffer_anwendung 14 (.veranlagt 1990) = .offen ∧
    ziffer_anwendung 19 (.veranlagt 1989) = .offen ∧ ziffer_anwendung 49 (.veranlagt 1990) = .offen := by
  decide

/-- **Satz (Aufzählung der Z 2 genau):** Unter den Ziffern 0 bis 59 sind bei Veranlagung 1989 genau die acht Ziffern der Aufzählung noch nicht
    erfasst, genau die vier Sonderziffern offen und alle übrigen erfasst. -/
theorem ziffern_genau :
    ((List.range 60).filter fun z => ziffer_anwendung z (.veranlagt 1989) == .greiftNicht) = [1, 3, 16, 17, 34, 35, 36, 38] ∧
    ((List.range 60).filter fun z => ziffer_anwendung z (.veranlagt 1989) == .offen) = [13, 14, 19, 49] ∧
    ((List.range 60).filter fun z => ziffer_anwendung z (.veranlagt 1989) == .greift).length = 48 := by
  decide

/-- **Satz (Aufzählung der Z 2):** Die Aufzählung hat acht Ziffern, die Sonderziffern vier; beide Listen überschneiden sich nicht. -/
theorem ziffernlisten :
    z2Ziffern.length = 8 ∧ sonderziffern.length = 4 ∧ z2Ziffern.all (fun z => !decide (z ∈ sonderziffern)) = true := by
  decide

/-- **Satz (Lastkraftwagen Z 2a, beidseitig):** Ein gebrauchter Lastkraftwagen, der am 31. Dezember 1989 angeschafft wurde, fällt
    nicht darunter, einer vom 1. Jänner 1990 schon; ein nicht gebrauchter bleibt offen (kein Schluss auf „nicht anzuwenden“). -/
theorem lkw_grenzen :
    lkw_anwendung true ⟨1989, 12, 31⟩ = .greiftNicht ∧ lkw_anwendung true ⟨1990, 1, 1⟩ = .greift ∧
    lkw_anwendung false ⟨1990, 1, 1⟩ = .offen ∧ lkw_anwendung false ⟨1989, 12, 31⟩ = .offen := by
  decide

/-- **Satz (Verträge Z 3 und Z 4, beidseitig):** Rentenversicherungsverträge ab dem 1. Jänner 1989, Versicherungsverträge ab dem
    1. Jänner 1990; ein Rentenversicherungsvertrag vom 31. Dezember 1988 und ein Versicherungsvertrag vom 31. Dezember 1989
    gehören noch nicht dazu. -/
theorem vertraege_grenzen :
    rentenversicherung_anwendung ⟨1988, 12, 31⟩ = .greiftNicht ∧ rentenversicherung_anwendung ⟨1989, 1, 1⟩ = .greift ∧
    versicherung_anwendung ⟨1989, 12, 31⟩ = .greiftNicht ∧ versicherung_anwendung ⟨1990, 1, 1⟩ = .greift ∧
    versicherung_anwendung ⟨1989, 1, 1⟩ = .greiftNicht := by
  decide

/-- **Satz (Z 49, drei Fälle):** Ein Zeitraum ab dem 1. Jänner 1990 greift, einer bis 31. Dezember 1989 nicht, einer über die Grenze
    ist offen. -/
theorem z49_grenzen :
    z49_anwendung ⟨⟨1990, 1, 1⟩, ⟨1990, 3, 31⟩⟩ = .greift ∧ z49_anwendung ⟨⟨1989, 10, 1⟩, ⟨1989, 12, 31⟩⟩ = .greiftNicht ∧
    z49_anwendung ⟨⟨1989, 12, 31⟩, ⟨1990, 1, 1⟩⟩ = .offen := by
  decide

/-- **Satz (Verlusterstreckung Z 6 Satz 1, beidseitig und Betrag):** Ein Verlust vom 30. Dezember 1988 wird einbezogen (Betrag nach
    Abzug des schon Berücksichtigten), einer vom 31. Dezember 1988 nicht (der Wortlaut sagt „vor dem 31. Dezember 1988“); bereits
    berücksichtigt in voller Höhe ergibt 0, nie einen negativen Betrag. -/
theorem verlustErstreckung_grenzen :
    verlustErstreckung ⟨1988, 12, 30⟩ 10000 2500 = some 7500 ∧ verlustErstreckung ⟨1988, 12, 31⟩ 10000 2500 = none ∧
    verlustErstreckung ⟨1988, 12, 30⟩ 10000 10000 = some 0 ∧ verlustErstreckung ⟨1988, 12, 30⟩ 10000 12000 = some 0 ∧
    verlustErstreckung ⟨1987, 1, 1⟩ 10000 0 = some 10000 := by
  decide

/-- **Satz (Z 6 Satz 2, beidseitig):** Verluste des Jahres 1988 fallen nicht darunter, die des Jahres 1989 und späterer Jahre
    schon. -/
theorem verlust_abs2_abs7_jahr_grenze :
    verlust_abs2_abs7_jahr 1988 = .greiftNicht ∧ verlust_abs2_abs7_jahr 1989 = .greift ∧
    verlust_abs2_abs7_jahr 1990 = .greift := by
  decide

end AustrianLawLean.EStG.Uebergang1989
