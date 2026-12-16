import AustrianLawLean.ZPO.UnterbrechungVerfahren
/-!
# Unterbrechung bei Anwaltswechsel und Stillstand der Rechtspflege (§§ 160 bis 162 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 160 (`NOR12020293`), § 161 (`NOR12020294`), § 162 (`NOR12020295`).

Zitate:
* **§ 160 ZPO:**
  * § 160 Abs 1: „Wenn der Rechtsanwalt einer Partei stirbt oder unfähig wird, die Vertretung der Partei fortzuführen, tritt insoweit, als die Vertretung durch Rechtsanwälte gesetzlich geboten ist, eine Unterbrechung des Verfahrens ein, bis ein anderer Rechtsanwalt von der Partei bestellt und von diesem Rechtsanwalt seine Bestellung unter gleichzeitiger Aufnahme des Verfahrens dem Gegner angezeigt wird.“
  * § 160 Abs 2 Satz 1: „Um die Aufnahme des Verfahrens zu bewirken, kann auch der Partei, welche einen neuen Vertreter zu bestellen hat, auf Antrag ihres Gegners vom Gerichte aufgetragen werden, diese Bestellung binnen einer ihr gleichzeitig zu bestimmenden Frist vorzunehmen.“
  * § 160 Abs 2 Satz 2: „Dieser Antrag ist bei dem Gerichte anzubringen, bei welchem die Rechtssache zur Zeit des Todes des Rechtsanwalts oder des Eintrittes seiner Unfähigkeit zur ferneren Vertretung anhängig war.“
  * § 160 Abs 2 Satz 3: „Wird der neue Vertreter nicht innerhalb der festgesetzten Frist dem Gerichte bekannt gegeben, so ist mit Ablauf der Frist das Verfahren als aufgenommen anzusehen, und es treffen die mit der Anzeige säumige Partei von da an alle Rechtsnachtheile, welche dieses Gesetz mit der Nichtbestellung eines Rechtsanwalts in den Fällen des Anwaltsprocesses verbindet.“
  * § 160 Abs 2 Satz 4: „In Bezug auf die von der säumigen Partei nach Ablauf der Frist überreichten Schriftsätze hat die Vorschrift des §.“
  * § 160 Abs 2 Satz 5: „37, Absatz 2, sinngemäß zur Anwendung zu kommen.“
  * § 160 Abs 3: „Im Verfahren vor Gerichtshöfen ist zur Erlassung des Auftrages zur Bestellung eines neuen Rechtsanwalts der Vorsitzende des Senates berufen, welchem die Rechtssache zugewiesen ist.“
* **§ 161 ZPO:**
  * § 161 Abs 1: „Hört infolge eines Krieges oder eines anderen Ereignisses die Thätigkeit eines Gerichtes auf, so wird das Verfahren in allen bei diesem Gerichte anhängigen Rechtssachen für die Dauer jenes Zustandes unterbrochen.“
  * § 161 Abs 2: „Nach Wegfall des Hindernisses kann jede der beiden Parteien die Aufnahme des Verfahrens erwirken.“
* **§ 162 ZPO:**
  * § 162 Abs 1: „Wenn sich eine Partei zu Kriegszeiten im Militärdienste befindet, oder wenn sie sich an einem Orte aufhält, der durch obrigkeitliche Anordnung, durch Krieg oder durch andere Ereignisse von dem Verkehre mit dem Gerichte abgeschnitten ist, bei welchem die Rechtssache anhängig ist, und wenn zugleich die Besorgnis besteht, dass diese Umstände die Processführung zu Ungunsten der abwesenden Partei beeinflussen könnten, so kann selbst in dem Falle, dass die abwesende Partei durch eine mit Processvollmacht ausgestattete Person vertreten ist, auf Antrag oder von amtswegen die Unterbrechung des Verfahrens bis zur Beseitigung des Hindernisses angeordnet werden.“
  * § 162 Abs 2 Satz 1: „Ein darauf gerichteter Antrag ist bei dem Gerichte anzubringen, bei welchem die Rechtssache anhängig ist; er kann auch zu Protokoll erklärt werden.“
  * § 162 Abs 2 Satz 2: „Die Entscheidung erfolgt ohne vorhergehende mündliche Verhandlung; das Gericht kann jedoch vor der Entscheidung die zur Aufklärung nothwendigen Erhebungen einleiten.“
  * § 162 Abs 3: „Die Aufnahme des unterbrochenen Verfahrens kann von jeder der Parteien erwirkt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 160 (18 Treffer), § 161 (5 Treffer), § 162 (3 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 160, OGH **RS0036533** (`ECLI:AT:OGH0002:1971:RS0036533`, 1Ob84/71; Bkd72/85; 15Os163/01; 2Ob163/07w; 5Ob132/12s; 1Ob221/17g; 6Ob139/21s; 8Ob13/23d; 7Ob108/24v; 9Ob23/25k; 2025-03-19): »Als unfähig, die Vertretung einer Partei fortzuführen, ist von seinem Tod abgesehen, nur ein Rechtsanwalt anzusehen, dessen Rechtsanwaltschaft im Sinne des § 34 Abs 1 RAO erloschen ist oder dem die Ausübung der Rechtsanwaltschaft im Sinne des § 34 Abs 2 RAO oder aus anderen Gründen eingestellt wurde. Durch eine Erkrankung eines Rechtsanwaltes tritt hingegen keine Unterbrechung des Verfahrens ein. Auch plötzliche Erkrankungen, die die Vertretung der Partei durch den Rechtsanwalt und die Bestellung eines Substituten unmöglich machen, sind nur als unvorhergesehene bzw unabwendbare Ereignisse zu betrachten, für die allein die Bestimmungen der §§ 146 ff ZPO Platz greifen.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.ZPO.UnterbrechungAnwalt160.unterbrechungBeiAnwaltswechsel`.
* § 160, OGH **RS0036903** (`ECLI:AT:OGH0002:1950:RS0036903`, 2Ob111/50; 1Ob84/71; 8Ob10/72; 6Ob622/81; 6Ob813/81; 6Ob867/82; 6Ob696/82; 2Ob574/83; 6Ob743/89; 8Ob607/92; 9Ob86/03t; 9Ob63/05p; 4Ob109/07v; 10ObS126/12w; 1Ob221/17g; 6Ob12/20p; 6Ob139/21s; 7Ob108/24v; 9Ob23/25k; 2025-03-19): »Im Anwaltsprozess tritt durch den Tod eines Anwaltes die Unterbrechung des Verfahrens von selbst ein, ohne dass es eines richterlichen Beschlusses bedarf; sie wirkt nicht nur zu Gunsten der von ihm vertretenen, daher durch seinen Tod betroffenen Partei, es hört vielmehr gemäß § 163 ZPO während der Dauer der Unterbrechung der Lauf einer jeden Frist auf.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.ZPO.UnterbrechungAnwalt160.anwaltsunterbrechungDauert`.
* § 160, OGH **RS0035720** (`ECLI:AT:OGH0002:1976:RS0035720`, 5Ob545/76; 2Ob504/80; Bkd72/85; 2Ob12/97x; 3Ob321/97w; 3Ob308/97h; 9Ob86/03t; 1Ob211/03s; 4Ob109/07v; 4Ob229/07s; 10ObS126/12w; 1Ob131/14t; 6Ob139/21s; 2022-02-02): »Mit der Einstellung der Ausübung der Rechtsanwaltschaft (hier durch Emeritierung) wird der Gerichtshofprozess auch dann unterbrochen, wenn ein mittlerweiliger Stellvertreter bestellt wird.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.ZPO.UnterbrechungAnwalt160.unterbrechungBeiAnwaltswechsel`.
* § 161, OGH **RS0034425** (`ECLI:AT:OGH0002:1976:RS0034425`, 8Ob13/76; 7Ob554/92; 6Ob1632/95; 1995-10-12): »Unter Stillstand der Rechtspflege ist etwa eine Verhinderung des zuständigen Gerichtes an der Ausübung seiner Tätigkeit oder die Unmöglichkeit des Verkehrs mit dem zuständigen Gericht zu verstehen. Die Einrichtung eines Journaldienstes kann aber in der Wirkung einem gänzlichen Stillstand der Rechtspflege nicht gleichgestellt werden.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.ZPO.UnterbrechungAnwalt160.unterbrechungBeiStillstand`.
* § 162, OGH **RS0036957** (`ECLI:AT:OGH0002:1952:RS0036957`, 2Ob650/52; 1952-09-17): »Die Verweigerung der Rechtshilfe durch die Gerichte des Staates, dem der Kläger angehört und in welchem er sich derzeit aufhält, rechtfertigt die Unterbrechung des Verfahrens nach § 162 ZPO (Klage eines außerehelichen ostdeutschen Kindes auf Feststellung der Vaterschaft - Verweigerung der Rechtshilfe durch die ostdeutschen Gerichte).« Einordnung: im Modell berücksichtigt (siehe Annahmen).
* § 162, OGH **RS0002420** (`ECLI:AT:OGH0002:1924:RS0002420`, 1Ob97/24; 1924-02-11): »Poststreik als Unterbrechungsgrund nach § 162 ZPO und § 78 EO Nachträglicher Unterbrechungsbeschluß.« Einordnung: im Modell berücksichtigt (siehe Annahmen).

## Spannungen

**Wortlautfragen:**

* **Wann ein Rechtsanwalt „unfähig wird, die Vertretung der Partei fortzuführen“ (§ 160 Abs 1):** Der Wortlaut nennt keine Gründe; nach OGH RS0036533 unterbricht eine Erkrankung nie, nur das Erlöschen oder die Einstellung der Rechtsanwaltschaft. Das Modell führt die Ereignisse als `Anwaltsereignis` und behandelt andere Ereignisse wie die Erkrankung als keine Unfähigkeit (`ausgeschlossen`), weil der Rechtssatz „nur“ Erlöschen oder Einstellung nennt.
* **Zerlegung des § 160 Abs 2 Sätze 4 und 5:** Das RIS teilt den Verweis „§ 37, Absatz 2“ mitten im Satz; beide Teile gehören zusammen (sinngemäße Anwendung des § 37 Abs 2 auf nach Fristablauf überreichte Schriftsätze, `schriftsatzNachFristZuBehandeln37`).
* **„Wegfall des Hindernisses“ (§ 161 Abs 2):** Wer den Wegfall feststellt, sagt das Gesetz nicht; das Modell nimmt die Aufnahme als Antragsrecht beider Parteien (`aufnahmeNachWegfallDesHindernisses`).

## Befunde

* **Die Unterbrechung tritt unabhängig von einem bestellten Stellvertreter ein (`unterbrechung_unabhaengig_vom_stellvertreter`):** Der Wortlaut knüpft nur an Tod oder Unfähigkeit und die gesetzliche Anwaltspflicht an, nicht an die Bestellung eines Stellvertreters; OGH RS0035720 bestätigt das für die Emeritierung.
* **Die Aufnahme gilt erst mit Ablauf der Frist (`aufgenommen_grenzen`, `keine_fiktion_vor_zustellung`):** Ohne die Frist des Auftrags und ohne Zustellung des Auftrags gibt es keine Fiktion; die Frist kommt aus `richterlichesFristende`.
* **Stillstand und Verhinderung (`stillstand_beispiele`, `verhinderung_beispiele`):** Die Unterbrechung nach § 161 Abs 1 dauert „für die Dauer jenes Zustandes“; die nach § 162 ist eine Befugnis nach Antrag, mit Besorgnis als Wertung (`unterbrechungAnordenbar_monoton`).
* **Entscheidung ohne Verhandlung (`erhebungen_beispiele`):** Erhebungen vor der Entscheidung sind nach § 162 Abs 2 Satz 2 eine Befugnis, keine Pflicht.

**Annahmen:**

* Kodierung „Norm schweigt“ (einheitlich in diesem Paket): `Ausgang.nichtGeregelt` bei `Ausgang`-Ergebnissen, `Option.none` bei `Option`-Ergebnissen; „kann … wenn“ ist eine Befugnis (`besteht` bei Voraussetzung, `ausgeschlossen` ohne sie), „nur“ eine notwendige Bedingung (fehlt sie: `ausgeschlossen`, ist sie erfüllt: `nichtGeregelt`, kein Umkehrschluss). `Wertung.offen` ist eine ungeklärte Wertung, nie Schweigen.
* Zeitpunkte sind Tage; der Ereignistag zählt nicht mit (§ 125 Abs 1), Fristen kommen aus `FristenFestsetzung.richterlichesFristende`.
* Die Besorgnis und die Erkrankung des Rechtsanwalts sind Eingaben, keine Voreinstellungen.
* Parameter mit vorangestelltem Unterstrich beeinflussen das Ergebnis nicht; das beweisen `unterbrechung_unabhaengig_vom_stellvertreter` und `unterbrechung_unabhaengig_von_vertretung`.

## Mutationstest

`tools/mutiere.py` (Lauf nach dem Modellieren): 39 Mutanten, 38 gültig, 38 getötet, 0 überlebt, 1 ungültig. Ohne brechenden Mutanten sind `unterbrechung_unabhaengig_vom_stellvertreter`, `unterbrechung_unabhaengig_von_vertretung`, `keine_fiktion_vor_zustellung`, `nachfrist_schriftsatz_monoton`, `stillstand_monoton`, `unterbrechungAnordenbar_monoton`, `erhebungenVorEntscheidung_monoton` und `verhinderung_beispiele`. Die `*_monoton`-Sätze und die Sätze „unabhängig von …“ beweisen Eigenschaften (Monotonie, Unerheblichkeit eines Parameters), die auch die Mutanten des Werkzeugs meist behalten; sie sichern die Schnittstelle, nicht die Werte, und die Werte sichern die `*_beispiele`-Sätze. Für `unterbrechungAnordenbar` und `erhebungenVorEntscheidung`, die das Werkzeug nicht gültig mutieren kann, sind Handmutanten getötet: `.keine` auf `nichtGeregelt` bricht `verhinderung_beispiele`, `befugnis` durch `Ausgang.ausWertung` bricht `erhebungen_beispiele`.

## Nicht modelliert

* Keine; alle Stellen des Moduls sind einer Definition oder einem Satz zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 160 bis 162 ZPO, OGH RS0036533 (Unterbrechung bei Tod oder Unfähigkeit des Rechtsanwalts, Stillstand der Rechtspflege, Verhinderung des Verkehrs mit dem Gericht) | `anwaltswechsel_beispiele`, `aufgenommen_grenzen`, `stillstand_beispiele`

namespace AustrianLawLean.ZPO.UnterbrechungAnwalt160

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis Fristbeschluss richterlichesFristende)

/-! ## Wechsel in der Person des Rechtsanwalts (§ 160) -/

/-- Das Ereignis auf Seiten des Rechtsanwalts. -/
inductive Anwaltsereignis where
  /-- Der Rechtsanwalt stirbt. -/
  | gestorben
  /-- Die Rechtsanwaltschaft ist im Sinne des § 34 Abs 1 RAO erloschen. -/
  | rechtsanwaltschaftErloschen
  /-- Die Ausübung der Rechtsanwaltschaft ist eingestellt (§ 34 Abs 2 RAO oder aus anderen Gründen, auch Emeritierung). -/
  | ausuebungEingestellt
  /-- Der Rechtsanwalt ist erkrankt, auch plötzlich. -/
  | erkrankt
  /-- Ein anderes Ereignis. -/
  | andere
  deriving DecidableEq, Repr

/-- Wird das Verfahren durch den Tod oder die Unfähigkeit des Rechtsanwalts unterbrochen? Nur insoweit, als die Vertretung durch Rechtsanwälte
    geboten ist (Anwaltsprozess): sonst gibt § 160 Abs 1 keine Unterbrechung (`ausgeschlossen`). Tod, Erlöschen der Rechtsanwaltschaft und
    Einstellung der Ausübung unterbrechen (`besteht`), auch wenn ein Stellvertreter bestellt wird (OGH RS0035720; der Parameter ist unerheblich,
    siehe `unterbrechung_unabhaengig_vom_stellvertreter`); eine Erkrankung unterbricht nie (OGH RS0036533: `ausgeschlossen`); andere Ereignisse sind keine Unfähigkeit
    (OGH RS0036533: „nur“ ein Rechtsanwalt, dessen Rechtsanwaltschaft erloschen oder dessen Ausübung eingestellt ist, `ausgeschlossen`).
    * @key p160/abs1 -/
def unterbrechungBeiAnwaltswechsel (e : Anwaltsereignis) (anwaltspflicht : Bool) (_stellvertreterBestellt : Bool) : Ausgang :=
  if !anwaltspflicht then .ausgeschlossen
  else match e with
    | .gestorben | .rechtsanwaltschaftErloschen | .ausuebungEingestellt => .besteht
    | .erkrankt => .ausgeschlossen
    | .andere => .ausgeschlossen

/-- Dauert die Unterbrechung noch an? Bis ein anderer Rechtsanwalt bestellt ist und dieser seine Bestellung unter gleichzeitiger Aufnahme des
    Verfahrens dem Gegner angezeigt hat: beides ist nötig (`ausgeschlossen`, sie hat geendet), sonst dauert sie (`besteht`); ohne Unterbrechung regelt
    Abs 1 nichts. Die Unterbrechung tritt von selbst ein, ein Beschluss ist nicht nötig (OGH RS0036903).
    * @key p160/abs1 -/
def anwaltsunterbrechungDauert (unterbrochen neuerRechtsanwaltBestellt bestellungMitAufnahmeAngezeigt : Bool) : Ausgang :=
  if !unterbrochen then .nichtGeregelt
  else if neuerRechtsanwaltBestellt && bestellungMitAufnahmeAngezeigt then .ausgeschlossen else .besteht

/-- Kann dem Gegner zuliebe aufgetragen werden, binnen einer gleichzeitig bestimmten Frist einen neuen Vertreter zu bestellen? Eine Befugnis
    („kann … auf Antrag ihres Gegners“, Lesart `befugnis`): ohne Antrag des Gegners ist sie ausgeschlossen, mit Antrag besteht sie; ist das Verfahren nicht nach
    Abs 1 unterbrochen, regelt Abs 2 Satz 1 nichts.
    * @key p160/abs2/satz1 -/
def auftragZurBestellung (unterbrochen antragDesGegners : Bool) : Ausgang :=
  if !unterbrochen then .nichtGeregelt
  else if antragDesGegners then .besteht else .ausgeschlossen

/-- Ist der Antrag bei dem richtigen Gericht angebracht? Er ist bei dem Gericht anzubringen, bei dem die Rechtssache zur Zeit des Todes oder der Unfähigkeit
    anhängig war (`besteht`: richtig angebracht); bei einem anderen Gericht sagt Satz 2 nicht, was folgt (`nichtGeregelt`).
    * @key p160/abs2/satz2 -/
def antragBeimGerichtDerAnhaengigkeit (beimGerichtDerAnhaengigkeitZurZeitDesEreignisses : Bool) : Ausgang :=
  if beimGerichtDerAnhaengigkeitZurZeitDesEreignisses then .besteht else .nichtGeregelt

/-- Ist das Verfahren mit Ablauf der Frist als aufgenommen anzusehen? Ja (`besteht`), wenn der neue Vertreter dem Gericht nicht innerhalb der festgesetzten Frist
    bekannt gegeben wurde und die Frist abgelaufen ist; die Frist ist eine richterliche Frist nach Tagen (`richterlichesFristende`, § 125 Abs 1, § 126 Abs 2).
    Der letzte Tag der Frist gehört noch zur Frist: am Fristende selbst und am Tag der Bekanntgabe am Fristende gilt die Fiktion nicht (`nichtGeregelt`);
    solange die Frist nicht zu laufen begonnen hat (keine erforderliche Zustellung), ebenfalls nicht. Die Rechtsnachteile des Anwaltsprozesses selbst sind Verweis.
    * @key p160/abs2/satz3 -/
def alsAufgenommenNachFrist (k : Fristkalender) (b : Fristbeschluss) (tage : Nat) (bekanntgegebenAm : Option Tag) (heute : Tag) : Ausgang :=
  match richterlichesFristende k b tage with
  | none => .nichtGeregelt
  | some ende =>
    let rechtzeitig := match bekanntgegebenAm with
      | none => false
      | some t => decide (t ≤ ende)
    if !rechtzeitig && decide (ende < heute) then .besteht else .nichtGeregelt

/-- Sind die von der säumigen Partei nach Ablauf der Frist überreichten Schriftsätze nach § 37 Abs 2 zu behandeln (zurückzuweisen, wenn kein Rechtsanwalt bestellt ist)?
    „Sinngemäß“ ist die Reichweite des Verweises eine Wertung: Schriftsatz nach Ablauf der Frist ohne Nachweis eines bestellten Rechtsanwalts, und die sinngemäße Anwendung erfasst
    ihn: `besteht`; fehlt eine Voraussetzung, regelt Satz 4 nichts.
    * @key p160/abs2/satz4
    * @key p160/abs2/satz5 -/
def schriftsatzNachFristZuBehandeln37 (fristAbgelaufen schriftsatzNachAblauf nachweisEinesRechtsanwaltsEnthalten : Bool) (sinngemaessErfasst : Wertung) : Ausgang :=
  if !fristAbgelaufen || !schriftsatzNachAblauf || nachweisEinesRechtsanwaltsEnthalten then .nichtGeregelt
  else Ausgang.ausWertung sinngemaessErfasst

/-- Wer erlässt den Auftrag? Im Verfahren vor Gerichtshöfen der Vorsitzende des Senates, dem die Rechtssache zugewiesen ist (`besteht`); sonst regelt Abs 3 nichts.
    * @key p160/abs3 -/
def auftragDurchVorsitzenden (imVerfahrenVorGerichtshof : Bool) : Ausgang :=
  if imVerfahrenVorGerichtshof then .besteht else .nichtGeregelt

/-! ## Stillstand des Gerichts (§ 161) -/

/-- Die Lage des Gerichts. -/
structure Gerichtslage where
  /-- Die Rechtssache ist bei diesem Gericht anhängig. -/
  rechtssacheAnhaengig : Bool
  /-- Es besteht nur ein Journaldienst (das ist kein gänzlicher Stillstand der Rechtspflege, OGH RS0034425). -/
  nurJournaldienst : Bool
  /-- Die Tätigkeit des Gerichts hat infolge eines Krieges oder eines anderen Ereignisses aufgehört (Verhinderung an der Ausübung der Tätigkeit
      oder Unmöglichkeit des Verkehrs mit dem Gericht, OGH RS0034425); eine unbestimmte Wertung. -/
  taetigkeitAufgehoert : Wertung
  deriving DecidableEq, Repr

/-- Wird das Verfahren unterbrochen, weil die Tätigkeit des Gerichts aufgehört hat? Ein bloßer Journaldienst genügt nicht (`ausgeschlossen`, OGH RS0034425); sonst wird in
    allen bei diesem Gericht anhängigen Rechtssachen unterbrochen (`besteht`), wenn die Tätigkeit aufgehört hat; ist das offen, bleibt es `offen`; ist die Sache dort nicht anhängig oder
    hat die Tätigkeit nicht aufgehört, regelt Abs 1 nichts.
    * @key p161/abs1 -/
def unterbrechungBeiStillstand (l : Gerichtslage) : Ausgang :=
  if !l.rechtssacheAnhaengig then .nichtGeregelt
  else if l.nurJournaldienst then .ausgeschlossen
  else Ausgang.ausWertung l.taetigkeitAufgehoert

/-- Kann eine Partei die Aufnahme erwirken? Nach Wegfall des Hindernisses jede der beiden Parteien (Befugnis: ohne Wegfall `ausgeschlossen`); ein Dritter ist nicht erfasst (`nichtGeregelt`).
    * @key p161/abs2 -/
def aufnahmeNachWegfallDesHindernisses (hindernisWeggefallen istPartei : Bool) : Ausgang :=
  if !istPartei then .nichtGeregelt
  else if hindernisWeggefallen then .besteht else .ausgeschlossen

/-! ## Zufällige Verhinderung einer Partei (§ 162) -/

/-- Das Hindernis, das die Partei von der Prozessführung abhält. -/
inductive Verhinderung where
  /-- Die Partei befindet sich zu Kriegszeiten im Militärdienst. -/
  | militaerdienstZuKriegszeiten
  /-- Die Partei hält sich an einem Ort auf, der durch obrigkeitliche Anordnung, Krieg oder andere Ereignisse vom Verkehr mit dem Gericht abgeschnitten ist
      (auch Verweigerung der Rechtshilfe durch die Gerichte des Aufenthaltsstaates, OGH RS0036957; Poststreik, OGH RS0002420). -/
  | vomGerichtAbgeschnitten
  /-- Keines dieser Hindernisse. -/
  | keine
  deriving DecidableEq, Repr

/-- Kann die Unterbrechung angeordnet werden? Eine Befugnis („kann … auf Antrag oder von amtswegen“): ohne eines der beiden Hindernisse ist sie ausgeschlossen; sonst
    besteht sie, wenn zugleich die Besorgnis besteht, dass die Umstände die Prozessführung zu Ungunsten der abwesenden Partei beeinflussen könnten (Wertung `besorgnis`).
    Ob die Partei durch eine Person mit Prozessvollmacht vertreten ist, ist unerheblich (`unterbrechung_unabhaengig_von_vertretung`).
    * @key p162/abs1 -/
def unterbrechungAnordenbar (v : Verhinderung) (besorgnis : Wertung) (_vertretenMitProzessvollmacht : Bool) : Ausgang :=
  match v with
  | .keine => .ausgeschlossen
  | .militaerdienstZuKriegszeiten | .vomGerichtAbgeschnitten => befugnis besorgnis

/-- Kann der Antrag auf Unterbrechung zu Protokoll erklärt werden? Ja (`besteht`); er ist bei dem Gericht anzubringen, bei dem die Rechtssache anhängig ist. Eine andere
    Form oder ein anderes Gericht regelt Satz 1 nicht (`nichtGeregelt`).
    * @key p162/abs2/satz1 -/
def antragZuProtokoll (beimGerichtDerAnhaengigkeit zuProtokollErklaert : Bool) : Ausgang :=
  if beimGerichtDerAnhaengigkeit && zuProtokollErklaert then .besteht else .nichtGeregelt

/-- Entscheidung über den Antrag ohne vorhergehende mündliche Verhandlung (`besteht`, wenn es die Entscheidung über den Antrag nach Abs 1 ist; sonst regelt Satz 2 nichts).
    * @key p162/abs2/satz2 -/
def entscheidungOhneVerhandlung (entscheidungUeberDenAntrag : Bool) : Ausgang :=
  if entscheidungUeberDenAntrag then .besteht else .nichtGeregelt

/-- Darf das Gericht vor der Entscheidung Erhebungen einleiten? Es kann es, soweit sie zur Aufklärung nothwendig sind (Befugnis `befugnis` mit der Wertung der Notwendigkeit).
    * @key p162/abs2/satz2 -/
def erhebungenVorEntscheidung (zurAufklaerungNothwendig : Wertung) : Ausgang := befugnis zurAufklaerungNothwendig

/-- Kann eine Partei die Aufnahme des unterbrochenen Verfahrens erwirken? Jede der Parteien (`besteht`), wenn das Verfahren unterbrochen ist; sonst regelt Abs 3 nichts.
    * @key p162/abs3 -/
def aufnahmeDurchPartei (unterbrochen istPartei : Bool) : Ausgang :=
  if unterbrochen && istPartei then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- § 160 Abs 1: nur im Anwaltsprozess; Tod, Erlöschen und Einstellung unterbrechen, Erkrankung nie, anderes ist nicht geregelt. -/
theorem anwaltswechsel_beispiele :
    unterbrechungBeiAnwaltswechsel .gestorben true false = .besteht ∧ unterbrechungBeiAnwaltswechsel .rechtsanwaltschaftErloschen true false = .besteht ∧
    unterbrechungBeiAnwaltswechsel .ausuebungEingestellt true false = .besteht ∧ unterbrechungBeiAnwaltswechsel .erkrankt true false = .ausgeschlossen ∧
    unterbrechungBeiAnwaltswechsel .andere true false = .ausgeschlossen ∧ unterbrechungBeiAnwaltswechsel .gestorben false false = .ausgeschlossen := by
  decide

/-- Ein mittlerweiliger Stellvertreter ändert an der Unterbrechung nichts (OGH RS0035720). -/
theorem unterbrechung_unabhaengig_vom_stellvertreter (e : Anwaltsereignis) (a : Bool) :
    unterbrechungBeiAnwaltswechsel e a true = unterbrechungBeiAnwaltswechsel e a false := by
  cases e <;> cases a <;> rfl

/-- Dauer: nur mit neuem Rechtsanwalt und Anzeige samt Aufnahme endet die Unterbrechung. -/
theorem dauer_beispiele :
    anwaltsunterbrechungDauert true true true = .ausgeschlossen ∧ anwaltsunterbrechungDauert true true false = .besteht ∧
    anwaltsunterbrechungDauert true false true = .besteht ∧ anwaltsunterbrechungDauert true false false = .besteht ∧
    anwaltsunterbrechungDauert false true true = .nichtGeregelt := by
  decide

/-- § 160 Abs 2 Satz 1 und 2 und Abs 3. -/
theorem auftrag_beispiele :
    auftragZurBestellung true true = .besteht ∧ auftragZurBestellung true false = .ausgeschlossen ∧ auftragZurBestellung false true = .nichtGeregelt ∧
    antragBeimGerichtDerAnhaengigkeit true = .besteht ∧ antragBeimGerichtDerAnhaengigkeit false = .nichtGeregelt ∧
    auftragDurchVorsitzenden true = .besteht ∧ auftragDurchVorsitzenden false = .nichtGeregelt := by
  decide

/-- Fristfiktion mit beidseitigen Grenzfällen: Der Auftrag wird am Montag, 7. 12. 2026, zugestellt (Frist 14 Tage, Ende Montag, 21. 12. 2026). Am 21. 12. gilt die Fiktion noch nicht,
    am 22. 12. gilt sie; wird der Vertreter am 21. 12. bekannt gegeben, gilt sie auch am 22. 12. nicht, am 22. 12. bekannt gegeben gilt sie. -/
theorem aufgenommen_grenzen :
    let b : Fristbeschluss := { andererBeginn := none, zustellungErforderlich := true, zugestelltAm := some (tagNr 2026 12 7), verkuendetAm := tagNr 2026 12 1 }
    alsAufgenommenNachFrist AustrianLawLean.Grundlagen.Fristende.kalender2026 b 14 none (tagNr 2026 12 21) = .nichtGeregelt ∧
    alsAufgenommenNachFrist AustrianLawLean.Grundlagen.Fristende.kalender2026 b 14 none (tagNr 2026 12 22) = .besteht ∧
    alsAufgenommenNachFrist AustrianLawLean.Grundlagen.Fristende.kalender2026 b 14 (some (tagNr 2026 12 21)) (tagNr 2026 12 22) = .nichtGeregelt ∧
    alsAufgenommenNachFrist AustrianLawLean.Grundlagen.Fristende.kalender2026 b 14 (some (tagNr 2026 12 22)) (tagNr 2026 12 22) = .besteht := by
  decide +kernel

/-- Ist die erforderliche Zustellung noch nicht erfolgt, läuft keine Frist und es gibt keine Fiktion. -/
theorem keine_fiktion_vor_zustellung (k : Fristkalender) (v : Tag) (tage : Nat) (t : Option Tag) (heute : Tag) :
    alsAufgenommenNachFrist k { andererBeginn := none, zustellungErforderlich := true, zugestelltAm := none, verkuendetAm := v } tage t heute = .nichtGeregelt := by
  simp [alsAufgenommenNachFrist, richterlichesFristende, AustrianLawLean.ZPO.FristenFestsetzung.fristbeginn]

/-- Satz 4 und 5: Verweis auf § 37 Abs 2 mit Wertung der Reichweite. -/
theorem nachfrist_schriftsatz_beispiele :
    schriftsatzNachFristZuBehandeln37 true true false .ja = .besteht ∧ schriftsatzNachFristZuBehandeln37 true true false .nein = .nichtGeregelt ∧
    schriftsatzNachFristZuBehandeln37 true true false .offen = .offen ∧ schriftsatzNachFristZuBehandeln37 true true true .ja = .nichtGeregelt ∧
    schriftsatzNachFristZuBehandeln37 false true false .ja = .nichtGeregelt ∧ schriftsatzNachFristZuBehandeln37 true false false .ja = .nichtGeregelt := by
  decide

theorem nachfrist_schriftsatz_monoton (a b c : Bool) :
    Monoton (fun w : Wertung => schriftsatzNachFristZuBehandeln37 a b c w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases a <;> cases b <;> cases c <;> simp [schriftsatzNachFristZuBehandeln37, Ausgang.ausWertung]

/-- § 161 Abs 1: Journaldienst allein ist kein Stillstand; ein Stillstand unterbricht, wenn die Sache dort anhängig ist. -/
theorem stillstand_beispiele :
    unterbrechungBeiStillstand ⟨true, false, .ja⟩ = .besteht ∧ unterbrechungBeiStillstand ⟨true, false, .nein⟩ = .nichtGeregelt ∧
    unterbrechungBeiStillstand ⟨true, false, .offen⟩ = .offen ∧ unterbrechungBeiStillstand ⟨true, true, .ja⟩ = .ausgeschlossen ∧
    unterbrechungBeiStillstand ⟨false, false, .ja⟩ = .nichtGeregelt := by
  decide

theorem stillstand_monoton (a b : Bool) :
    Monoton (fun w : Wertung => unterbrechungBeiStillstand ⟨a, b, w⟩) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases a <;> cases b <;> simp [unterbrechungBeiStillstand, Ausgang.ausWertung]

/-- § 161 Abs 2 und § 162 Abs 3: Aufnahme durch eine Partei, nach Wegfall des Hindernisses. -/
theorem aufnahme_beispiele :
    aufnahmeNachWegfallDesHindernisses true true = .besteht ∧ aufnahmeNachWegfallDesHindernisses false true = .ausgeschlossen ∧
    aufnahmeNachWegfallDesHindernisses true false = .nichtGeregelt ∧ aufnahmeNachWegfallDesHindernisses false false = .nichtGeregelt ∧
    aufnahmeDurchPartei true true = .besteht ∧ aufnahmeDurchPartei false true = .nichtGeregelt ∧ aufnahmeDurchPartei true false = .nichtGeregelt := by
  decide

/-- § 162 Abs 1: Hindernis und Besorgnis sind beide nötig; offene Besorgnis bleibt offen. -/
theorem verhinderung_beispiele :
    unterbrechungAnordenbar .militaerdienstZuKriegszeiten .ja false = .besteht ∧ unterbrechungAnordenbar .vomGerichtAbgeschnitten .ja true = .besteht ∧
    unterbrechungAnordenbar .vomGerichtAbgeschnitten .nein false = .ausgeschlossen ∧ unterbrechungAnordenbar .vomGerichtAbgeschnitten .offen false = .offen ∧
    unterbrechungAnordenbar .keine .ja false = .ausgeschlossen ∧ unterbrechungAnordenbar .keine .offen false = .ausgeschlossen := by
  decide

/-- Die Vertretung durch eine Person mit Prozessvollmacht ändert nichts („selbst in dem Falle“). -/
theorem unterbrechung_unabhaengig_von_vertretung (v : Verhinderung) (w : Wertung) :
    unterbrechungAnordenbar v w true = unterbrechungAnordenbar v w false := by
  cases v <;> rfl

theorem unterbrechungAnordenbar_monoton (v : Verhinderung) (b : Bool) :
    Monoton (fun w : Wertung => unterbrechungAnordenbar v w b) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases v <;> cases b <;> simp [unterbrechungAnordenbar, befugnis]

theorem erhebungen_beispiele :
    erhebungenVorEntscheidung .ja = .besteht ∧ erhebungenVorEntscheidung .nein = .ausgeschlossen ∧ erhebungenVorEntscheidung .offen = .offen ∧
    antragZuProtokoll true true = .besteht ∧ antragZuProtokoll true false = .nichtGeregelt ∧ antragZuProtokoll false true = .nichtGeregelt ∧
    entscheidungOhneVerhandlung true = .besteht ∧ entscheidungOhneVerhandlung false = .nichtGeregelt := by
  decide

theorem erhebungenVorEntscheidung_monoton : Monoton erhebungenVorEntscheidung := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> simp [erhebungenVorEntscheidung, befugnis]

end AustrianLawLean.ZPO.UnterbrechungAnwalt160
