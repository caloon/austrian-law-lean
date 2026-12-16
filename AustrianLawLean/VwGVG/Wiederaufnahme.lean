import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AVG.WiederaufnahmeVerfahrens
import AustrianLawLean.AVG.SonstigeAbaenderungBescheiden

/-!
# Wiederaufnahme des Verfahrens vor dem Verwaltungsgericht (§ 32 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 32 (`NOR40190188`).

Zitate:
* **§ 32 VwGVG:**
  * § 32 Abs 1 Satz 1: „Dem Antrag einer Partei auf Wiederaufnahme eines durch Erkenntnis des Verwaltungsgerichtes abgeschlossenen Verfahrens ist stattzugeben, wenn“
  * § 32 Abs 1 Z 1: „das Erkenntnis durch Fälschung einer Urkunde, falsches Zeugnis oder eine andere gerichtlich strafbare Handlung herbeigeführt oder sonstwie erschlichen worden ist oder“
  * § 32 Abs 1 Z 2: „neue Tatsachen oder Beweismittel hervorkommen, die im Verfahren ohne Verschulden der Partei nicht geltend gemacht werden konnten und allein oder in Verbindung mit dem sonstigen Ergebnis des Verfahrens voraussichtlich ein im Hauptinhalt des Spruchs anders lautendes Erkenntnis herbeigeführt hätten, oder“
  * § 32 Abs 1 Z 3: „das Erkenntnis von Vorfragen (§ 38 AVG) abhängig war und nachträglich über eine solche Vorfrage von der zuständigen Verwaltungsbehörde bzw. vom zuständigen Gericht in wesentlichen Punkten anders entschieden wurde oder“
  * § 32 Abs 1 Z 4: „nachträglich ein Bescheid oder eine gerichtliche Entscheidung bekannt wird, der bzw. die einer Aufhebung oder Abänderung auf Antrag einer Partei nicht unterliegt und die im Verfahren des Verwaltungsgerichtes die Einwendung der entschiedenen Sache begründet hätte.“
  * § 32 Abs 2 Satz 1: „Der Antrag auf Wiederaufnahme ist binnen zwei Wochen beim Verwaltungsgericht einzubringen.“
  * § 32 Abs 2 Satz 2: „Die Frist beginnt mit dem Zeitpunkt, in dem der Antragsteller von dem Wiederaufnahmegrund Kenntnis erlangt hat, wenn dies jedoch nach der Verkündung des mündlichen Erkenntnisses und vor Zustellung der schriftlichen Ausfertigung geschehen ist, erst mit diesem Zeitpunkt.“
  * § 32 Abs 2 Satz 3: „Nach Ablauf von drei Jahren nach Erlassung des Erkenntnisses kann der Antrag auf Wiederaufnahme nicht mehr gestellt werden.“
  * § 32 Abs 2 Satz 4: „Die Umstände, aus welchen sich die Einhaltung der gesetzlichen Frist ergibt, sind vom Antragsteller glaubhaft zu machen.“
  * § 32 Abs 3 Satz 1: „Unter den Voraussetzungen des Abs. 1 kann die Wiederaufnahme des Verfahrens auch von Amts wegen verfügt werden.“
  * § 32 Abs 3 Satz 2: „Nach Ablauf von drei Jahren nach Erlassung des Erkenntnisses kann die Wiederaufnahme auch von Amts wegen nur mehr aus den Gründen des Abs. 1 Z 1 stattfinden.“
  * § 32 Abs 4: „Das Verwaltungsgericht hat die Parteien des abgeschlossenen Verfahrens von der Wiederaufnahme des Verfahrens unverzüglich in Kenntnis zu setzen.“
  * § 32 Abs 5 Satz 1: „Auf die Beschlüsse des Verwaltungsgerichtes sind die für seine Erkenntnisse geltenden Bestimmungen dieses Paragraphen sinngemäß anzuwenden.“
  * § 32 Abs 5 Satz 2: „Dies gilt nicht für verfahrensleitende Beschlüsse.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: Justiz am 15. Dezember 2026 (`ris.py judikatur "VwGVG §32"`, 0 Treffer; das heißt nur, dass unter dieser Norm
nichts verzeichnet ist). VwGH am 15. Dezember 2026 (`ris.py judikatur "VwGVG §32" --gericht Vwgh --text`, 264 Treffer,
die ersten zehn gelesen). VfGH nicht abgefragt.
* **VwGH Ra 2026/06/0087 (ECLI:AT:VWGH:2026:RA2026060087.L01):** »Nach dem insoweit klaren Wortlaut des § 32 Abs. 2 dritter Satz VwGVG kann der Antrag auf Wiederaufnahme nach Ablauf von drei Jahren nach Erlassung des Erkenntnisses nicht mehr gestellt werden, und zwar unabhängig davon, auf welchen Wiederaufnahmegrund der Antragsteller sich stützt.« Das Modell kennt für den Antrag nur diese eine Dreijahresgrenze (`antragFristgerecht`).
* **VwGH Ra 2026/06/0087 (ECLI:AT:VWGH:2026:RA2026060087.L03):** »Ein Rechtsanspruch auf amtswegige Wiederaufnahme besteht nicht« (zugleich: die Beurteilung, ob von Amts wegen wiederaufgenommen wird, liege im Ermessen). Das Modell unterscheidet dementsprechend Pflicht und Ermessen (`bindung`).
* **VwGH Ra 2026/02/0216 (ECLI:AT:VWGH:2026:RA2026020216.L02):** »Die Prüfung der Verfristung des Wiederaufnahmeantrages durch das VwG ist allein schon für eine Zurückweisung ausreichend« (`antragStattzugeben_verfristet_nein`).
* **VwGH Ra 2026/18/0280 (ECLI:AT:VWGH:2026:RA2026180280.L02):** »Eine bereits im wiederaufzunehmenden Verfahren geltend gemachte Tatsache kann einen Wiederaufnahmegrund im Sinn des § 69 Abs. 1 Z 2 AVG nicht begründen.« Der Rechtssatz sagt, das habe auch bei der Beurteilung nach § 32 Abs. 1 Z 2 VwGVG Platz zu greifen. Das Modell verlangt für Z 2 die Wertung „neu hervorgekommen“ vom Aufrufer (`grundZ2`).
* **VwGH Ra 2026/18/0280 (ECLI:AT:VWGH:2026:RA2026180280.L01):** Neu hervorgekommen sind Tatsachen und Beweismittel, die schon zur Zeit des früheren Verfahrens bestanden haben, aber erst später bekannt wurden (Stammrechtssatz, gestützt auf VwGH Ra 2014/18/0089); Inhalt für die Wertung „neu hervorgekommen“, nicht eigens modelliert.
* **VwGH Ra 2026/09/0069 (ECLI:AT:VWGH:2026:RA2026090069.L01):** Die vertretbare Auslegung des Vorbringens im Einzelfall stellt regelmäßig keine Rechtsfrage von grundsätzlicher Bedeutung dar; das gilt auch für die Frage, ob das Vorbringen zur Glaubhaftmachung der Rechtzeitigkeit ausreicht. Das Modell nimmt die Glaubhaftmachung als Wertung des Aufrufers (`glaubhaft`).
* **VwGH Ra 2026/10/0091 (ECLI:AT:VWGH:2026:RA2026100091.L01):** »Auf die nach dem Vorgesagten durch Erkenntnisse des VwG abgeschlossenen Verfahren waren die §§ 69f AVG somit nicht anwendbar; ihre Wiederaufnahme hätte ausschließlich mit einem Antrag gemäß § 32 VwGVG 2014 angestrebt werden können.« Das Modell zeigt die Abgrenzung in `massgeblicheNorm`.
* Gelesen und nicht übernommen: Ra 2026/20/0526 und Ra 2025/18/0123 (Verhältnis zum Folgeantrag im Asylverfahren nach der Verfahrensrichtlinie; das Modell kennt keinen Folgeantrag) und Ra 2025/17/0101 (Aufenthaltsrecht nach Wiederaufnahme, Art 8 EMRK; Folge der Wiederaufnahme, nicht ihre Voraussetzung).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 32 Abs 1 Z 1 bis 4 sind mit „oder“ und Strichpunkt verbunden (Z 2 und Z 3 enden mit „oder“, Z 4 mit Punkt). Das Modell liest sie als Aufzählung von Alternativen: Ein Grund genügt (`stattzugeben_beispiele`).
* Anders als § 69 Abs 1 AVG nennt § 32 Abs 1 VwGVG keine Voraussetzung, dass kein Rechtsmittel mehr zulässig ist (gegen das Erkenntnis des Verwaltungsgerichts gibt es mit der Revision nur ein außerordentliches Rechtsmittel; ob ein anhängiges Revisionsverfahren dem Antrag entgegensteht, sagt der Text nicht). Das Modell stellt keine solche Voraussetzung auf.
* § 32 Abs 2 Satz 3 und Abs 3 Satz 2 sagen „Nach Ablauf von drei Jahren“. Ob eine Verschiebung des Fristendes nach § 33 Abs 2 AVG (über § 17 VwGVG) auf diese Grenze anzuwenden ist, sagt der Text nicht. Der Rechtssatz Ra 2026/06/0087 (L01) nennt den Wortlaut „klar“, äußert sich aber nicht zur Verschiebung. Das Modell führt beide Lesarten (`Lesart`, wie `AVG/SonstigeAbaenderungBescheiden.lean`).
* § 32 Abs 2 Satz 2 spricht von der „Verkündung des mündlichen Erkenntnisses“ und der „Zustellung der schriftlichen Ausfertigung“. Das Modell liest streng (der Tag der Verkündung und der Tag der Zustellung zählen nicht als „nach“ beziehungsweise „vor“; `AVG/WiederaufnahmeVerfahrens.lean`).
* § 32 Abs 3 Satz 2 sagt, nach drei Jahren könne die Wiederaufnahme von Amts wegen „nur mehr aus den Gründen des Abs. 1 Z 1“ stattfinden; ob sie dann zugleich Ermessen bleibt, folgt aus Ra 2026/06/0087 (L03) für die amtswegige Wiederaufnahme allgemein.
* § 32 Abs 5 Satz 1 verweist für Beschlüsse „sinngemäß“ auf die Bestimmungen für Erkenntnisse. Was sinngemäß heißt (etwa welche Beschlüsse eine „Sache“ erledigen), ist nicht geregelt; das Modell gibt nur den Ausschluss der verfahrensleitenden Beschlüsse wieder (`gilt32`).

## Befunde

* **Gründe (`stattzugeben_beispiele`, `stattzugeben_mono`):** Ein feststehender Grund der Z 1 bis 4 genügt, auch wenn andere offen sind; sind alle Gründe feststehend nicht gegeben, ist der Antrag nicht begründet; sind die Gründe offen und keiner steht fest, bleibt es offen. Entscheidet man einen Grund, verfeinert sich das Ergebnis.
* **Frist (`antragFristgerecht_grenzen`):** Zwei Wochen ab Kenntnis vom Wiederaufnahmegrund, bei Kenntnis zwischen Verkündung und Zustellung erst ab Zustellung, und längstens drei Jahre nach Erlassung. Die Rechnung ist die von `AVG/WiederaufnahmeVerfahrens.lean` (der Wortlaut ist bis auf Behörde und Gericht gleich).
* **Rechtzeitigkeit schlägt offene Gründe (`antragStattzugeben_verfristet_nein`):** Ist die Frist feststehend versäumt, ist der Antrag nicht begründet, auch wenn die Gründe offen sind.
* **Von Amts wegen (`vonAmtsWegen_beispiele`, `bindung_beispiele`):** Dieselben Gründe innerhalb von drei Jahren, danach nur Z 1; es besteht ein Ermessen, kein Anspruch.
* **Welches Recht (`massgeblicheNorm_beispiele`):** Wurde das Verfahren durch Erkenntnis des Verwaltungsgerichts abgeschlossen, gilt § 32 VwGVG, sonst § 69 AVG (VwGH Ra 2026/10/0091).
* **Beschlüsse (`gilt32_beispiele`):** § 32 gilt sinngemäß für Beschlüsse, außer für verfahrensleitende.

**Annahmen:**
* Alle Fristen laufen in ganzen Tagen (`AVG.Fristen`); die Einbringung gilt nach § 33 Abs 3 Z 1 AVG (über § 17 VwGVG) mit der Übergabe an den Zustelldienst (Analogie zu VwGH Fr 2025/20/0024, siehe `VwGVG/Beschwerde.lean`).
* Ob die Gründe der Z 1 bis 4 vorliegen und ob die Einhaltung der Frist glaubhaft gemacht ist, sind Wertungen oder Tatsachen des Aufrufers (Voreinstellung offen, hier nicht gesetzt), nicht die Entscheidung des Verwaltungsgerichts über den Grund.
* Die Wiedereinsetzung (§ 33 VwGVG) steht in `VwGVG/Beschwerde.lean` und ist hier nicht noch einmal modelliert.

## Nicht modelliert

* @nicht-modelliert p32/abs4: Pflicht des Verwaltungsgerichts, die Parteien „unverzüglich“ von der Wiederaufnahme in Kenntnis zu setzen; der Text nennt keine Frist in Tagen und keine Rechtsfolge einer Versäumnis, also keine prüfbare Rechenregel.
* Der Inhalt des Wiederaufnahmebeschlusses und das wiederaufgenommene Verfahren (kein eigener Text im VwGVG), die Gründe im Einzelnen (Fälschung, falsches Zeugnis, gerichtlich strafbare Handlung, Verschulden der Partei), Vorfragen nach § 38 AVG und die Zuständigkeit innerhalb des Verwaltungsgerichts.

## Mutationstest

Lauf mit `tools/mutiere.py` (`-j 4`): 27 Mutanten, 25 gültig, 25 getötet, 0 überlebt, 2 ungültig (Übersetzungsfehler in einer Definition). Jeder Satz hat einen brechenden Mutanten, jede Definition einen Killer; es gibt nichts zu begründen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 32 VwGVG | `stattzugeben_beispiele`, `stattzugeben_mono`, `z2_braucht_alle_merkmale`, `antragFristgerecht_grenzen`

namespace AustrianLawLean.VwGVG.Wiederaufnahme

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.AVG.SonstigeAbaenderungBescheiden (Lesart dreiJahreEnde)
open AustrianLawLean.AVG.WiederaufnahmeVerfahrens (grundZ2 beginnFrist fristGewahrt)

/-! ## § 32 Abs 1 VwGVG: Wiederaufnahme auf Antrag -/

/-- § 32 Abs 1 Satz 1 und Z 1 bis 4 VwGVG: Dem Antrag einer Partei auf Wiederaufnahme eines durch Erkenntnis des Verwaltungsgerichts
    abgeschlossenen Verfahrens ist stattzugeben, wenn einer der Gründe vorliegt: Z 1 Fälschung einer Urkunde, falsches Zeugnis oder
    andere gerichtlich strafbare Handlung, Z 2 neue Tatsachen oder Beweismittel (`grundZ2`, drei Merkmale), Z 3 abweichende Entscheidung
    einer Vorfrage, Z 4 nachträglich bekannt gewordener Bescheid oder gerichtliche Entscheidung mit Wirkung der entschiedenen Sache.
    Die Gründe sind Wertungen des Aufrufers.
    @key p32/abs1/satz1
    @key p32/abs1/z1
    @key p32/abs1/z2
    @key p32/abs1/z3
    @key p32/abs1/z4 -/
def stattzugeben (z1 z2 z3 z4 : Wertung) : Wertung :=
  Wertung.oder z1 (Wertung.oder z2 (Wertung.oder z3 z4))

/-- **Satz (Beispiele, alle Ausgänge):** Ein Grund genügt (jeder der vier einzeln); ohne Grund `nein`; sind die Gründe offen und keiner
    steht fest, bleibt es offen; ein feststehender Grund schlägt offene andere. -/
theorem stattzugeben_beispiele :
    stattzugeben .ja .nein .nein .nein = .ja ∧ stattzugeben .nein .ja .nein .nein = .ja ∧
    stattzugeben .nein .nein .ja .nein = .ja ∧ stattzugeben .nein .nein .nein .ja = .ja ∧
    stattzugeben .nein .nein .nein .nein = .nein ∧ stattzugeben .offen .nein .nein .nein = .offen ∧
    stattzugeben .offen .nein .nein .ja = .ja ∧ stattzugeben .nein .offen .offen .nein = .offen := by
  decide

/-- **Satz (Monotonie):** Entscheidet man einen der Gründe, verfeinert sich das Ergebnis. -/
theorem stattzugeben_mono {a a' b b' c c' d d' : Wertung} (ha : Wertung.Verfeinert a a') (hb : Wertung.Verfeinert b b')
    (hc : Wertung.Verfeinert c c') (hd : Wertung.Verfeinert d d') :
    Wertung.Verfeinert (stattzugeben a b c d) (stattzugeben a' b' c' d') :=
  Wertung.oder_mono ha (Wertung.oder_mono hb (Wertung.oder_mono hc hd))

/-- **Satz (Z 2 braucht alle drei Merkmale):** Fehlt eines feststehend, trägt Z 2 den Antrag nicht, auch wenn die anderen offen sind;
    sonst entscheidet allein ein weiterer feststehender Grund. -/
theorem z2_braucht_alle_merkmale :
    stattzugeben .nein (grundZ2 .ja .nein .offen) .nein .nein = .nein ∧
    stattzugeben .nein (grundZ2 .ja .ja .ja) .nein .nein = .ja ∧
    stattzugeben .nein (grundZ2 .offen .ja .ja) .nein .nein = .offen ∧
    stattzugeben .ja (grundZ2 .nein .offen .offen) .nein .nein = .ja := by
  decide

/-! ## § 32 Abs 2 VwGVG: Frist für den Antrag -/

/-- § 32 Abs 2 Satz 1 bis 3 VwGVG: Der Antrag auf Wiederaufnahme ist binnen zwei Wochen beim Verwaltungsgericht einzubringen; die Frist
    beginnt mit der Kenntnis vom Wiederaufnahmegrund, bei Kenntnis zwischen Verkündung des mündlichen Erkenntnisses und Zustellung der
    schriftlichen Ausfertigung erst mit dieser (`beginnFrist`, strenge Lesart); nach Ablauf von drei Jahren nach Erlassung des
    Erkenntnisses kann der Antrag nicht mehr gestellt werden (Ende nach `dreiJahreEnde`, je nach `Lesart`). Beide Grenzen müssen
    gewahrt sein; die Übergabe an den Zustelldienst genügt (§ 33 Abs 3 Z 1 AVG, Analogie).
    @key p32/abs2/satz1
    @key p32/abs2/satz2
    @key p32/abs2/satz3 -/
def antragFristgerecht (k : Kalender) (l : Lesart) (kenntnis : Tag) (verkuendung zustellung : Option Tag)
    (erlassung uebergabe : Tag) : Bool :=
  rechtzeitigMitPostlauf (fristEndeWochen k (beginnFrist kenntnis verkuendung zustellung) 2) uebergabe &&
    rechtzeitigMitPostlauf (dreiJahreEnde k l erlassung) uebergabe

/-- **Satz (Grenzfälle, beidseitig):** Erkenntnis erlassen am Freitag, 4. 12. 2026, Kenntnis am Montag, 7. 12. 2026: die Zweiwochenfrist
    endet am Montag, 21. 12. 2026 (am Endtag rechtzeitig, am Tag danach nicht); mit Kenntnis erst am 1. 12. 2029 liegt der Antrag am
    4. 12. 2029 noch innerhalb der drei Jahre, am 5. 12. 2029 nicht mehr, obwohl die Zweiwochenfrist noch offen wäre. Bei Kenntnis
    zwischen Verkündung (Tag 10 der Zählung) und Zustellung (Tag 20) beginnt die Frist erst mit der Zustellung. -/
theorem antragFristgerecht_grenzen :
    antragFristgerecht kalender2026 .ohneVerschiebung (tagNr 2026 12 7) none none (tagNr 2026 12 4) (tagNr 2026 12 21) = true ∧
    antragFristgerecht kalender2026 .ohneVerschiebung (tagNr 2026 12 7) none none (tagNr 2026 12 4) (tagNr 2026 12 22) = false ∧
    antragFristgerecht kalender2026 .ohneVerschiebung (tagNr 2029 12 1) none none (tagNr 2026 12 4) (tagNr 2029 12 4) = true ∧
    antragFristgerecht kalender2026 .ohneVerschiebung (tagNr 2029 12 1) none none (tagNr 2026 12 4) (tagNr 2029 12 5) = false ∧
    antragFristgerecht kalender2026 .ohneVerschiebung (tagNr 2026 12 7) (some (tagNr 2026 12 4)) (some (tagNr 2026 12 14))
      (tagNr 2026 12 4) (tagNr 2026 12 28) = true ∧
    antragFristgerecht kalender2026 .ohneVerschiebung (tagNr 2026 12 7) (some (tagNr 2026 12 4)) (some (tagNr 2026 12 14))
      (tagNr 2026 12 4) (tagNr 2026 12 29) = false := by
  decide +kernel

/-- **Satz (die Lesarten der Dreijahresgrenze gehen bei freiem letztem Tag auseinander):** Erkenntnis erlassen am Dienstag, 8. 12. 2026;
    der 8. 12. 2029 ist ein Samstag. Ohne Verschiebung ist der Antrag am Montag, 10. 12. 2029 verspätet, mit Verschiebung nach § 33 Abs 2 AVG
    rechtzeitig (Kenntnis erst am 8. 12. 2029). -/
theorem antragFristgerecht_lesarten :
    antragFristgerecht kalender2026 .ohneVerschiebung (tagNr 2029 12 8) none none (tagNr 2026 12 8) (tagNr 2029 12 10) = false ∧
    antragFristgerecht kalender2026 .mitVerschiebung (tagNr 2029 12 8) none none (tagNr 2026 12 8) (tagNr 2029 12 10) = true := by
  decide +kernel

/-- § 32 Abs 2 Satz 4 VwGVG: Die Umstände, aus welchen sich die Einhaltung der gesetzlichen Frist ergibt, sind vom Antragsteller glaubhaft
    zu machen. Die Frist gilt als gewahrt, wenn sie rechnerisch eingehalten ist und die Einhaltung glaubhaft gemacht wurde (Wertung,
    `AVG.WiederaufnahmeVerfahrens.fristGewahrt`).
    @key p32/abs2/satz4 -/
def glaubhaft (rechtzeitig : Bool) (glaubhaftGemacht : Wertung) : Wertung :=
  fristGewahrt rechtzeitig glaubhaftGemacht

/-- **Satz (feststehend schlägt offen):** Eine rechnerisch versäumte Frist wird auch durch offene Glaubhaftmachung nicht gewahrt; ist sie
    rechnerisch eingehalten, entscheidet die Glaubhaftmachung. -/
theorem glaubhaft_beispiele :
    glaubhaft false .offen = .nein ∧ glaubhaft true .offen = .offen ∧ glaubhaft true .ja = .ja ∧ glaubhaft true .nein = .nein := by
  decide

/-- Der Antrag ist begründet: Frist gewahrt (Abs 2) und ein Grund (Abs 1). Eine feststehend versäumte Frist schlägt offene Gründe.
    @key p32/abs1/satz1 -/
def antragStattzugeben (rechtzeitig : Bool) (glaubhaftGemacht z1 z2 z3 z4 : Wertung) : Wertung :=
  Wertung.und (glaubhaft rechtzeitig glaubhaftGemacht) (stattzugeben z1 z2 z3 z4)

/-- **Satz (VwGH Ra 2026/02/0216, beidseitig):** Ist die Frist feststehend versäumt, ist der Antrag nicht begründet, auch wenn die Gründe
    offen oder gegeben sind; ist sie gewahrt, entscheiden die Gründe. -/
theorem antragStattzugeben_verfristet_nein :
    antragStattzugeben false .ja .ja .ja .ja .ja = .nein ∧ antragStattzugeben false .offen .offen .offen .offen .offen = .nein ∧
    antragStattzugeben true .ja .ja .nein .nein .nein = .ja ∧ antragStattzugeben true .ja .nein .nein .nein .nein = .nein ∧
    antragStattzugeben true .ja .offen .nein .nein .nein = .offen := by
  decide

/-- **Satz (Monotonie):** Entscheidet man die Glaubhaftmachung oder einen Grund, verfeinert sich das Ergebnis. -/
theorem antragStattzugeben_mono (r : Bool) {g g' a a' b b' c c' d d' : Wertung} (hg : Wertung.Verfeinert g g')
    (ha : Wertung.Verfeinert a a') (hb : Wertung.Verfeinert b b') (hc : Wertung.Verfeinert c c') (hd : Wertung.Verfeinert d d') :
    Wertung.Verfeinert (antragStattzugeben r g a b c d) (antragStattzugeben r g' a' b' c' d') :=
  Wertung.und_mono (Wertung.und_mono (Wertung.verfeinert_refl _) hg) (stattzugeben_mono ha hb hc hd)

/-! ## § 32 Abs 3 VwGVG: Wiederaufnahme von Amts wegen -/

/-- § 32 Abs 3 Satz 1 und 2 VwGVG: Unter den Voraussetzungen des Abs 1 kann die Wiederaufnahme auch von Amts wegen verfügt werden; nach
    Ablauf von drei Jahren nach Erlassung des Erkenntnisses nur mehr aus den Gründen des Abs 1 Z 1. `heute` ist der Tag der Verfügung.
    Das Ergebnis sagt, ob die Verfügung möglich ist, nicht, ob sie ergeht (Ermessen, `bindung`).
    @key p32/abs3/satz1
    @key p32/abs3/satz2 -/
def vonAmtsWegenMoeglich (k : Kalender) (l : Lesart) (erlassung heute : Tag) (z1 z2 z3 z4 : Wertung) : Wertung :=
  if heute ≤ dreiJahreEnde k l erlassung then stattzugeben z1 z2 z3 z4 else z1

/-- **Satz (Beispiele, beidseitig):** Innerhalb der drei Jahre genügt jeder Grund; danach nur Z 1 (Erlassung am 4. 12. 2026, Ende am
    4. 12. 2029). Ein offener Grund Z 1 bleibt auch nach drei Jahren offen, ein feststehend fehlender Z 1 schlägt offene andere. -/
theorem vonAmtsWegen_beispiele :
    vonAmtsWegenMoeglich kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2029 12 4) .nein .ja .nein .nein = .ja ∧
    vonAmtsWegenMoeglich kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2029 12 5) .nein .ja .nein .nein = .nein ∧
    vonAmtsWegenMoeglich kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2029 12 5) .ja .nein .nein .nein = .ja ∧
    vonAmtsWegenMoeglich kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2029 12 5) .offen .ja .ja .ja = .offen ∧
    vonAmtsWegenMoeglich kalender2026 .ohneVerschiebung (tagNr 2026 12 4) (tagNr 2029 12 5) .nein .offen .offen .offen = .nein := by
  decide +kernel

/-- **Satz (Monotonie):** Entscheidet man einen der Gründe, verfeinert sich das Ergebnis. -/
theorem vonAmtsWegenMoeglich_mono (k : Kalender) (l : Lesart) (erlassung heute : Tag) {a a' b b' c c' d d' : Wertung}
    (ha : Wertung.Verfeinert a a') (hb : Wertung.Verfeinert b b') (hc : Wertung.Verfeinert c c') (hd : Wertung.Verfeinert d d') :
    Wertung.Verfeinert (vonAmtsWegenMoeglich k l erlassung heute a b c d) (vonAmtsWegenMoeglich k l erlassung heute a' b' c' d') := by
  unfold vonAmtsWegenMoeglich
  split
  · exact stattzugeben_mono ha hb hc hd
  · exact ha

/-- Wie die Wiederaufnahme zustande kommt. -/
inductive Antragsart where
  /-- Auf Antrag einer Partei (Abs 1 Satz 1). -/
  | aufAntrag
  /-- Von Amts wegen (Abs 3). -/
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- Wie stark die Entscheidung gebunden ist. -/
inductive Bindung where
  /-- „ist stattzugeben“: bei vorliegendem Grund und gewahrter Frist besteht eine Pflicht. -/
  | pflicht
  /-- „kann … verfügt werden“: Ermessen, kein Anspruch (VwGH Ra 2026/06/0087, L03). -/
  | ermessen
  deriving DecidableEq, Repr

/-- § 32 Abs 1 Satz 1 („ist stattzugeben“) gegen Abs 3 Satz 1 („kann … verfügt werden“): die Bindung des Verwaltungsgerichts.
    @key p32/abs1/satz1
    @key p32/abs3/satz1 -/
def bindung : Antragsart → Bindung
  | .aufAntrag => .pflicht
  | .vonAmtsWegen => .ermessen

/-- **Satz (beidseitig):** Auf Antrag besteht bei Vorliegen der Voraussetzungen eine Pflicht, von Amts wegen nur Ermessen. -/
theorem bindung_beispiele :
    bindung .aufAntrag = .pflicht ∧ bindung .vonAmtsWegen = .ermessen ∧ bindung .aufAntrag ≠ bindung .vonAmtsWegen := by
  decide

/-! ## § 32 Abs 5 VwGVG und die Abgrenzung zu § 69 AVG -/

/-- Die Art der Entscheidung, die abgeschlossen hat. -/
inductive Entscheidungsart where
  /-- Ein Erkenntnis des Verwaltungsgerichts. -/
  | erkenntnis
  /-- Ein Beschluss des Verwaltungsgerichts, der nicht bloß das Verfahren leitet (zum Beispiel eine Zurückweisung). -/
  | beschlussErledigend
  /-- Ein verfahrensleitender Beschluss. -/
  | beschlussVerfahrensleitend
  deriving DecidableEq, Repr

/-- § 32 Abs 5 Satz 1 und 2 VwGVG: Auf die Beschlüsse des Verwaltungsgerichts sind die Bestimmungen des § 32 sinngemäß anzuwenden, nicht
    aber auf verfahrensleitende Beschlüsse. Ob für diese eine Wiederaufnahme aus anderem Grund möglich ist, sagt der Text nicht; `false`
    heißt hier nur: § 32 gilt nicht.
    @key p32/abs5/satz1
    @key p32/abs5/satz2 -/
def gilt32 : Entscheidungsart → Bool
  | .erkenntnis => true
  | .beschlussErledigend => true
  | .beschlussVerfahrensleitend => false

/-- **Satz (Beispiele, beidseitig):** Für Erkenntnisse und erledigende Beschlüsse gilt § 32, für verfahrensleitende nicht. -/
theorem gilt32_beispiele :
    gilt32 .erkenntnis = true ∧ gilt32 .beschlussErledigend = true ∧ gilt32 .beschlussVerfahrensleitend = false := by
  decide

/-- Die Norm, nach der eine Wiederaufnahme anzustreben ist. -/
inductive Norm where
  /-- § 32 VwGVG. -/
  | vwgvg32
  /-- § 69 AVG (siehe `AVG/WiederaufnahmeVerfahrens.lean`). -/
  | avg69
  deriving DecidableEq, Repr

/-- § 32 Abs 1 Satz 1 VwGVG („eines durch Erkenntnis des Verwaltungsgerichtes abgeschlossenen Verfahrens“) gegen § 69 Abs 1 AVG
    (Verfahren, das durch Bescheid abgeschlossen ist): Hat das Verwaltungsgericht über die Beschwerde entschieden, ist das Verfahren durch
    dessen Erkenntnis abgeschlossen (VwGH Ra 2026/10/0091); wurde keine Beschwerde erhoben und blieb der Bescheid stehen, gilt § 69 AVG.
    @key p32/abs1/satz1 -/
def massgeblicheNorm (verwaltungsgerichtHatEntschieden : Bool) : Norm :=
  if verwaltungsgerichtHatEntschieden then .vwgvg32 else .avg69

/-- **Satz (beidseitig; VwGH Ra 2026/10/0091):** Nach einem abweisenden Erkenntnis des Verwaltungsgerichts bleibt für die Wiederaufnahme nur
    § 32 VwGVG; ohne Entscheidung des Verwaltungsgerichts gilt § 69 AVG. -/
theorem massgeblicheNorm_beispiele :
    massgeblicheNorm true = .vwgvg32 ∧ massgeblicheNorm false = .avg69 := by
  decide

end AustrianLawLean.VwGVG.Wiederaufnahme
