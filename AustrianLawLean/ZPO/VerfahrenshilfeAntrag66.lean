import AustrianLawLean.ZPO.Verfahrenshilfe
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Antrag auf Verfahrenshilfe und Nachzahlung: Ergänzungen zu §§ 66 und 71 ZPO

Das Modul ergänzt `Verfahrenshilfe` um die Stellen der §§ 66 und 71, die dort fehlen: den Inhalt des Antrags (§ 66 Abs 1 Satz 1), das Vermögensbekenntnis mit Angaben, Belegen und Formblatt (Satz 2 und 3), die Verbesserung bei fehlendem Bekenntnis nach den §§ 84 und 85 (Satz 4), die Entscheidung auf der Grundlage des Bekenntnisses und seine Überprüfung (Abs 2 Satz 1 und 2) sowie die Höhe der Gerichtsgebühren und das Rekursverfahren im Nachzahlungsbeschluss (§ 71 Abs 2 Satz 2). Die Aktualität des Bekenntnisses (vier Wochen), die Bewilligung und die Reihenfolge der Nachzahlung rechnet `Verfahrenshilfe`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 66 (`NOR12020199`), § 71 (`NOR40243641`).

Zitate:
* **§ 66 ZPO:**
  * § 66 Abs 1 Satz 1: „In dem Antrag ist die Rechtssache bestimmt zu bezeichnen, für die die Verfahrenshilfe begehrt wird.“
  * § 66 Abs 1 Satz 2: „Zugleich sind ein nicht mehr als vier Wochen altes Bekenntnis der Partei (ihres gesetzlichen Vertreters) über die Vermögens-, Einkommens- und Familienverhältnisse der Partei (Vermögensbekenntnis) und, soweit zumutbar, entsprechende Belege beizubringen; in dem Vermögensbekenntnis sind besonders auch die Belastungen anzugeben, weiter die Unterhaltspflichten und deren Ausmaß, sowie ob eine andere Person für die Partei unterhaltspflichtig ist.“
  * § 66 Abs 1 Satz 3: „Für das Vermögensbekenntnis ist ein vom Bundesminister für Justiz aufzulegendes und im Amtsblatt der österreichischen Justizverwaltung kundzumachendes Formblatt zu verwenden.“
  * § 66 Abs 1 Satz 4: „Ist dem Antrag kein solches Vermögensbekenntnis angeschlossen, so ist nach den §§ 84 und 85 vorzugehen, wobei jedoch in allen Fällen nach § 85 Abs. 2 eine Frist zu setzen ist; gleichzeitig ist der Partei das Formblatt zuzustellen.“
  * § 66 Abs 2 Satz 1: „Über den Antrag ist auf der Grundlage des Vermögensbekenntnisses zu entscheiden.“
  * § 66 Abs 2 Satz 2: „Hat das Gericht gegen dessen Richtigkeit oder Vollständigkeit Bedenken, so hat es das Vermögensbekenntnis zu überprüfen.“
  * § 66 Abs 2 Satz 3: „Hierbei kann es auch die Partei unter Setzung einer angemessenen Frist zur Ergänzung des Vermögensbekenntnisses und, soweit zumutbar, zur Beibringung weiterer Belege auffordern.“
  * § 66 Abs 2 Satz 4: „Der § 381 ist sinngemäß anzuwenden.“
* **§ 71 ZPO:**
  * § 71 Abs 2 Satz 2: „Das Gericht hat den Ersatz von Gerichtsgebühren auch der Höhe nach festzulegen; über Einwendungen gegen die Höhe der Gerichtsgebühren ist im Rekursverfahren zu entscheiden.“
  * § 71 Abs 3 Satz 1: „In Verfahren nach den Abs. 1 und 2 kann das Gericht die Parteien unter Setzung einer angemessenen Frist zur Beibringung eines neuen Vermögensbekenntnisses und, soweit zumutbar, von Belegen auffordern.“
  * § 71 Abs 3 Satz 2: „Der § 381 ist sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "ZPO §66"` (Justiz, 19. Dezember 2026: 30 Treffer) und `"ZPO §71"` (25 Treffer), je die ersten zehn gespeichert und gelesen; VwGH und VfGH nicht abgefragt. Davon betreffen die modellierten Stellen:

* **OGH RS0120073** (`ECLI:AT:OGH0002:2005:RS0120073`): »Hat eine Partei einen Verfahrenshilfeantrag gestellt, jedoch dann trotz gerichtlichen Verbesserungsauftrags kein Vermögensbekenntnis vorgelegt, so ist der Verfahrenshilfeantrag nicht zurückzuweisen, sondern abzuweisen. Eine allfällige Zurückweisung durch das Erstgericht ist in eine abweisende Entscheidung umzudeuten. Dies bedeutet, dass mit Zustellung des entsprechenden erstgerichtlichen Beschlusses die Berufungsfrist gemäß § 464 Abs 3 ZPO neu zu laufen beginnt.« Modelliert in `antragsausgang` (Ausgang `abweisung`).
* **OGH RS0134637** (`ECLI:AT:OGH0002:2023:RS0134637`): »Beantragt eine juristische Person Verfahrenshilfe, sind auch von ihren wirtschaftlich Beteiligten nicht mehr als vier Wochen alte Bekenntnisse über die Vermögens-, Einkommens- und Familienverhältnisse (Vermögensbekenntnis) und, soweit zumutbar, entsprechende Belege beizubringen.« Das Modell rechnet die Aktualität gleich (`bekenntnisFormgerecht`); wessen Bekenntnis zu prüfen ist, entscheidet der Aufrufer.
* **OLG Wien RW0001056** (`ECLI:AT:OLG0009:2023:RW0001056`, Oberlandesgericht Wien): »Zur Überprüfung des Vermögensbekenntnisses kann das Gericht zwar von Amts wegen Erhebungen durchführen, es ist dazu aber nicht verpflichtet. Leistet der Antragsteller einem Auftrag zur Ergänzung des Vermögensbekenntnisses oder zur Vorlage von Belegen nicht Folge dann ist dies vom Gericht gemäß § 381 ZPO zu würdigen. Das bedeutet zwar nicht zwingend, dass die Angaben im Vermögensbekenntnis für unrichtig angesehen werden müssen, allerdings muss der Antragsteller zumindest erklären, warum er den Auftrag nicht befolgt hat.« Würdigung nach § 381: nicht modelliert.
* **OLG Innsbruck RI0100019** (`ECLI:AT:OLG0819:2013:RI0100019`, Oberlandesgericht Innsbruck): »[…] hinsichtlich der nach dem GEG einzubringenden Gebühren nur dem Grunde nach abzusprechen, deren Höhe aber zweckmäßigerweise darzustellen ist.« Die Entscheidung stammt aus dem Jahr 2013; § 71 Abs 2 Satz 2 schreibt heute die Festlegung auch der Höhe vor (siehe Spannung).

## Spannungen

### Gerichtsgebühren: Höhe festlegen oder nur dem Grunde nach
**Art:** Gerichte

**Wortlaut:** § 71 Abs 2 Satz 2 ZPO (`NOR40243641`): „Das Gericht hat den Ersatz von Gerichtsgebühren auch der Höhe nach festzulegen; über Einwendungen gegen die Höhe der Gerichtsgebühren ist im Rekursverfahren zu entscheiden.“

**Rechtsprechung:** OLG Innsbruck RI0100019 (`ECLI:AT:OLG0819:2013:RI0100019`, 2013): »[…] hinsichtlich der nach dem GEG einzubringenden Gebühren nur dem Grunde nach abzusprechen, deren Höhe aber zweckmäßigerweise darzustellen ist.«

**Modell:** `hoeheFestzulegen` folgt dem geltenden Wortlaut (Höhe festzulegen). Die Entscheidung von 2013 und der Wortlaut stehen in Spannung; ob Satz 2 in seiner heutigen Fassung zur Zeit der Entscheidung schon galt, wurde nicht geprüft.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Bekenntnis ohne Verbesserungsfolge (§ 66 Abs 1 Satz 4):** Der Text regelt nur das Fehlen des Bekenntnisses. Für andere Mängel (zu altes oder unvollständiges Bekenntnis, kein Formblatt, Rechtssache nicht bestimmt) nennt er keine Folge; `folgeVonMangel` gibt dafür ‚nicht geregelt‘ und keinen Ausschluss. Wird trotz Verbesserungsauftrags kein Bekenntnis vorgelegt, ist abzuweisen (OGH RS0120073).

## Befunde

* **Mängel des Antrags (`maengel_beispiele`):** Fehlen die bestimmte Bezeichnung der Rechtssache, das Bekenntnis, sein Alter bis vier Wochen, die Angaben oder das Formblatt, liegt der jeweilige Mangel vor; das fehlende Bekenntnis führt zum Verfahren nach den §§ 84 und 85.
* **Verbesserung (`verbesserung_beispiele`, `frist_auch_ohne_urspruengliche_frist`):** Fehlt das Bekenntnis, ist in allen Fällen eine Frist zu setzen und das Formblatt zuzustellen; ob zuvor eine Frist einzuhalten war, ändert daran nichts.
* **Ausgang (`antragsausgang_beispiele`):** Ohne Bekenntnis ist zunächst zu verbessern; bleibt es aus, ist abzuweisen; mit Bekenntnis entscheidet `Verfahrenshilfe.bewilligung`.
* **Überprüfung (`ueberpruefung_beispiele`):** Bei Bedenken gegen die Richtigkeit oder Vollständigkeit ist das Bekenntnis zu überprüfen; ohne Bedenken regelt Satz 2 nichts.
* **Belege (`belege_beispiele`):** Belege sind beizubringen, soweit zumutbar; ist es unzumutbar, regelt der Satz die Pflicht nicht.
* **Nachzahlung (`gebuehren_beispiele`):** Für die Anwaltsentlohnung und die Gerichtsgebühren ist die Höhe festzulegen; Einwendungen gegen die Höhe der Gerichtsgebühren entscheidet das Rekursverfahren.

**Annahmen:** Die Zugehörigkeit der Angaben zu den Mängeln ist Eingabe (jede Angabe ist ein Wahrheitswert). Ein Bekenntnis ist ‚formgerecht‘, wenn es nicht älter als 28 Tage ist, alle drei Angaben enthält und das Formblatt verwendet. Wer das Bekenntnis abgibt (die Partei, der gesetzliche Vertreter, die wirtschaftlich Beteiligten), ist nicht dargestellt.

## Mutationstest

`tools/mutiere.py`: 16 Mutanten, 15 gültig, 15 getötet, 0 überlebt, 1 ungültig. Sätze ohne brechenden Mutanten (4 von 8): `belege_beispiele`, `frist_auch_ohne_urspruengliche_frist`, `ueberpruefung_beispiele`, `gebuehren_beispiele`. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig oder eine Negation geändert) und von einem Satz des Moduls gebrochen: `belegePflicht`, `folgeVonMangel`, `ueberpruefung`, `hoeheFestzulegen` (Zweig Anwalt), `einwendungenImRekursverfahren`.

## Nicht modelliert

* @nicht-modelliert 10001699/p66/abs2/satz3: Befugnis des Gerichts („kann“), die Partei zur Ergänzung des Bekenntnisses und zu weiteren Belegen aufzufordern; Ermessen ohne eigene Voraussetzung, die Frist ist ‚angemessen‘ und keine Rechenregel.
* @nicht-modelliert 10001699/p66/abs2/satz4: Verweis auf § 381 (sinngemäß): Das Gericht würdigt es unter sorgfältiger Würdigung aller Umstände, wenn die Partei die Aussage verweigert oder nicht erscheint; das ist freie Beweiswürdigung ohne Rechenregel.
* @nicht-modelliert 10001699/p71/abs3/satz1: Befugnis des Gerichts („kann“), die Parteien zur Beibringung eines neuen Vermögensbekenntnisses und von Belegen aufzufordern; Ermessen ohne eigene Voraussetzung, die Frist ist ‚angemessen‘.
* @nicht-modelliert 10001699/p71/abs3/satz2: Verweis auf § 381 (sinngemäß), siehe § 66 Abs 2 Satz 4: freie Beweiswürdigung ohne Rechenregel.
* Die Fristberechnung nach § 85 Abs 2 und die Wirkung auf die Berufungsfrist (§ 464 Abs 3, siehe `Berufungsbeantwortung468`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66, 71 ZPO, OGH RS0120073, RS0134637 | `frist_auch_ohne_urspruengliche_frist`, `antragsausgang_beispiele`, `gebuehren_beispiele`

namespace AustrianLawLean.ZPO.VerfahrenshilfeAntrag66

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Verfahrenshilfe (Partei Bewilligung bewilligung bekenntnisAktuell Posten)

/-- Das Vermögensbekenntnis (§ 66 Abs 1 Satz 2 und 3). -/
structure Vermoegensbekenntnis where
  /-- Die Lage der Partei, die das Bekenntnis ausweist (Mittel und Unterhalt). -/
  partei : Partei
  /-- Alter des Bekenntnisses in Tagen. -/
  alterTage : Nat
  /-- Die Belastungen sind angegeben. -/
  belastungenAngegeben : Bool
  /-- Die Unterhaltspflichten und deren Ausmaß sind angegeben. -/
  unterhaltspflichtenAngegeben : Bool
  /-- Es ist angegeben, ob eine andere Person für die Partei unterhaltspflichtig ist. -/
  anderePersonUnterhaltspflichtigAngegeben : Bool
  /-- Das vom Bundesminister für Justiz aufgelegte Formblatt wurde verwendet. -/
  formblattVerwendet : Bool
  deriving DecidableEq, Repr

/-- Der Antrag auf Verfahrenshilfe. -/
structure Antrag where
  /-- Die Rechtssache, für die Verfahrenshilfe begehrt wird, ist bestimmt bezeichnet. -/
  rechtssacheBestimmtBezeichnet : Bool
  /-- Das Vermögensbekenntnis, falls angeschlossen. -/
  bekenntnis : Option Vermoegensbekenntnis
  deriving DecidableEq, Repr

/-- Die Mängel eines Antrags. -/
inductive Mangel where
  | rechtssacheNichtBestimmtBezeichnet
  | bekenntnisFehlt
  | bekenntnisZuAlt
  | bekenntnisUnvollstaendig
  | formblattNichtVerwendet
  deriving DecidableEq, Repr

/-- § 66 Abs 1 Satz 1 bis 3: Welche Mängel hat der Antrag? Die Rechtssache ist bestimmt zu bezeichnen, ein nicht mehr als vier Wochen altes Bekenntnis
    ist beizubringen, das Belastungen, Unterhaltspflichten samt Ausmaß und die Unterhaltspflicht einer anderen Person angibt, auf dem Formblatt.
    * @key p66/abs1/satz1
    * @key p66/abs1/satz2
    * @key p66/abs1/satz3 -/
def maengel (a : Antrag) : List Mangel :=
  (if a.rechtssacheBestimmtBezeichnet then [] else [.rechtssacheNichtBestimmtBezeichnet]) ++
  match a.bekenntnis with
  | none => [.bekenntnisFehlt]
  | some b =>
    (if bekenntnisAktuell b.alterTage then [] else [.bekenntnisZuAlt]) ++
    (if b.belastungenAngegeben && b.unterhaltspflichtenAngegeben && b.anderePersonUnterhaltspflichtigAngegeben then []
     else [.bekenntnisUnvollstaendig]) ++
    (if b.formblattVerwendet then [] else [.formblattNichtVerwendet])

/-- Das Bekenntnis ist formgerecht: nicht älter als vier Wochen, vollständig angegeben und auf dem Formblatt. -/
def bekenntnisFormgerecht (b : Vermoegensbekenntnis) : Bool :=
  maengel { rechtssacheBestimmtBezeichnet := true, bekenntnis := some b } = []

/-- § 66 Abs 1 Satz 2: Belege sind beizubringen, soweit zumutbar; ist es unzumutbar, regelt der Satz die Pflicht nicht (‚nicht geregelt‘).
    * @key p66/abs1/satz2 -/
def belegePflicht (zumutbar : Wertung) : Ausgang := Ausgang.ausWertung zumutbar

/-- Die Folge eines Mangels nach dem Text: Fehlt das Bekenntnis, ist nach den §§ 84 und 85 vorzugehen (Verbesserungsverfahren); für andere
    Mängel nennt § 66 keine Folge (‚nicht geregelt‘).
    * @key p66/abs1/satz4 -/
def folgeVonMangel : Mangel → Ausgang
  | .bekenntnisFehlt => .besteht
  | _ => .nichtGeregelt

/-- Das Verbesserungsverfahren bei fehlendem Bekenntnis. -/
structure Verbesserung where
  /-- Eine Frist nach § 85 Abs 2 ist zu setzen. -/
  fristZuSetzen : Ausgang
  /-- Das Formblatt ist der Partei zuzustellen. -/
  formblattZuzustellen : Ausgang
  deriving DecidableEq, Repr

/-- § 66 Abs 1 Satz 4: Fehlt das Bekenntnis, ist in allen Fällen eine Frist nach § 85 Abs 2 zu setzen (auch wenn bei Überreichung keine Frist
    einzuhalten war, daher der Parameter ohne Wirkung) und gleichzeitig das Formblatt zuzustellen; sonst regelt der Satz nichts.
    * @key p66/abs1/satz4 -/
def verbesserung (bekenntnisFehlt : Bool) (_beiUeberreichungFristEinzuhalten : Bool) : Verbesserung :=
  if bekenntnisFehlt then { fristZuSetzen := .besteht, formblattZuzustellen := .besteht }
  else { fristZuSetzen := .nichtGeregelt, formblattZuzustellen := .nichtGeregelt }

/-- Der Ausgang des Antrags. -/
inductive Antragsausgang where
  /-- Ohne Bekenntnis: zu verbessern (Auftrag samt Frist und Formblatt). -/
  | verbesserungErforderlich
  /-- Trotz Verbesserungsauftrags wurde kein Bekenntnis vorgelegt: abzuweisen, nicht zurückzuweisen (OGH RS0120073). -/
  | abweisung
  /-- Über den Antrag ist auf der Grundlage des Bekenntnisses zu entscheiden. -/
  | entscheidung (b : Bewilligung)
  deriving DecidableEq, Repr

/-- § 66 Abs 2 Satz 1: Über den Antrag ist auf der Grundlage des Vermögensbekenntnisses zu entscheiden: die Bewilligung nach `Verfahrenshilfe.bewilligung`
    mit der Lage der Partei aus dem Bekenntnis. Ohne Bekenntnis: zu verbessern, und bleibt der Auftrag erfolglos, abzuweisen (OGH RS0120073).
    * @key p66/abs2/satz1 -/
def antragsausgang (a : Antrag) (verbesserungVergeblich : Bool) (kosten : Nat) (offenbarMutwilligOderAussichtslos : Bool) : Antragsausgang :=
  match a.bekenntnis with
  | some b => .entscheidung (bewilligung b.partei kosten offenbarMutwilligOderAussichtslos)
  | none => if verbesserungVergeblich then .abweisung else .verbesserungErforderlich

/-- § 66 Abs 2 Satz 2: Hat das Gericht gegen die Richtigkeit oder Vollständigkeit des Bekenntnisses Bedenken, hat es das Bekenntnis zu überprüfen;
    ohne Bedenken regelt der Satz nichts (‚nicht geregelt‘), bei offenen Bedenken ist es offen.
    * @key p66/abs2/satz2 -/
def ueberpruefung (bedenken : Wertung) : Ausgang := Ausgang.ausWertung bedenken

/-- § 71 Abs 2 Satz 1 und 2: Für welche Posten der Nachzahlung hat das Gericht die Höhe festzulegen? Für die Entlohnung des Rechtsanwalts (Satz 1:
    „unter gleichzeitiger Bestimmung ihrer Höhe“) und für die Gerichtsgebühren (Satz 2); für die Barauslagen sagt der Text es nicht.
    * @key p71/abs2/satz2 -/
def hoeheFestzulegen : Posten → Ausgang
  | .anwalt => .besteht
  | .gebuehren => .besteht
  | .barauslagen => .nichtGeregelt

/-- § 71 Abs 2 Satz 2: Über Einwendungen gegen die Höhe der Gerichtsgebühren ist im Rekursverfahren zu entscheiden; für die anderen Posten sagt
    der Satz nichts.
    * @key p71/abs2/satz2 -/
def einwendungenImRekursverfahren : Posten → Ausgang
  | .gebuehren => .besteht
  | _ => .nichtGeregelt

/-- Beispielantrag mit formgerechtem Bekenntnis. -/
def beispielBekenntnis : Vermoegensbekenntnis :=
  { partei := .natuerlich 100000 90000, alterTage := 10, belastungenAngegeben := true, unterhaltspflichtenAngegeben := true,
    anderePersonUnterhaltspflichtigAngegeben := true, formblattVerwendet := true }

theorem maengel_beispiele :
    maengel ⟨true, some beispielBekenntnis⟩ = [] ∧
    maengel ⟨false, some beispielBekenntnis⟩ = [.rechtssacheNichtBestimmtBezeichnet] ∧
    maengel ⟨true, none⟩ = [.bekenntnisFehlt] ∧
    maengel ⟨true, some { beispielBekenntnis with alterTage := 29 }⟩ = [.bekenntnisZuAlt] ∧
    maengel ⟨true, some { beispielBekenntnis with alterTage := 28 }⟩ = [] ∧
    maengel ⟨true, some { beispielBekenntnis with unterhaltspflichtenAngegeben := false }⟩ = [.bekenntnisUnvollstaendig] ∧
    maengel ⟨true, some { beispielBekenntnis with formblattVerwendet := false }⟩ = [.formblattNichtVerwendet] ∧
    folgeVonMangel .bekenntnisFehlt = .besteht ∧ folgeVonMangel .bekenntnisZuAlt = .nichtGeregelt := by
  decide

theorem formgerecht_beispiele :
    bekenntnisFormgerecht beispielBekenntnis = true ∧ bekenntnisFormgerecht { beispielBekenntnis with alterTage := 29 } = false := by
  decide

theorem belege_beispiele :
    belegePflicht .ja = .besteht ∧ belegePflicht .nein = .nichtGeregelt ∧ belegePflicht .offen = .offen := by
  decide

theorem verbesserung_beispiele :
    verbesserung true false = { fristZuSetzen := .besteht, formblattZuzustellen := .besteht } ∧
    verbesserung false true = { fristZuSetzen := .nichtGeregelt, formblattZuzustellen := .nichtGeregelt } := by
  decide

theorem frist_auch_ohne_urspruengliche_frist (b : Bool) : verbesserung b true = verbesserung b false := by
  rfl

theorem antragsausgang_beispiele :
    antragsausgang ⟨true, none⟩ false 150000 false = .verbesserungErforderlich ∧
    antragsausgang ⟨true, none⟩ true 150000 false = .abweisung ∧
    antragsausgang ⟨true, some beispielBekenntnis⟩ false 150000 false = .entscheidung (.teilweise 140000) ∧
    antragsausgang ⟨true, some beispielBekenntnis⟩ true 150000 true = .entscheidung (.versagt .mutwilligOderAussichtslos) := by
  decide

theorem ueberpruefung_beispiele :
    ueberpruefung .ja = .besteht ∧ ueberpruefung .nein = .nichtGeregelt ∧ ueberpruefung .offen = .offen := by
  decide

theorem gebuehren_beispiele :
    hoeheFestzulegen .anwalt = .besteht ∧ hoeheFestzulegen .gebuehren = .besteht ∧ hoeheFestzulegen .barauslagen = .nichtGeregelt ∧
    einwendungenImRekursverfahren .gebuehren = .besteht ∧ einwendungenImRekursverfahren .anwalt = .nichtGeregelt ∧
    einwendungenImRekursverfahren .barauslagen = .nichtGeregelt := by
  decide

end AustrianLawLean.ZPO.VerfahrenshilfeAntrag66
