import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Krankenfürsorge und Versicherung bei Sterbebegleitung, Begleitung schwerst erkrankter Kinder und Pflegekarenz (Art. 2 §§ 31 und 32 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 31 (`NOR40254031`), Art. 2 § 32 (`NOR40254032`).

§ 31 AlVG ersetzt für Personen im Dienstverhältnis, die auf Grund des Dienstverhältnisses nicht der Krankenversicherung unterliegen, die Beiträge zur Krankenversicherung durch entsprechende Beitragsleistungen an den Träger der Krankenfürsorge (oder der betrieblichen Gesundheitseinrichtung). § 32 AlVG versichert Arbeitslose, die sich vom Bezug von Arbeitslosengeld oder Notstandshilfe abmelden, um einen nahen Angehörigen zu begleiten oder zu pflegen, für höchstens sechs, neun, drei Monate oder vier Wochen in der Kranken- und Pensionsversicherung; Beitragsgrundlagen und Beitragssätze stehen im Text. Zuständigkeit, Kostentragung (Bund) und Durchführungsvereinbarungen sowie die Glaubhaftmachung des Abmeldegrundes bleiben außen. Das Modul steht neben der Weiterversicherung nach den §§ 29 und 30 AlVG (AlVG-Paket 1, in diesem Modul weder importiert noch verlinkt; hier nur im Text genannt).

Zitate:
* **Art. 2 § 31 AlVG:**
  * § 31 Abs 1 Satz 1: „Abweichend von § 29 treten für Personen, die in einem privatrechtlichen oder öffentlich-rechtlichen Dienstverhältnis stehen und auf Grund des Dienstverhältnisses nicht der Krankenversicherung unterliegen, unter der Voraussetzung eines vergleichbaren gesetzlichen Anspruches auf Leistungen der Krankenfürsorge an die Stelle der Beiträge zur Krankenversicherung entsprechende Beitragsleistungen an jene Rechtsträger, die die Leistungen der Krankenfürsorge tragen.“
  * § 31 Abs 1 Satz 2: „Für die Zeit einer Herabsetzung der Normalarbeitszeit oder einer Freistellung gegen Entfall des Arbeitsentgelts im Sinne der §§ 14a bis 14c und 14e AVRAG besteht jedenfalls Anspruch auf Leistungen der Krankenfürsorge.“
  * § 31 Abs 2: „Der Beitragssatz gemäß Abs. 1 entspricht dem Prozentsatz des jeweils gesetzlich vorgesehenen Beitrages zur Deckung des Aufwandes für die Leistungen der Krankenfürsorge oder eines gleichartigen Beitrages.“
  * § 31 Abs 3: „Abs. 1 und 2 gelten entsprechend auch für Ansprüche auf Leistungen einer betrieblichen Gesundheitseinrichtung.“
* **Art. 2 § 32 AlVG:**
  * § 32 Abs 1 Satz 1: „Arbeitslose, die der zuständigen regionalen Geschäftsstelle schriftlich bekannt geben, dass sie sich vom Bezug von Arbeitslosengeld oder Notstandshilfe abmelden, um sich“
  * § 32 Abs 1 Z 1: „der Sterbebegleitung eines nahen Verwandten im Sinne des § 14a Abs. 1 AVRAG,“
  * § 32 Abs 1 Z 2: „der Begleitung eines schwerst erkrankten Kindes im Sinne des § 14b AVRAG,“
  * § 32 Abs 1 Z 3: „der Pflege eines nahen Angehörigen im Sinne des § 14c AVRAG (Pflegekarenz) oder“
  * § 32 Abs 1 Z 4: „der Begleitung von Kindern bei einem Rehabilitationsaufenthalt gemäß § 14e AVRAG“
  * § 32 Abs 1 Schlussteil Satz 1: „zu widmen, sind im Fall der Z 1 für längstens sechs Monate, im Fall der Z 2 für längstens neun Monate, im Fall der Z 3 für längstens drei Monate und im Fall der Z 4 für höchstens vier Wochen kranken- und pensionsversichert, wenn und solange kein Leistungsbezug nach diesem Bundesgesetz erfolgt und keine anderweitige Pflichtversicherung in der Kranken- und Pensionsversicherung vorliegt.“
  * § 32 Abs 1 Schlussteil Satz 2: „Der Beitrag zur Krankenversicherung beträgt 7,55 vH des Richtsatzes gemäß § 293 Abs. 1 lit. a sublit. bb ASVG, der Beitrag zur Pensionsversicherung 22,8 vH des im § 44 Abs. 1 Z 18 ASVG genannten Betrages.“
  * § 32 Abs 1 Schlussteil Satz 3: „In der Krankenversicherung besteht nur Anspruch auf Sachleistungen, in der Pensionsversicherung werden Beitragszeiten der Pflichtversicherung erworben.“
  * § 32 Abs 2 Satz 1: „Die Arbeitslosen haben der zuständigen regionalen Geschäftsstelle den Grund für die Abmeldung gemäß Abs. 1 glaubhaft zu machen; auf Verlangen der regionalen Geschäftsstelle ist eine entsprechende Bescheinigung vorzulegen.“
  * § 32 Abs 2 Satz 2: „Das Arbeitsmarktservice hat eine Bestätigung über den Abmeldegrund und bei Abmeldungen ab 1. Juli 2014 auch über die Höhe der zuletzt bezogenen Leistung aus der Arbeitslosenversicherung auszustellen.“
  * § 32 Abs 2 Satz 3: „Erfolgt die Abmeldung mit Beginn des Leistungsanspruches, so ist die Höhe der Leistung, die gebührt hätte, zu bestätigen.“
  * § 32 Abs 2 Satz 4: „Personen, die einen Anspruch auf Kranken- und Pensionsversicherung gemäß § 34 haben, sind wie Bezieher von Arbeitslosengeld oder Notstandshilfe zu behandeln.“
  * § 32 Abs 3: „Zuständig für die Durchführung der Versicherung ist entsprechend der Meldung des Arbeitsmarktservice der auf Grund des Leistungsbezuges zuständige Kranken- bzw. Pensionsversicherungsträger.“
  * § 32 Abs 4: „Die Beiträge zur Kranken- und Pensionsversicherung gemäß Abs. 1 sind vom Bund zu tragen und jährlich im Nachhinein abzurechnen.“
  * § 32 Abs 5: „Das Arbeitsmarktservice, der Dachverband und die anderen betroffenen Rechtsträger sind berechtigt, geeignete Vereinbarungen zur Durchführung dieser Bestimmungen zu treffen.“
  * § 32 Abs 6: „Abweichend von Abs. 1 beträgt der Beitrag zur Krankenversicherung ab dem Jahr 2008 7,65 vH des Richtsatzes gemäß § 293 Abs. 1 lit. a sublit. bb ASVG.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §31“ und „AlVG §32“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): je 1 Treffer. Nicht abgefragt: VwGH und VfGH.
* **RS0111115** (`ECLI:AT:OGH0002:1998:RS0111115`, 7Ob251/98g; 3Ob12/00m; 2000-07-12), zu § 31: »Damit für die Inanspruchnahme des Karenzurlaubsgeldes zwischen dem 18. Lebensmonat und dem vollendeten zweiten Lebensjahr des Kindes ein besonders berücksichtigungswürdiger Grund für eine Herabsetzung oder gar Enthebung von der Unterhaltsverpflichtung gegenüber nicht im Haushalt des unterhaltspflichtigen Vaters lebenden Kindern erblickt werden kann, muß die Einkommensrelation der Elternteile, die sich den Karenzurlaub aufteilen, für diese Aufteilung sprechen, weiters darf weder eine Betreuungsperson noch eine Betreuungseinrichtung für das Kind zur Verfügung stehen, das Kind muß uneingeschränkt auf die Betreuung durch einen Elternteil angewiesen sein und dieser muß damit derart ausgelastet sein, daß ihm eine anderwärtige Berufstätigkeit nicht zumutbar wäre.« Der Rechtssatz handelt vom Karenzurlaubsgeld und vom Unterhalt; die geltende Fassung des § 31 handelt von der Krankenfürsorge. Er betrifft nach seinem Wortlaut eine frühere Fassung dieser Nummer und wird nicht auf die geltende übertragen (gelesen, nicht modelliert).
* **RS0050745** (`ECLI:AT:OGH0002:1963:RS0050745`, 2Ob330/62; 1963-01-10), zu § 32 (im RIS als „ALVG §32“ geführt): »§ 332 ASVG findet auch auf Ansprüche nach den anderen Sozialversicherungsgesetzen (ALVG) Anwendung. Es ist unerheblich, daß die in Betracht kommenden Leistungen des Sozialversicherungsträgers lediglich auf Grund einer auf einen Zweig der Sozialversicherung beschränkten Teilversicherung zustehen.« Der Rechtssatz stammt aus 1963 und nennt den Gegenstand der damaligen Nummer nicht; zur geltenden Versicherung bei Pflegekarenz sagt er nichts (gelesen, nicht modelliert).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 31 Abs 1 Satz 2 nennt die §§ 14a bis 14c und 14e AVRAG, nicht § 14d; ob die Auslassung Absicht ist, sagt der Text nicht. Das Modell behandelt § 14d als nicht genannt: der Anspruch folgt dann nicht aus Satz 2, sondern bleibt eine Frage des vergleichbaren Anspruchs nach Satz 1 (`KrankenfuersorgePflegekarenz.satz2_par14d_bleibt_offen`).
* § 31 Abs 1 Satz 1 verlangt „eines vergleichbaren gesetzlichen Anspruches“ auf Krankenfürsorge, Satz 2 sagt für die genannten Zeiten, dass „jedenfalls Anspruch“ besteht. Das Modell liest Satz 2 als Erfüllung der Voraussetzung des Satzes 1.
* § 32 Abs 1 Schlussteil: Beginnt die Versicherung an einem Tag, den es im Zielmonat nicht gibt (30. 11. plus drei Monate), endet die Dauer nach dem Modell am letzten Tag des Zielmonats (28. 2.), nicht am Vortag des geklemmten Tages (27. 2.); die Gegenlesart verkürzt die Höchstdauer um einen Tag (`KrankenfuersorgePflegekarenz.hoechstdauer_beispiele`).
* § 32 Abs 1 Schlussteil Satz 1: „keine anderweitige Pflichtversicherung in der Kranken- und Pensionsversicherung“ kann beide Zweige zusammen oder jeden für sich meinen. Das Modell nimmt die anderweitige Pflichtversicherung je Zweig als Eingabe: liegt sie in keinem vor, besteht die Versicherung, liegt sie in beiden vor, nicht; liegt sie nur in einem vor, ist das Ergebnis `offen` (`KrankenfuersorgePflegekarenz.versichert_beispiele`).
* § 32 Abs 1: Der Text nennt keinen Beginn der Versicherung. Das Modell lässt sie an dem Tag beginnen, den die Eingabe nennt (angenommen: der Tag der Abmeldung), und zählt die Höchstdauer ab diesem Tag einschließlich (`KrankenfuersorgePflegekarenz.hoechstdauer_beispiele`).
* § 32 Abs 2 Satz 2 und 3: Satz 3 steht ohne den Stichtag des Satzes 2 (1. Juli 2014); das Modell wendet ihn unabhängig vom Stichtag an (`KrankenfuersorgePflegekarenz.bestaetigung_beispiele`).
* § 32 Abs 2 Satz 4 gleicht Personen mit Anspruch nach § 34 den Beziehern von Arbeitslosengeld oder Notstandshilfe an. Das Modell zählt sie bei der Bedingung „kein Leistungsbezug“ des Abs 1 als Bezieher; der Text sagt nicht ausdrücklich, dass die Gleichstellung diese Bedingung meint. § 34 AlVG gehört nicht zu den im RIS einzeln geführten Dokumenten dieses Pakets.
* § 32 Abs 6 setzt den Beitragssatz der Krankenversicherung ab dem Jahr 2008 auf 7,65 vH; das Modell nimmt das Jahr als Eingabe und rechnet vor 2008 mit 7,55 vH aus Abs 1 (`KrankenfuersorgePflegekarenz.kvSatz_grenzfaelle`).
* § 32 Abs 1 Schlussteil: Eine Rundung der Beiträge auf Cent nennt der Text nicht; das Modell rechnet in Zehntausendstel Cent und rundet nicht (`KrankenfuersorgePflegekarenz.kvBeitrag_beispiel`).

## Befunde

* **Beitragsleistung statt Krankenversicherungsbeitrag, mit feststehenden Ausschlüssen vor offener Wertung (`KrankenfuersorgePflegekarenz.beitragsweg_beispiele`, `KrankenfuersorgePflegekarenz.feststehend_schlaegt_offen`).**
* **Satz 2 deckt § 14a bis § 14c und § 14e AVRAG, nicht § 14d (`KrankenfuersorgePflegekarenz.satz2_par14a_jedenfalls`, `KrankenfuersorgePflegekarenz.satz2_par14d_bleibt_offen`).**
* **Höchstdauern von sechs, neun, drei Monaten und vier Wochen ohne Verschiebung bei freien Tagen (`KrankenfuersorgePflegekarenz.hoechstdauer_beispiele`).**
* **Ausschlussgründe der Versicherung nach § 32 Abs 1 und ihre Reihenfolge (`KrankenfuersorgePflegekarenz.versichert_beispiele`, `KrankenfuersorgePflegekarenz.gleichgestellt_wie_bezieher`).**
* **Beitragssätze 7,55 vH bis 2007 und 7,65 vH ab 2008, Pensionsversicherung 22,8 vH (`KrankenfuersorgePflegekarenz.kvSatz_grenzfaelle`, `KrankenfuersorgePflegekarenz.kvBeitrag_beispiel`).**

**Annahmen:** (1) Fristen im Sinn dieses Moduls sind Höchstdauern der Versicherung, keine Fristen für Parteihandlungen: § 33 Abs 2 AVG (Verschiebung eines Fristendes auf einen freien Tag) wird nicht angewendet, weil kein Handlungstermin endet, sondern ein Versicherungsschutz. (2) Ob die Voraussetzungen der §§ 14a bis 14e AVRAG vorliegen, ist feststehende Eingabe oder Wertung (`zweckErfuellt`). (3) Beträge sind Cent; Beiträge stehen in Zehntausendstel Cent, ohne Rundung. (4) Die Höhe von Richtsatz (§ 293 Abs 1 lit a sublit bb ASVG) und Betrag (§ 44 Abs 1 Z 18 ASVG) ist Eingabe.

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen), nach der Überarbeitung aus der Prüfung: 84 Mutanten, 71 gültig, 70 getötet, 1 überlebt, 13 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: `abs3_gleiche_voraussetzungen` (eine Eigenschaft für alle Eingaben; die Beispielsätze töten die Mutanten von `beitragsweg` vorher) und `beitragssatz_kf_beispiel`; Definitionen ohne gültigen Mutanten: `beitragssatzKrankenfuersorge` (reicht den Satz nur weiter); von Hand mutiert (bei „nein“ je nach Leistungsart verschiedenes Ergebnis; Satz plus 1): beide getötet. Definitionen ohne Killer: keine. Überlebender: `versichertAm`, Argumente von `giltAlsBezieher` vertauscht: gleichwertig, weil `giltAlsBezieher` das Oder zweier Bool-Werte ist und damit in den Argumenten symmetrisch.

## Nicht modelliert

* @nicht-modelliert art2p32/abs2/satz1: Glaubhaftmachung des Abmeldegrundes und Vorlage einer Bescheinigung auf Verlangen: Mitwirkungspflicht ohne eigene Rechtsfolge im Text.
* @nicht-modelliert art2p32/abs3: Zuständiger Versicherungsträger entsprechend der Meldung des Arbeitsmarktservice: Verwaltungszuständigkeit ohne Rechenfolge.
* @nicht-modelliert art2p32/abs4: Der Bund trägt die Beiträge, jährliche Abrechnung im Nachhinein: Kostentragung ohne Rechenregel.
* @nicht-modelliert art2p32/abs5: Ermächtigung zu Vereinbarungen zur Durchführung: keine Rechtsregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 32 AlVG | `feststehend_schlaegt_offen`, `abs3_gleiche_voraussetzungen`, `hoechstdauer_beispiele`

namespace AustrianLawLean.AlVG.KrankenfuersorgePflegekarenz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 31: Beitragsleistungen an den Träger der Krankenfürsorge -/

/-- Die Maßnahmen der §§ 14a bis 14e AVRAG (Herabsetzung der Normalarbeitszeit oder Freistellung gegen Entfall des Arbeitsentgelts). Der Text des
    § 31 Abs 1 Satz 2 nennt § 14a, § 14b, § 14c und § 14e, nicht § 14d. -/
inductive AvragMassnahme where
  | par14a
  | par14b
  | par14c
  | par14d
  | par14e
  deriving DecidableEq, Repr

/-- Ob § 31 Abs 1 Satz 2 die Maßnahme nennt („im Sinne der §§ 14a bis 14c und 14e AVRAG“). -/
def genanntInSatz2 : AvragMassnahme → Bool
  | .par14d => false
  | _ => true

/-- Die Leistungsart, an die sich der Anspruch richtet: Krankenfürsorge (Abs 1) oder betriebliche Gesundheitseinrichtung (Abs 3). -/
inductive Leistungsart where
  | krankenfuersorge
  | betrieblicheGesundheitseinrichtung
  deriving DecidableEq, Repr

/-- Die Lage einer Person nach Abs 1. -/
structure Dienstverhaeltnis where
  /-- Die Person steht in einem privatrechtlichen oder öffentlich-rechtlichen Dienstverhältnis. -/
  imDienstverhaeltnis : Bool
  /-- Sie unterliegt auf Grund des Dienstverhältnisses der Krankenversicherung. -/
  krankenversichertAufGrundDienstverhaeltnis : Bool
  /-- Es besteht ein vergleichbarer gesetzlicher Anspruch auf Leistungen der Krankenfürsorge (bzw. nach Abs 3 der betrieblichen Gesundheitseinrichtung). -/
  vergleichbarerAnspruch : Wertung
  /-- Eine Herabsetzung oder Freistellung nach dem AVRAG, falls eine besteht. -/
  massnahme : Option AvragMassnahme
  deriving Repr

/-- Abs 1 Satz 2: Für die Zeit einer genannten Maßnahme besteht „jedenfalls“ Anspruch auf Leistungen der Krankenfürsorge; sonst bleibt es bei der
    Eingabe.
    @key art2p31/abs1/satz2 -/
def anspruchKrankenfuersorge (massnahme : Option AvragMassnahme) (sonst : Wertung) : Wertung :=
  match massnahme with
  | some m => if genanntInSatz2 m then .ja else sonst
  | none => sonst

/-- Der Weg der Beitragsleistung. -/
inductive Beitragsweg where
  /-- Statt der Beiträge zur Krankenversicherung treten entsprechende Beitragsleistungen an den Rechtsträger der Leistungsart. -/
  | beitragsleistungAnRechtstraeger (art : Leistungsart)
  /-- Die feststehenden Voraussetzungen des Abs 1 fehlen: § 31 ändert nichts. -/
  | keinFall
  /-- Offen, weil der vergleichbare Anspruch offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1 mit Abs 3: Wer im Dienstverhältnis steht, auf Grund des Dienstverhältnisses nicht der Krankenversicherung unterliegt und einen
    vergleichbaren Anspruch auf Leistungen der Krankenfürsorge (bzw. der betrieblichen Gesundheitseinrichtung) hat, zahlt statt der Beiträge zur
    Krankenversicherung entsprechende Beitragsleistungen an den Rechtsträger. Feststehende Ausschlüsse gehen der offenen Wertung vor.
    @key art2p31/abs1/satz1, art2p31/abs3 -/
def beitragsweg (art : Leistungsart) (d : Dienstverhaeltnis) : Beitragsweg :=
  if d.imDienstverhaeltnis = false || d.krankenversichertAufGrundDienstverhaeltnis = true then .keinFall
  else
    match anspruchKrankenfuersorge d.massnahme d.vergleichbarerAnspruch with
    | .ja => .beitragsleistungAnRechtstraeger art
    | .nein => .keinFall
    | .offen => .offen

/-- Abs 2: Der Beitragssatz entspricht dem Prozentsatz des jeweils gesetzlich vorgesehenen Beitrags zur Deckung des Aufwands für die Leistungen der
    Krankenfürsorge oder eines gleichartigen Beitrags (Basispunkte, Eingabe; die Zahl steht nicht in diesem Text).
    @key art2p31/abs2 -/
def beitragssatzKrankenfuersorge (gesetzlicherSatz : Nat) : Nat := gesetzlicherSatz

theorem beitragssatz_kf_beispiel : beitragssatzKrankenfuersorge 300 = 300 ∧ beitragssatzKrankenfuersorge 0 = 0 := ⟨rfl, rfl⟩

/-- Beispiel: Beamtin ohne Krankenversicherung durch das Dienstverhältnis, mit vergleichbarem Anspruch. -/
def beispielDienstverhaeltnis (v : Wertung) (m : Option AvragMassnahme) : Dienstverhaeltnis :=
  { imDienstverhaeltnis := true, krankenversichertAufGrundDienstverhaeltnis := false, vergleichbarerAnspruch := v, massnahme := m }

theorem beitragsweg_beispiele :
    beitragsweg .krankenfuersorge (beispielDienstverhaeltnis .ja none) = .beitragsleistungAnRechtstraeger .krankenfuersorge ∧
    beitragsweg .betrieblicheGesundheitseinrichtung (beispielDienstverhaeltnis .ja none) =
      .beitragsleistungAnRechtstraeger .betrieblicheGesundheitseinrichtung ∧
    beitragsweg .krankenfuersorge (beispielDienstverhaeltnis .nein none) = .keinFall ∧
    beitragsweg .krankenfuersorge (beispielDienstverhaeltnis .offen none) = .offen ∧
    beitragsweg .krankenfuersorge
      { beispielDienstverhaeltnis .ja none with krankenversichertAufGrundDienstverhaeltnis := true } = .keinFall ∧
    beitragsweg .krankenfuersorge { beispielDienstverhaeltnis .ja none with imDienstverhaeltnis := false } = .keinFall := by
  decide

/-- Feststehend schlägt offen: Fehlt eine feststehende Voraussetzung, ist das Ergebnis `keinFall`, auch wenn der vergleichbare Anspruch offen ist. -/
theorem feststehend_schlaegt_offen (art : Leistungsart) :
    beitragsweg art { beispielDienstverhaeltnis .offen none with imDienstverhaeltnis := false } = .keinFall ∧
    beitragsweg art { beispielDienstverhaeltnis .offen none with krankenversichertAufGrundDienstverhaeltnis := true } = .keinFall := by
  cases art <;> decide

/-- Abs 3: Die Leistungsart ändert nur den Empfänger der Beitragsleistung, nicht die Voraussetzungen. -/
theorem abs3_gleiche_voraussetzungen (d : Dienstverhaeltnis) :
    (beitragsweg .krankenfuersorge d = .keinFall ↔ beitragsweg .betrieblicheGesundheitseinrichtung d = .keinFall) ∧
    (beitragsweg .krankenfuersorge d = .offen ↔ beitragsweg .betrieblicheGesundheitseinrichtung d = .offen) := by
  unfold beitragsweg
  cases h1 : d.imDienstverhaeltnis <;> cases h2 : d.krankenversichertAufGrundDienstverhaeltnis <;>
    cases h3 : anspruchKrankenfuersorge d.massnahme d.vergleichbarerAnspruch <;> simp

/-- Satz 2 deckt § 14a: ohne Satz 2 wäre der Anspruch hier verneint, mit Satz 2 besteht er. -/
theorem satz2_par14a_jedenfalls :
    beitragsweg .krankenfuersorge (beispielDienstverhaeltnis .nein (some .par14a)) = .beitragsleistungAnRechtstraeger .krankenfuersorge ∧
    beitragsweg .krankenfuersorge (beispielDienstverhaeltnis .nein (some .par14e)) = .beitragsleistungAnRechtstraeger .krankenfuersorge ∧
    beitragsweg .krankenfuersorge (beispielDienstverhaeltnis .offen (some .par14c)) = .beitragsleistungAnRechtstraeger .krankenfuersorge := by
  decide

/-- Satz 2 nennt § 14d nicht: Der Anspruch bleibt, was die Eingabe sagt. -/
theorem satz2_par14d_bleibt_offen :
    beitragsweg .krankenfuersorge (beispielDienstverhaeltnis .offen (some .par14d)) = .offen ∧
    beitragsweg .krankenfuersorge (beispielDienstverhaeltnis .nein (some .par14d)) = .keinFall := by
  decide

/-! ## § 32: Kranken- und Pensionsversicherung bei Abmeldung zur Begleitung oder Pflege -/

/-- Die Anlässe des Abs 1 Z 1 bis 4. -/
inductive Anlass where
  /-- Z 1: Sterbebegleitung eines nahen Verwandten (§ 14a AVRAG). -/
  | sterbebegleitung
  /-- Z 2: Begleitung eines schwerst erkrankten Kindes (§ 14b AVRAG). -/
  | schwerErkranktesKind
  /-- Z 3: Pflege eines nahen Angehörigen, Pflegekarenz (§ 14c AVRAG). -/
  | pflegekarenz
  /-- Z 4: Begleitung von Kindern bei einem Rehabilitationsaufenthalt (§ 14e AVRAG). -/
  | rehabilitationsaufenthalt
  deriving DecidableEq, Repr

/-- Eine Höchstdauer in Monaten oder Wochen. -/
inductive Dauer where
  | monate (n : Nat)
  | wochen (n : Nat)
  deriving DecidableEq, Repr

/-- Abs 1 Schlussteil Satz 1: längstens sechs Monate (Z 1), neun Monate (Z 2), drei Monate (Z 3), vier Wochen (Z 4).
    @key art2p32/abs1/satz1, art2p32/abs1/z1, art2p32/abs1/z2, art2p32/abs1/z3, art2p32/abs1/z4, art2p32/abs1/s1/satz1 -/
def hoechstdauer : Anlass → Dauer
  | .sterbebegleitung => .monate 6
  | .schwerErkranktesKind => .monate 9
  | .pflegekarenz => .monate 3
  | .rehabilitationsaufenthalt => .wochen 4

/-- Der letzte Tag, an dem die Höchstdauer ausgeschöpft ist, wenn die Versicherung am Tag `beginn` beginnt und dieser Tag mitzählt. Die Höchstdauer ist
    ein Versicherungsschutz, keine Frist für eine Parteihandlung; ein freier Endtag verschiebt sich daher nicht (kein § 33 Abs 2 AVG). -/
def Dauer.letzterTag (d : Dauer) (beginn : Datum) : Datum :=
  match d with
  | .monate n =>
    let ziel := Datum.plusMonate beginn n
    -- Gibt es den Tag im Zielmonat nicht, endet die Dauer mit dem letzten Tag dieses Monats (§ 32 Abs 2 AVG sinngemäß), sonst am Vortag
    if ziel.tag = beginn.tag then Datum.vortag ziel else ziel
  | .wochen n => Datum.vortag (Datum.plusTage beginn (7 * n))

theorem hoechstdauer_beispiele :
    -- sechs Monate ab 15. 3. 2026 enden am 14. 9. 2026
    (hoechstdauer .sterbebegleitung).letzterTag ⟨2026, 3, 15⟩ = ⟨2026, 9, 14⟩ ∧
    -- neun Monate ab 1. 4. 2026 enden am 31. 12. 2026
    (hoechstdauer .schwerErkranktesKind).letzterTag ⟨2026, 4, 1⟩ = ⟨2026, 12, 31⟩ ∧
    -- drei Monate ab 30. 11. 2026: den 30. 2. 2027 gibt es nicht, die Dauer endet am letzten Tag des Monats, dem 28. 2. 2027
    (hoechstdauer .pflegekarenz).letzterTag ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧
    -- drei Monate ab 31. 5. 2026: 31. 8. 2026 minus ein Tag
    (hoechstdauer .pflegekarenz).letzterTag ⟨2026, 5, 31⟩ = ⟨2026, 8, 30⟩ ∧
    -- sechs Monate ab 31. 8. 2026: den 31. 2. 2027 gibt es nicht, Ende am 28. 2. 2027
    (hoechstdauer .sterbebegleitung).letzterTag ⟨2026, 8, 31⟩ = ⟨2027, 2, 28⟩ ∧
    -- vier Wochen ab Montag 5. 1. 2026 enden am Sonntag 1. 2. 2026; kein freier Tag verschiebt
    (hoechstdauer .rehabilitationsaufenthalt).letzterTag ⟨2026, 1, 5⟩ = ⟨2026, 2, 1⟩ := by
  decide +kernel

/-- Die Lage der Abmeldung nach Abs 1. -/
structure Abmeldung where
  /-- Die Abmeldung vom Bezug von Arbeitslosengeld oder Notstandshilfe wurde der regionalen Geschäftsstelle schriftlich bekannt gegeben. -/
  schriftlichBekanntgegeben : Bool
  /-- Der Anlass (Z 1 bis 4). -/
  anlass : Anlass
  /-- Die Person widmet sich dem Anlass im Sinn der Vorschrift des AVRAG (Sterbebegleitung, Begleitung, Pflege, Begleitung bei Rehabilitation). -/
  zweckErfuellt : Wertung
  /-- Erster Tag der Versicherung (angenommen: der Tag der Abmeldung). -/
  beginn : Datum
  /-- Die Person hat Anspruch auf Kranken- und Pensionsversicherung nach § 34 und gilt nach Abs 2 Satz 4 wie ein Bezieher. -/
  anspruchNachParagraph34 : Bool
  deriving Repr

/-- Abs 2 Satz 4: Wer Anspruch nach § 34 hat, wird wie ein Bezieher von Arbeitslosengeld oder Notstandshilfe behandelt.
    @key art2p32/abs2/satz4 -/
def giltAlsBezieher (bezieht anspruchNach34 : Bool) : Bool := bezieht || anspruchNach34

/-- Die Gründe, aus denen keine Versicherung nach Abs 1 besteht, in der Reihenfolge der Prüfung. -/
inductive Ausschluss where
  | keineSchriftlicheAbmeldung
  | zweckFehlt
  | hoechstdauerAbgelaufen
  | leistungsbezug
  | anderweitigePflichtversicherung
  deriving DecidableEq, Repr

/-- Abs 1 Schlussteil Satz 3: In der Krankenversicherung nur Sachleistungen, in der Pensionsversicherung Beitragszeiten der Pflichtversicherung. -/
structure Umfang where
  kvNurSachleistungen : Bool
  pvBeitragszeitenDerPflichtversicherung : Bool
  deriving DecidableEq, Repr

/-- Der Umfang der Versicherung nach Abs 1.
    @key art2p32/abs1/s1/satz3 -/
def umfang : Umfang := ⟨true, true⟩

/-- Das Ergebnis der Prüfung an einem Tag. -/
inductive Ergebnis where
  | versichert (u : Umfang)
  | nichtVersichert (grund : Ausschluss)
  /-- Offen, weil der Zweck (die Wertung) offen ist oder eine anderweitige Pflichtversicherung nur in einem der beiden Zweige besteht. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 1 (Satz 1 und Schlussteil Satz 1): Kranken- und pensionsversichert ist, wer sich nach schriftlicher Abmeldung dem Anlass widmet, am Tag noch
    innerhalb der Höchstdauer ist, in dieser Zeit keinen Leistungsbezug hat (auch nicht nach Abs 2 Satz 4 gleichgestellt) und nicht anderweitig
    pflichtversichert ist (je Zweig als Eingabe; nur in einem Zweig: `offen`, siehe Spannungen). Feststehende Ausschlüsse gehen der offenen Wertung des Zwecks vor.
    @key art2p32/abs1/satz1 -/
def versichertAm (a : Abmeldung) (tag : Datum) (leistungsbezug anderweitigKv anderweitigPv : Bool) : Ergebnis :=
  if a.schriftlichBekanntgegeben = false then .nichtVersichert .keineSchriftlicheAbmeldung
  else if a.zweckErfuellt = .nein then .nichtVersichert .zweckFehlt
  else if Datum.lt tag a.beginn || Datum.lt ((hoechstdauer a.anlass).letzterTag a.beginn) tag then .nichtVersichert .hoechstdauerAbgelaufen
  else if giltAlsBezieher leistungsbezug a.anspruchNachParagraph34 then .nichtVersichert .leistungsbezug
  else if anderweitigKv && anderweitigPv then .nichtVersichert .anderweitigePflichtversicherung
  else if anderweitigKv != anderweitigPv then .offen
  else if a.zweckErfuellt = .offen then .offen
  else .versichert umfang

/-- Beispiel einer Abmeldung zur Pflegekarenz am 1. 6. 2026. -/
def beispielAbmeldung : Abmeldung :=
  { schriftlichBekanntgegeben := true, anlass := .pflegekarenz, zweckErfuellt := .ja, beginn := ⟨2026, 6, 1⟩, anspruchNachParagraph34 := false }

theorem versichert_beispiele :
    -- am Beginn und am letzten Tag der Höchstdauer (drei Monate: bis 31. 8. 2026) versichert
    versichertAm beispielAbmeldung ⟨2026, 6, 1⟩ false false false = .versichert umfang ∧
    versichertAm beispielAbmeldung ⟨2026, 8, 31⟩ false false false = .versichert umfang ∧
    -- einen Tag davor und einen Tag danach nicht
    versichertAm beispielAbmeldung ⟨2026, 5, 31⟩ false false false = .nichtVersichert .hoechstdauerAbgelaufen ∧
    versichertAm beispielAbmeldung ⟨2026, 9, 1⟩ false false false = .nichtVersichert .hoechstdauerAbgelaufen ∧
    -- Leistungsbezug und anderweitige Pflichtversicherung schließen aus
    versichertAm beispielAbmeldung ⟨2026, 7, 1⟩ true false false = .nichtVersichert .leistungsbezug ∧
    versichertAm beispielAbmeldung ⟨2026, 7, 1⟩ false true true = .nichtVersichert .anderweitigePflichtversicherung ∧
    versichertAm beispielAbmeldung ⟨2026, 7, 1⟩ false true false = .offen ∧ versichertAm beispielAbmeldung ⟨2026, 7, 1⟩ false false true = .offen ∧
    -- ohne schriftliche Abmeldung keine Versicherung
    versichertAm { beispielAbmeldung with schriftlichBekanntgegeben := false } ⟨2026, 7, 1⟩ false false false =
      .nichtVersichert .keineSchriftlicheAbmeldung ∧
    -- Zweck verneint: nicht versichert; Zweck offen: offen; feststehender Ausschluss schlägt offenen Zweck
    versichertAm { beispielAbmeldung with zweckErfuellt := .nein } ⟨2026, 7, 1⟩ false false false = .nichtVersichert .zweckFehlt ∧
    versichertAm { beispielAbmeldung with zweckErfuellt := .offen } ⟨2026, 7, 1⟩ false false false = .offen ∧
    versichertAm { beispielAbmeldung with zweckErfuellt := .offen } ⟨2026, 7, 1⟩ true false false = .nichtVersichert .leistungsbezug := by
  decide +kernel

/-- Abs 2 Satz 4: Anspruch nach § 34 wirkt wie ein Leistungsbezug. -/
theorem gleichgestellt_wie_bezieher :
    versichertAm { beispielAbmeldung with anspruchNachParagraph34 := true } ⟨2026, 7, 1⟩ false false false = .nichtVersichert .leistungsbezug ∧
    giltAlsBezieher false false = false ∧ giltAlsBezieher true false = true ∧ giltAlsBezieher false true = true := by
  decide +kernel

/-- Abs 1 Schlussteil Satz 3: Der Umfang der Versicherung. -/
theorem umfang_sachleistungen_und_beitragszeiten :
    umfang.kvNurSachleistungen = true ∧ umfang.pvBeitragszeitenDerPflichtversicherung = true := ⟨rfl, rfl⟩

/-- Abs 1 Schlussteil Satz 2 mit Abs 6: Der Beitragssatz der Krankenversicherung in Hundertstel Prozent (Basispunkten): 7,55 vH bis 2007, 7,65 vH ab
    dem Jahr 2008.
    @key art2p32/abs1/s1/satz2, art2p32/abs6 -/
def kvSatz (jahr : Nat) : Nat := if 2008 ≤ jahr then 765 else 755

/-- Der Beitrag zur Krankenversicherung in Zehntausendstel Cent (ohne Rundung): Satz vH des Richtsatzes gemäß § 293 Abs 1 lit a sublit bb ASVG
    (Eingabe, in Cent).
    @key art2p32/abs1/s1/satz2 -/
def kvBeitrag (richtsatz jahr : Nat) : Nat := richtsatz * kvSatz jahr

/-- Der Beitrag zur Pensionsversicherung in Zehntausendstel Cent: 22,8 vH des in § 44 Abs 1 Z 18 ASVG genannten Betrags (Eingabe, in Cent).
    @key art2p32/abs1/s1/satz2 -/
def pvBeitrag (betrag : Nat) : Nat := betrag * 2280

theorem kvSatz_grenzfaelle : kvSatz 2007 = 755 ∧ kvSatz 2008 = 765 ∧ kvSatz 2026 = 765 ∧ kvSatz 2000 = 755 := by decide

theorem kvBeitrag_beispiel :
    -- Richtsatz 100 000 Cent: 7,55 vH sind 7 550 Cent, 7,65 vH sind 7 650 Cent (in Zehntausendstel Cent)
    kvBeitrag 100000 2007 = 7550 * 10000 ∧ kvBeitrag 100000 2008 = 7650 * 10000 ∧
    -- Betrag 100 000 Cent: 22,8 vH sind 22 800 Cent
    pvBeitrag 100000 = 22800 * 10000 := by
  decide

/-- Abs 2 Satz 2 und 3: Was das Arbeitsmarktservice zur Höhe der Leistung bestätigt. -/
inductive BestaetigteHoehe where
  /-- Nur der Abmeldegrund. -/
  | nurGrund
  /-- Die Höhe der zuletzt bezogenen Leistung (Satz 2). -/
  | zuletztBezogene (cent : Nat)
  /-- Die Höhe der Leistung, die gebührt hätte (Satz 3). -/
  | gebuehrtHaette (cent : Nat)
  deriving DecidableEq, Repr

/-- Abs 2 Satz 2 und 3: Das Arbeitsmarktservice bestätigt den Abmeldegrund und bei Abmeldungen ab 1. Juli 2014 auch die Höhe der zuletzt bezogenen
    Leistung; erfolgt die Abmeldung mit Beginn des Leistungsanspruchs, die Höhe, die gebührt hätte.
    @key art2p32/abs2/satz2, art2p32/abs2/satz3 -/
def bestaetigteHoehe (abmeldung : Datum) (mitBeginnDesAnspruchs : Bool) (zuletztBezogen gebuehrtHaette : Nat) : BestaetigteHoehe :=
  if mitBeginnDesAnspruchs then .gebuehrtHaette gebuehrtHaette
  else if Datum.le ⟨2014, 7, 1⟩ abmeldung then .zuletztBezogene zuletztBezogen
  else .nurGrund

theorem bestaetigung_beispiele :
    bestaetigteHoehe ⟨2014, 6, 30⟩ false 5000 6000 = .nurGrund ∧
    bestaetigteHoehe ⟨2014, 7, 1⟩ false 5000 6000 = .zuletztBezogene 5000 ∧
    bestaetigteHoehe ⟨2026, 1, 1⟩ true 5000 6000 = .gebuehrtHaette 6000 ∧
    bestaetigteHoehe ⟨2013, 1, 1⟩ true 5000 6000 = .gebuehrtHaette 6000 := by
  decide

end AustrianLawLean.AlVG.KrankenfuersorgePflegekarenz
