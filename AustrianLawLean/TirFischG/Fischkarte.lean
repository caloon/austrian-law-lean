/-!
# Tiroler Fischereigesetz 2020: Tiroler Fischerkarte ab 14 Jahren

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 15. Dezember 2026 (Abruf über den Leser, `RIS-WEB.md`), Gesetzesnummer
20000855, „Gesetz vom 18. November 2020, mit dem die Fischerei in Tirol geregelt wird (Tiroler Fischereigesetz
2020)“, LGBl Nr 3/2021. Der Vorgänger (Tiroler Fischereigesetz 2002) tritt nach dem Gesetz außer Kraft; dieser
Vorgänger ist nicht modelliert.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 16 Abs 2:** „Eine Tiroler Fischerkarte darf nur an Personen ausgestellt werden, die das 14. Lebensjahr
  vollendet haben, und fachlich geeignet im Sinn des Abs. 3 sind.“
* **§ 16 Abs 3 lit a:** Die fachliche Eignung ist durch ein Zeugnis über die mit Erfolg abgelegte Fischerprüfung
  (§ 17) oder Fischereiaufsichtsprüfung (§ 42) nachzuweisen; lit b nennt das Zeugnis einer Prüfung in einem
  anderen Land.
* **§ 17 Abs 5:** Zur Fischerprüfung sind Personen zuzulassen, die „im Jahr der Prüfung das 14. Lebensjahr
  vollenden oder vollendet haben“ (nicht modelliert).
* **§ 32 Abs 1 und 2:** Schonzeiten und Brittelmaße setzt die Landesregierung durch Verordnung fest; das Fangen
  während der Schonzeit oder unter dem Brittelmaß ist nach § 32 Abs 2 verboten. Die Schonzeiten selbst sind hier
  nicht modelliert.

## Rechtsprechung

Kein Rechtssatz des VwGH zu §§ 16, 18 Tiroler Fischereigesetz 2020 gefunden. Die Rechtssätze VwGH Ro 2017/03/0012 und 86/03/0134 betreffen Vorgängerfassungen (Tiroler Fischereigesetze 1925, 1952, 2002) und andere Paragraphen. Die einzige gefundene Entscheidung, LVwG Tirol LVwG-2026/50/0987-4 vom 17. 6. 2026 (ECLI:AT:LVWGTI:2026:LVwG.2026.50.0987.4), betrifft den Nachweis der fachlichen Eignung nach § 16; sie ist kein Höchstgericht und wird hier nicht herangezogen (RIS-Abfragen am 17. 12. 2026).

## Befunde

* **Ausstellung erst ab 14 (`tirolKarteAusstellbar_unter_vierzehn`):** Die Karte setzt nach § 16 Abs 2 das vollendete
  14. Lebensjahr und die fachliche Eignung voraus. Unter 14 gibt es sie im Modell nicht, auch mit Eignung.
* **Eignung als Tatsache:** `geeignet` übernimmt das Modell als Parameter; ob ein Zeugnis nach § 16 Abs 3 vorliegt,
  wird nicht geprüft.
* **Versagung trotz Voraussetzungen (§ 18 Abs 1):** Die Ausstellung ist trotz Vorliegens der Voraussetzungen nach
  § 16 Personen zu versagen, auf die einer der Versagungsgründe des § 18 Abs 1 lit a bis e zutrifft. Das Modell
  übernimmt, ob ein solcher Grund vorliegt, als Tatsache (`versagungsgrund`); die einzelnen Gründe sind nicht
  ausgeführt.
* **Begleitfischen unter 14 (§ 28 Abs 2 lit a):** Personen unter 14 Jahren (und Personen mit physischer oder
  psychischer Einschränkung nach lit b) dürfen mit schriftlicher Zustimmung des Fischereiausübungsberechtigten ohne
  die Voraussetzungen nach § 28 Abs 1 fischen, wenn sie von einer Person begleitet werden, die rechtmäßig fischt.
  Das Modell erfasst nur die Ausstellung der Karte, nicht diese Begleitregel.

**Lesart:** `true` heißt nur: die in § 16 Abs 2 und § 18 Abs 1 geprüften Voraussetzungen liegen vor; Zuständigkeit
(§ 16 Abs 1), Nachweis (§ 16 Abs 3) und Antrag sind nicht geprüft. `versagungsgrund` meint einen Grund, der nach § 18
Abs 1 tatsächlich zur Versagung führt, also einschließlich der Bemessung der Dauer und der Ausnahme im letzten Satz
des Abs 1; diese Bewertung nimmt das Modell nicht vor.

## Nicht modelliert

* § 16 Abs 1, 3 und 4 (Zuständigkeit, Nachweis der Eignung, JAFAT); § 17 (Fischerprüfung, Zulassung ab 14 im Jahr der
  Prüfung); § 18 Abs 1 letzter Satz bis Abs 3 (Dauer und Ausnahme der Versagung, Einziehung); § 28 (Begleitfischen);
  § 32 (Schonzeiten und Brittelmaße, Verordnung).
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 16, 18 (Fischerkarte ab 14) | `tirolKarteAusstellbar`

namespace AustrianLawLean.TirFischG

/-- § 16 Abs 2 und § 18 Abs 1: `true` heißt, dass die hier geprüften Voraussetzungen vorliegen (nicht: dass die Karte
ausgestellt wird; Zuständigkeit, Nachweis und Antrag sind nicht geprüft). Die Tiroler Fischerkarte setzt das vollendete 14. Lebensjahr und fachliche Eignung voraus;
`versagungsgrund` (§ 18 Abs 1, Tatsache) verhindert die Ausstellung trotz Voraussetzungen. `alter` in vollendeten Jahren. -/
def tirolKarteAusstellbar (alter : Nat) (geeignet versagungsgrund : Bool) : Bool :=
  decide (14 ≤ alter) && geeignet && !versagungsgrund

/-- § 16 Abs 2: unter 14 wird keine Karte ausgestellt. -/
theorem tirolKarteAusstellbar_unter_vierzehn (alter : Nat) (g v : Bool) (h : alter < 14) :
    tirolKarteAusstellbar alter g v = false := by
  have h3 : ¬ 14 ≤ alter := by omega
  simp [tirolKarteAusstellbar, h3]

/-- § 16 Abs 2: ab 14 mit fachlicher Eignung und ohne Versagungsgrund wird die Karte ausgestellt. -/
theorem tirolKarteAusstellbar_ab_vierzehn (alter : Nat) (h : 14 ≤ alter) :
    tirolKarteAusstellbar alter true false = true := by
  simp [tirolKarteAusstellbar, h]

/-- § 18 Abs 1: ein Versagungsgrund verhindert die Ausstellung auch ab 14 mit Eignung. -/
theorem tirolKarteAusstellbar_versagt (alter : Nat) (h : 14 ≤ alter) :
    tirolKarteAusstellbar alter true true = false := by
  simp [tirolKarteAusstellbar, h]

example : tirolKarteAusstellbar 13 true false = false := by decide
example : tirolKarteAusstellbar 14 true false = true := by decide
example : tirolKarteAusstellbar 14 false false = false := by decide
example : tirolKarteAusstellbar 14 true true = false := by decide

end AustrianLawLean.TirFischG
