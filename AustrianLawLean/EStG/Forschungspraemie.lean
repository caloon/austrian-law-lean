import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Forschungsprämie (§ 108c EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 108c (`NOR40246172`).

Unternehmen können für eigenbetriebliche Forschung und für Auftragsforschung je 14 % der prämienbegünstigten Aufwendungen als Prämie geltend machen. Für die Auftragsforschung gilt ein Höchstbetrag von 1 000 000 Euro Aufwendungen je Wirtschaftsjahr (bei kürzeren Wirtschaftsjahren aliquot),
die Prämie für eigenbetriebliche Forschung setzt ein Gutachten der FFG voraus. Der Antrag ist innerhalb von vier Jahren zu stellen.

Zitate:
* **§ 108c EStG 1988:**
  * § 108c Abs 1 Satz 1: „Steuerpflichtige, soweit sie nicht Mitunternehmer sind, und Gesellschaften, bei denen die Gesellschafter als Mitunternehmer anzusehen sind, können eine Forschungsprämie für eigenbetriebliche Forschung und eine Forschungsprämie für Auftragsforschung in Höhe von jeweils 14% der prämienbegünstigten Forschungsaufwendungen (-ausgaben) geltend machen.“
  * § 108c Abs 1 Satz 2: „Die Prämien stellen keine Betriebseinnahmen dar; § 6 Z 10 und § 20 Abs. 2 sind auf sie nicht anwendbar.“
  * § 108c Abs 2 Satz 1: „Prämienbegünstigt sind:“
  * § 108c Abs 2 Z 1 Satz 1: „Eigenbetriebliche Forschung und experimentelle Entwicklung, die systematisch und unter Einsatz wissenschaftlicher Methoden durchgeführt wird.“
  * § 108c Abs 2 Z 1 Satz 2: „Zielsetzung muss sein, den Stand des Wissens zu vermehren sowie neue Anwendungen dieses Wissens zu erarbeiten.“
  * § 108c Abs 2 Z 1 Satz 3: „Die Forschung muss in einem inländischen Betrieb oder einer inländischen Betriebsstätte erfolgen.“
  * § 108c Abs 2 Z 1 Satz 4: „Der Bundesminister für Finanzen wird ermächtigt, die Kriterien zur Festlegung der prämienbegünstigten Forschungsaufwendungen (-ausgaben) sowie die Berücksichtigung eines fiktiven Unternehmerlohnes für eine nachweislich in Forschung und experimenteller Entwicklung ausgeübte Tätigkeit mittels Verordnung festzulegen.“
  * § 108c Abs 2 Z 2 Satz 1: „Auftragsforschung für in Auftrag gegebene Forschung und experimentelle Entwicklung im Sinne der Z 1 nach Maßgabe folgender Bestimmungen:“
  * § 108c Abs 2 Z 2 Strich 1: „Die Forschung muss von einem inländischen Betrieb oder einer inländischen Betriebsstätte in Auftrag gegeben werden.“
  * § 108c Abs 2 Z 2 Strich 2: „Es dürfen nur Einrichtungen oder Unternehmen beauftragt werden, die mit Forschungsaufgaben und experimentellen Entwicklungsaufgaben befasst sind und deren Sitz in einem Staat der Europäischen Union oder des Europäischen Wirtschaftsraumes gelegen ist.“
  * § 108c Abs 2 Z 2 Strich 3: „Der Auftragnehmer darf nicht unter beherrschendem Einfluss des Auftraggebers stehen oder Mitglied einer Unternehmensgruppe (§ 9 des Körperschaftsteuergesetzes 1988) sein, der auch der Auftraggeber angehört.“
  * § 108c Abs 2 Z 2 Strich 4 Satz 1: „Die Forschungsprämie kann nur für Aufwendungen (Ausgaben) in Höhe von höchstens 1 000 000 Euro pro Wirtschaftsjahr geltend gemacht werden.“
  * § 108c Abs 2 Z 2 Strich 4 Satz 2: „Umfasst das Wirtschaftsjahr einen Zeitraum von weniger als zwölf Monaten, ist der Höchstbetrag von 1 000 000 Euro entsprechend der Anzahl der Monate des Wirtschaftsjahres zu aliquotieren.“
  * § 108c Abs 2 Z 2 Strich 4 Satz 3: „Angefangene Kalendermonate gelten dabei als volle Kalendermonate.“
  * § 108c Abs 2 Z 2 Strich 5 Satz 1: „Voraussetzung für die Inanspruchnahme der Forschungsprämie ist, dass der Auftraggeber bis zum Ablauf seines Wirtschaftsjahres dem Auftragnehmer nachweislich mitteilt, bis zu welchem Ausmaß an Aufwendungen (Ausgaben) er die Forschungsprämie für Auftragsforschung in Anspruch nimmt.“
  * § 108c Abs 2 Z 2 Strich 5 Satz 2: „Der Auftragnehmer kann für die in Auftrag genommene Forschung und experimentelle Entwicklung hinsichtlich der von der Mitteilung umfassten Aufwendungen (Ausgaben) keine Forschungsprämie für eigenbetriebliche Forschung in Anspruch nehmen.“
  * § 108c Abs 2 Z 2 Strich 6: „Die Forschungsprämie für Auftragsforschung kann von jenen Aufwendungen (Ausgaben) nicht geltend gemacht werden, die Grundlage einer Forschungsprämie für eigenbetriebliche Forschung ist.“
  * § 108c Abs 3 Satz 1: „Die Prämien können jeweils für ein Kalenderjahr beantragt werden.“
  * § 108c Abs 3 Satz 2: „Die Bemessungsgrundlage für die Prämie für das Kalenderjahr ist aus den Forschungsaufwendungen(-ausgaben) aus dem/den Wirtschaftsjahr(en) zu ermitteln, das/die in dem Kalenderjahr endet/enden.“
  * § 108c Abs 3 Satz 3: „Die Antragsfrist beginnt mit dem Ablauf des (letzten) Wirtschaftsjahres und endet vier Jahre nach dem Beginn.“
  * § 108c Abs 3 Satz 4: „Die Antragstellung hat elektronisch im Wege von FinanzOnline zu erfolgen.“
  * § 108c Abs 4 Satz 1: „Die Prämien sind auf dem Abgabenkonto gut zu schreiben, es sei denn, es wird ein Bescheid gemäß § 201 BAO oder gemäß Abs. 4a erlassen.“
  * § 108c Abs 4 Satz 2: „Die Gutschrift wirkt auf den Tag der Antragstellung zurück.“
  * § 108c Abs 4 Satz 3: „Sowohl die Prämien als auch Rückforderungsansprüche gelten als Abgabe vom Einkommen im Sinne der Bundesabgabenordnung.“
  * § 108c Abs 4 Satz 4: „Auf Gutschriften und Rückforderungen sind jene Bestimmungen der Bundesabgabenordnung anzuwenden, die für wiederkehrend zu erhebende, selbst zu berechnende Abgaben gelten.“
  * § 108c Abs 4 Satz 5: „Bei Gesellschaften, die nach bürgerlichem Recht nicht rechtsfähige Personenvereinigungen sind, hat die zusammengefasste Verbuchung der Gebarung mit jenen Abgaben zu erfolgen, die die Beteiligten gemeinsam schulden.“
  * § 108c Abs 4a Satz 1: „Das Finanzamt kann auf Antrag die Forschungsprämie für eigenbetriebliche Forschung und experimentelle Entwicklung hinsichtlich eines sachverhaltsmäßig abgegrenzten Teiles des Prämienantrages (ein Forschungsprojekt, mehrere Forschungsprojekte und/oder ein Forschungsschwerpunkt, mehrere Forschungsschwerpunkte) mit gesondertem Bescheid festsetzen, wenn damit zu rechnen ist, dass sich andernfalls die Entscheidung über den Prämienantrag erheblich verzögert.“
  * § 108c Abs 4a Satz 2: „Der Antrag hat zu enthalten:“
  * § 108c Abs 4a Z 1: „Die im Gutachten der FFG verwendete Nummer und den Titel des Forschungsprojektes bzw. des Forschungsschwerpunktes, auf die er sich bezieht.“
  * § 108c Abs 4a Z 2: „Die darauf entfallende Bemessungsgrundlage und die Höhe der Forschungsprämie, die gesondert festgesetzt werden soll.“
  * § 108c Abs 4a Schlussteil: „Die Forschungsprämie, die auf den nicht auf diese Weise erledigten Antrag entfällt, ist ebenfalls mit einem gesonderten Bescheid oder mit mehreren gesonderten Bescheiden festzusetzen.“
  * § 108c Abs 5 Satz 1: „Die Prämien sind zu Lasten des Aufkommens an veranlagter Einkommen- oder Körperschaftsteuer zu berücksichtigen.“
  * § 108c Abs 5 Satz 2: „(6) Die Prämien sind insoweit zu gewähren, als die Aufwendungen nach dem 31. Dezember 2001 angefallen sind.“
  * § 108c Abs 7 Satz 1: „Das Finanzamt kann sich bei der Beurteilung, ob die Voraussetzungen einer Forschung und experimentellen Entwicklung im Sinne des Abs. 2 Z 1 vorliegen, der Forschungsförderungsgesellschaft mbH (FFG) bedienen.“
  * § 108c Abs 7 Satz 2: „Voraussetzung für die Gewährung einer Forschungsprämie für eigenbetriebliche Forschung und experimentelle Entwicklung ist ein vom Steuerpflichtigen bei der FFG anzuforderndes Gutachten (Abs. 8), welches die Beurteilung zum Gegenstand hat, inwieweit eine Forschung und experimentelle Entwicklung unter Zugrundelegung der vom Steuerpflichtigen bekanntgegebenen Informationen die Voraussetzungen des Abs. 2 Z 1 erfüllt.“
  * § 108c Abs 7 Satz 3: „Liegt bereits eine diesbezügliche bescheidmäßige Bestätigung nach § 118a der Bundesabgabenordnung vor, genügt die Glaubhaftmachung, dass die durchgeführte Forschung und experimentelle Entwicklung der der Bestätigung zu Grunde gelegten entspricht oder davon nicht wesentlich abweicht.“
  * § 108c Abs 8 Satz 1: „Für die Erstellung von Gutachten durch die FFG gilt Folgendes:“
  * § 108c Abs 8 Z 1: „Die FFG hat Gutachten ausschließlich auf Grundlage der vom Steuerpflichtigen zur Verfügung gestellten Informationen zu erstellen und – vorbehaltlich der Z 4 – deren Richtigkeit und Vollständigkeit nicht zu beurteilen.“
  * § 108c Abs 8 Z 2: „Die FFG hat in ihrem Gutachten nicht zu beurteilen, ob und in welchem Umfang Aufwendungen oder Ausgaben für Forschung und experimentelle Entwicklung Bestandteil der Bemessungsgrundlage für die Forschungsprämie sind.“
  * § 108c Abs 8 Z 3: „Die FFG hat ein von ihr erstelltes Gutachten bis zu einer Löschungsanordnung durch das Finanzamt aufzubewahren.“
  * § 108c Abs 8 Z 4 Satz 1: „Mit Zustimmung des Steuerpflichtigen kann die FFG, die von ihm übermittelten Informationen mit den über den jeweiligen Steuerpflichtigen bei ihr vorhandenen personenbezogenen Daten aus bereits erledigten oder anhängigen Förderungsfällen vergleichen.“
  * § 108c Abs 8 Z 4 Satz 2: „Ansonsten ist die FFG nur bei begründetem Verdacht auf Unrichtigkeit oder Unvollständigkeit der ihr vom Steuerpflichtigen zur Verfügung gestellten Informationen ermächtigt, diesen Datenvergleich vorzunehmen.“
  * § 108c Abs 8 Z 4 Satz 3: „Auf das Ergebnis dieses Vergleichs ist im Gutachten ergänzend hinzuweisen.“
  * § 108c Abs 8 Z 5 Satz 1: „Mit Zustimmung des Steuerpflichtigen hat das Finanzamt der FFG den Zugriff auf Informationen aus einer Anforderung eines Gutachtens zur Vornahme eines Vergleichs mit den über denselben Steuerpflichtigen bei ihr vorhandenen personenbezogenen Daten aus bereits erledigten oder anhängigen Förderungsfällen einzuräumen.“
  * § 108c Abs 8 Z 5 Satz 2: „Ansonsten darf das Finanzamt nur bei begründetem Verdacht auf Unrichtigkeit oder Unvollständigkeit der denselben Steuerpflichtigen betreffenden Informationen aus erledigten oder anhängigen Förderungsfällen einen Datenvergleich zulassen.“
  * § 108c Abs 8 Z 6 Satz 1: „Der Steuerpflichtige hat Gutachten der FFG elektronisch anzufordern, wobei FinanzOnline als Authentifizierungsprovider zu fungieren hat.“
  * § 108c Abs 8 Z 6 Satz 2: „Die FFG hat Gutachten unter Bezugnahme auf die Anforderung durch den Steuerpflichtigen im Wege von FinanzOnline der Abgabenbehörde zu übermitteln und dem Steuerpflichtigen zur Einsichtnahme zur Verfügung zu stellen.“
  * § 108c Abs 8 Z 7: „Die Bundesministerin für Finanzen wird ermächtigt, die Durchführung der Gutachtenserstellung sowie den Inhalt und das Verfahren der elektronischen Anforderung und Übermittlung von Gutachten mit Verordnung festzulegen.“
  * § 108c Abs 9 Satz 1: „Das Finanzamt hat auf Antrag des Steuerpflichtigen einen Feststellungsbescheid über die Höhe der Bemessungsgrundlage für die Forschungsprämie für eine eigenbetriebliche Forschung zu erlassen, wenn anlässlich der Antragstellung“
  * § 108c Abs 9 lit a: „glaubhaft gemacht wird, dass der verwirklichte Sachverhalt den Voraussetzungen einer Forschung und experimentellen Entwicklung im Sinne des Abs. 2 Z 1 entspricht, sowie“
  * § 108c Abs 9 lit b: „nachgewiesen wird, dass die Bemessungsgrundlage für die Forschungsprämie richtig ermittelt worden ist.“
  * § 108c Abs 9 Schlussteil Satz 1: „Die Glaubhaftmachung gemäß lit. a hat unter Zugrundelegung eines Gutachtens der FFG zu erfolgen.“
  * § 108c Abs 9 Schlussteil Satz 2: „Liegt eine diesbezügliche bescheidmäßige Bestätigung nach § 118a der Bundesabgabenordnung vor, genügt die Glaubhaftmachung, dass die durchgeführte Forschung der der Bestätigung zu Grunde gelegten entspricht oder davon nicht wesentlich abweicht.“
  * § 108c Abs 9 Schlussteil Satz 3: „Der Nachweis gemäß lit. b hat durch eine Bestätigung eines Wirtschaftsprüfers zu erfolgen, die auf Grundlage einer den Anforderungen der §§ 268 ff des Unternehmensgesetzbuches entsprechenden Prüfung über die Einhaltung der anzuwendenden Rechnungslegungsvorschriften ausgestellt wurde.“
  * § 108c Abs 9 Schlussteil Satz 4: „Die Bestimmungen des § 275 des Unternehmensgesetzbuches gelten sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 108c (0 Treffer; 0 Treffer heißt nur: unter der Norm „EStG 1988 §108c“ ist im RIS (Justiz) nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung gelesen).

**Wortlautfragen:**
* Abs 1 Satz 1: „in Höhe von jeweils 14%“: Eine Rundung der Prämie sagt der Text nicht; das Modell gibt die Prämie als Bruch (Zähler `14 * Aufwendungen`, Nenner 100) und die auf einen Cent abgerundete Zahl gesondert aus (`praemieCent`).
* Abs 2 Z 2 Strich 4 Satz 2: Die Aliquotierung des Höchstbetrags „entsprechend der Anzahl der Monate“; der Text sagt nicht, wie bei einem Rest unter einem Cent gerundet wird (das Modell rundet ab, `hoechstbetragAuftrag`).
* Abs 2 Z 2 Strich 5 Satz 1: „bis zum Ablauf seines Wirtschaftsjahres“: Ob der letzte Tag des Wirtschaftsjahres noch zur Frist gehört, sagt der Text nicht; das Modell zählt ihn dazu (Lesart, `mitteilungRechtzeitig`).
* Abs 3 Satz 3: „Die Antragsfrist beginnt mit dem Ablauf des (letzten) Wirtschaftsjahres und endet vier Jahre nach dem Beginn.“ Ob der Tag, der dem Beginn der Frist entspricht, noch zur Frist gehört, sagt der Text nicht (§ 108 BAO ist nicht gelesen): am Tag nach dem vierten Jahrestag des Fristendes ist das Ergebnis `offen`
  (`antragRechtzeitig`).
* Abs 5 Satz 2 beginnt mit „(6)“; der RIS-Text enthält diese Ziffer im Satz, das Modell ignoriert sie.
* Abs 2 Z 2 Strich 5 Satz 2: Wie hoch die Eigenprämie des Auftragnehmers ausfällt, wenn die Mitteilung nur einen Teil der Aufwendungen erfasst, sagt der Text nur im Ergebnis („hinsichtlich der von der Mitteilung umfassten Aufwendungen“); das Modell zieht den mitgeteilten Betrag von der Basis des Auftragnehmers ab (`auftragnehmerBasis`).

## Befunde

* **Die Prämie für Auftragsforschung ist je Wirtschaftsjahr auf 140 000 Euro gedeckelt (`auftragspraemie_hoechstens`):** 14 % von 1 000 000 Euro.
* **Aufwendungen vor dem 1. Jänner 2002 zählen nicht (`aufwand_nach_stichtag`).**
* **Die Prämie ist keine Betriebseinnahme (`praemie_keine_betriebseinnahme`).**

**Annahmen:** Beträge in Cent. Die Wirtschaftsjahre sind Eingabe (Anzahl der Monate und letzter Tag).

## Nicht modelliert

* @nicht-modelliert p108c/abs2/satz1: Einleitungssatz (Aufzählung der prämienbegünstigten Forschung in Z 1 und Z 2)
* @nicht-modelliert p108c/abs2/z1/satz2: Zielsetzung der Forschung (Stand des Wissens vermehren, neue Anwendungen): Bewertung des Sachverhalts, im Modell nur als Eingabe
* @nicht-modelliert p108c/abs2/z1/satz4: Verordnungsermächtigung (Kriterien der Aufwendungen, fiktiver Unternehmerlohn)
* @nicht-modelliert p108c/abs3/satz4: Form der Antragstellung (elektronisch über FinanzOnline)
* @nicht-modelliert p108c/abs4/satz1: Gutschrift auf dem Abgabenkonto oder Bescheid nach § 201 BAO oder Abs 4a: Abwicklung ohne Zahl oder Frist
* @nicht-modelliert p108c/abs4/satz3: Gleichstellung der Prämien und Rückforderungsansprüche mit Abgaben vom Einkommen im Sinn der BAO; die Folgen stehen in der BAO (nicht Teil dieses Pakets)
* @nicht-modelliert p108c/abs4/satz4: Anwendbarkeit der BAO-Vorschriften für wiederkehrend zu erhebende, selbst zu berechnende Abgaben; die Folgen stehen in der BAO (nicht Teil dieses Pakets)
* @nicht-modelliert p108c/abs4/satz5: Verbuchung bei nicht rechtsfähigen Personenvereinigungen (Abwicklung)
* @nicht-modelliert p108c/abs4a/satz1: Teilbescheid über einen abgegrenzten Teil des Prämienantrags: Verfahrensregel (Ermessen bei erheblicher Verzögerung, Inhalt des Antrags), keine Rechenregel
* @nicht-modelliert p108c/abs4a/satz2: Teilbescheid über einen abgegrenzten Teil des Prämienantrags: Verfahrensregel (Ermessen bei erheblicher Verzögerung, Inhalt des Antrags), keine Rechenregel
* @nicht-modelliert p108c/abs4a/z1: Teilbescheid über einen abgegrenzten Teil des Prämienantrags: Verfahrensregel (Ermessen bei erheblicher Verzögerung, Inhalt des Antrags), keine Rechenregel
* @nicht-modelliert p108c/abs4a/z2: Teilbescheid über einen abgegrenzten Teil des Prämienantrags: Verfahrensregel (Ermessen bei erheblicher Verzögerung, Inhalt des Antrags), keine Rechenregel
* @nicht-modelliert p108c/abs4a/s1: Teilbescheid über einen abgegrenzten Teil des Prämienantrags: Verfahrensregel (Ermessen bei erheblicher Verzögerung, Inhalt des Antrags), keine Rechenregel
* @nicht-modelliert p108c/abs5/satz1: Zurechnung der Prämien zu Lasten des Aufkommens an veranlagter Einkommen- oder Körperschaftsteuer (Budgetierung)
* @nicht-modelliert p108c/abs7/satz1: Befugnis des Finanzamts, sich der FFG zu bedienen (Ermessen, Verfahren)
* @nicht-modelliert p108c/abs8/satz1: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs8/z1: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs8/z2: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs8/z3: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs8/z4/satz1: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs8/z4/satz2: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs8/z4/satz3: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs8/z5/satz1: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs8/z5/satz2: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs8/z6/satz1: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs8/z6/satz2: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs8/z7: Erstellung der Gutachten durch die FFG (Datenverarbeitung, Aufbewahrung, Datenvergleich, Verordnungsermächtigung): Verfahren und Datenschutz, keine Rechenregel
* @nicht-modelliert p108c/abs9/s1/satz1: Form der Glaubhaftmachung und des Nachweises (Gutachten der FFG, Bestätigung eines Wirtschaftsprüfers, Verweis auf das UGB): Formvorschrift
* @nicht-modelliert p108c/abs9/s1/satz2: Form der Glaubhaftmachung und des Nachweises (Gutachten der FFG, Bestätigung eines Wirtschaftsprüfers, Verweis auf das UGB): Formvorschrift
* @nicht-modelliert p108c/abs9/s1/satz3: Form der Glaubhaftmachung und des Nachweises (Gutachten der FFG, Bestätigung eines Wirtschaftsprüfers, Verweis auf das UGB): Formvorschrift
* @nicht-modelliert p108c/abs9/s1/satz4: Form der Glaubhaftmachung und des Nachweises (Gutachten der FFG, Bestätigung eines Wirtschaftsprüfers, Verweis auf das UGB): Formvorschrift

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EStG.Forschungspraemie

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Abs 1: Höhe und Berechtigte -/

/-- § 108c Abs 1 Satz 1: Antragsberechtigt sind Steuerpflichtige, soweit sie nicht Mitunternehmer sind, und Gesellschaften, bei denen die Gesellschafter als Mitunternehmer anzusehen sind.
    @key p108c/abs1/satz1 -/
def antragsberechtigt (steuerpflichtigerNichtMitunternehmer gesellschaftMitMitunternehmern : Bool) : Bool :=
  steuerpflichtigerNichtMitunternehmer || gesellschaftMitMitunternehmern

/-- § 108c Abs 1 Satz 1: Die Prämie beträgt 14 % der prämienbegünstigten Aufwendungen: Zähler des Bruchs mit Nenner 100.
    @key p108c/abs1/satz1 -/
def praemieZaehler (aufwendungenCent : Nat) : Nat := 14 * aufwendungenCent

/-- Die Prämie in Cent, abgerundet (Lesart, siehe Wortlautfragen). -/
def praemieCent (aufwendungenCent : Nat) : Nat := praemieZaehler aufwendungenCent / 100

/-- § 108c Abs 1 Satz 2: Die Prämien stellen keine Betriebseinnahmen dar.
    @key p108c/abs1/satz2 -/
def istBetriebseinnahme : Bool := false

/-- **Satz (Prämie ist keine Betriebseinnahme):** -/
theorem praemie_keine_betriebseinnahme : istBetriebseinnahme = false := rfl

/-- **Satz (Beispiele):** 14 % von 1 000 Euro sind 140 Euro; von 1 Cent: 0,14 Cent, abgerundet 0. -/
theorem praemie_beispiele : praemieCent 100000 = 14000 ∧ praemieCent 1 = 0 ∧ praemieCent 8 = 1 := by decide

/-! ## Abs 2 Z 1: eigenbetriebliche Forschung -/

/-- § 108c Abs 2 Z 1 Satz 3: Die Forschung muss in einem inländischen Betrieb oder einer inländischen Betriebsstätte erfolgen. Die fachlichen Merkmale (Z 1 Satz 1 und 2) gehen als Eingabe `forschungImSinnVonZ1` ein.
    @key p108c/abs2/z1/satz1
    @key p108c/abs2/z1/satz3 -/
def eigenbetrieblichBegruenstigt (forschungImSinnVonZ1 inlaendischerBetriebOderBetriebsstaette : Bool) : Bool :=
  forschungImSinnVonZ1 && inlaendischerBetriebOderBetriebsstaette

/-- § 108c Abs 5 Satz 2: Die Prämien sind insoweit zu gewähren, als die Aufwendungen nach dem 31. Dezember 2001 angefallen sind.
    @key p108c/abs5/satz2 -/
def aufwandZaehlt (angefallenAm : Datum) : Bool := Datum.lt ⟨2001, 12, 31⟩ angefallenAm

/-- **Satz (Stichtag):** Am 31. Dezember 2001 noch nicht, am 1. Jänner 2002 ja. -/
theorem aufwand_nach_stichtag :
    aufwandZaehlt ⟨2001, 12, 31⟩ = false ∧ aufwandZaehlt ⟨2002, 1, 1⟩ = true ∧ aufwandZaehlt ⟨2001, 6, 1⟩ = false := by decide +kernel

/-- § 108c Abs 7 Satz 2 und 3 sowie Abs 9 Schlussteil Satz 2: Voraussetzung der Prämie für eigenbetriebliche Forschung ist ein vom Steuerpflichtigen bei der FFG anzufordernde Gutachten; liegt schon eine bescheidmäßige Bestätigung nach § 118a BAO vor, genügt die Glaubhaftmachung,
    dass die durchgeführte Forschung der Bestätigung entspricht oder davon nicht wesentlich abweicht.
    @key p108c/abs7/satz2
    @key p108c/abs7/satz3 -/
def gutachtenVoraussetzung (gutachtenAngefordert bestaetigungNachBao118a glaubhaftEntsprichtBestaetigung : Bool) : Bool :=
  gutachtenAngefordert || (bestaetigungNachBao118a && glaubhaftEntsprichtBestaetigung)

/-- § 108c Abs 9 Satz 1, lit a und b: Auf Antrag ist ein Feststellungsbescheid über die Bemessungsgrundlage zu erlassen, wenn anlässlich der Antragstellung der Sachverhalt glaubhaft gemacht (lit a) und die richtige Ermittlung der Bemessungsgrundlage nachgewiesen wird (lit b).
    @key p108c/abs9/satz1
    @key p108c/abs9/lita
    @key p108c/abs9/litb -/
def feststellungsbescheid (glaubhaftGemacht nachgewiesen : Bool) : Bool := glaubhaftGemacht && nachgewiesen

/-- **Satz (Voraussetzungen):** Ohne Gutachten und ohne Bestätigung keine Prämie; beide Voraussetzungen des Feststellungsbescheids sind erforderlich. -/
theorem gutachten_feststellung :
    gutachtenVoraussetzung true false false = true ∧ gutachtenVoraussetzung false true true = true ∧
    gutachtenVoraussetzung false true false = false ∧ gutachtenVoraussetzung false false false = false ∧
    feststellungsbescheid true true = true ∧ feststellungsbescheid true false = false ∧ feststellungsbescheid false true = false ∧
    eigenbetrieblichBegruenstigt true true = true ∧ eigenbetrieblichBegruenstigt true false = false ∧
    antragsberechtigt false false = false ∧ antragsberechtigt true false = true ∧ antragsberechtigt false true = true := by decide

/-! ## Abs 2 Z 2: Auftragsforschung -/

/-- § 108c Abs 2 Z 2 Strich 1 bis 3: Der Auftrag muss von einem inländischen Betrieb oder einer inländischen Betriebsstätte erteilt werden; beauftragt werden dürfen nur Einrichtungen oder Unternehmen, die mit Forschungsaufgaben befasst sind und ihren Sitz in der EU oder im EWR haben;
    der Auftragnehmer darf nicht unter beherrschendem Einfluss des Auftraggebers stehen und nicht Mitglied derselben Unternehmensgruppe (§ 9 KStG 1988) sein.
    @key p108c/abs2/z2/satz1
    @key p108c/abs2/z2/strich1
    @key p108c/abs2/z2/strich2
    @key p108c/abs2/z2/strich3 -/
def auftragnehmerZulaessig (auftragInlaendisch mitForschungBefasst sitzEuOderEwr beherrschenderEinfluss gleicheUnternehmensgruppe : Bool) : Bool :=
  auftragInlaendisch && mitForschungBefasst && sitzEuOderEwr && !beherrschenderEinfluss && !gleicheUnternehmensgruppe

/-- § 108c Abs 2 Z 2 Strich 4 Satz 1 bis 3: Der Höchstbetrag der Aufwendungen je Wirtschaftsjahr ist 1 000 000 Euro (100 000 000 Cent), bei einem Wirtschaftsjahr von weniger als zwölf Monaten aliquot nach der Anzahl der Monate, wobei angefangene Kalendermonate als volle zählen (die Anzahl der Monate ist
    Eingabe; mehr als zwölf zählen als zwölf; abgerundet auf Cent).
    @key p108c/abs2/z2/strich4/satz1
    @key p108c/abs2/z2/strich4/satz2
    @key p108c/abs2/z2/strich4/satz3 -/
def hoechstbetragAuftrag (monateDesWirtschaftsjahres : Nat) : Nat := 100000000 * min monateDesWirtschaftsjahres 12 / 12

/-- § 108c Abs 2 Z 2 Strich 5 Satz 1: Voraussetzung ist, dass der Auftraggeber bis zum Ablauf seines Wirtschaftsjahres dem Auftragnehmer nachweislich mitteilt, bis zu welchem Ausmaß er die Prämie für Auftragsforschung in Anspruch nimmt (der letzte Tag des Wirtschaftsjahres zählt mit, Lesart).
    @key p108c/abs2/z2/strich5/satz1 -/
def mitteilungRechtzeitig (mitteilung : Option Datum) (endeWirtschaftsjahr : Datum) : Bool :=
  match mitteilung with
  | none => false
  | some d => d.le endeWirtschaftsjahr

/-- § 108c Abs 2 Z 2 Strich 5 Satz 2: Der Auftragnehmer kann hinsichtlich der von der Mitteilung umfassten Aufwendungen keine Prämie für eigenbetriebliche Forschung in Anspruch nehmen: seine Basis ist um den mitgeteilten Betrag gekürzt.
    @key p108c/abs2/z2/strich5/satz2 -/
def auftragnehmerBasis (eigeneAufwendungenFuerDenAuftrag mitgeteilt : Nat) : Nat := eigeneAufwendungenFuerDenAuftrag - mitgeteilt

/-- § 108c Abs 2 Z 2 Strich 6: Die Prämie für Auftragsforschung kann von Aufwendungen nicht geltend gemacht werden, die Grundlage einer Prämie für eigenbetriebliche Forschung sind.
    Die Basis der Auftragsforschung ist der Auftragsaufwand abzüglich des doppelt erfassten Teils, höchstens der mitgeteilte Betrag und der Höchstbetrag.
    @key p108c/abs2/z2/strich6 -/
def auftragBasis (auftragsaufwand doppeltErfasst mitgeteilt monate : Nat) : Nat :=
  min (min (auftragsaufwand - doppeltErfasst) mitgeteilt) (hoechstbetragAuftrag monate)

/-- **Satz (Prämie für Auftragsforschung höchstens 140 000 Euro):** -/
theorem auftragspraemie_hoechstens (a d m n : Nat) : praemieCent (auftragBasis a d m n) ≤ 14000000 := by
  have h : auftragBasis a d m n ≤ hoechstbetragAuftrag n := Nat.min_le_right _ _
  have h2 : hoechstbetragAuftrag n ≤ 100000000 := by
    unfold hoechstbetragAuftrag
    omega
  unfold praemieCent praemieZaehler
  omega

/-- **Satz (Beispiele):** Zwölf Monate: 1 000 000 Euro; sechs Monate: 500 000 Euro; 13 Monate wie zwölf; null Monate: nichts; drei Monate Auftragsaufwand 2 000 000 Euro, 250 000 Euro Höchstbetrag;
    doppelt erfasste Aufwendungen und die Mitteilung kürzen die Basis; Mitteilung am letzten Tag zählt, am Folgetag nicht, ohne Mitteilung nie. -/
theorem auftrag_beispiele :
    hoechstbetragAuftrag 12 = 100000000 ∧ hoechstbetragAuftrag 6 = 50000000 ∧ hoechstbetragAuftrag 13 = 100000000 ∧
    hoechstbetragAuftrag 0 = 0 ∧ auftragBasis 200000000 0 200000000 3 = 25000000 ∧
    auftragBasis 1000 400 1000 12 = 600 ∧ auftragBasis 1000 0 300 12 = 300 ∧
    mitteilungRechtzeitig (some ⟨2026, 12, 31⟩) ⟨2026, 12, 31⟩ = true ∧ mitteilungRechtzeitig (some ⟨2027, 1, 1⟩) ⟨2026, 12, 31⟩ = false ∧
    mitteilungRechtzeitig none ⟨2026, 12, 31⟩ = false ∧ auftragnehmerBasis 1000 300 = 700 ∧ auftragnehmerBasis 1000 1500 = 0 ∧
    auftragnehmerZulaessig true true true false false = true ∧ auftragnehmerZulaessig true true false false false = false ∧
    auftragnehmerZulaessig true true true true false = false ∧ auftragnehmerZulaessig true true true false true = false := by decide +kernel

/-! ## Abs 3: Kalenderjahr und Antragsfrist -/

/-- § 108c Abs 3 Satz 1 und 2: Die Prämien können jeweils für ein Kalenderjahr beantragt werden; die Bemessungsgrundlage ist aus den Aufwendungen der Wirtschaftsjahre zu ermitteln, die in dem Kalenderjahr enden: die Summe der Aufwendungen dieser Wirtschaftsjahre (Paare aus Ende des Wirtschaftsjahres und Aufwendungen).
    @key p108c/abs3/satz1
    @key p108c/abs3/satz2 -/
def bemessungsgrundlage (kalenderjahr : Nat) : List (Datum × Nat) → Nat
  | [] => 0
  | (ende, aufw) :: rest => (if ende.jahr = kalenderjahr then aufw else 0) + bemessungsgrundlage kalenderjahr rest

/-- § 108c Abs 3 Satz 3: Die Antragsfrist beginnt mit dem Ablauf des (letzten) Wirtschaftsjahres und endet vier Jahre nach dem Beginn. Ergebnis `ja`, wenn der Antrag bis zum vierten Jahrestag des letzten Tages des Wirtschaftsjahres gestellt wird;
    am vierten Jahrestag des Beginns der Frist `offen` (Ob dieser Tag noch zur Frist gehört, sagt der Text nicht); danach `nein`; vor dem Ablauf des Wirtschaftsjahres `offen` (der Text sagt nichts über einen früheren Antrag).
    @key p108c/abs3/satz3 -/
def antragRechtzeitig (endeLetztesWirtschaftsjahr antrag : Datum) : Wertung :=
  if antrag.le endeLetztesWirtschaftsjahr then .offen
  else if antrag.le (endeLetztesWirtschaftsjahr.plusJahre 4) then .ja
  else if antrag = (endeLetztesWirtschaftsjahr.folgetag).plusJahre 4 then .offen
  else .nein

/-- **Satz (Antragsfrist):** Wirtschaftsjahr bis 31. Dezember 2026: Antrag bis 31. Dezember 2030 ja, am 1. Jänner 2031 offen, danach nein; am Ende des Wirtschaftsjahres oder früher offen (Text sagt nichts); die Bemessungsgrundlage zählt nur die Wirtschaftsjahre des Kalenderjahres. -/
theorem forschung_antragsfrist :
    antragRechtzeitig ⟨2026, 12, 31⟩ ⟨2030, 12, 31⟩ = .ja ∧ antragRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = .ja ∧
    antragRechtzeitig ⟨2026, 12, 31⟩ ⟨2031, 1, 1⟩ = .offen ∧ antragRechtzeitig ⟨2026, 12, 31⟩ ⟨2031, 1, 2⟩ = .nein ∧
    antragRechtzeitig ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = .offen ∧
    bemessungsgrundlage 2026 [(⟨2026, 3, 31⟩, 100), (⟨2026, 12, 31⟩, 50), (⟨2027, 3, 31⟩, 900)] = 150 ∧ bemessungsgrundlage 2028 [] = 0 := by decide +kernel

/-! ## Abs 4: Gutschrift -/

/-- § 108c Abs 4 Satz 2: Die Gutschrift wirkt auf den Tag der Antragstellung zurück.
    @key p108c/abs4/satz2 -/
def gutschriftWirktAuf (antragstag : Datum) : Datum := antragstag

end AustrianLawLean.EStG.Forschungspraemie
