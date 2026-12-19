import AustrianLawLean.EStG.Uebergang1989

/-!
# Übergangsbestimmungen aus BGBl. Nr. 281/1990 (Art. 2): Anwendung, Pensionskassen, Vorauszahlungen

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): Art. 2 (`NOR12160616`). Das RIS führt unter dem EStG 1988 mehrere Artikel „Art. 2“; dieses Dokument ist der Art. 2 des Bundesgesetzes BGBl. Nr. 281/1990 (Zuordnung aus den Metadaten). Der Schlüssel trägt die Dokumentnummer (`art2@NOR12160616/…`).

Der Artikel regelt nur, **wann** die Änderungen des Artikels I anzuwenden sind: Z 1 die Grundregel, Z 2 Beiträge an Pensionskassen, Z 3 Vorauszahlungen. Was Artikel I inhaltlich geändert hat, steht in den Modulen zu den geänderten Paragraphen, nicht hier. Den Baustein für die Anknüpfungen liefert `EStG.NovellenAnwendung`. Die Anwendungsregeln der Novelle von 1989 stehen in `EStG.Uebergang1989`.

Zitate:
* **Art. 2 EStG (BGBl. Nr. 281/1990):**
  * Art 2 Z 1 Satz 1: „Artikel I ist anzuwenden,“
  * Art 2 Z 1 Strich 1: „wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für das Kalenderjahr 1989,“
  * Art 2 Z 1 Strich 2: „wenn die Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Jahresausgleich festgesetzt wird, für Lohnzahlungszeiträume, die nach dem 31. Dezember 1988 enden.“
  * Art 2 Z 2: „Abweichend von Z 1 ist Artikel I Z 2, 4, 5 und 7 auf Beiträge an Pensionskassen, die nach dem 31. Dezember 1988 und vor dem Inkrafttreten des Pensionskassengesetzes gegründet worden sind, erst nach dem Erlöschen der Konzession im Sinne des § 49 Abs. 1 Z 1 und 2 des Pensionskassengesetzes anzuwenden.“
  * Art 2 Z 3: „Abweichend von Z 1 ist Artikel I Z 5a erstmalig auf Vorauszahlungen für das Kalenderjahr 1991 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt (VwGH, VfGH und Justiz): Das RIS führt Rechtsprechung zu den Übergangsbestimmungen eines Änderungsgesetzes nicht unter „EStG 1988 Art. 2“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘); eine Suche über das Änderungsgesetz (BGBl. Nr. 281/1990) wurde nicht gemacht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Z 1 nennt den Steuerabzug in sonstigen Fällen nicht (anders als Z 1 des Artikels 2 von BGBl. Nr. 660/1989); das Modell gibt dafür `Greifen.offen`.
* Z 2 knüpft an den Zeitpunkt „Erlöschen der Konzession im Sinne des § 49 Abs. 1 Z 1 und 2 des Pensionskassengesetzes“ an. Wann die Konzession nach diesen Bestimmungen erlischt, ist Inhalt des Pensionskassengesetzes und nicht modelliert; das Modell nimmt als Eingabe, ob der Beitrag nach dem Erlöschen liegt.
* Z 2 nennt „vor dem Inkrafttreten des Pensionskassengesetzes“, ohne das Datum zu nennen; das Modell nimmt den Tag als Eingabe (nicht aus dem Text von Z 2 hergeleitet).

## Befunde

* **Grundregel (Z 1; `z1_anwendung`, `z1_grenzen`):** Artikel I gilt bei Veranlagung ab 1989 und beim Abzug oder Jahresausgleich für Lohnzahlungszeiträume, die nach dem 31. Dezember 1988 enden. Das ist dieselbe Anknüpfung wie in der Novelle 1989 (`z1_gleich_1989`).
* **Pensionskassenbeiträge (Z 2; `pensionskasse_anwendung`, `pensionskasse_grenzen`):** Für Beiträge an Pensionskassen, die nach dem 31. Dezember 1988 und vor dem Inkrafttreten des Pensionskassengesetzes gegründet wurden, gilt die Änderung erst nach dem Erlöschen der Konzession; der Gründungstag 31. Dezember 1988 liegt noch außerhalb.
* **Vorauszahlungen (Z 3; `vorauszahlung_5a`):** Artikel I Z 5a gilt erstmalig für Vorauszahlungen für das Kalenderjahr 1991.

**Annahmen:** Die Tage sind Eingaben und werden nicht auf gültige Kalendertage geprüft. Ob die Konzession erloschen ist, ist eine Tatsache der Eingabe.

## Nicht modelliert

Nichts: jede Stelle des Artikels ist einer Definition zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 2 EStG 1988 (BGBl. Nr. 281/1990: Anwendung, Pensionskassenbeiträge, Vorauszahlungen) | `z1_grenzen`, `pensionskasse_grenzen`, `vorauszahlung_5a_grenzen`

namespace AustrianLawLean.EStG.Uebergang1990

open AustrianLawLean.Grundlagen
open AustrianLawLean.EStG.NovellenAnwendung

/-- Art. 2 Z 1 (BGBl. Nr. 281/1990):
    @key art2@NOR12160616/z1/satz1
    @key art2@NOR12160616/z1/strich1
    @key art2@NOR12160616/z1/strich2
    Artikel I ist anzuwenden: bei Veranlagung erstmalig für das Kalenderjahr 1989, beim Abzug oder Jahresausgleich für
    Lohnzahlungszeiträume, die nach dem 31. Dezember 1988 enden. Den Steuerabzug in sonstigen Fällen nennt Z 1 nicht (`offen`). -/
def z1_anwendung (f : Erhebung) : Greifen := dreiteilung 1989 false f

/-- Art. 2 Z 2 (BGBl. Nr. 281/1990):
    @key art2@NOR12160616/z2
    Abweichend von Z 1 ist Artikel I Z 2, 4, 5 und 7 auf Beiträge an Pensionskassen, die nach dem 31. Dezember 1988 und vor dem
    Inkrafttreten des Pensionskassengesetzes gegründet worden sind, erst nach dem Erlöschen der Konzession (§ 49 Abs. 1 Z 1 und 2
    PKG) anzuwenden. `inkraftPKG` ist der Tag des Inkrafttretens des Pensionskassengesetzes (Eingabe). Für eine Pensionskasse,
    die an oder vor dem 31. Dezember 1988 oder am oder nach dem Inkrafttretenstag gegründet wurde, sagt Z 2 nichts (`offen`). -/
def pensionskasse_anwendung (gegruendet inkraftPKG : Datum) (beitragNachErloeschenDerKonzession : Bool) : Greifen :=
  if Datum.lt ⟨1988, 12, 31⟩ gegruendet && Datum.lt gegruendet inkraftPKG then
    (if beitragNachErloeschenDerKonzession then .greift else .greiftNicht)
  else .offen

/-- Art. 2 Z 3 (BGBl. Nr. 281/1990):
    @key art2@NOR12160616/z3
    Abweichend von Z 1 ist Artikel I Z 5a erstmalig auf Vorauszahlungen für das Kalenderjahr 1991 anzuwenden. -/
def vorauszahlung_5a (vorauszahlungsjahr : Nat) : Greifen := abJahr 1991 vorauszahlungsjahr

/-- **Satz (Grundregel Z 1, beidseitig):** Veranlagung 1988 gegen 1989; Lohnzahlungszeitraum bis 31. Dezember 1988 gegen bis
    1. Jänner 1989; sonstiger Steuerabzug bleibt offen. -/
theorem z1_grenzen :
    z1_anwendung (.veranlagt 1988) = .greiftNicht ∧ z1_anwendung (.veranlagt 1989) = .greift ∧
    z1_anwendung (.lohnsteuer ⟨⟨1988, 12, 1⟩, ⟨1988, 12, 31⟩⟩) = .greiftNicht ∧
    z1_anwendung (.lohnsteuer ⟨⟨1988, 12, 2⟩, ⟨1989, 1, 1⟩⟩) = .greift ∧
    z1_anwendung (.sonstigerAbzug ⟨⟨1989, 1, 1⟩, ⟨1989, 1, 31⟩⟩) = .offen := by
  decide

/-- **Satz (gleiche Anknüpfung wie 1989):** Für Veranlagung und Lohnzahlungszeitraum stimmt Z 1 mit Z 1 der Novelle von 1989 überein;
    der Unterschied liegt allein im sonstigen Steuerabzug, den die Novelle von 1990 nicht nennt. -/
theorem z1_gleich_1989 (j : Nat) (z : Zeitraum) :
    z1_anwendung (.veranlagt j) = AustrianLawLean.EStG.Uebergang1989.z1_anwendung (.veranlagt j) ∧
    z1_anwendung (.lohnsteuer z) = AustrianLawLean.EStG.Uebergang1989.z1_anwendung (.lohnsteuer z) := by
  exact ⟨rfl, rfl⟩

/-- **Satz (Pensionskassen, beidseitig):** Gründung am 1. Jänner 1989 vor dem Inkrafttreten: vor dem Erlöschen der Konzession greift es
    nicht, nach dem Erlöschen schon. Gründung am 31. Dezember 1988 oder am Inkrafttretenstag selbst: offen. -/
theorem pensionskasse_grenzen :
    pensionskasse_anwendung ⟨1989, 1, 1⟩ ⟨1990, 1, 1⟩ false = .greiftNicht ∧
    pensionskasse_anwendung ⟨1989, 1, 1⟩ ⟨1990, 1, 1⟩ true = .greift ∧
    pensionskasse_anwendung ⟨1988, 12, 31⟩ ⟨1990, 1, 1⟩ true = .offen ∧
    pensionskasse_anwendung ⟨1988, 12, 31⟩ ⟨1990, 1, 1⟩ false = .offen ∧
    pensionskasse_anwendung ⟨1989, 12, 31⟩ ⟨1990, 1, 1⟩ false = .greiftNicht ∧
    pensionskasse_anwendung ⟨1990, 1, 1⟩ ⟨1990, 1, 1⟩ true = .offen ∧
    pensionskasse_anwendung ⟨1990, 1, 1⟩ ⟨1990, 1, 1⟩ false = .offen := by
  decide

/-- **Satz (Vorauszahlungen Z 5a, beidseitig):** Vorauszahlungen für 1990 fallen nicht darunter, die für 1991 und spätere Jahre schon. -/
theorem vorauszahlung_5a_grenzen :
    vorauszahlung_5a 1990 = .greiftNicht ∧ vorauszahlung_5a 1991 = .greift ∧ vorauszahlung_5a 1992 = .greift := by
  decide

end AustrianLawLean.EStG.Uebergang1990
