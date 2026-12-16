import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Dienstleistungen, Teilkündigung, Ersatzbeschaffung, Räumungsfrist und Scheinuntermieter (§§ 28, 31, 32, 33a, 34, 34a MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 28 (`NOR12032518`), § 31 (`NOR12032521`), § 32 (`NOR12032522`), § 33a (`NOR12040720`), § 34 (`NOR40008330`), § 34a (`NOR12032627`).

Zitate:
* **§ 28 MRG:**
  * § 28 Satz 1: „Besteht der vereinbarte Hauptmietzins ganz oder teilweise in Dienstleistungen des Hauptmieters, so kann der Hauptmieter verlangen, daß der Wert der Dienstleistungen in der Höhe veranschlagt werde, die dem jeweiligen ortsüblichen Entgelt für Dienstleistungen solcher Art entspricht.“
  * § 28 Satz 2: „Ergibt sich dadurch für die Dienstleistungen des Hauptmieters ein erheblich höherer Betrag als der nach diesem Bundesgesetz zulässige Mietzins, so hat der Vermieter dem Hauptmieter für die Dienstleistungen das angemessene Entgelt zu bezahlen.“
  * § 28 Satz 3: „Der Vermieter kann aber seinerseits vom Hauptmieter statt der Dienstleistungen die Entrichtung des nach diesem Bundesgesetz zulässigen Mietzinses in barem begehren; das gleiche gilt, wenn zwar das Dienstverhältnis, nicht aber das Hauptmietverhältnis beendet wird.“
* **§ 31 MRG:**
  * § 31 Abs 1 Satz 1: „Benötigt der Vermieter oder ein Miteigentümer des Hauses, der wenigstens Eigentümer zur Hälfte ist, einzelne Teile eines Mietgegenstandes für sich oder für Verwandte in gerader Linie dringend, so kann er den Mietvertrag in Ansehung dieser Teile aufkündigen, wenn der restliche Teil des Mietgegenstandes abgesondert benutzbar ist oder ohne unverhältnismäßige Schwierigkeiten abgesondert benutzbar gemacht werden kann und zur Befriedigung des Wohnbedürfnisses des Mieters und der schon bisher mit ihm im gemeinsamen Haushalt darin wohnenden eintrittsberechtigten Personen oder zur Besorgung seiner Geschäfte ausreicht.“
  * § 31 Abs 1 Satz 2: „Die hiefür erforderlichen Kosten hat mangels anderweitiger Vereinbarung der Vermieter zu tragen.“
  * § 31 Abs 2 Satz 1: „Im Rechtsstreit auf Grund von Einwendungen gegen eine Aufkündigung kann auf Antrag die Kündigung hinsichtlich einzelner Teile des ganz aufgekündigten Mietgegenstandes oder anderer als der vom Vermieter in Anspruch genommenen Teile als wirksam erkannt, hinsichtlich der übrigen aber aufgehoben werden, wenn der Kündigungsgrund nicht hinsichtlich des ganzen Mietgegenstandes gegeben ist und eine abgesonderte Benutzung der entstehenden Teile des Mietgegenstandes möglich ist oder ohne unverhältnismäßige Schwierigkeiten möglich gemacht werden kann.“
  * § 31 Abs 2 Satz 2: „Die Bestimmung des Abs. 1 über die Kosten findet Anwendung.“
  * § 31 Abs 3 Satz 1: „Wird eine Kündigung nur hinsichtlich eines Teiles des Mietgegenstandes als wirksam erkannt, so steht es dem Mieter frei zu erklären, daß er den Mietvertrag auch hinsichtlich des restlichen Teiles des Mietgegenstandes nicht fortsetzen will.“
  * § 31 Abs 3 Satz 2: „Eine solche Erklärung ist, um rechtsgültig zu sein, ohne Verzug nach Rechtskraft des Urteils gegenüber dem Vermieter abzugeben; der Mietvertrag endet dann hinsichtlich des ganzen Mietgegenstandes an dem Tage, der sich für den wirksam gekündigten Teil aus dem Urteil ergibt.“
  * § 31 Abs 3 Satz 3: „Muß der restliche Teil des Mietgegenstandes erst abgesondert benutzbar gemacht werden, so hat der Mieter dem Vermieter den diesem zugesprochenen Teil erst zu übergeben, wenn der ihm verbleibende Teil abgesondert benutzbar gemacht ist.“
  * § 31 Abs 3 Satz 4: „Die erforderlichen Arbeiten hat der Mieter zu gestatten.“
  * § 31 Abs 3 Satz 5: „Dies ist im Urteil auszusprechen.“
  * § 31 Abs 4 Satz 1: „In Fällen der in den vorhergehenden Absätzen bezeichneten Art hat der Mieter für den verbleibenden Teil des Mietgegenstandes einen Mietzins zu entrichten, der gegenüber dem bisher entrichteten Mietzins angemessen vermindert ist.“
  * § 31 Abs 4 Satz 2: „Entsteht darüber Streit, so kann der Vermieter oder der Mieter bei Gericht den Antrag auf Entscheidung stellen.“
  * § 31 Abs 5: „Die vorstehenden Bestimmungen gelten sinngemäß, wenn der Vermieter, der den Mietgegenstand mit Einrichtungsgegenständen vermietet hat, die Einrichtungsgegenstände oder einzelne von ihnen dringend benötigt, desgleichen für Nebenräume, wie Keller- oder Dachbodenräume, oder Nebenflächen, wie Terrassen, Hausgärten, Abstell- oder Ladeflächen, die mit einer Wohnung, einem Wohnraum oder einer sonstigen Räumlichkeit mitvermietet worden sind.“
  * § 31 Abs 6 Satz 1: „Überdies kann auch der Mieter die Miete von mitgemieteten Nebenräumen oder Nebenflächen aufkündigen, wenn die aufgekündigten Nebenräume oder Nebenflächen abgesondert benutzbar sind oder ohne unverhältnismäßige Schwierigkeiten abgesondert benutzbar gemacht werden können.“
  * § 31 Abs 6 Satz 2: „In diesen Fällen hat die für die Abtrennung erforderlichen Kosten mangels anderweitiger Vereinbarung der aufkündigende Mieter zu tragen.“
* **§ 32 MRG:**
  * § 32 Abs 1 Satz 1: „Kündigt der Vermieter dem Mieter einen Mietgegenstand aus Gründen des § 30 Abs. 2 Z 9, 11, 14 bis 16 auf, so kann er sich in der Kündigung vorbehalten, die hiernach gebotenen Ersatzmietgegenstände erst im Zug des Verfahrens anzubieten.“
  * § 32 Abs 1 Satz 2: „Erhebt der Mieter gegen diese Aufkündigung Einwendungen, so hat das Gericht vorab durch Zwischenurteil darüber zu entscheiden, ob der Kündigungsgrund – vorbehaltlich der Ersatzbeschaffung – gegeben ist.“
  * § 32 Abs 2 Satz 1: „Wird durch Zwischenurteil entschieden, daß der Kündigungsgrund gegeben ist, so hat der Vermieter binnen drei Monaten nach dem Eintritt der Rechtskraft des Zwischenurteils dem Mieter bei Geschäftsräumlichkeiten einen nach Lage und Beschaffenheit angemessenen, bei Wohnungen zwei entsprechende Wohnungen zur Auswahl mit Schriftsatz als Ersatz anzubieten.“
  * § 32 Abs 2 Satz 2: „Eine Wohnung ist entsprechend, wenn sie dem Mieter nach der Größe, der Ausstattung, der Lage und der Höhe des Mietzinses unter Berücksichtigung seiner persönlichen, familiären und wirtschaftlichen Verhältnisse zumutbar ist.“
  * § 32 Abs 2 Satz 3: „Das gleiche gilt, wenn der Mieter gegen die Aufkündigung Einwendungen nicht erhebt oder ausdrücklich erklärt, gegen das Vorliegen des Kündigungsgrundes Einwendungen nicht zu erheben.“
  * § 32 Abs 2 Satz 4: „Der Vermieter kann erst nach Ablauf von drei Monaten nach Zustellung des Anbots an den Mieter die Fortsetzung des Verfahrens beantragen.“
  * § 32 Abs 2 Satz 5: „Bietet der Vermieter innerhalb der dreimonatigen Frist die Ersatzmietgegenstände nicht an oder entspricht der Ersatz nach Ansicht des Mieters nicht den Erfordernissen, so kann der Mieter die Fortsetzung des Verfahrens beantragen.“
  * § 32 Abs 3 Satz 1: „Im Zug des fortgesetzten Verfahrens hat der Vermieter auf Begehren des Mieters überdies eine angemessene Entschädigung anzubieten.“
  * § 32 Abs 3 Satz 2: „Kommt der Vermieter diesem Begehren nicht nach oder ist die Höhe der Entschädigung strittig, so hat das Gericht vor Schluß der Verhandlung die angemessene Entschädigung durch Beschluß festzusetzen und nach Eintritt der Rechtskraft dieses Beschlusses über die Aufkündigung durch Endurteil zu entscheiden.“
  * § 32 Abs 3 Satz 3: „Die Aufkündigung ist für rechtswirksam zu erklären, wenn der Mieter“
  * § 32 Abs 3 Z 1: „spätestens im Zug des Rechtsstreits erster Instanz das Anbot bezüglich einer der angebotenen Wohnungen, bezüglich des sonst angebotenen Ersatzmietgegenstandes oder bezüglich der angebotenen oder vom Gericht festgesetzten Entschädigung angenommen hat; im Urteil ist die Pflicht zur Räumung Zug um Zug gegen Leistung des angenommenen Ersatzmietgegenstandes oder der angenommenen Entschädigung und unter gegenseitiger Aufhebung der Verfahrenskosten auszusprechen, oder“
  * § 32 Abs 3 Z 2: „weder einen Ersatzmietgegenstand noch eine Entschädigung angenommen hat und sich erweist, daß das Anbot bezüglich einer der angebotenen Wohnungen oder bezüglich des sonst angebotenen Ersatzmietgegenstandes im Sinn des Abs. 2 angemessen oder entsprechend gewesen ist; in diesem Fall gebührt dem Mieter, unbeschadet seiner Pflicht zur Räumung, die angemessene Entschädigung.“
  * § 32 Abs 4: „Eine Entschädigung ist angemessen, wenn sie die Kosten für die Beschaffung eines den Voraussetzungen des Abs. 2 angemessenen oder entsprechenden Ersatzmietgegenstandes deckt.“
  * § 32 Abs 5 Satz 1: „Der Vermieter hat überdies dem Mieter nach der Räumung die für den Umzug in der Gemeinde erforderlichen Übersiedlungskosten zu ersetzen.“
  * § 32 Abs 5 Satz 2: „Das gleiche gilt im Fall des Umzugs in eine angebotene Ersatzwohnung oder Geschäftsräumlichkeit, die außerhalb des Gemeindegebiets gelegen ist.“
  * § 32 Abs 5 Satz 3: „Zieht der Betroffene in eine außerhalb des Gemeindegebiets gelegene Wohnung um, die nicht angeboten (Abs. 2) worden ist, so hat der Vermieter die Übersiedlungskosten in einer für den Umzug innerhalb der Gemeinde erforderlichen Höhe zu ersetzen.“
  * § 32 Abs 5 Satz 4: „Dieser Anspruch auf Ersatz der Übersiedlungskosten besteht auch in den Fällen einer Kündigung aus den Gründen des § 30 Abs. 2 Z 8 oder in den Fällen einer Kündigung wegen Eigenbedarfs nach § 30 Abs. 2 Z 12.“
* **§ 33a MRG:**
  * § 33a Satz 1: „Sobald gegen einen Mieter ein auf die Erwirkung eines Exekutionstitels auf Räumung von Wohnräumen abzielendes Verfahren eingeleitet oder mit einem Mieter von Wohnräumen ein Räumungsvergleich abgeschlossen wird, hat das Gericht davon die Gemeinde zu benachrichtigen, sofern sich der Mieter nicht gegen diese Benachrichtigung ausspricht; das Gericht hat dem Mieter Gelegenheit zu einer solchen Ablehnung zu geben.“
  * § 33a Satz 2: „Die Gemeinde kann soziale Institutionen, die Hilfeleistungen bei drohendem Wohnungsverlust oder Obdachlosigkeit erbringen, von der Verfahrenseinleitung oder dem Vergleichsabschluß informieren.“
* **§ 34 MRG:**
  * § 34 Abs 1 Satz 1: „Das Gericht kann in Rechtssachen über die Kündigung oder Räumung gemieteter Wohnräume auf Antrag im Urteil eine längere als die gesetzliche Räumungsfrist festsetzen, wenn der Mieter wichtige Gründe dafür geltend macht und dem Vermieter aus der Verzögerung der Räumung kein unverhältnismäßiger Nachteil erwächst.“
  * § 34 Abs 1 Satz 2: „Die Verlängerung darf nicht mehr als neun Monate betragen.“
  * § 34 Abs 1 Satz 3: „Eine solche Entscheidung kann ohne gleichzeitige Anfechtung der in der Hauptsache ergangenen Entscheidung nur mit Rekurs angefochten werden; gegen die Entscheidung des Gerichtes zweiter Instanz findet kein Rechtsmittel statt.“
  * § 34 Abs 2: „Während der Dauer der verlängerten Räumungsfrist bleiben, unbeschadet gegenteiliger Vereinbarung und einer nach den Bestimmungen dieses Bundesgesetzes zulässigen Erhöhung des Mietzinses, die Rechte und Pflichten aus dem Mietverhältnis so wie bisher aufrecht.“
  * § 34 Abs 3 Satz 1: „Hat der Mieter selbst den Mietgegenstand gekündigt, sind die Abs. 1 und 2 nicht anzuwenden.“
* **§ 34a MRG:**
  * § 34a Abs 1 Satz 1: „Mit der Räumung ist innezuhalten, wenn den zu räumenden Mietgegenstand ein Mieter nutzt, der glaubhaft macht, daß die Räumungsexekution zur Umgehung der Ansprüche des Mieters nach § 2 Abs. 3 auf Anerkennung als Hauptmieter vollzogen werden soll.“
  * § 34a Abs 1 Satz 2: „Dies ist jedenfalls dann nicht anzunehmen, wenn der betreibende Gläubiger nachweist, daß er den Mieter gemäß § 2 Abs. 2 vor Entstehung des der Räumung zugrunde liegenden Exekutionstitels von der Endigung des Hauptmietverhältnisses schriftlich verständigt hat.“
  * § 34a Abs 2 Satz 1: „Die Aufschiebung (Hemmung) der Exekution kann auf Antrag angeordnet werden, wenn ein Antrag auf Anerkennung als Hauptmieter nach § 2 Abs. 3 gestellt und glaubhaft gemacht ist, daß die Räumungsexekution zur Umgehung der Ansprüche des Mieters nach § 2 Abs. 3 auf Anerkennung als Hauptmieter vollzogen werden soll.“
  * § 34a Abs 2 Satz 2: „Im übrigen gelten die Bestimmungen der Exekutionsordnung über die Aufschiebung der Exekution; § 44 Abs. 2 Z 3 EO ist nicht anzuwenden.“
  * § 34a Abs 3: „Die Exekution ist auf Antrag unter gleichzeitiger Aufhebung aller bis dahin vollzogenen Exekutionsakte einzustellen, wenn der in Abs. 1 angeführte Mieter rechtskräftig als Hauptmieter im Sinne des § 2 Abs. 3 anerkannt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 28 (9 Treffer), § 31 (31 Treffer), § 32 (15 Treffer), § 33a (0 Treffer), § 34 (9 Treffer), § 34a (4 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 28, OGH **RS0111515** (`ECLI:AT:OGH0002:1999:RS0111515`, 5Ob340/98f; 1999-01-26): »Wurden die Mieter nur zur turnusmäßigen Stiegenhausreinigung verpflichtet, um Aufwendungen für einen Hausbesorger einzusparen, ist es gerechtfertigt, als Richtschnur für ein angemessenes Entgelt die ortsübliche Entlohnung einer Reinigungskraft zu nehmen.«
* § 28, OGH **RS0111512** (`ECLI:AT:OGH0002:1999:RS0111512`, 5Ob340/98f; 1999-01-26): »Anrechenbar auf den Hauptmietzins kann nur sein, was die Betriebskostenersparnis des Mieters übersteigt.«
* § 31, OGH **RS0070802** (`ECLI:AT:OGH0002:1989:RS0070802`, 7Ob1533/89; 8Ob94/12z; 2013-03-04): »Einer Kündigung bezüglich eines Teiles des aufgekündigten Objektes darf nur stattgegeben werden, wenn der Kläger dies beantragt. (vgl MietSlg 25381).«
* § 32, OGH **RS0069161** (`ECLI:AT:OGH0002:1976:RS0069161`, 7Ob568/76 (7Ob567/76); 8Ob1622/95; 5Ob79/09t; 2009-04-28): »Der Vermieter ist von seiner Verpflichtung, die angebotenen Ersatzwohnungen verfügbar zu halten, nicht schon dann zu befreien, wenn der gekündigte Mieter bestreitet, dass diese einen angemessenen Ersatz für das aufgekündigte Bestandobjekt darstellen.«
* § 32, OGH **RS0108211** (`ECLI:AT:OGH0002:1997:RS0108211`, 6Ob178/97p; 1997-07-17): »Im Fall des Kündigungsgrundes nach § 30 Abs 2 Z 9 MRG ist es erforderlich, daß der Vermieter schon in der Kündigung eine Ersatzwohnung konkret anbietet oder sich schon in der Kündigung ein solches Anbot vorbehält.«
* § 32, OGH **RS0081483** (`ECLI:AT:OGH0002:1995:RS0081483`, 8Ob1622/95; 1995-12-14): »Auch bei Geschäftsräumlichkeiten hat der Vermieter den Ersatzmietgegenstand bis zum Schluß der Verhandlung in erster Instanz bereit zu halten und wird von dieser Verpflichtung nicht schon dann befreit, wenn die Angemessenheit bestritten wird.«
* § 34, OGH **RS0131646** (`ECLI:AT:OGH0002:2017:RS0131646`, 5Ob152/17i; 2017-08-29): »Ein nach Ende eines befristeten Mietvertrags gewährter Räumungsaufschub verlängert die 6‑Monats‑Frist des § 16 Abs 8 Satz 3 MRG nicht.«
* § 34, OGH **RS0127143** (`ECLI:AT:OGH0002:2008:RS0127143`, 2Ob245/07d; 2008-01-24): »Mit dem allgemein gehaltenen Vorbringen des Mieters, ihm drohe für den Fall einer Klagsstattgebung die Obdachlosigkeit, wird kein konkreter wichtiger Grund für eine Verlängerung der Räumungsfrist iSd § 34 Abs 1 MRG geltend gemacht.«
* § 34, OGH **RS0070447** (`ECLI:AT:OGH0002:1995:RS0070447`, 3Ob4/95; 1995-02-22): »Die Verständigung des Scheinuntermieters nach § 34 a Abs 1 Satz 2 MRG hat nur die Folge, daß ein Innehalten mit dem Vollzug, nicht auch die Aufschiebung der Exekution nach § 34 Abs 2 MRG ausgeschlossen ist. Die bloße Verständigung des Scheinuntermieters nach § 34 a Abs 1 Satz 2 MRG steht der Aufschiebung nicht entgegen.«
* § 34a, OGH **RS0016149** (`ECLI:AT:OGH0002:1994:RS0016149`, 3Ob30/94; 3Ob4/95; 1995-02-22): »Im Verfahren über einen Aufschiebungsantrag gemäß § 34 a Abs 2 MRG ist das rechtliche Gehör des Gegners des Aufschiebungswerbers zu wahren.«

Auswahl: Je Paragraph wurden die ersten zehn Rechtssätze abgefragt (mehr Treffer gibt es bei § 28, § 31, § 32, § 34 und
§ 34a; die genaue Trefferzahl wurde nicht festgehalten). Die oben stehenden sind in voller Länge gelesen und eingeordnet;
die übrigen wurden nur im Anfang gelesen und gestrichen, weil sie Verfahrens-, Beweis- oder Einzelfragen betreffen, die das
Modell nicht abbildet. VwGH und VfGH wurden nicht abgefragt.

## Spannungen

**Wortlautfragen (nicht entschieden, das Modell folgt dem Wortlaut):**
* § 32 Abs 2 Satz 4 sagt, der Vermieter könne die Fortsetzung „erst nach Ablauf von drei Monaten nach Zustellung des Anbots“
  beantragen. Das Modell lässt den Antrag frühestens am Tag nach dem Ende der Monatsfrist zu (`vermieterKannFortsetzen`,
  `fortsetzung_vermieter_grenze`); die Frist selbst folgt der Monatsrechnung in `Grundlagen.Datum`.
* § 32 Abs 5 Satz 1 spricht von „erforderlichen“ Übersiedlungskosten und nennt keine Zahl; das Modell nimmt den erforderlichen
  Betrag als Eingabe (`uebersiedlungskosten`).
* § 34a Abs 2 Satz 1 sagt „kann“: ob die Aufschiebung angeordnet wird, liegt im Ermessen; das Modell liefert nur, ob die
  Voraussetzungen vorliegen (`ja`) oder fehlen (`nein`).

## Befunde

* **Dienstleistungen (§ 28):** Der Wert folgt dem Verlangen (`verlangen_ortsueblich`); ohne höheren Betrag keine Zahlungspflicht
  (`dienstleistungsentgelt_grenzfaelle`); ob der Betrag erheblich höher ist, ist eine Wertung.
* **Teilkündigung (§ 31):** Ohne berechtigten Vermieter keine Teilkündigung (`teilkuendigung_ohne_berechtigung_nein`), ein
  einziges `nein` unter den Voraussetzungen genügt (`teilkuendigung_ein_nein`), ein `offen` bleibt `offen`
  (`teilkuendigung_offen`); Miteigentum zur Hälfte genügt (`miteigentum_grenzfaelle`); die Kosten fallen mangels Vereinbarung
  dem Vermieter, bei der Kündigung des Mieters diesem zu (`kosten_default`).
* **Ersatzbeschaffung (§ 32):** Die Anbotsfrist hat beidseitige Grenzfälle, auch am Monatsende (`anbot_grenzfaelle`); der
  Vermieter kann erst nach Fristende fortsetzen (`fortsetzung_vermieter_grenze`); die Entschädigung deckt die Kosten genau
  (`entschaedigung_grenze`); die Übersiedlungskosten sind nie höher als die tatsächlichen
  (`uebersiedlung_nie_ueber_tatsaechlich`).
* **Räumungsfrist (§ 34):** neun Monate sind zulässig, zehn nicht (`raeumungsfrist_grenzen`); hat der Mieter selbst gekündigt, gilt
  § 34 nicht.
* **Scheinuntermieter (§ 34a):** Die Verständigung des Scheinuntermieters schließt das Innehalten aus, nicht die Aufschiebung
  (`innehalten_faelle`, `aufschiebung_faelle`).

**Annahmen:**

* Beträge in Cent; Fristen nach der Monatsrechnung von `Grundlagen.Datum` (Klemmregel am Monatsende).
* Dringender Bedarf, abgesonderte Benutzbarkeit, Erheblichkeit, Angemessenheit und Zumutbarkeit sind Wertungen mit
  Voreinstellung `offen`.
* Der Anwendungsbereich (§§ 31 bis 36 gelten nach § 1 MRG nur teilweise; `MRG.Anwendungsbereich`) ist hier nicht geprüft.

## Nicht modelliert


* @nicht-modelliert p31/abs3/satz1: Wahlrecht des Mieters, den Vertrag auch hinsichtlich des Rests nicht fortzusetzen: eine Erklärung ohne Zahl, Frist oder Betrag
* @nicht-modelliert p31/abs3/satz2: Erklärung „ohne Verzug“ nach Rechtskraft und Ende des Vertrags an dem Tag aus dem Urteil: Maßstab ohne Zahl, der Endzeitpunkt steht im Urteil
* @nicht-modelliert p31/abs3/satz4: Duldung der erforderlichen Arbeiten durch den Mieter: Pflicht ohne Zahl, Frist oder Betrag
* @nicht-modelliert p31/abs3/satz5: Ausspruch der Duldung im Urteil: Verfahrensvorschrift ohne Rechenwert
* @nicht-modelliert p31/abs4/satz1: angemessen verminderter Mietzins für den verbleibenden Teil und Entscheidung auf Antrag bei Streit: Angemessenheit ohne Zahl, Verfahren
* @nicht-modelliert p31/abs4/satz2: angemessen verminderter Mietzins für den verbleibenden Teil und Entscheidung auf Antrag bei Streit: Angemessenheit ohne Zahl, Verfahren
* @nicht-modelliert p31/abs5: sinngemäße Geltung für Einrichtungsgegenstände, Nebenräume und Nebenflächen: bloßer Verweis auf die Absätze 1 bis 4
* @nicht-modelliert p32/abs1/satz2: Zwischenurteil des Gerichts über den Kündigungsgrund vorbehaltlich der Ersatzbeschaffung: Verfahrensvorschrift ohne Rechenwert
* @nicht-modelliert p32/abs2/satz2: Begriff der entsprechenden Wohnung: Zumutbarkeit nach Größe, Ausstattung, Lage, Mietzins und den Verhältnissen des Mieters, eine Wertung ohne Zahl
* @nicht-modelliert p32/abs3/satz1: Anbot einer angemessenen Entschädigung auf Begehren des Mieters im fortgesetzten Verfahren: Verfahrenshandlung ohne Zahl, Frist oder Betrag
* @nicht-modelliert p32/abs3/satz2: Festsetzung der angemessenen Entschädigung durch Beschluss des Gerichts: Verfahrensvorschrift, die Höhe richtet sich nach § 32 Abs 4
* @nicht-modelliert p33a/t1/satz2: Die Gemeinde kann soziale Institutionen informieren: Befugnis ohne Zahl, Frist oder Betrag
* @nicht-modelliert p34/abs1/satz3: Anfechtung nur mit Rekurs, kein Rechtsmittel gegen die Entscheidung zweiter Instanz: Rechtsmittelzug, kein Rechenwert
* @nicht-modelliert p34/abs2: Fortgeltung der Rechte und Pflichten aus dem Mietverhältnis während der verlängerten Räumungsfrist: Verweis auf den Mietvertrag ohne Zahl
* @nicht-modelliert p34a/abs2/satz2: Verweis auf die Bestimmungen der Exekutionsordnung über die Aufschiebung und Ausnahme des § 44 Abs 2 Z 3 EO: bloßer Verweis auf ein anderes Gesetz

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28, 31, 32, 33a, 34, 34a MRG (Dienstleistungen, Teilkündigung, Ersatzbeschaffung, Räumungsfrist, Scheinuntermieter), OGH RS0111512, RS0069161, RS0127143 | `teilkuendigung_ein_nein`, `miteigentum_grenzfaelle`, `anbot_grenzfaelle`, `fortsetzung_vermieter_grenze`, `uebersiedlung_nie_ueber_tatsaechlich`, `raeumungsfrist_grenzen`, `aufschiebung_faelle`

namespace AustrianLawLean.MRG.TeilkuendigungRaeumung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 28: Dienstleistungen als Hauptmietzins -/

/-- § 28 Satz 1: Besteht der Hauptmietzins in Dienstleistungen, kann der Hauptmieter verlangen, dass der Wert nach dem
    ortsüblichen Entgelt veranschlagt wird. Ohne Verlangen gilt der vereinbarte Wert.
    @key p28/t1/satz1 -/
def veranschlagterWert (hauptmieterVerlangt : Bool) (ortsueblich vereinbart : Nat) : Nat :=
  if hauptmieterVerlangt then ortsueblich else vereinbart

/-- § 28 Satz 2: Der Vermieter muss das angemessene Entgelt zahlen, wenn sich ein erheblich höherer Betrag als der
    zulässige Mietzins ergibt. Ist der veranschlagte Wert nicht höher: nein; sonst entscheidet die Erheblichkeit
    (eine Wertung, Voreinstellung `offen`).
    @key p28/t1/satz2 -/
def vermieterSchuldetEntgelt (veranschlagt zulaessigerMietzins : Nat) (erheblich : Wertung) : Wertung :=
  if veranschlagt ≤ zulaessigerMietzins then .nein else erheblich

/-- § 28 Satz 3: Der Vermieter kann statt der Dienstleistungen den zulässigen Mietzins in barem begehren; dasselbe gilt,
    wenn das Dienstverhältnis, nicht aber das Hauptmietverhältnis endet. Besteht der Mietzins nicht in
    Dienstleistungen, sagt der Satz nichts (`offen`).
    @key p28/t1/satz3 -/
def barzahlungVerlangbar (mietzinsInDienstleistungen dienstverhaeltnisBeendetMietverhaeltnisNicht : Bool) : Wertung :=
  if mietzinsInDienstleistungen || dienstverhaeltnisBeendetMietverhaeltnisNicht then .ja else .offen

theorem verlangen_ortsueblich (o v : Nat) :
    veranschlagterWert true o v = o ∧ veranschlagterWert false o v = v := by simp [veranschlagterWert]

theorem dienstleistungsentgelt_grenzfaelle (e : Wertung) :
    vermieterSchuldetEntgelt 100 100 e = .nein ∧ vermieterSchuldetEntgelt 101 100 e = e := by
  simp [vermieterSchuldetEntgelt]

theorem barzahlung_faelle :
    barzahlungVerlangbar true false = .ja ∧ barzahlungVerlangbar false true = .ja ∧
    barzahlungVerlangbar false false = .offen := by decide

/-! ## § 31: Teilkündigung -/

/-- Wer die Kosten der Abtrennung trägt. -/
inductive Kostentraeger
  /-- Der Vermieter. -/
  | vermieter
  /-- Der Mieter. -/
  | mieter
  deriving DecidableEq, Repr

/-- § 31 Abs 1 Satz 1: Miteigentümer sind berechtigt, wenn sie wenigstens zur Hälfte Eigentümer sind
    (Anteil `zaehler/nenner`, mindestens ein halb).
    @key p31/abs1/satz1 -/
def miteigentuemerBerechtigt (zaehler nenner : Nat) : Bool := nenner ≤ 2 * zaehler

/-- § 31 Abs 1 Satz 1: Teilkündigung: Berechtigter, dringender Bedarf für sich oder Verwandte in gerader Linie,
    der restliche Teil ist abgesondert benutzbar (oder ohne unverhältnismäßige Schwierigkeiten benutzbar zu machen)
    und reicht für den Mieter aus. Die drei Wertungen haben die Voreinstellung `offen`.
    @key p31/abs1/satz1 -/
def teilkuendigungZulaessig (berechtigt : Bool) (dringend abgesondertBenutzbar ausreichend : Wertung) : Wertung :=
  if berechtigt then Wertung.und dringend (Wertung.und abgesondertBenutzbar ausreichend) else .nein

/-- § 31 Abs 1 Satz 2, Abs 2 Satz 2: Die Kosten trägt mangels anderweitiger Vereinbarung der Vermieter.
    @key p31/abs1/satz2 p31/abs2/satz2 -/
def kostenAbtrennungVermieter (vereinbart : Option Kostentraeger) : Kostentraeger :=
  vereinbart.getD .vermieter

/-- § 31 Abs 6 Satz 2: Bei Kündigung durch den Mieter trägt mangels Vereinbarung der Mieter die Kosten.
    @key p31/abs6/satz2 -/
def kostenAbtrennungMieter (vereinbart : Option Kostentraeger) : Kostentraeger :=
  vereinbart.getD .mieter

/-- § 31 Abs 2 Satz 1: Im Rechtsstreit kann die Kündigung teilweise als wirksam erkannt werden, wenn der Grund nicht
    für den ganzen Mietgegenstand gegeben ist und eine abgesonderte Benutzung möglich ist.
    @key p31/abs2/satz1 -/
def teilweiseWirksam (grundFuerGanzen : Bool) (abgesondertBenutzbar : Wertung) : Wertung :=
  if grundFuerGanzen then .nein else abgesondertBenutzbar

/-- § 31 Abs 3 Satz 3: Der Mieter muss den zugesprochenen Teil erst übergeben, wenn der ihm verbleibende Teil
    abgesondert benutzbar ist.
    Kennzeichnung: Diese Definition gibt ihre Eingabe unverändert weiter; sie ist ein benannter Parameter für die
    Stelle, keine Rechenregel (die Wertung oder Tatsache liefert der Aufrufer).
    @key p31/abs3/satz3 -/
def uebergabePflicht (verbleibenderTeilAbgesondertBenutzbar : Bool) : Bool := verbleibenderTeilAbgesondertBenutzbar

/-- § 31 Abs 6 Satz 1: Der Mieter kann mitgemietete Nebenräume oder Nebenflächen aufkündigen, wenn sie abgesondert
    benutzbar sind oder ohne unverhältnismäßige Schwierigkeiten dazu gemacht werden können.
    Kennzeichnung: Diese Definition gibt ihre Eingabe unverändert weiter; sie ist ein benannter Parameter für die
    Stelle, keine Rechenregel (die Wertung oder Tatsache liefert der Aufrufer).
    @key p31/abs6/satz1 -/
def mieterKannNebenraeumeKuendigen (abgesondertBenutzbar : Wertung) : Wertung := abgesondertBenutzbar

theorem miteigentum_grenzfaelle :
    miteigentuemerBerechtigt 1 2 = true ∧ miteigentuemerBerechtigt 1 3 = false ∧ miteigentuemerBerechtigt 2 3 = true := by
  decide

theorem teilkuendigung_ohne_berechtigung_nein (a b c : Wertung) : teilkuendigungZulaessig false a b c = .nein := rfl

theorem teilkuendigung_alles_ja : teilkuendigungZulaessig true .ja .ja .ja = .ja := rfl

theorem teilkuendigung_ein_nein : teilkuendigungZulaessig true .ja .nein .ja = .nein := rfl

theorem teilkuendigung_offen : teilkuendigungZulaessig true .ja .offen .ja = .offen := rfl

theorem kosten_default : kostenAbtrennungVermieter none = .vermieter ∧ kostenAbtrennungMieter none = .mieter := by decide

theorem kosten_vereinbarung :
    kostenAbtrennungVermieter (some .mieter) = .mieter ∧ kostenAbtrennungMieter (some .vermieter) = .vermieter := by decide

theorem teilweise_wirksam_faelle (a : Wertung) :
    teilweiseWirksam true a = .nein ∧ teilweiseWirksam false a = a := by simp [teilweiseWirksam]

theorem uebergabe_faelle : uebergabePflicht true = true ∧ uebergabePflicht false = false := by decide

theorem nebenraeume_offen : mieterKannNebenraeumeKuendigen .offen = .offen := rfl

/-! ## § 32: Ersatzbeschaffung und Entschädigung -/

/-- § 32 Abs 1 Satz 1: Der Vorbehalt, Ersatzmietgegenstände erst im Verfahren anzubieten, ist nur bei den Gründen
    des § 30 Abs 2 Z 9, 11, 14 bis 16 möglich. Bei anderen Gründen schweigt die Bestimmung (`offen`).
    @key p32/abs1/satz1 -/
def vorbehaltMoeglich (z : Nat) : Wertung :=
  if z = 9 ∨ z = 11 ∨ (14 ≤ z ∧ z ≤ 16) then .ja else .offen

/-- § 32 Abs 2 Satz 1: Anzubieten sind bei Geschäftsräumlichkeiten ein angemessener Ersatz, bei Wohnungen zwei
    entsprechende Wohnungen zur Auswahl.
    @key p32/abs2/satz1 -/
def anzahlAnbote (wohnung : Bool) : Nat := if wohnung then 2 else 1

/-- § 32 Abs 2 Satz 1: Das Anbot ist binnen drei Monaten nach Eintritt der Rechtskraft des Zwischenurteils zu machen.
    @key p32/abs2/satz1 -/
def anbotRechtzeitig (rechtskraft anbot : Datum) : Bool := Datum.le anbot (Datum.plusMonate rechtskraft 3)

/-- § 32 Abs 2 Satz 3: Die Anbotspflicht gilt auch, wenn der Mieter keine Einwendungen erhebt.
    @key p32/abs2/satz3 -/
def anbotspflicht (zwischenurteilGrundGegeben keineEinwendungen : Bool) : Bool :=
  zwischenurteilGrundGegeben || keineEinwendungen

/-- § 32 Abs 2 Satz 4: Der Vermieter kann die Fortsetzung erst nach Ablauf von drei Monaten nach Zustellung des
    Anbots beantragen (frühestens am Tag nach dem Fristende).
    @key p32/abs2/satz4 -/
def vermieterKannFortsetzen (zustellung antrag : Datum) : Bool := Datum.lt (Datum.plusMonate zustellung 3) antrag

/-- § 32 Abs 2 Satz 5: Der Mieter kann die Fortsetzung beantragen, wenn der Vermieter nicht rechtzeitig anbietet oder
    der Ersatz nach Ansicht des Mieters nicht entspricht.
    @key p32/abs2/satz5 -/
def mieterKannFortsetzen (rechtzeitigAngeboten ersatzEntsprichtNachAnsichtMieter : Bool) : Bool :=
  !rechtzeitigAngeboten || !ersatzEntsprichtNachAnsichtMieter

/-- § 32 Abs 3 Satz 3, Z 1 und 2: Die Aufkündigung ist für wirksam zu erklären, wenn der Mieter das Anbot oder die
    Entschädigung spätestens im Rechtsstreit erster Instanz angenommen hat (Z 1), oder wenn er nichts angenommen
    hat und sich der Ersatz als angemessen oder entsprechend erweist (Z 2, eine Wertung).
    Sonst sagt der Satz nichts (`offen`, auch bei festgestellt unangemessenem Anbot).
    @key p32/abs3/satz3 p32/abs3/z1 p32/abs3/z2 -/
def kuendigungWirksam (angenommen : Bool) (angebotAngemessen : Wertung) : Wertung :=
  if angenommen then .ja
  else match angebotAngemessen with
    | .ja => .ja
    | _ => .offen

/-- § 32 Abs 4: Eine Entschädigung ist angemessen, wenn sie die Kosten der Beschaffung eines angemessenen
    Ersatzmietgegenstandes deckt.
    @key p32/abs4 -/
def entschaedigungAngemessen (entschaedigung beschaffungskosten : Nat) : Bool := beschaffungskosten ≤ entschaedigung

/-- Ziel des Umzugs (§ 32 Abs 5). -/
inductive Umzugsziel
  /-- In der Gemeinde. -/
  | inGemeinde
  /-- In eine angebotene Ersatzwohnung außerhalb des Gemeindegebiets. -/
  | angebotenAusserhalb
  /-- In eine nicht angebotene Wohnung außerhalb des Gemeindegebiets. -/
  | nichtAngebotenAusserhalb
  deriving DecidableEq, Repr

/-- § 32 Abs 5 Satz 1 bis 3: Zu ersetzen sind die erforderlichen Übersiedlungskosten. Beim Umzug in eine nicht
    angebotene Wohnung außerhalb der Gemeinde nur in der für den Umzug innerhalb der Gemeinde erforderlichen Höhe.
    @key p32/abs5/satz1 p32/abs5/satz2 p32/abs5/satz3 -/
def uebersiedlungskosten (z : Umzugsziel) (tatsaechlich innerhalbDerGemeinde : Nat) : Nat :=
  match z with
  | .inGemeinde => tatsaechlich
  | .angebotenAusserhalb => tatsaechlich
  | .nichtAngebotenAusserhalb => if tatsaechlich < innerhalbDerGemeinde then tatsaechlich else innerhalbDerGemeinde

/-- § 32 Abs 5 Satz 4: Der Anspruch besteht auch bei Kündigung aus § 30 Abs 2 Z 8 und Z 12; bei den
    Ersatzgründen (Abs 1) folgt er aus Satz 1. Bei anderen Gründen sagt die Bestimmung nichts (`offen`).
    @key p32/abs5/satz4 -/
def uebersiedlungAnspruch (z : Nat) : Wertung :=
  if z = 8 ∨ z = 12 ∨ vorbehaltMoeglich z = .ja then .ja else .offen

theorem vorbehalt_grenzen :
    vorbehaltMoeglich 9 = .ja ∧ vorbehaltMoeglich 10 = .offen ∧ vorbehaltMoeglich 11 = .ja ∧
    vorbehaltMoeglich 13 = .offen ∧ vorbehaltMoeglich 14 = .ja ∧ vorbehaltMoeglich 16 = .ja ∧
    vorbehaltMoeglich 17 = .offen ∧ vorbehaltMoeglich 8 = .offen := by decide

theorem anzahl_faelle : anzahlAnbote true = 2 ∧ anzahlAnbote false = 1 := by decide

theorem anbot_grenzfaelle :
    anbotRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ = true ∧ anbotRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ = false ∧
    anbotRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true ∧ anbotRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false := by
  decide +kernel

theorem anbotspflicht_faelle :
    anbotspflicht true false = true ∧ anbotspflicht false true = true ∧ anbotspflicht false false = false := by decide

theorem fortsetzung_vermieter_grenze :
    vermieterKannFortsetzen ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = false ∧
    vermieterKannFortsetzen ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = true := by decide +kernel

theorem fortsetzung_mieter_faelle :
    mieterKannFortsetzen true true = false ∧ mieterKannFortsetzen false true = true ∧
    mieterKannFortsetzen true false = true := by decide

theorem wirksam_faelle :
    kuendigungWirksam true .offen = .ja ∧ kuendigungWirksam false .ja = .ja ∧ kuendigungWirksam false .nein = .offen ∧
    kuendigungWirksam false .offen = .offen := by simp [kuendigungWirksam]

theorem entschaedigung_grenze :
    entschaedigungAngemessen 1000 1000 = true ∧ entschaedigungAngemessen 999 1000 = false := by decide

theorem uebersiedlung_faelle :
    uebersiedlungskosten .inGemeinde 500 300 = 500 ∧ uebersiedlungskosten .angebotenAusserhalb 500 300 = 500 ∧
    uebersiedlungskosten .nichtAngebotenAusserhalb 500 300 = 300 ∧ uebersiedlungskosten .nichtAngebotenAusserhalb 200 300 = 200 := by
  decide

theorem uebersiedlung_nie_ueber_tatsaechlich (z : Umzugsziel) (t i : Nat) : uebersiedlungskosten z t i ≤ t := by
  cases z <;> simp [uebersiedlungskosten] <;> split <;> omega

theorem uebersiedlung_anspruch_faelle :
    uebersiedlungAnspruch 8 = .ja ∧ uebersiedlungAnspruch 12 = .ja ∧ uebersiedlungAnspruch 9 = .ja ∧
    uebersiedlungAnspruch 15 = .ja ∧ uebersiedlungAnspruch 1 = .offen := by decide

/-! ## § 33a: Benachrichtigung der Gemeinde -/

/-- § 33a Satz 1: Wird ein Räumungsverfahren für Wohnräume eingeleitet oder ein Räumungsvergleich geschlossen, hat das
    Gericht die Gemeinde zu benachrichtigen, sofern sich der Mieter nicht dagegen ausspricht.
    @key p33a/t1/satz1 -/
def gemeindeZuBenachrichtigen (verfahrenOderVergleichBeiWohnraum mieterSprichtSichDagegenAus : Bool) : Bool :=
  verfahrenOderVergleichBeiWohnraum && !mieterSprichtSichDagegenAus

theorem benachrichtigung_faelle :
    gemeindeZuBenachrichtigen true false = true ∧ gemeindeZuBenachrichtigen true true = false ∧
    gemeindeZuBenachrichtigen false false = false := by decide

/-! ## § 34: Räumungsfrist -/

/-- § 34 Abs 1 Satz 1 und 2, Abs 3: Eine längere Räumungsfrist kann festgesetzt werden, wenn der Mieter wichtige
    Gründe geltend macht und dem Vermieter kein unverhältnismäßiger Nachteil erwächst; die Verlängerung beträgt
    höchstens neun Monate. Hat der Mieter selbst gekündigt, gilt § 34 nicht.
    @key p34/abs1/satz1 p34/abs1/satz2 p34/abs3 -/
def raeumungsfristVerlaengerbar (monate : Nat) (mieterHatGekuendigt : Bool)
    (wichtigerGrund unverhaeltnismaessigerNachteil : Wertung) : Wertung :=
  if mieterHatGekuendigt ∨ 9 < monate then .nein
  else Wertung.und wichtigerGrund (Wertung.nicht unverhaeltnismaessigerNachteil)

theorem raeumungsfrist_grenzen :
    raeumungsfristVerlaengerbar 9 false .ja .nein = .ja ∧ raeumungsfristVerlaengerbar 10 false .ja .nein = .nein ∧
    raeumungsfristVerlaengerbar 9 true .ja .nein = .nein ∧ raeumungsfristVerlaengerbar 9 false .nein .nein = .nein ∧
    raeumungsfristVerlaengerbar 9 false .ja .ja = .nein ∧ raeumungsfristVerlaengerbar 9 false .ja .offen = .offen := by
  decide

/-! ## § 34a: Scheinuntermieter -/

/-- § 34a Abs 1: Mit der Räumung ist innezuhalten, wenn der Mieter glaubhaft macht, dass die Räumungsexekution zur
    Umgehung des Anspruchs auf Anerkennung als Hauptmieter (§ 2 Abs 3) vollzogen werden soll. Das ist jedenfalls
    nicht anzunehmen, wenn der betreibende Gläubiger nachweist, dass er den Mieter vor Entstehen des Titels schriftlich
    von der Endigung des Hauptmietverhältnisses verständigt hat.
    @key p34a/abs1/satz1 p34a/abs1/satz2 -/
def innehalten (glaubhaftGemacht : Wertung) (verstaendigtNachgewiesen : Bool) : Wertung :=
  if verstaendigtNachgewiesen then .nein else glaubhaftGemacht

/-- § 34a Abs 2 Satz 1: Die Aufschiebung kann auf Antrag angeordnet werden, wenn ein Antrag auf Anerkennung als
    Hauptmieter gestellt und die Umgehungsabsicht glaubhaft gemacht ist. Die Verständigung nach Abs 1 Satz 2 schließt
    die Aufschiebung nicht aus (RS0070447): sie ist hier kein Parameter.
    @key p34a/abs2/satz1 -/
def aufschiebungMoeglich (anerkennungsAntragGestellt : Bool) (glaubhaftGemacht : Wertung) : Wertung :=
  if anerkennungsAntragGestellt then glaubhaftGemacht else .nein

/-- § 34a Abs 3: Die Exekution ist auf Antrag einzustellen, wenn der Mieter rechtskräftig als Hauptmieter anerkannt ist.
    Ohne Antrag oder Anerkennung sagt Abs 3 nichts (`none`); andere Einstellungsgründe der EO bleiben unberührt.
    @key p34a/abs3 -/
def einzustellen (antrag rechtskraeftigAnerkannt : Bool) : Option Bool :=
  if antrag && rechtskraeftigAnerkannt then some true else none

theorem innehalten_faelle :
    innehalten .ja false = .ja ∧ innehalten .ja true = .nein ∧ innehalten .offen false = .offen := by decide

theorem aufschiebung_faelle :
    aufschiebungMoeglich true .ja = .ja ∧ aufschiebungMoeglich false .ja = .nein ∧
    aufschiebungMoeglich true .offen = .offen := by decide

theorem exekution_einstellung_faelle :
    einzustellen true true = some true ∧ einzustellen true false = none ∧ einzustellen false true = none := by decide
