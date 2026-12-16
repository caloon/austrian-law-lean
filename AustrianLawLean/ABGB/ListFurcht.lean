import AustrianLawLean.Grundlagen.Wertung

/-!
# List, ungerechte Furcht, Dritte, entsprechende Anwendung und Rückstellung (§§ 870, 874, 875, 876, 877 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 870 (`NOR12018593`), § 874 (`NOR12018597`), § 875 (`NOR12018598`), § 876 (`NOR12018599`), § 877 (`NOR12018600`).

Zitate:
* **§ 870 ABGB:** „Wer von dem anderen Teile durch List oder durch ungerechte und gegründete Furcht (§ 55) zu einem Vertrage veranlaßt worden, ist ihn zu halten nicht verbunden.“
* **§ 874 ABGB:** „In jedem Falle muß derjenige, welcher einen Vertrag durch List oder ungerechte Furcht bewirket hat, für die nachtheiligen Folgen Genugthuung leisten.“
* **§ 875 ABGB:** „Ist einer der Vertragschließenden von einem Dritten durch List oder durch ungerechte und gegründete Furcht zu einem Vertrage bewogen; oder zu einer irrtümlichen Erklärung veranlaßt worden; so ist der Vertrag gültig. Nur in dem Falle, daß der andere Teil an der Handlung des Dritten teilnahm oder von derselben offenbar wissen mußte, kommen die §§ 870 bis 874 zur Anwendung.“
* **§ 876 ABGB:** „Die vorstehenden Bestimmungen (§§ 869 bis 875) finden entsprechende Anwendung auf sonstige Willenserklärungen, welche einer anderen Person gegenüber abzugeben sind.“
* **§ 877 ABGB:** „Wer die Aufhebung eines Vertrages aus Mangel der Einwilligung verlangt, muß dagegen auch alles zurückstellen, was er aus einem solchen Vertrage zu seinem Vortheile erhalten hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, jeweils die ersten zehn Treffer mit Text gelesen: `ris.py judikatur "ABGB §870"` (251 Treffer), `"ABGB §874"` (39 Treffer), `"ABGB §875"` (18 Treffer), `"ABGB §876"` (8 Treffer, alle gelesen), `"ABGB §877"` (106 Treffer). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 870, OGH RS0014790** (`ECLI:AT:OGH0002:1989:RS0014790`, 41 Entscheidungen, zuletzt 2025): »Für listige Irreführung ist rechtswidrige, vorsätzliche Täuschung erforderlich; grobe Fahrlässigkeit reicht nicht aus.« Weiter: Voraussetzung der Anfechtung nach § 870 sei, dass das Verhalten des Täuschenden und damit der Irrtum für den Vertragsabschluss kausal war; das müsse der Anfechtende behaupten und beweisen. Das Modell führt die Ursächlichkeit als Wertung `ursaechlich` und die List als Wertung `list`.
* **§ 870, OGH RS0014765** (`ECLI:AT:OGH0002:1975:RS0014765`, 26 Entscheidungen, siehe § 874): »Notwendig ist jedenfalls, dass der Irreführende positive Kenntnis davon hat, dass der andere Teil irrt und dass dieser Irrtum einen Einfluss auf den Willensentschluss hat«.
* **§ 870, OGH RS0014817** (`ECLI:AT:OGH0002:1963:RS0014817`, 46 Entscheidungen): »Schweigen kann insbesondere dann Arglist beinhalten, wenn der Schweigende eine ihm obliegende Aufklärungspflicht unterlässt.« **RS0014811** (`ECLI:AT:OGH0002:1979:RS0014811`, 75 Entscheidungen): Es bestehe keine allgemeine Rechtspflicht, den Geschäftspartner über alle Umstände aufzuklären; sie sei aber zu bejahen, wenn der andere Teil nach den Grundsätzen des redlichen Geschäftsverkehrs eine Aufklärung erwarten durfte. **RS0111165**: Wann die Aufklärungspflicht besteht, ergebe sich aus den Umständen des Einzelfalls. Die Aufklärungspflicht ist nicht modelliert; das Schweigen geht in die Wertung `list` ein.
* **§ 870, OGH RS0014779** (`ECLI:AT:OGH0002:1977:RS0014779`, 11 Entscheidungen, siehe § 874): »Der listig Irregeführte kann auch ohne Anfechtung des Vertrages Schadenersatz fordern.«
* **§ 870, OGH RS0014809, RS0014838, RS0032529, RS0016200, RS0014823** (je gelesen): Arglist beim Vergleich (RS0014809, RS0032529), Verjährungseinrede (RS0014838), Zurechnung des Gehilfen (RS0016200), Aufklärungspflicht des Verkäufers (RS0014823). Nicht modelliert.
* **§ 874, OGH RS0016298** (`ECLI:AT:OGH0002:1976:RS0016298`, 22 Entscheidungen, zuletzt 2025): »Die Schadenersatzpflicht nach § 874 ABGB greift auch dann Platz, wenn die arglistige Irreführung nicht durch den Vertragspartner, sondern durch einen Dritten erfolgt ist.« Siehe Spannungen.
* **§ 874, OGH RS0049409** (`ECLI:AT:OGH0002:1975:RS0049409`, 29 Entscheidungen) und **RS0013988** (`ECLI:AT:OGH0002:1979:RS0013988`, 15 Entscheidungen): Aus unter anderem § 874 werde das Bestehen vorvertraglicher Verpflichtungen abgeleitet; jeder Teil sei berechtigt, die Vorverhandlungen abzubrechen. Nicht modelliert.
* **§ 874, OGH RS0107864, RS0014750, RS0134498, RS0134560, RS0135454** (je gelesen): relative Berechnungsmethode beim Schaden (RS0107864, RS0014750, siehe `Irrtum`), Abschalteinrichtung bei Kraftfahrzeugen (RS0134498, RS0134560), Mittäterschaft des Vorstandsvorsitzenden einer Bank (RS0135454). Nicht modelliert.
* **§ 875, OGH RS0016310** (`ECLI:AT:OGH0002:1958:RS0016310`, 36 Entscheidungen, zuletzt 2019): »Der bevollmächtigte Vertreter einer Vertragspartei oder sonst ein Hilfsorgan, dessen sich die Vertragspartei bei dem Vertragsabschluss oder zur Vorbereitung desselben bedient, ist nicht Dritter im Sinne des § 875 ABGB.« **RS0016309** (`ECLI:AT:OGH0002:1971:RS0016309`, 36 Entscheidungen, zuletzt 2025): Wer auf der Seite des Erklärungsgegners steht, als dessen Organ oder Hilfsorgan aufgetreten ist und maßgeblich am Zustandekommen des Geschäftes mitgewirkt hat, sei nicht Dritter. Das ist die Lesart `ohneHilfsorgane`.
* **§ 875, OGH RS0134519** (`ECLI:AT:OGH0002:2023:RS0134519`, 9 Entscheidungen, zuletzt 2024): »„Teilnahme“ an der Handlung des Dritten setzt vorsätzliche Beteiligung voraus.« Das Modell nimmt `teilnahme` als Tatsache; die Anforderung des Vorsatzes ist nicht eigens modelliert.
* **§ 875, OGH RS0016200, RS0016312, RS0016303, RS0014806, RS0014862, RS0065360, RS0102180** (je gelesen): Zurechnung von Gehilfen (RS0016200, RS0016312), Haftung des Vertreters (RS0016303), Finanzierer und Verkäufer als Hilfsperson (RS0014806), Verhandlungsbeauftragter beim Bürgen (RS0014862), Wissenszurechnung (RS0065360), Aufklärungspflicht des Vertreters (RS0102180). Nicht modelliert.
* **§ 876, OGH RS0025291** (`ECLI:AT:OGH0002:1969:RS0025291`, 1 Entscheidung, 1969): »Die Anwendung der Bestimmungen der §§ 869 bis 875 ABGB kommt nur für die sogenannten empfangsbedürftigen Willenserklärungen in Betracht.« Das Modell bildet das in `entsprechendAnwendbar` ab; die Rechtsprechung sagt „nur“, der Wortlaut sagt nur „entsprechende Anwendung“ für sonstige Erklärungen gegenüber einer anderen Person.
* **§ 876, OGH RS0014100** (`ECLI:AT:OGH0002:1974:RS0014100`, 2 Entscheidungen, zuletzt 2023): Beim einseitigen empfangsbedürftigen Rechtsgeschäft sei der Empfänger Anfechtungsgegner; die Anfechtung müsse unverzüglich erklärt werden. **RS0028513, RS0016252, RS0013923, RS0016315, RS0025283, RS0025297** (je gelesen): Kündigung (RS0028513), Lösungsbefugnis (RS0016252), Gestaltungsrecht (RS0013923), Quittung (RS0016315, RS0025297), Schreibfehler (RS0025283). Nicht modelliert.
* **§ 877, OGH RS0016321** (`ECLI:AT:OGH0002:1954:RS0016321`, 55 Entscheidungen, zuletzt 2026): »Gemäß § 877 ABGB hat jeder Teil alles zurückzustellen, was er aus einem solchen Vertrag zu seinem Vorteil erlangt hat. Stehen beiden Teilen Rückforderungsansprüche zu, so brauchen diese nur Zug um Zug erfüllt zu werden.« Das Modell rechnet den Saldo, die Zug-um-Zug-Abwicklung ist nicht modelliert.
* **§ 877, OGH RS0016328** (`ECLI:AT:OGH0002:1983:RS0016328`, 16 Entscheidungen, zuletzt 2026): »§ 877 ABGB hat keinen eigenen Regelungsgehalt, sondern verweist auf das allgemeine Bereicherungsrecht.« Deshalb ist § 877 hier dünn modelliert.
* **§ 877, OGH RS0016327** (`ECLI:AT:OGH0002:1950:RS0016327`, 21 Entscheidungen, zuletzt 2026): »§ 877 ABGB ist auch auf solche Verträge anzuwenden, die gemäß § 879 ABGB nichtig sind.« **RS0127654**: Der Kondiktionsanspruch nach § 877 verjähre grundsätzlich erst in 30 Jahren. **RS0016343**: Mehrere Bereicherte haften nicht als Gesamtschuldner, sondern anteilig. **RS0016345, RS0016322, RS0016317, RS0016326, RS0016362** (je gelesen). Nicht modelliert.

## Spannungen

* „Dritter“ in § 875 Satz 1: Der Wortlaut sagt nur „von einem Dritten“; nach OGH RS0016310 und RS0016309 ist nicht Dritter, wer als Vertreter, Organ oder Hilfsorgan der Gegenseite beim Vertragsabschluss mitgewirkt hat. Beide Lesarten sind als `LesartDritter` geführt (`lesarten_dritter_weichen_nur_bei_hilfsorgan`, `lesarten_dritter_beispiel`).
* „List“ und „ungerechte und gegründete Furcht“ in § 870 sind Wertungen (`list`, `furcht`); der Verweis auf § 55 wurde nicht gelesen und ist nicht modelliert.
* § 877 sagt „alles zurückstellen, was er aus einem solchen Vertrage zu seinem Vortheile erhalten hat“; die Rechtsprechung nennt ihn eine Verweisung auf das Bereicherungsrecht (RS0016328). Die Höhe der Rückstellung im Einzelnen (angemessenes Entgelt, Nutzen) ist nicht modelliert.

### § 875 Satz 2: Genugtuung gegen Dritte (§ 874)
**Art:** Ergänzung

**Wortlaut:** § 875 Satz 2 „Nur in dem Falle, daß der andere Teil an der Handlung des Dritten teilnahm oder von derselben offenbar wissen mußte, kommen die §§ 870 bis 874 zur Anwendung.“ (`NOR12018598`)

**Rechtsprechung:** OGH RS0016298: »Die Schadenersatzpflicht nach § 874 ABGB greift auch dann Platz, wenn die arglistige Irreführung nicht durch den Vertragspartner, sondern durch einen Dritten erfolgt ist.«

**Modell:** Der Wortlaut lässt § 874 nur bei Teilnahme oder offenbarem Wissenmüssen des anderen Teils zu; die Rechtsprechung wendet ihn auch gegen den allein handelnden Dritten an. Beide Lesarten sind als `LesartGenugtuung` geführt (`lesarten_genugtuung_weichen_ab`, `lesarten_genugtuung_weichen_nur_bei_dritten`).

## Befunde

* **§§ 870, 875: Hat ein Dritter beeinflusst, ohne dass der andere Teil teilnahm oder wissen musste, bleibt der Vertrag gültig, auch wenn List oder Furcht und Ursächlichkeit feststehen (`dritter_allein_loest_nicht`); bei Teilnahme oder offenbarem Wissenmüssen löst die Beeinflussung die Bindung (`teilnahme_loest`); beeinflusst der andere Teil selbst, ist der Vertragsteil nicht verbunden (`anderer_teil_loest`); ohne Ursächlichkeit oder ohne List und Furcht bleibt er gebunden, auch wenn andere Wertungen offen sind (`ohne_ursache_gebunden`); bleibt die List offen, bleibt das Ergebnis offen (`offene_wertung_offen`).**
* **Lesarten zu „Dritter“ (§ 875): Sie weichen nur ab, wenn der Urheber ein Hilfsorgan des anderen Teils ist (`lesarten_dritter_weichen_nur_bei_hilfsorgan`, `lesarten_dritter_beispiel`).**
* **Lesarten zu § 874: `lesarten_genugtuung_weichen_ab`, `lesarten_genugtuung_weichen_nur_bei_dritten`.**
* **§ 876: Für Erklärungen, die keiner anderen Person gegenüber abzugeben sind, sagt § 876 nichts; das heißt nicht „nicht anwendbar“ (`nicht_empfangsbeduerftig_keine_aussage`).**
* **§ 877: Der Saldo ist die Differenz aus dem Geleisteten und dem Erhaltenen (`saldo_ist_differenz`); wer nichts erhalten hat, muss nichts zurückstellen (`nichts_erhalten_ganzer_anspruch`).**
* **Nicht-Leerheit:** `rueckabwicklung_beispiele`, `lesarten_dritter_beispiel`.

**Annahmen:** (1) Wer die Beeinflussung vorgenommen hat, die Teilnahme des anderen Teils und die Frage, ob eine Erklärung einer anderen Person gegenüber abzugeben ist, sind Tatsachen und Eingaben. (2) List, ungerechte und gegründete Furcht, Ursächlichkeit und „offenbar wissen mußte“ sind Wertungen (`ja`, `nein`, `offen`). (3) `bleibtGebunden` heißt nur: §§ 870 und 875 lösen die Bindung nicht; ein Irrtum nach § 871 und andere Gründe bleiben unberührt. (4) Die Beträge nach § 877 sind ganze Cent; § 877 sagt nicht, wie sich beide Ansprüche zueinander verhalten, das Modell führt nur den Saldo.

## Nicht modelliert

* § 870: Aufklärungspflicht und Schweigen als Arglist (RS0014817, RS0014811), Beweislast, Vergleichsanfechtung (RS0014809), Verweis auf § 55.
* §§ 874, 875: Höhe der Genugtuung, vorvertragliche Pflichten (RS0049409, RS0013988), Zurechnung von Gehilfen und Wissensvertretern (RS0016200, RS0016312, RS0065360), Haftung des Vertreters (RS0016303).
* § 876: die entsprechende Anwendung im Einzelnen (Kündigung, Quittung, Gestaltungsrechte), Anfechtungsfrist (RS0014100).
* § 877: Zug-um-Zug-Abwicklung (RS0016321, RS0016362), Bereicherungsrecht (RS0016328, RS0016322), Verjährung (RS0127654), mehrere Bereicherte (RS0016343).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 870, 874, 875, 876, 877 ABGB, OGH RS0016298, RS0016310, RS0134519, RS0016328 | `dritter_allein_loest_nicht`, `lesarten_dritter_weichen_nur_bei_hilfsorgan`, `lesarten_genugtuung_weichen_nur_bei_dritten`, `saldo_ist_differenz`

namespace AustrianLawLean.ABGB.ListFurcht

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## List und ungerechte Furcht (§§ 870, 874, 875 ABGB) -/

/-- Wer den Vertragsteil durch List oder ungerechte Furcht bewogen hat (§ 870, § 875). -/
inductive Urheber where
  /-- Der andere Vertragsteil selbst („von dem anderen Teile“). -/
  | andererTeil
  /-- Ein Gehilfe, Vertreter oder Verhandlungsbeauftragter des anderen Teils (Hilfsorgan). -/
  | hilfsorgan
  /-- Ein anderer Dritter. -/
  | sonstigerDritter
  deriving DecidableEq, Repr

/-- Wie „Dritter“ in § 875 gelesen wird. Der Wortlaut sagt nur „von einem Dritten“. -/
inductive LesartDritter where
  /-- Dritter ist jeder, der nicht der andere Vertragsteil ist (auch ein Gehilfe des anderen Teils). -/
  | jederAusserVertragsteil
  /-- Dritter ist nicht, wer auf der Seite des anderen Teils als Organ oder Hilfsorgan beim Vertragsabschluss mitgewirkt hat. -/
  | ohneHilfsorgane
  deriving DecidableEq, Repr

/-- Ist der Urheber ein Dritter im Sinn des § 875 nach der Lesart? -/
def Urheber.istDritter (l : LesartDritter) : Urheber → Bool
  | .andererTeil => false
  | .hilfsorgan => l == .jederAusserVertragsteil
  | .sonstigerDritter => true

/-- Die Lage einer Willensbeeinflussung. Tatsachen sind Bool, Wertungen des Wortlauts sind `Wertung`. Keine Voreinstellungen. -/
structure Lage where
  /-- Wer hat den Vertragsteil beeinflusst? -/
  urheber : Urheber
  /-- Der Vertragsteil wurde durch List veranlasst (Wertung). -/
  list : Wertung
  /-- Der Vertragsteil wurde durch ungerechte und gegründete Furcht (§ 55) veranlasst (Wertung). -/
  furcht : Wertung
  /-- Die Beeinflussung war für den Vertragsabschluss ursächlich (Wertung). -/
  ursaechlich : Wertung
  /-- Der andere Teil nahm an der Handlung des Dritten teil. -/
  teilnahme : Bool
  /-- Der andere Teil musste von der Handlung des Dritten offenbar wissen (Wertung). -/
  offenbarWissenMussen : Wertung
  deriving DecidableEq, Repr

/-- Ausgang nach §§ 870, 875. `bleibtGebunden` heißt nur, dass diese Vorschriften die Bindung nicht lösen (Irrtum nach § 871 und andere
    Gründe bleiben unberührt). -/
inductive Wirkung where
  /-- Der Vertragsteil ist nicht verbunden, den Vertrag zu halten. -/
  | nichtVerbunden
  /-- §§ 870 und 875 lösen die Bindung nicht. -/
  | bleibtGebunden
  /-- Es hängt an offenen Wertungen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Beeinflussung durch List oder ungerechte Furcht, ursächlich für den Vertrag. -/
def Lage.beeinflusst (l : Lage) : Wertung := und (oder l.list l.furcht) l.ursaechlich

/-- Die Zurechnung zum anderen Teil: Der andere Teil selbst; bei einem Dritten nur bei Teilnahme oder offenbarem Wissenmüssen (§ 875
    Satz 2). -/
def Lage.zurechenbar (a : LesartDritter) (l : Lage) : Wertung :=
  if l.urheber.istDritter a then oder (ofBool l.teilnahme) l.offenbarWissenMussen else ja

/-- §§ 870 und 875: Der Vertragsteil ist nicht gebunden, wenn er durch List oder ungerechte und gegründete Furcht zum Vertrag veranlasst
    wurde und die Beeinflussung dem anderen Teil zuzurechnen ist; ein Dritter allein genügt nicht (§ 875 Satz 1). -/
def Lage.wirkung (a : LesartDritter) (l : Lage) : Wirkung :=
  match und l.beeinflusst (l.zurechenbar a) with
  | .ja => .nichtVerbunden
  | .nein => .bleibtGebunden
  | .offen => .offen

/-- **Befund (§ 875 Satz 1):** Hat ein Dritter beeinflusst, ohne dass der andere Teil teilnahm oder wissen musste, bleibt der Vertrag
    gültig, auch wenn List oder Furcht und Ursächlichkeit feststehen. -/
theorem dritter_allein_loest_nicht (a : LesartDritter) :
    (Lage.mk .sonstigerDritter .ja .nein .ja false .nein).wirkung a = .bleibtGebunden := by
  cases a <;> decide

/-- **Befund (§ 875 Satz 2):** Nahm der andere Teil an der Handlung des Dritten teil oder musste er davon offenbar wissen, löst die
    Beeinflussung durch den Dritten die Bindung wie die des anderen Teils. -/
theorem teilnahme_loest (a : LesartDritter) :
    (Lage.mk .sonstigerDritter .ja .nein .ja true .nein).wirkung a = .nichtVerbunden ∧
    (Lage.mk .sonstigerDritter .ja .nein .ja false .ja).wirkung a = .nichtVerbunden := by
  cases a <;> decide

/-- **Befund (§§ 870, 875, feststehend schlägt offen nur bei feststehendem Gegenteil):** Steht bei der Beeinflussung durch den anderen Teil die
    List offen und die Furcht fest nicht vor, bleibt das Ergebnis offen. -/
theorem offene_wertung_offen (a : LesartDritter) :
    (Lage.mk .andererTeil .offen .nein .ja false .nein).wirkung a = .offen := by
  cases a <;> decide

/-- **Befund (§ 870):** Beeinflusst der andere Teil selbst durch List oder Furcht (ursächlich), ist der Vertragsteil nicht verbunden. -/
theorem anderer_teil_loest (a : LesartDritter) (t : Bool) (w : Wertung) :
    (Lage.mk .andererTeil .ja .nein .ja t w).wirkung a = .nichtVerbunden ∧
    (Lage.mk .andererTeil .nein .ja .ja t w).wirkung a = .nichtVerbunden := by
  cases a <;> cases t <;> cases w <;> decide

/-- **Befund (§ 870, feststehend schlägt offen):** Fehlt die Ursächlichkeit, oder liegen weder List noch Furcht vor, bleibt der Vertragsteil
    gebunden, auch wenn anderes offen ist. -/
theorem ohne_ursache_gebunden (a : LesartDritter) (u : Urheber) (l f : Wertung) (t : Bool) (w : Wertung) :
    (Lage.mk u l f .nein t w).wirkung a = .bleibtGebunden := by
  cases a <;> cases u <;> cases l <;> cases f <;> cases t <;> cases w <;> decide

/-- **Befund (Lesarten zu „Dritter“):** Die Lesarten weichen nur ab, wenn der Urheber ein Hilfsorgan ist. -/
theorem lesarten_dritter_weichen_nur_bei_hilfsorgan (l : Lage) (h : l.wirkung .jederAusserVertragsteil ≠ l.wirkung .ohneHilfsorgane) :
    l.urheber = .hilfsorgan := by
  obtain ⟨u, a, b, c, d, e⟩ := l
  cases u <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp_all [Lage.wirkung, Lage.zurechenbar, Lage.beeinflusst, Urheber.istDritter, und, oder, ofBool]

/-- **Befund (Lesarten zu „Dritter“), Nicht-Leerheit:** Ein Hilfsorgan des anderen Teils, das listig täuscht (ohne Teilnahme und ohne
    Wissenmüssen des anderen), löst die Bindung nach der Lesart ohne Hilfsorgane, nicht aber nach der anderen. -/
theorem lesarten_dritter_beispiel :
    (Lage.mk .hilfsorgan .ja .nein .ja false .nein).wirkung .jederAusserVertragsteil = .bleibtGebunden ∧
    (Lage.mk .hilfsorgan .ja .nein .ja false .nein).wirkung .ohneHilfsorgane = .nichtVerbunden := by
  decide

/-- Genugtuung (§ 874): Wer einen Vertrag durch List oder ungerechte Furcht bewirkt hat, muss für die nachteiligen Folgen Genugtuung leisten.
    Der Wortlaut des § 875 Satz 2 sagt, die §§ 870 bis 874 kämen nur bei Teilnahme oder offenbarem Wissen des anderen Teils zur
    Anwendung; die Rechtsprechung wendet § 874 auch an, wenn der Dritte allein handelte. -/
inductive LesartGenugtuung where
  /-- Gegen den Dritten besteht die Pflicht nach § 874 nur, wenn der andere Teil teilnahm oder offenbar wissen musste. -/
  | nurBeiZurechnung
  /-- Gegen den Dritten besteht die Pflicht nach § 874 auch ohne Zurechnung zum anderen Teil. -/
  | auchGegenAlleinhandelndenDritten
  deriving DecidableEq, Repr

/-- § 874 mit § 875: Hat der Handelnde (Vertragsteil oder Dritter) den Vertrag durch List oder ungerechte Furcht bewirkt? Gesucht ist, ob er
    zur Genugtuung verpflichtet ist. `bewirkt` ist die Wertung, ob er den Vertrag durch List oder Furcht bewirkt hat. -/
def genugtuungspflichtig (g : LesartGenugtuung) (dritterHandelte : Bool) (zugerechnet : Wertung) (bewirkt : Wertung) : Wertung :=
  if dritterHandelte && g == .nurBeiZurechnung then und bewirkt zugerechnet else bewirkt

/-- **Befund (Lesarten zu § 874):** Handelte der Dritte allein, ohne Zurechnung zum anderen Teil, besteht die Pflicht nur nach der Lesart
    der Rechtsprechung. -/
theorem lesarten_genugtuung_weichen_ab :
    genugtuungspflichtig .nurBeiZurechnung true .nein .ja = nein ∧ genugtuungspflichtig .auchGegenAlleinhandelndenDritten true .nein .ja = ja := by
  decide

/-- **Befund (Lesarten zu § 874):** Die Lesarten weichen nur ab, wenn ein Dritter handelte und die Zurechnung nicht feststeht. -/
theorem lesarten_genugtuung_weichen_nur_bei_dritten (d : Bool) (z b : Wertung)
    (h : genugtuungspflichtig .nurBeiZurechnung d z b ≠ genugtuungspflichtig .auchGegenAlleinhandelndenDritten d z b) :
    d = true ∧ z ≠ ja := by
  cases d <;> cases z <;> cases b <;> simp_all [genugtuungspflichtig, und]

/-! ## Entsprechende Anwendung auf sonstige Willenserklärungen (§ 876 ABGB) -/

/-- § 876: Die §§ 869 bis 875 gelten entsprechend für sonstige Willenserklärungen, die einer anderen Person gegenüber abzugeben sind.
    `some true` heißt: anzuwenden; `none`: § 876 trifft keine Aussage (Erklärung nicht an eine andere Person gerichtet). -/
def entsprechendAnwendbar (anderePersonGegenueber : Bool) : Option Bool :=
  if anderePersonGegenueber then some true else none

/-- **Befund (§ 876):** Für Erklärungen, die keiner anderen Person gegenüber abzugeben sind, sagt § 876 nichts; das heißt nicht „nicht anwendbar“. -/
theorem nicht_empfangsbeduerftig_keine_aussage : entsprechendAnwendbar false = none ∧ entsprechendAnwendbar true = some true := by
  decide

/-! ## Rückstellung bei Aufhebung (§ 877 ABGB) -/

/-- Die Rückabwicklung nach Aufhebung wegen Mangels der Einwilligung (§ 877), in Cent. -/
structure Rueckabwicklung where
  /-- Wert dessen, was der Aufhebende aus dem Vertrag zu seinem Vorteil erhalten hat und zurückstellen muss. -/
  erhaltenCent : Nat
  /-- Wert dessen, was der Aufhebende selbst geleistet hat und zurückfordert. -/
  geleistetCent : Nat
  deriving DecidableEq, Repr

/-- § 877: Wer die Aufhebung aus Mangel der Einwilligung verlangt, muss „dagegen auch alles zurückstellen, was er aus einem solchen
    Vertrage zu seinem Vortheile erhalten hat“. Beide Ansprüche bestehen; wie sie sich zueinander verhalten, sagt § 877 nicht. Hier:
    Beide Beträge unverändert, der Saldo (zugunsten des Aufhebenden) ist die Differenz. -/
def Rueckabwicklung.saldo (r : Rueckabwicklung) : Int := (r.geleistetCent : Int) - r.erhaltenCent

/-- **Befund (§ 877):** Die Rückstellungspflicht des Aufhebenden mindert seinen Anspruch, der Saldo ist die Differenz. -/
theorem saldo_ist_differenz (g e : Nat) : (Rueckabwicklung.mk e g).saldo = (g : Int) - e := by
  simp [Rueckabwicklung.saldo]

/-- **Befund (§ 877):** Wer nichts erhalten hat, muss nichts zurückstellen: Der Saldo ist die ganze Leistung. -/
theorem nichts_erhalten_ganzer_anspruch (g : Nat) : (Rueckabwicklung.mk 0 g).saldo = g := by
  simp [Rueckabwicklung.saldo]

/-- Beispiele (alle Ausgänge): Saldo positiv, null, negativ. -/
theorem rueckabwicklung_beispiele :
    (Rueckabwicklung.mk 40 100).saldo = 60 ∧ (Rueckabwicklung.mk 100 100).saldo = 0 ∧ (Rueckabwicklung.mk 150 100).saldo = -50 := by
  decide

end AustrianLawLean.ABGB.ListFurcht
