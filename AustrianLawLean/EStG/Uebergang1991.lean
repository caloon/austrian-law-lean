import AustrianLawLean.EStG.Uebergang1990

/-!
# Übergangsbestimmungen der Novellen von 1991 (BGBl. Nr. 28/1991, Nr. 412/1991, Nr. 695/1991 und Nr. 699/1991)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): Art. 2 (`NOR12160625`) aus BGBl. Nr. 28/1991, Art. 2 (`NOR12160634`) aus BGBl. Nr. 412/1991, Art. 1 (`NOR12160648`) aus BGBl. Nr. 695/1991 und Art. 6 (`NOR12160649`) aus BGBl. Nr. 699/1991 (Umgründungssteuergesetz). Die Nummern „Art. 1“, „Art. 2“ und „Art. 6“ kommen beim EStG 1988 im RIS mehrfach vor; Dokumentnummer und Kundmachung wurden gegeneinander geprüft, die Zuordnung zur Novelle stammt aus den Metadaten. Die Schlüssel tragen die Dokumentnummer (`art2@NOR12160625/…`).

Diese Artikel regeln nur, **wann** die Änderungen der Novellen anzuwenden sind. Was geändert wurde, steht in den Modulen zu den geänderten Paragraphen (soweit modelliert in der geltenden, nicht in der damaligen Fassung: etwa `EStG.Werbungskosten` für § 16, `EStG.Absetzbetraege` für § 33, `EStG.Veranlagung` für § 42, `EStG.Sonderzahlungen` und `EStG.SonstigeBezuegeSteuersaetze` für § 67). Den Baustein für die Anknüpfungen liefert `EStG.NovellenAnwendung`; die Novellen von 1989 und 1990 stehen in `EStG.Uebergang1989` und `EStG.Uebergang1990`.

Zitate:
* **BGBl. Nr. 28/1991:**
* **Art. 2 EStG (BGBl. Nr. 28/1991):**
  * Art 2 Satz 1: „Artikel I ist anzuwenden,“
  * Art 2 Z 1: „wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für das Kalenderjahr 1991,“
  * Art 2 Z 2: „wenn die Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Jahresausgleich festgesetzt wird, für Lohnzahlungszeiträume die nach dem 31. Dezember 1990 enden.“
* **BGBl. Nr. 412/1991:**
* **Art. 2 EStG (BGBl. Nr. 412/1991):**
  * Art 2 Satz 1: „Artikel I ist anzuwenden,“
  * Art 2 Z 1: „wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für das Kalenderjahr 1991,“
  * Art 2 Z 2: „wenn die Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Jahresausgleich festgesetzt wird, für Lohnzahlungszeiträume, die nach dem 31. Dezember 1990 enden.“
* **BGBl. Nr. 695/1991:**
* **Art. 1 EStG (BGBl. Nr. 695/1991):**
  * Art 1 Satz 1: „Das Einkommensteuergesetz 1988, BGBl. Nr. 400, zuletzt geändert durch BGBl. Nr. 412/1991, wird wie folgt geändert:“
  * Art 1 Z 7 Satz 1: „Z 1 bis 5 ist anzuwenden,“
  * Art 1 Z 7 Z 1: „wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für das Kalenderjahr 1992,“
  * Art 1 Z 7 Z 2: „wenn die Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Jahresausgleich festgesetzt wird, für Lohnzahlungszeiträume, die nach dem 31. Dezember 1991 enden.“
  * Art 1 Z 7 Schlussteil: „Z 6 ist für Zeiträume nach dem 31. Dezember 1991 anzuwenden.“
* **BGBl. Nr. 699/1991:**
* **Art. 6 EStG (BGBl. Nr. 699/1991):**
  * Art 6 Z 2: „Der 2. Teil dieses Bundesgesetzes ist, wenn die Steuern veranlagt werden, erstmalig bei der Veranlagung für das Kalenderjahr 1992 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt (VwGH, VfGH und Justiz): Das RIS führt Rechtsprechung zu den Übergangsbestimmungen eines Änderungsgesetzes nicht unter der Normbezeichnung der Artikel dieses Moduls (eine solche Abfrage ergibt 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘); eine Suche über die Änderungsgesetze wurde nicht gemacht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* BGBl. Nr. 28/1991 und Nr. 412/1991 nennen den Steuerabzug in sonstigen Fällen nicht; das Modell gibt dafür `Greifen.offen`.
* BGBl. Nr. 695/1991 Art. 1 Z 7 sagt zu Z 6 „für Zeiträume nach dem 31. Dezember 1991“, ohne Veranlagung oder Abzug zu unterscheiden. Das Modell liest für die Veranlagung das Kalenderjahr als Zeitraum (Annahme) und gibt für einen Zeitraum, der den Stichtag überspannt, `offen`.
* BGBl. Nr. 699/1991 Art. 6 Z 2 nennt nur die Veranlagung („wenn die Steuern veranlagt werden“); für den Steuerabzug sagt die Bestimmung nichts (`offen`).

## Befunde

* **Zwei Novellen, dieselbe Anknüpfung (`bgbl28_gleich_bgbl412`):** BGBl. Nr. 28/1991 und Nr. 412/1991 ordnen beide an, dass Artikel I bei Veranlagung ab 1991 und für Lohnzahlungszeiträume, die nach dem 31. Dezember 1990 enden, anzuwenden ist.
* **Novelle 695/1991 (`bgbl695_ziffer`, `bgbl695_grenzen`):** Z 1 bis 5 (geändert werden §§ 16, 33, 42 zweimal und 67) gelten bei Veranlagung ab 1992 und für Lohnzahlungszeiträume, die nach dem 31. Dezember 1991 enden; Z 6 (§ 108) gilt für Zeiträume nach diesem Tag.
* **Umgründungssteuergesetz (`bgbl699_teil2`, `bgbl699_grenzen`):** Der 2. Teil des Bundesgesetzes gilt bei Veranlagung erstmalig für 1992.

**Annahmen:** Die Tage sind Eingaben und werden nicht auf gültige Kalendertage geprüft. Der Veranlagungszeitraum ist das Kalenderjahr.

## Nicht modelliert

* @nicht-modelliert art6@NOR12160649/z1: Anmerkung „Zum Umgründungssteuergesetz“ (Verweis auf ein anderes Gesetz); keine Rechtsfolge im EStG 1988.
* @nicht-modelliert art1@NOR12160648/t1/satz1: Änderungsanordnung (Eingangsformel: welche Fassung des EStG 1988 geändert wird); ohne Voraussetzung oder Rechtsfolge, der Inhalt der Änderungen steht in den geänderten Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 2 (BGBl. Nr. 28/1991 und Nr. 412/1991), Art. 1 (BGBl. Nr. 695/1991), Art. 6 (BGBl. Nr. 699/1991, Umgründungssteuergesetz) EStG 1988 | `bgbl28_412_grenzen`, `bgbl28_gleich_bgbl412`, `bgbl695_ziffer_grenzen`, `bgbl699_grenzen`

namespace AustrianLawLean.EStG.Uebergang1991

open AustrianLawLean.Grundlagen
open AustrianLawLean.EStG.NovellenAnwendung

/-! ## BGBl. Nr. 28/1991 Art. 2 -/

/-- Art. 2 (BGBl. Nr. 28/1991):
    @key art2@NOR12160625/t1/satz1
    @key art2@NOR12160625/z1
    @key art2@NOR12160625/z2
    Artikel I ist anzuwenden: bei Veranlagung erstmalig für das Kalenderjahr 1991, beim Abzug oder Jahresausgleich für
    Lohnzahlungszeiträume, die nach dem 31. Dezember 1990 enden. Den sonstigen Steuerabzug nennt der Artikel nicht (`offen`). -/
def bgbl28_anwendung (f : Erhebung) : Greifen := dreiteilung 1991 false f

/-! ## BGBl. Nr. 412/1991 Art. 2 -/

/-- Art. 2 (BGBl. Nr. 412/1991):
    @key art2@NOR12160634/t1/satz1
    @key art2@NOR12160634/z1
    @key art2@NOR12160634/z2
    Artikel I ist anzuwenden: bei Veranlagung erstmalig für das Kalenderjahr 1991, beim Abzug oder Jahresausgleich für
    Lohnzahlungszeiträume, die nach dem 31. Dezember 1990 enden. Den sonstigen Steuerabzug nennt der Artikel nicht (`offen`). -/
def bgbl412_anwendung (f : Erhebung) : Greifen := dreiteilung 1991 false f

/-- **Satz (beidseitig):** Veranlagung 1990 gegen 1991; Lohnzahlungszeitraum bis 31. Dezember 1990 gegen bis 1. Jänner 1991; sonstiger
    Steuerabzug offen. Gilt für beide Novellen. -/
theorem bgbl28_412_grenzen :
    (bgbl28_anwendung (.veranlagt 1990) = .greiftNicht ∧ bgbl28_anwendung (.veranlagt 1991) = .greift ∧
     bgbl28_anwendung (.lohnsteuer ⟨⟨1990, 12, 1⟩, ⟨1990, 12, 31⟩⟩) = .greiftNicht ∧
     bgbl28_anwendung (.lohnsteuer ⟨⟨1990, 12, 2⟩, ⟨1991, 1, 1⟩⟩) = .greift ∧
     bgbl28_anwendung (.sonstigerAbzug ⟨⟨1991, 1, 1⟩, ⟨1991, 1, 31⟩⟩) = .offen) ∧
    (bgbl412_anwendung (.veranlagt 1990) = .greiftNicht ∧ bgbl412_anwendung (.veranlagt 1991) = .greift ∧
     bgbl412_anwendung (.lohnsteuer ⟨⟨1990, 12, 1⟩, ⟨1990, 12, 31⟩⟩) = .greiftNicht ∧
     bgbl412_anwendung (.lohnsteuer ⟨⟨1990, 12, 2⟩, ⟨1991, 1, 1⟩⟩) = .greift ∧
     bgbl412_anwendung (.sonstigerAbzug ⟨⟨1991, 1, 1⟩, ⟨1991, 1, 31⟩⟩) = .offen) := by
  decide

/-- **Satz (gleiche Anknüpfung):** Die beiden Novellen von 1991 ordnen für jeden Erhebungsfall dasselbe an. -/
theorem bgbl28_gleich_bgbl412 (f : Erhebung) : bgbl28_anwendung f = bgbl412_anwendung f := by
  rfl

/-! ## BGBl. Nr. 695/1991 Art. 1 -/

/-- Art. 1 Z 1 bis Z 6 (BGBl. Nr. 695/1991), Anmerkungen des RIS „Betrifft Änderung des § …“: der Paragraph, den die Ziffer ändert
    (Z 1: § 16, Z 2: § 33, Z 3 und Z 4: § 42, Z 5: § 67, Z 6: § 108); für andere Ziffern `none`.
    @key art1@NOR12160648/z1
    @key art1@NOR12160648/z2
    @key art1@NOR12160648/z3
    @key art1@NOR12160648/z4
    @key art1@NOR12160648/z5
    @key art1@NOR12160648/z6 -/
def geaenderterParagraph (ziffer : Nat) : Option Nat :=
  match ziffer with
  | 1 => some 16
  | 2 => some 33
  | 3 => some 42
  | 4 => some 42
  | 5 => some 67
  | 6 => some 108
  | _ => none

/-- Art. 1 Z 7 Satz 1, Z 1 und Z 2 (BGBl. Nr. 695/1991):
    @key art1@NOR12160648/z7/satz1
    @key art1@NOR12160648/z7/z1
    @key art1@NOR12160648/z7/z2
    Z 1 bis 5 sind anzuwenden: bei Veranlagung erstmalig für das Kalenderjahr 1992, beim Abzug oder Jahresausgleich für
    Lohnzahlungszeiträume, die nach dem 31. Dezember 1991 enden. Den sonstigen Steuerabzug nennt die Bestimmung nicht (`offen`). -/
def bgbl695_z1bis5 (f : Erhebung) : Greifen := dreiteilung 1992 false f

/-- Art. 1 Z 7 Schlussteil (BGBl. Nr. 695/1991):
    @key art1@NOR12160648/z7/s1
    Z 6 ist für Zeiträume nach dem 31. Dezember 1991 anzuwenden. -/
def bgbl695_z6 (z : Zeitraum) : Greifen := zeitraumNach ⟨1991, 12, 31⟩ z

/-- Art. 1 Z 7 (BGBl. Nr. 695/1991), für eine Ziffer gelesen: Z 1 bis 5 nach `bgbl695_z1bis5`, Z 6 nach `bgbl695_z6` (bei Veranlagung
    mit dem Kalenderjahr als Zeitraum), jede andere Ziffer regelt Z 7 nicht (`offen`).
    @key art1@NOR12160648/z7/s1 -/
def bgbl695_ziffer (ziffer : Nat) (f : Erhebung) : Greifen :=
  if 1 ≤ ziffer ∧ ziffer ≤ 5 then bgbl695_z1bis5 f
  else if ziffer = 6 then
    (match f with
     | .veranlagt j => bgbl695_z6 (kalenderjahr j)
     | .lohnsteuer z => bgbl695_z6 z
     | .sonstigerAbzug z => bgbl695_z6 z)
  else .offen

/-- **Satz (Z 1 bis 5, beidseitig):** Veranlagung 1991 gegen 1992; Lohnzahlungszeitraum bis 31. Dezember 1991 gegen bis 1. Jänner 1992;
    sonstiger Steuerabzug offen. -/
theorem bgbl695_grenzen :
    bgbl695_z1bis5 (.veranlagt 1991) = .greiftNicht ∧ bgbl695_z1bis5 (.veranlagt 1992) = .greift ∧
    bgbl695_z1bis5 (.lohnsteuer ⟨⟨1991, 12, 1⟩, ⟨1991, 12, 31⟩⟩) = .greiftNicht ∧
    bgbl695_z1bis5 (.lohnsteuer ⟨⟨1991, 12, 2⟩, ⟨1992, 1, 1⟩⟩) = .greift ∧
    bgbl695_z1bis5 (.sonstigerAbzug ⟨⟨1992, 1, 1⟩, ⟨1992, 1, 31⟩⟩) = .offen := by
  decide

/-- **Satz (Z 6, drei Fälle):** Ein Zeitraum ab 1. Jänner 1992 greift, einer bis 31. Dezember 1991 nicht, einer über den Stichtag
    hinweg ist offen. -/
theorem bgbl695_z6_grenzen :
    bgbl695_z6 ⟨⟨1992, 1, 1⟩, ⟨1992, 6, 30⟩⟩ = .greift ∧ bgbl695_z6 ⟨⟨1991, 7, 1⟩, ⟨1991, 12, 31⟩⟩ = .greiftNicht ∧
    bgbl695_z6 ⟨⟨1991, 12, 31⟩, ⟨1992, 1, 1⟩⟩ = .offen := by
  decide

/-- **Satz (Ziffern):** Z 5 folgt der Grundregel (Veranlagung 1991 greift nicht), Z 6 gilt für das Kalenderjahr 1992 und nicht für 1991
    (die Veranlagung als Zeitraum), Z 7 und weitere Ziffern bleiben offen; die Ziffern 1 bis 6 ändern §§ 16, 33, 42, 42, 67 und 108. -/
theorem bgbl695_ziffer_grenzen :
    bgbl695_ziffer 1 (.veranlagt 1991) = .greiftNicht ∧ bgbl695_ziffer 5 (.veranlagt 1991) = .greiftNicht ∧
    bgbl695_ziffer 5 (.veranlagt 1992) = .greift ∧ bgbl695_ziffer 6 (.veranlagt 1991) = .greiftNicht ∧
    bgbl695_ziffer 6 (.veranlagt 1992) = .greift ∧ bgbl695_ziffer 0 (.veranlagt 1992) = .offen ∧
    bgbl695_ziffer 7 (.veranlagt 1992) = .offen ∧
    bgbl695_ziffer 6 (.lohnsteuer ⟨⟨1991, 12, 31⟩, ⟨1992, 1, 1⟩⟩) = .offen ∧
    (List.range 8).map geaenderterParagraph =
      [none, some 16, some 33, some 42, some 42, some 67, some 108, none] := by
  decide

/-! ## BGBl. Nr. 699/1991 Art. 6 (Umgründungssteuergesetz) -/

/-- Art. 6 Z 2 (BGBl. Nr. 699/1991):
    @key art6@NOR12160649/z2
    Der 2. Teil dieses Bundesgesetzes ist, wenn die Steuern veranlagt werden, erstmalig bei der Veranlagung für das Kalenderjahr 1992
    anzuwenden. Für den Steuerabzug sagt die Bestimmung nichts (`offen`). -/
def bgbl699_teil2 (f : Erhebung) : Greifen :=
  match f with
  | .veranlagt j => veranlagung 1992 j
  | .lohnsteuer _ => .offen
  | .sonstigerAbzug _ => .offen

/-- **Satz (beidseitig):** Veranlagung 1991 gegen 1992; ein Lohnzahlungszeitraum oder sonstiger Steuerabzug bleibt offen. -/
theorem bgbl699_grenzen :
    bgbl699_teil2 (.veranlagt 1991) = .greiftNicht ∧ bgbl699_teil2 (.veranlagt 1992) = .greift ∧
    bgbl699_teil2 (.veranlagt 1993) = .greift ∧
    bgbl699_teil2 (.lohnsteuer ⟨⟨1992, 1, 1⟩, ⟨1992, 1, 31⟩⟩) = .offen ∧
    bgbl699_teil2 (.sonstigerAbzug ⟨⟨1992, 1, 1⟩, ⟨1992, 1, 31⟩⟩) = .offen := by
  decide

end AustrianLawLean.EStG.Uebergang1991
