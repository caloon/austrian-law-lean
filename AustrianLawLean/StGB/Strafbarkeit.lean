import AustrianLawLean.StGB.Bausteine

/-!
# Strafgesetzbuch — Grundlagen der Strafbarkeit: Unterlassung, Schuld, Irrtum, Zurechnungsunfähigkeit (§§ 0, 2, 4, 8, 9, 11 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 0 (Titel, in der Gesamtfassung keine eigene Bestimmung), § 2 (`NOR12029543`), § 4 (`NOR12029545`),
§ 8 (`NOR12029549`), § 9 (`NOR12029550`), § 11 (`NOR40105128`).

Die Bestimmungen liefern die Stufen „Tatbestand“ (§ 2) und „Schuld“ (§§ 4, 9, 11) sowie den Irrtum über einen rechtfertigenden
Sachverhalt (§ 8) für die Prüfstufen in `StGB.Bausteine` (`Bausteine.Pruefung`). Notwehr selbst (§ 3) steht in
`StGB.AllgemeinerTeil` (`AllgemeinerTeil.pruefeNotwehr`), dort auch der Wortlaut des § 7 Abs 1.

Zitate:
* **§ 0 StGB** (Titel): *Bundesgesetz vom 23. Jänner 1974 über die mit gerichtlicher Strafe bedrohten Handlungen (Strafgesetzbuch – StGB)*; es folgen die Fundstellen der Stammfassung und aller Novellen.
* **§ 2 StGB:** „Bedroht das Gesetz die Herbeiführung eines Erfolges mit Strafe, so ist auch strafbar, wer es unterläßt, ihn abzuwenden, obwohl er zufolge einer ihn im besonderen treffenden Verpflichtung durch die Rechtsordnung dazu verhalten ist und die Unterlassung der Erfolgsabwendung einer Verwirklichung des gesetzlichen Tatbildes durch ein Tun gleichzuhalten ist.“
* **§ 4 StGB:** „Strafbar ist nur, wer schuldhaft handelt.“
* **§ 8 StGB:** „Wer irrtümlich einen Sachverhalt annimmt, der die Rechtswidrigkeit der Tat ausschließen würde, kann wegen vorsätzlicher Begehung nicht bestraft werden. Er ist wegen fahrlässiger Begehung zu bestrafen, wenn der Irrtum auf Fahrlässigkeit beruht und die fahrlässige Begehung mit Strafe bedroht ist.“
* **§ 9 Abs 1 StGB:** „Wer das Unrecht der Tat wegen eines Rechtsirrtums nicht erkennt, handelt nicht schuldhaft, wenn ihm der Irrtum nicht vorzuwerfen ist.“
* **§ 9 Abs 2 StGB:** „Der Rechtsirrtum ist dann vorzuwerfen, wenn das Unrecht für den Täter wie für jedermann leicht erkennbar war oder wenn sich der Täter mit den einschlägigen Vorschriften nicht bekannt gemacht hat, obwohl er seinem Beruf, seiner Beschäftigung oder sonst den Umständen nach dazu verpflichtet gewesen wäre.“
* **§ 9 Abs 3 StGB:** „Ist der Irrtum vorzuwerfen, so ist, wenn der Täter vorsätzlich handelt, die für die vorsätzliche Tat vorgesehene Strafdrohung anzuwenden, wenn er fahrlässig handelt, die für die fahrlässige Tat.“
* **§ 11 StGB:** „Wer zur Zeit der Tat wegen einer Geisteskrankheit, wegen einer geistigen Behinderung, wegen einer tiefgreifenden Bewußtseinsstörung oder wegen einer anderen schweren, einem dieser Zustände gleichwertigen seelischen Störung unfähig ist, das Unrecht seiner Tat einzusehen oder nach dieser Einsicht zu handeln, handelt nicht schuldhaft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 0 (0 Treffer), § 2 (118 Treffer), § 4
(10 Treffer), § 8 (36 Treffer), § 9 (132 Treffer), § 11 (101 Treffer); bei mehr als zehn Treffern nur die ersten zehn gelesen.
Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 2, OGH **RS0089526** (`ECLI:AT:OGH0002:1986:RS0089526`, 13Os109/85, zuletzt 2026-09-22): »Wenn wenigstens ein mehrdeutiges, durch Mischung aktiver und passiver Verhaltenselemente gekennzeichnetes Tatverhalten vorliegt, ist vorrangig von der aktiven Herbeiführung des Erfolgs auszugehen ("Primat des Tuns").« (`pruefeUnterlassung`, Ausgang `tunVorrangig`)
* § 2, OGH **RS0089302** (`ECLI:AT:OGH0002:1971:RS0089302`, 9Os116/71, zuletzt 2022-01-18): »ob die Unterlassung in ihrem Unrechtsgehalt der Herbeiführung des Erfolges durch positives Tun annähernd gleichwertig und ihr aus diesem Grunde gleichzuhalten ist« (Gleichstellungskorrektiv, Feld `gleichwertig`)
* § 2, OGH **RS0089510** (`ECLI:AT:OGH0002:1990:RS0089510`, 14Os73/90, zuletzt 2025-03-04): »nur die Unterlassung einer Handlung, die gerade diesem möglich gewesen wäre, kann Unrechtsqualität haben« (Feld `abwendungMoeglich`)
* § 2, OGH **RS0089546** (`ECLI:AT:OGH0002:1983:RS0089546`, 11Os23/83, zuletzt 2023-03-08): »Der Vorsatz des Unterlassungstäters muß sich auf das Vorliegen der tatbestandsmäßigen Situation sowie auf die Möglichkeit einer eigenen erfolgsabwendenden Handlung beziehen und auch die eigene Garantenstellung umfassen.« (Vorsatz bleibt Sache des Delikts, nicht modelliert)
* § 2, OGH **RS0089094** (`ECLI:AT:OGH0002:1983:RS0089094`, 12Os121/82, zuletzt 2026-10-19): »Die Förderung einer Tat (im Sinne des § 12 dritter Fall StGB) kann nicht nur in einem aktiven Tun, sondern auch in einem Unterlassen bestehen, sofern dem Beitragstäter eine Garantenstellung hinsichtlich des vom unmittelbaren Täter beeinträchtigten Rechtsguts zukommt« (Verbindung zu `StGB.Beteiligung`)
* § 4, OGH **RS0088755** (`ECLI:AT:OGH0002:1992:RS0088755`, 11Os108/92, zuletzt 1994-09-08): »Das Strafgesetzbuch geht grundsätzlich von der Schuldfähigkeit des Täters aus und läßt Zurechnungsunfähigkeit als Ausnahme hievon nur aus den im § 11 StGB aufgezählten Gründen gelten.« (`ohne_zustand_nie_zurechnungsunfaehig`)
* § 4, OGH **RS0088807** (`ECLI:AT:OGH0002:1976:RS0088807`, 9Os111/75, zuletzt 1976-01-28): »Fehlt dem Täter das Unrechtsbewußtsein (Bewußtsein der Rechtswidrigkeit), so mangelt es an der Vorwerfbarkeit der Willensbildung« (Rechtsirrtum auf der Stufe Schuld, `schuldhaftW`)
* § 8, OGH **RS0089276** (`ECLI:AT:OGH0002:1994:RS0089276`, 1Ob4/94, zuletzt 2011-05-25): »§ 8 StGB erfaßt seinem Wortlaut nach den Fall, daß jemand über die rechtfertigende Situation als solche irrt, sonst aber im Rahmen des Rechts bleibt, also innerhalb der Grenze des betreffenden Erlaubnissatzes handelt.« (Feld `innerhalbErlaubnis`)
* § 8, OGH **RS0132391** (`ECLI:AT:OGH0002:2018:RS0132391`, 15Os128/18i, zuletzt 2024-10-08): »§ 8 StGB unterscheidet hinsichtlich der irrtümlichen Annahme eines rechtfertigenden Sachverhalts nicht nach den Gründen des Tatsachenirrtums und schließt die Vorsatzstrafbarkeit auch bei einem auf sthenischen Affekt beruhenden Irrtum aus.« (`grund_des_irrtums_unerheblich`)
* § 8, OGH **RS0089390** (`ECLI:AT:OGH0002:1983:RS0089390`, 11Os144/83, zuletzt 2026-05-06): »Notwehrüberschreitung aus sthenischen Affekten macht den Täter bei Putativnotwehr - ebenso wie im Fall einer tatsächlich gegebenen Notwehrsituation - für sein vorsätzliches Handeln verantwortlich.« (`sthenischer_putativexzess_vorsatz`)
* § 8, OGH **RS0089266** (`ECLI:AT:OGH0002:1993:RS0089266`, 13Os146/93, zuletzt 2026-05-06): »Sowohl Notwehrüberschreitung aus asthenischem Affekt (§ 3 Abs 2 StGB) als auch Putativnotwehr (§ 8 StGB) und demzufolge auch Putativnotwehrexzeß schließen jedenfalls die Strafbarkeit für vorsätzliche Tatbegehung aus« (`asthenischer_putativexzess_kein_vorsatz`)
* § 8, OGH **RS0089263** (`ECLI:AT:OGH0002:1977:RS0089263`, 10Os74/77, zuletzt 2020-08-20): »Bei Beurteilung der Anlasstat nach § 21 Abs 1 StGB ist ein auf den Zustand nach § 11 StGB zurückzuführender Tatirrtum im Sinne § 8 StGB unbeachtlich.« (Verbindung zu `StGB.VorbeugendeMassnahmen`, nicht modelliert)
* § 9, OGH **RS0089540** (`ECLI:AT:OGH0002:1976:RS0089540`, 12Os70/76, zuletzt 2023-08-30): »Zur Annahme des (zumindest bedingten) Unrechtsbewußtseins genügt es, daß der Täter allgemein um das rechtliche Verbotensein seines Verhaltens weiß.«
* § 9, OGH **RS0102148** (`ECLI:AT:OGH0002:1996:RS0102148`, 11Os5/96, zuletzt 2021-09-14): »Ein schuldausschließender Rechtsirrtum liegt dann nicht vor, wenn der Täter wenigstens den Widerspruch seines Verhaltens zur Rechtsordnung erkennt; die Strafbarkeit seines Verhaltens muß er dagegen nicht erkennen« (Feld `unrechtErkannt`)
* § 9, OGH **RS0089613** (`ECLI:AT:OGH0002:1994:RS0089613`, 15Os103/94, zuletzt 2021-10-18): »Die Vorwerfbarkeit eines Rechtsirrtums kann insbesondere dann ausgeschlossen sein, wenn fachkundiger Rat einer verlässlichen, sachlich kompetenten Stelle, die über den gesamten Sachverhalt informiert wird, eingeholt wird.« (geht in die Wertungen von § 9 Abs 2 ein)
* § 11, OGH **RS0088967** (`ECLI:AT:OGH0002:1982:RS0088967`, 10Os10/82, zuletzt 2026-06-30): »Zurechnungsunfähigkeit schließt wohl (das "biologische" Schuldelement und damit) die Schuldfähigkeit, keineswegs jedoch ein vorsätzliches Handeln im Sinn des § 5 StGB aus.« (`zurechnungsunfaehig_laesst_tatbestand`)
* § 11, OGH **RS0089826** (`ECLI:AT:OGH0002:1977:RS0089826`, 11Os23/77, zuletzt 2026-02-11): »Es gibt keinen allgemeinen Erfahrungssatz, daß jeder Mensch bei einer Blutalkoholkonzentration von über drei Promille zurechnungsunfähig ist.« (keine Promillegrenze im Modell)
* § 11, OGH **RS0089865** (`ECLI:AT:OGH0002:1988:RS0089865`, 15Os75/87, zuletzt 2024-04-23): »Durch einen in § 11 StGB beschriebenen Zustand allein wird eine Zusatzfrage nach Zurechnungsunfähigkeit in bezug auf ein Vorsatzdelikt noch nicht indiziert« (Zustand und Unfähigkeit getrennt: `zurechnungsunfaehigW`)
* Gelesen und gestrichen (Verfahrensrecht, Einzelfall oder nicht zu diesen Stellen): § 2 RS0129855, RS0094297, RS0101367, RS0089239, RS0089122; § 4 RS0088761, RS0124024, RS0088785, RS0088758, RS0088805, RS0088794, RS0088819, RS0088788; § 8 RS0089282, RS0089382, RS0089270, RS0125734, RS0089823; § 9 RS0088149, RS0088950, RS0089776, RS0087951, RS0089684, RS0089519, RS0089617; § 11 RS0130970, RS0089704, RS0089898, RS0119623, RS0089683, RS0089931, RS0090365.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 8 Satz 1 sagt nicht, was gilt, wenn der Täter über den Sachverhalt irrt **und** die Grenzen der (vermeintlichen) Notwehr
  überschreitet (Putativnotwehrexzess). Die Rechtsprechung behandelt das wie § 3 Abs 2 (RS0089276, RS0089266, RS0089390): der
  asthenische Exzess schließt den Vorsatz aus, der sthenische nicht. Für einen Exzess ohne Affekt nennen die gelesenen Rechtssätze
  nichts; das Modell gibt dort keinen Vorsatzausschluss (Analogie zu § 3 Abs 2, der nur Bestürzung, Furcht oder Schrecken
  privilegiert).

## Befunde

* **Grund des Irrtums unerheblich (`grund_des_irrtums_unerheblich`):** Bleibt der Täter in den Grenzen des vermeintlichen
  Erlaubnissatzes, schließt § 8 den Vorsatz aus, auch wenn der Irrtum auf Wut beruht (RS0132391).
* **Putativnotwehrexzess (`sthenischer_putativexzess_vorsatz`, `asthenischer_putativexzess_kein_vorsatz`):** Überschreitet der
  Täter auch die vermeintlichen Grenzen, entscheidet der Affekt wie bei § 3 Abs 2.
* **Zurechnungsunfähigkeit braucht beides (`ohne_zustand_nie_zurechnungsunfaehig`, `zustand_allein_genuegt_nicht`):** einen der
  vier Zustände des § 11 **und** die Unfähigkeit zur Einsicht oder zum Handeln danach.
* **Vorwerfbarer Rechtsirrtum lässt die Strafdrohung (`rechtsirrtum_vorwerfbar_strafdrohung_bleibt`):** Nach § 9 Abs 3 bleibt es
  bei der Strafdrohung der Schuldform; nur der nicht vorwerfbare Irrtum schließt die Schuld aus (`schuldhaftW`,
  `strafdrohungNachRechtsirrtum`). Wo sich die Frage nicht stellt, setzt der Aufrufer `Rechtsirrtum.keiner`.
* **Unterlassung ist kein Auffangtatbestand (`kein_erfolgsdelikt_kein_paragraph2`):** Droht das Gesetz nicht die Herbeiführung
  eines Erfolges mit Strafe, greift § 2 nicht; das Ergebnis heißt „§ 2 nicht anwendbar“, nicht „straflos“.

**Annahmen:**
* Unbestimmte Rechtsbegriffe (Garantenpflicht, Gleichwertigkeit, leichte Erkennbarkeit, Einsichtsfähigkeit) sind Wertungen.
* Putativnotwehrexzess ohne Affekt: kein Vorsatzausschluss (siehe Wortlautfragen).

## Nicht modelliert

* @nicht-modelliert p0: Titel des Gesetzes und Verzeichnis der Fundstellen (Stammfassung und Novellen); keine Rechtsregel.
* Die Garantenstellungen im Einzelnen (Gesetz, Vertrag, Ingerenz, Gefahrengemeinschaft) und die Vorsatzanforderungen beim
  Unterlassungsdelikt (RS0089546).
* Der Tatbildirrtum (§ 5 Abs 1, Vorsatz) und die Zusatzfragen im Geschworenenverfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 4, 8, 9, 11 StGB (Unterlassung, Schuld, Putativnotwehr, Rechtsirrtum, Zurechnungsunfähigkeit), OGH RS0089526, RS0089302, RS0132391, RS0089390, RS0089266, RS0102148 | `kein_erfolgsdelikt_kein_paragraph2`, `grund_des_irrtums_unerheblich`, `sthenischer_putativexzess_vorsatz`, `rechtsirrtum_faelle`, `zustand_allein_genuegt_nicht`

namespace AustrianLawLean.StGB.Strafbarkeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.StGB.Bausteine
open AustrianLawLean.StGB.AllgemeinerTeil (Affekt)

/-! ## Begehung durch Unterlassung (§ 2) -/

/-- Sachverhalt einer Unterlassung. -/
structure Unterlassung where
  /-- Bedroht das Gesetz die Herbeiführung eines Erfolges mit Strafe (Erfolgsdelikt)? -/
  erfolgsdelikt : Bool
  /-- Gibt es ein zur Anknüpfung geeignetes aktives Verhalten (Primat des Tuns, RS0089526)? -/
  aktivesTun : Bool
  /-- Trifft den Täter im besonderen eine Verpflichtung durch die Rechtsordnung, den Erfolg abzuwenden? -/
  garantenpflicht : Wertung := .offen
  /-- War dem Täter die erfolgsabwendende Handlung möglich (RS0089510)? -/
  abwendungMoeglich : Wertung := .offen
  /-- Ist die Unterlassung der Verwirklichung des Tatbildes durch ein Tun gleichzuhalten (RS0089302)? -/
  gleichwertig : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 2. -/
inductive UnterlassungErgebnis where
  /-- Es liegt ein aktives Tun vor; die Haftung knüpft daran an, § 2 ist nicht zu prüfen (RS0089526). -/
  | tunVorrangig
  /-- Kein Erfolgsdelikt: § 2 ist nicht anwendbar (nicht: straflos; echte Unterlassungsdelikte stehen im Besonderen Teil). -/
  | keinErfolgsdelikt
  /-- Die Unterlassung ist dem Tun gleichgestellt. -/
  | gleichgestellt
  /-- Eine Voraussetzung des § 2 fehlt fest. -/
  | nichtGleichgestellt
  /-- Eine Voraussetzung ist offen und keine fehlt fest. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 2 als eine Wertung: Garantenpflicht, Möglichkeit der Abwendung, Gleichwertigkeit. -/
def Unterlassung.voraussetzungenW (u : Unterlassung) : Wertung :=
  Wertung.und u.garantenpflicht (Wertung.und u.abwendungMoeglich u.gleichwertig)

/-- § 2 StGB: Prüfung einer Unterlassung.
    @key p2/t1 -/
def pruefeUnterlassung (u : Unterlassung) : UnterlassungErgebnis :=
  if u.aktivesTun then .tunVorrangig
  else if !u.erfolgsdelikt then .keinErfolgsdelikt
  else match u.voraussetzungenW with
    | .ja => .gleichgestellt
    | .nein => .nichtGleichgestellt
    | .offen => .offen

/-- **Befund:** Ohne Erfolgsdelikt greift § 2 nie, wie die anderen Voraussetzungen auch stehen. -/
theorem kein_erfolgsdelikt_kein_paragraph2 (u : Unterlassung) (ht : u.aktivesTun = false)
    (he : u.erfolgsdelikt = false) : pruefeUnterlassung u = .keinErfolgsdelikt := by
  simp [pruefeUnterlassung, ht, he]

/-- **Feststehend schlägt offen:** Fehlt die Garantenpflicht fest, ist die Unterlassung nicht gleichgestellt, auch wenn die
    Gleichwertigkeit offen ist. -/
theorem ohne_garantenpflicht_nicht_gleichgestellt (u : Unterlassung) (ht : u.aktivesTun = false)
    (he : u.erfolgsdelikt = true) (hg : u.garantenpflicht = .nein) : pruefeUnterlassung u = .nichtGleichgestellt := by
  simp [pruefeUnterlassung, ht, he, Unterlassung.voraussetzungenW, hg, Wertung.und]

/-- Nicht-Leerheit: alle fünf Ausgänge. -/
theorem beispiele_unterlassung :
    pruefeUnterlassung { erfolgsdelikt := true, aktivesTun := true } = .tunVorrangig ∧
    pruefeUnterlassung { erfolgsdelikt := false, aktivesTun := false, garantenpflicht := .ja } = .keinErfolgsdelikt ∧
    pruefeUnterlassung { erfolgsdelikt := true, aktivesTun := false, garantenpflicht := .ja, abwendungMoeglich := .ja,
                         gleichwertig := .ja } = .gleichgestellt ∧
    pruefeUnterlassung { erfolgsdelikt := true, aktivesTun := false, garantenpflicht := .ja, abwendungMoeglich := .nein }
      = .nichtGleichgestellt ∧
    pruefeUnterlassung { erfolgsdelikt := true, aktivesTun := false, garantenpflicht := .ja, abwendungMoeglich := .ja }
      = .offen := by
  decide

/-! ## Zurechnungsunfähigkeit (§ 11) -/

/-- Die Zustände des § 11 StGB. -/
inductive Zustand where
  | geisteskrankheit
  | geistigeBehinderung
  | tiefgreifendeBewusstseinsstoerung
  /-- Eine andere schwere, einem dieser Zustände gleichwertige seelische Störung. -/
  | gleichwertigeSeelischeStoerung
  /-- Kein Zustand des § 11. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 11 StGB: zurechnungsunfähig ist, wer wegen eines der Zustände unfähig ist, das Unrecht einzusehen (`einsichtsunfaehig`) oder
    nach dieser Einsicht zu handeln (`handlungsunfaehig`). Der Zustand ist eine Tatsache, die Unfähigkeit eine Wertung.
    @key p11/t1 -/
def zurechnungsunfaehigW (z : Zustand) (einsichtsunfaehig handlungsunfaehig : Wertung) : Wertung :=
  match z with
  | .keiner => .nein
  | _ => Wertung.oder einsichtsunfaehig handlungsunfaehig

/-- **Befund (RS0088755):** Ohne einen der Zustände des § 11 ist niemand zurechnungsunfähig. -/
theorem ohne_zustand_nie_zurechnungsunfaehig (e h : Wertung) : zurechnungsunfaehigW .keiner e h = .nein := rfl

/-- **Befund (RS0089865):** Der Zustand allein genügt nicht; die Unfähigkeit muss dazukommen. -/
theorem zustand_allein_genuegt_nicht :
    zurechnungsunfaehigW .tiefgreifendeBewusstseinsstoerung .nein .nein = .nein ∧
    zurechnungsunfaehigW .tiefgreifendeBewusstseinsstoerung .nein .ja = .ja ∧
    zurechnungsunfaehigW .tiefgreifendeBewusstseinsstoerung .offen .nein = .offen := by
  decide

/-! ## Rechtsirrtum (§ 9) -/

/-- Sachverhalt eines möglichen Rechtsirrtums. -/
structure Rechtsirrtum where
  /-- Erkennt der Täter das Unrecht der Tat (wenigstens den Widerspruch zur Rechtsordnung, RS0102148)? -/
  unrechtErkannt : Wertung := .offen
  /-- § 9 Abs 2 Fall 1: War das Unrecht für den Täter wie für jedermann leicht erkennbar? -/
  leichtErkennbar : Wertung := .offen
  /-- § 9 Abs 2 Fall 2: Hat sich der Täter mit den einschlägigen Vorschriften nicht bekannt gemacht, obwohl er dazu verpflichtet
      gewesen wäre? -/
  erkundigungspflichtVerletzt : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 9 Abs 2 StGB: Der Rechtsirrtum ist vorzuwerfen, wenn einer der beiden Fälle vorliegt.
    @key p9/abs2 -/
def Rechtsirrtum.vorwerfbarW (r : Rechtsirrtum) : Wertung := Wertung.oder r.leichtErkennbar r.erkundigungspflichtVerletzt

/-- § 9 Abs 1 StGB: Der Täter handelt (in Bezug auf das Unrechtsbewusstsein) schuldhaft, wenn er das Unrecht erkennt oder ihm der
    Irrtum vorzuwerfen ist.
    @key p9/abs1 -/
def Rechtsirrtum.schuldhaftW (r : Rechtsirrtum) : Wertung := Wertung.oder r.unrechtErkannt r.vorwerfbarW

/-- Kein Rechtsirrtum: Der Täter hat das Unrecht erkannt (für Aufrufer, bei denen sich die Frage nicht stellt). -/
def Rechtsirrtum.keiner : Rechtsirrtum := { unrechtErkannt := .ja }

/-- Folge eines (möglichen) Rechtsirrtums für die Strafdrohung. -/
inductive Folge9 where
  /-- § 9 Abs 1: nicht schuldhaft, der Irrtum ist nicht vorzuwerfen. -/
  | nichtSchuldhaft
  /-- Die Strafdrohung der Schuldform (§ 9 Abs 3, oder kein Irrtum). -/
  | rahmen (r : Strafrahmen)
  /-- Fahrlässiges Handeln, das Gesetz bedroht die fahrlässige Begehung aber nicht mit Strafe. -/
  | keineFahrlaessigkeitsdrohung
  /-- Ob der Irrtum vorzuwerfen ist, steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und 3 StGB: Ist der Irrtum vorzuwerfen (oder das Unrecht erkannt), gilt die Strafdrohung der Schuldform: bei Vorsatz
    die für die vorsätzliche Tat, bei Fahrlässigkeit die für die fahrlässige (`fahrlaessigRahmen = none`: keine solche Drohung);
    ist er nicht vorzuwerfen, handelt der Täter nicht schuldhaft; sonst offen.
    @key p9/abs3 -/
def strafdrohungNachRechtsirrtum (r : Rechtsirrtum) (s : Schuldform) (vorsatzRahmen : Strafrahmen)
    (fahrlaessigRahmen : Option Strafrahmen) : Folge9 :=
  match r.schuldhaftW with
  | .nein => .nichtSchuldhaft
  | .offen => .offen
  | .ja =>
    match s, fahrlaessigRahmen with
    | .vorsatz, _ => .rahmen vorsatzRahmen
    | .fahrlaessigkeit, some f => .rahmen f
    | .fahrlaessigkeit, none => .keineFahrlaessigkeitsdrohung

/-- **Befund (§ 9 Abs 3):** Der vorwerfbare Rechtsirrtum lässt die Strafdrohung der Schuldform: Bei Vorsatz bleibt es beim Rahmen
    der vorsätzlichen Tat (die Tat wird nicht zur fahrlässigen), bei Fahrlässigkeit beim Rahmen der fahrlässigen; der nicht
    vorwerfbare schließt die Schuld aus; ist die Vorwerfbarkeit offen, bleibt die Folge offen. -/
theorem rechtsirrtum_vorwerfbar_strafdrohung_bleibt (v f : Strafrahmen) :
    let vorwerfbar : Rechtsirrtum := { unrechtErkannt := .nein, leichtErkennbar := .ja }
    let nichtVorwerfbar : Rechtsirrtum :=
      { unrechtErkannt := .nein, leichtErkennbar := .nein, erkundigungspflichtVerletzt := .nein }
    strafdrohungNachRechtsirrtum vorwerfbar .vorsatz v (some f) = .rahmen v ∧
    strafdrohungNachRechtsirrtum vorwerfbar .fahrlaessigkeit v (some f) = .rahmen f ∧
    strafdrohungNachRechtsirrtum vorwerfbar .fahrlaessigkeit v none = .keineFahrlaessigkeitsdrohung ∧
    strafdrohungNachRechtsirrtum nichtVorwerfbar .vorsatz v (some f) = .nichtSchuldhaft ∧
    strafdrohungNachRechtsirrtum { unrechtErkannt := .nein } .vorsatz v (some f) = .offen ∧
    strafdrohungNachRechtsirrtum Rechtsirrtum.keiner .vorsatz v (some f) = .rahmen v := by
  simp [strafdrohungNachRechtsirrtum, Rechtsirrtum.schuldhaftW, Rechtsirrtum.vorwerfbarW, Rechtsirrtum.keiner,
    Wertung.oder]

/-- **Satz:** Wer das Unrecht nicht erkennt und dem der Irrtum fest nicht vorzuwerfen ist, handelt nicht schuldhaft; ist einer der
    beiden Fälle des Abs 2 gegeben, handelt er schuldhaft, auch wenn er das Unrecht nicht erkennt. -/
theorem rechtsirrtum_faelle :
    ({ unrechtErkannt := .nein, leichtErkennbar := .nein, erkundigungspflichtVerletzt := .nein } : Rechtsirrtum).schuldhaftW
      = .nein ∧
    ({ unrechtErkannt := .nein, leichtErkennbar := .ja } : Rechtsirrtum).schuldhaftW = .ja ∧
    ({ unrechtErkannt := .nein, erkundigungspflichtVerletzt := .ja } : Rechtsirrtum).schuldhaftW = .ja ∧
    ({ unrechtErkannt := .ja } : Rechtsirrtum).schuldhaftW = .ja ∧
    ({ unrechtErkannt := .nein } : Rechtsirrtum).schuldhaftW = .offen := by
  decide

/-! ## Schuld (§ 4) -/

/-- § 4 StGB: Strafbar ist nur, wer schuldhaft handelt. Die Stufe „Schuld“ der Prüfung: nicht zurechnungsunfähig (§ 11), kein
    nicht vorwerfbarer Rechtsirrtum (§ 9) und kein sonstiger Entschuldigungsgrund (etwa § 10, Wertung `entschuldigt`).
    @key p4/t1 -/
def schuldhaftW (zurechnungsunfaehig : Wertung) (irrtum : Rechtsirrtum) (entschuldigt : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht zurechnungsunfaehig) (Wertung.und irrtum.schuldhaftW (Wertung.nicht entschuldigt))

/-- **Befund (RS0088967):** Zurechnungsunfähigkeit lässt den Tatbestand (auch den Vorsatz) unberührt und schließt nur die Schuld
    aus: Bei erfülltem Tatbestand und fehlender Rechtfertigung ist der Ausgang „Schuld fehlt“, nicht „Tatbestand nicht erfüllt“. -/
theorem zurechnungsunfaehig_laesst_tatbestand (z : Zustand) (hz : z ≠ .keiner) (i : Rechtsirrtum) (en : Wertung) :
    ({ tatbestand := .ja, rechtswidrig := .ja,
       schuldhaft := schuldhaftW (zurechnungsunfaehigW z .ja .offen) i en } : Pruefung).ergebnis = .entschuldigt := by
  cases z <;> simp_all [zurechnungsunfaehigW, schuldhaftW, Pruefung.ergebnis, Wertung.oder, Wertung.nicht, Wertung.und]

/-- Schuld steht fest, wenn der Täter zurechnungsfähig ist, das Unrecht erkennt und kein Entschuldigungsgrund vorliegt. -/
theorem schuld_feststehend :
    schuldhaftW (zurechnungsunfaehigW .keiner .offen .offen) { unrechtErkannt := .ja } .nein = .ja ∧
    schuldhaftW .nein { unrechtErkannt := .nein, leichtErkennbar := .nein, erkundigungspflichtVerletzt := .nein } .nein
      = .nein ∧
    schuldhaftW .nein { unrechtErkannt := .ja } .offen = .offen := by
  decide

/-! ## Irrtümliche Annahme eines rechtfertigenden Sachverhalts (§ 8) -/

/-- Sachverhalt einer Putativrechtfertigung (etwa Putativnotwehr). -/
structure PutativLage where
  /-- Nimmt der Täter irrtümlich einen Sachverhalt an, der die Rechtswidrigkeit ausschließen würde? -/
  irrtum : Bool
  /-- Bleibt die Tat in den Grenzen des vermeintlichen Erlaubnissatzes (RS0089276)? `nein`: Putativexzess. -/
  innerhalbErlaubnis : Wertung := .offen
  /-- Gemütsbewegung bei einem Putativexzess (wie § 3 Abs 2; RS0089390, RS0089266). -/
  affekt : Affekt
  /-- Beruht der Irrtum (beim Exzess: die Überschreitung) auf Fahrlässigkeit? -/
  fahrlaessig : Wertung := .offen
  /-- Ist die fahrlässige Begehung mit Strafe bedroht? -/
  fahrlaessigBedroht : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 8. -/
inductive PutativErgebnis where
  /-- Kein Irrtum über einen rechtfertigenden Sachverhalt: § 8 ist nicht einschlägig. -/
  | keinIrrtum
  /-- Keine Strafe wegen vorsätzlicher Begehung; auch die fahrlässige Begehung ist fest nicht strafbar. -/
  | vorsatzAusgeschlossenFahrlaessigNicht
  /-- Keine Strafe wegen vorsätzlicher Begehung, aber wegen fahrlässiger Begehung (§ 8 Satz 2). -/
  | fahrlaessigeBegehung
  /-- Putativexzess ohne asthenischen Affekt: der Vorsatz ist nicht ausgeschlossen (RS0089390). -/
  | vorsatzNichtAusgeschlossen
  /-- Eine Voraussetzung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Fahrlässigkeitsfrage des § 8 Satz 2 (und beim asthenischen Exzess): Irrtum fahrlässig und fahrlässige Begehung bedroht. -/
def fahrlaessigAusgang (fahrlaessig bedroht : Wertung) : PutativErgebnis :=
  match Wertung.und fahrlaessig bedroht with
  | .ja => .fahrlaessigeBegehung
  | .nein => .vorsatzAusgeschlossenFahrlaessigNicht
  | .offen => .offen

/-- § 8 StGB samt Putativexzess nach der Rechtsprechung.
    @key p8/t1/satz1-2 -/
def pruefePutativ (l : PutativLage) : PutativErgebnis :=
  if !l.irrtum then .keinIrrtum
  else match l.innerhalbErlaubnis with
    | .ja => fahrlaessigAusgang l.fahrlaessig l.fahrlaessigBedroht
    | .nein =>
      match l.affekt with
      | .asthenisch => fahrlaessigAusgang l.fahrlaessig l.fahrlaessigBedroht
      | _ => .vorsatzNichtAusgeschlossen
    | .offen => .offen

/-- **Befund (RS0132391):** Bleibt der Täter in den Grenzen des Erlaubnissatzes, ist der Grund des Irrtums (auch ein sthenischer
    Affekt) unerheblich. -/
theorem grund_des_irrtums_unerheblich (l : PutativLage) (h : l.innerhalbErlaubnis = .ja) :
    pruefePutativ { l with affekt := .sthenisch } = pruefePutativ { l with affekt := .asthenisch } := by
  simp [pruefePutativ, h]

/-- **Satz (§ 8 Satz 1):** Bei einem Irrtum in den Grenzen des Erlaubnissatzes ist eine Bestrafung wegen vorsätzlicher Begehung
    ausgeschlossen. -/
theorem putativ_nie_vorsatz (l : PutativLage) (hi : l.irrtum = true) (h : l.innerhalbErlaubnis = .ja) :
    pruefePutativ l ≠ .vorsatzNichtAusgeschlossen := by
  simp only [pruefePutativ, hi, h, Bool.not_true, Bool.false_eq_true, ite_false, fahrlaessigAusgang]
  cases Wertung.und l.fahrlaessig l.fahrlaessigBedroht <;> decide

/-- **Befund (RS0089390):** Putativexzess aus sthenischem Affekt: der Vorsatz ist nicht ausgeschlossen. -/
theorem sthenischer_putativexzess_vorsatz (l : PutativLage) (hi : l.irrtum = true) (h : l.innerhalbErlaubnis = .nein)
    (ha : l.affekt = .sthenisch) : pruefePutativ l = .vorsatzNichtAusgeschlossen := by
  simp [pruefePutativ, hi, h, ha]

/-- **Befund (RS0089266):** Putativexzess aus asthenischem Affekt: der Vorsatz ist ausgeschlossen; es bleibt höchstens die
    fahrlässige Begehung. -/
theorem asthenischer_putativexzess_kein_vorsatz (l : PutativLage) (hi : l.irrtum = true) (h : l.innerhalbErlaubnis = .nein)
    (ha : l.affekt = .asthenisch) : pruefePutativ l ≠ .vorsatzNichtAusgeschlossen := by
  simp only [pruefePutativ, hi, h, ha, Bool.not_true, Bool.false_eq_true, ite_false, fahrlaessigAusgang]
  cases Wertung.und l.fahrlaessig l.fahrlaessigBedroht <;> decide

/-- Nicht-Leerheit: alle Ausgänge, an der Fahrlässigkeit beidseitig. -/
theorem beispiele_putativ :
    pruefePutativ { irrtum := false, affekt := .keiner } = .keinIrrtum ∧
    pruefePutativ { irrtum := true, innerhalbErlaubnis := .ja, affekt := .keiner, fahrlaessig := .ja,
                    fahrlaessigBedroht := .ja } = .fahrlaessigeBegehung ∧
    pruefePutativ { irrtum := true, innerhalbErlaubnis := .ja, affekt := .keiner, fahrlaessig := .nein }
      = .vorsatzAusgeschlossenFahrlaessigNicht ∧
    pruefePutativ { irrtum := true, innerhalbErlaubnis := .ja, affekt := .keiner, fahrlaessig := .ja,
                    fahrlaessigBedroht := .nein } = .vorsatzAusgeschlossenFahrlaessigNicht ∧
    pruefePutativ { irrtum := true, innerhalbErlaubnis := .nein, affekt := .keiner } = .vorsatzNichtAusgeschlossen ∧
    pruefePutativ { irrtum := true, affekt := .asthenisch } = .offen := by
  decide

/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `PutativErgebnis.offen`. -/
instance : Verfeinerbar PutativErgebnis := Verfeinerbar.flach PutativErgebnis.offen

/-- **Satz (Monotonie in der Fahrlässigkeitsfrage):** Wer die Fahrlässigkeit oder die Strafdrohung für fahrlässige Begehung
    entscheidet, ändert kein feststehendes Ergebnis. -/
theorem fahrlaessigAusgang_monoton :
    Monoton (fun p : Wertung × Wertung => fahrlaessigAusgang p.1 p.2) := by
  intro p q h
  show fahrlaessigAusgang p.1 p.2 = .offen ∨ fahrlaessigAusgang p.1 p.2 = fahrlaessigAusgang q.1 q.2
  have hm := Wertung.und_mono h.1 h.2
  rcases hm with hm | hm
  · left; simp [fahrlaessigAusgang, hm]
  · right; simp [fahrlaessigAusgang, hm]

end AustrianLawLean.StGB.Strafbarkeit
