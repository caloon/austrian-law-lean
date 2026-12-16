import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinschaft: Verwalter, mehrere Verwalter und Teilung der Nutzungen (§§ 837, 838, 840 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 837 (`NOR12018560`), § 838 (`NOR12018561`), § 840 (`NOR12018563`). Die Verwaltung durch Mehrheitsbeschluss, die Bestellung des Verwalters (§ 836), die Verteilung nach Anteilen (§ 839) und die Aufhebung der Gemeinschaft (§§ 830, 841, 843) stehen in `ABGB.Miteigentum` (nur im Text erwähnt, kein `import`; die Verteilung des Erlöses in § 840 Satz 3 steht dort in `ABGB.Miteigentum.verteile`). Die Quellen der Gemeinschaft, den Beweis des Anteils und die Bindung zur Fortsetzung (§§ 826, 827, 831, 832) behandelt das Modul `GemeinschaftQuellenFortsetzung` desselben Pakets (nur im Text erwähnt, kein `import`). Die Rechte und Pflichten des Machthabers (§§ 1002 ff) stehen in `ABGB.Bevollmaechtigung`, die Geschäftsführung ohne Auftrag (§§ 1035 ff) in `ABGB.GeschaeftsfuehrungOhneAuftrag`.

Zitate:
* **§ 837 ABGB:** „Der Verwalter des gemeinschaftlichen Gutes wird als ein Machthaber angesehen. Er ist einerseits verbunden, ordentliche Rechnung abzulegen; andererseits aber befugt, alle nützlich gemachte Auslagen in Abrechnung zu bringen. Dieses gilt auch in dem Falle, daß ein Theilgenosse ein gemeinschaftliches Gut ohne Auftrag der übrigen Theilnehmer verwaltet.“
* **§ 838 ABGB:** „Wird die Verwaltung Mehrern überlassen; so entscheidet auch unter ihnen die Mehrheit der Stimmen.“
* **§ 840 ABGB:** „Ordentlicher Weise sind die erzielten Nutzungen in Natur zu theilen. Ist aber diese Vertheilungsart nicht thunlich; so ist jeder berechtigt, auf die öffentliche Feilbiethung zu dringen. Der gelöste Werth wird den Theilhabern verhältnißmäßig entrichtet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 837 (113 Treffer, die ersten zehn gelesen, **103 nicht gelesen**), § 838 (2 Treffer, beide gelesen), § 840 (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (nur Aussagen, die in ihnen stehen):
* **§ 837, OGH RS0114179** (`ECLI:AT:OGH0002:2000:RS0114179`, 1 Ob 36/00a u. a.; zuletzt 5 Ob 10/24t, 12. 3. 2024): »Gemäß § 837 dritter Satz ABGB wird ein einzelner Teilhaber, der ein gemeinschaftliches Gut ohne Auftrag der übrigen verwaltet, im Bereich der ordentlichen Verwaltung als bevollmächtigt angesehen, wenn die übrigen Teilhaber den Verwaltungshandlungen nicht widersprechen, obwohl sie vom auftragslosen Handeln Kenntnis haben.« **RS0013751** (`ECLI:AT:OGH0002:1985:RS0013751`, 5 Ob 85/85 u. a.; 12. 3. 2024): »Da der Verwalter gem § 837 ABGB als Machthaber anzusehen ist, hat er auch alle Rechte und Pflichten eines Machthabers nach §§ 1002 ff ABGB.« **RS0013782** (`ECLI:AT:OGH0002:1957:RS0013782`, 1 Ob 540/57 u. a.; 12. 3. 2024): »Auch ein Miteigentümer ist bezüglich der eigenmächtig auf die gemeinschaftliche Sache getätigten Aufwendungen wie ein Geschäftsführer ohne Auftrag zu behandeln und kann entsprechenden Ersatz begehren (vergleiche auch 3 Ob 277/55).« **RS0013418** (`ECLI:AT:OGH0002:1972:RS0013418`, 1 Ob 67/72 u. a.; zuletzt 1 Ob 115/26g, 25. 9. 2026): »Der vom Minderheitseigentümer oder Hälfteeigentümer ohne Zustimmung der übrigen Eigentumsgenossen abgeschlossene Bestandvertrag bindet diese nicht; sie können vielmehr gegen den Bestandnehmer mit Räumungsklage vorgehen (mit eingehender Darstellung der bisherigen, nicht einheitlichen Judikatur).« **RS0013215** (`ECLI:AT:OGH0002:1966:RS0013215`, 7 Ob 99/66 u. a.; 6. 4. 2022): »Die gemeinsame einverständliche Selbstverwaltung setzt die Einigung der beiden Hälfteeigentümer über alle Verwaltungshandlungen voraus. Wenn eine Einigung über die gemeinsame Selbstverwaltung nicht zustande kommt, bleibt als einziger Ausweg die Bestellung eines Verwalters.« **RS0131183** (`ECLI:AT:OGH0002:2016:RS0131183`, 5 Ob 197/16f u. a.; 12. 3. 2024) zum Rechtsweg der Rechnungslegung gegen einen faktisch verwaltenden Mit- und Wohnungseigentümer und die Rechtssätze zum Wohnungseigentum (RS0125809, RS0013566, RS0013747) sind nicht modelliert.
* **§ 838:** Die beiden Rechtssätze (RS0013207 zur Schikane, RS0015663 zu provisorischen Zubauten durch den Außerstreitrichter) betreffen die Mehrheitsregel nicht und sind nicht verwertet.
* **§ 840:** Der einzige Rechtssatz (RS0102626, `ECLI:AT:OGH0002:1996:RS0102626`) lautet »Informationen zu § 840 ABGB Siehe die Entscheidungen bei § 833, § 835, § 839 ABGB.« und enthält keine Rechtsaussage.

## Spannungen

### Ein Teilhaber, der ohne Auftrag verwaltet, gilt im Bereich der ordentlichen Verwaltung als bevollmächtigt, obwohl § 837 Satz 3 nur die Rechnungslegung und die Auslagen nennt
**Art:** Ergänzung

**Wortlaut:** § 837 Satz 3 ABGB: „Dieses gilt auch in dem Falle, daß ein Theilgenosse ein gemeinschaftliches Gut ohne Auftrag der übrigen Theilnehmer verwaltet.“ (`NOR12018560`); „Dieses“ bezieht sich auf Satz 2: die Pflicht zur Rechnungslegung und die Befugnis, Auslagen in Abrechnung zu bringen.

**Rechtsprechung:** OGH RS0114179 (zuletzt 5 Ob 10/24t, 12. 3. 2024): »Gemäß § 837 dritter Satz ABGB wird ein einzelner Teilhaber, der ein gemeinschaftliches Gut ohne Auftrag der übrigen verwaltet, im Bereich der ordentlichen Verwaltung als bevollmächtigt angesehen, wenn die übrigen Teilhaber den Verwaltungshandlungen nicht widersprechen, obwohl sie vom auftragslosen Handeln Kenntnis haben.«

**Modell:** `alsBevollmaechtigtAngesehen` hat zwei Lesarten (`Lesart`): `wortlaut` (Satz 3 sagt zur Bevollmächtigung nichts: `none`) und `rechtsprechung` (bei Verwaltung ohne Auftrag im Bereich der ordentlichen Verwaltung, ohne Widerspruch trotz Kenntnis: `some true`). Für die übrigen Fälle sagt auch der Rechtssatz nichts (`none`). Beispiel: `beispiel_bevollmaechtigt`, Unterschied: `lesarten_837_weichen_ab_gdw`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 837 Satz 1 „wird als ein Machthaber angesehen“ ist eine Gleichstellung mit dem Machthaber (§§ 1002 ff); die Folgen (RS0013751: alle Rechte und Pflichten eines Machthabers) sind eine Verweisung und nicht modelliert.
* § 837 Satz 2 „ordentliche Rechnung abzulegen“ und „alle nützlich gemachte Auslagen in Abrechnung zu bringen“: Das Modell führt nur, ob die Pflicht trifft (`pflichtZurRechnung`) und welche Auslagen Satz 2 erfasst (`abrechnungFeststehend`, `abrechnungMoeglich`); was „ordentliche“ Rechnung im Einzelnen ist, ist nicht modelliert. „Nützlich“ ist ein unbestimmter Begriff und eine `Wertung`; für nicht nützliche Auslagen sagt Satz 2 nichts (kein Umkehrschluss: nicht abrechenbar), das Modell zählt sie nur nicht als von Satz 2 erfasst.
* § 837 Satz 3 nennt „ein Theilgenosse“, der „ohne Auftrag der übrigen“ verwaltet; ob der Auftrag aller übrigen fehlen muss oder der eines Teils genügt, sagt der Wortlaut nicht; das Modell nimmt den Fall als Tatsache (teilgenosseOhneAuftrag).
* § 838 sagt „Mehrern“ (mindestens zwei Verwalter) und „die Mehrheit der Stimmen“. Ob die Stimmen nach Köpfen oder nach Anteilen zählen, sagt der Wortlaut nicht; anders als § 833 Satz 2 (nach „Verhältniß der Antheile“) nennt § 838 keinen Maßstab. Das Modell zählt je Verwalter eine Stimme (Annahme). Bei Stimmengleichheit sagt § 838 nichts (§ 835 Satz 2 regelt gleiche Stimmen der Mitglieder der Gemeinschaft, nicht der Verwalter); das Modell nennt dort keine Aussage (`none`).
* § 840 „Ordentlicher Weise“ meint die Regel; die Teilung in Natur ist daher nur dann zu verlangen, wenn sie „thunlich“ ist. „Nicht thunlich“ ist ein unbestimmter Begriff und eine `Wertung`. Bei offener Thunlichkeit trifft das Modell keine Aussage (`none`).
* § 840 Satz 2 „so ist jeder berechtigt, auf die öffentliche Feilbiethung zu dringen“ gilt nach dem Wortlaut nur, wenn die Teilung in Natur nicht thunlich ist; ist sie thunlich, sagt der Satz zur Feilbietung nichts (das Modell nennt dort `inNatur` als Regelfall, nicht „keine Feilbietung“).
* § 840 Satz 3 „verhältnißmäßig“ meint die Verhältnisse der Anteile (§ 839 Satz 1); der Wortlaut sagt es nicht. Die Verteilung nach Anteilen (abgerundet) steht schon in `ABGB.Miteigentum.verteile` (§ 839) und wird hier nicht noch einmal modelliert.

## Befunde

* **Rechnung und Auslagen (`rechnung_bestellter_verwalter`, `rechnung_teilgenosse_ohne_auftrag`, `ohne_verwaltung_keine_aussage`, `abrechnung_feststehend_hoechstens_moeglich`, `abrechnung_gleich_ohne_offene`, `nicht_nuetzliche_nicht_erfasst`):** Den bestellten Verwalter und den Teilgenossen ohne Auftrag trifft die Pflicht zur Rechnungslegung; erfasst sind alle nützlich gemachten Auslagen, feststehend nützliche und möglicherweise nützliche getrennt.
* **Mehrere Verwalter (`mehrheit_dafuer_entscheidet`, `zwei_verwalter_einstimmig`, `mehrheit_dagegen_entscheidet`, `gleichstand_keine_aussage`, `einzelner_verwalter_nicht_erfasst`, `weitere_zustimmung_aendert_nicht_zu_dagegen`):** Bei mindestens zwei Verwaltern entscheidet die Mehrheit der Stimmen; bei Gleichstand sagt § 838 nichts.
* **Nutzungen (`thunlich_in_natur`, `nicht_thunlich_feilbietung`, `offen_thunlich_keine_aussage`):** Nutzungen werden in Natur geteilt, wenn das thunlich ist; sonst kann jeder die Feilbietung verlangen.

**Annahmen:** (1) Tatsachen (Bestellung, Verwaltung ohne Auftrag, Widerspruch, Kenntnis, Stimmen, Beträge in Cent) sind Pflichtfelder ohne Voreinstellung; Wertungen („nützlich“, „ordentliche Verwaltung“, „thunlich“) sind `Wertung` ohne Voreinstellung. (2) Je Verwalter zählt eine Stimme. (3) Die Verteilung des gelösten Werts nach § 840 Satz 3 ist hier nicht modelliert (siehe „Nicht modelliert“).

## Nicht modelliert

Die Rechtsstellung des Verwalters als Machthaber (§ 837 Satz 1; RS0013751), der Inhalt „ordentlicher Rechnung“ und der Rechtsweg der Rechnungslegung (RS0131183), die Vertretungsbefugnis des Verwalters im Außenverhältnis (RS0013747, RS0013418), die Ersatzansprüche des eigenmächtig verwaltenden Miteigentümers im Einzelnen (RS0013782; §§ 1035 ff), die Bestellung des Verwalters (§ 836, `ABGB.Miteigentum`), die Selbstverwaltung durch zwei Hälfteeigentümer (RS0013215), die Stimmengewichtung bei mehreren Verwaltern und der Gleichstand (siehe oben), die Verteilung des gelösten Werts nach Satz 3 (nach Anteilen, siehe `ABGB.Miteigentum.verteile`), die Feilbietung selbst (Zwangsversteigerung nach der Exekutionsordnung) und das Verhältnis zum Wohnungseigentumsgesetz (RS0125809, RS0013566). Nicht gelesen sind die 103 übrigen Rechtssätze zu § 837.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 837, 838, 840 ABGB, OGH RS0114179 | `abrechnung_feststehend_hoechstens_moeglich`, `lesarten_837_weichen_ab_gdw`, `gleichstand_keine_aussage`, `weitere_zustimmung_aendert_nicht_zu_dagegen`

namespace AustrianLawLean.ABGB.GemeinschaftVerwalterNutzungen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 837: Rechnungslegung und Auslagen -/

/-- § 837 Satz 2 in Verbindung mit Satz 3: Trifft die Pflicht zur Rechnungslegung? `bestellterVerwalter`: Verwalter des gemeinschaftlichen Gutes (Satz 2); `teilgenosseOhneAuftrag`: Ein Teilgenosse, der das Gut ohne Auftrag der übrigen verwaltet (Satz 3: „Dieses gilt auch“). `some true`: ja; `none`: sonst keine Aussage des Paragraphen. -/
def pflichtZurRechnung (bestellterVerwalter teilgenosseOhneAuftrag : Bool) : Option Bool :=
  if bestellterVerwalter || teilgenosseOhneAuftrag then some true else none

/-- **Befund (§ 837 Satz 2):** Den bestellten Verwalter trifft die Pflicht zur Rechnungslegung. -/
theorem rechnung_bestellter_verwalter (o : Bool) : pflichtZurRechnung true o = some true := by
  simp [pflichtZurRechnung]

/-- **Befund (§ 837 Satz 3):** Auch den Teilgenossen, der ohne Auftrag der übrigen verwaltet, trifft sie. -/
theorem rechnung_teilgenosse_ohne_auftrag (b : Bool) : pflichtZurRechnung b true = some true := by
  simp [pflichtZurRechnung]

/-- **Befund (§ 837, Annahme):** Wer weder Verwalter ist noch ohne Auftrag verwaltet, wird von § 837 nicht erfasst. -/
theorem ohne_verwaltung_keine_aussage : pflichtZurRechnung false false = none := rfl

/-- Eine Auslage, die der Verwalter gemacht hat: der Betrag in Cent und ob sie nützlich war (Wertung). -/
structure Auslage where
  /-- Betrag in Cent. -/
  betrag : Nat
  /-- „nützlich gemacht“ (§ 837 Satz 2). -/
  nuetzlich : Wertung
  deriving DecidableEq, Repr

/-- § 837 Satz 2: Summe der Auslagen, die feststehend nützlich sind und daher in Abrechnung gebracht werden können. -/
def abrechnungFeststehend : List Auslage → Nat
  | [] => 0
  | a :: r => (if a.nuetzlich = ja then a.betrag else 0) + abrechnungFeststehend r

/-- § 837 Satz 2: Summe der Auslagen, die nützlich oder von offener Nützlichkeit sind (obere Grenze dessen, was Satz 2 erfasst). Auslagen, die feststehend nicht nützlich sind, erfasst Satz 2 nicht. -/
def abrechnungMoeglich : List Auslage → Nat
  | [] => 0
  | a :: r => (if a.nuetzlich = nein then 0 else a.betrag) + abrechnungMoeglich r

/-- **Befund (§ 837 Satz 2):** Was feststehend abrechenbar ist, liegt nie über dem, was möglicherweise abrechenbar ist. -/
theorem abrechnung_feststehend_hoechstens_moeglich (l : List Auslage) : abrechnungFeststehend l ≤ abrechnungMoeglich l := by
  induction l with
  | nil => simp [abrechnungFeststehend, abrechnungMoeglich]
  | cons a r ih =>
    simp only [abrechnungFeststehend, abrechnungMoeglich]
    cases h : a.nuetzlich <;> simp <;> omega

/-- **Befund (§ 837 Satz 2):** Ist die Nützlichkeit jeder Auslage entschieden, stimmen beide Summen überein. -/
theorem abrechnung_gleich_ohne_offene (l : List Auslage) (h : ∀ a ∈ l, a.nuetzlich ≠ offen) :
    abrechnungFeststehend l = abrechnungMoeglich l := by
  induction l with
  | nil => rfl
  | cons a r ih =>
    have ha := h a (List.mem_cons_self ..)
    have hr := ih (fun b hb => h b (List.mem_cons_of_mem _ hb))
    simp only [abrechnungFeststehend, abrechnungMoeglich, hr]
    cases h' : a.nuetzlich <;> simp_all

/-- **Befund (§ 837 Satz 2):** Eine feststehend nicht nützliche Auslage trägt zu keiner der beiden Summen bei (sie ist von Satz 2 nicht erfasst; ob sie anders abgerechnet werden kann, sagt § 837 nicht). -/
theorem nicht_nuetzliche_nicht_erfasst (b : Nat) (r : List Auslage) :
    abrechnungFeststehend (⟨b, nein⟩ :: r) = abrechnungFeststehend r ∧ abrechnungMoeglich (⟨b, nein⟩ :: r) = abrechnungMoeglich r := by
  simp [abrechnungFeststehend, abrechnungMoeglich]

/-- Nicht-Leerheit: Drei Auslagen (100 Cent nützlich, 50 Cent offen, 30 Cent nicht nützlich): feststehend 100, möglicherweise 150. -/
theorem beispiel_auslagen :
    abrechnungFeststehend [⟨100, ja⟩, ⟨50, offen⟩, ⟨30, nein⟩] = 100 ∧
    abrechnungMoeglich [⟨100, ja⟩, ⟨50, offen⟩, ⟨30, nein⟩] = 150 := by
  decide

/-! ### Bevollmächtigung nach Satz 3 (Spannung) -/

/-- Die Lesarten zu § 837 Satz 3 (siehe Spannung im Dateikopf). -/
inductive Lesart where
  /-- Wortlaut: Satz 3 erstreckt Satz 2 (Rechnung, Auslagen) auf den Teilgenossen ohne Auftrag; zur Bevollmächtigung sagt er nichts. -/
  | wortlaut
  /-- RS0114179: Im Bereich der ordentlichen Verwaltung gilt er ohne Widerspruch trotz Kenntnis als bevollmächtigt. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 837 Satz 3 mit RS0114179: Gilt der Teilgenosse als bevollmächtigt? `teilgenosseOhneAuftrag`: Er verwaltet ohne Auftrag der übrigen; `ordentlicheVerwaltung`: Die Verwaltungshandlung gehört zur ordentlichen Verwaltung (Wertung); `uebrigeWidersprechen` und `uebrigeKennen`: Die übrigen Teilhaber widersprechen, beziehungsweise kennen das auftragslose Handeln. `some true`: ja (nur in der Lesart `rechtsprechung`); `none`: keine Aussage. -/
def alsBevollmaechtigtAngesehen (l : Lesart) (teilgenosseOhneAuftrag : Bool) (ordentlicheVerwaltung : Wertung)
    (uebrigeWidersprechen uebrigeKennen : Bool) : Option Bool :=
  match l with
  | .wortlaut => none
  | .rechtsprechung =>
    match ordentlicheVerwaltung with
    | ja => if teilgenosseOhneAuftrag && !uebrigeWidersprechen && uebrigeKennen then some true else none
    | _ => none

/-- **Befund (§ 837 Satz 3, Wortlaut):** Zur Bevollmächtigung sagt der Wortlaut nichts. -/
theorem wortlaut_keine_aussage_zur_vollmacht (t : Bool) (o : Wertung) (w k : Bool) :
    alsBevollmaechtigtAngesehen .wortlaut t o w k = none := rfl

/-- **Befund (Spannung zu § 837, RS0114179):** Die Lesarten gehen genau dann auseinander, wenn der Teilgenosse ohne Auftrag im Bereich der ordentlichen Verwaltung handelt, die übrigen nicht widersprechen und das Handeln kennen. -/
theorem lesarten_837_weichen_ab_gdw (t : Bool) (o : Wertung) (w k : Bool) :
    alsBevollmaechtigtAngesehen .wortlaut t o w k ≠ alsBevollmaechtigtAngesehen .rechtsprechung t o w k ↔
      (t = true ∧ o = ja ∧ w = false ∧ k = true) := by
  cases t <;> cases o <;> cases w <;> cases k <;> simp [alsBevollmaechtigtAngesehen]

/-- Nicht-Leerheit: Alle Ausgänge der Rechtsprechungslesart: bevollmächtigt, bei Widerspruch, bei fehlender Kenntnis, bei offener ordentlicher Verwaltung und ohne Verwaltung ohne Auftrag keine Aussage. -/
theorem beispiel_bevollmaechtigt :
    alsBevollmaechtigtAngesehen .rechtsprechung true ja false true = some true ∧
    alsBevollmaechtigtAngesehen .rechtsprechung true ja true true = none ∧
    alsBevollmaechtigtAngesehen .rechtsprechung true ja false false = none ∧
    alsBevollmaechtigtAngesehen .rechtsprechung true offen false true = none ∧
    alsBevollmaechtigtAngesehen .rechtsprechung true nein false true = none ∧
    alsBevollmaechtigtAngesehen .rechtsprechung false ja false true = none ∧
    alsBevollmaechtigtAngesehen .wortlaut true ja false true = none := by
  decide

/-! ## § 838: Mehrere Verwalter -/

/-- § 838: Wie entscheiden mehrere Verwalter? Jeder Eintrag der Liste ist die Stimme eines Verwalters (`true`: für die Maßnahme). Bei mindestens zwei Verwaltern („Mehrern“) entscheidet die Mehrheit der Stimmen: `some true`, wenn mehr Stimmen dafür sind, `some false`, wenn mehr dagegen sind. `none`: Stimmengleichheit oder weniger als zwei Verwalter, § 838 sagt dann nichts. -/
def mehrheitEntscheidet (stimmen : List Bool) : Option Bool :=
  if 2 ≤ stimmen.length then
    (if stimmen.count false < stimmen.count true then some true
     else if stimmen.count true < stimmen.count false then some false
     else none)
  else none

/-- **Befund (§ 838):** Haben mehr Verwalter dafür gestimmt als dagegen, entscheidet die Mehrheit dafür. -/
theorem mehrheit_dafuer_entscheidet : mehrheitEntscheidet [true, true, false] = some true := by decide

/-- **Befund (§ 838, „Mehrern“):** Schon zwei Verwalter sind „mehrere“: Stimmen beide gleich, entscheidet diese Mehrheit. -/
theorem zwei_verwalter_einstimmig : mehrheitEntscheidet [true, true] = some true ∧ mehrheitEntscheidet [false, false] = some false := by decide

/-- **Befund (§ 838):** Haben mehr dagegen gestimmt, entscheidet die Mehrheit dagegen. -/
theorem mehrheit_dagegen_entscheidet : mehrheitEntscheidet [true, false, false] = some false := by decide

/-- **Befund (§ 838, Annahme):** Bei Stimmengleichheit trifft § 838 keine Aussage. -/
theorem gleichstand_keine_aussage : mehrheitEntscheidet [true, false] = none ∧ mehrheitEntscheidet [true, true, false, false] = none := by
  decide

/-- **Befund (§ 838):** Bei nur einem Verwalter oder keinem trifft die Mehrheitsregel nichts. -/
theorem einzelner_verwalter_nicht_erfasst : mehrheitEntscheidet [true] = none ∧ mehrheitEntscheidet [] = none := by
  decide

/-- **Befund (§ 838):** Kommt zu einer Mehrheit dafür eine weitere Stimme dafür, bleibt es bei der Mehrheit dafür. -/
theorem weitere_zustimmung_aendert_nicht_zu_dagegen (l : List Bool) (h : mehrheitEntscheidet l = some true) :
    mehrheitEntscheidet (true :: l) = some true := by
  unfold mehrheitEntscheidet at h ⊢
  split at h
  · rename_i h2
    split at h
    · rename_i h3
      simp
      omega
    · split at h <;> simp at h
  · simp at h

/-! ## § 840: Teilung der Nutzungen -/

/-- Wie die Nutzungen geteilt werden (§ 840 Satz 1 und 2). -/
inductive Verteilung where
  /-- Die erzielten Nutzungen werden in Natur geteilt (Satz 1, „Ordentlicher Weise“). -/
  | inNatur
  /-- Jeder Teilhaber kann auf die öffentliche Feilbietung dringen (Satz 2). -/
  | feilbietungAufVerlangen
  deriving DecidableEq, Repr

/-- § 840 Satz 1 und 2: Wie werden die Nutzungen geteilt? `thunlich`: Die Teilung in Natur ist thunlich (Wertung). Thunlich: in Natur; nicht thunlich: Jeder ist berechtigt, auf die öffentliche Feilbietung zu dringen; offen: `none` (das Modell trifft keine Aussage). -/
def verteilung (thunlich : Wertung) : Option Verteilung :=
  match thunlich with
  | ja => some .inNatur
  | nein => some .feilbietungAufVerlangen
  | offen => none

/-- **Befund (§ 840 Satz 1):** Ist die Teilung in Natur thunlich, werden die Nutzungen in Natur geteilt. -/
theorem thunlich_in_natur : verteilung ja = some .inNatur := rfl

/-- **Befund (§ 840 Satz 2):** Ist sie nicht thunlich, ist jeder berechtigt, auf die Feilbietung zu dringen. -/
theorem nicht_thunlich_feilbietung : verteilung nein = some .feilbietungAufVerlangen := rfl

/-- **Befund (Wertungsregel):** Ist die Thunlichkeit offen, trifft das Modell keine Aussage. -/
theorem offen_thunlich_keine_aussage : verteilung offen = none := rfl

end AustrianLawLean.ABGB.GemeinschaftVerwalterNutzungen
