import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Bevollmaechtigung

/-!
# Pflichten und Haftung des Gewalthabers: Befugnis, Substitution, Mitwirkung, Rechnung und Belohnung (§§ 1009 bis 1013 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweiundzwanzigstes Hauptstück ‚Von der Bevollmächtigung und andern Arten der Geschäftsführung‘: § 1009 (`NOR12018738`, Überschrift „Rechte und Verbindlichkeiten des Gewalthabers;“), § 1010 (`NOR12018739`), § 1011 (`NOR12018740`), § 1012 (`NOR12018741`), § 1013 (`NOR12018742`). Der Begriff des Bevollmächtigungsvertrags, das Entgelt nach § 1004 und die Form stehen in `ABGB.Bevollmaechtigung`, die Pflichten des Gewaltgebers in `ABGB.GewaltgeberPflichten`, die Wirkung gegenüber Dritten in `ABGB.Vertretungswirkung`, das Ende der Vollmacht in `ABGB.VollmachtEnde`.

Zitate:
* **§ 1009 ABGB:** „Der Gewalthaber ist verpflichtet, das Geschäft seinem Versprechen und der erhaltenen Vollmacht gemäß, emsig und redlich zu besorgen, und allen aus dem Geschäfte entspringenden Nutzen dem Machtgeber zu überlassen. Er ist, ob er gleich eine beschränkte Vollmacht hat, berechtiget, alle Mittel anzuwenden, die mit der Natur des Geschäftes nothwendig verbunden, oder der erklärten Absicht des Machtgebers gemäß sind. Ueberschreitet er aber die Gränzen der Vollmacht; so haftet er für die Folgen.“
* **§ 1010 ABGB:** „Trägt der Gewalthaber das Geschäft ohne Noth einem Dritten auf; so haftet er ganz allein für den Erfolg. Wird ihm aber die Bestellung eines Stellvertreters in der Vollmacht ausdrücklich gestattet, oder durch die Umstände unvermeidlich; so verantwortet er nur ein bey der Auswahl der Person begangenes Verschulden.“
* **§ 1011 ABGB:** „Wird mehreren Bevollmächtigten zugleich ein Geschäft aufgetragen; so ist die Mitwirkung Aller zur Gültigkeit des Geschäftes, und Verpflichtung des Machtgebers nothwendig; wenn nicht ausdrücklich Einem oder Mehreren aus ihnen die volle Befugniß in der Vollmacht ertheilt worden ist.“
* **§ 1012 ABGB:** „Der Gewalthaber ist schuldig, dem Machtgeber den durch sein Verschulden verursachten Schaden zu ersetzen, und die bey dem Geschäfte vorkommenden Rechnungen, so oft dieser es verlangt, vorzulegen.“
* **§ 1013 ABGB:** „Gewalthaber sind, außer dem im §. 1004 enthaltenen Falle, nicht befugt, ihrer Bemühung wegen eine Belohnung zu fordern. Es ist ihnen nicht erlaubt, ohne Willen des Machtgebers in Rücksicht auf die Geschäftsverwaltung von einem Dritten Geschenke anzunehmen. Die erhaltenen werden zur Armen-Casse eingezogen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1009"` (140 Treffer), `"ABGB §1010"` (35), `"ABGB §1012"` (76), `"ABGB §1013"` (14), jeweils die ersten zehn Treffer mit Text gelesen; `"ABGB §1011"` (6 Treffer, alle gelesen). Nicht abgefragt: die übrigen Treffer zu §§ 1009, 1010, 1012 und 1013, VwGH und VfGH. Die zitierten Rechtssätze sind ganz gelesen, die übrigen nur im Anfang.
* **§ 1009, OGH RS0123047** (`ECLI:AT:OGH0002:2007:RS0123047`, 5 Entscheidungen, zuletzt 3 Ob 108/26t, 28. 10. 2026): »Nach § 1009 ABGB ist der Gewalthaber verpflichtet, dem Gewaltgeber alle persönlichen Vorteile herauszugeben, die ihm aus irgendeinem mit der Geschäftsführung im inneren Zusammenhang stehenden Grund zugekommen sind, weil in einem solchen Fall grundsätzlich die Besorgnis gerechtfertigt ist, dass diese Vorteile auf die getroffenen Entscheidungen einen dem Geschäftsherrn nachteiligen Einfluss haben konnte. Nach § 1013 ABGB ist es dem Gewalthaber nicht erlaubt, ohne Willen des Machthabers in Rücksicht auf die Geschäftsverwaltung von einem Dritten Geschenke anzunehmen. Der Herausgabeanspruch des Geschäftsherrn nach § 1009 ABGB geht dem Anspruch der Armenkasse vor. Unter das Verbot der Geschenkannahme fallen alle Arten von Vorteilen, insbesondere auch Provisionen. Der Vermögensverwalter hat grundsätzlich auch Retrozessionen an den Gewaltgeber herauszugeben.« Siehe Spannungen. **RS0153229** (`ECLI:AT:OGH0002:2026:RS0153229`, 3 Ob 108/26t): »Die in § 1009 ABGB normierte Herausgabepflicht besteht nicht (auch nicht analog), wenn die Leistung eines Dritten für eine – nicht dem Auftragsrecht unterliegende – rein faktische Tätigkeit des provisionsbegünstigten Vertragspartners erbracht wird.« Beides ist nicht modelliert.
* **§ 1009, OGH RS0019312** (`ECLI:AT:OGH0002:1994:RS0019312`, 14 Entscheidungen, zuletzt 7 Ob 189/25g, 25. 2. 2026): »Beim Herausgabeanspruch des Vollmachtgebers gegenüber dem Vollmachtnehmer nach § 1009 ABGB handelt es sich nicht um einen Schadenersatzanspruch, sondern um einen Erfüllungsanspruch, der aber voraussetzt, dass der Nutzen dem Geschäftsbesorger auch zugekommen ist (vgl EvBl 1962/414).« **RS0019397** (`ECLI:AT:OGH0002:1962:RS0019397`, 12 Entscheidungen, zuletzt 5 Ob 100/25d, 12. 3. 2026): »Der Anspruch auf Herausgabe des Erlöses des Gewinnes nach § 1009 ABGB und das darauf gerichtete Rechnungslegungsbegehren unterliegt nicht der dreijährigen Verjährungsfrist des § 1486 ABGB.« Beides ist nicht modelliert (Herausgabe des Nutzens nach Satz 1).
* **§ 1010, OGH RS0019399** (`ECLI:AT:OGH0002:1973:RS0019399`, 4 Entscheidungen, zuletzt 11 Os 106/25k, 7. 10. 2025): »Der Substitut tritt an Stelle des Substituenten und ist verpflichtet, selbständig und unter eigener Verantwortung die Verbindlichkeit dessen zu erfüllen, dessen Substitut er ist. Der Substituent haftet in einem solchen Fall nur für Verschulden in der Auswahl. Zwischen Substituten und Auftraggeber besteht kein Vertragsverhältnis. Der Auftraggeber ist begünstigter Dritter in dem zu seinen Gunsten zwischen Substituenten und Substituten geschlossenen Auftragsverhältnis (SZ 35/130, Stanzl in Klang 2. Auflage IV/1 S 828 ff). Der Machthaber ist aber gegenüber dem Auftraggeber zur Unterrichtung des Substituten verpflichtet (Stanzl am angeführten Ort S 829).« **RS0104481** (`ECLI:AT:OGH0002:1996:RS0104481`, 6 Entscheidungen, zuletzt 4 Ob 229/23i, 19. 3. 2024): »Der Substitut hat den Auftrag im Gegensatz zum Gehilfen in eigener Verantwortung, wenn auch nach den ihm von dem ersten Beauftragten mitgegebenen Weisungen, auszuführen; er unterstützt den Beauftragten nicht nur bei seiner Tätigkeit, sondern handelt selbständig, dh er entscheidet selbst über die zur Durchführung erforderlichen Maßnahmen und tritt daher bei der Ausführung an die Stelle des ersten Beauftragten.« **RS0019417** (`ECLI:AT:OGH0002:1967:RS0019417`, 8 Entscheidungen, zuletzt 4 Ob 229/23i): »Der Substitut eines Notars ist kein Erfüllungsgehilfe, da er von der Aufsicht des Substituenten unabhängig ist. Der Substituent haftet daher nur für culpa in eligendo.« **RS0025325** (`ECLI:AT:OGH0002:1954:RS0025325`, 3 Entscheidungen, zuletzt 10 Ob 119/07h, 10. 3. 2008): »Ein praktischer Arzt haftet für den von ihm bestellten Urlaubsvertreter weder nach § 1313 a, noch nach § 1315 ABGB sondern lediglich nach § 1010 ABGB.« Die Rechtssätze bestätigen die Haftungsbeschränkung auf das Auswahlverschulden für den Substituten; die Abgrenzung zum Gehilfen ist nicht modelliert.
* **§ 1011, OGH RS0110235** (`ECLI:AT:OGH0002:1998:RS0110235`, 3 Entscheidungen, zuletzt 7 Ob 221/14x, 30. 4. 2015): »Wird zwei Rechtsanwälten gemeinsam ein Mandat für die Führung eines Prozesses erteilt, entsteht auf ihrer Seite ein Gesamtschuldverhältnis. § 1011 ABGB ist auf die gemeinsame Auftragserteilung an zwei Rechtsanwälte nicht anwendbar. Mangels gegenteiliger Vereinbarung wird durch den Tod eines der beiden Rechtsanwälte das Auftragsverhältnis nicht beendet, das Honorar daher - unabhängig von der Beurteilung des Innenverhältnisses - nicht fällig.« Siehe Spannungen. **RS0019388** (`ECLI:AT:OGH0002:1968:RS0019388`, 3 Entscheidungen, zuletzt 5 Ob 33/25a, 3. 6. 2025): »Ist Kollektivvertretung vorgesehen, dann kann nicht einer der Kollektivvertreter von den übrigen generell bevollmächtigt werden.« **RS0019398** (`ECLI:AT:OGH0002:1984:RS0019398`, 4 Entscheidungen, zuletzt 5 Ob 33/25a): »Können Kollektivvertreter gemeinschaftlich einen Dritten wirksam voll, also zur Einzelvertretung bevollmächtigen, müssen sie erst recht einen aus ihrer Mitte durch Ergänzung seiner Vertretungsmacht zur Alleinvertretung befähigen können (Bydlinski in JBl 1983,627 ff).« Beides betrifft die Kollektivvertretung und ist nicht modelliert.
* **§ 1012, OGH RS0019529** (`ECLI:AT:OGH0002:1976:RS0019529`, 58 Entscheidungen, zuletzt 6 Ob 154/25b, 30. 6. 2026): »Zweck der Rechnungslegungspflicht ist es, den Auftraggeber (oder sonst Berechtigten) in die Lage zu versetzen, Herausgabeansprüche oder Schadenersatzansprüche gegen den Beauftragten (oder sonst Rechnungslegungspflichtigen) aus der Geschäftsbesorgung und allenfalls auch Ansprüche aus dem Ausführungsgeschäft gegen den Dritten feststellen und geltend machen zu können. Um diesen Zweck der Rechnungslegung zu erreichen, darf der Umfang der Rechnungslegungspflicht nicht allzusehr eingeschränkt werden; er muss nach der Natur des Geschäftes und den Umständen des Falles auf das Verkehrsübliche abgestellt werden.« **RS0028102** (`ECLI:AT:OGH0002:1975:RS0028102`, 15 Entscheidungen, zuletzt 5 Ob 100/25d, 12. 3. 2026): »Der Anspruch auf Rechnungslegung oder Bucheinsicht verjährt als bloßer Nebenanspruch mit dem Hauptanspruch.« Der Umfang der Rechnungslegung und die Verjährung sind nicht modelliert.
* **§ 1013, OGH RS0019482** (`ECLI:AT:OGH0002:1992:RS0019482`, 2 Entscheidungen, zuletzt 6 Ob 103/20w, 15. 9. 2020): »Unter das Verbot der Geschenkannahme fallen alle Arten von Vorteilen, insbesondere auch Provisionen (SZ 52/158; SZ 43/9).« Siehe Spannungen. **RS0019485** (`ECLI:AT:OGH0002:1989:RS0019485`, 4 Ob 557/89, 12. 9. 1989): »§ 1013 Satz 2 ABGB macht keinen Unterschied danach, ob die Zuwendung von dem dritten Geschäftspartner oder einer anderen Person kommt.« **RS0019471** (`ECLI:AT:OGH0002:1992:RS0019471`, 2 Entscheidungen, zuletzt 9 ObA 292/92, 16. 12. 1992): »An die Stelle der ‘Armenkasse‘ ist der Bezirksfürsorgeverband getreten.« **RS0029041** (`ECLI:AT:OGH0002:1989:RS0029041`, 2 Entscheidungen, zuletzt 3 Ob 13/99d, 20. 9. 2000): »Es ist ein allgemeines Rechtsprinzip, das in einer größeren Anzahl gesetzlicher, insbesondere auch zivilrechtlicher, Regelungen (§ 1013 ABGB, § 5 HVG, § 13 AngG) Ausdruck gefunden hat, daß die Bestechung und Zahlung von Schmiergeldern zum Zweck, jemanden von der Erfüllung seiner vertraglichen Pflichten abzuhalten, rechtswidrig ist.« Die Zuwendung an den Bezirksfürsorgeverband ist nicht modelliert.

## Spannungen

### § 1011: Mehrere Bevollmächtigte und gemeinsames Mandat an zwei Rechtsanwälte
**Art:** Einschränkung

**Wortlaut:** § 1011 „Wird mehreren Bevollmächtigten zugleich ein Geschäft aufgetragen; so ist die Mitwirkung Aller zur Gültigkeit des Geschäftes, und Verpflichtung des Machtgebers nothwendig; wenn nicht ausdrücklich Einem oder Mehreren aus ihnen die volle Befugniß in der Vollmacht ertheilt worden ist.“ (`NOR12018740`)

**Rechtsprechung:** OGH RS0110235 (zuletzt 7 Ob 221/14x, 30. 4. 2015): »Wird zwei Rechtsanwälten gemeinsam ein Mandat für die Führung eines Prozesses erteilt, entsteht auf ihrer Seite ein Gesamtschuldverhältnis. § 1011 ABGB ist auf die gemeinsame Auftragserteilung an zwei Rechtsanwälte nicht anwendbar. Mangels gegenteiliger Vereinbarung wird durch den Tod eines der beiden Rechtsanwälte das Auftragsverhältnis nicht beendet, das Honorar daher - unabhängig von der Beurteilung des Innenverhältnisses - nicht fällig.«

**Modell:** Das Modell hält zwei Lesarten (`LesartMehrere` des Moduls): Nach dem Wortlaut verlangt § 1011 die Mitwirkung Aller, sofern nicht einem ausdrücklich die volle Befugnis erteilt ist; nach der Rechtsprechung ist § 1011 auf das gemeinsame Mandat an zwei Rechtsanwälte nicht anwendbar. Die Lesarten weichen nur in diesem Fall ab (`lesarten_mehrere_weichen_nur_ab`, `anwaltsmandat_beispiel`).

### § 1013: Geschenke und alle Arten von Vorteilen
**Art:** Ergänzung

**Wortlaut:** § 1013 „Gewalthaber sind, außer dem im §. 1004 enthaltenen Falle, nicht befugt, ihrer Bemühung wegen eine Belohnung zu fordern. Es ist ihnen nicht erlaubt, ohne Willen des Machtgebers in Rücksicht auf die Geschäftsverwaltung von einem Dritten Geschenke anzunehmen. Die erhaltenen werden zur Armen-Casse eingezogen.“ (`NOR12018742`)

**Rechtsprechung:** OGH RS0019482 (zuletzt 6 Ob 103/20w, 15. 9. 2020): »Unter das Verbot der Geschenkannahme fallen alle Arten von Vorteilen, insbesondere auch Provisionen (SZ 52/158; SZ 43/9).« Dazu RS0123047 (zuletzt 3 Ob 108/26t): »Unter das Verbot der Geschenkannahme fallen alle Arten von Vorteilen, insbesondere auch Provisionen.«

**Modell:** Das Modell hält zwei Lesarten (`LesartZuwendung` des Moduls): Nach dem Wortlaut erfasst Satz 2 nur Geschenke, nach der Rechtsprechung alle Arten von Vorteilen, auch Provisionen. Die Lesarten weichen nur bei Zuwendungen ab, die kein Geschenk sind, wenn der Machtgeber nicht zugestimmt hat (`lesarten_zuwendung_weichen_nur_ab`, `provision_beispiel`).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 1009 Satz 2 sagt „mit der Natur des Geschäftes nothwendig verbunden, oder der erklärten Absicht des Machtgebers gemäß“; was das im Einzelnen ist, sagen die gelesenen Rechtssätze nicht. Das Modell führt beide Merkmale als Wertungen und nimmt an, dass eines genügt (Wortlaut „oder“).
* § 1010 sagt „ohne Noth“; ob das gleichbedeutend mit ‚nicht durch die Umstände unvermeidlich‘ ist, sagt der Wortlaut nicht. Das Modell setzt beides gleich (Annahme 2).
* § 1011 sagt „ausdrücklich Einem oder Mehreren aus ihnen die volle Befugniß in der Vollmacht ertheilt“; wie zu zählen ist, wenn einige Mitwirkende die volle Befugnis haben, sagt der Wortlaut nicht. Das Modell lässt es genügen, dass ein Mitwirkender die volle Befugnis hat (Annahme 3).
* § 1013 Satz 3 sagt „zur Armen-Casse eingezogen“. RS0019471 sagt, an die Stelle der „Armenkasse“ sei der Bezirksfürsorgeverband getreten; wer heute der Empfänger ist, ist nicht abgefragt und nicht modelliert. RS0123047 sagt außerdem, der Herausgabeanspruch des Geschäftsherrn nach § 1009 gehe dem Anspruch der Armenkasse vor; das Modell führt nur die Einziehungsvoraussetzung.

## Befunde

* **§ 1009 Satz 2 und 3: Ein Mittel ist befugt, wenn es mit dem Geschäft notwendig verbunden oder der erklärten Absicht des Machtgebers gemäß ist; ein Merkmal genügt. Überschreitet der Gewalthaber die Grenzen der Vollmacht, haftet er für die Folgen, außer das Mittel war befugt (`mittel_befugt_ein_merkmal_genuegt`, `haftung_ueberschreitung`).**
* **§ 1010: Wer das Geschäft ohne Not einem Dritten aufträgt, haftet für den Erfolg; ausdrückliche Gestattung oder Unvermeidlichkeit beschränken die Haftung auf das Auswahlverschulden (`gestattung_beschraenkt_haftung`, `ohne_gestattung_nach_umstaenden`).**
* **§ 1011: Die Mitwirkung Aller ist nötig, wenn nicht einem Mitwirkenden die volle Befugnis ausdrücklich erteilt wurde; nach der Rechtsprechung gilt das nicht beim gemeinsamen Mandat an zwei Rechtsanwälte (`mitwirkung_aller`, `volle_befugnis_genuegt`, `lesarten_mehrere_weichen_nur_ab`, `anwaltsmandat_beispiel`).**
* **§ 1012: Die Pflicht zur Vorlage der Rechnungen hängt nur vom Verlangen des Machtgebers ab, nicht vom Verschulden (`rechnung_unabhaengig_vom_verschulden`).**
* **§ 1013: Eine Belohnung darf der Gewalthaber nur im Fall des § 1004 fordern; eine ohne Willen des Machtgebers angenommene Zuwendung wird nach dem Wortlaut nur bei Geschenken, nach der Rechtsprechung bei jeder Art von Vorteil eingezogen (`belohnung_nur_bei_entgelt`, `mit_willen_nichts_eingezogen`, `lesarten_zuwendung_weichen_nur_ab`, `provision_beispiel`).**

**Annahmen:** (1) Die Tatsachen (etwa ob die Handlung innerhalb der Grenzen der Vollmacht liegt, ob die Bestellung ausdrücklich gestattet war, ob der Machtgeber verlangt oder zugestimmt hat, die Zahl der Bevollmächtigten) sind Eingaben; unbestimmte Rechtsbegriffe („mit der Natur des Geschäftes nothwendig verbunden“, „erklärte Absicht“, „unvermeidlich“, „Verschulden“) sind Wertungen (`ja`, `nein`, `offen`). (2) „Ohne Noth“ in § 1010 wird als ‚nicht durch die Umstände unvermeidlich‘ gelesen. (3) Bei § 1011 genügt, dass die Zahl der Mitwirkenden der Zahl der Bevollmächtigten entspricht oder dass mindestens ein Mitwirkender ausdrücklich die volle Befugnis hat; die Mitwirkenden sind nach ihrer Zahl erfasst, nicht einzeln. (4) Die Lesarten zu § 1011 und § 1013 sind Parameter der Funktionen; welche gilt, entscheidet das Modell nicht. (5) Die Haftung nach § 1009 Satz 3 und § 1012 ist nur dem Grunde nach modelliert, nicht der Höhe nach.

## Nicht modelliert

* § 1009 Satz 1: Die Pflicht, das Geschäft dem Versprechen und der Vollmacht gemäß emsig und redlich zu besorgen und den Nutzen dem Machtgeber zu überlassen, die Herausgabe persönlicher Vorteile und Retrozessionen (RS0123047), ihre Verneinung bei rein faktischer Tätigkeit (RS0153229), die Rechtsnatur des Herausgabeanspruchs und die Verjährung (RS0019312, RS0019397).
* § 1010: Die Abgrenzung des Substituten vom Erfüllungsgehilfen (RS0019399, RS0104481, RS0019417), die Haftung von Ärzten und Notaren für Vertreter (RS0025325, RS0019417), die Höhe des Schadens.
* § 1011: Die Kollektivvertretung bei Gesellschaften und Vereinen (RS0019388, RS0019398), der Tod eines von zwei Rechtsanwälten und die Fälligkeit des Honorars (RS0110235).
* § 1012: Die Höhe des Schadens, der Umfang der Rechnungslegung nach dem Verkehrsüblichen (RS0019529), die Verjährung des Anspruchs auf Rechnungslegung (RS0028102).
* § 1013: Die Höhe der Belohnung, der Empfänger des Eingezogenen (RS0019471), der Vorrang des Herausgabeanspruchs nach § 1009 (RS0123047), Zuwendungen von anderen Personen als dem Geschäftspartner (RS0019485) und Bestechung und Schmiergelder als allgemeines Rechtsprinzip (RS0029041).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1009–1013 ABGB, OGH RS0123047, RS0110235, RS0019482 | `haftung_ueberschreitung`, `mitwirkung_aller`, `lesarten_mehrere_weichen_nur_ab`, `lesarten_zuwendung_weichen_nur_ab`

namespace AustrianLawLean.ABGB.GewalthaberPflichten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Befugnis und Überschreitung der Vollmacht (§ 1009) -/

/-- § 1009 Satz 2: Der Gewalthaber ist, auch bei beschränkter Vollmacht, berechtigt, alle Mittel anzuwenden, die mit der Natur des Geschäftes notwendig verbunden oder der erklärten Absicht des Machtgebers gemäß sind. -/
def mittelBefugt1009 (notwendigVerbunden erklaerterAbsichtGemaess : Wertung) : Wertung :=
  notwendigVerbunden.oder erklaerterAbsichtGemaess

/-- § 1009 Satz 3: Überschreitet der Gewalthaber die Grenzen der Vollmacht, so haftet er für die Folgen. Die Handlung liegt innerhalb der Grenzen der Vollmacht (`innerhalbGrenzen`) oder ist ein befugtes Mittel nach Satz 2. Ergebnis: `ja` = der Gewalthaber haftet für die Folgen (ob und in welcher Höhe, ist nicht modelliert); `nein` = nicht nach § 1009 Satz 3. -/
def haftetFuerFolgen1009 (innerhalbGrenzen : Bool) (mittelBefugt : Wertung) : Wertung :=
  if innerhalbGrenzen then .nein else mittelBefugt.nicht

/-- **Befund (§ 1009 Satz 2):** Ein Mittel ist befugt, wenn es mit dem Geschäft notwendig verbunden oder der erklärten Absicht des Machtgebers gemäß ist; ein Merkmal genügt. -/
theorem mittel_befugt_ein_merkmal_genuegt :
    mittelBefugt1009 .ja .nein = .ja ∧ mittelBefugt1009 .nein .ja = .ja ∧ mittelBefugt1009 .nein .nein = .nein ∧
    mittelBefugt1009 .nein .offen = .offen := by
  decide

/-- **Befund (§ 1009 Satz 3):** Außerhalb der Grenzen haftet der Gewalthaber, außer das Mittel ist befugt; bei offener Befugnis bleibt es offen; innerhalb der Grenzen haftet er nicht nach Satz 3. -/
theorem haftung_ueberschreitung :
    haftetFuerFolgen1009 false .nein = .ja ∧ haftetFuerFolgen1009 false .ja = .nein ∧ haftetFuerFolgen1009 false .offen = .offen ∧
    haftetFuerFolgen1009 true .nein = .nein := by
  decide

/-! ## Übertragung auf einen Dritten (§ 1010) -/

/-- § 1010: Trägt der Gewalthaber das Geschäft ohne Not einem Dritten auf, so haftet er ganz allein für den Erfolg. Wird ihm aber die Bestellung eines Stellvertreters in der Vollmacht ausdrücklich gestattet oder ist sie durch die Umstände unvermeidlich, so verantwortet er nur ein bei der Auswahl der Person begangenes Verschulden. Ergebnis `ja`: Der Gewalthaber haftet für den Erfolg; `nein`: nur für Auswahlverschulden. Das Modell setzt „ohne Not“ mit ‚nicht durch die Umstände unvermeidlich‘ gleich (Annahme 2). -/
def haftetFuerErfolg1010 (ausdruecklichGestattet : Bool) (unvermeidlich : Wertung) : Wertung :=
  if ausdruecklichGestattet then .nein else unvermeidlich.nicht

/-- **Befund (§ 1010):** Ausdrückliche Gestattung beschränkt die Haftung auf das Auswahlverschulden, unabhängig von der Unvermeidlichkeit. -/
theorem gestattung_beschraenkt_haftung (u : Wertung) : haftetFuerErfolg1010 true u = .nein := by
  simp [haftetFuerErfolg1010]

/-- **Befund (§ 1010):** Ohne Gestattung haftet der Gewalthaber für den Erfolg, wenn die Übertragung vermeidbar war, und nur für Auswahlverschulden, wenn sie unvermeidlich war; ist das offen, bleibt es offen. -/
theorem ohne_gestattung_nach_umstaenden :
    haftetFuerErfolg1010 false .nein = .ja ∧ haftetFuerErfolg1010 false .ja = .nein ∧ haftetFuerErfolg1010 false .offen = .offen := by
  decide

/-! ## Mehrere Bevollmächtigte (§ 1011) -/

/-- Lesart zu § 1011: Wortlaut oder mit RS0110235. -/
inductive LesartMehrere where
  | wortlaut
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Ergebnis zu § 1011. -/
inductive Mitwirkung where
  /-- Die Mitwirkung genügt § 1011: alle haben mitgewirkt, oder ein Mitwirkender hat die volle Befugnis. -/
  | genuegt
  /-- Die Mitwirkung Aller fehlt, und keinem Mitwirkenden wurde ausdrücklich die volle Befugnis erteilt: das Geschäft ist nach § 1011 nicht gültig und verpflichtet den Machtgeber nicht. -/
  | fehlt
  /-- § 1011 ist nach der Rechtsprechung auf diesen Fall nicht anzuwenden (gemeinsames Mandat an zwei Rechtsanwälte, RS0110235). -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- § 1011: Wird mehreren Bevollmächtigten zugleich ein Geschäft aufgetragen, so ist die Mitwirkung Aller zur Gültigkeit des Geschäftes und zur Verpflichtung des Machtgebers notwendig, wenn nicht ausdrücklich Einem oder Mehreren aus ihnen die volle Befugnis in der Vollmacht erteilt worden ist. `anzahl`: Zahl der Bevollmächtigten; `mitwirkende`: wie viele haben mitgewirkt; `mitwirkendeMitVollerBefugnis`: wie viele der Mitwirkenden haben ausdrücklich die volle Befugnis (Annahme 3). `gemeinsamesAnwaltsmandat`: zwei Rechtsanwälten wurde ein Mandat gemeinsam erteilt. -/
def mitwirkung1011 (l : LesartMehrere) (gemeinsamesAnwaltsmandat : Bool) (anzahl mitwirkende mitwirkendeMitVollerBefugnis : Nat) : Mitwirkung :=
  if l = .mitRechtsprechung ∧ gemeinsamesAnwaltsmandat = true then .nichtAnwendbar
  else if mitwirkende = anzahl ∨ 1 ≤ mitwirkendeMitVollerBefugnis then .genuegt else .fehlt

/-- **Befund (§ 1011):** Haben alle Bevollmächtigten mitgewirkt, genügt die Mitwirkung; hat nicht Jeder mitgewirkt und keiner die ausdrücklich erteilte volle Befugnis, fehlt sie (Grenze: einer weniger). -/
theorem mitwirkung_aller (l : LesartMehrere) (n : Nat) :
    mitwirkung1011 l false (n + 2) (n + 2) 0 = .genuegt ∧ mitwirkung1011 l false (n + 2) (n + 1) 0 = .fehlt := by
  cases l <;> simp [mitwirkung1011]

/-- **Befund (§ 1011):** Mit einem Mitwirkenden, dem ausdrücklich die volle Befugnis erteilt wurde, genügt die Mitwirkung auch ohne die Übrigen. -/
theorem volle_befugnis_genuegt (l : LesartMehrere) (n : Nat) :
    mitwirkung1011 l false (n + 2) 1 1 = .genuegt := by
  cases l <;> simp [mitwirkung1011]

/-- **Befund (Lesarten zu § 1011):** Die Lesarten weichen nur beim gemeinsamen Mandat an zwei Rechtsanwälte ab. -/
theorem lesarten_mehrere_weichen_nur_ab (g : Bool) (a m v : Nat)
    (h : mitwirkung1011 .wortlaut g a m v ≠ mitwirkung1011 .mitRechtsprechung g a m v) : g = true := by
  cases g <;> simp_all [mitwirkung1011]

/-- Beispiel (Spannung zu RS0110235): Zwei Rechtsanwälte haben gemeinsam ein Mandat, nur einer wirkt mit: nach dem Wortlaut fehlt die Mitwirkung, nach der Rechtsprechung ist § 1011 nicht anwendbar. -/
theorem anwaltsmandat_beispiel :
    mitwirkung1011 .wortlaut true 2 1 0 = .fehlt ∧ mitwirkung1011 .mitRechtsprechung true 2 1 0 = .nichtAnwendbar := by
  decide

/-! ## Schadenersatz und Rechnungslegung (§ 1012) -/

/-- § 1012 (erster Teil): Der Gewalthaber ist schuldig, dem Machtgeber den durch sein Verschulden verursachten Schaden zu ersetzen. Ergebnis `ja`: ersatzpflichtig dem Grunde nach (Verschulden ist Wertung); die Höhe ist nicht modelliert. -/
def ersatzpflichtig1012 (verschuldet : Wertung) : Wertung := verschuldet

/-- § 1012 (zweiter Teil): Der Gewalthaber ist schuldig, die bei dem Geschäft vorkommenden Rechnungen, so oft der Machtgeber es verlangt, vorzulegen. -/
def rechnungVorzulegen1012 (machtgeberVerlangt : Bool) : Bool := machtgeberVerlangt

/-- **Befund (§ 1012):** Die Pflicht zur Vorlage der Rechnungen hängt nur vom Verlangen des Machtgebers ab, nicht vom Verschulden. -/
theorem rechnung_unabhaengig_vom_verschulden (v : Wertung) :
    rechnungVorzulegen1012 true = true ∧ rechnungVorzulegen1012 false = false ∧ ersatzpflichtig1012 v = v := by
  simp [rechnungVorzulegen1012, ersatzpflichtig1012]

/-! ## Belohnung und Geschenke (§ 1013) -/

/-- § 1013 Satz 1: Gewalthaber sind, außer in dem in § 1004 enthaltenen Fall, nicht befugt, ihrer Bemühung wegen eine Belohnung zu fordern. Ergebnis: `ja`, wenn der Vertrag nach § 1004 entgeltlich ist (Belohnung ist zu fordern), `nein` sonst. -/
def belohnungFordern1013 (ausdruecklichBedungen : Bool) (stillschweigendNachStand : Wertung) : Wertung :=
  AustrianLawLean.ABGB.Bevollmaechtigung.entgeltlich1004 ausdruecklichBedungen stillschweigendNachStand

/-- Art der Zuwendung eines Dritten an den Gewalthaber. -/
inductive Zuwendung where
  /-- Ein Geschenk (Wortlaut von § 1013 Satz 2). -/
  | geschenk
  /-- Eine Provision. -/
  | provision
  /-- Ein sonstiger Vorteil. -/
  | sonstigerVorteil
  deriving DecidableEq, Repr

/-- Lesart zu § 1013 Satz 2: Wortlaut (Geschenke) oder mit RS0019482 (alle Arten von Vorteilen). -/
inductive LesartZuwendung where
  | wortlaut
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 1013 Sätze 2 und 3: Es ist dem Gewalthaber nicht erlaubt, ohne Willen des Machtgebers in Rücksicht auf die Geschäftsverwaltung von einem Dritten Geschenke anzunehmen; die erhaltenen werden eingezogen. Ergebnis: Wird die Zuwendung nach § 1013 eingezogen? Nur, wenn sie ohne Willen des Machtgebers angenommen wurde (Satz 2) und von der erfassten Art ist. Der Vorrang des Herausgabeanspruchs des Geschäftsherrn nach § 1009 vor dem Anspruch der Armenkasse (RS0123047) ist nicht modelliert. -/
def eingezogen1013 (l : LesartZuwendung) (z : Zuwendung) (ohneWillenDesMachtgebers : Bool) : Bool :=
  ohneWillenDesMachtgebers &&
    (match l, z with
     | .wortlaut, .geschenk => true
     | .wortlaut, _ => false
     | .mitRechtsprechung, _ => true)

/-- **Befund (§ 1013 Satz 1):** Eine Belohnung fordern darf der Gewalthaber nur im Fall des § 1004: bei ausdrücklicher Vereinbarung oder stillschweigender nach dem Stande; sonst (unentgeltlicher Vertrag) nicht. -/
theorem belohnung_nur_bei_entgelt :
    belohnungFordern1013 true .nein = .ja ∧ belohnungFordern1013 false .ja = .ja ∧ belohnungFordern1013 false .nein = .nein := by
  decide

/-- **Befund (§ 1013 Sätze 2 und 3):** Hat der Machtgeber der Annahme zugestimmt, wird nichts eingezogen, in beiden Lesarten und für jede Art der Zuwendung. -/
theorem mit_willen_nichts_eingezogen (l : LesartZuwendung) (z : Zuwendung) :
    eingezogen1013 l z false = false := by
  simp [eingezogen1013]

/-- **Befund (Lesarten zu § 1013):** Die Lesarten weichen nur ab, wenn die Zuwendung kein Geschenk ist und der Machtgeber nicht zugestimmt hat. -/
theorem lesarten_zuwendung_weichen_nur_ab (z : Zuwendung) (w : Bool)
    (h : eingezogen1013 .wortlaut z w ≠ eingezogen1013 .mitRechtsprechung z w) : z ≠ .geschenk ∧ w = true := by
  cases z <;> cases w <;> simp_all [eingezogen1013]

/-- Beispiel (Spannung zu RS0019482): Eine Provision, die der Gewalthaber vom Dritten ohne Willen des Machtgebers erhält. -/
theorem provision_beispiel :
    eingezogen1013 .wortlaut .provision true = false ∧ eingezogen1013 .mitRechtsprechung .provision true = true ∧
    eingezogen1013 .wortlaut .geschenk true = true := by
  decide

end AustrianLawLean.ABGB.GewalthaberPflichten
