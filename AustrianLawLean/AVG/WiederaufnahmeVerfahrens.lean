import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AVG.Erlassung
import AustrianLawLean.AVG.SonstigeAbaenderungBescheiden
import AustrianLawLean.AVG.Berufung


/-!
# Wiederaufnahme des Verfahrens (§§ 69, 70, 72 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 69 (`NOR40148237`), § 70 (`NOR40148231`), § 72 (`NOR40148233`).

Zitate:
* **§ 69 AVG:**
  * § 69 Abs 1 Satz 1: „Dem Antrag einer Partei auf Wiederaufnahme eines durch Bescheid abgeschlossenen Verfahrens ist stattzugeben, wenn ein Rechtsmittel gegen den Bescheid nicht oder nicht mehr zulässig ist und:“
  * § 69 Abs 1 Z 1: „der Bescheid durch Fälschung einer Urkunde, falsches Zeugnis oder eine andere gerichtlich strafbare Handlung herbeigeführt oder sonstwie erschlichen worden ist oder“
  * § 69 Abs 1 Z 2: „neue Tatsachen oder Beweismittel hervorkommen, die im Verfahren ohne Verschulden der Partei nicht geltend gemacht werden konnten und allein oder in Verbindung mit dem sonstigen Ergebnis des Verfahrens voraussichtlich einen im Hauptinhalt des Spruches anders lautenden Bescheid herbeigeführt hätten, oder“
  * § 69 Abs 1 Z 3: „der Bescheid gemäß § 38 von Vorfragen abhängig war und nachträglich über eine solche Vorfrage von der zuständigen Verwaltungsbehörde bzw. vom zuständigen Gericht in wesentlichen Punkten anders entschieden wurde;“
  * § 69 Abs 1 Z 4: „nachträglich ein Bescheid oder eine gerichtliche Entscheidung bekannt wird, der bzw. die einer Aufhebung oder Abänderung auf Antrag einer Partei nicht unterliegt und die im Verfahren die Einwendung der entschiedenen Sache begründet hätte.“
  * § 69 Abs 2 Satz 1: „Der Antrag auf Wiederaufnahme ist binnen zwei Wochen bei der Behörde einzubringen, die den Bescheid in erster Instanz erlassen hat.“
  * § 69 Abs 2 Satz 2: „Die Frist beginnt mit dem Zeitpunkt, in dem der Antragsteller von dem Wiederaufnahmegrund Kenntnis erlangt hat, wenn dies jedoch nach der Verkündung des mündlichen Bescheides und vor Zustellung der schriftlichen Ausfertigung geschehen ist, erst mit diesem Zeitpunkt.“
  * § 69 Abs 2 Satz 3: „Nach Ablauf von drei Jahren nach Erlassung des Bescheides kann der Antrag auf Wiederaufnahme nicht mehr gestellt werden.“
  * § 69 Abs 2 Satz 4: „Die Umstände, aus welchen sich die Einhaltung der gesetzlichen Frist ergibt, sind vom Antragsteller glaubhaft zu machen.“
  * § 69 Abs 3 Satz 1: „Unter den Voraussetzungen des Abs. 1 kann die Wiederaufnahme des Verfahrens auch von Amts wegen verfügt werden.“
  * § 69 Abs 3 Satz 2: „Nach Ablauf von drei Jahren nach Erlassung des Bescheides kann die Wiederaufnahme auch von Amts wegen nur mehr aus den Gründen des Abs. 1 Z 1 stattfinden.“
  * § 69 Abs 4: „Die Entscheidung über die Wiederaufnahme steht der Behörde zu, die den Bescheid in letzter Instanz erlassen hat.“
* **§ 70 AVG:**
  * § 70 Abs 1: „In dem die Wiederaufnahme bewilligenden oder verfügenden Bescheid ist, sofern nicht schon auf Grund der vorliegenden Akten ein neuer Bescheid erlassen werden kann, auszusprechen, inwieweit und in welcher Instanz das Verfahren wieder aufzunehmen ist.“
  * § 70 Abs 2 Satz 1: „Frühere Erhebungen und Beweisaufnahmen, die durch die Wiederaufnahmsgründe nicht betroffen werden, sind keinesfalls zu wiederholen.“
* **§ 72 AVG:**
  * § 72 Abs 1: „Durch die Bewilligung der Wiedereinsetzung tritt das Verfahren in die Lage zurück, in der es sich vor dem Eintritt der Versäumung befunden hat.“
  * § 72 Abs 2: „Durch den Antrag auf Wiedereinsetzung gegen die Versäumung der mündlichen Verhandlung wird die Frist zur Anfechtung des infolge der Versäumung erlassenen Bescheides nicht verlängert.“
  * § 72 Abs 3 Satz 1: „Hat eine Partei Wiedereinsetzung gegen die Versäumung der mündlichen Verhandlung beantragt und gegen den Bescheid Berufung eingelegt, so ist auf die Erledigung der Berufung erst einzugehen, wenn der Antrag auf Wiedereinsetzung abgewiesen worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 69 (11 Treffer, nur die ersten 10 gelesen), § 70 (0), § 72 (0). Nicht abgefragt: VwGH und VfGH (zu den Wiederaufnahmegründen wären sie die wichtigere Quelle). Gelesen und behalten, was zur Modellierung beiträgt; gestrichen wurden RS0119739 und RS0119737 (Gemeinschaftsrecht und Rechtskraft), RS0049660 (identer Sachverhalt, siehe `AVG.SonstigeAbaenderungBescheiden`), RS0049687 (Kognition der Gerichte), RS0045514 (Garagenabstellplatz, Rechtsweg), RS0049698 (Ansuchen als Wiederaufnahmeantrag, Einzelfall), RS0049659 (Sachverhaltsänderung bindet nicht), RS0049692 (Wirkung der Behebung „ex tunc“, nicht modelliert, siehe unten).
* § 69, OGH **RS0131396** (`ECLI:AT:OGH0002:2017:RS0131396`, 19Ob5/16y; 2017-02-14): »Die Zuständigkeit für die Entscheidung über die Wiederaufnahme des Verfahrens vor der Rechtsanwaltskammer (hier: über die Streichung eines Rechtsanwalts von der Rechtsanwaltsliste) richtet sich ausschließlich nach § 69 Abs 4 AVG; das AußStrG ist nur auf die Führung des Berufungsverfahrens vor dem Obersten Gerichtshof anzuwenden. Für die Frage, welche Behörde den Bescheid in letzter Instanz erlassen hat, ist dann, wenn es um eine Wiederaufnahme in merito geht, entscheidend, welche Behörde das Verfahren in sachlicher Hinsicht rechtskräftig beendet hat.«
* § 69, OGH **RS0049696** (`ECLI:AT:OGH0002:1992:RS0049696`, 9ObA12/92 (9ObA13/92 - 9ObA15/92); 1992-03-18): »Nach Rechtskraft des Bescheides bildet eine abweichende Entscheidung der Vorfrage als Hauptfrage durch das Gericht gemäß § 69 Abs 1 lit c AVG einen Grund für die Wiederaufnahme des Verfahrens.«

Die Rechtssätze stützen `zustaendigkeit_beispiele` (RS0131396: bei der Wiederaufnahme in merito entscheidet, welche Behörde das Verfahren in sachlicher Hinsicht rechtskräftig beendet hat; das Modell kennt diese Frage nur als Tatsache `letzteInstanz`) und die Z 3 (RS0049696 zur alten Bezeichnung „lit c“: Nach Rechtskraft des Bescheides bildet eine abweichende Entscheidung der Vorfrage als Hauptfrage durch das Gericht einen Wiederaufnahmegrund).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 69 Abs 1 Z 1 bis 4 sind mit „oder“ und Strichpunkt verbunden (Z 2 endet mit „oder“, Z 3 mit Strichpunkt, Z 4 mit Punkt). Das Modell liest sie als Aufzählung von Alternativen: Ein Grund genügt (`stattzugeben_beispiele`).
* § 69 Abs 2 Satz 2 sagt „Kenntnis erlangt“; der Wortlaut nennt kein Kennenmüssen. Das Modell nimmt den Tag der Kenntnis als Tatsache des Aufrufers.
* § 69 Abs 2 Satz 3 („Nach Ablauf von drei Jahren nach Erlassung des Bescheides“) und Abs 3 Satz 2: Ob die Verschiebung des Fristendes nach § 33 Abs 2 AVG auf die Dreijahresgrenze anzuwenden ist, sagt der Text nicht; das Modell führt beide Lesarten (`SonstigeAbaenderungBescheiden.Lesart`, siehe dort). Eine Rechtsprechungsstelle dazu wurde nicht gefunden (VwGH nicht abgefragt).
* § 69 Abs 2 Satz 2 spricht von „Verkündung des mündlichen Bescheides“ und „Zustellung der schriftlichen Ausfertigung“; für die Kenntnis zwischen Verkündung und Zustellung liest das Modell streng (der Tag der Verkündung selbst und der Tag der Zustellung selbst lösen die Verschiebung nicht aus; der Beginn ist dann derselbe Tag oder der Tag der Zustellung, also `beginnFrist_beispiele` mit gleichem Ergebnis).
* § 70 Abs 2 Satz 1 nennt „keinesfalls zu wiederholen“ nur für die von den Gründen nicht betroffenen Erhebungen; für die betroffenen steht dort nichts. Das Modell liefert dafür nur „Verbot besteht nicht“, nicht „Wiederholung geboten“.
* § 72 Abs 3 Satz 1 sagt, auf die Erledigung der Berufung sei „erst einzugehen“, wenn der Antrag abgewiesen worden ist; für den bewilligten Antrag sagt der Text nichts über die Berufung (§ 72 Abs 1 lässt das Verfahren in die frühere Lage zurücktreten).

## Befunde

* **Wiederaufnahme auf Antrag (`stattzugeben_beispiele`, `stattzugeben_monoton`):** Voraussetzungen sind, dass kein Rechtsmittel mehr zulässig ist, und ein Grund der Z 1 bis 4; ein feststehender Grund genügt, auch wenn andere offen sind. Z 2 verlangt Neuhervorkommen, fehlendes Verschulden und voraussichtlich anders lautenden Bescheid zugleich.
* **Frist (`beginnFrist_beispiele`, `antragRechtzeitig_grenzen`):** Zwei Wochen ab Kenntnis, bei Kenntnis zwischen Verkündung und Zustellung der Ausfertigung erst ab Zustellung; zusätzlich höchstens drei Jahre nach Erlassung (beide Grenzen beidseitig, mit Verschiebung nach § 33 Abs 2); die Einhaltung ist glaubhaft zu machen (Wertung).
* **Von Amts wegen (`vonAmtsWegen_beispiele`):** Dieselben Voraussetzungen; nach drei Jahren nur mehr aus Z 1.
* **Zuständigkeit (`zustaendigkeit_beispiele`):** Die Behörde, die in letzter Instanz erlassen hat.
* **Inhalt der Bewilligung (`ausspruch_beispiele`, `wiederholungsverbot_beispiele`):** Ausspruch über Umfang und Instanz, wenn nicht auf Grund der Akten entschieden werden kann; Erhebungen, die von den Gründen nicht betroffen sind, werden nicht wiederholt.
* **Wiedereinsetzung (`lage_nach_wiedereinsetzung`, `anfechtung_wie_berufung`, `berufungsbehandlung_beispiele`):** Bewilligung stellt die frühere Lage her; der Antrag gegen die Versäumung der mündlichen Verhandlung verlängert die Anfechtungsfrist nicht; die Berufung wird erst nach Abweisung des Antrags behandelt.

**Annahmen:**
* Alle Fristen laufen in ganzen Tagen (`AVG.Fristen`); die Einbringung gilt nach § 33 Abs 3 Z 1 AVG mit der Übergabe an den Zustelldienst.
* Die Gründe des § 69 Abs 1 und die Behörden sind Wertungen oder Tatsachen des Aufrufers (nicht die Entscheidung der Behörde über den Grund); Voreinstellung offen.
* `Lesart` und `dreiJahreEnde` stammen aus `AVG.SonstigeAbaenderungBescheiden`; das Ende der Dreijahresfrist wird dort ab dem Tag der Erlassung gezählt.

## Nicht modelliert

* @nicht-modelliert p70/abs2/satz2: Anmerkung des RIS zum aufgehobenen Abs 3 (BGBl. I Nr. 33/2013), kein geltender Normtext. Nur zitiert.
* @nicht-modelliert p72/abs3/satz2: Anmerkung des RIS zum aufgehobenen Abs 4 (BGBl. I Nr. 33/2013), kein geltender Normtext. Nur zitiert.
* Die Wiederaufnahmegründe im Einzelnen (Fälschung einer Urkunde, falsches Zeugnis, gerichtlich strafbare Handlung, neue Tatsachen und Beweismittel, Vorfragen), das Verschulden der Partei, die Erlassung des Wiederaufnahmebescheids und des neuen Bescheids, die Wirkung der Wiederaufnahme und der Wiedereinsetzung auf bereits ergangene Entscheidungen (die Behebung wirkt nach RS0049692 „ex tunc“, nicht wörtlich zitiert), die Wiedereinsetzung selbst (siehe `AVG.Bescheid`: § 71), das Gemeinschaftsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69, 70, 72 AVG (Wiederaufnahme, Wiedereinsetzung: Folgen) | `stattzugeben_beispiele`, `grundZ2_beispiele`, `stattzugeben_mono`

namespace AustrianLawLean.AVG.WiederaufnahmeVerfahrens

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.AVG.Erlassung (Pruefung)
open AustrianLawLean.AVG.SonstigeAbaenderungBescheiden (Lesart Behoerde dreiJahreEnde)

/-! ## § 69 Abs 1 AVG: Wiederaufnahme auf Antrag -/

/-- Z 2: neue Tatsachen oder Beweismittel sind hervorgekommen (Wertung), die im Verfahren ohne Verschulden der Partei nicht geltend gemacht werden
    konnten (Wertung) und voraussichtlich einen im Hauptinhalt des Spruches anders lautenden Bescheid herbeigeführt hätten (Wertung). Alle drei
    zugleich. -/
def grundZ2 (neuHervorgekommen ohneVerschulden andersLautend : Wertung) : Wertung :=
  Wertung.und neuHervorgekommen (Wertung.und ohneVerschulden andersLautend)

/-- § 69 Abs 1 Satz 1 AVG: Dem Antrag einer Partei auf Wiederaufnahme eines durch Bescheid abgeschlossenen Verfahrens ist stattzugeben, wenn ein Rechtsmittel
    gegen den Bescheid nicht oder nicht mehr zulässig ist (`rechtsmittelUnzulaessig`, Tatsache) und einer der Gründe vorliegt: Z 1 Fälschung einer
    Urkunde, falsches Zeugnis oder andere gerichtlich strafbare Handlung, Z 2 (`grundZ2`), Z 3 abweichende Entscheidung einer Vorfrage, Z 4
    nachträglich bekannt gewordener Bescheid oder gerichtliche Entscheidung, die die Einwendung der entschiedenen Sache begründet hätte.
    @key p69/abs1 -/
def stattzugeben (rechtsmittelUnzulaessig : Bool) (z1 z2 z3 z4 : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool rechtsmittelUnzulaessig) (Wertung.oder z1 (Wertung.oder z2 (Wertung.oder z3 z4)))

/-- **Satz (Beispiele, alle Ausgänge):** Ein Grund genügt; ohne Grund `nein`; ist ein Rechtsmittel noch zulässig, wird nicht stattgegeben (auch bei
    feststehendem Grund); sind die Gründe offen und keiner feststeht, bleibt es offen; ein feststehender Grund schlägt offene andere. -/
theorem stattzugeben_beispiele :
    stattzugeben true .ja .nein .nein .nein = .ja ∧ stattzugeben true .nein .nein .nein .ja = .ja ∧
    stattzugeben true .nein .nein .nein .nein = .nein ∧ stattzugeben false .ja .ja .ja .ja = .nein ∧
    stattzugeben true .offen .nein .nein .nein = .offen ∧ stattzugeben true .offen .ja .nein .nein = .ja := by
  decide

/-- **Satz (Z 2 braucht alle drei Merkmale, beidseitig):** Fehlt eines feststehend, ist Z 2 nicht erfüllt, auch wenn die anderen offen sind. -/
theorem grundZ2_beispiele :
    grundZ2 .ja .ja .ja = .ja ∧ grundZ2 .ja .nein .offen = .nein ∧ grundZ2 .offen .ja .ja = .offen ∧ grundZ2 .nein .offen .offen = .nein := by
  decide

/-- **Satz (Monotonie):** Entscheidet man eine der Gründe, verfeinert sich das Ergebnis. -/
theorem stattzugeben_mono (r : Bool) {a a' b b' c c' d d' : Wertung} (ha : Wertung.Verfeinert a a') (hb : Wertung.Verfeinert b b')
    (hc : Wertung.Verfeinert c c') (hd : Wertung.Verfeinert d d') :
    Wertung.Verfeinert (stattzugeben r a b c d) (stattzugeben r a' b' c' d') :=
  Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono ha (Wertung.oder_mono hb (Wertung.oder_mono hc hd)))

/-! ## § 69 Abs 2 AVG: Frist für den Antrag -/

/-- § 69 Abs 2 Satz 2 AVG: Die Frist beginnt mit dem Zeitpunkt, in dem der Antragsteller von dem Wiederaufnahmegrund Kenntnis erlangt hat, wenn dies
    jedoch nach der Verkündung des mündlichen Bescheides und vor Zustellung der schriftlichen Ausfertigung geschehen ist, erst mit diesem Zeitpunkt
    (der Zustellung). Strenge Lesart: Der Tag der Verkündung und der Tag der Zustellung selbst zählen nicht als „nach“ beziehungsweise „vor“.
    @key p69/abs2/satz2 -/
def beginnFrist (kenntnis : Tag) (verkuendung zustellung : Option Tag) : Tag :=
  match verkuendung, zustellung with
  | some v, some z => if v < kenntnis ∧ kenntnis < z then z else kenntnis
  | _, _ => kenntnis

/-- **Satz (Grenzfälle, beidseitig):** Verkündung am Tag 10, Zustellung am Tag 20: Kenntnis am Tag 11 oder 19 verschiebt den Beginn auf Tag 20; Kenntnis am Tag 10
    (der Verkündung), am Tag 9 oder am Tag 20 nicht; ohne Verkündung oder ohne Zustellung gibt es keine Verschiebung. -/
theorem beginnFrist_beispiele :
    beginnFrist 11 (some 10) (some 20) = 20 ∧ beginnFrist 19 (some 10) (some 20) = 20 ∧ beginnFrist 10 (some 10) (some 20) = 10 ∧
    beginnFrist 9 (some 10) (some 20) = 9 ∧ beginnFrist 20 (some 10) (some 20) = 20 ∧ beginnFrist 15 none (some 20) = 15 ∧
    beginnFrist 15 (some 10) none = 15 := by
  decide

/-- § 69 Abs 2 Satz 1 und 3 AVG: Der Antrag ist binnen zwei Wochen (ab `beginnFrist`) einzubringen und kann nach Ablauf von drei Jahren nach Erlassung des
    Bescheides nicht mehr gestellt werden. Beide Grenzen müssen gewahrt sein; die Übergabe an den Zustelldienst genügt (§ 33 Abs 3 Z 1).
    @key p69/abs2/satz1
    @key p69/abs2/satz3 -/
def antragRechtzeitig (k : Kalender) (l : Lesart) (kenntnis : Tag) (verkuendung zustellung : Option Tag) (erlassung uebergabe : Tag) : Bool :=
  rechtzeitigMitPostlauf (fristEndeWochen k (beginnFrist kenntnis verkuendung zustellung) 2) uebergabe &&
    rechtzeitigMitPostlauf (dreiJahreEnde k l erlassung) uebergabe

/-- **Satz (Grenzfälle, beidseitig):** Bescheid erlassen am Freitag, 4. 12. 2026, Kenntnis am Montag, 7. 12. 2026: die Zweiwochenfrist endet am Montag, 21. 12. 2026
    (am Endtag rechtzeitig, am Tag danach nicht); mit Kenntnis erst am 1. 12. 2029 liegt der Antrag am 4. 12. 2029 noch innerhalb der drei Jahre
    (Ende 4. 12. 2029), am 5. 12. 2029 nicht mehr (die Zweiwochenfrist wäre noch offen). -/
theorem antragRechtzeitig_grenzen :
    antragRechtzeitig kalender2026 .ohneVerschiebung (tagNr 2026 12 7) none none (tagNr 2026 12 4) (tagNr 2026 12 21) = true ∧
    antragRechtzeitig kalender2026 .ohneVerschiebung (tagNr 2026 12 7) none none (tagNr 2026 12 4) (tagNr 2026 12 22) = false ∧
    antragRechtzeitig kalender2026 .ohneVerschiebung (tagNr 2029 12 1) none none (tagNr 2026 12 4) (tagNr 2029 12 4) = true ∧
    antragRechtzeitig kalender2026 .ohneVerschiebung (tagNr 2029 12 1) none none (tagNr 2026 12 4) (tagNr 2029 12 5) = false := by
  decide +kernel

/-- § 69 Abs 2 Satz 4 AVG: Die Umstände, aus welchen sich die Einhaltung der gesetzlichen Frist ergibt, sind vom Antragsteller glaubhaft zu machen.
    Die Frist gilt als gewahrt, wenn sie rechnerisch eingehalten ist und die Einhaltung glaubhaft gemacht wurde (Wertung).
    @key p69/abs2/satz4 -/
def fristGewahrt (rechtzeitig : Bool) (glaubhaftGemacht : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool rechtzeitig) glaubhaftGemacht

/-- **Satz (feststehend schlägt offen):** Eine rechnerisch versäumte Frist wird auch durch offene Glaubhaftmachung nicht gewahrt. -/
theorem fristGewahrt_beispiele :
    fristGewahrt false .offen = .nein ∧ fristGewahrt true .offen = .offen ∧ fristGewahrt true .ja = .ja ∧ fristGewahrt true .nein = .nein := by
  decide

/-! ## § 69 Abs 3 und 4 AVG: Wiederaufnahme von Amts wegen, Zuständigkeit -/

/-- § 69 Abs 3 AVG: Unter den Voraussetzungen des Abs 1 kann die Wiederaufnahme auch von Amts wegen verfügt werden; nach Ablauf von drei Jahren nach Erlassung nur
    mehr aus den Gründen der Z 1. `heute`: der Tag der Verfügung.
    @key p69/abs3/satz1
    @key p69/abs3/satz2 -/
def vonAmtsWegen (k : Kalender) (l : Lesart) (rechtsmittelUnzulaessig : Bool) (erlassung heute : Tag) (z1 z2 z3 z4 : Wertung) : Wertung :=
  if heute ≤ dreiJahreEnde k l erlassung then stattzugeben rechtsmittelUnzulaessig z1 z2 z3 z4
  else Wertung.und (Wertung.ofBool rechtsmittelUnzulaessig) z1

/-- **Satz (Beispiele, beidseitig):** Innerhalb der drei Jahre genügt jeder Grund; danach nur Z 1 (Erlassung am 4. 12. 2026, Ende 4. 12. 2029). -/
theorem vonAmtsWegen_beispiele :
    vonAmtsWegen kalender2026 .ohneVerschiebung true (tagNr 2026 12 4) (tagNr 2029 12 4) .nein .ja .nein .nein = .ja ∧
    vonAmtsWegen kalender2026 .ohneVerschiebung true (tagNr 2026 12 4) (tagNr 2029 12 5) .nein .ja .nein .nein = .nein ∧
    vonAmtsWegen kalender2026 .ohneVerschiebung true (tagNr 2026 12 4) (tagNr 2029 12 5) .ja .nein .nein .nein = .ja ∧
    vonAmtsWegen kalender2026 .ohneVerschiebung true (tagNr 2026 12 4) (tagNr 2029 12 5) .offen .ja .ja .ja = .offen := by
  decide +kernel

/-- § 69 Abs 4 AVG: Die Entscheidung über die Wiederaufnahme steht der Behörde zu, die den Bescheid in letzter Instanz erlassen hat.
    @key p69/abs4 -/
def zustaendig (b : Behoerde) : Bool := b == .letzteInstanz

/-- **Satz (Beispiele, beidseitig; RS0131396):** Nur die Behörde letzter Instanz; die erlassende Behörde erster Instanz, die Oberbehörde und andere nicht. -/
theorem zustaendigkeit_beispiele :
    zustaendig .letzteInstanz = true ∧ zustaendig .erlassende = false ∧ zustaendig .oberbehoerde = false ∧ zustaendig .andere = false := by
  decide

/-! ## § 70 AVG: Bewilligungsbescheid -/

/-- § 70 Abs 1 AVG: In dem die Wiederaufnahme bewilligenden oder verfügenden Bescheid ist, sofern nicht schon auf Grund der vorliegenden Akten ein neuer
    Bescheid erlassen werden kann (`aktenGenuegen`, Wertung), auszusprechen, inwieweit und in welcher Instanz das Verfahren wieder aufzunehmen ist.
    `ausspruch`: der Bescheid enthält diesen Ausspruch.
    @key p70/abs1 -/
def ausspruchAbs1 (aktenGenuegen : Wertung) (ausspruch : Bool) : Pruefung :=
  match aktenGenuegen with
  | .ja => if ausspruch then .entspricht else .nichtAnwendbar
  | .nein => if ausspruch then .entspricht else .verstoesst
  | .offen => if ausspruch then .entspricht else .offen

/-- **Satz (Beispiele, alle Ausgänge):** Genügen die Akten, ist der Ausspruch nicht erforderlich (ein vorhandener schadet nicht); sonst ist er geboten; bei offener
    Wertung entspricht ein vorhandener Ausspruch jedenfalls. -/
theorem ausspruch_beispiele :
    ausspruchAbs1 .ja false = .nichtAnwendbar ∧ ausspruchAbs1 .ja true = .entspricht ∧ ausspruchAbs1 .nein true = .entspricht ∧ ausspruchAbs1 .nein false = .verstoesst ∧
    ausspruchAbs1 .offen true = .entspricht ∧ ausspruchAbs1 .offen false = .offen := by
  decide

/-- **Satz (Monotonie):** Entscheidet man, ob die Akten genügen, verfeinert sich die Prüfung. -/
theorem ausspruch_monoton (a : Bool) : Monoton (fun w : Wertung => ausspruchAbs1 w a) := by
  letI : Verfeinerbar Pruefung := Verfeinerbar.flach Pruefung.offen
  intro w w' h
  have h' : w = .offen ∨ w = w' := h
  show ausspruchAbs1 w a = .offen ∨ ausspruchAbs1 w a = ausspruchAbs1 w' a
  rcases h' with rfl | rfl
  · cases a <;> cases w' <;> simp [ausspruchAbs1]
  · exact Or.inr rfl

/-- § 70 Abs 2 Satz 1 AVG: Frühere Erhebungen und Beweisaufnahmen, die durch die Wiederaufnahmsgründe nicht betroffen werden, sind keinesfalls zu wiederholen.
    `betroffen`: die Erhebung wird durch die Gründe betroffen (Wertung). `ja`: Verbot besteht; `nein`: Verbot besteht nicht (für betroffene Erhebungen sagt
    der Satz nichts; eine Pflicht zur Wiederholung folgt daraus nicht).
    @key p70/abs2/satz1 -/
def wiederholungsverbot (betroffen : Wertung) : Wertung := Wertung.nicht betroffen

/-- **Satz (Beispiele, alle Ausgänge):** Nicht betroffene Erhebungen dürfen nicht wiederholt werden, betroffene fallen nicht unter das Verbot. -/
theorem wiederholungsverbot_beispiele :
    wiederholungsverbot .nein = .ja ∧ wiederholungsverbot .ja = .nein ∧ wiederholungsverbot .offen = .offen := by
  decide

/-! ## § 72 AVG: Wirkung der Wiedereinsetzung -/

/-- § 72 Abs 1 AVG: Durch die Bewilligung der Wiedereinsetzung tritt das Verfahren in die Lage zurück, in der es sich vor dem Eintritt der Versäumung befunden hat.
    Die Lage ist hier ein beliebiger Zustand `L` des Verfahrens.
    @key p72/abs1 -/
def lageNachWiedereinsetzung {L : Type} (lageVorVersaeumung lageJetzt : L) (bewilligt : Bool) : L :=
  if bewilligt then lageVorVersaeumung else lageJetzt

/-- **Satz (beidseitig):** Bewilligt: die Lage vor der Versäumung; nicht bewilligt: die jetzige Lage. -/
theorem lage_nach_wiedereinsetzung {L : Type} (v j : L) :
    lageNachWiedereinsetzung v j true = v ∧ lageNachWiedereinsetzung v j false = j := ⟨rfl, rfl⟩

/-- § 72 Abs 2 AVG: Durch den Antrag auf Wiedereinsetzung gegen die Versäumung der mündlichen Verhandlung wird die Frist zur Anfechtung des infolge der Versäumung erlassenen
    Bescheides nicht verlängert. Ende der Anfechtungsfrist: die Berufungsfrist von zwei Wochen ab Zustellung (§ 63 Abs 5). Der Antrag geht bewusst nicht in die
    Rechnung ein; die Anfechtung ist genau dann rechtzeitig, wie `AVG.Berufung.berufungRechtzeitig` es für die Berufung ohne Antrag bestimmt.
    @key p72/abs2 -/
def anfechtungsfristEnde (k : Kalender) (zustellung : Tag) : Tag := fristEndeWochen k zustellung 2

/-- **Satz (Anfechtungsfrist wie die Berufungsfrist, ohne Verlängerung durch den Antrag):** Die Anfechtung bei der Behörde erster Instanz ist rechtzeitig genau dann,
    wenn die Übergabe nicht nach dem Ende der Anfechtungsfrist liegt (mit Postlauf nach § 33 Abs 3). -/
theorem anfechtung_wie_berufung (k : Kalender) (z u : Tag) :
    AustrianLawLean.AVG.Berufung.berufungRechtzeitig k (some z) none .erstinstanz u =
      some (rechtzeitigMitPostlauf (anfechtungsfristEnde k z) u) := by
  simp [AustrianLawLean.AVG.Berufung.berufungRechtzeitig, AustrianLawLean.AVG.Berufung.berufungsfristBeginn, anfechtungsfristEnde]

/-- Der Stand eines Wiedereinsetzungsantrags. -/
inductive Antragsstand where
  /-- Kein Antrag gestellt. -/
  | keinAntrag
  /-- Der Antrag ist anhängig. -/
  | anhaengig
  /-- Dem Antrag wurde stattgegeben. -/
  | bewilligt
  /-- Der Antrag wurde abgewiesen. -/
  | abgewiesen
  deriving DecidableEq, Repr

/-- Wie mit der Berufung umzugehen ist. -/
inductive Berufungsbehandlung where
  /-- § 72 Abs 3 ist nicht anzuwenden. -/
  | nichtAnwendbar
  /-- Auf die Erledigung der Berufung ist noch nicht einzugehen. -/
  | zurueckgestellt
  /-- Auf die Erledigung der Berufung ist einzugehen. -/
  | einzugehen
  /-- Der Text regelt es nicht (Antrag bewilligt). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 72 Abs 3 Satz 1 AVG: Hat eine Partei Wiedereinsetzung gegen die Versäumung der mündlichen Verhandlung beantragt und gegen den Bescheid Berufung eingelegt, so ist
    auf die Erledigung der Berufung erst einzugehen, wenn der Antrag auf Wiedereinsetzung abgewiesen worden ist.
    @key p72/abs3/satz1 -/
def berufungsbehandlung (berufungEingelegt : Bool) (stand : Antragsstand) : Berufungsbehandlung :=
  if !berufungEingelegt then .nichtAnwendbar
  else match stand with
    | .keinAntrag => .nichtAnwendbar
    | .anhaengig => .zurueckgestellt
    | .abgewiesen => .einzugehen
    | .bewilligt => .nichtGeregelt

/-- **Satz (Beispiele, alle Ausgänge):** Anhängiger Antrag: zurückgestellt; abgewiesen: einzugehen; bewilligt: nicht geregelt; ohne Berufung oder ohne Antrag: nicht anzuwenden. -/
theorem berufungsbehandlung_beispiele :
    berufungsbehandlung true .anhaengig = .zurueckgestellt ∧ berufungsbehandlung true .abgewiesen = .einzugehen ∧
    berufungsbehandlung true .bewilligt = .nichtGeregelt ∧ berufungsbehandlung true .keinAntrag = .nichtAnwendbar ∧
    berufungsbehandlung false .anhaengig = .nichtAnwendbar := by
  decide

/-- **Satz (Grenzfall Zustellungstag):** Bei Kenntnis am Tag der Zustellung selbst bleibt der Beginn bei der Kenntnis (strenge Lesart). -/
theorem beginnFrist_zustelltag : beginnFrist 20 (some 10) (some 20) = 20 ∧ beginnFrist 21 (some 10) (some 20) = 21 := by
  decide

/-- **Satz (Anfechtungsfrist, Beispiel):** Zustellung Montag, 7. 12. 2026: Ende Montag, 21. 12. 2026. -/
theorem anfechtungsfristEnde_beispiel :
    anfechtungsfristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 21 := by
  decide +kernel

/-- **Satz (innerhalb der drei Jahre zählt jeder Grund):** Auch Z 2, Z 3 oder Z 4 allein tragen die Wiederaufnahme von Amts wegen (Erlassung am 4. 12. 2026, Verfügung am 4. 12. 2029). -/
theorem vonAmtsWegen_jeder_grund :
    vonAmtsWegen kalender2026 .ohneVerschiebung true (tagNr 2026 12 4) (tagNr 2029 12 4) .nein .nein .ja .nein = .ja ∧
    vonAmtsWegen kalender2026 .ohneVerschiebung true (tagNr 2026 12 4) (tagNr 2029 12 4) .nein .nein .nein .ja = .ja ∧
    vonAmtsWegen kalender2026 .ohneVerschiebung true (tagNr 2026 12 4) (tagNr 2029 12 4) .nein .ja .nein .nein = .ja := by
  decide +kernel

end AustrianLawLean.AVG.WiederaufnahmeVerfahrens
