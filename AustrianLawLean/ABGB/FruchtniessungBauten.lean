import AustrianLawLean.Grundlagen.Wertung

/-!
# Fruchtnießung: Bauführungen und Verbesserungen (§§ 514 bis 517 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 514 (`NOR12018241`), § 515 (`NOR12018242`), § 516 (`NOR12018243`), § 517 (`NOR12018244`). Gegenstand, Ertrag, Lasten und Erhaltung der Fruchtnießung (§§ 510 bis 513, 518, 519) stehen in `ABGB.FruchtniessungErtragLasten`.

Zitate:
* **§ 514 ABGB:** „Wenn der Eigenthümer Bauführungen, die durch das Alter des Gebäudes, oder durch einen Zufall nothwenig gemacht werden, auf Anzeige des Fruchtnießers auf seine Kosten besorgt; ist ihm der Fruchtnießer, nach Maß der dadurch verbesserten Fruchtnießung, die Zinsen des verwendeten Capitals zu vergüten schuldig.“
* **§ 515 ABGB:** „Kann oder will der Eigenthümer dazu sich nicht verstehen; so ist der Fruchtnießer berechtigt, entweder den Bau zu führen, und nach geendigter Fruchtnießung, gleich einem redlichen Besitzer, den Ersatz zu fordern; oder, für die durch Unterbleibung des Baues vermißte Fruchtnießung, eine angemessene Vergütung zu verlangen.“
* **§ 516 ABGB:** „Bauführungen, welche nicht nothwendig, obgleich sonst zur Vermehrung des Ertrages gedeihlich sind, ist der Fruchtnießer nicht verbunden, ohne vollständige Entschädigung, zu gestatten.“
* **§ 517 ABGB:** „Was der Fruchtnießer ohne Einwilligung des Eigenthümers zur Vermehrung fortdauernder Nutzungen verwendet hat, kann er zurücknehmen; eine Vergütung der aus der Verbesserung noch bestehenden Nutzungen aber kann er nur fordern, in so fern sie ein Geschäftsführer ohne Auftrag zu fordern berechtigt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 514 (5 Treffer), § 515 (2 Treffer), § 516 (5 Treffer), § 517 (3 Treffer), je alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **§§ 514, 515, OGH RS0110915** (`ECLI:AT:OGH0002:1998:RS0110915`, 6 Ob 203/98s, 29. 10. 1998): »Zur notwendigen Bauführung sind weder der Eigentümer noch der Fruchtnießer ohneweiteres verpflichtet, sie sind lediglich dazu berechtigt, und zwar der Eigentümer vor dem Fruchtnießer.« Das Modell führt es (`zurNotwendigenBauungVerpflichtet`, `berechtigtZurNotwendigenBauung`).
* **§§ 514, 516, OGH RS0015321** (`ECLI:AT:OGH0002:1956:RS0015321`, 1956): »Notwendige Bauführung liegt nur vor, wenn sie im Interesse der Erhaltung des Gebäudes notwendig ist ( Nicht also dann, wenn die Konkurrenzfähigkeit eines Geschäftes davon abhängt ).« Das Modell führt die Notwendigkeit als Wertung (`BauAbsicht.notwendig`).
* **§§ 514, 516, OGH RS0015323** (`ECLI:AT:OGH0002:1956:RS0015323`, 1956): »Bei einer vorgenommenen notwendigen Bauführung hat der Fruchtniesser kein Recht, die Wiederherstellung des früheren Zustandes zu begehren. Auch bezüglich nicht notwendiger Bauführung hat der Eigentümer das Recht nicht notwendige Bauten gegen vollständige Entschädigung des Fruchtniessers auch gegen dessen Willen auszuführen, sofern nicht die Bauführung den Fruchtniesser in seinem Gebrauch der dienstbaren Sache oder im Bezug der Nutzungen stört.« Siehe Spannungen.
* **§ 517, OGH RS0011920** (`ECLI:AT:OGH0002:1984:RS0011920`, 7 Ob 752/83, 29. 11. 1984): »Diese Bestimmung schließt eine Geltendmachung des Ersatzanspruches vor Beendigung des Fruchtgenusses aus ( Größenschluß aus § 515 erster Halbsatz ABGB ).« **RS0011921** (`ECLI:AT:OGH0002:1984:RS0011921`): »§ 517 ABGB ist auch auf Bauwerke anzuwenden.« Siehe Spannungen.
* **§§ 516, 517, OGH RS0011834** (`ECLI:AT:OGH0002:1987:RS0011834`): Dem Fruchtnießer eines Hauses stehe nicht das Recht zu, Dachbodenräume zur Nutzung als Fremdenpension auszubauen und zu vermieten; an einen so abgeschlossenen Bestandvertrag sei der Eigentümer nach beendetem Fruchtgenuss nicht gebunden. **RS0011918** (`ECLI:AT:OGH0002:1985:RS0011918`): Die Nutzungen einer vom Eigentümer oder mit seiner Zustimmung neu errichteten Anlage kämen dem Fruchtgenussberechtigten im Zweifel zu. **RS0011773** (`ECLI:AT:OGH0002:1983:RS0011773`) und **RS0011908:** Wohnungsrecht, Kosten der Errichtung, Teilung des Erhaltungsaufwandes. Nicht modelliert.

## Spannungen

### § 516: Gestattungspflicht bei vollständiger Entschädigung
**Art:** Einschränkung

**Wortlaut:** § 516 „Bauführungen, welche nicht nothwendig, obgleich sonst zur Vermehrung des Ertrages gedeihlich sind, ist der Fruchtnießer nicht verbunden, ohne vollständige Entschädigung, zu gestatten.“ (`NOR12018243`)

**Rechtsprechung:** OGH RS0015323 (1 Ob 149/56, 14. 3. 1956): Der Eigentümer habe das Recht, nicht notwendige Bauten gegen vollständige Entschädigung auch gegen den Willen des Fruchtnießers auszuführen, »sofern nicht die Bauführung den Fruchtniesser in seinem Gebrauch der dienstbaren Sache oder im Bezug der Nutzungen stört«.

**Modell:** Der Wortlaut sagt nur, dass der Fruchtnießer ohne vollständige Entschädigung nicht zu gestatten verbunden ist; ob er mit Entschädigung gestatten muss, sagt er nicht (Umkehrschluss, `Lesart516.wortlaut` gibt dort `offen`). Der Rechtssatz bejaht die Pflicht bei vollständiger Entschädigung nur, wenn die Bauführung den Fruchtnießer nicht in Gebrauch oder Nutzungsbezug stört (`Lesart516.rechtsprechung`). Beide gehen genau bei vollständiger Entschädigung auseinander (`lesarten_516_weichen_ab`).

### § 517: Zeitpunkt des Ersatzanspruchs
**Art:** Ergänzung

**Wortlaut:** § 517 „eine Vergütung der aus der Verbesserung noch bestehenden Nutzungen aber kann er nur fordern, in so fern sie ein Geschäftsführer ohne Auftrag zu fordern berechtigt ist.“ (`NOR12018244`)

**Rechtsprechung:** OGH RS0011920 (7 Ob 752/83, 29. 11. 1984): »Diese Bestimmung schließt eine Geltendmachung des Ersatzanspruches vor Beendigung des Fruchtgenusses aus ( Größenschluß aus § 515 erster Halbsatz ABGB ).«

**Modell:** § 517 nennt keinen Zeitpunkt; nach dem Wortlaut ist das Fordern vor Ende des Fruchtgenusses `offen` (`Lesart517.wortlaut`), nach dem Rechtssatz `nein` (`Lesart517.rechtsprechung`). Die Lesarten gehen genau vor dem Ende auseinander (`lesarten_517_weichen_ab`). Der Rechtssatz stützt sich selbst auf einen Größenschluss aus § 515.

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 514 sagt „nach Maß der dadurch verbesserten Fruchtnießung“; wie das Maß zu bestimmen ist, sagt der Wortlaut nicht. Das Modell nimmt es als Eingabe in Promille (`zinsenNachMass`).
* § 515 sagt „Kann oder will der Eigenthümer dazu sich nicht verstehen“; ob eine Frist zu setzen ist und wann Weigerung vorliegt, sagt der Wortlaut nicht. Das Modell führt die Haltung des Eigentümers als dreiwertige Tatsache (`EigentuemerLage`): baut auf Anzeige (§ 514), versteht sich nicht dazu (kann nicht oder will nicht, § 515), noch offen. Können und Wollen sind ein Wert, weil beide dieselbe Folge haben. Fehlt die Anzeige oder die Erklärung, bleibt es bei „noch offen“: Daraus folgt weder Zinspflicht noch Wahlrecht.
* § 514 und § 515 regeln nur die notwendige Bauführung. Ist die Bauführung nicht oder nicht feststehend notwendig, sagen sie nichts (das Modell gibt `offen`); für die nicht notwendige, ertragsfördernde Bauführung gilt § 516.
* RS0110915 sagt, zur notwendigen Bauführung sei „ohneweiteres“ weder der Eigentümer noch der Fruchtnießer verpflichtet; ob ein besonderer Grund (etwa Vertrag) doch verpflichtet, sagt der Rechtssatz nicht. Das Modell gibt dann `offen` (`zurNotwendigenBauungVerpflichtet`).
* § 515 sagt „gleich einem redlichen Besitzer“ und „angemessene Vergütung“; das Maß ist nicht modelliert.
* § 516 sagt „vollständige Entschädigung“; was zu ihr gehört, ist nicht modelliert. Die Tatbestandsmerkmale „nicht nothwendig“ und „zur Vermehrung des Ertrages gedeihlich“ nimmt das Modell als zwei Wertungen (`tatbestand516`); steht der Tatbestand nicht fest, sagt § 516 nichts.
* § 517 sagt „zur Vermehrung fortdauernder Nutzungen verwendet“; ob das zutrifft, nimmt das Modell als Wertung. Ohne feststehende Verwendung dieser Art oder mit Einwilligung des Eigentümers sagt § 517 nichts.
* § 517 verweist auf den „Geschäftsführer ohne Auftrag“; seine Ansprüche stehen im Recht der Geschäftsführung ohne Auftrag (`ABGB.GeschaeftsfuehrungOhneAuftrag`) und werden hier nicht wiederholt.

## Befunde

* **§§ 514, 515: Bei notwendiger Bauführung gilt je nach Haltung des Eigentümers genau eines: Baut er auf Anzeige, schuldet der Fruchtnießer Zinsen (§ 514); versteht er sich nicht dazu, hat der Fruchtnießer das Wahlrecht des § 515; nie beides, und solange die Haltung offen ist, keines von beiden feststehend. Bei nicht notwendiger Bauführung sagen §§ 514, 515 nichts (`zinsen_gdw`, `wahlrecht_gdw`, `genau_eines_bei_notwendig`, `zinsen_und_wahlrecht_nie_beides`, `nicht_notwendig_keine_aussage`).**
* **Ohne besonderen Verpflichtungsgrund ist weder Eigentümer noch Fruchtnießer zur notwendigen Bauführung verpflichtet; berechtigt ist der Eigentümer stets, der Fruchtnießer nachrangig, nur wenn der Eigentümer sich nicht dazu versteht (`keine_baupflicht_ohne_grund`, `eigentuemer_stets_berechtigt`, `fruchtniesser_nachrangig`, `fruchtniesser_je_lage`).**
* **§ 514: Die Zinsen richten sich nach dem Maß der Verbesserung: keine Verbesserung keine Zinsen, volle Verbesserung die vollen Zinsen, nie mehr (`zinsen_ohne_verbesserung`, `zinsen_volle_verbesserung`, `zinsen_hoechstens_voll`).**
* **§ 516: Bei erfülltem Tatbestand (nicht notwendig, ertragsfördernd) ist der Fruchtnießer ohne vollständige Entschädigung in keiner Lesart zur Gestattung verpflichtet; mit Entschädigung weichen Wortlaut und Rechtsprechung ab; ohne den Tatbestand sagt § 516 nichts (`ohne_entschaedigung_keine_pflicht`, `ohne_tatbestand_keine_aussage`, `lesarten_516_weichen_ab`).**
* **§ 517: Ohne Einwilligung des Eigentümers kann der Fruchtnießer, was er zur Vermehrung fortdauernder Nutzungen verwendet hat, zurücknehmen und eine Vergütung nur nach Geschäftsführung ohne Auftrag fordern; mit Einwilligung oder ohne feststehende Verwendung dieser Art trifft die Norm keine Aussage (`zuruecknahme_ohne_einwilligung`, `mit_einwilligung_keine_aussage`, `ohne_fortdauernde_nutzungen_keine_aussage`). Der Ersatz vor Ende des Fruchtgenusses ist nach der Rechtsprechung ausgeschlossen (`lesarten_517_weichen_ab`).**
* **Nicht-Leerheit:** `beispiele_514_515`, `beispiele_516`, `beispiele_517` erreichen jeden Ausgang.

**Annahmen:** (1) Beträge sind ganze Cent, Anteile Promille, die Berechnung rundet ab. (2) Die Notwendigkeit der Bauführung ist eine Wertung, nie vorbelegt (RS0015321). (3) Alle Tatsachen sind Eingaben. (4) Baut der Eigentümer nicht, entsteht kein vom Eigentümer verwendetes Kapital; die Zinspflicht des § 514 wird dann `nein` gegeben, weil ihr Tatbestand fehlt, nicht weil der Wortlaut es sagte. (5) Der Vorrang des Eigentümers vor dem Fruchtnießer stammt aus RS0110915 (zur Rechtslage, die der Rechtssatz beschreibt); der Wortlaut des § 515 nennt den Fruchtnießer nur für den Fall, dass der Eigentümer sich nicht dazu versteht.

## Nicht modelliert

* § 514: Anzeige und Frist (die Anzeige ist im Wert „baut auf Anzeige“ der Haltung des Eigentümers enthalten, nicht einzeln geprüft), das Maß der Verbesserung, die Rückführung (Tilgung) des verwendeten Kapitals.
* § 515: „gleich einem redlichen Besitzer“ (Ersatzmaß nach dem Besitzrecht), „angemessene Vergütung“, die Entscheidung, welche der beiden Wahlmöglichkeiten gewählt wird.
* § 516: Entschädigungshöhe, die Frage, ob eine Störung vorliegt, im Einzelfall (RS0015323: Gebrauch, Nutzungsbezug).
* § 517: Geschäftsführung ohne Auftrag im Einzelnen, die Anwendung auf Bauwerke (RS0011921), Rechtsfolgen für Bestandverträge (RS0011834).
* Die Instandhaltung nach § 513 und die Kosten der Errichtung beim Wohnungsrecht (RS0011773, § 508 in Paket 22).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 514 bis 517 ABGB (Fruchtgenuss: notwendige Bauten, Zinsen, Zurücknahme, Ersatz), OGH RS0015323, RS0011920 | `zinsen_gdw`, `wahlrecht_gdw`, `genau_eines_bei_notwendig`, `zinsen_und_wahlrecht_nie_beides`, `keine_baupflicht_ohne_grund`, `fruchtniesser_nachrangig`, `fruchtniesser_je_lage`, `zinsen_ohne_verbesserung`, `zinsen_volle_verbesserung`, `zinsen_hoechstens_voll`, `ohne_entschaedigung_keine_pflicht`

namespace AustrianLawLean.ABGB.FruchtniessungBauten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 514, 515: Notwendige Bauführung -/

/-- Wer eine Bauführung vornehmen könnte. -/
inductive Bauherr where
  /-- Der Eigentümer der dienstbaren Sache. -/
  | eigentuemer
  /-- Der Fruchtnießer. -/
  | fruchtniesser
  deriving DecidableEq, Repr

/-- Wie sich der Eigentümer zur notwendigen Bauführung stellt (§§ 514, 515). -/
inductive EigentuemerLage where
  /-- § 514: Der Eigentümer besorgt die Bauführung auf Anzeige des Fruchtnießers auf seine Kosten. -/
  | besorgtAufAnzeige
  /-- § 515: Der Eigentümer kann oder will sich dazu nicht verstehen (kann nicht oder will nicht). -/
  | verstehtSichNicht
  /-- Noch keine Anzeige oder noch keine Erklärung des Eigentümers: dazu sagen §§ 514, 515 nichts. -/
  | nochOffen
  deriving DecidableEq, Repr

/-- RS0110915: Zur notwendigen Bauführung ist weder der Eigentümer noch der Fruchtnießer „ohneweiteres“ verpflichtet. Das gilt für beide Seiten gleich, deshalb ohne Bauherr als Eingabe. Ohne besonderen Verpflichtungsgrund (etwa Vertrag) `nein`; mit einem solchen sagt der Rechtssatz („ohneweiteres“) nichts (`offen`). -/
def zurNotwendigenBauungVerpflichtet (besondererVerpflichtungsgrund : Bool) : Wertung :=
  if besondererVerpflichtungsgrund then offen else nein

/-- RS0110915 und § 515: Berechtigt zur notwendigen Bauführung ist »der Eigentümer vor dem Fruchtnießer«. Der Eigentümer ist es stets (`ja`). Der Fruchtnießer ist es nachrangig: `ja`, wenn der Eigentümer sich nicht dazu versteht (§ 515); `nein`, wenn der Eigentümer auf Anzeige baut (Vorrang des Eigentümers, RS0110915); sonst `offen`. -/
def berechtigtZurNotwendigenBauung (wer : Bauherr) (lage : EigentuemerLage) : Wertung :=
  match wer with
  | .eigentuemer => ja
  | .fruchtniesser =>
      match lage with
      | .besorgtAufAnzeige => nein
      | .verstehtSichNicht => ja
      | .nochOffen => offen

/-- **Befund (RS0110915):** Ohne besonderen Verpflichtungsgrund ist keine Seite zur notwendigen Bauführung verpflichtet; mit einem solchen sagt der Rechtssatz nichts. -/
theorem keine_baupflicht_ohne_grund :
    zurNotwendigenBauungVerpflichtet false = nein ∧ zurNotwendigenBauungVerpflichtet true = offen := by
  decide

/-- **Befund (RS0110915):** Der Eigentümer ist zur notwendigen Bauführung stets berechtigt. -/
theorem eigentuemer_stets_berechtigt (l : EigentuemerLage) :
    berechtigtZurNotwendigenBauung .eigentuemer l = ja := by
  cases l <;> rfl

/-- **Befund (§ 515, RS0110915):** Der Fruchtnießer ist nur berechtigt, wenn der Eigentümer sich nicht dazu versteht; baut der Eigentümer auf Anzeige, ist der Fruchtnießer es nicht; ist die Lage offen, bleibt es offen. -/
theorem fruchtniesser_nachrangig (l : EigentuemerLage) :
    berechtigtZurNotwendigenBauung .fruchtniesser l = ja ↔ l = .verstehtSichNicht := by
  cases l <;> decide

/-- **Befund (§ 515, RS0110915):** Der Fruchtnießer ist nicht berechtigt, wenn der Eigentümer auf Anzeige baut; ist noch offen, wie sich der Eigentümer stellt, ist es auch die Berechtigung des Fruchtnießers. -/
theorem fruchtniesser_je_lage :
    berechtigtZurNotwendigenBauung .fruchtniesser .besorgtAufAnzeige = nein ∧
    berechtigtZurNotwendigenBauung .fruchtniesser .nochOffen = offen ∧
    berechtigtZurNotwendigenBauung .fruchtniesser .verstehtSichNicht = ja := by
  decide

/-- Die Lage einer Bauführung. Keine Voreinstellungen. -/
structure BauAbsicht where
  /-- Die Bauführung ist notwendig (Alter des Gebäudes, Zufall, im Interesse der Erhaltung; RS0015321): Wertung. -/
  notwendig : Wertung
  /-- Wie sich der Eigentümer dazu stellt: Er baut auf Anzeige, er versteht sich nicht dazu, oder es ist noch offen. -/
  eigentuemer : EigentuemerLage

/-- § 514: Schuldet der Fruchtnießer dem Eigentümer die Zinsen des verwendeten Kapitals? `ja`, wenn die Bauführung notwendig ist und der Eigentümer auf Anzeige baut. Baut der Eigentümer nicht (§ 515), fehlt der Tatbestand des § 514 feststehend (`nein`, es gibt kein vom Eigentümer verwendetes Kapital). Baut er auf Anzeige, ist die Bauführung aber nicht oder nicht feststehend notwendig, sagt § 514 (nur für notwendige Bauführungen) nichts (`offen`); ebenso, solange die Lage offen ist. -/
def schuldetZinsen (b : BauAbsicht) : Wertung :=
  match b.eigentuemer with
  | .besorgtAufAnzeige => (match b.notwendig with | ja => ja | _ => offen)
  | .verstehtSichNicht => nein
  | .nochOffen => offen

/-- § 515: Hat der Fruchtnießer das Wahlrecht (selbst bauen und später Ersatz fordern oder angemessene Vergütung verlangen)? `ja`, wenn die Bauführung notwendig ist und der Eigentümer sich nicht dazu versteht. Baut der Eigentümer auf Anzeige, fehlt der Tatbestand des § 515 (`nein`). Versteht er sich nicht dazu, ist die Bauführung aber nicht oder nicht feststehend notwendig, sagt § 515 nichts (`offen`); ebenso, solange die Lage offen ist. -/
def hatWahlrecht (b : BauAbsicht) : Wertung :=
  match b.eigentuemer with
  | .besorgtAufAnzeige => nein
  | .verstehtSichNicht => (match b.notwendig with | ja => ja | _ => offen)
  | .nochOffen => offen

/-- **Befund (§ 514):** Der Fruchtnießer schuldet die Zinsen feststehend genau dann, wenn die Bauführung notwendig ist und der Eigentümer auf Anzeige baut. -/
theorem zinsen_gdw (b : BauAbsicht) :
    schuldetZinsen b = ja ↔ (b.notwendig = ja ∧ b.eigentuemer = .besorgtAufAnzeige) := by
  obtain ⟨n, e⟩ := b
  cases n <;> cases e <;> decide

/-- **Befund (§ 515):** Das Wahlrecht besteht feststehend genau dann, wenn die Bauführung notwendig ist und der Eigentümer sich nicht dazu versteht. -/
theorem wahlrecht_gdw (b : BauAbsicht) :
    hatWahlrecht b = ja ↔ (b.notwendig = ja ∧ b.eigentuemer = .verstehtSichNicht) := by
  obtain ⟨n, e⟩ := b
  cases n <;> cases e <;> decide

/-- **Befund (§§ 514, 515):** Bei feststehend notwendiger Bauführung gilt je nach Haltung des Eigentümers genau eines von beiden (Zinsen oder Wahlrecht) oder, solange die Haltung offen ist, keines von beiden feststehend. -/
theorem genau_eines_bei_notwendig (e : EigentuemerLage) :
    (schuldetZinsen ⟨ja, e⟩ = ja ∧ hatWahlrecht ⟨ja, e⟩ = nein) ∨
    (schuldetZinsen ⟨ja, e⟩ = nein ∧ hatWahlrecht ⟨ja, e⟩ = ja) ∨
    (schuldetZinsen ⟨ja, e⟩ = offen ∧ hatWahlrecht ⟨ja, e⟩ = offen) := by
  cases e <;> decide

/-- **Befund (§§ 514, 515):** Beides zugleich gilt nie. -/
theorem zinsen_und_wahlrecht_nie_beides (b : BauAbsicht) : ¬ (schuldetZinsen b = ja ∧ hatWahlrecht b = ja) := by
  obtain ⟨n, e⟩ := b
  cases n <;> cases e <;> decide

/-- **Befund (§ 514, Grenze):** Baut der Eigentümer auf Anzeige, ist die Bauführung aber nicht (feststehend) notwendig, trifft § 514 keine Aussage: kein `nein`. -/
theorem nicht_notwendig_keine_aussage (n : Wertung) (h : n ≠ ja) :
    schuldetZinsen ⟨n, .besorgtAufAnzeige⟩ = offen ∧ hatWahlrecht ⟨n, .verstehtSichNicht⟩ = offen := by
  cases n <;> simp_all [schuldetZinsen, hatWahlrecht]

/-- § 514: Zinsen des verwendeten Kapitals „nach Maß der dadurch verbesserten Fruchtnießung“; das Maß in Promille (0 bis 1000), ganze Cent, abgerundet. -/
def zinsenNachMass (zinsenGesamt verbesserungPromille : Nat) : Nat := zinsenGesamt * verbesserungPromille / 1000

/-- **Befund (§ 514, Grenze unten):** Ohne Verbesserung der Fruchtnießung sind keine Zinsen zu vergüten. -/
theorem zinsen_ohne_verbesserung (z : Nat) : zinsenNachMass z 0 = 0 := by
  unfold zinsenNachMass; simp

/-- **Befund (§ 514, Grenze oben):** Bei voller Verbesserung (1000 Promille) sind die vollen Zinsen zu vergüten. -/
theorem zinsen_volle_verbesserung (z : Nat) : zinsenNachMass z 1000 = z := by
  unfold zinsenNachMass; omega

/-- **Befund (§ 514):** Nie sind mehr als die vollen Zinsen zu vergüten, solange das Maß 1000 Promille nicht übersteigt. -/
theorem zinsen_hoechstens_voll (z p : Nat) (h : p ≤ 1000) : zinsenNachMass z p ≤ z := by
  unfold zinsenNachMass
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm 1000 z]
  exact Nat.mul_le_mul_left z h

/-- **Beispiele (§§ 514, 515, jeder Ausgang):** Eigentümer baut bei notwendiger Bauführung auf Anzeige: Zinsen `ja`, Wahlrecht `nein`; versteht sich nicht dazu: umgekehrt; Lage offen: beides `offen`; nicht notwendig: `offen`; Notwendigkeit offen: `offen`; Halbe Verbesserung halbiert die Zinsen. -/
theorem beispiele_514_515 :
    schuldetZinsen ⟨ja, .besorgtAufAnzeige⟩ = ja ∧ hatWahlrecht ⟨ja, .besorgtAufAnzeige⟩ = nein ∧
    schuldetZinsen ⟨ja, .verstehtSichNicht⟩ = nein ∧ hatWahlrecht ⟨ja, .verstehtSichNicht⟩ = ja ∧
    schuldetZinsen ⟨ja, .nochOffen⟩ = offen ∧ hatWahlrecht ⟨ja, .nochOffen⟩ = offen ∧
    schuldetZinsen ⟨nein, .besorgtAufAnzeige⟩ = offen ∧ hatWahlrecht ⟨nein, .verstehtSichNicht⟩ = offen ∧
    schuldetZinsen ⟨offen, .besorgtAufAnzeige⟩ = offen ∧ hatWahlrecht ⟨offen, .verstehtSichNicht⟩ = offen ∧
    zinsenNachMass 400 500 = 200 := by
  decide

/-! ## § 516: Nicht notwendige Bauführung -/

/-- Lesarten zu § 516 (siehe Spannungen). -/
inductive Lesart516 where
  /-- Wortlaut: nur „ohne vollständige Entschädigung“ besteht keine Pflicht zur Gestattung. -/
  | wortlaut
  /-- OGH RS0015323: Mit vollständiger Entschädigung besteht die Pflicht, sofern die Bauführung den Fruchtnießer nicht stört. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 516, Tatbestand: Die Bauführung ist „nicht nothwendig, obgleich sonst zur Vermehrung des Ertrages gedeihlich“. Beides sind Wertungen; der Tatbestand steht fest (`ja`), wenn die Bauführung feststehend nicht notwendig und feststehend ertragsfördernd ist. -/
def tatbestand516 (notwendig ertragsfoerdernd : Wertung) : Wertung := und (nicht notwendig) ertragsfoerdernd

/-- § 516: Ist der Fruchtnießer verpflichtet, eine nicht notwendige, ertragsfördernde Bauführung des Eigentümers zu gestatten? Steht der Tatbestand des § 516 fest: ohne vollständige Entschädigung `nein`; mit ihr Wortlaut `offen`, Rechtsprechung `ja`, wenn die Bauführung den Fruchtnießer nicht stört, sonst `nein`. Steht der Tatbestand nicht fest (notwendige Bauführung: §§ 514, 515; nicht ertragsfördernd), sagt § 516 nichts (`offen`). -/
def muessenGestatten (l : Lesart516) (notwendig ertragsfoerdernd : Wertung)
    (vollstaendigEntschaedigt stoertFruchtniesser : Bool) : Wertung :=
  match tatbestand516 notwendig ertragsfoerdernd with
  | ja =>
      if vollstaendigEntschaedigt then
        (match l with
          | .wortlaut => offen
          | .rechtsprechung => if stoertFruchtniesser then nein else ja)
      else nein
  | _ => offen

/-- **Befund (§ 516):** Ohne vollständige Entschädigung besteht bei erfülltem Tatbestand in keiner Lesart eine Pflicht zur Gestattung. -/
theorem ohne_entschaedigung_keine_pflicht (l : Lesart516) (s : Bool) :
    muessenGestatten l nein ja false s = nein := by
  cases l <;> simp [muessenGestatten, tatbestand516, nicht, und]

/-- **Befund (§ 516, Grenze):** Ist die Bauführung feststehend notwendig oder nicht ertragsfördernd, trifft § 516 keine Aussage. -/
theorem ohne_tatbestand_keine_aussage (l : Lesart516) (e s : Bool) :
    muessenGestatten l ja ja e s = offen ∧ muessenGestatten l nein nein e s = offen := by
  cases l <;> cases e <;> cases s <;> decide

/-- **Befund (Spannung Einschränkung):** Bei erfülltem Tatbestand und vollständiger Entschädigung gehen die Lesarten immer auseinander: Der Wortlaut sagt nichts, die Rechtsprechung entscheidet. -/
theorem lesarten_516_weichen_ab (s : Bool) :
    muessenGestatten .wortlaut nein ja true s ≠ muessenGestatten .rechtsprechung nein ja true s := by
  cases s <;> decide

/-- **Beispiele (§ 516, Grenzen beidseitig):** Mit Entschädigung ohne Störung `ja` (Rechtsprechung), mit Störung `nein`, ohne Entschädigung `nein`, nach dem Wortlaut mit Entschädigung `offen`; notwendige Bauführung oder offene Ertragsförderung: `offen`. -/
theorem beispiele_516 :
    muessenGestatten .rechtsprechung nein ja true false = ja ∧ muessenGestatten .rechtsprechung nein ja true true = nein ∧
    muessenGestatten .rechtsprechung nein ja false false = nein ∧ muessenGestatten .wortlaut nein ja true false = offen ∧
    muessenGestatten .rechtsprechung ja ja true false = offen ∧ muessenGestatten .rechtsprechung nein offen true false = offen := by
  decide

/-! ## § 517: Verbesserungen ohne Einwilligung des Eigentümers -/

/-- Der gemeinsame Tatbestand beider Halbsätze des § 517: Verwendung „zur Vermehrung fortdauernder Nutzungen“ ohne Einwilligung des Eigentümers. `ja` bei feststehender Verwendung und ohne Einwilligung; sonst trifft die Norm keine Aussage (`offen`). -/
def tatbestand517 (fortdauerndeNutzungen : Wertung) (einwilligungEigentuemer : Bool) : Wertung :=
  if einwilligungEigentuemer then offen else (match fortdauerndeNutzungen with | ja => ja | _ => offen)

/-- § 517 Halbsatz 1: Kann der Fruchtnießer zurücknehmen, was er ohne Einwilligung des Eigentümers „zur Vermehrung fortdauernder Nutzungen verwendet hat“? Folgt dem Tatbestand `tatbestand517` (die Halbsätze haben dieselbe Voraussetzung, nur eine andere Rechtsfolge). -/
def kannZuruecknehmen (fortdauerndeNutzungen : Wertung) (einwilligungEigentuemer : Bool) : Wertung :=
  tatbestand517 fortdauerndeNutzungen einwilligungEigentuemer

/-- § 517 Halbsatz 2: Gilt für die Vergütung der noch bestehenden Nutzungen nur der Maßstab des Geschäftsführers ohne Auftrag? Folgt demselben Tatbestand `tatbestand517` wie das Zurücknehmen. -/
def verguetungNurWieGeschaeftsfuehrer (fortdauerndeNutzungen : Wertung) (einwilligungEigentuemer : Bool) : Wertung :=
  tatbestand517 fortdauerndeNutzungen einwilligungEigentuemer

/-- **Befund (§ 517):** Ohne Einwilligung des Eigentümers kann der Fruchtnießer zurücknehmen, und eine Vergütung nur im Maß der Geschäftsführung ohne Auftrag fordern. -/
theorem zuruecknahme_ohne_einwilligung :
    kannZuruecknehmen ja false = ja ∧ verguetungNurWieGeschaeftsfuehrer ja false = ja := by
  decide

/-- **Befund (§ 517, Gegenprobe):** Mit Einwilligung trifft die Norm keine Aussage. -/
theorem mit_einwilligung_keine_aussage (w : Wertung) :
    kannZuruecknehmen w true = offen ∧ verguetungNurWieGeschaeftsfuehrer w true = offen := by
  simp [kannZuruecknehmen, verguetungNurWieGeschaeftsfuehrer, tatbestand517]

/-- **Befund (§ 517, Grenze):** Steht die Verwendung zur Vermehrung fortdauernder Nutzungen nicht fest, trifft die Norm keine Aussage. -/
theorem ohne_fortdauernde_nutzungen_keine_aussage (w : Wertung) (h : w ≠ ja) (e : Bool) :
    kannZuruecknehmen w e = offen ∧ verguetungNurWieGeschaeftsfuehrer w e = offen := by
  cases w <;> cases e <;> simp_all [kannZuruecknehmen, verguetungNurWieGeschaeftsfuehrer, tatbestand517]

/-- Lesarten zum Zeitpunkt des Ersatzanspruchs (siehe Spannungen). -/
inductive Lesart517 where
  /-- Wortlaut: § 517 nennt keinen Zeitpunkt. -/
  | wortlaut
  /-- OGH RS0011920: Nicht vor Beendigung des Fruchtgenusses. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 517: Kann der Ersatzanspruch bereits geltend gemacht werden? Nach dem Ende des Fruchtgenusses `ja`: Das heißt nur, dass der Zeitpunkt erreicht ist; ob die Voraussetzungen des Anspruchs vorliegen (Verwendung ohne Einwilligung, `tatbestand517`), ist davon getrennt, und der Maßstab bleibt Geschäftsführung ohne Auftrag. Davor: Wortlaut `offen`, Rechtsprechung `nein`. -/
def ersatzGeltendMachbar (l : Lesart517) (fruchtgenussBeendet : Bool) : Wertung :=
  if fruchtgenussBeendet then ja
  else match l with
    | .wortlaut => offen
    | .rechtsprechung => nein

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau vor dem Ende des Fruchtgenusses auseinander. -/
theorem lesarten_517_weichen_ab (b : Bool) :
    ersatzGeltendMachbar .wortlaut b ≠ ersatzGeltendMachbar .rechtsprechung b ↔ b = false := by
  cases b <;> decide

/-- **Beispiele (§ 517, jeder Ausgang):** Ohne Einwilligung bei Verwendung zur Vermehrung fortdauernder Nutzungen `ja`, mit Einwilligung oder ohne feststehende Verwendung `offen`; vor dem Ende nach der Rechtsprechung `nein`, nach dem Wortlaut `offen`, nach dem Ende `ja`. -/
theorem beispiele_517 :
    kannZuruecknehmen ja false = ja ∧ kannZuruecknehmen ja true = offen ∧ kannZuruecknehmen nein false = offen ∧
    kannZuruecknehmen offen false = offen ∧
    ersatzGeltendMachbar .rechtsprechung false = nein ∧ ersatzGeltendMachbar .wortlaut false = offen ∧
    ersatzGeltendMachbar .rechtsprechung true = ja := by
  decide

end AustrianLawLean.ABGB.FruchtniessungBauten
