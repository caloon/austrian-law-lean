import AustrianLawLean.Grundlagen.Wertung

/-!
# Untergang der Sache, Tod, Zeitablauf und Wiedereinsetzung (§§ 1447 bis 1450 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1447 (`NOR12019193`), § 1448 (`NOR12019194`), § 1449 (`NOR12019195`), § 1450 (`NOR12019196`). Entsagung und Vereinigung (§§ 1444 bis 1446) stehen in `ABGB.ErloeschenVereinigung`; die Verjährung (§§ 1451 ff.) steht in `ABGB.Verjaehrung`; die Unmöglichkeit beim Vertragsschluss (§ 878) in `ABGB.Unmoeglichkeit`.

Zitate:
* **§ 1447 ABGB (Untergang der Sache):** „Der zufällige gänzliche Untergang einer bestimmten Sache hebt alle Verbindlichkeit, selbst die, den Werth derselben zu vergüten, auf. Dieser Grundsatz gilt auch für diejenigen Fälle, in welchen die Erfüllung der Verbindlichkeit, oder die Zahlung einer Schuld durch einen andern Zufall unmöglich wird. In jedem Falle muß aber der Schuldner das, was er um die Verbindlichkeit in Erfüllung zu bringen, erhalten hat, zwar gleich einem redlichen Besitzer, jedoch auf solche Art zurückstellen oder vergüten, daß er aus dem Schaden des Andern keinen Gewinn zieht.“
* **§ 1448 ABGB (Tod):** „Durch den Tod erlöschen nur solche Rechte und Verbindlichkeiten, welche auf die Person eingeschränkt sind, oder die bloß persönliche Handlungen des Verstorbenen betreffen.“
* **§ 1449 ABGB (Verlauf der Zeit):** „Rechte und Verbindlichkeiten erlöschen auch durch den Verlauf der Zeit, worauf sie durch einen letzten Willen, Vertrag, richterlichen Ausspruch, oder durch das Gesetz beschränkt sind. Auf welche Art sie durch die von dem Gesetze bestimmte Verjährung aufgehoben werden, wird in dem folgenden Hauptstücke festgesetzt.“
* **§ 1450 ABGB (Einsetzung in den vorigen Stand):** „Die bürgerlichen Gesetze, nach welchen widerrechtliche Handlungen und Geschäfte, wenn die Verjährung nicht im Wege steht, unmittelbar bestritten werden können, gestatten keine Einsetzung in den vorigen Stand. Die zum gerichtlichen Verfahren gehörigen Fälle der Einsetzung in den vorigen Stand, sind in der Gerichtsordnung bestimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1447"` (155 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1448"` (3 Treffer, alle gelesen), `"ABGB §1449"` (1 Treffer), `"ABGB §1450"` (1 Treffer). Nicht abgefragt: die übrigen 145 Treffer zu § 1447, VwGH und VfGH.
* **§ 1447, OGH RS0109496** (`ECLI:AT:OGH0002:1998:RS0109496`, 17 Entscheidungen, zuletzt 2024): »Unmöglichkeit oder Unerlaubtheit im Sinne des § 1447 ABGB bedeutet, dass der Leistung ein dauerhaftes Hindernis entgegensteht. […] Besteht jedoch eine ernst zu nehmende, irgendwie ins Gewicht fallende Chance, dass diese zumindest zu einem späteren Zeitpunkt wieder möglich sein wird, so liegt nicht Unmöglichkeit, sondern Verzug vor.« Das Modell führt es (`dauerhaft`, `verzug_kein_erloeschen`).
* **§ 1447, OGH RS0034104** (`ECLI:AT:OGH0002:1982:RS0034104`, 18 Entscheidungen, zuletzt 2025): »Ob die Unmöglichkeit der Leistung als eine dauernde (endgültige) anzusehen ist, ist zum Teil reine Tatfrage, zum Teil aber auch ein Wertungsproblem.« Das Modell führt die Dauerhaftigkeit als Wertung.
* **§ 1447, OGH RS0034223** (`ECLI:AT:OGH0002:1979:RS0034223`, 26 Entscheidungen, zuletzt 2026): »Der sich auf die Unmöglichkeit gemäß § 1447 ABGB Berufende hat die Unmöglichkeit der von ihm verlangten Leistung zu behaupten und zu beweisen […]«. **RS0034226** (`ECLI:AT:OGH0002:1979:RS0034226`, 9 Entscheidungen, zuletzt 2026): »Es ist Sache des Beklagten, die Unmöglichkeit der von ihm verlangten Leistung zu behaupten und zu beweisen.« Das ist Beweislast im Verfahren und nicht modelliert.
* **§ 1447, OGH RS0016403** (`ECLI:AT:OGH0002:1954:RS0016403`, 22 Entscheidungen, zuletzt 2024): »Der Umstand, dass die Sache sich in dritter Hand befindet, macht die Beschaffung an sich noch nicht unmöglich.« **RS0016423** (`ECLI:AT:OGH0002:1985:RS0016423`, 41 Entscheidungen, zuletzt 2026): Eine Verurteilung zur Leistung setze eine ernst zu nehmende Chance voraus, dass die Leistung später erbracht werden kann. **RS0018446** (`ECLI:AT:OGH0002:1951:RS0018446`, 13 Entscheidungen, zuletzt 2025): Der Herausgabeanspruch, dessen Erfüllung durch einen vom Schuldner zu vertretenden Umstand unmöglich wird, verwandle sich nach herrschender Lehre in einen Schadenersatzanspruch. Das Modell führt es als ‚nicht zufällig‘ (`zufaellig`) und trifft dafür keine Aussage.
* **§ 1447, OGH RS0011210, RS0106431, RS0123493** (je gelesen): relative Leistungsunmöglichkeit (RS0011210, siehe `ABGB.Unmoeglichkeit`), unvertretbare Handlungen im Exekutionsverfahren (RS0106431), Zuständigkeit bei Rückabwicklung (RS0123493). Nicht modelliert.
* **§ 1448, OGH RS0028100** (`ECLI:AT:OGH0002:1968:RS0028100`, 4 Entscheidungen, zuletzt 2014): »Der Urlaubsanspruch in natura ist höchstpersönlich; der Geldanspruch auf Urlaubsentschädigung hingegen ist übertragbar und vererblich.« Das Modell führt es als Beispiel (`tod_beispiele`). **RFE0100032** (LG Feldkirch, 2015) und **RS0010332** (OGH, 1954) betreffen die Haftung der Erben des Verfahrenshilfeempfängers und Preisregelung; nicht modelliert.
* **§ 1449, OGH RS0012167** (`ECLI:AT:OGH0002:1975:RS0012167`, 4 Entscheidungen, zuletzt 2000): »Dieser Endigungsgrund ist aber nur wirksam, wenn die zeitliche Beschränkung aus den öffentlichen Büchern ersichtlich, oder, soferne dies nicht der Fall ist, dem Servitutsberechtigten beim Erwerb der Servitut aus anderen Umständen bekannt war oder bei Anwendung pflichtgemässer Sorgfalt bekannt sein konnte […]«. Siehe Spannungen.
* **§ 1450, OGH RS0007134** (`ECLI:AT:OGH0002:1978:RS0007134`, 20 Entscheidungen, zuletzt 2021): »Das dem Prozessrecht angehörende Institut der Wiedereinsetzung in den vorigen Stand ist nach einhelliger Lehre ein Rechtsbehelf gegen die Folgen prozessualer Rechtsversäumnisse; im Bereich des materiellen Rechts ist hingegen schon nach dem klaren Wortlaut des § 1450 ABGB jede Wiedereinsetzung ausgeschlossen.« Das Modell führt es (`wiedereinsetzung`).

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1447 sagt ‚zufällig‘ und ‚unmöglich wird‘; Zufall, gänzlicher Untergang und Bestimmtheit der Sache sind im Modell Tatsachen. Was ‚Unmöglichkeit‘ heißt, regelt der Wortlaut nicht; nach RS0109496 ist es ein dauerhaftes Hindernis, sonst liegt Verzug vor. Das Modell führt die Dauerhaftigkeit als Wertung (`dauerhaft`) und folgt darin der Rechtsprechung.
* § 1447 Satz 3 sagt ‚gleich einem redlichen Besitzer‘ und ‚keinen Gewinn‘; das Modell führt nur die Pflicht, nicht ihr Maß.
* § 1448 sagt ‚nur solche Rechte und Verbindlichkeiten‘; der Wortlaut nennt eine notwendige Bedingung des Erlöschens, nicht, dass alle solche Rechte erlöschen. Das Modell führt es als ‚kommt in Betracht‘.
* § 1449 Satz 2 verweist für die Verjährung auf das folgende Hauptstück (§§ 1451 ff.).

### § 1449: Befristete Dienstbarkeit nur bei Ersichtlichkeit oder Kenntnis
**Art:** Einschränkung

**Wortlaut:** § 1449 „Rechte und Verbindlichkeiten erlöschen auch durch den Verlauf der Zeit, worauf sie durch einen letzten Willen, Vertrag, richterlichen Ausspruch, oder durch das Gesetz beschränkt sind.“ (`NOR12019195`)

**Rechtsprechung:** OGH RS0012167 (zuletzt 2000): »Dieser Endigungsgrund ist aber nur wirksam, wenn die zeitliche Beschränkung aus den öffentlichen Büchern ersichtlich, oder, soferne dies nicht der Fall ist, dem Servitutsberechtigten beim Erwerb der Servitut aus anderen Umständen bekannt war oder bei Anwendung pflichtgemässer Sorgfalt bekannt sein konnte […]«

**Modell:** Der Wortlaut lässt jede Befristung durch Vertrag, letzten Willen, richterlichen Ausspruch oder Gesetz wirken; die Rechtsprechung verlangt bei einer Dienstbarkeit Ersichtlichkeit oder Kenntnis. Beide Lesarten sind als `Lesart1449` geführt (`lesarten_1449_weichen_ab_gdw`, `befristung_beispiele`).

## Befunde

* **§ 1447: Der zufällige Untergang einer bestimmten Sache hebt die Verbindlichkeit auf; bei anderem Zufall nur, wenn die Unmöglichkeit dauerhaft ist; bei bloßem Verzug nicht; was der Schuldner zur Erfüllung erhalten hat, ist zurückzustellen (`nicht_zufaellig_nicht_erfasst`, `untergang_hebt_auf`, `anderer_zufall_folgt_dauerhaftigkeit`, `verzug_kein_erloeschen`, `rueckstellung_nur_wenn_erloschen`, `ohne_erhalt_keine_rueckstellung`).**
* **§ 1448: Durch den Tod erlöschen nur Rechte und Verbindlichkeiten, die auf die Person eingeschränkt sind oder bloß persönliche Handlungen betreffen; alle anderen bestehen sicher fort (`erloeschen_gdw`, `fortbestand_sicher`).**
* **§ 1449: Eine befristete Berechtigung erlischt mit dem Fristende, ohne Befristung nie; bei der Dienstbarkeit verlangt die Rechtsprechung zusätzlich Ersichtlichkeit oder Kenntnis (`erlischt_nur_befristet`, `erlischt_ab_fristende`, `lesarten_1449_weichen_ab_gdw`).**
* **§ 1450: Im bürgerlichen Recht gibt es keine Einsetzung in den vorigen Stand; für das Verfahren verweist die Norm auf die Gerichtsordnung (`wiedereinsetzung_materiell_nie`).**
* **Nicht-Leerheit:** `untergang_beispiele`, `tod_beispiele`, `befristung_beispiele` erreichen jeden Ausgang.

**Annahmen:** (1) Alle Tatsachen sind Eingaben. (2) § 1447 trifft für nicht zufällige Fälle keine Aussage (`offen`): Dort gilt die Rechtsprechung zur Unmöglichkeit mit Schadenersatz (RS0018446), die das Modell nicht abbildet. (3) Beim Untergang einer bestimmten Sache ist die Dauerhaftigkeit selbstverständlich; bei anderem Zufall folgt das Ergebnis der Wertung der Dauerhaftigkeit (`ja` für dauerhaft, `nein` für bloßen Verzug, `offen` für ungeklärt). (4) Die Rückstellungspflicht nach Satz 3 besteht bei erloschener Verbindlichkeit, wenn der Schuldner etwas erhalten hat; ihr Maß ist nicht modelliert. (5) Das Fristende ist der erste Tag, an dem das Recht nicht mehr besteht; die Berechnung der Frist (§ 902 ABGB) ist nicht modelliert. (6) Die Aussage des § 1450 ‚Die bürgerlichen Gesetze […] gestatten keine Einsetzung in den vorigen Stand‘ gilt für das materielle Recht (RS0007134); das Verfahren steht in der Gerichtsordnung, das Modell liefert dort `offen`.

## Nicht modelliert

* § 1447: Das Maß der Rückstellung (‚gleich einem redlichen Besitzer‘, ‚keinen Gewinn‘), die Beweislast (RS0034223, RS0034226), die Unmöglichkeit durch Weigerung eines Dritten (RS0016403, RS0016423), der Schadenersatz bei vertretbarem Umstand (RS0018446), die relative Unmöglichkeit (RS0011210), Exekutionsrecht (RS0106431), Zuständigkeit (RS0123493), die 145 nicht abgefragten Treffer.
* § 1448: Die Erbfolge in Rechte und Verbindlichkeiten, die Haftung der Erben (RFE0100032), die Unterscheidung nach einzelnen Rechten, die Preisregelung (RS0010332).
* § 1449: Die Verjährung nach den §§ 1451 ff., die Fristberechnung, die auflösende Bedingung als Endigungsgrund (§ 527 ABGB nur als Verweis in RS0012167).
* § 1450: Wiedereinsetzung im gerichtlichen Verfahren (Gerichtsordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1447–1450 ABGB, OGH RS0109496, RS0034104, RS0034223, RS0034226 | `nicht_zufaellig_nicht_erfasst`, `untergang_hebt_auf`, `anderer_zufall_folgt_dauerhaftigkeit`, `verzug_kein_erloeschen`

namespace AustrianLawLean.ABGB.ErloeschenUntergang

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 1447 ABGB: Untergang der Sache -/

/-- Die Lage nach § 1447. Keine Voreinstellungen. -/
structure Untergang where
  /-- Der Untergang oder die Unmöglichkeit ist zufällig, also vom Schuldner nicht zu vertreten. -/
  zufaellig : Bool
  /-- Es geht um eine bestimmte Sache. -/
  bestimmteSache : Bool
  /-- Die Sache ist gänzlich untergegangen. -/
  gaenzlicherUntergang : Bool
  /-- Die Erfüllung oder Zahlung ist durch einen anderen Zufall unmöglich geworden (Satz 2). -/
  andererZufall : Bool
  /-- Das Hindernis ist dauerhaft (RS0109496; Wertung, RS0034104). -/
  dauerhaft : Wertung

/-- § 1447 Satz 1 und 2: Erlischt die Verbindlichkeit? `offen` heißt: Die Norm trifft keine Aussage (nicht zufällig, oder weder Untergang noch anderer Zufall) oder die Dauerhaftigkeit ist ungeklärt. -/
def Untergang.erlischt (a : Untergang) : Wertung :=
  if !a.zufaellig then .offen
  else if a.bestimmteSache && a.gaenzlicherUntergang then .ja
  else if a.andererZufall then a.dauerhaft
  else .offen

/-- § 1447 Satz 3: Ist das Erhaltene zurückzustellen oder zu vergüten? Nur, wenn die Verbindlichkeit erlischt und der Schuldner etwas erhalten hat. -/
def Untergang.rueckstellung (a : Untergang) (hatErhalten : Bool) : Wertung :=
  Wertung.und a.erlischt (Wertung.ofBool hatErhalten)

/-- Ein Fall: zufälliger gänzlicher Untergang einer bestimmten Sache. -/
def beispielUntergang : Untergang :=
  { zufaellig := true, bestimmteSache := true, gaenzlicherUntergang := true, andererZufall := false, dauerhaft := .offen }

/-- **Befund (§ 1447):** Ist der Untergang nicht zufällig, trifft § 1447 keine Aussage. -/
theorem nicht_zufaellig_nicht_erfasst (a : Untergang) (h : a.zufaellig = false) : a.erlischt = .offen := by
  simp [Untergang.erlischt, h]

/-- **Befund (§ 1447 Satz 1):** Der zufällige gänzliche Untergang einer bestimmten Sache hebt die Verbindlichkeit auf, unabhängig von der Dauerhaftigkeitswertung. -/
theorem untergang_hebt_auf (a : Untergang) (hz : a.zufaellig = true) (hb : a.bestimmteSache = true)
    (hg : a.gaenzlicherUntergang = true) : a.erlischt = .ja := by
  simp [Untergang.erlischt, hz, hb, hg]

/-- **Befund (§ 1447 Satz 2):** Bei anderem Zufall folgt das Ergebnis der Dauerhaftigkeit: dauerhaft hebt auf, bloßer Verzug nicht. -/
theorem anderer_zufall_folgt_dauerhaftigkeit (a : Untergang) (hz : a.zufaellig = true) (hu : (a.bestimmteSache && a.gaenzlicherUntergang) = false)
    (ha : a.andererZufall = true) : a.erlischt = a.dauerhaft := by
  simp [Untergang.erlischt, hz, hu, ha]

/-- **Befund (RS0109496):** Bei bloßem Verzug (kein dauerhaftes Hindernis) erlischt die Verbindlichkeit nicht. -/
theorem verzug_kein_erloeschen :
    { beispielUntergang with gaenzlicherUntergang := false, andererZufall := true, dauerhaft := .nein }.erlischt = .nein := by
  decide

/-- **Befund (§ 1447 Satz 3):** Zurückzustellen ist nur, wenn die Verbindlichkeit erlischt und der Schuldner etwas erhalten hat. -/
theorem rueckstellung_nur_wenn_erloschen (a : Untergang) (e : Bool) (h : a.rueckstellung e = .ja) : a.erlischt = .ja ∧ e = true := by
  unfold Untergang.rueckstellung at h
  cases hw : a.erlischt <;> cases e <;> simp_all [Wertung.und, Wertung.ofBool]

/-- **Befund (§ 1447 Satz 3):** Hat der Schuldner nichts erhalten, gibt es nichts zurückzustellen. -/
theorem ohne_erhalt_keine_rueckstellung (a : Untergang) (h : a.erlischt ≠ .nein) : a.rueckstellung false = .nein := by
  unfold Untergang.rueckstellung
  cases hw : a.erlischt <;> simp_all [Wertung.und, Wertung.ofBool]

/-! ## § 1448 ABGB: Tod -/

/-- Die Lage nach § 1448. Keine Voreinstellungen. -/
structure Recht where
  /-- Das Recht oder die Verbindlichkeit ist auf die Person eingeschränkt. -/
  aufPersonEingeschraenkt : Bool
  /-- Es betrifft bloß persönliche Handlungen des Verstorbenen. -/
  betrifftPersoenlicheHandlungen : Bool
  deriving DecidableEq, Repr

/-- § 1448: Kommt ein Erlöschen durch den Tod in Betracht? -/
def Recht.erloeschenKommtInBetracht (r : Recht) : Bool := r.aufPersonEingeschraenkt || r.betrifftPersoenlicheHandlungen

/-- **Befund (§ 1448):** Ein Erlöschen durch den Tod kommt genau dann in Betracht, wenn eines der beiden Merkmale vorliegt. -/
theorem erloeschen_gdw (r : Recht) :
    r.erloeschenKommtInBetracht = true ↔ r.aufPersonEingeschraenkt = true ∨ r.betrifftPersoenlicheHandlungen = true := by
  simp [Recht.erloeschenKommtInBetracht]

/-- **Befund (§ 1448):** Ohne beide Merkmale besteht das Recht oder die Verbindlichkeit sicher fort. -/
theorem fortbestand_sicher (r : Recht) (h1 : r.aufPersonEingeschraenkt = false) (h2 : r.betrifftPersoenlicheHandlungen = false) :
    r.erloeschenKommtInBetracht = false := by
  simp [Recht.erloeschenKommtInBetracht, h1, h2]

/-! ## § 1449 ABGB: Verlauf der Zeit -/

/-- Worauf die Befristung beruht. -/
inductive Befristung where
  /-- Letzter Wille. -/
  | letzterWille
  /-- Vertrag. -/
  | vertrag
  /-- Richterlicher Ausspruch. -/
  | richterlicherAusspruch
  /-- Gesetz. -/
  | gesetz
  /-- Keine Befristung. -/
  | keine
  deriving DecidableEq, Repr

/-- Wie § 1449 gelesen wird. -/
inductive Lesart1449 where
  /-- Nur der Wortlaut. -/
  | wortlaut
  /-- Mit der Rechtsprechung: bei Dienstbarkeiten nur bei Ersichtlichkeit oder Kenntnis (RS0012167). -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Die Lage nach § 1449. Keine Voreinstellungen. -/
structure Zeitablauf where
  /-- Worauf die Befristung beruht. -/
  befristung : Befristung
  /-- Der erste Tag, an dem das Recht nicht mehr besteht. -/
  fristende : Nat
  /-- Der heutige Tag. -/
  heute : Nat
  /-- Es geht um eine Dienstbarkeit. -/
  istDienstbarkeit : Bool
  /-- Die zeitliche Beschränkung ist aus den öffentlichen Büchern ersichtlich. -/
  ausBuechernErsichtlich : Bool
  /-- Die Beschränkung war dem Berechtigten bekannt oder bei pflichtgemäßer Sorgfalt erkennbar. -/
  demBerechtigtenBekannt : Bool
  deriving DecidableEq, Repr

/-- Ist das Recht durch Befristung beschränkt? -/
def Befristung.beschraenkt : Befristung → Bool
  | .keine => false
  | _ => true

/-- § 1449: Erlischt das Recht durch den Verlauf der Zeit? -/
def Zeitablauf.erlischt (l : Lesart1449) (a : Zeitablauf) : Bool :=
  a.befristung.beschraenkt && decide (a.fristende ≤ a.heute) &&
    (match l with
     | .wortlaut => true
     | .mitRechtsprechung => !a.istDienstbarkeit || a.ausBuechernErsichtlich || a.demBerechtigtenBekannt)

/-- **Befund (§ 1449):** Ohne Befristung erlischt das Recht nach keiner Lesart durch Zeitablauf. -/
theorem erlischt_nur_befristet (l : Lesart1449) (a : Zeitablauf) (h : a.befristung = .keine) : a.erlischt l = false := by
  simp [Zeitablauf.erlischt, h, Befristung.beschraenkt]

/-- **Befund (§ 1449, Wortlaut, Grenze):** Nach dem Wortlaut erlischt das befristete Recht genau ab dem Fristende. -/
theorem erlischt_ab_fristende (a : Zeitablauf) (h : a.befristung.beschraenkt = true) :
    a.erlischt .wortlaut = true ↔ a.fristende ≤ a.heute := by
  simp [Zeitablauf.erlischt, h]

/-- **Befund (Lesarten zu § 1449):** Bei befristeter, abgelaufener Berechtigung weichen die Lesarten genau dann ab, wenn es eine Dienstbarkeit ist, die weder ersichtlich noch dem Berechtigten bekannt war. -/
theorem lesarten_1449_weichen_ab_gdw (a : Zeitablauf) (h : a.befristung.beschraenkt = true) (hf : a.fristende ≤ a.heute) :
    a.erlischt .wortlaut ≠ a.erlischt .mitRechtsprechung ↔
      a.istDienstbarkeit = true ∧ a.ausBuechernErsichtlich = false ∧ a.demBerechtigtenBekannt = false := by
  cases hd : a.istDienstbarkeit <;> cases he : a.ausBuechernErsichtlich <;> cases hk : a.demBerechtigtenBekannt <;>
    simp [Zeitablauf.erlischt, h, hf, hd, he, hk]

/-! ## § 1450 ABGB: Einsetzung in den vorigen Stand -/

/-- § 1450: Gibt es eine Einsetzung in den vorigen Stand? Im materiellen Recht nein; für das gerichtliche Verfahren verweist die Norm auf die Gerichtsordnung (`offen`). -/
def wiedereinsetzung (materiellRechtlich : Bool) : Wertung := if materiellRechtlich then .nein else .offen

/-- **Befund (§ 1450, RS0007134):** Im materiellen Recht ist die Wiedereinsetzung ausgeschlossen. -/
theorem wiedereinsetzung_materiell_nie : wiedereinsetzung true = .nein ∧ wiedereinsetzung false = .offen := by
  decide

/-- **Befund (Nicht-Leerheit):** Der Untergang erreicht jeden Ausgang. -/
theorem untergang_beispiele :
    beispielUntergang.erlischt = .ja ∧ beispielUntergang.rueckstellung true = .ja ∧ beispielUntergang.rueckstellung false = .nein ∧
    { beispielUntergang with zufaellig := false }.erlischt = .offen ∧
    { beispielUntergang with gaenzlicherUntergang := false }.erlischt = .offen ∧
    { beispielUntergang with gaenzlicherUntergang := false, andererZufall := true, dauerhaft := .ja }.erlischt = .ja ∧
    { beispielUntergang with gaenzlicherUntergang := false, andererZufall := true, dauerhaft := .offen }.erlischt = .offen := by
  decide

/-- **Befund (Nicht-Leerheit, RS0028100):** Der Urlaubsanspruch in natura ist höchstpersönlich, der Geldanspruch auf Urlaubsentschädigung nicht. -/
theorem tod_beispiele :
    ({ aufPersonEingeschraenkt := true, betrifftPersoenlicheHandlungen := false } : Recht).erloeschenKommtInBetracht = true ∧
    ({ aufPersonEingeschraenkt := false, betrifftPersoenlicheHandlungen := false } : Recht).erloeschenKommtInBetracht = false := by
  decide

/-- **Befund (Nicht-Leerheit):** Die Befristung erreicht jeden Ausgang. -/
theorem befristung_beispiele :
    ({ befristung := .vertrag, fristende := 10, heute := 10, istDienstbarkeit := false, ausBuechernErsichtlich := false,
       demBerechtigtenBekannt := false } : Zeitablauf).erlischt .wortlaut = true ∧
    ({ befristung := .vertrag, fristende := 10, heute := 9, istDienstbarkeit := false, ausBuechernErsichtlich := false,
       demBerechtigtenBekannt := false } : Zeitablauf).erlischt .wortlaut = false ∧
    ({ befristung := .vertrag, fristende := 10, heute := 10, istDienstbarkeit := true, ausBuechernErsichtlich := false,
       demBerechtigtenBekannt := false } : Zeitablauf).erlischt .mitRechtsprechung = false ∧
    ({ befristung := .vertrag, fristende := 10, heute := 10, istDienstbarkeit := true, ausBuechernErsichtlich := true,
       demBerechtigtenBekannt := false } : Zeitablauf).erlischt .mitRechtsprechung = true := by
  decide

end AustrianLawLean.ABGB.ErloeschenUntergang
