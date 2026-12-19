import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Stellen, Verfahrensabschnitte und Verfahrensschritte der StPO (gemeinsame Typen, keine Norm)

Dieses Modul gibt den Verfahrensregeln der StPO ihre Bausteine: wer handelt (`Stelle`), in welchem Abschnitt
(`Verfahrensabschnitt`, `Gerichtsstufe`) und mit welchem Schritt (`Verfahrensschritt`). Die Module der §§ 1 bis 28a rechnen mit
diesen Typen, nie mit Zeichenketten; spätere Ablauf-Diagramme (wie bei der ZPO) können an `Stelle` und `Verfahrensschritt` anknüpfen.
Das Modul enthält keine Norm und beansprucht keine Stelle des Gesetzes.

Der Ergebnistyp ist `ZPO.Prozessfaehigkeit.Ausgang` (besteht, ausgeschlossen, nicht geregelt, offen), derselbe wie in den ZPO- und GmbHG-Modulen; die StPO
definiert keinen eigenen. Schweigt der Text zu einem Fall, ist das Ergebnis ‚nicht geregelt‘, nie ‚ausgeschlossen‘ und nie ‚besteht‘. Die drei Bausteine
`vonWertungAusloesend`, `vonWertungNotwendig` und `vonWertungHinreichend` übersetzen eine `Wertung` in diesen Ausgang.

Abgrenzung zu `StPO.Beendigung`: Dort bezeichnen `Beendigung.Ausgang` den Ausgang des Ermittlungsverfahrens (Einstellung, Diversion, Weiterverfolgung) und
`Beendigung.Gericht` den Spruchkörper des Landesgerichts oder das Bezirksgericht (für Rechtsmittelfristen); beide sind andere Begriffe als `Gerichtsstufe` und
`Verfahrensschritt` hier. Die Brücke steht in `StPO.Staatsanwaltschaft` (`beendigungsSchritt`, `gerichtsstufeVon`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StPO.Verfahrensstellen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Stellen, die im Strafverfahren handeln oder zuständig sind. -/
inductive Stelle where
  | kriminalpolizei
  | staatsanwaltschaft
  /-- Die Zentrale Staatsanwaltschaft zur Verfolgung von Wirtschaftsstrafsachen und Korruption (WKStA). -/
  | wksta
  | oberstaatsanwaltschaft
  | generalprokuratur
  | gericht
  | bundesministerJustiz
  | rechtsschutzbeauftragter
  deriving DecidableEq, Repr

/-- Der Abschnitt des Verfahrens. -/
inductive Verfahrensabschnitt where
  | ermittlungsverfahren
  | hauptverfahren
  | rechtsmittelverfahren
  deriving DecidableEq, Repr

/-- Die Stufe des Gerichts. -/
inductive Gerichtsstufe where
  | bezirksgericht
  | landesgericht
  | oberlandesgericht
  | obersterGerichtshof
  deriving DecidableEq, Repr

/-- Die Schritte, für die die Module der §§ 1 bis 28a eine Zuständigkeit oder Pflicht rechnen: Leitung und Anklage, Rücktritt und Einstellung (§ 20),
    Rechtshilfe, Aufsicht, Beteiligung und Übernahme (§§ 20, 21), die dringenden Anordnungen und die Abtretung (§ 25a). Die Schritte der Abnahme,
    des An-sich-Ziehens und der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes sind eigene Funktionen der Module `StPO.Wirtschaftsstaatsanwaltschaft`,
    `StPO.ZustaendigkeitStaatsanwaltschaft` und `StPO.Wahrung`, keine Schritte dieses Typs. -/
inductive Verfahrensschritt where
  | ermittlungsverfahrenLeiten
  | anklageErheben
  | ruecktrittVonVerfolgung
  | einstellen
  | rechtshilfeErledigen
  | aufsichtFuehren
  | unmittelbarBeteiligen
  | aufgabenUebernehmen
  | dringendeAnordnungenTreffen
  | abtreten
  deriving DecidableEq, Repr

/-- Eine Wertung, die eine Rechtsfolge **voraussetzt und auslöst** (Befugnis, Pflicht): `ja` ist `besteht`, `nein` ist `ausgeschlossen`,
    `offen` ist `offen`. -/
def vonWertungAusloesend : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Eine Wertung als **notwendige** Bedingung („nur wenn“, „soweit“): `nein` ist `ausgeschlossen`, `ja` und `offen` entscheiden allein nichts
    (`nichtGeregelt` bzw. `offen`). -/
def vonWertungNotwendig : Wertung → Ausgang
  | .ja => .nichtGeregelt
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Eine Wertung als **hinreichende** Voraussetzung einer Pflicht oder Befugnis: `ja` ist `besteht`, `nein` entscheidet nichts (`nichtGeregelt`, kein
    Umkehrschluss), `offen` ist `offen`. -/
def vonWertungHinreichend : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

end AustrianLawLean.StPO.Verfahrensstellen
