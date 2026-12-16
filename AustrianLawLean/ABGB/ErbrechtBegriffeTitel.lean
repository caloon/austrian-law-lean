import AustrianLawLean.Grundlagen.Wertung

/-!
# Erbrecht allgemein: Verlassenschaft, Erbrecht, Erbrechtstitel, Erbschaft und Vermächtnis (§§ 531 bis 535 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Achtes Hauptstück „Vom Erbrecht allgemein“: § 531 (`NOR40172815`, „Verlassenschaft“), § 532 (`NOR40172816`, „Erbrecht“), § 533 (`NOR40172817`, „Erbrechtstitel“), § 534 (`NOR40172818`, „Mehrere Berufungsgründe“), § 535 (`NOR40172819`, „Unterschied zwischen Erbschaft und Vermächtnis“). Die §§ 536 und 538 (Todeszeitpunkt) stehen in `TEG.Todeszeitpunkt`, die §§ 539 bis 542 (Erbunwürdigkeit) in `ABGB.Erbunwuerdigkeit`, die Vererblichkeit des Erbrechts und die Erbfähigkeit (§§ 537, 543) in `ABGB.ErbeserbenErbfaehigkeit`, die Rechtsposition der Verlassenschaft (§§ 546 bis 550) in `ABGB.VerlassenschaftRechtsnachfolge`. Das Vermächtnis (§§ 647 ff) steht in `ABGB.TestamentVermaechtnis`, die gesetzliche Erbfolge und der Pflichtteil in `ABGB.Erbrecht`, der Erbvertrag in `ABGB.Erbvertrag`.

Zitate:
* **§ 531 ABGB:** „Die Rechte und Verbindlichkeiten eines Verstorbenen bilden, soweit sie nicht höchstpersönlicher Art sind, dessen Verlassenschaft.“
* **§ 532 ABGB:** „Das Erbrecht ist das absolute Recht, die ganze Verlassenschaft oder einen bestimmten Teil davon zu erwerben. Diejenige Person, der das Erbrecht gebührt, wird Erbe genannt.“
* **§ 533 ABGB:** „Das Erbrecht gründet sich auf einen Erbvertrag, auf den letzten Willen des Verstorbenen oder auf das Gesetz.“
* **§ 534 ABGB:** „Die angeführten Erbrechtstitel können auch nebeneinander bestehen, sodass einem Erben ein bestimmter Teil der Verlassenschaft aus dem letzten Willen, einem anderen ein Teil aus dem Erbvertrag und einem dritten ein Teil aus dem Gesetz gebühren können.“
* **§ 535 ABGB:** „Wird einer Person nicht ein Erbteil, der sich auf die ganze Verlassenschaft bezieht, sondern eine bestimmte Sache, eine oder mehrere Sachen einer Gattung, ein Betrag oder ein Recht zugedacht, so ist das Zugedachte, auch wenn sein Wert einen erheblichen Teil der Verlassenschaft ausmacht, ein Vermächtnis. Diejenige Person, der es hinterlassen wurde, ist nicht Erbe, sondern Vermächtnisnehmer.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 531 (69 Treffer, die ersten zehn gelesen, die übrigen 59 nicht abgefragt), § 532 (4 Treffer, alle gelesen), § 533 (8 Treffer, alle gelesen), § 534 (7 Treffer, alle gelesen), § 535 (31 Treffer, die ersten zehn gelesen, die übrigen 21 nicht abgefragt). Nicht abgefragt: VwGH und VfGH. Etliche der Rechtssätze zu § 531 stammen aus der Zeit vor dem ErbRÄG 2015 (Inkrafttreten 1. 1. 2017) und sind mit „zuletzt“ bis in die Gegenwart bestätigt; ob sie zum jetzigen Wortlaut passen, ist an den Rechtssätzen selbst nicht geprüft.
* **§ 531, OGH RS0114350** (`ECLI:AT:OGH0002:2000:RS0114350`, 2 Ob 281/00p, 25. 10. 2000): »Auch die in § 531 ABGB ansonsten grundsätzlich von der Vererblichkeit ausgenommenen höchstpersönlichen Verbindlichkeiten gehen auf die Erben über, wenn sie sich noch zu Lebzeiten des Erblassers oder doch mit seinem Tod in bestimmter Weise vermögensrechtlich konkretisiert haben; so können auch Unterlassungsansprüche und Duldungsansprüche auf Erben übergehen.« Siehe Spannungen. **RS0012194** (`ECLI:AT:OGH0002:1984:RS0012194`, zuletzt 2018): »Vermögensrechtliche Rechte und Pflichten sind im allgemeinen vererblich.« Das Modell führt sie als Wertung der Konkretisierung (`vermoegensrechtlichKonkretisiert`).
* **§ 531, OGH RS0012206** (`ECLI:AT:OGH0002:1978:RS0012206`, zuletzt 2022): »Der Nachlass existiert als Rechtssubjekt vom Zeitpunkt des Todes des Erblassers bis zum Eigentumserwerb durch den Erben.« Nicht modelliert (siehe `ABGB.VerlassenschaftRechtsnachfolge`, § 546). **RS0116720:** postmortales Persönlichkeitsrecht auf Ehre, Geltendmachung durch nahe Angehörige; **RS0009719, RS0009735:** Bestattung und Grabbenützungsrecht; **RS0007845:** Lebensversicherung zugunsten einer namentlich bezeichneten Person fällt nicht in die Verlassenschaft; **RS0012213, RS0012225, RS0012209, RS0007687:** Arbeitsverhältnis, Nacherbschaft, Gütergemeinschaft, Überlassung an Zahlungs statt. Gelesen, nicht modelliert.
* **§ 532, OGH RS0110949** (`ECLI:AT:OGH0002:1998:RS0110949`, zuletzt 2012): »Das Erbrecht als solches unterliegt keiner Verjährung.« **RS0007935** (`ECLI:AT:OGH0002:1955:RS0007935`, 1955): »Die Erbrechtsnachfolge ist immer eine Gesamtrechtsnachfolge, auch wenn sie nur einen Bruchteil des Nachlasses betrifft. Es ist daher rechtlich nicht möglich, die Erbserklärung auf bestimmte Teile des Nachlaßvermögens zu beschränken.« Das Modell führt es (`erbteilUmfang`). **RS0012203** (`ECLI:AT:OGH0002:1988:RS0012203`): Vor der Einantwortung hafte nur der ruhende Nachlass, nicht der Erbe; nicht modelliert (siehe `ABGB.Erbantritt`). **RS0014971:** Bindung an ein Gutachten eines Schiedsmannes bleibt beim Ableben des Erben vererblich; nicht modelliert.
* **§ 533, OGH RS0010813** (`ECLI:AT:OGH0002:1963:RS0010813`, 1985): »Ein im Grundbuch eingetragenes "Besitzvorrecht" ( Übernahmsrecht ) ist kein Erbrechtstitel und kommt auch keiner Nacherbschaft i.S.d. § 608 ABGB gleich.« **RS0012212** (`ECLI:AT:OGH0002:1970:RS0012212`, 1970): »Das Tiroler Höfegesetz schafft keinen Erbrechtstitel, sondern es enthält nur Erbteilungsvorschriften.« Das Modell führt beides (`istErbrechtstitel`). **RS0012205** (`ECLI:AT:OGH0002:1993:RS0012205`): Das gesetzliche Erbrecht und der auf das Gesetz gestützte Pflichtteilsanspruch stünden zueinander in normverdrängender Konkurrenz, weil die Ansprüche einander ausschlössen; nicht modelliert. **RS0012207, RS0012211, RS0008135, RS0012210, RS0104118** (je gelesen): Klärung der Wirksamkeit einer letztwilligen Verfügung, Dienstbarkeit, Vertretung des Nachlasses, Erbvertrag gegen Testament, Reichsbürgergesetz. Nicht modelliert.
* **§ 534, OGH RS0012229** (`ECLI:AT:OGH0002:1984:RS0012229`, zuletzt 2013): Eine „Abwechslung“ des Erbrechtstitels sei auch noch durch Prozesserklärung im Erbrechtsstreit möglich. **RS0012227, RS0012226, RS0007951, RS0007959, RS0012228, RS0113993** (je gelesen): Verjährungshemmung bei der Erbrechtsklage, Fassung des Urteilsantrags, Gültigkeit des Testaments, Vollstreckungsvertrag. Nicht modelliert (Verfahrensrecht).
* **§ 535, OGH RS0012245** (`ECLI:AT:OGH0002:1964:RS0012245`, zuletzt 2026): »Hinterläßt der Erblasser einer oder mehreren bestimmten Personen alle wesentlichen Stücke seines Vermögens, so liegt im Zweifel eine Erbeinsetzung und kein Vermächtnis vor.« **RS0012246** (`ECLI:AT:OGH0002:1970:RS0012246`, zuletzt 2025): »Erbe kann auch sein, wem nicht ein in bezug auf das Ganze bestimmter Erbteil, sondern nur einzelne Sachen zugedacht worden sind, wenn der Nachlaß zum weitaus überwiegenden Teil oder überhaupt nur aus diesen Sachen besteht ( SZ 35/92, EvBl 1958/106 S 164 ).« **RS0012250** (`ECLI:AT:OGH0002:1960:RS0012250`, zuletzt 2025): »Immer dann, wenn einzelne Sachen oder Rechte - auch ein Unternehmen ist eine Gesamtsache - zugewendet werden, ist im Zweifel ein Vermächtnis anzunehmen.« Siehe Spannungen.
* **§ 535, OGH RS0014968** (`ECLI:AT:OGH0002:1950:RS0014968`, zuletzt 2026): Bei einer letztwilligen Verfügung über einen einzigen bestimmten Gegenstand sei die Frage Testament oder Kodizill danach zu beurteilen, »ob der Erblasser im Zeitpunkt der Errichtung dieser Verfügung auch noch anderes Vermögen besaß oder nicht. Auf seine Vermögensverhältnisse im Zeitpunkt des Todes kommt es nicht an.« **RS0012237** (`ECLI:AT:OGH0002:1983:RS0012237`): Ob Erbeinsetzung oder Vermächtnis gewollt war, sei durch Auslegung zu ermitteln. **RS0012244, RS0012236, RS0012238** (`ECLI:AT:OGH0002:1950:RS0012238`), **RS0127906, RS0012128** (je gelesen): Einzelfallprüfung, Beweislast des Bedachten, Auslegung, Teilungsanordnung, Verbotstafel bei Dienstbarkeit. Nicht modelliert.

## Spannungen

### § 535: Sachzuwendung als Erbeinsetzung
**Art:** Einschränkung

**Wortlaut:** § 535 „Wird einer Person nicht ein Erbteil, der sich auf die ganze Verlassenschaft bezieht, sondern eine bestimmte Sache, eine oder mehrere Sachen einer Gattung, ein Betrag oder ein Recht zugedacht, so ist das Zugedachte, auch wenn sein Wert einen erheblichen Teil der Verlassenschaft ausmacht, ein Vermächtnis.“ (`NOR40172819`)

**Rechtsprechung:** OGH RS0012246 (zuletzt 2 Ob 69/25y, 3. 6. 2025): »Erbe kann auch sein, wem nicht ein in bezug auf das Ganze bestimmter Erbteil, sondern nur einzelne Sachen zugedacht worden sind, wenn der Nachlaß zum weitaus überwiegenden Teil oder überhaupt nur aus diesen Sachen besteht ( SZ 35/92, EvBl 1958/106 S 164 ).« Dazu RS0012245: Bei Zuwendung aller wesentlichen Stücke des Vermögens liege »im Zweifel eine Erbeinsetzung und kein Vermächtnis« vor.

**Modell:** Der Wortlaut macht jede Zuwendung einer Sache, einer Gattungsmenge, eines Betrags oder eines Rechts zum Vermächtnis, auch bei erheblichem Wert (`Lesart535.wortlaut`). Die Rechtsprechung nimmt eine Erbeinsetzung an, wenn der Nachlass weitaus überwiegend oder nur aus den zugewendeten Sachen besteht; das Modell führt es als Wertung (nachlassUeberwiegendZugewendet, `Lesart535.rechtsprechung`). Beide gehen genau dann auseinander, wenn eine Sache zugewendet wird und die Wertung nicht feststehend `nein` ist (`lesarten_535_weichen_ab`). Die gelesenen Rechtssätze stammen großteils aus der Zeit vor dem ErbRÄG 2015; die Rechtssätze sind bis 2026 bestätigt, ob sie mit dem Satzteil „auch wenn sein Wert einen erheblichen Teil der Verlassenschaft ausmacht“ in der geltenden Fassung vereinbar sind, ist hier nicht geprüft.

### § 531: Höchstpersönliche Verbindlichkeiten
**Art:** Einschränkung

**Wortlaut:** § 531 „Die Rechte und Verbindlichkeiten eines Verstorbenen bilden, soweit sie nicht höchstpersönlicher Art sind, dessen Verlassenschaft.“ (`NOR40172815`)

**Rechtsprechung:** OGH RS0114350 (2 Ob 281/00p, 25. 10. 2000): »Auch die in § 531 ABGB ansonsten grundsätzlich von der Vererblichkeit ausgenommenen höchstpersönlichen Verbindlichkeiten gehen auf die Erben über, wenn sie sich noch zu Lebzeiten des Erblassers oder doch mit seinem Tod in bestimmter Weise vermögensrechtlich konkretisiert haben«.

**Modell:** Der Wortlaut nimmt die höchstpersönlichen Rechte und Verbindlichkeiten aus der Verlassenschaft aus (`Lesart531.wortlaut`). Der Rechtssatz lässt höchstpersönliche Verbindlichkeiten übergehen, wenn sie sich vermögensrechtlich konkretisiert haben (`Lesart531.rechtsprechung`); für höchstpersönliche Rechte sagt er nichts, das Modell folgt dort dem Wortlaut. Die Lesarten gehen genau bei einer höchstpersönlichen Verbindlichkeit auseinander, deren Konkretisierung nicht feststehend `nein` ist (`lesarten_531_weichen_ab`). Der Rechtssatz stammt aus der Zeit vor dem ErbRÄG 2015 und bezieht sich auf eine ältere Fassung des § 531; die Übertragbarkeit auf den geltenden Wortlaut ist nicht geprüft.

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 531 sagt „höchstpersönlicher Art“; welche Rechte und Verbindlichkeiten das sind, regelt der Wortlaut nicht. Das Modell nimmt es als Eingabe.
* § 532 sagt „absolutes Recht“; was das Erbrecht gegenüber Dritten bewirkt, regelt § 532 nicht. Das Modell führt nur den Umfang (Ganzes oder Bruchteil).
* § 532 sagt „einen bestimmten Teil davon“; nach RS0007935 ist es ein Bruchteil, nie eine Einzelsache. Das Modell folgt dem (`erbteilUmfang`).
* § 533 nennt drei Titel; ob weitere Titel (Aneignung durch den Bund, § 750 in `ABGB.Erbrecht`) hinzukommen, sagt § 533 nicht. Das Modell führt nur die drei.
* § 534 sagt „nebeneinander“ und nennt Beispiele; wie die Teile zusammenpassen müssen, sagt der Wortlaut nicht. Das Modell prüft nur, dass jeder Teil aus einem Erbrechtstitel stammt und die vergebenen Teile die Verlassenschaft nicht übersteigen (`nebeneinanderMoeglich`); übersteigen sie sie, gibt es keinen Rest (`none`) und § 534 trifft keine Aussage (das Modell kürzt nicht still ab; § 558 kürzt nur, wenn für unbestimmt Eingesetzte nichts übrig bleibt, und ohne unbestimmt Eingesetzte gibt `ABGB.ErbeinsetzungAnteile` zu § 556 kein Ergebnis, siehe dort).

## Befunde

* **§ 531: Höchstpersönliche Rechte und Verbindlichkeiten bilden nach dem Wortlaut nie die Verlassenschaft, alle anderen immer (`gehoert_nicht_hoechstpersoenlich_immer`, `hoechstpersoenlich_wortlaut_nie`); nach der Rechtsprechung gehen konkretisierte höchstpersönliche Verbindlichkeiten über (`lesarten_531_weichen_ab`).**
* **§ 532: Das Erbrecht erfasst die ganze Verlassenschaft oder einen Bruchteil, nie einzelne Sachen (`erbteil_umfang_gdw`).**
* **§ 533: Titel sind Erbvertrag, letzter Wille und Gesetz; ein Übernahmsrecht und Teilungsvorschriften sind keine Titel (`erbrechtstitel_gdw`).**
* **§ 534: Teile aus verschiedenen Erbrechtstiteln können nebeneinander bestehen, solange sie zusammen die Verlassenschaft nicht übersteigen; was nicht vergeben ist, bleibt als Rest, übersteigen sie die Verlassenschaft, gibt es keinen Rest und die Norm sagt nichts (`nebeneinander_gdw`, `kein_titel_keine_aussage`, `vergeben_plus_rest`, `ueberschreitung_kein_rest`).**
* **§ 535: Ein Erbteil auf das Ganze ist Erbschaft, alles andere nach dem Wortlaut Vermächtnis; die Rechtsprechung macht daraus bei weitaus überwiegender Zuwendung eine Erbeinsetzung (`erbteil_ist_erbschaft`, `sache_wortlaut_vermaechtnis`, `lesarten_535_weichen_ab`). Wer ein Vermächtnis erhält, ist nicht Erbe, sondern Vermächtnisnehmer (`vermaechtnisnehmer_gdw`, `sachzuwendung_vermaechtnisnehmer`).**
* **Nicht-Leerheit:** `beispiele_531`, `beispiele_532_533`, `beispiele_534`, `beispiele_535` erreichen jeden Ausgang.

**Annahmen:** (1) Alle Tatsachen und Wertungen sind Eingaben ohne Voreinstellung. (2) Teile sind Zähler über einem gemeinsamen Nenner. (3) Die Rechtsprechungslesarten gelten, soweit die Rechtssätze mit dem geltenden Wortlaut vereinbar sind (siehe Spannungen).

## Nicht modelliert

* § 531: die Abgrenzung der Höchstpersönlichkeit im Einzelnen, Sonderrechtsnachfolgen, das postmortale Persönlichkeitsrecht (RS0116720), Bestattung und Grabbenützungsrecht (RS0009719, RS0009735).
* § 532: Satz 2 („Diejenige Person, der das Erbrecht gebührt, wird Erbe genannt“) ist eine Begriffsbestimmung ohne eigene Rechtsfolge; das Modell führt den Erben nur dort, wo eine Norm an die Stellung anknüpft (`stellungDurchZuwendung`). Die Wirkungen des absoluten Rechts, die Verjährung (RS0110949), Haftung und Einantwortung (§§ 797 ff, siehe `ABGB.Erbantritt`).
* § 533: Inhalt und Form von Erbvertrag, Testament und gesetzlicher Erbfolge (siehe `ABGB.Erbvertrag`, `ABGB.TestamentForm`, `ABGB.Erbrecht`), die normverdrängende Konkurrenz von gesetzlichem Erbrecht und Pflichtteil (RS0012205).
* § 534: die Erbrechtsklage und ihre Folgen (RS0012229 u. a.).
* § 535: die Rechtsfolgen des Vermächtnisses (siehe `ABGB.TestamentVermaechtnis`), die Auslegung im Einzelfall (RS0012237, RS0012244), die Beweislast (RS0012236), Teilungsanordnung und Vorausvermächtnis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 531 bis 535 ABGB (Erbrecht: Begriff, Erbteil, Titel, Erbeinsetzung), OGH RS0114350, RS0012246, RS0012245, RS0014968 | `gehoert_nicht_hoechstpersoenlich_immer`, `hoechstpersoenlich_wortlaut_nie`, `lesarten_531_weichen_ab`, `erbteil_umfang_gdw`, `erbrechtstitel_gdw`, `vergeben_plus_rest`, `nebeneinander_gdw`, `erbteil_ist_erbschaft`, `sache_wortlaut_vermaechtnis`, `lesarten_535_weichen_ab`

namespace AustrianLawLean.ABGB.ErbrechtBegriffeTitel

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 531: Verlassenschaft -/

/-- Lesarten zu den höchstpersönlichen Verbindlichkeiten (siehe Spannungen). -/
inductive Lesart531 where
  /-- Wortlaut: Höchstpersönliches gehört nicht zur Verlassenschaft. -/
  | wortlaut
  /-- OGH RS0114350: Konkretisierte höchstpersönliche Verbindlichkeiten gehen über. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Lage nach § 531. Keine Voreinstellungen. -/
structure RechtOderVerbindlichkeit where
  /-- Es ist höchstpersönlicher Art. -/
  hoechstpersoenlich : Bool
  /-- Es ist eine Verbindlichkeit (nicht ein Recht). -/
  istVerbindlichkeit : Bool
  /-- Es hat sich zu Lebzeiten oder mit dem Tod vermögensrechtlich konkretisiert (Wertung, RS0114350). -/
  vermoegensrechtlichKonkretisiert : Wertung

/-- § 531: Gehört das Recht oder die Verbindlichkeit zur Verlassenschaft? Nicht höchstpersönlich `ja`. Höchstpersönlich: Wortlaut `nein`; Rechtsprechung bei Verbindlichkeiten so, wie die Konkretisierung ausfällt, bei Rechten `nein`. -/
def gehoertZurVerlassenschaft (l : Lesart531) (x : RechtOderVerbindlichkeit) : Wertung :=
  if !x.hoechstpersoenlich then ja
  else match l with
    | .wortlaut => nein
    | .rechtsprechung => if x.istVerbindlichkeit then x.vermoegensrechtlichKonkretisiert else nein

/-- **Befund (§ 531):** Was nicht höchstpersönlich ist, gehört in beiden Lesarten zur Verlassenschaft. -/
theorem gehoert_nicht_hoechstpersoenlich_immer (l : Lesart531) (v : Bool) (k : Wertung) :
    gehoertZurVerlassenschaft l ⟨false, v, k⟩ = ja := by
  cases l <;> rfl

/-- **Befund (§ 531, Wortlaut):** Höchstpersönliches gehört nach dem Wortlaut nie zur Verlassenschaft. -/
theorem hoechstpersoenlich_wortlaut_nie (v : Bool) (k : Wertung) :
    gehoertZurVerlassenschaft .wortlaut ⟨true, v, k⟩ = nein := rfl

/-- **Befund (Spannung Einschränkung):** Die Lesarten gehen genau bei einer höchstpersönlichen Verbindlichkeit auseinander, deren vermögensrechtliche Konkretisierung nicht feststehend `nein` ist. -/
theorem lesarten_531_weichen_ab (x : RechtOderVerbindlichkeit) :
    gehoertZurVerlassenschaft .wortlaut x ≠ gehoertZurVerlassenschaft .rechtsprechung x ↔
      (x.hoechstpersoenlich = true ∧ x.istVerbindlichkeit = true ∧ x.vermoegensrechtlichKonkretisiert ≠ nein) := by
  obtain ⟨a, b, k⟩ := x
  cases a <;> cases b <;> cases k <;> decide

/-- **Beispiele (§ 531, jeder Ausgang):** Ein gewöhnliches Recht `ja`; eine höchstpersönliche Verbindlichkeit: Wortlaut `nein`, nach der Rechtsprechung konkretisiert `ja`, unklar `offen`, nicht konkretisiert `nein`. -/
theorem beispiele_531 :
    gehoertZurVerlassenschaft .wortlaut ⟨false, false, nein⟩ = ja ∧
    gehoertZurVerlassenschaft .wortlaut ⟨true, true, ja⟩ = nein ∧
    gehoertZurVerlassenschaft .rechtsprechung ⟨true, true, ja⟩ = ja ∧
    gehoertZurVerlassenschaft .rechtsprechung ⟨true, true, offen⟩ = offen ∧
    gehoertZurVerlassenschaft .rechtsprechung ⟨true, true, nein⟩ = nein ∧
    gehoertZurVerlassenschaft .rechtsprechung ⟨true, false, ja⟩ = nein := by
  decide

/-! ## §§ 532 und 533: Erbrecht und Erbrechtstitel -/

/-- Worauf sich eine Zuwendung von Todes wegen bezieht (§ 532). -/
inductive Umfang where
  /-- Die ganze Verlassenschaft. -/
  | ganze
  /-- Ein Bruchteil der Verlassenschaft („bestimmter Teil“). -/
  | bruchteil
  /-- Eine einzelne Sache, ein Betrag oder ein Recht (RS0007935: nicht Gegenstand eines Erbrechts). -/
  | einzelneStuecke
  deriving DecidableEq, Repr

/-- § 532 und RS0007935: Kann sich das Erbrecht (und die Erbserklärung) auf den Umfang beziehen? Nur auf die ganze Verlassenschaft oder einen Bruchteil. -/
def erbteilUmfang : Umfang → Bool
  | .ganze => true
  | .bruchteil => true
  | .einzelneStuecke => false

/-- **Befund (§ 532, RS0007935):** Das Erbrecht erfasst genau die ganze Verlassenschaft oder einen Bruchteil, nie einzelne Stücke. -/
theorem erbteil_umfang_gdw (u : Umfang) : erbteilUmfang u = true ↔ (u = .ganze ∨ u = .bruchteil) := by
  cases u <;> decide

/-- Eine Grundlage, auf die ein Erbrecht gestützt werden könnte (§ 533 und die gelesenen Rechtssätze). -/
inductive Grundlage where
  /-- Ein Erbvertrag. -/
  | erbvertrag
  /-- Der letzte Wille des Verstorbenen. -/
  | letzterWille
  /-- Das Gesetz (gesetzliche Erbfolge). -/
  | gesetz
  /-- Ein im Grundbuch eingetragenes Übernahmsrecht (RS0010813). -/
  | uebernahmsrecht
  /-- Teilungsvorschriften eines Höfegesetzes (RS0012212). -/
  | teilungsvorschriftHoefegesetz
  deriving DecidableEq, Repr

/-- § 533: Ist die Grundlage ein Erbrechtstitel? Erbvertrag, letzter Wille, Gesetz: ja; Übernahmsrecht und Teilungsvorschriften: nein. -/
def istErbrechtstitel : Grundlage → Bool
  | .erbvertrag => true
  | .letzterWille => true
  | .gesetz => true
  | .uebernahmsrecht => false
  | .teilungsvorschriftHoefegesetz => false

/-- **Befund (§ 533, RS0010813, RS0012212):** Titel sind genau Erbvertrag, letzter Wille und Gesetz. -/
theorem erbrechtstitel_gdw (g : Grundlage) :
    istErbrechtstitel g = true ↔ (g = .erbvertrag ∨ g = .letzterWille ∨ g = .gesetz) := by
  cases g <;> decide

/-- **Beispiele (§§ 532, 533, jeder Ausgang):** Ganze Verlassenschaft und Bruchteil sind Erbrecht, eine Einzelsache nicht; die drei Titel gelten, ein Übernahmsrecht nicht. -/
theorem beispiele_532_533 :
    erbteilUmfang .ganze = true ∧ erbteilUmfang .bruchteil = true ∧ erbteilUmfang .einzelneStuecke = false ∧
    istErbrechtstitel .letzterWille = true ∧ istErbrechtstitel .uebernahmsrecht = false := by
  decide

/-! ## § 534: Mehrere Berufungsgründe nebeneinander -/

/-- Ein Teil der Verlassenschaft aus einem Titel, als Zähler über dem gemeinsamen Nenner. -/
structure TeilAusTitel where
  /-- Der Titel, aus dem der Teil gebührt. -/
  titel : Grundlage
  /-- Der Zähler des Teils. -/
  zaehler : Nat
  deriving DecidableEq, Repr

/-- Die Summe der vergebenen Zähler, gleichgültig aus welchem Titel. -/
def vergeben : List TeilAusTitel → Nat
  | [] => 0
  | t :: ts => t.zaehler + vergeben ts

/-- Der nicht vergebene Rest über dem Nenner. Übersteigen die vergebenen Teile die Verlassenschaft, gibt es keinen Rest (`none`): Was dann gilt, sagt § 534 nicht (§ 558 kürzt nur zulasten bestimmter Teile, wenn für unbestimmt Eingesetzte nichts übrig bleibt; ohne unbestimmt Eingesetzte gibt `ABGB.ErbeinsetzungAnteile` zu § 556 kein Ergebnis). -/
def restUeberNenner (nenner : Nat) (teile : List TeilAusTitel) : Option Nat :=
  if vergeben teile ≤ nenner then some (nenner - vergeben teile) else none

/-- § 534: Können die Teile aus den angeführten Erbrechtstiteln nebeneinander bestehen? `ja`, wenn jeder Teil aus einem Erbrechtstitel (§ 533) stammt und die Teile zusammen die Verlassenschaft nicht übersteigen. Stammt ein Teil nicht aus einem der „angeführten Erbrechtstitel“ oder übersteigen die Teile die Verlassenschaft, sagt § 534 nichts (`offen`). -/
def nebeneinanderMoeglich (nenner : Nat) (teile : List TeilAusTitel) : Wertung :=
  if teile.all (fun t => istErbrechtstitel t.titel) then
    (if vergeben teile ≤ nenner then ja else offen)
  else offen

/-- **Befund (§ 534):** Passen die Teile in die Verlassenschaft, ergeben vergebener Teil und Rest den Nenner. -/
theorem vergeben_plus_rest (n : Nat) (ts : List TeilAusTitel) (h : vergeben ts ≤ n) :
    ∃ r, restUeberNenner n ts = some r ∧ vergeben ts + r = n := by
  refine ⟨n - vergeben ts, ?_, by omega⟩
  unfold restUeberNenner
  simp [h]

/-- **Befund (§ 534, Grenze):** Übersteigen die vergebenen Teile die Verlassenschaft, gibt es keinen Rest. Das Modell kürzt nicht still ab. -/
theorem ueberschreitung_kein_rest (n : Nat) (ts : List TeilAusTitel) (h : n < vergeben ts) :
    restUeberNenner n ts = none := by
  unfold restUeberNenner
  simp; omega

/-- **Befund (§ 534):** Teile aus verschiedenen Erbrechtstiteln können nebeneinander bestehen genau dann, wenn alle aus einem Erbrechtstitel stammen und zusammen die Verlassenschaft nicht übersteigen (feststehend). -/
theorem nebeneinander_gdw (n : Nat) (ts : List TeilAusTitel) :
    nebeneinanderMoeglich n ts = ja ↔ (ts.all (fun t => istErbrechtstitel t.titel) = true ∧ vergeben ts ≤ n) := by
  unfold nebeneinanderMoeglich
  by_cases h1 : ts.all (fun t => istErbrechtstitel t.titel) = true <;> by_cases h2 : vergeben ts ≤ n <;> simp [h1, h2]

/-- **Befund (§ 534, Gegenprobe):** Stammt ein Teil nicht aus einem Erbrechtstitel (etwa aus einem Übernahmsrecht), trifft § 534 keine Aussage. -/
theorem kein_titel_keine_aussage (n : Nat) (t : TeilAusTitel) (ts : List TeilAusTitel) (h : istErbrechtstitel t.titel = false) :
    nebeneinanderMoeglich n (t :: ts) = offen := by
  unfold nebeneinanderMoeglich
  simp [List.all_cons, h]

/-- **Beispiele (§ 534, jeder Ausgang):** Ein Drittel aus dem letzten Willen, ein Drittel aus dem Erbvertrag, ein Drittel aus dem Gesetz ergeben das Ganze; zwei Drittel lassen ein Drittel offen; vier Drittel über der Verlassenschaft lassen keinen Rest und § 534 sagt dazu nichts; ein Übernahmsrecht ist kein Titel. -/
theorem beispiele_534 :
    vergeben [⟨.letzterWille, 1⟩, ⟨.erbvertrag, 1⟩, ⟨.gesetz, 1⟩] = 3 ∧
    restUeberNenner 3 [⟨.letzterWille, 1⟩, ⟨.erbvertrag, 1⟩, ⟨.gesetz, 1⟩] = some 0 ∧
    restUeberNenner 3 [⟨.letzterWille, 1⟩, ⟨.erbvertrag, 1⟩] = some 1 ∧
    restUeberNenner 3 [⟨.letzterWille, 4⟩] = none ∧
    nebeneinanderMoeglich 3 [⟨.letzterWille, 1⟩, ⟨.erbvertrag, 1⟩, ⟨.gesetz, 1⟩] = ja ∧
    nebeneinanderMoeglich 3 [⟨.letzterWille, 4⟩] = offen ∧
    nebeneinanderMoeglich 3 [⟨.letzterWille, 1⟩, ⟨.uebernahmsrecht, 1⟩] = offen := by
  decide

/-! ## § 535: Erbschaft und Vermächtnis -/

/-- Was einer Person zugedacht wird (§ 535). -/
inductive Zuwendung where
  /-- Ein Erbteil, der sich auf die ganze Verlassenschaft bezieht. -/
  | erbteil
  /-- Eine bestimmte Sache. -/
  | bestimmteSache
  /-- Eine oder mehrere Sachen einer Gattung. -/
  | sachenEinerGattung
  /-- Ein Betrag. -/
  | betrag
  /-- Ein Recht. -/
  | recht
  deriving DecidableEq, Repr

/-- Lesarten zur Sachzuwendung (siehe Spannungen). -/
inductive Lesart535 where
  /-- Wortlaut: Jede Zuwendung außer einem Erbteil ist ein Vermächtnis. -/
  | wortlaut
  /-- OGH RS0012246 und RS0012245: Erbe auch, wem alle wesentlichen Stücke zugedacht sind. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 535: Ist die Zuwendung eine Erbeinsetzung (`ja`), ein Vermächtnis (`nein`) oder nicht entschieden (`offen`)? Ein Erbteil `ja`. Eine Sachzuwendung: Wortlaut `nein`; Rechtsprechung so, wie die Wertung ausfällt, ob der Nachlass zum weitaus überwiegenden Teil oder nur aus den zugewendeten Sachen besteht (bei Errichtung, RS0014968). -/
def istErbeinsetzung (l : Lesart535) (z : Zuwendung) (nachlassUeberwiegendZugewendet : Wertung) : Wertung :=
  match z with
  | .erbteil => ja
  | _ =>
      match l with
      | .wortlaut => nein
      | .rechtsprechung => nachlassUeberwiegendZugewendet

/-- **Befund (§ 535 Satz 1):** Ein Erbteil, der sich auf die ganze Verlassenschaft bezieht, ist in beiden Lesarten eine Erbeinsetzung, gleichgültig, wie der Nachlass beschaffen ist. -/
theorem erbteil_ist_erbschaft (l : Lesart535) (w : Wertung) : istErbeinsetzung l .erbteil w = ja := by
  cases l <;> rfl

/-- **Befund (§ 535 Satz 1):** Nach dem Wortlaut ist jede Sachzuwendung ein Vermächtnis, auch wenn der Nachlass ganz aus ihr besteht. -/
theorem sache_wortlaut_vermaechtnis (z : Zuwendung) (h : z ≠ .erbteil) (w : Wertung) :
    istErbeinsetzung .wortlaut z w = nein := by
  cases z <;> simp_all [istErbeinsetzung]

/-- **Befund (Spannung Einschränkung):** Die Lesarten gehen genau dann auseinander, wenn eine Sache (kein Erbteil) zugewendet wird und die Wertung nicht feststehend `nein` ist. -/
theorem lesarten_535_weichen_ab (z : Zuwendung) (w : Wertung) :
    istErbeinsetzung .wortlaut z w ≠ istErbeinsetzung .rechtsprechung z w ↔ (z ≠ .erbteil ∧ w ≠ nein) := by
  cases z <;> cases w <;> decide

/-- Wozu die Zuwendung die bedachte Person macht (§ 535 Satz 2 und § 532 Satz 2). -/
inductive Stellung where
  /-- Die Person ist Erbe. -/
  | erbe
  /-- Die Person ist Vermächtnisnehmer, nicht Erbe. -/
  | vermaechtnisnehmer
  deriving DecidableEq, Repr

/-- § 535 Satz 2: Die Person, der ein Vermächtnis hinterlassen wurde, „ist nicht Erbe, sondern Vermächtnisnehmer“. Wozu macht die Zuwendung die Person? Eine Erbeinsetzung macht sie zum Erben, ein Vermächtnis zum Vermächtnisnehmer; ist offen, ob es eine Erbeinsetzung ist, kennt das Modell die Stellung nicht (`none`). -/
def stellungDurchZuwendung (l : Lesart535) (z : Zuwendung) (nachlassUeberwiegendZugewendet : Wertung) : Option Stellung :=
  match istErbeinsetzung l z nachlassUeberwiegendZugewendet with
  | ja => some .erbe
  | nein => some .vermaechtnisnehmer
  | offen => none

/-- **Befund (§ 535 Satz 2):** Wer ein Vermächtnis erhält, ist Vermächtnisnehmer und nicht Erbe: Die Stellung ist genau dann Vermächtnisnehmer, wenn die Zuwendung feststehend keine Erbeinsetzung ist. -/
theorem vermaechtnisnehmer_gdw (l : Lesart535) (z : Zuwendung) (w : Wertung) :
    stellungDurchZuwendung l z w = some .vermaechtnisnehmer ↔ istErbeinsetzung l z w = nein := by
  unfold stellungDurchZuwendung
  cases h : istErbeinsetzung l z w <;> simp

/-- **Befund (§ 535 Satz 2, Wortlaut):** Nach dem Wortlaut ist, wem eine bestimmte Sache, Sachen einer Gattung, ein Betrag oder ein Recht zugedacht ist, Vermächtnisnehmer, nicht Erbe. Der Erbteil macht zum Erben. -/
theorem sachzuwendung_vermaechtnisnehmer (z : Zuwendung) (h : z ≠ .erbteil) (w : Wertung) :
    stellungDurchZuwendung .wortlaut z w = some .vermaechtnisnehmer ∧ stellungDurchZuwendung .wortlaut .erbteil w = some .erbe := by
  cases z <;> simp_all [stellungDurchZuwendung, istErbeinsetzung]

/-- **Befund (§ 535 Satz 2, Grenze):** Ist nach der Rechtsprechung offen, ob eine Sachzuwendung eine Erbeinsetzung ist, kennt das Modell die Stellung nicht. -/
theorem offene_wertung_keine_stellung (z : Zuwendung) (h : z ≠ .erbteil) :
    stellungDurchZuwendung .rechtsprechung z offen = none := by
  cases z <;> simp_all [stellungDurchZuwendung, istErbeinsetzung]

/-- **Beispiele (§ 535, jeder Ausgang):** Ein Erbteil `ja`; eine Sache nach dem Wortlaut `nein`; nach der Rechtsprechung `ja`, wenn der Nachlass nur daraus besteht, `nein`, wenn nicht, `offen`, wenn unklar. -/
theorem beispiele_535 :
    istErbeinsetzung .wortlaut .erbteil nein = ja ∧ istErbeinsetzung .wortlaut .bestimmteSache ja = nein ∧
    istErbeinsetzung .rechtsprechung .bestimmteSache ja = ja ∧ istErbeinsetzung .rechtsprechung .betrag nein = nein ∧
    istErbeinsetzung .rechtsprechung .recht offen = offen ∧ istErbeinsetzung .rechtsprechung .sachenEinerGattung ja = ja ∧
    stellungDurchZuwendung .wortlaut .betrag ja = some .vermaechtnisnehmer ∧ stellungDurchZuwendung .wortlaut .erbteil nein = some .erbe ∧
    stellungDurchZuwendung .rechtsprechung .recht offen = none := by
  decide

end AustrianLawLean.ABGB.ErbrechtBegriffeTitel
