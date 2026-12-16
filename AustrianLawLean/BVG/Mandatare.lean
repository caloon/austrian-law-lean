import AustrianLawLean.BVG.Verfassungsgesetz
import AustrianLawLean.GOGNR.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abgeordnete und Bundesratsmitglieder: Mandat, Immunität, Unvereinbarkeit, Bezüge (Art 56 bis 59b B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 56 (`NOR40045780`), Art. 57 (`NOR40166547`), Art. 58 (`NOR12002732`), Art. 59 (`NOR12015131`), Art. 59a (`NOR40045782`), Art. 59b (`NOR40152503`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: die erneute Zuweisung des Mandats an Mitglieder der Bundesregierung (Art 56 Abs 2 bis 4, Frist von acht Tagen), die berufliche und die außerberufliche Immunität der Abgeordneten (Art 57: Zustimmungserfordernisse, Zustimmungsfiktion nach acht Wochen ohne die tagungsfreie Zeit, Ende der Immunität), die Immunität der Bundesratsmitglieder (Art 58), die Unvereinbarkeit der Mandate (Art 59), die Bezüge öffentlich Bediensteter mit Mandat (Art 59a, Grenze von 75 vH) und die Kommission zur Kontrolle der Bezüge (Art 59b). Die Fristenrechnung der tagungsfreien Zeit stammt aus dem Modul `GOGNR.Fristen`, die Zahl der Mitglieder des Nationalrates aus `BVG.Verfassungsgesetz`. Die Artikel 24 bis 55 (Nationalrat, Bundesrat, Gesetzgebung im Einzelnen) bearbeitet ein anderes Paket; was dieses Modul davon braucht (Art 28 tagungsfreie Zeit, Art 30 Zahl der Präsidenten, Art 53 Abs 3 Erhebungen), steht nur im Text oder als Parameter.

Zitate:
* **Art. 56 B-VG:**
  * Art 56 Abs 1: „Die Mitglieder des Nationalrates und die Mitglieder des Bundesrates sind bei der Ausübung dieses Berufes an keinen Auftrag gebunden.“
  * Art 56 Abs 2: „Hat ein Mitglied der Bundesregierung oder ein Staatssekretär auf sein Mandat als Mitglied des Nationalrates verzichtet, so ist ihm nach dem Ausscheiden aus diesem Amt, in den Fällen des Art. 71 nach der Enthebung von der Betrauung mit der Fortführung der Verwaltung, von der zuständigen Wahlbehörde das Mandat erneut zuzuweisen, wenn der Betreffende nicht gegenüber der Wahlbehörde binnen acht Tagen auf die Wiederausübung des Mandates verzichtet hat.“
  * Art 56 Abs 3: „Durch diese erneute Zuweisung endet das Mandat jenes Mitgliedes des Nationalrates, welches das Mandat des vorübergehend ausgeschiedenen Mitgliedes innegehabt hat, sofern nicht ein anderes Mitglied des Nationalrates, das später in den Nationalrat eingetreten ist, bei seiner Berufung auf sein Mandat desselben Wahlkreises gegenüber der Wahlbehörde die Erklärung abgegeben hat, das Mandat vertretungsweise für das vorübergehend ausgeschiedene Mitglied des Nationalrates ausüben zu wollen.“
  * Art 56 Abs 4: „Abs. 2 und 3 gelten auch, wenn ein Mitglied der Bundesregierung oder ein Staatssekretär die Wahl zum Mitglied des Nationalrates nicht angenommen hat.“
* **Art. 57 B-VG:**
  * Art 57 Abs 1 Satz 1: „Die Mitglieder des Nationalrates dürfen wegen der in Ausübung ihres Berufes geschehenen Abstimmungen niemals verantwortlich gemacht werden.“
  * Art 57 Abs 1 Satz 2: „Wegen der in diesem Beruf gemachten mündlichen oder schriftlichen Äußerungen dürfen sie nur vom Nationalrat verantwortlich gemacht werden; dies gilt nicht bei behördlicher Verfolgung wegen Verleumdung oder wegen einer nach dem Bundesgesetz über die Informationsordnung des Nationalrates und des Bundesrates strafbaren Handlung.“
  * Art 57 Abs 2 Satz 1: „Die Mitglieder des Nationalrates dürfen wegen einer strafbaren Handlung - den Fall der Ergreifung auf frischer Tat bei Verübung eines Verbrechens ausgenommen - nur mit Zustimmung des Nationalrates verhaftet werden.“
  * Art 57 Abs 2 Satz 2: „Desgleichen bedürfen Hausdurchsuchungen bei Mitgliedern des Nationalrates der Zustimmung des Nationalrates.“
  * Art 57 Abs 3 Satz 1: „Ansonsten dürfen Mitglieder des Nationalrates ohne Zustimmung des Nationalrates wegen einer strafbaren Handlung nur dann behördlich verfolgt werden, wenn diese offensichtlich in keinem Zusammenhang mit der politischen Tätigkeit des betreffenden Abgeordneten steht.“
  * Art 57 Abs 3 Satz 2: „Die Behörde hat jedoch eine Entscheidung des Nationalrates über das Vorliegen eines solchen Zusammenhanges einzuholen, wenn dies der betreffende Abgeordnete oder ein Drittel der Mitglieder des mit diesen Angelegenheiten betrauten ständigen Ausschusses verlangt.“
  * Art 57 Abs 3 Satz 3: „Im Falle eines solchen Verlangens hat jede behördliche Verfolgungshandlung sofort zu unterbleiben oder ist eine solche abzubrechen.“
  * Art 57 Abs 4 Satz 1: „Die Zustimmung des Nationalrates gilt in allen diesen Fällen als erteilt, wenn der Nationalrat über ein entsprechendes Ersuchen der zur Verfolgung berufenen Behörde nicht innerhalb von acht Wochen entschieden hat; zum Zweck der rechtzeitigen Beschlussfassung des Nationalrates hat der Präsident ein solches Ersuchen spätestens am vorletzten Tag dieser Frist zur Abstimmung zu stellen.“
  * Art 57 Abs 4 Satz 2: „Die tagungsfreie Zeit wird in diese Frist nicht eingerechnet.“
  * Art 57 Abs 5 Satz 1: „Im Falle der Ergreifung auf frischer Tat bei Verübung eines Verbrechens hat die Behörde dem Präsidenten des Nationalrates sogleich die geschehene Verhaftung bekanntzugeben.“
  * Art 57 Abs 5 Satz 2: „Wenn es der Nationalrat oder in der tagungsfreien Zeit der mit diesen Angelegenheiten betraute ständige Ausschuss verlangt, muss die Haft aufgehoben oder die Verfolgung überhaupt unterlassen werden.“
  * Art 57 Abs 6: „Die Immunität der Abgeordneten endigt mit dem Tag des Zusammentrittes des neugewählten Nationalrates, bei Organen des Nationalrates, deren Funktion über diesen Zeitpunkt hinausgeht, mit dem Erlöschen dieser Funktion.“
  * Art 57 Abs 7: „Die näheren Bestimmungen trifft das Bundesgesetz über die Geschäftsordnung des Nationalrates.“
* **Art. 58 B-VG:**
  * Art 58: „Die Mitglieder des Bundesrates genießen während der ganzen Dauer ihrer Funktion die Immunität von Mitgliedern des Landtages, der sie entsendet hat.“
* **Art. 59 B-VG:**
  * Art 59: „Kein Mitglied des Nationalrates, des Bundesrates oder des Europäischen Parlamentes kann gleichzeitig einem der beiden anderen Vertretungskörper angehören.“
* **Art. 59a B-VG:**
  * Art 59a Abs 1: „Dem öffentlich Bediensteten ist, wenn er sich um ein Mandat im Nationalrat bewirbt, die für die Bewerbung um das Mandat erforderliche freie Zeit zu gewähren.“
  * Art 59a Abs 2 Satz 1: „Der öffentlich Bedienstete, der Mitglied des Nationalrates oder des Bundesrates ist, ist auf seinen Antrag in dem zur Ausübung seines Mandates erforderlichen Ausmaß dienstfrei oder außer Dienst zu stellen.“
  * Art 59a Abs 2 Satz 2: „Während der Dienstfreistellung gebühren die Dienstbezüge in dem Ausmaß, das der im Dienstverhältnis tatsächlich erbrachten Arbeitsleistung entspricht, höchstens aber 75 vH der Dienstbezüge; diese Grenze gilt auch, wenn weder die Dienstfreistellung noch die Außerdienststellung in Anspruch genommen wird.“
  * Art 59a Abs 2 Satz 3: „Die Außerdienststellung bewirkt den Entfall der Dienstbezüge.“
  * Art 59a Abs 3 Satz 1: „Kann ein öffentlich Bediensteter wegen der Ausübung seines Mandates an seinem bisherigen Arbeitsplatz nicht eingesetzt werden, so hat er Anspruch darauf, dass ihm eine zumutbar gleichwertige - mit seiner Zustimmung auch eine nicht gleichwertige - Tätigkeit zugewiesen wird.“
  * Art 59a Abs 3 Satz 2: „Die Dienstbezüge richten sich nach der vom Bediensteten tatsächlich ausgeübten Tätigkeit.“
* **Art. 59b B-VG:**
  * Art 59b Abs 1 Satz 1: „Zur Kontrolle der Bezüge von öffentlich Bediensteten, die zu Mitgliedern des Nationalrates oder des Bundesrates gewählt wurden, wird bei der Parlamentsdirektion eine Kommission eingerichtet.“
  * Art 59b Abs 1 Satz 2: „Der Kommission gehören an:“
  * Art 59b Abs 1 Z 1: „je ein von jedem Präsidenten des Nationalrates namhaft gemachter Vertreter,“
  * Art 59b Abs 1 Z 2: „zwei vom Vorsitzenden des Bundesrates mit Zustimmung seiner Stellvertreter namhaft gemachte Vertreter,“
  * Art 59b Abs 1 Z 3: „zwei Vertreter der Länder,“
  * Art 59b Abs 1 Z 4: „zwei Vertreter der Gemeinden und“
  * Art 59b Abs 1 Z 5: „ein Mitglied, das früher ein richterliches Amt ausgeübt hat.“
  * Art 59b Abs 1 Schlussteil Satz 1: „Die Mitglieder gemäß Z 3 bis 5 sind vom Bundespräsidenten zu ernennen, wobei die Bundesregierung bei ihren Vorschlägen (Art. 67) im Falle der Z 3 an einen gemeinsamen Vorschlag der Landeshauptleute und im Falle der Z 4 an einen Vorschlag des Österreichischen Gemeindebundes und an einen Vorschlag des Österreichischen Städtebundes gebunden ist.“
  * Art 59b Abs 1 Schlussteil Satz 2: „Die Mitglieder der Kommission gemäß Z 1 bis 4 müssen Personen sein, die früher eine Funktion im Sinne des Art. 19 Abs. 2 ausgeübt haben.“
  * Art 59b Abs 1 Schlussteil Satz 3: „Mitglied der Kommission kann nicht sein, wer einen Beruf mit Erwerbsabsicht ausübt.“
  * Art 59b Abs 1 Schlussteil Satz 4: „Die Mitgliedschaft in der Kommission endet mit einer Gesetzgebungsperiode, jedoch nicht vor der Namhaftmachung oder Ernennung des neuen Mitgliedes.“
  * Art 59b Abs 2 Satz 1: „Die Kommission gibt auf Antrag eines öffentlich Bediensteten, der Mitglied des Nationalrates oder des Bundesrates ist, oder auf Antrag seiner Dienstbehörde eine Stellungnahme zu Meinungsverschiedenheiten ab, die in Vollziehung des Art. 59a oder in dessen Ausführung ergangener gesetzlicher Vorschriften zwischen dem öffentlich Bediensteten und seiner Dienstbehörde entstehen.“
  * Art 59b Abs 2 Satz 2: „Die Kommission gibt Stellungnahmen auch zu solchen Meinungsverschiedenheiten zwischen einem Richter und einem Senat oder einer Kommission im Sinne des Art. 87 Abs. 2 sowie zu Meinungsverschiedenheiten zwischen einem Mitglied des Nationalrates oder des Bundesrates und dem Präsidenten des Nationalrates in Vollziehung des Art. 30 Abs. 3 ab.“
  * Art 59b Abs 3 Satz 1: „Das Mitglied des Nationalrates oder des Bundesrates, das öffentlich Bediensteter ist, ist verpflichtet, der Kommission jährlich mitzuteilen, welche Regelung es betreffend seine Dienstfreistellung oder Außerdienststellung gemäß Art. 59a getroffen hat und auf welche Weise die von ihm zu erbringende Arbeitsleistung überprüft wird.“
  * Art 59b Abs 3 Satz 2: „Für Erhebungen der Kommission gilt Art. 53 Abs. 3 sinngemäß.“
  * Art 59b Abs 3 Satz 3: „Die Kommission gibt sich eine Geschäftsordnung.“
  * Art 59b Abs 3 Satz 4: „Die Kommission hat jährlich dem Nationalrat – soweit Mitglieder des Bundesrates betroffen sind, dem Bundesrat – einen Bericht zu erstatten, der zu veröffentlichen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 56 (1 Treffer), Art. 57 (24 Treffer, 10 gespeichert und gelesen; mehr als zehn Treffer, die übrigen nicht gelesen), Art. 58, 59, 59a und 59b (je 0 Treffer unter „B-VG Art58“ usw.; das heißt nur, dass unter diesen Normen nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH. Gelesen und nicht aufgenommen: RS0029774 (Art 56; betrifft die Freiheit von Gemeinderäten nach der NÖ Gemeindeordnung und die Entlassung eines Vertragsbediensteten, kein Beitrag zu Art 56 B-VG). Rechtssätze im Wortlaut:
* Art. 57, OGH **RS0053493** (`ECLI:AT:OGH0002:1987:RS0053493`, 2Ob668/87; 6Ob504/88; 9ObA277/88; 6Ob79/00m; 6Ob14/03g; 6Ob101/12i; 2012-06-22): »Die sachliche Reichweite der beruflichen Immunität, also der Sinn der Worte "in diesem Beruf", ist eng auszulegen und beschränkt sich auf Äußerungen der Abgeordneten im Rahmen ihrer Tätigkeit im Plenum oder in den Ausschüssen.« Das Modell: `Mandatare.inDiesemBeruf` (Plenum und Ausschüsse `ja`), siehe Spannungen.
* Art. 57, OGH **RS0053459** (`ECLI:AT:OGH0002:1987:RS0053459`, 2Ob668/87; 6Ob504/88; 7Ob607/90; 6Ob153/97m; 6Ob14/03g; 2003-06-26): »Äußerungen, die in Massenmedien oder bei Pressekonferenzen abgegeben werden, sind nicht durch die berufliche, sondern durch die außerberufliche Immunität geschützt.« Das Modell: `Mandatare.inDiesemBeruf` (Massenmedien `nein`).
* Art. 57, OGH **RS0113402** (`ECLI:AT:OGH0002:2000:RS0113402`, 6Ob79/00m; 6Ob101/12i; 2012-06-22): »Wenn ein Abgeordneter zum Nationalrat die im Plenum gemachten ehrverletzenden Äußerungen auf einer Pressekonferenz wiederholt, besteht weder der Schutz der beruflichen Immunität nach Art 57 B-VG noch der sachlichen Immunität nach Art 33 B-VG.« Das Modell: `Mandatare.pressekonferenz_nicht_beruflich` (Abs 1 greift für die Äußerung auf der Pressekonferenz nicht; der Rechtssatz nennt auch den Art 33 B-VG, den dieses Modul nicht behandelt).
* Art. 57, OGH **RS0113403** (`ECLI:AT:OGH0002:2000:RS0113403`, 6Ob79/00m; 2000-03-29): »Dass der Abgeordnete selbst, wo und wann immer er will, seine Äußerungen unter Immunitätsschutz wiederholen dürfte, hat mit dem Schutz der Berufsausübung des Abgeordneten nichts mehr zu tun und führt nur dazu, dass Politiker missliebige Personen ohne jede Verantwortlichkeit gegenüber dem Betroffenen nachhaltig schädigen könnten, wenn sie nur zuvor die Vorwürfe in einer Sitzung des Nationalrates geäußert haben. Das Interesse des Abgeordneten an der Aufdeckung von Missständen, ohne dass er kostenintensive Klageführungen befürchten müsste, ist durch die berufliche Immunität ausreichend gewahrt. Die Publizität des aufgedeckten Sachverhalts erscheint durch die sachliche Immunität der Berichterstattung Dritter gesichert. Art 33 B-VG ist keine Grundlage dafür, dass im Ergebnis die berufliche Immunität des Abgeordneten nach Art 57 B-VG ausgedehnt wird.« Begründung zum selben Ergebnis (die Wiederholung unter Immunitätsschutz gehört nicht zum Schutz der Berufsausübung); kein eigener Satz.
* Art. 57, OGH **RS0053490** (`ECLI:AT:OGH0002:1988:RS0053490`, 6Ob504/88; 9ObA277/88; 1989-01-11): »Die berufliche Immunität schließt zwar nach weitaus herrschender Auffassung auch jede zivilrechtliche Verantwortlichkeit aus, ist aber nach herrschender Ansicht auf Äußerungen im Vertretungskörper und seinen Ausschüssen beschränkt. Sie erfaßt die Äußerungen eines Abgeordneten in einer Pressekonferenz, mögen sie auch das Thema eines im Vertretungskörper behandelten Gegenstandes zum Inhalt haben, nicht. Die außerberufliche Immunität gewährt nach allgemeiner Ansicht keinesfalls Schutz vor der Geltendmachung bürgerlich - rechtlicher Verantwortlichkeit.« Das Modell: `Mandatare.schuetztVorZivilrechtlicherVerantwortung` (beruflich `true`, außerberuflich `false`).
* Art. 57, OGH **RS0053484** (`ECLI:AT:OGH0002:1993:RS0053484`, 9ObA321/92; 1993-02-24): »Die von einem Vertragsbediensteten erkennbar gegen den Gemeindesekretär öffentlich erhobenen Vorwürfe der Lüge und des Betruges bilden eine erhebliche Ehrverletzung eines Vorgesetzten im Sinne des § 39 Abs 2 lit b nö GdvBG, da damit der Rahmen sachlicher und gerechtfertigter Kritik in Beleidigungsabsicht überschritten wurde. Eine berufliche und außerberufliche Immunität für Mitglieder des Gemeinderates fehlt und auch die für Mitglieder der Gemeinderäte gleichfalls nicht geltende - außerberufliche Immunität nach Art 57 Abs 3 B-VG dem Abgeordneten zwar Schutz vor behördlicher Verfolgung wegen strafbare Handlungen, die nicht vom Schutz der beruflichen Immunität erfaßt sind und die mit der politischen Tätigkeit des betreffenden Abgeordneten in Zusammenhang stehen, bietet, aber keinen Schutz gegen zivilrechtliche Klagen, auch wenn diese politische Angelegenheiten betreffen.« Das Modell: `Mandatare.schuetztVorZivilrechtlicherVerantwortung` (außerberufliche Immunität: kein Schutz vor zivilrechtlichen Klagen); der Rechtssatz betrifft Gemeinderäte, die keine Immunität haben, und nennt Art 57 Abs 3 nur nebenbei.
* Art. 57, OGH **RS0053508** (`ECLI:AT:OGH0002:1990:RS0053508`, Bkd4/90; 1990-06-18): »Gemäß Art 57 Abs 3 B-VG (idF des B-VG BGBl 1979/134) dürfen Mitglieder des Nationalrates ohne Zustimmung des Nationalrates (und im Hinblick auf Art 96 B-VG Mitglieder eines Landtages ohne Zustimmung des Landtages) wegen einer strafbaren Handlung (worunter auch Handlungen zu verstehen sind, die von Disziplinarbehörden zu verfolgen sind; vgl SSt 55/42) nur dann verfolgt werden, wenn diese offensichtlich in keinem Zusammenhang mit der politischen Tätigkeit des betreffenden Abgeordneten stehen. Ob ein solcher Zusammenhang besteht, hat grundsätzlich die zur Verfolgung berufene Behörde als Vorfrage selbst zu entscheiden; sie hat jedoch die Entscheidung des Nationalrates (Landtages) darüber einzuholen, wenn dies der betreffende Abgeordnete oder ein Drittel der Mitglieder des mit diesen Angelegenheiten betrauten ständigen Ausschusses verlangt.« Das Modell: `Mandatare.entscheidungEinzuholen` (die Behörde entscheidet den Zusammenhang als Vorfrage selbst, außer auf Verlangen); der Rechtssatz rechnet auch Handlungen, die von Disziplinarbehörden zu verfolgen sind, zu den „strafbaren Handlungen“, das Modell bildet das nicht ab (die Frage, wer verfolgt, ist Eingabe).
* Art. 57, OGH **RS0131123** (`ECLI:AT:OGH0002:2016:RS0131123`, 17Os23/16k; 2016-12-06): »Die außerberufliche Immunität von Mitgliedern des Nationalrats ist ein (vorübergehendes) prozessuales Verfolgungshindernis, das mit Ende der Abgeordnetenstellung wegfällt und danach einer strafrechtlichen Verfolgung nicht mehr entgegensteht.« Das Modell: `Mandatare.hindertVerfolgung` (nach dem Ende der Abgeordnetenstellung kein Hindernis).
* Art. 57, OGH **RS0053510** (`ECLI:AT:OGH0002:1994:RS0053510`, 12Os177/93 (12Os178/93); 1994-03-17): »Das historisch gewachsene Instrument der außerberuflichen Immunität als Schutz des Parlaments gegen Funktionsbeeinträchtigungen durch Träger anderer Staatsgewalten gilt nach herrschender Lehre und Rechtsprechung als prozessual wirksames und vorübergehendes Verfolgungshindernis, das die Verfolgung eines Abgeordneten spätestens nach dessen Mandatsverlust nicht mehr hindert. Ihre Dauer ist mit dem Bestand der Mitgliedschaft zum Vertretungskörper, demnach als Ausfluß der Organstellung mit der Funktion als Abgeordneter - aber nicht mit der Legislaturperiode, Sitzungsperiode oder Wahlperiode oder Session - untrennbar verknüpft.« Das Modell: `Mandatare.hindertVerfolgung`; die Dauer hängt an der Mitgliedschaft, nicht an der Gesetzgebungsperiode (Art 57 Abs 6 setzt dasselbe Ende: den Zusammentritt des neugewählten Nationalrates).
* Art. 57, OGH **RS0053512** (`ECLI:AT:OGH0002:1994:RS0053512`, 12Os177/93 (12Os178/93); 1994-03-17): »Im Fall der Wiederwahl eines Abgeordneten zum Nationalrat (Landtag) wirkt die einmal rite erteilte Zustimmung des Nationalrates (Landtages) zur Strafverfolgung bis zur rechtskräftigen Beendigung des diese Tat betreffenden Strafverfahrens fort, ohne daß es einer nochmaligen Auslieferung des Abgeordneten durch den neu gewählten Vertretungskörper bedarf.« Das Modell: `Mandatare.verfolgungshindernis_faelle` (erteilte Zustimmung wirkt bei Wiederwahl fort).

## Spannungen

### Die berufliche Immunität gilt nur für Äußerungen im Plenum und in den Ausschüssen
**Art:** Höchstgericht

**Wortlaut:** Art 57 Abs 1 Satz 2 „Wegen der in diesem Beruf gemachten mündlichen oder schriftlichen Äußerungen dürfen sie nur vom Nationalrat verantwortlich gemacht werden“ (`NOR40166547`)

**Rechtsprechung:** OGH RS0053493 (`ECLI:AT:OGH0002:1987:RS0053493`): Die sachliche Reichweite der beruflichen Immunität »ist eng auszulegen und beschränkt sich auf Äußerungen der Abgeordneten im Rahmen ihrer Tätigkeit im Plenum oder in den Ausschüssen«. RS0053459 (`ECLI:AT:OGH0002:1987:RS0053459`): »Äußerungen, die in Massenmedien oder bei Pressekonferenzen abgegeben werden, sind nicht durch die berufliche, sondern durch die außerberufliche Immunität geschützt.«

**Modell:** Das Modell folgt der Rechtsprechung: Plenum und Ausschuss sind „in diesem Beruf“ (`ja`), Massenmedien nicht (`nein`), anderes bleibt `offen` (`Mandatare.inDiesemBeruf`). Dass anderes `offen` und nicht `nein` bleibt, ist vorsichtig: Nach „beschränkt sich auf“ in RS0053493 wäre für Klubräume oder ein Interview auch `nein` vertretbar; der Rechtssatz verlangt außerdem, dass die Äußerung im Rahmen der Tätigkeit liegt (Annahme 1). Der Satz `Mandatare.pressekonferenz_nicht_beruflich` zeigt, dass Abs 1 für eine Äußerung in Massenmedien nicht greift, gleich welche Handlung und welche Verfolgung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art 56 Abs 2 „binnen acht Tagen“: Wann die Frist beginnt, sagt der Text nicht; das Modell zählt vom Tag des Ausscheidens, der Enthebung oder der Nichtannahme (Tag 0) und lässt den Verzicht bis zum achten Tag gelten (`Mandatare.zuweisung_faelle`). Ein späterer Verzicht ändert die Zuweisung nach dem Wortlaut nicht.
* Art 56 Abs 3: Der Satz sagt, das Mandat des Vertreters ende „sofern nicht“ ein anderes später eingetretenes Mitglied erklärt hat, es vertretungsweise auszuüben. Welches Mandat dann endet, sagt der Text nicht; das Modell sagt nur, dass das Mandat des Vertreters nicht nach Abs 3 endet (`Mandatare.mandatDesVertretersEndet`).
* Art 57 Abs 3 Satz 1 „offensichtlich in keinem Zusammenhang“: Wertung ohne Voreinstellung (`Mandatare.zustimmungErforderlich`).
* Art 57 Abs 4 „innerhalb von acht Wochen“: Der Tag des Ersuchens zählt nicht mit, das Ende ist der Tag gleicher Benennung (wie in `GOGNR.Fristen`); eine Entscheidung am letzten Tag zählt noch. Die tagungsfreie Zeit ist Parameter (Art 28 gehört zu einem anderen Paket).
* Art 57 Abs 5 Satz 2: Das Verlangen des ständigen Ausschusses wirkt nach dem Text nur „in der tagungsfreien Zeit“; das Modell lässt das Verlangen des Nationalrates immer genügen (`Mandatare.haft_verlangen_faelle`).
* Art 57 Abs 6 „mit dem Tag des Zusammentrittes“: Ob die Immunität am Tag selbst noch besteht, sagt der Text nicht; das Modell führt beide Lesarten (`Mandatare.Lesart`, `Mandatare.lesarten_nur_am_tag`).
* Art 58: Die Immunität der Landtagsmitglieder bestimmen die Landesverfassungen der neun Länder; das Modell nimmt sie als Typparameter (`Mandatare.immunitaetBundesrat`).
* Art 59a Abs 2 Satz 2: Ohne Dienstfreistellung bestimmt der Satz nur die Obergrenze von 75 vH, nicht die Höhe (`none`); Rundungen sagt er nicht.
* Art 59b Abs 1 Z 1: Die Zahl der Mitglieder hängt von der Zahl der Präsidenten des Nationalrates ab (Parameter; Art 30 Abs 1 steht in einem anderen Paket).
* Art 59b Abs 3 Satz 4: „dem Nationalrat – soweit Mitglieder des Bundesrates betroffen sind, dem Bundesrat“: Der Satz lässt offen, ob der Bericht dem Bundesrat anstelle des Nationalrates oder zusätzlich zugeht; das Modell führt beide Lesarten (`Mandatare.berichts_lesarten`).

## Befunde

* **Erneute Zuweisung (`Mandatare.zuweisung`, `Mandatare.zuweisung_faelle`, `Mandatare.nicht_angenommene_wahl_wie_verzicht`, `Mandatare.mandatDesVertretersEndet`, `Mandatare.vertreter_faelle`):** Nach dem Ausscheiden oder der Enthebung ist das Mandat zuzuweisen, außer der Betreffende verzichtet binnen acht Tagen; die nicht angenommene Wahl steht dem Verzicht gleich; der Vertreter verliert sein Mandat, außer bei einer Vertretungserklärung.
* **Berufliche Immunität (`Mandatare.inDiesemBeruf`, `Mandatare.verantwortung`, `Mandatare.abstimmung_niemals`, `Mandatare.aeusserung_faelle`, `Mandatare.pressekonferenz_nicht_beruflich`, `Mandatare.schuetztVorZivilrechtlicherVerantwortung`):** Abstimmungen im Beruf niemals, Äußerungen nur der Nationalrat, außer bei Verleumdung und Informationsordnung; die Art der Verfolgung ist nur bei Äußerungen erheblich; Äußerungen in Massenmedien sind nicht beruflich geschützt.
* **Außerberufliche Immunität (`Mandatare.zustimmungErforderlich`, `Mandatare.zustimmung_faelle`, `Mandatare.entscheidungEinzuholen`, `Mandatare.drittel_grenze`, `Mandatare.verfolgungMussUnterbleiben`, `Mandatare.hindertVerfolgung`, `Mandatare.verfolgungshindernis_faelle`):** Die Verhaftung braucht die Zustimmung des Nationalrates, außer bei Ergreifung auf frischer Tat bei einem Verbrechen; die Hausdurchsuchung braucht sie immer; jede andere Verfolgung nur, wenn ein Zusammenhang mit der politischen Tätigkeit nicht offensichtlich fehlt; feststehend schlägt offen.
* **Zustimmungsfiktion (`Mandatare.zustimmungsfristEnde`, `Mandatare.spaetesteAbstimmung`, `Mandatare.zustimmungsstand`, `Mandatare.zustimmungsfrist_grenze`, `Mandatare.zustimmungsfrist_tagungsfrei`, `Mandatare.spaetesteAbstimmung_hemmung`):** Acht Wochen (56 Tage) ab dem Ersuchen ohne die tagungsfreie Zeit; am letzten Tag ist die Zustimmung noch ausstehend, am Tag danach gilt sie als erteilt; der Präsident hat spätestens am vorletzten zählenden Tag abstimmen zu lassen (mit Hemmung: Ersuchen am 21. 5. 2027 mit Sommerpause, Fristende 15. 9., vorletzter Tag 15. 7.; `Mandatare.spaetesteAbstimmung_hemmung`).
* **Frischer Tat (`Mandatare.verhaftungBekanntzugeben`, `Mandatare.haftAufzuheben`, `Mandatare.haft_verlangen_faelle`) und Ende der Immunität (`Mandatare.immunitaetsende`, `Mandatare.immunitaetBesteht`, `Mandatare.immunitaet_grenze`):** Das Verlangen des Ausschusses wirkt nur in der tagungsfreien Zeit; die Immunität endet mit dem Zusammentritt des neuen Nationalrates, bei längerer Funktion mit deren Erlöschen.
* **Bundesrat und Unvereinbarkeit (`Mandatare.immunitaetBundesrat`, `Mandatare.zugehoerigkeitenVereinbar`, `Mandatare.unvereinbarkeit_faelle`):** Die Mitglieder des Bundesrates haben die Immunität der Landtagsmitglieder; höchstens eine der drei Zugehörigkeiten ist vereinbar.
* **Öffentlich Bedienstete (`Mandatare.freieZeitFuerBewerbung`, `Mandatare.freistellungGeboten`, `Mandatare.bezugsanteilVH`, `Mandatare.hoechstanteilVH`, `Mandatare.bezugsanteil_faelle`, `Mandatare.bezugsanteil_unter_grenze`, `Mandatare.zuweisungGetragen`, `Mandatare.zuweisung_getragen_faelle`, `Mandatare.massgeblicheTaetigkeit`):** Bei Dienstfreistellung gebühren höchstens 75 vH, bei Außerdienststellung nichts; die Zuweisung nach Abs 3 ist nur getragen, wenn der Bedienstete wegen des Mandats am bisherigen Arbeitsplatz nicht eingesetzt werden kann, mit Zustimmung auch eine nicht gleichwertige Tätigkeit, sonst bleibt der Fall offen; die Bezüge folgen der tatsächlichen Tätigkeit.
* **Kommission (`Mandatare.mitgliederzahl`, `Mandatare.mitgliederzahl_faelle`, `Mandatare.voraussetzungenErfuellt`, `Mandatare.mitgliedschaftBesteht`, `Mandatare.antragsberechtigt`, `Mandatare.kommissionZustaendig`, `Mandatare.mitteilungspflicht`, `Mandatare.berichtsempfaenger`):** Zehn Mitglieder bei drei Präsidenten; Voraussetzungen je Gruppe; die Mitgliedschaft endet erst, wenn die Periode zu Ende und das neue Mitglied bestimmt ist.

**Annahmen:** (1) Ob eine Äußerung „in diesem Beruf“ geschah, folgt dem Ort (Plenum, Ausschuss, Massenmedien); das Modell prüft nicht, ob die Äußerung den Gegenstand der Verhandlung betrifft. (2) Die Ergebnisse `Option Bool` sind `none`, wenn der Satz den Fall nicht erfasst; das ist kein „nein“. (3) Wer verfolgt (Strafgericht, Disziplinarbehörde), ist Eingabe. (4) Die Frist von acht Wochen wird in Tagen gezählt (56) ohne den Tag des Ersuchens; die tagungsfreie Zeit ist Parameter (kein Gesetzeswert). (5) Das Dienstalter und die Zahl der Präsidenten sind Eingaben. (6) Zu den Lesarten siehe Spannungen.

**Mutationstest:** 197 Mutanten, 182 gültig, 179 getötet. Drei gleichbedeutende Überlebende: In `Mandatare.immunitaetsende` ist `<` statt `≤` gleichbedeutend (bei gleichen Daten kommt dasselbe heraus); in `Mandatare.mitgliederzahl` ist das Vertauschen der Gruppen Länder, Gemeinden und Vorsitzende des Bundesrates gleichbedeutend, weil jede dieser Gruppen zwei Mitglieder hat. Die Sätze `Mandatare.bisherige_taetigkeit_unerheblich` und `Mandatare.massgebliche_faelle` halten fest, dass die bisherige Tätigkeit nicht gelesen wird (Dokumentation des Textes, Beweis `rfl`); `Mandatare.massgeblicheTaetigkeit` ist eine Projektion und hat keinen gültigen Mutanten, ein Mutant, der den zweiten Parameter liefert, bricht beide Sätze. `Mandatare.zustimmungsfristEnde` hat keinen gültigen Mutanten (eine einzige Anwendung von `GOGNR.Fristen.endeTageMitHemmung`), die Wirkung prüfen `Mandatare.zustimmungsfrist_grenze`, `Mandatare.zustimmungsfrist_tagungsfrei` und `Mandatare.spaetesteAbstimmung_hemmung`.

## Nicht modelliert

* @nicht-modelliert art57/abs7: Gesetzesvorbehalt: Die näheren Bestimmungen trifft das Geschäftsordnungsgesetz des Nationalrates; die Fristen und Quoren stehen in den Modulen zum GOG-NR.
* @nicht-modelliert art59b/abs3/satz2: Verweis auf die sinngemäße Geltung des Art 53 Abs 3 (Erhebungen; Auskunfts- und Vorlagepflichten) ohne eigene Voraussetzung; Art 53 steht in einem anderen Paket.
* @nicht-modelliert art59b/abs3/satz3: Die Kommission gibt sich eine Geschäftsordnung: Organisationsnorm ohne Zahl, Frist oder Ausnahme; der Inhalt der Geschäftsordnung steht nicht im B-VG.
* Die Zahl der Präsidenten des Nationalrates (Art 30 Abs 1), die Dauer der Tagung und der tagungsfreien Zeit (Art 28), die Erhebungen der Kommission nach Art 53 Abs 3, die Landesverfassungen der neun Länder (Art 58), das Informationsordnungsgesetz und die Strafbarkeit im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 56 bis 59b B-VG: erneute Zuweisung des Mandats, berufliche und außerberufliche Immunität, Zustimmungsfiktion nach acht Wochen, Unvereinbarkeit, Bezüge öffentlich Bediensteter, Kommission zur Kontrolle der Bezüge | `zuweisung_faelle`, `zustimmung_faelle`, `zustimmungsfrist_grenze`, `immunitaet_grenze`, `bezugsanteil_faelle`, `mitgliederzahl_faelle`

namespace AustrianLawLean.BVG.Mandatare

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ### Art 56: kein Auftrag, erneute Zuweisung des Mandats -/

/-- Art 56 Abs 1: Bei der Ausübung des Berufes sind die Mitglieder des Nationalrates und des Bundesrates an keinen Auftrag gebunden (`some false`);
    außerhalb der Ausübung des Berufes sagt der Satz nichts (`none`).
    @key art56/abs1 -/
def auftragsgebunden (inAusuebungDesBerufes : Bool) : Option Bool :=
  if inAusuebungDesBerufes then some false else none

/-- Warum das Mitglied der Bundesregierung oder der Staatssekretär sein Mandat nicht ausübt. -/
inductive Grund where
  /-- Er hat auf sein Mandat verzichtet und ist aus dem Amt ausgeschieden (Abs 2). -/
  | ausgeschieden
  /-- Er hat auf sein Mandat verzichtet und ist von der Betrauung mit der Fortführung der Verwaltung enthoben (Abs 2 mit Art 71). -/
  | enthobenVonFortfuehrung
  /-- Er hat die Wahl zum Mitglied des Nationalrates nicht angenommen (Abs 4). -/
  | wahlNichtAngenommen
  /-- Jeder andere Grund: Art 56 regelt ihn nicht. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Der Fall einer erneuten Zuweisung nach Art 56 Abs 2 und 4. `verzichtAmTag`: der Tag (gezählt vom Tag des Ausscheidens, der Enthebung oder der Nichtannahme als
    Tag 0), an dem der Betreffende gegenüber der Wahlbehörde auf die Wiederausübung verzichtet hat; `none`: kein Verzicht. Wann die Frist von acht Tagen beginnt,
    sagt der Text nicht; das Modell nimmt den Tag des Ausscheidens (Annahme). -/
structure Zuweisungsfall where
  /-- Mitglied der Bundesregierung oder Staatssekretär. -/
  regierungsmitgliedOderStaatssekretaer : Bool
  /-- Er hat auf sein Mandat als Mitglied des Nationalrates verzichtet (Abs 2). -/
  aufMandatVerzichtet : Bool
  grund : Grund
  verzichtAmTag : Option Nat
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach Art 56 Abs 2 und 4. -/
inductive Zuweisung where
  /-- Die Wahlbehörde hat das Mandat erneut zuzuweisen. -/
  | zuzuweisen
  /-- Der Betreffende hat binnen acht Tagen auf die Wiederausübung verzichtet: keine Zuweisung. -/
  | verzichtBinnenFrist
  /-- Art 56 Abs 2 und 4 regeln den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Frist des Verzichts: acht Tage. -/
def verzichtsfristTage : Nat := 8

/-- Art 56 Abs 2 (und Abs 4): Ein Mitglied der Bundesregierung oder ein Staatssekretär, der auf sein Mandat verzichtet hat, bekommt es nach dem Ausscheiden oder der Enthebung
    (Art 71) von der Wahlbehörde erneut zugewiesen, wenn er nicht binnen acht Tagen gegenüber der Wahlbehörde auf die Wiederausübung verzichtet hat; ebenso, wenn
    er die Wahl nicht angenommen hat (Abs 4). Ein Verzicht nach dem achten Tag ändert die Zuweisung nicht (der Text fordert den Verzicht „binnen acht Tagen“).
    @key art56/abs2
    @key art56/abs4 -/
def zuweisung (f : Zuweisungsfall) : Zuweisung :=
  if !f.regierungsmitgliedOderStaatssekretaer then .nichtGeregelt
  else
    let tatbestand :=
      match f.grund with
      | .ausgeschieden | .enthobenVonFortfuehrung => f.aufMandatVerzichtet
      | .wahlNichtAngenommen => true
      | .sonstiger => false
    if !tatbestand then .nichtGeregelt
    else
      match f.verzichtAmTag with
      | some t => if t ≤ verzichtsfristTage then .verzichtBinnenFrist else .zuzuweisen
      | none => .zuzuweisen

/-- Art 56 Abs 3: Durch die erneute Zuweisung endet das Mandat des Mitgliedes, das das Mandat des vorübergehend Ausgeschiedenen innehatte (`some true`), sofern nicht ein
    später eingetretenes Mitglied desselben Wahlkreises bei seiner Berufung erklärt hat, das Mandat vertretungsweise auszuüben (`some false`). Ohne erneute Zuweisung
    greift der Satz nicht (`none`). Welches Mandat in der Ausnahme endet, sagt der Text nicht.
    @key art56/abs3 -/
def mandatDesVertretersEndet (z : Zuweisung) (vertretungserklaerung : Bool) : Option Bool :=
  match z with
  | .zuzuweisen => some (!vertretungserklaerung)
  | _ => none

/-- Grenzfälle der Verzichtsfrist: Verzicht am achten Tag wirkt, am neunten nicht; ohne Verzicht ist zuzuweisen; ohne Verzicht auf das Mandat
    (Abs 2) oder für einen anderen Grund greift die Regel nicht; bei nicht angenommener Wahl braucht es keinen Verzicht auf das Mandat. -/
theorem zuweisung_faelle :
    zuweisung ⟨true, true, .ausgeschieden, some 8⟩ = .verzichtBinnenFrist ∧
    zuweisung ⟨true, true, .ausgeschieden, some 9⟩ = .zuzuweisen ∧
    zuweisung ⟨true, true, .enthobenVonFortfuehrung, none⟩ = .zuzuweisen ∧
    zuweisung ⟨true, false, .ausgeschieden, none⟩ = .nichtGeregelt ∧
    zuweisung ⟨true, false, .wahlNichtAngenommen, none⟩ = .zuzuweisen ∧
    zuweisung ⟨true, false, .wahlNichtAngenommen, some 3⟩ = .verzichtBinnenFrist ∧
    zuweisung ⟨true, true, .sonstiger, none⟩ = .nichtGeregelt ∧
    zuweisung ⟨false, true, .ausgeschieden, none⟩ = .nichtGeregelt := by decide

/-- Abs 4 stellt die nicht angenommene Wahl dem Verzicht gleich: Dieselbe Frist, dieselbe Zuweisung, nur ohne die Voraussetzung eines Verzichts auf das Mandat. -/
theorem nicht_angenommene_wahl_wie_verzicht (v : Option Nat) (b : Bool) :
    zuweisung ⟨true, b, .wahlNichtAngenommen, v⟩ = zuweisung ⟨true, true, .ausgeschieden, v⟩ := by
  unfold zuweisung; simp

/-- Mit erneuter Zuweisung endet das Mandat des Vertreters (Abs 3), außer bei einer Vertretungserklärung; ohne Zuweisung gilt Abs 3 nicht. -/
theorem vertreter_faelle :
    mandatDesVertretersEndet .zuzuweisen false = some true ∧
    mandatDesVertretersEndet .zuzuweisen true = some false ∧
    mandatDesVertretersEndet .verzichtBinnenFrist false = none ∧
    mandatDesVertretersEndet .nichtGeregelt true = none := by decide

/-! ### Art 57: berufliche und außerberufliche Immunität -/

/-- Eine Handlung des Abgeordneten. -/
inductive Handlung where
  /-- Eine Abstimmung (Art 57 Abs 1 Satz 1). -/
  | abstimmung
  /-- Eine mündliche oder schriftliche Äußerung (Art 57 Abs 1 Satz 2). -/
  | aeusserung
  deriving DecidableEq, Repr

/-- Wo die Handlung geschah. -/
inductive Ort where
  /-- Im Plenum des Nationalrates. -/
  | plenum
  /-- In einem Ausschuss des Nationalrates. -/
  | ausschuss
  /-- In Massenmedien oder bei einer Pressekonferenz. -/
  | massenmedien
  /-- Anderswo: Das Modell entscheidet nicht. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- „In Ausübung ihres Berufes“ und „in diesem Beruf“ (Art 57 Abs 1): Nach der Rechtsprechung eng auszulegen und auf das Plenum und die Ausschüsse beschränkt (OGH RS0053493);
    Äußerungen in Massenmedien oder bei Pressekonferenzen sind nicht durch die berufliche Immunität geschützt (OGH RS0053459, RS0113402). Anderes: `offen`.
    @key art57/abs1/satz1
    @key art57/abs1/satz2 -/
def inDiesemBeruf : Ort → Wertung
  | .plenum | .ausschuss => ja
  | .massenmedien => nein
  | .sonstiger => offen

/-- Wofür eine behördliche Verfolgung ausgeschlossen ist, wofür nur der Nationalrat verantwortlich machen darf. -/
inductive Verfolgung where
  /-- Verleumdung. -/
  | verleumdung
  /-- Eine nach dem Bundesgesetz über die Informationsordnung des Nationalrates und des Bundesrates strafbare Handlung. -/
  | informationsordnung
  /-- Jede andere strafbare Handlung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Was Art 57 Abs 1 für die Verantwortlichkeit sagt. -/
inductive Verantwortung where
  /-- Niemals verantwortlich zu machen (Satz 1: Abstimmungen). -/
  | niemals
  /-- Nur vom Nationalrat verantwortlich zu machen (Satz 2, erster Halbsatz). -/
  | nurNationalrat
  /-- Nur die Beschränkung des Abs 1 Satz 2 (nur der Nationalrat) entfällt (zweiter Halbsatz: Verleumdung oder Informationsordnung). Die außerberufliche Immunität (Abs 2 bis 6) bleibt: Die
      Verfolgung bedarf nach Abs 3 der Zustimmung des Nationalrates, wenn der Zusammenhang mit der politischen Tätigkeit nicht offensichtlich fehlt. -/
  | beruflicheBeschraenkungEntfaellt
  /-- Abs 1 regelt den Fall nicht (die Handlung geschah nicht „in diesem Beruf“); die außerberufliche Immunität (Abs 2 bis 6) bleibt zu prüfen. -/
  | nichtGeregelt
  /-- Es hängt davon ab, ob die Handlung „in diesem Beruf“ geschah (offene Wertung). -/
  | offen
  deriving DecidableEq, Repr

/-- Art 57 Abs 1: Für Abstimmungen in Ausübung des Berufes gilt „niemals“, für Äußerungen in diesem Beruf nur der Nationalrat, außer bei behördlicher Verfolgung wegen Verleumdung oder
    einer nach dem Informationsordnungsgesetz strafbaren Handlung. Die Art der Verfolgung ist nur bei Äußerungen erheblich. Feststehend schlägt offen: Geschah die Handlung nicht
    in diesem Beruf, ist Abs 1 nie anzuwenden, auch wenn die Art der Verfolgung offen wäre.
    @key art57/abs1/satz1
    @key art57/abs1/satz2 -/
def verantwortung (h : Handlung) (beruf : Wertung) (v : Verfolgung) : Verantwortung :=
  match beruf with
  | nein => .nichtGeregelt
  | ja =>
    match h with
    | .abstimmung => .niemals
    | .aeusserung =>
      match v with
      | .verleumdung | .informationsordnung => .beruflicheBeschraenkungEntfaellt
      | .sonstige => .nurNationalrat
  | offen =>
    match h with
    | .abstimmung => .offen
    | .aeusserung => .offen

/-- Abstimmungen im Plenum: niemals, gleich wie verfolgt wird. -/
theorem abstimmung_niemals (v : Verfolgung) : verantwortung .abstimmung (inDiesemBeruf .plenum) v = .niemals := by
  cases v <;> rfl

/-- Äußerungen im Plenum: nur der Nationalrat, außer bei Verleumdung und Informationsordnung (beide Seiten). -/
theorem aeusserung_faelle :
    verantwortung .aeusserung (inDiesemBeruf .plenum) .sonstige = .nurNationalrat ∧
    verantwortung .aeusserung (inDiesemBeruf .ausschuss) .verleumdung = .beruflicheBeschraenkungEntfaellt ∧
    verantwortung .aeusserung (inDiesemBeruf .plenum) .informationsordnung = .beruflicheBeschraenkungEntfaellt ∧
    verantwortung .aeusserung (inDiesemBeruf .sonstiger) .sonstige = .offen := by decide

/-- OGH RS0053459 und RS0113402: Die Wiederholung einer Äußerung auf einer Pressekonferenz (Massenmedien) ist nicht beruflich geschützt, gleich was verfolgt wird;
    Abs 1 ist dort nicht anzuwenden. -/
theorem pressekonferenz_nicht_beruflich (h : Handlung) (v : Verfolgung) :
    verantwortung h (inDiesemBeruf .massenmedien) v = .nichtGeregelt := by
  cases h <;> cases v <;> rfl

/-- Die Maßnahme gegen den Abgeordneten. -/
inductive Massnahme where
  /-- Verhaftung wegen einer strafbaren Handlung (Abs 2 Satz 1). -/
  | verhaftung
  /-- Hausdurchsuchung (Abs 2 Satz 2). -/
  | hausdurchsuchung
  /-- Jede andere behördliche Verfolgung wegen einer strafbaren Handlung (Abs 3 Satz 1). -/
  | sonstigeVerfolgung
  deriving DecidableEq, Repr

/-- Art 57 Abs 2 und 3 Satz 1: Bedarf die Maßnahme der Zustimmung des Nationalrates (`ja`), ist keine nötig (`nein`) oder hängt es von einer offenen Wertung ab (`offen`)?
    Die Verhaftung braucht sie außer bei Ergreifung auf frischer Tat bei Verübung eines Verbrechens; die Hausdurchsuchung immer („desgleichen“); jede andere Verfolgung
    nur dann nicht, wenn die Tat offensichtlich in keinem Zusammenhang mit der politischen Tätigkeit steht. Feststehend schlägt offen.
    @key art57/abs2/satz1
    @key art57/abs2/satz2
    @key art57/abs3/satz1 -/
def zustimmungErforderlich (m : Massnahme) (frischeTatBeiVerbrechen : Bool) (offensichtlichOhneZusammenhang : Wertung) : Wertung :=
  match m with
  | .verhaftung => if frischeTatBeiVerbrechen then nein else ja
  | .hausdurchsuchung => ja
  | .sonstigeVerfolgung => nicht offensichtlichOhneZusammenhang

/-- Grenzfälle: Die Verhaftung auf frischer Tat bei einem Verbrechen braucht keine Zustimmung, sonst schon; die Hausdurchsuchung braucht sie auch dann (die Ausnahme steht nur bei
    der Verhaftung); die sonstige Verfolgung ist bei offensichtlich fehlendem Zusammenhang frei, bei offensichtlichem Zusammenhang zustimmungspflichtig, sonst offen. -/
theorem zustimmung_faelle :
    zustimmungErforderlich .verhaftung true offen = nein ∧
    zustimmungErforderlich .verhaftung false nein = ja ∧
    zustimmungErforderlich .hausdurchsuchung true ja = ja ∧
    zustimmungErforderlich .hausdurchsuchung false nein = ja ∧
    zustimmungErforderlich .sonstigeVerfolgung false ja = nein ∧
    zustimmungErforderlich .sonstigeVerfolgung false nein = ja ∧
    zustimmungErforderlich .sonstigeVerfolgung true offen = offen := by decide

/-- Ob die Entscheidung des Nationalrates über den Zusammenhang einzuholen ist: auf Verlangen des Abgeordneten oder eines Drittels der Mitglieder des mit diesen Angelegenheiten
    betrauten ständigen Ausschusses (`verlangend` von `mitglieder`; ein Drittel heißt: mindestens ein Drittel). Die Behörde hat sonst den Zusammenhang selbst zu prüfen
    (OGH RS0053508).
    @key art57/abs3/satz2 -/
def entscheidungEinzuholen (abgeordneterVerlangt : Bool) (verlangend mitglieder : Nat) : Bool :=
  abgeordneterVerlangt || decide (0 < mitglieder ∧ mitglieder ≤ 3 * verlangend)

/-- Ein Ausschuss mit neun Mitgliedern: drei Verlangende genügen, zwei nicht; der Abgeordnete selbst genügt allein. -/
theorem drittel_grenze :
    entscheidungEinzuholen false 3 9 = true ∧ entscheidungEinzuholen false 2 9 = false ∧
    entscheidungEinzuholen true 0 9 = true ∧ entscheidungEinzuholen false 0 0 = false := by decide

/-- Art 57 Abs 3 Satz 3: Im Falle eines solchen Verlangens hat jede behördliche Verfolgungshandlung sofort zu unterbleiben oder ist abzubrechen (`some true`); ohne Verlangen
    sagt der Satz nichts (`none`).
    @key art57/abs3/satz3 -/
def verfolgungMussUnterbleiben (verlangt : Bool) : Option Bool :=
  if verlangt then some true else none

/-- Eine Frist von acht Wochen (56 Tage) für die Entscheidung über das Ersuchen. -/
def zustimmungsfristTage : Nat := 56

/-- Art 57 Abs 4 Satz 1 und 2: Das Ende der Frist von acht Wochen nach dem Ersuchen. Der Tag des Ersuchens zählt nicht mit (wie in `GOGNR.Fristen`); die tagungsfreie
    Zeit (`frei`, Parameter, im Beispiel `GOGNR.Fristen.sommerpause`) wird nicht eingerechnet.
    @key art57/abs4/satz1
    @key art57/abs4/satz2 -/
def zustimmungsfristEnde (frei : Datum → Bool) (ersuchen : Datum) : Datum :=
  GOGNR.Fristen.endeTageMitHemmung frei ersuchen zustimmungsfristTage

/-- Art 57 Abs 4 Satz 1 zweiter Halbsatz: Der Präsident hat das Ersuchen spätestens am vorletzten Tag der Frist zur Abstimmung zu stellen. Der vorletzte Tag der Frist ist der vorletzte
    zählende Tag: Die tagungsfreie Zeit (`frei`) hemmt die Frist, ein Tag in ihr ist kein Tag der Frist. Das Modell zählt einen Tag weniger als bis zum Fristende
    (`zustimmungsfristEnde`), nicht den Kalendervortag des Fristendes.
    @key art57/abs4/satz1
    @key art57/abs4/satz2 -/
def spaetesteAbstimmung (frei : Datum → Bool) (ersuchen : Datum) : Datum :=
  GOGNR.Fristen.endeTageMitHemmung frei ersuchen (zustimmungsfristTage - 1)

/-- Der Stand der Zustimmung. -/
inductive Zustimmung where
  /-- Zugestimmt oder als erteilt geltend. -/
  | erteilt
  /-- Der Nationalrat hat innerhalb der Frist die Zustimmung verweigert. -/
  | verweigert
  /-- Die Frist läuft, der Nationalrat hat noch nicht entschieden. -/
  | ausstehend
  deriving DecidableEq, Repr

/-- Art 57 Abs 4 Satz 1: Die Zustimmung gilt als erteilt, wenn der Nationalrat nicht innerhalb von acht Wochen entschieden hat. `entscheidung`: Tag und Inhalt (`true`: Zustimmung).
    Eine Entscheidung am letzten Tag der Frist zählt noch, eine nach dem Ende nicht mehr (die Zustimmung gilt dann schon als erteilt). `heute`: der Prüftag.
    @key art57/abs4/satz1 -/
def zustimmungsstand (frei : Datum → Bool) (ersuchen heute : Datum) (entscheidung : Option (Datum × Bool)) : Zustimmung :=
  let ende := zustimmungsfristEnde frei ersuchen
  match entscheidung with
  | some (tag, zugestimmt) =>
    if Datum.le tag ende then (if zugestimmt then .erteilt else .verweigert) else .erteilt
  | none => if Datum.le heute ende then .ausstehend else .erteilt

/-- Ersuchen am 1. Februar 2027 (ohne tagungsfreie Zeit): Die Frist endet am 29. März 2027 (56 Tage); am 29. März ist die Zustimmung noch ausstehend, am 30. März gilt sie als erteilt;
    der Präsident muss spätestens am 28. März abstimmen lassen. Eine Verweigerung am 29. März gilt, am 30. März nicht mehr. -/
theorem zustimmungsfrist_grenze :
    zustimmungsfristEnde (fun _ => false) ⟨2027, 2, 1⟩ = ⟨2027, 3, 29⟩ ∧
    spaetesteAbstimmung (fun _ => false) ⟨2027, 2, 1⟩ = ⟨2027, 3, 28⟩ ∧
    zustimmungsstand (fun _ => false) ⟨2027, 2, 1⟩ ⟨2027, 3, 29⟩ none = .ausstehend ∧
    zustimmungsstand (fun _ => false) ⟨2027, 2, 1⟩ ⟨2027, 3, 30⟩ none = .erteilt ∧
    zustimmungsstand (fun _ => false) ⟨2027, 2, 1⟩ ⟨2027, 3, 29⟩ (some (⟨2027, 3, 29⟩, false)) = .verweigert ∧
    zustimmungsstand (fun _ => false) ⟨2027, 2, 1⟩ ⟨2027, 3, 30⟩ (some (⟨2027, 3, 30⟩, false)) = .erteilt ∧
    zustimmungsstand (fun _ => false) ⟨2027, 2, 1⟩ ⟨2027, 2, 10⟩ (some (⟨2027, 2, 10⟩, true)) = .erteilt := by
  decide +kernel

/-- Die tagungsfreie Zeit zählt nicht mit: Ein Ersuchen am 20. Juli 2027 (Sommerpause als Beispiel) läuft erst ab dem 15. September; die Frist endet am 9. November 2027
    statt am 14. September. -/
theorem zustimmungsfrist_tagungsfrei :
    zustimmungsfristEnde GOGNR.Fristen.sommerpause ⟨2027, 7, 20⟩ = ⟨2027, 11, 9⟩ ∧
    zustimmungsfristEnde (fun _ => false) ⟨2027, 7, 20⟩ = ⟨2027, 9, 14⟩ := by
  decide +kernel

/-- Die Hemmung wirkt auch auf den vorletzten Tag: Ersuchen am 21. Mai 2027 mit der Sommerpause (16. Juli bis 14. September) als tagungsfreier Zeit: Das Fristende ist der 15. September, der
    vorletzte zählende Tag der 15. Juli (nicht der 14. September, der in die tagungsfreie Zeit fällt). Ein Ersuchen am 20. Juli (Beginn in der Pause): Fristende 9. November, vorletzter Tag
    8. November. Ein Ersuchen nach der Pause (1. Oktober 2027): Fristende 26. November, vorletzter Tag 25. November, wie ohne Pause. -/
theorem spaetesteAbstimmung_hemmung :
    zustimmungsfristEnde GOGNR.Fristen.sommerpause ⟨2027, 5, 21⟩ = ⟨2027, 9, 15⟩ ∧
    spaetesteAbstimmung GOGNR.Fristen.sommerpause ⟨2027, 5, 21⟩ = ⟨2027, 7, 15⟩ ∧
    spaetesteAbstimmung GOGNR.Fristen.sommerpause ⟨2027, 7, 20⟩ = ⟨2027, 11, 8⟩ ∧
    zustimmungsfristEnde GOGNR.Fristen.sommerpause ⟨2027, 10, 1⟩ = ⟨2027, 11, 26⟩ ∧
    spaetesteAbstimmung GOGNR.Fristen.sommerpause ⟨2027, 10, 1⟩ = ⟨2027, 11, 25⟩ ∧
    spaetesteAbstimmung (fun _ => false) ⟨2027, 5, 21⟩ = ⟨2027, 7, 15⟩ := by
  decide +kernel

/-- Art 57 Abs 5 Satz 1: Wurde ein Abgeordneter auf frischer Tat bei Verübung eines Verbrechens ergriffen und verhaftet, hat die Behörde dem Präsidenten des Nationalrates sogleich die
    Verhaftung bekanntzugeben (`some true`); sonst gilt die Pflicht nicht (`none`).
    @key art57/abs5/satz1 -/
def verhaftungBekanntzugeben (verhaftetAufFrischerTatBeiVerbrechen : Bool) : Option Bool :=
  if verhaftetAufFrischerTatBeiVerbrechen then some true else none

/-- Art 57 Abs 5 Satz 2: Die Haft ist aufzuheben oder die Verfolgung zu unterlassen (`some true`), wenn der Nationalrat oder in der tagungsfreien Zeit der ständige Ausschuss es
    verlangt; ein Verlangen des Ausschusses außerhalb der tagungsfreien Zeit trägt der Satz nicht (`none`).
    @key art57/abs5/satz2 -/
def haftAufzuheben (tagungsfrei verlangtNationalrat verlangtAusschuss : Bool) : Option Bool :=
  if verlangtNationalrat || (tagungsfrei && verlangtAusschuss) then some true else none

/-- Das Verlangen des Ausschusses wirkt nur in der tagungsfreien Zeit; das des Nationalrates immer. -/
theorem haft_verlangen_faelle :
    haftAufzuheben true false true = some true ∧ haftAufzuheben false false true = none ∧
    haftAufzuheben false true false = some true ∧ haftAufzuheben true false false = none := by decide

/-- Wie die Wiederholung bei der Beendigung der Mitgliedschaft zu lesen ist: „endigt mit dem Tag des Zusammentrittes“. -/
inductive Lesart where
  /-- Am Tag des Zusammentritts besteht die Immunität nicht mehr. -/
  | amTagBeendet
  /-- Am Tag des Zusammentritts besteht die Immunität noch; sie endet mit Ablauf des Tages. -/
  | amTagNoch
  deriving DecidableEq, Repr

/-- Art 57 Abs 6: Das Ende der Immunität: der Tag des Zusammentrittes des neugewählten Nationalrates; bei Organen des Nationalrates, deren Funktion über diesen Zeitpunkt hinausgeht
    (`funktionsende`), das Erlöschen der Funktion (das spätere Datum).
    @key art57/abs6 -/
def immunitaetsende (zusammentritt : Datum) (funktionsende : Option Datum) : Datum :=
  match funktionsende with
  | some f => if Datum.lt zusammentritt f then f else zusammentritt
  | none => zusammentritt

/-- Art 57 Abs 6: Besteht die Immunität am Tag `heute`? Zwei Lesarten des Wortes „mit dem Tag“ (Wortlautfrage ohne Rechtsprechung).
    @key art57/abs6 -/
def immunitaetBesteht (l : Lesart) (ende heute : Datum) : Bool :=
  match l with
  | .amTagBeendet => Datum.lt heute ende
  | .amTagNoch => Datum.le heute ende

/-- Zusammentritt am 9. November 2027: Am Vortag besteht die Immunität nach beiden Lesarten, am Tag selbst nur nach der zweiten, am Folgetag nach keiner. Ein Organ mit
    Funktion bis 31. Dezember 2027 behält sie bis dahin. -/
theorem immunitaet_grenze :
    immunitaetBesteht .amTagBeendet (immunitaetsende ⟨2027, 11, 9⟩ none) ⟨2027, 11, 8⟩ = true ∧
    immunitaetBesteht .amTagBeendet (immunitaetsende ⟨2027, 11, 9⟩ none) ⟨2027, 11, 9⟩ = false ∧
    immunitaetBesteht .amTagNoch (immunitaetsende ⟨2027, 11, 9⟩ none) ⟨2027, 11, 9⟩ = true ∧
    immunitaetBesteht .amTagNoch (immunitaetsende ⟨2027, 11, 9⟩ none) ⟨2027, 11, 10⟩ = false ∧
    immunitaetsende ⟨2027, 11, 9⟩ (some ⟨2027, 12, 31⟩) = ⟨2027, 12, 31⟩ ∧
    immunitaetsende ⟨2027, 11, 9⟩ (some ⟨2027, 10, 1⟩) = ⟨2027, 11, 9⟩ := by
  decide +kernel

/-- Die Lesarten gehen nur am Tag des Zusammentrittes auseinander. -/
theorem lesarten_nur_am_tag (ende heute : Datum) (h : heute ≠ ende) :
    immunitaetBesteht .amTagBeendet ende heute = immunitaetBesteht .amTagNoch ende heute := by
  obtain ⟨j, m, t⟩ := ende
  obtain ⟨j', m', t'⟩ := heute
  have h' : ¬ (j' = j ∧ m' = m ∧ t' = t) := fun ⟨a, b, c⟩ => h (by subst a; subst b; subst c; rfl)
  simp only [immunitaetBesteht]
  rw [Bool.eq_iff_iff]
  simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

/-- Die beiden Arten der Immunität des Abgeordneten. -/
inductive Immunitaet where
  /-- Die berufliche Immunität (Art 57 Abs 1). -/
  | beruflich
  /-- Die außerberufliche Immunität (Art 57 Abs 2 bis 6). -/
  | ausserberuflich
  deriving DecidableEq, Repr

/-- OGH RS0053490 und RS0053484: Die berufliche Immunität schließt auch die zivilrechtliche Verantwortlichkeit aus; die außerberufliche gewährt keinen Schutz vor der Geltendmachung bürgerlich-rechtlicher
    Verantwortlichkeit. Der Rechtssatz RS0053490 nennt das die weitaus herrschende Auffassung (für die außerberufliche Immunität die allgemeine Ansicht). -/
def schuetztVorZivilrechtlicherVerantwortung : Immunitaet → Bool
  | .beruflich => true
  | .ausserberuflich => false

/-- Hindert die außerberufliche Immunität die Verfolgung? Ist die Abgeordnetenstellung beendet, fällt das Verfolgungshindernis weg (OGH RS0131123, RS0053510: `nein`); eine einmal erteilte Zustimmung wirkt
    im Fall der Wiederwahl bis zur rechtskräftigen Beendigung des Verfahrens fort (OGH RS0053512: `nein`); sonst hängt es davon ab, ob die Verfolgung der Zustimmung bedarf (`zustimmungsbeduerftig`, siehe
    `zustimmungErforderlich`). -/
def hindertVerfolgung (zustimmungsbeduerftig : Wertung) (abgeordneterImAmt zustimmungErteilt : Bool) : Wertung :=
  if !abgeordneterImAmt then nein
  else if zustimmungErteilt then nein
  else zustimmungsbeduerftig

/-- Die Rechtsprechung in Zahlen: Mit dem Ende der Abgeordnetenstellung fällt das Hindernis weg, gleich was sonst gilt; eine erteilte Zustimmung wirkt auch nach einer Wiederwahl (der Abgeordnete ist dann wieder im Amt);
    ohne Zustimmung hängt es von der Zustimmungsbedürftigkeit ab. -/
theorem verfolgungshindernis_faelle :
    (∀ w z, hindertVerfolgung w false z = nein) ∧ (∀ w, hindertVerfolgung w true true = nein) ∧
    hindertVerfolgung ja true false = ja ∧ hindertVerfolgung nein true false = nein ∧ hindertVerfolgung offen true false = offen := by
  refine ⟨fun w z => ?_, fun w => ?_, rfl, rfl, rfl⟩ <;> cases w <;> rfl

/-- Die berufliche Immunität schützt auch vor Zivilklagen, die außerberufliche nicht. -/
theorem zivilrecht_faelle :
    schuetztVorZivilrechtlicherVerantwortung .beruflich = true ∧ schuetztVorZivilrechtlicherVerantwortung .ausserberuflich = false := by decide

/-! ### Art 58 und 59: Immunität im Bundesrat, Unvereinbarkeit -/

/-- Art 58: Die Mitglieder des Bundesrates genießen während der ganzen Dauer ihrer Funktion die Immunität von Mitgliedern des Landtages, der sie entsendet hat. Was diese
    Immunität im Einzelnen ist, bestimmt die Landesverfassung des entsendenden Landes (der Typ `α` steht für diesen Inhalt); `some`: die Immunität des Landtagsmitglieds,
    solange das Mitglied im Amt ist; außerhalb der Funktion sagt der Satz nichts (`none`).
    @key art58/t1 -/
def immunitaetBundesrat {α : Type} (imAmt : Bool) (immunitaetLandtag : α) : Option α :=
  if imAmt then some immunitaetLandtag else none

/-- Im Amt gilt genau die Immunität des Landtags, außerhalb der Funktion gibt Art 58 keine. -/
theorem immunitaet_bundesrat_faelle {α : Type} (i : α) :
    immunitaetBundesrat true i = some i ∧ immunitaetBundesrat false i = none := ⟨rfl, rfl⟩

/-- Art 59: Kein Mitglied des Nationalrates, des Bundesrates oder des Europäischen Parlamentes kann gleichzeitig einem der beiden anderen Vertretungskörper angehören: Die Zahl der
    Zugehörigkeiten ist höchstens eins.
    @key art59/t1 -/
def zugehoerigkeitenVereinbar (nationalrat bundesrat europaparlament : Bool) : Bool :=
  decide (nationalrat.toNat + bundesrat.toNat + europaparlament.toNat ≤ 1)

/-- Alle acht Fälle: Nur keine oder genau eine Zugehörigkeit ist vereinbar. -/
theorem unvereinbarkeit_faelle :
    zugehoerigkeitenVereinbar false false false = true ∧ zugehoerigkeitenVereinbar true false false = true ∧
    zugehoerigkeitenVereinbar false true false = true ∧ zugehoerigkeitenVereinbar false false true = true ∧
    zugehoerigkeitenVereinbar true true false = false ∧ zugehoerigkeitenVereinbar true false true = false ∧
    zugehoerigkeitenVereinbar false true true = false ∧ zugehoerigkeitenVereinbar true true true = false := by decide

/-! ### Art 59a: öffentlich Bedienstete als Mandatare -/

/-- Art 59a Abs 1: Wer sich als öffentlich Bediensteter um ein Mandat im Nationalrat bewirbt, hat Anspruch auf die erforderliche freie Zeit (`some n`, `n` die erforderliche Zeit);
    für die Bewerbung um ein Mandat im Bundesrat sagt der Absatz nichts (`none`).
    @key art59a/abs1 -/
def freieZeitFuerBewerbung (bewirbtSichUmNationalratsmandat : Bool) (erforderlicheZeit : Nat) : Option Nat :=
  if bewirbtSichUmNationalratsmandat then some erforderlicheZeit else none

/-- Art 59a Abs 2 Satz 1: Ein öffentlich Bediensteter, der Mitglied des Nationalrates oder des Bundesrates ist, ist auf seinen Antrag im erforderlichen Ausmaß dienstfrei oder
    außer Dienst zu stellen (`some true`); ohne Antrag oder ohne Mandat greift der Satz nicht (`none`).
    @key art59a/abs2/satz1 -/
def freistellungGeboten (oeffentlichBediensteter mitgliedNationalratOderBundesrat antrag : Bool) : Option Bool :=
  if oeffentlichBediensteter && mitgliedNationalratOderBundesrat && antrag then some true else none

/-- Die Stellung des Mandatars im Dienstverhältnis. -/
inductive Dienststellung where
  /-- Dienstfrei gestellt. -/
  | dienstfrei
  /-- Außer Dienst gestellt. -/
  | ausserDienst
  /-- Weder dienstfrei noch außer Dienst gestellt. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Grenze der Dienstbezüge: 75 vH. -/
def bezugsgrenzeVH : Nat := 75

/-- Art 59a Abs 2 Satz 2 und 3, Obergrenze der Dienstbezüge in vH: Bei Dienstfreistellung höchstens 75 vH, diese Grenze gilt auch, wenn weder Dienstfreistellung noch Außerdienststellung
    in Anspruch genommen wird; die Außerdienststellung bewirkt den Entfall (0).
    @key art59a/abs2/satz2
    @key art59a/abs2/satz3 -/
def hoechstanteilVH : Dienststellung → Nat
  | .dienstfrei | .keine => bezugsgrenzeVH
  | .ausserDienst => 0

/-- Art 59a Abs 2 Satz 2 und 3, Anspruch in vH der Dienstbezüge: Bei Dienstfreistellung das Ausmaß der tatsächlich erbrachten Arbeitsleistung (`leistungVH`), höchstens 75 vH;
    bei Außerdienststellung nichts. Ohne Dienstfreistellung bestimmt der Satz nur die Obergrenze, nicht die Höhe (`none`).
    @key art59a/abs2/satz2
    @key art59a/abs2/satz3 -/
def bezugsanteilVH (d : Dienststellung) (leistungVH : Nat) : Option Nat :=
  match d with
  | .dienstfrei => some (min leistungVH bezugsgrenzeVH)
  | .ausserDienst => some 0
  | .keine => none

/-- Grenzfälle: Bei 74 vH Arbeitsleistung 74, bei 75 und 76 vH nur 75; bei Außerdienststellung nichts; ohne Freistellung nur die Obergrenze. -/
theorem bezugsanteil_faelle :
    bezugsanteilVH .dienstfrei 74 = some 74 ∧ bezugsanteilVH .dienstfrei 75 = some 75 ∧ bezugsanteilVH .dienstfrei 76 = some 75 ∧
    bezugsanteilVH .dienstfrei 100 = some 75 ∧ bezugsanteilVH .ausserDienst 100 = some 0 ∧ bezugsanteilVH .keine 100 = none ∧
    hoechstanteilVH .keine = 75 := by decide

/-- Der Anspruch übersteigt die Obergrenze nie. -/
theorem bezugsanteil_unter_grenze (d : Dienststellung) (l : Nat) (n : Nat) (h : bezugsanteilVH d l = some n) : n ≤ hoechstanteilVH d := by
  cases d <;> simp [bezugsanteilVH, hoechstanteilVH] at h ⊢ <;> (try omega)

/-- Art 59a Abs 3 Satz 1: Kann der Bedienstete wegen der Ausübung seines Mandates an seinem bisherigen Arbeitsplatz nicht eingesetzt werden (`kannNichtEingesetztWerden`), hat er Anspruch darauf,
    dass ihm eine zumutbar gleichwertige Tätigkeit zugewiesen wird, mit seiner Zustimmung auch eine nicht gleichwertige. Das Ergebnis sagt, ob die Zuweisung vom Satz getragen ist (`ja`); wo die Voraussetzung nicht
    vorliegt oder die Tätigkeit weder gleichwertig ist noch zugestimmt wurde, regelt der Satz den Fall nicht (`offen`, kein `nein`: Der Satz verbietet nichts, er begründet einen Anspruch des Bediensteten).
    Feststehend schlägt offen: Mit Zustimmung ist auch die nicht gleichwertige Tätigkeit getragen.
    @key art59a/abs3/satz1 -/
def zuweisungGetragen (kannNichtEingesetztWerden : Bool) (zumutbarGleichwertig : Wertung) (zustimmung : Bool) : Wertung :=
  if !kannNichtEingesetztWerden then offen
  else if zustimmung then ja
  else match zumutbarGleichwertig with
    | ja => ja
    | _ => offen

/-- Die Zuweisung ist nur getragen, wenn der Bedienstete am bisherigen Arbeitsplatz nicht eingesetzt werden kann; dann mit Zustimmung jede, sonst nur die zumutbar gleichwertige. -/
theorem zuweisung_getragen_faelle :
    zuweisungGetragen true nein true = ja ∧ zuweisungGetragen true nein false = offen ∧ zuweisungGetragen true ja false = ja ∧
    zuweisungGetragen true offen false = offen ∧ zuweisungGetragen true offen true = ja ∧
    zuweisungGetragen false ja true = offen ∧ zuweisungGetragen false ja false = offen := by decide

/-- Art 59a Abs 3 Satz 2: Die Dienstbezüge richten sich nach der tatsächlich ausgeübten Tätigkeit, nicht nach der bisherigen.
    @key art59a/abs3/satz2 -/
def massgeblicheTaetigkeit {α : Type} (tatsaechlich _bisherige : α) : α := tatsaechlich

/-- Die bisherige Tätigkeit ist unerheblich. Dokumentation des Textes, kein Rechenwert: Der Beweis ist `rfl`, weil der Parameter nicht gelesen wird. -/
theorem bisherige_taetigkeit_unerheblich {α : Type} (t b b' : α) : massgeblicheTaetigkeit t b = massgeblicheTaetigkeit t b' := rfl

/-! ### Art 59b: Kommission zur Kontrolle der Bezüge -/

/-- Die Gruppen der Kommissionsmitglieder nach Art 59b Abs 1 Z 1 bis 5. -/
inductive Gruppe where
  /-- Z 1: je ein von jedem Präsidenten des Nationalrates namhaft gemachter Vertreter. -/
  | praesidentenNationalrat
  /-- Z 2: zwei vom Vorsitzenden des Bundesrates namhaft gemachte Vertreter. -/
  | vorsitzenderBundesrat
  /-- Z 3: zwei Vertreter der Länder. -/
  | laender
  /-- Z 4: zwei Vertreter der Gemeinden. -/
  | gemeinden
  /-- Z 5: ein Mitglied, das früher ein richterliches Amt ausgeübt hat. -/
  | richter
  deriving DecidableEq, Repr

/-- Art 59b Abs 1 Z 1 bis 5: Zahl der Mitglieder je Gruppe. Z 1 hängt von der Zahl der Präsidenten des Nationalrates ab (`praesidenten`; Art 30 Abs 1 B-VG regelt sie, dieses Modul
    behandelt Art 30 nicht).
    @key art59b/abs1/z1
    @key art59b/abs1/z2
    @key art59b/abs1/z3
    @key art59b/abs1/z4
    @key art59b/abs1/z5 -/
def anzahl (praesidenten : Nat) : Gruppe → Nat
  | .praesidentenNationalrat => praesidenten
  | .vorsitzenderBundesrat => 2
  | .laender => 2
  | .gemeinden => 2
  | .richter => 1

/-- Die Gesamtzahl der Mitglieder der Kommission bei `praesidenten` Präsidenten des Nationalrates.
    @key art59b/abs1/satz2 -/
def mitgliederzahl (praesidenten : Nat) : Nat :=
  anzahl praesidenten .praesidentenNationalrat + anzahl praesidenten .vorsitzenderBundesrat + anzahl praesidenten .laender +
    anzahl praesidenten .gemeinden + anzahl praesidenten .richter

/-- Bei drei Präsidenten hat die Kommission zehn Mitglieder; jeder weitere Präsident bringt ein Mitglied dazu. -/
theorem mitgliederzahl_faelle :
    mitgliederzahl 3 = 10 ∧ mitgliederzahl 2 = 9 ∧ ∀ p, mitgliederzahl p = p + 7 := by
  refine ⟨rfl, rfl, fun p => ?_⟩
  simp only [mitgliederzahl, anzahl]

/-- Art 59b Abs 1 Satz 1 und Schlussteil Satz 1: Die Kommission wird bei der Parlamentsdirektion eingerichtet; die Mitglieder gemäß Z 3 bis 5 ernennt der Bundespräsident, die
    der Z 1 und 2 werden namhaft gemacht.
    @key art59b/abs1/satz1 -/
def vomBundespraesidentenZuErnennen : Gruppe → Bool
  | .praesidentenNationalrat | .vorsitzenderBundesrat => false
  | .laender | .gemeinden | .richter => true

/-- Wessen Vorschlag die Bundesregierung bei der Ernennung binden kann (Art 59b Abs 1 Schlussteil Satz 1). -/
inductive Vorschlagsgeber where
  /-- Der gemeinsame Vorschlag der Landeshauptleute (Z 3). -/
  | landeshauptleute
  /-- Der Vorschlag des Österreichischen Gemeindebundes (Z 4). -/
  | gemeindebund
  /-- Der Vorschlag des Österreichischen Städtebundes (Z 4). -/
  | staedtebund
  deriving DecidableEq, Repr

/-- Art 59b Abs 1 Schlussteil Satz 1: Die Bundesregierung ist bei ihren Vorschlägen (Art 67) im Falle der Z 3 an einen gemeinsamen Vorschlag der Landeshauptleute und im Falle der Z 4 an einen
    Vorschlag des Gemeindebundes und an einen Vorschlag des Städtebundes gebunden. Für Z 5 nennt der Satz keine Bindung (leere Liste: der Satz bindet nicht, er verbietet nichts).
    @key art59b/abs1/s1/satz1 -/
def bindendeVorschlaege : Gruppe → List Vorschlagsgeber
  | .laender => [.landeshauptleute]
  | .gemeinden => [.gemeindebund, .staedtebund]
  | .praesidentenNationalrat | .vorsitzenderBundesrat | .richter => []

/-- Z 3 braucht einen Vorschlag, Z 4 zwei; für Z 1, 2 und 5 nennt der Satz keine Bindung. -/
theorem bindung_faelle :
    bindendeVorschlaege .laender = [.landeshauptleute] ∧ bindendeVorschlaege .gemeinden = [.gemeindebund, .staedtebund] ∧
    bindendeVorschlaege .richter = [] ∧ bindendeVorschlaege .praesidentenNationalrat = [] ∧ bindendeVorschlaege .vorsitzenderBundesrat = [] := by decide

/-- Art 59b Abs 1 Schlussteil Satz 2 und 3, Z 5: Die Voraussetzungen der Mitgliedschaft in der Kommission: Die Mitglieder der Z 1 bis 4 müssen früher eine Funktion im Sinne des
    Art 19 Abs 2 ausgeübt haben; das Mitglied der Z 5 früher ein richterliches Amt; Mitglied kann nicht sein, wer einen Beruf mit Erwerbsabsicht ausübt. Ob die Person bestellt ist,
    gehört nicht dazu (Eingabe).
    @key art59b/abs1/s1/satz2
    @key art59b/abs1/s1/satz3 -/
def voraussetzungenErfuellt (g : Gruppe) (fruehereFunktionArt19Abs2 fruehereRichterlichesAmt berufMitErwerbsabsicht : Bool) : Bool :=
  !berufMitErwerbsabsicht &&
    match g with
    | .richter => fruehereRichterlichesAmt
    | _ => fruehereFunktionArt19Abs2

/-- Ein Beruf mit Erwerbsabsicht schließt jede Gruppe aus; für Z 1 bis 4 zählt nur die frühere Funktion, für Z 5 nur das frühere richterliche Amt (beide Seiten). -/
theorem voraussetzungen_faelle :
    voraussetzungenErfuellt .laender true false false = true ∧ voraussetzungenErfuellt .laender false true false = false ∧
    voraussetzungenErfuellt .richter false true false = true ∧ voraussetzungenErfuellt .richter true false false = false ∧
    voraussetzungenErfuellt .gemeinden true true true = false ∧ voraussetzungenErfuellt .richter true true true = false := by decide

/-- Art 59b Abs 1 Schlussteil Satz 4: Die Mitgliedschaft endet mit einer Gesetzgebungsperiode, jedoch nicht vor der Namhaftmachung oder Ernennung des neuen Mitgliedes.
    @key art59b/abs1/s1/satz4 -/
def mitgliedschaftBesteht (gesetzgebungsperiodeEnde neuesMitgliedBestimmt : Bool) : Bool :=
  !(gesetzgebungsperiodeEnde && neuesMitgliedBestimmt)

/-- Die Mitgliedschaft endet erst, wenn die Periode zu Ende ist und das neue Mitglied bestimmt ist. -/
theorem mitgliedschaft_faelle :
    mitgliedschaftBesteht false false = true ∧ mitgliedschaftBesteht false true = true ∧
    mitgliedschaftBesteht true false = true ∧ mitgliedschaftBesteht true true = false := by decide

/-- Die Meinungsverschiedenheiten, zu denen die Kommission Stellung nimmt (Art 59b Abs 2). -/
inductive Streit where
  /-- Zwischen dem öffentlich Bediensteten und seiner Dienstbehörde in Vollziehung des Art 59a (Satz 1). -/
  | art59aDienstrecht
  /-- Zwischen einem Richter und einem Senat oder einer Kommission im Sinne des Art 87 Abs 2 (Satz 2). -/
  | richterSenat
  /-- Zwischen einem Mitglied des Nationalrates oder des Bundesrates und dem Präsidenten des Nationalrates in Vollziehung des Art 30 Abs 3 (Satz 2). -/
  | mitgliedPraesident
  /-- Jede andere Meinungsverschiedenheit. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- Der öffentlich Bedienstete, der Mitglied des Nationalrates oder des Bundesrates ist. -/
  | bediensteterMandatar
  /-- Seine Dienstbehörde. -/
  | dienstbehoerde
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Art 59b Abs 2: Die Kommission gibt eine Stellungnahme ab. Für die Meinungsverschiedenheiten nach Art 59a nennt Satz 1 als Antragsteller den Bediensteten und seine Dienstbehörde;
    ob ein anderer den Antrag stellen darf und wer bei den Fällen des Satzes 2 antragsberechtigt ist, sagt der Text nicht (`offen`). Satz 2 sagt „auch“ und nennt keinen
    Antragsteller.
    @key art59b/abs2/satz1
    @key art59b/abs2/satz2 -/
def antragsberechtigt (s : Streit) (a : Antragsteller) : Wertung :=
  match s, a with
  | .art59aDienstrecht, .bediensteterMandatar | .art59aDienstrecht, .dienstbehoerde => ja
  | _, _ => offen

/-- Die Zuständigkeit der Kommission: für die drei genannten Streitigkeiten `some true`, für andere sagt Art 59b nichts (`none`).
    @key art59b/abs2/satz1
    @key art59b/abs2/satz2 -/
def kommissionZustaendig : Streit → Option Bool
  | .sonstiger => none
  | _ => some true

/-- Antragsberechtigt sind bei Art 59a die beiden Genannten, alles andere bleibt offen; zuständig ist die Kommission für die drei Fälle. -/
theorem antrag_faelle :
    antragsberechtigt .art59aDienstrecht .bediensteterMandatar = ja ∧ antragsberechtigt .art59aDienstrecht .dienstbehoerde = ja ∧
    antragsberechtigt .art59aDienstrecht .sonstiger = offen ∧ antragsberechtigt .richterSenat .bediensteterMandatar = offen ∧
    antragsberechtigt .mitgliedPraesident .dienstbehoerde = offen ∧
    kommissionZustaendig .richterSenat = some true ∧ kommissionZustaendig .sonstiger = none := by decide

/-- Art 59b Abs 3 Satz 1: Ein Mitglied des Nationalrates oder des Bundesrates, das öffentlich Bediensteter ist, hat der Kommission jährlich seine Regelung der Dienstfreistellung oder
    Außerdienststellung und die Überprüfung der Arbeitsleistung mitzuteilen (`some true`); wer die Voraussetzungen nicht erfüllt, ist nicht erfasst (`none`).
    @key art59b/abs3/satz1 -/
def mitteilungspflicht (mandatar oeffentlichBediensteter : Bool) : Option Bool :=
  if mandatar && oeffentlichBediensteter then some true else none

/-- Wie Art 59b Abs 3 Satz 4 zu lesen ist: „dem Nationalrat – soweit Mitglieder des Bundesrates betroffen sind, dem Bundesrat“. -/
inductive BerichtLesart where
  /-- Der Bericht geht an den Nationalrat, soweit Mitglieder des Nationalrates betroffen sind, an den Bundesrat, soweit Mitglieder des Bundesrates betroffen sind. -/
  | getrennt
  /-- Der Bericht geht immer an den Nationalrat, zusätzlich an den Bundesrat, soweit Mitglieder des Bundesrates betroffen sind. -/
  | immerNationalrat
  deriving DecidableEq, Repr

/-- Die Empfänger des jährlichen Berichts: (an den Nationalrat, an den Bundesrat). Der Bericht ist zu veröffentlichen.
    @key art59b/abs3/satz4 -/
def berichtsempfaenger (l : BerichtLesart) (nationalratBetroffen bundesratBetroffen : Bool) : Bool × Bool :=
  match l with
  | .getrennt => (nationalratBetroffen, bundesratBetroffen)
  | .immerNationalrat => (true, bundesratBetroffen)

/-- Die Lesarten gehen auseinander, wenn nur Mitglieder des Bundesrates betroffen sind. -/
theorem berichts_lesarten :
    berichtsempfaenger .getrennt false true = (false, true) ∧ berichtsempfaenger .immerNationalrat false true = (true, true) ∧
    berichtsempfaenger .getrennt true false = berichtsempfaenger .immerNationalrat true false := by decide

/-- Grenzfälle der Pflichten mit Voraussetzung (`some`: Pflicht, `none`: der Satz greift nicht): Art 56 Abs 1, Art 57 Abs 3 Satz 3 und Abs 5 Satz 1, Art 59a Abs 1 und Abs 2 Satz 1, Art 59b Abs 3 Satz 1. Jede
    Voraussetzung ist einzeln notwendig. -/
theorem pflichten_faelle :
    auftragsgebunden true = some false ∧ auftragsgebunden false = none ∧
    verfolgungMussUnterbleiben true = some true ∧ verfolgungMussUnterbleiben false = none ∧
    verhaftungBekanntzugeben true = some true ∧ verhaftungBekanntzugeben false = none ∧
    freieZeitFuerBewerbung true 14 = some 14 ∧ freieZeitFuerBewerbung false 14 = none ∧
    freistellungGeboten true true true = some true ∧ freistellungGeboten false true true = none ∧
    freistellungGeboten true false true = none ∧ freistellungGeboten true true false = none ∧
    mitteilungspflicht true true = some true ∧ mitteilungspflicht false true = none ∧
    mitteilungspflicht true false = none ∧ mitteilungspflicht false false = none := by decide

/-- Art 59b Abs 1: Die Mitglieder der Gruppen Länder, Gemeinden und Richter ernennt der Bundespräsident, die der beiden Präsidentengruppen werden namhaft gemacht. -/
theorem ernennung_faelle :
    vomBundespraesidentenZuErnennen .praesidentenNationalrat = false ∧ vomBundespraesidentenZuErnennen .vorsitzenderBundesrat = false ∧
    vomBundespraesidentenZuErnennen .laender = true ∧ vomBundespraesidentenZuErnennen .gemeinden = true ∧
    vomBundespraesidentenZuErnennen .richter = true := by decide

/-- Ein Drittel heißt mindestens ein Drittel: bei einem Mitglied genügt dieses eine, bei vier Mitgliedern genügt eines nicht; die Außerdienststellung lässt keinen Anspruch auf Bezug über 0 hinaus. -/
theorem drittel_und_ausserdienst :
    entscheidungEinzuholen false 1 1 = true ∧ entscheidungEinzuholen false 1 4 = false ∧ entscheidungEinzuholen false 2 6 = true ∧
    hoechstanteilVH .ausserDienst = 0 ∧ hoechstanteilVH .dienstfrei = 75 := by decide

/-- Die Immunität endet mit dem späteren Datum aus dem Zusammentritt und dem Erlöschen der Funktion. -/
theorem immunitaetsende_spaeter :
    immunitaetsende ⟨2027, 11, 9⟩ (some ⟨2027, 12, 31⟩) = ⟨2027, 12, 31⟩ ∧ immunitaetsende ⟨2027, 11, 9⟩ (some ⟨2027, 10, 1⟩) = ⟨2027, 11, 9⟩ := by decide +kernel

/-- Die bisherige Tätigkeit ändert die maßgebliche nicht: Die tatsächliche zählt (Dokumentation an Zahlen, kein Rechenwert). -/
theorem massgebliche_faelle : massgeblicheTaetigkeit (1 : Nat) 2 = 1 ∧ massgeblicheTaetigkeit (2 : Nat) 1 = 2 := ⟨rfl, rfl⟩

end AustrianLawLean.BVG.Mandatare
