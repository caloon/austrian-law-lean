/-!
# Kopf des Verfassungsgerichtshofgesetzes 1953 (§ 0 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Verfassungsgerichtshofgesetz 1953 (VfGG, BGBl. Nr. 85/1953, Gesetzesnummer `10000245`): § 0 (`NOR30001678`, Kopfdokument des Gesetzes mit Titel, Fundstellen der
Novellen und Anmerkungen).

Das Kopfdokument enthält keine Rechtsfolge. Modelliert sind nur die im Kopf genannten Fundstellen (Stammfassung, jüngste Novelle in der Fundstellenliste) und der Vermerk „zuletzt geändert durch“; dass die beiden nicht
übereinstimmen, steht unter „Befunde“. Der Kopf ist wie bei `AustrianLawLean.VwGG.Gesetzeskopf` und `AustrianLawLean.MRG.Gesetzeskopf` aufgebaut; er hat keine Einzelnorm und ist deshalb ohne eigenen Paragraphentext zitiert.

Zitate:
* **§ 0 VfGG (Kopfdokument), Titel:** „Verfassungsgerichtshofgesetz 1953 – VfGG“.
* **§ 0 VfGG, Stammfassung:** „StF: BGBl. Nr. 85/1953 (WV)“ (Wiederverlautbarung).
* **§ 0 VfGG, Vermerk im Kopf:** „zuletzt geändert durch BGBl. I Nr. 136/2001“.
* **§ 0 VfGG, jüngste Novelle in der Fundstellenliste:** „BGBl. I Nr. 50/2025 (NR: GP XXVIII RV 129 AB 151 S. 35. BR: 11651 AB 11654 S. 980.)“ (das Informationsfreiheits-Anpassungsgesetz).
* **§ 0 VfGG, Anmerkung 2:** „Der gesetzliche Kurztitel und die Abkürzung wurden mit Wirksamkeit vom 1.1.2002 vergeben (vgl. BGBl. I Nr. 136/2001).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Der Vermerk im Kopf bleibt weit hinter der Fundstellenliste zurück (`vermerk_hinter_liste`):** Der Kopf nennt als jüngste Änderung BGBl. I Nr. 136/2001; die Fundstellenliste im selben Dokument führt danach noch viele Novellen
  bis BGBl. I Nr. 50/2025. Der Vermerk und die Liste im Kopf widersprechen einander also; welche Fassung gilt, ist eine Frage der Pflege des Dokuments im RIS, nicht des Gesetzes.
* **Das Kopfdokument NOR30001678 gilt seit dem 1. 1. 2002:** Der Vermerk stammt also offenbar aus dem Stand der Vergabe des Kurztitels (BGBl. I Nr. 136/2001), die Liste ist später ergänzt worden
  (`vermerk_vor_kurztitel`). Die Ursache liegt in der Pflege des Dokuments im RIS, nicht im Modell.
* **Die Fundstellenliste reicht von 1953 bis 2025 (`kopf_beispiel`):** Stammfassung 85/1953, jüngste Novelle in der Liste 50/2025.
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Nummern und Jahre.

**Annahme:** Die Nummern sind aus der im RIS angezeigten Fundstellenliste gelesen; das Kopfdokument ist nicht hashbar wie ein Paragraph (kein Abschnitt „Text“), der Hash in `stand.json` ist von Hand über den Kopftext gebildet.

## Mutationstest

`tools/mutiere.py`: 14 Mutanten, 14 gültig, 14 getötet, 0 überlebt. Der Satz `vermerk_hinter_liste` hat keinen brechenden Mutanten: Er vergleicht nur die Jahre zweier Konstanten, und jede mutierte Konstante bleibt in der gleichen Ordnung; die Konstanten selbst sichert `kopf_beispiel`.

## Nicht modelliert

* @nicht-modelliert p0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten Fundstellen; die einzelnen Novellen mit ihren Fundstellen im Nationalrat und Bundesrat und die Anmerkungen sind nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 VfGG (Kopf: Stammfassung, Vermerk „zuletzt geändert durch“ gegenüber der Fundstellenliste) | `vermerk_hinter_liste`, `kopf_beispiel`

namespace AustrianLawLean.VfGG.Gesetzeskopf

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 85/1953“): Nummer 85 des Jahres 1953. -/
def stammfassungBgbl : Nat × Nat := (85, 1953)

/-- Der Vermerk im Kopf („zuletzt geändert durch BGBl. I Nr. 136/2001“): Nummer 136 des Jahres 2001. -/
def vermerkZuletztGeaendert : Nat × Nat := (136, 2001)

/-- Die jüngste Novelle in der Fundstellenliste des Kopfes („BGBl. I Nr. 50/2025“): Nummer 50 des Jahres 2025. -/
def juengsteNovelleInListe : Nat × Nat := (50, 2025)

/-- Das Jahr, mit dessen Wirksamkeit der Kurztitel und die Abkürzung vergeben wurden (Anmerkung 2: „1.1.2002“). -/
def kurztitelWirksamJahr : Nat := 2002

/-- Befund (§ 0): Die jüngste Novelle in der Fundstellenliste liegt nach dem Vermerk „zuletzt geändert durch“ (Jahr). -/
theorem vermerk_hinter_liste : vermerkZuletztGeaendert.2 < juengsteNovelleInListe.2 := by decide

/-- Befund (§ 0): Der Vermerk stammt aus dem Jahr vor der Vergabe des Kurztitels (die Anmerkung nennt BGBl. I Nr. 136/2001 als Vergabe). -/
theorem vermerk_vor_kurztitel : vermerkZuletztGeaendert.2 < kurztitelWirksamJahr := by decide

/-- Nicht-Leerheit: Nummern und Jahre. -/
theorem kopf_beispiel :
    stammfassungBgbl = (85, 1953) ∧ vermerkZuletztGeaendert = (136, 2001) ∧ juengsteNovelleInListe = (50, 2025) ∧ kurztitelWirksamJahr = 2002 := by decide

end AustrianLawLean.VfGG.Gesetzeskopf
