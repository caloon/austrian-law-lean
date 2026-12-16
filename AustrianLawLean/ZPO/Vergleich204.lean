import AustrianLawLean.ZPO.Sitzungspolizei197

/-!
# Vergleich in der mündlichen Verhandlung (§§ 204, 206 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 204 (`NOR40041448`), § 206 (`NOR40030188`).

Die Fristverlängerung (§ 128) steht in `AustrianLawLean.ZPO.FristenFestsetzung`, die Erstreckung der Tagsatzung (§ 134) in `AustrianLawLean.ZPO.TagsatzungErstreckung`; das Protokoll des Vergleichs (§ 209 Abs 3 Satz 2) in `AustrianLawLean.ZPO.Verhandlungsprotokoll207`.

Zitate:
* **§ 204 ZPO:**
  * § 204 Abs 1 Satz 1: „Das Gericht kann bei der mündlichen Verhandlung in jeder Lage der Sache auf Antrag oder von amtswegen eine gütliche Beilegung des Rechtsstreites oder die Herbeiführung eines Vergleiches über einzelne Streitpunkte versuchen.“
  * § 204 Abs 1 Satz 2: „Hiebei ist, wenn dies zweckmäßig erscheint, auch auf Einrichtungen hinzuweisen, die zur einvernehmlichen Lösung von Konflikten geeignet sind.“
  * § 204 Abs 1 Satz 3: „Kommt ein Vergleich zustande, so ist dessen Inhalt auf Antrag ins Verhandlungsprotokoll einzutragen.“
  * § 204 Abs 2 Satz 1: „Zum Zwecke des Vergleichsversuches oder der Aufnahme des Vergleiches können die Parteien, sofern sie zustimmen, vor einen beauftragten oder ersuchten Richter verwiesen werden.“
  * § 204 Abs 2 Satz 2: „Inwiefern wegen Vergleichsvorschlägen oder anhängiger Vergleichsverhandlungen die Aufnahme oder Fortführung der Verhandlung aufgeschoben werden könne, ist nach den Bestimmungen der §§.“
  * § 204 Abs 2 Satz 3: „128 und 134 zu beurtheilen.“
* **§ 206 ZPO:**
  * § 206: „Den Parteien sind auf ihr Verlangen und auf ihre Kosten Ausfertigungen des Vergleichsprotokolles oder des den Vergleich enthaltenden Verhandlungsprotokolles zu ertheilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 204 (120 Treffer, 10 gelesen), § 206 (0 Treffer; unter der Norm „ZPO §206“ ist nichts verzeichnet). Nicht abgefragt: die übrigen 110 Treffer zu § 204, VwGH und VfGH. Rechtssätze im Wortlaut:
* § 204, OGH **RS0032587** (`ECLI:AT:OGH0002:1967:RS0032587`, 6Ob229/67; 1Ob102/68; 6Ob90/69; 2Ob249/69; 2026-07-30): »Der gerichtliche Vergleich hat zugleich den Charakter eines zivilrechtlichen Vertrages und einer Prozesshandlung. Er kann nicht resolutiv, wohl aber suspensiv bedingt abgeschlossen werden.« Einordnung: Der gerichtliche Vergleich ist Vertrag und Prozesshandlung; er kann nicht resolutiv, wohl aber suspensiv bedingt sein; modelliert in `bedingungZulaessig`.
* § 204, OGH **RS0032546** (`ECLI:AT:OGH0002:1981:RS0032546`, 3Ob151/80; 3Ob184/82; 3Ob50/83; 7Ob611/86; 2026-04-29): »Ein Prozessvergleich kann prozessual unwirksam, als materielles Rechtsgeschäft aber wirksam sein, und umgekehrt. Eine bloß der materiellen Seite beigefügte Suspensivbedingung kann nicht verhindern, dass der Prozessvergleich den anhängigen Rechtsstreit sofort beendet. Eine nur hinsichtlich des materiellen Rechtsgeschäftes beigefügte Resolutivbedingung würde im Falle des Eintrittes der Bedingung nur die Wirksamkeit des Rechtsgeschäftes, nicht aber die prozessualen Wirkungen des Vergleiches beseitigen.« Einordnung: Prozessual und materiell kann der Vergleich verschieden wirksam sein; eine nur der materiellen Seite beigefügte Suspensivbedingung hindert die sofortige Beendigung des Rechtsstreits nicht; modelliert in `beendetRechtsstreitSofort`.
* § 204, OGH **RS0032464** (`ECLI:AT:OGH0002:1976:RS0032464`, 7Ob652/76; 2Ob69/82; 9Ob714/91; 6Ob192/98y; 2026-04-29): »Ob ein Vergleich einen Prozess beendet, ist ausschließlich nach Prozessrecht zu beurteilen; ob ein verpflichtender Vertrag zustandegekommen ist, ausschließlich nach materiellem Recht.« Einordnung: Ob ein Vergleich den Prozess beendet, beurteilt das Prozessrecht, ob ein verpflichtender Vertrag zustandekam, das materielle Recht; modelliert in `massgebendesRecht`.
* § 204, OGH **RS0017943** (`ECLI:AT:OGH0002:1964:RS0017943`, 6Ob166/64; 6Ob257/65; 7Ob145/71; 3Ob21/72; 2026-10-23): »Die Auslegungsregel des § 914 ABGB gilt auch für gerichtliche Vergleiche.« Einordnung: Die Auslegungsregel des § 914 ABGB gilt auch für gerichtliche Vergleiche; modelliert in `auslegungNach914Abgb`.
* § 204, OGH **RS0037363** (`ECLI:AT:OGH0002:1976:RS0037363`, 7Ob652/76; 6Ob1697/93; 9ObA23/96; 2Ob391/97g; 2026-04-29): »Die Frist für den Widerruf eines gerichtlichen Vergleiches ist nicht rein verfahrensrechtlicher Natur, es handelt sich vielmehr im eine zwischen den Parteien vereinbarte Ausschlußfrist mit materiellrechtlicher Wirkung.« Einordnung: Die Frist für den Widerruf eines gerichtlichen Vergleiches ist eine zwischen den Parteien vereinbarte Ausschlussfrist mit materiellrechtlicher Wirkung; modelliert in `widerrufsfristNatur`.
* § 204, OGH **RS0032697** (`ECLI:AT:OGH0002:1976:RS0032697`, 7Ob652/76; 6Ob588/79; 3Ob49/90; 6Ob1697/93; 2026-04-29): »Im Zweifel muss eine Vereinbarung über die Form des Widerrufs eines gerichtlichen Vergleiches als prozessrechtliche Vereinbarung angesehen werden.« Einordnung: Im Zweifel ist die Vereinbarung über die Form des Widerrufs prozessrechtlich; modelliert in `widerrufsformNatur`.
* § 204, OGH **RS0000260** (`ECLI:AT:OGH0002:1953:RS0000260`, 1Ob138/53; 3Ob32/05k; 3Ob208/25x; 2026-01-27): »Vergleiche, die vor dem Notar als Gerichtskommissär abgeschlossen wurden, sind nicht als gerichtliche Vergleiche anzusehen und daher keine Exekutionstitel.« Einordnung: Vor dem Notar als Gerichtskommissär geschlossene Vergleiche sind keine gerichtlichen Vergleiche und keine Exekutionstitel; modelliert in `gerichtlicherVergleichAlsTitel`.
* § 204, OGH **RS0037297** (`ECLI:AT:OGH0002:1948:RS0037297`, 1Ob289/48; 4Ob397/76; 4Ob397/78; 8Ob591/78; 2025-12-16): »1. Hat der Kläger bereits einen anderen Exekutionstitel zur Hereinbringung des eingeklagten Betrages (zB einen gerichtlichen Vergleich oder einen vollstreckbaren Notariatsakt) so begründet dies nicht die Einrede der Rechtskraft, sondern allenfalls die des mangelnden Rechtsschutzbedürfnisses. 2. Mangelndes Rechtsschutzbedürfnis ist nicht vom Amtswegen zu beachten; die Einrede mangelnden Rechtsschutzbedürfnisses ist in erster Instanz zu erheben.« Einordnung: Ein anderer Exekutionstitel (etwa ein gerichtlicher Vergleich) begründet nicht die Einrede der Rechtskraft, sondern allenfalls die des mangelnden Rechtsschutzbedürfnisses, die nicht von Amts wegen zu beachten ist; modelliert in `einredeBeiAnderemTitel`, `vonAmtswegenZuBeachten`.
* § 204, gelesen, nicht verwertet: RS0039347 (gleicher Streitgegenstand erfordert dasselbe Begehren und denselben Klagsgrund), RS0105321 (Fortsetzungsantrag nach Vergleich: Rechtsmittelbeschränkungen) sind nicht Teil der Vergleichsregeln des § 204; nicht modelliert.

## Spannungen

**Wortlautfragen:**

* **Der Verweis in § 204 Abs 2 Satz 2:** Der RIS-Text teilt den Satz an der Abkürzung „§§.“ in zwei Sätze („… nach den Bestimmungen der §§.“ und „128 und 134 zu beurtheilen.“); er verweist auf die Fristverlängerung (§ 128) und die Erstreckung (§ 134), regelt selbst nichts und ist deshalb als Verweisvorschrift nicht modelliert.
* **„Auf Antrag oder von amtswegen“ (Abs 1 Satz 1):** Der Wortlaut macht den Antrag für den Vergleichsversuch unerheblich; das Modell hält das fest (`vergleichsversuch_antrag_unerheblich`).
* **„In jeder Lage der Sache“ (Abs 1 Satz 1):** Der Wortlaut sagt „bei der mündlichen Verhandlung“; ob ein Vergleichsversuch außerhalb der Verhandlung möglich ist, sagt § 204 nicht (`nichtGeregelt`).
* **Wer „die Parteien“ sind (Abs 2 Satz 1):** „sofern sie zustimmen“ verlangt nach dem Plural die Zustimmung aller Parteien; das Modell führt die Eingabe als „alle Parteien“.

## Befunde

* **Vergleichsversuch (`vergleichsversuch_beispiele`, `vergleichsversuch_antrag_unerheblich`, `hinweis_beispiele`, `hinweis_monoton`):** Der Versuch ist bei der mündlichen Verhandlung zulässig, ob auf Antrag oder von Amts wegen; der Hinweis auf Einrichtungen zur Konfliktlösung ist geboten, wenn er zweckmäßig erscheint (Wertung).
* **Protokoll und Verweisung (`protokoll_beispiele`, `verweisung_beispiele`):** Der Inhalt ist auf Antrag zu protokollieren; die Verweisung vor den beauftragten oder ersuchten Richter erfordert die Zustimmung aller Parteien.
* **Ausfertigung (`ausfertigung_beispiele`):** Auf Verlangen der Parteien; die Kosten tragen die Parteien.
* **Rechtsprechung (`rechtsprechung_beispiele`, `bedingung_nur_suspensiv`, `titel_beispiele`):** Der gerichtliche Vergleich kann nur suspensiv bedingt sein; ob er den Prozess beendet, richtet sich nach Prozessrecht, die vertragliche Verpflichtung nach materiellem Recht; ein Vergleich vor dem Notar ist kein gerichtlicher Vergleich.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `VerhandlungsSchluss193`: `Ausgang.nichtGeregelt`; die Sätze des Rechtsprechungsteils geben nur wieder, was der Rechtssatz sagt, keinen Umkehrschluss.
* Die Zustimmung der Parteien (Abs 2 Satz 1) ist eine Tatsache (Eingabe), keine Wertung.

## Mutationstest

`tools/mutiere.py`: 35 Mutanten, 31 gültig, 31 getötet, 0 überlebt, 4 ungültig. Sätze ohne brechenden Mutanten (3 von 10): `vergleichsversuch_antrag_unerheblich` (Dokumentationssatz: `rfl` aus einem ignorierten Parameter), `hinweis_monoton` (allgemeiner Monotoniesatz) und `bedingung_nur_suspensiv` (ein Handmutant von `bedingungZulaessig` bricht ihn). Definitionen ohne Killer: keine. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert und von Sätzen des Moduls gebrochen: `bedingungZulaessig` (`bedingung_nur_suspensiv`), `vonAmtswegenZuBeachten` (`titel_beispiele`).

## Nicht modelliert

* @nicht-modelliert p204/abs2/satz2: Verweisvorschrift auf die §§ 128 und 134 (Aufschub wegen Vergleichsverhandlungen); die Voraussetzungen stehen dort und sind in `AustrianLawLean.ZPO.FristenFestsetzung` und `AustrianLawLean.ZPO.TagsatzungErstreckung` modelliert; der Satz ist an der Abkürzung „§§.“ geteilt.
* @nicht-modelliert p204/abs2/satz3: Fortsetzung des Verweises (Satz 2): „128 und 134 zu beurtheilen“; keine eigene Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 204, 206 ZPO, OGH RS0032587, RS0032546, RS0000260 | `vergleichsversuch_beispiele`, `bedingung_nur_suspensiv`, `titel_beispiele`

namespace AustrianLawLean.ZPO.Vergleich204

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Vergleichsversuch (§ 204 Abs 1) -/

/-- Kann das Gericht eine gütliche Beilegung oder einen Vergleich über einzelne Streitpunkte versuchen? Befugnis (`besteht`) bei der mündlichen Verhandlung, in jeder Lage der Sache, auf Antrag oder von Amts wegen (der Antrag ist unerheblich,
    `vergleichsversuch_antrag_unerheblich`); sonst regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p204/abs1/satz1 -/
def vergleichsversuch (beiMuendlicherVerhandlung : Bool) (_aufAntrag : Bool) : Ausgang :=
  if beiMuendlicherVerhandlung then .besteht else .nichtGeregelt

/-- Ist auf Einrichtungen zur einvernehmlichen Lösung von Konflikten hinzuweisen? Ja (`besteht`) beim Vergleichsversuch, wenn dies zweckmäßig erscheint (Wertung); erscheint es nicht zweckmäßig, regelt Satz 2 nichts (`nichtGeregelt`); ohne Vergleichsversuch ebenso.
    * @key p204/abs1/satz2 -/
def hinweisAufEinrichtungen (vergleichsversuchLaeuft : Bool) (zweckmaessig : Wertung) : Ausgang :=
  if vergleichsversuchLaeuft then Ausgang.ausWertung zweckmaessig else .nichtGeregelt

/-- Ist der Inhalt des Vergleichs ins Verhandlungsprotokoll einzutragen? Ja (`besteht`), wenn ein Vergleich zustande kommt und ein Antrag gestellt ist; sonst regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p204/abs1/satz3 -/
def eintragInsProtokoll (vergleichZustande antragGestellt : Bool) : Ausgang :=
  if vergleichZustande && antragGestellt then .besteht else .nichtGeregelt

/-- Können die Parteien zum Vergleichsversuch oder zur Aufnahme des Vergleichs vor einen beauftragten oder ersuchten Richter verwiesen werden? Ja (`besteht`), sofern alle Parteien zustimmen; ohne Zustimmung nein (`ausgeschlossen`).
    * @key p204/abs2/satz1 -/
def verweisungAnRichter (alleParteienStimmenZu : Bool) : Ausgang :=
  if alleParteienStimmenZu then .besteht else .ausgeschlossen

/-- Sind den Parteien auf ihr Verlangen Ausfertigungen des Vergleichsprotokolls oder des den Vergleich enthaltenden Verhandlungsprotokolls zu erteilen? Ja (`besteht`) auf Verlangen einer Partei, auf ihre Kosten; ohne Verlangen oder für Nichtparteien regelt § 206 nichts (`nichtGeregelt`).
    * @key p206/t1 -/
def ausfertigungVergleichsprotokoll (istPartei verlangt : Bool) : Ausgang :=
  if istPartei && verlangt then .besteht else .nichtGeregelt

/-! ## Rechtsprechung zum gerichtlichen Vergleich -/

/-- Die Art der Bedingung eines gerichtlichen Vergleichs. -/
inductive Bedingung where
  | resolutiv
  | suspensiv
  deriving DecidableEq, Repr

/-- Kann der gerichtliche Vergleich unter dieser Bedingung geschlossen werden? Nicht resolutiv (`ausgeschlossen`), wohl aber suspensiv (`besteht`; OGH RS0032587).
    * @key p204/abs1/satz1 -/
def bedingungZulaessig : Bedingung → Ausgang
  | .resolutiv => .ausgeschlossen
  | .suspensiv => .besteht

/-- Beendet der Prozessvergleich den Rechtsstreit sofort? Ja (`besteht`), wenn nur der materiellen Seite eine Suspensivbedingung beigefügt wurde (OGH RS0032546); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p204/abs1/satz1 -/
def beendetRechtsstreitSofort (nurMaterielleSeiteSuspensivBedingt : Bool) : Ausgang :=
  if nurMaterielleSeiteSuspensivBedingt then .besteht else .nichtGeregelt

/-- Das Recht, nach dem eine Frage des Vergleichs zu beurteilen ist. -/
inductive Recht where
  | prozessrecht
  | materiellesRecht
  deriving DecidableEq, Repr

/-- Die Fragen, die der Vergleich aufwirft. -/
inductive Frage where
  /-- Ob der Vergleich den Prozess beendet. -/
  | beendetProzess
  /-- Ob ein verpflichtender Vertrag zustandegekommen ist. -/
  | verpflichtenderVertrag
  deriving DecidableEq, Repr

/-- Nach welchem Recht ist die Frage zu beurteilen? Ob der Vergleich den Prozess beendet, ausschließlich nach Prozessrecht; ob ein verpflichtender Vertrag zustandegekommen ist, ausschließlich nach materiellem Recht (OGH RS0032464).
    * @key p204/abs1/satz1 -/
def massgebendesRecht : Frage → Recht
  | .beendetProzess => .prozessrecht
  | .verpflichtenderVertrag => .materiellesRecht

/-- Gilt die Auslegungsregel des § 914 ABGB für den Vergleich? Ja (`besteht`) für gerichtliche Vergleiche (OGH RS0017943); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p204/abs1/satz1 -/
def auslegungNach914Abgb (gerichtlicherVergleich : Bool) : Ausgang :=
  if gerichtlicherVergleich then .besteht else .nichtGeregelt

/-- Die Natur der Frist für den Widerruf eines gerichtlichen Vergleichs: eine zwischen den Parteien vereinbarte Ausschlussfrist mit materiellrechtlicher Wirkung, nicht rein verfahrensrechtlich (OGH RS0037363).
    * @key p204/abs1/satz1 -/
def widerrufsfristNatur : Recht := .materiellesRecht

/-- Die Natur einer Vereinbarung über die Form des Widerrufs: im Zweifel prozessrechtlich (OGH RS0032697); ohne Zweifel sagt der Rechtssatz nichts (`none`).
    * @key p204/abs1/satz1 -/
def widerrufsformNatur (zweifel : Bool) : Option Recht :=
  if zweifel then some .prozessrecht else none

/-- Ist der Vergleich als gerichtlicher Vergleich ein Exekutionstitel? Ein vor dem Notar als Gerichtskommissär geschlossener Vergleich ist kein gerichtlicher Vergleich und kein Exekutionstitel (`ausgeschlossen`; OGH RS0000260); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p204/abs1/satz1 -/
def gerichtlicherVergleichAlsTitel (vorNotarAlsGerichtskommissaer : Bool) : Ausgang :=
  if vorNotarAlsGerichtskommissaer then .ausgeschlossen else .nichtGeregelt

/-- Die Einrede, die ein bereits vorhandener Exekutionstitel begründet. -/
inductive Einrede where
  | rechtskraft
  | mangelndesRechtsschutzbeduerfnis
  deriving DecidableEq, Repr

/-- Welche Einrede begründet ein anderer Exekutionstitel (etwa ein gerichtlicher Vergleich) zur Hereinbringung des eingeklagten Betrages? Nicht die der Rechtskraft, sondern allenfalls die des mangelnden Rechtsschutzbedürfnisses (OGH RS0037297); ohne anderen Titel `none`.
    * @key p204/abs1/satz1 -/
def einredeBeiAnderemTitel (anderenTitelVorhanden : Bool) : Option Einrede :=
  if anderenTitelVorhanden then some .mangelndesRechtsschutzbeduerfnis else none

/-- Ist die Einrede von Amts wegen zu beachten? Die des mangelnden Rechtsschutzbedürfnisses nicht (`ausgeschlossen`; sie ist in erster Instanz zu erheben, OGH RS0037297); für die Rechtskraft regelt der Rechtssatz nichts (`nichtGeregelt`; siehe § 230 Abs 3).
    * @key p204/abs1/satz1 -/
def vonAmtswegenZuBeachten : Einrede → Ausgang
  | .mangelndesRechtsschutzbeduerfnis => .ausgeschlossen
  | .rechtskraft => .nichtGeregelt

/-! ## Sätze -/

theorem vergleichsversuch_beispiele :
    vergleichsversuch true true = .besteht ∧ vergleichsversuch true false = .besteht ∧ vergleichsversuch false true = .nichtGeregelt ∧
    eintragInsProtokoll true true = .besteht ∧ eintragInsProtokoll true false = .nichtGeregelt ∧ eintragInsProtokoll false true = .nichtGeregelt ∧
    verweisungAnRichter true = .besteht ∧ verweisungAnRichter false = .ausgeschlossen := by
  decide

/-- Der Antrag ist für den Vergleichsversuch unerheblich („auf Antrag oder von amtswegen“). -/
theorem vergleichsversuch_antrag_unerheblich (b : Bool) : vergleichsversuch b true = vergleichsversuch b false := by
  cases b <;> rfl

theorem protokoll_beispiele :
    eintragInsProtokoll true true = .besteht ∧ eintragInsProtokoll false false = .nichtGeregelt := by
  decide

theorem verweisung_beispiele :
    verweisungAnRichter true = .besteht ∧ verweisungAnRichter false = .ausgeschlossen := by
  decide

theorem hinweis_beispiele :
    hinweisAufEinrichtungen true .ja = .besteht ∧ hinweisAufEinrichtungen true .nein = .nichtGeregelt ∧
    hinweisAufEinrichtungen true .offen = .offen ∧ hinweisAufEinrichtungen false .ja = .nichtGeregelt := by
  decide

theorem hinweis_monoton (b : Bool) : Monoton (hinweisAufEinrichtungen b) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> (try cases y) <;> simp [hinweisAufEinrichtungen, Ausgang.ausWertung]

theorem ausfertigung_beispiele :
    ausfertigungVergleichsprotokoll true true = .besteht ∧ ausfertigungVergleichsprotokoll true false = .nichtGeregelt ∧
    ausfertigungVergleichsprotokoll false true = .nichtGeregelt := by
  decide

/-- Der gerichtliche Vergleich kann nur suspensiv bedingt werden. -/
theorem bedingung_nur_suspensiv (b : Bedingung) : bedingungZulaessig b = .besteht ↔ b = .suspensiv := by
  cases b <;> decide

theorem rechtsprechung_beispiele :
    beendetRechtsstreitSofort true = .besteht ∧ beendetRechtsstreitSofort false = .nichtGeregelt ∧
    massgebendesRecht .beendetProzess = .prozessrecht ∧ massgebendesRecht .verpflichtenderVertrag = .materiellesRecht ∧
    auslegungNach914Abgb true = .besteht ∧ auslegungNach914Abgb false = .nichtGeregelt ∧
    widerrufsfristNatur = .materiellesRecht ∧ widerrufsformNatur true = some .prozessrecht ∧ widerrufsformNatur false = none := by
  decide

theorem titel_beispiele :
    gerichtlicherVergleichAlsTitel true = .ausgeschlossen ∧ gerichtlicherVergleichAlsTitel false = .nichtGeregelt ∧
    einredeBeiAnderemTitel true = some .mangelndesRechtsschutzbeduerfnis ∧ einredeBeiAnderemTitel false = none ∧
    vonAmtswegenZuBeachten .mangelndesRechtsschutzbeduerfnis = .ausgeschlossen ∧ vonAmtswegenZuBeachten .rechtskraft = .nichtGeregelt := by
  decide

end AustrianLawLean.ZPO.Vergleich204
