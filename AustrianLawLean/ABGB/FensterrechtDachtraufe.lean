import AustrianLawLean.Grundlagen.Wertung

/-!
# Dienstbarkeiten: Fensterrecht und Dachtraufe (§§ 488, 489 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 488 (`NOR12018216`, „Fensterrecht.“), § 489 (`NOR12018217`, „Recht der Dachtraufe.“). Der Begriff der Dienstbarkeit und ihr Regelinhalt stehen in `ABGB.Dienstbarkeiten`, die Kosten der Dachrinnen und Wasserkästen bei der Regenwasserableitung (§ 490) in `ABGB.DienstbarkeitKostenErhaltung`.

Zitate:
* **§ 488 ABGB:** „Das Fensterrecht gibt nur auf Licht und Luft Anspruch; die Aussicht muß besonders bewilligt werden. Wer kein Recht zur Aussicht hat, kann angehalten werden, das Fenster zu vergittern. Mit dem Fensterrechte ist die Schuldigkeit verbunden, die Oeffnung zu verwahren; wer diese Verwahrung vernachlässiget, haftet für den daraus entstehenden Schaden.“
* **§ 489 ABGB:** „Wer das Recht der Dachtraufe besitzt, kann das Regenwasser auf das fremde Dach frey oder durch Rinnen abfließen lassen; er kann auch sein Dach erhöhen; doch muß er solche Vorkehrungen treffen, daß dadurch die Dienstbarkeit nicht lästiger werde. Eben so muß er häufig gefallenen Schnee zeitig hinwegräumen, wie auch die zum Abflusse bestimmten Rinnen unterhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 488 (5 Treffer) und § 489 (3 Treffer): alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **§ 488, OGH RS0011730** (`ECLI:AT:OGH0002:1975:RS0011730`): »Der Eigentümer kann auf seinem Grund Bauten aufführen oder Anpflanzungen vornehmen, welche dem Fenster des Nachbarn die Aussicht entziehen.« Das entspricht dem Wortlaut: Ohne besondere Bewilligung gibt das Fensterrecht keinen Anspruch auf Aussicht (Modell: `anspruch488`).
* **§ 488, OGH RS0010132** (`ECLI:AT:OGH0002:1962:RS0010132`): Fensteröffnungsrecht, Fensterrecht (Recht auf Licht und Luft); negative Feststellungsklage zur Feststellung des Nichtbestandes eines solchen Rechtes, Voraussetzungen und Unterschied zur actio negatoria (nur die Überschrift des Rechtssatzes gelesen). Nicht modelliert.
* **§ 488, OGH RS0015223** (`ECLI:AT:OGH0002:1963:RS0015223`): Auch die verneinende Dienstbarkeit, gegen den Grund des Nachbarn kein Fenster zu eröffnen, könne gültig vereinbart werden. **RS0004544**, **RS0011810**: Vollstreckung eines Bauverbots zur Sicherung des Fensterrechts und Abweisung eines Feststellungsbegehrens, Fenster nach außen zu öffnen. Nicht modelliert.
* **§ 489, OGH RS0105769** (`ECLI:AT:OGH0002:1996:RS0105769`): Bei der Dienstbarkeit der Dachtraufe gehe es nicht um das Recht des natürlichen Ablaufes des Regenwassers, sondern um dessen Sammlung in Rinnen oder anderweitige künstliche Ableitung, insbesondere auf das Dach des Nachbarn; für den natürlichen Ablauf brauche der Eigentümer keine Dienstbarkeit. Im Modell: `brauchtDienstbarkeit489`.
* **§ 489, OGH RS0105767** (`ECLI:AT:OGH0002:1996:RS0105767`): Die Begründung einer Dachschneelawinenservitut durch Ersitzung sei grundsätzlich zu verneinen, weil der Abgang von Dachlawinen keine erkennbare Rechtsausübung darstelle. **RS0011731**: Der Mieter habe nicht das Recht, die dem Hauseigentümer zustehenden Rechte selbst auszuüben. Nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder ausdrücklich liest:**
* § 488 Satz 2 sagt nur, wer kein Recht zur Aussicht hat, „kann angehalten werden“, das Fenster zu vergittern. Das Modell liest den Satz einseitig: Fehlt das Recht zur Aussicht, ist die Vergitterung verlangbar (`some true`); hat der Fensterberechtigte ein Recht zur Aussicht, schweigt die Vorschrift (`none`); sie sagt nicht, dass er nicht angehalten werden kann.
* § 488 Satz 3: Wer die Verwahrung „vernachlässiget“, „haftet für den daraus entstehenden Schaden“. Das Modell nimmt als Eingaben, ob die Verwahrung vernachlässigt wurde und ob der Schaden daraus entstanden ist; Kausalität und Verschulden prüft es nicht. Fehlt eines davon, trifft Satz 3 keine Aussage (`keineAussage`), das heißt nicht „keine Haftung“.
* § 488: „besonders bewilligt“ sagt nicht, in welcher Form die Bewilligung erteilt werden muss; das Modell nimmt sie als Tatsache der Eingabe.
* § 489 Satz 1: „frey“ kann auch den natürlichen Ablauf meinen; das Modell folgt für diesen Fall der Rechtsprechung (RS0105769, kein Dienstbarkeitserfordernis) und nimmt ihn aus der Dachtraufe aus (`natuerlicher_ablauf_ohne_dienstbarkeit`).
* § 489: „lästiger“ ist ein unbestimmter Rechtsbegriff; das Modell führt ihn als Wertung (`ja`, `nein`, `offen`) und lässt ein offenes Ergebnis offen (`erhoehung_nach_laestigkeit`). „Häufig gefallenen“ Schnee und „zeitig“ sind Tatsachenfragen der Eingabe (`pflichten_489`).
* § 489 Satz 1 sagt „kann auch sein Dach erhöhen; doch muß er solche Vorkehrungen treffen“: Ob die Erhöhung auch ohne die Vorkehrungen zulässig ist, wenn sie die Dienstbarkeit nicht lästiger macht, sagt der Wortlaut nicht; das Modell bemisst die Zulässigkeit allein nach der Lästigkeit.

## Befunde

* **§ 488: Licht und Luft gibt das Fensterrecht immer, die Aussicht nur bei besonderer Bewilligung (`anspruch_fensterrecht`); ohne Recht zur Aussicht ist die Vergitterung verlangbar (`vergitterung_gdw`), mit dem Recht sagt § 488 dazu nichts (`vergitterung_ohne_aussage`); die Haftung ist bei vernachlässigter Verwahrung mit daraus entstandenem Schaden bestimmt (`haftung488_gdw`).**
* **§ 489: Für Rinnen und die freie Ableitung auf das fremde Dach braucht es die Dienstbarkeit, für den natürlichen Ablauf nicht (`natuerlicher_ablauf_ohne_dienstbarkeit`); die Rinnen sind immer zu unterhalten, der Schnee nur, wenn er häufig fällt (`pflichten_489`); die Erhöhung des Daches ist zulässig, wenn sie die Dienstbarkeit nicht lästiger macht (`erhoehung_nach_laestigkeit`).**

**Annahmen:** (1) Alle Tatsachen (besondere Bewilligung, Recht zur Aussicht, vernachlässigte Verwahrung, Schaden, häufiger Schneefall) sind Eingaben ohne Voreinstellung; die Lästigkeit ist eine Wertung. (2) `none` und `keineAussage` heißen nur: Die Vorschrift regelt den Fall nicht; sie heißen nicht „nein“ und nicht „keine Haftung“. (3) Die Schadenshöhe und das Verschulden sind nicht modelliert.

## Nicht modelliert

* § 488: Feststellungsklage und actio negatoria (RS0010132), negative Fensterdienstbarkeit (RS0015223), Bauverbot und Exekution (RS0004544, RS0011810), Aussichtsentzug durch Bauten und Anpflanzungen im Einzelnen (RS0011730).
* § 489: Dachlawinen (RS0105767), Rechte des Mieters (RS0011731), Ausmaß der Erhöhung und Schnee im Einzelnen.
* Rechtsprechung zu diesen Paragraphen jenseits der gelesenen Treffer (alle Treffer der Abfrage wurden gelesen), VwGH und VfGH.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.FensterrechtDachtraufe

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Fensterrecht (§ 488 ABGB) -/

/-- Was ein Fenster dem Berechtigten bringen kann. -/
inductive Anspruch488 where
  | licht
  | luft
  | aussicht
  deriving DecidableEq, Repr

/-- § 488 ABGB Satz 1: Das Fensterrecht gibt nur auf Licht und Luft Anspruch; die Aussicht muss besonders bewilligt werden. Ergebnis: `true`, wenn der
    Anspruch besteht; `false`, wenn nicht (Aussicht ohne besondere Bewilligung). -/
def anspruch488 (a : Anspruch488) (aussichtBesondersBewilligt : Bool) : Bool :=
  match a with
  | .licht => true
  | .luft => true
  | .aussicht => aussichtBesondersBewilligt

/-- § 488 ABGB Satz 2: Wer kein Recht zur Aussicht hat, kann angehalten werden, das Fenster zu vergittern (`some true`). Hat er ein Recht zur Aussicht, regelt
    die Vorschrift den Fall nicht (`none`), es folgt nicht, dass er nicht angehalten werden kann. -/
def vergitterbar488 (hatRechtZurAussicht : Bool) : Option Bool :=
  if hatRechtZurAussicht then none else some true

/-- Ausgang der Haftungsfrage nach § 488 Satz 3. -/
inductive Haftung488 where
  /-- Der Berechtigte haftet für den daraus entstehenden Schaden. -/
  | haftet
  /-- § 488 Satz 3 regelt den Fall nicht. -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 488 ABGB Satz 3: Mit dem Fensterrecht ist die Schuldigkeit verbunden, die Öffnung zu verwahren; wer die Verwahrung vernachlässigt, haftet für den
    daraus entstehenden Schaden. Nur bei vernachlässigter Verwahrung und einem daraus entstandenen Schaden ist die Haftung bestimmt. -/
def haftung488 (verwahrungVernachlaessigt schadenDarausEntstanden : Bool) : Haftung488 :=
  if verwahrungVernachlaessigt && schadenDarausEntstanden then .haftet else .keineAussage

/-- **Befund (§ 488):** Licht und Luft gibt das Fensterrecht immer, die Aussicht nur bei besonderer Bewilligung. -/
theorem anspruch_fensterrecht (b : Bool) :
    anspruch488 .licht b = true ∧ anspruch488 .luft b = true ∧ (anspruch488 .aussicht b = true ↔ b = true) := by
  simp [anspruch488]

/-- **Befund (§ 488):** Wer kein Recht zur Aussicht hat, kann zur Vergitterung angehalten werden; sonst sagt § 488 nichts. -/
theorem vergitterung_gdw (r : Bool) : vergitterbar488 r = some true ↔ r = false := by
  cases r <;> simp [vergitterbar488]

/-- **Befund (§ 488):** Ein Recht zur Aussicht (besondere Bewilligung) schließt die Aussage des Satzes 2 aus. -/
theorem vergitterung_ohne_aussage : vergitterbar488 true = none := by
  simp [vergitterbar488]

/-- **Befund (§ 488):** Die Haftung ist nur bei vernachlässigter Verwahrung mit daraus entstandenem Schaden bestimmt. -/
theorem haftung488_gdw (v s : Bool) : haftung488 v s = .haftet ↔ (v = true ∧ s = true) := by
  cases v <;> cases s <;> simp [haftung488]

/-! ## Dachtraufe (§ 489 ABGB) -/

/-- Wie das Regenwasser abfließt. -/
inductive Ableitung489 where
  /-- Frei auf das fremde Dach. -/
  | freiAufFremdesDach
  /-- Durch Rinnen auf das fremde Dach. -/
  | durchRinnenAufFremdesDach
  /-- Natürlicher Ablauf (ohne Sammlung und künstliche Ableitung). -/
  | natuerlicherAblauf
  deriving DecidableEq, Repr

/-- § 489 ABGB Satz 1 und RS0105769: Die Dachtraufe ist die Sammlung in Rinnen oder die künstliche Ableitung auf das Dach des Nachbarn; für den natürlichen
    Ablauf braucht der Eigentümer keine Dienstbarkeit. Ergebnis: `true`, wenn die Ableitung eine Dienstbarkeit voraussetzt. -/
def brauchtDienstbarkeit489 (a : Ableitung489) : Bool :=
  match a with
  | .freiAufFremdesDach => true
  | .durchRinnenAufFremdesDach => true
  | .natuerlicherAblauf => false

/-- Die Pflichten des Berechtigten nach § 489 Satz 2 und 3. -/
inductive Pflicht489 where
  /-- Schnee, der häufig fällt, zeitig hinwegräumen. -/
  | schneeHinwegraeumen
  /-- Die zum Abfluss bestimmten Rinnen unterhalten. -/
  | rinnenUnterhalten
  deriving DecidableEq, Repr

/-- § 489 ABGB Satz 3: Der Berechtigte muss häufig gefallenen Schnee zeitig hinwegräumen und die zum Abfluss bestimmten Rinnen unterhalten. Die
    Schneepflicht gilt nur bei häufig gefallenem Schnee, sonst regelt § 489 sie nicht (`none`); die Rinnenpflicht gilt immer (`some true`). -/
def pflicht489 (p : Pflicht489) (schneeHaeufigGefallen : Bool) : Option Bool :=
  match p with
  | .schneeHinwegraeumen => if schneeHaeufigGefallen then some true else none
  | .rinnenUnterhalten => some true

/-- § 489 ABGB Satz 1: Der Berechtigte kann auch sein Dach erhöhen, doch muss er solche Vorkehrungen treffen, dass die Dienstbarkeit dadurch nicht lästiger wird.
    Die Erhöhung ist zulässig, wenn die Dienstbarkeit nicht lästiger wird; ob sie lästiger wird, ist eine Wertung der Eingabe (`ja` = wird lästiger). -/
def erhoehungZulaessig489 (wirdLaestiger : Wertung) : Wertung :=
  nicht wirdLaestiger

/-- **Befund (§ 489, RS0105769):** Rinnen und die freie Ableitung auf das fremde Dach brauchen eine Dienstbarkeit, der natürliche Ablauf nicht. -/
theorem natuerlicher_ablauf_ohne_dienstbarkeit :
    brauchtDienstbarkeit489 .natuerlicherAblauf = false ∧ brauchtDienstbarkeit489 .freiAufFremdesDach = true ∧
      brauchtDienstbarkeit489 .durchRinnenAufFremdesDach = true := by
  decide

/-- **Befund (§ 489):** Die Rinnen sind immer zu unterhalten; der Schnee nur, wenn er häufig fällt. -/
theorem pflichten_489 (h : Bool) :
    pflicht489 .rinnenUnterhalten h = some true ∧ (pflicht489 .schneeHinwegraeumen h = some true ↔ h = true) := by
  cases h <;> simp [pflicht489]

/-- **Befund (§ 489):** Die Erhöhung ist zulässig, wenn sie die Dienstbarkeit nicht lästiger macht; wird sie lästiger, ist sie es nicht; offen bleibt offen. -/
theorem erhoehung_nach_laestigkeit (w : Wertung) :
    (erhoehungZulaessig489 w = ja ↔ w = nein) ∧ (erhoehungZulaessig489 w = nein ↔ w = ja) ∧
      (erhoehungZulaessig489 w = offen ↔ w = offen) := by
  cases w <;> simp [erhoehungZulaessig489, nicht]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen. -/
theorem beispiele_fensterrecht_dachtraufe :
    anspruch488 .licht false = true ∧ anspruch488 .luft false = true ∧ anspruch488 .aussicht false = false ∧
    anspruch488 .aussicht true = true ∧ vergitterbar488 false = some true ∧ vergitterbar488 true = none ∧
    haftung488 true true = .haftet ∧ haftung488 true false = .keineAussage ∧ haftung488 false true = .keineAussage ∧
    brauchtDienstbarkeit489 .freiAufFremdesDach = true ∧ brauchtDienstbarkeit489 .natuerlicherAblauf = false ∧
    pflicht489 .schneeHinwegraeumen true = some true ∧ pflicht489 .schneeHinwegraeumen false = none ∧
    pflicht489 .rinnenUnterhalten false = some true ∧
    erhoehungZulaessig489 nein = ja ∧ erhoehungZulaessig489 ja = nein ∧ erhoehungZulaessig489 offen = offen := by
  decide

end AustrianLawLean.ABGB.FensterrechtDachtraufe
