import AustrianLawLean.Grundlagen.Wertung

/-!
# Wertsicherung mit vorverlegter Indexzahl in Dauerschuldverhältnissen (§ 879a ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 879a (`NOR40274259`). Wann die Bestimmung in Kraft getreten ist und auf welche Verträge sie anzuwenden ist, wurde nicht abgefragt.

Zitat:
* **§ 879a ABGB:** „Bei Wertsicherungsvereinbarungen für Dauerschuldverhältnisse ist bei der Beurteilung der Frage, ob durch Bezugnahme auf eine vor dem Vertragsabschlusszeitpunkt liegende Indexzahl eine gröbliche Benachteiligung nach § 879 Abs. 3 vorliegt, neben dem zeitlichen Abstand auch zu berücksichtigen, ob wegen einer Vielzahl gleichartiger Verträge eine parallel laufende Wertsicherung all dieser Verträge zweckmäßig ist. Von einer gröblichen Benachteiligung nach § 879 Abs. 3 ist jedenfalls dann nicht auszugehen, wenn wegen zwingender gesetzlicher Vorgaben die bis zum Vertragsabschlusszeitpunkt verstrichene Zeit bei der Entgeltbemessung nicht berücksichtigt werden konnte.“

Quelle des Zitats: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 14. 12. 2026: `ris.py judikatur "ABGB §879a"` (Justiz, 2 Treffer, beide mit Text gelesen). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0142805** (`ECLI:AT:OGH0002:2026:RS0142805`, 1 Entscheidung, 2026): »Eine in sachlicher Hinsicht rechtfertigungsbedürftige Benachteiligung des Mieters aufgrund einer „Vordatierung“ des Basismonats für die Wertsicherung kann nur dann vorliegen, wenn der festgelegte Ausgangsmonat so weit vor dem Vertragsabschlusszeitpunkt liegt, dass es zu einer ins Gewicht fallenden (verdeckten) Verschiebung des zwischen den Vertragsparteien vereinbarten Äquivalenzverhältnisses kommt«. Das ist die Abwägung des Satzes 1; das Modell nennt sie `abzuwaegen` und entscheidet nicht.
* **OGH RS0016914** (`ECLI:AT:OGH0002:1983:RS0016914`, 180 Entscheidungen, zuletzt 2026): »Durch die Bestimmung des § 879 Abs 3 ABGB wurde eine objektive Äquivalenzstörung und "verdünnte Willensfreiheit" berücksichtigendes bewegliches System geschaffen.« Das bestätigt, dass die gröbliche Benachteiligung eine Abwägung bleibt.

## Spannungen

* Satz 1 sagt, neben dem zeitlichen Abstand sei die Zweckmäßigkeit einer parallelen Wertsicherung zu berücksichtigen; wie groß ein Abstand sein darf, sagt weder der Wortlaut noch RS0142805 in Zahlen (‚so weit vor dem Vertragsabschlusszeitpunkt‘, ‚ins Gewicht fallend‘). Das Modell hat keine Schwelle; `abstandMonate` ist nur Eingabe.
* Satz 2 sagt „jedenfalls“ keine gröbliche Benachteiligung bei zwingenden gesetzlichen Vorgaben; das Modell gibt ihn vor Satz 1.

## Befunde

* **§ 879a Satz 2: Bei zwingenden gesetzlichen Vorgaben ist in einem erfassten Fall jedenfalls keine gröbliche Benachteiligung anzunehmen, gleich wie Abstand und Zweckmäßigkeit stehen (`satz2_vor_satz1`).**
* **§ 879a Satz 1: Ohne zwingende gesetzliche Vorgabe ist abzuwägen, nicht entschieden (`satz1_abzuwaegen`).**
* **Außerhalb von Dauerschuldverhältnissen oder ohne vorverlegte Indexzahl trifft § 879a keine Aussage; auch zwingende Vorgaben ändern das nicht (`ausserhalb_nicht_erfasst`).**
* **Nicht-Leerheit:** `wertsicherung_beispiele` (alle drei Ausgänge).

**Annahmen:** (1) Ob ein Dauerschuldverhältnis vorliegt, ob die Indexzahl vor dem Vertragsabschlusszeitpunkt liegt und ob zwingende gesetzliche Vorgaben die Berücksichtigung der Zeit ausschlossen, sind Tatsachen und Eingaben. (2) Die Zweckmäßigkeit einer parallelen Wertsicherung ist eine Wertung (`ja`, `nein`, `offen`). (3) Das Modell entscheidet die gröbliche Benachteiligung nach § 879 Abs 3 nie selbst; es sagt nur, ob § 879a eine Aussage trifft.

## Nicht modelliert

* Die gröbliche Benachteiligung nach § 879 Abs 3 selbst (siehe Grundlagen Abwaegung und KSchG Klauseln), die Höhe der Wertsicherung, die Berechnung der Indexzahl, die Frage, welche Verträge erfasst sind (Inkrafttreten nicht geprüft).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 879a ABGB, OGH RS0142805, RS0016914 | `satz2_vor_satz1`, `satz1_abzuwaegen`, `ausserhalb_nicht_erfasst`

namespace AustrianLawLean.ABGB.Wertsicherung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Wertsicherung mit vorverlegter Indexzahl (§ 879a ABGB) -/

/-- Die Lage einer Wertsicherungsvereinbarung nach § 879a. Keine Voreinstellungen. -/
structure Lage where
  /-- Die Wertsicherung gehört zu einem Dauerschuldverhältnis. -/
  dauerschuldverhaeltnis : Bool
  /-- Die Wertsicherung nimmt Bezug auf eine vor dem Vertragsabschlusszeitpunkt liegende Indexzahl. -/
  indexzahlVorVertragsabschluss : Bool
  /-- Zeitlicher Abstand zwischen der Indexzahl und dem Vertragsabschluss in Monaten (Eingabe für die Abwägung). -/
  abstandMonate : Nat
  /-- Wegen einer Vielzahl gleichartiger Verträge ist eine parallel laufende Wertsicherung all dieser Verträge zweckmäßig (Wertung). -/
  parallelWertsicherungZweckmaessig : Wertung
  /-- Wegen zwingender gesetzlicher Vorgaben konnte die bis zum Vertragsabschluss verstrichene Zeit bei der Entgeltbemessung nicht
      berücksichtigt werden. -/
  zeitGesetzlichNichtBeruecksichtigbar : Bool
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach § 879a. Das Modell entscheidet die gröbliche Benachteiligung nach § 879 Abs 3 nie selbst, denn § 879a nennt nur,
    was zu berücksichtigen ist (Satz 1) oder wann sie jedenfalls nicht vorliegt (Satz 2). -/
inductive Ausgang where
  /-- § 879a ist nicht anwendbar (kein Dauerschuldverhältnis oder keine vorverlegte Indexzahl). -/
  | nichtErfasst
  /-- Satz 2: Von einer gröblichen Benachteiligung nach § 879 Abs 3 ist jedenfalls nicht auszugehen. -/
  | jedenfallsKeineGroebliche
  /-- Satz 1: Neben dem zeitlichen Abstand ist die Zweckmäßigkeit einer parallelen Wertsicherung zu berücksichtigen; die Entscheidung
      trifft die Abwägung nach § 879 Abs 3, nicht diese Bestimmung. -/
  | abzuwaegen
  deriving DecidableEq, Repr

/-- § 879a: Für Wertsicherungen in Dauerschuldverhältnissen mit vorverlegter Indexzahl gilt Satz 2 (jedenfalls keine gröbliche
    Benachteiligung bei zwingenden gesetzlichen Vorgaben) vor Satz 1 (Berücksichtigung des Abstands und der Zweckmäßigkeit). -/
def Lage.ausgang (l : Lage) : Ausgang :=
  if !(l.dauerschuldverhaeltnis && l.indexzahlVorVertragsabschluss) then .nichtErfasst
  else if l.zeitGesetzlichNichtBeruecksichtigbar then .jedenfallsKeineGroebliche
  else .abzuwaegen

/-- **Befund (§ 879a Satz 2):** Bei zwingenden gesetzlichen Vorgaben ist in einem erfassten Fall jedenfalls keine gröbliche Benachteiligung
    anzunehmen, gleich wie Abstand und Zweckmäßigkeit stehen. -/
theorem satz2_vor_satz1 (m : Nat) (w : Wertung) :
    (Lage.mk true true m w true).ausgang = .jedenfallsKeineGroebliche := by
  simp [Lage.ausgang]

/-- **Befund (§ 879a Satz 1):** Ohne zwingende gesetzliche Vorgabe ist abzuwägen, nicht entschieden. -/
theorem satz1_abzuwaegen (m : Nat) (w : Wertung) : (Lage.mk true true m w false).ausgang = .abzuwaegen := by
  simp [Lage.ausgang]

/-- **Befund (§ 879a):** Außerhalb von Dauerschuldverhältnissen oder ohne vorverlegte Indexzahl trifft § 879a keine Aussage; auch
    zwingende Vorgaben ändern daran nichts (kein ‚jedenfalls keine gröbliche Benachteiligung‘). -/
theorem ausserhalb_nicht_erfasst (d i : Bool) (h : (d && i) = false) (m : Nat) (w : Wertung) (z : Bool) :
    (Lage.mk d i m w z).ausgang = .nichtErfasst := by
  simp [Lage.ausgang, h]

/-- Beispiele (alle Ausgänge). -/
theorem wertsicherung_beispiele :
    (Lage.mk true true 14 .ja false).ausgang = .abzuwaegen ∧ (Lage.mk true true 14 .nein true).ausgang = .jedenfallsKeineGroebliche ∧
    (Lage.mk false true 14 .ja true).ausgang = .nichtErfasst ∧ (Lage.mk true false 0 .offen false).ausgang = .nichtErfasst := by
  decide

end AustrianLawLean.ABGB.Wertsicherung
