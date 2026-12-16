import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VfGG.Zusammensetzung

/-!
# Gelöbnis, Geheimhaltung, Urlaub und Meldung von Tätigkeiten der Mitglieder des Verfassungsgerichtshofes (§§ 8, 8a, 9, 11 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 8 (`NOR40095746`), § 8a (`NOR40270780`), § 9 (`NOR12004563`),
§ 11 (`NOR40166304`).

Das Modul erfasst die Amtspflichten der Mitglieder und Ersatzmitglieder: das Gelöbnis vor dem Amtsantritt und wem es abzulegen ist (§ 8), die Geheimhaltung nach dem
Informationsfreiheitsgesetz mit Aussagepflichten vor Gericht und Behörden und der Entbindung durch den Gerichtshof (§ 8a), wer den Urlaub erteilt (§ 9) und die Meldung
beruflicher und leitender Tätigkeiten binnen eines Monats mit der Veröffentlichung auf der Website (§ 11). Die Monatsfrist rechnet wie bei der Ausschreibung nach
`AustrianLawLean.VfGG.Zusammensetzung` mit zwei Lesarten (`rechtzeitigNachMonaten`), die Dreijahresdauer der Veröffentlichung mit einer eigenen Rechnung. Die Enthebung wegen
gröblicher Verletzung der Geheimhaltung (§ 10 Abs 1 lit c) steht in `AustrianLawLean.VfGG.Enthebung`.

Zitate:
* **§ 8 VfGG:**
  * § 8 Abs 1: „Die Mitglieder des Verfassungsgerichtshofes geloben vor dem Antritt ihres Amtes die unverbrüchliche Beobachtung der Verfassung und aller anderen Gesetze der Republik sowie die gewissenhafte Erfüllung ihrer Pflichten.“
  * § 8 Abs 2: „Der Präsident und der Vizepräsident legen das Gelöbnis in die Hand des Bundespräsidenten, die Mitglieder und Ersatzmitglieder in die Hand des Präsidenten ab.“
  * § 8 Abs 3: „Die Beifügung einer religiösen Beteuerung zu den nach den Abs. 1 und 2 abzulegenden Gelöbnissen ist zulässig.“
* **§ 8a VfGG:**
  * § 8a Abs 1: „Die Mitglieder (Ersatzmitglieder) des Verfassungsgerichtshofes sind zur Geheimhaltung aller ihnen ausschließlich aus ihrer amtlichen Tätigkeit bekannt gewordenen Tatsachen verpflichtet, soweit und solange dies aus den in § 6 Abs. 1 des Informationsfreiheitsgesetzes – IFG, BGBl. I Nr. 5/2024, genannten Gründen erforderlich und verhältnismäßig ist.“
  * § 8a Abs 2: „Die Pflicht zur Geheimhaltung gemäß Abs. 1 besteht auch nach Beendigung der Amtstätigkeit.“
  * § 8a Abs 3 Satz 1: „Hat das Mitglied (Ersatzmitglied) vor Gericht oder vor einer Verwaltungsbehörde auszusagen und lässt sich aus der Ladung erkennen, dass der Gegenstand der Aussage der Geheimhaltung nach Abs. 1 unterliegen könnte, hat das Mitglied (Ersatzmitglied) dies dem Präsidenten zu melden.“
  * § 8a Abs 3 Satz 2: „Ob das Mitglied (Ersatzmitglied) von der Verpflichtung zur Geheimhaltung zu entbinden ist, entscheidet der Verfassungsgerichtshof in nichtöffentlicher Sitzung.“
  * § 8a Abs 3 Satz 3: „Der Verfassungsgerichtshof hat dabei das Interesse an der Geheimhaltung gegen das Interesse an der Aussage abzuwägen, wobei der Zweck des Verfahrens sowie der dem Mitglied (Ersatzmitglied) allenfalls drohende Schaden zu berücksichtigen sind.“
  * § 8a Abs 3 Satz 4: „Der Verfassungsgerichtshof kann die Entbindung unter der Voraussetzung aussprechen, dass die Öffentlichkeit von dem Teil der Aussage, der den Gegenstand der Entbindung bildet, ausgeschlossen wird.“
  * § 8a Abs 4 Satz 1: „Lässt sich aus der Ladung nicht erkennen, dass der Gegenstand der Aussage der Geheimhaltung nach Abs. 1 unterliegen könnte, und stellt sich dies erst bei der Vernehmung des Mitglieds (Ersatzmitglieds) heraus, so hat das Mitglied (Ersatzmitglied) die Beantwortung weiterer Fragen zu verweigern.“
  * § 8a Abs 4 Satz 2: „Bei fortdauerndem Interesse an der Aussage hat das Gericht oder die Verwaltungsbehörde die Entbindung des Mitglieds (Ersatzmitglieds) von der Verpflichtung nach Abs. 1 beim Präsidenten des Verfassungsgerichtshofes zu beantragen.“
  * § 8a Abs 4 Satz 3: „Der Verfassungsgerichtshof entscheidet über die Entbindung nach den in Abs. 3 festgelegten Grundsätzen in nichtöffentlicher Sitzung.“
* **§ 9 VfGG:**
  * § 9 Satz 1: „Die Erteilung eines Urlaubes an den Präsidenten oder Vizepräsidenten ist dem Bundespräsidenten vorbehalten.“
  * § 9 Satz 2: „Den Mitgliedern und Ersatzmitgliedern des Verfassungsgerichtshofes wird der Urlaub vom Präsidenten des Gerichtshofes erteilt.“
* **§ 11 VfGG:**
  * § 11 Abs 1 Satz 1: „Die Mitglieder (Ersatzmitglieder) haben dem Präsidenten innerhalb eines Monats nach ihrer Bestellung folgende Tätigkeiten zu melden:“
  * § 11 Abs 1 Z 1: „die Ausübung eines Berufes;“
  * § 11 Abs 1 Z 2: „jede leitende Stellung in einer Aktiengesellschaft, Gesellschaft mit beschränkter Haftung, Genossenschaft, Stiftung oder Sparkasse, insbesondere als Mitglied des Vorstandes oder Aufsichtsrates einer Aktiengesellschaft, als Geschäftsführer oder Mitglied des Aufsichtsrates einer Gesellschaft mit beschränkter Haftung oder einer Genossenschaft, als Stiftungsvorstand oder Mitglied des Aufsichtsrates einer Stiftung oder als Mitglied des Vorstandes oder Sparkassenrates einer Sparkasse.“
  * § 11 Abs 1 Satz 1: „Wird eine der in den Z 1 und 2 genannten Tätigkeiten nach erfolgter Bestellung zum Mitglied (Ersatzmitglied) aufgenommen oder beendet, so ist auch dies dem Präsidenten innerhalb eines Monats zu melden.“
  * § 11 Abs 2: „Der Präsident hat die gemäß Abs. 1 gemeldeten Tätigkeiten bei den auf der Website www.vfgh.gv.at veröffentlichten Lebensläufen der Mitglieder (Ersatzmitglieder) zu veröffentlichen.“
  * § 11 Abs 3: „Die Veröffentlichungen gemäß Abs. 2 sind für die Dauer von drei Jahren nach Beendigung der jeweiligen Tätigkeit gemäß Abs. 1 aufrechtzuerhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): §§ 8, 8a, 9 und 11 VfGG ohne Treffer. Das heißt nur, dass unter der Norm
„VfGG §n“ im RIS (Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Es gibt deshalb in diesem Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat zu diesen Paragraphen keinen Treffer; die Rechtsprechung des VfGH und des VwGH wurde **nicht abgefragt**. Aus dem
Wortlaut selbst:

**Wortlautfragen:**

* **„Vor dem Antritt ihres Amtes“ (§ 8 Abs 1):** Ob ein Gelöbnis am Tag des Amtsantritts noch „vor“ dem Antritt liegt, sagt der Text nicht; das Modell sagt für den Tag selbst `offen`
  (`gelobtVorAntritt`). Eine Rechtsfolge fehlender oder verspäteter Gelöbnisse nennt § 8 nicht; das Modell erfindet keine.
* **Die Abwägung des § 8a Abs 3 Satz 3** nennt „das Interesse an der Geheimhaltung“ und „das Interesse an der Aussage“; welches überwiegt, ist eine Wertung. Ob ein Überwiegen
  des Aussageinteresses die Entbindung auslöst, ist die natürliche Lesart, sagt der Satz aber nicht ausdrücklich (Annahme).
* **Andere Rechtsformen in § 11 Abs 1 Z 2:** Die Liste (Aktiengesellschaft, GmbH, Genossenschaft, Stiftung, Sparkasse) nennt Kommandit- und Offene Gesellschaften und Vereine nicht; ob
  eine leitende Stellung dort zu melden ist, sagt der Text nicht (`offen`, kein Umkehrschluss auf „nein“).
* **Ende der Dreijahresdauer (§ 11 Abs 3):** „für die Dauer von drei Jahren nach Beendigung“; während der Tätigkeit gilt Abs 2 (die Veröffentlichung ist aufrechtzuerhalten), Abs 3 verlängert nur um drei Jahre nach der Beendigung. Am dritten Jahrestag der Beendigung ist offen, ob die Dauer noch läuft.

## Befunde

* **Wem das Gelöbnis abzulegen ist (`gelobtVor`):** Präsident und Vizepräsident vor dem Bundespräsidenten, Mitglieder und Ersatzmitglieder vor dem Präsidenten (§ 8 Abs 2). Die religiöse
  Beteuerung ist zulässig, nicht vorgeschrieben (`religioeseBeteuerungZulaessig`).
* **Die Geheimhaltung dauert über das Amt hinaus (§ 8a Abs 2):** Der Text unterscheidet nicht nach dem Amtsstatus; das Modell hat deshalb keinen Parameter dafür (`geheimhaltungspflicht`). Die Pflicht
  besteht nur, soweit sie erforderlich **und** verhältnismäßig ist (beides Wertungen; ein „nein“ entscheidet).
* **Die Aussage hat zwei Wege (`verhalten`):** Erkennt man schon aus der Ladung, dass Geheimes berührt sein könnte, ist dem Präsidenten zu melden; zeigt sich das erst bei der Vernehmung,
  ist die Beantwortung weiterer Fragen zu verweigern; sonst gibt es keine besondere Pflicht.
* **Die Entbindung (`entbindung`):** Überwiegt das Geheimhaltungsinteresse, bleibt die Pflicht; überwiegt das Aussageinteresse, wird entbunden, auf Wunsch unter Ausschluss der
  Öffentlichkeit; offen bleibt offen. Der Gerichtshof entscheidet immer in nichtöffentlicher Sitzung (`entscheidungsSitzung`).
* **Der Urlaub (`urlaubErteiltVon`):** Der Bundespräsident erteilt dem Präsidenten und Vizepräsidenten, der Präsident den Mitgliedern und Ersatzmitgliedern.
* **Die Meldefrist hat dieselbe Randfrage wie die Ausschreibung (`meldungRechtzeitig`):** Fällt das Fristende auf einen Samstag, gehen die Lesarten auseinander
  (`meldung_lesarten`).
* **Dreijahresdauer (`veroeffentlichungAufrechtzuerhalten`):** vor und bis drei Jahre nach der Beendigung ja (vor der Beendigung nach Abs 2), am Jahrestag offen, danach nein.

**Annahmen:**

* Das Gelöbnis zählt als rechtzeitig, wenn es an einem früheren Tag als dem Amtsantritt abgelegt wurde.
* Ein Überwiegen des Aussageinteresses führt zur Entbindung.

## Mutationstest

`tools/mutiere.py`: 50 Mutanten, 44 gültig, 42 getötet, 2 überlebt, 6 ungültig. Beide Überlebenden vertauschen die Argumente von `Wertung.und` in `geheimhaltungspflicht` und `zuVeroeffentlichen` (gleichwertig).

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 8a, 9, 11 VfGG (Gelöbnis, Urlaub, Verschwiegenheit, Entbindung, Meldepflicht, Veröffentlichung) | `gelobtVorAntritt_grenzen`, `urlaub_wie_geloebnis`, `meldung_lesarten`, `dauer_grenzen`

namespace AustrianLawLean.VfGG.Amtspflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.VfGG.Zusammensetzung (rechtzeitigNachMonaten)

/-! ## Gelöbnis (§ 8) und Urlaub (§ 9) -/

/-- Wer ein Amt im Gerichtshof innehat. -/
inductive Amtsinhaber where
  /-- Der Präsident. -/
  | praesident
  /-- Der Vizepräsident. -/
  | vizepraesident
  /-- Ein Mitglied. -/
  | mitglied
  /-- Ein Ersatzmitglied. -/
  | ersatzmitglied
  deriving DecidableEq, Repr

/-- Die Stelle, die ein Gelöbnis entgegennimmt oder Urlaub erteilt. -/
inductive Stelle where
  /-- Der Bundespräsident. -/
  | bundespraesident
  /-- Der Präsident des Verfassungsgerichtshofes. -/
  | praesident
  deriving DecidableEq, Repr

/-- **§ 8 Abs 2:** Der Präsident und der Vizepräsident legen das Gelöbnis in die Hand des Bundespräsidenten, die Mitglieder und Ersatzmitglieder in die Hand des Präsidenten ab.
@key p8/abs2 -/
def gelobtVor : Amtsinhaber → Stelle
  | .praesident => .bundespraesident
  | .vizepraesident => .bundespraesident
  | .mitglied => .praesident
  | .ersatzmitglied => .praesident

/-- **§ 8 Abs 1:** Die Mitglieder geloben vor dem Antritt ihres Amtes die unverbrüchliche Beobachtung der Verfassung und aller anderen Gesetze der Republik sowie die gewissenhafte
Erfüllung ihrer Pflichten: Das Gelöbnis ist vor dem Antritt abgelegt (`ja`), am Tag des Antritts offen, danach `nein`.
@key p8/abs1 -/
def gelobtVorAntritt (gelobung antritt : Datum) : Wertung :=
  if Datum.lt gelobung antritt then .ja
  else if gelobung = antritt then .offen
  else .nein

/-- **§ 8 Abs 3:** Die Beifügung einer religiösen Beteuerung zu den Gelöbnissen ist zulässig.
@key p8/abs3 -/
def religioeseBeteuerungZulaessig : Bool := true

/-- **§ 9:** Der Urlaub wird dem Präsidenten und Vizepräsidenten vom Bundespräsidenten, den Mitgliedern und Ersatzmitgliedern vom Präsidenten erteilt.
@key p9/t1/satz1
@key p9/t1/satz2 -/
def urlaubErteiltVon : Amtsinhaber → Stelle
  | .praesident => .bundespraesident
  | .vizepraesident => .bundespraesident
  | .mitglied => .praesident
  | .ersatzmitglied => .praesident

/-! ## Geheimhaltung (§ 8a) -/

/-- **§ 8a Abs 1 und 2:** Die Pflicht zur Geheimhaltung besteht, soweit und solange sie aus den in § 6 Abs 1 IFG genannten Gründen erforderlich und verhältnismäßig ist; sie besteht auch
nach Beendigung der Amtstätigkeit; die Vorschrift unterscheidet nicht nach dem Amtsstatus, ein Parameter dafür wäre wirkungslos.
@key p8a/abs1
@key p8a/abs2 -/
def geheimhaltungspflicht (erforderlich verhaeltnismaessig : Wertung) : Wertung :=
  Wertung.und erforderlich verhaeltnismaessig

/-- Was das Mitglied tun muss, wenn es auszusagen hat. -/
inductive Aussageschritt where
  /-- Es meldet dem Präsidenten, dass die Aussage der Geheimhaltung unterliegen könnte. -/
  | meldenAnPraesident
  /-- Es verweigert die Beantwortung weiterer Fragen. -/
  | weitereFragenVerweigern
  /-- Aus § 8a folgt keine besondere Pflicht. -/
  | keineBesonderePflicht
  deriving DecidableEq, Repr

/-- **§ 8a Abs 3 Satz 1 und Abs 4 Satz 1:** Lässt sich aus der Ladung erkennen, dass der Gegenstand der Aussage der Geheimhaltung unterliegen könnte, meldet das Mitglied dies dem Präsidenten;
lässt es sich aus der Ladung nicht erkennen und stellt es sich erst bei der Vernehmung heraus, verweigert es die Beantwortung weiterer Fragen.
@key p8a/abs3/satz1
@key p8a/abs4/satz1 -/
def verhalten (ladungLaesstGeheimhaltungErkennen erstBeiVernehmungErkennbar : Bool) : Aussageschritt :=
  if ladungLaesstGeheimhaltungErkennen then .meldenAnPraesident
  else if erstBeiVernehmungErkennbar then .weitereFragenVerweigern
  else .keineBesonderePflicht

/-- **§ 8a Abs 4 Satz 2:** Bei fortdauerndem Interesse an der Aussage hat das Gericht oder die Verwaltungsbehörde die Entbindung beim Präsidenten zu beantragen: nötig, wenn das Mitglied
weitere Fragen verweigert und das Interesse fortdauert.
@key p8a/abs4/satz2 -/
def entbindungsantragNoetig (weitereFragenVerweigert fortdauerndesInteresse : Bool) : Bool :=
  weitereFragenVerweigert && fortdauerndesInteresse

/-- Die Art der Sitzung. -/
inductive Sitzung where
  /-- Nichtöffentliche Sitzung. -/
  | nichtoeffentlich
  /-- Öffentliche Sitzung. -/
  | oeffentlich
  deriving DecidableEq, Repr

/-- **§ 8a Abs 3 Satz 2 und Abs 4 Satz 3:** Der Gerichtshof entscheidet über die Entbindung in nichtöffentlicher Sitzung.
@key p8a/abs3/satz2
@key p8a/abs4/satz3 -/
def entscheidungsSitzung : Sitzung := .nichtoeffentlich

/-- Ergebnis über die Entbindung von der Geheimhaltung. -/
inductive Entbindung where
  /-- Keine Entbindung (das Geheimhaltungsinteresse überwiegt). -/
  | nichtEntbunden
  /-- Entbunden. -/
  | entbunden
  /-- Entbunden unter der Voraussetzung, dass die Öffentlichkeit vom Teil der Aussage ausgeschlossen wird. -/
  | entbundenUnterAusschlussDerOeffentlichkeit
  /-- Die Abwägung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 8a Abs 3 Satz 3 und 4:** Der Gerichtshof wägt das Interesse an der Geheimhaltung gegen das Interesse an der Aussage ab (Wertung: überwiegt das Geheimhaltungsinteresse?). Überwiegt das
Aussageinteresse, entbindet er (Annahme), und kann dies unter der Voraussetzung des Ausschlusses der Öffentlichkeit tun.
@key p8a/abs3/satz3
@key p8a/abs3/satz4 -/
def entbindung (geheimhaltungUeberwiegt : Wertung) (unterAusschlussDerOeffentlichkeit : Bool) : Entbindung :=
  match geheimhaltungUeberwiegt with
  | .ja => .nichtEntbunden
  | .offen => .offen
  | .nein => if unterAusschlussDerOeffentlichkeit then .entbundenUnterAusschlussDerOeffentlichkeit else .entbunden

/-! ## Meldung von Tätigkeiten (§ 11) -/

/-- Die Rechtsformen des § 11 Abs 1 Z 2. -/
inductive Rechtsform where
  /-- Aktiengesellschaft. -/
  | aktiengesellschaft
  /-- Gesellschaft mit beschränkter Haftung. -/
  | gmbh
  /-- Genossenschaft. -/
  | genossenschaft
  /-- Stiftung. -/
  | stiftung
  /-- Sparkasse. -/
  | sparkasse
  /-- Eine andere Rechtsform (nicht genannt). -/
  | andere
  deriving DecidableEq, Repr

/-- Eine Tätigkeit, die zu melden sein kann. -/
inductive Taetigkeit where
  /-- Die Ausübung eines Berufes (Z 1). -/
  | beruf
  /-- Eine leitende Stellung in einem Rechtsträger (Z 2). -/
  | leitendeStellung (r : Rechtsform)
  /-- Eine sonstige Tätigkeit (nicht in Z 1 oder 2 genannt). -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 11 Abs 1 Z 1 und 2:** Zu melden sind die Ausübung eines Berufes und jede leitende Stellung in einer Aktiengesellschaft, GmbH, Genossenschaft, Stiftung oder Sparkasse. Für leitende
Stellungen in anderen Rechtsformen und sonstige Tätigkeiten sagt der Text nichts (`offen`).
@key p11/abs1/z1
@key p11/abs1/z2 -/
def meldepflichtig : Taetigkeit → Wertung
  | .beruf => .ja
  | .leitendeStellung .andere => .offen
  | .leitendeStellung _ => .ja
  | .sonstige => .offen

/-- **§ 11 Abs 1 Satz 1 und der zweite Satz des Absatzes:** Die Meldung ist innerhalb eines Monats nach der Bestellung zu erstatten, die Aufnahme oder Beendigung einer Tätigkeit nach der
Bestellung ebenfalls innerhalb eines Monats: Der Monat ist nach zwei Lesarten gerechnet (`rechtzeitigNachMonaten`).
@key p11/abs1/satz1 -/
def meldungRechtzeitig (k : Fristkalender) (anlass meldung : Datum) : Wertung := rechtzeitigNachMonaten k anlass 1 meldung

/-- **§ 11 Abs 2:** Der Präsident hat die gemeldeten Tätigkeiten bei den veröffentlichten Lebensläufen zu veröffentlichen: ja für gemeldete meldepflichtige Tätigkeiten; ist die Meldepflicht offen,
bleibt es offen; eine nicht erfolgte Meldung führt zu `nein`.
@key p11/abs2 -/
def zuVeroeffentlichen (t : Taetigkeit) (gemeldet : Bool) : Wertung :=
  Wertung.und (meldepflichtig t) (Wertung.ofBool gemeldet)

/-- **§ 11 Abs 3:** Die Veröffentlichungen sind für die Dauer von drei Jahren nach Beendigung der Tätigkeit aufrechtzuerhalten. Vor der Beendigung gilt Abs 2 (die Veröffentlichung besteht), deshalb `ja`; am dritten Jahrestag der Beendigung `offen`, danach `nein`.
@key p11/abs3 -/
def veroeffentlichungAufrechtzuerhalten (beendigung heute : Datum) : Wertung :=
  if Datum.lt heute (beendigung.plusJahre 3) then .ja
  else if heute = beendigung.plusJahre 3 then .offen
  else .nein

/-! ## Sätze und Beispiele -/

/-- Gelöbnis: Wer wem. -/
theorem gelobtVor_beispiele :
    gelobtVor .praesident = .bundespraesident ∧ gelobtVor .vizepraesident = .bundespraesident ∧ gelobtVor .mitglied = .praesident ∧
    gelobtVor .ersatzmitglied = .praesident := by decide

/-- Gelöbnis vor dem Antritt: einen Tag vorher ja, am Tag selbst offen, nachher nein. -/
theorem gelobtVorAntritt_grenzen :
    gelobtVorAntritt ⟨2027, 1, 9⟩ ⟨2027, 1, 10⟩ = .ja ∧ gelobtVorAntritt ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ = .offen ∧
    gelobtVorAntritt ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ = .nein ∧ gelobtVorAntritt ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = .ja := by decide

/-- Die religiöse Beteuerung ist zulässig. -/
theorem beteuerung_zulaessig : religioeseBeteuerungZulaessig = true := rfl

/-- Urlaub: Der Bundespräsident für Präsident und Vizepräsident, der Präsident für die anderen. -/
theorem urlaub_beispiele :
    urlaubErteiltVon .praesident = .bundespraesident ∧ urlaubErteiltVon .vizepraesident = .bundespraesident ∧
    urlaubErteiltVon .mitglied = .praesident ∧ urlaubErteiltVon .ersatzmitglied = .praesident := by decide

/-- Wer den Urlaub erteilt, nimmt auch das Gelöbnis ab (dieselbe Stelle je Amtsinhaber). -/
theorem urlaub_wie_geloebnis (a : Amtsinhaber) : urlaubErteiltVon a = gelobtVor a := by cases a <;> rfl

/-- Die Geheimhaltung verlangt beide Voraussetzungen; ein „nein“ entscheidet vor einem offenen anderen. -/
theorem geheimhaltung_beispiele :
    geheimhaltungspflicht .ja .ja = .ja ∧ geheimhaltungspflicht .ja .nein = .nein ∧ geheimhaltungspflicht .nein .ja = .nein ∧
    geheimhaltungspflicht .offen .nein = .nein ∧ geheimhaltungspflicht .offen .ja = .offen ∧
    geheimhaltungspflicht .ja .ja = .ja := by decide

/-- Aussage: alle drei Ausgänge; die Ladung geht vor der Vernehmung. -/
theorem verhalten_beispiele :
    verhalten true false = .meldenAnPraesident ∧ verhalten true true = .meldenAnPraesident ∧ verhalten false true = .weitereFragenVerweigern ∧
    verhalten false false = .keineBesonderePflicht := by decide

/-- Entbindungsantrag der Behörde: nur bei Verweigerung und fortdauerndem Interesse. -/
theorem antrag_beispiele :
    entbindungsantragNoetig true true = true ∧ entbindungsantragNoetig true false = false ∧ entbindungsantragNoetig false true = false ∧
    entbindungsantragNoetig false false = false := by decide

/-- Die Entscheidung über die Entbindung ist nichtöffentlich. -/
theorem entscheidung_nichtoeffentlich : entscheidungsSitzung = .nichtoeffentlich ∧ entscheidungsSitzung ≠ .oeffentlich := by decide

/-- Entbindung: alle Ausgänge. -/
theorem entbindung_beispiele :
    entbindung .ja false = .nichtEntbunden ∧ entbindung .ja true = .nichtEntbunden ∧ entbindung .nein false = .entbunden ∧
    entbindung .nein true = .entbundenUnterAusschlussDerOeffentlichkeit ∧ entbindung .offen false = .offen ∧ entbindung .offen true = .offen := by decide

/-- Meldepflichtige Tätigkeiten: alle Rechtsformen und die Randfälle. -/
theorem meldepflicht_beispiele :
    meldepflichtig .beruf = .ja ∧ meldepflichtig (.leitendeStellung .aktiengesellschaft) = .ja ∧ meldepflichtig (.leitendeStellung .gmbh) = .ja ∧
    meldepflichtig (.leitendeStellung .genossenschaft) = .ja ∧ meldepflichtig (.leitendeStellung .stiftung) = .ja ∧
    meldepflichtig (.leitendeStellung .sparkasse) = .ja ∧ meldepflichtig (.leitendeStellung .andere) = .offen ∧ meldepflichtig .sonstige = .offen := by decide

/-- Meldefrist: Bestellung am 5. 11. 2026, Monatsende am Samstag, 5. 12. 2026: bis Freitag ja, Montag, 7. 12., offen (nur nach Art 5 EuFrÜb rechtzeitig), danach nein. -/
theorem meldung_lesarten :
    let k := Fristende.argKalender .offen
    meldungRechtzeitig k ⟨2026, 11, 5⟩ ⟨2026, 12, 4⟩ = .ja ∧ meldungRechtzeitig k ⟨2026, 11, 5⟩ ⟨2026, 12, 5⟩ = .ja ∧
    meldungRechtzeitig k ⟨2026, 11, 5⟩ ⟨2026, 12, 7⟩ = .offen ∧ meldungRechtzeitig k ⟨2026, 11, 5⟩ ⟨2026, 12, 9⟩ = .nein := by decide

/-- Veröffentlichung: nur gemeldete meldepflichtige Tätigkeiten ja; nicht gemeldet nein; offene Pflicht offen. -/
theorem veroeffentlichung_beispiele :
    zuVeroeffentlichen .beruf true = .ja ∧ zuVeroeffentlichen .beruf false = .nein ∧ zuVeroeffentlichen .sonstige true = .offen ∧
    zuVeroeffentlichen .sonstige false = .nein ∧ zuVeroeffentlichen (.leitendeStellung .gmbh) true = .ja := by decide

/-- Dauer drei Jahre nach Beendigung am 31. 3. 2026: am 30. 3. 2029 ja, am 31. 3. 2029 offen, danach nein; vor der Beendigung ja (Abs 2). -/
theorem dauer_grenzen :
    veroeffentlichungAufrechtzuerhalten ⟨2026, 3, 31⟩ ⟨2026, 3, 30⟩ = .ja ∧ veroeffentlichungAufrechtzuerhalten ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ = .ja ∧
    veroeffentlichungAufrechtzuerhalten ⟨2026, 3, 31⟩ ⟨2029, 3, 30⟩ = .ja ∧ veroeffentlichungAufrechtzuerhalten ⟨2026, 3, 31⟩ ⟨2029, 3, 31⟩ = .offen ∧
    veroeffentlichungAufrechtzuerhalten ⟨2026, 3, 31⟩ ⟨2029, 4, 1⟩ = .nein := by decide

end AustrianLawLean.VfGG.Amtspflichten
