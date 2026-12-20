import AustrianLawLean.StPO.AufbereitungAuswertungDaten
import AustrianLawLean.StPO.Beschluesse

/-!
# Einsicht in die Ergebnisse, Vernichtung und Verwendung als Beweismittel bei Überwachung (§§ 139, 140 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 139 (`NOR40093935`), § 140 (`NOR40202520`).

Das Modul rechnet, **wer die Ergebnisse einer Ermittlungsmaßnahme nach den §§ 135 und 136 einsehen darf und wie weit** (§ 139 Abs 1 und 2), **wann weitere Ergebnisse zu übertragen und wann Ergebnisse zu vernichten sind** (§ 139 Abs 3 und 4) sowie **wann Ergebnisse als Beweismittel verwendet werden dürfen und wann ein gesonderter Akt anzulegen ist** (§ 140). Die Begriffe stehen in `StPO.Ueberwachung` (§ 134), die entsprechenden Regeln für Daten nach der Beschlagnahme in `StPO.AufbereitungAuswertungDaten` (§§ 115i und 115j); der Weg zur Vernichtung nach Beschwerde steht in `StPO.Beschluesse` (§ 89 Abs 4).

Zitate:
* **§ 139 StPO:**
  * § 139 Abs 1 Satz 1: „Dem Beschuldigten ist zu ermöglichen, die gesamten Ergebnisse (§ 134 Z 5) einzusehen und anzuhören.“
  * § 139 Abs 1 Satz 2: „Soweit berechtigte Interessen Dritter dies erfordern, hat die Staatsanwaltschaft jedoch Teile der Ergebnisse, die nicht für das Verfahren von Bedeutung sind, von der Kenntnisnahme durch den Beschuldigten auszunehmen.“
  * § 139 Abs 1 Satz 3: „Dies gilt nicht, soweit während der Hauptverhandlung von den Ergebnissen Gebrauch gemacht wird.“
  * § 139 Abs 2 Satz 1: „Die von der Durchführung der Ermittlungsmaßnahme betroffenen Personen haben das Recht, die Ergebnisse insoweit einzusehen, als ihre Daten einer Nachrichtenübermittlung, für sie bestimmte oder von ihnen ausgehende Nachrichten oder von ihnen geführte Gespräche oder Bilder, auf denen sie dargestellt sind, betroffen sind.“
  * § 139 Abs 2 Satz 2: „Über dieses und das ihnen nach Abs. 4 zustehende Recht sind diese Personen, sofern ihre Identität bekannt oder ohne besonderen Verfahrensaufwand feststellbar ist, von der Staatsanwaltschaft zu informieren.“
  * § 139 Abs 3: „Auf Antrag des Beschuldigten sind weitere Ergebnisse in Bild- oder Schriftform zu übertragen, wenn diese für das Verfahren von Bedeutung sind und ihre Verwendung als Beweismittel zulässig ist (§§ 140 Abs. 1, 144, 157 Abs. 2).“
  * § 139 Abs 4 Satz 1: „Auf Antrag des Beschuldigten oder von Amts wegen sind Ergebnisse der Ermittlungsmaßnahme zu vernichten, wenn diese für ein Strafverfahren nicht von Bedeutung sein können oder als Beweismittel nicht verwendet werden dürfen.“
  * § 139 Abs 4 Satz 2: „Dieses Antragsrecht steht auch den von der Ermittlungsmaßnahme Betroffenen zu, insoweit für sie bestimmte oder von ihnen ausgehende Nachrichten oder Bilder, auf denen sie dargestellt sind, oder von ihnen geführte Gespräche betroffen sind.“
* **§ 140 StPO:**
  * § 140 Abs 1 Satz 1: „Als Beweismittel dürfen Ergebnisse (§ 134 Z 5), bei sonstiger Nichtigkeit nur verwendet werden,“
  * § 140 Abs 1 Z 1: „wenn die Voraussetzungen für die Ermittlungsmaßnahme nach § 136 Abs. 1 Z 1 vorlagen,“
  * § 140 Abs 1 Z 2: „wenn die Ermittlungsmaßnahme nach § 135 oder § 136 Abs. 1 Z 2 oder 3 oder Abs. 3 rechtmäßig angeordnet und bewilligt wurde (§ 137), und“
  * § 140 Abs 1 Z 3: „in den Fällen des § 136 Abs. 1 Z 2 und 3 nur zum Nachweis eines Verbrechens (§ 17 Abs. 1 StGB),“
  * § 140 Abs 1 Z 4: „in den Fällen der § 135 Abs. 1, Abs. 2 Z 2, 3 und 4, Abs. 2a, Abs. 3 Z 2 bis 4 nur zum Nachweis einer vorsätzlich begangenen strafbaren Handlung, derentwegen die Ermittlungsmaßnahme angeordnet wurde oder hätte angeordnet werden können.“
  * § 140 Abs 2 Satz 1: „Ergeben sich bei Prüfung der Ergebnisse Hinweise auf die Begehung einer anderen strafbaren Handlung als derjenigen, die Anlass zur Überwachung gegeben hat, so ist mit diesem Teil der Ergebnisse ein gesonderter Akt anzulegen, soweit die Verwendung als Beweismittel zulässig ist (Abs. 1, § 144, § 157 Abs. 2).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 139: 8 Treffer, § 140: 4 Treffer). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: RS0027491, RS0116050, RS0097346, RS0072916, RS0097365, RS0097350, RS0095855, RS0097356, RS0086750 und RS0112416 (alle zu den früheren §§ 139 und 140 StPO über die Hausdurchsuchung, die Voruntersuchung und die Begründung des Hausdurchsuchungsbefehls; die heutigen §§ 139 und 140 regeln die Ergebnisse der Überwachung, daher keine Rechenregel).

* § 140, OGH **RS0129378** (`ECLI:AT:OGH0002:2014:RS0129378`, 15Os32/14s; 2014-03-26): »Das in § 140 Abs 1 StPO für die in § 134 Z 5 StPO genannten Ergebnisse bestimmter Ermittlungsmaßnahmen normierte ‑ auch im Rahmen der Begründung des der Festnahme oder Untersuchungshaft eines Beschuldigten zu Grunde liegenden Tatverdachts zu beachtende ‑ Beweisverwertungsverbot hindert nicht, diese zum Anlass weiterer Erhebungen zu nehmen und die Ergebnisse dieser Erhebungen als Beweismittel zu verwerten.«

## Spannungen

### Wortlaut: Ergebnisse „bei sonstiger Nichtigkeit nur verwendet werden“; Rechtssatz: das Verwertungsverbot hindert nicht, die Ergebnisse zum Anlass weiterer Erhebungen zu nehmen
**Art:** Ergänzung

**Wortlaut:** § 140 Abs 1 Satz 1 „Als Beweismittel dürfen Ergebnisse (§ 134 Z 5), bei sonstiger Nichtigkeit nur verwendet werden,“ (NOR40202520)

**Rechtsprechung:** OGH RS0129378 (`ECLI:AT:OGH0002:2014:RS0129378`), 2014: »Das in § 140 Abs 1 StPO für die in § 134 Z 5 StPO genannten Ergebnisse bestimmter Ermittlungsmaßnahmen normierte ‑ auch im Rahmen der Begründung des der Festnahme oder Untersuchungshaft eines Beschuldigten zu Grunde liegenden Tatverdachts zu beachtende ‑ Beweisverwertungsverbot hindert nicht, diese zum Anlass weiterer Erhebungen zu nehmen und die Ergebnisse dieser Erhebungen als Beweismittel zu verwerten.«

**Modell:** Das Gesetz sagt zur Verwendung als Anlass weiterer Erhebungen und zur Begründung des Tatverdachts bei Festnahme und Untersuchungshaft nichts. `verwendungDerErgebnisse` rechnet beide Lesarten: Die Ausdehnung des Verbots auf die Begründung des Tatverdachts bei Festnahme und Untersuchungshaft ist die Eingabe rechtssatzAnwenden (`ja` Rechtssatz, `nein` Wortlaut, `offen`); dass das Verbot nicht hindert, die Ergebnisse zum Anlass weiterer Erhebungen zu nehmen und deren Ergebnisse zu verwerten, sagt der Rechtssatz nur negativ: Das Modell rechnet es als ‚nicht geregelt‘ (kein Verbot aus Abs 1, aber auch kein eigenes Recht) (`ergebnisse_verwendung_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Bei sonstiger Nichtigkeit‘ (§ 140 Abs 1 Satz 1):** Das Modell rechnet nur, ob ein Nichtigkeitsgrund vorliegt (Verwendung trotz Verbots, `nichtigkeitDerVerwendung`); wie die Nichtigkeit geltend gemacht wird, steht nicht im Modul.
* **‚Z 1 und Z 2 nebeneinander‘ (§ 140 Abs 1):** Z 1 betrifft die Überwachung nach § 136 Abs 1 Z 1 (Entführung), Z 2 die Überwachung und Auskünfte nach § 135 und § 136 Abs 1 Z 2 oder 3 oder Abs 3; Z 3 und Z 4 schränken den Zweck der Verwendung ein. § 136 Abs 1 Z 1 steht in Z 2 nicht. Ob deshalb die Überwachung nach Z 1 keine Anordnung und Bewilligung braucht (so die erste Lesart) oder die ‚und‘-Verbindung von Z 2 und Z 3 auch Z 1 erfasst, sagt der Text nicht: Das Modell führt beide Lesarten als Eingabe entfuehrungNurNachZ1 (`beweismittelVerwendbar`).
* **‚Dies gilt nicht, soweit während der Hauptverhandlung von den Ergebnissen Gebrauch gemacht wird‘ (§ 139 Abs 1 Satz 3):** Das Modell bezieht ‚Dies‘ auf das Ausnehmen nach Satz 2: Wird in der Hauptverhandlung von einem Teil der Ergebnisse Gebrauch gemacht, besteht die Pflicht, ihn von der Kenntnisnahme auszunehmen, nicht (`ausgeschlossen`, ausdrücklich ‚gilt nicht‘). ‚Soweit‘ und ‚Teile‘ wirken je Teil: `teileAuszunehmen` führt die Folge für jeden Teil gesondert.
* **‚Soweit‘, ‚insoweit … als‘ ohne ‚nur‘ (§ 139 Abs 1 Satz 2, Abs 2 Satz 1, Abs 4 Satz 2, § 140 Abs 2 Satz 1):** einheitlich hinreichende Bedingung, bei Fehlen ‚nicht geregelt‘; `ausgeschlossen` nur bei ‚nur‘ (§ 140 Abs 1) und ausdrücklichem ‚gilt nicht‘ (§ 139 Abs 1 Satz 3).
* **‚Sofern ihre Identität bekannt oder ohne besonderen Verfahrensaufwand feststellbar ist‘ (§ 139 Abs 2 Satz 2):** Das Modell rechnet die Pflicht, wenn eines von beiden erfüllt ist (Kleene-„oder“); sind beide nicht erfüllt, sagt der Satz nichts (nicht geregelt).
* **‚Soweit … zulässig ist‘ (§ 140 Abs 2 Satz 1):** Das Modell rechnet die Pflicht zum gesonderten Akt, wenn ein Hinweis auf eine andere strafbare Handlung vorliegt und die Verwendung als Beweismittel zulässig ist; ist sie es nicht, sagt der Absatz nichts (nicht geregelt, wie bei § 115j Abs 2).

## Befunde

* **Einsicht (`ergebnisse_einsicht_beispiele`):** Der Beschuldigte kann die gesamten Ergebnisse einsehen und anhören; Teile, die für das Verfahren nicht von Bedeutung sind, nimmt die Staatsanwaltschaft aus, soweit berechtigte Interessen Dritter es erfordern, außer wenn in der Hauptverhandlung von ihnen Gebrauch gemacht wird; die betroffenen Personen haben das Recht zur Einsicht insoweit, als ihre Daten, Nachrichten, Gespräche oder Bilder betroffen sind, und sind darüber zu informieren (Brücke `information_wie_115i`).
* **Weitere Ergebnisse und Vernichtung (`uebertragung_vernichtung_beispiele`, `vernichtung_nach_beschwerde`):** Auf Antrag des Beschuldigten sind weitere Ergebnisse in Bild- oder Schriftform zu übertragen, wenn sie von Bedeutung sind und verwendet werden dürfen (Brücke `uebertragung_wie_115i`); Ergebnisse sind zu vernichten, wenn sie für ein Strafverfahren nicht von Bedeutung sein können oder nicht als Beweismittel verwendet werden dürfen; das Antragsrecht haben der Beschuldigte und die Betroffenen insoweit; nach stattgebender Beschwerde ordnet das Gericht die Vernichtung nach § 89 Abs 4 an (`Beschluesse.vernichtungAnzuordnen`).
* **Verwendung (`ergebnisse_verwendung_beispiele`):** Die Ergebnisse dürfen nur verwendet werden (nach RS0129378 gilt das Verbot auch für die Begründung des Tatverdachts bei Festnahme und Untersuchungshaft, als Lesart; es hindert nicht, sie zum Anlass weiterer Erhebungen zu nehmen), wenn die Voraussetzungen der jeweiligen Maßnahme vorlagen, sie rechtmäßig angeordnet und bewilligt wurde (außer bei der Überwachung nach § 136 Abs 1 Z 1) und nur zum Nachweis eines Verbrechens (§ 136 Abs 1 Z 2 und 3) oder einer vorsätzlich begangenen Straftat, derentwegen die Maßnahme angeordnet wurde oder hätte angeordnet werden können (die genannten Fälle des § 135); sonst ist die Verwendung ausgeschlossen; die Verwendung trotz Verbots ist ein Nichtigkeitsgrund.
* **Gesonderter Akt (`gesonderter_akt_beispiele`, `gesonderter_akt_wie_115j`):** Ergeben sich Hinweise auf eine andere strafbare Handlung als die, die Anlass zur Überwachung gegeben hat, ist mit diesem Teil der Ergebnisse ein gesonderter Akt anzulegen, soweit die Verwendung zulässig ist.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Ob ein Fall des § 135 in der Aufzählung der Z 4 steht (Abs 1, Abs 2 Z 2, 3 und 4, Abs 2a, Abs 3 Z 2 bis 4), entscheidet die Eingabe `Massnahme` (`paragraph135ZNr4` oder `paragraph135Uebrige`); das Modul prüft die Einordnung nicht. Die Rechtmäßigkeit der Anordnung und der Bewilligung ist eine Wertung (`StPO.Ueberwachung.pruefe` liefert sie in der Form von `Ergebnis`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-05.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 30 Mutanten, 29 gültig, 24 getötet, 5 überlebt, 1 ungültig. Die 5 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig). Satz ohne brechenden Mutanten: `vernichtung_nach_beschwerde` (Brücke in `Beschluesse.vernichtungAnzuordnen`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`), außer den ausdrücklich als nicht modelliert angeführten. Nicht abgebildet sind innerhalb der Stellen:

* @nicht-modelliert p140/abs2/satz2: Der Eintrag besagt nur, dass Abs 3 aufgehoben ist (Anmerkung zu BGBl. I Nr. 204/2013); er enthält keine Norm.
* Die Form der Übertragung (‚Bild- oder Schriftform‘, § 139 Abs 3), der Inhalt der Information (§ 139 Abs 2 Satz 2), die Verweise auf § 144 und § 157 Abs 2 (Verwendung als Beweismittel, Ausnahmen für Berufsgeheimnisse; diese Paragraphen gehören zu späteren Paketen und sind noch nicht modelliert, die Brücken sind Folgearbeit) und die Berufung auf die Nichtigkeit im Verfahren.
* Die Begriffe ‚berechtigte Interessen Dritter‘ und ‚von Bedeutung sein können‘ sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 139, 140 StPO, OGH RS0129378 | `ergebnisse_einsicht_beispiele`, `information_wie_115i`, `uebertragung_wie_115i`, `uebertragung_vernichtung_beispiele`, `vernichtung_nach_beschwerde`, `ergebnisse_verwendung_beispiele`, `gesonderter_akt_beispiele`, `gesonderter_akt_wie_115j`

namespace AustrianLawLean.StPO.ErgebnisseEinsichtVerwendung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.AufbereitungAuswertungDaten (Betroffener)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Einsicht und Information (§ 139 Abs 1 und 2) -/

/-- § 139 Abs 1 Satz 1: Dem Beschuldigten ist zu ermöglichen, die gesamten Ergebnisse (§ 134 Z 5) einzusehen und anzuhören: `besteht` für den Beschuldigten; für andere Personen sagt der Satz nichts (`nichtGeregelt`; die Betroffenen regelt Abs 2).
    * @key p139/abs1/satz1 -/
def einsichtUndAnhoerenDesBeschuldigten : Betroffener → Ausgang
  | .beschuldigter => .besteht
  | _ => .nichtGeregelt

/-- Ein Teil der Ergebnisse, über den die Staatsanwaltschaft nach § 139 Abs 1 Satz 2 und 3 entscheidet: Die Voraussetzungen und der Gebrauch in der Hauptverhandlung gelten je Teil (‚soweit‘, ‚Teile der Ergebnisse‘). -/
structure Teil where
  /-- Berechtigte Interessen Dritter erfordern es, den Teil auszunehmen. -/
  berechtigteInteressenDritterErfordern : Wertung
  /-- Der Teil ist für das Verfahren von Bedeutung. -/
  fuerDasVerfahrenVonBedeutung : Wertung
  /-- Von dem Teil wird während der Hauptverhandlung Gebrauch gemacht. -/
  gebrauchInDerHauptverhandlung : Bool
  deriving DecidableEq, Repr

/-- § 139 Abs 1 Satz 2 und 3 für einen Teil: Soweit berechtigte Interessen Dritter dies erfordern, hat die Staatsanwaltschaft Teile der Ergebnisse, die nicht für das Verfahren von Bedeutung sind, von der Kenntnisnahme durch den Beschuldigten auszunehmen (Satz 2: hinreichend, beide Voraussetzungen zusammen). „Dies gilt nicht, soweit während der Hauptverhandlung von den Ergebnissen Gebrauch gemacht wird“ (Satz 3): dann besteht die Pflicht für diesen Teil nicht (`ausgeschlossen`, ausdrücklich ‚gilt nicht‘). Lesart: ‚Dies‘ ist das Ausnehmen nach Satz 2; ‚soweit‘ wirkt je Teil (`teileAuszunehmen`).
    * @key p139/abs1/satz2
    * @key p139/abs1/satz3 -/
def teilAuszunehmen (t : Teil) : Ausgang :=
  if t.gebrauchInDerHauptverhandlung then .ausgeschlossen
  else vonWertungHinreichend (Wertung.und t.berechtigteInteressenDritterErfordern (Wertung.nicht t.fuerDasVerfahrenVonBedeutung))

/-- § 139 Abs 1 Satz 2 und 3 für die Ergebnisse insgesamt: Das ‚soweit‘ rechnet je Teil; das Ergebnis führt für jeden Teil die Folge (`teilAuszunehmen`), sodass die Pflicht für einzelne Teile bestehen kann und für andere nicht.
    * @key p139/abs1/satz2
    * @key p139/abs1/satz3 -/
def teileAuszunehmen (teile : List Teil) : List Ausgang := teile.map teilAuszunehmen

/-- § 139 Abs 2 Satz 1: Die von der Durchführung der Ermittlungsmaßnahme betroffenen Personen haben das Recht, die Ergebnisse insoweit einzusehen, als ihre Daten einer Nachrichtenübermittlung, für sie bestimmte oder von ihnen ausgehende Nachrichten oder von ihnen geführte Gespräche oder Bilder, auf denen sie dargestellt sind, betroffen sind: `besteht` für die Betroffenen im Umfang ihrer Daten, Nachrichten, Gespräche oder Bilder; darüber hinaus sagt der Satz nichts (`nichtGeregelt`, ‚insoweit … als‘ ohne ‚nur‘: kein Ausschluss); für die anderen ebenso (`nichtGeregelt`).
    * @key p139/abs2/satz1 -/
def einsichtDerBetroffenen (p : Betroffener) (soweitIhreDatenNachrichtenGespraecheOderBilderBetroffenSind : Bool) : Ausgang :=
  match p with
  | .vonDerAuswertungBetroffene => if soweitIhreDatenNachrichtenGespraecheOderBilderBetroffenSind then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- § 139 Abs 2 Satz 2: Über das Einsichtsrecht und das Antragsrecht nach Abs 4 sind die Betroffenen, sofern ihre Identität bekannt oder ohne besonderen Verfahrensaufwand feststellbar ist, von der Staatsanwaltschaft zu informieren: Pflicht, wenn eines von beiden erfüllt ist (Kleene-„oder“, `besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p139/abs2/satz2 -/
def informationspflicht (identitaetBekannt : Bool) (ohneBesonderenAufwandFeststellbar : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder (Wertung.ofBool identitaetBekannt) ohneBesonderenAufwandFeststellbar)

/-- Brücke: Die Information nach § 139 Abs 2 Satz 2 rechnet wie die nach § 115i Abs 4 Satz 3 (`AufbereitungAuswertungDaten.informationspflicht`, gleicher Wortlaut der Voraussetzung). -/
theorem information_wie_115i :
    informationspflicht true .nein = AustrianLawLean.StPO.AufbereitungAuswertungDaten.informationspflicht true .nein ∧
    informationspflicht false .ja = AustrianLawLean.StPO.AufbereitungAuswertungDaten.informationspflicht false .ja ∧
    informationspflicht false .nein = AustrianLawLean.StPO.AufbereitungAuswertungDaten.informationspflicht false .nein ∧
    informationspflicht false .offen = AustrianLawLean.StPO.AufbereitungAuswertungDaten.informationspflicht false .offen := by
  decide

/-- Beispiele zur Einsicht: Der Beschuldigte darf einsehen; andere nicht kraft Abs 1; die Betroffenen haben die Einsicht im Umfang ihrer Daten (darüber hinaus sagt der Satz nichts); Teile werden je Teil ausgenommen bei berechtigten Interessen Dritter und fehlender Bedeutung, nicht aber bei Gebrauch in der Hauptverhandlung (das ‚soweit‘ wirkt je Teil); die Information bei bekannter oder feststellbarer Identität. -/
theorem ergebnisse_einsicht_beispiele :
    einsichtUndAnhoerenDesBeschuldigten .beschuldigter = .besteht ∧ einsichtUndAnhoerenDesBeschuldigten .opfer = .nichtGeregelt ∧
    einsichtUndAnhoerenDesBeschuldigten .andere = .nichtGeregelt ∧
    teilAuszunehmen ⟨.ja, .nein, false⟩ = .besteht ∧ teilAuszunehmen ⟨.nein, .nein, false⟩ = .nichtGeregelt ∧ teilAuszunehmen ⟨.ja, .ja, false⟩ = .nichtGeregelt ∧
    teilAuszunehmen ⟨.ja, .nein, true⟩ = .ausgeschlossen ∧ teilAuszunehmen ⟨.offen, .nein, false⟩ = .offen ∧
    teileAuszunehmen [⟨.ja, .nein, false⟩, ⟨.ja, .nein, true⟩, ⟨.ja, .ja, false⟩, ⟨.nein, .nein, false⟩, ⟨.offen, .nein, false⟩] = [.besteht, .ausgeschlossen, .nichtGeregelt, .nichtGeregelt, .offen] ∧
    teileAuszunehmen [] = [] ∧
    einsichtDerBetroffenen .vonDerAuswertungBetroffene true = .besteht ∧ einsichtDerBetroffenen .vonDerAuswertungBetroffene false = .nichtGeregelt ∧
    einsichtDerBetroffenen .beschuldigter true = .nichtGeregelt ∧ einsichtDerBetroffenen .andere true = .nichtGeregelt ∧
    informationspflicht true .nein = .besteht ∧ informationspflicht false .ja = .besteht ∧ informationspflicht false .nein = .nichtGeregelt ∧
    informationspflicht false .offen = .offen := by
  decide

/-! ## Verwendung als Beweismittel (§ 140) -/

/-- Die Art der Ermittlungsmaßnahme für § 140 Abs 1. -/
inductive Massnahme where
  /-- Überwachung nach § 136 Abs 1 Z 1 (Entführung). -/
  | ueberwachungParagraph136Abs1Z1
  /-- Überwachung nach § 136 Abs 1 Z 2. -/
  | ueberwachungParagraph136Abs1Z2
  /-- Überwachung nach § 136 Abs 1 Z 3. -/
  | ueberwachungParagraph136Abs1Z3
  /-- Optische Überwachung nach § 136 Abs 3. -/
  | ueberwachungParagraph136Abs3
  /-- Die in Z 4 genannten Fälle des § 135: Abs 1, Abs 2 Z 2, 3 und 4, Abs 2a, Abs 3 Z 2 bis 4. -/
  | paragraph135ZNr4
  /-- Die übrigen Fälle des § 135. -/
  | paragraph135Uebrige
  deriving DecidableEq, Repr

/-- § 140 Abs 1 Satz 1 mit Z 1 bis 4: Als Beweismittel dürfen Ergebnisse (§ 134 Z 5) bei sonstiger Nichtigkeit nur verwendet werden, (Z 1) wenn die Voraussetzungen der Überwachung nach § 136 Abs 1 Z 1 vorlagen, (Z 2) wenn die Maßnahme nach § 135 oder § 136 Abs 1 Z 2 oder 3 oder Abs 3 rechtmäßig angeordnet und bewilligt wurde (§ 137), und (Z 3) in den Fällen des § 136 Abs 1 Z 2 und 3 nur zum Nachweis eines Verbrechens, (Z 4) in den Fällen des § 135 Abs 1, Abs 2 Z 2, 3 und 4, Abs 2a, Abs 3 Z 2 bis 4 nur zum Nachweis einer vorsätzlich begangenen strafbaren Handlung, derentwegen die Maßnahme angeordnet wurde oder hätte angeordnet werden können. Notwendige Bedingungen („nur“): Fehlt eine, ist die Verwendung `ausgeschlossen`; sind alle erfüllt, folgt daraus allein nichts (`nichtGeregelt`; § 144 und § 157 Abs 2 bleiben); offen bleibt `offen`. **Lesart (Wortlautfrage):** Ob die Überwachung nach § 136 Abs 1 Z 1 nur Z 1 braucht, weil Z 2 sie nicht nennt (`entfuehrungNurNachZ1` `ja`), oder auch rechtmäßig angeordnet und bewilligt sein muss, weil Z 1 und Z 2 mit ‚und‘ verbunden sein können (`nein`), sagt der Text nicht; `offen` bleibt `offen`.
    * @key p140/abs1/satz1
    * @key p140/abs1/z1
    * @key p140/abs1/z2
    * @key p140/abs1/z3
    * @key p140/abs1/z4 -/
def beweismittelVerwendbar (m : Massnahme)
    (voraussetzungenNachParagraph136Abs1Z1Vorlagen rechtmaessigAngeordnetUndBewilligt zumNachweisEinesVerbrechens zumNachweisEinerVorsaetzlichenTatDerentwegenAngeordnet entfuehrungNurNachZ1 : Wertung) : Ausgang :=
  vonWertungNotwendig
    (match m with
     | .ueberwachungParagraph136Abs1Z1 => Wertung.und voraussetzungenNachParagraph136Abs1Z1Vorlagen (Wertung.oder entfuehrungNurNachZ1 rechtmaessigAngeordnetUndBewilligt)
     | .ueberwachungParagraph136Abs1Z2 | .ueberwachungParagraph136Abs1Z3 => Wertung.und rechtmaessigAngeordnetUndBewilligt zumNachweisEinesVerbrechens
     | .ueberwachungParagraph136Abs3 => rechtmaessigAngeordnetUndBewilligt
     | .paragraph135ZNr4 => Wertung.und rechtmaessigAngeordnetUndBewilligt zumNachweisEinerVorsaetzlichenTatDerentwegenAngeordnet
     | .paragraph135Uebrige => rechtmaessigAngeordnetUndBewilligt)

/-- „Bei sonstiger Nichtigkeit“ (§ 140 Abs 1 Satz 1): Ein Nichtigkeitsgrund liegt vor, wenn die Ergebnisse als Beweismittel verwendet wurden, obwohl die Verwendung `ausgeschlossen` ist. Wie die Nichtigkeit geltend gemacht wird, rechnet das Modul nicht.
    * @key p140/abs1/satz1 -/
def nichtigkeitDerVerwendung (verwendetAlsBeweismittel : Bool) (verwendbar : Ausgang) : Bool := verwendetAlsBeweismittel && decide (verwendbar = .ausgeschlossen)

/-- Wofür Ergebnisse verwendet werden (RS0129378). -/
inductive Verwendungsart where
  /-- Als Beweismittel. -/
  | alsBeweismittel
  /-- Zur Begründung des der Festnahme oder Untersuchungshaft zu Grunde liegenden Tatverdachts. -/
  | tatverdachtFuerFestnahmeOderUntersuchungshaft
  /-- Als Anlass weiterer Erhebungen. -/
  | anlassWeitererErhebungen
  /-- Die Ergebnisse dieser weiteren Erhebungen als Beweismittel. -/
  | ergebnisseWeitererErhebungen
  deriving DecidableEq, Repr

/-- RS0129378 zu § 140 Abs 1: (1) Das Verwertungsverbot gilt nach dem Wortlaut für die Verwendung als Beweismittel (Ergebnis wie `beweismittelVerwendbar`). (2) **Lesart (Spannung):** Nach dem Rechtssatz ist es „auch im Rahmen der Begründung des der Festnahme oder Untersuchungshaft eines Beschuldigten zu Grunde liegenden Tatverdachts zu beachten“ (`rechtssatzAnwenden` `ja`: Ergebnis wie nach Abs 1); nach dem Wortlaut sagt Abs 1 dazu nichts (`nein`: `nichtGeregelt`); ist die Lesart offen, ist auch ein sonst feststehendes Verbot `offen`. (3) Das Verbot „hindert nicht“, die Ergebnisse zum Anlass weiterer Erhebungen zu nehmen und die Ergebnisse dieser Erhebungen als Beweismittel zu verwerten: Der Rechtssatz sagt nur, dass das Verbot sie nicht erfasst (`nichtGeregelt`, kein positives Recht und kein Verbot aus Abs 1).
    * @key p140/abs1/satz1 -/
def verwendungDerErgebnisse (art : Verwendungsart) (verwendbarNachAbs1 : Ausgang) (rechtssatzAnwenden : Wertung) : Ausgang :=
  match art with
  | .alsBeweismittel => verwendbarNachAbs1
  | .tatverdachtFuerFestnahmeOderUntersuchungshaft =>
      match rechtssatzAnwenden with
      | .ja => verwendbarNachAbs1
      | .nein => .nichtGeregelt
      | .offen => if verwendbarNachAbs1 = .nichtGeregelt then .nichtGeregelt else .offen
  | .anlassWeitererErhebungen | .ergebnisseWeitererErhebungen => .nichtGeregelt

/-- § 140 Abs 2 Satz 1: Ergeben sich bei Prüfung der Ergebnisse Hinweise auf die Begehung einer anderen strafbaren Handlung als derjenigen, die Anlass zur Überwachung gegeben hat, so ist mit diesem Teil der Ergebnisse ein gesonderter Akt anzulegen, soweit die Verwendung als Beweismittel zulässig ist (Abs 1, § 144, § 157 Abs 2): Pflicht, wenn sie zulässig ist (`besteht`); ist sie es nicht, sagt der Absatz nichts (`nichtGeregelt`); ohne anderen Hinweis nichts geregelt.
    * @key p140/abs2/satz1 -/
def gesondertenAktAnlegen (hinweisAufAndereStraftat : Bool) (verwendungAlsBeweismittelZulaessig : Wertung) : Ausgang :=
  if hinweisAufAndereStraftat then vonWertungHinreichend verwendungAlsBeweismittelZulaessig else .nichtGeregelt

/-- Brücke: Der gesonderte Akt nach § 140 Abs 2 rechnet wie der nach § 115j Abs 2 (`AufbereitungAuswertungDaten.gesondertenAktAnlegen`, gleiche Voraussetzungen). -/
theorem gesonderter_akt_wie_115j :
    gesondertenAktAnlegen true .ja = AustrianLawLean.StPO.AufbereitungAuswertungDaten.gesondertenAktAnlegen true .ja ∧
    gesondertenAktAnlegen true .nein = AustrianLawLean.StPO.AufbereitungAuswertungDaten.gesondertenAktAnlegen true .nein ∧
    gesondertenAktAnlegen true .offen = AustrianLawLean.StPO.AufbereitungAuswertungDaten.gesondertenAktAnlegen true .offen ∧
    gesondertenAktAnlegen false .ja = AustrianLawLean.StPO.AufbereitungAuswertungDaten.gesondertenAktAnlegen false .ja := by
  decide

/-- Ob die Verwendung als Beweismittel zulässig ist, als Wertung: `ausgeschlossen` ist `nein`, `offen` ist `offen`, sonst `ja` (die notwendigen Bedingungen sind erfüllt). -/
def beweisverwendungAlsWertung : Ausgang → Wertung
  | .ausgeschlossen => .nein
  | .offen => .offen
  | .besteht => .ja
  | .nichtGeregelt => .ja

/-! ## Weitere Ergebnisse und Vernichtung (§ 139 Abs 3 und 4) -/

/-- § 139 Abs 3: Auf Antrag des Beschuldigten sind weitere Ergebnisse in Bild- oder Schriftform zu übertragen, wenn diese für das Verfahren von Bedeutung sind und ihre Verwendung als Beweismittel zulässig ist (§§ 140 Abs 1, 144, 157 Abs 2): Pflicht, wenn beides erfüllt ist (`besteht`); ohne Antrag oder wenn eines fehlt, sagt der Absatz nichts (`nichtGeregelt`).
    * @key p139/abs3 -/
def uebertragungAufAntrag (antragDesBeschuldigten : Bool) (vonBedeutungFuerDasVerfahren verwendungAlsBeweismittelZulaessig : Wertung) : Ausgang :=
  if antragDesBeschuldigten then vonWertungHinreichend (Wertung.und vonBedeutungFuerDasVerfahren verwendungAlsBeweismittelZulaessig) else .nichtGeregelt

/-- Brücke: Die Übertragung weiterer Ergebnisse nach § 139 Abs 3 rechnet wie die Aufnahme zu den Akten nach § 115i Abs 3 (`AufbereitungAuswertungDaten.weitereErgebnisseAufAntrag`, gleiche Voraussetzungen). -/
theorem uebertragung_wie_115i :
    uebertragungAufAntrag true .ja .ja = AustrianLawLean.StPO.AufbereitungAuswertungDaten.weitereErgebnisseAufAntrag true .ja .ja ∧
    uebertragungAufAntrag true .ja .nein = AustrianLawLean.StPO.AufbereitungAuswertungDaten.weitereErgebnisseAufAntrag true .ja .nein ∧
    uebertragungAufAntrag true .offen .ja = AustrianLawLean.StPO.AufbereitungAuswertungDaten.weitereErgebnisseAufAntrag true .offen .ja ∧
    uebertragungAufAntrag false .ja .ja = AustrianLawLean.StPO.AufbereitungAuswertungDaten.weitereErgebnisseAufAntrag false .ja .ja := by
  decide

/-- § 139 Abs 4 Satz 1: Auf Antrag des Beschuldigten oder von Amts wegen sind Ergebnisse der Ermittlungsmaßnahme zu vernichten, wenn diese für ein Strafverfahren nicht von Bedeutung sein können oder als Beweismittel nicht verwendet werden dürfen (`beweisverwendungAlsWertung` des Ausgangs nach `beweismittelVerwendbar` ist `nein`): Pflicht bei einem der beiden Gründe (Kleene-„oder“, `besteht`); sonst nichts geregelt.
    * @key p139/abs4/satz1 -/
def vernichtungspflicht (nichtVonBedeutungSeinKoennen : Wertung) (verwendbar : Ausgang) : Ausgang :=
  vonWertungHinreichend (Wertung.oder nichtVonBedeutungSeinKoennen (Wertung.nicht (beweisverwendungAlsWertung verwendbar)))

/-- § 139 Abs 4 Satz 1 und 2: Das Antragsrecht auf Vernichtung hat der Beschuldigte (`besteht`); es steht auch den von der Ermittlungsmaßnahme Betroffenen zu, insoweit für sie bestimmte oder von ihnen ausgehende Nachrichten oder Bilder, auf denen sie dargestellt sind, oder von ihnen geführte Gespräche betroffen sind: `besteht` im Umfang, darüber hinaus sagt der Absatz nichts (`nichtGeregelt`, ‚insoweit‘ ohne ‚nur‘); für andere ebenso (`nichtGeregelt`).
    * @key p139/abs4/satz1
    * @key p139/abs4/satz2 -/
def antragAufVernichtung (p : Betroffener) (soweitNachrichtenBilderOderGespraecheBetroffenSind : Bool) : Ausgang :=
  match p with
  | .beschuldigter => .besteht
  | .vonDerAuswertungBetroffene => if soweitNachrichtenBilderOderGespraecheBetroffenSind then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- Brücke: Nach stattgebender Beschwerde wegen Unzulässigkeit ordnet das Gericht die Vernichtung der Ergebnisse an (§ 89 Abs 4, `Beschluesse.vernichtungAnzuordnen`, für die §§ 134 bis 143): auch für § 139 und § 140; ohne Stattgabe sagt § 89 Abs 4 nichts. -/
theorem vernichtung_nach_beschwerde :
    AustrianLawLean.StPO.Beschluesse.vernichtungAnzuordnen true 139 = .besteht ∧ AustrianLawLean.StPO.Beschluesse.vernichtungAnzuordnen true 140 = .besteht ∧
    AustrianLawLean.StPO.Beschluesse.vernichtungAnzuordnen false 139 = .nichtGeregelt := by
  decide

/-- Beispiele zur Übertragung und Vernichtung: Die Übertragung braucht Antrag, Bedeutung und zulässige Verwendung; die Vernichtung ist geboten bei mangelnder Bedeutung oder unzulässiger Verwendung (nicht bei bloß offener); das Antragsrecht haben der Beschuldigte und die Betroffenen im Umfang ihrer Nachrichten. -/
theorem uebertragung_vernichtung_beispiele :
    uebertragungAufAntrag true .ja .ja = .besteht ∧ uebertragungAufAntrag true .ja .nein = .nichtGeregelt ∧ uebertragungAufAntrag true .nein .ja = .nichtGeregelt ∧
    uebertragungAufAntrag false .ja .ja = .nichtGeregelt ∧ uebertragungAufAntrag true .offen .ja = .offen ∧
    beweisverwendungAlsWertung .ausgeschlossen = .nein ∧ beweisverwendungAlsWertung .nichtGeregelt = .ja ∧ beweisverwendungAlsWertung .offen = .offen ∧ beweisverwendungAlsWertung .besteht = .ja ∧
    vernichtungspflicht .ja .nichtGeregelt = .besteht ∧ vernichtungspflicht .nein .ausgeschlossen = .besteht ∧ vernichtungspflicht .nein .nichtGeregelt = .nichtGeregelt ∧
    vernichtungspflicht .nein .offen = .offen ∧ vernichtungspflicht .ja .offen = .besteht ∧
    antragAufVernichtung .beschuldigter false = .besteht ∧ antragAufVernichtung .vonDerAuswertungBetroffene true = .besteht ∧
    antragAufVernichtung .vonDerAuswertungBetroffene false = .nichtGeregelt ∧ antragAufVernichtung .andere true = .nichtGeregelt ∧
    antragAufVernichtung .opfer true = .nichtGeregelt := by
  decide

/-- Beispiele zur Verwendung: Die Entführungsüberwachung braucht nur Z 1; Überwachung nach § 136 Abs 1 Z 2 oder 3 braucht rechtmäßige Anordnung und den Nachweis eines Verbrechens; die optische Überwachung nach Abs 3 und die übrigen Fälle des § 135 nur rechtmäßige Anordnung; die genannten Fälle des § 135 zusätzlich den Nachweis einer vorsätzlichen Tat; ein offenes Merkmal macht das Ergebnis offen, ein fehlendes schließt aus; eine Verwendung trotz Verbots begründet Nichtigkeit; als Anlass weiterer Erhebungen gilt das Verbot nach RS0129378 nicht, wohl für die Begründung des Tatverdachts bei Festnahme. -/
theorem ergebnisse_verwendung_beispiele :
    beweismittelVerwendbar .ueberwachungParagraph136Abs1Z1 .ja .nein .nein .nein .ja = .nichtGeregelt ∧
    beweismittelVerwendbar .ueberwachungParagraph136Abs1Z1 .nein .ja .ja .ja .ja = .ausgeschlossen ∧
    beweismittelVerwendbar .ueberwachungParagraph136Abs1Z1 .ja .nein .nein .nein .ja = .nichtGeregelt ∧ beweismittelVerwendbar .ueberwachungParagraph136Abs1Z1 .ja .nein .nein .nein .nein = .ausgeschlossen ∧
    beweismittelVerwendbar .ueberwachungParagraph136Abs1Z1 .ja .ja .nein .nein .nein = .nichtGeregelt ∧ beweismittelVerwendbar .ueberwachungParagraph136Abs1Z1 .ja .nein .nein .nein .offen = .offen ∧
    beweismittelVerwendbar .ueberwachungParagraph136Abs1Z2 .nein .ja .ja .nein .ja = .nichtGeregelt ∧
    beweismittelVerwendbar .ueberwachungParagraph136Abs1Z2 .nein .ja .nein .ja .ja = .ausgeschlossen ∧
    beweismittelVerwendbar .ueberwachungParagraph136Abs1Z3 .nein .nein .ja .ja .ja = .ausgeschlossen ∧
    beweismittelVerwendbar .ueberwachungParagraph136Abs3 .nein .ja .nein .nein .ja = .nichtGeregelt ∧
    beweismittelVerwendbar .ueberwachungParagraph136Abs3 .nein .nein .ja .ja .ja = .ausgeschlossen ∧
    beweismittelVerwendbar .paragraph135ZNr4 .nein .ja .nein .ja .ja = .nichtGeregelt ∧
    beweismittelVerwendbar .paragraph135ZNr4 .nein .ja .ja .nein .ja = .ausgeschlossen ∧
    beweismittelVerwendbar .paragraph135Uebrige .nein .ja .nein .nein .ja = .nichtGeregelt ∧
    beweismittelVerwendbar .paragraph135Uebrige .nein .offen .ja .ja .ja = .offen ∧
    beweismittelVerwendbar .paragraph135ZNr4 .nein .offen .ja .nein .ja = .ausgeschlossen ∧
    nichtigkeitDerVerwendung true .ausgeschlossen = true ∧ nichtigkeitDerVerwendung false .ausgeschlossen = false ∧
    nichtigkeitDerVerwendung true .nichtGeregelt = false ∧ nichtigkeitDerVerwendung true .offen = false ∧
    verwendungDerErgebnisse .alsBeweismittel .ausgeschlossen .nein = .ausgeschlossen ∧ verwendungDerErgebnisse .alsBeweismittel .nichtGeregelt .ja = .nichtGeregelt ∧
    verwendungDerErgebnisse .tatverdachtFuerFestnahmeOderUntersuchungshaft .ausgeschlossen .ja = .ausgeschlossen ∧
    verwendungDerErgebnisse .tatverdachtFuerFestnahmeOderUntersuchungshaft .ausgeschlossen .nein = .nichtGeregelt ∧
    verwendungDerErgebnisse .tatverdachtFuerFestnahmeOderUntersuchungshaft .ausgeschlossen .offen = .offen ∧
    verwendungDerErgebnisse .tatverdachtFuerFestnahmeOderUntersuchungshaft .nichtGeregelt .offen = .nichtGeregelt ∧
    verwendungDerErgebnisse .anlassWeitererErhebungen .ausgeschlossen .ja = .nichtGeregelt ∧
    verwendungDerErgebnisse .ergebnisseWeitererErhebungen .ausgeschlossen .nein = .nichtGeregelt := by
  decide

/-- Beispiele zum gesonderten Akt: Bei einem Hinweis auf eine andere Straftat und zulässiger Verwendung ist er anzulegen; ist die Verwendung nicht zulässig oder fehlt der Hinweis, sagt der Absatz nichts; bei offener Zulässigkeit bleibt es offen. -/
theorem gesonderter_akt_beispiele :
    gesondertenAktAnlegen true .ja = .besteht ∧ gesondertenAktAnlegen true .nein = .nichtGeregelt ∧ gesondertenAktAnlegen true .offen = .offen ∧
    gesondertenAktAnlegen false .ja = .nichtGeregelt ∧
    gesondertenAktAnlegen true (beweisverwendungAlsWertung (beweismittelVerwendbar .paragraph135Uebrige .nein .ja .nein .nein .ja)) = .besteht ∧
    gesondertenAktAnlegen true (beweisverwendungAlsWertung (beweismittelVerwendbar .paragraph135Uebrige .nein .nein .nein .nein .ja)) = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.ErgebnisseEinsichtVerwendung
