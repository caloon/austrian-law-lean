import AustrianLawLean.GmbHG.Geschaeftsanteile75
import AustrianLawLean.GmbHG.GruendungAllaussagen
import AustrianLawLean.UGB.EigenkapitalGuV

/-!
# Teilung von Geschäftsanteilen, Mitberechtigte und eigene Anteile (§§ 79 bis 81 GmbHG)

Das Modul erfasst die Teilung eines Geschäftsanteils: die Gestattung im Gesellschaftsvertrag als notwendige Bedingung außer bei der Vererbung, den Vorbehalt der Zustimmung der Gesellschaft und ihre Schriftform, die Mindestbeträge je Teil und die Anwendung des § 78 (§ 79); die gemeinschaftliche Ausübung der Rechte durch Mitberechtigte, ihre Haftung zur ungeteilten Hand und die Wirkung von Rechtshandlungen der Gesellschaft gegenüber jedem (§ 80); das Verbot des Erwerbs und der Pfandnahme eigener Anteile, den Erwerb im Exekutionswege und die sinngemäße Anwendung des § 65 AktG auf den unentgeltlichen Erwerb, die Gesamtrechtsnachfolge und die Entschädigung von Minderheitsgesellschaftern (§ 81). Wo der Wortlaut und die Rechtsprechung auseinandergehen, rechnet das Modell beide Sichten.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 79 (`NOR12023078`), § 80 (`NOR12023079`), § 81 (`NOR40091658`).

Zitate:
* **§ 79 GmbHG:**
  * § 79 Abs 1 Satz 1: „Die Teilung eines Geschäftsanteiles ist, den Fall der Vererbung ausgenommen, nur zulässig, wenn im Gesellschaftsvertrage den Gesellschaftern die Abtretung von Teilen eines Geschäftsanteiles gestattet ist.“
  * § 79 Abs 1 Satz 2: „Dabei kann die Zustimmung der Gesellschaft zur Abtretung von Teilen überhaupt oder doch zur Abtretung an Personen, die der Gesellschaft nicht schon als Gesellschafter angehören, vorbehalten werden.“
  * § 79 Abs 2: „Im Gesellschaftsvertrage kann auch die Zustimmung der Gesellschaft zur Teilung von Geschäftsanteilen verstorbener Gesellschafter unter deren Erben vorbehalten werden.“
  * § 79 Abs 3: „Die Zustimmung der Gesellschaft bedarf der schriftlichen Form; sie muß die Person des Erwerbers und den Betrag der Stammeinlage bezeichnen, der von dem Erwerber übernommen wird.“
  * § 79 Abs 4: „Die Vorschriften des § 78, ferner jene über den Mindestbetrag einer Stammeinlage und über die Mindesteinzahlung darauf finden auch bei der Teilung von Geschäftsanteilen Anwendung.“
* **§ 80 GmbHG:**
  * § 80 Abs 1 Satz 1: „Gehört ein Geschäftsanteil mehreren Mitberechtigten, so können sie ihre Rechte daraus nur gemeinschaftlich ausüben.“
  * § 80 Abs 1 Satz 2: „Für Leistungen, die auf den Geschäftsanteil zu bewirken sind, haften sie zur ungeteilten Hand.“
  * § 80 Abs 2: „Rechtshandlungen, die von der Gesellschaft gegenüber dem Inhaber des Geschäftsanteiles vorzunehmen sind, geschehen, wenn nicht der Gesellschaft ein gemeinsamer Vertreter bekanngegeben worden ist, mit rechtlicher Wirkung gegenüber jedem der Mitberechtigten.“
* **§ 81 GmbHG:**
  * § 81 Satz 1: „Der Erwerb und die Pfandnahme eigener Geschäftsanteile durch die Gesellschaft ist verboten und wirkungslos.“
  * § 81 Satz 2: „Zulässig ist der Erwerb im Exekutionswege zur Hereinbringung eigener Forderungen der Gesellschaft.“
  * § 81 Satz 3: „Auf den unentgeltlichen Erwerb eigener Anteile, auf den Erwerb eigener Anteile im Weg der Gesamtrechtsnachfolge und auf den Erwerb eigener Anteile zur Entschädigung von Minderheitsgesellschaftern sind die entsprechenden, für den Erwerb eigener Aktien geltenden Vorschriften sinngemäß anzuwenden.“
* **Verweisziel des § 81 Satz 3 (AktG, Gesetzesnummer `10002070`, `NOR40167747`):**
  * § 65 Abs 1 Satz 1 AktG: „Die Gesellschaft darf eigene Aktien nur erwerben,“
  * § 65 Abs 1 Z 2 AktG: „wenn der Erwerb unentgeltlich oder in Ausführung einer Einkaufskommission durch ein Kreditinstitut erfolgt;“
  * § 65 Abs 1 Z 3 AktG: „durch Gesamtrechtsnachfolge;“
  * § 65 Abs 1 Z 5 AktG: „zur Entschädigung von Minderheitsaktionären, soweit dies gesetzlich vorgesehen ist;“
  * § 65 Abs 2 Satz 2 AktG: „In den Fällen des Abs. 1 Z 1, 4, 5, 7 und 8 ist der Erwerb ferner nur zulässig, wenn die Gesellschaft den Abzug vom Nennkapital und die Bildung der Rücklage gemäß § 229 Abs. 1a UGB vornehmen kann, ohne daß das Nettoaktivvermögen das Grundkapital und eine nach Gesetz oder Satzung gebundene Rücklage unterschreitet.“
  * § 65 Abs 2 Satz 3 AktG: „In den Fällen des Abs. 1 Z 1, 2, 4, 5, 7 und 8 ist der Erwerb überdies nur zulässig, wenn auf die Aktien der Ausgabebetrag voll geleistet ist.“
  * § 65 Abs 4 Satz 1 AktG: „Die Wirksamkeit des Erwerbs eigener Aktien wird durch einen Verstoß gegen Abs. 1, 1a, 1b oder 2 nicht berührt.“
  * § 65 Abs 4 Satz 2 AktG: „Ein schuldrechtliches Geschäft über den Erwerb eigener Aktien ist rechtsunwirksam, soweit der Erwerb gegen Abs. 1, 1a, 1b oder 2 verstößt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 79 (10 Treffer), § 80 (1 Treffer), § 81 (5 Treffer). Alle Treffer sind gelesen. Vier Rechtssätze zu § 79 sind zum früheren § 79 Abs 5 ergangen (frühere Fassung). § 65 AktG ist nicht eigens abgefragt. VwGH und VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 79, OGH **RS0135239** (`ECLI:AT:OGH0002:2024:RS0135239`, 6Ob224/23v; 2024-11-06): »Stimmen sämtliche Gesellschafter einer konkreten Teilabtretung eines Geschäftsanteils zu oder wirken daran mit, führt das Fehlen einer Teilabtretungen gestattenden Bestimmung im Gesellschaftsvertrag nicht zur Unwirksamkeit dieser Teilabtretung.« Einordnung: Stimmen alle Gesellschafter der konkreten Teilabtretung zu, schadet das Fehlen der Gestattung im Vertrag nicht. Siehe Spannung zur Zustimmung aller Gesellschafter; `teilungZulaessig79` (Sicht der Rechtsprechung).
* § 79, OGH **RS0060383** (`ECLI:AT:OGH0002:1957:RS0060383`, 2Ob493/57; 2Ob343/58; 5Ob63/14x; 2014-04-23): »Ein Notariatsakt unterscheidet sich seinem Inhalt nach von der notariellen Beurkundung dadurch, daß in ihm Rechtserklärungen und Rechtsgeschäfte (§ 52 NO) beurkundet werden, während die Niederschrift die Beurkundung von Tatsachen, welche sich vor dem Notar persönlich und unmittelbar abspielen und von Erklärungen, die in seiner Gegenwart abgegeben werden, zum Gegenstande hat. Wenngleich also der ausdrückliche Gebrauch des Wortes "Notariatsakt" in den §§ 52 f NO nicht vorgeschrieben ist, kann die Beurkundung der Generalversammlung durch den Notar in einer Niederschrift im Sinne des § 76 Abs 1 NO die Errichtung eines Notariatsaktes nicht ersetzen.« Einordnung: Unterschied zwischen Notariatsakt und notarieller Beurkundung (§ 52 NO); betrifft das Notariatsrecht, nicht modelliert.
* § 79, OGH **RS0059504** (`ECLI:AT:OGH0002:1969:RS0059504`, 5Ob337/68; 6Ob342/97f; 6Ob313/99v; 2000-01-20): »Die Übertragung von Geschäftsanteilen oder von Teilen solcher im Gründungsstadium (also vor der Registrierung der Gesellschaft) an andere Gesellschafter ist zumindest dann zulässig, wenn der Gesellschaftsvertrag dies gestattet (§ 79 Abs 1 GmbHG) und wenn die Formvorschrift des § 76 Abs 2 (Notariatsakt) eingehalten wird. Das Wirksamwerden der Abtretung ist in diesem Fall freilich bis zur Eintragung der Gesellschaft aufgeschoben.« Einordnung: Übertragung im Gründungsstadium, wenn der Vertrag sie gestattet und die Form des § 76 Abs 2 gewahrt ist; bestätigt die Gestattung als Voraussetzung (`teilungZulaessig79`, Wortlaut). Das Gründungsstadium selbst ist nicht modelliert.
* § 79, OGH **RS0109197** (`ECLI:AT:OGH0002:1997:RS0109197`, 6Ob342/97f; 6Ob313/99v; 2000-01-20): »Die Abtretung künftig entstehender Geschäftsanteile einer Gesellschaft mit beschränkter Haftung ist schon im Gründungsstadium mit Wirkung frühestens ab Eintragung der Gesellschaft im Firmenbuch möglich. Die Abtretung muß aber in der Satzung erlaubt sein und bedarf der Form eines Notariatsaktes. Eine sofort und vor der Eintragung der Gesellschaft wirksame Abtretung setzt eine einstimmige Satzungsänderung voraus. Ob das eine oder das andere von den Parteien des Abtretungsvertrages beabsichtigt war, ist nach den Regeln über die Vertragsauslegung zu erforschen.« Einordnung: Abtretung künftiger Anteile im Gründungsstadium mit Wirkung frühestens ab der Eintragung; Gründungsstadium nicht modelliert.
* § 79, OGH **RS0106970** (`ECLI:AT:OGH0002:1997:RS0106970`, 6Ob2358/96z; 1997-02-13): »Die dem Gesellschafter einer Gesellschaft mit beschränkter Haftung durch Gesellschaftsvertrag eingeräumte Zustimmung zur Teilung eines Geschäftsanteiles eines verstorbenen Gesellschafters unter seine Erben kann auch formfrei und schlüssig erfolgen.« Einordnung: Die Zustimmung zur Teilung unter Erben kann formfrei und schlüssig erfolgen, obwohl Abs 3 die schriftliche Form verlangt. Siehe Spannung zur Erbteilung; `zustimmungFormgerecht79`.
* § 79, OGH **RS0014564** (`ECLI:AT:OGH0002:1962:RS0014564`, 7Ob52/62; 7Ob598/82; 1983-07-07): »Eine gegen die einjährige Sperrfirst verstoßende, den Formvorschriften jedoch entsprechende Übertragung von Teilen eines Geschäftsanteils kann durch ein späteres, als Zustimmung aufzufassendes Verhalten aller Gesellschafter nachträglich saniert werden.« Einordnung: Ergangen zum früheren § 79 Abs 5 (Sperrfrist bzw Übertragung vor der Eintragung), den die geltende Fassung nicht mehr enthält (frühere Fassung); nicht modelliert.
* § 79, OGH **RS0060377** (`ECLI:AT:OGH0002:1976:RS0060377`, 1Ob530/76 (1Ob531/76); 1976-02-18): »Zur Frage der Teilbarkeit von GmbH - Anteilen ohne diesbezügliche gesellschaftsvertragliche Grundlage.« Einordnung: Der Rechtssatz nennt nur die Frage (Teilbarkeit ohne vertragliche Grundlage), keine Antwort; nicht verwertet.
* § 79, OGH **RS0026442** (`ECLI:AT:OGH0002:1975:RS0026442`, 6Ob57/75; 1975-06-26): »Es fällt als Verletzung einer Standespflicht zur Last, die Parteien bei Errichtung des Notariatsaktes nicht über die Bestimmung des § 79 Abs 5 GmbHG belehrt zu haben. Die Kenntnis dieser Bestimmung und ihrer Bedeutung gehört zum Berufswissen eines Notarsubstituten. Der allfällige Mangel dieses Wissens, mindestens aber die Nichtbeachtung der ihm allenfalls bekannten Bestimmung ist als Verschulden zu vertreten.« Einordnung: Ergangen zum früheren § 79 Abs 5 (Sperrfrist bzw Übertragung vor der Eintragung), den die geltende Fassung nicht mehr enthält (frühere Fassung); nicht modelliert. Betrifft zudem die Standespflicht des Notars.
* § 79, OGH **RS0087357** (`ECLI:AT:OGH0002:1965:RS0087357`, 1Ob190/64; 1965-01-19): »Die Ansicht, vor Eintragung des Gesellschaftsvertrages ins Register (§§ 2, 79 Abs 5) bedürfe es zu einer Anteilsübertragung einer an die notarielle Form gebundenen Änderung des Gesellschaftsvertrages, ist ebenfalls nicht offenbar gesetzwidrig.« Einordnung: Ergangen zum früheren § 79 Abs 5 (Sperrfrist bzw Übertragung vor der Eintragung), den die geltende Fassung nicht mehr enthält (frühere Fassung); nicht modelliert.
* § 79, OGH **RS0060379** (`ECLI:AT:OGH0002:1952:RS0060379`, 2Ob18/52; 1952-04-25): »§ 79 Abs 5 GmbHG ist zwingender Natur.« Einordnung: Ergangen zum früheren § 79 Abs 5 (Sperrfrist bzw Übertragung vor der Eintragung), den die geltende Fassung nicht mehr enthält (frühere Fassung); nicht modelliert.
* § 80, OGH **RS0059781** (`ECLI:AT:OGH0002:1954:RS0059781`, 3Ob570/54; 1954-09-15): »Zulässigkeit eines Gesellschaftsvertrages, wonach die mehreren (Anteilsmitberechtigten) Mitberechtigten Erben zur Nominierung eines gemeinsamen Vertreters verpflichtet werden.« Einordnung: Der Vertrag darf Miterben zur Bestellung eines gemeinsamen Vertreters verpflichten; die Bestellung eines Vertreters ist nicht modelliert (`rechtsausuebung80` rechnet nur die gemeinschaftliche Ausübung).
* § 81, OGH **RS0115150** (`ECLI:AT:OGH0002:2001:RS0115150`, 6Ob5/01f; 6Ob4/01h; 6Ob81/02h; 6Ob132/08t; 17Ob13/21t; 2022-07-12): »Bei der Einbringung eines Betriebes als Sacheinlage in eine neu gegründete Gesellschaft mbH gegen Gewährung von Gesellschaftsanteilen sind die zwingenden Vorschriften über die Sachgründung (§ 6a GmbHG), das Verbot der Einlagenrückgewähr (§ 82 Abs 1 GmbHG) und das Verbot des Erwerbs eigener Geschäftsanteile (§ 81 GmbHG) zu prüfen. Die Einbringung ohne Gegenleistung nach § 19 Abs 2 Z 5 UmgrStG ist keine Sacheinlage. Da die Zuwendung unentgeltlich erfolgt, ist die Einbringung schon deshalb unproblematisch, weil die übertragende Gesellschaft auf Grund ihrer unmittelbaren oder mittelbaren Beteiligung an der übernehmenden Gesellschaft keine Vermögenseinbußen erleidet, wie dies bei der "Down-Stream-Einbringung" der Fall ist. Die Aufgabe des Eigentums am eingebrachten Betrieb wird durch die Erhöhung des Werts der Beteiligung an der übernehmenden Gesellschaft ausgeglichen. Eine Einlagenrückgewähr erfolgt nicht. Den Gläubigern wird weder Haftungsvermögen noch der Schuldner entzogen.« Einordnung: Einbringung eines Betriebes gegen Anteile: Sachgründung, Einlagenrückgewähr und Verbot des Erwerbs eigener Anteile sind zu beachten; Umgründung, nicht modelliert.
* § 81, OGH **RS0112746** (`ECLI:AT:OGH0002:1999:RS0112746`, 6Ob4/99b; 6Ob203/20a; 2020-11-25): »Eine Anteilsübertragung an die Gesellschafter der Muttergesellschaft kommt nur dann in Frage, wenn der Tochtergesellschaft im Wege der Gesamtrechtsnachfolge ein positiver Vermögenswert zukommt (vgl zu diesem Erfordernis die steuerrechtlich maßgebenden Bestimmungen des UmgrStG, das den Begriff "positiver Verkehrswert" als Voraussetzung für die angestrebten Steuererleichterungen in Umgründungsfällen eingeführt hat und dass dabei der Wert der Beteiligung an der Tochtergesellschaft außer Betracht zu bleiben hat.« Einordnung: Anteilsübertragung bei Verschmelzung (positiver Verkehrswert); Umgründung, nicht modelliert.
* § 81, OGH **RS0112744** (`ECLI:AT:OGH0002:1999:RS0112744`, 6Ob4/99b; 6Ob288/99t; 4Ob252/02s; 6Ob235/07p; 6Ob236/07k; 6Ob267/08w; 6Ob226/09t; 6Ob203/20a; 2020-11-25): »1. Wenn bei einer Konzernverschmelzung von Gesellschaften mit beschränkter Haftung von einer übertragenden 100 % Muttergesellschaft auf ihre übernehmende Tochtergesellschaft (Verschmelzung down stream) gemäß § 96 GmbHG, die ohne Erhöhung des Stammkapitals der Tochtergesellschaft durchgeführt werden soll, die Gesellschafter der Muttergesellschaft im gleichen Verhältnis wie bisher Gesellschafter der Tochtergesellschaft werden, ist das Verbot der Einlagenrückgewähr gemäß § 82 Abs 1 GmbHG kein Verschmelzungshindernis; ebenso auch nicht das Verbot nach § 81 GmbHG, dass die Gesellschaft keine eigenen Anteile besitzen darf. Der Erwerb der Geschäftsanteile durch die Gesellschafter der Muttergesellschaft erfolgt ipso iure durch die Verschmelzung. 2. Die Verschmelzung setzt einen positiven Verkehrswert des übertragenen Vermögens der Muttergesellschaft voraus. 3. Die Verschmelzung von einer mit einem höheren Stammkapital ausgestatteten Muttergesellschaft auf eine Tochtergesellschaft mit niedrigerem Stammkapital hat kapitalherabsetzenden Effekt. Zum Schutz der Gläubiger der übertragenden Kapitalgesellschaft ist der Kapitalerhaltungsgrundsatz zu beachten. Die Verschmelzung darf im Firmenbuch nur eingetragen werden, wenn vor der Verschmelzung bei der übertragenden Gesellschaft eine ordentliche Kapitalherabsetzung auf das Ausstattungsniveau der Tochtergesellschaft durchgeführt wurde oder dem Firmenbuchgericht die Befriedigung oder Sicherstellung der Gläubiger in sinngemäßer Anwendung der §§ 54 ff GmbHG nachgewiesen wird. 4. Die fusionsrechtlichen Gläubigerschutzbestimmungen der §§ 226 ff AktG verdrängen die gesetzlichen Regeln über die Kapitalerhaltung nicht.« Einordnung: Down-stream-Verschmelzung nach § 96 GmbHG; Umgründung, nicht modelliert.
* § 81, OGH **RS0129661** (`ECLI:AT:OGH0002:2014:RS0129661`, 6Ob185/13v; 2014-09-17): »Der verbotswidrige Erwerb eigener Anteile ist nach § 81 Satz 1 GmbHG wirkungslos. Diese Nichtigkeitsfolge betrifft sowohl das Verpflichtungs- als auch das Verfügungsgeschäft. Da der durch das GesRÄG 2007 eingefügte Satz 3 dieser Norm nur für Fälle zulässigen Erwerbs die Vorschriften über den Erwerb eigener Aktien für sinngemäß anwendbar erklärt, bleibt es bei der Rechtsfolge des unverändert gebliebenen Satzes 1 der Norm.« Einordnung: Der verbotswidrige Erwerb ist nach Satz 1 wirkungslos (Verpflichtungs- und Verfügungsgeschäft); Satz 3 gilt nur für zulässigen Erwerb. Siehe Spannung zur Wirksamkeit; `verfuegungWirksam81` (Sicht der Rechtsprechung).
* § 81, OGH **RS0129662** (`ECLI:AT:OGH0002:2014:RS0129662`, 6Ob185/13v; 2014-09-17): »In einer Konstellation, die nicht einem Erwerb eigener Anteile nach § 81 GmbHG gleichzuhalten ist, ist eine analoge Anwendung des § 65 Abs 5 AktG (Stimmverbot) nicht geboten.« Einordnung: Keine analoge Anwendung des § 65 Abs 5 AktG (Stimmverbot) außerhalb eines Erwerbs eigener Anteile; Rechte aus eigenen Anteilen sind nicht modelliert.

## Spannungen

### Zustimmung sämtlicher Gesellschafter statt Gestattung im Vertrag
**Art:** Einschränkung

**Wortlaut:** § 79 Abs 1 Satz 1 GmbHG: „Die Teilung eines Geschäftsanteiles ist, den Fall der Vererbung ausgenommen, nur zulässig, wenn im Gesellschaftsvertrage den Gesellschaftern die Abtretung von Teilen eines Geschäftsanteiles gestattet ist.“

**Rechtsprechung:** OGH RS0135239, Entscheidung von 2024: »Stimmen sämtliche Gesellschafter einer konkreten Teilabtretung eines Geschäftsanteils zu oder wirken daran mit, führt das Fehlen einer Teilabtretungen gestattenden Bestimmung im Gesellschaftsvertrag nicht zur Unwirksamkeit dieser Teilabtretung.«

**Modell:** Nach dem Wortlaut ist die Gestattung im Vertrag eine notwendige Bedingung (‚nur zulässig, wenn‘): ohne sie `ausgeschlossen`. Nach der Rechtsprechung genügt statt ihrer die Zustimmung aller Gesellschafter (eine Wertung). `teilungZulaessig79` rechnet beide Sichten, `gestattung79_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Formfreie Zustimmung zur Teilung unter Erben
**Art:** Einschränkung

**Wortlaut:** § 79 Abs 3 GmbHG: „Die Zustimmung der Gesellschaft bedarf der schriftlichen Form; sie muß die Person des Erwerbers und den Betrag der Stammeinlage bezeichnen, der von dem Erwerber übernommen wird.“

**Rechtsprechung:** OGH RS0106970, Entscheidung von 1997: »Die dem Gesellschafter einer Gesellschaft mit beschränkter Haftung durch Gesellschaftsvertrag eingeräumte Zustimmung zur Teilung eines Geschäftsanteiles eines verstorbenen Gesellschafters unter seine Erben kann auch formfrei und schlüssig erfolgen.«

**Modell:** Nach dem Wortlaut gilt die Schriftform für jede vorbehaltene Zustimmung, auch für die nach Abs 2; nach der Rechtsprechung genügt bei der Teilung unter Erben jede Form. `zustimmungFormgerecht79` rechnet beide Sichten, `erbteilung79_wortlaut_und_rechtsprechung` zeigt den Unterschied; bei der Teilabtretung unter Lebenden bleibt die Schriftform in beiden.

### Wirkungslosigkeit des verbotswidrigen Erwerbs auch in den Fällen des Satzes 3
**Art:** Ergänzung

**Wortlaut:** § 81 Satz 3 GmbHG: „Auf den unentgeltlichen Erwerb eigener Anteile, auf den Erwerb eigener Anteile im Weg der Gesamtrechtsnachfolge und auf den Erwerb eigener Anteile zur Entschädigung von Minderheitsgesellschaftern sind die entsprechenden, für den Erwerb eigener Aktien geltenden Vorschriften sinngemäß anzuwenden.“

**Rechtsprechung:** OGH RS0129661, Entscheidung von 2014: »Da der durch das GesRÄG 2007 eingefügte Satz 3 dieser Norm nur für Fälle zulässigen Erwerbs die Vorschriften über den Erwerb eigener Aktien für sinngemäß anwendbar erklärt, bleibt es bei der Rechtsfolge des unverändert gebliebenen Satzes 1 der Norm.«

**Modell:** Ob ‚die entsprechenden … Vorschriften‘ auch § 65 Abs 4 AktG umfassen (Wirksamkeit trotz Verstoß), sagt der Text nicht. `verfuegungWirksam81` gibt nach dem Wortlaut `offen`, wenn die beiden Lesarten (`Lesart81`) auseinandergehen, nach der Rechtsprechung die Lesart des Satzes 1 (`ausgeschlossen`); `wirksamkeit81_wortlaut_und_rechtsprechung` zeigt den Unterschied am unentgeltlichen Erwerb nicht voll eingezahlter Anteile.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚die entsprechenden … Vorschriften‘ (§ 81 Satz 3):** Das Modell wendet § 65 Abs 1 Z 2, 3 und 5 und Abs 2 Satz 2 und 3 AktG an, je nach den dort genannten Fällen (Z 3 ohne weitere Bedingung, Z 2 mit voller Einzahlung, Z 5 mit Rücklage und voller Einzahlung). Die Zehn-Prozent-Grenze des Abs 2 Satz 1 nennt Z 2, 3 und 5 nicht; die Berichtspflicht (Abs 3) und die Rechte aus eigenen Anteilen (Abs 5) sind nicht gerechnet. Die ‚Einkaufskommission durch ein Kreditinstitut‘ (Z 2) passt nicht auf Geschäftsanteile und ist nicht gerechnet.
* **Rücklage nach § 65 Abs 2 Satz 2 AktG (sinngemäß):** Das Modell liest die Bedingung mit den Bausteinen von `UGB.EigenkapitalGuV` als: Nettoaktivvermögen vor dem Erwerb mindestens Stammkapital, gebundene Rücklagen, Anschaffungskosten und Nebenkosten (`ruecklageBildbar81`, `belastung81_wie_229`). ‚gesetzlich vorgesehen‘ (Z 5) ist eine Wertung.
* **Mindesteinzahlung je Teil (§ 79 Abs 4):** Wie die Einzahlung auf den ganzen Anteil auf die Teile entfällt, sagt der Text nicht; das Modell nimmt die Einzahlung je Teil als Eingabe und rechnet die Teile als Bareinlagen (`teileGenuegen79`).
* **Schriftform bei der Erbteilung (§ 79 Abs 2 und 3):** Nach dem Wortlaut gilt Abs 3 für jede Zustimmung der Gesellschaft, also auch für die nach Abs 2 (siehe Spannung).
* **Gemeinsamer Vertreter (§ 80 Abs 2):** Ist ein gemeinsamer Vertreter bekanntgegeben, sagt Abs 2 nicht, gegenüber wem die Rechtshandlung wirkt (‚nicht geregelt‘, `rechtshandlungGegenueberJedem80`). ‚bekanngegeben‘ steht so im RIS.
* **‚nur gemeinschaftlich‘ (§ 80 Abs 1 Satz 1):** Das Modell rechnet die Mitwirkung aller als notwendige Bedingung; wie die Mitberechtigten sich untereinander einigen, sagt der Text nicht.

## Befunde

Das Modul `Teilung79` bildet §§ 79 bis 81 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Zulässigkeit der Teilung (`teilung79_beispiele`, `ohne_gestattung79`):** Für alle Teilungen unter Lebenden ist die Teilung ohne Gestattung nach dem Wortlaut `ausgeschlossen`. Beim Vorbehalt für Nichtgesellschafter braucht es an einen Gesellschafter keine Zustimmung, beim Vorbehalt für Teile überhaupt schon; eine Zustimmung ohne Schriftform, ohne Erwerber oder ohne Betrag schließt aus.
* **Spannungen (`gestattung79_wortlaut_und_rechtsprechung`, `erbteilung79_wortlaut_und_rechtsprechung`, `wirksamkeit81_wortlaut_und_rechtsprechung`):** siehe dort.
* **Mindestbeträge je Teil (`teile79_grenze`):** Teile zu 230 und 70 Euro genügen, 230,01 und 69,99 Euro nicht; bei einem Viertel eingezahlt genügen je 125 Euro auf 500 Euro, 124,99 Euro nicht; 70 Euro auf 280 Euro genügen, 69,99 Euro auf 279,99 Euro nicht.
* **Abgleich mit `GmbHG.Gruendung` (`teil79_wie_gruendung`):** Für alle Beträge verletzt ein Teil die Mindestbeträge genau dann, wenn `Gruendung.stammeinlagenOk` oder `Gruendung.einzahlungEinlageOk` ihn als Bareinlage zurückweist.
* **Verweis auf § 78 (`teilung79_mit_78`):** Der Erwerber eines Teils haftet für Rückstände (`Geschaeftsanteile75.haftungErwerber78`), die Ansprüche gegen den Rechtsvorgänger bestehen bis zum Ende der fünf Jahre (`Geschaeftsanteile75.anspruchGegenRechtsvorgaenger78`).
* **Mitberechtigte (`mitberechtigte80_beispiele`):** Drei Mitberechtigte: alle drei üben gemeinsam aus, zwei allein `ausgeschlossen`; Restschuld zur ungeteilten Hand wie § 10 Abs 4 (`Anmeldung9.restschuld10`); ohne gemeinsamen Vertreter wirkt die Rechtshandlung gegenüber jedem.
* **Abgleich mit `GmbHG.GruendungAllaussagen` (`mitberechtigte80_und_gruendung`):** `GruendungAllaussagen.tauglich_folgerungen` beschränkt die Zahl der Stammeinlagen, nicht die der Personen; mit 72 Mitberechtigten je Anteil stehen hinter dem tauglichen `Gruendung.beispielVertrag` 144 Personen. Kein Widerspruch, der Satz nennt diese Annahme selbst.
* **Erwerb eigener Anteile (`erwerb81_beispiele`, `verbot81_allgemein`, `ruecklage81_grenze`):** Für alle Eingaben sind Pfandnahme und anderer Erwerb unzulässig und wirkungslos. Exekution und Gesamtrechtsnachfolge zulässig ohne weitere Bedingung; unentgeltlich nur voll eingezahlt; Entschädigung nur, soweit gesetzlich vorgesehen, voll eingezahlt und mit bildbarer Rücklage: bei 15 000 Euro Nettoaktivvermögen ja, bei 14 999,99 Euro nicht.
* **Abgleich mit `UGB.EigenkapitalGuV` (`belastung81_wie_229`):** Für alle eigenen Anteile belasten Unterschiedsbetrag und neue gebundene Rücklage das freie Eigenkapital genau mit den Anschaffungskosten; Abzug vom Nennkapital und gebundene Rücklage heben sich auf.
* **§ 81 und § 76 Abs 3 (`pfand81_und_76`):** Der Gesellschafter darf ohne Vinkulierung verpfänden, aber nicht an die Gesellschaft.
* **Abgleich mit `FlexKapGG.Anteile`:** Das Modul bildet weder die Teilung (§ 14 FlexKapGG, abweichend von § 79 Abs 1) noch die eigenen Anteile (§§ 15 bis 18 FlexKapGG) ab; ein Abgleichssatz ist nicht möglich.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Rechtsfolge gegeben = `besteht`, ausdrücklich ausgeschlossen (‚verboten‘, ‚wirkungslos‘, ‚nur‘, ‚bedarf‘, ‚muß‘ nicht erfüllt) = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘. ‚nur zulässig, wenn‘, ‚nur gemeinschaftlich‘ und ‚bedarf‘ sind notwendige Bedingungen (`notwendigeBedingung`); die Erlaubnis des § 65 Abs 1 AktG (‚darf … erwerben‘) und ‚zulässig‘ (§ 81 Satz 2) sind Befugnisse.
* Beträge stehen in Cent. Die Stammeinlage eines Teils gilt als bar zu leisten. Die Zustimmung aller Gesellschafter (RS0135239) und ‚gesetzlich vorgesehen‘ (§ 65 Abs 1 Z 5 AktG) sind Wertungen ohne Voreinstellung.
* Der Erwerb ‚zur Entschädigung von Minderheitsgesellschaftern‘ entspricht § 65 Abs 1 Z 5 AktG (Minderheitsaktionäre).

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `musterTeilung79` und `musterErwerb81`, Verzeichnis `~/scratch/mut/gmbhg/Teilung79`): 90 Mutanten, 73 gültig, 67 getötet, 6 überlebt, 17 ungültig (Fehler in einer Definition). Danach ist `teilVerletztMindestbetraege79` als eigene Definition herausgezogen (vorher stand der Ausdruck in `teileGenuegen79` und wörtlich in `teil79_wie_gruendung`) und `ruecklage81_grenze` um zwei Fälle ergänzt.

* **Nachlauf (`-j 1`, `--def teilVerletztMindestbetraege79 --def ruecklageBildbar81 --def teileGenuegen79`, `~/scratch/mut/gmbhg/Teilung79-nach`):** 29 Mutanten, 27 gültig, 27 getötet, 0 überlebt, 2 ungültig. Damit sind die vier Überlebenden des ersten Laufs in `teileGenuegen79` (Sacheinlage 1 statt 0, `true` statt `false` im unbelesenen Feld; jetzt von `teil79_wie_gruendung` getötet) und `ruecklageBildbar81` (`≤` statt `<` in beiden Vergleichen; jetzt von `ruecklage81_grenze` getötet) erledigt.
* **Überlebende (2), gleichwertig:** In `teilungZulaessig79` sind die Argumente von `Wertung.oder` vertauscht (kommutativ, `Grundlagen.Wertung`) und die von `kombiniere` (symmetrisch definiert: `ausgeschlossen` vor `offen` vor ‚nicht geregelt‘).
* **Sätze ohne brechenden Mutanten:** `ohne_gestattung79` bricht ein Handmutant (Kopie unter `~/scratch/gmbhg/tmp-Teilung79/hand`: `teilungZulaessig79` ohne notwendige Bedingung der Gestattung nach dem Wortlaut; bricht auch `teilung79_beispiele` und `gestattung79_wortlaut_und_rechtsprechung`). `teilung79_mit_78` und `belastung81_wie_229` sprechen nur über Definitionen anderer Module (`GmbHG.Geschaeftsanteile75`, `UGB.EigenkapitalGuV`) und sind Abgleichssätze; Mutanten dieses Moduls können sie nicht brechen.
* **Definitionen ohne gültigen Werkzeug-Mutanten und ohne Killer:** keine.

## Nicht modelliert

Nicht abgebildet sind das Gründungsstadium (RS0059504, RS0109197), der frühere § 79 Abs 5 (RS0014564, RS0026442, RS0087357, RS0060379), die Bestellung eines gemeinsamen Vertreters (RS0059781), die Umgründungen (RS0115150, RS0112746, RS0112744), die Rechte aus eigenen Anteilen (§ 65 Abs 5 AktG, RS0129662), die Berichtspflicht (§ 65 Abs 3 AktG) und das schuldrechtliche Geschäft (§ 65 Abs 4 Satz 2 AktG).

Alle Stellen der §§ 79 bis 81 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79 bis 81 GmbHG, OGH RS0135239, RS0106970, RS0129661 | `ohne_gestattung79`, `gestattung79_wortlaut_und_rechtsprechung`, `erbteilung79_wortlaut_und_rechtsprechung`, `teil79_wie_gruendung`, `verbot81_allgemein`, `wirksamkeit81_wortlaut_und_rechtsprechung`

namespace AustrianLawLean.GmbHG.Teilung79

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung kombiniere)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Teilung von Geschäftsanteilen (§ 79) -/

/-- Welche Sicht gerechnet wird (keine Voreinstellung). -/
inductive Sicht79 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Der Vorbehalt der Zustimmung der Gesellschaft zur Abtretung von Teilen (§ 79 Abs 1 Satz 2). -/
inductive Vorbehalt79 where
  /-- Kein Vorbehalt. -/
  | keiner
  /-- Zustimmung zur Abtretung von Teilen überhaupt. -/
  | teileUeberhaupt
  /-- Zustimmung nur zur Abtretung an Personen, die der Gesellschaft nicht schon als Gesellschafter angehören. -/
  | nurAnNichtgesellschafter
  deriving DecidableEq, Repr

/-- Die Zustimmung der Gesellschaft (§ 79 Abs 3; Tatsachen ohne Voreinstellung). -/
structure Zustimmung79 where
  /-- Schriftlich erteilt. -/
  schriftlich : Bool
  /-- Sie bezeichnet die Person des Erwerbers. -/
  erwerberBezeichnet : Bool
  /-- Sie bezeichnet den Betrag der Stammeinlage, den der Erwerber übernimmt. -/
  betragBezeichnet : Bool
  deriving DecidableEq, Repr

/-- **§ 79 Abs 3:** Genügt die Zustimmung der Form? Sie ‚bedarf der schriftlichen Form‘ und ‚muß‘ den Erwerber und den Betrag der übernommenen Stammeinlage bezeichnen: notwendige Bedingungen, als Wertung `ja` nur mit allen dreien. Sicht der Rechtsprechung bei der Teilung unter Erben (Abs 2): Die Zustimmung kann auch formfrei und schlüssig erfolgen (OGH RS0106970, siehe Spannungen): `ja`.
    * @key 10001720/p79/abs3 -/
def zustimmungFormgerecht79 (s : Sicht79) (teilungUnterErben : Bool) (z : Zustimmung79) : Wertung :=
  if s = .rechtsprechung && teilungUnterErben then .ja
  else Wertung.ofBool (z.schriftlich && z.erwerberBezeichnet && z.betragBezeichnet)

/-- Die Tatsachen einer Teilung (§ 79 Abs 1 bis 3; Pflichtfelder ohne Voreinstellung). -/
structure Teilung79 where
  /-- Die Teilung geschieht im Fall der Vererbung (unter den Erben eines verstorbenen Gesellschafters). -/
  vererbung : Bool
  /-- Der Gesellschaftsvertrag gestattet den Gesellschaftern die Abtretung von Teilen (Abs 1 Satz 1). -/
  abtretungVonTeilenGestattet : Bool
  /-- Der Vorbehalt der Zustimmung zur Abtretung von Teilen (Abs 1 Satz 2). -/
  vorbehalt : Vorbehalt79
  /-- Der Vertrag behält die Zustimmung zur Teilung unter den Erben vor (Abs 2). -/
  zustimmungZurErbteilungVorbehalten : Bool
  /-- Der Erwerber gehört der Gesellschaft schon als Gesellschafter an. -/
  erwerberIstGesellschafter : Bool
  /-- Die Zustimmung der Gesellschaft, `none`: nicht erteilt. -/
  zustimmung : Option Zustimmung79
  /-- Wertung: Sämtliche Gesellschafter stimmen der konkreten Teilabtretung zu oder wirken an ihr mit (OGH RS0135239). -/
  saemtlicheGesellschafterZugestimmt : Wertung
  deriving DecidableEq, Repr

/-- **§ 79 Abs 1 Satz 2 und Abs 2:** Ist die Zustimmung der Gesellschaft nach dem Vertrag nötig? Bei der Vererbung, wenn die Zustimmung zur Erbteilung vorbehalten ist (Abs 2); sonst nach dem Vorbehalt des Abs 1 Satz 2: zu Teilen überhaupt immer, zur Abtretung an Nichtgesellschafter nur, wenn der Erwerber kein Gesellschafter ist.
    * @key 10001720/p79/abs1/satz2
    * @key 10001720/p79/abs2 -/
def zustimmungNoetig79 (t : Teilung79) : Bool :=
  if t.vererbung then t.zustimmungZurErbteilungVorbehalten
  else match t.vorbehalt with
    | .keiner => false
    | .teileUeberhaupt => true
    | .nurAnNichtgesellschafter => !t.erwerberIstGesellschafter

/-- **§ 79 Abs 1 bis 3:** Ist die Teilung zulässig? Außer bei der Vererbung ‚nur zulässig, wenn‘ der Vertrag die Abtretung von Teilen gestattet: notwendige Bedingung (Sicht der Rechtsprechung: oder sämtliche Gesellschafter stimmen der konkreten Teilabtretung zu, OGH RS0135239, siehe Spannungen). Ist die Zustimmung der Gesellschaft vorbehalten (`zustimmungNoetig79`), ist sie mit der Form des Abs 3 (`zustimmungFormgerecht79`) eine weitere notwendige Bedingung. Zusammengeführt mit `kombiniere`: eine fehlende Bedingung `ausgeschlossen`, offene `offen`, sonst ‚nicht geregelt‘ (erfüllte notwendige Bedingungen geben noch keine Befugnis; die Mindestbeträge stehen in `teileGenuegen79`).
    * @key 10001720/p79/abs1/satz1
    * @key 10001720/p79/abs1/satz2
    * @key 10001720/p79/abs2
    * @key 10001720/p79/abs3 -/
def teilungZulaessig79 (s : Sicht79) (t : Teilung79) : Ausgang :=
  let gestattet : Ausgang :=
    if t.vererbung then .nichtGeregelt
    else match s with
      | .wortlaut => notwendigeBedingung (Wertung.ofBool t.abtretungVonTeilenGestattet)
      | .rechtsprechung => notwendigeBedingung (Wertung.oder (Wertung.ofBool t.abtretungVonTeilenGestattet) t.saemtlicheGesellschafterZugestimmt)
  let zustimmung : Ausgang :=
    if zustimmungNoetig79 t then
      match t.zustimmung with
      | none => .ausgeschlossen
      | some z => notwendigeBedingung (zustimmungFormgerecht79 s t.vererbung z)
    else .nichtGeregelt
  kombiniere gestattet zustimmung

/-- Ein Teil nach der Teilung (Beträge in Cent; die Stammeinlage gilt als bar zu leisten). -/
structure Teil79 where
  /-- Die Stammeinlage des Teils. -/
  stammeinlage : Nat
  /-- Darauf eingezahlt. -/
  eingezahlt : Nat
  deriving DecidableEq, Repr

/-- **§ 79 Abs 4 (ein Teil):** Verletzt ein Teil den Mindestbetrag einer Stammeinlage (§ 6 Abs 1: 70 Euro, `Gesellschaftsvertrag4.mindestStammeinlage6`) oder die Mindesteinzahlung (§ 10 Abs 1: `Anmeldung9.bareinzahlungGenuegt10`, der Teil als Bareinlage)?
    * @key 10001720/p79/abs4 -/
def teilVerletztMindestbetraege79 (p : Teil79) : Bool :=
  p.stammeinlage < Gesellschaftsvertrag4.mindestStammeinlage6 ||
    !Anmeldung9.bareinzahlungGenuegt10 ⟨p.stammeinlage, 0, p.eingezahlt, false⟩

/-- **§ 79 Abs 4:** Die Vorschriften über den Mindestbetrag einer Stammeinlage (§ 6 Abs 1: 70 Euro, `Gesellschaftsvertrag4.mindestStammeinlage6`) und über die Mindesteinzahlung (§ 10 Abs 1: `Anmeldung9.bareinzahlungGenuegt10`) gelten auch bei der Teilung: Liegt ein Teil unter 70 Euro oder ist auf ihn weniger als die Mindesteinzahlung eingezahlt, `ausgeschlossen`; sonst ‚nicht geregelt‘. Weniger als zwei Teile, Teile, deren Stammeinlagen oder Einzahlungen nicht die des ganzen Anteils ergeben, oder ein Teil mit mehr eingezahlt als seine Stammeinlage: `none`. Die Anwendung des § 78 zeigt `teilung79_mit_78`.
    * @key 10001720/p79/abs4 -/
def teileGenuegen79 (stammeinlage eingezahlt : Nat) (teile : List Teil79) : Option Ausgang :=
  if teile.length < 2 ∨ (teile.map (·.stammeinlage)).foldr (· + ·) 0 ≠ stammeinlage ∨
      (teile.map (·.eingezahlt)).foldr (· + ·) 0 ≠ eingezahlt ∨ teile.any (fun p => p.stammeinlage < p.eingezahlt) then none
  else if teile.any teilVerletztMindestbetraege79 then some .ausgeschlossen
  else some .nichtGeregelt

/-! ## Mitberechtigte (§ 80) -/

/-- **§ 80 Abs 1 Satz 1:** Mehrere Mitberechtigte ‚können … ihre Rechte daraus nur gemeinschaftlich ausüben‘: notwendige Bedingung, dass alle mitwirken (sonst `ausgeschlossen`, mit allen ‚nicht geregelt‘). Weniger als zwei Mitberechtigte (keine ‚mehreren‘), niemand übt aus oder mehr Ausübende als Mitberechtigte: `none`.
    * @key 10001720/p80/abs1/satz1 -/
def rechtsausuebung80 (mitberechtigte ausuebende : Nat) : Option Ausgang :=
  if mitberechtigte < 2 ∨ ausuebende = 0 ∨ mitberechtigte < ausuebende then none
  else some (notwendigeBedingung (Wertung.ofBool (ausuebende = mitberechtigte)))

/-- **§ 80 Abs 1 Satz 2:** Für Leistungen auf den Geschäftsanteil haften die Mitberechtigten ‚zur ungeteilten Hand‘: Was die Gesellschaft von jedem noch verlangen kann, ist die Leistung abzüglich dessen, was alle zusammen geleistet haben (wie § 10 Abs 4: `Anmeldung9.restschuld10`). Je Mitberechtigtem ein Eintrag in `geleistet`; weniger als zwei Mitberechtigte, eine andere Zahl von Einträgen oder mehr geleistet als geschuldet: `none`.
    * @key 10001720/p80/abs1/satz2 -/
def restschuld80 (mitberechtigte leistung : Nat) (geleistet : List Nat) : Option Nat :=
  if mitberechtigte < 2 ∨ geleistet.length ≠ mitberechtigte then none
  else Anmeldung9.restschuld10 leistung geleistet

/-- **§ 80 Abs 2:** Rechtshandlungen der Gesellschaft gegenüber dem Inhaber geschehen, ‚wenn nicht der Gesellschaft ein gemeinsamer Vertreter bekanngegeben worden ist, mit rechtlicher Wirkung gegenüber jedem der Mitberechtigten‘: Wirkung gegenüber jedem `besteht`; ist ein gemeinsamer Vertreter bekanntgegeben, sagt Abs 2 nichts (‚nicht geregelt‘). Weniger als zwei Mitberechtigte: `none`.
    * @key 10001720/p80/abs2 -/
def rechtshandlungGegenueberJedem80 (mitberechtigte : Nat) (gemeinsamerVertreterBekanntgegeben : Bool) : Option Ausgang :=
  if mitberechtigte < 2 then none
  else some (if gemeinsamerVertreterBekanntgegeben then .nichtGeregelt else .besteht)

/-- **§ 80 Abs 1 Satz 1 (Zahl der Personen):** Wie viele Personen hinter den Geschäftsanteilen stehen, wenn an den Anteilen je so viele Personen mitberechtigt sind (ein Eintrag je Anteil). Ein Anteil ohne Berechtigten ist unmöglich: `none`.
    * @key 10001720/p80/abs1/satz1 -/
def personen80 (berechtigteJeAnteil : List Nat) : Option Nat :=
  if berechtigteJeAnteil.any (· = 0) then none else some (berechtigteJeAnteil.foldr (· + ·) 0)

/-! ## Eigene Geschäftsanteile (§ 81) -/

/-- Wie die Gesellschaft eigene Geschäftsanteile erwirbt oder nimmt (§ 81). -/
inductive Erwerbsart81 where
  /-- Satz 1: Erwerb, der unter keinen der folgenden Fälle fällt. -/
  | andererErwerb
  /-- Satz 1: Pfandnahme. -/
  | pfandnahme
  /-- Satz 2: im Exekutionswege zur Hereinbringung eigener Forderungen. -/
  | exekution
  /-- Satz 3 mit § 65 Abs 1 Z 2 AktG: unentgeltlich. -/
  | unentgeltlich
  /-- Satz 3 mit § 65 Abs 1 Z 3 AktG: im Weg der Gesamtrechtsnachfolge. -/
  | gesamtrechtsnachfolge
  /-- Satz 3 mit § 65 Abs 1 Z 5 AktG: zur Entschädigung von Minderheitsgesellschaftern. -/
  | entschaedigungVonMinderheitsgesellschaftern
  deriving DecidableEq, Repr

/-- Der Erwerb eigener Anteile (Tatsachen und eine Wertung ohne Voreinstellung, Beträge in Cent). -/
structure Erwerb81 where
  /-- Die Art des Erwerbs. -/
  art : Erwerbsart81
  /-- Auf die erworbenen Anteile ist die Stammeinlage voll eingezahlt (§ 65 Abs 2 Satz 3 AktG sinngemäß: ‚Ausgabebetrag voll geleistet‘). -/
  vollEingezahlt : Bool
  /-- Wertung: Die Entschädigung durch Erwerb ist ‚gesetzlich vorgesehen‘ (§ 65 Abs 1 Z 5 AktG). -/
  gesetzlichVorgesehen : Wertung
  /-- Das Nettoaktivvermögen vor dem Erwerb. -/
  nettoaktivvermoegen : Nat
  /-- Das Stammkapital. -/
  stammkapital : Nat
  /-- Die nach Gesetz oder Gesellschaftsvertrag gebundenen Rücklagen vor dem Erwerb. -/
  gebundeneRuecklagen : Nat
  /-- Nennbetrag, Anschaffungskosten und Nebenkosten der Anteile (§ 229 Abs 1a UGB, `UGB.EigenkapitalGuV.EigeneAnteile`). -/
  anteile : UGB.EigenkapitalGuV.EigeneAnteile
  deriving DecidableEq, Repr

/-- **§ 81 Satz 3 mit § 65 Abs 2 Satz 2 AktG (sinngemäß, Lesart):** Kann die Gesellschaft den Abzug vom Nennkapital und die Bildung der Rücklage nach § 229 Abs 1a UGB vornehmen, ohne dass das Nettoaktivvermögen das Stammkapital und die gebundenen Rücklagen unterschreitet? Gerechnet mit den Bausteinen von `UGB.EigenkapitalGuV`: Das Nettoaktivvermögen nach dem Erwerb (abzüglich Anschaffungskosten und Nebenkosten, `UGB.EigenkapitalGuV.EigeneAnteile.aufwand`) muss mindestens das um den Abzug verminderte Stammkapital (`UGB.EigenkapitalGuV.EigeneAnteile.abzugVomNennkapital`) plus die gebundenen Rücklagen samt der neuen (`UGB.EigenkapitalGuV.EigeneAnteile.gebundeneRuecklage`) erreichen. Ein Nennbetrag über dem Stammkapital oder Anschaffungskosten unter dem Nennbetrag (nicht gerechnet): `none`.
    * @key 10001720/p81/t1/satz3 -/
def ruecklageBildbar81 (e : Erwerb81) : Option Bool :=
  let a := e.anteile
  if e.stammkapital < a.nennbetrag ∨ a.anschaffungskosten < a.nennbetrag then none
  else some (decide (e.stammkapital - a.abzugVomNennkapital false + (e.gebundeneRuecklagen + a.gebundeneRuecklage false) +
      a.anschaffungskosten + a.aufwand 0 ≤ e.nettoaktivvermoegen))

/-- **§ 81 Satz 1 bis 3:** Ist der Erwerb (die Pfandnahme) zulässig? Satz 1: Erwerb und Pfandnahme sind ‚verboten‘ (`ausgeschlossen`). Satz 2: Der Erwerb im Exekutionswege zur Hereinbringung eigener Forderungen ist ‚zulässig‘ (`besteht`). Satz 3 mit § 65 AktG sinngemäß: Gesamtrechtsnachfolge (Abs 1 Z 3, keine weitere Bedingung des Abs 2) `besteht`; unentgeltlicher Erwerb (Z 2) nur, wenn voll eingezahlt (Abs 2 Satz 3), sonst `ausgeschlossen`; Entschädigung von Minderheitsgesellschaftern (Z 5) nur, soweit gesetzlich vorgesehen (Wertung), wenn die Rücklage bildbar ist (Abs 2 Satz 2, `ruecklageBildbar81`) und voll eingezahlt ist (Abs 2 Satz 3); eine feststehend fehlende Bedingung schlägt die offene Wertung. Die Erlaubnis des § 65 Abs 1 AktG (‚darf … erwerben‘) gilt als Befugnis (`besteht`). `none` wie bei `ruecklageBildbar81` (nur bei der Entschädigung gelesen).
    * @key 10001720/p81/t1/satz1
    * @key 10001720/p81/t1/satz2
    * @key 10001720/p81/t1/satz3 -/
def erwerbZulaessig81 (e : Erwerb81) : Option Ausgang :=
  match e.art with
  | .andererErwerb => some .ausgeschlossen
  | .pfandnahme => some .ausgeschlossen
  | .exekution => some .besteht
  | .gesamtrechtsnachfolge => some .besteht
  | .unentgeltlich => some (if e.vollEingezahlt then .besteht else .ausgeschlossen)
  | .entschaedigungVonMinderheitsgesellschaftern =>
      (ruecklageBildbar81 e).map fun r =>
        if !r || !e.vollEingezahlt then .ausgeschlossen
        else match e.gesetzlichVorgesehen with
          | .ja => .besteht
          | .nein => .ausgeschlossen
          | .offen => .offen

/-- Ein Fall des § 81 Satz 3 (unentgeltlich, Gesamtrechtsnachfolge, Entschädigung)?
    * @key 10001720/p81/t1/satz3 -/
def fallDesSatzes3_81 : Erwerbsart81 → Bool
  | .unentgeltlich | .gesamtrechtsnachfolge | .entschaedigungVonMinderheitsgesellschaftern => true
  | _ => false

/-- Die Lesart der Rechtsfolge, wenn ein Erwerb nach Satz 3 die Bedingungen des § 65 AktG verfehlt: Wirksamkeit nicht berührt (§ 65 Abs 4 Satz 1 AktG sinngemäß) oder wirkungslos (Satz 1 des § 81; OGH RS0129661). -/
inductive Lesart81 where
  | aktg65Abs4
  | satz1
  deriving DecidableEq, Repr

/-- **§ 81 Satz 1 und 3 (eine Lesart):** Ist der Erwerb als Verfügung wirksam? Ein zulässiger Erwerb `besteht`; Pfandnahme und anderer Erwerb sind ‚wirkungslos‘ (`ausgeschlossen`). Verfehlt ein Fall des Satzes 3 die Bedingungen des § 65 AktG: nach der Lesart `Lesart81.aktg65Abs4` ist die Wirksamkeit nicht berührt (`besteht`; das schuldrechtliche Geschäft ist nach § 65 Abs 4 Satz 2 AktG unwirksam, nicht gerechnet), nach `Lesart81.satz1` wie die Zulässigkeit. `none` wie bei `erwerbZulaessig81`.
    * @key 10001720/p81/t1/satz1
    * @key 10001720/p81/t1/satz3 -/
def verfuegungWirksamNach81 (l : Lesart81) (e : Erwerb81) : Option Ausgang :=
  (erwerbZulaessig81 e).map fun z =>
    if fallDesSatzes3_81 e.art && l = .aktg65Abs4 then .besteht else z

/-- Welche Sicht gerechnet wird (keine Voreinstellung). -/
inductive Sicht81 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 81 Satz 1 und 3:** Ist der Erwerb als Verfügung wirksam? Nach dem Wortlaut ist offen, ob ‚die entsprechenden … Vorschriften‘ auch § 65 Abs 4 AktG umfassen: beide Lesarten, bei Abweichung `offen`. Nach OGH RS0129661 gilt der Verweis des Satzes 3 nur für den zulässigen Erwerb, sonst bleibt es bei Satz 1 (»bleibt es bei der Rechtsfolge des unverändert gebliebenen Satzes 1 der Norm«): Lesart `Lesart81.satz1` (siehe Spannungen).
    * @key 10001720/p81/t1/satz1
    * @key 10001720/p81/t1/satz3 -/
def verfuegungWirksam81 (s : Sicht81) (e : Erwerb81) : Option Ausgang :=
  match s with
  | .rechtsprechung => verfuegungWirksamNach81 .satz1 e
  | .wortlaut =>
      match verfuegungWirksamNach81 .aktg65Abs4 e, verfuegungWirksamNach81 .satz1 e with
      | some a, some b => some (if a = b then a else .offen)
      | _, _ => none

/-! ## Sätze: § 79 -/

/-- Eine Teilabtretung an einen Nichtgesellschafter: Vertrag gestattet sie und behält die Zustimmung für Nichtgesellschafter vor; schriftliche Zustimmung mit allen Angaben.
    * Beispieldaten, keine Stelle des Gesetzes. -/
def musterTeilung79 : Teilung79 :=
  { vererbung := false, abtretungVonTeilenGestattet := true, vorbehalt := .nurAnNichtgesellschafter,
    zustimmungZurErbteilungVorbehalten := false, erwerberIstGesellschafter := false,
    zustimmung := some ⟨true, true, true⟩, saemtlicheGesellschafterZugestimmt := .nein }

/-- § 79 Abs 1 bis 3: Mit Gestattung und formgerechter Zustimmung ‚nicht geregelt‘ (nichts steht entgegen); ohne Gestattung `ausgeschlossen`; ohne Zustimmung oder ohne Schriftform oder ohne Angabe des Betrags `ausgeschlossen`; an einen Gesellschafter braucht es beim Vorbehalt für Nichtgesellschafter keine Zustimmung, beim Vorbehalt für Teile überhaupt schon; ohne Vorbehalt keine. Vererbung ohne Gestattung ‚nicht geregelt‘, mit vorbehaltener Zustimmung ohne Zustimmung `ausgeschlossen`. -/
theorem teilung79_beispiele :
    teilungZulaessig79 .wortlaut musterTeilung79 = .nichtGeregelt ∧
    teilungZulaessig79 .wortlaut { musterTeilung79 with abtretungVonTeilenGestattet := false } = .ausgeschlossen ∧
    teilungZulaessig79 .wortlaut { musterTeilung79 with zustimmung := none } = .ausgeschlossen ∧
    teilungZulaessig79 .wortlaut { musterTeilung79 with zustimmung := some ⟨false, true, true⟩ } = .ausgeschlossen ∧
    teilungZulaessig79 .wortlaut { musterTeilung79 with zustimmung := some ⟨true, false, true⟩ } = .ausgeschlossen ∧
    teilungZulaessig79 .wortlaut { musterTeilung79 with zustimmung := some ⟨true, true, false⟩ } = .ausgeschlossen ∧
    teilungZulaessig79 .wortlaut { musterTeilung79 with zustimmung := none, erwerberIstGesellschafter := true } = .nichtGeregelt ∧
    teilungZulaessig79 .wortlaut { musterTeilung79 with zustimmung := none, erwerberIstGesellschafter := true, vorbehalt := .teileUeberhaupt } = .ausgeschlossen ∧
    teilungZulaessig79 .wortlaut { musterTeilung79 with zustimmung := none, vorbehalt := .keiner } = .nichtGeregelt ∧
    teilungZulaessig79 .wortlaut { musterTeilung79 with vererbung := true, abtretungVonTeilenGestattet := false, zustimmung := none } = .nichtGeregelt ∧
    teilungZulaessig79 .wortlaut { musterTeilung79 with vererbung := true, zustimmungZurErbteilungVorbehalten := true, zustimmung := none } = .ausgeschlossen := by decide

/-- **§ 79 Abs 1 Satz 1 und Zustimmung aller Gesellschafter (Spannung, RS0135239):** Ohne Gestattung im Vertrag, aber mit Zustimmung sämtlicher Gesellschafter: nach dem Wortlaut `ausgeschlossen`, nach der Rechtsprechung ‚nicht geregelt‘; offen `offen`; ohne Zustimmung aller in beiden `ausgeschlossen`. -/
theorem gestattung79_wortlaut_und_rechtsprechung :
    teilungZulaessig79 .wortlaut { musterTeilung79 with abtretungVonTeilenGestattet := false, saemtlicheGesellschafterZugestimmt := .ja } = .ausgeschlossen ∧
    teilungZulaessig79 .rechtsprechung { musterTeilung79 with abtretungVonTeilenGestattet := false, saemtlicheGesellschafterZugestimmt := .ja } = .nichtGeregelt ∧
    teilungZulaessig79 .rechtsprechung { musterTeilung79 with abtretungVonTeilenGestattet := false, saemtlicheGesellschafterZugestimmt := .offen } = .offen ∧
    teilungZulaessig79 .rechtsprechung { musterTeilung79 with abtretungVonTeilenGestattet := false } = .ausgeschlossen := by decide

/-- **§ 79 Abs 2 und 3 (Spannung, RS0106970):** Teilung unter Erben mit vorbehaltener Zustimmung, die nur mündlich (schlüssig) erteilt ist: nach dem Wortlaut `ausgeschlossen` (Schriftform), nach der Rechtsprechung ‚nicht geregelt‘. Bei der Teilabtretung unter Lebenden bleibt die Schriftform auch nach der Rechtsprechung. -/
theorem erbteilung79_wortlaut_und_rechtsprechung :
    teilungZulaessig79 .wortlaut { musterTeilung79 with vererbung := true, zustimmungZurErbteilungVorbehalten := true, zustimmung := some ⟨false, false, false⟩ } = .ausgeschlossen ∧
    teilungZulaessig79 .rechtsprechung { musterTeilung79 with vererbung := true, zustimmungZurErbteilungVorbehalten := true, zustimmung := some ⟨false, false, false⟩ } = .nichtGeregelt ∧
    teilungZulaessig79 .rechtsprechung { musterTeilung79 with zustimmung := some ⟨false, true, true⟩ } = .ausgeschlossen := by decide

/-- **Satz (§ 79 Abs 1 Satz 1, für alle Teilungen unter Lebenden):** Gestattet der Vertrag die Abtretung von Teilen nicht, ist die Teilung nach dem Wortlaut immer `ausgeschlossen`. -/
theorem ohne_gestattung79 (t : Teilung79) (hv : t.vererbung = false) (hg : t.abtretungVonTeilenGestattet = false) :
    teilungZulaessig79 .wortlaut t = .ausgeschlossen := by
  unfold teilungZulaessig79
  simp only [hv, hg, Bool.false_eq_true, ↓reduceIte]
  cases zustimmungNoetig79 t <;> simp [kombiniere, notwendigeBedingung, Wertung.ofBool]

/-- **Grenze (§ 79 Abs 4):** Anteil von 300 Euro, voll eingezahlt: Teile zu 230 und 70 Euro genügen, 230,01 und 69,99 Euro nicht. Anteil von 1 000 Euro, 250 Euro eingezahlt: Teile zu 500 und 500 Euro mit je 125 Euro genügen; mit 125,01 und 124,99 Euro nicht (ein Viertel von 500 Euro); 70 Euro auf einen Teil von 280 Euro und 180 Euro auf 720 Euro genügen, 69,99 Euro auf 279,99 Euro nicht. Ein Teil allein, Summen, die nicht passen, oder mehr eingezahlt als die Stammeinlage: `none`. -/
theorem teile79_grenze :
    teileGenuegen79 30000 30000 [⟨23000, 23000⟩, ⟨7000, 7000⟩] = some .nichtGeregelt ∧
    teileGenuegen79 30000 30000 [⟨23001, 23001⟩, ⟨6999, 6999⟩] = some .ausgeschlossen ∧
    teileGenuegen79 100000 25000 [⟨50000, 12500⟩, ⟨50000, 12500⟩] = some .nichtGeregelt ∧
    teileGenuegen79 100000 25000 [⟨50000, 12501⟩, ⟨50000, 12499⟩] = some .ausgeschlossen ∧
    teileGenuegen79 100000 25000 [⟨28000, 7000⟩, ⟨72000, 18000⟩] = some .nichtGeregelt ∧
    teileGenuegen79 100000 25000 [⟨27999, 6999⟩, ⟨72001, 18001⟩] = some .ausgeschlossen ∧
    teileGenuegen79 30000 30000 [⟨30000, 30000⟩] = none ∧
    teileGenuegen79 30000 30000 [⟨20000, 20000⟩, ⟨9999, 9999⟩] = none ∧
    teileGenuegen79 30000 30000 [⟨20000, 20000⟩, ⟨10000, 9999⟩] = none ∧
    teileGenuegen79 30000 20000 [⟨20000, 0⟩, ⟨10000, 20000⟩] = none := by decide

/-- **Abgleich mit `GmbHG.Gruendung` (§ 79 Abs 4 mit §§ 6 und 10, für alle Beträge eines Teils):** Ein Teil verletzt die Mindestbeträge genau dann, wenn `Gruendung.stammeinlagenOk` oder `Gruendung.einzahlungEinlageOk` (mit 70 Euro) ihn als Bareinlage zurückweist; das folgt aus `Anmeldung9.einlage10_wie_gruendung`. -/
theorem teil79_wie_gruendung (p : Teil79) :
    teilVerletztMindestbetraege79 p =
      !(Gruendung.stammeinlagenOk Gruendung.mindestStammeinlage [{ bar := p.stammeinlage, eingezahlt := p.eingezahlt }] &&
        Gruendung.einzahlungEinlageOk Gruendung.mindestStammeinlage { bar := p.stammeinlage, eingezahlt := p.eingezahlt }) := by
  have h := Anmeldung9.einlage10_wie_gruendung ⟨p.stammeinlage, 0, p.eingezahlt, false⟩
  unfold teilVerletztMindestbetraege79
  simp only [Anmeldung9.sachleistungGenuegt10, decide_true, Bool.true_or, Bool.and_true] at h
  rw [← h]
  simp only [Gruendung.stammeinlagenOk, Gruendung.Einlage.stammeinlage, Gesellschaftsvertrag4.mindestStammeinlage6,
    Gruendung.mindestStammeinlage, List.all_cons, List.all_nil, Bool.and_true, Nat.add_zero, Bool.not_and]
  by_cases hs : p.stammeinlage < 7000
  · have hs' : ¬ 7000 ≤ p.stammeinlage := by omega
    simp [hs, hs']
  · have hs' : 7000 ≤ p.stammeinlage := by omega
    simp [hs, hs']

/-- **§ 79 Abs 4 mit § 78 (Verweis):** Auch der Erwerber eines Teils haftet für die zur Zeit der Anmeldung rückständigen Leistungen (`Geschaeftsanteile75.haftungErwerber78`), und die Ansprüche gegen den Rechtsvorgänger erlöschen in fünf Jahren (`Geschaeftsanteile75.anspruchGegenRechtsvorgaenger78`); im Verhältnis zur Gesellschaft gilt er nach dem Wortlaut erst mit der Eintragung im Firmenbuch als Gesellschafter. Beispiel: Anmeldung am 10. 12. 2026, Einzahlung fällig am 9. 12. -/
theorem teilung79_mit_78 :
    Geschaeftsanteile75.haftungErwerber78 ⟨12500, kt 2026 12 9, none⟩ (kt 2026 12 10) = some .besteht ∧
    Geschaeftsanteile75.anspruchGegenRechtsvorgaenger78 (Grundlagen.Fristende.argKalender .offen) (kt 2026 12 10) (kt 2031 12 9) = some .ja ∧
    Geschaeftsanteile75.gesellschafterGegenueberGesellschaft78 .wortlaut false true true = .ausgeschlossen := by decide +kernel

/-! ## Sätze: § 80 -/

/-- **Grenze (§ 80):** Drei Mitberechtigte: alle drei üben gemeinsam aus (‚nicht geregelt‘), zwei `ausgeschlossen`; einer allein ist kein Fall ‚mehrerer‘, vier Ausübende oder keiner unmöglich. Haftung zur ungeteilten Hand: Leistung 900 Euro, geleistet 300, 300 und 200 Euro: offen 100 Euro. Rechtshandlung ohne gemeinsamen Vertreter wirkt gegenüber jedem. -/
theorem mitberechtigte80_beispiele :
    rechtsausuebung80 3 3 = some .nichtGeregelt ∧ rechtsausuebung80 3 2 = some .ausgeschlossen ∧
    rechtsausuebung80 1 1 = none ∧ rechtsausuebung80 3 4 = none ∧ rechtsausuebung80 3 0 = none ∧
    rechtsausuebung80 2 2 = some .nichtGeregelt ∧
    restschuld80 3 90000 [30000, 30000, 20000] = some 10000 ∧ restschuld80 3 90000 [30000, 30000] = none ∧
    restschuld80 3 90000 [30000, 30000, 30001] = none ∧ restschuld80 1 90000 [0] = none ∧
    restschuld80 2 90000 [90000, 0] = some 0 ∧
    rechtshandlungGegenueberJedem80 2 false = some .besteht ∧ rechtshandlungGegenueberJedem80 2 true = some .nichtGeregelt ∧
    rechtshandlungGegenueberJedem80 1 false = none ∧
    personen80 [2, 1] = some 3 ∧ personen80 [2, 0] = none := by decide

/-- **Abgleich mit `GmbHG.GruendungAllaussagen` (§ 80):** `GruendungAllaussagen.tauglich_folgerungen` beschränkt die Zahl der Stammeinlagen (je 70 Euro höchstens `Stammkapital / 70`), nicht die der Personen. Der taugliche `Gruendung.beispielVertrag` (10 000 Euro, zwei Einlagen) hält die Schranke ein; sind an jedem Anteil 72 Personen mitberechtigt, stehen 144 Personen dahinter, und 144 mal 70 Euro übersteigen das Stammkapital. Kein Widerspruch: Der Satz nennt die Annahme ‚ohne Mitberechtigung mehrerer an einer Einlage‘ selbst. -/
theorem mitberechtigte80_und_gruendung :
    Gruendung.maengel Gruendung.mindestStammeinlage Gruendung.beispielVertrag = [] ∧
    Gruendung.mindestStammeinlage * Gruendung.beispielVertrag.einlagen.length ≤ Gruendung.stammkapital Gruendung.beispielVertrag.einlagen ∧
    personen80 [72, 72] = some 144 ∧
    Gruendung.stammkapital Gruendung.beispielVertrag.einlagen < Gruendung.mindestStammeinlage * 144 := by decide

/-! ## Sätze: § 81 -/

/-- Ein Erwerb eigener Anteile mit Nennbetrag 1 000 Euro und Anschaffungskosten 3 000 Euro bei 10 000 Euro Stammkapital, 2 000 Euro gebundenen Rücklagen und 16 000 Euro Nettoaktivvermögen.
    * Beispieldaten, keine Stelle des Gesetzes. -/
def musterErwerb81 (art : Erwerbsart81) : Erwerb81 :=
  { art := art, vollEingezahlt := true, gesetzlichVorgesehen := .ja, nettoaktivvermoegen := 1600000,
    stammkapital := 1000000, gebundeneRuecklagen := 200000, anteile := ⟨100000, 300000, 0⟩ }

/-- § 81 Satz 1 bis 3: Anderer Erwerb und Pfandnahme verboten und wirkungslos; Exekution und Gesamtrechtsnachfolge zulässig; unentgeltlich nur voll eingezahlt; Entschädigung nur, soweit gesetzlich vorgesehen (offen: `offen`), voll eingezahlt und mit bildbarer Rücklage. -/
theorem erwerb81_beispiele :
    erwerbZulaessig81 (musterErwerb81 .andererErwerb) = some .ausgeschlossen ∧
    erwerbZulaessig81 (musterErwerb81 .pfandnahme) = some .ausgeschlossen ∧
    erwerbZulaessig81 (musterErwerb81 .exekution) = some .besteht ∧
    erwerbZulaessig81 { musterErwerb81 .exekution with vollEingezahlt := false } = some .besteht ∧
    erwerbZulaessig81 (musterErwerb81 .gesamtrechtsnachfolge) = some .besteht ∧
    erwerbZulaessig81 { musterErwerb81 .gesamtrechtsnachfolge with vollEingezahlt := false, nettoaktivvermoegen := 0 } = some .besteht ∧
    erwerbZulaessig81 (musterErwerb81 .unentgeltlich) = some .besteht ∧
    erwerbZulaessig81 { musterErwerb81 .unentgeltlich with vollEingezahlt := false } = some .ausgeschlossen ∧
    erwerbZulaessig81 (musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern) = some .besteht ∧
    erwerbZulaessig81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with gesetzlichVorgesehen := .offen } = some .offen ∧
    erwerbZulaessig81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with gesetzlichVorgesehen := .nein } = some .ausgeschlossen ∧
    erwerbZulaessig81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with vollEingezahlt := false, gesetzlichVorgesehen := .offen } = some .ausgeschlossen := by decide

/-- **Grenze (§ 81 Satz 3 mit § 65 Abs 2 Satz 2 AktG):** Stammkapital 10 000, gebundene Rücklagen 2 000, Anschaffungskosten 3 000 Euro: bei 15 000 Euro Nettoaktivvermögen ist die Rücklage bildbar, bei 14 999,99 Euro nicht; 100 Euro Nebenkosten verlangen 100 Euro mehr. Nennbetrag über dem Stammkapital oder Anschaffungskosten unter dem Nennbetrag: `none`; Nennbetrag gleich dem Stammkapital (bei 32 000 Euro Nettoaktivvermögen) und Anschaffungskosten gleich dem Nennbetrag sind möglich. -/
theorem ruecklage81_grenze :
    ruecklageBildbar81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with nettoaktivvermoegen := 1500000 } = some true ∧
    ruecklageBildbar81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with nettoaktivvermoegen := 1499999 } = some false ∧
    ruecklageBildbar81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with nettoaktivvermoegen := 1509999, anteile := ⟨100000, 300000, 10000⟩ } = some false ∧
    ruecklageBildbar81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with nettoaktivvermoegen := 1510000, anteile := ⟨100000, 300000, 10000⟩ } = some true ∧
    erwerbZulaessig81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with nettoaktivvermoegen := 1499999 } = some .ausgeschlossen ∧
    ruecklageBildbar81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with anteile := ⟨1000001, 1000001, 0⟩ } = none ∧
    ruecklageBildbar81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with anteile := ⟨100000, 99999, 0⟩ } = none ∧
    ruecklageBildbar81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with anteile := ⟨1000000, 1000000, 0⟩, nettoaktivvermoegen := 3200000 } = some true ∧
    ruecklageBildbar81 { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with anteile := ⟨100000, 100000, 0⟩ } = some true := by decide

/-- **Abgleich mit `UGB.EigenkapitalGuV` (§ 229 Abs 1a UGB, für alle Erwerbe und jedes Stammkapital nicht unter dem Nennbetrag):** Die Verrechnung des Unterschiedsbetrags mit den freien Rücklagen und die neue gebundene Rücklage belasten das freie Eigenkapital zusammen genau mit den Anschaffungskosten; der Abzug vom Nennkapital und die neue gebundene Rücklage heben sich auf. Darum verlangt `ruecklageBildbar81` ein Nettoaktivvermögen von Stammkapital, gebundenen Rücklagen, Anschaffungskosten und Nebenkosten. -/
theorem belastung81_wie_229 (a : UGB.EigenkapitalGuV.EigeneAnteile) (k : Nat) (hk : a.nennbetrag ≤ k) :
    a.unterschiedsbetrag + (a.gebundeneRuecklage false : Int) = a.anschaffungskosten ∧
    k - a.abzugVomNennkapital false + a.gebundeneRuecklage false = k := by
  simp only [UGB.EigenkapitalGuV.EigeneAnteile.unterschiedsbetrag, UGB.EigenkapitalGuV.EigeneAnteile.gebundeneRuecklage,
    UGB.EigenkapitalGuV.EigeneAnteile.abzugVomNennkapital, Bool.false_eq_true, ↓reduceIte]
  omega

/-- **§ 81 Satz 3 und die Wirksamkeit (Spannung, RS0129661):** Unentgeltlicher Erwerb nicht voll eingezahlter Anteile: unzulässig. Als Verfügung: nach der Lesart des § 65 Abs 4 AktG wirksam, nach Satz 1 wirkungslos; der Wortlaut gibt `offen`, die Rechtsprechung (RS0129661) `ausgeschlossen`. Ein anderer Erwerb ist in jeder Sicht wirkungslos, ein zulässiger in jeder wirksam. -/
theorem wirksamkeit81_wortlaut_und_rechtsprechung :
    verfuegungWirksamNach81 .aktg65Abs4 { musterErwerb81 .unentgeltlich with vollEingezahlt := false } = some .besteht ∧
    verfuegungWirksamNach81 .satz1 { musterErwerb81 .unentgeltlich with vollEingezahlt := false } = some .ausgeschlossen ∧
    verfuegungWirksam81 .wortlaut { musterErwerb81 .unentgeltlich with vollEingezahlt := false } = some .offen ∧
    verfuegungWirksam81 .rechtsprechung { musterErwerb81 .unentgeltlich with vollEingezahlt := false } = some .ausgeschlossen ∧
    verfuegungWirksam81 .wortlaut (musterErwerb81 .andererErwerb) = some .ausgeschlossen ∧
    verfuegungWirksam81 .wortlaut (musterErwerb81 .pfandnahme) = some .ausgeschlossen ∧
    verfuegungWirksam81 .wortlaut (musterErwerb81 .unentgeltlich) = some .besteht ∧
    verfuegungWirksam81 .rechtsprechung (musterErwerb81 .exekution) = some .besteht ∧
    verfuegungWirksam81 .wortlaut { musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with anteile := ⟨100000, 99999, 0⟩ } = none := by decide

/-- **Satz (§ 81 Satz 1, für alle Eingaben):** Pfandnahme und ein Erwerb, der unter keinen anderen Fall fällt, sind in jeder Sicht unzulässig und wirkungslos. -/
theorem verbot81_allgemein (e : Erwerb81) (s : Sicht81) (h : e.art = .pfandnahme ∨ e.art = .andererErwerb) :
    erwerbZulaessig81 e = some .ausgeschlossen ∧ verfuegungWirksam81 s e = some .ausgeschlossen := by
  rcases h with h | h <;> cases s <;>
    simp [verfuegungWirksam81, verfuegungWirksamNach81, erwerbZulaessig81, fallDesSatzes3_81, h]

/-- **§ 81 Satz 1 und § 76 Abs 3:** Der Gesellschafter darf seinen Anteil ohne Vinkulierung verpfänden (`Geschaeftsanteile75.verpfaendung76`), aber nicht an die Gesellschaft: deren Pfandnahme ist verboten und wirkungslos. -/
theorem pfand81_und_76 :
    Geschaeftsanteile75.verpfaendung76 false .nein .ja = .besteht ∧
    erwerbZulaessig81 (musterErwerb81 .pfandnahme) = some .ausgeschlossen := by decide

end AustrianLawLean.GmbHG.Teilung79
