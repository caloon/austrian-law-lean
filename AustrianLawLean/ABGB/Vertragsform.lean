import AustrianLawLean.Grundlagen.Wertung

/-!
# Form der Verträge: Formfreiheit, Formvorbehalt, Punktation und Schriftform (§§ 883, 884, 885, 886 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 883 (`NOR12018607`), § 884 (`NOR12018608`), § 885 (`NOR12018609`), § 886 (`NOR12018610`).

Zitate:
* **§ 883 ABGB:** „Ein Vertrag kann mündlich oder schriftlich; vor Gerichte oder außerhalb desselben; mit oder ohne Zeugen errichtet werden. Diese Verschiedenheit der Form macht, außer den im Gesetze bestimmten Fällen, in Ansehung der Verbindlichkeit keinen Unterschied.“
* **§ 884 ABGB:** „Haben die Parteien für einen Vertrag die Anwendung einer bestimmten Form vorbehalten, so wird vermutet, daß sie vor Erfüllung dieser Form nicht gebunden sein wollen.“
* **§ 885 ABGB:** „Ist zwar noch nicht die förmliche Urkunde, aber doch ein Aufsatz über die Hauptpunkte errichtet und von den Parteien unterfertigt worden (Punktation), so gründet auch schon ein solcher Aufsatz diejenigen Rechte und Verbindlichkeiten, welche darin ausgedrückt sind.“
* **§ 886 ABGB:** „Ein Vertrag, für den Gesetz oder Parteiwille Schriftlichkeit bestimmt, kommt durch die Unterschrift der Parteien oder, falls sie des Schreibens unkundig oder wegen Gebrechens unfähig sind, durch Beisetzung ihres gerichtlich oder notariell beglaubigten Handzeichens oder Beisetzung des Handzeichens vor zwei Zeugen, deren einer den Namen der Partei unterfertigt, zustande. Der schriftliche Abschluß des Vertrages wird durch gerichtliche oder notarielle Beurkundung ersetzt. Eine Nachbildung der eigenhändigen Unterschrift auf mechanischem Wege ist nur da genügend, wo sie im Geschäftsverkehr üblich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, jeweils die ersten zehn Treffer mit Text gelesen: `ris.py judikatur "ABGB §883"` (49 Treffer), `"ABGB §884"` (75 Treffer), `"ABGB §885"` (24 Treffer), `"ABGB §886"` (74 Treffer). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 883, OGH RS0033421** (`ECLI:AT:OGH0002:1988:RS0033421`, 5 Entscheidungen, zuletzt 2024): »Welche Rechtsfolgen an die Außerachtlassung der gesetzlichen Formgebote geknüpft sind, ist den einschlägigen Vorschriften entweder unmittelbar oder nach deren Sinn und Zweck zu entnehmen.« Das Modell hat dafür den Ausgang `formFehltFolgeNachFormvorschrift`: § 883 sagt nicht, dass der Vertrag ungültig ist.
* **§ 883, OGH RS0031424** (`ECLI:AT:OGH0002:1994:RS0031424`, 10 Entscheidungen, zuletzt 2022): »Jedes Formgebot ist auf seinen Zweck zu prüfen, wenn seine Reichweite in Frage steht.« **RS0017203** (`ECLI:AT:OGH0002:1987:RS0017203`, 4 Entscheidungen, zuletzt 2010): Die Rechtsfolgen der Nichteinhaltung der gesetzlichen Form müssten in jedem Einzelfall nach dem Zweck der Norm geprüft werden. Nicht modelliert.
* **§ 883, OGH RS0014572** (`ECLI:AT:OGH0002:1965:RS0014572`, 10 Entscheidungen, zuletzt 2025): Der Versicherungsvertrag könne auch formlos durch konkludente Handlungen zustande kommen. **RS0102904** (`ECLI:AT:OGH0002:1996:RS0102904`, 2 Entscheidungen, zuletzt 2011): Bei einer wegen Nichteinhaltung der Schriftform ungültigen Bürgschaftserklärung handle es sich um eine nur aus mangelnder Förmlichkeit ungültige Naturalobligation; die Zahlung heile den Formmangel. **RS0018295, RS0017176, RS0017108, RS0017182, RS0017193** (je gelesen): Form des Vorvertrags (RS0018295), Abtretung (RS0017176), Auftrag auf den Todesfall (RS0017108), Mietvertrag (RS0017182), Entgeltlichkeit (RS0017193). Nicht modelliert.
* **§ 884, OGH RS0017286** (`ECLI:AT:OGH0002:1960:RS0017286`, 36 Entscheidungen, zuletzt 2025): »Es ist trotz der Vermutung des § 884 ABGB möglich, dass die Parteien den Vertrag bereits mündlich bindend abgeschlossen haben und die über den Vertrag zu errichtende Urkunde nur deklarative Bedeutung haben soll; doch muss dies von dem dies Behauptenden bewiesen werden.« Das ist die Widerlegung im Modell (`vermutungWiderlegt`).
* **§ 884, OGH RS0038673** (`ECLI:AT:OGH0002:1956:RS0038673`, 109 Entscheidungen, zuletzt 2026): »Die Parteien können vom Formvorbehalt zwar nicht einseitig, wohl aber einverständlich abgehen, auch ohne Einhaltung der Schriftform und nicht nur ausdrücklich, sondern auch konkludent.« **RS0014378** (`ECLI:AT:OGH0002:1974:RS0014378`, 65 Entscheidungen, zuletzt 2025): Das einverständliche Abgehen von der vereinbarten Schriftform sei jederzeit ausdrücklich und stillschweigend möglich. Im Modell ist auch das Abgehen von der Form ein Grund der Widerlegung; die Form des Abgehens ist nicht modelliert.
* **§ 884, OGH RS0017217** (`ECLI:AT:OGH0002:1954:RS0017217`, 50 Entscheidungen, zuletzt 2026): »Haben sich die Parteien über den Kaufgegenstand und den Kaufpreis mündlich geeinigt und nur die schriftliche Ausfertigung in einverleibungsfähiger Form einem späteren Zeitpunkt vorbehalten, so liegt bereits ein perfekter Kaufvertrag und nicht erst ein Vorvertrag vor.« Das passt zur Widerlegung der Vermutung.
* **§ 884, OGH RS0017300, RS0017249, RS0017245, RS0017272, RS0031654, RS0017258** (je gelesen): gewillkürte Schriftform durch Unterschrift des Verpflichteten (RS0017300), gerichtlicher Vergleich (RS0017249), Ehepakte (RS0017245), Antragsformular und Vollmacht (RS0017272), Kündigung (RS0031654, RS0017258). Nicht modelliert.
* **§ 885, OGH RS0017160** (`ECLI:AT:OGH0002:1974:RS0017160`, 12 Entscheidungen, zuletzt 2026): »Eine Punktation liegt vor, wenn zwar noch nicht eine förmliche Urkunde, wohl aber ein Aufsatz über die Hauptpunkte des Vertrages errichtet und von den Parteien unterfertigt worden ist.« Weiter: Unter Hauptpunkten seien alle Punkte zu verstehen, worauf die Absicht der Parteien gerichtet ist, mögen diese auch nebensächlich erscheinen. Das Modell nimmt `aufsatzUeberHauptpunkte` als Tatsache.
* **§ 885, OGH RS0017187** (`ECLI:AT:OGH0002:1958:RS0017187`, 22 Entscheidungen, zuletzt 2026): Das Wesen der Punktation liege darin, dass nach dem Parteiwillen noch eine förmliche Urkunde errichtet werden soll, die die Punktation als bloßes Konzept des Vertrages ersetzen soll. **RS0108821** (`ECLI:AT:OGH0002:1997:RS0108821`, 6 Entscheidungen, zuletzt 2014): Die Punktation sei eine »unmittelbar verbindliche "Rumpfvereinbarung"«. **RS0038573** (`ECLI:AT:OGH0002:1965:RS0038573`, 35 Entscheidungen, zuletzt 2013): »§ 885 ABGB durchbricht die Vermutung des § 884 ABGB.« Das Modell führt beide Vorschriften getrennt; ihr Verhältnis ist nicht als Satz bewiesen.
* **§ 885, OGH RS0017166, RS0017189, RS0117382, RS0052884, RS0017170** (je gelesen): Vorbehalt der Urkunde in einverleibungsfähiger Form (RS0017166), Klagebegehren (RS0017189), Wohnungseigentum (RS0117382, RS0052884, RS0017170). Nicht modelliert. **RS0013978** (Abweichung der Annahme) siehe `Willenserklaerung`.
* **§ 886, OGH RS0017221** (`ECLI:AT:OGH0002:1993:RS0017221`, 29 Entscheidungen, zuletzt 2026): »Das Gebot der Schriftlichkeit bedeutet im allgemeinen "Unterschriftlichkeit", es sei denn, das Gesetz sieht ausdrücklich eine Ausnahme vor.« **RS0078934** (`ECLI:AT:OGH0002:1995:RS0078934`, 16 Entscheidungen, zuletzt 2026): »Die Schriftform erfordert grundsätzlich die eigenhändige Unterschrift unter dem Text.«
* **§ 886, OGH RS0017216** (`ECLI:AT:OGH0002:1993:RS0017216`, 13 Entscheidungen, zuletzt 2025): »Die Bestimmung des § 886 ABGB über das Erfordernis der Unterschrift ist nicht nur auf Verträge, sondern auch auf einseitige Erklärungen anzuwenden, für welche das Gesetz, ohne eine entsprechende Einschränkung zu machen, Schriftlichkeit normiert.« Siehe Spannungen.
* **§ 886, OGH RS0131340** (`ECLI:AT:OGH0002:2017:RS0131340`, 2 Entscheidungen, zuletzt 2025): »Einfache, nicht mit elektronischer Signatur versehene E-Mails entsprechen mangels Unterschrift nicht dem Schriftformerfordernis des § 33 Abs 1 MRG.« Das Modell kennt keine E-Mail; die Zeichnung `keine` genügt nicht.
* **§ 886, OGH RS0101797, RS0117165, RS0017284, RS0118519, RS0017280, RS0048726** (je gelesen): Befristungsvereinbarung im MRG (RS0101797), Auslegung formbedürftiger Urkunden (RS0117165, RS0118519, RS0017280), Schiedsvertrag (RS0017284), Adoptionsvertrag (RS0048726). Nicht modelliert.

## Spannungen

* § 883 sagt, die Form mache „außer den im Gesetze bestimmten Fällen“ keinen Unterschied; die Rechtsprechung entnimmt die Folgen der Nichteinhaltung der Form den einzelnen Vorschriften nach Sinn und Zweck (RS0033421, RS0031424). Das Modell sagt zum Fehlen der Form nur: Die Folge steht in der Formvorschrift.
* § 884 vermutet, dass die Parteien „vor Erfüllung dieser Form nicht gebunden sein wollen“; die Rechtsprechung lässt Gegenbeweis und einverständliches Abgehen zu (RS0017286, RS0038673). Das Modell führt sie als Tatsache `vermutungWiderlegt`; wer sie beweisen muss, ist nicht modelliert.
* § 885 verlangt „ein Aufsatz über die Hauptpunkte“; die Rechtsprechung versteht Hauptpunkte weit (RS0017160). Das Modell prüft nicht, ob es Hauptpunkte sind.
* **§ 886: Schriftform auch bei einseitigen Erklärungen.** Wortlaut: § 886 Satz 1 „Ein Vertrag, für den Gesetz oder Parteiwille Schriftlichkeit bestimmt, kommt durch die Unterschrift der Parteien … zustande.“ (`NOR12018610`) Rechtsprechung: OGH RS0017216: »Die Bestimmung des § 886 ABGB über das Erfordernis der Unterschrift ist nicht nur auf Verträge, sondern auch auf einseitige Erklärungen anzuwenden, für welche das Gesetz, ohne eine entsprechende Einschränkung zu machen, Schriftlichkeit normiert.« Modell: Der Wortlaut spricht nur von Verträgen. Das Modell prüft die Zeichnung der Parteien in `schriftformErfuellt` und kann deshalb mit einer Partei auch eine einseitige Erklärung abbilden; ob § 886 ohne Rechtsprechung darauf anwendbar wäre, ist offen.

## Befunde

* **§ 883: Ohne gesetzliche Formvorschrift ist die Form gleichgültig (`ohne_vorschrift_formfrei`); fehlt die vorgeschriebene Form, sagt § 883 nicht, dass der Vertrag ungültig ist (`form_fehlt_nicht_nichtig`).**
* **§ 884: Die Vermutung der Nichtbindung gilt genau dann, wenn eine Form vorbehalten, nicht erfüllt und die Vermutung nicht widerlegt ist (`vermutung_gdw`); ohne vorbehaltene Form gibt es keine Vermutung, auch wenn die Form nicht erfüllt ist (`ohne_vorbehalt_keine_vermutung`).**
* **§ 885: Die Punktation begründet ein Recht genau dann, wenn Aufsatz und Unterfertigung vorliegen und das Recht darin ausgedrückt ist (`begruendet_gdw`); ohne Unterfertigung durch die Parteien gibt es keine Punktation (`ohne_unterfertigung_keine_punktation`).**
* **§ 886 Satz 1: Mit der Unterschrift aller Parteien ist die Schriftform erfüllt (`alle_unterschrieben`); ein Handzeichen vor Zeugen genügt nur bei Schreibunfähigkeit und mit zwei Zeugen, deren einer den Namen unterfertigt (`handzeichen_vor_zeugen`); fehlt eine genügende Zeichnung und liegt keine Beurkundung vor, ist die Schriftform nicht erfüllt (`eine_fehlt_nicht_erfuellt`).**
* **§ 886 Satz 2 und 3: Die Beurkundung ersetzt den schriftlichen Abschluss (`beurkundung_ersetzt`); die mechanische Nachbildung genügt nur, wo sie im Geschäftsverkehr üblich ist (`mechanisch_nur_wenn_ueblich`).**
* **Nicht-Leerheit:** `vorbehalt_beispiele` (alle Ausgänge zu § 884 und § 885).

**Annahmen:** (1) Ob eine gesetzliche Formvorschrift besteht und erfüllt ist, ob eine Form vorbehalten wurde, ob ein Aufsatz errichtet und unterfertigt wurde, wie gezeichnet wurde und ob die Partei schreibunfähig ist, sind Tatsachen und Eingaben. (2) Die Widerlegung der Vermutung des § 884 ist eine Tatsache (Eingabe); Beweislast und Form des Abgehens sind nicht modelliert. (3) Schreibunfähig heißt „des Schreibens unkundig oder wegen Gebrechens unfähig“; das Modell trennt die beiden Gründe nicht. (4) „Im Geschäftsverkehr üblich“ ist eine Tatsache, keine Wertung.

## Nicht modelliert

* § 883: die Rechtsfolgen der Formverletzung im Einzelnen (RS0033421, RS0017203), Naturalobligation (RS0102904), Form von Vorvertrag und Abtretung (RS0018295, RS0017176).
* § 884: Beweislast und Form des einverständlichen Abgehens (RS0017286, RS0038673, RS0014378).
* § 885: der Begriff der Hauptpunkte (RS0017160), Verhältnis zum Vorvertrag (RS0108821, RS0038573).
* § 886: elektronische Signatur und E-Mail (RS0131340), gesetzliche und gewillkürte Schriftform im Einzelnen (RS0017221, RS0078934), Auslegung formbedürftiger Urkunden (RS0117165, RS0118519).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 883, 884, 885, 886 ABGB, OGH RS0033421, RS0017286, RS0017216, RS0131340 | `form_fehlt_nicht_nichtig`, `vermutung_gdw`, `begruendet_gdw`, `handzeichen_vor_zeugen`

namespace AustrianLawLean.ABGB.Vertragsform

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Formfreiheit (§ 883 ABGB) -/

/-- Wirkung der Form auf die Verbindlichkeit nach § 883. -/
inductive Formwirkung where
  /-- Keine gesetzliche Formvorschrift: Die Form macht keinen Unterschied in Ansehung der Verbindlichkeit. -/
  | formfrei
  /-- Eine gesetzliche Formvorschrift besteht und ist erfüllt. -/
  | formErfuellt
  /-- Eine gesetzliche Formvorschrift besteht und ist nicht erfüllt: Die Rechtsfolge bestimmt die jeweilige Formvorschrift, nicht § 883. -/
  | formFehltFolgeNachFormvorschrift
  deriving DecidableEq, Repr

/-- § 883: Ein Vertrag kann in jeder Form errichtet werden; die Form macht „außer den im Gesetze bestimmten Fällen“ keinen Unterschied in
    Ansehung der Verbindlichkeit. -/
def formwirkung (gesetzlicheFormvorschrift formErfuellt : Bool) : Formwirkung :=
  if !gesetzlicheFormvorschrift then .formfrei
  else if formErfuellt then .formErfuellt
  else .formFehltFolgeNachFormvorschrift

/-- **Befund (§ 883):** Ohne gesetzliche Formvorschrift ist die Form gleichgültig, auch wenn „nicht erfüllt“ angegeben ist. -/
theorem ohne_vorschrift_formfrei (e : Bool) : formwirkung false e = .formfrei := by
  simp [formwirkung]

/-- **Befund (§ 883):** Fehlt die vorgeschriebene Form, sagt § 883 nicht, dass der Vertrag ungültig ist; die Folge steht in der Formvorschrift. -/
theorem form_fehlt_nicht_nichtig : formwirkung true false = .formFehltFolgeNachFormvorschrift ∧ formwirkung true true = .formErfuellt := by
  decide

/-! ## Vermutung bei vorbehaltener Form (§ 884 ABGB) und Punktation (§ 885 ABGB) -/

/-- Bindung nach § 884. -/
inductive Bindung where
  /-- Es wurde keine bestimmte Form vorbehalten: keine Vermutung. -/
  | keineVermutung
  /-- Vermutet: Die Parteien wollen vor Erfüllung der Form nicht gebunden sein. -/
  | vermutetNichtGebunden
  /-- Gebunden (Form erfüllt, oder die Vermutung ist widerlegt). -/
  | gebunden
  deriving DecidableEq, Repr

/-- Die Lage bei vorbehaltener Form. Keine Voreinstellungen. -/
structure Vorbehalt where
  /-- Die Parteien haben die Anwendung einer bestimmten Form vorbehalten. -/
  formVorbehalten : Bool
  /-- Die Form ist erfüllt. -/
  formErfuellt : Bool
  /-- Die Vermutung ist widerlegt: Die Parteien haben sich schon vorher bindend geeinigt (die Urkunde hat nur deklarative Bedeutung)
      oder sind einverständlich von der Form abgegangen; wer das behauptet, muss es beweisen (RS0017286, RS0038673). -/
  vermutungWiderlegt : Bool
  deriving DecidableEq, Repr

/-- § 884: Bei vorbehaltener Form wird vermutet, dass die Parteien vor Erfüllung der Form nicht gebunden sein wollen. -/
def Vorbehalt.bindung (v : Vorbehalt) : Bindung :=
  if !v.formVorbehalten then .keineVermutung
  else if v.formErfuellt || v.vermutungWiderlegt then .gebunden
  else .vermutetNichtGebunden

/-- **Befund (§ 884):** Die Vermutung der Nichtbindung gilt genau dann, wenn eine Form vorbehalten, nicht erfüllt und die Vermutung nicht widerlegt ist. -/
theorem vermutung_gdw (v : Vorbehalt) :
    v.bindung = .vermutetNichtGebunden ↔ v.formVorbehalten = true ∧ v.formErfuellt = false ∧ v.vermutungWiderlegt = false := by
  obtain ⟨a, b, c⟩ := v
  cases a <;> cases b <;> cases c <;> simp [Vorbehalt.bindung]

/-- **Befund (§ 884):** Ohne vorbehaltene Form gibt es keine Vermutung, auch wenn die Form nicht erfüllt ist („keine Vermutung“ ist
    nicht „vermutet gebunden“). -/
theorem ohne_vorbehalt_keine_vermutung (e w : Bool) : (Vorbehalt.mk false e w).bindung = .keineVermutung := by
  simp [Vorbehalt.bindung]

/-- Die Lage einer Punktation (§ 885). Keine Voreinstellungen. -/
structure Punktation where
  /-- Es wurde ein Aufsatz über die Hauptpunkte errichtet. -/
  aufsatzUeberHauptpunkte : Bool
  /-- Der Aufsatz wurde von den Parteien unterfertigt. -/
  unterfertigtVonParteien : Bool
  /-- Das fragliche Recht oder die fragliche Verbindlichkeit ist im Aufsatz ausgedrückt. -/
  imAufsatzAusgedrueckt : Bool
  deriving DecidableEq, Repr

/-- Ausgang nach § 885. -/
inductive Punktationswirkung where
  /-- Keine Punktation (Aufsatz oder Unterfertigung fehlt): § 885 trifft keine Aussage. -/
  | keinePunktation
  /-- Das Recht oder die Verbindlichkeit ist durch die Punktation begründet. -/
  | begruendet
  /-- Punktation, aber das Recht ist darin nicht ausgedrückt: durch sie nicht begründet. -/
  | nichtAusgedrueckt
  deriving DecidableEq, Repr

/-- § 885: Ein von den Parteien unterfertigter Aufsatz über die Hauptpunkte begründet die Rechte und Verbindlichkeiten, die darin ausgedrückt sind. -/
def Punktation.wirkung (p : Punktation) : Punktationswirkung :=
  if !(p.aufsatzUeberHauptpunkte && p.unterfertigtVonParteien) then .keinePunktation
  else if p.imAufsatzAusgedrueckt then .begruendet
  else .nichtAusgedrueckt

/-- **Befund (§ 885):** Die Punktation begründet ein Recht genau dann, wenn Aufsatz und Unterfertigung vorliegen und das Recht darin ausgedrückt ist. -/
theorem begruendet_gdw (p : Punktation) :
    p.wirkung = .begruendet ↔ p.aufsatzUeberHauptpunkte = true ∧ p.unterfertigtVonParteien = true ∧ p.imAufsatzAusgedrueckt = true := by
  obtain ⟨a, b, c⟩ := p
  cases a <;> cases b <;> cases c <;> simp [Punktation.wirkung]

/-- **Befund (§ 885):** Ohne Unterfertigung durch die Parteien gibt es keine Punktation; das Fehlen bedeutet nicht, dass nichts gilt. -/
theorem ohne_unterfertigung_keine_punktation (c : Bool) : (Punktation.mk true false c).wirkung = .keinePunktation := by
  cases c <;> simp [Punktation.wirkung]

/-- Beispiele (alle Ausgänge zu § 884 und § 885). -/
theorem vorbehalt_beispiele :
    (Vorbehalt.mk false false false).bindung = .keineVermutung ∧ (Vorbehalt.mk true false false).bindung = .vermutetNichtGebunden ∧
    (Vorbehalt.mk true true false).bindung = .gebunden ∧ (Vorbehalt.mk true false true).bindung = .gebunden ∧
    (Punktation.mk true true true).wirkung = .begruendet ∧ (Punktation.mk true true false).wirkung = .nichtAusgedrueckt ∧
    (Punktation.mk false true true).wirkung = .keinePunktation := by
  decide

/-! ## Schriftform und Unterschrift (§ 886 ABGB) -/

/-- Wie eine Partei den Vertrag gezeichnet hat (§ 886 Satz 1 und 3). -/
inductive Zeichnung where
  /-- Eigenhändige Unterschrift. -/
  | unterschrift
  /-- Gerichtlich oder notariell beglaubigtes Handzeichen. -/
  | beglaubigtesHandzeichen
  /-- Handzeichen vor Zeugen: Zahl der Zeugen und ob einer von ihnen den Namen der Partei unterfertigt hat. -/
  | handzeichenVorZeugen (zeugen : Nat) (einerUnterfertigtNamen : Bool)
  /-- Nachbildung der eigenhändigen Unterschrift auf mechanischem Wege; `ueblich`: im Geschäftsverkehr üblich. -/
  | mechanischeNachbildung (ueblich : Bool)
  /-- Keine Zeichnung. -/
  | keine
  deriving DecidableEq, Repr

/-- Eine Partei des Vertrages mit ihrer Zeichnung. -/
structure Partei where
  /-- Wie sie gezeichnet hat. -/
  zeichnung : Zeichnung
  /-- Sie ist des Schreibens unkundig oder wegen eines Gebrechens unfähig. -/
  schreibunfaehig : Bool
  deriving DecidableEq, Repr

/-- § 886 Satz 1 und 3: Genügt die Zeichnung dieser Partei? Unterschrift stets; ein beglaubigtes Handzeichen oder ein Handzeichen vor zwei
    Zeugen, deren einer den Namen unterfertigt, nur für Schreibunfähige; die mechanische Nachbildung nur, wo sie im Geschäftsverkehr
    üblich ist. -/
def Partei.genuegt (p : Partei) : Bool :=
  match p.zeichnung with
  | .unterschrift => true
  | .beglaubigtesHandzeichen => p.schreibunfaehig
  | .handzeichenVorZeugen z unterfertigt => p.schreibunfaehig && decide (2 ≤ z) && unterfertigt
  | .mechanischeNachbildung ueblich => ueblich
  | .keine => false

/-- § 886: Ein Vertrag, für den Gesetz oder Parteiwille Schriftlichkeit bestimmt, kommt zustande, wenn jede Partei genügend gezeichnet hat
    (Satz 1); der schriftliche Abschluss wird durch gerichtliche oder notarielle Beurkundung ersetzt (Satz 2). -/
def schriftformErfuellt (parteien : List Partei) (beurkundung : Bool) : Bool :=
  beurkundung || parteien.all Partei.genuegt

/-- **Befund (§ 886 Satz 1):** Mit Unterschrift aller Parteien ist die Schriftform erfüllt. -/
theorem alle_unterschrieben (ps : List Partei) (h : ∀ p ∈ ps, p.zeichnung = .unterschrift) : schriftformErfuellt ps false = true := by
  simp only [schriftformErfuellt, Bool.false_or, List.all_eq_true]
  intro p hp
  simp [Partei.genuegt, h p hp]

/-- **Befund (§ 886 Satz 2):** Die Beurkundung ersetzt den schriftlichen Abschluss, auch ohne Unterschriften. -/
theorem beurkundung_ersetzt (ps : List Partei) : schriftformErfuellt ps true = true := by
  simp [schriftformErfuellt]

/-- **Befund (§ 886 Satz 1, Grenze beidseitig):** Ein Handzeichen vor Zeugen genügt nur bei Schreibunfähigkeit und mit zwei Zeugen, deren einer den
    Namen unterfertigt: Ein Zeuge reicht nicht, zwei ohne Namensunterfertigung ebenfalls nicht, und die Schreibfähige genügt so nicht. -/
theorem handzeichen_vor_zeugen :
    (Partei.mk (.handzeichenVorZeugen 2 true) true).genuegt = true ∧ (Partei.mk (.handzeichenVorZeugen 1 true) true).genuegt = false ∧
    (Partei.mk (.handzeichenVorZeugen 2 false) true).genuegt = false ∧ (Partei.mk (.handzeichenVorZeugen 2 true) false).genuegt = false := by
  decide

/-- **Befund (§ 886 Satz 3):** Die mechanische Nachbildung der Unterschrift genügt nur, wo sie im Geschäftsverkehr üblich ist. -/
theorem mechanisch_nur_wenn_ueblich :
    (Partei.mk (.mechanischeNachbildung true) false).genuegt = true ∧ (Partei.mk (.mechanischeNachbildung false) false).genuegt = false := by
  decide

/-- **Befund (§ 886 Satz 1):** Fehlt bei einer Partei die genügende Zeichnung und liegt keine Beurkundung vor, ist die Schriftform nicht erfüllt. -/
theorem eine_fehlt_nicht_erfuellt :
    schriftformErfuellt [⟨.unterschrift, false⟩, ⟨.keine, false⟩] false = false ∧
    schriftformErfuellt [⟨.unterschrift, false⟩, ⟨.beglaubigtesHandzeichen, true⟩] false = true ∧
    schriftformErfuellt [⟨.unterschrift, false⟩, ⟨.beglaubigtesHandzeichen, false⟩] false = false := by
  decide

end AustrianLawLean.ABGB.Vertragsform
