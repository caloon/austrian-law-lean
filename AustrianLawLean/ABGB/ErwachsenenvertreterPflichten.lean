import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Erwachsenenschutz
import AustrianLawLean.ABGB.ObsorgeHaftung

/-!
# Pflichten des Vorsorgebevollmächtigten und Erwachsenenvertreters: Kontakt, Verschwiegenheit, Haftung, Personensorge, Bericht (§§ 247, 248, 249, 250, 251, 259 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Sechstes Hauptstück, Erster Abschnitt „Allgemeine Bestimmungen“: § 247 (`NOR40193053`, Überschrift „III. Besondere Rechte und Pflichten des Vertreters Kontakte“), § 248 (`NOR40193054`, „Verschwiegenheitspflicht“), § 249 (`NOR40204923`, „Haftung und Aufwandersatz“), § 250 (`NOR40193056`, „IV. Personensorge Vertretung in personenrechtlichen Angelegenheiten“), § 251 (`NOR40193057`, „Bemühung um Betreuung“), § 259 (`NOR40193065`, „VI. Gerichtliche Kontrolle“). Die Vertretungsarten, die Genehmigung in Vermögensangelegenheiten (§ 258) und die Behandlung (§§ 252 bis 257) stehen in `ABGB.Erwachsenenschutz` und `ABGB.ErwachsenenschutzBehandlung`; die Haftung der mit der Obsorge betrauten Person (§§ 227, 228) in `ABGB.ObsorgeHaftung` (§ 249 Abs 1 Satz 2 hat denselben Wortlaut wie § 228 und ruft dieselbe Rechnung auf); die Entschädigung des gerichtlichen Erwachsenenvertreters (§ 276) in `ABGB.ErwachsenenvertreterEntschaedigung`.

Zitate:
* **§ 247 ABGB:** „Ein Erwachsenenvertreter hat mit der vertretenen Person in dem nach den Umständen des Einzelfalls erforderlichen Ausmaß persönlichen Kontakt zu halten. Sofern ihm nicht ausschließlich Angelegenheiten übertragen worden sind, deren Besorgung vorwiegend Kenntnisse des Rechts oder der Vermögensverwaltung voraussetzen, soll der Kontakt mindestens einmal im Monat stattfinden.“
* **§ 248 ABGB:** „(1) Ein Vorsorgebevollmächtigter oder Erwachsenenvertreter ist, außer gegenüber dem Pflegschaftsgericht, zur Verschwiegenheit über alle ihm in Ausübung seiner Funktion anvertrauten oder bekannt gewordenen Tatsachen verpflichtet. (2) Ein Vorsorgebevollmächtigter oder Erwachsenenvertreter hat aber auf entsprechende Anfrage hin dem Ehegatten, eingetragenen Partner oder Lebensgefährten sowie den Eltern und Kindern der vertretenen Person über deren geistiges und körperliches Befinden und deren Wohnort sowie über seinen Wirkungsbereich Auskunft zu erteilen. Dies gilt nicht, soweit die vertretene Person etwas anderes verfügt hat, oder zu erkennen gibt, dass sie eine solche Auskunftserteilung nicht will, oder diese ihrem Wohl widerspricht. (3) Ein Vorsorgebevollmächtigter oder Erwachsenenvertreter ist weiters nicht zur Verschwiegenheit verpflichtet, soweit 1. ihn davon die insoweit entscheidungsfähige vertretene Person entbunden hat, 2. die vertretene Person zur Offenlegung verpflichtet ist oder 3. die Offenlegung zur Wahrung ihres Wohles erforderlich ist.“
* **§ 249 Abs 1 ABGB:** „Ein Vorsorgebevollmächtigter oder Erwachsenenvertreter haftet der vertretenen Person für jeden durch sein Verschulden verursachten Schaden. Das Gericht kann die Ersatzpflicht insoweit mäßigen oder ganz erlassen, als sie den Vertreter unter Berücksichtigung aller Umstände, insbesondere des Grades des Verschuldens oder seines besonderen Naheverhältnisses zur vertretenen Person, unbillig hart träfe.“
* **§ 249 Abs 2 ABGB:** „Die zur zweckentsprechenden Ausübung der Vertretung notwendigen Barauslagen, die tatsächlichen Aufwendungen und die angemessenen Kosten einer zur Deckung der Haftung nach Abs. 1 abgeschlossenen Haftpflichtversicherung sind dem gewählten und gesetzlichen Erwachsenenvertreter von der vertretenen Person zu erstatten, soweit sie nach gesetzlichen Vorschriften nicht unmittelbar von Dritten getragen werden; ist der einzelne Nachweis dem Erwachsenenvertreter nicht zumutbar, so ist ein angemessener Pauschalbetrag zu erstatten. Für den gerichtlichen Erwachsenenvertreter gilt § 276 Abs. 4.“
* **§ 250 ABGB:** „(1) Ein Vorsorgebevollmächtigter oder Erwachsenenvertreter darf in Angelegenheiten, die in der Persönlichkeit der vertretenen Person oder deren familiären Verhältnissen gründen, nur dann tätig werden, wenn 1. diese von seinem Wirkungsbereich umfasst sind, 2. die vertretene Person nicht entscheidungsfähig ist, 3. nach dem Gesetz eine Stellvertretung nicht jedenfalls ausgeschlossen ist und 4. eine Vertretungshandlung zur Wahrung des Wohles der vertretenen Person erforderlich ist. (2) Gibt die vertretene Person zu erkennen, dass sie die geplante Vertretungshandlung ablehnt, so hat diese bei sonstiger Rechtsunwirksamkeit zu unterbleiben, es sei denn, das Wohl der vertretenen Person wäre sonst erheblich gefährdet. (3) In wichtigen Angelegenheiten der Personensorge hat ein Erwachsenenvertreter die Genehmigung des Gerichts einzuholen, sofern nicht Gefahr im Verzug vorliegt. (4) Das Recht der vertretenen Person auf persönliche Kontakte zu anderen Personen sowie ihr Schriftverkehr dürfen vom Vorsorgebevollmächtigten oder Erwachsenenvertreter nur eingeschränkt werden, wenn sonst ihr Wohl erheblich gefährdet wäre.“
* **§ 251 ABGB:** „Ein Erwachsenenvertreter ist nicht zur Betreuung der vertretenen Person verpflichtet. Ist sie aber nicht umfassend betreut, so hat er sich, unabhängig von seinem Wirkungsbereich, darum zu bemühen, dass ihr die gebotene medizinische und soziale Betreuung gewährt wird.“
* **§ 259 Abs 1 ABGB:** „Ein Erwachsenenvertreter hat dem Gericht jährlich über die Gestaltung und Häufigkeit seiner persönlichen Kontakte mit der vertretenen Person, ihren Wohnort, ihr geistiges und körperliches Befinden und die für sie im vergangenen Jahr besorgten und im kommenden Jahr zu besorgenden Angelegenheiten zu berichten. Näheres wird in den Verfahrensgesetzen bestimmt.“
* **§ 259 Abs 2 ABGB:** „Ein Erwachsenenvertreter, der mit der Verwaltung des Vermögens oder des Einkommens der vertretenen Person betraut ist, hat dem Gericht bei Antritt der Vermögenssorge nach gründlicher Erforschung des Vermögensstandes das Vermögen im Einzelnen anzugeben und in weiterer Folge Rechnung zu legen. Das Gericht hat seine Tätigkeit zur Vermeidung einer Gefährdung des Wohles der vertretenen Person zu überwachen und die dazu notwendigen Aufträge zu erteilen. Näheres wird in den Verfahrensgesetzen bestimmt.“
* **§ 259 Abs 3 und 4 ABGB:** „(3) Ein Vorsorgebevollmächtigter oder Erwachsenenvertreter ist verpflichtet, die Vollmachtsurkunde sowie die nach § 140h NO erforderlichen ärztlichen Zeugnisse bis zur Beendigung seiner Vertretung aufzubewahren und auf Verlangen des Gerichts diesem zu übermitteln. (4) Ist das Wohl einer vertretenen Person gefährdet, so hat das Gericht jederzeit von Amts wegen die zur Sicherung des Wohles nötigen Verfügungen zu treffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 247 (1 Treffer), § 248 (6 Treffer), § 249 (7 Treffer), § 250 (kein Treffer), § 251 (8 Treffer), § 259 (1 Treffer), alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **§ 259 Abs 4, OGH RS0132245** (`ECLI:AT:OGH0002:2018:RS0132245`, Normenkette §§ 246 Abs 3 Z 2 und 259 Abs 4): »Auch nach dem 2. Erwachsenenschutz-Gesetz besteht für den Betroffenen kein Recht auf freie Auswahl des gerichtlichen Erwachsenenvertreters. Maßgebend ist allein das Wohl des Betroffenen.« Das betrifft die Auswahl (siehe `ABGB.ErwachsenenvertretungBestellung`), nicht den Inhalt des § 259 Abs 4; das Modell führt nur, dass das Gericht bei Gefährdung des Wohls einzuschreiten hat (`gericht_muss_einschreiten`).
* **Nicht verwertet:** Alle übrigen Treffer betreffen die Fassung vor dem Zweiten Erwachsenenschutz-Gesetz (Vormund und Pflegebefohlene): zu § 247 **RS0102474**; zu § 248 **RS0049409**, **RS0102476**, **RS0048948**, **RS0048952**, **RS0048936**, **RS0048951**; zu § 249 **RS0075885**, **RS0047943**, **RS0006142**, **RS0058787**, **RS0008089**; zu § 251 **RS0102478**, **RS0048955**, **RS0007193**, **RS0086182**, **RS0086908**, **RS0048958**, **RS0086864**, **RS0048960**. **RS0048925** (»Die Pflegschaft wird mit dem Tode des Pflegebefohlenen aufgehoben.«) und **RS0049211** (zu § 249 alt: Genehmigung nach dem Tod des Pflegebefohlenen) tragen im RIS auch die Normenkette ‚§ 246 Abs 1 idF des 2.ErwSchG, § 272 Abs 2 Satz 1‘, also einen Bezug zum Ende der Vertretung, nicht zu § 249 neuer Fassung; nicht verwertet.

## Spannungen

Keine mit Beleg (Wortlaut gegen Rechtsprechung): Zum geltenden Text fand sich keine Entscheidung, die vom Wortlaut abweicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 249 Abs 2 spricht nur vom „gewählten und gesetzlichen Erwachsenenvertreter“; für den Vorsorgebevollmächtigten sagt Abs 2 nichts (Aufwandsersatz nach dem Recht des Bevollmächtigungsvertrags, § 1014 ABGB, ist nicht Gegenstand dieses Moduls); das Modell gibt dafür „nicht geregelt“ (`Aufwandsgrundlage.nichtGeregelt`).
* § 250 Abs 3 sagt, „ein Erwachsenenvertreter“ habe die Genehmigung des Gerichts einzuholen; der Vorsorgebevollmächtigte wird nicht genannt (Abs 1, 2 und 4 nennen beide). Das Modell liest Abs 3 wörtlich: keine Genehmigungspflicht des Vorsorgebevollmächtigten nach Abs 3 (`genehmigung250_nur_erwachsenenvertreter`).
* § 247 Satz 2 „soll“ ist eine Sollvorschrift; das Modell führt die Verletzung als Wertung, nicht als Nichtigkeit.
* § 259 Abs 1 sagt „jährlich“; wann genau berichtet werden muss, sagt der Wortlaut nicht (die Verfahrensgesetze bestimmen Näheres). Das Modell setzt zwölf Monate seit dem letzten Bericht (`berichtFaellig`).
* § 248 Abs 2 sagt „Dies gilt nicht, soweit …“; die drei Ausschlussgründe verbindet das Modell mit „oder“ (`auskunftspflicht248`).

## Befunde

* **§ 247: Der Kontakt soll mindestens einmal im Monat stattfinden, außer bei ausschließlich rechts- oder vermögensbezogenen Angelegenheiten (`monatskontaktVerletzt`, `monatskontakt_gdw`, `rechtsangelegenheiten_kein_monatskontakt`).**
* **§ 248: Gegenüber dem Pflegschaftsgericht besteht keine Verschwiegenheit; Angehörige haben auf Anfrage Anspruch auf Auskunft über Befinden, Wohnort und Wirkungsbereich, außer die Person verfügt anderes, will es nicht oder das Wohl widerspricht; sonst darf offengelegt werden bei Entbindung, Offenlegungspflicht oder Erforderlichkeit zur Wahrung des Wohls (`darfOffenlegen248`, `gericht_immer_offenlegen`, `auskunft_nur_angehoerigen`, `auskunft_nur_befinden_wohnort_wirkungsbereich`, `verfuegung_schliesst_auskunft_aus`).**
* **§ 249: Haftung für Verschulden mit Mäßigung wie in § 228 (`ersatz249_wie_obsorge`); Aufwandsersatz für den gewählten und gesetzlichen Erwachsenenvertreter, für den gerichtlichen nach § 276 Abs 4, nicht geregelt für den Vorsorgebevollmächtigten (`aufwandsgrundlage`, `erstattung249`, `pauschale_bei_unzumutbarkeit`).**
* **§ 250: Personenrechtliche Angelegenheiten nur bei vier Voraussetzungen zugleich (`personensorgeTaetig_gdw`, `ausschluss_schlaegt_offen`); bei Ablehnung ist die Handlung unwirksam, außer bei erheblicher Gefährdung (`wirkungAbs2`, `ablehnung_unwirksam_ohne_gefaehrdung`); Gerichtsgenehmigung in wichtigen Angelegenheiten für den Erwachsenenvertreter, nicht bei Gefahr im Verzug (`genehmigung250`, `gefahr_im_verzug_keine_genehmigung`, `genehmigung250_nur_erwachsenenvertreter`).**
* **§ 251: Keine Pflicht zur Betreuung; Pflicht zur Bemühung, wenn die Person nicht umfassend betreut ist, unabhängig vom Wirkungsbereich (`betreuungspflicht_keine`, `bemuehungspflicht251`, `wirkungsbereich_unerheblich`).**
* **§ 259: Jährlicher Bericht des Erwachsenenvertreters, Vermögensverzeichnis und Rechnungslegung bei Vermögensverwaltung, Aufbewahrung für beide Vertretungsarten, Einschreiten des Gerichts bei Gefährdung (`pflichten259`, `vorsorgebevollmaechtigter_kein_bericht`, `aufbewahrung_immer`, `berichtFaellig`, `bericht_grenze`, `gericht_muss_einschreiten`).**

**Annahmen:** (1) Wertungen (ob Angelegenheiten vorwiegend Kenntnisse des Rechts oder der Vermögensverwaltung voraussetzen, Wohl, erhebliche Gefährdung, Entscheidungsfähigkeit, Erforderlichkeit, Wichtigkeit, umfassende Betreuung) sind `Wertung`, nie vorbelegt; Tatsachen sind Eingaben ohne Voreinstellung. (2) „Jährlich“ heißt: zwölf Monate seit dem letzten Bericht, ganze Monate. (3) „Angehörige“ im Sinn des § 248 Abs 2 sind Ehegatte, eingetragener Partner, Lebensgefährte, Eltern und Kinder; das Modell fasst sie als Empfängerart zusammen. (4) Beträge sind ganze Cent.

## Nicht modelliert

* § 247: Das „erforderliche Ausmaß“ des persönlichen Kontakts im Einzelfall. § 248: Die Entscheidungsfähigkeit der vertretenen Person (nur als Tatsache der Entbindung), die Strafbarkeit der Verletzung.
* § 249: Der Schaden, das Verschulden (Tatsachen der Eingabe) und die Höhe der Mäßigung (siehe `ABGB.ObsorgeHaftung`); die Haftpflichtversicherung im Einzelnen.
* § 250 Abs 1: Welche Angelegenheiten ‚in der Persönlichkeit oder den familiären Verhältnissen gründen‘ und wann nach dem Gesetz eine Stellvertretung ausgeschlossen ist; Abs 4 (Einschränkung der Kontakte und des Schriftverkehrs nur bei erheblicher Gefährdung) ist eine Verweisung auf dieselbe Wertung und nur zitiert.
* § 251: Der Umfang der medizinischen und sozialen Betreuung. § 259: Der Inhalt von Bericht und Rechnungslegung im Einzelnen, das Verfahren (AußStrG), die ärztlichen Zeugnisse nach § 140h NO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 247, 248, 249, 250, 251, 259 ABGB, OGH RS0132245 | `monatskontakt_gdw`, `gericht_immer_offenlegen`, `ersatz249_wie_obsorge`, `personensorgeTaetig_gdw`, `ablehnung_unwirksam_ohne_gefaehrdung`, `bericht_grenze`

namespace AustrianLawLean.ABGB.ErwachsenenvertreterPflichten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.ABGB.Erwachsenenschutz

/-! ## § 247: Persönlicher Kontakt -/

/-- § 247 Satz 2: Der Kontakt soll mindestens einmal im Monat stattfinden, sofern dem Vertreter nicht ausschließlich Angelegenheiten übertragen sind, deren Besorgung vorwiegend
    Kenntnisse des Rechts oder der Vermögensverwaltung voraussetzt. `ja`: Die Sollvorschrift ist verletzt. -/
def monatskontaktVerletzt (ausschliesslichRechtOderVermoegen : Wertung) (kontakteImMonat : Nat) : Wertung :=
  und (nicht ausschliesslichRechtOderVermoegen) (ofBool (decide (kontakteImMonat = 0)))

/-- **Befund (§ 247 Satz 2):** Die Sollvorschrift ist feststehend verletzt genau dann, wenn nicht ausschließlich Rechts- oder Vermögensangelegenheiten übertragen sind und im Monat kein Kontakt
    stattfand. -/
theorem monatskontakt_gdw (w : Wertung) (n : Nat) : monatskontaktVerletzt w n = ja ↔ (w = nein ∧ n = 0) := by
  cases w <;> by_cases h : n = 0 <;> simp [monatskontaktVerletzt, Wertung.und, Wertung.nicht, ofBool, h]

/-- **Befund (§ 247 Satz 2):** Bei ausschließlich rechts- oder vermögensbezogenen Angelegenheiten ist kein Monatskontakt zu halten, auch ohne jeden Kontakt. -/
theorem rechtsangelegenheiten_kein_monatskontakt (n : Nat) : monatskontaktVerletzt ja n = nein := by
  by_cases h : n = 0 <;> simp [monatskontaktVerletzt, Wertung.und, Wertung.nicht, ofBool, h]

/-! ## § 248: Verschwiegenheit, Auskunft, Offenlegung -/

/-- Wem gegenüber offengelegt wird (§ 248). -/
inductive Empfaenger where
  /-- Das Pflegschaftsgericht (Abs 1: keine Verschwiegenheit). -/
  | pflegschaftsgericht
  /-- Ehegatte, eingetragener Partner, Lebensgefährte, Eltern oder Kinder der vertretenen Person (Abs 2). -/
  | angehoeriger
  /-- Jede andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Worüber Auskunft verlangt wird (§ 248 Abs 2). -/
inductive Gegenstand where
  /-- Das geistige und körperliche Befinden der vertretenen Person. -/
  | befinden
  /-- Der Wohnort. -/
  | wohnort
  /-- Der Wirkungsbereich des Vertreters. -/
  | wirkungsbereich
  /-- Anderes. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 248 Abs 2: Die Auskunftspflicht gegenüber Angehörigen auf Anfrage über Befinden, Wohnort und Wirkungsbereich; sie entfällt, soweit die Person etwas anderes verfügt hat oder zu
    erkennen gibt, dass sie die Auskunft nicht will, oder diese ihrem Wohl widerspricht. -/
def auskunftspflicht248 (e : Empfaenger) (g : Gegenstand) (angefragt verfuegtAnderes willNicht : Bool) (wohlWiderspricht : Wertung) : Wertung :=
  if e = .angehoeriger && g ≠ .sonstiges && angefragt then
    (if verfuegtAnderes || willNicht then nein else nicht wohlWiderspricht)
  else nein

/-- **Befund (§ 248 Abs 2 „Ehegatten … Eltern und Kindern“):** Nur Angehörige haben den Auskunftsanspruch. -/
theorem auskunft_nur_angehoerigen (g : Gegenstand) (a v w : Bool) (x : Wertung) (e : Empfaenger) (h : e ≠ .angehoeriger) :
    auskunftspflicht248 e g a v w x = nein := by
  cases e <;> simp_all [auskunftspflicht248]

/-- **Befund (§ 248 Abs 2):** Die Auskunft betrifft nur Befinden, Wohnort und Wirkungsbereich. -/
theorem auskunft_nur_befinden_wohnort_wirkungsbereich (a v w : Bool) (x : Wertung) :
    auskunftspflicht248 .angehoeriger .sonstiges a v w x = nein := by
  simp [auskunftspflicht248]

/-- **Befund (§ 248 Abs 2 Satz 2):** Hat die Person etwas anderes verfügt oder zu erkennen gegeben, dass sie die Auskunft nicht will, besteht keine Pflicht, auch wenn das Wohl offen ist. -/
theorem verfuegung_schliesst_auskunft_aus (g : Gegenstand) (x : Wertung) :
    auskunftspflicht248 .angehoeriger g true true false x = nein ∧ auskunftspflicht248 .angehoeriger g true false true x = nein := by
  cases g <;> simp [auskunftspflicht248]

/-- **Befund (§ 248 Abs 2 Satz 2 „oder diese ihrem Wohl widerspricht“):** Ohne Verfügung und ohne entgegenstehenden Willen besteht die Pflicht, wenn das Wohl nicht widerspricht, nicht, wenn es feststehend
    widerspricht, und bleibt offen, wenn das offen ist. -/
theorem auskunft_nach_wohl (g : Gegenstand) (h : g ≠ .sonstiges) :
    auskunftspflicht248 .angehoeriger g true false false nein = ja ∧ auskunftspflicht248 .angehoeriger g true false false ja = nein ∧
    auskunftspflicht248 .angehoeriger g true false false offen = offen ∧ auskunftspflicht248 .angehoeriger g false false false nein = nein := by
  cases g <;> simp_all [auskunftspflicht248] <;> exact ⟨rfl, rfl, rfl⟩

/-- § 248 Abs 1 und 3: Offenlegung ist ohne Verstoß gegen die Verschwiegenheit zulässig gegenüber dem Pflegschaftsgericht, bei Auskunftspflicht nach Abs 2, bei Entbindung durch die
    insoweit entscheidungsfähige vertretene Person, bei Offenlegungspflicht der vertretenen Person oder wenn sie zur Wahrung ihres Wohles erforderlich ist. -/
def darfOffenlegen248 (e : Empfaenger) (auskunft : Wertung) (entbunden offenlegungspflicht : Bool) (wohlErfordert : Wertung) : Wertung :=
  if e = .pflegschaftsgericht then ja
  else oder auskunft (oder (ofBool (entbunden || offenlegungspflicht)) wohlErfordert)

/-- **Befund (§ 248 Abs 1 „außer gegenüber dem Pflegschaftsgericht“):** Dem Pflegschaftsgericht gegenüber darf immer offengelegt werden. -/
theorem gericht_immer_offenlegen (a : Wertung) (e o : Bool) (w : Wertung) : darfOffenlegen248 .pflegschaftsgericht a e o w = ja := rfl

/-- **Befund (§ 248 Abs 1 und 3):** Gegenüber anderen Personen ist ohne Auskunftspflicht, Entbindung, Offenlegungspflicht und Erforderlichkeit zur Wahrung des Wohls keine Offenlegung zulässig;
    mit jedem einzelnen dieser Gründe schon. -/
theorem offenlegung_andere :
    darfOffenlegen248 .andere nein false false nein = nein ∧ darfOffenlegen248 .andere nein true false nein = ja ∧
    darfOffenlegen248 .andere nein false true nein = ja ∧ darfOffenlegen248 .andere nein false false ja = ja ∧
    darfOffenlegen248 .angehoeriger ja false false nein = ja ∧ darfOffenlegen248 .andere nein false false offen = offen := by
  decide

/-! ## § 249: Haftung und Aufwandsersatz -/

/-- § 249 Abs 1 Satz 2: Mäßigung der Ersatzpflicht wie in § 228 (dieselbe Rechnung wie `ObsorgeHaftung.ersatzNachMaessigung`). -/
def ersatz249 (schaden haerte erlass : Nat) : Nat := ObsorgeHaftung.ersatzNachMaessigung schaden haerte erlass

/-- **Befund (§ 249 Abs 1 Satz 2):** Die Mäßigung des Vertreters rechnet wie die der mit der Obsorge betrauten Person (§ 228). -/
theorem ersatz249_wie_obsorge (s h e : Nat) : ersatz249 s h e = ObsorgeHaftung.ersatzNachMaessigung s h e := rfl

/-- **Befund (§ 249 Abs 1 Satz 2):** Der Ersatz ist nie höher als der Schaden, und erlassen wird höchstens die Härte. -/
theorem ersatz249_grenzen (s h e : Nat) : ersatz249 s h e ≤ s ∧ s - ersatz249 s h e ≤ h := by
  exact ⟨ObsorgeHaftung.ersatz_nach_maessigung s h e, ObsorgeHaftung.erlass_hoechstens_haerte s h e⟩

/-- **Befund (§ 249 Abs 1 Satz 2, Zahlenbeispiele):** Von 1 000 Schaden werden bei einer Härte von 400 höchstens 400 erlassen; erlässt das Gericht 300, sind 700 zu ersetzen, bei 500 Erlass nur 400,
    sodass 600 zu ersetzen sind; ohne Härte oder ohne Erlass voller Ersatz; bei Erlass über dem Schaden nie weniger als null. -/
theorem ersatz249_beispiele :
    ersatz249 1000 400 300 = 700 ∧ ersatz249 1000 400 500 = 600 ∧ ersatz249 1000 400 0 = 1000 ∧ ersatz249 1000 0 500 = 1000 ∧ ersatz249 300 400 400 = 0 := by
  decide

/-- Die Grundlage des Anspruchs auf Aufwandsersatz nach § 249 Abs 2. -/
inductive Aufwandsgrundlage where
  /-- Abs 2 Satz 1: der gewählte und der gesetzliche Erwachsenenvertreter. -/
  | abs2
  /-- Abs 2 Satz 2: der gerichtliche Erwachsenenvertreter nach § 276 Abs 4. -/
  | paragraph276Abs4
  /-- Abs 2 regelt den Anspruch nicht (Vorsorgebevollmächtigter). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 249 Abs 2: Auf welcher Grundlage der Vertreter Aufwandsersatz verlangen kann. -/
def aufwandsgrundlage : Art → Aufwandsgrundlage
  | .vorsorgevollmacht => .nichtGeregelt
  | .gewaehlt => .abs2
  | .gesetzlich => .abs2
  | .gerichtlich => .paragraph276Abs4

/-- **Befund (§ 249 Abs 2):** Der gewählte und der gesetzliche Erwachsenenvertreter haben den Anspruch nach Abs 2, der gerichtliche nach § 276 Abs 4, für den Vorsorgebevollmächtigten
    sagt Abs 2 nichts. -/
theorem aufwandsgrundlage_gdw (a : Art) :
    aufwandsgrundlage a = .abs2 ↔ (a = .gewaehlt ∨ a = .gesetzlich) := by
  cases a <;> simp [aufwandsgrundlage]

/-- **Befund (§ 249 Abs 2):** Die Arten im Einzelnen: Der Vorsorgebevollmächtigte hat keine Grundlage in Abs 2, der gerichtliche Erwachsenenvertreter nach § 276 Abs 4, die beiden anderen nach
    Abs 2. -/
theorem aufwandsgrundlage_arten :
    aufwandsgrundlage .vorsorgevollmacht = .nichtGeregelt ∧ aufwandsgrundlage .gewaehlt = .abs2 ∧ aufwandsgrundlage .gesetzlich = .abs2 ∧
    aufwandsgrundlage .gerichtlich = .paragraph276Abs4 := by
  decide

/-- § 249 Abs 2: Zu erstatten sind die notwendigen Barauslagen, Aufwendungen und Versicherungskosten, soweit sie nicht unmittelbar von Dritten getragen werden; ist der Nachweis
    nicht zumutbar, ein angemessener Pauschalbetrag. -/
def erstattung249 (nachweisZumutbar : Bool) (aufwand vonDrittenGetragen pauschalbetrag : Nat) : Nat :=
  if nachweisZumutbar then aufwand - vonDrittenGetragen else pauschalbetrag

/-- **Befund (§ 249 Abs 2):** Bei zumutbarem Nachweis ist der Aufwand abzüglich des von Dritten Getragenen zu erstatten, bei Unzumutbarkeit der Pauschalbetrag. -/
theorem pauschale_bei_unzumutbarkeit (a d p : Nat) :
    erstattung249 true a d p = a - d ∧ erstattung249 false a d p = p := by
  exact ⟨rfl, rfl⟩

/-! ## § 250: Personensorge -/

/-- § 250 Abs 1: Der Vertreter darf in personenrechtlichen Angelegenheiten nur tätig werden, wenn sie von seinem Wirkungsbereich umfasst sind, die vertretene Person nicht entscheidungsfähig ist, eine
    Stellvertretung nicht jedenfalls ausgeschlossen ist und eine Vertretungshandlung zur Wahrung des Wohles erforderlich ist. -/
def personensorgeTaetig (umfasst : Bool) (nichtEntscheidungsfaehig : Wertung) (stellvertretungAusgeschlossen : Bool) (erforderlich : Wertung) : Wertung :=
  und (und (ofBool umfasst) nichtEntscheidungsfaehig) (und (ofBool (!stellvertretungAusgeschlossen)) erforderlich)

/-- **Befund (§ 250 Abs 1):** Der Vertreter darf feststehend tätig werden genau dann, wenn alle vier Voraussetzungen feststehen. -/
theorem personensorgeTaetig_gdw (u : Bool) (n : Wertung) (s : Bool) (e : Wertung) :
    personensorgeTaetig u n s e = ja ↔ (u = true ∧ n = ja ∧ s = false ∧ e = ja) := by
  cases u <;> cases n <;> cases s <;> cases e <;> simp [personensorgeTaetig, Wertung.und, ofBool]

/-- **Befund (§ 250 Abs 1, feststehend schlägt offen):** Ist der Wirkungsbereich nicht umfasst oder die Stellvertretung ausgeschlossen, darf der Vertreter nicht tätig werden, auch wenn die
    Wertungen offen sind. -/
theorem ausschluss_schlaegt_offen (n e : Wertung) (s : Bool) :
    personensorgeTaetig false n s e = nein ∧ personensorgeTaetig true n true e = nein := by
  cases n <;> cases e <;> exact ⟨rfl, rfl⟩

/-- Wirkung einer geplanten Vertretungshandlung bei Ablehnung durch die vertretene Person (§ 250 Abs 2). -/
inductive Wirkung250 where
  /-- Die Handlung ist (insoweit) nicht unwirksam. -/
  | wirksam
  /-- Die Handlung hat zu unterbleiben, sonst ist sie rechtsunwirksam. -/
  | unwirksam
  /-- Es hängt von der offenen Wertung ab, ob das Wohl erheblich gefährdet wäre. -/
  | offen
  deriving DecidableEq, Repr

/-- § 250 Abs 2: Gibt die vertretene Person zu erkennen, dass sie die Handlung ablehnt, hat sie zu unterbleiben (bei sonstiger Rechtsunwirksamkeit), es sei denn, das Wohl wäre sonst
    erheblich gefährdet. -/
def wirkungAbs2 (abgelehnt : Bool) (wohlErheblichGefaehrdet : Wertung) : Wirkung250 :=
  if abgelehnt then
    (match wohlErheblichGefaehrdet with
      | .ja => .wirksam
      | .nein => .unwirksam
      | .offen => .offen)
  else .wirksam

/-- **Befund (§ 250 Abs 2):** Bei Ablehnung ohne erhebliche Gefährdung ist die Handlung unwirksam; ohne Ablehnung oder bei erheblicher Gefährdung nicht; offen bleibt offen. -/
theorem ablehnung_unwirksam_ohne_gefaehrdung :
    wirkungAbs2 true nein = .unwirksam ∧ wirkungAbs2 true ja = .wirksam ∧ wirkungAbs2 true offen = .offen ∧
    (∀ w, wirkungAbs2 false w = .wirksam) := by
  refine ⟨rfl, rfl, rfl, fun w => ?_⟩
  cases w <;> rfl

/-- § 250 Abs 3: In wichtigen Angelegenheiten der Personensorge hat ein Erwachsenenvertreter (nicht der Vorsorgebevollmächtigte, siehe Wortlautfragen) die Genehmigung des Gerichts einzuholen,
    sofern nicht Gefahr im Verzug vorliegt. -/
def genehmigung250 (a : Art) (wichtig : Wertung) (gefahrImVerzug : Bool) : Wertung :=
  if a = .vorsorgevollmacht || gefahrImVerzug then nein else wichtig

/-- **Befund (§ 250 Abs 3):** Bei Gefahr im Verzug ist keine Genehmigung einzuholen, auch wenn die Angelegenheit wichtig ist. -/
theorem gefahr_im_verzug_keine_genehmigung (a : Art) (w : Wertung) : genehmigung250 a w true = nein := by
  cases a <;> simp [genehmigung250]

/-- **Befund (§ 250 Abs 3 „ein Erwachsenenvertreter“):** Der Vorsorgebevollmächtigte hat nach Abs 3 keine Genehmigung einzuholen; die drei Erwachsenenvertreter bei wichtigen Angelegenheiten
    ohne Gefahr im Verzug schon. -/
theorem genehmigung250_nur_erwachsenenvertreter :
    genehmigung250 .vorsorgevollmacht ja false = nein ∧ genehmigung250 .gewaehlt ja false = ja ∧ genehmigung250 .gesetzlich ja false = ja ∧
    genehmigung250 .gerichtlich ja false = ja ∧ genehmigung250 .gerichtlich nein false = nein ∧ genehmigung250 .gerichtlich offen false = offen := by
  decide

/-! ## § 251: Bemühung um Betreuung -/

/-- § 251 Satz 1: Ein Erwachsenenvertreter ist nicht zur Betreuung der vertretenen Person verpflichtet. -/
def betreuungspflicht : Bool := false

/-- **Befund (§ 251 Satz 1):** Es besteht keine Pflicht zur Betreuung. -/
theorem betreuungspflicht_keine : betreuungspflicht = false := rfl

/-- § 251 Satz 2: Ist die Person nicht umfassend betreut, hat der Vertreter sich unabhängig von seinem Wirkungsbereich darum zu bemühen, dass ihr die gebotene medizinische und soziale
    Betreuung gewährt wird (daher der ungenutzte Parameter). -/
def bemuehungspflicht251 (umfassendBetreut : Wertung) (_wirkungsbereichUmfasstBetreuung : Bool) : Wertung := nicht umfassendBetreut

/-- **Befund (§ 251 Satz 2):** Die Bemühungspflicht besteht, wenn die Person nicht umfassend betreut ist, und besteht nicht, wenn sie es ist (feststehend). -/
theorem bemuehungspflicht_gdw (b : Wertung) (w : Bool) : bemuehungspflicht251 b w = ja ↔ b = nein := by
  cases b <;> simp [bemuehungspflicht251, Wertung.nicht]

/-- **Befund (§ 251 „unabhängig von seinem Wirkungsbereich“):** Ob der Wirkungsbereich die Betreuung umfasst, ändert die Pflicht nicht. -/
theorem wirkungsbereich_unerheblich (b : Wertung) : bemuehungspflicht251 b true = bemuehungspflicht251 b false := rfl

/-! ## § 259: Gerichtliche Kontrolle -/

/-- Die Pflichten des Vertreters nach § 259 Abs 1 bis 3. -/
structure Pflichten259 where
  /-- Abs 1: jährlicher Bericht an das Gericht (Erwachsenenvertreter). -/
  bericht : Bool
  /-- Abs 2: Vermögensverzeichnis bei Antritt der Vermögenssorge. -/
  vermoegensangabe : Bool
  /-- Abs 2: Rechnungslegung. -/
  rechnung : Bool
  /-- Abs 3: Aufbewahrung der Vollmachtsurkunde und der ärztlichen Zeugnisse (Vorsorgebevollmächtigter oder Erwachsenenvertreter). -/
  aufbewahrung : Bool
  deriving DecidableEq, Repr

/-- § 259 Abs 1 bis 3: Bericht nur für Erwachsenenvertreter, Angabe und Rechnung bei Vermögensverwaltung durch einen Erwachsenenvertreter, Aufbewahrung für beide. -/
def pflichten259 (a : Art) (verwaltetVermoegen : Bool) : Pflichten259 where
  bericht := decide (a ≠ .vorsorgevollmacht)
  vermoegensangabe := decide (a ≠ .vorsorgevollmacht) && verwaltetVermoegen
  rechnung := decide (a ≠ .vorsorgevollmacht) && verwaltetVermoegen
  aufbewahrung := true

/-- **Befund (§ 259 Abs 1 „ein Erwachsenenvertreter“):** Der Vorsorgebevollmächtigte berichtet nicht; jeder Erwachsenenvertreter berichtet. -/
theorem vorsorgebevollmaechtigter_kein_bericht (v : Bool) :
    (pflichten259 .vorsorgevollmacht v).bericht = false ∧ (pflichten259 .gewaehlt v).bericht = true ∧ (pflichten259 .gesetzlich v).bericht = true ∧
    (pflichten259 .gerichtlich v).bericht = true := by
  cases v <;> decide

/-- **Befund (§ 259 Abs 2):** Vermögensverzeichnis und Rechnungslegung nur bei Vermögensverwaltung durch einen Erwachsenenvertreter. -/
theorem vermoegen_angabe_und_rechnung (a : Art) (v : Bool) :
    ((pflichten259 a v).vermoegensangabe = true ↔ (a ≠ .vorsorgevollmacht ∧ v = true)) ∧
    ((pflichten259 a v).rechnung = true ↔ (a ≠ .vorsorgevollmacht ∧ v = true)) := by
  cases a <;> cases v <;> simp [pflichten259]

/-- **Befund (§ 259 Abs 3):** Die Aufbewahrungspflicht trifft jede Art der Vertretung. -/
theorem aufbewahrung_immer (a : Art) (v : Bool) : (pflichten259 a v).aufbewahrung = true := rfl

/-- § 259 Abs 1: Der Bericht ist jährlich zu erstatten (zwölf Monate seit dem letzten Bericht, ganze Monate). -/
def berichtFaellig (monateSeitLetztemBericht : Nat) : Bool := decide (12 ≤ monateSeitLetztemBericht)

/-- **Befund (§ 259 Abs 1 „jährlich“):** Nach elf Monaten ist der Bericht noch nicht fällig, nach zwölf Monaten ja (Grenzfall beidseitig). -/
theorem bericht_grenze : berichtFaellig 11 = false ∧ berichtFaellig 12 = true ∧ berichtFaellig 0 = false := by
  decide

/-- § 259 Abs 4: Ist das Wohl der vertretenen Person gefährdet, hat das Gericht jederzeit von Amts wegen die nötigen Verfügungen zu treffen (`ja`: Pflicht des Gerichts; `nein`: keine
    Pflicht nach Abs 4; `offen`). -/
def gerichtMussEinschreiten (wohlGefaehrdet : Wertung) (_verfahrenAnhaengig : Bool) : Wertung := wohlGefaehrdet

/-- **Befund (§ 259 Abs 4 „jederzeit von Amts wegen“):** Das Einschreiten hängt nur von der Gefährdung ab, nicht davon, ob ein Verfahren anhängig ist. -/
theorem gericht_muss_einschreiten (w : Wertung) :
    gerichtMussEinschreiten w true = w ∧ gerichtMussEinschreiten w false = w := ⟨rfl, rfl⟩

end AustrianLawLean.ABGB.ErwachsenenvertreterPflichten
