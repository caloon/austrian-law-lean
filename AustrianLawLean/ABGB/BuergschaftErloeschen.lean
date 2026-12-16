import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.BuergschaftVertrag

/-!
# Erlöschen der Bürgschaft: mit der Hauptschuld, durch Zeit und nach dem Tod des Bürgen (§§ 1363, 1367 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1363 (`NOR12019108`), § 1367 (`NOR12019112`). Der Vertrag steht in `ABGB.BuergschaftVertrag` (§ 1353: Umfang), der Schutz des Bürgen in `ABGB.BuergschaftSchutz` (§ 1366: Aufhebung), die Verjährung allgemein in `ABGB.Verjaehrung`.

Zitate:
* **§ 1363 ABGB (Arten der Erlöschung der Bürgschaft):** „Die Verbindlichkeit des Bürgen hört verhältnißmäßig mit der Verbindlichkeit des Schuldners auf. Hat sich der Bürge nur auf eine gewisse Zeit verpflichtet; so haftet er nur für diesen Zeitraum. Die Entlassung eines Mitbürgen kommt diesem zwar gegen den Gläubiger; aber nicht gegen die übrigen Mitbürgen zu Statten (§. 896).“
* **§ 1367 ABGB:** „Ist der Bürgschaftsvertrag weder durch eine Hypothek, noch durch ein Faustpfand befestiget; so erlischt er binnen drey Jahren nach dem Tode des Bürgen, wenn der Gläubiger in der Zwischenzeit unterlassen hat, von dem Erben die verfallene Schuld gerichtlich oder außergerichtlich einzumahnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1363"` (17 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1367"` (4 Treffer, alle gelesen). Nicht abgefragt: die übrigen sieben Treffer zu § 1363, VwGH und VfGH.
* **§ 1363, OGH RS0032155** (`ECLI:AT:OGH0002:1974:RS0032155`, 2 Ob 237/74 u. a.; zuletzt 27. 4. 2026): »Bürgschaften können ohne Rücksicht auf die Dauer des zu befestigenden Rechtsgeschäftes zeitlich begrenzt werden.« **RS0032272** (`ECLI:AT:OGH0002:1973:RS0032272`, 5 Ob 57/73 u. a.; zuletzt 27. 4. 2026): Bankgarantien seien üblicherweise befristet, »aber auch Bürgschaften können zeitlich begrenzt werden«.
* **§ 1363, OGH RS0111691** (`ECLI:AT:OGH0002:1999:RS0111691`, 1 Ob 326/98t u. a.; zuletzt 27. 2. 2025): »Eine Bürgschaft als Dauerschuldverhältnis kann entweder durch ordentliche oder durch außerordentliche Kündigung mit der Wirkung ex nunc beendet werden. Eine Bürgschaft auf unbestimmte Zeit kann nach angemessener Dauer aufgelöst werden, es sei denn, die Bürgenhaftung wäre unwiderruflich übernommen worden, was deren Beendigung nur mehr aus wichtigen Gründen zuließe.«
* **§ 1363, OGH RS0032209** (`ECLI:AT:OGH0002:1981:RS0032209`, 1 Ob 599/81 u. a.; zuletzt 29. 11. 2021): »Die Bürgschaftsschuld verjährt ohne Rücksicht auf die für die Hauptschuld geltende Verjährung in dreißig Jahren und nur bei tatsächlicher früherer Verjährung der Hauptschuld mit dieser«; eine Unterbrechung der Verjährung gegen den Hauptschuldner müsse der Bürge innerhalb der dreißigjährigen Verjährungsfrist gegen sich gelten lassen. **RS0032296** (`ECLI:AT:OGH0002:1933:RS0032296`, 3 Ob 1124/32 u. a.; zuletzt 23. 10. 2018): »Die Verpflichtung aus der Bürgschaft verjährt in dreißig Jahren; sie erlischt aber, wenn die Hauptschuld infolge Ablaufs einer kürzeren Verjährungsfrist erloschen ist.«
* **§ 1363, OGH RS0013962** (`ECLI:AT:OGH0002:1979:RS0013962`, 5 Ob 569/79 u. a.; zuletzt 30. 3. 2022): Die bloße Bekundung der auf der (irrigen) Annahme einer vollständigen Tilgung der verbürgten Hauptschuld beruhenden Rechtsmeinung, der Bürge werde im Hinblick auf seine Zahlung aus der Haftung entlassen, sei als Wissenserklärung zu beurteilen. Siehe Spannungen.
* **§ 1363, OGH RS0017488** (`ECLI:AT:OGH0002:1983:RS0017488`, 1 Ob 772/82, 7 Ob 201/06v; 27. 9. 2006): Dem Bürgen (und Zahler) stehe ein Regressrecht nicht nur gegen den Mitbürgen, sondern auch gegen den zu, der der Schuld eines anderen zu Sicherungszwecken als Mitschuldner beigetreten ist; dieser Regressanspruch werde durch die Entlassung dieses Mitschuldners aus der Haftung durch den Gläubiger nicht berührt. Das trägt den Gedanken von Satz 3 in `entlassungWirkt`.
* **§ 1363, OGH RS0016906, RS0087235, RS0109452** (je gelesen): Klausel im Vertragsformblatt, der Kreditgeber dürfe dem Kreditnehmer auch ohne Wissen des Bürgen Stundung oder Laufzeitverlängerung gewähren, bedeute im Regelfall keine gröbliche Benachteiligung (RS0016906); Verzicht auf eine dingliche Haftung (RS0087235, siehe `ABGB.BuergschaftSchutz`); Vollstreckung des Urteils auf Befreiung des Bürgen und Zahlers nach § 353 EO (RS0109452). Nicht modelliert.
* **§ 1367, OGH RS0032352** (`ECLI:AT:OGH0002:1980:RS0032352`, 3 Ob 549/80; 11. 6. 1980): »Bei der Bestimmung des § 1367 handelt es sich nicht um eine Verjährungsfrist, innerhalb welcher der Gläubiger sein an sich zeitlich unbeschränktes Recht geltend machen müßte, sondern um eine unter bestimmten Voraussetzungen eintretende gesetzliche Befristung des Gläubigerrechtes.« **RS0032358** (`ECLI:AT:OGH0002:1980:RS0032358`, 3 Ob 549/80, 9 ObA 298/99k; 15. 12. 1999): Verfristung nach § 1367 und Verjährung seien »zwei verschiedene Rechtseinrichtungen mit unterschiedlichen Voraussetzungen und Folgen«; der Einwand des Erlöschens nach § 1367 könne nicht als allgemeiner Verjährungseinwand aufgefasst werden. **RS0032354** (`ECLI:AT:OGH0002:1980:RS0032354`, 3 Ob 549/80; 11. 6. 1980): »§1367 ABGB findet auf die Wechselbürgschaft keine Anwendung.«
* **§ 1367, OGH RS0032209**: siehe zu § 1363 (auch zu § 1367 verzeichnet).

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1363 Satz 1 sagt, die Verbindlichkeit des Bürgen höre „verhältnißmäßig“ mit der des Schuldners auf. Ob das heißt, die Haftung sei höchstens so hoch wie der Rest der Hauptschuld, oder ob eine anteilige Kürzung gemeint ist, sagt der Wortlaut nicht; das Modell nimmt den Höchstbetrag (Rest der Hauptschuld) und verwendet `haftungCent` aus `ABGB.BuergschaftVertrag`.
* § 1363 Satz 2 sagt, der auf eine gewisse Zeit verpflichtete Bürge hafte „nur für diesen Zeitraum“; ob die Haftung am letzten Tag des Zeitraums noch besteht, sagt der Wortlaut nicht. Das Modell lässt den Fall des Zeitpunkts auf der Grenze offen (`haftetZeitpunkt`).
* § 1367 sagt „binnen drey Jahren nach dem Tode“; wie die Frist berechnet wird, wurde nicht untersucht. Das Modell nimmt die Zahl der vollendeten Jahre seit dem Tod als Eingabe.
* § 1367 sagt „von dem Erben die verfallene Schuld“: ob die Einmahnung bei jedem von mehreren Erben nötig ist, sagt der Wortlaut nicht; das Modell nimmt die Einmahnung beim Erben als Eingabe.

**Offene Frage der Rechtsprechung (nicht entschieden):** RS0013962 beurteilt die Bekundung, der Bürge werde nach der Zahlung (irrig) aus der Haftung entlassen, als Wissenserklärung; RS0032348 (`ABGB.BuergschaftSchutz`) sagt zur Erklärung der Entlassung oder des Erlöschens, sie sei eine Willenserklärung. Wie beide zusammenpassen, wurde nicht untersucht; das Modell führt die Frage nicht.

### § 1363: Verjährung der Bürgschaftsschuld nach dreißig Jahren
**Art:** Ergänzung

**Wortlaut:** § 1363 nennt als Arten der Erlöschung nur das verhältnismäßige Erlöschen mit der Hauptschuld, die Befristung und die Entlassung eines Mitbürgen; eine Verjährung der Bürgschaftsschuld nennt er nicht (`NOR12019108`).

**Rechtsprechung:** OGH RS0032209: »Die Bürgschaftsschuld verjährt ohne Rücksicht auf die für die Hauptschuld geltende Verjährung in dreißig Jahren und nur bei tatsächlicher früherer Verjährung der Hauptschuld mit dieser«. RS0032296: Sie erlösche, wenn die Hauptschuld durch eine kürzere Verjährungsfrist erloschen ist.

**Modell:** Beide Lesarten sind als `LesartZeit` geführt (`lesarten_zeit_weichen_nur_nach_dreissig_jahren_ab`, `lesarten_zeit_beispiel`).

### § 1363: Kündigung der Bürgschaft als Dauerschuldverhältnis
**Art:** Ergänzung

**Wortlaut:** § 1363 Satz 2 nennt die Verpflichtung „auf eine gewisse Zeit“; von einer Kündigung ist nicht die Rede (`NOR12019108`).

**Rechtsprechung:** OGH RS0111691: Die Bürgschaft als Dauerschuldverhältnis könne durch ordentliche oder außerordentliche Kündigung mit der Wirkung ex nunc beendet werden; die Bürgschaft auf unbestimmte Zeit nach angemessener Dauer, außer bei unwiderruflicher Übernahme, dann nur aus wichtigen Gründen.

**Modell:** Beide Lesarten sind als `LesartBeendigung` geführt (`lesarten_beendigung_weichen_nur_bei_kuendigung_ab`, `lesarten_beendigung_beispiel`).

## Befunde

* **§ 1363: Die Haftung des Bürgen endet mit der Hauptschuld (`haftung_endet_mit_hauptschuld`); die Haftung nach Befristung besteht im Zeitraum, nicht danach, auf der Grenze bleibt sie offen (`befristung_zeitraum`, `befristung_grenze_offen`); die Entlassung eines Mitbürgen wirkt gegenüber dem Gläubiger, nicht gegenüber den übrigen Mitbürgen (`entlassung_nur_gegenueber_glaeubiger`); Lesarten zur Verjährung und zur Kündigung, siehe Spannungen.**
* **§ 1367: Die Bürgschaft erlischt drei Jahre nach dem Tod des Bürgen, wenn sie nicht durch Hypothek oder Faustpfand befestigt ist und der Gläubiger den Erben nicht eingemahnt hat (`erloschen_nach_tod_voraussetzungen`); jede der Bedingungen allein verhindert das Erlöschen (`erloschen_nach_tod_grenzen`, `ohne_ablauf_kein_erloeschen`); bei Wechselbürgschaft gilt § 1367 nicht (`wechselbuergschaft_nicht_erfasst`); die Verfristung ist keine Verjährung (`verfristung_kein_verjaehrungseinwand`).**
* **Nicht-Leerheit:** `erloeschen_beispiele` erreicht jeden Ausgang der Entscheidungsfunktionen.

**Annahmen:** (1) Die Tatsachen (Hauptschuld, Zeit, Befristung, Einmahnung, Befestigung) sind Eingaben. (2) „Angemessene Dauer“ und „wichtiger Grund“ sind Wertungen (`ja`, `nein`, `offen`). (3) Zeiten sind in vollendeten Jahren oder in Tagen als natürliche Zahlen gegeben. (4) Die Verjährung der Hauptschuld ist Eingabe: das Erlöschen der Hauptschuld, gleich aus welchem Grund, beendet die Bürgschaft. (5) Die Befestigung nach § 1367 durch Hypothek oder Faustpfand ist ein einziges Merkmal (Eingabe).

## Nicht modelliert

* § 1363: Anrechnung von Teilzahlungen (siehe `ABGB.BuergschaftVertrag`), Klauseln im Formblatt (RS0016906), Verzicht auf eine dingliche Haftung (RS0087235), Vollstreckung auf Befreiung des Bürgen (RS0109452), die übrigen sieben nicht abgefragten Treffer, Unterbrechung der Verjährung gegen den Hauptschuldner (RS0032209), Regress gegen den Mitschuldner im Einzelnen (RS0017488, siehe `ABGB.BuergschaftRueckgriff`), Garantie und Patronatserklärung.
* § 1367: Berechnung der Frist, mehrere Erben, Inhalt der Einmahnung, Wirkung der Befestigung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1363, 1367 ABGB, OGH RS0032155, RS0111691, RS0032209, RS0032358 | `haftung_endet_mit_hauptschuld`, `lesarten_zeit_beispiel`, `erloschen_nach_tod_grenzen`, `wechselbuergschaft_nicht_erfasst`

namespace AustrianLawLean.ABGB.BuergschaftErloeschen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.BuergschaftVertrag

/-! ## Erlöschen mit der Hauptschuld (§ 1363 Satz 1 ABGB) -/

/-- § 1363 Satz 1: Die Verbindlichkeit des Bürgen hört „verhältnißmäßig mit der Verbindlichkeit des Schuldners“ auf: Sie ist höchstens so hoch wie der Rest der Hauptschuld (Cent) und höchstens der vereinbarte Höchstbetrag. -/
def haftungNachTilgungCent (hoechstbetragCent restHauptschuldCent : Nat) : Nat := haftungCent hoechstbetragCent restHauptschuldCent

/-- **Befund (§ 1363 Satz 1):** Ist die Hauptschuld erloschen (Rest 0), haftet der Bürge nicht mehr; je weniger Hauptschuld übrig ist, desto weniger haftet er höchstens. -/
theorem haftung_endet_mit_hauptschuld (h r r' : Nat) (hr : r ≤ r') :
    haftungNachTilgungCent h 0 = 0 ∧ haftungNachTilgungCent h r ≤ haftungNachTilgungCent h r' := by
  simp only [haftungNachTilgungCent, haftungCent]
  omega

/-! ## Befristung (§ 1363 Satz 2 ABGB) -/

/-- § 1363 Satz 2: Hat sich der Bürge nur auf eine gewisse Zeit verpflichtet, haftet er nur für diesen Zeitraum. `ende`: letzter Tag des Zeitraums; `zeitpunkt`: Tag der Frage. Auf der Grenze sagt der Wortlaut nichts (offen); ohne Befristung gibt es kein Ende. -/
def haftetZeitpunkt (ende : Option Nat) (zeitpunkt : Nat) : Wertung :=
  match ende with
  | none => .ja
  | some e => if zeitpunkt < e then .ja else if zeitpunkt = e then .offen else .nein

/-- **Befund (§ 1363 Satz 2):** Vor dem Ende der Frist haftet der Bürge, danach nicht; ohne Befristung immer. -/
theorem befristung_zeitraum :
    haftetZeitpunkt (some 100) 99 = .ja ∧ haftetZeitpunkt (some 100) 101 = .nein ∧ haftetZeitpunkt none 1000000 = .ja := by decide

/-- **Befund (§ 1363 Satz 2, Grenze):** Auf dem Tag des Endes lässt der Wortlaut die Frage offen. -/
theorem befristung_grenze_offen : haftetZeitpunkt (some 100) 100 = .offen := by decide

/-- Wie das Erlöschen durch Zeit gelesen wird. -/
inductive LesartZeit where
  /-- Nur der Wortlaut des § 1363: Befristung und Erlöschen mit der Hauptschuld, keine eigene Verjährung. -/
  | nurWortlaut
  /-- Mit der Verjährung der Bürgschaftsschuld nach dreißig Jahren (RS0032209, RS0032296). -/
  | mitDreissigJahren
  deriving DecidableEq, Repr

/-- Ist die Bürgschaftsschuld erloschen? `jahre`: seit Fälligkeit vergangene vollendete Jahre; `hauptschuldErloschen`: die Hauptschuld ist erloschen, gleich aus welchem Grund (auch durch kürzere Verjährung, RS0032296). -/
def buergschaftErloschenDurchZeit (l : LesartZeit) (jahre : Nat) (hauptschuldErloschen : Bool) : Bool :=
  hauptschuldErloschen || (match l with
    | .nurWortlaut => false
    | .mitDreissigJahren => decide (30 ≤ jahre))

/-- **Befund (Lesarten zu § 1363):** Die Lesarten weichen nur ab, wenn die Hauptschuld nicht erloschen ist und dreißig Jahre vergangen sind. -/
theorem lesarten_zeit_weichen_nur_nach_dreissig_jahren_ab (j : Nat) (e : Bool)
    (h : buergschaftErloschenDurchZeit .nurWortlaut j e ≠ buergschaftErloschenDurchZeit .mitDreissigJahren j e) :
    e = false ∧ 30 ≤ j := by
  cases e <;> simp_all [buergschaftErloschenDurchZeit]

/-- **Befund (Lesarten zu § 1363), Nicht-Leerheit und Grenze:** Nach 29 Jahren weichen die Lesarten nicht ab; nach 30 Jahren ohne erloschene Hauptschuld erlischt die Bürgschaft nur nach der zweiten Lesart; ist die Hauptschuld erloschen, nach beiden. -/
theorem lesarten_zeit_beispiel :
    buergschaftErloschenDurchZeit .mitDreissigJahren 29 false = false ∧ buergschaftErloschenDurchZeit .mitDreissigJahren 30 false = true ∧
    buergschaftErloschenDurchZeit .nurWortlaut 30 false = false ∧ buergschaftErloschenDurchZeit .nurWortlaut 0 true = true := by
  decide

/-! ## Kündigung der Dauerbürgschaft (RS0111691) -/

/-- Wie die Beendigung durch Kündigung gelesen wird. -/
inductive LesartBeendigung where
  /-- Nur der Wortlaut: Befristung und Erlöschen mit der Hauptschuld, keine Kündigung. -/
  | nurWortlaut
  /-- Mit der Kündigung nach RS0111691. -/
  | mitKuendigung
  deriving DecidableEq, Repr

/-- Wie gekündigt wird. -/
inductive Kuendigung where
  /-- Ordentliche Kündigung: bei Bürgschaft auf unbestimmte Zeit nach angemessener Dauer, außer bei unwiderruflicher Übernahme. -/
  | ordentlich
  /-- Außerordentliche Kündigung aus wichtigem Grund. -/
  | ausserordentlich
  deriving DecidableEq, Repr

/-- RS0111691: Kann die Bürgschaft durch Kündigung ex nunc beendet werden? `aufUnbestimmteZeit`: die Bürgschaft ist nicht befristet; `angemesseneDauer`, `wichtigerGrund`: Wertungen; `unwiderruflich`: die Bürgenhaftung wurde unwiderruflich übernommen. -/
def kuendigungMoeglich (l : LesartBeendigung) (k : Kuendigung) (aufUnbestimmteZeit unwiderruflich : Bool)
    (angemesseneDauer wichtigerGrund : Wertung) : Wertung :=
  match l with
  | .nurWortlaut => .nein
  | .mitKuendigung =>
    match k with
    | .ausserordentlich => wichtigerGrund
    | .ordentlich => und (ofBool (aufUnbestimmteZeit && !unwiderruflich)) angemesseneDauer

/-- **Befund (Lesarten zu § 1363):** Die Lesarten weichen nur bei möglicher Kündigung ab: Nach dem Wortlaut gibt es keine, nach der Rechtsprechung die außerordentliche aus wichtigem Grund und die ordentliche unter den genannten Bedingungen. -/
theorem lesarten_beendigung_weichen_nur_bei_kuendigung_ab (k : Kuendigung) (u w : Bool) (d g : Wertung)
    (h : kuendigungMoeglich .nurWortlaut k u w d g ≠ kuendigungMoeglich .mitKuendigung k u w d g) :
    kuendigungMoeglich .mitKuendigung k u w d g ≠ .nein := by
  simp only [kuendigungMoeglich] at h ⊢
  intro hc
  exact h hc.symm

/-- **Befund (RS0111691), Nicht-Leerheit und Grenzen:** Die ordentliche Kündigung der unbefristeten Bürgschaft nach angemessener Dauer ist möglich; bei unwiderruflicher Übernahme nicht, dann nur außerordentlich aus wichtigem Grund; ohne die Lesart nie. -/
theorem lesarten_beendigung_beispiel :
    kuendigungMoeglich .mitKuendigung .ordentlich true false .ja .nein = .ja ∧
    kuendigungMoeglich .mitKuendigung .ordentlich true true .ja .nein = .nein ∧
    kuendigungMoeglich .mitKuendigung .ausserordentlich true true .ja .ja = .ja ∧
    kuendigungMoeglich .mitKuendigung .ordentlich false false .ja .nein = .nein ∧
    kuendigungMoeglich .mitKuendigung .ordentlich true false .offen .nein = .offen ∧
    kuendigungMoeglich .nurWortlaut .ausserordentlich true true .ja .ja = .nein := by
  decide

/-! ## Entlassung eines Mitbürgen (§ 1363 Satz 3 ABGB) -/

/-- Gegen wen die Wirkung der Entlassung eines Mitbürgen geprüft wird. -/
inductive Gegenueber where
  /-- Der Gläubiger. -/
  | glaeubiger
  /-- Die übrigen Mitbürgen. -/
  | uebrigeMitbuergen
  deriving DecidableEq, Repr

/-- § 1363 Satz 3: Die Entlassung eines Mitbürgen kommt diesem „gegen den Gläubiger; aber nicht gegen die übrigen Mitbürgen zu Statten“. -/
def entlassungWirkt : Gegenueber → Bool
  | .glaeubiger => true
  | .uebrigeMitbuergen => false

/-- **Befund (§ 1363 Satz 3):** Der Entlassene ist gegenüber dem Gläubiger frei, den übrigen Mitbürgen gegenüber nicht. -/
theorem entlassung_nur_gegenueber_glaeubiger :
    entlassungWirkt .glaeubiger = true ∧ entlassungWirkt .uebrigeMitbuergen = false := by decide

/-! ## Erlöschen nach dem Tod des Bürgen (§ 1367 ABGB) -/

/-- § 1367: Ist der Bürgschaftsvertrag weder durch eine Hypothek noch durch ein Faustpfand befestigt, erlischt er binnen drei Jahren nach dem Tod des Bürgen, wenn der Gläubiger in der Zwischenzeit unterlassen hat, den Erben einzumahnen. Nach RS0032354 gilt das nicht für die Wechselbürgschaft. -/
def erloschenNachTod (wechselbuergschaft befestigtDurchPfand erbeEingemahnt : Bool) (vollendeteJahreSeitTod : Nat) : Bool :=
  !wechselbuergschaft && !befestigtDurchPfand && !erbeEingemahnt && decide (3 ≤ vollendeteJahreSeitTod)

/-- **Befund (§ 1367):** Sind alle Voraussetzungen erfüllt (keine Wechselbürgschaft, keine Befestigung, keine Einmahnung, drei Jahre), erlischt die Bürgschaft. -/
theorem erloschen_nach_tod_voraussetzungen : erloschenNachTod false false false 3 = true := by decide

/-- **Befund (§ 1367, Grenzen beidseitig):** Fehlt eine einzelne Voraussetzung (Befestigung, Einmahnung, Wechselbürgschaft, oder erst zwei Jahre), erlischt die Bürgschaft nicht. -/
theorem erloschen_nach_tod_grenzen :
    erloschenNachTod false true false 10 = false ∧ erloschenNachTod false false true 10 = false ∧
    erloschenNachTod true false false 10 = false ∧ erloschenNachTod false false false 2 = false := by decide

/-- **Befund (§ 1367):** Vor Ablauf der drei Jahre erlischt die Bürgschaft in keinem Fall. -/
theorem ohne_ablauf_kein_erloeschen (w b e : Bool) (j : Nat) (hj : j < 3) : erloschenNachTod w b e j = false := by
  have : ¬ (3 ≤ j) := by omega
  simp [erloschenNachTod, this]

/-- **Befund (RS0032354):** Bei Wechselbürgschaft erlischt die Bürgschaft nach § 1367 nie. -/
theorem wechselbuergschaft_nicht_erfasst (b e : Bool) (j : Nat) : erloschenNachTod true b e j = false := by
  simp [erloschenNachTod]

/-- Welche Einwendung der Schuldner erhebt. -/
inductive Einwand where
  /-- Allgemeiner Verjährungseinwand. -/
  | verjaehrung
  /-- Erlöschen nach § 1367 (Verfristung, gesetzliche Befristung des Gläubigerrechts). -/
  | verfristungNachBuergentod
  deriving DecidableEq, Repr

/-- RS0032358: Der Einwand des Erlöschens nach § 1367 kann nicht als allgemeiner Verjährungseinwand aufgefasst werden. -/
def istAllgemeinerVerjaehrungseinwand : Einwand → Bool
  | .verjaehrung => true
  | .verfristungNachBuergentod => false

/-- **Befund (RS0032358, RS0032352):** Die Verfristung nach § 1367 ist kein allgemeiner Verjährungseinwand. -/
theorem verfristung_kein_verjaehrungseinwand :
    istAllgemeinerVerjaehrungseinwand .verfristungNachBuergentod = false ∧ istAllgemeinerVerjaehrungseinwand .verjaehrung = true := by decide

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang jeder Entscheidungsfunktion kommt vor. -/
theorem erloeschen_beispiele :
    haftungNachTilgungCent 10000 0 = 0 ∧ haftungNachTilgungCent 10000 4000 = 4000 ∧ haftungNachTilgungCent 10000 20000 = 10000 ∧
    haftetZeitpunkt (some 30) 10 = .ja ∧ haftetZeitpunkt (some 30) 30 = .offen ∧ haftetZeitpunkt (some 30) 31 = .nein ∧
    erloschenNachTod false false false 3 = true ∧ erloschenNachTod false false false 2 = false ∧
    entlassungWirkt .glaeubiger = true ∧ entlassungWirkt .uebrigeMitbuergen = false := by
  decide

end AustrianLawLean.ABGB.BuergschaftErloeschen
