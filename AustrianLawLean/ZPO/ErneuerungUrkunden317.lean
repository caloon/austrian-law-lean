import AustrianLawLean.ZPO.UrkundenVorlage299
import AustrianLawLean.ZPO.UrkundenVorlageVerweigerung305
import AustrianLawLean.ZPO.UrkundenEchtheit311

/-!
# Erneuerung von Urkunden, Auskunftssachen und Rechtsmittelausschluss (§§ 317 bis 319 ZPO)

Das Modul erfasst die gerichtliche Erneuerung unleserlicher oder schadhafter Privaturkunden (§ 317), den Beweis durch Zeichen und die sinngemäße Vorlegung von Auskunftssachen (§ 318) und den Ausschluss von Rechtsmitteln gegen Beschlüsse und Anordnungen der §§ 298 bis 316 (§ 319). Wo der Text zu einem Fall schweigt, antwortet das Modell `nichtGeregelt`, wo eine Wertung offen ist, `offen`; die Lesart des Relativsatzes in § 318 Abs 1 ist eine Eingabe.

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 317 (`NOR40072250`), § 318 (`NOR12020454`), § 319 (`NOR12020455`).

Zitate:
* **§ 317 ZPO:**
  * § 317 Abs 1 Satz 1: „Wird eine auf Papier errichtete Privaturkunde unleserlich oder schadhaft, so kann deren Inhaber oder jeder andere Betheiligte vom Aussteller der Urkunde begehren, dass dieselbe auf Kosten des Antragstellers gerichtlich erneuert werde.“
  * § 317 Abs 1 Satz 2: „Hiezu sind alle Personen zu laden, wider welche die Urkunde nach Lage der Sache zum Beweise dienen soll.“
  * § 317 Abs 2: „Im Falle der Weigerung kann der Aussteller zu solcher Erneuerung nur im Wege der Klage verhalten werden.“
* **§ 318 ZPO:**
  * § 318 Abs 1: „Inwieweit durch Denkmäler, Grenzzeichen, Marksteine, Aich- und Heimpfähle und ähnliche Zeichen oder durch Kerb- oder Spannhölzer, welche die Parteien für ihren Verkehr erwiesenermaßen gebraucht haben, ein Beweis geliefert werde, hat das Gericht nach sorgfältiger Würdigung aller Umstände zu beurtheilen.“
  * § 318 Abs 2 Satz 1: „Die Bestimmungen der §§.“
  * § 318 Abs 2 Satz 2: „303 bis 309 sind auch auf die Vorlegung von Auskunftssachen sinngemäß anzuwenden.“
* **§ 319 ZPO:**
  * § 319 Abs 1 Satz 1: „Gegen die zufolge §§.“
  * § 319 Abs 1 Satz 2: „298, 299, 300, 301, 309 Absatz 1 und 2, 310, 314 und 315 ergehenden gerichtlichen Beschlüsse, Anordnungen und Aufträge ist ein Rechtsmittel nicht zulässig.“
  * § 319 Abs 2 Satz 1: „Die gemäß §§.“
  * § 319 Abs 2 Satz 2: „303, 307 und 316 gefassten Beschlüsse können durch ein abgesondertes Rechtsmittel nicht angefochten werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 317 (0 Treffer, Hinweis des Werkzeugs: das sagt nur, dass unter „ZPO §317“ nichts verzeichnet ist), § 318 (2 Treffer), § 319 (6 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 318, OGH **RS0040515** (`ECLI:AT:OGH0002:1937:RS0040515`, 4Os1125/36; 1937-02-15): »Ein Grenzstein, der seine Gültigkeit als solcher verloren hat, ist nicht eine zur Bestimmung der Grenze gesetzte Markung im Sinne des § 199 lit e StG. Doch kann er als Beweismittel im Sinne des § 318 ZPO in Betracht kommen.« Einordnung: Ein Grenzstein, der seine Gültigkeit als Grenzzeichen verloren hat, kann als Beweismittel nach § 318 in Betracht kommen; ob und wie Abs 1 für ihn gilt und wie die Würdigung ausgeht, sagt der Rechtssatz nicht (modelliert als Zeichenart `ungueltigGewordenerGrenzstein` in `wuerdigungNachAbs1` mit offenem Ausgang).
* § 318, OGH **RS0040503** (`ECLI:AT:OGH0002:1952:RS0040503`, 3Ob743/51; 1952-01-09): »Für das Begehren auf Gestattung des Augenscheines in einem zwischen dem Kläger und einem Dritten anhängigen Prozeß ist der Rechtsweg zulässig.« Einordnung: Der Rechtsweg für das Begehren auf Gestattung des Augenscheins gegen einen Dritten betrifft nicht die Beweiskraft von Zeichen nach Abs 1; nicht modelliert.
* § 319, OGH **RS0126769** (`ECLI:AT:OGH0002:2011:RS0126769`, 3Ob28/11f; 4Ob9/17b; 3Ob34/24g; 2024-04-03): »Wenn das Erstgericht spruchmäßig a) die nicht geschwärzten Teile einer von der einen Prozesspartei vorgelegten Urkunde als entscheidungswesentlich feststellt, b) nur diese Teile an die andere Prozesspartei weiterleitet und c) die ungeschwärzte vollständige Urkunde zum Akt nimmt, diese Urkunde aber von der Akteneinsicht ausschließt, handelt es sich um eine einheitliche Anordnung iSd § 298 Abs 2 ZPO, die gemäß § 319 Abs 1 ZPO unanfechtbar ist.« Einordnung: Eine einheitliche Anordnung nach § 298 Abs 2 ist insgesamt unanfechtbar, auch wenn ein Teil davon (Ausschluss der Akteneinsicht) für sich nicht ausdrücklich genannt ist; modelliert in `rechtsmittelNachAbs1` (Fall `p298`), die Zerlegung in Teile wird nicht gebildet.
* § 319, OGH **RS0040520** (`ECLI:AT:OGH0002:1979:RS0040520`, 4Ob532/79; 5Ob185/20x; 2020-11-05): »Angesichts des Wortlautes der Vorschrift des § 319 Abs 2 ZPO und ihres deutlich erkennbaren Normzweckes kann ein Zweifel darüber nicht bestehen, daß diese Rechtsmittelbeschränkung auch für abweisende Beschlüsse gilt (hier: Beschluß nach § 303 ZPO).« Einordnung: Die Rechtsmittelbeschränkung des Abs 2 gilt auch für abweisende Beschlüsse; modelliert in `abgesondertesRechtsmittelNachAbs2` (der Inhalt des Beschlusses ohne Wirkung, Satz `abs2_gilt_auch_bei_abweisung`).
* § 319, OGH **RS0040461** (`ECLI:AT:OGH0002:1987:RS0040461`, 4Ob525/87; 6Ob82/11v; 2011-06-16): »Für die Beurteilung der Zulässigkeit eines abgesonderten Rekurses gegen eine gemäß §§ 303, 307 und 316 ZPO getroffene prozeßleitende Verfügung kann es auch keinen Unterschied machen, ob die Einsicht in die Urkunden bloß unter Zuziehung der Parteien (hier § 46 HGB) oder (auch) eines Sachverständigen erfolgt, weil zur Befundaufnahme durch einen Sachverständigen auch die Einsichtnahme in die Unterlagen gehört.« Einordnung: Für den abgesonderten Rekurs gegen eine Verfügung nach §§ 303, 307 und 316 ist es gleichgültig, ob die Einsicht auch unter Zuziehung eines Sachverständigen erfolgt; modelliert in `abgesondertesRechtsmittelNachAbs2` (die Beteiligung des Sachverständigen ohne Wirkung, Satz `sachverstaendiger_unerheblich`).
* § 319, OGH **RS0037371** (`ECLI:AT:OGH0002:1992:RS0037371`, 5Ob42/92; 4Ob241/05b; 6Ob214/18s; 2018-11-21): »Der Auftrag des Gerichtes an eine Prozesspartei, mittels Schriftsatzes die Höhe der ihr tatsächlich aufgelaufenen Baukosten sowie "die bestrittene bessere Ausstattung" (des Baues) und die hiefür getätigten Aufwendungen bekanntzugeben und aufzuschlüsseln, ist nicht als gemäß § 319 ZPO (§ 303 ZPO) nicht gesondert anfechtbare Anordnung einer Beweisaufnahme durch Urkundenvorlage anzusehen, er stellt sich vielmehr inhaltlich als Einwirkung des Gerichtes auf die Prozesspartei, das nach Ansicht des Gerichtes erhebliche Vorbringen in eine bestimmte Richtung zu ergänzen und die erforderlichen Aufklärungen zu geben, dar. Dieser Beschluss ist damit Ausfluss der dem Gericht - im Einzelrichterverfahren auch im Sinne des § 7 a JN dem Einzelrichter - gemäß § 182 Abs 1 ZPO obliegenden Verpflichtung zur materiellen Prozessleitung und daher gemäß § 186 Abs 2 ZPO durch ein abgesondertes Rechtsmittel nicht anfechtbar. (Zur Berechtigung des erstgerichtlichen Auftrages wurde nicht Stellung genommen).« Einordnung: Ein Auftrag, das Vorbringen zu ergänzen und aufzuschlüsseln, ist keine Anordnung einer Beweisaufnahme durch Urkundenvorlage nach § 303; Abs 2 greift dafür nicht (Fall `andere`, `nichtGeregelt`). Dass der Beschluss nach § 186 Abs 2 gesondert nicht anfechtbar ist, steht außerhalb dieses Moduls.
* § 319, gelesen, nicht verwertet: RS0123031 (Abweisung der Einsicht in Unterlagen des Sachverständigen: kein abgesondertes Rechtsmittel; der Rechtssatz nennt keine Bestimmung der Gruppe des Abs 2 und überschneidet sich mit RS0040461), RS0040408 (Rekurs gegen den Auftrag, der Bauaktenanforderung zuzustimmen, mangels Rekursinteresse unzulässig: Frage des Rekursinteresses, keine Auslegung des § 319).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Bezug des Relativsatzes in Abs 1 (§ 318):** „… welche die Parteien für ihren Verkehr erwiesenermaßen gebraucht haben“ kann sich auf die Kerb- oder Spannhölzer allein oder auf alle vorher genannten Zeichen beziehen. Das Modell führt beide Lesarten (`wuerdigungNachAbs1`, Eingabe relativsatzBeziehtAlleZeichen als Wertung, keine Voreinstellung); sie unterscheiden sich, wenn der Gebrauch nicht erwiesen ist (`lesarten_318_gehen_auseinander`).
* **Gerichtliche Erneuerung (§ 317 Abs 1):** Der Text sagt nicht, in welchem Verfahren und durch welches Gericht die „gerichtliche Erneuerung“ erfolgt; das Modell prüft nur Antragsberechtigung, Kostentragung und Ladung.
* **„Rechtsmittel nicht zulässig“ (Abs 1) und „abgesondertes Rechtsmittel“ (Abs 2):** Die Fassungen unterscheiden sich im Wortlaut: Abs 1 schließt ein Rechtsmittel aus, Abs 2 nur ein abgesondertes. Das Modell führt beide getrennt (`rechtsmittelNachAbs1`, `abgesondertesRechtsmittelNachAbs2`); ob ein Rechtsmittel gegen die Entscheidung in der Hauptsache bei Abs 1 mitgemeint ist, regelt das Modell nicht.

## Befunde

* **Ladung (`ladung_317_beispiele`, `ladung_317_feststehend_vor_offen`):** Die Ladung ist nur vollständig, wenn jede Person geladen ist, wider die die Urkunde nach Lage der Sache zum Beweise dienen soll; steht die Pflicht fest und fehlt die Ladung, ist es ein Verstoß, auch wenn bei einer anderen Person die Frage noch offen ist. Annahme: Die Frage, wider wen die Urkunde dient, ist eine Wertung je Person.
* **Rechtsmittelausschluss (`abs1_319_beispiele`, `abs2_gilt_auch_bei_abweisung`, `sachverstaendiger_unerheblich`):** Abs 1 und Abs 2 bilden zwei getrennte Gruppen; bei § 309 sind nur die Absätze 1 und 2 genannt. Der Ausschluss nach Abs 2 gilt nach dem OGH auch für abweisende Beschlüsse und auch bei Beiziehung eines Sachverständigen.
* **Auskunftssachen (`sinngemaess_318_beispiele`):** §§ 303 bis 309 gelten sinngemäß mit den Voraussetzungen der Zielnorm, §§ 302 und 310 nicht.

**Annahmen:**

* Die Zerlegung des RIS-Textes in „§ 318 Abs 2 Satz 1“ („Die Bestimmungen der §§.“) und „Satz 2“ und ebenso in § 319 beruht auf dem Abkürzungspunkt von „§§.“ und zerlegt keinen eigenen Rechtssatz: Beide Teile gehören zu einem Satz und sind gemeinsam zugeordnet.
* Kodierung „Norm schweigt“ wie in `UrkundenVorlageVerweigerung305`: `Ausgang.nichtGeregelt`; `Ausgang.ausgeschlossen` nur, wo der Text ausschließt.
* „Sinngemäß“ (§ 318 Abs 2) wird als Übernahme des Ergebnisses der Zielnorm (§§ 303 bis 309) gerechnet, ohne Anpassung an die Besonderheiten einer Auskunftssache; was dort anders gilt, sagt der Text nicht.
* „Beteiligter“ (§ 317 Abs 1 Satz 1) ist eine Tatsachenangabe des Aufrufers (`Antragsteller.beteiligter`), keine eigene Prüfung des Modells.

## Nicht modelliert

Keine Stelle der §§ 317 bis 319 bleibt unmodelliert: Alle Absätze und Sätze tragen einen `@key`. Nicht abgebildet sind das Verfahren der gerichtlichen Erneuerung und die Zuständigkeit dafür (der Text sagt dazu nichts), die Klage auf Erneuerung selbst (Abs 2: nur der Weg ist modelliert), die Würdigung der Zeichen im Einzelnen und der Inhalt der Beschlüsse nach den §§ 298 bis 316 (Module `UrkundenVorlageVerweigerung305`, `UrkundenEchtheit311`).

## Mutationstest

`tools/mutiere.py` (`-j 2`): 33 Mutanten, 31 gültig, 31 getötet, 0 überlebt, 2 ungültig. Sätze ohne brechenden Mutanten (4 von 10): `ungueltiger_grenzstein_offen`, `abs2_319_beispiele`, `abs2_gilt_auch_bei_abweisung`, `sachverstaendiger_unerheblich`. Ohne gültigen Mutanten des Werkzeugs: `erneuerungsKosten`, `abgesondertesRechtsmittelNachAbs2`. Von Hand mutiert (das Modul neu übersetzt): `erneuerungsKosten` mit Aussteller `besteht` bricht `erneuerung_317_beispiele`; `abgesondertesRechtsmittelNachAbs2` mit `p316` `nichtGeregelt` bricht `abs2_319_beispiele`, mit Abhängigkeit vom Inhalt bricht `abs2_gilt_auch_bei_abweisung`, mit Abhängigkeit vom Sachverständigen bricht `sachverstaendiger_unerheblich`; `wuerdigungNachAbs1` mit eigener Zeile für den ungültig gewordenen Grenzstein bricht `ungueltiger_grenzstein_offen`.

Nach den Review-Fixes (17. 12. 2026; `wuerdigungNachAbs1`, `sinngemaessAnwendbar318`, `-j 2`): 13 Mutanten, 11 gültig, 9 getötet, 2 überlebt. Die zwei Überlebenden verschoben die Obergrenze 309 von `sinngemaessAnwendbar318`; der Beispielsatz prüfte dort mit der Zielnorm ‚nicht geregelt‘ und unterschied sie nicht vom Ausgang für andere Paragraphen. Der Satz `sinngemaess_318_beispiele` prüft jetzt § 309 mit der Zielnorm `besteht`; zweiter Lauf nur für `sinngemaessAnwendbar318`: 8 Mutanten, 8 gültig, 8 getötet. Von Hand mutiert (getötet): `wuerdigungNachAbs1` mit dem ungültig gewordenen Grenzstein wie ein Zeichen bricht `ungueltiger_grenzstein_offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 317, 318, 319 ZPO, OGH RS0040515, RS0040520, RS0126769 | `ladung_317_beispiele`, `abs2_gilt_auch_bei_abweisung`, `lesarten_318_gehen_auseinander`

namespace AustrianLawLean.ZPO.ErneuerungUrkunden317

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Erneuerung unleserlicher oder schadhafter Urkunden (§ 317) -/

/-- Die Urkunde, deren Erneuerung begehrt wird (alle Felder Pflichtfelder, keine Voreinstellungen). -/
structure Urkundenlage where
  /-- Die Urkunde ist auf Papier errichtet (§ 317 Abs 1 Satz 1). -/
  aufPapierErrichtet : Bool
  /-- Die Urkunde ist eine Privaturkunde. -/
  privaturkunde : Bool
  /-- Die Urkunde ist unleserlich oder schadhaft geworden. -/
  unleserlichOderSchadhaft : Bool
  deriving DecidableEq, Repr

/-- Wer die Erneuerung vom Aussteller begehrt. -/
inductive Antragsteller where
  /-- Der Inhaber der Urkunde. -/
  | inhaber
  /-- Ein anderer Beteiligter. -/
  | beteiligter
  /-- Jemand, der weder Inhaber noch Beteiligter ist. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Kann die Erneuerung vom Aussteller begehrt werden? Ja (`besteht`), wenn eine auf Papier errichtete Privaturkunde unleserlich oder schadhaft geworden ist und ihr Inhaber oder ein anderer Beteiligter es begehrt; fehlt eine Voraussetzung oder ist der Begehrende weder Inhaber noch Beteiligter, regelt § 317 Abs 1 Satz 1 nichts (`nichtGeregelt`).
    * @key p317/abs1/satz1 -/
def erneuerungBegehrbar (u : Urkundenlage) (a : Antragsteller) : Ausgang :=
  if u.aufPapierErrichtet && u.privaturkunde && u.unleserlichOderSchadhaft then
    match a with
    | .inhaber | .beteiligter => .besteht
    | .sonstiger => .nichtGeregelt
  else .nichtGeregelt

/-- Wer die Kosten der Erneuerung trägt. -/
inductive Kostentraeger where
  /-- Der Antragsteller. -/
  | antragsteller
  /-- Der Aussteller der Urkunde. -/
  | aussteller
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Trägt dieser die Kosten der Erneuerung? Der Antragsteller ja (`besteht`; „auf Kosten des Antragstellers“); für den Aussteller und andere sagt Satz 1 nichts (`nichtGeregelt`; ein Kostenersatz in einem Rechtsstreit bleibt unberührt).
    * @key p317/abs1/satz1 -/
def erneuerungsKosten : Kostentraeger → Ausgang
  | .antragsteller => .besteht
  | .aussteller | .sonstiger => .nichtGeregelt

/-- Eine Person, die vom Verfahren betroffen sein kann. -/
structure Person where
  /-- Dient die Urkunde nach Lage der Sache wider diese Person zum Beweise? Eine Wertung. -/
  urkundeDientWider : Wertung
  /-- Die Person ist geladen. -/
  geladen : Bool
  deriving DecidableEq, Repr

/-- Sind alle Personen geladen, wider welche die Urkunde nach Lage der Sache zum Beweise dienen soll? Verfehlt (`ausgeschlossen`), wenn für eine Person feststeht, dass die Urkunde wider sie dient, und sie nicht geladen ist (feststehend schlägt offen); sonst `offen`, wenn bei einer nicht geladenen Person die Frage offen ist; sonst erfüllt (`besteht`).
    * @key p317/abs1/satz2 -/
def ladungAllerBetroffenen (ps : List Person) : Ausgang :=
  if ps.any (fun p => p.urkundeDientWider == .ja && !p.geladen) then .ausgeschlossen
  else if ps.any (fun p => p.urkundeDientWider == .offen && !p.geladen) then .offen
  else .besteht

/-- Der Weg, auf dem der Aussteller zur Erneuerung verhalten wird. -/
inductive Weg where
  /-- Im Wege der Klage. -/
  | klage
  /-- Auf einem anderen Weg. -/
  | andererWeg
  deriving DecidableEq, Repr

/-- Kann der Aussteller auf diesem Weg zur Erneuerung verhalten werden? Weigert er sich, nur im Wege der Klage (`besteht`), auf einem anderen Weg nicht (`ausgeschlossen`; „nur“); weigert er sich nicht, regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p317/abs2 -/
def verhaltenDesAusstellers (weigert : Bool) : Weg → Ausgang
  | .klage => if weigert then .besteht else .nichtGeregelt
  | .andererWeg => if weigert then .ausgeschlossen else .nichtGeregelt

/-! ## Auskunftssachen (§ 318) -/

/-- Die Art des Zeichens. -/
inductive Zeichenart where
  /-- Denkmal, Grenzzeichen, Markstein, Aich- oder Heimpfahl und ähnliche Zeichen. -/
  | zeichen
  /-- Ein Grenzstein, der seine Gültigkeit als Grenzzeichen verloren hat (OGH RS0040515: ‚kann als Beweismittel in Betracht kommen‘; ob und wie Abs 1 für ihn gilt, sagt der Rechtssatz nicht). -/
  | ungueltigGewordenerGrenzstein
  /-- Kerb- oder Spannholz. -/
  | kerbOderSpannholz
  deriving DecidableEq, Repr

/-- Hat das Gericht den Beweis durch das Zeichen nach sorgfältiger Würdigung aller Umstände zu beurteilen (Abs 1)? Ja (`besteht`) bei Kerb- oder Spannhölzern, die die Parteien erwiesenermaßen für ihren Verkehr gebraucht haben; bei den übrigen Zeichen hängt es vom Bezug des Relativsatzes ab (Wertung `relativsatzBeziehtAlleZeichen`: `ja` verlangt auch dort den erwiesenen Gebrauch, `nein` nicht, `offen` lässt es offen). Der Text sagt nicht, wie die Würdigung ausgeht.
    * @key p318/abs1 -/
def wuerdigungNachAbs1 (z : Zeichenart) (erwiesenGebraucht : Bool) (relativsatzBeziehtAlleZeichen : Wertung) : Ausgang :=
  match z with
  | .kerbOderSpannholz => if erwiesenGebraucht then .besteht else .nichtGeregelt
  | .ungueltigGewordenerGrenzstein => .offen
  | .zeichen =>
    if erwiesenGebraucht then .besteht
    else match relativsatzBeziehtAlleZeichen with
      | .ja => .nichtGeregelt
      | .nein => .besteht
      | .offen => .offen

/-- Gilt die Zielnorm für die Vorlegung von Auskunftssachen? Die Verweisung übernimmt die Voraussetzungen der Zielnorm: Für die Paragraphen 303 bis 309 ist das Ergebnis das der Zielnorm (der Aufrufer übergibt es, etwa `UrkundenVorlage299.vorlageAuftragbar` für § 303); es ist also `besteht` nur, wenn die Zielnorm `besteht`, und `offen`, wenn deren Voraussetzungen offen sind. Für andere Paragraphen regelt Abs 2 nichts (`nichtGeregelt`). Was „sinngemäß“ an der Zielnorm ändert, ist nicht modelliert (Annahme: nichts, siehe ‚Annahmen‘).
    * @key p318/abs2/satz1
    * @key p318/abs2/satz2 -/
def sinngemaessAnwendbar318 (paragraph : Nat) (zielnorm : Ausgang) : Ausgang :=
  if 303 ≤ paragraph && paragraph ≤ 309 then zielnorm else .nichtGeregelt

/-! ## Rechtsmittelausschluss (§ 319) -/

/-- Die Bestimmung, auf deren Grund ein Beschluss, eine Anordnung oder ein Auftrag nach § 319 Abs 1 ergeht. -/
inductive Grundlage1 where
  | p298
  | p299
  | p300
  | p301
  /-- § 309 mit Angabe des Absatzes. -/
  | p309 (absatz : Nat)
  | p310
  | p314
  | p315
  /-- Eine andere Bestimmung. -/
  | andere
  deriving DecidableEq, Repr

/-- Ist gegen den Beschluss, die Anordnung oder den Auftrag ein Rechtsmittel zulässig? Nicht (`ausgeschlossen`) auf Grund der §§ 298, 299, 300, 301, 309 Absatz 1 und 2, 310, 314 und 315; für andere Bestimmungen (auch § 309 ab Absatz 3) regelt § 319 Abs 1 nichts (`nichtGeregelt`).
    * @key p319/abs1/satz1
    * @key p319/abs1/satz2 -/
def rechtsmittelNachAbs1 : Grundlage1 → Ausgang
  | .p298 | .p299 | .p300 | .p301 | .p310 | .p314 | .p315 => .ausgeschlossen
  | .p309 n => if n = 1 || n = 2 then .ausgeschlossen else .nichtGeregelt
  | .andere => .nichtGeregelt

/-- Die Bestimmung, auf deren Grund ein Beschluss nach § 319 Abs 2 gefasst wird. -/
inductive Grundlage2 where
  | p303
  | p307
  | p316
  /-- Eine andere Bestimmung (etwa ein Auftrag zur Ergänzung des Vorbringens, OGH RS0037371). -/
  | andere
  deriving DecidableEq, Repr

/-- Inhalt des Beschlusses. -/
inductive Inhalt where
  | stattgebend
  | abweisend
  deriving DecidableEq, Repr

/-- Kann der Beschluss durch ein abgesondertes Rechtsmittel angefochten werden? Nicht (`ausgeschlossen`), wenn er auf §§ 303, 307 oder 316 beruht; ob er stattgibt oder abweist (OGH RS0040520) und ob ein Sachverständiger an der Einsicht beteiligt ist (OGH RS0040461), ist unerheblich (Sätze `abs2_gilt_auch_bei_abweisung`, `sachverstaendiger_unerheblich`); für andere Bestimmungen regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p319/abs2/satz1
    * @key p319/abs2/satz2 -/
def abgesondertesRechtsmittelNachAbs2 (g : Grundlage2) (_inhalt : Inhalt) (_mitSachverstaendigem : Bool) : Ausgang :=
  match g with
  | .p303 | .p307 | .p316 => .ausgeschlossen
  | .andere => .nichtGeregelt

/-! ## Beispiele und Sätze -/

/-- Ladung: Wer feststehend betroffen und nicht geladen ist, verfehlt die Pflicht; offene Fälle sind offen, sonst erfüllt; die leere Liste ist erfüllt (`besteht`). -/
theorem ladung_317_beispiele :
    ladungAllerBetroffenen [] = .besteht ∧
    ladungAllerBetroffenen [⟨.ja, true⟩, ⟨.nein, false⟩] = .besteht ∧
    ladungAllerBetroffenen [⟨.ja, false⟩] = .ausgeschlossen ∧
    ladungAllerBetroffenen [⟨.offen, false⟩] = .offen ∧
    ladungAllerBetroffenen [⟨.offen, true⟩] = .besteht := by decide

/-- Feststehend schlägt offen: Fehlt die Ladung einer feststehend betroffenen Person, ist die Pflicht verfehlt, auch wenn bei einer anderen Person die Frage offen ist (in beiden Reihenfolgen). -/
theorem ladung_317_feststehend_vor_offen :
    ladungAllerBetroffenen [⟨.offen, false⟩, ⟨.ja, false⟩] = .ausgeschlossen ∧
    ladungAllerBetroffenen [⟨.ja, false⟩, ⟨.offen, false⟩] = .ausgeschlossen := by decide

/-- Erneuerung, Kosten und Weg: Alle Voraussetzungen und Antragsteller, die Kosten des Antragstellers, nur die Klage bei Weigerung. -/
theorem erneuerung_317_beispiele :
    erneuerungBegehrbar ⟨true, true, true⟩ .inhaber = .besteht ∧
    erneuerungBegehrbar ⟨true, true, true⟩ .beteiligter = .besteht ∧
    erneuerungBegehrbar ⟨true, true, true⟩ .sonstiger = .nichtGeregelt ∧
    erneuerungBegehrbar ⟨false, true, true⟩ .inhaber = .nichtGeregelt ∧
    erneuerungBegehrbar ⟨true, false, true⟩ .inhaber = .nichtGeregelt ∧
    erneuerungBegehrbar ⟨true, true, false⟩ .inhaber = .nichtGeregelt ∧
    erneuerungsKosten .antragsteller = .besteht ∧ erneuerungsKosten .aussteller = .nichtGeregelt ∧
    verhaltenDesAusstellers true .klage = .besteht ∧ verhaltenDesAusstellers true .andererWeg = .ausgeschlossen ∧
    verhaltenDesAusstellers false .klage = .nichtGeregelt ∧ verhaltenDesAusstellers false .andererWeg = .nichtGeregelt := by decide

/-- Die beiden Lesarten des Relativsatzes in § 318 Abs 1 gehen auseinander, wenn der Gebrauch nicht erwiesen ist: Bei einem Markstein nach Lesart `ja` (Relativsatz bezieht sich auf alle Zeichen) regelt der Text nichts, nach Lesart `nein` ist zu würdigen; bleibt die Lesart offen, bleibt es offen. Bei erwiesenem Gebrauch sind sie gleich, und ein Kerbholz hängt nicht von der Lesart ab. -/
theorem lesarten_318_gehen_auseinander :
    wuerdigungNachAbs1 .zeichen false .ja = .nichtGeregelt ∧
    wuerdigungNachAbs1 .zeichen false .nein = .besteht ∧
    wuerdigungNachAbs1 .zeichen false .offen = .offen ∧
    wuerdigungNachAbs1 .zeichen true .ja = .besteht ∧ wuerdigungNachAbs1 .zeichen true .nein = .besteht ∧
    wuerdigungNachAbs1 .kerbOderSpannholz false .nein = .nichtGeregelt ∧
    wuerdigungNachAbs1 .kerbOderSpannholz true .offen = .besteht := by decide

/-- Beim ungültig gewordenen Grenzstein bleibt offen, ob und wie Abs 1 gilt (OGH RS0040515 sagt nur ‚in Betracht kommen‘), in jeder Lesart und bei jedem Gebrauch; anders als bei einem Zeichen mit erwiesenem Gebrauch ist es nie `besteht` (ausgewiesen: Folge der Definition). -/
theorem ungueltiger_grenzstein_offen (e : Bool) (w : Wertung) :
    wuerdigungNachAbs1 .ungueltigGewordenerGrenzstein e w = .offen ∧
    wuerdigungNachAbs1 .ungueltigGewordenerGrenzstein true .ja ≠ wuerdigungNachAbs1 .zeichen true .ja := by
  refine ⟨rfl, by decide⟩

/-- Sinngemäße Anwendung: 303 und 309 gelten mit dem Ergebnis der Zielnorm, 302 und 310 nicht (beidseitige Grenzen); die Voraussetzungen der Zielnorm werden übernommen: Für § 303 (`UrkundenVorlage299.vorlageAuftragbar`) gilt die Vorlage bei einer Auskunftssache nur beim Gegner, der Besitz behauptet und Antrag gestellt hat; ist die Erheblichkeit offen, bleibt es offen; fehlt der Antrag, regelt die Verweisung nichts. -/
theorem sinngemaess_318_beispiele :
    sinngemaessAnwendbar318 302 .besteht = .nichtGeregelt ∧ sinngemaessAnwendbar318 303 .besteht = .besteht ∧
    sinngemaessAnwendbar318 306 .offen = .offen ∧ sinngemaessAnwendbar318 309 .besteht = .besteht ∧
    sinngemaessAnwendbar318 310 .besteht = .nichtGeregelt ∧
    sinngemaessAnwendbar318 303 (UrkundenVorlage299.vorlageAuftragbar .gegner true .ja true) = .besteht ∧
    sinngemaessAnwendbar318 303 (UrkundenVorlage299.vorlageAuftragbar .gegner true .offen true) = .offen ∧
    sinngemaessAnwendbar318 303 (UrkundenVorlage299.vorlageAuftragbar .gegner true .ja false) = .nichtGeregelt ∧
    sinngemaessAnwendbar318 303 (UrkundenVorlage299.vorlageAuftragbar .streitgenoessischerNebenintervenient true .ja true) = .ausgeschlossen := by decide

/-- Abs 1: Die genannten Bestimmungen schließen aus, § 309 nur mit den Absätzen 1 und 2, andere Bestimmungen nicht. -/
theorem abs1_319_beispiele :
    rechtsmittelNachAbs1 .p298 = .ausgeschlossen ∧ rechtsmittelNachAbs1 .p299 = .ausgeschlossen ∧
    rechtsmittelNachAbs1 .p300 = .ausgeschlossen ∧ rechtsmittelNachAbs1 .p301 = .ausgeschlossen ∧
    rechtsmittelNachAbs1 (.p309 1) = .ausgeschlossen ∧ rechtsmittelNachAbs1 (.p309 2) = .ausgeschlossen ∧
    rechtsmittelNachAbs1 (.p309 3) = .nichtGeregelt ∧ rechtsmittelNachAbs1 (.p309 0) = .nichtGeregelt ∧
    rechtsmittelNachAbs1 .p310 = .ausgeschlossen ∧ rechtsmittelNachAbs1 .p314 = .ausgeschlossen ∧
    rechtsmittelNachAbs1 .p315 = .ausgeschlossen ∧ rechtsmittelNachAbs1 .andere = .nichtGeregelt := by decide

/-- Abs 2: Abgesondertes Rechtsmittel ist bei §§ 303, 307, 316 ausgeschlossen, bei anderen Bestimmungen nicht geregelt. -/
theorem abs2_319_beispiele :
    abgesondertesRechtsmittelNachAbs2 .p303 .stattgebend true = .ausgeschlossen ∧
    abgesondertesRechtsmittelNachAbs2 .p307 .stattgebend false = .ausgeschlossen ∧
    abgesondertesRechtsmittelNachAbs2 .p316 .abweisend false = .ausgeschlossen ∧
    abgesondertesRechtsmittelNachAbs2 .andere .abweisend false = .nichtGeregelt := by decide

/-- OGH RS0040520: Der Ausschluss gilt auch für abweisende Beschlüsse (ausgewiesen: Folge der Definition, die den Inhalt nicht liest). -/
theorem abs2_gilt_auch_bei_abweisung (g : Grundlage2) (s : Bool) :
    abgesondertesRechtsmittelNachAbs2 g .abweisend s = abgesondertesRechtsmittelNachAbs2 g .stattgebend s := by
  cases g <;> rfl

/-- OGH RS0040461: Ob ein Sachverständiger an der Einsicht beteiligt ist, ist unerheblich (ausgewiesen: Folge der Definition). -/
theorem sachverstaendiger_unerheblich (g : Grundlage2) (i : Inhalt) :
    abgesondertesRechtsmittelNachAbs2 g i true = abgesondertesRechtsmittelNachAbs2 g i false := by
  cases g <;> rfl

end AustrianLawLean.ZPO.ErneuerungUrkunden317
