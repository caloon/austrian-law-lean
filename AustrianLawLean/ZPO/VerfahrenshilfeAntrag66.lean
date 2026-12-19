import AustrianLawLean.ZPO.Verfahrenshilfe
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Parteieneid377

/-!
# Antrag auf Verfahrenshilfe und Nachzahlung: Ergänzungen zu §§ 66 und 71 ZPO

Das Modul ergänzt `Verfahrenshilfe` um die Stellen der §§ 66 und 71, die dort fehlen: den Inhalt des Antrags (§ 66 Abs 1 Satz 1), das Vermögensbekenntnis mit Angaben, Belegen und Formblatt (Satz 2 und 3), die Verbesserung bei fehlendem Bekenntnis nach den §§ 84 und 85 (Satz 4), die Entscheidung auf der Grundlage des Bekenntnisses und seine Überprüfung (Abs 2 Satz 1 und 2) sowie die Höhe der Anwaltsentlohnung und der Gerichtsgebühren und das Rekursverfahren im Nachzahlungsbeschluss (§ 71 Abs 2 Satz 1 und 2) und die Aufforderung zur Ergänzung oder Erneuerung des Bekenntnisses samt der Würdigung nach § 381 (§ 66 Abs 2 Satz 3 und 4, § 71 Abs 3). Die Aktualität des Bekenntnisses (vier Wochen), die Bewilligung und die Reihenfolge der Nachzahlung rechnet `Verfahrenshilfe`.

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
  * § 71 Abs 2 Satz 1: „In dem Beschluß über die Nachzahlung ist der Partei zunächst der Ersatz der im § 64 Abs. 1 Z 1 Buchstaben b bis f und Z 5 genannten Beträge aufzuerlegen, dann die Leistung der Entlohnung des Rechtsanwalts unter gleichzeitiger Bestimmung ihrer Höhe und endlich die Entrichtung der im § 64 Abs. 1 Z 1 Buchstabe a genannten Beträge; dieser Beschluß ist erst nach Eintritt der Rechtskraft vollstreckbar.“ (die Reihenfolge und die Vollstreckbarkeit rechnet `Verfahrenshilfe.nachzahlung`; hier nur die Bestimmung der Höhe)
  * § 71 Abs 2 Satz 2: „Das Gericht hat den Ersatz von Gerichtsgebühren auch der Höhe nach festzulegen; über Einwendungen gegen die Höhe der Gerichtsgebühren ist im Rekursverfahren zu entscheiden.“
  * § 71 Abs 3 Satz 1: „In Verfahren nach den Abs. 1 und 2 kann das Gericht die Parteien unter Setzung einer angemessenen Frist zur Beibringung eines neuen Vermögensbekenntnisses und, soweit zumutbar, von Belegen auffordern.“
  * § 71 Abs 3 Satz 2: „Der § 381 ist sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "ZPO §66"` (Justiz, 19. Dezember 2026: 30 Treffer) und `"ZPO §71"` (25 Treffer), je die ersten zehn gespeichert und gelesen; VwGH und VfGH nicht abgefragt. Davon betreffen die modellierten Stellen:

* **OGH RS0120073** (`ECLI:AT:OGH0002:2005:RS0120073`): »Hat eine Partei einen Verfahrenshilfeantrag gestellt, jedoch dann trotz gerichtlichen Verbesserungsauftrags kein Vermögensbekenntnis vorgelegt, so ist der Verfahrenshilfeantrag nicht zurückzuweisen, sondern abzuweisen. Eine allfällige Zurückweisung durch das Erstgericht ist in eine abweisende Entscheidung umzudeuten. Dies bedeutet, dass mit Zustellung des entsprechenden erstgerichtlichen Beschlusses die Berufungsfrist gemäß § 464 Abs 3 ZPO neu zu laufen beginnt.« Modelliert in `antragsausgang` (Ausgang `abweisung`).
* **OGH RS0134637** (`ECLI:AT:OGH0002:2023:RS0134637`): »Beantragt eine juristische Person Verfahrenshilfe, sind auch von ihren wirtschaftlich Beteiligten nicht mehr als vier Wochen alte Bekenntnisse über die Vermögens-, Einkommens- und Familienverhältnisse (Vermögensbekenntnis) und, soweit zumutbar, entsprechende Belege beizubringen.« Das Modell rechnet die Aktualität gleich (`bekenntnisFormgerecht`); wessen Bekenntnis zu prüfen ist, entscheidet der Aufrufer.
* **OLG Wien RW0001056** (`ECLI:AT:OLG0009:2023:RW0001056`, Oberlandesgericht Wien): »Zur Überprüfung des Vermögensbekenntnisses kann das Gericht zwar von Amts wegen Erhebungen durchführen, es ist dazu aber nicht verpflichtet. Leistet der Antragsteller einem Auftrag zur Ergänzung des Vermögensbekenntnisses oder zur Vorlage von Belegen nicht Folge dann ist dies vom Gericht gemäß § 381 ZPO zu würdigen. Das bedeutet zwar nicht zwingend, dass die Angaben im Vermögensbekenntnis für unrichtig angesehen werden müssen, allerdings muss der Antragsteller zumindest erklären, warum er den Auftrag nicht befolgt hat.« Die Würdigung nach § 381 ist als Wertung modelliert (`wuerdigungBeiNichtbefolgung`); dass der Antragsteller zumindest erklären muss, warum er den Auftrag nicht befolgt hat, ist nicht modelliert (Beweiswürdigung).
* **OLG Innsbruck RI0100019** (`ECLI:AT:OLG0819:2013:RI0100019`, Oberlandesgericht Innsbruck, 4R61/13x, 3. April 2013): »[…] hinsichtlich der nach dem GEG einzubringenden Gebühren nur dem Grunde nach abzusprechen, deren Höhe aber zweckmäßigerweise darzustellen ist.« Die Entscheidung erging zu einer Fassung von § 71 ohne den heutigen Abs 2 Satz 2 und ist durch ihn überholt (siehe Spannung). Der Rechtssatz nennt auch die Reihenfolge der Posten (Barauslagen, Anwaltsentlohnung, Gebühren); sie steht im Wortlaut von Satz 1 und in `Verfahrenshilfe.nachzahlung`.

## Spannungen

### Gerichtsgebühren: Höhe festlegen, Entscheidung von 2013 überholt
**Art:** Novelle

**Wortlaut:** § 71 Abs 2 Satz 2 ZPO (`NOR40243641`, Fassung ab 1. Mai 2022, zuletzt geändert durch BGBl. I Nr. 61/2022): „Das Gericht hat den Ersatz von Gerichtsgebühren auch der Höhe nach festzulegen; über Einwendungen gegen die Höhe der Gerichtsgebühren ist im Rekursverfahren zu entscheiden.“

**Rechtsprechung:** OLG Innsbruck RI0100019 (`ECLI:AT:OLG0819:2013:RI0100019`, 4R61/13x, 3. April 2013): »[…] hinsichtlich der nach dem GEG einzubringenden Gebühren nur dem Grunde nach abzusprechen, deren Höhe aber zweckmäßigerweise darzustellen ist.«

**Modell:** `hoeheFestzulegen` folgt dem geltenden Wortlaut (Höhe festzulegen). Die Fassung von § 71 vom 3. April 2013 (RIS-Abfrage vom 19. Dezember 2026: `ris.py "Zivilprozessordnung" § 71 --datum 2013-04-03`, `NOR40057878`) hatte in Abs 2 nur den ersten Satz; der heutige Satz 2 stand dort nicht. Die Entscheidung erging also vor dieser Änderung und ist, soweit sie die Höhe nur ‚zweckmäßigerweise‘ darzustellen verlangt, durch sie überholt; eine Spannung zwischen Gerichten oder zwischen Wortlaut und gleichzeitiger Rechtsprechung liegt nicht vor. Mit welcher Novelle Satz 2 kam (zwischen 2013 und der Fassung ab 1. Mai 2022), ist nicht geprüft.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Bekenntnis ohne Verbesserungsfolge (§ 66 Abs 1 Satz 4):** Der Text regelt nur das Fehlen des Bekenntnisses. Für andere Mängel (zu altes oder unvollständiges Bekenntnis, kein Formblatt, Rechtssache nicht bestimmt) nennt er keine Folge; `folgeVonMangel` gibt dafür ‚nicht geregelt‘ und keinen Ausschluss. Wird trotz Verbesserungsauftrags kein Bekenntnis vorgelegt, ist abzuweisen (OGH RS0120073).

## Befunde

* **Mängel des Antrags (`maengel_beispiele`):** Fehlen die bestimmte Bezeichnung der Rechtssache, das Bekenntnis, sein Alter bis vier Wochen, die Angaben oder das Formblatt, liegt der jeweilige Mangel vor; das fehlende Bekenntnis führt zum Verfahren nach den §§ 84 und 85.
* **Verbesserung (`verbesserung_beispiele`, `frist_auch_ohne_urspruengliche_frist`):** Fehlt das Bekenntnis, ist in allen Fällen eine Frist zu setzen und das Formblatt zuzustellen; ob zuvor eine Frist einzuhalten war, ändert daran nichts.
* **Ausgang (`antragsausgang_beispiele`):** Ohne Bekenntnis ist zunächst zu verbessern; bleibt es aus, ist abzuweisen; mit Bekenntnis entscheidet `Verfahrenshilfe.bewilligung`.
* **Überprüfung (`ueberpruefung_beispiele`):** Bei Bedenken gegen die Richtigkeit oder Vollständigkeit ist das Bekenntnis zu überprüfen; ohne Bedenken regelt Satz 2 nichts.
* **Belege (`belege_beispiele`):** Belege sind beizubringen, soweit zumutbar; ist es unzumutbar, regelt der Satz die Pflicht nicht.
* **Auftrag bei Bedenken (`ergaenzungsauftrag_beispiele`, `ergaenzung_bei_bedenken`, `neuesBekenntnis71_beispiele`):** Das Gericht kann der Partei auftragen, das Bekenntnis zu ergänzen und Belege beizubringen (§ 66 Abs 2 Satz 3), wenn es die Überprüfung nach Satz 2 vornimmt (‚Hierbei‘) und die Belege zumutbar sind; Voraussetzungen und Folge hängen an Wertungen (`ja`: Befugnis, `nein`: ‚nicht geregelt‘, `offen`: offen). Dasselbe gilt für den Auftrag, ein neues Bekenntnis abzugeben, in Verfahren nach § 71 Abs 1 und 2 (Abs 3 Satz 1).
* **Folge der Nichtbefolgung (`wuerdigung_wie_paragraph_381`, `wuerdigung_beispiele`):** § 66 Abs 2 Satz 4 und § 71 Abs 3 Satz 2 lassen § 381 sinngemäß gelten; das Modell liest das als den Fall ‚Aussage abgelehnt‘ von `Parteieneid377.wuerdigungNachParagraph381`: Die Würdigung besteht, wenn die Partei dem Auftrag ohne genügende Gründe nicht folgt, sonst ist nichts geregelt; wurde der Auftrag befolgt, ist ebenfalls nichts geregelt.
* **Nachzahlung (`gebuehren_beispiele`):** Für die Anwaltsentlohnung und die Gerichtsgebühren ist die Höhe festzulegen; Einwendungen gegen die Höhe der Gerichtsgebühren entscheidet das Rekursverfahren.

**Annahmen:** Die Zugehörigkeit der Angaben zu den Mängeln ist Eingabe (jede Angabe ist ein Wahrheitswert). Ein Bekenntnis ist ‚formgerecht‘, wenn es nicht älter als 28 Tage ist, alle drei Angaben enthält und das Formblatt verwendet. Wer das Bekenntnis abgibt (die Partei, der gesetzliche Vertreter, die wirtschaftlich Beteiligten), ist nicht dargestellt. Der Ausgang des Antrags (`antragsausgang`) hängt nur vom Bekenntnis und von der Bewilligung ab; die Form des Bekenntnisses (`bekenntnisFormgerecht`) und die übrigen Mängel führen nach dem Gesetzestext zur Verbesserung, nicht zu einem anderen Ausgang, und sind deshalb nicht in `antragsausgang` eingerechnet. Die Würdigung nach § 381 (was das Gericht daraus schließt) ist nicht modelliert; das Modell sagt nur, ob die Voraussetzung der sinngemäßen Anwendung erfüllt ist.

## Mutationstest

`tools/mutiere.py`: 16 Mutanten, 15 gültig, 15 getötet, 0 überlebt, 1 ungültig. Sätze ohne brechenden Mutanten (4 von 8): `belege_beispiele`, `frist_auch_ohne_urspruengliche_frist`, `ueberpruefung_beispiele`, `gebuehren_beispiele`. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig oder eine Negation geändert) und von einem Satz des Moduls gebrochen: `belegePflicht`, `folgeVonMangel`, `ueberpruefung`, `hoeheFestzulegen` (Zweig Anwalt), `einwendungenImRekursverfahren`.

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def ergaenzungsauftrag66 --def neuesBekenntnisAuftrag71 --def wuerdigungBeiNichtbefolgung`, `-j 2`):** 6 Mutanten, 6 gültig, 4 getötet, 2 überlebt, 0 ungültig. Beide Überlebenden sind gleichwertig: (1) `ergaenzungsauftrag66` vertauscht die Argumente der kommutativen `Wertung.und`; (2) `wuerdigungBeiNichtbefolgung` setzt `ordnungsgemaessGeladen` von `true` auf `false`; der Parameter wirkt in `Parteieneid377.wuerdigungNachParagraph381` nur beim Fall `nichtErschienen`, nicht beim hier gewählten Fall `aussageAbgelehnt`. Die neuen Sätze `ergaenzungsauftrag_beispiele`, `neuesBekenntnis71_beispiele`, `wuerdigung_wie_paragraph_381` und `wuerdigung_beispiele` brechen Mutanten.

## Nicht modelliert

* Die Dauer der ‚angemessenen‘ Frist zur Ergänzung des Bekenntnisses (§ 66 Abs 2 Satz 3, § 71 Abs 3 Satz 1) ist keine Rechenregel; die Befugnis des Gerichts und ihre Voraussetzungen sind modelliert (`ergaenzungsauftrag66`, `neuesBekenntnisAuftrag71`).
* Wie das Gericht die Nichtbefolgung nach § 381 würdigt (sorgfältige Würdigung aller Umstände, Beweiswürdigung): `wuerdigungBeiNichtbefolgung` sagt nur, ob und unter welcher Wertung die Würdigung eintritt.
* Die Fristberechnung nach § 85 Abs 2 und die Wirkung auf die Berufungsfrist (§ 464 Abs 3, siehe `Berufungsbeantwortung468`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66, 71 ZPO, OGH RS0120073, RS0134637 | `frist_auch_ohne_urspruengliche_frist`, `antragsausgang_beispiele`, `gebuehren_beispiele`

namespace AustrianLawLean.ZPO.VerfahrenshilfeAntrag66

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Verfahrenshilfe (Partei Bewilligung bewilligung bekenntnisAktuell Posten)
open AustrianLawLean.ZPO.Parteieneid377 (Fall381 wuerdigungNachParagraph381)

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
    Andere Mängel des Bekenntnisses (Alter, Vollständigkeit, Formblatt) ändern den Ausgang nicht: Der Text nennt für sie keine Folge (`folgeVonMangel`),
    `bekenntnisFormgerecht` ist ein Baustein, den der Ausgang nicht liest.
    * @key p66/abs2/satz1 -/
def antragsausgang (a : Antrag) (verbesserungVergeblich : Bool) (kosten : Nat) (offenbarMutwilligOderAussichtslos : Bool) : Antragsausgang :=
  match a.bekenntnis with
  | some b => .entscheidung (bewilligung b.partei kosten offenbarMutwilligOderAussichtslos)
  | none => if verbesserungVergeblich then .abweisung else .verbesserungErforderlich

/-- § 66 Abs 2 Satz 2: Hat das Gericht gegen die Richtigkeit oder Vollständigkeit des Bekenntnisses Bedenken, hat es das Bekenntnis zu überprüfen;
    ohne Bedenken regelt der Satz nichts (‚nicht geregelt‘), bei offenen Bedenken ist es offen.
    * @key p66/abs2/satz2 -/
def ueberpruefung (bedenken : Wertung) : Ausgang := Ausgang.ausWertung bedenken

/-- Die Befugnis des Gerichts, die Partei zur Ergänzung oder Erneuerung des Bekenntnisses und zur Beibringung von Belegen aufzufordern. Beide Seiten
    haben ihren eigenen Ausgang: das Bekenntnis und die Belege (nur ‚soweit zumutbar‘). -/
structure Aufforderung where
  /-- Die Befugnis, zur Ergänzung (§ 66 Abs 2 Satz 3) oder zu einem neuen Bekenntnis (§ 71 Abs 3 Satz 1) aufzufordern. -/
  bekenntnis : Ausgang
  /-- Die Befugnis, zur Beibringung von Belegen aufzufordern, soweit zumutbar. -/
  belege : Ausgang
  deriving DecidableEq, Repr

/-- § 66 Abs 2 Satz 3: „Hierbei“, also bei der Überprüfung des Bekenntnisses nach Satz 2, kann das Gericht die Partei unter Setzung einer angemessenen
    Frist zur Ergänzung des Bekenntnisses und, soweit zumutbar, zur Beibringung weiterer Belege auffordern. Die Überprüfung (`ueberpruefungFindetStatt`:
    nach Satz 2 bei Bedenken zu veranlassen, nach OLG Wien RW0001056 darüber hinaus von Amts wegen zulässig, aber nicht geboten) ist Voraussetzung der
    Befugnis zur Ergänzung; die Belege außerdem die Zumutbarkeit (`belegeZumutbar`). `ja` gibt die Befugnis (`besteht`), `offen` lässt sie offen. Findet
    keine Überprüfung statt, sagt Satz 3 nichts (‚nicht geregelt‘, kein Ausschluss: Lesart nach dem Wortlaut ‚Hierbei kann‘ ohne ‚nur‘).
    * @key p66/abs2/satz3 -/
def ergaenzungsauftrag66 (ueberpruefungFindetStatt belegeZumutbar : Wertung) : Aufforderung :=
  { bekenntnis := Ausgang.ausWertung ueberpruefungFindetStatt
    belege := Ausgang.ausWertung (Wertung.und ueberpruefungFindetStatt belegeZumutbar) }

/-- § 71 Abs 3 Satz 1: „In Verfahren nach den Abs. 1 und 2“ (Nachzahlungsverfahren, `verfahrenNachAbs1Oder2`) kann das Gericht die Parteien unter Setzung
    einer angemessenen Frist zur Beibringung eines neuen Vermögensbekenntnisses und, soweit zumutbar, von Belegen auffordern. Außerhalb dieser Verfahren
    sagt Satz 1 nichts (‚nicht geregelt‘).
    * @key p71/abs3/satz1 -/
def neuesBekenntnisAuftrag71 (verfahrenNachAbs1Oder2 : Bool) (belegeZumutbar : Wertung) : Aufforderung :=
  if verfahrenNachAbs1Oder2 then { bekenntnis := .besteht, belege := Ausgang.ausWertung belegeZumutbar }
  else { bekenntnis := .nichtGeregelt, belege := .nichtGeregelt }

/-- § 66 Abs 2 Satz 4 und § 71 Abs 3 Satz 2: „Der § 381 ist sinngemäß anzuwenden.“ Befolgt die Partei den Auftrag zur Ergänzung oder Erneuerung des
    Bekenntnisses oder zur Vorlage von Belegen nicht, würdigt das Gericht das nach § 381 (OLG Wien RW0001056). Das Modell liest die Nichtbefolgung
    als Weigerung der Mitwirkung (Fall `aussageAbgelehnt` von § 381, **Lesart**: ein Erscheinen ist nicht verlangt) und rechnet `wuerdigungNachParagraph381`
    mit der Wertung `ohneGenuegendeGruende` (die Partei hatte keinen genügenden Grund); wird der Auftrag befolgt, tritt die Würdigung nicht ein (‚nicht
    geregelt‘). Die Würdigung selbst ist Beweiswürdigung und nicht modelliert; sie führt nicht zwingend dazu, die Angaben für unrichtig zu halten.
    * @key p66/abs2/satz4
    * @key p71/abs3/satz2 -/
def wuerdigungBeiNichtbefolgung (auftragBefolgt : Bool) (ohneGenuegendeGruende : Wertung) : Ausgang :=
  if auftragBefolgt then .nichtGeregelt else wuerdigungNachParagraph381 .aussageAbgelehnt ohneGenuegendeGruende true

/-- § 71 Abs 2 Satz 1 und 2: Für welche Posten der Nachzahlung hat das Gericht die Höhe festzulegen? Für die Entlohnung des Rechtsanwalts (Satz 1:
    „unter gleichzeitiger Bestimmung ihrer Höhe“) und für die Gerichtsgebühren (Satz 2); für die Barauslagen sagt der Text es nicht.
    * @key p71/abs2/satz1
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

theorem ergaenzungsauftrag_beispiele :
    ergaenzungsauftrag66 .ja .ja = ⟨.besteht, .besteht⟩ ∧ ergaenzungsauftrag66 .ja .nein = ⟨.besteht, .nichtGeregelt⟩ ∧
    ergaenzungsauftrag66 .ja .offen = ⟨.besteht, .offen⟩ ∧ ergaenzungsauftrag66 .nein .ja = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    ergaenzungsauftrag66 .offen .ja = ⟨.offen, .offen⟩ ∧ ergaenzungsauftrag66 .offen .nein = ⟨.offen, .nichtGeregelt⟩ := by
  decide

/-- Bedenken gegen das Bekenntnis (Satz 2: `besteht`) und die Befugnis zur Ergänzung gehören zusammen: Wo das Gericht das Bekenntnis überprüfen muss,
    darf es auch zur Ergänzung auffordern. -/
theorem ergaenzung_bei_bedenken :
    ueberpruefung .ja = .besteht ∧ (ergaenzungsauftrag66 .ja .ja).bekenntnis = .besteht := by
  decide

theorem neuesBekenntnis71_beispiele :
    neuesBekenntnisAuftrag71 true .ja = ⟨.besteht, .besteht⟩ ∧ neuesBekenntnisAuftrag71 true .nein = ⟨.besteht, .nichtGeregelt⟩ ∧
    neuesBekenntnisAuftrag71 true .offen = ⟨.besteht, .offen⟩ ∧ neuesBekenntnisAuftrag71 false .ja = ⟨.nichtGeregelt, .nichtGeregelt⟩ := by
  decide

/-- Die sinngemäße Anwendung rechnet über § 381: Wird der Auftrag nicht befolgt, ist es dieselbe Würdigung wie bei einer Ablehnung der Aussage (ohne
    genügende Gründe `ja`: `besteht`; `nein`: ‚nicht geregelt‘; `offen`: `offen`); wird er befolgt, tritt sie nicht ein. -/
theorem wuerdigung_wie_paragraph_381 (w : Wertung) (b : Bool) :
    wuerdigungBeiNichtbefolgung false w = wuerdigungNachParagraph381 Fall381.aussageAbgelehnt w b ∧
    wuerdigungBeiNichtbefolgung true w = .nichtGeregelt := by
  simp [wuerdigungBeiNichtbefolgung, wuerdigungNachParagraph381]

theorem wuerdigung_beispiele :
    wuerdigungBeiNichtbefolgung false .ja = .besteht ∧ wuerdigungBeiNichtbefolgung false .nein = .nichtGeregelt ∧
    wuerdigungBeiNichtbefolgung false .offen = .offen ∧ wuerdigungBeiNichtbefolgung true .ja = .nichtGeregelt := by
  decide

theorem gebuehren_beispiele :
    hoeheFestzulegen .anwalt = .besteht ∧ hoeheFestzulegen .gebuehren = .besteht ∧ hoeheFestzulegen .barauslagen = .nichtGeregelt ∧
    einwendungenImRekursverfahren .gebuehren = .besteht ∧ einwendungenImRekursverfahren .anwalt = .nichtGeregelt ∧
    einwendungenImRekursverfahren .barauslagen = .nichtGeregelt := by
  decide

end AustrianLawLean.ZPO.VerfahrenshilfeAntrag66
