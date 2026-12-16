import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Ruhen des Arbeitslosengeldes und Beginn des Anspruchs (Art. 2 §§ 16 und 17 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 16 (`NOR40223008`), Art. 2 § 17 (`NOR40262563`).

§ 16 AlVG zählt siebzehn Fälle auf, in denen der Anspruch auf Arbeitslosengeld ruht (Krankengeld, Anstaltsunterbringung, Kündigungsentschädigung, Urlaubsersatzleistung, Auslandsaufenthalt, Dienst und weitere), regelt den Vorschuss und den Übergang des Anspruchs auf den Bund (Abs 2), die Nachsicht bei Auslandsaufenthalt (Abs 3) und den Beginn des Ruhens bei Urlaubsersatz (Abs 4). § 17 bestimmt, ab wann das Arbeitslosengeld gebührt: frühestens ab Antragstellung, rückwirkend bei Hinderung (Wochenende, höhere Gewalt, Lehrling) und nach Ermächtigung bei Behördenfehlern. Die Lage eines Tages ist Eingabe; wie die Dauer des Ruhens bei Kündigungsentschädigung bemessen wird, steht im Arbeitsrecht und nicht hier.

Zitate:
* **Art. 2 § 16 AlVG:**
  * § 16 Abs 1 Satz 1: „Der Anspruch auf Arbeitslosengeld ruht während“
  * § 16 Abs 1 lit a: „des Bezuges von Kranken- oder Wochengeld sowie bei Nichtgewährung von Krankengeld gemäß § 142 Abs. 1 des Allgemeinen Sozialversicherungsgesetzes,“
  * § 16 Abs 1 lit b: „während einer Bezugsfortzahlung nach dem Ende einer öffentlichen Funktion,“
  * § 16 Abs 1 lit c: „der Unterbringung des Arbeitslosen in einer Heil- oder Pflegeanstalt, es sei denn, die Unterbringung erfolgt nach den Bestimmungen des Epidemiegesetzes 1950,“
  * § 16 Abs 1 lit d: „des Zeitraumes, für den Schadenersatz nach § 25 Abs. 2 der Insolvenzordnung (IO), RGBl. Nr. 337/1914, gebührt,“
  * § 16 Abs 1 lit e: „des Zeitraumes, für den Schadenersatz nach § 20d der Ausgleichsordnung (AO), BGBl. II Nr. 221/1934, gebührt,“
  * § 16 Abs 1 lit f: „des Bezuges von Entgelt gemäß § 5 des Entgeltfortzahlungsgesetzes, BGBl. Nr. 399/1974,“
  * § 16 Abs 1 lit g: „des Aufenthaltes im Ausland, soweit nicht Abs. 3 oder Regelungen auf Grund internationaler Verträge anzuwenden sind,“
  * § 16 Abs 1 lit h: „des Präsenz- oder Ausbildungs- oder Zivildienstes,“
  * § 16 Abs 1 lit i: „des Bezuges von Pflegekarenzgeld,“
  * § 16 Abs 1 lit j: „des Bezuges von Weiterbildungsgeld oder Bildungsteilzeitgeld oder eines Fachkräftestipendiums,“
  * § 16 Abs 1 lit k: „des Zeitraumes, für den Kündigungsentschädigung gebührt,“
  * § 16 Abs 1 lit l: „des Zeitraumes, für den Anspruch auf eine Ersatzleistung (Entschädigung, Abfindung) für Urlaubsentgelt nach dem Urlaubsgesetz, BGBl. Nr. 390/1976, in der jeweils geltenden Fassung, oder eine Urlaubsersatzleistung nach dem Bauarbeiter-Urlaubs- und Abfertigungsgesetz (BUAG), BGBl. Nr. 414/1972, in der jeweils geltenden Fassung, besteht oder eine Urlaubsabfindung nach dem BUAG gewährt wird, nach Maßgabe des Abs. 4,“
  * § 16 Abs 1 lit m: „des Bezuges von Leistungen nach dem Bundesgesetz über die Gewährung von Überbrückungshilfen an ehemalige Bundesbedienstete, BGBl. Nr. 174/1963 in der jeweils geltenden Fassung,“
  * § 16 Abs 1 lit n: „des Bezuges von Übergangsgeld nach Altersteilzeit oder Übergangsgeld,“
  * § 16 Abs 1 lit o: „des Bezuges von Rehabilitationsgeld oder von Übergangsgeld aus der Unfallversicherung gemäß § 199 ASVG,“
  * § 16 Abs 1 lit p: „des Bezuges von Umschulungsgeld sowie während eines Verlustes des Anspruches auf Umschulungsgeld,“
  * § 16 Abs 1 lit q: „des Bezuges von Überbrückungsgeld gemäß § 13l Bauarbeiter-Urlaubs- und Abfertigungsgesetz.“
  * § 16 Abs 2 Satz 1: „Ist der Anspruch auf Kündigungsentschädigung strittig, oder wird Kündigungsentschädigung aus sonstigen Gründen nicht bezahlt, wird das Arbeitslosengeld (die Notstandshilfe) für diesen Zeitraum als Vorschuß auf die Kündigungsentschädigung gewährt.“
  * § 16 Abs 2 Satz 2: „Wird der Arbeitgeber von der Gewährung des Vorschusses verständigt, so geht der Anspruch des Arbeitslosen auf die fällige Kündigungsentschädigung für denselben Zeitraum auf den Bund zugunsten der Arbeitslosenversicherung in der Höhe des als Arbeitslosengeld (Notstandshilfe) gewährten Vorschusses über und ist vom Arbeitgeber unbeschadet von Übertragungen, Verpfändungen oder Pfändungen der Kündigungsentschädigung vorrangig zu befriedigen.“
  * § 16 Abs 2 Satz 3: „Das Recht auf gerichtliche Durchsetzung dieses Anspruches verbleibt jedoch beim Arbeitnehmer.“
  * § 16 Abs 2 Satz 4: „Wird Insolvenz-Entgelt nach dem Insolvenz-Entgeltsicherungsgesetz, BGBl. Nr. 324/1977, für die Kündigungsentschädigung beantragt, so gilt das Gleiche hinsichtlich dieses Anspruches auf Insolvenz-Entgelt und der Insolvenz-Entgelt-Fonds tritt an die Stelle des Arbeitgebers.“
  * § 16 Abs 2 Satz 5: „Findet der Übergang statt, so ist der Anspruch auf Arbeitslosengeld unter Bedachtnahme auf Abs. 1 lit. k neu zu bemessen.“
  * § 16 Abs 2 Satz 6: „Dem Anspruch auf Kündigungsentschädigung steht der Anspruch auf Schadenersatz nach § 25 Abs. 2 IO bzw. nach § 20d AO gleich, wobei der Anspruch auf Arbeitslosengeld unter Bedachtnahme auf Abs. 1 lit. d bzw. Abs. 1 lit. e neu zu bemessen ist.“
  * § 16 Abs 3 Satz 1: „Auf Antrag des Arbeitslosen ist das Ruhen des Arbeitslosengeldes gemäß Abs. 1 lit. g bei Vorliegen berücksichtigungswürdiger Umstände nach Anhörung des Regionalbeirates bis zu drei Monate während eines Leistungsanspruches (§ 18) nachzusehen.“
  * § 16 Abs 3 Satz 2: „Berücksichtigungswürdige Umstände sind Umstände, die im Interesse der Beendigung der Arbeitslosigkeit gelegen sind, insbesondere wenn sich der Arbeitslose ins Ausland begibt, um nachweislich einen Arbeitsplatz zu suchen oder um sich nachweislich beim Arbeitgeber vorzustellen oder um sich einer Ausbildung zu unterziehen, oder Umstände, die auf zwingenden familiären Gründen beruhen.“
  * § 16 Abs 4 Satz 1: „Besteht Anspruch auf eine Ersatzleistung (Entschädigung, Abfindung) für Urlaubsentgelt (Urlaubsersatzleistung) im Zeitpunkt der Auflösung des Beschäftigungsverhältnisses, beginnt der Ruhenszeitraum mit dem Ende des anspruchsbegründenden Beschäftigungsverhältnisses, besteht jedoch auch Anspruch auf Kündigungsentschädigung mit dem Ende des Zeitraumes, für den Kündigungsentschädigung gebührt.“
  * § 16 Abs 4 Satz 2: „Ist der Anspruch auf eine Ersatzleistung (Entschädigung, Abfindung) für Urlaubsentgelt (Urlaubsersatzleistung) strittig oder wird eine Ersatzleistung (Entschädigung, Abfindung) für Urlaubsentgelt (Urlaubsersatzleistung) aus sonstigen Gründen (zB Konkurs des Arbeitgebers) nicht bezahlt, so ist Abs. 2 sinngemäß anzuwenden.“
  * § 16 Abs 4 Satz 3: „Wird hingegen eine Urlaubsabfindung nach dem BUAG gewährt, beginnt der Ruhenszeitraum mit dem achten Tag, der auf die Zahlbarstellung durch die Urlaubs- und Abfertigungskasse folgt.“
  * § 16 Abs 4 Satz 4: „Ansprüche auf Tagesteile bleiben immer außer Betracht.“
  * § 16 Abs 5 Satz 1: „Die Bundesministerin oder der Bundesminister für Arbeit, Soziales, Gesundheit und Konsumentenschutz kann durch Verordnung für bestimmte Wirtschaftszweige festlegen, dass das Arbeitslosengeld im Anschluss an die Beendigung des Dienstverhältnisses für längstens 14 Tage ruht, wenn beschäftigungsverlängernde Maßnahmen zum Ausgleich von Saisonschwankungen durch den Verbrauch eines Teiles der im laufenden Urlaubsjahr erworbenen Urlaubsanspruches und den Ausgleich eines Teiles der geleisteten Überstunden jeweils am Ende des Dienstverhältnisses möglich sind und eine Aufwands … Ertragsrechnung im Periodenvergleich keine oder nur eine unzureichende Erhöhung des Deckungsgrades zwischen Auszahlungen und Beitragseinnahmen in der Gebarung Arbeitsmarktpolitik ergibt.“
  * § 16 Abs 5 Satz 2: „In der Verordnung ist weiters festzulegen, dass sich der Ruhenszeitraum um zur Verlängerung des Dienstverhältnisses herangezogene Urlaubs- und Zeitausgleichstage und um einen allfälligen Ruhenszeitraum gemäß Abs. 1 lit. l verringert.“
  * § 16 Abs 5 Satz 3: „Bei der Umrechnung von Überstunden in Tage ist davon auszugehen, dass acht Überstunden einem Tag entsprechen und Teile von Tagen außer Betracht bleiben.“
  * § 16 Abs 5 Satz 4: „Der Ruhenszeitraum hat mit dem Ende des Dienstverhältnisses, bei Vorliegen anderer Ruhensgründe nach dem Ende der anderen Ruhenszeiträume, zu beginnen.“
* **Art. 2 § 17 AlVG:**
  * § 17 Abs 1: „Das Arbeitslosengeld gebührt frühestens ab Antragstellung, wenn sämtliche gesetzlichen Voraussetzungen erfüllt sind und der Anspruch nicht nach § 16 ruht.“
  * § 17 Abs 2 Satz 1: „Das Arbeitslosengeld gebührt für jene Tage rückwirkend, an denen die rechtzeitige Antragstellung nicht möglich war, weil“
  * § 17 Abs 2 Z 1: „der Beginn der Arbeitslosigkeit auf einen Samstag, Sonntag oder gesetzlichen Feiertag fällt,“
  * § 17 Abs 2 Z 2: „die regionale Geschäftsstelle wegen höherer Gewalt wie Naturkatastrophen oder Epidemien nicht erreichbar oder geschlossen war oder“
  * § 17 Abs 2 Z 3: „ein Lehrling von der Beendigung seines Lehrverhältnisses nach § 14 Abs. 2 lit. d des Berufsausbildungsgesetzes (BAG), BGBl. Nr. 142/1969, oder § 271 Abs. 1 Z 10 des Landarbeitsgesetzes 2021 (LAG), BGBl. I Nr. 78/2021, erst bei Rückkehr von der Berufsschule Kenntnis erlangt,“
  * § 17 Abs 2 Schlussteil: „und die Antragstellung am ersten darauffolgenden Werktag erfolgt.“
  * § 17 Abs 3: „Ist die Unterlassung einer rechtzeitigen Antragstellung auf einen Fehler der Behörde, der Amtshaftungsfolgen auslösen kann, wie zum Beispiel eine mangelnde oder unrichtige Auskunft, zurückzuführen, so kann die zuständige Landesgeschäftsstelle die regionale Geschäftsstelle amtswegig unter Berücksichtigung der Zweckmäßigkeit und der Erfolgsaussichten in einem Amtshaftungsverfahren zu einer Zuerkennung des Arbeitslosengeldes ab einem früheren Zeitpunkt, ab dem die übrigen Voraussetzungen für die Gewährung der Leistung vorliegen, ermächtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §16“ und „AlVG §17“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): § 16 (5 Treffer), § 17 (0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.
* **RS0050730** (`ECLI:AT:OGH0002:1994:RS0050730`, 8ObS4/94; 8ObS2080/96g; 8ObS2030/96d; 8ObS294/97m; 8ObS3/98v; 8ObS2339/96w; 8ObS379/97m; 8ObS264/99b; 8ObS121/02f; 8ObS21/08h; 2009-02-23), zu § 16 Abs 2: »§ 3 Abs 3 IESG ist im Sinne einer Begrenzung aller auf einen nach Ende der Dreimonatsfrist des § 3 Abs 1 IESG liegenden Bemessungszeitraum entfallenden Ansprüche durch gesetzliche bzw kollektivvertragliche Kündigungsfristen und Kündigungstermine auszulegen. […]« Der Rechtssatz stützt, dass der Schadenersatz nach § 20d AO der Kündigungsentschädigung gleichsteht (Abs 2 Satz 6; `Ruhen.gleichstellung`). Die Frage der Insolvenz-Entgeltsicherung selbst ist nicht modelliert.
* **RS0115101** (`ECLI:AT:OGH0002:2001:RS0115101`, 8ObS244/00s; 2001-04-12), zu § 16 Abs 2: »Der Arbeitnehmer ist auch im Falle des Erhalts von Vorschüssen auf die Kündigungsentschädigung durch das Arbeitsmarktservice nicht zur Klagsführung gegen den (früheren) Arbeitgeber verpflichtet. Die unterlassene Klagsführung führt auch nicht zum Verlust des Anspruchs auf Insolvenz-Ausfallgeld.« Nicht modelliert (die Klagsführung ist kein Merkmal des Modells).
* **RS0115103** (`ECLI:AT:OGH0002:2001:RS0115103`, 8ObS244/00s; 2001-04-12), zu § 16 Abs 1 lit k: »Gemäß § 16 Abs 1 lit k AlVG ruht der Anspruch auf Arbeitslosengeld während des Zeitraums, für den Kündigungsentschädigung gebührt. Es ist dabei ohne Bedeutung, ob die Kündigungsentschädigung auf Grund einer fristwidrigen oder terminwidrigen Kündigung, einer unberechtigten Entlassung oder eines berechtigten vorzeitigen Austritts gebührt.« Im Modell zählt der Zeitraum, für den Kündigungsentschädigung gebührt, unabhängig von seinem Grund (`Ruhen.Lage.kuendigungsentschaedigung`).
* **RS0115102** (`ECLI:AT:OGH0002:2001:RS0115102`, 8ObS244/00s; 2001-04-12), zu § 16 Abs 2: »Vergleicht sich der Arbeitslose auf Grund seiner freien Dispositionsmöglichkeit über seinen Anspruch auf Kündigungsentschädigung mit dem Arbeitgeber auf einen Teilbetrag, dann kann die Arbeitslosenversicherung auf Grund des gesetzlich angeordneten Anspruchsübergangs nicht mehr fordern als der Arbeitslose selbst.« Das Modell deckelt den Übergang mit dem Betrag, den der Arbeitslose selbst noch fordern kann (`Ruhen.uebergangsBetrag`, `Ruhen.uebergang_hoechstens`).
* **RS0075208** (`ECLI:AT:OGH0002:1995:RS0075208`, 8ObA233/95; 10ObS70/99p; 1999-05-04), zu § 16 Abs 2 und § 25 Abs 1: »Kommt es mangels Verständigung nicht zur Legalzession, besteht gemäß § 25 Abs 1 ALVG eine Rückzahlungspflicht des Arbeitslosengeldempfängers.« Ohne Verständigung geht nichts über (`Ruhen.uebergangsBetrag`); die Rückzahlungspflicht selbst regelt § 25 Abs 1.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 16 Abs 4 Satz 1: „beginnt der Ruhenszeitraum mit dem Ende des anspruchsbegründenden Beschäftigungsverhältnisses“. Ob der Tag des Endes selbst schon ruht oder erst der Tag danach, sagt der Text nicht. Das Modell legt sich nicht fest: es nennt den Tag des Endes und den Tag danach als Grenzen und lässt am Tag des Endes selbst offen (`Ruhen.ruhensbeginn_beispiele`).
* § 16 Abs 3 Satz 1: „bis zu drei Monate während eines Leistungsanspruches“. Die Nachsicht ist je Leistungsanspruch auf drei Monate begrenzt, mehrere Nachsichten werden also zusammengezählt; das Modell nimmt die schon nachgesehenen Tage als Eingabe. Wie viele Tage drei Monate sind, hängt vom Beginn ab (89 bis 92 Tage); bei früheren Nachsichten bleibt der Bereich zwischen 89 und 92 Tagen offen, ohne frühere Nachsicht rechnet das Modell mit dem Kalenderende (`Ruhen.nachsicht_beispiele`). Die Anhörung des Regionalbeirats ist nicht modelliert.
* § 16 Abs 2 Satz 1: Ob ein „strittiger“ Anspruch schon als bestehender gilt, sagt der Text nicht; das Modell setzt einen behaupteten Anspruch voraus (`Ruhen.vorschuss_beispiele`).
* § 17 Abs 2: Ob der Samstag ein „Werktag“ ist, sagt der Text nicht; das Modell zählt Montag bis Freitag ohne Feiertage (`Ruhen.istWerktag`); wer den Samstag mitzählt, kommt in Z 1 zu einem anderen Antragstag.
* § 17 Abs 3: „kann ... ermächtigen“ ist Ermessen. Das Modell gibt nur die Möglichkeit der Ermächtigung als Wertung zurück (`Ruhen.ermaechtigung_beispiele`), nicht die Zuerkennung.

## Befunde

* **Jeder der siebzehn Ruhensgründe lässt den Anspruch für sich allein ruhen (`Ruhen.gruende_einzeln`).**
* **Ausnahmen bei Epidemiegesetz, Nachsicht und internationalem Vertrag (`Ruhen.ausnahmen`, `Ruhen.ein_grund_genuegt`).**
* **Vorschuss und Übergang auf den Bund (`Ruhen.vorschuss_beispiele`, `Ruhen.uebergang_beispiele`, `Ruhen.uebergang_hoechstens`, `Ruhen.gleichstellung`).**
* **Nachsicht bei Auslandsaufenthalt bis drei Monate (`Ruhen.nachsicht_beispiele`, `Ruhen.wuerdig_beispiele`); Neubemessung nach dem Übergang (`Ruhen.neubemessung_beispiele`).**
* **Ruhensbeginn bei Urlaubsersatz und Urlaubsabfindung, Tagesteile (`Ruhen.ruhensbeginn_beispiele`, `Ruhen.tagesteile_beispiele`).**
* **Anspruchsbeginn und Rückwirkung (`Ruhen.werktag_beispiele`, `Ruhen.rueckwirkung_z1`, `Ruhen.rueckwirkung_z2_z3`, `Ruhen.gebuehrt_ab_beispiele`, `Ruhen.gebuehrt_rueckwirkend_beispiele`, `Ruhen.ermaechtigung_beispiele`).**

**Annahmen:** (1) Die Lage eines Tages (welche Tatbestände vorliegen) ist feststehende Eingabe. (2) Feiertage sind Eingabe (`Datum → Bool`). (3) Der Ruhenszeitraum bei Urlaubsersatz beginnt am Tag nach dem Ende. (4) Die Anhörung des Regionalbeirates (Abs 3) ist Verfahren und nicht modelliert.

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 156 Mutanten, 144 gültig, 141 getötet, 3 überlebt, 12 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: ruht (kein Literal) und ruhensbeginnUrlaubsersatz; gezielt von Hand mutiert (all statt any, tail statt der ganzen Liste; Tage von Ende und Folgetag vertauscht, beide gleich, Tag des Endes statt Folgetag, falscher Beginn; urlaubsersatzRuht mit kleiner-gleich statt kleiner): alle getötet. Überlebende (3), alle gleichwertig: vertauschte Argumente von Kleene-Verknüpfungen (beruecksichtigungswuerdig, auslandNachsicht, ermaechtigungMoeglich). Die Kleene-Verknüpfungen der Wertungen sind nach ihrer Tabelle (Grundlagen/Wertung.lean) in beiden Argumenten vertauschbar.

## Nicht modelliert

* @nicht-modelliert art2p16/abs2/satz3: Das Recht auf gerichtliche Durchsetzung verbleibt beim Arbeitnehmer: Zuständigkeitsregel ohne Rechenfolge.
* @nicht-modelliert art2p16/abs5: Verordnungsermächtigung zur Ruhensfrist von 14 Tagen für Wirtschaftszweige: keine Verordnung gelesen, daher keine Regel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17 AlVG | `gruende_einzeln`, `ausnahmen`, `ein_grund_genuegt`, `grund_einzeln_ausland`, `gleichstellung`, `vorschuss_beispiele`

namespace AustrianLawLean.AlVG.Ruhen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 16 Abs 1: die Ruhensgründe -/

/-- Die siebzehn Ruhensgründe des § 16 Abs 1 lit a bis q (in der Reihenfolge des Gesetzes). -/
inductive Ruhensgrund where
  /-- lit a: Bezug von Kranken- oder Wochengeld, Nichtgewährung von Krankengeld nach § 142 Abs 1 ASVG. -/
  | krankengeldWochengeld
  /-- lit b: Bezugsfortzahlung nach dem Ende einer öffentlichen Funktion. -/
  | funktionBezugsfortzahlung
  /-- lit c: Unterbringung in einer Heil- oder Pflegeanstalt, außer nach dem Epidemiegesetz 1950. -/
  | unterbringung
  /-- lit d: Zeitraum, für den Schadenersatz nach § 25 Abs 2 IO gebührt. -/
  | schadenersatzIO
  /-- lit e: Zeitraum, für den Schadenersatz nach § 20d AO gebührt. -/
  | schadenersatzAO
  /-- lit f: Bezug von Entgelt nach § 5 des Entgeltfortzahlungsgesetzes. -/
  | entgeltfortzahlung
  /-- lit g: Aufenthalt im Ausland, soweit nicht Abs 3 oder internationale Verträge anzuwenden sind. -/
  | ausland
  /-- lit h: Präsenz-, Ausbildungs- oder Zivildienst. -/
  | dienst
  /-- lit i: Bezug von Pflegekarenzgeld. -/
  | pflegekarenzgeld
  /-- lit j: Bezug von Weiterbildungsgeld, Bildungsteilzeitgeld oder eines Fachkräftestipendiums. -/
  | weiterbildung
  /-- lit k: Zeitraum, für den Kündigungsentschädigung gebührt. -/
  | kuendigungsentschaedigung
  /-- lit l: Zeitraum, für den eine Ersatzleistung für Urlaubsentgelt, eine Urlaubsersatzleistung nach dem BUAG besteht oder eine Urlaubsabfindung nach dem BUAG gewährt wird. -/
  | urlaubsersatz
  /-- lit m: Bezug von Überbrückungshilfen an ehemalige Bundesbedienstete. -/
  | ueberbrueckungshilfe
  /-- lit n: Bezug von Übergangsgeld nach Altersteilzeit oder Übergangsgeld. -/
  | uebergangsgeld
  /-- lit o: Bezug von Rehabilitationsgeld oder Übergangsgeld aus der Unfallversicherung nach § 199 ASVG. -/
  | rehabilitation
  /-- lit p: Bezug von Umschulungsgeld und Verlust des Anspruchs auf Umschulungsgeld. -/
  | umschulung
  /-- lit q: Bezug von Überbrückungsgeld nach § 13l BUAG. -/
  | ueberbrueckungsgeld
  deriving DecidableEq, Repr

/-- Alle Ruhensgründe in der Reihenfolge des Gesetzes. -/
def Ruhensgrund.alle : List Ruhensgrund :=
  [.krankengeldWochengeld, .funktionBezugsfortzahlung, .unterbringung, .schadenersatzIO, .schadenersatzAO,
   .entgeltfortzahlung, .ausland, .dienst, .pflegekarenzgeld, .weiterbildung, .kuendigungsentschaedigung,
   .urlaubsersatz, .ueberbrueckungshilfe, .uebergangsgeld, .rehabilitation, .umschulung, .ueberbrueckungsgeld]

/-- Die Lage an einem Tag: welche Tatbestände des Abs 1 an diesem Tag vorliegen. Jede Angabe ist eine feststehende Tatsache. -/
structure Lage where
  /-- lit a: Kranken- oder Wochengeld wird bezogen. -/
  krankengeldOderWochengeld : Bool
  /-- lit a: Krankengeld wird nach § 142 Abs 1 ASVG nicht gewährt. -/
  krankengeldNichtGewaehrt : Bool
  /-- lit b: Bezugsfortzahlung nach einer öffentlichen Funktion. -/
  bezugsfortzahlungFunktion : Bool
  /-- lit c: Der Arbeitslose ist in einer Heil- oder Pflegeanstalt untergebracht. -/
  unterbringungAnstalt : Bool
  /-- lit c: Die Unterbringung erfolgt nach dem Epidemiegesetz 1950. -/
  unterbringungEpidemiegesetz : Bool
  /-- lit d: Schadenersatz nach § 25 Abs 2 IO gebührt. -/
  schadenersatzInsolvenzordnung : Bool
  /-- lit e: Schadenersatz nach § 20d AO gebührt. -/
  schadenersatzAusgleichsordnung : Bool
  /-- lit f: Entgelt nach § 5 EFZG wird bezogen. -/
  entgeltfortzahlung : Bool
  /-- lit g: Der Arbeitslose hält sich im Ausland auf. -/
  auslandsaufenthalt : Bool
  /-- lit g: Das Ruhen ist nach Abs 3 nachgesehen. -/
  auslandNachgesehen : Bool
  /-- lit g: Regelungen auf Grund internationaler Verträge sind anzuwenden. -/
  auslandInternationalerVertrag : Bool
  /-- lit h: Präsenz-, Ausbildungs- oder Zivildienst. -/
  dienst : Bool
  /-- lit i: Pflegekarenzgeld wird bezogen. -/
  pflegekarenzgeld : Bool
  /-- lit j: Weiterbildungsgeld, Bildungsteilzeitgeld oder Fachkräftestipendium wird bezogen. -/
  weiterbildungsgeldOderStipendium : Bool
  /-- lit k: Kündigungsentschädigung gebührt für den Tag. -/
  kuendigungsentschaedigung : Bool
  /-- lit l: Ersatzleistung für Urlaubsentgelt, Urlaubsersatzleistung oder Urlaubsabfindung für den Tag (nach Abs 4 bestimmt). -/
  urlaubsersatzleistung : Bool
  /-- lit m: Leistungen für ehemalige Bundesbedienstete werden bezogen. -/
  ueberbrueckungshilfe : Bool
  /-- lit n: Übergangsgeld wird bezogen. -/
  uebergangsgeld : Bool
  /-- lit o: Rehabilitationsgeld oder Übergangsgeld aus der Unfallversicherung wird bezogen. -/
  rehabilitationsgeldOderUnfall : Bool
  /-- lit p: Umschulungsgeld wird bezogen. -/
  umschulungsgeldBezug : Bool
  /-- lit p: Der Anspruch auf Umschulungsgeld ist verloren. -/
  umschulungsgeldVerlust : Bool
  /-- lit q: Überbrückungsgeld nach § 13l BUAG wird bezogen. -/
  ueberbrueckungsgeld : Bool

/-- Die Lage, in der nichts vorliegt. -/
def Lage.keine : Lage :=
  ⟨false, false, false, false, false, false, false, false, false, false, false, false,
   false, false, false, false, false, false, false, false, false, false⟩

/-- Abs 1 lit a bis q: Ob ein bestimmter Ruhensgrund an dem Tag vorliegt. Bei lit c nimmt die Unterbringung nach dem Epidemiegesetz aus,
    bei lit g nehmen die Nachsicht nach Abs 3 und die internationalen Verträge aus, bei lit a und lit p genügt eine der beiden Alternativen.
    @key art2p16/abs1/lita, art2p16/abs1/litb, art2p16/abs1/litc, art2p16/abs1/litd, art2p16/abs1/lite, art2p16/abs1/litf, art2p16/abs1/litg, art2p16/abs1/lith, art2p16/abs1/liti, art2p16/abs1/litj, art2p16/abs1/litk, art2p16/abs1/litl, art2p16/abs1/litm, art2p16/abs1/litn, art2p16/abs1/lito, art2p16/abs1/litp, art2p16/abs1/litq -/
def ruhtGrund (l : Lage) : Ruhensgrund → Bool
  | .krankengeldWochengeld => l.krankengeldOderWochengeld || l.krankengeldNichtGewaehrt
  | .funktionBezugsfortzahlung => l.bezugsfortzahlungFunktion
  | .unterbringung => l.unterbringungAnstalt && !l.unterbringungEpidemiegesetz
  | .schadenersatzIO => l.schadenersatzInsolvenzordnung
  | .schadenersatzAO => l.schadenersatzAusgleichsordnung
  | .entgeltfortzahlung => l.entgeltfortzahlung
  | .ausland => l.auslandsaufenthalt && !l.auslandNachgesehen && !l.auslandInternationalerVertrag
  | .dienst => l.dienst
  | .pflegekarenzgeld => l.pflegekarenzgeld
  | .weiterbildung => l.weiterbildungsgeldOderStipendium
  | .kuendigungsentschaedigung => l.kuendigungsentschaedigung
  | .urlaubsersatz => l.urlaubsersatzleistung
  | .ueberbrueckungshilfe => l.ueberbrueckungshilfe
  | .uebergangsgeld => l.uebergangsgeld
  | .rehabilitation => l.rehabilitationsgeldOderUnfall
  | .umschulung => l.umschulungsgeldBezug || l.umschulungsgeldVerlust
  | .ueberbrueckungsgeld => l.ueberbrueckungsgeld

/-- Abs 1 Satz 1: Der Anspruch auf Arbeitslosengeld ruht an dem Tag, wenn einer der Ruhensgründe vorliegt.
    @key art2p16/abs1/satz1 -/
def ruht (l : Lage) : Bool := Ruhensgrund.alle.any (ruhtGrund l)

/-! ## § 16 Abs 2 und Abs 4: Vorschuss und Übergang des Anspruchs -/

/-- Abs 2 Satz 6: Dem Anspruch auf Kündigungsentschädigung steht der Anspruch auf Schadenersatz nach § 25 Abs 2 IO oder § 20d AO gleich.
    @key art2p16/abs2/satz6 -/
def kuendigungsentschaedigungGleich (kuendigungsentschaedigung schadenersatzIO schadenersatzAO : Bool) : Bool :=
  kuendigungsentschaedigung || schadenersatzIO || schadenersatzAO

/-- Abs 2 Satz 1 und Abs 4 Satz 2 (sinngemäß): Ist der Anspruch strittig oder wird er aus sonstigen Gründen nicht bezahlt, wird das
    Arbeitslosengeld für den Zeitraum als Vorschuss gewährt. Das gilt für die Kündigungsentschädigung ebenso wie für die Ersatzleistung
    für Urlaubsentgelt.
    @key art2p16/abs2/satz1, art2p16/abs4/satz2 -/
def vorschussGewaehrt (anspruch strittig nichtBezahlt : Bool) : Bool :=
  anspruch && (strittig || nichtBezahlt)

/-- Wer an die Stelle des Arbeitgebers tritt: der Arbeitgeber selbst oder, bei beantragtem Insolvenz-Entgelt, der Insolvenz-Entgelt-Fonds. -/
inductive Schuldner where
  | arbeitgeber
  | insolvenzEntgeltFonds
  deriving DecidableEq, Repr

/-- Abs 2 Satz 4: Wird Insolvenz-Entgelt für die Kündigungsentschädigung beantragt, so tritt der Insolvenz-Entgelt-Fonds an die Stelle
    des Arbeitgebers.
    @key art2p16/abs2/satz4 -/
def schuldner (insolvenzEntgeltBeantragt : Bool) : Schuldner :=
  if insolvenzEntgeltBeantragt then .insolvenzEntgeltFonds else .arbeitgeber

/-- Abs 2 Satz 2: Wird der Arbeitgeber von der Gewährung des Vorschusses verständigt, geht der Anspruch auf die fällige Kündigungs-
    entschädigung für denselben Zeitraum in der Höhe des Vorschusses auf den Bund über. Mehr als der Arbeitslose selbst noch fordern
    kann, geht nicht über (RS0115102); ohne Verständigung geht nichts über.
    @key art2p16/abs2/satz2 -/
def uebergangsBetrag (verstaendigt : Bool) (vorschuss faelligeKuendigungsentschaedigung : Nat) : Nat :=
  if verstaendigt then min vorschuss faelligeKuendigungsentschaedigung else 0

/-- Die Forderung, an deren Stelle der Vorschuss gewährt wurde (Abs 2 Satz 1 und Satz 6). -/
inductive Forderung where
  /-- Kündigungsentschädigung. -/
  | kuendigungsentschaedigung
  /-- Schadenersatz nach § 25 Abs 2 IO. -/
  | schadenersatzIO
  /-- Schadenersatz nach § 20d AO. -/
  | schadenersatzAO
  deriving DecidableEq, Repr

/-- Abs 2 Satz 5 und 6: Der Ruhensgrund des Abs 1, auf den bei der Neubemessung Bedacht zu nehmen ist: lit k bei Kündigungsentschädigung, lit d bei
    Schadenersatz nach der IO, lit e bei Schadenersatz nach der AO.
    @key art2p16/abs2/satz5, art2p16/abs2/satz6 -/
def bedachtnahmeGrund : Forderung → Ruhensgrund
  | .kuendigungsentschaedigung => .kuendigungsentschaedigung
  | .schadenersatzIO => .schadenersatzIO
  | .schadenersatzAO => .schadenersatzAO

/-- Abs 2 Satz 5 und 6: Findet der Übergang statt (der Arbeitgeber ist verständigt und es geht ein Betrag über), ist der Anspruch auf Arbeitslosengeld
    unter Bedachtnahme auf den zugehörigen Ruhensgrund neu zu bemessen. Das Ergebnis nennt diesen Grund; sonst `none`. Wie neu bemessen wird, sagt der Text
    nicht und bleibt außerhalb des Modells.
    @key art2p16/abs2/satz5, art2p16/abs2/satz6 -/
def neuBemessenUnterBedachtnahme (verstaendigt : Bool) (vorschuss faelligeForderung : Nat) (f : Forderung) : Option Ruhensgrund :=
  if 0 < uebergangsBetrag verstaendigt vorschuss faelligeForderung then some (bedachtnahmeGrund f) else none

/-- Abs 4 Satz 1: Der Ruhenszeitraum beginnt „mit dem Ende“ des anspruchsbegründenden Beschäftigungsverhältnisses, bei Anspruch auf Kündigungsentschädigung mit dem
    Ende des Zeitraums, für den sie gebührt. Der Text sagt nicht, ob der Tag des Endes schon zählt. Das Ergebnis ist das Paar aus dem frühesten (der
    Tag des Endes) und dem spätesten möglichen Beginn (der Tag danach); `urlaubsersatzRuht` wertet daraus.
    @key art2p16/abs4/satz1 -/
def ruhensbeginnUrlaubsersatz (beschaeftigungsEnde : Datum) (kuendigungsentschaedigungEnde : Option Datum) : Datum × Datum :=
  match kuendigungsentschaedigungEnde with
  | none => (beschaeftigungsEnde, Datum.folgetag beschaeftigungsEnde)
  | some ende => (ende, Datum.folgetag ende)

/-- Ob der Anspruch an einem Tag wegen der Urlaubsersatzleistung ruht (nur vom Beginn nach Abs 4 Satz 1 an): vor dem frühesten Beginn nein, ab dem
    späteren ja, dazwischen (am Tag des Endes selbst) offen. -/
def urlaubsersatzRuht (beginn : Datum × Datum) (tag : Datum) : Wertung :=
  if Datum.lt tag beginn.1 then .nein else if Datum.le beginn.2 tag then .ja else .offen

/-- Abs 4 Satz 3: Wird eine Urlaubsabfindung nach dem BUAG gewährt, beginnt der Ruhenszeitraum mit dem achten Tag, der auf die
    Zahlbarstellung durch die Urlaubs- und Abfertigungskasse folgt.
    @key art2p16/abs4/satz3 -/
def ruhensbeginnUrlaubsabfindung (zahlbarstellung : Datum) : Datum := Datum.plusTage zahlbarstellung 8

/-- Abs 4 Satz 4: Ansprüche auf Tagesteile bleiben außer Betracht: nur die ganzen Tage zählen (Zähler durch Nenner; `none` bei Nenner null).
    @key art2p16/abs4/satz4 -/
def ganzeTage (zaehler nenner : Nat) : Option Nat :=
  if nenner = 0 then none else some (zaehler / nenner)

/-! ## § 16 Abs 3: Nachsicht des Ruhens bei Auslandsaufenthalt -/

/-- Abs 3 Satz 2: berücksichtigungswürdig sind Umstände im Interesse der Beendigung der Arbeitslosigkeit oder auf Grund zwingender
    familiärer Gründe; beides sind Wertungen.
    @key art2p16/abs3/satz2 -/
def beruecksichtigungswuerdig (imInteresseBeendigung zwingendFamiliaer : Wertung) : Wertung :=
  Wertung.oder imInteresseBeendigung zwingendFamiliaer

/-- Abs 3 Satz 1: Auf Antrag ist das Ruhen nach Abs 1 lit g bei berücksichtigungswürdigen Umständen bis zu drei Monate während eines Leistungsanspruchs
    nachzusehen. Gegenstand ist ein Zeitraum von `von` bis `bis`; `bisherNachgesehenTage` sind die Tage, für die in demselben Leistungsanspruch schon das Ruhen
    nachgesehen wurde. Ohne frühere Nachsicht gilt die Grenze von drei Kalendermonaten ab `von`. Mit früherer Nachsicht ist die Gesamtzahl der Tage zu vergleichen:
    drei Monate haben 89 bis 92 Tage, bis 89 Tage ist es sicher gedeckt, über 92 Tage sicher nicht, dazwischen ist es offen.
    @key art2p16/abs3/satz1 -/
def nachsichtImRahmen (bisherNachgesehenTage : Nat) (von bis : Datum) : Wertung :=
  if bisherNachgesehenTage = 0 then Wertung.ofBool (Datum.le bis (Datum.vortag (Datum.plusMonate von 3)))
  else
    let gesamt := bisherNachgesehenTage + (Datum.toTag bis + 1 - Datum.toTag von)
    if gesamt ≤ 89 then .ja else if 92 < gesamt then .nein else .offen

/-- Abs 3 Satz 1: Die Nachsicht setzt den Antrag, berücksichtigungswürdige Umstände und die Einhaltung der Grenze von drei Monaten je Leistungsanspruch voraus. -/
def auslandNachsicht (antrag : Bool) (wuerdig : Wertung) (bisherNachgesehenTage : Nat) (von bis : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool antrag) (Wertung.und wuerdig (nachsichtImRahmen bisherNachgesehenTage von bis))

/-! ## § 17: Beginn des Anspruchs -/

/-- Ob ein Tag ein Werktag ist (Montag bis Freitag und kein Feiertag; `feiertag` ist Eingabe). -/
def istWerktag (feiertag : Datum → Bool) (d : Datum) : Bool := Datum.wochentag d < 5 && !feiertag d

/-- Der erste Werktag ab `d` (einschließlich), innerhalb von höchstens `n` Tagen; sonst `none`. -/
def ersterWerktagAb (feiertag : Datum → Bool) (d : Datum) : Nat → Option Datum
  | 0 => none
  | n + 1 => if istWerktag feiertag d then some d else ersterWerktagAb feiertag (Datum.folgetag d) n

/-- Ob die Antragstellung am ersten Werktag ab `ab` erfolgt. -/
def antragAmErstenWerktag (feiertag : Datum → Bool) (ab antrag : Datum) : Bool :=
  decide (ersterWerktagAb feiertag ab 31 = some antrag)

/-- Die Gründe des Abs 2, aus denen die rechtzeitige Antragstellung nicht möglich war. -/
inductive Hinderung where
  /-- Z 1: Der Beginn der Arbeitslosigkeit fällt auf einen Samstag, Sonntag oder gesetzlichen Feiertag. -/
  | wochenendeFeiertag
  /-- Z 2: Die regionale Geschäftsstelle war wegen höherer Gewalt nicht erreichbar oder geschlossen. -/
  | hoehereGewalt
  /-- Z 3: Ein Lehrling erlangt von der Beendigung des Lehrverhältnisses erst bei der Rückkehr von der Berufsschule Kenntnis. -/
  | lehrling
  deriving DecidableEq, Repr

/-- Abs 2: Ob die rückwirkende Gewährung möglich ist: Bei Z 1 beginnt die Hinderung mit dem Beginn der Arbeitslosigkeit (`beginn`, ein
    arbeitsfreier Tag) und endet mit dem ersten Werktag; bei Z 2 und Z 3 endet sie am Tag `hinderungsEnde`. Die Antragstellung muss am ersten
    darauffolgenden Werktag erfolgen.
    @key art2p17/abs2/satz1, art2p17/abs2/z1, art2p17/abs2/z2, art2p17/abs2/z3, art2p17/abs2/s1 -/
def rueckwirkungMoeglich (feiertag : Datum → Bool) (grund : Hinderung) (beginn hinderungsEnde antrag : Datum) : Bool :=
  match grund with
  | .wochenendeFeiertag => !istWerktag feiertag beginn && antragAmErstenWerktag feiertag beginn antrag
  | .hoehereGewalt => antragAmErstenWerktag feiertag (Datum.folgetag hinderungsEnde) antrag
  | .lehrling => antragAmErstenWerktag feiertag (Datum.folgetag hinderungsEnde) antrag

/-- Abs 1: Das Arbeitslosengeld gebührt frühestens ab Antragstellung, wenn die Voraussetzungen erfüllt sind und der Anspruch nicht ruht.
    @key art2p17/abs1 -/
def gebuehrtAb (voraussetzungen ruht : Bool) (antrag tag : Datum) : Bool :=
  voraussetzungen && !ruht && Datum.le antrag tag

/-- Abs 2: Rückwirkend gebührt es für die Tage von `beginn` bis zum Tag vor der Antragstellung, wenn die Rückwirkung möglich ist
    (und die übrigen Voraussetzungen erfüllt sind und der Anspruch nicht ruht).
    @key art2p17/abs2/satz1 -/
def gebuehrtRueckwirkend (feiertag : Datum → Bool) (voraussetzungen ruht : Bool) (grund : Hinderung)
    (beginn hinderungsEnde antrag tag : Datum) : Bool :=
  voraussetzungen && !ruht && rueckwirkungMoeglich feiertag grund beginn hinderungsEnde antrag
    && Datum.le beginn tag && Datum.lt tag antrag

/-- Abs 3: Eine Ermächtigung zur Zuerkennung ab einem früheren Zeitpunkt kommt nur in Betracht, wenn die Unterlassung auf einem Fehler
    der Behörde beruht, der Amtshaftungsfolgen auslösen kann (Wertung), und wenn dies zweckmäßig und erfolgversprechend ist (Wertung).
    Das Ergebnis ist die Möglichkeit der Ermächtigung (Ermessen), nicht ein Anspruch.
    @key art2p17/abs3 -/
def ermaechtigungMoeglich (behoerdenfehler zweckmaessig : Wertung) : Wertung :=
  Wertung.und behoerdenfehler zweckmaessig

/-! ## Beispiele und Sätze -/

/-- Befund: Die Suche nach dem ersten Werktag reicht 31 Tage: Liegen alle Tage vor dem 1. 2. 2027 auf Feiertagen, ist vom 2. 1. aus (der 1. 2. ist der 31. Tag) der Antrag am 1. 2. noch am ersten Werktag,
    vom 1. 1. aus (der 1. 2. ist der 32. Tag) nicht mehr. -/
theorem suchbereich :
    antragAmErstenWerktag (fun d => Datum.lt d ⟨2027, 2, 1⟩) ⟨2027, 1, 2⟩ ⟨2027, 2, 1⟩ = true ∧
    antragAmErstenWerktag (fun d => Datum.lt d ⟨2027, 2, 1⟩) ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = false := by
  decide +kernel

/-- Befund: Ohne Tatbestand ruht nichts, und jeder der siebzehn Gründe lässt den Anspruch für sich allein ruhen. -/
theorem gruende_einzeln :
    ruht Lage.keine = false ∧
    ruht { Lage.keine with krankengeldOderWochengeld := true } = true ∧
    ruht { Lage.keine with krankengeldNichtGewaehrt := true } = true ∧
    ruht { Lage.keine with bezugsfortzahlungFunktion := true } = true ∧
    ruht { Lage.keine with unterbringungAnstalt := true } = true ∧
    ruht { Lage.keine with schadenersatzInsolvenzordnung := true } = true ∧
    ruht { Lage.keine with schadenersatzAusgleichsordnung := true } = true ∧
    ruht { Lage.keine with entgeltfortzahlung := true } = true ∧
    ruht { Lage.keine with auslandsaufenthalt := true } = true ∧
    ruht { Lage.keine with dienst := true } = true ∧
    ruht { Lage.keine with pflegekarenzgeld := true } = true ∧
    ruht { Lage.keine with weiterbildungsgeldOderStipendium := true } = true ∧
    ruht { Lage.keine with kuendigungsentschaedigung := true } = true ∧
    ruht { Lage.keine with urlaubsersatzleistung := true } = true ∧
    ruht { Lage.keine with ueberbrueckungshilfe := true } = true ∧
    ruht { Lage.keine with uebergangsgeld := true } = true ∧
    ruht { Lage.keine with rehabilitationsgeldOderUnfall := true } = true ∧
    ruht { Lage.keine with umschulungsgeldBezug := true } = true ∧
    ruht { Lage.keine with umschulungsgeldVerlust := true } = true ∧
    ruht { Lage.keine with ueberbrueckungsgeld := true } = true := by
  decide

/-- Befund: Die Ausnahmen der lit c und lit g: Unterbringung nach dem Epidemiegesetz, Nachsicht nach Abs 3 und internationale Verträge
    lassen das Ruhen entfallen; die bloßen Ausnahmen ohne Tatbestand ruhen nichts. -/
theorem ausnahmen :
    ruht { Lage.keine with unterbringungAnstalt := true, unterbringungEpidemiegesetz := true } = false ∧
    ruht { Lage.keine with unterbringungEpidemiegesetz := true } = false ∧
    ruht { Lage.keine with auslandsaufenthalt := true, auslandNachgesehen := true } = false ∧
    ruht { Lage.keine with auslandsaufenthalt := true, auslandInternationalerVertrag := true } = false ∧
    ruht { Lage.keine with auslandsaufenthalt := true, auslandNachgesehen := true, auslandInternationalerVertrag := true } = false ∧
    ruht { Lage.keine with auslandNachgesehen := true } = false ∧
    ruht { Lage.keine with auslandInternationalerVertrag := true } = false ∧
    ruht { Lage.keine with auslandsaufenthalt := true, unterbringungEpidemiegesetz := true } = true := by
  decide

/-- Befund: Ein Ruhensgrund genügt auch dann, wenn andere durch Ausnahmen entfallen. -/
theorem ein_grund_genuegt :
    ruht { Lage.keine with auslandsaufenthalt := true, auslandNachgesehen := true, dienst := true } = true := by
  decide

/-- Befund: Jeder Grund wirkt einzeln (Ruhensgrund für Ruhensgrund an derselben Lage). -/
theorem grund_einzeln_ausland :
    ruhtGrund { Lage.keine with auslandsaufenthalt := true } .ausland = true ∧
    ruhtGrund { Lage.keine with auslandsaufenthalt := true } .dienst = false := by
  decide

/-- Befund: Zu Abs 2 Satz 6: Schadenersatz nach IO oder AO steht der Kündigungsentschädigung gleich. -/
theorem gleichstellung :
    kuendigungsentschaedigungGleich false false false = false ∧
    kuendigungsentschaedigungGleich true false false = true ∧
    kuendigungsentschaedigungGleich false true false = true ∧
    kuendigungsentschaedigungGleich false false true = true := by
  decide

/-- Befund: Der Vorschuss nach Abs 2 und Abs 4 Satz 2: nur bei bestehendem Anspruch und nur, wenn er strittig ist oder nicht bezahlt wird. -/
theorem vorschuss_beispiele :
    vorschussGewaehrt true true false = true ∧
    vorschussGewaehrt true false true = true ∧
    vorschussGewaehrt true false false = false ∧
    vorschussGewaehrt false true true = false := by
  decide

/-- Befund: Der Übergang nach Abs 2 Satz 2 und 4. -/
theorem uebergang_beispiele :
    uebergangsBetrag true 500 800 = 500 ∧
    uebergangsBetrag true 500 300 = 300 ∧
    uebergangsBetrag false 500 800 = 0 ∧
    schuldner false = .arbeitgeber ∧
    schuldner true = .insolvenzEntgeltFonds := by
  decide

/-- Befund: Mehr als der Vorschuss und mehr als der noch bestehende Anspruch geht nie über. -/
theorem uebergang_hoechstens (v : Bool) (vorschuss faellig : Nat) :
    uebergangsBetrag v vorschuss faellig ≤ vorschuss ∧ uebergangsBetrag v vorschuss faellig ≤ faellig := by
  unfold uebergangsBetrag
  split <;> omega

/-- Befund: Die Nachsicht bei Auslandsaufenthalt (Abs 3): nur mit Antrag, nur bei Würdigkeit, nur bis zum Ende der drei Monate. Frühere Nachsichten im selben
    Leistungsanspruch zählen mit: 30 frühere Tage und 59 neue sind sicher gedeckt (89), 60 neue sind offen (90), 63 neue sicher zu viel (93). -/
theorem nachsicht_beispiele :
    auslandNachsicht true .ja 0 ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ = .ja ∧
    auslandNachsicht true .ja 0 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = .nein ∧
    auslandNachsicht false .ja 0 ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ = .nein ∧
    auslandNachsicht true .nein 0 ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ = .nein ∧
    auslandNachsicht true .offen 0 ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ = .offen ∧
    auslandNachsicht true .offen 0 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = .nein ∧
    auslandNachsicht true .ja 30 ⟨2026, 3, 1⟩ ⟨2026, 4, 28⟩ = .ja ∧
    auslandNachsicht true .ja 30 ⟨2026, 3, 1⟩ ⟨2026, 4, 29⟩ = .offen ∧
    auslandNachsicht true .ja 30 ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ = .offen ∧
    auslandNachsicht true .ja 30 ⟨2026, 3, 1⟩ ⟨2026, 5, 2⟩ = .nein ∧
    auslandNachsicht true .ja 92 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .nein ∧
    auslandNachsicht true .ja 88 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    auslandNachsicht true .ja 89 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧
    auslandNachsicht true .nein 30 ⟨2026, 3, 1⟩ ⟨2026, 4, 28⟩ = .nein := by
  decide +kernel

/-- Befund: Berücksichtigungswürdig ist, was eines der beiden Merkmale erfüllt; ein feststehendes Ja schlägt offen. -/
theorem wuerdig_beispiele :
    beruecksichtigungswuerdig .ja .offen = .ja ∧
    beruecksichtigungswuerdig .nein .nein = .nein ∧
    beruecksichtigungswuerdig .nein .offen = .offen ∧
    beruecksichtigungswuerdig .offen .ja = .ja := by
  decide

/-- Befund: Ruhensbeginn bei Urlaubsersatz (Abs 4): frühestens am Tag des Endes, spätestens am Tag danach; mit Kündigungsentschädigung gilt deren Ende. Am Tag
    des Endes selbst ist offen, ob der Anspruch ruht. Bei der Urlaubsabfindung beginnt der Ruhenszeitraum am achten Tag nach der Zahlbarstellung. -/
theorem ruhensbeginn_beispiele :
    ruhensbeginnUrlaubsersatz ⟨2026, 3, 31⟩ none = (⟨2026, 3, 31⟩, ⟨2026, 4, 1⟩) ∧
    ruhensbeginnUrlaubsersatz ⟨2026, 3, 31⟩ (some ⟨2026, 5, 15⟩) = (⟨2026, 5, 15⟩, ⟨2026, 5, 16⟩) ∧
    urlaubsersatzRuht (ruhensbeginnUrlaubsersatz ⟨2026, 3, 31⟩ none) ⟨2026, 3, 30⟩ = .nein ∧
    urlaubsersatzRuht (ruhensbeginnUrlaubsersatz ⟨2026, 3, 31⟩ none) ⟨2026, 3, 31⟩ = .offen ∧
    urlaubsersatzRuht (ruhensbeginnUrlaubsersatz ⟨2026, 3, 31⟩ none) ⟨2026, 4, 1⟩ = .ja ∧
    urlaubsersatzRuht (ruhensbeginnUrlaubsersatz ⟨2026, 3, 31⟩ (some ⟨2026, 5, 15⟩)) ⟨2026, 4, 1⟩ = .nein ∧
    urlaubsersatzRuht (ruhensbeginnUrlaubsersatz ⟨2026, 3, 31⟩ (some ⟨2026, 5, 15⟩)) ⟨2026, 5, 15⟩ = .offen ∧
    urlaubsersatzRuht (ruhensbeginnUrlaubsersatz ⟨2026, 3, 31⟩ (some ⟨2026, 5, 15⟩)) ⟨2026, 5, 16⟩ = .ja ∧
    ruhensbeginnUrlaubsabfindung ⟨2026, 3, 1⟩ = ⟨2026, 3, 9⟩ ∧
    ruhensbeginnUrlaubsabfindung ⟨2026, 3, 25⟩ = ⟨2026, 4, 2⟩ := by
  decide +kernel

/-- Befund: Bei Neubemessung nach dem Übergang ist auf den Ruhensgrund der Forderung Bedacht zu nehmen: lit k, lit d oder lit e; ohne Übergang (nicht
    verständigt oder nichts gehe über) gibt es keine Neubemessung. -/
theorem neubemessung_beispiele :
    neuBemessenUnterBedachtnahme true 1000 5000 .kuendigungsentschaedigung = some .kuendigungsentschaedigung ∧
    neuBemessenUnterBedachtnahme true 1000 5000 .schadenersatzIO = some .schadenersatzIO ∧
    neuBemessenUnterBedachtnahme true 1000 5000 .schadenersatzAO = some .schadenersatzAO ∧
    neuBemessenUnterBedachtnahme false 1000 5000 .schadenersatzAO = none ∧
    neuBemessenUnterBedachtnahme true 0 5000 .schadenersatzAO = none ∧
    neuBemessenUnterBedachtnahme true 1 5000 .kuendigungsentschaedigung = some .kuendigungsentschaedigung ∧
    neuBemessenUnterBedachtnahme true 1000 0 .kuendigungsentschaedigung = none := by
  decide

/-- Befund: Tagesteile bleiben außer Betracht (Abs 4 Satz 4). -/
theorem tagesteile_beispiele :
    ganzeTage 7 2 = some 3 ∧ ganzeTage 6 2 = some 3 ∧ ganzeTage 1 2 = some 0 ∧ ganzeTage 5 0 = none := by
  decide

/-- Befund: Werktage (Montag bis Freitag ohne Feiertage): der 4. 12. 2026 ist ein Freitag, der 5. und 6. 12. sind Wochenende, der 25. 12. 2026
    (Freitag) ist als Feiertag kein Werktag. -/
theorem werktag_beispiele :
    istWerktag (fun d => decide (d = ⟨2026, 12, 25⟩)) ⟨2026, 12, 4⟩ = true ∧
    istWerktag (fun d => decide (d = ⟨2026, 12, 25⟩)) ⟨2026, 12, 5⟩ = false ∧
    istWerktag (fun d => decide (d = ⟨2026, 12, 25⟩)) ⟨2026, 12, 6⟩ = false ∧
    istWerktag (fun d => decide (d = ⟨2026, 12, 25⟩)) ⟨2026, 12, 7⟩ = true ∧
    istWerktag (fun d => decide (d = ⟨2026, 12, 25⟩)) ⟨2026, 12, 25⟩ = false ∧
    ersterWerktagAb (fun d => decide (d = ⟨2026, 12, 25⟩)) ⟨2026, 12, 25⟩ 31 = some ⟨2026, 12, 28⟩ ∧
    ersterWerktagAb (fun d => decide (d = ⟨2026, 12, 25⟩)) ⟨2026, 12, 25⟩ 3 = none ∧
    ersterWerktagAb (fun d => decide (d = ⟨2026, 12, 25⟩)) ⟨2026, 12, 25⟩ 4 = some ⟨2026, 12, 28⟩ := by
  decide +kernel

/-- Befund: Rückwirkung bei Beginn am Wochenende oder Feiertag (Z 1): Antrag am nächsten Werktag. -/
theorem rueckwirkung_z1 :
    rueckwirkungMoeglich (fun d => decide (d = ⟨2026, 12, 25⟩)) .wochenendeFeiertag ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ = true ∧
    rueckwirkungMoeglich (fun d => decide (d = ⟨2026, 12, 25⟩)) .wochenendeFeiertag ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ ⟨2026, 12, 8⟩ = false ∧
    rueckwirkungMoeglich (fun d => decide (d = ⟨2026, 12, 25⟩)) .wochenendeFeiertag ⟨2026, 12, 4⟩ ⟨2026, 12, 4⟩ ⟨2026, 12, 7⟩ = false ∧
    rueckwirkungMoeglich (fun d => decide (d = ⟨2026, 12, 25⟩)) .wochenendeFeiertag ⟨2026, 12, 25⟩ ⟨2026, 12, 25⟩ ⟨2026, 12, 28⟩ = true ∧
    rueckwirkungMoeglich (fun d => decide (d = ⟨2026, 12, 25⟩)) .wochenendeFeiertag ⟨2026, 12, 25⟩ ⟨2026, 12, 25⟩ ⟨2026, 12, 26⟩ = false := by
  decide +kernel

/-- Befund: Rückwirkung bei höherer Gewalt und beim Lehrling (Z 2 und Z 3): Antrag am ersten Werktag nach der Hinderung. -/
theorem rueckwirkung_z2_z3 :
    rueckwirkungMoeglich (fun _ => false) .hoehereGewalt ⟨2026, 12, 1⟩ ⟨2026, 12, 3⟩ ⟨2026, 12, 4⟩ = true ∧
    rueckwirkungMoeglich (fun _ => false) .hoehereGewalt ⟨2026, 12, 1⟩ ⟨2026, 12, 3⟩ ⟨2026, 12, 7⟩ = false ∧
    rueckwirkungMoeglich (fun _ => false) .hoehereGewalt ⟨2026, 12, 1⟩ ⟨2026, 12, 4⟩ ⟨2026, 12, 7⟩ = true ∧
    rueckwirkungMoeglich (fun _ => false) .lehrling ⟨2026, 12, 1⟩ ⟨2026, 12, 3⟩ ⟨2026, 12, 4⟩ = true ∧
    rueckwirkungMoeglich (fun _ => false) .lehrling ⟨2026, 12, 1⟩ ⟨2026, 12, 3⟩ ⟨2026, 12, 7⟩ = false ∧
    rueckwirkungMoeglich (fun _ => false) .lehrling ⟨2026, 12, 1⟩ ⟨2026, 12, 4⟩ ⟨2026, 12, 7⟩ = true ∧
    rueckwirkungMoeglich (fun _ => false) .lehrling ⟨2026, 12, 1⟩ ⟨2026, 12, 4⟩ ⟨2026, 12, 4⟩ = false := by
  decide +kernel

/-- Befund: Beginn des Anspruchs (Abs 1): nicht vor der Antragstellung, nicht bei Ruhen, nicht ohne Voraussetzungen. -/
theorem gebuehrt_ab_beispiele :
    gebuehrtAb true false ⟨2026, 12, 7⟩ ⟨2026, 12, 7⟩ = true ∧
    gebuehrtAb true false ⟨2026, 12, 7⟩ ⟨2026, 12, 6⟩ = false ∧
    gebuehrtAb true true ⟨2026, 12, 7⟩ ⟨2026, 12, 8⟩ = false ∧
    gebuehrtAb false false ⟨2026, 12, 7⟩ ⟨2026, 12, 8⟩ = false := by
  decide +kernel

/-- Befund: Rückwirkend gebührt es nur für die Tage von Beginn bis zum Tag vor dem Antrag. -/
theorem gebuehrt_rueckwirkend_beispiele :
    gebuehrtRueckwirkend (fun _ => false) true false .wochenendeFeiertag ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ ⟨2026, 12, 5⟩ = true ∧
    gebuehrtRueckwirkend (fun _ => false) true false .wochenendeFeiertag ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ ⟨2026, 12, 6⟩ = true ∧
    gebuehrtRueckwirkend (fun _ => false) true false .wochenendeFeiertag ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ ⟨2026, 12, 7⟩ = false ∧
    gebuehrtRueckwirkend (fun _ => false) true false .wochenendeFeiertag ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ ⟨2026, 12, 4⟩ = false ∧
    gebuehrtRueckwirkend (fun _ => false) false false .wochenendeFeiertag ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ ⟨2026, 12, 5⟩ = false ∧
    gebuehrtRueckwirkend (fun _ => false) true true .wochenendeFeiertag ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ ⟨2026, 12, 5⟩ = false := by
  decide +kernel

/-- Befund: Die Ermächtigung nach Abs 3 verlangt beides; fehlt eines, gibt es sie nicht, auch wenn das andere offen ist. -/
theorem ermaechtigung_beispiele :
    ermaechtigungMoeglich .ja .ja = .ja ∧
    ermaechtigungMoeglich .ja .nein = .nein ∧
    ermaechtigungMoeglich .nein .offen = .nein ∧
    ermaechtigungMoeglich .ja .offen = .offen := by
  decide

end AustrianLawLean.AlVG.Ruhen
