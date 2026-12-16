import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.BilanzAnsatzInhalt
import AustrianLawLean.UGB.JahresabschlussGliederung

/-!
# Eigenkapital, Gewinn- und Verlustrechnung, Steuern und Ausschüttungssperre (§§ 229, 231, 232, 234, 235 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 229 (`NOR40181522`), § 231 (`NOR40167658`), § 232 (`NOR40167659`), § 234 (`NOR40167661`), § 235 (`NOR40178733`).

Zitate:
* **§ 229 UGB:**
  * § 229 Abs 1 Satz 1: „Beim eingeforderten Nennkapital sind auch der Betrag der übernommenen Einlagen ( … Nennkapital … ) und das einbezahlte Nennkapital anzugeben.“
  * § 229 Abs 1 Satz 2: „Gesellschaften, die eine Gründungsprivilegierung in Anspruch nehmen (§ 10b GmbHG), haben zusätzlich jenen Betrag auszuweisen, den die Gesellschafter nach § 10b Abs. 4 GmbHG nicht zu leisten verpflichtet sind.“
  * § 229 Abs 1 Satz 3: „Der eingeforderte, aber noch nicht eingezahlte Betrag ist unter den Forderungen gesondert auszuweisen und entsprechend zu bezeichnen.“
  * § 229 Abs 1a Satz 1: „Der Nennbetrag oder, falls ein solcher nicht vorhanden ist, der rechnerische Wert von erworbenen eigenen Anteilen ist offen vom Nennkapital abzuziehen.“
  * § 229 Abs 1a Satz 2: „Der Unterschiedsbetrag zwischen dem Nennbetrag oder dem rechnerischen Wert dieser Anteile und ihren Anschaffungskosten ist mit den nicht gebundenen Kapitalrücklagen und den freien Gewinnrücklagen (§ 224 Abs. 3 A II Z 2 und III Z 3) zu verrechnen.“
  * § 229 Abs 1a Satz 3: „Aufwendungen, die Anschaffungsnebenkosten sind, sind Aufwand des Geschäftsjahrs.“
  * § 229 Abs 1a Satz 4: „In die gebundenen Rücklagen ist ein Betrag einzustellen, der dem Nennbetrag beziehungsweise dem rechnerischen Wert der erworbenen eigenen Anteile entspricht.“
  * § 229 Abs 1a Satz 5: „§ 192 Abs. 5 AktG ist anzuwenden.“
  * § 229 Abs 1b Satz 1: „Nach der Veräußerung der eigenen Anteile entfällt der Abzug nach Abs. 1a erster Satz.“
  * § 229 Abs 1b Satz 2: „Ein den Nennbetrag oder den rechnerischen Wert übersteigender Differenzbetrag aus dem Veräußerungserlös ist bis zur Höhe des mit den frei verfügbaren Rücklagen nach Abs. 1a zweiter Satz verrechneten Betrags in die jeweiligen Rücklagen einzustellen.“
  * § 229 Abs 1b Satz 3: „Ein darüber hinausgehender Differenzbetrag ist in die Kapitalrücklage gemäß Abs. 2 Z 1 einzustellen.“
  * § 229 Abs 1b Satz 4: „Die Nebenkosten der Veräußerung sind Aufwand des Geschäftsjahrs.“
  * § 229 Abs 1b Satz 5: „Die Rücklage nach Abs. 1a vierter Satz ist aufzulösen.“
  * § 229 Abs 2 Satz 1: „Als Kapitalrücklage sind auszuweisen:“
  * § 229 Abs 2 Z 1: „der Betrag, der bei der ersten oder einer späteren Ausgabe von Anteilen für einen höheren Betrag als den Nennbetrag oder den dem anteiligen Betrag des Grundkapitals entsprechenden Betrag über diesen hinaus erzielt wird;“
  * § 229 Abs 2 Z 2: „der Betrag, der bei der Ausgabe von Schuldverschreibungen für Wandlungsrechte und Optionsrechte zum Erwerb von Anteilen erzielt wird;“
  * § 229 Abs 2 Z 3: „der Betrag von Zuzahlungen, die Gesellschafter gegen Gewährung eines Vorzugs für ihre Anteile leisten;“
  * § 229 Abs 2 Z 4: „die Beträge, die bei der Kapitalherabsetzung gemäß den §§ 185, 192 Abs. 5 AktG und § 59 GmbHG zu binden sind;“
  * § 229 Abs 2 Z 5: „der Betrag von sonstigen Zuzahlungen, die durch gesellschaftsrechtliche Verbindungen veranlaßt sind.“
  * § 229 Abs 3: „Als Gewinnrücklagen dürfen nur Beträge ausgewiesen werden, die im Geschäftsjahr oder in einem früheren Geschäftsjahr aus dem Jahresüberschuß gebildet worden sind.“
  * § 229 Abs 4: „Aktiengesellschaften und große Gesellschaften mit beschränkter Haftung (§ 221 Abs. 3) haben gemäß den folgenden Abs. 5 bis 7 gebundene Rücklagen auszuweisen, die aus der gebundenen Kapitalrücklage und der gesetzlichen Rücklage bestehen.“
  * § 229 Abs 5 Satz 1: „In die gebundene Kapitalrücklage sind die in Abs. 2 Z 1 bis 4 genannten Beträge einzustellen.“
  * § 229 Abs 5 Satz 2: „Der Gesamtbetrag der gebundenen Teile der Kapitalrücklage ist in dieser gesondert auszuweisen.“
  * § 229 Abs 6: „In die gesetzliche Rücklage ist ein Betrag einzustellen, der mindestens dem zwanzigsten Teil des um einen Verlustvortrag geminderten Jahresüberschusses entspricht, bis der Betrag der gebundenen Rücklagen insgesamt den zehnten oder den in der Satzung bestimmten höheren Teil des Nennkapitals erreicht hat.“
  * § 229 Abs 7 Satz 1: „Die gebundenen Rücklagen dürfen nur zum Ausgleich eines ansonsten auszuweisenden Bilanzverlustes aufgelöst werden.“
  * § 229 Abs 7 Satz 2: „Der Verwendung der gesetzlichen Rücklage steht nicht entgegen, dass freie, zum Ausgleich von Wertminderungen und zur Deckung von sonstigen Verlusten bestimmte Rücklagen vorhanden sind.“
* **§ 231 UGB:**
  * § 231 Abs 1 Satz 1: „Die Gewinn- und Verlustrechnung ist in Staffelform nach dem Gesamtkostenverfahren oder dem Umsatzkostenverfahren aufzustellen.“
  * § 231 Abs 1 Satz 2: „In ihr sind unbeschadet einer weiteren Gliederung die nachstehend bezeichneten Posten in der angegebenen Reihenfolge gesondert auszuweisen, sofern nicht eine abweichende Gliederung vorgeschrieben ist.“
  * § 231 Abs 2 Satz 1: „Bei Anwendung des Gesamtkostenverfahrens sind auszuweisen:“
  * § 231 Abs 2 Z 1: „Umsatzerlöse;“
  * § 231 Abs 2 Z 2: „Veränderung des Bestands an fertigen und unfertigen Erzeugnissen sowie an noch nicht abrechenbaren Leistungen;“
  * § 231 Abs 2 Z 3: „andere aktivierte Eigenleistungen;“
  * § 231 Abs 2 Z 4 Satz 1: „sonstige betriebliche Erträge, wobei Gesellschaften, die nicht klein sind, folgende Beträge aufgliedern müssen::“
  * § 231 Abs 2 Z 4 lit a: „Erträge aus dem Abgang vom und der Zuschreibung zum Anlagevermögen mit Ausnahme der Finanzanlagen;“
  * § 231 Abs 2 Z 4 lit b: „Erträge aus der Auflösung von Rückstellungen,“
  * § 231 Abs 2 Z 4 lit c: „übrige;“
  * § 231 Abs 2 Z 5 Satz 1: „Aufwendungen für Material und sonstige bezogene Herstellungsleistungen:“
  * § 231 Abs 2 Z 5 lit a: „Materialaufwand,“
  * § 231 Abs 2 Z 5 lit b: „Aufwendungen für bezogene Leistungen;“
  * § 231 Abs 2 Z 6 Satz 1: „Personalaufwand:“
  * § 231 Abs 2 Z 6 lit a: „Löhne und Gehälter, wobei Gesellschaften, die nicht klein sind, Löhne und Gehälter getrennt voneinander ausweisen müssen;“
  * § 231 Abs 2 Z 6 lit b Satz 1: „soziale Aufwendungen, davon Aufwendungen für Altersversorgung, wobei Gesellschaften, die nicht klein sind, folgende Beträge zusätzlich gesondert ausweisen müssen:“
  * § 231 Abs 2 Z 6 lit b lit aa: „Aufwendungen für Abfertigungen und Leistungen an betriebliche Mitarbeitervorsorgekassen;“
  * § 231 Abs 2 Z 6 lit b lit bb: „Aufwendungen für gesetzlich vorgeschriebene Sozialabgaben sowie vom Entgelt abhängige Abgaben und Pflichtbeiträge;“
  * § 231 Abs 2 Z 7 Satz 1: „Abschreibungen:“
  * § 231 Abs 2 Z 7 lit a: „auf immaterielle Gegenstände des Anlagevermögens und Sachanlagen,“
  * § 231 Abs 2 Z 7 lit b: „auf Gegenstände des Umlaufvermögens, soweit diese die im Unternehmen üblichen Abschreibungen überschreiten;“
  * § 231 Abs 2 Z 8: „sonstige betriebliche Aufwendungen, wobei Gesellschaften, die nicht klein sind, Steuern, soweit sie nicht unter Z 18 fallen, gesondert ausweisen müssen;“
  * § 231 Abs 2 Z 9: „Zwischensumme aus Z 1 bis 8;“
  * § 231 Abs 2 Z 10: „Erträge aus Beteiligungen, davon aus verbundenen Unternehmen;“
  * § 231 Abs 2 Z 11: „Erträge aus anderen Wertpapieren und Ausleihungen des Finanzanlagevermögens, davon aus verbundenen Unternehmen;“
  * § 231 Abs 2 Z 12: „sonstige Zinsen und ähnliche Erträge, davon aus verbundenen Unternehmen;“
  * § 231 Abs 2 Z 13: „Erträge aus dem Abgang von und der Zuschreibung zu Finanzanlagen und Wertpapieren des Umlaufvermögens;“
  * § 231 Abs 2 Z 14 Satz 1: „Aufwendungen aus Finanzanlagen und aus Wertpapieren des Umlaufvermögens, davon haben Gesellschaften, die nicht klein sind, gesondert auszuweisen:“
  * § 231 Abs 2 Z 14 lit a: „Abschreibungen“
  * § 231 Abs 2 Z 14 lit b: „Aufwendungen aus verbundenen Unternehmen;“
  * § 231 Abs 2 Z 15: „Zinsen und ähnliche Aufwendungen, davon betreffend verbundene Unternehmen;“
  * § 231 Abs 2 Z 16: „Zwischensumme aus Z 10 bis 15;“
  * § 231 Abs 2 Z 17: „Ergebnis vor Steuern (Zwischensumme aus Z 9 und Z 16);“
  * § 231 Abs 2 Z 18: „Steuern vom Einkommen und vom Ertrag;“
  * § 231 Abs 2 Z 19: „Ergebnis nach Steuern;“
  * § 231 Abs 2 Z 20: „sonstige Steuern, soweit nicht unter den Posten 1 bis 19 enthalten;“
  * § 231 Abs 2 Z 21: „Jahresüberschuss/Jahresfehlbetrag;“
  * § 231 Abs 2 Z 22: „Auflösung von Kapitalrücklagen;“
  * § 231 Abs 2 Z 23: „Auflösung von Gewinnrücklagen;“
  * § 231 Abs 2 Z 24: „Zuweisung zu Gewinnrücklagen;“
  * § 231 Abs 2 Z 25: „Gewinnvortrag/Verlustvortrag aus dem Vorjahr;“
  * § 231 Abs 2 Z 26: „Bilanzgewinn (Bilanzverlust).“
  * § 231 Abs 2 Z 27 Satz 1: „bis 29.“
  * § 231 Abs 3 Satz 1: „Bei Anwendung des Umsatzkostenverfahrens sind auszuweisen:“
  * § 231 Abs 3 Z 1: „Umsatzerlöse;“
  * § 231 Abs 3 Z 2: „Herstellungskosten der zur Erzielung der Umsatzerlöse erbrachten Leistungen;“
  * § 231 Abs 3 Z 3: „Bruttoergebnis vom Umsatz;“
  * § 231 Abs 3 Z 4: „Vertriebskosten;“
  * § 231 Abs 3 Z 5: „allgemeine Verwaltungskosten;“
  * § 231 Abs 3 Z 6 Satz 1: „sonstige betriebliche Erträge, wobei Gesellschaften, die nicht klein sind, folgende Beträge aufgliedern müssen:“
  * § 231 Abs 3 Z 6 lit a: „Erträge aus dem Abgang vom und der Zuschreibung zum Anlagevermögen mit Ausnahme der Finanzanlagen,“
  * § 231 Abs 3 Z 6 lit b: „Erträge aus der Auflösung von Rückstellungen,“
  * § 231 Abs 3 Z 6 lit c: „übrige;“
  * § 231 Abs 3 Z 7: „sonstige betriebliche Aufwendungen;“
  * § 231 Abs 3 Z 8: „Zwischensumme aus Z 1 bis 7;“
  * § 231 Abs 3 Z 9: „Erträge aus Beteiligungen, davon aus verbundenen Unternehmen;“
  * § 231 Abs 3 Z 10: „Erträge aus anderen Wertpapieren und Ausleihungen des Finanzanlagevermögens, davon aus verbundenen Unternehmen;“
  * § 231 Abs 3 Z 11: „sonstige Zinsen und ähnliche Erträge, davon aus verbundenen Unternehmen;“
  * § 231 Abs 3 Z 12: „Erträge aus dem Abgang von und der Zuschreibung zu Finanzanlagen und Wertpapieren des Umlaufvermögens;“
  * § 231 Abs 3 Z 13 Satz 1: „Aufwendungen aus Finanzanlagen und aus Wertpapieren des Umlaufvermögens, davon haben Gesellschaften, die nicht klein sind, gesondert auszuweisen:“
  * § 231 Abs 3 Z 13 lit a: „Abschreibungen“
  * § 231 Abs 3 Z 13 lit b: „Aufwendungen aus verbundenen Unternehmen;“
  * § 231 Abs 3 Z 14: „Zinsen und ähnliche Aufwendungen, davon betreffend verbundene Unternehmen;“
  * § 231 Abs 3 Z 15: „Zwischensumme aus Z 9 bis 14;“
  * § 231 Abs 3 Z 16: „Ergebnis vor Steuern (Zwischensumme aus Z 8 und Z 15);“
  * § 231 Abs 3 Z 17: „Steuern vom Einkommen und vom Ertrag;“
  * § 231 Abs 3 Z 18: „Ergebnis nach Steuern;“
  * § 231 Abs 3 Z 19: „sonstige Steuern, soweit nicht unter den Posten 1 bis 18 enthalten;“
  * § 231 Abs 3 Z 20: „Jahresüberschuss/Jahresfehlbetrag;“
  * § 231 Abs 3 Z 21: „Auflösung von Kapitalrücklagen;“
  * § 231 Abs 3 Z 22: „Auflösung von Gewinnrücklagen;“
  * § 231 Abs 3 Z 23: „Zuweisung zu Gewinnrücklagen;“
  * § 231 Abs 3 Z 24: „Gewinnvortrag/Verlustvortrag aus dem Vorjahr;“
  * § 231 Abs 3 Z 25: „Bilanzgewinn (Bilanzverlust).“
  * § 231 Abs 3 Z 26 Satz 1: „bis 28.“
  * § 231 Abs 4: „Die Bildung von Zwischensummen (mit Ausnahme jener nach Abs. 2 Z 19 beziehungsweise Abs. 3 Z 18) darf bei kleinen Gesellschaften unterbleiben.“
  * § 231 Abs 5 Satz 1: „Alternativ zum Ausweis in der Gewinn- und Verlustrechnung können Veränderungen der Kapital- und Gewinnrücklagen auch im Anhang ausgewiesen werden.“
  * § 231 Abs 5 Satz 2: „In diesem Fall endet die Gewinn- und Verlustrechnung mit dem Posten … Jahresüberschuss/Jahresfehlbetrag … .“
* **§ 232 UGB:**
  * § 232 Abs 2: „Als Bestandsveränderungen sind außer Änderungen der Menge auch solche des Wertes zu berücksichtigen.“
  * § 232 Abs 3: „Ist die Gesellschaft vertraglich verpflichtet, ihren Gewinn oder Verlust ganz oder teilweise an andere Personen zu überrechnen, so ist der überrechnete Betrag unter entsprechender Bezeichnung vor dem Posten gemäß § 231 Abs. 2 Z 25 oder § 231 Abs. 3 Z 24 gesondert auszuweisen.“
  * § 232 Abs 5: „Außerplanmäßige Abschreibungen gemäß § 204 Abs. 2 sind gesondert auszuweisen.“
* **§ 234 UGB:**
  * § 234 Satz 1: „Im Posten … Steuern vom Einkommen und vom Ertrag … sind die Beträge auszuweisen, die das Unternehmen als Steuerschuldner vom Einkommen und Ertrag zu entrichten hat.“
  * § 234 Satz 2: „Gesellschaften, die nicht klein sind, haben Erträge aus Steuergutschriften und aus der Auflösung von nicht bestimmungsgemäß verwendeten Steuerrückstellungen gesondert auszuweisen, soweit sie wesentlich (§ 189a Z 10) sind.“
* **§ 235 UGB:**
  * § 235 Abs 1 Satz 1: „Gewinne dürfen nicht ausgeschüttet werden, soweit sie durch Umgründungen unter Ansatz des beizulegenden Wertes entstanden sind und“
  * § 235 Abs 1 Z 1: „aus der Auflösung von Kapitalrücklagen stammen,“
  * § 235 Abs 1 Z 2: „nicht als Kapitalrücklage ausgewiesen werden können, oder“
  * § 235 Abs 1 Z 3: „der beizulegende Wert für eine Gegenleistung angesetzt wurde.“
  * § 235 Abs 1 Schlussteil Satz 1: „Dies gilt sinngemäß für einen Übergang des Gesellschaftsvermögens gemäß § 142.“
  * § 235 Abs 1 Schlussteil Satz 2: „Die ausschüttungsgesperrten Beträge vermindern sich insoweit, als der Unterschiedsbetrag zwischen Buchwert und dem höheren beizulegenden Wert in der Folge insbesondere durch planmäßige oder außerplanmäßige Abschreibungen gemäß den §§ 204 und 207 oder durch Buchwertabgänge vermindert wird.“
  * § 235 Abs 1 Schlussteil Satz 3: „Dies gilt unabhängig von der Auflösung einer zugrunde liegenden Kapitalrücklage.“
  * § 235 Abs 2: „Bei Aktivierung latenter Steuern gemäß § 198 Abs. 9 dürfen außerdem Gewinne nur ausgeschüttet werden, soweit die danach verbleibenden jederzeit auflösbaren Rücklagen zuzüglich eines Gewinnvortrags und abzüglich eines Verlustvortrags dem aktivierten Betrag mindestens entsprechen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 229 (1 Treffer), § 231 (0 Treffer), § 232 (0 Treffer), § 234 (0 Treffer), § 235 (1 Treffer); 0 Treffer heißt nur, dass unter „UGB §…“ nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

* § 229, OGH **RS0129665** (`ECLI:AT:OGH0002:2014:RS0129665`, 6Ob35/14m; 2014-09-17): »Die schuldrechtliche Vereinbarung freiwilliger Zuzahlungen unter den Gesellschaftern ist außerhalb des Gesellschaftsvertrags zulässig und formfrei wirksam.«
  Der Rechtssatz betrifft das Schuldrecht der Zuzahlung unter Gesellschaftern, nicht den Ausweis; er ergänzt § 229 Abs 2 Z 3 und 5 nicht und widerspricht ihnen nicht. Nicht modelliert (kein Bilanzrecht).
* § 235, OGH **RS0133532** (`ECLI:AT:OGH0002:2021:RS0133532`, 6Ob207/20i; 2021-02-18): »§ 235 Abs 1 Z 3 UGB umfasst bei der übernehmenden Gesellschaft alle im Bilanzgewinn enthaltenen Unterschiedsbeträge, die sich aus der Bewertung des Vermögens zum beizulegenden Zeitwert gegenüber der Bewertung zum Buchwert ergeben, und zwar unabhängig davon, in welche Richtung der Umgründungsvorgang vollzogen wurde.« Ferner: »Allerdings darf aus § 235 UGB kein „Umkehrschluss“ dahin gezogen werden, dass alle nach dieser Bestimmung nicht untersagten Ausschüttungen zulässig wären.«
  Das Modell setzt beides um: Der gesperrte Betrag (`gesperrterBetrag`) ist ein Eingabewert, der alle Unterschiedsbeträge umfasst; die Ausschüttung ist bei Verstoß `nein`, sonst nur `offen` (`ausschuettungErgebnis`).

## Spannungen

Keine. Die beiden Rechtssätze ergänzen den Wortlaut, ohne ihm zu widersprechen.

## Befunde

* **Anwendungsbereich von § 229 Abs 1 Satz 2:** Die Bestimmung nennt die Gründungsprivilegierung nach „§ 10b GmbHG“ und einen Betrag nach dessen Abs 4. § 10b GmbHG ist zwar mit Ablauf des 31. Dezember 2023 außer Kraft getreten (§ 127 Abs 29 GmbHG), gilt aber nach § 127 Abs 30 GmbHG für Gesellschaften weiter, bei denen die Inanspruchnahme der Gründungsprivilegierung am 1. Jänner 2024 im Firmenbuch eingetragen ist. Der Verweis geht also nicht ins Leere; sein Anwendungsbereich sind nur noch diese Altgesellschaften. Das Privileg besteht dort nur bis zur nächsten Änderung des Gesellschaftsvertrags: Eine Abänderung, die nach dem 31. Dezember 2024 zum Firmenbuch angemeldet wird, kann nur eingetragen werden, wenn die Bestimmungen über die Gründungsprivilegierung beseitigt sind (§ 127 Abs 30 Satz 2 GmbHG). Für neue Gründungen läuft Satz 2 leer (siehe `AustrianLawLean/GmbHG/Gruendung.lean`). Das Modell setzt den Betrag als Eingabe (`gruendungsprivilegBetrag`); ob die Gesellschaft Altgesellschaft ist, entscheidet der Aufrufer (`inAnspruchGenommen`).
* **Unterschiedsbetrag bei Anschaffungskosten unter dem Nennbetrag (`EigeneAnteile.unterschiedsbetrag`):** § 229 Abs 1a Satz 2 spricht nur von „Unterschiedsbetrag“ und „verrechnen“, nicht von der Richtung. Das Modell führt den Betrag vorzeichenbehaftet (`Int`); die Veräußerungsrechnung (`EigeneAnteile.veraeusserung`) verwendet nur den positiven Teil (`EigeneAnteile.verrechneterBetrag`).
* **Posten der Gewinn- und Verlustrechnung als Rechnung:** `Gesamtkosten.zwischensumme` und `Umsatzkosten.zwischensumme` rechnen Z 9 beziehungsweise Z 8; `ergebnisVorSteuern` verbindet sie mit dem Finanzergebnis (Z 16 beziehungsweise Z 15). Dass beide Verfahren bei gleichen Gesamtkosten dasselbe betriebliche Ergebnis liefern, zeigt `eigenkapital_verfahren_gleich`.
* **Ausschüttung nur als Verbot (`ausschuettungErgebnis`):** Ob eine Ausschüttung zulässig ist, regelt § 235 nicht abschließend; das Modell liefert deshalb nie `ja`. Die Obergrenze `bilanzgewinn` stammt nicht aus § 235, sondern ist der nach anderen Normen ausschüttbare Betrag, den der Aufrufer einsetzt; § 235 Abs 1 vermindert ihn nur um die gesperrten Gewinne aus Umgründungen mit beizulegendem Wert. Aus dem Wortlaut folgt nicht, dass Ausschüttungen aus freien Rücklagen ausgeschlossen wären; wer sie prüfen will, setzt sie in `bilanzgewinn` ein.

**Annahmen:** Beträge in Cent. Die Größenklasse (`Rechnungslegung.Klasse`) liefert der Aufrufer; „wesentlich“ (§ 189a Z 10) ist eine Wertung des Aufrufers. Die Reihenfolge der Posten der Gewinn- und Verlustrechnung wird nicht geprüft (Abs 1 Satz 2 „in der angegebenen Reihenfolge“): das Modell rechnet die Posten.

## Nicht modelliert

* Die Verweisung auf § 192 Abs 5 AktG (§ 229 Abs 1a Satz 5) und die Einzelheiten der Zuzahlungen nach dem Schuldrecht (RS0129665): kein Teil dieses Gesetzes.
* Die aufgehobenen Absätze und Ziffern: kein geltender Text.

@nicht-modelliert 10001702/p229/abs1a/satz5: Verweisung auf § 192 Abs 5 AktG: Der Inhalt dieser Vorschrift (Rücklage für eigene Aktien) gehört zum Aktiengesetz, das Modell würde ihn nur wiederholen.
@nicht-modelliert 10001702/p231/abs2/z27: aufgehoben durch BGBl. I Nr. 22/2015: kein geltender Rechtstext.
@nicht-modelliert 10001702/p231/abs3/z26: aufgehoben durch BGBl. I Nr. 22/2015: kein geltender Rechtstext.
@nicht-modelliert 10001702/p232/abs1: aufgehoben durch BGBl. I Nr. 22/2015: kein geltender Rechtstext.
@nicht-modelliert 10001702/p232/abs4: aufgehoben durch BGBl. I Nr. 22/2015: kein geltender Rechtstext.

## Mutationstest

`eigenkapital_freie_ruecklagen_unerheblich` und `eigenkapital_sperre_ruecklage_unerheblich` sind Dokumentationssätze für wirkungslose Parameter (§ 229 Abs 7 Satz 2, § 235 Abs 1 Schlussteil Satz 3): Mutanten, die diese Parameter verändern, sind gleichwertig. `eigenkapital_steuerertraege_monoton` ist eine Aussage für alle Eingaben und bricht keinen Mutanten. Überlebende Mutanten, die nur die Argumente von `Wertung.und` vertauschen (`steuerertraegeGesondert`), sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ. Die Überlebenden in `mindestzuweisung` (Aufrunden) und `ausschuettungErgebnis` (Grenze 1 Cent) töten jetzt `eigenkapital_mindestzuweisung_aufrunden` und `eigenkapital_ausschuettung_kleinster_betrag`.

Für Definitionen ohne gültigen Werkzeugmutanten wurde je ein Mutant von Hand gebildet und geprüft, dass ein Satz bricht: `kapitalruecklage` und `gebundeneKapitalruecklage` (Agio nicht geregelt), `gesetzlicheRuecklageAufloesbar` (immer `Wertung.ja`; dafür der Satz `eigenkapital_gesetzliche_ruecklage`), `Betrieb.zwischensumme` (um 1 erhöht), `imSteuerposten` (Steuerschuldner nicht geregelt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 229, 231, 232, 234, 235 UGB (Eigenkapital, Gewinn- und Verlustrechnung, Steuern, Ausschüttungssperre), OGH RS0129665, RS0133532 | `eigenkapital_eigene_anteile`, `eigenkapital_mindestzuweisung`, `eigenkapital_mindestzuweisung_rechtsform`, `eigenkapital_guv_beispiel`, `eigenkapital_verfahren_gleich`, `eigenkapital_aufloesung`, `eigenkapital_ausschuettung`


namespace AustrianLawLean.UGB.EigenkapitalGuV

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)
open AustrianLawLean.UGB.JahresabschlussGliederung (Regelungslage Rechtsform wennDann nurWenn nichtKlein pflichtNichtKlein)

/-! ## § 229: Eigenkapital -/

/-- Die Angaben beim eingeforderten Nennkapital (Abs 1 Satz 1), in Cent. -/
structure Nennkapital where
  /-- Der Betrag der übernommenen Einlagen („Nennkapital“). -/
  uebernommen : Nat
  /-- Der eingeforderte Betrag. -/
  eingefordert : Nat
  /-- Das einbezahlte Nennkapital. -/
  einbezahlt : Nat
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1: Die Angaben sind stimmig: einbezahlt höchstens eingefordert, eingefordert höchstens übernommen.
    @key 10001702/p229/abs1/satz1 -/
def Nennkapital.stimmig (n : Nennkapital) : Bool := decide (n.einbezahlt ≤ n.eingefordert ∧ n.eingefordert ≤ n.uebernommen)

/-- Abs 1 Satz 3: Der eingeforderte, aber noch nicht eingezahlte Betrag ist unter den Forderungen gesondert auszuweisen.
    @key 10001702/p229/abs1/satz3 -/
def Nennkapital.ausstehend (n : Nennkapital) : Nat := n.eingefordert - n.einbezahlt

/-- Abs 1 Satz 2: Gesellschaften, die eine Gründungsprivilegierung nach § 10b GmbHG in Anspruch nehmen, haben zusätzlich den Betrag auszuweisen, den die Gesellschafter nach § 10b Abs 4 GmbHG nicht zu leisten
    verpflichtet sind. § 10b GmbHG gilt nur noch für Altgesellschaften weiter (§ 127 Abs 29 und 30 GmbHG, dort nur bis zur nächsten Änderung des Gesellschaftsvertrags nach dem 31. Dezember 2024; siehe Befunde): Für neue Gründungen tritt der Tatbestand nicht ein, `inAnspruchGenommen` ist dann `false`.
    @key 10001702/p229/abs1/satz2 -/
def gruendungsprivilegBetrag (inAnspruchGenommen : Bool) (nichtZuLeisten : Nat) : Option Nat := if inAnspruchGenommen then some nichtZuLeisten else none

/-- Der Erwerb eigener Anteile (Abs 1a), in Cent: Nennbetrag (oder rechnerischer Wert), Anschaffungskosten und Anschaffungsnebenkosten. -/
structure EigeneAnteile where
  nennbetrag : Nat
  anschaffungskosten : Nat
  nebenkosten : Nat
  deriving DecidableEq, Repr

/-- Abs 1a Satz 1 und Abs 1b Satz 1: Der Nennbetrag erworbener eigener Anteile wird offen vom Nennkapital abgezogen; nach der Veräußerung entfällt der Abzug.
    @key 10001702/p229/abs1a/satz1, 10001702/p229/abs1b/satz1 -/
def EigeneAnteile.abzugVomNennkapital (e : EigeneAnteile) (veraeussert : Bool) : Nat := if veraeussert then 0 else e.nennbetrag

/-- Abs 1a Satz 2: Der Unterschiedsbetrag zwischen Anschaffungskosten und Nennbetrag wird mit den nicht gebundenen Kapitalrücklagen und den freien Gewinnrücklagen verrechnet: Er mindert sie (bei
    Anschaffungskosten unter dem Nennbetrag erhöht der negative Unterschiedsbetrag sie; der Wortlaut „verrechnen“ deckt beide Richtungen, siehe Befunde).
    @key 10001702/p229/abs1a/satz2 -/
def EigeneAnteile.unterschiedsbetrag (e : EigeneAnteile) : Int := (e.anschaffungskosten : Int) - e.nennbetrag

/-- Abs 1a Satz 3: Anschaffungsnebenkosten sind Aufwand des Geschäftsjahrs; Abs 1b Satz 4 ebenso die Nebenkosten der Veräußerung.
    @key 10001702/p229/abs1a/satz3, 10001702/p229/abs1b/satz4 -/
def EigeneAnteile.aufwand (e : EigeneAnteile) (nebenkostenVeraeusserung : Nat) : Nat := e.nebenkosten + nebenkostenVeraeusserung

/-- Abs 1a Satz 4 und Abs 1b Satz 5: In die gebundenen Rücklagen ist ein Betrag in Höhe des Nennbetrags einzustellen; nach der Veräußerung ist diese Rücklage aufzulösen.
    @key 10001702/p229/abs1a/satz4, 10001702/p229/abs1b/satz5 -/
def EigeneAnteile.gebundeneRuecklage (e : EigeneAnteile) (veraeussert : Bool) : Nat := if veraeussert then 0 else e.nennbetrag

/-- Abs 1b Satz 2: Der mit den frei verfügbaren Rücklagen verrechnete Betrag, in den Rücklagen wieder einzustellen: der positive Unterschiedsbetrag. -/
def EigeneAnteile.verrechneterBetrag (e : EigeneAnteile) : Nat := e.anschaffungskosten - e.nennbetrag

/-- Abs 1b Satz 2 und 3: Ein den Nennbetrag übersteigender Differenzbetrag aus dem Veräußerungserlös kommt bis zur Höhe des verrechneten Betrags in die jeweiligen Rücklagen (erster Teil), der darüber
    hinausgehende Rest in die Kapitalrücklage nach Abs 2 Z 1 (zweiter Teil). Liegt der Erlös unter dem Nennbetrag, regeln die Sätze nichts (`none`).
    @key 10001702/p229/abs1b/satz2, 10001702/p229/abs1b/satz3 -/
def EigeneAnteile.veraeusserung (e : EigeneAnteile) (erloes : Nat) : Option (Nat × Nat) :=
  if erloes < e.nennbetrag then none
  else some (min (erloes - e.nennbetrag) e.verrechneterBetrag, (erloes - e.nennbetrag) - min (erloes - e.nennbetrag) e.verrechneterBetrag)

/-- Die Zuflüsse, die Abs 2 als Kapitalrücklage nennt (Z 1 bis 5), und alle anderen. -/
inductive Zufluss where
  /-- Z 1: Mehrerlös bei der Ausgabe von Anteilen über den Nennbetrag. -/
  | agio
  /-- Z 2: Betrag für Wandlungs- und Optionsrechte bei der Ausgabe von Schuldverschreibungen. -/
  | wandlungsOptionsrechte
  /-- Z 3: Zuzahlungen gegen Gewährung eines Vorzugs. -/
  | zuzahlungGegenVorzug
  /-- Z 4: Beträge bei der Kapitalherabsetzung, die zu binden sind. -/
  | kapitalherabsetzung
  /-- Z 5: sonstige Zuzahlungen, die durch gesellschaftsrechtliche Verbindungen veranlasst sind. -/
  | sonstigeZuzahlung
  /-- Jeder andere Zufluss. -/
  | andere
  deriving DecidableEq, Repr

/-- Abs 2: Als Kapitalrücklage sind die Beträge der Z 1 bis 5 auszuweisen; für andere Zuflüsse sagt die Stelle nichts.
    @key 10001702/p229/abs2 -/
def kapitalruecklage : Zufluss → Regelungslage
  | .agio => .besteht
  | .wandlungsOptionsrechte => .besteht
  | .zuzahlungGegenVorzug => .besteht
  | .kapitalherabsetzung => .besteht
  | .sonstigeZuzahlung => .besteht
  | .andere => .nichtGeregelt

/-- Abs 3: Als Gewinnrücklagen dürfen nur Beträge ausgewiesen werden, die aus dem Jahresüberschuss des Geschäftsjahrs oder eines früheren gebildet wurden: Stammen sie nicht daher, ist der Ausweis unzulässig
    (`nein`); stammen sie daher, folgt aus dem Satz allein nichts (`offen`).
    @key 10001702/p229/abs3 -/
def gewinnruecklageZulaessig (ausJahresueberschuss : Bool) : Wertung := nurWenn (Wertung.ofBool ausJahresueberschuss)

/-- Abs 4: Aktiengesellschaften und große Gesellschaften mit beschränkter Haftung (§ 221 Abs 3) haben gebundene Rücklagen auszuweisen (gebundene Kapitalrücklage und gesetzliche Rücklage); für kleine und
    mittelgroße Gesellschaften mit beschränkter Haftung und andere Rechtsformen sagt die Stelle nichts.
    @key 10001702/p229/abs4 -/
def gebundeneRuecklagenPflicht (r : Rechtsform) (k : Klasse) : Regelungslage :=
  match r with
  | .ag => .besteht
  | .gmbh => if k = .gross then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt

/-- Abs 5 Satz 1: In die gebundene Kapitalrücklage sind die Beträge der Z 1 bis 4 des Abs 2 einzustellen; Z 5 nennt der Satz nicht (`nichtGeregelt`).
    @key 10001702/p229/abs5/satz1 -/
def gebundeneKapitalruecklage : Zufluss → Regelungslage
  | .agio => .besteht
  | .wandlungsOptionsrechte => .besteht
  | .zuzahlungGegenVorzug => .besteht
  | .kapitalherabsetzung => .besteht
  | .sonstigeZuzahlung => .nichtGeregelt
  | .andere => .nichtGeregelt

/-- Abs 5 Satz 2: Der Gesamtbetrag der gebundenen Teile der Kapitalrücklage, gesondert auszuweisen: die Summe der Beträge, die Satz 1 nennt.
    @key 10001702/p229/abs5/satz2 -/
def gebundenerGesamtbetrag (zufluesse : List (Zufluss × Nat)) : Nat :=
  (zufluesse.filter (fun z => gebundeneKapitalruecklage z.1 = .besteht)).foldl (fun s z => s + z.2) 0

/-- Abs 6: Die Mindestzuweisung zur gesetzlichen Rücklage in Cent: mindestens der zwanzigste Teil (aufgerundet) des um einen Verlustvortrag geminderten Jahresüberschusses, bis die gebundenen Rücklagen
    insgesamt den zehnten Teil des Nennkapitals oder den in der Satzung bestimmten höheren Teil (in Promille) erreicht haben. Ein negativer Jahresüberschuss (nach Verlustvortrag) ergibt 0. Die Bindung an Rechtsform und Größe (Abs 4) leistet `mindestzuweisung`.
    -/
def mindestzuweisungBetrag (jahresueberschuss : Int) (verlustvortrag gebundeneRuecklagen nennkapital satzungPromille : Nat) : Nat :=
  min (((jahresueberschuss - verlustvortrag).toNat + 19) / 20) ((nennkapital * max 100 satzungPromille + 999) / 1000 - gebundeneRuecklagen)

/-- Abs 6 mit Abs 4: Abs 6 gilt nur für Gesellschaften, für die Abs 4 die Pflicht zu gebundenen Rücklagen anordnet (Aktiengesellschaft, große GmbH, `gebundeneRuecklagenPflicht = besteht`). Für alle anderen
    Gesellschaften sagt das Gesetz nichts (`none`); `some 0` heißt dagegen: Die Pflicht besteht, eine Zuweisung ist aber nicht erforderlich.
    @key 10001702/p229/abs6 -/
def mindestzuweisung (r : Rechtsform) (k : Klasse) (jahresueberschuss : Int) (verlustvortrag gebundeneRuecklagen nennkapital satzungPromille : Nat) : Option Nat :=
  if gebundeneRuecklagenPflicht r k = .besteht then some (mindestzuweisungBetrag jahresueberschuss verlustvortrag gebundeneRuecklagen nennkapital satzungPromille) else none

/-- Abs 7 Satz 1: Die gebundenen Rücklagen dürfen nur zum Ausgleich eines ansonsten auszuweisenden Bilanzverlustes aufgelöst werden: Gibt es keinen solchen Bilanzverlust, ist die Auflösung unzulässig (`nein`);
    gibt es ihn, folgt aus dem Satz allein nichts (`offen`).
    @key 10001702/p229/abs7/satz1 -/
def aufloesungZulaessig (bilanzverlustOhneAufloesung : Int) : Wertung := nurWenn (Wertung.ofBool (0 < bilanzverlustOhneAufloesung))

/-- Abs 7 Satz 1: Der Höchstbetrag der Auflösung: der Bilanzverlust, höchstens die gebundenen Rücklagen.
    @key 10001702/p229/abs7/satz1 -/
def aufloesungHoechstbetrag (gebundeneRuecklagen : Nat) (bilanzverlustOhneAufloesung : Int) : Nat := min gebundeneRuecklagen bilanzverlustOhneAufloesung.toNat

/-- Abs 7 Satz 2: Der Verwendung der gesetzlichen Rücklage steht nicht entgegen, dass freie, zum Ausgleich von Wertminderungen und zur Deckung von sonstigen Verlusten bestimmte Rücklagen vorhanden sind. Das Ergebnis
    hängt daher nicht davon ab (`eigenkapital_freie_ruecklagen_unerheblich`).
    @key 10001702/p229/abs7/satz2 -/
def gesetzlicheRuecklageAufloesbar (bilanzverlustOhneAufloesung : Int) (_freieRuecklagenVorhanden : Bool) : Wertung := aufloesungZulaessig bilanzverlustOhneAufloesung

/-! ## § 231: Gliederung der Gewinn- und Verlustrechnung -/

/-- Abs 1: Die Gewinn- und Verlustrechnung ist in Staffelform nach dem Gesamtkosten- oder dem Umsatzkostenverfahren aufzustellen; die Posten stehen in der angegebenen Reihenfolge (das Modell rechnet sie, ohne Reihenfolge zu prüfen).
    @key 10001702/p231/abs1/satz1, 10001702/p231/abs1/satz2 -/
inductive Verfahren where
  | gesamtkosten
  | umsatzkosten
  deriving DecidableEq, Repr

/-- Das Finanzergebnis (Z 10 bis 16 beim Gesamtkostenverfahren, Z 9 bis 15 beim Umsatzkostenverfahren), in Cent; Erträge und Aufwendungen positiv.
    @key 10001702/p231/abs2/z10, 10001702/p231/abs2/z11, 10001702/p231/abs2/z12, 10001702/p231/abs2/z13, 10001702/p231/abs2/z14, 10001702/p231/abs2/z15, 10001702/p231/abs3/z9, 10001702/p231/abs3/z10, 10001702/p231/abs3/z11, 10001702/p231/abs3/z12, 10001702/p231/abs3/z13, 10001702/p231/abs3/z14 -/
structure Finanzergebnis where
  beteiligungsertraege : Int
  wertpapierertraege : Int
  sonstigeZinsen : Int
  abgangsertraegeFinanz : Int
  aufwendungenFinanz : Int
  zinsaufwand : Int
  deriving DecidableEq, Repr

/-- Die Zwischensumme der Finanzposten: Erträge minus Aufwendungen.
    @key 10001702/p231/abs2/z16, 10001702/p231/abs3/z15 -/
def Finanzergebnis.zwischensumme (f : Finanzergebnis) : Int :=
  f.beteiligungsertraege + f.wertpapierertraege + f.sonstigeZinsen + f.abgangsertraegeFinanz - f.aufwendungenFinanz - f.zinsaufwand

/-- Das Gesamtkostenverfahren (Abs 2 Z 1 bis 8), in Cent; Erträge und Aufwendungen positiv. Die außerplanmäßigen Abschreibungen (§ 232 Abs 5) stehen gesondert.
    @key 10001702/p231/abs2/satz1, 10001702/p231/abs2/z1, 10001702/p231/abs2/z2, 10001702/p231/abs2/z3, 10001702/p231/abs2/z5, 10001702/p231/abs2/z7, 10001702/p232/abs5 -/
structure Gesamtkosten where
  umsatzerloese : Int
  bestandsveraenderung : Int
  eigenleistungen : Int
  sonstigeErtraege : Int
  materialaufwand : Int
  personalaufwand : Int
  abschreibungen : Int
  /-- § 232 Abs 5: außerplanmäßige Abschreibungen nach § 204 Abs 2, gesondert ausgewiesen. -/
  ausserplanmaessigeAbschreibungen : Int
  sonstigeAufwendungen : Int
  deriving DecidableEq, Repr

/-- Abs 2 Z 9: Zwischensumme aus Z 1 bis 8.
    @key 10001702/p231/abs2/z9 -/
def Gesamtkosten.zwischensumme (g : Gesamtkosten) : Int :=
  g.umsatzerloese + g.bestandsveraenderung + g.eigenleistungen + g.sonstigeErtraege - g.materialaufwand - g.personalaufwand - g.abschreibungen -
    g.ausserplanmaessigeAbschreibungen - g.sonstigeAufwendungen

/-- Das Umsatzkostenverfahren (Abs 3 Z 1 bis 8), in Cent; Erträge und Aufwendungen positiv.
    @key 10001702/p231/abs3/satz1, 10001702/p231/abs3/z1, 10001702/p231/abs3/z2, 10001702/p231/abs3/z4, 10001702/p231/abs3/z5, 10001702/p231/abs3/z7 -/
structure Umsatzkosten where
  umsatzerloese : Int
  herstellungskosten : Int
  vertriebskosten : Int
  verwaltungskosten : Int
  sonstigeErtraege : Int
  sonstigeAufwendungen : Int
  /-- § 232 Abs 5: außerplanmäßige Abschreibungen nach § 204 Abs 2, gesondert ausgewiesen. -/
  ausserplanmaessigeAbschreibungen : Int
  deriving DecidableEq, Repr

/-- Abs 3 Z 3: Bruttoergebnis vom Umsatz.
    @key 10001702/p231/abs3/z3 -/
def Umsatzkosten.bruttoergebnis (u : Umsatzkosten) : Int := u.umsatzerloese - u.herstellungskosten

/-- Abs 3 Z 8: Zwischensumme aus Z 1 bis 7.
    @key 10001702/p231/abs3/z8 -/
def Umsatzkosten.zwischensumme (u : Umsatzkosten) : Int :=
  u.bruttoergebnis - u.vertriebskosten - u.verwaltungskosten + u.sonstigeErtraege - u.sonstigeAufwendungen - u.ausserplanmaessigeAbschreibungen

/-- Das betriebliche Ergebnis je nach Verfahren. -/
inductive Betrieb where
  | gesamt (g : Gesamtkosten)
  | umsatz (u : Umsatzkosten)
  deriving DecidableEq, Repr

/-- Die Zwischensumme des betrieblichen Teils. -/
def Betrieb.zwischensumme : Betrieb → Int
  | .gesamt g => g.zwischensumme
  | .umsatz u => u.zwischensumme

/-- Die Posten nach dem Jahresüberschuss und die Steuern, in Cent. -/
structure Verwendung where
  /-- Steuern vom Einkommen und vom Ertrag (§ 234). -/
  steuernVomEinkommen : Int
  /-- Sonstige Steuern, soweit nicht in den vorangehenden Posten enthalten. -/
  sonstigeSteuern : Int
  aufloesungKapitalruecklagen : Int
  aufloesungGewinnruecklagen : Int
  zuweisungGewinnruecklagen : Int
  /-- § 232 Abs 3: An andere Personen überrechneter Gewinn (positiv) oder von anderen übernommener Verlust (negativ), gesondert vor dem Gewinn- und Verlustvortrag. -/
  gewinnabfuehrung : Int
  /-- Gewinnvortrag (positiv) oder Verlustvortrag (negativ) aus dem Vorjahr. -/
  gewinnvortrag : Int
  deriving DecidableEq, Repr

/-- Abs 2 Z 17 und Abs 3 Z 16: Ergebnis vor Steuern: Zwischensumme des betrieblichen Teils plus Zwischensumme des Finanzergebnisses.
    @key 10001702/p231/abs2/z17, 10001702/p231/abs3/z16 -/
def ergebnisVorSteuern (b : Betrieb) (f : Finanzergebnis) : Int := b.zwischensumme + f.zwischensumme

/-- Abs 2 Z 18, 19 und Abs 3 Z 17, 18: Ergebnis nach Steuern.
    @key 10001702/p231/abs2/z18, 10001702/p231/abs2/z19, 10001702/p231/abs3/z17, 10001702/p231/abs3/z18 -/
def ergebnisNachSteuern (vorSteuern : Int) (v : Verwendung) : Int := vorSteuern - v.steuernVomEinkommen

/-- Abs 2 Z 20, 21 und Abs 3 Z 19, 20: Jahresüberschuss (Jahresfehlbetrag).
    @key 10001702/p231/abs2/z20, 10001702/p231/abs2/z21, 10001702/p231/abs3/z19, 10001702/p231/abs3/z20 -/
def jahresueberschuss (nachSteuern : Int) (v : Verwendung) : Int := nachSteuern - v.sonstigeSteuern

/-- Abs 2 Z 22 bis 26 und Abs 3 Z 21 bis 25, mit § 232 Abs 3: Bilanzgewinn (Bilanzverlust): Jahresüberschuss plus Auflösungen, minus Zuweisung, minus überrechneter Gewinn, plus Gewinnvortrag.
    @key 10001702/p231/abs2/z22, 10001702/p231/abs2/z23, 10001702/p231/abs2/z24, 10001702/p231/abs2/z25, 10001702/p231/abs2/z26, 10001702/p231/abs3/z21, 10001702/p231/abs3/z22, 10001702/p231/abs3/z23, 10001702/p231/abs3/z24, 10001702/p231/abs3/z25, 10001702/p232/abs3 -/
def bilanzgewinn (jahresueberschuss : Int) (v : Verwendung) : Int :=
  jahresueberschuss + v.aufloesungKapitalruecklagen + v.aufloesungGewinnruecklagen - v.zuweisungGewinnruecklagen - v.gewinnabfuehrung + v.gewinnvortrag

/-- Der Jahresüberschuss einer vollständigen Rechnung. -/
def jahresergebnis (b : Betrieb) (f : Finanzergebnis) (v : Verwendung) : Int :=
  jahresueberschuss (ergebnisNachSteuern (ergebnisVorSteuern b f) v) v

/-- Der Bilanzgewinn einer vollständigen Rechnung. -/
def bilanzgewinnGuv (b : Betrieb) (f : Finanzergebnis) (v : Verwendung) : Int := bilanzgewinn (jahresergebnis b f v) v

/-- Der letzte Posten der Gewinn- und Verlustrechnung. -/
inductive Endposten where
  | jahresueberschuss
  | bilanzgewinn
  deriving DecidableEq, Repr

/-- Abs 5: Werden die Veränderungen der Kapital- und Gewinnrücklagen im Anhang ausgewiesen, endet die Gewinn- und Verlustrechnung mit dem Posten „Jahresüberschuss/Jahresfehlbetrag“; sonst mit dem Bilanzgewinn.
    @key 10001702/p231/abs5/satz1, 10001702/p231/abs5/satz2 -/
def endposten (veraenderungenImAnhang : Bool) : Endposten := if veraenderungenImAnhang then .jahresueberschuss else .bilanzgewinn

/-- Die Angaben, die Abs 2 und 3 nur von nicht kleinen Gesellschaften verlangen. -/
inductive Aufgliederung where
  /-- Z 4 beziehungsweise Z 6 lit a bis c: Aufgliederung der sonstigen betrieblichen Erträge. -/
  | sonstigeErtraege
  /-- Abs 2 Z 6 lit a: Löhne und Gehälter getrennt. -/
  | loehneUndGehaelter
  /-- Abs 2 Z 6 lit b: Aufwendungen für Abfertigungen und für gesetzlich vorgeschriebene Sozialabgaben gesondert. -/
  | sozialeAufwendungen
  /-- Abs 2 Z 8: Steuern in den sonstigen betrieblichen Aufwendungen gesondert. -/
  | steuernInSonstigenAufwendungen
  /-- Z 14 lit a und b beziehungsweise Z 13: Abschreibungen und Aufwendungen aus verbundenen Unternehmen gesondert. -/
  | finanzaufwendungen
  deriving DecidableEq, Repr

/-- Ob die Aufgliederung im Verfahren vorgesehen ist: Löhne, soziale Aufwendungen und Steuern nur beim Gesamtkostenverfahren (Abs 2). -/
def Aufgliederung.vorgesehen (a : Aufgliederung) (v : Verfahren) : Bool :=
  match a, v with
  | .sonstigeErtraege, _ => true
  | .finanzaufwendungen, _ => true
  | _, .gesamtkosten => true
  | _, .umsatzkosten => false

/-- Abs 2 Z 4, 6, 8, 14 und Abs 3 Z 6, 13: Nicht kleine Gesellschaften müssen aufgliedern; kleine müssen es nicht (Stelle sagt nichts), und wo das Verfahren die Aufgliederung nicht vorsieht, ebenso.
    @key 10001702/p231/abs2/z4, 10001702/p231/abs2/z6, 10001702/p231/abs2/z8, 10001702/p231/abs2/z14, 10001702/p231/abs3/z6, 10001702/p231/abs3/z13 -/
def aufgliederungPflicht (k : Klasse) (v : Verfahren) (a : Aufgliederung) : Regelungslage :=
  if a.vorgesehen v then pflichtNichtKlein k .ja else .nichtGeregelt

/-- Die Zwischensummen, deren Bildung Abs 4 behandelt. -/
inductive Zwischensumme where
  | betrieblich
  | finanzergebnis
  | ergebnisVorSteuern
  | ergebnisNachSteuern
  deriving DecidableEq, Repr

/-- Abs 4: Die Bildung von Zwischensummen darf bei kleinen Gesellschaften unterbleiben, mit Ausnahme des Ergebnisses nach Steuern (dann `ausgeschlossen`); für nicht kleine sagt die Stelle nichts.
    @key 10001702/p231/abs4 -/
def zwischensummeDarfUnterbleiben (k : Klasse) (z : Zwischensumme) : Regelungslage :=
  if nichtKlein k then .nichtGeregelt else if z = .ergebnisNachSteuern then .ausgeschlossen else .besteht

/-! ## § 232: Einzelne Posten der Gewinn- und Verlustrechnung -/

/-- Ein Bestand an fertigen und unfertigen Erzeugnissen: Menge und Wert je Mengeneinheit (Cent). -/
structure Bestand where
  menge : Nat
  einzelwert : Nat
  deriving DecidableEq, Repr

/-- Der Wert des Bestands. -/
def Bestand.wert (b : Bestand) : Int := b.menge * b.einzelwert

/-- Abs 2: Als Bestandsveränderung sind außer Änderungen der Menge auch solche des Wertes zu berücksichtigen: Endwert minus Anfangswert.
    @key 10001702/p232/abs2 -/
def bestandsveraenderung (anfang ende : Bestand) : Int := ende.wert - anfang.wert

/-! ## § 234: Steuern -/

/-- Die Art einer Steuer, die der Posten „Steuern vom Einkommen und vom Ertrag“ betreffen kann. -/
inductive Steuerart where
  /-- Steuer vom Einkommen oder Ertrag, die das Unternehmen als Steuerschuldner zu entrichten hat. -/
  | einkommenErtragAlsSchuldner
  /-- Steuer vom Einkommen oder Ertrag, für die das Unternehmen nicht Steuerschuldner ist. -/
  | einkommenErtragOhneSchuldnereigenschaft
  /-- Jede andere Steuer. -/
  | andere
  deriving DecidableEq, Repr

/-- Satz 1: Im Posten „Steuern vom Einkommen und vom Ertrag“ sind die Beträge auszuweisen, die das Unternehmen als Steuerschuldner vom Einkommen und Ertrag zu entrichten hat; für andere Beträge sagt der Satz nichts.
    @key 10001702/p234/t1/satz1 -/
def imSteuerposten : Steuerart → Regelungslage
  | .einkommenErtragAlsSchuldner => .besteht
  | .einkommenErtragOhneSchuldnereigenschaft => .nichtGeregelt
  | .andere => .nichtGeregelt

/-- Satz 2: Gesellschaften, die nicht klein sind, haben Erträge aus Steuergutschriften und aus der Auflösung nicht bestimmungsgemäß verwendeter Steuerrückstellungen gesondert auszuweisen, soweit sie wesentlich (§ 189a Z 10) sind.
    @key 10001702/p234/t1/satz2 -/
def steuerertraegeGesondert (k : Klasse) (vorhanden : Bool) (wesentlich : Wertung) : Regelungslage :=
  pflichtNichtKlein k (Wertung.und (Wertung.ofBool vorhanden) wesentlich)

/-! ## § 235: Beschränkung der Ausschüttung -/

/-- Der Anlass der Sperre (Abs 1). -/
inductive Anlass where
  | umgruendung
  /-- Schlussteil Satz 1: Übergang des Gesellschaftsvermögens nach § 142 UGB, sinngemäß. -/
  | uebergangNach142
  | sonstiger
  deriving DecidableEq, Repr

/-- Abs 1 mit Schlussteil Satz 1: Der gesperrte Betrag (Cent): Der entstandene Gewinn, wenn er bei einer Umgründung (oder sinngemäß beim Übergang nach § 142) unter Ansatz des beizulegenden Wertes entstanden ist
    und mindestens eine der Voraussetzungen Z 1 (aus der Auflösung von Kapitalrücklagen), Z 2 (nicht als Kapitalrücklage ausweisbar) oder Z 3 (beizulegender Wert für eine Gegenleistung angesetzt) vorliegt;
    sonst 0. Nach RS0133532 umfasst Z 3 alle im Bilanzgewinn enthaltenen Unterschiedsbeträge zwischen beizulegendem Zeitwert und Buchwert, unabhängig von der Richtung der Umgründung (das Modell nimmt den Betrag als Eingabe).
    @key 10001702/p235/abs1/satz1, 10001702/p235/abs1/z1, 10001702/p235/abs1/z2, 10001702/p235/abs1/z3, 10001702/p235/abs1/s1/satz1 -/
def gesperrterBetrag (anlass : Anlass) (beizulegenderWertAngesetzt z1 z2 z3 : Bool) (entstandenerGewinn : Nat) : Nat :=
  if anlass ≠ .sonstiger ∧ beizulegenderWertAngesetzt = true ∧ (z1 = true ∨ z2 = true ∨ z3 = true) then entstandenerGewinn else 0

/-- Abs 1 Schlussteil Satz 2 und 3: Die ausschüttungsgesperrten Beträge vermindern sich insoweit, als der Unterschiedsbetrag zwischen Buchwert und höherem beizulegendem Wert in der Folge (planmäßige oder außerplanmäßige
    Abschreibungen nach §§ 204 und 207, Buchwertabgänge) abnimmt; dies gilt unabhängig von der Auflösung einer zugrunde liegenden Kapitalrücklage (`eigenkapital_sperre_ruecklage_unerheblich`).
    @key 10001702/p235/abs1/s1/satz2, 10001702/p235/abs1/s1/satz3 -/
def gesperrterRestbetrag (urspruenglich abbau : Nat) (_kapitalruecklageAufgeloest : Bool) : Nat := urspruenglich - abbau

/-- Abs 2: Bei aktivierten latenten Steuern (§ 198 Abs 9) dürfen Gewinne nur ausgeschüttet werden, soweit die danach verbleibenden jederzeit auflösbaren Rücklagen zuzüglich eines Gewinnvortrags und abzüglich eines
    Verlustvortrags dem aktivierten Betrag mindestens entsprechen.
    @key 10001702/p235/abs2 -/
def latenteSteuernGedeckt (aktivierterBetrag : Nat) (aufloesbareRuecklagenNachAusschuettung : Int) (gewinnvortrag verlustvortrag : Nat) : Bool :=
  decide ((aktivierterBetrag : Int) ≤ aufloesbareRuecklagenNachAusschuettung + gewinnvortrag - verlustvortrag)

/-- Die Lage vor einer Ausschüttung, in Cent. `bilanzgewinn` ist der Betrag, der nach den Normen außerhalb von § 235 überhaupt ausgeschüttet werden könnte; diese Grenze setzt der Aufrufer ein, § 235 selbst enthält
    sie nicht. -/
structure Ausschuettungslage where
  bilanzgewinn : Nat
  gesperrt : Nat
  ausschuettung : Nat
  aktivierteLatenteSteuern : Nat
  aufloesbareRuecklagenNachAusschuettung : Int
  gewinnvortrag : Nat
  verlustvortrag : Nat
  deriving DecidableEq, Repr

/-- Ob die Ausschüttung nach § 235 zulässig ist: Übersteigt sie den um den gesperrten Betrag (Abs 1) verminderten Betrag, der nach anderen Normen ausschüttbar ist (Eingabe `bilanzgewinn`, nicht aus § 235 abgeleitet),
    oder ist Abs 2 verletzt, ist sie unzulässig (`nein`). Die Sperre nach Abs 1 betrifft nur Gewinne aus Umgründungen mit beizulegendem Wert; Ausschüttungen aus anderen Quellen schließt § 235 nicht aus. Sonst `offen`: Aus § 235 darf kein Umkehrschluss gezogen
    werden, dass alle nach dieser Bestimmung nicht untersagten Ausschüttungen zulässig wären (RS0133532).
    @key 10001702/p235/abs1/satz1, 10001702/p235/abs2 -/
def ausschuettungErgebnis (l : Ausschuettungslage) : Wertung :=
  if l.bilanzgewinn - l.gesperrt < l.ausschuettung then .nein
  else if 0 < l.aktivierteLatenteSteuern ∧
      latenteSteuernGedeckt l.aktivierteLatenteSteuern l.aufloesbareRuecklagenNachAusschuettung l.gewinnvortrag l.verlustvortrag = false then .nein
  else .offen

/-! ## Sätze -/

/-- § 229 Abs 1: Der ausstehende Betrag ist eingefordert minus einbezahlt; die Angaben sind nur stimmig, wenn einbezahlt ≤ eingefordert ≤ übernommen (beidseitig). -/
theorem eigenkapital_nennkapital :
    (Nennkapital.mk 1000 600 400).ausstehend = 200 ∧ (Nennkapital.mk 1000 600 400).stimmig = true ∧ (Nennkapital.mk 1000 1000 1000).stimmig = true ∧
    (Nennkapital.mk 1000 1001 400).stimmig = false ∧ (Nennkapital.mk 1000 600 601).stimmig = false ∧ (Nennkapital.mk 1000 600 600).ausstehend = 0 ∧
    gruendungsprivilegBetrag true 500 = some 500 ∧ gruendungsprivilegBetrag false 500 = none := by decide

/-- § 229 Abs 1a und 1b an einem Beispiel: Nennbetrag 100, Anschaffungskosten 250, Nebenkosten 5. Beim Erwerb: Abzug 100, Verrechnung 150, gebundene Rücklage 100, Aufwand 5. Veräußerung für 180 (Nebenkosten 3): Abzug entfällt,
    Rücklage aufgelöst, 80 über dem Nennbetrag, davon 80 in die Rücklagen (verrechnet waren 150); für 300: 200 über dem Nennbetrag, 150 in die Rücklagen, 50 in die Kapitalrücklage; unter dem Nennbetrag nichts geregelt. -/
theorem eigenkapital_eigene_anteile :
    (EigeneAnteile.mk 100 250 5).abzugVomNennkapital false = 100 ∧ (EigeneAnteile.mk 100 250 5).abzugVomNennkapital true = 0 ∧
    (EigeneAnteile.mk 100 250 5).unterschiedsbetrag = 150 ∧ (EigeneAnteile.mk 100 80 5).unterschiedsbetrag = -20 ∧
    (EigeneAnteile.mk 100 250 5).gebundeneRuecklage false = 100 ∧ (EigeneAnteile.mk 100 250 5).gebundeneRuecklage true = 0 ∧
    (EigeneAnteile.mk 100 250 5).aufwand 3 = 8 ∧
    (EigeneAnteile.mk 100 250 5).veraeusserung 180 = some (80, 0) ∧ (EigeneAnteile.mk 100 250 5).veraeusserung 300 = some (150, 50) ∧
    (EigeneAnteile.mk 100 250 5).veraeusserung 100 = some (0, 0) ∧ (EigeneAnteile.mk 100 250 5).veraeusserung 99 = none := by decide

/-- § 229 Abs 1b: Verkauf zum Anschaffungspreis stellt die verrechneten Beträge wieder her: alles, was über den Nennbetrag hinausgeht, fließt in die Rücklagen, nichts in die Kapitalrücklage. -/
theorem eigenkapital_veraeusserung_zum_anschaffungspreis (e : EigeneAnteile) (h : e.nennbetrag ≤ e.anschaffungskosten) :
    e.veraeusserung e.anschaffungskosten = some (e.anschaffungskosten - e.nennbetrag, 0) := by
  have h1 : ¬ e.anschaffungskosten < e.nennbetrag := by omega
  simp only [EigeneAnteile.veraeusserung, EigeneAnteile.verrechneterBetrag, h1, ite_false]
  have : min (e.anschaffungskosten - e.nennbetrag) (e.anschaffungskosten - e.nennbetrag) = e.anschaffungskosten - e.nennbetrag := Nat.min_self _
  rw [this]
  simp

/-- § 229 Abs 2 und 5: Fünf Zuflüsse sind Kapitalrücklage, vier davon gebunden (nicht Z 5); andere Zuflüsse sagt die Stelle nichts. Der gebundene Gesamtbetrag zählt nur die vier. -/
theorem eigenkapital_kapitalruecklage :
    kapitalruecklage .agio = .besteht ∧ kapitalruecklage .sonstigeZuzahlung = .besteht ∧ kapitalruecklage .andere = .nichtGeregelt ∧
    gebundeneKapitalruecklage .kapitalherabsetzung = .besteht ∧ gebundeneKapitalruecklage .sonstigeZuzahlung = .nichtGeregelt ∧
    gebundeneKapitalruecklage .andere = .nichtGeregelt ∧
    gebundenerGesamtbetrag [(.agio, 100), (.sonstigeZuzahlung, 40), (.kapitalherabsetzung, 10), (.andere, 7), (.zuzahlungGegenVorzug, 5)] = 115 ∧
    gebundenerGesamtbetrag [] = 0 := by decide

/-- § 229 Abs 3 und Abs 4: Gewinnrücklagen nur aus Jahresüberschuss; gebundene Rücklagen für Aktiengesellschaften und große Gesellschaften mit beschränkter Haftung. -/
theorem eigenkapital_gewinnruecklage_und_pflicht :
    gewinnruecklageZulaessig false = .nein ∧ gewinnruecklageZulaessig true = .offen ∧
    gebundeneRuecklagenPflicht .ag .kleinst = .besteht ∧ gebundeneRuecklagenPflicht .gmbh .gross = .besteht ∧
    gebundeneRuecklagenPflicht .gmbh .mittel = .nichtGeregelt ∧ gebundeneRuecklagenPflicht .gmbh .klein = .nichtGeregelt ∧
    gebundeneRuecklagenPflicht .andere .gross = .nichtGeregelt := by decide

/-- § 229 Abs 6 beidseitig: Jahresüberschuss 1 000, Verlustvortrag 0: ein Zwanzigstel ist 50; Verlustvortrag 100: 45; Jahresüberschuss 1 001: aufgerundet 51; Nennkapital 10 000: Grenze 1 000 (zehn Prozent);
    bei gebundenen Rücklagen 980 nur noch 20; bei 1 000 und mehr nichts mehr; höhere Satzungsgrenze 200 Promille: Grenze 2 000; eine Satzungsgrenze unter zehn Prozent gilt nicht; Fehlbetrag: 0. -/
theorem eigenkapital_mindestzuweisung :
    mindestzuweisungBetrag 1000 0 0 10000 100 = 50 ∧ mindestzuweisungBetrag 1000 100 0 10000 100 = 45 ∧ mindestzuweisungBetrag 1001 0 0 10000 100 = 51 ∧
    mindestzuweisungBetrag 1000 0 980 10000 100 = 20 ∧ mindestzuweisungBetrag 1000 0 1000 10000 100 = 0 ∧ mindestzuweisungBetrag 1000 0 1200 10000 100 = 0 ∧
    mindestzuweisungBetrag 1000 0 1000 10000 200 = 50 ∧ mindestzuweisungBetrag 1000 0 0 10000 50 = 50 ∧ mindestzuweisungBetrag 1000 0 990 10000 50 = 10 ∧
    mindestzuweisungBetrag (-50) 0 0 10000 100 = 0 ∧ mindestzuweisungBetrag 100 100 0 10000 100 = 0 ∧ mindestzuweisungBetrag 0 0 0 10000 100 = 0 := by decide

/-- § 229 Abs 6 mit Abs 4: Die Mindestzuweisung gibt es nur für Aktiengesellschaften und große GmbH; für kleine und mittlere GmbH und andere Rechtsformen ist nichts geregelt. -/
theorem eigenkapital_mindestzuweisung_rechtsform :
    mindestzuweisung .ag .kleinst 1000 0 0 10000 100 = some 50 ∧ mindestzuweisung .gmbh .gross 1000 0 0 10000 100 = some 50 ∧ mindestzuweisung .gmbh .gross (-50) 0 0 10000 100 = some 0 ∧
    mindestzuweisung .gmbh .mittel 1000 0 0 10000 100 = none ∧ mindestzuweisung .gmbh .klein 1000 0 0 10000 100 = none ∧ mindestzuweisung .andere .gross 1000 0 0 10000 100 = none := by decide

/-- § 229 Abs 7: Nur bei einem sonst auszuweisenden Bilanzverlust darf aufgelöst werden; Höchstbetrag ist der Verlust, höchstens die Rücklage. -/
theorem eigenkapital_aufloesung :
    aufloesungZulaessig 0 = .nein ∧ aufloesungZulaessig (-5) = .nein ∧ aufloesungZulaessig 1 = .offen ∧
    aufloesungHoechstbetrag 500 300 = 300 ∧ aufloesungHoechstbetrag 500 800 = 500 ∧ aufloesungHoechstbetrag 500 0 = 0 ∧ aufloesungHoechstbetrag 500 (-3) = 0 := by decide

/-- § 229 Abs 7 Satz 2: Dass freie Rücklagen vorhanden sind, ändert nichts (der Parameter ist ohne Wirkung, Wortlaut „steht nicht entgegen“). -/
theorem eigenkapital_freie_ruecklagen_unerheblich (v : Int) :
    gesetzlicheRuecklageAufloesbar v true = gesetzlicheRuecklageAufloesbar v false := rfl

/-- Die Rechnung der Gewinn- und Verlustrechnung an einem Beispiel (Gesamtkostenverfahren): Betrieb 1 000 + 20 + 30 + 50 − 300 − 400 − 100 − 10 − 90 = 200; Finanzen 10 + 5 + 3 + 2 − 4 − 6 = 10; vor Steuern 210;
    Steuern 60 ergeben 150 nach Steuern; sonstige Steuern 5 ergeben den Jahresüberschuss 145; mit Auflösungen 7 und 3, Zuweisung 20, überrechnetem Gewinn 50 und Gewinnvortrag 10 ein Bilanzgewinn von 95. -/
theorem eigenkapital_guv_beispiel :
    let g := Gesamtkosten.mk 1000 20 30 50 300 400 100 10 90
    let f := Finanzergebnis.mk 10 5 3 2 4 6
    let v := Verwendung.mk 60 5 7 3 20 50 10
    g.zwischensumme = 200 ∧ f.zwischensumme = 10 ∧ ergebnisVorSteuern (.gesamt g) f = 210 ∧ ergebnisNachSteuern 210 v = 150 ∧ jahresueberschuss 150 v = 145 ∧
    jahresergebnis (.gesamt g) f v = 145 ∧ bilanzgewinn 145 v = 95 ∧ bilanzgewinnGuv (.gesamt g) f v = 95 := by decide

/-- § 231 Abs 3 beim Umsatzkostenverfahren: Umsatz 1 000, Herstellungskosten 600 (Bruttoergebnis 400), Vertrieb 100, Verwaltung 80, sonstige Erträge 30, sonstige Aufwendungen 20, außerplanmäßig 10: Zwischensumme 220. -/
theorem eigenkapital_umsatzkosten_beispiel :
    (Umsatzkosten.mk 1000 600 100 80 30 20 10).bruttoergebnis = 400 ∧ (Umsatzkosten.mk 1000 600 100 80 30 20 10).zwischensumme = 220 := by decide

/-- § 231: Beide Verfahren führen zum selben betrieblichen Ergebnis, wenn Umsatz und sonstige Erträge gleich sind und die Kosten nach Arten (Material, Personal, Abschreibungen, sonstige Aufwendungen, abzüglich Bestandsveränderung
    und Eigenleistungen) den Kosten nach Funktionen (Herstellung, Vertrieb, Verwaltung, sonstige) entsprechen. -/
theorem eigenkapital_verfahren_gleich (g : Gesamtkosten) (u : Umsatzkosten) (h1 : g.umsatzerloese = u.umsatzerloese) (h2 : g.sonstigeErtraege = u.sonstigeErtraege)
    (h3 : g.ausserplanmaessigeAbschreibungen = u.ausserplanmaessigeAbschreibungen)
    (h4 : g.materialaufwand + g.personalaufwand + g.abschreibungen + g.sonstigeAufwendungen - g.bestandsveraenderung - g.eigenleistungen =
      u.herstellungskosten + u.vertriebskosten + u.verwaltungskosten + u.sonstigeAufwendungen) :
    g.zwischensumme = u.zwischensumme := by
  simp only [Gesamtkosten.zwischensumme, Umsatzkosten.zwischensumme, Umsatzkosten.bruttoergebnis]
  omega

/-- § 232 Abs 5: Eine außerplanmäßige Abschreibung mindert die Zwischensumme genau um ihren Betrag, in beiden Verfahren. -/
theorem eigenkapital_ausserplanmaessig (g : Gesamtkosten) (u : Umsatzkosten) (x : Int) :
    ({ g with ausserplanmaessigeAbschreibungen := g.ausserplanmaessigeAbschreibungen + x }).zwischensumme = g.zwischensumme - x ∧
    ({ u with ausserplanmaessigeAbschreibungen := u.ausserplanmaessigeAbschreibungen + x }).zwischensumme = u.zwischensumme - x := by
  constructor <;> simp only [Gesamtkosten.zwischensumme, Umsatzkosten.zwischensumme, Umsatzkosten.bruttoergebnis] <;> omega

/-- § 232 Abs 3: Überrechneter Gewinn mindert den Bilanzgewinn, übernommener Verlust (negativ) erhöht ihn, jeweils genau um den Betrag. -/
theorem eigenkapital_gewinnabfuehrung (ju : Int) (v : Verwendung) (x : Int) :
    bilanzgewinn ju { v with gewinnabfuehrung := v.gewinnabfuehrung + x } = bilanzgewinn ju v - x := by
  simp only [bilanzgewinn]
  omega

/-- § 231 Abs 2 und 3: Die Aufgliederungen betreffen nur nicht kleine Gesellschaften, und Löhne, soziale Aufwendungen und Steuern nur das Gesamtkostenverfahren. -/
theorem eigenkapital_aufgliederung :
    aufgliederungPflicht .mittel .gesamtkosten .loehneUndGehaelter = .besteht ∧ aufgliederungPflicht .mittel .umsatzkosten .loehneUndGehaelter = .nichtGeregelt ∧
    aufgliederungPflicht .klein .gesamtkosten .loehneUndGehaelter = .nichtGeregelt ∧ aufgliederungPflicht .gross .umsatzkosten .sonstigeErtraege = .besteht ∧
    aufgliederungPflicht .gross .umsatzkosten .finanzaufwendungen = .besteht ∧ aufgliederungPflicht .kleinst .gesamtkosten .sonstigeErtraege = .nichtGeregelt ∧
    aufgliederungPflicht .mittel .umsatzkosten .steuernInSonstigenAufwendungen = .nichtGeregelt ∧ aufgliederungPflicht .mittel .gesamtkosten .sozialeAufwendungen = .besteht ∧
    aufgliederungPflicht .mittel .gesamtkosten .steuernInSonstigenAufwendungen = .besteht ∧ aufgliederungPflicht .mittel .gesamtkosten .finanzaufwendungen = .besteht := by decide

/-- § 231 Abs 4 und 5: Kleine dürfen Zwischensummen weglassen, außer dem Ergebnis nach Steuern; nicht kleine nicht (Stelle sagt nichts); die Gewinn- und Verlustrechnung endet mit dem Jahresüberschuss, wenn die Veränderungen im Anhang stehen. -/
theorem eigenkapital_zwischensummen_und_ende :
    zwischensummeDarfUnterbleiben .klein .betrieblich = .besteht ∧ zwischensummeDarfUnterbleiben .kleinst .ergebnisVorSteuern = .besteht ∧
    zwischensummeDarfUnterbleiben .klein .ergebnisNachSteuern = .ausgeschlossen ∧ zwischensummeDarfUnterbleiben .mittel .betrieblich = .nichtGeregelt ∧
    zwischensummeDarfUnterbleiben .gross .ergebnisNachSteuern = .nichtGeregelt ∧ zwischensummeDarfUnterbleiben .kleinst .finanzergebnis = .besteht ∧
    endposten true = .jahresueberschuss ∧ endposten false = .bilanzgewinn := by decide

/-- § 232 Abs 2: Bestandsveränderung bei Mengen- und Wertänderung: gleiche Menge, höherer Wert zählt; bei Mengenabbau ist sie negativ. -/
theorem eigenkapital_bestandsveraenderung :
    bestandsveraenderung ⟨10, 5⟩ ⟨10, 8⟩ = 30 ∧ bestandsveraenderung ⟨10, 5⟩ ⟨12, 5⟩ = 10 ∧ bestandsveraenderung ⟨10, 5⟩ ⟨4, 5⟩ = -30 ∧
    bestandsveraenderung ⟨10, 5⟩ ⟨10, 5⟩ = 0 ∧ bestandsveraenderung ⟨10, 5⟩ ⟨12, 8⟩ = 46 := by decide

/-- § 234: Nur Steuern, die das Unternehmen als Schuldner zu entrichten hat, gehören nach Satz 1 in den Posten; Satz 2 trifft nur nicht kleine Gesellschaften und nur wesentliche Beträge. Latente Steuern stehen nach
    § 198 Abs 10 im selben Posten. -/
theorem eigenkapital_steuern :
    imSteuerposten .einkommenErtragAlsSchuldner = .besteht ∧ imSteuerposten .einkommenErtragOhneSchuldnereigenschaft = .nichtGeregelt ∧ imSteuerposten .andere = .nichtGeregelt ∧
    steuerertraegeGesondert .mittel true .ja = .besteht ∧ steuerertraegeGesondert .mittel true .nein = .nichtGeregelt ∧ steuerertraegeGesondert .mittel false .ja = .nichtGeregelt ∧
    steuerertraegeGesondert .klein true .ja = .nichtGeregelt ∧ steuerertraegeGesondert .gross true .offen = .offen ∧
    AustrianLawLean.UGB.BilanzAnsatzInhalt.ausweisLatenteSteuern = .steuernVomEinkommenUndErtrag := by decide

/-- § 235 Abs 1: Gesperrt ist der entstandene Gewinn bei Umgründung (oder Übergang nach § 142), beizulegendem Wert und mindestens einer der drei Voraussetzungen; fehlt eines davon, nichts. -/
theorem eigenkapital_sperre :
    gesperrterBetrag .umgruendung true true false false 500 = 500 ∧ gesperrterBetrag .umgruendung true false true false 500 = 500 ∧
    gesperrterBetrag .umgruendung true false false true 500 = 500 ∧ gesperrterBetrag .uebergangNach142 true false false true 500 = 500 ∧
    gesperrterBetrag .umgruendung true false false false 500 = 0 ∧ gesperrterBetrag .umgruendung false true true true 500 = 0 ∧
    gesperrterBetrag .sonstiger true true true true 500 = 0 := by decide

/-- § 235 Abs 1 Schlussteil Satz 2: Die Sperre sinkt um den Abbau des Unterschiedsbetrags, höchstens bis 0. -/
theorem eigenkapital_sperre_abbau :
    gesperrterRestbetrag 500 200 false = 300 ∧ gesperrterRestbetrag 500 500 false = 0 ∧ gesperrterRestbetrag 500 600 false = 0 ∧ gesperrterRestbetrag 500 0 false = 500 := by decide

/-- § 235 Abs 1 Schlussteil Satz 3: Die Auflösung der Kapitalrücklage ändert den Restbetrag nicht (Parameter ohne Wirkung, Wortlaut „unabhängig“). -/
theorem eigenkapital_sperre_ruecklage_unerheblich (u a : Nat) : gesperrterRestbetrag u a true = gesperrterRestbetrag u a false := rfl

/-- § 235 Abs 2 beidseitig: Aktivierte latente Steuern 100; verbleibende auflösbare Rücklagen 60, Gewinnvortrag 30, Verlustvortrag 0 ergeben 90: nicht gedeckt; Gewinnvortrag 40: gedeckt (genau 100); ein Verlustvortrag von 10 bei
    Rücklagen 110 ergibt 100: gedeckt. -/
theorem eigenkapital_latente_steuern_gedeckt :
    latenteSteuernGedeckt 100 60 30 0 = false ∧ latenteSteuernGedeckt 100 60 40 0 = true ∧ latenteSteuernGedeckt 100 110 0 10 = true ∧ latenteSteuernGedeckt 100 109 0 10 = false ∧
    latenteSteuernGedeckt 0 0 0 0 = true := by decide

/-- § 235: Übersteigt die Ausschüttung den nicht gesperrten Bilanzgewinn, ist sie unzulässig; sonst bleibt es offen (kein Umkehrschluss, RS0133532). Abs 2 verletzt: unzulässig. -/
theorem eigenkapital_ausschuettung :
    ausschuettungErgebnis ⟨1000, 300, 701, 0, 0, 0, 0⟩ = .nein ∧ ausschuettungErgebnis ⟨1000, 300, 700, 0, 0, 0, 0⟩ = .offen ∧
    ausschuettungErgebnis ⟨1000, 300, 0, 0, 0, 0, 0⟩ = .offen ∧ ausschuettungErgebnis ⟨1000, 1200, 1, 0, 0, 0, 0⟩ = .nein ∧
    ausschuettungErgebnis ⟨1000, 0, 500, 100, 60, 30, 0⟩ = .nein ∧ ausschuettungErgebnis ⟨1000, 0, 500, 100, 60, 40, 0⟩ = .offen ∧
    ausschuettungErgebnis ⟨1000, 0, 500, 0, (-5), 0, 100⟩ = .offen := by decide

/-- § 234 Satz 2 ist monoton: Verfeinert der Aufrufer „wesentlich“ von `offen` zu `ja` oder `nein`, bleibt eine bereits feststehende Antwort unverändert. -/
theorem eigenkapital_steuerertraege_monoton (k : Klasse) (v : Bool) (w w' : Wertung) (h : Wertung.Verfeinert w w') :
    steuerertraegeGesondert k v w = .offen ∨ steuerertraegeGesondert k v w = steuerertraegeGesondert k v w' := by
  rcases (h : Wertung.Verfeinert w w') with h | h
  · subst h
    cases k <;> cases v <;> cases w' <;> decide
  · subst h; exact Or.inr rfl

/-- § 229 Abs 6: Die Obergrenze der gebundenen Rücklagen (zehn Prozent des Nennkapitals) wird erreicht, nicht nur angenähert: Ein Rest unter einem Tausendstel zählt als ganzer Cent (Aufrunden, „bis … erreicht haben“). Nennkapital 1 Cent bei Satzungsgrenze 1001 Promille ergibt eine Grenze von 2 Cent, nicht von 1. -/
theorem eigenkapital_mindestzuweisung_aufrunden :
    mindestzuweisungBetrag 100000 0 0 1 1001 = 2 ∧ mindestzuweisungBetrag 100000 0 0 1 1000 = 1 ∧ mindestzuweisungBetrag 100000 0 1 1 1001 = 1 := by decide

/-- § 235 Abs 2: Schon bei einem aktivierten Betrag von einem Cent gilt die Grenze: nicht gedeckt, wenn die Rücklagen fehlen. -/
theorem eigenkapital_ausschuettung_kleinster_betrag :
    ausschuettungErgebnis ⟨1000, 0, 500, 1, 0, 0, 0⟩ = .nein ∧ ausschuettungErgebnis ⟨1000, 0, 500, 1, 1, 0, 0⟩ = .offen := by decide

/-- § 229 Abs 7 Satz 2: Die gesetzliche Rücklage ist auflösbar nach denselben Regeln wie Abs 7 Satz 1, unabhängig von freien Rücklagen. -/
theorem eigenkapital_gesetzliche_ruecklage :
    gesetzlicheRuecklageAufloesbar 0 true = .nein ∧ gesetzlicheRuecklageAufloesbar 0 false = .nein ∧ gesetzlicheRuecklageAufloesbar 5 true = .offen ∧ gesetzlicheRuecklageAufloesbar 5 false = .offen := by decide

end AustrianLawLean.UGB.EigenkapitalGuV
