import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Ende des Bestandvertrags durch Untergang der Sache und Zeitablauf (§§ 1112, 1113 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), im Fünf u. zwanzigsten Hauptstück, Überschrift „Auflösung des Bestandvertrages“: § 1112 (`NOR12018841`, „a) durch Untergang der Sache“), § 1113 (`NOR12018842`, „b) Verlauf der Zeit“). Die Rückstellung (§ 1109) und die stillschweigende Erneuerung (§ 1114) sind nicht Gegenstand; zu den Folgen eines außerordentlichen Zufalls ohne Untergang siehe `ABGB.BestandZinsErlass`.

Zitate:
* **§ 1112 ABGB:** „Der Bestandvertrag löset sich von selbst auf, wenn die bestandene Sache zu Grunde geht. Geschieht dies aus Verschulden des einen Theiles, so gebührt dem andern Ersatz; geschieht es durch einen Unglücksfall, so ist kein Theil dem andern dafür verantwortlich.“
* **§ 1113 ABGB:** „Der Bestandvertrag erlischt auch durch den Verlauf der Zeit, welcher ausdrücklich oder stillschweigend, entweder durch den nach einem gewissen Zeitraume ausgemessenen Zins, wie bey so genannten Tag- Wochen- und Monathzimmern, oder durch die erklärte, oder aus den Umständen hervorleuchtende Absicht des Bestandnehmers bedungen worden ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz und mit Text: `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`, je Norm die ersten zehn Treffer gelesen. Trefferzahlen: § 1112: 91, § 1113: 18. Nicht abgefragt: die übrigen Treffer (§ 1112: 81, § 1113: 8), VwGH und VfGH.
* **§ 1112, OGH RS0069313** (`ECLI:AT:OGH0002:1988:RS0069313`, 2 Entscheidungen, zuletzt 2020): »Sofern eine Wiederherstellungspflicht besteht, wird der Mietvertrag trotz Untergangs des Mietgegenstandes nicht aufgelöst.« **RS0118607** (`ECLI:AT:OGH0002:2003:RS0118607`, 2 Entscheidungen, zuletzt 2020): Ausgenommen bei Mietobjekten nach § 1 Abs 4 und 5 MRG durchbreche § 7 MRG die Vorschrift des § 1112 über das Erlöschen der Mietverhältnisse durch Untergang der Bestandsache. **RS0027764** (`ECLI:AT:OGH0002:1994:RS0027764`, 14 Entscheidungen, zuletzt 2022): Die behördliche Anordnung des Abbruchs wegen Baugebrechen bewirke nur und erst dann die Auflösung, »wenn feststeht, dass die Baugebrechen nicht beseitigt werden können oder vom Bestandgeber nicht beseitigt werden müssen«. **RS0122970** (`ECLI:AT:OGH0002:2008:RS0122970`, 2 Entscheidungen, zuletzt 2022): Ein Abbruchauftrag sei endgültig und bindend, wenn die Baugebrechen aus technischen Gründen nicht behoben werden können oder der Bestandgeber sie nicht beheben muss. **RS0122971** (`ECLI:AT:OGH0002:2008:RS0122971`, 2 Entscheidungen, zuletzt 2022): Ist eine erhaltende Sanierung ausgeschlossen und sind praktisch einem Neubau gleichkommende Maßnahmen erforderlich, liege ein „rechtlicher Untergang“ des Mietobjekts vor. **RS0062380** (`ECLI:AT:OGH0002:1953:RS0062380`, 23 Entscheidungen, zuletzt 2025): Durch die Beendigung der Hauptmiete ende auch die Untermiete. **RS0101134**, **RS0020641** (Untermiete), **RS0038602** (Besatzungsmacht), **RS0010847** (Enteignung): nicht modelliert.
* **§ 1113, OGH RS0020742** (`ECLI:AT:OGH0002:1950:RS0020742`, 2 Entscheidungen, zuletzt 1987): »Ein Bestandvertrag, dessen Ende mit dem Eintritt eines künftigen Ereignisses vereinbart wird, ist als Vertrag von bestimmter Dauer anzusehen.« **RS0020734** (`ECLI:AT:OGH0002:1983:RS0020734`, 5 Entscheidungen, zuletzt 2020): Aus dem Abschluss eines Mietvertrages auf bestimmte Zeit folge die Bindung beider Vertragsteile für die vereinbarte Dauer; mangels gegenteiliger Vereinbarung könne weder der Vermieter noch der Mieter das Mietverhältnis vor der Zeit auflösen. **RS0020747** (`ECLI:AT:OGH0002:1974:RS0020747`, 5 Entscheidungen, zuletzt 1995): Bei Bestandverträgen mit bestimmter Dauer sei eine Kündigung zur Vertragsbeendigung nicht erforderlich und nicht zulässig; solche Verträge erlöschen durch den Verlauf der Zeit. **RS0026124** (`ECLI:AT:OGH0002:1956:RS0026124`, 2 Entscheidungen, zuletzt 2016): Mietverhältnisse, die ohne Kündigung erlöschen sollen, könnten nach mehr als halbjähriger Dauer nur aus wichtigen Gründen aufgelöst werden. **RS0117105**, **RS0018346** (Kündigungsverzicht, wichtiger Grund), **RS0020731**, **RS0079891** (Übergabsauftrag, § 567 ZPO), **RS0020736**, **RS0011853**: nicht modelliert.

## Spannungen

### § 1112: Bei Wiederherstellungspflicht oder Durchbrechung durch § 7 MRG löst sich der Vertrag nicht auf
**Art:** Einschränkung

**Wortlaut:** § 1112 „Der Bestandvertrag löset sich von selbst auf, wenn die bestandene Sache zu Grunde geht.“ (`NOR12018841`)

**Rechtsprechung:** OGH RS0069313: »Sofern eine Wiederherstellungspflicht besteht, wird der Mietvertrag trotz Untergangs des Mietgegenstandes nicht aufgelöst.« RS0118607: § 7 MRG durchbreche § 1112 ausgenommen bei Mietobjekten nach § 1 Abs 4 und 5 MRG.

**Modell:** Zwei Lesarten (`LesartUntergang`, `aufgeloest1112`): Nach dem Wortlaut löst sich der Vertrag auf, wenn die Sache zu Grunde geht; nach der Rechtsprechung nur, wenn keine Wiederherstellungspflicht besteht und § 7 MRG nicht durchbricht. Sie weichen nur ab, wenn die Sache zu Grunde ging und eine Wiederherstellungspflicht besteht oder § 7 MRG durchbricht (`lesarten_untergang_weichen_nur_ab`).

### § 1113: Auch ein an ein künftiges Ereignis geknüpftes Ende ist bestimmte Dauer
**Art:** Ergänzung

**Wortlaut:** § 1113 „Der Bestandvertrag erlischt auch durch den Verlauf der Zeit, welcher ausdrücklich oder stillschweigend, entweder durch den nach einem gewissen Zeitraume ausgemessenen Zins … oder durch die erklärte, oder aus den Umständen hervorleuchtende Absicht des Bestandnehmers bedungen worden ist.“ (`NOR12018842`)

**Rechtsprechung:** OGH RS0020742: »Ein Bestandvertrag, dessen Ende mit dem Eintritt eines künftigen Ereignisses vereinbart wird, ist als Vertrag von bestimmter Dauer anzusehen.«

**Modell:** Zwei Lesarten (`LesartBefristung`, `befristet1113`): Nach dem Wortlaut kommt es auf den Verlauf der Zeit an; nach der Rechtsprechung genügt auch ein an ein künftiges Ereignis geknüpftes Ende. Sie weichen nur ab, wenn sonst keine Befristung vorliegt und das Ende an ein künftiges Ereignis geknüpft ist (`lesarten_befristung_weichen_nur_ab`).

**Wortlautfragen** (nicht als Spannung geführt, weil Wortlaut und Rechtsprechung nicht belegt auseinandergehen):
* § 1112 „aus Verschulden des einen Theiles“: Ob beide Teile einander Ersatz schulden, wenn beide den Untergang verschuldet haben, sagt der Wortlaut nicht; das Modell gibt dann beiden den Anspruch, ohne Aufrechnung oder Mitverschulden (Annahme 3).
* § 1112 „Ersatz“: Umfang und Höhe sind nicht modelliert; das Modell sagt nur, wer einen Anspruch hat.
* § 1112 „zu Grunde geht“: Der rechtliche Untergang (RS0122971) und der Abbruchauftrag (RS0027764) werden als Eingabe `untergegangen` und in `abbruchLoestAuf1112` abgebildet; RS0027764 verlangt, dass feststeht, dass die Baugebrechen nicht beseitigt werden können oder nicht beseitigt werden müssen.
* § 1113 „ausdrücklich oder stillschweigend“ bezieht sich auf das Bedingen der Zeit; der Satz nennt zwei Wege der Befristung (nach dem Zeitraum bemessener Zins, Absicht des Bestandnehmers); ob die ausdrückliche Befristung selbständig neben diesen steht, sagt der Wortlaut nicht; das Modell lässt sie selbständig gelten (Annahme 4, `befristet_gdw`).
* § 1113 „Absicht des Bestandnehmers“: Die Absicht des Bestandgebers nennt der Wortlaut nicht; das Modell folgt dem Wortlaut. „hervorleuchtende“ ist eine Wertung und Eingabe.
* § 1113 „Verlauf der Zeit“: Ob der Vertrag am Tag des Endes noch besteht, sagt der Wortlaut nicht; das Modell lässt ihn bis einschließlich des Endtages bestehen (Annahme 5).

## Befunde

* **§ 1112 Satz 1: Geht die bestandene Sache zu Grunde, löst sich der Vertrag von selbst auf (`aufgeloest_wortlaut`, `abbruch_loest_auf_gdw`).**
* **§ 1112 Satz 2: Geschieht dies aus Verschulden des einen Teils, gebührt dem anderen Ersatz; bei einem Unglücksfall verantwortet kein Teil dem anderen etwas (`ersatz_bei_verschulden`, `ersatz_unglueck`, `ersatz_beide`).**
* **§ 1113: Der Bestandvertrag erlischt durch den Verlauf der Zeit, wenn die Zeit ausdrücklich oder stillschweigend bedungen wurde, durch zeitbemessenen Zins oder die Absicht des Bestandnehmers; kein Erlöschen vor dem Ende, am Folgetag Erlöschen (`befristet_gdw`, `besteht_am_endtag`, `erloschen_am_folgetag`, `unbefristet_besteht_fort`, `kuendigung_beispiele`).**
* **Spannungen und Lesarten:** `lesarten_untergang_weichen_nur_ab`, `lesarten_befristung_weichen_nur_ab`.

**Annahmen:** (1) Tage sind gültige Kalendertage; Beträge kommen nicht vor. (2) Ob die Sache zu Grunde ging, ob Verschulden vorliegt, ob die Absicht aus den Umständen hervorleuchtet, sind Tatsachen oder Wertungen und Eingaben; Wertungen sind `ja`, `nein`, `offen`. (3) Haben beide Teile den Untergang verschuldet, hat jeder einen Anspruch (kein Mitverschulden, keine Aufrechnung). (4) Eine ausdrückliche Befristung genügt für sich. (5) Der Vertrag besteht bis einschließlich des vereinbarten Endtages und erlischt am Folgetag; ein Fristablauf an einem Samstag, Sonntag oder Feiertag ist nicht modelliert (siehe `Grundlagen.Fristende`). (6) `nein` einer Wertung zu einem Satz heißt nur, dass die Vorschrift die Rechtsfolge nicht anordnet. (7) Bei einem befristeten Vertrag ist die ordentliche Kündigung vor dem Ende mangels gegenteiliger Vereinbarung nicht möglich (RS0020734, RS0020747); die Auflösung aus wichtigem Grund ist nicht modelliert.

## Nicht modelliert

* § 1112: Umfang und Höhe des Ersatzes, Mitverschulden, der rechtliche Untergang im Einzelnen (RS0122971), die Untermiete (RS0062380, RS0101134, RS0020641), die Enteignung (RS0010847), die Beschlagnahme (RS0038602), die Einzelheiten von § 7 MRG (die Vorschrift selbst wurde für dieses Modul nicht gelesen; RS0118607 ist nur als Eingabe abgebildet).
* § 1113: Die ordentliche Kündigung und deren Termine (§ 1114 ist nicht Gegenstand), der Übergabsauftrag nach § 567 ZPO (RS0020731, RS0079891), der Kündigungsverzicht und der wichtige Grund (RS0117105, RS0018346, RS0026124), der Endtermin bei Tod (RS0011853), der Endtermin ohne Kündigung (RS0020736).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1112, 1113 ABGB, OGH RS0069313, RS0118607, RS0020742 | `aufgeloest_wortlaut`, `lesarten_untergang_weichen_nur_ab`, `abbruch_loest_auf_gdw`, `ersatz_bei_verschulden`, `ersatz_unglueck`

namespace AustrianLawLean.ABGB.BestandEnde

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Untergang der Sache (§ 1112) -/

/-- Lesart zu § 1112: Wortlaut oder mit RS0069313 und RS0118607. -/
inductive LesartUntergang where
  /-- Der Vertrag löst sich auf, wenn die Sache zu Grunde geht. -/
  | wortlaut
  /-- Nicht bei Wiederherstellungspflicht und nicht, wenn § 7 MRG durchbricht. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 1112 Satz 1: Löst sich der Bestandvertrag von selbst auf? Eingaben: Die Sache ist zu Grunde gegangen (Wertung), es besteht eine Wiederherstellungspflicht, § 7 MRG durchbricht § 1112. -/
def aufgeloest1112 (l : LesartUntergang) (untergegangen : Wertung) (wiederherstellungspflicht mrg7Durchbricht : Bool) : Wertung :=
  match l with
  | .wortlaut => untergegangen
  | .rechtsprechung => untergegangen.und (Wertung.ofBool (!wiederherstellungspflicht && !mrg7Durchbricht))

/-- **Befund (§ 1112 Satz 1):** Nach dem Wortlaut löst sich der Vertrag genau dann auf, wenn die Sache zu Grunde gegangen ist. -/
theorem aufgeloest_wortlaut (u : Wertung) (w m : Bool) : aufgeloest1112 .wortlaut u w m = u := rfl

/-- **Befund (Spannung zu § 1112):** Die Lesarten weichen nur ab, wenn die Sache zu Grunde ging (oder das offen ist) und eine Wiederherstellungspflicht besteht oder § 7 MRG durchbricht. -/
theorem lesarten_untergang_weichen_nur_ab (u : Wertung) (w m : Bool)
    (h : aufgeloest1112 .wortlaut u w m ≠ aufgeloest1112 .rechtsprechung u w m) :
    u ≠ .nein ∧ (w = true ∨ m = true) := by
  cases u <;> cases w <;> cases m <;> simp_all [aufgeloest1112, Wertung.und, Wertung.ofBool]

/-- Beispiele (Grenzen): Untergang ohne Wiederherstellungspflicht löst nach beiden Lesarten auf; mit Wiederherstellungspflicht nur nach dem Wortlaut. -/
theorem untergang_beispiele :
    aufgeloest1112 .wortlaut .ja false false = .ja ∧ aufgeloest1112 .rechtsprechung .ja false false = .ja ∧
    aufgeloest1112 .wortlaut .ja true false = .ja ∧ aufgeloest1112 .rechtsprechung .ja true false = .nein ∧
    aufgeloest1112 .rechtsprechung .ja false true = .nein ∧ aufgeloest1112 .rechtsprechung .nein false false = .nein := by
  decide

/-- Abbruchauftrag wegen Baugebrechen (RS0027764): Er löst den Vertrag nur auf, wenn feststeht, dass die Baugebrechen nicht beseitigt werden können oder vom Bestandgeber nicht beseitigt werden müssen. -/
def abbruchLoestAuf1112 (nichtBeseitigbar nichtBeseitigenMuessen : Wertung) : Wertung :=
  nichtBeseitigbar.oder nichtBeseitigenMuessen

/-- **Befund (§ 1112 mit RS0027764):** Der Abbruchauftrag löst genau dann auf, wenn eine der beiden Voraussetzungen feststeht. -/
theorem abbruch_loest_auf_gdw (a b : Wertung) :
    abbruchLoestAuf1112 a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> decide

/-- Wer hat nach dem Untergang einen Anspruch auf Ersatz? -/
structure Anspruch1112 where
  /-- Der Bestandnehmer hat Anspruch auf Ersatz (der Bestandgeber hat verschuldet). -/
  bestandnehmer : Wertung
  /-- Der Bestandgeber hat Anspruch auf Ersatz (der Bestandnehmer hat verschuldet). -/
  bestandgeber : Wertung
  deriving DecidableEq, Repr

/-- § 1112 Satz 2: Geschieht der Untergang aus Verschulden des einen Teils, gebührt dem anderen Ersatz; bei einem Unglücksfall ist kein Teil dem anderen verantwortlich. Eingaben: Verschulden des Bestandgebers und des Bestandnehmers (Wertungen); beide `nein` ist der Unglücksfall. -/
def ersatz1112 (verschuldenBestandgeber verschuldenBestandnehmer : Wertung) : Anspruch1112 :=
  ⟨verschuldenBestandgeber, verschuldenBestandnehmer⟩

/-- **Befund (§ 1112 Satz 2):** Verschuldet der Bestandgeber den Untergang, hat der Bestandnehmer Anspruch, und umgekehrt. -/
theorem ersatz_bei_verschulden :
    ersatz1112 .ja .nein = ⟨.ja, .nein⟩ ∧ ersatz1112 .nein .ja = ⟨.nein, .ja⟩ := by
  decide

/-- **Befund (§ 1112 Satz 2):** Bei einem Unglücksfall hat kein Teil einen Anspruch. -/
theorem ersatz_unglueck : ersatz1112 .nein .nein = ⟨.nein, .nein⟩ := by decide

/-- **Befund (§ 1112 Satz 2):** Haben beide verschuldet, hat nach dem Modell jeder Anspruch (Annahme 3). -/
theorem ersatz_beide : ersatz1112 .ja .ja = ⟨.ja, .ja⟩ := by decide

/-! ## Verlauf der Zeit (§ 1113) -/

/-- Lesart zu § 1113: Wortlaut oder mit RS0020742 (Ende durch künftiges Ereignis ist bestimmte Dauer). -/
inductive LesartBefristung where
  /-- Nur der Verlauf der Zeit. -/
  | wortlaut
  /-- Auch ein an ein künftiges Ereignis geknüpftes Ende. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 1113: Wurde der Verlauf der Zeit bedungen? Eingaben: ausdrücklich bedungen; durch den nach einem Zeitraum ausgemessenen Zins (Tag-, Wochen-, Monatszimmer); durch die erklärte Absicht des Bestandnehmers; durch die aus den Umständen hervorleuchtende Absicht des Bestandnehmers (Wertung); das Ende ist an ein künftiges Ereignis geknüpft (nur nach der Lesart der Rechtsprechung). -/
def befristet1113 (l : LesartBefristung) (ausdruecklich zinsNachZeitraum erklaerteAbsicht : Bool)
    (absichtAusUmstaenden : Wertung) (endeAnEreignis : Bool) : Wertung :=
  let zeit := Wertung.ofBool (ausdruecklich || zinsNachZeitraum || erklaerteAbsicht) |>.oder absichtAusUmstaenden
  match l with
  | .wortlaut => zeit
  | .rechtsprechung => zeit.oder (Wertung.ofBool endeAnEreignis)

/-- **Befund (§ 1113):** Nach dem Wortlaut ist der Vertrag befristet genau dann, wenn die Zeit ausdrücklich, durch zeitbemessenen Zins oder durch die erklärte Absicht bedungen ist oder die Absicht aus den Umständen hervorleuchtet. -/
theorem befristet_gdw (a z e : Bool) (u : Wertung) (r : Bool) :
    befristet1113 .wortlaut a z e u r = .ja ↔ (a = true ∨ z = true ∨ e = true ∨ u = .ja) := by
  cases a <;> cases z <;> cases e <;> cases u <;> cases r <;> decide

/-- **Befund (Spannung zu § 1113):** Die Lesarten weichen nur ab, wenn nach dem Wortlaut keine Befristung feststeht und das Ende an ein künftiges Ereignis geknüpft ist. -/
theorem lesarten_befristung_weichen_nur_ab (a z e : Bool) (u : Wertung) (r : Bool)
    (h : befristet1113 .wortlaut a z e u r ≠ befristet1113 .rechtsprechung a z e u r) :
    r = true ∧ befristet1113 .wortlaut a z e u r ≠ .ja := by
  cases a <;> cases z <;> cases e <;> cases u <;> cases r <;> simp_all [befristet1113, Wertung.oder, Wertung.ofBool]

/-- Beispiele (Nicht-Leerheit): Tageszimmer (zeitbemessener Zins) ist befristet; ohne jeden Hinweis nicht; nur ein künftiges Ereignis als Ende: nach der Rechtsprechung ja, nach dem Wortlaut nicht. -/
theorem befristung_beispiele :
    befristet1113 .wortlaut false true false .nein false = .ja ∧
    befristet1113 .wortlaut false false false .nein false = .nein ∧
    befristet1113 .wortlaut false false false .nein true = .nein ∧
    befristet1113 .rechtsprechung false false false .nein true = .ja ∧
    befristet1113 .wortlaut false false false .offen false = .offen := by
  decide

/-- Besteht der befristete Vertrag am Stichtag noch? Er besteht bis einschließlich des Endtages und erlischt am Folgetag (Annahme 5); ein unbefristeter Vertrag erlischt nicht durch Zeitverlauf. -/
def besteht1113 (befristet : Bool) (ende stichtag : Datum) : Bool :=
  !befristet || Datum.le stichtag ende

/-- **Befund (§ 1113, Grenze):** Am Endtag besteht der befristete Vertrag noch. -/
theorem besteht_am_endtag (e : Datum) : besteht1113 true e e = true := by
  simp [besteht1113, Datum.le]

/-- **Befund (§ 1113, Grenze):** Am Tag nach dem Ende ist der befristete Vertrag erloschen (Ende 31. 12. 2027). -/
theorem erloschen_am_folgetag :
    besteht1113 true ⟨2027, 12, 31⟩ ⟨2028, 1, 1⟩ = false ∧ besteht1113 true ⟨2027, 12, 31⟩ ⟨2027, 12, 30⟩ = true ∧
    besteht1113 true ⟨2028, 2, 28⟩ (Datum.plusTage ⟨2028, 2, 28⟩ 1) = false := by
  decide +kernel

/-- **Befund (§ 1113):** Ein nicht befristeter Vertrag erlischt nicht durch den Verlauf der Zeit. -/
theorem unbefristet_besteht_fort (e s : Datum) : besteht1113 false e s = true := by
  simp [besteht1113]

/-- Ist eine ordentliche Kündigung vor dem Ende möglich? Beim befristeten Vertrag nur, wenn es gegenteilig vereinbart ist (RS0020734, RS0020747); beim unbefristeten ist sie möglich (ihre Voraussetzungen sind nicht Gegenstand). -/
def kuendigungVorEnde1113 (befristet gegenteiligVereinbart : Bool) : Bool :=
  !befristet || gegenteiligVereinbart

/-- **Befund (§ 1113 mit RS0020734):** Beim befristeten Vertrag ist ohne gegenteilige Vereinbarung die Kündigung vor dem Ende ausgeschlossen. -/
theorem kuendigung_beispiele :
    kuendigungVorEnde1113 true false = false ∧ kuendigungVorEnde1113 true true = true ∧
    kuendigungVorEnde1113 false false = true := by
  decide

end AustrianLawLean.ABGB.BestandEnde
