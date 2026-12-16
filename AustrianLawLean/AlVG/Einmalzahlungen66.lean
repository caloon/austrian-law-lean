import AustrianLawLean.Grundlagen.Datum

/-!
# Einmalzahlungen der Jahre 2020 bis 2022 (§ 66 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (Gesetzesnummer `10008407`): Art. 4 § 66 (`NOR40245102`).

Zitate:
* **Art. 4 § 66 AlVG:**
  * Art 4 § 66 Abs 1 Satz 1: „Personen, die in den Monaten Mai bis August 2020 mindestens 60 Tage Arbeitslosengeld oder Notstandshilfe bezogen haben, erhalten zur Abdeckung des Sonderbedarfs aufgrund der COVID-19-Krise eine Einmalzahlung in Höhe von 450 Euro.“
  * Art 4 § 66 Abs 1 Satz 2: „Die Einmalzahlung führt nicht zu einer Teilversicherung in der Pensionsversicherung gemäß § 8 Abs. 1 Z 2 lit. b ASVG.“
  * Art 4 § 66 Abs 1 Satz 3: „Ebenso gilt die Einmalzahlung nicht als steuerbares Einkommen und ist bei der Prüfung von Ansprüchen, Beiträgen oder Befreiungen auf Grund anderer Regelungen nicht zu berücksichtigen.“
  * Art 4 § 66 Abs 1 Satz 4: „Sie gilt als nicht anrechenbare Leistung gemäß § 7 Abs. 5 des Sozialhilfe-Grundsatzgesetzes.“
  * Art 4 § 66 Abs 2 Satz 1: „Personen, die in den Monaten September bis November 2020 Arbeitslosengeld oder Notstandshilfe in einem in Z 1 bis 3 festgelegten Ausmaß bezogen haben, erhalten zur Abdeckung des Sonderbedarfs aufgrund der COVID-19-Krise für Dezember 2020 eine Einmalzahlung in der in den Z 1 bis 3 festgelegten Höhe,“
  * Art 4 § 66 Abs 2 Z 1: „bei Vorliegen von mindestens 15 Bezugstagen in Höhe von 150 Euro,“
  * Art 4 § 66 Abs 2 Z 2: „bei Vorliegen von mindestens 30 Bezugstagen in Höhe von 300 Euro,“
  * Art 4 § 66 Abs 2 Z 3: „bei Vorliegen von mindestens 45 Bezugstagen in Höhe von 450 Euro.“
  * Art 4 § 66 Abs 2 Schlussteil: „Abs. 1 zweiter bis vierter Satz gelten auch für diese Einmalzahlung.“
  * Art 4 § 66 Abs 3 Satz 1: „Personen, die in den Monaten November bis Dezember 2021 mindestens 30 Tage Arbeitslosengeld oder Notstandshilfe bezogen haben, erhalten zur Abdeckung des Sonderbedarfs aufgrund der COVID-19-Krise eine Einmalzahlung in Höhe von 150 Euro. Abs. 1 zweiter bis vierter Satz gelten auch für diese Einmalzahlung.“
  * Art 4 § 66 Abs 3 Satz 2: „§ 67 ist auf die Einmalzahlung nicht anzuwenden.“
  * Art 4 § 66 Abs 4 Satz 1: „Personen, die in den Monaten Jänner bis Februar 2022 mindestens 30 Tage eine Geldleistung aus der Arbeitslosenversicherung nach § 6 Abs. 1 Z 1 bis 3 oder Z 9 bezogen haben, erhalten zur Abdeckung des Sonderbedarfs aufgrund der COVID-19-Krise eine Einmalzahlung (Teuerungsausgleich) in Höhe von 150 Euro. Abs. 1 zweiter und dritter Satz gelten auch für diese Einmalzahlung.“
  * Art 4 § 66 Abs 4 Satz 2: „§ 67 ist auf diese Einmalzahlung nicht anzuwenden.“
  * Art 4 § 66 Abs 4 Satz 3: „Diese Einmalzahlung ist unpfändbar.“
  * Art 4 § 66 Abs 5 Satz 1: „Personen, die in den Monaten Mai und Juni 2022 mindestens 31 Tage eine Geldleistung aus der Arbeitslosenversicherung nach § 6 Abs. 1 Z 1 bis 3 oder Z 9 bezogen haben, erhalten zur Abdeckung des Sonderbedarfs aufgrund der gestiegenen Lebenshaltungs- und Energiekosten eine Einmalzahlung (Teuerungsausgleich) in Höhe von 300 Euro. Abs. 1 zweiter und dritter Satz gelten auch für diese Einmalzahlung.“
  * Art 4 § 66 Abs 5 Satz 2: „§ 67 ist auf diese Einmalzahlung nicht anzuwenden.“
  * Art 4 § 66 Abs 5 Satz 3: „Diese Einmalzahlung ist unpfändbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „AlVG §66“, mit Text, erste zehn Treffer, abgerufen am 16. Dezember 2026: 0 Treffer (das heißt nur: unter dieser Norm ist im RIS
(Justiz) nichts verzeichnet). VwGH, Abfrage „AlVG 1977 §66“ (2 Treffer), beide gelesen:
* VwGH Ro 2022/08/0010 (ECLI:AT:VWGH:2023:RO2022080010.J01): »Während des Ruhens der Leistung wird Arbeitslosengeld oder Notstandshilfe nicht gewährt, sodass kein Bezug der Leistung vorliegt und diese Zeit schon nach dem klaren Wortlaut des § 66 Abs. 1 AlVG 1977 bei der Beurteilung, ob die Mindestbezugsdauer von 60 Tagen erreicht wird, nicht zu berücksichtigen ist.« Das Modell zählt nur Tage ohne Ruhen als Bezugstage (`bezugstage`); der Rechtssatz nennt § 66 Abs 1, das Modell wendet den Gedanken auf die Mindestzahlen der Abs 2 bis 5 ebenso an, weil die Bezugstage dort gleich gezählt werden (Analogie; der Rechtssatz verweist auf die Materialien zu Abs 5, wonach bei einem Ruhen »keine Bezugstage nach dem AlVG 1977 vorliegen«).
* VwGH Ra 2022/10/0094 (ECLI:AT:VWGH:2023:RA2022100094.L01): § 66 Abs 4 verweise, »anders als die Abs. 2 und 3 des § 66 legcit.«, nicht auf den vierten Satz des Abs 1; daraus ergebe sich, dass der Bundesgesetzgeber nicht vorgesehen habe, »dass die damit normierte Einmalzahlung nicht als anrechenbare Leistung gemäß § 7 Abs. 5 Sozialhilfe-GrundsatzG 2019 gilt«. Das Modell ordnet für Abs 4 (und mangels eines Verweises ebenso für Abs 5) die Nichtanrechenbarkeit nicht an (`wirkung`).
Der VfGH wurde nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Staffel in Abs 2:** Abs 2 nennt drei Ausmaße (15, 30, 45 Bezugstage) mit den Höhen 150, 300 und 450 Euro. Wer 45 Tage bezogen hat, erfüllt dem Wortlaut nach auch Z 1 und Z 2; das Modell liest die Höhe der höchsten erreichten Stufe (`ausmass`).
* **Abs 5 und die Anrechenbarkeit:** Zu Abs 5 liegt kein eigener Rechtssatz vor; der Wortlaut verweist wie Abs 4 nur auf den zweiten und dritten Satz des Abs 1. Das Modell folgt dem Wortlaut und der Auslegung des Rechtssatzes zu Abs 4.
* **Pfändbarkeit und Abs 1 bis 3:** § 66 nennt die Unpfändbarkeit nur in Abs 4 und 5; für Abs 1 bis 3 ordnet § 66 sie nicht an. Ob die Einmalzahlungen nach der Exekutionsordnung pfändbar sind (§ 68 Abs 2), ist nicht Gegenstand von § 66; das Modell sagt dazu nichts (`unpfaendbarAngeordnet`).
* **§ 67 bei Abs 1 und 2:** Nur für die Einmalzahlungen nach Abs 3 bis 5 ist § 67 (Erstattung an den Sozialhilfeträger) ausdrücklich ausgeschlossen; für Abs 1 und 2 sagt § 66 dazu nichts, das Modell ebenso.

## Befunde

* **Leistungsart (`ausmass_leistungsart`):** Abs 1 bis 3 gelten für Arbeitslosengeld oder Notstandshilfe, Abs 4 und 5 für Geldleistungen nach § 6 Abs 1 Z 1 bis 3 oder Z 9; die jeweils andere Art begründet nichts.
* **Ausmaß (`ausmass_beispiele`):** Beidseitige Grenzen: 59 Tage keine, 60 Tage 450 Euro (Abs 1); 14 keine, 15 Tage 150, 29 Tage 150, 30 Tage 300, 44 Tage 300, 45 Tage 450 Euro (Abs 2); 29 keine, 30 Tage 150 Euro (Abs 3 und 4); 30 keine, 31 Tage 300 Euro (Abs 5).
* **Zeiträume (`zeitraum_tage`):** Die Zeiträume haben 123, 91, 61, 59 und 61 Tage; die Mindestzahlen liegen darin.
* **Ruhen (`bezugstage_ohne_ruhen`):** Ruhenstage zählen nicht als Bezugstage.
* **Wirkungen (`wirkung_tabelle`, `abs4_nicht_anrechenbar_sozialhilfe_nicht_angeordnet`):** Alle fünf Zahlungen führen nicht zur Teilversicherung und sind nicht steuerbar; als nicht anrechenbare Leistung nach dem Sozialhilfe-Grundsatzgesetz gelten nur die Zahlungen nach Abs 1 bis 3; § 67 ist bei Abs 3 bis 5 ausgeschlossen; unpfändbar sind die nach Abs 4 und 5.

**Annahmen:** (1) Die Bezugstage sind Eingabe: Tage im Zeitraum, an denen Arbeitslosengeld, Notstandshilfe oder (bei Abs 4 und 5) eine Geldleistung nach § 6 Abs 1 Z 1 bis 3 oder Z 9 bezogen wurde; ob eine Leistung unter Z 1 bis 3 oder Z 9 fällt, steht in § 6 und ist hier nicht modelliert. (2) Beträge in Cent. (3) Die Felder von `Wirkung` heißen „angeordnet“: `false` heißt, dass § 66 diese Wirkung nicht anordnet, nicht dass das Gegenteil gilt.

## Mutationstest

`tools/mutiere.py`, 128 Mutanten, 116 gültig, 116 getötet, 0 überlebt, 12 ungültig. Keine Definition ohne Killer. Gemeldet wurde ein Satz ohne brechenden Mutanten (`ausmass_leistungsart`; die Mutationsarten ändern die Muster der Leistungsart nicht); Handmutanten (mit `lake env lean` geprüft, getötet): `| .abs1, .arbeitslosengeldOderNotstandshilfe, n` durch `| .abs1, _, n` und `| .abs4, .geldleistungParagraf6Abs1Z1bis3oderZ9, n` durch `| .abs4, _, n` ersetzt: brechen `ausmass_leistungsart`.

## Nicht modelliert

* Die Zuordnung einer Leistung zu `Leistungsart` (insbesondere welche Leistungen unter § 6 Abs 1 Z 1 bis 3 oder Z 9 fallen; Eingabe), der Auszahlungsmonat („für Dezember 2020“, Abs 2 Satz 1) und die Auszahlung (Zahlungsweg, Termin), die Prüfung der Voraussetzungen im Einzelnen (Zählung der Tage aus den Leistungsdaten) und der Inhalt der Verweise (§ 8 Abs 1 Z 2 lit b ASVG, § 7 Abs 5 Sozialhilfe-Grundsatzgesetz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 66 AlVG (Einmalzahlungen 2020 bis 2022), VwGH Ro 2022/08/0010, Ra 2022/10/0094 | `zeitraum_tage`, `ausmass_beispiele`, `bezugstage_ohne_ruhen`, `wirkung_tabelle`, `abs4_nicht_anrechenbar_sozialhilfe_nicht_angeordnet`

namespace AustrianLawLean.AlVG.Einmalzahlungen66

open AustrianLawLean.Grundlagen (Datum)

/-- Die fünf Einmalzahlungen des § 66 (nach Absätzen). -/
inductive Zahlung where
  /-- Abs 1: Mai bis August 2020. -/
  | abs1
  /-- Abs 2: September bis November 2020, Auszahlung für Dezember 2020. -/
  | abs2
  /-- Abs 3: November bis Dezember 2021. -/
  | abs3
  /-- Abs 4: Jänner bis Februar 2022 (Teuerungsausgleich). -/
  | abs4
  /-- Abs 5: Mai und Juni 2022 (Teuerungsausgleich). -/
  | abs5
  deriving DecidableEq, Repr

/-- Der Bezugszeitraum: erster und letzter Tag. Abs 1: Mai bis August 2020; Abs 2: September bis November 2020; Abs 3: November bis Dezember 2021;
    Abs 4: Jänner bis Februar 2022; Abs 5: Mai und Juni 2022.
    @key art4p66/abs1/satz1
    @key art4p66/abs2/satz1
    @key art4p66/abs3/satz1
    @key art4p66/abs4/satz1
    @key art4p66/abs5/satz1 -/
def zeitraum : Zahlung → Datum × Datum
  | .abs1 => (⟨2020, 5, 1⟩, ⟨2020, 8, 31⟩)
  | .abs2 => (⟨2020, 9, 1⟩, ⟨2020, 11, 30⟩)
  | .abs3 => (⟨2021, 11, 1⟩, ⟨2021, 12, 31⟩)
  | .abs4 => (⟨2022, 1, 1⟩, ⟨2022, 2, 28⟩)
  | .abs5 => (⟨2022, 5, 1⟩, ⟨2022, 6, 30⟩)

/-- Zahl der Tage des Bezugszeitraums. -/
def zeitraumTage (z : Zahlung) : Nat := (zeitraum z).2.toTag + 1 - (zeitraum z).1.toTag

/-- **Satz (Zahl der Tage der Zeiträume):** 123, 91, 61, 59 und 61 Tage. -/
theorem zeitraum_tage :
    zeitraumTage .abs1 = 123 ∧ zeitraumTage .abs2 = 91 ∧ zeitraumTage .abs3 = 61 ∧ zeitraumTage .abs4 = 59 ∧
    zeitraumTage .abs5 = 61 := by
  decide +kernel

/-- Bezugstage: die Tage einer Leistung im Zeitraum ohne die Tage, an denen die Leistung ruht (während des Ruhens wird die Leistung nicht
    gewährt, es liegt kein Bezug vor). -/
def bezugstage (leistungstage ruhenstage : Nat) : Nat := leistungstage - ruhenstage

/-- Die Art der bezogenen Leistung, auf die die Einmalzahlungen abstellen. -/
inductive Leistungsart where
  /-- Arbeitslosengeld oder Notstandshilfe (Abs 1 bis 3). -/
  | arbeitslosengeldOderNotstandshilfe
  /-- Eine Geldleistung aus der Arbeitslosenversicherung nach § 6 Abs 1 Z 1 bis 3 oder Z 9 (Abs 4 und 5); die Einordnung steht in § 6. -/
  | geldleistungParagraf6Abs1Z1bis3oderZ9
  /-- Jede andere Leistung. -/
  | andere
  deriving DecidableEq, Repr

/-- Das Ausmaß der Einmalzahlung in Cent bei `n` Bezugstagen im Zeitraum; `none`: kein Anspruch nach dieser Bestimmung. Abs 1: mindestens 60 Tage,
    450 Euro; Abs 2: mindestens 15, 30, 45 Tage, 150, 300, 450 Euro (höchste erreichte Stufe); Abs 3 und 4: mindestens 30 Tage, 150 Euro; Abs 5:
    mindestens 31 Tage, 300 Euro. Die Leistungsart ist Voraussetzung: Abs 1 bis 3 verlangen Arbeitslosengeld oder Notstandshilfe, Abs 4 und 5 eine Geldleistung nach § 6 Abs 1 Z 1 bis 3 oder Z 9; für eine andere
    Art (auch für die jeweils andere Gruppe) begründet die Bestimmung keinen Betrag (`none`). Die Einordnung einer Leistung unter § 6 Abs 1 Z 1 bis 3 oder Z 9 steht in § 6 und ist Eingabe.
    @key art4p66/abs1/satz1
    @key art4p66/abs2/z1
    @key art4p66/abs2/z2
    @key art4p66/abs2/z3
    @key art4p66/abs3/satz1
    @key art4p66/abs4/satz1
    @key art4p66/abs5/satz1 -/
def ausmass : Zahlung → Leistungsart → Nat → Option Nat
  | .abs1, .arbeitslosengeldOderNotstandshilfe, n => if 60 ≤ n then some 45000 else none
  | .abs2, .arbeitslosengeldOderNotstandshilfe, n => if 45 ≤ n then some 45000 else if 30 ≤ n then some 30000 else if 15 ≤ n then some 15000 else none
  | .abs3, .arbeitslosengeldOderNotstandshilfe, n => if 30 ≤ n then some 15000 else none
  | .abs4, .geldleistungParagraf6Abs1Z1bis3oderZ9, n => if 30 ≤ n then some 15000 else none
  | .abs5, .geldleistungParagraf6Abs1Z1bis3oderZ9, n => if 31 ≤ n then some 30000 else none
  | _, _, _ => none

/-- **Satz (Grenzfälle beidseitig, alle Absätze):** Abs 1: 59 keine, 60 Tage 450 Euro; Abs 2: 14 keine, 15 und 29 Tage 150, 30 und 44 Tage 300, 45 Tage
    450 Euro; Abs 3 und 4: 29 keine, 30 Tage 150 Euro; Abs 5: 30 keine, 31 Tage 300 Euro. -/
theorem ausmass_beispiele :
    ausmass .abs1 .arbeitslosengeldOderNotstandshilfe 59 = none ∧ ausmass .abs1 .arbeitslosengeldOderNotstandshilfe 60 = some 45000 ∧
    ausmass .abs2 .arbeitslosengeldOderNotstandshilfe 14 = none ∧ ausmass .abs2 .arbeitslosengeldOderNotstandshilfe 15 = some 15000 ∧ ausmass .abs2 .arbeitslosengeldOderNotstandshilfe 29 = some 15000 ∧ ausmass .abs2 .arbeitslosengeldOderNotstandshilfe 30 = some 30000 ∧
    ausmass .abs2 .arbeitslosengeldOderNotstandshilfe 44 = some 30000 ∧ ausmass .abs2 .arbeitslosengeldOderNotstandshilfe 45 = some 45000 ∧
    ausmass .abs3 .arbeitslosengeldOderNotstandshilfe 29 = none ∧ ausmass .abs3 .arbeitslosengeldOderNotstandshilfe 30 = some 15000 ∧
    ausmass .abs4 .geldleistungParagraf6Abs1Z1bis3oderZ9 29 = none ∧ ausmass .abs4 .geldleistungParagraf6Abs1Z1bis3oderZ9 30 = some 15000 ∧
    ausmass .abs5 .geldleistungParagraf6Abs1Z1bis3oderZ9 30 = none ∧ ausmass .abs5 .geldleistungParagraf6Abs1Z1bis3oderZ9 31 = some 30000 := by
  decide

/-- **Satz (Leistungsart, beidseitig):** Mit der falschen oder einer anderen Leistungsart begründet keine Bestimmung einen Betrag, auch nicht bei ausreichender Zahl von Tagen. -/
theorem ausmass_leistungsart :
    ausmass .abs1 .geldleistungParagraf6Abs1Z1bis3oderZ9 60 = none ∧ ausmass .abs2 .andere 45 = none ∧ ausmass .abs3 .geldleistungParagraf6Abs1Z1bis3oderZ9 30 = none ∧
    ausmass .abs4 .arbeitslosengeldOderNotstandshilfe 30 = none ∧ ausmass .abs5 .andere 31 = none := by
  decide

/-- **Satz (Ruhen zählt nicht):** Von 70 Leistungstagen bei 11 Ruhenstagen bleiben 59 Bezugstage (kein Anspruch nach Abs 1); bei 10 Ruhenstagen 60
    (Anspruch). -/
theorem bezugstage_ohne_ruhen :
    ausmass .abs1 .arbeitslosengeldOderNotstandshilfe (bezugstage 70 11) = none ∧ ausmass .abs1 .arbeitslosengeldOderNotstandshilfe (bezugstage 70 10) = some 45000 := by
  decide

/-- Die Wirkungen der Einmalzahlung, soweit § 66 sie anordnet. `false` heißt: § 66 ordnet diese Wirkung nicht an (nicht: es gilt das Gegenteil). -/
structure Wirkung where
  /-- Abs 1 Satz 2: führt nicht zu einer Teilversicherung in der Pensionsversicherung nach § 8 Abs 1 Z 2 lit b ASVG. -/
  keineTeilversicherungAngeordnet : Bool
  /-- Abs 1 Satz 3: gilt nicht als steuerbares Einkommen und ist bei anderen Regelungen nicht zu berücksichtigen. -/
  nichtSteuerbarAngeordnet : Bool
  /-- Abs 1 Satz 4: gilt als nicht anrechenbare Leistung nach § 7 Abs 5 Sozialhilfe-Grundsatzgesetz. -/
  nichtAnrechenbarSozialhilfeAngeordnet : Bool
  /-- Abs 3 Satz 2, Abs 4 Satz 2, Abs 5 Satz 2: § 67 ist nicht anzuwenden. -/
  paragraf67Ausgeschlossen : Bool
  /-- Abs 4 Satz 3, Abs 5 Satz 3: unpfändbar. -/
  unpfaendbarAngeordnet : Bool
  deriving DecidableEq, Repr

/-- Die Wirkungen der einzelnen Einmalzahlungen: Abs 1 (Sätze 2 bis 4); Abs 2 (Schlussteil: Abs 1 Sätze 2 bis 4); Abs 3 (Abs 1 Sätze 2 bis 4 und § 67
    ausgeschlossen); Abs 4 und 5 (Abs 1 Sätze 2 und 3, nicht Satz 4; § 67 ausgeschlossen; unpfändbar).
    @key art4p66/abs1/satz2
    @key art4p66/abs1/satz3
    @key art4p66/abs1/satz4
    @key art4p66/abs2/s1
    @key art4p66/abs3/satz2
    @key art4p66/abs4/satz2
    @key art4p66/abs4/satz3
    @key art4p66/abs5/satz2
    @key art4p66/abs5/satz3 -/
def wirkung : Zahlung → Wirkung
  | .abs1 => ⟨true, true, true, false, false⟩
  | .abs2 => ⟨true, true, true, false, false⟩
  | .abs3 => ⟨true, true, true, true, false⟩
  | .abs4 => ⟨true, true, false, true, true⟩
  | .abs5 => ⟨true, true, false, true, true⟩

/-- **Satz (Tabelle):** Die Wirkungen aller fünf Einmalzahlungen, Zeile für Zeile (Teilversicherung, nicht steuerbar, nicht anrechenbar nach SHG,
    § 67 ausgeschlossen, unpfändbar). -/
theorem wirkung_tabelle :
    wirkung .abs1 = ⟨true, true, true, false, false⟩ ∧ wirkung .abs2 = ⟨true, true, true, false, false⟩ ∧
    wirkung .abs3 = ⟨true, true, true, true, false⟩ ∧ wirkung .abs4 = ⟨true, true, false, true, true⟩ ∧
    wirkung .abs5 = ⟨true, true, false, true, true⟩ := by
  decide

/-- **Satz (Rechtsprechung, VwGH Ra 2022/10/0094):** § 66 Abs 4 ordnet die Nichtanrechenbarkeit nach dem Sozialhilfe-Grundsatzgesetz nicht an, anders als
    Abs 1 bis 3. -/
theorem abs4_nicht_anrechenbar_sozialhilfe_nicht_angeordnet :
    (wirkung .abs4).nichtAnrechenbarSozialhilfeAngeordnet = false ∧ (wirkung .abs1).nichtAnrechenbarSozialhilfeAngeordnet = true ∧
    (wirkung .abs2).nichtAnrechenbarSozialhilfeAngeordnet = true ∧ (wirkung .abs3).nichtAnrechenbarSozialhilfeAngeordnet = true := by
  decide

end AustrianLawLean.AlVG.Einmalzahlungen66
