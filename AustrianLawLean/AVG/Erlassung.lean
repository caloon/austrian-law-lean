import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen


/-!
# Erlassung des Bescheids: Ermittlungsverfahren, Vorstellung, Spruch (§§ 56 bis 59 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 56 (`NOR40280799`), § 57 (`NOR40280800`), § 57a (`NOR40280805`), § 57b (`NOR40280806`), § 58a (`NOR40205610`), § 59 (`NOR12066814`).

Zitate:
* **§ 56 AVG:**
  * § 56: „Der Erlassung eines Bescheides hat, wenn es sich nicht um eine Ladung (§ 19) oder einen Bescheid nach § 57 oder § 57a handelt, die Feststellung des maßgebenden Sachverhaltes, soweit er nicht von vornherein klar gegeben ist, nach den §§ 37 und 39 voranzugehen.“
* **§ 57 AVG:**
  * § 57 Abs 1: „Wenn es sich um die Vorschreibung von Geldleistungen nach einem gesetzlich, statutarisch oder tarifmäßig feststehenden Maßstab oder bei Gefahr im Verzug um unaufschiebbare Maßnahmen handelt, ist die Behörde berechtigt, einen Bescheid auch ohne vorausgegangenes Ermittlungsverfahren zu erlassen.“
  * § 57 Abs 2 Satz 1: „Gegen einen nach Abs. 1 erlassenen Bescheid kann bei der Behörde, die den Bescheid erlassen hat, binnen zwei Wochen Vorstellung erhoben werden, soweit es sich nicht um einen Bescheid gemäß § 18a handelt.“
  * § 57 Abs 2 Satz 2: „Die Vorstellung hat nur dann aufschiebende Wirkung, wenn sie gegen die Vorschreibung einer Geldleistung gerichtet ist.“
  * § 57 Abs 3 Satz 1: „Die Behörde hat binnen zwei Wochen nach Einlangen der Vorstellung das Ermittlungsverfahren einzuleiten, widrigenfalls der angefochtene Bescheid von Gesetzes wegen außer Kraft tritt.“
  * § 57 Abs 3 Satz 2: „Auf Verlangen der Partei ist das Außerkrafttreten des Bescheides schriftlich zu bestätigen.“
* **§ 57a AVG:**
  * § 57a Abs 1 Satz 1: „Wenn“
  * § 57a Abs 1 Z 1: „die Verwaltungsvorschriften bestimmen, dass ein Verfahren ohne Antrag eingeleitet werden kann,“
  * § 57a Abs 1 Z 2: „das Verfahren nur mit einer Partei zu führen ist und“
  * § 57a Abs 1 Z 3: „die Behörde automationsunterstützt Kenntnis von sämtlichen Umständen erlangen kann, die den Rechtsanspruch der Partei betreffen,“
  * § 57a Abs 1 Schlussteil: „ist die Behörde berechtigt, einen Bescheid auch ohne vorausgegangenes Ermittlungsverfahren zu erlassen.“
  * § 57a Abs 2 Satz 1: „Gegen einen gemäß Abs. 1 erlassenen Bescheid kann bei der Behörde, die den Bescheid erlassen hat, binnen zwei Wochen Vorstellung erhoben werden.“
  * § 57a Abs 2 Satz 2: „Der angefochtene Bescheid tritt durch die Vorstellung außer Kraft.“
  * § 57a Abs 2 Satz 3: „Auf die Erlassung eines neuen Bescheides sind Abs. 1 und, wenn es sich beim angefochtenen Bescheid um einen Bescheid gemäß § 18a handelt, § 18a nicht anzuwenden.“
  * § 57a Abs 3: „Die Behörde hat jene Sachen, in denen sie in ihrem Wirkungsbereich gemäß Abs. 1 Bescheide ohne vorausgegangenes Ermittlungsverfahren erlässt, im Internet unter der Adresse der Behörde bekanntzumachen.“
* **§ 57b AVG:**
  * § 57b Satz 1: „Soweit es sich nicht um einen Bescheid gemäß § 57a handelt, kann gegen einen Bescheid gemäß § 18a bei der Behörde, die den Bescheid erlassen hat, binnen zwei Wochen Vorstellung erhoben werden.“
  * § 57b Satz 2: „Der angefochtene Bescheid tritt durch die Vorstellung außer Kraft.“
  * § 57b Satz 3: „Auf die Erlassung eines neuen Bescheides sind die §§ 18a und 57 nicht anzuwenden.“
* **§ 58a AVG:**
  * § 58a Satz 1: „In verbundenen Verfahren (§ 39 Abs. 2b) hat die Behörde über die nach den Verwaltungsvorschriften erforderlichen Bewilligungen oder Genehmigungen in einem Bescheid zu entscheiden.“
  * § 58a Satz 2: „Der Spruch des Bescheides ist nach den jeweils angewendeten Verwaltungsvorschriften in Spruchpunkte zu gliedern.“
  * § 58a Satz 3: „Die Behörde kann über einzelne oder mehrere Bewilligungen oder Genehmigungen gesondert absprechen, wenn dies zweckmäßig erscheint.“
* **§ 59 AVG:**
  * § 59 Abs 1 Satz 1: „Der Spruch hat die in Verhandlung stehende Angelegenheit und alle die Hauptfrage betreffenden Parteianträge, ferner die allfällige Kostenfrage in möglichst gedrängter, deutlicher Fassung und unter Anführung der angewendeten Gesetzesbestimmungen, und zwar in der Regel zur Gänze, zu erledigen.“
  * § 59 Abs 1 Satz 2: „Mit Erledigung des verfahrenseinleitenden Antrages gelten Einwendungen als miterledigt.“
  * § 59 Abs 1 Satz 3: „Läßt der Gegenstand der Verhandlung eine Trennung nach mehreren Punkten zu, so kann, wenn dies zweckmäßig erscheint, über jeden dieser Punkte, sobald er spruchreif ist, gesondert abgesprochen werden.“
  * § 59 Abs 2: „Wird die Verbindlichkeit zu einer Leistung oder zur Herstellung eines bestimmten Zustandes ausgesprochen, so ist im Spruch zugleich auch eine angemessene Frist zur Ausführung der Leistung oder Herstellung zu bestimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, jeweils die ersten 10 Treffer: § 56 (30 Treffer, nur die ersten 10 gelesen), § 57 (2), § 57a (0), § 57b (0), § 58a (0), § 59 (6). Nicht abgefragt: VwGH und VfGH (die für das AVG wichtigeren Rechtssätze fehlen daher; § 57a, § 57b und § 58a sind jüngere Bestimmungen ohne Treffer). Gelesen und behalten, was zur Modellierung beiträgt; die übrigen Rechtssätze (Schutzvorschriften, Prüfungsergebnisse als Gutachten, Bindung der Gerichte an Bescheide, faktische Amtshandlungen, Zustellzeitpunkt, Auskünfte, Vertretungskosten, § 1112 ABGB) wurden gestrichen, weil sie zur Erlassung und zum Spruch nichts beitragen.
* § 56, OGH **RS0049709** (`ECLI:AT:OGH0002:1987:RS0049709`, 9ObA99/87; 1Ob6/92; 1Ob12/94; 1Ob29/94; 9ObA199/02h; 2002-12-04): »Der Bescheidcharakter einer Erledigung ist nicht davon abhängig, ob sie die Bezeichnung als Bescheid, eine Begründung oder Rechtsmittelbelehrung enthält. Es genügt, daß über eine Verwaltungssache in einer der Rechtskraft fähigen Weise entschieden wurde. VwGH vom 23.04.1968, Zl 1260/67; Veröff: ÖA 1968,131«
* § 59, OGH **RS0049500** (`ECLI:AT:OGH0002:1988:RS0049500`, 4Ob599/88; 1988-12-13): »Ein Bescheid entspricht dem Gesetz (§ 59 Abs 1 AVG) nur dann, wenn er so bestimmt gefaßt ist, daß er im Wege der Vollstreckung zwangsweise durchgesetzt werden kann. Nur die im Spruch angeordnete Rechtsfolge ist gegebenenfalls vollstreckbar; sie muß daher entsprechend bestimmt sein. Eine allgemeine Verweisung auf die Verhandlungsschrift genügt nicht.«
* § 59, OGH **RS0021230** (`ECLI:AT:OGH0002:1982:RS0021230`, 6Ob781/82; 6Ob782/82; 6Ob783/82; 6Ob797/82; 1982-10-21): »Die Unterlassung der Setzung einer Frist gemäß § 59 Abs 2 AVG bedeutet, daß die Verpflichtung mit dem Zeitpunkt der Rechtskraft des Bescheides vollstreckbar wird. Die gesetzte Frist schiebt also nur die Vollstreckbarkeit hinaus. An der im Bescheid ausgesprochenen Verpflichtung zum Abbruch des Gebäudes ändert die zur Durchführung gesetzte Frist nichts. Diese Verpflichtung ist daher in einem solchen Fall mit Eintritt der Rechtskraft des Bescheides gegeben.«
* § 59, OGH **RS0118163** (`ECLI:AT:OGH0002:2003:RS0118163`, 8ObS12/03b; 2003-10-16): »§ 7 Abs 2 zweiter Satz IESG ist als lex specialis zu § 59 Abs 1 zweiter Satz AVG zu verstehen. Daher muss die Beklagte in jenem Umfang, in welchem sie dem Antrag auf IAG nicht entspricht, jedenfalls einen abweislichen Bescheid erlassen. Im Zweifel ist bei Erlassung eines Bescheides, der weder im Spruch noch in der Begründung auf Abweisungsgründe hinsichtlich nicht bestehender Ansprüche eingeht, davon auszugehen, dass nur ein Zuerkennungsbescheid erlassen wurde. Die Teilanerkennung von IAG inkludiert nicht die Abweisung des begehrten Restbetrags.«

Die Rechtssätze zu § 59 stützen `leistungsfrist_ohne_frist_vollstreckbar` (Abs 2, RS0021230). RS0049500 verlangt einen im Spruch bestimmten, vollstreckbaren Inhalt; das Modell prüft diese Bestimmtheit nicht (siehe „Nicht modelliert“). RS0118163 ist ausdrücklich zu § 7 Abs 2 IESG als Sonderregel gebaut und wird nicht verallgemeinert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 57 Abs 2 Satz 1 sagt nicht, wann die Frist von zwei Wochen für die Vorstellung beginnt (anders als § 63 Abs 5 Satz 2 für die Berufung, der die Zustellung nennt). Das Modell nimmt den Tag der Zustellung als Ereignis (`vorstellungsfristEnde`, Parameter `ereignis`); das ist eine Annahme, keine Aussage des Textes.
* § 57 Abs 2 Satz 2 sagt „nur dann“; dass die Vorstellung gegen die Vorschreibung einer Geldleistung stets aufschiebende Wirkung hat, folgt daraus streng genommen nicht. Das Modell liest es so (`wirkung`, Zweig `aufschiebend`).
* § 57a Abs 2 Satz 2 und § 57b Satz 2 lassen den Bescheid „durch die Vorstellung“ außer Kraft treten, ohne ausdrücklich die Rechtzeitigkeit der Vorstellung zu nennen. Für die verspätete Vorstellung sagt der Text nichts; das Modell liefert dafür `nichtGeregelt`, nicht „keine Wirkung“.
* § 57 Abs 3 Satz 1 sagt nicht, ob eine Einleitung des Ermittlungsverfahrens vor dem Einlangen der Vorstellung zählt; das Modell zählt jede Einleitung bis zum Ende der Frist.
* § 59 Abs 1 Satz 1 verlangt, die Hauptfrage betreffenden Anträge „in der Regel zur Gänze“ zu erledigen; was die Ausnahme außer der Trennung nach Satz 3 ist, sagt der Text nicht. Das Modell kennt nur die Trennung (`spruch`).

## Befunde

* **§ 56 AVG (`ermittlung_ausnahmen_schlagen_offen`, `ermittlung_klar_gegeben_dreiwertig`):** Bei einer Ladung und bei Bescheiden nach § 57 und § 57a geht dem Bescheid kein Ermittlungsverfahren voraus; das steht fest, auch wenn die Frage, ob der Sachverhalt klar ist, offen bleibt. Bei sonstigen Bescheiden hängt es allein an der Wertung „von vornherein klar gegeben“ (`ermittlung_monoton`).
* **§ 57 Abs 1 (`berechtigt_geld_schlaegt_offen`, `berechtigt_beispiele`):** Die Vorschreibung einer Geldleistung nach feststehendem Maßstab genügt allein; ohne sie müssen Gefahr im Verzug und Unaufschiebbarkeit beide vorliegen (`berechtigt_mono`).
* **Drei Wege zur Vorstellung (`vorstellungsgrundlage_beispiele`, `vorstellungsgrundlage_57a_vor_18a`):** Ein Bescheid, der zugleich nach § 18a und § 57a erlassen wurde, folgt § 57a Abs 2; ein reiner § 18a-Bescheid folgt § 57b; ein reiner Bescheid nach § 57 Abs 1 folgt § 57 Abs 2.
* **Frist und Außerkrafttreten (`vorstellungsfrist_grenzen`, `ausgang57_grenzen`, `ausgang57_ausserkraft_genau_nach_ende`):** Beide Fristen sind Zwei-Wochen-Fristen nach § 32 Abs 2 AVG samt Verschiebung nach § 33 Abs 2; Grenztage sind beidseitig geprüft. Nach § 57 Abs 3 tritt der Bescheid mit Ablauf des letzten Fristtags außer Kraft, wenn nicht eingeleitet wurde; die Bestätigung ist nur auf Verlangen geschuldet (`bestaetigung_nur_bei_ausserkrafttreten`).
* **Neuer Bescheid (`neuer_bescheid_57b_nennt_57_nicht_57a`):** § 57b Satz 3 schließt §§ 18a und 57 aus, nicht § 57a; § 57a Abs 2 Satz 3 schließt § 57a Abs 1 aus und § 18a nur, wenn der angefochtene Bescheid ein § 18a-Bescheid war.
* **Spruch (`spruch_alles_erledigt`, `spruch_teilspruch_dreiwertig`, `leistungsfrist_ohne_frist_vollstreckbar`):** Offene Hauptfragen sind nur im Teilspruch nach Satz 3 zulässig; ohne Frist ist die Leistungsverpflichtung mit der Rechtskraft vollstreckbar (RS0021230), mit Frist erst nach ihr.

**Annahmen:**
* Alle Fristen laufen in ganzen Tagen (`AVG.Fristen`); die Vorstellung wird nach § 33 Abs 3 Z 1 AVG durch Übergabe an den Zustelldienst rechtzeitig erhoben (`rechtzeitigMitPostlauf`), die Frist beginnt am Tag der Zustellung (siehe Spannungen).
* Ein Bescheid ist entweder nach § 57 oder nach § 57a erlassen; für beides zugleich zieht das Modell § 57a vor.
* Die Frist nach § 59 Abs 2 zählt in Tagen; andere Einheiten kennt das Modell nicht.
* Was „Gefahr im Verzug“, „unaufschiebbar“, „von vornherein klar gegeben“, „zweckmäßig“ und „angemessen“ ist, sind Wertungen mit der Voreinstellung offen; die Entscheidung nennt der Aufrufer dort, wo der Leser das Ergebnis liest.

## Nicht modelliert

* @nicht-modelliert p57a/abs3: Organisationspflicht der Behörde, die Sachen im Internet bekanntzumachen; die Internetadresse und der Inhalt der Bekanntmachung sind keine Rechenregel, nur zitiert.
* Die Feststellung des Sachverhalts nach §§ 37 und 39 AVG im Einzelnen (Inhalt, Umfang), der Begriff des Bescheides und die Bescheidform (§ 58), der Inhalt des Spruchs im Einzelnen (Bestimmtheit, vollstreckbarer Inhalt, RS0049500), die Kostenfrage im Spruch (§ 74 ff), die Behandlung von Einwendungen im Einzelnen, Verbindung und Trennung von Verfahren über die Wertungen hinaus (§ 39 Abs 2b).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56, 57, 57a, 57b, 58a, 59 AVG (Erledigung, Bescheidarten, Vorstellung, Wirkung, Vollstreckbarkeit) | `ermittlung_ausnahmen_schlagen_offen`, `ermittlung_klar_gegeben_dreiwertig`, `ermittlung_monoton`

namespace AustrianLawLean.AVG.Erlassung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.AVG.Fristen

/-! ## § 56 AVG: Ermittlungsverfahren vor dem Bescheid -/

/-- Die Art der Erledigung, soweit § 56 sie unterscheidet: Ladung (§ 19), Bescheid nach § 57 oder § 57a, sonstiger Bescheid. -/
inductive Erledigung where
  /-- Eine Ladung (§ 19). -/
  | ladung
  /-- Ein Bescheid nach § 57 (ohne vorausgegangenes Ermittlungsverfahren). -/
  | bescheid57
  /-- Ein Bescheid nach § 57a (ohne vorausgegangenes Ermittlungsverfahren). -/
  | bescheid57a
  /-- Jeder andere Bescheid. -/
  | sonstigerBescheid
  deriving DecidableEq, Repr

/-- Ob nach § 56 AVG eine Feststellung des Sachverhalts vorangehen muss. -/
inductive Ermittlung where
  /-- Die Feststellung nach §§ 37 und 39 hat voranzugehen. -/
  | vorangehen
  /-- § 56 verlangt sie nicht (Ausnahme oder Sachverhalt von vornherein klar). -/
  | nichtErforderlich
  /-- Hängt an der offenen Wertung „von vornherein klar gegeben“. -/
  | offen
  deriving DecidableEq, Repr

/-- `Ermittlung` als flacher Ergebnistyp: nur `offen` ist offen. -/
instance : Verfeinerbar Ermittlung := Verfeinerbar.flach Ermittlung.offen

/-- § 56 AVG: Der Erlassung eines Bescheides hat, wenn es sich nicht um eine Ladung oder einen Bescheid nach § 57 oder § 57a handelt, die
    Feststellung des maßgebenden Sachverhaltes, soweit er nicht von vornherein klar gegeben ist, voranzugehen. Die drei Ausnahmen stehen
    fest (`nichtErforderlich`), auch wenn die Wertung offen ist; bei sonstigen Bescheiden entscheidet allein die Wertung `klarGegeben`.
    @key p56/t1 -/
def ermittlung (e : Erledigung) (klarGegeben : Wertung) : Ermittlung :=
  match e, klarGegeben with
  | .sonstigerBescheid, .nein => .vorangehen
  | .sonstigerBescheid, .offen => .offen
  | _, _ => .nichtErforderlich

/-- **Satz (feststehend schlägt offen):** Bei einer Ladung und bei Bescheiden nach § 57 und § 57a verlangt § 56 keine Feststellung,
    gleichgültig, wie die Wertung „klar gegeben“ ausfällt. -/
theorem ermittlung_ausnahmen_schlagen_offen (w : Wertung) :
    ermittlung .ladung w = .nichtErforderlich ∧ ermittlung .bescheid57 w = .nichtErforderlich ∧
    ermittlung .bescheid57a w = .nichtErforderlich := by
  cases w <;> exact ⟨rfl, rfl, rfl⟩

/-- **Satz (alle drei Ausgänge beim sonstigen Bescheid):** Klar gegeben: nicht erforderlich; nicht klar: die Feststellung geht voran;
    offen: offen. -/
theorem ermittlung_klar_gegeben_dreiwertig :
    ermittlung .sonstigerBescheid .ja = .nichtErforderlich ∧ ermittlung .sonstigerBescheid .nein = .vorangehen ∧
    ermittlung .sonstigerBescheid .offen = .offen := ⟨rfl, rfl, rfl⟩

/-- **Satz (Monotonie):** Wird die Wertung „klar gegeben“ entschieden, verfeinert sich die Aussage; Entschiedenes bleibt. -/
theorem ermittlung_monoton (e : Erledigung) : Monoton (fun w : Wertung => ermittlung e w) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show ermittlung e a = .offen ∨ ermittlung e a = ermittlung e a'
  rcases h' with rfl | rfl
  · cases e <;> cases a' <;> simp [ermittlung]
  · exact Or.inr rfl

/-! ## § 57 Abs 1 und § 57a Abs 1 AVG: Bescheid ohne Ermittlungsverfahren -/

/-- § 57 Abs 1 AVG: Die Behörde ist berechtigt, einen Bescheid ohne vorausgegangenes Ermittlungsverfahren zu erlassen, wenn es sich um die
    Vorschreibung von Geldleistungen nach einem feststehenden Maßstab handelt (`geldNachMassstab`) oder bei Gefahr im Verzug um
    unaufschiebbare Maßnahmen. `ja`: berechtigt; `nein`: nach dieser Bestimmung nicht berechtigt (es bleibt bei § 56); `offen`: offen.
    @key p57/abs1 -/
def berechtigt57 (geldNachMassstab gefahrImVerzug unaufschiebbar : Wertung) : Wertung :=
  Wertung.oder geldNachMassstab (Wertung.und gefahrImVerzug unaufschiebbar)

/-- **Satz (feststehend schlägt offen):** Steht die Geldleistung nach feststehendem Maßstab fest, ist die Behörde berechtigt, auch wenn
    Gefahr im Verzug und Unaufschiebbarkeit offen sind. -/
theorem berechtigt_geld_schlaegt_offen (g u : Wertung) : berechtigt57 .ja g u = .ja := rfl

/-- **Satz (Monotonie):** Entscheidet man eine der drei Wertungen, verfeinert sich das Ergebnis. -/
theorem berechtigt_mono {g g' a a' u u' : Wertung} (hg : Wertung.Verfeinert g g') (ha : Wertung.Verfeinert a a')
    (hu : Wertung.Verfeinert u u') : Wertung.Verfeinert (berechtigt57 g a u) (berechtigt57 g' a' u') :=
  Wertung.oder_mono hg (Wertung.und_mono ha hu)

/-- **Satz (Beispiele, alle Ausgänge):** Geld nach Maßstab genügt; ohne Geld braucht es beide anderen Merkmale; fehlt eines
    feststehend, ist die Behörde nicht berechtigt, ist eines offen (und keines fehlt), bleibt es offen. -/
theorem berechtigt_beispiele :
    berechtigt57 .ja .nein .nein = .ja ∧ berechtigt57 .nein .ja .ja = .ja ∧ berechtigt57 .nein .ja .nein = .nein ∧
    berechtigt57 .nein .nein .offen = .nein ∧ berechtigt57 .nein .offen .ja = .offen ∧
    berechtigt57 .offen .nein .ja = .offen := by
  decide

/-- § 57a Abs 1 AVG: Die Behörde ist berechtigt, einen Bescheid ohne Ermittlungsverfahren zu erlassen, wenn (Z 1) die Verwaltungsvorschriften
    bestimmen, dass ein Verfahren ohne Antrag eingeleitet werden kann, (Z 2) das Verfahren nur mit einer Partei zu führen ist (`parteien = 1`)
    und (Z 3) die Behörde automationsunterstützt Kenntnis von sämtlichen Umständen erlangen kann, die den Rechtsanspruch der Partei
    betreffen. Alle drei Voraussetzungen zugleich (Kleene-„und“); Z 1 und Z 3 sind Wertungen.
    @key p57a/abs1 -/
def berechtigt57a (ohneAntrag : Wertung) (parteien : Nat) (automationKenntnis : Wertung) : Wertung :=
  Wertung.und ohneAntrag (Wertung.und (Wertung.ofBool (parteien == 1)) automationKenntnis)

/-- **Satz (feststehend schlägt offen, beidseitig):** Mit zwei Parteien ist die Behörde nicht berechtigt, auch wenn Z 1 und Z 3 offen sind;
    mit einer Partei und zweimal `ja` ist sie berechtigt, mit einer Partei und offener Z 3 bleibt es offen. -/
theorem berechtigt57a_grenzen :
    berechtigt57a .offen 2 .offen = .nein ∧ berechtigt57a .ja 1 .ja = .ja ∧ berechtigt57a .ja 1 .offen = .offen ∧
    berechtigt57a .nein 1 .ja = .nein ∧ berechtigt57a .ja 0 .ja = .nein := by
  decide

/-- **Satz (Monotonie):** Entscheidet man Z 1 oder Z 3, verfeinert sich das Ergebnis; die Zahl der Parteien ist eine Tatsache. -/
theorem berechtigt57a_mono {a a' c c' : Wertung} (n : Nat) (ha : Wertung.Verfeinert a a')
    (hc : Wertung.Verfeinert c c') :
    Wertung.Verfeinert (berechtigt57a a n c) (berechtigt57a a' n c') :=
  Wertung.und_mono ha (Wertung.und_mono (Wertung.verfeinert_refl _) hc)

/-! ## Vorstellung gegen Bescheide ohne Ermittlungsverfahren (§ 57 Abs 2 und 3, § 57a Abs 2, § 57b) -/

/-- Wie der angefochtene Bescheid erlassen wurde (Tatsachen). -/
structure Bescheidart where
  /-- Erlassen nach § 57 Abs 1. -/
  nach57 : Bool
  /-- Erlassen nach § 57a Abs 1. -/
  nach57a : Bool
  /-- Ein Bescheid gemäß § 18a. -/
  nach18a : Bool
  deriving DecidableEq, Repr

/-- Welche Bestimmung die Vorstellung regelt. -/
inductive Vorstellungsgrundlage where
  /-- § 57 Abs 2 und 3. -/
  | p57Abs2
  /-- § 57a Abs 2. -/
  | p57aAbs2
  /-- § 57b. -/
  | p57b
  /-- Keine dieser Bestimmungen regelt eine Vorstellung (das heißt nicht, dass keine zulässig wäre). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 57 Abs 2 Satz 1 („soweit es sich nicht um einen Bescheid gemäß § 18a handelt“), § 57a Abs 2 Satz 1 und § 57b Satz 1 („soweit es sich nicht
    um einen Bescheid gemäß § 57a handelt“): Ein Bescheid nach § 57a folgt § 57a Abs 2, sonst ein Bescheid nach § 18a § 57b, sonst ein
    Bescheid nach § 57 Abs 1 dem § 57 Abs 2.
    @key p57/abs2/satz1
    @key p57a/abs2/satz1
    @key p57b/t1/satz1 -/
def vorstellungsgrundlage (b : Bescheidart) : Vorstellungsgrundlage :=
  if b.nach57a then .p57aAbs2
  else if b.nach18a then .p57b
  else if b.nach57 then .p57Abs2
  else .nichtGeregelt

/-- **Satz (Beispiele, alle Ausgänge):** Die vier Fälle der Zuordnung, darunter der Doppelfall § 57a und § 18a. -/
theorem vorstellungsgrundlage_beispiele :
    vorstellungsgrundlage ⟨true, false, false⟩ = .p57Abs2 ∧ vorstellungsgrundlage ⟨false, true, false⟩ = .p57aAbs2 ∧
    vorstellungsgrundlage ⟨false, false, true⟩ = .p57b ∧ vorstellungsgrundlage ⟨true, false, true⟩ = .p57b ∧
    vorstellungsgrundlage ⟨false, false, false⟩ = .nichtGeregelt := by
  decide

/-- **Satz (§ 57a vor § 18a):** Ist der Bescheid zugleich nach § 57a und § 18a erlassen, gilt § 57a Abs 2, nicht § 57b („soweit es sich
    nicht um einen Bescheid gemäß § 57a handelt“). -/
theorem vorstellungsgrundlage_57a_vor_18a (b : Bescheidart) (h : b.nach57a = true) :
    vorstellungsgrundlage b = .p57aAbs2 := by
  simp [vorstellungsgrundlage, h]

/-- § 57 Abs 2 Satz 1, § 57a Abs 2 Satz 1, § 57b Satz 1: Ende der Vorstellungsfrist von zwei Wochen (§ 32 Abs 2, § 33 Abs 2 AVG). Der Text nennt den
    Beginn nicht; `ereignis` ist der Tag der Zustellung (Annahme, siehe Spannungen). -/
def vorstellungsfristEnde (k : Kalender) (ereignis : Tag) : Tag := fristEndeWochen k ereignis 2

/-- Die Vorstellung ist rechtzeitig, wenn sie spätestens am Endtag dem Zustelldienst übergeben wurde (§ 33 Abs 3 Z 1 AVG).
    @key p57/abs2/satz1 -/
def vorstellungRechtzeitig (k : Kalender) (ereignis uebergabe : Tag) : Bool :=
  rechtzeitigMitPostlauf (vorstellungsfristEnde k ereignis) uebergabe

/-- **Satz (Grenzfälle der Vorstellungsfrist, beidseitig):** Zustellung Montag, 7. 12. 2026: die Frist endet Montag, 21. 12. 2026
    (am letzten Tag rechtzeitig, am Tag danach nicht). Zustellung Donnerstag, 10. 12. 2026: der rechnerische Endtag 24. 12. ist frei, das Ende
    verschiebt sich auf Montag, den 28. 12. 2026. -/
theorem vorstellungsfrist_grenzen :
    vorstellungsfristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 21 ∧
    vorstellungRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 21) = true ∧
    vorstellungRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 22) = false ∧
    vorstellungsfristEnde kalender2026 (tagNr 2026 12 10) = tagNr 2026 12 28 := by
  decide +kernel

/-- Die Wirkung der Vorstellung auf den angefochtenen Bescheid. -/
inductive Wirkung where
  /-- Der Bescheid tritt durch die Vorstellung außer Kraft (§ 57a Abs 2 Satz 2, § 57b Satz 2). -/
  | ausserKraft
  /-- Aufschiebende Wirkung (§ 57 Abs 2 Satz 2: gegen die Vorschreibung einer Geldleistung). -/
  | aufschiebend
  /-- Keine aufschiebende Wirkung (§ 57 Abs 2 Satz 2, andere Vorstellungen); § 57 Abs 3 bleibt unberührt. -/
  | ohneAufschub
  /-- Der Text regelt die Wirkung nicht (verspätete Vorstellung, keine der Bestimmungen). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 57 Abs 2 Satz 2 („Die Vorstellung hat nur dann aufschiebende Wirkung, wenn sie gegen die Vorschreibung einer Geldleistung gerichtet ist“),
    § 57a Abs 2 Satz 2 und § 57b Satz 2 („Der angefochtene Bescheid tritt durch die Vorstellung außer Kraft“). Für eine nicht rechtzeitige
    Vorstellung regelt der Text die Wirkung nicht (`nichtGeregelt`). `geldleistung`: die Vorstellung ist gegen die Vorschreibung einer
    Geldleistung gerichtet; sie wirkt nur bei § 57 Abs 2.
    @key p57/abs2/satz2
    @key p57a/abs2/satz2
    @key p57b/t1/satz2 -/
def wirkung (g : Vorstellungsgrundlage) (geldleistung rechtzeitig : Bool) : Wirkung :=
  if rechtzeitig then
    match g with
    | .p57aAbs2 => .ausserKraft
    | .p57b => .ausserKraft
    | .p57Abs2 => if geldleistung then .aufschiebend else .ohneAufschub
    | .nichtGeregelt => .nichtGeregelt
  else .nichtGeregelt

/-- **Satz (Beispiele, alle Ausgänge):** § 57a und § 57b lassen den Bescheid außer Kraft treten; § 57 nur mit Geldleistung aufschiebend;
    verspätet oder ohne Grundlage regelt der Text nichts. -/
theorem wirkung_beispiele :
    wirkung .p57aAbs2 false true = .ausserKraft ∧ wirkung .p57b false true = .ausserKraft ∧
    wirkung .p57Abs2 true true = .aufschiebend ∧ wirkung .p57Abs2 false true = .ohneAufschub ∧
    wirkung .p57Abs2 true false = .nichtGeregelt ∧ wirkung .nichtGeregelt true true = .nichtGeregelt := by
  decide

/-- **Satz (wirkungsloser Parameter mit Begründung):** Die Eigenschaft „Geldleistung“ spielt nur bei § 57 Abs 2 eine Rolle; bei § 57a und § 57b
    tritt der Bescheid auf jeden Fall außer Kraft (der Text knüpft dort nichts an die Geldleistung). -/
theorem wirkung_geldleistung_nur_57 (g : Vorstellungsgrundlage) (h : g ≠ .p57Abs2) (r : Bool) :
    wirkung g true r = wirkung g false r := by
  cases g <;> simp_all [wirkung]

/-- Ausgang der Frist nach § 57 Abs 3. -/
inductive Ausgang57 where
  /-- Die Frist läuft noch, das Verfahren ist nicht eingeleitet. -/
  | laeuft
  /-- Das Ermittlungsverfahren wurde rechtzeitig eingeleitet. -/
  | eingeleitet
  /-- Der angefochtene Bescheid ist von Gesetzes wegen außer Kraft getreten. -/
  | ausserKraft
  deriving DecidableEq, Repr

/-- § 57 Abs 3 Satz 1: Ende der Frist von zwei Wochen nach Einlangen der Vorstellung. -/
def einleitungsfristEnde (k : Kalender) (einlangen : Tag) : Tag := fristEndeWochen k einlangen 2

/-- § 57 Abs 3 Satz 1 AVG: Die Behörde hat binnen zwei Wochen nach Einlangen der Vorstellung das Ermittlungsverfahren einzuleiten, widrigenfalls
    der angefochtene Bescheid von Gesetzes wegen außer Kraft tritt. `einleitung` ist der Tag der Einleitung (`none`: nicht eingeleitet);
    eine Einleitung nach dem `stichtag` zählt noch nicht.
    @key p57/abs3/satz1 -/
def ausgang57 (k : Kalender) (einlangen stichtag : Tag) (einleitung : Option Tag) : Ausgang57 :=
  let ende := einleitungsfristEnde k einlangen
  match einleitung with
  | some t => if t ≤ ende ∧ t ≤ stichtag then .eingeleitet else if stichtag ≤ ende then .laeuft else .ausserKraft
  | none => if stichtag ≤ ende then .laeuft else .ausserKraft

/-- **Satz (Grenzfälle, beidseitig):** Einlangen Montag, 7. 12. 2026, Ende Montag, 21. 12. 2026: Am Endtag ohne Einleitung läuft die Frist noch,
    einen Tag später ist der Bescheid außer Kraft; eine Einleitung am Endtag genügt, eine einen Tag später kommt zu spät. -/
theorem ausgang57_grenzen :
    ausgang57 kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 21) none = .laeuft ∧
    ausgang57 kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 22) none = .ausserKraft ∧
    ausgang57 kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 21) (some (tagNr 2026 12 21)) = .eingeleitet ∧
    ausgang57 kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 22) (some (tagNr 2026 12 22)) = .ausserKraft := by
  decide +kernel

/-- **Satz (außer Kraft genau nach Fristende ohne rechtzeitige Einleitung):** Der Bescheid ist außer Kraft, wenn der Stichtag nach dem Ende
    liegt und nicht bis zum Ende eingeleitet wurde. -/
theorem ausgang57_ausserkraft_genau_nach_ende (k : Kalender) (einlangen stichtag : Tag) (einleitung : Option Tag) :
    ausgang57 k einlangen stichtag einleitung = .ausserKraft ↔
      einleitungsfristEnde k einlangen < stichtag ∧
        ¬ (∃ t, einleitung = some t ∧ t ≤ einleitungsfristEnde k einlangen ∧ t ≤ stichtag) := by
  unfold ausgang57
  cases einleitung with
  | none =>
    by_cases h : stichtag ≤ einleitungsfristEnde k einlangen <;> simp [h] <;> (try exact Nat.not_le.mp h)
  | some t =>
    by_cases h1 : t ≤ einleitungsfristEnde k einlangen ∧ t ≤ stichtag <;>
      by_cases h2 : stichtag ≤ einleitungsfristEnde k einlangen <;> simp [h1, h2] <;> (try exact Nat.not_le.mp h2)

/-- § 57 Abs 3 Satz 2 AVG: Auf Verlangen der Partei ist das Außerkrafttreten des Bescheides schriftlich zu bestätigen. Geschuldet ist die
    Bestätigung nur bei tatsächlichem Außerkrafttreten und auf Verlangen.
    @key p57/abs3/satz2 -/
def bestaetigungGeschuldet (a : Ausgang57) (verlangt : Bool) : Bool := decide (a = .ausserKraft) && verlangt

/-- **Satz:** Eine Bestätigung ist nur geschuldet, wenn der Bescheid außer Kraft getreten ist und die Partei sie verlangt hat. -/
theorem bestaetigung_nur_bei_ausserkrafttreten (a : Ausgang57) (v : Bool) (h : bestaetigungGeschuldet a v = true) :
    a = .ausserKraft ∧ v = true := by
  cases a <;> cases v <;> simp_all [bestaetigungGeschuldet]

/-- Eine Bestimmung, die auf einen neuen Bescheid nach der Vorstellung nicht anzuwenden ist. -/
inductive Norm where
  /-- § 18a (Bescheid ohne Ermittlungsverfahren bei automatisierter Erlassung). -/
  | p18a
  /-- § 57 (Bescheid ohne Ermittlungsverfahren). -/
  | p57
  /-- § 57a Abs 1. -/
  | p57aAbs1
  deriving DecidableEq, Repr

/-- § 57a Abs 2 Satz 3 („Auf die Erlassung eines neuen Bescheides sind Abs. 1 und, wenn es sich beim angefochtenen Bescheid um einen Bescheid
    gemäß § 18a handelt, § 18a nicht anzuwenden“) und § 57b Satz 3 („… die §§ 18a und 57 nicht anzuwenden“): die ausdrücklich ausgeschlossenen
    Bestimmungen. Die leere Liste heißt: der Text schließt nichts ausdrücklich aus.
    @key p57a/abs2/satz3
    @key p57b/t1/satz3 -/
def ausdruecklichAusgeschlossen (g : Vorstellungsgrundlage) (angefochtener18a : Bool) : List Norm :=
  match g with
  | .p57aAbs2 => if angefochtener18a then [.p57aAbs1, .p18a] else [.p57aAbs1]
  | .p57b => [.p18a, .p57]
  | _ => []

/-- **Satz (beidseitig):** § 57b Satz 3 nennt § 57, aber nicht § 57a Abs 1; § 57a Abs 2 Satz 3 nennt § 57a Abs 1 und § 18a nur beim
    § 18a-Bescheid. -/
theorem neuer_bescheid_57b_nennt_57_nicht_57a :
    Norm.p57 ∈ ausdruecklichAusgeschlossen .p57b false ∧ Norm.p57aAbs1 ∉ ausdruecklichAusgeschlossen .p57b false ∧
    Norm.p57aAbs1 ∈ ausdruecklichAusgeschlossen .p57aAbs2 false ∧ Norm.p18a ∉ ausdruecklichAusgeschlossen .p57aAbs2 false ∧
    Norm.p18a ∈ ausdruecklichAusgeschlossen .p57aAbs2 true := by
  decide

/-! ## § 58a AVG: verbundene Verfahren -/

/-- Ergebnis einer Prüfung am Gesetzestext. -/
inductive Pruefung where
  /-- Die Bestimmung ist auf den Fall nicht anzuwenden. -/
  | nichtAnwendbar
  /-- Das Verhalten entspricht der Bestimmung. -/
  | entspricht
  /-- Das Verhalten widerspricht ihr. -/
  | verstoesst
  /-- Hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- `Pruefung` als flacher Ergebnistyp. -/
instance : Verfeinerbar Pruefung := Verfeinerbar.flach Pruefung.offen

/-- § 58a Satz 1 und 3 AVG: In verbundenen Verfahren (§ 39 Abs 2b) hat die Behörde über alle erforderlichen Bewilligungen in einem Bescheid zu
    entscheiden; sie kann gesondert absprechen, wenn dies zweckmäßig erscheint. `gesondert`: sie hat gesondert abgesprochen.
    @key p58a/t1/satz1
    @key p58a/t1/satz3 -/
def verbundenesVerfahren (verbunden gesondert : Bool) (zweckmaessig : Wertung) : Pruefung :=
  if !verbunden then .nichtAnwendbar
  else if !gesondert then .entspricht
  else match zweckmaessig with
    | .ja => .entspricht
    | .nein => .verstoesst
    | .offen => .offen

/-- **Satz (Beispiele, alle Ausgänge):** Ein Bescheid für alle entspricht der Regel; ein gesonderter Abspruch ist nur zweckmäßig zulässig;
    außerhalb verbundener Verfahren gilt die Bestimmung nicht. -/
theorem verbundenesVerfahren_beispiele :
    verbundenesVerfahren false true .nein = .nichtAnwendbar ∧ verbundenesVerfahren true false .nein = .entspricht ∧
    verbundenesVerfahren true true .ja = .entspricht ∧ verbundenesVerfahren true true .nein = .verstoesst ∧
    verbundenesVerfahren true true .offen = .offen := by
  decide

/-- **Satz (Monotonie):** Entscheidet man die Zweckmäßigkeit, verfeinert sich die Prüfung. -/
theorem verbundenesVerfahren_monoton (v g : Bool) : Monoton (fun w : Wertung => verbundenesVerfahren v g w) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show verbundenesVerfahren v g a = .offen ∨ verbundenesVerfahren v g a = verbundenesVerfahren v g a'
  rcases h' with rfl | rfl
  · cases v <;> cases g <;> cases a' <;> simp [verbundenesVerfahren]
  · exact Or.inr rfl

/-- § 58a Satz 2 AVG: Der Spruch ist nach den jeweils angewendeten Verwaltungsvorschriften in Spruchpunkte zu gliedern. Jede angewendete
    Vorschrift (Nummer) kommt in mindestens einem Spruchpunkt vor; `spruchpunkte` führt zu jedem Spruchpunkt die Vorschrift.
    @key p58a/t1/satz2 -/
def spruchGegliedert (vorschriften spruchpunkte : List Nat) : Bool :=
  vorschriften.all (fun v => spruchpunkte.contains v)

/-- **Satz (beidseitig):** Fehlt für eine Vorschrift der Spruchpunkt, ist der Spruch nicht gegliedert; ein weiterer Spruchpunkt schadet nicht. -/
theorem spruchGegliedert_beidseitig :
    spruchGegliedert [1, 2] [1, 2] = true ∧ spruchGegliedert [1, 2] [1] = false ∧ spruchGegliedert [1] [1, 2] = true ∧
    spruchGegliedert [] [] = true := by
  decide

/-! ## § 59 AVG: Spruch -/

/-- Ein Parteiantrag mit der Angabe, ob er die Hauptfrage betrifft und ob der Spruch ihn erledigt. -/
structure Antrag where
  /-- Der Antrag betrifft die Hauptfrage. -/
  hauptfrage : Bool
  /-- Der Spruch erledigt ihn. -/
  erledigt : Bool
  deriving DecidableEq, Repr

/-- Die Zahl der die Hauptfrage betreffenden Anträge, die der Spruch nicht erledigt. -/
def offeneHauptfragen (as : List Antrag) : Nat := (as.filter (fun a => a.hauptfrage && !a.erledigt)).length

/-- § 59 Abs 1 Satz 1 und 3 AVG: Der Spruch hat alle die Hauptfrage betreffenden Parteianträge zu erledigen, „in der Regel zur Gänze“; lässt der
    Gegenstand eine Trennung nach mehreren Punkten zu, kann gesondert abgesprochen werden, wenn es zweckmäßig erscheint, sobald der Punkt
    spruchreif ist. Bleiben Hauptfragen offen, entscheidet die Trennung (Wertungen `trennbar` und `zweckmaessig`, Tatsache `spruchreif`).
    @key p59/abs1/satz1
    @key p59/abs1/satz3 -/
def spruch (as : List Antrag) (trennbar zweckmaessig : Wertung) (spruchreif : Bool) : Pruefung :=
  if offeneHauptfragen as = 0 then .entspricht
  else match Wertung.und trennbar (Wertung.und zweckmaessig (Wertung.ofBool spruchreif)) with
    | .ja => .entspricht
    | .nein => .verstoesst
    | .offen => .offen

/-- **Satz (alles erledigt):** Sind alle Hauptfragen erledigt, entspricht der Spruch dem Gesetz, gleichgültig, wie die Wertungen ausfallen. -/
theorem spruch_alles_erledigt (as : List Antrag) (h : offeneHauptfragen as = 0) (t z : Wertung) (s : Bool) :
    spruch as t z s = .entspricht := by
  simp [spruch, h]

/-- **Satz (Teilspruch dreiwertig, beidseitig):** Mit einer offenen Hauptfrage: trennbar, zweckmäßig und spruchreif genügt; ist der Punkt nicht
    spruchreif, ist der Teilspruch nicht gedeckt; ist die Trennbarkeit offen (und nichts fehlt), bleibt es offen. -/
theorem spruch_teilspruch_dreiwertig :
    spruch [⟨true, false⟩] .ja .ja true = .entspricht ∧ spruch [⟨true, false⟩] .ja .ja false = .verstoesst ∧
    spruch [⟨true, false⟩] .offen .ja true = .offen ∧ spruch [⟨true, true⟩] .nein .nein false = .entspricht ∧
    spruch [⟨false, false⟩] .nein .nein false = .entspricht := by
  decide

/-- **Satz (Monotonie):** Entscheidet man die Trennbarkeit, verfeinert sich die Prüfung des Spruchs. -/
theorem spruch_monoton (as : List Antrag) (z : Wertung) (s : Bool) : Monoton (fun w : Wertung => spruch as w z s) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show spruch as a z s = .offen ∨ spruch as a z s = spruch as a' z s
  rcases h' with rfl | rfl
  · by_cases hz : offeneHauptfragen as = 0
    · right; simp [spruch, hz]
    · cases z <;> cases s <;> cases a' <;> simp [spruch, hz, Wertung.und, Wertung.ofBool]
  · exact Or.inr rfl

/-- § 59 Abs 1 Satz 2 AVG: Mit Erledigung des verfahrenseinleitenden Antrages gelten Einwendungen als miterledigt. Ist der Antrag nicht
    erledigt, sagt der Text über die Einwendungen nichts (`none`).
    @key p59/abs1/satz2 -/
def einwendungenMiterledigt (antragErledigt : Bool) : Option Bool := if antragErledigt then some true else none

/-- **Satz (beidseitig, nie „nicht erledigt“):** Ist der Antrag erledigt, gelten die Einwendungen als miterledigt; sonst folgt daraus nichts,
    nicht das Gegenteil. -/
theorem einwendungen_miterledigt_beidseitig :
    einwendungenMiterledigt true = some true ∧ einwendungenMiterledigt false = none := ⟨rfl, rfl⟩

/-- § 59 Abs 2 AVG: Wird die Verbindlichkeit zu einer Leistung oder zur Herstellung eines bestimmten Zustandes ausgesprochen, so ist im Spruch
    zugleich eine angemessene Frist zur Ausführung zu bestimmen. `leistung`: der Spruch spricht eine solche Verbindlichkeit aus.
    @key p59/abs2 -/
def leistungsfrist (leistung fristGesetzt : Bool) (angemessen : Wertung) : Pruefung :=
  if !leistung then .nichtAnwendbar
  else if !fristGesetzt then .verstoesst
  else match angemessen with
    | .ja => .entspricht
    | .nein => .verstoesst
    | .offen => .offen

/-- **Satz (Beispiele, alle Ausgänge):** Ohne Leistungsausspruch gilt die Bestimmung nicht; ohne Frist verstößt der Spruch, auch wenn die Angemessenheit
    offen ist (feststehend schlägt offen); mit Frist entscheidet die Angemessenheit. -/
theorem leistungsfrist_beispiele :
    leistungsfrist false false .offen = .nichtAnwendbar ∧ leistungsfrist true false .offen = .verstoesst ∧
    leistungsfrist true true .ja = .entspricht ∧ leistungsfrist true true .nein = .verstoesst ∧
    leistungsfrist true true .offen = .offen := by
  decide

/-- **Satz (Monotonie):** Entscheidet man die Angemessenheit, verfeinert sich die Prüfung. -/
theorem leistungsfrist_monoton (l f : Bool) : Monoton (fun w : Wertung => leistungsfrist l f w) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show leistungsfrist l f a = .offen ∨ leistungsfrist l f a = leistungsfrist l f a'
  rcases h' with rfl | rfl
  · cases l <;> cases f <;> cases a' <;> simp [leistungsfrist]
  · exact Or.inr rfl

/-- Rechtsprechung RS0021230 zu § 59 Abs 2 AVG: Ohne Frist wird die Verpflichtung mit der Rechtskraft vollstreckbar; eine gesetzte Frist
    schiebt nur die Vollstreckbarkeit hinaus. `frist` in Tagen (Annahme). -/
def vollstreckbarAb (rechtskraft : Tag) (frist : Option Nat) : Tag := rechtskraft + frist.getD 0

/-- **Satz (RS0021230, beidseitig):** Ohne Frist ist die Verpflichtung am Tag der Rechtskraft vollstreckbar; mit einer Frist von `n > 0` Tagen
    erst später, nie früher. -/
theorem leistungsfrist_ohne_frist_vollstreckbar (rk : Tag) (n : Nat) :
    vollstreckbarAb rk none = rk ∧ rk ≤ vollstreckbarAb rk (some n) ∧ (0 < n → rk < vollstreckbarAb rk (some n)) := by
  refine ⟨rfl, ?_, ?_⟩ <;> simp [vollstreckbarAb] <;> omega

/-- **Satz (Einleitung nach dem Stichtag zählt noch nicht):** Liegt der Stichtag noch im Fristlauf und die Einleitung erst danach, läuft die Frist weiter. -/
theorem ausgang57_spaete_einleitung_laeuft :
    ausgang57 kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 10) (some (tagNr 2026 12 15)) = .laeuft := by
  decide +kernel

/-- **Satz (ausdrücklich ausgeschlossene Bestimmungen, beidseitig):** Die Listen sind genau die im Text genannten: § 57a Abs 2 nennt Abs 1 und nur beim
    § 18a-Bescheid auch § 18a; § 57b nennt §§ 18a und 57; sonst nichts. -/
theorem ausdruecklichAusgeschlossen_genau :
    ausdruecklichAusgeschlossen .p57aAbs2 true = [.p57aAbs1, .p18a] ∧ ausdruecklichAusgeschlossen .p57aAbs2 false = [.p57aAbs1] ∧
    ausdruecklichAusgeschlossen .p57b false = [.p18a, .p57] := by
  decide

end AustrianLawLean.AVG.Erlassung
