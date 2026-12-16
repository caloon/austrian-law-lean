import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AVG.Angehoerige
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Aufschiebende Wirkung, Vorverfahren beim Verwaltungsgericht und Befangenheit (§§ 30 bis 32 VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 30 (`NOR40153301`), § 30a (`NOR40254652`), § 30b (`NOR40254653`), § 30c (`NOR40254654`), § 31 (`NOR40205002`), § 32 (`NOR12011217`).

Zitate:
* **§ 30 VwGG:**
  * § 30 Abs 1 Satz 1: „Die Revision hat keine aufschiebende Wirkung.“
  * § 30 Abs 1 Satz 2: „Dasselbe gilt für den Antrag auf Wiedereinsetzung in den vorigen Stand wegen Versäumung der Revisionsfrist.“
  * § 30 Abs 2 Satz 1: „Bis zur Vorlage der Revision hat das Verwaltungsgericht, ab Vorlage der Revision hat der Verwaltungsgerichtshof jedoch auf Antrag des Revisionswerbers die aufschiebende Wirkung mit Beschluss zuzuerkennen, wenn dem nicht zwingende öffentliche Interessen entgegenstehen und nach Abwägung der berührten öffentlichen Interessen und Interessen anderer Parteien mit dem Vollzug des angefochtenen Erkenntnisses oder mit der Ausübung der durch das angefochtene Erkenntnis eingeräumten Berechtigung für den Revisionswerber ein unverhältnismäßiger Nachteil verbunden wäre.“
  * § 30 Abs 2 Satz 2: „Die Zuerkennung der aufschiebenden Wirkung bedarf nur dann einer Begründung, wenn durch sie Interessen anderer Parteien berührt werden.“
  * § 30 Abs 2 Satz 3: „Wenn sich die Voraussetzungen, die für die Entscheidung über die aufschiebende Wirkung der Revision maßgebend waren, wesentlich geändert haben, ist von Amts wegen oder auf Antrag einer Partei neu zu entscheiden.“
  * § 30 Abs 3: „Der Verwaltungsgerichtshof kann ab Vorlage der Revision Beschlüsse gemäß Abs. 2 von Amts wegen oder auf Antrag einer Partei aufheben oder abändern, wenn er die Voraussetzungen der Zuerkennung der aufschiebenden Wirkung anders beurteilt oder wenn sich die Voraussetzungen, die für die Entscheidung über die aufschiebende Wirkung der Revision maßgebend waren, wesentlich geändert haben.“
  * § 30 Abs 4 Satz 1: „Beschlüsse gemäß Abs. 2 und 3 sind den Parteien zuzustellen.“
  * § 30 Abs 4 Satz 2: „Wird die aufschiebende Wirkung zuerkannt, ist der Vollzug des angefochtenen Erkenntnisses aufzuschieben und sind die hiezu erforderlichen Anordnungen zu treffen; der Inhaber der durch das angefochtene Erkenntnis eingeräumten Berechtigung darf diese nicht ausüben.“
  * § 30 Abs 5: „Auf die Beschlüsse der Verwaltungsgerichte sind die für ihre Erkenntnisse geltenden Bestimmungen dieses Paragraphen sinngemäß anzuwenden.“
* **§ 30a VwGG:**
  * § 30a Abs 1: „Revisionen, die sich wegen Versäumung der Einbringungsfrist oder wegen Unzuständigkeit des Verwaltungsgerichtshofes nicht zur Behandlung eignen oder denen die Einwendung der entschiedenen Sache oder der Mangel der Berechtigung zu ihrer Erhebung entgegensteht, sind ohne weiteres Verfahren mit Beschluss zurückzuweisen.“
  * § 30a Abs 2 Satz 1: „Revisionen, denen keiner der im Abs. 1 bezeichneten Umstände entgegensteht, bei denen jedoch die Vorschriften über die Form und den Inhalt (§§ 23, 24, 28, 29) nicht eingehalten wurden, sind zur Behebung der Mängel unter Setzung einer kurzen Frist zurückzustellen; die Versäumung dieser Frist gilt als Zurückziehung.“
  * § 30a Abs 2 Satz 2: „Dem Revisionswerber steht es frei, einen neuen, dem Mängelbehebungsauftrag voll Rechnung tragenden Schriftsatz unter Wiedervorlage der zurückgestellten unverbesserten Revision einzubringen.“
  * § 30a Abs 3: „Das Verwaltungsgericht hat über den Antrag auf Zuerkennung der aufschiebenden Wirkung unverzüglich mit Beschluss zu entscheiden.“
  * § 30a Abs 4: „Das Verwaltungsgericht hat den anderen Parteien Ausfertigungen der Revision samt Beilagen mit der Aufforderung zuzustellen, binnen einer mit höchstens acht Wochen festzusetzenden Frist eine Revisionsbeantwortung einzubringen.“
  * § 30a Abs 5: „Im Fall des § 29 hat das Verwaltungsgericht eine Ausfertigung der Revision samt Beilagen auch dem zuständigen Bundesminister bzw. der Landesregierung mit der Mitteilung zuzustellen, dass es ihm bzw. ihr freisteht, binnen einer mit höchstens acht Wochen festzusetzenden Frist eine Revisionsbeantwortung einzubringen.“
  * § 30a Abs 6 Satz 1: „Nach Ablauf der Fristen gemäß Abs. 4 und 5 hat das Verwaltungsgericht den anderen Parteien Ausfertigungen der eingelangten Revisionsbeantwortungen samt Beilagen zuzustellen und dem Verwaltungsgerichtshof die Revision und die Revisionsbeantwortungen samt Beilagen unter Anschluss der Akten des Verfahrens vorzulegen.“
  * § 30a Abs 6 Satz 2: „Gleichzeitig hat das Verwaltungsgericht den Parteien eine Mitteilung über die Vorlage der Revision an den Verwaltungsgerichtshof zuzustellen; diese Mitteilung hat den Hinweis zu enthalten, dass Schriftsätze ab Vorlage der Revision an den Verwaltungsgerichtshof unmittelbar bei diesem einzubringen sind.“
  * § 30a Abs 7 Satz 1: „Hat das Verwaltungsgericht in seinem Erkenntnis oder Beschluss ausgesprochen, dass die Revision nicht gemäß Art. 133 Abs. 4 B-VG zulässig ist, sind die Abs. 1 bis 6 nicht anzuwenden.“
  * § 30a Abs 7 Satz 2: „Das Verwaltungsgericht hat den anderen Parteien sowie im Fall des § 29 dem zuständigen Bundesminister bzw. der Landesregierung eine Ausfertigung der außerordentlichen Revision samt Beilagen zuzustellen und dem Verwaltungsgerichtshof die außerordentliche Revision samt Beilagen unter Anschluss der Akten des Verfahrens vorzulegen.“
  * § 30a Abs 7 Satz 3: „Gleichzeitig hat das Verwaltungsgericht den Parteien eine Mitteilung über die Vorlage der Revision an den Verwaltungsgerichtshof zuzustellen; diese Mitteilung hat den Hinweis zu enthalten, dass Schriftsätze ab Vorlage der außerordentlichen Revision an den Verwaltungsgerichtshof unmittelbar bei diesem einzubringen sind.“
  * § 30a Abs 8 Satz 1: „Auf Fristsetzungsanträge sind die Abs. 1 und 2 sinngemäß anzuwenden.“
  * § 30a Abs 8 Satz 2: „Das Verwaltungsgericht hat dem Verwaltungsgerichtshof den Fristsetzungsantrag unter Anschluss der Akten des Verfahrens vorzulegen.“
  * § 30a Abs 8 Satz 3: „Gleichzeitig hat das Verwaltungsgericht den Parteien eine Mitteilung über die Vorlage des Fristsetzungsantrages an den Verwaltungsgerichtshof zuzustellen; diese Mitteilung hat den Hinweis zu enthalten, dass Schriftsätze ab Vorlage des Fristsetzungsantrages an den Verwaltungsgerichtshof unmittelbar bei diesem einzubringen sind.“
  * § 30a Abs 9: „Auf Anträge auf Wiederaufnahme des Verfahrens und auf Wiedereinsetzung in den vorigen Stand sind die Abs. 1 und 2 sinngemäß anzuwenden.“
  * § 30a Abs 10 Satz 1: „Hat das Verwaltungsgericht Verfahrensschritte gemäß den Abs. 2 und 4 bis 7 nicht oder nicht vollständig vorgenommen, kann der Verwaltungsgerichtshof dem Verwaltungsgericht die Revision samt Beilagen unter Anschluss der Akten des Verfahrens mit dem Auftrag zurückstellen, diese Verfahrensschritte binnen einer ihm zu setzenden kurzen Frist nachzuholen.“
  * § 30a Abs 10 Satz 2: „Der Verwaltungsgerichtshof kann diese Verfahrensschritte auch selbst vornehmen, wenn dies im Interesse der Zweckmäßigkeit, Raschheit, Einfachheit und Kostenersparnis gelegen ist.“
* **§ 30b VwGG:**
  * § 30b Abs 1: „Soweit das Verwaltungsgericht die Revision bzw. den Fristsetzungsantrag als unzulässig zurückweist, kann jede Partei binnen zwei Wochen nach Zustellung des Beschlusses beim Verwaltungsgericht den Antrag stellen, dass die Revision bzw. der Fristsetzungsantrag dem Verwaltungsgerichtshof zur Entscheidung vorgelegt wird (Vorlageantrag).“
  * § 30b Abs 2 Satz 1: „Das Verwaltungsgericht hat dem Verwaltungsgerichtshof den Vorlageantrag und die Revision bzw. den Fristsetzungsantrag unter Anschluss der Akten des Verfahrens vorzulegen.“
  * § 30b Abs 2 Satz 2: „Gleichzeitig hat das Verwaltungsgericht den Parteien eine Mitteilung über die Vorlage der Revision bzw. des Fristsetzungsantrages an den Verwaltungsgerichtshof zuzustellen; diese Mitteilung hat den Hinweis zu enthalten, dass Schriftsätze ab Vorlage der Revision bzw. des Fristsetzungsantrages an den Verwaltungsgerichtshof unmittelbar bei diesem einzubringen sind.“
  * § 30b Abs 3: „Verspätete und unzulässige Vorlageanträge sind vom Verwaltungsgericht mit Beschluss zurückzuweisen.“
* **§ 30c VwGG:**
  * § 30c Abs 1 Satz 1: „Das Verwaltungsgericht kann Vorlageanträge, Revisionen und Revisionsbeantwortungen samt Beilagen, Fristsetzungsanträge und Akten des Verfahrens im Original, als Ausdruck von elektronischen Dokumenten oder als Kopie vorlegen.“
  * § 30c Abs 1 Satz 2: „Der Verwaltungsgerichtshof kann auch die Vorlage im Original oder eine Einsicht ins Original anordnen.“
  * § 30c Abs 1 Satz 3: „Die Vorlage kann auch im elektronischen Weg erfolgen.“
  * § 30c Abs 2 Satz 1: „Die vom Verwaltungsgericht vorgelegten Akten des Verfahrens sowie die vom Verwaltungsgerichtshof angeforderten Akten von Gerichten und Verwaltungsbehörden sind nach Abschluss des Verfahrens des Verwaltungsgerichtshofes zurückzustellen.“
  * § 30c Abs 2 Satz 2: „Wurden diese Akten elektronisch übermittelt, sind die diesbezüglichen Daten vom Verwaltungsgerichtshof nach Abschluss seines Verfahrens zu löschen.“
* **§ 31 VwGG:**
  * § 31 Abs 1 Satz 1: „Mitglieder des Gerichtshofes und Schriftführer haben sich unter Anzeige an den Präsidenten der Ausübung ihres Amtes wegen Befangenheit zu enthalten“
  * § 31 Abs 1 Z 1: „in Rechtssachen, an denen sie selbst, einer ihrer Angehörigen (§ 36a AVG) oder eine von ihnen vertretene schutzberechtigte Person beteiligt sind;“
  * § 31 Abs 1 Z 2: „in Rechtssachen, in denen sie als Bevollmächtigte einer Partei bestellt waren oder bestellt sind;“
  * § 31 Abs 1 Z 3: „wenn sie in einem dem Verfahren vor dem Verwaltungsgerichtshof vorangegangenen Verfahren mitgewirkt haben;“
  * § 31 Abs 1 Z 4: „wenn sonstige wichtige Gründe vorliegen, die geeignet sind, in ihre volle Unbefangenheit Zweifel zu setzen.“
  * § 31 Abs 2 Satz 1: „Aus den im Abs. 1 angeführten Gründen können Mitglieder des Gerichtshofes und Schriftführer auch von den Parteien, und zwar spätestens zu Beginn der Verhandlung, abgelehnt werden.“
  * § 31 Abs 2 Satz 2: „Stützt sich die Ablehnung auf Abs. 1 Z 4, so hat die Partei die hiefür maßgebenden Gründe glaubhaft zu machen.“
  * § 31 Abs 2 Satz 3: „Über die Ablehnung entscheidet in Abwesenheit des Abgelehnten der für die Rechtssache zuständige Senat durch Beschluss; bei Stimmengleichheit gibt die Stimme des Vorsitzenden den Ausschlag.“
  * § 31 Abs 2 Satz 4: „Werden der Vorsitzende oder so viele Mitglieder des Senates abgelehnt, dass nicht wenigstens drei verbleiben, so hat der Präsident die Beschlussfassung über den Ablehnungsantrag dem nach der Geschäftsverteilung vorgesehenen Senat zuzuweisen.“
  * § 31 Abs 2 Satz 5: „Beschließt der hiezu berufene Senat, dass die Ablehnung begründet ist, so hat der Präsident den Eintritt des Ersatzmitgliedes (§ 11 Abs. 3) zu verfügen.“
* **§ 32 VwGG:**
  * § 32: „Der Verwaltungsgerichtshof nimmt seine Zuständigkeit in jeder Lage des Verfahrens von Amts wegen wahr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 30 (5 Treffer), § 30a bis § 32 (je 0 Treffer; 0 Treffer heißt nur, dass unter der Norm „VwGG §30a“ usw. im RIS (Justiz) nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH. Alle gespeicherten Rechtssätze stammen vom OGH und sprechen noch von der „Beschwerde“ an den VwGH gegen Bescheide (Rechtslage vor der Verwaltungsgerichtsbarkeits-Novelle 2012); sie werden nur zur Wirkung der aufschiebenden Wirkung gelesen, nicht als Auslegung von § 30 Abs 2:
* § 30, OGH **RS0036838** (`ECLI:AT:OGH0002:1985:RS0036838`, 4Ob335/85; 1Ob127/15f; 2015-11-24): »Wird durch den Beschluß des VwGH über die Zuerkennung der aufschiebenden Wirkung die rechtsgestaltende Untersagungswirkung des (formell rechtskräftigen) Verwaltungsbescheides aufgeschoben, liegt ein die Gerichte bindender rechtskräftiger Verwaltungsbescheid nicht vor. Dies bedeutet, daß die Gerichte entweder die verwaltungsrechtliche Vorfrage (hier: Vorliegen der Voraussetzungen für die Ausübung des angemeldeten Handelsgewerbes) selbständig zu beurteilen oder das Verfahren bis zur rechtskräftigen, eine Bindungswirkung hervorrufenden Beendigung des Verwaltungsverfahrens unterbrechen müssen. - Untersagtes Gewerbe.« Gelesen: Ist die Wirkung des Bescheides aufgeschoben, bindet er die Gerichte nicht. Das ist die zivilgerichtliche Folge von § 30 Abs 4 Satz 2 (Vollzug aufschieben), im Modell nicht abgebildet (`lageNachBeschluss` rechnet nur die Lage im Verwaltungsverfahren).
* § 30, OGH **RS0126566** (`ECLI:AT:OGH0002:2010:RS0126566`, 9ObA42/10g; 2010-12-22): »Hat der Dienstgeber von der ihm vom Behindertenausschuss bzw der Berufungskommission eingeräumten Kündigungsmöglichkeit bereits Gebrauch gemacht, bleibt die ausgesprochene Kündigung selbst dann wirksam, wenn der Verwaltungsgerichtshof der Beschwerde des Dienstnehmers zu einem Zeitpunkt vor Ablauf der Kündigungsfrist aufschiebende Wirkung zuerkannt hat.« Gelesen: Eine schon ausgesprochene Kündigung bleibt wirksam, auch wenn später aufschiebende Wirkung zuerkannt wird. Das passt zu § 30 Abs 4 Satz 2 (Aufschub des Vollzugs, kein Rückwirken) und ist nicht modelliert.
* § 30, OGH **RS0051246** (`ECLI:AT:OGH0002:1982:RS0051246`, 4Ob61/81; 1982-05-18): »Auch einer Beschwerde gegen einen Bescheid, der - wie die Zustimmung des Einigungsamtes zur Kündigung eines Betriebsratsmitgliedes nach §§ 120 ff ArbVG - seinem Inhalt nach nicht zwangsweise vollstreckt werden kann, kann unter den Voraussetzungen des § 30 Abs 2 VwGG aufschiebende Wirkung zuerkannt werden (so schon SozM II B 229, 395; Arb 6071 weiterer Nachweis).« Gelesen: Auch ein nicht vollstreckbarer Bescheid kann aufschiebende Wirkung erhalten. Der Wortlaut des § 30 Abs 2 verlangt keinen vollstreckbaren Inhalt; im Modell hat `zuerkennung` keinen entsprechenden Eingang.
Gelesen und nicht übernommen: RS0036867 (der Rechtssatz besteht nur aus einer Überschrift) und RS0036998 (sagt über die Wirkung eines „Aufschiebungsbescheides“ nach altem Recht, ohne Bezug zum Wortlaut des geltenden § 30).

## Spannungen

**Wortlautfragen, nicht entschieden:**
* **„Sinngemäß“ (§ 30a Abs 8 Satz 1, Abs 9):** Der Text sagt nicht, ob die sinngemäße Anwendung auf Fristsetzungs-, Wiederaufnahme- und Wiedereinsetzungsanträge Abweichungen verlangt (etwa beim Katalog der Zurückweisungsgründe, der auf die Revision zugeschnitten ist). Das Modell liest sie als dieselbe Rechnung (`vorpruefungFuer`); jede Abweichung wäre eine eigene Lesart.
* **Zwei Voraussetzungen oder eine Abwägung (§ 30 Abs 2 Satz 1):** Der Satz verlangt, dass dem „nicht zwingende öffentliche Interessen entgegenstehen“ und dass „nach Abwägung“ der berührten Interessen ein „unverhältnismäßiger Nachteil“ für den Revisionswerber verbunden wäre. Das Modell liest zwei getrennte Merkmale: zwingende öffentliche Interessen schließen aus, der unverhältnismäßige Nachteil ist die zweite Voraussetzung (`zuerkennung`). Die Gegenlesart (eine einzige Abwägung, in der zwingende Interessen nur ein Gewicht sind) ist nicht abgebildet.
* **„Nur dann“ (§ 30 Abs 2 Satz 2):** „bedarf nur dann einer Begründung, wenn durch sie Interessen anderer Parteien berührt werden“ kann als notwendige Bedingung (nur dann) oder als genau-dann gelesen werden. Beide Lesarten sind bewiesen (`begruendungNoetig`, `lesarten_unterscheiden_sich_nur_bei_beruehrung`); ohne Berührung stimmen sie überein.
* **Was bei Abs 7 aus den Abs 1 bis 6 des § 30a wird:** Satz 1 erklärt die Abs 1 bis 6 für nicht anwendbar, wenn das Verwaltungsgericht die Revision für nicht zulässig erklärt hat. Zu den Abs 1 bis 6 gehört auch Abs 3 (unverzügliche Entscheidung über die aufschiebende Wirkung); § 30 Abs 2 Satz 1 verteilt die Zuständigkeit zur Zuerkennung bis zur Vorlage aber weiter auf das Verwaltungsgericht. Das Modell trennt beides (`zustaendig` gilt unabhängig vom Weg, `wegVwG` regelt nur das Vorverfahren); der Text sagt nicht, ob die Pflicht zur „unverzüglichen“ Entscheidung im Fall des Abs 7 entfällt.

## Befunde

* **Keine aufschiebende Wirkung kraft Gesetzes (`aufschiebende_wirkung_nie_kraft_gesetzes`):** Weder die Revision noch der Wiedereinsetzungsantrag wegen Versäumung der Revisionsfrist hat sie; die Lage ändert sich erst mit einem Beschluss (`lage_ohne_zuerkennung`, `lage_mit_zuerkennung`).
* **Zuständigkeit folgt der Vorlage (`zustaendig_faelle`):** Bis zur Vorlage das Verwaltungsgericht, ab Vorlage der Verwaltungsgerichtshof; dieselbe Verteilung gilt für die Abänderung (`abaenderungsstelle_ist_zustaendig`).
* **Feststehend schlägt offen (`zuerkennung_zwingende_interessen_schlagen_offenen_nachteil`):** Stehen zwingende öffentliche Interessen fest entgegen, ist die Pflicht zur Zuerkennung auch bei offenem Nachteil ausgeschlossen. Umgekehrt entscheidet ein feststehender Nachteil nicht, solange das zwingende Interesse offen ist (`zuerkennung_offen_bleibt_offen`). Der Ausgang `keinePflicht` heißt nur, dass Abs 2 Satz 1 keine Pflicht begründet; ein Verbot der Zuerkennung folgt aus dem Text nicht.
* **Ohne Antrag sagt Abs 2 Satz 1 nichts (`zuerkennung_ohne_antrag`):** Satz 3 und Abs 3 lassen eine Entscheidung von Amts wegen zu (`neuEntscheidungPflicht`, `abaenderungMoeglich`).
* **Das Vorverfahren hat den engeren Katalog als § 34:** § 30a Abs 1 nennt Fristversäumnis, Unzuständigkeit, entschiedene Sache und fehlende Berechtigung, nicht aber das Fehlen der Voraussetzungen des Art 133 Abs 4 B-VG; diese prüft der Verwaltungsgerichtshof (§ 34 Abs 1, Modul zur Einstellung und Zurückweisung). Hat das Verwaltungsgericht die Revision nicht für zulässig erklärt, entfällt das Vorverfahren ganz (`wegVwG_direktvorlage`).
* **Formmangel ohne Zurückweisungsgrund führt zur Zurückstellung (`vorpruefung_faelle`):** Ein Zurückweisungsgrund schlägt den Formmangel (`vorpruefung_zurueckweisung_schlaegt_formmangel`); ein versäumter Mängelbehebungsauftrag gilt als Zurückziehung, auch wenn die Behebung später einlangt oder übergeben wird; maßgebend ist der Tag der Übergabe an den Zustelldienst (Postlauf nach § 33 Abs 3 AVG, `folgeMangelauftrag_grenzen`, `folgeMangelauftrag_postlauf`).
* **Revisionsbeantwortung höchstens acht Wochen (`beantwortungsfristEnde_grenzen`):** Bei acht Wochen eine Frist, bei neun keine zulässige Fristsetzung (`none`, nicht „unbegrenzt“); die Vorlage ist erst nach Ablauf aller Fristen möglich (`vorlageNachFristen_grenzen`, am Endtag noch nicht, am Tag danach).
* **Vorlageantrag (`vorlageantrag_grenzen`):** Zwei Wochen ab Zustellung des Zurückweisungsbeschlusses; am Endtag rechtzeitig, am Tag danach verspätet; ohne Zurückweisung der Revision unzulässig.
* **Befangenheit (`enthaltung_feststehend_schlaegt_offen`, `enthaltung_ohne_grund_nach_z1_bis_3`):** Ein feststehender Grund nach Z 1 bis 3 macht die Enthaltung zur Pflicht, auch wenn Z 4 offen ist; sonst entscheidet die Wertung der sonstigen wichtigen Gründe. Die Angehörigeneigenschaft kommt aus `AustrianLawLean.AVG.Angehoerige.istAngehoeriger` (§ 36a AVG); bei einem offenen Pflege- oder Wahlverhältnis bleibt Z 1 offen (`enthaltung_z1_angehoeriger_offen`).
* **Stimmengleichheit (`ablehnungBegruendet_grenzen`):** Bei gleich vielen Stimmen gibt die Stimme des Vorsitzenden den Ausschlag.
* **Ersatzmitglied (`eintrittErsatzmitglied_faelle`):** Ist die Ablehnung begründet, hat der Präsident den Eintritt des Ersatzmitgliedes zu verfügen; ohne begründete Ablehnung besteht die Pflicht nicht.
* **Sinngemäße Anwendung (`vorpruefungFuer_sinngemaess`, `vorpruefungFuer_faelle`):** Fristsetzungsanträge sowie Anträge auf Wiederaufnahme und Wiedereinsetzung werden nach Abs 1 und 2 wie die Revision geprüft.
* **Neue Entscheidung (`neuEntscheidungPflicht_faelle`):** Mit Anstoß hängt die Pflicht an der Wertung der wesentlichen Änderung; ohne Anstoß ordnet Satz 3 nichts an (`none`).
* **Wer über die Ablehnung entscheidet (`ablehnungsstelle_faelle`):** Der zuständige Senat, außer der Vorsitzende ist abgelehnt oder es verbleiben weniger als drei Mitglieder; dann der nach der Geschäftsverteilung vorgesehene Senat.

**Annahmen:**
* Die Eingaben des Vorverfahrens (Fristversäumnis, Unzuständigkeit, entschiedene Sache, Berechtigung, Formmangel) sind Ergebnisse einer Prüfung, die das Modell nicht durchführt (`Revisionsmaengel`).
* Fristen sind Tageszahlen der Bausteine von `AustrianLawLean.AVG.Fristen` (Verschiebung nach § 33 Abs 2 AVG, Postlauf nach § 33 Abs 3 AVG). Die Anwendung beruht auf § 62 Abs 1 VwGG (das AVG ist anzuwenden, soweit das VwGG nichts anderes bestimmt); die Fristbestimmungen im ersten Teil des VwGG (Paket 1) wurden hier nicht gelesen.
* Zeitpunkte der Verhandlung sind abstrakte Zahlen (`Zeitpunkt`), nicht Datum und Uhrzeit.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 109 Mutanten, 101 gültig, 96 getötet, 5 überlebt, 8 ungültig (Fehler in einer Definition).
* Überlebt: vier Vertauschungen von Argumenten bei `Wertung.und` oder `Wertung.oder` (äquivalent, die Verknüpfungen sind kommutativ) und in `ablehnungBegruendet` der Vergleich `gegen < fuer` gegen `gegen ≤ fuer`; auch der ist äquivalent, weil im `else`-Zweig `fuer ≠ gegen` gilt.
* Sätze ohne brechenden Mutanten: `vorpruefungFuer_sinngemaess` (die vier Antragsarten rechnen bewusst gleich; `vorpruefungFuer` hat keinen gültigen Mutanten, der nur diesen Satz bräche, die Fälle in `vorpruefungFuer_faelle` decken die Ausgänge ab).
* Definitionen ohne gültigen Mutanten: `vorpruefungFuer` (siehe oben) und der Alias `Zeitpunkt`.

## Nicht modelliert

* @nicht-modelliert p30/abs4/satz1: Zustellungspflicht für Beschlüsse ohne Frist und ohne Voraussetzung; wie zugestellt wird, regelt das ZustG, nicht dieser Satz (§ 30 Abs 4 Satz 1: „Beschlüsse gemäß Abs. 2 und 3 sind den Parteien zuzustellen.“)
* @nicht-modelliert p30a/abs2/satz2: Freiheitsrecht des Revisionswerbers (neuer Schriftsatz unter Wiedervorlage) ohne Voraussetzung, Frist oder Rechtsfolge, die zu rechnen wäre
* @nicht-modelliert p30a/abs3: Pflicht, „unverzüglich“ zu entscheiden; der unbestimmte Zeitbegriff hat keine Zahl, die prüfbar wäre
* @nicht-modelliert p30a/abs6/satz2: Inhalt der Mitteilung über die Vorlage (Hinweis auf unmittelbare Einbringung beim Verwaltungsgerichtshof): Pflichtinhalt eines Schreibens, kein Merkmal einer Prüfung
* @nicht-modelliert p30a/abs7/satz3: Inhalt der Mitteilung über die Vorlage der außerordentlichen Revision (wie Abs 6 Satz 2)
* @nicht-modelliert p30a/abs8/satz2: Vorlagepflicht des Verwaltungsgerichts samt Akten ohne Voraussetzung und Frist
* @nicht-modelliert p30a/abs8/satz3: Inhalt der Mitteilung über die Vorlage des Fristsetzungsantrages (wie Abs 6 Satz 2)
* @nicht-modelliert p30a/abs10/satz1: Ermessen des Verwaltungsgerichtshofs (Zurückstellen mit Auftrag, „kurze Frist“) ohne Zahl und ohne Voraussetzung außer dem Unterbleiben von Verfahrensschritten
* @nicht-modelliert p30a/abs10/satz2: Ermessen („wenn dies im Interesse der Zweckmäßigkeit, Raschheit, Einfachheit und Kostenersparnis gelegen ist“): unbestimmte Rechtsbegriffe ohne Folgerung, die sich rechnen ließe
* @nicht-modelliert p30b/abs2/satz1: Vorlagepflicht samt Akten nach dem Vorlageantrag, ohne Voraussetzung und Frist
* @nicht-modelliert p30b/abs2/satz2: Inhalt der Mitteilung über die Vorlage (wie § 30a Abs 6 Satz 2)
* @nicht-modelliert p30c/abs1/satz1: Wahlrecht über die Form der Vorlage (Original, Ausdruck, Kopie) ohne Rechtsfolge
* @nicht-modelliert p30c/abs1/satz2: Anordnungsbefugnis des Verwaltungsgerichtshofs (Original, Einsicht) ohne Voraussetzung
* @nicht-modelliert p30c/abs1/satz3: Zulassung der elektronischen Vorlage, technische Form ohne prüfbare Voraussetzung
* @nicht-modelliert p30c/abs2/satz1: Rückstellung der Akten nach Abschluss des Verfahrens: Pflicht ohne Voraussetzung und Frist
* @nicht-modelliert p30c/abs2/satz2: Löschung elektronisch übermittelter Akten nach Abschluss: Datenverwaltungspflicht ohne Frist
* @nicht-modelliert p32/t1: Der Grundsatz, dass der Verwaltungsgerichtshof seine Zuständigkeit in jeder Lage des Verfahrens von Amts wegen wahrnimmt, nennt weder eine Voraussetzung noch eine Frist; die Prüfung der Zuständigkeit steht als Zurückweisungsgrund in `vorpruefung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30 bis 32 VwGG (aufschiebende Wirkung, Vorverfahren beim Verwaltungsgericht, Vorlageantrag, Befangenheit und Ablehnung) | `zuerkennung`, `zustaendig_faelle`, `vorpruefung_faelle`, `wegVwG_direktvorlage`, `beantwortungsfristEnde_grenzen`, `vorlageantrag_grenzen`, `enthaltung_feststehend_schlaegt_offen`, `ablehnungBegruendet_grenzen`

namespace AustrianLawLean.VwGG.AufschiebendeWirkung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.AVG.Angehoerige (Beziehung istAngehoeriger)

/-! ## § 30 VwGG: aufschiebende Wirkung -/

/-- Was § 30 Abs 1 anspricht: die Revision und der Wiedereinsetzungsantrag wegen Versäumung der Revisionsfrist. -/
inductive Gegenstand where
  /-- Die Revision. -/
  | revision
  /-- Der Antrag auf Wiedereinsetzung in den vorigen Stand wegen Versäumung der Revisionsfrist. -/
  | wiedereinsetzungRevisionsfrist
  deriving DecidableEq, Repr

/-- § 30 Abs 1 Satz 1 und 2 VwGG: Die Revision hat keine aufschiebende Wirkung, und dasselbe gilt für den Antrag auf Wiedereinsetzung wegen
    Versäumung der Revisionsfrist. `false` heißt: keine aufschiebende Wirkung kraft Gesetzes (nur ein Beschluss nach Abs 2 kann sie geben).
    @key p30/abs1/satz1
    @key p30/abs1/satz2 -/
def aufschiebendeWirkungKraftGesetzes : Gegenstand → Bool
  | .revision => false
  | .wiedereinsetzungRevisionsfrist => false

/-- **Satz:** Kein Gegenstand des Abs 1 hat aufschiebende Wirkung kraft Gesetzes. -/
theorem aufschiebende_wirkung_nie_kraft_gesetzes (g : Gegenstand) :
    aufschiebendeWirkungKraftGesetzes g = false := by
  cases g <;> rfl

/-- Das Gericht, das über die aufschiebende Wirkung entscheidet. -/
inductive Stelle where
  /-- Das Verwaltungsgericht (bis zur Vorlage der Revision). -/
  | verwaltungsgericht
  /-- Der Verwaltungsgerichtshof (ab Vorlage der Revision). -/
  | verwaltungsgerichtshof
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Satz 1 VwGG: Bis zur Vorlage der Revision entscheidet das Verwaltungsgericht, ab Vorlage der Verwaltungsgerichtshof.
    `vorgelegt`: die Revision ist dem Verwaltungsgerichtshof vorgelegt.
    @key p30/abs2/satz1 -/
def zustaendig (vorgelegt : Bool) : Stelle :=
  if vorgelegt then .verwaltungsgerichtshof else .verwaltungsgericht

/-- **Satz (beidseitig):** Vor der Vorlage das Verwaltungsgericht, nach der Vorlage der Verwaltungsgerichtshof. -/
theorem zustaendig_faelle :
    zustaendig false = .verwaltungsgericht ∧ zustaendig true = .verwaltungsgerichtshof := by
  decide

/-- Ausgang der Prüfung nach § 30 Abs 2 Satz 1. -/
inductive Zuerkennung where
  /-- Die aufschiebende Wirkung ist auf Antrag zuzuerkennen (Pflicht). -/
  | zuzuerkennen
  /-- Die Voraussetzungen der Pflicht fehlen feststehend; ein Verbot der Zuerkennung folgt daraus nicht. -/
  | keinePflicht
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  /-- Es liegt kein Antrag vor; Satz 1 sagt dann nichts. -/
  | ohneAntrag
  deriving DecidableEq, Repr

/-- `Zuerkennung` als flacher Ergebnistyp (`offen` ist der offene Ausgang). -/
instance : Verfeinerbar Zuerkennung := Verfeinerbar.flach Zuerkennung.offen

/-- § 30 Abs 2 Satz 1 VwGG: Auf Antrag ist die aufschiebende Wirkung zuzuerkennen, wenn dem nicht zwingende öffentliche Interessen entgegenstehen
    (`zwingendeInteressen`, Wertung) und nach Abwägung mit dem Vollzug oder der Ausübung der Berechtigung ein unverhältnismäßiger Nachteil für den
    Revisionswerber verbunden wäre (`unverhaeltnismaessigerNachteil`, Wertung). Beide Wertungen sind Eingaben ohne Voreinstellung; die Lesart
    der zwei getrennten Merkmale steht unter Spannungen.
    @key p30/abs2/satz1 -/
def zuerkennung (antrag : Bool) (zwingendeInteressen unverhaeltnismaessigerNachteil : Wertung) : Zuerkennung :=
  if !antrag then .ohneAntrag
  else match Wertung.und (Wertung.nicht zwingendeInteressen) unverhaeltnismaessigerNachteil with
    | .ja => .zuzuerkennen
    | .nein => .keinePflicht
    | .offen => .offen

/-- **Satz (alle Ausgänge):** Pflicht, keine Pflicht (durch den Nachteil und durch das zwingende Interesse), offen, ohne Antrag. -/
theorem zuerkennung_faelle :
    zuerkennung true .nein .ja = .zuzuerkennen ∧ zuerkennung true .nein .nein = .keinePflicht ∧
    zuerkennung true .ja .ja = .keinePflicht ∧ zuerkennung true .offen .ja = .offen ∧
    zuerkennung true .nein .offen = .offen ∧ zuerkennung false .nein .ja = .ohneAntrag := by
  decide

/-- **Satz (feststehend schlägt offen):** Ein feststehendes zwingendes öffentliches Interesse schließt die Pflicht aus, auch wenn der Nachteil offen ist;
    ebenso ein feststehend fehlender Nachteil bei offenem zwingendem Interesse. -/
theorem zuerkennung_zwingende_interessen_schlagen_offenen_nachteil :
    zuerkennung true .ja .offen = .keinePflicht ∧ zuerkennung true .offen .nein = .keinePflicht := by
  decide

/-- **Satz (offen bleibt offen):** Ist der Nachteil feststehend, aber das zwingende Interesse offen, bleibt das Ergebnis offen. -/
theorem zuerkennung_offen_bleibt_offen : zuerkennung true .offen .ja = .offen ∧ zuerkennung true .nein .offen = .offen := by
  decide

/-- **Satz (ohne Antrag, unabhängig von den Wertungen):** Ohne Antrag sagt Abs 2 Satz 1 nichts. -/
theorem zuerkennung_ohne_antrag (a b : Wertung) : zuerkennung false a b = .ohneAntrag := by
  rfl

/-- **Satz (Monotonie in beiden Wertungen):** Entscheidet man eine offene Wertung, verfeinert sich das Ergebnis. -/
theorem zuerkennung_monoton (antrag : Bool) :
    Monoton (fun p : Wertung × Wertung => zuerkennung antrag p.1 p.2) := by
  rintro ⟨a, b⟩ ⟨a', b'⟩ ⟨h1, h2⟩
  have h1' : a = .offen ∨ a = a' := h1
  have h2' : b = .offen ∨ b = b' := h2
  clear h1 h2
  show zuerkennung antrag a b = .offen ∨ zuerkennung antrag a b = zuerkennung antrag a' b'
  cases antrag <;> cases a <;> cases a' <;> cases b <;> cases b' <;>
    simp_all [zuerkennung, Wertung.und, Wertung.nicht]

/-- Lesart zu „nur dann“ in § 30 Abs 2 Satz 2. -/
inductive LesartBegruendung where
  /-- Notwendige Bedingung: ohne Berührung keine Begründung, mit Berührung sagt Satz 2 nichts. -/
  | nurDann
  /-- Genau dann: mit Berührung ist zu begründen. -/
  | genauDann
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Satz 2 VwGG: Die Zuerkennung bedarf nur dann einer Begründung, wenn durch sie Interessen anderer Parteien berührt werden.
    `some false`: keine Begründung nötig; `some true`: nötig; `none`: Satz 2 sagt es nicht (bei der Lesart „nur dann“ mit Berührung; die
    Pflicht kann sich aus anderen Vorschriften ergeben, etwa aus der sinngemäßen Anwendung der Begründungspflicht für Beschlüsse).
    @key p30/abs2/satz2 -/
def begruendungNoetig (l : LesartBegruendung) (interessenAndererParteienBeruehrt : Bool) : Option Bool :=
  if interessenAndererParteienBeruehrt then
    (match l with
     | .nurDann => none
     | .genauDann => some true)
  else some false

/-- **Satz (die Lesarten unterscheiden sich nur bei Berührung):** Ohne Berührung sind beide gleich (`some false`), mit Berührung sagt „nur dann“ nichts
    und „genau dann“ verlangt die Begründung. -/
theorem lesarten_unterscheiden_sich_nur_bei_beruehrung :
    begruendungNoetig .nurDann false = begruendungNoetig .genauDann false ∧
    begruendungNoetig .nurDann true = none ∧ begruendungNoetig .genauDann true = some true := by
  decide

/-- **Satz (ohne Berührung, beide Lesarten):** Ohne Berührung anderer Parteien ist keine Begründung nötig. -/
theorem begruendungNoetig_ohne_beruehrung :
    begruendungNoetig .nurDann false = some false ∧ begruendungNoetig .genauDann false = some false := by
  decide

/-- Anstoß einer neuen Entscheidung nach § 30 Abs 2 Satz 3. -/
inductive Anstoss where
  /-- Das Gericht entscheidet von Amts wegen neu. -/
  | vonAmtsWegen
  /-- Eine Partei beantragt die neue Entscheidung. -/
  | antragPartei
  /-- Weder noch. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Satz 3 VwGG: Haben sich die Voraussetzungen, die für die Entscheidung über die aufschiebende Wirkung maßgebend waren, wesentlich geändert
    (`wesentlichGeaendert`, Wertung), ist von Amts wegen oder auf Antrag einer Partei neu zu entscheiden. `ja`: Pflicht; `nein`: Satz 3 begründet keine Pflicht;
    ohne Anstoß ordnet der Satz nichts an (`none`, nicht „offen“: die Norm ist dann nicht anwendbar).
    @key p30/abs2/satz3 -/
def neuEntscheidungPflicht (a : Anstoss) (wesentlichGeaendert : Wertung) : Option Wertung :=
  match a with
  | .keiner => none
  | .vonAmtsWegen => some wesentlichGeaendert
  | .antragPartei => some wesentlichGeaendert

/-- **Satz (Beispiele):** Mit Anstoß hängt die Pflicht an der Wertung; ohne Anstoß ordnet Satz 3 nichts an (`none`), auch bei feststehender Änderung. -/
theorem neuEntscheidungPflicht_faelle :
    neuEntscheidungPflicht .antragPartei .ja = some .ja ∧ neuEntscheidungPflicht .vonAmtsWegen .nein = some .nein ∧
    neuEntscheidungPflicht .keiner .ja = none ∧ neuEntscheidungPflicht .antragPartei .offen = some .offen := by
  decide

/-- § 30 Abs 3 VwGG: Der Verwaltungsgerichtshof kann ab Vorlage einen Beschluss nach Abs 2 aufheben oder abändern, wenn er die Voraussetzungen der
    Zuerkennung anders beurteilt oder wenn sich die Voraussetzungen wesentlich geändert haben (beide Wertungen).
    @key p30/abs3 -/
def abaenderungMoeglich (andersBeurteilt wesentlichGeaendert : Wertung) : Wertung :=
  Wertung.oder andersBeurteilt wesentlichGeaendert

/-- **Satz (feststehend schlägt offen):** Ist einer der beiden Gründe gegeben, ist die Abänderung möglich, auch wenn der andere offen ist; sind beide verneint, ist sie nach Abs 3 nicht möglich. -/
theorem abaenderungMoeglich_faelle :
    abaenderungMoeglich .ja .offen = .ja ∧ abaenderungMoeglich .offen .ja = .ja ∧
    abaenderungMoeglich .nein .nein = .nein ∧ abaenderungMoeglich .nein .offen = .offen := by
  decide

/-- § 30 Abs 3 und 5 VwGG: Ab Vorlage ändert der Verwaltungsgerichtshof ab; auf die Beschlüsse der Verwaltungsgerichte sind die Bestimmungen des
    Paragraphen sinngemäß anzuwenden, vor der Vorlage ändert also das Verwaltungsgericht ab.
    @key p30/abs5 -/
def abaenderungsstelle (vorgelegt : Bool) : Stelle := zustaendig vorgelegt

/-- **Satz:** Die abändernde Stelle ist die zuständige. -/
theorem abaenderungsstelle_ist_zustaendig (v : Bool) : abaenderungsstelle v = zustaendig v := rfl

/-- Die Lage des Vollzugs nach einem Beschluss gemäß Abs 2. -/
structure Lage where
  /-- Der Vollzug des angefochtenen Erkenntnisses ist aufzuschieben. -/
  vollzugAufgeschoben : Bool
  /-- Darf der Inhaber die eingeräumte Berechtigung ausüben? `none`: Abs 4 sagt es nicht. -/
  berechtigungAusuebbar : Option Bool
  deriving DecidableEq, Repr

/-- § 30 Abs 4 Satz 2 VwGG: Wird die aufschiebende Wirkung zuerkannt, ist der Vollzug aufzuschieben, und der Inhaber der durch das Erkenntnis
    eingeräumten Berechtigung darf sie nicht ausüben. Ohne Zuerkennung gilt Abs 1: kein Aufschub; über die Ausübung sagt Abs 4 dann nichts.
    @key p30/abs4/satz2 -/
def lageNachBeschluss (zuerkannt : Bool) : Lage :=
  if zuerkannt then ⟨true, some false⟩ else ⟨false, none⟩

/-- **Satz (mit Zuerkennung):** Aufschub, Berechtigung nicht ausübbar. -/
theorem lage_mit_zuerkennung : lageNachBeschluss true = ⟨true, some false⟩ := rfl

/-- **Satz (ohne Zuerkennung):** Kein Aufschub, und Abs 4 sagt nichts über die Ausübung (`none`, nicht „ausübbar“). -/
theorem lage_ohne_zuerkennung : lageNachBeschluss false = ⟨false, none⟩ := rfl

/-! ## § 30a VwGG: Vorverfahren beim Verwaltungsgericht -/

/-- Die Merkmale, die das Verwaltungsgericht nach § 30a Abs 1 und 2 prüft. Alle Felder sind Pflichtfelder und Ergebnisse einer Prüfung, die das Modell
    nicht durchführt. -/
structure Revisionsmaengel where
  /-- Die Einbringungsfrist wurde versäumt. -/
  einbringungsfristVersaeumt : Bool
  /-- Der Verwaltungsgerichtshof ist unzuständig. -/
  verwaltungsgerichtshofUnzustaendig : Bool
  /-- Der Revision steht die Einwendung der entschiedenen Sache entgegen. -/
  entschiedeneSache : Bool
  /-- Es fehlt die Berechtigung zur Erhebung. -/
  berechtigungFehlt : Bool
  /-- Form oder Inhalt (§§ 23, 24, 28, 29, im Text zum ersten Teil des Gesetzes) sind mangelhaft. -/
  formOderInhaltMangelhaft : Bool
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach § 30a Abs 1 und 2. -/
inductive Vorpruefung where
  /-- Ohne weiteres Verfahren mit Beschluss zurückzuweisen (Abs 1). -/
  | zurueckweisen
  /-- Zur Behebung der Mängel unter Setzung einer kurzen Frist zurückzustellen (Abs 2 Satz 1). -/
  | zurueckstellenZurBehebung
  /-- Abs 1 und 2 stehen dem Fortgang nicht entgegen (das ist keine Aussage über die Zulässigkeit). -/
  | fortgang
  deriving DecidableEq, Repr

/-- § 30a Abs 1 und Abs 2 Satz 1 VwGG: Ein Zurückweisungsgrund führt zur Zurückweisung ohne weiteres Verfahren; liegt keiner vor, aber ein Mangel
    der Form oder des Inhalts, ist zur Behebung zurückzustellen.
    @key p30a/abs1
    @key p30a/abs2/satz1 -/
def vorpruefung (m : Revisionsmaengel) : Vorpruefung :=
  if m.einbringungsfristVersaeumt || m.verwaltungsgerichtshofUnzustaendig || m.entschiedeneSache || m.berechtigungFehlt then .zurueckweisen
  else if m.formOderInhaltMangelhaft then .zurueckstellenZurBehebung
  else .fortgang

/-- **Satz (alle Ausgänge):** Zurückweisung (je Grund), Zurückstellung, Fortgang. -/
theorem vorpruefung_faelle :
    vorpruefung ⟨true, false, false, false, false⟩ = .zurueckweisen ∧ vorpruefung ⟨false, true, false, false, false⟩ = .zurueckweisen ∧
    vorpruefung ⟨false, false, true, false, false⟩ = .zurueckweisen ∧ vorpruefung ⟨false, false, false, true, false⟩ = .zurueckweisen ∧
    vorpruefung ⟨false, false, false, false, true⟩ = .zurueckstellenZurBehebung ∧
    vorpruefung ⟨false, false, false, false, false⟩ = .fortgang := by
  decide

/-- **Satz (Zurückweisungsgrund schlägt Formmangel):** Mit einem Zurückweisungsgrund wird zurückgewiesen, auch bei Formmangel. -/
theorem vorpruefung_zurueckweisung_schlaegt_formmangel :
    vorpruefung ⟨true, false, false, false, true⟩ = .zurueckweisen := by
  decide

/-- Folge eines Mängelbehebungsauftrags. -/
inductive FolgeMangelauftrag where
  /-- Der Mangel wurde fristgerecht behoben. -/
  | behoben
  /-- Die Frist wurde versäumt: Die Revision gilt als zurückgezogen. -/
  | alsZurueckgezogen
  /-- Die Frist läuft noch. -/
  | fristLaeuft
  deriving DecidableEq, Repr

/-- § 30a Abs 2 Satz 1 zweiter Halbsatz VwGG: Die Versäumung der Frist gilt als Zurückziehung. `fristEnde`: letzter Tag der gesetzten Frist;
    `uebergabeAm`: Tag, an dem die Behebung dem Zustelldienst übergeben wurde (`none`: noch nicht); `heute`: der Tag der Beurteilung.
    Für die Frist zur Behebung gilt § 33 Abs 3 AVG wie bei `vorlageantrag`: Die Übergabe am Endtag wahrt die Frist, der Postlauf zählt nicht
    (`AustrianLawLean.AVG.Fristen.rechtzeitigMitPostlauf`). Die „kurze Frist“ ist ein Eingang, kein Wert.
    @key p30a/abs2/satz1 -/
def folgeMangelauftrag (fristEnde heute : Tag) (uebergabeAm : Option Tag) : FolgeMangelauftrag :=
  match uebergabeAm with
  | some t => if rechtzeitigMitPostlauf fristEnde t then .behoben else .alsZurueckgezogen
  | none => if heute ≤ fristEnde then .fristLaeuft else .alsZurueckgezogen

/-- **Satz (Grenzfälle, beidseitig):** Übergabe am Endtag fristgerecht, am Tag danach versäumt; ohne Behebung am Endtag noch laufend, am Tag danach
    als zurückgezogen. -/
theorem folgeMangelauftrag_grenzen :
    folgeMangelauftrag 100 100 (some 100) = .behoben ∧ folgeMangelauftrag 100 101 (some 101) = .alsZurueckgezogen ∧
    folgeMangelauftrag 100 100 none = .fristLaeuft ∧ folgeMangelauftrag 100 101 none = .alsZurueckgezogen := by
  decide

/-- **Satz (Postlauf):** Wurde die Behebung am Endtag übergeben und beurteilt man am Tag danach (die Behebung langt erst jetzt ein), gilt die Frist als
    gewahrt; die Zurückziehungsfiktion greift nicht zu früh. Wurde sie erst am Tag nach dem Endtag übergeben, ist die Frist versäumt. -/
theorem folgeMangelauftrag_postlauf :
    folgeMangelauftrag 100 101 (some 100) = .behoben ∧ folgeMangelauftrag 100 105 (some 101) = .alsZurueckgezogen := by
  decide

/-- Die Art des Antrags, auf den die Prüfung nach § 30a Abs 1 und 2 angewandt wird. -/
inductive Antragsart where
  /-- Die Revision (unmittelbar, Abs 1 und 2). -/
  | revision
  /-- Der Fristsetzungsantrag (Abs 8 Satz 1). -/
  | fristsetzungsantrag
  /-- Der Antrag auf Wiederaufnahme des Verfahrens (Abs 9). -/
  | wiederaufnahme
  /-- Der Antrag auf Wiedereinsetzung in den vorigen Stand (Abs 9). -/
  | wiedereinsetzung
  deriving DecidableEq, Repr

/-- § 30a Abs 8 Satz 1 und Abs 9 VwGG: Auf Fristsetzungsanträge und auf Anträge auf Wiederaufnahme oder Wiedereinsetzung sind Abs 1 und 2 sinngemäß anzuwenden.
    Das Modell liest „sinngemäß“ als dieselbe Rechnung wie bei der Revision (`vorpruefung`), mit denselben Gründen und Folgen; Abweichungen nennt der Text nicht
    (Lesart, siehe Spannungen).
    @key p30a/abs8/satz1
    @key p30a/abs9 -/
def vorpruefungFuer (a : Antragsart) (m : Revisionsmaengel) : Vorpruefung :=
  match a with
  | .revision => vorpruefung m
  | .fristsetzungsantrag => vorpruefung m
  | .wiederaufnahme => vorpruefung m
  | .wiedereinsetzung => vorpruefung m

/-- **Satz (sinngemäß gleich):** Für jede Antragsart gilt die Prüfung der Revision; Beispiele für alle drei Ausgänge je Antragsart. -/
theorem vorpruefungFuer_sinngemaess (a : Antragsart) (m : Revisionsmaengel) : vorpruefungFuer a m = vorpruefung m := by
  cases a <;> rfl

theorem vorpruefungFuer_faelle :
    vorpruefungFuer .fristsetzungsantrag ⟨true, false, false, false, false⟩ = .zurueckweisen ∧
    vorpruefungFuer .wiederaufnahme ⟨false, false, false, false, true⟩ = .zurueckstellenZurBehebung ∧
    vorpruefungFuer .wiedereinsetzung ⟨false, false, false, false, false⟩ = .fortgang ∧
    vorpruefungFuer .revision ⟨false, false, true, false, true⟩ = .zurueckweisen := by
  decide

/-- Der Weg einer Revision beim Verwaltungsgericht. -/
inductive Weg where
  /-- Zurückweisung durch das Verwaltungsgericht (Abs 1). -/
  | zurueckweisung
  /-- Zurückstellung zur Mängelbehebung (Abs 2). -/
  | mangelbehebung
  /-- Revisionsbeantwortung einholen, dann vorlegen (Abs 4 bis 6). -/
  | beantwortungUndVorlage
  /-- Ohne Vorverfahren vorlegen (Abs 7). -/
  | direktvorlage
  deriving DecidableEq, Repr

/-- § 30a Abs 7 Satz 1 und 2 VwGG: Hat das Verwaltungsgericht ausgesprochen, dass die Revision nicht gemäß Art 133 Abs 4 B-VG zulässig ist, sind die Abs 1 bis 6
    nicht anzuwenden; die außerordentliche Revision wird den anderen Parteien zugestellt und mit den Akten vorgelegt. Sonst gelten Abs 1, 2 und 4 bis 6.
    @key p30a/abs7/satz1
    @key p30a/abs7/satz2 -/
def wegVwG (ausspruchNichtZulaessig : Bool) (m : Revisionsmaengel) : Weg :=
  if ausspruchNichtZulaessig then .direktvorlage
  else match vorpruefung m with
    | .zurueckweisen => .zurueckweisung
    | .zurueckstellenZurBehebung => .mangelbehebung
    | .fortgang => .beantwortungUndVorlage

/-- **Satz (Direktvorlage):** Mit dem Ausspruch „nicht zulässig“ entfällt das Vorverfahren, auch wenn Zurückweisungsgründe vorliegen: Die Prüfung dieser
    Gründe bleibt dem Verwaltungsgerichtshof (§ 34). -/
theorem wegVwG_direktvorlage (m : Revisionsmaengel) : wegVwG true m = .direktvorlage := rfl

/-- **Satz (Weg ohne Ausspruch, alle Ausgänge):** Zurückweisung, Mangelbehebung, Beantwortung und Vorlage. -/
theorem wegVwG_faelle :
    wegVwG false ⟨true, false, false, false, false⟩ = .zurueckweisung ∧
    wegVwG false ⟨false, false, false, false, true⟩ = .mangelbehebung ∧
    wegVwG false ⟨false, false, false, false, false⟩ = .beantwortungUndVorlage := by
  decide

/-- § 30a Abs 4 und 5 VwGG: Die anderen Parteien (Abs 4) und im Fall des § 29 der zuständige Bundesminister bzw. die Landesregierung (Abs 5) erhalten eine
    Frist zur Revisionsbeantwortung von höchstens acht Wochen. `none`: eine Frist von mehr als acht Wochen ist nicht zulässig gesetzt, es gibt kein Fristende.
    @key p30a/abs4
    @key p30a/abs5 -/
def beantwortungsfristEnde (k : Kalender) (zustellung : Tag) (wochen : Nat) : Option Tag :=
  if wochen ≤ 8 then some (fristEndeWochen k zustellung wochen) else none

/-- **Satz (Grenzfälle, beidseitig):** Zustellung Montag, 7. 12. 2026: acht Wochen enden Montag, 1. 2. 2027; neun Wochen sind nicht zulässig. -/
theorem beantwortungsfristEnde_grenzen :
    beantwortungsfristEnde kalender2026 (tagNr 2026 12 7) 8 = some (tagNr 2027 2 1) ∧
    beantwortungsfristEnde kalender2026 (tagNr 2026 12 7) 9 = none := by
  decide +kernel

/-- § 30a Abs 6 Satz 1 VwGG: Nach Ablauf der Fristen gemäß Abs 4 und 5 sind die Beantwortungen zuzustellen und ist vorzulegen. Die Vorlage ist möglich, wenn
    `heute` nach dem Endtag der Frist nach Abs 4 und, im Fall des § 29, nach dem der Frist nach Abs 5 liegt.
    @key p30a/abs6/satz1 -/
def vorlageNachFristen (heute ende4 : Tag) (ende5 : Option Tag) : Bool :=
  decide (ende4 < heute) && (match ende5 with
    | none => true
    | some e => decide (e < heute))

/-- **Satz (Grenzfälle, beidseitig):** Am Endtag der späteren Frist noch nicht, am Tag danach; ohne Frist nach Abs 5 zählt nur Abs 4. -/
theorem vorlageNachFristen_grenzen :
    vorlageNachFristen 100 100 none = false ∧ vorlageNachFristen 101 100 none = true ∧
    vorlageNachFristen 105 100 (some 105) = false ∧ vorlageNachFristen 106 100 (some 105) = true := by
  decide

/-! ## § 30b VwGG: Vorlageantrag -/

/-- Ausgang über einen Vorlageantrag. -/
inductive Vorlageantrag where
  /-- Die Revision (der Fristsetzungsantrag) ist dem Verwaltungsgerichtshof vorzulegen. -/
  | vorzulegen
  /-- Der Antrag ist mit Beschluss zurückzuweisen (verspätet oder unzulässig). -/
  | zurueckzuweisen
  deriving DecidableEq, Repr

/-- § 30b Abs 1 und 3 VwGG: Hat das Verwaltungsgericht die Revision als unzulässig zurückgewiesen, kann jede Partei binnen zwei Wochen nach Zustellung des
    Beschlusses den Vorlageantrag stellen; verspätete und unzulässige Anträge sind zurückzuweisen. `uebergabe`: Tag der Übergabe an den Zustelldienst.
    Unzulässig ist der Antrag hier, wenn keine Zurückweisung vorliegt oder der Antragsteller keine Partei ist.
    @key p30b/abs1
    @key p30b/abs3 -/
def vorlageantrag (k : Kalender) (revisionZurueckgewiesen antragstellerIstPartei : Bool) (zustellung uebergabe : Tag) : Vorlageantrag :=
  if revisionZurueckgewiesen && antragstellerIstPartei && rechtzeitigMitPostlauf (fristEndeWochen k zustellung 2) uebergabe then .vorzulegen
  else .zurueckzuweisen

/-- **Satz (Grenzfälle, beidseitig):** Zustellung Montag, 7. 12. 2026, Ende Montag, 21. 12. 2026: am Endtag vorzulegen, am Tag danach zurückzuweisen; ohne
    Zurückweisung der Revision oder ohne Parteistellung zurückzuweisen. -/
theorem vorlageantrag_grenzen :
    vorlageantrag kalender2026 true true (tagNr 2026 12 7) (tagNr 2026 12 21) = .vorzulegen ∧
    vorlageantrag kalender2026 true true (tagNr 2026 12 7) (tagNr 2026 12 22) = .zurueckzuweisen ∧
    vorlageantrag kalender2026 false true (tagNr 2026 12 7) (tagNr 2026 12 14) = .zurueckzuweisen ∧
    vorlageantrag kalender2026 true false (tagNr 2026 12 7) (tagNr 2026 12 14) = .zurueckzuweisen := by
  decide +kernel

/-! ## § 31 VwGG: Befangenheit und Ablehnung -/

/-- § 31 Abs 1 Z 1 VwGG: Beteiligt in der Rechtssache ist das Mitglied selbst, einer seiner Angehörigen (§ 36a AVG) oder eine von ihm vertretene schutzberechtigte
    Person. Die Angehörigeneigenschaft ist die Wertung von `AustrianLawLean.AVG.Angehoerige.istAngehoeriger`.
    @key p31/abs1/z1 -/
def grundZ1 (selbstBeteiligt : Bool) (b : Beziehung) (verbindungBesteht angehoerigerBeteiligt schutzberechtigteBeteiligt : Bool) : Wertung :=
  Wertung.oder (Wertung.ofBool selbstBeteiligt)
    (Wertung.oder (Wertung.und (istAngehoeriger b verbindungBesteht) (Wertung.ofBool angehoerigerBeteiligt))
      (Wertung.ofBool schutzberechtigteBeteiligt))

/-- § 31 Abs 1 Satz 1, Z 1 bis 4 VwGG: Mitglieder und Schriftführer haben sich der Amtsausübung zu enthalten, wenn Z 1 (Beteiligung), Z 2 (als Bevollmächtigter
    einer Partei bestellt gewesen oder noch), Z 3 (Mitwirkung im vorangegangenen Verfahren) oder Z 4 (sonstige wichtige Gründe, die Zweifel an der
    vollen Unbefangenheit begründen: Wertung) vorliegen. `ja`: Pflicht; `nein`: Abs 1 begründet keine Pflicht.
    @key p31/abs1/satz1
    @key p31/abs1/z2
    @key p31/abs1/z3
    @key p31/abs1/z4 -/
def enthaltung (z1 : Wertung) (bevollmaechtigter vorangegangenesVerfahren : Bool) (sonstigeGruende : Wertung) : Wertung :=
  Wertung.oder z1 (Wertung.oder (Wertung.ofBool bevollmaechtigter) (Wertung.oder (Wertung.ofBool vorangegangenesVerfahren) sonstigeGruende))

/-- **Satz (feststehend schlägt offen):** Ein feststehender Grund nach Z 1 bis 3 macht die Enthaltung zur Pflicht, auch wenn Z 4 offen ist. -/
theorem enthaltung_feststehend_schlaegt_offen :
    enthaltung .ja false false .offen = .ja ∧ enthaltung .nein true false .offen = .ja ∧
    enthaltung .nein false true .offen = .ja := by
  decide

/-- **Satz (kein Grund ist nein, offene Wertung bleibt offen):** Ohne Grund nach Z 1 bis 3 entscheidet allein Z 4. -/
theorem enthaltung_ohne_grund_nach_z1_bis_3 :
    enthaltung .nein false false .nein = .nein ∧ enthaltung .nein false false .offen = .offen ∧
    enthaltung .nein false false .ja = .ja := by
  decide

/-- **Satz (Z 1 mit § 36a AVG):** Der Ehegatte als Beteiligter begründet Z 1; ein Verwandter in der Seitenlinie im fünften Grad nicht; ein Pflegeverhältnis, dessen Ende
    der Text nicht regelt, lässt Z 1 offen. -/
theorem enthaltung_z1_angehoeriger_offen :
    grundZ1 false .ehegatte true true false = .ja ∧
    grundZ1 false (.verwandt (.seite 5)) true true false = .nein ∧
    grundZ1 false .wahlOderPflege false true false = .offen := by
  decide

/-- Zeitpunkte der Verhandlung sind abstrakte Zahlen. -/
abbrev Zeitpunkt := Nat

/-- § 31 Abs 2 Satz 1 VwGG: Die Parteien können Mitglieder und Schriftführer aus den Gründen des Abs 1 spätestens zu Beginn der Verhandlung ablehnen.
    `verhandlungsbeginn`: `none`, wenn keine Verhandlung stattfindet (der Satz nennt dann keinen Zeitpunkt, daher `none` als Ergebnis).
    @key p31/abs2/satz1 -/
def ablehnungRechtzeitig (verhandlungsbeginn : Option Zeitpunkt) (ablehnung : Zeitpunkt) : Option Bool :=
  match verhandlungsbeginn with
  | none => none
  | some b => some (decide (ablehnung ≤ b))

/-- **Satz (Grenzfälle, beidseitig):** Zum Beginn rechtzeitig, danach nicht; ohne Verhandlung nennt der Satz keine Grenze. -/
theorem ablehnungRechtzeitig_grenzen :
    ablehnungRechtzeitig (some 100) 100 = some true ∧ ablehnungRechtzeitig (some 100) 101 = some false ∧
    ablehnungRechtzeitig none 5 = none := by
  decide

/-- § 31 Abs 2 Satz 2 VwGG: Stützt sich die Ablehnung auf Abs 1 Z 4, hat die Partei die maßgebenden Gründe glaubhaft zu machen. Wahr: die Anforderung ist erfüllt
    (oder greift nicht); falsch: die Ablehnung nach Z 4 ist nicht glaubhaft gemacht.
    @key p31/abs2/satz2 -/
def glaubhaftmachungErfuellt (stuetztSichAufZ4 glaubhaftGemacht : Bool) : Bool := !stuetztSichAufZ4 || glaubhaftGemacht

/-- **Satz (beidseitig):** Nur bei Z 4 ohne Glaubhaftmachung ist die Anforderung nicht erfüllt. -/
theorem glaubhaftmachung_beidseitig :
    glaubhaftmachungErfuellt true true = true ∧ glaubhaftmachungErfuellt true false = false ∧
    glaubhaftmachungErfuellt false false = true := by
  decide

/-- § 31 Abs 2 Satz 3 VwGG: Der Senat entscheidet in Abwesenheit des Abgelehnten durch Beschluss; bei Stimmengleichheit gibt die Stimme des Vorsitzenden den
    Ausschlag. `fuer`/`gegen`: Stimmen für und gegen die Begründetheit der Ablehnung; `vorsitzFuer`: der Vorsitzende stimmt für die Begründetheit.
    @key p31/abs2/satz3 -/
def ablehnungBegruendet (fuer gegen : Nat) (vorsitzFuer : Bool) : Bool :=
  if fuer = gegen then vorsitzFuer else decide (gegen < fuer)

/-- **Satz (Grenzfälle, beidseitig):** Mehrheit entscheidet; bei Gleichstand der Vorsitzende. -/
theorem ablehnungBegruendet_grenzen :
    ablehnungBegruendet 3 2 false = true ∧ ablehnungBegruendet 2 3 true = false ∧
    ablehnungBegruendet 2 2 true = true ∧ ablehnungBegruendet 2 2 false = false := by
  decide

/-- § 31 Abs 2 Satz 5 VwGG: Beschließt der hiezu berufene Senat, dass die Ablehnung begründet ist, hat der Präsident den Eintritt des Ersatzmitgliedes (§ 11 Abs 3, im Text
    zum ersten Teil des Gesetzes) zu verfügen. Wahr: Der Präsident ist zur Verfügung des Eintritts verpflichtet; Eingänge wie bei `ablehnungBegruendet`.
    @key p31/abs2/satz5 -/
def eintrittErsatzmitgliedZuVerfuegen (fuer gegen : Nat) (vorsitzFuer : Bool) : Bool := ablehnungBegruendet fuer gegen vorsitzFuer

/-- **Satz (Grenzfälle, beidseitig):** Pflicht nur bei begründeter Ablehnung (Mehrheit oder Gleichstand mit Stimme des Vorsitzenden dafür). -/
theorem eintrittErsatzmitglied_faelle :
    eintrittErsatzmitgliedZuVerfuegen 3 2 false = true ∧ eintrittErsatzmitgliedZuVerfuegen 2 3 true = false ∧
    eintrittErsatzmitgliedZuVerfuegen 2 2 true = true ∧ eintrittErsatzmitgliedZuVerfuegen 2 2 false = false := by
  decide

/-- Der Senat, der über die Ablehnung entscheidet. -/
inductive Ablehnungsstelle where
  /-- Der für die Rechtssache zuständige Senat (Satz 3). -/
  | zustaendigerSenat
  /-- Der nach der Geschäftsverteilung vorgesehene Senat, dem der Präsident die Beschlussfassung zuweist (Satz 4). -/
  | andererSenat
  deriving DecidableEq, Repr

/-- § 31 Abs 2 Satz 3 und 4 VwGG: Werden der Vorsitzende oder so viele Mitglieder abgelehnt, dass nicht wenigstens drei verbleiben, weist der Präsident die
    Beschlussfassung dem nach der Geschäftsverteilung vorgesehenen Senat zu; sonst entscheidet der zuständige Senat. `verbleibende`: Mitglieder, die nicht
    abgelehnt sind.
    @key p31/abs2/satz4 -/
def ablehnungsstelle (vorsitzAbgelehnt : Bool) (verbleibende : Nat) : Ablehnungsstelle :=
  if vorsitzAbgelehnt || verbleibende < 3 then .andererSenat else .zustaendigerSenat

/-- **Satz (Grenzfälle, beidseitig):** Bei drei verbleibenden Mitgliedern entscheidet der zuständige Senat, bei zwei oder bei abgelehntem Vorsitz ein anderer. -/
theorem ablehnungsstelle_faelle :
    ablehnungsstelle false 3 = .zustaendigerSenat ∧ ablehnungsstelle false 2 = .andererSenat ∧
    ablehnungsstelle true 5 = .andererSenat := by
  decide

end AustrianLawLean.VwGG.AufschiebendeWirkung
