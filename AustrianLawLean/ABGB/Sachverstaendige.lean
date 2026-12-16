import AustrianLawLean.ABGB.Schadenersatz

/-!
# Sachverständigenhaftung: Haftung für Mangel der Kenntnisse und für den Rat (§§ 1299, 1300 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1299 (`NOR12019041`, Überschrift „insbesondere: a) der Sachverständigen“), § 1300 (`NOR12019042`). Die Allgemeinen Verschuldensregeln (§§ 1293 bis 1298, 1304) stehen in `ABGB.Schadenersatz`; die Haftung für Gehilfen in `ABGB.HaftungDritte`.

Zitate:
* **§ 1299 ABGB:** „Wer sich zu einem Amte, zu einer Kunst, zu einem Gewerbe oder Handwerke öffentlich bekennet; oder wer ohne Noth freywillig ein Geschäft übernimmt, dessen Ausführung eigene Kunstkenntnisse, oder einen nicht gewöhnlichen Fleiß erfordert, gibt dadurch zu erkennen, daß er sich den nothwendigen Fleiß und die erforderlichen, nicht gewöhnlichen Kenntnisse zutraue; er muß daher den Mangel derselben vertreten. Hat aber derjenige, welcher ihm das Geschäft überließ, die Unerfahrenheit desselben gewußt; oder, bey gewöhnlicher Aufmerksamkeit wissen können; so fällt zugleich dem Letzteren ein Versehen zur Last.“
* **§ 1300 ABGB:** „Ein Sachverständiger ist auch dann verantwortlich, wenn er gegen Belohnung in Angelegenheiten seiner Kunst oder Wissenschaft aus Versehen einen nachtheiligen Rath ertheilet. Außer diesem Falle haftet ein Rathgeber nur für den Schaden, welchen er wissentlich durch Ertheilung des Rathes dem Anderen verursachet hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1299 (681 Treffer) und § 1300 (100 Treffer): je die ersten zehn gelesen, weitere nicht abgefragt (die ersten zehn sind nach dem Datum der letzten Entscheidung geordnet, keine Auswahl nach Inhalt). Nicht abgefragt: VwGH und VfGH.
* **§ 1300, OGH RS0026596** (`ECLI:AT:OGH0002:1980:RS0026596`, 1 Ob 12/80, 3 Ob 594/80 und weitere, zuletzt 6 Ob 129/25a): »Die im § 1300 ABGB enthaltenen Worte "gegen Belohnung" bedeuten nach herrschender Auffassung nur, dass der Rat nicht bloß aus Gefälligkeit, sondern im Rahmen eines wenn auch allenfalls öffentlich - rechtlichen Schuldverhältnisses gegeben worden sein muss«. Siehe Spannungen.
* **§ 1300, OGH RS0044121** (`ECLI:AT:OGH0002:1995:RS0044121`, 1 Ob 44/94, 1 Ob 367/97w und weitere, zuletzt 6 Ob 129/25a): »Für die Frage, ob eine Haftung nach § 1300 ABGB erster Satz ("gegen Belohnung") oder nach dem zweiten Satz dieser Bestimmung in Betracht kommt, ist nicht das Verlangen eines Entgelts wesentlich, sondern ob der Rat selbstlos erfolgte«. Siehe Spannungen.
* **§§ 1299, 1300, OGH RS0026645** (`ECLI:AT:OGH0002:1927:RS0026645`, zuletzt 8 Ob 99/25d): »Eine vertragsmäßige Haftung des Sachverständigen gemäß den §§ 1299 und 1300 ABGB besteht nur gegenüber demjenigen, der das Gutachten bestellte, nicht aber auch gegenüber einem Dritten, der dieses Gutachten verwendete.« **RS0026558** (`ECLI:AT:OGH0002:1984:RS0026558`): »Welche die bestimmten dritten Personen sind, für die die Auskunft eine geeignete Vertrauensgrundlage darstellen, ihnen als Richtschnur dienen soll, richtet sich nach der Verkehrsübung«; »Nicht in Frage kommt eine Verantwortlichkeit gegenüber beliebigen Personen«. **RS0026569**: Dass der Auskunftgeber damit rechnen müsse, die Information gelange an Außenstehende, reiche für eine Haftung gegenüber dem Dritten nicht aus. Der Kreis der Anspruchsberechtigten ist nicht modelliert.
* **§ 1299, OGH RS0026234** (`ECLI:AT:OGH0002:1970:RS0026234`): Die Ersatzpflicht nach den §§ 1299, 1300 sei grundsätzlich auf den aus dem Schuldverhältnis Berechtigten beschränkt; in diesen Bestimmungen liege »keine absolute Norm«, die einen über § 1295 hinausgehenden Schutz statuiere.
* **§ 1299, OGH RS0113383** (`ECLI:AT:OGH0002:2000:RS0113383`): »Ein Arzt handelt fehlerhaft, wenn er das in Kreisen gewissenhafter und aufmerksamer Ärzte oder Fachärzte vorausgesetzte Verhalten unterlässt.« **RS0109996** (`ECLI:AT:OGH0002:1998:RS0109996`): »Der Immobilienmakler ist Sachverständiger im Sinne des § 1299 ABGB.« Der Sorgfaltsmaßstab im Einzelnen ist nicht modelliert.
* **§ 1299, OGH RS0026578** (`ECLI:AT:OGH0002:1990:RS0026578`) und **RS0108185** (`ECLI:AT:OGH0002:1997:RS0108185`): Aufklärungspflicht des Arztes und Beweislast für die hypothetische Zustimmung. Nicht modelliert.
* **§ 1300, OGH RS0016582** (`ECLI:AT:OGH0002:1966:RS0016582`): Der Haftungsausschluss für vorsätzliche Schadenszufügung sei sittenwidrig und unbeachtlich, der für leichte Fahrlässigkeit zulässig. Nicht modelliert.

## Spannungen

### „Gegen Belohnung“ heißt nach der Rechtsprechung nicht „gegen Entgelt“, sondern „nicht selbstlos“
**Art:** Höchstgericht

**Wortlaut:** § 1300 Satz 1 „Ein Sachverständiger ist auch dann verantwortlich, wenn er gegen Belohnung in Angelegenheiten seiner Kunst oder Wissenschaft aus Versehen einen nachtheiligen Rath ertheilet.“ (`NOR12019042`)

**Rechtsprechung:** OGH RS0044121 (`ECLI:AT:OGH0002:1995:RS0044121`): »Für die Frage, ob eine Haftung nach § 1300 ABGB erster Satz ("gegen Belohnung") oder nach dem zweiten Satz dieser Bestimmung in Betracht kommt, ist nicht das Verlangen eines Entgelts wesentlich, sondern ob der Rat selbstlos erfolgte«. RS0026596: Die Worte bedeuten »nur, dass der Rat nicht bloß aus Gefälligkeit, sondern im Rahmen eines wenn auch allenfalls öffentlich - rechtlichen Schuldverhältnisses gegeben worden sein muss«.

**Modell:** `LesartBelohnung` führt beide: Der Wortlaut verlangt ein Entgelt, die Rechtsprechung einen nicht selbstlosen Rat. Sie weichen nur ab, wenn Entgelt und Selbstlosigkeit zusammenfallen oder beide fehlen (`lesarten_belohnung_weichen_nur_ab`); `belohnung_beispiele` zeigt beide Richtungen.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 1299 Satz 2 sagt nur, es falle „zugleich dem Letzteren ein Versehen zur Last“ (dem Überlasser des Geschäfts), nennt aber keine Rechtsfolge. Dass der Schaden nach § 1304 zu teilen ist, ist eine Anwendung (Lehre, kein gelesener Rechtssatz); das Modell rechnet mit dem Anteil als Eingabe (`ersatz1299`).
* § 1299 Satz 1 sagt „muß daher den Mangel derselben vertreten“. Ob damit ein eigener Maßstab (Haftung auch ohne persönliche Vorwerfbarkeit) gemeint ist, sagt der Wortlaut nicht; das Modell fragt nur, ob der Tatbestand der Übernahme erfüllt ist und ein Mangel vorliegt (Tatsache). Der Maßstab im Einzelfall (RS0113383 für Ärzte) ist nicht modelliert.
* § 1300 Satz 2 sagt „dem Anderen“; wer das ist (Besteller oder Dritter), sagt der Wortlaut nicht (siehe die Rechtssätze oben, nicht modelliert).

## Befunde

* **§ 1299 Satz 1: Den Mangel der Kenntnisse vertritt, wer sich öffentlich zu Amt, Kunst, Gewerbe oder Handwerk bekennt oder wer ohne Not freiwillig ein Geschäft übernimmt, das Kunstkenntnisse oder nicht gewöhnlichen Fleiß erfordert, und ihm der Mangel fehlt (`vertritt_mangel_gdw`); wer das Geschäft in Not übernimmt und sich nicht öffentlich bekennt, vertritt ihn nicht (`notlage_keine_haftung_ohne_bekenntnis`).**
* **§ 1299 Satz 2: Kannte der Überlasser die Unerfahrenheit oder hätte sie bei gewöhnlicher Aufmerksamkeit kennen können, fällt auch ihm ein Versehen zur Last (`versehen_ueberlasser_gdw`); der Ersatz ist dann nie höher als der Schaden und bei Teilung nach § 1304 meist niedriger (`ersatz_nie_ueber_schaden`, `ohne_versehen_voller_ersatz`).**
* **§ 1300: Der Sachverständige haftet für den nachteiligen Rat aus Versehen, wenn er ihn gegen Belohnung in Angelegenheiten seiner Kunst oder Wissenschaft erteilt; sonst haftet der Ratgeber nur für wissentlich verursachten Schaden (`rat_haftet_gdw`).** Wissentlicher Rat führt immer zur Haftung (`wissentlich_haftet_immer`).

**Annahmen:** (1) Beträge in ganzen Cent. (2) Ob der Tatbestand der Übernahme erfüllt ist, ob ein Mangel vorliegt, ob der Rat nachteilig war, Versehen und Wissentlichkeit sind Tatsachen als Eingabe; die Einordnung als Versehen im Einzelfall ist unbestimmt. (3) Der Anteil bei Teilung nach § 1304 ist Ermessen des Gerichts (Eingabe, wie in `ABGB.Schadenersatz`).

## Nicht modelliert

* § 1299: der Sorgfaltsmaßstab im Einzelfall und die Berufsgruppen (Arzt, Rechtsanwalt, Notar, Makler, RS0113383, RS0109996, RS0026428), die Aufklärungspflicht (RS0026578, RS0108185) und die Frage, ob die Unerfahrenheit „gewußt“ oder „wissen können“ wurde (Tatsache als Eingabe).
* § 1300: der Kreis der Anspruchsberechtigten (Besteller und bestimmte Dritte nach Verkehrsübung, RS0026645, RS0026558, RS0026569), Haftungsausschlüsse (RS0016582), die Anlageberatung (RS0108074, in § 1300 und § 1299 genannt), Amtshaftung bei hoheitlichem Rat (RS0026596).
* Verjährung und Rechtswidrigkeitszusammenhang (siehe `ABGB.VerjaehrungSchadenersatz`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1299, 1300 ABGB, OGH RS0026596, RS0044121, RS0026645, RS0026558, RS0026569, RS0026234 | `vertritt_mangel_gdw`, `versehen_ueberlasser_gdw`, `ersatz_nie_ueber_schaden`, `rat_haftet_gdw`, `lesarten_belohnung_weichen_nur_ab`

namespace AustrianLawLean.ABGB.Sachverstaendige

open AustrianLawLean.ABGB.Schadenersatz (Anteil ersatz)

/-! ## Haftung für den Mangel der Kenntnisse (§ 1299 ABGB) -/

/-- Tatsachen zu § 1299 Satz 1. -/
structure Uebernahme where
  /-- „sich zu einem Amte, zu einer Kunst, zu einem Gewerbe oder Handwerke öffentlich bekennet“. -/
  oeffentlichBekannt : Bool
  /-- „ohne Noth freywillig ein Geschäft übernimmt“. -/
  ohneNotFreiwillig : Bool
  /-- Das Geschäft erfordert „eigene Kunstkenntnisse, oder einen nicht gewöhnlichen Fleiß“. -/
  erfordertKunstkenntnisse : Bool
  /-- Es fehlt am nötigen Fleiß oder an den erforderlichen Kenntnissen („den Mangel derselben“). -/
  mangel : Bool
  deriving DecidableEq, Repr

/-- Der Tatbestand der Zutrauens-Erklärung: Öffentliches Bekenntnis, oder freiwillige Übernahme ohne Not eines Geschäfts, das Kunstkenntnisse oder
    nicht gewöhnlichen Fleiß erfordert. -/
def Uebernahme.gibtZuErkennen (u : Uebernahme) : Bool :=
  u.oeffentlichBekannt || (u.ohneNotFreiwillig && u.erfordertKunstkenntnisse)

/-- § 1299 Satz 1: Wer dadurch zu erkennen gibt, dass er sich den nötigen Fleiß und die erforderlichen Kenntnisse zutraut, muss den Mangel
    derselben vertreten. -/
def Uebernahme.vertrittMangel (u : Uebernahme) : Bool := u.gibtZuErkennen && u.mangel

/-- **Befund (§ 1299 Satz 1):** Der Mangel wird genau dann vertreten, wenn sich der Übernehmer öffentlich bekennt oder ohne Not freiwillig ein
    Geschäft übernimmt, das Kunstkenntnisse erfordert, und der Mangel vorliegt. -/
theorem vertritt_mangel_gdw (u : Uebernahme) :
    u.vertrittMangel = true ↔
      (u.oeffentlichBekannt = true ∨ (u.ohneNotFreiwillig = true ∧ u.erfordertKunstkenntnisse = true)) ∧ u.mangel = true := by
  obtain ⟨a, b, c, d⟩ := u
  cases a <;> cases b <;> cases c <;> cases d <;> simp [Uebernahme.vertrittMangel, Uebernahme.gibtZuErkennen]

/-- **Befund (§ 1299 Satz 1):** Wer das Geschäft in Not übernimmt (nicht „ohne Noth freywillig“) und sich nicht öffentlich bekennt, vertritt den Mangel
    nicht. -/
theorem notlage_keine_haftung_ohne_bekenntnis (c d : Bool) :
    (Uebernahme.mk false false c d).vertrittMangel = false := by
  simp [Uebernahme.vertrittMangel, Uebernahme.gibtZuErkennen]

/-- § 1299 Satz 2: Wusste der Überlasser die Unerfahrenheit oder hätte er sie bei gewöhnlicher Aufmerksamkeit wissen können, fällt auch ihm ein
    Versehen zur Last. -/
def versehenUeberlasser (gewusst haetteWissenKoennen : Bool) : Bool := gewusst || haetteWissenKoennen

/-- **Befund (§ 1299 Satz 2):** Dem Überlasser fällt ein Versehen zur Last genau dann, wenn er die Unerfahrenheit gewusst hat oder hätte wissen
    können. -/
theorem versehen_ueberlasser_gdw (a b : Bool) :
    versehenUeberlasser a b = true ↔ a = true ∨ b = true := by
  cases a <;> cases b <;> simp [versehenUeberlasser]

/-- Ersatz in Cent, den der Geschädigte vom Übernehmer verlangen kann: Fällt dem Überlasser ein Versehen zur Last (§ 1299 Satz 2), wird der
    Schaden nach § 1304 geteilt (Anwendung, nicht im Wortlaut genannt, siehe Spannungen); sonst voller Ersatz. -/
def ersatz1299 (schadenCent : Nat) (versehenUeberlasser : Bool) (anteil : Anteil) : Nat :=
  if versehenUeberlasser then ersatz schadenCent anteil else schadenCent

/-- **Befund (§ 1299 Satz 2 mit § 1304):** Der Ersatz ist nie höher als der Schaden. -/
theorem ersatz_nie_ueber_schaden (s : Nat) (v : Bool) (a : Anteil) : ersatz1299 s v a ≤ s := by
  cases v
  · simp [ersatz1299]
  · simp only [ersatz1299, ite_true]
    exact (AustrianLawLean.ABGB.Schadenersatz.mitverschulden_summe s a).2

/-- **Befund (§ 1299 Satz 2):** Ohne Versehen des Überlassers gebührt der volle Ersatz, unabhängig vom Anteil. -/
theorem ohne_versehen_voller_ersatz (s : Nat) (a : Anteil) : ersatz1299 s false a = s := by
  simp [ersatz1299]

/-- Beispiele (Grenzen): Bei Versehen des Überlassers mit dem Anteil ein Viertel zu drei Vierteln bleiben von 1000 Cent 750; ist der Anteil unbestimmt, die
    Hälfte; ohne Versehen alles. -/
theorem ersatz1299_beispiele :
    ersatz1299 1000 true (some (1, 4)) = 750 ∧ ersatz1299 1000 true none = 500 ∧ ersatz1299 1000 false (some (1, 4)) = 1000 := by
  decide

/-! ## Haftung für den Rat (§ 1300 ABGB) -/

/-- Wie „gegen Belohnung“ gelesen wird (siehe Spannungen). -/
inductive LesartBelohnung where
  /-- Wortlaut: Der Rat wurde gegen Entgelt erteilt. -/
  | entgelt
  /-- Rechtsprechung (RS0044121, RS0026596): Der Rat war nicht selbstlos, sondern im Rahmen eines Schuldverhältnisses. -/
  | nichtSelbstlos
  deriving DecidableEq, Repr

/-- Tatsachen zu § 1300. -/
structure Rat where
  /-- Der Ratgeber ist Sachverständiger. -/
  sachverstaendiger : Bool
  /-- Der Rat betrifft Angelegenheiten seiner Kunst oder Wissenschaft. -/
  inSeinerKunst : Bool
  /-- Ein Entgelt wurde vereinbart oder verlangt. -/
  entgeltVereinbart : Bool
  /-- Der Rat erfolgte selbstlos (nicht im Rahmen eines Schuldverhältnisses). -/
  selbstlos : Bool
  /-- Der Rat war nachteilig und hat dem Anderen einen Schaden verursacht. -/
  nachteiligUndSchaden : Bool
  /-- Der Rat wurde aus Versehen erteilt. -/
  ausVersehen : Bool
  /-- Der Ratgeber hat den Schaden wissentlich durch die Erteilung des Rates verursacht. -/
  wissentlich : Bool
  deriving DecidableEq, Repr

/-- Liegt „Belohnung“ nach der Lesart vor? -/
def Rat.belohnung (l : LesartBelohnung) (r : Rat) : Bool :=
  match l with
  | .entgelt => r.entgeltVereinbart
  | .nichtSelbstlos => !r.selbstlos

/-- § 1300: Satz 1: Der Sachverständige ist verantwortlich, wenn er gegen Belohnung in Angelegenheiten seiner Kunst oder Wissenschaft aus Versehen einen
    nachteiligen Rat erteilt. Satz 2: Außer diesem Fall haftet ein Ratgeber nur für den Schaden, den er wissentlich durch den Rat verursacht hat. -/
def Rat.haftet (l : LesartBelohnung) (r : Rat) : Bool :=
  r.nachteiligUndSchaden &&
    ((r.sachverstaendiger && r.inSeinerKunst && r.belohnung l && r.ausVersehen) || r.wissentlich)

/-- **Befund (§ 1300):** Der Ratgeber haftet genau dann, wenn der Rat nachteilig war und ein Schaden entstand, und entweder die Voraussetzungen des
    Satzes 1 vorliegen (Sachverständiger, in seiner Kunst, Belohnung, Versehen) oder er wissentlich handelte (Satz 2). -/
theorem rat_haftet_gdw (l : LesartBelohnung) (r : Rat) :
    r.haftet l = true ↔
      r.nachteiligUndSchaden = true ∧
        ((r.sachverstaendiger = true ∧ r.inSeinerKunst = true ∧ r.belohnung l = true ∧ r.ausVersehen = true) ∨ r.wissentlich = true) := by
  simp [Rat.haftet, Bool.and_assoc]

/-- **Befund (§ 1300 Satz 2):** Wer den Schaden wissentlich durch den Rat verursacht, haftet immer, ohne Rücksicht auf Sachverstand und Belohnung. -/
theorem wissentlich_haftet_immer (l : LesartBelohnung) (r : Rat) (h1 : r.nachteiligUndSchaden = true) (h2 : r.wissentlich = true) :
    r.haftet l = true := by
  simp [Rat.haftet, h1, h2]

/-- **Befund (Lesarten zu § 1300 Satz 1):** Die beiden Lesarten von „Belohnung“ weichen nur ab, wenn die übrigen Voraussetzungen des Satzes 1
    vorliegen, der Ratgeber nicht wissentlich handelte und Entgelt und Selbstlosigkeit nicht gegenläufig sind: Das Ergebnis weicht genau
    ab, wenn „Entgelt vereinbart“ und „nicht selbstlos“ verschieden sind. -/
theorem lesarten_belohnung_weichen_nur_ab (r : Rat) (h : r.haftet .entgelt ≠ r.haftet .nichtSelbstlos) :
    r.sachverstaendiger = true ∧ r.inSeinerKunst = true ∧ r.ausVersehen = true ∧ r.wissentlich = false ∧
      r.nachteiligUndSchaden = true ∧ r.entgeltVereinbart ≠ !r.selbstlos := by
  obtain ⟨a, b, c, d, e, f, g⟩ := r
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;>
    simp_all [Rat.haftet, Rat.belohnung]

/-- Beispiele (beide Richtungen und die Grenzen): Entgelt bei selbstlosem Rat (Wortlaut ja, Rechtsprechung nein), kein Entgelt bei nicht
    selbstlosem Rat (Wortlaut nein, Rechtsprechung ja), ohne Versehen keine Haftung nach Satz 1, wissentlich haftet auch der Nicht-Sachverständige. -/
theorem belohnung_beispiele :
    (Rat.mk true true true true true true false).haftet .entgelt = true ∧
    (Rat.mk true true true true true true false).haftet .nichtSelbstlos = false ∧
    (Rat.mk true true false false true true false).haftet .entgelt = false ∧
    (Rat.mk true true false false true true false).haftet .nichtSelbstlos = true ∧
    (Rat.mk true true true false true false false).haftet .entgelt = false ∧
    (Rat.mk false false false true true false true).haftet .entgelt = true ∧
    (Rat.mk true true true false false true false).haftet .entgelt = false := by
  decide

end AustrianLawLean.ABGB.Sachverstaendige
