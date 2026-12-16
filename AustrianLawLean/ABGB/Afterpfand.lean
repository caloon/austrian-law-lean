import AustrianLawLean.Grundlagen.Wertung

/-!
# Afterpfand: Weiterverpfändung, Zahlung des Eigentümers und Haftung für Zufall (§§ 454, 455, 460 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 454 (`NOR12018181`), § 455 (`NOR12018182`), § 460 (`NOR12018187`). Das Pfandrecht, die Titel und die Erwerbungsart (§§ 447 bis 451) stehen in `ABGB.Pfandrecht`, die Pflichten des Pfandgläubigers vor der Fälligkeit (§§ 458, 459) im Modul PfandRechteGlaeubiger desselben Pakets (nur im Text erwähnt, kein `import`). Die Hinterlegung nach § 1425 steht in `ABGB.HinterlegungQuittung`.

Zitate:
* **§ 454 ABGB:** „Der Pfandinhaber kann sein Pfand, in so weit er ein Recht darauf hat, einem Dritten wieder verpfänden, und in so fern wird es zum Afterpfande, wenn zugleich Letzerer sich dasselbe übergeben, oder die Afterverpfändung auf das Pfandrecht in die öffentlichen Bücher eintragen läßt.“
* **§ 455 ABGB:** „Wird der Eigenthümer von der weiteren Verpfändung benachrichtiget; so kann er seine Schuld nur mit Willen dessen, der das Afterpfand hat, dem Gläubiger abführen, oder er muß sie gerichtlich hinterlegen, sonst bleibt das Pfand dem Inhaber des Afterpfandes verhaftet.“
* **§ 460 ABGB:** „Hat der Gläubiger das Pfand weiter verpfändet; so haftet er selbst für einen solchen Zufall, wodurch das Pfand bey ihm nicht zu Grunde gegangen oder verschlimmert worden wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 454 (0 Treffer), § 455 (1 Treffer, gelesen), § 460 (0 Treffer). Nicht abgefragt: VwGH und VfGH.
* **§ 455, OGH RS0004231** (`ECLI:AT:OGH0002:1936:RS0004231`, 1 Ob 522/36; 16. 6. 1936): »Der betreibende Gläubiger kann trotz Bestandes eines zwangsweisen Afterpfandrechtes ob der vollstreckbaren Forderung die Exekution auf Grund eines früher erlangten Exekutionstitels wider den Verpflichteten auch ohne ausgewiesene Zustimmung des Afterpfandgläubigers führen, falls dieser keine Überweisung der Forderung erwirkt hat.« Das betrifft ein zwangsweise begründetes Afterpfandrecht und die Exekution; es ist nicht modelliert.
* **§§ 454, 460:** keine Rechtssätze gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 454 sagt „in so weit er ein Recht darauf hat“ und „in so fern wird es zum Afterpfande“. Wie weit das Recht des Pfandinhabers reicht, hängt von seinem Pfandrecht ab (§§ 447 ff, `ABGB.Pfandrecht`); das Modell führt nur, ob ein Recht am Pfand besteht (pfandrechtBesteht), nicht den Umfang.
* § 454 „wenn zugleich Letzerer sich dasselbe übergeben, oder die Afterverpfändung … eintragen läßt“ nennt zwei Erwerbungsarten und ordnet sie nicht nach beweglichen und unbeweglichen Sachen (anders § 451 Abs 1 für das Pfandrecht selbst). Das Modell lässt beide gelten (uebergabe oder eintragung).
* § 454 sagt nicht, was mit der Verpfändung ist, die ohne Übergabe oder Eintragung bleibt; das Modell nennt dann ein persönliches Recht (nurPersoenlich im Ergebnistyp Afterpfandstand), wie § 451 Abs 1 Satz 2 für das Pfandrecht selbst es sagt (siehe `ABGB.Pfandrecht.Pfandstand`).
* § 455 „der Eigenthümer“ und „seine Schuld“ nennt dieselbe Person; ob der Eigentümer des Pfandes und der Schuldner dieselbe Person sind, sagt der Wortlaut nicht (vgl. § 450, der auch den Dritten kennt, der seine Sache für den Schuldner verhaftet). Das Modell führt eine Person.
* § 455 sagt nicht, was gilt, wenn der Eigentümer von der weiteren Verpfändung nicht benachrichtigt wird; das Modell nennt dort keine Aussage (none).
* § 455 „sonst bleibt das Pfand dem Inhaber des Afterpfandes verhaftet“: Bei Zahlung ohne Willen des Afterpfandinhabers und ohne Hinterlegung bleibt das Pfand verhaftet; was die Zahlung gegenüber dem Gläubiger bewirkt, sagt der Satz nicht.
* § 460 „Zufall“ ist nicht definiert; das Modell nimmt als Tatsache, ob das Ereignis sich auch beim Gläubiger ereignet hätte (haetteSichBeimGlaeubigerEreignet). § 460 betrifft den Zufall; für das Verschulden des Gläubigers gilt § 459 (siehe PfandRechteGlaeubiger).

## Befunde

* **Afterpfand (`afterpfand_braucht_pfandrecht`, `afterpfand_gdw`, `beispiel_afterpfand`):** Nur wer ein Pfandrecht hat, kann es weiter verpfänden; zum Afterpfand wird es mit Übergabe an den Dritten oder Eintragung in den öffentlichen Büchern.
* **Zahlung des Eigentümers (`zahlung_nur_mit_willen_oder_hinterlegung`, `ohne_benachrichtigung_keine_aussage`, `beispiel_zahlung`):** Nach Benachrichtigung bleibt das Pfand dem Afterpfandinhaber verhaftet, wenn der Eigentümer ohne dessen Willen und ohne Hinterlegung dem Gläubiger zahlt.
* **Zufall (`haftung_nur_bei_weiterverpfaendung`, `haftung_gdw`, `beispiel_zufall`):** Der Gläubiger haftet für den Zufall nur, wenn er das Pfand weiter verpfändet hat und das Ereignis bei ihm nicht eingetreten wäre.

**Annahmen:** Tatsachen (Pfandrecht, Verpfändungsvertrag, Übergabe, Eintragung, Benachrichtigung, Zahlung, Hinterlegung, Weiterverpfändung, Ereignis) sind Pflichtfelder ohne Voreinstellung; es gibt keine Wertung in diesem Modul. Die Ergebnisse sind `Bool`, `Option Bool` (none: keine Aussage der Norm) oder eigene Ergebnistypen.

## Nicht modelliert

Der Umfang des Afterpfandrechts (die Höhe der gesicherten Forderung im Verhältnis zur Hauptforderung), das zwangsweise Afterpfandrecht und die Exekution (RS0004231), die Verwertung des Afterpfandes, der Rang mehrerer Afterpfandrechte, die Schadenersatzfolgen im Einzelnen, die gerichtliche Hinterlegung (§ 1425) und die Rechtsstellung des Schuldners der Forderung bei Verpfändung von Forderungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 454, 455, 460 ABGB, OGH RS0004231 | `afterpfand_gdw`, `afterpfand_braucht_pfandrecht`, `zahlung_nur_mit_willen_oder_hinterlegung`, `haftung_gdw`

namespace AustrianLawLean.ABGB.Afterpfand

/-! ## § 454: Wann wird die Weiterverpfändung zum Afterpfand? -/

/-- Was der Dritte nach § 454 hat. -/
inductive Afterpfandstand where
  /-- Ein Afterpfand: Der Pfandinhaber hatte ein Recht am Pfand, der Dritte hat Verpfändung und Erwerbungsart. -/
  | afterpfand
  /-- Nur ein persönliches Recht: Verpfändung ohne Übergabe und ohne Eintragung. -/
  | nurPersoenlich
  /-- Kein Afterpfand und kein Titel dazu: Der Pfandinhaber hat kein Recht am Pfand, oder es gibt keine Verpfändung. -/
  | keines
  deriving DecidableEq, Repr

/-- § 454: Der Pfandinhaber verpfändet sein Pfand (`verpfaendung`), „in so weit er ein Recht darauf hat“ (`pfandrechtBesteht`); zum Afterpfand wird es, wenn der Dritte sich das Pfand übergeben (`uebergabe`) oder die Afterverpfändung in die öffentlichen Bücher eintragen lässt (`eintragung`). -/
def afterpfandstand (pfandrechtBesteht verpfaendung uebergabe eintragung : Bool) : Afterpfandstand :=
  if pfandrechtBesteht && verpfaendung then
    (if uebergabe || eintragung then .afterpfand else .nurPersoenlich)
  else .keines

/-- **Befund (§ 454 „in so weit er ein Recht darauf hat“):** Wer kein Recht am Pfand hat, kann kein Afterpfand bestellen, auch mit Übergabe und Eintragung. -/
theorem afterpfand_braucht_pfandrecht (v u e : Bool) : afterpfandstand false v u e = .keines := by
  simp [afterpfandstand]

/-- **Befund (§ 454):** Ein Afterpfand liegt genau dann vor, wenn das Pfandrecht besteht, verpfändet wurde und der Dritte das Pfand übergeben erhielt oder die Eintragung bewirkt hat. -/
theorem afterpfand_gdw (p v u e : Bool) :
    afterpfandstand p v u e = .afterpfand ↔ (p = true ∧ v = true ∧ (u = true ∨ e = true)) := by
  cases p <;> cases v <;> cases u <;> cases e <;> simp [afterpfandstand]

/-- Nicht-Leerheit: Alle drei Ausgänge: mit Übergabe, mit Eintragung, ohne beides (persönliches Recht), ohne Pfandrecht. -/
theorem beispiel_afterpfand :
    afterpfandstand true true true false = .afterpfand ∧ afterpfandstand true true false true = .afterpfand ∧
    afterpfandstand true true false false = .nurPersoenlich ∧ afterpfandstand false true true true = .keines ∧
    afterpfandstand true false true true = .keines := by
  decide

/-! ## § 455: Zahlung des Eigentümers nach Benachrichtigung -/

/-- § 455: Bleibt das Pfand dem Inhaber des Afterpfandes verhaftet? `benachrichtigt`: Der Eigentümer wurde von der weiteren Verpfändung benachrichtigt; `zahltAnGlaeubiger`: er führt die Schuld dem Gläubiger ab; `mitWillenDesAfterpfandinhabers`: mit dessen Willen; `gerichtlichHinterlegt`: er hinterlegt die Schuld gerichtlich. `none`: Ohne Benachrichtigung trifft § 455 keine Aussage. -/
def pfandBleibtVerhaftet (benachrichtigt zahltAnGlaeubiger mitWillenDesAfterpfandinhabers gerichtlichHinterlegt : Bool) : Option Bool :=
  if benachrichtigt then
    some (zahltAnGlaeubiger && !mitWillenDesAfterpfandinhabers && !gerichtlichHinterlegt)
  else none

/-- **Befund (§ 455 „nur mit Willen“ oder „gerichtlich hinterlegen“):** Nach der Benachrichtigung bleibt das Pfand verhaftet, wenn der Eigentümer dem Gläubiger ohne Willen des Afterpfandinhabers und ohne Hinterlegung zahlt; mit Willen oder mit Hinterlegung nicht. -/
theorem zahlung_nur_mit_willen_oder_hinterlegung :
    pfandBleibtVerhaftet true true false false = some true ∧ pfandBleibtVerhaftet true true true false = some false ∧
    pfandBleibtVerhaftet true true false true = some false := ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 455, Annahme):** Wird der Eigentümer nicht benachrichtigt, trifft § 455 keine Aussage. -/
theorem ohne_benachrichtigung_keine_aussage (z w h : Bool) : pfandBleibtVerhaftet false z w h = none := by
  simp [pfandBleibtVerhaftet]

/-- Nicht-Leerheit: Zahlt der Eigentümer nicht, bleibt das Pfand nach § 455 nicht „durch Zahlung ohne Willen“ verhaftet (kein Verstoß), und ohne Benachrichtigung gibt es keine Aussage. -/
theorem beispiel_zahlung :
    pfandBleibtVerhaftet true false false false = some false ∧ pfandBleibtVerhaftet false true false false = none := ⟨rfl, rfl⟩

/-! ## § 460: Haftung des Gläubigers für Zufall -/

/-- § 460: Haftet der Gläubiger für den Zufall? Wenn er das Pfand weiter verpfändet hat (`weiterverpfaendet`) und das Pfand durch den Zufall bei ihm nicht zugrunde gegangen oder verschlimmert worden wäre (`haetteSichBeimGlaeubigerEreignet` = es hätte sich auch bei ihm ereignet). -/
def haftetFuerZufall (weiterverpfaendet haetteSichBeimGlaeubigerEreignet : Bool) : Bool :=
  weiterverpfaendet && !haetteSichBeimGlaeubigerEreignet

/-- **Befund (§ 460):** Ohne Weiterverpfändung haftet der Gläubiger nicht für den Zufall. -/
theorem haftung_nur_bei_weiterverpfaendung (b : Bool) : haftetFuerZufall false b = false := by
  simp [haftetFuerZufall]

/-- **Befund (§ 460):** Der Gläubiger haftet genau dann, wenn er weiter verpfändet hat und das Ereignis sich beim Gläubiger nicht ereignet hätte. -/
theorem haftung_gdw (w b : Bool) : haftetFuerZufall w b = true ↔ (w = true ∧ b = false) := by
  cases w <;> cases b <;> simp [haftetFuerZufall]

/-- Nicht-Leerheit: Haftung bei Diebstahl beim Afterpfandnehmer (hätte sich beim Gläubiger nicht ereignet); keine Haftung bei Brand, der auch beim Gläubiger eingetreten wäre; keine bei fehlender Weiterverpfändung. -/
theorem beispiel_zufall :
    haftetFuerZufall true false = true ∧ haftetFuerZufall true true = false ∧ haftetFuerZufall false false = false := ⟨rfl, rfl, rfl⟩

end AustrianLawLean.ABGB.Afterpfand
