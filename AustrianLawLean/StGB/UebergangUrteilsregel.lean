import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Baustein: gleich lautende Übergangsregel der StGB-Anmerkungsartikel (Urteil erster Instanz, §§ 1 und 61 StGB)

Dieses Modul enthält keine Gesetzeszitate und keine Stellen-Tags; es ist der gemeinsame Baustein der
Übergangsmodule `StGB.Uebergang2001`, `StGB.Uebergang1987` und `StGB.Uebergang2009Nr135`. Die Regel steht dort wörtlich
(Beispiel Art. 12 StGB, BGBl. I Nr. 130/2001, `NOR40023269`): Die geänderten Strafbestimmungen sind nicht anzuwenden, wenn vor
ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist; nach Aufhebung eines Urteils aus einem der genannten Gründe
ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen. Die Gründe sind nicht in allen Artikeln dieselben: Das Modell führt sie als
Liste (`gruende`), die der Artikel nennt.

Der Baustein rechnet den Günstigkeitsvergleich der §§ 1 und 61 StGB nicht selbst. Er stellt nur fest, ob die Übergangsregel
das Urteilsrecht bestimmt (`Vorgehen.nichtAnzuwenden`) oder auf den Günstigkeitsvergleich verweist (`Vorgehen.nachParagraphen1Und61`).
Wie ein Günstigkeitsvergleich ausgeht, sagen die Rechtssätze RS0112939 und RS0088953 nur im Ausschnitt (`Guenstigkeit`,
`Recht`); die Strafdrohungen vergleicht dieser Baustein nicht.

**Annahmen:** (1) „Vor dem Inkrafttreten“ heißt: Der Urteilstag liegt vor dem Tag des Inkrafttretens. (2) Eine Aufhebung aus einem
Grund, den der Artikel nicht nennt, lässt den ersten Satz stehen (`Vorgehen.nichtAnzuwenden`), denn der zweite Satz nimmt nur
die genannten Gründe aus. (3) Fehlt eine Eingabe (Urteilstag oder Schicksal des Urteils), ist das Ergebnis `none`; ein Urteil am
Tag des Inkrafttretens oder später fällt nicht unter den ersten Satz, die Regel sagt dann nichts (`none`, nicht „anzuwenden“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Baustein: gleich lautende Übergangsregel der Anmerkungsartikel (Urteil erster Instanz vor dem Inkrafttreten, Aufhebung, §§ 1 und 61 StGB), OGH RS0112939, RS0088953 | `stichtag`, `aufgehoben_genannt`, `aufgehoben_ungenannt`, `erneuerung_unterscheidet`

namespace AustrianLawLean.StGB.UebergangUrteilsregel

open AustrianLawLean.Grundlagen (Datum)

/-- Die Aufhebungsgründe, die die Übergangsregeln nennen (je Artikel eine Auswahl davon). -/
inductive Aufhebung where
  | nichtigkeitsbeschwerde
  | berufung
  | wiederaufnahme
  | erneuerung
  | einspruch
  deriving DecidableEq, Repr

/-- Was aus dem Urteil erster Instanz geworden ist: Es besteht, oder es wurde aus einem Grund aufgehoben. -/
inductive Schicksal where
  | bestehend
  | aufgehoben (grund : Aufhebung)
  deriving DecidableEq, Repr

/-- Was die Übergangsregel anordnet. Es ist keine Aussage über Strafbarkeit: `nichtAnzuwenden` heißt nur, dass die geänderten
    Strafbestimmungen im Urteilsverfahren nicht anzuwenden sind. -/
inductive Vorgehen where
  /-- Die geänderten Strafbestimmungen sind nicht anzuwenden. -/
  | nichtAnzuwenden
  /-- Es ist im Sinne der §§ 1 und 61 StGB vorzugehen (Günstigkeitsvergleich). -/
  | nachParagraphen1Und61
  deriving DecidableEq, Repr

/-- Die vier Gründe ohne Erneuerung. -/
def gruendeOhneErneuerung : List Aufhebung :=
  [.nichtigkeitsbeschwerde, .berufung, .wiederaufnahme, .einspruch]

/-- Die fünf Gründe: Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme, Erneuerung des Strafverfahrens, Einspruch. -/
def gruendeMitErneuerung : List Aufhebung :=
  [.nichtigkeitsbeschwerde, .berufung, .wiederaufnahme, .erneuerung, .einspruch]

/-- Die gleich lautende Übergangsregel: `gruende` sind die Aufhebungsgründe, die der Artikel nennt, `inkraft` ist der Tag des
    Inkrafttretens der geänderten Strafbestimmungen. Ein Urteil erster Instanz vor dem Inkrafttreten: besteht es, sind die
    Bestimmungen nicht anzuwenden; wurde es aus einem genannten Grund aufgehoben, gilt der Günstigkeitsvergleich, aus einem
    anderen Grund bleibt der erste Satz stehen. Am Tag des Inkrafttretens oder später sagt die Regel nichts (`none`). -/
def uebergang (gruende : List Aufhebung) (inkraft : Datum) (urteil : Option Datum) (schicksal : Option Schicksal) :
    Option Vorgehen :=
  match urteil with
  | none => none
  | some d =>
    if Datum.lt d inkraft then
      match schicksal with
      | none => none
      | some .bestehend => some .nichtAnzuwenden
      | some (.aufgehoben g) =>
        if decide (g ∈ gruende) then some .nachParagraphen1Und61 else some .nichtAnzuwenden
    else none

/-- Ob eine Bestimmung des Artikels die Anwendung einer Regel anordnet. `nichtAngeordnet` heißt: Die Voraussetzung der
    Bestimmung fehlt, die Bestimmung sagt dann nichts; es gilt das allgemeine Recht (§§ 1, 61 StGB). Das ist weder „straflos“
    noch „verboten“. -/
inductive Anordnung where
  | angeordnet
  | nichtAngeordnet
  deriving DecidableEq, Repr

/-- Ergebnis des Günstigkeitsvergleichs nach RS0112939: Das alte Recht ist günstiger, oder das neue ist zumindest gleich günstig. -/
inductive Guenstigkeit where
  | altesRechtGuenstiger
  | neuesRechtMindestensGleichguenstig
  deriving DecidableEq, Repr

/-- Welches Recht anzuwenden ist. -/
inductive Recht where
  | altes
  | neues
  deriving DecidableEq, Repr

/-- Das Ergebnis des Günstigkeitsvergleichs bestimmt das Recht (RS0112939; RS0088953: nicht gemischt, sondern eines von beiden). -/
def rechtNachGuenstigkeit : Guenstigkeit → Recht
  | .altesRechtGuenstiger => .altes
  | .neuesRechtMindestensGleichguenstig => .neues

/-- **Hilfssatz:** `Datum.le` ist `Datum.lt` oder Gleichheit (für beliebige Werte). -/
theorem le_eq_lt_oder_gleich (a b : Datum) : Datum.le a b = (Datum.lt a b || decide (a = b)) := by
  obtain ⟨j, m, t⟩ := a
  obtain ⟨j', m', t'⟩ := b
  apply Bool.eq_iff_iff.mpr
  simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Datum.mk.injEq]
  omega

/-- **Satz (Stichtag):** Der Tag vor dem Inkrafttreten gehört zum alten Recht (Urteil besteht: nicht anzuwenden), der Tag des
    Inkrafttretens nicht (die Regel sagt nichts). -/
theorem stichtag :
    uebergang gruendeMitErneuerung ⟨2005, 1, 1⟩ (some ⟨2004, 12, 31⟩) (some .bestehend) = some .nichtAnzuwenden ∧
    uebergang gruendeMitErneuerung ⟨2005, 1, 1⟩ (some ⟨2005, 1, 1⟩) (some .bestehend) = none ∧
    uebergang gruendeMitErneuerung ⟨2005, 1, 1⟩ (some ⟨2005, 1, 2⟩) (some .bestehend) = none := by
  decide

/-- **Satz (Aufhebung aus genanntem Grund):** Vor dem Inkrafttreten gefälltes Urteil, aufgehoben aus einem genannten Grund:
    Günstigkeitsvergleich, für jede Liste von Gründen. -/
theorem aufgehoben_genannt (gruende : List Aufhebung) (inkraft d : Datum) (g : Aufhebung)
    (hd : Datum.lt d inkraft = true) (hg : g ∈ gruende) :
    uebergang gruende inkraft (some d) (some (.aufgehoben g)) = some .nachParagraphen1Und61 := by
  simp [uebergang, hd, hg]

/-- **Satz (Aufhebung aus ungenanntem Grund):** Ein Grund, den die Liste nicht nennt, lässt den ersten Satz stehen. -/
theorem aufgehoben_ungenannt (gruende : List Aufhebung) (inkraft d : Datum) (g : Aufhebung)
    (hd : Datum.lt d inkraft = true) (hg : g ∉ gruende) :
    uebergang gruende inkraft (some d) (some (.aufgehoben g)) = some .nichtAnzuwenden := by
  simp [uebergang, hd, hg]

/-- **Satz (ohne Aufhebung):** Besteht ein vor dem Inkrafttreten gefälltes Urteil, sind die Bestimmungen nicht anzuwenden. -/
theorem bestehend_nichtAnzuwenden (gruende : List Aufhebung) (inkraft d : Datum)
    (hd : Datum.lt d inkraft = true) :
    uebergang gruende inkraft (some d) (some .bestehend) = some .nichtAnzuwenden := by
  simp [uebergang, hd]

/-- **Satz (Urteil nicht vor dem Inkrafttreten):** Am oder nach dem Tag des Inkrafttretens sagt die Regel nichts. -/
theorem nicht_vor_inkraft (gruende : List Aufhebung) (inkraft d : Datum) (s : Option Schicksal)
    (hd : Datum.lt d inkraft = false) :
    uebergang gruende inkraft (some d) s = none := by
  simp [uebergang, hd]

/-- **Satz (fehlende Eingabe):** Ohne Urteilstag ist das Ergebnis offen. -/
theorem ohne_urteilstag (gruende : List Aufhebung) (inkraft : Datum) (s : Option Schicksal) :
    uebergang gruende inkraft none s = none := rfl

/-- **Satz (Erneuerung unterscheidet die Listen):** Dieselbe Aufhebung durch Erneuerung führt mit fünf Gründen zum
    Günstigkeitsvergleich, mit vier Gründen nicht. -/
theorem erneuerung_unterscheidet :
    uebergang gruendeMitErneuerung ⟨1988, 3, 1⟩ (some ⟨1988, 2, 29⟩) (some (.aufgehoben .erneuerung)) = some .nachParagraphen1Und61 ∧
    uebergang gruendeOhneErneuerung ⟨1988, 3, 1⟩ (some ⟨1988, 2, 29⟩) (some (.aufgehoben .erneuerung)) = some .nichtAnzuwenden := by
  decide

/-- **Satz (die beiden Listen):** Die fünf Gründe enthalten jeden Grund; die vier Gründe enthalten jeden außer der Erneuerung; beide
    Listen enthalten keinen Grund doppelt. -/
theorem gruende_listen :
    (∀ g : Aufhebung, g ∈ gruendeMitErneuerung) ∧ (∀ g : Aufhebung, g ∈ gruendeOhneErneuerung ↔ g ≠ .erneuerung) ∧
    gruendeMitErneuerung.length = 5 ∧ gruendeOhneErneuerung.length = 4 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro g; cases g <;> decide
  · intro g; cases g <;> decide
  · decide
  · decide

/-- **Satz (Günstigkeit):** Ist das neue Recht zumindest gleich günstig, gilt das neue; ist das alte günstiger, das alte (RS0112939). -/
theorem guenstigkeit_beispiele :
    rechtNachGuenstigkeit .neuesRechtMindestensGleichguenstig = .neues ∧
    rechtNachGuenstigkeit .altesRechtGuenstiger = .altes := by
  decide

end AustrianLawLean.StGB.UebergangUrteilsregel
