import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen
import AustrianLawLean.StGB.Delikte

/-!
# Krida und Gläubigerschutz (§§ 156 bis 163 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 156 (`NOR40173665`), § 157 (`NOR12029703`), § 158 (`NOR12029704`), § 159 (`NOR40173666`), § 160 (`NOR40173667`), § 161 (`NOR40110125`), § 162 (`NOR40173668`), § 163 (`NOR12029709`).

Das Modul prüft die Delikte gegen Gläubigerinteressen: betrügerische Krida (§ 156), Schädigung fremder Gläubiger (§ 157),
Begünstigung eines Gläubigers (§ 158), grob fahrlässige Beeinträchtigung von Gläubigerinteressen (§ 159), Umtriebe im
Insolvenzverfahren (§ 160), Vollstreckungsvereitelung (§ 162) und die Vollstreckungsvereitelung zugunsten eines anderen (§ 163).
Die gemeinsame Bestimmung über leitende Angestellte (§ 161) steckt im Täterkreis (`Taeter`). Jedes Delikt gibt den Prüfausgang
`Vermoegensrahmen.Ergebnis` aus: „Tatbestand nicht erfüllt“ ist nie „straflos“; fehlt eine Wertung, ist der Ausgang offen.
Geld in Cent; 5 000 und 300 000 Euro aus `StGB.Delikte` (streng „übersteigt“), 1 000 000 Euro (§ 159 Abs 4) als lokale Konstante.
Beteiligung (§ 12), Versuch (§ 15) und Schuld prüft der Aufrufer getrennt; der leitende Angestellte (§ 74 Abs 3) ist Eingabe.

Zitate:
* **§ 156 StGB Abs 1:** „Wer einen Bestandteil seines Vermögens verheimlicht, beiseite schafft, veräußert oder beschädigt, eine nicht bestehende Verbindlichkeit vorschützt oder anerkennt oder sonst sein Vermögen wirklich oder zum Schein verringert und dadurch die Befriedigung seiner Gläubiger oder wenigstens eines von ihnen vereitelt oder schmälert, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 156 StGB Abs 2:** „Wer durch die Tat einen 300 000 Euro übersteigenden Schaden herbeiführt, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 157 StGB:** „Ebenso ist zu bestrafen, wer ohne Einverständnis mit dem Schuldner einen Bestandteil des Vermögens des Schuldners verheimlicht, beiseite schafft, veräußert oder beschädigt oder ein nicht bestehendes Recht gegen das Vermögen des Schuldners geltend macht und dadurch die Befriedigung der Gläubiger oder wenigstens eines von ihnen vereitelt oder schmälert.“
* **§ 158 StGB Abs 1:** „Wer nach Eintritt seiner Zahlungsunfähigkeit einen Gläubiger begünstigt und dadurch die anderen Gläubiger oder wenigstens einen von ihnen benachteiligt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 158 StGB Abs 2:** „Der Gläubiger, der den Schuldner zur Sicherstellung oder Zahlung einer ihm zustehenden Forderung verleitet oder die Sicherstellung oder Zahlung annimmt, ist nach Abs. 1 nicht zu bestrafen.“
* **§ 159 StGB Abs 1:** „Wer grob fahrlässig (§ 6 Abs. 3) seine Zahlungsunfähigkeit dadurch herbeiführt, dass er kridaträchtig handelt (Abs. 5), ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 159 StGB Abs 2:** „Ebenso ist zu bestrafen, wer in Kenntnis oder fahrlässiger Unkenntnis seiner Zahlungsunfähigkeit grob fahrlässig (§ 6 Abs. 3) die Befriedigung wenigstens eines seiner Gläubiger dadurch vereitelt oder schmälert, dass er nach Abs. 5 kridaträchtig handelt.“
* **§ 159 StGB Abs 3:** „Ebenso ist zu bestrafen, wer grob fahrlässig (§ 6 Abs. 3) seine wirtschaftliche Lage durch kridaträchtiges Handeln (Abs. 5) derart beeinträchtigt, dass Zahlungsunfähigkeit eingetreten wäre, wenn nicht von einer oder mehreren Gebietskörperschaften ohne Verpflichtung hiezu unmittelbar oder mittelbar Zuwendungen erbracht,vergleichbare Maßnahmen getroffen oder Zuwendungen oder vergleichbare Maßnahmen anderer veranlasst worden wären.“
* **§ 159 StGB Abs 4:** „Mit Freiheitsstrafe bis zu zwei Jahren ist zu bestrafen, wer […] im Fall des Abs. 1 einen 1 000 000 Euro übersteigenden Befriedigungsausfall seiner Gläubiger oder wenigstens eines von ihnen bewirkt, […] im Fall des Abs. 2 einen 1 000 000 Euro übersteigenden zusätzlichen Befriedigungsausfall seiner Gläubiger oder wenigstens eines von ihnen bewirkt oder […] durch eine der in den Abs. 1 oder 2 mit Strafe bedrohten Handlungen die wirtschaftliche Existenz vieler Menschen schädigt oder im Fall des Abs. 3 geschädigt hätte.“
* **§ 159 StGB Abs 5:** „Kridaträchtig handelt, wer entgegen Grundsätzen ordentlichen Wirtschaftens […] einen bedeutenden Bestandteil seines Vermögens zerstört, beschädigt, unbrauchbar macht, verschleudert oder verschenkt, […] durch ein außergewöhnlich gewagtes Geschäft, das nicht zu seinem gewöhnlichen Wirtschaftsbetrieb gehört, durch Spiel oder Wette übermäßig hohe Beträge ausgibt, […] übermäßigen, mit seinen Vermögensverhältnissen oder seiner wirtschaftlichen Leistungsfähigkeit in auffallendem Widerspruch stehenden Aufwand treibt, […] Geschäftsbücher oder geschäftliche Aufzeichnungen zu führen unterlässt oder so führt, dass ein zeitnaher Überblick über seine wahre Vermögens-, Finanz- und Ertragslage erheblich erschwert wird, oder sonstige geeignete und erforderliche Kontrollmaßnahmen, die ihm einen solchen Überblick verschaffen, unterlässt oder […] Jahresabschlüsse, zu deren Erstellung er verpflichtet ist, zu erstellen unterlässt oder auf eine solche Weise oder so spät erstellt, dass ein zeitnaher Überblick über seine wahre Vermögens-, Finanz- und Ertragslage erheblich erschwert wird.“
* **§ 160 StGB Abs 1:** „Mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen ist zu bestrafen: […] wer eine nicht zu Recht bestehende Forderung oder eine Forderung in einem nicht zu Recht bestehenden Umfang oder Rang geltend macht, um dadurch einen ihm nicht zustehenden Einfluß im Insolvenzverfahren zu erlangen; […] ein Gläubiger, der für die Ausübung seines Stimmrechts in einem bestimmten Sinn oder für das Unterlassen der Ausübung seines Stimmrechts für sich oder einen Dritten einen Vermögensvorteil annimmt oder sich versprechen läßt, und auch wer einem Gläubiger zu diesem Zweck einen Vermögensvorteil gewährt oder verspricht; […] ein Gläubiger, der für die Zustimmung zum Abschluss eines Sanierungsplans ohne Zustimmung der übrigen Gläubiger für sich oder einen Dritten einen Sondervorteil annimmt oder sich versprechen läßt, und auch wer einem Gläubiger zu diesem Zweck einen Sondervorteil gewährt oder verspricht.“
* **§ 160 StGB Abs 2:** „Ebenso sind eine zur Geschäftsaufsicht bestellte Person, der Insolvenzverwalter und ein Mitglied des Gläubigerausschusses im Insolvenzverfahren zu bestrafen, die für sich oder einen Dritten zum Nachteil der Gläubiger einen ihnen nicht gebührenden Vermögensvorteil annehmen oder sich versprechen lassen.“
* **§ 161 StGB Abs 1:** „Nach den §§ 156, 158, 159 und 162 ist gleich einem Schuldner, nach § 160 gleich einem Gläubiger zu bestrafen, wer eine der dort genannten Handlungen als leitender Angestellter (§ 74 Abs. 3) einer juristischen Person oder einer Personengemeinschaft ohne Rechtspersönlichkeit begeht. […] Ebenso ist nach den genannten Bestimmungen zu bestrafen, wer zwar ohne Einverständnis mit dem Schuldner oder Gläubiger, aber als dessen leitender Angestellter (§ 74 Abs. 3) handelt.“
* **§ 161 StGB Abs 2:** „Nach § 160 Abs. 2 ist auch zu bestrafen, wer eine der dort genannten Handlungen als leitender Angestellter (§ 74 Abs. 3) einer juristischen Person oder einer Personengemeinschaft ohne Rechtspersönlichkeit begeht, der eine der dort bezeichneten Aufgaben übertragen worden ist.“
* **§ 162 StGB Abs 1:** „Ein Schuldner, der einen Bestandteil seines Vermögens verheimlicht, beiseite schafft, veräußert oder beschädigt, eine nicht bestehende Verbindlichkeit vorschützt oder anerkennt oder sonst sein Vermögen wirklich oder zum Schein verringert und dadurch die Befriedigung eines Gläubigers durch Zwangsvollstreckung oder in einem anhängigen Zwangsvollstreckungsverfahren vereitelt oder schmälert, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 162 StGB Abs 2:** „Wer durch die Tat einen 5 000 Euro übersteigenden Schaden herbeiführt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 163 StGB:** „Ebenso ist zu bestrafen, wer ohne Einverständnis mit dem Schuldner einen Bestandteil des Vermögens des Schuldners verheimlicht, beiseite schafft, veräußert oder beschädigt oder ein nicht bestehendes Recht gegen das Vermögen des Schuldners geltend macht und dadurch die Befriedigung eines Gläubigers durch Zwangsvollstreckung oder in einem anhängigen Zwangsvollstreckungsverfahren vereitelt oder schmälert.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 156 (130 Treffer), § 157 (9), § 158 (14), § 159 (184), § 160 (0),
§ 161 (28), § 162 (22), § 163 (3). Alle gespeicherten Rechtssätze gelesen; wo mehr als zehn Treffer vorhanden sind, die übrigen
nicht gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* **Betrügerische Krida, Gläubigerzahl und Vollendung (§ 156):** OGH RS0118270: »§ 156 StGB erfordert nur das Vorhandensein einer Mehrzahl von Gläubigern, nicht aber auch eine Mehrzahl von Geschädigten.« (Feld `mehrereGlaeubiger`.) OGH RS0115184: »Vollendet ist das Verbrechen der betrügerischen Krida nur dann, wenn feststeht, dass ein Gläubiger infolge eines das Vermögen verringernden Verhaltens des Schuldners eine Forderung nur zum Teil oder gar nicht beglichen erhält.« und OGH RS0128147 (vollendet, sobald feststeht, dass ein Gläubiger eine Forderung nur zum Teil oder gar nicht beglichen erhält). Das ist die Wertung `befriedigungAusgefallen`.
* **Keine Krisensituation nötig:** OGH RS0095308: »Betrügerische Krida erfordert weder die Eröffnung eines Insolvenzverfahrens noch den Eintritt der Zahlungsunfähigkeit oder der Überschuldung des Gemeinschuldners oder auch nur das Vorliegen einer wirtschaftlichen Krisensituation.« Deshalb kein Feld „Zahlungsunfähigkeit“ bei § 156 (anders § 158). OGH RS0128145 ergänzt: Es kommt weder auf die Fälligkeit der Forderungen noch auf Verfahren an.
* **Tathandlungen gleichwertig, Vermögensverringerung:** OGH RS0120085: »Die urteilsmäßige Differenzierung zwischen den in § 156 Abs 1 StGB genannten Tathandlungen ist aufgrund deren rechtlicher Gleichwertigkeit nicht erforderlich.« Daher eine Wertung `handlung` für alle Tathandlungen. OGH RS0094773: Eine Gläubigerschädigung setzt eine Verringerung des exekutiv verwertbaren Schuldnervermögens durch Ausscheiden eines Aktivpostens voraus. OGH RS0094690 (zu §§ 156, 157): »Unter Vermögensbestandteilen im Sinne des §§ 156, 157 StGB sind nicht nur Sachen, sondern auch Forderungen und (Vermögensrechte) Rechte zu verstehen, die dem exekutiven Zugriff der Gläubiger unterliegen.« OGH RS0105907 (zu § 157): »"Veräußert" ist ein Vermögensbestandteil schon mit dem Abschluß eines Kaufvertrages.«
* **Schadensstufe (§ 156 Abs 2):** OGH RS0120531 beschreibt den Gläubigerausfall mit einer Grenze von 50.000 Euro, der Wortlaut nennt 300 000 Euro (siehe Spannungen).
* **Konkurrenz mit § 159:** OGH RS0124805: »Bei einheitlichem Tatgeschehen und Identität des Objekts tritt die fahrlässige Tatbegehung (§ 159 Abs 1 StGB) gegenüber der vorsätzlichen Begehung in Sinn des § 156 Abs 1 StGB nach dem Scheinkonkurrenztyp der Subsidiarität zurück.« Konkurrenz ist nicht Teil des Moduls. OGH RS0123255 (keine Scheinkonkurrenz zu § 153c) gehört zum Modul `StGB.Untreue`.
* **Schädigung fremder Gläubiger (§ 157), Täterkreis:** OGH RS0142723: »Schädigt der Angeklagte Gläubiger des von ihm als faktischer Geschäftsführer geleiteten Unternehmens durch Handlungen iSd § 156 Abs 1 StGB, so verwirklicht er nicht das Tatbild des § 157 StGB, sondern jenes des § 156 (Abs 1 oder 2) StGB iVm § 161 Abs 1 StGB.« Das ist `Taeter.kreis`: Der leitende Angestellte ist Schuldnerkreis, nie Dritter. OGH RS0094625 (leitender Angestellter ohne Einverständnis) wird vom selben Rechtssatz überholt dargestellt und ist nur zum Täterkreis gelesen. OGH RS0094859: »§ 157 StGB zählt die einzelnen Fälle der (die Befriedigungsrechte der Gläubiger oder wenigstens eines von ihnen schädigenden) Vermögensverringerungen taxativ auf; eine auf sonstige Weise bewirkte (wirkliche oder scheinbare) Vermögensverringerung genügt nicht.« Das unterscheidet § 157 von § 156 (§ 156: „sonst sein Vermögen wirklich oder zum Schein verringert“) und ist das Feld `sonstigeVerringerung` bei § 157. OGH RS0094871: Die Tathandlung muss für die Benachteiligung ursächlich sein.
* **Begünstigung (§ 158):** OGH RS0094887: »Der Tatbestand des § 158 Abs 1 StGB setzt das Bestehen einer Forderung eines Gläubigers voraus, die vom Täter nach Eintritt der Zahlungsunfähigkeit unter Verletzung der übrigen Gläubigerinteressen bevorzugt befriedigt wird.« OGH RS0094934: »Zur Tatbestandserfüllung kommt es nicht auf ein anhängiges Insolvenzverfahren oder Zwangsvollstreckungsverfahren, sondern auf das Vorliegen von Schuldnerinsolvenz an.« OGH RS0094931: »Eine (bei § 156 StGB nicht tatbildliche) gleichzeitige Verminderung von Aktiva und Passiva ist für § 158 StGB geradezu Tatbestandsvoraussetzung.« OGH RS0094896: »Die Benachteiligung der anderen Gläubiger muß keine dauernde sein.« OGH RS0118583: Der Gläubiger, der den Geschäftsführer der Gemeinschuldnerin zur Zahlung der zu Recht bestehenden Forderung verleitet, bleibt nach § 158 Abs 2 straflos (Rolle `glaeubiger`). Die Fälle RS0116824 (Rückzahlung eines eigenkapitalersetzenden Darlehens), RS0094926 und RS0117510, RS0117511 betreffen die Auslegung von „begünstigt“ und „benachteiligt“ und sind in den Wertungen `begunstigt` und `benachteiligt` mitgelesen; RS0094878 (Grundsatz der par conditio creditorum) ist Zweck der Norm.
* **Grob fahrlässig (§ 159):** OGH RS0117930: Mit BGBl I 2000/58 wurde der Begriff der groben Fahrlässigkeit eingeführt (ungewöhnliche und auffallende Sorgfaltswidrigkeit; unrechtsbezogen, nicht bloß schuldbezogen). OGH RS0089407: »Bei Beurteilung der inneren Tatbestandserfordernisse des § 159 Abs 1 StGB ist ein objektiv-subjektiver Maßstab anzulegen, wobei regelmäßig vom Erfahrungsstand und Wissensstand eines verantwortungsbewussten Kaufmannes auszugehen ist.« (`grobFahrlaessig`, Wertung). OGH RS0118309: »Für die Tatbildlichkeit reicht Mitursächlichkeit der angenommenen kridaträchtigen Handlung für die Herbeiführung der Insolvenz aus.« (Mitursächlichkeit genügt). OGH RS0120172: »Die Begehungsformen des Abs 5 sind innerhalb jedes Tatbestandes des § 159 StGB rechtlich gleichwertig.« (die fünf Ziffern sind eine einzige Wertung `kridatraechtig`). OGH RS0119792: »Übermäßiger Aufwand im Sinn des § 159 Abs 5 Z 3 StGB liegt dann vor, wenn die Ausgaben zum Einkommen und zum Vermögen in auffallendem Missverhältnis stehen.« OGH RS0117933 (Verschleudern auch durch Gewährung von Darlehen oder Naturalleistungen bei erheblich unterwertiger Gegenleistung). OGH RS0023753 (§ 159 Abs 1 Z 2 alt, Schaden des Neugläubigers), RS0113145 und RS0095238 (Tatzeitraum beim fortgesetzten Delikt) sind Verfahrens- und Schadensfragen und gestrichen.
* **Täter bei Verbänden (§ 161):** OGH RS0119794: »Faktischer Geschäftsführer ist, wer - ohne förmlich bestellt zu sein - maßgeblichen Einfluss auf die Geschäftsführung nimmt«; OGH RS0095015: »Der faktische Geschäftsführer einer GmbH haftet für seine kridaträchtige Geschäftsführung als unmittelbarer Täter.« OGH RS0089430 (Aufsichtsratsmitglieder als leitende Angestellte, Beiratsmitglieder nicht) und OGH RS0118043 (der Geschäftsführer behält nach Konkurseröffnung seine Organstellung). Die zivilrechtlichen Haftungsfolgen (RS0023677, RS0059723, RS0120155) und die Verfahrensfrage RS0098466 sind nicht Teil des Moduls und gestrichen.
* **Vollstreckungsvereitelung (§ 162):** OGH RS0107302: »Abgrenzung: Während § 156 StGB eine Gläubigermehrheit erfordert, genügt bei der Vollstreckungsvereitelung das Vorhandensein eines Gläubigers, dessen Befriedigung durch eine (bestimmte) Zwangsvollstreckung vereitelt oder geschmälert wird.« OGH RS0096182: Das Exekutionsverfahren muss nicht anhängig sein, es genügt, dass sich die bevorstehende Eintreibung bereits abzeichnet. OGH RS0096221: »Subjektiv erfordert das Vergehen der Vollstreckungsvereitelung nach § 162 Abs 1 StGB einen auf (wirkliche oder scheinbare) Vermögensminderung und dadurch bewirkte Vereitelung oder Schmälerung der Befriedigung eines Gläubigers gerichteten zumindest bedingten Tätervorsatz.« OGH RS0094640 (Schutzzweck: Gläubigerinteressen). OGH RS0096153: »Die bloße Weigerung des Verpflichteten, die in Exekution gezogenen Sachen zur Fortsetzung der Zwangsvollstreckung herauszugeben, ist weder nach § 162 noch nach § 271 StGB strafbar.« (Handlung nicht erfüllt). OGH RS0096189 und RS0094682 zu § 163: Der Drittschuldner, der einbehaltene Lohnanteile anderen Zwecken zuführt, macht sich nicht nach § 163, wohl aber nach § 162 strafbar; die Aufzählung in § 163 ist »erschöpfend«. Einzelfälle: RS0110293 (Rangordnung ist keine Ausführungshandlung), RS0089397, RS0096195.
* **§ 160:** Zu § 160 wurden keine Rechtssätze gefunden (0 Treffer).
* Gelesen und gestrichen: OGH RS0094723 (Untreue zu Lasten einer GmbH, Modul `StGB.Untreue`), RS0094844 (spätere Gutmachung berührt die subjektive Tatseite nicht), RS0094875 (Geltendmachung und Erwirkung eines Urteils; Einzelfall).

## Spannungen

**Wortlautfragen:**
* § 157 und § 163 sagen „Ebenso ist zu bestrafen“; ob damit auch die Qualifikationsstufe der vorangehenden Norm (§ 156 Abs 2, § 162 Abs 2) gemeint ist, sagt der Text nicht. Das Modell wendet bei § 157 und § 163 denselben Strafrahmen wie bei § 156 und § 162 an, einschließlich der Wertstufe.
* § 156 Abs 1 und § 162 Abs 1 nennen den Schuldner. Für leitende Angestellte (§ 161) bildet das Modell einen Täterkreis (`Taeter.kreis`); wer leitender Angestellter ist (§ 74 Abs 3), nimmt der Aufrufer als gegeben.

### Rechtssatz und Wortlaut nennen verschiedene Wertgrenzen für den Gläubigerausfall nach § 156 Abs 2
**Art:** Höchstgericht

**Wortlaut:** § 156 Abs 2: „Wer durch die Tat einen 300 000 Euro übersteigenden Schaden herbeiführt, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“

**Rechtsprechung:** OGH RS0120531: »Die Deliktsqualifikation nach § 156 Abs 2 StGB kommt zur Anwendung, wenn der durch die Höhe der Vermögensverringerung limitierte Gläubigerausfall, das heißt die Summe der Forderungen, soweit sie unbefriedigt geblieben sind, 50.000 Euro übersteigt (WK-StGB - 2 § 156 Rz 31).«

**Modell:** Das Modell rechnet mit dem Wortlaut (300 000 Euro, `Delikte.wertgrenzeGrossCent`) und mit dem Gläubigerausfall als Schaden; `krida_stufe_grenze` zeigt die Grenzfälle. Welche Zahl für welche Fassung galt, ist nicht abgefragt; der Rechtssatz nennt keine Fassung. Ob die Abweichung auf eine Änderung der Wertgrenze zurückgeht, ist nicht belegt (die Fassungen wurden nicht abgefragt).

## Befunde

* **Zuordnung der Täter (`leitender_angestellter_gleich`):** Schuldner und leitende Angestellte (mit oder ohne Einverständnis) gehören zum Schuldnerkreis (§§ 156, 162), der Dritte zu §§ 157, 163.
* **Stufe bei 300 000 Euro streng (`krida_stufe_grenze`):** Genau 300 000 Euro Ausfall bleiben bei sechs Monaten bis fünf Jahren, ein Cent mehr
  drohen ein bis zehn Jahre.
* **§ 156 braucht keine Krise (`krida_ohne_krise`).**
* **§ 158 braucht Zahlungsunfähigkeit (`beguenstigung_zahlungsunfaehigkeit`), der Gläubiger bleibt straflos (`beguenstigung_glaeubiger`).**
* **§ 159: Mitursächlichkeit genügt (`kausalitaet_mitursaechlich`); die Stufe über 1 000 000 Euro ist streng (`fahrlaessigeKrida_stufe`).**
* **§ 162: ein Gläubiger genügt, die Stufe über 5 000 Euro ist streng (`vollstreckungsvereitelung_stufen`).**

**Annahmen:**
* Alle Wertungen (Handlung, Gläubigerbenachteiligung, grobe Fahrlässigkeit, kridaträchtiges Handeln) sind Eingaben des Aufrufers.
* § 159 Abs 3 (Zuwendungen von Gebietskörperschaften) wird als dritter Fall mit eigenem Erfolgsmerkmal behandelt.

## Nicht modelliert

* Zusammenrechnung (§ 29), Verjährung (§ 57), Konkurrenz und Beteiligung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 156 bis 163 StGB, OGH RS0118270, RS0115184, RS0128147, RS0095308, RS0128145, RS0120085, RS0094773, RS0094690 | `leitender_angestellter_gleich`, `krida_stufe_grenze`, `krida_ohne_krise`

namespace AustrianLawLean.StGB.Krida

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Rahmen Ergebnis aus ausMitAufhebung uebersteigt)

/-- Wertgrenze des § 159 Abs 4 Z 1 und 2: 1 000 000 Euro (in Cent). -/
def wertgrenzeBefriedigungsausfallCent : Nat := 100000000

/-! ## Täterkreis (§ 161) -/

/-- Wer handelt? (§ 161, § 156, § 157). -/
inductive Taeter where
  /-- Der Schuldner (§§ 156, 158, 159, 162). -/
  | schuldner
  /-- Leitender Angestellter (§ 74 Abs 3) einer juristischen Person oder Personengemeinschaft ohne Rechtspersönlichkeit, mit
      Einverständnis des Schuldners (§ 161 Abs 1 Satz 1). -/
  | leitenderAngestellterEinverstanden
  /-- Leitender Angestellter ohne Einverständnis mit dem Schuldner (§ 161 Abs 1 Satz 2). -/
  | leitenderAngestellterOhneEinverstaendnis
  /-- Ein Dritter ohne Einverständnis mit dem Schuldner, der kein leitender Angestellter ist (§§ 157, 163). -/
  | dritter
  deriving DecidableEq, Repr

/-- Der Kreis, nach dem der Täter beurteilt wird: gleich einem Schuldner oder als Dritter. -/
inductive Kreis where
  | schuldnerkreis
  | dritterKreis
  deriving DecidableEq, Repr

/-- § 161 Abs 1: Die leitenden Angestellten werden nach §§ 156, 158, 159 und 162 gleich einem Schuldner bestraft, auch ohne
    Einverständnis; ein Dritter ohne Einverständnis nach §§ 157 und 163 (OGH RS0142723).
    @key p161/abs1/satz1 p161/abs1/satz2 -/
def Taeter.kreis : Taeter → Kreis
  | .schuldner => .schuldnerkreis
  | .leitenderAngestellterEinverstanden => .schuldnerkreis
  | .leitenderAngestellterOhneEinverstaendnis => .schuldnerkreis
  | .dritter => .dritterKreis

/-- **Satz (§ 161 Abs 1, Zuordnung der Täter):** Der Schuldner und der leitende Angestellte, mit oder ohne Einverständnis, gehören zum
    Schuldnerkreis (§§ 156, 158, 159, 162), nur der Dritte zum Dritten-Kreis (§§ 157, 163). -/
theorem leitender_angestellter_gleich :
    Taeter.schuldner.kreis = .schuldnerkreis ∧ Taeter.leitenderAngestellterEinverstanden.kreis = .schuldnerkreis ∧
    Taeter.leitenderAngestellterOhneEinverstaendnis.kreis = .schuldnerkreis ∧ Taeter.dritter.kreis = .dritterKreis := by decide

/-! ## §§ 156 und 157: Betrügerische Krida, Schädigung fremder Gläubiger -/

/-- Sachverhalt der betrügerischen Krida oder der Schädigung fremder Gläubiger. -/
structure Verringerung where
  taeter : Taeter
  /-- Eine Tathandlung des § 156 Abs 1 (verheimlichen, beiseite schaffen, veräußern, beschädigen, nicht bestehende Verbindlichkeit
      vorschützen oder anerkennen), rechtlich gleichwertig (OGH RS0120085). -/
  handlung : Wertung
  /-- Nur § 156: „sonst sein Vermögen wirklich oder zum Schein verringert“ (die Generalklausel). Bei § 157 zählt sie nicht (OGH
      RS0094859: taxative Aufzählung). -/
  sonstigeVerringerung : Wertung
  /-- Es gibt eine Mehrzahl von Gläubigern (nicht von Geschädigten, OGH RS0118270). -/
  mehrereGlaeubiger : Wertung
  /-- Ein Gläubiger erhält infolge der Handlung eine Forderung nur zum Teil oder gar nicht beglichen (OGH RS0115184). -/
  befriedigungAusgefallen : Wertung
  /-- Gläubigerausfall in Cent (für § 156 Abs 2). -/
  ausfallCent : Nat

/-- § 156 Abs 1 und 2, § 157: Strafdrohung (sechs Monate bis fünf Jahre; Schaden über 300 000 Euro ein bis zehn Jahre).
    @key p156/abs1 p156/abs2 -/
def rahmen156 (v : Verringerung) : Rahmen :=
  if uebersteigt v.ausfallCent Delikte.wertgrenzeGrossCent then Rahmen.vonBis 12 120 else Rahmen.vonBis 6 60

/-- § 156: Tatbestand. Beim Schuldnerkreis gilt „sonst sein Vermögen wirklich oder zum Schein verringert“ als weitere Handlung, beim Dritten nicht. -/
def tatbestand156 (v : Verringerung) : Wertung :=
  match v.taeter.kreis with
  | .schuldnerkreis =>
    Wertung.und (Wertung.oder v.handlung v.sonstigeVerringerung) (Wertung.und v.mehrereGlaeubiger v.befriedigungAusgefallen)
  | .dritterKreis => .nein

/-- § 157: Tatbestand für den Dritten ohne Einverständnis (nur die ausdrücklich genannten Handlungen).
    @key p157/t1 -/
def tatbestand157 (v : Verringerung) : Wertung :=
  match v.taeter.kreis with
  | .dritterKreis => Wertung.und v.handlung (Wertung.und v.mehrereGlaeubiger v.befriedigungAusgefallen)
  | .schuldnerkreis => .nein

/-- § 156: Prüfausgang. -/
def betruegerischeKrida (v : Verringerung) : Ergebnis := aus (tatbestand156 v) (rahmen156 v)

/-- § 157: Prüfausgang („Ebenso ist zu bestrafen“: gleicher Rahmen). -/
def schaedigungFremderGlaeubiger (v : Verringerung) : Ergebnis := aus (tatbestand157 v) (rahmen156 v)

/-- Beispiel: Ein Schuldner schafft Vermögen beiseite; ein Gläubiger bleibt unbefriedigt. -/
def beispielKrida : Verringerung :=
  { taeter := .schuldner, handlung := .ja, sonstigeVerringerung := .nein, mehrereGlaeubiger := .ja,
    befriedigungAusgefallen := .ja, ausfallCent := 100000 }

/-- **Satz (Stufe, streng):** Genau 300 000 Euro Ausfall: sechs Monate bis fünf Jahre; ein Cent mehr: ein bis zehn Jahre. -/
theorem krida_stufe_grenze :
    betruegerischeKrida beispielKrida = .strafbar (Rahmen.vonBis 6 60) ∧
    betruegerischeKrida { beispielKrida with ausfallCent := Delikte.wertgrenzeGrossCent } = .strafbar (Rahmen.vonBis 6 60) ∧
    betruegerischeKrida { beispielKrida with ausfallCent := Delikte.wertgrenzeGrossCent + 1 } = .strafbar (Rahmen.vonBis 12 120) := by
  decide

/-- **Satz (keine Krise nötig, Täterkreis):** § 156 verlangt weder Zahlungsunfähigkeit noch Verfahren (es gibt kein solches Feld);
    der Dritte ohne Einverständnis fällt unter § 157, nicht unter § 156, der leitende Angestellte unter § 156, nicht unter § 157. -/
theorem krida_ohne_krise :
    betruegerischeKrida { beispielKrida with taeter := .dritter } = .nichtErfuellt ∧
    schaedigungFremderGlaeubiger { beispielKrida with taeter := .dritter } = .strafbar (Rahmen.vonBis 6 60) ∧
    schaedigungFremderGlaeubiger { beispielKrida with taeter := .leitenderAngestellterOhneEinverstaendnis } = .nichtErfuellt ∧
    betruegerischeKrida { beispielKrida with taeter := .leitenderAngestellterOhneEinverstaendnis } = .strafbar (Rahmen.vonBis 6 60) := by
  decide

/-- **Satz (Generalklausel nur bei § 156):** Die sonstige Verringerung genügt dem Schuldner, nicht dem Dritten (OGH RS0094859). -/
theorem generalklausel_nur_156 :
    betruegerischeKrida { beispielKrida with handlung := .nein, sonstigeVerringerung := .ja } = .strafbar (Rahmen.vonBis 6 60) ∧
    schaedigungFremderGlaeubiger { beispielKrida with taeter := .dritter, handlung := .nein, sonstigeVerringerung := .ja } =
      .nichtErfuellt := by decide

/-- **Satz (Gläubigerzahl, Ausfall):** Ohne Mehrzahl von Gläubigern oder ohne Ausfall ist § 156 nicht erfüllt; ist der Ausfall offen,
    ist der Ausgang offen. -/
theorem krida_glaeubiger :
    betruegerischeKrida { beispielKrida with mehrereGlaeubiger := .nein } = .nichtErfuellt ∧
    betruegerischeKrida { beispielKrida with befriedigungAusgefallen := .nein } = .nichtErfuellt ∧
    betruegerischeKrida { beispielKrida with befriedigungAusgefallen := .offen } = .offen := by decide

/-! ## § 158: Begünstigung eines Gläubigers -/

/-- Rolle bei der Begünstigung. -/
inductive Rolle158 where
  /-- Der Schuldner (oder gleichgestellt nach § 161) begünstigt. -/
  | schuldnerseite
  /-- Der Gläubiger, der den Schuldner verleitet oder die Zahlung annimmt (Abs 2). -/
  | glaeubiger
  deriving DecidableEq, Repr

/-- Sachverhalt der Begünstigung. -/
structure Beguenstigung where
  rolle : Rolle158
  /-- Zahlungsunfähigkeit des Schuldners (nicht schon ein Verfahren, OGH RS0094934). -/
  zahlungsunfaehig : Wertung
  /-- Ein Gläubiger wird begünstigt. -/
  begunstigt : Wertung
  /-- Die anderen Gläubiger oder wenigstens einer von ihnen werden benachteiligt. -/
  benachteiligt : Wertung

/-- § 158 Abs 1 und 2: bis zu zwei Jahren; der Gläubiger ist nach Abs 1 nicht zu bestrafen.
    @key p158/abs1 p158/abs2 -/
def beguenstigung (t : Beguenstigung) : Ergebnis :=
  ausMitAufhebung (Wertung.und t.zahlungsunfaehig (Wertung.und t.begunstigt t.benachteiligt))
    (match t.rolle with | .glaeubiger => .ja | .schuldnerseite => .nein) (Rahmen.bis' 24)

/-- **Satz:** § 158 braucht Zahlungsunfähigkeit; der Gläubiger, der verleitet oder annimmt, bleibt straflos (das ist
    `strafaufgehoben`, nicht „nichtErfuellt“). -/
theorem beguenstigung_zahlungsunfaehigkeit :
    beguenstigung ⟨.schuldnerseite, .ja, .ja, .ja⟩ = .strafbar (Rahmen.bis' 24) ∧
    beguenstigung ⟨.schuldnerseite, .nein, .ja, .ja⟩ = .nichtErfuellt ∧
    beguenstigung ⟨.schuldnerseite, .offen, .ja, .ja⟩ = .offen := by decide

/-- **Satz (Gläubiger, Abs 2):** Der Gläubiger ist nach Abs 1 nicht zu bestrafen; fehlt der Tatbestand, bleibt es bei
    `nichtErfuellt`. -/
theorem beguenstigung_glaeubiger :
    beguenstigung ⟨.glaeubiger, .ja, .ja, .ja⟩ = .strafaufgehoben (Rahmen.bis' 24) ∧
    beguenstigung ⟨.glaeubiger, .nein, .ja, .ja⟩ = .nichtErfuellt := by decide

/-! ## § 159: Grob fahrlässige Beeinträchtigung von Gläubigerinteressen -/

/-- § 159 Abs 5: kridaträchtiges Handeln, entgegen Grundsätzen ordentlichen Wirtschaftens. Die fünf Ziffern sind rechtlich
    gleichwertig (OGH RS0120172). -/
structure Kridatraechtig where
  /-- Abs 5 Satz 1: entgegen Grundsätzen ordentlichen Wirtschaftens. -/
  entgegenGrundsaetzen : Wertung
  /-- Z 1: bedeutenden Vermögensbestandteil zerstört, beschädigt, unbrauchbar gemacht, verschleudert oder verschenkt. -/
  z1 : Wertung
  /-- Z 2: außergewöhnlich gewagtes Geschäft, Spiel oder Wette, übermäßig hohe Beträge. -/
  z2 : Wertung
  /-- Z 3: übermäßiger Aufwand (OGH RS0119792). -/
  z3 : Wertung
  /-- Z 4: Geschäftsbücher oder Aufzeichnungen nicht oder mangelhaft geführt, Kontrollmaßnahmen unterlassen. -/
  z4 : Wertung
  /-- Z 5: Jahresabschlüsse nicht oder zu spät oder mangelhaft erstellt. -/
  z5 : Wertung

/-- § 159 Abs 5: kridaträchtig handelt, wer entgegen den Grundsätzen ordentlichen Wirtschaftens eine der Ziffern verwirklicht.
    @key p159/abs5/satz1 p159/abs5/z1 p159/abs5/z2 p159/abs5/z3 p159/abs5/z4 p159/abs5/z5 -/
def kridatraechtig (k : Kridatraechtig) : Wertung :=
  Wertung.und k.entgegenGrundsaetzen (Wertung.oder k.z1 (Wertung.oder k.z2 (Wertung.oder k.z3 (Wertung.oder k.z4 k.z5))))

/-- Welcher Fall des § 159? -/
inductive Fall159 where
  /-- Abs 1: Zahlungsunfähigkeit herbeigeführt. -/
  | abs1
  /-- Abs 2: in Kenntnis oder fahrlässiger Unkenntnis der Zahlungsunfähigkeit die Befriedigung eines Gläubigers vereitelt oder
      geschmälert. -/
  | abs2
  /-- Abs 3: Zahlungsunfähigkeit wäre ohne freiwillige Zuwendungen von Gebietskörperschaften eingetreten. -/
  | abs3
  deriving DecidableEq, Repr

/-- Sachverhalt der grob fahrlässigen Krida. -/
structure FahrlaessigeKrida where
  fall : Fall159
  /-- Grob fahrlässig (§ 6 Abs 3; objektiv-subjektiver Maßstab, OGH RS0089407). -/
  grobFahrlaessig : Wertung
  kridatraechtig : Kridatraechtig
  /-- Erfolg des Falles: Abs 1 Zahlungsunfähigkeit herbeigeführt, Abs 2 Befriedigung vereitelt oder geschmälert, Abs 3 Lage
      derart beeinträchtigt. Mitursächlichkeit der kridaträchtigen Handlung genügt (OGH RS0118309). -/
  erfolgMitursaechlich : Wertung
  /-- Abs 2: Kenntnis oder fahrlässige Unkenntnis der Zahlungsunfähigkeit (nur bei `Fall159.abs2`). -/
  kenntnisZahlungsunfaehigkeit : Wertung
  /-- Befriedigungsausfall in Cent (Abs 4 Z 1 und 2). -/
  ausfallCent : Nat
  /-- Abs 4 Z 3: wirtschaftliche Existenz vieler Menschen geschädigt (im Fall des Abs 3: geschädigt hätte). -/
  existenzVielerMenschen : Wertung

/-- § 159 Abs 1 bis 3: Tatbestand.
    @key p159/abs1 p159/abs2 p159/abs3 -/
def tatbestand159 (t : FahrlaessigeKrida) : Wertung :=
  Wertung.und t.grobFahrlaessig
    (Wertung.und (kridatraechtig t.kridatraechtig)
      (Wertung.und t.erfolgMitursaechlich
        (match t.fall with
         | .abs2 => t.kenntnisZahlungsunfaehigkeit
         | _ => .ja)))

/-- § 159 Abs 4 Z 1 und 2: Befriedigungsausfall über 1 000 000 Euro in den Fällen des Abs 1 und 2 (streng „übersteigt“). -/
def ausfallHoch (t : FahrlaessigeKrida) : Bool :=
  t.fall != .abs3 && uebersteigt t.ausfallCent wertgrenzeBefriedigungsausfallCent

/-- § 159: bis zu einem Jahr oder 720 Tagessätze; Abs 4: bis zu zwei Jahren bei hohem Ausfall oder Schädigung der Existenz
    vieler Menschen (Z 3). Ist Z 3 offen und der Ausfall nicht hoch, ist der Ausgang offen.
    @key p159/abs4/satz1 p159/abs4/z1 p159/abs4/z2 p159/abs4/z3 -/
def fahrlaessigeKrida (t : FahrlaessigeKrida) : Ergebnis :=
  match tatbestand159 t with
  | .nein => .nichtErfuellt
  | .offen => .offen
  | .ja =>
    if ausfallHoch t then .strafbar (Rahmen.bis' 24)
    else match t.existenzVielerMenschen with
      | .ja => .strafbar (Rahmen.bis' 24)
      | .nein => .strafbar (Rahmen.bisOderGeld 12 720)
      | .offen => .offen

/-- Beispiel: Grob fahrlässig kridaträchtig (Aufwand) mit Zahlungsunfähigkeit als Folge. -/
def beispielFahrlaessig : FahrlaessigeKrida :=
  { fall := .abs1, grobFahrlaessig := .ja, kridatraechtig := ⟨.ja, .nein, .nein, .ja, .nein, .nein⟩, erfolgMitursaechlich := .ja,
    kenntnisZahlungsunfaehigkeit := .nein, ausfallCent := 1000, existenzVielerMenschen := .nein }

/-- **Satz (Mitursächlichkeit):** Fehlt die Mitursächlichkeit, ist der Tatbestand nicht erfüllt; die Gleichwertigkeit der Ziffern
    heißt, dass jede einzelne genügt. -/
theorem kausalitaet_mitursaechlich :
    fahrlaessigeKrida beispielFahrlaessig = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    fahrlaessigeKrida { beispielFahrlaessig with erfolgMitursaechlich := .nein } = .nichtErfuellt ∧
    fahrlaessigeKrida { beispielFahrlaessig with kridatraechtig := ⟨.ja, .ja, .nein, .nein, .nein, .nein⟩ } =
      .strafbar (Rahmen.bisOderGeld 12 720) ∧
    fahrlaessigeKrida { beispielFahrlaessig with kridatraechtig := ⟨.ja, .nein, .nein, .nein, .nein, .ja⟩ } =
      .strafbar (Rahmen.bisOderGeld 12 720) ∧
    fahrlaessigeKrida { beispielFahrlaessig with kridatraechtig := ⟨.nein, .ja, .ja, .ja, .ja, .ja⟩ } = .nichtErfuellt := by decide

/-- **Satz (Stufe über 1 000 000 Euro, streng; Abs 3 ohne diese Stufe, Z 3):** Genau 1 000 000 Euro Ausfall: bis ein Jahr oder
    Geldstrafe; ein Cent mehr (Abs 1 oder 2): bis zwei Jahre; im Fall des Abs 3 gilt die Ausfallstufe nicht, wohl aber Z 3. -/
theorem fahrlaessigeKrida_stufe :
    fahrlaessigeKrida { beispielFahrlaessig with ausfallCent := wertgrenzeBefriedigungsausfallCent } =
      .strafbar (Rahmen.bisOderGeld 12 720) ∧
    fahrlaessigeKrida { beispielFahrlaessig with ausfallCent := wertgrenzeBefriedigungsausfallCent + 1 } =
      .strafbar (Rahmen.bis' 24) ∧
    fahrlaessigeKrida { beispielFahrlaessig with fall := .abs3, ausfallCent := wertgrenzeBefriedigungsausfallCent + 1 } =
      .strafbar (Rahmen.bisOderGeld 12 720) ∧
    fahrlaessigeKrida { beispielFahrlaessig with fall := .abs3, existenzVielerMenschen := .ja } = .strafbar (Rahmen.bis' 24) ∧
    fahrlaessigeKrida { beispielFahrlaessig with existenzVielerMenschen := .offen } = .offen ∧
    fahrlaessigeKrida { beispielFahrlaessig with existenzVielerMenschen := .offen,
                                                 ausfallCent := wertgrenzeBefriedigungsausfallCent + 1 } = .strafbar (Rahmen.bis' 24) := by
  decide

/-- **Satz (Abs 2 braucht Kenntnis oder fahrlässige Unkenntnis):** Im Fall des Abs 2 ist ohne sie der Tatbestand nicht erfüllt. -/
theorem fahrlaessigeKrida_abs2_kenntnis :
    fahrlaessigeKrida { beispielFahrlaessig with fall := .abs2, kenntnisZahlungsunfaehigkeit := .nein } = .nichtErfuellt ∧
    fahrlaessigeKrida { beispielFahrlaessig with fall := .abs2, kenntnisZahlungsunfaehigkeit := .ja } =
      .strafbar (Rahmen.bisOderGeld 12 720) := by decide

/-! ## § 160: Umtriebe während einer Geschäftsaufsicht oder im Insolvenzverfahren -/

/-- Handlung des § 160. -/
inductive Handlung160 where
  /-- Abs 1 Z 1: nicht zu Recht bestehende Forderung (oder in nicht zu Recht bestehendem Umfang oder Rang) geltend machen, um
      Einfluss im Insolvenzverfahren zu erlangen. -/
  | forderungGeltendMachen
  /-- Abs 1 Z 2: Vermögensvorteil für das Stimmrecht (Gläubiger, der annimmt, und wer gewährt oder verspricht). -/
  | stimmrechtVorteil
  /-- Abs 1 Z 3: Sondervorteil für die Zustimmung zu einem Sanierungsplan. -/
  | sanierungsplanSondervorteil
  /-- Abs 2: Geschäftsaufsichtsperson, Insolvenzverwalter oder Gläubigerausschussmitglied nimmt einen nicht gebührenden
      Vermögensvorteil zum Nachteil der Gläubiger. -/
  | verwalterVorteil
  /-- Keine dieser Handlungen. -/
  | keine
  deriving DecidableEq, Repr

/-- Wer handelt bei Abs 2? Nach § 161 Abs 2 auch ein leitender Angestellter, dem die Aufgabe übertragen wurde. -/
inductive Taeter160 where
  /-- Gläubiger oder sonstige Person (Abs 1). -/
  | beteiligter
  /-- Geschäftsaufsichtsperson, Insolvenzverwalter, Mitglied des Gläubigerausschusses (Abs 2). -/
  | verwalter
  /-- Leitender Angestellter (§ 74 Abs 3) eines Verbandes, dem eine der Aufgaben übertragen worden ist (§ 161 Abs 2). -/
  | leitenderAngestellterMitAufgabe
  /-- Leitender Angestellter ohne übertragene Aufgabe. -/
  | leitenderAngestellterOhneAufgabe
  deriving DecidableEq, Repr

/-- § 161 Abs 2: Wer kommt für § 160 Abs 2 in Frage?
    @key p161/abs2 -/
def Taeter160.fuerAbs2 : Taeter160 → Bool
  | .verwalter => true
  | .leitenderAngestellterMitAufgabe => true
  | _ => false

/-- Sachverhalt des § 160. -/
structure Umtriebe where
  handlung : Handlung160
  taeter : Taeter160
  /-- Die Merkmale der jeweiligen Ziffer sind erfüllt (Wertung des Aufrufers). -/
  merkmaleErfuellt : Wertung

/-- § 160 Abs 1 und 2: bis zu einem Jahr oder 720 Tagessätze.
    @key p160/abs1/satz1 p160/abs1/z1 p160/abs1/z2 p160/abs1/z3 p160/abs2 -/
def umtriebe (t : Umtriebe) : Ergebnis :=
  match t.handlung with
  | .keine => .nichtErfuellt
  | .verwalterVorteil => aus (if t.taeter.fuerAbs2 then t.merkmaleErfuellt else .nein) (Rahmen.bisOderGeld 12 720)
  | _ => aus t.merkmaleErfuellt (Rahmen.bisOderGeld 12 720)

/-- **Satz:** Abs 2 trifft nur Verwalter und leitende Angestellte mit übertragener Aufgabe (§ 161 Abs 2). -/
theorem umtriebe_abs2 :
    umtriebe ⟨.verwalterVorteil, .verwalter, .ja⟩ = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    umtriebe ⟨.verwalterVorteil, .leitenderAngestellterMitAufgabe, .ja⟩ = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    umtriebe ⟨.verwalterVorteil, .leitenderAngestellterOhneAufgabe, .ja⟩ = .nichtErfuellt ∧
    umtriebe ⟨.verwalterVorteil, .beteiligter, .ja⟩ = .nichtErfuellt ∧
    umtriebe ⟨.stimmrechtVorteil, .beteiligter, .ja⟩ = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    umtriebe ⟨.stimmrechtVorteil, .beteiligter, .offen⟩ = .offen ∧
    umtriebe ⟨.keine, .beteiligter, .ja⟩ = .nichtErfuellt := by decide

/-! ## §§ 162 und 163: Vollstreckungsvereitelung -/

/-- Sachverhalt der Vollstreckungsvereitelung. -/
structure Vollstreckungsvereitelung where
  taeter : Taeter
  /-- Eine Tathandlung (verheimlichen, beiseite schaffen, veräußern, beschädigen, Verbindlichkeit vorschützen oder anerkennen,
      sonst das Vermögen wirklich oder zum Schein verringern; bei § 163 nur die ausdrücklich genannten, OGH RS0094682). -/
  handlung : Wertung
  /-- Nur § 162: sonstige Verringerung (Generalklausel). -/
  sonstigeVerringerung : Wertung
  /-- Die Befriedigung eines Gläubigers durch Zwangsvollstreckung oder in einem anhängigen Verfahren wird vereitelt oder
      geschmälert (ein Gläubiger genügt, OGH RS0107302). -/
  vereitelung : Wertung
  /-- Schaden in Cent. -/
  schadenCent : Nat

/-- § 162 Abs 1 und 2: bis sechs Monate oder 360 Tagessätze; Schaden über 5 000 Euro bis drei Jahre.
    @key p162/abs2 -/
def rahmen162 (v : Vollstreckungsvereitelung) : Rahmen :=
  if uebersteigt v.schadenCent Delikte.wertgrenzeKleinCent then Rahmen.bis' 36 else Rahmen.bisOderGeld 6 360

/-- § 162 Abs 1: Schuldner und gleichgestellte leitende Angestellte.
    @key p162/abs1 -/
def vollstreckungsvereitelung (v : Vollstreckungsvereitelung) : Ergebnis :=
  aus (match v.taeter.kreis with
       | .schuldnerkreis => Wertung.und (Wertung.oder v.handlung v.sonstigeVerringerung) v.vereitelung
       | .dritterKreis => .nein) (rahmen162 v)

/-- § 163: Dritter ohne Einverständnis; die Aufzählung der Tathandlungen ist erschöpfend.
    @key p163/t1 -/
def vollstreckungsvereitelungZugunstenAnderer (v : Vollstreckungsvereitelung) : Ergebnis :=
  aus (match v.taeter.kreis with
       | .dritterKreis => Wertung.und v.handlung v.vereitelung
       | .schuldnerkreis => .nein) (rahmen162 v)

/-- Beispiel: Ein Schuldner veräußert seine Liegenschaft, damit der Gläubiger nicht exekutieren kann. -/
def beispielVollstreckung : Vollstreckungsvereitelung :=
  { taeter := .schuldner, handlung := .ja, sonstigeVerringerung := .nein, vereitelung := .ja, schadenCent := 100000 }

/-- **Satz (Stufe, streng; Dritte):** Genau 5 000 Euro Schaden: bis sechs Monate oder Geldstrafe; ein Cent mehr: bis drei Jahre;
    der Dritte ohne Einverständnis wird nach § 163, nicht nach § 162 beurteilt. -/
theorem vollstreckungsvereitelung_stufen :
    vollstreckungsvereitelung beispielVollstreckung = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    vollstreckungsvereitelung { beispielVollstreckung with schadenCent := Delikte.wertgrenzeKleinCent } =
      .strafbar (Rahmen.bisOderGeld 6 360) ∧
    vollstreckungsvereitelung { beispielVollstreckung with schadenCent := Delikte.wertgrenzeKleinCent + 1 } =
      .strafbar (Rahmen.bis' 36) ∧
    vollstreckungsvereitelung { beispielVollstreckung with taeter := .dritter } = .nichtErfuellt ∧
    vollstreckungsvereitelungZugunstenAnderer { beispielVollstreckung with taeter := .dritter } =
      .strafbar (Rahmen.bisOderGeld 6 360) ∧
    vollstreckungsvereitelungZugunstenAnderer beispielVollstreckung = .nichtErfuellt := by decide

/-- **Satz (Generalklausel nur bei § 162):** Die sonstige Verringerung genügt dem Schuldner, nicht dem Dritten nach § 163. -/
theorem vollstreckung_generalklausel :
    vollstreckungsvereitelung { beispielVollstreckung with handlung := .nein, sonstigeVerringerung := .ja } =
      .strafbar (Rahmen.bisOderGeld 6 360) ∧
    vollstreckungsvereitelungZugunstenAnderer { beispielVollstreckung with taeter := .dritter, handlung := .nein,
                                                                           sonstigeVerringerung := .ja } = .nichtErfuellt := by decide

/-- **Satz (Grenze von 1 000 000 Euro, Zahl festgehalten):** Genau 1 000 000 Euro Befriedigungsausfall genügen nicht, ein Cent mehr
    schon. -/
theorem ausfall_grenze_zahl :
    wertgrenzeBefriedigungsausfallCent = 100000000 ∧
    fahrlaessigeKrida { beispielFahrlaessig with ausfallCent := 100000000 } = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    fahrlaessigeKrida { beispielFahrlaessig with ausfallCent := 100000001 } = .strafbar (Rahmen.bis' 24) := by decide

/-- **Satz (§ 157, jedes Merkmal nötig):** Auch beim Dritten braucht es mehrere Gläubiger und den Befriedigungsausfall. -/
theorem schaedigungFremderGlaeubiger_merkmale :
    schaedigungFremderGlaeubiger { beispielKrida with taeter := .dritter, mehrereGlaeubiger := .nein } = .nichtErfuellt ∧
    schaedigungFremderGlaeubiger { beispielKrida with taeter := .dritter, befriedigungAusgefallen := .nein } = .nichtErfuellt ∧
    schaedigungFremderGlaeubiger { beispielKrida with taeter := .dritter, handlung := .nein } = .nichtErfuellt := by decide

/-- **Satz (§ 159, grobe Fahrlässigkeit nötig):** Ohne grobe Fahrlässigkeit ist § 159 nicht erfüllt. -/
theorem fahrlaessigeKrida_grobFahrlaessig :
    fahrlaessigeKrida { beispielFahrlaessig with grobFahrlaessig := .nein } = .nichtErfuellt ∧
    fahrlaessigeKrida { beispielFahrlaessig with grobFahrlaessig := .offen } = .offen := by decide

/-- **Satz (§ 158, Begünstigung und Benachteiligung nötig):** Ohne Begünstigung eines Gläubigers oder ohne Benachteiligung der anderen
    ist § 158 nicht erfüllt; auch nicht, wenn nur eines von beiden feststeht. -/
theorem beguenstigung_merkmale :
    beguenstigung ⟨.schuldnerseite, .ja, .ja, .nein⟩ = .nichtErfuellt ∧
    beguenstigung ⟨.schuldnerseite, .ja, .nein, .ja⟩ = .nichtErfuellt ∧
    beguenstigung ⟨.schuldnerseite, .ja, .ja, .offen⟩ = .offen := by decide

/-- **Satz (§ 162, Vereitelung nötig):** Ohne Vereitelung oder Schmälerung der Befriedigung ist § 162 nicht erfüllt, auch bei
    feststehender Handlung; ohne Handlung und sonstige Verringerung ebenso. -/
theorem vollstreckungsvereitelung_merkmale :
    vollstreckungsvereitelung { beispielVollstreckung with vereitelung := .nein } = .nichtErfuellt ∧
    vollstreckungsvereitelung { beispielVollstreckung with handlung := .nein } = .nichtErfuellt ∧
    vollstreckungsvereitelung { beispielVollstreckung with handlung := .nein, sonstigeVerringerung := .ja } =
      .strafbar (Rahmen.bisOderGeld 6 360) ∧
    vollstreckungsvereitelungZugunstenAnderer { beispielVollstreckung with taeter := .dritter, vereitelung := .nein } = .nichtErfuellt := by
  decide

end AustrianLawLean.StGB.Krida
