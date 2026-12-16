import AustrianLawLean.Grundlagen.Wertung

/-!
# Zahlung: Erlöschen, Annahmezwang, Leistung an Zahlungs Statt, Teilzahlung und Tilgungsreihenfolge (§§ 1411 bis 1416 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1411 (`NOR12019157`, Überschrift „Aufhebung der Rechte und Verbindlichkeiten“), § 1412 (`NOR12019158`, „Durch die Zahlung“), § 1413 (`NOR12019159`, „Wie die Zahlung zu leisten“), § 1414 (`NOR12019160`), § 1415 (`NOR12019161`), § 1416 (`NOR12019162`). Die Aufrechnung (§ 1438 ff) und den Erfüllungsort und die Erfüllungszeit behandelt dieses Paket nicht (siehe Modul ABGB.ErfuellungZeitOrt). Die Zession zahlungshalber und an Zahlungs Statt steht im Modul ABGB.ZessionHaftung nur als Hinweis.

Zitate:
* **§ 1411 ABGB:** „Rechte und Verbindlichkeiten stehen in einem solchen Zusammenhange, daß mit Erlöschung des Rechtes die Verbindlichkeit, und mit Erlöschung der letzteren das Recht aufgehoben wird.“
* **§ 1412 ABGB:** „Die Verbindlichkeit wird vorzüglich durch die Zahlung, das ist, durch die Leistung dessen, was man zu leisten schuldig ist, aufgelöset“ (der Klammerverweis auf § 469 steht im RIS-Text).
* **§ 1413 ABGB:** „Gegen seinen Willen kann weder der Gläubiger gezwungen werden, etwas anderes anzunehmen, als er zu fordern hat, noch der Schuldner, etwas anders zu leisten, als er zu leisten verbunden ist. Dieses gilt auch von der Zeit, dem Orte und der Art, die Verbindlichkeit zu erfüllen.“
* **§ 1414 ABGB:** „Wird, weil der Gläubiger und der Schuldner einverstanden sind, oder weil die Zahlung selbst unmöglich ist, etwas anderes an Zahlungs Statt gegeben; so ist die Handlung als ein entgeldliches Geschäft zu betrachten.“
* **§ 1415 ABGB:** „Der Gläubiger ist nicht schuldig, die Zahlung einer Schuldpost theilweise, oder auf Abschlag anzunehmen. Sind aber verschiedene Posten zu zahlen; so wird diejenige für abgetragen gehalten, welche der Schuldner, mit Einwilligung des Gläubigers tilgen zu wollen, sich ausdrücklich erkläret hat.“
* **§ 1416 ABGB:** „Wird die Willensmeinung des Schuldners bezweifelt, oder von dem Gläubiger widersprochen; so sollen zuerst die Zinsen, dann das Capital, von mehreren Capitalien aber dasjenige, welches schon eingefordert, oder wenigstens fällig ist, und nach diesem dasjenige, welches schuldig zu bleiben dem Schuldner am meisten beschwerlich fällt, abgerechnet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §1412" --text --anzahl 10`: 44 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1413: 34 Treffer, zu § 1414: 32 Treffer, zu § 1415: 48 Treffer, zu § 1416: 92 Treffer, jeweils die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1411: 6 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0033232** (`ECLI:AT:OGH0002:1989:RS0033232`, 4 Ob 555/89 und weitere, zuletzt 2 Ob 58/25f): Aus dem Wortlaut gehe klar hervor, dass das Gesetz den Erfüllungswillen zur Herbeiführung der Erfüllungswirkung nicht voraussetzt (»reale Leistungsbewirkung«). **RS0033273** (`ECLI:AT:OGH0002:1977:RS0033273`, zuletzt 3 Ob 16/25m): Die Erfüllung sei kein Rechtsgeschäft. **RS0033219** (`ECLI:AT:OGH0002:1968:RS0033219`, zuletzt 3 Ob 16/25m): Die Zahlung sei kein Vertrag; Tilgung trete auch gegen den Willen des Gläubigers ein, wenn er die Annahme verweigert, aber über das Geleistete verfügt.
* **OGH RS0112195** (`ECLI:AT:OGH0002:1999:RS0112195`, 2 Ob 188/99g, zuletzt 4 Ob 88/25g): »Die Schuld erlischt - trotz Vorbehalts der Rückforderung - durch die Zahlung.« **RS0017726** (`ECLI:AT:OGH0002:1978:RS0017726`, zuletzt 2 Ob 12/10v): Die Rücküberweisung eines vertragsgemäß auf ein bekanntgegebenes Bankkonto gezahlten Betrages ändere am endgültigen Erlöschen der Verbindlichkeit nichts. **RS0107954** (`ECLI:AT:OGH0002:1997:RS0107954`, zuletzt 5 Ob 140/22g): Eine anfechtbare Zahlung sei eine bloße Scheinzahlung; der Empfänger sei zur Zurückweisung berechtigt. **RS0126681** (`ECLI:AT:OGH0002:2011:RS0126681`, zuletzt 6 Ob 114/17h): Die Zurückweisung setze eine einseitige empfangsbedürftige Willenserklärung voraus, die unverzüglich abzugeben sei. Nicht modelliert.
* **OGH RS0033335** (`ECLI:AT:OGH0002:1957:RS0033335`, 3 Ob 266/57 bis 2 Ob 58/25f): »Der Unterhaltsberechtigte kann sich dann, wenn ihm zur Hereinbringung künftiger Unterhaltsleistungen die Exekution bewilligt worden ist, nicht auf § 1413 ABGB berufen, sondern muß eine vorzeitige Zahlung annehmen.« Siehe Spannungen.
* **OGH RS0033307** (`ECLI:AT:OGH0002:1968:RS0033307`, 5 Ob 262/67 bis 3 Ob 82/14a): Die Ablehnung der Annahme einer vorzeitig, nicht am gehörigen Ort oder nur teilweise geleisteten Schuld könne nur uneingeschränkt erfolgen; der Vorbehalt, später über das Geleistete verfügen zu wollen, sei Annahme. **RS0126682** (`ECLI:AT:OGH0002:2011:RS0126682`, 2 Ob 12/10v): Auch eine mit Einverständnis des Schuldners erfolgte Zahlung eines Dritten müsse der Gläubiger nicht annehmen, wenn er nach § 1413 zur Zurückweisung berechtigt ist. **RS0017592** (`ECLI:AT:OGH0002:1994:RS0017592`, zuletzt 4 Ob 173/24f): Die Fälligkeit des Entgelts sei mit der ordnungsgemäßen Rechnungslegung verknüpft, wo die Ermittlung des Anspruchs eine genaue Abrechnung voraussetzt. Nicht modelliert.
* **OGH RS0111140** (`ECLI:AT:OGH0002:1998:RS0111140`, 1 Ob 183/98p und weitere, zuletzt 6 Ob 212/24f): Die Leistung an Zahlungs Statt sei die mit Willen beider Parteien anstelle der ursprünglichen Leistung tretende Erfüllungshandlung; »Das Schuldverhältnis erlischt durch die Hingabe und Übernahme des Ersatzgegenstands (auch einer Forderung)«. **RS0033217** (`ECLI:AT:OGH0002:1994:RS0033217`, zuletzt 6 Ob 212/24f): Die Abtretung einer Forderung an Zahlungs Statt bewirke das Erlöschen der ursprünglichen Forderung; sie lebe nur bei Aufhebung des Abtretungsvertrages wieder auf. **RS0018622** (`ECLI:AT:OGH0002:1978:RS0018622`, zuletzt 5 Ob 142/12m): Haften der an Zahlungsstatt übergebenen Sache Mängel an, könne der Gläubiger Gewährleistung begehren; die ursprüngliche Forderung lebe nur bei Wandlung wieder auf. Siehe Spannungen.
* **OGH RS0032572** (`ECLI:AT:OGH0002:1962:RS0032572`, 7 Ob 275/62 und weitere, zuletzt 8 Ob 48/12k): »Die Zession erfolgt im Zweifel zahlungshalber.« **RS0032766** (`ECLI:AT:OGH0002:1953:RS0032766`, zuletzt 3 Ob 246/09m): Bei der Zession zahlungshalber sei der Rückgriff auf die ursprüngliche Schuld zulässig und die ursprüngliche Forderung nur bis zu einem vergeblichen Eintreibungsversuch gestundet. **RS0033247** (`ECLI:AT:OGH0002:1969:RS0033247`, zuletzt 8 Ob 79/12v): Gehe die Möglichkeit ab, den Parteiwillen zu erforschen, ob die Hingabe an Zahlungsstatt, zahlungshalber oder nur zur Sicherung geschah, könne nicht von einem entgeltlichen Geschäft durch Hingabe an Zahlungsstatt ausgegangen werden. **RS0038664** (`ECLI:AT:OGH0002:1979:RS0038664`, zuletzt 10 Ob 31/15d): Die Erbringung von Buchgeld sei, wo Bargeld geschuldet ist, eine Leistung an Zahlungsstatt, mit der der Gläubiger einverstanden sein müsse. **RS0017669** (`ECLI:AT:OGH0002:1992:RS0017669`, zuletzt 5 Ob 139/22k): Zur Lösungsbefugnis im Unterschied zur Leistung an Zahlungs Statt. Nicht modelliert.
* **OGH RS0033286** (`ECLI:AT:OGH0002:1976:RS0033286`, 3 Ob 549/76 und weitere, zuletzt 3 Ob 179/19y): »Die durch die Einklagung bewirkte Selbständigkeit des eingeklagten Forderungsteiles zeigt sich vor allem darin, dass der Gläubiger dessen Bezahlung annehmen muss, während der Schuldner doch sonst (§ 1415 ABGB) zur Teilzahlung nicht berechtigt ist.« Siehe Spannungen.
* **OGH RS0034703** (`ECLI:AT:OGH0002:1995:RS0034703`, 2 Ob 502/95 und weitere, zuletzt 7 Ob 54/24b): »Sofern Schuldner und Gläubiger keine Vereinbarung getroffen haben, welche von mehreren Schuldposten getilgt werden soll, gilt jene Schuld als abgetragen, die der Schuldner bezeichnet, es sei denn, der Gläubiger würde dagegen Widerspruch erheben. Die Erklärung des Schuldners kann ausdrücklich oder auch schlüssig erfolgen.« **RS0033251** (`ECLI:AT:OGH0002:1976:RS0033251`, zuletzt 5 Ob 41/19v): Die Zahlungswidmung führe die Tilgung herbei, sei aber auflösend bedingt: Sie werde unwirksam, wenn der Gläubiger widerspricht; einigen sich beide nicht, trete nach § 1416 die gesetzliche Reihenfolge ein. Siehe Spannungen.
* **OGH RS0105482** (`ECLI:AT:OGH0002:1996:RS0105482`, 3 Ob 2004/96v und weitere, zuletzt 9 Ob 4/23p): Zinsen stellten selbständige Schuldposten dar; bei Widerspruch gegen die Widmung sei zu tilgen: die Zinsen des zuerst fällig gewordenen Kapitals, dann dieses Kapital, dann die Zinsen des nächsten Kapitals, dann dieses und so weiter. **RS0033531** (`ECLI:AT:OGH0002:1962:RS0033531`, zuletzt 3 Ob 179/19y): Eine Forderung mit Exekutionstitel gelte als dem Schuldner im Sinne des § 1416 beschwerlicher. **RS0003228** (`ECLI:AT:OGH0002:1974:RS0003228`, zuletzt 17 Ob 2/26g): Bei Unzulänglichkeit des Betrages seien zuerst die Zinsen zu berücksichtigen. Siehe Spannungen.
* **OGH RS0119629** (`ECLI:AT:OGH0002:2005:RS0119629`, 10 Ob 84/04g, zuletzt 1 Ob 53/26i) und **RS0033300** (`ECLI:AT:OGH0002:1981:RS0033300`, zuletzt 1 Ob 53/26i): Bei der Aufrechnung mit mehreren Forderungen gelte die gesetzliche Tilgungsreihenfolge, wenn der Aufrechnende keine Wahl getroffen hat. **RS0033451** (`ECLI:AT:OGH0002:1956:RS0033451`, zuletzt 10 Ob 38/25y): Bei einer Geschäftsverbindung bildeten alle Posten ein Ganzes. **RS0115761** (`ECLI:AT:OGH0002:2001:RS0115761`, zuletzt 3 Ob 73/23s): Bei mehreren fälligen, noch nicht eingeforderten Forderungen für laufendes Entgelt entscheide die frühere Fälligkeit. **RS0121589** (`ECLI:AT:OGH0002:2006:RS0121589`, zuletzt 17 Ob 2/26g): Die Reihenfolge des § 1416 gelte nicht analog für Zahlungen im Weg der Einlösung aus einer Sachhaftung. Nicht modelliert.
* **OGH RS0014014** (`ECLI:AT:OGH0002:1975:RS0014014`, 1 Ob 303/75 bis 5 Ob 212/10b): Zur Beseitigung eines gegenseitig verbindlichen Vertrages bedürfe es einer Auflösungsvereinbarung. **RS0011363** (`ECLI:AT:OGH0002:1978:RS0011363`, 5 Ob 12/78): Bei Aufhebung eines Kaufvertrages über eine Liegenschaft werde dieser in seinen obligatorischen Wirkungen beseitigt, die Eigentumsübertragung bedürfe aber des sachenrechtlichen Verfügungsaktes. Nicht modelliert.

## Spannungen

### Der Annahmezwang gilt nicht für die vorzeitige Zahlung bei bewilligter Unterhaltsexekution
**Art:** Einschränkung

**Wortlaut:** § 1413 „Gegen seinen Willen kann weder der Gläubiger gezwungen werden, etwas anderes anzunehmen, als er zu fordern hat, noch der Schuldner, etwas anders zu leisten, als er zu leisten verbunden ist. Dieses gilt auch von der Zeit, dem Orte und der Art, die Verbindlichkeit zu erfüllen.“ (`NOR12019159`): Der Wortlaut kennt keine Ausnahme.

**Rechtsprechung:** OGH RS0033335 (`ECLI:AT:OGH0002:1957:RS0033335`): Der Unterhaltsberechtigte könne sich, wenn ihm die Exekution zur Hereinbringung künftiger Unterhaltsleistungen bewilligt worden ist, nicht auf § 1413 berufen, sondern müsse eine vorzeitige Zahlung annehmen.

**Modell:** `LesartAnnahmezwang` führt beide: Die Lesarten weichen nur ab, wenn das Angebot nur in der Zeit abweicht, die Exekution zur Hereinbringung künftigen Unterhalts bewilligt ist und der Gläubiger nicht einverstanden ist (`lesarten_annahmezwang_weichen_nur_ab`).

### Mit der Hingabe an Zahlungs Statt erlischt die ursprüngliche Forderung, bei der Hingabe zahlungshalber nicht
**Art:** Ergänzung

**Wortlaut:** § 1414 „so ist die Handlung als ein entgeldliches Geschäft zu betrachten“ (`NOR12019160`): Der Wortlaut sagt nichts über das Schicksal der ursprünglichen Forderung.

**Rechtsprechung:** OGH RS0111140 (`ECLI:AT:OGH0002:1998:RS0111140`): »Das Schuldverhältnis erlischt durch die Hingabe und Übernahme des Ersatzgegenstands«. RS0018622: Die ursprüngliche Forderung lebe nur bei Wandlung wieder auf. RS0032766: Bei Zession zahlungshalber ist die ursprüngliche Forderung nur bis zu einem vergeblichen Eintreibungsversuch gestundet.

**Modell:** `LesartZahlungsStatt` führt beide: Nach dem Wortlaut bleibt das Schicksal der ursprünglichen Forderung offen, nach der Rechtsprechung erlischt sie bei der Hingabe an Zahlungs Statt, bei der Hingabe zahlungshalber nur durch Befriedigung. Die Lesarten weichen ab, sobald der Zweck geklärt ist (`lesarten_zahlungs_statt_weichen_nur_ab`).

### Die Widmung des Schuldners wirkt nach der Rechtsprechung ohne Einwilligung des Gläubigers, solange er nicht widerspricht
**Art:** Ergänzung

**Wortlaut:** § 1415 Satz 2 „so wird diejenige für abgetragen gehalten, welche der Schuldner, mit Einwilligung des Gläubigers tilgen zu wollen, sich ausdrücklich erkläret hat.“ (`NOR12019161`): Der Wortlaut verlangt eine ausdrückliche Erklärung und die Einwilligung des Gläubigers.

**Rechtsprechung:** OGH RS0034703 (`ECLI:AT:OGH0002:1995:RS0034703`): Die Schuld gelte als abgetragen, die der Schuldner bezeichnet, »es sei denn, der Gläubiger würde dagegen Widerspruch erheben«; die Erklärung könne »ausdrücklich oder auch schlüssig« erfolgen. RS0033251: Die Widmung sei auflösend bedingt durch den Widerspruch des Gläubigers.

**Modell:** `LesartWidmung` führt beide: Nach dem Wortlaut braucht es die ausdrückliche Erklärung und die Einwilligung, nach der Rechtsprechung eine ausdrückliche oder schlüssige Erklärung ohne Widerspruch (`lesarten_widmung_weichen_nur_ab`).

### Der eingeklagte Teil einer Forderung muss angenommen werden
**Art:** Einschränkung

**Wortlaut:** § 1415 Satz 1 „Der Gläubiger ist nicht schuldig, die Zahlung einer Schuldpost theilweise, oder auf Abschlag anzunehmen.“ (`NOR12019161`): Der Wortlaut kennt keine Ausnahme.

**Rechtsprechung:** OGH RS0033286 (`ECLI:AT:OGH0002:1976:RS0033286`): Bei Einklagung eines Forderungsteils zeige sich dessen Selbständigkeit darin, »dass der Gläubiger dessen Bezahlung annehmen muss«.

**Modell:** `LesartTeilzahlung` führt beide: Die Lesarten weichen nur ab, wenn der Teil eingeklagt ist (`lesarten_teilzahlung_weichen_nur_ab`).

### Die Zinsen jedes Kapitals vor dem Kapital: Reihenfolge bei mehreren Posten
**Art:** Ergänzung

**Wortlaut:** § 1416 „so sollen zuerst die Zinsen, dann das Capital, von mehreren Capitalien aber dasjenige, welches schon eingefordert, oder wenigstens fällig ist, und nach diesem dasjenige, welches schuldig zu bleiben dem Schuldner am meisten beschwerlich fällt, abgerechnet werden.“ (`NOR12019162`): Der Wortlaut kann so gelesen werden, dass zuerst alle Zinsen, dann die Kapitalien getilgt werden.

**Rechtsprechung:** OGH RS0105482 (`ECLI:AT:OGH0002:1996:RS0105482`): Zu tilgen seien die Zinsen des zuerst fällig gewordenen Kapitals, dann dieses Kapital, dann die Zinsen des nächsten Kapitals, dann dieses und so weiter.

**Modell:** `LesartAnrechnung` führt beide für zwei Posten: Die Lesarten weichen nur ab, wenn beim ersten Posten etwas bleibt und die Zahlung weder Zinsen noch Kapital beider Posten deckt (`lesarten_anrechnung_weichen_nur_ab`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1411 gilt für „Rechte und Verbindlichkeiten“; das Modell zeigt nur, dass beide Seiten gemeinsam erlöschen.
* § 1412 sagt „Zahlung, das ist, durch die Leistung dessen, was man zu leisten schuldig ist“; das Modell rechnet die Tilgung als Abzug der Leistung von der Schuld.
* § 1413 sagt „etwas anderes anzunehmen, als er zu fordern hat“ und „Zeit, Ort und Art“; das Modell prüft diese vier Seiten als Tatsachen (Eingabe).
* § 1414 sagt „einverstanden“ und „die Zahlung selbst unmöglich“; ein Rechtssatz zur Abgrenzung der Hingabe zahlungshalber ist in den Spannungen genannt, die Entscheidung der Absicht bleibt Eingabe.
* § 1416 sagt „dasjenige, welches schon eingefordert, oder wenigstens fällig ist, und nach diesem dasjenige, welches ... am meisten beschwerlich fällt“; ob „nach diesem“ die Reihenfolge unter den fälligen oder unter den übrigen Kapitalien meint, sagt der Wortlaut nicht. Das Modell ordnet fällige vor nicht fälligen und innerhalb jeder Gruppe das beschwerlichere zuerst (Annahme 2).

## Befunde

* **§ 1411: Mit dem Erlöschen des Rechts erlischt die Verbindlichkeit, mit dem Erlöschen der Verbindlichkeit das Recht (`beide_erloeschen`).**
* **§ 1412: Die Leistung entsprechend der Schuld tilgt sie voll (`volle_zahlung_tilgt`), eine Teilleistung lässt einen Rest (`teilzahlung_laesst_rest`).**
* **§ 1413: Der Gläubiger kann nicht gezwungen werden, ein abweichendes Angebot ohne sein Einverständnis anzunehmen (`abweichung_ohne_einverstaendnis_kein_zwang`); die Rechtsprechung macht eine Ausnahme bei vorzeitiger Zahlung unter bewilligter Unterhaltsexekution (`lesarten_annahmezwang_weichen_nur_ab`).**
* **§ 1414: Die Hingabe einer anderen Leistung bei Einverständnis oder Unmöglichkeit ist ein entgeltliches Geschäft (`entgeltliches_geschaeft_gdw`); die Rechtsprechung lässt dabei die ursprüngliche Forderung bei Zahlungs Statt erlöschen (`lesarten_zahlungs_statt_weichen_nur_ab`).**
* **§ 1415: Eine Teilzahlung muss der Gläubiger nach dem Wortlaut nie annehmen, nach der Rechtsprechung aber den eingeklagten Teil (`teilzahlung_wortlaut_nie`, `lesarten_teilzahlung_weichen_nur_ab`); die Widmung des Schuldners weicht in beiden Lesarten ab (`lesarten_widmung_weichen_nur_ab`).**
* **§ 1416: Ohne Widmung wird zuerst auf Zinsen, dann auf Kapital angerechnet (`zinsen_vor_kapital`); die Reihenfolge der Posten ist unter den Kapitalien eine strenge Ordnung (`vorrang_asymmetrisch`); die Lesarten der Anrechnung bei zwei Posten weichen genau in den genannten Fällen ab (`lesarten_anrechnung_weichen_nur_ab`).**

**Annahmen:** (1) Beträge in ganzen Cent. (2) Fälligkeit und Beschwerlichkeit der Posten sind Eingaben; Beschwerlichkeit ist eine Rangzahl (größer: beschwerlicher). (3) Der Gläubiger ist mit dem Angebot einverstanden oder nicht (Tatsache). (4) Die Zahl der Posten bei der Anrechnung ist auf zwei beschränkt.

## Nicht modelliert

* § 1411: die Auflösungsvereinbarung und ihre Wirkung auf Verfügungen (RS0014014, RS0011363).
* § 1412: die Scheinzahlung und die Zurückweisung anfechtbarer Zahlung (RS0107954, RS0126681), die Zahlung durch Überweisung (RS0017726), die Zahlung im Zwangsvollstreckungsverfahren (RS0102901).
* § 1413: die Zahlung durch Dritte (RS0126682), die Annahme unter Vorbehalt (RS0033307), die Rechnungslegung und Fälligkeit (RS0017592), Erfüllungszeit und Erfüllungsort im Einzelnen (siehe Modul ABGB.ErfuellungZeitOrt).
* § 1414: Buchgeld als Leistung an Zahlungsstatt (RS0038664), die Lösungsbefugnis (RS0017669), die Gewährleistung für die hingegebene Sache (RS0018622), die Zession zahlungshalber im Einzelnen (RS0032572, RS0032766), die Erforschung des Parteiwillens (RS0033247).
* § 1415: die Verbindung mit der Aufrechnung (RS0033300), die Teilzahlung bei Klage als Kostenfrage (RW0000017 und RW0000480 sind Rechtssätze von Gerichten zweiter Instanz und hier nicht verwendet), die exekutive Zuweisung (RS0107393), die Bürgenregresse (RS0109835).
* § 1416: Aufrechnung mit mehreren Gegenforderungen (RS0119629), die Exekution (RS0033531), die Geschäftsverbindung (RS0033451), die laufenden Entgelte (RS0115761), die Sachhaftung (RS0121589), die Zinsen bei Unzulänglichkeit des Betrages in der Exekution (RS0003228).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1411–1416 ABGB, OGH RS0111140, RS0034703, RS0105482 | `lesarten_annahmezwang_weichen_nur_ab`, `lesarten_widmung_weichen_nur_ab`, `lesarten_teilzahlung_weichen_nur_ab`, `lesarten_anrechnung_weichen_nur_ab`

namespace AustrianLawLean.ABGB.Zahlung

/-! ## Erlöschen und Zahlung (§§ 1411, 1412 ABGB) -/

/-- Eine Seite des Schuldverhältnisses: das Recht des Gläubigers oder die Verbindlichkeit des Schuldners. -/
inductive Seite where
  | recht
  | verbindlichkeit
  deriving DecidableEq, Repr

/-- Zustand eines Schuldverhältnisses: Besteht das Recht, besteht die Verbindlichkeit? -/
structure Schuldzustand where
  rechtBesteht : Bool
  verbindlichkeitBesteht : Bool
  deriving DecidableEq, Repr

/-- § 1411: Erlischt eine Seite, erlischt auch die andere. -/
def nachErloeschen (_ : Seite) : Schuldzustand := ⟨false, false⟩

/-- **Befund (§ 1411):** Erlischt das Recht oder die Verbindlichkeit, besteht keine von beiden. -/
theorem beide_erloeschen (s : Seite) :
    (nachErloeschen s).rechtBesteht = false ∧ (nachErloeschen s).verbindlichkeitBesteht = false := by
  exact ⟨rfl, rfl⟩

/-- § 1412: Die Zahlung ist die Leistung dessen, was man zu leisten schuldig ist; Restschuld in Cent nach einer Leistung (nicht unter null). -/
def restschuldCent (schuldCent leistungCent : Nat) : Nat := schuldCent - leistungCent

/-- **Befund (§ 1412):** Die Leistung der ganzen Schuld tilgt sie. -/
theorem volle_zahlung_tilgt (s : Nat) : restschuldCent s s = 0 := by
  simp [restschuldCent]

/-- **Befund (§ 1412):** Eine Teilleistung lässt einen Rest, der kleiner ist als die Schuld. -/
theorem teilzahlung_laesst_rest (s l : Nat) (h1 : 0 < l) (h2 : l < s) : 0 < restschuldCent s l ∧ restschuldCent s l < s := by
  simp only [restschuldCent]
  omega

/-! ## Annahmezwang (§ 1413 ABGB) -/

/-- Zwei Lesarten: Wortlaut (kein Zwang bei abweichendem Angebot) und Rechtsprechung (RS0033335: vorzeitige Zahlung bei bewilligter Unterhaltsexekution muss angenommen werden). -/
inductive LesartAnnahmezwang where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ein Zahlungsangebot: Entspricht es in Inhalt, Zeit, Ort und Art der Verbindlichkeit? -/
structure Angebot where
  inhaltEntspricht : Bool
  zeitEntspricht : Bool
  ortEntspricht : Bool
  artEntspricht : Bool
  deriving DecidableEq, Repr

/-- Weicht das Angebot in Inhalt, Zeit, Ort oder Art ab? -/
def abweicht (a : Angebot) : Bool :=
  !(a.inhaltEntspricht && a.zeitEntspricht && a.ortEntspricht && a.artEntspricht)

/-- Weicht das Angebot nur in der Zeit (etwa vorzeitig) ab? -/
def nurZeitAbweichung (a : Angebot) : Bool :=
  a.inhaltEntspricht && a.ortEntspricht && a.artEntspricht && !a.zeitEntspricht

/-- Kann der Gläubiger gezwungen werden, das Angebot anzunehmen? `some false`: nein; `some true`: ja; `none`: § 1413 sagt nichts (das Angebot entspricht, oder der Gläubiger ist einverstanden). -/
def kannZurAnnahmeGezwungenWerden (l : LesartAnnahmezwang) (a : Angebot) (einverstanden unterhaltsexekutionBewilligt : Bool) :
    Option Bool :=
  if abweicht a && !einverstanden then
    match l with
    | .wortlaut => some false
    | .rechtsprechung => if unterhaltsexekutionBewilligt && nurZeitAbweichung a then some true else some false
  else none

/-- **Befund (§ 1413):** Nach dem Wortlaut kann der Gläubiger bei abweichendem Angebot ohne sein Einverständnis nie gezwungen werden. -/
theorem abweichung_ohne_einverstaendnis_kein_zwang (a : Angebot) (u : Bool) (h : abweicht a = true) :
    kannZurAnnahmeGezwungenWerden .wortlaut a false u = some false := by
  simp [kannZurAnnahmeGezwungenWerden, h]

/-- **Befund (Spannung zu § 1413):** Die Lesarten weichen genau ab, wenn das Angebot nur in der Zeit abweicht, der Gläubiger nicht einverstanden und die Unterhaltsexekution bewilligt ist. -/
theorem lesarten_annahmezwang_weichen_nur_ab (a : Angebot) (e u : Bool) :
    kannZurAnnahmeGezwungenWerden .wortlaut a e u ≠ kannZurAnnahmeGezwungenWerden .rechtsprechung a e u ↔
      (nurZeitAbweichung a = true ∧ e = false ∧ u = true) := by
  rcases a with ⟨i, z, o, ar⟩
  cases i <;> cases z <;> cases o <;> cases ar <;> cases e <;> cases u <;>
    simp [kannZurAnnahmeGezwungenWerden, abweicht, nurZeitAbweichung]

/-! ## Leistung an Zahlungs Statt (§ 1414 ABGB) -/

/-- § 1414: Wird etwas anderes an Zahlungs Statt gegeben, weil beide einverstanden sind oder die Zahlung selbst unmöglich ist, ist die Handlung ein entgeltliches Geschäft (`some true`); sonst sagt der
    Wortlaut nichts (`none`). -/
def entgeltlichesGeschaeft (andereLeistung einverstanden zahlungUnmoeglich : Bool) : Option Bool :=
  if andereLeistung && (einverstanden || zahlungUnmoeglich) then some true else none

/-- **Befund (§ 1414):** Ein entgeltliches Geschäft liegt genau bei anderer Leistung und Einverständnis oder Unmöglichkeit vor. -/
theorem entgeltliches_geschaeft_gdw (a e u : Bool) :
    entgeltlichesGeschaeft a e u = some true ↔ (a = true ∧ (e = true ∨ u = true)) := by
  cases a <;> cases e <;> cases u <;> simp [entgeltlichesGeschaeft]

/-- Zweck der Hingabe: an Zahlungs Statt, zahlungshalber oder nicht geklärt. -/
inductive Leistungszweck where
  | anZahlungsStatt
  | zahlungshalber
  | ungeklaert
  deriving DecidableEq, Repr

/-- Zwei Lesarten: Wortlaut (sagt nichts zum Schicksal der Forderung) und Rechtsprechung (RS0111140 und weitere). -/
inductive LesartZahlungsStatt where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Besteht die ursprüngliche Forderung nach der Hingabe fort? Nach der Rechtsprechung erlischt sie bei der Hingabe an Zahlungs Statt, bleibt aber bei der Hingabe zahlungshalber bestehen, bis der Gläubiger
    aus der Ersatzleistung befriedigt ist; bei ungeklärtem Zweck sagt die Rechtsprechung nichts (`none`). -/
def ursprungsforderungBesteht (l : LesartZahlungsStatt) (z : Leistungszweck) (ersatzBefriedigt : Bool) : Option Bool :=
  match l with
  | .wortlaut => none
  | .rechtsprechung =>
    match z with
    | .anZahlungsStatt => some false
    | .zahlungshalber => some (!ersatzBefriedigt)
    | .ungeklaert => none

/-- **Befund (Spannung zu § 1414):** Die Lesarten weichen genau ab, sobald der Zweck der Hingabe geklärt ist. -/
theorem lesarten_zahlungs_statt_weichen_nur_ab (z : Leistungszweck) (b : Bool) :
    (ursprungsforderungBesteht .wortlaut z b ≠ ursprungsforderungBesteht .rechtsprechung z b ↔ z ≠ .ungeklaert) ∧
    ursprungsforderungBesteht .rechtsprechung .anZahlungsStatt b = some false ∧
    ursprungsforderungBesteht .rechtsprechung .zahlungshalber b = some (!b) := by
  refine ⟨?_, rfl, rfl⟩
  cases z <;> simp [ursprungsforderungBesteht]

/-! ## Teilzahlung und Widmung (§ 1415 ABGB) -/

/-- Zwei Lesarten zur Teilzahlung: Wortlaut (nie) und Rechtsprechung (RS0033286: der eingeklagte Teil muss angenommen werden). -/
inductive LesartTeilzahlung where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Muss der Gläubiger die Teilzahlung annehmen (`some true`) oder nicht (`some false`)? -/
def teilzahlungAnnehmen (l : LesartTeilzahlung) (eingeklagterTeil : Bool) : Option Bool :=
  match l with
  | .wortlaut => some false
  | .rechtsprechung => some eingeklagterTeil

/-- **Befund (§ 1415 Satz 1):** Nach dem Wortlaut muss der Gläubiger eine Teilzahlung nie annehmen. -/
theorem teilzahlung_wortlaut_nie (e : Bool) : teilzahlungAnnehmen .wortlaut e = some false := rfl

/-- **Befund (Spannung zu § 1415):** Die Lesarten weichen genau ab, wenn der Teil eingeklagt ist. -/
theorem lesarten_teilzahlung_weichen_nur_ab (e : Bool) :
    teilzahlungAnnehmen .wortlaut e ≠ teilzahlungAnnehmen .rechtsprechung e ↔ e = true := by
  cases e <;> simp [teilzahlungAnnehmen]

/-- Zwei Lesarten zur Widmung: Wortlaut (ausdrückliche Erklärung und Einwilligung des Gläubigers) und Rechtsprechung (RS0034703: ausdrückliche oder schlüssige Erklärung ohne Widerspruch). -/
inductive LesartWidmung where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Gilt die vom Schuldner gewidmete Schuld als abgetragen? -/
def widmungWirkt (l : LesartWidmung) (ausdruecklich schluessig einwilligung widerspruch : Bool) : Bool :=
  match l with
  | .wortlaut => ausdruecklich && einwilligung
  | .rechtsprechung => (ausdruecklich || schluessig) && !widerspruch

/-- **Befund (Spannung zu § 1415):** Die Lesarten weichen genau in diesen Lagen ab: Ausdrücklich und eingewilligt, aber widersprochen; oder erklärt, nicht widersprochen, aber nicht ausdrücklich eingewilligt. -/
theorem lesarten_widmung_weichen_nur_ab (a s e w : Bool) :
    widmungWirkt .wortlaut a s e w ≠ widmungWirkt .rechtsprechung a s e w ↔
      ((a = true ∧ e = true ∧ w = true) ∨ ((a = true ∨ s = true) ∧ w = false ∧ ¬ (a = true ∧ e = true))) := by
  cases a <;> cases s <;> cases e <;> cases w <;> simp [widmungWirkt]

/-! ## Tilgungsreihenfolge (§ 1416 ABGB) -/

/-- Zahlung auf Zinsen und Kapital einer Schuld: zuerst die Zinsen, dann das Kapital. Ergebnis: (auf Zinsen, auf Kapital) in Cent. -/
def zinsenDannKapitalCent (zahlung zinsen kapital : Nat) : Nat × Nat :=
  (min zahlung zinsen, min (zahlung - min zahlung zinsen) kapital)

/-- **Befund (§ 1416):** Wird etwas auf das Kapital angerechnet, sind die Zinsen vollständig getilgt. -/
theorem zinsen_vor_kapital (p z k : Nat) (h : 0 < (zinsenDannKapitalCent p z k).2) :
    (zinsenDannKapitalCent p z k).1 = z := by
  simp only [zinsenDannKapitalCent] at h ⊢
  omega

/-- Ein Kapital, das zu tilgen ist: schon eingefordert oder fällig, und eine Rangzahl der Beschwerlichkeit für den Schuldner (größer: beschwerlicher). -/
structure Posten where
  faelligOderEingefordert : Bool
  beschwerlichkeit : Nat
  deriving DecidableEq, Repr

/-- Geht der Posten `a` dem Posten `b` bei der Anrechnung vor? Schon eingeforderte oder fällige vor den übrigen, innerhalb jeder Gruppe der dem Schuldner beschwerlichere. -/
def geht_vor (a b : Posten) : Bool :=
  (a.faelligOderEingefordert && !b.faelligOderEingefordert) ||
    (a.faelligOderEingefordert == b.faelligOderEingefordert && b.beschwerlichkeit < a.beschwerlichkeit)

/-- **Befund (§ 1416):** Der Vorrang ist asymmetrisch: Geht `a` vor `b`, geht `b` nicht vor `a`. -/
theorem vorrang_asymmetrisch (a b : Posten) (h : geht_vor a b = true) : geht_vor b a = false := by
  rcases a with ⟨fa, ba⟩
  rcases b with ⟨fb, bb⟩
  cases fa <;> cases fb <;> simp [geht_vor] at h ⊢ <;> omega

/-- Zwei Lesarten der Anrechnung bei zwei Posten: Nach einer Lesart des Wortlauts alle Zinsen, dann die Kapitalien; nach der Rechtsprechung (RS0105482) je Posten Zinsen und Kapital nacheinander. -/
inductive LesartAnrechnung where
  | zinsenZuerst
  | jePosten
  deriving DecidableEq, Repr

/-- Ergebnis der Anrechnung bei zwei Posten: Beträge in Cent auf Zinsen und Kapital des ersten und des zweiten Postens. -/
structure Anrechnung where
  zinsen1 : Nat
  kapital1 : Nat
  zinsen2 : Nat
  kapital2 : Nat
  deriving DecidableEq, Repr

/-- Anrechnung einer Zahlung `p` auf zwei Posten (der erste geht nach § 1416 vor): Zinsen und Kapital des ersten und zweiten Postens in der jeweiligen Reihenfolge der Lesart. -/
def anrechnungZwei (l : LesartAnrechnung) (p z1 k1 z2 k2 : Nat) : Anrechnung :=
  match l with
  | .zinsenZuerst =>
    let a1 := min p z1
    let a3 := min (p - a1) z2
    let a2 := min (p - a1 - a3) k1
    let a4 := min (p - a1 - a3 - a2) k2
    ⟨a1, a2, a3, a4⟩
  | .jePosten =>
    let a1 := min p z1
    let a2 := min (p - a1) k1
    let a3 := min (p - a1 - a2) z2
    let a4 := min (p - a1 - a2 - a3) k2
    ⟨a1, a2, a3, a4⟩

/-- **Befund (§ 1416):** In beiden Lesarten wird nie mehr angerechnet, als gezahlt ist. -/
theorem anrechnung_nie_ueber_zahlung (l : LesartAnrechnung) (p z1 k1 z2 k2 : Nat) :
    (anrechnungZwei l p z1 k1 z2 k2).zinsen1 + (anrechnungZwei l p z1 k1 z2 k2).kapital1 +
      (anrechnungZwei l p z1 k1 z2 k2).zinsen2 + (anrechnungZwei l p z1 k1 z2 k2).kapital2 ≤ p := by
  cases l <;> simp only [anrechnungZwei] <;> omega

/-- **Befund (Spannung zu § 1416):** Die Lesarten weichen genau ab, wenn beim zweiten Posten Zinsen und beim ersten Kapital offen sind, etwas über die ersten Zinsen hinaus gezahlt wird und die Zahlung nicht alles deckt. -/
theorem lesarten_anrechnung_weichen_nur_ab (p z1 k1 z2 k2 : Nat) :
    anrechnungZwei .zinsenZuerst p z1 k1 z2 k2 ≠ anrechnungZwei .jePosten p z1 k1 z2 k2 ↔
      (0 < z2 ∧ 0 < k1 ∧ z1 < p ∧ p < z1 + z2 + k1) := by
  simp only [anrechnungZwei, ne_eq, Anrechnung.mk.injEq, true_and]
  omega

/-- Beispiele: Teilzahlung 400 auf Schuld 1000: Rest 600; ein vorzeitiges Angebot bei bewilligter Unterhaltsexekution muss nach der Rechtsprechung angenommen werden; Hingabe an Zahlungs Statt lässt die
    Forderung erlöschen; die Widmung ohne Einwilligung wirkt nach der Rechtsprechung; Zahlung 50 auf Zinsen 10 und Kapital 100 beider Posten: Zinsen zuerst (10, 10, 30, 0) oder je Posten (10, 40, 0, 0);
    der fällige Posten geht dem nicht fälligen vor. -/
theorem zahlung_beispiele :
    restschuldCent 1000 400 = 600 ∧
    kannZurAnnahmeGezwungenWerden .wortlaut ⟨true, false, true, true⟩ false true = some false ∧
    kannZurAnnahmeGezwungenWerden .rechtsprechung ⟨true, false, true, true⟩ false true = some true ∧
    kannZurAnnahmeGezwungenWerden .rechtsprechung ⟨true, true, true, true⟩ false true = none ∧
    entgeltlichesGeschaeft true false true = some true ∧ entgeltlichesGeschaeft true false false = none ∧
    ursprungsforderungBesteht .rechtsprechung .anZahlungsStatt false = some false ∧
    ursprungsforderungBesteht .rechtsprechung .zahlungshalber false = some true ∧
    ursprungsforderungBesteht .rechtsprechung .zahlungshalber true = some false ∧
    widmungWirkt .wortlaut true false false false = false ∧ widmungWirkt .rechtsprechung true false false false = true ∧
    zinsenDannKapitalCent 50 10 100 = (10, 40) ∧ zinsenDannKapitalCent 5 10 100 = (5, 0) ∧
    anrechnungZwei .zinsenZuerst 50 10 100 10 100 = ⟨10, 30, 10, 0⟩ ∧ anrechnungZwei .jePosten 50 10 100 10 100 = ⟨10, 40, 0, 0⟩ ∧
    geht_vor ⟨true, 1⟩ ⟨false, 9⟩ = true ∧ geht_vor ⟨true, 5⟩ ⟨true, 2⟩ = true ∧ geht_vor ⟨true, 2⟩ ⟨true, 2⟩ = false := by
  decide

end AustrianLawLean.ABGB.Zahlung
