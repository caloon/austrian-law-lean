import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Befreiung vom Steuerabzug bei Zinsen und Lizenzgebühren zwischen verbundenen Unternehmen (§ 99a EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 99a (`NOR40115114`).

Ergänzt `EStG.Abzugsteuer` (Abzugsteuer bei beschränkter Steuerpflicht, §§ 98 bis 102): Dort ist die Befreiung nach § 99a als „nicht modelliert“ genannt. § 99a setzt die Zins- und Lizenzgebührenrichtlinie
(Richtlinie 2003/49/EG) um: Zinsen und Lizenzgebühren zwischen verbundenen Unternehmen verschiedener Mitgliedstaaten sind vom Steuerabzug befreit, wenn der Schuldner
und der Nutzungsberechtigte die Voraussetzungen erfüllen, der Schuldner zum Zeitpunkt der Zahlung die Bestätigungen hat und die Mindestbeteiligung seit einem Jahr besteht.
Fehlt Beteiligungsdauer oder Bestätigung, bleibt der Steuerabzug und die Erstattung ist innerhalb von fünf Jahren zu beantragen (Abs 8).

Zitate:
* **§ 99a EStG 1988:**
  * § 99a Abs 1 Satz 1: „Der Schuldner ist von der Verpflichtung zum Steuerabzug von Zinsen und Lizenzgebühren befreit, wenn er entweder eine unbeschränkt steuerpflichtige Körperschaft oder eine Betriebsstätte eines Unternehmens eines anderen Mitgliedstaates ist und wenn der Nutzungsberechtigte ein verbundenes Unternehmen eines anderen Mitgliedstaates oder eine in einem anderen Mitgliedstaat gelegene Betriebsstätte eines verbundenen Unternehmens eines anderen Mitgliedstaates ist.“
  * § 99a Abs 1 Satz 2: „Als Lizenzgebühren gelten Vergütungen jeder Art, die für die Benutzung oder für das Recht auf Benutzung von Urheberrechten an literarischen, künstlerischen oder wissenschaftlichen Werken, einschließlich kinematografischer Filme und Software, von Patenten, Marken, Mustern oder Modellen, Plänen, geheimen Formeln oder Verfahren oder für die Mitteilung gewerblicher, kaufmännischer oder wissenschaftlicher Erfahrungen, sowie für die Benutzung oder das Recht auf Benutzung gewerblicher, kaufmännischer oder wissenschaftlicher Ausrüstungen gezahlt werden.“
  * § 99a Abs 1 Satz 3: „Als Zinsen gelten Einkünfte aus Forderungen jeder Art, auch wenn die Forderungen durch Pfandrechte an Grundstücken gesichert oder mit einer Beteiligung am Gewinn des Schuldners ausgestattet sind, insbesondere Einkünfte aus öffentlichen Anleihen und aus Obligationen einschließlich der damit verbundenen Aufgelder und der Gewinne aus Losanleihen.“
  * § 99a Abs 1 Satz 4: „Zuschläge für verspätete Zahlung gelten nicht als Zinsen.“
  * § 99a Abs 1 Satz 5: „Als Betriebsstätte gilt eine feste Geschäftseinrichtung in einem Mitgliedstaat, in der die Tätigkeit eines Unternehmens eines anderen Mitgliedstaates ganz oder teilweise ausgeführt wird.“
  * § 99a Abs 2: „Zinsen- und Lizenzgebührenzahlungen einer inländischen Betriebsstätte sind nur dann befreit, wenn diese Zinsen und Lizenzgebühren bei ihr eine steuerlich abzugsfähige Betriebsausgabe darstellen.“
  * § 99a Abs 3: „Ein Unternehmen eines anderen Mitgliedstaates der Europäischen Union gilt nur dann als Nutzungsberechtigter, wenn es die Zahlungen zu eigenen Gunsten und nicht als Zwischenträger, etwa als Vertreter, Treuhänder oder Bevollmächtigter für eine andere Person, erhält, und wenn die Forderung, das Recht oder der Gebrauch von Informationen, die Grundlage für Zahlungen von Zinsen oder Lizenzgebühren sind, mit dem empfangenden Unternehmen in einem konkreten Zusammenhang stehen.“
  * § 99a Abs 4 Satz 1: „Eine Betriebsstätte wird als Nutzungsberechtigter der Lizenzgebühren behandelt,“
  * § 99a Abs 4 Z 1: „wenn die Forderung, das Recht oder der Gebrauch von Informationen, die Grundlage für Zahlungen von Zinsen oder Lizenzgebühren sind, mit der Betriebsstätte in einem konkreten Zusammenhang stehen und“
  * § 99a Abs 4 Z 2: „wenn die Zahlungen der Zinsen oder Lizenzgebühren Einkünfte darstellen, auf Grund deren die Betriebsstätte in dem Mitgliedstaat, in dem sie gelegen ist, einer der in Artikel 3 Buchstabe a Ziffer iii der Richtlinie Nr. 2003/49/EG des Rates vom 3. Juni 2003 (ABl. EG Nr. L 157 S 49) in der jeweils geltenden Fassung genannten Steuern bzw. im Fall Belgiens dem … impot des non-résidents/belasting der niet-verblijfhouders … bzw. im Fall Spaniens dem … Impuesto sobre la Renta de no Residentes … bzw. einer mit diesen Steuern identischen oder weitgehend ähnlichen Steuer unterliegt, die nach dem Zeitpunkt des In-Kraft-Tretens der Richtlinie an Stelle der bestehenden Steuern oder ergänzend zu ihnen eingeführt wurde.“
  * § 99a Abs 5 Satz 1: „Als Unternehmen eines anderen Mitgliedstaates gilt jedes Unternehmen, das eine der im Anhang der Richtlinie Nr. 2003/49/EG des Rates vom 3. Juni 2003 (ABl. EG Nr. L 157 S 49 bis 54 in der jeweils geltenden Fassung) angeführten Rechtsformen aufweist und nach dem Steuerrecht des anderen Mitgliedstaates in diesem Mitgliedstaat niedergelassen ist und nicht nach einem zwischen diesem Mitgliedstaat und einem Drittstaat abgeschlossenen Doppelbesteuerungsabkommen als außerhalb der Gemeinschaft niedergelassen gilt.“
  * § 99a Abs 5 Satz 2: „Darüber hinaus muss das Unternehmen einer der in Artikel 3 dieser Richtlinie Nr. 2003/49/EG des Rates vom 3. Juni 2003 (ABl. EG Nr. L 157 S 49) in der jeweils geltenden Fassung angeführten Steuern oder einer weitgehend ähnlichen Steuer, die nach dem 26. Juni 2003 an Stelle der bestehenden Steuern oder ergänzend zu ihnen eingeführt wurde, unterliegen, ohne von ihr befreit zu sein.“
  * § 99a Abs 6 Satz 1: „Als verbundenes Unternehmen gilt jedes Unternehmen, das wenigstens dadurch mit einem zweiten Unternehmen verbunden ist, dass“
  * § 99a Abs 6 Z 1: „das erste Unternehmen unmittelbar mindestens zu einem Viertel in Form von Gesellschaftsrechten am zweiten Unternehmen beteiligt ist oder“
  * § 99a Abs 6 Z 2: „das zweite Unternehmen unmittelbar mindestens zu einem Viertel in Form von Gesellschaftsrechten am ersten Unternehmen beteiligt ist oder“
  * § 99a Abs 6 Z 3: „ein drittes Unternehmen unmittelbar mindestens zu einem Viertel in Form von Gesellschaftsrechten am ersten Unternehmen und am zweiten Unternehmen beteiligt ist.“
  * § 99a Abs 6 Schlussteil Satz 1: „Die Beteiligungen dürfen nur Unternehmen umfassen, die im Gemeinschaftsgebiet niedergelassen sind.“
  * § 99a Abs 6 Schlussteil Satz 2: „Diese Beteiligungserfordernisse müssen zum Zeitpunkt der Zahlung der Zinsen oder der Lizenzgebühren für einen ununterbrochenen Zeitraum von mindestens einem Jahr bestanden haben.“
  * § 99a Abs 7 Satz 1: „Die Befreiung vom Steuerabzug erfolgt nur, wenn der Schuldner bereits zum Zeitpunkt der Zahlung der Zinsen oder der Lizenzgebühren über folgende Bestätigungen verfügt:“
  * § 99a Abs 7 Z 1: „Eine Bestätigung durch die zuständigen Abgabenbehörden des anderen Mitgliedstaates, dass das empfangende Unternehmen in diesem Mitgliedstaat ansässig ist und einer der in Artikel 3 der Richtlinie Nr. 2003/49/EG des Rates vom 3. Juni 2003 (ABl. EG Nr. L 157 S 49) in der jeweils geltenden Fassung angeführten Steuern oder einer weitgehend ähnlichen Steuer, die nach dem Zeitpunkt des In-Kraft-Tretens dieser Richtlinie an Stelle der bestehenden Steuern oder ergänzend zu ihnen eingeführt wurde, unterliegt.“
  * § 99a Abs 7 Z 2: „Ist eine in einem anderen Mitgliedstaat gelegene Betriebsstätte Nutzungsberechtigter der Zinsen oder der Lizenzgebühren, ist zusätzlich durch die Abgabenbehörden dieses Mitgliedstaates das Bestehen der Betriebsstätte und die Tatsache zu bestätigen, dass die Betriebsstätte einer der in Z 1 genannten Steuern unterliegt.“
  * § 99a Abs 7 Z 3 Satz 1: „Eine Bestätigung des empfangenden Unternehmens über die Erfüllung der Mindestbeteilungserfordernisse sowie über die Dauer des Bestehens der Beteiligung.“
  * § 99a Abs 7 Z 3 Satz 2: „Das empfangende Unternehmen hat zu bestätigen, dass es Nutzungsberechtigter im Sinne des Abs. 3 ist.“
  * § 99a Abs 7 Z 3 Satz 3: „Ist eine Betriebsstätte Nutzungsberechtiger der Zinsen oder der Lizenzgebühren, ist die Nutzungsberechtigung im Sinne des Abs. 4 durch die Betriebsstätte zu bestätigen.“
  * § 99a Abs 7 Schlussteil: „Diese Bestätigungen gelten für einen Zeitraum von zwei Jahren ab dem Zeitpunkt der Ausstellung.“
  * § 99a Abs 8 Satz 1: „Wenn zum Zeitpunkt der Zinsen- oder Lizenzgebührenzahlung die Mindestbehaltefrist im Sinne des Abs. 6 noch nicht gegeben war oder der Schuldner noch nicht über die erforderlichen Bestätigungen verfügte, kann das empfangende Unternehmen oder die empfangende Betriebsstätte eine Erstattung bei dem zuständigen Finanzamt binnen fünf Jahren ab dem Zeitpunkt der Zinsen- oder Lizenzgebührenzahlung beantragen.“
  * § 99a Abs 8 Satz 2: „Bei Zutreffen der übrigen Voraussetzungen des Abs. 6 wird die zu viel einbehaltene Quellensteuer innerhalb eines Jahres nach dem ordnungsgemäßen Einlangen des Antrags erstattet.“
  * § 99a Abs 8 Satz 3: „Erfolgt die Erstattung der einbehaltenen Steuer nicht innerhalb dieser Frist, so hat das empfangende Unternehmen bzw. die Betriebsstätte nach Ablauf dieses Jahres Anspruch auf eine Verzinsung der Steuer, wobei § 205 BAO sinngemäß anzuwenden ist.“
  * § 99a Abs 9 Satz 1: „Keine Befreiung von der Verpflichtung zum Steuerabzug besteht jedenfalls bei:“
  * § 99a Abs 9 Z 1: „Zahlungen aus Forderungen, die einen Anspruch auf Beteiligung am Gewinn des Schuldners begründen, oder“
  * § 99a Abs 9 Z 2: „Transaktionen, bei denen davon auszugehen ist, dass der hauptsächliche Beweggrund oder einer der hauptsächlichen Beweggründe die Steuerhinterziehung, die Steuerumgehung oder der Missbrauch ist.“
  * § 99a Abs 9 Schlussteil: „Bestehen zwischen dem Zahler und dem Nutzungsberechtigten von Zinsen oder Lizenzgebühren oder zwischen einem von ihnen und einem Dritten besondere Beziehungen und übersteigt deshalb der Betrag der Zinsen oder der Lizenzgebühren den Betrag, den der Zahler und der Nutzungsberechtigte ohne diese Beziehungen vereinbart hätten, so besteht die Befreiung von der Verpflichtung zum Steuerabzug nur hinsichtlich des letztgenannten Betrages.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 99a (0 Treffer; 0 Treffer heißt nur: unter der Norm „EStG 1988 §99a“ ist im RIS (Justiz) nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.
Die Rechtssätze zu § 99 (Modul `EStG.Abzugsteuer`) betreffen § 99a nicht.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung zu § 99a gefunden).

**Wortlautfragen:**
* Jahrestag (einheitliche Regel im Paket EStG 5): Wo der Text eine Frist mit „binnen“, „innerhalb“, „bis“ oder „mindestens“ nennt, endet sie nach dem Modell am Jahrestag (Lesart nach § 108 Abs 2 BAO, nicht gelesen), und das Ergebnis ist ein sicheres `true` oder `false`. Wo der Text mit „vor Ablauf“, „mehr als“, „Frist von“ oder „nach dem Beginn“ in der Richtung nicht eindeutig ist, ist der Jahrestag `offen` (siehe die anderen Module des Pakets).
* Abs 6 Schlussteil Satz 2 verlangt, die Beteiligungserfordernisse müssten „für einen ununterbrochenen Zeitraum von mindestens einem Jahr bestanden haben“. Das Modell zählt den Jahrestag
  des Beginns als erfüllt (`behaltefristErfuellt`: Zahlungstag nicht vor `beteiligungSeit` plus ein Jahr, Klemmregel bei einem 29. Februar). Ob der Tag des Beginns mitzählt, sagt der Text nicht.
* Abs 7 Schlussteil: Die Bestätigungen „gelten für einen Zeitraum von zwei Jahren ab dem Zeitpunkt der Ausstellung“. Das Modell nimmt den Tag der Ausstellung plus zwei Jahre als letzten gültigen Tag
  (`bestaetigungGueltig`); die Gegenlesart (ein Tag weniger) unterscheidet sich nur am Jahrestag.
* Abs 8 Satz 1 und 2: „binnen fünf Jahren ab dem Zeitpunkt“ und „innerhalb eines Jahres nach dem ordnungsgemäßen Einlangen“ rechnet das Modell mit `Datum.plusJahre`; der Jahrestag ist der letzte Tag (Annahme wie bei den Fristen im Modul `EStG.KapitalertragsteuerAbfuhr`).
* Abs 9 Z 2: Ob der „hauptsächliche Beweggrund“ Steuerhinterziehung, Steuerumgehung oder Missbrauch ist, ist eine Wertung (`Sachverhalt.missbrauch`, Voreinstellung offen).
* Abs 9 Schlussteil: „deshalb“ (der Betrag übersteigt den fremdüblichen Betrag wegen der besonderen Beziehungen) ist ein Tatsachenurteil des Aufrufers (`ueberhoehtWegenBeziehungen`).
* Abs 3 sagt, ein Unternehmen gelte nur dann als Nutzungsberechtigter, wenn es zu eigenen Gunsten und mit konkretem Zusammenhang empfängt; Abs 4 stellt für Betriebsstätten eigene Voraussetzungen auf (Z 1 und Z 2, „und“).

## Befunde

* **Ohne Bestätigungen bleibt der Steuerabzug, aber die Erstattung ist möglich (`ohne_bestaetigung_erstattung`):** Fehlt zum Zeitpunkt der Zahlung eine Bestätigung oder ist die Beteiligung noch kein Jahr alt, ist das Ergebnis `erstattungBeantragen`.
* **Der Missbrauchsvorbehalt schlägt jede Befreiung (`missbrauch_schlaegt_befreiung`):** Steht der Missbrauch fest, gibt es keine Befreiung; ist er offen und sonst alles erfüllt, bleibt das Ergebnis offen.
* **Besondere Beziehungen kürzen die Befreiung auf den fremdüblichen Betrag (`befreiter_betrag_hoechstens_fremdueblich`).**
* **Bestätigungen gelten zwei Jahre (`bestaetigung_gilt_zwei_jahre`):** am Jahrestag der Ausstellung plus zwei Jahre noch, einen Tag später nicht mehr.

**Annahmen:**
* Beträge in Cent, Beteiligungen in Promille des Gesellschaftskapitals (ein Viertel sind 250). Die Zuordnung der Zahlung zu Zinsen oder Lizenzgebühren, die Rechtsform nach dem Anhang der Richtlinie, die Niederlassung, die Besteuerung nach Art 3 der Richtlinie und das Bestehen einer
  Betriebsstätte sind Tatsachen des Aufrufers; das Modell hat weder den Anhang noch Art 3 der Richtlinie 2003/49/EG im Text.
* Bestätigungen: Das Modell nimmt ein einziges Ausstellungsdatum für alle drei Bestätigungen (das älteste, wenn sie verschieden sind).

## Mutationstest

`tools/mutiere.py`, Stand 15. Dezember 2026 (nach der Korrekturrunde): 87 Mutanten, 85 gültig, 85 getötet, 0 überlebt (2 ungültig). Sätze ohne brechenden Mutanten und Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert p99a/abs1/satz2: Begriffsbestimmung „Lizenzgebühren“ (Aufzählung von Rechten und Vergütungen); die Einordnung einer Zahlung als Lizenzgebühr ist Eingabe (`Zahlungsart`), keine Rechenregel
* @nicht-modelliert p99a/abs1/satz3: Begriffsbestimmung „Zinsen“ (Forderungen jeder Art); die Einordnung einer Zahlung als Zinsen ist Eingabe (`Zahlungsart`), keine Rechenregel

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 99a EStG 1988 | `verbunden_grenzen`, `behaltefrist_grenze`, `unternehmen_jedes_merkmal`

namespace AustrianLawLean.EStG.ZinsenLizenzgebuehren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Begriffe: Zahlungsart, Betriebsstätte -/

/-- Die Art der Zahlung. -/
inductive Zahlungsart where
  /-- Zinsen im Sinne des Abs 1 Satz 3. -/
  | zinsen
  /-- Lizenzgebühren im Sinne des Abs 1 Satz 2. -/
  | lizenzgebuehren
  /-- Zuschläge für verspätete Zahlung. -/
  | zuschlagVerspaetung
  /-- Eine andere Zahlung (weder Zinsen noch Lizenzgebühren). -/
  | andere
  deriving DecidableEq, Repr

/-- § 99a Abs 1 Satz 1 und 4: Die Befreiung betrifft Zinsen und Lizenzgebühren; Zuschläge für verspätete Zahlung gelten nicht als Zinsen.
    @key p99a/abs1/satz4 -/
def zinsOderLizenz : Zahlungsart → Bool
  | .zinsen => true
  | .lizenzgebuehren => true
  | .zuschlagVerspaetung => false
  | .andere => false

/-- § 99a Abs 1 Satz 5: Als Betriebsstätte gilt eine feste Geschäftseinrichtung in einem Mitgliedstaat, in der die Tätigkeit eines Unternehmens eines anderen Mitgliedstaates ganz oder teilweise ausgeführt wird.
    @key p99a/abs1/satz5 -/
def istBetriebsstaette (festeGeschaeftseinrichtung imMitgliedstaat taetigkeitAusgefuehrt : Bool) : Bool :=
  festeGeschaeftseinrichtung && imMitgliedstaat && taetigkeitAusgefuehrt

/-- **Satz (jedes Merkmal der Betriebsstätte nötig):** -/
theorem betriebsstaette_jedes_merkmal :
    istBetriebsstaette true true true = true ∧ istBetriebsstaette false true true = false ∧
    istBetriebsstaette true false true = false ∧ istBetriebsstaette true true false = false := by decide

/-! ## Die Beteiligten: Schuldner, Nutzungsberechtigter, Verbindung -/

/-- Der Schuldner der Zinsen oder Lizenzgebühren (Abs 1, 2). -/
inductive Schuldner where
  /-- Eine unbeschränkt steuerpflichtige Körperschaft. -/
  | koerperschaftUnbeschraenkt
  /-- Die (inländische) Betriebsstätte eines Unternehmens eines anderen Mitgliedstaates. -/
  | betriebsstaetteAndererMitgliedstaat
  /-- Ein anderer Schuldner. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Nutzungsberechtigte (Abs 1, 3, 4). -/
inductive Berechtigter where
  /-- Ein (verbundenes) Unternehmen eines anderen Mitgliedstaates. -/
  | unternehmenAndererMitgliedstaat
  /-- Eine in einem anderen Mitgliedstaat gelegene Betriebsstätte eines verbundenen Unternehmens eines anderen Mitgliedstaates. -/
  | betriebsstaetteInAnderemMitgliedstaat
  /-- Ein anderer Nutzungsberechtigter. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Beteiligungsverhältnisse nach Abs 6, in Promille des Kapitals (ein Viertel sind 250). -/
structure Beteiligung where
  /-- Z 1: Beteiligung des ersten Unternehmens am zweiten. -/
  erstesAmZweiten : Nat
  /-- Z 2: Beteiligung des zweiten Unternehmens am ersten. -/
  zweitesAmErsten : Nat
  /-- Z 3: Beteiligung eines dritten Unternehmens am ersten. -/
  drittesAmErsten : Nat
  /-- Z 3: Beteiligung desselben dritten Unternehmens am zweiten. -/
  drittesAmZweiten : Nat
  /-- Schlussteil Satz 1: Alle beteiligten Unternehmen sind im Gemeinschaftsgebiet niedergelassen. -/
  alleImGemeinschaftsgebiet : Bool
  deriving DecidableEq, Repr

/-- § 99a Abs 6 Satz 1, Z 1 bis 3 und Schlussteil Satz 1: Verbunden ist ein Unternehmen, wenn das erste unmittelbar zu mindestens einem Viertel am zweiten beteiligt ist (Z 1), oder das zweite am ersten (Z 2),
    oder ein drittes Unternehmen unmittelbar zu mindestens einem Viertel am ersten **und** am zweiten (Z 3); die Beteiligungen dürfen nur Unternehmen im Gemeinschaftsgebiet umfassen.
    @key p99a/abs6/satz1
    @key p99a/abs6/z1
    @key p99a/abs6/z2
    @key p99a/abs6/z3
    @key p99a/abs6/s1/satz1 -/
def verbunden (b : Beteiligung) : Bool :=
  (250 ≤ b.erstesAmZweiten || 250 ≤ b.zweitesAmErsten || (250 ≤ b.drittesAmErsten && 250 ≤ b.drittesAmZweiten)) && b.alleImGemeinschaftsgebiet

/-- § 99a Abs 6 Schlussteil Satz 2: Die Beteiligungserfordernisse müssen zum Zeitpunkt der Zahlung für einen ununterbrochenen Zeitraum von mindestens einem Jahr bestanden haben (Lesart: der Jahrestag des Beginns zählt).
    @key p99a/abs6/s1/satz2 -/
def behaltefristErfuellt (beteiligungSeit zahlungstag : Datum) : Bool := (beteiligungSeit.plusJahre 1).le zahlungstag

/-- **Satz (Grenzfälle der Verbindung):** Genau ein Viertel genügt (250, nicht 249); Z 3 braucht ein Viertel an beiden; außerhalb des Gemeinschaftsgebiets keine Verbindung. -/
theorem verbunden_grenzen :
    verbunden ⟨250, 0, 0, 0, true⟩ = true ∧ verbunden ⟨249, 0, 0, 0, true⟩ = false ∧
    verbunden ⟨0, 250, 0, 0, true⟩ = true ∧ verbunden ⟨0, 249, 0, 0, true⟩ = false ∧
    verbunden ⟨0, 0, 250, 250, true⟩ = true ∧ verbunden ⟨0, 0, 250, 249, true⟩ = false ∧
    verbunden ⟨0, 0, 249, 250, true⟩ = false ∧ verbunden ⟨1000, 0, 0, 0, false⟩ = false := by decide

/-- **Satz (Behaltefrist, Grenzfall):** Beteiligung seit 15. März 2026: Zahlung am 15. März 2027 erfüllt, am 14. März 2027 nicht; Beteiligung seit 29. Februar 2024: der Jahrestag ist der 28. Februar 2025. -/
theorem behaltefrist_grenze :
    behaltefristErfuellt ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ = true ∧ behaltefristErfuellt ⟨2026, 3, 15⟩ ⟨2027, 3, 14⟩ = false ∧
    behaltefristErfuellt ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩ = true ∧ behaltefristErfuellt ⟨2024, 2, 29⟩ ⟨2025, 2, 27⟩ = false := by decide +kernel

/-- § 99a Abs 3 und 4: Ein Unternehmen ist Nutzungsberechtigter, wenn es die Zahlungen zu eigenen Gunsten (nicht als Zwischenträger) erhält **und** Forderung oder Recht mit ihm in einem konkreten Zusammenhang stehen (Abs 3);
    eine Betriebsstätte, wenn der konkrete Zusammenhang mit ihr besteht (Z 1) **und** die Zahlungen Einkünfte sind, auf Grund deren sie im Sitzmitgliedstaat einer der Steuern nach Art 3 der Richtlinie unterliegt (Z 2).
    Ein anderer Nutzungsberechtigter ist nicht Gegenstand dieser Vorschrift.
    @key p99a/abs3
    @key p99a/abs4/satz1
    @key p99a/abs4/z1
    @key p99a/abs4/z2 -/
def nutzungsberechtigt (b : Berechtigter) (zuEigenenGunsten konkreterZusammenhang betriebsstaetteBesteuert : Bool) : Bool :=
  match b with
  | .unternehmenAndererMitgliedstaat => zuEigenenGunsten && konkreterZusammenhang
  | .betriebsstaetteInAnderemMitgliedstaat => konkreterZusammenhang && betriebsstaetteBesteuert
  | .andere => false

/-- **Satz (Nutzungsberechtigung):** Ein Zwischenträger ist kein Nutzungsberechtigter; die Betriebsstätte braucht zusätzlich die Besteuerung im Sitzmitgliedstaat. -/
theorem nutzungsberechtigung_bedingungen :
    nutzungsberechtigt .unternehmenAndererMitgliedstaat true true false = true ∧
    nutzungsberechtigt .unternehmenAndererMitgliedstaat false true false = false ∧
    nutzungsberechtigt .unternehmenAndererMitgliedstaat true false false = false ∧
    nutzungsberechtigt .betriebsstaetteInAnderemMitgliedstaat false true true = true ∧
    nutzungsberechtigt .betriebsstaetteInAnderemMitgliedstaat false true false = false ∧
    nutzungsberechtigt .betriebsstaetteInAnderemMitgliedstaat false false true = false ∧
    nutzungsberechtigt .andere true true true = false := by decide

/-- § 99a Abs 5: Unternehmen eines anderen Mitgliedstaates ist jedes Unternehmen mit einer Rechtsform des Anhangs der Richtlinie, das nach dem Steuerrecht dieses Mitgliedstaates dort niedergelassen ist und nicht nach einem
    Doppelbesteuerungsabkommen mit einem Drittstaat als außerhalb der Gemeinschaft niedergelassen gilt (Satz 1), und das einer der Steuern nach Art 3 der Richtlinie unterliegt, ohne befreit zu sein (Satz 2).
    @key p99a/abs5/satz1
    @key p99a/abs5/satz2 -/
def unternehmenAndererMitgliedstaat (rechtsformImAnhang niedergelassen alsDrittstaatsansaessigBehandelt unterliegtRichtliniensteuer : Bool) : Bool :=
  rechtsformImAnhang && niedergelassen && !alsDrittstaatsansaessigBehandelt && unterliegtRichtliniensteuer

/-- **Satz (jedes Merkmal nötig):** -/
theorem unternehmen_jedes_merkmal :
    unternehmenAndererMitgliedstaat true true false true = true ∧ unternehmenAndererMitgliedstaat false true false true = false ∧
    unternehmenAndererMitgliedstaat true false false true = false ∧ unternehmenAndererMitgliedstaat true true true true = false ∧
    unternehmenAndererMitgliedstaat true true false false = false := by decide

/-! ## Bestätigungen (Abs 7) -/

/-- § 99a Abs 7 Schlussteil: Die Bestätigungen gelten zwei Jahre ab der Ausstellung (Lesart: letzter Tag ist der Jahrestag nach zwei Jahren).
    @key p99a/abs7/s1 -/
def bestaetigungGueltig (ausgestellt zahlungstag : Datum) : Bool := ausgestellt.le zahlungstag && zahlungstag.le (ausgestellt.plusJahre 2)

/-- **Satz (Geltungsdauer):** Ausgestellt am 10. Mai 2025: gültig bis 10. Mai 2027, am 11. Mai 2027 nicht mehr; vor der Ausstellung nicht. -/
theorem bestaetigung_gilt_zwei_jahre :
    bestaetigungGueltig ⟨2025, 5, 10⟩ ⟨2027, 5, 10⟩ = true ∧ bestaetigungGueltig ⟨2025, 5, 10⟩ ⟨2027, 5, 11⟩ = false ∧
    bestaetigungGueltig ⟨2025, 5, 10⟩ ⟨2025, 5, 10⟩ = true ∧ bestaetigungGueltig ⟨2025, 5, 10⟩ ⟨2025, 5, 9⟩ = false := by decide +kernel

/-- § 99a Abs 7 Satz 1 und Z 1 bis 3: Der Schuldner muss bereits zum Zeitpunkt der Zahlung über die Bestätigungen verfügen: die Ansässigkeit und Besteuerung (Z 1), bei einer Betriebsstätte als Nutzungsberechtigtem zusätzlich deren Bestehen und
    Besteuerung (Z 2), die Bestätigung der Mindestbeteiligung, der Dauer und der Nutzungsberechtigung (Z 3, Satz 1 bis 3), und sie müssen gelten.
    @key p99a/abs7/satz1
    @key p99a/abs7/z1
    @key p99a/abs7/z2
    @key p99a/abs7/z3 -/
def bestaetigungenVorhanden (b : Berechtigter) (z1 z2 z3 : Bool) (ausgestellt zahlungstag : Datum) : Bool :=
  z1 && (b != .betriebsstaetteInAnderemMitgliedstaat || z2) && z3 && bestaetigungGueltig ausgestellt zahlungstag

/-- **Satz (Bestätigungen):** Die Betriebsstättenbestätigung (Z 2) braucht nur, wer eine Betriebsstätte als Nutzungsberechtigten hat; ohne Z 1, Z 3 oder bei abgelaufener Geltung gibt es keine Befreiung. -/
theorem bestaetigungen_bedingungen :
    bestaetigungenVorhanden .unternehmenAndererMitgliedstaat true false true ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = true ∧
    bestaetigungenVorhanden .betriebsstaetteInAnderemMitgliedstaat true false true ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = false ∧
    bestaetigungenVorhanden .betriebsstaetteInAnderemMitgliedstaat true true true ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = true ∧
    bestaetigungenVorhanden .unternehmenAndererMitgliedstaat false false true ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = false ∧
    bestaetigungenVorhanden .unternehmenAndererMitgliedstaat true false false ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = false ∧
    bestaetigungenVorhanden .unternehmenAndererMitgliedstaat true false true ⟨2026, 1, 1⟩ ⟨2028, 1, 2⟩ = false := by decide +kernel

/-! ## Der Sachverhalt und die Befreiung -/

/-- Der Sachverhalt einer Zahlung von Zinsen oder Lizenzgebühren. -/
structure Sachverhalt where
  /-- Art der Zahlung. -/
  art : Zahlungsart
  /-- Der Schuldner. -/
  schuldner : Schuldner
  /-- Abs 2: Die Zahlung ist bei der inländischen Betriebsstätte eine steuerlich abzugsfähige Betriebsausgabe (nur bei einer Betriebsstätte als Schuldner erheblich). -/
  betriebsausgabeBeiBetriebsstaette : Bool
  /-- Der Nutzungsberechtigte. -/
  berechtigter : Berechtigter
  /-- Abs 3: Der Nutzungsberechtigte erhält die Zahlung zu eigenen Gunsten und nicht als Zwischenträger. -/
  zuEigenenGunsten : Bool
  /-- Abs 3, Abs 4 Z 1: Forderung, Recht oder Gebrauch stehen mit dem Empfänger in einem konkreten Zusammenhang. -/
  konkreterZusammenhang : Bool
  /-- Abs 4 Z 2: Die Betriebsstätte unterliegt im Mitgliedstaat ihrer Lage einer Steuer nach Art 3 der Richtlinie. -/
  betriebsstaetteBesteuert : Bool
  /-- Abs 5 Satz 1: Rechtsform des Unternehmens (des Nutzungsberechtigten bzw. des Unternehmens, dessen Betriebsstätte es ist) steht im Anhang der Richtlinie. -/
  rechtsformImAnhang : Bool
  /-- Abs 5 Satz 1: Das Unternehmen ist nach dem Steuerrecht des anderen Mitgliedstaates dort niedergelassen. -/
  niedergelassen : Bool
  /-- Abs 5 Satz 1: Das Unternehmen gilt nach einem Doppelbesteuerungsabkommen mit einem Drittstaat als außerhalb der Gemeinschaft niedergelassen. -/
  alsDrittstaatsansaessigBehandelt : Bool
  /-- Abs 5 Satz 2: Das Unternehmen unterliegt einer der Steuern nach Art 3 der Richtlinie, ohne befreit zu sein. -/
  unterliegtRichtliniensteuer : Bool
  /-- Abs 6: Die Beteiligungsverhältnisse. -/
  beteiligung : Beteiligung
  /-- Beginn der ununterbrochenen Beteiligung (Abs 6 Schlussteil Satz 2). -/
  beteiligungSeit : Datum
  /-- Tag der Zahlung. -/
  zahlungstag : Datum
  /-- Abs 7 Z 1: Bestätigung der Abgabenbehörde des anderen Mitgliedstaates über Ansässigkeit und Besteuerung liegt vor. -/
  bestaetigungZ1 : Bool
  /-- Abs 7 Z 2: Bestätigung über das Bestehen und die Besteuerung der Betriebsstätte liegt vor. -/
  bestaetigungZ2 : Bool
  /-- Abs 7 Z 3: Bestätigung des empfangenden Unternehmens liegt vor. -/
  bestaetigungZ3 : Bool
  /-- Ausstellungstag der (ältesten) Bestätigung. -/
  ausgestellt : Datum
  /-- Abs 9 Z 1: Die Zahlung stammt aus einer Forderung, die einen Anspruch auf Beteiligung am Gewinn des Schuldners begründet. -/
  gewinnbeteiligung : Bool
  /-- Abs 9 Z 2: Hauptsächlicher Beweggrund der Transaktion ist Steuerhinterziehung, Steuerumgehung oder Missbrauch (Wertung). -/
  missbrauch : Wertung := .offen

/-- § 99a Abs 1 Satz 1 und Abs 2: Der Schuldner ist eine unbeschränkt steuerpflichtige Körperschaft oder eine Betriebsstätte eines Unternehmens eines anderen Mitgliedstaates; Zinsen und Lizenzgebühren einer inländischen Betriebsstätte sind nur befreit, wenn
    sie bei ihr abzugsfähige Betriebsausgaben sind.
    @key p99a/abs1/satz1
    @key p99a/abs2 -/
def schuldnerErfuellt (s : Sachverhalt) : Bool :=
  match s.schuldner with
  | .koerperschaftUnbeschraenkt => true
  | .betriebsstaetteAndererMitgliedstaat => s.betriebsausgabeBeiBetriebsstaette
  | .andere => false

/-- Die materiellen Voraussetzungen der Befreiung ohne Behaltefrist, Bestätigungen und Missbrauchsvorbehalt: Zahlungsart, Schuldner (Abs 1, 2), Nutzungsberechtigter (Abs 3, 4, 5), Verbindung (Abs 6) und kein
    Gewinnbeteiligungsanspruch (Abs 9 Z 1). -/
def materiell (s : Sachverhalt) : Bool :=
  zinsOderLizenz s.art && schuldnerErfuellt s &&
  nutzungsberechtigt s.berechtigter s.zuEigenenGunsten s.konkreterZusammenhang s.betriebsstaetteBesteuert &&
  unternehmenAndererMitgliedstaat s.rechtsformImAnhang s.niedergelassen s.alsDrittstaatsansaessigBehandelt s.unterliegtRichtliniensteuer &&
  verbunden s.beteiligung && !s.gewinnbeteiligung

/-- Ausgang der Prüfung der Befreiung. -/
inductive Ausgang where
  /-- Der Steuerabzug entfällt (Abs 1). -/
  | steuerabzugEntfaellt
  /-- Der Steuerabzug bleibt, aber die Erstattung ist binnen fünf Jahren zu beantragen (Abs 8): Behaltefrist oder Bestätigungen fehlten zum Zeitpunkt der Zahlung. -/
  | erstattungBeantragen
  /-- Keine Befreiung nach § 99a. Ob und wie die Zahlung nach § 99 dem Steuerabzug unterliegt, entscheidet diese Vorschrift nicht. -/
  | keineBefreiung
  /-- Offen (der Missbrauchsvorbehalt ist nicht entschieden). -/
  | offen
  deriving DecidableEq, Repr

/-- § 99a Abs 1, 6 bis 9: Die Prüfung der Befreiung. Fehlt eine materielle Voraussetzung oder steht der Missbrauch fest, gibt es keine Befreiung (feststehend schlägt offen); sind die materiellen Voraussetzungen erfüllt, hängt das Weitere
    von Behaltefrist und Bestätigungen ab, und bei offener Missbrauchswertung bleibt das Ergebnis offen.
    @key p99a/abs8/satz1
    @key p99a/abs9/satz1
    @key p99a/abs9/z1
    @key p99a/abs9/z2 -/
def befreiung (s : Sachverhalt) : Ausgang :=
  if !materiell s || s.missbrauch = .ja then .keineBefreiung
  else if s.missbrauch = .offen then .offen
  else if behaltefristErfuellt s.beteiligungSeit s.zahlungstag &&
      bestaetigungenVorhanden s.berechtigter s.bestaetigungZ1 s.bestaetigungZ2 s.bestaetigungZ3 s.ausgestellt s.zahlungstag then .steuerabzugEntfaellt
  else .erstattungBeantragen

/-- Ein vollständiges Beispiel: Eine inländische GmbH zahlt am 1. Juli 2026 Lizenzgebühren an die verbundene Muttergesellschaft in einem anderen Mitgliedstaat (Beteiligung 100 %, seit 1. Jänner 2020, alle Bestätigungen vom 1. Juni 2026). -/
def beispiel : Sachverhalt :=
  { art := .lizenzgebuehren, schuldner := .koerperschaftUnbeschraenkt, betriebsausgabeBeiBetriebsstaette := false,
    berechtigter := .unternehmenAndererMitgliedstaat, zuEigenenGunsten := true, konkreterZusammenhang := true,
    betriebsstaetteBesteuert := false, rechtsformImAnhang := true, niedergelassen := true,
    alsDrittstaatsansaessigBehandelt := false, unterliegtRichtliniensteuer := true,
    beteiligung := ⟨1000, 0, 0, 0, true⟩, beteiligungSeit := ⟨2020, 1, 1⟩, zahlungstag := ⟨2026, 7, 1⟩,
    bestaetigungZ1 := true, bestaetigungZ2 := false, bestaetigungZ3 := true, ausgestellt := ⟨2026, 6, 1⟩,
    gewinnbeteiligung := false, missbrauch := .nein }

/-- **Satz (Grundfall):** Im Beispiel entfällt der Steuerabzug. -/
theorem beispiel_befreit : befreiung beispiel = .steuerabzugEntfaellt := by decide +kernel

/-- **Satz (ohne Bestätigung oder Behaltefrist: Erstattung):** Fehlt die Bestätigung Z 3 oder besteht die Beteiligung erst seit einem halben Jahr, bleibt der Steuerabzug, die Erstattung ist zu beantragen. -/
theorem ohne_bestaetigung_erstattung :
    befreiung { beispiel with bestaetigungZ3 := false } = .erstattungBeantragen ∧
    befreiung { beispiel with beteiligungSeit := ⟨2026, 1, 1⟩ } = .erstattungBeantragen := by decide +kernel

/-- **Satz (Missbrauch schlägt Befreiung, offen bleibt offen):** Steht der Missbrauch fest, keine Befreiung; ist er offen, bleibt das Ergebnis offen; steht fest, dass eine materielle Voraussetzung fehlt, ist es
    „keine Befreiung“, auch wenn der Missbrauch offen ist. -/
theorem missbrauch_schlaegt_befreiung :
    befreiung { beispiel with missbrauch := .ja } = .keineBefreiung ∧ befreiung { beispiel with missbrauch := .offen } = .offen ∧
    befreiung { beispiel with missbrauch := .offen, gewinnbeteiligung := true } = .keineBefreiung := by decide +kernel

/-- **Satz (jede materielle Voraussetzung nötig):** Keine Zinsen oder Lizenzgebühren, ein anderer Schuldner, eine Betriebsstätte ohne Betriebsausgabe, ein anderer Nutzungsberechtigter, ein Zwischenträger,
    ein Unternehmen ohne Rechtsform im Anhang, ohne Niederlassung, als Drittstaatsunternehmen behandelt oder ohne Besteuerung, keine Verbindung und eine Gewinnbeteiligung schließen die Befreiung jeweils aus. -/
theorem jede_materielle_voraussetzung :
    befreiung { beispiel with art := .zuschlagVerspaetung } = .keineBefreiung ∧
    befreiung { beispiel with art := .andere } = .keineBefreiung ∧
    befreiung { beispiel with schuldner := .andere } = .keineBefreiung ∧
    befreiung { beispiel with schuldner := .betriebsstaetteAndererMitgliedstaat, betriebsausgabeBeiBetriebsstaette := false } = .keineBefreiung ∧
    befreiung { beispiel with schuldner := .betriebsstaetteAndererMitgliedstaat, betriebsausgabeBeiBetriebsstaette := true } = .steuerabzugEntfaellt ∧
    befreiung { beispiel with berechtigter := .andere } = .keineBefreiung ∧
    befreiung { beispiel with zuEigenenGunsten := false } = .keineBefreiung ∧
    befreiung { beispiel with rechtsformImAnhang := false } = .keineBefreiung ∧
    befreiung { beispiel with niedergelassen := false } = .keineBefreiung ∧
    befreiung { beispiel with alsDrittstaatsansaessigBehandelt := true } = .keineBefreiung ∧
    befreiung { beispiel with unterliegtRichtliniensteuer := false } = .keineBefreiung ∧
    befreiung { beispiel with beteiligung := ⟨249, 249, 249, 249, true⟩ } = .keineBefreiung ∧
    befreiung { beispiel with gewinnbeteiligung := true } = .keineBefreiung := by decide +kernel

/-! ## Abs 8 und Abs 9 Schlussteil: Erstattung, Verzinsung, fremdüblicher Betrag -/

/-- § 99a Abs 8 Satz 1: Der Antrag auf Erstattung kann binnen fünf Jahren ab dem Zeitpunkt der Zahlung gestellt werden (Lesart: der Jahrestag ist noch rechtzeitig). -/
def erstattungsantragRechtzeitig (zahlungstag antragstag : Datum) : Bool := antragstag.le (zahlungstag.plusJahre 5)

/-- § 99a Abs 8 Satz 2 und 3: Die zu viel einbehaltene Steuer ist innerhalb eines Jahres nach dem ordnungsgemäßen Einlangen des Antrags zu erstatten; wird nicht innerhalb dieser Frist erstattet, besteht nach Ablauf des
    Jahres Anspruch auf Verzinsung (§ 205 BAO sinngemäß; der Zinssatz ist nicht modelliert).
    @key p99a/abs8/satz2
    @key p99a/abs8/satz3 -/
def verzinsungsanspruch (einlangen erstattet : Datum) : Bool := !(erstattet.le (einlangen.plusJahre 1))

/-- **Satz (Grenzen der Fristen):** Zahlung am 1. Juli 2026: Antrag bis 1. Juli 2031 rechtzeitig, am 2. Juli 2031 nicht; Antrag eingelangt am 1. Oktober 2026: Erstattung bis 1. Oktober 2027 zinsfrei, am 2. Oktober 2027 mit Verzinsungsanspruch. -/
theorem erstattung_fristen :
    erstattungsantragRechtzeitig ⟨2026, 7, 1⟩ ⟨2031, 7, 1⟩ = true ∧ erstattungsantragRechtzeitig ⟨2026, 7, 1⟩ ⟨2031, 7, 2⟩ = false ∧
    verzinsungsanspruch ⟨2026, 10, 1⟩ ⟨2027, 10, 1⟩ = false ∧ verzinsungsanspruch ⟨2026, 10, 1⟩ ⟨2027, 10, 2⟩ = true := by decide +kernel

/-- § 99a Abs 9 Schlussteil: Bestehen zwischen Zahler und Nutzungsberechtigtem (oder einem von ihnen und einem Dritten) besondere Beziehungen und übersteigt deshalb der Betrag den Betrag, den sie ohne diese Beziehungen vereinbart hätten,
    besteht die Befreiung nur hinsichtlich des letztgenannten Betrages (des fremdüblichen).
    @key p99a/abs9/s1 -/
def befreiterBetrag (gezahlt fremdueblich : Nat) (ueberhoehtWegenBeziehungen : Bool) : Nat :=
  if ueberhoehtWegenBeziehungen && fremdueblich < gezahlt then fremdueblich else gezahlt

/-- **Satz (nie mehr als gezahlt, nie mehr als fremdüblich bei Überhöhung):** -/
theorem befreiter_betrag_hoechstens_fremdueblich (g f : Nat) :
    befreiterBetrag g f true ≤ g ∧ (f < g → befreiterBetrag g f true = f) ∧ befreiterBetrag g f false = g := by
  refine ⟨?_, ?_, ?_⟩
  · unfold befreiterBetrag
    by_cases h : f < g <;> simp [h] <;> omega
  · intro h
    unfold befreiterBetrag
    simp [h]
  · unfold befreiterBetrag
    simp

/-- **Satz (Zahlungsarten):** Zinsen und Lizenzgebühren sind erfasst, Verspätungszuschläge und andere Zahlungen nicht. -/
theorem zahlungsarten :
    zinsOderLizenz .zinsen = true ∧ zinsOderLizenz .lizenzgebuehren = true ∧ zinsOderLizenz .zuschlagVerspaetung = false ∧ zinsOderLizenz .andere = false := by decide

end AustrianLawLean.EStG.ZinsenLizenzgebuehren
