import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Mündliche Verhandlung: Ort, Anberaumung, Präklusion, Leitung, Verhandlungsschrift, Videoverhandlung (§§ 40, 41, 42, 43, 43a, 44 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 40 (`NOR40205607`), § 41 (`NOR40254632`), § 42 (`NOR40148220`), § 43 (`NOR12066798`), § 43a (`NOR40254633`), § 44 (`NOR40254637`).
Die Fristen rechnen nach `AVG.Fristen` (§§ 32, 33 AVG). Das Edikt im Großverfahren (§§ 44a bis 44g) steht in `AVG.Grossverfahren`; die Vorschriften über Verhandlungsschriften (§§ 14, 15) sind nicht Teil dieses Pakets.

Zitate:
* **§ 40 AVG:**
  * § 40 Abs 1 Satz 1: „Mündliche Verhandlungen sind unter Zuziehung aller bekannten Beteiligten sowie der erforderlichen Zeugen und Sachverständigen vorzunehmen und, sofern sie mit einem Augenschein verbunden sind, womöglich an Ort und Stelle, sonst am Sitz der Behörde oder an dem Ort abzuhalten, der nach der Sachlage am zweckmäßigsten erscheint.“
  * § 40 Abs 1 Satz 2: „Bei der Auswahl des Verhandlungsortes ist, sofern die mündliche Verhandlung nicht mit einem Augenschein verbunden ist, darauf zu achten, daß dieser für körperbehinderte Beteiligte gefahrlos und tunlichst ohne fremde Hilfe zugänglich ist.“
  * § 40 Abs 1 Satz 3: „In verbundenen Verfahren (§ 39 Abs. 2b) abzuhaltende mündliche Verhandlungen sind von der Behörde tunlichst gemeinsam durchzuführen.“
  * § 40 Abs 2: „Die Behörde hat darüber zu wachen, daß die Vornahme eines Augenscheins nicht zur Verletzung eines Kunst-, Betriebs- oder Geschäftsgeheimnisses mißbraucht werde.“
* **§ 41 AVG:**
  * § 41 Abs 1 Satz 1: „Die Anberaumung einer mündlichen Verhandlung hat durch persönliche Verständigung der bekannten Beteiligten zu erfolgen.“
  * § 41 Abs 1 Satz 2: „Wenn noch andere Personen als Beteiligte in Betracht kommen, ist die Verhandlung überdies an der Amtstafel der Gemeinde, durch Verlautbarung in der für amtliche Kundmachungen der Behörde bestimmten Zeitung oder durch Verlautbarung im elektronischen Amtsblatt der Behörde kundzumachen.“
  * § 41 Abs 2 Satz 1: „Die Verhandlung ist so anzuberaumen, dass die Teilnehmer rechtzeitig und vorbereitet erscheinen können.“
  * § 41 Abs 2 Satz 2: „Die Verständigung (Kundmachung) über die Anberaumung der Verhandlung hat die für Ladungen vorgeschriebenen Angaben einschließlich des Hinweises auf die gemäß § 42 eintretenden Folgen zu enthalten.“
  * § 41 Abs 2 Satz 3: „Sie kann unter Hinweis auf die gemäß § 39 Abs. 3 eintretenden Folgen die Aufforderung an die Parteien enthalten, binnen einer angemessenen, vier Wochen möglichst nicht übersteigenden Frist alle ihnen bekannten Tatsachen und Beweismittel geltend zu machen.“
  * § 41 Abs 2 Satz 4: „Falls für Zwecke der Verhandlung Pläne oder sonstige Behelfe zur Einsicht der Beteiligten aufzulegen sind, ist dies bei der Anberaumung der Verhandlung unter Angabe von Zeit und Ort der Einsichtnahme bekanntzugeben.“
* **§ 42 AVG:**
  * § 42 Abs 1 Satz 1: „Wurde eine mündliche Verhandlung gemäß § 41 Abs. 1 zweiter Satz und in einer in den Verwaltungsvorschriften vorgesehenen besonderen Form kundgemacht, so hat dies zur Folge, dass eine Person ihre Stellung als Partei verliert, soweit sie nicht spätestens am Tag vor Beginn der Verhandlung während der Amtsstunden bei der Behörde oder während der Verhandlung Einwendungen erhebt.“
  * § 42 Abs 1 Satz 2: „Wenn die Verwaltungsvorschriften über die Form der Kundmachung nichts bestimmen, so tritt die im ersten Satz bezeichnete Rechtsfolge ein, wenn die mündliche Verhandlung gemäß § 41 Abs. 1 zweiter Satz und in geeigneter Form kundgemacht wurde.“
  * § 42 Abs 1a Satz 1: „Die Kundmachung im Internet unter der Adresse der Behörde gilt als geeignet, wenn sich aus einer dauerhaften Kundmachung an der Amtstafel der Behörde ergibt, dass solche Kundmachungen im Internet erfolgen können und unter welcher Adresse sie erfolgen.“
  * § 42 Abs 1a Satz 2: „Sonstige Formen der Kundmachung sind geeignet, wenn sie sicherstellen, dass ein Beteiligter von der Verhandlung voraussichtlich Kenntnis erlangt.“
  * § 42 Abs 2: „Wurde eine mündliche Verhandlung nicht gemäß Abs. 1 kundgemacht, so erstreckt sich die darin bezeichnete Rechtsfolge nur auf jene Beteiligten, die rechtzeitig die Verständigung von der Anberaumung der Verhandlung erhalten haben.“
  * § 42 Abs 3 Satz 1: „Eine Person, die glaubhaft macht, daß sie durch ein unvorhergesehenes oder unabwendbares Ereignis verhindert war, rechtzeitig Einwendungen zu erheben, und die kein Verschulden oder nur ein minderer Grad des Versehens trifft, kann binnen zwei Wochen nach dem Wegfall des Hindernisses, jedoch spätestens bis zum Zeitpunkt der rechtskräftigen Entscheidung der Sache bei der Behörde Einwendungen erheben.“
  * § 42 Abs 3 Satz 2: „Solche Einwendungen gelten als rechtzeitig erhoben und sind von jener Behörde zu berücksichtigen, bei der das Verfahren anhängig ist.“
  * § 42 Abs 4: „Versäumt derjenige, über dessen Antrag das Verfahren eingeleitet wurde, die Verhandlung, so kann sie entweder in seiner Abwesenheit durchgeführt oder auf seine Kosten auf einen anderen Termin verlegt werden.“
* **§ 43 AVG:**
  * § 43 Abs 1: „Das mit der Leitung der mündlichen Verhandlung betraute Organ (Verhandlungsleiter) hat sich von der Identität der Erschienenen zu überzeugen und ihre Stellung als Parteien oder sonst Beteiligte und die etwaige Vertretungsbefugnis zu prüfen.“
  * § 43 Abs 2 Satz 1: „Der Verhandlungsleiter eröffnet die Verhandlung und legt ihren Gegenstand dar.“
  * § 43 Abs 2 Satz 2: „Er kann die Verhandlung in Abschnitte gliedern und einen Zeitplan erstellen.“
  * § 43 Abs 2 Satz 3: „Er bestimmt die Reihenfolge, in der die Beteiligten zu hören, die Beweise aufzunehmen und die Ergebnisse früher aufgenommener Beweise oder Erhebungen vorzutragen und zu erörtern sind.“
  * § 43 Abs 2 Satz 4: „Er entscheidet über die Beweisanträge und hat offenbar unerhebliche Anträge zurückzuweisen.“
  * § 43 Abs 2 Satz 5: „Ihm steht auch die Befugnis zu, die Verhandlung nach Bedarf zu unterbrechen oder zu vertagen und den Zeitpunkt für die Fortsetzung der Verhandlung mündlich zu bestimmen.“
  * § 43 Abs 3 Satz 1: „Der Verhandlungsleiter hat die Verhandlung unter steter Bedachtnahme auf ihren Zweck zügig so zu führen, daß den Parteien das Recht auf Gehör gewahrt, anderen Beteiligten aber Gelegenheit geboten wird, bei der Feststellung des Sachverhalts mitzuwirken.“
  * § 43 Abs 3 Satz 2: „An der Sache nicht beteiligte Personen dürfen in der Verhandlung nicht das Wort ergreifen.“
  * § 43 Abs 4: „Jeder Partei muß insbesondere Gelegenheit geboten werden, alle zur Sache gehörenden Gesichtspunkte vorzubringen und unter Beweis zu stellen, Fragen an die anwesenden Zeugen und Sachverständigen zu stellen, sich über die von anderen Beteiligten, den Zeugen und Sachverständigen vorgebrachten oder die als offenkundig behandelten Tatsachen sowie über die von anderen gestellten Anträge und über das Ergebnis amtlicher Erhebungen zu äußern.“
  * § 43 Abs 5: „Stehen einander zwei oder mehrere Parteien mit einander widersprechenden Ansprüchen gegenüber, so hat der Verhandlungsleiter auf das Zustandekommen eines Ausgleichs dieser Ansprüche mit den öffentlichen und den von anderen Beteiligten geltend gemachten Interessen hinzuwirken.“
* **§ 43a AVG:**
  * § 43a Abs 1: „Über jede mündliche Verhandlung ist eine Verhandlungsschrift nach den §§ 14 und 15 aufzunehmen.“
  * § 43a Abs 2 Satz 1: „Schriftliche Äußerungen und Mitteilungen von Beteiligten, Niederschriften über Beweise, die bis zum Schluss der mündlichen Verhandlung, aber außerhalb dieser aufgenommen wurden, Berichte und schriftliche Sachverständigengutachten sind der Verhandlungsschrift anzuschließen.“
  * § 43a Abs 2 Satz 2: „Dies ist in der Verhandlungsschrift zu vermerken.“
  * § 43a Abs 2 Satz 3: „Teilnehmer an der mündlichen Verhandlung dürfen ihre Erklärungen jedoch nicht schriftlich abgeben.“
  * § 43a Abs 3: „Sobald die zulässigen Vorbringen aller Beteiligten aufgenommen sind und die Beweisaufnahme beendet ist, hat der Verhandlungsleiter die Verhandlung, gegebenenfalls nach Wiedergabe der Verhandlungsschrift (§ 14 Abs. 3) und nach mündlicher Verkündung des Bescheides (§ 62 Abs. 2), für geschlossen zu erklären.“
* **§ 44 AVG:**
  * § 44 Abs 1: „Die Behörde kann die Verhandlung, allenfalls auch nur teilweise, unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung durchführen, es sei denn, das persönliche Erscheinen aller beizuziehenden Personen vor der Behörde ist unter Berücksichtigung der Verfahrensökonomie zweckmäßiger oder aus besonderen Gründen erforderlich.“
  * § 44 Abs 2: „Eine Vertretung gemäß § 10 bei einer Teilnahme unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung ist nur zulässig, wenn nicht ausdrücklich die Teilnahme der Beteiligten oder ihrer gesetzlichen Vertreter selbst verlangt wird.“
  * § 44 Abs 3 Satz 1: „In der Verständigung ist anzugeben, ob der Beteiligte persönlich zu erscheinen hat oder ob er unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung teilzunehmen hat oder teilnehmen kann; es kann dem Beteiligten darin auch freigestellt werden, in welcher Form er teilnimmt.“
  * § 44 Abs 3 Satz 2: „Soll dem Beteiligten eine Teilnahme nur unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung möglich sein, so hat ihm die Behörde gleichzeitig eine angemessene Frist zu setzen, innerhalb derer der Beteiligte dagegen Widerspruch erheben kann; wird ein solcher Widerspruch rechtzeitig erhoben, kann der Beteiligte auch persönlich erscheinen.“
  * § 44 Abs 3 Satz 3: „In der Kundmachung ist als Form der Teilnahme jedenfalls das persönliche Erscheinen vorzusehen.“
  * § 44 Abs 3 Satz 4: „Die Verständigung und die Kundmachung haben die erforderlichen Angaben zur Teilnahme an der Verhandlung unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung und die Angabe, ob der Beteiligte oder sein gesetzlicher Vertreter selbst teilzunehmen hat oder ob die Entsendung eines Vertreters genügt und welche Folgen an ein Ausbleiben geknüpft sind, zu enthalten.“
  * § 44 Abs 3 Satz 5: „Diese Angaben sind auch in die Ladung zu einer Verhandlung unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung aufzunehmen und es ist anzugeben, in welcher Form die beizuziehende Person an der Verhandlung teilzunehmen hat.“
  * § 44 Abs 3 Satz 6: „Zur Teilnahme unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung kann die Behörde auch Personen laden, die ihren Aufenthalt (Sitz) außerhalb des Amtsbereiches der Behörde haben.“
  * § 44 Abs 4: „Niederschriften über Verhandlungen unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung bedürfen nur der Unterschrift des Verhandlungsleiters und der persönlich erschienenen beigezogenen Personen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer je Paragraph: § 40 (0 Treffer), § 41 (1), § 42 (4), § 43 (1), § 43a (0), § 44 (0). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter der jeweiligen Norm im RIS (Justiz) nichts verzeichnet ist.
* **§ 41 und § 42, Rechtsprechungssatz zur Verständigung:** RS0034840 (OGH 7Ob174/56, 16. 5. 1956): »Das Gesetz kennt nicht die Bekanntmachung durch Anschlag oder Zeitungsverlautbarung ohne Verbindung mit der persönlichen Verständigung als Form der Anberaumung einer mündlichen Verhandlung. Daraus folgt, daß die im § 42 Abs 1 angeführten Präklusionsfolgen dann nicht eintreten, wenn die persönliche Verständigung unterblieben ist.« Das Modell setzt das für bekannte Beteiligte um (`unverstaendigt_bekannter_beteiligter_bleibt_partei`); der Rechtssatz stammt von 1956 und nennt keine Unterscheidung nach bekannten und unbekannten Beteiligten (siehe Wortlautfragen).
* **§ 42, Rechtsprechungssatz zur Projektänderung:** RS0049782 (OGH 1Ob24/90, 12. 9. 1990): »Erhebliche Änderungen in der Projektgestaltung führen dazu, daß eine eingetretene Präklusion wieder wegfällt.« Das Modell setzt das um (`projektaenderung_hebt_praeklusion_auf`); es geht über den Wortlaut hinaus.
* **§ 42, ohne Umsetzung:** RS0110186 (OGH 1Ob135/98d, 19. 12. 2013): »Unterlässt der Bund im straßenpolizeilichen Bewilligungsverfahren eine auf § 25 BStG gestützte Einwendung, ist er nicht gemäß § 42 Abs 1 AVG von der Versagung einer Zustimmung gemäß § 25 BStG präkludiert.« (Zustimmung des Bundes in der Privatwirtschaftsverwaltung; hier nicht abgebildet.) RS0049780 (OGH 5Ob286/71, 3. 11. 1971): »Der Enteignete verliert dadurch, daß er trotz gehöriger Ladung der Tagsatzung im Verwaltungsverfahren, welche die Schätzung und die Bestimmung der Entschädigung zum Gegenstand hat, fernbleibt, nicht das Recht, die gerichtliche Entscheidung zu begehren.« (Enteignungsverfahren, hier nicht abgebildet.)
* **§ 43:** RS0045613 (OGH 1Ob113/69, 19. 4. 1979) nennt einen Vergleichsversuch nach „§ 43 Abs 6 AVG“ in der damaligen Zählung; das heutige Gegenstück ist Abs 5 (Hinwirken auf Ausgleich). Der Rechtssatz betrifft, ob das Ergebnis Gegenstand einer Auflage sein darf, und ist nicht modelliert.

## Spannungen

Keine belegte Spannung mit dem heutigen Wortlaut: RS0034840 stammt von 1956 und bestätigt für bekannte Beteiligte, was § 41 Abs 1 Satz 1 heute verlangt.

## Befunde

* **Ort der Verhandlung (`ort_an_ort_und_stelle`, `barrierefrei_nur_ohne_augenschein`):** Mit Augenschein womöglich an Ort und Stelle; ohne Augenschein muss der Ort für körperbehinderte Beteiligte zugänglich sein.
* **Anberaumung (`anberaumung_persoenlich_und_kundmachung`, `aufforderungsfrist_grenze`):** Persönliche Verständigung der bekannten Beteiligten ist immer nötig, die Kundmachung nur, wenn noch andere Personen in Betracht kommen; die Aufforderungsfrist soll vier Wochen möglichst nicht übersteigen (vier Wochen beidseitig geprüft).
* **Präklusion (`einwendung_rechtzeitig_grenze`, `unverstaendigt_bekannter_beteiligter_bleibt_partei`, `praeklusion_unbekannter`, `projektaenderung_hebt_praeklusion_auf`):** Wer nicht spätestens am Tag vor der Verhandlung während der Amtsstunden oder in der Verhandlung Einwendungen erhebt, verliert die Parteistellung; ein bekannter, nicht verständigter Beteiligter verliert sie nicht, ein unbekannter nur bei wirksamer Kundmachung.
* **Nachträgliche Einwendung (`nachtrag_zwei_wochen`):** zwei Wochen nach Wegfall des Hindernisses, längstens bis zur rechtskräftigen Entscheidung.
* **Verhandlungsleitung und Gehör (`gehoer_braucht_alle_drei`, `nichtbeteiligte_gesperrt`):** Die Gehörsrechte des Abs 4 sind drei Gelegenheiten, alle sind nötig.
* **Videoverhandlung (`vertretung_bei_video`, `widerspruch_grenze`, `unterschrift_bei_video`):** Bei Video ist die Vertretung nur ausgeschlossen, wenn die eigene Teilnahme ausdrücklich verlangt wird; der Widerspruch gegen die reine Videoteilnahme ist bis zum Fristende möglich.

**Wortlautfragen, die das Modell nicht entscheidet:**
* Ob die Präklusion nach Abs 1 auch einen bekannten Beteiligten trifft, der nicht persönlich verständigt wurde, weil die Kundmachung nach § 41 Abs 1 Satz 2 erfolgte, sagt Abs 1 nicht ausdrücklich; Abs 2 begrenzt die Rechtsfolge für nicht wirksam kundgemachte Verhandlungen auf Verständigte, RS0034840 (1956) verneint sie ohne Verständigung. Das Modell folgt für bekannte Beteiligte dem Rechtssatz.
* Ob der Zeitpunkt der „rechtskräftigen Entscheidung“ in Abs 3 noch eine Einwendung am selben Tag erlaubt, sagt der Text nicht; das Modell lässt den Tag selbst zu (`nachtrag_zwei_wochen`).
* Ob bei einem Vorrang der Verwaltungsvorschriften über die Form der Kundmachung („besondere Form“) die eigene Wirksamkeitsprüfung des Abs 1 Satz 2 entfällt, ist nicht geklärt; das Modell prüft nur die vorgeschriebene Form.
* Ob § 33 Abs 2 AVG (freie Tage am Fristende) auf die nach Wochen bestimmte Frist des § 42 Abs 3 anwendbar ist, sagt der Text nicht; das Modell rechnet sie wie jede nach Wochen bestimmte Frist mit der Verschiebung (`fristEndeWochen`), ebenso wie die übrigen Wochenfristen des AVG in diesen Modulen (§ 39 Abs 5, § 44e Abs 3, § 44f Abs 1 Satz 3, § 44g).

**Annahmen:**
* Zeiten sind ganze Tage (`AVG.Fristen`); der Aufrufer nennt den Kalender der freien Tage. Ob eine Kundmachung „geeignet“ ist, ist eine Wertung mit der Voreinstellung offen (Abs 1a); Unbekanntheit und Verständigung sind Tatsachen.
* Das Ergebnis `ja` bei `parteistellungBleibt` heißt: Die Parteistellung besteht fort; `nein`: sie ist nach § 42 verloren.

## Nicht modelliert

* @nicht-modelliert p40/abs1/satz3: Sollvorschrift („tunlichst gemeinsam“) für verbundene Verfahren ohne messbare Voraussetzung.
* @nicht-modelliert p40/abs2: Aufsichtspflicht der Behörde („hat darüber zu wachen“) ohne Tatbestand und Rechtsfolge.
* @nicht-modelliert p42/abs4: Ermessensalternative (Verhandlung in Abwesenheit oder Verlegung auf Kosten des Antragstellers) ohne Voraussetzungen, die zu rechnen wären; die Kostentragung hängt vom Ermessen ab.
* @nicht-modelliert p43/abs1: Prüfpflicht des Verhandlungsleiters (Identität, Stellung, Vertretungsbefugnis) ohne eigene Rechtsfolge.
* @nicht-modelliert p43/abs2/satz1: Befugnis zur Eröffnung und Darlegung des Gegenstands, organisatorisch.
* @nicht-modelliert p43/abs2/satz2: Befugnis zur Gliederung der Verhandlung, im Ermessen.
* @nicht-modelliert p43/abs2/satz3: Befugnis zur Bestimmung der Reihenfolge, im Ermessen.
* @nicht-modelliert p42/abs1a/satz2: Eignung sonstiger Formen der Kundmachung (sie müssen sicherstellen, dass ein Beteiligter von der Verhandlung voraussichtlich Kenntnis erlangt); die Eignung ist selbst die Wertung `Kundmachung.geeigneteForm`.
* @nicht-modelliert p43/abs2/satz5: Befugnis zur Unterbrechung und Vertagung, im Ermessen.
* @nicht-modelliert p43/abs3/satz1: Leitlinie („zügig“, „unter steter Bedachtnahme“); das Recht auf Gehör steht als Gelegenheiten in `Gehoer`, die Zügigkeit ist nicht messbar.
* @nicht-modelliert p43/abs5: Bemühenspflicht („hinzuwirken“) ohne messbaren Erfolg.
* @nicht-modelliert p43a/abs1: Verweis auf §§ 14 und 15 (Niederschrift), die nicht zu diesem Paket gehören.
* @nicht-modelliert p43a/abs2/satz2: Vermerkpflicht ohne Rechenregel, die Folgerung aus dem Anschluss nach Satz 1.
* @nicht-modelliert p44/abs3/satz6: Befugnis, Personen von außerhalb des Amtsbereiches zu laden, im Ermessen.
* Der Inhalt der Verständigung im Einzelnen (die für Ladungen vorgeschriebenen Angaben), die Reihenfolge der Beweisaufnahme und das Verhältnis zu den §§ 14, 15.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 41, 42, 43, 43a, 44 AVG (Verhandlungsort, Anberaumung, Präklusion, nachträgliche Einwendung, Gehör, Verhandlungsschrift, Videoverhandlung), OGH RS0034840, RS0049782 | `einwendung_rechtzeitig_grenze`, `unverstaendigt_bekannter_beteiligter_bleibt_partei`, `projektaenderung_hebt_praeklusion_auf`, `nachtrag_zwei_wochen`, `widerspruch_grenze`

namespace AustrianLawLean.AVG.MuendlicheVerhandlung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen kalender2026 tagNr)

/-! ### § 40: Ort und Teilnehmer -/

/-- § 40 Abs 1 Satz 1: Die Verhandlung wird, wenn sie mit einem Augenschein verbunden ist, womöglich an Ort und Stelle abgehalten.
    `ja`: Ort und Stelle ist vorgesehen; `nein`: nicht vorgesehen (ohne Augenschein, oder nicht möglich: dann Sitz der Behörde
    oder der zweckmäßigste Ort); `offen`: Ob es möglich ist, steht nicht fest.
    @key p40/abs1/satz1 -/
def ortUndStelle (mitAugenschein : Bool) (moeglich : Wertung) : Wertung :=
  und (ofBool mitAugenschein) moeglich

/-- § 40 Abs 1 Satz 2: Ohne Augenschein ist darauf zu achten, dass der Ort für körperbehinderte Beteiligte gefahrlos und
    tunlichst ohne fremde Hilfe zugänglich ist.
    @key p40/abs1/satz2 -/
def barrierefreiheitGefordert (mitAugenschein : Bool) : Bool := !mitAugenschein

/-- Die Teilnehmer der Verhandlung nach Satz 1. -/
inductive Teilnehmer where
  /-- Ein bekannter Beteiligter. -/
  | bekannterBeteiligter
  /-- Ein Zeuge. -/
  | zeuge
  /-- Ein Sachverständiger. -/
  | sachverstaendiger
  deriving DecidableEq, Repr

/-- § 40 Abs 1 Satz 1: Alle bekannten Beteiligten sind zuzuziehen, Zeugen und Sachverständige, soweit erforderlich.
    @key p40/abs1/satz1 -/
def Teilnehmer.zuzuziehen : Teilnehmer → (erforderlich : Wertung) → Wertung
  | .bekannterBeteiligter, _ => ja
  | _, erforderlich => erforderlich

theorem ort_an_ort_und_stelle :
    ortUndStelle true .ja = ja ∧ ortUndStelle true .nein = nein ∧ ortUndStelle false .ja = nein ∧
    ortUndStelle true .offen = offen := by decide

theorem barrierefrei_nur_ohne_augenschein :
    barrierefreiheitGefordert false = true ∧ barrierefreiheitGefordert true = false := by decide

/-- Bekannte Beteiligte immer, Zeugen und Sachverständige nur wenn erforderlich. -/
theorem teilnehmer_zuziehen :
    Teilnehmer.bekannterBeteiligter.zuzuziehen .nein = ja ∧ Teilnehmer.zeuge.zuzuziehen .nein = nein ∧
    Teilnehmer.sachverstaendiger.zuzuziehen .ja = ja ∧ Teilnehmer.zeuge.zuzuziehen .offen = offen := by decide

/-! ### § 41: Anberaumung -/

/-- § 41 Abs 1: Die Anberaumung verlangt die persönliche Verständigung der bekannten Beteiligten; kommen noch andere Personen
    als Beteiligte in Betracht, überdies die Kundmachung (Amtstafel, Zeitung oder elektronisches Amtsblatt).
    @key p41/abs1/satz1, p41/abs1/satz2 -/
def anberaumungGenuegt (persoenlichVerstaendigt : Bool) (andereInBetracht : Wertung) (kundgemacht : Bool) : Wertung :=
  und (ofBool persoenlichVerstaendigt) (oder (nicht andereInBetracht) (ofBool kundgemacht))

/-- § 41 Abs 2 Satz 1: Die Verhandlung ist so anzuberaumen, dass die Teilnehmer rechtzeitig und vorbereitet erscheinen können.
    @key p41/abs2/satz1 -/
def rechtzeitigAnberaumt (teilnehmerKoennenRechtzeitigErscheinen teilnehmerKoennenVorbereitetSein : Wertung) : Wertung :=
  und teilnehmerKoennenRechtzeitigErscheinen teilnehmerKoennenVorbereitetSein

/-- § 41 Abs 2 Satz 2 und 4: Die Verständigung enthält die für Ladungen vorgeschriebenen Angaben und den Hinweis auf die
    Folgen nach § 42; sind Pläne oder Behelfe aufzulegen, auch Zeit und Ort der Einsicht.
    @key p41/abs2/satz2, p41/abs2/satz4 -/
def anberaumungInhaltVollstaendig (ladungsangaben hinweisAufFolgen42 plaeneAufzulegen angabeEinsicht : Bool) : Bool :=
  ladungsangaben && hinweisAufFolgen42 && (!plaeneAufzulegen || angabeEinsicht)

/-- § 41 Abs 2 Satz 3: Die Aufforderung an die Parteien, alle bekannten Tatsachen und Beweismittel geltend zu machen, setzt eine
    angemessene, vier Wochen möglichst nicht übersteigende Frist. Bis zu vier Wochen hängt es an der Angemessenheit; darüber
    ist es nach dem Text („möglichst“) nicht ausgeschlossen, aber offen.
    @key p41/abs2/satz3 -/
def aufforderungsfristZulaessig (wochen : Nat) (angemessen : Wertung) : Wertung :=
  if wochen ≤ 4 then angemessen else und angemessen .offen

theorem anberaumung_persoenlich_und_kundmachung :
    anberaumungGenuegt true .nein false = ja ∧ anberaumungGenuegt false .nein true = nein ∧
    anberaumungGenuegt true .ja false = nein ∧ anberaumungGenuegt true .ja true = ja ∧
    anberaumungGenuegt true .offen false = offen := by decide

theorem rechtzeitig_beide_noetig :
    rechtzeitigAnberaumt .ja .ja = ja ∧ rechtzeitigAnberaumt .ja .nein = nein ∧ rechtzeitigAnberaumt .nein .offen = nein := by
  decide

theorem inhalt_vollstaendig_grenzen :
    anberaumungInhaltVollstaendig true true false false = true ∧
    anberaumungInhaltVollstaendig true true true false = false ∧
    anberaumungInhaltVollstaendig true true true true = true ∧
    anberaumungInhaltVollstaendig true false false false = false ∧
    anberaumungInhaltVollstaendig false true false false = false := by decide

/-- Vier Wochen sind noch nach dem Text möglich, fünf nur „offen“; ist die Frist feststehend unangemessen, ist sie es immer. -/
theorem aufforderungsfrist_grenze :
    aufforderungsfristZulaessig 4 .ja = ja ∧ aufforderungsfristZulaessig 5 .ja = offen ∧
    aufforderungsfristZulaessig 5 .nein = nein ∧ aufforderungsfristZulaessig 4 .nein = nein := by decide

/-! ### § 42: Präklusion -/

/-- Wie die Verhandlung kundgemacht wurde (Abs 1 und 1a). -/
structure Kundmachung where
  /-- Kundmachung nach § 41 Abs 1 Satz 2 (Amtstafel, Zeitung oder elektronisches Amtsblatt) ist erfolgt. -/
  nachArt41 : Bool
  /-- Die Verwaltungsvorschriften sehen eine besondere Form vor. -/
  besondereFormVorgeschrieben : Bool
  /-- Die vorgeschriebene besondere Form wurde eingehalten. -/
  besondereFormEingehalten : Bool
  /-- Die Form ist „geeignet“ (Satz 2 und Abs 1a), wenn die Verwaltungsvorschriften nichts bestimmen. -/
  geeigneteForm : Wertung := .offen

/-- § 42 Abs 1: Die Kundmachung hat Folgen, wenn sie nach § 41 Abs 1 Satz 2 und in der vorgesehenen besonderen Form erfolgt ist,
    sonst in geeigneter Form.
    @key p42/abs1/satz1, p42/abs1/satz2 -/
def Kundmachung.wirksam (k : Kundmachung) : Wertung :=
  if k.nachArt41 then
    (if k.besondereFormVorgeschrieben then ofBool k.besondereFormEingehalten else k.geeigneteForm)
  else nein

/-- § 42 Abs 1a Satz 1: Die Kundmachung im Internet gilt als geeignet, wenn eine dauerhafte Kundmachung an der Amtstafel
    Hinweis auf Internet und Adresse gibt. Fehlt der Hinweis, kann die Form nach Satz 2 dennoch geeignet sein: offen.
    @key p42/abs1a/satz1 -/
def internetGeeignet (dauerhafterHinweisAmtstafel : Bool) : Wertung :=
  if dauerhafterHinweisAmtstafel then ja else offen

/-- Eine Einwendung: wann sie erhoben wurde. -/
inductive Einwendung where
  /-- Keine Einwendung erhoben. -/
  | keine
  /-- Vor der Verhandlung am angegebenen Tag, während oder außerhalb der Amtsstunden. -/
  | vorVerhandlung (tag : Tag) (waehrendAmtsstunden : Bool)
  /-- Während der Verhandlung. -/
  | inVerhandlung
  deriving DecidableEq, Repr

/-- Abs 1: Rechtzeitig ist die Einwendung spätestens am Tag vor Beginn der Verhandlung während der Amtsstunden oder in der
    Verhandlung.
    @key p42/abs1/satz1 -/
def Einwendung.rechtzeitig (e : Einwendung) (beginn : Tag) : Bool :=
  match e with
  | .keine => false
  | .vorVerhandlung t amt => decide (t + 1 ≤ beginn) && amt
  | .inVerhandlung => true

/-- Ein Beteiligter im Blick auf die Präklusion. -/
structure Beteiligter where
  /-- Die Behörde kannte ihn als Beteiligten (persönliche Verständigung nach § 41 Abs 1 Satz 1). -/
  bekannt : Bool
  /-- Er hat die Verständigung rechtzeitig erhalten. -/
  verstaendigtRechtzeitig : Bool
  /-- Seine Einwendung. -/
  einwendung : Einwendung
  /-- Das Projekt wurde nach der Kundmachung erheblich geändert (RS0049782). -/
  projektErheblichGeaendert : Bool
  /-- Die nachträgliche Einwendung nach § 42 Abs 3 ist zulässig (siehe `nachtragZulaessig`); die Einwendung gilt dann als
      rechtzeitig erhoben. Der Aufrufer nennt das Ergebnis dieser Prüfung, ohne Nachtrag `nein`. -/
  nachtrag : Wertung

/-- § 42 Abs 1 bis 3: Bleibt die Parteistellung bestehen? Wer rechtzeitig Einwendungen erhebt, bei erheblicher Projektänderung
    (RS0049782) oder auf Grund einer zulässigen nachträglichen Einwendung (Abs 3: die Einwendung „gelten als rechtzeitig erhoben“)
    behält sie. Sonst verliert sie, wer rechtzeitig verständigt wurde (Abs 1, Abs 2); ein bekannter, nicht verständigter
    Beteiligter verliert sie nicht (Abs 2, RS0034840); ein unbekannter verliert sie nur bei wirksamer Kundmachung (Abs 1). Ist der
    Nachtrag offen, ist ein sonst feststehender Verlust offen.
    @key p42/abs1/satz1, p42/abs2, p42/abs3/satz2 -/
def parteistellungBleibt (k : Kundmachung) (b : Beteiligter) (beginn : Tag) : Wertung :=
  if b.einwendung.rechtzeitig beginn || b.projektErheblichGeaendert then ja
  else
    oder b.nachtrag
      (if b.verstaendigtRechtzeitig then nein
       else if b.bekannt then ja
       else nicht k.wirksam)

/-- § 42 Abs 3: Eine nachträgliche Einwendung ist zulässig, wenn die Partei glaubhaft macht, dass sie durch ein unvorhergesehenes
    oder unabwendbares Ereignis ohne ihr Verschulden oder nur mit einem minderen Grad des Versehens (Satz 1) verhindert war, und
    sie binnen zwei Wochen nach Wegfall des Hindernisses (Satz 2, mit § 33 Abs 2 nach `AVG.Fristen`), längstens bis zur
    rechtskräftigen Entscheidung (einschließlich dieses Tages) erhoben wird. Drei Wertungen bilden das Hindernis: das Ereignis,
    der Grad des Verschuldens und die Glaubhaftmachung. Das Ergebnis geht als `Beteiligter.nachtrag` in `parteistellungBleibt` ein.
    @key p42/abs3/satz1, p42/abs3/satz2 -/
def nachtragZulaessig (k : Kalender) (ereignisUnvorhergesehenOderUnabwendbar keinOderMinderesVerschulden glaubhaftGemacht : Wertung)
    (wegfall einwendungTag : Tag) (rechtskraft : Option Tag) : Wertung :=
  und ereignisUnvorhergesehenOderUnabwendbar (und keinOderMinderesVerschulden (und glaubhaftGemacht
    (ofBool (decide (einwendungTag ≤ fristEndeWochen k wegfall 2) &&
      (match rechtskraft with | none => true | some r => decide (einwendungTag ≤ r))))))

/-- Einwendung am Tag vor Beginn der Verhandlung in den Amtsstunden ist rechtzeitig, am Verhandlungstag selbst nicht (ausgenommen
    in der Verhandlung), und außerhalb der Amtsstunden nicht. -/
theorem einwendung_rechtzeitig_grenze :
    (Einwendung.vorVerhandlung 99 true).rechtzeitig 100 = true ∧ (Einwendung.vorVerhandlung 100 true).rechtzeitig 100 = false ∧
    (Einwendung.vorVerhandlung 99 false).rechtzeitig 100 = false ∧ Einwendung.inVerhandlung.rechtzeitig 100 = true ∧
    Einwendung.keine.rechtzeitig 100 = false := by decide

/-- Beispiel: eine wirksam kundgemachte Verhandlung. -/
def musterKundmachung : Kundmachung where
  nachArt41 := true
  besondereFormVorgeschrieben := false
  besondereFormEingehalten := false
  geeigneteForm := .ja

/-- Beispiel: ein bekannter, verständigter Beteiligter ohne Einwendung. -/
def musterBeteiligter : Beteiligter where
  bekannt := true
  verstaendigtRechtzeitig := true
  einwendung := .keine
  projektErheblichGeaendert := false
  nachtrag := .nein

/-- Verständigt und ohne rechtzeitige Einwendung verliert er die Parteistellung; mit Einwendung behält er sie. -/
theorem praeklusion_verstaendigter :
    parteistellungBleibt musterKundmachung musterBeteiligter 100 = nein ∧
    parteistellungBleibt musterKundmachung { musterBeteiligter with einwendung := .inVerhandlung } 100 = ja ∧
    parteistellungBleibt musterKundmachung { musterBeteiligter with einwendung := .vorVerhandlung 100 true } 100 = nein := by
  decide

/-- RS0034840 und Abs 2: Ein bekannter, nicht verständigter Beteiligter bleibt Partei, auch bei wirksamer Kundmachung. -/
theorem unverstaendigt_bekannter_beteiligter_bleibt_partei (k : Kundmachung) :
    parteistellungBleibt k { musterBeteiligter with verstaendigtRechtzeitig := false } 100 = ja := by
  simp [parteistellungBleibt, musterBeteiligter, Einwendung.rechtzeitig, oder]

/-- Abs 1: Ein unbekannter, nicht verständigter Beteiligter verliert die Parteistellung nur bei wirksamer Kundmachung; ist die
    Wirksamkeit offen, ist es auch das Ergebnis. -/
theorem praeklusion_unbekannter :
    let u : Beteiligter := { musterBeteiligter with bekannt := false, verstaendigtRechtzeitig := false }
    parteistellungBleibt musterKundmachung u 100 = nein ∧
    parteistellungBleibt { musterKundmachung with nachArt41 := false } u 100 = ja ∧
    parteistellungBleibt { musterKundmachung with geeigneteForm := .offen } u 100 = offen ∧
    parteistellungBleibt { musterKundmachung with geeigneteForm := .nein } u 100 = ja := by
  decide

/-- RS0049782: Eine erhebliche Projektänderung hebt die Präklusion auf. -/
theorem projektaenderung_hebt_praeklusion_auf :
    parteistellungBleibt musterKundmachung { musterBeteiligter with projektErheblichGeaendert := true } 100 = ja := by decide

/-- Die vorgeschriebene besondere Form ist maßgebend: Wurde sie nicht eingehalten, ist die Kundmachung nicht wirksam, auch wenn
    sie sonst geeignet wäre. -/
theorem besondere_form_massgebend :
    { musterKundmachung with besondereFormVorgeschrieben := true, besondereFormEingehalten := false }.wirksam = nein ∧
    { musterKundmachung with besondereFormVorgeschrieben := true, besondereFormEingehalten := true, geeigneteForm := .nein }.wirksam = ja := by decide

theorem internet_geeignet_hinweis : internetGeeignet true = ja ∧ internetGeeignet false = offen := by decide

/-- Zwei Wochen nach Wegfall des Hindernisses (Montag, 7. Dezember 2026) endet am Montag, 21. Dezember 2026; am letzten Tag ist die
    Einwendung zulässig, einen Tag später nicht; nach der Rechtskraft nicht mehr; ohne glaubhaftes Hindernis nicht. -/
theorem nachtrag_zwei_wochen :
    nachtragZulaessig kalender2026 .ja .ja .ja (tagNr 2026 12 7) (tagNr 2026 12 21) none = ja ∧
    nachtragZulaessig kalender2026 .ja .ja .ja (tagNr 2026 12 7) (tagNr 2026 12 22) none = nein ∧
    nachtragZulaessig kalender2026 .ja .ja .ja (tagNr 2026 12 7) (tagNr 2026 12 15) (some (tagNr 2026 12 15)) = ja ∧
    nachtragZulaessig kalender2026 .ja .ja .ja (tagNr 2026 12 7) (tagNr 2026 12 16) (some (tagNr 2026 12 15)) = nein := by
  decide +kernel

/-- Jede der drei Wertungen des Hindernisses ist nötig: ein feststehendes Nein schlägt ein offenes Merkmal, ein offenes macht das
    Ergebnis offen. -/
theorem nachtrag_drei_merkmale :
    nachtragZulaessig kalender2026 .nein .ja .ja (tagNr 2026 12 7) (tagNr 2026 12 8) none = nein ∧
    nachtragZulaessig kalender2026 .ja .nein .ja (tagNr 2026 12 7) (tagNr 2026 12 8) none = nein ∧
    nachtragZulaessig kalender2026 .ja .ja .nein (tagNr 2026 12 7) (tagNr 2026 12 8) none = nein ∧
    nachtragZulaessig kalender2026 .offen .ja .ja (tagNr 2026 12 7) (tagNr 2026 12 8) none = offen ∧
    nachtragZulaessig kalender2026 .ja .offen .ja (tagNr 2026 12 7) (tagNr 2026 12 8) none = offen ∧
    nachtragZulaessig kalender2026 .ja .ja .offen (tagNr 2026 12 7) (tagNr 2026 12 8) none = offen ∧
    nachtragZulaessig kalender2026 .offen .ja .ja (tagNr 2026 12 7) (tagNr 2026 12 22) none = nein := by
  decide +kernel

/-- § 42 Abs 3: Eine zulässige nachträgliche Einwendung erhält die Parteistellung auch eines verständigten Beteiligten, der die
    Frist versäumt hat; ein offener Nachtrag macht den Verlust offen; ein unzulässiger ändert nichts. -/
theorem nachtrag_erhaelt_parteistellung :
    parteistellungBleibt musterKundmachung { musterBeteiligter with nachtrag := .ja } 100 = ja ∧
    parteistellungBleibt musterKundmachung { musterBeteiligter with nachtrag := .offen } 100 = offen ∧
    parteistellungBleibt musterKundmachung { musterBeteiligter with nachtrag := .nein } 100 = nein ∧
    parteistellungBleibt musterKundmachung { musterBeteiligter with nachtrag := nachtragZulaessig kalender2026 .ja .ja .ja 20 30 none } 100 = ja := by
  decide +kernel

/-! ### § 43: Leitung der Verhandlung -/

/-- § 43 Abs 2 Satz 4: Der Verhandlungsleiter entscheidet über die Beweisanträge und hat offenbar unerhebliche Anträge zurückzuweisen.
    Die Pflicht ist erfüllt (`ja`), wenn er entschieden hat und jeder offenbar unerhebliche Antrag zurückgewiesen wurde; ob ein Antrag
    „offenbar unerheblich“ ist, ist die Wertung des Aufrufers.
    @key p43/abs2/satz4 -/
def beweisantragPflichtErfuellt (entschieden : Bool) (offenbarUnerheblich zurueckgewiesen : Wertung) : Wertung :=
  und (ofBool entschieden) (oder (nicht offenbarUnerheblich) zurueckgewiesen)

/-- Die Pflicht verlangt die Entscheidung und die Zurückweisung offenbar unerheblicher Anträge; ein erheblicher Antrag braucht keine
    Zurückweisung. -/
theorem beweisantrag_pflicht :
    beweisantragPflichtErfuellt true .ja .ja = ja ∧ beweisantragPflichtErfuellt true .ja .nein = nein ∧
    beweisantragPflichtErfuellt true .nein .nein = ja ∧ beweisantragPflichtErfuellt false .nein .nein = nein ∧
    beweisantragPflichtErfuellt true .offen .nein = offen ∧ beweisantragPflichtErfuellt true .offen .ja = ja := by decide

/-- § 43 Abs 3 Satz 2: Wer an der Sache nicht beteiligt ist, darf in der Verhandlung nicht das Wort ergreifen. `ja`: gesperrt;
    ist die Beteiligung an der Sache offen, ist die Sperre offen.
    @key p43/abs3/satz2 -/
def wortGesperrt (anDerSacheBeteiligt : Wertung) : Wertung := nicht anDerSacheBeteiligt

/-- Die Gelegenheiten, die jeder Partei zu geben sind (§ 43 Abs 4). -/
structure Gehoer where
  /-- Alle zur Sache gehörenden Gesichtspunkte vorzubringen und unter Beweis zu stellen. -/
  vorbringenUndBeweisen : Bool
  /-- Fragen an die anwesenden Zeugen und Sachverständigen zu stellen. -/
  fragenStellen : Bool
  /-- Sich über Vorbringen anderer, offenkundige Tatsachen, Anträge und amtliche Erhebungen zu äußern. -/
  aeussern : Bool

/-- § 43 Abs 4: Gehör ist gewahrt, wenn alle drei Gelegenheiten geboten wurden.
    @key p43/abs4 -/
def Gehoer.gewahrt (g : Gehoer) : Bool := g.vorbringenUndBeweisen && g.fragenStellen && g.aeussern

theorem nichtbeteiligte_gesperrt :
    wortGesperrt .nein = ja ∧ wortGesperrt .ja = nein ∧ wortGesperrt .offen = offen := by decide

theorem gehoer_braucht_alle_drei :
    (Gehoer.mk true true true).gewahrt = true ∧ (Gehoer.mk false true true).gewahrt = false ∧
    (Gehoer.mk true false true).gewahrt = false ∧ (Gehoer.mk true true false).gewahrt = false := by decide

/-! ### § 43a: Verhandlungsschrift -/

/-- Schriftstücke, die der Verhandlungsschrift anzuschließen sind (§ 43a Abs 2 Satz 1). -/
inductive Schriftstueck where
  /-- Schriftliche Äußerung oder Mitteilung eines Beteiligten. -/
  | aeusserungBeteiligter
  /-- Niederschrift über einen Beweis außerhalb der Verhandlung; `bisSchluss`: bis zum Schluss der Verhandlung aufgenommen. -/
  | niederschriftAusserhalb (bisSchluss : Bool)
  /-- Bericht. -/
  | bericht
  /-- Schriftliches Sachverständigengutachten. -/
  | gutachten
  /-- Etwas anderes: von Satz 1 nicht erfasst. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 43a Abs 2 Satz 1: Anzuschließen sind die genannten Schriftstücke; für anderes sagt die Vorschrift nichts: offen.
    @key p43a/abs2/satz1 -/
def Schriftstueck.anzuschliessen : Schriftstueck → Wertung
  | .niederschriftAusserhalb b => if b then ja else offen
  | .sonstiges => offen
  | _ => ja

/-- § 43a Abs 2 Satz 3: Teilnehmer an der Verhandlung dürfen ihre Erklärungen nicht schriftlich abgeben; für andere Personen
    sagt der Satz nichts: offen.
    @key p43a/abs2/satz3 -/
def schriftlicheErklaerungZulaessig (nimmtAnVerhandlungTeil : Bool) : Wertung :=
  if nimmtAnVerhandlungTeil then nein else offen

/-- § 43a Abs 3: Der Verhandlungsleiter hat die Verhandlung für geschlossen zu erklären, sobald alle zulässigen Vorbringen
    aufgenommen und die Beweisaufnahme beendet ist.
    @key p43a/abs3 -/
def schlussGeboten (vorbringenAufgenommen beweisaufnahmeBeendet : Bool) : Bool := vorbringenAufgenommen && beweisaufnahmeBeendet

theorem anschluss_schriftstuecke :
    Schriftstueck.aeusserungBeteiligter.anzuschliessen = ja ∧ Schriftstueck.bericht.anzuschliessen = ja ∧
    Schriftstueck.gutachten.anzuschliessen = ja ∧ (Schriftstueck.niederschriftAusserhalb true).anzuschliessen = ja ∧
    (Schriftstueck.niederschriftAusserhalb false).anzuschliessen = offen ∧ Schriftstueck.sonstiges.anzuschliessen = offen := by
  decide

theorem teilnehmer_nicht_schriftlich :
    schriftlicheErklaerungZulaessig true = nein ∧ schriftlicheErklaerungZulaessig false = offen := by decide

theorem schluss_der_verhandlung :
    schlussGeboten true true = true ∧ schlussGeboten true false = false ∧ schlussGeboten false true = false := by decide

/-! ### § 44: Verhandlung mit Wort- und Bildübertragung -/

/-- § 44 Abs 1: Die Behörde darf die Verhandlung mit Wort- und Bildübertragung führen, es sei denn, das persönliche Erscheinen ist
    zweckmäßiger oder aus besonderen Gründen erforderlich.
    @key p44/abs1 -/
def videoZulaessig (persoenlichZweckmaessigOderErforderlich : Wertung) : Wertung := nicht persoenlichZweckmaessigOderErforderlich

/-- § 44 Abs 2: Bei Teilnahme per Video schließt das ausdrückliche Verlangen der eigenen Teilnahme die Vertretung nach § 10 aus.
    @key p44/abs2 -/
def vertretungAusgeschlossen (videoTeilnahme teilnahmeSelbstVerlangt : Bool) : Bool := videoTeilnahme && teilnahmeSelbstVerlangt

/-- § 44 Abs 3 Satz 2: Ist dem Beteiligten die Teilnahme nur per Video möglich, kann er binnen der gesetzten Frist widersprechen und
    dann auch persönlich erscheinen. Ohne rechtzeitigen Widerspruch sagt der Satz nichts über das persönliche Erscheinen: offen.
    @key p44/abs3/satz2 -/
def persoenlichErscheinenMoeglich (nurVideoVorgesehen : Bool) (widerspruchTag fristEnde : Tag) : Wertung :=
  if nurVideoVorgesehen then (if widerspruchTag ≤ fristEnde then ja else offen) else ja

/-- § 44 Abs 3 Satz 1, 3 und 4 (Verständigung, Kundmachung): Die Verständigung nennt, ob persönlich oder per Video teilzunehmen ist,
    die Angaben zur Technik, ob der Beteiligte selbst teilzunehmen hat oder ein Vertreter genügt, und die Folgen des Ausbleibens;
    die Kundmachung sieht jedenfalls das persönliche Erscheinen vor.
    @key p44/abs3/satz1, p44/abs3/satz3, p44/abs3/satz4 -/
def verstaendigungInhaltOk (kundmachung formAngegeben technikAngaben selbstOderVertreterAngegeben folgenAngegeben persoenlichVorgesehen : Bool) :
    Bool :=
  formAngegeben && technikAngaben && selbstOderVertreterAngegeben && folgenAngegeben && (!kundmachung || persoenlichVorgesehen)

/-- § 44 Abs 3 Satz 5: Die Ladung enthält diese Angaben und die Form der Teilnahme der beizuziehenden Person.
    @key p44/abs3/satz5 -/
def ladungInhaltOk (technikAngaben selbstOderVertreterAngegeben folgenAngegeben formDerTeilnahme : Bool) : Bool :=
  technikAngaben && selbstOderVertreterAngegeben && folgenAngegeben && formDerTeilnahme

/-- Die Form der Teilnahme. -/
inductive Teilnahme where
  /-- Persönlich erschienen. -/
  | persoenlich
  /-- Per Wort- und Bildübertragung. -/
  | video
  deriving DecidableEq, Repr

/-- § 44 Abs 4: Niederschriften über Videoverhandlungen bedürfen nur der Unterschrift des Verhandlungsleiters und der persönlich
    erschienenen Personen. Bei nicht per Video geführten Verhandlungen gilt Abs 4 nicht: offen.
    @key p44/abs4 -/
def unterschriftNoetig (videoVerhandlung istVerhandlungsleiter : Bool) (t : Teilnahme) : Wertung :=
  if videoVerhandlung then ofBool (istVerhandlungsleiter || decide (t = .persoenlich)) else offen

theorem video_zulaessig_ausnahme :
    videoZulaessig .nein = ja ∧ videoZulaessig .ja = nein ∧ videoZulaessig .offen = offen := by decide

theorem vertretung_bei_video :
    vertretungAusgeschlossen true true = true ∧ vertretungAusgeschlossen true false = false ∧
    vertretungAusgeschlossen false true = false := by decide

/-- Widerspruch am Fristende noch rechtzeitig, am Folgetag nicht; ohne reine Videoteilnahme ist das Erscheinen unbeschränkt. -/
theorem widerspruch_grenze :
    persoenlichErscheinenMoeglich true 10 10 = ja ∧ persoenlichErscheinenMoeglich true 11 10 = offen ∧
    persoenlichErscheinenMoeglich false 11 10 = ja := by decide

theorem inhalt_verstaendigung :
    verstaendigungInhaltOk true true true true true true = true ∧ verstaendigungInhaltOk true true true true true false = false ∧
    verstaendigungInhaltOk false true true true true false = true ∧ verstaendigungInhaltOk false false true true true true = false ∧
    verstaendigungInhaltOk false true false true true true = false ∧ verstaendigungInhaltOk false true true false true true = false ∧
    verstaendigungInhaltOk false true true true false true = false := by decide

theorem inhalt_ladung :
    ladungInhaltOk true true true true = true ∧ ladungInhaltOk false true true true = false ∧
    ladungInhaltOk true false true true = false ∧ ladungInhaltOk true true false true = false ∧
    ladungInhaltOk true true true false = false := by decide

theorem unterschrift_bei_video :
    unterschriftNoetig true false .persoenlich = ja ∧ unterschriftNoetig true false .video = nein ∧
    unterschriftNoetig true true .video = ja ∧ unterschriftNoetig false false .video = offen := by decide

end AustrianLawLean.AVG.MuendlicheVerhandlung
