import AustrianLawLean.Grundlagen.Wertung

/-!
# Anklage vor dem Verfassungsgerichtshof, Völkerrecht und Exekution (Art 142, 143, 145, 146 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 142 (`NOR40197304`), Art. 143 (`NOR40045854`), Art. 145 (`NOR12002824`), Art. 146 (`NOR40123317`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: wer die Anklage gegen welches oberste Organ beschließt
(Art 142 Abs 2 lit a bis i als Fallunterscheidung mit den überschneidenden Fällen), die Ausdehnung der Anklage auf ein
weiteres Mitglied der Landesregierung (Abs 3), den Inhalt des verurteilenden Erkenntnisses (Abs 4: Amtsverlust,
zeitlicher Verlust der politischen Rechte, bloße Feststellung bei geringfügigen Rechtsverletzungen) und den Folgeverlust
des Amtes (Abs 4 Satz 2), die Voraussetzungen für die Begnadigung (Abs 5), die Anklage wegen strafbarer Handlungen mit
Amtsbezug und die Alleinzuständigkeit des Gerichtshofes (Art 143), die Völkerrechtsverletzungen (Art 145) und die
Exekution der Erkenntnisse (Art 146). Die Zuständigkeiten des Gerichtshofes im Übrigen stehen in `VfGHZustaendigkeit`,
die Wahlanfechtung in `VfGHWahlen`, die Zusammensetzung in `VfGHOrganisation`. Die Verantwortlichkeit des
Bundespräsidenten (Art 68) und das Quorum seiner Anklage behandelt `Bundespraesident`; das Amt des Präsidenten der
Bildungsdirektion (Art 113 Abs 8) behandelt `Bildungsdirektion`.

Zitate:
* **Art. 142 B-VG:**
  * Art 142 Abs 1: „Der Verfassungsgerichtshof erkennt über die Anklage, mit der die verfassungsmäßige Verantwortlichkeit der obersten Bundes- und Landesorgane für die durch ihre Amtstätigkeit erfolgten schuldhaften Rechtsverletzungen geltend gemacht wird.“
  * Art 142 Abs 2 Satz 1: „Die Anklage kann erhoben werden:“
  * Art 142 Abs 2 lit a: „gegen den Bundespräsidenten wegen Verletzung der Bundesverfassung: durch Beschluss der Bundesversammlung;“
  * Art 142 Abs 2 lit b: „gegen die Mitglieder der Bundesregierung, die ihnen hinsichtlich der Verantwortlichkeit gleichgestellten Organe und die Staatssekretäre wegen Gesetzesverletzung: durch Beschluss des Nationalrates;“
  * Art 142 Abs 2 lit c: „gegen einen österreichischen Vertreter im Rat wegen Gesetzesverletzung in Angelegenheiten, in denen die Gesetzgebung Bundessache wäre: durch Beschluss des Nationalrates, wegen Gesetzesverletzung in Angelegenheiten, in denen die Gesetzgebung Landessache wäre: durch gleichlautende Beschlüsse aller Landtage;“
  * Art 142 Abs 2 lit d: „gegen die Mitglieder einer Landesregierung und die ihnen hinsichtlich der Verantwortlichkeit durch dieses Gesetz oder durch die Landesverfassung gleichgestellten Organe wegen Gesetzesverletzung: durch Beschluss des zuständigen Landtages;“
  * Art 142 Abs 2 lit e: „gegen einen Landeshauptmann, dessen Stellvertreter (Art. 105 Abs. 1) oder ein Mitglied der Landesregierung (Art. 103 Abs. 2 und 3) wegen Gesetzesverletzung sowie wegen Nichtbefolgung der Verordnungen oder sonstigen Anordnungen (Weisungen) des Bundes in Angelegenheiten der mittelbaren Bundesverwaltung, wenn es sich um ein Mitglied der Landesregierung handelt, auch der Weisungen des Landeshauptmannes in diesen Angelegenheiten: durch Beschluss der Bundesregierung;“
  * Art 142 Abs 2 lit f: „gegen Organe der Bundeshauptstadt Wien, soweit sie Aufgaben aus dem Bereich der Bundesvollziehung im eigenen Wirkungsbereich besorgen, wegen Gesetzesverletzung: durch Beschluss der Bundesregierung;“
  * Art 142 Abs 2 lit g: „gegen einen Landeshauptmann wegen Nichtbefolgung einer Weisung gemäß Art. 14 Abs. 8: durch Beschluss der Bundesregierung;“
  * Art 142 Abs 2 lit h: „gegen einen Präsidenten der Bildungsdirektion oder das mit der Ausübung dieser Funktion betraute Mitglied der Landesregierung wegen Gesetzesverletzung sowie wegen Nichtbefolgung der Verordnungen oder sonstigen Anordnungen (Weisungen) des Bundes: durch Beschluss der Bundesregierung; wegen Nichtbefolgung sonstiger Anordnungen (Weisungen) des Landes: durch Beschluss des zuständigen Landtages;“
  * Art 142 Abs 2 lit i: „gegen die Mitglieder einer Landesregierung wegen Gesetzesverletzung sowie wegen Behinderung der Befugnisse gemäß Art. 11 Abs. 7, soweit sie Angelegenheiten des Art. 11 Abs. 1 Z 8 betreffen: durch Beschluss des Nationalrates oder der Bundesregierung.“
  * Art 142 Abs 3: „Wird von der Bundesregierung gemäß Abs. 2 lit. e die Anklage nur gegen einen Landeshauptmann oder dessen Stellvertreter erhoben, und erweist es sich, dass einem nach Art. 103 Abs. 2 mit Angelegenheiten der mittelbaren Bundesverwaltung befassten anderen Mitglied der Landesregierung ein Verschulden im Sinne des Abs. 2 lit. e zur Last fällt, so kann die Bundesregierung jederzeit bis zur Fällung des Erkenntnisses ihre Anklage auch auf dieses Mitglied der Landesregierung ausdehnen.“
  * Art 142 Abs 4 Satz 1: „Das verurteilende Erkenntnis des Verfassungsgerichtshofes hat auf Verlust des Amtes, unter besonders erschwerenden Umständen auch auf zeitlichen Verlust der politischen Rechte, zu lauten; bei geringfügigen Rechtsverletzungen in den in Abs. 2 unter c, e, g und h erwähnten Fällen kann sich der Verfassungsgerichtshof auf die Feststellung beschränken, dass eine Rechtsverletzung vorliegt.“
  * Art 142 Abs 4 Satz 2: „Der Verlust des Amtes des Präsidenten der Bildungsdirektion hat auch den Verlust jenes Amtes zur Folge, mit dem das Amt des Präsidenten gemäß Art. 113 Abs. 8 verbunden ist.“
  * Art 142 Abs 5: „Der Bundespräsident kann von dem ihm nach Art. 65 Abs. 2 lit. c zustehenden Recht nur auf Antrag des Vertretungskörpers oder der Vertretungskörper, von dem oder von denen die Anklage beschlossen worden ist, wenn aber die Bundesregierung die Anklage beschlossen hat, nur auf deren Antrag Gebrauch machen, und zwar in allen Fällen nur mit Zustimmung des Angeklagten.“
* **Art. 143 B-VG:**
  * Art 143 Satz 1: „Die Anklage gegen die in Art. 142 Genannten kann auch wegen strafgerichtlich zu verfolgender Handlungen erhoben werden, die mit der Amtstätigkeit des Anzuklagenden in Verbindung stehen.“
  * Art 143 Satz 2: „In diesem Falle wird der Verfassungsgerichtshof allein zuständig; die bei den ordentlichen Strafgerichten etwa bereits anhängige Untersuchung geht auf ihn über.“
  * Art 143 Satz 3: „Der Verfassungsgerichtshof kann in solchen Fällen neben dem Art. 142 Abs. 4 auch die strafgesetzlichen Bestimmungen anwenden.“
* **Art. 145 B-VG:**
  * Art 145: „Der Verfassungsgerichtshof erkennt über Verletzungen des Völkerrechtes nach den Bestimmungen eines besonderen Bundesgesetzes.“
* **Art. 146 B-VG:**
  * Art 146 Abs 1: „Die Exekution der Erkenntnisse des Verfassungsgerichtshofes nach Art. 126a, Art. 127c Z 1 und Art. 137 wird von den ordentlichen Gerichten durchgeführt.“
  * Art 146 Abs 2 Satz 1: „Die Exekution der übrigen Erkenntnisse des Verfassungsgerichtshofes liegt dem Bundespräsidenten ob.“
  * Art 146 Abs 2 Satz 2: „Sie ist nach dessen Weisungen durch die nach seinem Ermessen hiezu beauftragten Organe des Bundes oder der Länder einschließlich des Bundesheeres durchzuführen.“
  * Art 146 Abs 2 Satz 3: „Der Antrag auf Exekution solcher Erkenntnisse ist vom Verfassungsgerichtshof beim Bundespräsidenten zu stellen.“
  * Art 146 Abs 2 Satz 4: „Die erwähnten Weisungen des Bundespräsidenten bedürfen, wenn es sich um Exekutionen gegen den Bund oder gegen Bundesorgane handelt, keiner Gegenzeichnung nach Art. 67.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer): Art 142 (2 Treffer), Art 143 (2 Treffer, dieselben beiden Rechtssätze), Art 145 und Art 146 (je 0 Treffer; 0 Treffer heißt nur: unter dieser Norm ist im RIS Justiz nichts verzeichnet). VwGH und VfGH nicht abgefragt. Von den zwei verschiedenen Rechtssätzen ist einer übernommen und eingeordnet, einer gelesen und gestrichen (RS0053524: betrifft § 302 StGB und das Kontrollrecht des Nationalrates, nennt weder Art 142 noch Art 143 als Gegenstand).

* Art. 142, OGH **RS0108015** (`ECLI:AT:OGH0002:1997:RS0108015`, 9ObA2300/96t; 1997-05-28): »Die Zuständigkeit der Zivilgerichte für Ersatzansprüche nach dem OrgHG schließt die Geltendmachung von Ersatzansprüchen vor dem Verfassungsgerichthof (Anklage gegen den Landeshauptmann oder dessen Stellvertreter nach den Art 142, 143 B-VG) nicht aus. Der Rechtsweg ist daher in diesen Fällen jedenfalls auch zulässig.« — Einordnung: Eigener Satz: Die Zuständigkeit der Zivilgerichte für Ersatzansprüche nach dem Organhaftpflichtgesetz schließt die Anklage gegen den Landeshauptmann oder dessen Stellvertreter vor dem VfGH nicht aus; der Rechtsweg ist in diesen Fällen jedenfalls auch zulässig; für andere Angeklagte sagt der Rechtssatz nichts (`rechtswegNebenAnklage`). Der Wortlaut der Art 142 und 143 sagt dazu nichts; die Rechtsprechung ergänzt ihn.

## Spannungen

Keine belegten Spannungen: Der einzige gelesene und übernommene Rechtssatz (RS0108015) ergänzt den Wortlaut, ohne ihm zu widersprechen.

## Befunde

**Wortlautfragen, die das Modell offenlässt (nicht entscheidet):**
* **Art 142 Abs 2 lit d und lit i überschneiden sich:** Beide nennen „die Mitglieder einer Landesregierung wegen Gesetzesverletzung“, lit d mit dem Beschluss „des zuständigen Landtages“, lit i mit dem Beschluss „des Nationalrates oder der Bundesregierung“. Ob der Zusatz „soweit sie Angelegenheiten des Art. 11 Abs. 1 Z 8 betreffen“ in lit i auch die Gesetzesverletzung einschränkt oder nur die Behinderung der Befugnisse nach Art 11 Abs 7, sagt der Text nicht. `anklageorgane` liest den Zusatz für beides (Lesart A: bei Angelegenheiten des Art 11 Abs 1 Z 8 stehen Landtag, Nationalrat und Bundesregierung nebeneinander, sonst nur der Landtag); `anklageorganeLesartB` liest ihn nur für die Behinderung (die Gesetzesverletzung eines Mitgliedes der Landesregierung kann dann immer auch Nationalrat oder Bundesregierung anklagen). Die Lesarten gehen bei Landesregierungsmitgliedern außerhalb des Art 11 Abs 1 Z 8 verschieden aus (`lesarten_gehen_auseinander`).
* Ob eine geringfügige Rechtsverletzung nach Abs 4 Satz 1 vorliegt und ob besonders erschwerende Umstände gegeben sind, sind Wertungen (Eingabe, Voreinstellung des Aufrufers `.offen`).
* Der Text sagt, das Erkenntnis hat auf Verlust des Amtes zu lauten und nur in den Fällen c, e, g und h kann der Gerichtshof sich auf die Feststellung beschränken; das Modell folgert daraus, dass die bloße Feststellung in den übrigen Fällen nicht zulässig ist (`nein`). Das ist keine Aussage über sonstige Folgen, die das Gesetz kennt.
* Ob ein Gesetz nach Art 145 vorliegt, das das Verfahren bestimmt, ist Eingabe (`Wertung`); der Artikel verweist nur auf ein besonderes Bundesgesetz.

**Befunde zu den Rechenregeln:**
* **Wer anklagt, ist je Fall bestimmt (`anklage_beispiele`):** Bundesversammlung (Bundespräsident), Nationalrat (Bundesregierung, Vertreter im Rat bei Bundessachen), alle Landtage zugleich (Vertreter im Rat bei Landessachen: gleichlautende Beschlüsse), zuständiger Landtag (Landesregierung, Präsident der Bildungsdirektion bei Landesweisungen), Bundesregierung (Landeshauptmann, Wien, Bildungsdirektion bei Bundesweisungen).
* **Die Ausdehnung der Anklage braucht drei Dinge (`ausdehnung_beispiele`):** die Anklage richtet sich nur gegen den Landeshauptmann oder seinen Stellvertreter, dem anderen Mitglied fällt ein Verschulden zur Last, und das Erkenntnis ist noch nicht gefällt.
* **Nicht jedes Erkenntnis kann sich auf die Feststellung beschränken (`folge_beispiele`):** nur in den Fällen c, e, g und h und nur bei geringfügiger Verletzung; der zeitliche Verlust der politischen Rechte setzt besonders erschwerende Umstände voraus.
* **Die Begnadigung hat Voraussetzungen, keinen Anspruch (`begnadigung_voraussetzungen`):** Antrag des Organs, das die Anklage beschlossen hat, und Zustimmung des Angeklagten; die Voraussetzungen sind notwendig, aus ihnen allein folgt keine Begnadigung (Art 65 Abs 2 lit c).
* **Die Anklage wegen strafbarer Handlungen macht den Gerichtshof allein zuständig (`art143_beispiele`):** und die anhängige Untersuchung geht auf ihn über.
* **Die Exekution hat zwei Wege (`exekution_beispiele`):** ordentliche Gerichte für die Erkenntnisse nach Art 126a, Art 127c Z 1 und Art 137, der Bundespräsident für alle übrigen; nur gegen den Bund oder Bundesorgane entfällt die Gegenzeichnung.

**Annahmen:** (1) Jede Prüfung beantwortet die Frage, ob diese Stelle die Rechtsfolge begründet: `nein` heißt, dass ein Merkmal feststehend fehlt, nicht, dass andere Normen das Ergebnis nicht herbeiführen können. (2) Wer nicht genannt ist (Antragsteller, Organ), ist `offen`. (3) „Mitglied der Landesregierung“ in lit d und i ist ein Mitglied nach Art 103 Abs 2 und 3 nur insoweit, als lit e das ausdrücklich nennt. (4) Der Zeitpunkt „bis zur Fällung des Erkenntnisses“ ist Tatsache (Eingabe, ob schon gefällt).

**Mutationstest** (`tools/mutiere.py`): 80 Mutanten, 79 gültig, 77 getötet, 2 überlebt, 1 ungültig. Überlebt haben die Operandentausche in `anklageWegenStrafbarerHandlung` und `untersuchungGehtUeber` (`Wertung.und` beziehungsweise `&&` sind vertauschbar, gleichwertig). Den Satz `buchstabe_beispiele` bricht kein Werkzeugmutant, weil das Werkzeug an `buchstabe` keinen gültigen Mutanten erzeugt; der eigene Mutant `landeshauptmannGesetz => .f` bricht ihn.

## Nicht modelliert

* @nicht-modelliert art142/abs1: Zuständigkeit des Gerichtshofes für die Anklage ohne Zahl, Frist oder Ausnahme; die Voraussetzungen (wer klagt an) stehen in Abs 2 und sind in `anklageorgane` modelliert, der Begriff schuldhafte Rechtsverletzung (ohne Anführung) ist unbestimmt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 142, 143, 145, 146 B-VG: Anklageorgane je Fall, Folgen des Erkenntnisses, Begnadigung, Strafverfahren und Vollstreckung der Erkenntnisse | `anklageorgane`, `kannAnklagen`, `folgeZulaessig`, `zustaendigArt145`

namespace AustrianLawLean.BVG.VfGHAnklage

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Wer die Anklage beschließt (Art 142 Abs 2) -/

/-- Das Organ, das den Anklagebeschluss fasst. -/
inductive Organ where
  /-- Die Bundesversammlung. -/
  | bundesversammlung
  /-- Der Nationalrat. -/
  | nationalrat
  /-- Alle Landtage mit gleichlautenden Beschlüssen. -/
  | alleLandtage
  /-- Der zuständige Landtag. -/
  | zustaendigerLandtag
  /-- Die Bundesregierung. -/
  | bundesregierung
  deriving DecidableEq, Repr

/-- Die Buchstaben des Art 142 Abs 2. -/
inductive Buchstabe where
  /-- lit a, b, c, d, e, f, g, h, i. -/
  | a | b | c | d | e | f | g | h | i
  deriving DecidableEq, Repr

/-- Der Anklagefall: gegen wen und wofür die Anklage erhoben werden soll (Art 142 Abs 2). -/
inductive Fall where
  /-- lit a: Bundespräsident wegen Verletzung der Bundesverfassung. -/
  | bundespraesidentVerfassung
  /-- lit b: Mitglieder der Bundesregierung, gleichgestellte Organe und Staatssekretäre wegen Gesetzesverletzung. -/
  | bundesregierungGesetz
  /-- lit c: Österreichischer Vertreter im Rat wegen Gesetzesverletzung in Angelegenheiten, in denen die Gesetzgebung
      Bundessache wäre. -/
  | ratVertreterBundessache
  /-- lit c: Österreichischer Vertreter im Rat wegen Gesetzesverletzung in Angelegenheiten, in denen die Gesetzgebung
      Landessache wäre. -/
  | ratVertreterLandessache
  /-- lit d und lit i: Mitglieder einer Landesregierung wegen Gesetzesverletzung; `art11Z8` sagt, ob sie Angelegenheiten
      des Art 11 Abs 1 Z 8 betrifft. -/
  | landesregierungGesetz (art11Z8 : Bool)
  /-- lit e: Landeshauptmann, sein Stellvertreter oder ein Mitglied der Landesregierung wegen Gesetzesverletzung. -/
  | landeshauptmannGesetz
  /-- lit e: dieselben wegen Nichtbefolgung der Weisungen des Bundes in Angelegenheiten der mittelbaren Bundesverwaltung. -/
  | landeshauptmannWeisungBund
  /-- lit e: Ein Mitglied der Landesregierung wegen Nichtbefolgung der Weisungen des Landeshauptmannes in diesen Angelegenheiten. -/
  | landesregierungsmitgliedWeisungLandeshauptmann
  /-- lit f: Organe der Bundeshauptstadt Wien, soweit sie Aufgaben der Bundesvollziehung im eigenen Wirkungsbereich besorgen,
      wegen Gesetzesverletzung. -/
  | wienBundesvollziehungGesetz
  /-- lit g: Landeshauptmann wegen Nichtbefolgung einer Weisung gemäß Art 14 Abs 8. -/
  | landeshauptmannWeisungArt14Abs8
  /-- lit h: Präsident der Bildungsdirektion wegen Gesetzesverletzung oder Nichtbefolgung von Weisungen des Bundes. -/
  | bildungsdirektionGesetzOderBundesweisung
  /-- lit h: Präsident der Bildungsdirektion wegen Nichtbefolgung sonstiger Weisungen des Landes. -/
  | bildungsdirektionLandesweisung
  /-- lit i: Mitglieder einer Landesregierung wegen Behinderung der Befugnisse gemäß Art 11 Abs 7, soweit sie
      Angelegenheiten des Art 11 Abs 1 Z 8 betreffen. -/
  | landesregierungBehinderungArt11Abs7
  deriving DecidableEq, Repr

/-- Der Buchstabe des Art 142 Abs 2, der den Fall nennt (bei der Überschneidung von lit d und lit i der erste). -/
def buchstabe : Fall → Buchstabe
  | .bundespraesidentVerfassung => .a
  | .bundesregierungGesetz => .b
  | .ratVertreterBundessache => .c
  | .ratVertreterLandessache => .c
  | .landesregierungGesetz _ => .d
  | .landeshauptmannGesetz => .e
  | .landeshauptmannWeisungBund => .e
  | .landesregierungsmitgliedWeisungLandeshauptmann => .e
  | .wienBundesvollziehungGesetz => .f
  | .landeshauptmannWeisungArt14Abs8 => .g
  | .bildungsdirektionGesetzOderBundesweisung => .h
  | .bildungsdirektionLandesweisung => .h
  | .landesregierungBehinderungArt11Abs7 => .i

/-- Jeder Fall trägt den Buchstaben, den Abs 2 ihm gibt; die beiden Landesregierungsfälle nach lit d tragen denselben. -/
theorem buchstabe_beispiele :
    buchstabe .bundespraesidentVerfassung = .a ∧ buchstabe .bundesregierungGesetz = .b ∧
    buchstabe .ratVertreterBundessache = .c ∧ buchstabe .ratVertreterLandessache = .c ∧
    buchstabe (.landesregierungGesetz true) = .d ∧ buchstabe (.landesregierungGesetz false) = .d ∧
    buchstabe .landeshauptmannGesetz = .e ∧ buchstabe .landeshauptmannWeisungBund = .e ∧
    buchstabe .landesregierungsmitgliedWeisungLandeshauptmann = .e ∧ buchstabe .wienBundesvollziehungGesetz = .f ∧
    buchstabe .landeshauptmannWeisungArt14Abs8 = .g ∧ buchstabe .bildungsdirektionGesetzOderBundesweisung = .h ∧
    buchstabe .bildungsdirektionLandesweisung = .h ∧ buchstabe .landesregierungBehinderungArt11Abs7 = .i := by
  decide

/-- Art 142 Abs 2 Satz 1 und lit a bis i: Die Organe, die die Anklage beschließen können (Lesart A der Überschneidung von
    lit d und lit i: der Zusatz „soweit sie Angelegenheiten des Art. 11 Abs. 1 Z 8 betreffen“ gilt für beide Teile).
    Ein Fall hat ein Organ (lit a bis h) oder, bei den Landesregierungsmitgliedern in Angelegenheiten des Art 11 Abs 1 Z 8,
    nebeneinander Landtag, Nationalrat und Bundesregierung (lit d und i); lit i nennt Nationalrat oder Bundesregierung.
    @key art142/abs2/satz1
    @key art142/abs2/lita
    @key art142/abs2/litb
    @key art142/abs2/litc
    @key art142/abs2/litd
    @key art142/abs2/lite
    @key art142/abs2/litf
    @key art142/abs2/litg
    @key art142/abs2/lith
    @key art142/abs2/liti -/
def anklageorgane : Fall → List Organ
  | .bundespraesidentVerfassung => [.bundesversammlung]
  | .bundesregierungGesetz => [.nationalrat]
  | .ratVertreterBundessache => [.nationalrat]
  | .ratVertreterLandessache => [.alleLandtage]
  | .landesregierungGesetz z8 => if z8 then [.zustaendigerLandtag, .nationalrat, .bundesregierung] else [.zustaendigerLandtag]
  | .landeshauptmannGesetz => [.bundesregierung]
  | .landeshauptmannWeisungBund => [.bundesregierung]
  | .landesregierungsmitgliedWeisungLandeshauptmann => [.bundesregierung]
  | .wienBundesvollziehungGesetz => [.bundesregierung]
  | .landeshauptmannWeisungArt14Abs8 => [.bundesregierung]
  | .bildungsdirektionGesetzOderBundesweisung => [.bundesregierung]
  | .bildungsdirektionLandesweisung => [.zustaendigerLandtag]
  | .landesregierungBehinderungArt11Abs7 => [.nationalrat, .bundesregierung]

/-- Lesart B der Überschneidung von lit d und lit i: Der Zusatz „soweit sie Angelegenheiten des Art. 11 Abs. 1 Z 8
    betreffen“ gilt nur für die Behinderung der Befugnisse; die Gesetzesverletzung eines Mitgliedes der Landesregierung
    kann dann stets auch der Nationalrat oder die Bundesregierung anklagen.
    @key art142/abs2/litd
    @key art142/abs2/liti -/
def anklageorganeLesartB : Fall → List Organ
  | .landesregierungGesetz _ => [.zustaendigerLandtag, .nationalrat, .bundesregierung]
  | f => anklageorgane f

/-- Kann das Organ in diesem Fall die Anklage beschließen? -/
def kannAnklagen (f : Fall) (o : Organ) : Bool := (anklageorgane f).contains o

/-- Alle Fälle mit je einem Organ, die überschneidenden Fälle beidseitig und ein Organ, das für den Fall nicht beschlussberechtigt ist (Abs 2 zählt die Organe je Fall auf). -/
theorem anklage_beispiele :
    kannAnklagen .bundespraesidentVerfassung .bundesversammlung = true ∧
    kannAnklagen .bundespraesidentVerfassung .nationalrat = false ∧
    kannAnklagen .bundesregierungGesetz .nationalrat = true ∧
    kannAnklagen .ratVertreterBundessache .nationalrat = true ∧
    kannAnklagen .ratVertreterLandessache .alleLandtage = true ∧
    kannAnklagen .ratVertreterLandessache .nationalrat = false ∧
    kannAnklagen (.landesregierungGesetz false) .zustaendigerLandtag = true ∧
    kannAnklagen (.landesregierungGesetz false) .nationalrat = false ∧
    kannAnklagen (.landesregierungGesetz true) .nationalrat = true ∧
    kannAnklagen (.landesregierungGesetz true) .bundesregierung = true ∧
    kannAnklagen .landeshauptmannGesetz .bundesregierung = true ∧
    kannAnklagen .landeshauptmannWeisungBund .bundesregierung = true ∧
    kannAnklagen .landesregierungsmitgliedWeisungLandeshauptmann .bundesregierung = true ∧
    kannAnklagen .wienBundesvollziehungGesetz .bundesregierung = true ∧
    kannAnklagen .landeshauptmannWeisungArt14Abs8 .bundesregierung = true ∧
    kannAnklagen .bildungsdirektionGesetzOderBundesweisung .bundesregierung = true ∧
    kannAnklagen .bildungsdirektionLandesweisung .zustaendigerLandtag = true ∧
    kannAnklagen .bildungsdirektionLandesweisung .bundesregierung = false ∧
    kannAnklagen .landesregierungBehinderungArt11Abs7 .nationalrat = true ∧
    kannAnklagen .landesregierungBehinderungArt11Abs7 .bundesregierung = true ∧
    kannAnklagen .landesregierungBehinderungArt11Abs7 .zustaendigerLandtag = false := by
  decide

/-- Die beiden Lesarten gehen bei einem Landesregierungsmitglied außerhalb des Art 11 Abs 1 Z 8 verschieden aus und stimmen
    sonst überein. -/
theorem lesarten_gehen_auseinander :
    anklageorgane (.landesregierungGesetz false) ≠ anklageorganeLesartB (.landesregierungGesetz false) ∧
    anklageorgane (.landesregierungGesetz true) = anklageorganeLesartB (.landesregierungGesetz true) ∧
    anklageorgane .landeshauptmannGesetz = anklageorganeLesartB .landeshauptmannGesetz ∧
    anklageorgane .landesregierungBehinderungArt11Abs7 = anklageorganeLesartB .landesregierungBehinderungArt11Abs7 := by
  decide

/-! ## Ausdehnung, Erkenntnis und Begnadigung (Art 142 Abs 3 bis 5) -/

/-- Art 142 Abs 3: Wird von der Bundesregierung gemäß Abs 2 lit e die Anklage nur gegen einen Landeshauptmann oder dessen
    Stellvertreter erhoben und erweist es sich, dass einem anderen nach Art 103 Abs 2 mit Angelegenheiten der mittelbaren
    Bundesverwaltung befassten Mitglied der Landesregierung ein Verschulden zur Last fällt, kann die Bundesregierung ihre
    Anklage jederzeit bis zur Fällung des Erkenntnisses auf dieses Mitglied ausdehnen. Alle vier Voraussetzungen (Anklage nur gegen den Landeshauptmann oder Stellvertreter, Verschulden des
    anderen Mitgliedes, Befassung nach Art 103 Abs 2, Erkenntnis noch nicht gefällt); ein feststehend fehlendes macht das
    Ergebnis `nein`.
    @key art142/abs3 -/
def ausdehnungMoeglich (anklageNurGegenLandeshauptmannOderStellvertreter : Bool) (verschuldenDesAnderenMitgliedes befasstNachArt103Abs2 : Wertung)
    (erkenntnisGefaellt : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool anklageNurGegenLandeshauptmannOderStellvertreter)
    (Wertung.und verschuldenDesAnderenMitgliedes
      (Wertung.und befasstNachArt103Abs2 (Wertung.ofBool (!erkenntnisGefaellt))))

/-- Jede Voraussetzung einzeln fehlend; Verschulden und Befassung nach Art 103 Abs 2 je offen. -/
theorem ausdehnung_beispiele :
    ausdehnungMoeglich true .ja .ja false = .ja ∧ ausdehnungMoeglich false .ja .ja false = .nein ∧
    ausdehnungMoeglich true .nein .ja false = .nein ∧ ausdehnungMoeglich true .ja .nein false = .nein ∧
    ausdehnungMoeglich true .ja .ja true = .nein ∧
    ausdehnungMoeglich true .offen .ja false = .offen ∧ ausdehnungMoeglich true .ja .offen false = .offen ∧
    ausdehnungMoeglich true .offen .ja true = .nein ∧ ausdehnungMoeglich true .ja .nein true = .nein := by
  decide

/-- Der Inhalt des Erkenntnisses (Abs 4 Satz 1). -/
inductive Erkenntnisfolge where
  /-- Verlust des Amtes. -/
  | amtsverlust
  /-- Verlust des Amtes und zeitlicher Verlust der politischen Rechte. -/
  | amtsverlustUndPolitischeRechte
  /-- Bloße Feststellung, dass eine Rechtsverletzung vorliegt. -/
  | nurFeststellung
  deriving DecidableEq, Repr

/-- Die Fälle des Abs 2 lit c, e, g und h, in denen sich der VfGH bei geringfügigen Rechtsverletzungen auf die Feststellung
    beschränken kann. -/
def feststellungsfaehig : Buchstabe → Bool
  | .c => true
  | .e => true
  | .g => true
  | .h => true
  | _ => false

/-- Art 142 Abs 4 Satz 1: Das verurteilende Erkenntnis hat auf Verlust des Amtes zu lauten (`ja`), unter besonders
    erschwerenden Umständen auch auf zeitlichen Verlust der politischen Rechte (so bestimmt wie die Umstände), bei
    geringfügigen Rechtsverletzungen in den Fällen c, e, g und h kann sich der VfGH auf die Feststellung beschränken (so
    bestimmt wie die Geringfügigkeit; in den übrigen Fällen `nein`, weil das Erkenntnis auf Amtsverlust zu lauten hat).
    @key art142/abs4/satz1 -/
def folgeZulaessig (lit : Buchstabe) (folge : Erkenntnisfolge) (besondersErschwerend geringfuegig : Wertung) : Wertung :=
  match folge with
  | .amtsverlust => .ja
  | .amtsverlustUndPolitischeRechte => besondersErschwerend
  | .nurFeststellung => Wertung.und (Wertung.ofBool (feststellungsfaehig lit)) geringfuegig

/-- Alle Folgen: Amtsverlust immer, politische Rechte nur bei erschwerenden Umständen, Feststellung nur in c, e, g und h und
    nur bei Geringfügigkeit. -/
theorem folge_beispiele :
    folgeZulaessig .a .amtsverlust .nein .nein = .ja ∧
    folgeZulaessig .a .amtsverlustUndPolitischeRechte .ja .nein = .ja ∧
    folgeZulaessig .a .amtsverlustUndPolitischeRechte .nein .nein = .nein ∧
    folgeZulaessig .a .amtsverlustUndPolitischeRechte .offen .nein = .offen ∧
    folgeZulaessig .c .nurFeststellung .nein .ja = .ja ∧ folgeZulaessig .e .nurFeststellung .nein .ja = .ja ∧
    folgeZulaessig .g .nurFeststellung .nein .ja = .ja ∧ folgeZulaessig .h .nurFeststellung .nein .ja = .ja ∧
    folgeZulaessig .c .nurFeststellung .nein .nein = .nein ∧ folgeZulaessig .c .nurFeststellung .nein .offen = .offen ∧
    folgeZulaessig .a .nurFeststellung .nein .ja = .nein ∧ folgeZulaessig .b .nurFeststellung .nein .ja = .nein ∧
    folgeZulaessig .d .nurFeststellung .nein .ja = .nein ∧ folgeZulaessig .f .nurFeststellung .nein .ja = .nein ∧
    folgeZulaessig .i .nurFeststellung .nein .ja = .nein := by
  decide

/-- Art 142 Abs 4 Satz 2: Der Verlust des Amtes des Präsidenten der Bildungsdirektion hat auch den Verlust jenes Amtes zur
    Folge, mit dem das Amt des Präsidenten gemäß Art 113 Abs 8 verbunden ist (nach Art 113 Abs 8 Satz 1 der Landeshauptmann,
    wenn ein Landesgesetz es so vorsieht, siehe `Bildungsdirektion`). Nur wenn beide Ämter verbunden sind und das
    Präsidentenamt verloren ist.
    @key art142/abs4/satz2 -/
def verlustDesVerbundenenAmtes (amtDesPraesidentenVerloren amtVerbunden : Bool) : Bool :=
  amtDesPraesidentenVerloren && amtVerbunden

/-- Alle vier Eingaben. -/
theorem verbundenes_amt_beispiele :
    verlustDesVerbundenenAmtes true true = true ∧ verlustDesVerbundenenAmtes true false = false ∧
    verlustDesVerbundenenAmtes false true = false ∧ verlustDesVerbundenenAmtes false false = false := by
  decide

/-- Art 142 Abs 5: Der Bundespräsident kann von dem Recht nach Art 65 Abs 2 lit c nur auf Antrag des Vertretungskörpers oder
    der Vertretungskörper, von dem oder von denen die Anklage beschlossen worden ist, wenn aber die Bundesregierung die
    Anklage beschlossen hat, nur auf deren Antrag, und in allen Fällen nur mit Zustimmung des Angeklagten Gebrauch machen.
    Das sind notwendige Voraussetzungen: Sind sie erfüllt, folgt daraus keine Begnadigung (`true` heißt nur: dieses Hindernis
    besteht nicht).
    @key art142/abs5 -/
def begnadigungVoraussetzungenErfuellt (anklageOrgan antragOrgan : Organ) (zustimmungDesAngeklagten : Bool) : Bool :=
  antragOrgan == anklageOrgan && zustimmungDesAngeklagten

/-- Antrag des anklagenden Organs und Zustimmung nötig; ein anderes Organ oder fehlende Zustimmung genügt nicht; auch die
    Bundesregierung als anklagendes Organ braucht ihren eigenen Antrag. -/
theorem begnadigung_voraussetzungen :
    begnadigungVoraussetzungenErfuellt .bundesversammlung .bundesversammlung true = true ∧
    begnadigungVoraussetzungenErfuellt .bundesversammlung .nationalrat true = false ∧
    begnadigungVoraussetzungenErfuellt .bundesversammlung .bundesversammlung false = false ∧
    begnadigungVoraussetzungenErfuellt .bundesregierung .bundesregierung true = true ∧
    begnadigungVoraussetzungenErfuellt .bundesregierung .nationalrat true = false ∧
    begnadigungVoraussetzungenErfuellt .alleLandtage .alleLandtage true = true ∧
    begnadigungVoraussetzungenErfuellt .zustaendigerLandtag .bundesregierung true = false := by
  decide

/-- RS0108015: Neben der Anklage gegen den Landeshauptmann oder dessen Stellvertreter nach Art 142, 143 ist der Rechtsweg
    für Ersatzansprüche nach dem Organhaftpflichtgesetz in diesen Fällen jedenfalls zulässig. Für andere Anklagen (andere
    Organe) und andere Ansprüche sagt der Rechtssatz nichts (`offen`).
    -/
def rechtswegNebenAnklage (anklageGegenLandeshauptmannOderStellvertreter ersatzanspruchNachOrganhaftpflichtgesetz : Bool) :
    Wertung :=
  if anklageGegenLandeshauptmannOderStellvertreter && ersatzanspruchNachOrganhaftpflichtgesetz then .ja else .offen

/-- Beide Seiten, jede Voraussetzung einzeln fehlend. -/
theorem rechtsweg_beispiele :
    rechtswegNebenAnklage true true = .ja ∧ rechtswegNebenAnklage true false = .offen ∧
    rechtswegNebenAnklage false true = .offen ∧ rechtswegNebenAnklage false false = .offen := by
  decide

/-! ## Anklage wegen strafbarer Handlungen (Art 143) -/

/-- Art 143 Satz 1: Die Anklage gegen die in Art 142 Genannten kann auch wegen strafgerichtlich zu verfolgender Handlungen
    erhoben werden, die mit der Amtstätigkeit des Anzuklagenden in Verbindung stehen. Beide Merkmale; ein feststehend
    fehlendes macht das Ergebnis `nein` (die Anklage nach Art 143 Satz 1 ist dann nicht gedeckt).
    @key art143/t1/satz1 -/
def anklageWegenStrafbarerHandlung (genanntInArt142 : Bool) (verbindungMitAmtstaetigkeit : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool genanntInArt142) verbindungMitAmtstaetigkeit

/-- Satz 2: In diesem Falle wird der VfGH allein zuständig. Nur wenn die Anklage nach Satz 1 erhoben ist; sonst regelt
    Satz 2 nichts (`nein`).
    @key art143/t1/satz2 -/
def vfghAlleinZustaendig (anklageNachSatz1Erhoben : Bool) : Wertung := Wertung.ofBool anklageNachSatz1Erhoben

/-- Satz 2: Die bei den ordentlichen Strafgerichten bereits anhängige Untersuchung geht auf den VfGH über. Nur wenn die
    Anklage nach Satz 1 erhoben ist und eine Untersuchung anhängig war.
    @key art143/t1/satz2 -/
def untersuchungGehtUeber (anklageNachSatz1Erhoben untersuchungBeiStrafgerichtAnhaengig : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool anklageNachSatz1Erhoben) (Wertung.ofBool untersuchungBeiStrafgerichtAnhaengig)

/-- Satz 3: In solchen Fällen kann der VfGH neben Art 142 Abs 4 auch die strafgesetzlichen Bestimmungen anwenden.
    @key art143/t1/satz3 -/
def strafbestimmungenAnwendbar (anklageNachSatz1Erhoben : Bool) : Wertung := Wertung.ofBool anklageNachSatz1Erhoben

/-- Alle Ausgänge der drei Sätze. -/
theorem art143_beispiele :
    anklageWegenStrafbarerHandlung true .ja = .ja ∧ anklageWegenStrafbarerHandlung true .nein = .nein ∧
    anklageWegenStrafbarerHandlung true .offen = .offen ∧ anklageWegenStrafbarerHandlung false .offen = .nein ∧
    vfghAlleinZustaendig true = .ja ∧ vfghAlleinZustaendig false = .nein ∧
    untersuchungGehtUeber true true = .ja ∧ untersuchungGehtUeber true false = .nein ∧
    untersuchungGehtUeber false true = .nein ∧
    strafbestimmungenAnwendbar true = .ja ∧ strafbestimmungenAnwendbar false = .nein := by
  decide

/-! ## Völkerrechtsverletzungen (Art 145) -/

/-- Art 145: Der VfGH erkennt über Verletzungen des Völkerrechtes nach den Bestimmungen eines besonderen Bundesgesetzes.
    Ohne Völkerrechtsverletzung ist der Gegenstand verfehlt (`nein`); ob das besondere Bundesgesetz vorliegt, ist Wertung:
    ohne feststehendes Gesetz sagt der Artikel nichts über die Zuständigkeit (`offen`).
    @key art145/t1 -/
def zustaendigArt145 (besonderesBundesgesetz : Wertung) (verletzungDesVoelkerrechts : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool verletzungDesVoelkerrechts)
    (match besonderesBundesgesetz with
      | .ja => .ja
      | _ => .offen)

/-- Alle Ausgänge. -/
theorem art145_beispiele :
    zustaendigArt145 .ja true = .ja ∧ zustaendigArt145 .nein true = .offen ∧ zustaendigArt145 .offen true = .offen ∧
    zustaendigArt145 .ja false = .nein ∧ zustaendigArt145 .offen false = .nein := by
  decide

/-! ## Exekution der Erkenntnisse (Art 146) -/

/-- Die Art des Erkenntnisses für die Exekution (Art 146 Abs 1 und 2). -/
inductive ErkenntnisArt where
  /-- Erkenntnis nach Art 126a (Rechnungshof, Meinungsverschiedenheiten). -/
  | art126a
  /-- Erkenntnis nach Art 127c Z 1 (Rechnungshof, Länder). -/
  | art127cZ1
  /-- Erkenntnis nach Art 137 (vermögensrechtliche Ansprüche). -/
  | art137
  /-- Alle übrigen Erkenntnisse. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Wer die Exekution durchführt. -/
inductive Exekutor where
  /-- Die ordentlichen Gerichte (Abs 1). -/
  | ordentlicheGerichte
  /-- Der Bundespräsident (Abs 2 Satz 1). -/
  | bundespraesident
  deriving DecidableEq, Repr

/-- Art 146 Abs 1 und Abs 2 Satz 1: Die Exekution der Erkenntnisse nach Art 126a, Art 127c Z 1 und Art 137 wird von den
    ordentlichen Gerichten durchgeführt, die der übrigen liegt dem Bundespräsidenten ob.
    @key art146/abs1
    @key art146/abs2/satz1 -/
def exekutionDurch : ErkenntnisArt → Exekutor
  | .art126a => .ordentlicheGerichte
  | .art127cZ1 => .ordentlicheGerichte
  | .art137 => .ordentlicheGerichte
  | .uebrige => .bundespraesident

/-- Die Organe, die der Bundespräsident beauftragen kann (Abs 2 Satz 2). -/
inductive Exekutionsorgan where
  /-- Ein Organ des Bundes. -/
  | bundesorgan
  /-- Ein Organ eines Landes. -/
  | landesorgan
  /-- Das Bundesheer. -/
  | bundesheer
  /-- Ein anderes Organ. -/
  | anderes
  deriving DecidableEq, Repr

/-- Art 146 Abs 2 Satz 2: Die Exekution ist nach den Weisungen des Bundespräsidenten durch die nach seinem Ermessen
    beauftragten Organe des Bundes oder der Länder einschließlich des Bundesheeres durchzuführen. Andere Organe nennt der Satz
    nicht (`offen`).
    @key art146/abs2/satz2 -/
def beauftragbar : Exekutionsorgan → Wertung
  | .bundesorgan => .ja
  | .landesorgan => .ja
  | .bundesheer => .ja
  | .anderes => .offen

/-- Wer den Antrag auf Exekution stellt (Abs 2 Satz 3). -/
inductive Antragsteller where
  /-- Der Verfassungsgerichtshof. -/
  | verfassungsgerichtshof
  /-- Eine Partei des Verfahrens. -/
  | partei
  deriving DecidableEq, Repr

/-- Art 146 Abs 2 Satz 3: Der Antrag auf Exekution ist vom VfGH beim Bundespräsidenten zu stellen. Für eine Partei sagt der
    Satz nichts (`offen`).
    @key art146/abs2/satz3 -/
def antragBeimBundespraesident : Antragsteller → Wertung
  | .verfassungsgerichtshof => .ja
  | .partei => .offen

/-- Art 146 Abs 2 Satz 4: Die Weisungen des Bundespräsidenten bedürfen, wenn es sich um Exekutionen gegen den Bund oder gegen
    Bundesorgane handelt, keiner Gegenzeichnung nach Art 67 (`nein`). Für andere Exekutionen (gegen ein Land) sagt der Satz
    nichts (`offen`; die allgemeine Regel des Art 67 steht in `Bundespraesident`).
    @key art146/abs2/satz4 -/
def gegenzeichnungErforderlich (exekutionGegenBundOderBundesorgane : Bool) : Wertung :=
  if exekutionGegenBundOderBundesorgane then .nein else .offen

/-- Beide Wege der Exekution, jedes Organ, beide Antragsteller und beide Seiten der Gegenzeichnung. -/
theorem exekution_beispiele :
    exekutionDurch .art126a = .ordentlicheGerichte ∧ exekutionDurch .art127cZ1 = .ordentlicheGerichte ∧
    exekutionDurch .art137 = .ordentlicheGerichte ∧ exekutionDurch .uebrige = .bundespraesident ∧
    beauftragbar .bundesorgan = .ja ∧ beauftragbar .landesorgan = .ja ∧ beauftragbar .bundesheer = .ja ∧
    beauftragbar .anderes = .offen ∧
    antragBeimBundespraesident .verfassungsgerichtshof = .ja ∧ antragBeimBundespraesident .partei = .offen ∧
    gegenzeichnungErforderlich true = .nein ∧ gegenzeichnungErforderlich false = .offen := by
  decide

end AustrianLawLean.BVG.VfGHAnklage
