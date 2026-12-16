import AustrianLawLean.Grundlagen.Wertung

/-!
# Pfandrecht: Umfang, unzureichendes Pfand, Pflichten des Pfandgläubigers und Befriedigungsweg (§§ 457, 458, 459, 466 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 457 (`NOR12018184`), § 458 (`NOR12018185`), § 459 (`NOR12018186`), § 466 (`NOR12018193`). Das Pfandrecht, seine Titel und die Erwerbungsart (§§ 447 bis 451) stehen in `ABGB.Pfandrecht`, der Pfandvertrag (§§ 1368 ff) in `ABGB.Pfandvertrag`. Die Weiterverpfändung (§§ 454, 455, 460), die gerichtliche Verwertung (§§ 461 bis 465) und die außergerichtliche Verwertung (§§ 460a, 466a bis 466c) stehen in den Modulen Afterpfand, PfandVerwertungGericht und PfandVerwertungAussergerichtlich desselben Pakets (nur im Text erwähnt, kein `import`). Dieses Modul behandelt nur das Verhältnis zwischen Pfandgläubiger und Pfandgeber vor der Verwertung.

Zitate:
* **§ 457 ABGB:** „Das Pfandrecht erstreckt sich auf alle zu dem freyen Eigenthume des Verpfänders gehörige Theile, auf Zuwachs und Zugehör des Pfandes, folglich auch auf die Früchte, in so lange sie noch nicht abgesondert oder bezogen sind. Wenn also ein Schuldner einem Gläubiger sein Gut, und einem andern später die Früchte desselben verpfändet; so ist die spätere Verpfändung nur in Rücksicht auf die schon abgesonderten und bezogenen Früchte wirksam.“
* **§ 458 ABGB:** „Wenn der Werth eines Pfandes durch Verschulden des Pfandgebers, oder wegen eines erst offenbar gewordenen Mangels der Sache zur Bedeckung der Schuld nicht mehr zureichend gefunden wird; so ist der Gläubiger berechtigt, von dem Pfandgeber ein anderes angemessenes Pfand zu fordern.“
* **§ 459 ABGB:** „Ohne Bewilligung des Pfandgebers darf der Gläubiger das Pfandstück nicht benützen; er muß es vielmehr genau bewahren, und, wenn es durch sein Verschulden in Verlust geräth, dafür haften. Geht es ohne sein Verschulden verloren, so verliert er deßwegen seine Forderung nicht.“
* **§ 466 ABGB:** „Hat der Schuldner während der Verpfändungszeit das Eigenthum der verpfändeten Sache auf einen Andern übertragen; so steht dem Gläubiger frey, erst sein persönliches Recht gegen den Schuldner, und dann seine volle Befriedigung an der verpfändeten Sache zu suchen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 457 (39 Treffer, die ersten zehn gelesen, **die übrigen 29 nicht gelesen**), § 458 (23 Treffer, die ersten zehn gelesen, **die übrigen 13 nicht gelesen**), § 459 (5 Treffer, alle gelesen), § 466 (23 Treffer, die ersten zehn gelesen, **die übrigen 13 nicht gelesen**). Nicht abgefragt: VwGH und VfGH. Gelesen wurden nur die Rechtssatztexte, nicht die Entscheidungen. Rechtssätze im Wortlaut:
* **§ 457, OGH RS0123736** (`ECLI:AT:OGH0002:2008:RS0123736`, 2 Ob 142/07g; 29. 5. 2008): »Zivilfrüchte, wie fällig werdende Mietzinse, werden von der Verpfändung der Hauptsache grundsätzlich nicht erfasst.« **RS0011424** (`ECLI:AT:OGH0002:1976:RS0011424`, 7 Ob 510/76 u. a.; zuletzt 29. 5. 2008): »Das Pfandrecht erstreckt sich auch auf die Zinsen der gepfändeten Forderung.« **RS0003455** (`ECLI:AT:OGH0002:1986:RS0003455`, 3 Ob 123/85 u. a.; zuletzt 6. 7. 2026): »Wenn dem Gläubiger für dieselbe Forderung mehrere Sicherheiten zustehen, haftet grundsätzlich jede Sicherheit für die ganze Forderung und der Gläubiger kann frei entscheiden, welche Sicherheit er zunächst in Anspruch nimmt oder ob er etwa mehrere Sicherheiten gleichzeitig durchsetzen will.« **RS0011419** (`ECLI:AT:OGH0002:1992:RS0011419`, 3 Ob 111/92, 10 Ob 27/13p; 23. 7. 2013): »Eine Pfandumwandlung tritt nur in den gesetzlich bestimmten Fällen ein.« Die übrigen sechs gelesenen Rechtssätze betreffen die Miteigentümer bei der Servitutsklage (RS0012106), die Simultanpfandgläubiger und ihren Rückgriff (RS0003469, RS0003647, RS0003559), die Nutzungen im Konkurs (RS0112604) und die Ausscheidung mangels Zubehöreigenschaft in der Zwangsversteigerung (RS0002757). Sie sind nicht modelliert.
* **§ 458, OGH RS0011434** (`ECLI:AT:OGH0002:1984:RS0011434`, 5 Ob 560/84 u. a.; zuletzt 29. 8. 2017): »Aus dieser Bestimmung ist unter der genannten Voraussetzung ein Anspruch des Pfandgläubigers auf Erhaltung der vertragsmäßigen Sicherheit einerseits und die Pflicht des Pfandgebers zur Unterlassung einer Verschlechterung der Pfandsache durch eigenes willkürliches Verhalten andererseits abzuleiten.« **RS0011436** (`ECLI:AT:OGH0002:1986:RS0011436`, 3 Ob 610/86 u. a.; zuletzt 11. 12. 2013): »Der Pfandgläubiger kann schädigende Einwirkungen eines Dritten auf das Pfand mit einer dinglichen Klage abwehren, weil der aus dem § 458 ABGB sich ergebende Unterlassungsanspruch nicht aus dem Schuldverhältnis, sondern dem dinglichen Pfandrecht entspringt, wobei die Klage, soweit Unterlassung und Wiederherstellung begehrt werden, auch gegen jeden Dritten gerichtet werden kann. Dieser Klage setzt aber Verschulden voraus.« **RS0113350** (`ECLI:AT:OGH0002:2000:RS0113350`, 8 Ob 254/99g u. a.; zuletzt 27. 6. 2006): »Während der Unterlassungsanspruch zur Abwehr drohender Pfandverschlechterung auch gegen den Dritten im Hinblick auf den Schutz absoluter Rechte gegen Eingriffe verschuldensunabhängig zusteht, gilt dies nicht für den Beseitigungsanspruch gegen den Dritten, der gutgläubig ein Bestandrecht an der Pfandsache erworben hat, […]« Die übrigen gelesenen Rechtssätze betreffen die Vermietung während der Zwangsversteigerung (RS0008346, RS0008355, RS0002700, RS0013507, RS0113349) und die Revisionsfragen (RS0119731, RS0115977). Sie sind nicht modelliert.
* **§ 459, OGH RS0011439** (`ECLI:AT:OGH0002:1988:RS0011439`, 2 Ob 508/88, 6 Ob 244/00a; 26. 4. 2001): »Gemäß § 459 letzter Satz ABGB verliert der Pfandgläubiger, wenn das Pfandgrundstück ohne sein Verschulden verloren geht, deswegen seine Forderung nicht. Diese Bestimmung gestattet jedoch keinen Umkehrschluß; auch bei Verschulden des Gläubigers am Verlust der Pfandsache geht nur das Pfandrecht ( nach Maßgabe des § 467 ABGB ) unter, nicht aber seine Forderung. Ersatzansprüche des Pfandgläubigers im Sinn des § 459 erster Satz ABGB können in diesem Fall nur zur Kompensation führen.« **RS0118187** (`ECLI:AT:OGH0002:2003:RS0118187`, 8 Ob 118/03s u. a.; 17. 10. 2013): »Der Pfandgläubiger ist nicht berechtigt, die Pfandsache eigenmächtig zu veräußern.« **RS0011441** (`ECLI:AT:OGH0002:1980:RS0011441`, 2 Ob 505/80; 26. 2. 1980): »Der Pfandgläubiger hat dem Pfandeigentümer auch den Verwahrungsort der Pfandsache bekanntzugeben.« **RS0011440** (`ECLI:AT:OGH0002:1971:RS0011440`, 7 Ob 191/70; 20. 1. 1971): »Untergang des Pfandrechtes durch einverständlichen Verkauf des Pfandes.« RS0153225 (6 Ob 138/25z; 20. 10. 2026) betrifft nach seinem Text das Superädifikat und § 469 Satz 5 (die Normenangabe „§ 459 Satz 5“ im RIS scheint einen anderen Paragraphen zu meinen) und ist nicht modelliert.
* **§ 466, OGH RS0003648** (`ECLI:AT:OGH0002:1985:RS0003648`, 1 Ob 647/85 u. a.; zuletzt 24. 6. 2010): »Bei einem durch Pfand gesicherten Darlehen (Lombardkredit) steht hinreichende Pfanddeckung der Inanspruchnahme der persönlichen Haftung des Schuldners nicht im Wege. Dem Gläubiger steht es frei, zuerst die persönliche Haftung und dann die Pfanddeckung oder beide Haftungen zugleich geltend zu machen.« **RS0011444** (`ECLI:AT:OGH0002:1951:RS0011444`, 1 Ob 827/51 u. a.; zuletzt 17. 12. 2025): »Die Pfandklage kann nicht gegenüber der persönlichen Klage als Minus aufgefasst werden.« **RS0011456** (`ECLI:AT:OGH0002:1984:RS0011456`, 6 Ob 721/84 u. a.; 10. 7. 2008): »Eine Klage muß nicht ausdrücklich als Hypothekarklage (Pfandklage) bezeichnet sein, um solche gewertet werden zu können.« RS0011307 (1 Ob 613/86, 5 Ob 164/99z; 16. 5. 2000) betrifft den Schutz des intabulierten Pfandgläubigers gegen den außerbücherlichen Erwerber, RS0011455, RS0106034, RS0064139, RS0117938, RS0005215 und RSP0000021 (Landesgericht St. Pölten) Fragen der Hypothekarklage im Grundbuch-, Konkurs- und Kostenrecht sowie des Mahnverfahrens. Sie sind nicht modelliert.

## Spannungen

### § 457: Der Wortlaut nimmt keine Früchte aus, die Rechtsprechung nimmt Zivilfrüchte grundsätzlich aus
**Art:** Einschränkung

**Wortlaut:** § 457 Satz 1 „[…] folglich auch auf die Früchte, in so lange sie noch nicht abgesondert oder bezogen sind.“ (`NOR12018184`). Der Wortlaut nennt keine Art von Früchten, die ausgenommen wäre.

**Rechtsprechung:** OGH RS0123736 (29. 5. 2008): »Zivilfrüchte, wie fällig werdende Mietzinse, werden von der Verpfändung der Hauptsache grundsätzlich nicht erfasst.« Ob und wie RS0011424 (das Pfandrecht erstrecke sich »auch auf die Zinsen der gepfändeten Forderung«) damit zusammenhängt, sagt keiner der beiden Texte; das Modell führt nur die Verpfändung der Hauptsache.

**Modell:** `pfandrechtErfasstFrucht` hat zwei Lesarten (`Lesart457`): `wortlaut` (jede nicht abgesonderte und nicht bezogene Frucht) und `rechtsprechung` (nur natürliche Früchte). Sie gehen genau dann auseinander, wenn eine nicht abgesonderte und nicht bezogene Zivilfrucht in Frage steht (`lesarten_457_weichen_ab_gdw`, `beispiel_mietzins`). Dass „grundsätzlich“ Ausnahmen zulässt, bildet das Modell nicht ab.

### § 458: Zwei Rechtssätze des OGH sagen Gegensätzliches darüber, ob die Unterlassungsklage gegen einen Dritten Verschulden voraussetzt
**Art:** Höchstgericht

**Wortlaut:** § 458 gibt dem Gläubiger nur das Recht, „von dem Pfandgeber ein anderes angemessenes Pfand zu fordern.“ (`NOR12018185`). Von einer Klage gegen Dritte spricht der Wortlaut nicht.

**Rechtsprechung:** OGH RS0011436 (11. 12. 2013): Der Pfandgläubiger kann schädigende Einwirkungen eines Dritten mit einer dinglichen Klage abwehren, wobei die Klage, »soweit Unterlassung und Wiederherstellung begehrt werden, auch gegen jeden Dritten gerichtet werden kann«; »Dieser Klage setzt aber Verschulden voraus.« OGH RS0113350 (27. 6. 2006): Der Unterlassungsanspruch gegen den Dritten stehe »verschuldensunabhängig« zu; das gelte nicht für den Beseitigungsanspruch gegen den Dritten, der gutgläubig ein Bestandrecht erworben habe.

**Modell:** `klageGegenDritten` hat zwei Lesarten (`Lesart458`): `verschuldenImmer` (RS0011436) und `unterlassungOhneVerschulden` (RS0113350). Sie gehen genau dann auseinander, wenn der Pfandgläubiger Unterlassung begehrt und der Dritte nicht schuldhaft handelt (`lesarten_458_weichen_ab_gdw`, `beispiel_dritter_ohne_verschulden`). Der Beseitigungsanspruch gegen den gutgläubigen Dritten ist in beiden Lesarten an das Verschulden gebunden; dass das Verschulden dort mit der Gutgläubigkeit gleichgesetzt wird, ist eine Vereinfachung des Modells. Welcher Rechtssatz die geltende Auffassung wiedergibt, sagt keiner der beiden Texte; das Modell entscheidet nicht. Die Entscheidungen hinter den Rechtssätzen wurden nicht gelesen.

### § 459: Der Wortlaut regelt den Verlust ohne Verschulden, die Rechtsprechung schließt den Umkehrschluss aus
**Art:** Einschränkung

**Wortlaut:** § 459 Satz 3 „Geht es ohne sein Verschulden verloren, so verliert er deßwegen seine Forderung nicht.“ (`NOR12018186`). Für den Verlust durch Verschulden des Gläubigers sagt Satz 2 nur, dass er „dafür haften“ muss; was mit der Forderung geschieht, sagt der Wortlaut nicht.

**Rechtsprechung:** OGH RS0011439 (26. 4. 2001): § 459 letzter Satz »gestattet jedoch keinen Umkehrschluß; auch bei Verschulden des Gläubigers am Verlust der Pfandsache geht nur das Pfandrecht ( nach Maßgabe des § 467 ABGB ) unter, nicht aber seine Forderung.«

**Modell:** `forderungBleibt` hat zwei Lesarten (`Lesart459`): `wortlaut` (nur beim Verlust ohne Verschulden steht fest, dass die Forderung bleibt; sonst keine Aussage) und `rechtsprechung` (die Forderung bleibt in beiden Fällen). Sie gehen genau dann auseinander, wenn die Sache durch Verschulden des Gläubigers verloren ging (`lesarten_459_weichen_ab_gdw`, `beispiel_verlust_mit_verschulden`).

### § 466: Der Wortlaut regelt die Wahl des Gläubigers nur nach Eigentumsübertragung, die Rechtsprechung nennt sie allgemein
**Art:** Ergänzung

**Wortlaut:** § 466 „Hat der Schuldner während der Verpfändungszeit das Eigenthum der verpfändeten Sache auf einen Andern übertragen; so steht dem Gläubiger frey, erst sein persönliches Recht gegen den Schuldner, und dann seine volle Befriedigung an der verpfändeten Sache zu suchen.“ (`NOR12018193`). Der Wortlaut regelt die Wahl nur für diesen Fall und nennt nur die Reihenfolge erst persönlich, dann Pfand.

**Rechtsprechung:** OGH RS0003648 (24. 6. 2010), zu einem durch Pfand gesicherten Darlehen (Lombardkredit): »Dem Gläubiger steht es frei, zuerst die persönliche Haftung und dann die Pfanddeckung oder beide Haftungen zugleich geltend zu machen.« RS0003455 (6. 7. 2026) sagt Entsprechendes für mehrere Sicherheiten (§ 457 als Normenangabe).

**Modell:** `zugriffFrei` hat zwei Lesarten (`Lesart466`): `wortlaut` (nur nach Eigentumsübertragung und nur die Reihenfolge erst persönlich, dann Pfand steht fest) und `rechtsprechung` (auch ohne Eigentumsübertragung, auch beide zugleich). Sie gehen genau dann auseinander, wenn beide Haftungen zugleich geltend gemacht werden oder wenn der Gläubiger ohne Eigentumsübertragung erst persönlich und dann am Pfand Befriedigung sucht (`lesarten_466_weichen_ab_gdw`, `beispiel_lombardkredit`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 457 „alle zu dem freyen Eigenthume des Verpfänders gehörige Theile“ und „Zuwachs und Zugehör des Pfandes“ stehen nebeneinander; ob Zuwachs und Zugehör auch dann erfasst sind, wenn sie nicht zum freien Eigentum des Verpfänders gehören, sagt der Wortlaut nicht. Das Modell verknüpft beide mit „oder“ (`erstrecktSichAuf`).
* § 457 Satz 2 „so ist die spätere Verpfändung nur in Rücksicht auf die schon abgesonderten und bezogenen Früchte wirksam“ lässt offen, was gilt, wenn Früchte abgesondert, aber noch nicht bezogen sind (oder umgekehrt); der Wortlaut des Satzes 1 („abgesondert oder bezogen“) nimmt beides aus. Das Modell lässt beides genügen (`spaetereVerpfaendungWirksam`).
* § 458 „durch Verschulden des Pfandgebers, oder wegen eines erst offenbar gewordenen Mangels der Sache“ zählt zwei Gründe auf; das Modell verknüpft sie mit „oder“ und verlangt zusätzlich, dass der Wert nicht mehr zureicht (`ersatzpfandFordern`).
* § 458 sagt nicht, was gilt, wenn der Pfandgeber kein anderes Pfand stellt; das Modell führt nur den Anspruch.
* § 459 „Ohne Bewilligung des Pfandgebers darf der Gläubiger das Pfandstück nicht benützen“ spricht vom Pfandstück; ob auch bei unbeweglichen Sachen gilt, sagt der Wortlaut nicht (RS0011439 spricht vom „Pfandgrundstück“). Das Modell führt das Benützungsverbot allgemein (`benuetzungZulaessig`).
* § 459 „genau bewahren“ legt keinen Sorgfaltsmaßstab fest; das Modell führt die Haftung nur als Verschulden des Gläubigers (`haftetFuerVerlust`).
* § 466 „seine volle Befriedigung an der verpfändeten Sache“ sagt nicht, ob die Haftung der Sache auf ihren Wert beschränkt ist; das Modell führt die Reihenfolge, nicht den Umfang.

## Befunde

* **Umfang (`erstreckt_sich_auf_zugehoer`, `nicht_abgesonderte_frucht_erfasst`, `frucht_entweder_erste_oder_spaetere`, `lesarten_457_weichen_ab_gdw`, `beispiel_mietzins`):** Das Pfandrecht erfasst die Früchte, solange sie nicht abgesondert und nicht bezogen sind; die spätere Verpfändung der Früchte wirkt nur für abgesonderte oder bezogene Früchte.
* **Unzureichendes Pfand (`ohne_wertminderung_kein_ersatzpfand`, `ersatzpfand_gdw`, `lesarten_458_weichen_ab_gdw`, `beispiel_ersatzpfand`):** Der Gläubiger kann ein anderes Pfand fordern, wenn der Wert nicht mehr zureicht und der Pfandgeber schuld ist oder ein Mangel erst offenbar wurde.
* **Pflichten des Gläubigers (`ohne_bewilligung_keine_benuetzung`, `haftung_nur_bei_verschulden`, `verlusthaftung_gdw`, `lesarten_459_weichen_ab_gdw`, `beispiel_verlust_mit_verschulden`):** Ohne Bewilligung darf der Gläubiger das Pfand nicht benützen; geht es durch sein Verschulden verloren, haftet er; ohne sein Verschulden bleibt die Forderung.
* **Befriedigungsweg (`lesarten_466_weichen_ab_gdw`, `pfandklage_kein_minus`, `beispiel_lombardkredit`):** Nach Eigentumsübertragung kann der Gläubiger erst persönlich und dann am Pfand Befriedigung suchen; nach der Rechtsprechung gilt das allgemein, auch gleichzeitig; die Pfandklage ist kein Minus zur persönlichen Klage.

**Annahmen:** Tatsachen (abgesondert, bezogen, Zuwachs, Wertminderung, Verschulden, Mangel, Bewilligung, Verlust, Eigentumsübertragung, Reihenfolge) sind Pflichtfelder ohne Voreinstellung; es gibt keine Wertung in diesem Modul. Ergebnisse sind `Bool` oder `Option Bool` (`none`: keine Aussage der Lesart).

## Nicht modelliert

Die Umwandlung des Pfandes (RS0011419), die Simultanpfandgläubiger und ihr Rückgriff (RS0003469, RS0003647, RS0003559), die Nutzungen im Konkurs (RS0112604), die Devastationsklage und die Vermietung im Zwangsversteigerungsverfahren (RS0008346 und andere), die Höhe des Ersatzpfandes („angemessen“), die Bekanntgabe des Verwahrungsorts (RS0011441), der Untergang des Pfandrechts nach § 467 (RS0011440), die eigenmächtige Veräußerung (RS0118187; zur außergerichtlichen Verwertung nach §§ 466a ff siehe das Modul PfandVerwertungAussergerichtlich), die Hypothekarklage im Einzelnen (RS0011455, RS0011456, RS0005215, RSP0000021) und die Kostenfolgen (RS0117938).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 457, 458, 459, 466 ABGB, OGH RS0123736, RS0011436, RS0113350, RS0011439, RS0003648 | `lesarten_457_weichen_ab_gdw`, `ersatzpfand_gdw`, `lesarten_458_weichen_ab_gdw`, `lesarten_459_weichen_ab_gdw`, `lesarten_466_weichen_ab_gdw`, `pfandklage_kein_minus`

namespace AustrianLawLean.ABGB.PfandRechteGlaeubiger

/-! ## § 457: Umfang des Pfandrechts -/

/-- § 457 Satz 1: Das Pfandrecht erstreckt sich auf die zum freien Eigentum des Verpfänders gehörigen Teile (`zumFreienEigentum`) und auf Zuwachs und Zugehör (`zuwachsOderZugehoer`). -/
def erstrecktSichAuf (zumFreienEigentum zuwachsOderZugehoer : Bool) : Bool :=
  zumFreienEigentum || zuwachsOderZugehoer

/-- **Befund (§ 457):** Zuwachs und Zugehör sind vom Pfandrecht erfasst, auch wenn sie nicht zum freien Eigentum des Verpfänders gehören (Annahme, siehe Wortlautfragen). -/
theorem erstreckt_sich_auf_zugehoer (f : Bool) : erstrecktSichAuf f true = true := by
  simp [erstrecktSichAuf]

/-- **Befund (§ 457):** Was weder zum freien Eigentum gehört noch Zuwachs oder Zugehör ist, ist nicht erfasst. -/
theorem fremde_sache_nicht_erfasst : erstrecktSichAuf false false = false := rfl

/-- Die Lesarten zu § 457 (siehe Spannung im Dateikopf). -/
inductive Lesart457 where
  /-- Wortlaut: Jede nicht abgesonderte und nicht bezogene Frucht ist erfasst. -/
  | wortlaut
  /-- Rechtsprechung (RS0123736): Zivilfrüchte sind grundsätzlich nicht erfasst. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Art der Frucht. -/
inductive Fruchtart where
  /-- Natürliche Frucht (zum Beispiel Obst, Getreide). -/
  | natuerlich
  /-- Zivilfrucht (zum Beispiel fällig werdende Mietzinse). -/
  | zivil
  deriving DecidableEq, Repr

/-- § 457 Satz 1: Erfasst das Pfandrecht die Frucht? „in so lange sie noch nicht abgesondert oder bezogen sind“ (`abgesondert`, `bezogen`); nach der Rechtsprechung nur natürliche Früchte. -/
def pfandrechtErfasstFrucht (l : Lesart457) (art : Fruchtart) (abgesondert bezogen : Bool) : Bool :=
  let ungetrennt := !abgesondert && !bezogen
  match l with
  | .wortlaut => ungetrennt
  | .rechtsprechung => ungetrennt && decide (art = .natuerlich)

/-- **Befund (§ 457):** Abgesonderte oder bezogene Früchte sind vom Pfandrecht der Hauptsache nicht mehr erfasst, in beiden Lesarten. -/
theorem nicht_abgesonderte_frucht_erfasst (l : Lesart457) (art : Fruchtart) (a b : Bool) :
    pfandrechtErfasstFrucht l art a b = true → a = false ∧ b = false := by
  cases l <;> cases art <;> cases a <;> cases b <;> simp [pfandrechtErfasstFrucht]

/-- **Befund (§ 457 Satz 2):** Die spätere Verpfändung der Früchte an einen anderen Gläubiger ist wirksam, soweit die frühere Verpfändung der Hauptsache die Früchte nicht erfasst. -/
def spaetereVerpfaendungWirksam (l : Lesart457) (art : Fruchtart) (abgesondert bezogen : Bool) : Bool :=
  !pfandrechtErfasstFrucht l art abgesondert bezogen

/-- **Befund (§ 457):** Jede Frucht gehört entweder zum früheren Pfandrecht oder die spätere Verpfändung ist für sie wirksam, nie beides, nie keines. -/
theorem frucht_entweder_erste_oder_spaetere (l : Lesart457) (art : Fruchtart) (a b : Bool) :
    pfandrechtErfasstFrucht l art a b ≠ spaetereVerpfaendungWirksam l art a b := by
  cases l <;> cases art <;> cases a <;> cases b <;> simp [pfandrechtErfasstFrucht, spaetereVerpfaendungWirksam]

/-- **Befund (§ 457 Satz 2, Wortlaut):** Nach dem Wortlaut ist die spätere Verpfändung genau für abgesonderte oder bezogene Früchte wirksam. -/
theorem spaetere_wirksam_wortlaut_gdw (art : Fruchtart) (a b : Bool) :
    spaetereVerpfaendungWirksam .wortlaut art a b = true ↔ (a = true ∨ b = true) := by
  cases art <;> cases a <;> cases b <;> simp [spaetereVerpfaendungWirksam, pfandrechtErfasstFrucht]

/-- **Befund (§ 457, Spannung):** Die beiden Lesarten weichen genau dann ab, wenn eine nicht abgesonderte und nicht bezogene Zivilfrucht in Frage steht. -/
theorem lesarten_457_weichen_ab_gdw (art : Fruchtart) (a b : Bool) :
    pfandrechtErfasstFrucht .wortlaut art a b ≠ pfandrechtErfasstFrucht .rechtsprechung art a b ↔
      (art = .zivil ∧ a = false ∧ b = false) := by
  cases art <;> cases a <;> cases b <;> simp [pfandrechtErfasstFrucht]

/-- Nicht-Leerheit: Ein noch nicht bezogener Mietzins (Zivilfrucht) ist nach dem Wortlaut erfasst, nach RS0123736 nicht; Obst am Baum ist in beiden Lesarten erfasst, abgeerntetes Obst in keiner. -/
theorem beispiel_mietzins :
    pfandrechtErfasstFrucht .wortlaut .zivil false false = true ∧
    pfandrechtErfasstFrucht .rechtsprechung .zivil false false = false ∧
    pfandrechtErfasstFrucht .wortlaut .natuerlich false false = true ∧
    pfandrechtErfasstFrucht .rechtsprechung .natuerlich false false = true ∧
    pfandrechtErfasstFrucht .wortlaut .natuerlich true false = false := by
  decide

/-! ## § 458: Unzureichendes Pfand -/

/-- § 458: Kann der Gläubiger ein anderes angemessenes Pfand fordern? Der Wert reicht zur Deckung der Schuld nicht mehr (`wertReichtNichtMehr`) durch Verschulden des Pfandgebers (`verschuldenPfandgeber`) oder wegen eines erst offenbar gewordenen Mangels (`mangelErstOffenbar`). -/
def ersatzpfandFordern (wertReichtNichtMehr verschuldenPfandgeber mangelErstOffenbar : Bool) : Bool :=
  wertReichtNichtMehr && (verschuldenPfandgeber || mangelErstOffenbar)

/-- **Befund (§ 458):** Reicht der Wert noch, gibt es kein Ersatzpfand, auch bei Verschulden. -/
theorem ohne_wertminderung_kein_ersatzpfand (v m : Bool) : ersatzpfandFordern false v m = false := by
  simp [ersatzpfandFordern]

/-- **Befund (§ 458):** Der Anspruch besteht genau dann, wenn der Wert nicht mehr reicht und Verschulden oder ein erst offenbar gewordener Mangel vorliegt. -/
theorem ersatzpfand_gdw (w v m : Bool) :
    ersatzpfandFordern w v m = true ↔ (w = true ∧ (v = true ∨ m = true)) := by
  cases w <;> cases v <;> cases m <;> simp [ersatzpfandFordern]

/-- Nicht-Leerheit: Anspruch bei Verschulden, bei offenbar gewordenem Mangel, nicht bei bloßer Wertminderung ohne beides. -/
theorem beispiel_ersatzpfand :
    ersatzpfandFordern true true false = true ∧ ersatzpfandFordern true false true = true ∧
    ersatzpfandFordern true false false = false := by
  decide

/-- Die Lesarten zu § 458 (siehe Spannung im Dateikopf). -/
inductive Lesart458 where
  /-- RS0011436: Die dingliche Klage gegen den Dritten setzt Verschulden voraus. -/
  | verschuldenImmer
  /-- RS0113350: Der Unterlassungsanspruch gegen den Dritten besteht verschuldensunabhängig. -/
  | unterlassungOhneVerschulden
  deriving DecidableEq, Repr

/-- Was der Pfandgläubiger vom Dritten begehrt. -/
inductive Klageziel where
  /-- Unterlassung der Pfandverschlechterung. -/
  | unterlassung
  /-- Beseitigung oder Wiederherstellung. -/
  | beseitigung
  deriving DecidableEq, Repr

/-- Ist die dingliche Klage des Pfandgläubigers gegen einen Dritten begründet? `verschuldenDritter`: Der Dritte handelt schuldhaft (bei der Beseitigung: nicht gutgläubig, vereinfacht). -/
def klageGegenDritten (l : Lesart458) (ziel : Klageziel) (verschuldenDritter : Bool) : Bool :=
  match l, ziel with
  | .verschuldenImmer, _ => verschuldenDritter
  | .unterlassungOhneVerschulden, .unterlassung => true
  | .unterlassungOhneVerschulden, .beseitigung => verschuldenDritter

/-- **Befund (§ 458, Spannung):** Die beiden Lesarten weichen genau dann ab, wenn Unterlassung begehrt wird und der Dritte nicht schuldhaft handelt. -/
theorem lesarten_458_weichen_ab_gdw (ziel : Klageziel) (v : Bool) :
    klageGegenDritten .verschuldenImmer ziel v ≠ klageGegenDritten .unterlassungOhneVerschulden ziel v ↔
      (ziel = .unterlassung ∧ v = false) := by
  cases ziel <;> cases v <;> simp [klageGegenDritten]

/-- Nicht-Leerheit: Der Dritte, der ohne Verschulden die Pfandsache beeinträchtigt, wird nach RS0011436 nicht, nach RS0113350 auf Unterlassung in Anspruch genommen; auf Beseitigung in keiner Lesart. -/
theorem beispiel_dritter_ohne_verschulden :
    klageGegenDritten .verschuldenImmer .unterlassung false = false ∧
    klageGegenDritten .unterlassungOhneVerschulden .unterlassung false = true ∧
    klageGegenDritten .unterlassungOhneVerschulden .beseitigung false = false := by
  decide

/-! ## § 459: Pflichten des Pfandgläubigers vor der Verwertung -/

/-- § 459 Satz 1: Darf der Gläubiger das Pfandstück benützen? Nur mit Bewilligung des Pfandgebers. -/
def benuetzungZulaessig (bewilligungPfandgeber : Bool) : Bool :=
  bewilligungPfandgeber

/-- **Befund (§ 459):** Ohne Bewilligung des Pfandgebers ist die Benützung unzulässig. -/
theorem ohne_bewilligung_keine_benuetzung : benuetzungZulaessig false = false := rfl

/-- § 459 Satz 2: Haftet der Gläubiger für den Verlust? Wenn das Pfand in Verlust geriet (`verloren`) und er schuld ist (`verschuldenGlaeubiger`). -/
def haftetFuerVerlust (verloren verschuldenGlaeubiger : Bool) : Bool :=
  verloren && verschuldenGlaeubiger

/-- **Befund (§ 459):** Ohne Verschulden haftet der Gläubiger nicht für den Verlust. -/
theorem haftung_nur_bei_verschulden (v : Bool) : haftetFuerVerlust v false = false := by
  simp [haftetFuerVerlust]

/-- **Befund (§ 459):** Der Gläubiger haftet genau dann, wenn das Pfand verloren ging und er schuld ist. -/
theorem verlusthaftung_gdw (v s : Bool) : haftetFuerVerlust v s = true ↔ (v = true ∧ s = true) := by
  cases v <;> cases s <;> simp [haftetFuerVerlust]

/-- Die Lesarten zu § 459 (siehe Spannung im Dateikopf). -/
inductive Lesart459 where
  /-- Wortlaut: Nur der Verlust ohne Verschulden lässt die Forderung bestehen; sonst keine Aussage. -/
  | wortlaut
  /-- Rechtsprechung (RS0011439): kein Umkehrschluss, die Forderung bleibt auch bei Verschulden. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 459 Satz 3: Bleibt die Forderung bestehen, wenn das Pfand verloren ging? `none`: keine Aussage der Lesart. -/
def forderungBleibt (l : Lesart459) (verloren verschuldenGlaeubiger : Bool) : Option Bool :=
  if verloren then
    (match l with
     | .wortlaut => if verschuldenGlaeubiger then none else some true
     | .rechtsprechung => some true)
  else none

/-- **Befund (§ 459, Spannung):** Die beiden Lesarten weichen genau dann ab, wenn das Pfand durch Verschulden des Gläubigers verloren ging. -/
theorem lesarten_459_weichen_ab_gdw (v s : Bool) :
    forderungBleibt .wortlaut v s ≠ forderungBleibt .rechtsprechung v s ↔ (v = true ∧ s = true) := by
  cases v <;> cases s <;> simp [forderungBleibt]

/-- Nicht-Leerheit: Beim Verlust ohne Verschulden bleibt die Forderung in beiden Lesarten; mit Verschulden nur nach der Rechtsprechung; ohne Verlust gibt es keine Aussage. -/
theorem beispiel_verlust_mit_verschulden :
    forderungBleibt .wortlaut true false = some true ∧ forderungBleibt .rechtsprechung true false = some true ∧
    forderungBleibt .wortlaut true true = none ∧ forderungBleibt .rechtsprechung true true = some true ∧
    forderungBleibt .rechtsprechung false false = none := by
  decide

/-! ## § 466: Befriedigungsweg -/

/-- Die Lesarten zu § 466 (siehe Spannung im Dateikopf). -/
inductive Lesart466 where
  /-- Wortlaut: nur nach Eigentumsübertragung, nur erst persönlich, dann Pfand. -/
  | wortlaut
  /-- Rechtsprechung (RS0003648): allgemein frei, auch beide Haftungen zugleich. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Wie der Gläubiger Befriedigung sucht. -/
inductive Zugriff where
  /-- Erst die persönliche Haftung, dann das Pfand. -/
  | persoenlichDannPfand
  /-- Beide Haftungen zugleich. -/
  | beidesZugleich
  deriving DecidableEq, Repr

/-- § 466: Steht dem Gläubiger der Zugriff frei? `eigentumUebertragen`: Der Schuldner hat während der Verpfändungszeit das Eigentum der Sache auf einen anderen übertragen. -/
def zugriffFrei (l : Lesart466) (eigentumUebertragen : Bool) (z : Zugriff) : Bool :=
  match l, z with
  | .wortlaut, .persoenlichDannPfand => eigentumUebertragen
  | .wortlaut, .beidesZugleich => false
  | .rechtsprechung, _ => true

/-- **Befund (§ 466, Spannung):** Die beiden Lesarten weichen genau dann ab, wenn beide Haftungen zugleich geltend gemacht werden oder wenn der Gläubiger ohne Eigentumsübertragung erst persönlich und dann am Pfand Befriedigung sucht. -/
theorem lesarten_466_weichen_ab_gdw (e : Bool) (z : Zugriff) :
    zugriffFrei .wortlaut e z ≠ zugriffFrei .rechtsprechung e z ↔
      (z = .beidesZugleich ∨ (z = .persoenlichDannPfand ∧ e = false)) := by
  cases e <;> cases z <;> simp [zugriffFrei]

/-- Nicht-Leerheit: Beim Lombardkredit ohne Eigentumsübertragung ist beides zugleich nach der Rechtsprechung frei, nach dem Wortlaut nicht. -/
theorem beispiel_lombardkredit :
    zugriffFrei .wortlaut false .beidesZugleich = false ∧ zugriffFrei .rechtsprechung false .beidesZugleich = true ∧
    zugriffFrei .wortlaut true .persoenlichDannPfand = true ∧ zugriffFrei .wortlaut false .persoenlichDannPfand = false := by
  decide

/-- Art der Klage des Pfandgläubigers. -/
inductive Klageart where
  /-- Persönliche Klage gegen den Schuldner auf Zahlung. -/
  | persoenlich
  /-- Pfandklage (Hypothekarklage) auf Befriedigung aus dem Pfand. -/
  | pfand
  deriving DecidableEq, Repr

/-- RS0011444: Kann auf die begehrte Klageart ein anderer Zuspruch gestützt werden? Nur der gleichen Art; die Pfandklage ist kein Minus zur persönlichen Klage. -/
def zuspruchMoeglich (begehrt zugesprochen : Klageart) : Bool :=
  decide (begehrt = zugesprochen)

/-- **Befund (RS0011444):** Die Pfandklage ist gegenüber der persönlichen Klage kein Minus: Auf die persönliche Klage kann kein Pfandzuspruch ergehen. -/
theorem pfandklage_kein_minus : zuspruchMoeglich .persoenlich .pfand = false := rfl

end AustrianLawLean.ABGB.PfandRechteGlaeubiger
