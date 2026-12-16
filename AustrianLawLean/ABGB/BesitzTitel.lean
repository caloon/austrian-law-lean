import AustrianLawLean.Grundlagen.Wertung

/-!
# Besitz: Titel, Inhaber und Vermutung des Titels (§§ 317 bis 325 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Besitze“, Abschnitt über den rechtmäßigen Besitz: § 317 (`NOR12018043`), § 318 (`NOR12018044`), § 319 (`NOR12018045`), § 320 (`NOR12018046`), § 321 (`NOR12018047`), § 322 (`NOR12018048`), § 323 (`NOR12018049`), § 324 (`NOR12018050`), § 325 (`NOR12018051`). Die Redlichkeit (§§ 326 bis 328, 337) steht im Modul `BesitzRedlichkeit`, die Rechte des Besitzers (§§ 329 bis 336, 338) in `BesitzerRechte`, der Besitzschutz (§§ 339 bis 348) in `Besitzschutz`, das Ende des Besitzes (§§ 349 bis 352) in `BesitzEnde` (alle vier im selben Paket). Der unechte Besitz (§§ 345, 346) steht in `UnechterBesitz`. Alle Verweise auf diese Module sind nur Text, kein `import`.

Zitate:
* **§ 317 ABGB:** „Der Titel liegt bey freystehenden Sachen in der angebornen Freyheit zu Handlungen, wodurch die Rechte Anderer nicht verletzt werden; bey andern in dem Willen des vorigen Besitzers, oder in dem Ausspruche des Richters, oder endlich in dem Gesetze, wodurch jemanden das Recht zum Besitze ertheilet wird.“
* **§ 318 ABGB:** „Dem Inhaber, der eine Sache nicht in seinem, sondern im Nahmen eines Andern inne hat, kommt noch kein Rechtsgrund zur Besitznahme dieser Sache zu.“
* **§ 319 ABGB:** „Der Inhaber einer Sache ist nicht berechtigt, den Grund seiner Gewahrsame eigenmächtig zu verwechseln, und sich dadurch eines Titels anzumaßen; wohl aber kann derjenige, welcher bisher eine Sache in eigenem Nahmen rechtmäßig besaß, das Besitzrecht einem Andern überlassen und sie künftig in dessen Nahmen inne haben.“
* **§ 320 ABGB:** „Durch einen gültigen Titel erhält man nur das Recht zum Besitze einer Sache, nicht den Besitz selbst. Wer nur das Recht zum Besitze hat, darf sich im Verweigerungsfalle nicht eigenmächtig in den Besitz setzen; er muß ihn von dem ordentlichen Richter mit Anführung seines Titels im Wege Rechtens fordern.“
* **§ 321 ABGB:** „Wo so genannte Landtafeln, Stadt- oder Grundbücher, oder andere dergleichen öffentliche Register eingeführt sind, wird der rechtmäßige Besitz eines dinglichen Rechtes auf unbewegliche Sachen nur durch die ordentliche Eintragung in diese öffentlichen Bücher erlangt.“
* **§ 322 ABGB:** „Ist eine bewegliche Sache nach und nach mehreren Personen übergeben worden; so gebühret das Besitzrecht derjenigen, welche sie in ihrer Macht hat. Ist aber die Sache unbeweglich, und sind öffentliche Bücher eingeführt, so steht das Besitzrecht ausschließlich demjenigen zu, welcher als Besitzer derselben eingeschrieben ist.“
* **§ 323 ABGB:** „Der Besitzer einer Sache hat die rechtliche Vermuthung eines gültigen Titels für sich; er kann also zur Angabe desselben nicht aufgefordert werden.“
* **§ 324 ABGB:** „Diese Aufforderung findet auch dann noch nicht Statt, wenn jemand behauptet, daß der Besitz seines Gegners mit andern rechtlichen Vermuthungen, z. B. mit der Freyheit des Eigenthumes, sich nicht vereinbaren lasse. In solchen Fällen muß der behauptende Gegner vor dem ordentlichen Richter klagen, und sein vermeintliches stärkeres Recht darthun. Im Zweifel gebührt dem Besitzer der Vorzug.“
* **§ 325 ABGB:** „In wie fern der Besitzer einer Sache, deren Verkehr verbothen; oder die entwendet zu seyn scheint, den Titel seines Besitzes anzuzeigen verbunden sey, darüber entscheiden die Straf- und politischen Gesetze.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Wortlaute der Paragraphen sind seit 1812 unverändert; die Überschriften im RIS stehen vor dem Paragraphen und sind nicht zitiert.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 317 (2 Treffer), § 318 (0), § 319 (6), § 320 (3), § 321 (5), § 322 (1), § 323 (9), § 324 (4), § 325 (0), jeweils alle gelesen. Nicht abgefragt: VwGH und VfGH. Die Rechtssätze, die nur auf andere Normen bauen (Familienbonus Plus unter § 321, Werkskanal unter § 323, Strafverfahren RS0010163), sind nicht verwertet. Rechtssätze, im Wortlaut zitiert:
* **§ 317, OGH RS0010147** (`ECLI:AT:OGH0002:1991:RS0010147`): »Aus der jedermann zustehenden Befugnis, sich herrenlose Sachen zuzueignen, erwächst kein subjektives Recht, andere Personen, die sich auf eben diese Freiheit berufen, an der Zueignung auszuschließen.« **RS0002899** (`ECLI:AT:OGH0002:1992:RS0002899`): »Wurde dem Ersteher keine einstweilige Verwaltung eingeräumt, konnte er einem Dritten, mit dem er einen Kaufvertrag abschloß, keinen Besitz übertragen.« (zu § 317 und § 320, ein Fall aus der Zwangsversteigerung; nicht modelliert).
* **§ 319, OGH RS0010151** (`ECLI:AT:OGH0002:1984:RS0010151`): »Durch § 319 ABGB wird angeordnet, daß der bloß einseitige, nach außen hin nicht in Erscheinung tretende Willensentschluß des bisherigen Inhabers diesen nicht zum Besitzer macht. Ändert der bisherige Inhaber die Gewahrsame in einer Weise, die auch zu originärem Besitzerwerb ausreicht, entsteht allerdings - wenn auch fehlerhafter - Besitz.« **RS0010149** (`ECLI:AT:OGH0002:1953:RS0010149`): »§ 319 ABGB enthält zur Frage des Aufwandersatzes keine Vorschrift. Derjenige, der sich durch den Wechsel seines Besitzgrundes eines Besitztitel anmaßt, ist vielmehr in dieser Richtung so wie jeder andere unredliche Besitzer zu behandeln.« **RS0010145** (neun Entscheidungen, zuletzt 1Ob130/25m): »Die ‚Besitzergreifungshandlungen‘ bestimmen den Inhalt des Besitzes und damit jenen des zu ersitzenden Rechtes.« (Ersitzung, steht in den Ersitzungsmodulen; nicht modelliert). **RS0010152** (sieben Entscheidungen, zuletzt 1Ob229/16g) zur Übergabe bei gemeinsamem Haushalt (»Es genügt die einverständliche Erklärung, dass einer der Mitinhaber (Mitbenützer) Eigentümer sein soll«), **RS0010148** und **RS0010150** (Pächter; Inventar): nicht modelliert.
* **§ 320, OGH RS0010153** (`ECLI:AT:OGH0002:1975:RS0010153`): »Der Titel gibt grundsätzlich auch den Anspruch des Erwerbers auf Einräumung des Besitzes, also auf Übergabe der Liegenschaft.« **RS0010154** (Archiv, Schenkung und Übergabe): nicht verwertet.
* **§ 321, OGH RS0010155** (`ECLI:AT:OGH0002:1989:RS0010155`): »Gegenstand des § 321 ABGB ist jedoch nicht der Erwerb des Besitzes, sondern dessen Qualifikation durch den Titel des Erwerbes.« **RS0010111** (`ECLI:AT:OGH0002:1952:RS0010111`, zu §§ 309, 321, 339, 372): »Der Tabularbesitzer als solcher hat keine Besitzrechte, keiner Besitzklage, kein Recht des Selbstschutzes und unterliegt im Besitzstreit gegen den Naturalbesitzer.«
* **§ 322, OGH RS0010156** (`ECLI:AT:OGH0002:1951:RS0010156`): ein Fall zum Superädifikat und zum Eigentum am Material; § 322 betrifft dort die Reihenfolge von Verkäufen, nicht die Gewahrsame. Nicht modelliert.
* **§ 323, OGH RS0010160** (`ECLI:AT:OGH0002:1953:RS0010160`): »Der Kläger hat nur die Anmassung der Servitut zu beweisen, wogegen der Beweis, die Servitut erworben oder wenigstens als dingliches Recht besessen zu haben, dem Beklagten obliegt. Als Besitzer iS des § 323 ABGB kann bei unbeweglichen Sachen wohl nur der Tabularbesitzer in Frage kommen.« **RS0101794** (`ECLI:AT:OGH0002:1996:RS0101794`): »[…] doch begründet die Tatsache der Eintragung gemäß § 323 ABGB immerhin die Vermutung des Rechts. Die Beweislast dafür, daß die Eintragung des von der Beklagten beanspruchten Wegerechts auf keinem gültigen Rechtstitel beruht, trifft daher die Kläger.« **RS0010159**: »Jener Besitzer, der der Eigentumsvindikation des früheren Besitzers die Einwendung des später erworbenen Eigentums entgegensetzen will, hat den Beweis seines Eigentums und daher insbesondere der Rechtmäßigkeit seines Besitzes zu führen.«
* **§ 324, OGH RS0010162** (`ECLI:AT:OGH0002:1990:RS0010162`): »§ 324 ABGB wendet den Gedanken des § 323 ABGB, daß der Besitzer einer Sache die rechtliche Vermutung eines gültigen Titels für sich habe, auf den Rechtsbesitz an. Der nach § 523 ABGB klagende Eigentümer hat daher den Nichtbestand des tatsächlich ausgeübten Rechtes nachzuweisen.« **RS0010164** (16 Entscheidungen, zuletzt 1Ob83/25z): »Bei der Negatorienklage hat der Kläger zunächst sein Eigentum darzutun. Beruft sich hingegen der Beklagte auf ein Recht zum Eingriff (zB eine Dienstbarkeit), so muss er dessen Bestehen und nicht der Kläger den Nichtbestand des Rechtes beweisen […]. Diese Beweislastregel erfährt allerdings dann eine Einschränkung, wenn sich der Beklagte im Besitze eines Eingriffsrechtes befindet. In diesem Falle hat der Kläger den Nichtbestand des Eingriffsrechtes zu beweisen […]. Für den Besitz eines Eingriffsrechtes reicht aber der physische Rechtsbesitz nicht aus, sondern ist die grundbücherliche Eintragung (Tabularbesitz) erforderlich. Ist dies nicht der Fall, so hat der Beklagte das Bestehen des Eingriffsrechtes zu beweisen […].« **RS0010165**: »Befindet sich die Beklagte im Besitz der Servitut, so hat der Kläger die Einschränkung des Servitutsrechtes zu beweisen.« **RS0010157** (`ECLI:AT:OGH0002:1959:RS0010157`): »Die in den §§ 323, 324 ABGB aufgestellte Vermutung zu Gunsten des Rechtsbesitzes dringt gegenüber der Vermutung der Freiheit des Eigentums nicht durch, wenn bloß ein faktischer Zustand, aber kein Rechtsbesitz dargetan ist […].«
* **§§ 318, 325:** keine Rechtssätze zur Norm gefunden.

## Spannungen

### Vermutung für den Besitzer des Eingriffsrechts: tatsächliche Ausübung oder Tabularbesitz?
**Art:** Einschränkung

**Wortlaut:** § 324 „Im Zweifel gebührt dem Besitzer der Vorzug.“ und § 323 „Der Besitzer einer Sache hat die rechtliche Vermuthung eines gültigen Titels für sich“ (`NOR12018050`, `NOR12018049`). Der Wortlaut unterscheidet nicht nach der Art des Besitzes.

**Rechtsprechung:** OGH RS0010162: »Der nach § 523 ABGB klagende Eigentümer hat daher den Nichtbestand des tatsächlich ausgeübten Rechtes nachzuweisen.« Dagegen RS0010164: »Für den Besitz eines Eingriffsrechtes reicht aber der physische Rechtsbesitz nicht aus, sondern ist die grundbücherliche Eintragung (Tabularbesitz) erforderlich.« Ähnlich RS0010160: »Als Besitzer iS des § 323 ABGB kann bei unbeweglichen Sachen wohl nur der Tabularbesitzer in Frage kommen.«

**Modell:** `beweislastEingriffsrecht` hat zwei Lesarten (`LesartRechtsbesitz`): `tatsaechlicheAusuebung` (Wortlaut und RS0010162) und `tabularbesitz` (RS0010164, RS0010160). Sie gehen genau dann auseinander, wenn Ausübung und Eintragung nicht zusammenfallen: das Recht wird ausgeübt, ist aber nicht eingetragen (`beispiel_ausgeuebt_nicht_eingetragen`), oder es ist eingetragen, wird aber nicht ausgeübt (`lesarten_weichen_ab_gdw`). Das Modell entscheidet nicht, welche gilt; beide Rechtssätze stehen im RIS nebeneinander.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 321 sagt, der rechtmäßige Besitz werde „nur“ durch die Eintragung erlangt; ob die Eintragung auch genügt, sagt der Wortlaut nicht (das Modell gibt nur die Notwendigkeit aus: `steht321Entgegen`). RS0010155 liest die Norm als Qualifikation des Besitzes durch den Titel, nicht als Regel über den Erwerb des Besitzes.
* § 322 spricht vom „Besitzrecht“ des Eingetragenen; RS0010111 sagt, der Tabularbesitzer habe keine Besitzklage und unterliege im Besitzstreit dem Naturalbesitzer. Ob beides dieselbe Frage betrifft (Recht zum Besitz oder Schutz des Besitzes), geht aus dem Wortlaut nicht hervor; das Modell behandelt nur das Besitzrecht (`besitzrecht322`) und verweist für den Schutz auf `Besitzschutz`.
* § 322 regelt bei unbeweglichen Sachen ohne eingeführte Bücher nichts; das Modell gibt dort `offen` (`besitzrecht_ohne_buecher_offen`).
* § 319 sagt nicht, was der Inhaber ist, der die Gewahrsame in einer zum originären Erwerb genügenden Weise ändert; nach RS0010151 entsteht „fehlerhafter“ Besitz, nach RS0010149 ist er wie ein unredlicher Besitzer zu behandeln. Das Modell gibt `fehlerhafterBesitzer` aus.

## Befunde

* **§ 317 (`titelMoeglich`, `freiheit_nur_bei_freistehenden`, `freistehend_ohne_zweiten_titel`):** Bei freistehenden Sachen liegt der Titel in der angeborenen Freiheit, bei anderen in einem der drei Gründe (Wille des vorigen Besitzers, Richterspruch, Gesetz), nie in der Freiheit.
* **§§ 318, 319 (`nachVorgang`, `entschluss_aendert_nichts`, `gewahrsamsaenderung_macht_fehlerhaft`, `ueberlassung_nur_rechtmaessiger`):** Der Inhaber wird durch einen bloßen Entschluss nicht Besitzer; der Besitzer in eigenem Namen kann sein Besitzrecht überlassen und wird dann Inhaber; Anderen (Inhaber, fehlerhaften Besitzern) steht dieser Weg nach dem Wortlaut nicht offen.
* **§ 320 (`weg320`, `nie_eigenmaechtig`, `besitzNachTitel`, `titel_gibt_keinen_besitz`):** Der Titel gibt kein Besitz; im Verweigerungsfall bleibt nur die gerichtliche Forderung, nie die Eigenmacht.
* **§ 321 (`steht321Entgegen`, `eintragung_noetig`):** Wo Bücher eingeführt sind, scheitert der rechtmäßige Besitz eines dinglichen Rechts an Unbeweglichem ohne Eintragung; sonst steht § 321 nicht entgegen.
* **§ 322 (`besitzrecht322`, `bewegliche_macht_entscheidet`, `buch_ausschliesslich`):** Bewegliche Sache: Besitzrecht hat, wer sie in der Macht hat; unbewegliche mit Büchern: ausschließlich der Eingetragene.
* **§§ 323, 324 (`titelstand`, `darfZurAngabeAufgefordertWerden`, `beweislastEingriffsrecht`, `besitzer_nicht_aufzufordern`, `lesarten_weichen_ab_gdw`):** Vermutung des gültigen Titels für den Besitzer, keine Aufforderung zur Angabe, der Gegner muss sein stärkeres Recht darlegen; die Beweislast beim Eingriffsrecht hängt von der Lesart des Rechtsbesitzes ab.

**Annahmen:** Alle Eingaben sind Tatsachen des Falles (Pflichtfelder, keine Voreinstellungen); was „freistehend“, „Inhaber“, „in der Macht haben“ und „eingeschrieben“ bedeutet, entscheidet das Modell nicht. Eine Wertung enthält nur `besitzrecht322` und `darfZurAngabeAufgefordertWerden` (mit `offen` für nicht geregelte Fälle).

## Nicht modelliert

* **§ 325:** Verweis auf die Straf- und politischen Gesetze (Verkehrsverbot, entwendete Sache). Eine Rechenregel gibt der Text nicht, er verweist nur; der Paragraph ist zitiert und zählt als erfasst.
* Der Besitzbegriff (§§ 309 ff), die Übergabearten (§§ 426 ff), die Ersitzung (§§ 1460 ff, Module `Ersitzung…`), die Besitzklage (§ 339, `Besitzschutz`), die Redlichkeit (`BesitzRedlichkeit`) und das Verfahren der Räumung oder Herausgabeklage nach § 320 (Frist, Zuständigkeit).
* Das Grundbuchsverfahren (GBG) und die einstweilige Verwaltung bei der Zwangsversteigerung (RS0002899).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 317 bis 325 ABGB, OGH RS0010151, RS0010155, RS0010162, RS0010164, RS0010160 | `titelMoeglich`, `ueberlassung_nur_rechtmaessiger`, `nie_eigenmaechtig`, `eintragung_noetig`, `buch_ausschliesslich`, `lesarten_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.BesitzTitel

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 317: Wo der Titel liegt -/

/-- Die Quellen eines Titels nach § 317 ABGB. -/
inductive Titelquelle where
  /-- „in der angebornen Freyheit zu Handlungen, wodurch die Rechte Anderer nicht verletzt werden“ (nur bei freistehenden Sachen). -/
  | angeboreneFreiheit
  /-- „in dem Willen des vorigen Besitzers“. -/
  | willeDesVorigenBesitzers
  /-- „in dem Ausspruche des Richters“. -/
  | richterspruch
  /-- „in dem Gesetze, wodurch jemanden das Recht zum Besitze ertheilet wird“. -/
  | gesetz
  deriving DecidableEq, Repr

/-- § 317: Ob die Quelle `q` bei der Sache einen Titel tragen kann: bei freistehenden Sachen nur die angeborene Freiheit, bei anderen nur die drei übrigen Quellen. -/
def titelMoeglich (freistehend : Bool) (q : Titelquelle) : Bool :=
  match freistehend, q with
  | true, .angeboreneFreiheit => true
  | true, _ => false
  | false, .angeboreneFreiheit => false
  | false, _ => true

/-- **Befund (§ 317, RS0010147):** Die angeborene Freiheit trägt einen Titel genau bei freistehenden Sachen. -/
theorem freiheit_nur_bei_freistehenden (b : Bool) : titelMoeglich b .angeboreneFreiheit = b := by
  cases b <;> rfl

/-- **Befund (§ 317):** Bei freistehenden Sachen kommt keine der drei anderen Quellen als Titel in Betracht, bei anderen Sachen jede. -/
theorem freistehend_ohne_zweiten_titel (q : Titelquelle) (h : q ≠ .angeboreneFreiheit) :
    titelMoeglich true q = false ∧ titelMoeglich false q = true := by
  cases q <;> simp_all [titelMoeglich]

/-! ## §§ 318, 319: Inhaber und Wechsel des Besitzgrundes -/

/-- Die Stellung zur Sache: Inhaber im Namen eines Anderen, rechtmäßiger Besitzer in eigenem Namen oder (nach RS0010151) fehlerhafter Besitzer. -/
inductive Stellung where
  /-- § 318: hat die Sache „im Nahmen eines Andern inne“. -/
  | inhaber
  /-- besitzt „in eigenem Nahmen rechtmäßig“ (§ 319 Halbsatz 2). -/
  | rechtmaessigerBesitzer
  /-- RS0010151: „wenn auch fehlerhafter“ Besitz; nach RS0010149 wie ein unredlicher Besitzer zu behandeln. -/
  | fehlerhafterBesitzer
  deriving DecidableEq, Repr

/-- Was geschieht: ein bloßer Entschluss, eine Änderung der Gewahrsame wie bei originärem Besitzerwerb, oder die Überlassung des Besitzrechts an einen Anderen (§ 319). -/
inductive Vorgang where
  /-- Der bloß einseitige, nach außen nicht erscheinende Willensentschluss (RS0010151). -/
  | einseitigerEntschluss
  /-- Die Gewahrsame wird in einer Weise geändert, die auch zu originärem Besitzerwerb ausreicht (RS0010151). -/
  | gewahrsamsaenderung
  /-- Der bisherige Besitzer überlässt das Besitzrecht einem Anderen und hat die Sache künftig in dessen Namen inne (§ 319 nach dem Semikolon). -/
  | besitzrechtUeberlassen
  deriving DecidableEq, Repr

/-- § 319 mit RS0010151: Die neue Stellung nach dem Vorgang; `none`, wenn der Wortlaut den Vorgang für diese Stellung nicht vorsieht (Überlassung des Besitzrechts durch einen, der es nicht in eigenem Namen rechtmäßig innehat). -/
def nachVorgang (s : Stellung) (v : Vorgang) : Option Stellung :=
  match s, v with
  | .inhaber, .einseitigerEntschluss => some .inhaber
  | .inhaber, .gewahrsamsaenderung => some .fehlerhafterBesitzer
  | .inhaber, .besitzrechtUeberlassen => none
  | .rechtmaessigerBesitzer, .einseitigerEntschluss => some .rechtmaessigerBesitzer
  | .rechtmaessigerBesitzer, .gewahrsamsaenderung => some .rechtmaessigerBesitzer
  | .rechtmaessigerBesitzer, .besitzrechtUeberlassen => some .inhaber
  | .fehlerhafterBesitzer, .einseitigerEntschluss => some .fehlerhafterBesitzer
  | .fehlerhafterBesitzer, .gewahrsamsaenderung => some .fehlerhafterBesitzer
  | .fehlerhafterBesitzer, .besitzrechtUeberlassen => none

/-- **Befund (§ 319, RS0010151):** Ein bloßer Entschluss macht den Inhaber nicht zum Besitzer. -/
theorem entschluss_aendert_nichts (s : Stellung) : nachVorgang s .einseitigerEntschluss = some s := by
  cases s <;> rfl

/-- **Befund (§ 319, RS0010151):** Ändert der Inhaber die Gewahrsame wie bei originärem Erwerb, entsteht fehlerhafter, nicht rechtmäßiger Besitz (kein Titel: § 318). -/
theorem gewahrsamsaenderung_macht_fehlerhaft :
    nachVorgang .inhaber .gewahrsamsaenderung = some .fehlerhafterBesitzer ∧
    nachVorgang .inhaber .gewahrsamsaenderung ≠ some .rechtmaessigerBesitzer := by
  decide

/-- **Befund (§ 319 Halbsatz 2):** Nur wer in eigenem Namen rechtmäßig besitzt, kann das Besitzrecht überlassen und wird dadurch Inhaber; für den Inhaber und den fehlerhaften Besitzer sieht der Wortlaut es nicht vor. -/
theorem ueberlassung_nur_rechtmaessiger (s : Stellung) :
    nachVorgang s .besitzrechtUeberlassen = some .inhaber ↔ s = .rechtmaessigerBesitzer := by
  cases s <;> decide

/-! ## § 320: Titel und Besitz -/

/-- Wie ein Titelberechtigter zum Besitz kommt (§ 320). -/
inductive Weg where
  /-- Der Gegner gibt die Sache freiwillig her (kein Verweigerungsfall). -/
  | uebergabe
  /-- Im Verweigerungsfall: Forderung beim ordentlichen Richter unter Anführung des Titels. -/
  | gerichtlichFordern
  /-- Eigenmächtig in den Besitz setzen: dem Titelberechtigten nach § 320 Satz 2 untersagt. -/
  | eigenmaechtig
  deriving DecidableEq, Repr

/-- § 320 Satz 2: Der Weg zum Besitz für den, der nur das Recht zum Besitz hat; `verweigert`: Der Gegner verweigert die Übergabe. -/
def weg320 (verweigert : Bool) : Weg :=
  if verweigert then .gerichtlichFordern else .uebergabe

/-- **Befund (§ 320 Satz 2):** Der Titelberechtigte setzt sich nie eigenmächtig in den Besitz. -/
theorem nie_eigenmaechtig (verweigert : Bool) : weg320 verweigert ≠ .eigenmaechtig := by
  cases verweigert <;> decide

/-- **Befund (§ 320 Satz 2):** Im Verweigerungsfall führt nur die gerichtliche Forderung zum Ziel. -/
theorem verweigerung_gerichtlich : weg320 true = .gerichtlichFordern ∧ weg320 false = .uebergabe := ⟨rfl, rfl⟩

/-- § 320 Satz 1: Besitz nach dem Erwerb eines gültigen Titels; der Titel gibt „nur das Recht zum Besitze“, der Besitz ändert sich dadurch nicht. -/
def besitzNachTitel (besitzVorher : Bool) (_gueltigerTitel : Bool) : Bool := besitzVorher

/-- **Befund (§ 320 Satz 1):** Der Titel allein verschafft keinen Besitz (und nimmt keinen); der Besitz bleibt, wie er war. -/
theorem titel_gibt_keinen_besitz (b t : Bool) : besitzNachTitel b t = b := rfl

/-! ## § 321: Eintragung bei dinglichen Rechten an Liegenschaften -/

/-- § 321: Steht die Norm dem rechtmäßigen Besitz entgegen? Das ist der Fall, wenn öffentliche Bücher eingeführt sind (`buecher`), es um ein dingliches Recht an einer unbeweglichen Sache geht (`dinglichUnbeweglich`) und die Eintragung fehlt. Ist die Eintragung vorhanden, bleibt „nur“ die notwendige Bedingung erfüllt, mehr sagt § 321 nicht. -/
def steht321Entgegen (buecher dinglichUnbeweglich eingetragen : Bool) : Bool :=
  buecher && dinglichUnbeweglich && !eingetragen

/-- **Befund (§ 321):** Mit Büchern, dinglichem Recht an Unbeweglichem und ohne Eintragung steht § 321 dem rechtmäßigen Besitz entgegen; ohne Bücher oder bei anderen Sachen nie. -/
theorem eintragung_noetig (b d e : Bool) :
    steht321Entgegen b d e = true ↔ (b = true ∧ d = true ∧ e = false) := by
  cases b <;> cases d <;> cases e <;> decide

/-! ## § 322: Besitzrecht bei mehrfacher Übergabe -/

/-- Die Art der Sache für § 322. -/
inductive Sachart where
  /-- Bewegliche Sache. -/
  | beweglich
  /-- Unbewegliche Sache, bei der öffentliche Bücher eingeführt sind. -/
  | unbeweglichMitBuechern
  /-- Unbewegliche Sache ohne eingeführte Bücher (nicht geregelt). -/
  | unbeweglichOhneBuecher
  deriving DecidableEq, Repr

/-- Eine Person, der die Sache übergeben worden ist, mit den Tatsachen, auf die § 322 abstellt. -/
structure Bewerber where
  /-- Sie hat die Sache in ihrer Macht (§ 322 Satz 1). -/
  inMacht : Bool
  /-- Sie ist als Besitzer eingeschrieben (§ 322 Satz 2). -/
  eingeschrieben : Bool
  deriving DecidableEq, Repr

/-- § 322: Gebührt dem Bewerber das Besitzrecht? Bewegliche Sache: wer sie in der Macht hat; unbewegliche Sache mit Büchern: der Eingeschriebene; sonst nicht geregelt (`offen`). -/
def besitzrecht322 (art : Sachart) (b : Bewerber) : Wertung :=
  match art with
  | .beweglich => ofBool b.inMacht
  | .unbeweglichMitBuechern => ofBool b.eingeschrieben
  | .unbeweglichOhneBuecher => offen

/-- **Befund (§ 322 Satz 1):** Bei beweglichen Sachen entscheidet die Macht, die Eintragung ist ohne Belang. -/
theorem bewegliche_macht_entscheidet (m e : Bool) :
    besitzrecht322 .beweglich ⟨m, e⟩ = ofBool m := rfl

/-- **Befund (§ 322 Satz 2 „ausschließlich“):** Bei unbeweglichen Sachen mit Büchern hat von zwei Bewerbern, von denen nur einer eingeschrieben ist, genau dieser das Besitzrecht, der andere nicht, auch wenn er die Sache in der Macht hat. -/
theorem buch_ausschliesslich (m1 m2 : Bool) :
    besitzrecht322 .unbeweglichMitBuechern ⟨m1, true⟩ = ja ∧ besitzrecht322 .unbeweglichMitBuechern ⟨m2, false⟩ = nein := by
  cases m1 <;> cases m2 <;> exact ⟨rfl, rfl⟩

/-- **Befund (§ 322, Lücke):** Bei unbeweglichen Sachen ohne eingeführte Bücher regelt § 322 nichts. -/
theorem besitzrecht_ohne_buecher_offen (b : Bewerber) : besitzrecht322 .unbeweglichOhneBuecher b = offen := rfl

/-! ## §§ 323, 324: Vermutung des Titels -/

/-- Der Stand des Titels eines Besitzers (§ 323). -/
inductive Titelstand where
  /-- Der Besitzer hat die rechtliche Vermutung eines gültigen Titels für sich. -/
  | vermutetGueltig
  /-- Die Vermutung ist durch den Beweis eines stärkeren Rechts des Gegners widerlegt (§ 324). -/
  | widerlegt
  /-- Wer nicht Besitzer ist, hat die Vermutung nicht. -/
  | ohneVermutung
  deriving DecidableEq, Repr

/-- §§ 323, 324: `gegnerBeweistStaerkeresRecht`: Der Gegner hat vor dem ordentlichen Richter geklagt und sein stärkeres Recht dargetan. -/
def titelstand (besitzer gegnerBeweistStaerkeresRecht : Bool) : Titelstand :=
  match besitzer, gegnerBeweistStaerkeresRecht with
  | true, false => .vermutetGueltig
  | true, true => .widerlegt
  | false, _ => .ohneVermutung

/-- § 323: Darf der Besitzer zur Angabe seines Titels aufgefordert werden? Nein; bei Nichtbesitzern sagt § 323 nichts (`offen`). -/
def darfZurAngabeAufgefordertWerden (besitzer : Bool) : Wertung :=
  if besitzer then nein else offen

/-- **Befund (§ 323 zweiter Halbsatz, § 324 Satz 1):** Der Besitzer kann nie zur Angabe seines Titels aufgefordert werden, auch nicht, wenn der Gegner einen Widerspruch zu anderen Vermutungen behauptet (der Gegner hat zu klagen). -/
theorem besitzer_nicht_aufzufordern : darfZurAngabeAufgefordertWerden true = nein := rfl

/-- **Befund (§ 323 Satz 1, § 324 Satz 3):** Der Besitzer hat die Vermutung, bis der Gegner sein stärkeres Recht dargetan hat; dann ist sie widerlegt. -/
theorem vermutung_bis_zum_beweis :
    titelstand true false = .vermutetGueltig ∧ titelstand true true = .widerlegt ∧ titelstand false true = .ohneVermutung := by
  decide

/-- Wer beweist beim Streit um ein Eingriffsrecht in der Negatorienklage? -/
inductive Partei where
  /-- Der klagende Eigentümer. -/
  | klaeger
  /-- Der beklagte Eingreifende. -/
  | beklagter
  deriving DecidableEq, Repr

/-- Die Lesarten zum Besitz eines Eingriffsrechts (siehe Spannung im Dateikopf). -/
inductive LesartRechtsbesitz where
  /-- Wortlaut und RS0010162: das tatsächlich ausgeübte Recht begründet die Vermutung. -/
  | tatsaechlicheAusuebung
  /-- RS0010164, RS0010160: Für den Besitz eines Eingriffsrechts ist die grundbücherliche Eintragung erforderlich. -/
  | tabularbesitz
  deriving DecidableEq, Repr

/-- Wer muss im Negatorienstreit beweisen? `none`, wenn sich der Beklagte nicht auf ein Eingriffsrecht beruft (dann geht es nur um das Eigentum des Klägers). Beruft er sich darauf und ist er im Besitz des Rechts (je nach Lesart), beweist der Kläger dessen Nichtbestand; sonst beweist der Beklagte das Bestehen (RS0010164, RS0010162). -/
def beweislastEingriffsrecht (l : LesartRechtsbesitz) (beruftSichAufEingriffsrecht tatsaechlichAusgeuebt eingetragen : Bool) : Option Partei :=
  if beruftSichAufEingriffsrecht then
    let imBesitz := match l with
      | .tatsaechlicheAusuebung => tatsaechlichAusgeuebt
      | .tabularbesitz => eingetragen
    some (if imBesitz then .klaeger else .beklagter)
  else none

/-- **Befund (Spannung zu §§ 323, 324):** Die Lesarten gehen bei einem sich auf ein Eingriffsrecht berufenden Beklagten genau dann auseinander, wenn tatsächliche Ausübung und Eintragung nicht zusammenfallen. -/
theorem lesarten_weichen_ab_gdw (a e : Bool) :
    beweislastEingriffsrecht .tatsaechlicheAusuebung true a e ≠ beweislastEingriffsrecht .tabularbesitz true a e ↔ a ≠ e := by
  cases a <;> cases e <;> decide

/-- **Befund (Spannung zu §§ 323, 324):** Ein Beklagter, der ein Eingriffsrecht tatsächlich ausübt, ohne eingetragen zu sein, muss es nach `tabularbesitz` beweisen, nach `tatsaechlicheAusuebung` muss der Kläger den Nichtbestand beweisen. -/
theorem beispiel_ausgeuebt_nicht_eingetragen :
    beweislastEingriffsrecht .tatsaechlicheAusuebung true true false = some .klaeger ∧
    beweislastEingriffsrecht .tabularbesitz true true false = some .beklagter := ⟨rfl, rfl⟩

/-- **Befund (RS0010164):** Ist das Recht eingetragen, beweist nach der Lesart `tabularbesitz` der Kläger den Nichtbestand, gleich ob es ausgeübt wird. -/
theorem eingetragen_klaeger_beweist (a : Bool) : beweislastEingriffsrecht .tabularbesitz true a true = some .klaeger := by
  cases a <;> rfl

/-- **Befund (§ 324 Satz 2):** Beruft sich der Beklagte auf kein Eingriffsrecht, gibt es zum Eingriffsrecht nichts zu beweisen (in jeder Lesart). -/
theorem ohne_berufung_nichts_zu_beweisen (l : LesartRechtsbesitz) (a e : Bool) : beweislastEingriffsrecht l false a e = none := by
  cases l <;> rfl

end AustrianLawLean.ABGB.BesitzTitel
