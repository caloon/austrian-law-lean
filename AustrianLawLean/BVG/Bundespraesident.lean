import AustrianLawLean.BVG.Verfassungsgesetz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Der Bundespräsident: Voraussetzungen, Gelöbnis, Verfolgung, Vertretung, Befugnisse, Verantwortlichkeit (Art 61 bis 66 und 68 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 61 (`NOR40180894`), Art. 62 (`NOR40045784`), Art. 63 (`NOR12002737`), Art. 64 (`NOR40086391`), Art. 65 (`NOR40045786`), Art. 66 (`NOR40045787`), Art. 68 (`NOR40180895`).

Das Modul erfasst die Rechenregeln um den Bundespräsidenten: die Amtsvoraussetzungen und den Schutz des Titels (Art 61), das Gelöbnis (Art 62), die behördliche Verfolgung nur mit Zustimmung der Bundesversammlung (Art 63), die Vertretung und das Kollegium der drei Präsidenten des Nationalrates (Art 64), die Anordnung der Erfüllung von Staatsverträgen durch Verordnungen und das Gnadenrecht (Art 65), die Übertragung des Ernennungsrechts und die Ermächtigung zum Abschluss von Staatsverträgen (Art 66) sowie die Verantwortlichkeit vor der Bundesversammlung (Art 68). Die Zahl der Mitglieder des Nationalrates kommt aus `BVG.Verfassungsgesetz`, die des Bundesrates ist Parameter (`mBundesrat`). Art 60 gehört nicht zu diesem Paket (er steht im Modul `BPraesWG`), Art 50 und Art 142 stehen in anderen Paketen und werden nur im Text genannt.

Zitate:
* **Art. 61 B-VG:**
  * Art 61 Abs 1: „Der Bundespräsident darf während seiner Amtstätigkeit keinem allgemeinen Vertretungskörper angehören, keinen anderen Beruf ausüben und muss zum Nationalrat wählbar sein.“
  * Art 61 Abs 2 Satz 1: „Der Titel … Bundespräsident … darf - auch mit einem Zusatz oder im Zusammenhange mit anderen Bezeichnungen - von niemandem anderen geführt werden.“
  * Art 61 Abs 2 Satz 2: „Er ist gesetzlich geschützt.“
* **Art. 62 B-VG:**
  * Art 62 Abs 1: „Der Bundespräsident leistet bei Antritt seines Amtes vor der Bundesversammlung das Gelöbnis: … Ich gelobe, dass ich die Verfassung und alle Gesetze der Republik getreulich beobachten und meine Pflicht nach bestem Wissen und Gewissen erfüllen werde.“
  * Art 62 Abs 2: „Die Beifügung einer religiösen Beteuerung ist zulässig.“
* **Art. 63 B-VG:**
  * Art 63 Abs 1: „Eine behördliche Verfolgung des Bundespräsidenten ist nur zulässig, wenn ihr die Bundesversammlung zugestimmt hat.“
  * Art 63 Abs 2 Satz 1: „Der Antrag auf Verfolgung des Bundespräsidenten ist von der zuständigen Behörde beim Nationalrat zu stellen, der beschließt, ob die Bundesversammlung damit zu befassen ist.“
  * Art 63 Abs 2 Satz 2: „Spricht sich der Nationalrat dafür aus, hat der Bundeskanzler die Bundesversammlung sofort einzuberufen.“
* **Art. 64 B-VG:**
  * Art 64 Abs 1 Satz 1: „Wenn der Bundespräsident verhindert ist, gehen alle seine Funktionen zunächst auf den Bundeskanzler über.“
  * Art 64 Abs 1 Satz 2: „Ein Aufenthalt in einem anderen Mitgliedstaat der Europäischen Union gilt nicht als Verhinderung.“
  * Art 64 Abs 1 Satz 3: „Dauert die Verhinderung jedoch länger als 20 Tage, oder ist der Bundespräsident gemäß Art. 60 Abs. 6 an der ferneren Ausübung seines Amtes verhindert, so üben der Präsident, der zweite Präsident und der dritte Präsident des Nationalrates als Kollegium die Funktionen des Bundespräsidenten aus.“
  * Art 64 Abs 1 Satz 4: „Das Gleiche gilt, wenn die Stelle des Bundespräsidenten dauernd erledigt ist.“
  * Art 64 Abs 2 Satz 1: „Das nach Abs. 1 mit der Ausübung der Funktion des Bundespräsidenten betraute Kollegium entscheidet mit Stimmenmehrheit.“
  * Art 64 Abs 2 Satz 2: „Der Vorsitz im Kollegium obliegt dem Präsidenten des Nationalrates, ebenso dessen Vertretung in der Öffentlichkeit.“
  * Art 64 Abs 3: „Ist einer oder sind zwei der Präsidenten des Nationalrates verhindert, oder ist deren Stelle dauernd erledigt, so bleibt das Kollegium auch ohne deren Mitwirkung beschlussfähig; entsteht dadurch Stimmengleichheit, so gibt die Stimme des ranghöheren Präsidenten den Ausschlag.“
  * Art 64 Abs 4: „Im Falle der dauernden Erledigung der Stelle des Bundespräsidenten hat die Bundesregierung sofort die Wahl des neuen Bundespräsidenten anzuordnen; das Kollegium hat nach erfolgter Wahl die Bundesversammlung unverzüglich zur Angelobung des Bundespräsidenten einzuberufen.“
* **Art. 65 B-VG:**
  * Art 65 Abs 1 Satz 1: „Der Bundespräsident vertritt die Republik nach außen, empfängt und beglaubigt die Gesandten, genehmigt die Bestellung der fremden Konsuln, bestellt die konsularischen Vertreter der Republik im Ausland und schließt die Staatsverträge ab.“
  * Art 65 Abs 1 Satz 2: „Er kann anlässlich des Abschlusses eines nicht unter Art. 50 fallenden Staatsvertrages oder eines Staatsvertrages gemäß Art. 16 Abs. 1, der weder gesetzändernd noch gesetzesergänzend ist, anordnen, dass dieser Staatsvertrag durch Erlassung von Verordnungen zu erfüllen ist.“
  * Art 65 Abs 2 Satz 1: „Weiter stehen ihm - außer den ihm nach anderen Bestimmungen dieser Verfassung übertragenen Befugnissen - zu:“
  * Art 65 Abs 2 lit a: „die Ernennung der Bundesbeamten, einschließlich der Offiziere, und der sonstigen Bundesfunktionäre, die Verleihung von Amtstiteln an solche;“
  * Art 65 Abs 2 lit b: „die Schaffung und Verleihung von Berufstiteln;“
  * Art 65 Abs 2 lit c: „für Einzelfälle: die Begnadigung der von den Gerichten rechtskräftig Verurteilten, die Milderung und Umwandlung der von den Gerichten ausgesprochenen Strafen, die Nachsicht von Rechtsfolgen und die Tilgung von Verurteilungen im Gnadenweg, ferner die Niederschlagung des strafgerichtlichen Verfahrens bei den von Amts wegen zu verfolgenden strafbaren Handlungen;“
  * Art 65 Abs 2 lit d: „die Erklärung unehelicher Kinder zu ehelichen auf Ansuchen der Eltern.“
  * Art 65 Abs 3: „Inwieweit dem Bundespräsidenten außerdem noch Befugnisse hinsichtlich Gewährung von Ehrenrechten, außerordentlichen Zuwendungen, Zulagen und Versorgungsgenüssen, Ernennungs- oder Bestätigungsrechten und sonstigen Befugnissen in Personalangelegenheiten zustehen, bestimmen besondere Gesetze.“
* **Art. 66 B-VG:**
  * Art 66 Abs 1: „Der Bundespräsident kann das ihm zustehende Recht der Ernennung von Bundesbeamten bestimmter Kategorien den zuständigen Mitgliedern der Bundesregierung übertragen und sie ermächtigen, ihrerseits diese Befugnis für bestimmte Kategorien von Bundesbeamten an ihnen nachgeordnete Organe weiter zu übertragen.“
  * Art 66 Abs 2: „Der Bundespräsident kann zum Abschluss bestimmter Kategorien von Staatsverträgen, die weder unter Art. 16 Abs. 1 noch unter Art. 50 fallen, die Bundesregierung oder die zuständigen Mitglieder der Bundesregierung ermächtigen; eine solche Ermächtigung erstreckt sich auch auf die Befugnis zur Anordnung, dass diese Staatsverträge durch Erlassung von Verordnungen zu erfüllen sind.“
  * Art 66 Abs 3: „Der Bundespräsident kann zum Abschluss von Staatsverträgen nach Art. 16 Abs. 1, die weder gesetzändernd noch gesetzesergänzend sind, auf Vorschlag der Landesregierung und mit Gegenzeichnung des Landeshauptmannes die Landesregierung ermächtigen; eine solche Ermächtigung erstreckt sich auch auf die Befugnis zur Anordnung, dass dieser Staatsvertrag durch Erlassung von Verordnungen zu erfüllen ist.“
* **Art. 68 B-VG:**
  * Art 68 Abs 1: „Der Bundespräsident ist für die Ausübung seiner Funktionen der Bundesversammlung gemäß Art. 142 verantwortlich.“
  * Art 68 Abs 2: „Zur Geltendmachung dieser Verantwortung ist die Bundesversammlung auf Beschluss des Nationalrates oder des Bundesrates vom Bundeskanzler einzuberufen.“
  * Art 68 Abs 3: „Zu einem Beschluss, mit dem eine Anklage im Sinne des Art. 142 erhoben wird, bedarf es der Anwesenheit von mehr als der Hälfte der Mitglieder jedes der beiden Vertretungskörper und einer Mehrheit von zwei Dritteln der abgegebenen Stimmen.“
  * Art 68 Abs 4: „Auf das Verfahren gemäß Art. 141 Abs. 1 lit. d sind die Abs. 2 und 3 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: Art. 61 bis 64, 66 und 68 je 0 Treffer (das heißt nur: unter dieser Norm ist nichts verzeichnet), Art. 65 mit den Treffern unten. Nicht abgefragt: VwGH und VfGH. Gelesen und nicht aufgenommen: RS0053520 (bedingte Begnadigung unter dem Gesetz über die bedingte Verurteilung 1949, überholte Rechtslage) und RS0053514 (Überweisung eines Gnadengesuchs in einer Winkelschreibereisache, kein Beitrag zu den Voraussetzungen des Art 65). Rechtssätze im Wortlaut:
* Art. 65, OGH **RS0119620** (`ECLI:AT:OGH0002:2005:RS0119620`, 12Os128/04; 13Os132/05v; 11Ns22/17z; 13Os117/23i (13Os118/23m); 2024-01-24): »Auch bereits vollstreckte Strafen, also primär Vermögensstrafen, können von einer Begnadigung durch den Bundespräsidenten erfasst werden, jedoch müsste ebenso wie bei einer rückwirkenden Nachsicht etwa des Verfalls oder von Rechtsfolgen der Verurteilung die Entschließung dies - über Antrag des Bundesministers - ausdrücklich anordnen. Andernfalls vermag die Entschließung des Bundespräsidenten auf im Zeitpunkt des Gnadenerweises bereits vollzogene Strafen keine Wirkung zu entfalten.« Das Modell: `Bundespraesident.wirktAufVollzogeneStrafe` (Begnadigung kann auch vollstreckte Strafen erfassen, wenn die Entschließung das anordnet).
* Art. 65, OGH **RS0037316** (`ECLI:AT:OGH0002:1953:RS0037316`, 1Ob155/53; 1Nd27/95; 2Ob118/99p; 6Ob43/05z; 3Ob102/08h; 2008-06-11): »Die Zivilgerichte können rechtskräftige verhängte Ordnungsstrafen gnadenweise erlassen. Das Gnadenrecht des Bundespräsidenten erstreckt sich nicht auf den Erlaß von Ordnungsstrafen der Zivilgerichte. Eine analoge Anwendung des § 411 StPO ist abzulehnen.« Das Modell: `Bundespraesident.gnadenrechtErstreckt` (Ordnungsstrafen der Zivilgerichte sind nicht Gegenstand des Gnadenrechts).
* Art. 65, OGH **RS0053516** (`ECLI:AT:OGH0002:1977:RS0053516`, 11Os165/77; 13Os75/82; 12Os184/84; 11Os171/85; 13Nds2/87; 11Os132/88; 13Os60/92 (13Os61/92); 14Os39/05z; 15Os105/06i; 2006-10-05): »Wurde durch eine Entschließung des Bundespräsidenten der noch unverbüßte Teil einer Strafe mit den Wirkungen der bedingten Strafnachsicht unter Bestimmung einer Probezeit erlassen, so obliegt die Entscheidung darüber, ob nach § 53 Abs 1 StGB die bedingte Nachsicht zu widerrufen ist, wenn nach dem Zeitpunkt der Erlassung des Gnadenaktes der Begnadigte wegen vorher begangener strafbarer Handlungen neuerlich verurteilt wird, nicht dem Gericht, sondern dem Bundespräsidenten.« Das Modell: `Bundespraesident.widerrufEntscheidet`.
* Art. 65, OGH **RS0053519** (`ECLI:AT:OGH0002:1977:RS0053519`, 11Os165/77; 1977-11-15): »Bei gnadenweiser bedingter Strafnachsicht durch den Bundespräsidenten hat wegen in der Probezeit begangener Straftaten das Gericht wegen vor dem Gnadenakt begangener, erst später bekannt gewordener Straftaten, der Bundespräsident über den Widerruf der Begnadigung zu entscheiden.« Das Modell: `Bundespraesident.widerrufEntscheidet`; der Satzbau des Rechtssatzes ist nicht eindeutig, das Modell folgt der mit RS0053516 deckungsgleichen Lesart.
* Art. 65, OGH **RS0053388** (`ECLI:AT:OGH0002:1953:RS0053388`, 5Os96/53; 12Os171/78 (12Os172/78); 12Os102/93; 1993-08-12): »Strafvollstreckung und Gnadenverfahren sind Justizverwaltungssachen. Der Richter ist an die in einer Gnadensache ergangene Weisung die Strafe vorläufig nicht zu vollziehen, gebunden.« Nicht modelliert: Strafvollstreckung und Gnadenverfahren als Justizverwaltungssachen betreffen die Bindung des Richters an eine Weisung, nicht die Voraussetzungen des Art 65.
* Art. 65, OGH **RS0008602** (`ECLI:AT:OGH0002:1976:RS0008602`, 8Ob546/76; 1976-09-29): »Reskriptlegitimation eines minderjährigen außerehelichen Kindes eines Staatsbürgers der BRD (Kinder sind österreichische Staatsangehörige): Ungeachtet des gemäß § 13 der 4. DVEheG anzuwendenden Heimatrechtes des Vaters, das in den §§ 1723 ff BGB eine gerichtliche Zuständigkeit für die Ehelicherklärung nichtehelicher Kinder auf Antrag des Vaters vorsieht, ist mit Rücksicht auf die österreichische Staatsangehörigkeit der Kinder im Hinblick auf die Bestimmung des § 81 Z 3 EO die ausschließliche Zuständigkeit des Bundespräsidenten für die Ehelicherklärung unehelicher Kinder zu ehelichen Kindern gemäß Art 65 Abs 2 lit d B-VG gegeben. Eine gerichtliche Zuständigkeit für den Ausspruch der Reskriptlegitimation ist somit in der österrreichischen Rechtsordnung nicht vorgesehen.« Nicht modelliert (zu Art 65 Abs 2 lit d); der Rechtssatz stammt von 1976 und betrifft die Reskriptlegitimation nach der 4. DVEheG, ob er zum geltenden Wortlaut noch aussagt, wurde nicht geprüft.

## Spannungen

Keine als Spannung geführt. Wortlautfragen:
* Art 64 Abs 1 Satz 3 „länger als 20 Tage“ (`Bundespraesident.kollegiumAbTagen`): Der Text sagt nicht, wie der Beginn der Verhinderung zählt; das Modell nimmt die Dauer in Tagen als Eingabe, am 20. Tag noch der Bundeskanzler, am 21. das Kollegium.
* Art 64 Abs 3 „ranghöherer Präsident“: Der Text nennt die Rangfolge nicht; das Modell ordnet nach der Reihenfolge der Nennung (Präsident, zweiter, dritter; `Bundespraesident.Rang`).
* Art 65 Abs 2 lit a und Art 66 Abs 1: Der Text nennt zwei Stufen der Übertragung des Ernennungsrechts (zuständige Mitglieder der Bundesregierung, dann nachgeordnete Organe); ein Sprung ohne die erste Stufe bleibt `offen` (`Bundespraesident.ernennungsrechtUebertragbar`).
* Art 65 Abs 1 Satz 2: Wann der Bundespräsident die Erfüllung durch Verordnungen anordnen kann, gibt der Text nach Art des Vertrags an; das Modell führt die Fälle einzeln (`Bundespraesident.verordnungsanordnung`).

## Befunde

* **Amt (`Bundespraesident.amtsvoraussetzungenErfuellt`, `Bundespraesident.amtsvoraussetzungen_faelle`, `Bundespraesident.titelFuehrenDarf`, `Bundespraesident.titel_zusatz_unerheblich`, `Bundespraesident.gelobnisWortlaut`, `Bundespraesident.gelobnisEntspricht`, `Bundespraesident.gelobnis_faelle`):** Der Bundespräsident darf keinem allgemeinen Vertretungskörper angehören, keinen anderen Beruf ausüben und muss zum Nationalrat wählbar sein; jede Bedingung ist notwendig; der Titel darf von niemand anderem geführt werden, auch nicht mit Zusatz; das Gelöbnis hat den Wortlaut und ist vor der Bundesversammlung zu leisten, eine religiöse Beteuerung ändert nichts.
* **Verfolgung (`Bundespraesident.verfolgungZulaessig`, `Bundespraesident.bundesversammlungEinzuberufen`, `Bundespraesident.verfolgung_faelle`):** Verfolgung nur mit Zustimmung der Bundesversammlung; die Einberufung hängt allein vom Beschluss des Nationalrates ab.
* **Vertretung (`Bundespraesident.vertretung`, `Bundespraesident.vertretung_faelle`, `Bundespraesident.vorsitzImKollegium`, `Bundespraesident.vorsitz_ranghoechster`, `Bundespraesident.kollegiumBeschluss`, `Bundespraesident.kollegium_faelle`, `Bundespraesident.kollegium_beschlussfaehig`, `Bundespraesident.gleichstand_ranghoeher`, `Bundespraesident.wahlAnzuordnen`):** Bei Verhinderung zunächst der Bundeskanzler, nach 20 Tagen oder bei dauernder Erledigung das Kollegium; ein Aufenthalt in einem anderen Mitgliedstaat der Union ist keine Verhinderung; das Kollegium entscheidet mit Mehrheit und bleibt ohne ein oder zwei Präsidenten beschlussfähig, bei Gleichstand gibt der ranghöhere den Ausschlag; bei dauernder Erledigung ist die Wahl sofort anzuordnen.
* **Befugnisse (`Bundespraesident.verordnungsanordnung`, `Bundespraesident.verordnungsanordnung_faelle`, `Bundespraesident.gnadenrechtErstreckt`, `Bundespraesident.gnade_faelle`, `Bundespraesident.wirktAufVollzogeneStrafe`, `Bundespraesident.widerrufEntscheidet`, `Bundespraesident.widerruf_faelle`):** Die Anordnung kann bei Verträgen außerhalb von Art 50 oder bei nicht gesetzändernden Länderverträgen ergehen; das Gnadenrecht gilt für Einzelfälle bei Gerichtsstrafen und der Niederschlagung, nie für Ordnungsstrafen der Zivilgerichte; die Widerrufsentscheidung folgt der Zeit der Tat.
* **Übertragung (`Bundespraesident.ernennungsrechtUebertragbar`, `Bundespraesident.uebertragung_faelle`, `Bundespraesident.ermaechtigungMoeglich`, `Bundespraesident.ermaechtigung_faelle`):** Das Ernennungsrecht lässt sich in zwei Stufen übertragen; Ermächtigungen zum Staatsvertragsabschluss nach Art des Vertrags.
* **Verantwortlichkeit (`Bundespraesident.anklageBeschlossen`, `Bundespraesident.anklage_grenzen`, `Bundespraesident.bundesversammlungEinzuberufenZurVerantwortung`, `Bundespraesident.einberufung_verantwortung_faelle`):** Der Beschluss braucht die Anwesenheit von mehr als der Hälfte der Mitglieder jedes der beiden Körper und eine Zweidrittelmehrheit der abgegebenen Stimmen; die Einberufung folgt dem Beschluss eines der beiden Körper.

**Annahmen:** (1) Die Rangfolge der Präsidenten folgt der Reihenfolge der Nennung. (2) Die Dauer der Verhinderung ist Eingabe in Tagen. (3) Wertungen sind `Wertung` oder `Option`; wo der Text schweigt, `none` oder `offen`, nicht `nein`. (4) Das Gnadenrecht folgt den genannten Rechtssätzen.

**Mutationstest:** 141 Mutanten, 134 gültig, 133 getötet. Der eine Überlebende ist gleichbedeutend: In `Bundespraesident.anklageBeschlossen` ist `≤` statt `<` für die Zahl der Mitglieder des Nationalrates gleichbedeutend, weil 183 ungerade ist. `Bundespraesident.gelobnisWortlaut` ist eine Konstante ohne gültigen Mutanten; ihr Wortlaut ist durch `Bundespraesident.gelobnis_faelle` und die Zitatprüfung gegen den Text des Art 62 gesichert.

## Nicht modelliert

* @nicht-modelliert art65/abs1/satz1: Aufzählung der Aufgaben der Vertretung nach außen und des Staatsvertragsabschlusses ohne eigene Voraussetzung, Frist oder Ausnahme.
* @nicht-modelliert art65/abs2/satz1: Einleitung der Aufzählung in lit a bis d ohne eigene Rechtsfolge; die lit sind einzeln erfasst oder begründet.
* @nicht-modelliert art65/abs2/litb: Befugnis zur Schaffung und Verleihung von Berufstiteln ohne Voraussetzung, Frist oder Ausnahme im Text.
* @nicht-modelliert art65/abs2/litd: Erklärung unehelicher Kinder zu ehelichen auf Ansuchen der Eltern; eine Befugnis ohne Wenn-dann-Gehalt im Text. Der Rechtssatz RS0008602 (OGH 1976, Reskriptlegitimation eines minderjährigen Kindes nach der 4. DVEheG) betrifft einen Fall aus dem Jahr 1976; ob er zum geltenden Wortlaut noch etwas aussagt, wurde nicht geprüft.
* @nicht-modelliert art65/abs3: Verweis auf besondere Gesetze für weitere Befugnisse des Bundespräsidenten ohne eigene Voraussetzung.
* @nicht-modelliert art68/abs1: Verantwortlichkeit vor der Bundesversammlung nach Art 142; die Voraussetzungen stehen in Art 142 und damit in einem anderen Paket.
* Das Wahlverfahren (`BPraesWG`), der Staatsvertragsschluss (Art 50) und das Verfahren vor dem Verfassungsgerichtshof (Art 142).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 61 bis 66 und 68 B-VG: Amtsvoraussetzungen, Gelöbnis, Verfolgung, Vertretung und Kollegium, Gnadenrecht, Übertragung des Ernennungsrechts, Anklage | `amtsvoraussetzungen_faelle`, `landtag_zustimmung_faelle`, `vertretung_faelle`, `kollegium_faelle`, `gnade_faelle`, `uebertragung_faelle`, `anklage_grenzen`

namespace AustrianLawLean.BVG.Bundespraesident

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ### Art 61: Unvereinbarkeit und Titel -/

/-- Art 61 Abs 1: Der Bundespräsident darf während seiner Amtstätigkeit keinem allgemeinen Vertretungskörper angehören, keinen anderen Beruf ausüben und muss zum Nationalrat
    wählbar sein. Alle drei Bedingungen zugleich. Die Wählbarkeit zum Nationalrat ist Eingabe (zur Wählbarkeit zum Bundespräsidenten mit Altersgrenze siehe `BPraesWG.Wahlvorschlag.waehlbar`).
    @key art61/abs1 -/
def amtsvoraussetzungenErfuellt (angehoertVertretungskoerper uebtAnderenBerufAus waehlbarZumNationalrat : Bool) : Bool :=
  !angehoertVertretungskoerper && !uebtAnderenBerufAus && waehlbarZumNationalrat

/-- Jede der drei Bedingungen ist notwendig (beide Seiten). -/
theorem amtsvoraussetzungen_faelle :
    amtsvoraussetzungenErfuellt false false true = true ∧ amtsvoraussetzungenErfuellt true false true = false ∧
    amtsvoraussetzungenErfuellt false true true = false ∧ amtsvoraussetzungenErfuellt false false false = false := by decide

/-- Art 61 Abs 2 Satz 1: Der Titel „Bundespräsident“ darf von niemandem anderen geführt werden, auch nicht mit einem Zusatz oder im Zusammenhang mit anderen Bezeichnungen
    (`some false`); für den Bundespräsidenten selbst sagt der Satz nichts (`none`). Satz 2 („gesetzlich geschützt“) ist der Auftrag an den Gesetzgeber; die Strafdrohung steht im Titelschutz
    außerhalb des B-VG.
    @key art61/abs2/satz1
    @key art61/abs2/satz2 -/
def titelFuehrenDarf (istBundespraesident : Bool) (_mitZusatzOderAndererBezeichnung : Bool) : Option Bool :=
  if istBundespraesident then none else some false

/-- Ein Zusatz oder eine andere Bezeichnung macht die Führung des Titels durch Dritte nicht zulässig. -/
theorem titel_zusatz_unerheblich (z : Bool) : titelFuehrenDarf false z = some false ∧ titelFuehrenDarf true z = none := by
  cases z <;> exact ⟨rfl, rfl⟩

/-! ### Art 62: Gelöbnis -/

/-- Art 62 Abs 1: Der Wortlaut des Gelöbnisses. -/
def gelobnisWortlaut : String :=
  "Ich gelobe, dass ich die Verfassung und alle Gesetze der Republik getreulich beobachten und meine Pflicht nach bestem Wissen und Gewissen erfüllen werde."

/-- Art 62 Abs 1 und 2: Das Gelöbnis ist bei Antritt des Amtes vor der Bundesversammlung zu leisten; es hat den Wortlaut des Absatzes 1. Die Beifügung einer religiösen Beteuerung ist zulässig und
    ändert nichts (Abs 2).
    @key art62/abs1
    @key art62/abs2 -/
def gelobnisEntspricht (vorBundesversammlung : Bool) (gesprochen : String) (_religioeseBeteuerungBeigefuegt : Bool) : Bool :=
  vorBundesversammlung && gesprochen == gelobnisWortlaut

/-- Die Beteuerung ist unerheblich; der Wortlaut und die Bundesversammlung sind es nicht. -/
theorem gelobnis_faelle (b : Bool) :
    gelobnisEntspricht true gelobnisWortlaut b = true ∧ gelobnisEntspricht false gelobnisWortlaut b = false ∧
    gelobnisEntspricht true "Ich gelobe." b = false ∧
    gelobnisEntspricht true gelobnisWortlaut true = gelobnisEntspricht true gelobnisWortlaut false := by
  refine ⟨?_, ?_, ?_, rfl⟩ <;> cases b <;> decide

/-! ### Art 63: Verfolgung des Bundespräsidenten -/

/-- Art 63 Abs 1: Die behördliche Verfolgung des Bundespräsidenten ist nur zulässig, wenn ihr die Bundesversammlung zugestimmt hat. Ohne Zustimmung (`some false` oder `none`:
    nicht entschieden) ist sie unzulässig (`nein`); mit Zustimmung sagt der Absatz nur, dass diese Voraussetzung erfüllt ist, nicht dass die Verfolgung sonst zulässig ist (`offen`).
    @key art63/abs1 -/
def verfolgungZulaessig (zustimmungBundesversammlung : Option Bool) : Wertung :=
  match zustimmungBundesversammlung with
  | some true => offen
  | _ => nein

/-- Art 63 Abs 2: Der Antrag ist beim Nationalrat zu stellen, der beschließt, ob die Bundesversammlung damit zu befassen ist (Satz 1); spricht sich der Nationalrat dafür aus, hat der
    Bundeskanzler die Bundesversammlung sofort einzuberufen (Satz 2, `some true`). Spricht er sich nicht dafür aus oder hat er nicht beschlossen, sagt Satz 2 nichts (`none`).
    @key art63/abs2/satz1
    @key art63/abs2/satz2 -/
def bundesversammlungEinzuberufen (nationalratBeschluss : Option Bool) : Option Bool :=
  match nationalratBeschluss with
  | some true => some true
  | _ => none

/-- Ohne Zustimmung der Bundesversammlung keine Verfolgung; die Einberufung hängt allein vom Beschluss des Nationalrates ab. -/
theorem verfolgung_faelle :
    verfolgungZulaessig none = nein ∧ verfolgungZulaessig (some false) = nein ∧ verfolgungZulaessig (some true) = offen ∧
    bundesversammlungEinzuberufen (some true) = some true ∧ bundesversammlungEinzuberufen (some false) = none ∧
    bundesversammlungEinzuberufen none = none := by decide

/-! ### Art 64: Verhinderung und Vertretung -/

/-- Der Grund der Verhinderung des Bundespräsidenten. -/
inductive Verhinderungsgrund where
  /-- Ein Aufenthalt in einem anderen Mitgliedstaat der Europäischen Union (Abs 1 Satz 2: keine Verhinderung). -/
  | aufenthaltInEU
  /-- Der Bundespräsident ist gemäß Art 60 Abs 6 an der ferneren Ausübung seines Amtes verhindert (Abs 1 Satz 3). -/
  | art60Abs6
  /-- Jede andere Verhinderung. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Wer die Funktionen des Bundespräsidenten ausübt. -/
inductive Vertretung where
  /-- Der Bundespräsident selbst (keine Verhinderung). -/
  | bundespraesident
  /-- Zunächst der Bundeskanzler (Abs 1 Satz 1). -/
  | bundeskanzler
  /-- Das Kollegium aus dem Präsidenten, dem zweiten und dem dritten Präsidenten des Nationalrates. -/
  | kollegium
  deriving DecidableEq, Repr

/-- Die Dauer, ab der das Kollegium eintritt: länger als 20 Tage. -/
def kollegiumAbTagen : Nat := 20

/-- Art 64 Abs 1: Bei Verhinderung gehen die Funktionen zunächst auf den Bundeskanzler über; ein Aufenthalt in einem anderen Mitgliedstaat der Union gilt nicht als Verhinderung. Dauert die
    Verhinderung länger als 20 Tage (ab dem 21. Tag), oder ist der Bundespräsident gemäß Art 60 Abs 6 an der ferneren Ausübung verhindert, so üben das Kollegium die Funktionen aus; ebenso,
    wenn die Stelle dauernd erledigt ist. `verhinderung`: Grund und bisherige Dauer in Tagen, `none`: nicht verhindert.
    @key art64/abs1/satz1
    @key art64/abs1/satz2
    @key art64/abs1/satz3
    @key art64/abs1/satz4 -/
def vertretung (verhinderung : Option (Verhinderungsgrund × Nat)) (dauernderledigt : Bool) : Vertretung :=
  if dauernderledigt then .kollegium
  else
    match verhinderung with
    | none => .bundespraesident
    | some (.aufenthaltInEU, _) => .bundespraesident
    | some (.art60Abs6, _) => .kollegium
    | some (.sonstiger, tage) => if kollegiumAbTagen < tage then .kollegium else .bundeskanzler

/-- Grenzfälle: Am 20. Tag noch der Bundeskanzler, am 21. das Kollegium; der Aufenthalt in der Union ist keine Verhinderung, auch nach 100 Tagen nicht; bei Art 60 Abs 6 und bei dauernder
    Erledigung sofort das Kollegium. -/
theorem vertretung_faelle :
    vertretung (some (.sonstiger, 1)) false = .bundeskanzler ∧ vertretung (some (.sonstiger, 20)) false = .bundeskanzler ∧
    vertretung (some (.sonstiger, 21)) false = .kollegium ∧ vertretung (some (.aufenthaltInEU, 100)) false = .bundespraesident ∧
    vertretung (some (.art60Abs6, 1)) false = .kollegium ∧ vertretung none false = .bundespraesident ∧
    vertretung none true = .kollegium ∧ vertretung (some (.aufenthaltInEU, 3)) true = .kollegium := by decide

/-- Die Präsidenten des Nationalrates in der Rangfolge (Abs 3: „ranghöherer“ Präsident). -/
inductive Rang where
  | erster
  | zweiter
  | dritter
  deriving DecidableEq, Repr

/-- Art 64 Abs 2 Satz 2: Der Vorsitz im Kollegium obliegt dem Präsidenten des Nationalrates (`Rang.erster`), ebenso dessen Vertretung in der Öffentlichkeit.
    @key art64/abs2/satz2 -/
def vorsitzImKollegium : Rang := .erster

/-- Art 64 Abs 2 und 3: Das Kollegium entscheidet mit Stimmenmehrheit; sind einer oder zwei der Präsidenten verhindert (`none`), bleibt es ohne sie beschlussfähig, und bei Stimmengleichheit
    gibt die Stimme des ranghöheren Präsidenten den Ausschlag. `some true`: Zustimmung, `some false`: Ablehnung, `none`: der Präsident wirkt nicht mit. Wirkt keiner mit, sagt der Text nichts (`none`).
    @key art64/abs2/satz1
    @key art64/abs3 -/
def kollegiumBeschluss (erster zweiter dritter : Option Bool) : Option Bool :=
  let stimmen := [erster, zweiter, dritter]
  let ja := (stimmen.filter (· == some true)).length
  let nein := (stimmen.filter (· == some false)).length
  if ja + nein = 0 then none
  else if nein < ja then some true
  else if ja < nein then some false
  else (stimmen.filterMap id).head?

/-- Drei Präsidenten: Mehrheit entscheidet. Fehlt einer, entscheidet bei Gleichstand der ranghöhere (der erste vor dem zweiten, der zweite vor dem dritten); fehlen zwei,
    entscheidet der eine; fehlen alle, ist nichts beschlossen. -/
theorem kollegium_faelle :
    kollegiumBeschluss (some true) (some true) (some false) = some true ∧
    kollegiumBeschluss (some false) (some true) (some false) = some false ∧
    kollegiumBeschluss (some true) (some false) none = some true ∧
    kollegiumBeschluss (some false) (some true) none = some false ∧
    kollegiumBeschluss none (some true) (some false) = some true ∧
    kollegiumBeschluss (some true) none (some false) = some true ∧
    kollegiumBeschluss none none (some false) = some false ∧
    kollegiumBeschluss none none none = none := by decide

/-- Den Vorsitz hat der erste, also ranghöchste Präsident; die beiden anderen stehen nach ihm. -/
theorem vorsitz_ranghoechster : vorsitzImKollegium = .erster ∧ vorsitzImKollegium ≠ .zweiter ∧ vorsitzImKollegium ≠ .dritter := by decide

/-- Auch ohne die Mitwirkung eines oder zweier Präsidenten ist ein Beschluss möglich (Abs 3: „beschlussfähig“): Wirkt wenigstens einer mit, ist das Ergebnis bestimmt. -/
theorem kollegium_beschlussfaehig (a b c : Option Bool) (h : a ≠ none ∨ b ≠ none ∨ c ≠ none) : (kollegiumBeschluss a b c).isSome = true := by
  rcases a with _ | a <;> rcases b with _ | b <;> rcases c with _ | c <;> simp at h <;> (try cases a) <;> (try cases b) <;> (try cases c) <;> decide

/-- Bei Stimmengleichheit zwischen zwei Mitwirkenden entscheidet die Stimme des ranghöheren, gleich wie sie lautet. -/
theorem gleichstand_ranghoeher (x : Bool) :
    kollegiumBeschluss (some x) (some (!x)) none = some x ∧ kollegiumBeschluss (some x) none (some (!x)) = some x ∧
    kollegiumBeschluss none (some x) (some (!x)) = some x := by
  cases x <;> decide

/-- Art 64 Abs 4: Ist die Stelle dauernd erledigt, hat die Bundesregierung sofort die Wahl anzuordnen (`some true`); sonst gilt die Pflicht nicht (`none`).
    @key art64/abs4 -/
def wahlAnzuordnen (dauerndErledigt : Bool) : Option Bool :=
  if dauerndErledigt then some true else none

/-! ### Art 65 und 66: Befugnisse -/

/-- Die Art des Staatsvertrages für Art 65 Abs 1 Satz 2 und Art 66 Abs 2 und 3. -/
structure Vertragsart where
  /-- Fällt unter Art 50. -/
  unterArt50 : Bool
  /-- Ist ein Staatsvertrag der Länder gemäß Art 16 Abs 1. -/
  gemaessArt16Abs1 : Bool
  /-- Ist gesetzändernd. -/
  gesetzaendernd : Bool
  /-- Ist gesetzesergänzend. -/
  gesetzesergaenzend : Bool
  deriving DecidableEq, Repr

/-- Art 65 Abs 1 Satz 2: Der Bundespräsident kann anlässlich des Abschlusses eines nicht unter Art 50 fallenden Staatsvertrages oder eines Staatsvertrages gemäß Art 16 Abs 1, der
    weder gesetzändernd noch gesetzesergänzend ist, anordnen, dass er durch Verordnungen zu erfüllen ist. Das Modell liest den Relativsatz „der weder … noch …“ nur auf den zweiten
    Fall bezogen (Wortlautfrage). Fehlen die Voraussetzungen, gibt der Satz die Befugnis nicht (`offen`: ob sie sich aus einer anderen Bestimmung ergibt, sagt er nicht).
    @key art65/abs1/satz2 -/
def verordnungsanordnung (v : Vertragsart) : Wertung :=
  if !v.unterArt50 || (v.gemaessArt16Abs1 && !v.gesetzaendernd && !v.gesetzesergaenzend) then ja else offen

/-- Grenzfälle: Ein Vertrag außerhalb von Art 50 genügt; ein Vertrag unter Art 50 nur als Länder-Vertrag ohne gesetzändernde oder gesetzesergänzende Wirkung. -/
theorem verordnungsanordnung_faelle :
    verordnungsanordnung ⟨false, false, false, false⟩ = ja ∧ verordnungsanordnung ⟨true, false, false, false⟩ = offen ∧
    verordnungsanordnung ⟨true, true, false, false⟩ = ja ∧ verordnungsanordnung ⟨true, true, true, false⟩ = offen ∧
    verordnungsanordnung ⟨true, true, false, true⟩ = offen := by decide

/-- Die Gegenstände, auf die sich die Gnade nach Art 65 Abs 2 lit c erstrecken kann. -/
inductive Gegenstand where
  /-- Eine von einem Gericht rechtskräftig verhängte Strafe (Begnadigung, Milderung, Umwandlung, Nachsicht von Rechtsfolgen, Tilgung). -/
  | gerichtsstrafe
  /-- Das strafgerichtliche Verfahren bei einer von Amts wegen zu verfolgenden strafbaren Handlung (Niederschlagung). -/
  | strafverfahrenVonAmtsWegen
  /-- Eine Ordnungsstrafe der Zivilgerichte. -/
  | ordnungsstrafeZivilgericht
  /-- Etwas anderes. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Art 65 Abs 2 lit c: Das Gnadenrecht gilt „für Einzelfälle“ bei rechtskräftig verhängten Gerichtsstrafen und für die Niederschlagung des strafgerichtlichen Verfahrens bei Offizialdelikten (`ja`).
    Es erstreckt sich nicht auf Ordnungsstrafen der Zivilgerichte (OGH RS0037316, `nein`). Eine allgemeine Maßnahme oder anderes sagt der Text nicht (`offen`).
    @key art65/abs2/litc -/
def gnadenrechtErstreckt (einzelfall : Bool) : Gegenstand → Wertung
  | .gerichtsstrafe | .strafverfahrenVonAmtsWegen => if einzelfall then ja else offen
  | .ordnungsstrafeZivilgericht => nein
  | .sonstiger => offen

/-- Die Gnade im Einzelfall erfasst Gerichtsstrafen und die Niederschlagung, nie Ordnungsstrafen der Zivilgerichte (auch nicht im Einzelfall). -/
theorem gnade_faelle :
    gnadenrechtErstreckt true .gerichtsstrafe = ja ∧ gnadenrechtErstreckt true .strafverfahrenVonAmtsWegen = ja ∧
    gnadenrechtErstreckt false .gerichtsstrafe = offen ∧ gnadenrechtErstreckt true .ordnungsstrafeZivilgericht = nein ∧
    gnadenrechtErstreckt false .ordnungsstrafeZivilgericht = nein ∧ gnadenrechtErstreckt true .sonstiger = offen := by decide

/-- OGH RS0119620: Auch bereits vollstreckte Strafen können von einer Begnadigung erfasst werden, doch muss die Entschließung dies ausdrücklich anordnen; sonst entfaltet sie auf bereits
    vollzogene Strafen keine Wirkung.
    @key art65/abs2/litc -/
def wirktAufVollzogeneStrafe (ausdruecklichAngeordnet : Bool) : Bool := ausdruecklichAngeordnet

/-- Wann die Tat begangen wurde, die zum Widerruf einer gnadenweisen bedingten Nachsicht führen könnte. -/
inductive Tatzeit where
  /-- Vor dem Gnadenakt, erst später bekannt geworden. -/
  | vorDemGnadenakt
  /-- In der Probezeit. -/
  | inDerProbezeit
  deriving DecidableEq, Repr

/-- Wer entscheidet. -/
inductive Entscheider where
  | bundespraesident
  | gericht
  deriving DecidableEq, Repr

/-- OGH RS0053516 und RS0053519: Bei gnadenweiser bedingter Strafnachsicht entscheidet über den Widerruf wegen einer vor dem Gnadenakt begangenen Tat der Bundespräsident, wegen einer in der
    Probezeit begangenen Tat das Gericht.
    @key art65/abs2/litc -/
def widerrufEntscheidet : Tatzeit → Entscheider
  | .vorDemGnadenakt => .bundespraesident
  | .inDerProbezeit => .gericht

/-- Beide Fälle der Rechtsprechung. -/
theorem widerruf_faelle :
    widerrufEntscheidet .vorDemGnadenakt = .bundespraesident ∧ widerrufEntscheidet .inDerProbezeit = .gericht ∧
    wirktAufVollzogeneStrafe true = true ∧ wirktAufVollzogeneStrafe false = false := by decide

/-- Wer auf der Stufe der Ernennung von Bundesbeamten steht (Art 66 Abs 1). -/
inductive Stufe where
  /-- Der Bundespräsident. -/
  | bundespraesident
  /-- Das zuständige Mitglied der Bundesregierung. -/
  | zustaendigesMitglied
  /-- Ein dem Mitglied nachgeordnetes Organ. -/
  | nachgeordnetesOrgan
  deriving DecidableEq, Repr

/-- Art 66 Abs 1: Der Bundespräsident kann das Recht der Ernennung von Bundesbeamten bestimmter Kategorien den zuständigen Mitgliedern der Bundesregierung übertragen und sie ermächtigen,
    es für bestimmte Kategorien an nachgeordnete Organe weiter zu übertragen. Die Übertragung auf ein Mitglied braucht die Kategorie, die Weiterübertragung die Kategorie und die Ermächtigung.
    Ein anderer Weg steht im Text nicht (`offen`: der Text erlaubt ihn nicht, verbietet ihn aber auch nicht ausdrücklich). Das Recht selbst steht dem Bundespräsidenten nach Art 65 Abs 2 lit a zu.
    @key art65/abs2/lita
    @key art66/abs1 -/
def ernennungsrechtUebertragbar (von nach : Stufe) (bestimmteKategorie ermaechtigtZurWeiterUebertragung : Bool) : Wertung :=
  match von, nach with
  | .bundespraesident, .zustaendigesMitglied => if bestimmteKategorie then ja else offen
  | .zustaendigesMitglied, .nachgeordnetesOrgan => if bestimmteKategorie && ermaechtigtZurWeiterUebertragung then ja else offen
  | _, _ => offen

/-- Die zwei zugelassenen Stufen (beide Seiten); der Sprung auf ein nachgeordnetes Organ ohne Zwischenstufe bleibt offen. -/
theorem uebertragung_faelle :
    ernennungsrechtUebertragbar .bundespraesident .zustaendigesMitglied true false = ja ∧
    ernennungsrechtUebertragbar .bundespraesident .zustaendigesMitglied false false = offen ∧
    ernennungsrechtUebertragbar .zustaendigesMitglied .nachgeordnetesOrgan true true = ja ∧
    ernennungsrechtUebertragbar .zustaendigesMitglied .nachgeordnetesOrgan true false = offen ∧
    ernennungsrechtUebertragbar .bundespraesident .nachgeordnetesOrgan true true = offen := by decide

/-- Wer zum Abschluss ermächtigt wird (Art 66 Abs 2 und 3). -/
inductive Ermaechtigter where
  /-- Die Bundesregierung oder die zuständigen Mitglieder der Bundesregierung. -/
  | bundesregierung
  /-- Die Landesregierung. -/
  | landesregierung
  deriving DecidableEq, Repr

/-- Art 66 Abs 2 und 3: Zum Abschluss bestimmter Kategorien von Staatsverträgen, die weder unter Art 16 Abs 1 noch unter Art 50 fallen, kann der Bundespräsident die Bundesregierung oder
    zuständige Mitglieder ermächtigen (Abs 2); zum Abschluss von Staatsverträgen nach Art 16 Abs 1, die weder gesetzändernd noch gesetzesergänzend sind, die Landesregierung, auf deren
    Vorschlag und mit Gegenzeichnung des Landeshauptmannes (Abs 3). Die Ermächtigung erstreckt sich auch auf die Anordnung nach Art 65 Abs 1 Satz 2. `ja`: alle Voraussetzungen erfüllt; `nein`: die Art
    des Vertrages passt, aber Vorschlag oder Gegenzeichnung fehlen (Abs 3); `offen`: die Art des Vertrages passt nicht (der Text regelt den Fall hier nicht).
    @key art66/abs2
    @key art66/abs3 -/
def ermaechtigungMoeglich (e : Ermaechtigter) (v : Vertragsart) (bestimmteKategorie vorschlagLandesregierung gegenzeichnungLandeshauptmann : Bool) : Wertung :=
  match e with
  | .bundesregierung => if bestimmteKategorie && !v.gemaessArt16Abs1 && !v.unterArt50 then ja else offen
  | .landesregierung =>
    if v.gemaessArt16Abs1 && !v.gesetzaendernd && !v.gesetzesergaenzend then
      (if vorschlagLandesregierung && gegenzeichnungLandeshauptmann then ja else nein)
    else offen

/-- Grenzfälle: Abs 2 verlangt einen Vertrag außerhalb von Art 16 Abs 1 und Art 50; Abs 3 einen Länder-Vertrag ohne gesetzändernde oder gesetzesergänzende Wirkung, Vorschlag der Landesregierung und
    Gegenzeichnung des Landeshauptmannes (jede Voraussetzung einzeln). -/
theorem ermaechtigung_faelle :
    ermaechtigungMoeglich .bundesregierung ⟨false, false, false, false⟩ true false false = ja ∧
    ermaechtigungMoeglich .bundesregierung ⟨false, true, false, false⟩ true false false = offen ∧
    ermaechtigungMoeglich .bundesregierung ⟨true, false, false, false⟩ true false false = offen ∧
    ermaechtigungMoeglich .bundesregierung ⟨false, false, false, false⟩ false false false = offen ∧
    ermaechtigungMoeglich .landesregierung ⟨false, true, false, false⟩ true true true = ja ∧
    ermaechtigungMoeglich .landesregierung ⟨false, true, false, false⟩ true false true = nein ∧
    ermaechtigungMoeglich .landesregierung ⟨false, true, false, false⟩ true true false = nein ∧
    ermaechtigungMoeglich .landesregierung ⟨false, true, true, false⟩ true true true = offen ∧
    ermaechtigungMoeglich .landesregierung ⟨false, false, false, false⟩ true true true = offen := by decide

/-! ### Art 68: Verantwortlichkeit des Bundespräsidenten -/

/-- Art 68 Abs 3 (und Abs 4 sinngemäß): Ein Beschluss der Bundesversammlung auf Anklage braucht die Anwesenheit von mehr als der Hälfte der Mitglieder jedes der beiden Vertretungskörper und eine Mehrheit
    von zwei Dritteln der abgegebenen Stimmen. `mBundesrat`: Zahl der Mitglieder des Bundesrates (Parameter); die des Nationalrates steht in `Verfassungsgesetz.mitglieder`. `ja` und `nein`
    zählen die Stimmen der Bundesversammlung insgesamt; mindestens eine Ja-Stimme ist Modellannahme (wie in `Verfassungsgesetz.beschlossen`).
    @key art68/abs3
    @key art68/abs4 -/
def anklageBeschlossen (mBundesrat anwesendNationalrat anwesendBundesrat ja nein : Nat) : Bool :=
  decide (Verfassungsgesetz.mitglieder < 2 * anwesendNationalrat ∧ mBundesrat < 2 * anwesendBundesrat ∧ 0 < ja ∧ 2 * (ja + nein) ≤ 3 * ja)

/-- Grenzfälle bei 183 Mitgliedern des Nationalrates und 50 des Bundesrates: 91 Anwesende im Nationalrat genügen nicht, 92 schon; 25 im Bundesrat nicht, 26 schon (mehr als die Hälfte);
    zwei Drittel: 60 zu 30 reicht, 59 zu 31 nicht. Die Anwesenheit in einem Körper ersetzt die im anderen nicht. -/
theorem anklage_grenzen :
    anklageBeschlossen 50 92 26 60 30 = true ∧ anklageBeschlossen 50 91 26 60 30 = false ∧ anklageBeschlossen 50 92 25 60 30 = false ∧
    anklageBeschlossen 50 92 26 59 31 = false ∧ anklageBeschlossen 50 183 50 90 0 = true ∧ anklageBeschlossen 50 183 0 90 0 = false ∧
    anklageBeschlossen 50 0 50 90 0 = false ∧ anklageBeschlossen 50 92 26 0 0 = false := by decide

/-- Art 68 Abs 2: Die Bundesversammlung ist auf Beschluss des Nationalrates oder des Bundesrates vom Bundeskanzler einzuberufen (`some true`); ohne einen solchen Beschluss sagt der Absatz nichts (`none`).
    @key art68/abs2 -/
def bundesversammlungEinzuberufenZurVerantwortung (beschlussNationalrat beschlussBundesrat : Bool) : Option Bool :=
  if beschlussNationalrat || beschlussBundesrat then some true else none

/-- Der Beschluss eines der beiden Körper genügt, ohne Beschluss keine Pflicht. -/
theorem einberufung_verantwortung_faelle :
    bundesversammlungEinzuberufenZurVerantwortung true false = some true ∧ bundesversammlungEinzuberufenZurVerantwortung false true = some true ∧
    bundesversammlungEinzuberufenZurVerantwortung false false = none := by decide

/-- Grenzfälle des Kollegiums und der Wahl: Die Mehrheit gilt auch, wenn der erste Präsident unterliegt (zwei gegen eine Stimme, in beiden Richtungen); bei dauernder Erledigung ist die Wahl
    anzuordnen, sonst gilt die Pflicht nicht. Eine einzige Ja-Stimme genügt für die Anklage, wenn die Anwesenheit stimmt. -/
theorem kollegium_mehrheit_gegen_ersten :
    kollegiumBeschluss (some false) (some true) (some true) = some true ∧ kollegiumBeschluss (some true) (some false) (some false) = some false ∧
    wahlAnzuordnen true = some true ∧ wahlAnzuordnen false = none ∧ anklageBeschlossen 50 183 50 1 0 = true := by decide

end AustrianLawLean.BVG.Bundespraesident
