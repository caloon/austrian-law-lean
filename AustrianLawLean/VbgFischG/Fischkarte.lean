/-!
# Vorarlberger Fischereigesetz: Erlaubnis zum Fischen und Fischerausweis

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 15. Dezember 2026, Gesamtdokument (`LVB40007522`; das RIS führt für dieses Gesetz keine Dokumente je Paragraph); Gesetzesnummer
20000571, „Gesetz über die Fischerei in Binnengewässern“, LGBl Nr 47/2000; § 12 in der Fassung LGBl Nr 80/2016
und 12/2026, § 14 in der Fassung LGBl Nr 44/2013, 80/2016 und 12/2026 (Fußnoten im RIS).

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 12 Abs 1:** „Der Fischfang in einem Fischereirevier darf, soweit er nicht vom Bewirtschafter des
  Fischereireviers selbst ausgeübt wird, nur aufgrund einer vom Bewirtschafter des Fischereireviers erteilten
  privatrechtlichen Erlaubnis ausgeübt werden.“
* **§ 12 Abs 2 Satz 1:** „Eine Erlaubnis, die länger als zwei Wochen gilt, darf nur an Personen erteilt werden, die
  zur Ausübung des Fischfangs fachlich geeignet sind und dies durch einen Fischerausweis nach § 14 nachweisen.“
* **§ 12 Abs 2 Satz 3:** „An Personen, die das siebte Lebensjahr noch nicht vollendet haben, darf keine Erlaubnis
  erteilt werden.“
* **§ 12 Abs 6 lit b:** Die Landesregierung kann durch Verordnung regeln, dass „für Personen, die das 16.
  Lebensjahr noch nicht vollendet haben, sowie für Personen mit Behinderung geringere Anforderungen gelten“.
  Das ist nicht modelliert.
* **§ 14 Abs 1:** Die Interessenvertretung der Fischer stellt den Fischerausweis „auf Antrag“ an Personen aus, die
  die fachliche Eignung nach § 12 Abs 6 zweiter Satz nachweisen können.
* **§ 15:** Schonzeiten, Mindestfangmaße und Schutz der Laichplätze regelt die Landesregierung durch Verordnung
  (§ 15 lit d und f); die Maße stehen nicht im Gesetz und sind hier nicht modelliert.

## Rechtsprechung

Kein Rechtssatz des VwGH oder eines Landesverwaltungsgerichts zum Vorarlberger Fischereigesetz gefunden (RIS-Abfragen am 17. 12. 2026: Volltext „Fischerkarte“, „Fischereiberechtigter“, „Schonzeit“).

## Befunde

* **Unter sieben keine Erlaubnis (`erlaubnisAbs2Erfuellt_unter_sieben`):** Nach § 12 Abs 2 Satz 3 darf an Personen unter
  sieben Jahren keine Erlaubnis erteilt werden, unabhängig von Dauer, Ausweis und Behinderung.
* **Lange Erlaubnis nur mit Ausweis oder nach Satz 2 (`erlaubnisAbs2Erfuellt_lang_ohne_ausweis`,
  `erlaubnisAbs2Erfuellt_behinderung`):** Eine Erlaubnis für mehr als zwei Wochen verlangt nach § 12 Abs 2 Satz 1 den Nachweis
  der fachlichen Eignung durch den Fischerausweis; einer Person mit Behinderung, die diesen Nachweis nicht erbringen kann, darf
  sie nach Satz 2 erteilt werden, wenn sie nur in Begleitung einer fachlich geeigneten Person fischen darf. Kurze Erlaubnisse
  (nicht länger als zwei Wochen) verlangen nach dem Wortlaut von Satz 1 keinen Ausweis (`erlaubnisAbs2Erfuellt_kurz`).
* **Fachliche Eignung als Tatsache:** Das Modell übernimmt, ob der Ausweis vorliegt, als Parameter; ob er rechtmäßig
  ausgestellt wurde, wird nicht geprüft. Ob eine Verordnung nach § 12 Abs 6 weitere Voraussetzungen stellt, ist nicht
  geprüft; `true` heißt nur, dass § 12 Abs 2 nicht entgegensteht.

## Nicht modelliert

* § 12 Abs 1 und 3 bis 6 (Erlaubnis im Revier, Inhalt und Vermerk der Begleitung, Aufzeichnungen, Mitführen, Verordnung);
  § 14 (Ausstellung und Entzug des Fischerausweises, geringere Anforderungen unter 16); § 15
  (Schonzeiten, Mindestfangmaße, Verordnung).
-/

-- Modultabelle: Fischereigesetz §§ 12, 14 (Erlaubnis, Fischerausweis) | `erlaubnisAbs2Erfuellt`

namespace AustrianLawLean.VbgFischG

/-- § 12 Abs 2 Satz 1 bis 3: Steht § 12 Abs 2 der Erteilung der Erlaubnis nicht entgegen? `true` heißt nur das; ob eine
Verordnung nach § 12 Abs 6 weitere Voraussetzungen stellt, ist nicht geprüft. An Personen unter sieben Jahren darf keine
Erlaubnis erteilt werden (Satz 3); eine Erlaubnis für mehr als zwei Wochen (`laengerAlsZweiWochen`) braucht den
Fischerausweis (Satz 1), außer bei einer Person mit Behinderung, die die fachliche Eignung nicht durch einen Fischerausweis
nachweisen kann und deren Erlaubnis das Fischen nur in Begleitung einer fachlich geeigneten Person zulässt
(`behinderungMitBegleitung`, Satz 2). `alter` in vollendeten Jahren; alle Eingaben sind Tatsachen ohne Voreinstellung. -/
def erlaubnisAbs2Erfuellt (alter : Nat) (laengerAlsZweiWochen fischerausweis behinderungMitBegleitung : Bool) : Bool :=
  decide (7 ≤ alter) && (!laengerAlsZweiWochen || fischerausweis || behinderungMitBegleitung)

/-- § 12 Abs 2 Satz 3: unter sieben Jahren keine Erlaubnis, auch nicht nach Satz 2. -/
theorem erlaubnisAbs2Erfuellt_unter_sieben (alter : Nat) (l f b : Bool) (h : alter < 7) :
    erlaubnisAbs2Erfuellt alter l f b = false := by
  have h3 : ¬ 7 ≤ alter := by omega
  simp [erlaubnisAbs2Erfuellt, h3]

/-- § 12 Abs 2 Satz 1: eine Erlaubnis für länger als zwei Wochen ohne Ausweis ist ab sieben ausgeschlossen, wenn nicht Satz 2
greift. -/
theorem erlaubnisAbs2Erfuellt_lang_ohne_ausweis (alter : Nat) (h : 7 ≤ alter) :
    erlaubnisAbs2Erfuellt alter true false false = false := by
  simp [erlaubnisAbs2Erfuellt, h]

/-- § 12 Abs 2 Satz 2: einer Person mit Behinderung darf ab sieben auch eine lange Erlaubnis ohne Ausweis erteilt werden, wenn
sie nur in Begleitung fischen darf. -/
theorem erlaubnisAbs2Erfuellt_behinderung (alter : Nat) (h : 7 ≤ alter) :
    erlaubnisAbs2Erfuellt alter true false true = true := by
  simp [erlaubnisAbs2Erfuellt, h]

/-- Kurze Erlaubnisse (nicht länger als zwei Wochen) verlangen nach § 12 Abs 2 Satz 1 keinen Ausweis; ab sieben. -/
theorem erlaubnisAbs2Erfuellt_kurz (alter : Nat) (f b : Bool) (h : 7 ≤ alter) :
    erlaubnisAbs2Erfuellt alter false f b = true := by
  simp [erlaubnisAbs2Erfuellt, h]

example : erlaubnisAbs2Erfuellt 30 true true false = true := by decide
example : erlaubnisAbs2Erfuellt 30 true false false = false := by decide
example : erlaubnisAbs2Erfuellt 30 true false true = true := by decide
example : erlaubnisAbs2Erfuellt 30 false false false = true := by decide
example : erlaubnisAbs2Erfuellt 7 false false false = true := by decide
example : erlaubnisAbs2Erfuellt 6 false false false = false := by decide
example : erlaubnisAbs2Erfuellt 6 true true true = false := by decide

end AustrianLawLean.VbgFischG
