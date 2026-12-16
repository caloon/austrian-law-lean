import AustrianLawLean.Grundlagen.Wertung

/-!
# Dienst- und Werkvertrag: Begriff, angemessenes Entgelt und persönliche Leistung (§§ 1151, 1152, 1153 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1151 (`NOR12018880`, Überschrift „Dienst- und Werkvertrag“ im Sechsundzwanzigsten Hauptstück „Von Verträgen über Dienstleistungen“), § 1152 (`NOR12018881`) und § 1153 (`NOR12018882`, Überschrift „1. Dienstvertrag“). Kündigung (§ 1159) und Fristen sind in `AngG.Arbeitsvertrag` modelliert; Entgelt und Fälligkeit folgen in `ABGB.DienstvertragEntgelt`, der Werkvertrag in `ABGB.Werkvertrag`.

Zitate:
* **§ 1151 ABGB:** „(1) Wenn jemand sich auf eine gewisse Zeit zur Dienstleistung für einen anderen verpflichtet, so entsteht ein Dienstvertrag; wenn jemand die Herstellung eines Werkes gegen Entgelt übernimmt, ein Werkvertrag. (2) Insoweit damit eine Geschäftsbesorgung (§ 1002) verbunden ist, müssen auch die Vorschriften über den Bevollmächtigungsvertrag beobachtet werden.“
* **§ 1152 ABGB:** „Ist im Vertrage kein Entgelt bestimmt und auch nicht Unentgeltlichkeit vereinbart, so gilt ein angemessenes Entgelt als bedungen.“
* **§ 1153 ABGB:** „Wenn sich aus dem Dienstvertrage oder aus den Umständen nichts anderes ergibt, hat der Dienstnehmer die Dienste in eigener Person zu leisten und ist der Anspruch auf die Dienste nicht übertragbar. Soweit über Art und Umfang der Dienste nichts vereinbart ist, sind die den Umständen nach angemessenen Dienste zu leisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1151 (514 Treffer), § 1152 (525 Treffer) und § 1153 (129 Treffer): jeweils die ersten zehn gelesen (einige nur im Anfang), die übrigen nicht abgefragt. Nicht abgefragt: VwGH und VfGH.
* **§ 1151, OGH RS0021494** (`ECLI:AT:OGH0002:1984:RS0021494`, zuletzt 8 ObA 2/26s): Für den Arbeitsvertrag sei die Verfügung des Arbeitgebers über die Arbeitskraft innerhalb eines bestimmten Zeitraums wesentlich, beim Werkvertrag komme es »auf das Ergebnis der Arbeitsleistung als eine in sich geschlossene Einheit« an. »Entscheidend ist, ob nach dem Parteiwillen die Zurverfügungstellung der Arbeitskraft erreicht und entlohnt werden soll oder ob die Herstellung eines bestimmten Arbeitserfolges Ziel des Vertrages und Grund der Entgeltzahlung ist.« **RS0021299** (`ECLI:AT:OGH0002:1984:RS0021299`): Der Arbeitnehmer schulde »eine auf Zeit abgestellte Arbeitsleistung, nicht aber einen bestimmten Erfolg seiner Arbeitsleistung« (Anfang des Rechtssatzes). **RS0021330** (`ECLI:AT:OGH0002:1955:RS0021330`): ‚Zur Unterscheidung: Dienstvertrag - Werkvertrag‘ (kein weiterer Text). **RS0013941** (`ECLI:AT:OGH0002:1980:RS0013941`): »Bei gemischten Verträgen ist für die Beurteilung jeder einzelnen Leistungspflicht die sachlich am meisten befriedigende Vorschrift heranzuziehen.«
* **§ 1151, OGH RS0028327** (`ECLI:AT:OGH0002:1988:RS0028327`): Kettenarbeitsverträge seien nur rechtmäßig, wenn die Aneinanderreihung befristeter Verträge durch besondere soziale oder wirtschaftliche Gründe gerechtfertigt ist (Anfang des Rechtssatzes; Rest nicht gelesen; siehe `AngG.Arbeitsvertrag`). **RS0019392** (`ECLI:AT:OGH0002:1936:RS0019392`): Der Vertrag des Rechtsanwalts mit seinem Klienten unterliege auch bei entgeltlicher Geschäftsbesorgung den Bestimmungen des Bevollmächtigungsvertrags (Anfang des Rechtssatzes).
* **§ 1152, OGH RS0021263** (`ECLI:AT:OGH0002:1987:RS0021263`, zuletzt 7 Ob 86/19m): »Wer Arbeitsleistungen in Anspruch nimmt, die nach Art und Umfang als "entgeltträchtig" anzusehen sind, hat diese auf Grund des in § 1152 ABGB zum Ausdruck kommenden Prinzips angemessen zu entlohnen, es sei denn, er bräuchte nicht damit zu rechnen, dass er diese Leistungen besonders zu vergüten hat.« **RS0021589** (`ECLI:AT:OGH0002:1990:RS0021589`): Nimmt der andere Teil die Arbeitsleistung bewusst entgegen, ohne dass ein Arbeitsvertrag angenommen werden kann, sei »eine analoge Anwendung des § 1152 ABGB mit dem Ergebnis vertretbar, dass die Arbeit dann angemessen zu entlohnen ist«. **RS0071999** (`ECLI:AT:OGH0002:1995:RS0071999`): Rangfolge der Rechtsgrundlagen für das Anwaltshonorar: Parteienvereinbarung, RATG, angemessenes Entgelt nach § 1152 (Anfang des Rechtssatzes). **RS0021733** und **RS0014539** betreffen die Lebensgemeinschaft und die betriebliche Übung (nicht modelliert).
* **§ 1153, OGH RS0021472** (`ECLI:AT:OGH0002:1979:RS0021472`): Für die Frage, welche Dienste der Arbeitnehmer zu leisten hat, sei grundsätzlich der Arbeitsvertrag maßgebend, der »die Gattung der Arbeit allgemein« umschreibe (Anfang des Rechtssatzes; Rest nicht gelesen). **RS0021449** (`ECLI:AT:OGH0002:1989:RS0021449`): Den Arbeitnehmer treffe neben der Pflicht zur Arbeit eine Treuepflicht (Fremdinteressenwahrungspflicht) (Anfang des Rechtssatzes). **RS0021267** (`ECLI:AT:OGH0002:1989:RS0021267`): Der Arbeitgeber habe neben Leben und Gesundheit auch andere immaterielle und materielle Interessen des Arbeitnehmers zu wahren (Anfang des Rechtssatzes). **RS0106178** (`ECLI:AT:OGH0002:1996:RS0106178`): Ein Gefäßchirurg habe aufgrund seines Anstellungsvertrages einen Anspruch auf Beschäftigung (Anfang des Rechtssatzes).

## Spannungen

**Wortlautfragen ohne Rechtssatz, die das Modell offenlässt oder nach dem Wortlaut entscheidet** (nicht als Spannung geführt):
* § 1151 Abs 1 spricht vom Dienstvertrag, wenn jemand sich „auf eine gewisse Zeit“ zur Dienstleistung verpflichtet; § 1159 Abs 1 setzt Dienstverhältnisse „ohne Zeitbestimmung“ voraus. Das Modell liest „auf eine gewisse Zeit“ als Zeitbezug der Leistung (die Leistung bemisst sich nach Zeit), nicht als Befristung; RS0021494 stellt auf die Verfügung über die Arbeitskraft ‚innerhalb eines bestimmten Zeitraumes‘ ab.
* § 1151 Abs 1 sagt nicht, was gilt, wenn beide Merkmale zugleich vorliegen oder keines. Das Modell führt dafür eigene Ausgänge (`gemischt`, `keinVonBeiden`); RS0013941 nennt für gemischte Verträge die sachlich am meisten befriedigende Vorschrift je Leistungspflicht.
* § 1152 setzt voraus, dass „kein Entgelt bestimmt“ ist. Ob ein auf null Cent bestimmtes Entgelt als Unentgeltlichkeit gilt, sagt der Wortlaut nicht; das Modell nimmt ein bestimmtes Entgelt von null als bestimmt (nicht als vereinbarte Unentgeltlichkeit).
* § 1152 gilt nach dem Wortlaut „im Vertrage“; für Leistungen ohne Vertrag nennen RS0021263 und RS0021589 ein Prinzip bzw. die analoge Anwendung. Das Modell führt nur den Vertragsfall.
* § 1153 Satz 1: Was „die Umstände“ sind, aus denen sich die Übertragbarkeit der Dienste ergibt, sagt der Wortlaut nicht; das Modell nimmt die Abweichung als Eingabe.

## Befunde

* **§ 1151 Abs 1: Wer sich zur zeitbezogenen Dienstleistung verpflichtet, schließt einen Dienstvertrag, wer die Herstellung eines Werkes gegen Entgelt übernimmt, einen Werkvertrag; trifft beides zu, liegt ein gemischter Vertrag vor; trifft nichts zu, ist § 1151 nicht erfüllt (`dienstvertrag_ohne_werk`, `werkvertrag_ohne_dienst`, `beides_gemischt`, `keines_von_beiden`).**
* **§ 1151 Abs 2: Die Vorschriften über den Bevollmächtigungsvertrag sind nur insoweit zu beachten, als mit einem Dienst- oder Werkvertrag eine Geschäftsbesorgung verbunden ist (`bevollmaechtigung_nur_mit_geschaeftsbesorgung`).**
* **§ 1152: Ist weder ein Entgelt bestimmt noch Unentgeltlichkeit vereinbart, gilt ein angemessenes Entgelt als bedungen; ist beides gegeben, ist der Vertrag widersprüchlich (`angemessen_ohne_abrede`, `bestimmtes_entgelt_geht_vor`, `unentgeltlich_vereinbart`, `null_ist_bestimmt`).**
* **§ 1153: Ohne abweichende Vereinbarung oder Umstände sind die Dienste in eigener Person zu leisten und der Anspruch ist nicht übertragbar, bei Fehlen einer Vereinbarung zu Art und Umfang sind die den Umständen nach angemessenen Dienste zu leisten (`eigene_person_ohne_abweichung`, `abweichung_hebt_beides_auf`, `art_und_umfang_angemessen`).**

**Annahmen:** (1) Alle Tatsachen (Zeitbezug der Leistung, Werkherstellung gegen Entgelt, Geschäftsbesorgung, vereinbartes Entgelt, vereinbarte Unentgeltlichkeit, Abweichung nach Vertrag oder Umständen, Vereinbarung über Art und Umfang) sind Eingaben. (2) Geld in ganzen Cent. (3) Der Parteiwille nach RS0021494 ist eine Wertung (`ja`, `nein`, `offen`).

## Nicht modelliert

* § 1151: die Abgrenzung im Einzelfall (persönliche Abhängigkeit, Weisungsgebundenheit, Eingliederung; der freie Dienstvertrag nach § 4 Abs 4 ASVG), das Kettenarbeitsverhältnis (RS0028327), gemischte Verträge im Einzelnen (RS0013941) und die Pflichten aus der Geschäftsbesorgung.
* § 1152: die Höhe des „angemessenen Entgelts“ (Verkehrsüblichkeit, Kollektivvertrag, Honorarordnung wie das RATG, RS0071999) und der Anspruch ohne Vertrag (RS0021263, RS0021589).
* § 1153: Treuepflicht und Fürsorge im Einzelnen (RS0021449, RS0021267), der Beschäftigungsanspruch (RS0106178), die Versetzung (§ 101 ArbVG) und die Umschreibung der Gattung der Arbeit im Arbeitsvertrag (RS0021472).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1151–1153 ABGB, OGH RS0021494 | `beides_gemischt`, `abgrenzung_offen_wenn_wille_offen`, `bestimmtes_entgelt_geht_vor`, `abweichung_hebt_beides_auf`

namespace AustrianLawLean.ABGB.DienstvertragBegriff

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Begriff (§ 1151) -/

/-- Art des Vertrags nach § 1151 Abs 1. -/
inductive Vertragsart where
  /-- Dienstvertrag: Verpflichtung zur zeitbezogenen Dienstleistung. -/
  | dienstvertrag
  /-- Werkvertrag: Übernahme der Herstellung eines Werkes gegen Entgelt. -/
  | werkvertrag
  /-- Beide Merkmale liegen vor; § 1151 sagt nicht, was gilt (RS0013941). -/
  | gemischt
  /-- Keines der beiden Merkmale; § 1151 Abs 1 ist nicht erfüllt. -/
  | keinVonBeiden
  deriving DecidableEq, Repr

/-- § 1151 Abs 1: Dienstvertrag, wenn jemand sich zur Dienstleistung für einen anderen verpflichtet (Zeitbezug); Werkvertrag, wenn jemand die Herstellung eines Werkes gegen Entgelt übernimmt. -/
def vertragsart1151 (dienstleistungFuerAnderen werkGegenEntgelt : Bool) : Vertragsart :=
  match dienstleistungFuerAnderen, werkGegenEntgelt with
  | true, false => .dienstvertrag
  | false, true => .werkvertrag
  | true, true => .gemischt
  | false, false => .keinVonBeiden

/-- § 1151 Abs 2: Die Vorschriften über den Bevollmächtigungsvertrag sind zu beobachten, soweit mit dem Dienst- oder Werkvertrag eine Geschäftsbesorgung verbunden ist. -/
def bevollmaechtigungAnzuwenden (art : Vertragsart) (geschaeftsbesorgung : Bool) : Bool :=
  geschaeftsbesorgung && decide (art ≠ .keinVonBeiden)

/-- Abgrenzung nach dem Parteiwillen (RS0021494): Soll die Zurverfügungstellung der Arbeitskraft entlohnt werden, ist es ein Dienstvertrag; soll die Herstellung eines bestimmten Arbeitserfolges entlohnt werden, ein Werkvertrag. `arbeitskraftSollEntlohntWerden` ist `ja` für den ersten, `nein` für den zweiten Fall und `offen`, wenn der Parteiwille nicht feststeht. -/
def abgrenzungNachParteiwillen (arbeitskraftSollEntlohntWerden : Wertung) : Option Vertragsart :=
  match arbeitskraftSollEntlohntWerden with
  | .ja => some .dienstvertrag
  | .nein => some .werkvertrag
  | .offen => none

/-- **Befund (§ 1151 Abs 1):** Nur Dienstleistung: Dienstvertrag. -/
theorem dienstvertrag_ohne_werk : vertragsart1151 true false = .dienstvertrag := rfl

/-- **Befund (§ 1151 Abs 1):** Nur Werkherstellung gegen Entgelt: Werkvertrag. -/
theorem werkvertrag_ohne_dienst : vertragsart1151 false true = .werkvertrag := rfl

/-- **Befund (§ 1151 Abs 1):** Beide Merkmale: gemischter Vertrag. -/
theorem beides_gemischt : vertragsart1151 true true = .gemischt := rfl

/-- **Befund (§ 1151 Abs 1):** Keines der Merkmale: weder Dienst- noch Werkvertrag. -/
theorem keines_von_beiden : vertragsart1151 false false = .keinVonBeiden := rfl

/-- **Befund (§ 1151 Abs 2):** Die Vorschriften über den Bevollmächtigungsvertrag gelten nur bei verbundener Geschäftsbesorgung und nur für einen Dienst-, Werk- oder gemischten Vertrag. -/
theorem bevollmaechtigung_nur_mit_geschaeftsbesorgung (a : Vertragsart) (g : Bool) :
    bevollmaechtigungAnzuwenden a g = true ↔ (g = true ∧ a ≠ .keinVonBeiden) := by
  cases a <;> cases g <;> decide

/-- **Befund (Rechtsprechung RS0021494):** Steht der Parteiwille nicht fest, bleibt die Abgrenzung offen, sie wird nie geraten. -/
theorem abgrenzung_offen_wenn_wille_offen : abgrenzungNachParteiwillen .offen = none := rfl

/-- **Befund (Rechtsprechung RS0021494):** Der Parteiwille bestimmt die Art, wenn er feststeht. -/
theorem abgrenzung_nach_wille :
    abgrenzungNachParteiwillen .ja = some .dienstvertrag ∧ abgrenzungNachParteiwillen .nein = some .werkvertrag := by
  decide

/-! ## Angemessenes Entgelt (§ 1152) -/

/-- Ergebnis nach § 1152. -/
inductive Entgelt where
  /-- Das Entgelt ist im Vertrag bestimmt (Betrag in Cent). -/
  | bestimmt (cent : Nat)
  /-- „ein angemessenes Entgelt als bedungen“. -/
  | angemessen
  /-- Unentgeltlichkeit ist vereinbart. -/
  | unentgeltlich
  /-- Entgelt bestimmt und zugleich Unentgeltlichkeit vereinbart; § 1152 regelt das nicht. -/
  | widerspruechlich
  deriving DecidableEq, Repr

/-- § 1152: Ist kein Entgelt bestimmt und auch nicht Unentgeltlichkeit vereinbart, gilt ein angemessenes Entgelt als bedungen. `bestimmtesEntgeltCent` ist `none`, wenn der Vertrag kein Entgelt bestimmt. -/
def entgelt1152 (bestimmtesEntgeltCent : Option Nat) (unentgeltlichVereinbart : Bool) : Entgelt :=
  match bestimmtesEntgeltCent, unentgeltlichVereinbart with
  | some c, false => .bestimmt c
  | some _, true => .widerspruechlich
  | none, true => .unentgeltlich
  | none, false => .angemessen

/-- **Befund (§ 1152):** Ohne bestimmtes Entgelt und ohne vereinbarte Unentgeltlichkeit gilt ein angemessenes Entgelt als bedungen. -/
theorem angemessen_ohne_abrede : entgelt1152 none false = .angemessen := rfl

/-- **Befund (§ 1152):** Ein bestimmtes Entgelt geht dem angemessenen vor, bei jedem Betrag. -/
theorem bestimmtes_entgelt_geht_vor (c : Nat) : entgelt1152 (some c) false = .bestimmt c := rfl

/-- **Befund (§ 1152):** Bei vereinbarter Unentgeltlichkeit gilt kein angemessenes Entgelt. -/
theorem unentgeltlich_vereinbart : entgelt1152 none true = .unentgeltlich := rfl

/-- **Befund (§ 1152, Annahme):** Ein auf null Cent bestimmtes Entgelt ist ein bestimmtes Entgelt und löst das angemessene nicht aus. -/
theorem null_ist_bestimmt : entgelt1152 (some 0) false = .bestimmt 0 ∧ entgelt1152 (some 0) false ≠ .angemessen := by
  decide

/-! ## Persönliche Leistung und Umfang der Dienste (§ 1153) -/

/-- Umfang der Dienste nach § 1153 Satz 2. -/
inductive Umfang where
  /-- Art und Umfang sind vereinbart. -/
  | vereinbart
  /-- „die den Umständen nach angemessenen Dienste“. -/
  | angemessen
  deriving DecidableEq, Repr

/-- Pflichtenlage des Dienstnehmers nach § 1153. -/
structure Pflichtenlage where
  /-- Die Dienste sind in eigener Person zu leisten. -/
  inEigenerPerson : Bool
  /-- Der Anspruch auf die Dienste ist nicht übertragbar. -/
  anspruchNichtUebertragbar : Bool
  /-- Art und Umfang der Dienste. -/
  umfang : Umfang
  deriving DecidableEq, Repr

/-- § 1153: Wenn sich aus dem Dienstvertrag oder den Umständen nichts anderes ergibt (`abweichung`), sind die Dienste in eigener Person zu leisten und ist der Anspruch nicht übertragbar; soweit über Art und Umfang nichts vereinbart ist (`artUmfangVereinbart` falsch), sind die den Umständen nach angemessenen Dienste zu leisten. -/
def pflichtenlage1153 (abweichung artUmfangVereinbart : Bool) : Pflichtenlage :=
  ⟨!abweichung, !abweichung, if artUmfangVereinbart then .vereinbart else .angemessen⟩

/-- **Befund (§ 1153 Satz 1):** Ohne Abweichung sind die Dienste in eigener Person zu leisten und der Anspruch ist nicht übertragbar. -/
theorem eigene_person_ohne_abweichung (u : Bool) :
    (pflichtenlage1153 false u).inEigenerPerson = true ∧ (pflichtenlage1153 false u).anspruchNichtUebertragbar = true := by
  simp [pflichtenlage1153]

/-- **Befund (§ 1153 Satz 1):** Ergibt sich aus Vertrag oder Umständen etwas anderes, entfallen beide Regeln. -/
theorem abweichung_hebt_beides_auf (u : Bool) :
    (pflichtenlage1153 true u).inEigenerPerson = false ∧ (pflichtenlage1153 true u).anspruchNichtUebertragbar = false := by
  simp [pflichtenlage1153]

/-- **Befund (§ 1153 Satz 2):** Nur wenn Art und Umfang nicht vereinbart sind, gilt der angemessene Umfang. -/
theorem art_und_umfang_angemessen (a : Bool) :
    (pflichtenlage1153 a false).umfang = .angemessen ∧ (pflichtenlage1153 a true).umfang = .vereinbart := by
  simp [pflichtenlage1153]

end AustrianLawLean.ABGB.DienstvertragBegriff
