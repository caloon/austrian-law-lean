import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Schlussbestimmungen des VfGG: Bezeichnungen, Vollziehung, Verweisungen und Übergangsbestimmung zu BGBl. Nr. 334/1993 (§§ 94a, 95, 96, Art. 15 VfGG)

@@EIN
Das Modul erfasst die Schlussbestimmungen: die geschlechtergerechte Lesart der Personenbezeichnungen (§ 94a), die Vollziehung durch den Präsidenten des Verfassungsgerichtshofes (§ 95), die dynamische Verweisung auf andere Bundesgesetze (§ 96) und die Übergangsbestimmung des
Art 15 zur Berücksichtigung des sonstigen Einkommens bei Versorgungsbezügen des überlebenden Ehegatten. Die Versorgung der Hinterbliebenen von Mitgliedern des Verfassungsgerichtshofes selbst (§ 5f VfGG) steht in `AustrianLawLean.VfGG.Ruhebezug`; ob Art 15 diese Versorgung betrifft, sagt der Text nicht (siehe Spannungen).
@@EIN@@

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 94a (`NOR40139463`), § 95 (`NOR40045967`), § 96 (`NOR40045968`), Art. 15 (`NOR12160091`).



Zitate:
* **§ 94a VfGG:**
  * § 94a Satz 1: „Soweit in diesem Bundesgesetz auf natürliche Personen bezogene Bezeichnungen nur in männlicher Form angeführt sind, beziehen sie sich auf Frauen und Männer in gleicher Weise.“
  * § 94a Satz 2: „Bei der Anwendung der Bezeichnung auf bestimmte natürliche Personen ist die jeweils geschlechtsspezifische Form zu verwenden.“
* **§ 95 VfGG:**
  * § 95: „Soweit in den vorstehenden Bestimmungen nichts anderes vorgesehen ist, ist mit der Vollziehung dieses Bundesgesetzes der Präsident des Verfassungsgerichtshofes betraut.“
* **§ 96 VfGG:**
  * § 96: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **Art. 15 VfGG (BGBl. Nr. 334/1993):**
  * Art 15 Satz 1: „Bei der Bemessung von Versorgungsbezügen des überlebenden Ehegatten ist dessen sonstiges Einkommen zu berücksichtigen.“
  * Art 15 Satz 2: „Soweit es sich bei dieser Bemessung nicht um eine Erhöhung von Versorgungsbezügen auf eine Mindestversorgungsleistung handelt, ist dieses Einkommen nur in dem Ausmaß zu berücksichtigen, als es für Ansprüche oder Anwartschaften aus der Altersversorgung zugrunde zu legen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, mit Text, erste zehn Treffer): § 94a, § 95 und § 96 VfGG ohne Treffer (das heißt nur, dass unter der Norm „VfGG §n“ im RIS (Justiz) nichts verzeichnet ist). VwGH und VfGH: nicht abgefragt.
Art. 15: nicht abgefragt (Übergangsbestimmung aus BGBl. Nr. 334/1993; das RIS führt Rechtsprechung dazu nicht unter „VfGG Art. 15“, eine solche Abfrage mit 0 Treffern hieße nicht „keine Rechtsprechung“; eine Suche unter dem Änderungsgesetz wurde nicht unternommen).

## Spannungen

**Wortlautfragen:**

* § 94a kennt nur Frauen und Männer: Satz 1 bezieht die männliche Form „auf Frauen und Männer in gleicher Weise“, Satz 2 verlangt für bestimmte Personen „die jeweils geschlechtsspezifische Form“. Für Personen mit anderem oder ohne Geschlechtseintrag sagt der Text nichts (Form `nichtGeregelt`, Geltung `offen`).
* § 96 verweist auf „Bestimmungen anderer Bundesgesetze“ in ihrer jeweils geltenden Fassung; für Verweise auf Landesgesetze, Verordnungen oder Unionsrecht sagt der Text nichts (`massgeblicherZeitpunkt` liefert `none`).
* Art 15 Satz 1 verlangt, das „sonstige Einkommen“ des überlebenden Ehegatten zu berücksichtigen, ohne Anrechnungsgrenze oder Prozentsatz. Satz 2 beschränkt das Ausmaß auf das, was „für Ansprüche oder Anwartschaften aus der Altersversorgung zugrunde zu legen ist“. Das Modell liest das als den Teil des Einkommens, der die Grundlage solcher Ansprüche bildet (`anrechenbaresEinkommen`);
  eine andere Lesart wäre die Höhe der Ansprüche selbst. Welches Ruhe- oder Versorgungssystem gemeint ist (etwa das nach § 5f VfGG für Hinterbliebene von Mitgliedern des Verfassungsgerichtshofes), nennt der Artikel nicht; das Modell rechnet nur die Anrechnung.
* Art 15 Satz 2 spricht von der „Erhöhung von Versorgungsbezügen auf eine Mindestversorgungsleistung“; wie diese Mindestversorgung berechnet wird, sagt der Text nicht (das Modell nimmt die Angabe, ob es sich um eine solche Erhöhung handelt, vom Aufrufer).

## Befunde

* **Personenbezeichnungen (`erfasstVonMaennlicherBezeichnung`, `zuVerwendendeForm`):** Frauen und Männer sind in gleicher Weise erfasst; auf bestimmte Personen ist die geschlechtsspezifische Form zu verwenden; für andere Eintragungen ist die Frage offen.
* **Vollziehung (`vollziehung`):** der Präsident, soweit nichts anderes vorgesehen ist.
* **Verweisungen (`massgeblicherZeitpunkt`):** Bei Verweisen auf Bundesgesetze gilt die Fassung zum Zeitpunkt der Anwendung.
* **Einkommen bei Versorgungsbezügen (`anrechenbaresEinkommen`):** bei Erhöhung auf eine Mindestversorgungsleistung das ganze sonstige Einkommen, sonst höchstens der Teil, der Grundlage der Altersversorgung ist (nie mehr als das Einkommen).

**Annahmen:**

* Beträge in ganzen Cent; die Teile des Einkommens liefert der Aufrufer.
* Art 15 wird nur als Rechenregel der Anrechnung gelesen; Stichtage und Anwendungsbereich der Übergangsbestimmung enthält der Text nicht.

## Mutationstest

`tools/mutiere.py`: 16 Mutanten, 13 gültig, 13 getötet, 0 überlebt, 3 ungültig. Sätze ohne brechenden Mutanten: keine; Definitionen ohne Killer: keine.

## Nicht modelliert

* keine: alle Stellen sind einer Definition zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 94a, 95, 96, Art. 15 VfGG (Personenbezeichnungen, Vollziehung, dynamische Verweisung, Anrechnung des Einkommens bei Versorgungsbezügen des überlebenden Ehegatten) | `bezeichnung_nie_nein`, `verweisung_dynamisch`, `einkommen_beispiele`, `einkommen_hoechstens_einkommen`, `einkommen_grundlage_grenze`

namespace AustrianLawLean.VfGG.SchlussbestimmungenVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Personenbezeichnungen (§ 94a) -/

/-- Der Geschlechtseintrag einer Person, auf die eine Bezeichnung angewendet wird. -/
inductive Geschlechtseintrag where
  /-- Männlich. -/
  | maennlich
  /-- Weiblich. -/
  | weiblich
  /-- Jeder andere Eintrag oder keiner. -/
  | andere
  deriving DecidableEq, Repr

/-- Die zu verwendende Form einer Bezeichnung. -/
inductive Form where
  /-- Die männliche Form. -/
  | maennlich
  /-- Die weibliche Form. -/
  | weiblich
  /-- Der Text sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 94a Satz 1:** Soweit in diesem Bundesgesetz auf natürliche Personen bezogene Bezeichnungen nur in männlicher Form angeführt sind, beziehen sie sich auf Frauen und Männer in gleicher Weise: für Männer und Frauen `ja`, für andere Eintragungen sagt der Text nichts (`offen`).
@key p94a/t1/satz1 -/
def erfasstVonMaennlicherBezeichnung (g : Geschlechtseintrag) : Wertung :=
  match g with
  | .maennlich => .ja
  | .weiblich => .ja
  | .andere => .offen

/-- **§ 94a Satz 2:** Bei der Anwendung der Bezeichnung auf bestimmte natürliche Personen ist die jeweils geschlechtsspezifische Form zu verwenden.
@key p94a/t1/satz2 -/
def zuVerwendendeForm (g : Geschlechtseintrag) : Form :=
  match g with
  | .maennlich => .maennlich
  | .weiblich => .weiblich
  | .andere => .nichtGeregelt

/-! ## Vollziehung (§ 95) und Verweisungen (§ 96) -/

/-- Wer das Gesetz vollzieht. -/
inductive Vollziehung where
  /-- Der Präsident des Verfassungsgerichtshofes. -/
  | praesidentDesVerfassungsgerichtshofes
  /-- Eine andere Stelle nach der besonderen Bestimmung. -/
  | nachBesondererBestimmung
  deriving DecidableEq, Repr

/-- **§ 95:** Soweit in den vorstehenden Bestimmungen nichts anderes vorgesehen ist, ist mit der Vollziehung dieses Bundesgesetzes der Präsident des Verfassungsgerichtshofes betraut.
@key p95/t1 -/
def vollziehung (anderesVorgesehen : Bool) : Vollziehung :=
  if anderesVorgesehen then .nachBesondererBestimmung else .praesidentDesVerfassungsgerichtshofes

/-- Worauf die Verweisung zielt. -/
inductive Verweisziel where
  /-- Eine Bestimmung eines anderen Bundesgesetzes. -/
  | bundesgesetz
  /-- Etwas anderes (Landesgesetz, Verordnung, Unionsrecht). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 96:** Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden: Maßgeblich ist der Tag der Anwendung (`some`); für andere Verweisziele sagt der Text nichts (`none`).
@key p96/t1 -/
def massgeblicherZeitpunkt (z : Verweisziel) (anwendung : Datum) : Option Datum :=
  match z with
  | .bundesgesetz => some anwendung
  | .andere => none

/-! ## Übergangsbestimmung (Art 15) -/

/-- **Art 15 Satz 1 und 2:** Bei der Bemessung von Versorgungsbezügen des überlebenden Ehegatten ist dessen sonstiges Einkommen zu berücksichtigen (Satz 1). Soweit es sich nicht um eine Erhöhung auf eine Mindestversorgungsleistung handelt, ist dieses Einkommen nur in dem Ausmaß zu berücksichtigen,
als es für Ansprüche oder Anwartschaften aus der Altersversorgung zugrunde zu legen ist (Satz 2): bei Erhöhung auf die Mindestversorgung das ganze Einkommen, sonst der kleinere Betrag von Einkommen und Grundlage der Altersversorgung. Beträge in Cent.
@key art15/t1/satz1
@key art15/t1/satz2 -/
def anrechenbaresEinkommen (einkommenCent : Nat) (erhoehungAufMindestversorgung : Bool) (grundlageAltersversorgungCent : Nat) : Nat :=
  if erhoehungAufMindestversorgung then einkommenCent else min einkommenCent grundlageAltersversorgungCent

/-! ## Sätze -/

/-- **Bezeichnungen:** Frauen und Männer erfasst, für andere offen; die Form folgt dem Eintrag, für andere Einträge nichts. -/
theorem bezeichnung_beispiele :
    erfasstVonMaennlicherBezeichnung .maennlich = .ja ∧ erfasstVonMaennlicherBezeichnung .weiblich = .ja ∧
    erfasstVonMaennlicherBezeichnung .andere = .offen ∧ zuVerwendendeForm .maennlich = .maennlich ∧
    zuVerwendendeForm .weiblich = .weiblich ∧ zuVerwendendeForm .andere = .nichtGeregelt := by decide

/-- Die männliche Bezeichnung erfasst nie „nein“: Der Text schließt niemanden aus; für andere Einträge ist es offen. -/
theorem bezeichnung_nie_nein (g : Geschlechtseintrag) : erfasstVonMaennlicherBezeichnung g ≠ .nein := by
  cases g <;> decide

/-- **Vollziehung:** der Präsident, außer die besondere Bestimmung sagt anderes. -/
theorem vollziehung_beispiele :
    vollziehung false = .praesidentDesVerfassungsgerichtshofes ∧ vollziehung true = .nachBesondererBestimmung := by decide

/-- **Verweisungen:** bei Bundesgesetzen der Tag der Anwendung, sonst nichts. -/
theorem verweisung_beispiele :
    massgeblicherZeitpunkt .bundesgesetz ⟨2026, 12, 16⟩ = some ⟨2026, 12, 16⟩ ∧ massgeblicherZeitpunkt .bundesgesetz ⟨2027, 1, 1⟩ = some ⟨2027, 1, 1⟩ ∧
    massgeblicherZeitpunkt .andere ⟨2026, 12, 16⟩ = none := by decide

/-- Die Fassung der Verweisung folgt dem Tag der Anwendung für jeden Tag (ein fester Stichtag wäre ein anderes Ergebnis), und für andere Verweisziele sagt der Text für keinen Tag etwas. -/
theorem verweisung_dynamisch (a : Datum) :
    massgeblicherZeitpunkt .bundesgesetz a = some a ∧ massgeblicherZeitpunkt .andere a = none := ⟨rfl, rfl⟩

/-- **Einkommen** (Cent): bei Erhöhung auf die Mindestversorgung das ganze Einkommen (auch über der Grundlage); sonst der kleinere Betrag; Grenzen: Grundlage gleich, knapp darunter und darüber, null. -/
theorem einkommen_beispiele :
    anrechenbaresEinkommen 100000 true 30000 = 100000 ∧ anrechenbaresEinkommen 100000 false 30000 = 30000 ∧
    anrechenbaresEinkommen 100000 false 100000 = 100000 ∧ anrechenbaresEinkommen 100000 false 99999 = 99999 ∧
    anrechenbaresEinkommen 100000 false 100001 = 100000 ∧ anrechenbaresEinkommen 0 false 30000 = 0 ∧
    anrechenbaresEinkommen 100000 false 0 = 0 ∧ anrechenbaresEinkommen 0 true 30000 = 0 := by decide

/-- Angerechnet wird nie mehr als das Einkommen. -/
theorem einkommen_hoechstens_einkommen (e g : Nat) (m : Bool) : anrechenbaresEinkommen e m g ≤ e := by
  unfold anrechenbaresEinkommen
  split <;> omega

/-- Ohne Mindestversorgung wird nie mehr als die Grundlage der Altersversorgung angerechnet; bei Erhöhung auf die Mindestversorgung kann es mehr sein (Beispiel). -/
theorem einkommen_grundlage_grenze (e g : Nat) : anrechenbaresEinkommen e false g ≤ g := by
  unfold anrechenbaresEinkommen
  simp only [Bool.false_eq_true, ↓reduceIte]
  omega

end AustrianLawLean.VfGG.SchlussbestimmungenVfGH
