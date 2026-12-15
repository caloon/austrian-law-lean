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
* § 515 sagt „Kann oder will der Eigenthümer dazu sich nicht verstehen“; ob eine Frist zu setzen ist und wann Weigerung vorliegt, sagt der Wortlaut nicht. Das Modell führt es als Tatsache (`eigentuemerBautAufAnzeige`).
* § 515 sagt „gleich einem redlichen Besitzer“ und „angemessene Vergütung“; das Maß ist nicht modelliert.
* § 516 sagt „vollständige Entschädigung“; was zu ihr gehört, ist nicht modelliert.
* § 517 verweist auf den „Geschäftsführer ohne Auftrag“; seine Ansprüche stehen im Recht der Geschäftsführung ohne Auftrag (`ABGB.GeschaeftsfuehrungOhneAuftrag`) und werden hier nicht wiederholt.

## Befunde

* **§§ 514, 515: Bei notwendiger Bauführung gilt genau eines: Baut der Eigentümer auf Anzeige, schuldet der Fruchtnießer Zinsen (§ 514); sonst hat er das Wahlrecht des § 515; nie beides (`zinsen_gdw`, `wahlrecht_gdw`, `genau_eines_bei_notwendig`, `nie_beides`).**
* **Weder Eigentümer noch Fruchtnießer sind zur notwendigen Bauführung verpflichtet, berechtigt ist zuerst der Eigentümer (`keine_baupflicht`, `eigentuemer_vor_fruchtniesser`).**
* **§ 514: Die Zinsen richten sich nach dem Maß der Verbesserung: keine Verbesserung keine Zinsen, volle Verbesserung die vollen Zinsen, nie mehr (`zinsen_ohne_verbesserung`, `zinsen_volle_verbesserung`, `zinsen_hoechstens_voll`).**
* **§ 516: Ohne vollständige Entschädigung ist der Fruchtnießer in keiner Lesart zur Gestattung verpflichtet; mit Entschädigung weichen Wortlaut und Rechtsprechung ab (`ohne_entschaedigung_keine_pflicht`, `lesarten_516_weichen_ab`).**
* **§ 517: Ohne Einwilligung des Eigentümers kann der Fruchtnießer zurücknehmen und eine Vergütung nur nach Geschäftsführung ohne Auftrag fordern; mit Einwilligung trifft die Norm keine Aussage (`zuruecknahme_ohne_einwilligung`, `mit_einwilligung_keine_aussage`). Der Ersatz vor Ende des Fruchtgenusses ist nach der Rechtsprechung ausgeschlossen (`lesarten_517_weichen_ab`).**
* **Nicht-Leerheit:** `beispiele_514_515`, `beispiele_516`, `beispiele_517` erreichen jeden Ausgang.

**Annahmen:** (1) Beträge sind ganze Cent, Anteile Promille, die Berechnung rundet ab. (2) Die Notwendigkeit der Bauführung ist eine Wertung, nie vorbelegt (RS0015321). (3) Alle Tatsachen sind Eingaben.

## Nicht modelliert

* § 514: Anzeige und Frist, das Maß der Verbesserung, die Rückführung (Tilgung) des verwendeten Kapitals.
* § 515: „gleich einem redlichen Besitzer“ (Ersatzmaß nach dem Besitzrecht), „angemessene Vergütung“, die Entscheidung, welche der beiden Wahlmöglichkeiten gewählt wird.
* § 516: Entschädigungshöhe, die Frage, ob eine Störung vorliegt, im Einzelfall (RS0015323: Gebrauch, Nutzungsbezug).
* § 517: Geschäftsführung ohne Auftrag im Einzelnen, die Anwendung auf Bauwerke (RS0011921), Rechtsfolgen für Bestandverträge (RS0011834).
* Die Instandhaltung nach § 513 und die Kosten der Errichtung beim Wohnungsrecht (RS0011773, § 508 in Paket 22).

Keine Rechtsauskunft. Siehe README.
-/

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

/-- RS0110915: Zur notwendigen Bauführung ist weder der Eigentümer noch der Fruchtnießer „ohneweiteres“ verpflichtet. -/
def zurNotwendigenBauungVerpflichtet (_ : Bauherr) : Wertung := nein

/-- RS0110915 und § 515: Berechtigt zur notwendigen Bauführung ist der Eigentümer vor dem Fruchtnießer: Der Fruchtnießer nur, wenn der Eigentümer „dazu sich nicht verstehen“ kann oder will. -/
def berechtigtZurNotwendigenBauung (wer : Bauherr) (eigentuemerKannOderWill : Bool) : Bool :=
  match wer with
  | .eigentuemer => eigentuemerKannOderWill
  | .fruchtniesser => !eigentuemerKannOderWill

/-- **Befund (RS0110915):** Keine Seite ist zur notwendigen Bauführung verpflichtet. -/
theorem keine_baupflicht (w : Bauherr) : zurNotwendigenBauungVerpflichtet w = nein := rfl

/-- **Befund (§ 515, RS0110915):** Der Fruchtnießer darf nur bauen, wenn der Eigentümer nicht kann oder will; sonst darf der Eigentümer. Genau eine Seite ist berechtigt. -/
theorem eigentuemer_vor_fruchtniesser (k : Bool) :
    berechtigtZurNotwendigenBauung .fruchtniesser k = !berechtigtZurNotwendigenBauung .eigentuemer k := by
  cases k <;> rfl

/-- Die Lage einer Bauführung. Keine Voreinstellungen. -/
structure BauAbsicht where
  /-- Die Bauführung ist notwendig (Alter des Gebäudes, Zufall, im Interesse der Erhaltung; RS0015321): Wertung. -/
  notwendig : Wertung
  /-- Der Eigentümer besorgt die Bauführung auf Anzeige des Fruchtnießers auf seine Kosten. -/
  eigentuemerBautAufAnzeige : Bool

/-- § 514: Schuldet der Fruchtnießer dem Eigentümer die Zinsen des verwendeten Kapitals? `ja`, wenn die Bauführung notwendig ist und der Eigentümer auf Anzeige baut. -/
def schuldetZinsen (b : BauAbsicht) : Wertung := und b.notwendig (ofBool b.eigentuemerBautAufAnzeige)

/-- § 515: Hat der Fruchtnießer das Wahlrecht (selbst bauen und später Ersatz fordern oder angemessene Vergütung verlangen)? `ja`, wenn die Bauführung notwendig ist und der Eigentümer nicht baut. -/
def hatWahlrecht (b : BauAbsicht) : Wertung := und b.notwendig (ofBool (!b.eigentuemerBautAufAnzeige))

/-- **Befund (§ 514):** Der Fruchtnießer schuldet die Zinsen feststehend genau dann, wenn die Bauführung notwendig ist und der Eigentümer auf Anzeige baut. -/
theorem zinsen_gdw (b : BauAbsicht) :
    schuldetZinsen b = ja ↔ (b.notwendig = ja ∧ b.eigentuemerBautAufAnzeige = true) := by
  obtain ⟨n, e⟩ := b
  cases n <;> cases e <;> decide

/-- **Befund (§ 515):** Das Wahlrecht besteht feststehend genau dann, wenn die Bauführung notwendig ist und der Eigentümer nicht baut. -/
theorem wahlrecht_gdw (b : BauAbsicht) :
    hatWahlrecht b = ja ↔ (b.notwendig = ja ∧ b.eigentuemerBautAufAnzeige = false) := by
  obtain ⟨n, e⟩ := b
  cases n <;> cases e <;> decide

/-- **Befund (§§ 514, 515):** Bei feststehend notwendiger Bauführung gilt genau eines von beiden: Zinsen oder Wahlrecht. -/
theorem genau_eines_bei_notwendig (e : Bool) :
    (schuldetZinsen ⟨ja, e⟩ = ja ∧ hatWahlrecht ⟨ja, e⟩ = nein) ∨
    (schuldetZinsen ⟨ja, e⟩ = nein ∧ hatWahlrecht ⟨ja, e⟩ = ja) := by
  cases e <;> decide

/-- **Befund (§§ 514, 515):** Beides zugleich gilt nie. -/
theorem nie_beides (b : BauAbsicht) : ¬ (schuldetZinsen b = ja ∧ hatWahlrecht b = ja) := by
  obtain ⟨n, e⟩ := b
  cases n <;> cases e <;> decide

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

/-- **Beispiele (§§ 514, 515, jeder Ausgang):** Eigentümer baut bei notwendiger Bauführung: Zinsen `ja`, Wahlrecht `nein`; baut nicht: umgekehrt; nicht notwendig: beides `nein`; Notwendigkeit offen: `offen`; Halbe Verbesserung halbiert die Zinsen. -/
theorem beispiele_514_515 :
    schuldetZinsen ⟨ja, true⟩ = ja ∧ hatWahlrecht ⟨ja, true⟩ = nein ∧
    schuldetZinsen ⟨ja, false⟩ = nein ∧ hatWahlrecht ⟨ja, false⟩ = ja ∧
    schuldetZinsen ⟨nein, true⟩ = nein ∧ hatWahlrecht ⟨nein, false⟩ = nein ∧
    schuldetZinsen ⟨offen, true⟩ = offen ∧ hatWahlrecht ⟨offen, false⟩ = offen ∧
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

/-- § 516: Ist der Fruchtnießer verpflichtet, eine nicht notwendige, ertragsfördernde Bauführung des Eigentümers zu gestatten? Ohne vollständige Entschädigung `nein`. Mit ihr: Wortlaut `offen`; Rechtsprechung `ja`, wenn die Bauführung den Fruchtnießer nicht stört, sonst `nein`. -/
def muessenGestatten (l : Lesart516) (vollstaendigEntschaedigt stoertFruchtniesser : Bool) : Wertung :=
  if vollstaendigEntschaedigt then
    (match l with
      | .wortlaut => offen
      | .rechtsprechung => if stoertFruchtniesser then nein else ja)
  else nein

/-- **Befund (§ 516):** Ohne vollständige Entschädigung besteht in keiner Lesart eine Pflicht zur Gestattung. -/
theorem ohne_entschaedigung_keine_pflicht (l : Lesart516) (s : Bool) : muessenGestatten l false s = nein := by
  cases l <;> simp [muessenGestatten]

/-- **Befund (Spannung Einschränkung):** Bei vollständiger Entschädigung gehen die Lesarten immer auseinander: Der Wortlaut sagt nichts, die Rechtsprechung entscheidet. -/
theorem lesarten_516_weichen_ab (s : Bool) :
    muessenGestatten .wortlaut true s ≠ muessenGestatten .rechtsprechung true s := by
  cases s <;> decide

/-- **Beispiele (§ 516, Grenzen beidseitig):** Mit Entschädigung ohne Störung `ja` (Rechtsprechung), mit Störung `nein`, ohne Entschädigung `nein`, nach dem Wortlaut mit Entschädigung `offen`. -/
theorem beispiele_516 :
    muessenGestatten .rechtsprechung true false = ja ∧ muessenGestatten .rechtsprechung true true = nein ∧
    muessenGestatten .rechtsprechung false false = nein ∧ muessenGestatten .wortlaut true false = offen := by
  decide

/-! ## § 517: Verbesserungen ohne Einwilligung des Eigentümers -/

/-- § 517 Halbsatz 1: Kann der Fruchtnießer das ohne Einwilligung des Eigentümers Verwendete zurücknehmen? `ja` ohne Einwilligung; mit Einwilligung trifft die Norm keine Aussage (`offen`). -/
def kannZuruecknehmen (einwilligungEigentuemer : Bool) : Wertung :=
  if einwilligungEigentuemer then offen else ja

/-- § 517 Halbsatz 2: Gilt für die Vergütung der noch bestehenden Nutzungen nur der Maßstab des Geschäftsführers ohne Auftrag? `ja` ohne Einwilligung des Eigentümers; mit Einwilligung `offen`. -/
def verguetungNurWieGeschaeftsfuehrer (einwilligungEigentuemer : Bool) : Wertung :=
  if einwilligungEigentuemer then offen else ja

/-- **Befund (§ 517):** Ohne Einwilligung des Eigentümers kann der Fruchtnießer zurücknehmen, und eine Vergütung nur im Maß der Geschäftsführung ohne Auftrag fordern. -/
theorem zuruecknahme_ohne_einwilligung :
    kannZuruecknehmen false = ja ∧ verguetungNurWieGeschaeftsfuehrer false = ja := by
  decide

/-- **Befund (§ 517, Gegenprobe):** Mit Einwilligung trifft die Norm keine Aussage. -/
theorem mit_einwilligung_keine_aussage :
    kannZuruecknehmen true = offen ∧ verguetungNurWieGeschaeftsfuehrer true = offen := by
  decide

/-- Lesarten zum Zeitpunkt des Ersatzanspruchs (siehe Spannungen). -/
inductive Lesart517 where
  /-- Wortlaut: § 517 nennt keinen Zeitpunkt. -/
  | wortlaut
  /-- OGH RS0011920: Nicht vor Beendigung des Fruchtgenusses. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 517: Kann der Ersatzanspruch bereits geltend gemacht werden? Nach dem Ende des Fruchtgenusses `ja` (der Maßstab bleibt Geschäftsführung ohne Auftrag); davor: Wortlaut `offen`, Rechtsprechung `nein`. -/
def ersatzGeltendMachbar (l : Lesart517) (fruchtgenussBeendet : Bool) : Wertung :=
  if fruchtgenussBeendet then ja
  else match l with
    | .wortlaut => offen
    | .rechtsprechung => nein

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau vor dem Ende des Fruchtgenusses auseinander. -/
theorem lesarten_517_weichen_ab (b : Bool) :
    ersatzGeltendMachbar .wortlaut b ≠ ersatzGeltendMachbar .rechtsprechung b ↔ b = false := by
  cases b <;> decide

/-- **Beispiele (§ 517, jeder Ausgang):** Ohne Einwilligung `ja`, mit Einwilligung `offen`; vor dem Ende nach der Rechtsprechung `nein`, nach dem Wortlaut `offen`, nach dem Ende `ja`. -/
theorem beispiele_517 :
    kannZuruecknehmen false = ja ∧ kannZuruecknehmen true = offen ∧
    ersatzGeltendMachbar .rechtsprechung false = nein ∧ ersatzGeltendMachbar .wortlaut false = offen ∧
    ersatzGeltendMachbar .rechtsprechung true = ja := by
  decide

end AustrianLawLean.ABGB.FruchtniessungBauten
