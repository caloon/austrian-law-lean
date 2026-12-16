import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 135/2009 (Art. 79 UStG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, Gesetzesnummer `10004873`): Art. 79 (`NOR40112907`).

Zitate:
* **Art. 79 UStG (BGBl. I Nr. 135/2009):**
  * Art 79 Abs 1: „Art. 2 (Änderung des Allgemeinen Bürgerlichen Gesetzbuchs), Art. 3 (Änderung des Ehegesetzes), Art. 4 (Änderung des Fortpflanzungsmedizingesetzes), Art. 6 (Änderung der Jurisdiktionsnorm), Art. 7 (Änderung des Strafgesetzbuches), Art. 27 (Änderung des Einkommensteuergesetzes 1988), Art. 28 (Änderung des Körperschaftsteuergesetzes 1988), Art. 29 (Änderung des Umsatzsteuergesetzes 1994), Art. 30 (Änderung des Bewertungsgesetzes 1955), Art. 31 (Änderung des Gebührengesetzes 1957), Art. 33 (Änderung der Bundesabgabenordnung), Art. 34 (Änderung des Alkoholsteuergesetzes), Art. 61 (Änderung des Ärztegesetzes 1998), Art. 62 (Änderung des Gehaltskassengesetzes 2002), Art. 63 (Änderung des Apothekengesetzes), Art. 72 (Änderung des Studienförderungsgesetzes), Art. 76 (Änderung des Entwicklungshelfergesetzes), Art. 77 (Änderung des Bundesgesetzes über Aufgaben und Organisation des auswärtigen Dienstes – Statut) und Art. 78 (Bundesgesetz über die Einräumung von Privilegien und Immunitäten an internationale Organisationen) treten mit 1. Jänner 2010 in Kraft.“
  * Art 79 Abs 2 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 79 Abs 2 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1 und 61 StGB vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Art. 79: nicht abgefragt (Übergangsbestimmung aus BGBl. I Nr. 135/2009; das RIS führt Rechtsprechung dazu nicht unter „UStG Art. 79“, eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“). Von Hand nicht gesucht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art. 79 Abs 2 Satz 1 spricht von „Die durch dieses Bundesgesetz geänderten Strafbestimmungen“; welche der aufgezählten Artikel Strafbestimmungen ändern, sagt der Artikel nicht (das UStG 1994 ist als Art. 29 genannt).
* Art. 79 Abs 2 Satz 1: Wo das Urteil erster Instanz nicht vor dem Inkrafttreten gefällt wurde, sagt der Satz nichts (`Uebergang2009.Anwendung.nichtGeregelt`); die Folge ergibt sich aus den allgemeinen Regeln (§ 61 StGB).

## Befunde

* **Inkrafttreten beidseitig (`Uebergang2009.ustg_art29_beidseitig`):** Art. 29 (UStG) steht am 31. Dezember 2009 noch nicht, am 1. Jänner 2010 in Kraft; für einen nicht aufgezählten Artikel regelt Abs 1 nichts.
* **19 Artikel (`Uebergang2009.neunzehn_artikel`).**
* **Strafbestimmungen (`Uebergang2009.anwendung_faelle`):** Urteil erster Instanz vor dem Inkrafttreten: nicht anwenden; nach Aufhebung: §§ 1 und 61 StGB.

**Annahmen:** Die Artikelnummern sind so geführt, wie der Text sie nennt. Das Modell prüft nur den Tag, nicht den Inhalt der anderen Gesetze.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`): 55 Mutanten, 55 gültig, 55 getötet, 0 überlebt. Keine Zeile offen.

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 79 BGBl. I Nr. 135/2009 (UStG 1994) | `ustg_art29_beidseitig`, `neunzehn_artikel`, `anwendung_faelle`

namespace AustrianLawLean.UStG.Uebergang2009

open AustrianLawLean.Grundlagen

/-- Die Artikel des Bundesgesetzes BGBl. I Nr. 135/2009, die nach Art. 79 Abs 1 mit 1. Jänner 2010 in Kraft treten (Art. 29 ändert das
    UStG 1994). -/
def artikelMitInkrafttreten2010 : List Nat :=
  [2, 3, 4, 6, 7, 27, 28, 29, 30, 31, 33, 34, 61, 62, 63, 72, 76, 77, 78]

theorem neunzehn_artikel : artikelMitInkrafttreten2010.length = 19 := by decide

/-- Art. 79 Abs 1: Die genannten Artikel treten mit 1. Jänner 2010 in Kraft. `some b`: Der Artikel steht in der Aufzählung, b sagt, ob er
    am `tag` schon in Kraft ist; für jeden anderen Artikel regelt Abs 1 nichts (`none`).
    @key art79/abs1 -/
def inKraft (artikel : Nat) (tag : Datum) : Option Bool :=
  if artikel ∈ artikelMitInkrafttreten2010 then some (!Datum.lt tag ⟨2010, 1, 1⟩) else none

theorem ustg_art29_beidseitig :
    inKraft 29 ⟨2009, 12, 31⟩ = some false ∧ inKraft 29 ⟨2010, 1, 1⟩ = some true ∧ inKraft 5 ⟨2010, 1, 1⟩ = none := by
  decide

/-- Wie eine geänderte Strafbestimmung auf ein Verfahren wirkt. -/
inductive Anwendung where
  /-- Die geänderte Strafbestimmung ist nicht anzuwenden (Satz 1). -/
  | nichtAnzuwenden
  /-- Nach Aufhebung eines Urteils ist im Sinne der §§ 1 und 61 StGB vorzugehen (Satz 2); der Vergleich der Rechtslagen ist nicht modelliert. -/
  | nachParagraphen1Und61StGB
  /-- Der Artikel regelt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Art. 79 Abs 2: Die geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil erster Instanz
    gefällt worden ist; nach Aufhebung des Urteils (Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme, Erneuerung, Einspruch) ist nach §§ 1 und 61 StGB
    vorzugehen.
    @key art79/abs2/satz1, art79/abs2/satz2 -/
def anwendung (urteilErsterInstanzVorInkrafttreten urteilAufgehoben : Bool) : Anwendung :=
  if urteilErsterInstanzVorInkrafttreten then (if urteilAufgehoben then .nachParagraphen1Und61StGB else .nichtAnzuwenden) else .nichtGeregelt

theorem anwendung_faelle :
    anwendung true false = .nichtAnzuwenden ∧ anwendung true true = .nachParagraphen1Und61StGB ∧
      anwendung false true = .nichtGeregelt ∧ anwendung false false = .nichtGeregelt := by
  decide

theorem artikelliste_wie_aufgezaehlt :
    artikelMitInkrafttreten2010 = [2, 3, 4, 6, 7, 27, 28, 29, 30, 31, 33, 34, 61, 62, 63, 72, 76, 77, 78] := rfl

end AustrianLawLean.UStG.Uebergang2009