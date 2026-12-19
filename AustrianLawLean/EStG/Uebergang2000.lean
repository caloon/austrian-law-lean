import AustrianLawLean.EStG.NovellenAnwendung

/-!
# Übergangsbestimmung aus BGBl. I Nr. 29/2000 (Art. 1 Z 3): erstmalige Anwendung des § 37 Abs. 9

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): Art. 1 (`NOR40007908`) aus BGBl. I Nr. 29/2000. Die Nummer „Art. 1“ kommt beim EStG 1988 im RIS mehrfach vor; die Zuordnung zur Novelle stammt aus den Metadaten und der Eingangsformel. Der Schlüssel trägt die Dokumentnummer (`art1@NOR40007908/…`).

Der Artikel ändert in Z 1 und Z 2 (im RIS nur als Anmerkungen „Änderung des § 37“ und „Änderung des § 103“) das EStG 1988 und ordnet in Z 3 an, dass § 37 Abs. 9 erstmals für Einkünfte des Kalenderjahres 2000 anzuwenden ist. Was § 37 Abs. 9 und § 103 inhaltlich regeln, steht nicht in diesem Dokument; den Baustein für die Anknüpfung liefert `EStG.NovellenAnwendung`.

Zitate:
* **Art. 1 EStG (BGBl. I Nr. 29/2000):**
  * Art 1 Satz 1: „Das Einkommensteuergesetz 1988, BGBl. Nr. 400/1988, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 106/1999, wird wie folgt geändert:“
  * Art 1 Z 3: „§ 37 Abs. 9 ist erstmals für Einkünfte anzuwenden, die dem Kalenderjahr 2000 zuzurechnen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt (VwGH, VfGH und Justiz): Das RIS führt Rechtsprechung zu den Übergangsbestimmungen eines Änderungsgesetzes nicht unter der Normbezeichnung dieses Artikels (eine solche Abfrage ergibt 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘); eine Suche über das Änderungsgesetz (BGBl. I Nr. 29/2000) wurde nicht gemacht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Z 3 knüpft an „Einkünfte …, die dem Kalenderjahr 2000 zuzurechnen sind“ an, nicht an die Veranlagung oder an einen Zahlungszeitpunkt. Das Modell nimmt das Jahr, dem die Einkünfte zuzurechnen sind, als Eingabe; wie die Zurechnung im Einzelfall geschieht, ist nicht modelliert.
* Z 3 sagt „erstmals“; für Einkünfte früherer Jahre sagt die Bestimmung nicht, welche Fassung des § 37 Abs. 9 gilt (das Modell gibt `greiftNicht`, nicht eine Fassung).

## Befunde

* **Erstmalige Anwendung (`bgbl2000_z3`, `bgbl2000_z3_grenzen`):** § 37 Abs. 9 in der Fassung der Novelle gilt für Einkünfte, die dem Kalenderjahr 2000 oder einem späteren Jahr zuzurechnen sind, nicht für die des Jahres 1999.
* **Geänderte Paragraphen (`geaenderterParagraph`):** Die Anmerkungen des RIS nennen als geänderte Paragraphen § 37 (Z 1) und § 103 (Z 2).

**Annahmen:** Das Jahr ist Eingabe (kein Datum, keine Prüfung auf gültige Kalendertage).

## Nicht modelliert

* @nicht-modelliert art1@NOR40007908/t1/satz1: Änderungsanordnung (Eingangsformel, welche Fassung des EStG 1988 geändert wird); ohne eigene Voraussetzung oder Rechtsfolge, der Inhalt der Änderungen steht in den geänderten Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 1 Z 3 EStG 1988 (BGBl. I Nr. 29/2000: erstmalige Anwendung des § 37 Abs. 9) | `bgbl2000_z3_grenzen`, `geaenderterParagraph_werte`

namespace AustrianLawLean.EStG.Uebergang2000

open AustrianLawLean.Grundlagen
open AustrianLawLean.EStG.NovellenAnwendung

/-- Art. 1 Z 1 und Z 2 (BGBl. I Nr. 29/2000), Anmerkungen des RIS „Änderung des § …“: der Paragraph, den die Ziffer ändert (Z 1: § 37,
    Z 2: § 103); für andere Ziffern `none`.
    @key art1@NOR40007908/z1
    @key art1@NOR40007908/z2 -/
def geaenderterParagraph (ziffer : Nat) : Option Nat :=
  match ziffer with
  | 1 => some 37
  | 2 => some 103
  | _ => none

/-- Art. 1 Z 3 (BGBl. I Nr. 29/2000):
    @key art1@NOR40007908/z3
    § 37 Abs. 9 ist erstmals für Einkünfte anzuwenden, die dem Kalenderjahr 2000 zuzurechnen sind. -/
def bgbl2000_z3 (zurechnungsjahr : Nat) : Greifen := abJahr 2000 zurechnungsjahr

/-- **Satz (Z 3, beidseitig):** Einkünfte des Jahres 1999 fallen nicht darunter, die des Jahres 2000 und späterer Jahre schon. -/
theorem bgbl2000_z3_grenzen :
    bgbl2000_z3 1999 = .greiftNicht ∧ bgbl2000_z3 2000 = .greift ∧ bgbl2000_z3 2001 = .greift := by
  decide

/-- **Satz (geänderte Paragraphen):** Z 1 ändert § 37, Z 2 § 103, andere Ziffern (0, 3) nennt das Dokument nicht. -/
theorem geaenderterParagraph_werte :
    geaenderterParagraph 1 = some 37 ∧ geaenderterParagraph 2 = some 103 ∧
    geaenderterParagraph 0 = none ∧ geaenderterParagraph 3 = none := by
  decide

end AustrianLawLean.EStG.Uebergang2000
