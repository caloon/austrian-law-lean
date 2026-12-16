import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinschaft: Quellen, Beweis des Anteils, Bindung zur Fortsetzung und Anordnung eines Dritten (§§ 826, 827, 831, 832 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 826 (`NOR40165221`), § 827 (`NOR12018551`), § 831 (`NOR12018554`), § 832 (`NOR12018555`). Die Entstehung der Gemeinschaft (§ 825), die Verwaltung und Benützung (§§ 828, 833 bis 836) und die Aufhebung der Gemeinschaft (§ 830) stehen in `ABGB.Miteigentum`, die Verwaltung durch einen Verwalter und die Nutzungen (§§ 837 bis 840) im Modul `GemeinschaftVerwalterNutzungen` desselben Pakets (nur im Text erwähnt, kein `import`). Die Gesellschaft bürgerlichen Rechts (27. Hauptstück, §§ 1175 ff) steht in `ABGB.Gesellschaft` und den Modulen `ABGB.GesbRBeteiligung` bis `ABGB.GesbRVermoegen`.

Zitate:
* **§ 826 ABGB:** „Nach Verschiedenheit der Quellen, aus denen eine Gemeinschaft entspringt, erhalten auch die Rechte und Pflichten der Theilhaber ihre nähere Bestimmung. Für eine bloße Miteigentumsgemeinschaft gelten die Bestimmungen des siebenundzwanzigsten Hauptstücks nur dann, wenn die Miteigentümer ausdrücklich vereinbaren, als Gesellschafter einer Gesellschaft bürgerlichen Rechts zusammenwirken zu wollen.“
* **§ 827 ABGB:** „Wer einen Antheil an einer gemeinschaftlichen Sache anspricht, der muß sein Recht, wenn es von den übrigen Theilnehmern widersprochen wird, beweisen.“
* **§ 831 ABGB:** „Hat sich ein Theilhaber zur Fortsetzung der Gemeinschaft verbunden, so kann er zwar vor Verlauf der Zeit nicht austreten; allein diese Verbindlichkeit wird, wie andere Verbindlichkeiten, aufgehoben, und erstreckt sich nicht auf die Erben, wenn diese nicht selbst dazu eingewilliget haben.“
* **§ 832 ABGB:** „Auch die Anordnung eines Dritten, wodurch eine Sache zur Gemeinschaft bestimmt wird, muß zwar von den ersten Theilhabern, nicht auch von ihren Erben befolgt werden. Eine Verbindlichkeit zu einer immerwährenden Gemeinschaft kann nicht bestehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 826 (3 Treffer, alle gelesen), § 827 (0 Treffer), § 831 (43 Treffer, die ersten zehn gelesen, **33 nicht gelesen**), § 832 (3 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (nur Aussagen, die in ihnen stehen):
* **§ 826, OGH RS0013182** (`ECLI:AT:OGH0002:1986:RS0013182`, 1 Ob 35/86; 17. 11. 1986): »Liegen keine Vereinbarungen zwischen den Teilhabern der Gemeinschaft vor, ist der Entstehungsgrund der Gemeinschaft für ihre innere Ordnung maßgebend.« Die beiden anderen Rechtssätze (RS0010995 zu Fischereirechten, RS0013183 zum Begriff „Teilhaber“ in einer Wettbewerbsausschreibung) sind nicht verwertet.
* **§ 831, OGH RS0013344** (`ECLI:AT:OGH0002:1967:RS0013344`, 6 Ob 115/67 u. a.; zuletzt 5 Ob 25/25z, 23. 9. 2025): »Die Teilhaber einer Gemeinschaft können verbindlich eine Vereinbarung der Fortsetzung der Gemeinschaft eingehen. Diese Regelung der Ausübung der Gemeinschaft stellt einen obligatorischen Vertrag dar.« **RS0013376** (`ECLI:AT:OGH0002:1979:RS0013376`, 6 Ob 765/78 u. a.; zuletzt 5 Ob 69/25w, 3. 6. 2025): »Auch eine rechtsgeschäftlich eingegangene Bindung zur Gemeinschaft ist aus wichtigen Gründen vorzeitig ( also vor Zweckerfüllung ) auflösbar.« **RS0098749** (`ECLI:AT:OGH0002:1996:RS0098749`, 4 Ob 2086/96k u. a.; 23. 9. 2025): »Die Vereinbarung zur Fortsetzung der Gemeinschaft kann wie jedes andere Dauerschuldverhältnis aus wichtigen Gründen vorzeitig aufgelöst werden, insbesondere wenn ihre weitere Erfüllung unmöglich oder unzumutbar wird.« **RS0013369** (`ECLI:AT:OGH0002:1979:RS0013369`, 6 Ob 765/78 u. a.; 19. 7. 2022): »Ein auf Auseinandersetzung drängender Teilhaber, der durch Sachwidmung oder sonstige Vereinbarung zur Aufrechterhaltung der Gemeinschaft verbunden erscheint, muss konkrete Umstände behaupten und beweisen, aus denen die Bindung zur Fortsetzung der Gemeinschaft entfallen sei.« **RS0013370** (`ECLI:AT:OGH0002:1979:RS0013370`): »Eine rechtsgeschäftliche Beschränkung des Auseinandersetzungsanspruches braucht unter den Teilhabern nicht ausdrücklich vereinbart zu sein, sie kann auch in einer einvernehmlichen Sachwidmung liegen.« **RS0015656** (`ECLI:AT:OGH0002:1953:RS0015656`, 2 Ob 999/52 u. a.; 28. 8. 2018): Das Vorkaufsrecht eines Hälfteeigentümers stehe der Aufhebung durch gerichtliche Feilbietung nicht entgegen, »weil die Vereinbarung des Vorkaufsrechtes unter den Teilhabern einer Eigentumsgemeinschaft im Zweifel nicht dahin verstanden werden kann, daß dadurch der Anspruch der Teilhaber auf Aufhebung der Gemeinschaft ausgeschlossen werden soll.« **RS0010746** (`ECLI:AT:OGH0002:1977:RS0010746`): Ein Veräußerungsverbot zugunsten eines anderen Miteigentümers stelle (nach den Umständen des Falles) einen Verzicht auf den »unbedingten« Teilungsanspruch dar; Teilung dann nur aus wichtigen Gründen bei Interessenabwägung (nicht modelliert). Die Rechtssätze zur Wohnungseigentumsbegründung als Naturalteilung (RS0106351, RS0101774, RS0101771) sind nicht modelliert.
* **§ 832, OGH RS0013355** (`ECLI:AT:OGH0002:1984:RS0013355`, 7 Ob 545/84 u. a.; 23. 4. 1997): »Im Fall des § 832 ABGB muß ein dazu befugter Dritter die gesamte Sache zu Gemeinschaft bestimmt haben.« **RS0013377** (`ECLI:AT:OGH0002:1987:RS0013377`, 4 Ob 551/87; 29. 9. 1987): »In § 832 ABGB ist die Frage abschließend geregelt, ob der Miteigentümer einer Sache die Erben wirksam verpflichten kann, die Gemeinschaft in Ansehung dieser Sache niemals aufzuheben. Da ihm dieses Recht nicht zusteht, ist eine darauf gerichtete Auflage, die als auflösende Bedingung anzusehen ist ( § 709 ABGB ), als nicht beigesetzt anzusehen ( § 698 letzter Satz ABGB ).« **RS0012561** (`ECLI:AT:OGH0002:1978:RS0012561`): »Die Belastung des Anteils eines mit der Aufhebungsklage belangten Miteigentümers durch eine fideikommissarische Substitution oder ein Besitznachfolgerecht bildet kein Teilungshindernis.«

## Spannungen

### Die Anordnung eines Dritten nach § 832 setzt nach der Rechtsprechung einen befugten Dritten und die Bestimmung der ganzen Sache voraus
**Art:** Ergänzung

**Wortlaut:** § 832 Satz 1 ABGB: „Auch die Anordnung eines Dritten, wodurch eine Sache zur Gemeinschaft bestimmt wird, muß zwar von den ersten Theilhabern, nicht auch von ihren Erben befolgt werden.“ (`NOR12018555`).

**Rechtsprechung:** OGH RS0013355 (zuletzt 3 Ob 2042/96g, 23. 4. 1997): »Im Fall des § 832 ABGB muß ein dazu befugter Dritter die gesamte Sache zu Gemeinschaft bestimmt haben.«

**Modell:** `anordnungGreift` hat zwei Lesarten (`Lesart`): `wortlaut` (jede Anordnung eines Dritten, die eine Sache zur Gemeinschaft bestimmt, genügt) und `rechtsprechung` (der Dritte muss dazu befugt sein, und die gesamte Sache muss zur Gemeinschaft bestimmt sein). Fehlt eine Voraussetzung der Rechtsprechung, sagt § 832 Satz 1 in dieser Lesart nichts (`offen`), nicht „muss nicht befolgt werden“. Beispiel: `beispiel_anordnung_dritter`, Unterschied: `lesarten_832_weichen_ab_gdw`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 826 Satz 1 sagt nur, dass sich die „nähere Bestimmung“ der Rechte und Pflichten nach der Quelle der Gemeinschaft richtet; RS0013182 nennt den Entstehungsgrund als maßgebend, wenn keine Vereinbarung vorliegt. Das ist eine Verweisung, keine Rechenregel; das Modell führt sie nicht (siehe „Nicht modelliert“).
* § 826 Satz 2 sagt „nur dann, wenn“: Ohne ausdrückliche Vereinbarung gelten die Bestimmungen des 27. Hauptstücks für eine bloße Miteigentumsgemeinschaft nicht (`some false`); mit ausdrücklicher Vereinbarung sagt der Satz nur, dass die notwendige Bedingung erfüllt ist, nicht, dass sie gelten (`none`, kein „genau dann“). Für eine Gemeinschaft, die keine bloße Miteigentumsgemeinschaft ist, sagt der Satz nichts (`none`).
* § 827 knüpft an „es von den übrigen Theilnehmern widersprochen wird“. Wird nicht widersprochen, sagt der Satz nichts; das Modell nennt dort keine Aussage (`none`), nicht „kein Beweis nötig“. „Beweisen“ ist Beweislast, nicht Beweiswürdigung; ob der Beweis gelingt, ist nicht modelliert.
* § 831 „vor Verlauf der Zeit“ setzt eine bestimmte Zeit voraus, auf die sich die Verbindlichkeit bezieht; der Wortlaut sagt nicht, was für eine Verbindlichkeit ohne bestimmte Zeit gilt (zur immerwährenden Gemeinschaft siehe § 832 Satz 2). Das Modell nimmt als Tatsache, ob die Zeit verstrichen ist.
* § 831 „wie andere Verbindlichkeiten, aufgehoben“: Das Modell führt die Aufhebung als Wertung (aufgehoben); die Gründe regelt das Obligationenrecht. RS0013376 und RS0098749 nennen den wichtigen Grund als Grund vorzeitiger Auflösung, RS0013369 verlangt vom auseinandersetzungswilligen Teilhaber Behauptung und Beweis konkreter Umstände; beides ist nicht modelliert.
* § 831 „erstreckt sich nicht auf die Erben, wenn diese nicht selbst dazu eingewilliget haben“ sagt nicht, was gilt, wenn die Erben eingewilligt haben; das Modell nennt dort keine Aussage (`none`).
* § 832 Satz 1 sagt „muß … von den ersten Theilhabern … befolgt werden“; die Rechtsfolge bei Nichtbefolgung nennt der Wortlaut nicht. Das Modell führt nur die Befolgungspflicht.
* § 832 Satz 2 „immerwährend“ ist ein unbestimmter Begriff (eine bloß unbefristete Bindung ist nicht ohne Weiteres immerwährend); das Modell führt ihn als `Wertung`.

## Befunde

* **Bloße Miteigentumsgemeinschaft (`ohne_vereinbarung_gilt_nicht`, `mit_vereinbarung_keine_aussage`, `andere_gemeinschaft_keine_aussage`):** Ohne ausdrückliche Vereinbarung gelten die Gesellschaftsbestimmungen für sie nicht; mit der Vereinbarung ist die Bedingung erfüllt, der Satz trifft aber keine weitere Aussage.
* **Beweislast (`bei_widerspruch_beweist_der_ansprecher`, `ohne_widerspruch_keine_aussage`, `ohne_anspruch_keine_aussage`):** Wer einen Anteil anspricht und dem widersprochen wird, muss sein Recht beweisen.
* **Bindung zur Fortsetzung (`bindung_schliesst_austritt_aus`, `ohne_bindung_keine_aussage`, `aufhebung_beendet_bindung`, `erben_ohne_einwilligung_nicht_gebunden`, `erben_mit_einwilligung_keine_aussage`):** Wer sich zur Fortsetzung verbunden hat, kann vor Ablauf der Zeit nicht austreten, solange die Verbindlichkeit nicht aufgehoben ist; Erben sind ohne ihre Einwilligung nicht gebunden.
* **Anordnung eines Dritten (`erster_teilhaber_befolgt`, `erbe_nicht`, `wortlaut_reicht_jede_anordnung`, `rechtsprechung_verlangt_befugnis`, `lesarten_832_weichen_ab_gdw`, `immerwaehrend_nie_verbindlich`, `nicht_immerwaehrend_keine_aussage`):** Die ersten Teilhaber müssen die Anordnung befolgen, die Erben nicht; eine Verbindlichkeit zu einer immerwährenden Gemeinschaft besteht nie.

**Annahmen:** Tatsachen (Vereinbarung, Widerspruch, Bindung, Zeitablauf, Aufhebung, Einwilligung der Erben, Bestimmung der gesamten Sache) sind Pflichtfelder ohne Voreinstellung; Wertungen (Befugnis des Dritten, „immerwährend“) sind `Wertung` ohne Voreinstellung. Bei einer `Wertung` als Ergebnis (`anordnungGreift`, `muessBefolgen`) heißt `offen`: das Modell trifft keine Aussage.

## Nicht modelliert

Die Bestimmung der Rechte und Pflichten nach der Quelle der Gemeinschaft im Einzelnen (§ 826 Satz 1; RS0013182), die Regeln des 27. Hauptstücks (siehe `ABGB.Gesellschaft`), der Beweis selbst (§ 827), die Gründe, aus denen die Bindung zur Fortsetzung aufgehoben wird (§ 831: wichtiger Grund RS0013376, RS0098749, Sachwidmung RS0013370, Vorkaufsrecht RS0015656, Veräußerungsverbot RS0010746), die Wohnungseigentumsbegründung als Naturalteilung (RS0106351, RS0101774, RS0101771), die Auflage an Erben als nicht beigesetzt (RS0013377), die Teilungshindernisse (RS0012561) und die Aufhebung der Gemeinschaft selbst (§ 830, `ABGB.Miteigentum`). Nicht gelesen sind die 33 übrigen Rechtssätze zu § 831.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 826, 827, 831, 832 ABGB, OGH RS0013355 | `ohne_vereinbarung_gilt_nicht`, `bei_widerspruch_beweist_der_ansprecher`, `bindung_schliesst_austritt_aus`, `lesarten_832_weichen_ab_gdw`, `immerwaehrend_nie_verbindlich`

namespace AustrianLawLean.ABGB.GemeinschaftQuellenFortsetzung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 826 Satz 2: Gesellschaftsbestimmungen für die bloße Miteigentumsgemeinschaft -/

/-- § 826 Satz 2: Gelten die Bestimmungen des 27. Hauptstücks (Gesellschaft bürgerlichen Rechts) für die Gemeinschaft? `blosseMiteigentumsgemeinschaft`: Die Gemeinschaft ist eine bloße Miteigentumsgemeinschaft; `ausdruecklichVereinbart`: Die Miteigentümer haben ausdrücklich vereinbart, als Gesellschafter einer Gesellschaft bürgerlichen Rechts zusammenwirken zu wollen. `some false`: Sie gelten nicht (der Satz sagt „nur dann, wenn“). `none`: keine Aussage (Vereinbarung liegt vor: Die Bedingung ist erfüllt, der Satz sagt aber nicht „genau dann“; oder die Gemeinschaft ist keine bloße Miteigentumsgemeinschaft). -/
def gesellschaftsrechtGilt (blosseMiteigentumsgemeinschaft ausdruecklichVereinbart : Bool) : Option Bool :=
  if blosseMiteigentumsgemeinschaft && !ausdruecklichVereinbart then some false else none

/-- **Befund (§ 826 Satz 2):** Ohne ausdrückliche Vereinbarung gelten die Bestimmungen des 27. Hauptstücks für eine bloße Miteigentumsgemeinschaft nicht. -/
theorem ohne_vereinbarung_gilt_nicht : gesellschaftsrechtGilt true false = some false := rfl

/-- **Befund (§ 826 Satz 2, Annahme):** Mit ausdrücklicher Vereinbarung trifft der Satz keine Aussage („nur dann“ ist keine hinreichende Bedingung). -/
theorem mit_vereinbarung_keine_aussage : gesellschaftsrechtGilt true true = none := rfl

/-- **Befund (§ 826 Satz 2, Annahme):** Für eine Gemeinschaft, die keine bloße Miteigentumsgemeinschaft ist, trifft der Satz keine Aussage. -/
theorem andere_gemeinschaft_keine_aussage (v : Bool) : gesellschaftsrechtGilt false v = none := by
  simp [gesellschaftsrechtGilt]

/-! ## § 827: Beweis des Anteils -/

/-- Die Parteien eines Streits um den Anteil. -/
inductive Partei where
  /-- Wer den Anteil anspricht. -/
  | ansprecher
  /-- Die übrigen Teilnehmer, die widersprechen. -/
  | uebrigeTeilnehmer
  deriving DecidableEq, Repr

/-- § 827: Wer muss sein Recht beweisen? Wer einen Anteil an einer gemeinschaftlichen Sache anspricht (`spricht`), muss sein Recht beweisen, wenn es von den übrigen Teilnehmern widersprochen wird (`widersprochen`). `none`: sonst keine Aussage des Satzes. -/
def beweispflichtig (spricht widersprochen : Bool) : Option Partei :=
  if spricht && widersprochen then some .ansprecher else none

/-- **Befund (§ 827):** Wer einen Anteil anspricht und dem widersprochen wird, muss sein Recht beweisen. -/
theorem bei_widerspruch_beweist_der_ansprecher : beweispflichtig true true = some .ansprecher := rfl

/-- **Befund (§ 827, Annahme):** Wird nicht widersprochen, sagt der Satz nichts. -/
theorem ohne_widerspruch_keine_aussage (s : Bool) : beweispflichtig s false = none := by
  simp [beweispflichtig]

/-- **Befund (§ 827, Annahme):** Wer keinen Anteil anspricht, trifft die Beweispflicht des Satzes nicht. -/
theorem ohne_anspruch_keine_aussage (w : Bool) : beweispflichtig false w = none := by
  simp [beweispflichtig]

/-! ## § 831: Bindung zur Fortsetzung der Gemeinschaft -/

/-- § 831 Satz 1: Kann der Teilhaber austreten? Hat er sich zur Fortsetzung verbunden (`verbunden`), die Zeit ist noch nicht verstrichen (`zeitVerstrichen`) und die Verbindlichkeit ist feststehend nicht aufgehoben (`aufgehoben`, Wertung, „wie andere Verbindlichkeiten“; bei `ja` oder `offen` keine Aussage), dann „kann er … vor Verlauf der Zeit nicht austreten“ (`some false`). `none`: sonst sagt § 831 nichts (dann gilt § 830). -/
def kannAustreten (verbunden zeitVerstrichen : Bool) (aufgehoben : Wertung) : Option Bool :=
  match aufgehoben with
  | .nein => if verbunden && !zeitVerstrichen then some false else none
  | _ => none

/-- **Befund (§ 831 Satz 1):** Wer sich zur Fortsetzung verbunden hat, kann vor Verlauf der Zeit nicht austreten, solange die Verbindlichkeit nicht aufgehoben ist. -/
theorem bindung_schliesst_austritt_aus : kannAustreten true false nein = some false := rfl

/-- **Befund (§ 831 Satz 1, Annahme):** Ohne Verbindlichkeit zur Fortsetzung sagt der Satz nichts über den Austritt. -/
theorem ohne_bindung_keine_aussage (z : Bool) (a : Wertung) : kannAustreten false z a = none := by
  cases a <;> simp [kannAustreten]

/-- **Befund (§ 831 Satz 1, „wie andere Verbindlichkeiten, aufgehoben“):** Ist die Verbindlichkeit aufgehoben oder die Zeit verstrichen, trifft der Satz keine Aussage mehr über den Austritt. -/
theorem aufhebung_beendet_bindung (v : Bool) : kannAustreten v false ja = none ∧ kannAustreten v false offen = none ∧ kannAustreten v true nein = none := by
  simp [kannAustreten]

/-- § 831 Satz 1, zweiter Teil: Erstreckt sich die Verbindlichkeit auf die Erben? `erbenHabenEingewilligt`: Die Erben haben selbst eingewilligt. Ohne Einwilligung `some false`; mit Einwilligung sagt der Satz nichts (`none`). -/
def erstrecktSichAufErben (erbenHabenEingewilligt : Bool) : Option Bool :=
  if erbenHabenEingewilligt then none else some false

/-- **Befund (§ 831 Satz 1, zweiter Teil):** Ohne eigene Einwilligung der Erben erstreckt sich die Verbindlichkeit nicht auf sie. -/
theorem erben_ohne_einwilligung_nicht_gebunden : erstrecktSichAufErben false = some false := rfl

/-- **Befund (§ 831 Satz 1, zweiter Teil, Annahme):** Haben die Erben eingewilligt, sagt der Satz nichts (kein Umkehrschluss: gebunden). -/
theorem erben_mit_einwilligung_keine_aussage : erstrecktSichAufErben true = none := rfl

/-- Nicht-Leerheit für § 831: Alle Ausgänge von `kannAustreten` und `erstrecktSichAufErben`. -/
theorem beispiel_bindung :
    kannAustreten true false nein = some false ∧ kannAustreten true true nein = none ∧ kannAustreten true false ja = none ∧
    kannAustreten true false offen = none ∧ kannAustreten false false nein = none ∧ erstrecktSichAufErben false = some false ∧ erstrecktSichAufErben true = none := by
  decide

/-! ## § 832: Anordnung eines Dritten und immerwährende Gemeinschaft -/

/-- Die Lesarten zu § 832 Satz 1 (siehe Spannung im Dateikopf). -/
inductive Lesart where
  /-- Wortlaut: Jede Anordnung eines Dritten, die eine Sache zur Gemeinschaft bestimmt. -/
  | wortlaut
  /-- RS0013355: Der Dritte muss dazu befugt sein und die gesamte Sache zur Gemeinschaft bestimmt haben. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Wer die Anordnung zu befolgen hat (§ 832 Satz 1). -/
inductive Adressat where
  /-- Die ersten Teilhaber. -/
  | ersterTeilhaber
  /-- Die Erben der ersten Teilhaber. -/
  | erbe
  deriving DecidableEq, Repr

/-- Greift § 832 Satz 1 für die Anordnung? In der Lesart `wortlaut` ja; in der Lesart `rechtsprechung` nur, wenn der Dritte befugt ist (`befugterDritter`, Wertung) und die gesamte Sache zur Gemeinschaft bestimmt ist (`gesamteSache`). -/
def anordnungGreift (l : Lesart) (befugterDritter : Wertung) (gesamteSache : Bool) : Wertung :=
  match l with
  | .wortlaut => ja
  | .rechtsprechung => und befugterDritter (ofBool gesamteSache)

/-- § 832 Satz 1: Muss der Adressat die Anordnung des Dritten befolgen? `ja`: die ersten Teilhaber; `nein`: nicht die Erben („nicht auch von ihren Erben“). `offen`: § 832 Satz 1 greift nicht oder nicht feststehend, das Modell trifft keine Aussage. -/
def muessBefolgen (l : Lesart) (a : Adressat) (befugterDritter : Wertung) (gesamteSache : Bool) : Wertung :=
  match anordnungGreift l befugterDritter gesamteSache, a with
  | ja, .ersterTeilhaber => ja
  | ja, .erbe => nein
  | _, _ => offen

/-- **Befund (§ 832 Satz 1):** Greift die Anordnung (Wortlaut), müssen die ersten Teilhaber sie befolgen. -/
theorem erster_teilhaber_befolgt (b : Wertung) (g : Bool) : muessBefolgen .wortlaut .ersterTeilhaber b g = ja := rfl

/-- **Befund (§ 832 Satz 1):** Greift die Anordnung (Wortlaut), müssen die Erben sie nicht befolgen. -/
theorem erbe_nicht (b : Wertung) (g : Bool) : muessBefolgen .wortlaut .erbe b g = nein := rfl

/-- **Befund (§ 832 Satz 1, Wortlaut):** Im Wortlaut genügt jede Anordnung eines Dritten. -/
theorem wortlaut_reicht_jede_anordnung (b : Wertung) (g : Bool) : anordnungGreift .wortlaut b g = ja := rfl

/-- **Befund (Spannung zu § 832, RS0013355):** In der Lesart der Rechtsprechung greift die Anordnung nur bei befugtem Dritten und gesamter Sache; fehlt eine Voraussetzung feststehend, ist das Ergebnis `nein` (die Anordnung greift nicht), ist die Befugnis offen, bleibt es `offen`. -/
theorem rechtsprechung_verlangt_befugnis (g : Bool) :
    anordnungGreift .rechtsprechung nein g = nein ∧ anordnungGreift .rechtsprechung offen true = offen ∧
    anordnungGreift .rechtsprechung ja false = nein ∧ anordnungGreift .rechtsprechung ja true = ja := by
  cases g <;> decide

/-- **Befund (Spannung zu § 832, RS0013355):** Die Lesarten weichen bei jedem Adressaten genau dann ab, wenn die Voraussetzungen der Rechtsprechung nicht feststehend erfüllt sind. -/
theorem lesarten_832_weichen_ab_gdw (a : Adressat) (b : Wertung) (g : Bool) :
    muessBefolgen .wortlaut a b g ≠ muessBefolgen .rechtsprechung a b g ↔ und b (ofBool g) ≠ ja := by
  cases a <;> cases b <;> cases g <;> decide

/-- Nicht-Leerheit: Bei befugtem Dritten und gesamter Sache stimmen beide Lesarten überein; fehlt die Befugnis, ist die Rechtsprechung zurückhaltend. -/
theorem beispiel_anordnung_dritter :
    muessBefolgen .wortlaut .ersterTeilhaber ja true = ja ∧ muessBefolgen .rechtsprechung .ersterTeilhaber ja true = ja ∧
    muessBefolgen .rechtsprechung .erbe ja true = nein ∧ muessBefolgen .rechtsprechung .ersterTeilhaber nein true = offen ∧
    muessBefolgen .wortlaut .ersterTeilhaber nein true = ja ∧ muessBefolgen .rechtsprechung .ersterTeilhaber ja false = offen := by
  decide

/-- § 832 Satz 2: Kann eine Verbindlichkeit zu einer immerwährenden Gemeinschaft bestehen? Ist die Verbindlichkeit immerwährend (`immerwaehrend`, Wertung), kann sie nicht bestehen (`some false`); sonst sagt der Satz nichts (`none`). -/
def kannBestehen (immerwaehrend : Wertung) : Option Bool :=
  match immerwaehrend with
  | ja => some false
  | _ => none

/-- **Befund (§ 832 Satz 2):** Eine Verbindlichkeit zu einer immerwährenden Gemeinschaft besteht nie. -/
theorem immerwaehrend_nie_verbindlich : kannBestehen ja = some false := rfl

/-- **Befund (§ 832 Satz 2, Annahme):** Ist die Gemeinschaft nicht immerwährend oder ist das offen, sagt der Satz nichts (kein Umkehrschluss: sie kann bestehen). -/
theorem nicht_immerwaehrend_keine_aussage : kannBestehen nein = none ∧ kannBestehen offen = none := ⟨rfl, rfl⟩

end AustrianLawLean.ABGB.GemeinschaftQuellenFortsetzung
