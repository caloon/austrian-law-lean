/-!
# Landes-Polizeistrafrecht: gemeinsamer Rahmen für Geldstrafe und Ersatzfreiheitsstrafe

Gemeinsame Typen für die Strafrahmen dreier Landesgesetze (Module `WLSG`, `StLSG`, `OoePolStG`).
Die Grenzen kommen aus dem Bundesrecht, nicht aus den Landesgesetzen: Die Landesgesetze sagen
Geldstrafen und (teils) Ersatzfreiheitsstrafen; was sie nicht sagen, bestimmt § 16 Abs 2 VStG.

Fassung VStG 1991, Gesetzesnummer 10005770, RIS, Stand 15. Dezember 2026, CC BY 4.0. § 16 Abs 2
(`NOR12063098`, gültig ab 1. Februar 1991):
* **§ 16 Abs 2 VStG:** „Die Ersatzfreiheitsstrafe darf das Höchstmaß der für die
  Verwaltungsübertretung angedrohten Freiheitsstrafe und, wenn keine Freiheitsstrafe angedroht und
  nicht anderes bestimmt ist, zwei Wochen nicht übersteigen. Eine Ersatzfreiheitsstrafe von mehr als
  sechs Wochen ist nicht zulässig.“

Die Aussage, dass ohne angedrohte Freiheitsstrafe zwei Wochen gelten, ist eine Anwendung des § 16 Abs 2 auf
Landesgesetze. Dass das VStG auf Übertretungen nach Landesrecht anzuwenden ist, folgt aus zwei Bundesnormen (RIS,
abgerufen am 16. Dezember 2026, Fassung 16. Dezember 2026):
* **Art I Abs 2 Z 2 EGVG 2008** (`NOR40148193`, Gesetzesnummer 20005871, gültig ab 1. Jänner 2014): „Von den
  Verwaltungsverfahrensgesetzen sind anzuwenden: … 2. das VStG auf das Strafverfahren der Verwaltungsbehörden mit
  Ausnahme der Finanzstrafbehörden des Bundes;“. Die Verwaltungsbehörden der Länder sind keine Finanzstrafbehörden des
  Bundes.
* **§ 10 Abs 1 VStG** (`NOR40095487`, gültig ab 1. Jänner 2008): „Strafart und Strafsatz richten sich nach den
  Verwaltungsvorschriften, soweit in diesem Bundesgesetz nicht anderes bestimmt ist.“ Das VStG bestimmt anderes,
  nämlich in § 16 Abs 2 die Ersatzfreiheitsstrafe.

Damit ist die Anwendbarkeit des VStG auf die Landesverwaltungsübertretungen belegt (am Wortlaut dieser beiden Normen);
Rechtsprechung dazu wurde nicht gesucht. Zwei Landesgesetze verweisen ausdrücklich auf das VStG:
* **§ 5 Abs 5 WLSG** (`LWI40013202`): „§ 33a Verwaltungsstrafgesetz 1991 – VStG, BGBl. Nr. 52/1991, in der Fassung
  BGBl. I Nr. 57/2018, findet auf sämtliche Übertretungen nach diesem Gesetz keine Anwendung.“ Das Landesgesetz nimmt
  damit nur diese eine Bestimmung des VStG aus.
* **§ 1b Abs 3 Z 3 Oö. PolStG** (`LOO40026340`): „die Festnahme von Personen, die sie bei einer Verwaltungsübertretung
  nach § 1a auf frischer Tat betreten, sofern die übrigen Voraussetzungen des § 35 des Verwaltungsstrafgesetzes 1991
  vorliegen, aber kein Organ des öffentlichen Sicherheitsdienstes einschreiten kann.“

Lesart: `essZulaessig` liest § 16 Abs 2 Satz 2 VStG (höchstens sechs Wochen) als auch für Landesgesetze bindend. Ob ein
Landesgesetz nach Art 11 Abs 2 B-VG davon abweichen dürfte, ist nicht modelliert.

Keine Rechtsprechung zu den Strafbestimmungen gefunden (VwGH, 15. Dezember 2026): Suche
„Landes-Sicherheitsgesetz“ nur Rechtssätze ohne Treffer; Suche „Polizeistrafgesetz“ nur Rechtssätze: 24 Treffer,
keiner zur Strafbestimmung des Oö. Polizeistrafgesetzes (VwGH 2002/09/0156 betrifft §§ 58, 60 AVG).
Rechtsprechung des VfGH und Entscheidungen zu den Tatbeständen (nicht modelliert) sind nicht abgefragt.

## Befunde

* `essZulaessig_wochen_iff`: Eine angedrohte Ersatzfreiheitsstrafe von `n` Wochen hält die Obergrenze des
  § 16 Abs 2 Satz 2 VStG genau dann ein, wenn `n ≤ 6`; sechs Wochen ja, sieben nicht (ausgewiesen, entfaltet die
  Definition). Geprüft wird nur diese Obergrenze, nicht der erste Satz (Höchstmaß einer angedrohten
  Freiheitsstrafe, sonst zwei Wochen, wenn nicht anderes bestimmt ist).
* `Ersatz.hoechstWochen_nichtBestimmt`: Ohne Regelung im Landesgesetz sind es zwei Wochen (ausgewiesen; die Anwendbarkeit
  des § 16 Abs 2 VStG auf Landesverwaltungsübertretungen ist oben am Wortlaut von Art I Abs 2 Z 2 EGVG und § 10 Abs 1
  VStG belegt, im Modell aber nicht geprüft).
* Die Sätze `wien_ess_zulaessig`, `stmk_ess_zulaessig`, `oo_ess_zulaessig` und `alle_ess_zulaessig` sind für Zeilen ohne
  eigene Regelung nur unter der Annahme der zwei Wochen nach § 16 Abs 2 Satz 1 VStG erfüllt; echt geprüft sind nur die
  Zeilen mit ausdrücklicher Ersatzfreiheitsstrafe.

## Nicht modelliert

* Die Ersatzfreiheitsstrafe bei Uneinbringlichkeit wird nicht berechnet, nur ihre Höchstdauer.
* Die Bemessung der Strafe innerhalb des Rahmens (§ 19 VStG) steht nicht hier.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 Abs 2 VStG, Art I Abs 2 EGVG, § 10 Abs 1 VStG | `essZulaessig_wochen_iff`, `Ersatz.hoechstWochen_nichtBestimmt`

namespace AustrianLawLean.Landespolizeistrafrecht.Rahmen

/-- Die Ersatzfreiheitsstrafe, die ein Landesgesetz für den Fall der Uneinbringlichkeit einer
Geldstrafe anordnet. -/
inductive Ersatz where
  /-- Das Landesgesetz regelt es nicht: es gilt § 16 Abs 2 VStG (zwei Wochen). -/
  | nichtBestimmt
  /-- Das Landesgesetz droht eine Ersatzfreiheitsstrafe bis zu `n` Wochen an. -/
  | wochen (n : Nat)
  /-- Das Landesgesetz schließt sie aus (§ 4a Abs 3 Steiermärkisches Landes-Sicherheitsgesetz). -/
  | verboten
  deriving DecidableEq, Repr

/-- Höchstdauer in Wochen; `none` heißt: keine Ersatzfreiheitsstrafe. Ausgewiesen: die Zuordnung
folgt unmittelbar aus den Konstruktoren. -/
def Ersatz.hoechstWochen : Ersatz → Option Nat
  | .nichtBestimmt => some 2
  | .wochen n => some n
  | .verboten => none

/-- Ein Strafrahmen einer Verwaltungsübertretung: Geldstrafe in ganzen Euro (Höchstbetrag) und die
Ersatzfreiheitsstrafe. -/
structure Strafrahmen where
  geldstrafeEuro : Nat
  ersatz : Ersatz
  deriving DecidableEq, Repr

/-- § 16 Abs 2 Satz 2 VStG: die Ersatzfreiheitsstrafe übersteigt sechs Wochen nie. Nur diese Obergrenze wird
geprüft, nicht der erste Satz. -/
def Strafrahmen.essZulaessig (r : Strafrahmen) : Bool :=
  match r.ersatz.hoechstWochen with
  | none => true
  | some w => decide (w ≤ 6)

/-- Ausgewiesen: ohne Regelung im Landesgesetz gelten zwei Wochen. -/
theorem Ersatz.hoechstWochen_nichtBestimmt : Ersatz.hoechstWochen .nichtBestimmt = some 2 := rfl

/-- § 16 Abs 2 Satz 2 VStG, beidseitig an der Grenze: sechs Wochen sind zulässig, sieben nicht (ausgewiesen,
entfaltet die Definition `Strafrahmen.essZulaessig`). -/
theorem essZulaessig_wochen_iff (g n : Nat) :
    (Strafrahmen.mk g (.wochen n)).essZulaessig = true ↔ n ≤ 6 := by
  unfold Strafrahmen.essZulaessig Ersatz.hoechstWochen
  simp

/-- Beispiel für die Grenze: sechs Wochen (zulässig) und sieben Wochen (unzulässig). -/
example : (Strafrahmen.mk 700 (.wochen 6)).essZulaessig = true := by decide

example : (Strafrahmen.mk 700 (.wochen 7)).essZulaessig = false := by decide

/-- Beispiel: der Ausschluss ist kein Verstoß gegen § 16 Abs 2 VStG. -/
example : (Strafrahmen.mk 218 .verboten).essZulaessig = true := by decide

end AustrianLawLean.Landespolizeistrafrecht.Rahmen
