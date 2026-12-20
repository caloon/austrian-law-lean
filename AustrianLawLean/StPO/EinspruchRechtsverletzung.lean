import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Hinterbliebene
import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.StPO.KriminalpolizeiErmittlungsverfahren

/-!
# Einspruch wegen Rechtsverletzung und seine Entscheidung (§§ 106, 107 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 106 (`NOR40172789`), § 107 (`NOR40153718`).
Die Fristen rechnet `StPO.Fristberechnung84` (§ 84); die Beschwerde und ihre aufschiebende Wirkung regelt `StPO.Beschluesse` (§§ 87, 88), den Anlass des Tätigwerdens des Gerichts `StPO.KriminalpolizeiErmittlungsverfahren` (§ 98 Abs 2) und die Hinterbliebenen als Angehörige `StPO.Hinterbliebene` (§ 65 Z 1 lit b).

Das Modul rechnet, **wer Einspruch erheben kann, binnen welcher Frist und mit welchem Inhalt, was die Staatsanwaltschaft zu tun hat und wann sie den Einspruch dem Gericht vorlegt** (§ 106), **wann das Gericht den Einspruch zurückweist oder in der Sache entscheidet, wer Beschwerde erheben kann und was nach Stattgabe zu geschehen hat** (§ 107).

* **§ 106 StPO:**
  * § 106 Abs 1 Satz 1: „Einspruch an das Gericht steht jeder Person zu, die behauptet, im Ermittlungsverfahren durch Staatsanwaltschaft in einem subjektiven Recht verletzt zu sein, weil“
  * § 106 Abs 1 Z 1: „ihr die Ausübung eines Rechtes nach diesem Gesetz verweigert oder“
  * § 106 Abs 1 Z 2: „eine Ermittlungs- oder Zwangsmaßnahme unter Verletzung von Bestimmungen dieses Gesetzes angeordnet oder durchgeführt wurde.“
  * § 106 Abs 1 Schlussteil Satz 1: „Im Fall des Todes der zum Einspruch berechtigten Person kommt dieses Recht den in § 65 Z 1 lit. b erwähnten Angehörigen zu.“
  * § 106 Abs 1 Schlussteil Satz 2: „Eine Verletzung eines subjektiven Rechts liegt nicht vor, soweit das Gesetz von einer bindenden Regelung des Verhaltens von Staatsanwaltschaft oder Kriminalpolizei absieht und von diesem Ermessen im Sinne des Gesetzes Gebrauch gemacht wurde.“
  * § 106 Abs 2 Satz 1: „Soweit gegen die Bewilligung einer Ermittlungsmaßnahme Beschwerde erhoben wird, ist ein Einspruch gegen deren Anordnung oder Durchführung mit der Beschwerde zu verbinden.“
  * § 106 Abs 2 Satz 2: „In einem solchen Fall entscheidet das Beschwerdegericht auch über den Einspruch.“
  * § 106 Abs 3 Satz 1: „Der Einspruch ist binnen sechs Wochen ab Kenntnis der behaupteten Verletzung in einem subjektiven Recht bei der Staatsanwaltschaft einzubringen.“
  * § 106 Abs 3 Satz 2: „In ihm ist anzuführen, auf welche Anordnung oder welchen Vorgang er sich bezieht, worin die Rechtsverletzung besteht und auf welche Weise ihm stattzugeben sei.“
  * § 106 Abs 3 Satz 3: „Sofern er sich gegen eine Maßnahme der Kriminalpolizei richtet, hat die Staatsanwaltschaft der Kriminalpolizei Gelegenheit zur Stellungnahme zu geben.“
  * § 106 Abs 4: „Die Staatsanwaltschaft hat zu prüfen, ob die behauptete Rechtsverletzung vorliegt, und dem Einspruch, soweit er berechtigt ist, zu entsprechen sowie den Einspruchswerber davon zu verständigen, dass und auf welche Weise dies geschehen sei und dass er dennoch das Recht habe, eine Entscheidung des Gerichts zu verlangen, wenn er behauptet, dass seinem Einspruch tatsächlich nicht entsprochen wurde.“
  * § 106 Abs 5 Satz 1: „Wenn die Staatsanwaltschaft dem Einspruch nicht,binnen vier Wochen entspricht oder der Einspruchswerber eine Entscheidung des Gerichts verlangt, hat die Staatsanwaltschaft den Einspruch unverzüglich an das Gericht weiter zu leiten.“
  * § 106 Abs 5 Satz 2: „Stellungnahmen der Staatsanwaltschaft und der Kriminalpolizei hat das Gericht dem Einspruchswerber zur Äußerung binnen einer festzusetzenden, sieben Tage nicht übersteigenden Frist zuzustellen.“
* **§ 107 StPO:**
  * § 107 Abs 1 Satz 1: „Unzulässige, verspätete und solche Einsprüche, denen die Staatsanwaltschaft entsprochen hat, sind zurückzuweisen.“
  * § 107 Abs 1 Satz 2: „Im Übrigen hat das Gericht in der Sache zu entscheiden.“
  * § 107 Abs 1 Satz 3: „Im Falle, dass Anklage eingebracht wurde, hat über den Einspruch jenes Gericht zu entscheiden, das im Ermittlungsverfahren zuständig gewesen wäre.“
  * § 107 Abs 2 Satz 1: „Sofern sich die Umstände der behaupteten Rechtsverletzung nur durch unmittelbare Beweisaufnahme klären lassen, kann das Gericht von Amts wegen eine mündliche Verhandlung anberaumen und in dieser über den Einspruch entscheiden.“
  * § 107 Abs 2 Satz 2: „Diese Verhandlung ist nicht öffentlich, doch hat das Gericht jedenfalls dem Einspruchswerber, der Staatsanwaltschaft und, sofern sich der Einspruch gegen sie richtet, der Kriminalpolizei Gelegenheit zur Teilnahme und Stellungnahme zu geben.“
  * § 107 Abs 3 Satz 1: „Der Staatsanwaltschaft und dem Einspruchswerber steht Beschwerde zu; diese hat aufschiebende Wirkung.“
  * § 107 Abs 3 Satz 2: „Das Oberlandesgericht kann die Behandlung einer Beschwerde ablehnen, es sei denn, dass die Entscheidung von der Lösung einer Rechtsfrage abhängt, der grundsätzliche Bedeutung zukommt, insbesondere weil das Gericht von der Rechtsprechung des Oberlandesgerichts oder des Obersten Gerichtshofs abweicht, eine solche Rechtsprechung fehlt oder die zu lösende Rechtsfrage in der bisherigen Rechtsprechung nicht einheitlich beantwortet wird.“
  * § 107 Abs 4: „Im Falle, dass das Gericht dem Einspruch stattgibt, haben Staatsanwaltschaft und Kriminalpolizei den entsprechenden Rechtszustand mit den ihnen zu Gebote stehenden Mitteln herzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 106: 27 Treffer, § 107: 11; je 10 gespeichert). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: RS0133225 (die Garantien der MRK fließen über § 5 Abs 1 in § 106 Abs 1 ein; sie sind subjektive Rechte, die Lage fragt dazu nichts), RS0133233 und RS0130196 (Rechtsschutz im Verfahren über den Fortführungsantrag nach § 195, nicht in §§ 106, 107) und RS0127713 (bezieht sich auf eine frühere Fassung von § 107 Abs 1 Satz 1 nach der alten Gliederung).

* **OGH RS0129012** (`ECLI:AT:OGH0002:2013:RS0129012`, Norm StPO § 106 Abs 1 Satz 1): »Einspruch wegen Rechtsverletzung und damit Erneuerung des Strafverfahrens ohne Befassung des EGMR steht nur gegen rechtsfehlerhafte Befugnisausübung in Vollziehung der StPO offen. Äußerungen ohne Ausübung von Befehls- und Zwangsgewalt zählen nicht dazu. Hat der Staatsanwalt nicht hoheitlich in das Recht nach § 54 erster Satz StPO eingegriffen, erübrigt sich die Frage nach einer Rechtfertigung iSd Art 10 Abs 2 MRK.« Das Modell rechnet den Einspruch nur bei hoheitlicher Befugnisausübung (`einspruchsrecht`).
* **OGH RS0133888** (`ECLI:AT:OGH0002:2022:RS0133888`, Norm StPO § 106 Abs 1 Satz 1): »Die Information der Medien (vgl § 1 Abs 1 Z 1 MedienG) dient weder der „Aufklärung einer Straftat“ noch der „Verfolgung verdächtiger Personen“ noch stellt sie eine damit zusammenhängende „Entscheidung“ (iSd § 1 Abs 1 StPO) her; demnach ist sie nicht Gegenstand des Ermittlungsverfahrens und dessen Leitung. Gemäß § 11 Abs 1 Z 24 Geo sind Medienangelegenheiten und sonstige Öffentlichkeitsarbeit Justizverwaltungssachen, Medienstellen demnach – von §§ 106 f StPO nicht umfasste – Einrichtungen der Justizverwaltung.« Die Medieninformation ist keine Befugnisausübung der Ermittlungsleitung (`einspruchsrecht` ohne hoheitliche Befugnisausübung: `ausgeschlossen`).
* **OGH RS0132414** (`ECLI:AT:OGH0002:2018:RS0132414`, Norm StPO § 106 Abs 1 Satz 1): »Auch gegen eine erst nach Einstellung des Ermittlungsverfahrens getroffene Entscheidung der Staatsanwaltschaft kann in Fällen behaupteter Verletzung in einem von der Strafprozessordnung eingeräumten subjektiven Recht Einspruch wegen Rechtsverletzung erhoben werden.« Das Modell verlangt für das Einspruchsrecht keinen laufenden Ermittlungsstand; die Lage kennt keinen (`einspruchsrecht`).
* **OGH RS0128498** (`ECLI:AT:OGH0002:2012:RS0128498`, Norm StPO § 106 Abs 1 Satz 1): »Kriminalpolizeiliche Zwangsakte, die ohne gerichtliche oder staatsanwaltliche Anordnung vorgenommen wurden, unterliegen, ausschließlich der Kognitionsbefugnis der Unabhängigen Verwaltungssenate gemäß § 88 SPG. Im Fall kriminalpolizeilichen Handelns aufgrund einer staatsanwaltschaftlichen Anordnung hingegen liegt ein Akt der Gerichtsbarkeit gemäß Art 90a B-VG vor, weshalb in diesem Bereich ein Einspruch gemäß § 106 StPO zulässig und von den Strafgerichten meritorisch zu erledigen ist. Lediglich im Fall einer offenkundigen Überschreitung der staatsanwaltschaftlichen Anordnung durch die Polizei im Sinn eines Exzesses liegt ein der Verwaltung zuzurechnendes Organhandeln vor.« Das Modell rechnet es in `einspruchGegenPolizeihandeln` (siehe Spannungen).
* **OGH RS0125168** (`ECLI:AT:OGH0002:2009:RS0125168`, Norm StPO § 106 Abs 1 Z 2 und § 107 Abs 1): »1. Gerichtliche Feststellung und Bereinigung - wie hier behauptet - durch die Kriminalpolizei (§ 18 StPO) ohne staatsanwaltliche Anordnung begangener Verletzungen des Art 5 MRK wird seit 1. Jänner 2008 bis zur Beendigung des Ermittlungsverfahrens über Einspruch wegen Rechtsverletzung nach § 106 Abs 1 Z 2 StPO ermöglicht. 2. Die Staatsanwaltschaft kann einem (bloß) darauf gerichteten Begehren nicht iS des § 107 Abs 1 vierter Satz StPO entsprechen, sodass das Gericht über einen solchen (zulässigen) Einspruch stets in der Sache zu entscheiden hat. 3. Nach Ausschöpfung des durch § 107 Abs 3 erster Satz StPO eröffneten Instanzenzugs kann beim Obersten Gerichtshof geltend gemacht werden, dass die Anerkennung und der allenfalls mögliche Ausgleich einer durch die Kriminalpolizei geschehenen Grundrechtsverletzung unterblieben ist; im Fall des Art 5 MRK mit Grundrechtsbeschwerde (§ 1 Abs 1 GRBG), sonst mit Erneuerungsantrag (auch) ohne vorherige Anrufung des EGMR (13Os 16/09s).« Das Modell rechnet die Art-5-MRK-Verletzung ohne Anordnung als Einspruchsfall (`einspruchGegenPolizeihandeln`) und die Zurückweisung nur auf Feststellung gerichteter Einsprüche nach Entsprechen als ausgeschlossen (`einspruchZurueckzuweisen`, siehe Spannungen).
* **OGH RS0133857** (`ECLI:AT:OGH0002:2021:RS0133857`, Norm StPO § 106 Abs 2 Satz 1): »Ein Einspruch gegen die (ohne gerichtliche Bewilligung von der Staatsanwaltschaft angeordnete; § 110 Abs 2 StPO) Ermittlungsmaßnahme der Sicherstellung im Rahmen einer Durchsuchung von Orten kann nicht mit einer Beschwerde gegen die gerichtliche Bewilligung der Durchsuchung verbunden werden, weil es sich dabei um eine andere Ermittlungsmaßnahme handelt.« Das Modell verbindet nur bei derselben Maßnahme (`einspruchMitBeschwerdeZuVerbinden`).
* **OGH RS0135522** (`ECLI:AT:OGH0002:2025:RS0135522`, Norm StPO § 106 Abs 2 Satz 2): »Gemäß § 106 Abs 2 zweiter Satz StPO hat das Beschwerdegericht, soweit gegen die Bewilligung einer Ermittlungsmaßnahme Beschwerde erhoben wird, auch über einen - nach § 106 Abs 2 erster Satz StPO mit diesem Rechtsmittel zu verbindenden - Einspruch zu entscheiden. Lege non distinguente hat das Rechtsmittelgericht somit auch dann über den Einspruch zu entscheiden, wenn es die Beschwerde für unzulässig hält.« Das Modell kennt die Zulässigkeit der Beschwerde nicht als Bedingung (`beschwerdegerichtEntscheidetUeberEinspruch`).
* **OGH RS0130013** (`ECLI:AT:OGH0002:2015:RS0130013`, Norm StPO § 107 Abs 3 Satz 1): »§ 107 Abs 3 erster Satz StPO enthält keinen Ausschluss des Beschwerderechts des Beschuldigten iSd § 87 Abs 1 letzter Halbsatz StPO.« Das Modell lässt das Beschwerderecht des Beschuldigten nach § 87 unberührt (`beschwerdeNachEinspruch`: `nichtGeregelt`).
* **OGH RS0129023** (`ECLI:AT:OGH0002:2013:RS0129023`, Norm StPO § 107 Abs 3 Satz 2): »Die grundsätzliche Bedeutung von Grundrechtsfragen, hinsichtlich derer ein Interesse der Allgemeinheit an einer einheitlichen, auf zusätzliche Argumente gestützten Rechtsprechung besteht, kann nicht ernsthaft in Frage gestellt werden. Der Gesetzgeber wollte den - insoweit als letzte Instanz im Rechtsmittelverfahren (vgl aber §§ 23, 363a StPO) entscheidenden - Oberlandesgerichten nicht die Möglichkeit eröffnen, die Behandlung von Beschwerden wegen behaupteter wiederholter und weitreichender Verletzungen verfassungsrechtlich gewährleisteter Rechte abzulehnen. Lehnt demnach das Oberlandesgericht die Behandlung einer Beschwerde gegen das Unterbleiben von Anerkennung und möglichem Ausgleich einer Grundrechtsbeeinträchtigung (hier: des Rechtes auf ein faires Verfahren nach Art 6 [Abs 1 iVm Abs 3 lit a und b] MRK durch Verweigerung der Einsicht in konkret benannte Aktenteile) ab, verletzt es das Gesetz, indem es seinen in diesem Fall auf Null reduzierten Ermessensspielraum überschreitet.« Das Modell rechnet die Grundrechtsfrage als grundsätzliche Bedeutung (`grundsaetzlicheBedeutung`, `ablehnungDerBehandlungMoeglich`).
* **OGH RS0132510** (`ECLI:AT:OGH0002:2019:RS0132510`, Norm StPO § 107 Abs 4): »Die potentiellen Folgen eines Einspruchs wegen Rechtsverletzung (§ 106 Abs 1 StPO) und eines Einstellungsantrags (§ 108 Abs 1 StPO) sind im Gesetz abschließend geltend geregelt. Gibt das Gericht dem Einspruch wegen Rechtsverletzung statt, kann es der Staatsanwaltschaft gemäß § 107 Abs 1 iVm Abs 4 StPO – bindende – Anordnungen erteilen, wie der Rechtszustand vor der bekämpften Handlung oder Unterlassung wiederherzustellen ist (restitutio in integrum). Als – einzig mögliche, in den Auswirkungen jedoch weitergehende – Konsequenz sieht § 108 Abs 1 StPO hingegen vor, dass das Gericht selbst das Verfahren unter den dort normierten Voraussetzungen mittels Beschluss einzustellen hat.« Das Modell schließt die Verfahrenseinstellung als Folge des Einspruchs aus (`folgeDerStattgabe`).
* **OGH RS0124006** (`ECLI:AT:OGH0002:2008:RS0124006`, Norm StPO § 107 Abs 4): »Hat die Staatsanwaltschaft über Einspruch wegen Rechtsverletzung ergangene stattgebende Entscheidungen des Gerichts (§ 106 Abs 1 Z 2 StPO) dadurch zu befolgen, dass sie ‚den entsprechenden Rechtszustand mit den‘ ihr ‚zu Gebote stehenden Mitteln herzustellen‘ hat (§ 107 Abs 4 StPO), und sind Staatsanwälte nach Art 90a B-VG Organe der Gerichtsbarkeit, so kann nicht zweifelhaft sein, dass diese Pflicht per analogiam auch bezüglich der in Haftsachen ergehenden gerichtlichen Entscheidungen besteht, weil sonst das Beschleunigungsgebot in Haftsachen, das wegen seiner grundrechtlichen Bedeutung gleich zweimal als subjektives Recht des Beschuldigten (§ 48 Abs 2 StPO) ausdrücklich im neuen Gesetz hervorgestrichen wird, weitgehend der gerichtlichen Kontrolle entzogen würde und gegenüber dem alten Recht eine vom Gesetzgeber keinesfalls beabsichtigte, nicht hinnehmbare Lücke im (Grund-)Rechtsschutz entstünde. Dem Gericht ist mithin die Anordnung konkreter verfahrensbeschleunigender Maßnahmen keineswegs untersagt (vgl auch § 108 Abs 1 Z 2 StPO). Diese können unter Umständen auch zur Hintanhaltung einer Grundrechtsverletzung geboten sein.« Das Modell rechnet die Pflicht in Haftsachen in Analogie (`herstellungPflicht`).
* **OGH RS0125171** (`ECLI:AT:OGH0002:2009:RS0125171`, Norm StPO § 107 Abs 4): »Die Rechtswirkung im Durchsuchungszeitpunkt gültiger, erst nachfolgend vom Rechtsmittelgericht verweigerter Bewilligung bestimmt sich bei zugleich erledigtem Einspruch wegen Rechtsverletzung nach § 107 Abs 4 StPO, ansonsten in Analogie zu dieser Vorschrift. Herstellung des rechtmäßigen Zustands aufgrund einer über Einspruch wegen Rechtsverletzung oder Beschwerde des Beschuldigten (oder einer gesetzlich gleichgestellten Person) für unzulässig erklärten Ermittlungsmaßnahme bedeutet dort, wo es an einer gesetzlichen Vernichtungsanordnung fehlt, bloß, dass solcherart erlangte Beweismittel ohne Einverständnis des Beschuldigten zu dessen Nachteil (vgl dazu WK-StPO § 281 Rz 213 f, 217) weder für die Entscheidung über die Beendigung des Ermittlungsverfahrens (§§ 91 Abs 1, 210 Abs 1 StPO) noch zur Begründung eines Festnahme oder Untersuchungshaft dieses Beschuldigten zugrunde liegenden Tatverdachts verwendet werden dürfen.« Das Modell rechnet die Beweisverwendung nach Herstellung (`beweisverwendungNachHerstellung`).
* **OGH RS0124162** (`ECLI:AT:OGH0002:2008:RS0124162`, Norm StPO § 107 Abs 4): »Auch die Annahme eines aus § 5 Abs 1 StPO abzuleitenden Analogieverbots für Grundrechtseingriffe stünde der Vorführung ohne ausdrückliche gesetzliche Regelung gewonnener Beweise so lange nicht entgegen, als nicht just in der Vorführung ein Grundrechtseingriff lag. Vielmehr zeigt ein Umkehrschluss aus §§ 89 Abs 4, 159 Abs 3 letzter Satz StPO, dass die StPO - ganz im Sinn der Intention des historischen Gesetzgebers (vgl 25 BlgNR 22. GP 31) - eine Verwendungsverbotskonsequenz nur in Ausnahmefällen verlangt. Aus § 107 Abs 4 StPO folgt keine Vernichtungskonsequenz für unzulässig erhobene Beweise.« Das Modell zieht keine Vernichtungsfolge aus Abs 4: ohne gesetzliche Vernichtungsanordnung gilt nur das Verwendungsverbot (`beweisverwendungNachHerstellung`).

## Spannungen

### Einspruch gegen kriminalpolizeiliches Handeln ohne staatsanwaltschaftliche Anordnung: ausschließlich Verwaltungsrechtsschutz oder bei Art 5 MRK doch Einspruch
**Art:** Höchstgericht

**Wortlaut:** § 106 Abs 1 Satz 1 „Einspruch an das Gericht steht jeder Person zu“ (NOR40172789), und zwar bei behaupteter Verletzung „durch Staatsanwaltschaft“; vom Handeln der Kriminalpolizei ohne Anordnung sagt der Wortlaut nichts.

**Rechtsprechung:** OGH RS0128498 (`ECLI:AT:OGH0002:2012:RS0128498`), 2012: »Kriminalpolizeiliche Zwangsakte, die ohne gerichtliche oder staatsanwaltliche Anordnung vorgenommen wurden, unterliegen, ausschließlich der Kognitionsbefugnis der Unabhängigen Verwaltungssenate gemäß § 88 SPG. Im Fall kriminalpolizeilichen Handelns aufgrund einer staatsanwaltschaftlichen Anordnung hingegen liegt ein Akt der Gerichtsbarkeit gemäß Art 90a B-VG vor, weshalb in diesem Bereich ein Einspruch gemäß § 106 StPO zulässig und von den Strafgerichten meritorisch zu erledigen ist. Lediglich im Fall einer offenkundigen Überschreitung der staatsanwaltschaftlichen Anordnung durch die Polizei im Sinn eines Exzesses liegt ein der Verwaltung zuzurechnendes Organhandeln vor.« Dagegen OGH RS0125168 (`ECLI:AT:OGH0002:2009:RS0125168`), 2009: »1. Gerichtliche Feststellung und Bereinigung - wie hier behauptet - durch die Kriminalpolizei (§ 18 StPO) ohne staatsanwaltliche Anordnung begangener Verletzungen des Art 5 MRK wird seit 1. Jänner 2008 bis zur Beendigung des Ermittlungsverfahrens über Einspruch wegen Rechtsverletzung nach § 106 Abs 1 Z 2 StPO ermöglicht. 2. Die Staatsanwaltschaft kann einem (bloß) darauf gerichteten Begehren nicht iS des § 107 Abs 1 vierter Satz StPO entsprechen, sodass das Gericht über einen solchen (zulässigen) Einspruch stets in der Sache zu entscheiden hat. 3. Nach Ausschöpfung des durch § 107 Abs 3 erster Satz StPO eröffneten Instanzenzugs kann beim Obersten Gerichtshof geltend gemacht werden, dass die Anerkennung und der allenfalls mögliche Ausgleich einer durch die Kriminalpolizei geschehenen Grundrechtsverletzung unterblieben ist; im Fall des Art 5 MRK mit Grundrechtsbeschwerde (§ 1 Abs 1 GRBG), sonst mit Erneuerungsantrag (auch) ohne vorherige Anrufung des EGMR (13Os 16/09s).« Der Rechtssatz RS0125168 ist der frühere und betrifft nur Art 5 MRK; RS0128498 nennt keine Ausnahme.

**Modell:** Das Modell entscheidet die Spannung nicht. Kriminalpolizeiliches Handeln ohne Anordnung ist ohne Verletzung des Art 5 MRK `ausgeschlossen` (RS0128498; RS0125168 nennt nur Art 5 MRK). Bei einer behaupteten Verletzung des Art 5 MRK hängt das Ergebnis an der Lesart, ob RS0125168 neben dem späteren und allgemeineren RS0128498 fortgilt: Sie ist eine Eingabe (`einspruchGegenPolizeihandeln`, Parameter artikel5MrkAusnahmeGilt, Wertung, im Beispiel `offen`): `ja` ergibt den Einspruch (`besteht`, RS0125168), `nein` den Ausschluss (RS0128498), `offen` bleibt `offen`. Der Exzess ist `ausgeschlossen`. `einspruchsrecht_beispiele` zeigt die drei Fälle.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Behauptet‘ (§ 106 Abs 1 Satz 1):** Das Einspruchsrecht knüpft an die Behauptung der Verletzung, nicht an ihr Vorliegen; das Modell nimmt die Behauptung als Tatsache und lässt die Prüfung der Verletzung dem Gericht (`einspruchsrecht`).
* **‚Soweit‘ (§ 106 Abs 1 Schlussteil Satz 2):** Das Ermessen gilt nur für den Teil des Verhaltens, für den das Gesetz keine bindende Regelung trifft; das Modell rechnet die Frage als Ganzes, ob das Gesetz Ermessen einräumt und im Sinn des Gesetzes gebraucht wurde (`verletzungDurchErmessen`).
* **Beginn der Vierwochenfrist (§ 106 Abs 5 Satz 1):** Das Gesetz nennt keinen Beginn; das Modell rechnet ab dem Einlangen bei der Staatsanwaltschaft (`weiterleitungAnGericht`).
* **‚Im Übrigen‘ (§ 107 Abs 1 Satz 2):** Das Modell rechnet nach der Zurückweisung nach Satz 1: nur wenn der Einspruch nicht zurückzuweisen ist, hat das Gericht in der Sache zu entscheiden (`inDerSacheZuEntscheiden`).
* **‚Sofern‘ (§ 107 Abs 2 Satz 1):** Die mündliche Verhandlung ist nur zulässig, wenn die Umstände sich nur durch unmittelbare Beweisaufnahme klären lassen (`muendlicheVerhandlungAnberaumen`).
* **‚Jedenfalls‘ (§ 107 Abs 2 Satz 2):** Die Gelegenheit zur Teilnahme für den Einspruchswerber und die Staatsanwaltschaft besteht stets; die Kriminalpolizei erhält sie nur, wenn der Einspruch gegen sie gerichtet ist (`teilnahmeUndStellungnahme`).
* **‚Es sei denn‘ (§ 107 Abs 3 Satz 2):** Die Ablehnung der Behandlung steht nur offen, wenn die Entscheidung nicht von einer Rechtsfrage von grundsätzlicher Bedeutung abhängt (`ablehnungDerBehandlungMoeglich`).

## Befunde

* **Einspruchsrecht und Verfahren (`einspruchsrecht_beispiele`, `einspruch_abs2_bis_5_beispiele`):** Die Behauptung genügt für das Recht, nicht aber ohne hoheitliche Befugnisausübung; sechs Wochen ab Kenntnis, Einbringung bei der Staatsanwaltschaft; die Staatsanwaltschaft entspricht dem berechtigten Einspruch oder leitet nach vier Wochen oder auf Verlangen an das Gericht weiter.
* **Entscheidung (`rechtsverletzungseinspruch_zurueckweisung_beispiele`, `einspruch_entscheidung_beispiele`, `bruecken_einspruch`):** Unzulässige, verspätete und erledigte Einsprüche werden zurückgewiesen, sonst entscheidet das Gericht in der Sache; Beschwerde der Staatsanwaltschaft und des Einspruchswerbers mit aufschiebender Wirkung; nach Stattgabe ist der Rechtszustand herzustellen, die Einstellung ist ausgeschlossen.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-04.md`).

## Nicht modelliert

Keine. Alle Stellen sind gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 106, 107 StPO, OGH RS0129012, RS0133888, RS0132414, RS0128498, RS0125168, RS0133857, RS0135522, RS0130013, RS0129023, RS0132510, RS0124006, RS0125171, RS0124162 | `einspruchsrecht_beispiele`, `einspruch_abs2_bis_5_beispiele`, `rechtsverletzungseinspruch_zurueckweisung_beispiele`, `einspruch_entscheidung_beispiele`, `bruecken_einspruch`
namespace AustrianLawLean.StPO.EinspruchRechtsverletzung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende wochenfristEnde eingabeRechtzeitig Uebermittlung Einbringung)
open AustrianLawLean.StPO.Hinterbliebene (Beziehung betroffener)
open AustrianLawLean.StPO.Beschluesse (aufschiebendeWirkung)
open AustrianLawLean.StPO.KriminalpolizeiErmittlungsverfahren (gerichtTaetig Gerichtsanlass)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 106: Einspruch wegen Rechtsverletzung -/

/-- Die Lage, in der jemand Einspruch wegen Rechtsverletzung (§ 106 Abs 1 Satz 1) erhebt. Die Behauptungen sind Tatsachen (der Einspruch genügt mit der Behauptung); ob die Staatsanwaltschaft hoheitlich eine Befugnis ausgeübt hat, ist eine Tatsache. -/
structure Einspruchslage where
  /-- Die Person behauptet, ihr sei die Ausübung eines Rechts nach der StPO verweigert worden (Z 1). -/
  behauptetVerweigerungEinesRechts : Bool
  /-- Die Person behauptet, eine Ermittlungs- oder Zwangsmaßnahme sei unter Verletzung der StPO angeordnet oder durchgeführt worden (Z 2). -/
  behauptetRechtswidrigeMassnahme : Bool
  /-- Die Staatsanwaltschaft hat hoheitlich in Ausübung von Befehls- und Zwangsgewalt gehandelt (nicht bloß geäußert, Medieninformation: keine Befugnisausübung). -/
  hoheitlicheBefugnisausuebung : Bool
  deriving DecidableEq, Repr

/-- § 106 Abs 1 Satz 1, Z 1 und Z 2: Einspruch an das Gericht steht jeder Person zu, die behauptet, im Ermittlungsverfahren durch die Staatsanwaltschaft in einem subjektiven Recht verletzt zu sein, weil ihr die Ausübung eines Rechts nach diesem Gesetz verweigert (Z 1)
    oder eine Ermittlungs- oder Zwangsmaßnahme unter Verletzung des Gesetzes angeordnet oder durchgeführt wurde (Z 2). Behauptet sie eines von beiden, besteht das Einspruchsrecht (`besteht`; die Behauptung genügt, ob die Verletzung vorliegt, entscheidet erst das Gericht);
    behauptet sie keines, sagt der Absatz nichts (`nichtGeregelt`). Einspruch steht nur gegen rechtsfehlerhafte Befugnisausübung in Vollziehung der StPO offen; Äußerungen ohne Ausübung von Befehls- und Zwangsgewalt, etwa die Information der Medien, zählen nicht dazu (RS0129012, RS0133888): `ausgeschlossen`.
    Auch gegen eine erst nach Einstellung des Ermittlungsverfahrens getroffene Entscheidung steht er offen (RS0132414); die MRK-Garantien zählen als subjektive Rechte (RS0133225): beides ändert die Rechnung nicht, weil die Lage dazu nichts verlangt.
    * @key p106/abs1/satz1
    * @key p106/abs1/z1
    * @key p106/abs1/z2 -/
def einspruchsrecht (l : Einspruchslage) : Ausgang :=
  if !l.hoheitlicheBefugnisausuebung then .ausgeschlossen
  else if l.behauptetVerweigerungEinesRechts || l.behauptetRechtswidrigeMassnahme then .besteht else .nichtGeregelt

/-- Das Handeln der Kriminalpolizei, gegen das sich ein Einspruch richtet (RS0128498, RS0125168): auf Grund einer Anordnung der Staatsanwaltschaft, ohne gerichtliche oder staatsanwaltliche Anordnung, oder als offenkundiger Exzess. -/
inductive Polizeihandeln where
  | aufAnordnungDerStaatsanwaltschaft
  | ohneAnordnung
  | exzess
  deriving DecidableEq, Repr

/-- Einspruch gegen Handeln der Kriminalpolizei: Kriminalpolizeiliches Handeln auf Grund einer staatsanwaltschaftlichen Anordnung ist ein Akt der Gerichtsbarkeit (Art 90a B-VG): Der Einspruch ist zulässig (`besteht`; RS0128498). Zwangsakte ohne gerichtliche oder staatsanwaltliche Anordnung unterliegen
    ausschließlich der Kognitionsbefugnis der Unabhängigen Verwaltungssenate nach § 88 SPG (`ausgeschlossen`), ebenso ein offenkundiger Exzess (RS0128498); eine Verletzung des Art 5 MRK durch die Kriminalpolizei ohne staatsanwaltliche Anordnung wird nach dem früheren RS0125168 über Einspruch nach § 106 Abs 1 Z 2 gerichtlich festgestellt und bereinigt.
    Ob dieser frühere Rechtssatz neben dem späteren RS0128498 fortgilt, ist offen (siehe Spannungen) und eine Eingabe: `artikel5MrkAusnahmeGilt` (`ja`: `besteht`, `nein`: `ausgeschlossen`, `offen`: `offen`). Ohne Verletzung des Art 5 MRK gilt nur RS0128498 (`ausgeschlossen`).
    Die Stelle ist mit `einspruchsrecht` gemeinsam gerechnet. -/
def einspruchGegenPolizeihandeln (h : Polizeihandeln) (verletzungDesArt5MRK : Bool) (artikel5MrkAusnahmeGilt : Wertung) : Ausgang :=
  match h with
  | .aufAnordnungDerStaatsanwaltschaft => .besteht
  | .ohneAnordnung => if verletzungDesArt5MRK then vonWertungAusloesend artikel5MrkAusnahmeGilt else .ausgeschlossen
  | .exzess => .ausgeschlossen

/-- § 106 Abs 1 Schlussteil Satz 1: Im Fall des Todes der zum Einspruch berechtigten Person kommt dieses Recht den in § 65 Z 1 lit b erwähnten Angehörigen zu (`besteht`; Brücke `Hinterbliebene.betroffener`: Ehegatte, eingetragener Partner, Lebensgefährte, Verwandte in gerader Linie, Geschwister,
    sonstige Unterhaltsberechtigte); für jede andere Person sagt der Satz nichts (`nichtGeregelt`).
    * @key p106/abs1/s1/satz1 -/
def einspruchsrechtNachTod (b : Beziehung) : Ausgang :=
  if (betroffener b false).angehoerigerBeiTod then .besteht else .nichtGeregelt

/-- § 106 Abs 1 Schlussteil Satz 2: Eine Verletzung eines subjektiven Rechts liegt „nicht vor, soweit“ das Gesetz von einer bindenden Regelung des Verhaltens von Staatsanwaltschaft oder Kriminalpolizei absieht und von diesem Ermessen im Sinne des Gesetzes Gebrauch gemacht wurde (`ausgeschlossen`).
    Räumt das Gesetz kein Ermessen ein oder wurde es nicht im Sinn des Gesetzes gebraucht, sagt der Satz nichts (`nichtGeregelt`); ein feststehendes `nein` schlägt `offen`.
    * @key p106/abs1/s1/satz2 -/
def verletzungDurchErmessen (gesetzSiehtErmessenVor ermessenImSinnDesGesetzesGebraucht : Wertung) : Ausgang :=
  match Wertung.und gesetzSiehtErmessenVor ermessenImSinnDesGesetzesGebraucht with
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Beispiele zu Abs 1: Einspruch bei behaupteter Verweigerung eines Rechts oder behaupteter rechtswidriger Maßnahme, nur bei hoheitlicher Befugnisausübung; die Kriminalpolizei auf Anordnung der Staatsanwaltschaft ja, ohne Anordnung ohne Verletzung des Art 5 MRK nie, bei Verletzung des Art 5 MRK je nach Lesart (RS0125168 neben RS0128498: ja, nein, offen), der Exzess nie; die Hinterbliebenen nach dem Tod;
    kein Verletzungsfall bei gesetzmäßig gebrauchtem Ermessen. -/
theorem einspruchsrecht_beispiele :
    einspruchsrecht ⟨true, false, true⟩ = .besteht ∧ einspruchsrecht ⟨false, true, true⟩ = .besteht ∧ einspruchsrecht ⟨false, false, true⟩ = .nichtGeregelt ∧
    einspruchsrecht ⟨true, true, false⟩ = .ausgeschlossen ∧
    einspruchGegenPolizeihandeln .aufAnordnungDerStaatsanwaltschaft false .nein = .besteht ∧ einspruchGegenPolizeihandeln .ohneAnordnung true .ja = .besteht ∧
    einspruchGegenPolizeihandeln .ohneAnordnung true .nein = .ausgeschlossen ∧ einspruchGegenPolizeihandeln .ohneAnordnung true .offen = .offen ∧
    einspruchGegenPolizeihandeln .ohneAnordnung false .ja = .ausgeschlossen ∧ einspruchGegenPolizeihandeln .exzess true .ja = .ausgeschlossen ∧
    einspruchsrechtNachTod .ehegatte = .besteht ∧ einspruchsrechtNachTod .geschwister = .besteht ∧ einspruchsrechtNachTod .verwandterGeraderLinie = .besteht ∧
    einspruchsrechtNachTod .sonstige = .nichtGeregelt ∧ einspruchsrechtNachTod .andererAngehoerigerZeuge = .nichtGeregelt ∧
    verletzungDurchErmessen .ja .ja = .ausgeschlossen ∧ verletzungDurchErmessen .ja .nein = .nichtGeregelt ∧ verletzungDurchErmessen .nein .ja = .nichtGeregelt ∧
    verletzungDurchErmessen .offen .ja = .offen ∧ verletzungDurchErmessen .offen .nein = .nichtGeregelt := by
  decide

/-- § 106 Abs 2 Satz 1: Soweit gegen die Bewilligung einer Ermittlungsmaßnahme Beschwerde erhoben wird, ist ein Einspruch gegen deren Anordnung oder Durchführung mit der Beschwerde zu verbinden. Die Verbindung gilt nur für dieselbe Ermittlungsmaßnahme: Ein Einspruch gegen eine andere Ermittlungsmaßnahme
    (hier: die Sicherstellung bei einer Durchsuchung ohne Bewilligung nach § 110 Abs 2) kann nicht mit der Beschwerde gegen die Bewilligung der Durchsuchung verbunden werden (RS0133857). Beschwerde gegen die Bewilligung und dieselbe Maßnahme: Pflicht (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p106/abs2/satz1 -/
def einspruchMitBeschwerdeZuVerbinden (beschwerdeGegenBewilligung einspruchGegenDieselbeMassnahme : Bool) : Ausgang :=
  if beschwerdeGegenBewilligung && einspruchGegenDieselbeMassnahme then .besteht else .nichtGeregelt

/-- § 106 Abs 2 Satz 2: In einem solchen Fall entscheidet das Beschwerdegericht auch über den Einspruch (`besteht`). Lege non distinguente entscheidet es auch dann, wenn es die Beschwerde für unzulässig hält (RS0135522): Die Zulässigkeit der Beschwerde ist keine Bedingung dieser Entscheidung, die Funktion kennt sie nicht.
    Ohne Verbindung sagt der Satz nichts (`nichtGeregelt`).
    * @key p106/abs2/satz2 -/
def beschwerdegerichtEntscheidetUeberEinspruch (einspruchMitBeschwerdeVerbunden : Bool) : Ausgang :=
  if einspruchMitBeschwerdeVerbunden then .besteht else .nichtGeregelt

/-- Das Ende der Frist zur Einbringung des Einspruchs: sechs Wochen ab Kenntnis der behaupteten Verletzung (`Fristberechnung84.wochenfristEnde`, 42 Tage, der Tag der Kenntnis zählt nicht), nach § 84 Abs 1 Z 5 verschoben. -/
def einspruchsfristEnde (k : Fristkalender) (kenntnis : Tag) : Tag := wochenfristEnde k kenntnis 6

/-- § 106 Abs 3 Satz 1: Der Einspruch ist binnen sechs Wochen ab Kenntnis der behaupteten Verletzung bei der Staatsanwaltschaft einzubringen. Rechtzeitig ist er, wenn der maßgebliche Tag (Post: Aufgabe) spätestens am Fristende liegt und er bei der Staatsanwaltschaft (der Stelle, an die er gerichtet ist) eingebracht wird
    (`besteht`); bei einer anderen Stelle sagt der Satz nichts (`nichtGeregelt`); nach dem Fristende ist die Rechtzeitigkeit `ausgeschlossen` (`Fristberechnung84.eingabeRechtzeitig`).
    * @key p106/abs3/satz1 -/
def einspruchRechtzeitig (k : Fristkalender) (u : Uebermittlung) (stelle : Einbringung) (kenntnis aufgabe eingang : Tag) : Ausgang :=
  eingabeRechtzeitig u stelle aufgabe eingang (einspruchsfristEnde k kenntnis)

/-- Was dem Einspruch nach § 106 Abs 3 Satz 2 fehlt. -/
inductive Einspruchsmangel where
  | anordnungOderVorgangNichtAngefuehrt
  | rechtsverletzungNichtAngefuehrt
  | stattgabeWeiseNichtAngefuehrt
  deriving DecidableEq, Repr

/-- Der Inhalt eines Einspruchs (alles Tatsachen). -/
structure Einspruchsinhalt where
  fuehrtAnordnungOderVorgangAn : Bool
  fuehrtRechtsverletzungAn : Bool
  fuehrtAn : Bool
  deriving DecidableEq, Repr

/-- § 106 Abs 3 Satz 2: In dem Einspruch ist anzuführen, auf welche Anordnung oder welchen Vorgang er sich bezieht, worin die Rechtsverletzung besteht und auf welche Weise ihm stattzugeben sei. Die Funktion zählt auf, was fehlt (`fuehrtAn` heißt: die Weise der Stattgabe ist angeführt);
    eine Rechtsfolge eines Mangels nennt § 106 nicht (§ 107 Abs 1 nennt ‚unzulässige‘ Einsprüche).
    * @key p106/abs3/satz2 -/
def einspruchsMaengel (i : Einspruchsinhalt) : List Einspruchsmangel :=
  (if i.fuehrtAnordnungOderVorgangAn then [] else [.anordnungOderVorgangNichtAngefuehrt]) ++
  (if i.fuehrtRechtsverletzungAn then [] else [.rechtsverletzungNichtAngefuehrt]) ++
  (if i.fuehrtAn then [] else [.stattgabeWeiseNichtAngefuehrt])

/-- § 106 Abs 3 Satz 3: Sofern sich der Einspruch gegen eine Maßnahme der Kriminalpolizei richtet, hat die Staatsanwaltschaft der Kriminalpolizei Gelegenheit zur Stellungnahme zu geben (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p106/abs3/satz3 -/
def stellungnahmeDerKriminalpolizei (richtetSichGegenMassnahmeDerKriminalpolizei : Bool) : Ausgang :=
  if richtetSichGegenMassnahmeDerKriminalpolizei then .besteht else .nichtGeregelt

/-- § 106 Abs 4 erster Teil: Die Staatsanwaltschaft hat zu prüfen, ob die behauptete Rechtsverletzung vorliegt, und dem Einspruch, „soweit er berechtigt ist“, zu entsprechen: Ist er berechtigt, besteht die Pflicht (`besteht`); ist er es nicht, reicht sie nicht weiter (`ausgeschlossen`); ein feststehendes `nein` schlägt `offen`.
    * @key p106/abs4 -/
def einspruchStattzugeben (einspruchBerechtigt : Wertung) : Ausgang :=
  vonWertungAusloesend einspruchBerechtigt

/-- Was der Verständigung des Einspruchswerbers nach § 106 Abs 4 fehlt. -/
inductive Verstaendigungsmangel where
  | nichtVerstaendigtDassEntsprochen
  | nichtVerstaendigtAufWelcheWeise
  | nichtVerstaendigtUeberRechtAufGerichtsentscheidung
  deriving DecidableEq, Repr

/-- § 106 Abs 4 zweiter Teil: Die Staatsanwaltschaft hat den Einspruchswerber zu verständigen, dass und auf welche Weise dem Einspruch entsprochen wurde und dass er dennoch das Recht hat, eine Entscheidung des Gerichts zu verlangen, wenn er behauptet, dass seinem Einspruch tatsächlich nicht entsprochen wurde.
    Die Funktion zählt auf, was fehlt (ohne Entsprechen gibt es nichts zu verständigen). Die Stelle ist mit `einspruchStattzugeben` gemeinsam gerechnet. -/
def verstaendigungsMaengel (demEinspruchEntsprochen : Bool) (sagtDass sagtWie belehrtUeberGerichtsentscheidung : Bool) : List Verstaendigungsmangel :=
  if demEinspruchEntsprochen then
    (if sagtDass then [] else [.nichtVerstaendigtDassEntsprochen]) ++ (if sagtWie then [] else [.nichtVerstaendigtAufWelcheWeise]) ++
    (if belehrtUeberGerichtsentscheidung then [] else [.nichtVerstaendigtUeberRechtAufGerichtsentscheidung])
  else []

/-- § 106 Abs 5 Satz 1: Wenn die Staatsanwaltschaft dem Einspruch „nicht binnen vier Wochen“ entspricht oder der Einspruchswerber eine Entscheidung des Gerichts verlangt, hat sie den Einspruch unverzüglich an das Gericht weiterzuleiten (`besteht`).
    Die Vierwochenfrist läuft ab dem Einlangen bei der Staatsanwaltschaft (Lesart, siehe Wortlautfragen; `Fristberechnung84.wochenfristEnde`). `entsprochenAm` ist der Tag, an dem sie dem Einspruch entsprochen hat (`none`: bisher nicht): Entspricht sie erst nach dem Fristende, ist die Pflicht mit Ablauf der Frist entstanden;
    entspricht sie nicht und die Frist ist noch nicht abgelaufen (`heute` nicht nach dem Fristende) und wird keine Entscheidung verlangt, sagt der Satz nichts (`nichtGeregelt`); ebenso, wenn sie rechtzeitig entsprochen hat und keine Entscheidung verlangt wird.
    * @key p106/abs5/satz1 -/
def weiterleitungAnGericht (k : Fristkalender) (einlangen heute : Tag) (entsprochenAm : Option Tag) (gerichtsentscheidungVerlangt : Bool) : Ausgang :=
  let ende := wochenfristEnde k einlangen 4
  let nichtBinnenVierWochenEntsprochen := match entsprochenAm with
    | none => ende < heute
    | some t => ende < t
  if gerichtsentscheidungVerlangt || nichtBinnenVierWochenEntsprochen then .besteht else .nichtGeregelt

/-- § 106 Abs 5 Satz 2: Stellungnahmen der Staatsanwaltschaft und der Kriminalpolizei hat das Gericht dem Einspruchswerber zur Äußerung „binnen einer festzusetzenden, sieben Tage nicht übersteigenden Frist“ zuzustellen. Eine festgesetzte Frist bis zu sieben Tagen ist zulässig (`besteht`),
    eine längere ist `ausgeschlossen`. Das Ende der Äußerungsfrist rechnet `Fristberechnung84.fristende`.
    * @key p106/abs5/satz2 -/
def aeusserungsfristZulaessig (tage : Nat) : Ausgang := if tage ≤ 7 then .besteht else .ausgeschlossen

/-- § 106 Abs 5 Satz 2 erster Teil: Liegen Stellungnahmen der Staatsanwaltschaft oder der Kriminalpolizei vor, hat sie das Gericht dem Einspruchswerber zur Äußerung zuzustellen (`besteht`); liegt keine vor, sagt der Satz nichts (`nichtGeregelt`). Die Frist dazu regelt `aeusserungsfristZulaessig`.
    * @key p106/abs5/satz2 -/
def stellungnahmeZuzustellen (stellungnahmeVonStaatsanwaltschaftOderKriminalpolizeiLiegtVor : Bool) : Ausgang :=
  if stellungnahmeVonStaatsanwaltschaftOderKriminalpolizeiLiegtVor then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 2 bis 5: Die Verbindung nur bei derselben Maßnahme (RS0133857); das Beschwerdegericht entscheidet über den Einspruch; sechs Wochen ab Kenntnis am Montag, dem 2. November 2026, enden am Montag, dem 14. Dezember 2026; bei der Post zählt die Aufgabe; der Mangel einzeln;
    die Kriminalpolizei erhält Gelegenheit zur Stellungnahme; die Staatsanwaltschaft entspricht dem berechtigten Einspruch, verständigt und leitet weiter, wenn sie nicht binnen vier Wochen entspricht (Einlangen am 1. Dezember 2026: Fristende Dienstag, der 29. Dezember; ein Entsprechen am 30. Dezember ist zu spät, die Pflicht besteht) oder auf Verlangen; die Stellungnahmen sind zuzustellen, die Äußerungsfrist höchstens sieben Tage (sieben Tage ab Mittwoch, dem 2. Dezember 2026, enden am Mittwoch, dem 9. Dezember). -/
theorem einspruch_abs2_bis_5_beispiele :
    einspruchMitBeschwerdeZuVerbinden true true = .besteht ∧ einspruchMitBeschwerdeZuVerbinden true false = .nichtGeregelt ∧ einspruchMitBeschwerdeZuVerbinden false true = .nichtGeregelt ∧
    beschwerdegerichtEntscheidetUeberEinspruch true = .besteht ∧ beschwerdegerichtEntscheidetUeberEinspruch false = .nichtGeregelt ∧
    einspruchsfristEnde (argKalender .offen) (tagNr 2026 11 2) = tagNr 2026 12 14 ∧
    einspruchRechtzeitig (argKalender .offen) .post .beiAdressat (tagNr 2026 11 2) (tagNr 2026 12 14) (tagNr 2026 12 16) = .besteht ∧
    einspruchRechtzeitig (argKalender .offen) .elektronischerRechtsverkehr .beiAdressat (tagNr 2026 11 2) (tagNr 2026 12 14) (tagNr 2026 12 15) = .ausgeschlossen ∧
    einspruchRechtzeitig (argKalender .offen) .post .beiAndererStelle (tagNr 2026 11 2) (tagNr 2026 12 14) (tagNr 2026 12 16) = .nichtGeregelt ∧
    einspruchsMaengel ⟨true, true, true⟩ = [] ∧ einspruchsMaengel ⟨false, true, true⟩ = [.anordnungOderVorgangNichtAngefuehrt] ∧
    einspruchsMaengel ⟨true, false, false⟩ = [.rechtsverletzungNichtAngefuehrt, .stattgabeWeiseNichtAngefuehrt] ∧
    stellungnahmeDerKriminalpolizei true = .besteht ∧ stellungnahmeDerKriminalpolizei false = .nichtGeregelt ∧
    einspruchStattzugeben .ja = .besteht ∧ einspruchStattzugeben .nein = .ausgeschlossen ∧ einspruchStattzugeben .offen = .offen ∧
    verstaendigungsMaengel true true true true = [] ∧ verstaendigungsMaengel true true false true = [.nichtVerstaendigtAufWelcheWeise] ∧ verstaendigungsMaengel true false true false = [.nichtVerstaendigtDassEntsprochen, .nichtVerstaendigtUeberRechtAufGerichtsentscheidung] ∧
    verstaendigungsMaengel false false false false = [] ∧
    weiterleitungAnGericht (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 30) none false = .besteht ∧ weiterleitungAnGericht (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 29) none false = .nichtGeregelt ∧
    weiterleitungAnGericht (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 30) (some (tagNr 2026 12 29)) false = .nichtGeregelt ∧
    weiterleitungAnGericht (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 30) (some (tagNr 2026 12 30)) false = .besteht ∧
    weiterleitungAnGericht (argKalender .offen) (tagNr 2026 12 1) (tagNr 2027 1 10) (some (tagNr 2027 1 10)) false = .besteht ∧
    weiterleitungAnGericht (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 2) (some (tagNr 2026 12 2)) true = .besteht ∧
    aeusserungsfristZulaessig 7 = .besteht ∧ aeusserungsfristZulaessig 8 = .ausgeschlossen ∧
    stellungnahmeZuzustellen true = .besteht ∧ stellungnahmeZuzustellen false = .nichtGeregelt ∧
    fristende (argKalender .offen) (tagNr 2026 12 2) 7 = tagNr 2026 12 9 := by
  decide +kernel

/-! ## § 107: Entscheidung über den Einspruch -/

/-- § 107 Abs 1 Satz 1: Unzulässige, verspätete und solche Einsprüche, denen die Staatsanwaltschaft entsprochen hat, sind zurückzuweisen (`besteht`). Trifft keines davon zu, sagt der Satz nichts (`nichtGeregelt`); ein feststehendes `ja` schlägt `offen`.
    Richtet sich der Einspruch nur auf die Feststellung einer durch die Kriminalpolizei ohne staatsanwaltliche Anordnung begangenen Verletzung des Art 5 MRK, kann die Staatsanwaltschaft ihm nicht entsprechen; das Gericht hat dann stets in der Sache zu entscheiden (RS0125168).
    * @key p107/abs1/satz1 -/
def einspruchZurueckzuweisen (unzulaessig verspaetet staatsanwaltschaftHatEntsprochen : Wertung) (nurFeststellungKriminalpolizeilicherMrkVerletzung : Bool) : Ausgang :=
  vonWertungHinreichend (Wertung.oder unzulaessig (Wertung.oder verspaetet (if nurFeststellungKriminalpolizeilicherMrkVerletzung then Wertung.nein else staatsanwaltschaftHatEntsprochen)))

/-- § 107 Abs 1 Satz 2: „Im Übrigen“ hat das Gericht in der Sache zu entscheiden: nach der Zurückweisung nach Satz 1. Ist der Einspruch nicht zurückzuweisen (`nichtGeregelt` nach Satz 1), besteht die Pflicht (`besteht`);
    ist er zurückzuweisen (`besteht`), gilt Satz 2 nicht (`nichtGeregelt`); ist es offen, bleibt es offen.
    * @key p107/abs1/satz2 -/
def inDerSacheZuEntscheiden (zurueckweisung : Ausgang) : Ausgang :=
  match zurueckweisung with
  | .nichtGeregelt => .besteht
  | .besteht => .nichtGeregelt
  | .offen => .offen
  | .ausgeschlossen => .nichtGeregelt

/-- § 107 Abs 1 Satz 3: Im Falle, dass Anklage eingebracht wurde, hat über den Einspruch jenes Gericht zu entscheiden, das im Ermittlungsverfahren zuständig gewesen wäre. Nach der Anklage entscheidet dieses Gericht (`besteht`); ein anderes Gericht bleibt unberührt (`nichtGeregelt`); ohne Anklage sagt der Satz nichts (`nichtGeregelt`).
    * @key p107/abs1/satz3 -/
def gerichtNachAnklage (anklageEingebracht : Bool) (entscheidendes imErmittlungsverfahrenZustaendiges : Gerichtsstufe) : Ausgang :=
  if anklageEingebracht && entscheidendes = imErmittlungsverfahrenZustaendiges then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 1: Unzulässige, verspätete oder vom Staatsanwalt erledigte Einsprüche werden zurückgewiesen, sonst entscheidet das Gericht in der Sache; ein Einspruch auf Feststellung einer kriminalpolizeilichen Art-5-Verletzung kann nicht durch Stattgabe der Staatsanwaltschaft erledigt werden (RS0125168); nach der Anklage entscheidet das im Ermittlungsverfahren zuständige Gericht. -/
theorem rechtsverletzungseinspruch_zurueckweisung_beispiele :
    einspruchZurueckzuweisen .ja .nein .nein false = .besteht ∧ einspruchZurueckzuweisen .nein .ja .nein false = .besteht ∧ einspruchZurueckzuweisen .nein .nein .ja false = .besteht ∧
    einspruchZurueckzuweisen .nein .nein .nein false = .nichtGeregelt ∧ einspruchZurueckzuweisen .nein .nein .ja true = .nichtGeregelt ∧ einspruchZurueckzuweisen .nein .nein .offen false = .offen ∧
    einspruchZurueckzuweisen .nein .nein .offen true = .nichtGeregelt ∧ einspruchZurueckzuweisen .ja .nein .offen false = .besteht ∧
    inDerSacheZuEntscheiden (einspruchZurueckzuweisen .nein .nein .nein false) = .besteht ∧ inDerSacheZuEntscheiden (einspruchZurueckzuweisen .ja .nein .nein false) = .nichtGeregelt ∧
    inDerSacheZuEntscheiden (einspruchZurueckzuweisen .nein .nein .offen false) = .offen ∧
    gerichtNachAnklage true .bezirksgericht .bezirksgericht = .besteht ∧ gerichtNachAnklage true .landesgericht .bezirksgericht = .nichtGeregelt ∧ gerichtNachAnklage false .bezirksgericht .bezirksgericht = .nichtGeregelt := by
  decide

/-- Die Teilnehmer an der mündlichen Verhandlung über den Einspruch (§ 107 Abs 2 Satz 2): der Einspruchswerber, die Staatsanwaltschaft, die Kriminalpolizei, die Öffentlichkeit oder jemand anderer. -/
inductive Verhandlungsteilnehmer where
  | einspruchswerber
  | staatsanwaltschaft
  | kriminalpolizei
  | oeffentlichkeit
  | andere
  deriving DecidableEq, Repr

/-- § 107 Abs 2 Satz 1: Sofern sich die Umstände der behaupteten Rechtsverletzung nur durch unmittelbare Beweisaufnahme klären lassen, kann das Gericht von Amts wegen eine mündliche Verhandlung anberaumen: Lassen sie sich nur so klären, besteht die Befugnis (`besteht`); lassen sie sich anders klären, reicht sie nicht (`ausgeschlossen`, „sofern“);
    ein feststehendes `nein` schlägt `offen`.
    * @key p107/abs2/satz1 -/
def muendlicheVerhandlungAnberaumen (umstaendeNurDurchUnmittelbareBeweisaufnahmeKlaerbar : Wertung) : Ausgang :=
  vonWertungAusloesend umstaendeNurDurchUnmittelbareBeweisaufnahmeKlaerbar

/-- § 107 Abs 2 Satz 2: Die Verhandlung ist nicht öffentlich (`ausgeschlossen` für die Öffentlichkeit), doch hat das Gericht „jedenfalls“ dem Einspruchswerber, der Staatsanwaltschaft und, sofern sich der Einspruch gegen sie richtet, der Kriminalpolizei Gelegenheit zur Teilnahme und Stellungnahme zu geben (`besteht`);
    der Kriminalpolizei sonst nicht ausdrücklich (`nichtGeregelt`), anderen Personen ebenso.
    * @key p107/abs2/satz2 -/
def teilnahmeUndStellungnahme (t : Verhandlungsteilnehmer) (einspruchRichtetSichGegenKriminalpolizei : Bool) : Ausgang :=
  match t with
  | .einspruchswerber | .staatsanwaltschaft => .besteht
  | .kriminalpolizei => if einspruchRichtetSichGegenKriminalpolizei then .besteht else .nichtGeregelt
  | .oeffentlichkeit => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- Die Beschwerdeberechtigten nach § 107 Abs 3 Satz 1: die Staatsanwaltschaft, der Einspruchswerber, der Beschuldigte (der nicht Einspruchswerber ist) oder jemand anderer. -/
inductive Einspruchsbeschwerdefuehrer where
  | staatsanwaltschaft
  | einspruchswerber
  | beschuldigterOhneEinspruch
  | andere
  deriving DecidableEq, Repr

/-- § 107 Abs 3 Satz 1: Der Staatsanwaltschaft und dem Einspruchswerber steht Beschwerde zu (`besteht`). Der Absatz enthält keinen Ausschluss des Beschwerderechts des Beschuldigten nach § 87 Abs 1 letzter Halbsatz (RS0130013): Für den Beschuldigten ohne eigenen Einspruch sagt er nichts (`nichtGeregelt`),
    sein Recht folgt aus § 87 (Brücke `Beschluesse.beschwerdeBerechtigt`); andere Personen ebenso.
    * @key p107/abs3/satz1 -/
def beschwerdeNachEinspruch (b : Einspruchsbeschwerdefuehrer) : Ausgang :=
  match b with
  | .staatsanwaltschaft | .einspruchswerber => .besteht
  | .beschuldigterOhneEinspruch | .andere => .nichtGeregelt

/-- § 107 Abs 3 Satz 1 zweiter Halbsatz: Die Beschwerde hat „aufschiebende Wirkung“ (`besteht`); keine Beschwerde nach diesem Absatz regelt der Satz nicht (`nichtGeregelt`). Brücke zu § 87 Abs 3 (`Beschluesse.aufschiebendeWirkung`): Dort kommt die aufschiebende Wirkung nur in Betracht, wenn das Gesetz sie ausdrücklich vorsieht; § 107 Abs 3 sieht sie vor.
    * @key p107/abs3/satz1 -/
def aufschiebendeWirkungDerBeschwerde (beschwerdeNachParagraph107Abs3 : Bool) : Ausgang :=
  if beschwerdeNachParagraph107Abs3 then .besteht else .nichtGeregelt

/-- Die grundsätzliche Bedeutung einer Rechtsfrage nach § 107 Abs 3 Satz 2: Sie liegt vor, wenn die Entscheidung von der Rechtsprechung des Oberlandesgerichts oder des Obersten Gerichtshofs abweicht, eine solche Rechtsprechung fehlt oder die Frage in der bisherigen Rechtsprechung nicht einheitlich beantwortet wird („insbesondere“),
    oder es um eine Grundrechtsfrage geht, an deren einheitlicher Rechtsprechung ein Interesse der Allgemeinheit besteht (RS0129023); jeder Grund genügt (Kleene-`oder`), ein sonstiger Grund ebenso. -/
def grundsaetzlicheBedeutung (weichtAbVonRechtsprechung rechtsprechungFehlt rechtsprechungUneinheitlich grundrechtsfrageMitAllgemeinemInteresse sonstigeGruende : Wertung) : Wertung :=
  Wertung.oder weichtAbVonRechtsprechung (Wertung.oder rechtsprechungFehlt (Wertung.oder rechtsprechungUneinheitlich (Wertung.oder grundrechtsfrageMitAllgemeinemInteresse sonstigeGruende)))

/-- § 107 Abs 3 Satz 2: Das Oberlandesgericht kann die Behandlung einer Beschwerde ablehnen, „es sei denn“, dass die Entscheidung von der Lösung einer Rechtsfrage abhängt, der grundsätzliche Bedeutung zukommt. Kommt ihr keine zu (`nein`), besteht die Befugnis zur Ablehnung (`besteht`); kommt ihr eine zu (`ja`), ist die Ablehnung `ausgeschlossen`;
    bei einer Grundrechtsfrage mit Allgemeininteresse ist der Ermessensspielraum auf null reduziert (RS0129023: lehnt das Oberlandesgericht ab, verletzt es das Gesetz).
    * @key p107/abs3/satz2 -/
def ablehnungDerBehandlungMoeglich (grundsaetzlich : Wertung) : Ausgang :=
  vonWertungAusloesend (Wertung.nicht grundsaetzlich)

/-- Was § 107 Abs 4 zur Folge hat, wenn das Gericht dem Einspruch stattgibt (und in der Rechtsprechung, RS0132510): Die Herstellung des entsprechenden Rechtszustands, die Einstellung des Verfahrens durch den Einspruch oder eine andere Folge. -/
inductive Einspruchsfolge where
  | rechtszustandHerstellen
  | verfahrenseinstellungDurchEinspruch
  | andere
  deriving DecidableEq, Repr

/-- § 107 Abs 4: Im Falle, dass das Gericht dem Einspruch stattgibt, haben Staatsanwaltschaft und Kriminalpolizei den entsprechenden Rechtszustand mit den ihnen zu Gebote stehenden Mitteln herzustellen (`besteht`), das Gericht kann bindende Anordnungen erteilen (RS0132510).
    Die potentiellen Folgen eines Einspruchs und eines Einstellungsantrags sind im Gesetz „abschließend“ geregelt (RS0132510): Die Einstellung des Verfahrens ist nur über den Einstellungsantrag nach § 108 möglich, durch den Einspruch ausgeschlossen (`ausgeschlossen`), ebenso jede andere Folge.
    Die Pflicht besteht nur nach Stattgabe; ohne Stattgabe sagt der Absatz nichts (`nichtGeregelt`).
    * @key p107/abs4 -/
def folgeDerStattgabe (gerichtGibtEinspruchStatt : Bool) (f : Einspruchsfolge) : Ausgang :=
  if !gerichtGibtEinspruchStatt then .nichtGeregelt
  else match f with
    | .rechtszustandHerstellen => .besteht
    | .verfahrenseinstellungDurchEinspruch | .andere => .ausgeschlossen

/-- Die Art der Entscheidung, bei der der Rechtszustand herzustellen ist: die Stattgabe über Einspruch (Abs 4), eine gerichtliche Entscheidung in Haftsachen (RS0124006, Analogie) oder eine andere. -/
inductive Herstellungsanlass where
  | stattgabeUeberEinspruch
  | entscheidungInHaftsache
  | andere
  deriving DecidableEq, Repr

/-- Die Pflicht zur Herstellung des Rechtszustands in Haftsachen (RS0124006): Die Staatsanwaltschaft hat auch die in Haftsachen ergehenden gerichtlichen Entscheidungen zu befolgen, weil Staatsanwälte Organe der Gerichtsbarkeit sind (Art 90a B-VG) und sonst das Beschleunigungsgebot gegenüber dem alten Recht eine nicht hinnehmbare Lücke im Grundrechtsschutz ließe:
    „per analogiam“ besteht die Pflicht des Abs 4 auch hier (`besteht`); für andere Entscheidungen sagt der Rechtssatz nichts (`nichtGeregelt`).
    Rechtsprechung zu § 107 Abs 4 (Analogie), ohne eigene Gesetzesstelle. -/
def herstellungPflicht (a : Herstellungsanlass) : Ausgang :=
  match a with
  | .stattgabeUeberEinspruch | .entscheidungInHaftsache => .besteht
  | .andere => .nichtGeregelt

/-- Die Verwendung eines Beweismittels, das durch eine für unzulässig erklärte Ermittlungsmaßnahme erlangt wurde (RS0125171, RS0124162): die Entscheidung über die Beendigung des Ermittlungsverfahrens, der Tatverdacht für Festnahme oder Untersuchungshaft des Beschuldigten oder eine andere Verwendung. -/
inductive Beweisverwendung where
  | beendigungDesErmittlungsverfahrens
  | tatverdachtFuerFestnahmeOderUntersuchungshaft
  | andere
  deriving DecidableEq, Repr

/-- Die Herstellung des rechtmäßigen Zustands bedeutet dort, wo es an einer gesetzlichen Vernichtungsanordnung fehlt, bloß, dass solcherart erlangte Beweismittel ohne Einverständnis des Beschuldigten zu dessen Nachteil weder für die Entscheidung über die Beendigung des Ermittlungsverfahrens (§§ 91 Abs 1, 210 Abs 1)
    noch zur Begründung eines Festnahme oder Untersuchungshaft zugrunde liegenden Tatverdachts verwendet werden dürfen (RS0125171: `ausgeschlossen`). Aus § 107 Abs 4 folgt keine Vernichtungskonsequenz (RS0124162), deshalb gilt die Regel nur ohne gesetzliche Vernichtungsanordnung; für eine andere Verwendung oder mit Einverständnis sagt der Rechtssatz nichts (`nichtGeregelt`).
    Rechtsprechung zu § 107 Abs 4, ohne eigene Gesetzesstelle. -/
def beweisverwendungNachHerstellung (v : Beweisverwendung) (zuNachteilDesBeschuldigten einverstandenerBeschuldigter gesetzlicheVernichtungsanordnung : Bool) : Ausgang :=
  if gesetzlicheVernichtungsanordnung then .nichtGeregelt
  else match v with
    | .beendigungDesErmittlungsverfahrens | .tatverdachtFuerFestnahmeOderUntersuchungshaft => if zuNachteilDesBeschuldigten && !einverstandenerBeschuldigter then .ausgeschlossen else .nichtGeregelt
    | .andere => .nichtGeregelt

/-- Brücke zu § 98 Abs 2 und § 87 Abs 3: Das Gericht wird auf Grund eines Einspruchs tätig (`KriminalpolizeiErmittlungsverfahren.gerichtTaetig`), und die Beschwerde nach § 107 Abs 3 hat aufschiebende Wirkung, was § 87 Abs 3 zulässt (`Beschluesse.aufschiebendeWirkung` mit ausdrücklicher Vorsehung ist nicht ausgeschlossen). -/
theorem bruecken_einspruch :
    gerichtTaetig .einspruch = .besteht ∧ aufschiebendeWirkung .ja = .nichtGeregelt ∧ aufschiebendeWirkungDerBeschwerde true = .besteht := by
  decide

/-- Beispiele zu § 107 Abs 2 bis 4: Die Verhandlung nur bei nur durch Beweisaufnahme klärbaren Umständen, nicht öffentlich, mit Gelegenheit für Einspruchswerber, Staatsanwaltschaft und die betroffene Kriminalpolizei; die Beschwerde der Staatsanwaltschaft und des Einspruchswerbers mit aufschiebender Wirkung;
    das Oberlandesgericht lehnt nur ohne grundsätzliche Bedeutung ab (Abweichung, fehlende oder uneinheitliche Rechtsprechung, Grundrechtsfrage begründen sie); nach Stattgabe ist der Rechtszustand herzustellen, die Einstellung ist ausgeschlossen; in Haftsachen analog; die Verwendung des Beweismittels zum Nachteil nur mit Einverständnis. -/
theorem einspruch_entscheidung_beispiele :
    muendlicheVerhandlungAnberaumen .ja = .besteht ∧ muendlicheVerhandlungAnberaumen .nein = .ausgeschlossen ∧ muendlicheVerhandlungAnberaumen .offen = .offen ∧
    teilnahmeUndStellungnahme .einspruchswerber false = .besteht ∧ teilnahmeUndStellungnahme .staatsanwaltschaft false = .besteht ∧
    teilnahmeUndStellungnahme .kriminalpolizei true = .besteht ∧ teilnahmeUndStellungnahme .kriminalpolizei false = .nichtGeregelt ∧
    teilnahmeUndStellungnahme .oeffentlichkeit true = .ausgeschlossen ∧ teilnahmeUndStellungnahme .andere true = .nichtGeregelt ∧
    beschwerdeNachEinspruch .staatsanwaltschaft = .besteht ∧ beschwerdeNachEinspruch .einspruchswerber = .besteht ∧ beschwerdeNachEinspruch .beschuldigterOhneEinspruch = .nichtGeregelt ∧
    aufschiebendeWirkungDerBeschwerde false = .nichtGeregelt ∧
    grundsaetzlicheBedeutung .nein .nein .nein .nein .nein = .nein ∧ grundsaetzlicheBedeutung .ja .nein .nein .nein .nein = .ja ∧ grundsaetzlicheBedeutung .nein .ja .nein .nein .nein = .ja ∧
    grundsaetzlicheBedeutung .nein .nein .ja .nein .nein = .ja ∧ grundsaetzlicheBedeutung .nein .nein .nein .ja .nein = .ja ∧ grundsaetzlicheBedeutung .nein .nein .nein .nein .offen = .offen ∧
    ablehnungDerBehandlungMoeglich (grundsaetzlicheBedeutung .nein .nein .nein .nein .nein) = .besteht ∧ ablehnungDerBehandlungMoeglich (grundsaetzlicheBedeutung .nein .nein .nein .ja .nein) = .ausgeschlossen ∧
    ablehnungDerBehandlungMoeglich (grundsaetzlicheBedeutung .nein .nein .nein .nein .offen) = .offen ∧
    folgeDerStattgabe true .rechtszustandHerstellen = .besteht ∧ folgeDerStattgabe true .verfahrenseinstellungDurchEinspruch = .ausgeschlossen ∧
    folgeDerStattgabe true .andere = .ausgeschlossen ∧ folgeDerStattgabe false .rechtszustandHerstellen = .nichtGeregelt ∧
    herstellungPflicht .stattgabeUeberEinspruch = .besteht ∧ herstellungPflicht .entscheidungInHaftsache = .besteht ∧ herstellungPflicht .andere = .nichtGeregelt ∧
    beweisverwendungNachHerstellung .beendigungDesErmittlungsverfahrens true false false = .ausgeschlossen ∧
    beweisverwendungNachHerstellung .tatverdachtFuerFestnahmeOderUntersuchungshaft true false false = .ausgeschlossen ∧
    beweisverwendungNachHerstellung .beendigungDesErmittlungsverfahrens true true false = .nichtGeregelt ∧
    beweisverwendungNachHerstellung .beendigungDesErmittlungsverfahrens false false false = .nichtGeregelt ∧
    beweisverwendungNachHerstellung .beendigungDesErmittlungsverfahrens true false true = .nichtGeregelt ∧
    beweisverwendungNachHerstellung .andere true false false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.EinspruchRechtsverletzung
