import AustrianLawLean.BVG.Vollziehung
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sicherheitsbehörden, Wachkörper, Bundesheer (Art 78a bis 81 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 78a (`NOR40139074`), Art. 78b (`NOR40139075`), Art. 78c (`NOR40139076`), Art. 78d (`NOR40139077`), Art. 79 (`NOR40045797`), Art. 80 (`NOR40045798`), Art. 81 (`NOR12002755`).

Das Modul erfasst die Rechenregeln der Sicherheitsverwaltung und des Bundesheeres: die Rangordnung der Sicherheitsbehörden und die Erste Hilfe bei gegenwärtiger Gefährdung (Art 78a), die Landespolizeidirektionen, die Bestellung des Landespolizeidirektors und die Mitteilung von Weisungen an den Landeshauptmann (Art 78b), die Landespolizeidirektion als Sicherheitsbehörde erster Instanz (Art 78c), den Begriff des Wachkörpers und das Verbot weiterer Wachkörper (Art 78d), die Aufgaben des Bundesheeres und das selbständige militärische Einschreiten (Art 79) sowie die Befugnisse über das Heer (Art 80). Die neun Länder stehen in `Grundlagen.Bundesland`, die Organe der Vollziehung in `BVG.Vollziehung`.

Zitate:
* **Art. 78a B-VG:**
  * Art 78a Abs 1 Satz 1: „Oberste Sicherheitsbehörde ist der Bundesminister für Inneres.“
  * Art 78a Abs 1 Satz 2: „Ihm sind die Landespolizeidirektionen, ihnen wiederum die Bezirksverwaltungsbehörden als Sicherheitsbehörden nachgeordnet.“
  * Art 78a Abs 2: „Sind Leben, Gesundheit, Freiheit oder Eigentum von Menschen gegenwärtig gefährdet oder steht eine solche Gefährdung unmittelbar bevor, so sind die Sicherheitsbehörden, ungeachtet der Zuständigkeit einer anderen Behörde zur Abwehr der Gefahr, bis zum Einschreiten der jeweils zuständigen Behörde zur ersten allgemeinen Hilfeleistung zuständig.“
  * Art 78a Abs 3: „Inwieweit Organe der Gemeinden als Sicherheitsbehörden einzuschreiten haben, bestimmen die Bundesgesetze.“
* **Art. 78b B-VG:**
  * Art 78b Abs 1 Satz 1: „Für jedes Land besteht eine Landespolizeidirektion.“
  * Art 78b Abs 1 Satz 2: „An ihrer Spitze steht der Landespolizeidirektor.“
  * Art 78b Abs 1 Satz 3: „Der Landespolizeidirektor der Landespolizeidirektion Wien trägt die Funktionsbezeichnung … Landespolizeipräsident … .“
  * Art 78b Abs 2: „Der Bundesminister für Inneres bestellt den Landespolizeidirektor im Einvernehmen mit dem Landeshauptmann.“
  * Art 78b Abs 3: „Der Bundesminister für Inneres hat jede staatspolitisch wichtige oder für die Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit im gesamten Land maßgebliche Weisung, die er einem Landespolizeidirektor erteilt, dem Landeshauptmann mitzuteilen.“
* **Art. 78c B-VG:**
  * Art 78c Satz 1: „Inwieweit für das Gebiet einer Gemeinde die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, wird durch Bundesgesetz geregelt.“
  * Art 78c Satz 2: „Für Wien ist die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz.“
* **Art. 78d B-VG:**
  * Art 78d Abs 1 Satz 1: „Wachkörper sind bewaffnete oder uniformierte oder sonst nach militärischem Muster eingerichtete Formationen, denen Aufgaben polizeilichen Charakters übertragen sind.“
  * Art 78d Abs 1 Satz 2: „Zu den Wachkörpern sind insbesondere nicht zu zählen: Das zum Schutz einzelner Zweige der Landeskultur, wie der Land- und Forstwirtschaft (Feld-, Flur- und Forstschutz), des Bergbaues, der Jagd, der Fischerei oder anderer Wasserberechtigungen aufgestellte Wachpersonal, die Organe der Marktaufsicht, der Feuerwehr.“
  * Art 78d Abs 2: „Für das Gebiet einer Gemeinde, in der die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, darf von einer anderen Gebietskörperschaft ein Wachkörper nicht errichtet werden.“
* **Art. 79 B-VG:**
  * Art 79 Abs 1 Satz 1: „Dem Bundesheer obliegt die militärische Landesverteidigung.“
  * Art 79 Abs 1 Satz 2: „Es ist nach den Grundsätzen eines Milizsystems einzurichten.“
  * Art 79 Abs 2 Satz 1: „Das Bundesheer ist, soweit die gesetzmäßige zivile Gewalt seine Mitwirkung in Anspruch nimmt, ferner bestimmt“
  * Art 79 Abs 2 Z 1 Satz 1: „auch über den Bereich der militärischen Landesverteidigung hinaus“
  * Art 79 Abs 2 Z 1 lit a: „zum Schutz der verfassungsmäßigen Einrichtungen und ihrer Handlungsfähigkeit sowie der demokratischen Freiheiten der Einwohner“
  * Art 79 Abs 2 Z 1 lit b: „zur Aufrechterhaltung der Ordnung und Sicherheit im Inneren überhaupt;“
  * Art 79 Abs 2 Z 2: „zur Hilfeleistung bei Elementarereignissen und Unglücksfällen außergewöhnlichen Umfanges.“
  * Art 79 Abs 3: „Weitere Aufgaben des Bundesheeres werden durch Bundesverfassungsgesetz geregelt.“
  * Art 79 Abs 4: „Welche Behörden und Organe die Mitwirkung des Bundesheeres zu den im Abs. 2 genannten Zwecken unmittelbar in Anspruch nehmen können, bestimmt das Wehrgesetz.“
  * Art 79 Abs 5: „Selbständiges militärisches Einschreiten zu den im Abs. 2 genannten Zwecken ist nur zulässig, wenn entweder die zuständigen Behörden durch höhere Gewalt außerstande gesetzt sind, das militärische Einschreiten herbeizuführen, und bei weiterem Zuwarten ein nicht wieder gutzumachender Schaden für die Allgemeinheit eintreten würde, oder wenn es sich um die Zurückweisung eines tätlichen Angriffes oder um die Beseitigung eines gewalttätigen Widerstandes handelt, die gegen eine Abteilung des Bundesheeres gerichtet sind.“
* **Art. 80 B-VG:**
  * Art 80 Abs 1: „Den Oberbefehl über das Bundesheer führt der Bundespräsident.“
  * Art 80 Abs 2: „Soweit nicht nach dem Wehrgesetz der Bundespräsident über das Heer verfügt, steht die Verfügung dem zuständigen Bundesminister innerhalb der ihm von der Bundesregierung erteilten Ermächtigung zu.“
  * Art 80 Abs 3: „Die Befehlsgewalt über das Bundesheer übt der zuständige Bundesminister (Art. 76 Abs. 1) aus.“
* **Art. 81 B-VG:**
  * Art 81: „Durch Bundesgesetz wird geregelt, inwieweit die Länder bei der Ergänzung, Verpflegung und Unterbringung des Heeres und der Beistellung seiner sonstigen Erfordernisse mitwirken.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: Art. 78a, 78b, 78c, 78d, 80 und 81 je 0 Treffer (das heißt nur: unter dieser Norm ist nichts verzeichnet), Art. 79 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssatz im Wortlaut:
* Art. 79, OGH **RS0049725** (`ECLI:AT:OGH0002:1970:RS0049725`, 1Ob56/70 (1Ob63/70); 1Ob63/72; 1972-04-05): »Zur Frage, wer Rechtsträger bei einem Katastropheneinsatz des Bundesheeres ist.« Nicht modelliert: Der Rechtssatz stellt nur die Frage, wer bei einem Katastropheneinsatz des Bundesheeres Rechtsträger ist, und beantwortet sie nicht.

## Spannungen

Keine als Spannung geführt. Wortlautfragen:
* Art 78a Abs 2 „bis zum Einschreiten der jeweils zuständigen Behörde“: Die Zuständigkeit der Sicherheitsbehörden endet mit dem Einschreiten der zuständigen Behörde; das Modell setzt dieses Einschreiten als Eingabe (`Sicherheit.ersteHilfeZustaendig`).
* Art 78d Abs 1 „Wachkörper“: Der Text nennt drei Merkmale (bewaffnet, uniformiert, nach militärischem Muster) mit „oder“ und ein weiteres („polizeilicher Charakter“); das Modell verlangt ein Merkmal und den polizeilichen Charakter, die ausdrücklich ausgenommenen Gruppen sind keine Wachkörper (`Sicherheit.istWachkoerper`).
* Art 78d Abs 2: Für den Bund sagt der Absatz nichts; das Modell lässt es `offen` (`Sicherheit.errichtungZulaessig`).
* Art 79 Abs 5 „Angriff oder Widerstand“: Der Text nennt zwei Wege des selbständigen Einschreitens; das Modell prüft jeden einzeln (`Sicherheit.selbstaendigesEinschreiten`).
* Art 80 Abs 2: Über das Heer verfügt der Bundespräsident, soweit es das Wehrgesetz bestimmt; sonst der Bundesminister im Rahmen der Ermächtigung der Bundesregierung; das Wehrgesetz ist Eingabe (`Sicherheit.inhaber`).

## Befunde

* **Sicherheitsbehörden (`Sicherheit.Sicherheitsbehoerde`, `Sicherheit.istOberste`, `Sicherheit.uebergeordnet`, `Sicherheit.kette_faelle`, `Sicherheit.ersteHilfeZustaendig`, `Sicherheit.hilfeleistung_faelle`):** Oberste Sicherheitsbehörde ist der Bundesminister für Inneres, ihm nachgeordnet die Landespolizeidirektionen, diesen die Bezirksverwaltungsbehörden; bei gegenwärtiger oder unmittelbar bevorstehender Gefährdung von Leben, Gesundheit, Freiheit oder Eigentum sind die Sicherheitsbehörden bis zum Einschreiten der zuständigen Behörde zuständig.
* **Landespolizeidirektionen (`Sicherheit.hatLandespolizeidirektion`, `Sicherheit.funktionsbezeichnung`, `Sicherheit.landespolizeidirektion_faelle`, `Sicherheit.bestellungNormgemaess`, `Sicherheit.bestellung_faelle`, `Sicherheit.mitteilungAnLandeshauptmann`, `Sicherheit.mitteilung_faelle`, `Sicherheit.istSicherheitsbehoerdeErsterInstanz`, `Sicherheit.erste_instanz_faelle`):** Jedes Land hat eine Landespolizeidirektion, nur Wien einen Landespolizeipräsidenten; die Bestellung geschieht im Einvernehmen mit dem Landeshauptmann; wichtige Weisungen sind dem Landeshauptmann mitzuteilen; in Wien ist die Landespolizeidirektion zugleich Behörde erster Instanz, sonst entscheidet das Bundesgesetz.
* **Wachkörper (`Sicherheit.istWachkoerper`, `Sicherheit.wachkoerper_faelle`, `Sicherheit.errichtungZulaessig`, `Sicherheit.errichtung_faelle`):** Ein Wachkörper hat eines der drei Merkmale und polizeilichen Charakter; die ausdrücklich genannten Gruppen zählen nicht dazu; in Gemeinden mit Landespolizeidirektion als Behörde erster Instanz dürfen Länder und Gemeinden keinen Wachkörper errichten.
* **Bundesheer (`Sicherheit.aufgabeDesBundesheeres`, `Sicherheit.aufgabe_faelle`, `Sicherheit.selbstaendigesEinschreiten`, `Sicherheit.einschreiten_faelle`, `Sicherheit.inhaber`, `Sicherheit.heeresbefugnisse_faelle`):** Die militärische Landesverteidigung ist immer Aufgabe, die weiteren Zwecke nur auf Inanspruchnahme durch die zivile Gewalt; selbständiges Einschreiten nur bei Angriff oder Widerstand oder bei höherer Gewalt mit drohendem nicht wieder gutzumachendem Schaden; Oberbefehl beim Bundespräsidenten, Befehlsgewalt beim Bundesminister.

**Annahmen:** (1) Das Einschreiten der zuständigen Behörde und das Wehrgesetz sind Eingaben. (2) Für den Bund als Errichter nach Art 78d Abs 2 sagt der Text nichts. (3) Wertungen sind `Wertung` oder `Option`; wo der Text schweigt, `offen` oder `none` (so ohne Gefährdung bei Art 78a Abs 2 und ohne Merkmal bei Art 78b Abs 3).

**Mutationstest:** 57 Mutanten, 52 gültig, 52 getötet, keine Überlebenden, keine Sätze ohne brechenden Mutanten.

## Nicht modelliert

* @nicht-modelliert art79/abs1/satz2: Programmsatz für die Einrichtung nach den Grundsätzen eines Milizsystems ohne Voraussetzung, Frist oder Ausnahme.
* @nicht-modelliert art79/abs3: Verweis an das Bundesverfassungsgesetz für weitere Aufgaben des Bundesheeres; der Inhalt steht nicht im B-VG.
* @nicht-modelliert art79/abs4: Verweis an das Wehrgesetz, welche Behörden und Organe die Mitwirkung des Bundesheeres in Anspruch nehmen können; der Inhalt steht nicht im B-VG.
* @nicht-modelliert art81/t1: Verweis an das Bundesgesetz für die Mitwirkung der Länder bei Ergänzung, Verpflegung und Unterbringung des Heeres; der Inhalt steht nicht im B-VG.
* Das Wehrgesetz, die Sicherheitspolizeigesetze und das Landesrecht zur Mitwirkung der Gemeinden (Art 78a Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 78a bis 81 B-VG: Sicherheitsbehörden, Landespolizeidirektionen, Wachkörper, Aufgaben und Befugnisse beim Bundesheer | `kette_faelle`, `hilfeleistung_faelle`, `bestellung_faelle`, `wachkoerper_faelle`, `einschreiten_faelle`

namespace AustrianLawLean.BVG.Sicherheit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ### Art 78a: Sicherheitsbehörden, erste allgemeine Hilfeleistung -/

/-- Die Sicherheitsbehörden nach Art 78a Abs 1. -/
inductive Sicherheitsbehoerde where
  /-- Der Bundesminister für Inneres (oberste Sicherheitsbehörde). -/
  | bundesministerInneres
  /-- Eine Landespolizeidirektion. -/
  | landespolizeidirektion
  /-- Eine Bezirksverwaltungsbehörde. -/
  | bezirksverwaltungsbehoerde
  /-- Ein Organ einer Gemeinde (Abs 3: Bundesgesetze bestimmen, inwieweit sie einzuschreiten haben). -/
  | gemeindeorgan
  deriving DecidableEq, Repr

/-- Art 78a Abs 1: Oberste Sicherheitsbehörde ist der Bundesminister für Inneres.
    @key art78a/abs1/satz1 -/
def istOberste : Sicherheitsbehoerde → Bool
  | .bundesministerInneres => true
  | _ => false

/-- Art 78a Abs 1 Satz 2: Dem Bundesminister für Inneres sind die Landespolizeidirektionen, ihnen wiederum die Bezirksverwaltungsbehörden als Sicherheitsbehörden nachgeordnet. Die unmittelbar übergeordnete
    Behörde; für die oberste und für Gemeindeorgane nennt der Text keine (`none`).
    @key art78a/abs1/satz2
    @key art78a/abs3 -/
def uebergeordnet : Sicherheitsbehoerde → Option Sicherheitsbehoerde
  | .landespolizeidirektion => some .bundesministerInneres
  | .bezirksverwaltungsbehoerde => some .landespolizeidirektion
  | .bundesministerInneres | .gemeindeorgan => none

/-- Die Behörden bilden eine Kette bis zur obersten Behörde; die oberste hat keine übergeordnete. -/
theorem kette_faelle :
    uebergeordnet .bezirksverwaltungsbehoerde = some .landespolizeidirektion ∧ uebergeordnet .landespolizeidirektion = some .bundesministerInneres ∧
    uebergeordnet .bundesministerInneres = none ∧ uebergeordnet .gemeindeorgan = none ∧
    istOberste .bundesministerInneres = true ∧ istOberste .landespolizeidirektion = false := by decide

/-- Das gefährdete Rechtsgut. -/
inductive Rechtsgut where
  | leben
  | gesundheit
  | freiheit
  | eigentum
  /-- Ein anderes Rechtsgut: Art 78a Abs 2 nennt es nicht. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Die Gefährdung. -/
inductive Gefaehrdung where
  /-- Gegenwärtig gefährdet. -/
  | gegenwaertig
  /-- Die Gefährdung steht unmittelbar bevor. -/
  | unmittelbarBevorstehend
  /-- Keine Gefährdung. -/
  | keine
  deriving DecidableEq, Repr

/-- Art 78a Abs 2: Sind Leben, Gesundheit, Freiheit oder Eigentum von Menschen gegenwärtig gefährdet oder steht eine solche Gefährdung unmittelbar bevor, sind die Sicherheitsbehörden ungeachtet der Zuständigkeit einer
    anderen Behörde bis zum Einschreiten der zuständigen Behörde zur ersten allgemeinen Hilfeleistung zuständig (`ja`). Die Zuständigkeit endet mit dem Einschreiten (`nein`); ohne Gefährdung regelt der Absatz sie nicht (`offen`, andere Zuständigkeiten stehen im einfachen Recht); für
    andere Rechtsgüter sagt der Text nichts (`offen`). Feststehend schlägt offen: Schreitet die zuständige Behörde ein, ist das Ergebnis `nein`, auch bei einem anderen Rechtsgut.
    @key art78a/abs2 -/
def ersteHilfeZustaendig (g : Rechtsgut) (gef : Gefaehrdung) (zustaendigeBehoerdeSchreitetEin : Bool) : Wertung :=
  if zustaendigeBehoerdeSchreitetEin then nein
  else
    match gef with
    | .keine => offen
    | _ =>
      match g with
      | .sonstiges => offen
      | _ => ja

/-- Grenzfälle: jedes der vier Rechtsgüter, gegenwärtig und unmittelbar bevorstehend; mit dem Einschreiten endet die Zuständigkeit; ohne Gefährdung regelt Abs 2 es nicht (`offen`); ein anderes Rechtsgut bleibt offen. -/
theorem hilfeleistung_faelle :
    ersteHilfeZustaendig .leben .gegenwaertig false = ja ∧ ersteHilfeZustaendig .gesundheit .unmittelbarBevorstehend false = ja ∧
    ersteHilfeZustaendig .freiheit .gegenwaertig false = ja ∧ ersteHilfeZustaendig .eigentum .unmittelbarBevorstehend false = ja ∧
    ersteHilfeZustaendig .leben .gegenwaertig true = nein ∧ ersteHilfeZustaendig .leben .keine false = offen ∧
    ersteHilfeZustaendig .sonstiges .gegenwaertig false = offen ∧ ersteHilfeZustaendig .sonstiges .gegenwaertig true = nein := by decide

/-! ### Art 78b bis 78d: Landespolizeidirektionen, Wachkörper -/

/-- Art 78b Abs 1 Satz 1: Für jedes Land besteht eine Landespolizeidirektion.
    @key art78b/abs1/satz1 -/
def hatLandespolizeidirektion (_land : Bundesland) : Bool := true

/-- Art 78b Abs 1 Satz 2 und 3: An der Spitze steht der Landespolizeidirektor, in Wien trägt er die Funktionsbezeichnung „Landespolizeipräsident“.
    @key art78b/abs1/satz2
    @key art78b/abs1/satz3 -/
def funktionsbezeichnung (land : Bundesland) : String :=
  if land == .wien then "Landespolizeipräsident" else "Landespolizeidirektor"

/-- Alle neun Länder haben eine Landespolizeidirektion; nur Wien hat einen Landespolizeipräsidenten. -/
theorem landespolizeidirektion_faelle :
    (∀ l, hatLandespolizeidirektion l = true) ∧ funktionsbezeichnung .wien = "Landespolizeipräsident" ∧ funktionsbezeichnung .tirol = "Landespolizeidirektor" ∧
    funktionsbezeichnung .burgenland = "Landespolizeidirektor" := ⟨fun _ => rfl, by decide, by decide, by decide⟩

/-- Art 78b Abs 2: Der Bundesminister für Inneres bestellt den Landespolizeidirektor im Einvernehmen mit dem Landeshauptmann. Beide Voraussetzungen: die Bestellung durch den Bundesminister für Inneres und das Einvernehmen.
    @key art78b/abs2 -/
def bestellungNormgemaess (vomBundesministerInneres einvernehmenMitLandeshauptmann : Bool) : Bool :=
  vomBundesministerInneres && einvernehmenMitLandeshauptmann

/-- Art 78b Abs 3: Jede staatspolitisch wichtige oder für die Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit im gesamten Land maßgebliche Weisung an einen Landespolizeidirektor hat der Bundesminister für Inneres
    dem Landeshauptmann mitzuteilen (`ja`: mitzuteilen). Beide Merkmale sind Wertungen; ist eines erfüllt, ist mitzuteilen (`ja`). Liegt keines vor, besteht die Pflicht nach Abs 3 nicht, ob andere Weisungen mitzuteilen sind, sagt der Text nicht (`offen`).
    @key art78b/abs3 -/
def mitteilungAnLandeshauptmann (staatspolitischWichtig massgeblichFuerGanzesLand : Wertung) : Wertung :=
  match oder staatspolitischWichtig massgeblichFuerGanzesLand with
  | ja => ja
  | _ => offen

/-- Mitzuteilen ist bei jedem der beiden Merkmale; stehen beide fest nicht fest, regelt Abs 3 den Fall nicht (`offen`); feststehend schlägt offen. -/
theorem mitteilung_faelle :
    mitteilungAnLandeshauptmann ja nein = ja ∧ mitteilungAnLandeshauptmann nein ja = ja ∧ mitteilungAnLandeshauptmann nein nein = offen ∧
    mitteilungAnLandeshauptmann offen ja = ja ∧ mitteilungAnLandeshauptmann offen nein = offen ∧ mitteilungAnLandeshauptmann offen offen = offen := by decide

/-- Beide Voraussetzungen der Bestellung sind nötig. -/
theorem bestellung_faelle :
    bestellungNormgemaess true true = true ∧ bestellungNormgemaess true false = false ∧ bestellungNormgemaess false true = false := by decide

/-- Art 78c: Ist die Landespolizeidirektion für das Gebiet einer Gemeinde zugleich Sicherheitsbehörde erster Instanz? Für Wien ja (Satz 2); sonst regelt es ein Bundesgesetz (Satz 1): `some b`, wie das Bundesgesetz
    es regelt, `none`: nicht geregelt (`offen`).
    @key art78c/t1/satz1
    @key art78c/t1/satz2 -/
def istSicherheitsbehoerdeErsterInstanz (land : Bundesland) (bundesgesetz : Option Bool) : Wertung :=
  if land == .wien then ja
  else
    match bundesgesetz with
    | some b => ofBool b
    | none => offen

/-- Wien: ja, auch wenn das Bundesgesetz anderes sagt; sonst folgt es dem Bundesgesetz, ohne Bundesgesetz offen. -/
theorem erste_instanz_faelle :
    istSicherheitsbehoerdeErsterInstanz .wien (some false) = ja ∧ istSicherheitsbehoerdeErsterInstanz .wien none = ja ∧
    istSicherheitsbehoerdeErsterInstanz .tirol (some true) = ja ∧ istSicherheitsbehoerdeErsterInstanz .tirol (some false) = nein ∧
    istSicherheitsbehoerdeErsterInstanz .tirol none = offen := by decide

/-- Eine Formation, an der Art 78d Abs 1 gemessen wird. -/
structure Formation where
  bewaffnet : Bool
  uniformiert : Bool
  /-- Nach militärischem Muster eingerichtet. -/
  militaerischesMuster : Bool
  /-- Gehört zu den in Satz 2 genannten Gruppen (Wachpersonal zum Schutz der Landeskultur, Organe der Marktaufsicht, der Feuerwehr). -/
  ausgenommeneGruppe : Bool
  /-- Sind ihr Aufgaben polizeilichen Charakters übertragen? -/
  aufgabenPolizeilichenCharakters : Wertung
  deriving DecidableEq, Repr

/-- Art 78d Abs 1: Wachkörper sind bewaffnete oder uniformierte oder sonst nach militärischem Muster eingerichtete Formationen, denen Aufgaben polizeilichen Charakters übertragen sind; insbesondere nicht zu zählen sind
    die genannten Gruppen. Feststehend schlägt offen: Eine ausgenommene Gruppe oder das Fehlen aller drei Merkmale ergibt `nein`, auch wenn der polizeiliche Charakter der Aufgaben offen ist.
    @key art78d/abs1/satz1
    @key art78d/abs1/satz2 -/
def istWachkoerper (f : Formation) : Wertung :=
  if f.ausgenommeneGruppe then nein
  else if !(f.bewaffnet || f.uniformiert || f.militaerischesMuster) then nein
  else f.aufgabenPolizeilichenCharakters

/-- Jedes der drei Merkmale genügt; ohne Merkmal oder in einer ausgenommenen Gruppe kein Wachkörper; der polizeiliche Charakter entscheidet sonst (auch `offen`). -/
theorem wachkoerper_faelle :
    istWachkoerper ⟨true, false, false, false, ja⟩ = ja ∧ istWachkoerper ⟨false, true, false, false, ja⟩ = ja ∧ istWachkoerper ⟨false, false, true, false, ja⟩ = ja ∧
    istWachkoerper ⟨false, false, false, false, ja⟩ = nein ∧ istWachkoerper ⟨true, true, true, true, ja⟩ = nein ∧ istWachkoerper ⟨true, false, false, false, nein⟩ = nein ∧
    istWachkoerper ⟨true, false, false, false, offen⟩ = offen ∧ istWachkoerper ⟨false, false, false, false, offen⟩ = nein ∧ istWachkoerper ⟨true, false, false, true, offen⟩ = nein := by decide

/-- Wer einen Wachkörper errichten will. -/
inductive Errichter where
  | bund
  | land
  | gemeinde
  deriving DecidableEq, Repr

/-- Art 78d Abs 2: Für das Gebiet einer Gemeinde, in der die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, darf von einer anderen Gebietskörperschaft ein Wachkörper nicht errichtet werden: Land
    und Gemeinde dürfen dort keinen errichten (`nein`); für den Bund, und wo die Landespolizeidirektion nicht zugleich Sicherheitsbehörde erster Instanz ist, sagt der Absatz nichts (`offen`).
    @key art78d/abs2 -/
def errichtungZulaessig (e : Errichter) (landespolizeidirektionZugleichSicherheitsbehoerdeErsterInstanz : Bool) : Wertung :=
  if landespolizeidirektionZugleichSicherheitsbehoerdeErsterInstanz && e != .bund then nein else offen

/-- Land und Gemeinde sind in Wien (und anderen solchen Gemeinden) ausgeschlossen; außerhalb und für den Bund bleibt es offen. -/
theorem errichtung_faelle :
    errichtungZulaessig .land true = nein ∧ errichtungZulaessig .gemeinde true = nein ∧ errichtungZulaessig .bund true = offen ∧
    errichtungZulaessig .land false = offen ∧ errichtungZulaessig .gemeinde false = offen := by decide

/-! ### Art 79: Bundesheer -/

/-- Die Einsatzzwecke des Bundesheeres nach Art 79 Abs 1 und 2. -/
inductive Einsatzzweck where
  /-- Die militärische Landesverteidigung (Abs 1). -/
  | landesverteidigung
  /-- Der Schutz der verfassungsmäßigen Einrichtungen und ihrer Handlungsfähigkeit sowie der demokratischen Freiheiten der Einwohner (Abs 2 Z 1 lit a). -/
  | schutzVerfassungsmaessigerEinrichtungen
  /-- Die Aufrechterhaltung der Ordnung und Sicherheit im Inneren überhaupt (Abs 2 Z 1 lit b). -/
  | ordnungUndSicherheitImInneren
  /-- Die Hilfeleistung bei Elementarereignissen und Unglücksfällen außergewöhnlichen Umfanges (Abs 2 Z 2). -/
  | hilfeleistungBeiUnglueck
  /-- Ein anderer Zweck (weitere Aufgaben regelt ein Bundesverfassungsgesetz, Abs 3). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Art 79 Abs 1 und 2: Dem Bundesheer obliegt die militärische Landesverteidigung (`ja`). Die Zwecke des Abs 2 sind seine Aufgabe, soweit die gesetzmäßige zivile Gewalt seine Mitwirkung in Anspruch nimmt (`ja`), sonst sagt der
    Absatz nichts (`offen`); andere Zwecke regelt ein Bundesverfassungsgesetz (Abs 3, `offen`).
    @key art79/abs1/satz1
    @key art79/abs2/satz1
    @key art79/abs2/z1/satz1
    @key art79/abs2/z1/lita
    @key art79/abs2/z1/litb
    @key art79/abs2/z2 -/
def aufgabeDesBundesheeres (z : Einsatzzweck) (zivileGewaltNimmtMitwirkungInAnspruch : Bool) : Wertung :=
  match z with
  | .landesverteidigung => ja
  | .schutzVerfassungsmaessigerEinrichtungen | .ordnungUndSicherheitImInneren | .hilfeleistungBeiUnglueck =>
    if zivileGewaltNimmtMitwirkungInAnspruch then ja else offen
  | .sonstiger => offen

/-- Die Landesverteidigung ist immer Aufgabe, die drei weiteren Zwecke nur auf Inanspruchnahme der zivilen Gewalt. -/
theorem aufgabe_faelle :
    aufgabeDesBundesheeres .landesverteidigung false = ja ∧ aufgabeDesBundesheeres .ordnungUndSicherheitImInneren true = ja ∧
    aufgabeDesBundesheeres .ordnungUndSicherheitImInneren false = offen ∧ aufgabeDesBundesheeres .hilfeleistungBeiUnglueck true = ja ∧
    aufgabeDesBundesheeres .schutzVerfassungsmaessigerEinrichtungen false = offen ∧ aufgabeDesBundesheeres .sonstiger true = offen := by decide

/-- Art 79 Abs 5: Selbständiges militärisches Einschreiten zu den im Abs 2 genannten Zwecken ist nur zulässig, wenn entweder die zuständigen Behörden durch höhere Gewalt außerstande gesetzt sind, das militärische
    Einschreiten herbeizuführen, und bei weiterem Zuwarten ein nicht wieder gutzumachender Schaden für die Allgemeinheit eintreten würde (Wertung), oder wenn es sich um die Zurückweisung eines tätlichen Angriffes oder die Beseitigung
    eines gewalttätigen Widerstandes handelt, die gegen eine Abteilung des Bundesheeres gerichtet sind. `ja`: eine der beiden Voraussetzungen ist erfüllt; `nein`: keine; `offen`: es hängt vom Schaden ab. Zu anderen Zwecken als
    denen des Abs 2 sagt der Absatz nichts (`offen`). Das Ergebnis sagt nur, ob die Voraussetzung des Absatzes erfüllt ist, nicht ob das Einschreiten sonst zulässig ist.
    @key art79/abs5 -/
def selbstaendigesEinschreiten (zweckNachAbs2 : Bool) (behoerdenDurchHoehereGewaltAusserstande : Bool) (schadenBeiZuwarten : Wertung)
    (angriffOderWiderstandGegenAbteilung : Bool) : Wertung :=
  if !zweckNachAbs2 then offen
  else if angriffOderWiderstandGegenAbteilung then ja
  else if !behoerdenDurchHoehereGewaltAusserstande then nein
  else schadenBeiZuwarten

/-- Beide Wege einzeln: Angriff oder Widerstand gegen eine Abteilung genügt allein; höhere Gewalt allein nicht, es braucht den Schaden; ein offener Schaden lässt es offen, ein feststehendes Fehlen der höheren Gewalt nicht. -/
theorem einschreiten_faelle :
    selbstaendigesEinschreiten true false nein true = ja ∧ selbstaendigesEinschreiten true true ja false = ja ∧
    selbstaendigesEinschreiten true true nein false = nein ∧ selbstaendigesEinschreiten true true offen false = offen ∧
    selbstaendigesEinschreiten true false ja false = nein ∧ selbstaendigesEinschreiten true false offen false = nein ∧
    selbstaendigesEinschreiten false true ja true = offen := by decide

/-! ### Art 80: Oberbefehl und Befehlsgewalt -/

/-- Die Befugnisse über das Bundesheer nach Art 80. -/
inductive Heeresbefugnis where
  /-- Der Oberbefehl (Abs 1). -/
  | oberbefehl
  /-- Die Verfügung über das Heer (Abs 2). -/
  | verfuegung
  /-- Die Befehlsgewalt (Abs 3). -/
  | befehlsgewalt
  deriving DecidableEq, Repr

/-- Art 80: Den Oberbefehl führt der Bundespräsident (Abs 1), die Befehlsgewalt übt der zuständige Bundesminister aus (Abs 3). Über das Heer verfügt der Bundespräsident, soweit es das Wehrgesetz bestimmt; sonst steht die
    Verfügung dem zuständigen Bundesminister innerhalb der ihm von der Bundesregierung erteilten Ermächtigung zu (Abs 2); ohne Ermächtigung und ohne Bestimmung im Wehrgesetz nennt der Text niemanden (`none`).
    @key art80/abs1
    @key art80/abs2
    @key art80/abs3 -/
def inhaber (b : Heeresbefugnis) (wehrgesetzBestimmtBundespraesident ermaechtigungDerBundesregierung : Bool) : Option Vollziehung.Organ :=
  match b with
  | .oberbefehl => some .bundespraesident
  | .befehlsgewalt => some .bundesminister
  | .verfuegung =>
    if wehrgesetzBestimmtBundespraesident then some .bundespraesident
    else if ermaechtigungDerBundesregierung then some .bundesminister
    else none

/-- Der Oberbefehl und die Befehlsgewalt liegen bei verschiedenen Organen, gleich was das Wehrgesetz bestimmt; die Verfügung folgt dem Wehrgesetz, sonst der Ermächtigung (beide Seiten). -/
theorem heeresbefugnisse_faelle (w e : Bool) :
    inhaber .oberbefehl w e = some .bundespraesident ∧ inhaber .befehlsgewalt w e = some .bundesminister ∧ inhaber .oberbefehl w e ≠ inhaber .befehlsgewalt w e ∧
    inhaber .verfuegung true e = some .bundespraesident ∧ inhaber .verfuegung false true = some .bundesminister ∧ inhaber .verfuegung false false = none := by
  refine ⟨rfl, rfl, ?_, rfl, rfl, rfl⟩
  simp [inhaber]

end AustrianLawLean.BVG.Sicherheit
