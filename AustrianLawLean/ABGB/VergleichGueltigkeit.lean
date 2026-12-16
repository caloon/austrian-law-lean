import AustrianLawLean.Grundlagen.Wertung

/-!
# Gültigkeit des Vergleichs: unzulässige Gegenstände, Irrtum, Verkürzung, neue Urkunden, Rechenfehler (§§ 1382 bis 1388 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1382 (`NOR12019127`, Überschrift „Ungültigkeit eines Vergleiches in Rücksicht des Gegenstandes“), § 1383 (`NOR12019128`), § 1384 (`NOR12019129`), § 1385 (`NOR12019130`, Überschrift „oder anderer Mängel“), § 1386 (`NOR12019131`), § 1387 (`NOR12019132`), § 1388 (`NOR12019133`). Begriff und Abgrenzung stehen im Modul ABGB.Vergleich, Umfang und Nebenverbindlichkeiten im Modul ABGB.VergleichWirkung. Die allgemeine Irrtumsanfechtung (§§ 871 ff) ist hier nicht neu modelliert.

Zitate:
* **§ 1382 ABGB:** „Es gibt zweifelhafte Fälle, welche durch einen Vergleich nicht beygelegt werden dürfen. Dahin gehört der zwischen Eheleuten über die Gültigkeit ihrer Ehe entstandene Streit. Diesen kann nur der durch das Gesetz bestimmte Gerichtsstand entscheiden.“
* **§ 1383 ABGB:** „Ueber den Inhalt einer letzten Anordnung kann vor deren Bekanntmachung kein Vergleich errichtet werden. Die hierüber entstandene Wette wird nach den Grundsätzen von Glücksverträgen beurtheilt.“
* **§ 1384 ABGB:** „Vergleiche über Gesetzübertretungen sind nur in Hinsicht auf die Privat-Genugthuung gültig; die gesetzmäßige Untersuchung und Bestrafung kann dadurch bloß dann abgewendet werden, wenn die Uebertretungen von der Art sind, daß die Behörde nur auf Verlangen der Parteyen ihr Amt zu handeln angewiesen ist.“
* **§ 1385 ABGB:** „Ein Irrthum kann den Vergleich nur in so weit ungültig machen, als er die Wesenheit der Person, oder des Gegenstandes betrifft.“
* **§ 1386 ABGB:** „Aus dem Grunde einer Verletzung über die Hälfte kann ein redlich errichteter Vergleich nicht angefochten werden.“
* **§ 1387 ABGB:** „Eben so wenig können neu gefundene Urkunden, wenn sie auch den gänzlichen Mangel eines Rechtes auf Seite einer Partey entdeckten, einen redlich eingegangenen Vergleich entkräften.“
* **§ 1388 ABGB:** „Ein offenbarer Rechnungsverstoß, oder ein Fehler, welcher bey dem Abschlusse eines Vergleiches in dem Summiren oder Abziehen begangen wird, schadet keinem der vertragmachenden Theile.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §1385" --text --anzahl 10`: 54 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Gleiches Verfahren für die übrigen Paragraphen: § 1382 (1 Treffer), § 1383 (2), § 1384 (0), § 1386 (3), § 1387 (7), § 1388 (0), jeweils alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0032529** (`ECLI:AT:OGH0002:1974:RS0032529`, 4 Ob 19/74 und weitere, zuletzt 3 Ob 187/25h): »Nur ein Irrtum über von den Parteien als feststehend angenommene Umstände, also über die "Vergleichsgrundlage", kann - unter den Voraussetzungen der § 870 ff ABGB - eine Vergleichsanfechtung rechtfertigen.« Ebenso **RS0032543** (`ECLI:AT:OGH0002:1974:RS0032543`, zuletzt 7 Ob 221/22h). Siehe Spannungen.
* **OGH RS0032469** (`ECLI:AT:OGH0002:1938:RS0032469`, 3 Ob 454/38, 1 Ob 12/63 und weitere): »Der Irrtum betrifft die Wesenheit des Gegenstandes, wenn er das Vorhandensein der Gegenstände betrifft, auf die sich der Vergleich bezieht.« **RS0032511** (`ECLI:AT:OGH0002:1950:RS0032511`, zuletzt 7 Ob 221/22h): Ein Vergleich könne »arglistige Irreführung ausgenommen« wegen Irrtums nur in den Punkten angefochten werden, die als unstreitig angesehen wurden. **RS0014809** (`ECLI:AT:OGH0002:1958:RS0014809`, zuletzt 9 ObA 35/25z): »Arglist ist beim Vergleich bereits dann gegeben, wenn ein Teil über entscheidende Tatsachen Gewissheit hat und dies dem anderen verheimlicht«. Nicht modelliert.
* **OGH RS0032661** (`ECLI:AT:OGH0002:1979:RS0032661`, zuletzt 2 Ob 127/25b): Der Vergleich bleibe auch dann gültig, wenn später eindeutig nachweisbar ist, was beim Vergleichsabschluss strittig oder unsicher war (Bereinigungswirkung). **RS0032573** (`ECLI:AT:OGH0002:1967:RS0032573`, zuletzt 4 Ob 510/93): »Eine nachträgliche Änderung der Beweislage kann nicht zur Anfechtung eines Vergleiches führen.« **RS0032501** (`ECLI:AT:OGH0002:1970:RS0032501`, zuletzt 10 ObS 41/24p): Ein vermögensrechtlicher Vergleich unterliege der Anfechtung wegen Irrtums.
* **OGH RS0018896** (`ECLI:AT:OGH0002:1971:RS0018896`, 5 Ob 325/71): »Der Ausschluß der Anfechtung eines Vergleiches wegen Verletzung über die Hälfte (§ 1386 ABGB) betrifft nur den durch den Vergleich bereinigten Anspruch.« Haben die Beteiligten als Entgelt eine Sache gegeben, die einem bestimmten Entgelt entspricht, könne trotzdem laesio enormis geltend gemacht werden. **RS0032625** (`ECLI:AT:OGH0002:1926:RS0032625`, 2 Ob 388/26, 3 Ob 78/65, zum AHGB): Nur bei Unredlichkeit des Vertragsgegners sei die Anfechtung nicht ausgeschlossen. Siehe Spannungen.
* **OGH RS0032465** (`ECLI:AT:OGH0002:1932:RS0032465`, 3 Ob 940/31, 2 Ob 420/54): Ein nach dem Tode des Erblassers über eine letztwillige Anordnung, die den Parteien bekannt ist, geschlossener Vergleich sei »gültig, wenn auch die letzte Anordnung erst später gerichtlich kundgemacht wurde«. **RS0032463** (`ECLI:AT:OGH0002:1964:RS0032463`, 6 Ob 198/64, 1 Ob 589/77): »Nach Testamentskundmachung ist ein Vergleichsabschluß zulässig.« Siehe Spannungen.
* **OGH RS0017930** (`ECLI:AT:OGH0002:1994:RS0017930`, 3 Ob 503/93 bis 5 Ob 176/21z): Ein wucherisches Geschäft könne später wirksam anerkannt oder verglichen werden, wenn die Voraussetzungen nach § 879 Abs 2 Z 4 nicht mehr vorliegen. Nicht modelliert.

## Spannungen

### Ein Vergleich über die Anordnung ist nach der Rechtsprechung schon nach dem Tod und bei Kenntnis der Anordnung gültig
**Art:** Einschränkung

**Wortlaut:** § 1383 Satz 1 „Ueber den Inhalt einer letzten Anordnung kann vor deren Bekanntmachung kein Vergleich errichtet werden.“ (`NOR12019128`): Der Wortlaut knüpft an die Bekanntmachung der Anordnung.

**Rechtsprechung:** OGH RS0032465 (`ECLI:AT:OGH0002:1932:RS0032465`): Ein Vergleich nach dem Tod über eine den Parteien bekannte letztwillige Anordnung sei »gültig, wenn auch die letzte Anordnung erst später gerichtlich kundgemacht wurde«.

**Modell:** `LesartLetzteAnordnung` führt beide: Der Wortlaut verbietet den Vergleich vor der Bekanntmachung und sagt zur Zeit danach nichts; die Rechtsprechung lässt ihn nach dem Tod bei bekannter Anordnung auch ohne Kundmachung zu und danach (RS0032463) stets. Die Lesarten weichen genau ab, wenn die Anordnung kundgemacht ist oder der Erblasser tot ist und die Parteien sie kennen (`lesarten_letzte_anordnung_weichen_nur_ab`).

### Irrtum nur über die Vergleichsgrundlage
**Art:** Einschränkung

**Wortlaut:** § 1385 „Ein Irrthum kann den Vergleich nur in so weit ungültig machen, als er die Wesenheit der Person, oder des Gegenstandes betrifft.“ (`NOR12019130`): Der Wortlaut nennt nur die Wesenheit von Person oder Gegenstand.

**Rechtsprechung:** OGH RS0032529 (`ECLI:AT:OGH0002:1974:RS0032529`): Nur ein Irrtum über die »Vergleichsgrundlage« rechtfertige die Anfechtung.

**Modell:** `LesartVergleichIrrtum` führt beide: Nach dem Wortlaut genügt die Wesenheit, nach der Rechtsprechung braucht es zusätzlich einen Irrtum über die Vergleichsgrundlage. Die Lesarten weichen nur ab, wenn die Wesenheit betroffen, die Vergleichsgrundlage aber nicht betroffen ist (`lesarten_irrtum_weichen_nur_ab`).

### Der Ausschluss der Anfechtung wegen Verkürzung betrifft nur den bereinigten Anspruch
**Art:** Einschränkung

**Wortlaut:** § 1386 „Aus dem Grunde einer Verletzung über die Hälfte kann ein redlich errichteter Vergleich nicht angefochten werden.“ (`NOR12019131`): Der Wortlaut schließt die Anfechtung ohne Einschränkung auf einen Anspruch aus.

**Rechtsprechung:** OGH RS0018896 (`ECLI:AT:OGH0002:1971:RS0018896`): Der Ausschluss betreffe nur den durch den Vergleich bereinigten Anspruch; für eine hingegebene Sache, die einem bestimmten Entgelt entspricht, könne laesio enormis geltend gemacht werden.

**Modell:** `LesartVerkuerzung` führt beide: Die Lesarten weichen nur ab, wenn der Vergleich redlich errichtet wurde und die Verkürzung nicht den bereinigten Anspruch betrifft (`lesarten_verkuerzung_weichen_nur_ab`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1382 nennt mit „Dahin gehört“ ein Beispiel; ob weitere Fälle nicht vergleichsfähig sind, sagt der Wortlaut nicht. Das Modell gibt für sonstige Gegenstände `none`.
* § 1383 Satz 2 verweist die „hierüber entstandene Wette“ auf die Glücksverträge; das Modell erfasst das nicht.
* § 1384 sagt „bloß dann“ für die Abwendung der Strafverfolgung; wann die Behörde „nur auf Verlangen der Parteyen“ handelt, bleibt Eingabe (Tatsache).
* § 1385 sagt „nur in so weit“; das Modell rechnet die Wesenheit als notwendige, nicht als hinreichende Bedingung (die Voraussetzungen der §§ 870 ff gelten daneben, RS0032529).
* § 1386 und § 1387 sagen „redlich“; zur Unredlichkeit sagt der Wortlaut nichts, das Modell gibt dann `none`.
* § 1388 sagt „offenbarer“ Rechnungsverstoß; der Maßstab der Offenbarkeit bleibt Eingabe.

## Befunde

* **§ 1382: Über die Gültigkeit der Ehe kann kein Vergleich geschlossen werden (`vergleich_ehe_nie_zulaessig`); für sonstige Gegenstände sagt der Wortlaut nichts (`sonstiger_gegenstand_keine_aussage`).**
* **§ 1383: Vor der Bekanntmachung der letzten Anordnung ist ein Vergleich nach dem Wortlaut unzulässig (`vergleich_vor_bekanntmachung_unzulaessig`), nach der Rechtsprechung nur, wenn weder Kundmachung noch Tod mit Kenntnis der Anordnung vorliegen; die Lesarten weichen genau in den genannten Fällen ab (`lesarten_letzte_anordnung_weichen_nur_ab`).**
* **§ 1384: Der Vergleich über eine Gesetzesübertretung gilt für die Privatgenugtuung stets, die Strafverfolgung wird nur abgewendet, wenn die Behörde nur auf Verlangen der Parteien handelt (`gesetzesuebertretung_wirkung`).**
* **§ 1385: Ein Irrtum macht den Vergleich nach dem Wortlaut nur bei Betroffenheit der Wesenheit anfechtbar (`irrtum_wortlaut_gdw`); die Rechtsprechung verlangt zusätzlich die Vergleichsgrundlage und ist nie weiter als der Wortlaut (`irrtum_rechtsprechung_enger`).**
* **§§ 1386, 1387: Bei redlich errichtetem Vergleich ist die Anfechtung wegen Verkürzung nach dem Wortlaut stets, nach der Rechtsprechung nur für den bereinigten Anspruch ausgeschlossen (`verkuerzung_redlich_wortlaut_ausgeschlossen`, `lesarten_verkuerzung_weichen_nur_ab`); neu gefundene Urkunden entkräften den redlich eingegangenen Vergleich nicht (`urkunde_entkraeftet_nie_bei_redlichkeit`).**
* **§ 1388: Bei offenbarem Rechnungsfehler gilt die richtige Summe (`rechnungsfehler_richtige_summe_gdw`).**

**Annahmen:** (1) Beträge in ganzen Cent. (2) Die Redlichkeit, die Offenbarkeit und das Verlangen der Parteien sind Tatsachen als Eingabe. (3) In der Lesart der Rechtsprechung bleibt für die Anfechtung wegen Verkürzung bei Unredlichkeit nur offen, ob sie zulässig ist (`none`).

## Nicht modelliert

* § 1382: die Zuständigkeit für den Streit über die Gültigkeit der Ehe (Wortlaut „durch das Gesetz bestimmte Gerichtsstand“).
* § 1383: die Wette über den Inhalt der Anordnung (Glücksverträge, siehe die Module ABGB.Gluecksvertrag und ABGB.WetteSpiel).
* § 1384: die Strafverfolgung selbst und die Offizialdelikte.
* §§ 1385, 1387: die Voraussetzungen der Irrtumsanfechtung nach §§ 870 ff, die arglistige Irreführung (RS0014809, RS0032511), die Bereinigungswirkung (RS0032661), die Anfechtbarkeit des gerichtlichen Vergleichs (RS0032501), die Beweislage (RS0032573).
* § 1386: die laesio enormis bei hingegebener Sache nach § 934 (RS0018896).
* § 1388: Rechnungsverstoß im Einzelnen (Beweis der Offenbarkeit).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1382–1388 ABGB, OGH RS0032463, RS0032543, RS0032661 | `vergleich_ehe_nie_zulaessig`, `lesarten_irrtum_weichen_nur_ab`, `lesarten_verkuerzung_weichen_nur_ab`, `rechnungsfehler_richtige_summe_gdw`

namespace AustrianLawLean.ABGB.VergleichGueltigkeit

/-! ## Unzulässige Gegenstände (§§ 1382 bis 1384 ABGB) -/

/-- Gegenstand eines Vergleichs: Gültigkeit der Ehe (§ 1382), Inhalt einer letzten Anordnung (§ 1383), Gesetzesübertretung (§ 1384) oder ein sonstiger. -/
inductive Vergleichsgegenstand where
  | eheGueltigkeit
  | letzteAnordnung
  | gesetzesuebertretung
  | sonstiger
  deriving DecidableEq, Repr

/-- Zwei Lesarten zu § 1383: Nach dem Wortlaut ist der Vergleich vor der Bekanntmachung unzulässig; nach der Rechtsprechung (RS0032465, RS0032463) auch ohne Kundmachung zulässig, wenn der Erblasser
    gestorben ist und die Parteien die Anordnung kennen. -/
inductive LesartLetzteAnordnung where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ist ein Vergleich über den Gegenstand zulässig? `some false`: unzulässig, `some true`: zulässig, `none`: Der Wortlaut sagt nichts. `kundgemacht`: die letzte Anordnung ist gerichtlich bekanntgemacht;
    `erblasserTot`; `parteienKennenAnordnung`. Nur bei der letzten Anordnung zählen diese drei Angaben. -/
def vergleichZulaessig (l : LesartLetzteAnordnung) (g : Vergleichsgegenstand)
    (kundgemacht erblasserTot parteienKennenAnordnung : Bool) : Option Bool :=
  match g with
  | .eheGueltigkeit => some false
  | .letzteAnordnung =>
    match l with
    | .wortlaut => if kundgemacht then none else some false
    | .rechtsprechung =>
      if kundgemacht || (erblasserTot && parteienKennenAnordnung) then some true else some false
  | .gesetzesuebertretung => none
  | .sonstiger => none

/-- **Befund (§ 1382):** Über die Gültigkeit der Ehe ist ein Vergleich nie zulässig. -/
theorem vergleich_ehe_nie_zulaessig (l : LesartLetzteAnordnung) (k t b : Bool) :
    vergleichZulaessig l .eheGueltigkeit k t b = some false := by
  cases l <;> rfl

/-- **Befund (§ 1382):** Für sonstige Gegenstände und die Gesetzesübertretung gibt der Wortlaut keine allgemeine Antwort. -/
theorem sonstiger_gegenstand_keine_aussage (l : LesartLetzteAnordnung) (k t b : Bool) :
    vergleichZulaessig l .sonstiger k t b = none ∧ vergleichZulaessig l .gesetzesuebertretung k t b = none := by
  cases l <;> exact ⟨rfl, rfl⟩

/-- **Befund (§ 1383 Satz 1):** Vor der Bekanntmachung der letzten Anordnung ist der Vergleich nach dem Wortlaut unzulässig. -/
theorem vergleich_vor_bekanntmachung_unzulaessig (t b : Bool) :
    vergleichZulaessig .wortlaut .letzteAnordnung false t b = some false := by
  simp [vergleichZulaessig]

/-- **Befund (Spannung zu § 1383):** Die Lesarten weichen genau ab, wenn die Anordnung bekanntgemacht ist oder der Erblasser tot ist und die Parteien die Anordnung kennen. -/
theorem lesarten_letzte_anordnung_weichen_nur_ab (k t b : Bool) :
    vergleichZulaessig .wortlaut .letzteAnordnung k t b ≠ vergleichZulaessig .rechtsprechung .letzteAnordnung k t b ↔
      (k = true ∨ (t = true ∧ b = true)) := by
  cases k <;> cases t <;> cases b <;> simp [vergleichZulaessig]

/-- Wirkungen eines Vergleichs über eine Gesetzesübertretung (§ 1384). -/
structure WirkungGesetzesuebertretung where
  /-- Der Vergleich ist in Hinsicht auf die Privatgenugtuung gültig. -/
  privatGenugtuungGueltig : Bool
  /-- Untersuchung und Bestrafung können durch den Vergleich abgewendet werden. -/
  strafverfolgungAbwendbar : Bool
  deriving DecidableEq, Repr

/-- § 1384: Der Vergleich gilt für die Privatgenugtuung; die Strafverfolgung wird nur abgewendet, wenn die Behörde nur auf Verlangen der Parteien zu handeln angewiesen ist. -/
def wirkungGesetzesuebertretung (behoerdeNurAufVerlangenDerParteien : Bool) : WirkungGesetzesuebertretung :=
  ⟨true, behoerdeNurAufVerlangenDerParteien⟩

/-- **Befund (§ 1384):** Die Privatgenugtuung ist stets gültig, die Strafverfolgung wird genau bei Handeln auf Verlangen der Parteien abgewendet. -/
theorem gesetzesuebertretung_wirkung (v : Bool) :
    (wirkungGesetzesuebertretung v).privatGenugtuungGueltig = true ∧ (wirkungGesetzesuebertretung v).strafverfolgungAbwendbar = v := by
  simp [wirkungGesetzesuebertretung]

/-! ## Irrtum (§ 1385 ABGB) -/

/-- Zwei Lesarten zu § 1385: Wortlaut (Wesenheit der Person oder des Gegenstandes) und Rechtsprechung (RS0032529: zusätzlich Irrtum über die Vergleichsgrundlage). -/
inductive LesartVergleichIrrtum where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Kann der Irrtum den Vergleich ungültig machen? Notwendige Bedingung: Der Irrtum betrifft die Wesenheit der Person oder des Gegenstandes, nach der Rechtsprechung zusätzlich die Vergleichsgrundlage. -/
def irrtumKannUngueltigMachen (l : LesartVergleichIrrtum) (wesenheitPerson wesenheitGegenstand vergleichsgrundlage : Bool) : Bool :=
  (wesenheitPerson || wesenheitGegenstand) &&
    (match l with
     | .wortlaut => true
     | .rechtsprechung => vergleichsgrundlage)

/-- **Befund (§ 1385):** Nach dem Wortlaut kann der Irrtum den Vergleich genau bei Betroffenheit von Person oder Gegenstand ungültig machen. -/
theorem irrtum_wortlaut_gdw (p g v : Bool) :
    irrtumKannUngueltigMachen .wortlaut p g v = true ↔ (p = true ∨ g = true) := by
  cases p <;> cases g <;> simp [irrtumKannUngueltigMachen]

/-- **Befund (Spannung zu § 1385):** Was die Rechtsprechung zulässt, lässt auch der Wortlaut zu. -/
theorem irrtum_rechtsprechung_enger (p g v : Bool) :
    irrtumKannUngueltigMachen .rechtsprechung p g v = true → irrtumKannUngueltigMachen .wortlaut p g v = true := by
  cases p <;> cases g <;> cases v <;> simp [irrtumKannUngueltigMachen]

/-- **Befund (Spannung zu § 1385):** Die Lesarten weichen nur ab, wenn die Wesenheit betroffen, die Vergleichsgrundlage aber nicht betroffen ist. -/
theorem lesarten_irrtum_weichen_nur_ab (p g v : Bool) :
    irrtumKannUngueltigMachen .wortlaut p g v ≠ irrtumKannUngueltigMachen .rechtsprechung p g v ↔
      ((p = true ∨ g = true) ∧ v = false) := by
  cases p <;> cases g <;> cases v <;> simp [irrtumKannUngueltigMachen]

/-! ## Verkürzung und neue Urkunden (§§ 1386, 1387 ABGB) -/

/-- Zwei Lesarten zu § 1386: Wortlaut (Ausschluss stets) und Rechtsprechung (RS0018896: Ausschluss nur für den bereinigten Anspruch). -/
inductive LesartVerkuerzung where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Kann der Vergleich wegen Verletzung über die Hälfte angefochten werden? `some false`: nein; `some true`: ja; `none`: nicht entschieden. Bei Unredlichkeit sagt der Wortlaut nichts. -/
def verkuerzungAnfechtbar (l : LesartVerkuerzung) (redlich betrifftBereinigtenAnspruch : Bool) : Option Bool :=
  if redlich then
    match l with
    | .wortlaut => some false
    | .rechtsprechung => some (!betrifftBereinigtenAnspruch)
  else none

/-- **Befund (§ 1386):** Bei redlich errichtetem Vergleich ist die Anfechtung nach dem Wortlaut stets ausgeschlossen. -/
theorem verkuerzung_redlich_wortlaut_ausgeschlossen (b : Bool) :
    verkuerzungAnfechtbar .wortlaut true b = some false := by
  simp [verkuerzungAnfechtbar]

/-- **Befund (Spannung zu § 1386):** Die Lesarten weichen nur ab, wenn der Vergleich redlich ist und die Verkürzung nicht den bereinigten Anspruch betrifft. -/
theorem lesarten_verkuerzung_weichen_nur_ab (r b : Bool) :
    verkuerzungAnfechtbar .wortlaut r b ≠ verkuerzungAnfechtbar .rechtsprechung r b ↔ (r = true ∧ b = false) := by
  cases r <;> cases b <;> simp [verkuerzungAnfechtbar]

/-- § 1387: Neu gefundene Urkunden entkräften einen redlich eingegangenen Vergleich nicht (`some false`); bei einem nicht redlichen sagt der Wortlaut nichts (`none`). -/
def urkundeEntkraeftet (redlich : Bool) : Option Bool :=
  if redlich then some false else none

/-- **Befund (§ 1387):** Bei Redlichkeit entkräftet keine neu gefundene Urkunde den Vergleich, auch wenn sie den gänzlichen Mangel eines Rechtes zeigt. -/
theorem urkunde_entkraeftet_nie_bei_redlichkeit : urkundeEntkraeftet true = some false ∧ urkundeEntkraeftet false = none := by
  simp [urkundeEntkraeftet]

/-! ## Rechenfehler (§ 1388 ABGB) -/

/-- § 1388: Bei offenbarem Rechnungsverstoß oder Fehler beim Summieren oder Abziehen gilt die richtige Summe (`some`), sonst sagt der Wortlaut nichts (`none`). Beträge in Cent. -/
def massgeblicheSummeCent (richtigCent : Nat) (offenbarerFehler : Bool) : Option Nat :=
  if offenbarerFehler then some richtigCent else none

/-- **Befund (§ 1388):** Bei offenbarem Fehler gilt die richtige Summe, nie die falsch angesetzte; sonst gibt es keine Aussage. -/
theorem rechnungsfehler_richtige_summe_gdw (r : Nat) (f : Bool) (m : Nat) :
    massgeblicheSummeCent r f = some m ↔ (f = true ∧ m = r) := by
  cases f <;> simp [massgeblicheSummeCent, eq_comm]

/-- Beispiele: Ehevergleich unzulässig; Vergleich über Anordnung nach Tod und bei Kenntnis ohne Kundmachung: Wortlaut unzulässig, Rechtsprechung zulässig; Irrtum nur über die Wesenheit des Gegenstandes ohne
    Vergleichsgrundlage; redlicher Vergleich mit Verkürzung eines nicht bereinigten Anspruchs; offenbarer Rechenfehler (Summe 1000 statt 1100). -/
theorem vergleich_gueltigkeit_beispiele :
    vergleichZulaessig .wortlaut .eheGueltigkeit true true true = some false ∧
    vergleichZulaessig .wortlaut .letzteAnordnung false true true = some false ∧
    vergleichZulaessig .rechtsprechung .letzteAnordnung false true true = some true ∧
    vergleichZulaessig .rechtsprechung .letzteAnordnung false false true = some false ∧
    irrtumKannUngueltigMachen .wortlaut false true false = true ∧ irrtumKannUngueltigMachen .rechtsprechung false true false = false ∧
    verkuerzungAnfechtbar .wortlaut true false = some false ∧ verkuerzungAnfechtbar .rechtsprechung true false = some true ∧
    massgeblicheSummeCent 1100 true = some 1100 ∧ massgeblicheSummeCent 1100 false = none := by
  decide

end AustrianLawLean.ABGB.VergleichGueltigkeit
