import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Vertragsaenderung49
import AustrianLawLean.GmbHG.Gesellschaftsvertrag4
import AustrianLawLean.GmbHG.Anmeldung9
import AustrianLawLean.GmbHG.Generalversammlung34
import AustrianLawLean.FlexKapGG.Anteile

/-!
# Erhöhung des Stammkapitals (§§ 52 und 53 GmbHG)

Das Modul erfasst die Erhöhung des Stammkapitals: den Abänderungsbeschluss nach §§ 49 und 50 als Voraussetzung (§ 52 Abs 1, gerechnet mit `Vertragsaenderung49.beschlossen49`), die Zulassung zur Übernahme (Abs 2), das Vorrecht der bisherigen Gesellschafter binnen vier Wochen nach dem Verhältnis ihrer Stammeinlagen (Abs 3, Frist über `Grundlagen.Fristende` mit offenem Rahmen, Verhältnis als Kreuzmultiplikation auf den Cent), die Form der Übernahmserklärung mit der Heilung durch Eintragung (Abs 4), Beitritt und Angaben in der Übernahmserklärung (Abs 5), die sinngemäße Anwendung der §§ 6, 6a, 10 und 10a mit der Ankündigung von Sacheinlagen (Abs 6) und die Anmeldung zum Firmenbuch mit ihren Beilagen (§ 53). Die Verweise des Abs 6 rechnen über `Gesellschaftsvertrag4` und `Anmeldung9`, die Ankündigung über `Generalversammlung34.spaetesteAnkuendigung38`; wo die sinngemäße Anwendung zwei Lesarten zulässt, rechnet das Modul beide und gibt bei Abweichung `offen`. Abgeglichen werden `Vertragsaenderung49`, `Gesellschaftsvertrag4`, `Anmeldung9`, `GmbHG.Gruendung` und `FlexKapGG.Anteile`; die bestehenden Module bleiben unverändert.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 52 (`NOR40152071`), § 53 (`NOR40078412`).

Zitate:
* **§ 52 GmbHG:**
  * § 52 Abs 1: „Die Erhöhung des Stammkapitals setzt einen Beschluß auf Abänderung des Gesellschaftsvertrages voraus.“
  * § 52 Abs 2: „Zur Übernahme der neuen Stammeinlagen können von der Gesellschaft die bisherigen Gesellschafter oder andere Personen zugelassen werden.“
  * § 52 Abs 3: „Mangels einer anderweitigen Festsetzung im Gesellschaftsvertrage oder Erhöhungsbeschlusse steht den bisherigen Gesellschaftern binnen vier Wochen vom Tage der Beschlußfassung an ein Vorrecht zur Übernahme der neuen Stammeinlagen nach Verhältnis der bisherigen zu.“
  * § 52 Abs 4: „Die Übernahmserklärung bedarf der Form eines Notariatsakts.“
  * § 52 Abs 5 Satz 1: „In der Übernahmserklärung dritter Personen muß der Beitritt zur Gesellschaft nach Maßgabe des Gesellschaftsvertrages beurkundet werden.“
  * § 52 Abs 5 Satz 2: „Ferner sind in der Erklärung außer dem Betrage der Stammeinlage auch die sonstigen Leistungen, zu denen der Übernehmer nach dem Gesellschaftsvertrage verpflichtet sein soll, anzugeben.“
  * § 52 Abs 6: „Die §§ 6, 6a, 10 und 10a sind auf die Erhöhung des Stammkapitals sinngemäß anzuwenden; bei Kapitalerhöhungen mit Sacheinlagen kann der Beschluß nur gefaßt werden, wenn die Einbringung von Sacheinlagen ausdrücklich und fristgemäß angekündigt worden ist.“
* **§ 53 GmbHG:**
  * § 53 Abs 1: „Der Beschluß auf Erhöhung des Stammkapitals ist zum Firmenbuch anzumelden, sobald das erhöhte Stammkapital durch Übernahme der Stammeinlagen gedeckt und deren Einzahlung erfolgt ist.“
  * § 53 Abs 2: „Der Anmeldung sind die Übernahmserklärungen in notarieller Ausfertigung oder in beglaubigter Abschrift beizuschließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 52 (41 Treffer), § 53 (2 Treffer). Bei § 52 sind nur die ersten zehn Treffer gelesen, bei § 53 alle. RS0049494 (Heilung durch Eintragung) erscheint bei § 49 und steht im Modul `Vertragsaenderung49`; gerechnet wird er hier. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 52, OGH **RS0103897** (`ECLI:AT:OGH0002:1996:RS0103897`, 1Ob509/96; 6Ob264/97k; 1Ob53/01b; 6Ob39/06p; 6Ob35/14m; 6Ob141/25s; 2025-11-26): »Mit Abschluß des Übernahmsvertrags - hier eines Sacheinlagevertrags - erwirbt die Gesellschaft unter dem Vorbehalt des Wirksamwerdens der Kapitalerhöhung durch Eintragung des Erhöhungsbeschlusses im Firmenbuch einen klagbaren Anspruch auf Leistung der für die Kapitalerhöhung übernommenen Einlage.« Einordnung: Einlageanspruch mit dem Übernahmsvertrag (`einlageanspruch52`, `eintragung53_beispiele`).
* § 52, OGH **RS0142775** (`ECLI:AT:OGH0002:2025:RS0142775`, 6Ob141/25s; 2025-11-26): »Erklärt der im Gesellschafterbeschluss auf Erhöhung des Stammkapitals namentlich genannte und von den Gesellschaftern allein zur Übernahme zugelassene Dritte in seiner Übernahmserklärung neben der Übernahme der Anteile nicht auch den Beitritt zur Gesellschaft, liegt kein wirksamer Übernahmsvertrag vor. Aus einem unwirksamen Übernahmsvertrag können (schon mangels Entstehung) Rechte auf originären Erwerb eines Geschäftsanteils an der Gesellschaft nicht auf einen anderen übertragen werden.« Einordnung: Ohne Beitritt kein wirksamer Übernahmsvertrag des Dritten (`beitritt52`, `beitritt52_beispiele`); bestätigt den Wortlaut des Abs 5 Satz 1; die Übertragung der Rechte ist nicht modelliert.
* § 52, OGH **RS0135503** (`ECLI:AT:OGH0002:2025:RS0135503`, 6Ob196/24b; 6Ob23/25p; 2025-06-04): »Der Sacheinlageprüfer, der die gebotene Sorgfalt vernachlässigt und deshalb einen unrichtigen Prüfbericht verfasst, wird einem Dritten, der im Vertrauen auf die Verlässlichkeit des Sacheinlageprüfberichts disponiert hat und dadurch einen Schaden erleidet, ersatzpflichtig.« Einordnung: Haftung des Sacheinlageprüfers gegenüber Dritten; nicht modelliert.
* § 52, OGH **RS0135426** (`ECLI:AT:OGH0002:2025:RS0135426`, 6Ob214/24z; 2025-04-30): »Der Sacheinlageprüfer haftet der Gesellschaft für die Differenz zwischen zu hoch bestätigtem und tatsächlichem Wert der Sacheinlage.« Einordnung: Haftung des Sacheinlageprüfers gegenüber der Gesellschaft; nicht modelliert.
* § 52, OGH **RS0103891** (`ECLI:AT:OGH0002:1996:RS0103891`, 1Ob509/96; 1Ob135/06v; 6Ob90/20h; 2020-06-25): »Die Übernahmserklärung (der Übernahmsvertrag) wirkt nach der Eintragung der Kapitalerhöhung im Firmenbuch nicht nur gegenüber der Gesellschaft, sondern gegenüber jedermann.« Einordnung: Wirkung gegenüber jedermann ab der Eintragung (`wirkungGegenueberJedermann52`, `form52_beispiele`, `eintragung52_zusammen`).
* § 52, OGH **RS0113655** (`ECLI:AT:OGH0002:2000:RS0113655`, 6Ob8/00w; 6Ob7/00y; 6Ob123/06s; 6Ob160/13t; 6Ob185/13v; 5Ob74/20y; 2020-06-18): »1. Die Einbringung von Kommanditanteilen aller Kommanditisten einer Gesellschaft mbH & Co KG in die Komplementärgesellschaft gegen Übernahme von Geschäftsanteilen kann eine zulässige Sacheinlage sein. 2. Diese Einbringung ist der Einbringung eines Unternehmens gleichzuhalten. Wenn die übrigen Voraussetzungen des § 6a Abs 2 GmbHG vorliegen, ist bei der Kapitalerhöhung eine Gründungsprüfung nach § 6a Abs 4 GmbHG nicht erforderlich. 3. Die Einbringung eines Unternehmens in der Form der Einbringung sämtlicher Kommanditanteile der Kommanditisten einer GmbH & Co KG in die Komplementärgesellschaft bewirkt Gesamtrechtsnachfolge im Sinne des § 142 HGB. 4. Das Verbot des § 81 GmbHG, dass eine Gesellschaft mbH keine eigenen Geschäftsanteile erwerben darf, und das Gebot der realen Kapitalsaufbringung (§§ 6 und 6a GmbHG) stehen einer Einbringung der Kommanditanteile der KG in die Komplementärgesellschaft dann nicht entgegen, wenn die Gesellschaft mbH reine Arbeitsgesellschafterin ohne eigenen Kapitalanteil an der KG war. 5. Bei einer auch nach Handelsrecht zulässigen buchwertfortführenden Einbringung (§ 202 Abs 2 HGB) eines Unternehmens als Sacheinlage hat das Firmenbuchgericht im Zweifelsfall die korrekte Bewertung zu prüfen.« Einordnung: Ob die Voraussetzungen des § 6a Abs 2 vorliegen, ist Eingabe (Wertung) von `barAnteil52`; die Einbringung von Kommanditanteilen selbst ist nicht modelliert.
* § 52, OGH **RS0133094** (`ECLI:AT:OGH0002:2020:RS0133094`, 6Ob54/20i; 2020-03-25): »Eine GmbH kann auch während aufrechter Gründungsprivilegierung eine Kapitalerhöhung durchführen.« Einordnung: Das Modell kennt keine Sperre während der Gründungsprivilegierung (`erhoehungsbeschluss52` hat dafür keine Eingabe); stimmt überein, ohne eigene Komponente.
* § 52, OGH **RS0042087** (`ECLI:AT:OGH0002:1958:RS0042087`, 2Ob265/58; 6Ob194/17y; 2017-11-21): »Zur Rechtsnatur der Nachschüsse. Die Einbeziehung eingezahlter Nachschüsse in das Stammkapital ist eine Kapitalerhöhung. - Faßt eine GmbH einen einheitlichen Beschluß, der auf Genehmigung der Schillingeröffnungsbilanz und auf Umstellung des Stammkapitals lautet, sind aber bei dieser Gelegenheit auch eingezahlte Nachschüsse in das neu festgesetzte Stammkapital einbezogen worden, so ist die Anfechtung dieses Teiles des Gesellschafterbeschlusses im Klageweg geltend zu machen, im übrigen bleibt es bei der vom SEBG vorgesehenen Sonderanfechtung im Außerstreitverfahren.« Einordnung: Nachschüsse und Schillingeröffnungsbilanz; nicht modelliert.
* § 52, OGH **RS0122772** (`ECLI:AT:OGH0002:2007:RS0122772`, 2Ob143/07d; 6Ob165/16g; 2017-07-07): »Unbare Entnahme: Als Gegenleistung für das eingebrachte und veräußerte Unternehmen verpflichtet sich die übernehmende Gesellschaft zu einer Geldleistung an den einbringenden Gesellschafter.« Einordnung: Begriff der unbaren Entnahme; nicht modelliert.
* § 52, OGH **RS0118214** (`ECLI:AT:OGH0002:2003:RS0118214`, 6Ob196/03x; 2Ob143/07d; 6Ob165/16g; 2017-07-07): »Bei der Einbringung eines Unternehmens als Sacheinlage gegen Anteilsgewährung kann die Einlagenrückgewähr darin bestehen, dass der Verkehrswert des in die Kapitalgesellschaft eingebrachten Unternehmens unter Berücksichtigung der aufgrund unbarer Entnahmen bestehenden Verbindlichkeit der Gesellschaft die gewährte Stammeinlage nicht deckt oder die Entnahmen zu einer wertmäßigen Überschuldung des eingebrachten Unternehmens (Fehlen eines positiven Verkehrswertes) führt.« Einordnung: Einlagenrückgewähr (§ 82); nicht modelliert.
* § 53, OGH **RS0103887** (`ECLI:AT:OGH0002:1996:RS0103887`, 1Ob509/96; 1Ob135/06v; 6Ob80/11z; 2011-09-14): »Sobald ein Beschluß auf Erhöhung des Stammkapitals im Firmenbuch eingetragen wurde, ist jede Anfechtung der Übernahmserklärung (des Übernahmsvertrags) gegenüber der Gesellschaft mit beschränkter Haftung ausgeschlossen.« Einordnung: Keine Anfechtung der Übernahme ab der Eintragung (`anfechtungUebernahme53`, `eintragung53_beispiele`).
* § 53, OGH **RS0060501** (`ECLI:AT:OGH0002:1964:RS0060501`, 8Ob154/64; 1964-10-07): »Der Masseverwalter kann vor Aufhebung des Konkurses über die GmbH keine Klage auf Durchsetzung einer von den Gesellschaftern vor Konkurseröffnung zwar beschlossenen, aber noch nicht durchgeführten Abänderung des Gesellschaftsvertrages durch Erhöhung des Stammkapitals erheben, weil diese nicht dem Zwecke der Liquidation, sondern der Erweiterung der wirtschaftlichen Grundlage der Gesellschaft dient.« Einordnung: Keine Klage des Masseverwalters vor Aufhebung des Konkurses (`klageDesMasseverwalters53`, `eintragung53_beispiele`).

## Spannungen

### Formmängel der Übernahmserklärung heilen durch die Eintragung
**Art:** Einschränkung

**Wortlaut:** § 52 Abs 4 GmbHG: „Die Übernahmserklärung bedarf der Form eines Notariatsakts.“ (`NOR40152071`)

**Rechtsprechung:** OGH RS0049494, Entscheidungen von 1984 bis 2016: »Formmängel der notariellen Beurkundung einer Erhöhung des Stammkapitals einer GmbH und des Notariatsaktes über die Übernahmserklärung heilen jedem gegenüber durch die rechtskräftige Eintragung ins Handelsregister.«

**Modell:** `heilung52` lässt das Formergebnis nach dem Wortlaut stehen; nach der Rechtsprechung ist es nach rechtskräftiger Eintragung ‚nicht geregelt‘. `formUebernahmeNach52` und `formErhoehungsbeschlussNach52` rechnen damit die Form der Übernahmserklärung und des Erhöhungsbeschlusses: eine schriftliche Übernahmserklärung nach der Eintragung ist nach dem Wortlaut `ausgeschlossen`, nach der Rechtsprechung ‚nicht geregelt‘ (`form52_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Vier Wochen (§ 52 Abs 3):** ‚binnen vier Wochen vom Tage der Beschlußfassung an‘ rechnet das Modell als 28 Tage ab dem Tag nach dem Beschluss (Annahme, wie § 902 ABGB); ob ein Ende am Samstag nach Art 5 EuFrÜb auf den Montag rückt, sagt der Text nicht: `vierWochenEnde52` gibt dazwischen `offen` (`vorrecht52_samstag`). Ein Ende am Feiertag rückt in beiden Rahmen (`vorrecht52_feiertag`: Beschluss am 10. 11. 2026, Ende 8. 12., verschoben auf den 9. 12.).
* **Elektronischer Notariatsakt (§ 52 Abs 4):** § 4 Abs 3 nennt ihn für den Gesellschaftsvertrag ausdrücklich, § 52 Abs 4 nicht; `formUebernahme52` gibt `offen` (`form52_abweichung_4`).
* **‚in der Erklärung‘ (§ 52 Abs 5 Satz 2):** Ob ‚ferner‘ nur die Erklärung dritter Personen aus Satz 1 meint oder jede Übernahmserklärung, sagt der Text nicht; beide Lesarten in `Bezug52`, bei Abweichung `offen` (`angaben52_beispiele`).
* **§ 6 Abs 3 sinngemäß (§ 52 Abs 6):** ‚Bei der Errichtung der Gesellschaft‘ kann niemand mehrere Stammeinlagen übernehmen; ob das bei der Erhöhung sinngemäß gilt, ist offen (`Lesart6_52`, `kapital52_beispiele`).
* **§ 6a sinngemäß (§ 52 Abs 6):** Ob die Hälfte der Bareinlagen auf den Erhöhungsbetrag oder das erhöhte Stammkapital bezogen ist, ist offen (`Lesart6a_52`, `baranteil52_lesarten`).
* **§ 10 Abs 1 Satz 2 sinngemäß (§ 52 Abs 6):** Ob die neuen Bareinlagen zusammen 5 000 Euro eingezahlt erreichen müssen, ist offen (`Lesart10_52`, `einzahlung52_lesarten`).
* **Verjährung (§ 52 Abs 6 mit §§ 10 Abs 5 und 10a Abs 2):** ‚von der Eintragung der Gesellschaft an‘ sinngemäß von der Eintragung der Erhöhung an (Annahme, `verjaehrung52_beispiele`).
* **‚fristgemäß angekündigt‘ (§ 52 Abs 6):** Das Modell nimmt die Frist des § 38 Abs 4 (spätestens am dritten Tag vor der Versammlung, `Generalversammlung34.spaetesteAnkuendigung38`; Annahme); über einen Feiertag ist sie dort offen (`sacheinlage52_feiertag`). Ob bei Anwesenheit aller Gesellschafter die fehlende Ankündigung nicht schadet, sagt der Text nicht (`offen`, `sacheinlage52_grenze`).
* **‚deren Einzahlung erfolgt ist‘ (§ 53 Abs 1):** gelesen als die Mindesteinzahlung nach § 10 Abs 1 über § 52 Abs 6 (Annahme, `anmeldung53_grenze`).

## Befunde

Das Modul `Kapitalerhoehung52` bildet §§ 52 und 53 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Beschluss (`beschluss52_beispiele`, `beschluss52_wie_49`):** Für alle Beschlüsse einer sonstigen Abänderung ist § 52 Abs 1 genau dann ausgeschlossen, wenn der Abänderungsbeschluss nach `Vertragsaenderung49.beschlossen49` es ist; als Gegenstand des § 50 Abs 2 angegeben, zählt trotzdem die Mehrheit von drei Vierteln.
* **Zulassung und Vorrecht (`zulassung52_person_unerheblich`, `zulassung52_beispiele`, `verhaeltnis52_grenze`, `vorrecht52_feiertag`, `vorrecht52_samstag`, `vorrecht52_beispiele`):** 3 000 Euro von 10 000 Euro Erhöhung bei 30 % Beteiligung im Verhältnis, 3 000,01 Euro nicht; am letzten Tag der Frist `besteht`, am Tag danach ‚nicht geregelt‘; am Tag des Beschlusses `besteht`, davor `none`.
* **Form und Beitritt (`form52_beispiele`, `form52_abweichung_4`, `form52_abweichung_flex`, `beitritt52_beispiele`, `angaben52_beispiele`):** Notariatsakt erfüllt, andere Form ausgeschlossen; bei der FlexCo genügt für Unternehmenswert-Anteile die Schriftform, bei der GmbH nicht.
* **Kapital, Bareinlagen und Einzahlung (`kapital52_beispiele`, `kapital52_abweichung_flex`, `baranteil52_lesarten`, `baranteil52_grenze`, `einzahlung52_lesarten`, `einzahlung52_wie_10`):** Neue Stammeinlage zu 69,99 Euro ist ein Mangel (bei der FlexCo genügt 1 Euro); nach `Lesart10_52.mitSatz2` für alle Einlagen genau wie § 10 Abs 1 bei der Gründung.
* **Verjährung und Differenzhaftung (`verjaehrung52_beispiele`, `differenz52_beispiel`):** Eintragung am Feiertag 8. 12. 2026: Klage am 9. 12. 2031 rechtzeitig, am 10. 12. nicht. Abweichung von `Anmeldung9.differenzhaftungAnwendbar10a`: die nominelle Kapitalerhöhung (RS0126313) ist keine Erhöhung mit Sacheinlage nach § 52.
* **Ankündigung der Sacheinlagen (`sacheinlage52_grenze`, `sacheinlage52_feiertag`):** Versammlung am 18. 12. 2026: Ankündigung am 15. 12. genügt, am 16. 12. nicht.
* **Anmeldung (`anmeldung53_grenze`, `anmeldung53_mit_51`, `maengel53_beispiele`):** Erhöhung um 20 000 Euro: 19 999,99 Euro übernommen ‚nicht geregelt‘, 20 000 Euro mit 5 000 Euro eingezahlt `besteht`, ein Cent weniger ‚nicht geregelt‘; sämtliche Geschäftsführer zeichnen (§ 51).
* **Eintragung (`eintragung53_beispiele`, `eintragung52_zusammen`):** Für alle Tage ab der Eintragung wirkt die Erhöhung (§ 49 Abs 2), die Anfechtung der Übernahme ist ausgeschlossen und die Übernahme wirkt gegenüber jedermann.

**Annahmen:**

* Kodierung wie in `Vertragsaenderung49`: `besteht`, `ausgeschlossen`, ‚nicht geregelt‘; ‚nur‘, ‚setzt voraus‘, ‚bedarf‘ und ‚muß‘ sind notwendige Bedingungen, ‚können … zugelassen werden‘ ist eine Befugnis; ‚sind anzugeben‘ und ‚sind beizuschließen‘ sind Ordnungsvorschriften (Listen, kein Ausschlussgrund).
* Beträge in Cent, Tage als Tagnummer (`AVG.Fristen.tagNr`), Fristen über `Grundlagen.Fristende` mit `kalender2026`; Verhältnis und Hälfte als Kreuzmultiplikation ohne Rundung.
* ‚sinngemäß‘ übernimmt das ganze Ziel (§§ 6, 6a, 10, 10a aus `Gesellschaftsvertrag4` und `Anmeldung9`), mit der Erhöhung an Stelle der Errichtung; wo das zwei Lesarten lässt, sind beide gerechnet.
* Unmögliche Eingaben (Ausübung vor dem Beschluss, eigene Stammeinlage über der Summe, mehr übernommen als erhöht, Ankündigung nach der Versammlung, Klage vor der Eintragung) geben `none`.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `musterErhoehung52`, Verzeichnis `~/scratch/mut/gmbhg/Kapitalerhoehung52`): 128 Mutanten, 99 gültig, 96 getötet, 3 überlebt, 29 ungültig (Fehler in einer Definition). Ein erster Lauf ließ zwölf weitere Mutanten überleben (`imVerhaeltnis52` bei einem einzigen bisherigen Gesellschafter, `formErhoehungsbeschlussNach52` mit Notariatsakt und Aufgriffsrecht, `angabenVollstaendig52` mit fehlenden sonstigen Leistungen, fünf Vertauschungen in `barAnteilNach52` und `barAnteil52`, `sacheinlagebeschluss52` mit Ankündigung am Tag der Versammlung, `anmeldepflicht53` mit niedrigeren Bareinlagen nach § 6a); sie werden jetzt von den ergänzten Zeilen in `verhaeltnis52_grenze`, `form52_beispiele`, `angaben52_beispiele`, `sacheinlage52_grenze`, `anmeldung53_grenze` und vom Satz `baranteil52_grenze` getötet.

* **Überlebende (3), alle gleichwertig:** In `einzahlungGenuegt52` ist `niedrigerNach6a` in der Lesart `Lesart10_52.ohneSatz2` negiert (`einzahlungNach52` liest es dort nicht); in `sacheinlagebeschluss52` sind zweimal die Argumente von `kombiniere` vertauscht (`kombiniere` ist symmetrisch).
* **Sätze ohne brechenden Mutanten (6 von 28):** `beschluss52_beispiele`, `beschluss52_wie_49`, `zulassung52_person_unerheblich`, `form52_abweichung_4` und `form52_abweichung_flex` töten die Handmutanten unten; `differenz52_beispiel` rechnet nur mit `Anmeldung9` (Abgleich ohne eigene Definition).
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `erhoehungsbeschluss52`, `formUebernahme52`; dazu `zulassung52` (das Argument der Person wird nicht gelesen). Fünf Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-vertragsaenderung49/hand`), alle getötet: `erhoehungsbeschluss52` (Gegenstand nicht auf die sonstige Abänderung gesetzt; `ausgeschlossen` als ‚nicht geregelt‘), `formUebernahme52` (elektronischer Notariatsakt ‚nicht geregelt‘; andere Form `offen`), `zulassung52` (nur bisherige Gesellschafter).
* **Definitionen ohne Killer:** keine.

## Nicht modelliert

Nicht abgebildet sind die Haftung des Sacheinlageprüfers (RS0135503, RS0135426), die Einbringung von Kommanditanteilen und die Prüfung der Bewertung durch das Firmenbuchgericht (RS0113655), Nachschüsse und Schillingeröffnungsbilanz (RS0042087), unbare Entnahmen und Einlagenrückgewähr (RS0122772, RS0118214) und die Übertragung von Rechten aus einem unwirksamen Übernahmsvertrag (RS0142775 insoweit). RS0133094 bestätigt, dass es keine Sperre gibt, und hat keine eigene Komponente.

Alle Stellen der §§ 52 und 53 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52 und 53 GmbHG, OGH RS0049494, RS0142775, RS0103897, RS0103891, RS0103887, RS0060501 | `beschluss52_wie_49`, `verhaeltnis52_grenze`, `vorrecht52_feiertag`, `vorrecht52_samstag`, `form52_abweichung_flex`, `baranteil52_lesarten`, `einzahlung52_wie_10`, `sacheinlage52_feiertag`, `anmeldung53_grenze`

namespace AustrianLawLean.GmbHG.Kapitalerhoehung52

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung kombiniere)
open AustrianLawLean.GmbHG.Vertragsaenderung49 (Sicht49 Beurkundung49 Beschluss49)

/-! ## Beschluss (§ 52 Abs 1) -/

/-- **§ 52 Abs 1:** Die Erhöhung des Stammkapitals setzt einen Beschluss auf Abänderung des Gesellschaftsvertrages voraus: notwendige Bedingung. Der Beschluss wird nach §§ 49 und 50 geprüft (`Vertragsaenderung49.beschlossen49`), als sonstige Abänderung (drei Viertel, § 50 Abs 1; § 50 Abs 2 und 3 nennen die Erhöhung nicht). Ist er beschlossen (‚nicht geregelt‘ oder `besteht` dort), folgt die Erhöhung daraus allein nicht (‚nicht geregelt‘: Übernahme, Einzahlung, Anmeldung und Eintragung, §§ 52, 53, 49 Abs 2); `ausgeschlossen` und `offen` bleiben. Unmögliche Zahlen: `none`.
    * @key p52/abs1 -/
def erhoehungsbeschluss52 (b : Beschluss49) : Option Ausgang :=
  (Vertragsaenderung49.beschlossen49 { b with gegenstand := .sonstige }).map fun a =>
    match a with
    | .besteht | .nichtGeregelt => .nichtGeregelt
    | .ausgeschlossen => .ausgeschlossen
    | .offen => .offen

/-! ## Zulassung und Vorrecht (§ 52 Abs 2 und 3) -/

/-- Wer übernehmen will (§ 52 Abs 2). -/
inductive Uebernehmer52 where
  | bisherigerGesellschafter
  | anderePerson
  deriving DecidableEq, Repr

/-- **§ 52 Abs 2:** Zur Übernahme der neuen Stammeinlagen ‚können von der Gesellschaft die bisherigen Gesellschafter oder andere Personen zugelassen werden‘: Befugnis. Ist die Person von der Gesellschaft (im Beschluss) zugelassen, `besteht` die Befugnis zur Übernahme, gleich ob bisheriger Gesellschafter oder andere Person (Satz `zulassung52_person_unerheblich`); ohne Zulassung sagt Abs 2 nichts (‚nicht geregelt‘; das Vorrecht nach Abs 3 rechnet `vorrecht52`).
    * @key p52/abs2 -/
def zulassung52 (_p : Uebernehmer52) (vonDerGesellschaftZugelassen : Bool) : Ausgang :=
  if vonDerGesellschaftZugelassen then .besteht else .nichtGeregelt

/-- **§ 52 Abs 3 (Frist, ein Rahmen):** ‚binnen vier Wochen vom Tage der Beschlußfassung an‘: rechnerisch der Tag 28 Tage nach dem Tag des Beschlusses (der Tag des Beschlusses zählt nicht, das Ende fällt auf denselben Wochentag; Annahme), verschoben nach dem Rahmen `r`.
    * @key p52/abs3 -/
def vierWochenEndeNach52 (r : Regel) (k : Fristkalender) (beschluss : Datum) : Ende :=
  r.ende k (beschluss.toTag + 28)

/-- **§ 52 Abs 3 (Frist, offener Rahmen):** Ein Ende am Sonntag oder Feiertag rückt nach § 903 Satz 3 ABGB auf den nächsten Werktag (`Regel.abgb903`); ob auch ein Samstag verschiebt (Art 5 EuFrÜb, `Regel.art5`), sagen weder Text noch ein gelesener Rechtssatz. `Ende.aus` des frühesten und des spätesten Endes, `offen` dazwischen (dieselbe Linie wie `Generalversammlung34.entsprechungsfrist37`).
    * @key p52/abs3 -/
def vierWochenEnde52 (k : Fristkalender) (beschluss : Datum) : Ende :=
  let a := vierWochenEndeNach52 .abgb903 k beschluss
  let z := vierWochenEndeNach52 .art5 k beschluss
  Ende.aus (min a.frueh z.frueh) (max a.spaet z.spaet)

/-- **§ 52 Abs 3 (‚nach Verhältnis der bisherigen‘):** Liegt der begehrte Betrag innerhalb des Anteils, der dem Gesellschafter nach dem Verhältnis seiner bisherigen Stammeinlage zur Summe der bisherigen Stammeinlagen an der Erhöhung zusteht? Kreuzmultiplikation auf den Cent ohne Rundung: `begehrt · summe ≤ erhoehung · eigene`. Keine bisherigen Stammeinlagen, eine eigene über der Summe oder keine Erhöhung: unmögliche Eingabe (`none`).
    * @key p52/abs3 -/
def imVerhaeltnis52 (eigene summe erhoehung begehrt : Nat) : Option Bool :=
  if summe = 0 ∨ summe < eigene ∨ erhoehung = 0 then none
  else some (decide (begehrt * summe ≤ erhoehung * eigene))

/-- **§ 52 Abs 3:** Steht dem bisherigen Gesellschafter für den begehrten Betrag am Tag `ausuebung` das Vorrecht zur Übernahme zu? ‚Mangels einer anderweitigen Festsetzung im Gesellschaftsvertrage oder Erhöhungsbeschlusse‘: mit einer solchen Festsetzung sagt Abs 3 nichts (‚nicht geregelt‘). Sonst innerhalb des Verhältnisses (`imVerhaeltnis52`) bis zum Ende der vier Wochen (`vierWochenEnde52`): `besteht` bis zum frühesten Ende, ‚nicht geregelt‘ nach dem spätesten (Abs 3 gewährt dann kein Vorrecht; ein Verbot der Übernahme folgt daraus nicht), `offen` dazwischen. Für den Teil über dem Verhältnis ‚nicht geregelt‘. Ein Tag vor dem Beschluss und unmögliche Beträge: `none`.
    * @key p52/abs3 -/
def vorrecht52 (k : Fristkalender) (anderweitigFestgesetzt : Bool) (beschluss ausuebung : Datum) (eigene summe erhoehung begehrt : Nat) :
    Option Ausgang :=
  if ausuebung.toTag < beschluss.toTag then none
  else (imVerhaeltnis52 eigene summe erhoehung begehrt).map fun v =>
    if anderweitigFestgesetzt || !v then .nichtGeregelt
    else folgeWenn ((vierWochenEnde52 k beschluss).rechtzeitig ausuebung.toTag)

/-! ## Form und Inhalt der Übernahmserklärung (§ 52 Abs 4 und 5) -/

/-- **§ 52 Abs 4:** Die Übernahmserklärung bedarf der Form eines Notariatsakts: notwendige Bedingung. Notariatsakt ‚nicht geregelt‘ (erfüllt), andere Form `ausgeschlossen`. Ob ein elektronisch errichteter Notariatsakt (§ 69b NO) genügt, sagt Abs 4 nicht; § 4 Abs 3 Satz 1 nennt ihn für den Gesellschaftsvertrag ausdrücklich (`offen`, Satz `form52_abweichung_4`).
    * @key p52/abs4 -/
def formUebernahme52 (f : Gesellschaftsvertrag4.Form4) : Ausgang :=
  match f with
  | .notariatsakt => .nichtGeregelt
  | .elektronischerNotariatsakt => .offen
  | .andereForm => .ausgeschlossen

/-- **OGH RS0049494 (Heilung durch Eintragung):** »Formmängel der notariellen Beurkundung einer Erhöhung des Stammkapitals einer GmbH und des Notariatsaktes über die Übernahmserklärung heilen jedem gegenüber durch die rechtskräftige Eintragung ins Handelsregister.« Ein Formergebnis (`formUebernahme52` oder `Vertragsaenderung49.formBeschlussNach49`) nach der Sicht `s`: nach dem Wortlaut bleibt es; nach der Rechtsprechung ist es nach rechtskräftiger Eintragung ‚nicht geregelt‘ (der Formmangel steht nicht mehr entgegen).
    * @key p52/abs4 -/
def heilung52 (s : Sicht49) (formergebnis : Ausgang) (rechtskraeftigEingetragen : Bool) : Ausgang :=
  match s with
  | .wortlaut => formergebnis
  | .rechtsprechung => if rechtskraeftigEingetragen then .nichtGeregelt else formergebnis

/-- **§ 52 Abs 4 mit RS0049494:** die Form der Übernahmserklärung nach der Sicht `s`.
    * @key p52/abs4 -/
def formUebernahmeNach52 (s : Sicht49) (f : Gesellschaftsvertrag4.Form4) (rechtskraeftigEingetragen : Bool) : Ausgang :=
  heilung52 s (formUebernahme52 f) rechtskraeftigEingetragen

/-- **§ 52 Abs 1 mit § 49 Abs 1 Satz 2 und RS0049494:** die Form des Erhöhungsbeschlusses nach der Sicht `s` (`Vertragsaenderung49.formBeschlussNach49`), geheilt durch rechtskräftige Eintragung nach der Rechtsprechung.
    * @key p52/abs1 -/
def formErhoehungsbeschlussNach52 (s : Sicht49) (f : Beurkundung49) (alleGleichzeitigEinstimmig aufgriffsrecht rechtskraeftigEingetragen : Bool) :
    Ausgang :=
  heilung52 s (Vertragsaenderung49.formBeschlussNach49 s f alleGleichzeitigEinstimmig aufgriffsrecht) rechtskraeftigEingetragen

/-- **§ 52 Abs 5 Satz 1:** In der Übernahmserklärung dritter Personen ‚muß der Beitritt zur Gesellschaft nach Maßgabe des Gesellschaftsvertrages beurkundet werden‘: notwendige Bedingung für den Übernahmsvertrag eines Dritten (wie ‚muß‘ in § 49 Abs 1 Satz 2). Nach OGH RS0142775 liegt ohne die Erklärung des Beitritts »kein wirksamer Übernahmsvertrag« vor (der Rechtssatz betrifft einen im Beschluss namentlich genannten, allein zugelassenen Dritten; die Übertragung auf jeden Dritten folgt dem Wortlaut des Abs 5). Fehlt der Beitritt: `ausgeschlossen`; mit ihm ‚nicht geregelt‘; für bisherige Gesellschafter regelt Satz 1 nichts.
    * @key p52/abs5/satz1 -/
def beitritt52 (p : Uebernehmer52) (beitrittBeurkundet : Bool) : Ausgang :=
  match p with
  | .bisherigerGesellschafter => .nichtGeregelt
  | .anderePerson => notwendigeBedingung (Wertung.ofBool beitrittBeurkundet)

/-- Eine Angabe der Übernahmserklärung nach § 52 Abs 5 Satz 2. -/
inductive Angabe52 where
  | betragDerStammeinlage
  | sonstigeLeistungen
  deriving DecidableEq, Repr

/-- Worauf sich ‚in der Erklärung‘ (§ 52 Abs 5 Satz 2) bezieht (Lesart, keine Voreinstellung). -/
inductive Bezug52 where
  /-- Nur auf die Übernahmserklärung dritter Personen aus Satz 1. -/
  | nurDritte
  /-- Auf jede Übernahmserklärung. -/
  | jedeErklaerung
  deriving DecidableEq, Repr

/-- **§ 52 Abs 5 Satz 2 (eine Lesart):** In der Erklärung sind außer dem Betrag der Stammeinlage auch die sonstigen Leistungen anzugeben, zu denen der Übernehmer nach dem Gesellschaftsvertrag verpflichtet sein soll. Die fehlenden Angaben (sonstige Leistungen nur, wenn der Vertrag welche vorsieht); ‚sind anzugeben‘ ist eine Ordnungsvorschrift ohne genannte Rechtsfolge (kein Ausschlussgrund). Nach `Bezug52.nurDritte` gilt der Satz nicht für bisherige Gesellschafter.
    * @key p52/abs5/satz2 -/
def fehlendeAngabenNach52 (l : Bezug52) (p : Uebernehmer52) (betragAngegeben sonstigeVorgesehen sonstigeAngegeben : Bool) : List Angabe52 :=
  if l = .nurDritte && p = .bisherigerGesellschafter then []
  else (if betragAngegeben then [] else [.betragDerStammeinlage]) ++
    (if sonstigeVorgesehen && !sonstigeAngegeben then [.sonstigeLeistungen] else [])

/-- **§ 52 Abs 5 Satz 2 (offene Lesart):** Sind die Angaben vollständig? Nach beiden Lesarten ja: `ja`; nach keiner: `nein`; sonst `offen`.
    * @key p52/abs5/satz2 -/
def angabenVollstaendig52 (p : Uebernehmer52) (betragAngegeben sonstigeVorgesehen sonstigeAngegeben : Bool) : Wertung :=
  let x := (fehlendeAngabenNach52 .nurDritte p betragAngegeben sonstigeVorgesehen sonstigeAngegeben).isEmpty
  let y := (fehlendeAngabenNach52 .jedeErklaerung p betragAngegeben sonstigeVorgesehen sonstigeAngegeben).isEmpty
  if x = y then Wertung.ofBool x else .offen

/-! ## Gründungsvorschriften sinngemäß (§ 52 Abs 6 erster Halbsatz) -/

/-- Ob § 6 Abs 3 (‚Bei der Errichtung …‘) sinngemäß auch für die Erhöhung gilt (Lesart, keine Voreinstellung). -/
inductive Lesart6_52 where
  | ohneAbs3
  | mitAbs3
  deriving DecidableEq, Repr

/-- **§ 52 Abs 6 mit § 6 (eine Lesart):** Die Mängel des erhöhten Stammkapitals nach § 6 Abs 1 und 3 (`Gesellschaftsvertrag4.maengel6`): auf Euro, mindestens 10 000 Euro, Summe der Stammeinlagen, jede mindestens 70 Euro; § 6 Abs 3 je nach Lesart. Das erhöhte Stammkapital muss das bisherige zuzüglich der Erhöhung sein; sonst oder ohne Erhöhung: unmögliche Eingabe (`none`).
    * @key p52/abs6 -/
def maengelNach52 (l : Lesart6_52) (bisherigesStammkapital erhoehung : Nat) (k : Gesellschaftsvertrag4.Kapital6) :
    Option (List Gesellschaftsvertrag4.Mangel6) :=
  if erhoehung = 0 ∨ k.stammkapital ≠ bisherigesStammkapital + erhoehung then none
  else some (Gesellschaftsvertrag4.maengel6 (l = .mitAbs3) k)

/-- **§ 52 Abs 6 mit § 6 (offene Lesart):** Ist das erhöhte Stammkapital mangelfrei? Nach beiden Lesarten: `ja`/`nein`; sonst `offen`.
    * @key p52/abs6 -/
def kapitalMangelfrei52 (bisherigesStammkapital erhoehung : Nat) (k : Gesellschaftsvertrag4.Kapital6) : Option Wertung :=
  match maengelNach52 .ohneAbs3 bisherigesStammkapital erhoehung k, maengelNach52 .mitAbs3 bisherigesStammkapital erhoehung k with
  | some x, some y => some (if x.isEmpty = y.isEmpty then Wertung.ofBool x.isEmpty else .offen)
  | _, _ => none

/-- Worauf sich die Hälfte des § 6a Abs 1 bei der Erhöhung sinngemäß bezieht (Lesart, keine Voreinstellung). -/
inductive Lesart6a_52 where
  /-- Auf den Erhöhungsbetrag (die neuen Stammeinlagen). -/
  | erhoehungsbetrag
  /-- Auf das erhöhte Stammkapital insgesamt. -/
  | erhoehtesStammkapital
  deriving DecidableEq, Repr

/-- **§ 52 Abs 6 mit § 6a (eine Lesart):** Mindestens die Hälfte durch bar zu leistende Stammeinlagen (`Gesellschaftsvertrag4.barAnteil6a`, mit den Ausnahmen der Abs 2 bis 4 als Wertungen): bezogen auf die neuen Stammeinlagen oder auf das erhöhte Stammkapital (bisherige Bar- und Sacheinlagen dazugezählt; die Anrechnung eines Unternehmens nur bei den neuen).
    * @key p52/abs6 -/
def barAnteilNach52 (l : Lesart6a_52) (voraussetzungenAbs2 aktienrechtlichenVorschriftenEntsprochen : Wertung)
    (bisherigeBar bisherigeSach neueBar anrechnungUnternehmen neueSach : Nat) : Ausgang :=
  match l with
  | .erhoehungsbetrag => Gesellschaftsvertrag4.barAnteil6a voraussetzungenAbs2 aktienrechtlichenVorschriftenEntsprochen neueBar anrechnungUnternehmen neueSach
  | .erhoehtesStammkapital =>
      Gesellschaftsvertrag4.barAnteil6a voraussetzungenAbs2 aktienrechtlichenVorschriftenEntsprochen (bisherigeBar + neueBar) anrechnungUnternehmen
        (bisherigeSach + neueSach)

/-- **§ 52 Abs 6 mit § 6a (offene Lesart):** gleich nach beiden Lesarten: dieser Ausgang; sonst `offen` (`Vertragsaenderung49.beide49`).
    * @key p52/abs6 -/
def barAnteil52 (voraussetzungenAbs2 aktienrechtlichenVorschriftenEntsprochen : Wertung)
    (bisherigeBar bisherigeSach neueBar anrechnungUnternehmen neueSach : Nat) : Ausgang :=
  Vertragsaenderung49.beide49
    (barAnteilNach52 .erhoehungsbetrag voraussetzungenAbs2 aktienrechtlichenVorschriftenEntsprochen bisherigeBar bisherigeSach neueBar anrechnungUnternehmen neueSach)
    (barAnteilNach52 .erhoehtesStammkapital voraussetzungenAbs2 aktienrechtlichenVorschriftenEntsprochen bisherigeBar bisherigeSach neueBar anrechnungUnternehmen neueSach)

/-- Ob § 10 Abs 1 Satz 2 (insgesamt 5 000 Euro) sinngemäß für die neuen Bareinlagen gilt (Lesart, keine Voreinstellung). -/
inductive Lesart10_52 where
  /-- Nur Satz 1 und 3 (je Einlage ein Viertel, mindestens 70 Euro; Sachleistung sofort). -/
  | ohneSatz2
  /-- Auch Satz 2 für die neuen Bareinlagen zusammen. -/
  | mitSatz2
  deriving DecidableEq, Repr

/-- **§ 52 Abs 6 mit § 10 Abs 1 (eine Lesart):** Ist auf die neuen Stammeinlagen genug eingezahlt? Je Einlage nach § 10 Abs 1 Satz 1 und 3 (`Anmeldung9.bareinzahlungGenuegt10`, `Anmeldung9.sachleistungGenuegt10`); nach `Lesart10_52.mitSatz2` zusätzlich Satz 2 (`Anmeldung9.einzahlungGenuegt10`).
    * @key p52/abs6 -/
def einzahlungNach52 (l : Lesart10_52) (niedrigerNach6a : Bool) (neu : List Anmeldung9.Einlage10) : Bool :=
  match l with
  | .ohneSatz2 => neu.all (fun e => Anmeldung9.bareinzahlungGenuegt10 e && Anmeldung9.sachleistungGenuegt10 e)
  | .mitSatz2 => Anmeldung9.einzahlungGenuegt10 niedrigerNach6a neu

/-- **§ 52 Abs 6 mit § 10 Abs 1 (offene Lesart):** nach beiden Lesarten genug: `ja`; nach keiner: `nein`; sonst `offen`.
    * @key p52/abs6 -/
def einzahlungGenuegt52 (niedrigerNach6a : Bool) (neu : List Anmeldung9.Einlage10) : Wertung :=
  let x := einzahlungNach52 .ohneSatz2 niedrigerNach6a neu
  let y := einzahlungNach52 .mitSatz2 niedrigerNach6a neu
  if x = y then Wertung.ofBool x else .offen

/-- Ein Ersatzanspruch der Gesellschaft bei der Erhöhung (§ 52 Abs 6 mit § 10 Abs 4 und § 10a Abs 1). -/
inductive Anspruch52 where
  /-- Haftung der Geschäftsführer für falsche Angaben (§ 10 Abs 4). -/
  | haftungDerGeschaeftsfuehrer
  /-- Einlage in Geld für den Fehlbetrag einer Sacheinlage (§ 10a Abs 1). -/
  | differenzhaftung
  deriving DecidableEq, Repr

/-- **§ 52 Abs 6 mit § 10 Abs 5 und § 10a Abs 2:** Ist die Klage am Tag `klage` vor Ablauf der Verjährung erhoben? Fünf Jahre ‚von der Eintragung der Gesellschaft an‘ bzw. ‚seit der Eintragung der Gesellschaft‘, sinngemäß von der Eintragung der Erhöhung an (`Anmeldung9.verjaehrungsende10`, `Anmeldung9.verjaehrungsende10a`, offener Rahmen); eine Klage vor dieser Eintragung ist eine unmögliche Eingabe (`none`).
    * @key p52/abs6 -/
def klageRechtzeitig52 (k : Fristkalender) (a : Anspruch52) (eintragungDerErhoehung klage : Datum) : Option Wertung :=
  if klage.toTag < eintragungDerErhoehung.toTag then none
  else
    let e := match a with
      | .haftungDerGeschaeftsfuehrer => Anmeldung9.verjaehrungsende10 k eintragungDerErhoehung
      | .differenzhaftung => Anmeldung9.verjaehrungsende10a k eintragungDerErhoehung
    some (e.rechtzeitig klage.toTag)

/-! ## Beschluss über Sacheinlagen (§ 52 Abs 6 zweiter Halbsatz) -/

/-- **§ 52 Abs 6 zweiter Halbsatz mit § 6 Abs 4:** Kann der Beschluss über eine Kapitalerhöhung mit Sacheinlagen gefasst werden? ‚nur …, wenn die Einbringung von Sacheinlagen ausdrücklich und fristgemäß angekündigt worden ist‘: notwendige Bedingung. ‚Ausdrücklich‘ ist eine Wertung; ‚fristgemäß‘ nach der Frist der Ankündigung des § 38 Abs 4 (spätestens am dritten Tag vor der Versammlung, `Generalversammlung34.spaetesteAnkuendigung38`; Annahme); ohne Ankündigung `nein`. Fehlt die Ankündigung feststehend, sind aber sämtliche Gesellschafter anwesend oder vertreten, sagt der Text nicht, ob § 38 Abs 4 auch hier hilft (`offen`). Dazu die Festsetzung nach § 6 Abs 4 sinngemäß im Beschluss (`festsetzungNach6Abs4`, aus `Gesellschaftsvertrag4.festsetzung6`), zusammengeführt mit `kombiniere`. Ohne Sacheinlagen ‚nicht geregelt‘; eine Ankündigung nach der Versammlung ist unmöglich (`none`).
    * @key p52/abs6 -/
def sacheinlagebeschluss52 (k : Fristkalender) (mitSacheinlagen : Bool) (ausdruecklich : Wertung) (ankuendigung : Option Datum)
    (versammlung : Datum) (alleAnwesendOderVertreten : Bool) (festsetzungNach6Abs4 : Ausgang) : Option Ausgang :=
  match ankuendigung with
  | some a => if versammlung.toTag < a.toTag then none else some (if !mitSacheinlagen then .nichtGeregelt else
      let ank := notwendigeBedingung (Wertung.und ausdruecklich ((Generalversammlung34.spaetesteAnkuendigung38 k versammlung).rechtzeitig a.toTag))
      let ank' := if alleAnwesendOderVertreten && ank = .ausgeschlossen then .offen else ank
      kombiniere ank' festsetzungNach6Abs4)
  | none => some (if !mitSacheinlagen then .nichtGeregelt else
      kombiniere (if alleAnwesendOderVertreten then .offen else .ausgeschlossen) festsetzungNach6Abs4)

/-! ## Anmeldung (§ 53) -/

/-- Der Betrag einer neuen Stammeinlage (bar und Sacheinlage).
    * Keine Stelle des Gesetzes; Baustein. -/
def stammeinlage52 (e : Anmeldung9.Einlage10) : Nat := e.bar + e.sach

/-- **§ 53 Abs 1 mit § 52 Abs 6 und § 10 Abs 1:** Ist der Erhöhungsbeschluss zum Firmenbuch anzumelden? ‚sobald das erhöhte Stammkapital durch Übernahme der Stammeinlagen gedeckt und deren Einzahlung erfolgt ist‘: Decken die übernommenen neuen Stammeinlagen den Erhöhungsbetrag nicht, ‚nicht geregelt‘ (noch nicht); decken sie ihn, nach der Einzahlung (Mindesteinzahlung nach § 10 Abs 1 über § 52 Abs 6, `einzahlungGenuegt52`; Annahme) `besteht` (Wertung). Übernommene Stammeinlagen über dem Erhöhungsbetrag oder keine Erhöhung: `none`. Anmelden müssen sämtliche Geschäftsführer (§ 51 Abs 1 Satz 1, `Vertragsaenderung49.anmeldung51`).
    * @key p53/abs1 -/
def anmeldepflicht53 (niedrigerNach6a : Bool) (erhoehung : Nat) (neu : List Anmeldung9.Einlage10) : Option Ausgang :=
  let uebernommen := Anmeldung9.summe10 stammeinlage52 neu
  if erhoehung = 0 ∨ erhoehung < uebernommen then none
  else if uebernommen < erhoehung then some .nichtGeregelt
  else some (folgeWenn (einzahlungGenuegt52 niedrigerNach6a neu))

/-- In welcher Form eine Übernahmserklärung der Anmeldung beiliegt (§ 53 Abs 2). -/
inductive Beilageform53 where
  | notarielleAusfertigung
  | beglaubigteAbschrift
  /-- Eine einfache Kopie oder andere Form. -/
  | andere
  deriving DecidableEq, Repr

/-- Ein Mangel der Anmeldung der Erhöhung. -/
inductive Mangel53 where
  /-- § 52 Abs 6 mit § 10 Abs 3: ein Mangel der Erklärungen und Nachweise. -/
  | nach10 (m : Anmeldung9.Mangel10)
  /-- § 53 Abs 2: keine Übernahmserklärung beigeschlossen. -/
  | keineUebernahmserklaerung
  /-- § 53 Abs 2: eine Übernahmserklärung nicht in notarieller Ausfertigung oder beglaubigter Abschrift. -/
  | uebernahmserklaerungNichtInForm
  deriving DecidableEq, Repr

/-- **§ 53 Abs 2 und § 52 Abs 6 mit § 10 Abs 3:** Die Mängel der Anmeldung: die Erklärungen und Nachweise des § 10 Abs 3 sinngemäß (`Anmeldung9.maengelDerAnmeldung10`) und die Übernahmserklärungen in notarieller Ausfertigung oder beglaubigter Abschrift (‚sind beizuschließen‘). Ordnungsvorschriften ohne genannte Rechtsfolge: die Liste ist kein Ausschlussgrund.
    * @key p53/abs2
    * @key p52/abs6 -/
def maengelAnmeldung53 (u : Anmeldung9.Anmeldeunterlagen10) (beilagen : List Beilageform53) : List Mangel53 :=
  (Anmeldung9.maengelDerAnmeldung10 u).map .nach10 ++
  (if beilagen.isEmpty then [.keineUebernahmserklaerung]
   else if beilagen.all (fun b => b ≠ .andere) then [] else [.uebernahmserklaerungNichtInForm])

/-! ## Rechtsprechung zur Wirkung der Eintragung -/

/-- **OGH RS0103897 (zu § 52):** »Mit Abschluß des Übernahmsvertrags - hier eines Sacheinlagevertrags - erwirbt die Gesellschaft unter dem Vorbehalt des Wirksamwerdens der Kapitalerhöhung durch Eintragung des Erhöhungsbeschlusses im Firmenbuch einen klagbaren Anspruch auf Leistung der für die Kapitalerhöhung übernommenen Einlage.« Mit dem Übernahmsvertrag `besteht` der (unter diesem Vorbehalt stehende) Anspruch; ohne ihn sagt der Rechtssatz nichts.
    * @key p52/abs2 -/
def einlageanspruch52 (uebernahmsvertragGeschlossen : Bool) : Ausgang :=
  if uebernahmsvertragGeschlossen then .besteht else .nichtGeregelt

/-- **OGH RS0103887 (zu § 53):** »Sobald ein Beschluß auf Erhöhung des Stammkapitals im Firmenbuch eingetragen wurde, ist jede Anfechtung der Übernahmserklärung (des Übernahmsvertrags) gegenüber der Gesellschaft mit beschränkter Haftung ausgeschlossen.« Am Tag `tag`: ab dem Tag der Eintragung `ausgeschlossen`; davor oder ohne Eintragung ‚nicht geregelt‘.
    * @key p53/abs1 -/
def anfechtungUebernahme53 (eintragung : Option Datum) (tag : Datum) : Ausgang :=
  match eintragung with
  | some e => if e.toTag ≤ tag.toTag then .ausgeschlossen else .nichtGeregelt
  | none => .nichtGeregelt

/-- **OGH RS0103891 (zu § 52):** »Die Übernahmserklärung (der Übernahmsvertrag) wirkt nach der Eintragung der Kapitalerhöhung im Firmenbuch nicht nur gegenüber der Gesellschaft, sondern gegenüber jedermann.« Wirkung gegenüber jedermann am Tag `tag`: ab dem Tag der Eintragung `besteht`; davor sagt der Rechtssatz nichts.
    * @key p52/abs4 -/
def wirkungGegenueberJedermann52 (eintragung : Option Datum) (tag : Datum) : Ausgang :=
  match eintragung with
  | some e => if e.toTag ≤ tag.toTag then .besteht else .nichtGeregelt
  | none => .nichtGeregelt

/-- **OGH RS0060501 (zu § 53):** Der Masseverwalter kann vor Aufhebung des Konkurses keine Klage auf Durchsetzung einer beschlossenen, aber nicht durchgeführten Erhöhung erheben, »weil diese nicht dem Zwecke der Liquidation, sondern der Erweiterung der wirtschaftlichen Grundlage der Gesellschaft dient«: vor der Aufhebung `ausgeschlossen`, danach sagt der Rechtssatz nichts.
    * @key p53/abs1 -/
def klageDesMasseverwalters53 (konkursAufgehoben : Bool) : Ausgang :=
  if konkursAufgehoben then .nichtGeregelt else .ausgeschlossen

/-! ## Sätze zu § 52 Abs 1 bis 3 -/

/-- Muster: Erhöhungsbeschluss mit 75 zu 25 Stimmen, notariell beurkundet, fünf Gesellschafter. -/
def musterErhoehung52 : Beschluss49 :=
  ⟨.beschlussDerGesellschafter, .notarielleBeurkundung, false, false, .sonstige, none, 75, 25, 0, false, .offen, .keiner, 5, 4, 0, 0⟩

/-- § 52 Abs 1: Mit drei Vierteln ‚nicht geregelt‘ (Voraussetzung erfüllt); 74 zu 25 `ausgeschlossen`; als Gegenstand des § 50 Abs 2 angegeben zählt trotzdem Abs 1 (51 zu 49 `ausgeschlossen`); ohne Beurkundung `ausgeschlossen`. -/
theorem beschluss52_beispiele :
    erhoehungsbeschluss52 musterErhoehung52 = some .nichtGeregelt ∧
    erhoehungsbeschluss52 { musterErhoehung52 with ja := 74 } = some .ausgeschlossen ∧
    erhoehungsbeschluss52 { musterErhoehung52 with gegenstand := .herabsetzungEntlohnung, ja := 51, nein := 49 } = some .ausgeschlossen ∧
    erhoehungsbeschluss52 { musterErhoehung52 with form := .andere } = some .ausgeschlossen ∧
    erhoehungsbeschluss52 { musterErhoehung52 with aufgriffsrecht := true } = some .offen ∧
    erhoehungsbeschluss52 { musterErhoehung52 with betroffene := 9 } = none := by decide

/-- **Abgleich mit `Vertragsaenderung49` (für alle Beschlüsse einer sonstigen Abänderung):** § 52 Abs 1 ist `ausgeschlossen` genau dann, wenn der Abänderungsbeschluss es ist. -/
theorem beschluss52_wie_49 (b : Beschluss49) (h : b.gegenstand = .sonstige) :
    erhoehungsbeschluss52 b = some .ausgeschlossen ↔ Vertragsaenderung49.beschlossen49 b = some .ausgeschlossen := by
  have hb : { b with gegenstand := .sonstige } = b := by cases b; simp_all
  unfold erhoehungsbeschluss52
  rw [hb]
  cases Vertragsaenderung49.beschlossen49 b with
  | none => simp
  | some a => cases a <;> simp

/-- § 52 Abs 2: Ob bisheriger Gesellschafter oder andere Person, ist unerheblich (für alle Eingaben). -/
theorem zulassung52_person_unerheblich (z : Bool) :
    zulassung52 .bisherigerGesellschafter z = zulassung52 .anderePerson z := rfl

/-- § 52 Abs 2: Mit Zulassung `besteht`, ohne ‚nicht geregelt‘. -/
theorem zulassung52_beispiele :
    zulassung52 .anderePerson true = .besteht ∧ zulassung52 .bisherigerGesellschafter false = .nichtGeregelt := by decide

/-- **Grenze (§ 52 Abs 3, Verhältnis auf den Cent):** Bisherige Stammeinlagen 30 000 von 100 000 Euro, Erhöhung 10 000 Euro: 3 000 Euro im Verhältnis, 3 000,01 Euro nicht; ein einziger bisheriger Gesellschafter (eigene gleich Summe) hat das Vorrecht auf die ganze Erhöhung; unmögliche Eingaben `none`. -/
theorem verhaeltnis52_grenze :
    imVerhaeltnis52 3000000 10000000 1000000 300000 = some true ∧
    imVerhaeltnis52 3000000 10000000 1000000 300001 = some false ∧
    imVerhaeltnis52 1 3 100 33 = some true ∧ imVerhaeltnis52 1 3 100 34 = some false ∧
    imVerhaeltnis52 3000000 0 1000000 1 = none ∧ imVerhaeltnis52 4 3 1000000 1 = none ∧
    imVerhaeltnis52 1 1 100 100 = some true ∧ imVerhaeltnis52 1 1 100 101 = some false ∧
    imVerhaeltnis52 1 3 0 0 = none := by decide

/-- **Frist (§ 52 Abs 3, Feiertag):** Beschluss am Dienstag, 10. 11. 2026: Ende rechnerisch am 8. 12. (Feiertag), verschoben auf den 9. 12.; am 9. 12. `besteht`, am 10. 12. ‚nicht geregelt‘. Am Tag des Beschlusses selbst `besteht`, am Vortag unmöglich (`none`). -/
theorem vorrecht52_feiertag :
    vierWochenEnde52 kalender2026 ⟨2026, 11, 10⟩ = .am (tagNr 2026 12 9) ∧
    vorrecht52 kalender2026 false ⟨2026, 11, 10⟩ ⟨2026, 12, 9⟩ 3000000 10000000 1000000 300000 = some .besteht ∧
    vorrecht52 kalender2026 false ⟨2026, 11, 10⟩ ⟨2026, 12, 10⟩ 3000000 10000000 1000000 300000 = some .nichtGeregelt ∧
    vorrecht52 kalender2026 false ⟨2026, 11, 10⟩ ⟨2026, 11, 10⟩ 3000000 10000000 1000000 300000 = some .besteht ∧
    vorrecht52 kalender2026 false ⟨2026, 11, 10⟩ ⟨2026, 11, 9⟩ 3000000 10000000 1000000 300000 = none := by decide

/-- **Frist (§ 52 Abs 3, Samstag und Weihnachten):** Beschluss am Samstag, 14. 11. 2026: Ende Samstag, 12. 12., nach § 903 ABGB bleibt es, nach Art 5 EuFrÜb Montag, 14. 12. (`offen` dazwischen). Beschluss am Freitag, 27. 11.: Ende am 25. 12. (Christtag), 26. 12. (Stefanitag), 27. 12. (Sonntag), also Montag, 28. 12. -/
theorem vorrecht52_samstag :
    vierWochenEnde52 kalender2026 ⟨2026, 11, 14⟩ = .offen (tagNr 2026 12 12) (tagNr 2026 12 14) ∧
    vorrecht52 kalender2026 false ⟨2026, 11, 14⟩ ⟨2026, 12, 12⟩ 1 2 100 50 = some .besteht ∧
    vorrecht52 kalender2026 false ⟨2026, 11, 14⟩ ⟨2026, 12, 13⟩ 1 2 100 50 = some .offen ∧
    vorrecht52 kalender2026 false ⟨2026, 11, 14⟩ ⟨2026, 12, 14⟩ 1 2 100 50 = some .offen ∧
    vorrecht52 kalender2026 false ⟨2026, 11, 14⟩ ⟨2026, 12, 15⟩ 1 2 100 50 = some .nichtGeregelt ∧
    vierWochenEnde52 kalender2026 ⟨2026, 11, 27⟩ = .am (tagNr 2026 12 28) ∧
    vierWochenEndeNach52 .abgb903 kalender2026 ⟨2026, 11, 14⟩ = .am (tagNr 2026 12 12) ∧
    vierWochenEndeNach52 .art5 kalender2026 ⟨2026, 11, 14⟩ = .am (tagNr 2026 12 14) := by decide

/-- § 52 Abs 3: Mit anderweitiger Festsetzung kein Vorrecht nach Abs 3; über dem Verhältnis ebenso (‚nicht geregelt‘). -/
theorem vorrecht52_beispiele :
    vorrecht52 kalender2026 true ⟨2026, 11, 10⟩ ⟨2026, 11, 11⟩ 3000000 10000000 1000000 300000 = some .nichtGeregelt ∧
    vorrecht52 kalender2026 false ⟨2026, 11, 10⟩ ⟨2026, 11, 11⟩ 3000000 10000000 1000000 300001 = some .nichtGeregelt ∧
    vorrecht52 kalender2026 false ⟨2026, 11, 10⟩ ⟨2026, 11, 11⟩ 3000000 0 1000000 1 = none := by decide

/-! ## Sätze zu § 52 Abs 4 und 5 -/

/-- § 52 Abs 4 und RS0049494: Notariatsakt ‚nicht geregelt‘, andere Form `ausgeschlossen`, elektronisch `offen`; nach der Rechtsprechung heilt die rechtskräftige Eintragung, und für den Beschluss gelten ohne sie Notariatsakt aller Gesellschafter und Aufgriffsrecht wie in `Vertragsaenderung49.formBeschlussNach49`; RS0103891: Wirkung gegenüber jedermann ab dem Tag der Eintragung. -/
theorem form52_beispiele :
    formUebernahme52 .notariatsakt = .nichtGeregelt ∧ formUebernahme52 .andereForm = .ausgeschlossen ∧
    formUebernahme52 .elektronischerNotariatsakt = .offen ∧
    formUebernahmeNach52 .wortlaut .andereForm true = .ausgeschlossen ∧
    formUebernahmeNach52 .rechtsprechung .andereForm true = .nichtGeregelt ∧
    formUebernahmeNach52 .rechtsprechung .andereForm false = .ausgeschlossen ∧
    formErhoehungsbeschlussNach52 .rechtsprechung .andere false false true = .nichtGeregelt ∧
    formErhoehungsbeschlussNach52 .rechtsprechung .andere false false false = .ausgeschlossen ∧
    formErhoehungsbeschlussNach52 .wortlaut .andere false false true = .ausgeschlossen ∧
    formErhoehungsbeschlussNach52 .rechtsprechung .notariatsakt true false false = .nichtGeregelt ∧
    formErhoehungsbeschlussNach52 .rechtsprechung .notariatsakt false false false = .ausgeschlossen ∧
    formErhoehungsbeschlussNach52 .rechtsprechung .notarielleBeurkundung false true false = .ausgeschlossen ∧
    formErhoehungsbeschlussNach52 .rechtsprechung .notarielleBeurkundung false false false = .nichtGeregelt ∧
    wirkungGegenueberJedermann52 (some ⟨2026, 12, 9⟩) ⟨2026, 12, 8⟩ = .nichtGeregelt ∧
    wirkungGegenueberJedermann52 (some ⟨2026, 12, 9⟩) ⟨2026, 12, 9⟩ = .besteht ∧
    wirkungGegenueberJedermann52 none ⟨2026, 12, 9⟩ = .nichtGeregelt ∧
    einlageanspruch52 true = .besteht ∧ einlageanspruch52 false = .nichtGeregelt := by decide

/-- **Abweichung von § 4 Abs 3 (`Gesellschaftsvertrag4.formErfordernis4`):** Notariatsakt und andere Form gehen gleich aus; den elektronischen Notariatsakt nennt nur § 4 Abs 3. -/
theorem form52_abweichung_4 :
    formUebernahme52 .notariatsakt = Gesellschaftsvertrag4.formErfordernis4 .wortlaut .gesellschaftsvertrag .notariatsakt ∧
    formUebernahme52 .andereForm = Gesellschaftsvertrag4.formErfordernis4 .wortlaut .gesellschaftsvertrag .andereForm ∧
    formUebernahme52 .elektronischerNotariatsakt = .offen ∧
    Gesellschaftsvertrag4.formErfordernis4 .wortlaut .gesellschaftsvertrag .elektronischerNotariatsakt = .nichtGeregelt := by decide

/-- **Abweichung von `FlexKapGG.Anteile` (§ 9 Abs 6 FlexKapGG):** Bei der FlexCo reicht für die Übernahme von Unternehmenswert-Anteilen die Schriftform; bei der GmbH ist die schriftliche Übernahmserklärung nach § 52 Abs 4 ausgeschlossen. Für Geschäftsanteile ist der Notariatsakt in beiden formgerecht. -/
theorem form52_abweichung_flex :
    formUebernahme52 .andereForm = .ausgeschlossen ∧
    FlexKapGG.Anteile.formgerechtFlex .unternehmenswertAnteil .schriftlich = true ∧
    formUebernahme52 .notariatsakt = .nichtGeregelt ∧
    FlexKapGG.Anteile.formgerechtFlex .geschaeftsanteil .notariatsakt = true := by decide

/-- § 52 Abs 5 Satz 1 (mit RS0142775): Ohne Beitritt kein wirksamer Übernahmsvertrag eines Dritten; für bisherige Gesellschafter regelt Satz 1 nichts (für alle Eingaben). -/
theorem beitritt52_beispiele (b : Bool) :
    beitritt52 .anderePerson false = .ausgeschlossen ∧ beitritt52 .anderePerson true = .nichtGeregelt ∧
    beitritt52 .bisherigerGesellschafter b = .nichtGeregelt := ⟨rfl, rfl, rfl⟩

/-- § 52 Abs 5 Satz 2 mit beiden Lesarten des Bezugs: Fehlt beim bisherigen Gesellschafter der Betrag, gehen die Lesarten auseinander (`offen`); beim Dritten nicht (`nein`, auch wenn nur die vorgesehenen sonstigen Leistungen fehlen); sonstige Leistungen nur, wenn vorgesehen. -/
theorem angaben52_beispiele :
    fehlendeAngabenNach52 .jedeErklaerung .anderePerson false true false = [.betragDerStammeinlage, .sonstigeLeistungen] ∧
    fehlendeAngabenNach52 .nurDritte .anderePerson true true false = [.sonstigeLeistungen] ∧
    fehlendeAngabenNach52 .nurDritte .bisherigerGesellschafter false true false = [] ∧
    fehlendeAngabenNach52 .jedeErklaerung .bisherigerGesellschafter false false false = [.betragDerStammeinlage] ∧
    fehlendeAngabenNach52 .jedeErklaerung .anderePerson true false false = [] ∧
    angabenVollstaendig52 .bisherigerGesellschafter false false false = .offen ∧
    angabenVollstaendig52 .anderePerson false false false = .nein ∧
    angabenVollstaendig52 .anderePerson true true true = .ja ∧
    angabenVollstaendig52 .anderePerson true true false = .nein ∧
    angabenVollstaendig52 .bisherigerGesellschafter true false false = .ja := by decide

/-! ## Sätze zu § 52 Abs 6 -/

/-- **§ 52 Abs 6 mit § 6:** Stammkapital 10 000 Euro, Erhöhung um 5 000 Euro: zwei neue Stammeinlagen zu je 2 500 Euro mangelfrei; eine neue zu 69,99 Euro ist ein Mangel; übernimmt ein bisheriger Gesellschafter zwei neue Stammeinlagen, hängt es an der Lesart zu § 6 Abs 3 (`offen`); passt das erhöhte Stammkapital nicht zur Erhöhung: `none`. -/
theorem kapital52_beispiele :
    kapitalMangelfrei52 1000000 500000 ⟨.euro, 1500000, [[1000000], [250000], [250000]]⟩ = some .ja ∧
    maengelNach52 .ohneAbs3 1000000 6999 ⟨.euro, 1006999, [[1000000], [6999]]⟩ = some [.stammeinlageUnterMindestbetrag] ∧
    kapitalMangelfrei52 1000000 500000 ⟨.euro, 1500000, [[1000000], [250000, 250000]]⟩ = some .offen ∧
    maengelNach52 .mitAbs3 1000000 500000 ⟨.euro, 1500000, [[1000000], [250000, 250000]]⟩ = some [.mehrereStammeinlagenBeiErrichtung] ∧
    kapitalMangelfrei52 1000000 500000 ⟨.euro, 1400000, [[1000000], [400000]]⟩ = none ∧
    kapitalMangelfrei52 1000000 0 ⟨.euro, 1000000, [[1000000]]⟩ = none := by decide

/-- **Abweichung von `FlexKapGG.Anteile` (§ 3 FlexKapGG):** Eine neue Stammeinlage von 1 Euro ist bei der GmbH über § 52 Abs 6 und § 6 Abs 1 ein Mangel; bei der FlexCo beträgt die Mindeststammeinlage 1 Euro (`FlexKapGG.Anteile.mindestStammeinlageFlex`). Die Mindeststammeinlage nach § 6 ist die von `GmbHG.Gruendung`. -/
theorem kapital52_abweichung_flex :
    maengelNach52 .ohneAbs3 1000000 100 ⟨.euro, 1000100, [[1000000], [100]]⟩ = some [.stammeinlageUnterMindestbetrag] ∧
    FlexKapGG.Anteile.mindestStammeinlageFlex = 100 ∧
    Gesellschaftsvertrag4.mindestStammeinlage6 = Gruendung.mindestStammeinlage := by decide

/-- **§ 52 Abs 6 mit § 6a, beide Lesarten:** Bisher 10 000 Euro bar, neu 6 000 Euro Sacheinlage und 4 000 Euro bar: bezogen auf die Erhöhung fehlt die Hälfte, auf das erhöhte Stammkapital nicht (`offen`); neu 5 000 und 5 000: beide erfüllt; nur Sacheinlage ohne bisherige Bareinlage: beide `ausgeschlossen`. -/
theorem baranteil52_lesarten :
    barAnteilNach52 .erhoehungsbetrag .nein .nein 1000000 0 400000 0 600000 = .ausgeschlossen ∧
    barAnteilNach52 .erhoehtesStammkapital .nein .nein 1000000 0 400000 0 600000 = .nichtGeregelt ∧
    barAnteil52 .nein .nein 1000000 0 400000 0 600000 = .offen ∧
    barAnteil52 .nein .nein 1000000 0 500000 0 500000 = .nichtGeregelt ∧
    barAnteil52 .nein .nein 0 1000000 0 0 500000 = .ausgeschlossen ∧
    barAnteil52 .nein .ja 1000000 0 400000 0 600000 = .nichtGeregelt := by decide

/-- **§ 52 Abs 6 mit § 6a, Zuordnung der Beträge:** Bisher 3 Euro bar und 1 Euro Sacheinlage genügen; vertauscht verfehlt das erhöhte Stammkapital die Hälfte, nur diese Lesart (`offen`); neu 3 Euro bar und 1 Euro als Unternehmen angerechnet genügen, vertauscht in beiden Lesarten nicht; liegen die Voraussetzungen des § 6a Abs 2 vor, bleibt das angerechnete Unternehmen außer Betracht (1 Euro bar, 3 Euro angerechnet genügen), eine Sacheinlage nicht; bisherige und neue Sacheinlagen zählen zusammen (10 000 Euro bar, 5 000 und 6 000 Euro Sacheinlage: zu wenig bar). -/
theorem baranteil52_grenze :
    barAnteil52 .nein .nein 300 100 0 0 0 = .nichtGeregelt ∧
    barAnteil52 .nein .nein 100 300 0 0 0 = .offen ∧
    barAnteil52 .nein .nein 0 0 300 100 0 = .nichtGeregelt ∧
    barAnteil52 .nein .nein 0 0 100 300 0 = .ausgeschlossen ∧
    barAnteil52 .ja .nein 0 0 100 300 0 = .nichtGeregelt ∧
    barAnteil52 .ja .nein 0 0 100 0 300 = .ausgeschlossen ∧
    barAnteil52 .ja .nein 0 0 0 300 100 = .ausgeschlossen ∧
    barAnteilNach52 .erhoehungsbetrag .ja .nein 0 0 100 300 0 = .nichtGeregelt ∧
    barAnteilNach52 .erhoehtesStammkapital .nein .nein 300 100 0 0 0 = .nichtGeregelt ∧
    barAnteil52 .nein .nein 1000000 500000 0 0 600000 = .ausgeschlossen := by decide

/-- **§ 52 Abs 6 mit § 10 Abs 1, beide Lesarten:** Eine neue Bareinlage von 4 000 Euro, ganz eingezahlt: Satz 1 erfüllt, insgesamt 5 000 Euro nicht (`offen`); ein Viertel von 40 000 Euro (10 000 Euro) eingezahlt: beide erfüllt; ein Cent weniger: keine. -/
theorem einzahlung52_lesarten :
    einzahlungGenuegt52 false [⟨400000, 0, 400000, false⟩] = .offen ∧
    einzahlungGenuegt52 false [⟨4000000, 0, 1000000, false⟩] = .ja ∧
    einzahlungGenuegt52 false [⟨4000000, 0, 999999, false⟩] = .nein ∧
    einzahlungNach52 .ohneSatz2 false [⟨400000, 0, 400000, false⟩] = true ∧
    einzahlungNach52 .mitSatz2 false [⟨400000, 0, 400000, false⟩] = false := by decide

/-- **Abgleich mit `Anmeldung9` (für alle Einlagen; ausgewiesen):** Nach `Lesart10_52.mitSatz2` rechnet § 52 Abs 6 genau wie § 10 Abs 1 bei der Gründung. -/
theorem einzahlung52_wie_10 (n : Bool) (es : List Anmeldung9.Einlage10) :
    einzahlungNach52 .mitSatz2 n es = Anmeldung9.einzahlungGenuegt10 n es := rfl

/-- **Verjährung (§ 52 Abs 6 mit § 10 Abs 5 und § 10a Abs 2):** Eintragung der Erhöhung am 8. 12. 2026: Klage am 9. 12. 2031 noch rechtzeitig (8. 12. ist Feiertag), am 10. 12. 2031 nicht; Klage am Tag der Eintragung `ja`, davor unmöglich. -/
theorem verjaehrung52_beispiele :
    klageRechtzeitig52 kalender2026 .haftungDerGeschaeftsfuehrer ⟨2026, 12, 8⟩ ⟨2026, 12, 8⟩ = some .ja ∧
    klageRechtzeitig52 kalender2026 .haftungDerGeschaeftsfuehrer ⟨2026, 12, 8⟩ ⟨2026, 12, 7⟩ = none ∧
    klageRechtzeitig52 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .differenzhaftung ⟨2026, 12, 8⟩ ⟨2031, 12, 9⟩ = some .ja ∧
    klageRechtzeitig52 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .differenzhaftung ⟨2026, 12, 8⟩ ⟨2031, 12, 10⟩ = some .nein ∧
    klageRechtzeitig52 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .haftungDerGeschaeftsfuehrer ⟨2026, 12, 8⟩ ⟨2031, 12, 10⟩ = some .nein := by
  decide +kernel

/-- **§ 52 Abs 6 mit § 10a Abs 1 und Abweichung von RS0126313 (`Anmeldung9.differenzhaftungAnwendbar10a`):** Bei der Erhöhung mit Sacheinlage zählt sinngemäß der Wert am Tag der Anmeldung der Erhöhung: Stammeinlage 10 000 Euro, Wert 8 000 Euro, Fehlbetrag 2 000 Euro. Bei der nominellen Kapitalerhöhung aus Gesellschaftsmitteln ist die Differenzhaftung nach RS0126313 ausgeschlossen; sie ist keine Erhöhung nach § 52.
    * @key p52/abs6 -/
theorem differenz52_beispiel :
    Anmeldung9.einlageInGeld10a 1000000 (fun _ => some 800000) ⟨2026, 12, 1⟩ = some 200000 ∧
    Anmeldung9.differenzhaftungAnwendbar10a .nominelleKapitalerhoehung = .ausgeschlossen := by decide

/-- **§ 52 Abs 6 zweiter Halbsatz, Grenze:** Versammlung am Freitag, 18. 12. 2026; Ankündigung spätestens am Dienstag, 15. 12.: am 15. 12. ‚nicht geregelt‘ (mit Festsetzung), am 16. 12. `ausgeschlossen`; sind alle anwesend, `offen`; ohne Ankündigung `ausgeschlossen`; nicht ausdrücklich `ausgeschlossen`; fehlt die Festsetzung nach § 6 Abs 4, `ausgeschlossen`; ohne Sacheinlagen ‚nicht geregelt‘; Ankündigung erst am Tag der Versammlung `ausgeschlossen`, nach der Versammlung unmöglich. -/
theorem sacheinlage52_grenze :
    sacheinlagebeschluss52 kalender2026 true .ja (some ⟨2026, 12, 15⟩) ⟨2026, 12, 18⟩ false .nichtGeregelt = some .nichtGeregelt ∧
    sacheinlagebeschluss52 kalender2026 true .ja (some ⟨2026, 12, 16⟩) ⟨2026, 12, 18⟩ false .nichtGeregelt = some .ausgeschlossen ∧
    sacheinlagebeschluss52 kalender2026 true .ja (some ⟨2026, 12, 16⟩) ⟨2026, 12, 18⟩ true .nichtGeregelt = some .offen ∧
    sacheinlagebeschluss52 kalender2026 true .ja none ⟨2026, 12, 18⟩ false .nichtGeregelt = some .ausgeschlossen ∧
    sacheinlagebeschluss52 kalender2026 true .ja none ⟨2026, 12, 18⟩ true .nichtGeregelt = some .offen ∧
    sacheinlagebeschluss52 kalender2026 true .nein (some ⟨2026, 12, 1⟩) ⟨2026, 12, 18⟩ false .nichtGeregelt = some .ausgeschlossen ∧
    sacheinlagebeschluss52 kalender2026 true .offen (some ⟨2026, 12, 1⟩) ⟨2026, 12, 18⟩ false .nichtGeregelt = some .offen ∧
    sacheinlagebeschluss52 kalender2026 true .ja (some ⟨2026, 12, 1⟩) ⟨2026, 12, 18⟩ false
      (Gesellschaftsvertrag4.festsetzung6 true false true false true false .ja) = some .ausgeschlossen ∧
    sacheinlagebeschluss52 kalender2026 true .ja (some ⟨2026, 12, 1⟩) ⟨2026, 12, 18⟩ false
      (Gesellschaftsvertrag4.festsetzung6 true false true true true false .ja) = some .nichtGeregelt ∧
    sacheinlagebeschluss52 kalender2026 false .nein none ⟨2026, 12, 18⟩ false .nichtGeregelt = some .nichtGeregelt ∧
    sacheinlagebeschluss52 kalender2026 true .ja (some ⟨2026, 12, 18⟩) ⟨2026, 12, 18⟩ false .nichtGeregelt = some .ausgeschlossen ∧
    sacheinlagebeschluss52 kalender2026 true .ja (some ⟨2026, 12, 19⟩) ⟨2026, 12, 18⟩ false .nichtGeregelt = none := by decide

/-- **Ankündigung über einen Feiertag (§ 38 Abs 4 rückwärts):** Versammlung am Freitag, 11. 12. 2026: der dritte Tag davor ist der 8. 12. (Feiertag); ob eine Rückwärtsfrist auf den Werktag davor rückt, lässt `Generalversammlung34.spaetesteAnkuendigung38` offen. Ankündigung am 7. 12. genügt, am 8. 12. `offen`, am 9. 12. `ausgeschlossen`. -/
theorem sacheinlage52_feiertag :
    sacheinlagebeschluss52 kalender2026 true .ja (some ⟨2026, 12, 7⟩) ⟨2026, 12, 11⟩ false .nichtGeregelt = some .nichtGeregelt ∧
    sacheinlagebeschluss52 kalender2026 true .ja (some ⟨2026, 12, 8⟩) ⟨2026, 12, 11⟩ false .nichtGeregelt = some .offen ∧
    sacheinlagebeschluss52 kalender2026 true .ja (some ⟨2026, 12, 9⟩) ⟨2026, 12, 11⟩ false .nichtGeregelt = some .ausgeschlossen := by
  decide

/-! ## Sätze zu § 53 -/

/-- **Grenze (§ 53 Abs 1):** Erhöhung um 20 000 Euro: übernommen 19 999,99 Euro ‚nicht geregelt‘; 20 000 Euro mit Einzahlung eines Viertels (5 000 Euro) `besteht`, ein Cent weniger ‚nicht geregelt‘; mehr übernommen als erhöht unmöglich; Einzahlung, die nur nach einer Lesart zu § 10 Abs 1 Satz 2 genügt: `offen`; mit Sacheinlage nur, wenn sie sofort voll bewirkt ist; Bareinlage von 4 000 Euro voll eingezahlt: genügt, wenn die Bareinlagen nach § 6a Abs 2 bis 4 niedriger sein dürfen (`besteht`), sonst nur nach einer Lesart (`offen`). -/
theorem anmeldung53_grenze :
    anmeldepflicht53 false 2000000 [⟨1999999, 0, 1999999, false⟩] = some .nichtGeregelt ∧
    anmeldepflicht53 false 2000000 [⟨2000000, 0, 500000, false⟩] = some .besteht ∧
    anmeldepflicht53 false 2000000 [⟨2000000, 0, 499999, false⟩] = some .nichtGeregelt ∧
    anmeldepflicht53 false 2000000 [⟨2000001, 0, 2000001, false⟩] = none ∧
    anmeldepflicht53 false 0 [] = none ∧
    anmeldepflicht53 false 1000000 [⟨1000000, 0, 250000, false⟩] = some .offen ∧
    anmeldepflicht53 false 2500000 [⟨2000000, 500000, 500000, true⟩] = some .besteht ∧
    anmeldepflicht53 false 2500000 [⟨2000000, 500000, 500000, false⟩] = some .nichtGeregelt ∧
    anmeldepflicht53 true 400000 [⟨400000, 0, 400000, false⟩] = some .besteht ∧
    anmeldepflicht53 false 400000 [⟨400000, 0, 400000, false⟩] = some .offen := by decide

/-- § 53 Abs 1 mit § 51 Abs 1 Satz 1 (`Vertragsaenderung49.anmeldung51`): Die Anmeldung der Erhöhung zeichnen sämtliche Geschäftsführer; zwei von drei nach RS0108944 `ausgeschlossen`. -/
theorem anmeldung53_mit_51 :
    anmeldepflicht53 false 2000000 [⟨2000000, 0, 500000, false⟩] = some .besteht ∧
    Vertragsaenderung49.anmeldung51 .rechtsprechung 3 2 = some .ausgeschlossen ∧
    Vertragsaenderung49.anmeldung51 .rechtsprechung 3 3 = some .nichtGeregelt := by decide

/-- § 53 Abs 2 und § 10 Abs 3: Ausfertigung oder beglaubigte Abschrift genügen, eine Kopie nicht, keine Erklärung ist ein Mangel; Mängel nach § 10 Abs 3 kommen dazu. -/
theorem maengel53_beispiele :
    maengelAnmeldung53 Anmeldung9.musterUnterlagen10 [.notarielleAusfertigung, .beglaubigteAbschrift] = [] ∧
    maengelAnmeldung53 Anmeldung9.musterUnterlagen10 [.notarielleAusfertigung, .andere] = [.uebernahmserklaerungNichtInForm] ∧
    maengelAnmeldung53 Anmeldung9.musterUnterlagen10 [] = [.keineUebernahmserklaerung] ∧
    maengelAnmeldung53 { Anmeldung9.musterUnterlagen10 with bestaetigung := .andere } [.beglaubigteAbschrift] =
      [.nach10 .bestaetigungDerEinzahlung] := by decide

/-- RS0103887 und RS0060501: Anfechtung der Übernahmserklärung ab dem Tag der Eintragung ausgeschlossen (am Vortag nicht); Klage des Masseverwalters vor Aufhebung des Konkurses ausgeschlossen. -/
theorem eintragung53_beispiele :
    anfechtungUebernahme53 (some ⟨2026, 12, 9⟩) ⟨2026, 12, 9⟩ = .ausgeschlossen ∧
    anfechtungUebernahme53 (some ⟨2026, 12, 9⟩) ⟨2026, 12, 8⟩ = .nichtGeregelt ∧
    anfechtungUebernahme53 none ⟨2026, 12, 8⟩ = .nichtGeregelt ∧
    klageDesMasseverwalters53 false = .ausgeschlossen ∧ klageDesMasseverwalters53 true = .nichtGeregelt := by decide

/-- § 49 Abs 2 für die Erhöhung (`Vertragsaenderung49.wirkung49`): Die Erhöhung wirkt nicht vor ihrer Eintragung; ab diesem Tag sind Anfechtung der Übernahme ausgeschlossen (RS0103887) und Wirkung gegenüber jedermann gegeben (RS0103891), für alle Tage. -/
theorem eintragung52_zusammen (b : Bool) (e t : Datum) (h : e.toTag ≤ t.toTag) :
    Vertragsaenderung49.wirkung49 .formelleAenderung b (some e) t = .nichtGeregelt ∧
    anfechtungUebernahme53 (some e) t = .ausgeschlossen ∧ wirkungGegenueberJedermann52 (some e) t = .besteht := by
  have h' : ¬ t.toTag < e.toTag := by omega
  simp [Vertragsaenderung49.wirkung49, anfechtungUebernahme53, wirkungGegenueberJedermann52, h, h']

end AustrianLawLean.GmbHG.Kapitalerhoehung52
