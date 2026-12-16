import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BVG.VfGHZustaendigkeit
import AustrianLawLean.VfGG.FristberechnungVfGH

/-!
# Verfahren bei Kompetenzkonflikten vor dem Verfassungsgerichtshof (§§ 42 bis 50 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 42 (`NOR40147828`), § 43 (`NOR40147829`), § 44 (`NOR40147830`), § 45 (`NOR12004599`), § 46 (`NOR40147832`), § 47 (`NOR40147833`), § 48 (`NOR12004602`), § 49 (`NOR12004603`), § 50 (`NOR40147836`).

Zitate:
* **§ 42 VfGG:**
  * § 42 Abs 1: „Der Antrag auf Entscheidung eines Kompetenzkonfliktes, der dadurch entstand, dass ein Gericht und eine Verwaltungsbehörde (Art. 138 Abs. 1 Z 1 B-VG) die Entscheidung derselben Sache in Anspruch genommen oder in der Sache selbst entschieden haben (bejahender Kompetenzkonflikt), kann nur so lange gestellt werden, als nicht in der Hauptsache ein rechtskräftiger Spruch gefällt ist.“
  * § 42 Abs 2: „Der Antrag ist von der zuständigen obersten Verwaltungsbehörde des Bundes oder eines Landes binnen der Frist von vier Wochen nach Ablauf des Tages zu stellen, an dem diese Behörde von dem Kompetenzkonflikt amtlich Kenntnis erlangt hat.“
  * § 42 Abs 3: „Die Versäumung dieser Frist hat die Zuständigkeit des Gerichtes zur Entscheidung der Rechtssache zur Folge.“
  * § 42 Abs 4: „Die antragstellende Behörde hat sofort dem betreffenden Gerichte mitzuteilen, dass sie den Antrag gestellt hat.“
  * § 42 Abs 5: „Das Einlangen dieser Mitteilung unterbricht das anhängige Verfahren bis zur Entscheidung des Verfassungsgerichtshofes.“
* **§ 43 VfGG:**
  * § 43 Abs 1: „Ist ein Kompetenzkonflikt dadurch entstanden, dass ein ordentliches Gericht und ein Verwaltungsgericht, ein ordentliches Gericht und der Verwaltungsgerichtshof oder der Verfassungsgerichtshof selbst und ein anderes Gericht (Art. 138 Abs. 1 Z 2 B-VG) die Entscheidung derselben Sache in Anspruch genommen haben (bejahender Kompetenzkonflikt), so hat der Verfassungsgerichtshof nur dann ein Erkenntnis zu fällen, wenn von einem der genannten Gerichte ein rechtskräftiger Spruch in der Hauptsache noch nicht gefällt ist.“
  * § 43 Abs 2: „Hat ein Gericht bereits einen rechtskräftigen Spruch in der Hauptsache gefällt, so bleibt die alleinige Zuständigkeit dieses Gerichtes aufrecht.“
  * § 43 Abs 3: „Lag ein rechtskräftiger Spruch in der Hauptsache noch nicht vor, so ist das Verfahren zur Entscheidung des Kompetenzkonfliktes einzuleiten, sobald der Verfassungsgerichtshof von dem Entstehen des Konfliktes, sei es durch Anzeige eines im Abs. 1 bezeichneten Gerichtes oder der an der Sache beteiligten Behörden oder Parteien, sei es durch den Inhalt seiner eigenen Akten, Kenntnis erlangt.“
  * § 43 Abs 4: „Die im Abs. 3 genannten Behörden sind zu dieser Anzeige verpflichtet.“
  * § 43 Abs 5: „Die Einleitung des Verfahrens beim Verfassungsgerichtshof unterbricht das bei dem betreffenden Gericht anhängige Verfahren bis zur Entscheidung des Kompetenzkonfliktes.“
* **§ 44 VfGG:**
  * § 44: „Während der Unterbrechung kann die Aufschiebung einer bewilligten Exekution, die Exekution zur Sicherstellung, eine einstweilige Verfügung oder deren Aufschiebung von dem zuständigen Gerichte nach Maßgabe der Bestimmungen der Exekutionsordnung – EO, RGBl. Nr. 79/1896, bewilligt werden.“
* **§ 45 VfGG:**
  * § 45 Satz 1: „Zur Verhandlung sind die beteiligten Parteien zu laden.“
  * § 45 Satz 2: „Den beteiligten Behörden, einschließlich der Gerichte, ist das Erscheinen freizustellen.“
* **§ 46 VfGG:**
  * § 46 Abs 1 Satz 1: „Der Antrag auf Entscheidung eines Kompetenzkonfliktes, der dadurch entstanden ist, dass in derselben Sache“
  * § 46 Abs 1 Z 1: „ein Gericht und eine Verwaltungsbehörde (Art. 138 Abs. 1 Z 1 B-VG) oder“
  * § 46 Abs 1 Z 2: „ein ordentliches Gericht und ein Verwaltungsgericht, ein ordentliches Gericht und der Verwaltungsgerichtshof oder der Verfassungsgerichtshof selbst und ein anderes Gericht (Art. 138 Abs. 1 Z 2 B-VG)“
  * § 46 Abs 1 Schlussteil: „die Zuständigkeit abgelehnt haben (verneinender Kompetenzkonflikt), kann nur von der beteiligten Partei gestellt werden.“
  * § 46 Abs 2 Satz 1: „Zur Verhandlung ist die beteiligte Partei zu laden.“
  * § 46 Abs 2 Satz 2: „Den beteiligten Behörden, einschließlich der Gerichte, ist das Erscheinen freizustellen.“
* **§ 47 VfGG:**
  * § 47 Abs 1: „Entsteht ein Kompetenzkonflikt zwischen zwei Ländern oder zwischen einem Land und dem Bund (Art. 138 Abs. 1 Z 3 B-VG) dadurch, dass jedes der Länder oder das Land und der Bund das Verfügungs- oder Entscheidungsrecht in derselben Verwaltungsangelegenheit beansprucht haben (bejahender Kompetenzkonflikt), so kann jede der beteiligten Regierungen den Antrag auf Entscheidung stellen.“
  * § 47 Abs 2: „Der Antrag ist binnen der Frist von vier Wochen nach Ablauf des Tages zu stellen, an dem die antragstellende Regierung von dem Kompetenzkonflikt amtlich Kenntnis erlangt hat.“
  * § 47 Abs 3: „Die antragstellende Regierung hat sofort der beteiligten Regierung den Antrag mitzuteilen.“
  * § 47 Abs 4: „Die Anrufung des Verfassungsgerichtshofes hat die Unterbrechung des bei den Verwaltungsbehörden anhängigen Verfahrens zur Folge.“
* **§ 48 VfGG:**
  * § 48 Satz 1: „Die am Verfahren beteiligten Personen sind berechtigt, im Fall eines Kompetenzkonfliktes gemäß den §§ 42, 43 und 47 an die zur Antragstellung berufene Verwaltungs- oder Gerichtsbehörde das Begehren zu richten, den Antrag auf Entscheidung des Kompetenzkonfliktes im Sinne des Gesetzes zu stellen.“
  * § 48 Satz 2: „Wird diesem Antrag binnen einer Frist von vier Wochen nicht entsprochen, so ist die Partei selbst berechtigt, den Antrag auf Entscheidung des Kompetenzkonfliktes binnen weiteren vier Wochen beim Verfassungsgerichtshof zu stellen.“
* **§ 49 VfGG:**
  * § 49: „Zur Verhandlung sind die beteiligten Regierungen und die an der Sache beteiligten Parteien zu laden.“
* **§ 50 VfGG:**
  * § 50 Abs 1: „Entsteht ein Kompetenzkonflikt (Art. 138 Abs. 1 Z 3 B-VG) dadurch, dass zwei Länder oder ein Land und der Bund das Verfügungs- oder Entscheidungsrecht in derselben Verwaltungsangelegenheit abgelehnt haben (verneinender Kompetenzkonflikt), so kann die abgewiesene Partei den Antrag auf Entscheidung stellen.“
  * § 50 Abs 2: „Zur Verhandlung sind der Antragsteller und die beteiligten Regierungen zu laden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 42 (1 Treffer), § 43 (0 Treffer), § 44 (1 Treffer), § 45, § 46, § 47, § 48, § 49 und § 50 (je 0 Treffer; 0 Treffer heißt nur, dass unter der Norm „VfGG §43“ usw. im RIS (Justiz) nichts verzeichnet ist).
Nicht abgefragt: VwGH und VfGH. Der Treffer zu § 42 und § 44 ist derselbe und ist gelesen und eingeordnet:
* **Landesgericht RRI0000040** (`ECLI:AT:LG00469:2010:RRI0000040`, 6R19/10a; 2010-02-02): »Wegen Anrufung des Verfassungsgerichtshofes ist eine Exekution aufzuschieben, wenn der Verfassungsgerichtshof einer Individualbeschwerde aufschiebende Wirkung zuerkannt hat, oder sie kann aufgeschoben werden, wenn im Falle eines bejahenden Kompetenxkonfliktes (im Sinne des § 42 Abs 1 VfGG) das (bei Gericht und Verwaltungsbehörde) anhängige Verfahren bis zur Entscheidung des Verfassungsgerichtshofes unterbrochen wird.« Einordnung: Anwendungsfall zu § 44 (Aufschiebung der Exekution während der Unterbrechung nach § 42 Abs 5); eine Entscheidung eines Landesgerichts, keine des VfGH. Das Modell bildet das als `massnahmeWaehrendUnterbrechung` mit „kann“ (`ja` heißt: nicht ausgeschlossen, Bewilligung nach der Exekutionsordnung).

## Spannungen

**Wortlautfragen, nicht entschieden:**
* **Wann die Frist des § 42 Abs 2 und des § 47 Abs 2 beginnt:** Sie läuft „nach Ablauf des Tages“ der amtlichen Kenntnis. Die Hauptlesart zählt vom Tag der Kenntnis (`AustrianLawLean.VfGG.FristberechnungVfGH.Beginn.ereignistag`), die Gegenlesart vom Tag danach; der Unterschied ist ein Tag (Näheres dort).
* **Die weitere Frist des § 48 Satz 2:** „binnen weiteren vier Wochen“ lässt offen, ob sie am Tag nach dem (verschobenen) Ende der ersten Frist beginnt oder die ersten vier Wochen ohne Verschiebung zählt. Das Modell rechnet die zweite Frist vom verschobenen Ende der ersten:
  fällt dieses auf einen freien Tag, rückt sie mit (`weitereFrist_nach_verschobenem_ende`). Die Gegenlesart (acht Wochen ab dem Begehren, dann verschieben) endet in diesem Beispiel drei Tage früher.
* **Wann die Partei nach § 48 Satz 2 selbst antragsberechtigt wird:** Der Satz sagt, die Partei sei berechtigt, wenn dem Begehren binnen vier Wochen „nicht entsprochen“ wird. Ob ein ausdrückliches Ablehnen die Partei früher berechtigt, sagt der Text nicht; das Modell lässt Anträge vor dem Ende der ersten Frist `offen`.
* **Die Folge der Versäumung (§ 42 Abs 3 gegen § 47):** § 42 Abs 3 nennt die Folge (Zuständigkeit des Gerichtes), § 47 nennt für die Versäumung der Frist des Abs 2 keine Folge. Das Modell prüft in § 47 nur, ob die Frist gewahrt ist (`antragRechtzeitig47`), und leitet keine Folge ab.
* **Rechtskräftiger Spruch bei beiden Gerichten (§ 43 Abs 1 und 2):** Abs 1 liest sich so, dass der Gerichtshof erkennt, wenn „von einem der genannten Gerichte“ noch kein rechtskräftiger Spruch gefällt ist; Abs 2 bestimmt die alleinige Zuständigkeit des Gerichtes, das schon rechtskräftig entschieden hat. Das Modell liest Abs 1 mit Abs 2 so, dass der Gerichtshof nur erkennt,
  wenn keines der beiden Gerichte rechtskräftig entschieden hat; haben beide, ist der Fall nicht geregelt (`Ausgang43.nichtGeregelt`).
* **Anzeigepflicht (§ 43 Abs 4):** „Die im Abs. 3 genannten Behörden“: Abs 3 nennt ein Gericht, die beteiligten Behörden und Parteien. Das Modell verpflichtet die beteiligten Behörden (`ja`); Gerichte und Parteien sind `offen`.
* **Keine Frist in § 46 und § 50:** Für den Antrag beim verneinenden Kompetenzkonflikt (§ 46 Abs 1, § 50 Abs 1) nennt der Text keine Frist. Das heißt nicht, dass keine besteht (andere Bestimmungen, ZPO); das Modell prüft keine.
* **Unterbrechung (§ 42 Abs 5, § 43 Abs 5, § 47 Abs 4):** Die Auslöser unterscheiden sich im Wortlaut: das Einlangen der Mitteilung (§ 42 Abs 5), die Einleitung des Verfahrens beim Gerichtshof (§ 43 Abs 5), die Anrufung des Gerichtshofes (§ 47 Abs 4). Das Modell bildet sie getrennt ab (`unterbrechung_ausloeser_verschieden`).

## Befunde

* **Bejahender Konflikt zwischen Gericht und Behörde (`antragZulaessig42_faelle`):** Antrag nur der obersten Verwaltungsbehörde, nur bis zum rechtskräftigen Spruch in der Hauptsache, binnen vier Wochen nach dem Tag der amtlichen Kenntnis (am Endtag noch, am Tag danach nicht).
* **Mitteilung und Unterbrechung (`unterbrechung_faelle`, `unterbrechung_ausloeser_verschieden`):** Der Antrag allein unterbricht das Verfahren des Gerichts nicht; erst das Einlangen der Mitteilung (§ 42 Abs 5). Beim Kompetenzkonflikt zwischen Gerichten unterbricht schon die Einleitung des Verfahrens; bei Ländern und Bund schon die Anrufung.
* **Folge der Versäumung (`versaeumung_faelle`):** Zuständigkeit des Gerichts; bei Rechtzeitigkeit entscheidet der Gerichtshof.
* **Kompetenzkonflikt zwischen Gerichten (`ausgang43_faelle`, `einleitung_faelle`, `anzeige_faelle`):** Der Gerichtshof erkennt, wenn kein Gericht rechtskräftig entschieden hat; sonst bleibt das Gericht allein zuständig; er leitet das Verfahren ein, sobald er Kenntnis hat; die beteiligten Behörden müssen anzeigen.
* **Maßnahmen während der Unterbrechung (`massnahmen_faelle`):** Die vier genannten Maßnahmen sind nach der Exekutionsordnung möglich; andere nicht geregelt.
* **Ladung (`ladung_faelle`):** Beteiligte Parteien sind zu laden, beteiligten Behörden und Gerichten ist das Erscheinen freigestellt (§ 45 und § 46 Abs 2); bei Ländern und Bund sind beteiligte Regierungen und Parteien zu laden (§ 49), beim verneinenden Konflikt der Antragsteller und die beteiligten Regierungen (§ 50 Abs 2).
* **Verneinender Konflikt (`verneinendNach46_faelle`, `antragsberechtigt46_faelle`):** Antrag nur der beteiligten Partei, nicht der Behörde oder des Gerichts; beide müssen die Zuständigkeit ablehnen, bei derselben Sache.
* **Länder und Bund (`antragRechtzeitig47_grenzen`, `antragsberechtigt47_faelle`, `bejahendNach47_faelle`):** Jede beteiligte Regierung, binnen vier Wochen nach Ablauf des Tages der Kenntnis.
* **Antrag der Partei (`parteiAntrag48_faelle`, `weitereFrist_nach_verschobenem_ende`):** Vier Wochen für das Begehren; dann vier weitere Wochen für den eigenen Antrag, nicht davor und nicht danach; die zweite Frist beginnt nach dem verschobenen Ende der ersten.
* **Abgewiesene Partei (`antragsberechtigt50_faelle`, `verneinendNach50_faelle`):** Beim verneinenden Konflikt zwischen Ländern und Bund die abgewiesene Partei.

**Annahmen:**
* Konfliktparteien und die Merkmale „dieselbe Sache“ und „beansprucht“ folgen `AustrianLawLean.BVG.VfGHZustaendigkeit` (Art 138 B-VG); Tageszahlen zählen fortlaufend; der Kalender ist der des § 7 Abs 2 ARG (`AustrianLawLean.Grundlagen.Fristende.argKalender`).
* Die Frist beginnt in der Hauptlesart mit dem Tag der Kenntnis, bei der zweiten Frist des § 48 mit dem (verschobenen) Endtag der ersten.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 134 Mutanten, 123 gültig, 117 getötet, 6 überlebt, 11 ungültig (Fehler in einer Definition).
* Überlebende: sechs Argumenttausche bei `konfliktZ1`, `konfliktZ2`, `konfliktZ3` in `bejahendNach42`, `bejahendNach43`, `verneinendNach46` (zweimal), `bejahendNach47` und `verneinendNach50`. Gleichwertig: die Konfliktrelation ist symmetrisch (`AustrianLawLean.BVG.VfGHZustaendigkeit.kompetenzkonflikt_symmetrisch`).
* Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine.

## Nicht modelliert

* Die Verhandlung selbst und die Entscheidung des Kompetenzkonfliktes (Inhalt des Erkenntnisses) sowie die Verfahrensregeln, die § 35 VfGG über die ZPO hereinholt.
* Wie das Gericht oder die Behörde von der Antragstellung benachrichtigt wird (Form der Mitteilung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 bis 50 VfGG (Kompetenzkonflikte: Antrag und Frist, Unterbrechung, Maßnahmen, Ladung, verneinender Konflikt, Länder und Bund, Antrag der Partei), LG RRI0000040 | `antragZulaessig42_faelle`, `unterbrechung_faelle`, `unterbrechung_ausloeser_verschieden`, `ausgang43_faelle`, `verneinendNach46_faelle`, `antragRechtzeitig47_grenzen`, `parteiAntrag48_faelle`, `weitereFrist_nach_verschobenem_ende`

namespace AustrianLawLean.VfGG.KompetenzkonfliktVerfahrenVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.BVG.VfGHZustaendigkeit (Konfliktpartei konfliktZ1 konfliktZ2 konfliktZ3 konfliktart Konfliktart verfahrenUnterbrochen)
open AustrianLawLean.VfGG.FristberechnungVfGH

/-! ## § 42: Bejahender Kompetenzkonflikt zwischen Gericht und Verwaltungsbehörde -/

/-- Der Konflikt nach § 42 Abs 1: ein bejahender Kompetenzkonflikt zwischen einem Gericht und einer Verwaltungsbehörde (Art 138 Abs 1 Z 1 B-VG), das heißt: beide beanspruchen dieselbe Sache.
    @key p42/abs1 -/
def bejahendNach42 (a b : Konfliktpartei) (identischeSache aBeansprucht bBeansprucht : Bool) : Bool :=
  konfliktZ1 a b && (konfliktart identischeSache aBeansprucht bBeansprucht == Konfliktart.positiv)

/-- **Satz (Fälle, beidseitig):** Gericht und Verwaltungsbehörde beanspruchen dieselbe Sache: ja (in beiden Richtungen der Nennung); nur eines beansprucht: nein; nicht dieselbe Sache: nein; zwei Gerichte: nein (das ist § 43). -/
theorem bejahendNach42_faelle :
    bejahendNach42 .ordentlichesGericht .verwaltungsbehoerde true true true = true ∧ bejahendNach42 .verwaltungsbehoerde .verwaltungsgericht true true true = true ∧
    bejahendNach42 .ordentlichesGericht .verwaltungsbehoerde true true false = false ∧ bejahendNach42 .ordentlichesGericht .verwaltungsbehoerde false true true = false ∧
    bejahendNach42 .ordentlichesGericht .verwaltungsbehoerde true false false = false ∧
    bejahendNach42 .ordentlichesGericht .verwaltungsgericht true true true = false := by
  decide

/-- Wer den Antrag nach § 42 stellt. -/
inductive Antragsteller42 where
  /-- Die zuständige oberste Verwaltungsbehörde des Bundes oder eines Landes. -/
  | obersteVerwaltungsbehoerde
  /-- Jede andere Stelle (die Partei: siehe § 48). -/
  | andere
  deriving DecidableEq, Repr

/-- § 42 Abs 1 und 2 VfGG: Der Antrag auf Entscheidung eines bejahenden Kompetenzkonfliktes kann nur gestellt werden, solange in der Hauptsache kein rechtskräftiger Spruch gefällt ist (`nein`, wenn doch); er ist von der zuständigen obersten Verwaltungsbehörde binnen vier
    Wochen nach Ablauf des Tages der amtlichen Kenntnis zu stellen (`nein` nach Fristablauf); ein anderer Antragsteller ist hier nicht geregelt (`offen`, siehe § 48), ebenso ein anderer Konflikt. `ja`: alle Voraussetzungen erfüllt. Eingänge: Lesart und Kalender der Frist, Konflikt nach Abs 1,
    rechtskräftiger Spruch in der Hauptsache, Antragsteller, Tag der Kenntnis, Tag der Antragstellung.
    @key p42/abs1
    @key p42/abs2 -/
def antragZulaessig42 (l : Fristlesart) (k : Fristkalender) (bejahendZ1 rechtskraeftigerSpruch : Bool) (antragsteller : Antragsteller42)
    (kenntnis stellung : Tag) : Wertung :=
  if !bejahendZ1 then .offen
  else if rechtskraeftigerSpruch then .nein
  else
    match antragsteller with
    | .andere => .offen
    | .obersteVerwaltungsbehoerde =>
      if stellung ≤ wochenfristEnde l k kenntnis 4 then .ja else .nein

/-- **Satz (Grenzfälle, beidseitig):** Kenntnis am Montag, 7. 12. 2026: Ende Montag, 4. 1. 2027; am Endtag ja, am Tag danach nein; mit rechtskräftigem Spruch nein, auch fristgerecht; kein Konflikt nach Z 1: offen; Partei als Antragsteller: offen. -/
theorem antragZulaessig42_faelle :
    antragZulaessig42 hauptlesart (argKalender) true false .obersteVerwaltungsbehoerde (tagNr 2026 12 7) (tagNr 2027 1 4) = .ja ∧
    antragZulaessig42 hauptlesart (argKalender) true false .obersteVerwaltungsbehoerde (tagNr 2026 12 7) (tagNr 2027 1 5) = .nein ∧
    antragZulaessig42 hauptlesart (argKalender) true true .obersteVerwaltungsbehoerde (tagNr 2026 12 7) (tagNr 2026 12 8) = .nein ∧
    antragZulaessig42 hauptlesart (argKalender) false false .obersteVerwaltungsbehoerde (tagNr 2026 12 7) (tagNr 2026 12 8) = .offen ∧
    antragZulaessig42 hauptlesart (argKalender) true false .andere (tagNr 2026 12 7) (tagNr 2026 12 8) = .offen := by
  decide +kernel

/-- Die Stelle, die nach der Versäumung entscheidet. -/
inductive Entscheidungsstelle where
  /-- Das Gericht. -/
  | gericht
  /-- Der Verfassungsgerichtshof. -/
  | verfassungsgerichtshof
  deriving DecidableEq, Repr

/-- § 42 Abs 3 VfGG: Die Versäumung der Frist hat die Zuständigkeit des Gerichtes zur Entscheidung der Rechtssache zur Folge. Eingang: der Antrag wurde rechtzeitig gestellt. Ergebnis `some gericht`, wenn die Frist versäumt ist; bei rechtzeitigem Antrag `none`
    (der Gerichtshof entscheidet über den Antrag; Abs 3 sagt dazu nichts).
    @key p42/abs3 -/
def folgeDerVersaeumung (rechtzeitig : Bool) : Option Entscheidungsstelle :=
  if rechtzeitig then none else some .gericht

/-- **Satz (beide Fälle).** -/
theorem versaeumung_faelle : folgeDerVersaeumung false = some .gericht ∧ folgeDerVersaeumung true = none := by decide

/-- § 42 Abs 4 VfGG: Die antragstellende Behörde hat sofort dem Gericht mitzuteilen, dass sie den Antrag gestellt hat. `ja`: Pflicht, wenn der Antrag gestellt ist; sonst sagt der Absatz nichts (`offen`); „sofort“ ist ohne Zahl.
    @key p42/abs4 -/
def mitteilungPflicht (antragGestellt : Bool) : Wertung := if antragGestellt then .ja else .offen

/-- § 42 Abs 5 VfGG: Das Einlangen der Mitteilung unterbricht das anhängige Verfahren bis zur Entscheidung des Gerichtshofes. Eingänge: Antrag gestellt, Mitteilung beim Gericht eingelangt. `ja` nur bei eingelangter Mitteilung; der Antrag allein unterbricht nicht (`offen`).
    @key p42/abs5 -/
def unterbrechungNach42 (antragGestellt mitteilungEingelangt : Bool) : Wertung :=
  if antragGestellt then verfahrenUnterbrochen mitteilungEingelangt else .offen

/-- **Satz (alle Fälle):** Mitteilung eingelangt: ja; Antrag gestellt, Mitteilung noch nicht eingelangt: offen (nicht ja); kein Antrag: offen; die Pflicht zur Mitteilung besteht mit dem Antrag. -/
theorem unterbrechung_faelle :
    unterbrechungNach42 true true = .ja ∧ unterbrechungNach42 true false = .offen ∧ unterbrechungNach42 false true = .offen ∧
    mitteilungPflicht true = .ja ∧ mitteilungPflicht false = .offen := by
  decide

/-! ## § 43: Bejahender Kompetenzkonflikt zwischen Gerichten -/

/-- Der Ausgang nach § 43 Abs 1 und 2. -/
inductive Ausgang43 where
  /-- Der Verfassungsgerichtshof erkennt (kein Gericht hat rechtskräftig in der Hauptsache entschieden). -/
  | vfghErkennt
  /-- Das erste Gericht bleibt allein zuständig (es hat rechtskräftig entschieden). -/
  | erstesGerichtAlleinzustaendig
  /-- Das zweite Gericht bleibt allein zuständig. -/
  | zweitesGerichtAlleinzustaendig
  /-- Beide haben rechtskräftig entschieden: der Fall ist nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 43 Abs 1 und 2 VfGG: Bei einem bejahenden Kompetenzkonflikt zwischen Gerichten (Art 138 Abs 1 Z 2 B-VG) erkennt der Gerichtshof nur, wenn noch kein rechtskräftiger Spruch in der Hauptsache gefällt ist; hat ein Gericht einen gefällt, bleibt seine Zuständigkeit allein aufrecht.
    Haben beide gefällt, steht der Fall nicht im Text. Eingänge: das erste Gericht hat rechtskräftig in der Hauptsache entschieden, das zweite.
    @key p43/abs1
    @key p43/abs2 -/
def ausgang43 (ersteRechtskraeftig zweiteRechtskraeftig : Bool) : Ausgang43 :=
  match ersteRechtskraeftig, zweiteRechtskraeftig with
  | false, false => .vfghErkennt
  | true, false => .erstesGerichtAlleinzustaendig
  | false, true => .zweitesGerichtAlleinzustaendig
  | true, true => .nichtGeregelt

/-- **Satz (alle vier Fälle).** -/
theorem ausgang43_faelle :
    ausgang43 false false = .vfghErkennt ∧ ausgang43 true false = .erstesGerichtAlleinzustaendig ∧
    ausgang43 false true = .zweitesGerichtAlleinzustaendig ∧ ausgang43 true true = .nichtGeregelt := by
  decide

/-- Gerichtliche Konflikte nach § 43 Abs 1: bejahend zwischen einem ordentlichen Gericht und einem Verwaltungsgericht oder dem Verwaltungsgerichtshof oder zwischen dem Verfassungsgerichtshof und einem anderen Gericht (Art 138 Abs 1 Z 2 B-VG). -/
def bejahendNach43 (a b : Konfliktpartei) (identischeSache aBeansprucht bBeansprucht : Bool) : Bool :=
  konfliktZ2 a b && (konfliktart identischeSache aBeansprucht bBeansprucht == Konfliktart.positiv)

/-- **Satz (Fälle, beidseitig):** Ordentliches Gericht und Verwaltungsgerichtshof beanspruchen dieselbe Sache: ja; der Verfassungsgerichtshof und ein anderes Gericht: ja; Gericht und Verwaltungsbehörde: nein (das ist § 42);
    nur eines beansprucht: nein. -/
theorem bejahendNach43_faelle :
    bejahendNach43 .ordentlichesGericht .verwaltungsgerichtshof true true true = true ∧
    bejahendNach43 .verfassungsgerichtshof .ordentlichesGericht true true true = true ∧
    bejahendNach43 .ordentlichesGericht .verwaltungsbehoerde true true true = false ∧
    bejahendNach43 .ordentlichesGericht .verwaltungsgericht true true false = false := by
  decide

/-- § 43 Abs 3 VfGG: Lag ein rechtskräftiger Spruch in der Hauptsache noch nicht vor, ist das Verfahren einzuleiten, sobald der Gerichtshof von dem Konflikt Kenntnis erlangt (Anzeige oder eigene Akten). Eingänge: ein rechtskräftiger Spruch liegt vor, der Gerichtshof hat Kenntnis.
    `ja`: einzuleiten; `nein`: ein rechtskräftiger Spruch liegt vor; ohne Kenntnis `offen`.
    @key p43/abs3 -/
def verfahrenEinzuleiten (rechtskraeftigerSpruch kenntnis : Bool) : Wertung :=
  if rechtskraeftigerSpruch then .nein else if kenntnis then .ja else .offen

/-- **Satz (alle Fälle).** -/
theorem einleitung_faelle :
    verfahrenEinzuleiten false true = .ja ∧ verfahrenEinzuleiten false false = .offen ∧
    verfahrenEinzuleiten true true = .nein ∧ verfahrenEinzuleiten true false = .nein := by
  decide

/-- Wer eine Anzeige erstatten kann (Abs 3 und 4). -/
inductive Anzeigender where
  /-- Eine an der Sache beteiligte Behörde. -/
  | beteiligteBehoerde
  /-- Ein Gericht nach Abs 1. -/
  | gericht
  /-- Eine an der Sache beteiligte Partei. -/
  | beteiligtePartei
  deriving DecidableEq, Repr

/-- § 43 Abs 4 VfGG: Die im Abs 3 genannten Behörden sind zur Anzeige verpflichtet. `ja`: die beteiligten Behörden; Gerichte und Parteien: der Text sagt es nicht (`offen`).
    @key p43/abs4 -/
def anzeigepflichtig : Anzeigender → Wertung
  | .beteiligteBehoerde => .ja
  | .gericht | .beteiligtePartei => .offen

/-- **Satz (alle Fälle).** -/
theorem anzeige_faelle :
    anzeigepflichtig .beteiligteBehoerde = .ja ∧ anzeigepflichtig .gericht = .offen ∧ anzeigepflichtig .beteiligtePartei = .offen := by
  decide

/-- § 43 Abs 5 VfGG: Die Einleitung des Verfahrens beim Gerichtshof unterbricht das beim Gericht anhängige Verfahren bis zur Entscheidung. `ja` mit der Einleitung; sonst `offen`.
    @key p43/abs5 -/
def unterbrechungNach43 (verfahrenEingeleitet : Bool) : Wertung := if verfahrenEingeleitet then .ja else .offen

/-! ## § 44: Maßnahmen während der Unterbrechung -/

/-- Die in § 44 genannten Maßnahmen. -/
inductive Massnahme where
  /-- Aufschiebung einer bewilligten Exekution. -/
  | aufschiebungExekution
  /-- Exekution zur Sicherstellung. -/
  | exekutionZurSicherstellung
  /-- Einstweilige Verfügung. -/
  | einstweiligeVerfuegung
  /-- Aufschiebung einer einstweiligen Verfügung. -/
  | aufschiebungEinstweiligeVerfuegung
  /-- Jede andere Maßnahme. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 44 VfGG: Während der Unterbrechung kann die Aufschiebung einer bewilligten Exekution, die Exekution zur Sicherstellung, eine einstweilige Verfügung oder deren Aufschiebung vom zuständigen Gericht nach den Bestimmungen der Exekutionsordnung bewilligt werden.
    `ja`: nicht ausgeschlossen, Bewilligung nach der Exekutionsordnung („kann“, keine Pflicht); andere Maßnahmen und der Fall ohne Unterbrechung sind nicht geregelt (`offen`). Eingänge: das Verfahren ist unterbrochen, die Maßnahme.
    @key p44/t1 -/
def massnahmeWaehrendUnterbrechung (unterbrochen : Bool) : Massnahme → Wertung
  | .sonstige => .offen
  | _ => if unterbrochen then .ja else .offen

/-- **Satz (Fälle, beidseitig):** Mit Unterbrechung die vier Maßnahmen ja, eine andere offen; ohne Unterbrechung offen. -/
theorem massnahmen_faelle :
    massnahmeWaehrendUnterbrechung true .aufschiebungExekution = .ja ∧ massnahmeWaehrendUnterbrechung true .exekutionZurSicherstellung = .ja ∧
    massnahmeWaehrendUnterbrechung true .einstweiligeVerfuegung = .ja ∧ massnahmeWaehrendUnterbrechung true .aufschiebungEinstweiligeVerfuegung = .ja ∧
    massnahmeWaehrendUnterbrechung true .sonstige = .offen ∧ massnahmeWaehrendUnterbrechung false .aufschiebungExekution = .offen := by
  decide

/-! ## § 45, § 46 Abs 2, § 49, § 50 Abs 2: Ladung zur Verhandlung -/

/-- Wer zur Verhandlung zu laden ist oder nicht. -/
inductive Beteiligter where
  /-- Eine beteiligte Partei. -/
  | partei
  /-- Eine beteiligte Behörde, einschließlich der Gerichte. -/
  | behoerdeOderGericht
  /-- Eine beteiligte Regierung (Länder, Bund). -/
  | regierung
  /-- Der Antragsteller. -/
  | antragsteller
  /-- Jede andere Stelle. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Art der Teilnahme: zu laden oder das Erscheinen freigestellt. -/
inductive Ladungsart where
  /-- Zu laden. -/
  | laden
  /-- Das Erscheinen ist freigestellt. -/
  | erscheinenFreigestellt
  deriving DecidableEq, Repr

/-- § 45 VfGG (und § 46 Abs 2): Zur Verhandlung sind die beteiligten Parteien zu laden; den beteiligten Behörden, einschließlich der Gerichte, ist das Erscheinen freigestellt. Andere: nicht geregelt (`none`).
    @key p45/t1/satz1
    @key p45/t1/satz2
    @key p46/abs2/satz1
    @key p46/abs2/satz2 -/
def ladungBeiKonfliktZwischenGerichten : Beteiligter → Option Ladungsart
  | .partei => some .laden
  | .behoerdeOderGericht => some .erscheinenFreigestellt
  | _ => none

/-- § 49 VfGG: Zur Verhandlung sind die beteiligten Regierungen und die an der Sache beteiligten Parteien zu laden. Andere: nicht geregelt (`none`).
    @key p49/t1 -/
def ladungBeiLaenderkonflikt : Beteiligter → Option Ladungsart
  | .regierung | .partei => some .laden
  | _ => none

/-- § 50 Abs 2 VfGG: Zur Verhandlung sind der Antragsteller und die beteiligten Regierungen zu laden. Andere: nicht geregelt (`none`).
    @key p50/abs2 -/
def ladungBeiVerneinendemLaenderkonflikt : Beteiligter → Option Ladungsart
  | .antragsteller | .regierung => some .laden
  | _ => none

/-- **Satz (Fälle, beidseitig):** Parteien laden, Behörden und Gerichte freigestellt; bei den Ländern Regierungen und Parteien, nicht der Antragsteller als solcher; beim verneinenden Konflikt der Antragsteller und die Regierungen, nicht die Partei als solche. -/
theorem ladung_faelle :
    ladungBeiKonfliktZwischenGerichten .partei = some .laden ∧ ladungBeiKonfliktZwischenGerichten .behoerdeOderGericht = some .erscheinenFreigestellt ∧
    ladungBeiKonfliktZwischenGerichten .regierung = none ∧ ladungBeiLaenderkonflikt .regierung = some .laden ∧
    ladungBeiLaenderkonflikt .partei = some .laden ∧ ladungBeiLaenderkonflikt .antragsteller = none ∧
    ladungBeiVerneinendemLaenderkonflikt .antragsteller = some .laden ∧ ladungBeiVerneinendemLaenderkonflikt .regierung = some .laden ∧
    ladungBeiVerneinendemLaenderkonflikt .partei = none := by
  decide

/-! ## § 46: Verneinender Kompetenzkonflikt zwischen Gerichten und Behörden -/

/-- § 46 Abs 1 Satz 1, Z 1 und Z 2 VfGG: ein verneinender Kompetenzkonflikt: in derselben Sache haben ein Gericht und eine Verwaltungsbehörde (Art 138 Abs 1 Z 1 B-VG) oder Gerichte nach Art 138 Abs 1 Z 2 B-VG die Zuständigkeit abgelehnt. Eingänge: die Beteiligten, dieselbe Sache,
    ob jeder die Zuständigkeit ablehnt.
    @key p46/abs1/satz1
    @key p46/abs1/z1
    @key p46/abs1/z2 -/
def verneinendNach46 (a b : Konfliktpartei) (identischeSache aLehntAb bLehntAb : Bool) : Bool :=
  (konfliktZ1 a b || konfliktZ2 a b) && (konfliktart identischeSache (!aLehntAb) (!bLehntAb) == Konfliktart.negativ)

/-- **Satz (Fälle, beidseitig):** Ordentliches Gericht und Behörde, beide lehnen ab, dieselbe Sache: ja; lehnt nur einer ab: nein; nicht dieselbe Sache: nein; zwei Verwaltungsbehörden: nein (Z 1 und Z 2 nennen sie nicht). -/
theorem verneinendNach46_faelle :
    verneinendNach46 .ordentlichesGericht .verwaltungsbehoerde true true true = true ∧
    verneinendNach46 .ordentlichesGericht .verwaltungsbehoerde true true false = false ∧
    verneinendNach46 .ordentlichesGericht .verwaltungsbehoerde false true true = false ∧
    verneinendNach46 .ordentlichesGericht .verwaltungsgericht true true true = true ∧
    verneinendNach46 .verwaltungsbehoerde .verwaltungsbehoerde true true true = false := by
  decide

/-- Wer den Antrag beim verneinenden Konflikt stellt. -/
inductive Antragsteller46 where
  /-- Die beteiligte Partei. -/
  | beteiligtePartei
  /-- Eine Behörde oder ein Gericht. -/
  | behoerdeOderGericht
  deriving DecidableEq, Repr

/-- § 46 Abs 1 Schlussteil VfGG: Der Antrag kann nur von der beteiligten Partei gestellt werden. Behörden und Gerichte sind ausgeschlossen (`nein`).
    @key p46/abs1/s1 -/
def antragsberechtigt46 : Antragsteller46 → Wertung
  | .beteiligtePartei => .ja
  | .behoerdeOderGericht => .nein

/-- **Satz (beide Fälle).** -/
theorem antragsberechtigt46_faelle : antragsberechtigt46 .beteiligtePartei = .ja ∧ antragsberechtigt46 .behoerdeOderGericht = .nein := by decide

/-! ## § 47: Bejahender Kompetenzkonflikt zwischen Ländern und Bund -/

/-- § 47 Abs 1 VfGG: ein bejahender Kompetenzkonflikt zwischen zwei Ländern oder einem Land und dem Bund (Art 138 Abs 1 Z 3 B-VG): jedes beansprucht dasselbe Verfügungs- oder Entscheidungsrecht in derselben Verwaltungsangelegenheit. Eingänge: die Beteiligten, dieselbe Sache, ob jeder
    das Recht beansprucht.
    @key p47/abs1 -/
def bejahendNach47 (a b : Konfliktpartei) (identischeSache aBeansprucht bBeansprucht : Bool) : Bool :=
  konfliktZ3 a b && (konfliktart identischeSache aBeansprucht bBeansprucht == Konfliktart.positiv)

/-- **Satz (Fälle, beidseitig):** Zwei verschiedene Länder, beide beanspruchen: ja; dasselbe Land zweimal: nein; Land und Bund: ja; nur eines beansprucht: nein; Gericht und Behörde: nein (das ist § 42). -/
theorem bejahendNach47_faelle :
    bejahendNach47 (.land 1) (.land 2) true true true = true ∧ bejahendNach47 (.land 1) (.land 1) true true true = false ∧
    bejahendNach47 (.land 1) .bund true true true = true ∧ bejahendNach47 (.land 1) .bund true true false = false ∧
    bejahendNach47 .ordentlichesGericht .verwaltungsbehoerde true true true = false := by
  decide

/-- Wer den Antrag nach § 47 stellt. -/
inductive Antragsteller47 where
  /-- Eine der beteiligten Regierungen. -/
  | beteiligteRegierung
  /-- Jede andere Stelle (die Partei: siehe § 48). -/
  | andere
  deriving DecidableEq, Repr

/-- § 47 Abs 1 VfGG: Jede der beteiligten Regierungen kann den Antrag auf Entscheidung stellen. Andere: der Absatz sagt nichts (`offen`).
    @key p47/abs1 -/
def antragsberechtigt47 : Antragsteller47 → Wertung
  | .beteiligteRegierung => .ja
  | .andere => .offen

/-- **Satz (beide Fälle).** -/
theorem antragsberechtigt47_faelle : antragsberechtigt47 .beteiligteRegierung = .ja ∧ antragsberechtigt47 .andere = .offen := by decide

/-- § 47 Abs 2 VfGG: Der Antrag ist binnen vier Wochen nach Ablauf des Tages zu stellen, an dem die antragstellende Regierung amtlich Kenntnis erlangt hat. Wahr: am Tag `stellung` ist die Frist (Lesart `l`, Kalender `k`) gewahrt. Eine Folge der Versäumung nennt § 47 nicht.
    @key p47/abs2 -/
def antragRechtzeitig47 (l : Fristlesart) (k : Fristkalender) (kenntnis stellung : Tag) : Bool :=
  decide (stellung ≤ wochenfristEnde l k kenntnis 4)

/-- **Satz (Grenzfälle, beidseitig):** Kenntnis am Freitag, 4. 12. 2026: die Frist endet nicht am Freitag, 1. 1. 2027 (Neujahr), sondern am Montag, 4. 1. 2027: am 4. 1. gewahrt, am 5. 1. nicht; am 1. 1. gewahrt. -/
theorem antragRechtzeitig47_grenzen :
    antragRechtzeitig47 hauptlesart (argKalender) (tagNr 2026 12 4) (tagNr 2027 1 4) = true ∧
    antragRechtzeitig47 hauptlesart (argKalender) (tagNr 2026 12 4) (tagNr 2027 1 5) = false ∧
    antragRechtzeitig47 hauptlesart (argKalender) (tagNr 2026 12 4) (tagNr 2027 1 1) = true := by
  decide +kernel

/-- § 47 Abs 3 VfGG: Die antragstellende Regierung hat sofort der beteiligten Regierung den Antrag mitzuteilen. `ja`: Pflicht, wenn der Antrag gestellt ist; sonst `offen`.
    @key p47/abs3 -/
def mitteilungPflichtRegierung (antragGestellt : Bool) : Wertung := if antragGestellt then .ja else .offen

/-- § 47 Abs 4 VfGG: Die Anrufung des Verfassungsgerichtshofes hat die Unterbrechung des bei den Verwaltungsbehörden anhängigen Verfahrens zur Folge. `ja` mit der Anrufung; sonst `offen`.
    @key p47/abs4 -/
def unterbrechungNach47 (angerufen : Bool) : Wertung := if angerufen then .ja else .offen

/-- **Satz (Auslöser verschieden):** In § 42 unterbricht erst das Einlangen der Mitteilung (der Antrag allein nicht), in § 43 die Einleitung, in § 47 die Anrufung. -/
theorem unterbrechung_ausloeser_verschieden :
    unterbrechungNach42 true false = .offen ∧ unterbrechungNach43 true = .ja ∧ unterbrechungNach43 false = .offen ∧
    unterbrechungNach47 true = .ja ∧ unterbrechungNach47 false = .offen ∧
    mitteilungPflichtRegierung true = .ja ∧ mitteilungPflichtRegierung false = .offen := by
  decide

/-! ## § 48: Antrag der Partei -/

/-- Das Ende der ersten Frist des § 48 Satz 2: vier Wochen nach dem Begehren. -/
def ersteFristEnde (l : Fristlesart) (k : Fristkalender) (begehren : Tag) : Tag := wochenfristEnde l k begehren 4

/-- Das Ende der „weiteren vier Wochen“: vier Wochen nach dem Ende der ersten Frist. Die weitere Frist schließt an das Ende der ersten an; ein Ereignis „nach Ablauf des Tages“ gibt es hier nicht. Deshalb wird die Beginn-Lesart `folgetag` nicht ein zweites Mal angewandt, sondern der Endtag der ersten Frist ist der Beginntag (`Beginn.ereignistag`); die Verschiebung der Lesart `l` gilt weiter. -/
def weitereFristEnde (l : Fristlesart) (k : Fristkalender) (begehren : Tag) : Tag :=
  wochenfristEnde { l with beginn := .ereignistag } k (ersteFristEnde l k begehren) 4

/-- Die Konflikte, für die § 48 Satz 1 das Begehren vorsieht (§§ 42, 43 und 47). -/
inductive Konfliktparagraph where
  /-- § 42. -/
  | p42
  /-- § 43. -/
  | p43
  /-- § 47. -/
  | p47
  /-- Ein anderer Konflikt (§ 46, § 50). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 48 Satz 1 VfGG: Die am Verfahren beteiligten Personen sind berechtigt, im Fall eines Kompetenzkonfliktes nach den §§ 42, 43 und 47 an die zur Antragstellung berufene Behörde das Begehren zu richten, den Antrag zu stellen. `ja` für die drei Fälle; sonst `offen`.
    @key p48/t1/satz1 -/
def begehrenBerechtigt : Konfliktparagraph → Wertung
  | .sonstiger => .offen
  | _ => .ja

/-- **Satz (alle Fälle).** -/
theorem begehren_faelle :
    begehrenBerechtigt .p42 = .ja ∧ begehrenBerechtigt .p43 = .ja ∧ begehrenBerechtigt .p47 = .ja ∧ begehrenBerechtigt .sonstiger = .offen := by
  decide

/-- § 48 Satz 2 VfGG: Wird dem Begehren binnen vier Wochen nicht entsprochen, ist die Partei selbst berechtigt, den Antrag binnen weiteren vier Wochen beim Verfassungsgerichtshof zu stellen. Eingänge: Begehren gerichtet, dem Begehren binnen der ersten Frist entsprochen, Tage des Begehrens und der Antragstellung.
    `ja`: Antrag in der weiteren Frist (nach dem Ende der ersten, bis zum Ende der zweiten); `nein`: dem Begehren wurde entsprochen oder die weitere Frist ist abgelaufen; `offen`: ohne Begehren und vor dem Ende der ersten Frist (der Text sagt dazu nichts).
    @key p48/t1/satz2 -/
def parteiAntrag48 (l : Fristlesart) (k : Fristkalender) (begehrenGerichtet entsprochen : Bool) (begehren stellung : Tag) : Wertung :=
  if !begehrenGerichtet then .offen
  else if entsprochen then .nein
  else if weitereFristEnde l k begehren < stellung then .nein
  else if ersteFristEnde l k begehren < stellung then .ja
  else .offen

/-- **Satz (Grenzfälle, beidseitig):** Begehren am Montag, 7. 12. 2026: erste Frist bis Montag, 4. 1. 2027, weitere bis Montag, 1. 2. 2027. Am 4. 1. offen, am 5. 1. ja, am 1. 2. ja, am 2. 2. nein; wurde entsprochen: nein; ohne Begehren: offen. -/
theorem parteiAntrag48_faelle :
    parteiAntrag48 hauptlesart (argKalender) true false (tagNr 2026 12 7) (tagNr 2027 1 4) = .offen ∧
    parteiAntrag48 hauptlesart (argKalender) true false (tagNr 2026 12 7) (tagNr 2027 1 5) = .ja ∧
    parteiAntrag48 hauptlesart (argKalender) true false (tagNr 2026 12 7) (tagNr 2027 2 1) = .ja ∧
    parteiAntrag48 hauptlesart (argKalender) true false (tagNr 2026 12 7) (tagNr 2027 2 2) = .nein ∧
    parteiAntrag48 hauptlesart (argKalender) true true (tagNr 2026 12 7) (tagNr 2027 1 5) = .nein ∧
    parteiAntrag48 hauptlesart (argKalender) false false (tagNr 2026 12 7) (tagNr 2027 1 5) = .offen := by
  decide +kernel

/-- **Satz (die weitere Frist beginnt nach dem verschobenen Ende der ersten):** Begehren am Freitag, 4. 12. 2026: Die erste Frist endet statt am Freitag, 1. 1. 2027 (Neujahr) am Montag, 4. 1. 2027; die weitere Frist endet am Montag, 1. 2. 2027 und nicht am Freitag, 29. 1. 2027 (acht Wochen
    ab dem Begehren). -/
theorem weitereFrist_nach_verschobenem_ende :
    ersteFristEnde hauptlesart (argKalender) (tagNr 2026 12 4) = tagNr 2027 1 4 ∧
    weitereFristEnde hauptlesart (argKalender) (tagNr 2026 12 4) = tagNr 2027 2 1 ∧
    tagNr 2026 12 4 + 56 = tagNr 2027 1 29 := by
  decide +kernel

/-- **Satz (Gegenlesart Folgetag):** Mit `Beginn.folgetag` beginnt nur die erste Frist einen Tag später (Begehren Montag, 7. 12. 2026: erste Frist bis Dienstag, 5. 1. 2027); die weitere Frist schließt an dieses Ende an und endet vier Wochen später, Dienstag, 2. 2. 2027, nicht erst am Mittwoch, 3. 2. 2027. -/
theorem weitereFrist_gegenlesart_folgetag :
    ersteFristEnde ⟨.zpo126, .folgetag⟩ (argKalender) (tagNr 2026 12 7) = tagNr 2027 1 5 ∧
    weitereFristEnde ⟨.zpo126, .folgetag⟩ (argKalender) (tagNr 2026 12 7) = tagNr 2027 2 2 := by
  decide +kernel

/-! ## § 50: Verneinender Kompetenzkonflikt zwischen Ländern und Bund -/

/-- § 50 Abs 1 VfGG: ein verneinender Kompetenzkonflikt zwischen zwei Ländern oder einem Land und dem Bund (Art 138 Abs 1 Z 3 B-VG): beide haben das Verfügungs- oder Entscheidungsrecht in derselben Verwaltungsangelegenheit abgelehnt. Eingänge: die Beteiligten, dieselbe Sache, ob jeder die
    Zuständigkeit ablehnt.
    @key p50/abs1 -/
def verneinendNach50 (a b : Konfliktpartei) (identischeSache aLehntAb bLehntAb : Bool) : Bool :=
  konfliktZ3 a b && (konfliktart identischeSache (!aLehntAb) (!bLehntAb) == Konfliktart.negativ)

/-- **Satz (Fälle, beidseitig):** Zwei verschiedene Länder lehnen ab: ja; Land und Bund: ja; nur eines lehnt ab: nein; dasselbe Land zweimal: nein. -/
theorem verneinendNach50_faelle :
    verneinendNach50 (.land 1) (.land 2) true true true = true ∧ verneinendNach50 (.land 1) .bund true true true = true ∧
    verneinendNach50 (.land 1) (.land 2) true true false = false ∧ verneinendNach50 (.land 1) (.land 1) true true true = false := by
  decide

/-- Wer den Antrag nach § 50 stellt. -/
inductive Antragsteller50 where
  /-- Die abgewiesene Partei. -/
  | abgewiesenePartei
  /-- Jede andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- § 50 Abs 1 VfGG: Die abgewiesene Partei kann den Antrag auf Entscheidung stellen. Andere: der Text sagt nichts (`offen`).
    @key p50/abs1 -/
def antragsberechtigt50 : Antragsteller50 → Wertung
  | .abgewiesenePartei => .ja
  | .andere => .offen

/-- **Satz (beide Fälle).** -/
theorem antragsberechtigt50_faelle : antragsberechtigt50 .abgewiesenePartei = .ja ∧ antragsberechtigt50 .andere = .offen := by decide

end AustrianLawLean.VfGG.KompetenzkonfliktVerfahrenVfGH
