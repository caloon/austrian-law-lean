import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VwGVG.Wiederaufnahme

/-!
# Besondere Bestimmungen (§§ 36, 53, 54 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 36 (`NOR40147949`), § 53 (`NOR40147966`), § 54 (`NOR40196851`).

Zitate:
* **§ 36 VwGVG:**
  * § 36 Abs 1: „In Rechtssachen in den Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde sind die Bestimmungen dieses Bundesgesetzes über die Behörde auf die Berufungsbehörde sinngemäß anzuwenden.“
  * § 36 Abs 2: „Behörde im Sinne des § 8 Abs. 1 letzter Satz ist sowohl die Behörde, die den Bescheid als oberste Behörde, die im Verwaltungsverfahren, sei es im administrativen Instanzenzug, sei es im Weg eines Antrags auf Übergang der Entscheidungspflicht, angerufen werden konnte, nicht erlassen hat, als auch jene Behörde, bei der der das vorangegangene Verwaltungsverfahren einleitende Antrag zu stellen war.“
* **§ 53 VwGVG:**
  * § 53: „Soweit durch Bundes- oder Landesgesetz nicht anderes bestimmt ist, sind auf Verfahren über Beschwerden wegen Rechtswidrigkeit eines Verhaltens einer Behörde in Vollziehung der Gesetze gemäß Art. 130 Abs. 2 Z 1 B-VG die Bestimmungen über Beschwerden gegen die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt sinngemäß anzuwenden.“
* **§ 54 VwGVG:**
  * § 54 Abs 1: „Gegen Erkenntnisse und Beschlüsse des Rechtspflegers (§ 2) kann Vorstellung beim zuständigen Mitglied des Verwaltungsgerichtes erhoben werden.“
  * § 54 Abs 2 Satz 1: „Gegen verfahrensleitende Beschlüsse des Rechtspflegers ist eine abgesonderte Vorstellung nicht zulässig.“
  * § 54 Abs 2 Satz 2: „Sie können erst in der Vorstellung gegen das die Rechtssache erledigende Erkenntnis angefochten werden.“
  * § 54 Abs 3 Satz 1: „Die Frist zur Erhebung der Vorstellung beträgt zwei Wochen.“
  * § 54 Abs 3 Satz 2: „§ 7 Abs. 4 Z 1, 2 und 4 ist sinngemäß anzuwenden.“
  * § 54 Abs 4 Satz 1: „Jedes Erkenntnis und jeder Beschluss im Sinne des Abs. 1 hat eine Belehrung über die Möglichkeit der Erhebung einer Vorstellung beim zuständigen Mitglied des Verwaltungsgerichtes zu enthalten.“
  * § 54 Abs 4 Satz 2: „Das Verwaltungsgericht hat auf die bei der Einbringung einer solchen Vorstellung einzuhaltenden Fristen hinzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: Justiz am 15. Dezember 2026 (`ris.py judikatur "VwGVG §36"`, `"VwGVG §53"`, `"VwGVG §54"`): je 0 Treffer. VwGH und VfGH: nicht abgefragt; diese Paragraphen bleiben ohne gelesenen Rechtssatz.

## Spannungen

* § 36 Abs 2 nennt zwei Behörden („sowohl … als auch“); er stellt sie nebeneinander, ohne zu sagen, ob eine dritte Behörde im Instanzenzug mitgemeint ist. Das Modell sagt für sie `none` (`gemeintNach36Abs2`). Den Verweis auf § 8 Abs 1 letzter Satz VwGVG (Säumnisbeschwerde) liest das Modell nur als Verweis; § 8 steht in `VwGVG/Beschwerde.lean`.
* § 53 verweist auf die Bestimmungen über Beschwerden gegen die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt „sinngemäß“ (soweit nicht durch Gesetz anderes bestimmt ist). Für die Beschwerdefrist ist anderes bestimmt: § 7 Abs 4 Satz 1 VwGVG setzt für Beschwerden nach Art 130 Abs 2 Z 1 B-VG ausdrücklich vier Wochen fest (die sechs Wochen gelten nur für die Zwangsgewalt); das Modell führt daher für das Verhalten einer Behörde vier Wochen (`fristWochenVerhalten`). Offen bleibt, welche übrigen Bestimmungen über die Zwangsgewalt sinngemäß gelten; das Modell sagt dazu nichts (`sinngemaessAnwendbar` nennt nur die Art). Eine Rechtsprechungsstelle dazu wurde nicht abgefragt.
* § 54 Abs 3 Satz 2 erklärt § 7 Abs 4 Z 1, 2 und 4 für sinngemäß anwendbar; das betrifft den Beginn der Vorstellungsfrist, den das Modell als Eingabe nimmt (siehe „Nicht modelliert“).

## Befunde

* **Gemeinde (`gemeint36_beispiele`):** Behörde im Sinn des § 8 Abs 1 letzter Satz ist sowohl die Behörde, die den Bescheid nicht erlassen hat, aber im Verwaltungsverfahren angerufen werden konnte, als auch jene, bei der der Antrag zu stellen war; für andere Rollen sagt der Text nichts.
* **Verhalten einer Behörde (`aufruf53_beispiele`, `frist_verhalten_vier_wochen`):** Ohne abweichende gesetzliche Regelung gelten die Bestimmungen über die Befehls- und Zwangsgewalt sinngemäß; mit abweichender Regelung sagt § 53 nichts; die Frist der Beschwerde ist nach § 7 Abs 4 Satz 1 vier Wochen.
* **Vorstellung (`vorstellung_beispiele`, `vorstellungFrist_beispiele`):** Vorstellung gegen Erkenntnisse und Beschlüsse des Rechtspflegers beim zuständigen Mitglied; verfahrensleitende Beschlüsse nicht abgesondert; Frist zwei Wochen; die Belehrung muss die Möglichkeit der Vorstellung und die Fristen enthalten.

**Annahmen:**
* Die Entscheidungsarten stammen aus `VwGVG/Wiederaufnahme.lean` (Erkenntnis, erledigender Beschluss, verfahrensleitender Beschluss); ob ein Beschluss verfahrensleitend ist, ist eine Eingabe.
* Der Beginn der Vorstellungsfrist ist ein Tag, den der Aufrufer nach § 7 Abs 4 VwGVG bestimmt.

## Nicht modelliert

* @nicht-modelliert p36/abs1: sinngemäße Anwendung der Bestimmungen über die Behörde auf die Berufungsbehörde in Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde; ein Verweis ohne eigene Rechenregel (welche Bestimmungen im Einzelnen gemeint sind, sagt der Text nicht).
* @nicht-modelliert p54/abs3/satz2: Verweis auf § 7 Abs 4 Z 1, 2 und 4 für den Beginn der Vorstellungsfrist; der Beginn ist Eingabe, die Regeln stehen im Paket 1 (nicht in diesem Zweig).
* @nicht-modelliert p54/abs4/satz2: Hinweispflicht auf die einzuhaltenden Fristen; sie ist in `belehrungVollstaendig` als Merkmal der Belehrung enthalten und hat keine eigene Rechenregel.

## Mutationstest

Lauf mit `tools/mutiere.py` (`-j 4`): 21 Mutanten, 17 gültig, 17 getötet, 0 überlebt, 4 ungültig.
* Satz ohne brechenden Mutanten: `frist_verhalten_vier_wochen`; die Definition `fristWochenVerhalten` ist ein Aufruf von `beschwerdefristWochen` (Beschwerde.lean) ohne eigene Rechnung und hat keinen gültigen Mutanten; der Satz bindet sie an die Zahlen 4 und 6.
* Definition ohne gültigen Mutanten: `fristWochenVerhalten`, aus demselben Grund.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36, 53, 54 VwGVG | `gemeint36_beispiele`, `aufruf53_beispiele`, `frist_verhalten_vier_wochen`, `vorstellung_beispiele`

namespace AustrianLawLean.VwGVG.BesondereBestimmungen

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGVG.Beschwerde (Art beschwerdefristWochen)
open AustrianLawLean.VwGVG.Wiederaufnahme (Entscheidungsart)

/-! ## § 36 VwGVG: Gemeinde -/

/-- Die Rolle einer Behörde im Verfahren nach § 36 Abs 2. -/
inductive Rolle where
  /-- Die Behörde, die den Bescheid nicht erlassen hat, aber im Verwaltungsverfahren angerufen werden konnte (im Instanzenzug oder durch Antrag auf Übergang der Entscheidungspflicht). -/
  | nichtErlassendeAngerufene
  /-- Die Behörde, bei der der das Verwaltungsverfahren einleitende Antrag zu stellen war. -/
  | antragsbehoerde
  /-- Jede andere Behörde. -/
  | andere
  deriving DecidableEq, Repr

/-- § 36 Abs 2 VwGVG: Behörde im Sinn des § 8 Abs 1 letzter Satz ist sowohl die nicht erlassende angerufene Behörde als auch die Antragsbehörde; für
    andere Rollen sagt der Text nichts (`none`, nicht `false`).
    @key p36/abs2 -/
def gemeintNach36Abs2 : Rolle → Option Bool
  | .nichtErlassendeAngerufene => some true
  | .antragsbehoerde => some true
  | .andere => none

/-- **Satz (Beispiele, beidseitig):** Beide genannten Rollen sind gemeint; eine andere nicht festgestellt. -/
theorem gemeint36_beispiele :
    gemeintNach36Abs2 .nichtErlassendeAngerufene = some true ∧ gemeintNach36Abs2 .antragsbehoerde = some true ∧
    gemeintNach36Abs2 .andere = none := by
  decide

/-! ## § 53 VwGVG: Verhalten einer Behörde -/

/-- § 53 VwGVG: Soweit nicht durch Bundes- oder Landesgesetz anderes bestimmt ist, sind auf Beschwerden wegen Rechtswidrigkeit eines Verhaltens einer
    Behörde die Bestimmungen über Beschwerden gegen die Ausübung unmittelbarer Befehls- und Zwangsgewalt sinngemäß anzuwenden. Das Ergebnis ist die
    Art, deren Bestimmungen sinngemäß gelten; bei abweichender Regelung oder anderer Art sagt § 53 nichts (`none`).
    @key p53/t1 -/
def sinngemaessAnwendbar (art : Art) (anderesBestimmt : Bool) : Option Art :=
  match art with
  | .verhalten => if anderesBestimmt then none else some .zwangsgewalt
  | _ => none

/-- **Satz (Beispiele, beidseitig):** Beim Verhalten einer Behörde gelten ohne abweichende Regelung die Bestimmungen der Zwangsgewalt sinngemäß; mit abweichender
    Regelung und bei anderen Arten sagt § 53 nichts. -/
theorem aufruf53_beispiele :
    sinngemaessAnwendbar .verhalten false = some .zwangsgewalt ∧ sinngemaessAnwendbar .verhalten true = none ∧
    sinngemaessAnwendbar .bescheid false = none ∧ sinngemaessAnwendbar .zwangsgewalt false = none := by
  decide

/-- § 7 Abs 4 Satz 1 VwGVG (das „anderes bestimmt“ des § 53): Die Beschwerdefrist in Wochen bei einer Beschwerde wegen des Verhaltens einer Behörde; sie ist
    nicht die der Zwangsgewalt. Die Frist selbst steht in `VwGVG/Beschwerde.lean`. -/
def fristWochenVerhalten : Nat := beschwerdefristWochen .verhalten

/-- **Satz (beidseitig):** Das Verhalten einer Behörde hat vier Wochen, die Zwangsgewalt sechs; die Frist des § 53 ist nicht die der Zwangsgewalt. -/
theorem frist_verhalten_vier_wochen :
    fristWochenVerhalten = 4 ∧ beschwerdefristWochen .zwangsgewalt = 6 ∧ fristWochenVerhalten ≠ beschwerdefristWochen .zwangsgewalt := by
  decide

/-! ## § 54 VwGVG: Vorstellung gegen den Rechtspfleger -/

/-- Wie eine Entscheidung des Rechtspflegers angefochten wird. -/
inductive Anfechtung where
  /-- Gesondert, vor der erledigenden Entscheidung. -/
  | abgesondert
  /-- Zusammen mit der Vorstellung gegen das die Rechtssache erledigende Erkenntnis. -/
  | mitErledigung
  deriving DecidableEq, Repr

/-- § 54 Abs 1 und Abs 2 VwGVG: Gegen Erkenntnisse und Beschlüsse des Rechtspflegers kann Vorstellung erhoben werden; gegen verfahrensleitende Beschlüsse ist
    eine abgesonderte Vorstellung nicht zulässig, sie können erst in der Vorstellung gegen das erledigende Erkenntnis angefochten werden.
    @key p54/abs1
    @key p54/abs2/satz1
    @key p54/abs2/satz2 -/
def vorstellungZulaessig (art : Entscheidungsart) (wie : Anfechtung) : Bool :=
  match art, wie with
  | .beschlussVerfahrensleitend, .abgesondert => false
  | _, _ => true

/-- **Satz (Beispiele, beidseitig):** Erkenntnisse und erledigende Beschlüsse sind abgesondert anfechtbar, verfahrensleitende Beschlüsse nur mit der Erledigung. -/
theorem vorstellung_beispiele :
    vorstellungZulaessig .erkenntnis .abgesondert = true ∧ vorstellungZulaessig .beschlussErledigend .abgesondert = true ∧
    vorstellungZulaessig .beschlussVerfahrensleitend .abgesondert = false ∧
    vorstellungZulaessig .beschlussVerfahrensleitend .mitErledigung = true ∧ vorstellungZulaessig .erkenntnis .mitErledigung = true := by
  decide

/-- § 54 Abs 3 Satz 1 VwGVG: Die Frist zur Erhebung der Vorstellung beträgt zwei Wochen; Ende der Frist ab dem Beginn (Tag der Zustellung oder Verkündung nach § 7
    Abs 4, hier Eingabe), verschoben nach § 33 Abs 2 AVG.
    @key p54/abs3/satz1 -/
def vorstellungFristEnde (k : Kalender) (beginn : Tag) : Tag := fristEndeWochen k beginn 2

/-- **Satz (Grenzfälle, beidseitig):** Zustellung am Freitag, 4. Dezember 2026: Ende am 18. Dezember 2026; die Vorstellung am 18. Dezember ist rechtzeitig, am 19. nicht; fällt das Ende
    auf einen Samstag, einen Sonntag oder Feiertag, verschiebt es sich (Zustellung 11. Dezember 2026: Ende Freitag 25. Dezember ist Feiertag, daher Montag 28. Dezember). -/
theorem vorstellungFrist_beispiele :
    vorstellungFristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2026 12 18 ∧
    decide (tagNr 2026 12 18 ≤ vorstellungFristEnde kalender2026 (tagNr 2026 12 4)) = true ∧
    decide (tagNr 2026 12 19 ≤ vorstellungFristEnde kalender2026 (tagNr 2026 12 4)) = false ∧
    vorstellungFristEnde kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 := by
  decide +kernel

/-- § 54 Abs 4 Satz 1 VwGVG: Jedes Erkenntnis und jeder Beschluss nach Abs 1 hat eine Belehrung über die Möglichkeit der Vorstellung beim zuständigen Mitglied zu enthalten;
    dazu gehört nach Satz 2 der Hinweis auf die einzuhaltenden Fristen (`hinweisAufFristen`).
    @key p54/abs4/satz1 -/
def belehrungVollstaendig (belehrungUeberVorstellung hinweisAufFristen : Bool) : Bool := belehrungUeberVorstellung && hinweisAufFristen

/-- **Satz (Beispiele, beidseitig):** Beides ist nötig. -/
theorem belehrung54_beispiele :
    belehrungVollstaendig true true = true ∧ belehrungVollstaendig true false = false ∧ belehrungVollstaendig false true = false := by
  decide

end AustrianLawLean.VwGVG.BesondereBestimmungen
