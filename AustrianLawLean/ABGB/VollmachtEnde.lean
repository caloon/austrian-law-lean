import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Ende der Vollmacht: Widerruf, Aufkündigung, Tod, Erlöschen, Insolvenz, Fortsetzung und Schutz des Dritten (§§ 1020 bis 1026 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweiundzwanzigstes Hauptstück ‚Von der Bevollmächtigung und andern Arten der Geschäftsführung‘: § 1020 (`NOR12018749`, Überschrift „Auflösung des Vertrages durch den Widerruf.“), § 1021 (`NOR12018750`, „die Aufkündung;“), § 1022 (`NOR12018751`, „den Tod.“), § 1023 (`NOR12018752`), § 1024 (`NOR40120164`, „oder ein Insolvenzverfahren“), § 1025 (`NOR12018754`, „In wiefern die Verbindlichkeit fortdauere.“), § 1026 (`NOR12018755`). Der Begriff und das Entgelt stehen in `ABGB.Bevollmaechtigung`, die Pflichten der Beteiligten in `ABGB.GewalthaberPflichten` und `ABGB.GewaltgeberPflichten`, die Wirkung der Vollmacht gegenüber Dritten in `ABGB.Vertretungswirkung`. Die Berechnung von Fristen und Tagen folgt `Grundlagen.Datum`.

Zitate:
* **§ 1020 ABGB:** „Es steht dem Machtgeber frey; die Vollmacht nach Belieben zu widerrufen; doch muß er dem Gewalthaber nicht nur die in der Zwischenzeit gehabten Kosten und den sonst erlittenen Schaden ersetzen; sondern auch einen der Bemühung angemessenen Theil der Belohnung entrichten. Dieses findet auch dann Statt, wenn die Vollendung des Geschäftes durch einen Zufall verhindert worden ist.“
* **§ 1021 ABGB:** „Auch der Machthaber kann die angenommene Vollmacht aufkünden. Wenn er sie aber vor Vollendung des ihm insbesondere aufgetragenen, oder vermöge der allgemeinen Vollmacht angefangenen Geschäftes aufkündet; so muß er, dafern nicht ein unvorgesehenes und unvermeidliches Hinderniß eingetreten ist, allen daraus entstandenen Schaden ersetzen.“
* **§ 1022 ABGB:** „In der Regel wird die Vollmacht sowohl durch den Tod des Gewaltgebers als des Gewalthabers aufgehoben. Läßt sich aber das angefangene Geschäft ohne offenbaren Nachtheil der Erben nicht unterbrechen, oder erstreckt sich die Vollmacht selbst auf den Sterbfall des Gewaltgebers; so hat der Gewalthaber das Recht und die Pflicht, das Geschäft zu vollenden.“
* **§ 1023 ABGB:** „Die von einem Körper (Gemeinschaft) ausgestellten und übernommenen Vollmachten werden durch die Erlöschung der Gemeinschaft aufgehoben.“
* **§ 1024 ABGB:** „Wird über das Vermögen des Machtgebers das Insolvenzverfahren eröffnet, so sind Vertretungshandlungen des Machthabers ab der Bekanntmachung der Insolvenzeröffnung nicht rechtswirksam. Durch die Eröffnung des Insolvenzverfahrens über das Vermögen des Machthabers erlischt dessen Vollmacht.“
* **§ 1025 ABGB:** „Wird die Vollmacht durch Widerruf, Aufkündung, oder durch den Tod des Gewaltgebers oder Gewalthabers aufgehoben; so müssen doch die Geschäfte, welche keinen Aufschub leiden, so lange fortgesetzt werden, bis von dem Machtgeber oder dessen Erben eine andere Verfügung getroffen worden ist, oder füglich getroffen werden konnte.“
* **§ 1026 ABGB:** „Auch bleiben die mit einem Dritten, dem die Aufhebung der Vollmacht ohne sein Verschulden unbekannt war, geschlossenen Verträge verbindlich, und der Gewaltgeber kann sich nur bey dem Gewalthaber, der die Aufhebung verschwiegen hat, wegen seines Schadens erhohlen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1020"` (47 Treffer), `"ABGB §1022"` (35), `"ABGB §1024"` (13), `"ABGB §1025"` (11), jeweils die ersten zehn Treffer mit Text gelesen; `"ABGB §1021"` (1 Treffer), `"ABGB §1023"` (2), `"ABGB §1026"` (8), jeweils alle gelesen. Nicht abgefragt: die übrigen Treffer zu §§ 1020, 1022, 1024 und 1025, VwGH und VfGH. Die zitierten Rechtssätze sind ganz gelesen. In den RIS-Rechtssätzen heißt es noch ‚Konkurs‘ und ‚Gemeinschuldner‘; gemeint ist, soweit zu § 1024 zitiert, das Insolvenzverfahren und der Schuldner.
* **§ 1020, OGH RS0019776** (`ECLI:AT:OGH0002:1986:RS0019776`, 6 Entscheidungen, zuletzt 5 Ob 180/17g, 13. 2. 2018): »§ 1020 Satz 1 ABGB, wonach es dem Machtgeber frei steht, die Vollmacht nach Belieben zu widerrufen, ist dispositiv.« **RS0031261** (`ECLI:AT:OGH0002:1995:RS0031261`, 3 Entscheidungen, zuletzt 5 Ob 180/17g): »Ein Widerrufsverzicht setzt voraus, dass mit der Bevollmächtigung ein über die Geschäftsbesorgung für den Machtgeber hinausreichender Zweck erreicht werden soll; auch muss die Unwiderruflichkeit zeitlich begrenzt sein. Aber auch im Falle einer zulässigen Vereinbarung des Widerrufsverzichtes bleibt dem Geschäftsherrn das Recht des außerordentlichen Widerrufs aus wichtigem Grund gewahrt.« **RS0019779** (`ECLI:AT:OGH0002:1954:RS0019779`, 24 Entscheidungen, zuletzt 5 Ob 180/17g): »Die vereinbarte Unwiderruflichkeit einer Vollmacht wird dann gültig und beachtlich sein, wenn die Geschäftsbesorgung einen über das zu besorgende Geschäft hinausgehenden Zweck erreichen soll. Dazu gehört der Fall, dass dem Machthaber auf bestimmte Zeit oder Lebenszeit Unterhalt in der Form des Honorars für die Geschäftsbesorgung geboten werden soll. Auch bei Unwiderruflichkeit der Vollmacht können wichtige Gründe den Machthaber berechtigen, aus dem Vertrag auszuspringen.« **RS0019841** (`ECLI:AT:OGH0002:1967:RS0019841`, 7 Entscheidungen, zuletzt 5 Ob 180/17g): »Der Widerruf der Vollmacht trotz Vereinbarung der Unkündbarkeit auf gewisse Zeit ist aus wichtigen Gründen zulässig. Haben mehrere Miteigentümer durch Einzelbevollmächtigung die Verwaltung ihrer Anteile einem Verwalter übertragen, so bedarf es zum Widerruf der Vollmacht keines gemeinsamen Mehrheitsbeschlusses der Miteigentümer. Jeder von ihnen kann die von ihm erteilte Vollmacht widerrufen.« Siehe Spannungen.
* **§ 1020, OGH RS0019359** (`ECLI:AT:OGH0002:1985:RS0019359`, 5 Entscheidungen, zuletzt 5 Ob 38/23h, 22. 5. 2023): »Weder für den Abschluss des Bevollmächtigungsvertrages noch für den Widerruf der Vollmacht besteht Formzwang, es kommt daher auch konkludente Entziehung oder Einschränkung der Vollmacht in Betracht.« **RS0014791** (`ECLI:AT:OGH0002:1976:RS0014791`, 9 Entscheidungen, zuletzt 1 Ob 57/24z, 19. 11. 2024) sagt allgemein, auf den Widerruf einer Vollmacht könne verzichtet werden; das Modell folgt den spezielleren RS0031261 und RS0019779. Die Form des Widerrufs ist nicht modelliert.
* **§ 1021, OGH RS0038709** (`ECLI:AT:OGH0002:1969:RS0038709`, 8 Ob 55/69, 15. 4. 1969): »Nach Beendigung des Vollmachtsverhältnisses ist die Bestimmung des § 19 Abs 1 RAO nicht mehr anwendbar.« Für das Modell ohne Bedeutung; zu § 1021 sonst keine Rechtsprechung im RIS.
* **§ 1022, OGH RS0019921** (`ECLI:AT:OGH0002:1984:RS0019921`, 6 Entscheidungen, zuletzt 5 Ob 69/19m, 31. 7. 2019): »Das Fortbestehen einer Vollmacht und eines Auftrages nach dem Tod des Machthabers kann sich aus der Natur des Geschäftes, aus der Absicht der Parteien und der Übung des redlichen Verkehrs ergeben. So können Vollmachten und Aufträge auch auf die Erben des Machthabers erstreckt werden, und ein Auftrag wird auch dann nicht durch den Tod des Beauftragten erlöschen, wenn es nicht auf seine persönliche Tätigkeit, sondern auf die Ausführung des Auftrages mit den Mitteln des Unternehmens des Beauftragten ankommt.« **RS0019953** (`ECLI:AT:OGH0002:1984:RS0019953`, 2 Entscheidungen, zuletzt 1 Ob 28/02b, 22. 3. 2002; bei der Abfrage zu § 1025 gefunden): »Eine erweiternde Auslegung der im § 1022, zweiter Satz ABGB angeführten Ausnahme verbietet sich schon durch die Erwägung, daß jede Besorgung fremder Geschäfte im Namen eines anderen ein weitgehendes Vertrauen des Machtgebers in die Person des Machthabers zur wesentlichen Grundlage hat. Wo deshalb nicht Sinn und Zweck des Auftrages etwas anderes erfordern, erlischt die Vollmacht mit dem Tod des Machthabers. Die Worte ‘in der Regel‘ haben insoweit nichts zu besagen.« Siehe Spannungen. **RS0019941** (`ECLI:AT:OGH0002:1991:RS0019941`, 4 Entscheidungen, zuletzt 3 Ob 149/18k, 21. 9. 2018): »Die Regeln des § 1022 ABGB enthalten dispositives Recht.« Die Abdingbarkeit ist nicht modelliert.
* **§ 1022, OGH RS0116356** (`ECLI:AT:OGH0002:2002:RS0116356`, 2 Entscheidungen, zuletzt 3 Ob 149/18k): »Ein nicht gerade nur auf den Todesfall erteilter, aber mit diesem nicht erlöschender gewöhnlicher Auftrag, der bis zum Tod des Geschäftsherrn noch nicht erfüllt war, ist genauso zu behandeln wie eine Vollmacht, die nach dem Willen der Parteien über den Tod hinaus wirksam bleiben soll. Hier: Auftrag und Vollmacht für das gesamte Bauverfahren.« **RS0019873** (`ECLI:AT:OGH0002:1953:RS0019873`, 38 Entscheidungen, zuletzt 6 Ob 126/20b, 17. 12. 2020): »Durch die nachträgliche Handlungsunfähigkeit des Machtgebers erlischt nicht die erteilte Vollmacht (vgl auch Ev 18.02.1931, 3 Ob 54/31 = SZ XIII 71).« **RS0014632** (`ECLI:AT:OGH0002:1979:RS0014632`, 2 Entscheidungen, zuletzt 5 Ob 153/10a, 2. 12. 2010; bei der Abfrage zu § 1008 gefunden): »Wenn die Geschäftsfähigkeit des Machtgebers beschränkt wird, so ist dies für die von einem Geschäftsfähigen erteilte Vollmacht oder den von ihm vereinbarten Auftrag ohne Einfluss. Die Interessen des Geschäftsunfähigen werden dadurch geschützt, dass der Beistand die Vollmacht widerrufen kann.« Alle drei sind nicht modelliert.
* **§ 1023, OGH RS0129550** (`ECLI:AT:OGH0002:2014:RS0129550`, 2 Ob 233/13y, 25. 6. 2014): »Ausführliche Darstellung der Lehre zu den Auswirkungen gesellschaftsrechtlicher Spaltungs- und Verschmelzungsvorgänge auf die einem Rechtsvertreter erteilte Vollmacht.« **RS0025183** (`ECLI:AT:OGH0002:1968:RS0025183`, 5 Ob 117/68, 8. 5. 1968): »Die durch den Tod eines Gesellschafters bewirkte Auflösung der OHG hat keinen Einfluß auf die Wirksamkeit der von ihren seinerzeitigen vertretungsbefugten Organen erteilten Vollmacht.« Beides ist nicht modelliert.
* **§ 1024, OGH RS0107344** (`ECLI:AT:OGH0002:1997:RS0107344`, 5 Entscheidungen, zuletzt 9 ObA 133/22g, 27. 4. 2023): »Durch die Eröffnung des Konkurses über das Vermögen des Vollmachtgebers wird die Prozessvollmacht nicht berührt, weil § 35 Abs 1 ZPO gegenüber § 1024 ABGB lex specialis ist. Dies gilt unabhängig davon, ob der Rechtsstreit vor oder nach Konkurseröffnung (Eintritt der Prozessunfähigkeit) eingeleitet wurde.« **RS0019967** (`ECLI:AT:OGH0002:1978:RS0019967`, 8 Entscheidungen, zuletzt 5 Ob 249/07i, 8. 1. 2008): »Der Konkurs über das Vermögen des Machtgebers lässt eine von ihm erteilte Prozessvollmacht nicht erlöschen.« **RS0089385** (`ECLI:AT:OGH0002:2002:RS0089385`, 3 Entscheidungen, zuletzt 4 Ob 163/06h, 21. 11. 2006): »§26 Abs1 KO - ebenso §1024 erster Satz ABGB - wonach ein vom Gemeinschuldner erteilter Auftrag mit der Konkurseröffnung erlischt, gilt nur für Aufträge, die sich auf die Masse beziehen, also zu einer Schmälerung der Masse führen können. Dagegen werden Aufträge, die sich auf das konkursfreie Vermögen beziehen, durch die Konkurseröffnung nicht berührt.« Siehe Spannungen. **RS0111974** (`ECLI:AT:OGH0002:1999:RS0111974`, 2 Entscheidungen, zuletzt 8 Ob 280/98d, 7. 6. 1999): »Durch die Eröffnung des Konkurses über das Vermögen des Geschäftsführers einer GesmbH wird dessen Vertretungsbefugnis für die Gesellschaft nicht berührt. § 1024 ABGB ist insoweit nicht anwendbar.« Das Organ einer Gesellschaft ist nicht modelliert.
* **§ 1025, OGH RS0125756** (`ECLI:AT:OGH0002:2010:RS0125756`, 5 Entscheidungen, zuletzt 5 Ob 194/16i, 1. 3. 2017): »Nach Eintritt der Wirksamkeit der Kündigung des Verwaltungsverhältnisses besteht eine Fortsetzungspflicht hinsichtlich der Tätigkeit des früheren Verwalters zufolge § 1025 ABGB jedenfalls nur bis zur Bestellung eines neuen Verwalters. Ab der Bestellung eines neuen Hausverwalters hat sich der frühere Verwalter jeglicher Tätigkeit zu enthalten.« **RS0025206** (`ECLI:AT:OGH0002:1968:RS0025206`, 2 Entscheidungen, zuletzt 5 Bkd 8/07, 15. 3. 2010): »Zu den unaufschiebbaren Geschäften gehört auch die Verwaltung von Liegenschaften.« **RS0019903** (`ECLI:AT:OGH0002:1968:RS0019903`, 6 Entscheidungen, zuletzt 5 Ob 103/08w, 26. 8. 2008): »Die Hausverwaltungsvollmacht, die einem berufsmäßigen Hausverwalter erteilt wurde, besteht nach dem Ableben des Machtgebers fort.« Das Modell prüft nur die im Wortlaut genannten Merkmale; was ein Geschäft ohne Aufschub ist, führt es als Wertung.
* **§ 1026, OGH RS0019982** (`ECLI:AT:OGH0002:1980:RS0019982`, 4 Entscheidungen, zuletzt 5 Ob 621/80, 17. 11. 1981): »§ 1026 ABGB ist zugunsten dessen nicht anzuwenden, der schon die Vollmacht nicht kannte.« Siehe Spannungen. **RS0019976** (`ECLI:AT:OGH0002:1972:RS0019976`, 3 Entscheidungen, zuletzt 3 Ob 580/87, 23. 3. 1988; bei der Abfrage zu § 1025 gefunden): »Der Widerruf der Vollmacht oder auch das Erlöschen derselben durch Zweckerledigung wird gegenüber dem Dritten nur wirksam, wenn sie ihm bekannt und nicht, wenn sie ihm ohne sein Verschulden unbekannt geblieben ist.« **RS0019978** (`ECLI:AT:OGH0002:1987:RS0019978`, 2 Entscheidungen, zuletzt 9 ObA 45/98b, 25. 2. 1998): »Die Beweislast dafür, daß dem Dritten die Aufhebung der Vollmacht ohne sein Verschulden unbekannt war, trifft den Vertretenen.« **RS0108793** (`ECLI:AT:OGH0002:1997:RS0108793`, 4 Ob 276/97k, 28. 10. 1997; bei der Abfrage zu § 1025 gefunden): »Während § 1025 ABGB Beendigungsarten nennt, die eine Fortsetzungspflicht sachlich geboten erscheinen lassen, fehlt jede Rechtfertigung, auch den durch § 1026 ABGB verfügten Gutglaubensschutz Dritter auf diese Fälle zu beschränken. Ihre Interessen sind unabhängig davon schützenswert, ob dem Machtgeber aus der plötzlichen Beendigung von Auftrag oder Vollmacht ein Nachteil droht, der durch die Fortsetzungspflicht abgewendet werden soll.« **RS0108794** (`ECLI:AT:OGH0002:1997:RS0108794`, 4 Ob 276/97k): »§ 1026 ABGB liegt eine Bewertung der Interessen von Machtgeber und Drittem zugrunde. Ist die Konkurseröffnung unverschuldeter Weise keinem von beiden bekannt, so sind die Interessen des Dritten in der Regel höher zu bewerten als die des Machtgebers. Während nämlich dem Dritten regelmäßig jede Möglichkeit fehlt, entsprechende Vorkehrungen zu treffen, hat sich der Machtgeber den Bevollmächtigten ausgewählt und es wäre an ihm gelegen, ihn entsprechend zu überwachen. Wird über das Vermögen des Bevollmächtigten das Konkursverfahren eröffnet, ist die Interessenlage nicht anders. Auch hier wird es dem Machtgeber in der Regel eher möglich sein, die (drohende) Insolvenz zu erkennen, als dem Dritten.« **RS0108795** (`ECLI:AT:OGH0002:1997:RS0108795`, 4 Entscheidungen, zuletzt 2 Ob 175/18a, 28. 3. 2019): »Gegen die analoge Anwendung des § 3 Abs 2 KO spricht, daß § 1026 ABGB die speziellere Norm ist. § 1026 ABGB regelt den Gutglaubensschutz des Dritten, der die dem Machthaber zugedachte Leistung an den im Konkurs befindlichen Bevollmächtigten erbringt; Regelungsgegenstand des § 3 Abs 2 KO ist hingegen die Zahlung einer Schuld an den Gemeinschuldner nach der Konkurseröffnung. Es ist daher der jüngeren Lehre zu folgen, nach der es keines Rückgriffes auf § 3 Abs 2 KO bedarf. Nach diesen Lehrmeinungen ist es für die Anwendung des § 1026 ABGB gleichgültig, aus welchem Grund die Vollmacht aufgehoben wurde, so daß diese Bestimmung auch auf die Aufhebung der Vollmacht infolge Konkurses anzuwenden ist.« **RS0025083** (`ECLI:AT:OGH0002:1928:RS0025083`, 2 Entscheidungen, zuletzt 4 Ob 276/97k): »Zur Auslegung des § 1026 ABGB. Das Wort ‘auch‘ zu Anfang des § 1026 ABGB läßt schließen, daß die festgesetzte Wirkung (Aufhebung der Vollmacht bei Handlungsunfähigkeit, Widerruf und Tod des Gewalthabers) in jedem der drei Fälle des § 1025 ABGB einzutreten hat.«

## Spannungen

### § 1020: Widerruf nach Belieben und Widerrufsverzicht
**Art:** Einschränkung

**Wortlaut:** § 1020 „Es steht dem Machtgeber frey; die Vollmacht nach Belieben zu widerrufen; doch muß er dem Gewalthaber nicht nur die in der Zwischenzeit gehabten Kosten und den sonst erlittenen Schaden ersetzen; sondern auch einen der Bemühung angemessenen Theil der Belohnung entrichten. Dieses findet auch dann Statt, wenn die Vollendung des Geschäftes durch einen Zufall verhindert worden ist.“ (`NOR12018749`)

**Rechtsprechung:** OGH RS0031261 (zuletzt 5 Ob 180/17g, 13. 2. 2018): »Ein Widerrufsverzicht setzt voraus, dass mit der Bevollmächtigung ein über die Geschäftsbesorgung für den Machtgeber hinausreichender Zweck erreicht werden soll; auch muss die Unwiderruflichkeit zeitlich begrenzt sein. Aber auch im Falle einer zulässigen Vereinbarung des Widerrufsverzichtes bleibt dem Geschäftsherrn das Recht des außerordentlichen Widerrufs aus wichtigem Grund gewahrt.« Dazu RS0019779: »Die vereinbarte Unwiderruflichkeit einer Vollmacht wird dann gültig und beachtlich sein, wenn die Geschäftsbesorgung einen über das zu besorgende Geschäft hinausgehenden Zweck erreichen soll. Dazu gehört der Fall, dass dem Machthaber auf bestimmte Zeit oder Lebenszeit Unterhalt in der Form des Honorars für die Geschäftsbesorgung geboten werden soll. Auch bei Unwiderruflichkeit der Vollmacht können wichtige Gründe den Machthaber berechtigen, aus dem Vertrag auszuspringen.«

**Modell:** Das Modell hält zwei Lesarten (`LesartWiderruf` des Moduls): Nach dem Wortlaut kann der Machtgeber die Vollmacht stets widerrufen; nach der Rechtsprechung ist ein Widerrufsverzicht wirksam, wenn die Bevollmächtigung einen über die Geschäftsbesorgung hinausreichenden Zweck verfolgt und die Unwiderruflichkeit zeitlich begrenzt ist; dann bleibt nur der Widerruf aus wichtigem Grund. Die Lesarten weichen nur in diesem Fall ab (`lesarten_widerruf_weichen_nur_ab`, `widerruf_beispiel`).

### § 1022: Tod des Gewalthabers
**Art:** Ergänzung

**Wortlaut:** § 1022 „In der Regel wird die Vollmacht sowohl durch den Tod des Gewaltgebers als des Gewalthabers aufgehoben. Läßt sich aber das angefangene Geschäft ohne offenbaren Nachtheil der Erben nicht unterbrechen, oder erstreckt sich die Vollmacht selbst auf den Sterbfall des Gewaltgebers; so hat der Gewalthaber das Recht und die Pflicht, das Geschäft zu vollenden.“ (`NOR12018751`)

**Rechtsprechung:** OGH RS0019921 (zuletzt 5 Ob 69/19m, 31. 7. 2019): »Das Fortbestehen einer Vollmacht und eines Auftrages nach dem Tod des Machthabers kann sich aus der Natur des Geschäftes, aus der Absicht der Parteien und der Übung des redlichen Verkehrs ergeben. So können Vollmachten und Aufträge auch auf die Erben des Machthabers erstreckt werden, und ein Auftrag wird auch dann nicht durch den Tod des Beauftragten erlöschen, wenn es nicht auf seine persönliche Tätigkeit, sondern auf die Ausführung des Auftrages mit den Mitteln des Unternehmens des Beauftragten ankommt.« Dazu RS0019953 (zuletzt 1 Ob 28/02b, 22. 3. 2002): ‚Wo deshalb nicht Sinn und Zweck des Auftrages etwas anderes erfordern, erlischt die Vollmacht mit dem Tod des Machthabers.‘

**Modell:** Satz 2 nennt Ausnahmen nur zum Tod des Gewaltgebers (Nachteil der Erben, Vollmacht erstreckt sich auf den Sterbfall). Zum Tod des Gewalthabers kennt der Wortlaut nur die Regel der Aufhebung. Das Modell hält zwei Lesarten (`LesartTod` des Moduls): nach dem Wortlaut wird die Vollmacht beim Tod des Gewalthabers stets aufgehoben, nach der Rechtsprechung besteht sie fort, wenn sich das aus Natur des Geschäftes, Absicht der Parteien und Übung des redlichen Verkehrs ergibt. Die Lesarten weichen nur beim Tod des Gewalthabers ab (`lesarten_tod_weichen_nur_ab`, `tod_gewalthaber`).

### § 1024: Prozessvollmacht und Aufträge außerhalb der Masse
**Art:** Einschränkung

**Wortlaut:** § 1024 „Wird über das Vermögen des Machtgebers das Insolvenzverfahren eröffnet, so sind Vertretungshandlungen des Machthabers ab der Bekanntmachung der Insolvenzeröffnung nicht rechtswirksam. Durch die Eröffnung des Insolvenzverfahrens über das Vermögen des Machthabers erlischt dessen Vollmacht.“ (`NOR40120164`)

**Rechtsprechung:** OGH RS0107344 (zuletzt 9 ObA 133/22g, 27. 4. 2023): »Durch die Eröffnung des Konkurses über das Vermögen des Vollmachtgebers wird die Prozessvollmacht nicht berührt, weil § 35 Abs 1 ZPO gegenüber § 1024 ABGB lex specialis ist. Dies gilt unabhängig davon, ob der Rechtsstreit vor oder nach Konkurseröffnung (Eintritt der Prozessunfähigkeit) eingeleitet wurde.« Dazu RS0089385 (zuletzt 4 Ob 163/06h, 21. 11. 2006): »§26 Abs1 KO - ebenso §1024 erster Satz ABGB - wonach ein vom Gemeinschuldner erteilter Auftrag mit der Konkurseröffnung erlischt, gilt nur für Aufträge, die sich auf die Masse beziehen, also zu einer Schmälerung der Masse führen können. Dagegen werden Aufträge, die sich auf das konkursfreie Vermögen beziehen, durch die Konkurseröffnung nicht berührt.«

**Modell:** Das Modell hält zwei Lesarten (`LesartInsolvenz` des Moduls): Nach dem Wortlaut sind Vertretungshandlungen ab der Bekanntmachung der Insolvenzeröffnung nicht rechtswirksam; nach der Rechtsprechung gilt das nicht für die Prozessvollmacht und nicht für Aufträge, die sich nicht auf die Masse beziehen. Die Lesarten weichen nur in diesen Fällen ab (`lesarten_insolvenz_weichen_nur_ab`, `prozessvollmacht_beispiel`).

### § 1026: Dritter, der schon die Vollmacht nicht kannte
**Art:** Einschränkung

**Wortlaut:** § 1026 „Auch bleiben die mit einem Dritten, dem die Aufhebung der Vollmacht ohne sein Verschulden unbekannt war, geschlossenen Verträge verbindlich, und der Gewaltgeber kann sich nur bey dem Gewalthaber, der die Aufhebung verschwiegen hat, wegen seines Schadens erhohlen.“ (`NOR12018755`)

**Rechtsprechung:** OGH RS0019982 (zuletzt 5 Ob 621/80, 17. 11. 1981): »§ 1026 ABGB ist zugunsten dessen nicht anzuwenden, der schon die Vollmacht nicht kannte.«

**Modell:** Das Modell hält zwei Lesarten (`LesartDritter` des Moduls): Nach dem Wortlaut bleibt der Vertrag verbindlich, wenn dem Dritten die Aufhebung ohne sein Verschulden unbekannt war; nach der Rechtsprechung nicht zugunsten dessen, der schon die Vollmacht nicht kannte. Die Lesarten weichen nur ab, wenn der Dritte die Vollmacht nicht kannte (`lesarten_dritter_weichen_nur_ab`, `dritter_beispiel`).

**Wortlautfragen ohne Rechtssatz oder mit einem Rechtssatz, der nicht widerspricht** (nicht als Spannung geführt):
* § 1025 nennt nur Widerruf, Aufkündung und Tod als Aufhebungsgründe; § 1026 beginnt mit „Auch“ und nennt den Grund der Aufhebung nicht. RS0108793 und RS0108795 wenden § 1026 auch bei Insolvenz an. Das Modell macht § 1026 nicht vom Aufhebungsgrund abhängig (RS0025083 spricht von den Fällen des § 1025).
* § 1026 sagt „ohne sein Verschulden unbekannt“; wer das beweist, sagt der Wortlaut nicht; RS0019978 legt die Beweislast dem Vertretenen auf. Das Modell führt es als Wertung und nimmt die Beweislast nicht auf.
* § 1021 sagt „unvorgesehenes und unvermeidliches Hinderniß“; was das ist, sagt der Wortlaut nicht. Das Modell führt es als Wertung.
* § 1022 sagt „ohne offenbaren Nachtheil der Erben“; ob ein Nachteil offenbar ist, ist Wertung (offen).
* § 1024 sagt „ab der Bekanntmachung der Insolvenzeröffnung“; ob es auf den Tag oder die Uhrzeit ankommt, sagt der Wortlaut nicht. Das Modell liefert am Tag der Bekanntmachung selbst `offen` (Annahme 5).
* § 1020 sagt „einen der Bemühung angemessenen Theil der Belohnung“; die Höhe ist nicht modelliert.

## Befunde

* **§ 1020: Nach dem Wortlaut ist der Widerruf stets zulässig; der Machtgeber zahlt Kosten, Schaden und den angemessenen Teil der Belohnung, auch wenn ein Zufall die Vollendung verhindert; mit der Rechtsprechung bleibt bei zulässigem Widerrufsverzicht nur der Widerruf aus wichtigem Grund (`widerruf_lesarten`, `lesarten_widerruf_weichen_nur_ab`, `widerruf_beispiel`, `widerruf_summe`, `zufall_aendert_nichts`).**
* **§ 1021: Wer als Machthaber vor der Vollendung aufkündigt, ersetzt den Schaden, außer bei einem unvorgesehenen und unvermeidlichen Hindernis (`aufkuendigung_haftung`).**
* **§ 1022: Beim Tod des Gewaltgebers erlischt die Vollmacht in der Regel; sie besteht für die Vollendung fort, wenn sie sich auf den Sterbfall erstreckt oder die Unterbrechung offenbar nachteilig ist; beim Tod des Gewalthabers hebt der Wortlaut sie stets auf, die Rechtsprechung lässt Ausnahmen zu (`tod_gewaltgeber`, `tod_gewalthaber`, `lesarten_tod_weichen_nur_ab`).**
* **§ 1023: Nur die Erlöschung der Gemeinschaft hebt die von ihr ausgestellte oder übernommene Vollmacht auf (`koerperschaft_erloschen`).**
* **§ 1024: Handlungen vor der Bekanntmachung erfasst Satz 1 nicht, solche danach sind nicht rechtswirksam, am Tag der Bekanntmachung bleibt es offen; die Insolvenz des Machthabers beendet dessen Vollmacht (`insolvenz_grenze`, `lesarten_insolvenz_weichen_nur_ab`, `prozessvollmacht_beispiel`, `insolvenz_machthaber`).**
* **§ 1025: Nach Widerruf, Aufkündigung oder Tod sind unaufschiebbare Geschäfte fortzusetzen, solange keine andere Verfügung getroffen ist oder werden konnte; für die Gründe der §§ 1023 und 1024 nennt § 1025 keine Fortsetzungspflicht (`fortsetzung_grenzen`, `fortsetzung_nicht_bei_1023_1024`).**
* **§ 1026: Bleibt dem Dritten die Aufhebung ohne Verschulden unbekannt, bleibt der Vertrag nach dem Wortlaut verbindlich, nach der Rechtsprechung nicht zugunsten dessen, der schon die Vollmacht nicht kannte; der Gewaltgeber hat den Rückgriff nur gegen den Gewalthaber, der die Aufhebung verschwiegen hat (`dritter_geschuetzt1026`, `lesarten_dritter_weichen_nur_ab`, `dritter_beispiel`).**

**Annahmen:** (1) Die Tatsachen (etwa ob ein Verzicht vereinbart ist, ob der Gewalthaber vor der Vollendung aufkündigt, wer gestorben ist, ob die Gemeinschaft erloschen ist, ob der Dritte die Vollmacht kannte) sind Eingaben; unbestimmte Rechtsbegriffe („wichtiger Grund“, „offenbarer Nachtheil“, „unvorgesehenes und unvermeidliches Hinderniß“, „Geschäfte, welche keinen Aufschub leiden“, „ohne sein Verschulden unbekannt“) sind Wertungen (`ja`, `nein`, `offen`). (2) Den Teil der Belohnung nach § 1020 schuldet der Machtgeber nur, wenn eine Belohnung bedungen ist (§ 1004, siehe `ABGB.Bevollmaechtigung`); Beträge sind in Cent als natürliche Zahlen erfasst, die Teile der Zahlung sind Eingaben. (3) Die Erben und die Vollendung des Geschäftes durch den Gewalthaber im Einzelnen sind nicht modelliert; das Modell sagt nur, ob die Vollmacht aufgehoben wird. (4) Die Lesarten zu §§ 1020, 1022, 1024 und 1026 sind Parameter der Funktionen; welche gilt, entscheidet das Modell nicht. (5) Der Tag der Bekanntmachung der Insolvenzeröffnung ist ein Datum; die Uhrzeit ist nicht modelliert, am Tag der Bekanntmachung bleibt das Ergebnis offen. (6) Ein Widerrufsverzicht ohne über die Geschäftsbesorgung hinausreichenden Zweck oder ohne zeitliche Begrenzung bindet nicht (Umkehrschluss aus RS0031261 und RS0019779, nur in der Lesart mit Rechtsprechung).

## Nicht modelliert

* § 1020: Die Form des Widerrufs, die stillschweigende Einschränkung (RS0019359), die Abdingbarkeit des Satzes 1 im Übrigen (RS0019776), der Widerruf aus wichtigem Grund im Einzelnen (RS0019841), der Widerruf durch einzelne Miteigentümer, die Höhe des angemessenen Teils der Belohnung.
* § 1021: Die Höhe des Schadens; die Aufkündigung durch den Rechtsanwalt nach der RAO (RS0038709).
* § 1022: Die Abdingbarkeit (RS0019941), der Auftrag auf den Todesfall (RS0116356), die Handlungsunfähigkeit des Machtgebers (RS0019873), die Beschränkung der Geschäftsfähigkeit (RS0014632), die Erben und der ruhende Nachlass, die Hausverwaltungsvollmacht (RS0019903).
* § 1023: Die Wirkung von Spaltung und Verschmelzung (RS0129550) und der Auflösung einer Gesellschaft durch Tod eines Gesellschafters (RS0025183).
* § 1024: Die Prokura und die Organe von Gesellschaften (RS0111974), die Anweisung und Treuhandabwicklung, Masseforderungen (RS0119137).
* § 1025: Welche Geschäfte keinen Aufschub leiden im Einzelnen (RS0025206), Dauer der Fortsetzungspflicht des Hausverwalters (RS0125756).
* § 1026: Die Beweislast (RS0019978), die Zahlung an den insolventen Machthaber im Einzelnen (RS0108795), der Rückgriff gegen den Gewalthaber der Höhe nach.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1020–1026 ABGB, OGH RS0031261, RS0019921, RS0107344, RS0089385, RS0019982, RS0108793 | `lesarten_widerruf_weichen_nur_ab`, `lesarten_tod_weichen_nur_ab`, `insolvenz_grenze`, `lesarten_dritter_weichen_nur_ab`

namespace AustrianLawLean.ABGB.VollmachtEnde

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Widerruf (§ 1020) und Aufkündigung (§ 1021) -/

/-- Lesart zu § 1020 Satz 1 („nach Belieben“). -/
inductive LesartWiderruf where
  /-- Nur der Wortlaut: Der Machtgeber kann die Vollmacht nach Belieben widerrufen. -/
  | wortlaut
  /-- Mit RS0031261 und RS0019779: Ein Widerrufsverzicht ist wirksam, wenn mit der Bevollmächtigung ein über die Geschäftsbesorgung hinausreichender Zweck erreicht werden soll und die Unwiderruflichkeit zeitlich begrenzt ist; auch dann bleibt der Widerruf aus wichtigem Grund. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 1020 Satz 1: Ist der Widerruf der Vollmacht zulässig? Ergebnis `ja`: zulässig. Nach dem Wortlaut stets. Mit der Rechtsprechung: ohne Widerrufsverzicht ja; mit einem Verzicht, der einen über die Geschäftsbesorgung hinausreichenden Zweck verfolgt (`weitererZweck`) und zeitlich begrenzt ist (`zeitlichBegrenzt`), nur bei wichtigem Grund (`wichtigerGrund`, Wertung); ein Verzicht ohne weiteren Zweck oder ohne zeitliche Begrenzung bindet nicht (Annahme 6). -/
def widerrufZulaessig1020 (l : LesartWiderruf) (verzichtVereinbart weitererZweck zeitlichBegrenzt : Bool) (wichtigerGrund : Wertung) : Wertung :=
  match l with
  | .wortlaut => .ja
  | .mitRechtsprechung =>
    if verzichtVereinbart && weitererZweck && zeitlichBegrenzt then wichtigerGrund else .ja

/-- **Befund (§ 1020 Satz 1):** Nach dem Wortlaut ist der Widerruf stets zulässig. Mit der Rechtsprechung ist er es ohne wirksamen Verzicht; mit wirksamem Verzicht nur bei wichtigem Grund, sonst nicht. -/
theorem widerruf_lesarten (z b : Bool) (w : Wertung) :
    widerrufZulaessig1020 .wortlaut true z b w = .ja ∧ widerrufZulaessig1020 .mitRechtsprechung false z b w = .ja ∧
    widerrufZulaessig1020 .mitRechtsprechung true true true w = w := by
  simp [widerrufZulaessig1020]

/-- **Befund (Lesarten zu § 1020):** Die Lesarten weichen nur ab, wenn ein zeitlich begrenzter Verzicht mit weiterem Zweck vereinbart ist und der wichtige Grund nicht feststeht. -/
theorem lesarten_widerruf_weichen_nur_ab (v z b : Bool) (w : Wertung)
    (h : widerrufZulaessig1020 .wortlaut v z b w ≠ widerrufZulaessig1020 .mitRechtsprechung v z b w) :
    v = true ∧ z = true ∧ b = true ∧ w ≠ .ja := by
  cases v <;> cases z <;> cases b <;> cases w <;> simp_all [widerrufZulaessig1020]

/-- Beispiel (Spannung zu RS0031261): Zeitlich begrenzter Widerrufsverzicht mit weiterem Zweck, kein wichtiger Grund: nach dem Wortlaut widerruflich, nach der Rechtsprechung nicht; mit wichtigem Grund in beiden Lesarten. -/
theorem widerruf_beispiel :
    widerrufZulaessig1020 .wortlaut true true true .nein = .ja ∧ widerrufZulaessig1020 .mitRechtsprechung true true true .nein = .nein ∧
    widerrufZulaessig1020 .mitRechtsprechung true true true .ja = .ja := by
  decide

/-- § 1020: Es steht dem Machtgeber frei, die Vollmacht nach Belieben zu widerrufen; doch muss er dem Gewalthaber nicht nur die in der Zwischenzeit gehabten Kosten und den sonst erlittenen Schaden ersetzen, sondern auch einen der Bemühung angemessenen Teil der Belohnung entrichten. Das gilt auch, wenn die Vollendung des Geschäftes durch einen Zufall verhindert worden ist (Parameter `_zufallVerhindert`, ohne Einfluss). `belohnungBedungen`: Belohnung bedungen (§ 1004); fehlt sie, gibt es keinen Teil der Belohnung (Annahme 2). Summe in Cent. -/
def widerrufZahlung1020 (belohnungBedungen : Bool) (kostenCent schadenCent belohnungsanteilCent : Nat) (_zufallVerhindert : Bool) : Nat :=
  kostenCent + schadenCent + (if belohnungBedungen then belohnungsanteilCent else 0)

/-- **Befund (§ 1020):** Bei entgeltlichem Vertrag zahlt der Machtgeber nach dem Widerruf Kosten, Schaden und den angemessenen Teil der Belohnung; ohne Belohnung nur Kosten und Schaden. -/
theorem widerruf_summe (k s b : Nat) (z : Bool) :
    widerrufZahlung1020 true k s b z = k + s + b ∧ widerrufZahlung1020 false k s b z = k + s := by
  simp [widerrufZahlung1020]

/-- **Befund (§ 1020 Satz 2):** Ob der Zufall die Vollendung verhindert hat, ändert die Zahlung nicht. -/
theorem zufall_aendert_nichts (e : Bool) (k s b : Nat) (z z' : Bool) :
    widerrufZahlung1020 e k s b z = widerrufZahlung1020 e k s b z' := by
  simp [widerrufZahlung1020]

/-- § 1021: Auch der Machthaber kann die angenommene Vollmacht aufkündigen. Wenn er sie aber vor Vollendung des ihm aufgetragenen oder auf Grund der allgemeinen Vollmacht angefangenen Geschäftes aufkündigt, so muss er, wenn nicht ein unvorhergesehenes und unvermeidliches Hindernis eingetreten ist, allen daraus entstandenen Schaden ersetzen. Ergebnis `ja`: ersatzpflichtig dem Grunde nach. -/
def ersatzpflichtig1021 (vorVollendung : Bool) (unvorhergesehenesUnvermeidlichesHindernis : Wertung) : Wertung :=
  if vorVollendung then unvorhergesehenesUnvermeidlichesHindernis.nicht else .nein

/-- **Befund (§ 1021):** Vor der Vollendung haftet der Machthaber für den Schaden, außer bei einem unvorhergesehenen und unvermeidlichen Hindernis; nach der Vollendung trifft ihn § 1021 nicht. -/
theorem aufkuendigung_haftung :
    ersatzpflichtig1021 true .nein = .ja ∧ ersatzpflichtig1021 true .ja = .nein ∧ ersatzpflichtig1021 true .offen = .offen ∧
    ersatzpflichtig1021 false .nein = .nein := by
  decide

/-! ## Tod (§ 1022) und Erlöschen der Gemeinschaft (§ 1023) -/

/-- Wer gestorben ist (§ 1022). -/
inductive Verstorbener where
  | gewaltgeber
  | gewalthaber
  deriving DecidableEq, Repr

/-- Lesart zu § 1022 beim Tod des Gewalthabers. -/
inductive LesartTod where
  /-- Nur der Wortlaut: Die Vollmacht wird in der Regel durch den Tod des Gewalthabers aufgehoben; die Ausnahmen des Satzes 2 betreffen die Vollendung durch den Gewalthaber nach dem Tod des Gewaltgebers. -/
  | wortlaut
  /-- Mit RS0019921: Das Fortbestehen kann sich aus der Natur des Geschäftes, der Absicht der Parteien und der Übung des redlichen Verkehrs ergeben. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 1022: In der Regel wird die Vollmacht sowohl durch den Tod des Gewaltgebers als des Gewalthabers aufgehoben. Lässt sich aber das angefangene Geschäft ohne offenbaren Nachteil der Erben nicht unterbrechen (`unterbrechungBringtOffenbarenNachteil`), oder erstreckt sich die Vollmacht selbst auf den Sterbefall des Gewaltgebers (`auchAufSterbefall`), so hat der Gewalthaber das Recht und die Pflicht, das Geschäft zu vollenden. Ergebnis `ja`: Die Vollmacht wird aufgehoben; `nein`: Der Gewalthaber vollendet. Beim Tod des Gewalthabers kann nur die Rechtsprechung ein Fortbestehen begründen (`fortbestandNachRechtsprechung`: Natur, Absicht, Übung). -/
def aufgehoben1022 (l : LesartTod) (wer : Verstorbener) (unterbrechungBringtOffenbarenNachteil : Wertung) (auchAufSterbefall fortbestandNachRechtsprechung : Bool) : Wertung :=
  match wer with
  | .gewaltgeber => if auchAufSterbefall then .nein else unterbrechungBringtOffenbarenNachteil.nicht
  | .gewalthaber =>
    match l with
    | .wortlaut => .ja
    | .mitRechtsprechung => if fortbestandNachRechtsprechung then .nein else .ja

/-- **Befund (§ 1022 Satz 2):** Beim Tod des Gewaltgebers erlischt die Vollmacht in der Regel; sie besteht für die Vollendung fort, wenn sie sich auf den Sterbefall erstreckt oder die Unterbrechung offenbar nachteilig ist. -/
theorem tod_gewaltgeber (l : LesartTod) (f : Bool) :
    aufgehoben1022 l .gewaltgeber .nein false f = .ja ∧ aufgehoben1022 l .gewaltgeber .ja false f = .nein ∧
    aufgehoben1022 l .gewaltgeber .nein true f = .nein ∧ aufgehoben1022 l .gewaltgeber .offen false f = .offen := by
  cases l <;> cases f <;> decide

/-- **Befund (§ 1022 Satz 1):** Beim Tod des Gewalthabers wird die Vollmacht nach dem Wortlaut stets aufgehoben, nach der Rechtsprechung nur, wenn sie nicht nach Natur, Absicht und Übung fortbesteht. -/
theorem tod_gewalthaber (u : Wertung) (a : Bool) :
    aufgehoben1022 .wortlaut .gewalthaber u a true = .ja ∧ aufgehoben1022 .mitRechtsprechung .gewalthaber u a false = .ja ∧
    aufgehoben1022 .mitRechtsprechung .gewalthaber u a true = .nein := by
  simp [aufgehoben1022]

/-- **Befund (Lesarten zu § 1022):** Die Lesarten weichen nur beim Tod des Gewalthabers ab und nur, wenn die Rechtsprechung ein Fortbestehen annimmt. -/
theorem lesarten_tod_weichen_nur_ab (w : Verstorbener) (u : Wertung) (a f : Bool)
    (h : aufgehoben1022 .wortlaut w u a f ≠ aufgehoben1022 .mitRechtsprechung w u a f) : w = .gewalthaber ∧ f = true := by
  cases w <;> cases f <;> simp_all [aufgehoben1022]

/-- § 1023: Die von einem Körper (einer Gemeinschaft) ausgestellten und übernommenen Vollmachten werden durch die Erlöschung der Gemeinschaft aufgehoben. -/
def aufgehoben1023 (vonGemeinschaftAusgestelltOderUebernommen gemeinschaftErloschen : Bool) : Bool :=
  vonGemeinschaftAusgestelltOderUebernommen && gemeinschaftErloschen

/-- **Befund (§ 1023):** Nur die Erlöschung der Gemeinschaft hebt die von ihr ausgestellte oder übernommene Vollmacht auf. -/
theorem koerperschaft_erloschen :
    aufgehoben1023 true true = true ∧ aufgehoben1023 true false = false ∧ aufgehoben1023 false true = false := by
  decide

/-! ## Insolvenzverfahren (§ 1024) -/

/-- Lesart zu § 1024 Satz 1: Wortlaut oder mit RS0107344, RS0019967 (Prozessvollmacht) und RS0089385 (nur Aufträge, die die Masse betreffen). -/
inductive LesartInsolvenz where
  | wortlaut
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 1024 Satz 1: Wird über das Vermögen des Machtgebers das Insolvenzverfahren eröffnet, so sind Vertretungshandlungen des Machthabers ab der Bekanntmachung der Insolvenzeröffnung nicht rechtswirksam. Ergebnis `ja`: nicht rechtswirksam; `nein`: § 1024 Satz 1 erfasst die Handlung nicht (Handlung vor dem Tag der Bekanntmachung, keine Eröffnung; nach der Rechtsprechung auch Prozessvollmacht und Vollmacht für das insolvenzfreie Vermögen); `offen` am Tag der Bekanntmachung selbst (die Uhrzeit ist nicht modelliert, Annahme 5). -/
def nichtRechtswirksam1024 (l : LesartInsolvenz) (bekanntmachungDerEroeffnung : Option Datum) (handlung : Datum) (prozessvollmacht betrifftMasse : Bool) : Wertung :=
  if l = .mitRechtsprechung ∧ (prozessvollmacht = true ∨ betrifftMasse = false) then .nein
  else match bekanntmachungDerEroeffnung with
    | none => .nein
    | some b => if Datum.lt b handlung then .ja else if Datum.lt handlung b then .nein else .offen

/-- § 1024 Satz 2: Durch die Eröffnung des Insolvenzverfahrens über das Vermögen des Machthabers erlischt dessen Vollmacht. -/
def erloschen1024 (insolvenzueberMachthaberEroeffnet : Bool) : Bool := insolvenzueberMachthaberEroeffnet

/-- **Befund (§ 1024 Satz 1):** Handlungen vor dem Tag der Bekanntmachung erfasst die Vorschrift nicht, solche danach sind nicht rechtswirksam, am Tag der Bekanntmachung bleibt es offen (für eine Vollmacht, die die Masse betrifft und keine Prozessvollmacht ist, in beiden Lesarten). -/
theorem insolvenz_grenze (l : LesartInsolvenz) :
    nichtRechtswirksam1024 l (some ⟨2027, 4, 10⟩) ⟨2027, 4, 9⟩ false true = .nein ∧ nichtRechtswirksam1024 l (some ⟨2027, 4, 10⟩) ⟨2027, 4, 10⟩ false true = .offen ∧
    nichtRechtswirksam1024 l (some ⟨2027, 4, 10⟩) ⟨2027, 4, 11⟩ false true = .ja ∧ nichtRechtswirksam1024 l none ⟨2027, 4, 11⟩ false true = .nein := by
  cases l <;> decide +kernel

/-- **Befund (Lesarten zu § 1024):** Die Lesarten weichen nur ab bei einer Prozessvollmacht oder einer Vollmacht, die das insolvenzfreie Vermögen betrifft. -/
theorem lesarten_insolvenz_weichen_nur_ab (b : Option Datum) (h : Datum) (p m : Bool)
    (hne : nichtRechtswirksam1024 .wortlaut b h p m ≠ nichtRechtswirksam1024 .mitRechtsprechung b h p m) :
    p = true ∨ m = false := by
  cases p <;> cases m <;> simp_all [nichtRechtswirksam1024]

/-- Beispiel (Spannung zu RS0107344): Eine Prozessvollmacht, Handlung nach der Bekanntmachung: nach dem Wortlaut nicht rechtswirksam, nach der Rechtsprechung nicht von § 1024 Satz 1 erfasst. -/
theorem prozessvollmacht_beispiel :
    nichtRechtswirksam1024 .wortlaut (some ⟨2027, 4, 10⟩) ⟨2027, 4, 11⟩ true true = .ja ∧
    nichtRechtswirksam1024 .mitRechtsprechung (some ⟨2027, 4, 10⟩) ⟨2027, 4, 11⟩ true true = .nein := by
  decide +kernel

/-- **Befund (§ 1024 Satz 2):** Das Insolvenzverfahren über den Machthaber beendet dessen Vollmacht; sonst nicht (nach § 1024). -/
theorem insolvenz_machthaber :
    erloschen1024 true = true ∧ erloschen1024 false = false := by
  decide

/-! ## Fortsetzung und Schutz des Dritten (§§ 1025, 1026) -/

/-- Grund der Aufhebung der Vollmacht. -/
inductive Aufhebung where
  /-- Widerruf (§ 1020). -/
  | widerruf
  /-- Aufkündigung (§ 1021). -/
  | aufkuendigung
  /-- Tod des Gewaltgebers (§ 1022). -/
  | todGewaltgeber
  /-- Tod des Gewalthabers (§ 1022). -/
  | todGewalthaber
  /-- Erlöschung der Gemeinschaft (§ 1023). -/
  | gemeinschaftErloschen
  /-- Insolvenzverfahren (§ 1024). -/
  | insolvenz
  deriving DecidableEq, Repr

/-- § 1025: Wird die Vollmacht durch Widerruf, Aufkündigung oder durch den Tod des Gewaltgebers oder Gewalthabers aufgehoben, so müssen doch die Geschäfte, die keinen Aufschub leiden, so lange fortgesetzt werden, bis vom Machtgeber oder dessen Erben eine andere Verfügung getroffen worden ist oder füglich getroffen werden konnte (`andereVerfuegungMoeglich`). Ergebnis `ja`: Die Fortsetzung ist geschuldet; `nein`: nicht (nach § 1025); die Aufhebungsgründe der §§ 1023 und 1024 nennt § 1025 nicht (`nein`, Wortlautfrage). -/
def fortsetzungGeschuldet1025 (grund : Aufhebung) (keinAufschub : Wertung) (andereVerfuegungMoeglich : Bool) : Wertung :=
  match grund with
  | .widerruf | .aufkuendigung | .todGewaltgeber | .todGewalthaber =>
    if andereVerfuegungMoeglich then .nein else keinAufschub
  | .gemeinschaftErloschen | .insolvenz => .nein

/-- Lesart zu § 1026 für den Dritten, der die Vollmacht selbst nicht kannte. -/
inductive LesartDritter where
  /-- Nur der Wortlaut: dem die Aufhebung der Vollmacht ohne sein Verschulden unbekannt war. -/
  | wortlaut
  /-- Mit RS0019982: nicht zugunsten dessen, der schon die Vollmacht nicht kannte. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 1026 Satz 1: Die mit einem Dritten, dem die Aufhebung der Vollmacht ohne sein Verschulden unbekannt war, geschlossenen Verträge bleiben verbindlich. Ergebnis `ja`: Der Vertrag bleibt verbindlich; `nein`: nicht nach § 1026; `offen`, wenn das Nichtverschulden (Wertung) offen ist. -/
def bleibtVerbindlich1026 (l : LesartDritter) (dritterKannteVollmacht : Bool) (aufhebungOhneVerschuldenUnbekannt : Wertung) : Wertung :=
  match l with
  | .wortlaut => aufhebungOhneVerschuldenUnbekannt
  | .mitRechtsprechung => if dritterKannteVollmacht then aufhebungOhneVerschuldenUnbekannt else .nein

/-- § 1026 Satz 2: Der Gewaltgeber kann sich nur bei dem Gewalthaber, der die Aufhebung verschwiegen hat, wegen seines Schadens erholen. -/
def regressGegenGewalthaber1026 (aufhebungVerschwiegen : Bool) : Bool := aufhebungVerschwiegen

/-- **Befund (§ 1025):** Nach Widerruf, Aufkündigung oder Tod sind unaufschiebbare Geschäfte fortzusetzen, solange keine andere Verfügung getroffen ist oder werden konnte; danach nicht; bei den Gründen der §§ 1023 und 1024 trifft § 1025 keine Aussage. -/
theorem fortsetzung_grenzen (g : Aufhebung) :
    (g = .widerruf ∨ g = .aufkuendigung ∨ g = .todGewaltgeber ∨ g = .todGewalthaber) →
      fortsetzungGeschuldet1025 g .ja false = .ja ∧ fortsetzungGeschuldet1025 g .ja true = .nein ∧ fortsetzungGeschuldet1025 g .nein false = .nein ∧
      fortsetzungGeschuldet1025 g .offen false = .offen := by
  intro h
  rcases h with rfl | rfl | rfl | rfl <;> decide

/-- **Befund (§ 1025):** Bei Erlöschen der Gemeinschaft oder Insolvenzverfahren nennt § 1025 keine Fortsetzungspflicht. -/
theorem fortsetzung_nicht_bei_1023_1024 (k : Wertung) (a : Bool) :
    fortsetzungGeschuldet1025 .gemeinschaftErloschen k a = .nein ∧ fortsetzungGeschuldet1025 .insolvenz k a = .nein := by
  simp [fortsetzungGeschuldet1025]

/-- **Befund (§ 1026):** Bleibt dem Dritten die Aufhebung ohne Verschulden unbekannt, bleibt der Vertrag verbindlich; kennt er sie oder hätte er sie kennen müssen, nicht; bei offener Frage offen. Der Gewaltgeber hat den Rückgriff nur gegen den Gewalthaber, der die Aufhebung verschwiegen hat. -/
theorem dritter_geschuetzt1026 (k : Bool) :
    bleibtVerbindlich1026 .wortlaut k .ja = .ja ∧ bleibtVerbindlich1026 .wortlaut k .nein = .nein ∧ bleibtVerbindlich1026 .wortlaut k .offen = .offen ∧
    regressGegenGewalthaber1026 true = true ∧ regressGegenGewalthaber1026 false = false := by
  simp [bleibtVerbindlich1026, regressGegenGewalthaber1026]

/-- **Befund (Lesarten zu § 1026):** Die Lesarten weichen nur ab, wenn der Dritte die Vollmacht nicht kannte und die Unkenntnis der Aufhebung nicht feststehend verneint ist. -/
theorem lesarten_dritter_weichen_nur_ab (k : Bool) (w : Wertung)
    (h : bleibtVerbindlich1026 .wortlaut k w ≠ bleibtVerbindlich1026 .mitRechtsprechung k w) : k = false ∧ w ≠ .nein := by
  cases k <;> cases w <;> simp_all [bleibtVerbindlich1026]

/-- Beispiel (Spannung zu RS0019982): Ein Dritter, der die Vollmacht nie kannte, aber auch die Aufhebung ohne Verschulden nicht kannte. -/
theorem dritter_beispiel :
    bleibtVerbindlich1026 .wortlaut false .ja = .ja ∧ bleibtVerbindlich1026 .mitRechtsprechung false .ja = .nein ∧
    bleibtVerbindlich1026 .mitRechtsprechung true .ja = .ja := by
  decide

end AustrianLawLean.ABGB.VollmachtEnde
