import AustrianLawLean.Grundlagen.Wertung

/-!
# Wirkung des Vergleichs: Umfang, Bürgen und Pfänder, Schiedsvertrag (§§ 1389 bis 1391 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1389 (`NOR12019134`, Überschrift „Umfang des Vergleiches“), § 1390 (`NOR12019135`, Überschrift „Wirkung in Rücksicht der Nebenverbindlichkeiten“), § 1391 (`NOR12019136`). Begriff und Gültigkeit des Vergleichs stehen in den Modulen ABGB.Vergleich und ABGB.VergleichGueltigkeit.

Zitate:
* **§ 1389 ABGB:** „Ein Vergleich, welcher über eine besondere Streitigkeit geschlossen worden ist, erstreckt sich nicht auf andere Fälle. Selbst allgemeine, auf alle Streitigkeiten überhaupt lautende Vergleiche sind auf solche Rechte nicht anwendbar, die geflissentlich verheimlichet worden sind, oder auf welche die sich vergleichenden Parteyen nicht denken konnten.“
* **§ 1390 ABGB:** „Bürgen und Pfänder, welche zur Sicherheit des ganzen noch streitigen Rechtes gegeben worden sind, haften auch für den Theil, der durch den Vergleich bestimmt worden ist. Doch bleiben dem Bürgen und einem dritten Verpfänder, welche dem Vergleiche nicht beygestimmt haben, alle Einwendungen gegen den Gläubiger vorbehalten, welche ohne geschlossenen Vergleich der Forderung hätten entgegengesetzt werden können.“
* **§ 1391 ABGB:** „Der Vertrag, wodurch Parteyen zur Entscheidung streitiger Rechte einen Schiedsrichter bestellen, erhält seine Bestimmung in der Gerichtsordnung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §1389" --text --anzahl 10`: 25 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1390: 1 Treffer, zu § 1391: 1 Treffer (nur ein Hinweis auf §§ 577 ff ZPO, RS0102945), jeweils gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0032453** (`ECLI:AT:OGH0002:1957:RS0032453`, 1 Ob 466/57 und weitere, zuletzt 5 Ob 30/26m): »Der allgemeine Vergleich erstreckt sich auch auf Fälle, an die die Parteien nicht gedacht haben, aber nicht auf solche, an die sie nicht denken konnten.« Siehe Wortlautfragen.
* **OGH RS0032589** (`ECLI:AT:OGH0002:1969:RS0032589`, zuletzt 5 Ob 30/26m): »Ein Vergleich anlässlich der Auflösung eines Dauervertragsverhältnisses wirkt im Zweifel bezüglich aller daraus entspringenden gegenseitigen Forderungen.« **RS0032478** (`ECLI:AT:OGH0002:1962:RS0032478`, zuletzt 1 Ob 99/22y): Ein anlässlich einer Ehescheidung abgeschlossener Vergleich erledige im Zweifel alle aus dem Eheverhältnis entspringenden, den Parteien bekannten Ansprüche.
* **OGH RS0017954** (`ECLI:AT:OGH0002:1983:RS0017954`, zuletzt 5 Ob 30/26m): »Der übereinstimmend erklärte Parteiwille entscheidet, was die Streitteile als Gegenstand der Streitbereinigung angenommen haben.« **RS0014696** (`ECLI:AT:OGH0002:1974:RS0014696`): Vergleiche seien als Verkehrsgeschäfte nach der Vertrauenstheorie auszulegen. Nicht modelliert.
* **OGH RS0032504** (`ECLI:AT:OGH0002:1977:RS0032504`, zuletzt 5 Ob 144/18i): Wer ein Recht nach Abschluss eines allgemeinen Vergleiches geltend macht, sei im Bestreitungsfall für den Nichteintritt der Bereinigungswirkung behauptungs- und beweispflichtig. **RS0032429** (`ECLI:AT:OGH0002:1962:RS0032429`, zuletzt 3 Ob 31/25t): Zur Bereinigungswirkung des Vergleiches (ohne weiteren Text). Nicht modelliert.
* **OGH RS0131312** (`ECLI:AT:OGH0002:2017:RS0131312`, 2 Ob 71/16d, 2 Ob 190/24s): Nur die Einbeziehung nicht vorhersehbarer Unfallfolgen könne zur Sittenwidrigkeit eines Abfindungsvergleichs über Schmerzengeld führen. **RS0008464** (`ECLI:AT:OGH0002:1989:RS0008464`, zuletzt 1 Ob 128/17f): Eine Antragstellung nach den §§ 81 ff EheG bestehe jedenfalls dann, wenn die im Scheidungsverfahren abgeschlossene Aufteilungsregelung unvollständig blieb, weil ein Ehegatte an das Vorhandensein von Ersparnissen nicht denken konnte. **RS0016932** (`ECLI:AT:OGH0002:1987:RS0016932`, zuletzt 7 Ob 64/04v): Die Klausel, wegen aller vorhersehbaren Ansprüche abgefertigt zu sein, lege eine der beiderseitigen Hauptleistungen fest und sei der Inhaltskontrolle nach § 879 Abs 3 entzogen. Nicht modelliert.
* **OGH RS0032507** (`ECLI:AT:OGH0002:1966:RS0032507`, 6 Ob 69/66): »Mangels gegenteiliger Vereinbarung bleiben Pfandrechte aufrecht.«

## Spannungen

Keine Spannung belegt: Die gelesenen Rechtssätze bestätigen oder ergänzen den Wortlaut, ohne ihm zu widersprechen.

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1389 Satz 2 sagt nur, wann ein allgemeiner Vergleich „nicht anwendbar“ ist. Dass er sich sonst auf alle Rechte erstreckt, folgt aus „Selbst“ und wird von RS0032453 bestätigt; das Modell gibt dafür `none` zurück und lässt die Bestätigung durch die Rechtsprechung außerhalb des Modells.
* § 1389 sagt „geflissentlich verheimlichet“ und „nicht denken konnten“; beide Maßstäbe sind Eingaben (Tatsachen). Wertungsfragen dazu wurden nicht untersucht.
* § 1390 Satz 1 sagt „Bürgen und Pfänder“ ohne Unterscheidung, Satz 2 nur „dem Bürgen und einem dritten Verpfänder“. Das Modell trennt in der Eingabe: Wer nicht dritter Verpfänder oder Bürge ist, bekommt keine Aussage zu den Einwendungen.
* § 1390 Satz 1 sagt nicht, ob die Haftung auf den verglichenen Teil begrenzt ist; das Modell folgt dem Wortlaut („auch für den Theil, der durch den Vergleich bestimmt worden ist“) und rechnet diesen Teil als Haftungsbetrag.
* § 1391 verweist ohne Inhalt auf die „Gerichtsordnung“; das RIS weist in RS0102945 auf §§ 577 ff ZPO hin.

## Befunde

* **§ 1389: Ein besonderer Vergleich erfasst keine anderen Fälle (`besonderer_vergleich_nicht_auf_andere`); ein allgemeiner Vergleich erfasst nie geflissentlich verheimlichte oder undenkbare Rechte (`allgemeiner_vergleich_nie_verheimlicht`); sonst sagt der Wortlaut nichts (`allgemeiner_vergleich_sonst_keine_aussage`).**
* **§ 1390: Bürgen und Pfänder, die für das ganze streitige Recht bestellt sind, haften für den verglichenen Teil (`haftung_verglichener_teil_gdw`); nicht zustimmenden Bürgen und dritten Verpfändern bleiben alle Einwendungen vorbehalten (`einwendungen_vorbehalten_gdw`).**

**Annahmen:** (1) Beträge in ganzen Cent. (2) Heimlichkeit und Undenkbarkeit sind Tatsachen als Eingabe. (3) Der Haftungsbetrag der Sicherheit ist der verglichene Teil des ursprünglich streitigen Rechts.

## Nicht modelliert

* § 1389: die Auslegung des Vergleichsumfangs im Einzelnen (RS0017954, RS0014696), die Bereinigungswirkung und ihre Beweislast (RS0032429, RS0032504), die Vermutungen für Dauerverträge und Scheidungen (RS0032589, RS0032478), die Abfindung für Unfallfolgen und die Inhaltskontrolle (RS0131312, RS0016932), die Aufteilung im Eheverfahren (RS0008464).
* § 1390: das Fortbestehen der Pfandrechte (RS0032507) und die Einzelheiten der Einwendungen.
* § 1391: der Schiedsvertrag und das Schiedsverfahren (Verweis auf die Gerichtsordnung; nur zitiert).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1389–1391 ABGB, OGH RS0032429, RS0032453 | `besonderer_vergleich_nicht_auf_andere`, `allgemeiner_vergleich_nie_verheimlicht`, `haftung_verglichener_teil_gdw`, `einwendungen_vorbehalten_gdw`

namespace AustrianLawLean.ABGB.VergleichWirkung

/-! ## Umfang (§ 1389 ABGB) -/

/-- Art des Vergleichs: über eine besondere Streitigkeit oder ein allgemeiner, auf alle Streitigkeiten überhaupt lautender. -/
inductive Vergleichsart where
  | besondere
  | allgemein
  deriving DecidableEq, Repr

/-- Erstreckt sich der Vergleich auf das Recht? `some true`: ja; `some false`: nein; `none`: Der Wortlaut sagt nichts. `dieselbeStreitigkeit`: Das Recht gehört zur verglichenen besonderen Streitigkeit;
    `verheimlicht`: Das Recht wurde geflissentlich verheimlicht; `nichtDenkbar`: Die Parteien konnten nicht an das Recht denken. -/
def erstrecktSich (art : Vergleichsart) (dieselbeStreitigkeit verheimlicht nichtDenkbar : Bool) : Option Bool :=
  match art with
  | .besondere => some dieselbeStreitigkeit
  | .allgemein => if verheimlicht || nichtDenkbar then some false else none

/-- **Befund (§ 1389 Satz 1):** Ein besonderer Vergleich erstreckt sich nicht auf andere Fälle. -/
theorem besonderer_vergleich_nicht_auf_andere (v n : Bool) :
    erstrecktSich .besondere false v n = some false := by
  simp [erstrecktSich]

/-- **Befund (§ 1389 Satz 2):** Ein allgemeiner Vergleich erstreckt sich nie auf geflissentlich verheimlichte oder undenkbare Rechte. -/
theorem allgemeiner_vergleich_nie_verheimlicht (d v n : Bool) (h : v = true ∨ n = true) :
    erstrecktSich .allgemein d v n = some false := by
  cases v <;> cases n <;> simp_all [erstrecktSich]

/-- **Befund (§ 1389 Satz 2):** Für andere Rechte sagt der Wortlaut nichts. -/
theorem allgemeiner_vergleich_sonst_keine_aussage (d : Bool) :
    erstrecktSich .allgemein d false false = none := by
  simp [erstrecktSich]

/-! ## Bürgen und Pfänder (§ 1390 ABGB) -/

/-- § 1390 Satz 1: Bürgen und Pfänder, die zur Sicherheit des ganzen noch streitigen Rechtes gegeben wurden, haften auch für den durch den Vergleich bestimmten Teil (Betrag in Cent); sonst sagt der
    Wortlaut nichts (`none`). -/
def haftungVerglichenerTeilCent (fuerGanzesStreitigesRecht : Bool) (verglichenerTeilCent : Nat) : Option Nat :=
  if fuerGanzesStreitigesRecht then some verglichenerTeilCent else none

/-- **Befund (§ 1390 Satz 1):** Eine Sicherheit für das ganze streitige Recht haftet genau für den verglichenen Teil. -/
theorem haftung_verglichener_teil_gdw (b : Bool) (t h : Nat) :
    haftungVerglichenerTeilCent b t = some h ↔ (b = true ∧ h = t) := by
  cases b <;> simp [haftungVerglichenerTeilCent, eq_comm]

/-- § 1390 Satz 2: Dem Bürgen und einem dritten Verpfänder, die dem Vergleich nicht zugestimmt haben, bleiben alle Einwendungen gegen den Gläubiger vorbehalten, die ohne Vergleich hätten entgegengesetzt
    werden können (`some true`); für Zustimmende und andere Beteiligte sagt der Wortlaut nichts (`none`). -/
def einwendungenVorbehalten (buergeOderDritterVerpfaender zugestimmt : Bool) : Option Bool :=
  if buergeOderDritterVerpfaender && !zugestimmt then some true else none

/-- **Befund (§ 1390 Satz 2):** Die Einwendungen sind genau dem nicht zustimmenden Bürgen oder dritten Verpfänder vorbehalten. -/
theorem einwendungen_vorbehalten_gdw (b z : Bool) :
    einwendungenVorbehalten b z = some true ↔ (b = true ∧ z = false) := by
  cases b <;> cases z <;> simp [einwendungenVorbehalten]

/-- Beispiele: Ein Vergleich über eine besondere Streitigkeit erfasst ein anderes Recht nicht; ein allgemeiner Vergleich erfasst ein verheimlichtes nicht, über sonstige Rechte schweigt der Wortlaut;
    der Bürge haftet für den verglichenen Teil 600 von ursprünglich 1000 (nicht für einen Betrag ohne Sicherung des ganzen Rechts); der nicht zustimmende Bürge behält seine Einwendungen. -/
theorem vergleich_wirkung_beispiele :
    erstrecktSich .besondere false false false = some false ∧ erstrecktSich .besondere true false false = some true ∧
    erstrecktSich .allgemein true true false = some false ∧ erstrecktSich .allgemein true false false = none ∧
    haftungVerglichenerTeilCent true 600 = some 600 ∧ haftungVerglichenerTeilCent false 600 = none ∧
    einwendungenVorbehalten true false = some true ∧ einwendungenVorbehalten true true = none := by
  decide

end AustrianLawLean.ABGB.VergleichWirkung
