import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Strafverfahren: Begriffe, Beginn, Ende und Amtswegigkeit (§§ 1, 2 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 1 (`NOR40267150`), § 2 (`NOR40164008`).

Das Modul rechnet die Verfahrenslage nach § 1 Abs 2 (kein Verfahren, Ermittlung ohne Beschuldigten, Ermittlung gegen den Beschuldigten, beendet), den
Anfangsverdacht (Abs 3), den Begriff der Straftat (Abs 1 Satz 2) und die Pflicht zur Aufklärung von Amts wegen (§ 2). Die Lagen sind benannte Typen,
an die ein Ablauf-Diagramm anknüpfen kann.

Zitate:
* **§ 1 StPO:**
  * § 1 Abs 1 Satz 1: „Die Strafprozessordnung regelt das Verfahren zur Aufklärung von Straftaten, über die Verfolgung verdächtiger Personen und über damit zusammenhängende Entscheidungen.“
  * § 1 Abs 1 Satz 2: „Straftat im Sinne dieses Gesetzes ist jede nach einem Bundes- oder Landesgesetz mit gerichtlicher Strafe bedrohte Handlung.“
  * § 1 Abs 2 Satz 1: „Das Strafverfahren beginnt, sobald Kriminalpolizei oder Staatsanwaltschaft zur Aufklärung eines Anfangsverdachts (Abs. 3) ermitteln; es ist solange als Ermittlungsverfahren gegen unbekannte Täter oder die verdächtige Person zu führen, als nicht eine Person auf Grund bestimmter Tatsachen konkret verdächtig ist, eine strafbare Handlung begangen zu haben (§ 48 Abs. 1 Z 2), danach wird es als Ermittlungsverfahren gegen diese Person als Beschuldigten geführt.“
  * § 1 Abs 2 Satz 2: „Das Strafverfahren endet durch Einstellung oder Rücktritt von der Verfolgung durch die Staatsanwaltschaft oder durch gerichtliche Entscheidung.“
  * § 1 Abs 3: „Ein Anfangsverdacht liegt vor, wenn auf Grund bestimmter Anhaltspunkte angenommen werden kann, dass eine Straftat begangen worden ist.“
* **§ 2 StPO:**
  * § 2 Abs 1: „Kriminalpolizei und Staatsanwaltschaft sind im Rahmen ihrer Aufgaben verpflichtet, jeden ihnen zur Kenntnis gelangten Anfangsverdacht einer Straftat, die nicht bloß auf Verlangen einer hiezu berechtigten Person zu verfolgen ist, in einem Ermittlungsverfahren von Amts wegen aufzuklären.“
  * § 2 Abs 2: „Im Hauptverfahren hat das Gericht die der Anklage zu Grunde liegende Tat und die Schuld des Angeklagten von Amts wegen aufzuklären.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 1: 17 Treffer, § 2: 52 Treffer; je 10 gelesen). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen (anderer Gegenstand: Medien, Amtshaftung, Prozessfähigkeit, Nichtigkeitsgründe, Kosten): § 1 RS0134542, RS0133888, RS0127790, RS0125357, RS0096011 (Strafprozessrecht ist zwingendes Recht; ein Rechtsmittelfristen-Fall), RS0088780 (Analogie für Lücken zulässig, als Hinweis zu den Lesarten); § 2 RS0096077, RS0096091, RS0096043 (Ermächtigung bei Privatbeteiligtenanschluss und Nichtigkeit; Ermächtigungen sind erst im Modul zu § 92 zu rechnen), RS0134027, RS0134370 (Amtshaftung), RS0132299 (Beweisverfahren im Rechtsmittelverfahren), RS0098484 und RS0125728 (zu § 4 und zum Hauptverfahren, siehe `StPO.Verfahrensgrundsaetze`).

* **OGH RS0133234** (`ECLI:AT:OGH0002:2020:RS0133234`): »Während der Beginn eines Strafverfahrens keines (förmlichen) Einleitungsaktes durch die Staatsanwaltschaft bedarf, vielmehr wie die prozessuale Stellung einer Person materiell zu prüfen ist, benötigt nicht nur die Beendigung eines Strafverfahrens sondern auch jede nochmalige Führung desselben nach der Beendigung entweder einer den Strafverfolgungswillen unmissverständlich zum Ausdruck bringenden Willenserklärung (Anordnung) der Staatsanwaltschaft oder eine auf Fortführung, Wiederaufnahme oder Erneuerung gerichtete Entscheidung des Gerichts.« Das Modell rechnet die Lage nach den Tatsachen (`verfahrenslage`), nie nach einem Einleitungsakt.
* **OGH RS0127512** (`ECLI:AT:OGH0002:2012:RS0127512`): »Als Beschuldigte im Sinne der StPO bezeichnet § 48 Abs 1 Z 1 StPO nur Personen, „die auf Grund bestimmter Tatsachen konkret verdächtig“ sind, „eine strafbare Handlung begangen zu haben“.« Das ist die Wertung konkretVerdaechtig in `verfahrenslage`.
* **OGH RS0127791** (`ECLI:AT:OGH0002:2012:RS0127791`): »Zur-Kenntnis-Gelangen des Verdachts einer Straftat durch eine Anzeige (§§ 78 Abs 1, 80 Abs 1 StPO) ist vom Ermitteln zu unterscheiden: Ersteres verpflichtet zu Letzterem.« Wer einen Verdacht erst zur Kenntnis nimmt, hat noch nicht ermittelt (`ermittelt`); die Pflicht nach § 2 Abs 1 besteht bei Anfangsverdacht (`aufklaerungspflicht`).
* **OGH RS0131503** (`ECLI:AT:OGH0002:2017:RS0131503`): »Den Verlust des Verfolgungsrechts iSd § 263 Abs 2 StPO hindernde Verfahrensanhängigkeit der anderen Tat liegt bereits dann vor, wenn gegen den Verdächtigen wegen eines Anfangsverdachts (§ 1 Abs 3 StPO) nach den Bestimmungen des 2. Teils der Strafprozessordnung ermittelt wird.« Das ist die Lage ‚Ermittlung ohne Beschuldigten‘ oder ‚gegen den Beschuldigten‘ (Verfahren läuft).
* **OGH RS0133323** (`ECLI:AT:OGH0002:2020:RS0133323`): »Im Rahmen ihrer Aufgaben sind Kriminalpolizei und Staatsanwaltschaft verpflichtet, jeden ihnen zur Kenntnis gelangten Anfangsverdacht einer Straftat, die nicht bloß auf Verlangen einer hiezu berechtigten Person zu verfolgen ist (§ 71 Abs 1 erster Satz StPO), in einem Ermittlungsverfahren von Amts wegen aufzuklären (§ 2 Abs 1 StPO).« Das ist der Wortlaut von § 2 Abs 1; die Erheblichkeit der Ermittlungen (weiterer Teil des Rechtssatzes) ist nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚sobald … ermitteln‘ (§ 1 Abs 2 Satz 1):** Der Text sagt, das Verfahren beginne, sobald zur Aufklärung eines Anfangsverdachts ermittelt wird; ob ein Ermitteln ohne Anfangsverdacht ein Verfahren begründet, sagt er nicht. Das Modell rechnet es als noch kein Verfahren (`verfahrenslage_ohne_anfangsverdacht`), RS0127791 verlangt vorab die rechtliche Beurteilung des Verdachts.
* **‚Verlangen einer hiezu berechtigten Person‘ (§ 2 Abs 1):** Bei Delikten, die nur auf Verlangen zu verfolgen sind (Privatanklage, Ermächtigung, Antrag), regelt § 2 Abs 1 nichts; die Pflichten stehen in den §§ 71 ff und 92 (nicht Teil dieses Pakets). Das Modell antwortet dort ‚nicht geregelt‘ (`aufklaerungspflicht`).

## Befunde

* **Beginn (`verfahrenslage_beispiele`, `verfahrenslage_ohne_anfangsverdacht`):** Das Verfahren beginnt mit dem Ermitteln zur Aufklärung eines Anfangsverdachts, als Verfahren gegen den Beschuldigten erst bei konkretem Verdacht auf Grund bestimmter Tatsachen; ohne Anfangsverdacht läuft kein Strafverfahren.
* **Ende (`beende_von_laufendem_verfahren`, `beende_ohne_verfahren_bleibt`):** Einstellung, Rücktritt und gerichtliche Entscheidung beenden ein laufendes Verfahren; wo keines läuft, ändert sich nichts.
* **Anfangsverdacht (`anfangsverdacht_ohne_anhaltspunkte`, `anfangsverdacht_mit_anhaltspunkten`):** Ohne bestimmte Anhaltspunkte liegt keiner vor; mit ihnen entscheidet die Annahme, dass eine Straftat begangen worden ist.
* **Aufklärungspflicht (`aufklaerungspflicht_offizialdelikt`, `aufklaerungspflicht_kein_umkehrschluss`):** Bei Anfangsverdacht und Offizialdelikt besteht die Pflicht; sonst sagt § 2 Abs 1 nichts, auch nicht ‚keine Pflicht‘.
* **Straftat (`straftat_bundes_landesgesetz`):** Bund und Land mit gerichtlicher Strafe; eine Verwaltungsstrafe macht keine Straftat im Sinn der StPO.

**Annahmen:** Anfangsverdacht, konkreter Verdacht und die Pflicht beziehen sich auf eine Person und eine Tat; mehrere Taten oder Personen werden einzeln gerechnet. Ob eine Strafdrohung gerichtlich ist, ist Eingabe.

## Mutationstest

`tools/mutiere.py` (`-j 2`, Verzeichnis `~/scratch/mut/s01/`): 13 Mutanten, 11 gültig, 11 getötet, 0 überlebt, 2 ungültig.

Sätze ohne brechenden Mutanten im Werkzeuglauf (5 von 10): `straftat_bundes_landesgesetz`, `beende_ohne_verfahren_bleibt`, `aufklaerungspflicht_offizialdelikt`, `aufklaerungspflicht_beide_organe`, `aufklaerungspflicht_kein_umkehrschluss`. Definitionen ohne gültigen Werkzeug-Mutanten: `straftat`, `aufklaerungspflicht`. Dafür sieben Handmutanten (jeder Zweig von `straftat` und `beende` auf ‚nicht geregelt‘ oder ‚beendet‘ gesetzt, `aufklaerungspflicht` mit auslösend statt hinreichend, ‚auf Verlangen besteht‘ und wirksamem Organ), alle gültig und getötet, darunter durch die Sätze `straftat_bundes_landesgesetz`, `beende_ohne_verfahren_bleibt`, `aufklaerungspflicht_kein_umkehrschluss` und `aufklaerungspflicht_beide_organe`. `aufklaerungspflicht_offizialdelikt` bleibt ohne brechenden Mutanten (Beispielsatz; die Fälle der Definition decken die anderen Sätze ab).

## Nicht modelliert

* @nicht-modelliert p1/abs1/satz1: Gegenstandsbestimmung des Gesetzes (wovon die StPO handelt) ohne Zahl, Frist, Ausnahme oder prüfbare Voraussetzung; der Begriff der Straftat (Satz 2) ist gerechnet.
* @nicht-modelliert p2/abs2: Pflicht des Gerichts, die der Anklage zu Grunde liegende Tat und die Schuld aufzuklären: reine Pflichtbeschreibung ohne Zahl, Frist, Ausnahme oder prüfbare Voraussetzung; die Beweisaufnahme von Amts wegen (Umfang, Erheblichkeit, RS0125728) braucht den Verfahrensstand der §§ 232 ff, der nicht Teil dieses Pakets ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 StPO, OGH RS0133234, RS0127512, RS0131503 | `verfahrenslage_beispiele`, `beende_von_laufendem_verfahren`, `aufklaerungspflicht_kein_umkehrschluss`

namespace AustrianLawLean.StPO.Grundbegriffe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen

/-! ## § 1 Abs 1 Satz 2: Straftat -/

/-- Die Rechtsquelle einer Strafdrohung. -/
inductive Rechtsquelle where
  | bundesgesetz
  | landesgesetz
  | andere
  deriving DecidableEq, Repr

/-- Die Art der angedrohten Strafe. -/
inductive Strafdrohung where
  | gerichtlich
  | verwaltungsstrafe
  | keine
  deriving DecidableEq, Repr

/-- Straftat im Sinn der StPO ist jede nach einem Bundes- oder Landesgesetz mit gerichtlicher Strafe bedrohte Handlung; für alles andere (Verwaltungsstrafe,
    keine Strafdrohung, andere Rechtsquelle) sagt die Begriffsbestimmung nichts (nicht geregelt, kein Umkehrschluss).
    * @key p1/abs1/satz2 -/
def straftat (quelle : Rechtsquelle) (drohung : Strafdrohung) : Ausgang :=
  match quelle, drohung with
  | .bundesgesetz, .gerichtlich => .besteht
  | .landesgesetz, .gerichtlich => .besteht
  | _, _ => .nichtGeregelt

/-- Bundes- und Landesgesetz mit gerichtlicher Strafe sind Straftaten; eine bloße Verwaltungsstrafe ist es nach dieser Begriffsbestimmung nicht (nicht geregelt). -/
theorem straftat_bundes_landesgesetz :
    straftat .bundesgesetz .gerichtlich = .besteht ∧ straftat .landesgesetz .gerichtlich = .besteht ∧
    straftat .bundesgesetz .verwaltungsstrafe = .nichtGeregelt ∧ straftat .andere .gerichtlich = .nichtGeregelt := by
  decide

/-! ## § 1 Abs 2 und 3: Beginn und Ende -/

/-- Wie die Beendigung des Strafverfahrens eintritt (§ 1 Abs 2 Satz 2). -/
inductive Beendigungsart where
  | einstellungDurchStaatsanwaltschaft
  | ruecktrittDurchStaatsanwaltschaft
  | gerichtlicheEntscheidung
  deriving DecidableEq, Repr

/-- Die Lage des Strafverfahrens nach § 1 Abs 2. -/
inductive Verfahrenslage where
  | keinVerfahren
  /-- Ermittlungsverfahren gegen unbekannte Täter oder die verdächtige Person. -/
  | ermittlungOhneBeschuldigten
  /-- Ermittlungsverfahren gegen eine Person als Beschuldigten (§ 48 Abs 1 Z 2). -/
  | ermittlungGegenBeschuldigten
  | beendet
  | offen
  deriving DecidableEq, Repr

/-- `Verfahrenslage` als flacher Ergebnistyp mit dem Offen-Ausgang `Verfahrenslage.offen`. -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Verfahrenslage :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Verfahrenslage.offen

/-- Ein Anfangsverdacht liegt vor, wenn auf Grund bestimmter Anhaltspunkte angenommen werden kann, dass eine Straftat begangen worden ist.
    Ohne bestimmte Anhaltspunkte fehlt er (notwendige Bedingung); mit ihnen entscheidet die Annahme (Wertung).
    * @key p1/abs3 -/
def anfangsverdacht (bestimmteAnhaltspunkte : Bool) (annahmeStraftatMoeglich : Wertung) : Wertung :=
  if bestimmteAnhaltspunkte then annahmeStraftatMoeglich else .nein

/-- Ohne bestimmte Anhaltspunkte kein Anfangsverdacht, gleich was angenommen wird. -/
theorem anfangsverdacht_ohne_anhaltspunkte (w : Wertung) : anfangsverdacht false w = .nein := rfl

/-- Mit bestimmten Anhaltspunkten entscheidet die Annahme, auch wenn sie offen ist. -/
theorem anfangsverdacht_mit_anhaltspunkten (w : Wertung) : anfangsverdacht true w = w := rfl

/-- Die Lage des Verfahrens, solange es nicht beendet ist (§ 1 Abs 2 Satz 1): Es beginnt, sobald Kriminalpolizei oder Staatsanwaltschaft zur
    Aufklärung eines Anfangsverdachts ermitteln (`ermittelt`, Tatsache; kein Einleitungsakt, RS0133234). Es läuft gegen unbekannte Täter oder die
    verdächtige Person, solange keine Person auf Grund bestimmter Tatsachen konkret verdächtig ist (Wertung `konkretVerdaechtig`), danach gegen
    diese als Beschuldigten. Wer nicht ermittelt oder keinen Anfangsverdacht hat, führt kein Verfahren; ist der Anfangsverdacht oder der konkrete Verdacht
    offen, ist die Lage offen (feststehend schlägt offen: ‚nicht ermittelt‘ steht fest).
    * @key p1/abs2/satz1 -/
def verfahrenslage (ermittelt : Bool) (anfangsverdachtJa : Wertung) (konkretVerdaechtig : Wertung) : Verfahrenslage :=
  if ermittelt = false then .keinVerfahren
  else match anfangsverdachtJa with
    | .nein => .keinVerfahren
    | .offen => .offen
    | .ja =>
      match konkretVerdaechtig with
      | .ja => .ermittlungGegenBeschuldigten
      | .nein => .ermittlungOhneBeschuldigten
      | .offen => .offen

/-- Das Verfahren endet durch Einstellung oder Rücktritt von der Verfolgung durch die Staatsanwaltschaft oder durch gerichtliche Entscheidung
    (`Beendigungsart`): Aus einem laufenden Verfahren wird ein beendetes; wo kein Verfahren läuft, gibt es nichts zu beenden (die Lage bleibt),
    ebenso bei einem beendeten oder offenen.
    * @key p1/abs2/satz2 -/
def beende (l : Verfahrenslage) (_art : Beendigungsart) : Verfahrenslage :=
  match l with
  | .ermittlungOhneBeschuldigten => .beendet
  | .ermittlungGegenBeschuldigten => .beendet
  | andere => andere

/-- Beispiele: Kein Ermitteln, kein Verfahren; ermittelt, Anfangsverdacht, konkreter Verdacht: Beschuldigter; offener Anfangsverdacht: offen. -/
theorem verfahrenslage_beispiele :
    verfahrenslage false .ja .ja = .keinVerfahren ∧
    verfahrenslage true .ja .nein = .ermittlungOhneBeschuldigten ∧
    verfahrenslage true .ja .ja = .ermittlungGegenBeschuldigten ∧
    verfahrenslage true .offen .ja = .offen ∧ verfahrenslage true .ja .offen = .offen := by
  decide

/-- Wird ermittelt, ohne dass ein Anfangsverdacht vorliegt, läuft kein Strafverfahren (Lesart, siehe Spannungen); der konkrete Verdacht ändert daran nichts. -/
theorem verfahrenslage_ohne_anfangsverdacht (k : Wertung) : verfahrenslage true .nein k = .keinVerfahren := by
  cases k <;> rfl

/-- Aus einem laufenden Verfahren wird durch jede der drei Beendigungsarten ein beendetes. -/
theorem beende_von_laufendem_verfahren (a : Beendigungsart) :
    beende .ermittlungOhneBeschuldigten a = .beendet ∧ beende .ermittlungGegenBeschuldigten a = .beendet := ⟨rfl, rfl⟩

/-- Wo kein Verfahren läuft, bleibt die Lage unverändert. -/
theorem beende_ohne_verfahren_bleibt (a : Beendigungsart) :
    beende .keinVerfahren a = .keinVerfahren ∧ beende .beendet a = .beendet ∧ beende .offen a = .offen := ⟨rfl, rfl, rfl⟩

/-! ## § 2: Amtswegigkeit -/

/-- Die Organe, die nach § 2 Abs 1 aufklären müssen. -/
inductive Ermittlungsorgan where
  | kriminalpolizei
  | staatsanwaltschaft
  deriving DecidableEq, Repr

/-- Wie die Straftat zu verfolgen ist. -/
inductive Verfolgungsart where
  /-- Von Amts wegen (kein Verlangen einer berechtigten Person nötig). -/
  | vonAmtsWegen
  /-- Nur auf Verlangen einer hiezu berechtigten Person (Privatanklage, Ermächtigung, Antrag). -/
  | aufVerlangen
  deriving DecidableEq, Repr

/-- § 2 Abs 1: Kriminalpolizei und Staatsanwaltschaft sind im Rahmen ihrer Aufgaben verpflichtet, jeden ihnen zur Kenntnis gelangten Anfangsverdacht einer
    Straftat, die nicht bloß auf Verlangen einer hiezu berechtigten Person zu verfolgen ist, von Amts wegen aufzuklären. Bei einer Straftat, die nur auf
    Verlangen zu verfolgen ist, und bei fehlendem Anfangsverdacht sagt § 2 Abs 1 nichts (nicht geregelt, kein Umkehrschluss auf ‚keine Pflicht‘).
    Das Organ ändert das Ergebnis nicht (Satz `aufklaerungspflicht_beide_organe`); die Pflicht gilt ‚im Rahmen ihrer Aufgaben‘ (Annahme: die Aufgabe ist gegeben).
    * @key p2/abs1 -/
def aufklaerungspflicht (_organ : Ermittlungsorgan) (anfangsverdachtJa : Wertung) (art : Verfolgungsart) : Ausgang :=
  match art with
  | .aufVerlangen => .nichtGeregelt
  | .vonAmtsWegen => Ausgang.vonWertungHinreichend anfangsverdachtJa

/-- Bei Anfangsverdacht und Verfolgung von Amts wegen besteht die Pflicht, gleich bei welchem Organ. -/
theorem aufklaerungspflicht_offizialdelikt (o : Ermittlungsorgan) :
    aufklaerungspflicht o .ja .vonAmtsWegen = .besteht ∧ aufklaerungspflicht o .offen .vonAmtsWegen = .offen := by
  cases o <;> decide

/-- Kriminalpolizei und Staatsanwaltschaft sind gleich verpflichtet. -/
theorem aufklaerungspflicht_beide_organe (a : Wertung) (v : Verfolgungsart) :
    aufklaerungspflicht .kriminalpolizei a v = aufklaerungspflicht .staatsanwaltschaft a v := by
  rfl

/-- Kein Umkehrschluss: Ohne Anfangsverdacht oder bei einer Straftat, die nur auf Verlangen zu verfolgen ist, ist das Ergebnis ‚nicht geregelt‘,
    nie ‚ausgeschlossen‘. -/
theorem aufklaerungspflicht_kein_umkehrschluss (o : Ermittlungsorgan) (a : Wertung) :
    aufklaerungspflicht o .nein .vonAmtsWegen = .nichtGeregelt ∧ aufklaerungspflicht o a .aufVerlangen = .nichtGeregelt := by
  cases o <;> simp [aufklaerungspflicht, Ausgang.vonWertungHinreichend]

end AustrianLawLean.StPO.Grundbegriffe
