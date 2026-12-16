import AustrianLawLean.Grundlagen.Wertung

/-!
# Redlichkeit des Besitzers und gegründeter Verdacht (§ 368 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Eigenthume“: § 368 (`NOR40070093`). Der gutgläubige Erwerb vom Nichtberechtigten (§ 367) steht in `ABGB.Eigentum`; § 368 bestimmt, wann der Besitzer dafür „redlich“ ist.

Zitat:
* **§ 368 ABGB:** „(1) Der Besitzer ist redlich, wenn er weder weiß noch vermuten muss, dass die Sache nicht dem Veräußerer gehört. Beim Erwerb von einem Unternehmer im gewöhnlichen Betrieb seines Unternehmens genügt der gute Glaube an die Befugnis des Veräußerers, über die Sache zu verfügen. (2) Beweist der Eigentümer, dass der Besitzer aus der Natur der Sache, aus ihrem auffällig geringen Preis, aus den ihm bekannten persönlichen Eigenschaften seines Vormanns, aus dessen Unternehmen oder aus anderen Umständen einen gegründeten Verdacht hätte schöpfen müssen, so hat der Besitzer die Sache dem Eigentümer zu überlassen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §368" --text --anzahl 10`: 13 Treffer, die ersten zehn gelesen, die übrigen drei nicht abgefragt. Nicht abgefragt: VwGH und VfGH. Alle Rechtssätze sind älteren oder gemischten Fassungen zugeordnet (§ 368 galt vor 2005 in anderer Fassung; das RIS führt sie zum Teil als „idF HaRÄG 2005“); verwertet sind sie nur, soweit sie zum heutigen Wortlaut passen.
* **OGH RS0010885** (`ECLI:AT:OGH0002:1977:RS0010885`, zuletzt 1 Ob 178/24v): »§ 367 ABGB schützt - auch beim Erwerb in exekutiver Versteigerung - nur den redlichen Erwerber einer beweglichen Sache. Die Redlichkeit bestimmt sich nach § 368 ABGB. Redlich ist demnach nur, wer den Veräußerer aus wahrscheinlichen Gründen für den Eigentümer halten konnte, wobei diesbezüglich schon leichte Fahrlässigkeit schadet.« Das trägt `vermutenMuss` (Satz 1).
* **OGH RS0010870** (`ECLI:AT:OGH0002:1979:RS0010870`, zuletzt 6 Ob 230/23a): »Gutgläubiger Erwerb findet überall dort nicht statt, wo irgendein Merkmal den Erwerb als objektiv verdächtig erscheinen lässt. Schon der Verdacht des Erwerbers, daß der Verkäufer bzw, Verpflichtete bei einer öffentlichen Versteigerung nicht Eigentümer sei, schließt den guten Glauben aus.«
* **OGH RS0128746** (`ECLI:AT:OGH0002:2012:RS0128746`, 2 Ob 188/11b, „idF HaRÄG 2005“): Sei die Veräußerin „Vertrauensmann“ der Eigentümerin und habe sie den Gegenstand im gewöhnlichen Betrieb ihres Unternehmens veräußert, »so musste deren Gutgläubigkeit unter diesen Umständen nur in der ‑ im Zweifel zu vermutenden ‑ Überzeugung von der Verfügungsbefugnis der Gemeinschuldnerin bestehen.« Das trägt Satz 2 (`glaubtAnBefugnis`). **RS0128744:** »Durch das HaRÄG 2005 wurde die davor sowohl im bürgerlichen Recht als auch im Handelsrecht geregelten Tatbestände des gutgläubigen Erwerbs vom Nichtberechtigten zusammengeführt.«
* **OGH RS0010168** (`ECLI:AT:OGH0002:1979:RS0010168`, zuletzt 1 Ob 178/24v): »Das Gericht muss in jedem Einzelfall nach freiem, pflichtgemäßen Ermessen prüfen, welche Anforderungen an die Sorgfalt des Erwerbers einer beweglichen Sache zu stellen sind, um das Vorliegen einer groben Fahrlässigkeit beurteilen zu können.« Siehe Wortlautfragen.
* **OGH RS0109272** (`ECLI:AT:OGH0002:1998:RS0109272`, 10 Ob 347/97w): »Im Fall des § 367 ABGB bildet die Frage des Verhältnisses von Preis und Wert nach der gesetzlichen Anordnung des § 368 ABGB ein wesentliches Kriterium.« Das ist der „auffällig geringe Preis“ des Abs 2 (`Verdachtsumstand.auffaelligGeringerPreis`).
* **OGH RS0112394** (`ECLI:AT:OGH0002:1987:RS0112394`): Der Erwerber müsse im Fall aufschiebend bedingten Rechtserwerbs (etwa Eigentumsvorbehalt) »nur beim Zustandekommen des Übertragungsgeschäftes (Einigung und Übergabe) gutgläubig sein.« **RS0010878, RS0010877, RS0010888** (Erwerb vom Händler, Eigentumsvorbehalt, Leasing; Zeit vor dem Handelsrechts-Änderungsgesetz 2005, handelsrechtliche Regel des § 366 HGB): gelesen, nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 368 Abs 1 Satz 1 sagt „weder weiß noch vermuten muss“; ob das Fahrlässigkeit jeden Grades erfasst, steht nicht im Wortlaut. RS0010885 sagt, »schon leichte Fahrlässigkeit schadet«; RS0010168 spricht von der Prüfung, »um das Vorliegen einer groben Fahrlässigkeit beurteilen zu können«. Aus den gelesenen Rechtssätzen allein ist nicht erkennbar, ob die beiden verschiedene Fälle meinen (etwa Satz 1 und Satz 2, oder alte und neue Fassung); die Entscheidungstexte sind nicht gelesen. Das Modell führt den Maßstab nicht, sondern die Wertung `vermutenMuss`.
* § 368 Abs 1 Satz 2 „genügt“: Ob der Glaube an die Befugnis den Maßstab des Satzes 1 ersetzt oder nur zusätzlich zulässt, sagt der Wortlaut nicht; das Modell liest „genügt“ als zusätzlichen Weg (`oder`), nicht als Ersatz.
* § 368 Abs 2 „Beweist der Eigentümer“: Der Wortlaut legt die Beweislast für den Verdacht dem Eigentümer auf; ob der Besitzer die Redlichkeit nach Abs 1 daneben beweisen muss, sagt er nicht. `ueberlassung368` führt nur die Beweislast des Abs 2.

## Befunde

* **§ 368 Abs 1: Redlich ist, wer weder weiß noch vermuten muss, dass die Sache nicht dem Veräußerer gehört; beim Erwerb vom Unternehmer im gewöhnlichen Betrieb genügt auch der gute Glaube an die Verfügungsbefugnis (`redlich368`, `redlich368_ja_gdw`, `wissen_ohne_unternehmer_nie_redlich`, `unternehmer_befugnisglaube_genuegt`, `befugnisglaube_ohne_unternehmer_ohne_wirkung`).**
* **Feststehend schlägt offen:** Weiß der Besitzer, dass die Sache nicht dem Veräußerer gehört, und erwirbt er nicht vom Unternehmer, ist er nicht redlich, auch wenn „vermuten muss“ offen ist (`wissen_ohne_unternehmer_nie_redlich`); steht kein Wissen fest und ist „vermuten muss“ offen, bleibt die Redlichkeit offen (`redlich368_beispiele`).
* **§ 368 Abs 2: Die Überlassungspflicht setzt den Beweis eines Verdachtsumstands durch den Eigentümer und den gegründeten Verdacht voraus (`ueberlassung368`, `ueberlassung_gdw`, `ohne_beweis_keine_ueberlassung`, `umstand_unerheblich`).**
* **Abs 2 als Beweisregel zu Abs 1 (`redlichNachAbs2`, `abs2_beweis_schliesst_redlichkeit_aus`, `ohne_beweis_redlich_nach_abs2`):** Gelingt der Beweis und steht der gegründete Verdacht fest, ist der Besitzer außerhalb des Unternehmerfalls nicht redlich; gelingt er nicht, bleibt die Redlichkeit nach Abs 1 unberührt (Lesart, siehe Wortlautfragen).

**Annahmen:** (1) Die drei Wertungen (vermuten müssen, gegründeter Verdacht, guter Glaube an die Befugnis) sind `Wertung` ohne Voreinstellung; Wissen, Unternehmereigenschaft und gewöhnlicher Betrieb sind Tatsachen der Eingabe. (2) Die Beweislast im Prozess (RS0128746 „im Zweifel zu vermutenden“) ist nicht modelliert. (3) `redlichNachAbs2` setzt „gegründeten Verdacht hätte schöpfen müssen“ mit „vermuten muss“ gleich (Lesart).

## Nicht modelliert

* Der Maßstab der Sorgfalt im Einzelfall (RS0010168), die Zeitpunkte der Gutgläubigkeit beim bedingten Erwerb (RS0112394), das Verhältnis zu den handelsrechtlichen Altregeln (RS0010877, RS0010878, RS0010888), die Redlichkeit in anderen Zusammenhängen (etwa § 326 für den redlichen Besitz, § 418 für den Bauführer; siehe `ABGB.BauAufFremdem`) und die Rechtsfolge des gutgläubigen Erwerbs selbst (siehe `ABGB.Eigentum`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 368 ABGB (Redlichkeit des Besitzers, Unternehmer, Überlassung, Beweis) | `redlich368_ja_gdw`, `wissen_ohne_unternehmer_nie_redlich`, `unternehmer_befugnisglaube_genuegt`, `ueberlassung_gdw`, `abs2_beweis_schliesst_redlichkeit_aus`, `ohne_beweis_redlich_nach_abs2`

namespace AustrianLawLean.ABGB.RedlichkeitBesitzer

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 368 Abs 1: Redlichkeit -/

/-- § 368 Abs 1: Der Besitzer ist redlich, wenn er weder weiß (`weiss`) noch vermuten muss (`vermutenMuss`, Wertung), dass die Sache nicht dem Veräußerer gehört (Satz 1). Beim Erwerb von einem Unternehmer im gewöhnlichen
    Betrieb seines Unternehmens (`vomUnternehmer`) genügt der gute Glaube an die Befugnis des Veräußerers (`glaubtAnBefugnis`, Wertung; Satz 2). Satz 2 ist im Modell ein zusätzlicher Weg (`oder`), kein Ersatz des Satzes 1. -/
def redlich368 (weiss : Bool) (vermutenMuss : Wertung) (vomUnternehmer : Bool) (glaubtAnBefugnis : Wertung) : Wertung :=
  oder (und (ofBool (!weiss)) (nicht vermutenMuss)) (und (ofBool vomUnternehmer) glaubtAnBefugnis)

/-- **Befund (§ 368 Abs 1):** Der Besitzer ist feststehend redlich genau dann, wenn er nicht weiß und nicht vermuten muss (Satz 1) oder vom Unternehmer erwirbt und an die Befugnis glaubt (Satz 2). -/
theorem redlich368_ja_gdw (w : Bool) (v : Wertung) (u : Bool) (g : Wertung) :
    redlich368 w v u g = ja ↔ ((w = false ∧ v = nein) ∨ (u = true ∧ g = ja)) := by
  cases w <;> cases v <;> cases u <;> cases g <;> simp [redlich368, Wertung.und, Wertung.oder, Wertung.nicht, ofBool]

/-- **Befund (§ 368 Abs 1 Satz 1 „weder weiß“):** Weiß der Besitzer, dass die Sache nicht dem Veräußerer gehört, und erwirbt er nicht vom Unternehmer, ist er nicht redlich, auch wenn „vermuten muss“ offen ist. -/
theorem wissen_ohne_unternehmer_nie_redlich (v g : Wertung) : redlich368 true v false g = nein := by
  cases v <;> cases g <;> rfl

/-- **Befund (§ 368 Abs 1 Satz 2 „genügt“):** Beim Erwerb vom Unternehmer im gewöhnlichen Betrieb genügt der feststehende gute Glaube an die Befugnis, auch wenn der Besitzer weiß, dass die Sache nicht dem Veräußerer gehört. -/
theorem unternehmer_befugnisglaube_genuegt (w : Bool) (v : Wertung) : redlich368 w v true ja = ja := by
  cases w <;> cases v <;> rfl

/-- **Befund (§ 368 Abs 1 Satz 2 „Unternehmer im gewöhnlichen Betrieb“):** Außerhalb des Unternehmerfalls ist der Glaube an die Befugnis ohne Wirkung; das Ergebnis hängt nur von Satz 1 ab. -/
theorem befugnisglaube_ohne_unternehmer_ohne_wirkung (w : Bool) (v g g' : Wertung) :
    redlich368 w v false g = redlich368 w v false g' := by
  cases w <;> cases v <;> cases g <;> cases g' <;> rfl

/-- **Beispiele (Grenzfälle beidseitig):** Ein Käufer ohne Wissen und ohne Anlass zur Vermutung ist redlich; mit feststehendem Anlass nicht; bei offenem Anlass bleibt es offen; ein Käufer, der weiß, aber den Händler für
    verfügungsbefugt hält, ist es beim Händlerkauf, nicht beim Privatkauf. -/
theorem redlich368_beispiele :
    redlich368 false nein false offen = ja ∧ redlich368 false ja false offen = nein ∧ redlich368 false offen false offen = offen ∧
    redlich368 true nein true ja = ja ∧ redlich368 true nein false ja = nein := by
  decide

/-! ## § 368 Abs 2: Gegründeter Verdacht -/

/-- Die Umstände, aus denen der Besitzer einen gegründeten Verdacht hätte schöpfen müssen (§ 368 Abs 2). -/
inductive Verdachtsumstand where
  /-- Aus der Natur der Sache. -/
  | naturDerSache
  /-- Aus dem auffällig geringen Preis (RS0109272). -/
  | auffaelligGeringerPreis
  /-- Aus den dem Besitzer bekannten persönlichen Eigenschaften des Vormanns. -/
  | eigenschaftenDesVormanns
  /-- Aus dem Unternehmen des Vormanns. -/
  | unternehmenDesVormanns
  /-- Aus anderen Umständen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 368 Abs 2: Der Besitzer hat die Sache dem Eigentümer zu überlassen, wenn der Eigentümer einen Verdachtsumstand beweist (`bewiesen`; `none`: kein Beweis) und der Besitzer daraus einen gegründeten Verdacht hätte schöpfen
    müssen (`gegruendeterVerdacht`, Wertung). -/
def ueberlassung368 (bewiesen : Option Verdachtsumstand) (gegruendeterVerdacht : Wertung) : Wertung :=
  match bewiesen with
  | none => nein
  | some _ => gegruendeterVerdacht

/-- **Befund (§ 368 Abs 2 „Beweist der Eigentümer“):** Ohne Beweis eines Umstands entsteht aus Abs 2 keine Überlassungspflicht, auch bei feststehendem Verdacht. -/
theorem ohne_beweis_keine_ueberlassung (v : Wertung) : ueberlassung368 none v = nein := by
  cases v <;> rfl

/-- **Befund (§ 368 Abs 2 „oder aus anderen Umständen“):** Welcher der aufgezählten Umstände bewiesen wird, ändert das Ergebnis nicht; alle sind gleichwertig. -/
theorem umstand_unerheblich (u u' : Verdachtsumstand) (v : Wertung) : ueberlassung368 (some u) v = ueberlassung368 (some u') v := rfl

/-- **Befund (§ 368 Abs 2):** Die Überlassungspflicht steht fest genau dann, wenn ein Umstand bewiesen ist und der gegründete Verdacht feststeht. -/
theorem ueberlassung_gdw (b : Option Verdachtsumstand) (v : Wertung) :
    ueberlassung368 b v = ja ↔ (b.isSome = true ∧ v = ja) := by
  cases b <;> cases v <;> simp [ueberlassung368]

/-- Abs 2 als Beweisregel zu Abs 1 (Lesart): Der Besitzer muss vermuten, wenn der Eigentümer einen Umstand beweist und der gegründete Verdacht feststeht; ohne Beweis gilt „vermuten muss“ nicht (Beweislast des Eigentümers). -/
def redlichNachAbs2 (weiss : Bool) (bewiesen : Option Verdachtsumstand) (gegruendeterVerdacht : Wertung)
    (vomUnternehmer : Bool) (glaubtAnBefugnis : Wertung) : Wertung :=
  redlich368 weiss (ueberlassung368 bewiesen gegruendeterVerdacht) vomUnternehmer glaubtAnBefugnis

/-- **Befund (Lesart, Abs 2 mit Abs 1):** Gelingt dem Eigentümer der Beweis eines Umstands und steht der gegründete Verdacht fest, ist der Besitzer außerhalb des Unternehmerfalls nicht redlich. -/
theorem abs2_beweis_schliesst_redlichkeit_aus (w : Bool) (u : Verdachtsumstand) (g : Wertung) :
    redlichNachAbs2 w (some u) ja false g = nein := by
  cases w <;> cases g <;> rfl

/-- **Befund (Lesart, Abs 2 mit Abs 1):** Ohne Beweis und ohne Wissen ist der Besitzer redlich, auch bei feststehendem gegründetem Verdacht. -/
theorem ohne_beweis_redlich_nach_abs2 (g : Wertung) (v : Wertung) :
    redlichNachAbs2 false none v false g = ja := by
  cases g <;> cases v <;> rfl

/-- **Beispiele (Grenzfälle beidseitig):** Auffällig geringer Preis bewiesen und Verdacht gegründet: überlassen; Preis bewiesen, Verdacht verneint: nicht; Verdacht gegründet, aber nichts bewiesen: nicht; offen bleibt offen. -/
theorem ueberlassung368_beispiele :
    ueberlassung368 (some .auffaelligGeringerPreis) ja = ja ∧ ueberlassung368 (some .auffaelligGeringerPreis) nein = nein ∧
    ueberlassung368 none ja = nein ∧ ueberlassung368 (some .naturDerSache) offen = offen := by
  decide

end AustrianLawLean.ABGB.RedlichkeitBesitzer
