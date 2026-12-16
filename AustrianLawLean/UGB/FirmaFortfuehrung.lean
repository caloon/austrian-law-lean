/-!
# Firma: Fortführung bei Namensänderung, Erwerb und Gesellschafterwechsel, Verbot der Leerübertragung (§§ 21 bis 24 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 21 (`NOR40069793`), § 22 (`NOR40069794`), § 23 (`NOR40069795`), § 24 (`NOR40069796`).

Zitate:
* **§ 21 UGB:**
  * § 21: „Wird der Name einer in der Firma genannten Person geändert, so kann die bisherige Firma fortgeführt werden.“
* **§ 22 UGB:**
  * § 22 Abs 1: „Wer ein bestehendes Unternehmen unter Lebenden oder von Todes wegen erwirbt, darf für das Unternehmen die bisherige Firma, auch wenn sie den Namen des bisherigen Unternehmers enthält, mit oder ohne Beifügung eines das Nachfolgeverhältnis andeutenden Zusatzes fortführen, wenn der bisherige Unternehmer oder dessen Erben in die Fortführung der Firma ausdrücklich einwilligen.“
  * § 22 Abs 2: „Wird das Unternehmen auf Grund eines Nießbrauchs, eines Pachtvertrags oder eines ähnlichen Verhältnisses übernommen, so finden diese Vorschriften entsprechende Anwendung.“
* **§ 23 UGB:**
  * § 23: „Die Firma kann nicht ohne das Unternehmen, für das sie geführt wird, veräußert werden.“
* **§ 24 UGB:**
  * § 24 Abs 1: „Tritt ein neuer Gesellschafter in eine Gesellschaft ein oder scheidet ein Gesellschafter aus einer solchen aus, so kann ungeachtet dieser Veränderung die bisherige Firma fortgeführt werden.“
  * § 24 Abs 2: „Bei Ausscheiden eines Gesellschafters, dessen Name in der Firma enthalten ist, bedarf es zur Fortführung der Firma der ausdrücklichen Einwilligung des Gesellschafters oder seiner Erben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 21 (0 Treffer), § 22 (0 Treffer), § 23 (0 Treffer), § 24 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen gibt es im
Zwischenspeicher keinen Rechtssatz. Der Rechtssatz OGH **RS0049246** (6Ob132/07s u. a., 2007-09-13), den die Abfrage zu § 19 liefert, betrifft die Fortführung nach den §§ 22 und 24 (GmbH & Co KG, Hinweis auf die
GmbH als einzigen Komplementär); er ist im Modul `Firma` eingeordnet und hier nicht modelliert.

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 22 Abs 1 verlangt die ausdrückliche Einwilligung des bisherigen Unternehmers oder seiner Erben zur Fortführung „auch wenn sie den Namen des bisherigen Unternehmers enthält“. Ob die Einwilligung auch
  nötig ist, wenn die Firma den Namen nicht enthält, sagt der Text nicht eindeutig: Nach dem Satzbau („wenn … einwilligen“) ist sie stets nötig, nach dem Zweck (Schutz des Namens) nur bei Namen in der Firma.
  Das Modell gibt für diesen Fall `offen` (`fortfuehrungErwerb`, `erwerb_lesarten_ohne_name`).
* § 24 Abs 1 sagt „kann … fortgeführt werden“ und Abs 2 verlangt für Namensgeber die Einwilligung; was bei fehlender Einwilligung des ausgeschiedenen Namensgebers gilt, sagt Abs 2 selbst („bedarf es“: ohne
  Einwilligung keine Fortführung); das Modell gibt dort `nichtBefugt`.
* § 21 spricht von „einer in der Firma genannten Person“; ob die Namensänderung auch die Namensänderung eines Gesellschafters ohne Mitwirkung der Gesellschaft (etwa Heirat) umfasst, ist hier nicht
  unterschieden: jede Änderung des Namens genügt.

## Befunde

* **Namensänderung (§ 21; `namensaenderung_beispiele`):** Die bisherige Firma kann fortgeführt werden; ohne Namensänderung sagt § 21 nichts.
* **Unternehmenserwerb (§ 22; `erwerb_beispiele`):** Erwerb unter Lebenden, von Todes wegen und Übernahme auf Grund eines Nutzungsverhältnisses (Nießbrauch, Pacht, ähnliches) führen zur Fortführungsbefugnis, wenn
  die ausdrückliche Einwilligung vorliegt. Andere Erwerbsgründe ohne Unternehmenserwerb regelt § 22 nicht.
* **Leerübertragung (§ 23; `leeruebertragung_verboten`):** Die Firma kann nicht ohne das Unternehmen veräußert werden; mit dem Unternehmen sagt § 23 nichts über die Zulässigkeit (die Veräußerung folgt § 22).
* **Gesellschafterwechsel (§ 24; `gesellschafterwechsel_beispiele`):** Eintritt oder Ausscheiden ändern die Fortführbarkeit nicht; nur der ausscheidende Namensgeber (oder seine Erben) muss einwilligen.

**Annahmen:**
* Die Einwilligung ist „ausdrücklich“ erteilt, wenn der Aufrufer es angibt; wie sie zu erklären ist, ist nicht modelliert.
* Das Ausscheiden eines Gesellschafters betrifft Gesellschaften mit Namen von Gesellschaftern in der Firma (`nameInFirma`).

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, nach der Überarbeitung nach dem Review, dieses Modul): 23 Mutanten, 22 gültig, 22 getötet, 0 überlebt, 1 ungültig (Fehler in einer Definition).
* Keine Überlebenden, keine Sätze ohne brechenden Mutanten, keine Definitionen ohne Killer.

## Nicht modelliert

* Die Zusätze bei der Fortführung nach § 22 („mit oder ohne Beifügung eines das Nachfolgeverhältnis andeutenden Zusatzes“): Beide Wege sind erlaubt; es gibt keine Rechenregel.
* Die Wirkung der Fortführung auf die Haftung des Erwerbers (§ 38; siehe `UnternehmensuebergangHaftung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21 bis 24 UGB (Fortführung der Firma bei Namensänderung, Erwerb und Gesellschafterwechsel; keine Rechtsprechung gefunden) | `namensaenderung_beispiele`, `erwerb_beispiele`, `erwerb_lesarten_ohne_name`, `leeruebertragung_verboten`, `gesellschafterwechsel_beispiele`

namespace AustrianLawLean.UGB.FirmaFortfuehrung

/-- Ob die Fortführung der Firma zulässig ist. -/
inductive Fortfuehrung where
  /-- Die Fortführung ist nach der Vorschrift zulässig („kann“, „darf“). -/
  | befugt
  /-- Die Vorschrift verlangt eine Einwilligung, und sie fehlt (§ 24 Abs 2: „bedarf es“). -/
  | nichtBefugt
  /-- Die Vorschrift gibt dazu keine Befugnis oder sagt nichts. -/
  | keineAussageDerNorm
  /-- Hängt davon ab, welche Lesart gilt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 21: Wird der Name einer in der Firma genannten Person geändert, kann die bisherige Firma fortgeführt werden (`befugt`); ohne Namensänderung sagt § 21 nichts.
    @key p21/t1 -/
def fortfuehrungNamensaenderung (namensaenderung : Bool) : Fortfuehrung :=
  if namensaenderung then .befugt else .keineAussageDerNorm

/-- Gründe, aus denen jemand ein Unternehmen übernimmt (§ 22). -/
inductive Erwerbsgrund where
  /-- Erwerb unter Lebenden (Abs 1). -/
  | unterLebenden
  /-- Erwerb von Todes wegen (Abs 1). -/
  | vonTodesWegen
  /-- Übernahme auf Grund eines Nießbrauchs, Pachtvertrags oder eines ähnlichen Verhältnisses (Abs 2). -/
  | nutzungsverhaeltnis
  /-- Jeder andere Grund (kein Erwerb eines bestehenden Unternehmens). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 22: Wer ein bestehendes Unternehmen erwirbt (Abs 1) oder auf Grund eines Nutzungsverhältnisses übernimmt (Abs 2: sinngemäß), darf die bisherige Firma fortführen, wenn der bisherige Unternehmer oder
    dessen Erben ausdrücklich einwilligen. Bei fehlender Einwilligung: Enthält die Firma den Namen des bisherigen Unternehmers, besteht die Befugnis nicht (`keineAussageDerNorm`, § 22 gibt sie nur bei
    Einwilligung); enthält sie ihn nicht, ist die Lesart offen (siehe Spannungen).
    @key p22/abs1
    @key p22/abs2 -/
def fortfuehrungErwerb (grund : Erwerbsgrund) (ausdruecklicheEinwilligung nameImFirmaEnthalten : Bool) : Fortfuehrung :=
  match grund with
  | .sonstiger => .keineAussageDerNorm
  | _ =>
    if ausdruecklicheEinwilligung then .befugt
    else if nameImFirmaEnthalten then .keineAussageDerNorm
    else .offen

/-- § 23: Die Firma kann nicht ohne das Unternehmen, für das sie geführt wird, veräußert werden (`some false`); mit dem Unternehmen sagt § 23 nichts über die Zulässigkeit (`none`).
    @key p23/t1 -/
def firmaVeraeusserbar (mitUnternehmen : Bool) : Option Bool :=
  if mitUnternehmen then none else some false

/-- § 24 Abs 1: Beim Eintritt oder Ausscheiden eines Gesellschafters kann die bisherige Firma fortgeführt werden. § 24 Abs 2: Scheidet ein Gesellschafter aus, dessen Name in der Firma enthalten ist,
    bedarf es der ausdrücklichen Einwilligung des Gesellschafters oder seiner Erben.
    @key p24/abs1
    @key p24/abs2 -/
def fortfuehrungGesellschafterwechsel (ausgeschieden nameInFirma einwilligung : Bool) : Fortfuehrung :=
  if ausgeschieden && nameInFirma then (if einwilligung then .befugt else .nichtBefugt) else .befugt

/-! ## Sätze -/

/-- Namensänderung: Fortführung möglich; ohne Änderung sagt § 21 nichts (kein „nicht fortführbar“). -/
theorem namensaenderung_beispiele :
    fortfuehrungNamensaenderung true = .befugt ∧ fortfuehrungNamensaenderung false = .keineAussageDerNorm := by decide

/-- Erwerb: Mit Einwilligung befugt (Lebende, Erbfall, Nutzungsverhältnis); ohne Einwilligung bei Namen in der Firma keine Befugnis; sonstige Gründe regelt § 22 nicht. -/
theorem erwerb_beispiele :
    fortfuehrungErwerb .unterLebenden true true = .befugt ∧ fortfuehrungErwerb .vonTodesWegen true true = .befugt ∧
    fortfuehrungErwerb .nutzungsverhaeltnis true true = .befugt ∧ fortfuehrungErwerb .unterLebenden false true = .keineAussageDerNorm ∧
    fortfuehrungErwerb .nutzungsverhaeltnis false true = .keineAussageDerNorm ∧ fortfuehrungErwerb .sonstiger true true = .keineAussageDerNorm := by decide

/-- Beide Lesarten ohne Namen in der Firma: ohne Einwilligung `offen` (Wortlaut: nötig; Zweck: nicht nötig); mit Einwilligung befugt. -/
theorem erwerb_lesarten_ohne_name :
    fortfuehrungErwerb .unterLebenden false false = .offen ∧ fortfuehrungErwerb .vonTodesWegen false false = .offen ∧
    fortfuehrungErwerb .unterLebenden true false = .befugt := by decide

/-- Verbot der Leerübertragung: ohne Unternehmen nicht veräußerbar; mit dem Unternehmen keine Aussage. -/
theorem leeruebertragung_verboten : firmaVeraeusserbar false = some false ∧ firmaVeraeusserbar true = none := by decide

/-- Gesellschafterwechsel: Fortführung möglich; scheidet der Namensgeber aus, nur mit Einwilligung (ohne: `nichtBefugt`); scheidet ein anderer aus oder tritt jemand ein, ohne Einwilligung befugt. -/
theorem gesellschafterwechsel_beispiele :
    fortfuehrungGesellschafterwechsel true true true = .befugt ∧ fortfuehrungGesellschafterwechsel true true false = .nichtBefugt ∧
    fortfuehrungGesellschafterwechsel true false false = .befugt ∧ fortfuehrungGesellschafterwechsel false true false = .befugt ∧
    fortfuehrungGesellschafterwechsel false false false = .befugt := by decide

end AustrianLawLean.UGB.FirmaFortfuehrung
