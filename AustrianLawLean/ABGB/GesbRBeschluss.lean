import AustrianLawLean.Grundlagen.Wertung

/-!
# Gesellschafterbeschlüsse, Entziehung der Befugnisse, Kontrollrechte (§§ 1192, 1193, 1194, 1198, 1200 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`):
§ 1192 (`NOR40165239`, „Gesellschafterbeschlüsse“), § 1193 (`NOR40165240`, „Entziehung und Kündigung der Geschäftsführungsbefugnis“),
§ 1194 (`NOR40165241`, „Kontrollrechte der Gesellschafter“), § 1198 (`NOR40165244`, „Entziehung der Vertretungsmacht“),
§ 1200 (`NOR40165246`, „Einwendungen des Gesellschafters“). Zu den Paragraphen der Gesellschaft bürgerlichen Rechts, die schon ein
anderes Modul führt (§§ 1175, 1176, 1189 bis 1191, 1197, 1199, 1202), siehe `ABGB.Gesellschaft`; zur Beteiligung und zum Nachschuss
`ABGB.GesbRBeteiligung`, zu Gewinn und Entnahmen `ABGB.GesbRGewinn`.

Zitate:
* **§ 1192 ABGB:** „(1) Gesellschafterbeschlüsse erfordern die Zustimmung aller zur Mitwirkung bei der Beschlussfassung berufenen Gesellschafter. (2) Hat nach dem Gesellschaftsvertrag die Mehrheit der Stimmen zu entscheiden, so bestimmt sie sich nach den abgegebenen gültigen Stimmen. Das Stimmgewicht entspricht den Beteiligungsverhältnissen. Sind nicht alle Gesellschafter am Kapital beteiligt, wird die Mehrheit nach Köpfen berechnet. Arbeitsgesellschafter, denen der Gesellschaftsvertrag einen am Wert ihrer Arbeit orientierten Kapitalanteil zubilligt, gelten als am Kapital beteiligt.“
* **§ 1193 ABGB:** „(1) Die Befugnis eines Gesellschafters zur Geschäftsführung kann einem Gesellschafter aufgrund einer Klage aller übrigen Gesellschafter durch gerichtliche Entscheidung entzogen werden, wenn ein wichtiger Grund vorliegt; ein solcher Grund ist insbesondere grobe Pflichtverletzung oder Unfähigkeit zur ordnungsgemäßen Geschäftsführung. (2) Ein Gesellschafter kann seine Befugnis zur Geschäftsführung kündigen, wenn ein wichtiger Grund vorliegt. Auf dieses Recht kann nicht verzichtet werden. Die Geschäftsführung darf nur in der Art gekündigt werden, dass die Gesellschafter für die Führung der Geschäfte anderweitig Vorsorge treffen können, es sei denn, dass der wichtige Grund auch die unzeitige Kündigung rechtfertigt.“
* **§ 1194 ABGB:** „(1) Ein geschäftsführender Gesellschafter ist verpflichtet, jedem anderen Gesellschafter die erforderlichen Nachrichten zu geben, auf Verlangen über den Stand der Geschäfte Auskunft zu erteilen und Rechenschaft abzulegen. Ein Gesellschafter kann sich, auch wenn er von der Geschäftsführung ausgeschlossen ist, von den Angelegenheiten der Gesellschaft persönlich unterrichten, die Aufzeichnungen der Gesellschaft einsehen und sich aus ihnen eine Abrechnung anfertigen oder die Vorlage einer solchen Abrechnung fordern. (2) Eine Vereinbarung, durch die dieses Recht ausgeschlossen oder beschränkt wird, ist unwirksam.“
* **§ 1198 ABGB:** „Die Vertretungsmacht kann einem Gesellschafter aufgrund einer Klage aller übrigen Gesellschafter durch gerichtliche Entscheidung entzogen werden, wenn ein wichtiger Grund vorliegt; ein solcher Grund ist insbesondere grobe Pflichtverletzung oder Unfähigkeit zur ordnungsgemäßen Vertretung der Gesellschaft.“
* **§ 1200 ABGB:** „(1) Wird ein Gesellschafter wegen einer gesellschaftsbezogenen Verbindlichkeit in Anspruch genommen, so kann er Einwendungen, die nicht in seiner Person begründet sind, nur insoweit geltend machen, als sie von den Gesellschaftern gemeinsam erhoben werden können. (2) Der Gesellschafter kann die Befriedigung des Gläubigers verweigern, solange den Gesellschaftern gemeinsam das Recht zusteht, das ihrer Verbindlichkeit zugrunde liegende Rechtsgeschäft anzufechten oder ihre Verbindlichkeit durch Aufrechnung mit einer fälligen Forderung zu erfüllen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1192 (4 Treffer, alle gelesen), § 1193 (10 Treffer, alle
gelesen), § 1194 (0 Treffer), § 1198 (18 Treffer, die ersten zehn gelesen), § 1200 (3 Treffer, alle gelesen). Nicht abgefragt: die übrigen acht
Treffer zu § 1198, VwGH und VfGH.
* **Keine Übernahme:** Die gelesenen Rechtssätze zu §§ 1192, 1193, 1198 und 1200 betreffen Gegenstände, die der heutige Wortlaut an anderer
  Stelle regelt oder gar nicht kennt (Gewinnverteilung, Rechnungslegung, Einsicht, „Hauptstamm“, „Schlußsatz“), etwa **OGH RS0022133**
  (`ECLI:AT:OGH0002:1958:RS0022133`: »Dispositivrecht« bei Gewinn und Verlust), **RS0013825** (`ECLI:AT:OGH0002:1967:RS0013825`: § 1193
  regle nur die Verteilung des Gewinnes) und **RS0029105** (`ECLI:AT:OGH0002:1950:RS0029105`: Vorlage einer Abrechnung). Sie gehören ersichtlich zur
  früheren Fassung der Paragraphen. Für § 1188 hält **OGH RS0131121** (`ECLI:AT:OGH0002:2016:RS0131121`) fest: »Seit dem 1.1.2015 ordnet § 1188 ABGB nF
  an […]«. Ob und wie weit die älteren Rechtssätze auf den heutigen Text übertragbar sind, prüft das Modell nicht; es zitiert sie nicht als Beleg.
* **§ 1194:** Kein Rechtssatz im RIS unter dieser Norm gefunden (0 Treffer).

## Befunde

* **§ 1192 Abs 2: Wer am Kapital beteiligt ist, stimmt nach Beteiligung; sonst zählen Köpfe (`stimmgewicht_kopf`, `stimmgewicht_anteil`, `kopf_zaehlt_stimmen`,
  `arbeit_ohne_anteil_kopfmehrheit`, `mehrheit_beispiele`).** Dieselben Stimmen können nach Anteilen angenommen und nach Köpfen abgelehnt sein; ein
  Arbeitsgesellschafter ohne Kapitalanteil führt zur Kopfmehrheit für alle.
* **§ 1192 Abs 2: Bei Stimmengleichheit gibt es keine Mehrheit (`gleichstand_keine_mehrheit`).**
* **§ 1192 Abs 1: Eine Gegenstimme eines Berufenen verhindert den einstimmigen Beschluss (`einstimmig_iff`, `eine_gegenstimme_verhindert`).**
* **§§ 1193 Abs 1, 1198: Entziehung nur auf Klage aller übrigen und bei wichtigem Grund; die genannten Regelbeispiele genügen
  (`entziehung_ohne_klage_nein`, `entziehung_regelbeispiel_genuegt`, `entziehung_ohne_grund_nein`, `entziehung_beispiele`).**
* **§ 1193 Abs 2: Die Kündigung der Geschäftsführung braucht einen wichtigen Grund; ohne Vorsorgemöglichkeit nur, wenn der Grund auch die unzeitige
  Kündigung rechtfertigt (`kuendigung_ohne_grund_nein`, `kuendigung_mit_vorsorge`, `kuendigung_unzeitig_haengt_am_grund`, `kuendigung_beispiele`).**
* **§ 1194 Abs 2: Eine Beschränkung der Kontrollrechte ist unwirksam, gleich ob der Gesellschafter geschäftsführend ist (`kontrollrechte_unbeschraenkbar`).**
* **§ 1200: Persönliche Einwendungen gelten immer, andere nur, wenn sie gemeinsam erhoben werden können (`einwendung_persoenlich_immer`,
  `einwendung_fremde_nur_gemeinsam`); die Leistung darf verweigert werden, solange das gemeinsame Anfechtungs- oder Aufrechnungsrecht besteht
  (`leistung_verweigerbar_gdw`, `einwendungen_beispiele`).**

**Annahmen:** (1) Die Stimmen sind die abgegebenen gültigen Stimmen (§ 1192 Abs 2 Satz 1); Enthaltungen und ungültige Stimmen stehen nicht in der Liste.
(2) „Mehrheit“ heißt mehr Stimmengewicht dafür als dagegen. (3) Ob ein wichtiger Grund vorliegt, ob die Fortführung unmöglich ist und ob der Grund die
unzeitige Kündigung rechtfertigt, sind Wertungen (`ja`, `nein`, `offen`). (4) Die Regelbeispiele des § 1193 Abs 1 („insbesondere“) gelten als hinreichend
für den wichtigen Grund; ob sie widerlegbar sind, sagt der Wortlaut nicht.

## Nicht modelliert

* **Wortlautfragen ohne Rechtssatz:**
  * § 1192 Abs 2 Satz 2 und 3 sagen nicht, wie ein Gesellschafter mit Kapitalanteil null in einer Gesellschaft zählt, in der nur ein Teil am Kapital beteiligt ist;
    das Modell zählt dann nach Köpfen (Satz 3) und gibt jedem Stimmberechtigten ein Gewicht von eins.
  * § 1193 Abs 2 sagt nicht, welche Folgen eine Kündigung der Geschäftsführung ohne wichtigen Grund hat; das Modell antwortet nur, ob die Kündigung zulässig ist.
  * § 1200 Abs 1 sagt nicht, wann eine Einwendung „in seiner Person begründet“ ist; das Modell nimmt das als Tatsache.
* Die Zuständigkeit und das Verfahren der gerichtlichen Entziehung (§§ 1193 Abs 1, 1198), die Wirkung der Entziehung auf Dritte, der Inhalt der Auskunfts- und
  Einsichtsrechte (§ 1194 Abs 1) im Einzelnen und die Frage, wer „zur Mitwirkung bei der Beschlussfassung berufen“ ist (§ 1192 Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1192 bis 1194, 1198, 1200 ABGB | `einstimmig_iff`, `gleichstand_keine_mehrheit`, `entziehung_regelbeispiel_genuegt`, `kontrollrechte_unbeschraenkbar`, `leistung_verweigerbar_gdw`

namespace AustrianLawLean.ABGB.GesbRBeschluss

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Beschlussfassung (§ 1192) -/

/-- § 1192 Abs 1: Gesellschafterbeschlüsse erfordern die Zustimmung aller zur Mitwirkung bei der Beschlussfassung berufenen Gesellschafter.
`stimmen`: die Stimmen der Berufenen (`true` = Zustimmung). -/
def einstimmig (stimmen : List Bool) : Bool := stimmen.all id

/-- Art der Beteiligung eines Gesellschafters (§ 1192 Abs 2 Satz 3 und 4). -/
inductive Beteiligungsart where
  /-- Beteiligung am Kapital. -/
  | kapital
  /-- Arbeitsgesellschafter, dem der Gesellschaftsvertrag einen am Wert der Arbeit orientierten Kapitalanteil zubilligt (Satz 4). -/
  | arbeitMitKapitalanteil
  /-- Arbeitsgesellschafter ohne Kapitalanteil. -/
  | arbeitOhneKapitalanteil
  deriving DecidableEq, Repr

/-- § 1192 Abs 2 Satz 4: Arbeitsgesellschafter mit zugebilligtem Kapitalanteil gelten als am Kapital beteiligt. -/
def amKapitalBeteiligt : Beteiligungsart → Bool
  | .kapital => true
  | .arbeitMitKapitalanteil => true
  | .arbeitOhneKapitalanteil => false

/-- Alle Gesellschafter sind am Kapital beteiligt (Voraussetzung der Berechnung nach Beteiligung, § 1192 Abs 2 Satz 3 im Umkehrschluss). -/
def alleAmKapital (gesellschafter : List Beteiligungsart) : Bool := gesellschafter.all amKapitalBeteiligt

/-- Eine abgegebene gültige Stimme (§ 1192 Abs 2 Satz 1). -/
structure Stimme where
  /-- Wert des Kapitalanteils (§ 1192 Abs 2 Satz 2); bei Berechnung nach Köpfen ohne Bedeutung. -/
  kapitalanteil : Nat
  /-- Die Stimme lautet auf Zustimmung. -/
  zustimmung : Bool
  deriving DecidableEq, Repr

/-- § 1192 Abs 2 Satz 2 und 3: Das Stimmgewicht entspricht den Beteiligungsverhältnissen; sind nicht alle Gesellschafter am Kapital beteiligt,
wird nach Köpfen berechnet (Gewicht eins). -/
def stimmgewicht (alleAmKapitalBeteiligt : Bool) (s : Stimme) : Nat :=
  if alleAmKapitalBeteiligt then s.kapitalanteil else 1

/-- Stand der Abstimmung: Gewicht der Ja-Stimmen und der Nein-Stimmen. -/
structure Stimmenstand where
  dafuer : Nat
  dagegen : Nat
  deriving DecidableEq, Repr

/-- Zählt die abgegebenen gültigen Stimmen nach Gewicht (§ 1192 Abs 2). -/
def stimmenstand (alleAmKapitalBeteiligt : Bool) (stimmen : List Stimme) : Stimmenstand where
  dafuer := ((stimmen.filter (·.zustimmung)).map (stimmgewicht alleAmKapitalBeteiligt)).sum
  dagegen := ((stimmen.filter (fun s => !s.zustimmung)).map (stimmgewicht alleAmKapitalBeteiligt)).sum

/-- § 1192 Abs 2 Satz 1: Die Mehrheit der abgegebenen gültigen Stimmen entscheidet: mehr Gewicht dafür als dagegen. -/
def mehrheit (st : Stimmenstand) : Bool := decide (st.dagegen < st.dafuer)

/-- **Befund (§ 1192 Abs 1):** Der Beschluss ist genau dann einstimmig, wenn jede Stimme der Berufenen Zustimmung ist. -/
theorem einstimmig_iff (stimmen : List Bool) :
    einstimmig stimmen = true ↔ ∀ s ∈ stimmen, s = true := by
  simp [einstimmig]

/-- **Befund (§ 1192 Abs 1):** Eine einzige Gegenstimme verhindert den einstimmigen Beschluss. -/
theorem eine_gegenstimme_verhindert (stimmen : List Bool) (h : false ∈ stimmen) :
    einstimmig stimmen = false := by
  cases hb : einstimmig stimmen
  · rfl
  · have := (einstimmig_iff stimmen).1 hb false h
    exact absurd this (by decide)

/-- **Befund (§ 1192 Abs 2 Satz 3):** Bei Berechnung nach Köpfen hat jede Stimme das Gewicht eins, gleich wie hoch der Kapitalanteil ist. -/
theorem stimmgewicht_kopf (s : Stimme) : stimmgewicht false s = 1 := by
  simp [stimmgewicht]

/-- **Befund (§ 1192 Abs 2 Satz 2):** Sind alle am Kapital beteiligt, entspricht das Gewicht dem Kapitalanteil. -/
theorem stimmgewicht_anteil (s : Stimme) : stimmgewicht true s = s.kapitalanteil := by
  simp [stimmgewicht]

/-- **Befund (§ 1192 Abs 2 Satz 3):** Bei Kopfstimmen ergeben Ja- und Nein-Stimmen zusammen die Zahl der abgegebenen Stimmen. -/
theorem kopf_zaehlt_stimmen (stimmen : List Stimme) :
    (stimmenstand false stimmen).dafuer + (stimmenstand false stimmen).dagegen = stimmen.length := by
  induction stimmen with
  | nil => simp [stimmenstand]
  | cons s rest ih =>
    cases hz : s.zustimmung <;> simp_all [stimmenstand, stimmgewicht] <;> omega

/-- **Befund (§ 1192 Abs 2 Satz 1):** Bei Stimmengleichheit gibt es keine Mehrheit. -/
theorem gleichstand_keine_mehrheit (st : Stimmenstand) (h : st.dafuer = st.dagegen) : mehrheit st = false := by
  simp [mehrheit, h]

/-- **Befund (§ 1192 Abs 2 Satz 3 und 4):** Ein Arbeitsgesellschafter ohne Kapitalanteil schließt die Berechnung nach Anteilen aus; ein Arbeitsgesellschafter mit
zugebilligtem Kapitalanteil nicht. -/
theorem arbeit_ohne_anteil_kopfmehrheit :
    alleAmKapital [.kapital, .arbeitOhneKapitalanteil] = false ∧
    alleAmKapital [.kapital, .arbeitMitKapitalanteil] = true := by
  decide

/-- Beispiele (beide Richtungen): Drei Gesellschafter mit den Kapitalanteilen 60, 20 und 20; der erste stimmt dafür, die beiden anderen dagegen. Nach Anteilen
ist der Beschluss angenommen (60 gegen 40), nach Köpfen abgelehnt (1 gegen 2). Mit nur einer abgegebenen Stimme (die übrigen enthalten sich) genügt nach
Köpfen eine Ja-Stimme. -/
theorem mehrheit_beispiele :
    mehrheit (stimmenstand true [⟨60, true⟩, ⟨20, false⟩, ⟨20, false⟩]) = true ∧
    mehrheit (stimmenstand false [⟨60, true⟩, ⟨20, false⟩, ⟨20, false⟩]) = false ∧
    mehrheit (stimmenstand false [⟨60, true⟩]) = true ∧
    mehrheit (stimmenstand true [⟨30, true⟩, ⟨30, false⟩]) = false := by
  decide

/-! ## Entziehung der Befugnisse und Kündigung der Geschäftsführung (§§ 1193, 1198) -/

/-- § 1193 Abs 1 und § 1198: Ein wichtiger Grund liegt insbesondere bei grober Pflichtverletzung oder Unfähigkeit vor (Regelbeispiele); sonstige Gründe
kommen hinzu (`sonstiger`). -/
def wichtigerGrund (grobePflichtverletzung unfaehigkeit sonstiger : Wertung) : Wertung :=
  (grobePflichtverletzung.oder unfaehigkeit).oder sonstiger

/-- § 1193 Abs 1 und § 1198: Die Befugnis (Geschäftsführung, Vertretungsmacht) kann aufgrund einer Klage aller übrigen Gesellschafter durch gerichtliche
Entscheidung entzogen werden, wenn ein wichtiger Grund vorliegt. Ergebnis: Ist die Entziehung nach diesen Voraussetzungen möglich? -/
def entziehungMoeglich (klageAllerUebrigen : Bool) (grund : Wertung) : Wertung :=
  (ofBool klageAllerUebrigen).und grund

/-- **Befund (§ 1193 Abs 1, § 1198):** Ohne Klage aller übrigen Gesellschafter ist die Entziehung nach diesen Voraussetzungen nicht möglich, auch bei wichtigem Grund. -/
theorem entziehung_ohne_klage_nein (g : Wertung) : entziehungMoeglich false g = .nein := by
  cases g <;> rfl

/-- **Befund (§ 1193 Abs 1, § 1198):** Eine grobe Pflichtverletzung oder die Unfähigkeit genügt als wichtiger Grund, was immer sonst vorliegt. -/
theorem entziehung_regelbeispiel_genuegt (u s : Wertung) :
    wichtigerGrund .ja u s = .ja ∧ wichtigerGrund u .ja s = .ja := by
  cases u <;> cases s <;> decide

/-- **Befund (§ 1193 Abs 1, § 1198):** Steht fest, dass weder ein Regelbeispiel noch ein sonstiger Grund vorliegt, ist die Entziehung nicht möglich. -/
theorem entziehung_ohne_grund_nein (k : Bool) :
    entziehungMoeglich k (wichtigerGrund .nein .nein .nein) = .nein := by
  cases k <;> rfl

/-- Beispiele (Grenzen): Klage und grobe Pflichtverletzung: möglich; Klage, aber nur die Frage offen: offen; keine Klage: nein. -/
theorem entziehung_beispiele :
    entziehungMoeglich true (wichtigerGrund .ja .nein .nein) = .ja ∧
    entziehungMoeglich true (wichtigerGrund .offen .nein .nein) = .offen ∧
    entziehungMoeglich false (wichtigerGrund .ja .ja .ja) = .nein := by
  decide

/-- § 1193 Abs 2: Ein Gesellschafter kann seine Befugnis zur Geschäftsführung kündigen, wenn ein wichtiger Grund vorliegt; die Geschäftsführung darf nur so
gekündigt werden, dass die Gesellschafter anderweitig Vorsorge treffen können, es sei denn, der wichtige Grund rechtfertigt auch die unzeitige Kündigung.
Ergebnis: Ist die Kündigung zulässig? -/
def kuendigungZulaessig (grund : Wertung) (vorsorgeMoeglich : Bool) (grundRechtfertigtUnzeitige : Wertung) : Wertung :=
  grund.und ((ofBool vorsorgeMoeglich).oder grundRechtfertigtUnzeitige)

/-- **Befund (§ 1193 Abs 2):** Ohne wichtigen Grund ist die Kündigung nie zulässig. -/
theorem kuendigung_ohne_grund_nein (v : Bool) (u : Wertung) : kuendigungZulaessig .nein v u = .nein := by
  cases v <;> cases u <;> rfl

/-- **Befund (§ 1193 Abs 2):** Mit wichtigem Grund und Möglichkeit der Vorsorge ist die Kündigung zulässig, auch wenn der Grund die unzeitige Kündigung nicht
rechtfertigt. -/
theorem kuendigung_mit_vorsorge (u : Wertung) : kuendigungZulaessig .ja true u = .ja := by
  cases u <;> rfl

/-- **Befund (§ 1193 Abs 2):** Ist keine Vorsorge möglich, hängt die Zulässigkeit allein daran, ob der Grund die unzeitige Kündigung rechtfertigt. -/
theorem kuendigung_unzeitig_haengt_am_grund (u : Wertung) : kuendigungZulaessig .ja false u = u := by
  cases u <;> rfl

/-- Beispiele (Grenzen): wichtiger Grund, keine Vorsorge: rechtfertigt der Grund die unzeitige Kündigung nicht, ist sie unzulässig; rechtfertigt er sie, ist sie
zulässig; ist es offen, bleibt es offen. -/
theorem kuendigung_beispiele :
    kuendigungZulaessig .ja false .nein = .nein ∧ kuendigungZulaessig .ja false .ja = .ja ∧
    kuendigungZulaessig .ja false .offen = .offen ∧ kuendigungZulaessig .offen true .nein = .offen := by
  decide

/-! ## Kontrollrechte (§ 1194) und Einwendungen (§ 1200) -/

/-- § 1194: Jeder Gesellschafter hat die Kontrollrechte; eine Vereinbarung, die sie ausschließt oder beschränkt, ist unwirksam, und ein von der Geschäftsführung
ausgeschlossener Gesellschafter hat das Einsichtsrecht ebenso (Abs 1 Satz 2). Ergebnis: Besteht das Kontrollrecht? -/
def kontrollrechtBesteht (_vereinbarungBeschraenkt _geschaeftsfuehrungAusgeschlossen : Bool) : Bool := true

/-- **Befund (§ 1194 Abs 1 Satz 2, Abs 2):** Das Kontrollrecht besteht unabhängig von einer beschränkenden Vereinbarung und von der Geschäftsführungsbefugnis. -/
theorem kontrollrechte_unbeschraenkbar (a b : Bool) : kontrollrechtBesteht a b = true := rfl

/-- § 1200 Abs 1: Einwendungen, die nicht in der Person des Gesellschafters begründet sind, kann er nur geltend machen, soweit die Gesellschafter sie gemeinsam
erheben können. -/
def einwendungGeltend (inPersonBegruendet gemeinsamErhebbar : Bool) : Bool :=
  inPersonBegruendet || gemeinsamErhebbar

/-- § 1200 Abs 2: Der Gesellschafter kann die Befriedigung des Gläubigers verweigern, solange den Gesellschaftern gemeinsam das Recht zusteht, das zugrunde liegende
Rechtsgeschäft anzufechten oder die Verbindlichkeit durch Aufrechnung mit einer fälligen Forderung zu erfüllen. -/
def leistungVerweigerbar (gemeinsamesAnfechtungsrecht gemeinsameAufrechnungMoeglich : Bool) : Bool :=
  gemeinsamesAnfechtungsrecht || gemeinsameAufrechnungMoeglich

/-- **Befund (§ 1200 Abs 1):** Eine Einwendung in der Person des Gesellschafters kann er immer geltend machen. -/
theorem einwendung_persoenlich_immer (g : Bool) : einwendungGeltend true g = true := by
  simp [einwendungGeltend]

/-- **Befund (§ 1200 Abs 1):** Eine Einwendung, die nicht in seiner Person begründet ist, kann er nur geltend machen, wenn sie gemeinsam erhebbar ist. -/
theorem einwendung_fremde_nur_gemeinsam (g : Bool) : einwendungGeltend false g = g := by
  simp [einwendungGeltend]

/-- **Befund (§ 1200 Abs 2):** Die Leistung ist verweigerbar genau dann, wenn das gemeinsame Anfechtungs- oder das gemeinsame Aufrechnungsrecht besteht. -/
theorem leistung_verweigerbar_gdw (a b : Bool) :
    leistungVerweigerbar a b = true ↔ a = true ∨ b = true := by
  simp [leistungVerweigerbar]

/-- Beispiele (Grenzen): fremde Einwendung ohne gemeinsame Erhebbarkeit: nicht geltend; mit: geltend; Leistung verweigerbar nur bei einem der beiden Rechte. -/
theorem einwendungen_beispiele :
    einwendungGeltend false false = false ∧ einwendungGeltend false true = true ∧
    leistungVerweigerbar false false = false ∧ leistungVerweigerbar true false = true ∧
    leistungVerweigerbar false true = true := by
  decide

end AustrianLawLean.ABGB.GesbRBeschluss
