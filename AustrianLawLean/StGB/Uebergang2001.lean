import AustrianLawLean.StGB.UebergangUrteilsregel

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 130/2001 (Art. 12 StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): Art. 12 (`NOR40023269`). Der Artikel steht in der Gesamtfassung des StGB als Anmerkungsartikel (Übergangsbestimmung eines Änderungsgesetzes); die Artikelnummer ist in der Gesamtfassung mehrdeutig, deshalb tragen die Schlüssel die Dokumentnummer (`art12@NOR40023269`). Die gleich lautende Urteilsregel liegt im Baustein `StGB.UebergangUrteilsregel`.

Zitate:
* **Art. 12 StGB (BGBl. I Nr. 130/2001):**
  * Art 12 Abs 1 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem In-Kraft-Treten das Urteil in erster Instanz gefällt worden ist.“
  * Art 12 Abs 1 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
  * Art 12 Abs 2: „Die §§ 53 und 54 des Strafgesetzbuches in der Fassung dieses Bundesgesetzes sind auch auf vor dem In-Kraft-Treten begangene Taten anzuwenden, sofern die bedingte Entlassung nach dem In-Kraft-Treten ausgesprochen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 15. Dezember 2026: Suche mit den Suchworten „BGBl. I Nr. 130/2001“ (Volltext): 0 Treffer; das ist kein Beleg dafür, dass es keine Rechtsprechung gibt, denn das RIS führt Rechtssätze unter den angewandten Normen (hier: den §§ 1, 61, 53, 54 StGB), nicht unter dem Änderungsgesetz. Zum Günstigkeitsvergleich, auf den Abs 1 Satz 2 verweist, wurden zehn von 121 Treffern zu „StGB § 61“ gelesen (mehr als zehn Treffer: nur die ersten zehn). Übernommen:
* **OGH RS0112939** (`ECLI:AT:OGH0002:1999:RS0112939`): »Das Ergebnis der nach § 61 iVm § 1 StGB durchzuführenden Prüfung ist entweder die Feststellung, dass das alte Recht günstiger oder das neue Recht zumindest gleichgünstig für den Täter ist.« Im Baustein `Guenstigkeit`. Der Rechtssatz sagt nichts zu Art. 12 selbst; er erläutert den Verweis des zweiten Satzes (nicht Rechtsprechung zum Artikel, sondern zu den §§ 1, 61).
* **OGH RS0088953** (`ECLI:AT:OGH0002:1921:RS0088953`): »Eine Mischung der beiden Gesetze in dem Sinne, dass man aus beiden Gesetzen die milderen Bestimmungen auswählt, wäre unzulässig, denn ein Urteil kann nicht gleichzeitig auf zwei Gesetzen fußen.« Daher bestimmt der Günstigkeitsvergleich ein Recht, nicht eine Mischung (`rechtNachGuenstigkeit`).
Gelesen, nicht übernommen: RS0089014 (Vergleich der Strafdrohungen), RS0089011, RS0091798, RS0119085, RS0119545, RS0072368 (Verjährung), RS0054685 und RS0133799 (betrifft das DSt). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und gelesener Rechtsprechung festgestellt; zu Art. 12 selbst wurde keine Rechtsprechung gefunden.

**Wortlautfragen** (nicht als Spannung geführt):
* Abs 2 verlangt, dass die bedingte Entlassung „nach dem In-Kraft-Treten“ ausgesprochen wird. Ob eine Entlassung am Tag des Inkrafttretens selbst „nach“ dem Inkrafttreten liegt, sagt der Text nicht; das Modell führt beide Lesarten und beweist, dass sie sich genau am Tag des Inkrafttretens unterscheiden.
* Der Artikel nennt den Tag des Inkrafttretens nicht (er steht im Änderungsgesetz selbst, das hier nicht gelesen wurde); er ist deshalb in jedem Satz ein Parameter.
* Abs 1 Satz 2 nennt „Berufung“ ohne Einschränkung. Das Modell unterscheidet nicht, ob die Berufung die Schuld oder nur die Strafe betrifft; ob eine Aufhebung des Urteils auch bei einer Berufung nur gegen die Strafe vorliegt, ist keine Frage des Modells (Eingabe Schicksal).

## Befunde

* **Stichtag (`urteilsregel_stichtag`):** Bei Inkrafttreten am 1. Jänner 2002 gehört ein Urteil vom 31. Dezember 2001 zum ersten Satz (nicht anzuwenden), ein Urteil vom 1. Jänner 2002 nicht.
* **Aufhebung (`urteilsregel_aufhebung`):** Jeder der fünf Gründe (`gruendeMitErneuerung`) führt zum Günstigkeitsvergleich; ein sechster Grund besteht in dieser Bestimmung nicht, ein nicht genannter Grund ließe den ersten Satz stehen (Baustein: `aufgehoben_ungenannt`).
* **§§ 53 und 54 (`paragraphen53und54`):** Die Tat ist gleichgültig; entscheidend ist allein der Tag der Entlassung (`entlassung_ohne_tat`: der Tatzeitpunkt ist keine Eingabe). Eine Entlassung vor dem Inkrafttreten wird von Abs 2 nicht erfasst (`nichtAngeordnet`, das heißt nicht: die §§ 53, 54 neu seien nicht anzuwenden, sondern: Abs 2 ordnet nichts an).

**Annahmen:** (1) Das Inkrafttreten ist Eingabe. (2) „Vor dem Inkrafttreten“ (Satz 1) heißt: der Urteilstag liegt vor dem Tag des Inkrafttretens. (3) Die Wertung, ob die Entlassung „ausgesprochen“ ist, bedeutet hier den Tag des Ausspruchs. (4) Die Anordnung des Abs 2 gilt für Taten vor und nach dem Inkrafttreten gleich; für spätere Taten gilt die Fassung ohnehin.

## Nicht modelliert

* Der Inhalt der §§ 53 und 54 StGB selbst (bedingte Entlassung aus einer Freiheitsstrafe) und die Änderungen durch BGBl. I Nr. 130/2001 sind nicht Gegenstand dieses Moduls; Art. 12 ordnet nur die zeitliche Geltung an.
* Das Verfahren der Aufhebung (Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme, Erneuerung, Einspruch) ist Verfahrensrecht der StPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 12 StGB (BGBl. I Nr. 130/2001: Urteil vor Inkrafttreten, §§ 53 und 54 bei bedingter Entlassung, zwei Lesarten), OGH RS0112939, RS0088953 | `urteilsregel_stichtag`, `paragraphen53und54_stichtag`, `lesarten_weichen_ab_am_inkrafttretenstag`, `lesarten_gleich_ausser_am_tag`

namespace AustrianLawLean.StGB.Uebergang2001

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StGB.UebergangUrteilsregel

/-- Art 12 Abs 1 Satz 1 und 2 StGB (BGBl. I Nr. 130/2001): Urteil erster Instanz vor dem Inkrafttreten (`inkraft`, im Artikel nicht genannt):
    die geänderten Strafbestimmungen sind nicht anzuwenden; nach Aufhebung aus einem der fünf Gründe (Nichtigkeitsbeschwerde,
    Berufung, Wiederaufnahme, Erneuerung, Einspruch) gilt „§§ 1, 61 StGB“.
    @key art12@NOR40023269/abs1/satz1, art12@NOR40023269/abs1/satz2 -/
def urteilsregel (inkraft : Datum) (urteil : Option Datum) (schicksal : Option Schicksal) : Option Vorgehen :=
  uebergang gruendeMitErneuerung inkraft urteil schicksal

/-- Die beiden Lesarten von „nach dem In-Kraft-Treten“ in Abs 2 (siehe Spannungen, Wortlautfragen). -/
inductive Lesart where
  /-- Die Entlassung am Tag des Inkrafttretens gilt als „nach dem Inkrafttreten“ (ab dem Tag). -/
  | amTag
  /-- Erst die Entlassung nach dem Tag des Inkrafttretens zählt. -/
  | erstDanach
  deriving DecidableEq, Repr

/-- Art 12 Abs 2 StGB: Die §§ 53 und 54 in der neuen Fassung sind auch auf vor dem Inkrafttreten begangene Taten anzuwenden, sofern
    die bedingte Entlassung nach dem Inkrafttreten ausgesprochen wird. Der Tatzeitpunkt ist keine Eingabe: Es zählt nur der Tag der
    Entlassung. Fehlt der Tag, ist das Ergebnis `none`; eine Entlassung vor dem Inkrafttreten wird von Abs 2 nicht erfasst
    (`nichtAngeordnet`).
    @key art12@NOR40023269/abs2 -/
def paragraphen53und54 (lesart : Lesart) (inkraft : Datum) (entlassung : Option Datum) : Option Anordnung :=
  match entlassung with
  | none => none
  | some e =>
    let nachInkraft :=
      match lesart with
      | .amTag => Datum.le inkraft e
      | .erstDanach => Datum.lt inkraft e
    if nachInkraft then some .angeordnet else some .nichtAngeordnet

/-- **Satz (Stichtag Abs 1):** Inkrafttreten am 1. Jänner 2002: Ein Urteil vom 31. Dezember 2001 fällt unter den ersten Satz, eines vom
    1. Jänner 2002 nicht; nach Aufhebung durch Erneuerung gilt „§§ 1, 61“, ein Einspruch zählt ebenso. -/
theorem urteilsregel_stichtag :
    urteilsregel ⟨2002, 1, 1⟩ (some ⟨2001, 12, 31⟩) (some .bestehend) = some .nichtAnzuwenden ∧
    urteilsregel ⟨2002, 1, 1⟩ (some ⟨2002, 1, 1⟩) (some .bestehend) = none ∧
    urteilsregel ⟨2002, 1, 1⟩ (some ⟨2001, 12, 31⟩) (some (.aufgehoben .erneuerung)) = some .nachParagraphen1Und61 ∧
    urteilsregel ⟨2002, 1, 1⟩ (some ⟨2001, 12, 31⟩) (some (.aufgehoben .einspruch)) = some .nachParagraphen1Und61 ∧
    urteilsregel ⟨2002, 1, 1⟩ none (some .bestehend) = none ∧
    urteilsregel ⟨2002, 1, 1⟩ (some ⟨2001, 12, 31⟩) none = none := by
  decide

/-- **Satz (jeder genannte Grund):** Bei jedem der fünf genannten Gründe gilt nach der Aufhebung „§§ 1, 61“. -/
theorem urteilsregel_aufhebung :
    gruendeMitErneuerung.all (fun g =>
      decide (urteilsregel ⟨2002, 1, 1⟩ (some ⟨2001, 12, 31⟩) (some (.aufgehoben g)) = some .nachParagraphen1Und61)) = true ∧
    gruendeMitErneuerung.length = 5 := by
  decide

/-- **Satz (Stichtag Abs 2, beide Lesarten):** Entlassung am Vortag des Inkrafttretens: nicht erfasst; einen Tag nach dem Inkrafttreten:
    angeordnet; am Tag selbst: je nach Lesart. -/
theorem paragraphen53und54_stichtag :
    paragraphen53und54 .amTag ⟨2002, 1, 1⟩ (some ⟨2001, 12, 31⟩) = some .nichtAngeordnet ∧
    paragraphen53und54 .erstDanach ⟨2002, 1, 1⟩ (some ⟨2001, 12, 31⟩) = some .nichtAngeordnet ∧
    paragraphen53und54 .amTag ⟨2002, 1, 1⟩ (some ⟨2002, 1, 1⟩) = some .angeordnet ∧
    paragraphen53und54 .erstDanach ⟨2002, 1, 1⟩ (some ⟨2002, 1, 1⟩) = some .nichtAngeordnet ∧
    paragraphen53und54 .amTag ⟨2002, 1, 1⟩ (some ⟨2002, 1, 2⟩) = some .angeordnet ∧
    paragraphen53und54 .erstDanach ⟨2002, 1, 1⟩ (some ⟨2002, 1, 2⟩) = some .angeordnet ∧
    paragraphen53und54 .amTag ⟨2002, 1, 1⟩ none = none := by
  decide

/-- **Satz (Lesarten):** Die beiden Lesarten gehen am Tag des Inkrafttretens verschieden aus. -/
theorem lesarten_weichen_ab_am_inkrafttretenstag (inkraft : Datum) :
    paragraphen53und54 .amTag inkraft (some inkraft) ≠ paragraphen53und54 .erstDanach inkraft (some inkraft) := by
  simp [paragraphen53und54, Datum.le, Datum.lt]

/-- **Satz (Lesarten stimmen sonst überein):** Liegt die Entlassung vor oder nach dem Tag des Inkrafttretens (nicht auf ihm),
    gehen beide Lesarten gleich aus. -/
theorem lesarten_gleich_ausser_am_tag (inkraft e : Datum) (h : e ≠ inkraft) :
    paragraphen53und54 .amTag inkraft (some e) = paragraphen53und54 .erstDanach inkraft (some e) := by
  have h' : decide (inkraft = e) = false := by simp [Ne.symm h]
  simp [paragraphen53und54, le_eq_lt_oder_gleich, h']

/-- **Satz (Tat gleichgültig):** Der Tatzeitpunkt ist keine Eingabe; die Anordnung hängt nur von der Entlassung ab. Eine Entlassung
    nach dem Inkrafttreten ordnet Abs 2 für jede Lesart an, wenn sie später als der Tag des Inkrafttretens liegt. -/
theorem entlassung_ohne_tat (lesart : Lesart) (inkraft e : Datum) (h : Datum.lt inkraft e = true) :
    paragraphen53und54 lesart inkraft (some e) = some .angeordnet := by
  cases lesart <;> simp [paragraphen53und54, le_eq_lt_oder_gleich, h]

end AustrianLawLean.StGB.Uebergang2001
