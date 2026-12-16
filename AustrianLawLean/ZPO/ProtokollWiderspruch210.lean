import AustrianLawLean.ZPO.Verhandlungsprotokoll207

/-!
# Unrichtigkeiten des Protokolls, Widerspruch, Beweiskraft, Beachtung des Protokollinhalts (§§ 210 bis 213 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 210 (`NOR40243652`), § 211 (`NOR40243653`), § 212 (`NOR40243654`), § 213 (`NOR40243655`).

Das Verhandlungsprotokoll selbst (Pflicht, Inhalt, Protokollierung, Unterschriften) steht in `AustrianLawLean.ZPO.Verhandlungsprotokoll207`.

Zitate:
* **§ 210 ZPO:**
  * § 210 Abs 1 Satz 1: „Die Parteien haben spätestens am Ende der Tagsatzung auf jene Punkte aufmerksam zu machen, in welchen die im Protokoll enthaltene Darlegung des Verhandlungsinhalts dem tatsächlichen Verlauf und Inhalt der Verhandlung nicht entspricht.“
  * § 210 Abs 1 Satz 2: „Das aufgenommene Protokoll ist den Parteien auf ihren Antrag vorzuspielen oder zur Durchsicht vorzulegen oder vorzulesen.“
  * § 210 Abs 1 Satz 3: „Eine dem Gericht notwendig scheinende Richtigstellung des Protokollinhalts hat durch Ausbesserung des Protokolls zu geschehen.“
  * § 210 Abs 1 Satz 4: „Spricht sich eine Partei gegen die Berichtigung aus, so hat das Gericht hierüber einen Beschluss zu fassen.“
  * § 210 Abs 1 Satz 5: „Bleiben die Erklärungen der Parteien unberücksichtigt, so kann gegen die bezüglichen Angaben des Verhandlungsprotokolls Widerspruch eingelegt werden.“
  * § 210 Abs 1 Satz 6: „Die konkreten Einwendungen gegen die Protokollierung sind im Protokoll festzuhalten.“
  * § 210 Abs 1 Satz 7: „Bei Vertretung durch einen Rechtsanwalt kann vom Gericht angeordnet werden, dass der Widerspruch vom Rechtsanwalt schriftlich abgefasst wird; er wird dem Protokoll als Anhang beigefügt.“
  * § 210 Abs 2 Satz 1: „Wird von dem nicht in Vollschrift aufgenommenen Teil des Protokolls eine Übertragung in Vollschrift angefertigt, so kann die Partei gegen Fehler der Übertragung binnen drei Tagen ab Zustellung Widerspruch erheben.“
  * § 210 Abs 2 Satz 2: „Der Widerspruch kann mit Schriftsatz oder, wenn die Partei nicht durch einen Rechtsanwalt vertreten ist, mündlich zu Protokoll erklärt werden.“
  * § 210 Abs 2 Satz 3: „Infolge erhobenen Widerspruchs kann die Übertragung vom Gericht entsprechend geändert werden.“
  * § 210 Abs 3 Satz 1: „Die Aufnahme auf dem Tonträger darf erst gelöscht werden, wenn seit Ablauf der Frist zur Erhebung des Widerspruches (Abs. 2) ein Monat verstrichen ist oder, wenn Widerspruch gegen die Übertragung erhoben wird, erst mit Rechtskraft der Entscheidung über den Widerspruch.“
  * § 210 Abs 3 Satz 2: „Dies gilt sinngemäß für das in Kurzschrift aufgenommene Protokoll.“
  * § 210 Abs 4: „Offenbare Unrichtigkeiten der Aufnahme oder der Übertragung des Protokolls können auch nachträglich jederzeit vom Gericht berichtigt werden.“
  * § 210 Abs 5: „Gegen die die Protokollierung betreffenden Beschlüsse und Verfügungen ist ein abgesondertes Rechtsmittel nicht zulässig.“
* **§ 211 ZPO:**
  * § 211 Abs 1: „Soweit nicht ein ausdrücklicher Widerspruch einer Partei vorliegt, liefert das in Entsprechung der vorstehenden Vorschriften errichtete Protokoll über den Verlauf und Inhalt der Verhandlung vollen Beweis.“
  * § 211 Abs 2: „Die Beobachtung der für die mündliche Verhandlung vorgeschriebenen Förmlichkeiten kann nur durch das Protokoll bewiesen werden.“
  * § 211 Abs 3: „Die Beweiskraft der protokollarischen Beurkundung wird durch einen Wechsel in der Person des Richters nicht berührt.“
* **§ 212 ZPO:**
  * § 212: „Die vorstehenden Bestimmungen dieses Titels gelten auch für Protokolle, die außerhalb einer mündlichen Verhandlung aufgenommen werden.“
* **§ 213 ZPO:**
  * § 213: „Der Inhalt des Verhandlungsprotokolls, des im Laufe eines Rechtsstreites durch einen beauftragten oder ersuchten Richter aufgenommenen Protokolls und des außerhalb einer Verhandlung aufgenommenen Protokolls samt deren jeweiligen Anlagen, die dem erkennenden Gericht vorliegen, sind von Amts wegen zu beachten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 210 (7 Treffer, alle gelesen), § 211 (2), § 212 (27 Treffer, 10 gelesen), § 213 (1). Nicht abgefragt: die übrigen 17 Treffer zu § 212, VwGH und VfGH. Rechtssätze im Wortlaut:
* § 210, OGH **RS0037287** (`ECLI:AT:OGH0002:1986:RS0037287`, 7Ob509/86; 8Ob1566/95; 2Ob25/04x (2Ob26/04v); 5Ob187/07x (5Ob188/07v); 2026-05-19): »Der von einer Partei binnen drei Tagen nach Zustellung der Protokollsabschrift eingebrachte Antrag auf Protokollsberichtigung ist als gegen das Protokoll gerichteter Widerspruch anzusehen. Über einen Widerspruch hat das Gericht in der Regel keine Entscheidung zu treffen. Das Gericht kann aber auch infolge eines erhobenen Widerspruches die Übertragung entsprechend ändern.« Einordnung: Ein binnen drei Tagen nach Zustellung der Protokollsabschrift gestellter Antrag auf Protokollsberichtigung gilt als Widerspruch; das Gericht hat in der Regel nicht zu entscheiden, kann aber die Übertragung ändern; modelliert in `berichtigungsantragAlsWiderspruch`.
* § 212, OGH **RS0120115** (`ECLI:AT:OGH0002:2005:RS0120115`, 10Ob17/04d; 5Ob187/07x (5Ob188/07v); 1Ob128/17f; 10ObS103/22b; 2022-09-13): »§ 292 Abs 2 ZPO kann infolge der abschließenden Regelung der Protokollberichtigung in §§ 212, 498 Abs 2 ZPO auf Verhandlungsprotokolle nicht angewendet werden. Die sinngemäße Anwendung des § 212 ZPO, die § 212a Abs 2 Satz 1 ZPO für das Tonbandprotokoll vorsieht, bedeutet, dass den Parteien das Recht zusteht, auf eine ihrer Meinung nach unrichtige Protokollierung durch das Diktat des Verhandlungsleiters aufmerksam zu machen und - wenn die Anregung unberücksichtigt bleibt - ebenso Widerspruch zu erheben wie später gegen Fehler der Übertragung des Protokolls in Vollschrift. Ein Verlangen nach einer Berichtigung des Protokolls wegen eines Protokollierungsfehlers ist sofort zu stellen; kommt ihm das Gericht nicht nach, kann - wiederum im Verhandlungstermin - Widerspruch zu Protokoll erhoben werden.« Einordnung: Ein Verlangen nach Berichtigung wegen eines Protokollierungsfehlers ist sofort zu stellen, der Widerspruch im Verhandlungstermin zu Protokoll zu erheben; stützt `hinweisRechtzeitig`.
* § 210, OGH **RS0037267** (`ECLI:AT:OGH0002:1976:RS0037267`, 2Ob547/76; 5Ob685/77; 4Ob69/82; 3Ob125/85; 2024-04-25): »Zwar können im Sinne der Bestimmungen über die Protokollierung, insbesondere des § 212 ZPO, in Vollschrift aufgenommene Protokolle an sich nur sofort berichtigt werden (EvBl 1956/10 = JBl 1956,53; Fasching II 999), doch muß dem Gericht die Möglichkeit offenstehen, offenbare Unrichtigkeiten - so Auslassungen - der Protokollsaufnahme auch vom Amtswegen zu berichtigen (vgl Fasching II 1004). Die nicht mehr anfechtbare Berichtigung des Protokolls wirkt aber auf den Zeitpunkt der protokollierten Prozeßhandlung zurück.« Einordnung: Das Gericht kann offenbare Unrichtigkeiten auch von Amts wegen berichtigen; die nicht mehr anfechtbare Berichtigung wirkt auf den Zeitpunkt der protokollierten Prozesshandlung zurück; Abs 4 ist modelliert in `offenbareUnrichtigkeitBerichtigen`, die Rückwirkung nicht.
* § 212, OGH **RS0037302** (`ECLI:AT:OGH0002:1954:RS0037302`, 2Ob125/54; 2Ob507/59; 7Ob509/86; 14Ob77/86 (14Ob78/86); 2016-11-29): »Gegen die vom Erstgericht verfügte Berichtigung eines Protokolles ist kein abgesonderter Rekurs zulässig.« Einordnung: Gegen die vom Erstgericht verfügte Berichtigung eines Protokolls ist kein abgesonderter Rekurs zulässig; modelliert in `abgesondertesRechtsmittel`.
* § 212, OGH **RS0037315** (`ECLI:AT:OGH0002:1979:RS0037315`, 6Ob610/79; 3Ob104/79 (3Ob105/79; 3Ob106/79); 3Ob71/83; 2024-04-17): »Trotz Unterlassung des Widerspruches ist der Gegenbeweis gegen die Richtigkeit des Protokolles möglich.« Einordnung: Trotz Unterlassung des Widerspruches ist der Gegenbeweis gegen die Richtigkeit des Protokolls möglich; modelliert in `gegenbeweisZulaessig`.
* § 213, OGH **RS0037390** (`ECLI:AT:OGH0002:1986:RS0037390`, 3Ob600/86; 3Ob116/86; 4Ob243/01s; 5Ob24/09d; 2009-02-11): »Die Unterschrift der Parteien auf dem Verhandlungsprotokoll ist zwar erwünscht, aber - anders als wenigstens die Unterschrift des Vorsitzenden oder Einzelrichters - kein Gültigkeitserfordernis.« Einordnung: Die Unterschrift der Parteien ist kein Gültigkeitserfordernis, wohl aber die des Vorsitzenden oder Einzelrichters; modelliert in `unterschriftGueltigkeitserfordernis`.
* § 207, OGH **RS0037259** (`ECLI:AT:OGH0002:1955:RS0037259`, 2Ob612/55; 3Ob39/57; 7Ob114/57; 1957-03-13): »Die Möglichkeit und Zulässigkeit einer Protokollsberichtigung kann nicht nach den gesetzlichen Bestimmungen über die Berichtigung von Entscheidungen beurteilt werden. Eine nach Urteilsfällung verfügte Protokollberichtigung ist abgesondert bekämpfbar.« Einordnung: Eine nach Urteilsfällung verfügte Protokollberichtigung ist abgesondert bekämpfbar (Entscheidung von 1957); siehe Spannungen.
* § 210, § 211, § 212, gelesen, nicht verwertet: RS0037415, RS0037409, RS0037400 und RS0037396 (Nichtigkeit bei Verstößen gegen die Protokollierung, Mündlichkeit und Unmittelbarkeit; die Rechtsfolge hängt von Umständen ab, die nicht modelliert sind), RS0037253 (Protokollierungserleichterung „wie in erster Instanz“), RS0037115 und RS0037152 (zu § 212a ZPO, in der geltenden Fassung nicht mehr vorhanden), RS0112463 (Beitritt eines Dritten zum Vergleich, § 212a), RS0119131 (Widerspruch als Rechtsmittel im Sinn des § 2 Abs 2 AHG), RS0117079 (Berichtigung im Konkursverfahren nach § 212 Abs 5 in älterer Fassung).

## Spannungen

### Protokollberichtigung nach Urteilsfällung: abgesondert anfechtbar oder nicht
**Art:** Höchstgericht

**Wortlaut:** § 210 Abs 5 ZPO „Gegen die die Protokollierung betreffenden Beschlüsse und Verfügungen ist ein abgesondertes Rechtsmittel nicht zulässig.“ (`NOR40243652`).

**Rechtsprechung:** OGH RS0037259 (Entscheidung vom 13. 3. 1957): „Eine nach Urteilsfällung verfügte Protokollberichtigung ist abgesondert bekämpfbar.“ Dagegen OGH RS0037302 (Entscheidung vom 29. 11. 2016): „Gegen die vom Erstgericht verfügte Berichtigung eines Protokolles ist kein abgesonderter Rekurs zulässig.“

**Modell:** Das Modell folgt dem Wortlaut und der jüngeren Entscheidung: Kein abgesondertes Rechtsmittel (`abgesondertesRechtsmittel`). Der ältere Rechtssatz steht dazu im Widerspruch und ist nicht modelliert; ob er für Fälle nach Urteilsfällung weiter gilt, hat die Rechtsprechung in den gelesenen Rechtssätzen nicht entschieden.

**Wortlautfragen:**

* **„Ein Monat“ in Abs 3 (Löschung des Tonträgers):** Der Wortlaut berechnet den Monat „seit Ablauf der Frist“; wie der Monat gerechnet wird (Beginn am Tag nach dem Fristende, Ende am entsprechenden Tag), sagt § 210 nicht. Das Modell führt die Eingabe „ein Monat verstrichen“ und rechnet den Monat nicht.
* **„Ab Zustellung“ (Abs 2 Satz 1):** Der Tag der Zustellung zählt nicht mit; das Fristende folgt der Rechnung für gerichtliche Fristen (`widerspruchFristende`, § 125 und § 126 Abs 2); ob die Frist des Abs 2 eine gesetzliche Frist im Sinn des § 123 ist, nimmt das Modell an.
* **Vollen Beweis und Gegenbeweis (§ 211 Abs 1):** Der Wortlaut sagt „vollen Beweis“, soweit nicht Widerspruch vorliegt; der Rechtssatz RS0037315 lässt auch bei unterlassenem Widerspruch den Gegenbeweis zu. Das Modell hält beides fest (`beweiskraft`, `gegenbeweisZulaessig`), ohne zu behaupten, dass „voller Beweis“ den Gegenbeweis ausschließt.
* **Tonträger und Kurzschrift (Abs 3):** Satz 2 dehnt die Löschungsregel „sinngemäß“ auf das Kurzschriftprotokoll aus; das Modell gibt für beide dieselbe Antwort (`loeschungZulaessig`).

## Befunde

* **Hinweis und Berichtigung (`hinweis_beispiele`, `berichtigung_beispiele`, `vorlegen_beispiele`):** Die Partei hat spätestens am Ende der Tagsatzung auf Unrichtigkeiten hinzuweisen; die Vorlage des Protokolls ist auf Antrag geboten; die Richtigstellung hat zu geschehen, wenn sie dem Gericht notwendig scheint (Wertung); gegen den Willen einer Partei entscheidet das Gericht durch Beschluss.
* **Widerspruch (`frist_beispiele`, `frist_grenze`, `form_beispiele`, `anordnung_beispiele`):** Der Widerspruch gegen die Übertragung ist bis zum Ablauf von drei Tagen ab Zustellung möglich (Grenzfälle: letzter Tag, ein Tag danach, Verschiebung über das Wochenende); mündlich nur, wenn die Partei nicht durch einen Rechtsanwalt vertreten ist; der Anwalt kann zum schriftlichen Widerspruch angehalten werden.
* **Löschung und Berichtigung (`loeschung_beispiele`, `loeschung_nie_waehrend_widerspruch`, `offenbar_beispiele`, `rechtsmittel_beispiele`):** Der Tonträger darf vor Ablauf eines Monats nach der Widerspruchsfrist, bei erhobenem Widerspruch vor der Rechtskraft der Entscheidung nicht gelöscht werden („darf erst gelöscht werden, wenn“: notwendige Bedingung); sind sie erfüllt, regelt Abs 3 die Löschung nicht weiter (`nichtGeregelt`); offenbare Unrichtigkeiten kann das Gericht jederzeit berichtigen; gegen Beschlüsse über die Protokollierung gibt es kein abgesondertes Rechtsmittel.
* **Beweiskraft (`beweiskraft_beispiele`, `foermlichkeiten_beispiele`, `richterwechsel_beispiele`, `gegenbeweis_beispiele`):** Das ordnungsgemäß errichtete Protokoll liefert vollen Beweis, soweit nicht Widerspruch vorliegt; Förmlichkeiten werden nur durch das Protokoll bewiesen; ein Richterwechsel ändert nichts.
* **Außerhalb der Verhandlung, Beachtung (`ausserhalb_beispiele`, `beachtung_beispiele`):** Die Regeln gelten auch für außerhalb einer Verhandlung aufgenommene Protokolle; der Inhalt der Protokolle samt Anlagen ist von Amts wegen zu beachten, wenn sie dem erkennenden Gericht vorliegen.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `VerhandlungsSchluss193`: `Ausgang.nichtGeregelt`.
* Die Frist des Abs 2 Satz 1 ist eine gerichtliche Frist nach Tagen mit Fristende nach § 126 Abs 2 (`Regel.zpo126`).
* Das Zusammentreffen der Rechtssätze zu § 212a (nicht mehr geltend) wird nicht modelliert.

## Mutationstest

`tools/mutiere.py`: 48 Mutanten, 47 gültig, 46 getötet, 1 überlebt, 1 ungültig. Sätze ohne brechenden Mutanten (2 von 18): `richtigstellung_monoton` (allgemeiner Monotoniesatz) und `offenbar_beispiele` (ein Handmutant von `offenbareUnrichtigkeitBerichtigen` bricht ihn). Der Überlebende vertauscht in `widerspruchFristende` die Argumente `zustellung` und `tage` von `gerichtlicheFristEnde`; die Addition ist kommutativ, der Mutant gleichwertig. Definitionen ohne Killer: keine. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (der Wert wird durch `Wertung.offen` ersetzt) und von Sätzen des Moduls gebrochen: `richtigstellung` (`berichtigung_beispiele`), `offenbareUnrichtigkeitBerichtigen` (`offenbar_beispiele`).

**Nachtrag nach dem Review:** `loeschungZulaessig` (jetzt `nichtGeregelt` bei erfüllter Bedingung) neu mutiert: 4 Mutanten, 4 gültig, 4 getötet, 0 überlebt.

## Nicht modelliert

* Keine; alle Stellen des Moduls sind einer Definition zugeordnet. Nicht modelliert sind die Rückwirkung der Berichtigung (RS0037267), die Nichtigkeit bei Verstößen gegen die Protokollierung (siehe die Liste der nicht verwerteten Rechtssätze) und die Rechnung des Monats in Abs 3.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 210, 211, 212, 213 ZPO, OGH RS0037287, RS0037315, RS0037302 | `frist_grenze`, `loeschung_nie_waehrend_widerspruch`, `beweiskraft_beispiele`

namespace AustrianLawLean.ZPO.ProtokollWiderspruch210

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Prozessfaehigkeitsmangel (gerichtlicheFristEnde)

/-! ## Hinweis, Berichtigung, Widerspruch (§ 210 Abs 1) -/

/-- Ist der Hinweis auf die Unrichtigkeit des Protokolls rechtzeitig? Ja (`besteht`) spätestens am Ende der Tagsatzung (auch ein Verlangen nach Berichtigung ist sofort zu stellen, OGH RS0120115); danach nein (`ausgeschlossen`).
    * @key p210/abs1/satz1 -/
def hinweisRechtzeitig (amEndeDerTagsatzungOderFrueher : Bool) : Ausgang :=
  if amEndeDerTagsatzungOderFrueher then .besteht else .ausgeschlossen

/-- Ist den Parteien das aufgenommene Protokoll vorzuspielen, zur Durchsicht vorzulegen oder vorzulesen? Ja (`besteht`) auf ihren Antrag; ohne Antrag regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p210/abs1/satz2 -/
def protokollVorlegen (antragGestellt : Bool) : Ausgang :=
  if antragGestellt then .besteht else .nichtGeregelt

/-- Ist das Protokoll auszubessern? Ja (`besteht`), wenn dem Gericht eine Richtigstellung des Protokollinhalts notwendig scheint (Wertung); sonst regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p210/abs1/satz3 -/
def richtigstellung (gerichtHaeltNotwendig : Wertung) : Ausgang := Ausgang.ausWertung gerichtHaeltNotwendig

/-- Hat das Gericht über die Berichtigung einen Beschluss zu fassen? Ja (`besteht`), wenn sich eine Partei gegen die Berichtigung ausspricht; sonst regelt Satz 4 nichts (`nichtGeregelt`).
    * @key p210/abs1/satz4 -/
def beschlussUeberBerichtigung (parteiSprichtSichGegenBerichtigungAus : Bool) : Ausgang :=
  if parteiSprichtSichGegenBerichtigungAus then .besteht else .nichtGeregelt

/-- Kann gegen die Angaben des Verhandlungsprotokolls Widerspruch eingelegt werden? Ja (`besteht`), wenn die Erklärungen der Parteien unberücksichtigt bleiben; sonst regelt Satz 5 nichts (`nichtGeregelt`).
    * @key p210/abs1/satz5 -/
def widerspruchMoeglich (erklaerungenUnberuecksichtigt : Bool) : Ausgang :=
  if erklaerungenUnberuecksichtigt then .besteht else .nichtGeregelt

/-- Sind die konkreten Einwendungen im Protokoll festzuhalten? Ja (`besteht`), wenn Widerspruch eingelegt wird; sonst regelt Satz 6 nichts (`nichtGeregelt`).
    * @key p210/abs1/satz6 -/
def einwendungenFestzuhalten (widerspruchEingelegt : Bool) : Ausgang :=
  if widerspruchEingelegt then .besteht else .nichtGeregelt

/-- Kann das Gericht anordnen, dass der Widerspruch schriftlich vom Rechtsanwalt abgefasst wird? Ja (`besteht`), bei Vertretung durch einen Rechtsanwalt; sonst regelt Satz 7 nichts (`nichtGeregelt`).
    * @key p210/abs1/satz7 -/
def schriftlicherWiderspruchAnordnen (durchRechtsanwaltVertreten : Bool) : Ausgang :=
  if durchRechtsanwaltVertreten then .besteht else .nichtGeregelt

/-- Gilt der Antrag auf Protokollberichtigung als Widerspruch? Ja (`besteht`), wenn die Partei ihn binnen drei Tagen nach Zustellung der Protokollsabschrift einbringt (OGH RS0037287); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p210/abs2/satz1 -/
def berichtigungsantragAlsWiderspruch (binnenDreiTagenNachZustellung : Bool) : Ausgang :=
  if binnenDreiTagenNachZustellung then .besteht else .nichtGeregelt

/-! ## Widerspruch gegen die Übertragung (§ 210 Abs 2) -/

/-- Das Ende der Frist für den Widerspruch gegen Fehler der Übertragung: drei Tage ab Zustellung (der Tag der Zustellung zählt nicht mit; fällt das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, endet sie am nächsten Tag; `gerichtlicheFristEnde`).
    * @key p210/abs2/satz1 -/
def widerspruchFristende (k : Fristkalender) (zustellung : Tag) : Tag := gerichtlicheFristEnde k zustellung 3

/-- Ist der Widerspruch gegen Fehler der Übertragung rechtzeitig? Eingang bis einschließlich zum Fristende ja (`besteht`), danach nein (`ausgeschlossen`); vor der Zustellung regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p210/abs2/satz1 -/
def widerspruchRechtzeitig (k : Fristkalender) (zustellung eingang : Tag) : Ausgang :=
  if eingang < zustellung then .nichtGeregelt
  else if eingang ≤ widerspruchFristende k zustellung then .besteht
  else .ausgeschlossen

/-- Wie kann der Widerspruch erklärt werden? Mit Schriftsatz immer (`besteht`); mündlich zu Protokoll nur, wenn die Partei nicht durch einen Rechtsanwalt vertreten ist (`ausgeschlossen` sonst).
    * @key p210/abs2/satz2 -/
def widerspruchsform (muendlichZuProtokoll durchRechtsanwaltVertreten : Bool) : Ausgang :=
  if muendlichZuProtokoll && durchRechtsanwaltVertreten then .ausgeschlossen else .besteht

/-- Kann die Übertragung infolge erhobenen Widerspruchs geändert werden? Ja (`besteht`) bei erhobenem Widerspruch; sonst regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p210/abs2/satz3 -/
def uebertragungAendern (widerspruchErhoben : Bool) : Ausgang :=
  if widerspruchErhoben then .besteht else .nichtGeregelt

/-! ## Löschung, Berichtigung, Rechtsmittel (§ 210 Abs 3 bis 5) -/

/-- Darf die Aufnahme auf dem Tonträger (oder das Kurzschriftprotokoll) gelöscht werden? Der Text sagt „darf erst gelöscht werden, wenn“, nennt also nur eine notwendige Bedingung: Ohne Widerspruch erst, wenn seit Ablauf der Widerspruchsfrist ein Monat verstrichen ist; bei erhobenem Widerspruch erst mit Rechtskraft der Entscheidung darüber.
    Fehlt die Bedingung, ist die Löschung nicht zulässig (`ausgeschlossen`); ist sie erfüllt, sagt Abs 3 nicht, dass die Löschung zulässig ist oder zu geschehen hat (`nichtGeregelt`, nicht `besteht`).
    * @key p210/abs3/satz1
    * @key p210/abs3/satz2 -/
def loeschungZulaessig (einMonatVerstrichen widerspruchErhoben entscheidungRechtskraeftig : Bool) : Ausgang :=
  if widerspruchErhoben then (if entscheidungRechtskraeftig then .nichtGeregelt else .ausgeschlossen)
  else if einMonatVerstrichen then .nichtGeregelt else .ausgeschlossen

/-- Kann das Gericht offenbare Unrichtigkeiten der Aufnahme oder der Übertragung berichtigen? Ja (`besteht`) jederzeit, auch nachträglich, wenn sie offenbar sind (Wertung); bei offener Wertung offen; ist die Unrichtigkeit feststehend nicht offenbar, regelt Abs 4 nichts (`nichtGeregelt`).
    * @key p210/abs4 -/
def offenbareUnrichtigkeitBerichtigen (offenbar : Wertung) : Ausgang := Ausgang.ausWertung offenbar

/-- Ist gegen die die Protokollierung betreffenden Beschlüsse und Verfügungen ein abgesondertes Rechtsmittel zulässig? Nein (`ausgeschlossen`); für andere Beschlüsse regelt Abs 5 nichts (`nichtGeregelt`; OGH RS0037302 für die Berichtigung).
    * @key p210/abs5 -/
def abgesondertesRechtsmittel (betrifftProtokollierung : Bool) : Ausgang :=
  if betrifftProtokollierung then .ausgeschlossen else .nichtGeregelt

/-! ## Beweiskraft (§ 211) -/

/-- Liefert das Protokoll vollen Beweis über den Verlauf und Inhalt der Verhandlung? Ja (`besteht`), wenn es in Entsprechung der Vorschriften errichtet ist und kein ausdrücklicher Widerspruch einer Partei vorliegt; sonst regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p211/abs1 -/
def beweiskraft (ordnungsgemaessErrichtet ausdruecklicherWiderspruch : Bool) : Ausgang :=
  if ordnungsgemaessErrichtet && !ausdruecklicherWiderspruch then .besteht else .nichtGeregelt

/-- Ist der Gegenbeweis trotz unterlassenen Widerspruchs möglich? Ja (`besteht`; OGH RS0037315); bei erhobenem Widerspruch regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p211/abs1 -/
def gegenbeweisZulaessig (widerspruchUnterlassen : Bool) : Ausgang :=
  if widerspruchUnterlassen then .besteht else .nichtGeregelt

/-- Kann die Beobachtung der vorgeschriebenen Förmlichkeiten mit einem anderen Beweismittel als dem Protokoll bewiesen werden? Nein (`ausgeschlossen`), nur durch das Protokoll; für das Protokoll selbst regelt Abs 2 nichts weiter (`nichtGeregelt`).
    * @key p211/abs2 -/
def foermlichkeitenBeweis (beweismittelIstProtokoll : Bool) : Ausgang :=
  if beweismittelIstProtokoll then .nichtGeregelt else .ausgeschlossen

/-- Bleibt die Beweiskraft der protokollarischen Beurkundung bei einem Wechsel in der Person des Richters unberührt? Ja (`besteht`) bei Wechsel; ohne Wechsel regelt Abs 3 nichts (`nichtGeregelt`).
    * @key p211/abs3 -/
def beweiskraftBeiRichterwechsel (richterwechsel : Bool) : Ausgang :=
  if richterwechsel then .besteht else .nichtGeregelt

/-! ## Protokolle außerhalb der Verhandlung, Beachtung (§§ 212, 213) -/

/-- Gelten die Bestimmungen dieses Titels für das Protokoll? Auch für außerhalb einer mündlichen Verhandlung aufgenommene Protokolle ja (`besteht`); für andere regelt § 212 nichts (`nichtGeregelt`).
    * @key p212/t1 -/
def titelGilt (ausserhalbEinerMuendlichenVerhandlung : Bool) : Ausgang :=
  if ausserhalbEinerMuendlichenVerhandlung then .besteht else .nichtGeregelt

/-- Die Protokolle, deren Inhalt § 213 nennt. -/
inductive Protokollart where
  | verhandlungsprotokoll
  | beauftragterOderErsuchterRichter
  | ausserhalbEinerVerhandlung
  | andere
  deriving DecidableEq, Repr

/-- Ist der Inhalt des Protokolls samt Anlagen von Amts wegen zu beachten? Ja (`besteht`) für Verhandlungsprotokoll, Protokoll des beauftragten oder ersuchten Richters und Protokoll außerhalb einer Verhandlung, soweit sie dem erkennenden Gericht vorliegen; sonst regelt § 213 nichts (`nichtGeregelt`).
    * @key p213/t1 -/
def vonAmtswegenZuBeachten (a : Protokollart) (liegtErkennendemGerichtVor : Bool) : Ausgang :=
  match a with
  | .andere => .nichtGeregelt
  | _ => if liegtErkennendemGerichtVor then .besteht else .nichtGeregelt

/-- Wer muss das Verhandlungsprotokoll unterschreiben, damit es gültig ist? Der Vorsitzende oder Einzelrichter ja (`besteht`); die Parteien nicht (`ausgeschlossen`; OGH RS0037390).
    * @key p213/t1 -/
def unterschriftGueltigkeitserfordernis (istRichter : Bool) : Ausgang :=
  if istRichter then .besteht else .ausgeschlossen

/-! ## Sätze -/

theorem hinweis_beispiele :
    hinweisRechtzeitig true = .besteht ∧ hinweisRechtzeitig false = .ausgeschlossen := by
  decide

theorem vorlegen_beispiele :
    protokollVorlegen true = .besteht ∧ protokollVorlegen false = .nichtGeregelt := by
  decide

theorem berichtigung_beispiele :
    richtigstellung .ja = .besteht ∧ richtigstellung .nein = .nichtGeregelt ∧ richtigstellung .offen = .offen ∧
    beschlussUeberBerichtigung true = .besteht ∧ beschlussUeberBerichtigung false = .nichtGeregelt ∧
    widerspruchMoeglich true = .besteht ∧ widerspruchMoeglich false = .nichtGeregelt ∧
    einwendungenFestzuhalten true = .besteht ∧ einwendungenFestzuhalten false = .nichtGeregelt := by
  decide

theorem richtigstellung_monoton : Monoton richtigstellung := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> (try cases y) <;> simp [richtigstellung, Ausgang.ausWertung]

theorem anordnung_beispiele :
    schriftlicherWiderspruchAnordnen true = .besteht ∧ schriftlicherWiderspruchAnordnen false = .nichtGeregelt ∧
    berichtigungsantragAlsWiderspruch true = .besteht ∧ berichtigungsantragAlsWiderspruch false = .nichtGeregelt := by
  decide

/-- Beispiele zur Frist: Zustellung Montag, 14. 12. 2026: drei Tage enden am Donnerstag, 17. 12. 2026; Zustellung Donnerstag, 17. 12. 2026: Sonntag, 20. 12. 2026, daher Montag, 21. 12. 2026. -/
theorem frist_beispiele :
    widerspruchFristende (argKalender .offen) (tagNr 2026 12 14) = tagNr 2026 12 17 ∧
    widerspruchFristende (argKalender .offen) (tagNr 2026 12 17) = tagNr 2026 12 21 := by
  decide +kernel

/-- Grenzfälle der Widerspruchsfrist: am letzten Tag rechtzeitig, einen Tag später nicht, am Tag der Zustellung selbst noch innerhalb, vor der Zustellung nicht geregelt; bei Verschiebung über das Wochenende bis zum Montag. -/
theorem frist_grenze :
    widerspruchRechtzeitig (argKalender .offen) (tagNr 2026 12 14) (tagNr 2026 12 17) = .besteht ∧
    widerspruchRechtzeitig (argKalender .offen) (tagNr 2026 12 14) (tagNr 2026 12 18) = .ausgeschlossen ∧
    widerspruchRechtzeitig (argKalender .offen) (tagNr 2026 12 14) (tagNr 2026 12 14) = .besteht ∧
    widerspruchRechtzeitig (argKalender .offen) (tagNr 2026 12 14) (tagNr 2026 12 13) = .nichtGeregelt ∧
    widerspruchRechtzeitig (argKalender .offen) (tagNr 2026 12 17) (tagNr 2026 12 21) = .besteht ∧
    widerspruchRechtzeitig (argKalender .offen) (tagNr 2026 12 17) (tagNr 2026 12 22) = .ausgeschlossen := by
  decide +kernel

theorem form_beispiele :
    widerspruchsform false false = .besteht ∧ widerspruchsform false true = .besteht ∧
    widerspruchsform true false = .besteht ∧ widerspruchsform true true = .ausgeschlossen ∧
    uebertragungAendern true = .besteht ∧ uebertragungAendern false = .nichtGeregelt := by
  decide

theorem loeschung_beispiele :
    loeschungZulaessig false false false = .ausgeschlossen ∧ loeschungZulaessig true false false = .nichtGeregelt ∧
    loeschungZulaessig true true false = .ausgeschlossen ∧ loeschungZulaessig false true true = .nichtGeregelt ∧
    loeschungZulaessig true true true = .nichtGeregelt := by
  decide

/-- Bei erhobenem Widerspruch darf nie gelöscht werden, solange die Entscheidung nicht rechtskräftig ist, auch wenn ein Monat verstrichen ist. -/
theorem loeschung_nie_waehrend_widerspruch (m : Bool) : loeschungZulaessig m true false = .ausgeschlossen := by
  cases m <;> rfl

theorem offenbar_beispiele :
    offenbareUnrichtigkeitBerichtigen .ja = .besteht ∧ offenbareUnrichtigkeitBerichtigen .nein = .nichtGeregelt ∧
    offenbareUnrichtigkeitBerichtigen .offen = .offen := by
  decide

theorem rechtsmittel_beispiele :
    abgesondertesRechtsmittel true = .ausgeschlossen ∧ abgesondertesRechtsmittel false = .nichtGeregelt := by
  decide

theorem beweiskraft_beispiele :
    beweiskraft true false = .besteht ∧ beweiskraft true true = .nichtGeregelt ∧ beweiskraft false false = .nichtGeregelt ∧
    gegenbeweisZulaessig true = .besteht ∧ gegenbeweisZulaessig false = .nichtGeregelt := by
  decide

theorem foermlichkeiten_beispiele :
    foermlichkeitenBeweis true = .nichtGeregelt ∧ foermlichkeitenBeweis false = .ausgeschlossen := by
  decide

theorem richterwechsel_beispiele :
    beweiskraftBeiRichterwechsel true = .besteht ∧ beweiskraftBeiRichterwechsel false = .nichtGeregelt := by
  decide

theorem gegenbeweis_beispiele :
    gegenbeweisZulaessig true = .besteht ∧ unterschriftGueltigkeitserfordernis true = .besteht ∧
    unterschriftGueltigkeitserfordernis false = .ausgeschlossen := by
  decide

theorem ausserhalb_beispiele :
    titelGilt true = .besteht ∧ titelGilt false = .nichtGeregelt := by
  decide

theorem beachtung_beispiele :
    vonAmtswegenZuBeachten .verhandlungsprotokoll true = .besteht ∧ vonAmtswegenZuBeachten .verhandlungsprotokoll false = .nichtGeregelt ∧
    vonAmtswegenZuBeachten .beauftragterOderErsuchterRichter true = .besteht ∧ vonAmtswegenZuBeachten .ausserhalbEinerVerhandlung true = .besteht ∧
    vonAmtswegenZuBeachten .andere true = .nichtGeregelt := by
  decide

end AustrianLawLean.ZPO.ProtokollWiderspruch210
