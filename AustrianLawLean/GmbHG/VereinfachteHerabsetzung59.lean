import AustrianLawLean.GmbHG.Kapitalherabsetzung54
import AustrianLawLean.UGB.EigenkapitalGuV

/-!
# Vereinfachte Herabsetzung des Stammkapitals (§§ 59, 60 GmbHG)

Das Modul erfasst die vereinfachte Herabsetzung des Stammkapitals zur Deckung eines sonst auszuweisenden Bilanzverlusts: Zweck, Beschluss, Anmeldung und Eintragung, die sinngemäß geltenden §§ 183 und 185 bis 188 AktG (vorweg aufzulösende Rücklagen, Einstellung zu hoch angenommener Verluste, Höchstbetrag der Einstellung in die gebundenen Rücklagen, Beschränkung der Gewinnausschüttung mit dem Gläubigerschutz, Rückwirkung im Jahresabschluss mit der Eintragungsfrist von drei Monaten) und die Verwendung der gewonnenen Beträge (§ 59), dazu die zugleich beschlossene Erhöhung des Stammkapitals mit ihrer Rückwirkung, Mindestzahlung, Bankkonto, Bindung der Übernahmserklärung, Eintragungsfrist und die sinngemäß geltenden §§ 190 und 191 AktG (§ 60). Die AktG-Bestimmungen sind hier für die GmbH gerechnet; ‚Grundkapital‘ steht für das Stammkapital, der Mindestnennbetrag des § 7 AktG für den des § 6 Abs 1 GmbHG, die Hauptversammlung für die Generalversammlung. Die Fristbausteine, die Anmeldung und das Verfahren nach § 11 kommen aus `GmbHG.Kapitalherabsetzung54`, die Mindestzahlung aus `GmbHG.Anmeldung9`, die gebundenen Rücklagen aus `UGB.EigenkapitalGuV`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 59 (`NOR12160328`), § 60 (`NOR12160329`).

Zitate:
* **§ 59 GmbHG:**
  * § 59 Abs 1 Satz 1: „Eine Herabsetzung des Stammkapitals, die dazu dienen soll, einen sonst auszuweisenden Bilanzverlust zu decken und allenfalls Beträge in die gebundene Kapitalrücklage einzustellen, kann in vereinfachter Form vorgenommen werden.“
  * § 59 Abs 1 Satz 2: „Im Beschluß ist festzusetzen, daß die Herabsetzung zu diesen Zwecken stattfindet.“
  * § 59 Abs 1 Satz 3: „Dieser Beschluß kann nur auf Grund eines Beschlusses auf Abänderung des Gesellschaftsvertrags erfolgen.“
  * § 59 Abs 1 Satz 4: „Die Herabsetzung des Stammkapitals ist von sämtlichen Geschäftsführern zum Firmenbuch anzumelden.“
  * § 59 Abs 1 Satz 5: „Das Gericht hat unter sinngemäßer Anwendung des § 11 über die Eintragung zu beschließen.“
  * § 59 Abs 1 Satz 6: „Die §§ 183 und 185 bis 188 AktG gelten sinngemäß.“
  * § 59 Abs 1 Satz 7: „Bei Anwendung des § 187 Abs. 2 AktG ist jedoch den bekannten Gläubigern eine unmittelbare Mitteilung zu machen.“
  * § 59 Abs 2 Satz 1: „Die Beträge, die aus der Auflösung der Rücklagen und aus der Kapitalherabsetzung gewonnen werden, dürfen nicht zu Zahlungen an die Gesellschafter und nicht dazu verwendet werden, die Gesellschafter von der Verpflichtung zur Leistung von Einlagen zu befreien.“
  * § 59 Abs 2 Satz 2: „Diese Beträge dürfen nur zur Abdeckung eines sonst auszuweisenden Bilanzverlustes und allenfalls zur Einstellung von Beträgen in die gebundene Kapitalrücklage verwendet werden; dies ist nur zulässig, soweit die Einstellung im Beschluß als Zweck der Herabsetzung angegeben ist.“
* **§ 60 GmbHG:**
  * § 60 Abs 1 Satz 1: „Wird die vereinfachte Kapitalherabsetzung gemäß § 59 in sinngemäßer Anwendung des § 188 AktG und zugleich mit der Herabsetzung des Stammkapitals eine Erhöhung des Stammkapitals beschlossen, so kann auch die Kapitalerhöhung in dem Jahresabschluß als vollzogen berücksichtigt werden.“
  * § 60 Abs 1 Satz 2: „Die Beschlußfassung ist nur zulässig, wenn die neuen Stammeinlagen übernommen, keine Sacheinlagen bedungen sind und wenn auf jede erhöhte Stammeinlage die Mindestzahlung gemäß § 10 Abs. 1 geleistet ist.“
  * § 60 Abs 1 Satz 3: „Die Zahlung kann auch auf ein Bankkonto des Übernehmers geleistet werden, wenn sich die Bank für die Dauer der Verbindlichkeit der Übernahmserklärung unwiderruflich verpflichtet, den eingezahlten Betrag (samt Zinsen) bei Nachweis der Eintragung der Kapitalerhöhung zur freien Verfügung der Gesellschaft zu stellen; über dieses Guthaben kann der Übernehmer vor Ablauf der Frist des Abs. 2 nicht verfügen.“
  * § 60 Abs 1 Satz 4: „Davon ausgenommen sind Verfügungen des Übernehmers zur Deckung von Abgaben, Gebühren und Kosten der Kapitalerhöhung.“
  * § 60 Abs 1 Satz 5: „Das Guthaben ist nicht pfändbar.“
  * § 60 Abs 1 Satz 6: „Der Nachweis der Übernahme der erhöhten Stammeinlagen und der Einzahlung ist dem Notar zu erbringen, der den Beschluß über die Erhöhung des Stammkapitals beurkundet.“
  * § 60 Abs 1 Satz 7: „Hat der Übernehmer erklärt, daß die Übernahmserklärung unverbindlich wird, wenn die Erhöhung des Stammkapitals nicht bis zu einem bestimmten Zeitpunkt eingetragen worden ist, so kann dieser Zeitpunkt frühestens für den sechzigsten Tag nach der Übernahmserklärung festgesetzt werden.“
  * § 60 Abs 2 Satz 1: „Sämtliche Beschlüsse sind unwirksam, wenn die Beschlüsse über die Herabsetzung des Stammkapitals und über die Erhöhung des Stammkapitals nicht binnen drei Monaten nach der Beschlußfassung in das Firmenbuch eingetragen worden sind; der Lauf der Frist ist gehemmt, solange eine Klage gemäß § 41 anhängig ist oder eine zur Herabsetzung des Stammkapitals oder dessen Erhöhung beantragte behördliche oder gerichtliche Genehmigung noch nicht erteilt ist.“
  * § 60 Abs 2 Satz 2: „Die Beschlüsse über die Herabsetzung und Erhöhung des Stammkapitals sind gemeinsam in das Firmenbuch einzutragen.“
  * § 60 Abs 3: „Die §§ 190 und 191 AktG sind sinngemäß anzuwenden.“
* **Verweisziel des § 59 Abs 1 Satz 6 (AktG, Gesetzesnummer `10002070`, `NOR40109304`):**
  * § 183 AktG: „Die vereinfachte Kapitalherabsetzung ist nur zulässig, nachdem der zehn vom Hundert des nach der Herabsetzung verbleibenden Grundkapitals übersteigende Teil der gebundenen Rücklagen (§ 229 UGB) und alle nicht gebundenen Kapitalrücklagen sowie alle satzungsmäßigen und andere Gewinnrücklagen vorweg aufgelöst sind.“
* **Verweisziel des § 59 Abs 1 Satz 6 (AktG, Gesetzesnummer `10002070`, `NOR12039587`):**
  * § 185 AktG: „Ergibt sich bei Aufstellung des Jahresabschlusses für das Geschäftsjahr, in dem der Beschluß über die Kapitalherabsetzung gefaßt wurde, oder für eines der beiden folgenden Geschäftsjahre, daß die Verluste in der bei der Beschlußfassung angenommenen Höhe tatsächlich nicht eingetreten oder ausgeglichen waren, so ist der Unterschiedsbetrag in die gebundene Kapitalrücklage einzustellen.“
* **Verweisziel des § 59 Abs 1 Satz 6 (AktG, Gesetzesnummer `10002070`, `NOR40070156`):**
  * § 186 Satz 1 AktG: „Die Beträge, die aus der Auflösung der Rücklagen und aus der Kapitalherabsetzung gewonnen werden, dürfen in die gebundenen Rücklagen nur eingestellt werden, soweit diese zehn vom Hundert des Grundkapitals nicht übersteigen; als Grundkapital gilt dabei der Nennbetrag, der sich durch die Herabsetzung ergibt, mindestens aber der nach § 7 zulässige Mindestnennbetrag.“
  * § 186 Satz 2 AktG: „Bei der Bemessung der zulässigen Höhe bleiben Beträge, die nach der Beschlußfassung über die Kapitalherabsetzung nach § 229 Abs. 2 Z 2 bis 4 UGB in die gebundenen Rücklagen einzustellen sind, auch dann außer Betracht, wenn ihre Zahlung auf einem Beschluß beruht, der zugleich mit dem Beschluß über die Kapitalherabsetzung gefaßt wird.“
* **Verweisziel des § 59 Abs 1 Satz 6 und 7 (AktG, Gesetzesnummer `10002070`, `NOR40119926`):**
  * § 187 Abs 1 AktG: „Gewinn darf nicht ausgeschüttet werden, bevor die gebundenen Rücklagen zehn vom Hundert des Grundkapitals erreicht haben; als Grundkapital gilt dabei der Nennbetrag, der sich durch die Herabsetzung ergibt, mindestens aber der nach § 7 zulässige Mindestnennbetrag.“
  * § 187 Abs 2 Satz 1 AktG: „Die Zahlung eines Gewinnanteils von mehr als vier vom Hundert des Grundkapitals ist erst für ein Geschäftsjahr zulässig, das später als zwei Jahre nach der Beschlußfassung über die Kapitalherabsetzung beginnt.“
  * § 187 Abs 2 Satz 2 AktG: „Dies gilt nicht, wenn die Gläubiger, deren Forderungen vor der Veröffentlichung der Eintragung des Beschlusses begründet worden waren, befriedigt oder sichergestellt sind, soweit sie sich binnen sechs Monaten nach der Veröffentlichung des Jahresabschlusses, auf Grund dessen die Gewinnverteilung beschlossen ist, zu diesem Zweck gemeldet haben; einer Sicherstellung von Gläubigern bedarf es nicht, denen im Insolvenzverfahren ein Recht auf vorzugsweise Befriedigung aus einer nach gesetzlicher Vorschrift zu ihrem Schutz errichteten und staatlich überwachten Deckungsmasse zusteht.“
  * § 187 Abs 2 Satz 3 AktG: „Die Gläubiger sind in der Veröffentlichung des Jahresabschlusses oder in einer gesonderten Bekanntmachung gemäß § 18 auf das Recht, Befriedigung oder Sicherstellung zu verlangen, hinzuweisen.“
  * § 187 Abs 3 AktG: „Die Beträge, die aus der Auflösung von Rücklagen und aus der Kapitalherabsetzung gewonnen sind, dürfen auch nach diesen Vorschriften nicht als Gewinn ausgeschüttet werden.“
* **Verweisziel des § 59 Abs 1 Satz 6 und des § 60 Abs 1 Satz 1 (AktG, Gesetzesnummer `10002070`, `NOR40109309`):**
  * § 188 Abs 1 AktG: „Im Jahresabschluß für das letzte vor der Beschlußfassung über die Kapitalherabsetzung abgelaufene Geschäftsjahr können Grundkapital und Rücklagen in der Höhe ausgewiesen werden, wie sie nach der Kapitalherabsetzung bestehen sollen.“
  * § 188 Abs 2 Satz 1 AktG: „In diesem Fall stellt die Hauptversammlung den Jahresabschluss fest.“
  * § 188 Abs 2 Satz 2 AktG: „Der Beschluss über die Feststellung des Jahresabschlusses ist zugleich mit dem Beschluss über die Kapitalherabsetzung zu fassen.“
  * § 188 Abs 3 AktG: „Die Beschlüsse sind nichtig, wenn der Beschluß über die Kapitalherabsetzung nicht binnen drei Monaten nach der Beschlußfassung in das Firmenbuch eingetragen worden ist; der Lauf der Frist ist gehemmt, solange eine Anfechtungs- oder Nichtigkeitsklage anhängig ist oder eine zur Kapitalherabsetzung beantragte behördliche Genehmigung noch nicht erteilt ist.“
* **Verweisziel des § 60 Abs 3 (AktG, Gesetzesnummer `10002070`, `NOR12039590`):**
  * § 190 AktG: „In den Fällen der §§ 188, 189 sind in der Gewinn- und Verlustrechnung die aus der Kapitalherabsetzung gewonnenen Beträge und allfällige Zuweisungen zu gebundenen Kapitalrücklagen gesondert auszuweisen.“
* **Verweisziel des § 60 Abs 3 (AktG, Gesetzesnummer `10002070`, `NOR40109312`):**
  * § 191 AktG: „Die Veröffentlichung des Jahresabschlusses nach § 277 UGB darf im Fall des § 188 erst nach Eintragung des Beschlusses über die Kapitalherabsetzung, im Fall des § 189 erst ergehen, nachdem die Beschlüsse über die Kapitalherabsetzung und Kapitalerhöhung und die Durchführung der Kapitalerhöhung eingetragen worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 59 (0 Treffer), § 60 (1 Treffer). Der Treffer ist gelesen. Bei § 59 heißen 0 Treffer nur, dass unter „GmbHG §59“ nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 60, OGH **RS0102401** (`ECLI:AT:OGH0002:1996:RS0102401`, 1Ob2014/96z; 1996-04-23): »Die Eintragung eines Generalversammlungsbeschlusses auf Fortsetzung der Gesellschaft im Firmenbuch hat - nur deklarative Wirkung. Ist demnach die Gesellschaft - unbeschadet des im Firmenbuch eingetragenen Fortsetzungsbeschlusses - etwa mangels Erfüllung der materiellrechtlichen Voraussetzungen nicht rechtswirksam fortgesetzt worden, hat sich an deren kraft Gesetzes eingetretenen Zustand der Auflösung nichts geändert. Sie ist gemäß § 89 Abs 1 GmbHG in das Abwicklungsstadium getreten, in dem ihre Vertreter nicht mehr die Geschäftsführer, sondern die Liquidatoren sind, die allerdings gewöhnlich mit den Geschäftsführern identisch sind.« Einordnung: Betrifft die Fortsetzung einer aufgelösten Gesellschaft (Verweis auf eine frühere Fassung des § 60, der damals die Fortsetzung regelte); nicht der Gegenstand des geltenden § 60, nicht modelliert.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung; zu §§ 59 und 60 gibt es keinen einschlägigen Rechtssatz.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Grundkapital des § 187 Abs 2 Satz 1 AktG:** Abs 1 und § 186 bestimmen als Grundkapital den Nennbetrag nach der Herabsetzung, mindestens den Mindestnennbetrag; Abs 2 Satz 1 sagt das nicht. Das Modell nimmt das Stammkapital zur Zeit der Zahlung als Eingabe (`gewinnanteil187`).
* **Gesamtbetrag des § 10 Abs 1 bei § 60 Abs 1 Satz 2:** Der Satz verlangt die Mindestzahlung ‚auf jede erhöhte Stammeinlage‘; ob auch die Mindesteinzahlung von 5 000 Euro insgesamt (§ 10 Abs 1 Satz 2) gilt, sagt er nicht. `beschlussfassungZulaessig60` rechnet beide Lesarten (`Lesart60`), `beschlussfassungOffen60` gibt `offen`, wo sie sich unterscheiden (`lesarten60_unterschied`).
* **Frühester Zeitpunkt des § 60 Abs 1 Satz 7:** Ob ein sechzigster Tag an einem freien Tag verschoben wird, sagt der Text nicht; `zeitpunktZulaessig60` rechnet zwischen keiner Verschiebung und Art 5 EuFrÜb (`zeitpunkt60_feiertag`).
* **Rahmen der Fristen des § 188 Abs 3 AktG und des § 60 Abs 2:** wie zu § 54 Abs 4 Satz 2 in `GmbHG.Kapitalherabsetzung54` (`Kapitalherabsetzung54.eintragungsfristEnde54`, zwischen keiner Verschiebung und Art 5 EuFrÜb). Die Meldefrist des § 187 Abs 2 Satz 2 AktG wie § 55 Abs 2 (zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb).
* **‚im Fall des § 189‘ (§ 191 AktG mit § 60 Abs 3):** Sinngemäß ist das der Fall des § 60; die ‚Durchführung der Kapitalerhöhung‘ hat im GmbHG keine eigene Eintragung, das Modell verlangt die Eintragung beider Beschlüsse (`veroeffentlichungZulaessig191`). Ob § 60 Abs 3 auch die bloße Rückwirkung nach § 188 ohne Erhöhung erfasst, sagt der Text nicht; das Modell rechnet ihn, weil § 191 den Fall des § 188 selbst nennt.
* **gebundene Kapitalrücklage bei kleinen und mittelgroßen GmbH:** § 59 und § 229 Abs 2 Z 4 UGB sprechen von der Einstellung in die gebundene Kapitalrücklage, § 229 Abs 4 UGB verlangt gebundene Rücklagen aber nur bei großen GmbH (`ruecklage59_und_229`).

## Befunde

Das Modul `VereinfachteHerabsetzung59` bildet §§ 59 und 60 mit den sinngemäß geltenden §§ 183, 185 bis 188, 190 und 191 AktG in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Voraussetzungen (`vereinfacht59_beispiele`, `voraussetzung183_grenze`):** Ohne Bilanzverlust regelt § 59 nichts; ohne Beschluss auf Abänderung ausgeschlossen; gebundene Rücklagen von 1 000,01 Euro bei einem neuen Stammkapital von 10 000 Euro: ausgeschlossen (§ 183), 1 000 Euro: Befugnis.
* **Einstellung (`einstellung186_grenze`, `einstellung59_beispiele`, `einstellung185_beispiele`):** Höchstbetrag ein Zehntel des neuen Stammkapitals, mindestens von 10 000 Euro; Beträge nach § 229 Abs 2 Z 2 bis 4 UGB aus dem Beschluss bleiben außer Betracht; ohne Angabe im Beschluss keine Einstellung. Zu hoch angenommene Verluste: Einstellung im Jahr des Beschlusses und den zwei folgenden.
* **Gewinnausschüttung (`gewinn187_grenze`, `gewinnanteil187_beispiele`, `meldefrist187_feiertag`):** Ausschüttung erst ab gebundenen Rücklagen von einem Zehntel; ein Gewinnanteil über 4 % erst für ein Geschäftsjahr, das später als zwei Jahre nach dem Beschluss beginnt, außer die Gläubiger sind befriedigt oder sichergestellt.
* **Rückwirkung und Eintragungsfrist (`rueckwirkung188_beispiele`, `nichtig188_feiertag`, `fristen54_60_abweichung`):** Beschluss am 8. 9. 2026: Die drei Monate des § 188 Abs 3 AktG enden am Feiertag 8. 12. 2026; die Eintragung am 9. 12. ist `offen`, am 10. 12. tritt die Nichtigkeit ein. Bei gleichem Beschlusstag ist die Frist des § 54 Abs 4 Satz 2 (sechs Monate) doppelt so lang wie die des § 60 Abs 2 (drei Monate).
* **Zugleich beschlossene Erhöhung (`beschlussfassung60_grenze`, `zeitpunkt60_feiertag`, `unwirksam60_beispiele`, `guthaben60_beispiele`):** Die Mindestzahlung nach `Anmeldung9.mindesteinzahlung10`: auf eine Stammeinlage von 1 000 Euro 250 Euro; 249,99 Euro ausgeschlossen. Übernahmserklärung am 9. 10. 2026: Der sechzigste Tag ist der Feiertag 8. 12. 2026.
* **Abgleich mit `UGB.EigenkapitalGuV` (`aufloesung59_wie_229`, `ruecklage59_und_229`, `rundung186_und_229`, `gewinn187_wie_229`):** Wann immer die vereinfachte Herabsetzung befugt ist, ist auch die Auflösung gebundener Rücklagen nach § 229 Abs 7 UGB nicht ausgeschlossen. § 186 AktG rundet den Höchstbetrag ab, § 229 Abs 6 UGB den Zielbetrag auf: Bei 10 000,05 Euro sind es 1 000 Euro und 1 000,01 Euro. Die Schwelle des § 187 Abs 1 AktG (‚erreicht‘) deckt sich mit der Aufrundung.
* **Abgleich mit `GmbHG.Generalversammlung34` (`feststellung188_und_35`):** Die Feststellung des Jahresabschlusses ist nach § 35 Abs 1 Z 1 ohnehin der Generalversammlung vorbehalten; § 188 Abs 2 AktG verlangt zusätzlich, sie zugleich mit der Herabsetzung zu fassen.
* **Abgleich mit `GmbHG.Kapitalherabsetzung54` (`anmeldung59_wie_55`, `forderung55_und_187`):** Anmeldung und Eintragung wie bei § 55 Abs 1. Eine Forderung, die am Tag der Veröffentlichung entsteht, erfasst § 55 Abs 2, § 187 Abs 2 Satz 2 AktG (‚vor‘) nicht.

**Annahmen:**

* Kodierung wie in `GmbHG.Kapitalherabsetzung54`: Befugnis, Pflicht oder Rechtsfolge = `besteht`, ‚nur‘, ‚erst‘ und ‚nicht dürfen‘ = `ausgeschlossen`, Schweigen = ‚nicht geregelt‘. Beträge in Cent, Geschäftsjahre als Jahreszahl.
* Bilanzverlust, Rücklagen und Gewinnanteile sind Eingaben; welcher Bilanzverlust ‚sonst auszuweisen‘ wäre, rechnet das Modell nicht.
* Die Fristen rechnen mit `Datum.plusMonate`; die gehemmten Tage sind Eingabe. Eine Eintragung oder Meldung vor dem Beginn ihrer Frist ist eine unmögliche bzw. nicht geregelte Eingabe (`none`).

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, Verzeichnis `~/scratch/mut/gmbhg/VereinfachteHerabsetzung59`): 141 Mutanten, 114 gültig, 110 getötet, 4 überlebt, 27 ungültig (Fehler in einer Definition). Ein erster Lauf ließ vier weitere Mutanten überleben (`≤` statt `<` bei der Eingabe vor dem Beschluss bzw. der Erklärung in `verfuegung60`, `zeitpunktZulaessig60` und `unwirksam60`, `true` statt `false` für § 6a in `beschlussfassungZulaessig60`); sie werden jetzt von `guthaben60_beispiele`, `zeitpunkt60_feiertag`, `unwirksam60_beispiele` und `lesarten60_unterschied` getötet.

* **Nachlauf nach dem Review (`-j 2`, `~/scratch/mut/gmbhg-p3/review`):** `--def beschlussfassungZulaessig60 beschlussfassungOffen60 verfuegung60`: 27 Mutanten, 20 gültig, alle getötet, 7 ungültig.

* **Überlebende (4), alle gleichwertig:** In `vereinfachteHerabsetzung59` sind nicht gebundene Kapitalrücklagen und Gewinnrücklagen vertauscht (`voraussetzung183` verlangt für beide null); in `gemeinsamEingetragen60` sind die Tage vertauscht (Gleichheit ist symmetrisch); in `NeueEinlage60.alsEinlage10` sind Sacheinlage und sofortige Bewirkung geändert, die `Anmeldung9.bareinzahlungGenuegt10` und `Anmeldung9.einzahlungInsgesamtGenuegt10` nicht lesen.
* **Sätze ohne brechenden Mutanten:** keine.
* **Definitionen ohne gültigen Werkzeug-Mutanten oder ohne Killer:** drei Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-Kapitalherabsetzung54/hand` und `~/scratch/gmbhg/tmp-VereinfachteHerabsetzung59/hand`), alle getötet: `zugleichGefasst188` (`≤` statt `=`), `NeueEinlage60.alsEinlage10` (eingezahlter Betrag als Stammeinlage), `gemeinsamEingetragen60` (immer `true`).

## Nicht modelliert

* @nicht-modelliert 10001720/p60/abs1/satz6: Der Nachweis der Übernahme und der Einzahlung gegenüber dem beurkundenden Notar ist ein Beweisvorgang ohne Rechenregel und ohne genannte Folge.

Nicht abgebildet ist außerdem die Fortsetzung der aufgelösten Gesellschaft (RS0102401).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59, 60 GmbHG mit §§ 183, 185 bis 188, 190, 191 AktG | `voraussetzung183_grenze`, `einstellung186_grenze`, `gewinn187_grenze`, `nichtig188_feiertag`, `rundung186_und_229`, `aufloesung59_wie_229`, `beschlussfassung60_grenze`, `zeitpunkt60_feiertag`

namespace AustrianLawLean.GmbHG.VereinfachteHerabsetzung59

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung kombiniere)
open AustrianLawLean.GmbHG.Kapitalherabsetzung54 (rahmenOffen54 eintragungsfristEnde54 nachEintragung57)

/-! ## Voraussetzungen (§ 59 Abs 1 Satz 1 bis 3 mit § 183 AktG) -/

/-- **Basis der Zehntel (§ 186 Satz 1 und § 187 Abs 1 AktG, sinngemäß nach § 59 Abs 1 Satz 6):** ‚als Grundkapital gilt dabei der Nennbetrag, der sich durch die Herabsetzung ergibt, mindestens aber der nach § 7 zulässige Mindestnennbetrag‘; für die GmbH der Mindestnennbetrag des § 6 Abs 1 (`Gesellschaftsvertrag4.mindestStammkapital6`), in Cent.
    * @key 10001720/p59/abs1/satz6 -/
def basis59 (neuesStammkapital : Nat) : Nat :=
  max neuesStammkapital Gesellschaftsvertrag4.mindestStammkapital6

/-- **§ 59 Abs 1 Satz 6 mit § 183 AktG:** Die vereinfachte Herabsetzung ist ‚nur zulässig, nachdem‘ der ein Zehntel des verbleibenden Stammkapitals übersteigende Teil der gebundenen Rücklagen und alle nicht gebundenen Kapitalrücklagen und Gewinnrücklagen aufgelöst sind: notwendige Bedingung. Die Beträge sind die nach der vorweg erfolgten Auflösung (in Cent); hier ohne Mindestnennbetrag (§ 183 nennt ihn nicht).
    * @key 10001720/p59/abs1/satz6 -/
def voraussetzung183 (neuesStammkapital gebundeneRuecklagen nichtGebundeneKapitalruecklagen gewinnruecklagen : Nat) : Ausgang :=
  notwendigeBedingung (Wertung.ofBool
    (decide (10 * gebundeneRuecklagen ≤ neuesStammkapital) && decide (nichtGebundeneKapitalruecklagen = 0) && decide (gewinnruecklagen = 0)))

/-- Die Lage einer vereinfachten Herabsetzung (Pflichtfelder, Beträge in Cent nach der vorweg erfolgten Auflösung). -/
structure Herabsetzung59 where
  /-- Der sonst auszuweisende Bilanzverlust. -/
  bilanzverlust : Nat
  /-- Es liegt ein Beschluss auf Abänderung des Gesellschaftsvertrags vor. -/
  abaenderungsbeschluss : Bool
  /-- Das Stammkapital nach der Herabsetzung. -/
  neuesStammkapital : Nat
  /-- Die verbleibenden gebundenen Rücklagen. -/
  gebundeneRuecklagen : Nat
  /-- Die verbleibenden nicht gebundenen Kapitalrücklagen. -/
  nichtGebundeneKapitalruecklagen : Nat
  /-- Die verbleibenden satzungsmäßigen und anderen Gewinnrücklagen. -/
  gewinnruecklagen : Nat
  deriving DecidableEq, Repr

/-- **§ 59 Abs 1 Satz 1, 3 und 6 (mit § 183 AktG):** Kann das Stammkapital in vereinfachter Form herabgesetzt werden? Ohne sonst auszuweisenden Bilanzverlust dient die Herabsetzung nicht dem Zweck des Satzes 1 (‚nicht geregelt‘: es bleibt die ordentliche Herabsetzung). Mit Bilanzverlust: ‚nur auf Grund eines Beschlusses auf Abänderung‘ (Satz 3) und ‚nur zulässig, nachdem‘ (§ 183 AktG), beides notwendige Bedingungen (`kombiniere`); sind sie erfüllt, Befugnis `besteht` (‚kann‘).
    * @key 10001720/p59/abs1/satz1
    * @key 10001720/p59/abs1/satz3
    * @key 10001720/p59/abs1/satz6 -/
def vereinfachteHerabsetzung59 (h : Herabsetzung59) : Ausgang :=
  if h.bilanzverlust = 0 then .nichtGeregelt
  else match kombiniere (notwendigeBedingung (Wertung.ofBool h.abaenderungsbeschluss))
      (voraussetzung183 h.neuesStammkapital h.gebundeneRuecklagen h.nichtGebundeneKapitalruecklagen h.gewinnruecklagen) with
    | .ausgeschlossen => .ausgeschlossen
    | _ => .besteht

/-- **§ 59 Abs 1 Satz 2:** Setzt der Beschluss fest, dass die Herabsetzung zur Deckung des Bilanzverlusts (und allenfalls zur Einstellung in die gebundene Kapitalrücklage) stattfindet? Tatfrage; die Folge eines Mangels nennt der Satz nicht (die Verwendung für die Einstellung hängt an der Angabe, `verwendung59`).
    * @key 10001720/p59/abs1/satz2 -/
def zweckFestgesetzt59 (verlustdeckungFestgesetzt : Bool) : Bool :=
  verlustdeckungFestgesetzt

/-- **§ 59 Abs 1 Satz 4:** Die Herabsetzung ist von sämtlichen Geschäftsführern anzumelden (wie § 55 Abs 1 Satz 1: `Kapitalherabsetzung54.anmeldungDurchSaemtliche55`).
    * @key 10001720/p59/abs1/satz4 -/
def anmeldungDurchSaemtliche59 (geschaeftsfuehrer anmeldende : Nat) : Option Bool :=
  Kapitalherabsetzung54.anmeldungDurchSaemtliche55 geschaeftsfuehrer anmeldende

/-- **§ 59 Abs 1 Satz 5:** Das Gericht hat unter sinngemäßer Anwendung des § 11 über die Eintragung zu beschließen (wie § 55 Abs 1 Satz 2: `Kapitalherabsetzung54.beschlussUeberEintragung55`).
    * @key 10001720/p59/abs1/satz5 -/
def beschlussUeberEintragung59 (angemeldet : Bool) : Ausgang :=
  Kapitalherabsetzung54.beschlussUeberEintragung55 angemeldet

/-! ## Einstellung in die gebundenen Rücklagen (§ 185 und § 186 AktG) -/

/-- **§ 59 Abs 1 Satz 6 mit § 185 AktG:** Ergibt sich beim Jahresabschluss für das Geschäftsjahr des Beschlusses oder eines der beiden folgenden, dass die Verluste in der angenommenen Höhe nicht eingetreten oder ausgeglichen waren, ist der Unterschiedsbetrag einzustellen: Pflicht `besteht`, wenn der tatsächliche Verlust kleiner ist als der angenommene und das Geschäftsjahr im Fenster liegt; sonst ‚nicht geregelt‘. Ein Geschäftsjahr vor dem des Beschlusses: `none`.
    * @key 10001720/p59/abs1/satz6 -/
def einstellung185 (geschaeftsjahrDesBeschlusses geschaeftsjahr angenommenerVerlust tatsaechlicherVerlust : Nat) : Option Ausgang :=
  if geschaeftsjahr < geschaeftsjahrDesBeschlusses then none
  else if geschaeftsjahr ≤ geschaeftsjahrDesBeschlusses + 2 ∧ tatsaechlicherVerlust < angenommenerVerlust then some .besteht
  else some .nichtGeregelt

/-- **§ 59 Abs 1 Satz 6 mit § 185 AktG:** Der Unterschiedsbetrag, in Cent.
    * @key 10001720/p59/abs1/satz6 -/
def unterschiedsbetrag185 (angenommenerVerlust tatsaechlicherVerlust : Nat) : Nat :=
  angenommenerVerlust - tatsaechlicherVerlust

/-- **§ 59 Abs 1 Satz 6 mit § 186 AktG:** Wie viel aus den gewonnenen Beträgen höchstens in die gebundenen Rücklagen eingestellt werden darf: so viel, dass sie ein Zehntel der Basis (`basis59`) nicht übersteigen (abgerundet auf den Cent). Beträge, die nach dem Beschluss nach § 229 Abs 2 Z 2 bis 4 UGB einzustellen sind, bleiben außer Betracht (Satz 2): Sie werden von den gebundenen Rücklagen abgezogen. Mehr außer Betracht als gebundene Rücklagen ist unmöglich: `none`.
    * @key 10001720/p59/abs1/satz6 -/
def hoechsteEinstellung186 (neuesStammkapital gebundeneRuecklagen davonNach229Z2bis4 : Nat) : Option Nat :=
  if gebundeneRuecklagen < davonNach229Z2bis4 then none
  else some (basis59 neuesStammkapital / 10 - (gebundeneRuecklagen - davonNach229Z2bis4))

/-! ## Verwendung der gewonnenen Beträge (§ 59 Abs 2, § 187 Abs 3 AktG) -/

/-- Wofür die aus der Auflösung der Rücklagen und der Herabsetzung gewonnenen Beträge verwendet werden. -/
inductive Verwendung59 where
  | zahlungAnGesellschafter
  | befreiungVonEinlagen
  | gewinnausschuettung
  | verlustdeckung
  | einstellungInGebundeneKapitalruecklage
  | andere
  deriving DecidableEq, Repr

/-- **§ 59 Abs 2 Satz 1 und 2, § 187 Abs 3 AktG:** Ist die Verwendung zulässig? Zahlungen an die Gesellschafter und die Befreiung von Einlagen ‚dürfen nicht‘ (`ausgeschlossen`); ‚nur‘ zur Verlustdeckung und zur Einstellung, diese ‚nur, soweit‘ im Beschluss als Zweck angegeben: notwendige Bedingungen (erfüllt: ‚nicht geregelt‘); jede andere Verwendung und die Ausschüttung als Gewinn (auch § 187 Abs 3) `ausgeschlossen`.
    * @key 10001720/p59/abs2/satz1
    * @key 10001720/p59/abs2/satz2 -/
def verwendung59 (v : Verwendung59) (einstellungAlsZweckAngegeben : Bool) : Ausgang :=
  match v with
  | .zahlungAnGesellschafter | .befreiungVonEinlagen => ausschlussWenn .ja
  | .verlustdeckung => notwendigeBedingung .ja
  | .einstellungInGebundeneKapitalruecklage => notwendigeBedingung (Wertung.ofBool einstellungAlsZweckAngegeben)
  | .gewinnausschuettung | .andere => notwendigeBedingung .nein

/-- **§ 59 Abs 2 Satz 2 mit § 186 AktG:** Darf der Betrag `betrag` in die gebundene Kapitalrücklage eingestellt werden? Ohne Angabe im Beschluss `ausgeschlossen`; über dem Höchstbetrag des § 186 `ausgeschlossen`; sonst ‚nicht geregelt‘. `none` wie bei `hoechsteEinstellung186`.
    * @key 10001720/p59/abs2/satz2
    * @key 10001720/p59/abs1/satz6 -/
def einstellungZulaessig59 (einstellungAlsZweckAngegeben : Bool) (neuesStammkapital gebundeneRuecklagen davonNach229Z2bis4 betrag : Nat) : Option Ausgang :=
  (hoechsteEinstellung186 neuesStammkapital gebundeneRuecklagen davonNach229Z2bis4).map fun h =>
    kombiniere (verwendung59 .einstellungInGebundeneKapitalruecklage einstellungAlsZweckAngegeben)
      (notwendigeBedingung (Wertung.ofBool (decide (betrag ≤ h))))

/-! ## Gewinnausschüttung (§ 187 AktG, § 59 Abs 1 Satz 7) -/

/-- **§ 59 Abs 1 Satz 6 mit § 187 Abs 1 AktG:** Gewinn darf nicht ausgeschüttet werden, ‚bevor‘ die gebundenen Rücklagen ein Zehntel der Basis (`basis59`) erreicht haben: notwendige Bedingung.
    * @key 10001720/p59/abs1/satz6 -/
def gewinnausschuettung187 (neuesStammkapital gebundeneRuecklagen : Nat) : Ausgang :=
  notwendigeBedingung (Wertung.ofBool (decide (basis59 neuesStammkapital ≤ 10 * gebundeneRuecklagen)))

/-- **§ 59 Abs 1 Satz 6 mit § 187 Abs 2 Satz 1 und 2 AktG:** Ein Gewinnanteil von mehr als vier Hundertstel des Stammkapitals ist ‚erst‘ für ein Geschäftsjahr zulässig, das später als zwei Jahre nach dem Beschluss beginnt: notwendige Bedingung, außer die Gläubiger sind nach Satz 2 befriedigt oder sichergestellt (`ausnahme`, Wertung; `ausnahme187`). Bis zu vier Hundertstel ‚nicht geregelt‘. Das Stammkapital ist Eingabe (Wortlautfrage).
    * @key 10001720/p59/abs1/satz6 -/
def gewinnanteil187 (stammkapital gewinnanteil : Nat) (beschluss geschaeftsjahrsbeginn : Datum) (ausnahme : Wertung) : Ausgang :=
  if 25 * gewinnanteil ≤ stammkapital then .nichtGeregelt
  else notwendigeBedingung (Wertung.oder
    (Wertung.ofBool (decide ((Datum.plusJahre beschluss 2).toTag < geschaeftsjahrsbeginn.toTag))) ausnahme)

/-- **§ 59 Abs 1 Satz 6 mit § 187 Abs 2 Satz 2 AktG (erfasste Forderungen):** Die Forderung ist ‚vor der Veröffentlichung der Eintragung des Beschlusses begründet‘: an einem früheren Tag.
    * @key 10001720/p59/abs1/satz6 -/
def forderungErfasst187 (forderungBegruendet veroeffentlichungDerEintragung : Datum) : Bool :=
  decide (forderungBegruendet.toTag < veroeffentlichungDerEintragung.toTag)

/-- **§ 59 Abs 1 Satz 6 mit § 187 Abs 2 Satz 2 AktG (Meldefrist, offener Rahmen):** sechs Monate nach der Veröffentlichung des Jahresabschlusses, zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb (wie `Kapitalherabsetzung54.meldefristEnde55`).
    * @key 10001720/p59/abs1/satz6 -/
def meldefristEnde187 (k : Fristkalender) (veroeffentlichungDesJahresabschlusses : Datum) : Ende :=
  rahmenOffen54 .abgb903 .art5 k (Datum.plusMonate veroeffentlichungDesJahresabschlusses 6).toTag

/-- **§ 59 Abs 1 Satz 6 mit § 187 Abs 2 Satz 2 AktG:** Meldet sich der Gläubiger binnen sechs Monaten? Vor der Veröffentlichung `none`; am Tag der Veröffentlichung rechtzeitig.
    * @key 10001720/p59/abs1/satz6 -/
def meldungRechtzeitig187 (k : Fristkalender) (veroeffentlichungDesJahresabschlusses meldung : Datum) : Option Wertung :=
  if meldung.toTag < veroeffentlichungDesJahresabschlusses.toTag then none
  else some ((meldefristEnde187 k veroeffentlichungDesJahresabschlusses).rechtzeitig meldung.toTag)

/-- **§ 59 Abs 1 Satz 6 mit § 187 Abs 2 Satz 2 AktG (Ausnahme):** Sind alle erfassten Gläubiger, die sich rechtzeitig gemeldet haben, befriedigt oder sichergestellt? Gläubiger mit einem Vorzugsrecht an einer staatlich überwachten Deckungsmasse brauchen keine Sicherstellung. Zählungen; mehr befriedigte und gedeckte als gemeldete ist unmöglich: `none`.
    * @key 10001720/p59/abs1/satz6 -/
def ausnahme187 (gemeldete befriedigtOderSichergestellt mitDeckungsmasse : Nat) : Option Wertung :=
  if gemeldete < befriedigtOderSichergestellt + mitDeckungsmasse then none
  else some (Wertung.ofBool (decide (befriedigtOderSichergestellt + mitDeckungsmasse = gemeldete)))

/-- **§ 59 Abs 1 Satz 6 und 7 mit § 187 Abs 2 Satz 3 AktG:** Wer zu verständigen ist: Alle Gläubiger in der Veröffentlichung des Jahresabschlusses oder einer gesonderten Bekanntmachung (Pflicht `besteht`), die bekannten Gläubiger ‚jedoch‘ zusätzlich unmittelbar (Satz 7). Ohne Anwendung des § 187 Abs 2 ‚nicht geregelt‘.
    * @key 10001720/p59/abs1/satz6
    * @key 10001720/p59/abs1/satz7 -/
def mitteilungspflicht59 (anwendung187Abs2 : Bool) (m : Kapitalherabsetzung54.Mitteilung55) (glaeubigerBekannt : Bool) : Ausgang :=
  if !anwendung187Abs2 then .nichtGeregelt
  else match m with
    | .veroeffentlichung => .besteht
    | .unmittelbareMitteilung => folgeWenn (Wertung.ofBool glaeubigerBekannt)

/-! ## Rückwirkung im Jahresabschluss (§ 188 AktG) -/

/-- **§ 59 Abs 1 Satz 6 mit § 188 Abs 1 AktG:** Stammkapital und Rücklagen dürfen im Jahresabschluss für das letzte vor dem Beschluss abgelaufene Geschäftsjahr so ausgewiesen werden, wie sie nach der Herabsetzung bestehen sollen: Befugnis `besteht`, wenn das Geschäftsjahr vor dem Tag des Beschlusses endet und das folgende nicht (dann ist es das letzte abgelaufene); sonst ‚nicht geregelt‘. Ein folgendes Geschäftsjahr, das nicht nach dem ersten endet: `none`.
    * @key 10001720/p59/abs1/satz6 -/
def rueckwirkung188 (geschaeftsjahrsende folgendesGeschaeftsjahrsende beschluss : Datum) : Option Ausgang :=
  if folgendesGeschaeftsjahrsende.toTag ≤ geschaeftsjahrsende.toTag then none
  else if geschaeftsjahrsende.toTag < beschluss.toTag ∧ beschluss.toTag ≤ folgendesGeschaeftsjahrsende.toTag then some .besteht
  else some .nichtGeregelt

/-- **§ 59 Abs 1 Satz 6 mit § 188 Abs 2 Satz 1 AktG:** In diesem Fall stellt die Generalversammlung den Jahresabschluss fest: Zuständigkeit `besteht` bei Rückwirkung, sonst ‚nicht geregelt‘.
    * @key 10001720/p59/abs1/satz6 -/
def feststellungDurchGeneralversammlung188 (rueckwirkung : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool rueckwirkung)

/-- **§ 59 Abs 1 Satz 6 mit § 188 Abs 2 Satz 2 AktG:** Ist die Feststellung zugleich mit der Herabsetzung beschlossen? Tatfrage: am selben Tag.
    * @key 10001720/p59/abs1/satz6 -/
def zugleichGefasst188 (feststellung herabsetzung : Datum) : Bool :=
  decide (feststellung.toTag = herabsetzung.toTag)

/-- **§ 59 Abs 1 Satz 6 mit § 188 Abs 3 AktG:** Bei Rückwirkung sind die Beschlüsse nichtig, wenn die Herabsetzung nicht binnen drei Monaten nach dem Beschluss eingetragen ist (Hemmung als Zahl der Tage; Rahmen `Kapitalherabsetzung54.eintragungsfristEnde54`). Ohne Rückwirkung ‚nicht geregelt‘; Eintragung vor dem Beschluss `none`.
    * @key 10001720/p59/abs1/satz6 -/
def nichtig188 (k : Fristkalender) (rueckwirkung : Bool) (beschluss eintragung : Datum) (hemmungstage : Nat) : Option Ausgang :=
  if eintragung.toTag < beschluss.toTag then none
  else if !rueckwirkung then some .nichtGeregelt
  else some (folgeWenn (Wertung.nicht ((eintragungsfristEnde54 k 3 beschluss hemmungstage).rechtzeitig eintragung.toTag)))

/-! ## Zugleich beschlossene Erhöhung (§ 60 Abs 1) -/

/-- **§ 60 Abs 1 Satz 1:** Wird bei Rückwirkung nach § 188 AktG zugleich eine Erhöhung beschlossen, kann auch sie im Jahresabschluss als vollzogen berücksichtigt werden: Befugnis.
    * @key 10001720/p60/abs1/satz1 -/
def erhoehungAlsVollzogen60 (rueckwirkung188 erhoehungZugleichBeschlossen : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool (rueckwirkung188 && erhoehungZugleichBeschlossen))

/-- Eine neue oder erhöhte Stammeinlage (§ 60 Abs 1 Satz 2; Beträge in Cent). -/
structure NeueEinlage60 where
  betrag : Nat
  eingezahlt : Nat
  uebernommen : Bool
  deriving DecidableEq, Repr

/-- Lesart des Verweises auf § 10 Abs 1 (Wortlautfrage): nur die Mindestzahlung je Stammeinlage, oder auch der Gesamtbetrag des Satzes 2. -/
inductive Lesart60 where
  | jeStammeinlage
  | auchInsgesamt
  deriving DecidableEq, Repr

/-- Die Einlage als `Anmeldung9.Einlage10` (bar, ohne Sacheinlage). -/
def NeueEinlage60.alsEinlage10 (e : NeueEinlage60) : Anmeldung9.Einlage10 :=
  ⟨e.betrag, 0, e.eingezahlt, true⟩

/-- **§ 60 Abs 1 Satz 2:** Die Beschlussfassung ist ‚nur zulässig, wenn‘ die neuen Stammeinlagen übernommen, keine Sacheinlagen bedungen sind und auf jede die Mindestzahlung nach § 10 Abs 1 geleistet ist (`Anmeldung9.bareinzahlungGenuegt10`); nach der Lesart `auchInsgesamt` auch 5 000 Euro insgesamt (`Anmeldung9.einzahlungInsgesamtGenuegt10`). Notwendige Bedingung. Unmöglich (`none`): keine neue Stammeinlage (Satz 1 setzt eine zugleich beschlossene Erhöhung voraus) oder eine Einlage, auf die mehr eingezahlt ist als ihr Betrag.
    * @key 10001720/p60/abs1/satz2 -/
def beschlussfassungZulaessig60 (l : Lesart60) (sacheinlagenBedungen : Bool) (es : List NeueEinlage60) : Option Ausgang :=
  if es.isEmpty || es.any (fun e => e.betrag < e.eingezahlt) then none
  else some <| notwendigeBedingung (Wertung.ofBool
    (es.all (fun e => e.uebernommen && Anmeldung9.bareinzahlungGenuegt10 e.alsEinlage10) && !sacheinlagenBedungen &&
      (l == .jeStammeinlage || Anmeldung9.einzahlungInsgesamtGenuegt10 false (es.map NeueEinlage60.alsEinlage10))))

/-- **§ 60 Abs 1 Satz 2 (offene Lesart):** Stimmen beide Lesarten überein, deren Ergebnis; sonst `offen`. `none` wie dort.
    * @key 10001720/p60/abs1/satz2 -/
def beschlussfassungOffen60 (sacheinlagenBedungen : Bool) (es : List NeueEinlage60) : Option Ausgang :=
  match beschlussfassungZulaessig60 .jeStammeinlage sacheinlagenBedungen es,
      beschlussfassungZulaessig60 .auchInsgesamt sacheinlagenBedungen es with
  | some a, some b => some (if a = b then a else .offen)
  | _, _ => none

/-- **§ 60 Abs 1 Satz 3:** Die Zahlung kann auf ein Bankkonto des Übernehmers geleistet werden, wenn sich die Bank für die Dauer der Verbindlichkeit der Übernahmserklärung unwiderruflich verpflichtet, den Betrag samt Zinsen bei Nachweis der Eintragung der Gesellschaft zur Verfügung zu stellen: Befugnis.
    * @key 10001720/p60/abs1/satz3 -/
def zahlungAufBankkonto60 (bankUnwiderruflichVerpflichtet : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool bankUnwiderruflichVerpflichtet)

/-- Eine Verfügung über das Guthaben (§ 60 Abs 1 Satz 3 bis 5). -/
inductive Verfuegung60 where
  /-- Satz 3: Verfügung des Übernehmers. -/
  | durchDenUebernehmer
  /-- Satz 4: Verfügung des Übernehmers zur Deckung von Abgaben, Gebühren und Kosten der Kapitalerhöhung. -/
  | abgabenGebuehrenKosten
  /-- Satz 5: Pfändung. -/
  | pfaendung
  deriving DecidableEq, Repr

/-- **§ 60 Abs 1 Satz 3 bis 5:** Ist die Verfügung über das Guthaben am Tag `tag` ausgeschlossen? Der Übernehmer kann vor Ablauf der Frist des Abs 2 nicht verfügen (`ausgeschlossen` bis zum frühesten Ende, ‚nicht geregelt‘ nach dem spätesten, dazwischen `offen`; Frist wie `unwirksam60`); ausgenommen Abgaben, Gebühren und Kosten (‚nicht geregelt‘); das Guthaben ist nicht pfändbar (`ausgeschlossen`, ohne Zeitgrenze). Alle drei Sätze betreffen ‚dieses Guthaben‘ nach Satz 3: Ist nicht auf ein solches Bankkonto gezahlt (`guthabenNachSatz3 = false`), sagen sie nichts (‚nicht geregelt‘, auch keine Pfändungssperre). Ein Tag vor dem Beschluss: `none`.
    * @key 10001720/p60/abs1/satz3
    * @key 10001720/p60/abs1/satz4
    * @key 10001720/p60/abs1/satz5 -/
def verfuegung60 (k : Fristkalender) (v : Verfuegung60) (guthabenNachSatz3 : Bool) (beschluss tag : Datum) (hemmungstage : Nat) : Option Ausgang :=
  if tag.toTag < beschluss.toTag then none
  else if !guthabenNachSatz3 then some .nichtGeregelt
  else some (match v with
    | .durchDenUebernehmer => ausschlussWenn ((eintragungsfristEnde54 k 3 beschluss hemmungstage).rechtzeitig tag.toTag)
    | .abgabenGebuehrenKosten => .nichtGeregelt
    | .pfaendung => .ausgeschlossen)

/-- **§ 60 Abs 1 Satz 7 (frühester Zeitpunkt, offener Rahmen):** der sechzigste Tag nach der Übernahmserklärung; ob er an einem freien Tag verschoben wird, sagt der Text nicht (zwischen `Regel.keine` und `Regel.art5`).
    * @key 10001720/p60/abs1/satz7 -/
def fruehesterZeitpunkt60 (k : Fristkalender) (uebernahmserklaerung : Datum) : Ende :=
  rahmenOffen54 .keine .art5 k (uebernahmserklaerung.toTag + 60)

/-- **§ 60 Abs 1 Satz 7:** Darf der Zeitpunkt, bis zu dem die Erhöhung eingetragen sein muss, auf den Tag `festgesetzt` gelegt werden? ‚frühestens‘: `nein` vor dem frühesten Ende, `ja` ab dem spätesten, dazwischen `offen`. Ein Zeitpunkt vor der Übernahmserklärung: `none`.
    * @key 10001720/p60/abs1/satz7 -/
def zeitpunktZulaessig60 (k : Fristkalender) (uebernahmserklaerung festgesetzt : Datum) : Option Wertung :=
  let e := fruehesterZeitpunkt60 k uebernahmserklaerung
  if festgesetzt.toTag < uebernahmserklaerung.toTag then none
  else if festgesetzt.toTag < e.frueh then some .nein
  else if e.spaet ≤ festgesetzt.toTag then some .ja
  else some .offen

/-! ## Eintragung und Abschluss (§ 60 Abs 2 und 3 mit §§ 190, 191 AktG) -/

/-- **§ 60 Abs 2 Satz 1:** Sämtliche Beschlüsse sind unwirksam, wenn die Beschlüsse über Herabsetzung und Erhöhung nicht binnen drei Monaten nach der Beschlussfassung eingetragen sind (der spätere Tag zählt; Hemmung durch eine Klage nach § 41 oder eine ausstehende Genehmigung als Zahl der Tage). Unwirksamkeit `besteht` nach dem spätesten Ende, `offen` dazwischen; im Fall ohne zugleich beschlossene Erhöhung ‚nicht geregelt‘. Eine Eintragung vor dem Beschluss: `none`.
    * @key 10001720/p60/abs2/satz1 -/
def unwirksam60 (k : Fristkalender) (fallDesAbs1 : Bool) (beschluss eintragungHerabsetzung eintragungErhoehung : Datum) (hemmungstage : Nat) : Option Ausgang :=
  if min eintragungHerabsetzung.toTag eintragungErhoehung.toTag < beschluss.toTag then none
  else if !fallDesAbs1 then some .nichtGeregelt
  else some (folgeWenn (Wertung.nicht ((eintragungsfristEnde54 k 3 beschluss hemmungstage).rechtzeitig
    (max eintragungHerabsetzung.toTag eintragungErhoehung.toTag))))

/-- **§ 60 Abs 2 Satz 2:** Die Beschlüsse sind gemeinsam einzutragen (wie `Kapitalherabsetzung54.gemeinsamEingetragen54`); Tatfrage.
    * @key 10001720/p60/abs2/satz2 -/
def gemeinsamEingetragen60 (eintragungHerabsetzung eintragungErhoehung : Datum) : Bool :=
  Kapitalherabsetzung54.gemeinsamEingetragen54 eintragungHerabsetzung eintragungErhoehung

/-- **§ 60 Abs 3 mit § 190 AktG:** In den Fällen der Rückwirkung (§ 188, auch mit Erhöhung nach § 60) sind in der Gewinn- und Verlustrechnung die gewonnenen Beträge und die Zuweisungen zur gebundenen Kapitalrücklage gesondert auszuweisen: Pflicht.
    * @key 10001720/p60/abs3 -/
def gesonderterAusweis190 (rueckwirkung188 : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool rueckwirkung188)

/-- Der Fall des § 191 AktG: bloße Rückwirkung (§ 188) oder mit zugleich beschlossener Erhöhung (§ 189, sinngemäß § 60). -/
inductive Fall191 where
  | rueckwirkung188
  | mitErhoehung60
  deriving DecidableEq, Repr

/-- **§ 60 Abs 3 mit § 191 AktG:** Die Veröffentlichung des Jahresabschlusses ist ‚erst nach Eintragung‘ der Herabsetzung (im Fall mit Erhöhung: beider Beschlüsse) zulässig: notwendige Bedingung, Tag für Tag nach `Kapitalherabsetzung54.nachEintragung57`.
    * @key 10001720/p60/abs3 -/
def veroeffentlichungZulaessig191 (f : Fall191) (eintragungHerabsetzung eintragungErhoehung : Option Datum) (veroeffentlichung : Datum) : Ausgang :=
  match f with
  | .rueckwirkung188 => notwendigeBedingung (nachEintragung57 eintragungHerabsetzung veroeffentlichung)
  | .mitErhoehung60 => notwendigeBedingung (Wertung.und (nachEintragung57 eintragungHerabsetzung veroeffentlichung)
      (nachEintragung57 eintragungErhoehung veroeffentlichung))

/-! ## Sätze -/

/-- § 59 Abs 1: Bilanzverlust, Beschluss, Rücklagen aufgelöst: Befugnis; ohne Beschluss oder mit verbliebenen Gewinnrücklagen ausgeschlossen; ohne Bilanzverlust ‚nicht geregelt‘. -/
theorem vereinfacht59_beispiele :
    vereinfachteHerabsetzung59 ⟨500000, true, 1000000, 100000, 0, 0⟩ = .besteht ∧
    vereinfachteHerabsetzung59 ⟨500000, false, 1000000, 100000, 0, 0⟩ = .ausgeschlossen ∧
    vereinfachteHerabsetzung59 ⟨500000, true, 1000000, 100000, 0, 1⟩ = .ausgeschlossen ∧
    vereinfachteHerabsetzung59 ⟨500000, true, 1000000, 100000, 1, 0⟩ = .ausgeschlossen ∧
    vereinfachteHerabsetzung59 ⟨0, true, 1000000, 100000, 0, 0⟩ = .nichtGeregelt := by decide

/-- § 59 Abs 1 Satz 2: Die Festsetzung des Zwecks als Tatfrage. -/
theorem zweck59_beispiele : zweckFestgesetzt59 true = true ∧ zweckFestgesetzt59 false = false := by decide

/-- **Grenze (§ 183 AktG):** Neues Stammkapital 10 000 Euro: gebundene Rücklagen von 1 000 Euro dürfen bleiben, 1 000,01 Euro nicht (ohne Mindestnennbetrag: bei 5 000 Euro sind es 500 Euro). -/
theorem voraussetzung183_grenze :
    voraussetzung183 1000000 100000 0 0 = .nichtGeregelt ∧ voraussetzung183 1000000 100001 0 0 = .ausgeschlossen ∧
    voraussetzung183 500000 50000 0 0 = .nichtGeregelt ∧ voraussetzung183 500000 50001 0 0 = .ausgeschlossen ∧
    vereinfachteHerabsetzung59 ⟨1, true, 1000000, 100001, 0, 0⟩ = .ausgeschlossen := by decide

/-- **Abgleich mit `GmbHG.Kapitalherabsetzung54` (§ 59 Abs 1 Satz 4 und 5 wie § 55 Abs 1, für alle Eingaben).** -/
theorem anmeldung59_wie_55 (g a : Nat) (b : Bool) :
    anmeldungDurchSaemtliche59 g a = Kapitalherabsetzung54.anmeldungDurchSaemtliche55 g a ∧
    beschlussUeberEintragung59 b = Kapitalherabsetzung54.beschlussUeberEintragung55 b := ⟨rfl, rfl⟩

/-- **§ 185 AktG:** Beschluss im Geschäftsjahr 2026, angenommener Verlust 50 000 Euro, tatsächlich 40 000 Euro: Einstellung von 10 000 Euro in den Jahren 2026 bis 2028, nicht mehr 2029; ohne zu hohe Annahme ‚nicht geregelt‘; ein Jahr vor dem Beschluss `none`. -/
theorem einstellung185_beispiele :
    einstellung185 2026 2026 5000000 4000000 = some .besteht ∧ einstellung185 2026 2028 5000000 4000000 = some .besteht ∧
    einstellung185 2026 2029 5000000 4000000 = some .nichtGeregelt ∧ einstellung185 2026 2027 5000000 5000000 = some .nichtGeregelt ∧
    einstellung185 2026 2025 5000000 4000000 = none ∧ unterschiedsbetrag185 5000000 4000000 = 1000000 := by decide

/-- **Grenze (§ 186 AktG):** Neues Stammkapital 20 000 Euro, gebundene Rücklagen 500 Euro: höchstens 1 500 Euro; neues Stammkapital 5 000 Euro: die Basis ist der Mindestnennbetrag, höchstens 500 Euro; Beträge nach § 229 Abs 2 Z 2 bis 4 UGB bleiben außer Betracht. -/
theorem einstellung186_grenze :
    hoechsteEinstellung186 2000000 50000 0 = some 150000 ∧ hoechsteEinstellung186 500000 50000 0 = some 50000 ∧
    hoechsteEinstellung186 500000 50000 50000 = some 100000 ∧ hoechsteEinstellung186 500000 50000 50001 = none ∧
    hoechsteEinstellung186 2000000 300000 0 = some 0 := by decide

/-- § 59 Abs 2: Verwendungen; Einstellung bis zum Höchstbetrag, ein Cent darüber ausgeschlossen; ohne Angabe im Beschluss ausgeschlossen. -/
theorem einstellung59_beispiele :
    verwendung59 .zahlungAnGesellschafter true = .ausgeschlossen ∧ verwendung59 .befreiungVonEinlagen true = .ausgeschlossen ∧
    verwendung59 .gewinnausschuettung true = .ausgeschlossen ∧ verwendung59 .andere true = .ausgeschlossen ∧
    verwendung59 .verlustdeckung false = .nichtGeregelt ∧
    verwendung59 .einstellungInGebundeneKapitalruecklage true = .nichtGeregelt ∧
    verwendung59 .einstellungInGebundeneKapitalruecklage false = .ausgeschlossen ∧
    einstellungZulaessig59 true 2000000 50000 0 150000 = some .nichtGeregelt ∧
    einstellungZulaessig59 true 2000000 50000 0 150001 = some .ausgeschlossen ∧
    einstellungZulaessig59 false 2000000 50000 0 1 = some .ausgeschlossen ∧
    einstellungZulaessig59 true 2000000 50000 50001 0 = none := by decide

/-- **Grenze (§ 187 Abs 1 AktG):** Neues Stammkapital 20 000 Euro: Ausschüttung ab gebundenen Rücklagen von 2 000 Euro, bei 1 999,99 Euro ausgeschlossen; bei 5 000 Euro zählt der Mindestnennbetrag (1 000 Euro). -/
theorem gewinn187_grenze :
    gewinnausschuettung187 2000000 200000 = .nichtGeregelt ∧ gewinnausschuettung187 2000000 199999 = .ausgeschlossen ∧
    gewinnausschuettung187 500000 100000 = .nichtGeregelt ∧ gewinnausschuettung187 500000 99999 = .ausgeschlossen := by decide

/-- **§ 187 Abs 2 Satz 1 und 2 AktG:** Beschluss am 15. 3. 2026, Stammkapital 100 000 Euro: Gewinnanteil 4 000 Euro ‚nicht geregelt‘; 4 000,01 Euro für ein Geschäftsjahr ab 1. 1. 2028 ausgeschlossen, ab 1. 1. 2029 nicht; mit Befriedigung der Gläubiger nicht ausgeschlossen, bei offener Ausnahme `offen`. Grenze: Geschäftsjahrsbeginn am 15. 3. 2028 ausgeschlossen, am 16. 3. 2028 nicht. -/
theorem gewinnanteil187_beispiele :
    gewinnanteil187 10000000 400000 ⟨2026, 3, 15⟩ ⟨2028, 1, 1⟩ .nein = .nichtGeregelt ∧
    gewinnanteil187 10000000 400001 ⟨2026, 3, 15⟩ ⟨2028, 1, 1⟩ .nein = .ausgeschlossen ∧
    gewinnanteil187 10000000 400001 ⟨2026, 3, 15⟩ ⟨2029, 1, 1⟩ .nein = .nichtGeregelt ∧
    gewinnanteil187 10000000 400001 ⟨2026, 3, 15⟩ ⟨2028, 1, 1⟩ .ja = .nichtGeregelt ∧
    gewinnanteil187 10000000 400001 ⟨2026, 3, 15⟩ ⟨2028, 1, 1⟩ .offen = .offen ∧
    gewinnanteil187 10000000 400001 ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ .nein = .ausgeschlossen ∧
    gewinnanteil187 10000000 400001 ⟨2026, 3, 15⟩ ⟨2028, 3, 16⟩ .nein = .nichtGeregelt ∧
    ausnahme187 3 2 1 = some .ja ∧ ausnahme187 3 2 0 = some .nein ∧ ausnahme187 3 3 1 = none := by decide

/-- **§ 187 Abs 2 Satz 2 AktG, Fristende auf einem Feiertag:** Veröffentlichung des Jahresabschlusses am 8. 6. 2026: Die sechs Monate enden am Feiertag 8. 12. 2026 und rücken auf den 9. 12.; Meldung am 9. 12. rechtzeitig, am 10. 12. nicht; am Tag der Veröffentlichung rechtzeitig, davor `none`. Verständigung: alle in der Veröffentlichung, bekannte Gläubiger zusätzlich unmittelbar. -/
theorem meldefrist187_feiertag :
    meldefristEnde187 (argKalender .offen) ⟨2026, 6, 8⟩ = .am (tagNr 2026 12 9) ∧
    meldungRechtzeitig187 (argKalender .offen) ⟨2026, 6, 8⟩ ⟨2026, 12, 9⟩ = some .ja ∧
    meldungRechtzeitig187 (argKalender .offen) ⟨2026, 6, 8⟩ ⟨2026, 12, 10⟩ = some .nein ∧
    meldungRechtzeitig187 (argKalender .offen) ⟨2026, 6, 8⟩ ⟨2026, 6, 8⟩ = some .ja ∧
    meldungRechtzeitig187 (argKalender .offen) ⟨2026, 6, 8⟩ ⟨2026, 6, 7⟩ = none ∧
    mitteilungspflicht59 true .veroeffentlichung false = .besteht ∧
    mitteilungspflicht59 true .unmittelbareMitteilung true = .besteht ∧
    mitteilungspflicht59 true .unmittelbareMitteilung false = .nichtGeregelt ∧
    mitteilungspflicht59 false .unmittelbareMitteilung true = .nichtGeregelt := by decide +kernel

/-- **Abweichung von § 55 Abs 2 (erfasste Forderungen):** Veröffentlichung am 8. 9. 2026: Eine Forderung vom selben Tag erfasst § 55 Abs 2 (‚am Tage … bestehen‘), § 187 Abs 2 Satz 2 AktG (‚vor‘) nicht; eine vom 7. 9. beide. -/
theorem forderung55_und_187 :
    Kapitalherabsetzung54.forderungErfasst55 ⟨2026, 9, 8⟩ ⟨2026, 9, 8⟩ = true ∧ forderungErfasst187 ⟨2026, 9, 8⟩ ⟨2026, 9, 8⟩ = false ∧
    Kapitalherabsetzung54.forderungErfasst55 ⟨2026, 9, 7⟩ ⟨2026, 9, 8⟩ = true ∧ forderungErfasst187 ⟨2026, 9, 7⟩ ⟨2026, 9, 8⟩ = true := by decide

/-- **§ 188 Abs 1 und 2 AktG:** Geschäftsjahr endet am 31. 12. 2025, das folgende am 31. 12. 2026: Beschluss am 15. 3. 2026 darf zurückwirken; am 31. 12. 2025 (noch nicht abgelaufen) oder am 1. 1. 2027 (nicht mehr das letzte) nicht; ein folgendes Geschäftsjahr, das früher endet: `none`. Feststellung durch die Generalversammlung zugleich mit dem Beschluss. -/
theorem rueckwirkung188_beispiele :
    rueckwirkung188 ⟨2025, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2026, 3, 15⟩ = some .besteht ∧
    rueckwirkung188 ⟨2025, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2026, 1, 1⟩ = some .besteht ∧
    rueckwirkung188 ⟨2025, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = some .besteht ∧
    rueckwirkung188 ⟨2025, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2025, 12, 31⟩ = some .nichtGeregelt ∧
    rueckwirkung188 ⟨2025, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = some .nichtGeregelt ∧
    rueckwirkung188 ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 15⟩ = none ∧
    feststellungDurchGeneralversammlung188 true = .besteht ∧ feststellungDurchGeneralversammlung188 false = .nichtGeregelt ∧
    zugleichGefasst188 ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ = true ∧ zugleichGefasst188 ⟨2026, 3, 16⟩ ⟨2026, 3, 15⟩ = false ∧
    zugleichGefasst188 ⟨2026, 3, 14⟩ ⟨2026, 3, 15⟩ = false := by decide

/-- **§ 188 Abs 3 AktG, Fristende auf einem Feiertag:** Beschluss am 8. 9. 2026: Die drei Monate enden am Feiertag 8. 12. 2026; Eintragung am 8. 12. nicht nichtig, am 9. 12. `offen`, am 10. 12. nichtig; ohne Rückwirkung ‚nicht geregelt‘; am Tag des Beschlusses rechtzeitig, davor `none`. -/
theorem nichtig188_feiertag :
    nichtig188 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 12, 8⟩ 0 = some .nichtGeregelt ∧
    nichtig188 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 12, 9⟩ 0 = some .offen ∧
    nichtig188 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ 0 = some .besteht ∧
    nichtig188 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 12, 11⟩ 3 = some .nichtGeregelt ∧
    nichtig188 (argKalender .offen) false ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ 0 = some .nichtGeregelt ∧
    nichtig188 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 9, 8⟩ 0 = some .nichtGeregelt ∧
    nichtig188 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 9, 7⟩ 0 = none := by decide +kernel

/-- **Abweichung (§ 54 Abs 4 Satz 2 mit § 181 Abs 2 AktG gegen § 60 Abs 2):** Beschluss am 8. 6. 2026, Eintragung am 10. 12. 2026: nach sechs Monaten nichtig, nach drei Monaten erst recht unwirksam; Eintragung am 1. 9. 2026: in beiden Fristen. Beschluss am 8. 9. 2026, Eintragung am 10. 12.: die Frist von sechs Monaten wäre gewahrt, die des § 60 Abs 2 nicht. -/
theorem fristen54_60_abweichung :
    Kapitalherabsetzung54.nichtig54 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ 0 = some .besteht ∧
    unwirksam60 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ 0 = some .besteht ∧
    unwirksam60 (argKalender .offen) true ⟨2026, 6, 8⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ 0 = some .nichtGeregelt ∧
    Kapitalherabsetzung54.nichtig54 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ 0 = some .nichtGeregelt ∧
    unwirksam60 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ 0 = some .besteht := by decide +kernel

/-- § 60 Abs 1 Satz 1 und Abs 2: Erhöhung als vollzogen nur mit Rückwirkung und zugleich beschlossener Erhöhung. Beschluss am 8. 9. 2026: Herabsetzung am 1. 12., Erhöhung am 10. 12. eingetragen: unwirksam, nicht gemeinsam; beide am 8. 12.: nicht unwirksam; ohne Fall des Abs 1 ‚nicht geregelt‘; Eintragung am Tag des Beschlusses rechtzeitig, davor `none`. -/
theorem unwirksam60_beispiele :
    erhoehungAlsVollzogen60 true true = .besteht ∧ erhoehungAlsVollzogen60 true false = .nichtGeregelt ∧
    erhoehungAlsVollzogen60 false true = .nichtGeregelt ∧
    unwirksam60 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ 0 = some .besteht ∧
    unwirksam60 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 1⟩ 0 = some .besteht ∧
    gemeinsamEingetragen60 ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = false ∧
    unwirksam60 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 12, 8⟩ ⟨2026, 12, 8⟩ 0 = some .nichtGeregelt ∧
    unwirksam60 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 12, 9⟩ ⟨2026, 12, 9⟩ 0 = some .offen ∧
    unwirksam60 (argKalender .offen) false ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ 0 = some .nichtGeregelt ∧
    unwirksam60 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 9, 8⟩ ⟨2026, 9, 8⟩ 0 = some .nichtGeregelt ∧
    unwirksam60 (argKalender .offen) true ⟨2026, 9, 8⟩ ⟨2026, 9, 7⟩ ⟨2026, 12, 1⟩ 0 = none := by decide +kernel

/-- **Grenze (§ 60 Abs 1 Satz 2 mit § 10 Abs 1):** Eine neue Stammeinlage von 1 000 Euro: mit 250 Euro eingezahlt nicht ausgeschlossen, mit 249,99 Euro ausgeschlossen; nicht übernommen oder mit Sacheinlagen ausgeschlossen. Keine neue Stammeinlage oder mehr eingezahlt als der Betrag: `none` (nach dem Review). -/
theorem beschlussfassung60_grenze :
    beschlussfassungZulaessig60 .jeStammeinlage false [⟨100000, 25000, true⟩] = some .nichtGeregelt ∧
    beschlussfassungZulaessig60 .jeStammeinlage false [⟨100000, 24999, true⟩] = some .ausgeschlossen ∧
    beschlussfassungZulaessig60 .jeStammeinlage false [⟨100000, 25000, false⟩] = some .ausgeschlossen ∧
    beschlussfassungZulaessig60 .jeStammeinlage true [⟨100000, 25000, true⟩] = some .ausgeschlossen ∧
    beschlussfassungZulaessig60 .jeStammeinlage false [⟨5000, 5000, true⟩] = some .nichtGeregelt ∧
    beschlussfassungZulaessig60 .jeStammeinlage false [⟨5000, 4999, true⟩] = some .ausgeschlossen ∧
    beschlussfassungZulaessig60 .jeStammeinlage false [] = none ∧
    beschlussfassungZulaessig60 .auchInsgesamt false [⟨100000, 100001, true⟩] = none ∧
    beschlussfassungOffen60 false [] = none := by decide

/-- **Lesarten des § 60 Abs 1 Satz 2 (Wortlautfrage):** Eine Einlage von 1 000 Euro mit 250 Euro eingezahlt genügt je Stammeinlage, nicht aber für 5 000 Euro insgesamt: offen; mit 5 000 Euro eingezahlt auf 20 000 Euro übereinstimmend; 1 000 Euro voll eingezahlt genügt insgesamt nicht (keine Gründung nach § 6a). -/
theorem lesarten60_unterschied :
    beschlussfassungZulaessig60 .auchInsgesamt false [⟨100000, 25000, true⟩] = some .ausgeschlossen ∧
    beschlussfassungOffen60 false [⟨100000, 25000, true⟩] = some .offen ∧
    beschlussfassungZulaessig60 .auchInsgesamt false [⟨100000, 100000, true⟩] = some .ausgeschlossen ∧
    beschlussfassungOffen60 false [⟨2000000, 500000, true⟩] = some .nichtGeregelt ∧
    beschlussfassungOffen60 true [⟨2000000, 500000, true⟩] = some .ausgeschlossen := by decide

/-- **§ 60 Abs 1 Satz 3 bis 5:** Bankkonto mit Verpflichtung der Bank; Beschluss am 8. 9. 2026: Verfügung des Übernehmers am 8. 12. ausgeschlossen, am 9. 12. `offen`, am 10. 12. ‚nicht geregelt‘; Abgaben und Kosten ‚nicht geregelt‘; Pfändung immer ausgeschlossen, auch am Tag des Beschlusses; vor dem Beschluss `none`. Ohne Guthaben nach Satz 3 ist auch die Pfändung ‚nicht geregelt‘ (nach dem Review). -/
theorem guthaben60_beispiele :
    zahlungAufBankkonto60 true = .besteht ∧ zahlungAufBankkonto60 false = .nichtGeregelt ∧
    verfuegung60 (argKalender .offen) .durchDenUebernehmer true ⟨2026, 9, 8⟩ ⟨2026, 12, 8⟩ 0 = some .ausgeschlossen ∧
    verfuegung60 (argKalender .offen) .durchDenUebernehmer true ⟨2026, 9, 8⟩ ⟨2026, 12, 9⟩ 0 = some .offen ∧
    verfuegung60 (argKalender .offen) .durchDenUebernehmer true ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ 0 = some .nichtGeregelt ∧
    verfuegung60 (argKalender .offen) .abgabenGebuehrenKosten true ⟨2026, 9, 8⟩ ⟨2026, 9, 9⟩ 0 = some .nichtGeregelt ∧
    verfuegung60 (argKalender .offen) .pfaendung true ⟨2026, 9, 8⟩ ⟨2027, 9, 9⟩ 0 = some .ausgeschlossen ∧
    verfuegung60 (argKalender .offen) .pfaendung true ⟨2026, 9, 8⟩ ⟨2026, 9, 8⟩ 0 = some .ausgeschlossen ∧
    verfuegung60 (argKalender .offen) .pfaendung true ⟨2026, 9, 8⟩ ⟨2026, 9, 7⟩ 0 = none ∧
    verfuegung60 (argKalender .offen) .pfaendung false ⟨2026, 9, 8⟩ ⟨2026, 9, 9⟩ 0 = some .nichtGeregelt ∧
    verfuegung60 (argKalender .offen) .durchDenUebernehmer false ⟨2026, 9, 8⟩ ⟨2026, 12, 8⟩ 0 = some .nichtGeregelt := by decide +kernel

/-- **§ 60 Abs 1 Satz 7, sechzigster Tag auf einem Feiertag:** Übernahmserklärung am 9. 10. 2026: Der sechzigste Tag ist der Feiertag, Dienstag, 8. 12. 2026. Zeitpunkt am 7. 12. `nein`, am 8. 12. `offen` (keine Verschiebung oder Art 5 EuFrÜb), ab dem 9. 12. `ja`; am Tag der Erklärung `nein`, davor `none`. Bei einem Werktag ist der sechzigste Tag selbst zulässig. -/
theorem zeitpunkt60_feiertag :
    fruehesterZeitpunkt60 (argKalender .offen) ⟨2026, 10, 9⟩ = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    zeitpunktZulaessig60 (argKalender .offen) ⟨2026, 10, 9⟩ ⟨2026, 12, 7⟩ = some .nein ∧
    zeitpunktZulaessig60 (argKalender .offen) ⟨2026, 10, 9⟩ ⟨2026, 12, 8⟩ = some .offen ∧
    zeitpunktZulaessig60 (argKalender .offen) ⟨2026, 10, 9⟩ ⟨2026, 12, 9⟩ = some .ja ∧
    zeitpunktZulaessig60 (argKalender .offen) ⟨2026, 10, 9⟩ ⟨2026, 10, 8⟩ = none ∧
    zeitpunktZulaessig60 (argKalender .offen) ⟨2026, 10, 9⟩ ⟨2026, 10, 9⟩ = some .nein ∧
    zeitpunktZulaessig60 (argKalender .offen) ⟨2026, 10, 12⟩ ⟨2026, 12, 11⟩ = some .ja ∧
    zeitpunktZulaessig60 (argKalender .offen) ⟨2026, 10, 12⟩ ⟨2026, 12, 10⟩ = some .nein := by decide +kernel

/-- § 60 Abs 3 mit §§ 190 und 191 AktG: gesonderter Ausweis bei Rückwirkung. Veröffentlichung des Jahresabschlusses: im Fall des § 188 nach Eintragung der Herabsetzung, mit Erhöhung nach Eintragung beider Beschlüsse; am Tag der Eintragung `offen`; ohne Eintragung ausgeschlossen. -/
theorem veroeffentlichung191_beispiele :
    gesonderterAusweis190 true = .besteht ∧ gesonderterAusweis190 false = .nichtGeregelt ∧
    veroeffentlichungZulaessig191 .rueckwirkung188 (some ⟨2026, 12, 1⟩) none ⟨2026, 12, 2⟩ = .nichtGeregelt ∧
    veroeffentlichungZulaessig191 .rueckwirkung188 (some ⟨2026, 12, 1⟩) none ⟨2026, 11, 30⟩ = .ausgeschlossen ∧
    veroeffentlichungZulaessig191 .rueckwirkung188 (some ⟨2026, 12, 1⟩) none ⟨2026, 12, 1⟩ = .offen ∧
    veroeffentlichungZulaessig191 .mitErhoehung60 (some ⟨2026, 12, 1⟩) none ⟨2026, 12, 2⟩ = .ausgeschlossen ∧
    veroeffentlichungZulaessig191 .mitErhoehung60 (some ⟨2026, 12, 1⟩) (some ⟨2026, 12, 5⟩) ⟨2026, 12, 2⟩ = .ausgeschlossen ∧
    veroeffentlichungZulaessig191 .mitErhoehung60 (some ⟨2026, 12, 1⟩) (some ⟨2026, 12, 5⟩) ⟨2026, 12, 6⟩ = .nichtGeregelt := by decide

/-- **Abgleich mit `UGB.EigenkapitalGuV` (§ 229 Abs 7 UGB, für alle Eingaben):** Ist die vereinfachte Herabsetzung befugt, gibt es einen Bilanzverlust, und die Auflösung gebundener Rücklagen ist nach `UGB.EigenkapitalGuV.aufloesungZulaessig` nicht ausgeschlossen (`offen`). -/
theorem aufloesung59_wie_229 (h : Herabsetzung59) (hb : vereinfachteHerabsetzung59 h = .besteht) :
    UGB.EigenkapitalGuV.aufloesungZulaessig (h.bilanzverlust : Int) = .offen := by
  have h0 : h.bilanzverlust ≠ 0 := by
    intro h0; simp [vereinfachteHerabsetzung59, h0] at hb
  have h1 : 0 < h.bilanzverlust := by omega
  simp [UGB.EigenkapitalGuV.aufloesungZulaessig, UGB.JahresabschlussGliederung.nurWenn, Wertung.ofBool, h1]

/-- **Abgleich mit `UGB.EigenkapitalGuV` (Wortlautfrage zur gebundenen Kapitalrücklage):** Beträge aus der Kapitalherabsetzung gehören nach § 229 Abs 5 UGB in die gebundene Kapitalrücklage, und § 59 Abs 2 lässt die Einstellung zu; § 229 Abs 4 UGB verlangt gebundene Rücklagen aber nur bei großen GmbH. -/
theorem ruecklage59_und_229 :
    UGB.EigenkapitalGuV.gebundeneKapitalruecklage .kapitalherabsetzung = .besteht ∧
    verwendung59 .einstellungInGebundeneKapitalruecklage true = .nichtGeregelt ∧
    UGB.EigenkapitalGuV.gebundeneRuecklagenPflicht .gmbh .klein = .nichtGeregelt ∧
    UGB.EigenkapitalGuV.gebundeneRuecklagenPflicht .gmbh .gross = .besteht := by decide

/-- **Abweichung in der Rundung (§ 186 AktG gegen § 229 Abs 6 UGB):** Bei einem Stammkapital von 10 000,05 Euro und ohne gebundene Rücklagen darf nach § 186 höchstens 1 000 Euro eingestellt werden (abgerundet), der Zielbetrag des § 229 Abs 6 UGB (`UGB.EigenkapitalGuV.mindestzuweisungBetrag`) ist 1 000,01 Euro (aufgerundet). -/
theorem rundung186_und_229 :
    hoechsteEinstellung186 1000005 0 0 = some 100000 ∧
    UGB.EigenkapitalGuV.mindestzuweisungBetrag 100000000 0 0 1000005 100 = 100001 := by decide

/-- **Satz (§ 187 Abs 1 AktG und die Aufrundung des § 229 Abs 6 UGB, für alle Beträge):** Die Ausschüttung ist genau dann ausgeschlossen, wenn die gebundenen Rücklagen unter dem aufgerundeten Zehntel der Basis liegen, wie es `UGB.EigenkapitalGuV.mindestzuweisungBetrag` mit 100 Promille rechnet. -/
theorem gewinn187_wie_229 (n g : Nat) :
    gewinnausschuettung187 n g = .ausgeschlossen ↔ g < (basis59 n * max 100 100 + 999) / 1000 := by
  unfold gewinnausschuettung187
  generalize basis59 n = b
  have e : (b * max 100 100 + 999) / 1000 = (b + 9) / 10 := by
    have : max 100 100 = 100 := rfl
    rw [this]; omega
  rw [e]
  by_cases h : b ≤ 10 * g
  · have h' : ¬ g < (b + 9) / 10 := by omega
    simp [notwendigeBedingung, Wertung.ofBool, h, h']
  · have h' : g < (b + 9) / 10 := by omega
    simp [notwendigeBedingung, Wertung.ofBool, h, h']

/-- **Abgleich mit `GmbHG.Generalversammlung34` (§ 188 Abs 2 AktG und § 35 Abs 1 Z 1):** Die Feststellung des Jahresabschlusses ist ohnehin der Generalversammlung vorbehalten (`Generalversammlung34.zwingend35`); § 188 Abs 2 bestätigt die Zuständigkeit bei Rückwirkung und verlangt den Beschluss zugleich mit der Herabsetzung. -/
theorem feststellung188_und_35 :
    Generalversammlung34.zwingend35 (argKalender .offen) .feststellungJahresabschluss ⟨2026, 1, 1⟩ ⟨2026, 3, 15⟩ = some .ja ∧
    feststellungDurchGeneralversammlung188 true = .besteht := by decide

end AustrianLawLean.GmbHG.VereinfachteHerabsetzung59
