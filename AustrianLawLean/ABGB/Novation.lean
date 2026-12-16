import AustrianLawLean.Grundlagen.Wertung

/-!
# Umänderung von Rechten und Verbindlichkeiten, Novation (§§ 1375 bis 1378 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1375 (`NOR12019120`), § 1376 (`NOR12019121`), § 1377 (`NOR12019122`), § 1378 (`NOR12019123`). Die Bürgschaft steht in `ABGB.BuergschaftVertrag` und den folgenden Modulen, das Pfand in `ABGB.Pfandvertrag`. Die sonstige Änderung ohne Novation (§ 1379) und die Schuldübernahme (§ 1405) sind nicht Teil dieses Moduls.

Zitate:
* **§ 1375 ABGB (Umänderung der Rechte und Verbindlichkeiten):** „Es hängt von dem Willen des Gläubigers und des Schuldners ab, ihre gegenseitigen willkührlichen Rechte und Verbindlichkeiten umzuändern. Die Umänderung kann ohne, oder mit Hinzukunft einer dritten Person, und zwar entweder eines neuen Gläubigers, oder eines neuen Schuldners geschehen.“
* **§ 1376 ABGB (1) durch Novation):** „Die Umänderung ohne Hinzukunft einer dritten Person findet Statt, wenn der Rechtsgrund, oder wenn der Hauptgegenstand einer Forderung verwechselt wird, folglich die alte Verbindlichkeit in eine neue übergeht.“
* **§ 1377 ABGB:** „Eine solche Umänderung heißt Neuerungsvertrag (Novation). Vermöge dieses Vertrages hört die vorige Hauptverbindlichkeit auf, und die neue nimmt zugleich ihren Anfang.“
* **§ 1378 ABGB:** „Die mit der vorigen Hauptverbindlichkeit verknüpften Bürgschafts- Pfand- und anderen Rechte erlöschen durch den Neuerungsvertrag, wenn die Theilnehmer nicht durch ein besonderes Einverständniß hierüber etwas Anderes festgesetzt haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1375"` (176 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1376"` (53 Treffer, die ersten zehn gelesen), `"ABGB §1377"` (7 Treffer, alle gelesen), `"ABGB §1378"` (7 Treffer, alle gelesen). Nicht abgefragt: die übrigen 166 Treffer zu § 1375 und 43 zu § 1376, VwGH und VfGH.
* **§ 1376, OGH RS0032417** (`ECLI:AT:OGH0002:1971:RS0032417`, 1 Ob 318/71 u. a.; zuletzt 20. 10. 2026): »Zur Novation gehört die Absicht der Parteien, durch die Konstituierung einer neuen Verbindlichkeit die alte zu tilgen (der animus novandi). Sonst bestehen beide nebeneinander.« Die Absicht brauche nicht ausdrücklich erklärt zu werden, sie könne auch aus den Umständen hervorleuchten; »keinesfalls wird sie aber im Zweifel vermutet, sondern die alte Verbindlichkeit nicht für aufgelöst gehalten, so lange sie mit der neuen noch wohl bestehen kann«.
* **§ 1376, OGH RS0032330** (`ECLI:AT:OGH0002:1986:RS0032330`, 8 Ob 562/86 u. a.; zuletzt 27. 9. 2022): »Um eine Novation annehmen zu können, muss der Wille der Parteien erweislich dahin gehen, dass auf das alte Schuldverhältnis nicht mehr zurückgegriffen werden soll.« **RS0032502** (`ECLI:AT:OGH0002:1975:RS0032502`, 5 Ob 108/75 u. a.; zuletzt 20. 10. 2026): Ein Neuerungsvertrag komme zustande, wenn nach dem Willen der Parteien das ursprüngliche Schuldverhältnis »durch Änderung des Rechtsgrundes oder des Hauptgegenstandes durch ein neues ersetzt wird, in dem sie mit der Begründung des neuen die Aufhebung des alten verknüpfen«.
* **§ 1376, OGH RS0032303** (`ECLI:AT:OGH0002:1971:RS0032303`, 1 Ob 318/71 u. a.; zuletzt 30. 3. 2020): »Bestehen Zweifel, ob durch einen neuen Vertrag der Hauptgegenstand oder nur Nebenbestimmungen geändert wurden, spricht die Vermutung für den Fortbestand des alten Vertrages, der neue Vertrag wird zum Zusatzvertrag, so lange er mit dem alten noch wohl bestehen kann.« **RS0032332** (`ECLI:AT:OGH0002:1971:RS0032332`, 1 Ob 318/71 u. a.; zuletzt 20. 10. 2026): Wird vereinbart, dass außer dem bisher Geschuldeten noch etwas zu leisten sei, liege grundsätzlich keine Neuerung vor; eine bloße Vermehrung oder Verminderung, die Beisetzung einer Bedingung oder Befristung, die Änderung der Verzinsungshöhe oder der Zahlungsfrist stelle keine Änderung des Hauptgegenstandes dar. **RS0032440** (`ECLI:AT:OGH0002:1989:RS0032440`, 7 Ob 19/89 u. a.; zuletzt 25. 4. 2018): »Eine Änderung des Rechtsgrundes liegt vor, wenn der Entstehungsgrund des Anspruches geändert wird.«
* **§ 1376, OGH RS0032407, RS0019381, RS0014382** (je gelesen): Die Umwandlung einer Vertragsschuld in eine Judikatschuld beinhalte keine Novation (RS0032407, `ECLI:AT:OGH0002:1952:RS0032407`); eine Darlehensschuld könne auch durch Novation begründet werden (RS0019381); Wissens- und Willenserklärung bei schriftlicher Fassung eines Vertrages (RS0014382). Nicht modelliert, außer RS0032407 (Fälle der Art der Änderung).
* **§ 1377, OGH RS0032445** (`ECLI:AT:OGH0002:1991:RS0032445`, 8 Ob 636/91 u. a.; zuletzt 2. 10. 2014): »Die Nichtigkeit oder Anfechtung des Neuerungsvertrages läßt die alte Verbindlichkeit grundsätzlich wieder aufleben«, doch erlösche eine Widmungserklärung, die sich auf eine aus dem nichtigen Rechtsgeschäft abgeleitete Forderung bezieht. **RS0032325** (`ECLI:AT:OGH0002:1925:RS0032325`, 3 Ob 487/25 u. a.; zuletzt 13. 1. 2022): »Bei begründetem Rücktritt vom Neuerungsvertrage lebt das ursprüngliche Vertragsverhältnis wieder auf.« **RS0032500** (`ECLI:AT:OGH0002:1977:RS0032500`, 1 Ob 741/77; 22. 12. 1977): Der Rücktritt von einem Vergleich wegen unterbliebener Erfüllung lasse den ursprünglichen Vertrag wieder aufleben; war der Vergleich wegen Wandlungsansprüchen geschlossen und sollte der erste Vertrag unter keinen Umständen aufrechterhalten werden, stehe der Rückabwicklungsanspruch zu, wie er ohne den Vergleich bestanden hätte.
* **§ 1377, OGH RS0115628, RS0032442, RS0025346, RS0032448, RS0032452** (je gelesen): Heimarbeits- und Arbeitsvertrag (RS0115628), Ersetzung des Hauptgegenstandes im Vergleich (RS0032442, mit Verweis auf § 1379 Abs 3), Wohnungstausch (RS0025346), Erlöschen und Wiederaufleben, im RIS nur als Hinweis (RS0032448), Vertragsänderung hinsichtlich eines Punktes (RS0032452). Nicht modelliert.
* **§ 1378, OGH RS0032456** (`ECLI:AT:OGH0002:1990:RS0032456`, 3 Ob 5/90; 14. 3. 1990): »§ 1378 ABGB findet auch auf Mitschuldner Anwendung.« **RS0032455** (`ECLI:AT:OGH0002:1954:RS0032455`, 2 Ob 805/54; 3. 11. 1954): »Im Zweifel hört der Zinsenlauf mit der Neuerung auf.« Selbst wenn die ursprüngliche Schuld verzinslich gewesen wäre, hätte es einer ausdrücklichen Vereinbarung bedurft, um den Untergang der Zinsenforderung für die Zeit vor dem Neuerungsvertrag zu verhindern.
* **§ 1378, OGH RS0032454** (`ECLI:AT:OGH0002:1993:RS0032454`, 1 Ob 538/93 u. a.; zuletzt 20. 5. 2014): Die Umwandlung eines revolvierenden Kontokorrentkredits in einen Abstattungskredit sei kein Neuerungsvertrag, sondern eine Änderung im Sinne des § 1379; »der Bestand der Bürgschaft wird hiedurch nicht beeinflusst«. **RS0108881** (`ECLI:AT:OGH0002:1997:RS0108881`, 8 Ob 2334/96k; 27. 11. 1997): Verspricht der ehemalige Schuldner nach Rechtskraft der Ausgleichsbestätigung die Vollzahlung der als Naturobligation weiterbestehenden Restschuld, liege keine Novation vor, die Sicherheiten erlöschen nicht. **RS0074965** (`ECLI:AT:OGH0002:1995:RS0074965`, 2 Ob 572/95; 30. 10. 1995): Beim drittfinanzierten Kauf könne der Bürge der Darlehensschuld dem Finanzierer die Novation des Kaufvertrages und den damit allenfalls verbundenen Wegfall der Bürgschaft einwenden, wenn der Finanzierer der Novation zugestimmt hat.
* **§ 1378, OGH RS0011366, RS0032316** (je gelesen): Kein Wegfall der Pfandhaftung infolge Novation, wenn in der Pfandbestellungsurkunde eine Schadloshaltung für die Umwandlung vereinbart und Pfandrechte auch dafür eingeräumt wurden (RS0011366); Haftungsübernahme des Agenten (RS0032316). Nicht modelliert.
* **§ 1375, OGH RS0032818, RS0032516, RS0111900, RS0033015, RS0032666, RS0017965, RS0032496, RS0113193, RS0032360, RS0101795** (je gelesen): Anerkenntnis, konstitutiv und deklaratorisch, Verjährungsunterbrechung durch Anerkenntnis, Auslegung, Rückforderung der Ablöse, Rechtsgrund der Dienstbarkeitsbestellung. Diese Rechtssätze betreffen das Anerkenntnis, das im RIS auch zu § 1375 verzeichnet ist; es wird nicht modelliert.

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1375 sagt, die Umänderung könne „mit Hinzukunft einer dritten Person“ geschehen, „entweder eines neuen Gläubigers, oder eines neuen Schuldners“; ob und wann der Dritte zustimmen muss, sagt § 1375 nicht. Das Modell führt die Beteiligung des Dritten nur als Unterscheidung der Umänderungsarten.
* § 1376 sagt „wenn der Rechtsgrund, oder wenn der Hauptgegenstand einer Forderung verwechselt wird“; wann das der Fall ist, sagt der Text nicht. RS0032440 sagt zum Rechtsgrund: wenn der Entstehungsgrund des Anspruchs geändert wird. RS0032332 nennt Änderungen, die keine sind; das Modell führt sie als Fälle (Fälle der Art der Änderung).
* § 1378 nennt „Bürgschafts- Pfand- und anderen Rechte“; RS0032456 wendet die Vorschrift auch auf Mitschuldner an. Das Modell führt die Mitschuld als Art der Nebenrechte (Art des Nebenrechts).
* § 1377 sagt, die vorige Hauptverbindlichkeit höre auf und die neue nehme „zugleich ihren Anfang“; was geschieht, wenn der Neuerungsvertrag nichtig ist oder zurückgetreten wird, sagt der Text nicht; RS0032445 und RS0032325 sagen: die alte lebt wieder auf.

### § 1376: Absicht, die alte Verbindlichkeit zu tilgen (animus novandi)
**Art:** Ergänzung

**Wortlaut:** § 1376 „Die Umänderung ohne Hinzukunft einer dritten Person findet Statt, wenn der Rechtsgrund, oder wenn der Hauptgegenstand einer Forderung verwechselt wird, folglich die alte Verbindlichkeit in eine neue übergeht.“ (`NOR12019121`)

**Rechtsprechung:** OGH RS0032417: »Zur Novation gehört die Absicht der Parteien, durch die Konstituierung einer neuen Verbindlichkeit die alte zu tilgen (der animus novandi). Sonst bestehen beide nebeneinander.« Die Absicht werde im Zweifel nicht vermutet. RS0032330: Der Wille müsse erweislich dahin gehen, dass auf das alte Schuldverhältnis nicht mehr zurückgegriffen werden soll. RS0032303: Bei Zweifeln über die Änderung des Hauptgegenstandes spreche die Vermutung für den Fortbestand des alten Vertrages.

**Modell:** Der Wortlaut nennt nur die Änderung des Rechtsgrundes oder des Hauptgegenstandes; die Rechtsprechung verlangt zusätzlich die Absicht zu tilgen. Beide Lesarten sind als `LesartNovation` geführt (`lesarten_novation_weichen_nur_bei_fehlendem_animus_ab`, `lesarten_novation_beispiel`); im Zweifel besteht die alte Verbindlichkeit fort (`im_zweifel_besteht_alte_fort`).

## Befunde

* **§ 1375: Die Umänderung hängt vom Willen beider ab (`umaenderung_braucht_beide_willen`); ohne Dritten ist es die Novation des § 1376 (`ohne_dritten_ist_novation_nach_1376`).**
* **§ 1376: Eine Änderung des Rechtsgrundes oder des Hauptgegenstandes kann Novation sein, bloße Nebenänderungen und die Umwandlung in eine Judikatschuld sind es nicht (`kern_aenderungen`, `nebenaenderungen_keine_novation`); Lesarten, siehe Spannungen.**
* **§ 1377: Bei Novation hört die alte Verbindlichkeit auf und die neue nimmt zugleich ihren Anfang (`novation_ersetzt_alte_durch_neue`, `novation_nie_beide_weg`); bei Nichtigkeit, Anfechtung oder begründetem Rücktritt lebt die alte wieder auf (`alte_lebt_wieder_auf`); im Zweifel, ohne Novation, besteht die alte fort (`im_zweifel_besteht_alte_fort`, `ohne_novation_bestehen_beide`).**
* **§ 1378: Bürgschaft, Pfand, Mitschuld und andere Rechte erlöschen mit der alten Verbindlichkeit, wenn nichts anderes vereinbart ist (`nebenrechte_erloeschen_mit_alter_verbindlichkeit`, `abweichende_vereinbarung_haelt_nebenrechte`); der Zinsenlauf endet im Zweifel (`zinsenlauf_endet_im_zweifel`).**
* **Nicht-Leerheit:** `novation_beispiele` erreicht jeden Ausgang der Entscheidungsfunktionen.

**Annahmen:** (1) Die Tatsachen (Willen der Beteiligten, Art der Änderung, Wirksamkeit des neuen Vertrages, Rücktritt, Vereinbarung über die Nebenrechte) sind Eingaben. (2) Die Absicht zu tilgen (animus novandi) ist eine Wertung (`ja`, `nein`, `offen`); `offen` bedeutet Zweifel. (3) „Zugleich“ in § 1377 ist als Gleichzeitigkeit des Aufhörens der alten und des Beginns der neuen Verbindlichkeit im Zustand nach dem Vertrag abgebildet, nicht als Zeitpunkt. (4) Nach einem begründeten Rücktritt besteht die neue Verbindlichkeit nicht mehr; das folgt aus dem Wiederaufleben der alten (RS0032325) und ist keine eigene Aussage der Rechtsprechung. (5) Ausnahmen der Rechtsprechung zum Wiederaufleben (Widmungserklärung RS0032445; Vergleich nach Wandlungsansprüchen RS0032500) und zum Erlöschen der Pfandhaftung (RS0011366) sind nicht modelliert.

## Nicht modelliert

* § 1375: Zustimmung des Dritten, Wirkung der Umänderung mit neuem Gläubiger oder Schuldner (die folgenden Bestimmungen), das Anerkenntnis (RS0032818, RS0032516, RS0111900, RS0033015, RS0032666, RS0017965, RS0032496, RS0113193), Rückforderung der Ablöse (RS0032360), Rechtsgrund der Dienstbarkeitsbestellung (RS0101795), die übrigen 166 nicht abgefragten Treffer.
* § 1376: Darlehensschuld durch Novation (RS0019381), Beweis des Willens (RS0032330, nur als Wertung geführt), Bestätigungsschreiben (RS0014382), Wirkung der Änderung nach § 1379, die übrigen 43 nicht abgefragten Treffer.
* § 1377: Arbeitsverhältnis und Abfertigung (RS0115628), Vergleich (RS0032442, RS0032500), Wohnungstausch (RS0025346), Erlöschen des Neuerungsvertrages (RS0032448), Vertragsänderung hinsichtlich eines Punktes (RS0032452).
* § 1378: Pfandhaftung bei Schadloshaltungsvereinbarung (RS0011366), Haftung des Agenten (RS0032316), Zustimmung des Finanzierers zur Novation beim drittfinanzierten Kauf (RS0074965), die Zusätze im Einzelnen (RS0108881, RS0032454).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1375–1378 ABGB, OGH RS0032417, RS0032303, RS0032445, RS0032456 | `lesarten_novation_beispiel`, `alte_lebt_wieder_auf`, `nebenrechte_erloeschen_mit_alter_verbindlichkeit`, `zinsenlauf_endet_im_zweifel`

namespace AustrianLawLean.ABGB.Novation

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Umänderung (§ 1375 ABGB) -/

/-- Wer an der Umänderung beteiligt ist. -/
inductive Umaenderung where
  /-- Ohne Hinzukunft einer dritten Person (Novation, § 1376). -/
  | ohneDritten
  /-- Mit einem neuen Gläubiger. -/
  | mitNeuemGlaeubiger
  /-- Mit einem neuen Schuldner. -/
  | mitNeuemSchuldner
  deriving DecidableEq, Repr

/-- § 1375 Satz 1: Es hängt von dem Willen des Gläubigers und des Schuldners ab, die gegenseitigen willkürlichen Rechte und Verbindlichkeiten umzuändern. -/
def umaenderungMoeglich (willeGlaeubiger willeSchuldner : Bool) : Bool := willeGlaeubiger && willeSchuldner

/-- **Befund (§ 1375 Satz 1):** Die Umänderung braucht den Willen beider; der Wille nur eines Teils genügt nicht. -/
theorem umaenderung_braucht_beide_willen :
    umaenderungMoeglich true true = true ∧ umaenderungMoeglich true false = false ∧ umaenderungMoeglich false true = false := by decide

/-- § 1376 betrifft die Umänderung ohne Hinzukunft einer dritten Person. -/
def istFallDesParagraph1376 : Umaenderung → Bool
  | .ohneDritten => true
  | .mitNeuemGlaeubiger => false
  | .mitNeuemSchuldner => false

/-- **Befund (§ 1375 Satz 2, § 1376):** Nur die Umänderung ohne Dritten ist die Novation des § 1376. -/
theorem ohne_dritten_ist_novation_nach_1376 :
    istFallDesParagraph1376 .ohneDritten = true ∧ istFallDesParagraph1376 .mitNeuemGlaeubiger = false ∧
    istFallDesParagraph1376 .mitNeuemSchuldner = false := by decide

/-! ## Novation (§ 1376 ABGB) -/

/-- Arten von Änderungen eines Schuldverhältnisses. -/
inductive Aenderung where
  /-- Der Rechtsgrund wird geändert, der Entstehungsgrund des Anspruchs (RS0032440). -/
  | rechtsgrund
  /-- Der Hauptgegenstand wird geändert. -/
  | hauptgegenstand
  /-- Bloße Vermehrung oder Verminderung (RS0032332). -/
  | vermehrungOderVerminderung
  /-- Beisetzung einer Bedingung oder Befristung (RS0032332). -/
  | bedingungOderBefristung
  /-- Änderung der Verzinsungshöhe oder der Zahlungsfrist (RS0032332). -/
  | verzinsungOderZahlungsfrist
  /-- Umwandlung einer Vertragsschuld in eine Judikatschuld (RS0032407). -/
  | umwandlungInJudikatschuld
  deriving DecidableEq, Repr

/-- § 1376 mit RS0032332, RS0032407, RS0032440: Betrifft die Änderung den Rechtsgrund oder den Hauptgegenstand? -/
def betrifftKern : Aenderung → Bool
  | .rechtsgrund => true
  | .hauptgegenstand => true
  | .vermehrungOderVerminderung => false
  | .bedingungOderBefristung => false
  | .verzinsungOderZahlungsfrist => false
  | .umwandlungInJudikatschuld => false

/-- **Befund (§ 1376):** Die Änderung des Rechtsgrundes und die des Hauptgegenstandes betreffen den Kern. -/
theorem kern_aenderungen : betrifftKern .rechtsgrund = true ∧ betrifftKern .hauptgegenstand = true := by decide

/-- **Befund (§ 1376, RS0032332, RS0032407):** Vermehrung oder Verminderung, Bedingung oder Befristung, Verzinsung oder Zahlungsfrist und die Umwandlung in eine Judikatschuld betreffen den Kern nicht und sind keine Novation. -/
theorem nebenaenderungen_keine_novation :
    betrifftKern .vermehrungOderVerminderung = false ∧ betrifftKern .bedingungOderBefristung = false ∧
    betrifftKern .verzinsungOderZahlungsfrist = false ∧ betrifftKern .umwandlungInJudikatschuld = false := by decide

/-- Wie die Novation gelesen wird. -/
inductive LesartNovation where
  /-- Nur der Wortlaut: Eine Änderung des Rechtsgrundes oder des Hauptgegenstandes. -/
  | nurWortlaut
  /-- Mit der Absicht, die alte Verbindlichkeit zu tilgen (animus novandi, RS0032417, RS0032330). -/
  | mitAnimusNovandi
  deriving DecidableEq, Repr

/-- Liegt eine Novation vor? `animusNovandi`: Wertung der Absicht, die alte Verbindlichkeit zu tilgen (`offen`: Zweifel). -/
def novationLiegtVor (l : LesartNovation) (a : Aenderung) (animusNovandi : Wertung) : Wertung :=
  if betrifftKern a then
    match l with
    | .nurWortlaut => .ja
    | .mitAnimusNovandi => animusNovandi
  else .nein

/-- **Befund (Lesarten zu § 1376):** Die Lesarten weichen nur ab, wenn der Kern geändert wird und die Absicht nicht feststeht. -/
theorem lesarten_novation_weichen_nur_bei_fehlendem_animus_ab (a : Aenderung) (w : Wertung)
    (h : novationLiegtVor .nurWortlaut a w ≠ novationLiegtVor .mitAnimusNovandi a w) :
    betrifftKern a = true ∧ w ≠ .ja := by
  cases a <;> cases w <;> simp_all [novationLiegtVor, betrifftKern]

/-- **Befund (Lesarten zu § 1376), Nicht-Leerheit:** Ändert sich der Hauptgegenstand ohne Absicht zu tilgen, liegt nach der ersten Lesart eine Novation vor, nach der zweiten nicht; mit der Absicht nach beiden; bei Zweifel ist es offen; bei bloßer Nebenänderung nach keiner. -/
theorem lesarten_novation_beispiel :
    novationLiegtVor .nurWortlaut .hauptgegenstand .nein = .ja ∧ novationLiegtVor .mitAnimusNovandi .hauptgegenstand .nein = .nein ∧
    novationLiegtVor .mitAnimusNovandi .hauptgegenstand .ja = .ja ∧ novationLiegtVor .mitAnimusNovandi .rechtsgrund .offen = .offen ∧
    novationLiegtVor .nurWortlaut .verzinsungOderZahlungsfrist .ja = .nein := by
  decide

/-! ## Wirkung der Novation (§ 1377 ABGB) -/

/-- Zustand der beiden Verbindlichkeiten nach dem Neuerungsvertrag. -/
structure Zustand where
  /-- Die alte Hauptverbindlichkeit besteht. -/
  alteBesteht : Bool
  /-- Die neue Verbindlichkeit besteht. -/
  neueBesteht : Bool
  deriving DecidableEq, Repr

/-- § 1377: Bei einer Novation hört die vorige Hauptverbindlichkeit auf, und die neue nimmt zugleich ihren Anfang. Ist der Neuerungsvertrag nichtig oder angefochten (`neuerWirksam = false`) oder wird begründet zurückgetreten, lebt die alte wieder auf (RS0032445, RS0032325). Im Zweifel und ohne Novation besteht die alte fort (RS0032417, RS0032303). -/
def zustandNachNeuerungsvertrag (novation : Wertung) (neuerWirksam begruendeterRuecktritt : Bool) : Zustand :=
  let neue := neuerWirksam && !begruendeterRuecktritt
  { alteBesteht := match novation with
      | .ja => !neue
      | .nein => true
      | .offen => true
    neueBesteht := neue }

/-- **Befund (§ 1377):** Bei Novation hört die alte Verbindlichkeit auf und die neue nimmt zugleich ihren Anfang. -/
theorem novation_ersetzt_alte_durch_neue : zustandNachNeuerungsvertrag .ja true false = ⟨false, true⟩ := by decide

/-- **Befund (§ 1377, RS0032445, RS0032325):** Bei Nichtigkeit oder Anfechtung des Neuerungsvertrages und bei begründetem Rücktritt lebt die alte Verbindlichkeit wieder auf, die neue besteht nicht. -/
theorem alte_lebt_wieder_auf :
    zustandNachNeuerungsvertrag .ja false false = ⟨true, false⟩ ∧ zustandNachNeuerungsvertrag .ja true true = ⟨true, false⟩ := by decide

/-- **Befund (RS0032417, RS0032303):** Im Zweifel ist die alte Verbindlichkeit nicht aufgehoben. -/
theorem im_zweifel_besteht_alte_fort (w r : Bool) : (zustandNachNeuerungsvertrag .offen w r).alteBesteht = true := rfl

/-- **Befund (RS0032417):** Ohne Novation bestehen beide Verbindlichkeiten nebeneinander (der neue Vertrag wird zum Zusatzvertrag), wenn der neue wirksam ist. -/
theorem ohne_novation_bestehen_beide : zustandNachNeuerungsvertrag .nein true false = ⟨true, true⟩ := by decide

/-- **Befund (§ 1377):** Bei Novation fehlen alte und neue Verbindlichkeit nie zugleich. -/
theorem novation_nie_beide_weg (w r : Bool) :
    ¬ ((zustandNachNeuerungsvertrag .ja w r).alteBesteht = false ∧ (zustandNachNeuerungsvertrag .ja w r).neueBesteht = false) := by
  cases w <;> cases r <;> decide

/-! ## Nebenrechte (§ 1378 ABGB) -/

/-- Rechte, die mit der vorigen Hauptverbindlichkeit verknüpft sind. -/
inductive Nebenrecht where
  /-- Bürgschaft. -/
  | buergschaft
  /-- Pfand. -/
  | pfand
  /-- Mitschuld (RS0032456). -/
  | mitschuld
  /-- Andere Rechte. -/
  | andere
  deriving DecidableEq, Repr

/-- § 1378: Die mit der vorigen Hauptverbindlichkeit verknüpften Bürgschafts-, Pfand- und anderen Rechte erlöschen durch den Neuerungsvertrag, wenn die Teilnehmer nicht durch ein besonderes Einverständnis etwas anderes festgesetzt haben; sie erlöschen also mit der alten Verbindlichkeit. -/
def nebenrechtErlischt (_n : Nebenrecht) (z : Zustand) (anderesVereinbart : Bool) : Bool := !z.alteBesteht && !anderesVereinbart

/-- **Befund (§ 1378, RS0032456):** Bürgschaft, Pfand, Mitschuld und andere Rechte erlöschen, wenn die alte Verbindlichkeit aufhört und nichts anderes vereinbart ist. -/
theorem nebenrechte_erloeschen_mit_alter_verbindlichkeit (n : Nebenrecht) :
    nebenrechtErlischt n (zustandNachNeuerungsvertrag .ja true false) false = true := by
  cases n <;> decide

/-- **Befund (§ 1378, Grenzen beidseitig):** Mit abweichender Vereinbarung erlöschen sie nicht; ohne aufgehobene alte Verbindlichkeit (Zweifel, Wiederaufleben) ebenso nicht. -/
theorem abweichende_vereinbarung_haelt_nebenrechte (n : Nebenrecht) :
    nebenrechtErlischt n (zustandNachNeuerungsvertrag .ja true false) true = false ∧
    nebenrechtErlischt n (zustandNachNeuerungsvertrag .offen true false) false = false ∧
    nebenrechtErlischt n (zustandNachNeuerungsvertrag .ja false false) false = false := by
  cases n <;> decide

/-- RS0032455: Im Zweifel hört der Zinsenlauf mit der Neuerung auf; erhalten bleibt er nur bei ausdrücklicher Vereinbarung. -/
def zinsenlaufEndet (z : Zustand) (ausdruecklichFortgefuehrt : Bool) : Bool := !z.alteBesteht && !ausdruecklichFortgefuehrt

/-- **Befund (RS0032455):** Mit der Neuerung endet der Zinsenlauf, außer er wurde ausdrücklich fortgeführt. -/
theorem zinsenlauf_endet_im_zweifel :
    zinsenlaufEndet (zustandNachNeuerungsvertrag .ja true false) false = true ∧
    zinsenlaufEndet (zustandNachNeuerungsvertrag .ja true false) true = false := by decide

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang jeder Entscheidungsfunktion kommt vor. -/
theorem novation_beispiele :
    umaenderungMoeglich true true = true ∧ umaenderungMoeglich true false = false ∧
    istFallDesParagraph1376 .ohneDritten = true ∧ istFallDesParagraph1376 .mitNeuemSchuldner = false ∧
    betrifftKern .rechtsgrund = true ∧ betrifftKern .bedingungOderBefristung = false ∧
    novationLiegtVor .mitAnimusNovandi .rechtsgrund .ja = .ja ∧ novationLiegtVor .mitAnimusNovandi .rechtsgrund .nein = .nein ∧
    novationLiegtVor .mitAnimusNovandi .rechtsgrund .offen = .offen ∧
    zustandNachNeuerungsvertrag .ja true false = ⟨false, true⟩ ∧ zustandNachNeuerungsvertrag .offen true false = ⟨true, true⟩ ∧
    nebenrechtErlischt .buergschaft (zustandNachNeuerungsvertrag .ja true false) false = true ∧
    nebenrechtErlischt .pfand (zustandNachNeuerungsvertrag .ja true false) true = false ∧
    zinsenlaufEndet (zustandNachNeuerungsvertrag .ja true false) false = true := by
  decide

end AustrianLawLean.ABGB.Novation
