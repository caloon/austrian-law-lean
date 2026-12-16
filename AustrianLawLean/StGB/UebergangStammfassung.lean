import AustrianLawLean.StGB.InkrafttretenStammfassung

/-!
# Übergangsbestimmungen zum Inkrafttreten der Stammfassung (§ 326 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgerufen am 15. Dezember 2026), CC BY 4.0. StGB (Gesetzesnummer `10002296`): § 326 `NOR40281271` (in der Fassung des Strafrechtsänderungsgesetzes 2026, BGBl. I Nr. 92/2026, in Kraft seit dem 1. November 2026, § 325).

§ 326 regelt vier Übergangsfälle: Abs. 1 (welche Paragraphen des Allgemeinen Teils auch auf Taten nach altem Recht anzuwenden sind), Abs. 2 (Urteile erster Instanz vor dem Inkrafttreten, Satz 2: Aufhebung), Abs. 3 (Antrags-, Ermächtigungs- und Verlangensdelikte), Abs. 4 (Verjährung bei Fahndungsmaßnahmen oder Anklage zur Zeit der Strafprozessreform 2004). Das Modul stellt in `uebergangUrteil` die Regel Urteil erster Instanz vor dem Inkrafttreten allgemein dar, damit sie die Anmerkungsartikel (`StGB.AnmerkungsartikelUebergang`) mit ihren Aufhebungsgründen verwenden. Das Inkrafttreten des Stammgesetzes (1. Jänner 1975) steht in `StGB.InkrafttretenStammfassung`.

Zitate:
* **§ 326 Abs. 1 StGB:** „Die §§ 27, 28, 31 bis 38 und 40 bis 56 sind auch auf Taten anzuwenden, auf die im übrigen die Gesetze anzuwenden sind, die vor dem Inkrafttreten dieses Bundesgesetzes gegolten haben.“
* **§ 326 Abs. 2 StGB:** „Dieses Bundesgesetz ist in Strafsachen nicht anzuwenden, in denen vor seinem Inkrafttreten das Urteil in erster Instanz gefällt worden ist. Nach Aufhebung eines solchen Urteiles infolge einer Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme des Strafverfahrens oder eines Einspruches ist jedoch im Sinne der §§ 1 und 61 in Verbindung mit Abs. 1 vorzugehen.“
* **§ 326 Abs. 3 StGB:** „Die Bestimmungen dieses Bundesgesetzes darüber, daß der Täter einer strafbaren Handlung nur auf Verlangen, auf Antrag oder mit Ermächtigung einer Person zu verfolgen ist, gelten auch für strafbare Handlungen, die vor dem Inkrafttreten dieses Bundesgesetzes begangen worden sind, es sei denn, daß im Zeitpunkt des Inkrafttretens bereits die Anklageschrift oder der Antrag auf Bestrafung eingebracht sind.“
* **§ 326 Abs. 4 StGB:** „Bei einer Tat, wegen der zum Zeitpunkt des Inkrafttretens des Strafprozessreformgesetzes, BGBl. I Nr. 19/2004, bereits gerichtliche Fahndungsmaßnahmen gegen den Beschuldigten eingeleitet waren oder Anklage eingebracht worden ist, wird die Zeit, während der wegen dieser Tat Fahndungsmaßnahmen aufrecht sind oder ein Hauptverfahren anhängig ist, nicht in die Verjährungsfrist eingerechnet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 15. Dezember 2026 (`tools/paket_vorbereiten.py`, je Paragraph die ersten zehn Treffer, mit Text): § 326 0 Treffer. Die Rechtssätze, die das RIS unter der Norm „StGB § 323“ führt (24 Treffer, davon die ersten zehn gespeichert und gelesen, **14 nicht gelesen: mehr als zehn Treffer**) und unter „StGB § 328“ (1 Treffer), betreffen nach ihrem Inhalt die Übergangsbestimmungen der Stammfassung, also § 326 (die Absätze 1 und 2 des früheren „§ 323“ entsprechen dem Wortlaut von § 326 Abs. 1 und 2; Aufhebung … im Sinne des § 323 Abs 2 zweiter Satz entspricht Abs. 2 Satz 2). Eine Umnummerierungsvorschrift wurde nicht gelesen (siehe `StGB.Schlussbestimmungen`). Nicht abgefragt: VwGH und VfGH.

* **Aufhebung nur bei Beseitigung des Schuldspruchs (OGH RS0096450 `ECLI:AT:OGH0002:1975:RS0096450`, 1982-10-27, 13Os133/74 u. a.):** »§ 323 Abs 1 StGB ist in Fällen, in denen das Urteil erster Instanz vor dem Inkrafttreten des StGB gefällt worden ist, grundsätzlich nicht anzuwenden; eine Anwendung dieser Bestimmung (und damit der darin zitierten Bestimmungen des StGB) kommt nur in Frage, wenn das Urteil erster Instanz aufgehoben wird (§ 323 Abs 2 zweiter Satz StGB).« Einordnung: Auslegung, gibt die Verbindung von Satz 1 und Satz 2 wieder; das Modell trägt sie in `uebergangUrteil`.
* **Was „Aufhebung“ ist (OGH RS0096515 `ECLI:AT:OGH0002:1975:RS0096515`, 2008-08-22, 13Os133/74 u. a.):** »Unter Aufhebung des Urteils ist, abgesehen von den Fällen der Wiederaufnahme des Strafverfahrens und des Einspruchs gegen ein Abwesenheitsurteil, im Schöffengerichtsverfahren die Beseitigung des Urteils wegen vorliegender Nichtigkeitsgründe oder im Falle einer Beschwerde zur Wahrung des Gesetzes auch wegen anderer Gesetzesverletzungen zum Nachteil des Angeklagten (siehe insbesondere §§ 288 Abs 2, 289 StPO) nicht aber auch eine Abänderung des Strafausspruches über Berufung gegen den Ausspruch über die Strafe zu verstehen (siehe § 295 StPO).« Ebenso (OGH RS0096519 `ECLI:AT:OGH0002:1975:RS0096519`, 2008-08-22, 13Os133/74 u. a.): »Eine Aufhebung eines Urteils (im Sinne des § 323 Abs 2 zweiter Satz StGB) auf Grund einer Berufung kommt nur bei einer im Verfahren vor dem Bezirksgericht und vor dem Einzelrichter des Gerichtshof 1. Instanz vorgesehenen Berufung wegen des Ausspruches über die Schuld (siehe §§ 470 Z 3, 489 Abs 1 StPO) in Frage.« Einordnung: Auslegung des Wortes „Berufung“ in Satz 2: eine Strafberufung allein hebt das Urteil nicht auf. Das Modell führt dafür zwei Ausgänge: `berufungWegenSchuld` (Aufhebung) und `berufungWegenStrafe` (keine).
* **Berufung gegen die Strafe, Schuldspruch unberührt (OGH RS0091617 `ECLI:AT:OGH0002:1975:RS0091617`, 1978-09-20):** »Bleibt der Schuldspruch eines angefochtenen Urteils, das in erster Instanz vor Inkrafttreten des StGB gefällt worden ist, unberührt, so sind bei der Entscheidung über die Berufung (Strafberufung) die in § 323 Abs 1 StGB angeführten Bestimmungen des StGB nicht anzuwenden. Es ist vielmehr das StG bzw das BedVG zugrundezulegen.« Ebenso (OGH RS0087447 `ECLI:AT:OGH0002:1975:RS0087447`, 1975-05-21): »Bei Erfolglosigkeit der Nichtigkeitsbeschwerde gegen ein vor dem 01.01.1975 gefälltes Strafurteil, hat bei Stattgebung der Berufung die Strafzumessung - auch hinsichtlich der Strafart, allerdings ohne Ausspruch von Verschärfungen - nach altem Gesetz zu erfolgen.« Einordnung: bestätigt die Folge der vorigen Rechtssätze (altes Recht, Satz 1); das Modell gibt dafür `nichtAnzuwenden`.
* **Teilaufhebung (OGH RS0096482 `ECLI:AT:OGH0002:1975:RS0096482`, 1983-04-14):** »a) Bei Teilaufhebung ist nach § 323 Abs 1 und Abs 2, zweiter Satz, StGB vorzugehen. b) Mischung aus altem und neuem Recht nicht zulässig.« Ebenso (OGH RS0090962 `ECLI:AT:OGH0002:1975:RS0090962`, 1983-04-14): »Ist nach Teilaufhebung des angefochtenen Urteils die Strafe neu zu bemessen, so ist bei Vorliegen mehrerer strafbarer Handlungen § 28 StGB anzuwenden, wobei die höchste Strafe auch eine Strafdrohung des StG 1945 sein kann.« Einordnung: Lesart zu Satz 2 und zu Abs. 1 (§ 28 steht in Abs. 1); nicht modelliert, weil das Modell keine Teilaufhebung unterscheidet (nur als Quelle; `abs1_beispiele` zeigt, dass § 28 zu Abs. 1 gehört).
* **Günstigkeitsvergleich (OGH RS0091866 `ECLI:AT:OGH0002:1978:RS0091866`, 1978-12-14, 12Os131/78 u. a.):** »Für den Günstigkeitsvergleich hat § 323 Abs 1 StGB außer Betracht zu bleiben; erst wenn der Günstigkeitsvergleich zugunsten des StG ausfällt, sind bei dessen Anwendungen auch die im § 323 Abs 1 StGB zitierten Bestimmungen des StGB anzuwenden.« Einordnung: Auslegung der Reihenfolge; das Modell nimmt das Ergebnis des Vergleichs (im übrigen altes Recht anzuwenden) als Eingabe von Abs. 1 (`imUebrigenAltesRecht`), der Vergleich selbst ist nicht modelliert.
* **Strafart bei altem Recht (OGH RS0087402 `ECLI:AT:OGH0002:1975:RS0087402`, 1976-04-14):** »Ist nach den Übergangsbestimmungen des § 323 StGB noch altes Recht anzuwenden, so ist, wenn einer Berufung gegen eine vor dem Inkrafttreten des StGB verhängte Strafe stattgegeben wird, auf Kerkerstrafe bzw Arreststrafe und nicht auf "Freiheitsstrafe" zu erkennen, wobei jedoch Verschärfungen nicht mehr auszusprechen sind.« Einordnung: Folge für die Strafart bei altem Recht; nicht modelliert (nur Quelle). Das RIS führt den Rechtssatz auch unter „StGB § 328“; sein Inhalt betrifft nicht die Vollzugsklausel.
* **OLG (RL0000165 `ECLI:AT:OLG0459:2016:RL0000165`, 8Bs5/16s, 2016-02-02):** »Bei (Schuld- und) Strafberufungen greift eine Rückwirkung der neuen günstigeren Rechtslage nur dann Platz, wenn das Urteil erster Instanz (in seinem Schuldspruch) aufgehoben wird und das Rechtsmittelgericht oder das Erstgericht nach Verfahrenserneuerung in der Sache selbst entscheidet.« Einordnung: Gleiche Lesart wie die OGH-Rechtssätze zur Aufhebung des Schuldspruchs (auch hier eine Entscheidung zu „§ 323 Abs 2“ im RIS-Verweis); gestützt wird `strafberufung_keine_aufhebung`.
* **Nicht einschlägig:** RS0088719 (`ECLI:AT:OGH0002:1972:RS0088719`, 1992-07-17) behandelt Art IX KPStG (»Diese Gesetzesstelle (Anmerkung: Art IX KPStG) ermöglicht die Anwendung des milderen neuen Rechts …«), nicht § 326; RS0102640 (`ECLI:AT:OGH0002:1996:RS0102640`, 1996-09-17) ist nur ein Verweis (»Informationen zu § 323 StGB Verweisungen: Vgl auch § 1 StGB und § 61 StGB.«). Beide stehen ohne Folgerung hier.

## Spannungen

Keine belegte Spannung: Die Rechtssätze zu „Berufung“ (RS0096515, RS0096519) schränken das Wort „Berufung“ in Abs. 2 Satz 2 ein, ohne dem Wortlaut zu widersprechen („Nach Aufhebung eines solchen Urteiles infolge … Berufung“ setzt eine Aufhebung voraus).

**Wortlautfragen** (nicht als Spannung geführt):
* Abs. 2 Satz 1 „vor seinem Inkrafttreten … gefällt“: Das Modell liest „vor“ als vor dem Beginn des Inkrafttretenstages (`urteil_stichtag`: ein Urteil am 1. Jänner 1975 liegt nicht „vor“ dem Inkrafttreten, Lesart des Wortlauts). Hat die Strafsache kein Urteil erster Instanz vor dem Inkrafttreten, sagt Abs. 2 nichts (`none`).
* Abs. 2 Satz 2 „jedoch im Sinne der §§ 1 und 61 in Verbindung mit Abs. 1 vorzugehen“: Das Modell führt das als Ausgang `nachParagraphen1Und61` und rechnet den Günstigkeitsvergleich nicht selbst.
* Aufhebung aus einem anderen als den genannten Gründen: Satz 1 bleibt (das Urteil ist vor dem Inkrafttreten gefällt), Satz 2 greift nicht (Lesart des Wortlauts, `anderer_grund_satz1`; keine Rechtsprechung gelesen).
* Abs. 3 „im Zeitpunkt des Inkrafttretens bereits … eingebracht“: Das Modell liest „bereits“ als vor dem Inkrafttretenstag (Einbringung am 1. Jänner 1975 selbst ist nicht „bereits“; Lesart, `antrag_beispiele`). „Es sei denn“ ist eine Ausnahme: Dann gelten die Bestimmungen über Verlangen, Antrag und Ermächtigung für diese Taten nicht (`nichtAnzuwenden`). Für Taten ab dem Inkrafttreten sagt Abs. 3 nichts (`none`).
* Abs. 4 „Zeit, während der … aufrecht sind oder ein Hauptverfahren anhängig ist“: Die Zeit ist die Vereinigung der Zeiträume; liegen Fahndungsmaßnahmen und Hauptverfahren gleichzeitig vor, darf der Aufrufer die Tage nicht doppelt zählen (`hemmzeitTage` ist die Länge der Vereinigung). Der Zeitpunkt des Inkrafttretens des Strafprozessreformgesetzes steht nicht im Wortlaut; das Modell nimmt nur das Ergebnis (waren eingeleitet oder Anklage eingebracht) als Tatsache.
* Abs. 1 „§§ 27, 28, 31 bis 38 und 40 bis 56“: Das Modell zählt nur ganze Paragraphennummern; Paragraphen mit Buchstabenzusatz (etwa § 39a) sind nicht Teil der Eingabe. Der Wortlaut nennt § 39 nicht.

## Befunde

* **Abs. 1 (`abs1_beispiele`, `abs1_grenzen`):** In der Liste stehen die Paragraphen 27, 28, 31 bis 38 und 40 bis 56; die Grenzen 26, 29, 30, 39 und 57 stehen nicht darin. Nur wenn im übrigen das alte Recht anzuwenden ist, gilt Abs. 1 (`gilt`); ist das offen, bleibt es `offen`; sonst sagt er nichts (`keineAussage`).
* **Abs. 2 (`urteil_beispiele`, `urteil_stichtag`, `strafberufung_keine_aufhebung`, `anderer_grund_satz1`, `satz1_ohne_aufhebung`):** Ein Urteil erster Instanz vor dem 1. Jänner 1975 führt zum alten Recht (`nichtAnzuwenden`); wird es aus einem der genannten Gründe aufgehoben, ist nach §§ 1 und 61 vorzugehen; eine Strafberufung allein hebt es nicht auf.
* **Abs. 3 (`antrag_beispiele`):** Für Taten vor dem Inkrafttreten gelten die Bestimmungen über Antrag, Verlangen und Ermächtigung, außer Anklageschrift oder Antrag auf Bestrafung waren schon eingebracht.
* **Abs. 4 (`verjaehrung_beispiele`, `eingerechnet_hoechstens_gesamt`):** Bei Fahndungsmaßnahmen oder Anklage zur Zeit der Strafprozessreform bleiben die Tage der Fahndung und des Hauptverfahrens außer Ansatz; sonst sagt Abs. 4 nichts.

**Annahmen:** (1) Alle Zeitpunkte sind Kalendertage (`Datum`); „vor dem Inkrafttreten“ heißt vor dem Beginn des Inkrafttretenstages (Lesart des Wortlauts). (2) Bei `none` sagt das Modell nichts, kein Umkehrschluss. (3) Die Aufhebungsgründe sind Eingabe; „Berufung“ ist nach OGH RS0096519 und RS0096515 Berufung wegen des Ausspruchs über die Schuld, Strafberufung hebt das Urteil nicht auf. (4) Ob das alte Recht „im übrigen“ anzuwenden ist (Abs. 1), ist das Ergebnis eines Günstigkeitsvergleichs und Eingabe (RS0091866). (5) Die Tage der Verjährungsfrist sind ganze Tage.

## Nicht modelliert

* Der Inhalt der in Abs. 1 genannten Paragraphen (§§ 27, 28, 31 bis 38, 40 bis 56), der §§ 1 und 61 (Günstigkeitsvergleich) und der Antrags-, Ermächtigungs- und Verlangensdelikte im Besonderen Teil.
* Teilaufhebung und das Verbot der Mischung von altem und neuem Recht (RS0096482), die Strafart und das Verbot von Verschärfungen bei altem Recht (RS0087402, RS0087447), § 28 bei Teilaufhebung (RS0090962): nur als Quelle.
* Das Strafprozessreformgesetz, BGBl. I Nr. 19/2004, selbst und die Berechnung der Verjährungsfrist (§ 57 StGB, § 58 StGB): Abs. 4 sagt nur, welche Zeit nicht eingerechnet wird. Die 14 nicht gelesenen Rechtssätze zu „StGB § 323“ (mehr als zehn Treffer).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 326 StGB (Übergang der Stammfassung: Urteil erster Instanz vor Inkrafttreten, §§ 1, 61), OGH RS0096515, RS0096519 zum alten § 323 | `urteil_stichtag`, `satz1_ohne_aufhebung`, `strafberufung_keine_aufhebung`

namespace AustrianLawLean.StGB.UebergangStammfassung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.StGB.InkrafttretenStammfassung

/-- Was eine Übergangsregel für einen Fall sagt: Sie gilt (`gilt`), sie sagt nichts (`keineAussage`: eine Voraussetzung steht fest nicht vor; das heißt weder „gilt nicht“ noch „straflos“) oder es ist offen, weil eine Voraussetzung offen ist und keine fest verneint wird. -/
inductive Aussage where
  | gilt
  | keineAussage
  | offen
  deriving DecidableEq, Repr

/-- Eine Wertung als Aussage einer Regel: `ja` gilt, `nein` sagt nichts, `offen` bleibt offen (feststehend schlägt offen: ein festes `nein` in der Kleene-Konjunktion der Voraussetzungen macht das Ganze `nein`). -/
def aussageAus (w : Wertung) : Aussage :=
  match w with
  | .ja => .gilt
  | .nein => .keineAussage
  | .offen => .offen

/-- Ob ein Tag (Tat, Anhängigkeit) vor einem Stichtag liegt; ein unbekannter Tag ist `offen`. -/
def datumVor (d : Option Datum) (grenze : Datum) : Wertung :=
  match d with
  | none => .offen
  | some t => ofBool (Datum.lt t grenze)

/-- Ob ein Tag nach einem Stichtag liegt; ein unbekannter Tag ist `offen`. -/
def datumNach (d : Option Datum) (grenze : Datum) : Wertung :=
  match d with
  | none => .offen
  | some t => ofBool (Datum.lt grenze t)

/-- **Satz (Stichtagsvergleiche):** Ein Tag vor dem Stichtag ist `ja`, der Stichtag selbst und spätere Tage sind `nein`; bei `datumNach` umgekehrt (der Stichtag selbst ist nicht "nach" ihm); ein unbekannter Tag ist `offen`. -/
theorem datum_hilfen :
    datumVor (some ⟨2000, 1, 1⟩) ⟨2000, 1, 2⟩ = .ja ∧ datumVor (some ⟨2000, 1, 2⟩) ⟨2000, 1, 2⟩ = .nein ∧
    datumVor (some ⟨2000, 1, 3⟩) ⟨2000, 1, 2⟩ = .nein ∧ datumVor none ⟨2000, 1, 2⟩ = .offen ∧
    datumNach (some ⟨2000, 1, 3⟩) ⟨2000, 1, 2⟩ = .ja ∧ datumNach (some ⟨2000, 1, 2⟩) ⟨2000, 1, 2⟩ = .nein ∧
    datumNach (some ⟨2000, 1, 1⟩) ⟨2000, 1, 2⟩ = .nein ∧ datumNach none ⟨2000, 1, 2⟩ = .offen := by
  decide

/-- Ob das Paragraph des Allgemeinen Teils in der Liste von Abs. 1 steht: §§ 27, 28, 31 bis 38 und 40 bis 56 (ganze Paragraphennummern).
    @key p326/abs1 -/
def inListeAbs1 (nummer : Nat) : Bool :=
  nummer == 27 || nummer == 28 || (31 ≤ nummer && nummer ≤ 38) || (40 ≤ nummer && nummer ≤ 56)

/-- § 326 Abs. 1: Die Paragraphen der Liste sind auch auf Taten anzuwenden, auf die im übrigen die Gesetze anzuwenden sind, die vor dem Inkrafttreten gegolten haben (`imUebrigenAltesRecht`, Ergebnis des Günstigkeitsvergleichs, eine Wertung des Aufrufers, Voreinstellung offen). Steht der Paragraph nicht in der Liste, sagt der Absatz nichts; steht fest, dass im übrigen neues Recht gilt, auch nicht.
    @key p326/abs1 -/
def abs1Anzuwenden (nummer : Nat) (imUebrigenAltesRecht : Wertung := .offen) : Aussage :=
  if inListeAbs1 nummer then aussageAus imUebrigenAltesRecht else .keineAussage

/-- **Befund (Abs. 1):** § 27, § 28, § 31, § 38, § 40 und § 56 stehen in der Liste; wenn im übrigen altes Recht gilt, sind sie anzuwenden; sonst keine Aussage. -/
theorem abs1_beispiele :
    abs1Anzuwenden 27 .ja = .gilt ∧ abs1Anzuwenden 28 .ja = .gilt ∧ abs1Anzuwenden 31 .ja = .gilt ∧
    abs1Anzuwenden 38 .ja = .gilt ∧ abs1Anzuwenden 40 .ja = .gilt ∧ abs1Anzuwenden 56 .ja = .gilt ∧
    abs1Anzuwenden 28 .nein = .keineAussage ∧ abs1Anzuwenden 28 .offen = .offen ∧ abs1Anzuwenden 28 = .offen := by
  decide

/-- **Befund (Abs. 1, Grenzen):** § 26, § 29, § 30, § 39 und § 57 stehen nicht in der Liste, auch wenn im übrigen altes Recht gilt. -/
theorem abs1_grenzen :
    abs1Anzuwenden 26 .ja = .keineAussage ∧ abs1Anzuwenden 29 .ja = .keineAussage ∧ abs1Anzuwenden 30 .ja = .keineAussage ∧
    abs1Anzuwenden 39 .ja = .keineAussage ∧ abs1Anzuwenden 57 .ja = .keineAussage ∧ abs1Anzuwenden 26 .offen = .keineAussage := by
  decide

/-- Der Ausgang eines Rechtsmittels gegen ein Urteil erster Instanz (Eingabe für Satz 2). -/
inductive Rechtsmittelerfolg where
  /-- Das Urteil wird infolge einer Nichtigkeitsbeschwerde aufgehoben. -/
  | nichtigkeitsbeschwerde
  /-- Das Urteil wird infolge einer Berufung wegen des Ausspruchs über die Schuld aufgehoben (OGH RS0096519). -/
  | berufungWegenSchuld
  /-- Eine Berufung gegen den Ausspruch über die Strafe ändert nur den Strafausspruch; das Urteil wird nicht aufgehoben (OGH RS0096515). -/
  | berufungWegenStrafe
  /-- Das Urteil wird infolge einer Wiederaufnahme des Strafverfahrens aufgehoben. -/
  | wiederaufnahme
  /-- Das Urteil wird infolge einer Erneuerung des Strafverfahrens aufgehoben. -/
  | erneuerung
  /-- Das Urteil wird infolge eines Einspruchs aufgehoben. -/
  | einspruch
  /-- Das Urteil wird aus einem anderen als den genannten Gründen aufgehoben. -/
  | anderer
  deriving DecidableEq, Repr

/-- Was für die Strafsache gilt (für Satz 1 und Satz 2 und für die Übergangsartikel mit demselben Wortlaut). -/
inductive Vorgehen where
  /-- Das Bundesgesetz (die geänderten Bestimmungen) ist in der Strafsache nicht anzuwenden (Satz 1). -/
  | nichtAnzuwenden
  /-- Es ist im Sinne der §§ 1 und 61 vorzugehen (Satz 2; bei § 326 in Verbindung mit Abs. 1). -/
  | nachParagraphen1Und61
  deriving DecidableEq, Repr

/-- Die Regel Urteil erster Instanz vor dem Inkrafttreten (§ 326 Abs. 2 und die gleich lautenden Übergangsartikel): Wurde das Urteil in erster Instanz vor dem Inkrafttreten gefällt (`urteil = some tag`, `tag` vor `inkraft`), ist das Gesetz nicht anzuwenden (Satz 1); wird das Urteil aus einem der genannten Gründe (`genannt`) aufgehoben, ist im Sinne der §§ 1 und 61 vorzugehen (Satz 2). Gab es kein Urteil vor dem Inkrafttreten, sagt die Regel nichts (`none`).
    @key p326/abs2 -/
def uebergangUrteil (genannt : List Rechtsmittelerfolg) (inkraft : Datum) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) :
    Option Vorgehen :=
  match urteil with
  | none => none
  | some tag =>
    if Datum.lt tag inkraft then
      match erfolg with
      | some g => if genannt.contains g then some .nachParagraphen1Und61 else some .nichtAnzuwenden
      | none => some .nichtAnzuwenden
    else none

/-- § 326 Abs. 2 Satz 2: Die genannten Gründe sind Nichtigkeitsbeschwerde, Berufung (wegen der Schuld), Wiederaufnahme und Einspruch.
    @key p326/abs2/satz2 -/
def gruende326 : List Rechtsmittelerfolg :=
  [.nichtigkeitsbeschwerde, .berufungWegenSchuld, .wiederaufnahme, .einspruch]

/-- § 326 Abs. 2: Das Urteil erster Instanz wurde am `urteil` gefällt, das Rechtsmittel hatte den Erfolg `erfolg`.
    @key p326/abs2/satz1, p326/abs2/satz2 -/
def abs2 (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  uebergangUrteil gruende326 inkraftStammfassung urteil erfolg

/-- **Befund (Abs. 2):** Urteil am 31. Dezember 1974: nicht anzuwenden; aufgehoben wegen Nichtigkeitsbeschwerde, Berufung wegen der Schuld, Wiederaufnahme oder Einspruch: §§ 1, 61; Urteil am 1. Jänner 1975 oder kein Urteil: keine Aussage. -/
theorem urteil_beispiele :
    abs2 (some ⟨1974, 12, 31⟩) none = some .nichtAnzuwenden ∧
    abs2 (some ⟨1974, 12, 31⟩) (some .nichtigkeitsbeschwerde) = some .nachParagraphen1Und61 ∧
    abs2 (some ⟨1974, 12, 31⟩) (some .berufungWegenSchuld) = some .nachParagraphen1Und61 ∧
    abs2 (some ⟨1974, 12, 31⟩) (some .wiederaufnahme) = some .nachParagraphen1Und61 ∧
    abs2 (some ⟨1974, 12, 31⟩) (some .einspruch) = some .nachParagraphen1Und61 ∧
    abs2 (some ⟨1975, 1, 1⟩) none = none ∧ abs2 none (some .wiederaufnahme) = none := by
  decide

/-- **Befund (Abs. 2 Satz 1, Stichtag):** Ein Urteil am 31. Dezember 1974 liegt vor dem Inkrafttreten, eines am 1. Jänner 1975 nicht (Lesart: „vor seinem Inkrafttreten“ heißt vor dem Beginn des Inkrafttretenstages). -/
theorem urteil_stichtag :
    abs2 (some ⟨1974, 12, 31⟩) none = some .nichtAnzuwenden ∧ abs2 (some ⟨1975, 1, 1⟩) none = none := by
  decide

/-- **Satz (Satz 1 ohne Aufhebung, jede Fassung der Regel):** Ein Urteil erster Instanz vor dem Inkrafttreten, das nicht aufgehoben wird, führt bei jeder Liste von Gründen zu `nichtAnzuwenden`. -/
theorem satz1_ohne_aufhebung (genannt : List Rechtsmittelerfolg) (inkraft tag : Datum) (h : Datum.lt tag inkraft = true) :
    uebergangUrteil genannt inkraft (some tag) none = some .nichtAnzuwenden := by
  simp [uebergangUrteil, h]

/-- Nicht-Leerheit von `satz1_ohne_aufhebung`: § 326 mit einem Urteil am 1. Jänner 1970. -/
example : uebergangUrteil gruende326 inkraftStammfassung (some ⟨1970, 1, 1⟩) none = some .nichtAnzuwenden := by decide

/-- **Satz (Strafberufung hebt nicht auf, OGH RS0096515, RS0096519, RS0091617, RL0000165):** Wird das Urteil nur im Strafausspruch auf eine Berufung gegen die Strafe geändert, bleibt es beim alten Recht. -/
theorem strafberufung_keine_aufhebung :
    abs2 (some ⟨1974, 12, 31⟩) (some .berufungWegenStrafe) = some .nichtAnzuwenden := by
  decide

/-- **Satz (anderer Aufhebungsgrund, Lesart des Wortlauts):** Wird das Urteil aus einem anderen als den genannten Gründen aufgehoben, bleibt Satz 1 (nicht anzuwenden); Satz 2 greift nicht. -/
theorem anderer_grund_satz1 :
    abs2 (some ⟨1974, 12, 31⟩) (some .anderer) = some .nichtAnzuwenden ∧
    abs2 (some ⟨1974, 12, 31⟩) (some .erneuerung) = some .nichtAnzuwenden := by
  decide

/-- Ergebnis der Prüfung von Abs. 3. -/
inductive Antragsregel where
  /-- Die Bestimmungen über Verlangen, Antrag und Ermächtigung gelten auch für die vor dem Inkrafttreten begangene Tat. -/
  | anzuwenden
  /-- Sie gelten für diese Tat nicht (Ausnahme: Anklageschrift oder Antrag auf Bestrafung waren schon eingebracht). -/
  | nichtAnzuwenden
  /-- Es ist nicht bekannt, ob vor dem Inkrafttreten eingebracht wurde, daher offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Ob zum Zeitpunkt des Inkrafttretens Anklageschrift oder Antrag auf Bestrafung eingebracht waren: nicht, an einem Tag oder unbekannt (Eingabe zu Abs. 3). -/
inductive Einbringung where
  | keine
  | am (tag : Datum)
  | unbekannt
  deriving DecidableEq, Repr

/-- § 326 Abs. 3: Für eine Tat vor dem Inkrafttreten gelten die Bestimmungen, nach denen der Täter nur auf Verlangen, Antrag oder mit Ermächtigung zu verfolgen ist, auch, es sei denn, im Zeitpunkt des Inkrafttretens war die Anklageschrift oder der Antrag auf Bestrafung bereits eingebracht (`eingebracht = am tag`; `keine` heißt: nichts eingebracht, `unbekannt` lässt das Ergebnis offen). Für Taten ab dem Inkrafttreten sagt der Absatz nichts (`none`).
    @key p326/abs3 -/
def antragserfordernis (tatzeit : Datum) (eingebracht : Einbringung) : Option Antragsregel :=
  if Datum.lt tatzeit inkraftStammfassung then
    match eingebracht with
    | .am tag => if Datum.lt tag inkraftStammfassung then some .nichtAnzuwenden else some .anzuwenden
    | .keine => some .anzuwenden
    | .unbekannt => some .offen
  else none

/-- **Befund (Abs. 3):** Tat vor dem Inkrafttreten, nichts eingebracht: anzuwenden; unbekannt, ob eingebracht: offen; eingebracht am 31. Dezember 1974: nicht anzuwenden; eingebracht am 1. Jänner 1975: anzuwenden; Tat am 1. Jänner 1975: keine Aussage. -/
theorem antrag_beispiele :
    antragserfordernis ⟨1974, 6, 1⟩ .keine = some .anzuwenden ∧
    antragserfordernis ⟨1974, 6, 1⟩ (.am ⟨1974, 12, 31⟩) = some .nichtAnzuwenden ∧
    antragserfordernis ⟨1974, 6, 1⟩ (.am ⟨1975, 1, 1⟩) = some .anzuwenden ∧
    antragserfordernis ⟨1974, 6, 1⟩ .unbekannt = some .offen ∧
    antragserfordernis ⟨1975, 1, 1⟩ .keine = none ∧ antragserfordernis ⟨1975, 1, 1⟩ (.am ⟨1974, 12, 31⟩) = none := by
  decide

/-- § 326 Abs. 4: Waren bei einer Tat zum Zeitpunkt des Inkrafttretens des Strafprozessreformgesetzes gerichtliche Fahndungsmaßnahmen eingeleitet oder Anklage eingebracht (`fahndungOderAnklage`), werden die Tage, in denen Fahndungsmaßnahmen aufrecht sind oder ein Hauptverfahren anhängig ist (`hemmzeitTage`, Länge der Vereinigung der Zeiträume), nicht in die Verjährungsfrist eingerechnet; es bleiben `gesamtTage - hemmzeitTage` Tage. Sonst sagt Abs. 4 nichts (`none`); das gilt auch für widersprüchliche Eingaben mit mehr Hemmtagen als Gesamttagen (keine Aussage statt einer gekappten 0).
    @key p326/abs4 -/
def eingerechneteTage (gesamtTage hemmzeitTage : Nat) (fahndungOderAnklage : Bool) : Option Nat :=
  if fahndungOderAnklage && hemmzeitTage ≤ gesamtTage then some (gesamtTage - hemmzeitTage) else none

/-- **Befund (Abs. 4):** Von 1000 Tagen mit 300 Tagen Fahndung oder Hauptverfahren werden 700 eingerechnet; ohne die Voraussetzung keine Aussage. -/
theorem verjaehrung_beispiele :
    eingerechneteTage 1000 300 true = some 700 ∧ eingerechneteTage 1000 300 false = none ∧ eingerechneteTage 1000 0 true = some 1000 ∧ eingerechneteTage 1000 1001 true = none ∧ eingerechneteTage 1000 1000 true = some 0 := by
  decide

/-- **Satz (Abs. 4):** Es werden nie mehr Tage eingerechnet als verstrichen sind, und die eingerechneten Tage sind genau die Differenz; mehr Hemmtage als Gesamttage ergeben keine Aussage (nicht 0). -/
theorem eingerechnet_hoechstens_gesamt (g h : Nat) (n : Nat) (hn : eingerechneteTage g h true = some n) : n ≤ g ∧ n + h = g := by
  simp [eingerechneteTage] at hn
  omega

/-- **Satz (Abs. 4, widersprüchliche Eingabe):** Mehr Hemmtage als Gesamttage: keine Aussage. -/
theorem eingerechnet_widerspruch (g h : Nat) (hh : g < h) : eingerechneteTage g h true = none := by
  simp [eingerechneteTage]
  omega

/-- Nicht-Leerheit von `eingerechnet_hoechstens_gesamt`: 700 von 1000 Tagen. -/
example : eingerechneteTage 1000 300 true = some 700 := by decide

end AustrianLawLean.StGB.UebergangStammfassung
