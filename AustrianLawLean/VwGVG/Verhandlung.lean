import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AVG.Ladung
import AustrianLawLean.VwGVG.BeschwerdeInhalt

/-!
# Ladung, Verhandlung, Zeugengebühren und Prüfungsumfang (§§ 23 bis 27 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 23 (`NOR40147936`), § 24 (`NOR40196848`), § 25 (`NOR40254642`), § 25a (`NOR40254648`), § 26 (`NOR40147939`), § 27 (`NOR40254643`).

Zitate:
* **§ 23 VwGVG:**
  * § 23: „Das Verwaltungsgericht ist berechtigt, auch Personen, die ihren Aufenthalt (Sitz) außerhalb des Sprengels des Verwaltungsgerichtes haben und deren Erscheinen nötig ist, vorzuladen.“
* **§ 24 VwGVG:**
  * § 24 Abs 1: „Das Verwaltungsgericht hat auf Antrag oder, wenn es dies für erforderlich hält, von Amts wegen eine öffentliche mündliche Verhandlung durchzuführen.“
  * § 24 Abs 2 Satz 1: „Die Verhandlung kann entfallen, wenn“
  * § 24 Abs 2 Z 1: „der das vorangegangene Verwaltungsverfahren einleitende Antrag der Partei oder die Beschwerde zurückzuweisen ist oder bereits auf Grund der Aktenlage feststeht, dass der mit Beschwerde angefochtene Bescheid aufzuheben oder die angefochtene Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt für rechtswidrig zu erklären ist oder“
  * § 24 Abs 2 Z 2: „die Säumnisbeschwerde zurückzuweisen oder abzuweisen ist;“
  * § 24 Abs 2 Z 3: „wenn die Rechtssache durch einen Rechtspfleger erledigt wird.“
  * § 24 Abs 3 Satz 1: „Der Beschwerdeführer hat die Durchführung einer Verhandlung in der Beschwerde oder im Vorlageantrag zu beantragen.“
  * § 24 Abs 3 Satz 2: „Den sonstigen Parteien ist Gelegenheit zu geben, binnen angemessener, zwei Wochen nicht übersteigender Frist einen Antrag auf Durchführung einer Verhandlung zu stellen.“
  * § 24 Abs 3 Satz 3: „Ein Antrag auf Durchführung einer Verhandlung kann nur mit Zustimmung der anderen Parteien zurückgezogen werden.“
  * § 24 Abs 4: „Soweit durch Bundes- oder Landesgesetz nicht anderes bestimmt ist, kann das Verwaltungsgericht ungeachtet eines Parteiantrags von einer Verhandlung absehen, wenn die Akten erkennen lassen, dass die mündliche Erörterung eine weitere Klärung der Rechtssache nicht erwarten lässt, und einem Entfall der Verhandlung weder Art. 6 Abs. 1 der Konvention zum Schutze der Menschenrechte und Grundfreiheiten noch Art. 47 der Charta der Grundrechte der Europäischen Union entgegenstehen.“
  * § 24 Abs 5 Satz 1: „Das Verwaltungsgericht kann von der Durchführung (Fortsetzung) einer Verhandlung absehen, wenn die Parteien ausdrücklich darauf verzichten.“
  * § 24 Abs 5 Satz 2: „Ein solcher Verzicht kann bis zum Beginn der (fortgesetzten) Verhandlung erklärt werden.“
* **§ 25 VwGVG:**
  * § 25 Abs 1: „Die Öffentlichkeit darf von der Verhandlung nur so weit ausgeschlossen werden, als dies aus Gründen der Sittlichkeit, der öffentlichen Ordnung oder der nationalen Sicherheit, der Wahrung von Geschäfts- und Betriebsgeheimnissen sowie im Interesse des Schutzes Jugendlicher oder des Privatlebens einer Partei, eines Opfers, eines Zeugen oder eines Dritten geboten ist.“
  * § 25 Abs 2: „Der Ausschluss der Öffentlichkeit erfolgt durch verfahrensleitenden Beschluss entweder von Amts wegen oder auf Antrag einer Partei oder eines Zeugen.“
  * § 25 Abs 3: „Unmittelbar nach der Verkündung des Beschlusses gemäß Abs. 2 haben sich alle Zuhörer zu entfernen, doch können die Parteien verlangen, dass je drei Personen ihres Vertrauens die Teilnahme an der Verhandlung gestattet wird.“
  * § 25 Abs 4: „Wenn die Öffentlichkeit von einer Verhandlung ausgeschlossen wurde, ist es so weit untersagt, daraus Umstände weiterzuverbreiten, als dies aus den in Abs. 1 angeführten Gründen geboten ist.“
  * § 25 Abs 5 Satz 1: „Der Verhandlungsleiter eröffnet und leitet die Verhandlung und handhabt die Sitzungspolizei.“
  * § 25 Abs 5 Satz 2: „Der Verhandlungsleiter hat von Amts wegen für die vollständige Erörterung der Rechtssache zu sorgen.“
  * § 25 Abs 5 Satz 3: „Ist durch Bundes- oder Landesgesetz bestimmt, dass das Verwaltungsgericht durch den Senat entscheidet, sind auch die sonstigen Mitglieder des Senates befugt, Fragen zu stellen.“
  * § 25 Abs 5 Satz 4: „Über Einwendungen gegen Anordnungen, die das Verfahren betreffen, sowie über Anträge, die im Laufe des Verfahrens gestellt werden, entscheidet das Verwaltungsgericht durch verfahrensleitenden Beschluss.“
  * § 25 Abs 6: „In der Verhandlung sind die zur Entscheidung der Rechtssache erforderlichen Beweise aufzunehmen.“
  * § 25 Abs 6a Satz 1: „Eine Verlesung von Aktenstücken kann unterbleiben, wenn diese Aktenstücke von der Partei, die die Verlesung verlangt, selbst stammen oder wenn es sich um Aktenstücke handelt, die der die Verlesung begehrenden Partei nachweislich zugestellt wurden.“
  * § 25 Abs 6c: „Niederschriften bedürfen nicht der Unterschrift der Zeugen.“
  * § 25 Abs 7 Satz 1: „Das Erkenntnis kann nur von denjenigen Mitgliedern des Verwaltungsgerichtes gefällt werden, die an der Verhandlung teilgenommen haben.“
  * § 25 Abs 7 Satz 2: „Ändert sich die Zusammensetzung des Senates oder wurde die Rechtssache einem anderen Richter zugewiesen, ist die Verhandlung zu wiederholen.“
  * § 25 Abs 7 Satz 3: „Bei Fällung des Erkenntnisses ist nur auf das Rücksicht zu nehmen, was in dieser Verhandlung vorgekommen ist.“
  * § 25 Abs 8: „Die Beratung und Abstimmung der Senate ist nicht öffentlich.“
* **§ 25a VwGVG:**
  * § 25a Abs 1: „Soweit durch Bundes- oder Landesgesetz nicht anderes bestimmt ist und weder Art. 6 Abs. 1 der Konvention zum Schutze der Menschenrechte und Grundfreiheiten noch Art. 47 der Charta der Grundrechte der Europäischen Union dem entgegenstehen, kann das Verwaltungsgericht die Verhandlung, allenfalls auch nur teilweise, unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung durchführen, es sei denn, das persönliche Erscheinen aller beizuziehenden Personen vor dem Verwaltungsgericht ist unter Berücksichtigung der Verfahrensökonomie zweckmäßiger oder aus besonderen Gründen erforderlich.“
  * § 25a Abs 2: „Eine Vertretung gemäß § 10 AVG bei einer Teilnahme unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung ist nur zulässig, wenn nicht ausdrücklich die Teilnahme der Beteiligten oder ihrer gesetzlichen Vertreter selbst verlangt wird.“
  * § 25a Abs 3 Satz 1: „In der Ladung ist anzugeben, ob die beizuziehende Person persönlich zu erscheinen hat oder ob sie unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung teilzunehmen hat oder teilnehmen kann; es kann der beizuziehenden Person darin auch freigestellt werden, in welcher Form sie teilnimmt.“
  * § 25a Abs 3 Satz 2: „Soll einem Beteiligten eine Teilnahme nur unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung möglich sein, so hat ihm das Verwaltungsgericht gleichzeitig eine angemessene Frist zu setzen, innerhalb derer der Beteiligte dagegen Widerspruch erheben kann; wird ein solcher Widerspruch rechtzeitig erhoben, kann der Beteiligte auch persönlich erscheinen.“
  * § 25a Abs 3 Satz 3: „Die Ladung hat die erforderlichen Angaben zur Teilnahme an der Verhandlung unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung und die Angabe, ob die geladene Person selbst teilzunehmen hat oder ob die Entsendung eines Vertreters genügt und welche Folgen an ein Ausbleiben geknüpft sind, zu enthalten.“
  * § 25a Abs 4: „Niederschriften über Verhandlungen unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung bedürfen nur der Unterschrift des Verhandlungsleiters und der persönlich erschienenen Parteien.“
* **§ 26 VwGVG:**
  * § 26 Abs 1 Satz 1: „Zeugen, die im Verfahren vor dem Verwaltungsgericht zu Beweiszwecken vernommen werden oder deren Vernehmung ohne ihr Verschulden unterbleibt, haben Anspruch auf Gebühren nach § 2 Abs. 3 und den §§ 3 bis 18 des Gebührenanspruchsgesetzes – GebAG, BGBl. Nr. 136/1975.“
  * § 26 Abs 1 Satz 2: „Die Gebühr ist gemäß § 19 GebAG beim Verwaltungsgericht geltend zu machen.“
  * § 26 Abs 2 Satz 1: „Für die Bestimmung der Gebühr gilt § 20 GebAG mit folgenden Maßgaben:“
  * § 26 Abs 2 Z 1 Satz 1: „Die Gebühr ist vorläufig zu berechnen.“
  * § 26 Abs 2 Z 1 Satz 2: „Vor der Gebührenberechnung kann der Zeuge aufgefordert werden, sich über Umstände, die für die Gebührenberechnung bedeutsam sind, zu äußern und, unter Setzung einer bestimmten Frist, noch fehlende Bestätigungen vorzulegen.“
  * § 26 Abs 2 Z 1 Satz 3: „Die Gebührenbeträge sind auf volle 10 Cent aufzurunden.“
  * § 26 Abs 2 Z 2 Satz 1: „Die vorläufig berechnete Gebühr ist dem Zeugen schriftlich oder mündlich bekanntzugeben.“
  * § 26 Abs 2 Z 2 Satz 2: „Dieser kann binnen zwei Wochen nach Bekanntgabe der Gebühr schriftlich oder mündlich die Gebührenbestimmung durch das Verwaltungsgericht beantragen.“
  * § 26 Abs 2 Z 2 Satz 3: „Wenn der Zeuge keinen Antrag auf Gebührenbestimmung stellt oder diesen zurückzieht, gilt die bekanntgegebene Gebühr als bestimmt.“
  * § 26 Abs 2 Z 2 Satz 4: „Das Verwaltungsgericht kann die Gebühr jedoch von Amts wegen anders bestimmen.“
  * § 26 Abs 2 Z 2 Satz 5: „Nach Ablauf von drei Jahren nach Bekanntgabe der Gebühr ist eine amtswegige Gebührenbestimmung nicht mehr zulässig.“
  * § 26 Abs 2 Z 3 Satz 1: „Der Zeuge kann die Gebührenbestimmung durch das Verwaltungsgericht auch beantragen, wenn ihm innerhalb von acht Wochen nach Geltendmachung keine Gebühr bekanntgegeben wird.“
  * § 26 Abs 2 Z 3 Satz 2: „Zieht er den Antrag auf Gebührenbestimmung zurück, so erlischt der Gebührenanspruch.“
  * § 26 Abs 3 Satz 1: „Die Gebühr ist dem Zeugen kostenfrei zu zahlen.“
  * § 26 Abs 3 Satz 2: „Bestimmt das Verwaltungsgericht eine höhere Gebühr, als dem Zeugen gezahlt wurde, so ist der Mehrbetrag dem Zeugen kostenfrei nachzuzahlen.“
  * § 26 Abs 3 Satz 3: „Bestimmt das Verwaltungsgericht eine niedrigere Gebühr oder übersteigt der dem Zeugen gezahlte Vorschuss die von ihm bestimmte Gebühr, so ist der Zeuge zur Rückzahlung des zu viel gezahlten Betrages zu verpflichten.“
  * § 26 Abs 4: „Die den Zeugen zustehenden Gebühren sind von jenem Rechtsträger zu tragen, in dessen Namen das Verwaltungsgericht in der Angelegenheit gehandelt hat.“
  * § 26 Abs 5: „Die Abs. 1 bis 4 gelten auch für Beteiligte.“
* **§ 27 VwGVG:**
  * § 27: „Soweit das Verwaltungsgericht nicht Rechtswidrigkeit wegen Unzuständigkeit der Behörde gegeben findet, hat es den angefochtenen Bescheid und die angefochtene Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt auf Grund der Beschwerde (§ 9 Abs. 1 Z 3 und 4) zu überprüfen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 23 (0 Treffer), § 24 (0), § 25 (1 Treffer), § 25a (0), § 26 (0),
§ 27 (0). Nicht abgefragt: VwGH und VfGH. Gerade zur Verhandlung (§ 24) ist die VwGH-Rechtsprechung maßgeblich; sie ist hier nicht
abgefragt, das Modell stützt sich auf den Wortlaut.
* § 25, OGH **RS0131422** (`ECLI:AT:OGH0002:2017:RS0131422`, 6Ob22/17d; 2017-03-01): »Aus dem Umstand, dass § 25 Abs 6a VwGVG über die
  Möglichkeit einer Videokonferenz erst am 1.1.2017 in Kraft trat, kann nicht der (Umkehr-)Schluss gezogen werden, dass die
  Durchführung einer Videokonferenz vor diesem Zeitpunkt einen Verfahrensmangel darstellte.« Einordnung: Der Rechtssatz betrifft die
  frühere Fassung des § 25 Abs 6a, die die Videokonferenz regelte; diese Regelung steht heute in § 25a, und § 25 Abs 6a handelt von der
  Verlesung von Aktenstücken. Er sagt nichts zum geltenden Wortlaut. Das Modell zieht denselben Umkehrschluss nicht: § 25a sagt nichts
  über Verhandlungen vor seinem Inkrafttreten, und das Modell macht dazu keine Aussage.

## Spannungen

**Wortlautfragen, die das Modell nicht entscheidet:**
* **„Die Parteien“ in § 24 Abs 5 Satz 1:** Ob alle Parteien verzichten müssen oder die Parteien des Antrags, sagt der Wortlaut nicht. Das
  Modell verlangt den Verzicht aller Parteien (nicht leere Liste) und beweist die Grenzfälle (`verzicht_aller_beispiele`).
* **„Bis zum Beginn“ in § 24 Abs 5 Satz 2:** Das Modell rechnet in Tagen; am Tag des Beginns ist der Verzicht noch rechtzeitig. Die
  Uhrzeit ist nicht modelliert.
* **Verspäteter Antrag auf Gebührenbestimmung (§ 26 Abs 2 Z 2):** Der Antrag ist „binnen zwei Wochen“ zu stellen; was bei Verspätung
  gilt, sagt § 26 nicht. Das Modell führt den Ausgang `verspaeteterAntrag` ohne Rechtsfolge.
* **Verhältnis des § 24 Abs 2 zu Abs 4:** Beide nennen Fälle, in denen die Verhandlung unterbleiben kann; Abs 4 gilt ausdrücklich
  „ungeachtet eines Parteiantrags“. Das Modell führt alle Entfallgründe als Kleene-`oder`.
* **„Kann entfallen“ (§ 24 Abs 2):** Der Wortlaut räumt Ermessen ein; das Modell sagt `darfEntfallen`, nicht „entfällt“.

## Befunde

* **Ladung (`ladung_beispiele`):** Anders als nach § 19 Abs 1 AVG ist die Ladung auch außerhalb des Sprengels berechtigt; der Ort der
  Person ändert nichts (`sprengel_unerheblich`).
* **Verhandlung (`verhandlung_beispiele`, `verhandlung_monoton`):** Auf Antrag oder wenn das Verwaltungsgericht sie für erforderlich
  hält, ist eine Verhandlung durchzuführen, es sei denn, einer der Entfallgründe der Abs 2, 4 oder 5 steht fest. Ohne Antrag und ohne
  Erforderlichkeit besteht keine Pflicht; beides führt zu `darfUnterbleiben`. Feststehendes schlägt Offenes.
* **Antrag (`antrag_gilt_beispiele`, `antragsfrist_grenze`):** Der Beschwerdeführer beantragt in Beschwerde oder Vorlageantrag, andere
  Parteien binnen angemessener Frist von höchstens zwei Wochen; zurückgezogen werden kann nur mit Zustimmung der anderen Parteien.
* **Öffentlichkeit (`ausschluss_beispiele`, `vertrauenspersonen_beispiele`):** Der Ausschluss braucht einen der sechs genannten
  Gründe; je Partei dürfen drei Vertrauenspersonen bleiben (3 ja, 4 nein).
* **Unmittelbarkeit (`wiederholen_beispiele`):** Ändert sich der Senat oder der Richter, ist die Verhandlung zu wiederholen.
* **Unterschriften (`unterschrift_beispiele`):** Zeugen unterschreiben die Niederschrift nie; bei der Videoverhandlung nur der
  Verhandlungsleiter und die persönlich erschienenen Parteien.
* **Zeugengebühr (`aufrunden_beispiele`, `aufrunden_minimal`, `zahlung_beispiele`, `gebuehr_antrag_beispiele`):** Auf volle 10 Cent
  aufgerundet (kleinstes Vielfaches von 10, das nicht unter dem Betrag liegt); Nachzahlung oder Rückzahlung nach der Differenz; der
  Antrag binnen zwei Wochen, die amtswegige Änderung binnen drei Jahren, der Antrag ohne Bekanntgabe nach acht Wochen.
* **Prüfungsumfang (`pruefungsumfang_beispiele`, `pruefungsumfang_monoton_exakt`):** Die Beschwerdepunkte, es sei denn, das
  Verwaltungsgericht findet Rechtswidrigkeit wegen Unzuständigkeit der Behörde.

**Annahmen:** Wertungen (Erforderlichkeit, Aktenlage, Art 6 EMRK und Art 47 GRC, Sittlichkeit usw., „angemessen“, „zweckmäßiger“,
Unzuständigkeit) entscheidet der Aufrufer. Beträge sind in Cent, Tage sind Tageszahlen (`AVG/Fristen.lean`); der Betrag der Gebühr
nach dem GebAG ist nicht Teil des Moduls.

## Nicht modelliert

* Die Gebührensätze und Anspruchsvoraussetzungen des GebAG (§ 26 Abs 1 verweist auf § 2 Abs 3 und §§ 3 bis 18 GebAG), die Pflicht des
  Zeugen, sich zu äußern, und die Aufforderung dazu, die Art der Bekanntgabe (schriftlich oder mündlich).
* Die Leitung der Verhandlung, Sitzungspolizei und das Fragerecht der Senatsmitglieder (§ 25 Abs 5), die Aufnahme der Beweise (Abs 6).
* @nicht-modelliert p25/abs5/satz1: Leitung der Verhandlung und Sitzungspolizei durch den Verhandlungsleiter: Organisationsnorm ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert p25/abs5/satz2: Pflicht des Verhandlungsleiters zur vollständigen Erörterung der Rechtssache: unbestimmter Auftrag ohne prüfbare Voraussetzung.
* @nicht-modelliert p25/abs5/satz3: Fragerecht der sonstigen Senatsmitglieder: Befugnis ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert p25/abs5/satz4: Entscheidung über Einwendungen und Anträge durch verfahrensleitenden Beschluss: Zuständigkeit ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert p25/abs6: Aufnahme der zur Entscheidung erforderlichen Beweise: Pflicht ohne eigene Voraussetzung; die Beweisregeln stehen im AVG (siehe AVG/Beweise.lean).
* @nicht-modelliert p25/abs6a/satz2: Aufhebungsvermerk des RIS („Abs. 6b aufgehoben“), kein Norminhalt.
* @nicht-modelliert p26/abs1/satz2: Geltendmachung der Gebühr beim Verwaltungsgericht nach § 19 GebAG: Zuständigkeitsverweis ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert p26/abs2/satz1: Verweis auf § 20 GebAG mit Maßgaben, die in Z 1 bis 3 stehen und dort einzeln zugeordnet sind.
* @nicht-modelliert p26/abs2/z1/satz1: Vorläufige Berechnung der Gebühr nach dem GebAG: Vorgang, der Betrag stammt aus dem GebAG (nicht Teil des Moduls).
* @nicht-modelliert p26/abs2/z1/satz2: Aufforderung an den Zeugen, sich zu äußern und Bestätigungen innerhalb einer bestimmten Frist vorzulegen: Fristsetzung im Ermessen des Gerichts, keine Zahl im Gesetz.
* @nicht-modelliert p26/abs2/z2/satz1: Bekanntgabe der vorläufig berechneten Gebühr schriftlich oder mündlich: Form der Mitteilung, keine Frist oder Zahl.
* @nicht-modelliert p26/abs4: Tragung der Zeugengebühren durch den Rechtsträger, in dessen Namen das Verwaltungsgericht gehandelt hat: Zuordnung ohne Betrag oder Frist.

## Mutationstest

`tools/mutiere.py`, 16. Dezember 2026: 164 Mutanten, 160 gültig (4 ungültig), 157 getötet, 3 überlebt. Die drei Überlebenden vertauschen Operanden der kommutativen Kleene-Verknüpfung (`ausschlussZulaessig`: `oder` in der Faltung, `weiterverbreitungVerboten`: `und`, `videoverhandlungMoeglich`: Operanden eines `und`); sie sind gleichwertig. `sprengel_unerheblich`, `ladung_beispiele` und `antragsfrist_grenze` brechen keinen Mutanten: `ladungBerechtigt` ignoriert den Sprengel mit Absicht (die Unerheblichkeit ist der Satz), `antragsfristGeeignet` ist eine Abkürzung für `BeschwerdeInhalt.aeusserungsfristGeeignet`; beide haben keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23–27 VwGVG (Verhandlung, Öffentlichkeit, Gebühren, Prüfungsumfang) | `sprengel_unerheblich`, `verhandlung_monoton`, `verzicht_frist_grenze`, `aufrunden_vielfaches_nicht_kleiner`, `pruefungsumfang_monoton_exakt`

namespace AustrianLawLean.VwGVG.Verhandlung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt flach_monoton_exakt exakt_wertung)

/-! ## Ladung (§ 23) -/

/-- § 23 VwGVG: Das Verwaltungsgericht ist berechtigt, auch Personen, die ihren Aufenthalt (Sitz) außerhalb des Sprengels des
    Verwaltungsgerichtes haben und deren Erscheinen nötig ist, vorzuladen. Die Berechtigung hängt daher nur davon ab, ob das Erscheinen
    nötig ist (Wertung); der Ort der Person ist unerheblich (`sprengel_unerheblich`), anders als im AVG
    (`AVG.Ladung.ladungsberechtigt`: im Amtsbereich).
    @key p23/t1 -/
def ladungBerechtigt (_aufenthaltAusserhalbSprengel : Bool) (erscheinenNoetig : Wertung) : Wertung := erscheinenNoetig

/-- Befund (§ 23): Der Aufenthalt außerhalb des Sprengels ändert nichts. -/
theorem sprengel_unerheblich (a b : Bool) (w : Wertung) : ladungBerechtigt a w = ladungBerechtigt b w := rfl

/-- Befund (§ 23 gegen § 19 Abs 1 AVG): Außerhalb des Amtsbereichs ist die Ladung nach dem AVG nicht berechtigt, nach § 23 VwGVG schon. -/
theorem ladung_beispiele :
    ladungBerechtigt true .ja = .ja ∧ ladungBerechtigt true .nein = .nein ∧ ladungBerechtigt false .offen = .offen ∧
    AVG.Ladung.ladungsberechtigt false .ja = .nein := by
  decide

/-! ## Verhandlung (§ 24) -/

/-- Die Partei, die einen Antrag auf Verhandlung stellt. -/
inductive Antragsteller where
  /-- Der Beschwerdeführer: in der Beschwerde oder im Vorlageantrag (Abs 3 Satz 1). -/
  | beschwerdefuehrer
  /-- Eine sonstige Partei: binnen angemessener Frist (Abs 3 Satz 2). -/
  | sonstigePartei
  deriving DecidableEq, Repr

/-- § 24 Abs 3 Satz 1 und 2 VwGVG: Der Antrag gilt, wenn der Beschwerdeführer ihn in der Beschwerde oder im Vorlageantrag
    (`inBeschwerdeOderVorlageantrag`) stellt, eine sonstige Partei innerhalb der ihr gesetzten Frist (`innerhalbFrist`).
    @key p24/abs3/satz1
    @key p24/abs3/satz2 -/
def antragGilt (wer : Antragsteller) (inBeschwerdeOderVorlageantrag innerhalbFrist : Bool) : Bool :=
  match wer with
  | .beschwerdefuehrer => inBeschwerdeOderVorlageantrag
  | .sonstigePartei => innerhalbFrist

/-- Die Frist für sonstige Parteien: angemessen und höchstens zwei Wochen (14 Tage), wie in § 10; siehe
    `BeschwerdeInhalt.aeusserungsfristGeeignet`. -/
abbrev antragsfristGeeignet : Nat → Wertung → Wertung := BeschwerdeInhalt.aeusserungsfristGeeignet

/-- § 24 Abs 3 Satz 3 VwGVG: Ein Antrag auf Verhandlung kann nur mit Zustimmung der anderen Parteien zurückgezogen werden.
    @key p24/abs3/satz3 -/
def ruecknahmeMoeglich (zustimmungAllerAnderenParteien : Bool) : Bool := zustimmungAllerAnderenParteien

/-- Beispiele (Abs 3): Beschwerdeführer: Antrag in Beschwerde/Vorlageantrag; sonstige Partei: binnen Frist; Rücknahme nur mit
    Zustimmung. -/
theorem antrag_gilt_beispiele :
    antragGilt .beschwerdefuehrer true false = true ∧ antragGilt .beschwerdefuehrer false true = false ∧
    antragGilt .sonstigePartei false true = true ∧ antragGilt .sonstigePartei true false = false ∧
    ruecknahmeMoeglich false = false ∧ ruecknahmeMoeglich true = true := by
  decide

/-- Befund (Abs 3 Satz 2, beidseitige Grenzfälle): 14 Tage ja, 15 Tage nein. -/
theorem antragsfrist_grenze :
    antragsfristGeeignet 14 .ja = .ja ∧ antragsfristGeeignet 15 .ja = .nein := by
  decide

/-- Die Tatsachen und Wertungen des § 24. Keine Voreinstellung. -/
structure Lage where
  /-- Ein Antrag auf Verhandlung gilt (`antragGilt`). -/
  antrag : Bool
  /-- Das Verwaltungsgericht hält die Verhandlung für erforderlich (Abs 1, Wertung). -/
  erforderlich : Wertung
  /-- Abs 2 Z 1: Der Antrag oder die Beschwerde ist zurückzuweisen oder es steht auf Grund der Aktenlage fest, dass der Bescheid
      aufzuheben oder die Zwangsgewalt für rechtswidrig zu erklären ist (Wertung). -/
  z1 : Wertung
  /-- Abs 2 Z 2: Die Säumnisbeschwerde ist zurückzuweisen oder abzuweisen (Wertung). -/
  z2 : Wertung
  /-- Abs 2 Z 3: Die Rechtssache wird durch einen Rechtspfleger erledigt. -/
  rechtspfleger : Bool
  /-- Abs 4: Die Akten lassen erkennen, dass die mündliche Erörterung eine weitere Klärung nicht erwarten lässt (Wertung). -/
  klaerungNichtZuErwarten : Wertung
  /-- Abs 4: Art 6 Abs 1 EMRK oder Art 47 GRC stehen dem Entfall der Verhandlung entgegen (Wertung). -/
  konventionEntgegen : Wertung
  /-- Abs 5: Alle Parteien haben ausdrücklich auf die Verhandlung verzichtet (rechtzeitig). -/
  verzicht : Bool

/-- § 24 Abs 1 VwGVG: Es besteht die Pflicht zu einer öffentlichen mündlichen Verhandlung, wenn ein Antrag gilt oder das Verwaltungsgericht sie
    für erforderlich hält (Kleene-`oder`).
    @key p24/abs1 -/
def pflicht (l : Lage) : Wertung := Wertung.oder (Wertung.ofBool l.antrag) l.erforderlich

/-- § 24 Abs 2, 4 und 5 VwGVG: Die Verhandlung kann entfallen, wenn Z 1, Z 2 oder Z 3 vorliegen (Abs 2), wenn die Akten keine weitere
    Klärung erwarten lassen und die Konvention nicht entgegensteht (Abs 4) oder wenn die Parteien verzichten (Abs 5).
    @key p24/abs2/satz1
    @key p24/abs2/z1
    @key p24/abs2/z2
    @key p24/abs2/z3
    @key p24/abs4
    @key p24/abs5/satz1 -/
def entfall (l : Lage) : Wertung :=
  Wertung.oder (Wertung.oder l.z1 l.z2)
    (Wertung.oder (Wertung.ofBool l.rechtspfleger)
      (Wertung.oder (Wertung.und l.klaerungNichtZuErwarten (Wertung.nicht l.konventionEntgegen)) (Wertung.ofBool l.verzicht)))

/-- Der Ausgang der Prüfung nach § 24. -/
inductive Verhandlungspflicht where
  /-- Eine Verhandlung ist durchzuführen. -/
  | durchzufuehren
  /-- Die Verhandlung darf unterbleiben: Es besteht keine Pflicht (kein Antrag, nicht für erforderlich gehalten) oder ein
      Entfallgrund steht fest („kann entfallen“, Ermessen). -/
  | darfUnterbleiben
  /-- Pflicht oder Entfallgrund sind nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Verhandlungspflicht := Verfeinerbar.flach Verhandlungspflicht.offen

/-- Die Verknüpfung von Pflicht (Abs 1) und Entfall (Abs 2, 4, 5): Ohne Pflicht oder mit feststehendem Entfallgrund darf die Verhandlung
    unterbleiben; sie ist durchzuführen, wenn die Pflicht feststeht und der Entfall ausgeschlossen ist; sonst bleibt es offen. -/
def ergebnis (p e : Wertung) : Verhandlungspflicht :=
  match p, e with
  | .nein, _ => .darfUnterbleiben
  | _, .ja => .darfUnterbleiben
  | .ja, .nein => .durchzufuehren
  | _, _ => .offen

/-- § 24 VwGVG: Ob eine Verhandlung durchzuführen ist oder entfallen darf. Feststehendes schlägt Offenes: ohne Antrag und ohne
    Erforderlichkeit besteht keine Pflicht, ein feststehender Entfallgrund erlaubt den Entfall, auch wenn die Pflicht offen ist
    (der Ausgang unterscheidet beides nicht, damit er monoton ist: bei offener Pflicht und feststehendem Entfallgrund wäre sonst
    „keine Pflicht“ gegen „darf entfallen“ offen). -/
def verhandlung (l : Lage) : Verhandlungspflicht := ergebnis (pflicht l) (entfall l)

/-- Beispiel: Ein Antrag liegt vor, sonst nichts spricht für den Entfall (ausdrücklich gesetzte Annahmen). -/
def musterMitAntrag : Lage where
  antrag := true
  erforderlich := .nein
  z1 := .nein
  z2 := .nein
  rechtspfleger := false
  klaerungNichtZuErwarten := .nein
  konventionEntgegen := .nein
  verzicht := false

/-- Beispiele (alle Ausgänge und die Grenzfälle der Entfallgründe): Mit Antrag durchzuführen; ohne Antrag und ohne Erforderlichkeit
    darf sie unterbleiben (keine Pflicht); Z 1 oder Z 2 oder Rechtspfleger oder Verzicht lassen die Verhandlung entfallen; Abs 4 nur, wenn die Konvention nicht
    entgegensteht; offen, wenn die Pflicht feststeht, aber ein Entfallgrund offen ist. -/
theorem verhandlung_beispiele :
    verhandlung musterMitAntrag = .durchzufuehren ∧
    verhandlung { musterMitAntrag with antrag := false } = .darfUnterbleiben ∧
    verhandlung { musterMitAntrag with antrag := false, erforderlich := .ja } = .durchzufuehren ∧
    verhandlung { musterMitAntrag with z1 := .ja } = .darfUnterbleiben ∧
    verhandlung { musterMitAntrag with z2 := .ja } = .darfUnterbleiben ∧
    verhandlung { musterMitAntrag with rechtspfleger := true } = .darfUnterbleiben ∧
    verhandlung { musterMitAntrag with verzicht := true } = .darfUnterbleiben ∧
    verhandlung { musterMitAntrag with klaerungNichtZuErwarten := .ja } = .darfUnterbleiben ∧
    verhandlung { musterMitAntrag with klaerungNichtZuErwarten := .ja, konventionEntgegen := .ja } = .durchzufuehren ∧
    verhandlung { musterMitAntrag with z1 := .offen } = .offen ∧
    verhandlung { musterMitAntrag with antrag := false, erforderlich := .offen } = .offen ∧
    verhandlung { musterMitAntrag with antrag := false, erforderlich := .nein, z1 := .offen } = .darfUnterbleiben := by
  decide

/-- **Satz (Monotonie des Kerns):** Wer Pflicht oder Entfall entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem ergebnis_monoton {p p' e e' : Wertung} (hp : Wertung.Verfeinert p p') (he : Wertung.Verfeinert e e') :
    ergebnis p e = .offen ∨ ergebnis p e = ergebnis p' e' := by
  have hp' : p = .offen ∨ p = p' := hp
  have he' : e = .offen ∨ e = e' := he
  clear hp he
  cases p <;> cases p' <;> cases e <;> cases e' <;> simp_all [ergebnis]

/-- **Satz (Monotonie):** Werden die Wertungen der Lage entschieden (bei gleichen Tatsachen), bleibt jedes entschiedene Ergebnis
    gleich. -/
theorem verhandlung_monoton (l l' : Lage) (h1 : l.antrag = l'.antrag) (h2 : l.rechtspfleger = l'.rechtspfleger)
    (h3 : l.verzicht = l'.verzicht) (he : Wertung.Verfeinert l.erforderlich l'.erforderlich)
    (hz1 : Wertung.Verfeinert l.z1 l'.z1) (hz2 : Wertung.Verfeinert l.z2 l'.z2)
    (hk : Wertung.Verfeinert l.klaerungNichtZuErwarten l'.klaerungNichtZuErwarten)
    (hc : Wertung.Verfeinert l.konventionEntgegen l'.konventionEntgegen) :
    verhandlung l = .offen ∨ verhandlung l = verhandlung l' := by
  apply ergebnis_monoton
  · exact Wertung.oder_mono (by rw [h1]; exact Wertung.verfeinert_refl _) he
  · exact Wertung.oder_mono (Wertung.oder_mono hz1 hz2)
      (Wertung.oder_mono (by rw [h2]; exact Wertung.verfeinert_refl _)
        (Wertung.oder_mono (Wertung.und_mono hk (Wertung.nicht_mono hc)) (by rw [h3]; exact Wertung.verfeinert_refl _)))

/-- § 24 Abs 5 Satz 1 VwGVG: Die Parteien haben ausdrücklich verzichtet, wenn es Parteien gibt und alle verzichtet haben (Lesart, siehe
    Spannungen). -/
def verzichtAller (verzichte : List Bool) : Bool := !verzichte.isEmpty && verzichte.all id

/-- Beispiele (Abs 5, Grenzfälle): Alle verzichten: ja; eine Partei nicht: nein; keine Partei: nein. -/
theorem verzicht_aller_beispiele :
    verzichtAller [true, true] = true ∧ verzichtAller [true, false] = false ∧ verzichtAller [] = false := by
  decide

/-- § 24 Abs 5 Satz 2 VwGVG: Der Verzicht kann bis zum Beginn der (fortgesetzten) Verhandlung erklärt werden; am Tag des Beginns ist
    er noch rechtzeitig (die Uhrzeit ist nicht modelliert).
    @key p24/abs5/satz2 -/
def verzichtRechtzeitig (erklaert beginn : Tag) : Bool := decide (erklaert ≤ beginn)

/-- Befund (Abs 5 Satz 2, beidseitige Grenzfälle). -/
theorem verzicht_frist_grenze :
    verzichtRechtzeitig 100 100 = true ∧ verzichtRechtzeitig 101 100 = false := by decide

/-! ## Öffentlichkeit und Beweisaufnahme (§ 25) -/

/-- Die Gründe, aus denen die Öffentlichkeit ausgeschlossen werden darf (Abs 1). -/
inductive Ausschlussgrund where
  /-- Sittlichkeit. -/
  | sittlichkeit
  /-- Öffentliche Ordnung. -/
  | oeffentlicheOrdnung
  /-- Nationale Sicherheit. -/
  | nationaleSicherheit
  /-- Wahrung von Geschäfts- und Betriebsgeheimnissen. -/
  | geheimnisse
  /-- Schutz Jugendlicher. -/
  | jugendschutz
  /-- Schutz des Privatlebens einer Partei, eines Opfers, eines Zeugen oder eines Dritten. -/
  | privatleben
  deriving DecidableEq, Repr

/-- Alle Gründe des Abs 1. -/
def alleGruende : List Ausschlussgrund :=
  [.sittlichkeit, .oeffentlicheOrdnung, .nationaleSicherheit, .geheimnisse, .jugendschutz, .privatleben]

/-- Vollständigkeit der Aufzählung: Jeder der sechs Gründe kommt vor, und es gibt keine Doppelten (sechs Einträge). -/
theorem alle_gruende_vollstaendig :
    alleGruende.length = 6 ∧ Ausschlussgrund.sittlichkeit ∈ alleGruende ∧ Ausschlussgrund.oeffentlicheOrdnung ∈ alleGruende ∧
    Ausschlussgrund.nationaleSicherheit ∈ alleGruende ∧ Ausschlussgrund.geheimnisse ∈ alleGruende ∧
    Ausschlussgrund.jugendschutz ∈ alleGruende ∧ Ausschlussgrund.privatleben ∈ alleGruende := by
  decide

/-- § 25 Abs 1 VwGVG: Die Öffentlichkeit darf nur so weit ausgeschlossen werden, als dies aus einem der genannten Gründe geboten ist.
    `geboten g` ist die Wertung, ob der Grund `g` den Ausschluss gebietet; ein anderer Grund kommt nicht in Betracht. Eines genügt
    (Kleene-`oder`).
    @key p25/abs1 -/
def ausschlussZulaessig (geboten : Ausschlussgrund → Wertung) : Wertung :=
  alleGruende.foldl (fun acc g => Wertung.oder acc (geboten g)) .nein

/-- Beispiele (Abs 1): Kein Grund geboten: nicht zulässig; ein Grund geboten: zulässig; ein Grund offen, keiner geboten: offen; ein
    Grund geboten und ein anderer offen: zulässig. -/
theorem ausschluss_beispiele :
    ausschlussZulaessig (fun _ => .nein) = .nein ∧
    ausschlussZulaessig (fun g => if g = .privatleben then .ja else .nein) = .ja ∧
    ausschlussZulaessig (fun g => if g = .jugendschutz then .offen else .nein) = .offen ∧
    ausschlussZulaessig (fun g => if g = .jugendschutz then .offen else if g = .sittlichkeit then .ja else .nein) = .ja := by
  decide

/-- Wer den Ausschluss der Öffentlichkeit anregen kann. -/
inductive Anreger where
  /-- Von Amts wegen. -/
  | vonAmtsWegen
  /-- Eine Partei. -/
  | partei
  /-- Ein Zeuge. -/
  | zeuge
  /-- Eine andere Person (etwa ein Dritter oder ein Opfer, das nicht Partei ist). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 25 Abs 2 VwGVG: Der Ausschluss erfolgt durch verfahrensleitenden Beschluss entweder von Amts wegen oder auf Antrag einer Partei
    oder eines Zeugen (`some true`); für andere Personen sagt der Absatz nichts (`none`).
    @key p25/abs2 -/
def antragErmoeglicht : Anreger → Option Bool
  | .sonstige => none
  | _ => some true

/-- Befund (Abs 2). -/
theorem antrag_ermoeglicht_beispiele :
    antragErmoeglicht .vonAmtsWegen = some true ∧ antragErmoeglicht .partei = some true ∧ antragErmoeglicht .zeuge = some true ∧
    antragErmoeglicht .sonstige = none := by
  decide

/-- § 25 Abs 3 VwGVG: Nach der Verkündung des Beschlusses haben sich alle Zuhörer zu entfernen, doch können die Parteien verlangen, dass
    je drei Personen ihres Vertrauens die Teilnahme gestattet wird: Für jede Partei höchstens drei (`verlangt` Personen).
    @key p25/abs3 -/
def vertrauenspersonenGestattet (verlangt : Nat) : Nat := min verlangt 3

/-- Befund (Abs 3, beidseitige Grenzfälle): Drei Personen je Partei, die vierte nicht. -/
theorem vertrauenspersonen_beispiele :
    vertrauenspersonenGestattet 0 = 0 ∧ vertrauenspersonenGestattet 3 = 3 ∧ vertrauenspersonenGestattet 4 = 3 := by
  decide

/-- § 25 Abs 4 VwGVG: Wenn die Öffentlichkeit ausgeschlossen wurde, ist es so weit untersagt, daraus Umstände weiterzuverbreiten, als dies aus den
    Gründen des Abs 1 geboten ist (Wertung); ohne Ausschluss gilt das Verbot nicht.
    @key p25/abs4 -/
def weiterverbreitungVerboten (ausgeschlossen : Bool) (geboten : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool ausgeschlossen) geboten

/-- Beispiele (Abs 4). -/
theorem weiterverbreitung_beispiele :
    weiterverbreitungVerboten true .ja = .ja ∧ weiterverbreitungVerboten false .ja = .nein ∧
    weiterverbreitungVerboten true .offen = .offen := by
  decide

/-- § 25 Abs 6a Satz 1 VwGVG: Eine Verlesung von Aktenstücken kann unterbleiben, wenn sie von der Partei stammen, die die Verlesung
    verlangt, oder dieser nachweislich zugestellt wurden.
    @key p25/abs6a/satz1 -/
def verlesungKannUnterbleiben (stammtVonVerlangender nachweislichZugestellt : Bool) : Option Bool :=
  if stammtVonVerlangender || nachweislichZugestellt then some true else none

/-- Befund (Abs 6a): Eines der beiden genügt, beides fehlt: keine Aussage dieses Satzes (`none`, nicht „muss
    verlesen werden“). -/
theorem verlesung_beispiele :
    verlesungKannUnterbleiben true false = some true ∧ verlesungKannUnterbleiben false true = some true ∧
    verlesungKannUnterbleiben false false = none := by
  decide

/-- Wer eine Niederschrift unterschreibt. -/
inductive Unterzeichner where
  /-- Der Verhandlungsleiter. -/
  | verhandlungsleiter
  /-- Eine Partei; `persoenlichErschienen`: sie war persönlich anwesend. -/
  | partei (persoenlichErschienen : Bool)
  /-- Ein Zeuge. -/
  | zeuge
  deriving DecidableEq, Repr

/-- § 25 Abs 6c und § 25a Abs 4 VwGVG: Niederschriften bedürfen nicht der Unterschrift der Zeugen (Abs 6c); bei Verhandlungen unter
    Verwendung technischer Einrichtungen bedürfen sie nur der Unterschrift des Verhandlungsleiters und der persönlich erschienenen
    Parteien (§ 25a Abs 4). Für die Unterschrift des Verhandlungsleiters und der Parteien bei der gewöhnlichen Verhandlung sagt dieser
    Paragraph nichts (`none`; § 14 AVG).
    @key p25/abs6c
    @key p25a/abs4 -/
def unterschriftNoetig (videoverhandlung : Bool) : Unterzeichner → Option Bool
  | .zeuge => some false
  | .verhandlungsleiter => if videoverhandlung then some true else none
  | .partei persoenlich => if videoverhandlung then some persoenlich else none

/-- Befund (Abs 6c, § 25a Abs 4): Zeugen nie; bei der Videoverhandlung nur der Leiter und persönlich erschienene Parteien. -/
theorem unterschrift_beispiele :
    unterschriftNoetig false .zeuge = some false ∧ unterschriftNoetig true .zeuge = some false ∧
    unterschriftNoetig true .verhandlungsleiter = some true ∧ unterschriftNoetig true (.partei true) = some true ∧
    unterschriftNoetig true (.partei false) = some false ∧ unterschriftNoetig false (.partei true) = none ∧
    unterschriftNoetig false .verhandlungsleiter = none := by
  decide

/-- § 25 Abs 7 Satz 2 VwGVG: Ändert sich die Zusammensetzung des Senates oder wurde die Rechtssache einem anderen Richter zugewiesen, ist die
    Verhandlung zu wiederholen.
    @key p25/abs7/satz2 -/
def verhandlungWiederholen (senatZusammensetzungGeaendert anderemRichterZugewiesen : Bool) : Bool :=
  senatZusammensetzungGeaendert || anderemRichterZugewiesen

/-- § 25 Abs 7 Satz 1 VwGVG: Das Erkenntnis kann nur von Mitgliedern gefällt werden, die an der Verhandlung teilgenommen haben. Wer nicht
    teilgenommen hat, kann nicht mitwirken (`some false`); der Satz nennt nur diese notwendige Bedingung, über Teilnehmende sagt er
    nichts weiter (`none`).
    @key p25/abs7/satz1 -/
def mitwirkungMoeglich (mitgliedHatTeilgenommen : Bool) : Option Bool :=
  if mitgliedHatTeilgenommen then none else some false

/-- § 25 Abs 7 Satz 3 VwGVG: Das Erkenntnis nimmt nur Rücksicht auf das, was in der Verhandlung vorgekommen ist. Was dort nicht vorgekommen
    ist, bleibt unberücksichtigt (`some false`); über Vorgekommenes sagt der Satz nur, dass es berücksichtigt werden darf, nicht muss
    (`none`).
    @key p25/abs7/satz3 -/
def beruecksichtigungZulaessig (inVerhandlungVorgekommen : Bool) : Option Bool :=
  if inVerhandlungVorgekommen then none else some false

/-- Befund (Abs 7): Wiederholung bei jeder Änderung; Mitwirkung nur nach Teilnahme, Berücksichtigung nur des Vorgekommenen, beides
    als notwendige Bedingung. -/
theorem wiederholen_beispiele :
    verhandlungWiederholen false false = false ∧ verhandlungWiederholen true false = true ∧
    verhandlungWiederholen false true = true ∧ mitwirkungMoeglich true = none ∧ mitwirkungMoeglich false = some false ∧
    beruecksichtigungZulaessig true = none ∧ beruecksichtigungZulaessig false = some false := by
  decide

/-- Die Teile eines Verfahrens, soweit § 25 Abs 8 sie unterscheidet. -/
inductive Verfahrensteil where
  /-- Die Verhandlung. -/
  | verhandlung
  /-- Beratung und Abstimmung der Senate. -/
  | beratungSenat
  deriving DecidableEq, Repr

/-- § 25 Abs 8 VwGVG: Die Beratung und Abstimmung der Senate ist nicht öffentlich (`some false`); für die Verhandlung gilt die
    Öffentlichkeit (§ 24 Abs 1, § 25 Abs 1), der Paragraph nennt hier keinen Wert (`none`).
    @key p25/abs8 -/
def beratungOeffentlich : Verfahrensteil → Option Bool
  | .beratungSenat => some false
  | .verhandlung => none

/-- Befund (Abs 8): Die Beratung ist nicht öffentlich; für die Verhandlung nennt der Absatz keinen Wert. -/
theorem beratung_oeffentlich_beispiele :
    beratungOeffentlich .beratungSenat = some false ∧ beratungOeffentlich .verhandlung = none := by
  decide

/-! ## Verhandlung mit technischen Einrichtungen (§ 25a) -/

/-- § 25a Abs 1 VwGVG: Das Verwaltungsgericht kann die Verhandlung unter Verwendung technischer Einrichtungen zur Wort- und
    Bildübertragung durchführen, soweit durch Gesetz nicht anderes bestimmt ist (`gesetzlichAnders`) und weder Art 6 Abs 1 EMRK noch
    Art 47 GRC entgegenstehen (`konventionEntgegen`), es sei denn, das persönliche Erscheinen aller ist zweckmäßiger oder aus
    besonderen Gründen erforderlich (`persoenlichBesser`). Zwei Wertungen; feststehendes „nein“ schlägt offenes.
    @key p25a/abs1 -/
def videoverhandlungMoeglich (gesetzlichAnders : Bool) (konventionEntgegen persoenlichBesser : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!gesetzlichAnders)) (Wertung.und (Wertung.nicht konventionEntgegen) (Wertung.nicht persoenlichBesser))

/-- Beispiele (Abs 1, alle Ausgänge). -/
theorem video_beispiele :
    videoverhandlungMoeglich false .nein .nein = .ja ∧ videoverhandlungMoeglich true .nein .nein = .nein ∧
    videoverhandlungMoeglich false .ja .nein = .nein ∧ videoverhandlungMoeglich false .nein .ja = .nein ∧
    videoverhandlungMoeglich false .offen .nein = .offen ∧ videoverhandlungMoeglich true .offen .offen = .nein := by
  decide

/-- § 25a Abs 2 VwGVG: Eine Vertretung gemäß § 10 AVG bei einer Teilnahme mit technischen Einrichtungen ist nur zulässig, wenn nicht
    ausdrücklich die Teilnahme der Beteiligten oder ihrer gesetzlichen Vertreter selbst verlangt wird. Wird sie verlangt: `some false`;
    sonst richtet sich die Vertretung nach § 10 AVG (`none`).
    @key p25a/abs2 -/
def vertretungBeiVideo (selbstVerlangt : Bool) : Option Bool :=
  if selbstVerlangt then some false else none

/-- Befund (Abs 2). -/
theorem vertretung_beispiele : vertretungBeiVideo true = some false ∧ vertretungBeiVideo false = none := by decide

/-- Der Inhalt der Ladung zu einer Verhandlung mit technischen Einrichtungen (Abs 3 Satz 1 und 3). Keine Voreinstellung. -/
structure LadungVideo where
  /-- Es ist angegeben, ob die Person persönlich zu erscheinen hat oder technisch teilnimmt bzw. teilnehmen kann (Satz 1). -/
  teilnahmeform : Bool
  /-- Die erforderlichen Angaben zur Teilnahme unter Verwendung technischer Einrichtungen (Satz 3). -/
  technischeAngaben : Bool
  /-- Es ist angegeben, ob die Person selbst teilzunehmen hat oder ein Vertreter genügt (Satz 3). -/
  selbstOderVertreter : Bool
  /-- Es sind die Folgen eines Ausbleibens angegeben (Satz 3). -/
  folgenDesAusbleibens : Bool
  deriving DecidableEq, Repr

/-- Die Angaben der Ladung zur Videoverhandlung. -/
inductive LadungsAngabe where
  /-- Teilnahmeform (Satz 1). -/
  | teilnahmeform
  /-- Technische Angaben (Satz 3). -/
  | technischeAngaben
  /-- Selbst oder Vertreter (Satz 3). -/
  | selbstOderVertreter
  /-- Folgen des Ausbleibens (Satz 3). -/
  | folgenDesAusbleibens
  deriving DecidableEq, Repr

/-- § 25a Abs 3 Satz 1 und 3 VwGVG: Die Angaben, die in der Ladung fehlen (leere Liste: vollständig); das Modell lässt der Person die
    Wahl der Form (Satz 1 zweiter Halbsatz) offen und verlangt nur die Angabe.
    @key p25a/abs3/satz1
    @key p25a/abs3/satz3 -/
def fehlendeLadungsangaben (l : LadungVideo) : List LadungsAngabe :=
  (if l.teilnahmeform then [] else [.teilnahmeform]) ++ (if l.technischeAngaben then [] else [.technischeAngaben]) ++
  (if l.selbstOderVertreter then [] else [.selbstOderVertreter]) ++ (if l.folgenDesAusbleibens then [] else [.folgenDesAusbleibens])

/-- Befund (Abs 3 Satz 1 und 3): Vollständig, wenn alle vier Angaben gemacht sind; jede fehlende wird einzeln gemeldet. -/
theorem ladung_video_beispiele :
    fehlendeLadungsangaben ⟨true, true, true, true⟩ = [] ∧
    fehlendeLadungsangaben ⟨false, true, true, true⟩ = [.teilnahmeform] ∧
    fehlendeLadungsangaben ⟨true, false, true, true⟩ = [.technischeAngaben] ∧
    fehlendeLadungsangaben ⟨true, true, false, true⟩ = [.selbstOderVertreter] ∧
    fehlendeLadungsangaben ⟨true, true, true, false⟩ = [.folgenDesAusbleibens] := by
  decide

/-- § 25a Abs 3 Satz 2 VwGVG: Soll einem Beteiligten die Teilnahme nur mit technischen Einrichtungen möglich sein
    (`nurTechnisch`), und erhebt er rechtzeitig Widerspruch (`widerspruchRechtzeitig`), kann er auch persönlich erscheinen
    (`some true`); sonst sagt der Satz nichts (`none`).
    @key p25a/abs3/satz2 -/
def persoenlichNachWiderspruch (nurTechnisch widerspruchRechtzeitig : Bool) : Option Bool :=
  if nurTechnisch && widerspruchRechtzeitig then some true else none

/-- Befund (Abs 3 Satz 2). -/
theorem widerspruch_beispiele :
    persoenlichNachWiderspruch true true = some true ∧ persoenlichNachWiderspruch true false = none ∧
    persoenlichNachWiderspruch false true = none := by
  decide

/-! ## Gebühren der Zeugen und Beteiligten (§ 26) -/

/-- Wer Gebühren beanspruchen kann. -/
inductive Anspruchsteller where
  /-- Ein Zeuge (Abs 1). -/
  | zeuge
  /-- Ein Beteiligter (Abs 5: Abs 1 bis 4 gelten auch für ihn). -/
  | beteiligter
  deriving DecidableEq, Repr

/-- § 26 Abs 1 Satz 1 und Abs 5 VwGVG: Zeugen (und Beteiligte), die zu Beweiszwecken vernommen werden oder deren Vernehmung ohne ihr
    Verschulden unterbleibt, haben Anspruch auf Gebühren nach dem GebAG (`some true`); sonst sagt Abs 1 nichts (`none`).
    @key p26/abs1/satz1
    @key p26/abs5 -/
def gebuehrenanspruch (_wer : Anspruchsteller) (vernommen ohneVerschuldenUnterblieben : Bool) : Option Bool :=
  if vernommen || ohneVerschuldenUnterblieben then some true else none

/-- Befund (Abs 1, Abs 5): Vernommen oder ohne Verschulden unterblieben: Anspruch; sonst nichts; der Beteiligte steht dem Zeugen gleich. -/
theorem anspruch_beispiele :
    gebuehrenanspruch .zeuge true false = some true ∧ gebuehrenanspruch .zeuge false true = some true ∧
    gebuehrenanspruch .zeuge false false = none ∧ gebuehrenanspruch .beteiligter true false = some true := by
  decide

/-- § 26 Abs 2 Z 1 Satz 3 VwGVG: Die Gebührenbeträge sind auf volle 10 Cent aufzurunden (Beträge in Cent).
    @key p26/abs2/z1/satz3 -/
def aufrunden (cent : Nat) : Nat := (cent + 9) / 10 * 10

/-- Befund (Abs 2 Z 1 Satz 3, Grenzfälle): 0 bleibt 0, 1 wird 10, 10 bleibt 10, 11 wird 20. -/
theorem aufrunden_beispiele : aufrunden 0 = 0 ∧ aufrunden 1 = 10 ∧ aufrunden 10 = 10 ∧ aufrunden 11 = 20 ∧ aufrunden 99 = 100 := by
  decide

/-- Befund (Abs 2 Z 1 Satz 3): Das Ergebnis ist ein Vielfaches von 10 und nicht kleiner als der Betrag. -/
theorem aufrunden_vielfaches_nicht_kleiner (c : Nat) : aufrunden c % 10 = 0 ∧ c ≤ aufrunden c := by
  unfold aufrunden
  omega

/-- Befund (Abs 2 Z 1 Satz 3): Aufgerundet ist das kleinste solche Vielfache: Es liegt weniger als 10 Cent über dem Betrag. -/
theorem aufrunden_minimal (c : Nat) : aufrunden c < c + 10 := by
  unfold aufrunden
  omega

/-- § 26 Abs 2 Z 2 Satz 2 VwGVG: Der Antrag auf Gebührenbestimmung durch das Verwaltungsgericht ist binnen zwei Wochen nach Bekanntgabe
    zu stellen (Fristende nach § 32 Abs 2 und § 33 Abs 2 AVG).
    @key p26/abs2/z2/satz2 -/
def gebuehrAntragFristEnde (k : Kalender) (bekanntgabe : Tag) : Tag := fristEndeWochen k bekanntgabe 2

/-- Der Stand der Gebührenbestimmung nach Abs 2 Z 2. -/
inductive Bestimmung where
  /-- Das Verwaltungsgericht hat die Gebühr zu bestimmen (rechtzeitiger Antrag, nicht zurückgezogen). -/
  | durchVerwaltungsgericht
  /-- Die bekanntgegebene Gebühr gilt als bestimmt (kein Antrag oder zurückgezogen, Satz 3). -/
  | giltAlsBestimmt
  /-- Die Frist läuft noch, es liegt kein Antrag vor. -/
  | ausstehend
  /-- Der Antrag kam nach Fristende: das Gesetz nennt dafür keine Rechtsfolge (siehe Spannungen). -/
  | verspaeteterAntrag
  deriving DecidableEq, Repr

/-- § 26 Abs 2 Z 2 Satz 2 und 3 VwGVG: Rechtzeitiger, nicht zurückgezogener Antrag: das Verwaltungsgericht bestimmt; kein Antrag nach
    Fristablauf oder zurückgezogen: die bekanntgegebene Gebühr gilt als bestimmt; ohne Antrag während der Frist: ausstehend; Antrag
    nach Fristende: nicht geregelt.
    @key p26/abs2/z2/satz3 -/
def bestimmung (k : Kalender) (bekanntgabe : Tag) (antragTag : Option Tag) (zurueckgezogen : Bool) (heute : Tag) : Bestimmung :=
  let ende := gebuehrAntragFristEnde k bekanntgabe
  match antragTag with
  | some t =>
    if zurueckgezogen then .giltAlsBestimmt
    else if t ≤ ende then .durchVerwaltungsgericht else .verspaeteterAntrag
  | none => if ende < heute then .giltAlsBestimmt else .ausstehend

/-- Befund (Abs 2 Z 2, beidseitige Grenzfälle am Fristende): Bekanntgabe am Freitag 4. Dezember 2026, Fristende Freitag
    18. Dezember: Antrag am 18. ja, am 19. verspätet; ohne Antrag am 18. noch ausstehend, am 19. gilt die Gebühr als bestimmt;
    zurückgezogen: gilt als bestimmt. -/
theorem gebuehr_antrag_beispiele :
    gebuehrAntragFristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2026 12 18 ∧
    bestimmung kalender2026 (tagNr 2026 12 4) (some (tagNr 2026 12 18)) false (tagNr 2026 12 18) = .durchVerwaltungsgericht ∧
    bestimmung kalender2026 (tagNr 2026 12 4) (some (tagNr 2026 12 19)) false (tagNr 2026 12 19) = .verspaeteterAntrag ∧
    bestimmung kalender2026 (tagNr 2026 12 4) none false (tagNr 2026 12 18) = .ausstehend ∧
    bestimmung kalender2026 (tagNr 2026 12 4) none false (tagNr 2026 12 19) = .giltAlsBestimmt ∧
    bestimmung kalender2026 (tagNr 2026 12 4) (some (tagNr 2026 12 10)) true (tagNr 2026 12 11) = .giltAlsBestimmt := by
  decide

/-- § 26 Abs 2 Z 2 Satz 4 und 5 VwGVG: Das Verwaltungsgericht kann die Gebühr von Amts wegen anders bestimmen; nach Ablauf von drei Jahren
    nach Bekanntgabe ist das nicht mehr zulässig (Fristende nach § 32 Abs 2 und § 33 Abs 2 AVG; am Fristende noch zulässig).
    @key p26/abs2/z2/satz4
    @key p26/abs2/z2/satz5 -/
def amtswegigZulaessig (k : Kalender) (bekanntgabe : Datum) (heute : Tag) : Bool :=
  decide (heute ≤ fristEndeMonate k bekanntgabe 36)

/-- Befund (Abs 2 Z 2 Satz 5, beidseitige Grenzfälle): Bekanntgabe am 4. Dezember 2026: Am 4. Dezember 2029 (Dienstag) noch zulässig,
    am 5. Dezember 2029 nicht mehr. -/
theorem amtswegig_beispiele :
    amtswegigZulaessig kalender2026 ⟨2026, 12, 4⟩ (tagNr 2029 12 4) = true ∧
    amtswegigZulaessig kalender2026 ⟨2026, 12, 4⟩ (tagNr 2029 12 5) = false := by
  decide

/-- § 26 Abs 2 Z 3 VwGVG: Der Zeuge kann die Gebührenbestimmung auch beantragen, wenn ihm innerhalb von acht Wochen nach Geltendmachung
    keine Gebühr bekanntgegeben wird; der Antrag ist daher ab dem Tag nach Ablauf der acht Wochen möglich (Satz 1). Zieht er den Antrag
    zurück, erlischt der Gebührenanspruch (Satz 2).
    @key p26/abs2/z3/satz1
    @key p26/abs2/z3/satz2 -/
def antragOhneBekanntgabeMoeglich (k : Kalender) (geltendmachung : Tag) (bekanntgabe : Option Tag) (heute : Tag) : Bool :=
  decide (fristEndeWochen k geltendmachung 8 < heute) &&
    (match bekanntgabe with
     | none => true
     | some b => decide (fristEndeWochen k geltendmachung 8 < b))

/-- Der Anspruch besteht nach der Rücknahme des Antrags nach Z 3 nicht mehr (`zurueckgezogen`). -/
def anspruchBesteht (antragOhneBekanntgabeGestellt zurueckgezogen : Bool) : Bool :=
  !(antragOhneBekanntgabeGestellt && zurueckgezogen)

/-- Befund (Abs 2 Z 3, beidseitige Grenzfälle): Geltendmachung am Freitag 4. Dezember 2026: Die acht Wochen enden am Freitag
    29. Jänner 2027; am 29. Jänner noch kein Antrag, am 30. Jänner (im Beispiel der Montag 1. Februar) ja; wurde die Gebühr
    am letzten Tag der Frist bekanntgegeben, nein, einen Tag später (nach den acht Wochen) ja; die Rücknahme lässt den Anspruch erlöschen. -/
theorem z3_beispiele :
    antragOhneBekanntgabeMoeglich kalender2026 (tagNr 2026 12 4) none (tagNr 2027 1 29) = false ∧
    antragOhneBekanntgabeMoeglich kalender2026 (tagNr 2026 12 4) none (tagNr 2027 2 1) = true ∧
    antragOhneBekanntgabeMoeglich kalender2026 (tagNr 2026 12 4) (some (tagNr 2027 1 29)) (tagNr 2027 2 1) = false ∧
    antragOhneBekanntgabeMoeglich kalender2026 (tagNr 2026 12 4) (some (tagNr 2027 1 30)) (tagNr 2027 2 1) = true ∧
    anspruchBesteht true true = false ∧ anspruchBesteht true false = true ∧ anspruchBesteht false true = true := by
  decide

/-- Was nach der Bestimmung zu zahlen ist (Abs 3). -/
inductive Zahlung where
  /-- Der Mehrbetrag ist dem Zeugen kostenfrei nachzuzahlen (Satz 2). -/
  | nachzahlen (cent : Nat)
  /-- Der Zeuge ist zur Rückzahlung des zu viel gezahlten Betrages zu verpflichten (Satz 3). -/
  | rueckzahlen (cent : Nat)
  /-- Nichts: gezahlter und bestimmter Betrag sind gleich. -/
  | nichts
  deriving DecidableEq, Repr

/-- § 26 Abs 3 VwGVG: Die Gebühr ist dem Zeugen kostenfrei zu zahlen (Satz 1). Bestimmt das Verwaltungsgericht eine höhere Gebühr, als
    gezahlt wurde, ist der Mehrbetrag nachzuzahlen (Satz 2); bestimmt es eine niedrigere oder übersteigt der Vorschuss die bestimmte
    Gebühr, ist der Zeuge zur Rückzahlung des Mehrbetrags zu verpflichten (Satz 3).
    @key p26/abs3/satz1
    @key p26/abs3/satz2
    @key p26/abs3/satz3 -/
def zahlungsfolge (gezahlt bestimmt : Nat) : Zahlung :=
  if gezahlt < bestimmt then .nachzahlen (bestimmt - gezahlt)
  else if bestimmt < gezahlt then .rueckzahlen (gezahlt - bestimmt) else .nichts

/-- Beispiele (alle Ausgänge): Höhere Gebühr: Nachzahlung; niedrigere: Rückzahlung; gleiche: nichts. -/
theorem zahlung_beispiele :
    zahlungsfolge 1000 1250 = .nachzahlen 250 ∧ zahlungsfolge 1250 1000 = .rueckzahlen 250 ∧ zahlungsfolge 1000 1000 = .nichts := by
  decide

/-! ## Prüfungsumfang (§ 27) -/

/-- Worauf sich die Prüfung des Verwaltungsgerichts erstreckt. -/
inductive Pruefung where
  /-- Auf die Beschwerdepunkte: die Gründe (§ 9 Abs 1 Z 3) und das Begehren (Z 4). -/
  | beschwerdepunkte
  /-- Über die Beschwerdepunkte hinaus, soweit Rechtswidrigkeit wegen Unzuständigkeit der Behörde vorliegt. -/
  | auchUnzustaendigkeit
  /-- Ob das Verwaltungsgericht Unzuständigkeit der Behörde findet, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Pruefung := Verfeinerbar.flach Pruefung.offen

/-- § 27 VwGVG: Soweit das Verwaltungsgericht nicht Rechtswidrigkeit wegen Unzuständigkeit der Behörde gegeben findet
    (`unzustaendig`, Wertung), hat es den Bescheid und die Zwangsgewalt auf Grund der Beschwerde (§ 9 Abs 1 Z 3 und 4) zu überprüfen.
    Findet es sie, ist die Prüfung nicht auf die Beschwerdepunkte beschränkt.
    @key p27/t1 -/
def pruefungsumfang (unzustaendig : Wertung) : Pruefung :=
  match unzustaendig with
  | .ja => .auchUnzustaendigkeit
  | .nein => .beschwerdepunkte
  | .offen => .offen

/-- Beispiele (alle Ausgänge). -/
theorem pruefungsumfang_beispiele :
    pruefungsumfang .ja = .auchUnzustaendigkeit ∧ pruefungsumfang .nein = .beschwerdepunkte ∧ pruefungsumfang .offen = .offen := by
  decide

/-- **Satz (Monotonie und Exaktheit):** Der Prüfungsumfang ist offen genau dann, wenn die Unzuständigkeit offen ist. -/
theorem pruefungsumfang_monoton_exakt :
    letI := Verfeinerbar.flach Pruefung.offen
    Monoton pruefungsumfang ∧ Exakt pruefungsumfang :=
  flach_monoton_exakt Pruefung.offen (fun w : Wertung => w) (fun _ => Pruefung.auchUnzustaendigkeit)
    (fun _ => Pruefung.beschwerdepunkte) (fun w => by cases w <;> rfl) (fun _ _ h => h) exakt_wertung
    (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by simp) (fun _ => by simp) (fun _ _ => by simp)

end AustrianLawLean.VwGVG.Verhandlung
