import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Urteilsfaellung412

/-!
# Beschlüsse, Verkündung und Zustellung (§§ 425, 426 ZPO)

Das Modul erfasst den Zweiten Titel über die Beschlüsse: die Form der Entscheidung, wo kein Urteil zu fällen ist, die Bindung des Gerichts an seine Beschlüsse und die sinngemäße Anwendung des § 412 (§ 425) sowie die Verkündung der in der Verhandlung gefassten Beschlüsse, die Zustellung der schriftlichen Ausfertigung an Anwesende und Abwesende, die sinngemäße Anwendung des § 414 Abs 4 und die Wirkungen der Zustellung (§ 426). Ob ein Beschluss bloß prozessleitender Natur ist und ob die Leitung des Verfahrens die Zustellung erfordert, sind Wertungen der Eingabe.

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 425 (`NOR12020563`), § 426 (`NOR40243672`).

Zitate:
* **§ 425 ZPO:**
  * § 425 Abs 1: „Sofern nach den Bestimmungen dieses Gesetzes nicht ein Urtheil zu fällen ist, erfolgen die Entscheidungen, Anordnungen und Verfügungen durch Beschluss.“
  * § 425 Abs 2: „An seine Beschlüsse ist das Gericht insoweit gebunden, als dieselben nicht bloß processleitender Natur sind.“
  * § 425 Abs 3 Satz 1: „Die Vorschriften des §.“
  * § 425 Abs 3 Satz 2: „412 sind auf Beschlüsse des Gerichtes sinngemäß anzuwenden.“
* **§ 426 ZPO:**
  * § 426 Abs 1 Satz 1: „Alle während der Verhandlung oder Beweisaufnahme vom Senate, von dem Vorsitzenden oder von einem beauftragten oder ersuchten Richter gefassten Beschlüsse sind zu verkünden.“
  * § 426 Abs 1 Satz 2: „Diese Beschlüsse sind den bei der Verkündung anwesenden Parteien in schriftlicher Ausfertigung zuzustellen, wenn der Partei ein Rechtsmittel gegen den Beschluss oder das Recht zur sofortigen Executionsführung auf Grund des Beschlusses zusteht.“
  * § 426 Abs 2: „An Parteien, welche bei der Verkündung nicht anwesend waren, ist in diesen Fällen und nebstdem in allen Fällen, in welchen die Leitung des Verfahrens es erfordert, die Zustellung einer schriftlichen Ausfertigung zu bewirken.“
  * § 426 Abs 2a: „Soweit verkündete Beschlüsse schriftlich abzufassen sind, gilt § 414 Abs. 4 sinngemäß.“
  * § 426 Abs 3: „Wenn die Zustellung einer schriftlichen Ausfertigung nicht zu erfolgen hat, so begründet die mündliche Verkündung die Wirkungen der Zustellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 425 (42 Treffer), § 426 (12 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 425, OLG Graz (zweite Instanz, Rechtssatz RG0000203; nicht OGH) **RG0000203** (`ECLI:AT:OLG0639:2023:RG0000203`, 6R5/23m; 2023-01-25): »1. Eine Kostenentscheidung nach Klagsrückziehung bei Richterwechsel ist kein Anwendungsfall des § 412 ZPO; 2. Das Recht beider Parteien auf Erörterung des schriftlichen Gutachtens besteht unabhängig von dessen Ergebnissen.« Einordnung: Eine Kostenentscheidung nach Klagsrückziehung bei Richterwechsel ist kein Anwendungsfall des § 412; modelliert in `beschlussFassenBefugt`.
* § 425, OGH **RS0040727** (`ECLI:AT:OGH0002:1958:RS0040727`, 1Ob263/58; 5Ob140/73; 7Ob255/75 (7Ob256/75); 2Ob518/77; 1Ob716/81; 6Ob590/83; 1Ob504/90; 1Ob711/89; 6Ob111/19w; 8Ob56/19x; 7Ob13/21v; 1Ob63/23f; 3Ob67/23h; 2Ob31/24h; 7Ob132/24y; 2Ob11/26w; 10ObS12/26a; 8Ob45/26i; 9Ob44/26z; 10ObS89/26z; 2026-10-19): »Für die Beurteilung, ob ein Urteil oder ein Beschluss vorliegt, ist nicht die tatsächlich gewählte, sondern die vom Gesetz vorgesehene Form der Entscheidung maßgebend. Hat also das Erstgericht das Klagebegehren auf Feststellung der außerehelichen Vaterschaft mit Urteil deshalb abgewiesen, weil bereits die Vaterschaft eines anderen Mannes rechtskräftig festgestellt wurde, demnach rechtskräftig entschiedene Streitsache vorliegt, und hat das Berufungsgericht das Ersturteil mit Urteil aus demselben Grunde bestätigt, so liegen in Wirklichkeit zwei übereinstimmende Beschlüsse vor, sodass ein Revisionsrekurs gemäß § 528 ZPO unzulässig ist.« Einordnung: Für die Beurteilung, ob ein Urteil oder ein Beschluss vorliegt, ist die vom Gesetz vorgesehene Form maßgebend, nicht die tatsächlich gewählte; modelliert in `massgeblicheForm`.
* § 425, OGH **RS0041398** (`ECLI:AT:OGH0002:1952:RS0041398`, 3Ob34/52; 2Ob74/58; 5Ob137/63; 1Ob86/69 (1Ob87/69); 5Ob256/70; 8Ob28/71; 4Ob552/72; 3Ob14/75; 4Ob367/76; 4Ob397/78; 1Ob548/80; 7Ob604/85 (7Ob605/85); 1Ob618/92; 1Ob12/93; 2Ob7/00v; 1Ob88/01z; 3Ob153/02z; 3Ob155/04x; 3Ob127/06g; 10Ob10/06b; 5Ob38/07k; 3Ob140/08x; 2Ob19/11z; 1Ob46/15v; 9Ob61/16k; 3Ob211/25p; 2026-03-25): »Auch Beschlüsse sind der materiellen Rechtskraft teilhaft, soweit sie Entscheidungen über materielle Rechtsverhältnisse enthalten.« Einordnung: Beschlüsse sind der materiellen Rechtskraft teilhaft, soweit sie über materielle Rechtsverhältnisse entscheiden; modelliert in `gerichtGebundenAnBeschluss`.
* § 425, OGH **RS0041790** (`ECLI:AT:OGH0002:1977:RS0041790`, 3Ob61/77; 5Ob586/81 (5Ob587/81); 5Ob703/81; 8Ob41/24y; 4Ob53/25k; 5Ob147/25s; 2025-10-30): »Auch fehlerhafte Beschlüsse sind der Rechtskraft fähig. Sie werden bei Unterlassung ihrer Anfechtung rechtskräftig und sind dann für das weitere Verfahren verbindlich.« Einordnung: Auch fehlerhafte Beschlüsse werden bei Unterlassung der Anfechtung rechtskräftig und sind verbindlich; modelliert in `gerichtGebundenAnBeschluss`.
* § 425, OGH **RS0106423** (`ECLI:AT:OGH0002:1996:RS0106423`, 3Ob2359/96z; 3Ob50/19b; 2019-05-23): »Auch Beschlüsse können ihrem Inhalte nach auf Leistung, Feststellung oder Rechtsgestaltung gerichtet sein. Rechtsgestaltend ist ein Beschluß dann, wenn durch den Richterspruch selbst unmittelbar eine Änderung der Rechtslage durch Begründung, Änderung oder Aufhebung von Rechtsverhältnissen herbeigeführt wird. Weist nach Erhebung von Einwendungen gegen Wechselzahlungsaufträge das Gericht die Klage wegen Streitanhängigkeit zurück, so ist mit der Wirksamkeit des Beschlusses rechtsgestaltend der Wechselzahlungsauftrag als Exekutionstitel weggefallen.« Einordnung: Beschlüsse können ihrem Inhalt nach auf Leistung, Feststellung oder Rechtsgestaltung gerichtet sein; Einordnung von Beschlüssen, nicht modelliert; nicht modelliert.
* § 425, OGH **RS0132191** (`ECLI:AT:OGH0002:2018:RS0132191`, 4Ob137/18b; 1Ob110/21i; 2021-06-22): »Die Rückleitung des Aktes an das Erstgericht mit dem Auftrag, der Vorbereitung der Rekursentscheidung dienende Erhebungen (zB zum Vorliegen eines Nichtigkeitsgrundes) vorzunehmen, wird von der Rechtsprechung als interne Verfügung und nicht als verfahrensrechtliche Entscheidung oder Entscheidung über ein Rechtsschutzbegehren angesehen.« Einordnung: Die Rückleitung des Aktes an das Erstgericht zu Erhebungen für die Rekursentscheidung ist eine interne Verfügung, keine anfechtbare Entscheidung; Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 426, OGH **RS0041445** (`ECLI:AT:OGH0002:1977:RS0041445`, 5Ob684/77; 3Ob136/79; 1979-12-12): »Es bestehen keine Bedenken, im Rekursverfahren die Bestimmungen des § 496 Abs 1 und Abs 3 ZPO insoweit analog anzuwenden, daß das Rekursgericht bei nicht vollständiger Erledigung der Sachanträge durch den auch diesbezüglich angefochtenen erstgerichtlichen Beschluß über diese Anträge selbst erkennen kann, wenn dies schon nach der Aktenlage möglich ist und geeignet erscheint die Erledigung zu beschleunigen.« Einordnung: Im Rekursverfahren ist § 496 Abs 1 und 3 analog anwendbar, wenn die Sachanträge nicht vollständig erledigt wurden; Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 426, OGH **RS0041627** (`ECLI:AT:OGH0002:1956:RS0041627`, 7Ob431/56; 6Ob178/61; 7Ob309/64; 8Ob358/64; 8Ob114/70; 1Ob173/73; 10Ob2469/96b; 7Ob291/00w; 3Ob147/01s; 4Ob9/18d; 9Ob55/19g; 2020-04-15): »Eine Beschlußausfertigung liegt nur dann vor, wenn das Schriftstück die Unterschrift des Richters oder unter dessen Unterfertigungsstampiglie die Unterschrift des Leiters der Geschäftsabteilung trägt. Nur ein Schriftstück, das eine Ausfertigung einer gerichtlichen Entscheidung ist, ist eine öffentliche Urkunde, die nach § 292 ZPO vollen Beweis macht. Nur ihre Zustellung setzt den Lauf der Rechtsmittelfrist oder einer Frist, die nach dem Inhalte der Urkunde einer Partei eingeräumt wird, in Gang.« Einordnung: Eine Beschlussausfertigung liegt nur vor, wenn das Schriftstück die Unterschrift des Richters oder (unter Stampiglie) des Leiters der Geschäftsabteilung trägt; Echtheit der Ausfertigung, nicht modelliert; nicht modelliert.
* § 426, OGH **RS0106424** (`ECLI:AT:OGH0002:1996:RS0106424`, 3Ob2359/96z; 9Ob3/18h; 3Ob50/19b; 2019-05-23): »Unter "Ausführung des Beschlusses" ist auch seine allenfalls vorliegende rechtsgestaltende Wirkung zu verstehen; die Rechtsgestaltung tritt nach § 426 Abs 2 ZPO mit der Zustellung an die Parteien ein. Eine mit konstitutiver Wirkung zuerkannte aufschiebende Wirkung eines Rekurses gegen einen rechtsgestaltenden Beschluß ginge daher in Leere.« Einordnung: Die Rechtsgestaltung durch einen Beschluss tritt nach § 426 Abs 2 mit der Zustellung an die Parteien ein; Rechtsgestaltung, nicht eigens modelliert (siehe `wirkungenDerZustellung`); nicht modelliert.
* § 426, OGH **RS0112323** (`ECLI:AT:OGH0002:1999:RS0112323`, 1Ob153/99b; 1999-06-29): »Die Zustellung einer Beschlußausfertigung nach § 79 Abs 4 GOG ist für die Frage der Anfechtbarkeit ohne jede Bedeutung, weil die Wirksamkeit des Beschlusses gemäß § 426 Abs 3 ZPO bereits durch dessen mündliche Verkündung eintritt.« Einordnung: Die Zustellung einer Ausfertigung nach § 79 Abs 4 GOG ist für die Anfechtbarkeit ohne Bedeutung, weil die Wirksamkeit mit der mündlichen Verkündung eintritt; modelliert in `wirkungenDerZustellung`.
* § 426, OGH **RS0122416** (`ECLI:AT:OGH0002:2007:RS0122416`, 1Ob113/07k; 8Ob165/08k; 2009-01-27): »Der Beschluss des Konkursgerichts, mit dem die Frist für die Prüfungsklage festgesetzt wird, ist den bei der Verhinderung nicht anwesenden Konkursgläubigern in schriftlicher Ausfertigung zuzustellen; vorher beginnt die Klagefrist nicht zu laufen.« Einordnung: Der Beschluss des Konkursgerichts über die Frist für die Prüfungsklage ist den nicht anwesenden Gläubigern zuzustellen, vorher beginnt die Klagefrist nicht; Konkursrecht, nicht modelliert; nicht modelliert.
* § 426, OGH **RS0124526** (`ECLI:AT:OGH0002:2009:RS0124526`, 8Ob165/08k; 2009-01-27): »§ 124 ZPO ist auch im Konkursverfahren anzuwenden. Dies hat zur Folge, dass der Beginn richterlicher Fristen auch bei Verkündung des Fristerteilungsbeschlusses hier: nach § 110 Abs 4 KO mangels anderer Festlegung im Beschluss erst mit der Zustellung desselben Beschlusses beginnt, es sei denn, es wäre der Beschluss überhaupt nicht zuzustellen. Macht das Konkursgericht von der nach § 124 ZPO ausdrücklich vorgesehenen Möglichkeit einer abweichenden Anordnung, etwa in dem Sinne, dass die Frist bereits mit der Tagsatzung beginnt, nicht Gebrauch, so kommt die Zweifelsregelung zum Tragen, dass auch für die bei der Verkündung anwesenden Parteien der Fristenlauf erst mit der Zustellung des die Frist anordnenden Beschlusses beginnt, es sei denn, es bedürfte - ausnahmsweise - einer solchen Zustellung nicht.« Einordnung: § 124 ist im Konkursverfahren anzuwenden; der Beginn richterlicher Fristen liegt auch bei Verkündung des Fristerteilungsbeschlusses erst bei der Zustellung; Konkursrecht, nicht modelliert; nicht modelliert.
* § 426, OGH **RS0124527** (`ECLI:AT:OGH0002:2009:RS0124527`, 8Ob165/08k; 2009-01-27): »§ 426 Abs 1 ZPO ist auch im Konkursverfahren anzuwenden. Dabei kommt es für die Frage, ob die Zustellung einer schriftlichen Ausfertigung des mündlich verkündeten Beschlusses (an bei der Verkündung anwesende Parteien) erforderlich ist, nicht darauf an, ob ein zulässiges Rechtsmittel der Partei auch erfolgreich sein wird, sondern nur darauf, ob das Rechtsmittel gegen diesen Beschluss grundsätzlich zulässig ist. Da auch gegen die Fristbestimmung nach § 110 Abs 4 KO grundsätzlich Rekurs erhoben werden kann, ist die Zustellung einer schriftlichen Ausfertigung des mündlich verkündeten Beschlusses nur dann nicht erforderlich, wenn die betreffende Partei (hier: der Masseverwalter) auf die Zustellung verzichtet hat.« Einordnung: Es kommt nicht darauf an, ob das Rechtsmittel erfolgreich sein wird, sondern ob es grundsätzlich zulässig ist; bei Verzicht auf die Zustellung ist sie nicht erforderlich; modelliert in `ausfertigungAnAnwesende`.
* § 426, OGH **RS0124528** (`ECLI:AT:OGH0002:2009:RS0124528`, 8Ob165/08k; 2009-01-27): »Hat der - in der Prüfungstagsatzung anwesende - Masseverwalter auf die Zustellung einer schriftlichen Beschlussausfertigung des mündlich verkündeten Fristbestimmungsbeschlusses nach § 110 Abs 4 KO nicht verzichtet, so beginnt für ihn die Frist zur Erhebung der Klage nach § 110 KO nicht bereits mit der mündlichen Beschlussverkündung in der Tagsatzung, weil es in diesem Fall an den Voraussetzungen für den Beginn des Laufs der Frist nach § 124 ZPO in Verbindung mit § 171 KO mangelt.« Einordnung: Hat der anwesende Masseverwalter nicht auf die Zustellung verzichtet, beginnt die Frist für ihn erst mit der Zustellung; Konkursrecht, nicht modelliert; nicht modelliert.
* § 426, OLG Wien (zweite Instanz, Rechtssatz RW0000522; nicht OGH) **RW0000522** (`ECLI:AT:OLG0009:2000:RW0000522`, 4R180/00w; 2000-10-10): »Der Beschluss kann nicht vor Zustellung an die Parteien angefochten werden (abweichend von SZ 21/2 und JBl.1961, 326).« Einordnung: Ein Beschluss kann nicht vor der Zustellung an die Parteien angefochten werden; Landesgerichts-Rechtssatz, steht in Spannung zu RS0112323 und zu RS0041679 (Rechtsmittel schon ab Bindung); nicht modelliert; nicht modelliert.

Gelesen und als nicht einschlägig gestrichen: Rechtssätze ohne Bezug zur Beschlussform (Bindung an einen Überweisungsbeschluss nach § 44 JN RS0002439, Handlung im Exekutionsverfahren RS0002161, Rekurs gegen Beschluss in Entmündigungssache RS0041450); Rechtssätze zur Rechtskraft in Grundbuchssachen (RS0041511, RS0041483).

## Spannungen

### Anfechtbarkeit des Beschlusses vor der Zustellung
**Art:** Gerichte

**Wortlaut:** § 426 Abs 3 ZPO (`NOR40243672`): „Wenn die Zustellung einer schriftlichen Ausfertigung nicht zu erfolgen hat, so begründet die mündliche Verkündung die Wirkungen der Zustellung.“

**Rechtsprechung:** OLG Wien, Rechtssatz RW0000522 (zweite Instanz): »Der Beschluss kann nicht vor Zustellung an die Parteien angefochten werden (abweichend von SZ 21/2 und JBl.1961, 326).« OGH RS0112323: »Die Zustellung einer Beschlußausfertigung nach § 79 Abs 4 GOG ist für die Frage der Anfechtbarkeit ohne jede Bedeutung, weil die Wirksamkeit des Beschlusses gemäß § 426 Abs 3 ZPO bereits durch dessen mündliche Verkündung eintritt.«

**Modell:** `wirkungenDerZustellung` folgt dem Wortlaut und RS0112323: wo keine Zustellung vorgeschrieben ist, wirkt die Verkündung wie die Zustellung; wo sie vorgeschrieben ist, tritt die Wirkung erst mit ihr ein. Die Anfechtbarkeit vor der Zustellung (RW0000522; für Urteile ab der Bindung nach RS0041679 im Modul zu den Urteilen) ist nicht modelliert; RW0000522 beruht nach eigener Angabe auf einer abweichenden Meinung gegenüber älteren Entscheidungen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Sinngemäße Anwendung des § 412 (§ 425 Abs 3):** Der Text sagt nicht, ob nur Beschlüsse auf Grund mündlicher Verhandlung gemeint sind; das Modell nimmt das an (`beschlussFassenNurMitTeilnahme`; RG0000203: die Kostenentscheidung nach Klagsrückziehung ist kein Fall des § 412).
* **Sinngemäße Anwendung des § 414 Abs 4 (§ 426 Abs 2a):** Welche Sätze des § 414 Abs 4 für Beschlüsse gelten, sagt der Text nicht; das Modell bildet nur die Abfassung durch ein anderes Senatsmitglied ab (`abfassungDesBeschlussesDurchAnderesMitglied`).
* **„In diesen Fällen“ (§ 426 Abs 2):** Der Text verweist für die Abwesenden auf die Fälle des Abs 1 Satz 2 und nennt zusätzlich die Leitung des Verfahrens; das Modell liest beides als ‚Rechtsmittel oder Exekutionsrecht‘ und die Wertung (`ausfertigungAnAbwesende`).

## Befunde

Das Modul `Beschluesse425` bildet § 425, § 426 in 9 Definitionen und Typen ab; alle 8 Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Form und Bindung (`form_beispiele`, `bindung_beispiele`, `bindung_monoton`, `richterwechsel_beschluss_beispiele`):** Die vom Gesetz vorgesehene Form ist maßgebend, nicht die gewählte; die Bindung an Beschlüsse besteht, soweit sie nicht bloß prozessleitend sind; § 412 gilt sinngemäß für Beschlüsse auf Grund mündlicher Verhandlung.
* **Verkündung und Zustellung (`zustellung_beispiele`, `zustellung_abwesende_monoton`, `wirkungen_beispiele`):** Verkündung der in der Verhandlung gefassten Beschlüsse; Zustellung an Anwesende bei Rechtsmittel oder Exekutionsrecht und an Abwesende; Wirkung der Zustellung durch die Verkündung, wo keine Zustellung vorgeschrieben ist.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, Voraussetzung feststehend verfehlt oder Verbot = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* ‚Bloß prozessleitender Natur‘ und die Erforderlichkeit der Zustellung für die Leitung des Verfahrens sind Wertungen der Eingabe.
* Ob ein Rechtsmittel gegen den Beschluss grundsätzlich zulässig ist, nicht ob es Erfolg hätte, entscheidet über die Zustellung an Anwesende (OGH RS0124527).

## Nicht modelliert

Nicht abgebildet ist die Übertragung von § 412 Abs 2 (neue Verhandlung bei Wechsel in der Besetzung) auf Beschlüsse: § 425 Abs 3 ordnet die sinngemäße Anwendung des § 412 an, das Modell überträgt nur Abs 1 (`beschlussFassenNurMitTeilnahme`). Nicht abgebildet sind außerdem die Rechtskraft der Beschlüsse in einzelnen Verfahren (Grundbuchssachen RS0041511, RS0041483, Überweisungsbeschluss RS0002439), die Konkursfragen zur Zustellung (RS0122416, RS0124526, RS0124528), die Echtheit der Beschlussausfertigung (RS0041627), die Einordnung rechtsgestaltender Beschlüsse (RS0106423, RS0106424), die Rechtsmittelfragen (interne Verfügung RS0132191, Rekursverfahren RS0041445) und die Anfechtung vor der Zustellung (RW0000522, Spannung oben). Die Rechtssätze zum Exekutionsverfahren und zur Entmündigungssache sind als nicht einschlägig gestrichen.

## Mutationstest

Prüfung mit `tools/mutiere.py` (18. Dezember 2026, `-j 2`): 24 Mutanten, 24 gültig, 23 getötet, 1 überlebt, 0 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (4 von 8):** `gewaehlte_form_unerheblich`, `bindung_beispiele`, `bindung_monoton`, `zustellung_abwesende_monoton`. Jeder ist durch mindestens einen Handmutanten gebrochen (Handmutanten der Definitionen ohne gültigen Mutanten oder gezielte Mutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (1):** `gerichtGebundenAnBeschluss`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen, Bool-Literale tauschen; `befugnis` und `Ausgang.ausWertung`, `Wertung.und` und `Wertung.oder` gegeneinander tauschen, `Wertung.nicht` und `!` weglassen): 2 gebildet, 1 gültig, 1 getötet, 0 überlebt.
* **Überlebende (1), alle gleichwertig:** 1 Vertauschung der beiden Bool-Argumente von `abfassungDurchAnderesMitglied` in `abfassungDesBeschlussesDurchAnderesMitglied` (das `&&` darin ist kommutativ).
* **Gezielte Handmutanten (3, alle getötet):**
  * `massgeblicheForm`: gewählte Form wirksam: bricht `form_beispiele`, `gewaehlte_form_unerheblich`.
  * `gerichtGebundenAnBeschluss`: offen entschieden: bricht `bindung_beispiele`, `bindung_monoton`.
  * `ausfertigungAnAbwesende`: offen entschieden: bricht `zustellung_abwesende_monoton`, `zustellung_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 425, 426 ZPO, OLG RG0000203, OGH RS0040727, RS0041398, RS0041790, RS0112323, RS0124527 | `form_beispiele`, `bindung_beispiele`, `bindung_monoton`, `richterwechsel_beschluss_beispiele`, `zustellung_beispiele`, `zustellung_abwesende_monoton`, `wirkungen_beispiele`

namespace AustrianLawLean.ZPO.Beschluesse425

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Beschlüsse (§ 425) -/

/-- Die Form einer gerichtlichen Entscheidung. -/
inductive Form425 where
  | urteil
  | beschluss
  deriving DecidableEq, Repr

/-- **§ 425 Abs 1:** Sofern nach den Bestimmungen der ZPO nicht ein Urteil zu fällen ist, erfolgen die Entscheidungen, Anordnungen und Verfügungen durch Beschluss. Maßgebend ist nicht die vom Gericht tatsächlich
    gewählte, sondern die vom Gesetz vorgesehene Form (OGH RS0040727): die gewählte Form ändert nichts (Satz `gewaehlte_form_unerheblich`).
    * @key p425/abs1 -/
def massgeblicheForm (urteilVorgeschrieben : Bool) (_gewaehlteForm : Form425) : Form425 :=
  if urteilVorgeschrieben then .urteil else .beschluss

/-- **§ 425 Abs 2:** An seine Beschlüsse ist das Gericht insoweit gebunden, als sie nicht bloß prozessleitender Natur sind (`besteht` bei Nicht-Prozessleitung; Wertung der Abgrenzung); ist der Beschluss
    prozessleitend, regelt der Absatz keine Bindung (`nichtGeregelt`). Beschlüsse, die über materielle Rechtsverhältnisse entscheiden, erwachsen in materielle Rechtskraft, auch fehlerhafte Beschlüsse werden bei
    Unterlassung der Anfechtung rechtskräftig (OGH RS0041398, RS0041790).
    * @key p425/abs2 -/
def gerichtGebundenAnBeschluss (prozessleitend : Wertung) : Ausgang := Ausgang.ausWertung (Wertung.nicht prozessleitend)

/-- **§ 425 Abs 3:** Die Vorschriften des § 412 sind auf Beschlüsse des Gerichts sinngemäß anzuwenden: ein auf Grund mündlicher Verhandlung gefasster Beschluss kann nur von den Richtern gefasst werden, die an der
    Verhandlung teilgenommen haben (`Urteilsfaellung412.urteilFaellenNurMitTeilnahme`): Ohne Teilnahme ist das Fassen `ausgeschlossen`, mit Teilnahme regelt die Vorschrift nichts weiter (`nichtGeregelt`; die Teilnahme ist
    notwendige, nicht hinreichende Bedingung). Beschlüsse ohne mündliche Verhandlung sind davon nicht erfasst (`nichtGeregelt`; die Kostenentscheidung nach Klagsrücknahme bei Richterwechsel ist
    kein Anwendungsfall des § 412, OLG Graz, Rechtssatz RG0000203). Die Regel des § 412 Abs 2 (neue Verhandlung bei Besetzungswechsel) ist über ‚sinngemäß‘ nicht übertragen (siehe ‚Nicht modelliert‘).
    * @key p425/abs3/satz1
    * @key p425/abs3/satz2 -/
def beschlussFassenNurMitTeilnahme (aufGrundMuendlicherVerhandlung anVerhandlungTeilgenommen : Bool) : Ausgang :=
  if aufGrundMuendlicherVerhandlung then AustrianLawLean.ZPO.Urteilsfaellung412.urteilFaellenNurMitTeilnahme anVerhandlungTeilgenommen else .nichtGeregelt

/-! ## Verkündung und Zustellung der Beschlüsse (§ 426) -/

/-- **§ 426 Abs 1 Satz 1:** Alle während der Verhandlung oder Beweisaufnahme vom Senat, vom Vorsitzenden oder von einem beauftragten oder ersuchten Richter gefassten Beschlüsse sind zu verkünden (`besteht`); sonst
    regelt der Satz nichts.
    * @key p426/abs1/satz1 -/
def beschlussZuVerkuenden (waehrendVerhandlungOderBeweisaufnahme : Bool) : Ausgang :=
  if waehrendVerhandlungOderBeweisaufnahme then .besteht else .nichtGeregelt

/-- **§ 426 Abs 1 Satz 2:** Diese Beschlüsse sind den bei der Verkündung anwesenden Parteien in schriftlicher Ausfertigung zuzustellen (`besteht`), wenn der Partei ein Rechtsmittel gegen den Beschluss oder das Recht
    zur sofortigen Exekutionsführung auf Grund des Beschlusses zusteht. Es kommt nicht darauf an, ob das Rechtsmittel erfolgreich sein wird, sondern nur darauf, ob es grundsätzlich zulässig ist (OGH RS0124527);
    verzichtet die Partei auf die Zustellung, ist sie nicht erforderlich (`ausgeschlossen`). Sonst regelt der Satz nichts.
    * @key p426/abs1/satz2 -/
def ausfertigungAnAnwesende (parteiAnwesend rechtsmittelGrundsaetzlichZulaessig sofortigeExekutionMoeglich verzichtAufZustellung : Bool) : Ausgang :=
  if !parteiAnwesend then .nichtGeregelt
  else if !(rechtsmittelGrundsaetzlichZulaessig || sofortigeExekutionMoeglich) then .nichtGeregelt
  else if verzichtAufZustellung then .ausgeschlossen
  else .besteht

/-- **§ 426 Abs 2:** An Parteien, die bei der Verkündung nicht anwesend waren, ist in diesen Fällen (Rechtsmittel oder Exekutionsrecht) und außerdem in allen Fällen, in denen die Leitung des Verfahrens es erfordert
    (Wertung), die Zustellung einer schriftlichen Ausfertigung zu bewirken (`besteht`); war die Partei anwesend, regelt der Absatz nichts.
    * @key p426/abs2 -/
def ausfertigungAnAbwesende (parteiAnwesend rechtsmittelOderExekutionsrecht : Bool) (leitungDesVerfahrensErfordert : Wertung) : Ausgang :=
  if parteiAnwesend then .nichtGeregelt
  else if rechtsmittelOderExekutionsrecht then .besteht
  else Ausgang.ausWertung leitungDesVerfahrensErfordert

/-- **§ 426 Abs 2a:** Soweit verkündete Beschlüsse schriftlich abzufassen sind, gilt § 414 Abs 4 sinngemäß: Ist das mit der Abfassung eines in Gegenwart aller Parteien verkündeten Beschlusses betraute Mitglied eines Senats
    dauernd verhindert, hat ein anderes Mitglied ihn abzufassen (`Urteilsfaellung412.abfassungDurchAnderesMitglied`). Die übrigen Sätze des § 414 Abs 4 (Abfassung durch einen anderen Richter, nicht gefällt) sind nicht übertragen,
    weil unklar ist, was für Beschlüsse sinngemäß gelten soll (Wortlautfrage).
    * @key p426/abs2a -/
def abfassungDesBeschlussesDurchAnderesMitglied (inGegenwartAllerParteienVerkuendet betrautesMitgliedDauerndVerhindert : Bool) : Ausgang :=
  AustrianLawLean.ZPO.Urteilsfaellung412.abfassungDurchAnderesMitglied inGegenwartAllerParteienVerkuendet betrautesMitgliedDauerndVerhindert

/-- **§ 426 Abs 3:** Wenn die Zustellung einer schriftlichen Ausfertigung nicht zu erfolgen hat, begründet die mündliche Verkündung die Wirkungen der Zustellung (`besteht`, wenn verkündet; Wirksamkeit mit der Verkündung,
    OGH RS0112323); sonst regelt der Absatz nichts. Ist die Zustellung vorgeschrieben, tritt die Wirkung mit der Zustellung ein (`besteht`, solange nicht zugestellt: `ausgeschlossen`).
    * @key p426/abs3 -/
def wirkungenDerZustellung (zustellungVorgeschrieben verkuendet zugestellt : Bool) : Ausgang :=
  if zustellungVorgeschrieben then (if zugestellt then .besteht else .ausgeschlossen)
  else if verkuendet then .besteht else .nichtGeregelt

/-! ## Sätze und Beispiele -/

/-- Die vom Gericht gewählte Form ändert nichts: maßgebend ist die vom Gesetz vorgesehene (RS0040727). Definition ausgesprochen, Beweis `rfl`. -/
theorem gewaehlte_form_unerheblich (u : Bool) (a b : Form425) : massgeblicheForm u a = massgeblicheForm u b := by
  cases u <;> rfl

/-- Form der Entscheidung. -/
theorem form_beispiele :
    massgeblicheForm true .beschluss = .urteil ∧ massgeblicheForm false .urteil = .beschluss ∧
    massgeblicheForm false .beschluss = .beschluss ∧ massgeblicheForm true .urteil = .urteil := by decide

/-- Bindung an Beschlüsse: nicht bei bloß prozessleitenden. -/
theorem bindung_beispiele :
    gerichtGebundenAnBeschluss .nein = .besteht ∧ gerichtGebundenAnBeschluss .ja = .nichtGeregelt ∧
    gerichtGebundenAnBeschluss .offen = .offen := by decide

/-- Die Bindung ist monoton in der Wertung der Prozessleitung. -/
theorem bindung_monoton : Monoton gerichtGebundenAnBeschluss := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases z <;> cases z' <;> revert h <;> decide

/-- Richterwechsel bei Beschlüssen. -/
theorem richterwechsel_beschluss_beispiele :
    beschlussFassenNurMitTeilnahme true true = .nichtGeregelt ∧ beschlussFassenNurMitTeilnahme true false = .ausgeschlossen ∧
    beschlussFassenNurMitTeilnahme false false = .nichtGeregelt ∧ beschlussFassenNurMitTeilnahme false true = .nichtGeregelt := by decide

/-- Verkündung und Zustellung: bei Rechtsmittel oder Exekutionsmöglichkeit; bei Verzicht nicht; für Abwesende immer in diesen Fällen, sonst je nach Verfahrensleitung. -/
theorem zustellung_beispiele :
    beschlussZuVerkuenden true = .besteht ∧ beschlussZuVerkuenden false = .nichtGeregelt ∧
    ausfertigungAnAnwesende true true false false = .besteht ∧ ausfertigungAnAnwesende true false true false = .besteht ∧
    ausfertigungAnAnwesende true false false false = .nichtGeregelt ∧ ausfertigungAnAnwesende true true false true = .ausgeschlossen ∧
    ausfertigungAnAnwesende false true true false = .nichtGeregelt ∧
    ausfertigungAnAbwesende false true .nein = .besteht ∧ ausfertigungAnAbwesende false false .ja = .besteht ∧
    ausfertigungAnAbwesende false false .nein = .nichtGeregelt ∧ ausfertigungAnAbwesende false false .offen = .offen ∧
    ausfertigungAnAbwesende true true .ja = .nichtGeregelt := by decide

/-- Die Zustellung an Abwesende ist monoton in der Wertung der Verfahrensleitung. -/
theorem zustellung_abwesende_monoton (a r : Bool) : Monoton (fun w : Wertung => ausfertigungAnAbwesende a r w) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases a <;> cases r <;> cases z <;> cases z' <;> revert h <;> decide

/-- Wirkungen der Zustellung: durch die Verkündung, wo keine Zustellung vorgeschrieben ist; sonst erst mit der Zustellung. Abfassung durch ein anderes Mitglied. -/
theorem wirkungen_beispiele :
    wirkungenDerZustellung false true false = .besteht ∧ wirkungenDerZustellung false false false = .nichtGeregelt ∧
    wirkungenDerZustellung true true false = .ausgeschlossen ∧ wirkungenDerZustellung true true true = .besteht ∧
    wirkungenDerZustellung true false true = .besteht ∧
    abfassungDesBeschlussesDurchAnderesMitglied true true = .besteht ∧ abfassungDesBeschlussesDurchAnderesMitglied false true = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Beschluesse425
