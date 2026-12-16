import AustrianLawLean.Grundlagen.Wertung

/-!
# Ersitzung: Zeitmaß, Verdoppelung, Abwesenheit, seltene Rechte, Zusammenrechnung (§§ 1465, 1466, 1471, 1475, 1476, 1493 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, JGS Nr. 946/1811, Gesetzesnummer `10001622`): § 1465 (`NOR12019211`, Überschrift „2) Verlauf der Zeit“), § 1466 (`NOR12019212`, „Ersitzungszeit. Ordentliche“), § 1471 (`NOR12019217`), § 1475 (`NOR12019221`), § 1476 (`NOR12019222`), § 1493 (`NOR12019240`, „Einrechnung der Verjährungszeit des Vorfahrers“). Die Voraussetzungen der Ersitzung stehen im Modul `ABGB.ErsitzungVoraussetzungen`, die Frist von dreißig oder vierzig Jahren für unbewegliche Sachen und Rechte in `ABGB.ErsitzungDreissigJahre`, die Hemmung und Unterbrechung in `ABGB.VerjaehrungHemmung`.

Zitate:
* **§ 1465 ABGB:** „Zur Ersitzung und Verjährung ist auch der in dem Gesetze vorgeschriebene Verlauf der Zeit nothwendig. Außer dem durch die Gesetze für einige besondere Fälle festgesetzten Zeitraume, wird hier das in allen übrigen Fällen zur Ersitzung oder Verjährung nöthige Zeitmaß überhaupt bestimmt. Es kommt dabey sowohl auf die Verschiedenheit der Rechte und der Sachen, als der Personen an.“
* **§ 1466 ABGB:** „Das Eigenthumsrecht, dessen Gegenstand eine bewegliche Sache ist, wird durch einen dreyjährigen rechtlichen Besitz ersessen.“
* **§ 1471 ABGB:** „Bey Rechten, die selten ausgeübt werden können, z. B. bey dem Rechte, eine Pfründe zu vergeben, oder jemanden bey Herstellung einer Brücke zum Beytrage anzuhalten, muß derjenige, welcher die Ersitzung behauptet, nebst einem Verlaufe von dreyßig Jahren, zugleich erweisen, daß der Fall zur Ausübung binnen dieser Zeit wenigstens drey Mahl sich ergeben, und er jedes Mahl dieses Recht ausgeübt habe.“
* **§ 1475 ABGB:** „Der Aufenthalt des Eigenthümers außer der Provinz, in welcher sich die Sache befindet, steht der ordentliche Ersitzung und Verjährung in so weit entgegen, daß die Zeit einer willkührlichen und schuldlosen Abwesenheit nur zur Hälfte, folglich ein Jahr nur für sechs Monathe gerechnet wird. Doch soll auf kurze Zeiträume der Abwesenheit, welche durch kein volles Jahr ununterbrochen gedauert haben, nicht Bedacht genommen, und überhaupt die Zeit nie weiter als bis auf dreyßig Jahre zusammen ausgedehnet werden. Schuldbare Abwesenheit genießt keine Ausnahme von der ordentlichen Verjährungszeit.“
* **§ 1476 ABGB:** „Auch derjenige, welcher eine bewegliche Sache unmittelbar von einem unechten oder von einem unredlichen Besitzer an sich gebracht hat, oder seinen Vormann anzugeben nicht vermag; muß den Verlauf der sonst ordentlichen Ersitzungszeit doppelt abwarten.“
* **§ 1493 ABGB:** „Wer eine Sache von einem rechtmäßigen und redlichen Besitzer redlich übernimmt, der ist als Nachfolger berechtiget, die Ersitzungszeit seines Vorfahrers mit einzurechnen (§. 1463). Eben dieses gilt auch von der Verjährungszeit. Bey einer Ersitzung von dreyßig oder vierzig Jahren findet diese Einrechnung auch ohne einen rechtmäßigen Titel, und bey der eigentlichen Verjährung selbst ohne guten Glauben, oder schuldlose Unwissenheit Statt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`. Treffer: § 1465 vier (alle gelesen), § 1466 drei (alle gelesen), § 1471 sechs (alle gelesen), § 1475 drei (alle gelesen), § 1476 keiner, § 1493 fünfzehn (die ersten zehn gelesen, weitere nicht abgefragt). Gelesen, hier verwendet:
* **OGH RS0034116** (`ECLI:AT:OGH0002:1960:RS0034116`, zu § 1465): »Der Beweis einer einmaligen Eigentumsausübung des Gegners während der Ersitzungszeit genügt zur Ausschließung der Ersitzung (GlU 8800).« **OGH RS0034118** (`ECLI:AT:OGH0002:1981:RS0034118`, zu §§ 1465, 1498): »Das vorübergehende Aufstellen einer Verbotstafel kann die schon vollendete Ersitzung nicht mehr beeinträchtigen.«
* **OGH RS0106410** (`ECLI:AT:OGH0002:1996:RS0106410`, zu § 1466): »Die Ersitzungszeit für Superprädifikate beträgt drei Jahre.«
* **OGH RS0034131** (`ECLI:AT:OGH0002:1979:RS0034131`, zu § 1471): »Für die Ersitzung einer Dienstbarkeit, die Rechte zum Gegenstand hat, die nur selten ausgeübt werden können, genügt der Ablauf der Ersitzungszeit nicht. Es muß vielmehr derjenige, der die Ersitzung behauptet, auch beweisen, daß sich während der Ersitzungszeit dreimal die Möglichkeit zur Ausübung des Rechtes ergeben hat und er jedesmal von diesem Recht Gebrauch gemacht hat.« **OGH RS0010336** (`ECLI:AT:OGH0002:1972:RS0010336`, zu §§ 1460, 1471): Für Rechte, die »nicht ständig, sonder in mehr oder weniger großen Zeitabständen wiederkehrend vorzunehmen sind«, habe der Gesetzgeber auf eine Regelung bewusst verzichtet; es könne nur nach den Umständen des Einzelfalles beurteilt werden, ob eine Unterbrechung die Rechtsausübung noch als kontinuierlich erscheinen lasse. **OGH RS0034134** (`ECLI:AT:OGH0002:1979:RS0034134`): »Dienstbarkeit der Nichtverbauung als Recht, das im Sinne des § 1471 ABGB selten ausgeübt werden kann.«
* **OGH RS0122540** (`ECLI:AT:OGH0002:2007:RS0122540`, zu § 1475): »Von Bedeutung ist bei der Ersitzung die Abwesenheit des Ersitzungsgegners, bei der Verjährung die Abwesenheit des Gläubigers.« **OGH RS0034153** (`ECLI:AT:OGH0002:1979:RS0034153`): »Die Abwesenheit ist bei einer Verjährungszeit von dreißig Jahren nicht zu berücksichtigen.« **OGH RS0034156** (`ECLI:AT:OGH0002:1963:RS0034156`): Die Verjährungsfrist für Forderungen eines inländischen Gläubigers gegen einen im Ausland befindlichen Schuldner unbekannten Aufenthaltes falle nicht unter § 1475.
* **OGH RS0034604** (`ECLI:AT:OGH0002:1970:RS0034604`, zu § 1493): »Die Besitzanrechnung der Rechtsvorgänger findet auch bei langer (dreißigjähriger bzw vierzigjähriger) Ersitzung nur statt, wenn der Besitz des Vorgängers zumindest redlich war. In der Wirkung der Unredlichkeit des Vormannes auf den Nachmann besteht kein Unterschied zwischen Gesamtnachfolge und Einzelnachfolge.« **OGH RS0045831** (`ECLI:AT:OGH0002:1995:RS0045831`): »Bei der uneigentlichen langen Ersitzungszeit ist der Nachweis des rechtmäßigen Besitzes der Vorgänger ebensowenig wie ihrer jeweiligen Besitzdauer erforderlich.« **OGH RS0034277** (`ECLI:AT:OGH0002:1956:RS0034277`, zu §§ 1488, 1489, 1493): »Für die Berechnung der Verjährungszeit ist sowohl ein Wechsel in der Person des Berechtigten als auch des Schuldners ohne Bedeutung.« **OGH RS0034246** (`ECLI:AT:OGH0002:1961:RS0034246`, zu §§ 1460, 1493): »Die Ersitzungserfordernisse müssen während der ganzen Ersitzungszeit vorhanden sein.«

## Spannungen

Keine als Spannung geführt: Wortlaut und gelesene Rechtssätze stehen hier nicht belegt gegeneinander.

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1471 verlangt, dass der Ersitzende „jedes Mahl“ ausgeübt habe, wenn sich der Fall „wenigstens drey Mahl“ ergeben hat. Ob bei mehr als drei Gelegenheiten jede ausgeübt sein muss oder drei genügen, sagt der Wortlaut nicht; RS0034131 wiederholt die Formel („dreimal … und er jedesmal“). Das Modell führt beide Lesarten (`LesartGelegenheiten`).
* § 1475 nennt den Aufenthalt „außer der Provinz“; was heute die „Provinz“ ist (Bundesland, Staatsgebiet), sagt der Wortlaut nicht, und die gelesenen Rechtssätze beantworten es nicht. Das Modell nimmt `ausserhalbDerProvinz` als Tatsache (Annahme des Aufrufers).
* § 1475 Satz 2 sagt, die Zeit dürfe „nie weiter als bis auf dreyßig Jahre zusammen ausgedehnet werden“. Ob damit die gesamte verlängerte Frist oder nur die Ersitzungszeit samt Abwesenheitszuschlag gemeint ist, sagt der Wortlaut nicht; das Modell liest: Nach 360 Monaten tatsächlichem Lauf ist die Zeit vollendet (`vollendet`).
* § 1476 sagt „doppelt abwarten“ und nennt drei Fälle (unmittelbar von einem unechten, von einem unredlichen Besitzer, Vormann nicht angebbar); das Modell nimmt die drei als Alternativen („oder“).
* § 1493 Satz 3 lässt bei der langen Ersitzung die Einrechnung „auch ohne einen rechtmäßigen Titel“ zu; die Redlichkeit des Vorgängers lässt er offen. RS0034604 verlangt sie auch dort, RS0045831 verlangt keinen Nachweis des rechtmäßigen Besitzes; die beiden sagen nichts Gegensätzliches.

## Befunde

* **Bewegliche Sachen (`frist_beweglich`, `verdoppelung_gdw`):** Die ordentliche Frist beträgt 36 Monate, bei Erwerb von einem unechten oder unredlichen Besitzer oder bei nicht angebbarem Vormann 72.
* **Abwesenheit (`kurze_abwesenheit_zaehlt_nicht`, `schuldbare_abwesenheit_zaehlt_nicht`, `abwesenheit_verlaengert_grenzfall`, `dreissig_jahre_deckel_bindet`, `dreissig_jahre_ohne_abwesenheit`):** Nur eine willkürliche, schuldlose Abwesenheit des Ersitzungsgegners von mindestens zwölf Monaten außerhalb der Provinz zählt zur Hälfte; die Zeit wird nie über dreißig Jahre ausgedehnt; bei einer Frist von dreißig Jahren zählt sie nicht (RS0034153).
* **Seltene Rechte (`seltene_lesarten_weichen_ab_gdw`, `selten_genuegt_zeit_allein_nicht`):** Dreißig Jahre allein genügen nicht; die Lesarten weichen genau dann ab, wenn mehr als drei Gelegenheiten bestanden und mindestens drei, aber nicht alle ausgeübt wurden.
* **Zusammenrechnung (`unredlicher_vorgaenger_neubeginn`, `lange_ohne_titel_aber_redlich`, `verjaehrung_ohne_guten_glauben`, `unredlicher_nachfolger_kein_beginn`):** Der Nachfolger rechnet die Zeit des Vorgängers ein, wenn beide redlich sind und (bei ordentlicher Ersitzung) der Vorgänger rechtmäßig war; sonst beginnt der redliche Nachfolger neu (§ 1463 Satz 2); bei der Verjährung ist keine Redlichkeit nötig.
* **Nicht-Leerheit:** Beispiele zu jedem Ausgang: `abwesenheit_verlaengert_grenzfall`, `dreissig_jahre_deckel_bindet`, `zusammenrechnung_beispiele`.

**Annahmen:** (1) Zeiten in ganzen Monaten (36 Monate für drei Jahre, 360 Monate für dreißig Jahre); Tagesgenaue Fristenrechnung (§ 902 ABGB) ist nicht modelliert. (2) Abwesenheiten sind Tatsachen als Eingabe: Dauer in Monaten, willkürlich, schuldlos, außerhalb der Provinz; die Abwesenheitsperioden liegen im verstrichenen Zeitraum und überlappen nicht (die Summe darf den verstrichenen Zeitraum nicht übersteigen, sonst wird sie gedeckelt). (3) „Ordentliche“ Fristen sind kürzer als dreißig Jahre.

## Nicht modelliert

* § 1465: nur zitiert. Der Paragraph verweist auf die „Verschiedenheit der Rechte und der Sachen, als der Personen“ und bestimmt das Zeitmaß nicht selbst; die Zeiten stehen in den §§ 1466 bis 1472 und 1478 ff.
* § 1466: unbewegliche Sachen (§§ 1468 bis 1472); der „rechtliche Besitz“ (Modul `ABGB.ErsitzungVoraussetzungen`); die Ersitzungszeit für Superprädifikate (RS0106410) nur zitiert.
* § 1471: nur die Zahlen des Wortlauts; wann sich „der Fall zur Ausübung“ ergibt, ist Tatsache als Eingabe (RS0010336: Einzelfall).
* § 1475: Verjährung der Forderungen (die Abwesenheit des Gläubigers, RS0122540); Auslandsbezug von Forderungen (RS0034156).
* § 1476: der Beweis des Vormannes.
* § 1493: der Nachweis der Besitzdauer des Vorgängers (RS0045831); die Fortsetzung durch Besitzmittler (RS0034597 gelesen, nicht verwendet).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1465, 1466, 1471, 1475, 1476, 1493 ABGB, OGH RS0034604, RS0034153 | `verdoppelung_gdw`, `kurze_abwesenheit_zaehlt_nicht`, `abwesenheit_verlaengert_grenzfall`, `dreissig_jahre_deckel_bindet`, `seltene_lesarten_weichen_ab_gdw`, `unredlicher_vorgaenger_neubeginn`, `verjaehrung_ohne_guten_glauben`

namespace AustrianLawLean.ABGB.ErsitzungZeit

/-! ## Bewegliche Sachen: drei Jahre, doppelt (§§ 1466, 1476) -/

/-- Wie die bewegliche Sache erworben wurde (§ 1476). Keine Voreinstellungen. -/
structure Erwerb where
  /-- Der Erwerber hat die Sache unmittelbar von einem unechten oder unredlichen Besitzer an sich gebracht. -/
  unmittelbarVonUnechtemOderUnredlichem : Bool
  /-- Der Erwerber vermag seinen Vormann nicht anzugeben. -/
  vormannNichtAngebbar : Bool
  deriving DecidableEq, Repr

/-- § 1476: Die sonst ordentliche Ersitzungszeit ist doppelt abzuwarten, wenn eine der beiden Bedingungen vorliegt. -/
def verdoppelt (e : Erwerb) : Bool := e.unmittelbarVonUnechtemOderUnredlichem || e.vormannNichtAngebbar

/-- § 1466 und § 1476: Ersitzungszeit beweglicher Sachen in Monaten: drei Jahre, verdoppelt sechs Jahre. -/
def fristMonate (e : Erwerb) : Nat := if verdoppelt e then 72 else 36

/-- **Befund (§ 1466):** Ohne Besonderheit sind es 36 Monate. -/
theorem frist_beweglich : fristMonate ⟨false, false⟩ = 36 := by decide

/-- **Befund (§ 1476):** Die Zeit ist genau dann verdoppelt, wenn der Erwerb von einem unechten oder unredlichen Besitzer erfolgte
    oder der Vormann nicht angebbar ist. -/
theorem verdoppelung_gdw (e : Erwerb) :
    fristMonate e = 72 ↔ (e.unmittelbarVonUnechtemOderUnredlichem = true ∨ e.vormannNichtAngebbar = true) := by
  obtain ⟨a, b⟩ := e
  cases a <;> cases b <;> decide

/-! ## Abwesenheit des Ersitzungsgegners (§ 1475) -/

/-- Eine ununterbrochene Abwesenheit des Eigentümers (Ersitzungsgegners). Keine Voreinstellungen. -/
structure Abwesenheit where
  /-- Dauer der ununterbrochenen Abwesenheit in Monaten. -/
  monate : Nat
  /-- Der Aufenthalt war außerhalb der Provinz, in der sich die Sache befindet (Annahme des Aufrufers, siehe Dateikopf). -/
  ausserhalbDerProvinz : Bool
  /-- Die Abwesenheit war willkürlich. -/
  willkuerlich : Bool
  /-- Die Abwesenheit war schuldlos; eine schuldbare Abwesenheit genießt keine Ausnahme. -/
  schuldlos : Bool
  deriving DecidableEq, Repr

/-- § 1475 Satz 1 und 2: Die Abwesenheit zählt nur zur Hälfte, wenn sie außerhalb der Provinz, willkürlich, schuldlos und
    ununterbrochen mindestens ein volles Jahr dauerte („kein volles Jahr“ heißt unter zwölf Monaten). -/
def zaehltHalb (a : Abwesenheit) : Bool :=
  12 ≤ a.monate && a.ausserhalbDerProvinz && a.willkuerlich && a.schuldlos

/-- Summe der Monate aller Abwesenheiten, die nur zur Hälfte zählen. -/
def abwesenheitMonate (as : List Abwesenheit) : Nat := (as.filter zaehltHalb).foldl (fun s a => s + a.monate) 0

/-- Angerechnete Zeit in Halbmonaten nach `verstrichen` Monaten: jeder Monat zählt 2, ein Abwesenheitsmonat 1 (ein Jahr „nur für sechs
    Monathe“). Die Abwesenheit wird auf die verstrichene Zeit gedeckelt. -/
def angerechnetHalbmonate (verstrichen : Nat) (as : List Abwesenheit) : Nat :=
  2 * verstrichen - min (abwesenheitMonate as) verstrichen

/-- § 1475: Ist die Zeit von `frist` Monaten nach `verstrichen` Monaten vollendet? Bei einer Frist von dreißig Jahren (360 Monate) zählt
    die Abwesenheit nicht (RS0034153); die Zeit wird „nie weiter als bis auf dreyßig Jahre“ ausgedehnt (360 Monate verstrichen genügen
    stets). -/
def vollendet (frist verstrichen : Nat) (as : List Abwesenheit) : Bool :=
  let as' := if 360 ≤ frist then [] else as
  decide (2 * frist ≤ angerechnetHalbmonate verstrichen as') || decide (360 ≤ verstrichen)

/-- Eine willkürliche, schuldlose Abwesenheit außerhalb der Provinz von `m` Monaten (Muster). -/
def abwesenheit (m : Nat) : Abwesenheit := ⟨m, true, true, true⟩

/-- **Befund (§ 1475 Satz 2, „durch kein volles Jahr“):** Elf Monate zählen nicht, zwölf zählen. -/
theorem kurze_abwesenheit_zaehlt_nicht : abwesenheitMonate [abwesenheit 11] = 0 ∧ abwesenheitMonate [abwesenheit 12] = 12 := by decide

/-- **Befund (§ 1475 Satz 3):** Eine schuldbare Abwesenheit, eine unfreiwillige (nicht willkürliche) und eine innerhalb der Provinz zählen nicht. -/
theorem schuldbare_abwesenheit_zaehlt_nicht :
    abwesenheitMonate [{ abwesenheit 24 with schuldlos := false }] = 0 ∧
    abwesenheitMonate [{ abwesenheit 24 with willkuerlich := false }] = 0 ∧
    abwesenheitMonate [{ abwesenheit 24 with ausserhalbDerProvinz := false }] = 0 := by decide

/-- **Befund (§ 1475 Satz 1):** Ohne Abwesenheit ist die Zeit genau dann vollendet, wenn die Frist verstrichen ist. -/
theorem vollendet_ohne_abwesenheit (frist verstrichen : Nat) (h : frist ≤ 360) :
    vollendet frist verstrichen [] = true ↔ frist ≤ verstrichen := by
  simp [vollendet, angerechnetHalbmonate, abwesenheitMonate]
  omega

/-- **Befund (§ 1475 Satz 1):** Eine Abwesenheit von zwölf Monaten verlängert die Zeit von 36 Monaten um sechs Monate: Nach 41 Monaten ist sie
    nicht, nach 42 Monaten ist sie vollendet. -/
theorem abwesenheit_verlaengert_grenzfall :
    vollendet 36 41 [abwesenheit 12] = false ∧ vollendet 36 42 [abwesenheit 12] = true ∧ vollendet 36 36 [] = true ∧
    vollendet 36 35 [] = false := by decide

/-- **Befund (§ 1475 Satz 1):** Allgemein: Eine einzelne zählende Abwesenheit von `a` Monaten (höchstens die verstrichene Zeit) verschiebt die Vollendung
    auf `2 * frist + a ≤ 2 * verstrichen` (solange die Zeit unter dem Deckel von dreißig Jahren bleibt). -/
theorem abwesenheit_halbe_zeit (frist verstrichen a : Nat) (hf : frist < 360) (hz : 12 ≤ a) (hv : a ≤ verstrichen)
    (hd : verstrichen < 360) :
    vollendet frist verstrichen [abwesenheit a] = true ↔ 2 * frist + a ≤ 2 * verstrichen := by
  have hz' : zaehltHalb (abwesenheit a) = true := by simp [zaehltHalb, abwesenheit, hz]
  have h1 : ¬ 360 ≤ frist := by omega
  have h2 : ¬ 360 ≤ verstrichen := by omega
  have hm : (abwesenheit a).monate = a := rfl
  simp [vollendet, angerechnetHalbmonate, abwesenheitMonate, h1, h2, hz', hm]
  omega

/-- **Befund (§ 1475 Satz 2, Deckel):** Die Zeit wird nie über dreißig Jahre ausgedehnt: Bei einer Frist von 300 Monaten und 300 Monaten
    Abwesenheit wäre rechnerisch mehr nötig, nach 360 Monaten ist sie dennoch vollendet, nach 359 nicht. -/
theorem dreissig_jahre_deckel_bindet :
    vollendet 300 359 [abwesenheit 300] = false ∧ vollendet 300 360 [abwesenheit 300] = true := by decide

/-- **Befund (RS0034153):** Bei einer Frist von dreißig Jahren ändert eine Abwesenheit nichts. -/
theorem dreissig_jahre_ohne_abwesenheit (verstrichen : Nat) (as : List Abwesenheit) :
    vollendet 360 verstrichen as = vollendet 360 verstrichen [] := by
  simp [vollendet]

/-! ## Seltene Rechte (§ 1471) -/

/-- Die Ausübung eines selten ausübbaren Rechts im Ersitzungszeitraum. Keine Voreinstellungen. -/
structure SelteneAusuebung where
  /-- Dauer des Besitzes in Jahren. -/
  jahre : Nat
  /-- Wie oft sich der Fall zur Ausübung ergab. -/
  gelegenheiten : Nat
  /-- Bei wie vielen dieser Gelegenheiten das Recht ausgeübt wurde (höchstens `gelegenheiten`). -/
  ausgeuebt : Nat
  deriving DecidableEq, Repr

/-- Lesarten von „wenigstens drey Mahl … und er jedes Mahl“ (§ 1471): jede Gelegenheit oder mindestens drei ausgeübte. -/
inductive LesartGelegenheiten where
  | jedeGelegenheit
  | mindestensDrei
  deriving DecidableEq, Repr

/-- § 1471: Die Ersitzung eines selten ausübbaren Rechts erfordert dreißig Jahre und zugleich, dass sich der Fall wenigstens dreimal
    ergab und jedes Mal ausgeübt wurde (Lesart `jedeGelegenheit`) oder doch dreimal ausgeübt wurde (`mindestensDrei`). -/
def selteneErsitzung (l : LesartGelegenheiten) (s : SelteneAusuebung) : Bool :=
  decide (30 ≤ s.jahre) && decide (3 ≤ s.gelegenheiten) &&
    (match l with
     | .jedeGelegenheit => decide (s.ausgeuebt = s.gelegenheiten)
     | .mindestensDrei => decide (3 ≤ s.ausgeuebt))

/-- **Befund (§ 1471):** Dreißig Jahre allein genügen nicht: Ohne drei Gelegenheiten (oder ohne Ausübung) gibt es keine Ersitzung. -/
theorem selten_genuegt_zeit_allein_nicht (l : LesartGelegenheiten) :
    selteneErsitzung l ⟨40, 2, 2⟩ = false ∧ selteneErsitzung l ⟨40, 3, 0⟩ = false ∧ selteneErsitzung l ⟨29, 3, 3⟩ = false ∧
    selteneErsitzung l ⟨30, 3, 3⟩ = true := by
  cases l <;> decide

/-- **Befund (§ 1471):** Die Lesarten weichen genau ab, wenn dreißig Jahre vorliegen, mehr als drei Gelegenheiten bestanden und mindestens
    drei, aber nicht alle ausgeübt wurden (bei `ausgeuebt ≤ gelegenheiten`). -/
theorem seltene_lesarten_weichen_ab_gdw (s : SelteneAusuebung) (h : s.ausgeuebt ≤ s.gelegenheiten) :
    selteneErsitzung .jedeGelegenheit s ≠ selteneErsitzung .mindestensDrei s ↔
      (30 ≤ s.jahre ∧ 3 ≤ s.ausgeuebt ∧ s.ausgeuebt < s.gelegenheiten) := by
  obtain ⟨j, g, a⟩ := s
  simp only at h ⊢
  simp only [selteneErsitzung]
  by_cases h1 : 30 ≤ j <;> by_cases h2 : 3 ≤ g <;> by_cases h3 : 3 ≤ a <;> by_cases h4 : a = g <;> simp [h1, h2, h3, h4] <;> omega

/-- **Befund (§ 1471):** Die Lesart `jedeGelegenheit` ist die engere. -/
theorem jede_gelegenheit_enger (s : SelteneAusuebung) (h : selteneErsitzung .jedeGelegenheit s = true) :
    selteneErsitzung .mindestensDrei s = true := by
  obtain ⟨j, g, a⟩ := s
  simp only [selteneErsitzung, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-! ## Zusammenrechnung der Besitzzeiten (§ 1493, § 1463 Satz 2) -/

/-- Welche Zeit gerechnet wird. -/
inductive Zeitart where
  /-- Die ordentliche Ersitzung (§ 1466 ff.). -/
  | ordentlich
  /-- Die Ersitzung von dreißig oder vierzig Jahren (§ 1477). -/
  | lang
  /-- Die eigentliche Verjährung (§ 1451 ff.). -/
  | verjaehrung
  deriving DecidableEq, Repr

/-- Der Vorgänger im Besitz. Keine Voreinstellungen. -/
structure Vorgaenger where
  /-- Der Besitz des Vorgängers war rechtmäßig (Titel). -/
  rechtmaessig : Bool
  /-- Der Besitz des Vorgängers war redlich. -/
  redlich : Bool
  /-- Besitzdauer des Vorgängers in Monaten. -/
  monate : Nat
  deriving DecidableEq, Repr

/-- Wie die Zeit des Nachfolgers beginnt. -/
inductive Beginn where
  /-- Der Nachfolger rechnet die Zeit des Vorgängers ein (§ 1493). -/
  | mitVorgaenger (monate : Nat)
  /-- Der Nachfolger beginnt mit dem Tag seines Besitzes (§ 1463 Satz 2). -/
  | neuBeimNachfolger
  /-- Die Ersitzung kann nicht beginnen: Der Nachfolger ist nicht redlich. -/
  | keinBeginn
  deriving DecidableEq, Repr

/-- § 1493 und § 1463 Satz 2: Bei der Verjährung wird die Zeit stets eingerechnet. Sonst braucht der Nachfolger Redlichkeit; sind Vorgänger
    redlich und (bei der ordentlichen Ersitzung) rechtmäßig, wird eingerechnet, sonst beginnt die Zeit neu (RS0034604: auch bei langer Ersitzung
    muss der Vorgänger zumindest redlich gewesen sein). -/
def beginn (art : Zeitart) (v : Vorgaenger) (nachfolgerRedlich : Bool) : Beginn :=
  match art with
  | .verjaehrung => .mitVorgaenger v.monate
  | _ =>
    if !nachfolgerRedlich then .keinBeginn
    else if v.redlich && (art == .lang || v.rechtmaessig) then .mitVorgaenger v.monate
    else .neuBeimNachfolger

/-- Die für die Ersitzung gerechneten Monate bei `eigene` Monaten des Nachfolgers (`none`: kein Beginn). -/
def gerechneteMonate (art : Zeitart) (v : Vorgaenger) (nachfolgerRedlich : Bool) (eigene : Nat) : Option Nat :=
  match beginn art v nachfolgerRedlich with
  | .mitVorgaenger m => some (m + eigene)
  | .neuBeimNachfolger => some eigene
  | .keinBeginn => none

/-- **Befund (§ 1463 Satz 2):** Die Unredlichkeit des Vorgängers hindert den redlichen Nachfolger nicht, beginnt aber die Zeit neu. -/
theorem unredlicher_vorgaenger_neubeginn (art : Zeitart) (v : Vorgaenger) (hv : v.redlich = false) (ha : art ≠ .verjaehrung) :
    beginn art v true = .neuBeimNachfolger := by
  cases art <;> simp_all [beginn]

/-- **Befund (§ 1493 Satz 3, RS0034604):** Bei der langen Ersitzung ist kein Titel nötig, die Redlichkeit des Vorgängers aber doch. -/
theorem lange_ohne_titel_aber_redlich :
    beginn .lang ⟨false, true, 100⟩ true = .mitVorgaenger 100 ∧ beginn .lang ⟨false, false, 100⟩ true = .neuBeimNachfolger ∧
    beginn .ordentlich ⟨false, true, 100⟩ true = .neuBeimNachfolger := by decide

/-- **Befund (§ 1493 Satz 3):** Bei der Verjährung wird die Zeit auch ohne guten Glauben eingerechnet. -/
theorem verjaehrung_ohne_guten_glauben (v : Vorgaenger) (n : Bool) : beginn .verjaehrung v n = .mitVorgaenger v.monate := by
  rfl

/-- **Befund (§ 1463 Satz 1, § 1493):** Ein unredlicher Nachfolger kann nicht ersitzen; bei Ersitzung ist dann kein Beginn gegeben. -/
theorem unredlicher_nachfolger_kein_beginn (art : Zeitart) (v : Vorgaenger) (ha : art ≠ .verjaehrung) :
    beginn art v false = .keinBeginn := by
  cases art <;> simp_all [beginn]

/-- Beispiele zur Zusammenrechnung: Vorgänger rechtmäßig und redlich (24 Monate) und 12 eigene Monate ergeben 36; unredlicher Vorgänger: nur
    die 12 eigenen; unredlicher Nachfolger: keine Rechnung; Verjährung: auch bei unredlichem Vorgänger und Nachfolger eingerechnet. -/
theorem zusammenrechnung_beispiele :
    gerechneteMonate .ordentlich ⟨true, true, 24⟩ true 12 = some 36 ∧
    gerechneteMonate .ordentlich ⟨true, false, 24⟩ true 12 = some 12 ∧
    gerechneteMonate .ordentlich ⟨true, true, 24⟩ false 12 = none ∧
    gerechneteMonate .verjaehrung ⟨false, false, 24⟩ false 12 = some 36 := by decide

end AustrianLawLean.ABGB.ErsitzungZeit
