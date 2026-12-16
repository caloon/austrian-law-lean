import AustrianLawLean.Grundlagen.Wertung

/-!
# Eigentumsklage aus dem vermuteten Eigentum: Titel, Vorrang des Besitzers, Auktorbenennung (§§ 372, 373, 374, 375 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Eigenthume“: § 372 (`NOR12018100`), § 373 (`NOR12018101`), § 374 (`NOR12018102`) und § 375 (`NOR12018103`), alle unverändert seit 1. Jänner 1812. Der Beweis des Eigentums und der Macht (§ 369) steht in `ABGB.EigentumsklageBeweis`, die Folgen von Leugnen und Aufgeben des Besitzes (§§ 376 bis 379) in `ABGB.EigentumsklageFolgen`, der gutgläubige Erwerb (§ 367) in `ABGB.Eigentum`.

Zitate:
* **§ 372 ABGB:** „Wenn der Kläger mit dem Beweise des erworbenen Eigenthumes einer ihm vorenthaltenen Sache zwar nicht ausreicht, aber den gültigen Titel, und die echte Art, wodurch er zu ihrem Besitze gelangt ist, dargethan hat; so wird er doch in Rücksicht eines jeden Besitzers, der keinen, oder nur einen schwächern Titel seines Besitzes anzugeben vermag, für den wahren Eigenthümer gehalten.“
* **§ 373 ABGB:** „Wenn also der Geklagte die Sache auf eine unredliche oder unrechtmäßige Weise besitzt; wenn er keinen oder nur einen verdächtigen Vormann anzugeben vermag; oder, wenn er die Sache ohne Entgeld, der Kläger aber gegen Entgeld erhalten hat; so muß er dem Kläger weichen.“
* **§ 374 ABGB:** „Haben der Geklagte und der Kläger einen gleichen Titel ihres echten Besitzes, so gebühret dem Geklagten kraft des Besitzes der Vorzug.“
* **§ 375 ABGB:** „Wer eine Sache in fremdem Nahmen besitzt, kann sich gegen die Eigenthumsklage dadurch schützen, daß er seinen Vormann nahmhaft macht, und sich darüber ausweiset.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 372 (142 Treffer, die ersten zehn gelesen, die übrigen 132 nicht abgefragt), § 373 (0 Treffer), § 374 (2 Treffer, beide gelesen), § 375 (2 Treffer, beide gelesen). Nicht abgefragt: VwGH und VfGH.
* **§ 372, OGH RS0106815** (`ECLI:AT:OGH0002:1997:RS0106815`, zuletzt 2 Ob 147/12z): »Lehre und Rechtsprechung gewähren die actio Publiciana in erweiterter Anwendung der Bestimmung des § 372 ABGB auch dem Rechtsbesitzer wie etwa dem Mieter.« Siehe Spannungen. **RS0011017** (`ECLI:AT:OGH0002:1949:RS0011017`): »Petitorisch - publizianischer Rechtschutz nur für den haupt-, nicht aber für den Unterbestandnehmer.« Das trägt `Anspruchsteller.unterbestandnehmer`.
* **§ 372, OGH RS0011001** (`ECLI:AT:OGH0002:1984:RS0011001`, zuletzt 2025): Im Grenzstreit könne das bessere Recht Eigentum »oder publizianischer Besitz sein«. **RS0010918:** Bei der Eigentumsklage (Räumungsklage) sei auch passiv legitimiert, wer die faktische Macht über die streitverfangenen Objekte ausübt. **RS0010982, RS0011036, RS0010644, RS0010655, RS0113799, RS0118322:** gelesen (Superädifikate, Buchstand, Unterlassungsklage des Mieters, Jagdausübungsberechtigte), nicht modelliert.
* **§ 374, OGH RS0010948** (`ECLI:AT:OGH0002:1949:RS0010948`, 3 Ob 10/49): »Im Streite zweier Mieter um die von ihnen gemietete Wohnung gebührt dem Wohnungsinhaber gem. § 374 ABGB der Vorzug.« (`beispiel_zwei_mieter`). **RS0010655** (zu § 374 und § 372 geführt): Gegen jede rechtswidrige Beeinträchtigung des Bestandrechts einer unbeweglichen Sache durch Dritte stehe dem Bestandnehmer eine Unterlassungsklage zu; nicht modelliert.
* **§ 375, OGH RS0109370** (`ECLI:AT:OGH0002:1998:RS0109370`, 1 Ob 216/97i): »Gemäß den §§ 366 und 375 ABGB ist bereits jeder Sachinhaber oder Inhaber eines dinglichen Rechts für die Eigentumsklage und für alle sonstigen dinglichen Klagen passiv legitimiert. Die §§ 22 bis 25 ZPO dehnen den Inhalt der Auktorbenennung nach § 375 ABGB aus, indem sie diese (auch Urheberbenennung, nominatio auctoris oder laudatio auctoris) nicht bloß dem Sachinhaber, sondern auch demjenigen gestatten, der im Namen eines Dritten eine Dienstbarkeit oder ein anderes dingliches Recht ausübt.« Das trägt `inFremdemNamen`. **RS0012080** (`ECLI:AT:OGH0002:1949:RS0012080`): Wer die Mitbenützung einer Wohnung vom angeblichen Recht eines Dritten ableitet, sei gegenüber der Räumungsklage des Mieters passiv legitimiert und könne die Klage »unter Berufung auf die Rechte des Dritten« abwehren.

## Spannungen

### § 372: Die Klage aus dem vermuteten Eigentum steht nach der Rechtsprechung auch dem Bestandnehmer zu
**Art:** Ergänzung

**Wortlaut:** § 372 „[…] so wird er doch in Rücksicht eines jeden Besitzers, der keinen, oder nur einen schwächern Titel seines Besitzes anzugeben vermag, für den wahren Eigenthümer gehalten.“ (`NOR12018100`); der Kläger ist nach dem Wortlaut der, der den „gültigen Titel“ und die „echte Art“ des Erwerbs dargetan hat.

**Rechtsprechung:** OGH RS0106815: »Lehre und Rechtsprechung gewähren die actio Publiciana in erweiterter Anwendung der Bestimmung des § 372 ABGB auch dem Rechtsbesitzer wie etwa dem Mieter.« OGH RS0011017: »Petitorisch - publizianischer Rechtschutz nur für den haupt-, nicht aber für den Unterbestandnehmer.«

**Modell:** `publicianaMoeglich` hat zwei Lesarten (`Lesart372`). Nach dem Wortlaut steht die Klage dem zu, der Eigentum erworben zu haben behauptet; nach der Rechtsprechung auch dem Hauptbestandnehmer, nie dem Unterbestandnehmer. Die Lesarten gehen genau beim Hauptbestandnehmer auseinander (`lesarten_weichen_ab_gdw`, `unterbestandnehmer_nie`). Dass der Wortlaut den Bestandnehmer nicht erfasst, ist eine Annahme dieses Modells: Er nennt den „Besitzer“ als Gegner und „Eigenthum“ als Gegenstand.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 372 „einen schwächern Titel“: Wann ein Titel schwächer ist, sagt der Wortlaut nicht; § 373 nennt drei Fälle, in denen der Geklagte weichen muss. Das Modell führt den übrigen Titelvergleich als Wertung (`titelImUebrigenSchwaecher`, `titelImUebrigenGleich`).
* § 373 „Wenn also“: Der Wortlaut knüpft an § 372 an; das Modell liest § 373 als Aufzählung von Fällen des schwächeren Titels (`muessWeichen373`, `weichen373_bedeutet_vermutung`), nicht als eigenständige Anspruchsgrundlage.
* § 373 „ohne Entgeld, der Kläger aber gegen Entgeld erhalten hat“: Ob die Entgeltlichkeit die Zahlung voraussetzt oder die Vereinbarung genügt, sagt der Wortlaut nicht (zu § 367 RS0116643 in `ABGB.Eigentum`: bloße Entgeltlichkeit); das Modell nimmt Tatsachen (`entgeltlich`).
* § 374 „einen gleichen Titel ihres echten Besitzes“: Der Wortlaut sagt nicht, ob auch der Geklagte die echte Art des Erwerbs dartun muss; das Modell verlangt von ihm einen angebbaren Titel (`titelAngebbar`) und von beiden einen Titel gleicher Stärke.

## Befunde

* **§ 372: Wer den Beweis des Eigentums nicht führt, aber gültigen Titel und echte Art dartut, wird gegenüber einem Besitzer ohne oder mit schwächerem Titel für den Eigentümer gehalten (`vermutungNach372`, `ohne_titel_keine_vermutung`, `ohne_art_keine_vermutung`).**
* **§ 373: Der Geklagte muss weichen, wenn er unredlich oder unrechtmäßig besitzt, keinen oder nur einen verdächtigen Vormann nennt oder ohne Entgelt erhielt, der Kläger aber gegen Entgelt (`weichenGrund373`, `muessWeichen373`, `weichen373_bedeutet_vermutung`, `jeder_weichengrund_genuegt`, `entgelt_beidseitig_kein_grund`).**
* **§ 374: Bei gleichem Titel gebührt dem Geklagten kraft des Besitzes der Vorzug; Vermutung und Vorrang schließen einander aus (`vorrangBeklagter374`, `vermutung_und_vorrang_schliessen_sich_aus`, `beispiel_zwei_mieter`).**
* **§ 375: Wer in fremdem Namen besitzt, schützt sich gegen die Eigentumsklage, wenn er den Vormann nennt und sich darüber ausweist (`schutz375`, `schutz375_gdw`, `ohne_ausweis_kein_schutz`).**
* **Spannung Ergänzung: Die actio Publiciana steht nach der Rechtsprechung dem Hauptbestandnehmer zu, nicht dem Unterbestandnehmer (`publicianaMoeglich`, `lesarten_weichen_ab_gdw`, `unterbestandnehmer_nie`).**

**Annahmen:** (1) „Dargethan“ ist als Tatsache der Eingabe geführt (Titel und echte Art als dargetan); die Beweiswürdigung ist nicht modelliert. (2) Der Titelvergleich außerhalb des § 373 ist eine Wertung (`Wertung`, ohne Voreinstellung); „gleich“ und „schwächer“ schließen einander aus (`vorrangBeklagter374` verlangt ausdrücklich „nicht schwächer“). (3) § 372 gilt nur, wenn der Eigentumsbeweis des § 369 nicht gelingt (Wortlaut „zwar nicht ausreicht“); das Modell führt nur diesen Fall.

## Nicht modelliert

* Die Zuständigkeit und das Verfahren der Auktorbenennung (§§ 22 bis 25 ZPO, RS0109370), die Passivlegitimation des bloßen Mitbenützers (RS0012080), der Rechtsschutz bei Superädifikaten (RS0010982), die Unterlassungsklage des Bestandnehmers (RS0010644, RS0010655), die Jagd- und Fischereiberechtigten (RS0113799, RS0118322), die Herstellung des Buchstands (RS0011036), die Grenzstreitigkeiten im Einzelnen (RS0011001) und der Begriff des Titels und der echten Art (§§ 423 ff, 425 ff).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 372 bis 375 ABGB (Vermutung des besseren Titels, weichen, Publiciana, Schutz), OGH RS0106815, RS0011017 | `ohne_titel_keine_vermutung`, `jeder_weichengrund_genuegt`, `entgelt_beidseitig_kein_grund`, `vermutung_und_vorrang_schliessen_sich_aus`, `lesarten_weichen_ab_gdw`, `schutz375_gdw`

namespace AustrianLawLean.ABGB.EigentumsklageTitel

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 372 bis 374: Vermutung und Vorrang -/

/-- Der Kläger einer Eigentumsklage, der das Eigentum nicht beweist (§ 372). Alle Felder sind Tatsachen der Eingabe. -/
structure Klaeger where
  /-- Der Kläger hat den gültigen Titel dargetan. -/
  titelDargetan : Bool
  /-- Der Kläger hat die echte Art dargetan, wodurch er zum Besitz gelangt ist. -/
  echteArtDargetan : Bool
  /-- Der Kläger hat die Sache gegen Entgelt erhalten (§ 373). -/
  entgeltlich : Bool
  deriving DecidableEq, Repr

/-- Der Geklagte (Besitzer). Titelvergleich außerhalb des § 373 sind Wertungen. -/
structure Geklagter where
  /-- Der Geklagte vermag einen Titel seines Besitzes anzugeben. -/
  titelAngebbar : Bool
  /-- Der Geklagte besitzt auf unredliche oder unrechtmäßige Weise (§ 373). -/
  unredlichOderUnrechtmaessig : Bool
  /-- Der Geklagte vermag keinen oder nur einen verdächtigen Vormann anzugeben (§ 373). -/
  vormannFehltOderVerdaechtig : Bool
  /-- Der Geklagte hat die Sache gegen Entgelt erhalten (§ 373). -/
  entgeltlich : Bool
  /-- Wertung: Der Titel des Geklagten ist im Übrigen (außerhalb der Fälle des § 373) schwächer als der des Klägers. -/
  titelImUebrigenSchwaecher : Wertung
  /-- Wertung: Der Titel des Geklagten ist im Übrigen gleich stark wie der des Klägers (§ 374). -/
  titelImUebrigenGleich : Wertung
  deriving DecidableEq, Repr

/-- § 373: Einer der drei Fälle, in denen der Geklagte dem Kläger weichen muss: unredlicher oder unrechtmäßiger Besitz, kein oder nur ein verdächtiger Vormann, Entgelt nur beim Kläger. -/
def weichenGrund373 (k : Klaeger) (g : Geklagter) : Bool :=
  g.unredlichOderUnrechtmaessig || g.vormannFehltOderVerdaechtig || (k.entgeltlich && !g.entgeltlich)

/-- § 372: Ist der Titel des Geklagten schwächer als der des Klägers? Kein angebbarer Titel („keinen … Titel seines Besitzes anzugeben vermag“) oder ein Fall des § 373: `ja`; sonst die Wertung des Titelvergleichs. -/
def beklagterSchwaecher (k : Klaeger) (g : Geklagter) : Wertung :=
  if !g.titelAngebbar || weichenGrund373 k g then ja else g.titelImUebrigenSchwaecher

/-- § 372: Der Kläger, der den Eigentumsbeweis nicht führt, aber den gültigen Titel und die echte Art dargetan hat, wird gegenüber dem Besitzer ohne oder mit schwächerem Titel für den wahren Eigentümer gehalten. -/
def vermutungNach372 (k : Klaeger) (g : Geklagter) : Wertung :=
  und (ofBool (k.titelDargetan && k.echteArtDargetan)) (beklagterSchwaecher k g)

/-- **Befund (§ 372 „den gültigen Titel“):** Ohne dargetanen Titel gibt es keine Vermutung, auch nicht gegen einen Besitzer ohne Titel. -/
theorem ohne_titel_keine_vermutung (k : Klaeger) (g : Geklagter) (h : k.titelDargetan = false) : vermutungNach372 k g = nein := by
  simp [vermutungNach372, h, Wertung.und, ofBool]

/-- **Befund (§ 372 „die echte Art“):** Ohne dargetane echte Art des Erwerbs gibt es keine Vermutung. -/
theorem ohne_art_keine_vermutung (k : Klaeger) (g : Geklagter) (h : k.echteArtDargetan = false) : vermutungNach372 k g = nein := by
  simp [vermutungNach372, h, Wertung.und, ofBool]

/-- § 373: Der Geklagte muss dem Kläger weichen, wenn der Kläger Titel und echte Art dargetan hat („Wenn also“, Anschluss an § 372) und einer der drei Fälle vorliegt. -/
def muessWeichen373 (k : Klaeger) (g : Geklagter) : Wertung :=
  und (ofBool (k.titelDargetan && k.echteArtDargetan)) (ofBool (weichenGrund373 k g))

/-- **Befund (§ 373 „oder“):** Jeder der drei Fälle genügt allein. -/
theorem jeder_weichengrund_genuegt (k : Klaeger) (g : Geklagter) (hk : k.titelDargetan = true ∧ k.echteArtDargetan = true) :
    (g.unredlichOderUnrechtmaessig = true → muessWeichen373 k g = ja) ∧
    (g.vormannFehltOderVerdaechtig = true → muessWeichen373 k g = ja) ∧
    (k.entgeltlich = true → g.entgeltlich = false → muessWeichen373 k g = ja) := by
  obtain ⟨h1, h2⟩ := hk
  refine ⟨?_, ?_, ?_⟩ <;> intro h <;> simp_all [muessWeichen373, weichenGrund373, Wertung.und, ofBool]

/-- **Befund (§ 373 „ohne Entgeld … der Kläger aber gegen Entgeld“):** Haben beide die Sache gegen Entgelt oder beide ohne Entgelt erhalten (und liegt kein anderer Fall vor), ist das Entgelt kein Grund zu weichen. -/
theorem entgelt_beidseitig_kein_grund (k : Klaeger) (g : Geklagter) (h1 : g.unredlichOderUnrechtmaessig = false)
    (h2 : g.vormannFehltOderVerdaechtig = false) (h3 : k.entgeltlich = g.entgeltlich) : weichenGrund373 k g = false := by
  cases hk : k.entgeltlich <;> cases hg : g.entgeltlich <;> simp_all [weichenGrund373]

/-- **Befund (§ 373 „Wenn also“):** Wo der Geklagte nach § 373 weichen muss, wird der Kläger nach § 372 für den Eigentümer gehalten. -/
theorem weichen373_bedeutet_vermutung (k : Klaeger) (g : Geklagter) (h : muessWeichen373 k g = ja) : vermutungNach372 k g = ja := by
  simp only [muessWeichen373, vermutungNach372, beklagterSchwaecher] at *
  cases ht : k.titelDargetan <;> cases ha : k.echteArtDargetan <;> cases hw : weichenGrund373 k g <;>
    simp_all [Wertung.und, ofBool]

/-- § 374: Gleicher Titel des echten Besitzes beider: dem Geklagten gebührt der Vorzug. Gleich ist der Titel nur, wenn der Geklagte einen angeben kann, der Kläger Titel und Art dargetan hat und der Geklagte im Titelvergleich
    nicht schwächer ist. -/
def vorrangBeklagter374 (k : Klaeger) (g : Geklagter) : Wertung :=
  und (ofBool (k.titelDargetan && k.echteArtDargetan && g.titelAngebbar)) (und g.titelImUebrigenGleich (nicht (beklagterSchwaecher k g)))

/-- **Befund (§§ 372, 374):** Vermutung für den Kläger und Vorrang des Geklagten schließen einander aus: Steht die Vermutung fest, steht der Vorrang nicht fest. -/
theorem vermutung_und_vorrang_schliessen_sich_aus (k : Klaeger) (g : Geklagter) (h : vermutungNach372 k g = ja) :
    vorrangBeklagter374 k g = nein := by
  simp only [vermutungNach372, vorrangBeklagter374] at *
  cases ht : k.titelDargetan <;> cases ha : k.echteArtDargetan <;> cases hg : g.titelAngebbar <;>
    cases hb : beklagterSchwaecher k g <;> cases hgl : g.titelImUebrigenGleich <;> simp_all [Wertung.und, Wertung.nicht, ofBool]

/-- **Beispiel (RS0010948, § 374):** Zwei Mieter streiten um dieselbe Wohnung; beide haben einen gültigen Mietvertrag und die Wohnung auf echte Art erhalten, beide gegen Entgelt, der Beklagte ist Wohnungsinhaber, sein Titel ist gleich
    stark. Dem Wohnungsinhaber gebührt der Vorzug, eine Vermutung für den Kläger gibt es nicht. -/
theorem beispiel_zwei_mieter :
    vorrangBeklagter374 ⟨true, true, true⟩ ⟨true, false, false, true, nein, ja⟩ = ja ∧
    vermutungNach372 ⟨true, true, true⟩ ⟨true, false, false, true, nein, ja⟩ = nein := by
  decide

/-- **Beispiele (§§ 372, 373 Grenzfälle beidseitig):** Ein Geklagter ohne angebbaren Titel unterliegt; ein Geklagter mit verdächtigem Vormann ebenso; hat er einen Titel, redlich, gegen Entgelt wie der Kläger, und ist sein Titel nach der
    Wertung nicht schwächer, wird der Kläger nicht für den Eigentümer gehalten; ist die Wertung offen, bleibt es offen. -/
theorem beispiele_372_373 :
    vermutungNach372 ⟨true, true, true⟩ ⟨false, false, false, true, nein, nein⟩ = ja ∧
    vermutungNach372 ⟨true, true, true⟩ ⟨true, false, true, true, nein, nein⟩ = ja ∧
    vermutungNach372 ⟨true, true, true⟩ ⟨true, false, false, true, nein, nein⟩ = nein ∧
    vermutungNach372 ⟨true, true, true⟩ ⟨true, false, false, true, offen, offen⟩ = offen ∧
    muessWeichen373 ⟨true, true, true⟩ ⟨true, false, false, false, nein, nein⟩ = ja ∧
    muessWeichen373 ⟨true, true, false⟩ ⟨true, false, false, false, nein, nein⟩ = nein := by
  decide

/-! ## Die Lesarten der actio Publiciana (Spannung) -/

/-- Wer die Klage aus dem vermuteten Eigentum erheben will. -/
inductive Anspruchsteller where
  /-- Wer behauptet, Eigentum erworben zu haben (Wortlaut des § 372). -/
  | erwerber
  /-- Der Hauptbestandnehmer (RS0106815: Rechtsbesitzer wie der Mieter). -/
  | hauptbestandnehmer
  /-- Der Unterbestandnehmer (RS0011017: kein publizianischer Rechtsschutz). -/
  | unterbestandnehmer
  deriving DecidableEq, Repr

/-- Die Lesarten zu § 372 und dem Kreis der Berechtigten (siehe Spannungen im Dateikopf). -/
inductive Lesart372 where
  /-- Wortlaut: Nur der Erwerber des Eigentums. -/
  | wortlaut
  /-- OGH RS0106815 und RS0011017: Auch der Hauptbestandnehmer, nie der Unterbestandnehmer. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 372 mit RS0106815 und RS0011017: Kann der Anspruchsteller die Klage aus dem vermuteten Eigentum (actio Publiciana) erheben? -/
def publicianaMoeglich (l : Lesart372) (a : Anspruchsteller) : Bool :=
  match l, a with
  | _, .erwerber => true
  | .wortlaut, _ => false
  | .rechtsprechung, .hauptbestandnehmer => true
  | .rechtsprechung, .unterbestandnehmer => false

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau beim Hauptbestandnehmer auseinander. -/
theorem lesarten_weichen_ab_gdw (a : Anspruchsteller) :
    publicianaMoeglich .wortlaut a ≠ publicianaMoeglich .rechtsprechung a ↔ a = .hauptbestandnehmer := by
  cases a <;> decide

/-- **Befund (RS0011017):** Dem Unterbestandnehmer steht die Klage in keiner Lesart zu. -/
theorem unterbestandnehmer_nie (l : Lesart372) : publicianaMoeglich l .unterbestandnehmer = false := by
  cases l <;> rfl

/-! ## § 375: Auktorbenennung -/

/-- § 375: Wer eine Sache in fremdem Namen besitzt (`inFremdemNamen`; nach RS0109370 mit §§ 22 bis 25 ZPO auch, wer im Namen eines Dritten ein dingliches Recht ausübt), schützt sich gegen die Eigentumsklage, indem er seinen
    Vormann namhaft macht (`namhaft`) und sich darüber ausweist (`ausgewiesen`). -/
def schutz375 (inFremdemNamen namhaft ausgewiesen : Bool) : Bool :=
  inFremdemNamen && namhaft && ausgewiesen

/-- **Befund (§ 375):** Der Schutz besteht genau dann, wenn der Besitzer in fremdem Namen besitzt, den Vormann nennt und sich ausweist. -/
theorem schutz375_gdw (a b c : Bool) : schutz375 a b c = true ↔ (a = true ∧ b = true ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> decide

/-- **Befund (§ 375 „und sich darüber ausweiset“):** Wer den Vormann nur nennt, ohne sich auszuweisen, ist nicht geschützt. -/
theorem ohne_ausweis_kein_schutz (a : Bool) : schutz375 a true false = false := by
  cases a <;> rfl

/-- **Befund (§ 374):** Fehlt dem Kläger der dargetane Titel oder die dargetane echte Art, oder kann der Geklagte keinen Titel angeben, hat der Geklagte keinen Vorrang nach § 374. -/
theorem ohne_voraussetzung_kein_vorrang (k : Klaeger) (g : Geklagter)
    (h : (k.titelDargetan && k.echteArtDargetan && g.titelAngebbar) = false) : vorrangBeklagter374 k g = nein := by
  simp [vorrangBeklagter374, h, Wertung.und, ofBool]

/-- **Befund (§ 372 Satz 1):** Ein Erwerber kann die Klage aus dem vermuteten Eigentum in jeder Lesart erheben. -/
theorem erwerber_immer_publiciana (l : Lesart372) : publicianaMoeglich l .erwerber = true := by
  cases l <;> rfl

end AustrianLawLean.ABGB.EigentumsklageTitel
