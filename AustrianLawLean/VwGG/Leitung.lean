import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VwGG.Einrichtung

/-!
# Leitung, Vollversammlung und Senate des Verwaltungsgerichtshofes (§§ 8 bis 12 VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 8 (`NOR12011193`), § 9 (`NOR40147973`), § 9a (`NOR40233241`), § 10 (`NOR40228865`), § 11 (`NOR40148048`), § 12 (`NOR40228866`).

Das Modul erfasst, was an §§ 8 bis 12 VwGG eine Rechenregel hat: wer den Präsidenten vertritt (§ 8), die Beschlussfähigkeit der
Vollversammlung samt dem Kreis ihrer Aufgaben (§ 10), die Größe und Verteilung der Senate (§ 11) und welcher Senat über welchen
Gegenstand entscheidet (§ 12: Fünfersenat, Dreiersenat, Strafsenat). Die Verstärkung des Senates (§ 13), den Berichter und die
Abstimmung (§§ 14, 15) enthält `AustrianLawLean.VwGG.Berichter`. Das Organisationsrecht der Verwaltungsgerichte (Art 135 B-VG: Senate
und Geschäftsverteilung der Verwaltungsgerichte) steht in `AustrianLawLean.BVG.VerwaltungsgerichteOrganisation`; hier geht es um
den Verwaltungsgerichtshof selbst. Die Dienstrangreihung (§ 4) kommt aus `AustrianLawLean.VwGG.Einrichtung`.

Zitate:
* **§ 8 VwGG:**
  * § 8 Satz 1: „Der Präsident leitet den Verwaltungsgerichtshof.“
  * § 8 Satz 2: „Er wird im Verhinderungsfall vom Vizepräsidenten und, wenn auch dieser verhindert ist, vom rangältesten sonstigen in Wien anwesenden Mitglied des Gerichtshofes vertreten.“
  * § 8 Satz 3: „Dies gilt auch, wenn die Stelle des Präsidenten oder des Vizepräsidenten unbesetzt ist.“
* **§ 9 VwGG:**
  * § 9 Abs 1 Satz 1: „Zu den Leitungsgeschäften gehören neben den im vorliegenden Bundesgesetz dem Präsidenten übertragenen Aufgaben die nähere Regelung des Dienstbetriebes nach den hiefür geltenden Vorschriften und die Dienstaufsicht über das gesamte Personal.“
  * § 9 Abs 1 Satz 2: „Der Präsident hat insbesondere unter Bedachtnahme auf einen ordnungsgemäßen Geschäftsgang die Tage festzusetzen, an denen die Senate zur Beratung und Verhandlung zusammenzutreten haben.“
  * § 9 Abs 2 Satz 1: „Dem Präsidenten obliegt es auch, bei voller Wahrung der richterlichen Unabhängigkeit der Mitglieder auf eine möglichst einheitliche Rechtsprechung Bedacht zu nehmen.“
* **§ 9a VwGG:**
  * § 9a: „Die §§ 1 bis 14 und 15a bis 16 des Gerichtsorganisationsgesetzes – GOG, RGBl. Nr. 217/1896, gelten sinngemäß mit der Maßgabe, dass die darin vorgesehenen Befugnisse der Gerichtspräsidenten bzw. der Dienststellenleitung dem Präsidenten zukommen, und dass die Hausordnung durch Auflage zur öffentlichen Einsicht im Amtsgebäude und Bereitstellung im Internet kundzumachen ist.“
* **§ 10 VwGG:**
  * § 10 Abs 1 Satz 1: „Der Präsident, der Vizepräsident und die sonstigen Mitglieder des Gerichtshofes bilden die Vollversammlung.“
  * § 10 Abs 1 Satz 2: „Zur Beschlussfähigkeit ist die Anwesenheit von wenigstens zwei Dritteln der Mitglieder erforderlich.“
  * § 10 Abs 1 Satz 3: „Zur Beschlussfähigkeit in den Fällen des § 15 Abs. 7 müssen sich mehr als zwei Drittel der Mitglieder der Vollversammlung an der Beschlussfassung mit Mitteln der Telekommunikation oder im Umlaufweg beteiligen.“
  * § 10 Abs 2 Satz 1: „Der Vollversammlung obliegt, abgesehen von ihrer Tätigkeit als Disziplinargericht (§ 7 Abs. 2), die Beschlussfassung über“
  * § 10 Abs 2 Z 1: „die Dreiervorschläge für die Ernennung von Mitgliedern (Art. 134 Abs. 4 B-VG);“
  * § 10 Abs 2 Z 2: „die Geschäftsverteilung (§ 11);“
  * § 10 Abs 2 Z 3: „die Geschäftsordnung (§ 19);“
  * § 10 Abs 2 Z 4: „den Tätigkeitsbericht (§ 20).“
* **§ 11 VwGG:**
  * § 11 Abs 1 Satz 1: „Die Senate bestehen in der Regel aus fünf Mitgliedern (Fünfersenat), in Verwaltungsstrafsachen aus drei Mitgliedern (Strafsenat), von denen eines den Vorsitz führt und ein anderes Bericht erstattet.“
  * § 11 Abs 1 Satz 2: „Sie entscheiden in den einzelnen Rechtssachen, die ihnen nach der Geschäftsverteilung zufallen.“
  * § 11 Abs 1 Satz 3: „Ein Schriftführer hat mitzuwirken.“
  * § 11 Abs 2 Satz 1: „Vor Ablauf jedes Jahres hat die Vollversammlung für die Dauer des nächsten Jahres die Vorsitzenden und die sonstigen Mitglieder der Senate gemäß Abs. 1, die zur Verstärkung eines Senates heranzuziehenden Mitglieder und die Ersatzmitglieder sowie die Reihenfolge, in der diese einzutreten haben, zu bestimmen und die Geschäfte unter die Senate im Voraus zu verteilen.“
  * § 11 Abs 2 Satz 2: „Hiebei ist auch auf § 31 Abs. 2 Bedacht zu nehmen.“
  * § 11 Abs 2 Satz 3: „Jedes Mitglied kann auch mehreren Senaten angehören.“
  * § 11 Abs 3: „Ist ein Mitglied eines nach diesem Bundesgesetz gebildeten Senates verhindert, so verfügt der Präsident, insoweit dies für den ordnungsgemäßen Geschäftsgang notwendig ist, den Eintritt des in der Geschäftsverteilung vorgesehenen Ersatzmitgliedes.“
  * § 11 Abs 4: „Die Vollversammlung kann für den Rest des Jahres, soweit dies für den ordnungsgemäßen Geschäftsgang notwendig ist, die Geschäftsverteilung ändern, wenn Veränderungen im Personalstand eingetreten sind oder dies wegen Überbelastung eines Senates oder einzelner Mitglieder notwendig ist.“
* **§ 12 VwGG:**
  * § 12 Abs 1 Satz 1: „Senate, die nur aus dem Vorsitzenden, dem Berichter und einem in der Geschäftsverteilung zu bestimmenden Mitglied des Fünfersenates bestehen (Dreiersenate), haben zu entscheiden“
  * § 12 Abs 1 Z 1 lit a: „über die Zurückweisung von Revisionen und Anträgen, die nicht durch den Berichter zu erledigen sind (§ 14 Abs. 2);“
  * § 12 Abs 1 Z 1 lit b: „über die Einstellung des Verfahrens;“
  * § 12 Abs 1 Z 1 lit c: „über Fristsetzungsanträge;“
  * § 12 Abs 1 Z 1 lit d: „über einen Antrag auf Wiederaufnahme des Verfahrens, wenn er ein Verfahren betrifft, das durch den Dreiersenat abgeschlossen wurde;“
  * § 12 Abs 1 Z 1 lit e: „über den Antrag auf Wiedereinsetzung in den vorigen Stand, wenn noch kein Verfahren anhängig war oder er ein Verfahren betrifft, das durch den Dreiersenat abgeschlossen wurde;“
  * § 12 Abs 1 Z 1 lit f: „über den Antrag auf Aufwandersatz, der erst nach Abschluss des Verfahrens gestellt wird;“
  * § 12 Abs 1 Z 1 lit g: „über Einwendungen gegen den Anspruch aus einem Erkenntnis oder Beschluss des Verwaltungsgerichtshofes, soweit sie auf den Anspruch aufhebenden oder hemmenden Tatsachen beruhen, die erst nach Entstehen des Exekutionstitels eingetreten sind;“
  * § 12 Abs 1 Z 2: „auf Antrag des Vorsitzenden/der Vorsitzenden oder des Berichters/der Berichterin über Revisionen und Anträge, in denen die Rechtsfrage besonders einfach oder durch die bisherige Rechtsprechung klargestellt ist.“
  * § 12 Abs 2: „Das Verfahren ist im Fünfersenat fortzusetzen, wenn es der Dreiersenat oder der Strafsenat beschließt.“
  * § 12 Abs 3: „Wurde über die Revision oder über den Antrag bereits im Fünfersenat beraten, so bleibt dieser zur Entscheidung auch in den Fällen des Abs. 1 und in Verwaltungsstrafsachen zuständig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): §§ 8, 9, 9a, 10, 11
und 12 VwGG ohne Treffer. Das heißt nur, dass unter der Norm „VwGG §n“ im RIS (Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht
abgefragt. Es gibt deshalb in diesem Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat zu diesen Paragraphen keinen Treffer; die Rechtsprechung des
Verwaltungsgerichtshofes wurde **nicht abgefragt**. Ob sie vom Wortlaut abweicht, ist offen.

## Befunde

* **Wer leitet, wenn beide Spitzen ausfallen (`leitender`):** Präsident, sonst Vizepräsident, sonst das rangälteste sonstige in
  Wien anwesende Mitglied; „unbesetzt“ steht wie „verhindert“ (§ 8 Satz 3). Sind keine sonstigen Mitglieder anwesend, sagt § 8
  nichts (`nichtGeregelt`), nicht „niemand leitet“.
* **Beschlussfähig ist die Vollversammlung ab zwei Dritteln, im Umlauf erst über zwei Dritteln (`beschlussfaehig`,
  `beschlussfaehigUmlauf`):** Bei neun Mitgliedern genügen sechs Anwesende, aber im Umlaufweg müssen sich sieben beteiligen
  (`beschlussfaehig_grenzen`).
* **Der Dreiersenat entscheidet nie in Verwaltungsstrafsachen (`dreier_nie_in_verwaltungsstrafsache`):** Dort entscheidet der
  Strafsenat; wurde schon im Fünfersenat beraten, bleibt dieser zuständig, auch in Verwaltungsstrafsachen
  (`beraten_bleibt_fuenfer`).
* **Die einfache Rechtsfrage ist eine Wertung (`dreierZustaendig`):** Nach § 12 Abs 1 Z 2 geht eine Rechtssache nur dann an den
  Dreiersenat, wenn der Vorsitzende oder der Berichter es beantragt und die Rechtsfrage „besonders einfach oder durch die bisherige
  Rechtsprechung klargestellt“ ist; ohne Antrag steht fest, dass Z 2 nicht greift (feststehend schlägt offen,
  `dreierZustaendig_ohne_antrag`).
* **Der Ersatz tritt nur bei Verhinderung ein (`ersatzmitgliedEintritt`):** Ohne Verhinderung eines Senatsmitglieds
  verfügt der Präsident keinen Eintritt, auch nicht bei offener Notwendigkeit.
* **Die Geschäftsverteilung ist bis Jahresende zu beschließen (`geschaeftsverteilungFristgerecht`):** der 31. Dezember zählt noch
  („vor Ablauf jedes Jahres“); der 1. Jänner des Folgejahres ist zu spät.
* **Nicht-Leerheit:** Jeder Ausgang von `leitender`, `zustaendigerSenat`, `dreierZustaendig` und `abstimmungsfaehig` kommt in einem Beispiel vor.

**Annahmen:**

* Die Zahl der Mitglieder des Dreiersenates, des Strafsenates und des Fünfersenates folgt dem Wortlaut (drei, drei, fünf);
  der verstärkte Senat hat nach § 13 vier weitere Mitglieder, also neun (`Senat.mitglieder`).
* **Lesart zu § 10 Abs 1 Satz 2 und 3:** Die Zahl der Mitglieder der Vollversammlung ist ein Parameter (alle Mitglieder, auch die
  außer Dienst gestellten sind hier nicht gesondert behandelt). „Wenigstens zwei Drittel“ heißt `2 * Mitglieder ≤ 3 * Anwesende`;
  „mehr als zwei Drittel“ heißt `2 * Mitglieder < 3 * Beteiligte`.
* **Lesart zu § 12 Abs 1 Z 1:** Die Aufzählung nennt einzelne Gegenstände; ob die Bedingungen („die nicht durch den Berichter zu
  erledigen sind“, „durch den Dreiersenat abgeschlossen“) vorliegen, bringt der Aufrufer als Tatsache mit.
* Beschließt der Dreiersenat oder der Strafsenat die Fortsetzung im Fünfersenat (§ 12 Abs 2), ist dieser zuständig; der Beschluss
  ist eine Tatsache der Eingabe.

## Mutationstest

Werkzeug `tools/mutiere.py` (am 15. Dezember 2026): 71 Mutanten, 68 gültig, 65 getötet, **3 überlebt**; alle drei sind äquivalent:
* `geschaeftsverteilungFristgerecht` mit Monat 13 und mit Tag 32: Es sind ungültige Kalenderdaten, zwischen dem 31. 12. und dem 13. Monat
  bzw. Tag 32 liegt kein gültiger Beschlusstag, der Vergleich bleibt für alle gültigen Daten gleich.
* `geschaeftsverteilungAenderbar` mit vertauschten Argumenten von `Wertung.oder`: `Wertung.oder` ist kommutativ, das Ergebnis bleibt gleich.

## Nicht modelliert

* @nicht-modelliert p8/t1/satz1: Der Präsident leitet den Gerichtshof: Statusaussage ohne Rechenregel; die Vertretung steht in `leitender`.
* @nicht-modelliert p9/abs1/satz1: Aufzählung der Leitungsgeschäfte (Dienstbetrieb, Dienstaufsicht über das Personal) ohne Zahl, Frist oder Voraussetzung.
* @nicht-modelliert p9/abs1/satz2: Pflicht des Präsidenten, die Beratungs- und Verhandlungstage festzusetzen, ohne messbare Vorgabe („unter Bedachtnahme auf einen ordnungsgemäßen Geschäftsgang“).
* @nicht-modelliert p9/abs2/satz1: Aufgabe des Präsidenten, auf eine möglichst einheitliche Rechtsprechung Bedacht zu nehmen: Zielvorgabe ohne prüfbaren Tatbestand.
* @nicht-modelliert p9/abs2/satz2: Anmerkung (Abs. 3 aufgehoben durch BGBl. I Nr. 33/2013), keine geltende Regel.
* @nicht-modelliert p9a/t1: Sinngemäße Geltung der §§ 1 bis 14 und 15a bis 16 GOG (Sicherheit im Amtsgebäude) mit den Befugnissen des Präsidenten; Verweisung auf ein anderes Gesetz, dessen Inhalt nicht Teil dieses Pakets ist.
* @nicht-modelliert p10/abs1/satz1: Die Zusammensetzung der Vollversammlung (alle Mitglieder) ohne Rechenregel; die Zahl der Mitglieder geht als Parameter in `beschlussfaehig` ein.
* @nicht-modelliert p10/abs1/satz4: Anmerkung (Abs. 1a bis 1d mit Ablauf des 30.6.2021 außer Kraft getreten), keine geltende Regel.
* @nicht-modelliert p11/abs1/satz2: Die Senate entscheiden in den Rechtssachen, die ihnen nach der Geschäftsverteilung zufallen; die Verteilung beschließt die Vollversammlung jährlich, das Modell kennt keine konkrete Verteilung.
* @nicht-modelliert p11/abs1/satz3: Mitwirkung eines Schriftführers ohne Rechenregel.
* @nicht-modelliert p11/abs2/satz2: Verweis auf § 31 Abs 2 (Befangenheit, anderes Paket) nur im Text.
* @nicht-modelliert p11/abs2/satz3: Erlaubnis, mehreren Senaten anzugehören, ohne Bedingung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 bis 12 VwGG (Vertretung des Präsidenten, Beschlussfähigkeit der Vollversammlung, Senate, Geschäftsverteilung, Zuständigkeit von Fünfersenat, Dreiersenat und Strafsenat) | `leitender_beispiele`, `beschlussfaehig_grenzen`, `dreier_nie_in_verwaltungsstrafsache`, `beraten_bleibt_fuenfer`, `dreierZustaendig_ohne_antrag`

namespace AustrianLawLean.VwGG.Leitung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VwGG.Einrichtung (Mitglied reihung)

/-! ## Vertretung des Präsidenten (§ 8) -/

/-- Wer den Gerichtshof leitet (§ 8 Satz 1 bis 3). -/
inductive Leitender where
  /-- Der Präsident. -/
  | praesident
  /-- Der Vizepräsident (Vertreter des Präsidenten). -/
  | vizepraesident
  /-- Das rangälteste sonstige in Wien anwesende Mitglied. -/
  | sonstiges (m : Mitglied)
  /-- Der Text sagt nichts, weil kein sonstiges Mitglied in Wien anwesend ist. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Das rangälteste sonstige Mitglied (Senatspräsident oder Rat) einer Liste nach der Reihung des § 4; `none`, wenn die Liste
kein sonstiges Mitglied enthält. -/
def rangaeltestes (ms : List Mitglied) : Option Mitglied :=
  (ms.filter (fun m => m.funktion.sonstig)).foldl
    (fun acc m => match acc with
      | none => some m
      | some a => if reihung m a = .lt then some m else some a) none

/-- **§ 8 Satz 2 und 3:** Der Präsident wird im Verhinderungsfall vom Vizepräsidenten und, wenn auch dieser verhindert ist, vom
rangältesten sonstigen in Wien anwesenden Mitglied vertreten; dies gilt auch, wenn die Stelle unbesetzt ist (`…Ausgefallen`
heißt: verhindert oder unbesetzt). `anwesende` sind die in Wien anwesenden Mitglieder.
@key p8/t1/satz2
@key p8/t1/satz3 -/
def leitender (praesidentAusgefallen vizepraesidentAusgefallen : Bool) (anwesende : List Mitglied) : Leitender :=
  if !praesidentAusgefallen then .praesident
  else if !vizepraesidentAusgefallen then .vizepraesident
  else
    match rangaeltestes anwesende with
    | some m => .sonstiges m
    | none => .nichtGeregelt

/-! ## Vollversammlung (§ 10) -/

/-- **§ 10 Abs 1 Satz 2:** Zur Beschlussfähigkeit ist die Anwesenheit von wenigstens zwei Dritteln der Mitglieder erforderlich.
@key p10/abs1/satz2 -/
def beschlussfaehig (mitglieder anwesende : Nat) : Bool := decide (2 * mitglieder ≤ 3 * anwesende)

/-- **§ 10 Abs 1 Satz 3:** In den Fällen des § 15 Abs 7 (Beratung und Abstimmung mit Mitteln der Telekommunikation oder im
Umlaufweg) müssen sich mehr als zwei Drittel der Mitglieder an der Beschlussfassung beteiligen.
@key p10/abs1/satz3 -/
def beschlussfaehigUmlauf (mitglieder beteiligte : Nat) : Bool := decide (2 * mitglieder < 3 * beteiligte)

/-- Die Aufgaben der Vollversammlung (§ 10 Abs 2): als Disziplinargericht (§ 7 Abs 2) und die Beschlussfassung über Dreiervorschläge,
Geschäftsverteilung, Geschäftsordnung und Tätigkeitsbericht.
@key p10/abs2/satz1
@key p10/abs2/z1
@key p10/abs2/z2
@key p10/abs2/z3
@key p10/abs2/z4 -/
inductive Aufgabe where
  /-- Disziplinargericht (§ 7 Abs 2, nicht Teil der Aufzählung in Z 1 bis 4). -/
  | disziplinargericht
  /-- Die Dreiervorschläge für die Ernennung von Mitgliedern (Z 1). -/
  | dreiervorschlag
  /-- Die Geschäftsverteilung (Z 2, § 11). -/
  | geschaeftsverteilung
  /-- Die Geschäftsordnung (Z 3, § 19). -/
  | geschaeftsordnung
  /-- Der Tätigkeitsbericht (Z 4, § 20). -/
  | taetigkeitsbericht
  deriving DecidableEq, Repr

/-- Gehört die Aufgabe zu den Angelegenheiten nach § 10 Abs 2 Z 1 bis 4 (nicht das Disziplinargericht)? -/
def Aufgabe.inZ1bis4 : Aufgabe → Bool
  | .disziplinargericht => false
  | _ => true

/-! ## Senate (§ 11) -/

/-- Die Senate des Verwaltungsgerichtshofes. -/
inductive Senat where
  /-- Der Fünfersenat (§ 11 Abs 1). -/
  | fuenfer
  /-- Der Strafsenat in Verwaltungsstrafsachen (§ 11 Abs 1). -/
  | strafsenat
  /-- Der Dreiersenat (§ 12 Abs 1). -/
  | dreier
  /-- Der verstärkte Senat: Fünfersenat und vier weitere Mitglieder (§ 13 Abs 1). -/
  | verstaerkt
  deriving DecidableEq, Repr

/-- Die Zahl der Mitglieder: Fünfersenat fünf, Strafsenat und Dreiersenat drei, verstärkter Senat neun (fünf und vier weitere). -/
def Senat.mitglieder : Senat → Nat
  | .fuenfer => 5
  | .strafsenat => 3
  | .dreier => 3
  | .verstaerkt => 9

/-- **§ 11 Abs 1 Satz 1:** Die Senate bestehen in der Regel aus fünf Mitgliedern (Fünfersenat), in Verwaltungsstrafsachen aus
drei Mitgliedern (Strafsenat); eines führt den Vorsitz, ein anderes erstattet Bericht.
@key p11/abs1/satz1 -/
def regelsenat (verwaltungsstrafsache : Bool) : Senat :=
  if verwaltungsstrafsache then .strafsenat else .fuenfer

/-- **§ 11 Abs 2 Satz 1:** Vor Ablauf jedes Jahres hat die Vollversammlung für die Dauer des nächsten Jahres die Senate zu
besetzen und die Geschäfte zu verteilen: Der Beschluss für das Jahr `fuerJahr` ist fristgerecht, wenn er spätestens am 31.
Dezember des Vorjahres gefasst wird.
@key p11/abs2/satz1 -/
def geschaeftsverteilungFristgerecht (fuerJahr : Nat) (beschluss : Datum) : Bool :=
  Datum.le beschluss ⟨fuerJahr - 1, 12, 31⟩

/-- **§ 11 Abs 3:** Ist ein Mitglied eines Senates verhindert, verfügt der Präsident, soweit dies für den ordnungsgemäßen
Geschäftsgang notwendig ist, den Eintritt des in der Geschäftsverteilung vorgesehenen Ersatzmitgliedes. Ohne Verhinderung
verfügt er nichts (`nein`); die Notwendigkeit ist eine Wertung.
@key p11/abs3 -/
def ersatzmitgliedEintritt (mitgliedVerhindert : Bool) (notwendig : Wertung) : Wertung :=
  if mitgliedVerhindert then notwendig else .nein

/-- **§ 11 Abs 4:** Die Vollversammlung kann für den Rest des Jahres, soweit dies für den ordnungsgemäßen Geschäftsgang notwendig
ist, die Geschäftsverteilung ändern, wenn Veränderungen im Personalstand eingetreten sind oder dies wegen Überbelastung eines
Senates oder einzelner Mitglieder notwendig ist. Veränderung des Personalstandes ist eine Tatsache, Überbelastung und
Notwendigkeit sind Wertungen.
@key p11/abs4 -/
def geschaeftsverteilungAenderbar (personalstandVeraendert : Bool) (ueberbelastung notwendig : Wertung) : Wertung :=
  Wertung.und (Wertung.oder (Wertung.ofBool personalstandVeraendert) ueberbelastung) notwendig

/-! ## Dreiersenat, Fünfersenat und Strafsenat (§ 12) -/

/-- Die Gegenstände, die § 12 Abs 1 dem Dreiersenat zuweist (Z 1 lit a bis g), und die Anträge der Z 2.
@key p12/abs1/satz1
@key p12/abs1/z1/lita
@key p12/abs1/z1/litb
@key p12/abs1/z1/litc
@key p12/abs1/z1/litd
@key p12/abs1/z1/lite
@key p12/abs1/z1/litf
@key p12/abs1/z1/litg
@key p12/abs1/z2 -/
inductive Gegenstand where
  /-- Zurückweisung einer Revision oder eines Antrags, die nicht durch den Berichter zu erledigen sind (lit a; § 14 Abs 2). -/
  | zurueckweisung (durchBerichterZuErledigen : Bool)
  /-- Einstellung des Verfahrens (lit b). -/
  | einstellung
  /-- Fristsetzungsantrag (lit c). -/
  | fristsetzungsantrag
  /-- Antrag auf Wiederaufnahme; `dreierAbgeschlossen`: das Verfahren wurde durch den Dreiersenat abgeschlossen (lit d). -/
  | wiederaufnahme (dreierAbgeschlossen : Bool)
  /-- Antrag auf Wiedereinsetzung; `keinVerfahrenOderDreier`: noch kein Verfahren anhängig oder durch den Dreiersenat abgeschlossen
  (lit e). -/
  | wiedereinsetzung (keinVerfahrenOderDreier : Bool)
  /-- Antrag auf Aufwandersatz, der erst nach Abschluss des Verfahrens gestellt wird (lit f). -/
  | aufwandersatzNachAbschluss
  /-- Einwendungen gegen den Anspruch aus einem Erkenntnis oder Beschluss; `erstNachTitel`: die Tatsachen sind erst nach Entstehen
  des Exekutionstitels eingetreten (lit g). -/
  | einwendungen (erstNachTitel : Bool)
  /-- Revisionen und Anträge mit besonders einfacher oder klargestellter Rechtsfrage: nur auf Antrag des Vorsitzenden oder des
  Berichters (Z 2); `einfach` ist die Wertung der Rechtsfrage. -/
  | einfacheRechtsfrage (antragVorsitzenderOderBerichter : Bool) (einfach : Wertung)
  /-- Alle anderen Gegenstände. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 12 Abs 1:** Ob der Dreiersenat für den Gegenstand zuständig ist: `ja` für die Gegenstände der Z 1, wenn ihre Bedingung
vorliegt; für die einfache Rechtsfrage (Z 2) nur auf Antrag und nach der Wertung; `nein` ohne Antrag und für andere Gegenstände,
wenn die Bedingung fehlt (feststehend schlägt offen).
@key p12/abs1/z1/lita
@key p12/abs1/z1/litb
@key p12/abs1/z1/litc
@key p12/abs1/z1/litd
@key p12/abs1/z1/lite
@key p12/abs1/z1/litf
@key p12/abs1/z1/litg
@key p12/abs1/z2 -/
def dreierZustaendig : Gegenstand → Wertung
  | .zurueckweisung durchBerichter => Wertung.ofBool (!durchBerichter)
  | .einstellung => .ja
  | .fristsetzungsantrag => .ja
  | .wiederaufnahme d => Wertung.ofBool d
  | .wiedereinsetzung d => Wertung.ofBool d
  | .aufwandersatzNachAbschluss => .ja
  | .einwendungen e => Wertung.ofBool e
  | .einfacheRechtsfrage antrag einfach => if antrag then einfach else .nein
  | .sonstiger => .nein

/-- Der Ausgang der Frage, welcher Senat entscheidet: ein Senat oder offen. -/
inductive Zustaendigkeit where
  /-- Es entscheidet dieser Senat. -/
  | senat (s : Senat)
  /-- Es hängt von einer offenen Wertung ab (Z 2). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 12 Abs 2 und 3 und § 11 Abs 1:** Wurde über die Revision oder den Antrag bereits im Fünfersenat beraten, bleibt dieser
zuständig, auch in Verwaltungsstrafsachen und in den Fällen des Abs 1 (Abs 3). Beschließt der Dreiersenat oder der Strafsenat die
Fortsetzung im Fünfersenat, entscheidet dieser (Abs 2). Sonst entscheidet in Verwaltungsstrafsachen der Strafsenat und im
Übrigen der Dreiersenat, wenn Abs 1 zutrifft, sonst der Fünfersenat; ist Abs 1 offen, bleibt es offen.
@key p12/abs2
@key p12/abs3 -/
def zustaendigerSenat (g : Gegenstand) (verwaltungsstrafsache bereitsImFuenfersenatBeraten fortsetzungBeschlossen : Bool) :
    Zustaendigkeit :=
  if bereitsImFuenfersenatBeraten then .senat .fuenfer
  else if fortsetzungBeschlossen then .senat .fuenfer
  else if verwaltungsstrafsache then .senat .strafsenat
  else
    match dreierZustaendig g with
    | .ja => .senat .dreier
    | .nein => .senat .fuenfer
    | .offen => .offen

/-! ## Beispiele und Sätze -/

/-- Vertretung: Alle Ausgänge. Der Präsident leitet, sonst der Vizepräsident, sonst das rangälteste sonstige anwesende Mitglied
(der Senatspräsident geht dem Rat vor, auch wenn der Rat früher ernannt wurde); sind keine sonstigen Mitglieder da, ist es nicht
geregelt. -/
theorem leitender_beispiele :
    let sp : Mitglied := ⟨.senatspraesident, ⟨2020, 1, 1⟩, ⟨2010, 1, 1⟩, ⟨1960, 5, 5⟩⟩
    let r : Mitglied := ⟨.rat, ⟨2010, 1, 1⟩, ⟨2010, 1, 1⟩, ⟨1950, 5, 5⟩⟩
    let v : Mitglied := ⟨.vizepraesident, ⟨2018, 1, 1⟩, ⟨2000, 1, 1⟩, ⟨1955, 5, 5⟩⟩
    leitender false false [sp, r] = .praesident ∧ leitender true false [sp, r] = .vizepraesident ∧
    leitender true true [r, sp] = .sonstiges sp ∧ leitender true true [sp, r] = .sonstiges sp ∧
    leitender true true [v] = .nichtGeregelt ∧ leitender true true [] = .nichtGeregelt := by
  decide

/-- Der Präsident leitet, wenn er nicht ausgefallen ist, gleichgültig, wer sonst da ist. -/
theorem praesident_leitet (v : Bool) (ms : List Mitglied) : leitender false v ms = .praesident := by
  simp [leitender]

/-- Ist der Vizepräsident nicht ausgefallen, übernimmt er bei Ausfall des Präsidenten, gleichgültig, wer sonst da ist. -/
theorem vizepraesident_vertritt (ms : List Mitglied) : leitender true false ms = .vizepraesident := by
  simp [leitender]

/-- Beschlussfähigkeit der Vollversammlung (neun Mitglieder): sechs Anwesende genügen, fünf nicht; im Umlauf genügen sechs nicht,
sieben schon (mehr als zwei Drittel). -/
theorem beschlussfaehig_grenzen :
    beschlussfaehig 9 6 = true ∧ beschlussfaehig 9 5 = false ∧
    beschlussfaehigUmlauf 9 6 = false ∧ beschlussfaehigUmlauf 9 7 = true ∧
    beschlussfaehig 10 7 = true ∧ beschlussfaehig 10 6 = false := by
  decide

/-- Wer im Umlauf beschlussfähig ist, ist auch bei Anwesenheit beschlussfähig (mehr als zwei Drittel sind mindestens zwei
Drittel). -/
theorem umlauf_staerker (m b : Nat) (h : beschlussfaehigUmlauf m b = true) : beschlussfaehig m b = true := by
  unfold beschlussfaehigUmlauf at h
  unfold beschlussfaehig
  simp only [decide_eq_true_eq] at *
  omega

/-- Senatsgrößen und Regelsenat. -/
theorem senate_beispiele :
    Senat.fuenfer.mitglieder = 5 ∧ Senat.strafsenat.mitglieder = 3 ∧ Senat.dreier.mitglieder = 3 ∧
    Senat.verstaerkt.mitglieder = Senat.fuenfer.mitglieder + 4 ∧
    regelsenat true = .strafsenat ∧ regelsenat false = .fuenfer := by
  decide

/-- Geschäftsverteilung für 2027: Beschluss am 31. 12. 2026 noch fristgerecht, am 1. 1. 2027 nicht mehr. -/
theorem geschaeftsverteilung_grenzen :
    geschaeftsverteilungFristgerecht 2027 ⟨2026, 12, 31⟩ = true ∧ geschaeftsverteilungFristgerecht 2027 ⟨2026, 12, 30⟩ = true ∧
    geschaeftsverteilungFristgerecht 2027 ⟨2027, 1, 1⟩ = false := by
  decide

/-- Ersatzmitglied: nur bei Verhinderung, dann entscheidet die Notwendigkeit (alle Ausgänge). -/
theorem ersatzmitglied_beispiele :
    ersatzmitgliedEintritt true .ja = .ja ∧ ersatzmitgliedEintritt true .nein = .nein ∧ ersatzmitgliedEintritt true .offen = .offen ∧
    ersatzmitgliedEintritt false .ja = .nein ∧ ersatzmitgliedEintritt false .offen = .nein := by
  decide

/-- Änderung der Geschäftsverteilung: Voraussetzung (Personalstand oder Überbelastung) und Notwendigkeit; ohne Voraussetzung
steht fest, dass die Änderung nicht möglich ist; ein veränderter Personalstand genügt trotz offener Überbelastung. -/
theorem aenderung_beispiele :
    geschaeftsverteilungAenderbar true .nein .ja = .ja ∧ geschaeftsverteilungAenderbar true .offen .ja = .ja ∧
    geschaeftsverteilungAenderbar false .ja .ja = .ja ∧ geschaeftsverteilungAenderbar false .nein .ja = .nein ∧
    geschaeftsverteilungAenderbar false .offen .ja = .offen ∧ geschaeftsverteilungAenderbar true .nein .nein = .nein ∧
    geschaeftsverteilungAenderbar true .nein .offen = .offen := by
  decide

/-- Alle Gegenstände der Z 1 mit beiden Seiten ihrer Bedingung und die einfache Rechtsfrage. -/
theorem dreierZustaendig_beispiele :
    dreierZustaendig (.zurueckweisung false) = .ja ∧ dreierZustaendig (.zurueckweisung true) = .nein ∧
    dreierZustaendig .einstellung = .ja ∧ dreierZustaendig .fristsetzungsantrag = .ja ∧
    dreierZustaendig (.wiederaufnahme true) = .ja ∧ dreierZustaendig (.wiederaufnahme false) = .nein ∧
    dreierZustaendig (.wiedereinsetzung true) = .ja ∧ dreierZustaendig (.wiedereinsetzung false) = .nein ∧
    dreierZustaendig .aufwandersatzNachAbschluss = .ja ∧
    dreierZustaendig (.einwendungen true) = .ja ∧ dreierZustaendig (.einwendungen false) = .nein ∧
    dreierZustaendig (.einfacheRechtsfrage true .ja) = .ja ∧ dreierZustaendig (.einfacheRechtsfrage true .nein) = .nein ∧
    dreierZustaendig (.einfacheRechtsfrage true .offen) = .offen ∧ dreierZustaendig .sonstiger = .nein := by
  decide

/-- Ohne Antrag des Vorsitzenden oder des Berichters greift Z 2 nicht, auch wenn die Rechtsfrage offen oder einfach ist
(feststehend schlägt offen). -/
theorem dreierZustaendig_ohne_antrag (w : Wertung) : dreierZustaendig (.einfacheRechtsfrage false w) = .nein := by
  rfl

/-- Zuständigkeit: Alle Senate und der offene Ausgang kommen vor. -/
theorem zustaendigerSenat_beispiele :
    zustaendigerSenat .einstellung false false false = .senat .dreier ∧
    zustaendigerSenat .sonstiger false false false = .senat .fuenfer ∧
    zustaendigerSenat .einstellung true false false = .senat .strafsenat ∧
    zustaendigerSenat .einstellung false false true = .senat .fuenfer ∧
    zustaendigerSenat (.einfacheRechtsfrage true .offen) false false false = .offen ∧
    zustaendigerSenat (.einfacheRechtsfrage true .ja) false false false = .senat .dreier := by
  decide

/-- Im Strafsenat und im Dreiersenat zugleich (der Dreiersenat bleibt in Verwaltungsstrafsachen ausgeschlossen): In
Verwaltungsstrafsachen entscheidet nie der Dreiersenat. -/
theorem dreier_nie_in_verwaltungsstrafsache (g : Gegenstand) (b f : Bool) :
    zustaendigerSenat g true b f ≠ .senat .dreier := by
  unfold zustaendigerSenat
  cases b <;> cases f <;> simp

/-- Wurde schon im Fünfersenat beraten, bleibt er zuständig (Abs 3), in jedem Fall. -/
theorem beraten_bleibt_fuenfer (g : Gegenstand) (v f : Bool) : zustaendigerSenat g v true f = .senat .fuenfer := by
  simp [zustaendigerSenat]

/-- Die Fortsetzung im Fünfersenat (Abs 2) setzt sich gegen Strafsenat und Dreiersenat durch. -/
theorem fortsetzung_fuenfer (g : Gegenstand) (v : Bool) : zustaendigerSenat g v false true = .senat .fuenfer := by
  simp [zustaendigerSenat]

/-- Die Aufgaben der Vollversammlung nach Z 1 bis 4 sind alle außer dem Disziplinargericht. -/
theorem aufgaben_beispiele :
    Aufgabe.dreiervorschlag.inZ1bis4 = true ∧ Aufgabe.geschaeftsverteilung.inZ1bis4 = true ∧
    Aufgabe.geschaeftsordnung.inZ1bis4 = true ∧ Aufgabe.taetigkeitsbericht.inZ1bis4 = true ∧
    Aufgabe.disziplinargericht.inZ1bis4 = false := by
  decide

end AustrianLawLean.VwGG.Leitung
