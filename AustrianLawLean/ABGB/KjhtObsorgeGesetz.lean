import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit

/-!
# Obsorge des Kinder- und Jugendhilfeträgers kraft Gesetzes: Findelkinder, minderjährige Mütter, unbegleitete Minderjährige, Zuständigkeit der Länder (§§ 207, 207a, 212 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 207 (`NOR40193044`), § 207a (`NOR40277957`), § 212 (`NOR40277956`). Die Betrauung einer anderen Person und der Nachrang des Trägers (§§ 204, 209) stehen in `ObsorgeAnderePerson`, die übrigen Aufgaben des Trägers (§§ 208, 210, 211) in `KjhtAufgaben`.

Zitate:
* **§ 207 ABGB:** „Wird ein minderjähriges Kind im Inland gefunden und sind dessen Eltern unbekannt, so ist kraft Gesetzes der Kinder- und Jugendhilfeträger mit der Obsorge betraut. Dies gilt für den Bereich der Vermögensverwaltung und der Vertretung auch, wenn ein Kind im Inland geboren wird und dessen unverheiratete Mutter minderjährig ist.“
* **§ 207a Abs 1 ABGB:** „Wird ein Kind, das das 18. Lebensjahr noch nicht vollendet hat und das 1. nicht zum Aufenthalt im Inland berechtigt ist oder einen Antrag auf internationalen Schutz gestellt oder ein vorübergehendes Aufenthaltsrecht für Vertriebene hat und 2. nicht von einer volljährigen mit der Obsorge betrauten Person begleitet wird, im Inland angetroffen (unbegleiteter Minderjähriger), so ist kraft Gesetzes der Kinder- und Jugendhilfeträger mit der Obsorge betraut.“
* **§ 207a Abs 2 ABGB:** „Durch die Obsorge des Kinder- und Jugendhilfeträgers nach Abs. 1 wird die Obsorge der Eltern bzw. anderer Personen in Bezug auf den unbegleiteten Minderjährigen nicht berührt. Der Kinder- und Jugendhilfeträger hat die Obsorge in jenem Umfang auszuüben, in dem die Eltern bzw. andere mit der Obsorge betraute Personen dazu nicht in der Lage sind.“
* **§ 207a Abs 3 ABGB:** „Hält der Kinder- und Jugendhilfeträger das Kind insbesondere aufgrund der vorliegenden Urkunden, seines körperlichen Erscheinungsbildes, eines Gesprächs mit diesem und seiner psychischen Reife sowie von allenfalls bereits vorliegenden Ergebnissen der Altersdiagnosen durch andere Behörden oder Gerichte für volljährig, so hat er es darüber möglichst verständlich zu informieren. Behauptet das Kind ungeachtet dessen, dass es minderjährig sei, so hat er – außer im Fall des Abs. 4 – die gerichtliche Entscheidung darüber zu beantragen, ob die Obsorge nach Abs. 1 besteht. Ebenso hat der Kinder- und Jugendhilfeträger vorzugehen, wenn aus seiner Sicht Zweifel an der Minderjährigkeit bestehen. Bis zur gerichtlichen Entscheidung hat der Kinder- und Jugendhilfeträger, wenn nicht ein Fall des Abs. 4 vorliegt, von der Minderjährigkeit des Kindes auszugehen. Das Kind ist berechtigt, selbst einen Antrag auf Feststellung der Obsorge bei Gericht zu stellen. Über seine gerichtlichen Antrags- bzw. Anregungsrechte hat der Kinder- und Jugendhilfeträger das Kind möglichst verständlich zu informieren.“
* **§ 207a Abs 4 ABGB:** „Der Kinder- und Jugendhilfeträger hat keine gerichtliche Entscheidung nach Abs. 3 zu beantragen, wenn das Kind die Minderjährigkeit in offenkundig rechtsmissbräuchlicher Absicht behauptet.“
* **§ 207a Abs 5 ABGB:** „Ist für das Gericht weder die Volljährigkeit noch die Minderjährigkeit eindeutig feststellbar, so ist davon auszugehen, dass das Kind das 18. Lebensjahr noch nicht vollendet hat.“
* **§ 207a Abs 6 ABGB:** „Vertretungshandlungen, die der Kinder- und Jugendhilfeträger vor einer gerichtlichen Entscheidung nach Abs. 3 gesetzt hat, bleiben auch dann wirksam, wenn das Gericht feststellt, dass die Obsorge des Kinder- und Jugendhilfeträgers nicht besteht.“
* **§ 212 Abs 1 ABGB:** „Sofern nicht anderes angeordnet ist, fallen die Aufgaben dem Bundesland als Kinder- und Jugendhilfeträger zu, in dem das minderjährige Kind seinen gewöhnlichen Aufenthalt, mangels eines solchen im Inland seinen Aufenthalt hat. Fehlt ein Aufenthalt im Inland, so ist, sofern das minderjährige Kind österreichischer Staatsbürger ist, für im Inland zu besorgende Aufgaben das Bundesland als Kinder- und Jugendhilfeträger zuständig, in dem der Minderjährige seinen letzten Aufenthalt gehabt hat, dann dasjenige, in dem ein Elternteil seinen Aufenthalt hat oder zuletzt gehabt hat.“
* **§ 212 Abs 2 ABGB:** „Verlegt das minderjährige Kind seinen Aufenthalt in ein anderes Bundesland, so kann der Kinder- und Jugendhilfeträger seine Aufgaben dem anderen mit dessen Zustimmung übertragen. Verlegt ein unbegleiteter Minderjähriger nach § 207a seinen Aufenthalt nicht nur für kurze Zeit in ein anderes Bundesland, so geht die Zuständigkeit auf den Kinder- und Jugendhilfeträger des Bundeslands über, in dem sich das Kind aufhält.“
* **§ 212 Abs 3 ABGB:** „Von einem Zuständigkeitswechsel nach Abs. 2 ist das Gericht zu verständigen, wenn es mit Angelegenheiten des Kindes bereits befasst war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026 (Justiz, mit Text): `ris.py judikatur "ABGB §207"` (1 Treffer), `§207a` (0), `§212` (32, davon die ersten zehn gelesen). VwGH und VfGH nicht abgefragt.
* **OGH RS0130956** (4Ob150/16m, 30. 8. 2016, `ECLI:AT:OGH0002:2016:RS0130956`, § 207): »§ 207 ABGB findet keine Anwendung, wenn die Eltern bekannt, aber abwesend sind.«
* Zu § 207a liegt im RIS (Justiz) keine Rechtsprechung vor. Die gelesenen Treffer zu § 212 betreffen den alten § 212 (Sachwalterschaft, Vertretung durch den Jugendwohlfahrtsträger; heute § 208, siehe `KjhtAufgaben`) und werden hier nicht verwertet.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder als Lesart führt:**
* § 207 Satz 1: „sind dessen Eltern unbekannt“. RS0130956 stellt klar, dass bekannte, aber abwesende Eltern nicht genügen; das Modell führt „unbekannt“ als Tatsache und bildet die Abgrenzung nur über sie ab (`bekannte_eltern_nicht_207`).
* § 207 Satz 2: Der Wortlaut sagt „Dies gilt für den Bereich der Vermögensverwaltung und der Vertretung auch“. Das Modell führt dafür einen eigenen Umfang (nur Vermögensverwaltung und Vertretung) und trifft für die Pflege und Erziehung nach Satz 2 keine Aussage (`umfang_satz2`).
* § 207a Abs 1: „nicht zum Aufenthalt im Inland berechtigt ist oder einen Antrag auf internationalen Schutz gestellt oder ein vorübergehendes Aufenthaltsrecht für Vertriebene hat“. Das Modell liest die drei Merkmale als Auswahl (`unbegleitet_gdw`); der Wortlaut ordnet sie nicht eindeutig einander zu.
* § 207a Abs 3 Satz 2 und 3 und Abs 4: Satz 2 nennt ausdrücklich die Ausnahme „außer im Fall des Abs. 4“; Satz 3 („Ebenso hat der Kinder- und Jugendhilfeträger vorzugehen, wenn aus seiner Sicht Zweifel an der Minderjährigkeit bestehen“) nennt sie nicht, Abs 4 verwendet aber allgemein die „Entscheidung nach Abs. 3“. Ob die Ausnahme auch den Zweifelsfall erfasst, sagt der Wortlaut nicht; das Modell führt beide Lesarten und beweist, dass sie nur abweichen, wenn Zweifel bestehen und das Kind die Minderjährigkeit behauptet (`lesarten_antragspflicht_weichen_nur_ab`, `lesarten_antragspflicht_beispiel`).
* § 207a Abs 3 und 5: Abs 3 Satz 4 lässt den Kinder- und Jugendhilfeträger bis zur gerichtlichen Entscheidung von Minderjährigkeit ausgehen, Abs 5 das Gericht bei nicht eindeutiger Feststellbarkeit. Das Modell führt beides getrennt (`traeger_geht_von_minderjaehrigkeit_aus`, `abs5_im_zweifel_minderjaehrig`). Die Abbildung der offenen Wertung auf „ja“ bei Abs 5 ist nicht monoton; das ist die Wirkung der Auslegungsregel.
* § 207a Abs 2: „in jenem Umfang auszuüben, in dem die Eltern bzw. andere ... dazu nicht in der Lage sind“. Ob die Eltern dazu in der Lage sind, ist eine Wertung; das Modell führt sie als Eingabe (`traeger_uebt_aus_gdw`).
* § 212 Abs 1 Satz 1 und Abs 2 Satz 1: Nach Abs 1 fallen die Aufgaben dem Land des gewöhnlichen Aufenthalts zu; Abs 2 Satz 1 lässt bei einer Verlegung die Übertragung mit Zustimmung zu. Ob die Zuständigkeit bei einer Verlegung ohne Übertragung beim bisherigen Land bleibt oder dem neuen zufällt, sagt der Wortlaut nicht; das Modell trifft dafür keine Aussage (`nicht_unbegleitet_nur_mit_uebertragung`).
* § 212 Abs 2 Satz 2: „nicht nur für kurze Zeit“ ist eine Wertung; das Modell führt sie als Eingabe und lässt das Ergebnis offen, solange sie offen ist (`unbegleitet_offen_keine_aussage`).
* § 212 Abs 1 Satz 2: Der Wortlaut nennt zuerst das Land des letzten Aufenthalts des Minderjährigen und „dann“ das eines Elternteils; das Modell liest das als Rangfolge und nicht als Wahl (`zustaendig_rangfolge`, `zustaendig_elternteil_nachrangig`).

## Befunde

* **§ 207: Ein im Inland gefundenes minderjähriges Kind mit unbekannten Eltern steht kraft Gesetzes in der Obsorge des Kinder- und Jugendhilfeträgers; bei einer minderjährigen unverheirateten Mutter eines im Inland geborenen Kindes gilt das für Vermögensverwaltung und Vertretung (`kraft_gesetzes_gdw`, `umfang_satz2`, `bekannte_eltern_nicht_207`).**
* **§ 207a Abs 1: Der Kinder- und Jugendhilfeträger ist kraft Gesetzes betraut, wenn ein unbegleiteter Minderjähriger im Inland angetroffen wird (`unbegleitet_gdw`, `begleiteter_nicht_unbegleitet`, `volljaehrig_nicht_unbegleitet`).**
* **§ 207a Abs 3 bis 6: Antragspflicht bei behaupteter Minderjährigkeit, Ausnahme bei offenkundigem Rechtsmissbrauch, im Zweifel minderjährig, Vertretungshandlungen bleiben wirksam (`antrag_bei_behauptung`, `abs4_keine_antragspflicht`, `abs5_im_zweifel_minderjaehrig`, `vertretungshandlung_bleibt_wirksam`).**
* **§ 212: Zuständig ist das Land des gewöhnlichen Aufenthalts, sonst des Aufenthalts im Inland, bei Staatsbürgern ohne Inlandsaufenthalt nach Rangfolge das Land des letzten Aufenthalts oder eines Elternteils; bei Verlegung eines unbegleiteten Minderjährigen geht die Zuständigkeit mit auf das neue Land über (`zustaendig_gewoehnlich`, `zustaendig_rangfolge`, `unbegleitet_wechsel`).**

**Annahmen:** (1) Das Alter ist das in vollendeten Lebensjahren; „minderjährig“ heißt unter 18 (§ 21 Abs 2, siehe `Geschaeftsfaehigkeit`). (2) Wertungen kommen als Eingabe; „feststehend schlägt offen“. (3) `none` und `keineAussage` heißen: Das Modell trifft keine Aussage; die Obsorge kann sich dann aus anderen Vorschriften ergeben. (4) Die Aufenthalte eines Kindes sind als Option je Bundesland geführt; fehlende Aufenthalte sind `none`.

## Nicht modelliert

* § 207: der Begriff „gefunden“ und „unbekannt“ im Einzelnen; die weiteren Aufgaben des Trägers (§§ 208 bis 211).
* § 207a Abs 1: die Begriffe „Antrag auf internationalen Schutz“ und „vorübergehendes Aufenthaltsrecht für Vertriebene“ im Einzelnen (Fremdenrecht, nicht Teil dieses Moduls).
* § 207a Abs 3 Satz 1, 5, 6: die Information des Kindes und sein Recht, selbst die Feststellung zu beantragen; die Altersdiagnose.
* § 207a Abs 2 Satz 1: Dass die Obsorge der Eltern unberührt bleibt, ist nur zitiert.
* § 212 Abs 1 Satz 1 („Sofern nicht anderes angeordnet ist“): die abweichenden Anordnungen; § 212 Abs 3: die Form der Verständigung des Gerichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 207, 207a, 212 ABGB, OGH RS0130956 | `kraft_gesetzes_gdw`, `bekannte_eltern_nicht_207`, `unbegleitet_gdw`, `lesarten_antragspflicht_weichen_nur_ab`, `zustaendig_rangfolge`, `unbegleitet_wechsel`

namespace AustrianLawLean.ABGB.KjhtObsorgeGesetz

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.ABGB.Geschaeftsfaehigkeit (minderjaehrig)

/-! ## Findelkind und minderjährige Mutter (§ 207 ABGB) -/

/-- Der Umfang der Obsorge des Trägers kraft Gesetzes nach § 207. -/
inductive Umfang207 where
  /-- Die Obsorge im Ganzen (Satz 1). -/
  | gesamt
  /-- Nur Vermögensverwaltung und Vertretung (Satz 2). -/
  | vermoegenUndVertretung
  /-- § 207 begründet keine Obsorge; das Modell trifft keine weitere Aussage. -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 207 Satz 1: Das minderjährige Kind wird im Inland gefunden, und die Eltern sind unbekannt. -/
def kraftGesetzes207 (alterKind : Nat) (imInlandGefunden elternUnbekannt : Bool) : Bool :=
  minderjaehrig alterKind && imInlandGefunden && elternUnbekannt

theorem kraft_gesetzes_gdw (alter : Nat) (g u : Bool) :
    kraftGesetzes207 alter g u = true ↔ alter < 18 ∧ g = true ∧ u = true := by
  simp [kraftGesetzes207, minderjaehrig, and_assoc]

/-- RS0130956: Bekannte, aber abwesende Eltern genügen nicht. -/
theorem bekannte_eltern_nicht_207 (alter : Nat) (g : Bool) :
    kraftGesetzes207 alter g false = false := by
  simp [kraftGesetzes207]

/-- § 207: Umfang der Obsorge kraft Gesetzes. Satz 2: Das Kind wird im Inland geboren, und die
unverheiratete Mutter ist minderjährig. -/
def umfang207 (alterKind : Nat) (imInlandGefunden elternUnbekannt : Bool)
    (imInlandGeboren mutterUnverheiratet : Bool) (alterMutter : Nat) : Umfang207 :=
  if kraftGesetzes207 alterKind imInlandGefunden elternUnbekannt then .gesamt
  else if imInlandGeboren && mutterUnverheiratet && minderjaehrig alterMutter then
    .vermoegenUndVertretung
  else .keineAussage

theorem umfang_satz1 (alter : Nat) (h : alter < 18) (b c : Bool) (a : Nat) :
    umfang207 alter true true b c a = .gesamt := by
  simp [umfang207, kraftGesetzes207, minderjaehrig, h]

theorem umfang_satz2 (alter : Nat) (a : Nat) (h : a < 18) :
    umfang207 alter false false true true a = .vermoegenUndVertretung := by
  simp [umfang207, kraftGesetzes207, minderjaehrig, h]

theorem volljaehrige_mutter_nicht_satz2 (alter : Nat) (a : Nat) (h : 18 ≤ a) :
    umfang207 alter false false true true a = .keineAussage := by
  have h' : ¬ a < 18 := by omega
  simp [umfang207, kraftGesetzes207, minderjaehrig, h']

theorem verheiratete_mutter_nicht_satz2 (alter : Nat) (a : Nat) :
    umfang207 alter false false true false a = .keineAussage := by
  simp [umfang207, kraftGesetzes207]

/-! ## Unbegleitete Minderjährige (§ 207a ABGB) -/

/-- § 207a Abs 5: Ist für das Gericht weder die Volljährigkeit noch die Minderjährigkeit
eindeutig feststellbar (offen), so gilt das Kind als minderjährig. -/
def minderjaehrigNachAbs5 (feststellung : Wertung) : Wertung :=
  match feststellung with
  | offen => ja
  | w => w

theorem abs5_im_zweifel_minderjaehrig : minderjaehrigNachAbs5 offen = ja := rfl

theorem abs5_aendert_festes_nicht (w : Wertung) (h : w ≠ offen) : minderjaehrigNachAbs5 w = w := by
  cases w <;> simp_all [minderjaehrigNachAbs5]

/-- § 207a Abs 1: Ist das Kind ein unbegleiteter Minderjähriger? -/
def unbegleiteterMinderjaehriger (minderjaehrigkeit : Wertung) (imInlandAngetroffen : Bool)
    (nichtAufenthaltsberechtigt antragInternationalerSchutz vertriebenenAufenthaltsrecht
      begleitetVonVolljaehrigemObsorgebetrauten : Bool) : Wertung :=
  und (und minderjaehrigkeit (ofBool imInlandAngetroffen))
    (und (ofBool (nichtAufenthaltsberechtigt || antragInternationalerSchutz ||
      vertriebenenAufenthaltsrecht)) (ofBool (!begleitetVonVolljaehrigemObsorgebetrauten)))

theorem unbegleitet_gdw (m : Wertung) (i a b c d : Bool) :
    unbegleiteterMinderjaehriger m i a b c d = ja ↔
      m = ja ∧ i = true ∧ (a = true ∨ b = true ∨ c = true) ∧ d = false := by
  cases m <;> cases i <;> cases a <;> cases b <;> cases c <;> cases d <;>
    simp [unbegleiteterMinderjaehriger, und, ofBool]

theorem begleiteter_nicht_unbegleitet (m : Wertung) (i a b c : Bool) :
    unbegleiteterMinderjaehriger m i a b c true = nein := by
  cases m <;> cases i <;> cases a <;> cases b <;> cases c <;>
    simp [unbegleiteterMinderjaehriger, und, ofBool]

theorem volljaehrig_nicht_unbegleitet (i a b c d : Bool) :
    unbegleiteterMinderjaehriger nein i a b c d = nein := by
  cases i <;> cases a <;> cases b <;> cases c <;> cases d <;>
    simp [unbegleiteterMinderjaehriger, und, ofBool]

/-- Ein Kind mit rechtmäßigem Aufenthalt, ohne Schutzantrag und ohne Vertriebenenrecht ist
nicht unbegleitet im Sinn des Abs 1. -/
theorem berechtigter_aufenthalt_nicht_unbegleitet (m : Wertung) (i d : Bool) :
    unbegleiteterMinderjaehriger m i false false false d = nein := by
  cases m <;> cases i <;> cases d <;> simp [unbegleiteterMinderjaehriger, und, ofBool]

/-- Abs 2 Satz 2: Der Träger übt die Obsorge in dem Umfang aus, in dem die Eltern oder anderen
Betrauten dazu nicht in der Lage sind. -/
def traegerUebtAus (elternImstande : Wertung) : Wertung := nicht elternImstande

theorem traeger_uebt_aus_gdw (w : Wertung) : traegerUebtAus w = ja ↔ w = nein := by
  cases w <;> simp [traegerUebtAus, nicht]

/-- Lesarten von Abs 3 Satz 3 und Abs 4: Gilt die Ausnahme des Abs 4 auch für den Zweifelsfall? -/
inductive LesartAbs4 where
  | ausnahmeAuchBeiZweifel
  | ausnahmeNurBeiBehauptung
  deriving DecidableEq, Repr

/-- § 207a Abs 3 Satz 2, 3 und Abs 4: Muss der Träger die gerichtliche Entscheidung beantragen?
`haeltVolljaehrig`: Der Träger hält das Kind für volljährig; `behauptetMinderjaehrig`: Das Kind
behauptet, minderjährig zu sein; `zweifel`: Aus Sicht des Trägers bestehen Zweifel;
`offenkundigMissbrauch`: Das Kind behauptet die Minderjährigkeit in offenkundig
rechtsmissbräuchlicher Absicht (Wertung). -/
def antragspflicht (l : LesartAbs4) (haeltVolljaehrig behauptetMinderjaehrig zweifel : Bool)
    (offenkundigMissbrauch : Wertung) : Wertung :=
  let abs4 := und (ofBool behauptetMinderjaehrig) offenkundigMissbrauch
  let satz2 := und (ofBool (haeltVolljaehrig && behauptetMinderjaehrig)) (nicht abs4)
  let satz3 :=
    match l with
    | .ausnahmeAuchBeiZweifel => und (ofBool zweifel) (nicht abs4)
    | .ausnahmeNurBeiBehauptung => ofBool zweifel
  oder satz2 satz3

theorem antrag_bei_behauptung (l : LesartAbs4) (z : Bool) :
    antragspflicht l true true z nein = ja := by
  cases l <;> cases z <;> simp [antragspflicht, und, oder, nicht, ofBool]

/-- Abs 4: Bei offenkundigem Rechtsmissbrauch besteht ohne Zweifel keine Antragspflicht. -/
theorem abs4_keine_antragspflicht (l : LesartAbs4) (h : Bool) :
    antragspflicht l h true false ja = nein := by
  cases l <;> cases h <;> simp [antragspflicht, und, oder, nicht, ofBool]

/-- Ohne Behauptung und ohne Zweifel besteht keine Antragspflicht. -/
theorem ohne_behauptung_ohne_zweifel_keine_pflicht (l : LesartAbs4) (h : Bool) (m : Wertung) :
    antragspflicht l h false false m = nein := by
  cases l <;> cases h <;> cases m <;> simp [antragspflicht, und, oder, nicht, ofBool]

theorem lesarten_antragspflicht_weichen_nur_ab (h b z : Bool) (m : Wertung)
    (hne : antragspflicht .ausnahmeAuchBeiZweifel h b z m ≠
      antragspflicht .ausnahmeNurBeiBehauptung h b z m) :
    z = true ∧ b = true := by
  cases h <;> cases b <;> cases z <;> cases m <;> simp_all [antragspflicht, und, oder, nicht, ofBool]

theorem lesarten_antragspflicht_beispiel :
    antragspflicht .ausnahmeAuchBeiZweifel false true true ja = nein ∧
    antragspflicht .ausnahmeNurBeiBehauptung false true true ja = ja := by
  decide

/-- Abs 3 Satz 4: Bis zur gerichtlichen Entscheidung geht der Träger von der Minderjährigkeit
aus, wenn kein Fall des Abs 4 vorliegt. Ergebnis `none`: keine Aussage. -/
def traegerGehtVonMinderjaehrigkeitAus (fallAbs4 : Wertung) : Option Bool :=
  match fallAbs4 with
  | nein => some true
  | _ => none

theorem traeger_geht_von_minderjaehrigkeit_aus :
    traegerGehtVonMinderjaehrigkeitAus nein = some true := rfl

theorem abs4_traeger_keine_aussage :
    traegerGehtVonMinderjaehrigkeitAus ja = none ∧ traegerGehtVonMinderjaehrigkeitAus offen = none := by
  decide

/-- Abs 6: Vertretungshandlungen vor der gerichtlichen Entscheidung bleiben wirksam, auch wenn
das Gericht das Nichtbestehen der Obsorge feststellt. Für spätere Handlungen keine Aussage. -/
def vertretungshandlungBleibtWirksam (vorGerichtlicherEntscheidung : Bool) : Option Bool :=
  if vorGerichtlicherEntscheidung then some true else none

/-- Das Ergebnis hängt nicht davon ab, was das Gericht später feststellt. -/
theorem vertretungshandlung_bleibt_wirksam :
    vertretungshandlungBleibtWirksam true = some true := by
  simp [vertretungshandlungBleibtWirksam]

theorem spaetere_handlung_keine_aussage : vertretungshandlungBleibtWirksam false = none := rfl

/-! ## Zuständigkeit der Länder (§ 212 ABGB) -/

/-- Die Aufenthalte des Kindes und der Eltern. Jeder Eintrag ist `none`, wenn es den Aufenthalt
im Inland nicht gibt. -/
structure Aufenthalte where
  /-- Gewöhnlicher Aufenthalt im Inland. -/
  gewoehnlich : Option Bundesland
  /-- Aufenthalt im Inland (ohne gewöhnlichen Aufenthalt). -/
  aufenthalt : Option Bundesland
  /-- Letzter Aufenthalt des Minderjährigen im Inland. -/
  letzter : Option Bundesland
  /-- Aufenthalt eines Elternteils im Inland, aktuell oder zuletzt. -/
  elternteil : Option Bundesland
  /-- Das Kind ist österreichischer Staatsbürger. -/
  oesterreicher : Bool

/-- § 212 Abs 1: Zuständiges Land. `none`: kein zuständiges Land nach dieser Regel. -/
def zustaendig (a : Aufenthalte) : Option Bundesland :=
  a.gewoehnlich.or (a.aufenthalt.or (if a.oesterreicher then a.letzter.or a.elternteil else none))

theorem zustaendig_gewoehnlich (a : Aufenthalte) (b : Bundesland) (h : a.gewoehnlich = some b) :
    zustaendig a = some b := by
  simp [zustaendig, h]

theorem zustaendig_aufenthalt (a : Aufenthalte) (b : Bundesland) (h1 : a.gewoehnlich = none)
    (h2 : a.aufenthalt = some b) : zustaendig a = some b := by
  simp [zustaendig, h1, h2]

/-- Rangfolge bei österreichischen Staatsbürgern ohne Aufenthalt im Inland: erst das Land des
letzten Aufenthalts, dann das eines Elternteils. -/
theorem zustaendig_rangfolge (a : Aufenthalte) (b c : Bundesland) (h1 : a.gewoehnlich = none)
    (h2 : a.aufenthalt = none) (h3 : a.oesterreicher = true) (h4 : a.letzter = some b)
    (h5 : a.elternteil = some c) : zustaendig a = some b := by
  simp [zustaendig, h1, h2, h3, h4, h5]

theorem zustaendig_elternteil_nachrangig (a : Aufenthalte) (c : Bundesland) (h1 : a.gewoehnlich = none)
    (h2 : a.aufenthalt = none) (h3 : a.oesterreicher = true) (h4 : a.letzter = none)
    (h5 : a.elternteil = some c) : zustaendig a = some c := by
  simp [zustaendig, h1, h2, h3, h4, h5]

/-- Ausländische Staatsbürger ohne Aufenthalt im Inland: keine Zuständigkeit nach dieser Regel. -/
theorem zustaendig_auslaender_ohne_aufenthalt (a : Aufenthalte) (h1 : a.gewoehnlich = none)
    (h2 : a.aufenthalt = none) (h3 : a.oesterreicher = false) : zustaendig a = none := by
  simp [zustaendig, h1, h2, h3]

/-- § 212 Abs 2: Zuständigkeit nach Verlegung des Aufenthalts in ein anderes Land. Beim
unbegleiteten Minderjährigen geht sie über, wenn die Verlegung nicht nur für kurze Zeit ist
(Satz 2); sonst nur durch Übertragung mit Zustimmung des anderen Landes (Satz 1). `none`: keine
Aussage. -/
def zustaendigNachVerlegung (neu : Bundesland) (unbegleitet : Bool) (nichtNurKurz : Wertung)
    (uebertragenMitZustimmung : Bool) : Option Bundesland :=
  if (unbegleitet && nichtNurKurz == ja) || uebertragenMitZustimmung then some neu else none

theorem unbegleitet_wechsel (b : Bundesland) (u : Bool) :
    zustaendigNachVerlegung b true ja u = some b := by
  simp [zustaendigNachVerlegung]

theorem unbegleitet_kurz_keine_aussage (b : Bundesland) :
    zustaendigNachVerlegung b true nein false = none := by
  simp [zustaendigNachVerlegung]

theorem unbegleitet_offen_keine_aussage (b : Bundesland) :
    zustaendigNachVerlegung b true offen false = none := by
  simp [zustaendigNachVerlegung]

theorem nicht_unbegleitet_nur_mit_uebertragung (b : Bundesland) (w : Wertung) :
    zustaendigNachVerlegung b false w false = none ∧ zustaendigNachVerlegung b false w true = some b := by
  simp [zustaendigNachVerlegung]

/-- § 212 Abs 3: Das Gericht ist zu verständigen, wenn der Zuständigkeitswechsel eingetreten ist
und das Gericht schon befasst war. -/
def gerichtZuVerstaendigen (wechsel gerichtBefasst : Bool) : Bool := wechsel && gerichtBefasst

theorem verstaendigung_gdw (w g : Bool) :
    gerichtZuVerstaendigen w g = true ↔ w = true ∧ g = true := by
  simp [gerichtZuVerstaendigen]

/-! ## Beispiele -/

example : kraftGesetzes207 0 true true = true ∧ kraftGesetzes207 0 false true = false := by decide
example : kraftGesetzes207 0 true false = false := by decide
example : kraftGesetzes207 18 true true = false := by decide
example : umfang207 0 false false true true 17 = .vermoegenUndVertretung := by decide
example : umfang207 0 false false true true 18 = .keineAussage := by decide
example : unbegleiteterMinderjaehriger ja true true false false false = ja := by decide
example : unbegleiteterMinderjaehriger ja true false false false false = nein := by decide
example : unbegleiteterMinderjaehriger offen true true false false false = offen := by decide
example : zustaendig ⟨some .wien, none, none, none, true⟩ = some .wien := by decide
example : zustaendig ⟨none, none, some .tirol, some .salzburg, true⟩ = some .tirol := by decide
example : zustaendig ⟨none, none, none, some .salzburg, true⟩ = some .salzburg := by decide
example : zustaendig ⟨none, none, none, some .salzburg, false⟩ = none := by decide

end AustrianLawLean.ABGB.KjhtObsorgeGesetz
