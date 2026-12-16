/-!
# Kopf des Verwaltungsgerichtshofgesetzes 1985 (§ 0 VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Verwaltungsgerichtshofgesetz 1985 (VwGG, BGBl. Nr. 10/1985,
Gesetzesnummer `10000795`): § 0 (`NOR40263266`, Kopfdokument des Gesetzes mit Titel, Fundstellen der Novellen und Inhaltsübersicht).

Das Kopfdokument enthält keine Rechtsfolge. Modelliert sind nur die im Kopf genannten Fundstellen (Stammfassung, jüngste Novelle in der
Fundstellenliste) und der Vermerk „zuletzt geändert durch“; dass die beiden nicht übereinstimmen, steht unter „Befunde“. Der Kopf ist wie
bei `AustrianLawLean.MRG.Gesetzeskopf` aufgebaut; er hat keine Einzelnorm und ist deshalb ohne eigenen Paragraphentext zitiert.

Zitate:
* **§ 0 VwGG (Kopfdokument), Titel:** „Verwaltungsgerichtshofgesetz 1985 – VwGG“.
* **§ 0 VwGG, Stammfassung:** „StF: BGBl. Nr. 10/1985 (WV) idF BGBl. I Nr. 194/1999 (DFB)“ (Wiederverlautbarung).
* **§ 0 VwGG, Vermerk im Kopf:** „zuletzt geändert durch BGBl. I Nr. 88/2024“.
* **§ 0 VwGG, jüngste Novelle in der Fundstellenliste:** „BGBl. I Nr. 50/2025 (NR: GP XXVIII RV 129 AB 151 S. 35. BR: 11651 AB 11654 S. 980.)“
  (das Informationsfreiheits-Anpassungsgesetz).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Der Vermerk im Kopf bleibt hinter der Fundstellenliste zurück (`vermerk_hinter_liste`):** Der Kopf nennt als jüngste Änderung
  BGBl. I Nr. 88/2024, die Fundstellenliste im selben Dokument führt danach noch BGBl. I Nr. 20/2025 und Nr. 50/2025. Der Vermerk
  und die Liste im Kopf widersprechen einander also; welche Fassung gilt, ist eine Frage der Pflege des Dokuments im RIS, nicht des Gesetzes
  (die Einzelparagraphen, etwa § 24a und § 79 Abs 29, führen die Novelle 50/2025).
* **Das Kopfdokument NOR40263266 trägt selbst das Dokumentdatum 19. 7. 2024** (Kopfzeile: „BG § 0 19.07.2024“). Das erklärt, warum der
  Vermerk bei 88/2024 stehen bleibt, während die Fundstellenliste desselben Dokuments und die Einzelparagraphen schon neuere Novellen
  nennen: Der Vermerk stammt aus dem Stand vom 19. 7. 2024, die Liste ist später ergänzt worden. Die Ursache liegt in der Pflege des
  Dokuments im RIS, nicht im Modell.
* **Die Fundstellenliste reicht von 1985 bis 2025 (`kopf_beispiel`):** Stammfassung 10/1985, jüngste Novelle in der Liste 50/2025.
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Nummern und Jahre.

**Annahme:** Die Nummern sind aus der im RIS angezeigten Fundstellenliste gelesen; das Kopfdokument ist nicht hashbar wie ein Paragraph
(kein Abschnitt „Text“), der Hash in `stand.json` ist von Hand über die Kopfzeile gebildet.

## Mutationstest

Werkzeug `tools/mutiere.py` (am 16. Dezember 2026): 12 Mutanten, 12 gültig, 12 getötet, 0 überlebt. Das Modul enthält nur Konstanten und die
Sätze `vermerk_hinter_liste` und `kopf_beispiel`.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten Fundstellen; die einzelnen Novellen mit ihren Fundstellen im Nationalrat und Bundesrat und die Inhaltsübersicht sind nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 VwGG (Kopf: Stammfassung, Vermerk „zuletzt geändert durch“ gegenüber der Fundstellenliste) | `vermerk_hinter_liste`, `kopf_beispiel`

namespace AustrianLawLean.VwGG.Gesetzeskopf

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 10/1985“): Nummer 10 des Jahres 1985. -/
def stammfassungBgbl : Nat × Nat := (10, 1985)

/-- Der Vermerk im Kopf („zuletzt geändert durch BGBl. I Nr. 88/2024“): Nummer 88 des Jahres 2024. -/
def vermerkZuletztGeaendert : Nat × Nat := (88, 2024)

/-- Die jüngste Novelle in der Fundstellenliste des Kopfes („BGBl. I Nr. 50/2025“): Nummer 50 des Jahres 2025. -/
def juengsteNovelleInListe : Nat × Nat := (50, 2025)

/-- Befund (§ 0): Die jüngste Novelle in der Fundstellenliste liegt nach dem Vermerk „zuletzt geändert durch“ (Jahr). -/
theorem vermerk_hinter_liste : vermerkZuletztGeaendert.2 < juengsteNovelleInListe.2 := by decide

/-- Nicht-Leerheit: Nummern und Jahre. -/
theorem kopf_beispiel :
    stammfassungBgbl = (10, 1985) ∧ vermerkZuletztGeaendert = (88, 2024) ∧ juengsteNovelleInListe = (50, 2025) := by decide

end AustrianLawLean.VwGG.Gesetzeskopf
