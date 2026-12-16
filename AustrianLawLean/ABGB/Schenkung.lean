import AustrianLawLean.Grundlagen.Wertung

/-!
# Schenkung: Verzicht, Belohnung, Gegenseitigkeit, Form, Maß, Haftung und Unwiderruflichkeit (§§ 939–946 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 939 (`NOR12018665`), § 940 (`NOR12018666`), § 941 (`NOR12018667`), § 942 (`NOR12018668`), § 943 (`NOR12018669`), § 944 (`NOR12018670`), § 945 (`NOR12018671`), § 946 (`NOR12018672`). Der Begriff der Schenkung (§ 938) steht im Paket 2; die Widerrufsgründe der §§ 947 bis 955 stehen in `SchenkungRueckforderung`, §§ 948 und 949 in `Erbunwuerdigkeit`.

Zitate:
* **§ 939 ABGB:** „Wer auf ein gehofftes, oder wirklich angefallenes, oder zweyfelhaftes Recht Verzicht thut, ohne es einem Andern ordentlich abzutreten, oder dasselbe dem Verpflichteten mit dessen Einwilligung zu erlassen, ist für keinen Geschenkgeber anzusehen.“
* **§ 940 ABGB:** „Es verändert die Wesenheit der Schenkung nicht, wenn sie aus Erkenntlichkeit; oder in Rücksicht auf die Verdienste des Beschenkten; oder als eine besondere Belohnung desselben gemacht worden ist; nur darf er vorher kein Klagerecht darauf gehabt haben.“
* **§ 941 ABGB:** „Hat der Beschenkte ein Klagerecht auf die Belohnung gehabt, entweder, weil sie unter den Parteyen schon bedungen, oder durch das Gesetz vorgeschrieben war; so hört das Geschäft auf, eine Schenkung zu seyn, und ist als ein entgeldlicher Vertrag anzusehen.“
* **§ 942 ABGB:** „Sind Schenkungen vorher dergestalt bedungen, daß der Schenkende wieder beschenkt werden muß; so entsteht keine wahre Schenkung im Ganzen; sondern nur in Ansehung des übersteigenden Werthes.“
* **§ 943 ABGB:** „Aus einem bloß mündlichen, ohne wirkliche Uebergabe geschlossenen Schenkungsvertrage erwächst dem Geschenknehmer kein Klagerecht. Dieses Recht muß durch eine schriftliche Urkunde begründet werden.“
* **§ 944 ABGB:** „Ein unbeschränkter Eigenthümer kann mit Beobachtung der gesetzlichen Vorschriften auch sein ganzes gegenwärtiges Vermögen verschenken. Ein Vertrag aber, wodurch das künftige Vermögen verschenket wird, besteht nur in so weit, als er die Hälfte dieses Vermögens nicht übersteigt.“
* **§ 945 ABGB:** „Wer wissentlich eine fremde Sache verschenkt, und dem Geschenknehmer diesen Umstand verschweigt, haftet für die nachtheiligen Folgen.“
* **§ 946 ABGB:** „Schenkungsverträge dürfen in der Regel nicht widerrufen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §939"` bis `"ABGB §946"` mit Text. § 939 (3 Treffer), § 940 (2), § 941 (2), § 944 (3), § 945 (6), § 946 (7): alle gelesen. § 942: 0 Treffer. § 943: 59 Treffer, die ersten zehn gelesen. Nicht abgefragt: die übrigen Treffer zu § 943, VwGH und VfGH.
* **§ 939, OGH RS0018878** (`ECLI:AT:OGH0002:1957:RS0018878`): »Eine Verzichtserklärung eines erbserklärten Erben zugunsten anderer ist als Erbschaftsschenkung anzusehen; dem steht der Umstand nicht entgegen, daß das Erbrecht des Verzichtenden bestritten war.« Das ist der Fall der Abtretung an Andere, den § 939 nicht erfasst; das Modell trifft dazu keine Aussage. **RS0015372** (Verzicht auf einen noch nicht erhobenen Pflichtteilsanspruch) und **RS0024069** (Gewährleistung und § 1435): Der gelesene Rechtssatz enthält keine Aussage zum Verzicht nach § 939. Nicht modelliert.
* **§ 940, OGH RS0025950** (`ECLI:AT:OGH0002:1923:RS0025950`): »Die für geleistete Dienste versprochene lebenslange Verpflegung ist keine Schenkung.« Das passt zu § 941 (Klagerecht auf die Belohnung bedungen). **RS0018889**: Der gelesene Rechtssatz lautet »Zum Unterschied zwischen belohnender Schenkung und entgeltlichem Rechtsgeschäft.« und sagt sonst nichts.
* **§ 941, OGH RS0018914** (`ECLI:AT:OGH0002:1971:RS0018914`, 7 Entscheidungen, zuletzt 2015): »Eine Schenkung unter einer Auflage bleibt eine Schenkung, nur wird der Wert durch die Auflage vermindert.« Das Modell trifft dazu keine Aussage (Schenkung unter Auflage ist in Paket 2 bei § 938 zu behandeln).
* **§ 943, OGH RS0011383** (`ECLI:AT:OGH0002:1972:RS0011383`, über 50 Entscheidungen, zuletzt 2025): Die »wirkliche Übergabe« müsse »sinnfällig nach außen bemerkbar und so beschaffen sein, dass aus ihr der Wille des Geschenkgebers hervorgeht, das Objekt der Schenkung sofort aus seiner Gewahrsame in den Besitz des Beschenkten zu übertragen.« Das Modell führt die wirkliche Übergabe als Wertung (`ja`, `nein`, `offen`).
* **§ 943, OGH RS0011143** (`ECLI:AT:OGH0002:1978:RS0011143`): »Wirkliche Übergabe im Sinne des Gesetzes ist die körperliche Übergabe, die Übergabe durch Zeichen, die Besitzauflassung, die Besitzanweisung nicht aber die Besitzauftragung.« **RS0018975**: Bei der wirklichen Übergabe eines Rechtes sei nach den Umständen des Einzelfalles zu beurteilen, welche Akte in Frage kommen. **RS0011228**: Bei Liegenschaften sei auch die außerbücherliche Übergabe gemeint. **RS0011186**: Eine schenkungsweise Zession bedürfe der Form eines Notariatsaktes dann nicht, wenn eine wirkliche Übergabe im Sinne des § 427 ABGB stattgefunden hat. **RS0135410** (`ECLI:AT:OGH0002:2018:RS0135410`): »Das Erfordernis der wirklichen Übergabe iSv § 943 ABGB und § 1 lit d NotariatsaktsG dient dem Übereilungsschutz.« **RS0011142**, **RS0011295**: Typenschein und Zulassungsschein (nicht nötig für den Eigentumserwerb am Auto), Begriff der wirklichen Übergabe. Die Einzelfälle der Übergabe sind nicht modelliert.
* **§ 943, OGH RS0011316** (`ECLI:AT:OGH0002:1972:RS0011316`): Im Falle der Erfüllung des formlosen Schenkungsversprechens durch bücherliche Eigentumseinverleibung könne nicht mehr auf Rückübertragung geklagt werden. **RS0019374** (`ECLI:AT:OGH0002:1977:RS0019374`): »Die Formvorschriften des § 943 ABGB sind nur auf solche gemischte Schenkungen anzuwenden, bei denen das Schenkungselement überwiegt.« Gemischte Schenkungen sind nicht modelliert (§ 938).
* **§ 944, OGH RS0117097, RS0117098** (`ECLI:AT:OGH0002:2002:RS0117098`, je eine Entscheidung, 2002): Ein Verstoß gegen den zweiten Satz mache den Schenkungsvertrag nicht absolut nichtig; es liege »ein insofern relativ nichtiges Geschäft vor, als dessen Anfechtung nur den vom Schutzzweck des § 944 zweiter Satz ABGB umfassten Personen gestattet ist.« Der zweite Satz diene dem Schutz des Geschenkgebers »vor sich selbst« und derer, die an Stelle des Geschenknehmers in den Genuss eines Teils des Vermögens gelangen sollten. Die Anfechtung ist nicht modelliert; das Modell führt nur den Betrag, der über der Hälfte liegt.
* **§ 944, OGH RS0018958** (`ECLI:AT:OGH0002:1979:RS0018958`): Es komme »allein darauf an, ob über etwas verfügt wird, auf das bereits ein sicherer Anspruch als Teil des schon vorhandenen Vermögens besteht oder nicht«; zum gegenwärtigen Vermögen zählten insbesondere Rechtsansprüche wie solche auf Einantwortung einer Verlassenschaft. Unter den zweiten Satz fielen nur Vermögenswerte, die erst in Zukunft erworben werden sollen. Das Modell führt es als Eingabe `sichererAnspruch` (`art944`).
* **§ 945, OGH RS0018805** (`ECLI:AT:OGH0002:1977:RS0018805`): »Der Schenker haftet für einen Schaden, den er voraussehen konnte, wenn er zB eine gefährliche Sache übergibt.« **RS0018800**: Der Ausschluss einer Haftung des Schenkers für bloß fahrlässiges Verhalten gelte nicht bei positiven Vertragsverletzungen. **RS0018802**: Die Haftung des Verleihers werde nach den für die Haftung eines Schenkers geltenden Grundsätzen beurteilt, »der nur für Vorsatz einzustehen hat.« **RS0018792**, **RS0018796**: Aufklärungs- und Schutzpflicht des Übergebers einer gefährlichen Sache. **RS0012013** (`ECLI:AT:OGH0002:1959:RS0012013`): »Durch die Übergabe einer fremden Sache wird der Beschenkte mangels Entgeltlichkeit nicht Eigentümer«. Die Haftungsmaßstäbe sind nicht modelliert (siehe Spannungen).
* **§ 946, OGH RS0018830** (`ECLI:AT:OGH0002:1958:RS0018830`): Die in einem Schenkungsvertrag auf den Todesfall vereinbarte Unwiderruflichkeit bedeute nur, »daß die Schenkung nicht grundlos widerrufen werden kann.« **RS0018827**: Nur bei der Schenkung auf den Todesfall bilde der Verzicht auf Widerruf eine der Voraussetzungen der Gültigkeit, »nicht aber bei einer Schenkung unter Lebenden.« **RS0018809**, **RS0017108**: Notariatsakt, Annahme und Widerrufsverzicht bei der Schenkung auf den Todesfall; Auftrag auf den Todesfall (beide nennen § 956, der in der geltenden Fassung des RIS nicht vorkommt: Abfrage am 14. 12. 2026, „Nichts gefunden“). **RS0017677**, **RS0017432**: Motivirrtum bei Schenkungen. **RS0019267**: Widerruf einer gemischten Schenkung. Nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 939: „ohne es einem Andern ordentlich abzutreten, oder dasselbe dem Verpflichteten mit dessen Einwilligung zu erlassen“. Das Modell liest: weder Abtretung an einen Anderen noch Erlass mit Einwilligung. Ob ein Verzicht, der nur eines von beiden vermeidet, ebenfalls unter § 939 fällt, sagt der Wortlaut nicht.
* § 940 verlangt, der Beschenkte dürfe „vorher kein Klagerecht darauf gehabt haben“ (jedes Klagerecht); § 941 nennt zwei Quellen des Klagerechts („bedungen“, „durch das Gesetz vorgeschrieben“). Ein Klagerecht aus anderem Grund ist in keiner der beiden Vorschriften geregelt; das Modell gibt dann `nichtErfasst` aus.
* § 943 verlangt für das Klagerecht eine schriftliche Urkunde. Das Notariatsaktsgesetz (RIS, Notariatsaktsgesetz § 1, am 14. 12. 2026 gelesen, nicht als Norm erfasst) macht die ‚Giltigkeit‘ der Verträge davon ‚bedingt‘, dass ein Notariatsact aufgenommen wird; genannt sind unter lit d ‚Schenkungsverträge ohne wirkliche Uebergabe‘ (§ 1 Abs 1). RS0135410 nennt beide Vorschriften nebeneinander. Das Modell prüft beide getrennt (`klagerecht943`, `gueltigNachNotariatsaktsgesetz`); das Notariatsaktsgesetz ist hier nur gelesen und nicht als Norm des Modells erfasst.
* § 944 Satz 2: Der Wortlaut sagt nicht, auf welchen Zeitpunkt sich „die Hälfte dieses Vermögens“ bezieht. Das Modell nimmt den Wert des künftigen Vermögens als Eingabe.
* § 945: Die gelesenen Rechtssätze beschreiben den Haftungsmaßstab des Schenkers verschieden (voraussehbarer Schaden in RS0018805, nur Vorsatz in RS0018802, positive Vertragsverletzung in RS0018800). Das Modell folgt nur dem Wortlaut („wissentlich“, „verschweigt“).
* § 946 sagt „in der Regel“; die Ausnahmen stehen in den folgenden Vorschriften. § 946 trifft selbst keine Aussage, wann eine Ausnahme vorliegt.

## Befunde

* **§ 939: Wer auf ein gehofftes, angefallenes oder zweifelhaftes Recht verzichtet, ohne es einem Anderen abzutreten und ohne es mit Einwilligung des Verpflichteten zu erlassen, ist kein Geschenkgeber, und nur dann (`keinGeschenkgeber_gdw`); eine Abtretung oder ein Erlass löst nicht „Schenkung“ aus, sondern bleibt unentschieden (`abtretung_nicht_erfasst`); alle Ausgänge in `verzicht_beispiele`.**
* **§§ 940, 941: Ein belohnendes Geschäft bleibt Schenkung genau dann, wenn kein Klagerecht auf die Belohnung bestand (`schenkungBleibt_gdw`); war es bedungen oder gesetzlich vorgeschrieben, ist es ein entgeltlicher Vertrag (`klagerecht_entgeltlich`); ein Klagerecht anderer Art ist nicht erfasst (`anderes_klagerecht_nicht_erfasst`); alle Ausgänge in `belohnung_beispiele`.**
* **§ 942: Bei wechselseitig bedungenen Schenkungen ist nur der übersteigende Wert Schenkung (`anteile_differenz`), höchstens eine Seite schenkt (`hoechstens_eine_seite`), bei gleichem Wert schenkt keine (`gleichwertig_keine_schenkung`); ohne vorherige Abrede trifft § 942 keine Aussage (`ohne_abrede_nicht_erfasst`).**
* **§ 943: Ein mündlicher Vertrag ohne wirkliche Übergabe begründet kein Klagerecht, auch wenn die Übergabe offen ist, nur wenn sie feststeht, ist es sicher (`muendlich_ohne_uebergabe`); eine schriftliche Urkunde begründet es, gleich wie die Übergabe steht (`urkunde_begruendet`); ist die Übergabe offen und die Form mündlich, bleibt es offen (`uebergabe_offen_bleibt_offen`). Nach dem Notariatsaktsgesetz genügt die Urkunde ohne Übergabe nicht, der Notariatsakt genügt beiden (`schriftlich_genuegt_nicht_nzwg`, `notariatsakt_genuegt_beiden`).**
* **§ 944: Über das künftige Vermögen besteht der Vertrag nur bis zur Hälfte (`kuenftig_haelfte`), genau die Hälfte ist noch wirksam, ein Cent mehr nicht (`haelfte_grenze`); das gegenwärtige Vermögen unterliegt keiner Grenze (`gegenwaertig_unbeschraenkt`); ein sicherer Anspruch zählt zum gegenwärtigen Vermögen (`art944_sicher`).**
* **§ 945: Haftung für nachteilige Folgen trifft den Schenker genau dann, wenn er die Sache wissentlich als fremde verschenkt und dies verschweigt (`haftung945_gdw`).**
* **§ 946: Ohne geltend gemachte Ausnahme bleibt der Schenkungsvertrag unwiderruflich (`regel_unwiderruflich`); mit einer Ausnahme verweist § 946 auf die Voraussetzungen anderer Vorschriften (`ausnahme_verweist`).**

**Annahmen:** (1) Ob eine Abtretung oder ein Erlass vorliegt, ob ein Klagerecht bestand, ob Schenkungen vorher bedungen wurden, ob das Vermögen gegenwärtig oder künftig ist, ob die Sache fremd ist, ob der Schenker wissentlich handelte und verschwieg, und die Form der Urkunde sind Tatsachen und Eingaben. (2) Die wirkliche Übergabe ist eine Wertung (`ja`, `nein`, `offen`), weil sie nach den Umständen des Einzelfalls zu beurteilen ist (RS0018975). (3) Beträge in ganzen Cent; die Hälfte eines ungeraden Betrages wird abgerundet (die Grenze ist `2 * x ≤ v`). (4) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 939: die Einzelfälle von Verzicht, Erlass und Abtretung, Verzicht auf Pflichtteil und Erbrecht (RS0018878, RS0015372).
* §§ 940, 941: Abgrenzung belohnender Schenkung und entgeltlichen Geschäfts im Einzelfall (RS0018889), Schenkung unter Auflage (RS0018914).
* § 943: die Einzelfälle der wirklichen Übergabe (RS0011143, RS0018975, RS0011228, RS0011186), gemischte Schenkung (RS0019374), Heilung durch Erfüllung (RS0011316).
* § 944: die Anfechtung des Übersteigenden (RS0117097, RS0117098), die Pflichten „mit Beobachtung der gesetzlichen Vorschriften“ (etwa Pflichtteil), die Beschränkung des Eigentümers („unbeschränkter Eigenthümer“).
* § 945: Haftungsmaßstab im Einzelnen (RS0018805, RS0018802, RS0018800), Aufklärungs- und Schutzpflichten (RS0018792, RS0018796), Eigentumserwerb an fremden Sachen (RS0012013).
* § 946: Widerruf, Verzicht auf Widerruf bei der Schenkung auf den Todesfall (RS0018827, RS0018830), Motivirrtum (RS0017677, RS0017432).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 939 bis 946 ABGB, OGH RS0018878, RS0015372 | `kuenftig_haelfte`, `muendlich_ohne_uebergabe`, `klagerecht943_beispiele`

namespace AustrianLawLean.ABGB.Schenkung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Verzicht ist keine Schenkung (§ 939 ABGB) -/

/-- Art des Rechts, auf das verzichtet wird. § 939 nennt das „gehofftes, oder wirklich angefallenes, oder zweyfelhaftes Recht“. -/
inductive ArtRecht where
  /-- Ein gehofftes Recht. -/
  | gehofft
  /-- Ein wirklich angefallenes Recht. -/
  | angefallen
  /-- Ein zweifelhaftes Recht. -/
  | zweifelhaft
  /-- Ein anderes Recht: § 939 nennt es nicht. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ein Verzicht (§ 939). Keine Voreinstellungen. -/
structure Verzicht where
  /-- Art des Rechts, auf das verzichtet wird. -/
  art : ArtRecht
  /-- Das Recht wird einem Anderen „ordentlich abgetreten“. -/
  abgetretenAnAnderen : Bool
  /-- Das Recht wird dem Verpflichteten mit dessen Einwilligung erlassen. -/
  erlassenMitEinwilligung : Bool
  deriving DecidableEq, Repr

/-- Ausgang nach § 939. -/
inductive Wirkung939 where
  /-- „ist für keinen Geschenkgeber anzusehen“. -/
  | keinGeschenkgeber
  /-- § 939 trifft keine Aussage (andere Art des Rechts, oder Abtretung beziehungsweise Erlass liegt vor). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 939: Wer auf ein gehofftes, angefallenes oder zweifelhaftes Recht Verzicht tut, ohne es einem Andern ordentlich abzutreten, oder
    dasselbe dem Verpflichteten mit dessen Einwilligung zu erlassen, ist für keinen Geschenkgeber anzusehen. Lesart: weder Abtretung
    noch Erlass (siehe Spannungen). -/
def Verzicht.wirkung (v : Verzicht) : Wirkung939 :=
  if v.art != .anderes && !v.abgetretenAnAnderen && !v.erlassenMitEinwilligung then .keinGeschenkgeber else .nichtErfasst

/-- **Befund (§ 939):** Kein Geschenkgeber ist, wer auf ein Recht der genannten Arten verzichtet, ohne abzutreten und ohne mit Einwilligung zu
    erlassen, und nur dieser. -/
theorem keinGeschenkgeber_gdw (v : Verzicht) :
    v.wirkung = .keinGeschenkgeber ↔ v.art ≠ .anderes ∧ v.abgetretenAnAnderen = false ∧ v.erlassenMitEinwilligung = false := by
  obtain ⟨a, b, c⟩ := v
  cases a <;> cases b <;> cases c <;> simp [Verzicht.wirkung]

/-- **Befund (§ 939, Grenze):** Wird das Recht einem Anderen abgetreten, trifft § 939 keine Aussage („nichtErfasst“ heißt nicht „Schenkung“). -/
theorem abtretung_nicht_erfasst (a : ArtRecht) (e : Bool) : (Verzicht.mk a true e).wirkung = .nichtErfasst := by
  cases a <;> simp [Verzicht.wirkung]

/-- Beispiele (alle Ausgänge). -/
theorem verzicht_beispiele :
    (Verzicht.mk .gehofft false false).wirkung = .keinGeschenkgeber ∧ (Verzicht.mk .angefallen false false).wirkung = .keinGeschenkgeber ∧
    (Verzicht.mk .zweifelhaft false false).wirkung = .keinGeschenkgeber ∧ (Verzicht.mk .anderes false false).wirkung = .nichtErfasst ∧
    (Verzicht.mk .gehofft true false).wirkung = .nichtErfasst ∧ (Verzicht.mk .gehofft false true).wirkung = .nichtErfasst := by
  decide

/-! ## Belohnende Schenkung (§§ 940, 941 ABGB) -/

/-- Ein Geschäft aus Erkenntlichkeit, Rücksicht auf Verdienste oder als Belohnung (§ 940). Keine Voreinstellungen. -/
structure Belohnung where
  /-- Das Geschäft ist aus Erkenntlichkeit, in Rücksicht auf die Verdienste des Beschenkten oder als besondere Belohnung gemacht. -/
  belohnend : Bool
  /-- Der Beschenkte hatte vorher ein Klagerecht, weil die Belohnung unter den Parteien „schon bedungen“ war (§ 941). -/
  klagerechtBedungen : Bool
  /-- Der Beschenkte hatte vorher ein Klagerecht, weil die Belohnung „durch das Gesetz vorgeschrieben“ war (§ 941). -/
  klagerechtGesetz : Bool
  /-- Der Beschenkte hatte vorher ein Klagerecht aus einem anderen Grund (in §§ 940 und 941 nicht geregelt). -/
  klagerechtAnderes : Bool
  deriving DecidableEq, Repr

/-- Einordnung des Geschäfts nach §§ 940, 941. -/
inductive Einordnung where
  /-- § 940: Die Wesenheit der Schenkung ist nicht verändert. -/
  | schenkungBleibt
  /-- § 941: „so hört das Geschäft auf, eine Schenkung zu seyn, und ist als ein entgeldlicher Vertrag anzusehen“. -/
  | entgeltlicherVertrag
  /-- Die Vorschriften treffen keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- §§ 940, 941: Ein belohnendes Geschäft bleibt Schenkung, wenn der Beschenkte vorher kein Klagerecht darauf hatte; war die Belohnung
    bedungen oder gesetzlich vorgeschrieben, ist das Geschäft ein entgeltlicher Vertrag. Ein Klagerecht aus anderem Grund ist nicht geregelt
    (siehe Spannungen). -/
def Belohnung.einordnung (b : Belohnung) : Einordnung :=
  if !b.belohnend then .nichtErfasst
  else if b.klagerechtBedungen || b.klagerechtGesetz then .entgeltlicherVertrag
  else if b.klagerechtAnderes then .nichtErfasst
  else .schenkungBleibt

/-- **Befund (§ 941):** War die Belohnung bedungen oder gesetzlich vorgeschrieben, ist das Geschäft ein entgeltlicher Vertrag, gleich wie
    das übrige steht. -/
theorem klagerecht_entgeltlich (b : Belohnung) (hb : b.belohnend = true)
    (h : b.klagerechtBedungen = true ∨ b.klagerechtGesetz = true) : b.einordnung = .entgeltlicherVertrag := by
  obtain ⟨a, x, y, z⟩ := b
  cases a <;> cases x <;> cases y <;> cases z <;> simp_all [Belohnung.einordnung]

/-- **Befund (§ 940):** Die Schenkung bleibt Schenkung genau dann, wenn das Geschäft belohnend ist und kein Klagerecht bestand. -/
theorem schenkungBleibt_gdw (b : Belohnung) :
    b.einordnung = .schenkungBleibt ↔
      b.belohnend = true ∧ b.klagerechtBedungen = false ∧ b.klagerechtGesetz = false ∧ b.klagerechtAnderes = false := by
  obtain ⟨a, b, c, d⟩ := b
  cases a <;> cases b <;> cases c <;> cases d <;> simp [Belohnung.einordnung]

/-- **Befund (§§ 940, 941, Grenze):** Ein Klagerecht aus anderem Grund ist von keiner der beiden Vorschriften erfasst. -/
theorem anderes_klagerecht_nicht_erfasst : (Belohnung.mk true false false true).einordnung = .nichtErfasst := by
  decide

/-- Beispiele (alle Ausgänge). -/
theorem belohnung_beispiele :
    (Belohnung.mk true false false false).einordnung = .schenkungBleibt ∧ (Belohnung.mk true true false false).einordnung = .entgeltlicherVertrag ∧
    (Belohnung.mk true false true false).einordnung = .entgeltlicherVertrag ∧ (Belohnung.mk false true true true).einordnung = .nichtErfasst := by
  decide

/-! ## Wechselseitige Schenkungen (§ 942 ABGB) -/

/-- § 942: Sind Schenkungen vorher dergestalt bedungen, dass der Schenkende wieder beschenkt werden muss, entsteht keine wahre Schenkung im
    Ganzen, sondern nur in Ansehung des übersteigenden Wertes. Ergebnis: (Betrag, den A dem B schenkt, Betrag, den B dem A schenkt), in
    Cent; `none`, wenn die Schenkungen nicht vorher so bedungen wurden (dann trifft § 942 keine Aussage). -/
def wechselseitigeAnteileCent (vorherBedungen : Bool) (wertACent wertBCent : Nat) : Option (Nat × Nat) :=
  if vorherBedungen then some (wertACent - wertBCent, wertBCent - wertACent) else none

/-- **Befund (§ 942):** Nur der übersteigende Wert ist Schenkung, und zwar auf der Seite des höheren Wertes. -/
theorem anteile_differenz (a b : Nat) :
    wechselseitigeAnteileCent true a b = some (a - b, b - a) := by
  simp [wechselseitigeAnteileCent]

/-- **Befund (§ 942):** Höchstens eine Seite schenkt. -/
theorem hoechstens_eine_seite (a b : Nat) :
    ∃ x y, wechselseitigeAnteileCent true a b = some (x, y) ∧ (x = 0 ∨ y = 0) := by
  refine ⟨a - b, b - a, by simp [wechselseitigeAnteileCent], ?_⟩
  omega

/-- **Befund (§ 942, Grenze):** Bei gleichem Wert schenkt keine Seite. -/
theorem gleichwertig_keine_schenkung (a : Nat) : wechselseitigeAnteileCent true a a = some (0, 0) := by
  simp [wechselseitigeAnteileCent]

/-- **Befund (§ 942, Grenze):** Ohne vorherige Abrede trifft § 942 keine Aussage. -/
theorem ohne_abrede_nicht_erfasst (a b : Nat) : wechselseitigeAnteileCent false a b = none := by
  simp [wechselseitigeAnteileCent]

/-- Beispiele: 100 Euro gegen 60 Euro, 60 gegen 100, gleich, ohne Abrede. -/
theorem wechselseitig_beispiele :
    wechselseitigeAnteileCent true 10000 6000 = some (4000, 0) ∧ wechselseitigeAnteileCent true 6000 10000 = some (0, 4000) ∧
    wechselseitigeAnteileCent true 5000 5000 = some (0, 0) ∧ wechselseitigeAnteileCent false 10000 6000 = none := by
  decide

/-! ## Form des Schenkungsvertrages (§ 943 ABGB) -/

/-- Form der Urkunde über den Schenkungsvertrag. -/
inductive Urkunde where
  /-- Bloß mündlich. -/
  | muendlich
  /-- Schriftliche Urkunde. -/
  | schriftlich
  /-- Notariatsakt (auch eine schriftliche Urkunde). -/
  | notariatsakt
  deriving DecidableEq, Repr

/-- Ist die Urkunde „eine schriftliche Urkunde“ im Sinn des § 943 Satz 2? -/
def Urkunde.istSchriftlich : Urkunde → Bool
  | .muendlich => false
  | .schriftlich => true
  | .notariatsakt => true

/-- Ausgang nach § 943. -/
inductive Klagerecht943 where
  /-- „erwächst dem Geschenknehmer kein Klagerecht“. -/
  | keinKlagerecht
  /-- Das Klagerecht ist durch eine schriftliche Urkunde begründet (Satz 2). -/
  | durchUrkunde
  /-- Mündlich, aber mit wirklicher Übergabe: § 943 schließt kein Klagerecht aus. -/
  | nichtAusgeschlossen
  /-- Es hängt an der offenen Wertung, ob eine wirkliche Übergabe vorliegt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 943: Aus einem bloß mündlichen, ohne wirkliche Übergabe geschlossenen Schenkungsvertrag erwächst dem Geschenknehmer kein Klagerecht;
    dieses Recht muss durch eine schriftliche Urkunde begründet werden. Feststehend schlägt offen: Eine Urkunde begründet das Klagerecht
    unabhängig von der Übergabe. -/
def klagerecht943 (wirklicheUebergabe : Wertung) (u : Urkunde) : Klagerecht943 :=
  if u.istSchriftlich then .durchUrkunde
  else match wirklicheUebergabe with
    | .nein => .keinKlagerecht
    | .ja => .nichtAusgeschlossen
    | .offen => .offen

/-- Gültigkeit nach § 1 Abs 1 lit d des Notariatsaktsgesetzes (hier nur als Ergänzung zu § 943 gelesen, siehe Spannungen): Ein
    Schenkungsvertrag ohne wirkliche Übergabe braucht einen Notariatsakt. Ergebnis als Wertung: `ja` gültig, `nein` nicht gültig. -/
def gueltigNachNotariatsaktsgesetz (wirklicheUebergabe : Wertung) (u : Urkunde) : Wertung :=
  if u == .notariatsakt then ja else wirklicheUebergabe

/-- **Befund (§ 943):** Ein mündlicher Vertrag ohne wirkliche Übergabe begründet kein Klagerecht. -/
theorem muendlich_ohne_uebergabe : klagerecht943 .nein .muendlich = .keinKlagerecht := by
  decide

/-- **Befund (§ 943):** Eine schriftliche Urkunde begründet das Klagerecht, gleich wie die Übergabe steht. -/
theorem urkunde_begruendet (w : Wertung) (u : Urkunde) (h : u ≠ .muendlich) : klagerecht943 w u = .durchUrkunde := by
  cases u <;> simp_all [klagerecht943, Urkunde.istSchriftlich]

/-- **Befund (§ 943, Grenze):** Ist die Übergabe offen und der Vertrag mündlich, bleibt das Ergebnis offen. -/
theorem uebergabe_offen_bleibt_offen : klagerecht943 .offen .muendlich = .offen := by
  decide

/-- **Befund (Notariatsaktsgesetz, Ergänzung zu § 943):** Eine bloß schriftliche Urkunde begründet nach § 943 das Klagerecht, genügt aber
    ohne wirkliche Übergabe dem Notariatsaktsgesetz nicht. -/
theorem schriftlich_genuegt_nicht_nzwg :
    klagerecht943 .nein .schriftlich = .durchUrkunde ∧ gueltigNachNotariatsaktsgesetz .nein .schriftlich = .nein := by
  decide

/-- **Befund:** Der Notariatsakt genügt beiden Vorschriften, gleich wie die Übergabe steht. -/
theorem notariatsakt_genuegt_beiden (w : Wertung) :
    klagerecht943 w .notariatsakt = .durchUrkunde ∧ gueltigNachNotariatsaktsgesetz w .notariatsakt = .ja := by
  cases w <;> decide

/-- Beispiele (alle Ausgänge von § 943). -/
theorem klagerecht943_beispiele :
    klagerecht943 .nein .muendlich = .keinKlagerecht ∧ klagerecht943 .ja .muendlich = .nichtAusgeschlossen ∧
    klagerecht943 .offen .muendlich = .offen ∧ klagerecht943 .nein .schriftlich = .durchUrkunde := by
  decide

/-! ## Gegenwärtiges und künftiges Vermögen (§ 944 ABGB) -/

/-- Art des Vermögens, über das der Schenkungsvertrag verfügt. -/
inductive Vermoegensart where
  /-- Gegenwärtiges Vermögen (Satz 1). -/
  | gegenwaertig
  /-- Künftiges Vermögen (Satz 2). -/
  | kuenftig
  deriving DecidableEq, Repr

/-- Rechtsprechung RS0018958: Allein entscheidend ist, ob über etwas verfügt wird, auf das bereits ein sicherer Anspruch als Teil des
    vorhandenen Vermögens besteht (dann gegenwärtig) oder nicht (dann künftig). -/
def art944 (sichererAnspruch : Bool) : Vermoegensart :=
  if sichererAnspruch then .gegenwaertig else .kuenftig

/-- Wirkung des Vertrages nach § 944, in Cent. -/
structure Wirkung944 where
  /-- Der Teil, der besteht. -/
  wirksamCent : Nat
  /-- Der Teil, der nicht besteht („nur in so weit“). -/
  uebersteigendCent : Nat
  deriving DecidableEq, Repr

/-- § 944: Das gegenwärtige Vermögen kann ganz verschenkt werden (Satz 1, Grenzen außerhalb von § 944 bleiben ungeprüft); ein Vertrag über
    das künftige Vermögen besteht nur, soweit er die Hälfte dieses Vermögens nicht übersteigt (Satz 2). -/
def wirkung944 (art : Vermoegensart) (geschenktCent kuenftigesVermoegenCent : Nat) : Wirkung944 :=
  match art with
  | .gegenwaertig => ⟨geschenktCent, 0⟩
  | .kuenftig =>
    if 2 * geschenktCent ≤ kuenftigesVermoegenCent then ⟨geschenktCent, 0⟩
    else ⟨kuenftigesVermoegenCent / 2, geschenktCent - kuenftigesVermoegenCent / 2⟩

/-- **Befund (§ 944 Satz 2):** Über das künftige Vermögen besteht der Vertrag höchstens bis zur Hälfte; der Rest ist der übersteigende Teil. -/
theorem kuenftig_haelfte (g v : Nat) :
    (wirkung944 .kuenftig g v).wirksamCent * 2 ≤ v ∧
      (wirkung944 .kuenftig g v).wirksamCent + (wirkung944 .kuenftig g v).uebersteigendCent = g := by
  simp only [wirkung944]
  split <;> dsimp only <;> omega

/-- **Befund (§ 944 Satz 2, Grenze):** Genau die Hälfte ist noch wirksam, ein Cent mehr übersteigt. -/
theorem haelfte_grenze :
    wirkung944 .kuenftig 5000 10000 = ⟨5000, 0⟩ ∧ wirkung944 .kuenftig 5001 10000 = ⟨5000, 1⟩ ∧
    wirkung944 .kuenftig 5000 9999 = ⟨4999, 1⟩ ∧ wirkung944 .kuenftig 4999 9999 = ⟨4999, 0⟩ := by
  decide

/-- **Befund (§ 944 Satz 1):** Das gegenwärtige Vermögen unterliegt keiner Grenze aus § 944. -/
theorem gegenwaertig_unbeschraenkt (g v : Nat) : wirkung944 .gegenwaertig g v = ⟨g, 0⟩ := by
  rfl

/-- **Befund (Rechtsprechung RS0018958):** Ein sicherer Anspruch (etwa auf Einantwortung) zählt zum gegenwärtigen Vermögen. -/
theorem art944_sicher : art944 true = .gegenwaertig ∧ art944 false = .kuenftig := by
  decide

/-! ## Haftung für fremde Sachen (§ 945 ABGB) -/

/-- Ausgang nach § 945. -/
inductive Haftung945 where
  /-- „haftet für die nachtheiligen Folgen“. -/
  | haftetFuerNachteiligeFolgen
  /-- § 945 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 945: Wer wissentlich eine fremde Sache verschenkt und dem Geschenknehmer diesen Umstand verschweigt, haftet für die nachteiligen
    Folgen. -/
def haftung945 (fremdeSache wissentlich verschwiegen : Bool) : Haftung945 :=
  if fremdeSache && wissentlich && verschwiegen then .haftetFuerNachteiligeFolgen else .nichtErfasst

/-- **Befund (§ 945):** Die Haftung trifft den Schenker genau dann, wenn alle drei Voraussetzungen vorliegen. -/
theorem haftung945_gdw (a b c : Bool) :
    haftung945 a b c = .haftetFuerNachteiligeFolgen ↔ a = true ∧ b = true ∧ c = true := by
  cases a <;> cases b <;> cases c <;> simp [haftung945]

/-! ## Unwiderruflichkeit (§ 946 ABGB) -/

/-- Wirkung des § 946. -/
inductive Wirkung946 where
  /-- „Schenkungsverträge dürfen in der Regel nicht widerrufen werden“. -/
  | regelUnwiderruflich
  /-- Eine Ausnahme wird geltend gemacht; ihre Voraussetzungen stehen in den folgenden Vorschriften, nicht in § 946. -/
  | ausnahmePruefen
  deriving DecidableEq, Repr

/-- § 946: Schenkungsverträge dürfen in der Regel nicht widerrufen werden. `ausnahmeGeltendGemacht`: Es wird ein Widerrufsgrund der
    folgenden Vorschriften geltend gemacht. -/
def wirkung946 (ausnahmeGeltendGemacht : Bool) : Wirkung946 :=
  if ausnahmeGeltendGemacht then .ausnahmePruefen else .regelUnwiderruflich

/-- **Befund (§ 946):** Ohne geltend gemachte Ausnahme bleibt der Vertrag unwiderruflich. -/
theorem regel_unwiderruflich : wirkung946 false = .regelUnwiderruflich := by
  decide

/-- **Befund (§ 946, Grenze):** Mit einer Ausnahme verweist § 946 auf andere Vorschriften; er entscheidet den Widerruf nicht. -/
theorem ausnahme_verweist : wirkung946 true = .ausnahmePruefen := by
  decide

end AustrianLawLean.ABGB.Schenkung
