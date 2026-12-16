import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungBegriffe
import AustrianLawLean.UGB.RechnungslegungBausteine
import AustrianLawLean.UGB.KonsolidierungZusammenfassung

/-!
# Anteilmäßige Konsolidierung und assoziierte Unternehmen (§§ 262 bis 264 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 262 (`NOR12021982`), § 263 (`NOR40167696`), § 264 (`NOR40167697`).

Sechster und Siebenter Titel des Dritten Abschnitts: anteilmäßige Konsolidierung (§ 262) und die Beteiligung an assoziierten Unternehmen (§§ 263, 264, Equity-Methode). Wiederverwendet sind `RechnungslegungBegriffe.assoziiert`
(§ 189a Z 9), `KonsolidierungZusammenfassung` (Wesentlichkeitsausnahme, Zwischenergebnisse § 256, Art des Unterschiedsbetrags) und der Baustein `RechnungslegungBausteine.befugnis`.

Zitate:
* **§ 262 UGB:**
  * § 262 Abs 1: „Führt ein in einen Konzernabschluß einbezogenes Mutter- oder Tochterunternehmen ein anderes Unternehmen gemeinsam mit einem oder mehreren nicht in den Konzernabschluß einbezogenen Unternehmen, so darf das andere Unternehmen in den Konzernabschluß entsprechend den Anteilen am Kapital einbezogen werden, die dem Mutter- oder dem Tochterunternehmen gehören.“
  * § 262 Abs 2: „Auf die anteilmäßige Zusammenfassung der Jahresabschlüsse verbundener Unternehmen (anteilmäßige Konsolidierung) sind die §§ 250 bis 258, 260 und 261 entsprechend anzuwenden.“
* **§ 263 UGB:**
  * § 263 Abs 1: „Die Beteiligung an einem assoziierten Unternehmen ist in der Konzernbilanz unter einem besonderen Posten mit entsprechender Bezeichnung auszuweisen.“
  * § 263 Abs 2: „Auf eine Beteiligung an einem assoziierten Unternehmen brauchen Abs. 1 und § 264 nicht angewendet zu werden, wenn die Beteiligung nicht wesentlich (§ 189a Z 10) ist.“
* **§ 264 UGB:**
  * § 264 Abs 1 Satz 1: „Eine Beteiligung an einem assoziierten Unternehmen ist in der Konzernbilanz beim erstmaligen Ansatz mit dem Buchwert gemäß den §§ 198 bis 242 anzusetzen.“
  * § 264 Abs 1 Satz 2: „Der Unterschiedsbetrag zwischen dem Buchwert und dem anteiligen Eigenkapital des assoziierten Unternehmens ist bei erstmaliger Anwendung in der Konzernbilanz oder im Konzernanhang gesondert auszuweisen.“
  * § 264 Abs 2 Satz 1: „Der Unterschiedsbetrag gemäß Abs. 1 zweiter Satz ist den Wertansätzen von Vermögensgegenständen und Schulden des assoziierten Unternehmens insoweit zuzuordnen, als deren beizulegender Zeitwert höher oder niedriger ist als ihr Buchwert.“
  * § 264 Abs 2 Satz 2: „Der nach dem ersten Satz zugeordnete Unterschiedsbetrag ist entsprechend der Behandlung der Wertansätze dieser Vermögensgegenstände und Schulden im Jahresabschluss des assoziierten Unternehmens im Konzernabschluss fortzuführen, abzuschreiben oder aufzulösen.“
  * § 264 Abs 2 Satz 3: „Auf einen nach Zuordnung nach dem ersten Satz verbleibenden Unterschiedsbetrag ist § 261 entsprechend anzuwenden.“
  * § 264 Abs 3 Satz 1: „Der Wertansatz der Beteiligung und die Unterschiedsbeträge werden auf der Grundlage der Wertansätze zum Zeitpunkt des Erwerbs der Anteile oder der erstmaligen Einbeziehung des assoziierten Unternehmens in den Konzernabschluß oder beim Erwerb der Anteile zu verschiedenen Zeitpunkten zu dem Zeitpunkt, zu dem das Unternehmen assoziiertes Unternehmen geworden ist, ermittelt.“
  * § 264 Abs 3 Satz 2: „Der gewählte Zeitpunkt ist im Konzernanhang anzugeben.“
  * § 264 Abs 4 Satz 1: „Der gemäß Abs. 1 ermittelte Wertansatz einer Beteiligung ist in den Folgejahren um den Betrag der Eigenkapitalveränderungen, die den dem Mutterunternehmen gehörenden Anteilen am Kapital des assoziierten Unternehmens entsprechen, zu erhöhen oder zu vermindern; auf die Beteiligung entfallende Gewinnausschüttungen sind abzusetzen.“
  * § 264 Abs 4 Satz 2: „In der Konzern-Gewinn- und Verlustrechnung ist das auf Beteiligungen an assoziierten Unternehmen entfallende Ergebnis unter einem gesonderten Posten auszuweisen.“
  * § 264 Abs 5 Satz 1: „Wendet das assoziierte Unternehmen in seinem Jahresabschluß vom Konzernabschluß abweichende Bewertungsmethoden an, so können abweichend bewertete Vermögensgegenstände oder Schulden für die Zwecke der Abs. 1 bis 4 nach den auf den Konzernabschluß angewandten Bewertungsmethoden bewertet werden.“
  * § 264 Abs 5 Satz 2: „Wird die Bewertung nicht angepaßt, so ist dies im Konzernanhang anzugeben.“
  * § 264 Abs 5 Satz 3: „§ 256 über die Behandlung der Zwischenergebnisse ist entsprechend anzuwenden, soweit die für die Beurteilung maßgeblichen Sachverhalte bekannt oder zugänglich sind.“
  * § 264 Abs 5 Satz 4: „Die Zwischenergebnisse dürfen auch anteilig entsprechend den dem Mutterunternehmen gehörenden Anteilen am Kapital des assoziierten Unternehmens weggelassen werden.“
  * § 264 Abs 6 Satz 1: „Es ist jeweils der letzte Jahresabschluß des assoziierten Unternehmens zu Grunde zu legen.“
  * § 264 Abs 6 Satz 2: „Stellt das assoziierte Unternehmen einen Konzernabschluß auf, so ist von diesem und nicht vom Jahresabschluß des assoziierten Unternehmens auszugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 262 (0 Treffer), § 263 (0 Treffer), § 264 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Keine Rechtssätze: Unter der Norm „UGB §N“ ist im RIS (Justiz) nichts verzeichnet; das heißt nur, dass unter dieser Norm nichts steht, nicht, dass es keine Rechtsprechung gibt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (Rechtsprechung zu diesen Paragraphen ist unter „UGB §N“ nicht verzeichnet):
* § 262 Abs 1 „darf … einbezogen werden“: Das Modell liest die Voraussetzung (gemeinsame Führung mit nicht einbezogenen Unternehmen) als notwendig (Befugnis); ob eine gemeinsame Führung vorliegt, ist eine Wertung.
* § 262 Abs 2: Die Aufzählung „§§ 250 bis 258, 260 und 261“ lässt § 259 aus; was für die Anteile anderer Gesellschafter bei anteilmäßiger Einbeziehung gilt, sagt Abs 2 nicht (`nichtAngeordnet`, kein Verbot).
* § 264 Abs 1 Satz 2: Das Vorzeichen des Unterschiedsbetrags („Unterschiedsbetrag zwischen dem Buchwert und dem anteiligen Eigenkapital“) legt der Text nicht fest; das Modell rechnet Buchwert minus anteiliges Eigenkapital (positiv: Aktivseite).
* § 264 Abs 3 Satz 1: „oder“ zwischen Erwerb und erstmaliger Einbeziehung ist als Wahl gelesen (Satz 2 verlangt die Angabe des „gewählten“ Zeitpunkts); bei Erwerb zu verschiedenen Zeitpunkten nennt der Text nur den Zeitpunkt des Assoziiertwerdens.
* § 264 Abs 4 Satz 1: Ob die Eigenkapitalveränderung vor oder nach den Gewinnausschüttungen gemeint ist, sagt der Text nicht; das Modell nimmt sie vor den Ausschüttungen, sonst würde die Ausschüttung doppelt abgesetzt.
* § 264 Abs 2 Satz 1: Der Text nennt weder die Reihenfolge der Zuordnung bei mehreren Posten noch das Vorzeichen des Mehrwerts bei Schulden; das Modell ordnet der Reihe nach, höchstens bis zum Mehrwert, und rechnet bei Schulden Buchwert minus Zeitwert.

## Befunde

* **Anteilmäßige Einbeziehung (`anteilmaessigeEinbeziehung`, `anteilig_beidseitig`, `anteilig_feststehend_schlaegt_offen`, `anteilig_monoton`, `anteilig_betrag_beispiele`, `geltungAbs2`, `anteilig_geltung_grenzen`):** Die Befugnis besteht nur bei gemeinsamer Führung mit nicht einbezogenen Unternehmen; fehlt der nicht einbezogene Partner, ist sie ausgeschlossen, auch bei offener Führung. Abs 2 ordnet §§ 250 bis 258, 260 und 261 an, § 259 und § 262 nicht.
* **Equity-Methode (`equityMethode`, `equity_ausgaenge`, `equity_feststehend_schlaegt_offen`, `equity_aus_begriff`, `equity_monoton`):** Anwendung, wenn assoziiert und wesentlich; entbehrlich, wenn assoziiert und nicht wesentlich; nicht einschlägig, wenn nicht assoziiert; sonst offen. Aus dem Begriff der Z 9: 20 % der Stimmrechte vermuten den Einfluss (`equity_aus_begriff`), darunter bleibt es offen.
* **Unterschiedsbetrag (`unterschiedsbetrag`, `ausweispflichtUnterschiedsbetrag`, `assoz_unterschied_beispiele`; `zugeordnet`, `restNachZuordnung`, `restart`, `assoz_zuordnung_grenzen`, `assoz_zuordnung_beispiele`, `assoz_rest_art`, `assoz_mehrwert_beispiele`):** Die Zuordnung geht höchstens bis zum Mehrwert und nur bei gleichem Vorzeichen; der Rest wird nach § 261 behandelt (positiv: wie Geschäftswert, negativ: Auflösung unter den Voraussetzungen des § 261 Abs 2). Bei nicht erstmaliger Anwendung sagt Abs 1 Satz 2 nichts.
* **Zeitpunkt, Anhang, Folgebewertung (`zeitpunkte`, `assoz_zeitpunkte`, `anhangangaben`, `assoz_anhang`, `folgewert`, `assoz_folgewert_beispiele`, `assoz_anteil_ek`):** Bei Erwerb in einem Schritt zwei zulässige Zeitpunkte, bei verschiedenen Zeitpunkten nur der des Assoziiertwerdens. Nur bei abweichenden Methoden und nicht angepasster Bewertung entsteht die zweite Angabe.
* **Anpassung der Bewertung und Zwischenergebnisse (`bewertungAnpassen`, `assoz_anpassen`, `zwischenergebnisAssoziiert`, `assoz_zwischenergebnis`, `anteiligWeggelassenKorrekt`, `assoz_anteilig_weggelassen`, `grundlage`, `assoz_grundlage`):** Die Anpassung ist nur bei abweichenden Methoden eine Befugnis; § 256 gilt entsprechend nur, soweit die Sachverhalte bekannt oder zugänglich sind, mit der Wesentlichkeitsausnahme.

**Annahmen:**
* Alle Tatsachen sind Eingaben; die gemeinsame Führung, der maßgebliche Einfluss und die Wesentlichkeit sind `Wertung`. Beträge in Cent, Anteile in Promille, Prüfung der Anteile exakt durch Kreuzmultiplikation.
* Vorzeichen des Unterschiedsbetrags: Buchwert minus anteiliges Eigenkapital; positiv ist Aktivseite (wie in `KonsolidierungZusammenfassung.unterschiedsbetragArt`).
* Die Eigenkapitalveränderung in `folgewert` ist die vor den Gewinnausschüttungen.
* Die Befugnisse lesen „darf … wenn“ wie der Baustein `befugnis`: Die Voraussetzung ist notwendig; das Ermessen ist nicht modelliert.

## Mutationstest

`tools/mutiere.py` (71 Mutanten, 65 gültig, 6 ungültig; im ersten Lauf überlebten 8, mit `assoz_mutationstest` 6). Die 6 Überlebenden in `zugeordnet` sind gleichwertig: Sie betreffen nur den Wert null (`0 ≤ u`, `0 ≤ mehrwert`, `u < 1`, `mehrwert < 1`, `u ≤ 0`, `mehrwert ≤ 0`), für den `min` beziehungsweise `max` ebenfalls null ergibt.
Sätze ohne brechenden Mutanten: `equity_h1`, `equity_h2`, `equity_monoton`, `equity_ausgaenge`, `equity_feststehend_schlaegt_offen`, `equity_aus_begriff` (Aussagen über Verfeinerung und Wertungsreihenfolge; bei einem Mutanten der Definition brechen die Beispielsätze). Definitionen ohne gültigen Mutanten (`equityMethode`, `restart`, `anteiligWeggelassenKorrekt`): Weitergaben oder Verknüpfungen schon bekannter Bausteine. Hand-Mutanten (ausgeführt, je getötet): `restart` mit `unterschiedsbetragArt u` statt des Rests bricht `assoz_rest_art`; `anteiligWeggelassenKorrekt` mit `anteilPromille + 1` bricht `assoz_anteilig_weggelassen`.

## Nicht modelliert

* @nicht-modelliert p264/abs2/satz2: Verweis auf die Behandlung der Wertansätze im Jahresabschluss des assoziierten Unternehmens (fortführen, abschreiben, auflösen folgt dessen Posten); das Modell hat dessen Posten und ihren zeitlichen Verlauf nicht, der Satz würde nur die Identität zeigen.
* @nicht-modelliert p264/abs4/satz2: Reine Ausweisvorschrift (das auf Beteiligungen an assoziierten Unternehmen entfallende Ergebnis ist in der Konzern-Gewinn- und Verlustrechnung unter einem gesonderten Posten auszuweisen) ohne Voraussetzung, Betrag oder Frist; das Modell hat keine Gliederung der Konzern-Gewinn- und Verlustrechnung (Gliederung in anderen Paketen).
* Der Ausweis der Beteiligung unter einem besonderen Posten in der Konzernbilanz (§ 263 Abs 1) und die Bezeichnung des Postens: modelliert ist nur, ob die Vorschrift anzuwenden ist.
* Die Berechnung der Anteile am Kapital nach § 244 Abs 4 und 5 (Eingabe, wie in `RechnungslegungBegriffe`) und die Ermittlung der Zeitwerte.
* Das Ermessen, ob die Befugnisse (§ 262 Abs 1, § 264 Abs 5 Satz 1, Satz 4) ausgeübt werden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 262 bis 264 UGB (anteilmäßige Konsolidierung, Equity-Methode, Unterschiedsbetrag; keine Rechtsprechung unter „UGB §N“) | `anteilig_beidseitig`, `anteilig_geltung_grenzen`, `equity_ausgaenge`, `equity_aus_begriff`, `assoz_zuordnung_beispiele`, `assoz_zeitpunkte`, `assoz_anhang`

namespace AustrianLawLean.UGB.AnteilmaessigeKonsolidierungAssoziierte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.RechnungslegungBausteine (Befugnis befugnis befugnis_monoton flach_monoton2)
open AustrianLawLean.UGB.KonsolidierungZusammenfassung (Anwendung wesentlichkeitsausnahme zwischenergebnis UnterschiedsbetragArt unterschiedsbetragArt)
open AustrianLawLean.UGB.RechnungslegungBegriffe (Anteile assoziiert)

/-! ## § 262: Anteilmäßige Konsolidierung -/

/-- Ob `betrag` der Anteil `promille` (am Kapital) von `gesamt` ist; exakte Kreuzmultiplikation, ohne Rundung (der Text nennt keine). -/
def anteilsbetragKorrekt (betrag gesamt : Int) (promille : Nat) : Bool :=
  decide (betrag * 1000 = gesamt * (promille : Int))

/-- § 262 Abs 1: Führt ein in den Konzernabschluss einbezogenes Mutter- oder Tochterunternehmen ein anderes Unternehmen gemeinsam mit einem oder mehreren nicht einbezogenen Unternehmen,
    darf das andere Unternehmen entsprechend den Anteilen am Kapital einbezogen werden, die dem Mutter- oder Tochterunternehmen gehören. Die gemeinsame Führung ist eine Wertung;
    mit nicht einbezogenen Unternehmen ist eine Tatsache. Die Voraussetzung ist notwendig (Befugnis); das Ermessen ist nicht modelliert.
    @key 10001702/p262/abs1 -/
def anteilmaessigeEinbeziehung (gemeinsamMitNichtEinbezogenen : Bool) (fuehrtGemeinsam : Wertung) : Befugnis :=
  befugnis (Wertung.und (Wertung.ofBool gemeinsamMitNichtEinbezogenen) fuehrtGemeinsam)

/-- **Satz (Monotonie):** Die Befugnis ist monoton in der Wertung der gemeinsamen Führung. -/
theorem anteilig_monoton (b : Bool) : Monoton (anteilmaessigeEinbeziehung b) := by
  intro w w' h
  exact befugnis_monoton _ _ (Wertung.und_mono (Wertung.verfeinert_refl _) h)

theorem anteilig_beidseitig :
    anteilmaessigeEinbeziehung true .ja = .besteht ∧ anteilmaessigeEinbeziehung true .nein = .ausgeschlossen ∧
    anteilmaessigeEinbeziehung false .ja = .ausgeschlossen ∧ anteilmaessigeEinbeziehung true .offen = .offen := by decide

/-- Ein feststehendes Fehlen der Voraussetzung (kein nicht einbezogener Mitgesellschafter) schlägt die offene Führung. -/
theorem anteilig_feststehend_schlaegt_offen : anteilmaessigeEinbeziehung false .offen = .ausgeschlossen := by decide

theorem anteilig_betrag_beispiele :
    anteilsbetragKorrekt 300 1000 300 = true ∧ anteilsbetragKorrekt 301 1000 300 = false ∧ anteilsbetragKorrekt 0 0 300 = true := by decide

/-- § 262 Abs 2: Auf die anteilmäßige Konsolidierung sind die §§ 250 bis 258, 260 und 261 entsprechend anzuwenden. Nicht genannt sind § 259 (Anteile anderer Gesellschafter) und alle übrigen Paragraphen:
    für sie ordnet Abs 2 nichts an (nicht „sind nicht anzuwenden“).
    @key 10001702/p262/abs2 -/
inductive Geltung where
  | entsprechendAnzuwenden
  | nichtAngeordnet
  deriving DecidableEq, Repr

/-- Die Paragraphennummer (ohne Buchstabenzusatz) und die Anordnung des Abs 2. Ein Paragraph mit Buchstabenzusatz (etwa § 250a) ist hier nicht abgebildet; zwischen 250 und 258 gibt es keinen. -/
def geltungAbs2 (paragraph : Nat) : Geltung :=
  if (250 ≤ paragraph ∧ paragraph ≤ 258) ∨ paragraph = 260 ∨ paragraph = 261 then .entsprechendAnzuwenden else .nichtAngeordnet

theorem anteilig_geltung_grenzen :
    geltungAbs2 249 = .nichtAngeordnet ∧ geltungAbs2 250 = .entsprechendAnzuwenden ∧ geltungAbs2 258 = .entsprechendAnzuwenden ∧
    geltungAbs2 259 = .nichtAngeordnet ∧ geltungAbs2 260 = .entsprechendAnzuwenden ∧ geltungAbs2 261 = .entsprechendAnzuwenden ∧
    geltungAbs2 262 = .nichtAngeordnet := by decide

/-! ## § 263: Beteiligung an assoziierten Unternehmen, Befreiung -/

/-- § 263 Abs 1 und 2: Die Beteiligung an einem assoziierten Unternehmen ist in der Konzernbilanz unter einem besonderen Posten auszuweisen (Abs 1), und § 264 ist anzuwenden; beides braucht nicht angewendet zu werden,
    wenn die Beteiligung nicht wesentlich ist (Abs 2). Ob das Unternehmen assoziiert ist, sagt `RechnungslegungBegriffe.assoziiert` (Z 9: Beteiligung und maßgeblicher Einfluss; Vermutung bei 20 %). Ist ein Unternehmen
    feststehend nicht assoziiert, ist die Vorschrift nicht einschlägig; ist das offen, ist es auch das Ergebnis.
    @key 10001702/p263/abs1, 10001702/p263/abs2 -/
def equityMethode (assoziiertWertung wesentlich : Wertung) : Anwendung :=
  match assoziiertWertung with
  | .nein => .nichtEinschlaegig
  | .ja => wesentlichkeitsausnahme wesentlich
  | .offen => .offen

private theorem equity_h1 : ∀ a a' b : Wertung, Wertung.Verfeinert a a' →
    equityMethode a b = Anwendung.offen ∨ equityMethode a b = equityMethode a' b := by
  intro a a' b
  cases a <;> cases a' <;> cases b <;> decide

private theorem equity_h2 : ∀ a b b' : Wertung, Wertung.Verfeinert b b' →
    equityMethode a b = Anwendung.offen ∨ equityMethode a b = equityMethode a b' := by
  intro a b b'
  cases a <;> cases b <;> cases b' <;> decide

/-- **Satz (Monotonie):** Das Ergebnis ist monoton in den beiden Wertungen (assoziiert, wesentlich). -/
theorem equity_monoton : Monoton (fun t : Wertung × Wertung => equityMethode t.1 t.2) := by
  intro ⟨a, b⟩ ⟨a', b'⟩ ⟨ha, hb⟩
  exact flach_monoton2 Anwendung.offen equityMethode equity_h1 equity_h2 a a' b b' ha hb

theorem equity_ausgaenge :
    equityMethode .ja .ja = .anzuwenden ∧ equityMethode .ja .nein = .entbehrlich ∧ equityMethode .nein .ja = .nichtEinschlaegig ∧
    equityMethode .ja .offen = .offen ∧ equityMethode .offen .ja = .offen := by decide

/-- Feststehend nicht assoziiert schlägt die offene Wesentlichkeit. -/
theorem equity_feststehend_schlaegt_offen : equityMethode .nein .offen = .nichtEinschlaegig := by decide

/-- Ein Unternehmen mit 20 % der Stimmrechte und dauernder Verbindung gilt als assoziiert (Z 9, Vermutung des maßgeblichen Einflusses); ist die Beteiligung wesentlich, ist die Equity-Methode anzuwenden. -/
theorem equity_aus_begriff :
    equityMethode (assoziiert { kapitalPromille := 250, dauerndeVerbindung := .ja, unbeschraenktHaftenderGesellschafter := false } 200 .offen) .ja = .anzuwenden ∧
    equityMethode (assoziiert { kapitalPromille := 250, dauerndeVerbindung := .ja, unbeschraenktHaftenderGesellschafter := false } 199 .offen) .ja = .offen := by decide

/-! ## § 264: Wertansatz der Beteiligung und Unterschiedsbetrag -/

/-- § 264 Abs 1: Die Beteiligung ist beim erstmaligen Ansatz mit dem Buchwert nach den §§ 198 bis 242 anzusetzen (Satz 1); der Unterschiedsbetrag zwischen dem Buchwert und dem anteiligen Eigenkapital des assoziierten Unternehmens
    ist gesondert auszuweisen (Satz 2). Positiv: Der Buchwert übersteigt das anteilige Eigenkapital (Aktivseite; Konvention des Modells). Der Buchwert ist Eingabe.
    @key 10001702/p264/abs1/satz1 -/
def unterschiedsbetrag (buchwert anteiligesEigenkapital : Int) : Int := buchwert - anteiligesEigenkapital

/-- § 264 Abs 1 Satz 2: Der Unterschiedsbetrag ist bei erstmaliger Anwendung in der Konzernbilanz oder im Konzernanhang gesondert auszuweisen. Bei nicht erstmaliger Anwendung sagt Satz 2 nichts (`none`).
    @key 10001702/p264/abs1/satz2 -/
def ausweispflichtUnterschiedsbetrag (erstmaligeAnwendung : Bool) : Option Bool :=
  if erstmaligeAnwendung then some true else none

theorem assoz_unterschied_beispiele :
    unterschiedsbetrag 120 100 = 20 ∧ unterschiedsbetrag 100 120 = -20 ∧ unterschiedsbetragArt (unterschiedsbetrag 100 100) = .keiner ∧
    ausweispflichtUnterschiedsbetrag true = some true ∧ ausweispflichtUnterschiedsbetrag false = none := by decide

/-- Der einem Vermögensgegenstand oder einer Schuld zuordenbare Mehrwert: beim Vermögensgegenstand die Differenz Zeitwert minus Buchwert, bei der Schuld Buchwert minus Zeitwert (ein höherer Zeitwert einer Schuld mindert). -/
def mehrwert (istSchuld : Bool) (zeitwert buchwert : Int) : Int :=
  if istSchuld then buchwert - zeitwert else zeitwert - buchwert

/-- § 264 Abs 2 Satz 1: Der Unterschiedsbetrag ist den Wertansätzen insoweit zuzuordnen, als der beizulegende Zeitwert höher oder niedriger ist als der Buchwert: höchstens bis zur Höhe des Mehrwerts, mit
    gleichem Vorzeichen (ein positiver Unterschiedsbetrag dem positiven Mehrwert, ein negativer dem negativen), sonst nichts.
    @key 10001702/p264/abs2/satz1 -/
def zugeordnet (u mehrwert : Int) : Int :=
  if 0 < u ∧ 0 < mehrwert then min u mehrwert
  else if u < 0 ∧ mehrwert < 0 then max u mehrwert
  else 0

/-- Der nach Zuordnung zu allen Posten (der Reihe nach) verbleibende Unterschiedsbetrag. -/
def restNachZuordnung (u : Int) (mehrwerte : List Int) : Int :=
  mehrwerte.foldl (fun rest m => rest - zugeordnet rest m) u

/-- § 264 Abs 2 Satz 3: Auf einen nach der Zuordnung verbleibenden Unterschiedsbetrag ist § 261 entsprechend anzuwenden: ein positiver Rest ist wie ein Geschäfts(Firmen)wert abzuschreiben,
    ein negativer darf unter den Voraussetzungen des § 261 Abs 2 aufgelöst werden.
    @key 10001702/p264/abs2/satz3 -/
def restart (u : Int) (mehrwerte : List Int) : UnterschiedsbetragArt := unterschiedsbetragArt (restNachZuordnung u mehrwerte)

theorem assoz_zuordnung_grenzen (u m : Int) (hu : 0 < u) (hm : 0 < m) :
    0 ≤ zugeordnet u m ∧ zugeordnet u m ≤ u ∧ zugeordnet u m ≤ m := by
  simp only [zugeordnet, hu, hm, and_self, ite_true]
  omega

theorem assoz_zuordnung_beispiele :
    zugeordnet 100 30 = 30 ∧ zugeordnet 100 150 = 100 ∧ zugeordnet 100 (-30) = 0 ∧ zugeordnet (-100) (-30) = -30 ∧ zugeordnet (-100) 30 = 0 ∧
    zugeordnet 0 30 = 0 ∧ restNachZuordnung 100 [30, 50] = 20 ∧ restNachZuordnung 100 [60, 60] = 0 ∧ restNachZuordnung 100 [] = 100 := by decide

theorem assoz_rest_art :
    restart 100 [30, 50] = .geschaeftswert ∧ restart 100 [60, 60] = .keiner ∧ restart (-100) [-30] = .passivposten := by decide

theorem assoz_mehrwert_beispiele :
    mehrwert false 130 100 = 30 ∧ mehrwert true 70 100 = 30 ∧ mehrwert true 130 100 = -30 := by decide

/-- Der Zeitpunkt, auf dessen Wertansätze Beteiligung und Unterschiedsbeträge ermittelt werden. -/
inductive Zeitpunkt where
  /-- Der Erwerb der Anteile. -/
  | erwerbDerAnteile
  /-- Die erstmalige Einbeziehung des assoziierten Unternehmens in den Konzernabschluss. -/
  | erstmaligeEinbeziehung
  /-- Der Zeitpunkt, zu dem das Unternehmen assoziiertes Unternehmen geworden ist (bei Erwerb zu verschiedenen Zeitpunkten). -/
  | assoziiertGeworden
  deriving DecidableEq, Repr

/-- § 264 Abs 3 Satz 1: Zulässige Ermittlungszeitpunkte: bei Erwerb in einem Schritt der Erwerb der Anteile oder die erstmalige Einbeziehung (Wahl, die nach Satz 2 anzugeben ist), bei Erwerb zu verschiedenen
    Zeitpunkten der Zeitpunkt des Assoziiertwerdens.
    @key 10001702/p264/abs3/satz1 -/
def zeitpunkte (erwerbInEinemSchritt : Bool) : List Zeitpunkt :=
  if erwerbInEinemSchritt then [.erwerbDerAnteile, .erstmaligeEinbeziehung] else [.assoziiertGeworden]

theorem assoz_zeitpunkte :
    zeitpunkte true = [.erwerbDerAnteile, .erstmaligeEinbeziehung] ∧ zeitpunkte false = [.assoziiertGeworden] := by decide

/-- Eine Angabe im Konzernanhang zum assoziierten Unternehmen. -/
inductive Anhangangabe where
  /-- Der gewählte Zeitpunkt (Abs 3 Satz 2). -/
  | gewaehlterZeitpunkt
  /-- Die Bewertung des assoziierten Unternehmens wurde nicht angepasst (Abs 5 Satz 2). -/
  | bewertungNichtAngepasst
  deriving DecidableEq, Repr

/-- § 264 Abs 3 Satz 2 und Abs 5 Satz 2: Der gewählte Zeitpunkt ist anzugeben (immer, wenn die Beteiligung nach § 264 bewertet wird); wird die Bewertung eines assoziierten Unternehmens mit abweichenden Methoden
    nicht angepasst, ist auch das anzugeben. Wendet es keine abweichenden Methoden an, besteht nach Abs 5 Satz 2 keine Angabe.
    @key 10001702/p264/abs3/satz2, 10001702/p264/abs5/satz2 -/
def anhangangaben (equityAngewandt abweichendeMethoden bewertungAngepasst : Bool) : List Anhangangabe :=
  if equityAngewandt then
    [Anhangangabe.gewaehlterZeitpunkt] ++ (if abweichendeMethoden && !bewertungAngepasst then [Anhangangabe.bewertungNichtAngepasst] else [])
  else []

theorem assoz_anhang :
    anhangangaben true true false = [.gewaehlterZeitpunkt, .bewertungNichtAngepasst] ∧ anhangangaben true true true = [.gewaehlterZeitpunkt] ∧
    anhangangaben true false false = [.gewaehlterZeitpunkt] ∧ anhangangaben false true false = [] := by decide

/-- § 264 Abs 4 Satz 1: Der Wertansatz der Beteiligung in den Folgejahren: um den Betrag der Eigenkapitalveränderungen, die den dem Mutterunternehmen gehörenden Anteilen entsprechen, zu erhöhen oder zu vermindern;
    auf die Beteiligung entfallende Gewinnausschüttungen sind abzusetzen. `anteiligeEkVeraenderung` ist die Veränderung vor Ausschüttungen (sonst würde die Ausschüttung doppelt abgesetzt; Annahme).
    @key 10001702/p264/abs4/satz1 -/
def folgewert (vorher anteiligeEkVeraenderung ausschuettung : Int) : Int := vorher + anteiligeEkVeraenderung - ausschuettung

theorem assoz_folgewert_beispiele :
    folgewert 1000 200 50 = 1150 ∧ folgewert 1000 (-200) 0 = 800 ∧ folgewert 1000 0 0 = 1000 ∧ folgewert 1000 0 50 = 950 := by decide

/-- Der Anteil der Eigenkapitalveränderung: ob der Betrag dem Anteil des Mutterunternehmens (in Promille) entspricht. -/
theorem assoz_anteil_ek : anteilsbetragKorrekt 60 200 300 = true ∧ anteilsbetragKorrekt 61 200 300 = false := by decide

/-- § 264 Abs 5 Satz 1: Wendet das assoziierte Unternehmen abweichende Bewertungsmethoden an, können abweichend bewertete Vermögensgegenstände oder Schulden für die Zwecke der Abs 1 bis 4 nach den auf den Konzernabschluss
    angewandten Methoden bewertet werden. Die Voraussetzung (abweichende Methoden) ist notwendig; das Ermessen ist nicht modelliert.
    @key 10001702/p264/abs5/satz1 -/
def bewertungAnpassen (abweichendeMethoden : Bool) : Befugnis := befugnis (Wertung.ofBool abweichendeMethoden)

theorem assoz_anpassen : bewertungAnpassen true = .besteht ∧ bewertungAnpassen false = .ausgeschlossen := by decide

/-- § 264 Abs 5 Satz 3: § 256 über die Zwischenergebnisse ist entsprechend anzuwenden, soweit die für die Beurteilung maßgeblichen Sachverhalte bekannt oder zugänglich sind (die Wesentlichkeitsausnahme des § 256 Abs 2 gilt mit).
    Sind sie weder bekannt noch zugänglich, ist die Vorschrift nicht einschlägig.
    @key 10001702/p264/abs5/satz3 -/
def zwischenergebnisAssoziiert (sachverhalteBekannt sachverhalteZugaenglich : Bool) (wesentlich : Wertung) : Anwendung :=
  zwischenergebnis (sachverhalteBekannt || sachverhalteZugaenglich) wesentlich

theorem assoz_zwischenergebnis :
    zwischenergebnisAssoziiert true false .ja = .anzuwenden ∧ zwischenergebnisAssoziiert false true .ja = .anzuwenden ∧
    zwischenergebnisAssoziiert false false .ja = .nichtEinschlaegig ∧ zwischenergebnisAssoziiert true false .nein = .entbehrlich := by decide

/-- § 264 Abs 5 Satz 4: Die Zwischenergebnisse dürfen auch anteilig entsprechend den dem Mutterunternehmen gehörenden Anteilen am Kapital des assoziierten Unternehmens weggelassen werden: Ob der weggelassene Betrag
    dem Anteil (in Promille) am Zwischenergebnis entspricht.
    @key 10001702/p264/abs5/satz4 -/
def anteiligWeggelassenKorrekt (weggelassen zwischenergebnis : Int) (anteilPromille : Nat) : Bool :=
  anteilsbetragKorrekt weggelassen zwischenergebnis anteilPromille

theorem assoz_anteilig_weggelassen :
    anteiligWeggelassenKorrekt 25 100 250 = true ∧ anteiligWeggelassenKorrekt 26 100 250 = false := by decide

/-- Der Abschluss, der dem assoziierten Unternehmen zu Grunde zu legen ist. -/
inductive Grundlage where
  | letzterJahresabschluss
  | konzernabschluss
  deriving DecidableEq, Repr

/-- § 264 Abs 6: Zu Grunde zu legen ist jeweils der letzte Jahresabschluss des assoziierten Unternehmens (Satz 1); stellt es einen Konzernabschluss auf, ist von diesem auszugehen (Satz 2).
    @key 10001702/p264/abs6/satz1, 10001702/p264/abs6/satz2 -/
def grundlage (stelltKonzernabschlussAuf : Bool) : Grundlage :=
  if stelltKonzernabschlussAuf then .konzernabschluss else .letzterJahresabschluss

theorem assoz_grundlage : grundlage true = .konzernabschluss ∧ grundlage false = .letzterJahresabschluss := by decide


/-- Ergänzende Grenzfälle aus dem Mutationstest: Zuordnung bei kleinsten Beträgen beider Vorzeichen. -/
theorem assoz_mutationstest :
    zugeordnet 1 1 = 1 ∧ zugeordnet 1 5 = 1 ∧ zugeordnet 5 1 = 1 ∧ zugeordnet (-1) (-1) = -1 ∧ zugeordnet (-1) (-5) = -1 ∧ zugeordnet (-5) (-1) = -1 ∧
    zugeordnet 100 0 = 0 ∧ zugeordnet (-100) 0 = 0 := by decide

end AustrianLawLean.UGB.AnteilmaessigeKonsolidierungAssoziierte
