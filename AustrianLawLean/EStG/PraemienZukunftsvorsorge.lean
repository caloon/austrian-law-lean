import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Prämien nach §§ 108d bis 108i EStG 1988: Hochwasser-Sonderprämie, Investitionszuwachsprämie, Lehrlingsausbildungsprämie, Zukunftsvorsorge

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 108d (`NOR40069485`), § 108e (`NOR40051941`), § 108f (`NOR40099707`), § 108g (`NOR40263380`), § 108h (`NOR40263381`), § 108i (`NOR40190146`).

Die §§ 108d bis 108i sind befristete oder ausgelaufene Prämienvorschriften des 8. Teils: die Sonderprämie für die katastrophenbedingte Ersatzbeschaffung nach den Hochwasserschäden des Sommers 2005 (§ 108d), die Investitionszuwachsprämie 2002 bis 2004 (§ 108e), die Lehrlingsausbildungsprämie für Lehrverhältnisse vor dem 28. Juni 2008 und Veranlagungen bis 2012 (§ 108f) und die prämienbegünstigte Zukunftsvorsorge (§§ 108g bis 108i, noch anwendbar). Das Modul rechnet Prozentsätze, Höchstgrenzen, Fristen und die Voraussetzungen als Prüfungen mit ehrlichen Ausgängen (`ja`, `nein`, `offen` bzw. `none`, wo der Text schweigt). Die Prämien- und Erstattungsverfahren über Abgabenkonto, BAO und Verordnungen sind zitiert und begründet nicht modelliert. Vorangehende Prämien (§§ 108 bis 108c) gehören nicht zu diesem Paket.

Zitate:
* **§ 108d EStG 1988:**
  * § 108d Abs 1 Satz 1: „Befristete Sonderprämien für die katastrophenbedingte Ersatzbeschaffung von abnutzbaren Anlagegütern im Zusammenhang mit der Beseitigung von Hochwasserschäden des Sommers 2005 im Sinne des § 10c können geltend machen:“
  * § 108d Abs 1 Z 1: „Steuerpflichtige, soweit sie nicht Gesellschafter einer Gesellschaft sind, bei der die Gesellschafter als Mitunternehmer anzusehen sind,“
  * § 108d Abs 1 Z 2: „Gesellschaften, bei denen die Gesellschafter als Mitunternehmer anzusehen sind.“
  * § 108d Abs 1 Schlussteil: „Voraussetzung ist, dass die Aufwendungen für die Anschaffung oder Herstellung im Wege der Absetzung für Abnutzung (§§ 7 und 8) abgesetzt werden.“
  * § 108d Abs 2 Satz 1: „Es betragen“
  * § 108d Abs 2 Z 1 Satz 1: „die befristete Sonderprämie für die Ersatzbeschaffung von Gebäuden (§ 10c Abs. 1) bei Steuerpflichtigen im Sinne des § 1 5% und bei Steuerpflichtigen im Sinne des § 1 des Körperschaftsteuergesetzes 1988 3% der Aufwendungen.“
  * § 108d Abs 2 Z 1 Satz 2: „Wird die Sonderprämie geltend gemacht, kann für das Gebäude im betreffenden Wirtschaftsjahr keine vorzeitige Abschreibung gemäß § 10c Abs. 1 beansprucht werden;“
  * § 108d Abs 2 Z 2 Satz 1: „die befristete Sonderprämie für die Ersatzbeschaffung von sonstigen Wirtschaftsgütern (§ 10c Abs. 2) bei Steuerpflichtigen im Sinne des § 1 10% und bei Steuerpflichtigen im Sinne des § 1 des Körperschaftsteuergesetzes 1988 5% der Aufwendungen.“
  * § 108d Abs 2 Z 2 Satz 2: „Wird die Sonderprämie geltend gemacht, kann für das sonstige Wirtschaftsgut im betreffenden Wirtschaftsjahr keine vorzeitige Abschreibung gemäß § 10c Abs. 2 beansprucht werden.“
  * § 108d Abs 3 Satz 1: „Die befristeten Sonderprämien können für jeden Kalendermonat geltend gemacht werden.“
  * § 108d Abs 3 Satz 2: „Sie können auch in einer Beilage zur Einkommensteuer-, Körperschaftsteuer- oder Feststellungserklärung (§ 188 der Bundesabgabenordnung) des betreffenden Jahres geltend gemacht werden.“
  * § 108d Abs 3 Satz 3: „Diese Beilage kann überdies bis zum Eintritt der Rechtskraft des Einkommensteuer-, Körperschaftsteuer- oder Feststellungsbescheides nachgereicht werden.“
  * § 108d Abs 4 Satz 1: „Die sich aus dem Verzeichnis ergebenden Prämien sind auf dem Abgabenkonto gutzuschreiben, es sei denn, es ist ein Bescheid gemäß § 201 der Bundesabgabenordnung zu erlassen.“
  * § 108d Abs 4 Satz 2: „Die Gutschrift wirkt auf den Tag der Einreichung des Verzeichnisses zurück.“
  * § 108d Abs 4 Satz 3: „Sowohl die Prämien als auch Rückforderungsansprüche gelten als Abgaben vom Einkommen im Sinne der Bundesabgabenordnung und des Abgabenverwaltungsorganisationsgesetzes.“
  * § 108d Abs 4 Satz 4: „Auf Gutschriften und Rückforderungen sind jene Bestimmungen der Bundesabgabenordnung anzuwenden, die für wiederkehrend zu erhebende, selbst zu berechnende Abgaben gelten.“
  * § 108d Abs 4 Satz 5: „Bei Gesellschaften, die nach bürgerlichem Recht nicht rechtsfähige Personenvereinigungen sind, hat die zusammengefasste Verbuchung der Gebarung mit jenen Abgaben zu erfolgen, die die Beteiligten gemeinsam schulden.“
  * § 108d Abs 5: „Die Prämien sind zu Lasten des Aufkommens an veranlagter Einkommensteuer zu berücksichtigen.“
* **§ 108e EStG 1988:**
  * § 108e Abs 1 Satz 1: „Für den Investitionszuwachs bei prämienbegünstigten Wirtschaftsgütern kann eine Investitionszuwachsprämie von 10% geltend gemacht werden.“
  * § 108e Abs 1 Satz 2: „Voraussetzung ist, dass die Aufwendungen für die Anschaffung oder Herstellung im Wege der Absetzung für Abnutzung (§§ 7 und 8) abgesetzt werden.“
  * § 108e Abs 2 Satz 1: „Prämienbegünstigte Wirtschaftsgüter sind ungebrauchte körperliche Wirtschaftsgüter des abnutzbaren Anlagevermögens.“
  * § 108e Abs 2 Satz 2: „Nicht zu den prämienbegünstigten Wirtschaftsgütern zählen:“
  * § 108e Abs 2 Strich 1: „Gebäude.“
  * § 108e Abs 2 Strich 2: „Geringwertige Wirtschaftsgüter, die gemäß § 13 abgesetzt werden.“
  * § 108e Abs 2 Strich 3: „Personen- und Kombinationskraftwagen, ausgenommen Fahrschulkraftfahrzeuge sowie Kraftfahrzeuge, die zu mindestens 80% der gewerblichen Personenbeförderung dienen.“
  * § 108e Abs 2 Strich 4 Satz 1: „Wirtschaftsgüter, die nicht in einer inländischen Betriebsstätte verwendet werden, die der Erzielung von Einkünften im Sinne des § 2 Abs. 3 Z 1 bis 3 dient.“
  * § 108e Abs 2 Strich 4 Satz 2: „Dabei gelten Wirtschaftsgüter, die auf Grund einer entgeltlichen Überlassung überwiegend im Ausland eingesetzt werden, nicht als in einer inländischen Betriebsstätte verwendet.“
  * § 108e Abs 3 Satz 1: „Der Investitionszuwachs bei prämienbegünstigten Wirtschaftsgütern ist die Differenz zwischen deren Anschaffungs- oder Herstellungskosten der Kalenderjahre 2002, 2003 und 2004 und dem Durchschnitt der Anschaffungs- oder Herstellungskosten dieser Wirtschaftsgüter der letzten drei Wirtschaftsjahre, die vor dem 1. Jänner 2002 bzw. dem 1. Jänner 2003 bzw. dem 1. Jänner 2004 enden.“
  * § 108e Abs 3 Satz 2: „Dabei gilt Folgendes:“
  * § 108e Abs 3 Z 1 Satz 1: „Erstreckt sich die Anschaffung oder Herstellung prämienbegünstigter Wirtschaftsgüter auf mehrere Jahre, sind in die Ermittlung des durchschnittlichen Investitionszuwachses die jeweils zu aktivierenden Teilbeträge der Anschaffungs- oder Herstellungskosten mit einzubeziehen.“
  * § 108e Abs 3 Z 1 Satz 2: „Ändern sich nachträglich die Anschaffungs- oder Herstellungskosten, ist die Investitionszuwachsprämie im Jahr der Änderung entsprechend anzupassen.“
  * § 108e Abs 3 Z 2 Satz 1: „Von der Summe aller Anschaffungs- oder Herstellungskosten der prämienbegünstigten Wirtschaftsgüter sind die Anschaffungs- oder Herstellungskosten jener Wirtschaftsgüter, für die die Begünstigung nach § 10c Abs. 2 oder § 108d Abs. 2 Z 2 geltend gemacht wurde, abzuziehen.“
  * § 108e Abs 3 Z 2 Satz 2: „Der Investitionszuwachs ist höchstens in Höhe der Differenz prämienbegünstigt.“
  * § 108e Abs 4 Satz 1: „Die Prämie kann nur in einer Beilage zur Einkommensteuer-, Körperschaftsteuer- oder Feststellungserklärung (§ 188 BAO) des betreffenden Jahres geltend gemacht werden.“
  * § 108e Abs 4 Satz 2: „Sie kann überdies in einer bis zum Eintritt der Rechtskraft des Einkommensteuer-, Körperschaftsteuer- oder Feststellungsbescheides nachgereichten Beilage geltend gemacht werden.“
  * § 108e Abs 4 Satz 3: „In der Beilage sind die Ermittlung der Bemessungsgrundlage und die daraus ermittelte Investitionszuwachsprämie darzustellen.“
  * § 108e Abs 5 Satz 1: „Die sich aus dem Verzeichnis ergebende Prämie ist auf dem Abgabenkonto gutzuschreiben, es sei denn, es ist ein Bescheid gemäß § 201 BAO zu erlassen.“
  * § 108e Abs 5 Satz 2: „Die Gutschrift wirkt auf den Tag der Einreichung des Verzeichnisses zurück.“
  * § 108e Abs 5 Satz 3: „Sowohl die Prämie als auch eine Prämiennachforderung bzw. Rückforderungsansprüche auf Grund einer geänderten Bemessungsgrundlage gemäß Abs. 3 gelten als Abgabe vom Einkommen im Sinne der Bundesabgabenordnung und des Abgabenverwaltungsorganisationsgesetzes.“
  * § 108e Abs 5 Satz 4: „Auf die Gutschrift sind jene Bestimmungen der Bundesabgabenordnung anzuwenden, die für wiederkehrend zu erhebende, selbst zu berechnende Abgaben gelten.“
  * § 108e Abs 5 Satz 5: „Die Prämie ist zu Lasten des Aufkommens an veranlagter Einkommensteuer zu berücksichtigen.“
* **§ 108f EStG 1988:**
  * § 108f Abs 1: „Sind Aufwendungen (Ausgaben) für die Lehrlingsausbildung als Betriebsausgaben oder Werbungskosten abzuziehen, kann unter den Voraussetzungen der Abs. 2 bis 4 eine Lehrlingsausbildungsprämie geltend gemacht werden.“
  * § 108f Abs 2 Satz 1: „Einem Steuerpflichtigen, der mit einem Lehrling (§ 1 des Berufsausbildungsgesetzes) ein Lehrverhältnis hat, steht in jedem Kalenderjahr (Wirtschaftsjahr), in dem das Lehrverhältnis aufrecht ist, eine Lehrlingsausbildungsprämie in der Höhe von 1 000 Euro zu.“
  * § 108f Abs 2 Satz 2: „Voraussetzung ist, dass das Lehrverhältnis nach der Probezeit in ein definitives Lehrverhältnis umgewandelt wird.“
  * § 108f Abs 2 Satz 3: „Die Fortsetzung eines begonnenen Lehrverhältnisses begründet keinen Anspruch auf eine in einem Kalenderjahr (Wirtschaftsjahr) doppelte Inanspruchnahme der Lehrlingsausbildungsprämie.“
  * § 108f Abs 2 Satz 4: „Der Bundesminister für Finanzen wird ermächtigt, die Lehrlingsprämie für Lehrlinge, die in so genannten Mangelberufen tätig sind, im Einvernehmen mit dem Bundesminister für Wirtschaft und Arbeit durch Verordnung auf bis zu 2 000 Euro zu erhöhen.“
  * § 108f Abs 3 Satz 1: „Für Kalenderjahre (Wirtschaftsjahre), für die ein Lehrlingsfreibetrag gemäß § 124b Z 31 geltend gemacht wird, steht keine Lehrlingsausbildungsprämie zu.“
  * § 108f Abs 3 Satz 2: „Für Lehrlinge im Sinne des § 2 Abs. 4 des land- und forstwirtschaftlichen Berufsausbildungsgesetzes und des § 63 des Land- und Forstarbeiter-Dienstrechtsgesetzes gelten die vorstehenden Bestimmungen sinngemäß.“
  * § 108f Abs 4 Satz 1: „Die Prämien können erst nach Ablauf des jeweiligen Wirtschaftsjahres geltend gemacht werden, spätestens jedoch bis zum Eintritt der Rechtskraft des betreffenden Einkommensteuer-, Körperschaftsteuer- oder Feststellungsbescheides (§ 188 der Bundesabgabenordnung).“
  * § 108f Abs 4 Satz 2: „Die sich aus dem Verzeichnis ergebende Prämie ist auf dem Abgabenkonto gutzuschreiben, es sei denn, es ist ein Bescheid gemäß § 201 BAO zu erlassen.“
  * § 108f Abs 4 Satz 3: „Die Gutschrift wirkt auf den Tag der Einreichung des Verzeichnisses zurück.“
  * § 108f Abs 4 Satz 4: „Die Prämie gilt als Abgabe vom Einkommen im Sinne der Bundesabgabenordnung und des Abgabenverwaltungsorganisationsgesetzes.“
  * § 108f Abs 4 Satz 5: „Auf die Gutschrift sind jene Bestimmungen der Bundesabgabenordnung anzuwenden, die für wiederkehrend zu erhebende, selbst zu berechnende Abgaben gelten.“
  * § 108f Abs 4 Satz 6: „Die Prämie ist zu Lasten des Aufkommens an veranlagter Einkommensteuer zu berücksichtigen.“
  * § 108f Abs 5 Satz 1: „Eine Lehrlingsausbildungsprämie gebührt nur für die Ausbildung von Lehrlingen auf Grund eines Lehrverhältnisses, das vor dem 28. Juni 2008 begonnen hat.“
  * § 108f Abs 5 Satz 2: „Die Lehrlingsausbildungsprämie ist letztmalig bei der Veranlagung für das Kalenderjahr (Wirtschaftsjahr) 2012 anwendbar.“
* **§ 108g EStG 1988:**
  * § 108g Abs 1 Satz 1: „Leistet ein unbeschränkt Steuerpflichtiger (§ 1 Abs. 2) Beiträge zu einer Zukunftsvorsorgeeinrichtung, wird ihm unter den nachstehenden Voraussetzungen auf Antrag Einkommensteuer (Lohnsteuer) erstattet:“
  * § 108g Abs 1 Z 1: „Der Steuerpflichtige bezieht keine gesetzliche Alterspension.“
  * § 108g Abs 1 Z 2: „Der Steuerpflichtige gibt eine Erklärung ab, in der er sich unwiderruflich verpflichtet, für einen Zeitraum von mindestens zehn Jahren ab Einzahlung des ersten Beitrages auf eine Rückzahlung des aus den geleisteten Beiträgen resultierenden Anspruches zu verzichten.“
  * § 108g Abs 1 Z 3 Satz 1: „Hat der Steuerpflichtige im Zeitpunkt der Antragstellung das 50. Lebensjahr vollendet, kann er sich auch wahlweise unwiderruflich verpflichten, zu verzichten“
  * § 108g Abs 1 Z 3 lit a: „auf eine Rückzahlung des aus den geleisteten Beiträgen resultierenden Anspruchs bis zum Bezug einer gesetzlichen Alterspension und“
  * § 108g Abs 1 Z 3 lit b: „auf eine Verfügung im Sinne des § 108i Abs. 1 Z 1 im Falle des Bezuges einer gesetzlichen Alterspension vor Ablauf von zehn Jahren (Z 2).“
  * § 108g Abs 1 Schlussteil Satz 1: „Die Erstattung erfolgt mit einem Pauschalbetrag, der sich nach einem Prozentsatz der im jeweiligen Kalenderjahr geleisteten Prämie bemisst.“
  * § 108g Abs 1 Schlussteil Satz 2: „Der Prozentsatz beträgt 2,75% zuzüglich des nach § 108 Abs. 1 ermittelten Prozentsatzes.“
  * § 108g Abs 1 Schlussteil Satz 3: „Von der Erstattung ausgenommen sind Einmalprämien im Sinne des § 108i Abs. 1 Z 2 und 3.“
  * § 108g Abs 2: „Die Einkommensteuer (Lohnsteuer) darf dem Steuerpflichtigen jährlich insgesamt nur für Leistungen im Ausmaß von 1,53% des Sechsunddreißigfachen der Höchstbeitragsgrundlage zur Sozialversicherung (§ 45 Abs. 1 ASVG) für einen Kalendermonat erstattet werden.“
  * § 108g Abs 3 Satz 1: „Der Steuerpflichtige hat die Erstattung auf dem amtlichen Vordruck im Wege der Zukunftsvorsorgeeinrichtung zu beantragen und dabei zu erklären, dass die in Abs. 1 und 2 angeführten Voraussetzungen vorliegen.“
  * § 108g Abs 3 Satz 2: „Diese Abgabenerklärung ist mit dem Antrag auf Abschluss auf Widmung des Beitrages, wofür Einkommensteuer (Lohnsteuer) erstattet werden soll, abzugeben.“
  * § 108g Abs 3 Satz 3: „In der Abgabenerklärung ist die Sozialversicherungsnummer des Antragstellers anzuführen.“
  * § 108g Abs 3 Satz 4: „Wurde eine Sozialversicherungsnummer nicht vergeben, ist das Geburtsdatum anstelle der Sozialversicherungsnummer anzuführen.“
  * § 108g Abs 4 Satz 1: „Die pauschale Erstattung erfolgt durch jenen Rechtsträger, bei dem der Antrag im Sinne des Abs. 3 abzugeben ist.“
  * § 108g Abs 4 Satz 2: „Dieser Rechtsträger fordert den zu erstattenden Steuerbetrag beim Finanzamt für Großbetriebe an.“
  * § 108g Abs 4 Satz 3: „Die Anforderung hat bis spätestens Ende Februar im Wege des Datenträgeraustausches oder der automationsunterstützten Datenübermittlung zu erfolgen und die im Antrag und der Erklärung nach Abs. 3 angegebenen Daten zu enthalten.“
  * § 108g Abs 4 Satz 4: „Das Finanzamt überweist den jeweiligen Rechtsträgern die pauschalen Erstattungsbeträge.“
  * § 108g Abs 4 Satz 5: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt der Meldung und das Verfahren des Datenträgeraustausches und der automationsunterstützten Datenübermittlung mit Verordnung festzulegen.“
  * § 108g Abs 4 Satz 6: „In der Verordnung kann vorgesehen werden, dass sich der Rechtsträger einer bestimmten geeigneten öffentlich-rechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen hat.“
  * § 108g Abs 5 Satz 1: „Zu Unrecht erstattete Einkommensteuer (Lohnsteuer) ist vom Steuerpflichtigen rückzufordern.“
  * § 108g Abs 5 Satz 2: „Als zu Unrecht erstattet gelten auch Erstattungsbeträge, wenn der Steuerpflichtige nach Ablauf eines Zeitraumes von mindestens zehn Jahren eine Verfügung im Sinne des § 108i Abs. 1 Z 1 trifft.“
  * § 108g Abs 5 Satz 3: „Ist aus diesem Grund zu Unrecht erstattete Steuer rückzufordern, so reduziert sich der zurückzufordernde Betrag auf die Hälfte.“
  * § 108g Abs 5 Satz 4: „Gleichzeitig damit ist eine Nachversteuerung, der auf den Steuerpflichtigen im Rahmen der Zukunftsvorsorgeeinrichtung entfallenden Kapitalerträge unter Zugrundelegung eines Steuersatzes von 27,5% vorzunehmen.“
  * § 108g Abs 5 Satz 5: „Diese Nachversteuerung tritt bei der Veräußerung von Anteilen an Pensionsinvestmentfonds oder deren Rücklösung im Sinne des § 108i Abs. 1 Z 1 an die Stelle einer Besteuerung gemäß § 27 Abs. 3.“
  * § 108g Abs 5 Satz 6: „Die zurückzufordernden und nachzuversteuernden Beträge sind durch den Rechtsträger einzubehalten.“
  * § 108g Abs 5 Satz 7: „Der Rechtsträger hat die einbehaltenen Beträge spätestens am 15. Tag des auf die Rückforderung (Nachversteuerung) zweitfolgenden Kalendermonates an das Finanzamt für Großbetriebe abzuführen.“
  * § 108g Abs 6: „Einkommensteuer-(Lohnsteuer-)Erstattungen und Rückforderungsansprüche gelten als Abgaben im Sinne der Bundesabgabenordnung.“
  * § 108g Abs 7: „§ 108 Abs. 9 ist anzuwenden.“
* **§ 108h EStG 1988:**
  * § 108h Abs 1 Satz 1: „Die Einrichtung für Zukunftsvorsorge muss folgende Voraussetzungen erfüllen:“
  * § 108h Abs 1 Z 1 Satz 1: „Die Veranlagung der Zukunftsvorsorgebeiträge und der an die Zukunftsvorsorgeeinrichtung überwiesenen Prämien erfolgt im Wege von“
  * § 108h Abs 1 Z 1 lit a: „Pensionsinvestmentfonds im Sinne des § 168 des Investmentfondsgesetzes 2011 und/oder“
  * § 108h Abs 1 Z 1 lit b: „Betrieblichen Vorsorgekassen (§ 18 Abs. 1 BMSVG) und/oder“
  * § 108h Abs 1 Z 1 lit c: „Versicherungsunternehmen mit Sitz in einem EWR-Vertragsstaat, die die Rentenversicherung betreiben.“
  * § 108h Abs 1 Z 2 Satz 1: „Die Veranlagung der Zukunftsvorsorgebeiträge und der an die Zukunftsvorsorgeeinrichtung überwiesenen Prämien hat zu erfolgen“
  * § 108h Abs 1 Z 2 lit a: „für Vertragsabschlüsse vor dem 1. Jänner 2010 zu mindestens 30% in Aktien.“
  * § 108h Abs 1 Z 2 lit b Satz 1: „für Vertragsabschlüsse zwischen dem 31. Dezember 2009 und dem 1. August 2013 sowie für Vertragsabschlüsse vor dem 1. Jänner 2010, wenn eine Erklärung gemäß § 108h Abs. 1 Z 2 lit. b in der Fassung BGBl. I Nr. 151/2009 abgegeben worden ist, nach dem Lebenszyklusmodell zu mindestens“
  * § 108h Abs 1 Z 2 lit b Strich 1: „30% in Aktien bei Steuerpflichtigen, die am 31. Dezember des Vorjahres das fünfundvierzigste Lebensjahr noch nicht vollendet haben;“
  * § 108h Abs 1 Z 2 lit b Strich 2: „25% in Aktien bei Steuerpflichtigen, die am 31. Dezember des Vorjahres das fünfundvierzigste Lebensjahr vollendet und das fünfundfünfzigste Lebensjahr noch nicht vollendet haben;“
  * § 108h Abs 1 Z 2 lit b Strich 3: „15% in Aktien bei Steuerpflichtigen, die am 31. Dezember des Vorjahres das fünfundfünfzigste Lebensjahr vollendet haben.“
  * § 108h Abs 1 Z 2 lit c Satz 1: „für Vertragsabschlüsse nach dem 31. Juli 2013“
  * § 108h Abs 1 Z 2 lit c Strich 1: „mindestens zu 15% und höchstens zu 60% in Aktien bei Steuerpflichtigen, die am 31. Dezember des Vorjahres das fünfzigste Lebensjahr noch nicht vollendet haben;“
  * § 108h Abs 1 Z 2 lit c Strich 2: „mindestens zu 5% und höchstens zu 50% in Aktien bei Steuerpflichtigen, die am 31. Dezember des Vorjahres das fünfzigste Lebensjahr vollendet haben.“
  * § 108h Abs 1 Z 2 lit d Satz 1: „nach lit. c, wenn der Steuerpflichtige bis zum Ablauf der vertraglich vereinbarten Laufzeit gegenüber der Zukunftsvorsorgeeinrichtung eine entsprechende unwiderrufliche Erklärung abgibt.“
  * § 108h Abs 1 Z 2 lit d Satz 2: „Die Abgabe einer derartigen Erklärung führt weder zur Kündigung des bestehenden Vertrages noch zum Abschluss eines neuen Vertrages; die Mindestlaufzeit gemäß § 108g Abs. 1 Z 2 wird dadurch nicht berührt. Abs. 3 Z 4 und 5 sind sinngemäß anzuwenden.“
  * § 108h Abs 1 Z 2 lit d Satz 3: „Die Zukunftsvorsorgeeinrichtung hat die Veranlagung entsprechend der Erklärung ab dem Ende der Mindestlaufzeit gemäß § 108g Abs. 1 Z 2, im Falle einer späteren Erklärung ab der Abgabe der Erklärung, anzupassen.“
  * § 108h Abs 1 Z 2 lit d Satz 4: „Die Zukunftsvorsorgeeinrichtung hat dem Steuerpflichtigen eine Urkunde über den geänderten Inhalt des Zukunftsvorsorgevertrages auszustellen.“
  * § 108h Abs 1 Z 2 Schlussteil Satz 1: „Für die Berechnung der Aktienquote einer Zukunftsvorsorgeeinrichtung ist der Tageswert der gesamten Veranlagungen dem Tageswert der darin enthaltenen Aktien gegenüberzustellen.“
  * § 108h Abs 1 Z 2 Schlussteil Satz 2: „Für die Berechnung der Aktienquote ist auf die wirtschaftliche Zurechnung der Aktien gemäß den unternehmensrechtlichen Rechnungslegungsvorschriften abzustellen.“
  * § 108h Abs 1 Z 2 Schlussteil Satz 3: „Die Aktienquote ist auf Basis eines Jahresdurchschnittes zu ermitteln.“
  * § 108h Abs 1 Z 2 Schlussteil Satz 4: „Im Falle einer Unterdeckung am Ende des Geschäftsjahres hat innerhalb einer zweimonatigen Übergangsfrist eine Aufstockung zu erfolgen.“
  * § 108h Abs 1 Z 3 Satz 1: „Die Veranlagung hat in Aktien zu erfolgen, die an einem geregelten Markt einer in einem Mitgliedstaat der Europäischen Union oder in einem Staat des Europäischen Wirtschaftsraumes gelegenen Börse erstzugelassen sind.“
  * § 108h Abs 1 Z 3 Satz 2: „Der Anteil der Börsekapitalisierung der in diesem Staat erstzugelassenen Aktien darf in einem mehrjährigen Zeitraum 40% des Bruttoinlandsproduktes dieses Staates nicht übersteigen.“
  * § 108h Abs 1 Z 3 Satz 3: „Das gilt für Veranlagungen gemäß Z 2 lit. a und b zu 100%; für Veranlagungen gemäß Z 2 lit. c und d zu mindestens 60% der tatsächlich gehaltenen Aktien.“
  * § 108h Abs 1 Z 4: „Die Zukunftsvorsorgeeinrichtung schüttet keine Gewinne aus.“
  * § 108h Abs 1 Z 5 Satz 1: „Die Einrichtung oder ein zur Abgabe einer Garantie berechtigtes Kreditinstitut aus dem EWR-Raum garantiert, dass im Falle einer Verrentung der für die Verrentung zur Verfügung stehende Auszahlungsbetrag nicht geringer ist als die Summe der vom Steuerpflichtigen eingezahlten Beiträge zuzüglich der für diesen Steuerpflichtigen gutgeschriebenen Prämien im Sinne des § 108g.“
  * § 108h Abs 1 Z 5 Satz 2: „Die Garantie erlischt, wenn der Steuerpflichtige eine Verfügung im Sinne des § 108i Abs. 1 Z 1 trifft.“
  * § 108h Abs 2 Satz 1: „Mitarbeitervorsorgekassen (§ 18 Abs. 1 BMSVG) sind abweichend von § 28 BMSVG für Zwecke gemäß Abs. 1 berechtigt, zusätzliche Veranlagungsgemeinschaften zu bilden.“
  * § 108h Abs 2 Satz 2: „Die §§ 18 Abs. 2, 19, 20 Abs. 1 und 4, 21 bis 23, 27 Abs. 1 bis 4, 28 und 29 sowie 31 bis 45 und § 30 BMSVG mit Ausnahme von Abs. 3 Z 5 sind für die Verwaltung von Zukunftsvorsorgebeiträgen sinngemäß anzuwenden.“
  * § 108h Abs 2 Satz 3: „§ 20 Abs. 2 und 3 BMSVG sind für die Verwaltung von Zukunftsvorsorgebeiträgen nur insoweit anzuwenden, als die Mitarbeitervorsorgekasse selbst die in § 108h Abs. 1 Z 3 genannte Garantie oder eine zusätzliche Zinsgarantie gewährt.“
  * § 108h Abs 2 Satz 4: „§ 25 BMSVG ist mit der Maßgabe anzuwenden, dass in Z 2 an Stelle der vom Arbeitgeber geleisteten Beiträge die Zukunftsvorsorgebeiträge treten.“
  * § 108h Abs 2 Satz 5: „§ 1 Abs. 1 Z 21 BWG ist mit der Maßgabe anzuwenden, dass Mitarbeitervorsorgekassen zusätzlich berechtigt sind, Zukunftsvorsorgebeiträge hereinzunehmen und zu veranlagen (Zukunftsvorsorgegeschäft).“
  * § 108h Abs 2 Satz 6: „§ 93 Abs. 3d Z 2 BWG ist mit der Maßgabe anzuwenden, dass sich der Höchstbetrag beim Zukunftsvorsorgegeschäft jeweils auf den Begünstigten der Zukunftsvorsorge bezieht.“
  * § 108h Abs 3 Satz 1: „Bei Vertragsabschlüssen nach dem 31. Juli 2013 haben Versicherungsunternehmen gemäß Abs. 1 Z 1 lit. c den Steuerpflichtigen vor Abgabe seiner Vertragserklärung schriftlich zu informieren über“
  * § 108h Abs 3 Z 1: „die Höhe der in den Beiträgen enthaltenen Kosten; dabei sind die Abschlusskosten als einheitlicher Gesamtbetrag und die übrigen Kosten als Gesamtbetrag unter Angabe der jeweiligen Laufzeit auszuweisen,“
  * § 108h Abs 3 Z 2: „mögliche sonstige Kosten, insbesondere Kosten, die einmalig oder aus besonderem Anlass entstehen können und Kosten, die für eine prämienfreie Vertragsführung verrechnet werden,“
  * § 108h Abs 3 Z 3: „den Betrag, der veranlagt wird und veranlagt bleibt, unter Angabe der jeweiligen Laufzeit,“
  * § 108h Abs 3 Z 4: „die gesetzlichen Vorgaben zur Veranlagung gemäß Abs. 1 Z 2 lit. c sowie zur Veranlagung in Aktien gemäß Abs. 1 Z 3,“
  * § 108h Abs 3 Z 5: „die Veranlagungsstrategie, die Art der Zusammensetzung der Kapitalanlagen und deren Auswirkungen auf den konkreten Vertrag, insbesondere die damit verbundenen Chancen und Risiken sowie die allfällige Möglichkeit zum Einsatz von Absicherungsinstrumenten und die damit verbundenen Vor- und Nachteile und“
  * § 108h Abs 3 Z 6: „die Rechnungsgrundlagen (Sterbetafel, Rechnungszins) zur Berechnung einer allfälligen Rente und die damit verbundenen Chancen und Risiken; insbesondere ist der Steuerpflichtige darüber zu informieren, ob die Höhe der Rentenzahlungen garantiert ist.“
  * § 108h Abs 3 Schlussteil Satz 1: „Diese Informationen gelten als solche im Sinne des § 135c VAG 2016, in der jeweils geltenden Fassung.“
  * § 108h Abs 3 Schlussteil Satz 2: „Weitere gesetzliche Informationspflichten bleiben unberührt.“
  * § 108h Abs 4: „Für Betriebliche Vorsorgekassen gemäß Abs. 1 Z 1 lit. b gelten Abs. 3 Z 1 bis 5 sinngemäß.“
* **§ 108i EStG 1988:**
  * § 108i Abs 1 Satz 1: „Nach einem Zeitraum von mindestens zehn Jahren ab Einzahlung des ersten Beitrages (§ 108g Abs. 1) kann der Steuerpflichtige“
  * § 108i Abs 1 Z 1 Satz 1: „die Auszahlung der aus seinen Beiträgen resultierenden Ansprüche verlangen.“
  * § 108i Abs 1 Z 1 Satz 2: „In diesem Fall treten die Rechtsfolgen des § 108g Abs. 5 ein,“
  * § 108i Abs 1 Z 2: „die Übertragung seiner Ansprüche auf eine andere Zukunftsvorsorgeeinrichtung verlangen,“
  * § 108i Abs 1 Z 3 Satz 1: „die Überweisung seiner Ansprüche“
  * § 108i Abs 1 Z 3 lit a: „an ein Versicherungsunternehmen seiner Wahl als Einmalprämie für eine vom Steuerpflichtigen nachweislich abgeschlossene Pensionszusatzversicherung (§ 108b), wobei abweichend von § 108b Abs. 1 Z 2 vorgesehen werden kann, dass die Zusatzpension frühestens mit Vollendung des 40. Lebensjahres auszuzahlen ist,“
  * § 108i Abs 1 Z 3 lit b: „an ein Kreditinstitut seiner Wahl zum ausschließlichen Zwecke des Erwerbes von Anteilen an einem Pensionsinvestmentfonds durch Abschluss eines unwiderruflichen Auszahlungsplanes gemäß § 174 Abs. 2 Z 2 des Investmentfondsgesetzes 2011,“
  * § 108i Abs 1 Z 3 lit c: „an eine Pensionskasse, bei der der Anwartschaftsberechtigte bereits Berechtigter im Sinne des § 5 des Pensionskassengesetzes (PKG) ist, als Beitrag gemäß § 15 Abs. 3 Z 10 PKG,“
  * § 108i Abs 1 Z 3 lit d: „an eine Betriebliche Kollektivversicherung gemäß § 93 des VAG 2016, bei der der Anwartschaftsberechtigte bereits Berechtigter ist,“
  * § 108i Abs 1 Z 3 lit e: „an ein Versicherungsunternehmen seiner Wahl als Einmalprämie für eine vom Steuerpflichtigen nachweislich abgeschlossene selbständige Pflegeversicherung, bei der ein Rückkauf oder eine Kapitalabfindung ausgeschlossen ist und die Leistung der Pflegeversicherung an einen Anspruch auf Pflegegeld gemäß dem Bundespflegegeldgesetz, BGBl. Nr. 110/1993, geknüpft ist“
  * § 108i Abs 1 Schlussteil: „verlangen.“
  * § 108i Abs 2 Satz 1: „Bei Veranlagungen in Pensionsinvestmentsfondsanteile, die die Voraussetzungen des § 108h Abs. 1 erfüllen, sind abweichend von § 174 Abs. 2 des Investmentfondsgesetzes 2011 Verfügungen gemäß Abs. 1 zulässig.“
  * § 108i Abs 2 Satz 2: „Abweichend von § 23g Abs. 2 InvFG 1993 sind Übertragungen von Veranlagungen in Pensionsinvestmentsfondsanteile, die die Voraussetzungen des § 108h Abs. 1 nicht erfüllen, in Zukunftsvorsorgeeinrichtungen (§ 108h Abs. 1) bis zum 31. Dezember 2005 zulässig.“
  * § 108i Abs 2 Satz 3: „Der Übertragungsbetrag gilt nicht als Beitrag zu einer Zukunftsvorsorgeeinrichtung im Sinne des § 108g Abs. 1.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 108d (0 Treffer), § 108e (0 Treffer), § 108f (0 Treffer), § 108g (0 Treffer), § 108h (0 Treffer), § 108i (0 Treffer). 0 Treffer heißt nur, dass das RIS (Justiz) unter diesen Normen nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Entscheidung abgefragt). Offene Wortlautfragen, vom Modell nicht entschieden:**

* § 108h Abs 1 Z 2 lit b Satz 1 nennt „zwischen dem 31. Dezember 2009 und dem 1. August 2013“; lit a gilt für Abschlüsse „vor dem 1. Jänner 2010“, lit c für Abschlüsse „nach dem 31. Juli 2013“. Werden die Randtage eingeschlossen, treffen am 31. Dezember 2009 lit a und lit b und am 1. August 2013 lit b und lit c zusammen (Ergebnis `mehrdeutig`); werden sie ausgeschlossen, bleibt je Tag ein Band (`zwischen_lesarten`). Die Erklärung nach lit b ersetzt für frühere Verträge das Band der lit a, die Erklärung nach lit d stellt ab `anpassungAb` auf lit c um; das Modell liest „sowie für Vertragsabschlüsse vor dem 1. Jänner 2010, wenn eine Erklärung … abgegeben worden ist“ als Ersetzung, nicht als zusätzliche Anforderung.
* § 108h Abs 1 Z 2 lit d Satz 1 verlangt die Erklärung „bis zum Ablauf der vertraglich vereinbarten Laufzeit“; was bei einer späteren Erklärung gilt, sagt der Text nicht. Das Modell lässt sie ohne Wirkung (`geltendesBand`, Parameter `laufzeitEnde`).
* § 108g Abs 4 Satz 3 verlangt die Anforderung „bis spätestens Ende Februar“, ohne das Jahr zu nennen (`anforderungRechtzeitig` führt es als Parameter).
* § 108g Abs 5 Satz 1 bis 3 kennt die Rückforderung bei einer Verfügung nach mindestens zehn Jahren (halber Betrag); zur Verfügung vor Ablauf von zehn Jahren sagt § 108g selbst nichts Eigenes zur Höhe, § 108i Abs 1 Satz 1 lässt Verfügungen erst nach Ablauf zu.
* § 108e Abs 3 Z 2 Satz 2 begrenzt den Investitionszuwachs „höchstens in Höhe der Differenz“; nach Z 2 Satz 1 ist die Differenz schon um die Kosten der Wirtschaftsgüter mit anderer Begünstigung vermindert, der Zusatz ändert daher nichts (`differenz_hoechstens_zuwachs`).

## Befunde

* Der Anspruch auf die Hochwasser-Sonderprämie ist `offen`, solange der Zusammenhang mit den Hochwasserschäden offen ist, und `nein` für den einzelnen Gesellschafter einer Mitunternehmer-Gesellschaft, auch bei offenem Zusammenhang (`sonderpraemie_berechtigt_beispiele`). Die Sätze betragen 5 % bzw. 3 % (Gebäude) und 10 % bzw. 5 % (sonstige Wirtschaftsgüter) (`sonderpraemie_beispiele`).
* Bei Kraftwagen genügen genau 80 % gewerbliche Personenbeförderung, 79 % schließen aus; eine offene Auslandsüberlassung wird von einem feststehenden Ausschluss geschlagen (`praemienbeguenstigt_beispiele`).
* Die Lehrlingsausbildungsprämie steht für ein Lehrverhältnis, das am 27. Juni 2008 begann, noch zu, für eines vom 28. Juni 2008 nicht; die Veranlagung 2012 ist die letzte (`lehrlingspraemie_beispiele`). Eine Verordnung kann die Prämie nur auf höchstens 2 000 Euro anheben (`praemienhoehe_grenzen`).
* Die Erstattung der Zukunftsvorsorge hängt an einem Pauschalsatz (2,75 % zuzüglich des Satzes nach § 108 Abs 1) und an der Höchstleistung von 1,53 % des Sechsunddreißigfachen der monatlichen Höchstbeitragsgrundlage; darüber hinausgehende Beiträge erhöhen die Erstattung nicht (`erstattung_beispiele`). Die Verzichtserklärung bis zur Alterspension (Z 3) ist erst ab 50 Jahren möglich (`zukunftsvorsorge_beispiele`). Die Abfuhrfrist des Rechtsträgers endet am 15. des zweitfolgenden Monats, über den Jahreswechsel hinweg richtig (`rueckforderung_beispiele`).
* Eine Verfügung ist am zehnten Jahrestag der ersten Einzahlung erstmals verlangbar (`verfuegung_beispiele`); nur die Auszahlung (Z 1) löst die Rechtsfolgen des § 108g Abs 5 aus.

**Annahmen:** Der Antrag nach § 108g Abs 1 Satz 1 und Abs 3 ist nicht als Voraussetzung geprüft. Die Jahre 2002 bis 2004 des § 108e Abs 3 sind Kalenderjahre; Wirtschaftsjahre werden nicht einzeln geprüft. Prozent- und Bruchteilsrechnungen sind auf ganze Cent abgerundet, weil der Text die Rundung nicht regelt. Der Durchschnitt der Anschaffungs- oder Herstellungskosten (§ 108e Abs 3) ist die auf ganze Cent abgerundete Summe geteilt durch drei. „Bis zur Rechtskraft“, „bis spätestens Ende Februar“ und „bis zum 31. Dezember 2005“ schließen den genannten Tag ein. Die Zehnjahresfrist (§ 108i) und die Zweimonatsfrist (§ 108h) sind kalendarisch vom Ausgangstag gerechnet (`Datum.plusJahre`, `Datum.plusMonate`). Das Alter bei der Antragstellung und am 31. Dezember des Vorjahres ist in vollendeten Jahren angegeben. Der Prozentsatz nach § 108 Abs 1, die Höchstbeitragsgrundlage und der Verordnungsbetrag für Mangelberufe sind Parameter; die Verordnung nach § 108f Abs 2 Satz 4 ist nicht abgefragt. Der Jahresdurchschnitt der Aktienquote ist als Durchschnitt der Tageswerte gelesen. Die Rechtsformen nach § 108h Abs 1 Z 1 lit a und b sind nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p108d/abs4/satz3: Qualifikation der Prämien und Rückforderungsansprüche als Abgaben vom Einkommen im Sinn der BAO und des AVOG: Einordnungsvorschrift ohne Rechenregel.
* @nicht-modelliert p108d/abs4/satz4: Verweis auf die Bestimmungen der BAO für wiederkehrend zu erhebende, selbst zu berechnende Abgaben: Verweisungsnorm, deren Inhalt in der BAO steht.
* @nicht-modelliert p108d/abs4/satz5: Zusammengefasste Verbuchung der Gebarung bei nicht rechtsfähigen Gesellschaften: Buchungsvorschrift ohne Rechenregel.
* @nicht-modelliert p108d/abs5: Die Prämien werden zu Lasten des Aufkommens an veranlagter Einkommensteuer berücksichtigt: Zuordnung zu einer Aufkommensart ohne Verteilungsregel (die Aufteilung 25/75 steht erst in § 109).
* @nicht-modelliert p108e/abs5/satz3: Qualifikation der Prämie und der Nachforderungs- bzw. Rückforderungsansprüche als Abgabe vom Einkommen im Sinn der BAO und des AVOG: Einordnungsvorschrift ohne Rechenregel.
* @nicht-modelliert p108e/abs5/satz4: Verweis auf die Bestimmungen der BAO für wiederkehrend zu erhebende, selbst zu berechnende Abgaben: Verweisungsnorm, deren Inhalt in der BAO steht.
* @nicht-modelliert p108e/abs5/satz5: Die Prämie wird zu Lasten des Aufkommens an veranlagter Einkommensteuer berücksichtigt: Zuordnung zu einer Aufkommensart ohne Verteilungsregel.
* @nicht-modelliert p108f/abs4/satz4: Qualifikation der Prämie als Abgabe vom Einkommen im Sinn der BAO und des AVOG: Einordnungsvorschrift ohne Rechenregel.
* @nicht-modelliert p108f/abs4/satz5: Verweis auf die Bestimmungen der BAO für wiederkehrend zu erhebende, selbst zu berechnende Abgaben: Verweisungsnorm, deren Inhalt in der BAO steht.
* @nicht-modelliert p108f/abs4/satz6: Die Prämie wird zu Lasten des Aufkommens an veranlagter Einkommensteuer berücksichtigt: Zuordnung zu einer Aufkommensart ohne Verteilungsregel.
* @nicht-modelliert p108g/abs3/satz1: Der Antrag ist auf dem amtlichen Vordruck im Wege der Zukunftsvorsorgeeinrichtung zu stellen und enthält die Erklärung, dass die Voraussetzungen vorliegen: Formvorschrift ohne Rechenregel (die Voraussetzungen selbst sind in `erstattungVoraussetzungen` geprüft).
* @nicht-modelliert p108g/abs3/satz2: Die Abgabenerklärung ist mit dem Antrag auf Abschluss auf Widmung des Beitrages abzugeben: Formvorschrift zum Zeitpunkt der Abgabe ohne prüfbaren Zeitpunkt im Text.
* @nicht-modelliert p108g/abs4/satz1: Die pauschale Erstattung erfolgt durch den Rechtsträger, bei dem der Antrag abzugeben ist: Zuständigkeitsvorschrift ohne Rechenregel.
* @nicht-modelliert p108g/abs4/satz2: Der Rechtsträger fordert den Betrag beim Finanzamt für Großbetriebe an: Zuständigkeitsvorschrift ohne Rechenregel.
* @nicht-modelliert p108g/abs4/satz4: Das Finanzamt überweist den Rechtsträgern die pauschalen Erstattungsbeträge: Verfahrensvorschrift ohne Frist und ohne Rechenregel.
* @nicht-modelliert p108g/abs4/satz5: Verordnungsermächtigung des Bundesministers für Finanzen (Inhalt der Meldung, Datenträgeraustausch): Ermächtigung ohne eigene Rechenregel.
* @nicht-modelliert p108g/abs4/satz6: Verordnungsermächtigung für eine bestimmte Übermittlungsstelle: Ermächtigung ohne eigene Rechenregel.
* @nicht-modelliert p108g/abs5/satz5: Die Nachversteuerung tritt bei der Veräußerung von Anteilen an Pensionsinvestmentfonds oder deren Rücklösung an die Stelle einer Besteuerung nach § 27 Abs 3: Abgrenzung zu § 27, der hier nicht modelliert ist; im Modell ist nur die Nachversteuerung mit 27,5 % gerechnet.
* @nicht-modelliert p108g/abs5/satz6: Die zurückzufordernden und nachzuversteuernden Beträge sind durch den Rechtsträger einzubehalten: Pflichtenzuweisung ohne Rechenregel.
* @nicht-modelliert p108g/abs6: Erstattungen und Rückforderungsansprüche gelten als Abgaben im Sinn der BAO: Einordnungsvorschrift ohne Rechenregel.
* @nicht-modelliert p108g/abs7: Verweis auf § 108 Abs 9: Verweisungsnorm; § 108 gehört nicht zu diesem Paket.
* @nicht-modelliert p108h/abs1/z2/litd/satz2: Die Erklärung führt weder zur Kündigung noch zu einem neuen Vertrag; die Mindestlaufzeit bleibt unberührt; Abs 3 Z 4 und 5 sind sinngemäß anzuwenden: Klarstellung und Verweis ohne Rechenregel (Abs 3 Z 4 und 5 sind in `informationVollstaendigVersicherung` modelliert).
* @nicht-modelliert p108h/abs1/z2/litd/satz4: Die Zukunftsvorsorgeeinrichtung hat dem Steuerpflichtigen eine Urkunde über den geänderten Inhalt des Vertrages auszustellen: Formpflicht ohne Rechenregel.
* @nicht-modelliert p108h/abs1/z2/s1/satz2: Für die Aktienquote ist auf die wirtschaftliche Zurechnung der Aktien gemäß den unternehmensrechtlichen Rechnungslegungsvorschriften abzustellen: Verweis auf das Rechnungslegungsrecht ohne eigene Rechenregel.
* @nicht-modelliert p108h/abs2/satz1: Mitarbeitervorsorgekassen dürfen abweichend von § 28 BMSVG zusätzliche Veranlagungsgemeinschaften bilden: Befugnisnorm zum BMSVG ohne Rechenregel.
* @nicht-modelliert p108h/abs2/satz2: Sinngemäße Anwendung einer Liste von Bestimmungen des BMSVG: Verweisungsnorm, deren Inhalt im BMSVG steht.
* @nicht-modelliert p108h/abs2/satz3: Anwendung von § 20 Abs 2 und 3 BMSVG nur, soweit die Kasse die Garantie oder eine Zinsgarantie gewährt: Verweisungsnorm zum BMSVG.
* @nicht-modelliert p108h/abs2/satz4: Maßgabe zu § 25 BMSVG (Zukunftsvorsorgebeiträge statt Arbeitgeberbeiträgen): Verweisungsnorm zum BMSVG.
* @nicht-modelliert p108h/abs2/satz5: Maßgabe zu § 1 Abs 1 Z 21 BWG (Zukunftsvorsorgegeschäft): Verweisungsnorm zum BWG.
* @nicht-modelliert p108h/abs2/satz6: Maßgabe zu § 93 Abs 3d Z 2 BWG (Höchstbetrag je Begünstigten): Verweisungsnorm zum BWG.
* @nicht-modelliert p108h/abs3/s1/satz1: Die Informationen gelten als solche im Sinn des § 135c VAG 2016: Verweisungsnorm zum VAG.
* @nicht-modelliert p108h/abs3/s1/satz2: Weitere gesetzliche Informationspflichten bleiben unberührt: Vorbehaltsklausel ohne Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 108d bis 108i EStG 1988 (Hochwasser-Sonderprämie, Investitionszuwachsprämie, Lehrlingsausbildungsprämie, Zukunftsvorsorge) | `sonderpraemie_beispiele`, `praemienbeguenstigt_beispiele`, `lehrlingspraemie_beispiele`, `erstattung_beispiele`, `zwischen_lesarten`, `verfuegung_beispiele`

namespace AustrianLawLean.EStG.PraemienZukunftsvorsorge

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Gemeinsame Bausteine der Prämienverfahren (§ 108d Abs 3 und 4, § 108e Abs 4 und 5, § 108f Abs 4) -/

/-- „Bis zum Eintritt der Rechtskraft“ des Einkommensteuer-, Körperschaftsteuer- oder
    Feststellungsbescheides kann eine Beilage nachgereicht werden (§ 108d Abs 3 Satz 3, § 108e Abs 4
    Satz 2). Der Tag der Rechtskraft selbst gilt als noch „bis“ zur Rechtskraft (Lesart: einschließlich).
    @key p108d/abs3/satz3, p108e/abs4/satz2 -/
def beilageNachreichbar (einreichung rechtskraft : Datum) : Bool :=
  Datum.le einreichung rechtskraft

/-- Wie die sich aus dem Verzeichnis ergebende Prämie verbucht wird. -/
inductive Verbuchung where
  /-- Gutschrift auf dem Abgabenkonto. -/
  | gutschriftAbgabenkonto
  /-- Es ist ein Bescheid gemäß § 201 der Bundesabgabenordnung zu erlassen. -/
  | bescheidBao201
  deriving DecidableEq, Repr

/-- Die sich aus dem Verzeichnis ergebende Prämie ist auf dem Abgabenkonto gutzuschreiben, „es sei denn,
    es ist ein Bescheid gemäß § 201 der Bundesabgabenordnung zu erlassen“.
    @key p108d/abs4/satz1, p108e/abs5/satz1, p108f/abs4/satz2 -/
def verbuchung (bescheidNachBao201 : Bool) : Verbuchung :=
  if bescheidNachBao201 then .bescheidBao201 else .gutschriftAbgabenkonto

/-- Die Gutschrift wirkt auf den Tag der Einreichung des Verzeichnisses zurück: Sie gilt an einem Tag, wenn
    dieser nicht vor dem Einreichungstag liegt (der Einreichungstag selbst zählt).
    @key p108d/abs4/satz2, p108e/abs5/satz2, p108f/abs4/satz3 -/
def gutschriftWirktAm (einreichungVerzeichnis tag : Datum) : Bool := Datum.le einreichungVerzeichnis tag

theorem verbuchung_beispiele :
    verbuchung false = .gutschriftAbgabenkonto ∧ verbuchung true = .bescheidBao201 ∧
    gutschriftWirktAm ⟨2006, 3, 15⟩ ⟨2006, 3, 15⟩ = true ∧ gutschriftWirktAm ⟨2006, 3, 15⟩ ⟨2006, 3, 16⟩ = true ∧
    gutschriftWirktAm ⟨2006, 3, 15⟩ ⟨2006, 3, 14⟩ = false := by
  decide

theorem beilage_nachreichbar_grenzen :
    beilageNachreichbar ⟨2007, 5, 10⟩ ⟨2007, 5, 10⟩ = true ∧
    beilageNachreichbar ⟨2007, 5, 9⟩ ⟨2007, 5, 10⟩ = true ∧
    beilageNachreichbar ⟨2007, 5, 11⟩ ⟨2007, 5, 10⟩ = false := by
  decide

/-! ## § 108d: Sonderprämien für die katastrophenbedingte Ersatzbeschaffung -/

/-- Wer die Sonderprämie geltend machen will (§ 108d Abs 1 Z 1 und Z 2). -/
inductive Antragsteller where
  /-- Steuerpflichtiger, der nicht Gesellschafter einer Mitunternehmer-Gesellschaft ist (Z 1). -/
  | einzelner
  /-- Gesellschafter einer Gesellschaft, bei der die Gesellschafter Mitunternehmer sind (von Z 1
      ausgenommen; der Wortlaut nennt für ihn keinen eigenen Anspruch, die Gesellschaft ist Berechtigte). -/
  | gesellschafter
  /-- Gesellschaft, bei der die Gesellschafter als Mitunternehmer anzusehen sind (Z 2). -/
  | mitunternehmerGesellschaft
  deriving DecidableEq, Repr

/-- Art des Steuerpflichtigen für die Höhe der Prämie: Steuerpflichtiger im Sinn des § 1 EStG oder des
    § 1 KStG 1988. -/
inductive Steuerpflichtiger where
  | einkommensteuer
  | koerperschaft
  deriving DecidableEq, Repr

/-- Art des ersatzbeschafften Wirtschaftsgutes. -/
inductive Gut where
  /-- Gebäude (§ 10c Abs 1). -/
  | gebaeude
  /-- Sonstige Wirtschaftsgüter (§ 10c Abs 2). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 108d Abs 1 samt Schlussteil: Die Sonderprämie können Steuerpflichtige, soweit sie nicht Gesellschafter
    einer Mitunternehmer-Gesellschaft sind (Z 1), und Mitunternehmer-Gesellschaften (Z 2) geltend machen,
    wenn die Aufwendungen im Wege der Absetzung für Abnutzung (§§ 7 und 8) abgesetzt werden und die
    Ersatzbeschaffung mit der Beseitigung von Hochwasserschäden des Sommers 2005 im Sinn des § 10c im
    Zusammenhang steht. Ob dieser Zusammenhang besteht, ist eine Wertung. Ein einzelner Gesellschafter ist
    von Z 1 ausgenommen: Er ist nicht berechtigt (die Gesellschaft ist es).
    @key p108d/abs1/satz1, p108d/abs1/z1, p108d/abs1/z2, p108d/abs1/s1 -/
def sonderpraemieBerechtigt (antragsteller : Antragsteller) (absetzungFuerAbnutzung : Bool)
    (hochwasserZusammenhang : Wertung) : Wertung :=
  Wertung.und
    (Wertung.ofBool (absetzungFuerAbnutzung && (antragsteller != .gesellschafter)))
    hochwasserZusammenhang

/-- Wege, die Sonderprämie nach § 108d Abs 3 geltend zu machen. -/
inductive Geltendmachung where
  /-- Für einen Kalendermonat (Satz 1). -/
  | fuerKalendermonat
  /-- In einer Beilage zur Erklärung des betreffenden Jahres (Satz 2). -/
  | beilageZurErklaerung
  /-- In einer nachgereichten Beilage, mit Tag der Einreichung und Tag der Rechtskraft (Satz 3). -/
  | beilageNachgereicht (einreichung rechtskraft : Datum)

/-- § 108d Abs 3: Die Sonderprämien können für jeden Kalendermonat (Satz 1) und auch in einer Beilage zur
    Erklärung des Jahres (Satz 2) geltend gemacht werden; die Beilage kann bis zur Rechtskraft nachgereicht
    werden (Satz 3).
    @key p108d/abs3/satz1, p108d/abs3/satz2, p108d/abs3/satz3 -/
def sonderpraemieGeltendmachungZulaessig : Geltendmachung → Bool
  | .fuerKalendermonat => true
  | .beilageZurErklaerung => true
  | .beilageNachgereicht e r => beilageNachreichbar e r

theorem geltendmachung_beispiele :
    sonderpraemieGeltendmachungZulaessig .fuerKalendermonat = true ∧
    sonderpraemieGeltendmachungZulaessig .beilageZurErklaerung = true ∧
    sonderpraemieGeltendmachungZulaessig (.beilageNachgereicht ⟨2006, 5, 1⟩ ⟨2006, 5, 1⟩) = true ∧
    sonderpraemieGeltendmachungZulaessig (.beilageNachgereicht ⟨2006, 5, 2⟩ ⟨2006, 5, 1⟩) = false := by
  decide

/-- § 108d Abs 2 Z 1 Satz 1 und Z 2 Satz 1: Prozentsatz der Sonderprämie (in Prozent der Aufwendungen):
    Gebäude 5 % (Einkommensteuer) bzw. 3 % (Körperschaftsteuer), sonstige Wirtschaftsgüter 10 % bzw. 5 %.
    @key p108d/abs2/satz1, p108d/abs2/z1/satz1, p108d/abs2/z2/satz1 -/
def sonderpraemieProzent (art : Steuerpflichtiger) (gut : Gut) : Nat :=
  match gut, art with
  | .gebaeude, .einkommensteuer => 5
  | .gebaeude, .koerperschaft => 3
  | .sonstiges, .einkommensteuer => 10
  | .sonstiges, .koerperschaft => 5

/-- Die Sonderprämie in Cent (Prozent der Aufwendungen in Cent, auf ganze Cent abgerundet; das Gesetz
    sagt nichts zur Rundung). -/
def sonderpraemieCent (art : Steuerpflichtiger) (gut : Gut) (aufwendungCent : Nat) : Nat :=
  aufwendungCent * sonderpraemieProzent art gut / 100

/-- § 108d Abs 2 Z 1 Satz 2 und Z 2 Satz 2: Wird die Sonderprämie geltend gemacht, kann im betreffenden
    Wirtschaftsjahr keine vorzeitige Abschreibung nach § 10c beansprucht werden (`some false`). Wird sie
    nicht geltend gemacht, sagt § 108d dazu nichts (`none`; dann entscheidet § 10c selbst).
    @key p108d/abs2/z1/satz2, p108d/abs2/z2/satz2 -/
def vorzeitigeAbschreibungMoeglich (sonderpraemieGeltendGemacht : Bool) : Option Bool :=
  if sonderpraemieGeltendGemacht then some false else none

theorem sonderpraemie_beispiele :
    sonderpraemieProzent .einkommensteuer .gebaeude = 5 ∧ sonderpraemieProzent .koerperschaft .gebaeude = 3 ∧
    sonderpraemieProzent .einkommensteuer .sonstiges = 10 ∧ sonderpraemieProzent .koerperschaft .sonstiges = 5 ∧
    sonderpraemieCent .einkommensteuer .gebaeude 1000000 = 50000 ∧
    sonderpraemieCent .koerperschaft .gebaeude 1000000 = 30000 ∧
    sonderpraemieCent .einkommensteuer .sonstiges 1000000 = 100000 ∧
    sonderpraemieCent .koerperschaft .sonstiges 1000000 = 50000 ∧
    sonderpraemieCent .einkommensteuer .gebaeude 19 = 0 ∧ sonderpraemieCent .einkommensteuer .gebaeude 20 = 1 ∧
    vorzeitigeAbschreibungMoeglich true = some false ∧ vorzeitigeAbschreibungMoeglich false = none := by
  decide

theorem sonderpraemie_berechtigt_beispiele :
    sonderpraemieBerechtigt .einzelner true .ja = .ja ∧
    sonderpraemieBerechtigt .mitunternehmerGesellschaft true .ja = .ja ∧
    sonderpraemieBerechtigt .gesellschafter true .ja = .nein ∧
    sonderpraemieBerechtigt .einzelner false .ja = .nein ∧
    sonderpraemieBerechtigt .einzelner true .nein = .nein ∧
    sonderpraemieBerechtigt .einzelner true .offen = .offen ∧
    sonderpraemieBerechtigt .gesellschafter true .offen = .nein := by
  decide

/-! ## § 108e: Investitionszuwachsprämie -/

/-- Ein Wirtschaftsgut mit den Merkmalen, nach denen § 108e Abs 2 es als prämienbegünstigt zählt oder
    ausschließt. Alle Tatsachen sind Pflichtfelder. -/
structure Wirtschaftsgut where
  /-- Ungebraucht. -/
  ungebraucht : Bool
  /-- Körperliches Wirtschaftsgut. -/
  koerperlich : Bool
  /-- Gehört zum abnutzbaren Anlagevermögen. -/
  abnutzbaresAnlagevermoegen : Bool
  /-- Gebäude. -/
  gebaeude : Bool
  /-- Geringwertiges Wirtschaftsgut, das gemäß § 13 abgesetzt wird. -/
  geringwertigNach13 : Bool
  /-- Personen- oder Kombinationskraftwagen. -/
  personenOderKombi : Bool
  /-- Fahrschulkraftfahrzeug. -/
  fahrschule : Bool
  /-- Anteil der gewerblichen Personenbeförderung an der Nutzung in Prozent. -/
  personenbefoerderungProzent : Nat
  /-- Wird in einer inländischen Betriebsstätte verwendet, die der Erzielung von Einkünften im Sinn des
      § 2 Abs 3 Z 1 bis 3 dient. -/
  inlaendischeBetriebsstaette : Bool
  /-- Wird auf Grund einer entgeltlichen Überlassung eingesetzt. -/
  entgeltlichUeberlassen : Bool
  /-- Wird (bei entgeltlicher Überlassung) überwiegend im Ausland eingesetzt; „überwiegend“ ist unbestimmt. -/
  ueberwiegendImAusland : Wertung

/-- § 108e Abs 2 Strich 3: Personen- und Kombinationskraftwagen sind ausgeschlossen, „ausgenommen“
    Fahrschulkraftfahrzeuge sowie Kraftfahrzeuge, die zu mindestens 80 % der gewerblichen
    Personenbeförderung dienen (80 % selbst genügen).
    @key p108e/abs2/strich3 -/
def kraftwagenAusgeschlossen (g : Wirtschaftsgut) : Bool :=
  g.personenOderKombi && !(g.fahrschule || 80 ≤ g.personenbefoerderungProzent)

/-- § 108e Abs 2 Strich 4: Nicht prämienbegünstigt sind Wirtschaftsgüter, die nicht in einer inländischen
    Betriebsstätte verwendet werden (Satz 1); bei entgeltlicher Überlassung, die überwiegend im Ausland
    erfolgt, gilt das Wirtschaftsgut als nicht in einer inländischen Betriebsstätte verwendet (Satz 2).
    Ergebnis: ob der Ausschluss besteht (`ja`), nicht besteht (`nein`) oder offen ist.
    @key p108e/abs2/strich4/satz1, p108e/abs2/strich4/satz2 -/
def auslandsverwendungAusgeschlossen (g : Wirtschaftsgut) : Wertung :=
  Wertung.oder (Wertung.ofBool !g.inlaendischeBetriebsstaette)
    (Wertung.und (Wertung.ofBool g.entgeltlichUeberlassen) g.ueberwiegendImAusland)

/-- § 108e Abs 2: Prämienbegünstigt sind ungebrauchte körperliche Wirtschaftsgüter des abnutzbaren
    Anlagevermögens (Satz 1), soweit sie nicht unter die Ausschlüsse von Satz 2 fallen (Gebäude,
    geringwertige Wirtschaftsgüter nach § 13, Kraftwagen, Auslandsverwendung). Ein feststehender
    Ausschluss schlägt die offene Wertung der Auslandsverwendung.
    @key p108e/abs2/satz1, p108e/abs2/satz2, p108e/abs2/strich1, p108e/abs2/strich2 -/
def praemienbeguenstigt (g : Wirtschaftsgut) : Wertung :=
  Wertung.und
    (Wertung.ofBool (g.ungebraucht && g.koerperlich && g.abnutzbaresAnlagevermoegen &&
      !g.gebaeude && !g.geringwertigNach13 && !kraftwagenAusgeschlossen g))
    (Wertung.nicht (auslandsverwendungAusgeschlossen g))

/-- § 108e Abs 1: Die Prämie von 10 % kann für den Investitionszuwachs nur geltend gemacht werden, wenn die
    Aufwendungen im Wege der Absetzung für Abnutzung (§§ 7 und 8) abgesetzt werden (Satz 2).
    @key p108e/abs1/satz2 -/
def praemieVoraussetzungAfa (absetzungFuerAbnutzung : Bool) : Bool := absetzungFuerAbnutzung

/-- Der Durchschnitt der Anschaffungs- oder Herstellungskosten der letzten drei Wirtschaftsjahre (§ 108e
    Abs 3 Satz 1), auf ganze Cent abgerundet (das Gesetz sagt nichts zur Rundung). -/
def durchschnittDreiJahre (a b c : Nat) : Nat := (a + b + c) / 3

/-- Die Anschaffungs- oder Herstellungskosten eines Kalenderjahres bei mehrjähriger Anschaffung oder
    Herstellung: die jeweils zu aktivierenden Teilbeträge werden einbezogen.
    @key p108e/abs3/z1/satz1 -/
def ahkMehrjaehrig (teilbetraege : List Nat) : Nat := teilbetraege.foldl (· + ·) 0

/-- § 108e Abs 3 Satz 1 und Z 2: Die Differenz zwischen den Anschaffungs- oder Herstellungskosten (Summe aller
    Kosten der prämienbegünstigten Wirtschaftsgüter, Z 2 Satz 1: abzüglich der Kosten der Wirtschaftsgüter, für die
    die Begünstigung nach § 10c Abs 2 oder § 108d Abs 2 Z 2 geltend gemacht wurde) und dem Durchschnitt der letzten
    drei Wirtschaftsjahre. Eine negative Differenz ist kein Zuwachs (0).
    @key p108e/abs3/z2/satz1 -/
def differenz (ahkSumme ahkMitAnderemAnspruch durchschnitt : Nat) : Nat :=
  (ahkSumme - ahkMitAnderemAnspruch) - durchschnitt

/-- § 108e Abs 3 Satz 1, Satz 2 und Z 2 Satz 2: Der Investitionszuwachs der Kalenderjahre 2002, 2003 und 2004 ist
    die Differenz; er ist „höchstens in Höhe der Differenz“ prämienbegünstigt (Z 2 Satz 2, durch dieselbe Rechnung
    erfasst: `differenz_hoechstens_zuwachs` zeigt, dass die Differenz nie über dem Zuwachs ohne den Abzug liegt).
    Für andere Kalenderjahre nennt Abs 3 keinen Investitionszuwachs (`none`).
    @key p108e/abs3/satz1, p108e/abs3/satz2, p108e/abs3/z2/satz2 -/
def investitionszuwachs (jahr ahkSumme ahkMitAnderemAnspruch durchschnitt : Nat) : Option Nat :=
  if 2002 ≤ jahr && jahr ≤ 2004 then some (differenz ahkSumme ahkMitAnderemAnspruch durchschnitt) else none

/-- Die Investitionszuwachsprämie: 10 % der Bemessungsgrundlage, auf ganze Cent abgerundet.
    @key p108e/abs1/satz1 -/
def investitionszuwachspraemieCent (zuwachsCent : Nat) : Nat := zuwachsCent / 10

/-- § 108e Abs 3 Z 1 Satz 2: Ändern sich nachträglich die Anschaffungs- oder Herstellungskosten, ist die
    Prämie im Jahr der Änderung entsprechend anzupassen: positiv eine Nachforderung, negativ eine
    Rückforderung.
    @key p108e/abs3/z1/satz2 -/
def praemienanpassungCent (praemieAlt praemieNeu : Nat) : Int := (praemieNeu : Int) - praemieAlt

/-- § 108e Abs 4 Satz 3: In der Beilage sind die Ermittlung der Bemessungsgrundlage und die daraus
    ermittelte Prämie darzustellen.
    @key p108e/abs4/satz3 -/
def beilageVollstaendig (bemessungsgrundlageDargestellt praemieDargestellt : Bool) : Bool :=
  bemessungsgrundlageDargestellt && praemieDargestellt

/-- § 108e Abs 4 Satz 1: Die Prämie kann nur in einer Beilage zur Erklärung des betreffenden Jahres
    geltend gemacht werden; Satz 2 lässt eine bis zur Rechtskraft nachgereichte Beilage zu.
    @key p108e/abs4/satz1 -/
def praemieGeltendgemacht (inBeilageZurErklaerung : Bool) (nachgereicht : Option (Datum × Datum)) : Bool :=
  inBeilageZurErklaerung ||
    match nachgereicht with
    | some (einreichung, rechtskraft) => beilageNachreichbar einreichung rechtskraft
    | none => false

def beispielKfz (anteil : Nat) (fahrschule : Bool) : Wirtschaftsgut :=
  { ungebraucht := true, koerperlich := true, abnutzbaresAnlagevermoegen := true, gebaeude := false,
    geringwertigNach13 := false, personenOderKombi := true, fahrschule := fahrschule,
    personenbefoerderungProzent := anteil, inlaendischeBetriebsstaette := true,
    entgeltlichUeberlassen := false, ueberwiegendImAusland := .nein }

def beispielMaschine : Wirtschaftsgut :=
  { beispielKfz 0 false with personenOderKombi := false }

theorem praemienbeguenstigt_beispiele :
    praemienbeguenstigt beispielMaschine = .ja ∧
    praemienbeguenstigt { beispielMaschine with gebaeude := true } = .nein ∧
    praemienbeguenstigt { beispielMaschine with geringwertigNach13 := true } = .nein ∧
    praemienbeguenstigt { beispielMaschine with ungebraucht := false } = .nein ∧
    praemienbeguenstigt { beispielMaschine with koerperlich := false } = .nein ∧
    praemienbeguenstigt { beispielMaschine with abnutzbaresAnlagevermoegen := false } = .nein ∧
    praemienbeguenstigt (beispielKfz 79 false) = .nein ∧ praemienbeguenstigt (beispielKfz 80 false) = .ja ∧
    praemienbeguenstigt (beispielKfz 0 true) = .ja ∧
    praemienbeguenstigt { beispielMaschine with inlaendischeBetriebsstaette := false } = .nein ∧
    praemienbeguenstigt { beispielMaschine with entgeltlichUeberlassen := true, ueberwiegendImAusland := .ja } = .nein ∧
    praemienbeguenstigt { beispielMaschine with entgeltlichUeberlassen := true, ueberwiegendImAusland := .nein } = .ja ∧
    praemienbeguenstigt { beispielMaschine with entgeltlichUeberlassen := true, ueberwiegendImAusland := .offen } = .offen ∧
    praemienbeguenstigt { beispielMaschine with entgeltlichUeberlassen := false, ueberwiegendImAusland := .ja } = .ja ∧
    praemienbeguenstigt { beispielMaschine with gebaeude := true, entgeltlichUeberlassen := true, ueberwiegendImAusland := .offen } = .nein := by
  decide

theorem investitionszuwachs_beispiele :
    durchschnittDreiJahre 100 200 300 = 200 ∧ durchschnittDreiJahre 100 100 101 = 100 ∧
    ahkMehrjaehrig [100, 250, 50] = 400 ∧ ahkMehrjaehrig [] = 0 ∧
    differenz 1000 200 300 = 500 ∧ differenz 1000 0 300 = 700 ∧ differenz 300 0 300 = 0 ∧ differenz 200 0 300 = 0 ∧
    differenz 300 400 0 = 0 ∧
    investitionszuwachs 2002 1000 200 300 = some 500 ∧ investitionszuwachs 2004 1000 0 300 = some 700 ∧
    investitionszuwachs 2003 1000 200 1200 = some 0 ∧ investitionszuwachs 2001 1000 200 300 = none ∧
    investitionszuwachs 2005 1000 200 300 = none ∧
    investitionszuwachspraemieCent 5000 = 500 ∧ investitionszuwachspraemieCent 9 = 0 ∧
    investitionszuwachspraemieCent 10 = 1 ∧
    praemienanpassungCent 500 450 = -50 ∧ praemienanpassungCent 500 560 = 60 ∧ praemienanpassungCent 500 500 = 0 := by
  decide

/-- Der Abzug nach Z 2 Satz 1 senkt die Differenz: Sie liegt nie über dem Zuwachs ohne den Abzug. -/
theorem differenz_hoechstens_zuwachs (s a d : Nat) : differenz s a d ≤ s - d := by
  unfold differenz
  omega

theorem beilage_beispiele :
    beilageVollstaendig true true = true ∧ beilageVollstaendig true false = false ∧
    beilageVollstaendig false true = false ∧
    praemieGeltendgemacht true none = true ∧ praemieGeltendgemacht false none = false ∧
    praemieGeltendgemacht false (some (⟨2007, 5, 10⟩, ⟨2007, 5, 10⟩)) = true ∧
    praemieGeltendgemacht false (some (⟨2007, 5, 11⟩, ⟨2007, 5, 10⟩)) = false ∧
    praemieVoraussetzungAfa true = true ∧ praemieVoraussetzungAfa false = false := by
  decide

/-! ## § 108f: Lehrlingsausbildungsprämie -/

/-- Gründe, aus denen keine Lehrlingsausbildungsprämie zusteht. -/
inductive KeinAnspruch where
  | aufwendungenNichtAbziehbar
  | keinLehrverhaeltnis
  | nichtDefinitiv
  | bereitsInAnspruchGenommen
  | lehrlingsfreibetrag
  | lehrverhaeltnisNachStichtag
  | nachLetztmaligerVeranlagung
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 108f. -/
inductive Lehrlingspraemie where
  /-- Die Prämie steht in dieser Höhe (Cent) zu. -/
  | betrag (cent : Nat)
  /-- Es steht keine Prämie zu. -/
  | keine (grund : KeinAnspruch)
  deriving DecidableEq, Repr

/-- Die Lehrlingsausbildungsprämie in Cent: 1 000 Euro; der Bundesminister für Finanzen kann sie für
    Lehrlinge in Mangelberufen durch Verordnung auf bis zu 2 000 Euro erhöhen. `verordnungCent` ist der
    in der Verordnung festgesetzte Betrag (`none`: keine Verordnung). Ein Betrag unter 1 000 Euro ist keine
    Erhöhung und wird nicht angesetzt, ein Betrag über 2 000 Euro nicht über 2 000 Euro.
    @key p108f/abs2/satz1, p108f/abs2/satz4 -/
def praemienhoeheCent (mangelberuf : Bool) (verordnungCent : Option Nat) : Nat :=
  match mangelberuf, verordnungCent with
  | true, some v => max 100000 (min v 200000)
  | _, _ => 100000

/-- Voraussetzungen des Kalenderjahres (Wirtschaftsjahres) für eine Lehrlingsausbildungsprämie. -/
structure Jahr where
  /-- Aufwendungen für die Lehrlingsausbildung sind als Betriebsausgaben oder Werbungskosten abzuziehen
      (Abs 1). -/
  aufwendungenAbziehbar : Bool
  /-- Lehrverhältnis mit einem Lehrling ist im Jahr aufrecht (Abs 2 Satz 1). -/
  lehrverhaeltnisAufrecht : Bool
  /-- Das Lehrverhältnis wurde nach der Probezeit in ein definitives umgewandelt (Abs 2 Satz 2). -/
  definitivNachProbezeit : Bool
  /-- Die Prämie wurde für diesen Lehrling im selben Jahr schon in Anspruch genommen (Abs 2 Satz 3). -/
  imJahrSchonInAnspruch : Bool
  /-- Für das Jahr wird ein Lehrlingsfreibetrag nach § 124b Z 31 geltend gemacht (Abs 3 Satz 1). -/
  lehrlingsfreibetragGeltendGemacht : Bool
  /-- Beginn des Lehrverhältnisses (Abs 5 Satz 1). -/
  lehrverhaeltnisBeginn : Datum
  /-- Veranlagungsjahr (Abs 5 Satz 2). -/
  veranlagungsjahr : Nat

/-- § 108f Abs 1 bis 5: Prüfung des Anspruchs auf die Lehrlingsausbildungsprämie. Das Lehrverhältnis muss vor
    dem 28. Juni 2008 begonnen haben (Beginn am 27. Juni 2008 genügt, am 28. Juni 2008 nicht), und die Prämie
    ist letztmalig für das Jahr 2012 anwendbar. Für Lehrlinge nach dem land- und forstwirtschaftlichen
    Berufsausbildungsgesetz gelten die Bestimmungen sinngemäß: dieselbe Prüfung, ohne eigenen Parameter.
    @key p108f/abs1, p108f/abs2/satz2, p108f/abs2/satz3, p108f/abs3/satz1, p108f/abs3/satz2, p108f/abs5 -/
def lehrlingspraemie (j : Jahr) (mangelberuf : Bool) (verordnungCent : Option Nat) :
    Lehrlingspraemie :=
  if !j.aufwendungenAbziehbar then .keine .aufwendungenNichtAbziehbar
  else if !j.lehrverhaeltnisAufrecht then .keine .keinLehrverhaeltnis
  else if !j.definitivNachProbezeit then .keine .nichtDefinitiv
  else if j.imJahrSchonInAnspruch then .keine .bereitsInAnspruchGenommen
  else if j.lehrlingsfreibetragGeltendGemacht then .keine .lehrlingsfreibetrag
  else if !Datum.lt j.lehrverhaeltnisBeginn ⟨2008, 6, 28⟩ then .keine .lehrverhaeltnisNachStichtag
  else if 2012 < j.veranlagungsjahr then .keine .nachLetztmaligerVeranlagung
  else .betrag (praemienhoeheCent mangelberuf verordnungCent)

/-- § 108f Abs 4 Satz 1: Die Prämie kann erst nach Ablauf des Wirtschaftsjahres, spätestens bis zur
    Rechtskraft des Bescheides geltend gemacht werden (der Tag der Rechtskraft zählt als „bis“).
    @key p108f/abs4/satz1 -/
def geltendmachungZulaessig (wirtschaftsjahrEnde einreichung rechtskraft : Datum) : Bool :=
  Datum.lt wirtschaftsjahrEnde einreichung && Datum.le einreichung rechtskraft

def beispielJahr : Jahr :=
  { aufwendungenAbziehbar := true, lehrverhaeltnisAufrecht := true, definitivNachProbezeit := true,
    imJahrSchonInAnspruch := false, lehrlingsfreibetragGeltendGemacht := false,
    lehrverhaeltnisBeginn := ⟨2008, 6, 27⟩, veranlagungsjahr := 2012 }

theorem lehrlingspraemie_beispiele :
    lehrlingspraemie beispielJahr false none = .betrag 100000 ∧
    lehrlingspraemie beispielJahr true none = .betrag 100000 ∧
    lehrlingspraemie beispielJahr true (some 150000) = .betrag 150000 ∧
    lehrlingspraemie beispielJahr false (some 150000) = .betrag 100000 ∧
    lehrlingspraemie { beispielJahr with aufwendungenAbziehbar := false } false none =
      .keine .aufwendungenNichtAbziehbar ∧
    lehrlingspraemie { beispielJahr with lehrverhaeltnisAufrecht := false } false none =
      .keine .keinLehrverhaeltnis ∧
    lehrlingspraemie { beispielJahr with definitivNachProbezeit := false } false none =
      .keine .nichtDefinitiv ∧
    lehrlingspraemie { beispielJahr with imJahrSchonInAnspruch := true } false none =
      .keine .bereitsInAnspruchGenommen ∧
    lehrlingspraemie { beispielJahr with lehrlingsfreibetragGeltendGemacht := true } false none =
      .keine .lehrlingsfreibetrag ∧
    lehrlingspraemie { beispielJahr with lehrverhaeltnisBeginn := ⟨2008, 6, 28⟩ } false none =
      .keine .lehrverhaeltnisNachStichtag ∧
    lehrlingspraemie { beispielJahr with lehrverhaeltnisBeginn := ⟨2008, 7, 1⟩ } false none =
      .keine .lehrverhaeltnisNachStichtag ∧
    lehrlingspraemie { beispielJahr with veranlagungsjahr := 2013 } false none =
      .keine .nachLetztmaligerVeranlagung ∧
    lehrlingspraemie { beispielJahr with veranlagungsjahr := 2011 } false none =
      .betrag 100000 := by
  decide

theorem praemienhoehe_grenzen :
    praemienhoeheCent true (some 200000) = 200000 ∧ praemienhoeheCent true (some 200001) = 200000 ∧
    praemienhoeheCent true (some 99999) = 100000 ∧ praemienhoeheCent true (some 100000) = 100000 ∧
    praemienhoeheCent true none = 100000 ∧ praemienhoeheCent false (some 200000) = 100000 := by
  decide

theorem geltendmachung_grenzen :
    geltendmachungZulaessig ⟨2010, 12, 31⟩ ⟨2011, 1, 1⟩ ⟨2012, 6, 1⟩ = true ∧
    geltendmachungZulaessig ⟨2010, 12, 31⟩ ⟨2010, 12, 31⟩ ⟨2012, 6, 1⟩ = false ∧
    geltendmachungZulaessig ⟨2010, 12, 31⟩ ⟨2012, 6, 1⟩ ⟨2012, 6, 1⟩ = true ∧
    geltendmachungZulaessig ⟨2010, 12, 31⟩ ⟨2012, 6, 2⟩ ⟨2012, 6, 1⟩ = false := by
  decide

/-! ## § 108g: Prämienbegünstigte Zukunftsvorsorge -/

/-- Art des Beitrags zur Zukunftsvorsorgeeinrichtung: laufender Beitrag oder Einmalprämie aus einer
    Verfügung nach § 108i Abs 1 Z 2 (Übertragung) bzw. Z 3 (Überweisung). -/
inductive Beitragsart where
  | laufend
  | einmalpraemieUebertragung
  | einmalpraemieUeberweisung
  deriving DecidableEq, Repr

/-- Antragsvoraussetzungen nach § 108g Abs 1. Alle Tatsachen sind Pflichtfelder. -/
structure Zukunftsvorsorge where
  /-- Unbeschränkt steuerpflichtig (§ 1 Abs 2). -/
  unbeschraenktSteuerpflichtig : Bool
  /-- Bezieht eine gesetzliche Alterspension. -/
  beziehtAlterspension : Bool
  /-- Hat sich unwiderruflich für mindestens zehn Jahre zum Verzicht auf Rückzahlung verpflichtet (Z 2). -/
  verzichtZehnJahre : Bool
  /-- Hat wahlweise den Verzicht bis zum Bezug einer gesetzlichen Alterspension erklärt (Z 3). -/
  verzichtBisAlterspension : Bool
  /-- Vollendete Lebensjahre bei Antragstellung. -/
  alterBeiAntrag : Nat
  /-- Art des Beitrags. -/
  beitragsart : Beitragsart

/-- § 108g Abs 1 Z 2 und Z 3: Die Verzichtserklärung nach Z 2 genügt; wahlweise kann sich, wer bei der
    Antragstellung das 50. Lebensjahr vollendet hat, nach Z 3 verpflichten. Z 3 gilt nur ab 50.
    @key p108g/abs1/z2, p108g/abs1/z3 -/
def verzichtErklaert (z : Zukunftsvorsorge) : Bool :=
  z.verzichtZehnJahre || (z.verzichtBisAlterspension && 50 ≤ z.alterBeiAntrag)

/-- § 108g Abs 1 Satz 1, Z 1 und Schlussteil Satz 3: Die Voraussetzungen der Erstattung. Einmalprämien im
    Sinn des § 108i Abs 1 Z 2 und 3 sind von der Erstattung ausgenommen.
    @key p108g/abs1/satz1, p108g/abs1/z1, p108g/abs1/s1/satz3 -/
def erstattungVoraussetzungen (z : Zukunftsvorsorge) : Bool :=
  z.unbeschraenktSteuerpflichtig && !z.beziehtAlterspension && verzichtErklaert z &&
    z.beitragsart == .laufend

/-- Der Erstattungssatz in Basispunkten: 2,75 % zuzüglich des nach § 108 Abs 1 ermittelten Prozentsatzes
    (`prozentsatz108Bp`, ein Parameter; § 108 ist hier nicht modelliert).
    @key p108g/abs1/s1/satz2 -/
def erstattungssatzBp (prozentsatz108Bp : Nat) : Nat := 275 + prozentsatz108Bp

/-- § 108g Abs 2: Erstattet wird nur für Leistungen bis zu 1,53 % des Sechsunddreißigfachen der
    Höchstbeitragsgrundlage zur Sozialversicherung (§ 45 Abs 1 ASVG) für einen Kalendermonat, in Cent auf
    ganze Cent abgerundet. Die Höchstbeitragsgrundlage ist ein Parameter des Jahres.
    @key p108g/abs2 -/
def hoechstleistungCent (hoechstbeitragsgrundlageMonatCent : Nat) : Nat :=
  36 * hoechstbeitragsgrundlageMonatCent * 153 / 10000

/-- § 108g Abs 1 Schlussteil Satz 1 und Abs 2: Die Erstattung ist ein Pauschalbetrag, der sich nach einem
    Prozentsatz der im Kalenderjahr geleisteten Prämie bemisst; die Prämie wird nur bis zur Höchstleistung
    des Abs 2 berücksichtigt. Ohne erfüllte Voraussetzungen wird nach § 108g nicht erstattet (`none`).
    @key p108g/abs1/s1/satz1 -/
def erstattungCent (z : Zukunftsvorsorge) (praemieCent hoechstbeitragsgrundlageMonatCent prozentsatz108Bp : Nat) :
    Option Nat :=
  if erstattungVoraussetzungen z then
    some (min praemieCent (hoechstleistungCent hoechstbeitragsgrundlageMonatCent) *
      erstattungssatzBp prozentsatz108Bp / 10000)
  else none

/-- § 108g Abs 3 Satz 3 und 4: In der Abgabenerklärung ist die Sozialversicherungsnummer anzuführen; wurde
    keine vergeben, das Geburtsdatum. -/
inductive Kennung where
  | sozialversicherungsnummer
  | geburtsdatum
  deriving DecidableEq, Repr

/-- @key p108g/abs3/satz3, p108g/abs3/satz4 -/
def kennungImAntrag (sozialversicherungsnummerVergeben : Bool) : Kennung :=
  if sozialversicherungsnummerVergeben then .sozialversicherungsnummer else .geburtsdatum

/-- Ende Februar des Jahres `j` (letzter Tag des Februars). -/
def endeFebruar (j : Nat) : Datum := ⟨j, 2, Datum.tageImMonat j 2⟩

/-- § 108g Abs 4 Satz 3: Der Rechtsträger fordert den Erstattungsbetrag „bis spätestens Ende Februar“ an
    (der Wortlaut nennt das Jahr nicht; `fristJahr` ist ein Parameter, Lesart: das auf die Leistung
    folgende Kalenderjahr).
    @key p108g/abs4/satz3 -/
def anforderungRechtzeitig (anforderung : Datum) (fristJahr : Nat) : Bool :=
  Datum.le anforderung (endeFebruar fristJahr)

/-- Grund einer Rückforderung nach § 108g Abs 5. -/
inductive Rueckforderungsgrund where
  /-- Zu Unrecht erstattet (Satz 1). -/
  | zuUnrechtErstattet
  /-- Verfügung im Sinn des § 108i Abs 1 Z 1 nach Ablauf von mindestens zehn Jahren (Satz 2). -/
  | verfuegungNachZehnJahren
  deriving DecidableEq, Repr

/-- § 108g Abs 5 Satz 1 bis 3: Zu Unrecht erstattete Einkommensteuer ist zurückzufordern; bei einer
    Verfügung nach Ablauf von mindestens zehn Jahren reduziert sich der zurückzufordernde Betrag auf die
    Hälfte (auf ganze Cent abgerundet).
    @key p108g/abs5/satz1, p108g/abs5/satz2, p108g/abs5/satz3 -/
def rueckforderungCent (erstattetCent : Nat) : Rueckforderungsgrund → Nat
  | .zuUnrechtErstattet => erstattetCent
  | .verfuegungNachZehnJahren => erstattetCent / 2

/-- § 108g Abs 5 Satz 4: Nachversteuerung der auf den Steuerpflichtigen entfallenden Kapitalerträge mit
    einem Steuersatz von 27,5 % (auf ganze Cent abgerundet).
    @key p108g/abs5/satz4 -/
def nachversteuerungCent (kapitalertragCent : Nat) : Nat := kapitalertragCent * 275 / 1000

/-- § 108g Abs 5 Satz 7: Die einbehaltenen Beträge sind spätestens am 15. Tag des auf die Rückforderung
    (Nachversteuerung) zweitfolgenden Kalendermonates an das Finanzamt abzuführen.
    @key p108g/abs5/satz7 -/
def abfuhrFrist (rueckforderung : Datum) : Datum :=
  ⟨rueckforderung.jahr + (rueckforderung.monat + 1) / 12, (rueckforderung.monat + 1) % 12 + 1, 15⟩

def beispielZukunftsvorsorge : Zukunftsvorsorge :=
  { unbeschraenktSteuerpflichtig := true, beziehtAlterspension := false, verzichtZehnJahre := true,
    verzichtBisAlterspension := false, alterBeiAntrag := 35, beitragsart := .laufend }

theorem zukunftsvorsorge_beispiele :
    verzichtErklaert beispielZukunftsvorsorge = true ∧
    verzichtErklaert { beispielZukunftsvorsorge with verzichtZehnJahre := false } = false ∧
    verzichtErklaert { beispielZukunftsvorsorge with verzichtZehnJahre := false, verzichtBisAlterspension := true } = false ∧
    verzichtErklaert { beispielZukunftsvorsorge with verzichtZehnJahre := false, verzichtBisAlterspension := true, alterBeiAntrag := 49 } = false ∧
    verzichtErklaert { beispielZukunftsvorsorge with verzichtZehnJahre := false, verzichtBisAlterspension := true, alterBeiAntrag := 50 } = true ∧
    erstattungVoraussetzungen beispielZukunftsvorsorge = true ∧
    erstattungVoraussetzungen { beispielZukunftsvorsorge with unbeschraenktSteuerpflichtig := false } = false ∧
    erstattungVoraussetzungen { beispielZukunftsvorsorge with beziehtAlterspension := true } = false ∧
    erstattungVoraussetzungen { beispielZukunftsvorsorge with beitragsart := .einmalpraemieUebertragung } = false ∧
    erstattungVoraussetzungen { beispielZukunftsvorsorge with beitragsart := .einmalpraemieUeberweisung } = false := by
  decide

theorem erstattung_beispiele :
    erstattungssatzBp 425 = 700 ∧ erstattungssatzBp 0 = 275 ∧
    hoechstleistungCent 600000 = 330480 ∧ hoechstleistungCent 0 = 0 ∧
    erstattungCent beispielZukunftsvorsorge 100000 600000 425 = some 7000 ∧
    erstattungCent beispielZukunftsvorsorge 5000000 600000 425 = some (330480 * 700 / 10000) ∧
    erstattungCent beispielZukunftsvorsorge 330480 600000 425 = some (330480 * 700 / 10000) ∧
    erstattungCent beispielZukunftsvorsorge 330481 600000 425 = some (330480 * 700 / 10000) ∧
    erstattungCent beispielZukunftsvorsorge 330479 600000 425 = some (330479 * 700 / 10000) ∧
    erstattungCent { beispielZukunftsvorsorge with beziehtAlterspension := true } 100000 600000 425 = none := by
  decide

theorem fristen_beispiele :
    endeFebruar 2008 = ⟨2008, 2, 29⟩ ∧ endeFebruar 2009 = ⟨2009, 2, 28⟩ ∧ endeFebruar 1900 = ⟨1900, 2, 28⟩ := by
  decide

theorem kennung_beispiele :
    kennungImAntrag true = .sozialversicherungsnummer ∧ kennungImAntrag false = .geburtsdatum := by
  decide

theorem rueckforderung_beispiele :
    rueckforderungCent 1000 .zuUnrechtErstattet = 1000 ∧ rueckforderungCent 1000 .verfuegungNachZehnJahren = 500 ∧
    rueckforderungCent 1001 .verfuegungNachZehnJahren = 500 ∧
    nachversteuerungCent 10000 = 2750 ∧ nachversteuerungCent 3 = 0 ∧ nachversteuerungCent 4 = 1 ∧
    anforderungRechtzeitig ⟨2008, 2, 29⟩ 2008 = true ∧ anforderungRechtzeitig ⟨2008, 3, 1⟩ 2008 = false ∧
    anforderungRechtzeitig ⟨2009, 2, 28⟩ 2009 = true ∧ anforderungRechtzeitig ⟨2009, 3, 1⟩ 2009 = false ∧
    abfuhrFrist ⟨2010, 3, 5⟩ = ⟨2010, 5, 15⟩ ∧ abfuhrFrist ⟨2010, 10, 31⟩ = ⟨2010, 12, 15⟩ ∧
    abfuhrFrist ⟨2010, 11, 1⟩ = ⟨2011, 1, 15⟩ ∧ abfuhrFrist ⟨2010, 12, 31⟩ = ⟨2011, 2, 15⟩ ∧
    abfuhrFrist ⟨2010, 1, 1⟩ = ⟨2010, 3, 15⟩ := by
  decide

/-! ## § 108h: Einrichtungen der Zukunftsvorsorge -/

/-- Ein Band für den Aktienanteil der Veranlagung in Prozent: Mindestanteil und gegebenenfalls Höchstanteil. -/
structure Quotenband where
  mindest : Nat
  hoechst : Option Nat
  deriving DecidableEq, Repr

/-- Wie „zwischen dem 31. Dezember 2009 und dem 1. August 2013“ (§ 108h Abs 1 Z 2 lit b) gelesen wird:
    mit oder ohne die genannten Tage. -/
inductive Zwischen where
  | einschliesslich
  | ausschliesslich
  deriving DecidableEq, Repr

/-- § 108h Abs 1 Z 2 lit a: Vertragsabschlüsse vor dem 1. Jänner 2010: mindestens 30 % in Aktien.
    @key p108h/abs1/z2/lita -/
def litAGilt (abschluss : Datum) : Bool := Datum.lt abschluss ⟨2010, 1, 1⟩

/-- lit a: Mindestens 30 % in Aktien, kein Höchstanteil. -/
def bandLitA : Quotenband := ⟨30, none⟩

/-- § 108h Abs 1 Z 2 lit b Satz 1: Vertragsabschlüsse zwischen dem 31. Dezember 2009 und dem 1. August 2013
    sowie Vertragsabschlüsse vor dem 1. Jänner 2010, wenn die Erklärung nach der Fassung BGBl. I
    Nr. 151/2009 abgegeben wurde: Lebenszyklusmodell.
    @key p108h/abs1/z2/litb/satz1 -/
def litBGilt (z : Zwischen) (abschluss : Datum) (erklaerungLitB : Bool) : Bool :=
  (match z with
   | .einschliesslich => Datum.le ⟨2009, 12, 31⟩ abschluss && Datum.le abschluss ⟨2013, 8, 1⟩
   | .ausschliesslich => Datum.lt ⟨2009, 12, 31⟩ abschluss && Datum.lt abschluss ⟨2013, 8, 1⟩) ||
    (Datum.lt abschluss ⟨2010, 1, 1⟩ && erklaerungLitB)

/-- lit b: Lebenszyklusmodell nach dem Alter am 31. Dezember des Vorjahres (vollendete Jahre): unter 45
    mindestens 30 %, ab 45 bis unter 55 mindestens 25 %, ab 55 mindestens 15 % in Aktien.
    @key p108h/abs1/z2/litb/strich1, p108h/abs1/z2/litb/strich2, p108h/abs1/z2/litb/strich3 -/
def bandLitB (alterEndeVorjahr : Nat) : Quotenband :=
  if alterEndeVorjahr < 45 then ⟨30, none⟩ else if alterEndeVorjahr < 55 then ⟨25, none⟩ else ⟨15, none⟩

/-- § 108h Abs 1 Z 2 lit c Satz 1: Vertragsabschlüsse nach dem 31. Juli 2013.
    @key p108h/abs1/z2/litc/satz1 -/
def litCGilt (abschluss : Datum) : Bool := Datum.lt ⟨2013, 7, 31⟩ abschluss

/-- lit c: unter 50 (am 31. Dezember des Vorjahres noch nicht vollendet) mindestens 15 % und höchstens 60 %,
    ab 50 mindestens 5 % und höchstens 50 % in Aktien.
    @key p108h/abs1/z2/litc/strich1, p108h/abs1/z2/litc/strich2 -/
def bandLitC (alterEndeVorjahr : Nat) : Quotenband :=
  if alterEndeVorjahr < 50 then ⟨15, some 60⟩ else ⟨5, some 50⟩

/-- § 108h Abs 1 Z 2 Schlussteil Satz 1: Aktienquote = Tageswert der Aktien im Verhältnis zum Tageswert der
    gesamten Veranlagungen, mit dem Band verglichen (ganzzahlig, ohne Rundung; bei einer Veranlagung von 0
    gibt es keine Quote).
    @key p108h/abs1/z2/s1/satz1 -/
def quoteImBand (aktien gesamt : Nat) (b : Quotenband) : Bool :=
  0 < gesamt && b.mindest * gesamt ≤ 100 * aktien &&
    (match b.hoechst with
     | none => true
     | some h => 100 * aktien ≤ h * gesamt)

/-- § 108h Abs 1 Z 2 Schlussteil Satz 3: Die Aktienquote ist auf Basis eines Jahresdurchschnittes zu
    ermitteln. Lesart: Durchschnitt der Tageswerte (Summe der Aktienwerte im Verhältnis zur Summe der
    gesamten Veranlagungen), nicht Durchschnitt der Tagesquoten.
    @key p108h/abs1/z2/s1/satz3 -/
def quoteJahresdurchschnittImBand (aktienTage gesamtTage : List Nat) (b : Quotenband) : Bool :=
  quoteImBand (aktienTage.foldl (· + ·) 0) (gesamtTage.foldl (· + ·) 0) b

/-- § 108h Abs 1 Z 2 Schlussteil Satz 4: Im Fall einer Unterdeckung am Ende des Geschäftsjahres hat
    innerhalb einer zweimonatigen Übergangsfrist eine Aufstockung zu erfolgen (Lesart: bis zum Tag, der
    zwei Monate nach dem Ende des Geschäftsjahres numerisch entspricht, einschließlich).
    @key p108h/abs1/z2/s1/satz4 -/
def aufstockungRechtzeitig (geschaeftsjahrEnde aufstockung : Datum) : Bool :=
  Datum.le aufstockung (Datum.plusMonate geschaeftsjahrEnde 2)

/-- § 108h Abs 1 Z 2 lit d Satz 3: Die Veranlagung ist ab dem Ende der Mindestlaufzeit (§ 108g Abs 1 Z 2),
    im Fall einer späteren Erklärung ab deren Abgabe, anzupassen.
    @key p108h/abs1/z2/litd/satz3 -/
def anpassungAb (endeMindestlaufzeit erklaerung : Datum) : Datum :=
  if Datum.lt endeMindestlaufzeit erklaerung then erklaerung else endeMindestlaufzeit

/-- Ergebnis der Bestimmung des anwendbaren Bandes nach § 108h Abs 1 Z 2. -/
inductive Anforderung where
  /-- Genau ein Band gilt. -/
  | band (b : Quotenband)
  /-- Der Wortlaut lässt mehrere Bänder zu (die Randtage von lit a, lit b und lit c bei der Lesart
      „einschließlich“); das Modell entscheidet nicht. -/
  | mehrdeutig
  /-- Keines der Bänder erfasst den Fall. -/
  | keine
  deriving DecidableEq, Repr

/-- Das nach § 108h Abs 1 Z 2 anwendbare Band am Prüftag `tag`. Die Erklärung nach lit b ersetzt für
    Verträge vor dem 1. Jänner 2010 das Band der lit a durch das Lebenszyklusmodell (lit b Satz 1: „sowie für
    Vertragsabschlüsse vor dem 1. Jänner 2010, wenn eine Erklärung … abgegeben worden ist“). Die Erklärung nach
    lit d (`erklaerungLitD`: Tag der Abgabe) stellt den Vertrag auf lit c um, ab dem Ende der Mindestlaufzeit,
    bei späterer Erklärung ab deren Abgabe (lit d Satz 3, `anpassungAb`); vorher gilt das bisherige Band. Die Erklärung muss nach Satz 1 bis zum Ablauf der vertraglich
    vereinbarten Laufzeit (`laufzeitEnde`) abgegeben werden; eine spätere bleibt (Lesart) ohne Wirkung.
    Führt der Wortlaut zu mehreren Bändern, ist das Ergebnis `mehrdeutig`.
    @key p108h/abs1/z2/satz1, p108h/abs1/z2/litd/satz1 -/
def geltendesBand (z : Zwischen) (abschluss : Datum) (erklaerungLitB : Bool) (erklaerungLitD : Option Datum)
    (endeMindestlaufzeit tag : Datum) (alterEndeVorjahr : Nat) (laufzeitEnde : Datum) : Anforderung :=
  -- das bisherige Band: genau eines der Bänder lit a bis c erfasst den Fall
  let bisheriges : Anforderung :=
    match (if litAGilt abschluss && !erklaerungLitB then [bandLitA] else []) ++
        (if litBGilt z abschluss erklaerungLitB then [bandLitB alterEndeVorjahr] else []) ++
        (if litCGilt abschluss then [bandLitC alterEndeVorjahr] else []) with
    | [b] => .band b
    | [] => .keine
    | _ => .mehrdeutig
  match erklaerungLitD with
  | some e =>
    -- Satz 1: die Erklärung wirkt nur, wenn sie bis zum Ablauf der vertraglich vereinbarten Laufzeit
    -- abgegeben wird (Lesart: eine spätere Erklärung bleibt ohne Wirkung)
    if Datum.le e laufzeitEnde && Datum.le (anpassungAb endeMindestlaufzeit e) tag then
      .band (bandLitC alterEndeVorjahr)
    else bisheriges
  | none => bisheriges

/-- Die Art der Veranlagungslinie nach Z 2: lit a und b oder lit c und d (für die Mindestanteile der Z 3
    Satz 3). -/
inductive Linie where
  | litAB
  | litCD
  deriving DecidableEq, Repr

/-- § 108h Abs 1 Z 3 Satz 3: Die Anforderung an die erstzugelassenen Aktien gilt für Veranlagungen nach
    Z 2 lit a und b zu 100 %, für Veranlagungen nach lit c und d zu mindestens 60 % der tatsächlich
    gehaltenen Aktien.
    @key p108h/abs1/z3/satz3 -/
def mindestanteilZulaessigerAktien : Linie → Nat
  | .litAB => 100
  | .litCD => 60

/-- Ob der Anteil zulässiger (erstzugelassener) Aktien an den gehaltenen Aktien genügt. -/
def anteilZulaessigGenuegt (l : Linie) (zulaessig gehalten : Nat) : Bool :=
  mindestanteilZulaessigerAktien l * gehalten ≤ 100 * zulaessig

/-- § 108h Abs 1 Z 3 Satz 2: Der Anteil der Börsekapitalisierung der in diesem Staat erstzugelassenen
    Aktien darf in einem mehrjährigen Zeitraum 40 % des Bruttoinlandsproduktes nicht übersteigen (genau
    40 % genügen; welcher „mehrjährige Zeitraum“ gemeint ist, sagt der Text nicht).
    @key p108h/abs1/z3/satz2 -/
def boersenstaatZulaessig (boersenkapitalisierung bruttoinlandsprodukt : Nat) : Bool :=
  100 * boersenkapitalisierung ≤ 40 * bruttoinlandsprodukt

/-- § 108h Abs 1 Z 3 Satz 1: Aktien an einem geregelten Markt einer Börse in einem Mitgliedstaat der
    Europäischen Union oder einem Staat des Europäischen Wirtschaftsraumes erstzugelassen.
    @key p108h/abs1/z3/satz1 -/
def boerseInEuOderEwr (euMitgliedstaat ewrStaat geregelterMarkt erstzugelassen : Bool) : Bool :=
  (euMitgliedstaat || ewrStaat) && geregelterMarkt && erstzugelassen

/-- § 108h Abs 1 Z 4: Die Zukunftsvorsorgeeinrichtung schüttet keine Gewinne aus.
    @key p108h/abs1/z4 -/
def keineGewinnausschuettung (ausgeschuettetCent : Nat) : Bool := ausgeschuettetCent == 0

/-- § 108h Abs 1 Z 5 Satz 1: Garantiert ist, dass der für die Verrentung zur Verfügung stehende
    Auszahlungsbetrag nicht geringer ist als die Summe der eingezahlten Beiträge zuzüglich der
    gutgeschriebenen Prämien (gleich genügt).
    @key p108h/abs1/z5/satz1 -/
def garantieErfuellt (auszahlungsbetragCent beitraegeCent praemienCent : Nat) : Bool :=
  beitraegeCent + praemienCent ≤ auszahlungsbetragCent

/-- § 108h Abs 1 Z 5 Satz 2: Die Garantie erlischt, wenn der Steuerpflichtige eine Verfügung im Sinn des
    § 108i Abs 1 Z 1 trifft.
    @key p108h/abs1/z5/satz2 -/
def garantieBesteht (verfuegungNachZ1Getroffen : Bool) : Bool := !verfuegungNachZ1Getroffen

/-- § 108h Abs 1 Z 1 lit c: Versicherungsunternehmen mit Sitz in einem EWR-Vertragsstaat, die die
    Rentenversicherung betreiben (lit a und lit b sind Einrichtungen nach ihrer Rechtsform, hier nicht
    weiter geprüft).
    @key p108h/abs1/satz1, p108h/abs1/z1/satz1, p108h/abs1/z1/lita, p108h/abs1/z1/litb, p108h/abs1/z1/litc -/
def versicherungsunternehmenZulaessig (sitzInEwr rentenversicherung : Bool) : Bool :=
  sitzInEwr && rentenversicherung

/-- Die schriftlichen Informationen vor Abgabe der Vertragserklärung nach § 108h Abs 3. -/
structure Information where
  /-- Z 1: Höhe der in den Beiträgen enthaltenen Kosten. -/
  kosten : Bool
  /-- Z 2: mögliche sonstige Kosten. -/
  sonstigeKosten : Bool
  /-- Z 3: veranlagter Betrag. -/
  veranlagterBetrag : Bool
  /-- Z 4: gesetzliche Vorgaben zur Veranlagung. -/
  gesetzlicheVorgaben : Bool
  /-- Z 5: Veranlagungsstrategie. -/
  strategie : Bool
  /-- Z 6: Rechnungsgrundlagen für eine allfällige Rente. -/
  rechnungsgrundlagen : Bool

/-- § 108h Abs 3 Satz 1: Bei Vertragsabschlüssen nach dem 31. Juli 2013 haben Versicherungsunternehmen
    gemäß Abs 1 Z 1 lit c vor Abgabe der Vertragserklärung über alle sechs Punkte schriftlich zu informieren.
    Für frühere Abschlüsse sagt Abs 3 nichts (`none`).
    @key p108h/abs3/satz1, p108h/abs3/z1, p108h/abs3/z2, p108h/abs3/z3, p108h/abs3/z4, p108h/abs3/z5, p108h/abs3/z6 -/
def informationVollstaendigVersicherung (abschluss : Datum) (i : Information) : Option Bool :=
  if litCGilt abschluss then
    some (i.kosten && i.sonstigeKosten && i.veranlagterBetrag && i.gesetzlicheVorgaben && i.strategie &&
      i.rechnungsgrundlagen)
  else none

/-- § 108h Abs 4: Für Betriebliche Vorsorgekassen gelten Abs 3 Z 1 bis 5 sinngemäß (Z 6 nicht). Abs 3 gilt
    für Vertragsabschlüsse nach dem 31. Juli 2013; für frühere Abschlüsse nennt der Text keine Pflicht (`none`).
    @key p108h/abs4 -/
def informationVollstaendigVorsorgekasse (abschluss : Datum) (i : Information) : Option Bool :=
  if litCGilt abschluss then
    some (i.kosten && i.sonstigeKosten && i.veranlagterBetrag && i.gesetzlicheVorgaben && i.strategie)
  else none

def beispielInformation : Information :=
  { kosten := true, sonstigeKosten := true, veranlagterBetrag := true, gesetzlicheVorgaben := true,
    strategie := true, rechnungsgrundlagen := true }

theorem baender_beispiele :
    bandLitB 44 = ⟨30, none⟩ ∧ bandLitB 45 = ⟨25, none⟩ ∧ bandLitB 54 = ⟨25, none⟩ ∧ bandLitB 55 = ⟨15, none⟩ ∧
    bandLitC 49 = ⟨15, some 60⟩ ∧ bandLitC 50 = ⟨5, some 50⟩ ∧
    litAGilt ⟨2009, 12, 31⟩ = true ∧ litAGilt ⟨2010, 1, 1⟩ = false ∧
    litCGilt ⟨2013, 7, 31⟩ = false ∧ litCGilt ⟨2013, 8, 1⟩ = true ∧
    litBGilt .einschliesslich ⟨2009, 12, 31⟩ false = true ∧ litBGilt .einschliesslich ⟨2009, 12, 30⟩ false = false ∧
    litBGilt .einschliesslich ⟨2013, 8, 1⟩ false = true ∧ litBGilt .einschliesslich ⟨2013, 8, 2⟩ false = false ∧
    litBGilt .ausschliesslich ⟨2009, 12, 31⟩ false = false ∧ litBGilt .ausschliesslich ⟨2010, 1, 1⟩ false = true ∧
    litBGilt .ausschliesslich ⟨2013, 7, 31⟩ false = true ∧ litBGilt .ausschliesslich ⟨2013, 8, 1⟩ false = false ∧
    litBGilt .ausschliesslich ⟨2008, 5, 5⟩ true = true ∧ litBGilt .ausschliesslich ⟨2008, 5, 5⟩ false = false ∧
    litBGilt .ausschliesslich ⟨2010, 1, 1⟩ true = true ∧ litBGilt .einschliesslich ⟨2014, 1, 1⟩ true = false ∧
    litBGilt .ausschliesslich ⟨2009, 12, 31⟩ true = true ∧ litBGilt .ausschliesslich ⟨2009, 12, 31⟩ false = false := by
  decide

/-- Die Lesart von „zwischen dem 31. Dezember 2009 und dem 1. August 2013“ ändert das Ergebnis an den beiden
    Randtagen: Einschließlich gelesen, erfassen am 31. Dezember 2009 lit a und lit b und am 1. August 2013 lit b
    und lit c zugleich (`mehrdeutig`); ausschließlich gelesen bleibt an jedem Tag genau ein Band. Die Erklärung
    nach lit b ersetzt das Band der lit a (Lebenszyklus statt 30 %), die Erklärung nach lit d stellt ab
    `anpassungAb` auf lit c um. -/
theorem zwischen_lesarten :
    geltendesBand .einschliesslich ⟨2009, 12, 31⟩ false none ⟨2020, 1, 1⟩ ⟨2012, 1, 1⟩ 40 ⟨2030, 1, 1⟩ = .mehrdeutig ∧
    geltendesBand .einschliesslich ⟨2013, 8, 1⟩ false none ⟨2020, 1, 1⟩ ⟨2014, 1, 1⟩ 40 ⟨2030, 1, 1⟩ = .mehrdeutig ∧
    geltendesBand .ausschliesslich ⟨2009, 12, 31⟩ false none ⟨2020, 1, 1⟩ ⟨2012, 1, 1⟩ 40 ⟨2030, 1, 1⟩ = .band ⟨30, none⟩ ∧
    geltendesBand .ausschliesslich ⟨2013, 8, 1⟩ false none ⟨2025, 1, 1⟩ ⟨2014, 1, 1⟩ 40 ⟨2030, 1, 1⟩ = .band ⟨15, some 60⟩ ∧
    geltendesBand .ausschliesslich ⟨2013, 7, 31⟩ false none ⟨2025, 1, 1⟩ ⟨2014, 1, 1⟩ 40 ⟨2030, 1, 1⟩ = .band ⟨30, none⟩ ∧
    geltendesBand .ausschliesslich ⟨2011, 6, 1⟩ false none ⟨2025, 1, 1⟩ ⟨2012, 1, 1⟩ 52 ⟨2030, 1, 1⟩ = .band ⟨25, none⟩ ∧
    geltendesBand .ausschliesslich ⟨2015, 6, 1⟩ false none ⟨2025, 1, 1⟩ ⟨2016, 1, 1⟩ 52 ⟨2030, 1, 1⟩ = .band ⟨5, some 50⟩ ∧
    geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ false none ⟨2020, 1, 1⟩ ⟨2012, 1, 1⟩ 56 ⟨2030, 1, 1⟩ = .band ⟨30, none⟩ ∧
    geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ true none ⟨2020, 1, 1⟩ ⟨2012, 1, 1⟩ 56 ⟨2030, 1, 1⟩ = .band ⟨15, none⟩ ∧
    geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ false (some ⟨2015, 5, 5⟩) ⟨2020, 1, 1⟩ ⟨2019, 12, 31⟩ 40 ⟨2030, 1, 1⟩ = .band ⟨30, none⟩ ∧
    geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ false (some ⟨2015, 5, 5⟩) ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ 40 ⟨2030, 1, 1⟩ = .band ⟨15, some 60⟩ ∧
    geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ false (some ⟨2022, 5, 5⟩) ⟨2020, 1, 1⟩ ⟨2022, 5, 4⟩ 40 ⟨2030, 1, 1⟩ = .band ⟨30, none⟩ ∧
    geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ false (some ⟨2022, 5, 5⟩) ⟨2020, 1, 1⟩ ⟨2022, 5, 5⟩ 40 ⟨2030, 1, 1⟩ = .band ⟨15, some 60⟩ ∧
    geltendesBand .einschliesslich ⟨2009, 12, 31⟩ false (some ⟨2015, 5, 5⟩) ⟨2020, 1, 1⟩ ⟨2012, 1, 1⟩ 40 ⟨2030, 1, 1⟩ = .mehrdeutig ∧
    geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ true (some ⟨2015, 5, 5⟩) ⟨2020, 1, 1⟩ ⟨2012, 1, 1⟩ 56 ⟨2030, 1, 1⟩ = .band ⟨15, none⟩ ∧
    geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ true (some ⟨2015, 5, 5⟩) ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ 56 ⟨2030, 1, 1⟩ = .band ⟨5, some 50⟩ ∧
    geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ false (some ⟨2030, 1, 1⟩) ⟨2020, 1, 1⟩ ⟨2031, 1, 1⟩ 40 ⟨2030, 1, 1⟩ = .band ⟨15, some 60⟩ ∧
    geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ false (some ⟨2030, 1, 2⟩) ⟨2020, 1, 1⟩ ⟨2031, 1, 1⟩ 40 ⟨2030, 1, 1⟩ = .band ⟨30, none⟩ ∧
    geltendesBand .ausschliesslich ⟨2010, 6, 1⟩ false none ⟨2020, 1, 1⟩ ⟨2012, 1, 1⟩ 56 ⟨2030, 1, 1⟩ = .band ⟨15, none⟩ ∧
    geltendesBand .ausschliesslich ⟨2010, 6, 1⟩ false (some ⟨2030, 1, 1⟩) ⟨2040, 1, 1⟩ ⟨2012, 1, 1⟩ 52 ⟨2030, 1, 1⟩ = .band ⟨25, none⟩ ∧
    geltendesBand .ausschliesslich ⟨2015, 6, 1⟩ false (some ⟨2030, 1, 1⟩) ⟨2040, 1, 1⟩ ⟨2016, 1, 1⟩ 52 ⟨2030, 1, 1⟩ = .band ⟨5, some 50⟩ ∧
    geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ true none ⟨2020, 1, 1⟩ ⟨2012, 1, 1⟩ 40 ⟨2030, 1, 1⟩ =
      geltendesBand .ausschliesslich ⟨2009, 6, 1⟩ false none ⟨2020, 1, 1⟩ ⟨2012, 1, 1⟩ 40 ⟨2030, 1, 1⟩ := by
  decide

theorem quote_beispiele :
    quoteImBand 30 100 ⟨30, none⟩ = true ∧ quoteImBand 29 100 ⟨30, none⟩ = false ∧
    quoteImBand 100 100 ⟨30, none⟩ = true ∧ quoteImBand 0 0 ⟨0, none⟩ = false ∧ quoteImBand 1 1 ⟨30, none⟩ = true ∧
    quoteImBand 100 101 ⟨100, none⟩ = false ∧ quoteImBand 100 100 ⟨100, none⟩ = true ∧
    quoteImBand 100 100 ⟨0, some 99⟩ = false ∧ quoteImBand 99 100 ⟨0, some 99⟩ = true ∧
    quoteImBand 60 100 ⟨15, some 60⟩ = true ∧ quoteImBand 61 100 ⟨15, some 60⟩ = false ∧
    quoteImBand 15 100 ⟨15, some 60⟩ = true ∧ quoteImBand 14 100 ⟨15, some 60⟩ = false ∧
    quoteJahresdurchschnittImBand [10, 30] [100, 100] ⟨15, some 25⟩ = true ∧
    quoteJahresdurchschnittImBand [10, 30] [100, 100] ⟨21, some 25⟩ = false ∧
    quoteJahresdurchschnittImBand [10, 30] [100, 100] ⟨15, some 19⟩ = false ∧
    quoteJahresdurchschnittImBand [] [] ⟨0, none⟩ = false ∧
    quoteJahresdurchschnittImBand [10, 30] [100, 100] ⟨20, some 20⟩ = true ∧
    aufstockungRechtzeitig ⟨2020, 12, 31⟩ ⟨2021, 2, 28⟩ = true ∧
    aufstockungRechtzeitig ⟨2020, 12, 31⟩ ⟨2021, 3, 1⟩ = false ∧
    anpassungAb ⟨2020, 1, 1⟩ ⟨2019, 5, 5⟩ = ⟨2020, 1, 1⟩ ∧ anpassungAb ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ = ⟨2020, 1, 1⟩ ∧
    anpassungAb ⟨2020, 1, 1⟩ ⟨2021, 5, 5⟩ = ⟨2021, 5, 5⟩ := by
  decide

theorem boerse_garantie_beispiele :
    mindestanteilZulaessigerAktien .litAB = 100 ∧ mindestanteilZulaessigerAktien .litCD = 60 ∧
    anteilZulaessigGenuegt .litAB 10 10 = true ∧ anteilZulaessigGenuegt .litAB 9 10 = false ∧ anteilZulaessigGenuegt .litAB 100 101 = false ∧
    anteilZulaessigGenuegt .litCD 6 10 = true ∧ anteilZulaessigGenuegt .litCD 5 10 = false ∧
    boersenstaatZulaessig 40 100 = true ∧ boersenstaatZulaessig 41 100 = false ∧ boersenstaatZulaessig 40 99 = false ∧
    boerseInEuOderEwr true false true true = true ∧ boerseInEuOderEwr false true true true = true ∧
    boerseInEuOderEwr false false true true = false ∧ boerseInEuOderEwr true false false true = false ∧
    boerseInEuOderEwr true false true false = false ∧
    keineGewinnausschuettung 0 = true ∧ keineGewinnausschuettung 1 = false ∧
    garantieErfuellt 1100 1000 100 = true ∧ garantieErfuellt 1099 1000 100 = false ∧
    garantieBesteht false = true ∧ garantieBesteht true = false ∧
    versicherungsunternehmenZulaessig true true = true ∧ versicherungsunternehmenZulaessig false true = false ∧
    versicherungsunternehmenZulaessig true false = false := by
  decide

theorem information_beispiele :
    informationVollstaendigVersicherung ⟨2013, 8, 1⟩ beispielInformation = some true ∧
    informationVollstaendigVersicherung ⟨2013, 7, 31⟩ beispielInformation = none ∧
    informationVollstaendigVersicherung ⟨2014, 1, 1⟩ { beispielInformation with kosten := false } = some false ∧
    informationVollstaendigVersicherung ⟨2014, 1, 1⟩ { beispielInformation with sonstigeKosten := false } = some false ∧
    informationVollstaendigVersicherung ⟨2014, 1, 1⟩ { beispielInformation with veranlagterBetrag := false } = some false ∧
    informationVollstaendigVersicherung ⟨2014, 1, 1⟩ { beispielInformation with gesetzlicheVorgaben := false } = some false ∧
    informationVollstaendigVersicherung ⟨2014, 1, 1⟩ { beispielInformation with strategie := false } = some false ∧
    informationVollstaendigVersicherung ⟨2014, 1, 1⟩ { beispielInformation with rechnungsgrundlagen := false } = some false ∧
    informationVollstaendigVorsorgekasse ⟨2014, 1, 1⟩ beispielInformation = some true ∧
    informationVollstaendigVorsorgekasse ⟨2013, 7, 31⟩ { beispielInformation with kosten := false } = none ∧
    informationVollstaendigVorsorgekasse ⟨2014, 1, 1⟩ { beispielInformation with kosten := false } = some false ∧
    informationVollstaendigVorsorgekasse ⟨2014, 1, 1⟩ { beispielInformation with sonstigeKosten := false } = some false ∧
    informationVollstaendigVorsorgekasse ⟨2014, 1, 1⟩ { beispielInformation with veranlagterBetrag := false } = some false ∧
    informationVollstaendigVorsorgekasse ⟨2014, 1, 1⟩ { beispielInformation with gesetzlicheVorgaben := false } = some false ∧
    informationVollstaendigVorsorgekasse ⟨2014, 1, 1⟩ { beispielInformation with strategie := false } = some false := by
  decide

/-- Abs 3 Z 6 (Rechnungsgrundlagen einer Rente) verlangt nur das Versicherungsunternehmen: Fehlt allein sie,
    ist die Information bei der Versicherung unvollständig, bei der Vorsorgekasse vollständig. -/
theorem z6_nur_versicherung :
    informationVollstaendigVersicherung ⟨2014, 1, 1⟩ { beispielInformation with rechnungsgrundlagen := false } =
      some false ∧
    informationVollstaendigVorsorgekasse ⟨2014, 1, 1⟩ { beispielInformation with rechnungsgrundlagen := false } =
      some true := by
  decide

/-! ## § 108i: Verfügung des Steuerpflichtigen über Ansprüche -/

/-- Ziel einer Überweisung nach § 108i Abs 1 Z 3. -/
inductive Ueberweisungsziel where
  /-- lit a: Einmalprämie für eine Pensionszusatzversicherung (§ 108b). -/
  | pensionszusatzversicherung
  /-- lit b: Kreditinstitut zum Erwerb von Anteilen an einem Pensionsinvestmentfonds (Auszahlungsplan). -/
  | pensionsinvestmentfonds
  /-- lit c: Pensionskasse, bei der der Anwartschaftsberechtigte schon Berechtigter ist. -/
  | pensionskasse
  /-- lit d: Betriebliche Kollektivversicherung, bei der der Anwartschaftsberechtigte schon Berechtigter ist. -/
  | betrieblicheKollektivversicherung
  /-- lit e: Einmalprämie für eine selbständige Pflegeversicherung. -/
  | pflegeversicherung
  deriving DecidableEq, Repr

/-- Die Verfügungen nach § 108i Abs 1. -/
inductive Verfuegung where
  /-- Z 1: Auszahlung der aus den Beiträgen resultierenden Ansprüche. -/
  | auszahlung
  /-- Z 2: Übertragung auf eine andere Zukunftsvorsorgeeinrichtung. -/
  | uebertragung
  /-- Z 3: Überweisung an ein Ziel. -/
  | ueberweisung (ziel : Ueberweisungsziel)
  deriving DecidableEq, Repr

/-- § 108i Abs 1 Satz 1 und Schlussteil: Nach einem Zeitraum von mindestens zehn Jahren ab Einzahlung des
    ersten Beitrages kann der Steuerpflichtige die Verfügung verlangen. Der Zeitraum ist zurückgelegt, wenn
    der Verlangenstag nicht vor dem Tag liegt, der zehn Jahre nach dem Tag der ersten Einzahlung liegt
    (Lesart: einschließlich).
    @key p108i/abs1/satz1, p108i/abs1/s1 -/
def verfuegungVerlangbar (ersteEinzahlung verlangen : Datum) : Bool :=
  Datum.le (Datum.plusJahre ersteEinzahlung 10) verlangen

/-- § 108i Abs 1 Z 1 Satz 2: Bei der Auszahlung treten die Rechtsfolgen des § 108g Abs 5 ein; bei
    Übertragung und Überweisung sagt § 108i dazu nichts (`none`; für Einmalprämien vgl. § 108g Abs 1
    Schlussteil Satz 3).
    @key p108i/abs1/z1/satz1, p108i/abs1/z1/satz2, p108i/abs1/z2 -/
def rechtsfolgeNach108gAbs5 : Verfuegung → Option Bool
  | .auszahlung => some true
  | _ => none

/-- § 108i Abs 1 Z 3 lit a: Bei der Einmalprämie für eine Pensionszusatzversicherung kann abweichend von
    § 108b Abs 1 Z 2 vorgesehen werden, dass die Zusatzpension frühestens mit Vollendung des 40.
    Lebensjahres auszuzahlen ist (40 genügt).
    @key p108i/abs1/z3/satz1, p108i/abs1/z3/lita -/
def zusatzpensionAbweichendMoeglich (alterBeiAuszahlungsbeginn : Nat) : Bool := 40 ≤ alterBeiAuszahlungsbeginn

/-- Eine Überweisung nach § 108i Abs 1 Z 3 mit den Merkmalen des jeweiligen Ziels. Alle Tatsachen sind
    Pflichtfelder. -/
structure Ueberweisung where
  ziel : Ueberweisungsziel
  /-- Der Steuerpflichtige hat den Vertrag nachweislich abgeschlossen (lit a und e). -/
  nachweislichAbgeschlossen : Bool
  /-- Es handelt sich um eine Einmalprämie (lit a und e). -/
  einmalpraemie : Bool
  /-- Unwiderruflicher Auszahlungsplan gemäß § 174 Abs 2 Z 2 InvFG 2011 (lit b). -/
  auszahlungsplanUnwiderruflich : Bool
  /-- Der Anwartschaftsberechtigte ist schon Berechtigter (lit c und d). -/
  schonBerechtigter : Bool
  /-- Rückkauf und Kapitalabfindung sind ausgeschlossen (lit e). -/
  rueckkaufAusgeschlossen : Bool
  /-- Die Leistung ist an einen Anspruch auf Pflegegeld nach dem Bundespflegegeldgesetz geknüpft (lit e). -/
  anPflegegeldGeknuepft : Bool

/-- § 108i Abs 1 Z 3 lit a bis e: Voraussetzungen des jeweiligen Überweisungsziels. Lit a: Einmalprämie für
    eine nachweislich abgeschlossene Pensionszusatzversicherung; lit b: unwiderruflicher Auszahlungsplan;
    lit c und d: Anwartschaftsberechtigter ist schon Berechtigter; lit e: Einmalprämie für eine nachweislich
    abgeschlossene Pflegeversicherung, Rückkauf und Kapitalabfindung ausgeschlossen und Leistung an Pflegegeld
    geknüpft.
    @key p108i/abs1/z3/litb, p108i/abs1/z3/litc, p108i/abs1/z3/litd, p108i/abs1/z3/lite -/
def ueberweisungszielErfuellt (u : Ueberweisung) : Bool :=
  match u.ziel with
  | .pensionszusatzversicherung => u.nachweislichAbgeschlossen && u.einmalpraemie
  | .pensionsinvestmentfonds => u.auszahlungsplanUnwiderruflich
  | .pensionskasse => u.schonBerechtigter
  | .betrieblicheKollektivversicherung => u.schonBerechtigter
  | .pflegeversicherung =>
    u.nachweislichAbgeschlossen && u.einmalpraemie && u.rueckkaufAusgeschlossen && u.anPflegegeldGeknuepft

/-- § 108i Abs 2 Satz 2: Abweichend von § 23g Abs 2 InvFG 1993 sind Übertragungen von Veranlagungen in
    Pensionsinvestmentsfondsanteile, die die Voraussetzungen des § 108h Abs 1 nicht erfüllen, in
    Zukunftsvorsorgeeinrichtungen bis zum 31. Dezember 2005 zulässig (der 31. Dezember 2005 eingeschlossen); danach sagt Satz 2 nichts (`none`).
    @key p108i/abs2/satz2 -/
def uebertragungNichtErfuellendZulaessig (uebertragung : Datum) : Option Bool :=
  if Datum.le uebertragung ⟨2005, 12, 31⟩ then some true else none

/-- § 108i Abs 2 Satz 1: Bei Veranlagungen in Pensionsinvestmentsfondsanteile, die die Voraussetzungen des
    § 108h Abs 1 erfüllen, sind abweichend von § 174 Abs 2 InvFG 2011 Verfügungen nach Abs 1 zulässig;
    für Anteile, die sie nicht erfüllen, sagt Satz 1 nichts (`none`).
    @key p108i/abs2/satz1 -/
def verfuegungInvFgAbweichend (erfuelltVoraussetzungen108h : Bool) : Option Bool :=
  if erfuelltVoraussetzungen108h then some true else none

/-- § 108i Abs 2 Satz 3: Der Übertragungsbetrag gilt nicht als Beitrag zu einer Zukunftsvorsorgeeinrichtung
    im Sinn des § 108g Abs 1 (`some false`); für andere Beträge sagt Satz 3 nichts (`none`).
    @key p108i/abs2/satz3 -/
def giltAlsBeitrag (istUebertragungsbetrag : Bool) : Option Bool :=
  if istUebertragungsbetrag then some false else none

def beispielUeberweisung : Ueberweisung :=
  { ziel := .pensionszusatzversicherung, nachweislichAbgeschlossen := true, einmalpraemie := true,
    auszahlungsplanUnwiderruflich := false, schonBerechtigter := false, rueckkaufAusgeschlossen := false,
    anPflegegeldGeknuepft := false }

theorem verfuegung_beispiele :
    verfuegungVerlangbar ⟨2010, 5, 5⟩ ⟨2020, 5, 5⟩ = true ∧ verfuegungVerlangbar ⟨2010, 5, 5⟩ ⟨2020, 5, 4⟩ = false ∧
    verfuegungVerlangbar ⟨2010, 5, 5⟩ ⟨2021, 1, 1⟩ = true ∧
    rechtsfolgeNach108gAbs5 .auszahlung = some true ∧ rechtsfolgeNach108gAbs5 .uebertragung = none ∧
    rechtsfolgeNach108gAbs5 (.ueberweisung .pflegeversicherung) = none ∧
    zusatzpensionAbweichendMoeglich 40 = true ∧ zusatzpensionAbweichendMoeglich 39 = false ∧
    ueberweisungszielErfuellt beispielUeberweisung = true ∧
    ueberweisungszielErfuellt { beispielUeberweisung with nachweislichAbgeschlossen := false } = false ∧
    ueberweisungszielErfuellt { beispielUeberweisung with einmalpraemie := false } = false ∧
    ueberweisungszielErfuellt { beispielUeberweisung with ziel := .pensionsinvestmentfonds, auszahlungsplanUnwiderruflich := true } = true ∧
    ueberweisungszielErfuellt { beispielUeberweisung with ziel := .pensionsinvestmentfonds, schonBerechtigter := true } = false ∧
    ueberweisungszielErfuellt { beispielUeberweisung with ziel := .pensionskasse, schonBerechtigter := true } = true ∧
    ueberweisungszielErfuellt { beispielUeberweisung with ziel := .pensionskasse, auszahlungsplanUnwiderruflich := true } = false ∧
    ueberweisungszielErfuellt { beispielUeberweisung with ziel := .betrieblicheKollektivversicherung, schonBerechtigter := true } = true ∧
    ueberweisungszielErfuellt { beispielUeberweisung with ziel := .betrieblicheKollektivversicherung, anPflegegeldGeknuepft := true } = false ∧
    ueberweisungszielErfuellt { beispielUeberweisung with ziel := .pflegeversicherung, rueckkaufAusgeschlossen := true, anPflegegeldGeknuepft := true } = true ∧
    ueberweisungszielErfuellt { beispielUeberweisung with ziel := .pflegeversicherung, rueckkaufAusgeschlossen := false, anPflegegeldGeknuepft := true } = false ∧
    ueberweisungszielErfuellt { beispielUeberweisung with ziel := .pflegeversicherung, rueckkaufAusgeschlossen := true, anPflegegeldGeknuepft := false } = false ∧
    ueberweisungszielErfuellt { beispielUeberweisung with ziel := .pflegeversicherung, nachweislichAbgeschlossen := false, rueckkaufAusgeschlossen := true, anPflegegeldGeknuepft := true } = false ∧
    ueberweisungszielErfuellt { beispielUeberweisung with ziel := .pflegeversicherung, einmalpraemie := false, rueckkaufAusgeschlossen := true, anPflegegeldGeknuepft := true } = false ∧
    uebertragungNichtErfuellendZulaessig ⟨2005, 12, 31⟩ = some true ∧ uebertragungNichtErfuellendZulaessig ⟨2006, 1, 1⟩ = none ∧
    giltAlsBeitrag true = some false ∧ giltAlsBeitrag false = none ∧
    verfuegungInvFgAbweichend true = some true ∧ verfuegungInvFgAbweichend false = none := by
  decide

/-- Ein Übertragungsbetrag (Einmalprämie aus einer Übertragung) ist von der Erstattung ausgenommen. -/
theorem uebertragung_keine_erstattung (z : Zukunftsvorsorge) (h : z.beitragsart = .einmalpraemieUebertragung)
    (p hb s : Nat) : erstattungCent z p hb s = none := by
  simp [erstattungCent, erstattungVoraussetzungen, h]

end AustrianLawLean.EStG.PraemienZukunftsvorsorge
