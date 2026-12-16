import AustrianLawLean.Grundlagen.Wertung

/-!
# Einschränkung des letzten Willens: Befugnis und Bedingung (§§ 695 bis 699 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 695 (`NOR40172924`), § 696 (`NOR40172925`), § 697 (`NOR40172926`), § 698 (`NOR40172927`), § 699 (`NOR40172928`). Die Bedingung im Vertragsrecht steht in `ABGB.Bedingung` (§§ 898 bis 901) und `ABGB.Verweisnormen` (§ 897); die Befristung und die Auflage (§§ 705 bis 712) sowie die Wirkung der Bedingung auf die Nachberufenen (§§ 701 bis 703) stehen in `EinschraenkungBefristung`, `EinschraenkungAuflage` und `EinschraenkungBedingungErfuellung` desselben Pakets (nur im Text erwähnt, kein `import`); das Ändern und Aufheben des letzten Willens (§§ 713, 714) steht in `ABGB.TestamentWiderruf`.

Zitate:
* **§ 695 ABGB** (Überschriften: Zwölftes Hauptstück, Von der Einschränkung und Aufhebung des letzten Willens, I. Allgemeines): „Der letztwillig Verfügende kann die Rechte der Erben oder Vermächtnisnehmer einschränken, etwa durch eine Bedingung, eine Befristung oder eine Auflage, sowie seine Beweggründe und den Zweck seiner Anordnung schildern. Er kann seine letztwillige Verfügung auch ändern oder ganz aufheben.“
* **§ 696 ABGB** (Überschriften: II. Arten der Einschränkung, 1. Bedingung): „Eine Bedingung ist ein ungewisses Ereignis, von dem ein Recht abhängig gemacht wird. Die Bedingung ist bejahend oder verneinend, je nachdem, ob sie sich auf den Eintritt oder Nichteintritt des Ereignisses bezieht. Sie ist aufschiebend, wenn das zugedachte Recht erst nach ihrer Erfüllung wirksam wird, und auflösend, wenn das zugedachte Recht bei ihrem Eintritt verloren geht.“
* **§ 697 ABGB** („a) Unverständliche und gesetz- oder sittenwidrige Bedingungen“): „Unverständliche, unbestimmte sowie gesetz- oder sittenwidrige Bedingungen gelten als nicht beigesetzt.“
* **§ 698 ABGB** („b) Unmögliche Bedingungen“): „Die Anordnung, durch die einer Person unter einer aufschiebenden unmöglichen Bedingung ein Recht zukommen soll, ist ungültig, selbst wenn die Erfüllung der Bedingung erst in der Folge unmöglich und die Unmöglichkeit dem Verstorbenen bekannt geworden war. Eine auflösende unmögliche Bedingung ist als nicht beigesetzt anzusehen.“
* **§ 699 ABGB** („c) Mögliche und erlaubte Bedingungen“): „Sind die Bedingungen möglich und erlaubt, so kann das davon abhängende Recht nur durch ihre genaue Erfüllung erworben werden, mögen sie vom Zufall oder vom Willen des bedachten Erben, Vermächtnisnehmers oder eines Dritten abhängen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 695 (3 Treffer, alle gelesen), § 696 (38 Treffer, die ersten zehn gelesen, **die übrigen 28 nicht gelesen**), § 697 (3 Treffer, alle gelesen), § 698 (11 Treffer, die ersten zehn gelesen, **ein Treffer nicht gelesen**), § 699 (13 Treffer, die ersten zehn gelesen, **drei Treffer nicht gelesen**). Nicht abgefragt: VwGH und VfGH. Einzelne Rechtssätze stammen aus den Jahren 1914 bis 1978; sie nennen die Fassung vor dem Erbrechts-Änderungsgesetz 2015 nicht ausdrücklich; ob sie unverändert fortgelten, sagen sie nicht. Rechtssätze im Wortlaut:
* **§ 695, OGH RS0012378** (`ECLI:AT:OGH0002:1985:RS0012378`, 6 Ob 699/85 u. a.; zuletzt 18. 12. 2009): »Der Erblasser hat die Möglichkeit, eine Erbseinsetzung bedingt vorzunehmen. Dazu gehört nicht nur die Möglichkeit, dass er bestimmen kann, von welchen ( Allenfalls ) nach seinem Tode eintretenden Ereignissen es abhängen soll, ob eine von ihm namentlich bezeichnete oder im Zeitpunkt seines Todes bereits bestimmbare Person Erbe sein soll, sondern auch die Möglichkeit, dass er nach seinem Tode liegende Bedingungen nennt, von deren Erfüllung es abhängen soll, welche Person aus einem bestimmten Personenkreis Erbe sein soll.« **RS0012650** (`ECLI:AT:OGH0002:1978:RS0012650`, 1 Ob 503/78 u. a.; zuletzt 18. 12. 2025): Auflage als einer letztwilligen Verfügung oder einem unentgeltlichen Geschäft beigefügte Nebenbestimmung, durch die ein Zuwendungsempfänger zu einem bestimmten Verhalten verpflichtet wird; siehe `EinschraenkungAuflage`. **RS0008976** (`ECLI:AT:OGH0002:1977:RS0008976`, 5 Ob 618/77; 28. 6. 1977): Auflagen bei unentgeltlichen Geschäften unter Lebenden; nicht modelliert.
* **§ 696, OGH RS0012681** (`ECLI:AT:OGH0002:1977:RS0012681`, 7 Ob 536/77 u. a.; zuletzt 16. 2. 2022): »Ist ein Geschäft unter aufschiebender Bedingung abgeschlossen, so beginnen die Rechtswirkungen erst dann, wenn das ungewisse Ereignis eintritt. Bei Ausfall der Bedingung treten die Wirkungen überhaupt nicht ein.« **RS0012689** (`ECLI:AT:OGH0002:1961:RS0012689`, 5 Ob 339/61 u. a.; zuletzt 30. 10. 2025): Aufschiebend bedingte oder durch Anfangstermin begrenzte dingliche Rechte entstehen erst mit dem Eintritt der Bedingung oder des Termins; bis dahin bestehe bloß eine Anwartschaft. **RS0015330** (`ECLI:AT:OGH0002:1961:RS0015330`, 5 Ob 57/61 u. a.; zuletzt 27. 6. 2019, zu §§ 696 und 698): »Niemand kann sich auf den Eintritt einer Bedingung berufen, die er selbst wider Treu und Glauben herbeigeführt hat.« **RS0012601** (`ECLI:AT:OGH0002:1965:RS0012601`, 8 Ob 251/65 u. a.; zuletzt 23. 4. 2014): Die letztwillige Erklärung sei so auszulegen, wie sie der Erblasser verstanden hätte, wenn er die Sachlage im Zeitpunkt des Erbfalles vorausgesehen hätte; keine Suspensivbedingung bei der bloßen Bezeichnung der Gelegenheit zur Errichtung der Anordnung. Weitere gelesene Rechtssätze (RS0012692, RS0012713, RS0105777, RS0028418, RS0108394, RS0029152) betreffen Verträge, Kündigungen oder Garantien, nicht den letzten Willen; nicht modelliert.
* **§ 697, OGH RS0012728** (`ECLI:AT:OGH0002:1914:RS0012728`, Rv 434/14 u. a.; zuletzt 28. 10. 2025, zu §§ 697, 699, 897 und 898): »Wird der Eintritt einer Bedingung von der Partei, zu deren Nachteil er gereichen würde, wider Treu und Glauben verhindert, so gilt die Bedingung als eingetreten.« **RS0012714** (`ECLI:AT:OGH0002:1965:RS0012714`, 7 Ob 347/64 u. a.; zuletzt 10. 7. 2002): »Daß eine Person, welcher der Eintritt einer Bedingung zum Nachteil gereicht, diesen bloß fahrlässig vereitelt hat, kann nicht dazu führen, die Rechtslage so zu beurteilen, als ob die Bedingung eingetreten wäre.« **RS0015335** (`ECLI:AT:OGH0002:1962:RS0015335`, 7 Ob 306/62; 28. 11. 1962): »Die Bedingung gilt als erfüllt, wenn zwar nicht geradezu der wörtlich zur Bedingung gemachte Fall, wohl aber dessen wirtschaftlicher Effekt eingetreten ist.« Das Modul `ABGB.Bedingung` führt dieselben Sätze zu § 898.
* **§ 698, OGH RS0012666** (`ECLI:AT:OGH0002:1973:RS0012666`, 6 Ob 66/73; 22. 3. 1973): »Eine aufschiebende unmögliche Bedingung ist nicht zu streichen, sondern macht die letztwillige Anordnung ungültig; enthält die letztwillige Anordnung mehrere nicht miteinander untrennbar verbundene Teile, hat nur die unter einer unmöglichen Bedingung getroffene Anordnung zu entfallen.« **RS0012718** (`ECLI:AT:OGH0002:1973:RS0012718`, 6 Ob 66/73 u. a.; zuletzt 21. 9. 1976): »Nur absurde letztwillige Verfügungen sind unmöglich und daher ungültig; eine Erbeinsetzung unter der Bedingung einer ganz oder zum Teil von der Willkür eines Dritten abhängigen Handlung ist gültig.« **RS0012711** (`ECLI:AT:OGH0002:1974:RS0012711`, 4 Ob 534/74; 14. 5. 1974): »Letztwillige Verfügungen, die auf den Willen eines Dritten abgestellte Bedingungen für Ansprüche auf Grund der Verfügung enthalten, sind ungültig.« **RS0012716** (`ECLI:AT:OGH0002:1974:RS0012716`, 4 Ob 534/74; 14. 5. 1974): »Eine Bestimmung, wonach der Erbe oder Legatar, wenn er ohne Zustimmung eines Dritten eine Lebensgemeinschaft eingeht, die Ansprüche aus der letztwilligen Verfügung verliert, ist ungültig.« **RS0015337** (`ECLI:AT:OGH0002:1968:RS0015337`, 5 Ob 215/67; 25. 10. 1968): »Die Erbeinsetzung unter der aufschiebenden Bedingung des gleichzeitigen Ablebens von Eheleuten ist zulässig. Darin ist keine bewußt unmögliche Bedingung gelegen.« **RS0006015** (`ECLI:AT:OGH0002:1973:RS0006015`, 7 Ob 120/73 u. a.; zuletzt 21. 1. 2004): Die Frage, ob eine angeordnete Substitution (etwa wegen Beisetzung einer unerlaubten, unsittlichen oder unmöglichen Bedingung) ungültig ist, könne im Zweifel nur im Rechtsweg geklärt werden. Weitere gelesene Rechtssätze (RS0027886, RS0015342, RS0015338) betreffen Verträge; nicht modelliert.
* **§ 699, OGH RS0012724** (`ECLI:AT:OGH0002:1978:RS0012724`, 1 Ob 681/77 u. a.; zuletzt 24. 5. 1996): »§ 699 ABGB enthält keine Auslegungsregel für Bedingungen letztwilliger Verfügungen, sondern will nur klarstellen, daß die Erfüllung von Bedingungen idR nur genau dem Willen des Erblassers entsprechend, nicht aber in äquivalenter Weise möglich ist.« **RS0012720** (`ECLI:AT:OGH0002:1962:RS0012720`, 6 Ob 474/61 u. a.; zuletzt 24. 10. 2012): »Wenn derjenige, zu dessen Vorteil die Bedingung wirkt, deren Eintritt wider Treu und Glauben herbeiführt, gilt die Bedingung als nicht eingetreten.« **RS0012725** (`ECLI:AT:OGH0002:1978:RS0012725`, 1 Ob 681/77; 8. 3. 1978): Setzung einer Bedingung, weil der Erblasser sie für erfüllbar ansehe, mit der Absicht, dass sie der Begünstigte »nach besten Kräften und soweit erfüllt werden solle, als dies der Sachlage nach möglich ist.« **RS0012726** (`ECLI:AT:OGH0002:1973:RS0012726`, 6 Ob 23/73 u. a.; zuletzt 11. 7. 1985): »Was die Parteien als gewiß ansehen, kann nicht Bedingung, auch nicht stillschweigende Bedingung sein, es ist vielmehr die Voraussetzung ihres Geschäftes.« **RS0012722** (`ECLI:AT:OGH0002:1973:RS0012722`, 6 Ob 148/73; 6. 9. 1973): »Bei einer Mehrheit von Bedingungen ist das Klagebegehren schon dann abzuweisen, wenn auch nur eine einzige von ihnen nicht erfüllt ist.« **RS0012603** (`ECLI:AT:OGH0002:1970:RS0012603`, 8 Ob 124/70; 2. 6. 1970): Die beigesetzte Bedingung der erfolgten Eheschließung mit dem Bedachten könne nach dem festgestellten Willen des Erblassers unter Umständen auch durch eine bloß kirchliche Trauung erfüllt werden. Weitere gelesene Rechtssätze (RS0038195, RS0001475) betreffen Ausbildungsverträge und Exekution; nicht modelliert.

## Spannungen

### § 699: Eine Bedingung gilt nach der Rechtsprechung als eingetreten, wenn der Benachteiligte sie wider Treu und Glauben vereitelt, obwohl der Wortlaut nur die genaue Erfüllung zulässt
**Art:** Ergänzung

**Wortlaut:** § 699 „Sind die Bedingungen möglich und erlaubt, so kann das davon abhängende Recht nur durch ihre genaue Erfüllung erworben werden“ (`NOR40172928`)

**Rechtsprechung:** OGH RS0012728 (zuletzt 28. 10. 2025, zu § 697, § 699, § 897, § 898): »Wird der Eintritt einer Bedingung von der Partei, zu deren Nachteil er gereichen würde, wider Treu und Glauben verhindert, so gilt die Bedingung als eingetreten.« OGH RS0012720 (zuletzt 24. 10. 2012, zu § 699): »Wenn derjenige, zu dessen Vorteil die Bedingung wirkt, deren Eintritt wider Treu und Glauben herbeiführt, gilt die Bedingung als nicht eingetreten.« Ob die Entscheidungen hinter RS0012728 letztwillige Verfügungen oder Verträge betreffen, ist den Rechtssätzen nicht zu entnehmen; sie sind im RIS (unter anderem) zu § 699 geführt.

**Modell:** `erwerbAusgeschlossen699` hat zwei Lesarten (`Lesart699`): `wortlaut` (nur die genaue Erfüllung zählt) und `rechtsprechung` (Vereitelung und Herbeiführung wider Treu und Glauben gelten als Eintritt beziehungsweise Nichteintritt). Ohne Treuwidrigkeit stimmen sie überein (`ohne_treuwidrigkeit_gleich`); mit ihr gehen sie auseinander (`vereitelung_weicht_ab`, `herbeifuehrung_weicht_ab`). Wer in welcher Lage Benachteiligter oder Begünstigter ist und ob das Verhalten gegen Treu und Glauben verstößt, ist eine Eingabe als Wertung. Bloße Fahrlässigkeit genügt nach RS0012714 für die Vereitelung nicht; diese Grenze führt das Modell nicht.

### § 698 und § 699: Bedingungen, die vom Willen eines Dritten abhängen, sind nach einem Rechtssatz ungültig, nach einem anderen gültig
**Art:** Gerichte

**Wortlaut:** § 699 „mögen sie vom Zufall oder vom Willen des bedachten Erben, Vermächtnisnehmers oder eines Dritten abhängen“ (`NOR40172928`)

**Rechtsprechung:** OGH RS0012711 (4 Ob 534/74; 14. 5. 1974): »Letztwillige Verfügungen, die auf den Willen eines Dritten abgestellte Bedingungen für Ansprüche auf Grund der Verfügung enthalten, sind ungültig.« OGH RS0012718 (6 Ob 66/73 u. a., zuletzt 21. 9. 1976): »eine Erbeinsetzung unter der Bedingung einer ganz oder zum Teil von der Willkür eines Dritten abhängigen Handlung ist gültig.« OGH RS0012716 (4 Ob 534/74; 14. 5. 1974): »Eine Bestimmung, wonach der Erbe oder Legatar, wenn er ohne Zustimmung eines Dritten eine Lebensgemeinschaft eingeht, die Ansprüche aus der letztwilligen Verfügung verliert, ist ungültig.« Die Rechtssätze sind im RIS zu § 698 geführt; ob die späteren Entscheidungen den einen oder anderen Satz verlassen haben, ist aus den Rechtssätzen nicht ersichtlich. Ob beide Sätze denselben Fall betreffen, sagen sie nicht: RS0012711 und RS0012716 (dieselbe Entscheidung) sprechen von einer auf den Willen eines Dritten *abgestellten* Bedingung beziehungsweise von der Zustimmung eines Dritten, RS0012718 von einer Handlung, die ganz oder zum Teil von der Willkür eines Dritten *abhängt*. Auch der Wortlaut des § 699 steht RS0012711 gegenüber: § 699 nennt Bedingungen, die vom Willen eines Dritten abhängen, ausdrücklich bei den möglichen und erlaubten Bedingungen.

**Modell:** `ungueltigWegenDrittwille` hat zwei Lesarten (`LesartDrittwille`): `ungueltig` (RS0012711) und `gueltig` (RS0012718). Sie gehen genau dann auseinander, wenn die Bedingung auf den Willen eines Dritten abgestellt ist (`lesarten_drittwille_weichen_ab_gdw`). Der Wortlaut des § 699 (zweite Satzhälfte) sagt, dass auch eine vom Willen eines Dritten abhängende Bedingung genau zu erfüllen ist; das Modell führt ihn nicht als dritte Lesart, weil er die Gültigkeit nicht ausdrücklich ausspricht. Das Modell bildet beide Rechtssätze auf dieselbe Wertung (aufDrittwilleAbgestellt (Eingabe)) ab; das ist eine Annahme, die die Rechtssätze nicht tragen. Die Funktion ist an `erwerbAusgeschlossen699` nicht angeschlossen: Sie betrifft die Ungültigkeit der ganzen Verfügung (RS0012711, RS0012716) beziehungsweise ihre Gültigkeit (RS0012718), `erwerbAusgeschlossen699` den Erwerb des abhängenden Rechts.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 695 Satz 1 „etwa durch eine Bedingung, eine Befristung oder eine Auflage“: Die Aufzählung ist beispielhaft („etwa“); das Modell sagt für andere Einschränkungen nichts (keine Aussage, none). Welche Rechte außer denen der Erben und Vermächtnisnehmer einschränkbar sind, sagt § 695 nicht.
* § 695 Satz 1 „Beweggründe und den Zweck seiner Anordnung schildern“: Dass die Schilderung keine Einschränkung ist, sagt der Wortlaut nicht ausdrücklich; die Wirkung des Beweggrundes regeln § 901 (siehe `ABGB.Bedingung`) und weitere Paragraphen außerhalb dieses Moduls. Nicht modelliert.
* § 696 „ungewisses Ereignis“: Wer die Ungewissheit beurteilt (der Erblasser, die Beteiligten, objektiv), sagt der Wortlaut nicht; RS0012726 zu § 699 stellt auf die Parteien ab. Das Modell nimmt die Ungewissheit als Wertung (Eingabe).
* § 696 „erst nach ihrer Erfüllung wirksam wird“ und „bei ihrem Eintritt verloren geht“: Das Modell liest beides als notwendige Bedingung des Wirksamwerdens beziehungsweise des Verlustes: Ist die aufschiebende Bedingung nicht erfüllt, ist das Recht nicht wirksam (some false); ist sie erfüllt, trifft § 696 keine Aussage (none), weil andere Voraussetzungen fehlen können (etwa Erbfähigkeit nach `EinschraenkungBedingungErfuellung`). Entsprechend bei der auflösenden Bedingung: Eintritt ist Verlust (some false), sonst keine Aussage (none), da das Recht aus anderen Gründen verloren gehen kann.
* § 696 sagt nicht, wann bei der verneinenden Bedingung der Nichteintritt feststeht; das Modell nimmt dafür den Stand „endgültig ausgeblieben“ als Eingabe.
* § 697 „unbestimmte“: Der Wortlaut sagt nicht, wo die Grenze zu „unverständlich“ liegt; das Modell führt alle vier Mängel als getrennte Wertungen und verbindet sie mit „oder“; dass kein Mangel vorliegt, ist nicht dasselbe wie „nicht nicht beigesetzt“ (keine Aussage, none).
* § 697 „gelten als nicht beigesetzt“: Die Bedingung wird gestrichen, die Verfügung bleibt; das Modell sagt dafür nur, dass § 696 für diese Bedingung keine Aussage über die Wirksamkeit trifft (`nicht_beigesetzt_ohne_wirkung`). Dass die Verfügung als unbedingte wirksam ist, wäre eine weitere Aussage (sie hängt von der Auslegung ab, RS0012601) und steht nicht im Modell.
* § 698 Satz 1 „selbst wenn die Erfüllung der Bedingung erst in der Folge unmöglich und die Unmöglichkeit dem Verstorbenen bekannt geworden war“: Das Modell nimmt den Zeitpunkt der Unmöglichkeit und die Kenntnis des Erblassers nicht als Eingabe; die Funktion `ungueltigNach698` hängt davon nicht ab (Modellentscheidung nach dem Wortlaut „selbst wenn“, kein bewiesener Satz). Wer „Verstorbener“ ist und wann ihm die Unmöglichkeit bekannt wurde, sagt der Wortlaut nicht.
* § 698 „unmöglich“: Wann eine Bedingung unmöglich ist, sagt der Wortlaut nicht; RS0012718 nennt »nur absurde« Verfügungen unmöglich. Das Modell nimmt die Unmöglichkeit als Wertung (Eingabe).
* § 698 Satz 2 „als nicht beigesetzt anzusehen“: wie bei § 697.
* § 699 „genaue Erfüllung“: RS0012724 sagt, § 699 sei keine Auslegungsregel; die Erfüllung sei idR nur genau nach dem Willen des Erblassers, nicht in äquivalenter Weise möglich. RS0012603 und RS0015335 lassen unter Umständen die kirchliche Trauung beziehungsweise den wirtschaftlichen Effekt genügen; die Rechtssätze benennen die Voraussetzungen nicht allgemein, das Modell führt „genau erfüllt“ als Wertung (Eingabe) und modelliert die Ausnahmen nicht.
* § 699 „nur durch ihre genaue Erfüllung erworben werden“: eine notwendige Bedingung des Erwerbs. Das Modell sagt daher nur: ohne genaue Erfüllung nicht erworben (some ja für „ausgeschlossen“), mit genauer Erfüllung keine Aussage (none).

## Befunde

* **Befugnis (`einschraenkung_ist_befugnis`, `andere_einschraenkung_keine_aussage`):** Bedingung, Befristung und Auflage sind Einschränkungen, die der Erblasser anordnen kann; für andere trifft § 695 keine Aussage (die Aufzählung ist beispielhaft).
* **Bedingung (`bejahend_verneinend_gegenlaeufig`, `aufschiebend_nicht_erfuellt_unwirksam`, `aufschiebend_erfuellt_keine_aussage`, `aufloesend_eintritt_ist_verlust`, `aufloesend_sonst_keine_aussage`, `gewisses_ereignis_keine_bedingung`, `ungewisses_abhaengiges_ereignis_ist_bedingung`, `beispiel_696`):** Eine Bedingung ist ein ungewisses Ereignis, von dem ein Recht abhängig gemacht wird; bejahend und verneinend sind gegenläufig; aufschiebend heißt: vor Erfüllung kein wirksames Recht; auflösend heißt: bei Eintritt verloren.
* **Unverständliche und gesetz- oder sittenwidrige Bedingungen (`jeder_mangel_genuegt`, `kein_mangel_keine_aussage`, `nur_zweifel_offen`, `nicht_beigesetzt_ohne_wirkung`, `ohne_mangel_wie_696`, `offener_mangel_keine_aussage`, `beispiel_697`):** Jeder der vier Mängel lässt die Bedingung als nicht beigesetzt gelten; ohne Mangel trifft § 697 keine Aussage; bei offenem Mangel bleibt auch die Wirksamkeit offen (keine Aussage).
* **Unmögliche Bedingungen (`aufschiebend_unmoeglich_ungueltig`, `aufloesend_unmoeglich_nicht_beigesetzt`, `moeglich_keine_aussage_698`, `beispiel_698`):** Unter aufschiebender unmöglicher Bedingung ist die Anordnung ungültig (ohne Rücksicht darauf, wann die Unmöglichkeit eintrat und ob der Erblasser sie kannte, siehe die Wortlautfragen); bei der auflösenden gilt die Bedingung als nicht beigesetzt.
* **Mögliche und erlaubte Bedingungen (`ohne_erfuellung_ausgeschlossen`, `genaue_erfuellung_keine_aussage`, `nicht_moeglich_keine_aussage_699`, `moeglich_und_erlaubt_zusammenhang`, `ohne_treuwidrigkeit_gleich`, `vereitelung_weicht_ab`, `herbeifuehrung_weicht_ab`, `lesarten_699_weichen_nur_bei_treuwidrigkeit_ab`, `lesarten_drittwille_weichen_ab_gdw`, `beispiel_699`):** Nur die genaue Erfüllung führt zum Erwerb; die Rechtsprechung lässt die treuwidrige Vereitelung als Eintritt und die treuwidrige Herbeiführung als Nichteintritt gelten (Spannung); zur Drittwille-Bedingung gehen zwei Rechtssätze auseinander (Spannung).

**Annahmen:** Rechtliche Merkmale (ungewiss, unverständlich, unbestimmt, gesetz- oder sittenwidrig, unmöglich, möglich und erlaubt, genau erfüllt, treuwidrig, Drittwille) sind Wertungen (`Wertung`, mit `offen`) und Eingaben ohne Voreinstellung. Ergebnisse der Form `Option Wertung` oder `Option Bool` sagen mit `none`, dass die Norm nichts sagt. Der Stand des Ereignisses ist eine Tatsache: eingetreten, ausstehend oder endgültig ausgeblieben.

## Nicht modelliert

* § 695: die Befugnis, die letztwillige Verfügung zu ändern oder aufzuheben (Satz 2; siehe `ABGB.TestamentWiderruf`), die Schilderung der Beweggründe, die bedingte Erbeinsetzung und die Bedingungen nach dem Tod des Erblassers (RS0012378), die Auflage (RS0012650, siehe `EinschraenkungAuflage`).
* § 696: die Vorwirkungen des bedingten Geschäftes (RS0012692), die Anwartschaft (RS0012689), die Auslegung (RS0012601), alle vertragsrechtlichen Rechtssätze.
* § 697: was „unverständlich“, „unbestimmt“, „gesetzwidrig“ oder „sittenwidrig“ ist; die Rechtsfolge außerhalb der Wirksamkeit der Bedingung (Verfügung bleibt als unbedingte, siehe die Wortlautfragen); die Bedeutung der Abgrenzung für andere Normen (etwa § 700, nicht Teil dieses Moduls).
* § 698: wann eine Bedingung unmöglich ist (RS0012718), die Trennung mehrerer Anordnungen (RS0012666), die Klärung nur im Rechtsweg (RS0006015).
* § 699: die Frage, wann die Erfüllung „genau“ ist (RS0012724, RS0012603, RS0015335), die Mehrheit von Bedingungen (RS0012722), die Auslegung als „nach besten Kräften“ (RS0012725), die Abgrenzung zur Voraussetzung (RS0012726), die Beweislast.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 695 bis 699 ABGB, OGH RS0012728, RS0012714, RS0012711, RS0012718, RS0012720 | `ohne_erfuellung_ausgeschlossen`, `jeder_mangel_genuegt`, `vereitelung_weicht_ab`, `lesarten_drittwille_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.EinschraenkungBedingungArten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Übernahme einer Wertung als Ergebnis einer Norm: ja und offen werden gemeldet; nein bedeutet, dass die Norm für den Fall nichts sagt (none). -/
def uebernehmen : Wertung → Option Wertung
  | .ja => some ja
  | .offen => some offen
  | .nein => none

/-! ## § 695: Befugnis zur Einschränkung -/

/-- Eine Einschränkung der Rechte der Erben oder Vermächtnisnehmer. -/
inductive Einschraenkung where
  /-- Bedingung (§§ 696 bis 703). -/
  | bedingung
  /-- Befristung (§§ 705 bis 708). -/
  | befristung
  /-- Auflage (§§ 709 bis 712). -/
  | auflage
  /-- Jede andere Einschränkung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 695 Satz 1 ABGB: Kann der Erblasser die Rechte der Erben oder Vermächtnisnehmer auf diese Weise einschränken? Bei Bedingung, Befristung und Auflage ja (some true, „etwa“); bei jeder anderen Einschränkung trifft § 695 keine Aussage (none). -/
def kannEinschraenken : Einschraenkung → Option Bool
  | .andere => none
  | _ => some true

/-- **Befund (§ 695 Satz 1):** Bedingung, Befristung und Auflage kann der Erblasser anordnen. -/
theorem einschraenkung_ist_befugnis :
    kannEinschraenken .bedingung = some true ∧ kannEinschraenken .befristung = some true ∧
    kannEinschraenken .auflage = some true := ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 695 Satz 1):** Für andere Einschränkungen sagt § 695 nichts (die Aufzählung ist beispielhaft). -/
theorem andere_einschraenkung_keine_aussage : kannEinschraenken .andere = none := rfl

/-! ## § 696: Begriff und Arten der Bedingung -/

/-- Die Wirkung der Bedingung (§ 696 Satz 3). -/
inductive Wirkung where
  /-- Das Recht wird erst nach Erfüllung wirksam. -/
  | aufschiebend
  /-- Das Recht geht bei Eintritt verloren. -/
  | aufloesend
  deriving DecidableEq, Repr

/-- Der Bezug der Bedingung (§ 696 Satz 2). -/
inductive Bezug where
  /-- Bezieht sich auf den Eintritt des Ereignisses. -/
  | bejahend
  /-- Bezieht sich auf den Nichteintritt des Ereignisses. -/
  | verneinend
  deriving DecidableEq, Repr

/-- Der Stand des Ereignisses (Tatsache). -/
inductive Ereignisstand where
  /-- Das Ereignis ist eingetreten. -/
  | eingetreten
  /-- Das Ereignis steht noch aus und kann noch eintreten. -/
  | ausstehend
  /-- Das Ereignis ist endgültig ausgeblieben (kann nicht mehr eintreten). -/
  | endgueltigAusgeblieben
  deriving DecidableEq, Repr

/-- Der Stand der Bedingung. -/
inductive Zustand where
  /-- Die Bedingung ist erfüllt. -/
  | erfuellt
  /-- Noch offen (Schwebezustand). -/
  | schwebend
  /-- Die Bedingung kann nicht mehr erfüllt werden. -/
  | ausgefallen
  deriving DecidableEq, Repr

/-- § 696 Satz 2 ABGB: Der Stand der Bedingung aus dem Stand des Ereignisses. Die bejahende Bedingung ist erfüllt, wenn das Ereignis eingetreten ist; die verneinende, wenn es endgültig ausgeblieben ist. -/
def zustand (b : Bezug) (e : Ereignisstand) : Zustand :=
  match b, e with
  | .bejahend, .eingetreten => .erfuellt
  | .bejahend, .ausstehend => .schwebend
  | .bejahend, .endgueltigAusgeblieben => .ausgefallen
  | .verneinend, .eingetreten => .ausgefallen
  | .verneinend, .ausstehend => .schwebend
  | .verneinend, .endgueltigAusgeblieben => .erfuellt

/-- § 696 Satz 1 ABGB: Ist es eine Bedingung? Ein ungewisses Ereignis, von dem ein Recht abhängig gemacht wird; beides muss vorliegen (Kleene-Und). -/
def istBedingung (ungewiss rechtAbhaengigGemacht : Wertung) : Wertung := und ungewiss rechtAbhaengigGemacht

/-- § 696 Satz 3 ABGB: Ist das zugedachte Recht wirksam? Aufschiebend: vor der Erfüllung nicht (some false); ist sie erfüllt, trifft § 696 keine Aussage (none). Auflösend: bei Eintritt der Bedingung ist das Recht verloren (some false); sonst keine Aussage (none). -/
def rechtWirksam (w : Wirkung) (z : Zustand) : Option Bool :=
  match w, z with
  | .aufschiebend, .erfuellt => none
  | .aufschiebend, _ => some false
  | .aufloesend, .erfuellt => some false
  | .aufloesend, _ => none

/-- **Befund (§ 696 Satz 2):** Bejahende und verneinende Bedingung sind gegenläufig; nur im Schwebezustand (Ereignis steht aus) stimmen sie überein. -/
theorem bejahend_verneinend_gegenlaeufig (e : Ereignisstand) :
    zustand .bejahend e = zustand .verneinend e ↔ e = .ausstehend := by
  cases e <;> simp [zustand]

/-- **Befund (§ 696 Satz 3):** Eine nicht erfüllte aufschiebende Bedingung (schwebend oder ausgefallen) lässt das Recht nicht wirksam werden. -/
theorem aufschiebend_nicht_erfuellt_unwirksam (z : Zustand) (h : z ≠ .erfuellt) :
    rechtWirksam .aufschiebend z = some false := by
  cases z <;> simp_all [rechtWirksam]

/-- **Befund (§ 696 Satz 3):** Ist die aufschiebende Bedingung erfüllt, sagt § 696 nichts zur Wirksamkeit: die Erfüllung ist nur notwendig. -/
theorem aufschiebend_erfuellt_keine_aussage : rechtWirksam .aufschiebend .erfuellt = none := rfl

/-- **Befund (§ 696 Satz 3):** Der Eintritt der auflösenden Bedingung lässt das Recht verloren gehen. -/
theorem aufloesend_eintritt_ist_verlust : rechtWirksam .aufloesend .erfuellt = some false := rfl

/-- **Befund (§ 696 Satz 3):** Solange die auflösende Bedingung nicht eingetreten ist, sagt § 696 nichts zur Wirksamkeit. -/
theorem aufloesend_sonst_keine_aussage (z : Zustand) (h : z ≠ .erfuellt) : rechtWirksam .aufloesend z = none := by
  cases z <;> simp_all [rechtWirksam]

/-- **Befund (§ 696 Satz 1):** Ein gewisses Ereignis ist keine Bedingung. -/
theorem gewisses_ereignis_keine_bedingung (a : Wertung) : istBedingung nein a = nein := by
  cases a <;> rfl

/-- **Befund (§ 696 Satz 1):** Ein ungewisses Ereignis, von dem ein Recht abhängig gemacht wird, ist eine Bedingung. -/
theorem ungewisses_abhaengiges_ereignis_ist_bedingung : istBedingung ja ja = ja := rfl

/-- Nicht-Leerheit: Das Ereignis „Heirat“ bleibt aus (bejahend ausgefallen, verneinend erfüllt); aufschiebend: bejahend ausgefallen heißt unwirksam; verneinend und noch ausstehend: unwirksam, solange schwebend; auflösend und erfüllt: verloren. Ein sicheres Ereignis ist keine Bedingung. -/
theorem beispiel_696 :
    zustand .bejahend .endgueltigAusgeblieben = .ausgefallen ∧ zustand .verneinend .endgueltigAusgeblieben = .erfuellt ∧
    rechtWirksam .aufschiebend (zustand .bejahend .endgueltigAusgeblieben) = some false ∧
    rechtWirksam .aufschiebend (zustand .verneinend .ausstehend) = some false ∧
    rechtWirksam .aufschiebend (zustand .verneinend .endgueltigAusgeblieben) = none ∧
    rechtWirksam .aufloesend (zustand .bejahend .eingetreten) = some false ∧
    rechtWirksam .aufloesend (zustand .bejahend .ausstehend) = none ∧
    istBedingung nein ja = nein ∧ istBedingung offen ja = offen := by
  decide

/-! ## § 697: Unverständliche und gesetz- oder sittenwidrige Bedingungen -/

/-- Die Mängel einer Bedingung nach § 697. -/
structure Maengel697 where
  /-- Die Bedingung ist unverständlich. -/
  unverstaendlich : Wertung
  /-- Die Bedingung ist unbestimmt. -/
  unbestimmt : Wertung
  /-- Die Bedingung ist gesetzwidrig. -/
  gesetzwidrig : Wertung
  /-- Die Bedingung ist sittenwidrig. -/
  sittenwidrig : Wertung
  deriving DecidableEq, Repr

/-- § 697 ABGB: Gilt die Bedingung als nicht beigesetzt? Ja, wenn einer der vier Mängel vorliegt; offen, wenn keiner sicher, aber einer offen ist; liegt keiner vor, trifft § 697 keine Aussage (none). -/
def nichtBeigesetzt697 (m : Maengel697) : Option Wertung :=
  uebernehmen (oder (oder m.unverstaendlich m.unbestimmt) (oder m.gesetzwidrig m.sittenwidrig))

/-- § 697 mit § 696: Ist das Recht wirksam? Gilt die Bedingung als nicht beigesetzt (some ja), bestimmt sie die Wirksamkeit nicht (none). Ist offen, ob sie als nicht beigesetzt gilt (some offen), ist auch das Ergebnis offen: das Modell entscheidet nichts (none). Nur wenn § 697 keinen Mangel feststellt (none), gilt § 696. -/
def wirksamMitPruefung (w : Wirkung) (z : Zustand) (nichtBeigesetzt : Option Wertung) : Option Bool :=
  match nichtBeigesetzt with
  | none => rechtWirksam w z
  | some _ => none

/-- **Befund (§ 697):** Jeder der vier Mängel genügt für sich, wie die anderen auch sind. -/
theorem jeder_mangel_genuegt (a b c : Wertung) :
    nichtBeigesetzt697 ⟨ja, a, b, c⟩ = some ja ∧ nichtBeigesetzt697 ⟨a, ja, b, c⟩ = some ja ∧
    nichtBeigesetzt697 ⟨a, b, ja, c⟩ = some ja ∧ nichtBeigesetzt697 ⟨a, b, c, ja⟩ = some ja := by
  cases a <;> cases b <;> cases c <;> decide

/-- **Befund (§ 697):** Liegt kein Mangel vor, trifft § 697 keine Aussage. -/
theorem kein_mangel_keine_aussage : nichtBeigesetzt697 ⟨nein, nein, nein, nein⟩ = none := rfl

/-- **Befund (§ 697):** Ist bei keinem Mangel sicher, dass er vorliegt, aber einer offen, ist das Ergebnis offen. -/
theorem nur_zweifel_offen : nichtBeigesetzt697 ⟨nein, offen, nein, nein⟩ = some offen := rfl

/-- **Befund (§ 697 mit § 696):** Die als nicht beigesetzt geltende Bedingung bestimmt die Wirksamkeit nicht, auch bei aufschiebender Bedingung im Schwebezustand. -/
theorem nicht_beigesetzt_ohne_wirkung (w : Wirkung) (z : Zustand) : wirksamMitPruefung w z (some ja) = none := by
  rfl

/-- **Befund (§ 697 mit § 696):** Stellt § 697 keinen Mangel fest (none), gilt § 696. -/
theorem ohne_mangel_wie_696 (w : Wirkung) (z : Zustand) : wirksamMitPruefung w z none = rechtWirksam w z := rfl

/-- **Befund (§ 697 mit § 696):** Ist offen, ob die Bedingung als nicht beigesetzt gilt, entscheidet das Modell die Wirksamkeit nicht (keine Aussage), auch wenn § 696 allein (aufschiebend, schwebend) sie als nicht gegeben ansähe. -/
theorem offener_mangel_keine_aussage (w : Wirkung) (z : Zustand) : wirksamMitPruefung w z (some offen) = none := rfl

/-- Nicht-Leerheit: Eine unverständliche aufschiebende Bedingung im Schwebezustand: gilt als nicht beigesetzt, also keine Aussage zur Wirksamkeit; wäre sie verständlich, wäre das Recht nicht wirksam. Eine sittenwidrige: ebenso. Eine verständliche, bestimmte, erlaubte: keine Aussage von § 697, das Recht ist nicht wirksam. Ist offen, ob sie bestimmt genug ist: keine Aussage. -/
theorem beispiel_697 :
    nichtBeigesetzt697 ⟨ja, nein, nein, nein⟩ = some ja ∧ nichtBeigesetzt697 ⟨nein, nein, nein, ja⟩ = some ja ∧
    nichtBeigesetzt697 ⟨nein, nein, nein, nein⟩ = none ∧
    wirksamMitPruefung .aufschiebend .schwebend (nichtBeigesetzt697 ⟨ja, nein, nein, nein⟩) = none ∧
    wirksamMitPruefung .aufschiebend .schwebend (nichtBeigesetzt697 ⟨nein, nein, nein, nein⟩) = some false ∧
    wirksamMitPruefung .aufschiebend .schwebend (nichtBeigesetzt697 ⟨nein, offen, nein, nein⟩) = none := by
  decide

/-! ## § 698: Unmögliche Bedingungen -/

/-- § 698 Satz 1 ABGB: Ist die Anordnung ungültig? Unter aufschiebender unmöglicher Bedingung ja. Der Zeitpunkt, zu dem die Erfüllung unmöglich wurde, und die Kenntnis des Verstorbenen sind keine Eingaben („selbst wenn“): sie ändern nichts. Unter auflösender Bedingung trifft Satz 1 keine Aussage (none); ist die Bedingung nicht unmöglich, ebenfalls keine (none). -/
def ungueltigNach698 (w : Wirkung) (unmoeglich : Wertung) : Option Wertung :=
  match w with
  | .aufschiebend => uebernehmen unmoeglich
  | .aufloesend => none

/-- § 698 Satz 2 ABGB: Gilt die Bedingung als nicht beigesetzt? Unter auflösender unmöglicher Bedingung ja; unter aufschiebender trifft Satz 2 keine Aussage (none). -/
def nichtBeigesetzt698 (w : Wirkung) (unmoeglich : Wertung) : Option Wertung :=
  match w with
  | .aufloesend => uebernehmen unmoeglich
  | .aufschiebend => none

/-- **Befund (§ 698 Satz 1):** Die Anordnung unter aufschiebender unmöglicher Bedingung ist ungültig. -/
theorem aufschiebend_unmoeglich_ungueltig : ungueltigNach698 .aufschiebend ja = some ja := rfl

/-- **Befund (§ 698 Satz 2):** Die auflösende unmögliche Bedingung gilt als nicht beigesetzt. -/
theorem aufloesend_unmoeglich_nicht_beigesetzt : nichtBeigesetzt698 .aufloesend ja = some ja := rfl

/-- **Befund (§ 698):** Ist die Bedingung nicht unmöglich, trifft § 698 keine Aussage. -/
theorem moeglich_keine_aussage_698 :
    ungueltigNach698 .aufschiebend nein = none ∧ nichtBeigesetzt698 .aufloesend nein = none := ⟨rfl, rfl⟩

/-- Nicht-Leerheit: Aufschiebend unmöglich: ungültig. Aufschiebend, Unmöglichkeit offen: offen. Auflösend unmöglich: nicht beigesetzt, nicht ungültig (Satz 1 keine Aussage). -/
theorem beispiel_698 :
    ungueltigNach698 .aufschiebend ja = some ja ∧ ungueltigNach698 .aufschiebend offen = some offen ∧
    ungueltigNach698 .aufloesend ja = none ∧ nichtBeigesetzt698 .aufloesend ja = some ja ∧
    nichtBeigesetzt698 .aufschiebend ja = none := by
  decide

/-! ## § 699: Mögliche und erlaubte Bedingungen -/

/-- Die Lesarten zu § 699 (siehe Spannung im Dateikopf). -/
inductive Lesart699 where
  /-- Wortlaut: nur die genaue Erfüllung zählt. -/
  | wortlaut
  /-- RS0012728, RS0012720: Treuwidrige Vereitelung gilt als Eintritt, treuwidrige Herbeiführung als Nichteintritt. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Gilt die Bedingung als erfüllt? Nach dem Wortlaut nur bei genauer Erfüllung. Nach der Rechtsprechung auch, wenn der Benachteiligte den Eintritt treuwidrig verhindert hat (RS0012728), aber nicht, wenn der Begünstigte den Eintritt treuwidrig herbeigeführt hat (RS0012720). -/
def giltAlsErfuellt (l : Lesart699) (genau vereitelt herbeigefuehrt : Wertung) : Wertung :=
  match l with
  | .wortlaut => genau
  | .rechtsprechung => und (oder genau vereitelt) (nicht herbeigefuehrt)

/-- § 699 ABGB: Sind die Bedingungen „möglich und erlaubt“? Möglich, wenn sie nicht unmöglich sind (§ 698), und erlaubt, wenn sie weder gesetz- noch sittenwidrig sind (§ 697); unverständliche und unbestimmte Bedingungen (§ 697) nennt § 699 nicht und das Ergebnis hängt von ihnen nicht ab. Das Kleene-Und der drei Gegenteile. Die Funktion wird im Modul nicht aufgerufen: `erwerbAusgeschlossen699` nimmt ihr Ergebnis als Eingabe, der Aufrufer setzt es selbst ein. -/
def moeglichUndErlaubt (m : Maengel697) (unmoeglich : Wertung) : Wertung :=
  und (nicht unmoeglich) (und (nicht m.gesetzwidrig) (nicht m.sittenwidrig))

/-- § 699 ABGB: Ist der Erwerb des abhängenden Rechts ausgeschlossen? Sind die Bedingungen möglich und erlaubt und gilt keine als erfüllt, ja; die genaue Erfüllung ist nur notwendig, daher bei Erfüllung keine Aussage (none); sind die Bedingungen nicht möglich oder nicht erlaubt, ebenfalls keine Aussage (none). -/
def erwerbAusgeschlossen699 (l : Lesart699) (moeglichUndErlaubt genau vereitelt herbeigefuehrt : Wertung) : Option Wertung :=
  uebernehmen (und moeglichUndErlaubt (nicht (giltAlsErfuellt l genau vereitelt herbeigefuehrt)))

/-- Die Lesarten zur Bedingung, die vom Willen eines Dritten abhängt (siehe Spannung im Dateikopf). -/
inductive LesartDrittwille where
  /-- RS0012711: solche Verfügungen sind ungültig. -/
  | ungueltig
  /-- RS0012718: solche Verfügungen sind gültig. -/
  | gueltig
  deriving DecidableEq, Repr

/-- Ist die Verfügung wegen einer Bedingung, die auf den Willen eines Dritten abgestellt ist, ungültig? Nach RS0012711 ja, nach RS0012718 nein (some nein); ist die Bedingung nicht auf den Willen eines Dritten abgestellt, trifft keiner der Rechtssätze eine Aussage (none). -/
def ungueltigWegenDrittwille (l : LesartDrittwille) (aufDrittwilleAbgestellt : Wertung) : Option Wertung :=
  match l, aufDrittwilleAbgestellt with
  | _, .nein => none
  | _, .offen => some offen
  | .ungueltig, .ja => some ja
  | .gueltig, .ja => some nein

/-- **Befund (§ 699):** Sind die Bedingungen möglich und erlaubt und ist keine erfüllt, ist der Erwerb ausgeschlossen (beide Lesarten, wenn kein Treuwidrigkeitsvorwurf vorliegt). -/
theorem ohne_erfuellung_ausgeschlossen (l : Lesart699) :
    erwerbAusgeschlossen699 l ja nein nein nein = some ja := by
  cases l <;> rfl

/-- **Befund (§ 699 mit §§ 697, 698):** Eine Bedingung ist möglich und erlaubt, wenn keines der drei Merkmale (unmöglich, gesetzwidrig, sittenwidrig) vorliegt; bei jedem sicher vorliegenden Merkmal nicht, bei bloß Offenem offen. Unverständlich oder unbestimmt ändert nichts. -/
theorem moeglich_und_erlaubt_zusammenhang (a b : Wertung) :
    moeglichUndErlaubt ⟨a, b, nein, nein⟩ nein = ja ∧ moeglichUndErlaubt ⟨a, b, ja, nein⟩ nein = nein ∧
    moeglichUndErlaubt ⟨a, b, nein, ja⟩ nein = nein ∧ moeglichUndErlaubt ⟨a, b, nein, nein⟩ ja = nein ∧
    moeglichUndErlaubt ⟨a, b, nein, nein⟩ offen = offen := by
  cases a <;> cases b <;> decide

/-- **Befund (§ 699):** Die genaue Erfüllung ist nur notwendig; ist sie erfüllt, trifft § 699 keine Aussage. -/
theorem genaue_erfuellung_keine_aussage : erwerbAusgeschlossen699 .wortlaut ja ja nein nein = none := rfl

/-- **Befund (§ 699):** Sind die Bedingungen nicht möglich oder nicht erlaubt, trifft § 699 keine Aussage (siehe §§ 697, 698). -/
theorem nicht_moeglich_keine_aussage_699 (l : Lesart699) (g v h : Wertung) : erwerbAusgeschlossen699 l nein g v h = none := by
  cases l <;> cases g <;> cases v <;> cases h <;> rfl

/-- **Befund (Spannung zu § 699):** Ohne Treuwidrigkeit (weder Vereitelung noch Herbeiführung) stimmen die Lesarten überein. -/
theorem ohne_treuwidrigkeit_gleich (m g : Wertung) :
    erwerbAusgeschlossen699 .wortlaut m g nein nein = erwerbAusgeschlossen699 .rechtsprechung m g nein nein := by
  cases m <;> cases g <;> rfl

/-- **Befund (Spannung zu § 699, RS0012728):** Hat der Benachteiligte den Eintritt treuwidrig verhindert und ist die Bedingung nicht genau erfüllt, schließt der Wortlaut den Erwerb aus, die Rechtsprechung nicht. -/
theorem vereitelung_weicht_ab :
    erwerbAusgeschlossen699 .wortlaut ja nein ja nein = some ja ∧ erwerbAusgeschlossen699 .rechtsprechung ja nein ja nein = none := ⟨rfl, rfl⟩

/-- **Befund (Spannung zu § 699, RS0012720):** Hat der Begünstigte den Eintritt treuwidrig herbeigeführt, gilt die Bedingung nach der Rechtsprechung nicht als erfüllt, nach dem Wortlaut schon (weil sie genau erfüllt wurde). -/
theorem herbeifuehrung_weicht_ab :
    erwerbAusgeschlossen699 .wortlaut ja ja nein ja = none ∧ erwerbAusgeschlossen699 .rechtsprechung ja ja nein ja = some ja := ⟨rfl, rfl⟩

/-- **Befund (Spannung zu § 699):** Die Lesarten gehen nur auseinander, wenn Vereitelung oder Herbeiführung nicht ausgeschlossen ist (nicht beide nein). -/
theorem lesarten_699_weichen_nur_bei_treuwidrigkeit_ab (m g v h : Wertung) :
    erwerbAusgeschlossen699 .wortlaut m g v h ≠ erwerbAusgeschlossen699 .rechtsprechung m g v h → ¬ (v = nein ∧ h = nein) := by
  intro hne ⟨hv, hh⟩
  subst hv; subst hh
  exact hne (ohne_treuwidrigkeit_gleich m g)

/-- **Befund (Spannung zu § 698, § 699):** Die beiden Rechtssätze zur Drittwille-Bedingung gehen genau dann auseinander, wenn die Bedingung sicher auf den Willen eines Dritten abgestellt ist. -/
theorem lesarten_drittwille_weichen_ab_gdw (d : Wertung) :
    ungueltigWegenDrittwille .ungueltig d ≠ ungueltigWegenDrittwille .gueltig d ↔ d = ja := by
  cases d <;> simp [ungueltigWegenDrittwille]

/-- Nicht-Leerheit: Heirat als aufschiebende Bedingung, mögliche und erlaubte; sie unterbleibt (nicht genau erfüllt), ohne Treuwidrigkeit: Erwerb ausgeschlossen. Wurde sie vom Benachteiligten treuwidrig vereitelt: Wortlaut ausgeschlossen, Rechtsprechung nicht. Bei einer unmöglichen Bedingung trifft § 699 keine Aussage. -/
theorem beispiel_699 :
    erwerbAusgeschlossen699 .wortlaut ja nein nein nein = some ja ∧ erwerbAusgeschlossen699 .rechtsprechung ja nein nein nein = some ja ∧
    erwerbAusgeschlossen699 .wortlaut ja nein ja nein ≠ erwerbAusgeschlossen699 .rechtsprechung ja nein ja nein ∧
    erwerbAusgeschlossen699 .wortlaut nein nein nein nein = none ∧
    ungueltigWegenDrittwille .ungueltig ja = some ja ∧ ungueltigWegenDrittwille .gueltig ja = some nein ∧
    ungueltigWegenDrittwille .gueltig nein = none := by
  decide

end AustrianLawLean.ABGB.EinschraenkungBedingungArten
