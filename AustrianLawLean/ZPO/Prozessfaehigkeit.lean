import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Prozessfähigkeit: gesetzliche Vertretung, Ausländer, Nachweis (§§ 1 bis 5 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Zivilprozessordnung (ZPO, Gesetzesnummer `10001699`): § 1 (`NOR40192647`), § 2 (`NOR12020131`), § 2a (`NOR40205009`), § 3 (`NOR12020133`), § 4 (`NOR40192648`), § 5 (`NOR12020135`).

Dieses Modul bildet die Prozessfähigkeit nach den §§ 1 bis 5 ZPO ab.

Zitate:
* **§ 1 ZPO:**
  * § 1 Abs 1 Satz 1: „Eine Person ist insoweit fähig, selbständig vor Gericht als Partei zu handeln (Processfähigkeit), als sie geschäftsfähig ist.“
  * § 1 Abs 1 Satz 2: „Das Vorhandensein dieser Geschäftsfähigkeit, die Nothwendigkeit der Vertretung von Parteien, welchen die Processfähigkeit mangelt, sowie das Erfordernis einer besonderen Ermächtigung zur Processführung oder zu einzelnen Processhandlungen ist, soweit nicht dieses Gesetz abweichende Anordnungen enthält, nach den bestehenden gesetzlichen Bestimmungen zu beurtheilen.“
  * § 1 Abs 2 Satz 1: „Einer Person mangelt es aber in jenen Verfahren an der Prozessfähigkeit, die in den Wirkungsbereich eines Erwachsenenvertreters oder eines Vorsorgebevollmächtigen, dessen Vollmacht bereits wirksam geworden ist, fallen.“
  * § 1 Abs 2 Satz 2: „Zur Vertretung im Verfahren ist nur der gesetzliche Vertreter allein berechtigt; bei mehreren gesetzlichen Vertretern ist dies im Zweifel derjenige, der die erste Verfahrenshandlung setzt.“
* **§ 2 ZPO:**
  * § 2: „Ein mündiger Minderjähriger bedarf in Rechtsstreitigkeiten über Gegenstände, in denen er nach dem bürgerlichen Recht geschäftsfähig ist, nicht der Mitwirkung seines gesetzlichen Vertreters.“
* **§ 2a ZPO:**
  * § 2a: „In Ehesachen (§ 49 Abs. 2 Z 2a JN) sind Personen, die sonst wegen ihrer Minderjährigkeit nur beschränkt geschäftsfähig sind, fähig, selbständig vor Gericht als Partei zu handeln.“
* **§ 3 ZPO:**
  * § 3: „Ein Ausländer, welchem nach dem Rechte seines Landes die Processfähigkeit mangelt, ist vor den inländischen Gerichten als processfähig zu behandeln, wenn ihm nach den im Inlande geltenden gesetzlichen Bestimmungen die Processfähigkeit zukommt.“
* **§ 4 ZPO:**
  * § 4 Abs 1: „Die gesetzlichen Vertreter solcher Parteien, welchen die Processfähigkeit mangelt, müssen mit Beziehung auf den Rechtsstreit prozessfähig sein und haben ihre Vertretungsbefugnis und die im einzelnen Falle etwa noch nöthige besondere Ermächtigung zur Processführung, soweit nicht beides bereits bei Gericht offenkundig ist, bei der ersten Processhandlung urkundlich nachzuweisen, welche sie vor Gericht vornehmen.“
  * § 4 Abs 2: „Die zu einer einzelnen Processhandlung erforderliche besondere Ermächtigung muss in gleicher Weise bei Vornahme dieser Processhandlung nachgewiesen werden.“
* **§ 5 ZPO:**
  * § 5: „Soweit dieses Gesetz nicht unterscheidet, sind dessen Bestimmungen über Parteien auch auf deren gesetzliche Vertreter zu beziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. 12. 2026, Justiz, mit Text, `ris.py judikatur "ZPO §<nr>"`, je Paragraph die ersten zehn Treffer gelesen: § 1 (380 Treffer), § 2 (16), § 2a (0, das heißt nur: unter der Norm „ZPO §2a“ ist nichts verzeichnet), § 3 (6, alle gelesen), § 4 (12), § 5 (4, alle gelesen). Nicht abgefragt: die übrigen Treffer zu §§ 1, 2 und 4, VwGH und VfGH.
* **§ 1, OGH RS0009075** (`ECLI:AT:OGH0002:1979:RS0009075`): »Bei der Prüfung der Geschäftsfähigkeit eines nicht entmündigten Geistesschwachen oder Geisteskranken ist entscheidend, ob er in der Lage ist, die Tragweite des konkreten Rechtsgeschäftes zu« Das Modell rechnet die Geschäftsfähigkeit nicht selbst; sie ist die Wertung `Lage.geschaeftsfaehig`, die dieses Kriterium ausfüllt.
* **§ 1, gelesen, nicht verwertet:** RS0035114, RS0035060, RS0035266 und RS0053149 (Parteibezeichnung und Rechtsnachfolge), RS0009696, RS0023009 und RS0022850 (aktive Legitimation bei Unterhaltspflicht), RS0035423 (Rekurs gegen die Zurückweisung mangels Parteifähigkeit) und RS0032699 (Prozessführungsrecht des Zedenten) betreffen nicht die Prozessfähigkeit der Person.
* **§ 2, OGH RS0048059** (`ECLI:AT:OGH0002:1983:RS0048059`): »Die erweiterte Prozeßfähigkeit des mündigen Minderjährigen, die gemäß § 2 ZPO ausschließlich auf die (rechtsgeschäftliche) Verpflichtungsfähigkeit abgestellt ist, erfaßt nicht Schadenersatzansprüche, selbst wenn sie in einem unmittelbaren tatsächlichen Zusammenhang mit frei verfügbarem Vermögen des Minderjährigen stehen oder« Die erweiterte Prozessfähigkeit nach § 2 knüpft an die Verpflichtungsfähigkeit an; wo der Gegenstand eines Schadenersatzanspruchs nicht von ihr erfasst ist, fehlt die Geschäftsfähigkeit im Gegenstand (Eingabe `Lage.geschaeftsfaehig` auf `nein`).
* **§ 2, OGH RS0111333** (`ECLI:AT:OGH0002:1998:RS0111333`): »Ein mündiger Minderjähriger ist im Leistungsverfahren betreffend die Rentenleistung einer Versehrtenrente nach dem ASVG nicht prozeßfähig.« Ein Sonderfall (ASVG, Leistungsverfahren): `Lage.geschaeftsfaehig` ist dort `nein`.
* **§ 2, OGH RS0035229** (`ECLI:AT:OGH0002:1973:RS0035229`): »Eine - zufolge Fehlens der Voraussetzungen des § 2 ZPO - unwirksame Zustellung an einen Minderjährigen konvalidiert nicht mit den Eintritt seiner Großjährigkeit.« Die Unwirksamkeit einer Zustellung heilt nicht mit der Großjährigkeit; das Modell rechnet keine Zustellung.
* **§ 2, OGH RS0035232** (`ECLI:AT:OGH0002:1965:RS0035232`): »Durch die Bestellung eines (vorläufigen) Beistandes verliert der Pflegebefohlene die Handlungsfähigkeit und Prozeßfähigkeit über den Rahmen des § 2 ZPO und § 4« Zeitlich überholt (Beistand nach der EntmO); das Modell kennt nur die Erwachsenenvertretung (§ 1 Abs 2).
* **§ 2, gelesen, nicht verwertet:** RS0111331, RS0111332 und RS0111334 (ASVG-Leistungsverfahren, Antragsbefugnis nach § 361 Abs 2 ASVG), RS0048258 (Kaufvertrag eines Minderjährigen) und RW0000091, RS0116607 (kein Bezug zu § 2).
* **§ 3, OGH RS0035226** (`ECLI:AT:OGH0002:1978:RS0035226`): »Die Prozeßfähigkeit eines Ausländers ist nach der für ihn günstigeren Norm seines Heimatstaates oder des österreichischen Rechtes zu beurteilen.« Der OGH stellt auf die für den Ausländer günstigere Norm ab; das ist mehr als der Wortlaut (siehe Spannungen), das Modell führt beide Lesarten (`auslaenderWortlaut`, `auslaenderGuenstigkeit`).
* **§ 3, gelesen, nicht verwertet:** RS0035224 und RS0035225 (Verfügungs- und Prozessführungsbefugnis bei Konkurseröffnung im Ausland), RS0009200 (Parteifähigkeit einer ausländischen Personenvereinigung richtet sich nach dem Recht des Heimatstaates), RSP0000058 und RSP0000012 (kein Bezug zu § 3).
* **§ 4, OGH RS0035178** (`ECLI:AT:OGH0002:1977:RS0035178`): »Nur dann, wenn Zweifel darüber aufkommt, ob der als Vertreter Einschreitende tatsächlich nach dem Gesetz die Vertretungsbefugnis besitzt, ist die Vorlage der notwendigen Urkunden aufzutragen und das Vorliegen der Prozessvoraussetzungen zu klären (hier: auf Grund des Akteninhaltes keine Bedenken dagegen, dass die Unterschriften« Das betrifft die Prüfungs- und Auftragspflicht des Gerichts, nicht die Pflicht der Partei (siehe Spannungen); nicht modelliert.
* **§ 4, OGH RS0119784** (`ECLI:AT:OGH0002:2005:RS0119784`): »Das Fehlen einer Zuweisung der Parteirollen durch das Verlassenschaftsgericht ist dem Mangel der Ermächtigung zur Prozessführung (§ 4 ZPO) vergleichbar.« Ein Heilungsversuch mit Fristsetzung ist vor der Zurückweisung zu unternehmen: Das ist § 6 Abs 2, siehe `Prozessfaehigkeitsmangel.vorgehen`.
* **§ 4, gelesen, nicht verwertet:** RS0049197 (neuerliche pflegschaftsbehördliche Genehmigung bei Klagsänderung), RS0013041 und RS0008161 (Vertretung der Verlassenschaft), RS0047977 (keine Ermächtigung des Vaters zur Klage namens des Kindes), RS0122225 (Genehmigung durch einen nach § 6a bestellten Sachwalter im Passivprozess), RS0121677 (doppelrelevante Tatsachen bei der gesetzlichen Vertretung), RS0129579 und RW0000619 (Organstellung des GmbH-Geschäftsführers endet mit dem Verlust der Handlungsfähigkeit): materielle Vertretungsfragen, nicht modelliert.
* **§ 5, OGH RS0035172** (`ECLI:AT:OGH0002:1988:RS0035172`): »Wird in einem Verfahren vom gesetzlichen oder bevollmächtigten Vertreter einer Partei eine Prozesshandlung vorgenommen, so ist im Zweifel, also wenn sich aus dem Inhalt der Erklärung nicht eindeutig etwas anderes ergibt, anzunehmen, dass er als Vertreter der Partei handelt und dass die Prozesshandlung daher dieser zuzurechnen« Das betrifft die Auslegung einer Erklärung des Vertreters; das Modell rechnet keine Erklärungen. § 5 selbst ist als `giltAuchFuerVertreter` modelliert.
* **§ 5, gelesen, nicht verwertet:** RS0075260 (kein Verzicht auf das Rechtsmittel gegen den Bestellungsbeschluss bei aberkannter Prozessfähigkeit).

## Spannungen

### Ausländer: die günstigere Norm
**Art:** Ergänzung

**Wortlaut:** § 3 ZPO „Ein Ausländer, welchem nach dem Rechte seines Landes die Processfähigkeit mangelt, ist vor den inländischen Gerichten als processfähig zu behandeln, wenn ihm nach den im Inlande geltenden gesetzlichen Bestimmungen die Processfähigkeit zukommt.“ (`NOR12020133`).

**Rechtsprechung:** OGH RS0035226: Die Prozessfähigkeit eines Ausländers ist nach der für ihn günstigeren Norm seines Heimatstaates oder des österreichischen Rechtes zu beurteilen.

**Modell:** `auslaenderWortlaut` gibt für den Fall, dass die Prozessfähigkeit nur nach dem Heimatrecht besteht, `Ausgang.nichtGeregelt`; `auslaenderGuenstigkeit` (Rechtsprechung) gibt `ja`. Der Unterschied ist bewiesen (`nur_heimatrecht_wortlaut_und_rechtsprechung`), und der Wortlaut ist in der Rechtsprechung enthalten (`wortlaut_folgt_guenstigkeit`).

### Nachweis der Vertretungsbefugnis: Vorlage der Urkunden nur bei Zweifeln
**Art:** Einschränkung

**Wortlaut:** § 4 Abs 1 ZPO: Die gesetzlichen Vertreter haben ihre Vertretungsbefugnis und die nötige besondere Ermächtigung, soweit nicht beides bereits bei Gericht offenkundig ist, bei der ersten Prozesshandlung urkundlich nachzuweisen (`NOR40192648`).

**Rechtsprechung:** OGH RS0035178: Die Vorlage der notwendigen Urkunden ist nur aufzutragen, wenn Zweifel an der Vertretungsbefugnis des Einschreitenden aufkommen (der Fall betraf ein Grundbuchsgesuch).

**Modell:** `nachweisBefugnis` folgt dem Wortlaut (Pflicht der Partei bei der ersten Prozesshandlung). Die Einschränkung betrifft die Pflicht des Gerichts, die Urkunden aufzutragen; sie ist nicht modelliert. Ein Fehlen des Nachweises trifft deshalb nicht ohne weiteres eine Rechtsfolge.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 1 Abs 1 Satz 1 sagt, die Person sei „insoweit fähig …, als sie geschäftsfähig ist“. Das Modell liest das als Äquivalenz (mit der Geschäftsfähigkeit ist die Prozessfähigkeit gegeben, ohne sie fehlt sie); Satz 2 und § 6 Abs 1 (Mangel der Prozessfähigkeit) stützen das. Als bloße Voraussetzung gelesen wäre der Fall der fehlenden Geschäftsfähigkeit offen.
* § 2a und § 1 Abs 2 Satz 1 können zusammentreffen (beschränkt geschäftsfähiger Minderjähriger unter wirksamer Erwachsenenvertretung in einer Ehesache). Der Wortlaut sagt nicht, was vorgeht: `ehesache_und_vertretung_offen`.
* § 1 Abs 2 Satz 2: Ob ein Zweifel besteht, ist eine Wertung (`alleinVertretungsberechtigt`, Eingabe `zweifel`); ohne Zweifel gilt die Vertretungsregel der jeweiligen Bestellung.
* § 4 Abs 2 sagt, die besondere Ermächtigung sei „in gleicher Weise“ nachzuweisen. Ob auch die Ausnahme der Offenkundigkeit aus Abs 1 gilt, sagt der Wortlaut nicht: `einzelermaechtigung_offenkundig_offen`.
* § 2a nennt Personen, die „sonst wegen ihrer Minderjährigkeit nur beschränkt geschäftsfähig sind“. Ob damit auch Unmündige gemeint sind (die geschäftsunfähig, nicht beschränkt geschäftsfähig sind), sagt § 2a nicht; das Modell setzt die Eingabe `beschraenktWegenMinderjaehrigkeit` und rechnet die Altersstufen nicht.

## Befunde

* **Die Prozessfähigkeit folgt der Geschäftsfähigkeit (`prozessfaehig_gleich_geschaeftsfaehig`, `beispiel_geschaeftsfaehigkeit`):** Ohne Vertretung und ohne Ehesachen-Sonderfall ist die Prozessfähigkeit gleich der Geschäftsfähigkeit im Gegenstand, einschließlich des offenen Ausgangs. Ein mündiger Minderjähriger braucht in Gegenständen, in denen er geschäftsfähig ist, seinen gesetzlichen Vertreter nicht (`muendiger_im_eigenen_gegenstand_ohne_vertreter`), sonst schon (`ohne_geschaeftsfaehigkeit_vertreter_noetig`); bleibt die Geschäftsfähigkeit offen, bleibt auch die Mitwirkung offen (`offene_geschaeftsfaehigkeit_bleibt_offen`).
* **Die Erwachsenenvertretung nimmt die Prozessfähigkeit (`vertretung_nimmt_prozessfaehigkeit`):** Fällt das Verfahren in den Wirkungsbereich einer wirksamen Erwachsenenvertretung oder Vorsorgevollmacht, mangelt die Prozessfähigkeit auch einer geschäftsfähigen Person; ein solcher Vertreter ist deshalb als Vertreter ungeeignet (`vertreter_unter_vertretung_ungeeignet`).
* **Ehesachen (`ehesache_beschraenkt_prozessfaehig`, `keine_ehesache_kein_sonderfall`, `nicht_beschraenkt_kein_sonderfall`):** Beschränkt geschäftsfähige Minderjährige sind in Ehesachen prozessfähig, außerhalb von Ehesachen und ohne die Beschränkung gilt die Regel des Abs 1. Das Zusammentreffen mit der Vertretung ist offen (`ehesache_und_vertretung_offen`).
* **Mehrere gesetzliche Vertreter (`mehrere_im_zweifel_der_erste`, `ein_vertreter_allein`, `kein_vertreter_nichts_geregelt`, `mehrere_ohne_zweifel_nicht_geregelt`, `mehrere_zweifel_offen_offen`):** Ein Vertreter ist allein berechtigt; bei mehreren im Zweifel der, der die erste Handlung setzt, der andere ist dann ausgeschlossen. Ohne Zweifel sagt § 1 nichts.
* **Ausländer (`auslaender_wortlaut_beispiele`, `auslaender_inland_nein_nicht_offen`, `auslaender_heimatrecht_faehig`, `wortlaut_folgt_guenstigkeit`, `nur_heimatrecht_wortlaut_und_rechtsprechung`):** Der Wortlaut ordnet nur den Fall an, dass dem Ausländer die Prozessfähigkeit nach dem Heimatrecht fehlt und nach inländischem Recht zukommt. Fehlt sie nach inländischem Recht, ist das Ergebnis nicht offen (feststehend schlägt offen).
* **Nachweis (`nachweis_erste_handlung_urkundlich`, `nachweis_spaetere_handlung_nicht_geregelt`, `nachweis_offenkundig_entfaellt`, `nachweis_nur_eines_offenkundig`, `einzelermaechtigung_urkundlich`, `einzelermaechtigung_offenkundig_offen`, `einzelermaechtigung_nicht_erforderlich`):** Bei der ersten Prozesshandlung ist urkundlich nachzuweisen; der Nachweis entfällt nur, wenn Vertretungsbefugnis und Ermächtigung beide offenkundig sind (zwei getrennte Wertungen, `offen` bleibt `offen`); für spätere Handlungen ordnet Abs 1 nichts an, auch bei Offenkundigkeit nicht. Die einzelne besondere Ermächtigung ist bei der Handlung nachzuweisen, ob bei Offenkundigkeit auch, ist offen.
* **Vertreter wie Parteien (`vertreter_wie_partei`, `vertreter_unterschied_nicht_geregelt`):** § 5 gilt, soweit das Gesetz nicht unterscheidet; wo es unterscheidet, sagt § 5 nichts.
* **Monotonie:** `alleinVertretungsberechtigt_monoton`, `auslaenderWortlaut_monoton` und `ausWertung_monoton` (Schnittstelle `Grundlagen.WertungSchnittstelle`): Wird eine offene Wertung entschieden, ändert sich ein entschiedener Ausgang nicht.

**Annahmen:**
* Alle Tatsachen sind Eingaben ohne Voreinstellung (`Lage`, Anzahl der Vertreter, Offenkundigkeit); Wertungen sind `Wertung` (Geschäftsfähigkeit im Gegenstand, Zweifel, Prozessfähigkeit nach Heimat- und Inlandsrecht).
* Die Geschäftsfähigkeit selbst (Altersstufen, Unmündigkeit, Mündigkeit) ist Sache des bürgerlichen Rechts (§ 1 Abs 1 Satz 2) und hier Eingabe.
* `Ausgang` ist der gemeinsame Ergebnistyp der Verfahrensregeln dieses Pakets: `besteht`, `ausgeschlossen`, `nichtGeregelt` (kein Umkehrschluss) und `offen`.

## Mutationstest

`tools/mutiere.py`: 44 Mutanten, 38 gültig, 35 getötet, 3 überlebt, 6 ungültig. Sätze ohne brechenden Mutanten (4 von 34: `ausWertung_monoton`, `muendiger_im_eigenen_gegenstand_ohne_vertreter`, `beispiel_geschaeftsfaehigkeit`, `mehrere_zweifel_offen_offen`). Die drei Überlebenden vertauschen die Argumente von `Wertung.und` (`auslaenderWortlaut`, `nachweisBefugnis`) und `Wertung.oder` (`auslaenderGuenstigkeit`); beide sind kommutativ (`Grundlagen.Wertung`), die Mutanten sind gleichwertig. Die Sätze ohne brechenden Mutanten sind Beispielsätze zu Definitionen, deren Mutanten andere Sätze desselben Moduls brechen, und allgemeine Monotonie- und Aussagesätze, die kein Mutant des Werkzeugs verletzt; weitere Prüfung ist nicht erfolgt. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig oder eine Negation geändert) und von einem Satz des Moduls gebrochen: `vertreterMitwirkungNoetig`.

## Nicht modelliert

* Die besondere Ermächtigung zur Prozessführung (Teil von § 1 Abs 1 Satz 2): Verweisung auf die bestehenden gesetzlichen Bestimmungen; die Ermächtigung (etwa pflegschaftsgerichtliche Genehmigung) ist Sache des bürgerlichen Rechts und des Pflegschaftsrechts. Modelliert ist nur ihr Nachweis (§ 4).
* Die Altersstufen der Geschäftsfähigkeit, die Wirkungsbereiche der Erwachsenenvertretung und die Frage, welche Handlungen das Gericht bei Mangel zurückweist (siehe `Prozessfaehigkeitsmangel`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 5 ZPO, OGH RS0009075, RS0035226, RS0035178 | `prozessfaehig_gleich_geschaeftsfaehig`, `vertretung_nimmt_prozessfaehigkeit`, `ehesache_und_vertretung_offen`, `nur_heimatrecht_wortlaut_und_rechtsprechung`, `nachweis_erste_handlung_urkundlich`

namespace AustrianLawLean.ZPO.Prozessfaehigkeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Der gemeinsame Ausgang der Verfahrensregeln dieses Pakets -/

/-- Ausgang einer Verfahrensregel, die nur etwas anordnet oder zulässt, wenn ihre Voraussetzungen vorliegen: `besteht` (die
    Rechtsfolge der Norm tritt ein oder die Befugnis besteht), `ausgeschlossen` (die Norm schließt es ausdrücklich aus),
    `nichtGeregelt` (die Norm sagt zu diesem Fall nichts; kein Umkehrschluss) und `offen` (eine Wertung ist nicht entschieden).
    Die Module `Prozessfaehigkeitsmangel`, `Streitgenossenschaft`, `Nebenintervention`, `Auktorbenennung`, `Prozessvertretung`
    und `Prozessvollmacht` verwenden denselben Typ. -/
inductive Ausgang where
  /-- Die Rechtsfolge tritt ein, die Befugnis besteht. -/
  | besteht
  /-- Die Norm schließt es ausdrücklich aus. -/
  | ausgeschlossen
  /-- Die Norm regelt den Fall nicht (kein Umkehrschluss). -/
  | nichtGeregelt
  /-- Der Ausgang hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- `Ausgang` als flacher Ergebnistyp mit dem Offen-Ausgang `Ausgang.offen`. -/
instance : Verfeinerbar Ausgang := Verfeinerbar.flach Ausgang.offen

/-- Eine Wertung als Ausgang einer Norm, die nur bei Erfüllung ihrer Voraussetzungen etwas anordnet: `ja` ist `besteht`, `offen` ist
    `offen`, `nein` ist `nichtGeregelt` (die Norm sagt für diesen Fall nichts; kein Umkehrschluss). -/
def Ausgang.ausWertung : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

theorem ausWertung_beispiele :
    Ausgang.ausWertung .ja = .besteht ∧ Ausgang.ausWertung .nein = .nichtGeregelt ∧ Ausgang.ausWertung .offen = .offen := by decide

/-- Die Zuordnung ist monoton (Schnittstelle `Grundlagen.WertungSchnittstelle`). -/
theorem ausWertung_monoton : Monoton Ausgang.ausWertung := by
  intro a b h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h
  · subst h; simp [Ausgang.ausWertung]
  · subst h; simp

/-! ## Prozessfähigkeit (§§ 1, 2, 2a) -/

/-- Die Lage einer Person im Verfahren (alle Felder Pflichtfelder, keine stillen Voreinstellungen). -/
structure Lage where
  /-- Ist die Person in Ansehung des Streitgegenstandes nach dem bürgerlichen Recht geschäftsfähig (§ 1 Abs 1 Satz 1, § 2)?
      Die Geschäftsfähigkeit ist eine Rechtsfrage des bürgerlichen Rechts (§ 1 Abs 1 Satz 2) und hier eine Wertung. -/
  geschaeftsfaehig : Wertung
  /-- Die Person ist nur wegen ihrer Minderjährigkeit beschränkt geschäftsfähig (§ 2a). -/
  beschraenktWegenMinderjaehrigkeit : Bool
  /-- Es handelt sich um eine Ehesache (§ 49 Abs 2 Z 2a JN, § 2a). -/
  ehesache : Bool
  /-- Das Verfahren fällt in den Wirkungsbereich eines Erwachsenenvertreters oder eines Vorsorgebevollmächtigten, dessen
      Vollmacht bereits wirksam geworden ist (§ 1 Abs 2 Satz 1). -/
  imWirkungsbereichEinerVertretung : Bool

/-- Prozessfähigkeit der Person in der Lage `l`.
    * @key p1/abs1/satz1
    Sie ist fähig, soweit sie geschäftsfähig ist (Äquivalenz gelesen: mit der Geschäftsfähigkeit ist die
      Fähigkeit gegeben, ohne sie fehlt sie).
    * @key p1/abs2/satz1
    Fällt das Verfahren in den Wirkungsbereich einer wirksamen Erwachsenenvertretung oder
      Vorsorgevollmacht, mangelt die Prozessfähigkeit, auch bei Geschäftsfähigkeit (feststehend schlägt offen).
    * @key p2a/t1
    In Ehesachen sind Personen, die sonst wegen ihrer Minderjährigkeit nur beschränkt geschäftsfähig sind,
      prozessfähig. Trifft das mit einer wirksamen Vertretung nach Abs 2 zusammen, sagt der Wortlaut nicht, was vorgeht: `offen`. -/
def prozessfaehig (l : Lage) : Wertung :=
  if l.imWirkungsbereichEinerVertretung then
    (if l.ehesache && l.beschraenktWegenMinderjaehrigkeit then .offen else .nein)
  else if l.ehesache && l.beschraenktWegenMinderjaehrigkeit then .ja
  else l.geschaeftsfaehig

/-- Ist die Mitwirkung des gesetzlichen Vertreters nötig? Das ist die Verneinung der Prozessfähigkeit.
    * @key p1/abs1/satz2
    Die Notwendigkeit der Vertretung folgt aus dem Mangel der Prozessfähigkeit; das Vorhandensein der
      Geschäftsfähigkeit richtet sich nach den bestehenden Gesetzen (Eingabe `Lage.geschaeftsfaehig`).
    * @key p2/t1
    Ein mündiger Minderjähriger braucht in Rechtsstreitigkeiten über Gegenstände, in denen er nach bürgerlichem
      Recht geschäftsfähig ist, die Mitwirkung seines gesetzlichen Vertreters nicht (`muendiger_im_eigenen_gegenstand_ohne_vertreter`). -/
def vertreterMitwirkungNoetig (l : Lage) : Wertung := Wertung.nicht (prozessfaehig l)

/-- Ohne Vertretung und ohne Ehesachen-Sonderfall ist die Prozessfähigkeit die Geschäftsfähigkeit (§ 1 Abs 1 Satz 1). -/
theorem prozessfaehig_gleich_geschaeftsfaehig (l : Lage) (hv : l.imWirkungsbereichEinerVertretung = false)
    (hs : (l.ehesache && l.beschraenktWegenMinderjaehrigkeit) = false) :
    prozessfaehig l = l.geschaeftsfaehig := by
  simp [prozessfaehig, hv, hs]

/-- Die Vertretung nach Abs 2 nimmt die Prozessfähigkeit, auch wenn die Person geschäftsfähig ist (§ 1 Abs 2 Satz 1). -/
theorem vertretung_nimmt_prozessfaehigkeit (l : Lage) (hv : l.imWirkungsbereichEinerVertretung = true)
    (hs : (l.ehesache && l.beschraenktWegenMinderjaehrigkeit) = false) : prozessfaehig l = .nein := by
  simp [prozessfaehig, hv, hs]

/-- Nach § 2a prozessfähig in Ehesachen, was immer die Geschäftsfähigkeit im Gegenstand sagt. -/
theorem ehesache_beschraenkt_prozessfaehig (l : Lage) (hv : l.imWirkungsbereichEinerVertretung = false)
    (he : l.ehesache = true) (hb : l.beschraenktWegenMinderjaehrigkeit = true) : prozessfaehig l = .ja := by
  simp [prozessfaehig, hv, he, hb]

/-- Außerhalb von Ehesachen gibt § 2a nichts her: die Prozessfähigkeit bleibt die Geschäftsfähigkeit. -/
theorem keine_ehesache_kein_sonderfall (l : Lage) (hv : l.imWirkungsbereichEinerVertretung = false)
    (he : l.ehesache = false) : prozessfaehig l = l.geschaeftsfaehig := by
  simp [prozessfaehig, hv, he]

/-- Eine nicht beschränkt (wegen Minderjährigkeit) geschäftsfähige Person hat in Ehesachen keinen Sonderfall nach § 2a. -/
theorem nicht_beschraenkt_kein_sonderfall (l : Lage) (hv : l.imWirkungsbereichEinerVertretung = false)
    (hb : l.beschraenktWegenMinderjaehrigkeit = false) : prozessfaehig l = l.geschaeftsfaehig := by
  simp [prozessfaehig, hv, hb]

/-- Trifft die Ehesachen-Regel mit einer wirksamen Vertretung zusammen, ist der Vorrang offen (der Wortlaut sagt nichts). -/
theorem ehesache_und_vertretung_offen (l : Lage) (hv : l.imWirkungsbereichEinerVertretung = true)
    (he : l.ehesache = true) (hb : l.beschraenktWegenMinderjaehrigkeit = true) : prozessfaehig l = .offen := by
  simp [prozessfaehig, hv, he, hb]

/-- § 2: Ein mündiger Minderjähriger, der in Ansehung des Gegenstandes geschäftsfähig ist, braucht den gesetzlichen Vertreter nicht. -/
theorem muendiger_im_eigenen_gegenstand_ohne_vertreter (l : Lage) (hg : l.geschaeftsfaehig = .ja)
    (hv : l.imWirkungsbereichEinerVertretung = false) (hs : (l.ehesache && l.beschraenktWegenMinderjaehrigkeit) = false) :
    vertreterMitwirkungNoetig l = .nein := by
  simp [vertreterMitwirkungNoetig, prozessfaehig, hg, hv, hs, Wertung.nicht]

/-- Fehlt die Geschäftsfähigkeit im Gegenstand (und gibt es keinen Sonderfall), ist die Mitwirkung des Vertreters nötig. -/
theorem ohne_geschaeftsfaehigkeit_vertreter_noetig (l : Lage) (hg : l.geschaeftsfaehig = .nein)
    (hv : l.imWirkungsbereichEinerVertretung = false) (hs : (l.ehesache && l.beschraenktWegenMinderjaehrigkeit) = false) :
    vertreterMitwirkungNoetig l = .ja := by
  simp [vertreterMitwirkungNoetig, prozessfaehig, hg, hv, hs, Wertung.nicht]

/-- Bleibt die Geschäftsfähigkeit offen, bleibt es auch die Mitwirkung des Vertreters. -/
theorem offene_geschaeftsfaehigkeit_bleibt_offen (l : Lage) (hg : l.geschaeftsfaehig = .offen)
    (hv : l.imWirkungsbereichEinerVertretung = false) (hs : (l.ehesache && l.beschraenktWegenMinderjaehrigkeit) = false) :
    vertreterMitwirkungNoetig l = .offen := by
  simp [vertreterMitwirkungNoetig, prozessfaehig, hg, hv, hs, Wertung.nicht]

/-- Die Lage, in der nur die Geschäftsfähigkeit zählt (Muster für die Beispiele). -/
def musterLage (g : Wertung) : Lage :=
  { geschaeftsfaehig := g, beschraenktWegenMinderjaehrigkeit := false, ehesache := false,
    imWirkungsbereichEinerVertretung := false }

/-- Beispiel: Je nach Geschäftsfähigkeit ja, nein oder offen. -/
theorem beispiel_geschaeftsfaehigkeit :
    prozessfaehig (musterLage .ja) = .ja ∧ prozessfaehig (musterLage .nein) = .nein ∧
    prozessfaehig (musterLage .offen) = .offen := by decide

/-! ## Vertretungsbefugnis bei mehreren gesetzlichen Vertretern (§ 1 Abs 2 Satz 2) -/

/-- Ist dieser gesetzliche Vertreter zur Vertretung im Verfahren allein berechtigt?
    @key p1/abs2/satz2
    Zur Vertretung ist nur der gesetzliche Vertreter allein berechtigt; bei mehreren gesetzlichen Vertretern
    ist es im Zweifel derjenige, der die erste Verfahrenshandlung setzt. `zweifel` ist die Wertung, ob die Vertretungsbefugnis
    zweifelhaft ist (ohne Zweifel gilt die Vertretungsregel der jeweiligen Bestellung, nicht diese Auffangregel). -/
def alleinVertretungsberechtigt (anzahlVertreter : Nat) (zweifel : Wertung) (setztErsteHandlung : Bool) : Ausgang :=
  if anzahlVertreter = 0 then .nichtGeregelt
  else if anzahlVertreter = 1 then .besteht
  else
    match zweifel with
    | .ja => if setztErsteHandlung then .besteht else .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

theorem ein_vertreter_allein : alleinVertretungsberechtigt 1 .nein false = .besteht := by decide

theorem kein_vertreter_nichts_geregelt (z : Wertung) (b : Bool) : alleinVertretungsberechtigt 0 z b = .nichtGeregelt := by
  simp [alleinVertretungsberechtigt]

theorem mehrere_im_zweifel_der_erste :
    alleinVertretungsberechtigt 2 .ja true = .besteht ∧ alleinVertretungsberechtigt 2 .ja false = .ausgeschlossen := by decide

theorem mehrere_ohne_zweifel_nicht_geregelt (b : Bool) : alleinVertretungsberechtigt 2 .nein b = .nichtGeregelt := by
  simp [alleinVertretungsberechtigt]

theorem mehrere_zweifel_offen_offen (b : Bool) : alleinVertretungsberechtigt 3 .offen b = .offen := by
  simp [alleinVertretungsberechtigt]

/-- Monotonie: Entscheidet man den Zweifel, verfeinert sich der Ausgang (Schnittstelle `Grundlagen.WertungSchnittstelle`). -/
theorem alleinVertretungsberechtigt_monoton (n : Nat) (b : Bool) :
    Monoton (fun z : Wertung => alleinVertretungsberechtigt n z b) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  by_cases h0 : n = 0
  · subst h0; rcases h with h | h <;> simp [alleinVertretungsberechtigt]
  · by_cases h1 : n = 1
    · subst h1; rcases h with h | h <;> simp [alleinVertretungsberechtigt]
    · rcases z with _ | _ | _ <;> rcases z' with _ | _ | _ <;> simp_all [alleinVertretungsberechtigt] <;> cases b <;> simp

/-! ## Ausländer (§ 3) -/

/-- § 3 nach dem Wortlaut: Ein Ausländer, dem nach dem Recht seines Landes die Prozessfähigkeit mangelt, ist vor inländischen
    Gerichten als prozessfähig zu behandeln, wenn ihm nach den inländischen Bestimmungen die Prozessfähigkeit zukommt.
    `besteht` heißt: als prozessfähig zu behandeln. Alle anderen Fälle regelt § 3 nicht (kein Umkehrschluss: auch wenn dem
    Ausländer die Prozessfähigkeit nur nach seinem Heimatrecht zukommt, sagt § 3 nichts).
    @key p3/t1 -/
def auslaenderWortlaut (faehigNachHeimatrecht faehigNachInland : Wertung) : Ausgang :=
  match Wertung.und (Wertung.nicht faehigNachHeimatrecht) faehigNachInland with
  | .ja => .besteht
  | .offen => .offen
  | .nein => .nichtGeregelt

/-- Die Lesart der Rechtsprechung (OGH RS0035226): Die Prozessfähigkeit eines Ausländers ist nach der für ihn günstigeren Norm
    seines Heimatstaates oder des österreichischen Rechts zu beurteilen (`ja`, wenn eine der beiden Normen sie gibt).
    @key p3/t1 -/
def auslaenderGuenstigkeit (faehigNachHeimatrecht faehigNachInland : Wertung) : Wertung :=
  Wertung.oder faehigNachHeimatrecht faehigNachInland

theorem auslaender_wortlaut_beispiele :
    auslaenderWortlaut .nein .ja = .besteht ∧ auslaenderWortlaut .nein .nein = .nichtGeregelt ∧
    auslaenderWortlaut .ja .ja = .nichtGeregelt ∧ auslaenderWortlaut .ja .nein = .nichtGeregelt ∧
    auslaenderWortlaut .offen .ja = .offen ∧ auslaenderWortlaut .nein .offen = .offen := by decide

/-- Feststehend schlägt offen: Ist die Prozessfähigkeit nach inländischem Recht verneint, ist das Ergebnis nach dem Wortlaut
    nicht offen, auch wenn das Heimatrecht offen ist. -/
theorem auslaender_inland_nein_nicht_offen (h : Wertung) : auslaenderWortlaut h .nein = .nichtGeregelt := by
  cases h <;> rfl

/-- Ist die Prozessfähigkeit nach dem Heimatrecht gegeben, ist § 3 nicht einschlägig. -/
theorem auslaender_heimatrecht_faehig (i : Wertung) : auslaenderWortlaut .ja i = .nichtGeregelt := by
  cases i <;> rfl

/-- Der Wortlaut ist in der Lesart der Rechtsprechung enthalten: Was § 3 als prozessfähig behandelt, ist auch nach der
    günstigeren Norm prozessfähig. -/
theorem wortlaut_folgt_guenstigkeit (h i : Wertung) (hw : auslaenderWortlaut h i = .besteht) :
    auslaenderGuenstigkeit h i = .ja := by
  cases h <;> cases i <;> simp_all [auslaenderWortlaut, auslaenderGuenstigkeit, Wertung.und, Wertung.nicht, Wertung.oder]

/-- Der Unterschied der Lesarten: Nur nach dem Heimatrecht prozessfähig. Der Wortlaut sagt nichts, die Rechtsprechung sagt ja. -/
theorem nur_heimatrecht_wortlaut_und_rechtsprechung :
    auslaenderWortlaut .ja .nein = .nichtGeregelt ∧ auslaenderGuenstigkeit .ja .nein = .ja := by decide

/-- Monotonie von `auslaenderWortlaut` in beiden Wertungen (Schnittstelle). -/
theorem auslaenderWortlaut_monoton :
    Monoton (fun p : Wertung × Wertung => auslaenderWortlaut p.1 p.2) := by
  rintro ⟨a, b⟩ ⟨a', b'⟩ ⟨h1, h2⟩
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases a <;> rcases b <;> rcases a' <;> rcases b' <;> simp_all [auslaenderWortlaut, Wertung.und, Wertung.nicht]

/-! ## Nachweis der Vertretungsbefugnis (§ 4) -/

/-- Wie ist die Vertretungsbefugnis oder Ermächtigung nachzuweisen? -/
inductive Nachweis where
  /-- Bei dieser Prozesshandlung urkundlich nachzuweisen. -/
  | urkundlich
  /-- Entfällt, weil es bei Gericht offenkundig ist. -/
  | entfaellt
  /-- § 4 ordnet hier keinen Nachweis an. -/
  | nichtGeregelt
  /-- Ob die Ausnahme der Offenkundigkeit auch hier gilt, sagt der Wortlaut nicht („in gleicher Weise“). -/
  | offen
  deriving DecidableEq, Repr

/-- Nachweis der Vertretungsbefugnis und der im einzelnen Fall etwa nötigen besonderen Ermächtigung zur Prozessführung durch
    den gesetzlichen Vertreter einer prozessunfähigen Partei.
    @key p4/abs1
    Bei der ersten Prozesshandlung vor Gericht urkundlich nachzuweisen, „soweit nicht beides“ (Vertretungsbefugnis und
    nötige besondere Ermächtigung) bei Gericht offenkundig ist. Beide Offenkundigkeiten sind getrennte Wertungen; der Nachweis
    entfällt nur, wenn beide feststehen (`ja`), ist urkundlich zu führen, wenn eine feststehend nicht offenkundig ist (`nein`;
    „soweit“ lässt den Nachweis des anderen Teils bestehen, das Modell trennt die Teile nicht), und bleibt sonst `offen`. Für
    spätere Handlungen ordnet Abs 1 keinen Nachweis an (`nichtGeregelt`, unabhängig von der Offenkundigkeit). -/
def nachweisBefugnis (ersteProzesshandlung : Bool) (befugnisOffenkundig ermaechtigungOffenkundig : Wertung) : Nachweis :=
  if !ersteProzesshandlung then .nichtGeregelt
  else match Wertung.und befugnisOffenkundig ermaechtigungOffenkundig with
    | .ja => .entfaellt
    | .nein => .urkundlich
    | .offen => .offen

/-- Nachweis der zu einer einzelnen Prozesshandlung erforderlichen besonderen Ermächtigung.
    @key p4/abs2
    Sie muss „in gleicher Weise“ bei Vornahme dieser Prozesshandlung nachgewiesen werden. Ob die Ausnahme der
    Offenkundigkeit aus Abs 1 mit „in gleicher Weise“ gemeint ist, sagt der Wortlaut nicht: `offen` (Rechtsprechung dazu nicht
    gefunden; OGH RS0035178 zum Nachweis bei Zweifeln betrifft die Vorlage der Urkunden bei Zweifel an der Vertretungsbefugnis). -/
def nachweisEinzelermaechtigung (ermaechtigungErforderlich offenkundigBeiGericht : Bool) : Nachweis :=
  if !ermaechtigungErforderlich then .nichtGeregelt
  else if offenkundigBeiGericht then .offen
  else .urkundlich

/-- Ein gesetzlicher Vertreter kann die Partei nur vertreten, wenn er selbst mit Beziehung auf den Rechtsstreit prozessfähig ist.
    @key p4/abs1 -/
def vertreterGeeignet (vertreter : Lage) : Wertung := prozessfaehig vertreter

theorem nachweis_erste_handlung_urkundlich : nachweisBefugnis true .nein .nein = .urkundlich := by decide

theorem nachweis_spaetere_handlung_nicht_geregelt (b e : Wertung) : nachweisBefugnis false b e = .nichtGeregelt := by
  cases b <;> cases e <;> rfl

/-- Der Nachweis entfällt nur bei der ersten Handlung und wenn beides offenkundig ist. -/
theorem nachweis_offenkundig_entfaellt : nachweisBefugnis true .ja .ja = .entfaellt := by decide

/-- Ist nur eines von beiden offenkundig, bleibt der Nachweis (des anderen) urkundlich zu führen; ist eines unentschieden, bleibt es `offen`. -/
theorem nachweis_nur_eines_offenkundig :
    nachweisBefugnis true .ja .nein = .urkundlich ∧ nachweisBefugnis true .nein .ja = .urkundlich ∧
    nachweisBefugnis true .ja .offen = .offen ∧ nachweisBefugnis true .offen .ja = .offen ∧
    nachweisBefugnis true .offen .nein = .urkundlich := by decide

theorem einzelermaechtigung_urkundlich : nachweisEinzelermaechtigung true false = .urkundlich := by decide

theorem einzelermaechtigung_offenkundig_offen : nachweisEinzelermaechtigung true true = .offen := by decide

theorem einzelermaechtigung_nicht_erforderlich (o : Bool) : nachweisEinzelermaechtigung false o = .nichtGeregelt := by
  cases o <;> rfl

/-- Der Vertreter muss prozessfähig sein: Ein Vertreter im Wirkungsbereich einer Erwachsenenvertretung ist es nicht. -/
theorem vertreter_unter_vertretung_ungeeignet (l : Lage) (hv : l.imWirkungsbereichEinerVertretung = true)
    (hs : (l.ehesache && l.beschraenktWegenMinderjaehrigkeit) = false) : vertreterGeeignet l = .nein :=
  vertretung_nimmt_prozessfaehigkeit l hv hs

/-! ## Vertreter wie Parteien (§ 5) -/

/-- § 5: Soweit das Gesetz nicht unterscheidet, gelten seine Bestimmungen über Parteien auch für deren gesetzliche Vertreter.
    Unterscheidet es, sagt § 5 nichts darüber.
    @key p5/t1 -/
def giltAuchFuerVertreter (gesetzUnterscheidet : Bool) : Ausgang :=
  if gesetzUnterscheidet then .nichtGeregelt else .besteht

theorem vertreter_wie_partei : giltAuchFuerVertreter false = .besteht := by decide

theorem vertreter_unterschied_nicht_geregelt : giltAuchFuerVertreter true = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Prozessfaehigkeit
