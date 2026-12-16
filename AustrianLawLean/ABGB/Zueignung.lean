import AustrianLawLean.Grundlagen.Wertung

/-!
# Zueignung freistehender Sachen: Tierfang, zahme Tiere, verlassene Sachen (§§ 381 bis 387 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Eigenthume“, Titel und Art der unmittelbaren Erwerbung, „Die Zueignung“: § 381 (`NOR12018109`), § 382 (`NOR12018110`), § 383 (`NOR12018111`), § 384 (`NOR12018112`), § 385 (`NOR12018113`), § 386 (`NOR40032793`) und § 387 (`NOR12018115`). Fund und Schatz (§§ 388 bis 400) stehen in `ABGB.Fund`, der Eigentumserwerb durch Übergabe in `ABGB.Eigentum`.

Zitate:
* **§ 381 ABGB:** „Bey freystehenden Sachen besteht der Titel in der angebornen Freyheit, sie in Besitz zu nehmen. Die Erwerbungsart ist die Zueignung, wodurch man sich einer freystehenden Sache bemächtigt, in der Absicht, sie als die seinige zu behandeln.“
* **§ 382 ABGB:** „Freystehende Sachen können von allen Mitgliedern des Staates durch die Zueignung erworben werden, in so fern dieses Befugniß nicht durch politische Gesetze eingeschränkt ist, oder einigen Mitgliedern das Vorrecht der Zueignung zusteht.“
* **§ 383 ABGB:** „Dieses gilt insbesondere von dem Thierfange. Wem das Recht zu jagen oder zu fischen gebühre; wie der übermäßige Anwachs des Wildes gehemmet, und der vom Wilde verursachte Schade ersetzet werde; wie der Honigraub, der durch fremde Bienen geschieht, zu verhindern sey; ist in den politischen Gesetzen festgesetzt. Wie Wilddiebe zu bestrafen seyn, wird in den Strafgesetzen bestimmt.“
* **§ 384 ABGB:** „Häusliche Bienenschwärme und andere zahme oder zahm gemachte Thiere sind kein Gegenstand des freyen Thierfanges, vielmehr hat der Eigenthümer das Recht, sie auf fremdem Grunde zu verfolgen; doch soll er dem Grundbesitzer den ihm etwa verursachten Schaden ersetzen. Im Falle, daß der Eigenthümer des Mutterstockes den Schwarm durch zwey Tage nicht verfolgt hat; oder, daß ein zahm gemachtes Thier durch zwey und vierzig Tage von selbst ausgeblieben ist, kann sie auf gemeinem Grunde jedermann; auf dem seinigen der Grundeigenthümer für sich nehmen, und behalten.“
* **§ 385 ABGB:** „Keine Privat-Person ist berechtigt, die dem Staate durch die politischen Verordnungen vorbehaltenen Erzeugnisse sich zuzueignen.“
* **§ 386 ABGB:** „Bewegliche Sachen, welche der Eigenthümer nicht mehr als die seinigen behalten will, und daher verläßt, kann sich jedes Mitglied des Staates eigen machen. Im Zweifel ist nicht zu vermuten, dass jemand sein Eigentum aufgeben wolle; daher darf kein Finder eine gefundene Sache für verlassen ansehen und sich diese zueignen.“
* **§ 387 ABGB:** „In wie fern Grundstücke wegen gänzlicher Unterlassung ihres Anbaues, oder Gebäude wegen der unterlassenen Herstellung für verlassen anzusehen, oder einzuziehen seyn, bestimmen die politischen Gesetze.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 381 (3 Treffer, alle gelesen), § 382 (4, alle gelesen), § 383 (53 Treffer, die ersten zehn gelesen, die übrigen 43 nicht abgefragt), § 384 (2, alle gelesen), § 385 (0), § 386 (15 Treffer, die ersten zehn gelesen, die übrigen fünf nicht abgefragt), § 387 (4, alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **§ 381, OGH RS0010147** (`ECLI:AT:OGH0002:1991:RS0010147`, 1 Ob 26/91): »Aus der jedermann zustehenden Befugnis, sich herrenlose Sachen zuzueignen, erwächst kein subjektives Recht, andere Personen, die sich auf eben diese Freiheit berufen, an der Zueignung auszuschließen.« Das ist die Freiheit der „angebornen Freyheit“ des § 381; ein Ausschlussrecht kennt das Modell nicht. Der Rechtssatz des LG für ZRS Wien **RWZ0000218** (kein Auskunftsrecht aus dem Personenverzeichnis über herrenlose Grundstücke) und **RS0120655** (Fortsetzungsvereinbarungen, betrifft § 364c, siehe `ABGB.Veraeusserungsverbot`) sind nicht verwertet.
* **§ 382, OGH RS0010957** (`ECLI:AT:OGH0002:1972:RS0010957`, zuletzt 2015): Die auf § 382 beruhende Befugnis zum freien Fischfang sei durch das Reichsfischereigesetz vom 25. 4. 1885 grundsätzlich beseitigt worden; »seither können Fische nicht mehr als freistehende Sachen im Sinne des § 382 ABGB angesehen werden«, das Fischereirecht sei zu einem Privatrecht geworden, das durch die Fischereilandesgesetze bestimmten Rechtsträgern zugewiesen wurde. Das trägt `gesetzlichEingeschraenkt` als Wertung (der Verweis „durch politische Gesetze eingeschränkt“). **RS0010953:** Wer sein Altpapier in einen dafür vorgesehenen Sammelbehälter legt, gebe damit nicht seinen Besitz in der Absicht auf, das Papier zum Gegenstand der Aneignung durch jedermann zu machen (`altpapier_nicht_herrenlos`). **RS0130168, RS0010955:** gelesen (Sportfischerlizenzen, Ausdehnung eines Fischereirechts), nicht modelliert.
* **§ 383, OGH RS0010998, RS0009728, RS0110447, RS0010970, RS0011675, RS0016514, RS0103910, RS0011672, RS0010987, RS0133468:** zehn Rechtssätze zum Fischereirecht (Ersitzung, Typenzwang, Ausfluss des Gewässereigentums oder selbständiges dingliches Recht, Grunddienstbarkeit, Erwerb, Privatrecht, Vorkaufsrecht): gelesen, nicht modelliert; das Jagd- und Fischereirecht regeln nach § 383 die Landesgesetze.
* **§ 384, OGH RS0010960** (`ECLI:AT:OGH0002:1984:RS0010960`, 7 Ob 756/83): Aus der Gegenüberstellung der §§ 383 und 384 ergebe sich »zwingend die Unterscheidung danach, ob es sich um ein der wilden Gattung entsprechendes Tier oder aber um ein Tier handelt, das zwar einer Gattung der wilden Tiere angehört, als einzelnes Stück aber zahm gemacht wurde«; ein Anspruch des Jagdberechtigten auf Aneignung gelte nicht während der Verfolgungsfrist von 42 Tagen. **RS0012096** (`ECLI:AT:OGH0002:1921:RS0012096`): »Die Haftung des Eigentümers eines Tieres nach § 384 ABGB erstreckt sich nur auf den dem Grundbesitze an dem Grundstück selbst zugefügten Schaden.« Beides nicht modelliert.
* **§ 386, OGH RS0011006** (`ECLI:AT:OGH0002:1971:RS0011006`, zuletzt 1 Ob 513/93): »Die Herrenlosigkeit von Gegenständen wird nicht vermutet, sie ist vielmehr von dem der sie behauptet, zu beweisen.« Das trägt `herrenlosFeststehend` (im Zweifel nicht herrenlos). **RS0010953, RS0011004, RS0011009:** Altpapier in einem Sammelbehälter sei nicht herrenlos, der Besitz gelange in die Verfügungsgewalt des Aufstellers; wer es unbefugt wegnimmt, begehe Diebstahl. **RS0011011:** Ein stark beschädigtes Kraftfahrzeug ohne Kennzeichen, das mehr als fünf Monate neben der Straße stehe, könne als Indiz gelten, dass der Eigentümer es endgültig verlassen hat. **RWZ0000127** (LG für ZRS Wien): Rechtsirrtümliche Zurücklassung von Einrichtungsgegenständen bei Rückgabe des Mietobjekts sei keine Dereliktion.
* **§ 386 und § 387, OGH RS0110725** (`ECLI:AT:OGH0002:1998:RS0110725`, zuletzt 2025): »Es besteht die Möglichkeit der Preisgabe auch für unbewegliche Sachen.« **RS0110726:** Bei verbücherten Liegenschaften müsse die Preisgabe im öffentlichen Buch eingetragen werden; einzutragen sei die Herrenlosigkeit des Grundstücks, nicht die Löschung des Eigentums. **RS0127215** (`ECLI:AT:OGH0002:2011:RS0127215`): »Auch die Dereliktion von schlichtem Miteigentumsanteilen ist - so wie von Wohnungseigentum (5 Ob 197/02k) – unzulässig.« **RS0133428:** Die Dienstbarkeit eines Geh- und Fahrrechts stehe der Dereliktion der belasteten Liegenschaft nicht entgegen. Siehe Spannungen.

## Spannungen

### § 386: Die Preisgabe erfasst nach der Rechtsprechung auch unbewegliche Sachen
**Art:** Ergänzung

**Wortlaut:** § 386 „Bewegliche Sachen, welche der Eigenthümer nicht mehr als die seinigen behalten will, und daher verläßt, kann sich jedes Mitglied des Staates eigen machen.“ (`NOR40032793`); § 387 „In wie fern Grundstücke wegen gänzlicher Unterlassung ihres Anbaues, oder Gebäude wegen der unterlassenen Herstellung für verlassen anzusehen, oder einzuziehen seyn, bestimmen die politischen Gesetze.“ (`NOR12018115`)

**Rechtsprechung:** OGH RS0110725: »Es besteht die Möglichkeit der Preisgabe auch für unbewegliche Sachen.« OGH RS0127215: »Auch die Dereliktion von schlichtem Miteigentumsanteilen ist - so wie von Wohnungseigentum (5 Ob 197/02k) – unzulässig.«

**Modell:** `herrenlos386` hat zwei Lesarten (`Lesart386`). Nach dem Wortlaut des § 386 gibt es die Aneignung verlassener Sachen nur bei beweglichen Sachen; für Grundstücke verweist § 387 auf die politischen Gesetze. Nach der Rechtsprechung ist die Preisgabe auch bei unbeweglichen Sachen möglich, nicht bei schlichten Miteigentumsanteilen und Wohnungseigentum. Die Lesarten gehen genau bei verlassenen Liegenschaften auseinander, die nicht schlichtes Miteigentum sind (`lesarten_weichen_ab_gdw`). Die Eintragung der Herrenlosigkeit im Grundbuch (RS0110726) und der Erwerb nach der Preisgabe sind nicht modelliert.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 382 „in so fern dieses Befugniß nicht durch politische Gesetze eingeschränkt ist, oder einigen Mitgliedern das Vorrecht der Zueignung zusteht“: Der Wortlaut verweist auf andere Gesetze (Jagd, Fischerei, § 383); das Modell nimmt die Einschränkung und das Vorrecht als Wertungen der Eingabe (gesetzlichEingeschraenkt, vorrechtAnderer), nicht als Inhalt der Landesgesetze.
* § 384 „durch zwey Tage“ und „durch zwey und vierzig Tage“: Ob die Frist mit vollendeten Tagen läuft und ob der Tag des Entkommens mitzählt, sagt der Wortlaut nicht; das Modell zählt vollendete Tage ohne Verfolgung beziehungsweise Ausbleiben und lässt die Zahl genügen (`aneignungMoeglich`: zwei beziehungsweise 42 Tage).
* § 384 „andere zahme oder zahm gemachte Thiere“ (erster Satz) gegenüber „ein zahm gemachtes Thier“ (zweiter Satz): Die Frist von 42 Tagen nennt der zweite Satz nur für das zahm gemachte Tier; für ein von Natur zahmes Tier (Haustier) sagt der Wortlaut zur Aneignung nach Fristablauf nichts. Das Modell gibt dafür `offen` (`zahmes_tier_nach_frist_offen`).
* § 384 „auf gemeinem Grunde jedermann; auf dem seinigen der Grundeigenthümer“: Der Wortlaut nennt zwei Arten von Grund; das Modell kennt nur diese beiden (`Grund`) und liest „auf dem seinigen“ als den Grund des Grundeigentümers, der die Tiere für sich nimmt.
* § 385 „durch die politischen Verordnungen vorbehaltenen Erzeugnisse“: Welche Erzeugnisse vorbehalten sind, steht nicht im ABGB; das Modell nimmt den Vorbehalt als Tatsache der Eingabe (staatlichVorbehalten).
* § 386 Satz 2 „darf kein Finder eine gefundene Sache für verlassen ansehen“: Der Wortlaut nimmt dem Finder die Zueignung; ob ein Dritter, der die Sache nicht gefunden hat, sie bei feststehender Preisgabe sich zueignen darf, regelt Satz 1; das Modell trennt beides (`finderZueignung386`, `herrenlos386`).

## Befunde

* **§§ 381, 382, 385: Die Zueignung erwirbt Eigentum, wenn die Sache freistehend ist, jemand sich ihrer in der Absicht bemächtigt, sie als die seinige zu behandeln, keine politische Verordnung sie dem Staat vorbehält und weder gesetzliche Einschränkung noch fremdes Vorrecht entgegensteht (`zueignungWirksam`, `zueignung_gdw`, `ohne_absicht_keine_zueignung`, `staatlicher_vorbehalt_schliesst_aus`, `einschraenkung_schliesst_aus`, `vorrecht_schliesst_aus`).**
* **§ 384: Zahme Tiere werden nach der Frist (zwei Tage beim Bienenschwarm, 42 Tage beim zahm gemachten Tier) auf gemeinem Grund von jedermann, auf privatem vom Grundeigentümer zugeeignet; davor nie (`aneignungMoeglich`, `berechtigter384`, `bienen_grenze`, `zahm_gemacht_grenze`, `vor_frist_nie`, `zahmes_tier_nach_frist_offen`, `gemeiner_grund_jedermann`).**
* **§ 386: Eine bewegliche Sache ist herrenlos, wenn der Eigentümer den Besitz aufgegeben und die Absicht hat, sie nicht mehr zu behalten; im Zweifel nicht, und ein Finder darf eine gefundene Sache nie für verlassen ansehen (`herrenlos386`, `herrenlos_gdw`, `im_zweifel_nicht_herrenlos`, `finderZueignung386`, `finder_nie`, `altpapier_nicht_herrenlos`).**
* **Spannung Ergänzung (§§ 386, 387): Verlassene unbewegliche Sachen sind nach dem Wortlaut nicht erfasst, nach der Rechtsprechung außer bei schlichtem Miteigentum doch (`lesarten_weichen_ab_gdw`, `miteigentumsanteil_nie`, `wortlaut_unbeweglich_nie`).**

**Annahmen:** (1) Tatsachen (freistehend, Bemächtigung, Absicht, Besitzaufgabe, Tage) sind Pflichteingaben; Wertungen (gesetzliche Einschränkung, Vorrecht, Wille zur Aufgabe des Eigentums) sind `Wertung` ohne Voreinstellung. (2) Die Fristen des § 384 zählen vollendete Tage (siehe Wortlautfragen). (3) Beim Rechtssatz RS0127215 gilt der Ausschluss der Dereliktion für Miteigentumsanteile in der Lesart der Rechtsprechung (Tatsache `miteigentumsanteil`).

## Nicht modelliert

* Jagd- und Fischereirecht (§ 383, Landesgesetze, RS0010998 und weitere), der Honigraub, der Wildschaden, der Schadenersatz des Tiereigentümers an den Grundbesitzer (§ 384, RS0012096) und die Rechte des Jagdberechtigten an zahm gemachten Einzelstücken (RS0010960), die dem Staat vorbehaltenen Erzeugnisse (§ 385), die Beute (§ 402, siehe `ABGB.SchatzArbeitsleuteRettung`), die Einziehung unbebauter Grundstücke (§ 387), die Eintragung der Herrenlosigkeit im Grundbuch (RS0110726) und die Beweislast im Prozess (RS0011006: nur als Ausgang `offen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 381 bis 387 ABGB (Aneignung herrenloser Sachen, Tiere, Bienen, Berechtigter, Lesarten zu Herrenlosigkeit), OGH RS0110725, RS0127215 | `zueignung_gdw`, `bienen_grenze`, `zahm_gemacht_grenze`, `vor_frist_nie`, `herrenlos_gdw`, `im_zweifel_nicht_herrenlos`, `lesarten_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.Zueignung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 381, 382, 385: Zueignung freistehender Sachen -/

/-- §§ 381, 382 und 385: Erwirbt, wer sich einer Sache zueignet, das Eigentum? Voraussetzungen: Die Sache ist freistehend (`freistehend`), der Zueignende bemächtigt sich ihrer (`bemaechtigt`) in der Absicht, sie als die seinige zu
    behandeln (`absicht`), kein Erzeugnis, das dem Staat durch politische Verordnung vorbehalten ist (`staatlichVorbehalten`, § 385), keine gesetzliche Einschränkung der Befugnis (`gesetzlichEingeschraenkt`, Wertung) und kein
    Vorrecht anderer (`vorrechtAnderer`, Wertung; § 382). -/
def zueignungWirksam (freistehend bemaechtigt absicht staatlichVorbehalten : Bool) (gesetzlichEingeschraenkt vorrechtAnderer : Wertung) : Wertung :=
  und (ofBool (freistehend && bemaechtigt && absicht && !staatlichVorbehalten)) (nicht (oder gesetzlichEingeschraenkt vorrechtAnderer))

/-- **Befund (§§ 381, 382, 385):** Die Zueignung ist feststehend wirksam genau dann, wenn alle vier Tatsachen vorliegen und weder gesetzliche Einschränkung noch fremdes Vorrecht feststehen. -/
theorem zueignung_gdw (f b a v : Bool) (e r : Wertung) :
    zueignungWirksam f b a v e r = ja ↔ ((f = true ∧ b = true ∧ a = true ∧ v = false) ∧ e = nein ∧ r = nein) := by
  cases f <;> cases b <;> cases a <;> cases v <;> cases e <;> cases r <;>
    simp [zueignungWirksam, Wertung.und, Wertung.oder, Wertung.nicht, ofBool]

/-- **Befund (§ 381 „in der Absicht, sie als die seinige zu behandeln“):** Ohne diese Absicht erwirbt niemand durch bloßes Bemächtigen, wie die Wertungen auch ausfallen. -/
theorem ohne_absicht_keine_zueignung (f b v : Bool) (e r : Wertung) : zueignungWirksam f b false v e r = nein := by
  cases f <;> cases b <;> cases v <;> cases e <;> cases r <;> rfl

/-- **Befund (§ 385):** Was dem Staat vorbehalten ist, kann sich keine Privatperson zueignen, auch wenn die Sache freistehend ist. -/
theorem staatlicher_vorbehalt_schliesst_aus (f b a : Bool) (e r : Wertung) : zueignungWirksam f b a true e r = nein := by
  cases f <;> cases b <;> cases a <;> cases e <;> cases r <;> rfl

/-- **Befund (§ 382 „durch politische Gesetze eingeschränkt“):** Steht eine gesetzliche Einschränkung fest, ist die Zueignung nicht wirksam (etwa bei Fischen nach dem Fischereirecht, RS0010957). -/
theorem einschraenkung_schliesst_aus (f b a v : Bool) (r : Wertung) : zueignungWirksam f b a v ja r = nein := by
  cases f <;> cases b <;> cases a <;> cases v <;> cases r <;> rfl

/-- **Befund (§ 382 „oder einigen Mitgliedern das Vorrecht der Zueignung zusteht“):** Steht ein fremdes Vorrecht fest, ist die Zueignung nicht wirksam. -/
theorem vorrecht_schliesst_aus (f b a v : Bool) (e : Wertung) : zueignungWirksam f b a v e ja = nein := by
  cases f <;> cases b <;> cases a <;> cases v <;> cases e <;> rfl

/-! ## § 384: Häusliche Bienenschwärme und zahme Tiere -/

/-- Die Art des Tieres nach § 384. -/
inductive Tierart where
  /-- Ein häuslicher Bienenschwarm (zwei Tage ohne Verfolgung durch den Eigentümer des Mutterstocks). -/
  | bienenschwarm
  /-- Ein zahm gemachtes Tier (42 Tage von selbst ausgeblieben). -/
  | zahmGemachtesTier
  /-- Ein von Natur zahmes Tier (Haustier): Der Wortlaut nennt für die Aneignung keine Frist. -/
  | zahmesTier
  deriving DecidableEq, Repr

/-- Der Grund, auf dem das Tier sich befindet (§ 384 Satz 2). -/
inductive Grund where
  /-- „Gemeiner Grund“. -/
  | gemein
  /-- Der Grund eines Privaten, der Grundeigentümer. -/
  | privat
  deriving DecidableEq, Repr

/-- Wer sich das Tier nach Ablauf der Frist aneignen darf. -/
inductive Berechtigter where
  /-- Jedermann (auf gemeinem Grund). -/
  | jedermann
  /-- Der Grundeigentümer (auf seinem Grund). -/
  | grundeigentuemer
  deriving DecidableEq, Repr

/-- § 384 Satz 2: Darf das Tier zugeeignet werden? `tage`: vollendete Tage, an denen der Eigentümer den Schwarm nicht verfolgt hat beziehungsweise das zahm gemachte Tier von selbst ausgeblieben ist. Beim Bienenschwarm genügen zwei
    Tage, beim zahm gemachten Tier 42; beim von Natur zahmen Tier sagt der Wortlaut nach Ablauf von 42 Tagen nichts (`offen`), davor `nein`. -/
def aneignungMoeglich (art : Tierart) (tage : Nat) : Wertung :=
  match art with
  | .bienenschwarm => ofBool (decide (2 ≤ tage))
  | .zahmGemachtesTier => ofBool (decide (42 ≤ tage))
  | .zahmesTier => if 42 ≤ tage then offen else nein

/-- § 384 Satz 2: „auf gemeinem Grunde jedermann; auf dem seinigen der Grundeigenthümer“. -/
def berechtigter384 : Grund → Berechtigter
  | .gemein => .jedermann
  | .privat => .grundeigentuemer

/-- **Befund (§ 384 „durch zwey Tage“, Grenze beidseitig):** Der Bienenschwarm darf nach zwei Tagen, nicht nach einem Tag zugeeignet werden. -/
theorem bienen_grenze (t : Nat) : aneignungMoeglich .bienenschwarm t = ja ↔ 2 ≤ t := by
  by_cases h : 2 ≤ t <;> simp [aneignungMoeglich, h, ofBool]

/-- **Befund (§ 384 „durch zwey und vierzig Tage“, Grenze beidseitig):** Das zahm gemachte Tier darf nach 42 Tagen, nicht nach 41 zugeeignet werden. -/
theorem zahm_gemacht_grenze (t : Nat) : aneignungMoeglich .zahmGemachtesTier t = ja ↔ 42 ≤ t := by
  by_cases h : 42 ≤ t <;> simp [aneignungMoeglich, h, ofBool]

/-- **Befund (§ 384 Satz 1 „kein Gegenstand des freyen Thierfanges“):** Vor Ablauf der Frist darf in keiner Tierart zugeeignet werden: bei weniger als zwei Tagen ist die Aneignung bei keiner Art möglich. -/
theorem vor_frist_nie (a : Tierart) (t : Nat) (h : t < 2) : aneignungMoeglich a t = nein := by
  have h1 : ¬ 2 ≤ t := by omega
  have h42 : ¬ 42 ≤ t := by omega
  cases a <;> simp [aneignungMoeglich, ofBool, h1, h42]

/-- **Befund (Wortlautfrage „zahm gemachtes Thier“):** Beim von Natur zahmen Tier bleibt die Aneignung nach 42 Tagen offen, davor ausgeschlossen. -/
theorem zahmes_tier_nach_frist_offen :
    aneignungMoeglich .zahmesTier 41 = nein ∧ aneignungMoeglich .zahmesTier 42 = offen := by
  decide

/-- **Befund (§ 384 „auf gemeinem Grunde jedermann“):** Auf gemeinem Grund darf jedermann zugreifen, auf privatem nur der Grundeigentümer. -/
theorem gemeiner_grund_jedermann :
    berechtigter384 .gemein = .jedermann ∧ berechtigter384 .privat = .grundeigentuemer := ⟨rfl, rfl⟩

/-! ## § 386: Preisgabe und Aneignung verlassener Sachen -/

/-- Die Lesarten zu § 386 und unbeweglichen Sachen (siehe Spannungen im Dateikopf). -/
inductive Lesart386 where
  /-- Wortlaut: § 386 erfasst bewegliche Sachen. -/
  | wortlaut
  /-- OGH RS0110725, RS0127215: Die Preisgabe ist auch bei unbeweglichen Sachen möglich, nicht bei schlichtem Miteigentum. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 386: Ist die Sache herrenlos, weil der Eigentümer sie verlassen hat? `besitzAufgegeben`: Der Eigentümer hat den Besitz aufgegeben; `aufgabewille` (Wertung): Er will sie nicht mehr als die seinige behalten.
    `beweglich`: bewegliche Sache; `miteigentumsanteil`: schlichter Miteigentumsanteil oder Wohnungseigentum (RS0127215). Unbewegliche Sachen: Wortlaut `nein` (§ 387 verweist auf die politischen Gesetze), Rechtsprechung wie bei
    beweglichen, außer bei schlichtem Miteigentum (`nein`). -/
def herrenlos386 (l : Lesart386) (beweglich miteigentumsanteil besitzAufgegeben : Bool) (aufgabewille : Wertung) : Wertung :=
  let preisgabe := und (ofBool besitzAufgegeben) aufgabewille
  match l, beweglich with
  | _, true => preisgabe
  | .wortlaut, false => nein
  | .rechtsprechung, false => if miteigentumsanteil then nein else preisgabe

/-- Eine Bool-Sicht, die nur „feststehend herrenlos“ meldet (im Zweifel nicht herrenlos, § 386 Satz 2 und RS0011006). `false` heißt „nicht feststehend“, nicht „sicher nicht herrenlos“. -/
def herrenlosFeststehend (l : Lesart386) (beweglich miteigentumsanteil besitzAufgegeben : Bool) (aufgabewille : Wertung) : Bool :=
  decide (herrenlos386 l beweglich miteigentumsanteil besitzAufgegeben aufgabewille = ja)

/-- **Befund (§ 386 Satz 1):** Eine bewegliche Sache ist feststehend herrenlos genau dann, wenn der Besitz aufgegeben ist und der Wille, sie nicht mehr zu behalten, feststeht. -/
theorem herrenlos_gdw (l : Lesart386) (m b : Bool) (w : Wertung) :
    herrenlos386 l true m b w = ja ↔ (b = true ∧ w = ja) := by
  cases l <;> cases b <;> cases w <;> simp [herrenlos386, Wertung.und, ofBool]

/-- **Befund (§ 386 Satz 2 „Im Zweifel ist nicht zu vermuten“):** Bleibt der Wille zur Aufgabe des Eigentums offen, ist die Sache nicht feststehend herrenlos; das Ergebnis bleibt `offen`, es wird nicht zu `ja`. -/
theorem im_zweifel_nicht_herrenlos (l : Lesart386) (m : Bool) :
    herrenlos386 l true m true offen = offen ∧ herrenlosFeststehend l true m true offen = false := by
  cases l <;> cases m <;> decide

/-- § 386 Satz 2: Darf ein Finder eine gefundene Sache für verlassen ansehen und sich zueignen? Nie, auch wenn die Preisgabe der Sache feststeht. Hat jemand die Sache nicht gefunden, entscheidet `herrenlos386`; die
    Zueignung selbst regeln §§ 381, 382. -/
def finderZueignung386 (gefunden : Bool) (herrenlos : Wertung) : Wertung :=
  if gefunden then nein else herrenlos

/-- **Befund (§ 386 Satz 2 „darf kein Finder“):** Der Finder darf eine gefundene Sache nie als verlassen ansehen und sich zueignen. -/
theorem finder_nie (h : Wertung) : finderZueignung386 true h = nein := rfl

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen bei unbeweglichen Sachen auseinander, wenn der Eigentümer den Besitz aufgegeben hat, will und kein schlichter Miteigentumsanteil vorliegt: Wortlaut `nein`, Rechtsprechung `ja`. -/
theorem lesarten_weichen_ab_gdw (m b : Bool) (w : Wertung) :
    herrenlos386 .wortlaut false m b w ≠ herrenlos386 .rechtsprechung false m b w ↔ (m = false ∧ b = true ∧ w ≠ nein) := by
  cases m <;> cases b <;> cases w <;> simp [herrenlos386, Wertung.und, ofBool]

/-- **Befund (RS0127215):** Ein schlichter Miteigentumsanteil ist in keiner Lesart herrenlos zu machen. -/
theorem miteigentumsanteil_nie (l : Lesart386) (b : Bool) (w : Wertung) : herrenlos386 l false true b w = nein := by
  cases l <;> cases b <;> cases w <;> rfl

/-- **Befund (Wortlaut):** Nach dem Wortlaut sind unbewegliche Sachen nie nach § 386 herrenlos. -/
theorem wortlaut_unbeweglich_nie (m b : Bool) (w : Wertung) : herrenlos386 .wortlaut false m b w = nein := by
  cases m <;> cases b <;> cases w <;> rfl

/-- **Beispiel (RS0010953, RS0011004):** Wer sein Altpapier in einen dafür aufgestellten Sammelbehälter legt, gibt zwar den Besitz auf, will es aber nicht jedermann zur Aneignung überlassen (Wille `nein`): nicht herrenlos; steht der Wille
    zur Aufgabe fest (`ja`), ist die Sache herrenlos; ohne Besitzaufgabe nie. -/
theorem altpapier_nicht_herrenlos (l : Lesart386) :
    herrenlos386 l true false true nein = nein ∧ herrenlos386 l true false true ja = ja ∧ herrenlos386 l true false false ja = nein := by
  cases l <;> decide

/-- **Beispiele (§§ 381 bis 386):** Ein freistehendes Reh ohne gesetzliche Einschränkung und Vorrecht wird durch Zueignung erworben (Annahme: dem Zueignenden stehen keine Jagdvorschriften entgegen); fehlt die Absicht oder ist
    das Erzeugnis dem Staat vorbehalten, nicht; ist die Einschränkung offen, bleibt es offen; der Bienenschwarm darf auf gemeinem Grund von jedermann nach zwei Tagen zugeeignet werden, nicht nach einem. -/
theorem beispiele_zueignung :
    zueignungWirksam true true true false nein nein = ja ∧ zueignungWirksam true true false false nein nein = nein ∧
    zueignungWirksam true true true true nein nein = nein ∧ zueignungWirksam true true true false offen nein = offen ∧
    aneignungMoeglich .bienenschwarm 1 = nein ∧ aneignungMoeglich .bienenschwarm 2 = ja ∧
    aneignungMoeglich .zahmGemachtesTier 41 = nein ∧ aneignungMoeglich .zahmGemachtesTier 42 = ja := by
  decide

/-- **Befund (§ 386 Satz 2):** „Feststehend herrenlos“ meldet die Bool-Sicht genau dann, wenn die Wertung `ja` ist; `nein` und `offen` melden `false`. -/
theorem feststehend_gdw (l : Lesart386) (b m g : Bool) (w : Wertung) :
    herrenlosFeststehend l b m g w = true ↔ herrenlos386 l b m g w = ja := by
  simp [herrenlosFeststehend]

/-- **Beispiel (§ 386):** Bewegliche Sache, besitzaufgegeben, Aufgabewille feststeht, kein Miteigentumsanteil: feststehend herrenlos. -/
theorem feststehend_beispiel (l : Lesart386) : herrenlosFeststehend l true false true ja = true := by
  cases l <;> decide

end AustrianLawLean.ABGB.Zueignung
