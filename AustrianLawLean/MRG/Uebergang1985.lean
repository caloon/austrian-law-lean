import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten

/-!
# Übergangsbestimmungen aus BGBl. Nr. 559/1985 (Art. 4 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): Art. 4 (`NOR12160246`).

Zitate:
* **Art. 4 MRG (BGBl. Nr. 559/1985):**
  * Art 4 Z 1: „Dieses Bundesgesetz tritt mit 1. Jänner 1986 in Kraft.“
  * Art 4 Z 2: „Insoweit im folgenden nichts anderes bestimmt ist, gilt dieses Bundesgesetz auch für Miet- und Nutzungsverträge, die vor dem Inkrafttreten dieses Bundesgesetzes geschlossen worden sind.“
  * Art 4 Z 3 Satz 1: „Auf Mietverträge über Wohnungen der Ausstattungskategorie A, die vor dem Inkrafttreten dieses Bundesgesetzes geschlossen worden sind, sind die bisherigen Vorschriften über die Mietzinsbildung weiter anzuwenden.“
  * Art 4 Z 3 Satz 2: „Gleiches gilt für Wohnungen nach § 16 Abs. 1 Z 3a des Mietrechtsgesetzes in der Fassung des Art. I dieses Bundesgesetzes.“
  * Art 4 Z 4 Satz 1: „Ist in einer vor dem Inkrafttreten dieses Bundesgesetzes geschlossenen Mietzinsvereinbarung über eine Wohnung der Ausstattungskategorie A für den Fall einer Änderung der gesetzlichen Vorschriften über die Hauptmietzinshöhe eine Erhöhung des Hauptmietzinses oder eine Verpflichtung des Mieters zum Abschluß einer neuen Mietzinsvereinbarung vorgesehen, so ist diese Vereinbarung rechtsunwirksam.“
  * Art 4 Z 4 Satz 2: „Gleiches gilt für Wohnungen nach § 16 Abs. 1 Z 3a des Mietrechtsgesetzes in der Fassung des Art. I dieses Bundesgesetzes.“
  * Art 4 Z 5: „Ist für den Abschluß einer Mietzinsvereinbarung das Vorliegen einer in der Z 4 angeführten Zinsanpassungsklausel Beweggrund, so ist diese Vereinbarung rechtsunwirksam und es gilt die frühere Mietzinsvereinbarung weiter.“
  * Art 4 Z 6: „Die im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes bei Gericht (der Gemeinde, § 39 MRG) anhängigen Verfahren sind, soweit im folgenden nichts anderes bestimmt wird, nach den bisher in Geltung gestandenen Vorschriften durchzuführen.“
  * Art 4 Z 7 Satz 1: „Der § 16a des Mietrechtsgesetzes in der Fassung des Art. I dieses Bundesgesetzes ist auch auf die im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes noch nicht rechtskräftig abgeschlossenen streitigen und außerstreitigen Verfahren anzuwenden.“
  * Art 4 Z 7 Satz 2: „Zieht der Vermieter in einem solchen anhängigen Verfahren innerhalb von drei Monaten nach dem Inkrafttreten dieses Bundesgesetzes sein Begehren zurück, so gelten die Verfahrenskosten als gegenseitig aufgehoben.“
  * Art 4 Z 7 Satz 3: „Ist in einem solchen anhängigen Verfahren, das auf Antrag des Mieters eingeleitet worden ist, der Vermieter in der Folge nur deshalb unterlegen, weil § 16a des Mietrechtsgesetzes in der Fassung des Art. I dieses Bundesgesetzes in Kraft getreten ist, so sind die Verfahrenskosten gegenseitig aufzuheben.“
  * Art 4 Z 7 Satz 4: „Eine rechtskräftige Entscheidung steht der Anwendung des § 16a des Mietrechtsgesetzes in der Fassung des Art. I dieses Bundesgesetzes ab 1. Jänner 1986 nicht entgegen.“
  * Art 4 Z 8: „Die Bestimmungen des § 45 des Mietrechtsgesetzes in der Fassung des Art. I dieses Bundesgesetzes sind – mit Ausnahme des Abs. 1 Z 3 und des Abs. 6 – auch auf jene Erhaltungsbeiträge anzuwenden, deren Vorschreibung auf § 45 des Mietrechtsgesetzes in der am 1. Jänner 1982 in Geltung gestandenen Fassung beruht.“
  * Art 4 Z 9: „Die Bestimmungen des § 14d des Wohnungsgemeinnützigkeitsgesetzes sind – mit Ausnahme des Abs. 5 – auch auf jene Erhaltungsbeiträge anzuwenden, deren Vorschreibung auf § 14d des Wohnungsgemeinnützigkeitsgesetzes in der am 1. Jänner 1985 in Geltung gestandenen Fassung beruht.“
  * Art 4 Z 10: „Soweit in anderen bundesgesetzlichen Rechtsvorschriften die Begriffe … Erhaltungsbeitrag … und … Erhaltungsbeiträge … vorkommen, treten an deren Stelle die Begriffe … Erhaltungs- und Verbesserungsbeitrag … und … Erhaltungs- und Verbesserungsbeiträge … .“
  * Art 4 Z 11: „Mit der Vollziehung dieses Bundesgesetzes ist der Bundesminister für Justiz betraut.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das RIS führt keine Rechtsprechung zu dieser Übergangsbestimmung unter „MRG Art. 4“ (eine Abfrage ergibt dort keine Treffer, was nicht »keine Rechtsprechung« hieße); eine Suche unter dem Änderungsgesetz (BGBl. Nr. 559/1985) wurde nicht gemacht. VwGH und VfGH nicht abgefragt.
* Art. 4: nicht abgefragt (Übergangsbestimmung aus BGBl. Nr. 559/1985. Das RIS führt Rechtsprechung dazu nicht unter „MRG Art. 4“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; von Hand suchen, etwa `python3 tools/ris.py judikatur --suchworte "BGBl. Nr. 559/1985" --text`, oder als nicht abgefragt vermerken)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Z 3 Satz 2 sagt „Gleiches gilt für Wohnungen nach § 16 Abs. 1 Z 3a“; das Modell liest das als dieselbe Rechtsfolge (bisherige Mietzinsbildung) für Altverträge über solche Wohnungen (`mietzinsbildungBisherig`). Ebenso Z 4 Satz 2.
* Z 5 knüpft die Unwirksamkeit an den „Beweggrund“; das ist eine Wertung (Eingabe `beweggrund`), die das Modell nicht trifft.
* Z 6 knüpft an »im Zeitpunkt des Inkrafttretens … anhängige Verfahren«; ein am 1. Jänner 1986 anhängig gemachtes Verfahren ordnet der Wortlaut nicht zu (`.ungeregelt`).
* Z 7 Satz 1 erfasst die „noch nicht rechtskräftig abgeschlossenen“ Verfahren, Satz 4 stellt klar, dass auch eine rechtskräftige Entscheidung der Anwendung ab 1. Jänner 1986 nicht entgegensteht; das Modell rechnet beides zusammen (`p16aAnwendbar`), unabhängig von der Rechtskraft (`p16a_rechtskraft_unerheblich`). Satz 4 sagt nicht, ob eine rechtskräftig beendete Sache wieder aufzurollen ist.
* Z 7 Satz 2 nennt »drei Monate nach dem Inkrafttreten«; das Modell rechnet mit `Datum.plusMonate` und nimmt den Endtag der Dreimonatsfrist (1. April 1986) als noch rechtzeitig (Annahme, keine Fristverschiebung).

## Befunde

* **Inkrafttreten, frühere Verträge, Mietzinsbildung (Z 1 bis 3; `z2_z3_grenzen`):** Ab 1. Jänner 1986 gilt das Gesetz auch für früher geschlossene Verträge; für Kategorie-A-Wohnungen und Wohnungen nach § 16 Abs. 1 Z 3a bleibt die bisherige Mietzinsbildung.
* **Zinsanpassungsklauseln (Z 4 und 5; `klausel_grenzen`):** Eine in der Altvereinbarung vorgesehene Anpassung an geänderte gesetzliche Zinsvorschriften ist unwirksam; war sie Beweggrund einer neuen Vereinbarung, gilt die frühere weiter.
* **Verfahren (Z 6 und 7; `verfahren_grenzen`, `z7_grenzen`, `p16a_rechtskraft_unerheblich`):** Anhängige Verfahren laufen nach bisherigem Recht, außer § 16a, der ab 1. Jänner 1986 unabhängig von der Rechtskraft gilt; Kostenregeln bei Rücknahme innerhalb von drei Monaten und bei Unterliegen nur wegen § 16a.
* **Erhaltungsbeiträge (Z 8 und 9; `z8_z9_beispiele`):** § 45 neu (ohne Abs. 1 Z 3 und Abs. 6) und § 14d WGG (ohne Abs. 5) gelten auch für Beiträge aus älteren Fassungen.

**Annahmen:** Alle Tage sind Eingaben ohne Voreinstellung; Tatsachen (`abweichend`, `kategorieA`, `anpassungsklausel`, `beruhtAufFassung1982`) sind Pflichtfelder. `.ungeregelt` heißt: die Bestimmung sagt nichts. Was § 16a, § 45 und § 14d WGG selbst regeln, steht nicht in diesem Modul.

## Nicht modelliert

* @nicht-modelliert art4/z10: Begriffsersetzung in anderen Bundesgesetzen (»Erhaltungsbeitrag« wird zu »Erhaltungs- und Verbesserungsbeitrag«), keine Rechenregel; nur zitiert.
* @nicht-modelliert art4/z11: Vollziehungsklausel (Bundesminister für Justiz), Organisationsnorm ohne Zahl, Frist oder Ausnahme; nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen aus BGBl. Nr. 559/1985 (Art. 4 MRG) (Übergang, Stichtage) | `z2_z3_grenzen`, `klausel_grenzen`, `verfahren_grenzen`, `z7_grenzen`, `p16a_rechtskraft_unerheblich`, `z8_z9_beispiele`

namespace AustrianLawLean.MRG.Uebergang1985

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung vor nach)
open AustrianLawLean.MRG.Ausserkrafttreten (auchVorherBegruendet anhaengigZumStichtag)

/-- Art. 4 Z 1 (BGBl. Nr. 559/1985):
    @key art4/z1
    Das Bundesgesetz tritt mit 1. Jänner 1986 in Kraft. -/
def inkraft1986 : Datum := ⟨1986, 1, 1⟩

/-- Art. 4 Z 2:
    @key art4/z2
    Soweit im Folgenden nichts anderes bestimmt ist (`abweichend`), gilt das Bundesgesetz auch für Miet- und Nutzungsverträge, die vor dem Inkrafttreten geschlossen worden sind (Baustein `auchVorherBegruendet`). -/
def auchFruehereVertraege (abschluss tag : Datum) (abweichend : Bool) : Anwendung :=
  auchVorherBegruendet inkraft1986 abschluss tag abweichend

/-- Art. 4 Z 3 Satz 1 und 2:
    @key art4/z3/satz1
    @key art4/z3/satz2
    Auf Mietverträge über Wohnungen der Ausstattungskategorie A (`kategorieA`) und gleichermaßen über Wohnungen nach § 16 Abs. 1 Z 3a MRG in der neuen Fassung (`wohnungZ3a`), die vor dem Inkrafttreten geschlossen worden sind,
    sind die bisherigen Vorschriften über die Mietzinsbildung weiter anzuwenden (`.bisherig`); für andere Verträge ordnet Z 3 nichts an (`.ungeregelt`). -/
def mietzinsbildungBisherig (abschluss : Datum) (kategorieA wohnungZ3a : Bool) : Anwendung :=
  if vor abschluss inkraft1986 && (kategorieA || wohnungZ3a) then .bisherig else .ungeregelt

/-- Art. 4 Z 4 Satz 1 und 2:
    @key art4/z4/satz1
    @key art4/z4/satz2
    Eine vor dem Inkrafttreten geschlossene Mietzinsvereinbarung über eine Wohnung der Kategorie A (oder nach § 16 Abs. 1 Z 3a MRG), die für den Fall einer Änderung der gesetzlichen Vorschriften über die Hauptmietzinshöhe eine
    Erhöhung oder die Verpflichtung zum Abschluss einer neuen Mietzinsvereinbarung vorsieht (`anpassungsklausel`), ist rechtsunwirksam (`ja`); sonst ordnet Z 4 nichts an (`nein`). -/
def anpassungsklauselUnwirksam (abschluss : Datum) (kategorieAOderZ3a anpassungsklausel : Bool) : Wertung :=
  ofBool (vor abschluss inkraft1986 && kategorieAOderZ3a && anpassungsklausel)

/-- Art. 4 Z 5:
    @key art4/z5
    War für den Abschluss einer Mietzinsvereinbarung das Vorliegen einer in Z 4 angeführten Zinsanpassungsklausel Beweggrund (`beweggrund`, Wertung), ist diese Vereinbarung rechtsunwirksam, und die frühere Mietzinsvereinbarung
    gilt weiter (`ja`); fehlt die Klausel (`klauselNachZ4`) oder war sie nicht der Beweggrund, ordnet Z 5 nichts an (`nein`); ist der Beweggrund offen, bleibt es offen. -/
def fruehereVereinbarungGiltWeiter (klauselNachZ4 : Bool) (beweggrund : Wertung) : Wertung :=
  und (ofBool klauselNachZ4) beweggrund

/-- Art. 4 Z 6:
    @key art4/z6
    Die im Zeitpunkt des Inkrafttretens bei Gericht (der Gemeinde) anhängigen Verfahren sind, soweit nichts anderes bestimmt wird (`abweichend`, etwa Z 7), nach den bisherigen Vorschriften durchzuführen (Baustein `anhaengigZumStichtag`). -/
def anhaengigeVerfahren (anhaengigGemacht : Datum) (beendet : Option Datum) (abweichend : Bool) : Anwendung :=
  if abweichend then .ungeregelt else anhaengigZumStichtag inkraft1986 anhaengigGemacht beendet

/-- Art. 4 Z 7 Satz 1 und 4:
    @key art4/z7/satz1
    @key art4/z7/satz4
    § 16a MRG in der neuen Fassung ist auch auf die im Zeitpunkt des Inkrafttretens noch nicht rechtskräftig abgeschlossenen Verfahren anzuwenden (Satz 1); eine rechtskräftige Entscheidung steht der Anwendung ab dem 1. Jänner 1986 nicht entgegen
    (Satz 4). Beides zusammen: Ab dem 1. Jänner 1986 ist § 16a anzuwenden (`.neu`), ob oder wann eine Entscheidung rechtskräftig wurde (`_rechtskraftAm`), ist unerheblich (siehe `p16a_rechtskraft_unerheblich`). Vor dem 1. Jänner 1986: `.ungeregelt`. -/
def p16aAnwendbar (_rechtskraftAm : Option Datum) (tag : Datum) : Anwendung :=
  if Datum.le inkraft1986 tag then .neu else .ungeregelt

/-- Art. 4 Z 7 Satz 2:
    @key art4/z7/satz2
    Zieht der Vermieter in einem solchen anhängigen Verfahren innerhalb von drei Monaten nach dem Inkrafttreten sein Begehren zurück, gelten die Verfahrenskosten als gegenseitig aufgehoben: Rücknahme ab dem Inkrafttreten bis drei Monate danach (`Datum.plusMonate`). -/
def kostenGegenseitigAufgehoben (rueckziehungAm : Datum) : Bool :=
  Datum.le inkraft1986 rueckziehungAm && Datum.le rueckziehungAm (Datum.plusMonate inkraft1986 3)

/-- Art. 4 Z 7 Satz 3:
    @key art4/z7/satz3
    Ist in einem solchen anhängigen, auf Antrag des Mieters eingeleiteten Verfahren der Vermieter nur deshalb unterlegen, weil § 16a MRG in Kraft getreten ist, sind die Verfahrenskosten gegenseitig aufzuheben. -/
def kostenAufheben (aufAntragDesMieters unterlegenNurWegenP16a : Bool) : Bool :=
  aufAntragDesMieters && unterlegenNurWegenP16a

/-- Art. 4 Z 8:
    @key art4/z8
    § 45 MRG in der neuen Fassung ist, mit Ausnahme von Abs. 1 Z 3 und Abs. 6, auch auf Erhaltungsbeiträge anzuwenden, deren Vorschreibung auf § 45 in der am 1. Jänner 1982 geltenden Fassung beruht. -/
inductive Teil45 where
  /-- § 45 Abs. 1 Z 3 (ausgenommen). -/
  | abs1z3
  /-- § 45 Abs. 6 (ausgenommen). -/
  | abs6
  /-- Jeder andere Teil von § 45. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Art. 4 Z 8: Wendet man § 45 neu auf einen Erhaltungsbeitrag an, dessen Vorschreibung auf § 45 in der Fassung vom 1. Jänner 1982 beruht (`beruhtAufFassung1982`)? `.neu` für die übrigen Teile, `.neuGiltNicht` für die ausgenommenen
    Teile, `.ungeregelt`, wenn die Vorschreibung nicht auf dieser Fassung beruht. -/
def p45AufAlteBeitraege (beruhtAufFassung1982 : Bool) (teil : Teil45) : Anwendung :=
  if !beruhtAufFassung1982 then .ungeregelt
  else match teil with
    | .uebrige => .neu
    | .abs1z3 | .abs6 => .neuGiltNicht

/-- Art. 4 Z 9: Teile des § 14d WGG. -/
inductive Teil14d where
  /-- § 14d Abs. 5 WGG (ausgenommen). -/
  | abs5
  /-- Jeder andere Teil von § 14d WGG. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Art. 4 Z 9:
    @key art4/z9
    § 14d WGG ist, mit Ausnahme des Abs. 5, auch auf Erhaltungsbeiträge anzuwenden, deren Vorschreibung auf § 14d WGG in der am 1. Jänner 1985 geltenden Fassung beruht (`beruhtAufFassung1985`). -/
def p14dAufAlteBeitraege (beruhtAufFassung1985 : Bool) (teil : Teil14d) : Anwendung :=
  if !beruhtAufFassung1985 then .ungeregelt
  else match teil with
    | .uebrige => .neu
    | .abs5 => .neuGiltNicht

/-- **Befund (Z 1 bis 3):** Ein Mietvertrag vom 31. Dezember 1985 ist ab dem Inkrafttreten vom neuen Gesetz erfasst, einer vom 1. Jänner 1986 nicht (ungeregelt); Verträge über Kategorie-A-Wohnungen und Wohnungen nach § 16 Abs. 1 Z 3a
    vom 31. Dezember 1985 behalten die bisherige Mietzinsbildung, vom 1. Jänner 1986 nicht, andere Verträge nie. -/
theorem z2_z3_grenzen :
    auchFruehereVertraege ⟨1985, 12, 31⟩ ⟨1986, 1, 1⟩ false = .neu ∧ auchFruehereVertraege ⟨1986, 1, 1⟩ ⟨1986, 1, 1⟩ false = .ungeregelt ∧
    auchFruehereVertraege ⟨1985, 12, 31⟩ ⟨1986, 1, 1⟩ true = .ungeregelt ∧
    mietzinsbildungBisherig ⟨1985, 12, 31⟩ true false = .bisherig ∧ mietzinsbildungBisherig ⟨1985, 12, 31⟩ false true = .bisherig ∧
    mietzinsbildungBisherig ⟨1986, 1, 1⟩ true false = .ungeregelt ∧ mietzinsbildungBisherig ⟨1985, 12, 31⟩ false false = .ungeregelt := by
  decide

/-- **Befund (Z 4 und 5):** Eine Zinsanpassungsklausel in einer Altvereinbarung über eine Kategorie-A-Wohnung ist unwirksam, in einer vom 1. Jänner 1986 oder ohne Kategorie A oder ohne Klausel nicht; die frühere Vereinbarung gilt weiter, wenn die Klausel
    Beweggrund war; war der Beweggrund nicht gegeben, nicht; offener Beweggrund bleibt offen, außer die Klausel fehlt (feststehend schlägt offen). -/
theorem klausel_grenzen :
    anpassungsklauselUnwirksam ⟨1985, 12, 31⟩ true true = ja ∧ anpassungsklauselUnwirksam ⟨1986, 1, 1⟩ true true = nein ∧
    anpassungsklauselUnwirksam ⟨1985, 12, 31⟩ false true = nein ∧ anpassungsklauselUnwirksam ⟨1985, 12, 31⟩ true false = nein ∧
    fruehereVereinbarungGiltWeiter true ja = ja ∧ fruehereVereinbarungGiltWeiter true nein = nein ∧
    fruehereVereinbarungGiltWeiter true offen = offen ∧ fruehereVereinbarungGiltWeiter false offen = nein := by
  decide

/-- **Befund (Z 6):** Ein am 31. Dezember 1985 eingebrachtes und noch offenes Verfahren läuft nach bisherigem Recht, ein am 1. Jänner 1986 eingebrachtes nicht (ungeregelt); ein vorher beendetes ist nicht anhängig; gilt eine
    abweichende Bestimmung (Z 7), entscheidet sie. -/
theorem verfahren_grenzen :
    anhaengigeVerfahren ⟨1985, 12, 31⟩ none false = .bisherig ∧ anhaengigeVerfahren ⟨1986, 1, 1⟩ none false = .ungeregelt ∧
    anhaengigeVerfahren ⟨1985, 12, 30⟩ (some ⟨1985, 12, 31⟩) false = .ungeregelt ∧ anhaengigeVerfahren ⟨1985, 12, 31⟩ none true = .ungeregelt := by
  decide

/-- **Befund (Z 7):** Ab dem 1. Jänner 1986 gilt § 16a, am 31. Dezember 1985 nicht; die Kosten sind aufgehoben bei Rücknahme am 1. April 1986 (drei Monate nach dem Inkrafttreten), nicht am 2. April; auch nicht am Tag vor dem Inkrafttreten;
    Satz 3 nur mit beiden Voraussetzungen. -/
theorem z7_grenzen :
    p16aAnwendbar none ⟨1986, 1, 1⟩ = .neu ∧ p16aAnwendbar none ⟨1985, 12, 31⟩ = .ungeregelt ∧
    kostenGegenseitigAufgehoben ⟨1986, 4, 1⟩ = true ∧ kostenGegenseitigAufgehoben ⟨1986, 4, 2⟩ = false ∧
    kostenGegenseitigAufgehoben ⟨1986, 1, 1⟩ = true ∧ kostenGegenseitigAufgehoben ⟨1985, 12, 31⟩ = false ∧
    kostenAufheben true true = true ∧ kostenAufheben true false = false ∧ kostenAufheben false true = false := by
  decide +kernel

/-- **Dokumentationssatz:** Satz 4 sagt, die rechtskräftige Entscheidung stehe der Anwendung nicht entgegen: Ob und wann das Verfahren rechtskräftig wurde, ändert nichts. Der Beweis ist `rfl` über einen unbenutzten Parameter; die Mutationsprüfung kann diesen Satz nicht brechen, die inhaltliche Aussage tragen die Grenzfälle in `z7_grenzen`. -/
theorem p16a_rechtskraft_unerheblich (r r' : Option Datum) (tag : Datum) : p16aAnwendbar r tag = p16aAnwendbar r' tag := by
  rfl

/-- **Befund (Z 8 und 9):** Auf alte Erhaltungsbeiträge gilt § 45 neu bis auf Abs. 1 Z 3 und Abs. 6, § 14d WGG bis auf Abs. 5; beruht die Vorschreibung auf keiner der genannten Fassungen, ordnen Z 8 und Z 9 nichts an. -/
theorem z8_z9_beispiele :
    p45AufAlteBeitraege true .uebrige = .neu ∧ p45AufAlteBeitraege true .abs1z3 = .neuGiltNicht ∧ p45AufAlteBeitraege true .abs6 = .neuGiltNicht ∧
    p45AufAlteBeitraege false .uebrige = .ungeregelt ∧
    p14dAufAlteBeitraege true .uebrige = .neu ∧ p14dAufAlteBeitraege true .abs5 = .neuGiltNicht ∧ p14dAufAlteBeitraege false .abs5 = .ungeregelt := by
  decide

end AustrianLawLean.MRG.Uebergang1985
