import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Hoechstdauer

/-!
# Tiroler Jagdgesetz 2004: Jagdkarte, Jagdgastkarte und Verweigerung (§§ 27, 27a, 28, 29)

Fassung: RIS, Landesrecht Tirol, geltende Fassung am 15. Dezember 2026 (RIS-Abruf vom 15. 12. 2026). Tiroler Jagdgesetz 2004
(TJG 2004, Gesetzesnummer 10000088, StF LGBl. Nr. 41/2004). Dokumentnummern der Einzelbestimmungen (RIS, Liste vom 15. 12. 2026, mit Beginn der geltenden Fassung): § 27 `LTI40050100`
(01.01.2024), § 27a `LTI40042042` (01.01.2019), § 28 `LTI40050102` (01.01.2024), § 29 `LTI40037560` (01.10.2015).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 28 Abs 1:** „Eine Tiroler Jagdkarte darf nur an Personen ausgestellt werden, die das 18. Lebensjahr, im Fall von in
  Ausbildung zum Berufsjäger stehenden Personen das 16. Lebensjahr, vollendet haben, und a) den Mitgliedsbeitrag nach § 57
  Abs. 4 beim Tiroler Jägerverband vollständig eingezahlt haben, b) jagdlich geeignet sind und c) über Kenntnisse in Erster
  Hilfe verfügen.“
* **§ 27 Abs 2:** „Die Tiroler Jagdkarte ist für das Gebiet des Landes Tirol gültig. Sie ist unabhängig vom Zeitpunkt ihrer
  Ausstellung nur mit Gültigkeit für das jeweilige Jagdjahr auszustellen.“
* **§ 27a Abs 2:** „Jagdgastkarten dürfen nur an Personen ausgegeben werden, die das 18. Lebensjahr vollendet haben und a)
  eine für das laufende Jagdjahr gültige Jagdkarte eines anderen Landes besitzen oder b) eine gültige ausländische
  Jagdberechtigung besitzen.“
* **§ 27a Abs 5:** „Die Jagdgastkarte ist nur für die Dauer von zwei Wochen ab dem Tag ihrer Ausfolgung an die berechtigte
  Person und nur für die darin bezeichneten Jagdgebiete gültig.“
* **§ 29 Abs 1 lit a:** „Personen, die nicht als verlässlich im Sinn des § 8 des Waffengesetzes 1996 anzusehen sind, Personen,
  denen der Besitz von Waffen und Munition nach § 12 Abs. 1 des Waffengesetzes 1996 verboten wurde, und Personen, deren
  bisheriges Verhalten besorgen lässt, dass sie die öffentliche Sicherheit gefährden werden;“
* **§ 29 Abs 1 lit b:** „Personen, die wiederholt wegen Übertretung jagdrechtlicher Vorschriften bestraft worden sind,
  mindestens für ein Jahr, längstens jedoch für drei Jahre, gerechnet vom Eintritt der Rechtskraft der zuletzt ergangenen
  Entscheidung;“
* **§ 29 Abs 1 lit c:** „Personen, denen durch eine Entscheidung nach § 70 Abs. 5 die Fähigkeit, eine Tiroler Jagdkarte zu
  erlangen, abgesprochen wurde, für die in der Entscheidung festgesetzte Dauer;“
* **§ 29 Abs 1 lit d:** „Personen, die von einem ordentlichen Gericht wegen Eingriffes in ein fremdes Jagdrecht (§§ 137 ff
  StGB) verurteilt wurden, mindestens für ein Jahr, längstens jedoch für sechs Jahre, gerechnet vom Eintritt der Rechtskraft
  des Urteiles;“
* **§ 29 Abs 1 lit e:** „Personen, über die mit einer rechtskräftigen Disziplinarentscheidung die Ordnungsstrafe des strengen
  Verweises nach § 64 Abs. 3 lit. c verhängt wurde, mindestens für ein Jahr, längstens jedoch für sechs Jahre, gerechnet vom
  Eintritt der Rechtskraft der Entscheidung;“
* **§ 29 Abs 1 lit f:** „Personen, denen in einem anderen Land oder in einem anderen Staat mangels Verlässlichkeit die
  Ausstellung einer Jagdkarte oder einer ähnlichen Befugnis, die zur Jagdausübung berechtigt, verweigert oder die Jagdkarte
  oder eine ähnliche Befugnis entzogen wurde, mindestens für ein Jahr, längstens jedoch für drei Jahre, gerechnet vom Eintritt
  der Rechtskraft der Entscheidung.“
* **§ 29 Abs 1 letzte Sätze:** „Bei der Bemessung der Dauer der Versagung nach lit. b, d, e und f ist auf die Art und Schwere
  der verwirklichten Handlungen oder Unterlassungen […] Bedacht zu nehmen. Die Ausstellung der Tiroler Jagdkarte ist jedoch
  ungeachtet der Verwirklichung eines Tatbestandes nach lit. b, d, e oder f nicht zu versagen, wenn die Versagung aufgrund der
  Geringfügigkeit der verwirklichten Handlungen oder Unterlassungen außer Verhältnis zu den negativen Folgen der Versagung für
  den Antragsteller stünde.“
* **§ 29 Abs 2:** „Wenn der Mangel auch nur einer der Voraussetzungen nach § 28 oder eine der im Abs. 1 angeführten Tatsachen
  erst nach Ausstellung der Tiroler Jagdkarte eingetreten ist, hat die Bezirksverwaltungsbehörde die Tiroler Jagdkarte für
  ungültig zu erklären und einzuziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: RIS-Suche nach „Jagdkarte“ mit Land Tirol, Vwgh (15. 12. 2026). Gelesen und verwendet:
* **VwGH Ro 2014/03/0072** (Entscheidung 29. 10. 2014, Rechtssatz, ECLI:AT:VWGH:2014:RO2014030072.J01): § 29 Tir JagdG 2004 stelle »ausschließlich darauf ab, dass die Person, der die Jagdkarte entzogen wird, wiederholt wegen Übertretungen des Tir JagdG 2004 bestraft wurde«.
  In welcher „Funktion“ die Übertretung erfolgte, sei ECLI:AT:VWGH:2014:RO2014030072.J01 zufolge »nach dem klaren Gesetzeswortlaut nicht von Bedeutung«. Das bestätigt den Wortlaut von lit b und ist deshalb nur Quelle, kein
  Rechtsprechungssatz im Sinn von AGENTS.md. (Der Rechtssatz spricht von Übertretungen des Tir JagdG 2004, lit b von Übertretung jagdrechtlicher Vorschriften; das Modell folgt dem Gesetzeswortlaut.)

## Befunde

* **Feststehender Verweigerungsgrund schlägt offene Wertung (`waffenverbot_schlaegt_offen`, `wiederholt_schlaegt_offen`):** Liegt
  eine Tatsache der lit b, d, e oder f innerhalb der festgesetzten Dauer fest und ist die Geringfügigkeit ausdrücklich verneint, ist die
  Jagdkarte `nein`, auch wenn die Verlässlichkeit nach lit a offen ist (lit e und lit f: `lit_e_nein`, `lit_f_nein`). Bleibt die Geringfügigkeit offen und liegt sonst nur eine Tatsache der lit b vor, bleibt auch die Karte
  offen (`geringfuegig_offen_offen`); lit c wirkt ohne diese Klausel (`geringfuegig_nur_bdef`). Die Sätze zeigen die Fälle an
  Beispielpersonen (je ein Beispiel), nicht für jede Person; `faehigkeit_nein` zeigt nur den Grund lit c allein.
* **Die Altersgrenze hängt vom Ausbildungsstand ab (`grenze_18`, `grenze_16_berufsjaeger`):** Ohne Ausbildung zum Berufsjäger gilt 18, mit
  ihr 16 Jahre. Unter 16 scheidet beides aus (`unter_sechzehn_nein_immer`).
* **Die Höchstdauer von drei bzw. sechs Jahren ist eine Obergrenze, keine Dauer (`ohne_festsetzung_offen`, `nach_obergrenze_ja`, `lit_b_hoechstens_drei_jahre`):**
  Lit b und f sagen „mindestens für ein Jahr, längstens jedoch für drei Jahre“, lit d und e entsprechend sechs Jahre; innerhalb der Spanne bemisst die Behörde die Dauer nach Art
  und Schwere der Handlung (Satz nach lit f). Das Modell nimmt die festgesetzte Dauer als Eingabe (`Lauf`): Im ersten Jahr verweigert die Karte immer
  (`im_ersten_jahr_nein`), nach der Obergrenze nie mehr (`nach_obergrenze_ja`), dazwischen entscheidet die festgesetzte Dauer, und ohne sie ist die
  Antwort `offen` (`ohne_festsetzung_offen`).
* **Die Geringfügigkeit macht die Versagung nach lit b, d, e, f unwirksam (`geringfuegig_keine_versagung`, `geringfuegig_nur_bdef`):**
  Steht sie fest, wird die Karte bei lit b, d, e, f nicht versagt; bei lit a und c bleibt die Versagung.
* **Gastkarte nur ab 18 und mit Jagdkarte oder ausländischer Berechtigung (`gast_grenze`, `gast_unter_18_nein`):** Die Karte hat 14 Tage
  Geltung (`gastkarteGiltNoch`, `gast_dauer`).

**Annahmen:** Alle Tatsachen sind Pflichtfelder ohne Voreinstellung. Die Wertungen (lit a: „nicht als verlässlich“, „besorgen
lässt“; die Geringfügigkeit) hat der Aufrufer zu entscheiden; das Modell wertet sie nicht. Die Ausbildung zum Berufsjäger ist
Tatsache. Die Dauer nach lit b, d, e und f ist als Spanne gemodelt (`Spanne`, je `spanneLitB` bis `spanneLitF`), die Wahl innerhalb der
Spanne nicht: Die Felder der lit b, d, e und f sind Läufe (`Lauf`) mit den vollendeten Monaten seit Rechtskraft und, wenn bekannt, der von der
Behörde bemessenen Dauer; das Modell rechnet kein Datum. Im ersten Jahr verweigert die Karte immer („mindestens für ein Jahr“), nach der Obergrenze nie
mehr, dazwischen entscheidet die bemessene Dauer, und ohne sie ist die Antwort `offen`. Eine bemessene Dauer außerhalb der Spanne zählt als
Untergrenze oder Obergrenze.
Die Einziehung nach § 29 Abs 2 folgt einem Mangel nach § 28 oder dem Vorliegen eines Grundes nach Abs 1 (`einzuziehen`), ohne Spanne und ohne
Geringfügigkeitsklausel (Abs 2 verweist nicht darauf). Die Dauer nach lit b, d, e, f rechnet das Gesetz erst ab Rechtskraft der Entscheidung über
die Ungültigerklärung und Einziehung (Abs 2 Satz 2); dafür gibt es `ausstellbarNachEinziehung` mit der Zeit seit der Einziehung als eigenem
Parameter. `Lauf.vergangen` bei den Feldern der lit b, d, e, f hat sonst nur die Bedeutung: seit Rechtskraft der zugrunde liegenden Entscheidung.

## Nicht modelliert

* Die Dauer des lit c (Entscheidung nach § 70 Abs 5: „für die in der Entscheidung festgesetzte Dauer“) und des lit a (keine Dauer im Gesetz), das Verfahren nach § 29 Abs 3
  (Mitteilung durch die Gerichte) und die Ausstellung der Jagdkarte nach § 27 Abs 1 (Zuständigkeit), Abs 3 (Jagdjahr, Einzahlung
  bis 30. Juni), Abs 4 (Mitteilungen des Jägerverbandes) und Abs 5 (Verordnung).
* Die Gastkarte nach § 27a Abs 3 (Haftpflicht, Entgelt), Abs 4 (Vermerke), § 27b (Verzeichnis und Auskünfte).
* Die Jungjägerprüfung nach § 28a (Ausbildungslehrgang, Prüfungskommission, Wiederholung) und die Eignungsnachweise nach § 28
  Abs 2 lit a bis f (als Tatsache „jagdlich geeignet“ übernommen).
* Ob die Erste-Hilfe-Kenntnisse nach § 28 Abs 3 lit a genügen (Verordnung der Landesregierung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 27a, 28, 29 Tiroler Jagdgesetz 2004: Jagdkarte ab 18 (Berufsjäger 16), Gastkarte ab 18 und zwei Wochen, Verweigerung mit Dauerspannen (ein bis drei bzw. sechs Jahre, von der Behörde bemessen); VwGH Ro 2014/03/0072 | `grenze_18`, `waffenverbot_schlaegt_offen`, `geringfuegig_keine_versagung`, `geringfuegig_nur_bdef`, `ohne_festsetzung_offen`, `gast_grenze`

namespace AustrianLawLean.TirJagdG.Jagdkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Hoechstdauer

/-- § 28 Abs 1: Mindestalter für die Tiroler Jagdkarte (vollendetes 18. Lebensjahr). -/
def mindestalter : Nat := 18

/-- § 28 Abs 1: Mindestalter für Personen in Ausbildung zum Berufsjäger (vollendetes 16. Lebensjahr). -/
def mindestalterBerufsjaeger : Nat := 16

/-- § 27a Abs 2: Mindestalter für die Jagdgastkarte (vollendetes 18. Lebensjahr). -/
def mindestalterGast : Nat := 18

/-- § 27a Abs 5: Geltungsdauer der Jagdgastkarte in Tagen (zwei Wochen ab Ausfolgung). -/
def gastDauerTage : Nat := 14

/-- § 29 Abs 1 lit b: wiederholte jagdrechtliche Übertretung, mindestens ein, längstens drei Jahre. -/
def spanneLitB : Spanne := Spanne.jahre 1 3

/-- § 29 Abs 1 lit d: Eingriff in fremdes Jagdrecht, mindestens ein, längstens sechs Jahre. -/
def spanneLitD : Spanne := Spanne.jahre 1 6

/-- § 29 Abs 1 lit e: strenger Verweis, mindestens ein, längstens sechs Jahre. -/
def spanneLitE : Spanne := Spanne.jahre 1 6

/-- § 29 Abs 1 lit f: Verweigerung oder Entziehung in einem anderen Land oder Staat, mindestens ein, längstens drei Jahre. -/
def spanneLitF : Spanne := Spanne.jahre 1 3

/-- Die Tatsachen und Wertungen über eine Bewerberin oder einen Bewerber. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Bewerber where
  /-- Vollendete Lebensjahre. -/
  lebensjahre : Nat
  /-- § 28 Abs 1: Person steht in Ausbildung zum Berufsjäger. -/
  berufsjaegerAusbildung : Bool
  /-- § 28 Abs 1 lit a: Mitgliedsbeitrag vollständig eingezahlt. -/
  beitragEingezahlt : Bool
  /-- § 28 Abs 1 lit b und Abs 2: jagdliche Eignung nachgewiesen. -/
  jagdlicheEignung : Bool
  /-- § 28 Abs 1 lit c: Kenntnisse in Erster Hilfe. -/
  ersteHilfe : Bool
  /-- § 29 Abs 1 lit a, erster Teil: Besitz von Waffen und Munition verboten (§ 12 Abs 1 WaffG). -/
  waffenverbot : Bool
  /-- § 29 Abs 1 lit a, erster Teil: „nicht als verlässlich im Sinn des § 8 des Waffengesetzes 1996“ (Wertung). -/
  unzuverlaessigWaffG : Wertung
  /-- § 29 Abs 1 lit a, letzter Teil: bisheriges Verhalten lässt besorgen, dass die öffentliche Sicherheit gefährdet wird (Wertung). -/
  gefahrVerhalten : Wertung
  /-- § 29 Abs 1 lit b: `none`, wenn nicht wiederholt wegen jagdrechtlicher Übertretung bestraft; sonst der Lauf der Versagungsdauer
      (mindestens ein, längstens drei Jahre ab Rechtskraft der zuletzt ergangenen Entscheidung): vollendete Monate seit Rechtskraft und
      die von der Behörde bemessene Dauer, falls bekannt (Eingabe des Aufrufers). -/
  wiederholtJagdUebertretung : Option Lauf
  /-- § 29 Abs 1 lit c: Fähigkeit zum Erwerb einer Jagdkarte durch Entscheidung nach § 70 Abs 5 abgesprochen. -/
  faehigkeitAbgesprochen : Bool
  /-- § 29 Abs 1 lit d: `none`, wenn keine Verurteilung wegen Eingriffs in fremdes Jagdrecht (§§ 137 ff StGB) vorliegt; sonst der Lauf
      der Versagungsdauer (mindestens ein, längstens sechs Jahre ab Rechtskraft des Urteils). -/
  eingriffFremdesJagdrecht : Option Lauf
  /-- § 29 Abs 1 lit e: `none`, wenn nicht rechtskräftig der strenge Verweis nach § 64 Abs 3 lit c verhängt wurde; sonst der Lauf der
      Versagungsdauer (mindestens ein, längstens sechs Jahre ab Rechtskraft der Entscheidung). -/
  strengerVerweis : Option Lauf
  /-- § 29 Abs 1 lit f: `none`, wenn nicht in einem anderen Land oder Staat mangels Verlässlichkeit verweigert oder entzogen wurde; sonst
      der Lauf der Versagungsdauer (mindestens ein, längstens drei Jahre ab Rechtskraft der Entscheidung). -/
  auslandsEntzug : Option Lauf
  /-- § 29 Abs 1 letzter Satz: Geringfügigkeit, die Versagung stünde außer Verhältnis (Wertung). -/
  geringfuegig : Wertung
  deriving Repr

/-- § 28 Abs 1: Die Tatsachen der Ausstellung. Das Mindestalter ist 16 nur für Personen in Ausbildung zum Berufsjäger. -/
def voraussetzungen (b : Bewerber) : Bool :=
  (if b.berufsjaegerAusbildung then mindestalterBerufsjaeger else mindestalter) ≤ b.lebensjahre
    && b.beitragEingezahlt && b.jagdlicheEignung && b.ersteHilfe

/-- § 29 Abs 1 lit a: Waffenverbot oder feststehende Verlässlichkeitsfrage; ein Waffenverbot ist `ja`. -/
def grundA (b : Bewerber) : Wertung :=
  oder (ofBool b.waffenverbot) (oder b.unzuverlaessigWaffG b.gefahrVerhalten)

/-- § 29 Abs 1 lit c: Fähigkeit abgesprochen. -/
def grundC (b : Bewerber) : Wertung := ofBool b.faehigkeitAbgesprochen

/-- § 29 Abs 1 lit b, d, e, f: Tatsache innerhalb der Dauer (je Buchstabe die eigene Spanne), aber nicht, wenn die Geringfügigkeit feststeht. -/
def grundBDEF (b : Bewerber) : Wertung :=
  und (oder (spanneLitB.wirktBei b.wiederholtJagdUebertretung)
        (oder (spanneLitD.wirktBei b.eingriffFremdesJagdrecht)
          (oder (spanneLitE.wirktBei b.strengerVerweis) (spanneLitF.wirktBei b.auslandsEntzug))))
    (nicht b.geringfuegig)

/-- § 29 Abs 1: Die Ausstellung ist zu verweigern (`ja`), nicht zu verweigern (`nein`) oder offen. Ein feststehender
    Grund schlägt offene Wertungen, daher steht `ja` auch dann fest, wenn lit a offen ist. -/
def verweigert (b : Bewerber) : Wertung := oder (grundA b) (oder (grundC b) (grundBDEF b))

/-- § 27 Abs 1 bis § 29: Die Jagdkarte darf ausgestellt werden (`ja`), darf nicht (`nein`) oder ist offen. Fehlt eine
    Voraussetzung nach § 28 fest, ist das Ergebnis `nein`. -/
def ausstellbar (b : Bewerber) : Wertung := und (ofBool (voraussetzungen b)) (nicht (verweigert b))

/-- § 29 Abs 2 Satz 1: Fehlt nach der Ausstellung eine Voraussetzung nach § 28 oder ist eine der im Abs 1 angeführten Tatsachen eingetreten,
    ist die Karte für ungültig zu erklären und einzuziehen (`ja`, wenn ein Mangel feststeht). Die Einziehung kennt keine Spanne und keine
    Geringfügigkeitsklausel: Abs 1 letzter Satz betrifft nur die Ausstellung („nicht zu versagen“), und die Dauer nach lit b, d, e, f bemisst
    sich erst ab der Einziehung (Abs 2 Satz 2, `ausstellbarNachEinziehung`). Daher zählt hier nur, dass der Tatbestand vorliegt (`Option.isSome`),
    nicht die Zeit seit der Rechtskraft der zugrunde liegenden Entscheidung. -/
def einzuziehen (b : Bewerber) : Wertung :=
  oder (ofBool (!voraussetzungen b))
    (oder (grundA b)
      (oder (grundC b)
        (ofBool (b.wiederholtJagdUebertretung.isSome || b.eingriffFremdesJagdrecht.isSome || b.strengerVerweis.isSome
          || b.auslandsEntzug.isSome))))

/-- § 29 Abs 2 Satz 2: Nach der Einziehung beginnt die Dauer nach lit b, d, e, f mit der Rechtskraft der Entscheidung über die Ungültigerklärung
    und Einziehung. Für die nächste Ausstellung zählt daher die Zeit seit dieser Entscheidung (`seitEinziehung`, vollendete Monate), nicht die
    seit der Rechtskraft der ursprünglichen Entscheidung (diese Bedeutung hat `Lauf.vergangen` in `ausstellbar`). Die bemessene Dauer
    (`festgesetzt`) bleibt. -/
def mitEinziehungslauf (b : Bewerber) (seitEinziehung : Nat) : Bewerber :=
  let neu : Option Lauf → Option Lauf := fun t => t.map fun l => { l with vergangen := seitEinziehung }
  { b with wiederholtJagdUebertretung := neu b.wiederholtJagdUebertretung,
           eingriffFremdesJagdrecht := neu b.eingriffFremdesJagdrecht,
           strengerVerweis := neu b.strengerVerweis,
           auslandsEntzug := neu b.auslandsEntzug }

/-- § 29 Abs 1 und 2 Satz 2: Die Ausstellung nach einer Einziehung; die Dauer rechnet ab der Einziehung (`seitEinziehung`). -/
def ausstellbarNachEinziehung (b : Bewerber) (seitEinziehung : Nat) : Wertung :=
  ausstellbar (mitEinziehungslauf b seitEinziehung)

/-- Musterperson für die Beispiele: alles erfüllt, keine Tatsache, Wertungen auf `nein` (kein Grund). -/
def beispiel (lebensjahre : Nat) : Bewerber where
  lebensjahre := lebensjahre
  berufsjaegerAusbildung := false
  beitragEingezahlt := true
  jagdlicheEignung := true
  ersteHilfe := true
  waffenverbot := false
  unzuverlaessigWaffG := nein
  gefahrVerhalten := nein
  wiederholtJagdUebertretung := none
  faehigkeitAbgesprochen := false
  eingriffFremdesJagdrecht := none
  strengerVerweis := none
  auslandsEntzug := none
  geringfuegig := nein

/-- § 28 Abs 1: Ohne Ausbildung zum Berufsjäger scheidet die Karte unter 18 aus, auch ohne jeden Grund. -/
theorem unter_18_nein (b : Bewerber) (h : b.lebensjahre < 18) (hb : b.berufsjaegerAusbildung = false) :
    ausstellbar b = nein := by
  unfold ausstellbar voraussetzungen
  have h18 : ¬ (mindestalter ≤ b.lebensjahre) := by
    unfold mindestalter; omega
  simp [hb, h18, ofBool, und]

/-- § 28 Abs 1: Grenzen an 17 und 18 Jahren für eine Person ohne Ausbildung (`ja` nur ab 18). -/
theorem grenze_18 : ausstellbar (beispiel 17) = nein ∧ ausstellbar (beispiel 18) = ja := by
  decide

/-- § 28 Abs 1: Die Berufsjägerausbildung senkt die Grenze auf 16 (Grenzen 15 und 16). -/
theorem grenze_16_berufsjaeger :
    ausstellbar { beispiel 15 with berufsjaegerAusbildung := true } = nein ∧
    ausstellbar { beispiel 16 with berufsjaegerAusbildung := true } = ja := by
  decide

/-- § 29 Abs 1 lit a: Ein Waffenverbot verweigert die Karte, auch wenn die Verlässlichkeit offen ist. -/
theorem waffenverbot_schlaegt_offen :
    ausstellbar { beispiel 30 with waffenverbot := true, unzuverlaessigWaffG := offen } = nein := by
  decide

/-- § 29 Abs 1 lit b: Eine feststehende wiederholte Bestrafung verweigert die Karte, auch wenn die Gefahr offen ist. -/
theorem wiederholt_schlaegt_offen :
    ausstellbar { beispiel 30 with wiederholtJagdUebertretung := some (Lauf.mit 6 24), gefahrVerhalten := offen } = nein := by
  decide

/-- § 29 Abs 1 letzter Satz: Steht die Geringfügigkeit fest, wird die Karte bei lit b, d, e, f nicht versagt. -/
theorem geringfuegig_keine_versagung :
    ausstellbar { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.mit 6 24), geringfuegig := ja } = ja := by
  decide

/-- § 29 Abs 1 letzter Satz, Gegenstück: Ohne Geringfügigkeit verweigert der Eingriff die Karte. -/
theorem eingriff_ohne_geringfuegig :
    ausstellbar { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.mit 6 24) } = nein := by
  decide

/-- § 29 Abs 1 lit a: Offene Verlässlichkeit lässt die Karte offen (keine Tatsache, kein Grund entschieden). -/
theorem offen_bei_offener_verlaesslichkeit :
    ausstellbar { beispiel 30 with unzuverlaessigWaffG := offen } = offen := by
  decide

/-- § 29 Abs 1 letzter Satz: Bleibt die Geringfügigkeit offen und liegt nur die Tatsache der lit b vor, bleibt die Karte offen. -/
theorem geringfuegig_offen_offen :
    ausstellbar { beispiel 30 with wiederholtJagdUebertretung := some (Lauf.mit 6 24), geringfuegig := offen } = offen := by
  decide

/-- § 29 Abs 1 lit c: Die Fähigkeit abgesprochen verweigert die Karte. -/
theorem faehigkeit_nein : ausstellbar { beispiel 30 with faehigkeitAbgesprochen := true } = nein := by
  decide

/-- § 29 Abs 1 lit b: „Längstens drei Jahre“ ist eine Obergrenze. Ohne bemessene Dauer ist die Antwort zwischen dem ersten und dem dritten Jahr
    `offen`, nicht `nein` (Beispiel: nach 20 Monaten); eine bemessene Dauer entscheidet (24 Monate: nach 20 `nein`, nach 24 `ja`). -/
theorem ohne_festsetzung_offen :
    ausstellbar { beispiel 30 with wiederholtJagdUebertretung := some (Lauf.ohne 20) } = offen ∧
    ausstellbar { beispiel 30 with wiederholtJagdUebertretung := some (Lauf.mit 20 24) } = nein ∧
    ausstellbar { beispiel 30 with wiederholtJagdUebertretung := some (Lauf.mit 24 24) } = ja := by
  decide

/-- § 29 Abs 1 lit b, d, e, f: „Mindestens für ein Jahr“: Im ersten Jahr verweigert die Karte, auch ohne bemessene Dauer (Beispiele nach 6 Monaten). -/
theorem im_ersten_jahr_nein :
    ausstellbar { beispiel 30 with wiederholtJagdUebertretung := some (Lauf.ohne 6) } = nein ∧
    ausstellbar { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.ohne 6) } = nein ∧
    ausstellbar { beispiel 30 with strengerVerweis := some (Lauf.ohne 6) } = nein ∧
    ausstellbar { beispiel 30 with auslandsEntzug := some (Lauf.ohne 6) } = nein := by
  decide

/-- § 29 Abs 1 lit b, d, e, f: Nach der Obergrenze (lit b und f: 36 Monate; lit d und e: 72 Monate) verweigert die Karte nicht mehr, ohne bemessene
    Dauer; vorher (35 bzw. 71 Monate) ist die Antwort offen. -/
theorem nach_obergrenze_ja :
    ausstellbar { beispiel 30 with wiederholtJagdUebertretung := some (Lauf.ohne 36) } = ja ∧
    ausstellbar { beispiel 30 with wiederholtJagdUebertretung := some (Lauf.ohne 35) } = offen ∧
    ausstellbar { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.ohne 72) } = ja ∧
    ausstellbar { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.ohne 71) } = offen ∧
    ausstellbar { beispiel 30 with strengerVerweis := some (Lauf.ohne 72) } = ja ∧
    ausstellbar { beispiel 30 with strengerVerweis := some (Lauf.ohne 71) } = offen ∧
    ausstellbar { beispiel 30 with auslandsEntzug := some (Lauf.ohne 36) } = ja ∧
    ausstellbar { beispiel 30 with auslandsEntzug := some (Lauf.ohne 35) } = offen := by
  decide

/-- § 29 Abs 1 lit b, d, e, f: Die Untergrenze ist ein Jahr: Nach 11 Monaten verweigert die Karte noch, nach 12 Monaten ohne bemessene Dauer ist die
    Antwort `offen` (Beispiele für jeden Buchstaben; lit b und f haben dieselbe Spanne, lit d und e dieselbe). -/
theorem untergrenze_ein_jahr :
    ausstellbar { beispiel 30 with wiederholtJagdUebertretung := some (Lauf.ohne 11) } = nein ∧
    ausstellbar { beispiel 30 with wiederholtJagdUebertretung := some (Lauf.ohne 12) } = offen ∧
    ausstellbar { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.ohne 11) } = nein ∧
    ausstellbar { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.ohne 12) } = offen ∧
    ausstellbar { beispiel 30 with strengerVerweis := some (Lauf.ohne 11) } = nein ∧
    ausstellbar { beispiel 30 with strengerVerweis := some (Lauf.ohne 12) } = offen ∧
    ausstellbar { beispiel 30 with auslandsEntzug := some (Lauf.ohne 11) } = nein ∧
    ausstellbar { beispiel 30 with auslandsEntzug := some (Lauf.ohne 12) } = offen := by
  decide

/-- § 29 Abs 1 lit e: Der strenge Verweis innerhalb der bemessenen Dauer verweigert die Karte, auch wenn die Gefahr nach lit a offen ist;
    danach nicht mehr. -/
theorem lit_e_nein :
    ausstellbar { beispiel 30 with strengerVerweis := some (Lauf.mit 30 48), gefahrVerhalten := offen } = nein ∧
    ausstellbar { beispiel 30 with strengerVerweis := some (Lauf.mit 48 48) } = ja := by
  decide

/-- § 29 Abs 1 lit f: Verweigerung oder Entziehung in einem anderen Land innerhalb der bemessenen Dauer verweigert die Karte, auch wenn die
    Gefahr nach lit a offen ist; danach nicht mehr. -/
theorem lit_f_nein :
    ausstellbar { beispiel 30 with auslandsEntzug := some (Lauf.mit 30 36), gefahrVerhalten := offen } = nein ∧
    ausstellbar { beispiel 30 with auslandsEntzug := some (Lauf.mit 36 36) } = ja := by
  decide

/-- § 29 Abs 1 lit b: Die Verweigerung wirkt höchstens drei Jahre, wie auch die Behörde die Dauer bemisst (jeder Lauf). -/
theorem lit_b_hoechstens_drei_jahre (l : Lauf) (h : spanneLitB.wirkt l = ja) : l.vergangen < 36 := by
  have := ja_nur_vor_obergrenze spanneLitB l h
  simpa [spanneLitB, Spanne.jahre] using this

/-- § 29 Abs 1 lit d: Die Verweigerung wirkt höchstens sechs Jahre, wie auch die Behörde die Dauer bemisst (jeder Lauf). -/
theorem lit_d_hoechstens_sechs_jahre (l : Lauf) (h : spanneLitD.wirkt l = ja) : l.vergangen < 72 := by
  have := ja_nur_vor_obergrenze spanneLitD l h
  simpa [spanneLitD, Spanne.jahre] using this

/-- § 28 Abs 1: Unter 16 scheidet die Karte aus, mit oder ohne Ausbildung zum Berufsjäger. -/
theorem unter_sechzehn_nein_immer (b : Bewerber) (h : b.lebensjahre < 16) : ausstellbar b = nein := by
  have h16 : ¬ ((if b.berufsjaegerAusbildung then mindestalterBerufsjaeger else mindestalter) ≤ b.lebensjahre) := by
    unfold mindestalterBerufsjaeger mindestalter
    split <;> omega
  have hv : voraussetzungen b = false := by
    unfold voraussetzungen
    simp [h16]
  unfold ausstellbar
  rw [hv]
  rfl

/-- § 29 Abs 1 letzter Satz: Die Geringfügigkeit wirkt nur bei lit b, d, e, f; bei lit a (Waffenverbot) und c bleibt die Versagung. -/
theorem geringfuegig_nur_bdef :
    ausstellbar { beispiel 30 with waffenverbot := true, geringfuegig := ja } = nein ∧
    ausstellbar { beispiel 30 with faehigkeitAbgesprochen := true, geringfuegig := ja } = nein := by
  decide

/-- § 29 Abs 2: Fehlt der Beitrag nach der Ausstellung, ist die Karte einzuziehen, auch ohne Grund nach Abs 1. -/
theorem einziehen_bei_mangel : einzuziehen { beispiel 30 with beitragEingezahlt := false } = ja := by
  decide

/-- § 29 Abs 2: Tritt nach der Ausstellung ein Grund nach Abs 1 ein, ist die Karte einzuziehen, auch wenn alle Voraussetzungen nach § 28
    erfüllt sind (Waffenverbot, Eingriff in fremdes Jagdrecht); ohne Grund nicht (`nein`), bei offener Verlässlichkeit offen. -/
theorem einziehen_bei_grund :
    einzuziehen { beispiel 30 with waffenverbot := true } = ja ∧
    einzuziehen { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.mit 6 24) } = ja ∧
    einzuziehen (beispiel 30) = nein ∧
    einzuziehen { beispiel 30 with unzuverlaessigWaffG := offen } = offen := by
  decide

/-- § 29 Abs 2: Jeder Tatbestand der lit b, d, e, f für sich und die abgesprochene Fähigkeit (lit c) genügen für die Einziehung. -/
theorem einziehen_je_tatbestand :
    einzuziehen { beispiel 30 with faehigkeitAbgesprochen := true } = ja ∧
    einzuziehen { beispiel 30 with wiederholtJagdUebertretung := some (Lauf.ohne 0) } = ja ∧
    einzuziehen { beispiel 30 with strengerVerweis := some (Lauf.ohne 0) } = ja ∧
    einzuziehen { beispiel 30 with auslandsEntzug := some (Lauf.ohne 0) } = ja := by
  decide

/-- § 29 Abs 2: Die Einziehung hängt nicht an der Spanne und nicht an der Geringfügigkeit. Auch nach der Obergrenze (hier 100 Monate seit der
    Rechtskraft des Urteils, lit d: sechs Jahre) und bei bejahter Geringfügigkeit ist einzuziehen, obwohl die Ausstellung dann nicht mehr
    versagt würde. -/
theorem einziehen_trotz_obergrenze :
    einzuziehen { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.ohne 100) } = ja ∧
    ausstellbar { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.ohne 100) } = ja ∧
    einzuziehen { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.mit 6 24), geringfuegig := ja } = ja ∧
    ausstellbar { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.mit 6 24), geringfuegig := ja } = ja := by
  decide

/-- § 29 Abs 2 Satz 2: Nach der Einziehung zählt die Zeit seit der Einziehung: Eine Karte, die wegen eines Eingriffs (lit d) eingezogen wurde, ist
    nach 6 Monaten seit der Einziehung noch zu versagen, auch wenn das Urteil schon 100 Monate zurückliegt; nach 72 Monaten nicht mehr. -/
theorem nach_einziehung_zaehlt_einziehung :
    ausstellbarNachEinziehung { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.ohne 100) } 6 = nein ∧
    ausstellbarNachEinziehung { beispiel 30 with eingriffFremdesJagdrecht := some (Lauf.ohne 100) } 72 = ja := by
  decide

/-! ## Jagdgastkarte (§ 27a) -/

/-- Die Tatsachen über eine Gastkarten-Bewerberin oder einen Gastkarten-Bewerber. Jedes Feld ist Pflicht. -/
structure Gast where
  /-- Vollendete Lebensjahre. -/
  lebensjahre : Nat
  /-- § 27a Abs 2 lit a: gültige Jagdkarte eines anderen Landes für das laufende Jagdjahr. -/
  jagdkarteAnderesLand : Bool
  /-- § 27a Abs 2 lit b: gültige ausländische Jagdberechtigung. -/
  auslaendischeBerechtigung : Bool
  deriving Repr

/-- § 27a Abs 2: Die Voraussetzungen des Abs 2 liegen vor (Mindestalter und eine der beiden Berechtigungen). Abs 2 nennt nur
    notwendige Bedingungen („dürfen nur“); ob ausgegeben wird, entscheidet der Jagdausübungsberechtigte (Abs 1: „kann“). `true`
    heißt daher nicht, dass die Karte ausgegeben werden muss; `false` heißt, dass sie nicht ausgegeben werden darf. -/
def gastkarte (g : Gast) : Bool :=
  mindestalterGast ≤ g.lebensjahre && (g.jagdkarteAnderesLand || g.auslaendischeBerechtigung)

/-- § 27a Abs 2: Unter 18 gibt es keine Gastkarte, auch mit Jagdkarte eines anderen Landes. -/
theorem gast_unter_18_nein (g : Gast) (h : g.lebensjahre < 18) : gastkarte g = false := by
  unfold gastkarte mindestalterGast
  have h18 : ¬ (18 ≤ g.lebensjahre) := by omega
  simp [h18]

/-- § 27a Abs 2: Grenze an 17 und 18 Jahren mit einer Berechtigung (Beispiele). -/
theorem gast_grenze :
    gastkarte { lebensjahre := 17, jagdkarteAnderesLand := true, auslaendischeBerechtigung := false } = false ∧
    gastkarte { lebensjahre := 18, jagdkarteAnderesLand := true, auslaendischeBerechtigung := false } = true := by
  decide

/-- § 27a Abs 2: Ohne eine der beiden Berechtigungen gibt es keine Gastkarte, auch mit 30 Jahren. -/
theorem gast_ohne_berechtigung_nein :
    gastkarte { lebensjahre := 30, jagdkarteAnderesLand := false, auslaendischeBerechtigung := false } = false := by
  decide

/-- § 27a Abs 5: Gilt die Jagdgastkarte noch? Zwei Wochen ab dem Tag der Ausfolgung (Eingabe: vollendete Tage seit der Ausfolgung). Jagdgebiete
    der Karte sind nicht modelliert. -/
def gastkarteGiltNoch (vergangeneTage : Nat) : Bool := vergangeneTage < gastDauerTage

/-- § 27a Abs 5: Die Gastkarte gilt zwei Wochen: nach 13 vollendeten Tagen noch, nach 14 nicht mehr. -/
theorem gast_dauer : gastkarteGiltNoch 13 = true ∧ gastkarteGiltNoch 14 = false := by
  decide

end AustrianLawLean.TirJagdG.Jagdkarte
