import AustrianLawLean.StGB.UebergangUrteilsregel

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 135/2009 (Art. 79 StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): Art. 79 (`NOR40114228`). Der Artikel ist ein Anmerkungsartikel der Gesamtfassung des StGB (Inkrafttreten und Übergang eines Bundesgesetzes von 2009, das nach Abs 1 eine Vielzahl von Gesetzen ändert, darunter das StGB in seinem Art. 7). Die Urteilsregel des Abs 2 liegt im Baustein `StGB.UebergangUrteilsregel`; fünf Aufhebungsgründe.

Zitate:
* **Art. 79 StGB (BGBl. I Nr. 135/2009):**
  * Art 79 Abs 1: „Art. 2 (Änderung des Allgemeinen Bürgerlichen Gesetzbuchs), Art. 3 (Änderung des Ehegesetzes), Art. 4 (Änderung des Fortpflanzungsmedizingesetzes), Art. 6 (Änderung der Jurisdiktionsnorm), Art. 7 (Änderung des Strafgesetzbuches), Art. 27 (Änderung des Einkommensteuergesetzes 1988), Art. 28 (Änderung des Körperschaftsteuergesetzes 1988), Art. 29 (Änderung des Umsatzsteuergesetzes 1994), Art. 30 (Änderung des Bewertungsgesetzes 1955), Art. 31 (Änderung des Gebührengesetzes 1957), Art. 33 (Änderung der Bundesabgabenordnung), Art. 34 (Änderung des Alkoholsteuergesetzes), Art. 61 (Änderung des Ärztegesetzes 1998), Art. 62 (Änderung des Gehaltskassengesetzes 2002), Art. 63 (Änderung des Apothekengesetzes), Art. 72 (Änderung des Studienförderungsgesetzes), Art. 76 (Änderung des Entwicklungshelfergesetzes), Art. 77 (Änderung des Bundesgesetzes über Aufgaben und Organisation des auswärtigen Dienstes – Statut) und Art. 78 (Bundesgesetz über die Einräumung von Privilegien und Immunitäten an internationale Organisationen) treten mit 1. Jänner 2010 in Kraft.“
  * Art 79 Abs 2 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 79 Abs 2 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1 und 61 StGB vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 15. Dezember 2026: Suche mit den Suchworten ‚BGBl. I Nr. 135/2009‘ (Volltext): 1 Treffer, RS0126638 (OGH, zur Normenzeile FMedG idF BGBl I 2009/135 § 2 Abs 1, B-VG Art 89 und Art 140); nur die Normenzeile gelesen, nicht der Text des Rechtssatzes; er betrifft das Fortpflanzungsmedizingesetz (Art. 4 des Änderungsgesetzes) und nicht die Übergangsbestimmung zu den Strafbestimmungen; nicht übernommen. Für den Günstigkeitsvergleich, auf den Abs 2 Satz 2 verweist, siehe RS0112939 und RS0088953 in `StGB.Uebergang2001` (dort wörtlich zitiert; sie behandeln diesen Artikel nicht). Zu Art. 79 selbst wurde kein Rechtssatz gelesen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil keine Rechtsprechung zum Artikel gelesen wurde.

**Wortlautfragen** (nicht als Spannung geführt):
* Abs 2 spricht von den „durch dieses Bundesgesetz geänderten Strafbestimmungen“, ohne sie zu nennen. Das Änderungsgesetz ändert nach Abs 1 das Strafgesetzbuch in seinem Art. 7; ob auch Strafbestimmungen anderer Artikel (etwa Art. 61 bis 63 und 72 bis 78) gemeint sind, sagt der Text nicht. Das Modell nimmt das Inkrafttreten als Parameter, Abs 1 als eigene Auflistung.
* Abs 1 nennt nur einen Teil der Artikel des Änderungsgesetzes. Für andere Artikel (hier etwa Art. 1, 5, 8) sagt Abs 1 nichts; das Modell gibt none (nicht „nie in Kraft“, nicht „anderer Tag“).
* Abs 2 Satz 2 nennt „Berufung“ ohne Einschränkung; das Modell unterscheidet nicht, ob sie die Schuld oder nur die Strafe betrifft (wie in StGB.Uebergang2001).

## Befunde

* **Inkrafttreten (`inkraftDatum`):** Genau die 19 Artikel der Aufzählung (2, 3, 4, 6, 7, 27, 28, 29, 30, 31, 33, 34, 61, 62, 63, 72, 76, 77, 78) treten am 1. Jänner 2010 in Kraft; Art. 7 (Änderung des StGB) gehört dazu (`inkraft_grenzen`, `art7_aufgezaehlt`). Die Aufzählung enthält nicht Art. 5, 8 bis 26, 32, 35 bis 60, 64 bis 71, 73 bis 75; für sie sagt Abs 1 nichts.
* **Urteilsregel (`urteilsregel`):** Wie in Art. 12 des StGB (`StGB.Uebergang2001`): Urteil erster Instanz vor dem Inkrafttreten: nicht anzuwenden; nach Aufhebung aus einem der fünf Gründe „§§ 1 und 61 StGB“ (gleich lautend; der Artikel schreibt „§§ 1 und 61“ statt „§§ 1, 61“).
* **Verbindung (`urteilsregel_stichtag`):** Mit dem Inkrafttreten der StGB-Änderung am 1. Jänner 2010 (Art. 7 in Abs 1) gehört ein Urteil vom 31. Dezember 2009 zum ersten Satz, eines vom 1. Jänner 2010 nicht.

**Annahmen:** (1) Der Tag des Inkrafttretens der Strafbestimmungen ist Parameter; für die in Abs 1 aufgezählten Artikel ist er der 1. Jänner 2010. (2) „Vor dem Inkrafttreten“ heißt vor dem Tag des Inkrafttretens. (3) Die Artikelnummern in Abs 1 sind Zahlen (arabisch, wie im Text).

## Nicht modelliert

* Der Inhalt der geänderten Gesetze (ABGB, Ehegesetz, Fortpflanzungsmedizingesetz, Jurisdiktionsnorm, StGB, Steuer- und Gebührengesetze, Ärztegesetz u. a.) und die Änderungsanweisungen des Änderungsgesetzes selbst.
* Das Verfahren der Aufhebung (Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme, Erneuerung, Einspruch) ist Verfahrensrecht der StPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 79 StGB (BGBl. I Nr. 135/2009: Inkrafttreten der aufgezählten Artikel, Urteil vor Inkrafttreten) | `inkraft_grenzen`, `art7_aufgezaehlt`, `urteilsregel_stichtag`, `stichtag_aus_abs1`

namespace AustrianLawLean.StGB.Uebergang2009Nr135

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StGB.UebergangUrteilsregel

/-- Der Tag, an dem die in Abs 1 aufgezählten Artikel in Kraft treten: 1. Jänner 2010. -/
def inkraft2010 : Datum := ⟨2010, 1, 1⟩

/-- Die Artikel des Änderungsgesetzes, die Abs 1 mit 1. Jänner 2010 in Kraft setzt (Nummern wie im Text). -/
def aufgezaehlt : List Nat := [2, 3, 4, 6, 7, 27, 28, 29, 30, 31, 33, 34, 61, 62, 63, 72, 76, 77, 78]

/-- Art 79 Abs 1: Wann Art. `art` des Änderungsgesetzes in Kraft tritt, soweit Abs 1 es sagt: die aufgezählten Artikel am 1. Jänner 2010.
    Für alle anderen Artikel nennt Abs 1 nichts (`none`, nicht „nie“ und nicht „anderer Tag“).
    @key art79/abs1 -/
def inkraftDatum (art : Nat) : Option Datum :=
  if decide (art ∈ aufgezaehlt) then some inkraft2010 else none

/-- Art 79 Abs 2 Satz 1 und 2: Urteil erster Instanz vor dem Inkrafttreten der geänderten Strafbestimmungen (`inkraft`; für Art. 7 nach Abs 1
    der 1. Jänner 2010): nicht anzuwenden; nach Aufhebung aus einem der fünf Gründe gilt „§§ 1 und 61 StGB“.
    @key art79/abs2/satz1, art79/abs2/satz2 -/
def urteilsregel (inkraft : Datum) (urteil : Option Datum) (schicksal : Option Schicksal) : Option Vorgehen :=
  uebergang gruendeMitErneuerung inkraft urteil schicksal

/-- **Satz (Aufzählung, beidseitig):** Art. 7 und die Randglieder 2 und 78 sind aufgezählt, Art. 1, 5, 8, 32, 79 nicht; die Aufzählung hat 19 Glieder. -/
theorem inkraft_grenzen :
    inkraftDatum 2 = some ⟨2010, 1, 1⟩ ∧ inkraftDatum 78 = some ⟨2010, 1, 1⟩ ∧
    inkraftDatum 1 = none ∧ inkraftDatum 5 = none ∧ inkraftDatum 8 = none ∧ inkraftDatum 32 = none ∧ inkraftDatum 79 = none ∧
    aufgezaehlt.length = 19 := by
  decide

/-- **Satz (jede aufgezählte Nummer, jede andere nicht):** Jede der 19 Nummern des Textes (hier unabhängig von `aufgezaehlt` ausgeschrieben)
    tritt am 1. Jänner 2010 in Kraft; unter den Nummern 1 bis 79 sind es genau diese 19. -/
theorem aufzaehlung_vollstaendig :
    ([2, 3, 4, 6, 7, 27, 28, 29, 30, 31, 33, 34, 61, 62, 63, 72, 76, 77, 78].all fun n => decide (inkraftDatum n = some inkraft2010)) = true ∧
    ((List.range 80).filter fun n => 1 ≤ n ∧ (inkraftDatum n).isSome).length = 19 := by
  decide

/-- **Satz (Art. 7):** Die Änderung des Strafgesetzbuches (Art. 7) tritt nach Abs 1 am 1. Jänner 2010 in Kraft. -/
theorem art7_aufgezaehlt : inkraftDatum 7 = some inkraft2010 := by decide

/-- **Satz (Stichtag Abs 2):** Mit Inkrafttreten am 1. Jänner 2010: Urteil vom 31. Dezember 2009 und bestehend: nicht anzuwenden; am
    1. Jänner 2010: die Regel sagt nichts; nach Aufhebung durch Erneuerung oder Nichtigkeitsbeschwerde: „§§ 1 und 61“; fehlt eine
    Eingabe, ist das Ergebnis offen. -/
theorem urteilsregel_stichtag :
    urteilsregel inkraft2010 (some ⟨2009, 12, 31⟩) (some .bestehend) = some .nichtAnzuwenden ∧
    urteilsregel inkraft2010 (some ⟨2010, 1, 1⟩) (some .bestehend) = none ∧
    urteilsregel inkraft2010 (some ⟨2009, 12, 31⟩) (some (.aufgehoben .erneuerung)) = some .nachParagraphen1Und61 ∧
    urteilsregel inkraft2010 (some ⟨2009, 12, 31⟩) (some (.aufgehoben .nichtigkeitsbeschwerde)) = some .nachParagraphen1Und61 ∧
    urteilsregel inkraft2010 (some ⟨2009, 12, 31⟩) none = none ∧ urteilsregel inkraft2010 none (some .bestehend) = none := by
  decide

/-- **Satz (Verbindung von Abs 1 und Abs 2):** Für Art. 7 (aufgezählt) ist das Inkrafttreten der Stichtag der Urteilsregel; für einen nicht
    aufgezählten Artikel liefert Abs 1 keinen Stichtag. -/
theorem stichtag_aus_abs1 :
    (match inkraftDatum 7 with
      | some d => urteilsregel d (some ⟨2009, 12, 31⟩) (some .bestehend)
      | none => none) = some .nichtAnzuwenden ∧
    (match inkraftDatum 5 with
      | some d => urteilsregel d (some ⟨2009, 12, 31⟩) (some .bestehend)
      | none => none) = none := by
  decide

end AustrianLawLean.StGB.Uebergang2009Nr135
