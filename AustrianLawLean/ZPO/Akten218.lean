import AustrianLawLean.ZPO.Feiertagsruhe221

/-!
# Akten: Bezugnahme auf Schriftstücke, Akteneinsicht (§§ 218, 219 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 218 (`NOR12020352`), § 219 (`NOR40243656`).

Zitate:
* **§ 218 ZPO:**
  * § 218 Satz 1: „Jede Partei kann zur Begründung ihrer Anträge auch auf die ihr auf Veranlassung des Gegners zugestellten Schriftstücke Bezug nehmen.“
  * § 218 Satz 2: „Sie kann, wenn diese Schriftstücke in Verlust gerathen sind, und sich auch kein Exemplar derselben bei Gericht befindet, verlangen, dass ihr der Gegner gestatte, auf ihre Kosten von den in seinen Händen befindlichen bezüglichen Schriftstücken Abschriften zu nehmen.“
* **§ 219 ZPO:**
  * § 219 Abs 1: „Die Parteien können in sämtliche ihre Rechtssache betreffenden, bei Gericht befindlichen Akten (Prozessakten), mit Ausnahme der Entwürfe zu Urteilen und Beschlüssen, der Protokolle über Beratungen und Abstimmungen des Gerichtes und solcher Schriftstücke, welche Disziplinarverfügungen enthalten, sowie anderer kraft ausdrücklicher Anordnung der Akteneinsicht entzogener Aktenstücke, Einsicht nehmen und sich davon auf ihre Kosten Abschriften (Kopien) und Auszüge (Ausdrucke) erteilen lassen.“
  * § 219 Abs 2 Satz 1: „Mit Zustimmung beider Parteien können auch dritte Personen in gleicher Weise Einsicht nehmen und auf ihre Kosten Abschriften (Kopien) und Auszüge (Ausdrucke) erhalten, soweit dem nicht überwiegende berechtigte Interessen eines anderen oder überwiegende öffentliche Interessen im Sinne des Art. 23 Abs. 1 DSGVO entgegenstehen.“
  * § 219 Abs 2 Satz 2: „Fehlt eine solche Zustimmung, so steht einem Dritten die Einsicht und Abschriftnahme überdies nur insoweit zu, als er ein rechtliches Interesse glaubhaft macht.“
  * § 219 Abs 2 Satz 3: „(Anm.: Abs. 3 aufgehoben durch Art. 2 Z 18, BGBl. I Nr. 61/2022)“
  * § 219 Abs 4 Satz 1: „Zum Zweck der nicht personenbezogenen Auswertung für die Statistik, für wissenschaftliche Arbeiten oder für vergleichbare, im öffentlichen Interesse liegende Untersuchungen können das Bundesministerium für Justiz und die Vorsteher der Gerichte auf Ersuchen des Leiters einer anerkannten wissenschaftlichen Einrichtung die Einsicht in Akten, die Herstellung von Abschriften (Ablichtungen) und die Übermittlung von Daten aus solchen bewilligen.“
  * § 219 Abs 4 Satz 2: „Die so erlangten Daten dürfen nicht für andere Zwecke verwendet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 218 (0 Treffer; unter der Norm „ZPO §218“ ist nichts verzeichnet), § 219 (38 Treffer, 10 gelesen). Nicht abgefragt: die übrigen 28 Treffer zu § 219, VwGH und VfGH. Rechtssätze im Wortlaut:
* § 219, OGH **RS0110043** (`ECLI:AT:OGH0002:1998:RS0110043`, 6Ob148/98b; 1Ob109/02i; 4Ob208/02w; 2Ob98/08p; 2025-11-25): »Das durch Art 6 MRK geschützte Grundrecht des fair trial macht für die am Verfahren Beteiligten eine generelle Verweigerung des Rechtes auf Akteneinsicht und Entnahme von Aktenabschriften, die für die wirksame Rechtsdurchsetzung, insbesondere für die Erhebung von Rechtsmitteln unerlässlich sind, unzulässig. Beschränkungen dieses Rechtes sind daher nur in sehr geringem Umfang möglich und bedürfen einer besonderen gesetzlichen Regelung. Die in § 219 ZPO normierten Ausnahmen sind daher, soweit nicht sondergesetzliche Regelungen bestehen, wie durch das Datenschutzgesetz oder bei der Inkognitoadoption, als taxative Aufzählung zu verstehen.« Einordnung: Die Ausnahmen des Abs 1 sind, soweit nicht Sondergesetze bestehen, taxativ; die generelle Verweigerung der für die Rechtsdurchsetzung unerlässlichen Akteneinsicht ist unzulässig (Art 6 MRK); modelliert in `einsichtParteien`.
* § 219, OGH **RS0079198** (`ECLI:AT:OGH0002:1995:RS0079198`, 4Ob553/95; 9Ob237/98p; 7Ob48/03i; 1Ob97/06f; 2025-04-29): »Einem Dritten kann Einsichtnahme und Abschriftnahme von Prozessakten gestattet werden, wenn er ein rechtliches Interesse glaubhaft macht, wobei ein allgemeines öffentliches Interesse an Information sowie ein reines Informationsbedürfnis des Einsichtbegehrenden selbst nicht ausreicht. Das rechtliche Interesse muss ein in der Rechtsordnung gegründetes und von ihr gebilligtes Interesse sein, das über das bloß wirtschaftliche Interesse oder über Interessen der Information, der Pietät, des Anstands oder der Ethik hinausreicht.« Einordnung: Dritten kann bei glaubhaft gemachtem rechtlichem Interesse Einsicht gestattet werden; ein allgemeines öffentliches Interesse und ein reines Informationsbedürfnis genügen nicht; modelliert in `genuegtAlsRechtlichesInteresse`.
* § 219, OGH **RS0037263** (`ECLI:AT:OGH0002:1993:RS0037263`, 8Ob511/93; 4Ob553/95; 4Ob125/97d; 1N508/01; 2025-04-29): »Das rechtliche Interesse an der Akteneinsicht muss konkret gegeben sein. Die Einsichtnahme und Abschriftnahme muss Bedeutung für die rechtlichen Verhältnisse des Dritten haben und die Kenntnis des betreffenden Akteninhaltes muss sich auf die privatrechtlichen oder öffentlich - rechtlichen Verhältnisse des Dritten günstig auswirken, sei es auch nur dadurch, dass er instandgesetzt wird, die Beweislage für sich günstiger zu gestalten. Das rechtliche Interesse kann unter den beschriebenen Voraussetzungen allerdings nur dann anerkannt werden, wenn der Dritte aus dem Akt etwas erfahren will, was er nicht weiß, aber zur Wahrung seiner Interessen wissen muss.« Einordnung: Das rechtliche Interesse muss konkret gegeben sein und die rechtlichen Verhältnisse des Dritten betreffen; stützt `genuegtAlsRechtlichesInteresse` (das Modell rechnet den Einzelfall nicht).
* § 219, OGH **RS0134738** (`ECLI:AT:OGH0002:2024:RS0134738`, 3Ob221/23f; 2024-01-31): »Ein Beschluss über Gewährung oder Nichtgewährung auf Akteneinsicht bzw Aktenkopie ist ein sonstiger Beschluss, weil es sich um keinen verfahrensleitenden Beschluss handelt und damit nicht über den Verfahrensgegenstand entschieden wird. Er ist sohin abgesondert anfechtbar und nicht zweiseitig.« Einordnung: Der Beschluss über die Gewährung oder Nichtgewährung der Akteneinsicht ist ein sonstiger Beschluss, abgesondert anfechtbar und nicht zweiseitig; modelliert in `beschlussAbgesondertAnfechtbar`.
* § 219, gelesen, nicht verwertet: RS0128538 (Schutzzweck der Einsichtsbestimmungen, Schadenersatz), RS0129809 (Kartellverfahren, Art 101 AEUV, Effektivitätsgrundsatz), RW0001072 (Bücher des Schuldners im Insolvenzverfahren), RS0005803 (Außerstreitverfahren: sinngemäße Anwendung), RS0134673 (Handakt des Gerichtskommissärs), RS0129940 (Datenschutz bei Akteneinsicht nach § 219) betreffen andere Verfahrensarten oder Fragen des Datenschutzes und der Haftung, nicht die Voraussetzungen der Einsicht nach § 219; nicht modelliert.

## Spannungen

**Wortlautfragen:**

* **„Soweit nicht … überwiegende berechtigte Interessen … entgegenstehen“ (Abs 2 Satz 1):** Beide Interessen sind Wertungen; das Modell führt sie in einer Eingabe entgegenstehende Interessen (Wertung). Ob die Abwägung auch ohne Zustimmung beider Parteien gilt, sagt Satz 2 mit „überdies“ nur mittelbar; das Modell wendet sie auch dort an (`einsichtDritte`).
* **„Beide Parteien“ (Abs 2 Satz 1):** Bei mehr als zwei Parteien (Streitgenossenschaft) sagt der Wortlaut nicht, ob alle zustimmen müssen; das Modell führt die Eingabe „Zustimmung beider Parteien“ als Tatsache.
* **„Nur insoweit“ (Abs 2 Satz 2):** Das Modell liest es als notwendige Voraussetzung des rechtlichen Interesses (`befugnis`: ohne glaubhaftes Interesse ausgeschlossen); Rechtssatz RS0079198 nennt die Kriterien des Interesses.
* **Verhältnis der Ausnahmen zu den Sondergesetzen (Abs 1):** Die Ausnahmen sind nach OGH RS0110043 taxativ, soweit nicht Sondergesetze bestehen; das Modell führt die Eingabe sondergesetzliche Beschränkung (Tatsache).

## Befunde

* **Bezugnahme und Abschrift (`bezugnahme_beispiele`, `abschrift_beispiele`):** Die Bezugnahme auf zugestellte Schriftstücke ist stets möglich; das Abschriftrecht gegen den Gegner besteht, wenn die Schriftstücke verloren sind und sich kein Exemplar bei Gericht befindet.
* **Einsicht der Parteien (`einsicht_beispiele`, `einsicht_sondergesetz_nie`):** Die Parteien können jedes Aktenstück einsehen, ausgenommen die vier Gruppen des Abs 1; ein Sondergesetz kann es weiter beschränken (OGH RS0110043).
* **Einsicht Dritter (`dritte_beispiele`, `dritte_ohne_interesse_nie`, `dritte_monoton_interessen`, `dritte_monoton_interesse`, `interesse_beispiele`):** Mit Zustimmung beider Parteien, soweit keine überwiegenden Interessen entgegenstehen; ohne Zustimmung außerdem nur bei glaubhaftem rechtlichem Interesse; ein reines Informationsbedürfnis genügt nicht (OGH RS0079198).
* **Wissenschaft und Statistik (`wissenschaft_beispiele`):** Bewilligung nur auf Ersuchen des Leiters einer anerkannten Einrichtung zur nicht personenbezogenen Auswertung; die Daten dürfen nicht für andere Zwecke verwendet werden.
* **Rechtsmittel (`beschluss_beispiele`):** Der Beschluss über die Akteneinsicht ist abgesondert anfechtbar (OGH RS0134738).

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `VerhandlungsSchluss193`: `Ausgang.nichtGeregelt`; „kann … soweit“ ist eine notwendige Bedingung der Befugnis (`befugnis`).
* Das Interesse nach der Rechtsprechung (RS0079198) ist die Eingabe `Interesse`; wie es im Einzelfall festzustellen ist, rechnet das Modell nicht.

## Mutationstest

`tools/mutiere.py`: 20 Mutanten, 20 gültig, 19 getötet, 1 überlebt, 0 ungültig. Sätze ohne brechenden Mutanten (1 von 11): `interesse_beispiele` (beide Handmutanten von `genuegtAlsRechtlichesInteresse` brechen ihn; das Werkzeug erzeugt für diese Definition keinen gültigen Mutanten). Der Überlebende vertauscht in `einsichtDritte` die Argumente von `Wertung.und`; `und` ist symmetrisch, der Mutant gleichwertig. Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert p219/abs2/satz3: Anmerkung über die Aufhebung des Absatzes 3 durch BGBl. I Nr. 61/2022; keine Rechtsvorschrift mit prüfbarem Inhalt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 218, 219 ZPO, OGH RS0110043, RS0079198, RS0134738 | `einsicht_beispiele`, `dritte_ohne_interesse_nie`, `interesse_beispiele`

namespace AustrianLawLean.ZPO.Akten218

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)

/-! ## Schriftstücke des Gegners (§ 218) -/

/-- Kann die Partei auf die ihr auf Veranlassung des Gegners zugestellten Schriftstücke Bezug nehmen? Ja (`besteht`) für zugestellte Schriftstücke des Gegners; sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p218/t1/satz1 -/
def bezugnahme (aufVeranlassungDesGegnersZugestellt : Bool) : Ausgang :=
  if aufVeranlassungDesGegnersZugestellt then .besteht else .nichtGeregelt

/-- Kann die Partei vom Gegner verlangen, auf ihre Kosten Abschriften zu nehmen? Ja (`besteht`), wenn die Schriftstücke in Verlust geraten sind und sich kein Exemplar bei Gericht befindet; sonst regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p218/t1/satz2 -/
def abschriftVomGegner (inVerlustGeraten keinExemplarBeiGericht : Bool) : Ausgang :=
  if inVerlustGeraten && keinExemplarBeiGericht then .besteht else .nichtGeregelt

/-! ## Einsicht der Parteien (§ 219 Abs 1) -/

/-- Die Aktenstücke, die Abs 1 unterscheidet. -/
inductive Aktenstueck where
  | entwurfUrteilOderBeschluss
  | protokollBeratungOderAbstimmung
  | disziplinarverfuegung
  | ausdruecklichEntzogen
  | sonstiges
  deriving DecidableEq, Repr

/-- Können die Parteien in das Aktenstück Einsicht nehmen und Abschriften (Kopien) und Auszüge (Ausdrucke) auf ihre Kosten erhalten? Ja (`besteht`) für sämtliche Aktenstücke ihrer Rechtssache (`sonstiges`), mit Ausnahme der Entwürfe zu Urteilen und Beschlüssen, der Protokolle über Beratungen und Abstimmungen,
    der Schriftstücke mit Disziplinarverfügungen und der kraft ausdrücklicher Anordnung entzogenen Aktenstücke (`ausgeschlossen`). Die Ausnahmen sind taxativ, soweit nicht ein Sondergesetz beschränkt (OGH RS0110043; Eingabe `sondergesetzlicheBeschraenkung`: dann `ausgeschlossen`).
    * @key p219/abs1 -/
def einsichtParteien (a : Aktenstueck) (sondergesetzlicheBeschraenkung : Bool) : Ausgang :=
  if sondergesetzlicheBeschraenkung then .ausgeschlossen
  else match a with
    | .sonstiges => .besteht
    | _ => .ausgeschlossen

/-! ## Einsicht Dritter (§ 219 Abs 2) -/

/-- Das Interesse eines Dritten an der Akteneinsicht nach der Rechtsprechung. -/
inductive Interesse where
  /-- Ein in der Rechtsordnung gegründetes, von ihr gebilligtes, konkretes Interesse, das die rechtlichen Verhältnisse des Dritten betrifft. -/
  | rechtlichGegruendet
  /-- Ein bloß wirtschaftliches Interesse. -/
  | blossWirtschaftlich
  /-- Ein allgemeines öffentliches Interesse an Information. -/
  | allgemeinOeffentlich
  /-- Ein reines Informationsbedürfnis des Einsichtbegehrenden. -/
  | reinesInformationsbeduerfnis
  /-- Pietät, Anstand oder Ethik. -/
  | pietaetAnstandEthik
  deriving DecidableEq, Repr

/-- Genügt das Interesse als rechtliches Interesse? Das rechtlich gegründete ja (`besteht`), alle anderen nicht (`ausgeschlossen`; OGH RS0079198, RS0037263: ein allgemeines öffentliches Interesse und ein reines Informationsbedürfnis reichen nicht, ebenso wenig bloß wirtschaftliche, Pietäts-, Anstands- oder ethische Interessen).
    * @key p219/abs2/satz2 -/
def genuegtAlsRechtlichesInteresse : Interesse → Ausgang
  | .rechtlichGegruendet => .besteht
  | _ => .ausgeschlossen

/-- Kann ein Dritter einsehen und Abschriften erhalten? Mit Zustimmung beider Parteien, soweit nicht überwiegende berechtigte Interessen eines anderen oder überwiegende öffentliche Interessen im Sinn des Art 23 Abs 1 DSGVO entgegenstehen (Wertung `entgegenstehendeInteressen`);
    ohne Zustimmung überdies nur, wenn er ein rechtliches Interesse glaubhaft macht (Wertung `rechtlichesInteresseGlaubhaft`). Befugnis (`besteht`), wenn alle Voraussetzungen erfüllt sind; fehlt eine feststehend, ausgeschlossen (feststehend vor offen).
    * @key p219/abs2/satz1
    * @key p219/abs2/satz2 -/
def einsichtDritte (zustimmungBeiderParteien : Bool) (entgegenstehendeInteressen rechtlichesInteresseGlaubhaft : Wertung) : Ausgang :=
  if zustimmungBeiderParteien then befugnis (Wertung.nicht entgegenstehendeInteressen)
  else befugnis (Wertung.und rechtlichesInteresseGlaubhaft (Wertung.nicht entgegenstehendeInteressen))

/-- Ist der Beschluss über die Gewährung oder Nichtgewährung der Akteneinsicht abgesondert anfechtbar? Ja (`besteht`; OGH RS0134738); für andere Beschlüsse regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p219/abs2/satz1 -/
def beschlussAbgesondertAnfechtbar (istBeschlussUeberAkteneinsicht : Bool) : Ausgang :=
  if istBeschlussUeberAkteneinsicht then .besteht else .nichtGeregelt

/-! ## Wissenschaft und Statistik (§ 219 Abs 4) -/

/-- Kann die Einsicht und Datenübermittlung zur nicht personenbezogenen Auswertung bewilligt werden? Befugnis (`besteht`) des Bundesministeriums für Justiz und der Vorsteher der Gerichte auf Ersuchen des Leiters einer anerkannten wissenschaftlichen Einrichtung, wenn die Auswertung nicht personenbezogen ist
    und im öffentlichen Interesse liegt (Statistik, wissenschaftliche Arbeiten, vergleichbare Untersuchungen); sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p219/abs4/satz1 -/
def wissenschaftlicheBewilligung (ersuchtVomLeiterAnerkannterEinrichtung nichtPersonenbezogen imOeffentlichenInteresse : Bool) : Ausgang :=
  if ersuchtVomLeiterAnerkannterEinrichtung && nichtPersonenbezogen && imOeffentlichenInteresse then .besteht else .nichtGeregelt

/-- Dürfen die so erlangten Daten für andere Zwecke verwendet werden? Nein (`ausgeschlossen`); für den bewilligten Zweck regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p219/abs4/satz2 -/
def datenverwendung (andererZweck : Bool) : Ausgang :=
  if andererZweck then .ausgeschlossen else .nichtGeregelt

/-! ## Sätze -/

theorem bezugnahme_beispiele :
    bezugnahme true = .besteht ∧ bezugnahme false = .nichtGeregelt := by
  decide

theorem abschrift_beispiele :
    abschriftVomGegner true true = .besteht ∧ abschriftVomGegner true false = .nichtGeregelt ∧
    abschriftVomGegner false true = .nichtGeregelt := by
  decide

theorem einsicht_beispiele :
    einsichtParteien .sonstiges false = .besteht ∧ einsichtParteien .entwurfUrteilOderBeschluss false = .ausgeschlossen ∧
    einsichtParteien .protokollBeratungOderAbstimmung false = .ausgeschlossen ∧ einsichtParteien .disziplinarverfuegung false = .ausgeschlossen ∧
    einsichtParteien .ausdruecklichEntzogen false = .ausgeschlossen := by
  decide

/-- Ein Sondergesetz kann die Einsicht weiter beschränken (OGH RS0110043); dann gibt es sie für kein Aktenstück. -/
theorem einsicht_sondergesetz_nie (a : Aktenstueck) : einsichtParteien a true = .ausgeschlossen := by
  simp [einsichtParteien]

theorem interesse_beispiele :
    genuegtAlsRechtlichesInteresse .rechtlichGegruendet = .besteht ∧ genuegtAlsRechtlichesInteresse .blossWirtschaftlich = .ausgeschlossen ∧
    genuegtAlsRechtlichesInteresse .allgemeinOeffentlich = .ausgeschlossen ∧ genuegtAlsRechtlichesInteresse .reinesInformationsbeduerfnis = .ausgeschlossen ∧
    genuegtAlsRechtlichesInteresse .pietaetAnstandEthik = .ausgeschlossen := by
  decide

theorem dritte_beispiele :
    einsichtDritte true .nein .nein = .besteht ∧ einsichtDritte true .ja .ja = .ausgeschlossen ∧ einsichtDritte true .offen .ja = .offen ∧
    einsichtDritte false .nein .ja = .besteht ∧ einsichtDritte false .nein .nein = .ausgeschlossen ∧ einsichtDritte false .ja .ja = .ausgeschlossen ∧
    einsichtDritte false .nein .offen = .offen ∧ einsichtDritte false .offen .nein = .ausgeschlossen := by
  decide

/-- Ohne Zustimmung beider Parteien und ohne glaubhaftes rechtliches Interesse besteht die Einsicht nie, welche Interessen auch entgegenstehen. -/
theorem dritte_ohne_interesse_nie (e : Wertung) : einsichtDritte false e .nein = .ausgeschlossen := by
  cases e <;> decide

theorem dritte_monoton_interessen (z : Bool) (r : Wertung) : Monoton (fun e => einsichtDritte z e r) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases z <;> cases r <;> (try cases y) <;>
    simp [einsichtDritte, befugnis, Wertung.und, Wertung.nicht]

theorem dritte_monoton_interesse (z : Bool) (e : Wertung) : Monoton (fun r => einsichtDritte z e r) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases z <;> cases e <;> (try cases y) <;>
    simp [einsichtDritte, befugnis, Wertung.und, Wertung.nicht]

theorem wissenschaft_beispiele :
    wissenschaftlicheBewilligung true true true = .besteht ∧ wissenschaftlicheBewilligung false true true = .nichtGeregelt ∧
    wissenschaftlicheBewilligung true false true = .nichtGeregelt ∧ wissenschaftlicheBewilligung true true false = .nichtGeregelt ∧
    datenverwendung true = .ausgeschlossen ∧ datenverwendung false = .nichtGeregelt := by
  decide

theorem beschluss_beispiele :
    beschlussAbgesondertAnfechtbar true = .besteht ∧ beschlussAbgesondertAnfechtbar false = .nichtGeregelt := by
  decide

end AustrianLawLean.ZPO.Akten218
