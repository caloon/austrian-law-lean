import AustrianLawLean.Grundlagen.Wertung

/-!
# Eigentum: Erwerbsfähigkeit, Beschränkungen, Rechte des Eigentümers und Grundstücksvertiefung (§§ 355, 356, 358, 362, 363, 364b ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück, Abschnitt „Von dem Eigenthumsrechte“: § 355 (`NOR12018081`), § 356 (`NOR12018082`), § 358 (`NOR40079131`), § 362 (`NOR12018088`), § 363 (`NOR12018089`), § 364b (`NOR12019256`). Der Wortlaut des § 355, § 356, § 362 und § 363 ist seit dem Inkrafttreten am 1. Jänner 1812 unverändert (RIS: „gültig ab 01.01.1812“); § 358 trägt den Vermerk „zuletzt geändert durch BGBl. I Nr. 113/2006“ (gültig ab 25. Juli 2006), § 364b „zuletzt geändert durch RGBl. Nr. 69/1916“ (gültig ab 1. Jänner 1917). Der Begriff des Eigentums (§§ 353, 354), die Schranken durch Nachbarrechte (§ 364) und die Eigentumsklage (§§ 366 ff) stehen in den schon vorhandenen Modulen `Nachbarrecht` und `Eigentum`, das Miteigentum (§ 361) in `Miteigentum`. Besitz (§§ 317 bis 352) steht in den Modulen `Besitz…` desselben Pakets (nur im Text erwähnt, kein `import`). § 357 (unvollständiges Eigentum), §§ 359 bis 361 und § 364 Abs 1 bis 3 gehören nicht zu diesem Modul und sind hier nicht gelesen.

Zitate:
* **§ 355 ABGB:** „Alle Sachen sind insgemein Gegenstände des Eigenthumsrechtes, und jedermann, den die Gesetze nicht ausdrücklich ausschließen, ist befugt, dasselbe durch sich selbst oder durch einen andern in seinem Nahmen zu erwerben.“
* **§ 356 ABGB:** „Wer also behauptet, daß der Person, die etwas erwerben will, in Rücksicht ihrer persönlichen Fähigkeit, oder in Rücksicht auf die Sache, die erworben werden soll, ein gesetzliches Hinderniß entgegen stehe, dem liegt der Beweis ob.“
* **§ 358 ABGB:** „Alle Arten der Beschränkungen durch das Gesetz oder durch den Willen des Eigenthümers heben die Vollständigkeit des Eigenthumes nicht auf.“
* **§ 362 ABGB:** „Kraft des Rechtes, frey über sein Eigenthum zu verfügen, kann der vollständige Eigenthümer in der Regel seine Sache nach Willkühr benützen oder unbenützt lassen; er kann sie vertilgen, ganz oder zum Theile auf Andere übertragen, oder unbedingt sich derselben begeben, das ist, sie verlassen.“
* **§ 363 ABGB:** „Eben diese Rechte genießen auch unvollständige, sowohl Ober- als Nutzungseigenthümer; nur darf der Eine nichts vornehmen, was mit dem Rechte des Andern im Widerspruche steht.“
* **§ 364b ABGB:** „Ein Grundstück darf nicht in der Weise vertieft werden, daß der Boden oder das Gebäude des Nachbars die erforderliche Stütze verliert, es sei denn, daß der Besitzer des Grundstückes für eine genügende anderweitige Befestigung Vorsorge trifft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 355 (1 Treffer), § 356 (5), § 358 (160 Treffer, die ersten zehn gelesen, **150 nicht gelesen**; die gelesenen betreffen überwiegend die Treuhand), § 362 (22, zehn gelesen, **zwölf nicht**), § 363 (0), § 364b (57, zehn gelesen, **47 nicht**). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* **§ 355, OGH RS0010248** (`ECLI:AT:OGH0002:1980:RS0010248`): »Die Regelung des ABGB über das Eigentumsrecht sind (ebenso wie die sonstigen sachenrechtlichen Norm) auf Rechte nicht voll anwendbar. Wenn vor einem ‚Eigentumsrecht an Forderungen‘ gesprochen wird, soll damit nur ausgedrückt werden, daß dieses Recht einer bestimmten Person zusteht.«
* **§ 356, OGH RS0010357** (`ECLI:AT:OGH0002:1990:RS0010357`): »Erwerbsbeschränkungen nach § 356 ABGB sind wie Ausübungsbeschränkungen ( §§ 358, 364 ABGB ) nur bei besonderer Anordnung anzunehmen. Im Zweifel steht der Erwerb einer veräußerlichen Sache jedermann frei.« **RS0010356**: »Das rechtliche Interesse an der Verfolgung eines Anspruches gegen eine Ordensperson kann nicht allein deshalb verneint werden, weil sie das Gelübde der Armut abgelegt hat.« **RS0009724**, **RS0010359**, **RS0010360** (Grabstätten und Gruft): nicht modelliert.
* **§ 358, OGH RS0010444** (`ECLI:AT:OGH0002:1961:RS0010444`): »Der Begriff der Treuhand ist im österreichischen Recht nicht geregelt, sein Inhalt wird allgemein von der Lehre bestimmt und richtet sich im Einzelnen nach den Parteienvereinbarungen. Diesen muss entnommen werden, welche Einschränkungen das Eigentum des Treuhänders gegenüber dem allgemeinen Eigentumsbegriff erfährt.« **RS0010457**: Bei der Inkassozession liege (»Im Regelfall liegt die Übertragung eines Vollrechtes unter obligatorischen Beschränkungen, somit eine Art Treuhand […] vor«) eine Treuhand vor. **RS0010415** und **RS0107334** (mehrseitige Treuhand), **RS0010472**, **RS0010417** und **RS0104573** (Treuhänder, Notar), **RS0010404**, **RS0010363** und **RS0053157** (Sicherungsübereignung, Hypothek, Prozessstandschaft): nicht modelliert.
* **§ 362, OGH RS0110726** (`ECLI:AT:OGH0002:1998:RS0110726`): »Bei verbücherten Liegenschaften muss die Preisgabe des Eigentums im öffentlichen Buch eingetragen werden. Einzutragen ist aber nicht die Löschung des Eigentums für den letzten Inhaber, sondern die Herrenlosigkeit des Grundstücks. Die Grundbuchseinlage ist nicht zu löschen, sondern bleibt bestehen.« **RS0110725** (`ECLI:AT:OGH0002:1998:RS0110725`): »Es besteht die Möglichkeit der Preisgabe auch für unbewegliche Sachen.« **RS0010426** (`ECLI:AT:OGH0002:1988:RS0010426`): »Der Eigentümer einer Liegenschaft kann auch gegen einen Störer allein mit schlichter Unterlassungsklage gem § 362 ABGB vorgehen oder aber iSd § 523 ABGB auch den Bestand eines von diesem Beklagten etwa beanspruchten Rechtes zum Gegenstand der Freiheitsklage machen […].« **RS0010069**: »Die Gebrauchsmöglichkeit ist neben dem Substanzwert des Eigentums kein selbständiger Vermögenswert, so dass ein gesonderter Ersatz hiefür nicht in Betracht kommt.« **RS0114280**: Bei einer schlichten Unterlassungsklage gegen nur einen Miteigentümer als Störer liege kein Fall notwendiger Streitgenossenschaft vor. **RS0010327** (Kletterpflanze an fremder Mauer, zu §§ 354, 362) und **RS0115508** (Fruchtgenuss als Grunddienstbarkeit), **RS0010425**, **RS0017098** und **RS0012539** (Besitznachfolgerecht): nicht modelliert.
* **§ 364b, OGH RS0010710** (`ECLI:AT:OGH0002:1992:RS0010710`): »Nach nunmehr herrschender Rechtsprechung ist dem gefährdeten Nachbarn gegen eine unzulässige ‚Vertiefung‘ grundsätzlich auch die vorbeugende Unterlassungsklage gegen die drohende Beeinträchtigung seines Eigentums auch gegen einen bloß einmalig drohenden Eingriff zuzuerkennen. Die Geltendmachung des vorbeugenden Unterlassungsanspruches setzt allerdings voraus, daß die Gefahr einer unzulässigen ‚Vertiefung‘ besteht und konkret erkennbar ist.« **RS0010503** (`ECLI:AT:OGH0002:1981:RS0010503`): »Eine baubehördliche Genehmigung (zur Grundstücksvertiefung) ist nicht als Genehmigung im Sinne des § 364 a ABGB anzusehen und schließt die Rechtswidrigkeit der Schädigung des Nachbarn nicht aus, denn die privatrechtlichen Beziehungen werden von ihr nicht geregelt.« **RS0010449** (`ECLI:AT:OGH0002:1964:RS0010449`, zu §§ 364, 364a, 364b): »Der neben dem Unterlassungsanspruch bestehende Anspruch auf Ersatz des Schadens ist als Ausgleichsanspruch anzusehen und wird daher ohne Rücksicht auf Verschulden gewährt.« **RS0053282** (`ECLI:AT:OGH0002:1995:RS0053282`): »Auch auf einen Ausgleichsanspruch nach § 364b ABGB in analoger Anwendung des § 364a ABGB ist die Bestimmung des § 1323 ABGB anzuwenden.« **RS0010690** (`ECLI:AT:OGH0002:1962:RS0010690`): »Sowohl die Ersatzansprüche aus § 364b ABGB als auch die aus § 364a ABGB verjähren als Entschädigungsansprüche des § 1489 ABGB in drei Jahren.« **RS0010565**: »Die nachbarrechtlichen Ansprüche gelten auch im Verhältnis zwischen einem Privatgrundstück und einer öffentlichen Straße.« **RS0010501**, **RS0010550**, **RS0010648** und **RS0124334** (zu §§ 364, 364a, 364b allgemein): nicht modelliert.
* **§ 363:** keine Rechtssätze gefunden.

## Spannungen

### § 362: Preisgabe einer verbücherten Liegenschaft braucht die Eintragung
**Art:** Ergänzung

**Wortlaut:** § 362 „[…] oder unbedingt sich derselben begeben, das ist, sie verlassen.“ (`NOR12018088`). Der Wortlaut verlangt nur das Verlassen.

**Rechtsprechung:** OGH RS0110726: »Bei verbücherten Liegenschaften muss die Preisgabe des Eigentums im öffentlichen Buch eingetragen werden.« RS0110725: »Es besteht die Möglichkeit der Preisgabe auch für unbewegliche Sachen.«

**Modell:** `verlassenWirksam362` hat zwei Lesarten (`LesartVerlassen`): `wortlaut` (der unbedingte, erklärte Wille genügt) und `rechtsprechung` (bei verbücherten Liegenschaften zusätzlich die Eintragung der Herrenlosigkeit). Die Lesarten gehen genau dann auseinander, wenn eine verbücherte Liegenschaft unbedingt aufgegeben, aber nicht eingetragen wird (`lesarten_362_weichen_ab_gdw`). Bei beweglichen Sachen und Liegenschaften ohne Buch stimmen sie überein.

### § 364b: Ausgleichsanspruch ohne Verschulden bei Vertiefung
**Art:** Analogie

**Wortlaut:** § 364b „Ein Grundstück darf nicht in der Weise vertieft werden, daß der Boden oder das Gebäude des Nachbars die erforderliche Stütze verliert, es sei denn, daß der Besitzer des Grundstückes für eine genügende anderweitige Befestigung Vorsorge trifft.“ (`NOR12019256`). Der Satz enthält ein Verbot und keine Rechtsfolge.

**Rechtsprechung:** OGH RS0053282: Ein »Ausgleichsanspruch nach § 364b ABGB in analoger Anwendung des § 364a ABGB«; RS0010449: Der Anspruch auf Ersatz des Schadens sei ein Ausgleichsanspruch und werde »ohne Rücksicht auf Verschulden gewährt«; RS0010710: Die vorbeugende Unterlassungsklage setzt voraus, dass die Gefahr einer unzulässigen Vertiefung »besteht und konkret erkennbar ist«.

**Modell:** `folgen364b` hat zwei Lesarten (`Lesart364b`): `wortlaut` (nur das Verbot; ein Ausgleichsanspruch ist im Wortlaut nicht geregelt, daher `offen`) und `rechtsprechung` (Ausgleichsanspruch ohne Rücksicht auf Verschulden, wenn die Vertiefung unzulässig war und ein Schaden entstanden ist). Sie gehen genau dann auseinander, wenn die Vertiefung feststehend unzulässig war und ein Schaden entstanden ist (`lesarten_364b_weichen_ab`). Dass es sich um eine Analogie handelt, sagt RS0053282 ausdrücklich.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 355 spricht von „allen Sachen“; ob dazu auch Rechte gehören, sagt § 355 nicht, und RS0010248 hält die sachenrechtlichen Regeln für »auf Rechte nicht voll anwendbar«. § 353 nennt auch „unkörperliche Sachen“ (Modul `Nachbarrecht`). Das Modell behandelt nur die Frage, ob ein gesetzliches Hindernis erwiesen ist, und nimmt die Sache als gegeben.
* § 356 sagt „also“ und verweist damit auf § 355; die Beweislast trifft jeden, der ein Hindernis behauptet, ohne Rücksicht auf seine Stellung im Prozess (`beweislast356`). RS0010357 ergänzt, im Zweifel stehe der Erwerb jedermann frei.
* § 358 nennt Beschränkungen „durch das Gesetz oder durch den Willen des Eigenthümers“ und sagt, sie hielten das Eigentum nicht für vollständig unaufgehoben; was Eigentum unvollständig macht (§ 357), ist hier nicht gelesen. Das Modell nimmt die Unvollständigkeit als Tatsache.
* § 362 sagt „in der Regel“, ohne die Ausnahmen zu nennen; die Schranken (etwa § 364) nimmt das Modell als Wertung `schranke`.
* § 363 sagt „nichts vornehmen, was mit dem Rechte des Andern im Widerspruche steht“, ohne den Widerspruch zu bestimmen; das Modell nimmt ihn als Wertung des Falles.
* § 364b nennt „die erforderliche Stütze“ und „genügende anderweitige Befestigung“ nicht näher; beide sind Wertungen. Wessen Vorsorge gemeint ist, sagt der Satz: des Besitzers des vertieften Grundstücks.

## Befunde

* **§§ 355, 356 (`erwerbsfaehig`, `beweislast356`, `ohne_beweis_kann_erwerben`, `bewiesenes_hindernis_schliesst_aus`, `vertreter_wie_selbst`, `beweislast_beim_behauptenden`):** Jeder kann Eigentum erwerben, auch durch einen Vertreter, den die Gesetze nicht ausdrücklich ausschließen; wer ein Hindernis behauptet, muss es beweisen.
* **§ 358 (`vollstaendig358`, `beschraenkungen_aendern_nichts`):** Beschränkungen durch Gesetz oder durch den Willen des Eigentümers machen das Eigentum nicht unvollständig.
* **§§ 362, 363 (`darf362`, `schranke_geht_vor`, `vollstaendiger_eigentuemer_darf_alles`, `unvollstaendig_nicht_im_widerspruch`, `verlassenWirksam362`, `lesarten_362_weichen_ab_gdw`, `ohne_erklaerten_unbedingten_willen_unwirksam`):** Der vollständige Eigentümer darf in der Regel frei verfügen; der Ober- oder Nutzungseigentümer ebenso, aber nicht im Widerspruch zum Recht des Anderen; die Preisgabe einer verbücherten Liegenschaft braucht nach der Rechtsprechung die Eintragung.
* **§ 364b (`vertiefungVerboten364b`, `folgen364b`, `baubewilligung_unerheblich`, `verbot_gdw`, `genuegende_befestigung_erlaubt`, `lesarten_364b_weichen_ab`, `ausgleich_ohne_verschulden`, `vorbeugende_unterlassung_braucht_konkretes`, `ohne_schaden_kein_ausgleich`):** Die Vertiefung ist verboten, wenn der Nachbar die erforderliche Stütze verliert und der Besitzer nicht genügend vorsorgt; eine Baubewilligung ändert nichts.

**Annahmen:** Tatsachen (erwiesenes Hindernis, Unvollständigkeit, Art der Verfügung, Buchlage, Erklärung, Eintragung, Vorsorge, Schaden, Baubewilligung, konkrete Erkennbarkeit) sind Pflichtfelder ohne Voreinstellung; Wertungen (Schranke, Widerspruch, Verlust der Stütze, Genügen der Befestigung) sind `Wertung` und nie vorbelegt. Das Modell rechnet nach Kleene (`Wertung.und`, `Wertung.nicht`): Steht ein Ausschluss fest, ist das Ergebnis `nein`, auch wenn anderes offen ist.

## Nicht modelliert

* Die Treuhand (RS0010444 und weitere), die Sicherungsübereignung, die Inkassozession und die Beschränkungen des Treuhänders; Beschränkungen des Eigentums im Einzelnen (Veräußerungs- und Belastungsverbote, öffentlich-rechtliche Eigentumsbeschränkungen).
* Das Eigentum an Rechten (RS0010248), Grabstätten (RS0009724, RS0010359, RS0010360), Erwerbsverbote und Grundverkehrsrecht (Landesrecht).
* Die Eigentumsklage und die Freiheitsklage (Module `Eigentum`, `Dienstbarkeiten`), die Passivlegitimation bei Miteigentum (RS0114280), die Preisgabe im Grundbuchsverfahren (GBG), die Verjährung des Ausgleichsanspruchs nach drei Jahren (RS0010690 mit § 1489; der Wortlaut dort ist nicht gelesen) und die Höhe des Ersatzes nach § 1323 (RS0053282).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 355, 356, 358, 362, 363, 364b ABGB, OGH RS0010357, RS0010444, RS0110726, RS0010710, RS0053282, RS0010449 | `ohne_beweis_kann_erwerben`, `beschraenkungen_aendern_nichts`, `unvollstaendig_nicht_im_widerspruch`, `lesarten_362_weichen_ab_gdw`, `verbot_gdw`, `lesarten_364b_weichen_ab`

namespace AustrianLawLean.ABGB.EigentumSchranken

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 355, 356: Wer kann Eigentum erwerben? -/

/-- Das gesetzliche Hindernis, das jemandem den Erwerb verwehrt (§ 356). -/
inductive Hindernis where
  /-- Kein Hindernis. -/
  | keines
  /-- Ein Hindernis in Rücksicht auf die persönliche Fähigkeit der Person. -/
  | inDerPerson
  /-- Ein Hindernis in Rücksicht auf die Sache, die erworben werden soll. -/
  | inDerSache
  deriving DecidableEq, Repr

/-- Wer erwirbt: die Person selbst oder durch einen anderen in ihrem Namen (§ 355). -/
inductive ErwerbDurch where
  /-- Durch sich selbst. -/
  | selbst
  /-- Durch einen anderen in seinem Namen. -/
  | vertreter
  deriving DecidableEq, Repr

/-- Wer die Beweislast trägt (§ 356). -/
inductive Beweislast where
  /-- Wer behauptet, dass ein gesetzliches Hindernis entgegensteht. -/
  | behauptender
  /-- Der Erwerber. -/
  | erwerber
  deriving DecidableEq, Repr

/-- § 356: Wer ein gesetzliches Hindernis behauptet, dem liegt der Beweis ob. -/
def beweislast356 : Beweislast := .behauptender

/-- § 355: Kann die Person Eigentum erwerben, wenn das Hindernis `bewiesen` ist (`keines`: kein Hindernis bewiesen)? Ob sie selbst oder durch einen anderen in ihrem Namen erwirbt, macht keinen Unterschied. -/
def erwerbsfaehig (_durch : ErwerbDurch) (bewiesen : Hindernis) : Bool :=
  bewiesen == .keines

/-- § 356: Das Hindernis, das das Gericht berücksichtigt: das behauptete, wenn es bewiesen ist, sonst keines. -/
def beruecksichtigtesHindernis (behauptet : Hindernis) (bewiesen : Bool) : Hindernis :=
  if bewiesen then behauptet else .keines

/-- **Befund (§ 356):** Wird ein Hindernis behauptet, aber nicht bewiesen, kann die Person erwerben, auf welche Weise sie auch erwirbt. -/
theorem ohne_beweis_kann_erwerben (d : ErwerbDurch) (h : Hindernis) :
    erwerbsfaehig d (beruecksichtigtesHindernis h false) = true := by
  cases d <;> cases h <;> rfl

/-- **Befund (§§ 355, 356):** Ein bewiesenes Hindernis in der Person oder in der Sache schließt den Erwerb aus, ein fehlendes nicht. -/
theorem bewiesenes_hindernis_schliesst_aus (d : ErwerbDurch) :
    erwerbsfaehig d (beruecksichtigtesHindernis .inDerPerson true) = false ∧
    erwerbsfaehig d (beruecksichtigtesHindernis .inDerSache true) = false ∧
    erwerbsfaehig d (beruecksichtigtesHindernis .keines true) = true := by
  cases d <;> exact ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 355 „durch einen andern in seinem Nahmen“):** Wer durch einen Vertreter erwirbt, ist ebenso erwerbsfähig wie der, der selbst erwirbt. -/
theorem vertreter_wie_selbst (h : Hindernis) : erwerbsfaehig .selbst h = erwerbsfaehig .vertreter h := rfl

/-- **Befund (§ 356):** Die Beweislast trägt, wer das Hindernis behauptet. -/
theorem beweislast_beim_behauptenden : beweislast356 = .behauptender ∧ beweislast356 ≠ .erwerber := by
  decide

/-! ## § 358: Beschränkungen und Vollständigkeit des Eigentums -/

/-- Das Eigentum einer Person an einer Sache, soweit § 358 darauf abstellt. -/
structure Eigentum where
  /-- Das Eigentum ist (aus einem anderen Grund, § 357) unvollständig (geteilt in Ober- und Nutzungseigentum). -/
  unvollstaendig : Bool
  /-- Es besteht eine Beschränkung durch das Gesetz. -/
  durchGesetzBeschraenkt : Bool
  /-- Es besteht eine Beschränkung durch den Willen des Eigentümers. -/
  durchWillenBeschraenkt : Bool
  deriving DecidableEq, Repr

/-- § 358: Ist das Eigentum vollständig? Beschränkungen durch Gesetz oder Willen heben die Vollständigkeit nicht auf; entscheidend ist allein, ob das Eigentum aus anderem Grund unvollständig ist. -/
def vollstaendig358 (e : Eigentum) : Bool := !e.unvollstaendig

/-- **Befund (§ 358):** Beschränkungen ändern nichts an der Vollständigkeit: Zwei Fälle, die sich nur in den Beschränkungen unterscheiden, sind gleich vollständig. -/
theorem beschraenkungen_aendern_nichts (u g1 w1 g2 w2 : Bool) :
    vollstaendig358 ⟨u, g1, w1⟩ = vollstaendig358 ⟨u, g2, w2⟩ := rfl

/-- **Befund (§ 358):** Ein beschränktes Eigentum bleibt vollständig (soweit es nicht aus anderem Grund unvollständig ist). -/
theorem beschraenktes_eigentum_vollstaendig :
    vollstaendig358 ⟨false, true, true⟩ = true ∧ vollstaendig358 ⟨true, false, false⟩ = false := ⟨rfl, rfl⟩

/-! ## §§ 362, 363: Rechte des Eigentümers -/

/-- Die Art des Eigentums (§§ 362, 363). -/
inductive Eigentumsart where
  /-- Vollständiges Eigentum (§ 362). -/
  | vollstaendig
  /-- Obereigentum bei unvollständigem Eigentum (§ 363). -/
  | obereigentum
  /-- Nutzungseigentum bei unvollständigem Eigentum (§ 363). -/
  | nutzungseigentum
  deriving DecidableEq, Repr

/-- Was der Eigentümer mit der Sache tun will (§ 362). -/
inductive Verfuegung where
  /-- Die Sache benützen. -/
  | benuetzen
  /-- Die Sache unbenützt lassen. -/
  | unbenutztLassen
  /-- Die Sache vertilgen. -/
  | vertilgen
  /-- Die Sache ganz auf Andere übertragen. -/
  | uebertragenGanz
  /-- Die Sache zum Teil auf Andere übertragen. -/
  | uebertragenTeilweise
  /-- Die Sache unbedingt verlassen (Preisgabe). -/
  | verlassen
  deriving DecidableEq, Repr

/-- §§ 362, 363: Darf der Eigentümer so verfügen? Der vollständige Eigentümer in der Regel nach Willkür, solange keine Schranke entgegensteht (`schranke`, Wertung); der Ober- oder Nutzungseigentümer ebenso, aber nur, wenn die Verfügung dem Recht des Anderen nicht widerspricht (`widerspruchZumAnderen`, Wertung). -/
def darf362 (art : Eigentumsart) (_v : Verfuegung) (schranke widerspruchZumAnderen : Wertung) : Wertung :=
  und (nicht schranke)
    (match art with
     | .vollstaendig => ja
     | .obereigentum => nicht widerspruchZumAnderen
     | .nutzungseigentum => nicht widerspruchZumAnderen)

/-- **Befund (§ 362 „in der Regel“):** Steht eine Schranke fest, darf der Eigentümer nicht so verfügen, welche Art von Eigentum er auch hat und was immer zum Widerspruch offen ist. -/
theorem schranke_geht_vor (a : Eigentumsart) (v : Verfuegung) (w : Wertung) : darf362 a v ja w = nein := by
  cases a <;> cases w <;> rfl

/-- **Befund (§ 362):** Ohne Schranke darf der vollständige Eigentümer jede der sechs Verfügungen. -/
theorem vollstaendiger_eigentuemer_darf_alles (v : Verfuegung) : darf362 .vollstaendig v nein nein = ja := by
  cases v <;> rfl

/-- **Befund (§ 363 „nur darf der Eine nichts vornehmen, was mit dem Rechte des Andern im Widerspruche steht“):** Der Ober- und der Nutzungseigentümer dürfen dieselben Verfügungen wie der vollständige Eigentümer, aber nicht im feststehenden Widerspruch zum Recht des Anderen; steht der Widerspruch fest, ist es `nein`, auch wenn der vollständige Eigentümer dasselbe darf. -/
theorem unvollstaendig_nicht_im_widerspruch (v : Verfuegung) :
    darf362 .obereigentum v nein ja = nein ∧ darf362 .nutzungseigentum v nein ja = nein ∧
    darf362 .obereigentum v nein nein = ja ∧ darf362 .nutzungseigentum v nein nein = ja ∧
    darf362 .vollstaendig v nein ja = ja := by
  cases v <;> exact ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Die Lesarten zur Preisgabe (siehe Spannung im Dateikopf). -/
inductive LesartVerlassen where
  /-- Wortlaut: der unbedingte, erklärte Wille zu verlassen. -/
  | wortlaut
  /-- RS0110726: bei verbücherten Liegenschaften zusätzlich die Eintragung der Herrenlosigkeit im Buch. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 362 „oder unbedingt sich derselben begeben, das ist, sie verlassen“: Ist die Preisgabe wirksam? `willeErklaert`: Der Eigentümer hat den Willen zu verlassen erkennbar gemacht; `unbedingt`: ohne Bedingung; `verbuechert`: eine Liegenschaft mit Grundbuchseinlage; `eingetragen`: Die Herrenlosigkeit ist im Buch eingetragen. -/
def verlassenWirksam362 (l : LesartVerlassen) (willeErklaert unbedingt verbuechert eingetragen : Bool) : Bool :=
  willeErklaert && unbedingt &&
    (match l with
     | .wortlaut => true
     | .rechtsprechung => !verbuechert || eingetragen)

/-- **Befund (Spannung zu § 362):** Die Lesarten gehen bei erklärtem, unbedingtem Willen genau dann auseinander, wenn die Liegenschaft verbüchert und die Herrenlosigkeit nicht eingetragen ist. -/
theorem lesarten_362_weichen_ab_gdw (v e : Bool) :
    verlassenWirksam362 .wortlaut true true v e ≠ verlassenWirksam362 .rechtsprechung true true v e ↔ (v = true ∧ e = false) := by
  cases v <;> cases e <;> decide

/-- **Befund (§ 362):** Ohne erklärten oder bei bedingtem Willen ist die Preisgabe in keiner Lesart wirksam. -/
theorem ohne_erklaerten_unbedingten_willen_unwirksam (l : LesartVerlassen) (v e : Bool) :
    verlassenWirksam362 l false true v e = false ∧ verlassenWirksam362 l true false v e = false := by
  cases l <;> simp [verlassenWirksam362]

/-! ## § 364b: Vertiefung des Grundstücks -/

/-- § 364b: Ist die Vertiefung verboten? Verboten ist sie, wenn der Boden oder das Gebäude des Nachbars die erforderliche Stütze verliert (`stuetzeVerloren`, Wertung) und der Besitzer nicht für genügende anderweitige Befestigung Vorsorge trifft (`vorsorgeGetroffen` und `befestigungGenuegt`, Wertung). Eine baubehördliche Bewilligung ändert nichts (RS0010503). -/
def vertiefungVerboten364b (stuetzeVerloren : Wertung) (vorsorgeGetroffen : Bool) (befestigungGenuegt : Wertung) (_baubewilligung : Bool) : Wertung :=
  und stuetzeVerloren (nicht (und (ofBool vorsorgeGetroffen) befestigungGenuegt))

/-- **Befund (§ 364b, Ausnahme „es sei denn“):** Das Verbot steht genau dann fest, wenn der Verlust der Stütze feststeht und entweder keine Vorsorge getroffen wurde oder die Befestigung feststehend nicht genügt. -/
theorem verbot_gdw (s : Wertung) (v : Bool) (g : Wertung) (b : Bool) :
    vertiefungVerboten364b s v g b = ja ↔ (s = ja ∧ (v = false ∨ g = nein)) := by
  cases s <;> cases v <;> cases g <;> simp [vertiefungVerboten364b, Wertung.und, Wertung.nicht, ofBool]

/-- **Befund (RS0010503):** Eine Baubewilligung ändert am Verbot nichts. -/
theorem baubewilligung_unerheblich (s : Wertung) (v : Bool) (g : Wertung) :
    vertiefungVerboten364b s v g true = vertiefungVerboten364b s v g false := rfl

/-- **Befund (§ 364b):** Eine genügende Befestigung nimmt dem Verbot den Boden; verliert der Nachbar die Stütze nicht, gibt es kein Verbot. -/
theorem genuegende_befestigung_erlaubt :
    vertiefungVerboten364b ja true ja false = nein ∧ vertiefungVerboten364b nein false nein false = nein ∧
    vertiefungVerboten364b ja false offen false = ja := ⟨rfl, rfl, rfl⟩

/-- Die Lesarten zu den Folgen einer unzulässigen Vertiefung (siehe Spannung im Dateikopf). -/
inductive Lesart364b where
  /-- Wortlaut: nur das Verbot. -/
  | wortlaut
  /-- RS0053282, RS0010449, RS0010710: Ausgleichsanspruch ohne Verschulden, vorbeugende Unterlassung bei konkreter Gefahr. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Folgen einer Vertiefung für den Nachbarn. -/
structure Folgen where
  /-- Das Verbot gilt (§ 364b). -/
  verbot : Wertung
  /-- Vorbeugende Unterlassungsklage (nur Lesart `rechtsprechung`; verlangt konkret erkennbare Gefahr). -/
  vorbeugendeUnterlassung : Wertung
  /-- Ausgleichsanspruch ohne Rücksicht auf Verschulden (nur Lesart `rechtsprechung`). -/
  ausgleichsanspruch : Wertung
  deriving DecidableEq, Repr

/-- § 364b mit RS0010710, RS0010449 und RS0053282: Die Folgen einer Vertiefung. `verbotenWar`: Die Vertiefung war nach `vertiefungVerboten364b` unzulässig; `konkretErkennbar`: Die Gefahr ist konkret erkennbar; `schadenEingetreten`: Dem Nachbarn ist ein Schaden entstanden; `verschulden`: Der Vertiefende hat schuldhaft gehandelt (unerheblich). -/
def folgen364b (l : Lesart364b) (verbotenWar : Wertung) (konkretErkennbar schadenEingetreten _verschulden : Bool) : Folgen :=
  match l with
  | .wortlaut => { verbot := verbotenWar, vorbeugendeUnterlassung := offen, ausgleichsanspruch := offen }
  | .rechtsprechung =>
    { verbot := verbotenWar,
      vorbeugendeUnterlassung := und verbotenWar (ofBool konkretErkennbar),
      ausgleichsanspruch := und verbotenWar (ofBool schadenEingetreten) }

/-- **Befund (Spannung zu § 364b):** War die Vertiefung feststehend unzulässig und ist ein Schaden entstanden, gibt es nach der Rechtsprechung den Ausgleichsanspruch (`ja`), der Wortlaut regelt ihn nicht (`offen`). -/
theorem lesarten_364b_weichen_ab :
    (folgen364b .wortlaut ja true true false).ausgleichsanspruch = offen ∧
    (folgen364b .rechtsprechung ja true true false).ausgleichsanspruch = ja := ⟨rfl, rfl⟩

/-- **Befund (RS0010449):** Der Ausgleichsanspruch hängt nicht vom Verschulden ab. -/
theorem ausgleich_ohne_verschulden (v : Wertung) (k s : Bool) :
    (folgen364b .rechtsprechung v k s true).ausgleichsanspruch = (folgen364b .rechtsprechung v k s false).ausgleichsanspruch := rfl

/-- **Befund (RS0010710):** Die vorbeugende Unterlassungsklage steht nach der Rechtsprechung nur bei konkret erkennbarer Gefahr fest. -/
theorem vorbeugende_unterlassung_braucht_konkretes (v : Wertung) (s v' : Bool) :
    (folgen364b .rechtsprechung v false s v').vorbeugendeUnterlassung ≠ ja := by
  cases v <;> simp [folgen364b, Wertung.und, ofBool]

/-- **Befund (Gegenprobe zu RS0010449):** Ohne Schaden gibt es auch nach der Rechtsprechung keinen Ausgleichsanspruch, auch bei unzulässiger Vertiefung. -/
theorem ohne_schaden_kein_ausgleich (v' : Bool) :
    (folgen364b .rechtsprechung ja true false v').ausgleichsanspruch = nein := by
  cases v' <;> rfl

end AustrianLawLean.ABGB.EigentumSchranken
