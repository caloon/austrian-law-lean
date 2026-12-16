import AustrianLawLean.BVG.EUMitwirkung
import AustrianLawLean.BVG.Verfassungsgesetz
import AustrianLawLean.BVG.Bundesrat
import AustrianLawLean.Grundlagen.Wertung

/-!
# Beschlüsse der Europäischen Union: Ermächtigung, Eigenmittel, Außen- und Sicherheitspolitik, Zuständigkeit (Art 23i bis 23k B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 23i (`NOR40119811`), Art. 23j (`NOR40119812`), Art. 23k (`NOR40119813`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: die Ermächtigung des Mitglieds im Europäischen Rat durch Nationalrat und Bundesrat
(Art 23i Abs 1, mit dem Quorum und der Zweidrittelmehrheit des Art 44), die Ablehnung eines Übergangs durch den Nationalrat (Art 23i Abs 2), die
Genehmigung von Eigenmittelbeschlüssen (Art 23i Abs 3), das Stimmrecht und den Vorbehalt bei Missionen (Art 23j Abs 3 und 4) und die Zuständigkeit
von Hauptausschuss, Unterausschuss und Bundesratsausschuss (Art 23k). Die Mitwirkung der Länder, des Nationalrates und des Bundesrates an
sonstigen Vorhaben steht im Modul `BVG.EUMitwirkung`.

Zitate:
* **Art. 23i B-VG:**
  * Art 23i Abs 1 Satz 1: „Das österreichische Mitglied im Europäischen Rat darf einer Initiative gemäß Art. 48 Abs. 7 des Vertrags über die Europäische Union in der Fassung des Vertrags von Lissabon nur dann zustimmen, wenn es der Nationalrat mit Zustimmung des Bundesrates auf Grund eines Vorschlages der Bundesregierung dazu ermächtigt hat.“
  * Art 23i Abs 1 Satz 2: „Diese Beschlüsse des Nationalrates und des Bundesrates bedürfen jeweils der Anwesenheit von mindestens der Hälfte der Mitglieder und einer Mehrheit von zwei Dritteln der abgegebenen Stimmen.“
  * Art 23i Abs 2 Satz 1: „Soweit nach dem Recht der Europäischen Union für die nationalen Parlamente die Möglichkeit der Ablehnung einer Initiative oder eines Vorschlages betreffend“
  * Art 23i Abs 2 Z 1: „den Übergang von der Einstimmigkeit zur qualifizierten Mehrheit oder“
  * Art 23i Abs 2 Z 2: „den Übergang von einem besonderen Gesetzgebungsverfahren zum ordentlichen Gesetzgebungsverfahren“
  * Art 23i Abs 2 Schlussteil: „vorgesehen ist, kann der Nationalrat mit Zustimmung des Bundesrates diese Initiative oder diesen Vorschlag innerhalb der nach dem Recht der Europäischen Union vorgesehenen Fristen ablehnen.“
  * Art 23i Abs 3 Satz 1: „Beschlüsse des Rates, durch die neue Kategorien von Eigenmitteln der Europäischen Union eingeführt werden, bedürfen der Genehmigung des Nationalrates und der Zustimmung des Bundesrates; Art. 50 Abs. 4 zweiter Satz ist sinngemäß anzuwenden.“
  * Art 23i Abs 3 Satz 2: „Andere Beschlüsse des Rates, mit denen Bestimmungen über das System der Eigenmittel der Europäischen Union festgelegt werden, bedürfen der Genehmigung des Nationalrates. Art. 23e Abs. 2 gilt sinngemäß.“
  * Art 23i Abs 4: „Auf andere Beschlüsse des Europäischen Rates oder des Rates, die nach dem Recht der Europäischen Union erst nach Zustimmung der Mitgliedstaaten im Einklang mit ihren jeweiligen verfassungsrechtlichen Vorschriften in Kraft treten, ist Art. 50 Abs. 4 sinngemäß anzuwenden.“
  * Art 23i Abs 5: „Beschlüsse des Nationalrates und des Bundesrates nach diesem Artikel sind vom Bundeskanzler im Bundesgesetzblatt kundzumachen.“
* **Art. 23j B-VG:**
  * Art 23j Abs 1 Satz 1: „Österreich wirkt an der Gemeinsamen Außen- und Sicherheitspolitik der Europäischen Union auf Grund des Titels V Kapitel 1 und 2 des Vertrags über die Europäische Union in der Fassung des Vertrags von Lissabon mit, der in Art. 3 Abs. 5 und in Art. 21 Abs. 1 insbesondere die Wahrung beziehungsweise Achtung der Grundsätze der Charta der Vereinten Nationen vorsieht.“
  * Art 23j Abs 1 Satz 2: „Dies schließt die Mitwirkung an Aufgaben gemäß Art. 43 Abs. 1 dieses Vertrags sowie an Maßnahmen ein, mit denen die Wirtschafts- und Finanzbeziehungen zu einem oder mehreren Drittländern ausgesetzt, eingeschränkt oder vollständig eingestellt werden.“
  * Art 23j Abs 1 Satz 3: „Auf Beschlüsse des Europäischen Rates über eine gemeinsame Verteidigung ist Art. 50 Abs. 4 sinngemäß anzuwenden.“
  * Art 23j Abs 2: „Für Beschlüsse im Rahmen der Gemeinsamen Außen- und Sicherheitspolitik der Europäischen Union auf Grund des Titels V Kapitel 2 des Vertrags über die Europäische Union in der Fassung des Vertrags von Lissabon gilt Art. 23e Abs. 3 sinngemäß.“
  * Art 23j Abs 3: „Bei Beschlüssen über die Einleitung einer Mission außerhalb der Europäischen Union, die Aufgaben der militärischen Beratung und Unterstützung, Aufgaben der Konfliktverhütung und der Erhaltung des Friedens oder Kampfeinsätze im Rahmen der Krisenbewältigung einschließlich Frieden schaffender Maßnahmen und Operationen zur Stabilisierung der Lage nach Konflikten umfasst, sowie bei Beschlüssen gemäß Art. 42 Abs. 2 des Vertrags über die Europäische Union in der Fassung des Vertrags von Lissabon betreffend die schrittweise Festlegung einer gemeinsamen Verteidigungspolitik ist das Stimmrecht im Einvernehmen zwischen dem Bundeskanzler und dem für auswärtige Angelegenheiten zuständigen Bundesminister auszuüben.“
  * Art 23j Abs 4: „Eine Zustimmung zu Maßnahmen gemäß Abs. 3 darf, wenn der zu fassende Beschluss eine Verpflichtung Österreichs zur Entsendung von Einheiten oder einzelnen Personen bewirken würde, nur unter dem Vorbehalt gegeben werden, dass es diesbezüglich noch der Durchführung des für die Entsendung von Einheiten oder einzelnen Personen in das Ausland verfassungsrechtlich vorgesehenen Verfahrens bedarf.“
* **Art. 23k B-VG:**
  * Art 23k Abs 1: „Nähere Bestimmungen zu den Art. 23e, 23f Abs. 1, 2 und 4 sowie 23g bis 23j treffen das Bundesgesetz über die Geschäftsordnung des Nationalrates und die Geschäftsordnung des Bundesrates.“
  * Art 23k Abs 2 Satz 1: „Die Zuständigkeiten des Nationalrates nach den Art. 23e, 23f Abs. 4, 23g und 23j Abs. 2 obliegen dessen Hauptausschuss.“
  * Art 23k Abs 2 Satz 2: „Das Bundesgesetz über die Geschäftsordnung des Nationalrates kann vorsehen, dass der Hauptausschuss einen ständigen Unterausschuss wählt, für den Art. 55 Abs. 3 sinngemäß gilt.“
  * Art 23k Abs 2 Satz 3: „Der Hauptausschuss kann diesem ständigen Unterausschuss Zuständigkeiten nach dem ersten Satz übertragen.“
  * Art 23k Abs 2 Satz 4: „Eine solche Übertragung kann jederzeit ganz oder teilweise widerrufen werden.“
  * Art 23k Abs 2 Satz 5: „Durch das Bundesgesetz über die Geschäftsordnung des Nationalrates können Zuständigkeiten des Hauptausschusses nach dem ersten Satz dem Nationalrat oder dem ständigen Unterausschuss des Hauptausschusses gemäß dem zweiten Satz übertragen werden.“
  * Art 23k Abs 3: „Zuständigkeiten des Bundesrates nach den Art. 23e, 23f Abs.4 und 23g können durch die Geschäftsordnung des Bundesrates einem von diesem zu wählenden Ausschuss übertragen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 23i, 23j und 23k (je 0 Treffer unter „B-VG Art23i“ bis „B-VG Art23k“; das heißt nur: unter diesen Normen ist nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art 23i Abs 2 nennt für die Zustimmung des Bundesrates keine Mehrheit (anders Abs 1 Satz 2, der sich auf die Beschlüsse nach Abs 1 bezieht); das Modell nimmt beide Beschlüsse als Eingabe.
* Art 23k Abs 2 sagt nicht, was gilt, wenn eine Übertragung an einen nicht gewählten Unterausschuss vorgesehen ist; das Modell lässt die Zuständigkeit beim Hauptausschuss.
* Art 23j Abs 4 spricht von einem Beschluss, der eine Verpflichtung zur Entsendung „bewirken würde“; ob das der Fall ist, ist Eingabe.

## Befunde

* **Ermächtigung (`ermaechtigt`, `ermaechtigung_alle_drei`, `zustimmungGesperrt`, `beschlussMitQuorum`):** Drei Voraussetzungen zugleich: Vorschlag der Bundesregierung, Beschluss des Nationalrates, Zustimmung des Bundesrates; beide Beschlüsse mit Quorum und Zweidrittelmehrheit (Wiederverwendung von `Verfassungsgesetz.beschlossen` und `Bundesrat.zustimmungErteilt`).
* **Ablehnung (`ablehnung`, `ablehnung_faelle`):** nur für die beiden Übergänge, nur bei unionsrechtlicher Möglichkeit und innerhalb der Frist.
* **Eigenmittel (`neueEigenmittelGenehmigt`, `andereEigenmittelGenehmigt`, `zustimmungsbeschlussGenehmigt`, `eigenmittel_faelle`, `quorum_ueberall_gleich`):** Neue Kategorien brauchen Nationalrat und Bundesrat, andere nur den Nationalrat.
* **Außen- und Sicherheitspolitik (`stimmrecht`, `vorbehaltErforderlich`, `einvernehmenGewahrt`, `vorbehaltGewahrt`, `vorbehalt_und_einvernehmen_faelle`):** Einvernehmen von Bundeskanzler und Außenminister als Eingabe; Vorbehalt nur bei Entsendungspflicht, sonst greift Abs 4 nicht.
* **Zuständigkeit (`zustaendigesOrgan`, `zustaendigkeit_faelle`, `zustaendigBundesrat`, `bundesrat_zustaendigkeit`):** Hauptausschuss als Regel, Übertragung und Widerruf.

**Annahmen:** (1) Die Ergebnisse `Option Bool` sind `none`, wenn die Norm den Fall nicht erfasst; das ist kein „nein“. (2) Das Ergebnis eines Beschlusses wird als Zahlen (anwesend, ja, nein) oder als Bool eingegeben, die Mitgliederzahl des Bundesrates ist Parameter. (3) Zu Art 23k Abs 2 siehe Spannungen.

**Mutationstest:** Ein Mutant überlebt und ist äquivalent: In `zustimmungsbeschlussGenehmigt` ersetzt er `beschlussMitQuorum` durch `neueEigenmittelGenehmigt`, die denselben Rumpf hat (`quorum_ueberall_gleich`).

## Nicht modelliert

* @nicht-modelliert art23i/abs5: Kundmachung der Beschlüsse im Bundesgesetzblatt durch den Bundeskanzler: unbedingte Organisationsregel ohne Tatbestandsmerkmal und Rechenschritt (Verweis auf die Zuständigkeit des Bundeskanzlers).
* @nicht-modelliert art23j/abs1/satz1: Programmsatz zur Mitwirkung an der Gemeinsamen Außen- und Sicherheitspolitik mit Verweisen auf die Verträge, ohne eigenen Tatbestand.
* @nicht-modelliert art23j/abs1/satz2: Einschluss bestimmter Aufgaben und Maßnahmen in die Mitwirkung (Programmsatz), ohne Voraussetzung und Rechtsfolge.
* @nicht-modelliert art23j/abs2: Verweis auf die sinngemäße Anwendung des Art 23e Abs 3; die Bindung an Stellungnahmen des Nationalrates steht in `EUMitwirkung.abweichungVomNationalrat`, die Frage, was sinngemäß heißt, bleibt offen.
* @nicht-modelliert art23k/abs1: Gesetzesvorbehalt für Geschäftsordnungsgesetz des Nationalrates und Geschäftsordnung des Bundesrates ohne eigenen Inhalt.
* Der Inhalt der Verträge der Union (Art 48 Abs 7 EUV, Art 42 Abs 2 EUV), die Geschäftsordnungen im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 23i bis 23k B-VG: Ermächtigung des Mitglieds im Europäischen Rat (Vorschlag, Nationalrat, Bundesrat mit Zweidrittelmehrheit), Ablehnung, Eigenmittel, Stimmrecht und Vorbehalt bei Missionen, Zuständigkeit von Haupt- und Unterausschuss | `ermaechtigung_alle_drei`, `ablehnung_faelle`, `eigenmittel_faelle`, `vorbehalt_und_einvernehmen_faelle`, `zustaendigkeit_faelle`

open AustrianLawLean.BVG

namespace AustrianLawLean.BVG.EUBeschluesse

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BVG.EUMitwirkung (Beschlussart)

/-! ### Art 23i: Ermächtigung, Ablehnung, Eigenmittel -/

/-- Die Beschlüsse nach Art 50 Abs 4 Satz 2 (und Art 23i Abs 1 Satz 2): Genehmigung des Nationalrates und Zustimmung des Bundesrates, jeweils mit
    Anwesenheit der Hälfte der Mitglieder und Zweidrittelmehrheit der abgegebenen Stimmen. `nr` und `br` sind (anwesend, ja, nein), `none`: nicht
    abgestimmt; `m` ist die Mitgliederzahl des Bundesrates.
    @key art23i/abs1/satz2 -/
def beschlussMitQuorum (m : Nat) (nr br : Option (Nat × Nat × Nat)) : Bool :=
  (match nr with
   | none => false
   | some (a, j, n) => decide (Verfassungsgesetz.beschlossen a j n)) &&
  Bundesrat.zustimmungErteilt m br

/-- Art 23i Abs 1 Satz 1 und 2: Das österreichische Mitglied im Europäischen Rat darf einer Initiative nach Art 48 Abs 7 EUV nur zustimmen, wenn der Nationalrat
    mit Zustimmung des Bundesrates auf Grund eines Vorschlages der Bundesregierung ermächtigt hat. Beide Beschlüsse brauchen die Anwesenheit der
    Hälfte der Mitglieder und eine Mehrheit von zwei Dritteln der abgegebenen Stimmen. `nr` und `br` sind (anwesend, ja, nein), `none`: nicht
    abgestimmt; `m` ist die Mitgliederzahl des Bundesrates.
    @key art23i/abs1/satz1 -/
def ermaechtigt (m : Nat) (vorschlagDerBundesregierung : Bool) (nr br : Option (Nat × Nat × Nat)) : Bool :=
  vorschlagDerBundesregierung && beschlussMitQuorum m nr br

/-- Fehlt eine der drei Voraussetzungen, darf das Mitglied nicht zustimmen; der Bundesrat verlangt die Zweidrittelmehrheit auch hier (Satz 2). -/
theorem ermaechtigung_alle_drei :
    ermaechtigt 50 true (some (92, 62, 30)) (some (25, 20, 5)) = true ∧
    ermaechtigt 50 false (some (92, 62, 30)) (some (25, 20, 5)) = false ∧
    ermaechtigt 50 true none (some (25, 20, 5)) = false ∧
    ermaechtigt 50 true (some (92, 62, 30)) none = false ∧
    ermaechtigt 50 true (some (92, 61, 31)) (some (25, 20, 5)) = false ∧
    ermaechtigt 50 true (some (92, 62, 30)) (some (40, 26, 14)) = false ∧
    ermaechtigt 50 true (some (91, 91, 0)) (some (25, 20, 5)) = false ∧
    ermaechtigt 50 true (some (92, 62, 30)) (some (24, 24, 0)) = false := by decide

/-- Art 23i Abs 1 Satz 1 ist eine notwendige Bedingung: Ohne Ermächtigung ist die Zustimmung des Mitglieds gesperrt (`true`); mit Ermächtigung
    sperrt der Satz nicht, sagt aber nicht, dass die Zustimmung sonst zulässig ist.
    @key art23i/abs1/satz1 -/
def zustimmungGesperrt (m : Nat) (vorschlag : Bool) (nr br : Option (Nat × Nat × Nat)) : Bool := !ermaechtigt m vorschlag nr br

/-- Art 23i Abs 2: Besteht nach Unionsrecht für die nationalen Parlamente die Möglichkeit, eine Initiative oder einen Vorschlag zu einem der beiden Übergänge
    (Art 23e Abs 2) abzulehnen, kann der Nationalrat mit Zustimmung des Bundesrates innerhalb der unionsrechtlichen Frist ablehnen. `none`: die
    Norm trägt die Ablehnung nicht (anderer Beschluss oder keine unionsrechtliche Möglichkeit). `some b`: ob die Ablehnung wirksam ist. Die
    Mehrheit im Nationalrat und im Bundesrat steht hier nicht; beides ist Eingabe.
    @key art23i/abs2 -/
def ablehnung (art : Beschlussart) (moeglichNachUnionsrecht : Bool) (fristTage tageSeitInitiative : Nat)
    (nationalratLehntAb bundesratStimmtZu : Bool) : Option Bool :=
  match art with
  | .sonstiger => none
  | _ =>
    if moeglichNachUnionsrecht then
      some (decide (tageSeitInitiative ≤ fristTage) && nationalratLehntAb && bundesratStimmtZu)
    else none

/-- Die Ablehnung gibt es nur für die beiden Übergänge, nur bei unionsrechtlicher Möglichkeit, nur fristgerecht (der letzte Tag der Frist zählt) und nur
    mit Zustimmung des Bundesrates. -/
theorem ablehnung_faelle :
    ablehnung .uebergangZurQualifiziertenMehrheit true 30 30 true true = some true ∧
    ablehnung .uebergangZumOrdentlichenVerfahren true 30 31 true true = some false ∧
    ablehnung .uebergangZurQualifiziertenMehrheit true 30 10 true false = some false ∧
    ablehnung .uebergangZurQualifiziertenMehrheit true 30 10 false true = some false ∧
    ablehnung .uebergangZurQualifiziertenMehrheit false 30 10 true true = none ∧
    ablehnung .sonstiger true 30 10 true true = none := by decide

/-- Art 23i Abs 3 Satz 1: Beschlüsse des Rates, durch die neue Kategorien von Eigenmitteln eingeführt werden, bedürfen der Genehmigung des Nationalrates und
    der Zustimmung des Bundesrates; Art 50 Abs 4 zweiter Satz ist sinngemäß anzuwenden, also gelten Anwesenheit der Hälfte und Zweidrittelmehrheit
    wie bei `beschlussMitQuorum`.
    @key art23i/abs3/satz1 -/
def neueEigenmittelGenehmigt (m : Nat) (nr br : Option (Nat × Nat × Nat)) : Bool := beschlussMitQuorum m nr br

/-- Art 23i Abs 3 Satz 2: Andere Beschlüsse des Rates über das System der Eigenmittel bedürfen nur der Genehmigung des Nationalrates (Eingabe, ob sie
    erteilt ist); der Satz verweist auf Art 23e Abs 2 (siehe `EUMitwirkung.ausdruecklicheUnterrichtung`), nicht auf das Quorum des Art 50 Abs 4.
    @key art23i/abs3/satz2 -/
def andereEigenmittelGenehmigt (nationalratGenehmigt : Bool) : Bool := nationalratGenehmigt

/-- Art 23i Abs 4 und Art 23j Abs 1 Satz 3: Auf andere Beschlüsse des Europäischen Rates oder des Rates, die erst nach Zustimmung der Mitgliedstaaten
    in Kraft treten, und auf Beschlüsse des Europäischen Rates über eine gemeinsame Verteidigung ist Art 50 Abs 4 sinngemäß anzuwenden: Genehmigung
    des Nationalrates und Zustimmung des Bundesrates mit dem Quorum von `beschlussMitQuorum`.
    @key art23i/abs4, art23j/abs1/satz3 -/
def zustimmungsbeschlussGenehmigt (m : Nat) (nr br : Option (Nat × Nat × Nat)) : Bool := beschlussMitQuorum m nr br

/-- Neue Kategorien von Eigenmitteln: beide Beschlüsse mit Quorum und Zweidrittelmehrheit nötig (alle Fehlerfälle); andere Beschlüsse: nur die Genehmigung
    des Nationalrates, die Haltung des Bundesrates ist ohne Bedeutung. -/
theorem eigenmittel_faelle :
    neueEigenmittelGenehmigt 50 (some (92, 62, 30)) (some (25, 20, 5)) = true ∧
    neueEigenmittelGenehmigt 50 (some (92, 61, 31)) (some (25, 20, 5)) = false ∧
    neueEigenmittelGenehmigt 50 (some (92, 62, 30)) (some (24, 24, 0)) = false ∧
    neueEigenmittelGenehmigt 50 (some (92, 62, 30)) (some (40, 26, 14)) = false ∧
    neueEigenmittelGenehmigt 50 none (some (25, 20, 5)) = false ∧ neueEigenmittelGenehmigt 50 (some (92, 62, 30)) none = false ∧
    andereEigenmittelGenehmigt true = true ∧ andereEigenmittelGenehmigt false = false := by decide

/-- Die Beschlüsse nach Abs 4 und Art 23j Abs 1 Satz 3: beide Genehmigungen nötig, beide Seiten der Grenzen (Quorum, Zweidrittelmehrheit, fehlender Beschluss). -/
theorem zustimmungsbeschluss_faelle :
    zustimmungsbeschlussGenehmigt 50 (some (92, 62, 30)) (some (25, 20, 5)) = true ∧
    zustimmungsbeschlussGenehmigt 50 (some (91, 91, 0)) (some (25, 20, 5)) = false ∧
    zustimmungsbeschlussGenehmigt 50 (some (92, 62, 30)) (some (24, 24, 0)) = false ∧
    zustimmungsbeschlussGenehmigt 50 none none = false := by decide

/-- Die sinngemäße Anwendung des Art 50 Abs 4 gilt für die Beschlüsse nach Abs 4 wie für Abs 1 Satz 2: dieselbe Quorumsfunktion. -/
theorem quorum_ueberall_gleich (m : Nat) (nr br : Option (Nat × Nat × Nat)) :
    zustimmungsbeschlussGenehmigt m nr br = beschlussMitQuorum m nr br ∧
    neueEigenmittelGenehmigt m nr br = beschlussMitQuorum m nr br ∧ ermaechtigt m true nr br = beschlussMitQuorum m nr br := by
  simp [zustimmungsbeschlussGenehmigt, neueEigenmittelGenehmigt, ermaechtigt]

/-! ### Art 23j: Gemeinsame Außen- und Sicherheitspolitik -/

/-- Die Beschlussarten der Gemeinsamen Außen- und Sicherheitspolitik, für die Abs 3 das Stimmrecht regelt. -/
inductive GasPBeschluss where
  /-- Einleitung einer Mission außerhalb der Union mit militärischer Beratung, Konfliktverhütung, Frieden erhaltenden oder Kampfeinsätzen. -/
  | mission
  /-- Beschluss nach Art 42 Abs 2 EUV über die schrittweise Festlegung einer gemeinsamen Verteidigungspolitik. -/
  | verteidigungspolitik
  /-- Anderer Beschluss. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Wer das Stimmrecht ausübt. -/
inductive Stimmrecht where
  /-- Im Einvernehmen zwischen dem Bundeskanzler und dem Bundesminister für auswärtige Angelegenheiten. -/
  | einvernehmenKanzlerUndAussenminister
  deriving DecidableEq, Repr

/-- Art 23j Abs 3: Bei Missionen und Beschlüssen zur gemeinsamen Verteidigungspolitik ist das Stimmrecht im Einvernehmen auszuüben; bei anderen Beschlüssen
    regelt Abs 3 nichts (`none`).
    @key art23j/abs3 -/
def stimmrecht : GasPBeschluss → Option Stimmrecht
  | .mission | .verteidigungspolitik => some .einvernehmenKanzlerUndAussenminister
  | .sonstiger => none

/-- Art 23j Abs 4: Bewirkt der Beschluss eine Verpflichtung Österreichs zur Entsendung von Einheiten oder einzelnen Personen, darf die Zustimmung nur unter dem
    Vorbehalt des verfassungsrechtlich vorgesehenen Entsendeverfahrens gegeben werden (`some true`: nur mit Vorbehalt zulässig). Ohne
    Entsendungsverpflichtung sagt Abs 4 nichts (`none`).
    @key art23j/abs4 -/
def vorbehaltErforderlich (bewirktEntsendungspflicht : Bool) : Option Bool := if bewirktEntsendungspflicht then some true else none

/-- Art 23j Abs 3 und 4 zusammen: Im Anwendungsbereich des Abs 3 (`stimmrecht` ist `some _`) ist das Einvernehmen von Bundeskanzler und Außenminister
    Eingabe (`einvernehmen`); für andere Beschlüsse sagt Abs 3 nichts (`none`). `some false`: das Einvernehmen fehlt.
    @key art23j/abs3 -/
def einvernehmenGewahrt (b : GasPBeschluss) (einvernehmen : Bool) : Option Bool :=
  match stimmrecht b with
  | none => none
  | some _ => some einvernehmen

/-- Art 23j Abs 4: Ob der Vorbehalt gewahrt ist (`some true`) oder fehlt (`some false`), wenn der Beschluss eine Entsendungspflicht bewirken würde;
    ohne Entsendungspflicht greift Abs 4 nicht (`none`; das ist keine Aussage über die Zulässigkeit der Zustimmung).
    @key art23j/abs4 -/
def vorbehaltGewahrt (bewirktEntsendungspflicht mitVorbehalt : Bool) : Option Bool :=
  if bewirktEntsendungspflicht then some mitVorbehalt else none

/-- Grenzen: Das Einvernehmen zählt nur bei Missionen und Verteidigungspolitik; der Vorbehalt nur bei Entsendungspflicht. -/
theorem vorbehalt_und_einvernehmen_faelle :
    stimmrecht .mission = some .einvernehmenKanzlerUndAussenminister ∧ stimmrecht .verteidigungspolitik = some .einvernehmenKanzlerUndAussenminister ∧
    stimmrecht .sonstiger = none ∧
    einvernehmenGewahrt .mission true = some true ∧ einvernehmenGewahrt .mission false = some false ∧
    einvernehmenGewahrt .verteidigungspolitik false = some false ∧ einvernehmenGewahrt .sonstiger true = none ∧
    vorbehaltGewahrt true true = some true ∧ vorbehaltGewahrt true false = some false ∧
    vorbehaltGewahrt false true = none ∧ vorbehaltGewahrt false false = none ∧
    vorbehaltErforderlich true = some true ∧ vorbehaltErforderlich false = none := by decide

/-! ### Art 23k: Zuständigkeit im Nationalrat und Bundesrat -/

/-- Die Organe des Nationalrates, die Zuständigkeiten nach Art 23e, 23f Abs 4, 23g und 23j Abs 2 haben können. -/
inductive NationalratsOrgan where
  /-- Der Nationalrat selbst (nur durch die Geschäftsordnung, Abs 2 Satz 5). -/
  | nationalrat
  /-- Der Hauptausschuss (Abs 2 Satz 1). -/
  | hauptausschuss
  /-- Der ständige Unterausschuss des Hauptausschusses (Abs 2 Satz 2 und 3). -/
  | unterausschuss
  deriving DecidableEq, Repr

/-- Art 23k Abs 2 Satz 1 bis 5: Die Zuständigkeit liegt beim Hauptausschuss. Das Geschäftsordnungsgesetz kann sie dem Nationalrat oder dem ständigen
    Unterausschuss übertragen (Satz 5); der Hauptausschuss kann sie dem Unterausschuss übertragen (Satz 3), solange er nicht widerrufen hat
    (Satz 4, `widerrufen`). Einen Unterausschuss gibt es nur, wenn das Geschäftsordnungsgesetz ihn vorsieht und der Hauptausschuss ihn gewählt hat
    (Satz 2, `unterausschussGewaehlt`). Annahme: Ohne gewählten Unterausschuss geht eine Übertragung an ihn ins Leere, die Zuständigkeit bleibt beim
    Hauptausschuss; der Text sagt dazu nichts.
    @key art23k/abs2/satz1, art23k/abs2/satz2, art23k/abs2/satz3, art23k/abs2/satz4, art23k/abs2/satz5 -/
def zustaendigesOrgan (unterausschussGewaehlt : Bool) (geschaeftsordnung : Option NationalratsOrgan)
    (uebertragungDurchHauptausschuss widerrufen : Bool) : NationalratsOrgan :=
  match geschaeftsordnung with
  | some .nationalrat => .nationalrat
  | some .unterausschuss => if unterausschussGewaehlt then .unterausschuss else .hauptausschuss
  | some .hauptausschuss | none =>
    if unterausschussGewaehlt && uebertragungDurchHauptausschuss && !widerrufen then .unterausschuss else .hauptausschuss

/-- Grundregel und Grenzen: ohne Übertragung der Hauptausschuss; die Übertragung durch den Hauptausschuss wirkt nur mit gewähltem Unterausschuss und
    endet mit dem Widerruf; die Geschäftsordnung kann dem Nationalrat zuweisen. -/
theorem zustaendigkeit_faelle :
    zustaendigesOrgan false none false false = .hauptausschuss ∧
    zustaendigesOrgan true none true false = .unterausschuss ∧
    zustaendigesOrgan true none true true = .hauptausschuss ∧
    zustaendigesOrgan false none true false = .hauptausschuss ∧
    zustaendigesOrgan true none false false = .hauptausschuss ∧
    zustaendigesOrgan false (some .nationalrat) false false = .nationalrat ∧
    zustaendigesOrgan true (some .unterausschuss) false false = .unterausschuss ∧
    zustaendigesOrgan false (some .unterausschuss) false false = .hauptausschuss := by decide

/-- Die Organe des Bundesrates. -/
inductive BundesratsOrgan where
  /-- Der Bundesrat selbst. -/
  | bundesrat
  /-- Ein vom Bundesrat gewählter Ausschuss. -/
  | ausschuss
  deriving DecidableEq, Repr

/-- Art 23k Abs 3: Zuständigkeiten des Bundesrates nach Art 23e, 23f Abs 4 und 23g können durch die Geschäftsordnung einem gewählten Ausschuss übertragen
    werden; ohne Übertragung bleibt der Bundesrat zuständig.
    @key art23k/abs3 -/
def zustaendigBundesrat (uebertragungDurchGeschaeftsordnung ausschussGewaehlt : Bool) : BundesratsOrgan :=
  if uebertragungDurchGeschaeftsordnung && ausschussGewaehlt then .ausschuss else .bundesrat

/-- Die Übertragung braucht die Geschäftsordnung und einen gewählten Ausschuss. -/
theorem bundesrat_zustaendigkeit :
    zustaendigBundesrat true true = .ausschuss ∧ zustaendigBundesrat true false = .bundesrat ∧
    zustaendigBundesrat false true = .bundesrat ∧ zustaendigBundesrat false false = .bundesrat := by decide

/-- Ohne Ermächtigung ist die Zustimmung gesperrt, mit Ermächtigung sperrt Satz 1 nicht (beide Seiten, fehlende Beschlüsse). -/
theorem zustimmung_nur_mit_ermaechtigung :
    zustimmungGesperrt 50 true (some (92, 62, 30)) (some (25, 20, 5)) = false ∧
    zustimmungGesperrt 50 true none none = true ∧ zustimmungGesperrt 50 false (some (92, 62, 30)) (some (25, 20, 5)) = true := by decide

end AustrianLawLean.BVG.EUBeschluesse
