import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Streitgenossenschaft und Hauptintervention (§§ 11 bis 16 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Zivilprozessordnung (ZPO, Gesetzesnummer `10001699`): § 11 (`NOR12020142`), § 12 (`NOR12020143`), § 13 (`NOR12020144`), § 14 (`NOR12020145`), § 15 (`NOR12020146`), § 16 (`NOR12020147`).

Dieses Modul bildet die Streitgenossenschaft und die Hauptintervention nach den §§ 11 bis 16 ZPO ab.

Zitate:
* **§ 11 ZPO:**
  * § 11 Satz 1: „Außer den in anderen Gesetzen besonders bezeichneten Fällen können mehrere Personen gemeinschaftlich klagen oder geklagt werden (Streitgenossen):“
  * § 11 Z 1: „wenn sie in Ansehung des Streitgegenstandes in Rechtsgemeinschaft stehen oder aus demselben tatsächlichen Grund oder solidarisch berechtigt oder verpflichtet sind;“
  * § 11 Z 2: „wenn gleichartige, auf einem im wesentlichen gleichartigen“
  * § 11 Schlussteil: „thatsächlichen Grunde beruhende Ansprüche oder Verpflichtungen den Gegenstand des Rechtsstreites bilden, und zugleich die Zuständigkeit des Gerichtes hinsichtlich jedes einzelnen Beklagten begründet ist.“
* **§ 12 ZPO:**
  * § 12: „Soweit nicht die Beschaffenheit der eingegangenen Bürgschaft im Wege steht, können der Hauptschuldner und der Bürge gemeinschaftlich geklagt werden.“
* **§ 13 ZPO:**
  * § 13: „Jeder der Streitgenossen ist dem Gegner gegenüber im Processe derart selbständig, dass die Handlungen oder Unterlassungen des einen Streitgenossen dem anderen weder zum Vortheile noch zum Nachtheile gereichen.“
* **§ 14 ZPO:**
  * § 14 Satz 1: „Wenn die Wirkung des zu fällenden Urtheiles sich kraft der Beschaffenheit des streitigen Rechtsverhältnisses oder kraft gesetzlicher Vorschrift auf sämmtliche Streitgenossen erstreckt, so bilden dieselben eine einheitliche Streitpartei.“
  * § 14 Satz 2: „Sind einzelne Streitgenossen säumig, so erstreckt sich die Wirkung der Processhandlungen der thätigen Streitgenossen auch auf sie.“
* **§ 15 ZPO:**
  * § 15 Abs 1: „Das Recht zur Betreibung des Processes kann von jedem einzelnen der Streitgenossen ausgeübt werden.“
  * § 15 Abs 2 Satz 1: „Unter den in §.“
  * § 15 Abs 2 Satz 2: „14 angegebenen Voraussetzungen sind zu jeder auf Antrag eines der Streitgenossen oder des Gegners anberaumten Tagsatzung außer den sonst betheiligten Personen stets auch sämmtliche Streitgenossen, und zwar selbst dann zu laden, wenn eine frühere, in derselben Rechtssache abgehaltene Tagsatzung von ihnen versäumt wurde.“
* **§ 16 ZPO:**
  * § 16: „Wer die Sache oder das Recht, worüber zwischen anderen Personen ein Rechtsstreit anhängig ist, ganz oder theilweise für sich in Anspruch nimmt, kann bis zur rechtskräftigen Entscheidung dieses Rechtsstreites beide Parteien gemeinschaftlich klagen (Hauptintervention).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. 12. 2026, Justiz, mit Text, `ris.py judikatur "ZPO §<nr>"`, je Paragraph die ersten zehn Treffer gelesen; nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Treffer: § 11 (89), § 12 (3), § 13 (7), § 14 (212), § 15 (5), § 16 (4).
* **§ 11, OGH RS0035450** (`ECLI:AT:OGH0002:1970:RS0035450`): »Eine Berechtigung oder Verpflichtung aus demselben tatsächlichen oder rechtlichen Grund im Sinne des § 11 Z 1 ZPO setzt einen einheitlichen rechtserzeugenden Tatbestand voraus, ohne dass für einen Streitgenossen noch weitere rechtserzeugende Tatsachen für die Ableitung des Anspruches hinzutreten.« Konkretisiert § 11 Z 1: derselbe tatsächliche oder rechtliche Grund heißt ein einheitlicher rechtserzeugender Tatbestand; das Modell nimmt dies als Eingabe `z1`.
* **§ 11, OGH RS0035355** (`ECLI:AT:OGH0002:1983:RS0035355`): »Um eine materielle Streitgenossenschaft annehmen zu können, reicht eine Rechtsgemeinschaft bezüglich eines nur eine Vorfrage bildenden Sachanspruches oder Rechtsanspruches nicht aus.« Eine Rechtsgemeinschaft nur an einer Vorfrage genügt nicht; die Eingabe `z1` ist entsprechend zu belegen.
* **§ 11, OGH RS0035615** (`ECLI:AT:OGH0002:1951:RS0035615`): »Ansprüche von und gegen Streitgenossen im Sinne des § 11 Z 2 ZPO sind nicht zusammenzurechnen.« Die Ansprüche nach § 11 Z 2 sind nicht zusammenzurechnen; das Modell rechnet keine Streitwerte.
* **§ 12, OGH RS0032111** (`ECLI:AT:OGH0002:1953:RS0032111`): »Die für die Zuständigkeit der Hauptschuld geltenden Zuständigkeitsbestimmungen gelten nicht ohne weiteres auch für den Anspruch gegen den Bürgen. Dieser kann nur nach § 12 ZPO als Streitgenosse mit dem Hauptschuldner vor dem nach § 93 JN zuständigen Gerichte in Anspruch genommen werden.« Der Bürge kann nur als Streitgenosse nach § 12 vor dem nach § 93 JN zuständigen Gericht belangt werden; das Modell hält nur § 12 fest (`buergeUndHauptschuldner`).
* **§ 13, OGH RS0125569** (`ECLI:AT:OGH0002:2009:RS0125569`): »Aus der grundsätzlichen Selbständigkeit und Parallelität der Rechtsstreitigkeiten ergibt sich, dass ein Streitgenosse sich nur durch die Entscheidung gegenüber seinem Gegner, nicht aber gegenüber den anderen Streitgenossen beschwert erachten kann.« Die Selbständigkeit der Streitgenossen (§ 13) wirkt sich auch auf die Beschwer aus; das Modell rechnet keine Beschwer.
* **§ 13, OGH RS0126310** (`ECLI:AT:OGH0002:2010:RS0126310`): »Die Selbständigkeit der Streitgenossen im Prozess gilt auch für die Rechtsmittel.« Die Selbständigkeit gilt auch für Rechtsmittel.
* **§ 14, OGH RS0035496** (`ECLI:AT:OGH0002:1977:RS0035496`): »Eine einheitliche Streitpartei (notwendige Streitgenossenschaft) ist dann gegeben, wenn die Gemeinschaftlichkeit der rechtserzeugenden Tatsachen zwangsläufig zu einer Einheitlichkeit der Entscheidung führen muss.« Die einheitliche Streitpartei ergibt sich aus der Gemeinschaftlichkeit der rechtserzeugenden Tatsachen und der zwangsläufigen Einheitlichkeit der Entscheidung; das Modell hält beides als Eingabe von `einheitlicheStreitpartei`.
* **§ 14, OGH RS0035473** (`ECLI:AT:OGH0002:1973:RS0035473`): »Eine einheitliche Streitpartei im Sinne des § 14 ZPO liegt nicht vor, wenn trotz Gemeinsamkeit des rechtserzeugenden Sachverhaltes keine rechtliche Notwendigkeit zu einer im jedem Falle einheitlichen Entscheidung gegeben ist, abweichende Entscheidungen also nicht zu unlösbaren Verwicklungen führen (vgl SZ 43/61).« Ohne rechtliche Notwendigkeit einer einheitlichen Entscheidung liegt keine einheitliche Streitpartei vor.
* **§ 15, OGH RS0035413** (`ECLI:AT:OGH0002:1979:RS0035413`): »Die Entscheidung über den gegen die vom Erstgericht angeordnete Verfahrensunterbrechung erhobenen Rekurs hat die Interessen sämtlicher zur einheitlichen Streitpartei zusammengefaßten Streitgenossen unter Bedachtnahme auf ein zu unterstellendes einheitliches Parteiinteresse zu berücksichtigen.« Das betrifft die Berücksichtigung eines einheitlichen Parteiinteresses beim Rechtsmittel; das Modell hält den Satz 2 von § 15 Abs 2 (Wirkung auf die anderen) fest.
* **§ 16, OGH RS0035431** (`ECLI:AT:OGH0002:1933:RS0035431`): »Auch im Falle der Hauptintervention ist die Feststellungsklage unzulässig, wenn die Leistungsklage möglich ist.« Auch bei der Hauptintervention ist die Feststellungsklage unzulässig, wenn die Leistungsklage möglich ist; das Modell rechnet keine Klagsform.
* **gelesen, nicht verwertet** (§§ 11 bis 16): RS0035411 (Gerichtsstand der Streitgenossenschaft), RS0012106 (Miteigentümer bei Servitutsklage), RS0035399 (Rekurserfolg erstreckt sich auf Streitgenossen), RS0035433 (Nebenintervenient bei Verneinung der Rechte beider Parteien) und weitere Treffer zu den §§ 11 und 14 betreffen Einzelfälle der Einordnung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 11 Schlussteil: Die Worte ‚sofern jeder einzelne Anspruch zur Zuständigkeit des Gerichts gehört‘ stehen nach Ziffer 2. Ob sie nur für Ziffer 2 oder auch für die Ziffern 1 und 2 gelten, sagt der Wortlaut nicht. Das Modell führt beide Lesarten (`Lesart.nurZ2`, `Lesart.beideZiffern`) und hält ihren Unterschied fest (`lesarten_unterscheiden_sich_bei_z1_ohne_zustaendigkeit`); ohne Wahl der Lesart ist das Ergebnis `offen`, wo sie auseinandergehen (`streitgenossenschaftOhneLesart`).
* § 11 und § 12 sind „kann“-Regeln (`Verbindung`): Aus der Zulässigkeit folgt keine Pflicht und aus der Unzulässigkeit der Verbindung nichts für andere Rechtsfolgen.
* § 14 verlangt, dass ‚die Entscheidung gegen alle nur einheitlich ergehen kann‘ (Satz 1); ob dies der Fall ist, ist eine Wertung (`einheitlicheStreitpartei`).
* § 15 Abs 1 und § 16 Satz 1: „Hauptintervention“ ist nur bei der Erhebung der Klage durch den Dritten gegen beide Parteien möglich; ob der Dritte die Sache oder das Recht „in Anspruch nimmt“, ist eine Wertung (`hauptintervention`).

## Befunde

* **Voraussetzungen (`z1_rechtsgemeinschaft_genuegt`, `z1_gleicher_grund_genuegt`, `z1_solidarisch_genuegt`, `z2_braucht_zustaendigkeit`, `nichts_erfuellt_nichts_geregelt`, `anderes_gesetz_geht_vor`):** Jeder der drei Fälle der Ziffer 1 genügt, Ziffer 2 verlangt Gleichartigkeit der Grundlagen; erfüllt nichts, regelt § 11 nichts (kein Umkehrschluss).
* **Bürge (`buerge_beispiele`):** Der Bürge und der Hauptschuldner können gemeinsam belangt werden, wenn der Bürge nur für die Hauptschuld haftet und eine Streitgenossenschaft nach § 11 sonst nicht besteht; die Bedingungen stehen in `buergeUndHauptschuldner`.
* **Einheitliche Streitpartei (`einheitlich_beispiele`, `nicht_alle_nicht_einheitlich`):** Wirkung auf andere (`wirkung_beispiele`, `wirkungAufAnderen_monoton`).
* **Betreibung und Ladung (`betreibung_beispiele`, `ladung_beispiele`, `ladung_unabhaengig_von_frueherem_versaeumnis`):** Jeder Streitgenosse betreibt das Verfahren selbständig; zu jeder Tagsatzung sind alle zu laden, auch bei früherem Versäumnis.
* **Hauptintervention (`hauptintervention_grenze`):** Das Ergebnis hängt von der Wertung ab und ist nach rechtskräftiger Entscheidung nicht geregelt.
* **Monotonie:** `streitgenossenschaft_monoton` und `wirkungAufAnderen_monoton`.

**Annahmen:**
* Voraussetzungen (Rechtsgemeinschaft, gleicher Grund, Solidarverpflichtung, gleichartige Ansprüche, Zuständigkeit) sind Eingaben ohne Voreinstellung; Wertungen sind `Wertung`.
* `Ausgang` wie in `Prozessfaehigkeit`.

## Mutationstest

`tools/mutiere.py`: 31 Mutanten, 30 gültig, 25 getötet, 5 überlebt, 1 ungültig. Sätze ohne brechenden Mutanten (4 von 19: `nichts_erfuellt_nichts_geregelt`, `streitgenossenschaft_monoton`, `buerge_beispiele`, `ladung_unabhaengig_von_frueherem_versaeumnis`). Die fünf Überlebenden (`z1`, zweimal `voraussetzungen`, `einheitlicheStreitpartei` und `streitgenossenschaftOhneLesart`) sind gleichwertig: vier ordnen Argumente von `Wertung.oder` und `Wertung.und` um, einer nimmt im Zweig mit gleichen Lesarten die andere der beiden gleichen Werte.  Die Sätze ohne brechenden Mutanten sind Beispielsätze zu Definitionen, deren Mutanten andere Sätze desselben Moduls brechen, und allgemeine Monotonie- und Aussagesätze, die kein Mutant des Werkzeugs verletzt; weitere Prüfung ist nicht erfolgt. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig oder eine Negation geändert) und von einem Satz des Moduls gebrochen: `buergeUndHauptschuldner`.

## Nicht modelliert

* Folgen der Selbständigkeit: § 13 stellt die Selbständigkeit der Streitgenossen und ihre Unabhängigkeit voneinander fest; die Einzelfolgen (etwa Rechtsmittel und Beschwer, Kosten) rechnet das Modell nicht, weil sie von Prozesshandlungen abhängen, die das Modell nicht abbildet.
* Die Zuständigkeit (§ 93 JN) und die Zusammenrechnung von Streitwerten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ZPO.Streitgenossenschaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Wer gemeinschaftlich klagen oder geklagt werden kann (§ 11) -/

/-- Die Lesarten des Schlussteils von § 11: „und zugleich die Zuständigkeit des Gerichtes hinsichtlich jedes einzelnen Beklagten
    begründet ist“. Das RIS führt ihn als eigenen Schlussteil nach Z 1 und Z 2. Syntaktisch schließt er den Satz der Z 2 ab
    (`nurZ2`); gelesen als Schlussteil der ganzen Aufzählung, gilt die Zuständigkeitsvoraussetzung für beide Ziffern (`beideZiffern`). -/
inductive Lesart where
  /-- Die Zuständigkeitsvoraussetzung gehört nur zu Z 2. -/
  | nurZ2
  /-- Die Zuständigkeitsvoraussetzung gilt für Z 1 und Z 2. -/
  | beideZiffern
  deriving DecidableEq, Repr

/-- Die Voraussetzungen einer Streitgenossenschaft nach § 11 (Wertungen, wo Rechtsbegriffe entscheiden). -/
structure Verbindung where
  /-- Die in anderen Gesetzen besonders bezeichneten Fälle gehen vor (Eingangssatz „außer den in anderen Gesetzen besonders
      bezeichneten Fällen“). -/
  anderesGesetzRegelt : Bool
  /-- Z 1: Die Personen stehen in Ansehung des Streitgegenstandes in Rechtsgemeinschaft. -/
  rechtsgemeinschaft : Wertung
  /-- Z 1: Sie sind aus demselben tatsächlichen Grund berechtigt oder verpflichtet. -/
  gleicherTatsaechlicherGrund : Wertung
  /-- Z 1: Sie sind solidarisch berechtigt oder verpflichtet. -/
  solidarisch : Wertung
  /-- Z 2: Gleichartige, auf einem im wesentlichen gleichartigen tatsächlichen Grund beruhende Ansprüche oder Verpflichtungen bilden den
      Gegenstand des Rechtsstreits. -/
  gleichartigeAnsprueche : Wertung
  /-- Schlussteil: Die Zuständigkeit des Gerichts ist hinsichtlich jedes einzelnen Beklagten begründet. -/
  zustaendigkeitJedesBeklagten : Wertung

/-- Z 1 (materielle Streitgenossenschaft): eine der drei Alternativen. -/
def z1 (v : Verbindung) : Wertung :=
  Wertung.oder v.rechtsgemeinschaft (Wertung.oder v.gleicherTatsaechlicherGrund v.solidarisch)

/-- Die Wertung, ob die Voraussetzungen einer Streitgenossenschaft nach der Lesart `l` erfüllt sind.
    * @key p11/z1
    Rechtsgemeinschaft, derselbe tatsächliche Grund oder Solidarität.
    * @key p11/z2
    Gleichartige Ansprüche aus im wesentlichen gleichartigem Grund, zugleich ist die Zuständigkeit hinsichtlich jedes
      Beklagten begründet.
    * @key p11/s1
    Die Zuständigkeitsvoraussetzung nach der Lesart (`nurZ2`: nur Z 2; `beideZiffern`: beide Ziffern). -/
def voraussetzungen (l : Lesart) (v : Verbindung) : Wertung :=
  match l with
  | .nurZ2 => Wertung.oder (z1 v) (Wertung.und v.gleichartigeAnsprueche v.zustaendigkeitJedesBeklagten)
  | .beideZiffern => Wertung.und (Wertung.oder (z1 v) v.gleichartigeAnsprueche) v.zustaendigkeitJedesBeklagten

/-- Können mehrere Personen gemeinschaftlich klagen oder geklagt werden (Streitgenossen)?
    @key p11/t1/satz1
    „Können“ ist eine Zulassung; liegen die Voraussetzungen nicht vor, sagt § 11 nichts (`nichtGeregelt`, kein
    Umkehrschluss auf ein Verbot). In den Fällen anderer Gesetze regelt § 11 nichts. -/
def streitgenossenschaft (l : Lesart) (v : Verbindung) : Ausgang :=
  if v.anderesGesetzRegelt then .nichtGeregelt else Ausgang.ausWertung (voraussetzungen l v)

/-- Bei unklarer Lesart des Schlussteils: Stimmen beide Lesarten überein, steht der Ausgang fest, sonst ist er offen. -/
def streitgenossenschaftOhneLesart (v : Verbindung) : Ausgang :=
  if streitgenossenschaft .nurZ2 v = streitgenossenschaft .beideZiffern v then streitgenossenschaft .nurZ2 v else .offen

/-- Muster: alle Voraussetzungen verneint, ohne Vorrang anderer Gesetze. -/
def musterVerbindung : Verbindung :=
  { anderesGesetzRegelt := false, rechtsgemeinschaft := .nein, gleicherTatsaechlicherGrund := .nein, solidarisch := .nein,
    gleichartigeAnsprueche := .nein, zustaendigkeitJedesBeklagten := .nein }

theorem z1_rechtsgemeinschaft_genuegt (l : Lesart) :
    streitgenossenschaft l { musterVerbindung with rechtsgemeinschaft := .ja, zustaendigkeitJedesBeklagten := .ja } = .besteht := by
  cases l <;> decide

theorem z1_gleicher_grund_genuegt :
    streitgenossenschaft .nurZ2 { musterVerbindung with gleicherTatsaechlicherGrund := .ja } = .besteht := by decide

theorem z1_solidarisch_genuegt :
    streitgenossenschaft .nurZ2 { musterVerbindung with solidarisch := .ja } = .besteht := by decide

theorem z2_braucht_zustaendigkeit :
    streitgenossenschaft .nurZ2 { musterVerbindung with gleichartigeAnsprueche := .ja } = .nichtGeregelt ∧
    streitgenossenschaft .nurZ2 { musterVerbindung with gleichartigeAnsprueche := .ja, zustaendigkeitJedesBeklagten := .ja } = .besteht := by
  decide

theorem nichts_erfuellt_nichts_geregelt (l : Lesart) : streitgenossenschaft l musterVerbindung = .nichtGeregelt := by
  cases l <;> decide

theorem anderes_gesetz_geht_vor (l : Lesart) (v : Verbindung) (h : v.anderesGesetzRegelt = true) :
    streitgenossenschaft l v = .nichtGeregelt := by
  simp [streitgenossenschaft, h]

/-- Der Unterschied der Lesarten: Materielle Streitgenossen ohne begründete Zuständigkeit. -/
theorem lesarten_unterscheiden_sich_bei_z1_ohne_zustaendigkeit :
    streitgenossenschaft .nurZ2 { musterVerbindung with rechtsgemeinschaft := .ja } = .besteht ∧
    streitgenossenschaft .beideZiffern { musterVerbindung with rechtsgemeinschaft := .ja } = .nichtGeregelt ∧
    streitgenossenschaftOhneLesart { musterVerbindung with rechtsgemeinschaft := .ja } = .offen := by decide

/-- Die Lesarten gehen nur auseinander, wenn Z 1 oder Z 2 vorliegt und die Zuständigkeit nicht feststeht (Beispiele für beide
    Seiten): Sind Z 1 und Z 2 verneint, stimmen sie überein. -/
theorem lesarten_gleich_ohne_ziffern (zust : Wertung) :
    streitgenossenschaftOhneLesart { musterVerbindung with zustaendigkeitJedesBeklagten := zust } = .nichtGeregelt := by
  cases zust <;> decide

theorem lesarten_gleich_mit_zustaendigkeit :
    streitgenossenschaftOhneLesart { musterVerbindung with rechtsgemeinschaft := .ja, zustaendigkeitJedesBeklagten := .ja } = .besteht := by
  decide

/-- Monotonie von `streitgenossenschaft` in der Wertung der Rechtsgemeinschaft (Schnittstelle). -/
theorem streitgenossenschaft_monoton (l : Lesart) (v : Verbindung) :
    Monoton (fun w : Wertung => streitgenossenschaft l { v with rechtsgemeinschaft := w }) := by
  intro w w' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h
  · subst h
    cases l <;> cases hb : v.anderesGesetzRegelt <;> rcases w' <;> rcases v.gleicherTatsaechlicherGrund <;> rcases v.solidarisch <;>
      rcases v.gleichartigeAnsprueche <;> rcases v.zustaendigkeitJedesBeklagten <;>
      simp [streitgenossenschaft, voraussetzungen, z1, Ausgang.ausWertung, Wertung.oder, Wertung.und]
  · subst h; simp

/-! ## Hauptschuldner und Bürge (§ 12) -/

/-- Können der Hauptschuldner und der Bürge gemeinschaftlich geklagt werden? Soweit nicht die Beschaffenheit der eingegangenen
    Bürgschaft im Wege steht (Wertung); steht sie im Wege, regelt § 12 nichts.
    @key p12/t1 -/
def buergeUndHauptschuldner (buergschaftSteht : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.nicht buergschaftSteht)

theorem buerge_beispiele :
    buergeUndHauptschuldner .nein = .besteht ∧ buergeUndHauptschuldner .ja = .nichtGeregelt ∧
    buergeUndHauptschuldner .offen = .offen := by decide

/-! ## Selbständigkeit der Streitgenossen und einheitliche Streitpartei (§§ 13, 14) -/

/-- Bilden die Streitgenossen eine einheitliche Streitpartei? Wenn sich die Wirkung des Urteils kraft der Beschaffenheit des streitigen
    Rechtsverhältnisses oder kraft gesetzlicher Vorschrift auf sämtliche Streitgenossen erstreckt. Eine Wertung (`ja`: einheitlich;
    `nein`: nicht einheitlich, wenn die Wirkung sich nicht auf alle erstreckt oder weder Beschaffenheit noch Gesetz sie begründen).
    @key p14/t1/satz1 -/
def einheitlicheStreitpartei (kraftBeschaffenheit kraftGesetz : Wertung) (erstrecktSichAufSaemtliche : Bool) : Wertung :=
  Wertung.und (Wertung.oder kraftBeschaffenheit kraftGesetz) (Wertung.ofBool erstrecktSichAufSaemtliche)

/-- Erstreckt sich die Wirkung der Prozesshandlungen eines Streitgenossen auf den anderen?
    * @key p13/t1
    Bei Streitgenossen, die keine einheitliche Streitpartei bilden, gereichen die Handlungen oder Unterlassungen des
      einen dem anderen weder zum Vorteil noch zum Nachteil (`nein`).
    * @key p14/t1/satz2
    Bei einer einheitlichen Streitpartei erstreckt sich die Wirkung der Prozesshandlungen der tätigen auch auf die
      säumigen Streitgenossen (`ja`). Sind beide tätig, sagt § 14 nichts über die Wirkung: `offen` (nicht „nein“). -/
def wirkungAufAnderen (einheitlich : Wertung) (andererSaeumig : Bool) : Wertung :=
  match einheitlich with
  | .nein => .nein
  | .ja => if andererSaeumig then .ja else .offen
  | .offen => .offen

theorem einheitlich_beispiele :
    einheitlicheStreitpartei .ja .nein true = .ja ∧ einheitlicheStreitpartei .nein .ja true = .ja ∧
    einheitlicheStreitpartei .nein .nein true = .nein ∧ einheitlicheStreitpartei .ja .ja false = .nein ∧
    einheitlicheStreitpartei .offen .nein true = .offen := by decide

/-- Feststehend schlägt offen: Erstreckt sich die Wirkung nicht auf sämtliche Streitgenossen, ist die Streitpartei nicht einheitlich,
    auch wenn Beschaffenheit und Gesetz offen sind. -/
theorem nicht_alle_nicht_einheitlich (a b : Wertung) : einheitlicheStreitpartei a b false = .nein := by
  cases a <;> cases b <;> rfl

theorem wirkung_beispiele :
    wirkungAufAnderen .nein true = .nein ∧ wirkungAufAnderen .nein false = .nein ∧
    wirkungAufAnderen .ja true = .ja ∧ wirkungAufAnderen .ja false = .offen ∧
    wirkungAufAnderen .offen true = .offen ∧ wirkungAufAnderen .offen false = .offen := by decide

/-- Monotonie von `wirkungAufAnderen` (Schnittstelle). -/
theorem wirkungAufAnderen_monoton (s : Bool) : Monoton (fun e : Wertung => wirkungAufAnderen e s) := by
  intro a b h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h
  · subst h; cases b <;> cases s <;> simp [wirkungAufAnderen]
  · subst h; simp

/-! ## Betreibung und Ladung (§ 15) -/

/-- Das Recht zur Betreibung des Prozesses kann von jedem einzelnen Streitgenossen ausgeübt werden.
    @key p15/abs1 -/
def betreibungsrecht (istStreitgenosse : Bool) : Ausgang :=
  if istStreitgenosse then .besteht else .nichtGeregelt

/-- Sind zu einer Tagsatzung sämtliche Streitgenossen zu laden? Unter den Voraussetzungen des § 14 (einheitliche Streitpartei) zu jeder
    auf Antrag eines Streitgenossen oder des Gegners anberaumten Tagsatzung, und zwar selbst dann, wenn eine frühere Tagsatzung von
    ihnen versäumt wurde (der Umstand ist unerheblich: `ladung_unabhaengig_von_frueherem_versaeumnis`).
    * @key p15/abs2/satz1
    * @key p15/abs2/satz2 -/
def ladungSaemtlicherStreitgenossen (einheitlich : Wertung) (aufAntragAnberaumt : Bool) (_fruehereTagsatzungVersaeumt : Bool) : Ausgang :=
  if aufAntragAnberaumt then Ausgang.ausWertung einheitlich else .nichtGeregelt

theorem betreibung_beispiele :
    betreibungsrecht true = .besteht ∧ betreibungsrecht false = .nichtGeregelt := by decide

theorem ladung_beispiele :
    ladungSaemtlicherStreitgenossen .ja true false = .besteht ∧ ladungSaemtlicherStreitgenossen .ja false false = .nichtGeregelt ∧
    ladungSaemtlicherStreitgenossen .nein true false = .nichtGeregelt ∧ ladungSaemtlicherStreitgenossen .offen true false = .offen ∧
    ladungSaemtlicherStreitgenossen .offen false false = .nichtGeregelt := by decide

theorem ladung_unabhaengig_von_frueherem_versaeumnis (e : Wertung) (a : Bool) :
    ladungSaemtlicherStreitgenossen e a true = ladungSaemtlicherStreitgenossen e a false := rfl

/-! ## Hauptintervention (§ 16) -/

/-- Kann, wer die Sache oder das Recht, worüber zwischen anderen Personen ein Rechtsstreit anhängig ist, ganz oder teilweise für sich in
    Anspruch nimmt, beide Parteien gemeinschaftlich klagen (Hauptintervention)? Nur „bis zur rechtskräftigen Entscheidung“; danach regelt
    § 16 den Fall nicht. Ob die Inanspruchnahme besteht, ist eine Wertung.
    @key p16/t1 -/
def hauptintervention (nimmtInAnspruch : Wertung) (rechtskraeftigEntschieden : Bool) : Ausgang :=
  if rechtskraeftigEntschieden then .nichtGeregelt else Ausgang.ausWertung nimmtInAnspruch

theorem hauptintervention_grenze :
    hauptintervention .ja false = .besteht ∧ hauptintervention .ja true = .nichtGeregelt ∧
    hauptintervention .nein false = .nichtGeregelt ∧ hauptintervention .offen false = .offen ∧
    hauptintervention .offen true = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Streitgenossenschaft
