import AustrianLawLean.Grundlagen.Wertung

/-!
# Gattungsschuld und Wahlschuld (§§ 905a, 906, 907 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 905a (`NOR40148657`), § 906 (`NOR40070123`), § 907 (`NOR12018631`).

Zitate:
* **§ 905a ABGB:** „Wird eine nur der Gattung nach bestimmte Sache geschuldet, so ist diese in mittlerer Art und Güte zu leisten.“
* **§ 906 ABGB:** „(1) Kann das Versprechen auf mehrere Arten erfüllt werden, so hat der Schuldner die Wahl. Er kann aber von der einmal getroffenen Wahl für sich allein nicht abgehen. (2) Hat der Gläubiger die Wahl und ist er mit ihr in Verzug, so kann der Schuldner die Wahl an Stelle des Gläubigers treffen oder nach den §§ 918 und 919 vorgehen. Wenn er die Wahl an Stelle des Gläubigers trifft, hat er diesen davon zu verständigen und ihm zugleich eine angemessene Frist zur Vornahme einer anderen Wahl zu setzen. Trifft der Gläubiger keine solche Wahl, so ist die Wahl des Schuldners maßgebend. In jedem Fall gebührt dem Schuldner der Ersatz des Schadens.“
* **§ 907 ABGB:** „Wird ein Vertrag ausdrücklich mit Vorbehalt der Wahl geschlossen, und dieselbe durch zufälligen Untergang eines oder mehrerer Wahlstücke vereitelt; so ist der Theil, dem die Wahl zusteht, an den Vertrag nicht gebunden. Unterläuft aber ein Verschulden des Verpflichteten; so muß er dem Berechtigten für die Vereitlung der Wahl haften.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §905a"` (0 Treffer), `"ABGB §906"` (40 Treffer, die ersten zehn mit Text gelesen), `"ABGB §907"` (6 Treffer, alle gelesen). Nicht abgefragt: die übrigen Treffer zu § 906, VwGH und VfGH.
* **§ 906, OGH RS0024643** (`ECLI:AT:OGH0002:1950:RS0024643`, 4 Entscheidungen, zuletzt 2017): »§ 906 ABGB findet auch auf das Wahlrecht des Gläubigers Anwendung.« Das Modell führt das Wahlrecht beider Seiten (`Wahlberechtigter`).
* **§ 906, OGH RS0037081** (`ECLI:AT:OGH0002:1994:RS0037081`, 2 Entscheidungen, zuletzt 2026): »Wird von einer bereits getroffenen Wahl einverständlich abgegangen, steht dem Wahlberechtigten - mangels gegenteiliger Vereinbarung - das Wahlrecht wieder uneingeschränkt offen.« Das Modell führt es als `abgehen906`.
* **§ 906, OGH RS0017692** (`ECLI:AT:OGH0002:1933:RS0017692`, 5 Entscheidungen, zuletzt 2021): »Hat der Gläubiger die Wahl zwischen mehreren Leistungen, so muß er das Wahlrecht schon in der Klage ausüben.« **RS0000542** (`ECLI:AT:OGH0002:1972:RS0000542`, 2006): Dem Wahlrecht werde, wenn die Partei keine der geschuldeten Leistungen erbringt, durch ein alternatives Klagebegehren Rechnung getragen. Nicht modelliert (Prozessrecht).
* **§ 906, OGH RS0112887** (`ECLI:AT:OGH0002:1999:RS0112887`, 24 Entscheidungen, zuletzt 2025): Die Position des Geschädigten bei möglicher und tunlicher Naturalherstellung gleiche der eines Gläubigers einer Wahlschuld im Sinne des § 906 ABGB; er sei an die einmal getroffene Wahl gebunden, »soweit nicht der Geschädigte - so bei Verzug des Schädigers mit der Naturalherstellung - die Wiederherstellung des vorigen Zustands nachträglich als untunlich erachten und Geldersatz begehren kann.« Nicht modelliert (Schadenersatzrecht).
* **§ 906, OGH RS0017669** (`ECLI:AT:OGH0002:1992:RS0017669`, 5 Entscheidungen, zuletzt 2022): Bei einer Lösungsbefugnis schulde der Schuldner im Gegensatz zur Wahlschuld nur eine bestimmte Leistung. **RS0074921, RS0024633, RS0024626, RES0000148** (je gelesen): Ersetzungsbefugnis, Aufrechnung gegen den Abfindungsbetrag, Wahlrecht bei unberechtigtem Rücktritt. Nicht modelliert.
* **§ 907, OGH RS0017680** (`ECLI:AT:OGH0002:1981:RS0017680`, 1981): »Im Falle des § 907 Satz 2 ABGB kann der Gläubiger entweder das noch vorhandene Wahlstück wählen und die Wertdifferenz zwischen diesem und dem untergegangenen höherwertigen verlangen oder gleichsam das untergegangene Stück wählen und Schadenersatz in der Höhe des Wertes des untergegangenen begehren.« Das Modell führt es als `schadenersatz907`.
* **§ 907, OGH RS0017679** (`ECLI:AT:OGH0002:1981:RS0017679`, 1981): Bei einer unbedingten Wahlschuld könne der Gläubiger auch bei wahlberechtigtem Schuldner zuletzt auf die durch Verschulden des Schuldners unmöglich gewordene Leistung zurückgreifen und an ihrer Statt Schadenersatz verlangen. **RS0024732** (`ECLI:AT:OGH0002:1960:RS0024732`, 1960): Die Nichtausübung des Wahlrechts nach § 907 ABGB sei einem Annahmeverzug gleichzuhalten und mache den Käufer schadenersatzpflichtig, führe aber nicht zur Auflösung des Vertrages; das Wahlrecht erlösche daher nicht durch Nichtausübung. **RS0000283**, **RS0024620**, **RI0100075** (je gelesen). Nicht modelliert.

## Spannungen

* § 905a sagt „in mittlerer Art und Güte“; was „mittlere“ bedeutet, regelt der Wortlaut nicht. Das Modell führt es als Wertung (`mittlereArtUndGuete`). Rechtsprechung: 0 Treffer.
* § 906 Abs 2 Satz 2 und 3: Der Wortlaut sagt nicht ausdrücklich, ob die Verständigung samt Fristsetzung Voraussetzung dafür ist, dass „die Wahl des Schuldners maßgebend“ ist („keine solche Wahl“ bezieht sich auf die „andere Wahl“ innerhalb der gesetzten Frist). Das Modell liest sie als Voraussetzung (`massgebendeWahl`); ohne Verständigung bleibt die Wahl offen.
* § 906 Abs 2: Ob die Wahl innerhalb der Frist am letzten Tag noch rechtzeitig ist, sagt der Wortlaut nicht; das Modell nimmt an, dass sie es ist (`massgebendeWahl`, Grenze beidseitig in `wahl906_beispiele`).
* § 907 Satz 1 nennt „zufälligen Untergang“, Satz 2 „Verschulden des Verpflichteten“; ob und wann der Wahlberechtigte nach Satz 2 an den Vertrag gebunden bleibt, sagt der Wortlaut nicht; das Modell trifft dazu keine Aussage (`Untergang.verschuldetVerpflichteter`: nur die Haftung).

## Befunde

* **§ 905a: Eine Gattungsschuld ist in mittlerer Art und Güte zu leisten; die Leistung genügt genau dann, wenn feststeht, dass sie mittlere Art und Güte hat (`mittlere_genuegt_gdw`); bei einer anderen Schuld trifft § 905a keine Aussage (`keine_gattung_nicht_erfasst`).**
* **§ 906 Abs 1: Der Schuldner hat die Wahl, wenn nichts anderes bestimmt ist (`schuldner_hat_wahl`); von der einmal getroffenen Wahl kann der Wählende nicht allein abgehen, einverständlich schon, und das Wahlrecht steht dann wieder offen (`allein_nicht_abgehen`, `einverstaendlich_abgehen`).**
* **§ 906 Abs 2: Hat der Gläubiger die Wahl und ist er in Verzug, trifft der Schuldner die Wahl an seiner Stelle, verständigt ihn und setzt eine Frist; trifft der Gläubiger bis zum Ende der Frist keine andere Wahl, ist die des Schuldners maßgebend (`schuldnerwahl_massgebend`); trifft er sie, gilt seine (`glaeubigerwahl_in_frist`); die Grenze liegt beim Fristende (`wahl906_beispiele`). Dem Schuldner gebührt in jedem Fall der Ersatz des Schadens (`schadenersatz_in_jedem_fall`).**
* **§ 907: Wird die Wahl durch zufälligen Untergang eines Wahlstücks vereitelt, ist der Wahlberechtigte nicht gebunden; ein Verschulden des Verpflichteten führt zur Haftung (`zufall_nicht_gebunden`, `verschulden_haftung`). Rechtsprechung: Der Gläubiger kann das vorhandene Stück wählen und die Wertdifferenz verlangen oder das untergegangene wählen und dessen Wert (`schadenersatz907`); die Wertdifferenz ist nie mehr als der volle Wert (`wertdifferenz_hoechstens_voller_wert`, `schadenersatz907_beispiele`).**

**Annahmen:** (1) Ob eine Gattungsschuld vorliegt, ob jemand die Wahl hat, ob eine Wahl getroffen und einverständlich aufgegeben wurde, ob der Gläubiger im Verzug ist, ob der Schuldner verständigt und eine Frist gesetzt hat, die Tage der Frist und der Wahl sowie die Ursache des Untergangs sind Tatsachen und Eingaben. (2) „Mittlere Art und Güte“ ist eine Wertung (`ja`, `nein`, `offen`); die Angemessenheit der Frist wird nicht berechnet, sondern als erfüllt vorausgesetzt (Eingabe `verstaendigtMitFrist`). (3) Geldbeträge sind ganze Cent. (4) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 905a: Was mittlere Art und Güte im Einzelnen bedeutet; keine Rechtsprechung abgefragt (0 Treffer).
* § 906: Das Vorgehen nach §§ 918 und 919 (siehe `ABGB.Verzug`), die Ausübung des Wahlrechts in der Klage (RS0017692, RS0000542), Lösungs- und Ersetzungsbefugnis (RS0017669, RS0074921), Naturalherstellung (RS0112887).
* § 907: Wann der Wahlberechtigte nach Satz 2 gebunden bleibt, Doppelveräußerung, Wertsicherung (RS0024620), Annahmeverzug bei Nichtausübung (RS0024732).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 905a, 906, 907 ABGB, OGH RS0017692, RS0024643, RS0037081 | `mittlere_genuegt_gdw`, `schuldnerwahl_massgebend`, `glaeubigerwahl_in_frist`, `wertdifferenz_hoechstens_voller_wert`

namespace AustrianLawLean.ABGB.Wahlschuld

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Gattungsschuld (§ 905a ABGB) -/

/-- Ob die geleistete Sache dem § 905a genügt. -/
inductive Genuegen where
  /-- Mittlere Art und Güte: genügt. -/
  | genuegt
  /-- Nicht mittlere Art und Güte: genügt nicht. -/
  | genuegtNicht
  /-- Es hängt an der offenen Wertung. -/
  | offen
  /-- Keine Gattungsschuld: § 905a trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 905a: Wird eine nur der Gattung nach bestimmte Sache geschuldet, so ist sie in mittlerer Art und Güte zu leisten. -/
def gattungsleistung (gattungsschuld : Bool) (mittlereArtUndGuete : Wertung) : Genuegen :=
  if !gattungsschuld then .nichtErfasst
  else match mittlereArtUndGuete with
    | .ja => .genuegt
    | .nein => .genuegtNicht
    | .offen => .offen

/-- **Befund (§ 905a):** Bei einer Gattungsschuld genügt die Leistung genau dann, wenn feststeht, dass sie mittlere Art und Güte hat. -/
theorem mittlere_genuegt_gdw (w : Wertung) : gattungsleistung true w = .genuegt ↔ w = .ja := by
  cases w <;> simp [gattungsleistung]

/-- **Befund (§ 905a):** Bei einer Schuld, die nicht nur der Gattung nach bestimmt ist, trifft § 905a keine Aussage. -/
theorem keine_gattung_nicht_erfasst (w : Wertung) : gattungsleistung false w = .nichtErfasst := by
  simp [gattungsleistung]

/-! ## Wahlrecht (§ 906 Abs 1 ABGB) -/

/-- Wem die Wahl zusteht. -/
inductive Wahlberechtigter where
  | schuldner
  | glaeubiger
  deriving DecidableEq, Repr

/-- § 906 Abs 1 Satz 1: „so hat der Schuldner die Wahl“, sofern nicht der Gläubiger die Wahl hat (§ 906 Abs 2 setzt das voraus; RS0024643). -/
def wahlberechtigter (glaeubigerHatWahl : Bool) : Wahlberechtigter :=
  if glaeubigerHatWahl then .glaeubiger else .schuldner

/-- **Befund (§ 906 Abs 1):** Ohne anderweitiges Wahlrecht hat der Schuldner die Wahl. -/
theorem schuldner_hat_wahl : wahlberechtigter false = .schuldner := by
  decide

/-- Folge des Versuchs, von einer Wahl abzugehen. -/
inductive AbgehenFolge where
  /-- „für sich allein nicht abgehen“. -/
  | nichtMoeglich
  /-- Einverständliches Abgehen: Das Wahlrecht steht wieder uneingeschränkt offen (RS0037081, mangels gegenteiliger Vereinbarung). -/
  | wahlrechtWiederOffen
  /-- Es wurde noch keine Wahl getroffen: § 906 Abs 1 Satz 2 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 906 Abs 1 Satz 2 und RS0037081: Von der einmal getroffenen Wahl kann der Wählende für sich allein nicht abgehen; einverständlich schon. -/
def abgehen906 (wahlGetroffen einverstaendlich : Bool) : AbgehenFolge :=
  if !wahlGetroffen then .nichtErfasst
  else if einverstaendlich then .wahlrechtWiederOffen else .nichtMoeglich

/-- **Befund (§ 906 Abs 1 Satz 2):** Allein kann man von der getroffenen Wahl nicht abgehen. -/
theorem allein_nicht_abgehen : abgehen906 true false = .nichtMoeglich := by
  decide

/-- **Rechtsprechungssatz (RS0037081):** Einverständlich kann man abgehen; das Wahlrecht steht dann wieder offen. -/
theorem einverstaendlich_abgehen : abgehen906 true true = .wahlrechtWiederOffen ∧ abgehen906 false true = .nichtErfasst := by
  decide

/-! ## Wahl des Gläubigers im Verzug (§ 906 Abs 2 ABGB) -/

/-- Welche Wahl maßgebend ist. -/
inductive Massgebend where
  /-- Die Wahl des Schuldners ist maßgebend (Satz 3). -/
  | schuldnerWahl
  /-- Der Gläubiger hat rechtzeitig eine andere Wahl getroffen. -/
  | glaeubigerWahl
  /-- Noch nicht entschieden (keine Verständigung mit Frist oder keine Wahl an Stelle des Gläubigers; der Schuldner kann auch nach §§ 918 und 919 vorgehen). -/
  | nochOffen
  /-- Der Gläubiger hat die Wahl nicht oder ist nicht in Verzug: § 906 Abs 2 gilt nicht. -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- Die Lage nach § 906 Abs 2. Keine Voreinstellungen. -/
structure Glaeubigerwahl where
  /-- Der Gläubiger hat die Wahl. -/
  glaeubigerHatWahl : Bool
  /-- Der Gläubiger ist mit der Wahl in Verzug. -/
  inVerzug : Bool
  /-- Der Schuldner hat an Stelle des Gläubigers gewählt. -/
  schuldnerWaehltAnStelle : Bool
  /-- Der Schuldner hat den Gläubiger verständigt und ihm zugleich eine angemessene Frist gesetzt. -/
  verstaendigtMitFrist : Bool
  /-- Letzter Tag der Frist. -/
  fristEnde : Nat
  /-- Der Tag, an dem der Gläubiger eine andere Wahl getroffen hat (`none`: keine). -/
  glaeubigerWahlTag : Option Nat
  deriving DecidableEq, Repr

/-- § 906 Abs 2: Welche Wahl maßgebend ist. Trifft der Gläubiger bis zum Ende der Frist (einschließlich, Annahme) eine andere Wahl, gilt sie;
    sonst ist die Wahl des Schuldners maßgebend. -/
def Glaeubigerwahl.massgebendeWahl (g : Glaeubigerwahl) : Massgebend :=
  if !g.glaeubigerHatWahl || !g.inVerzug then .nichtAnwendbar
  else if !g.schuldnerWaehltAnStelle || !g.verstaendigtMitFrist then .nochOffen
  else match g.glaeubigerWahlTag with
    | some t => if t ≤ g.fristEnde then .glaeubigerWahl else .schuldnerWahl
    | none => .schuldnerWahl

/-- § 906 Abs 2 Satz 4: „In jedem Fall gebührt dem Schuldner der Ersatz des Schadens.“ Gemeint ist: wenn Abs 2 anzuwenden ist (Gläubiger hat die Wahl und ist in Verzug). -/
def Glaeubigerwahl.schadenersatzAnSchuldner (g : Glaeubigerwahl) : Bool :=
  g.glaeubigerHatWahl && g.inVerzug

/-- **Befund (§ 906 Abs 2 Satz 3):** Trifft der Gläubiger keine andere Wahl, ist die Wahl des Schuldners maßgebend. -/
theorem schuldnerwahl_massgebend (f : Nat) :
    (Glaeubigerwahl.mk true true true true f none).massgebendeWahl = .schuldnerWahl := by
  simp [Glaeubigerwahl.massgebendeWahl]

/-- **Befund (§ 906 Abs 2 Satz 2):** Trifft der Gläubiger innerhalb der Frist eine andere Wahl, gilt sie. -/
theorem glaeubigerwahl_in_frist (f t : Nat) (h : t ≤ f) :
    (Glaeubigerwahl.mk true true true true f (some t)).massgebendeWahl = .glaeubigerWahl := by
  simp [Glaeubigerwahl.massgebendeWahl, h]

/-- **Befund (§ 906 Abs 2 Satz 4):** Dem Schuldner gebührt in jedem Fall der Ersatz des Schadens, sobald der Gläubiger die Wahl hat und in Verzug ist,
    gleich wie der Schuldner weiter vorgeht; sonst nicht. -/
theorem schadenersatz_in_jedem_fall (g : Glaeubigerwahl) :
    g.schadenersatzAnSchuldner = true ↔ g.glaeubigerHatWahl = true ∧ g.inVerzug = true := by
  simp [Glaeubigerwahl.schadenersatzAnSchuldner]

/-- Beispiele (Grenzen beidseitig, alle Ausgänge): Frist bis Tag 10. Wahl des Gläubigers an Tag 10: seine Wahl; an Tag 11: die des Schuldners; keine: die des Schuldners;
    ohne Verständigung: offen; Gläubiger nicht in Verzug: nicht anwendbar. -/
theorem wahl906_beispiele :
    (Glaeubigerwahl.mk true true true true 10 (some 10)).massgebendeWahl = .glaeubigerWahl ∧
    (Glaeubigerwahl.mk true true true true 10 (some 11)).massgebendeWahl = .schuldnerWahl ∧
    (Glaeubigerwahl.mk true true true true 10 none).massgebendeWahl = .schuldnerWahl ∧
    (Glaeubigerwahl.mk true true true false 10 none).massgebendeWahl = .nochOffen ∧
    (Glaeubigerwahl.mk true false true true 10 none).massgebendeWahl = .nichtAnwendbar := by
  decide

/-! ## Vereitelte Wahl (§ 907 ABGB) -/

/-- Wodurch die Wahl vereitelt wurde. -/
inductive Untergang where
  /-- Zufälliger Untergang eines oder mehrerer Wahlstücke. -/
  | zufaellig
  /-- Verschulden des Verpflichteten. -/
  | verschuldetVerpflichteter
  deriving DecidableEq, Repr

/-- Folge nach § 907. -/
structure Folge907 where
  /-- Der Teil, dem die Wahl zusteht, ist an den Vertrag nicht gebunden. -/
  wahlberechtigterNichtGebunden : Bool
  /-- Der Verpflichtete muss dem Berechtigten für die Vereitelung der Wahl haften. -/
  verpflichteterHaftet : Bool
  deriving DecidableEq, Repr

/-- § 907: Wurde der Vertrag ausdrücklich mit Vorbehalt der Wahl geschlossen und die Wahl durch Untergang vereitelt: bei Zufall ist der Wahlberechtigte nicht gebunden,
    bei Verschulden des Verpflichteten haftet dieser. Ohne ausdrücklichen Vorbehalt trifft § 907 keine Aussage (beide `false`, kein Ergebnis „gebunden“). -/
def folge907 (ausdruecklichVorbehalten : Bool) (u : Untergang) : Folge907 :=
  if !ausdruecklichVorbehalten then ⟨false, false⟩
  else match u with
    | .zufaellig => ⟨true, false⟩
    | .verschuldetVerpflichteter => ⟨false, true⟩

/-- **Befund (§ 907 Satz 1):** Bei zufälligem Untergang ist der Wahlberechtigte nicht gebunden, eine Haftung gibt es nicht. -/
theorem zufall_nicht_gebunden : folge907 true .zufaellig = ⟨true, false⟩ := by
  decide

/-- **Befund (§ 907 Satz 2):** Bei Verschulden des Verpflichteten haftet er für die Vereitelung. -/
theorem verschulden_haftung : (folge907 true .verschuldetVerpflichteter).verpflichteterHaftet = true := by
  decide

/-- Wie der Gläubiger nach RS0017680 bei Verschulden wählt. -/
inductive Wahl907 where
  /-- Das noch vorhandene Wahlstück wählen und die Wertdifferenz verlangen. -/
  | vorhandenesStueck
  /-- Das untergegangene Stück wählen und Schadenersatz in Höhe seines Wertes verlangen. -/
  | untergegangenesStueck
  deriving DecidableEq, Repr

/-- Rechtsprechungssatz (RS0017680): Der Schadenersatz in Cent, wenn das untergegangene Stück höherwertig war. -/
def schadenersatz907 (w : Wahl907) (wertUntergegangenCent wertVorhandenCent : Nat) : Nat :=
  match w with
  | .vorhandenesStueck => wertUntergegangenCent - wertVorhandenCent
  | .untergegangenesStueck => wertUntergegangenCent

/-- **Rechtsprechungssatz (RS0017680):** Die Wertdifferenz ist nie mehr als der volle Wert des untergegangenen Stücks. -/
theorem wertdifferenz_hoechstens_voller_wert (u v : Nat) :
    schadenersatz907 .vorhandenesStueck u v ≤ schadenersatz907 .untergegangenesStueck u v := by
  simp only [schadenersatz907]
  omega

/-- Beispiele: Das untergegangene Stück war 1 000 Euro wert, das vorhandene 600 Euro. Wählt der Gläubiger das vorhandene: 400 Euro; das untergegangene: 1 000 Euro. -/
theorem schadenersatz907_beispiele :
    schadenersatz907 .vorhandenesStueck 100000 60000 = 40000 ∧ schadenersatz907 .untergegangenesStueck 100000 60000 = 100000 := by
  decide

/-- **Befund (§ 905a):** Hat die Sache nicht mittlere Art und Güte, genügt sie nicht; steht es nicht fest, ist auch das Ergebnis offen. -/
theorem nicht_mittlere_genuegt_nicht : gattungsleistung true .nein = .genuegtNicht ∧ gattungsleistung true .offen = .offen := by
  decide

/-- **Befund (§ 906 Abs 2):** Hat der Gläubiger die Wahl, ist er der Wahlberechtigte. -/
theorem glaeubiger_hat_wahl : wahlberechtigter true = .glaeubiger := by
  decide

/-- **Befund (§ 907):** Ohne ausdrücklichen Vorbehalt der Wahl trifft § 907 keine Aussage: weder Befreiung von der Bindung noch Haftung. -/
theorem ohne_vorbehalt_keine_aussage (u : Untergang) : folge907 false u = ⟨false, false⟩ := by
  cases u <;> rfl

/-- **Befund (§ 907 Satz 1 und 2):** Die Befreiung von der Bindung nach Satz 1 gilt nur beim zufälligen Untergang; bei Verschulden des Verpflichteten folgt sie aus § 907 nicht
    (ob der Wahlberechtigte dann gebunden bleibt, ist nicht modelliert). -/
theorem satz1_nur_bei_zufall : (folge907 true .verschuldetVerpflichteter).wahlberechtigterNichtGebunden = false ∧ (folge907 true .zufaellig).verpflichteterHaftet = false := by
  decide

end AustrianLawLean.ABGB.Wahlschuld
