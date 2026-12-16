import AustrianLawLean.Grundlagen.Datum

/-!
# Baustein: erstmalige Anwendung nach den Übergangsbestimmungen der Änderungsgesetze zum EStG 1988

Dieser Baustein enthält keine Rechtsnorm und keinen Gesetzestext; er fasst die Anknüpfungsformeln zusammen, die die
Übergangsbestimmungen der Änderungsgesetze (Artikel am Ende der Novellen, im RIS beim EStG 1988 geführt) immer wieder
verwenden: „wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für das Kalenderjahr …“, „wenn die
Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Jahresausgleich festgesetzt wird, für Lohnzahlungszeiträume,
die nach dem … enden“ und „beim Steuerabzug in sonstigen Fällen für Zeiträume nach dem …“. Die Module `Uebergang1989` bis
`Uebergang2009` (alle unter `EStG/`) verwenden ihn; die Wortlaute stehen dort. Er ist nicht der Baustein für den Anwendungsbeginn des Gesetzes selbst (§ 125 EStG 1988): Dafür steht `EStG.Anwendungsbeginn` (Anordnung mit `hierNichtGeregelt`, Vorbehalt § 123). Beide Rechnungen sind für die Stichtage von 1989 gleichgesetzt (`Uebergang1989.z1_gleich_paragraph125`); der Name ist bewusst anders gewählt.

## Rechtsprechung

Nicht abgefragt (kein Gesetzestext).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* „Für Zeiträume nach dem 31. Dezember …“ sagt nicht, ob ein Zeitraum erfasst ist, der den Stichtag überspannt. Das Modell
  gibt dafür `Greifen.offen`, nicht „anzuwenden“ und nicht „noch nicht“.
* „Erstmalig“ und „nach dem …“ sagen, ab wann die neue Fassung anzuwenden ist; welche Fassung davor gilt, sagen sie nicht. Das
  Modell gibt davor `Greifen.greiftNicht`, was nur „die neue Fassung ist noch nicht anzuwenden“ heißt.

## Befunde

* **Gleichlauf von Veranlagung und Abzug (`lohn_gleichlauf_veranlagung`):** „Lohnzahlungszeiträume, die nach dem 31. Dezember
  des Vorjahres enden“ und „Veranlagung für das Kalenderjahr“ greifen für jedes gültige Enddatum zugleich: Der Zeitraum fällt
  in ein Jahr ab dem ersten Jahr genau dann, wenn er nach dem 31. Dezember des Vorjahres endet.

**Annahmen:** Die Tage sind Eingaben; Zeiträume haben Beginn und Ende, der Beginn liegt nicht nach dem Ende (nicht geprüft).

## Mutationstest

Ein Überlebender (`dreiteilung`, Zeile `| .veranlagt j => veranlagung erstesJahr j` zu `abJahr erstesJahr j`): gleichwertige Mutation, denn `veranlagung` ist per Definition `abJahr`. Alle anderen Mutanten sind getötet.

## Nicht modelliert

Nichts; der Baustein hat keine Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Baustein ohne Gesetzestext: erstmalige Anwendung nach den Übergangsbestimmungen der Änderungsgesetze zum EStG 1988 (Veranlagung, Lohnzahlungszeitraum, sonstiger Steuerabzug) | `nachTag_grenze`, `zeitraumNach_grenzen`, `dreiteilung_beispiel`, `lohn_gleichlauf_veranlagung`

namespace AustrianLawLean.EStG.NovellenAnwendung

open AustrianLawLean.Grundlagen

/-- Ergebnis einer Anknüpfungsformel („erstmalig …“, „nach dem …“, „bis …“, „vor dem …“): Greift die Regel? -/
inductive Greifen where
  /-- Die Regel greift (die neue Fassung ist anzuwenden, die Frist läuft, die Befugnis besteht). -/
  | greift
  /-- Die Regel greift nach dem Wortlaut (noch oder nicht mehr) nicht; welche Fassung stattdessen gilt, sagt die Formel nicht. -/
  | greiftNicht
  /-- Der Wortlaut lässt offen, ob die Regel greift (etwa Zeitraum über den Stichtag hinweg, Fall nicht genannt). -/
  | offen
  deriving DecidableEq, Repr

/-- Ein Zeitraum von `beginn` bis `ende` (beide Tage gehören dazu). -/
structure Zeitraum where
  /-- Erster Tag. -/
  beginn : Datum
  /-- Letzter Tag. -/
  ende : Datum
  deriving DecidableEq, Repr

/-- „Erstmalig für das Jahr `erstesJahr`“: ab diesem Jahr greift die Regel, davor nicht. -/
def abJahr (erstesJahr jahr : Nat) : Greifen :=
  if erstesJahr ≤ jahr then .greift else .greiftNicht

/-- „Erstmalig bei der Veranlagung für das Kalenderjahr `erstesJahr`“. -/
def veranlagung (erstesJahr veranlagungsjahr : Nat) : Greifen := abJahr erstesJahr veranlagungsjahr

/-- „Nach dem `stichtag`“ für einen Tag: der Tag liegt streng nach dem Stichtag. -/
def nachTag (stichtag tag : Datum) : Greifen :=
  if Datum.lt stichtag tag then .greift else .greiftNicht

/-- „Bis zum `letzterTag`“ (einschließlich) für einen Tag: der Tag liegt nicht nach dem letzten Tag. -/
def bisTag (letzterTag tag : Datum) : Greifen :=
  if Datum.le tag letzterTag then .greift else .greiftNicht

/-- „Für Lohnzahlungszeiträume, die nach dem `stichtag` enden“: der Zeitraum endet streng nach dem Stichtag. -/
def endetNach (stichtag : Datum) (z : Zeitraum) : Greifen := nachTag stichtag z.ende

/-- „Für Lohnzahlungszeiträume, die nach dem `stichtag` beginnen“: der Zeitraum beginnt streng nach dem Stichtag. -/
def beginntNach (stichtag : Datum) (z : Zeitraum) : Greifen := nachTag stichtag z.beginn

/-- „Für Zeiträume nach dem `stichtag`“: liegt der ganze Zeitraum nach dem Stichtag, greift die Regel; liegt er ganz bis
    einschließlich Stichtag, nicht; überspannt er den Stichtag, lässt der Wortlaut es offen. -/
def zeitraumNach (stichtag : Datum) (z : Zeitraum) : Greifen :=
  if Datum.lt stichtag z.beginn then .greift
  else if Datum.le z.ende stichtag then .greiftNicht
  else .offen

/-- Das Kalenderjahr `j` als Zeitraum (1. Jänner bis 31. Dezember), etwa für die Veranlagung. -/
def kalenderjahr (j : Nat) : Zeitraum := ⟨⟨j, 1, 1⟩, ⟨j, 12, 31⟩⟩

/-- Die Art, wie die Steuer erhoben wird, für die Formel in drei Teilen. -/
inductive Erhebung where
  /-- Die Einkommensteuer wird veranlagt; Veranlagungsjahr. -/
  | veranlagt (jahr : Nat)
  /-- Abzug oder Jahresausgleich (Lohnsteuer); Lohnzahlungszeitraum. -/
  | lohnsteuer (zeitraum : Zeitraum)
  /-- Steuerabzug in sonstigen Fällen; Zeitraum. -/
  | sonstigerAbzug (zeitraum : Zeitraum)
  deriving DecidableEq, Repr

/-- Letzter Tag des Vorjahres von `erstesJahr`: der Stichtag „nach dem 31. Dezember …“. -/
def vorjahresende (erstesJahr : Nat) : Datum := ⟨erstesJahr - 1, 12, 31⟩

/-- Die Dreiteilung der Übergangsbestimmungen: veranlagt erstmalig für das Kalenderjahr `erstesJahr`, Abzug oder
    Jahresausgleich für Lohnzahlungszeiträume, die nach dem 31. Dezember des Vorjahres enden, sonstiger Steuerabzug für
    Zeiträume nach diesem Tag. Nennt die Bestimmung den sonstigen Steuerabzug nicht (`sonstigerGenannt = false`), ist dafür
    nichts geregelt (`offen`). -/
def dreiteilung (erstesJahr : Nat) (sonstigerGenannt : Bool) : Erhebung → Greifen
  | .veranlagt j => veranlagung erstesJahr j
  | .lohnsteuer z => endetNach (vorjahresende erstesJahr) z
  | .sonstigerAbzug z => if sonstigerGenannt then zeitraumNach (vorjahresende erstesJahr) z else .offen

/-- Ein Lohnzahlungszeitraum endet im Jahr `d.jahr`; die Abzugsregel (endet nach dem 31. Dezember des Vorjahres von
    `erstesJahr`) und die Veranlagungsregel (Jahr ab `erstesJahr`) stimmen für jedes gültige Enddatum überein. -/
theorem lohn_gleichlauf_veranlagung (erstesJahr : Nat) (h1 : 1 ≤ erstesJahr) (z : Zeitraum) (hz : z.ende.gueltig = true) :
    endetNach (vorjahresende erstesJahr) z = veranlagung erstesJahr z.ende.jahr := by
  have hm : z.ende.monat ≤ 12 := by
    have := hz; simp [Datum.gueltig] at this; omega
  have ht : z.ende.tag ≤ 31 := Datum.tag_le_31 z.ende hz
  unfold endetNach nachTag veranlagung abJahr vorjahresende Datum.lt
  by_cases h : erstesJahr ≤ z.ende.jahr
  · have h2 : erstesJahr - 1 < z.ende.jahr := by omega
    simp [h2, h]
  · have h2 : ¬ (erstesJahr - 1 < z.ende.jahr) := by omega
    have h3 : ¬ (erstesJahr - 1 = z.ende.jahr ∧ 12 < z.ende.monat) := by omega
    have h4 : ¬ (erstesJahr - 1 = z.ende.jahr ∧ 12 = z.ende.monat ∧ 31 < z.ende.tag) := by omega
    simp [h, h2]
    omega

/-- **Satz (nach dem Stichtag, beidseitig):** Am Stichtag selbst greift „nach dem …“ nicht, am Tag danach schon; über Monats-
    und Jahresgrenzen hinweg (31. Dezember 1988 gegen 1. Jänner 1989, 30. April gegen 1. Mai). -/
theorem nachTag_grenze :
    nachTag ⟨1988, 12, 31⟩ ⟨1988, 12, 31⟩ = .greiftNicht ∧ nachTag ⟨1988, 12, 31⟩ ⟨1989, 1, 1⟩ = .greift ∧
    nachTag ⟨1988, 12, 31⟩ ⟨1988, 12, 30⟩ = .greiftNicht ∧
    nachTag ⟨1995, 4, 30⟩ ⟨1995, 4, 30⟩ = .greiftNicht ∧ nachTag ⟨1995, 4, 30⟩ ⟨1995, 5, 1⟩ = .greift := by
  decide

/-- **Satz (bis zum letzten Tag, beidseitig):** Der letzte Tag gehört noch dazu, der Tag danach nicht mehr. -/
theorem bisTag_grenze :
    bisTag ⟨1993, 12, 31⟩ ⟨1993, 12, 31⟩ = .greift ∧ bisTag ⟨1993, 12, 31⟩ ⟨1994, 1, 1⟩ = .greiftNicht ∧
    bisTag ⟨1993, 12, 31⟩ ⟨1993, 12, 30⟩ = .greift := by
  decide

/-- **Satz (Veranlagung, beidseitig):** Das erste Jahr greift, das Jahr davor nicht, spätere Jahre greifen. -/
theorem veranlagung_grenze :
    veranlagung 1989 1988 = .greiftNicht ∧ veranlagung 1989 1989 = .greift ∧ veranlagung 1989 1990 = .greift := by
  decide

/-- **Satz (Zeitraum nach dem Stichtag, drei Fälle):** Ein Zeitraum ab dem Tag nach dem Stichtag greift, einer bis zum
    Stichtag nicht, einer über den Stichtag hinweg ist offen. -/
theorem zeitraumNach_grenzen :
    zeitraumNach ⟨1988, 12, 31⟩ ⟨⟨1989, 1, 1⟩, ⟨1989, 1, 31⟩⟩ = .greift ∧
    zeitraumNach ⟨1988, 12, 31⟩ ⟨⟨1988, 12, 1⟩, ⟨1988, 12, 31⟩⟩ = .greiftNicht ∧
    zeitraumNach ⟨1988, 12, 31⟩ ⟨⟨1988, 12, 31⟩, ⟨1989, 1, 30⟩⟩ = .offen ∧
    zeitraumNach ⟨1988, 12, 31⟩ ⟨⟨1988, 12, 1⟩, ⟨1989, 1, 1⟩⟩ = .offen := by
  decide

/-- **Satz (Dreiteilung, Beispiel 1989):** Veranlagung 1988 greift nicht, 1989 greift; Lohnzahlungszeitraum bis 31. Dezember 1988
    greift nicht, bis 1. Jänner 1989 greift; sonstiger Steuerabzug nur, wenn die Bestimmung ihn nennt. -/
theorem dreiteilung_beispiel :
    dreiteilung 1989 true (.veranlagt 1988) = .greiftNicht ∧ dreiteilung 1989 true (.veranlagt 1989) = .greift ∧
    dreiteilung 1989 true (.lohnsteuer ⟨⟨1988, 12, 1⟩, ⟨1988, 12, 31⟩⟩) = .greiftNicht ∧
    dreiteilung 1989 true (.lohnsteuer ⟨⟨1988, 12, 2⟩, ⟨1989, 1, 1⟩⟩) = .greift ∧
    dreiteilung 1989 true (.sonstigerAbzug ⟨⟨1989, 1, 1⟩, ⟨1989, 1, 31⟩⟩) = .greift ∧
    dreiteilung 1989 true (.sonstigerAbzug ⟨⟨1988, 12, 1⟩, ⟨1988, 12, 31⟩⟩) = .greiftNicht ∧
    dreiteilung 1989 false (.sonstigerAbzug ⟨⟨1989, 1, 1⟩, ⟨1989, 1, 31⟩⟩) = .offen := by
  decide

/-- **Satz (Beginn nach dem Stichtag, beidseitig):** Ein Lohnzahlungszeitraum, der am Stichtag beginnt, fällt nicht darunter, einer ab dem
    Tag danach schon; das Ende spielt keine Rolle, und Stichtag und Beginn sind nicht vertauschbar. -/
theorem beginntNach_grenze :
    beginntNach ⟨1995, 4, 30⟩ ⟨⟨1995, 4, 30⟩, ⟨1995, 5, 29⟩⟩ = .greiftNicht ∧
    beginntNach ⟨1995, 4, 30⟩ ⟨⟨1995, 5, 1⟩, ⟨1995, 5, 31⟩⟩ = .greift ∧
    beginntNach ⟨1995, 4, 30⟩ ⟨⟨1995, 4, 1⟩, ⟨1995, 5, 31⟩⟩ = .greiftNicht ∧
    beginntNach ⟨1995, 4, 30⟩ ⟨⟨1995, 5, 1⟩, ⟨1995, 5, 1⟩⟩ = .greift ∧
    beginntNach ⟨1995, 5, 1⟩ ⟨⟨1995, 4, 30⟩, ⟨1995, 6, 1⟩⟩ = .greiftNicht := by
  decide

/-- **Satz (Ende nach dem Stichtag, beidseitig):** Ein Lohnzahlungszeitraum, der am Stichtag endet, fällt nicht darunter, einer, der am Tag
    danach endet, schon; der Beginn spielt keine Rolle. -/
theorem endetNach_grenze :
    endetNach ⟨1988, 12, 31⟩ ⟨⟨1988, 12, 1⟩, ⟨1988, 12, 31⟩⟩ = .greiftNicht ∧
    endetNach ⟨1988, 12, 31⟩ ⟨⟨1988, 12, 2⟩, ⟨1989, 1, 1⟩⟩ = .greift ∧
    endetNach ⟨1988, 12, 31⟩ ⟨⟨1987, 1, 1⟩, ⟨1989, 1, 1⟩⟩ = .greift := by
  decide

/-- **Satz (Vorjahresende):** Der Stichtag „nach dem 31. Dezember …“ ist für jedes Jahr ein gültiger Kalendertag, nämlich der
    31. Dezember des Vorjahres; das Kalenderjahr reicht vom 1. Jänner bis 31. Dezember. -/
theorem vorjahresende_gueltig (j : Nat) :
    (vorjahresende j).gueltig = true ∧ vorjahresende j = ⟨j - 1, 12, 31⟩ ∧
    vorjahresende 1989 = ⟨1988, 12, 31⟩ ∧ kalenderjahr 1992 = ⟨⟨1992, 1, 1⟩, ⟨1992, 12, 31⟩⟩ := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp [vorjahresende, Datum.gueltig, Datum.tageImMonat]

/-- **Satz (Veranlagung gegen Zeitraum):** Ein sonstiger Steuerabzug über den Jahreswechsel bleibt offen, nicht „greift“; Veranlagung 1988 ist
    ein Zeitraum bis 31. Dezember 1988. -/
theorem dreiteilung_offen_ueber_stichtag :
    dreiteilung 1989 true (.sonstigerAbzug ⟨⟨1988, 12, 31⟩, ⟨1989, 1, 31⟩⟩) = .offen ∧
    dreiteilung 1989 true (.sonstigerAbzug ⟨⟨1988, 12, 1⟩, ⟨1989, 1, 1⟩⟩) = .offen ∧
    zeitraumNach ⟨1988, 12, 31⟩ (kalenderjahr 1988) = .greiftNicht ∧ zeitraumNach ⟨1988, 12, 31⟩ (kalenderjahr 1989) = .greift := by
  decide

end AustrianLawLean.EStG.NovellenAnwendung
