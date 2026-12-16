import AustrianLawLean.Grundlagen.Wertung

/-!
# Pfandrecht: Außergerichtliche Verwertung (§§ 460a, 466a, 466b, 466c ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 460a (`NOR40070096`), § 466a (`NOR40070098`), § 466b (`NOR40070099`), § 466c (`NOR40070100`). Die Normen des Pfandrechts stehen in `ABGB.Pfandrecht` und `ABGB.Pfandvertrag`, die gerichtliche Verwertung (§§ 461 bis 465) im Modul PfandVerwertungGericht und die Pflichten des Pfandgläubigers im Modul PfandRechteGlaeubiger desselben Pakets (nur im Text erwähnt, kein `import`). § 466d gehört nicht zu diesem Paket (nur im Wortlaut von § 460a Abs 1 erwähnt: „gemäß den §§ 466a bis 466d“) und ist nicht gelesen.

Zitate:
* **§ 460a ABGB:** „(1) Wenn eine bewegliche körperliche Sache einschließlich eines Inhaber- oder Orderpapiers als Pfand zu verderben oder erheblich und dauernd so an Wert zu verlieren droht, dass die Sicherheit des Pfandgläubigers gefährdet wird, kann dieser das Pfand bereits vor der Fälligkeit seiner Forderung gemäß den §§ 466a bis 466d außergerichtlich verwerten. Der Pfandgläubiger hat dem Pfandgeber tunlichst die Gelegenheit zur Leistung einer anderweitigen Sicherheit einzuräumen. (2) Der Erlös tritt an die Stelle des Pfandes. Auf Verlangen des Pfandgebers ist der Erlös zu hinterlegen.“
* **§ 466a ABGB:** „(1) Der Pfandgläubiger kann sich aus einer beweglichen körperlichen Sache (§ 460a Abs. 1), die ihm verpfändet worden ist oder an der er ein gesetzliches Pfandrecht erworben hat, auch durch den Verkauf der Sache befriedigen. (2) Der Pfandgläubiger hat bei der Verwertung der Sache angemessen auf die Interessen des Pfandgebers Bedacht zu nehmen. (3) Der Pfandgläubiger und der Pfandgeber können abweichende Arten der außergerichtlichen Pfandverwertung vereinbaren. Besondere Vorschriften über die außergerichtliche Verwertung von Sicherheiten bleiben unberührt.“
* **§ 466b ABGB:** „(1) Der Pfandgläubiger hat dem Pfandgeber nach Eintritt der Fälligkeit der gesicherten Forderung den Verkauf der Sache anzudrohen, soweit dies nicht untunlich ist. Er hat dabei die Höhe der ausstehenden Forderung anzugeben. Der Verkauf darf erst einen Monat nach dessen Androhung oder, wenn diese untunlich war, nach Eintritt der Fälligkeit stattfinden. Besteht an der Sache ein anderes Pfandrecht, so hat der Gläubiger den Verkauf auch dem anderen Pfandgläubiger anzudrohen. Diesem ist die Einlösung der Forderung zu gestatten (§ 462). (2) Der Verkauf ist im Wege einer öffentlichen Versteigerung durch einen dazu befugten Unternehmer zu bewirken. (3) Zeit und Ort der Versteigerung sind unter allgemeiner Bezeichnung des Pfandes öffentlich bekannt zu machen. Der Pfandgeber und Dritte, denen Rechte am Pfand zustehen, sind hievon zu benachrichtigen. (4) Sachen mit einem Börsen- oder Marktpreis dürfen zu diesem Preis vom Pfandgläubiger auch aus freier Hand verkauft werden. Wertpapiere, die einen Börsen- oder Marktpreis haben, sowie Sparurkunden dürfen nur aus freier Hand zu ihrem Preis oder Wert verkauft werden.“
* **§ 466c ABGB:** „(1) Das Pfand darf nur mit der Bestimmung verkauft werden, dass der Erwerber den Kaufpreis sofort zu entrichten hat. Wird die Sache dem Erwerber vor der Entrichtung des Preises übergeben, so gilt auch der Kaufpreis als dem Pfandgläubiger übergeben. (2) Der Pfandgläubiger hat den Pfandgeber vom Verkauf des Pfandes und von dessen Ergebnis unverzüglich zu verständigen. (3) Mit dem Verkauf erlöschen die Pfandrechte an der Sache selbst. Das Gleiche gilt für andere dingliche Rechte, sofern diese nicht allen Pfandrechten im Rang vorgehen. (4) Der Kaufpreis gebührt dem Pfandgläubiger nach Maßgabe seines Ranges im Ausmaß der gesicherten Forderung und der angemessenen Kosten einer zweckentsprechenden Verwertung. Im Übrigen tritt der Anspruch des Pfandgebers auf Herausgabe des Mehrbetrags an die Stelle des Pfandes. (5) Wenn der Pfandgläubiger und der Pfandgeber eine abweichende Art der Pfandverwertung vereinbaren und am Pfand einem Dritten ein Recht zusteht, das durch die Verwertung erlischt, so bedarf die Vereinbarung zu ihrer Wirksamkeit der Zustimmung des Dritten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 460a (0 Treffer), § 466a (2 Treffer, beide gelesen), § 466b (0 Treffer), § 466c (0 Treffer). Nicht abgefragt: VwGH und VfGH. Gelesen wurden nur die Rechtssatztexte, nicht die Entscheidungen. Rechtssätze im Wortlaut:
* **§ 466a, OGH RS0127015** (`ECLI:AT:OGH0002:2011:RS0127015`, 9 Ob 11/11z; 28. 6. 2011): »Bei der Frage, ob die Verwertung auf Basis des Händler- oder des Privatankaufspreises vorgenommen werden kann, kann es in Abwägungen der beiderseitigen Interessen von Sicherungsnehmer und Sicherungsgeber nicht als sorgfaltswidrig angesehen werden, wenn eine Vorbehaltssache vom Sicherungsnehmer im Rahmen eines Freihandverkaufs zu jenem Marktpreis verwertet wird, der dem Händlerankaufspreis entspricht.« **RS0003648** (`ECLI:AT:OGH0002:1985:RS0003648`, 1 Ob 647/85 u. a.; zuletzt 24. 6. 2010): Beim Lombardkredit stehe es dem Gläubiger frei, zuerst die persönliche Haftung und dann die Pfanddeckung oder beide Haftungen zugleich geltend zu machen (siehe PfandRechteGlaeubiger). Beide sind für die außergerichtliche Verwertung nicht gesondert modelliert.
* **§§ 460a, 466b, 466c:** keine Rechtssätze gefunden.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt: Zu §§ 460a, 466b und 466c wurden keine Rechtssätze gefunden, der Rechtssatz zu § 466a (RS0127015) betrifft eine Auslegungsfrage im Rahmen der angemessenen Bedachtnahme und widerspricht dem Wortlaut nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 460a Abs 1 „zu verderben oder erheblich und dauernd so an Wert zu verlieren droht, dass die Sicherheit des Pfandgläubigers gefährdet wird“: Ob die Gefährdung der Sicherheit auch beim Verderben verlangt wird oder nur beim Wertverlust, sagt der Wortlaut nicht ausdrücklich („so … dass“ steht im zweiten Glied). Das Modell verlangt sie nur beim Wertverlust (`vorzeitigVerwertbar`). „erheblich und dauernd“ und „gefährdet“ sind Wertungen.
* § 460a Abs 1 Satz 2 „tunlichst die Gelegenheit zur Leistung einer anderweitigen Sicherheit“ ist eine Sollvorschrift ohne Rechtsfolge; das Modell führt sie nicht. Abs 2 (Erlös tritt an die Stelle des Pfandes, Hinterlegung auf Verlangen) ist nicht modelliert.
* § 466a Abs 1 verweist auf § 460a Abs 1 für die Art der Sache („bewegliche körperliche Sache einschließlich eines Inhaber- oder Orderpapiers“); das Modell führt dies als Tatsache (beweglicheKoerperlicheSache). „angemessen auf die Interessen des Pfandgebers Bedacht“ (Abs 2) ist eine Wertung ohne ausgesprochene Rechtsfolge; das Modell führt sie nicht.
* § 466b Abs 1 „einen Monat nach dessen Androhung“: Das Modell zählt volle Monate seit der Androhung als Zahl (monateSeitAndrohung); wie der Monat berechnet wird, sagt § 466b nicht.
* § 466b Abs 1 Satz 3 nennt zwei Fälle: Androhung erfolgt (dann mindestens ein Monat) oder untunlich (dann ab Fälligkeit). Für den Fall, dass die Androhung möglich gewesen wäre, aber nicht erfolgt ist, sagt der Wortlaut nichts; das Modell lässt den Verkauf dann nicht zu.
* § 466b Abs 4 Satz 1 „dürfen … auch aus freier Hand verkauft werden“ und Satz 2 „dürfen nur aus freier Hand“ für Wertpapiere und Sparurkunden stehen nebeneinander; das Modell liest Satz 2 als den besonderen Fall (`verkaufsartZulaessig`). Ob Wertpapiere ohne Börsen- oder Marktpreis versteigert werden dürfen, sagt der Wortlaut nicht; das Modell lässt dort nur die Versteigerung zu.
* § 466b Abs 1 Satz 4 und 5 (Androhung auch an andere Pfandgläubiger, Einlösung nach § 462), Abs 3 (öffentliche Bekanntmachung, Benachrichtigung) und § 466c Abs 1 Satz 2 und Abs 2 (Übergabe vor Entrichtung des Preises, Verständigung) sind nicht modelliert.
* § 466c Abs 3 „sofern diese nicht allen Pfandrechten im Rang vorgehen“ nennt den Rang, nicht dessen Bestimmung; das Modell führt ihn als Tatsache (gehtAllenPfandrechtenVor).
* § 466c Abs 4 „nach Maßgabe seines Ranges“ lässt die Verteilung unter mehreren Pfandgläubigern offen; das Modell führt nur einen Pfandgläubiger und den Pfandgeber.
* § 466c Abs 5 sagt nicht, was gilt, wenn kein Dritter ein erlöschendes Recht hat; das Modell nennt dort keine Aussage (`none`).

## Befunde

* **Vorzeitige Verwertung (`vorzeitig_nur_bewegliche_sache`, `verderben_genuegt`, `beispiel_vorzeitig`):** Eine bewegliche körperliche Sache kann vor Fälligkeit verwertet werden, wenn sie zu verderben droht oder erheblich und dauernd so an Wert verliert, dass die Sicherheit gefährdet wird.
* **Befriedigung durch Verkauf (`befriedigung_gdw`, `beispiel_befriedigung`):** Der Gläubiger einer beweglichen körperlichen Sache kann sich durch Verkauf befriedigen, wenn er ein vertragliches oder gesetzliches Pfandrecht hat.
* **Androhung und Frist (`verkauf_braucht_faelligkeit`, `ohne_androhung_ohne_untunlichkeit_kein_verkauf`, `monatsfrist_noetig`, `verkauf_gdw`, `beispiel_verkauf`):** Der Verkauf darf nach Fälligkeit und einem Monat seit der Androhung stattfinden, bei untunlicher Androhung nach Fälligkeit.
* **Verkaufsart (`gewoehnliche_sache_nur_versteigerung`, `wertpapier_nur_freihaendig`, `markt_sache_beides`, `beispiel_verkaufsart`):** Gewöhnliche Sachen werden öffentlich versteigert; Sachen mit Börsen- oder Marktpreis auch freihändig; Wertpapiere mit solchem Preis und Sparurkunden nur freihändig.
* **Wirkung (`pfandrecht_erlischt_stets`, `anderes_recht_erlischt_gdw`, `kaufpreis_aufgeteilt`, `mehrbetrag_gdw`, `beispiel_kaufpreis`):** Mit dem Verkauf erlöschen die Pfandrechte an der Sache und die nicht allen Pfandrechten vorgehenden dinglichen Rechte; der Kaufpreis gebührt dem Pfandgläubiger bis zur Forderung samt Kosten, der Rest dem Pfandgeber.
* **Vereinbarung (`vereinbarung_braucht_zustimmung`, `ohne_dritten_keine_aussage`, `beispiel_vereinbarung`):** Eine abweichende Verwertung braucht die Zustimmung eines Dritten, dessen Recht dadurch erlischt.

**Annahmen:** Tatsachen (Art der Sache, Fälligkeit, Androhung, Untunlichkeit, Monate, Rang, Beträge, Zustimmung) sind Pflichtfelder ohne Voreinstellung. Unbestimmte Rechtsbegriffe (erheblicher und dauernder Wertverlust, Gefährdung der Sicherheit) sind `Wertung`; Beträge sind natürliche Zahlen (kleinste Geldeinheit). Ergebnisse sind `Wertung`, `Bool` oder `Option Bool` (`none`: keine Aussage der Norm).

## Nicht modelliert

Die Bedachtnahme auf die Interessen des Pfandgebers und der Preis der Verwertung (§ 466a Abs 2, RS0127015), die Berechnung des Monats, die Androhung erst nach Eintritt der Fälligkeit und die Angabe der Höhe der Forderung (§ 466b Abs 1 Satz 1 und 2), die Preisbindung des Freihandverkaufs („zu diesem Preis“, „zu ihrem Preis oder Wert“, § 466b Abs 4), die Bestimmung, dass der Erwerber den Kaufpreis sofort zu entrichten hat (§ 466c Abs 1 Satz 1), die Androhung an andere Pfandgläubiger und deren Einlösungsrecht (§ 466b Abs 1 Satz 4 und 5, § 462), die öffentliche Bekanntmachung und Benachrichtigung (§ 466b Abs 3), die Befugnis des Unternehmers zur Versteigerung (§ 466b Abs 2), die Übergabe vor Entrichtung des Preises und die Verständigung (§ 466c Abs 1 Satz 2, Abs 2), die Verteilung unter mehreren Pfandgläubigern nach dem Rang (§ 466c Abs 4), die Hinterlegung des Erlöses (§ 460a Abs 2), die Anforderungen an die anderweitige Sicherheit (§ 460a Abs 1 Satz 2) und die besonderen Vorschriften über die außergerichtliche Verwertung von Sicherheiten (§ 466a Abs 3 Satz 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 460a, 466a, 466b, 466c ABGB, OGH RS0127015, RS0003648 | `verkauf_gdw`, `monatsfrist_noetig`, `wertpapier_nur_freihaendig`, `kaufpreis_aufgeteilt`, `mehrbetrag_gdw`, `anderes_recht_erlischt_gdw`

namespace AustrianLawLean.ABGB.PfandVerwertungAussergerichtlich

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 460a: Vorzeitige Verwertung -/

/-- § 460a Abs 1: Kann der Pfandgläubiger das Pfand schon vor der Fälligkeit außergerichtlich verwerten? Es muss eine bewegliche körperliche Sache (auch Inhaber- oder Orderpapier) sein (beweglicheKoerperlicheSache), die zu verderben droht (`verderben`) oder erheblich und dauernd an Wert zu verlieren droht (`wertverlustErheblichDauernd`), sodass die Sicherheit gefährdet wird (`sicherheitGefaehrdet`). Die beiden Wertungen sind unbestimmte Rechtsbegriffe. -/
def vorzeitigVerwertbar (beweglicheKoerperlicheSache verderben : Bool) (wertverlustErheblichDauernd sicherheitGefaehrdet : Wertung) : Wertung :=
  und (ofBool beweglicheKoerperlicheSache) (oder (ofBool verderben) (und wertverlustErheblichDauernd sicherheitGefaehrdet))

/-- **Befund (§ 460a):** Eine Sache, die keine bewegliche körperliche Sache ist, kann nicht vorzeitig verwertet werden, was auch immer droht. -/
theorem vorzeitig_nur_bewegliche_sache (v : Bool) (w s : Wertung) : vorzeitigVerwertbar false v w s = nein := by
  cases v <;> cases w <;> cases s <;> rfl

/-- **Befund (§ 460a, Annahme):** Droht die Sache zu verderben, genügt das ohne Wertung des Wertverlusts und der Gefährdung. -/
theorem verderben_genuegt (w s : Wertung) : vorzeitigVerwertbar true true w s = ja := by
  cases w <;> cases s <;> rfl

/-- Nicht-Leerheit: Verderbliche Ware ist verwertbar; eine dauerhaft erheblich entwertete Sache nur bei Gefährdung der Sicherheit; unklare Gefährdung bleibt offen. -/
theorem beispiel_vorzeitig :
    vorzeitigVerwertbar true true nein nein = ja ∧ vorzeitigVerwertbar true false ja ja = ja ∧
    vorzeitigVerwertbar true false ja nein = nein ∧ vorzeitigVerwertbar true false ja offen = offen := by
  decide

/-! ## § 466a: Befriedigung durch Verkauf -/

/-- § 466a Abs 1: Kann sich der Pfandgläubiger durch den Verkauf der Sache befriedigen? Bewegliche körperliche Sache (§ 460a Abs 1; `beweglicheKoerperlicheSache`), die verpfändet (`verpfaendet`) wurde oder an der er ein gesetzliches Pfandrecht erworben hat (`gesetzlichesPfandrecht`). -/
def befriedigungDurchVerkauf (beweglicheKoerperlicheSache verpfaendet gesetzlichesPfandrecht : Bool) : Bool :=
  beweglicheKoerperlicheSache && (verpfaendet || gesetzlichesPfandrecht)

/-- **Befund (§ 466a):** Der Verkauf zur Befriedigung steht dem Gläubiger genau dann offen, wenn die Sache eine bewegliche körperliche Sache ist und ein vertragliches oder gesetzliches Pfandrecht besteht. -/
theorem befriedigung_gdw (s v g : Bool) :
    befriedigungDurchVerkauf s v g = true ↔ (s = true ∧ (v = true ∨ g = true)) := by
  cases s <;> cases v <;> cases g <;> simp [befriedigungDurchVerkauf]

/-- Nicht-Leerheit: Verpfändete Sache ja, gesetzliches Pfandrecht ja, Sache ohne Pfandrecht nein, Liegenschaft (keine bewegliche Sache) nein. -/
theorem beispiel_befriedigung :
    befriedigungDurchVerkauf true true false = true ∧ befriedigungDurchVerkauf true false true = true ∧
    befriedigungDurchVerkauf true false false = false ∧ befriedigungDurchVerkauf false true false = false := by
  decide

/-! ## § 466b: Androhung, Frist und Verkaufsart -/

/-- § 466b Abs 1: Darf der Verkauf stattfinden? Die Forderung ist fällig (`faellig`); der Verkauf wurde angedroht (`angedroht`) und seither ist mindestens ein Monat verstrichen (monateSeitAndrohung), oder die Androhung war untunlich (`untunlich`). -/
def verkaufZulaessig (faellig angedroht untunlich : Bool) (monateSeitAndrohung : Nat) : Bool :=
  faellig && (if angedroht then decide (1 ≤ monateSeitAndrohung) else untunlich)

/-- **Befund (§ 466b):** Vor Fälligkeit ist der Verkauf nach § 466b nicht zulässig, auch nicht bei Androhung oder Untunlichkeit (zum Verderben siehe § 460a). -/
theorem verkauf_braucht_faelligkeit (a u : Bool) (m : Nat) : verkaufZulaessig false a u m = false := by
  simp [verkaufZulaessig]

/-- **Befund (§ 466b, Annahme):** Wurde nicht angedroht und war die Androhung nicht untunlich, darf nicht verkauft werden, auch nach langer Zeit. -/
theorem ohne_androhung_ohne_untunlichkeit_kein_verkauf (m : Nat) : verkaufZulaessig true false false m = false := by
  simp [verkaufZulaessig]

/-- **Befund (§ 466b):** Nach Androhung genügt weniger als ein Monat nicht. -/
theorem monatsfrist_noetig : verkaufZulaessig true true false 0 = false := rfl

/-- **Befund (§ 466b):** Der Verkauf ist genau dann zulässig, wenn die Forderung fällig ist und entweder angedroht und mindestens ein Monat verstrichen ist oder die Androhung unterblieb und untunlich war. -/
theorem verkauf_gdw (f a u : Bool) (m : Nat) :
    verkaufZulaessig f a u m = true ↔ (f = true ∧ ((a = true ∧ 1 ≤ m) ∨ (a = false ∧ u = true))) := by
  cases f <;> cases a <;> cases u <;> simp [verkaufZulaessig]

/-- Nicht-Leerheit: Ein Monat nach Androhung ja, 0 Monate nein, untunlich ohne Androhung ja, vor Fälligkeit nein. -/
theorem beispiel_verkauf :
    verkaufZulaessig true true false 1 = true ∧ verkaufZulaessig true true false 0 = false ∧
    verkaufZulaessig true false true 0 = true ∧ verkaufZulaessig false true false 5 = false := by
  decide

/-- Art der verpfändeten Sache für die Verkaufsart. -/
inductive Sachart where
  /-- Eine gewöhnliche Sache ohne Börsen- oder Marktpreis. -/
  | gewoehnlich
  /-- Eine Sache mit Börsen- oder Marktpreis, die kein Wertpapier und keine Sparurkunde ist. -/
  | mitBoersenOderMarktpreis
  /-- Ein Wertpapier mit Börsen- oder Marktpreis oder eine Sparurkunde. -/
  | wertpapierOderSparurkunde
  deriving DecidableEq, Repr

/-- Art des Verkaufs. -/
inductive Verkaufsart where
  /-- Öffentliche Versteigerung durch einen befugten Unternehmer (Abs 2). -/
  | oeffentlicheVersteigerung
  /-- Verkauf aus freier Hand zum Börsen- oder Marktpreis oder Wert (Abs 4). -/
  | freihaendig
  deriving DecidableEq, Repr

/-- § 466b Abs 2 und 4: Ist die Verkaufsart für die Sache zulässig? -/
def verkaufsartZulaessig (sachart : Sachart) (art : Verkaufsart) : Bool :=
  match sachart, art with
  | .gewoehnlich, .oeffentlicheVersteigerung => true
  | .gewoehnlich, .freihaendig => false
  | .mitBoersenOderMarktpreis, _ => true
  | .wertpapierOderSparurkunde, .oeffentlicheVersteigerung => false
  | .wertpapierOderSparurkunde, .freihaendig => true

/-- **Befund (§ 466b Abs 2):** Eine gewöhnliche Sache darf nur öffentlich versteigert werden. -/
theorem gewoehnliche_sache_nur_versteigerung :
    verkaufsartZulaessig .gewoehnlich .oeffentlicheVersteigerung = true ∧ verkaufsartZulaessig .gewoehnlich .freihaendig = false := ⟨rfl, rfl⟩

/-- **Befund (§ 466b Abs 4 Satz 2):** Ein Wertpapier mit Börsen- oder Marktpreis und eine Sparurkunde dürfen nur aus freier Hand verkauft werden. -/
theorem wertpapier_nur_freihaendig :
    verkaufsartZulaessig .wertpapierOderSparurkunde .freihaendig = true ∧ verkaufsartZulaessig .wertpapierOderSparurkunde .oeffentlicheVersteigerung = false := ⟨rfl, rfl⟩

/-- **Befund (§ 466b Abs 4 Satz 1):** Eine Sache mit Börsen- oder Marktpreis darf versteigert oder freihändig verkauft werden. -/
theorem markt_sache_beides (a : Verkaufsart) : verkaufsartZulaessig .mitBoersenOderMarktpreis a = true := by
  cases a <;> rfl

/-- Nicht-Leerheit: Es gibt je Sachart mindestens eine zulässige und (außer bei Sachen mit Marktpreis) eine unzulässige Verkaufsart. -/
theorem beispiel_verkaufsart :
    (∀ s : Sachart, ∃ a : Verkaufsart, verkaufsartZulaessig s a = true) ∧
    verkaufsartZulaessig .gewoehnlich .freihaendig ≠ verkaufsartZulaessig .gewoehnlich .oeffentlicheVersteigerung := by
  refine ⟨?_, by decide⟩
  intro s
  cases s
  · exact ⟨.oeffentlicheVersteigerung, rfl⟩
  · exact ⟨.freihaendig, rfl⟩
  · exact ⟨.freihaendig, rfl⟩

/-! ## § 466c: Wirkung des Verkaufs -/

/-- Art des Rechts an der verkauften Sache. -/
inductive Rechtsart where
  /-- Ein Pfandrecht an der Sache selbst. -/
  | pfandrecht
  /-- Ein anderes dingliches Recht. -/
  | anderesDinglichesRecht
  deriving DecidableEq, Repr

/-- § 466c Abs 3: Erlischt das Recht mit dem Verkauf? Die Pfandrechte an der Sache selbst erlöschen; andere dingliche Rechte, sofern sie nicht allen Pfandrechten im Rang vorgehen (`gehtAllenPfandrechtenVor`). -/
def erlischtMitVerkauf (art : Rechtsart) (gehtAllenPfandrechtenVor : Bool) : Bool :=
  match art with
  | .pfandrecht => true
  | .anderesDinglichesRecht => !gehtAllenPfandrechtenVor

/-- **Befund (§ 466c Abs 3 Satz 1):** Das Pfandrecht erlischt mit dem Verkauf, auch wenn es allen anderen im Rang vorgeht. -/
theorem pfandrecht_erlischt_stets (v : Bool) : erlischtMitVerkauf .pfandrecht v = true := rfl

/-- **Befund (§ 466c Abs 3 Satz 2):** Ein anderes dingliches Recht erlischt genau dann, wenn es nicht allen Pfandrechten im Rang vorgeht. -/
theorem anderes_recht_erlischt_gdw (v : Bool) : erlischtMitVerkauf .anderesDinglichesRecht v = true ↔ v = false := by
  cases v <;> simp [erlischtMitVerkauf]

/-- § 466c Abs 4: Was vom Kaufpreis gebührt dem Pfandgläubiger? Der Kaufpreis bis zur Höhe der gesicherten Forderung und der angemessenen Kosten (`forderung`, `kosten`; kleinste Geldeinheit). -/
def anPfandglaeubiger (kaufpreis forderung kosten : Nat) : Nat :=
  min kaufpreis (forderung + kosten)

/-- § 466c Abs 4 Satz 2: Der Mehrbetrag, auf dessen Herausgabe der Pfandgeber Anspruch hat. -/
def mehrbetrag (kaufpreis forderung kosten : Nat) : Nat :=
  kaufpreis - anPfandglaeubiger kaufpreis forderung kosten

/-- **Befund (§ 466c Abs 4):** Der Kaufpreis wird ohne Rest zwischen Pfandgläubiger und Pfandgeber aufgeteilt. -/
theorem kaufpreis_aufgeteilt (k f c : Nat) : anPfandglaeubiger k f c + mehrbetrag k f c = k := by
  unfold mehrbetrag anPfandglaeubiger
  omega

/-- **Befund (§ 466c Abs 4):** Ein Mehrbetrag besteht genau dann, wenn der Kaufpreis die Forderung samt Kosten übersteigt. -/
theorem mehrbetrag_gdw (k f c : Nat) : 0 < mehrbetrag k f c ↔ f + c < k := by
  unfold mehrbetrag anPfandglaeubiger
  omega

/-- Nicht-Leerheit: Bei Kaufpreis 100, Forderung 60 und Kosten 10 gebühren dem Gläubiger 70, dem Pfandgeber 30; bei Kaufpreis 50 gebührt alles dem Gläubiger. -/
theorem beispiel_kaufpreis :
    anPfandglaeubiger 100 60 10 = 70 ∧ mehrbetrag 100 60 10 = 30 ∧
    anPfandglaeubiger 50 60 10 = 50 ∧ mehrbetrag 50 60 10 = 0 := by
  decide

/-- § 466c Abs 5: Ist die Vereinbarung einer abweichenden Verwertung wirksam? Besteht am Pfand einem Dritten ein Recht, das durch die Verwertung erlischt (`drittesRechtErlischt`), braucht die Vereinbarung seine Zustimmung (`zustimmungDritter`); sonst trifft Abs 5 keine Aussage (`none`). -/
def vereinbarungWirksam (drittesRechtErlischt zustimmungDritter : Bool) : Option Bool :=
  if drittesRechtErlischt then some zustimmungDritter else none

/-- **Befund (§ 466c Abs 5):** Erlischt das Recht eines Dritten, ist die Vereinbarung genau mit seiner Zustimmung wirksam. -/
theorem vereinbarung_braucht_zustimmung (z : Bool) : vereinbarungWirksam true z = some z := rfl

/-- **Befund (§ 466c Abs 5, Annahme):** Ohne erlöschendes Recht eines Dritten trifft Abs 5 keine Aussage. -/
theorem ohne_dritten_keine_aussage (z : Bool) : vereinbarungWirksam false z = none := rfl

/-- Nicht-Leerheit: Mit Zustimmung wirksam, ohne Zustimmung unwirksam, ohne Dritten keine Aussage. -/
theorem beispiel_vereinbarung :
    vereinbarungWirksam true true = some true ∧ vereinbarungWirksam true false = some false ∧ vereinbarungWirksam false false = none := by
  decide

end AustrianLawLean.ABGB.PfandVerwertungAussergerichtlich
