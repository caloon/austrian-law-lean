import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Stellen, Verfahrensabschnitte und Verfahrensschritte der StPO (gemeinsame Typen, keine Norm)

Dieses Modul gibt den Verfahrensregeln der StPO ihre Bausteine: wer handelt (`Stelle`), in welchem Abschnitt
(`Verfahrensabschnitt`, `Gerichtsstufe`) und mit welchem Schritt (`Verfahrensschritt`). Die Module der §§ 1 bis 28a rechnen mit
diesen Typen, nie mit Zeichenketten; spätere Ablauf-Diagramme (wie bei der ZPO) können an `Stelle` und `Verfahrensschritt` anknüpfen.
Das Modul enthält keine Norm und beansprucht keine Stelle des Gesetzes.

Der Ergebnistyp `Ausgang` ist der der ZPO-Module (besteht, ausgeschlossen, nicht geregelt, offen), hier für die StPO neu: Schweigt der
Text zu einem Fall, ist das Ergebnis `nichtGeregelt`, nie ‚ausgeschlossen‘ und nie ‚besteht‘.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StPO.Verfahrensstellen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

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
  | oberstergerichtshof
  deriving DecidableEq, Repr

/-- Die Schritte, für die die Module der §§ 1 bis 28a eine Zuständigkeit oder Pflicht rechnen. -/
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
  | anzeigeWeiterleiten
  | verfahrenAbnehmenUndUebertragen
  | verfahrenAnSichZiehen
  | nichtigkeitsbeschwerdeWahrungGesetzes
  deriving DecidableEq, Repr

/-- Der Ergebnistyp der Zuständigkeits- und Pflichtprüfungen: Der Text ordnet die Rechtsfolge an (`besteht`), schließt sie aus
    (`ausgeschlossen`), regelt den Fall nicht (`nichtGeregelt`, kein Umkehrschluss) oder hängt von einer offenen Wertung ab (`offen`). -/
inductive Ausgang where
  | besteht
  | ausgeschlossen
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- `Ausgang` als flacher Ergebnistyp mit dem Offen-Ausgang `Ausgang.offen`. -/
instance : Verfeinerbar Ausgang := Verfeinerbar.flach Ausgang.offen

/-- Eine Wertung, die eine Rechtsfolge **voraussetzt und auslöst** (Befugnis, Pflicht): `ja` ist `besteht`, `nein` ist `ausgeschlossen`,
    `offen` ist `offen`. -/
def Ausgang.vonWertungAusloesend : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Eine Wertung als **notwendige** Bedingung („nur wenn“, „soweit“): `nein` ist `ausgeschlossen`, `ja` und `offen` entscheiden allein nichts
    (`nichtGeregelt` bzw. `offen`). -/
def Ausgang.vonWertungNotwendig : Wertung → Ausgang
  | .ja => .nichtGeregelt
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Eine Wertung als **hinreichende** Voraussetzung einer Pflicht oder Befugnis: `ja` ist `besteht`, `nein` entscheidet nichts (`nichtGeregelt`, kein
    Umkehrschluss), `offen` ist `offen`. -/
def Ausgang.vonWertungHinreichend : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

end AustrianLawLean.StPO.Verfahrensstellen
