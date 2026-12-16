import AustrianLawLean.Grundlagen.Wertung

/-!
# Frei gewordenes Vermächtnis, Vorrang des Unterhalts und Kürzung bei erschöpfter oder unzureichender Verlassenschaft (§§ 689 bis 694 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 689 (`NOR40172918`), § 690 (`NOR40172919`), § 691 (`NOR40172920`), § 692 (`NOR40172921`), § 693 (`NOR40172922`), § 694 (`NOR40172923`). Das Vermächtnis im Allgemeinen steht in `ABGB.TestamentVermaechtnis`, die Haftung der Erben (§ 802) in `ABGB.Erbantritt`, das Unterhaltsvermächtnis in `VermaechtnisSchuldUnterhaltAusbildung` und die Fälligkeit in `VermaechtnisAnfallFaelligkeit` desselben Pakets (nur im Text erwähnt, kein `import`); die Rechte des redlichen Besitzers (Verweis in § 694) stehen in `ABGB.BesitzerRechte`.

Zitate:
* **§ 689 ABGB** („Wem ein frei gewordenes Vermächtnis zufällt“): „Ein Vermächtnis, das der Vermächtnisnehmer nicht annehmen kann oder will, fällt dem Nachberufenen zu (§ 652). Wenn kein Nachberufener vorhanden ist und das gesamte Vermächtnis mehreren Personen zugedacht worden ist, wächst der Anteil, den einer von ihnen nicht erhält, den übrigen Vermächtnisnehmern zu. Außer diesen beiden Fällen bleibt ein frei gewordenes Vermächtnis in der Verlassenschaft.“
* **§ 690 ABGB** („Recht des Erben, wenn die Lasten die Verlassenschaft erschöpfen“): „Wenn die gesamte Verlassenschaft durch Vermächtnisse erschöpft ist, kann der beschränkt haftende Erbe nur die Vergütung seiner zum Besten der Verlassenschaft gemachten Auslagen und eine seinen Bemühungen angemessene Belohnung fordern. Will er die Verlassenschaft nicht selbst verwalten, so muss er die Bestellung eines Kurators beantragen.“
* **§ 691 ABGB:** „Können nicht alle Vermächtnisnehmer aus der Verlassenschaft befriedigt werden, so wird das Vermächtnis des Unterhalts vor allen anderen entrichtet; diesem Vermächtnisnehmer gebührt der Unterhalt mit dem Erbfall.“
* **§ 692 ABGB** („Recht des Erben, wenn die Lasten die Verlassenschaft übersteigen“): „Reicht die Verlassenschaft nicht zur Zahlung der Schulden und anderer pflichtmäßiger Auslagen sowie zur Leistung aller Vermächtnisse aus, so erleiden die Vermächtnisnehmer bei beschränkter Haftung der Erben (§ 802) einen verhältnismäßigen Abzug. Der beschränkt haftende Erbe kann, so lange eine solche Gefahr besteht, die Vermächtnisse auch nur gegen Sicherstellung leisten.“
* **§ 693 ABGB:** „Haben die Vermächtnisnehmer die Vermächtnisse bereits empfangen, so wird der verhältnismäßige Abzug nach dem Wert, den das Vermächtnis zum Zeitpunkt des Empfangs hatte, und den daraus gezogenen Nutzungen bestimmt.“
* **§ 694 ABGB:** „Der Vermächtnisnehmer kann zur Vermeidung einer Zahlung an die Verlassenschaft das Vermächtnis oder den in § 693 angeführten Wert und die bezogenen Nutzungen in die Verlassenschaft zurückstellen; in Rücksicht auf die Verbesserungen und Verschlechterungen wird er als ein redlicher Besitzer behandelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 689 (4 Treffer, alle gelesen), § 690 (0 Treffer), § 691 (1 Treffer, gelesen), § 692 (30 Treffer, die ersten zehn gelesen, **die übrigen 20 nicht gelesen**), § 693 (8 Treffer, alle gelesen), § 694 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Die Rechtssätze zu §§ 692 und 693 stammen großteils aus Entscheidungen vor dem Erbrechts-Änderungsgesetz 2015 (anzuwenden auf Todesfälle ab 1. 1. 2017); das Gesetz hat sich dabei geändert, und die Rechtssätze sagen nicht, ob sie unverändert fortgelten; ein Rechtssatz (RS0133737) nennt die alte Fassung ausdrücklich. Rechtssätze im Wortlaut:
* **§ 689, OGH RS0107759** (`ECLI:AT:OGH0002:1997:RS0107759`, 2 Ob 588/95; 26. 5. 1997): »Wird das mit einem Untervermächtnis belastete Vermächtnis ausgeschlagen, wird der Vermächtnisnehmer von seiner Verpflichtung gegenüber dem Untervermächtnisnehmer frei … Das Vermächtnis fällt einem allenfalls berufenen Ersatzvermächtnisnehmer zu, sonst dem Erben …« **RS0107758** (`ECLI:AT:OGH0002:1997:RS0107758`, 2 Ob 588/95; 26. 5. 1997): »Dem Vermächtnisnehmer steht es frei, das Vermächtnis auszuschlagen.« Vom Fall der Teilbarkeit abgesehen komme eine Teilausschlagung nicht in Betracht. **RS0012332** (`ECLI:AT:OGH0002:1987:RS0012332`, 6 Ob 529/87 u. a.; zuletzt 21. 2. 2013): »Im Verzicht auf den Erb- oder Pflichtteil liegt im Zweifel nicht auch ein Verzicht auf ein Vermächtnis.« **RS0015326** betrifft die Auslegung nach dem WEG 1948; nicht modelliert.
* **§ 691, OGH RS0015327** (`ECLI:AT:OGH0002:1970:RS0015327`, 6 Ob 304/69; 25. 2. 1970): »§ 691 ABGB begünstigt den Unterhaltslegatar zwar vor anderen Vermächtnisnehmern, nicht aber vor Pflichtteilsberechtigten.«
* **§ 692, OGH RS0012664** (`ECLI:AT:OGH0002:1983:RS0012664`, 5 Ob 591/83 u. a.; zuletzt 25. 10. 2011): »Die Vorschriften über die Legatsreduktion (§§ 690 ff ABGB) gelten analog für den ruhenden Nachlass.« **RS0012644** (`ECLI:AT:OGH0002:1992:RS0012644`, 1 Ob 627/91 u. a.; zuletzt 18. 12. 2020): »Das Recht zur Kürzung der Vermächtnisse nach dieser Bestimmung steht nur dem bedingt erbserklärten Erben zu.« **RS0012654** (`ECLI:AT:OGH0002:1983:RS0012654`, 5 Ob 591/83 u. a.; zuletzt 25. 10. 2011): Eine Legatsreduktion (gegebenenfalls auf null) trete ein, wenn und insoweit die mit dem gemeinen Wert zu schätzenden Nachlassaktiven nach Abzug der Nachlasspassiven und anderer pflichtmäßiger Auslagen nicht ausreichen, um alle Vermächtnisse zu begleichen; als pflichtmäßige Auslagen nennt der Rechtssatz Schulden des Erblassers, Begräbniskosten, Kosten der Verlassenschaftsabhandlung und Pflichtteilsansprüche. **RS0125595** (`ECLI:AT:OGH0002:2009:RS0125595`, 6 Ob 204/09g u. a.; zuletzt 24. 6. 2021): »Sachvermächtnisse sind möglichst naturaliter, aber unter Bedachtnahme auf die Interessen des Erben und der Legatare, zu kürzen; soweit dies nicht möglich ist, tritt Geld an ihre Stelle.« **RS0012633** (`ECLI:AT:OGH0002:1990:RS0012633`, 7 Ob 619/90 u. a.; zuletzt 24. 6. 2021): Solange der Erbe die Gefahr der Unzulänglichkeit bescheinigen kann, habe er gegenüber dem Legatar eine aufschiebende, den Verzug und die Verjährung hemmende Einrede; er habe die Unzulänglichkeit zu beweisen. **RS0012649** (`ECLI:AT:OGH0002:1992:RS0012649`, 1 Ob 627/91 u. a.; zuletzt 26. 5. 2021): Das Erbrecht kenne zwei voneinander unabhängige Formen der Legatsreduktion, die nach § 692 (Vermächtnisse übersteigen den Reinnachlass) und die nach § 783 (Pflichtteil). **RS0133737** (`ECLI:AT:OGH0002:2021:RS0133737`, 2 Ob 87/20p; 24. 6. 2021, zu § 692 in der Fassung vor dem Erbrechts-Änderungsgesetz 2015): Der Kürzungsanspruch könne einredeweise geltend gemacht werden; der Erbe müsse die Unzulänglichkeit des Nachlasses beweisen. Weitere gelesene Rechtssätze (RS0012643, RS0006607, RS0127914) betreffen die Kürzung zur Pflichtteilsergänzung, die Bestätigung nach § 178 AußStrG und die Erbteilungsanordnung; nicht modelliert.
* **§ 693, OGH RS0012659** (`ECLI:AT:OGH0002:1990:RS0012659`, 7 Ob 512/90 u. a.; zuletzt 17. 12. 2009): Besteht Streit über das Ausmaß der Kürzung zwischen dem gesetzlichen Erben, der auch pflichtteilsberechtigt ist, und dem Legatar, der das Vermächtnis bereits erhalten hat, sei die Wertberechnung »ausschließlich nach dem Wert im Zeitpunkt des Empfanges des Vermächtnisses vorzunehmen«; bei Liegenschaften sei der Zeitpunkt des Empfanges der, zu dem der Legatar in die Lage gesetzt ist, die Einverleibung zu beantragen. **RS0012656** (`ECLI:AT:OGH0002:1981:RS0012656`, 6 Ob 670/80; 18. 3. 1981): Nach dem Empfang des Vermächtnisses komme dem Vermächtnisnehmer wegen des vor ihm nach § 783 geforderten Beitrages das Recht der Rückstellung im Sinn des § 693 zu. **RS0012655** (`ECLI:AT:OGH0002:1981:RS0012655`, 6 Ob 670/80 u. a.; zuletzt 24. 6. 2021): Solange die Vermächtnisnehmer die Vermächtnisse im Sinn des § 693 nicht empfangen haben, hafteten sie nicht einem in seinem Pflichtteil verkürzten Noterben für dessen Forderung. **RS0012652** (`ECLI:AT:OGH0002:1990:RS0012652`, 7 Ob 512/90 u. a.; zuletzt 25. 3. 2021): »Über Zulässigkeit und Ausmaß der Vermächtniskürzung kann endgültig nur im Rechtsweg entschieden werden«. Weitere gelesene Rechtssätze (RS0012643, RS0016518, RS0012661, RS0012653) betreffen die Pflichtteilsergänzung; nicht modelliert.
* **§ 690 und § 694:** keine Rechtsprechung im RIS (0 Treffer).

## Spannungen

### § 692: Der Abzug trifft die Vermächtnisnehmer nach dem Wortlaut nur bei beschränkter Haftung der Erben, nach der Rechtsprechung auch beim ruhenden Nachlass
**Art:** Analogie

**Wortlaut:** § 692 Satz 1 „Reicht die Verlassenschaft nicht zur Zahlung der Schulden und anderer pflichtmäßiger Auslagen sowie zur Leistung aller Vermächtnisse aus, so erleiden die Vermächtnisnehmer bei beschränkter Haftung der Erben (§ 802) einen verhältnismäßigen Abzug.“ (`NOR40172921`)

**Rechtsprechung:** OGH RS0012664 (zuletzt 25. 10. 2011): »Die Vorschriften über die Legatsreduktion (§§ 690 ff ABGB) gelten analog für den ruhenden Nachlass.« Der Rechtssatz stammt aus einer Zeit vor dem Erbrechts-Änderungsgesetz 2015; ob er zur geltenden Fassung des § 692 (mit dem Verweis auf § 802) fortgilt, sagt er nicht.

**Modell:** `abzugBerechtigt` hat zwei Lesarten (`Lesart692`): `wortlaut` (nur bei beschränkter Haftung) und `rechtsprechung` (auch beim ruhenden Nachlass). Sie gehen genau dann auseinander, wenn die Haftung der Erben der ruhende Nachlass ist (`lesarten_692_weichen_ab_gdw`, `beispiel_692`). Bei unbeschränkter Haftung trifft § 692 keine Aussage (`unbeschraenkt_keine_aussage`). RS0012644 sagt, das Kürzungsrecht stehe nur dem bedingt erbserklärten Erben zu; das entspricht `beschraenkt`, und für `unbeschraenkt` gibt das Modell in beiden Lesarten keine Aussage (none), ebenso `verteilungNachHaftung` für die Verteilung der §§ 691, 692 (`verteilung_nach_haftung`). Wie sich RS0012644 (nur der bedingt erbserklärte Erbe) zu RS0012664 (auch der ruhende Nachlass) verhält, sagen die Rechtssätze nicht; das Modell lässt beide nebeneinander stehen. Ob die Verlassenschaft nicht reicht, ist keine Eingabe, sondern wird aus den Beträgen gerechnet (`reichtNicht`, `voll_gdw_reicht`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 689 Satz 1 „nicht annehmen kann oder will“: Die Gründe (Tod vor dem Anfall, Erbunfähigkeit, Ausschlagung) nennt § 689 nicht; das Modell setzt voraus, dass das Vermächtnis frei geworden ist. Ob ein Nachberufener vorhanden ist, nimmt es als Tatsache.
* § 689 Satz 2 „wächst der Anteil … den übrigen Vermächtnisnehmern zu“: Gibt es keine übrigen Vermächtnisnehmer (alle haben ausgeschlagen), sagt § 689 nichts; das Modell gibt dafür keine Aussage aus (none) und lässt das Vermächtnis weder in der Verlassenschaft noch beim Erben.
* § 689 Satz 3 „Außer diesen beiden Fällen“: Das Modell liest es so, dass das Vermächtnis in der Verlassenschaft bleibt, wenn es weder einen Nachberufenen gibt noch das gesamte Vermächtnis mehreren zugedacht wurde.
* § 690 „Wenn die gesamte Verlassenschaft durch Vermächtnisse erschöpft ist“: Satz 1 nennt „nur“ zwei Ansprüche des beschränkt haftenden Erben; Satz 2 „Will er die Verlassenschaft nicht selbst verwalten“ knüpft an dieselbe Lage an. Ob Satz 2 auch gilt, wenn die Verlassenschaft nicht erschöpft ist, sagt der Wortlaut nicht (keine Aussage). Ob die Auslagen „zum Besten der Verlassenschaft“ gemacht wurden und die Belohnung „angemessen“ ist, sind Wertungen; sie stehen nicht im Modell.
* § 691 „Können nicht alle Vermächtnisnehmer aus der Verlassenschaft befriedigt werden, so wird das Vermächtnis des Unterhalts vor allen anderen entrichtet“: RS0015327 sagt, der Vorrang gelte nicht gegenüber Pflichtteilsberechtigten; das Modell führt den Vorrang nur unter den Vermächtnisnehmern. Ob der Unterhaltsvermächtnisnehmer auch dann voll bedient wird, wenn selbst der Unterhalt die Verlassenschaft übersteigt, sagt der Wortlaut nicht; das Modell lässt ihn so viel erhalten wie vorhanden ist.
* § 691 „diesem Vermächtnisnehmer gebührt der Unterhalt mit dem Erbfall“: Der Satzteil ist nicht modelliert (siehe „Nicht modelliert“); die Fälligkeit nach § 685 bleibt davon unberührt (siehe das Modul `VermaechtnisAnfallFaelligkeit`).
* § 691 mit § 692: Dass nur der nach dem Unterhaltsvermächtnis verbleibende Rest verhältnismäßig auf die anderen Vermächtnisnehmer verteilt wird, ist die übliche Zusammenschau beider Paragraphen; ausdrücklich sagt das keiner von beiden. Das Modell rechnet so (`verteilung`) und liest den Unterhalt dabei nicht in den verhältnismäßigen Abzug hinein.
* § 692 „verhältnismäßigen Abzug“: Wie bei Nichtteilbarkeit und Rundung zu verfahren ist, sagt der Wortlaut nicht (RS0125595 zu Sachvermächtnissen); das Modell rechnet nur mit Beträgen in ganzen Cent, abgerundet.
* § 692 „pflichtmäßiger Auslagen“: Welche Auslagen es sind, sagt der Wortlaut nicht; RS0012654 nennt Begräbniskosten, Kosten der Verlassenschaftsabhandlung und Pflichtteilsansprüche. Das Modell nimmt den Gesamtbetrag der Schulden und pflichtmäßigen Auslagen als Eingabe.
* § 692 Satz 2 „auch nur gegen Sicherstellung leisten“: Das Modell stellt nur das Recht fest; die Einrede nach RS0012633 und die Beweislast stehen nicht im Modell.
* § 693 „nach dem Wert, den das Vermächtnis zum Zeitpunkt des Empfangs hatte, und den daraus gezogenen Nutzungen“: Der Wortlaut sagt nicht, wann bei Liegenschaften der Empfang liegt; RS0012659 nennt den Zeitpunkt, zu dem der Legatar die Einverleibung beantragen kann. Das Modell nimmt den Wert im Zeitpunkt des Empfangs als Eingabe.
* § 693 sagt nicht, nach welchem Wert die noch nicht empfangenen Vermächtnisse in den Abzug eingehen; das Modell nimmt deren Wert (Eingabe) und rechnet beide gleich. `verteilungMitEmpfang` setzt für jedes Vermächtnis die Abzugsgrundlage nach § 693 in die Verteilung ein (Annahme: Auch die Grundlagen der schon empfangenen Vermächtnisse zählen in der Summe der Verteilung mit; das Gesetz sagt es nicht ausdrücklich).
* § 694 „das Vermächtnis oder den in § 693 angeführten Wert und die bezogenen Nutzungen“: Ob „oder“ zwischen dem Vermächtnis (der Sache) und dem Wert samt Nutzungen steht oder die Nutzungen auch bei der Rückstellung der Sache gemeint sind, sagt der Wortlaut nicht ausdrücklich; das Modell liest „oder“ als Alternative zwischen Sache und Wert samt Nutzungen, rechnet aber nur, dass die Zahlung entfällt.

## Befunde

* **Frei gewordenes Vermächtnis (`nachberufener_geht_vor`, `anwachsung_ohne_nachberufenen`, `anwachsung_ohne_uebrige_keine_aussage`, `sonst_bleibt_in_verlassenschaft`, `beispiel_689`):** Ein frei gewordenes Vermächtnis fällt zuerst dem Nachberufenen zu, sonst wächst es den übrigen Vermächtnisnehmern an (wenn es mehreren gesamt zugedacht ist und es welche gibt), sonst bleibt es in der Verlassenschaft.
* **Erschöpfte Verlassenschaft (`erbe_nur_auslagen_und_belohnung`, `erbe_nicht_erschoepft_keine_aussage`, `kurator_wenn_nicht_selbst`, `kurator_selbst_keine_aussage`, `beispiel_690`):** Ist die Verlassenschaft durch Vermächtnisse erschöpft, kann der beschränkt haftende Erbe nur seine Auslagen und eine angemessene Belohnung fordern und muss einen Kurator beantragen, wenn er nicht selbst verwaltet.
* **Verteilung bei Unterdeckung (`unterhalt_vor_anderen`, `unterhalt_nie_mehr_als_vorhanden`, `alle_voll_wenn_es_reicht`, `summe_hoechstens_verfuegbar`, `anteil_monoton`, `voll_gdw_reicht`, `beispiel_691`):** Der Unterhaltsvermächtnisnehmer wird zuerst bedient; der Rest wird auf die anderen verhältnismäßig verteilt, die Summe überschreitet nie das Vorhandene.
* **Abzug nach Haftung (`lesarten_692_weichen_ab_gdw`, `unbeschraenkt_keine_aussage`, `verteilung_nach_haftung`, `verteilung_ruhender_nachlass`, `sicherstellung_nur_bei_gefahr`, `beispiel_692`):** Der Abzug (und die Verteilung der §§ 691, 692) und das Recht, nur gegen Sicherstellung zu leisten, stehen dem beschränkt haftenden Erben zu; nach der Rechtsprechung auch beim ruhenden Nachlass; bei unbeschränkter Haftung keine Aussage.
* **Abzug bei schon empfangenen Vermächtnissen und Rückstellung (`basis_empfangen`, `abzug_hoechstens_basis`, `abzug_null_wenn_es_reicht`, `anteil_plus_abzug`, `anteile_nach_grundlage`, `zurueckstellen_vermeidet_zahlung`, `zahlen_schuldet_abzug`, `beispiel_693_694`):** Bei empfangenen Vermächtnissen zählt der Wert beim Empfang samt Nutzungen; der Vermächtnisnehmer schuldet den Abzug, kann ihn aber durch Rückstellung vermeiden.

**Annahmen:** Alle Beträge sind ganze Cent, die Teilung rundet ab; der Rest bleibt unverteilt. Ob ein Nachberufener vorhanden ist, ob das Vermächtnis dem Ganzen nach mehreren zugedacht ist, ob die Verlassenschaft erschöpft ist und ob der Erbe selbst verwaltet, sind Tatsachen (Eingaben, ohne Voreinstellung). Die Gefahr der Unzulänglichkeit ist eine Wertung (`Wertung`); das Ergebnis lässt `offen` zu. „Vor allen anderen“ (§ 691) ist als Vorrang unter den Vermächtnisnehmern modelliert; der Unterhaltsvermächtnisnehmer erhält so viel, wie vorhanden ist, höchstens sein Vermächtnis. Die Verbindung von § 691 mit § 692 (nur der Rest wird verhältnismäßig verteilt) ist die übliche Zusammenschau, kein Wortlaut. Die Rechensätze zur Verteilung (`verteilung`) gelten für sich; als Rechtsfolge der §§ 691, 692 gilt die Verteilung nur, wenn der Abzug nach Haftung und Lesart berechtigt ist (`verteilungNachHaftung`).

## Nicht modelliert

* § 689: der Betrag der Anteile bei Anwachsung (Satz 2 sagt nicht, in welchem Verhältnis die übrigen den Anteil erhalten), die Gründe des Freiwerdens (Annahme und Ausschlagung nach §§ 647 ff, Erbunfähigkeit), das Ersatz- und Nachvermächtnis im Einzelnen (§ 652 und das Zehnte Hauptstück), Teilausschlagung (RS0107758), die Folgen für das Untervermächtnis (RS0107759, siehe `ABGB.TestamentVermaechtnis` zu § 650).
* § 690: die Vergütung und Belohnung im Einzelnen (Höhe, Angemessenheit), die Bestellung des Kurators (Verfahren), die Haftung des Erben (`ABGB.Erbantritt`).
* § 691: der Satzteil „diesem Vermächtnisnehmer gebührt der Unterhalt mit dem Erbfall“ (Beginn des Unterhaltsanspruchs; ein Datum ist keine Eingabe), das Verhältnis zum Pflichtteil (RS0015327), die Fälligkeit des Unterhalts im Einzelnen, der Betrag des Unterhalts.
* § 692: die Naturalkürzung von Sachvermächtnissen und die Zahlung an den Nachlass (RS0125595), die Bewertung der Aktiven und Passiven (RS0012654), die Einrede und ihr Beweis (RS0012633, RS0133737), das Verhältnis zur Kürzung nach § 783 (RS0012649), die Verfahrensfragen (RS0006607).
* § 693 und § 694: der Zeitpunkt des Empfangs im Einzelnen (RS0012659), die Rückstellung nach § 783 (RS0012656), die Behandlung der Verbesserungen und Verschlechterungen wie bei einem redlichen Besitzer (Verweis, `ABGB.BesitzerRechte`), der Wert der Sache bei der Rückstellung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 689 bis 694 ABGB, OGH RS0012664, RS0012644, RS0015327, RS0012659 | `unterhalt_vor_anderen`, `summe_hoechstens_verfuegbar`, `lesarten_692_weichen_ab_gdw`, `anteil_plus_abzug`

namespace AustrianLawLean.ABGB.VermaechtnisFreiwerdenKuerzung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 689: Frei gewordenes Vermächtnis -/

/-- Wohin ein frei gewordenes Vermächtnis fällt. -/
inductive Verbleib where
  /-- An den Nachberufenen (§ 689 Satz 1, § 652). -/
  | nachberufener
  /-- An die übrigen Vermächtnisnehmer (Anwachsung, § 689 Satz 2). -/
  | anwachsung
  /-- Es bleibt in der Verlassenschaft (§ 689 Satz 3). -/
  | inVerlassenschaft
  deriving DecidableEq, Repr

/-- § 689 ABGB: Wohin fällt das frei gewordene Vermächtnis? Gibt es einen Nachberufenen, an ihn (Satz 1); sonst, wenn das gesamte Vermächtnis mehreren zugedacht war, an die übrigen Vermächtnisnehmer (Satz 2), sofern es welche gibt (sonst keine Aussage, none); in allen anderen Fällen bleibt es in der Verlassenschaft (Satz 3). -/
def verbleib (nachberufenerVorhanden gesamtesMehrerenZugedacht : Bool) (anzahlUebrigeVermaechtnisnehmer : Nat) : Option Verbleib :=
  if nachberufenerVorhanden then some .nachberufener
  else if gesamtesMehrerenZugedacht then
    (if 0 < anzahlUebrigeVermaechtnisnehmer then some .anwachsung else none)
  else some .inVerlassenschaft

/-- **Befund (§ 689 Satz 1):** Gibt es einen Nachberufenen, fällt das Vermächtnis ihm zu, wie auch das Vermächtnis verteilt war. -/
theorem nachberufener_geht_vor (b : Bool) (n : Nat) : verbleib true b n = some .nachberufener := rfl

/-- **Befund (§ 689 Satz 2):** Ohne Nachberufenen wächst bei mehreren Vermächtnisnehmern der Anteil den übrigen zu. -/
theorem anwachsung_ohne_nachberufenen (n : Nat) (h : 0 < n) : verbleib false true n = some .anwachsung := by
  simp [verbleib, h]

/-- **Befund (§ 689 Satz 2):** Gibt es keine übrigen Vermächtnisnehmer, trifft die Norm keine Aussage. -/
theorem anwachsung_ohne_uebrige_keine_aussage : verbleib false true 0 = none := rfl

/-- **Befund (§ 689 Satz 3):** Ohne Nachberufenen und ohne gesamtes Vermächtnis an mehrere bleibt es in der Verlassenschaft. -/
theorem sonst_bleibt_in_verlassenschaft (n : Nat) : verbleib false false n = some .inVerlassenschaft := rfl

/-- Nicht-Leerheit: Mit Nachberufenem; ohne Nachberufenen, drei Vermächtnisnehmer, einer fällt weg (zwei übrig): Anwachsung; ohne Nachberufenen und nur einem Vermächtnisnehmer: Verlassenschaft; alle fallen weg: keine Aussage. -/
theorem beispiel_689 :
    verbleib true false 0 = some .nachberufener ∧ verbleib false true 2 = some .anwachsung ∧
    verbleib false false 0 = some .inVerlassenschaft ∧ verbleib false true 0 = none := by
  decide

/-! ## § 690: Erschöpfte Verlassenschaft -/

/-- Ein Anspruch des beschränkt haftenden Erben gegen die durch Vermächtnisse erschöpfte Verlassenschaft. -/
inductive Anspruch where
  /-- Vergütung der zum Besten der Verlassenschaft gemachten Auslagen. -/
  | auslagenersatz
  /-- Eine den Bemühungen angemessene Belohnung. -/
  | angemesseneBelohnung
  /-- Jeder andere Anspruch (etwa ein Anteil am Nachlass). -/
  | andererAnspruch
  deriving DecidableEq, Repr

/-- § 690 Satz 1 ABGB: Kann der beschränkt haftende Erbe den Anspruch fordern? Ist die gesamte Verlassenschaft durch Vermächtnisse erschöpft, nur Auslagenersatz und Belohnung („nur“): some true für sie, some false für alle anderen. Ist sie nicht erschöpft oder haftet er nicht beschränkt, trifft § 690 keine Aussage (none). -/
def erbeKannFordern (erschoepft beschraenktHaftend : Bool) (a : Anspruch) : Option Bool :=
  if erschoepft && beschraenktHaftend then
    (match a with
     | .andererAnspruch => some false
     | _ => some true)
  else none

/-- § 690 Satz 2 ABGB: Muss der Erbe die Bestellung eines Kurators beantragen? Ja (some true), wenn die Verlassenschaft erschöpft ist, er beschränkt haftet und sie nicht selbst verwalten will. Sonst trifft § 690 keine Aussage (none); dass er bei Selbstverwaltung keinen Kurator beantragen müsse, steht nicht darin. -/
def kuratorAntragNoetig (erschoepft beschraenktHaftend willSelbstVerwalten : Bool) : Option Bool :=
  if erschoepft && beschraenktHaftend && !willSelbstVerwalten then some true else none

/-- **Befund (§ 690 Satz 1):** Bei erschöpfter Verlassenschaft kann der beschränkt haftende Erbe nur Auslagenersatz und Belohnung fordern. -/
theorem erbe_nur_auslagen_und_belohnung :
    erbeKannFordern true true .auslagenersatz = some true ∧ erbeKannFordern true true .angemesseneBelohnung = some true ∧
    erbeKannFordern true true .andererAnspruch = some false := ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 690 Satz 1):** Ist die Verlassenschaft nicht erschöpft oder haftet der Erbe nicht beschränkt, trifft § 690 keine Aussage. -/
theorem erbe_nicht_erschoepft_keine_aussage (a : Anspruch) :
    erbeKannFordern false true a = none ∧ erbeKannFordern true false a = none := by
  cases a <;> exact ⟨rfl, rfl⟩

/-- **Befund (§ 690 Satz 2):** Will er nicht selbst verwalten, muss er einen Kurator beantragen. -/
theorem kurator_wenn_nicht_selbst : kuratorAntragNoetig true true false = some true := rfl

/-- **Befund (§ 690 Satz 2):** Will er selbst verwalten, trifft § 690 keine Aussage. -/
theorem kurator_selbst_keine_aussage : kuratorAntragNoetig true true true = none := rfl

/-- Nicht-Leerheit: Erschöpfte Verlassenschaft, beschränkt haftender Erbe: Auslagenersatz fordert er, einen Nachlassanteil nicht; Kurator, wenn er nicht selbst verwaltet. Ist der Nachlass nicht erschöpft: keine Aussage. -/
theorem beispiel_690 :
    erbeKannFordern true true .auslagenersatz = some true ∧ erbeKannFordern true true .andererAnspruch = some false ∧
    erbeKannFordern false true .auslagenersatz = none ∧ kuratorAntragNoetig true true false = some true ∧
    kuratorAntragNoetig false true false = none ∧ kuratorAntragNoetig true false false = none := by
  decide

/-! ## §§ 691, 692: Vorrang des Unterhalts und verhältnismäßiger Abzug -/

/-- Der Anteil eines Vermächtnisses `v` am Rest `rest`, wenn die Summe aller (anderen) Vermächtnisse `summe` den Rest übersteigt: verhältnismäßig, abgerundet (§ 692 Satz 1); reicht der Rest, bekommt jeder sein Vermächtnis. -/
def kuerzungsanteil (rest summe v : Nat) : Nat :=
  if summe ≤ rest then v else v * rest / summe

/-- §§ 691, 692 ABGB: Was erhalten die Vermächtnisnehmer, wenn die Verlassenschaft nicht reicht (Beträge in Cent)? Vorhanden ist die Verlassenschaft abzüglich der Schulden und pflichtmäßigen Auslagen. Das Unterhaltsvermächtnis wird zuerst entrichtet (§ 691); den Rest teilen sich die anderen verhältnismäßig (§ 692). Ergebnis: Unterhaltsvermächtnis und Liste der Anteile in der Reihenfolge der anderen. -/
def verteilung (verlassenschaft schuldenUndAuslagen unterhaltsvermaechtnis : Nat) (andere : List Nat) : Nat × List Nat :=
  let vorhanden := verlassenschaft - schuldenUndAuslagen
  let unterhalt := min vorhanden unterhaltsvermaechtnis
  let rest := vorhanden - unterhalt
  (unterhalt, andere.map (kuerzungsanteil rest andere.sum))

/-- Der Rest, den sich die anderen Vermächtnisnehmer nach dem Unterhaltsvermächtnis teilen (§ 691, § 692). -/
def restFuerAndere (verlassenschaft schuldenUndAuslagen unterhaltsvermaechtnis : Nat) : Nat :=
  verlassenschaft - schuldenUndAuslagen - min (verlassenschaft - schuldenUndAuslagen) unterhaltsvermaechtnis

/-- § 692 Satz 1 ABGB: Reicht die Verlassenschaft nach Schulden und pflichtmäßigen Auslagen nicht zur Leistung aller Vermächtnisse aus? Ja, wenn das Vorhandene kleiner ist als das Unterhaltsvermächtnis und die anderen Vermächtnisse zusammen; sonst nein. Übersteigen die Schulden die Verlassenschaft und gibt es keine Vermächtnisse, ergibt die abgeschnittene Subtraktion `nein`; dieser Fall hat nach § 692 keine Rechtsfolge. -/
def reichtNicht (verlassenschaft schuldenUndAuslagen unterhaltsvermaechtnis : Nat) (andere : List Nat) : Wertung :=
  ofBool (verlassenschaft - schuldenUndAuslagen < unterhaltsvermaechtnis + andere.sum)

/-- Hilfssatz: Die abgerundeten Anteile mal Nenner ergeben höchstens die Summe mal Zähler. -/
theorem summe_anteile_mul_le (r t : Nat) (l : List Nat) :
    (l.map fun v => v * r / t).sum * t ≤ l.sum * r := by
  induction l with
  | nil => simp
  | cons a rest ih =>
    simp only [List.map_cons, List.sum_cons] at ih ⊢
    have h1 : a * r / t * t ≤ a * r := Nat.div_mul_le_self _ _
    rw [Nat.add_mul, Nat.add_mul]
    omega

/-- Hilfssatz: Die Summe der Anteile übersteigt den Rest nie. -/
theorem summe_der_anteile_le (rest : Nat) (l : List Nat) : (l.map (kuerzungsanteil rest l.sum)).sum ≤ rest := by
  by_cases h : l.sum ≤ rest
  · have e : ∀ v, kuerzungsanteil rest l.sum v = v := fun v => by simp [kuerzungsanteil, h]
    rw [show kuerzungsanteil rest l.sum = fun v => v from funext e, List.map_id']
    exact h
  · have e : ∀ v, kuerzungsanteil rest l.sum v = v * rest / l.sum := fun v => by simp [kuerzungsanteil, h]
    rw [show kuerzungsanteil rest l.sum = fun v => v * rest / l.sum from funext e]
    have hp : 0 < l.sum := by omega
    have h1 := summe_anteile_mul_le rest l.sum l
    have h2 : (l.map fun v => v * rest / l.sum).sum * l.sum ≤ rest * l.sum := by
      rw [Nat.mul_comm rest]; exact h1
    exact Nat.le_of_mul_le_mul_right h2 hp

/-- **Befund (§ 691):** Das Unterhaltsvermächtnis wird voll entrichtet, soweit die Verlassenschaft reicht. -/
theorem unterhalt_vor_anderen (v s u : Nat) (a : List Nat) (h : u ≤ v - s) : (verteilung v s u a).1 = u := by
  simp only [verteilung]
  omega

/-- **Befund (§ 691):** Der Unterhalt erhält nie mehr, als vorhanden ist. -/
theorem unterhalt_nie_mehr_als_vorhanden (v s u : Nat) (a : List Nat) : (verteilung v s u a).1 ≤ v - s := by
  simp only [verteilung]
  omega

/-- **Befund (§ 691, § 692):** Reicht die Verlassenschaft für alle, erhält jeder sein Vermächtnis. -/
theorem alle_voll_wenn_es_reicht (v s u : Nat) (a : List Nat) (h : u + a.sum ≤ v - s) :
    verteilung v s u a = (u, a) := by
  simp only [verteilung]
  have hu : min (v - s) u = u := by omega
  rw [hu]
  have e : ∀ x, kuerzungsanteil (v - s - u) a.sum x = x := fun x => by
    have : a.sum ≤ v - s - u := by omega
    simp [kuerzungsanteil, this]
  rw [show kuerzungsanteil (v - s - u) a.sum = fun x => x from funext e, List.map_id']

/-- **Befund (§ 691, § 692):** Unterhalt und Anteile der anderen ergeben zusammen höchstens das Vorhandene. -/
theorem summe_hoechstens_verfuegbar (v s u : Nat) (a : List Nat) :
    (verteilung v s u a).1 + (verteilung v s u a).2.sum ≤ v - s := by
  simp only [verteilung]
  have := summe_der_anteile_le (v - s - min (v - s) u) a
  omega

/-- **Befund (§ 692):** Ein größeres Vermächtnis erhält nie weniger als ein kleineres. -/
theorem anteil_monoton (rest summe v w : Nat) (h : v ≤ w) : kuerzungsanteil rest summe v ≤ kuerzungsanteil rest summe w := by
  simp only [kuerzungsanteil]
  by_cases hs : summe ≤ rest
  · simp [hs, h]
  · simp only [hs, ite_false]
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- **Befund (§ 692 Satz 1):** Die Vermächtnisse werden genau dann voll geleistet, wenn die Verlassenschaft nach Schulden und Auslagen für alle reicht; reicht sie nicht, erhält mindestens ein Vermächtnisnehmer weniger. -/
theorem voll_gdw_reicht (v s u : Nat) (a : List Nat) :
    verteilung v s u a = (u, a) ↔ reichtNicht v s u a = nein := by
  constructor
  · intro h
    have h1 := summe_hoechstens_verfuegbar v s u a
    rw [h] at h1
    simp only [reichtNicht, ofBool]
    have : ¬ (v - s < u + a.sum) := by simp only at h1; omega
    simp [this]
  · intro h
    apply alle_voll_wenn_es_reicht
    simp only [reichtNicht, ofBool] at h
    by_cases hc : v - s < u + a.sum
    · simp [hc] at h
    · omega

/-- Nicht-Leerheit: Verlassenschaft 100 000 Euro, Schulden und Auslagen 40 000 Euro, Unterhaltsvermächtnis 10 000 Euro, zwei andere Vermächtnisse zu 40 000 und 20 000 Euro (in Cent): Der Unterhalt erhält 10 000, den Rest von 50 000 teilen die anderen im Verhältnis 2 : 1 (33 333,33 und 16 666,66 Euro, abgerundet). Reicht es für alle, bekommt jeder alles. Reicht es nicht einmal für den Unterhalt, bekommt er den Rest und die anderen nichts. -/
theorem beispiel_691 :
    verteilung 10000000 4000000 1000000 [4000000, 2000000] = (1000000, [3333333, 1666666]) ∧
    verteilung 10000000 4000000 1000000 [1000000, 2000000] = (1000000, [1000000, 2000000]) ∧
    verteilung 10000000 9500000 1000000 [4000000, 2000000] = (500000, [0, 0]) ∧
    reichtNicht 10000000 4000000 1000000 [4000000, 2000000] = ja ∧
    reichtNicht 10000000 4000000 1000000 [1000000, 2000000] = nein := by
  decide

/-- Die Lesarten zum Abzug (siehe Spannung im Dateikopf). -/
inductive Lesart692 where
  /-- Wortlaut: Abzug nur bei beschränkter Haftung der Erben. -/
  | wortlaut
  /-- RS0012664: analog auch beim ruhenden Nachlass. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Haftung, unter der die Vermächtnisse zu leisten sind. -/
inductive Haftung where
  /-- Beschränkte Haftung der Erben (§ 802). -/
  | beschraenkt
  /-- Unbeschränkte Haftung der Erben. -/
  | unbeschraenkt
  /-- Der Nachlass ruht noch (keine Erben eingeantwortet). -/
  | ruhenderNachlass
  deriving DecidableEq, Repr

/-- § 692 Satz 1 ABGB: Erleiden die Vermächtnisnehmer einen verhältnismäßigen Abzug, wenn die Verlassenschaft nicht reicht? Bei beschränkter Haftung ja; beim ruhenden Nachlass nach der Rechtsprechung (Analogie) ja, nach dem Wortlaut keine Aussage; bei unbeschränkter Haftung trifft § 692 keine Aussage (none). -/
def abzugBerechtigt (l : Lesart692) (h : Haftung) : Option Bool :=
  match l, h with
  | _, .beschraenkt => some true
  | .rechtsprechung, .ruhenderNachlass => some true
  | .wortlaut, .ruhenderNachlass => none
  | _, .unbeschraenkt => none

/-- § 692 Satz 2 ABGB: Kann die Leistung auf Sicherstellung beschränkt werden? Wenn der Abzug berechtigt ist und die Gefahr der Unzulänglichkeit besteht (Wertung); besteht sie nicht, trifft Satz 2 keine Aussage (none); ist sie offen, ist das Ergebnis offen. -/
def leistungNurGegenSicherstellung (l : Lesart692) (h : Haftung) (gefahr : Wertung) : Option Wertung :=
  match abzugBerechtigt l h with
  | some true =>
    (match gefahr with
     | .ja => some ja
     | .offen => some offen
     | .nein => none)
  | _ => none

/-- §§ 691, 692 ABGB: Die Verteilung (`verteilung`) gibt es nur, wenn der Abzug nach `abzugBerechtigt` berechtigt ist; bei unbeschränkter Haftung und, nach dem Wortlaut, beim ruhenden Nachlass trifft § 692 keine Aussage (none). Reicht die Verlassenschaft für alle, ist die Verteilung die volle Leistung (`voll_gdw_reicht`). -/
def verteilungNachHaftung (l : Lesart692) (h : Haftung) (verlassenschaft schuldenUndAuslagen unterhaltsvermaechtnis : Nat)
    (andere : List Nat) : Option (Nat × List Nat) :=
  match abzugBerechtigt l h with
  | some true => some (verteilung verlassenschaft schuldenUndAuslagen unterhaltsvermaechtnis andere)
  | _ => none

/-- **Befund (§ 692 Satz 1, Verbindung mit der Haftung):** Bei beschränkter Haftung gilt die Verteilung in beiden Lesarten; bei unbeschränkter Haftung gibt es keine Aussage; die Lesarten gehen bei der Verteilung genau dann auseinander, wenn der Nachlass ruht. -/
theorem verteilung_nach_haftung (l : Lesart692) (v s u : Nat) (a : List Nat) :
    verteilungNachHaftung l .beschraenkt v s u a = some (verteilung v s u a) ∧ verteilungNachHaftung l .unbeschraenkt v s u a = none := by
  cases l <;> exact ⟨rfl, rfl⟩

/-- **Befund (Spannung zu § 692, RS0012664):** Beim ruhenden Nachlass verteilt nur die Rechtsprechung (Analogie); der Wortlaut sagt dazu nichts. -/
theorem verteilung_ruhender_nachlass (v s u : Nat) (a : List Nat) :
    verteilungNachHaftung .wortlaut .ruhenderNachlass v s u a = none ∧
    verteilungNachHaftung .rechtsprechung .ruhenderNachlass v s u a = some (verteilung v s u a) := ⟨rfl, rfl⟩

/-- **Befund (Spannung zu § 692, RS0012664):** Die Lesarten gehen genau dann auseinander, wenn es der ruhende Nachlass ist. -/
theorem lesarten_692_weichen_ab_gdw (h : Haftung) :
    abzugBerechtigt .wortlaut h ≠ abzugBerechtigt .rechtsprechung h ↔ h = .ruhenderNachlass := by
  cases h <;> simp [abzugBerechtigt]

/-- **Befund (§ 692 Satz 1):** Bei unbeschränkter Haftung trifft § 692 keine Aussage; der Abzug ist weder angeordnet noch ausgeschlossen. -/
theorem unbeschraenkt_keine_aussage (l : Lesart692) : abzugBerechtigt l .unbeschraenkt = none := by
  cases l <;> rfl

/-- **Befund (§ 692 Satz 2):** Das Recht, nur gegen Sicherstellung zu leisten, besteht nur bei Gefahr der Unzulänglichkeit und berechtigtem Abzug; besteht die Gefahr nicht, trifft Satz 2 keine Aussage. -/
theorem sicherstellung_nur_bei_gefahr (l : Lesart692) :
    leistungNurGegenSicherstellung l .beschraenkt ja = some ja ∧ leistungNurGegenSicherstellung l .beschraenkt nein = none ∧
    leistungNurGegenSicherstellung l .beschraenkt offen = some offen ∧ leistungNurGegenSicherstellung l .unbeschraenkt ja = none := by
  cases l <;> exact ⟨rfl, rfl, rfl, rfl⟩

/-- Nicht-Leerheit: Beschränkt haftender Erbe: Abzug in beiden Lesarten. Ruhender Nachlass: nur nach der Rechtsprechung. Unbeschränkt haftender Erbe: keine Aussage; Sicherstellungsrecht bei Gefahr. -/
theorem beispiel_692 :
    abzugBerechtigt .wortlaut .beschraenkt = some true ∧ abzugBerechtigt .rechtsprechung .ruhenderNachlass = some true ∧
    abzugBerechtigt .wortlaut .ruhenderNachlass = none ∧ abzugBerechtigt .rechtsprechung .unbeschraenkt = none ∧
    leistungNurGegenSicherstellung .rechtsprechung .ruhenderNachlass ja = some ja ∧
    leistungNurGegenSicherstellung .wortlaut .ruhenderNachlass ja = none := by
  decide

/-! ## §§ 693, 694: Schon empfangene Vermächtnisse, Rückstellung -/

/-- Ein Vermächtnis für die Abzugsrechnung. -/
structure Vermaechtnis where
  /-- Der Wert in Cent, soweit noch nicht empfangen (Eingabe, § 693 sagt dazu nichts). -/
  wert : Nat
  /-- Bei schon empfangenem Vermächtnis: der Wert beim Empfang und die daraus gezogenen Nutzungen, in Cent. -/
  empfangen : Option (Nat × Nat)
  deriving DecidableEq, Repr

/-- § 693 ABGB: Die Grundlage für den Abzug eines Vermächtnisses: bei schon empfangenem der Wert zum Zeitpunkt des Empfangs plus die daraus gezogenen Nutzungen, sonst der Wert. -/
def abzugsgrundlage (v : Vermaechtnis) : Nat :=
  match v.empfangen with
  | some (w, n) => w + n
  | none => v.wert

/-- Die Anteile der anderen Vermächtnisnehmer, wenn die Grundlage für jeden `abzugsgrundlage` ist (§ 693 mit §§ 691, 692): Die Verteilung rechnet mit den Grundlagen statt mit den Werten. -/
def verteilungMitEmpfang (verlassenschaft schuldenUndAuslagen unterhaltsvermaechtnis : Nat) (andere : List Vermaechtnis) :
    Nat × List Nat :=
  verteilung verlassenschaft schuldenUndAuslagen unterhaltsvermaechtnis (andere.map abzugsgrundlage)

/-- Der Abzug (Betrag, den der Vermächtnisnehmer nicht behalten darf oder erhält), wenn die Grundlage `g` ist, der Rest `rest` und die Summe der Grundlagen `summe`. -/
def abzugsbetrag (rest summe g : Nat) : Nat := g - kuerzungsanteil rest summe g

/-- § 694 ABGB: Die Wahl des Vermächtnisnehmers, die Zahlung an die Verlassenschaft zu vermeiden. -/
inductive Wahl where
  /-- Er zahlt den Abzug. -/
  | zahlen
  /-- Er stellt die Sache zurück. -/
  | sacheZurueckstellen
  /-- Er stellt den Wert und die bezogenen Nutzungen zurück. -/
  | wertUndNutzungenZurueckstellen
  deriving DecidableEq, Repr

/-- § 694 ABGB: Die Zahlung an die Verlassenschaft in Cent: den Abzug, wenn er zahlt, nichts, wenn er zurückstellt. -/
def zahlungAnVerlassenschaft (w : Wahl) (abzug : Nat) : Nat :=
  match w with
  | .zahlen => abzug
  | _ => 0

/-- **Befund (§ 693):** Bei empfangenem Vermächtnis zählt der Wert beim Empfang samt Nutzungen; sonst der Wert. -/
theorem basis_empfangen (w n x : Nat) :
    abzugsgrundlage ⟨x, some (w, n)⟩ = w + n ∧ abzugsgrundlage ⟨x, none⟩ = x := ⟨rfl, rfl⟩

/-- **Befund (§ 692, § 693):** Der Abzug übersteigt nie die Grundlage. -/
theorem abzug_hoechstens_basis (r s g : Nat) : abzugsbetrag r s g ≤ g := by
  simp only [abzugsbetrag]
  omega

/-- **Befund (§ 692):** Reicht der Rest für die Summe, gibt es keinen Abzug. -/
theorem abzug_null_wenn_es_reicht (r s g : Nat) (h : s ≤ r) : abzugsbetrag r s g = 0 := by
  simp [abzugsbetrag, kuerzungsanteil, h]

/-- **Befund (§ 692):** Anteil und Abzug ergeben zusammen die Grundlage (nichts geht verloren). -/
theorem anteil_plus_abzug (r s g : Nat) : kuerzungsanteil r s g + abzugsbetrag r s g = g := by
  simp only [abzugsbetrag, kuerzungsanteil]
  by_cases hs : s ≤ r
  · simp [hs]
  · simp only [hs, ite_false]
    have : g * r / s ≤ g := by
      by_cases hz : s = 0
      · subst hz; simp
      · exact (Nat.div_le_iff_le_mul_add_pred (by omega)).2 (by
          have : g * r ≤ g * s := Nat.mul_le_mul_left _ (by omega)
          have : g * s = s * g := Nat.mul_comm _ _
          omega)
    omega

/-- **Befund (§ 693 mit § 692):** Die Anteile der anderen Vermächtnisnehmer bei schon empfangenen Vermächtnissen sind der verhältnismäßige Anteil an der Summe der Grundlagen; Anteil und Abzug des einzelnen ergeben seine Grundlage. -/
theorem anteile_nach_grundlage (v s u : Nat) (andere : List Vermaechtnis) :
    (verteilungMitEmpfang v s u andere).2 =
      andere.map (fun x => kuerzungsanteil (restFuerAndere v s u) (andere.map abzugsgrundlage).sum (abzugsgrundlage x)) := by
  simp only [verteilungMitEmpfang, verteilung, restFuerAndere, List.map_map]
  rfl

/-- **Befund (§ 694):** Stellt der Vermächtnisnehmer zurück, entfällt die Zahlung, wie hoch der Abzug auch ist. -/
theorem zurueckstellen_vermeidet_zahlung (a : Nat) :
    zahlungAnVerlassenschaft .sacheZurueckstellen a = 0 ∧ zahlungAnVerlassenschaft .wertUndNutzungenZurueckstellen a = 0 := ⟨rfl, rfl⟩

/-- **Befund (§ 694):** Zahlt er, schuldet er den Abzug. -/
theorem zahlen_schuldet_abzug (a : Nat) : zahlungAnVerlassenschaft .zahlen a = a := rfl

/-- Nicht-Leerheit: Verlassenschaft 100 000 Euro, Schulden und Auslagen 40 000 Euro, ein Vermächtnis von 80 000 Euro (Rest 60 000, Summe 80 000): Anteil 60 000, Abzug 20 000 (in Cent). Das Vermächtnis wurde schon empfangen: Wert beim Empfang 70 000 Euro, Nutzungen 5 000 Euro: Grundlage 75 000 Euro; Abzug bei Rest 60 000 und Summe 75 000: 15 000 Euro. Er kann zahlen oder zurückstellen. -/
theorem beispiel_693_694 :
    kuerzungsanteil 6000000 8000000 8000000 = 6000000 ∧ abzugsbetrag 6000000 8000000 8000000 = 2000000 ∧
    abzugsgrundlage ⟨0, some (7000000, 500000)⟩ = 7500000 ∧ abzugsbetrag 6000000 7500000 7500000 = 1500000 ∧
    zahlungAnVerlassenschaft .zahlen 1500000 = 1500000 ∧ zahlungAnVerlassenschaft .sacheZurueckstellen 1500000 = 0 ∧
    verteilungMitEmpfang 10000000 4000000 1000000 [⟨0, some (7000000, 500000)⟩, ⟨2000000, none⟩] = (1000000, [3947368, 1052631]) := by
  decide

end AustrianLawLean.ABGB.VermaechtnisFreiwerdenKuerzung
