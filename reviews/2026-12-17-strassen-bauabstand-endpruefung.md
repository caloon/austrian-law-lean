# Endprüfung: Bauabstände nach vier Landesstraßengesetzen (OÖ, Kärnten, Steiermark, Tirol)

Zwei Durchgänge vor dem Pull Request: zuerst eine eigene Durchsicht (Abschnitt A), dann eine Gegenprüfung durch einen frischen
Agenten nach `.agents/skills/semantische-pruefung/SKILL.md`, der nur Dateien und Normtexte sah (Abschnitt B). Beide durch Claude;
Gemini war nicht verfügbar. Die Erledigung steht am Ende (Abschnitt C).

## A. Eigene Durchsicht

1. **Abstände in ganzen Metern** (alle vier Module, Klasse 2): 8,4 m war nicht darstellbar, die Grenzsätze waren nicht scharf
   (8/9 m). Behoben: Zentimeter, Grenzsätze je mit Grenze und einem Zentimeter daneben.
2. **Oö `pruefe`, Ausgang `zustimmungNichtErteilbar`** (Klasse 2): ein Umkehrschluss aus „Die Zustimmung ist zu erteilen, wenn …“;
   § 18 Abs 1 Satz 5 gibt die Entscheidung dann der Behörde. Behoben: `keineZustimmungspflicht` (siehe auch B 1).
3. **Tirol, Einfriedungen an übrigen Straßen fest mit 5 m** (Klasse 2): Abs 2 lit a („mit Ausnahme der Einfriedungen von
   Landesstraßen L mindestens 10 m, von den übrigen Straßen mindestens 5 m“) lässt sich auch als Ausnahme aller Einfriedungen lesen,
   und Abs 5 Satz 2 nennt für Einfriedungen dieselben Werte als Höchstgrenzen. Die frühere Erledigung (Gegenprüfung vom 16. 12.,
   Fund 2) hatte die feste Lesart gewählt. Behoben: `lesartOffen` unter 5 m, ab 5 m „ausreichend“.
4. **Tirol `bauland_nicht_modelliert`** (Klasse 3): ein `rfl`-Satz als Schlüsselsatz in Modultabelle und Befund. Behoben:
   als ausgewiesen gekennzeichnet, aus Modultabelle und Befund genommen.
5. **Ergebnistypen mit Offen-Ausgang ohne Schnittstelle** (Klasse 3): Behoben: Instanzen `Verfeinerbar` und Sätze
   `… : Monoton … ∧ Exakt …` in allen vier Modulen.
6. **Messpunkte** (Klasse 2, `site/befunde.md` und Steiermark): „die Zahlen nicht vergleichbar“ stimmte nicht; alle vier Länder
   messen im Kern vom äußeren Rand von Graben, Böschung oder Bankett. Behoben.

## B. Gegenprüfung


Geprüft wurden nur Dateien. Die Normtexte stammen aus den abgerufenen RIS-Seiten der zitierten Paragraphen, die Entscheidung aus dem Volltext von VwGH 99/05/0137. Gebaut wurde nichts, und RIS sowie Webseiten wurden nicht abgefragt.
Geprüfte Dateien: `AustrianLawLean/OoeStrG/Bauabstand.lean`, `AustrianLawLean/KtnStrG/Bauabstand.lean`,
`AustrianLawLean/StmkStrG/Bauabstand.lean`, `AustrianLawLean/TirStrG/Bauabstand.lean`, `AustrianLawLean/Fragen/Strassen.lean` und die Zeile „Vier Landesstraßengesetze“ in `site/befunde.md`.

Klassen: 1 = falsches Rechtsergebnis, 2 = irreführende oder unbelegte Aussage bzw. verletzte Regel, 3 = kleinerer Mangel, 4 = Prosa.

Einen Fund der Klasse 1 habe ich nicht gefunden: Jede Zahl und jede Grenzrichtung stimmt mit dem Wortlaut. Die Funde betreffen die Wertungen, ungekennzeichnete Lesarten, die Antworten in den Fragen und die Prosa.

---

### Funde

#### 1. OÖ, Dateikopf `## Rechtsprechung` und Befund zu `zustimmung_beeintraechtigt_nicht`: VwGH 99/05/0137 ist falsch eingeordnet (Klasse 2)

Der Kopf sagt, die Entscheidung „gibt den Wortlaut mit ‚8 m‘ wieder und bestätigt die Zone. Das ist ein Gesetzessatz im Wortlaut und deshalb **Quelle**, kein Rechtssatz … Alles Folgende stützt sich allein auf den Wortlaut.“

Das trifft nicht zu. Der Entscheidungstext geht an drei Stellen über den Wortlaut hinaus:

* Zur Aufzählung: »Diese Aufzählung ist, wie aus der Verwendung des Wortes "wie" hervorgeht, nicht taxativ.«
* Zum Anlagenbegriff, der an eine Bedingung geknüpft wird: »ist ein Maschendrahtzaun, der an Holzstehern befestigt ist, lebenden Zäunen und Hecken dann gleichzuhalten, wenn die gefahrlose Benützbarkeit nicht wegen der Sichtbeeinträchtigung sondern wegen der mangelnden Durchfahrtsbreite gegeben ist.«
* Zur Folge einer Beeinträchtigung: »Da der Gemeinderat … zu Recht davon ausgegangen ist, dass die gefahrlose Benützbarkeit der Straße beeinträchtigt wird, wäre eine solche Zustimmung auch nicht zu erteilen.« Der Gerichtshof bestätigt daraufhin den Beseitigungsauftrag nach § 18 Abs 2.

Der dritte Punkt ist genau der Schluss, den der Befund als „Umkehrschluss“ ablehnt („nicht, dass die Zustimmung zu versagen ist: Das wäre ein Umkehrschluss“). Die einzige gelesene Entscheidung zieht ihn. Sie erging allerdings zur Fassung LGBl. Nr. 82/1997, und Satz 3 nannte damals nur die „gefahrlose Benützbarkeit“, die „Rücksichten auf künftige Straßenbaumaßnahmen“ noch nicht.

Ein Rechtssatz (RS-Nummer) dazu ist nicht belegt. Es handelt sich um Entscheidungstext.

**Ändern:**
* Den Kopf berichtigen: Die Entscheidung enthält Auslegung (nicht taxative Aufzählung, bedingte Gleichstellung des Maschendrahtzauns, „wäre … nicht zu erteilen“). Sie ist als Entscheidung zu einer älteren Fassung zu kennzeichnen.
* Im Befund und am Ergebnis `keineZustimmungspflicht` nennen, dass der VwGH (ältere Fassung) bei festgestellter Beeinträchtigung die Zustimmung als „nicht zu erteilen“ ansah. Die vorsichtige Modellantwort kann bleiben, aber als bewusste Lesart mit dieser Fundstelle. Alternativ eine `…W`-Sicht nach der Entscheidung, mit einem Satz, der den Unterschied zeigt.
* Unter „Nicht modelliert“ ergänzen, dass das Modell voraussetzt, der Gegenstand sei ein „Bauwerk“ oder eine „sonstige Anlage“. Für Zäune hängt das nach der Entscheidung von der Art der Beeinträchtigung ab.

#### 2. Ktn `abs1Pruefe`, Stmk `pruefe` gegen OÖ `pruefe`: gleiche Normstruktur, entgegengesetzte Behandlung, und die Wertung vermischt Tat- und Rechtsfrage (Klasse 2)

Die drei Texte haben dieselbe Struktur:

* OÖ § 18 Abs 1: „Die Zustimmung ist zu erteilen, wenn dadurch … nicht beeinträchtigt werden.“
* Ktn § 48 Abs 1: „Die Straßen-verwaltung (§ 63) hat auf Antrag Ausnahmen zuzustimmen, soweit durch diese Ausnahmen Rücksichten der Straßenerhaltung (§ 47 Abs. 4) nicht beeinträchtigt werden.“
* Stmk § 24 Abs 1 Z 3: „Die zuständige Straßenverwaltung hat auf Antrag Ausnahmen … zuzustimmen, soweit dadurch Rücksichten … nicht beeinträchtigt werden.“

Die drei Module behandeln sie unterschiedlich:

* **OÖ:** Bei festgestellter Beeinträchtigung lautet das Ergebnis `keineZustimmungspflicht`, ausdrücklich ohne Umkehrschluss.
* **Ktn:** `nein => .verboten`. Der eigene Befund nennt das „der Umkehrschluss (Lesart)“. Die Lesart ist trotzdem fest verdrahtet, und kein Satz zeigt den Unterschied an einem Beispiel. Das verstößt gegen die Regel „Offene Lesarten nicht im Code entscheiden“.
* **Stmk:** `nein => .nichtVorzunehmen`. Der Befund begründet das so: „folgt aus Z 2 ohne Ausnahme“. Das stimmt nur, wenn bei Beeinträchtigung überhaupt keine Ausnahme möglich ist. Das ist derselbe Umkehrschluss, hier ohne Kennzeichnung. Außerdem entscheidet nach Z 4 („entscheidet auf Antrag die Landesregierung bzw. die Gemeinde über die Ausnahmebewilligung“) nicht die Straßenverwaltung allein.

Dazu kommt, dass die Wertung zwei Dinge in einem Feld führt. In Ktn `abs1Pruefe` heißt es: „`ausnahme` ist die Wertung, ob die Straßenverwaltung die Ausnahme zustimmt (Rücksichten der Straßenerhaltung nicht beeinträchtigt)“. In Stmk `pruefe` steht dasselbe sinngemäß, und das Stmk-Beispiel sagt „wenn die Straßenverwaltung die Rücksichten als nicht beeinträchtigt sieht“. Ob die Zustimmung tatsächlich erteilt wurde, ist eine Tatfrage. Ob die Rücksichten beeinträchtigt sind, ist eine Rechtsfrage. Die Regel „Tat- und Rechtsfrage getrennt“ verlangt zwei Felder. So wie es jetzt steht, ist `ja` gleichzeitig „zugestimmt“ und „ist zuzustimmen“ (`ausnahmeZuzustimmen`, `ausnahmeZulaessig`).

**Ändern:**
* Zwei Eingaben führen: die Wertung `beeintraechtigt`, getrennt nach Merkmalen (siehe Fund 6), und die Tatsache, ob Zustimmung oder Ausnahmebewilligung vorliegt.
* Die drei Länder einheitlich behandeln. Entweder überall den Umkehrschluss als gekennzeichnete Lesart, gestützt auf VwGH 99/05/0137 (für Ktn und Stmk als **Analogie**), mit einem Satz, der den Unterschied zeigt. Oder überall einen Ausgang wie in OÖ.
* Der Stmk-Befund „folgt aus Z 2 ohne Ausnahme“ muss entsprechend angepasst werden.

#### 3. `Fragen/Strassen.lean`, `frage_ktn_gebaeude_landesstrasse` und `frage_stmk_garage_14`: Die Antworten übergehen die Ersatzentscheidung der Behörde (Klasse 2)

* **Kärnten.** Die Antwort lautet: „innerhalb von 15 m darf dort ohne Zustimmung der Straßenverwaltung nichts errichtet werden“. § 49 Abs 1 K-StrG sagt dagegen: „Die Straßenbehörde (§ 59) entscheidet auf Antrag über die Ausnahmebewilligung gemäß § 47 Abs. 3 und § 48 Abs. 1 und 2, wenn die Zustimmung der Straßenverwaltung nicht binnen sechs Wochen nach Einlangen des Antrags erteilt wird.“ Auch ohne Zustimmung der Straßenverwaltung kann also eine Ausnahmebewilligung vorliegen. „Nichts“ ist ebenfalls zu weit: § 48 Abs 1 nimmt „Vorhaben gemäß § 7 Abs. 1 – ausgenommen lit. b bis d und o – der Kärntner Bauordnung 1996“ aus.
* **Steiermark.** Die Antwort lautet: „ohne Ausnahme der Straßenverwaltung darf die Garage nicht errichtet werden“. § 24 Abs 1 Z 4 gibt aber nach sechs Wochen der Landesregierung bzw. der Gemeinde die Entscheidung über die Ausnahmebewilligung.

Der allgemeine Hinweis im Kopf der Fragen („Verfahrensfristen ausklammert“) heilt das nicht. Die Antworten treffen eine positive Aussage, die dem Text widerspricht.

**Ändern:** Etwa so formulieren: „Nein, ohne Ausnahme nicht. Über die Ausnahme stimmt die Straßenverwaltung ab, nach sechs Wochen ohne Zustimmung entscheidet auf Antrag die Straßenbehörde (§ 49 Abs 1) bzw. die Landesregierung oder Gemeinde (§ 24 Abs 1 Z 4); das Verfahren ist nicht modelliert.“ „Nichts“ durch „keine bauliche Anlage“ ersetzen.

#### 4. OÖ `pruefe`, `zonenTiefe`, Befund `zone_grenze`, Beispiel „Zaun in 12 m Abstand“: Die 15-m-Zone des § 40a fehlt, wo das Ergebnis gelesen wird (Klasse 2)

§ 40a Abs 3 Z 3 lautet: „§ 18 gilt mit der Maßgabe, dass die Errichtung von Bauten und sonstigen Anlagen innerhalb eines Bereichs von 15 Metern neben dem Straßenrand nur mit Zustimmung der Straßenverwaltung zulässig ist.“ Das gilt „Für Landesstraßen nach Abs. 1“. Bei 8,01 m bis 15 m liefert `pruefe` trotzdem ohne Vorbehalt `keineZustimmungNoetig`. Der Befund sagt unbedingt „eine in 8,01 m nicht“, und das Beispiel „Ein Zaun in 12 m Abstand liegt außerhalb der Zone“ ist für jede ehemalige Bundesstraße falsch. Die Einschränkung steht nur unter „Nicht modelliert“.

Die dortige Begründung trägt nicht: „weil die Zuordnung einer Straße zu Abs 1 … eine Tatsachenfrage ist“. Tatsachen sind nach den Kernlogik-Regeln Eingaben. Die Straßenart ließe sich als Parameter mit 1500 cm modellieren.

Der Kopf ist außerdem zu eng. Er beschreibt die Straßen nach § 40a Abs 1 als „aus gebauten, übertragenen Bundesstraßen“. Abs 1 erfasst aber Straßenzüge, „die bereits gebaut sind oder für die bereits rechtswirksame Verordnungen nach § 4 des Bundesstraßengesetzes 1971 bestehen“.

Dasselbe Muster haben zwei Voraussetzungen von § 18 Abs 1 Satz 1:
* „Soweit der Bebauungsplan nichts anderes festlegt“
* „ausgenommen Verkehrsflächen gemäß § 8 Abs. 2 Z 3“ (Radfahr-, Fußgänger- und Wanderwege)

Beide sind nur als Annahme im Kopf genannt, nicht dort, wo das Ergebnis gelesen wird.

**Ändern:**
* Eine Eingabe für die Straßenart einführen (übrige Straße, Straße nach § 40a Abs 1, Verkehrsfläche nach § 8 Abs 2 Z 3) und einen Satz für 1500/1501 cm.
* Den Bebauungsplan als `Option` oder als eigenen Ausgang „Bebauungsplan maßgeblich“ führen.
* Mindestens Befund und Beispieltext bedingt formulieren.

#### 5. OÖ `Lage`, `anrainerBreite`, Nicht modelliert „Anrainer nach ‚Verkehrsflächen des Landes‘“: falscher Bezug und unnötige Lesart (Klasse 3)

§ 2 Z 12 lautet: „bei Verkehrsflächen des Landes außerhalb des Ortsgebiets darüber hinaus … 50 m“. „Außerhalb des Ortsgebiets“ bezieht sich auf die Verkehrsfläche. Der Docstring von `Lage` sagt aber „Lage des Grundstücks für den Anrainerbereich“.

Der Kopf nennt es eine Lesart, „ob jede Verkehrsfläche des Landes eine Landesstraße im Sinn des Modells ist“. Das Gesetz beantwortet das selbst in § 8 Abs 1: „Verkehrsflächen des Landes sind: 1. Landesstraßen … 2. Radhauptrouten“. Der Parameter `landesstrasse` lässt die Radhauptrouten zu Unrecht weg.

**Ändern:** Den Parameter in `verkehrsflaecheDesLandes` umbenennen, ihn mit § 8 Abs 1 begründen, die Lesart streichen und den Docstring von `Lage` auf den Straßenabschnitt beziehen.

#### 6. Sammelwertungen in allen vier Modulen (Klasse 3)

Die Regel „Eine Wertung steht je Merkmal des Gesetzes, nicht als Sammelwertung“ ist überall verletzt:

* **OÖ `pruefe`:** Das eine Feld `beeintraechtigt` bündelt „die gefahrlose Benützbarkeit der Straße und Rücksichten auf künftige Straßenbaumaßnahmen“. Die Zustimmungspflicht verlangt, dass keines der beiden beeinträchtigt ist.
* **Stmk `pruefe`:** Ein Feld für drei Merkmale: „Rücksichten auf den Bestand der Straßenanlagen, die Verkehrssicherheit und Rücksichten auf die künftige Verkehrsentwicklung“.
* **Ktn `abs1Pruefe`:** Ein Feld für fünf Merkmale nach § 47 Abs 4: „Rücksichten des Verkehrs, der ordnungsgemäßen Straßenverwaltung, auf den Bestand der Straßenanlage, die künftige Verkehrs-entwicklung und die Leistungsfähigkeit der Straße“.
* **Ktn `abs2Pruefe`:** Das Merkmal „in berücksichtigungswürdigen Fällen“ und das Ermessen („darf … zulassen“) stecken in einer Wertung. Was `ja` bedeutet, ist widersprüchlich beschrieben. Der Docstring von `abs2Pruefe` sagt „ob die Straßenverwaltung … eine geringere Entfernung zulässt“, der Befund sagt „die Wertung `ja` heißt deshalb nur ‚Ausnahme erteilbar‘“.
* **Tirol `pruefe`:** „kann … zustimmen, soweit dies mit den Schutzinteressen der Straße vereinbar ist“. Die fünf Schutzinteressen nach § 2 Abs 9 und das Ermessen sind ein Feld. Auch hier widerspricht sich die Bedeutung von `ja`: Der Docstring von `pruefe` sagt „ob der Straßenverwalter … zustimmt“, der Konstruktor `zustimmungZulaessig` sagt „der Straßenverwalter kann zustimmen“.

**Ändern:** Je Merkmal eine Wertung führen und mit Kleene verknüpfen; die Schnittstelle bleibt exakt, wenn jede Wertung nur einmal vorkommt. Die Bedeutung von `ja` je Modul einmal festlegen und Docstrings und Konstruktoren angleichen.

#### 7. Stmk `Anlage`, `grenze`, `pruefe`: Überschneidung der Tabellenzeilen als ungekennzeichnete Lesart (Klasse 2)

§ 24 Abs 1 Z 2 hat zwei Zeilen: „Errichtung von und Zubau an baulichen Anlagen sowie Veränderungen des natürlichen Geländes“ (15 m / 5 m) und „Errichtung und Änderung von Einfriedungen, ausgenommen Zäune, welche die Ablagerung von Schnee nicht behindern“ (5 m / 2 m). Eine Einfriedung kann zugleich bauliche Anlage sein, etwa eine Einfriedungsmauer.

Das Modell zwingt eine der beiden Zeilen. `pruefe .landesstrasse .einfriedung 1000 _` ergibt `ausserhalbGrenze`, laut Docstring „die Tabelle verbietet die Maßnahme nicht“. Das ist die Lesart „Einfriedungszeile verdrängt die Bauzeile“ (lex specialis). Sie ist nicht gekennzeichnet, und kein Satz zeigt den Unterschied.

Für den Schneezaun stellt das Modul genau diese Frage selbst: „Ob sie als bauliche Anlagen unter die erste Zeile fallen, sagt der Wortlaut nicht ausdrücklich“. Dort lautet das Ergebnis aber `nichtGeregelt`. Das heißt „der Text schweigt“, obwohl nach dem eigenen Befund die erste Zeile greifen kann. Ehrlicher wäre ein Ausgang „Lesart offen“ wie in Tirol (`lesartOffen`).

**Ändern:** Für Einfriedungen zwischen der Einfriedungs- und der Baugrenze (Landesstraße 5–15 m, Gemeindestraße 2–5 m) einen Lesart-Ausgang führen oder die Lesart im Docstring nennen und mit einem Satz belegen. Für den Schneezaun `lesartOffen` statt `nichtGeregelt` setzen und Befund und Frage `frage_stmk_schneezaun` nachziehen.

#### 8. Tirol `mindestAbstand` (Zeile `.landesB, _`), Nicht modelliert „Einfriedungen auf Landesstraßen B“: offene Lesart fest verdrahtet (Klasse 2)

Für Einfriedungen an Landesstraßen B rechnet das Modell fest mit 10 m und `zuNah`, mit der Begründung „Wortlaut von Satz 1“. Gegen diese Lesart spricht dieselbe Systematik, mit der das Modul für die „übrigen Straßen“ `lesartOffen` begründet:

* § 49 Abs 5 Satz 2 lautet: „Bei Landesstraßen darf der Abstand für Einfriedungen höchstens mit 10 m … festgesetzt werden“. Das schließt Landesstraßen B ein. Eine Festsetzung im Einzelfall hätte neben einem festen gesetzlichen Abstand von 10 m kaum Raum.
* Abs 6 knüpft die Beseitigung nur an „Abs. 2 lit. a oder b oder nach Abs. 4“, nicht an Abs 2 Satz 1.

Für die Wortlaut-Lesart spricht, dass Satz 1 nur „unbeschadet des Abs. 4“ sagt, nicht auch des Abs 5. Gelöst ist die Frage also nicht. Kein Satz zeigt den Fall B/Einfriedung.

**Ändern:** Entweder unterhalb von 10 m `lesartOffen`, wie bei `.andere`, oder die Lesart im Docstring von `mindestAbstand` nennen und mit einem Satz (`pruefe .freiland .landesB .einfriedung 999 nein = .zuNah`) samt Begründung festhalten. Dass Abs 6 nicht auf Abs 2 Satz 1 verweist, gehört als Wortlautfrage in den Kopf.

#### 9. Tirol `Lage`, `frage_tir_carport_neun`: Bereich des Abs 1 ungenau abgebildet (Klasse 3)

Abs 1 erfasst „Bauland …, Sonderflächen und Vorbehaltsflächen sowie … Gebiete und Grundflächen im Freiland, für die ein Bebauungsplan besteht“. Der Konstruktor `freiland` steht tatsächlich für „außerhalb des Bereichs nach Abs 1“. Ein Freiland mit Bebauungsplan gehört aber zu Abs 1. Die Frage sagt nur „im Freiland“.

Der Docstring von `Lage` lautet „(dann Tiroler Bauordnung, nicht modelliert)“. Für Landesstraßen B auf Freilandstrecken gilt Abs 2 Satz 1 aber „Abweichend vom Abs. 1“ auch dort. Der Befund sagt das, der Typ nicht. Außerdem ist die Annahme „Freilandstrecke“ für `landesB` nur im Kopf genannt, nicht am Konstruktor.

**Ändern:** `freiland` umbenennen oder im Docstring als „außerhalb des Bereichs nach Abs 1 (kein Bauland, keine Sonder- oder Vorbehaltsfläche, kein Bebauungsplan)“ beschreiben. Am Typ den Vorbehalt für Landesstraßen B nennen und in der Frage „ohne Bebauungsplan“ ergänzen. Abs 2 Satz 1 für das Bauland wäre mit einer Eingabe „Freilandstrecke“ leicht modellierbar.

#### 10. Tirol, Befund „Offen nur, wo die Zustimmung entscheidet“ und `pruefe_monoton_exakt`: Der Befund sagt mehr als der Satz (Klasse 3)

Der Befund lautet: „offen ist das Ergebnis nur zwischen Untergrenze und Mindestabstand bei offener Zustimmung“. `lesartOffen` ist ebenfalls ein unentschiedenes Ergebnis. Die Instanz `Verfeinerbar.flach Ergebnis.offen` zählt es nur als „entschieden“, und der Docstring der Instanz räumt das ein. Der Satz beweist Monotonie und Exaktheit nur in der Wertung der Zustimmung.

**Ändern:** Im Befund „offen *in der Wertung der Zustimmung* nur …; daneben bleibt `lesartOffen` als offene Lesart“.

#### 11. `Fragen/Strassen.lean`, `frage_ooe_carport_acht_meter` und `frage_ooe_anrainer_40`: Vorbehalte fehlen in der Antwort (Klasse 3)

Die Antwort zum Carport lautet einschränkungslos „Ja“. § 18 Abs 1 beginnt aber mit „Soweit der Bebauungsplan nichts anderes festlegt“. Gerade Carports stehen typischerweise im Bauland mit Bebauungsplan, und VwGH 99/05/0137 prüft diesen Punkt eigens: »Ein Bebauungsplan, der den Abstand zwischen Bauten oder Anlagen zu öffentlichen Straßen festlegt, besteht nicht.« Der allgemeine Satz im Fragenkopf reicht nach der Regel „die Annahme dort nennen, wo der Leser das Ergebnis liest“ nicht.

Die Anrainer-Antwort sagt „bei 50,01 m wäre ich es nicht mehr“, ohne die Lesart „innerhalb … ≤ 50 m“ zu nennen.

**Ändern:** „Ja, sofern kein Bebauungsplan etwas anderes festlegt …“; bei den Anrainern „(Lesart: die Grenze gehört dazu)“.

#### 12. `site/befunde.md`, Zeile „Vier Landesstraßengesetze, vier Abstandsregeln“: mehr behauptet als bewiesen (Klasse 3)

* „Oberösterreich zieht eine 8-m-Zone um öffentliche Straßen“ übergeht die Ausnahme „ausgenommen Verkehrsflächen gemäß § 8 Abs. 2 Z 3“ und den Vorbehalt des Bebauungsplans.
* „(aus Bundesstraßen übernommene Landesstraßen: 15 m)“: Dazu gibt es keinen Satz (siehe Fund 4).
* „Tirol verlangt im Freiland an Landesstraßen 10 m Mindestabstand“: Das gilt nur für oberirdische bauliche Anlagen, nicht für Einfriedungen an Landesstraßen L („mit Ausnahme der Einfriedungen“), nur außerhalb des Bereichs nach Abs 1, und unterirdische Anlagen brauchen 3 m. Landesstraßen B auf Freilandstrecken erfasst die Regel umgekehrt auch im Bauland.

**Ändern:** Die drei Vorbehalte knapp ergänzen und den Halbsatz zu § 40a als „nicht formalisiert“ kennzeichnen oder einen Satz nachliefern.

#### 13. Kleinere Prosafehler (Klasse 4)

* **Ktn, Befund zur 15-m-Zone:** „`abs1_grenze` beweist nur 15/16 m“ ist falsch. Der Satz prüft 1500/1501 cm, also 15,00/15,01 m.
* **Stmk, Befund „Gemessen wird …“:** „Oberösterreich: notfalls die tatsächlich befahrene Fläche“. Der Wortlaut von § 2 Z 11 lautet „der äußere Rand der tatsächlich für den Verkehr benützten Fläche“. Er umfasst also auch den Fußgängerverkehr.
* **OÖ, Konstruktor `zustimmungErteilbar`:** Der Name sagt „erteilbar“ (Möglichkeit), Docstring und Text sagen „ist zu erteilen“ (Pflicht). Besser wäre `zustimmungZuErteilen`.
* **Tirol, `zustimmung_untergrenze_gebaeude`:** Der Docstring spricht von „Gebäuden an Landesstraßen“, der Satz prüft aber nur `landesB`. Ein Fall `landesL` 500/499 fehlt.
* **Tirol, Befund zu `mindest_tabelle`:** Er nennt „unterirdische Anlagen auf allen Landesstraßen 3 m“, der Satz prüft aber nur `landesL`.
* **Ktn, Modultabelle „§§ 47 bis 49“:** § 47 ist nicht modelliert (nur Abs 4 als Begriff), § 49 nur als Wortlaut. Besser: „§ 48 K-StrG 2017 (§§ 47, 49 als Verweis)“.
* **Tirol, `frage_tir_carport_neun`:** „wäre er zulässig“. Die Zustimmung beseitigt nur das Hindernis des § 49. Besser: „hielte er § 49 ein“.

---

### Geprüft und für richtig befunden

* **Zahlen und Grenzen gegen den Wortlaut:**
  * OÖ: 8 m (800 cm), Anrainer 25 m / 50 m.
  * Ktn: 15 m, „mindestens vier Metern“ (≥ 400), Untergrenzen „zwei Metern bei Gebäuden und … einem Meter bei Einfriedungen nicht unterschritten“ (≥ 200 / ≥ 100).
  * Stmk: 15 / 5 / 5 / 2 m.
  * Tirol: 10 / 10 / 5 / 3 m, die Untergrenze 5 m nach Abs 4 für „Neu- und Zubauten von Gebäuden“ an Landesstraßen B und L, Höchstwerte nach Abs 5 (10 / 5 m).
  * „mindestens“ und „nicht unterschritten“ sind korrekt als ≥ umgesetzt. „Innerhalb“ als ≤ ist in OÖ, Ktn und Stmk als Lesart gekennzeichnet. Die Randwerte (Grenze und ein Zentimeter darüber bzw. darunter) stehen in den Sätzen.
* **Tirol, Einfriedungen:** Einfriedungen an Landesstraßen L ab 10 m sind `ausreichend`. Das ist richtig, weil keine Festsetzung nach Abs 5 höher sein darf und Abs 7 nur an einen „geringeren“ Abstand anknüpft. Unterirdische Anlagen an übrigen Straßen sind `nichtGeregelt`, richtig, denn lit b nennt „allen Landesstraßen“. Die offene Lesart für Einfriedungen an übrigen Straßen ist gekennzeichnet und mit `einfriedung_uebrige_lesart` belegt.
* **Ktn:** Die Untergrenze 0 für „sonstige“ Anlagen nach Abs 2 ist als Lesart gekennzeichnet und mit einem Satz belegt.
* **Fassungen und Dokumentnummern stimmen mit den RIS-Seiten:**
  * OÖ: § 18 `LOO40024696` und § 2 `LOO40024687` ab 1. 2. 2024, § 40a `LOO40008793` ab 1. 7. 2008.
  * Ktn: §§ 47 und 48 ab 1. 7. 2023, § 49 ab 10. 3. 2017; zuletzt geändert durch LGBl. Nr. 98/2024.
  * Stmk: § 24 `LST40000930` ab 5. 7. 2008, § 7 `LST40028092` ab 17. 7. 2021; LGBl. Nr. 68/2025.
  * Tirol: §§ 2 und 49 ab 26. 3. 2024.
* **Zitate im Kopf:** Die geprüften Zitate stimmen wörtlich mit den Normtexten. In Ktn hat der RIS-Text die Trennung „Straßen-verwaltung“.
* **Schnittstelle:** Die Sätze `…_monoton_exakt` sind strukturell korrekt. Der Offen-Ausgang hängt jeweils nur an der einen Wertung, und Außerhalb- bzw. Unterhalb-Fälle sind entschieden.
* **Fragen ohne Beanstandung:** `frage_ktn_gebaeude_zwei_meter` (2 m zulässig, 1,99 m nicht, Wertung offen), `frage_tir_gebaeude_vier` (Abs 4 Satz 2) und `frage_stmk_schneezaun` folgen aus Satz und Wortlaut. Bei `frage_stmk_schneezaun` gilt das bis auf Fund 7, die Kernaussage „Einfriedungsgrenze gilt nicht“ ist richtig.
* **Kein Umkehrschluss auf „zulässig“:** Kein Ergebnis macht aus dem Schweigen des Textes ein „zulässig“. `nichtGeregelt`, `lesartOffen` und `imBaulandNichtModelliert` sind eigene Ausgänge.

## C. Erledigung

| Fund | Erledigung |
|---|---|
| B 1 VwGH 99/05/0137 | Kopf `OoeStrG/Bauabstand.lean` berichtigt: Volltext gelesen, drei Aussagen über den Wortlaut hinaus genannt, ältere Fassung gekennzeichnet. Die Lesart „nicht zu erteilen“ steht getrennt als `pruefeNachVwgh`, Satz `vwgh_lesart_unterschied`; die Hauptantwort folgt dem geltenden Wortlaut. Das Modell setzt eine Anlage im Sinn des § 18 Abs 1 voraus (Kopf). |
| B 2 Kärnten und Steiermark gegen Oberösterreich | Einheitlich ohne Umkehrschluss: Kärnten Abs 1 und Steiermark führen die Rechtsfrage als Wertung `nichtBeeintraechtigt` (`ja`: nicht beeinträchtigt) mit den Ausgängen `ausnahmeZuzustimmen` und `keineAusnahmepflicht` (Verbot gilt, keine Pflicht zur Zustimmung); die VwGH-Entscheidung ist dort als Analogie genannt. Die Tatsache „Ausnahme erteilt“ ist nicht mehr Teil der Wertung. |
| B 3 Fragen Kärnten und Steiermark | Antworten nennen die Ersatzentscheidung nach § 49 Abs 1 K-StrG und § 24 Abs 1 Z 4 LStVG; „nichts“ durch „bauliche Anlagen“ ersetzt; die Kärntner Frage beweist, dass in 12 m kein Ausgang „außerhalb der Zone“ ist. |
| B 4 Oberösterreich, § 40a, § 8 Abs 2 Z 3, Bebauungsplan | Eingaben `Strasse` (übrige, nach § 40a mit 15 m, ausgenommen nach § 8 Abs 2 Z 3) und `bebauungsplanAnders`; Sätze `zone_grenze_40a` (1500/1501 cm), Beispiele für jeden Ausgang; § 40a Abs 1 wörtlich im Kopf. |
| B 5 Anrainer | Parameter heißt `verkehrsflaecheDesLandes` (§ 8 Abs 1: Landesstraßen und Radhauptrouten), `Lage` bezieht sich auf die Verkehrsfläche; die Lesart ist gestrichen. |
| B 6 Sammelwertungen | Nicht geändert: in allen vier Modulen unter „Nicht modelliert“ ausgewiesen, welche Merkmale eine Wertung bündelt; die Bedeutung von `ja` ist je Funktion im Namen (`nichtBeeintraechtigt`, `zugelassen`, `zustimmung`) und im Docstring einheitlich festgelegt. Eine Aufteilung je Merkmal bleibt offen. |
| B 7 Steiermark, Tabellenzeilen | Lesart „Einfriedung nur nach ihrer Zeile“ genannt und mit `einfriedung_eigene_zeile` belegt; Schneezaun innerhalb der Grenze für bauliche Anlagen `lesartOffen` (`schneezaun_lesart`), Frage nachgezogen. |
| B 8 Tirol, Einfriedungen an Landesstraßen B | Unter 10 m `lesartOffen`, ab 10 m „ausreichend“ (`einfriedung_landes_b_lesart`); Abs 6 als Wortlautfrage im Kopf. |
| B 9 Tirol `Lage` | Docstrings der Konstruktoren beschreiben den Bereich nach Abs 1 und den Vorbehalt für Landesstraßen B; Frage nennt „ohne Bebauungsplan“. |
| B 10 Tirol, Befund „offen nur …“ | Befund auf die Wertung der Zustimmung beschränkt, `lesartOffen` daneben genannt. |
| B 11 Fragen Oberösterreich | Bebauungsplan in der Frage, Lesart der Grenze in beiden Antworten. |
| B 12 `site/befunde.md` | Zeile neu: Vorbehalte für Oberösterreich und Tirol, Satznamen zu jeder Zahl. |
| B 13 Prosa | Kärntner Befund (15,00/15,01 m), oberösterreichischer Messpunkt wörtlich, Konstruktor `zustimmungZuErteilen`, Tirol Untergrenze auch für Landesstraßen L geprüft, unterirdisch auch für Landesstraßen B, Kärntner Modultabelle „§ 48 (§§ 47, 49 als Verweis)“, Tiroler Frage „hielte § 49 ein“. |

## D. Umsetzung der Prüfung vom 17. 12. 2026 (Folgeprüfung PR #1152)

Die Befunde 2.1 bis 4.8 der Folgeprüfung sind in `OoeStrG`, `KtnStrG`, `StmkStrG`, `TirStrG`, `Fragen/Strassen.lean`, `site/befunde.md` und `stand/` umgesetzt.
Gate-Teile: Module mit `--wfail` gebaut, `tools/hinweise.py`, `tools/zitate.py`, `verify/zitate_gate.py`, `module_erzeugen.py --pruefen`, `verify/check_sources.sh` grün; Mutation mit `-j 2` für die vier Module.

| Befund | Erledigung |
|---|---|
| 2.1 Oö Rechtsprechung | Mit dem RIS-Kürzel `LStG OÖ 1991` (nicht „Oö. StrG 1991“) abgefragt: 17 Rechtssätze des VwGH zu § 18 gelesen und im Kopf nach Fassung, Instanz und Reichweite eingeordnet (99/05/0137 X01, 97/05/0340, 2003/05/0202, 2006/05/0060 u. a.); wörtliche Zitate in »…« hinter der ECLI (von `tools/hinweise.py` gegen die gespeicherten Rechtssätze geprüft). Die Fassung von 1999 kennt nur die gefahrlose Benützbarkeit; die Rechtssätze sagen zu den Rücksichten auf künftige Straßenbaumaßnahmen nichts. Die Aussage „Zustimmung nicht zu erteilen“ steht nur im Entscheidungstext 99/05/0137 und ist als solche getrennt (`pruefeNachVwgh`, nur für das Merkmal der gefahrlosen Benützbarkeit). `stand/`: Abfragekürzel `LStG OÖ 1991 §18` berichtigt, `gesichtet` über `tools/stand_patch.py` gefüllt (ebenso für Tirol, Steiermark, Kärnten). Tirol: Ra 2016/06/0113 (Rechtssatz L04) zitiert und eingeordnet (betrifft Abs 5 und 7). Steiermark: Kürzel `LStVwG Stmk 1964` (2 Rechtssätze, 2008/06/0092 zu § 24 Abs 1 Satz 2 und 3), Kärnten: Kürzel `LStG Krnt 2017` ohne Treffer zu §§ 7, 47 bis 49; im Kopf vermerkt. Der PR-Text wird im Kommentar des PR berichtigt, nicht hier. |
| 2.2 Ktn § 49 Abs 1 Satz 2 | Im Kopf wörtlich zitiert; die Antwort in `Fragen/Strassen.lean` nennt die Einschränkung (im Modell nicht abgebildet). |
| 3.1 Sammelwertungen | Je Merkmal eine Wertung: Oö `gefahrlosBeeintraechtigt` und `kuenftigBeeintraechtigt` (Kleene-„oder“), Ktn `Ruecksichten` (fünf Felder, § 47 Abs 4), Stmk `Ruecksichten` (drei Felder), Tirol `Schutzinteressen` (fünf Felder, § 2 Abs 9 lit a bis e). Die Sätze `…_monoton_exakt` laufen über die Belegung der einzelnen Wertungen (`Grundlagen.WertungSchnittstelle`). |
| 3.2 Ktn Lesart im Code | Sonstige Anlagen ohne Untergrenze: Ergebnis `lesartOffen` statt „zulässig“ (`sonstige_untergrenze_lesart_offen`). |
| 3.3 Stmk Einfriedung | Anlagen `einfriedung`, `einfriedungUndBauwerk`, `schneedurchlaessigerZaun` mit sicherer und äußerster Grenze; zwischen beiden ‚Lesart offen‘. |
| 3.4 Tir Annahmen | `Strasse.landesBFreilandstrecke` und `landesBandereStrecke` (Landesstraße B ohne Freilandstatus: übrige Straßen, 5 m), Bauland mit Abs 2 Satz 1 für Landesstraßen B auf Freilandstrecken (`bauland_landes_b_freiland`), Einfriedung an Landesstraßen L: `einzelfallNachAbs5` statt `nichtGeregelt` (`einfriedung_landes_l_einzelfall`). |
| 3.5 Handlung und Voraussetzung | Die Zustimmung (Tatsache, `Bool`) und die Voraussetzung (Wertung) sind getrennt; Ergebnisse `zustimmungZugelassen`, `zustimmungNichtGedeckt`, `zuNah`, in Kärnten `ausnahmeZugelassen`, `zulassungNichtGedeckt`. |
| 3.6 Oö Anrainer | Bezugspunkt „neben der öffentlichen Straße“ und nächster Punkt des Grundstücks als Annahmen genannt (Kopf, Frage). |
| 3.7 Frage Kärnten | Antwort lautet: nur in berücksichtigungswürdigen Fällen und auf Antrag, nicht unter 2 m; ob ein solcher Fall vorliegt, sagt das Modell nicht. |
| 4.1 Zitatformen | Ergebnisbezeichnungen und eigene Wörter in ‚…‘ (Oö, Ktn, Stmk, Tirol, Fragen). |
| 4.2 Namen | `schneezaun` → `schneedurchlaessigerZaun` (alle Verwender), `bauten_landes_15` → `zeilen_grenzen`, `einfriedung_landes_l_offen` → `einfriedung_landes_l_einzelfall`, doppeltes `zustimmungNoetig` entfernt; `frage_stmk_schneezaun` → `frage_stmk_schneedurchlaessiger_zaun` (beweist jetzt auch das „Nein“: keine sichere Grenze). |
| 4.3 Befund | Zeile in `site/befunde.md` neu gefasst (Bereich nach Abs 1, „Neu- und Zubauten von Gebäuden“, Straßenart und Ortsgebiet als Annahme, `mindest_tabelle` nur für die Tabelle). |
| 4.4 Oö Reihenfolge | Die Ausnahme nach § 8 Abs 2 Z 3 geht dem Bebauungsplan vor (`ausnahme_vor_bebauungsplan`), der Bebauungsplan ist eine Wertung. |
| 4.5 Quellen | Kärnten § 7 (`LKT40011339`) und Oö § 8 (`LOO40024689`) in Kopf und `stand/` (mit Hash). |
| 4.6 `Verfeinerbar` | Im Befund: Die Exaktheit betrifft nur die Wertungen; `lesartOffen` zählt als entschieden. |
| 4.7 Mutationslücken | Tirol: Satz `zustimmung_ohne_untergrenze_lesart` (Abstand 0), Satz zu unterirdischen Anlagen an Landesstraßen B ohne Freilandstatus (299 cm). Oö: `zone_nach_innen` bindet keine Definition (es folgt aus jeder Schwelle); `zone_gdw` bindet die Grenzen 800 und 1500. |
| 4.8 Polarität | In allen vier Modulen einheitlich `ja` = beeinträchtigt; die Zustimmung ist in Ktn und Tirol eine eigene Tatsache. |

**Mutation (`-j 2`), verbleibende überlebende Mutanten, alle gleichwertig:** Oö `beeintraechtigt`/`kern`/`pruefeNachVwgh` (Vertauschen der Argumente der Kleene-„oder“-Verknüpfung, die kommutativ ist; in `pruefeNachVwgh` entscheidet danach nur das getrennt übergebene Merkmal), Ktn, Stmk, Tirol `…belegung` (Zweig `| _ => .offen` ist für die Nummern 0 bis 4 bzw. 0 bis 2 unerreichbar), Tirol `zustimmungUntergrenze` für Landesstraßen B ohne Freilandstatus (Untergrenze 5 m = Mindestabstand 5 m, die Untergrenze greift nie). Sätze ohne brechenden Mutanten: Oö, Stmk `zone_nach_innen` (gilt für jede Schwelle; die Grenzen binden `zone_gdw` und `zeilen_grenzen`), Tirol Hilfssätze.

**Nicht umgesetzt:** Nichts. (Keine Änderung am PR-Text.)
