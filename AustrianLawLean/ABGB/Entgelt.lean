import AustrianLawLean.Grundlagen.Wertung

/-!
# Entgeltliche Verträge, gesetzliche Entgeltgrenzen und Schenkung (§§ 917, 917a, 938 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 917 (`NOR12018641`), § 917a (`NOR12018642`), § 938 (`NOR12018664`). Zur Anrechnung von Schenkungen siehe `ABGB.Schenkungsanrechnung`.

Zitate:
* **§ 917 ABGB** (Überschrift „Allgemeine Bestimmungen über entgeltliche Verträge und Geschäfte“): „Bei einem entgeltlichen Vertrage werden entweder Sachen mit Sachen, oder Handlungen, worunter auch die Unterlassungen gehören, mit Handlungen, oder endlich Sachen mit Handlungen und Handlungen mit Sachen vergolten.“
* **§ 917a ABGB:** „Ist zum Schutz eines Vertragspartners gesetzlich bestimmt, daß kein höheres oder kein niedrigeres als ein bestimmtes Entgelt vereinbart werden darf, so ist eine Entgeltvereinbarung soweit unwirksam, als sie dieses Höchstmaß über- beziehungsweise dieses Mindestmaß unterschreitet. Im zweiten Fall gilt das festgelegte Mindestentgelt als vereinbart.“
* **§ 938 ABGB** (Überschrift „Achtzehntes Hauptstück. Von Schenkungen. Schenkung.“): „Ein Vertrag, wodurch eine Sache jemanden unentgeldlich überlassen wird, heißt eine Schenkung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §917"` (13 Treffer, die ersten zehn mit Text gelesen), `"ABGB §917a"` (3 Treffer, alle gelesen), `"ABGB §938"` (151 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 917, OGH RS0018072** (`ECLI:AT:OGH0002:1985:RS0018072`, 3 Entscheidungen, zuletzt 2007): »Entgeltlichkeit liegt vor, wenn nach den Intentionen der Beteiligten die Leistung die Natur eines Entgeltes haben soll.« Das Modell führt die Entgeltlichkeit als Wertung.
* **§ 917, OGH RS0018050** (`ECLI:AT:OGH0002:1985:RS0018050`, 1 Entscheidung, 1985): »Beiderseitige Verpflichtung ist nicht Voraussetzung der Entgeltlichkeit.« **RS0018060** (`ECLI:AT:OGH0002:1966:RS0018060`, 5 Entscheidungen, zuletzt 2024): Gesellschaftsverträge seien entgeltfremde Geschäfte. **RS0018064, RS0018067, RS0018069, RS0017193, RS0016986, RS0008275** (je gelesen): Ruhegeld, Lebensversicherungen, Vereinbarung nach § 55a EheG, Kriterien der Entgeltlichkeit (ohne Wortlaut im Rechtssatz), Sicherheitenbestellung, Erbteilungsübereinkommen. Nicht modelliert.
* **§ 917a, OGH RS0038155** (`ECLI:AT:OGH0002:1986:RS0038155`, 4 Entscheidungen, zuletzt 2001): Ob eine verwaltungsrechtlich normierte Preisregelung »zum Schutze eines Vertragspartners« erlassen wurde, sei nach dem Schutzzweck der Preisregelung zu beurteilen; erforderlich sei, dass der einzelne geschützt werden soll. Das Modell führt es als Wertung `schutzZweck`.
* **§ 917a, OGH RS0018076** (`ECLI:AT:OGH0002:1986:RS0018076`, 2 Entscheidungen, zuletzt 1995): »Eine gesetzliche Entgeltbestimmung im Sinne des § 917 a ABGB erfordert nicht ein Gesetz im formellen Sinn; es genügt eine allgemeine Regelung in Vollziehung der Gesetze und damit eine Verordnung.« **RS0102777** (`ECLI:AT:OGH0002:1996:RS0102777`, 1 Entscheidung, 1995): Die Regelungen der Immobilienmaklerverordnung über die Provisionshöhe seien gesetzliche Entgeltbestimmungen im Sinn des § 917a. Nicht modelliert; die Grenzen sind Eingabe.
* **§ 938, OGH RS0018052** (`ECLI:AT:OGH0002:1973:RS0018052`, 2 Entscheidungen, zuletzt 1989): »Ein vertraglicher und unentgeltlicher Verzicht ist als Schenkung anzusehen. Dabei muss eine Schenkungsabsicht in dem Sinne hinzutreten, dass eine Seite der anderen eine Liberalität erweisen und diese sich eine solche vom Vertragspartner erweisen lassen will.« Siehe Spannungen.
* **§ 938, OGH RS0018901** (`ECLI:AT:OGH0002:1984:RS0018901`, 2 Entscheidungen, zuletzt 2025): Bei der Prüfung, ob ein eine Schenkungsabsicht indizierendes krasses Missverhältnis zwischen Leistung und Gegenleistung vorliegt, müsse »von objektiven Werten ausgegangen werden und nicht von jenen, die die Parteien bestimmten.« **RS0019380** (`ECLI:AT:OGH0002:1978:RS0019380`, 10 Entscheidungen, zuletzt 2025): Bei der Beurteilung des Missverhältnisses sei auf den Zeitpunkt des Vertragsabschlusses abzustellen. **RS0012978** (`ECLI:AT:OGH0002:1984:RS0012978`, 36 Entscheidungen, zuletzt 2026): In welchem Ausmaß eine Liegenschaftsübergabe entgeltlich oder unentgeltlich zu werten ist, sei nach den Umständen, insbesondere nach den Wertverhältnissen im Zeitpunkt des Vertragsabschlusses zu beurteilen. Das Modell rechnet das Missverhältnis nicht; es führt die Absicht als Wertung.
* **§ 938, OGH RS0012965, RS0018837, RS0012650, RS0017994, RS0038110** (je gelesen): Leibrentenvertrag als gemischte Schenkung (RS0012965), Geldschenkung zum Erwerb einer Sache (RS0018837), Auflage (RS0012650), Pflichtteilserhöhung durch Schenkungen bei Hofübergabe (RS0017994), Gleichheitsgrundsatz bei Subventionen (RS0038110). Nicht modelliert.

## Spannungen

* § 917 Satz 1: „Handlungen, worunter auch die Unterlassungen gehören“; das Modell behandelt die Unterlassung als Handlung (`unterlassung_wie_handlung`).
* § 917a Satz 1 nennt für das Höchstmaß „soweit unwirksam“ und für das Mindestmaß zusätzlich, dass „das festgelegte Mindestentgelt als vereinbart“ gilt. Für das Höchstmaß sagt der Wortlaut nicht ausdrücklich, dass das Höchstentgelt als vereinbart gilt; das Modell liest die Teilunwirksamkeit so, dass der Teil bis zum Höchstmaß wirksam bleibt (`wirksames_entgelt`, `ueber_hoechst_gekappt`).
* § 938 nennt keine Schenkungsabsicht; RS0018052 verlangt sie für den vertraglichen unentgeltlichen Verzicht. Ob das für jede Schenkung gilt, sagen die gelesenen Rechtssätze nicht. Das Modell führt beide Lesarten (`LesartSchenkung`), die zweite als Übertragung (Analogie) und nicht als Rechtsprechungssatz zu § 938 allgemein (`lesarten_schenkung_weichen_nur_ab`).

## Befunde

* **§ 917: Bei einem entgeltlichen Vertrag werden Sachen mit Sachen, Handlungen (auch Unterlassungen) mit Handlungen sowie Sachen mit Handlungen und Handlungen mit Sachen vergolten; jede Paarung kommt vor, und die Unterlassung zählt wie die Handlung (`unterlassung_wie_handlung`, `vergeltung_beispiele`). Ist die Entgeltlichkeit offen, ist auch die Art offen, steht sie nicht fest, trifft § 917 keine Aussage (`entgeltlich_gdw_art`).**
* **§ 917a: Ein Entgelt über dem gesetzlichen Höchstmaß ist insoweit unwirksam und gilt nur bis zum Höchstmaß (`ueber_hoechst_gekappt`); ein Entgelt unter dem Mindestmaß ist unwirksam, es gilt das Mindestentgelt (`unter_mindest_aufgefuellt`); innerhalb der Grenzen bleibt es unverändert (`innerhalb_unveraendert`); der unwirksame Teil ist der Überschuss (`unwirksamer_teil`); die Grenzen sind beidseitig geprüft (`entgelt_beispiele`). Das gilt nur, wenn die Grenze zum Schutz eines Vertragspartners bestimmt ist (`ohne_schutzzweck_nicht_anwendbar`).**
* **§ 938: Ein Vertrag, durch den eine Sache unentgeltlich überlassen wird, ist eine Schenkung (`schenkung_wortlaut`); in der übertragenen Lesart nur mit Schenkungsabsicht (`schenkung_mit_absicht`); die Lesarten weichen nur bei fehlender oder nicht feststehender Absicht ab (`lesarten_schenkung_weichen_nur_ab`).**

**Annahmen:** (1) Ob eine Sache, Handlung oder Unterlassung geleistet wird, ob eine Sache überlassen wird, und die Höhe von Entgelt und Grenzen (ganze Cent) sind Eingaben. (2) Ob die Leistung die Natur eines Entgeltes hat, ob die Grenze zum Schutz eines Vertragspartners gesetzlich bestimmt ist und ob eine Schenkungsabsicht besteht, sind Wertungen (`ja`, `nein`, `offen`). (3) Haben Höchst- und Mindestmaß verschiedene Grenzen, wird als Ordnung `Mindest ≤ Höchst` vorausgesetzt (sonst gäbe es kein zulässiges Entgelt). (4) `nichtErfasst` und `nichtAnwendbar` heißen nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 917: Die Abgrenzung von entgeltlichen und unentgeltlichen Geschäften im Einzelnen (RS0018072, RS0017193, RS0018060, RS0018050), Gesellschaftsverträge, Ruhegelder.
* § 917a: Welche Vorschriften Entgeltgrenzen setzen (RS0038155, RS0018076, RS0102777), Preisregelungen (PreisG) und Provisionsgrenzen.
* § 938: Gemischte Schenkung, Auflage, Schenkung auf den Todesfall, Form (siehe `ABGB.Vertragsform`), Anrechnung (siehe `ABGB.Schenkungsanrechnung`), das krasse Missverhältnis als Rechenregel (RS0018901, RS0019380, RS0012978).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 917, 917a, 938 ABGB, OGH RS0018072, RS0038155, RS0018052 | `unterlassung_wie_handlung`, `ueber_hoechst_gekappt`, `unter_mindest_aufgefuellt`, `lesarten_schenkung_weichen_nur_ab`

namespace AustrianLawLean.ABGB.Entgelt

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Arten der Vergeltung (§ 917 ABGB) -/

/-- Eine Leistung. -/
inductive Leistung where
  | sache
  | handlung
  | unterlassung
  deriving DecidableEq, Repr

/-- Die Art der Vergeltung bei einem entgeltlichen Vertrag. -/
inductive Vergeltung where
  | sachenMitSachen
  | handlungenMitHandlungen
  | sachenMitHandlungen
  | handlungenMitSachen
  deriving DecidableEq, Repr

/-- Ergebnis zu § 917. -/
inductive Ergebnis917 where
  /-- Entgeltlich: die Art der Vergeltung. -/
  | art (v : Vergeltung)
  /-- Nicht entgeltlich: § 917 trifft keine Aussage. -/
  | nichtErfasst
  /-- Es hängt an der offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Ist die Leistung eine Sache? -/
def Leistung.istSache (l : Leistung) : Bool :=
  match l with
  | .sache => true
  | _ => false

/-- § 917: Bei einem entgeltlichen Vertrag werden Sachen mit Sachen, Handlungen (auch Unterlassungen) mit Handlungen, Sachen mit Handlungen und Handlungen mit Sachen vergolten.
    `entgeltlich`: Die Leistung hat nach den Intentionen der Beteiligten die Natur eines Entgeltes (RS0018072, Wertung). -/
def vergeltung917 (entgeltlich : Wertung) (leistung gegenleistung : Leistung) : Ergebnis917 :=
  match entgeltlich with
  | .nein => .nichtErfasst
  | .offen => .offen
  | .ja =>
    match leistung.istSache, gegenleistung.istSache with
    | true, true => .art .sachenMitSachen
    | false, false => .art .handlungenMitHandlungen
    | true, false => .art .sachenMitHandlungen
    | false, true => .art .handlungenMitSachen

/-- **Befund (§ 917):** Die Unterlassung zählt wie die Handlung: Sie ergibt dieselbe Art der Vergeltung. -/
theorem unterlassung_wie_handlung (g : Leistung) :
    vergeltung917 .ja .unterlassung g = vergeltung917 .ja .handlung g ∧ vergeltung917 .ja g .unterlassung = vergeltung917 .ja g .handlung := by
  cases g <;> simp [vergeltung917, Leistung.istSache]

/-- **Befund (§ 917):** Ist entgeltlich, gibt es genau die vier Arten; ist nicht entgeltlich, trifft § 917 keine Aussage; ist es offen, ist es die Art auch. -/
theorem entgeltlich_gdw_art (l g : Leistung) :
    (∃ v, vergeltung917 .ja l g = .art v) ∧ vergeltung917 .nein l g = .nichtErfasst ∧ vergeltung917 .offen l g = .offen := by
  cases l <;> cases g <;> simp [vergeltung917, Leistung.istSache]

/-- Beispiele (alle Paarungen). -/
theorem vergeltung_beispiele :
    vergeltung917 .ja .sache .sache = .art .sachenMitSachen ∧ vergeltung917 .ja .handlung .handlung = .art .handlungenMitHandlungen ∧
    vergeltung917 .ja .sache .handlung = .art .sachenMitHandlungen ∧ vergeltung917 .ja .handlung .sache = .art .handlungenMitSachen := by
  decide

/-! ## Gesetzliche Entgeltgrenzen (§ 917a ABGB) -/

/-- Die gesetzlichen Grenzen, soweit bestimmt (in Cent). -/
structure Grenzen where
  /-- Höchstmaß: „kein höheres … Entgelt“. -/
  hoechst : Option Nat
  /-- Mindestmaß: „kein niedrigeres … Entgelt“. -/
  mindest : Option Nat
  deriving DecidableEq, Repr

/-- Wirkung auf die Entgeltvereinbarung. -/
inductive Entgeltwirkung where
  /-- Das Entgelt (in Cent), das wirksam vereinbart ist oder als vereinbart gilt. -/
  | wirksam (cent : Nat)
  /-- Die Grenze ist nicht zum Schutz eines Vertragspartners bestimmt: § 917a ist nicht anwendbar. -/
  | nichtAnwendbar
  /-- Es hängt an der offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Das wirksame Entgelt unter den Grenzen: Ein Entgelt über dem Höchstmaß ist insoweit unwirksam (es gilt bis zum Höchstmaß), eines unter dem Mindestmaß ebenso, und das
    Mindestentgelt gilt als vereinbart. Annahme 3: Mindest ≤ Höchst. -/
def wirksamesEntgelt (g : Grenzen) (vereinbartCent : Nat) : Nat :=
  let nachHoechst := match g.hoechst with
    | some h => min vereinbartCent h
    | none => vereinbartCent
  match g.mindest with
  | some m => max nachHoechst m
  | none => nachHoechst

/-- § 917a: Ist die Grenze zum Schutz eines Vertragspartners gesetzlich bestimmt (`schutzZweck`, Wertung), wirkt sie auf die Vereinbarung ein. -/
def entgelt917a (schutzZweck : Wertung) (g : Grenzen) (vereinbartCent : Nat) : Entgeltwirkung :=
  match schutzZweck with
  | .ja => .wirksam (wirksamesEntgelt g vereinbartCent)
  | .nein => .nichtAnwendbar
  | .offen => .offen

/-- Der unwirksame Teil eines Entgelts über dem Höchstmaß, in Cent. -/
def unwirksamerTeil (h vereinbartCent : Nat) : Nat := vereinbartCent - h

/-- **Befund (§ 917a Satz 1):** Ein Entgelt über dem Höchstmaß gilt nur bis zum Höchstmaß. -/
theorem ueber_hoechst_gekappt (h v : Nat) (hv : h < v) : wirksamesEntgelt ⟨some h, none⟩ v = h := by
  simp only [wirksamesEntgelt]
  omega

/-- **Befund (§ 917a Satz 2):** Ein Entgelt unter dem Mindestmaß wird auf das Mindestentgelt aufgefüllt, das als vereinbart gilt. -/
theorem unter_mindest_aufgefuellt (m v : Nat) (hv : v < m) : wirksamesEntgelt ⟨none, some m⟩ v = m := by
  simp only [wirksamesEntgelt]
  omega

/-- **Befund (§ 917a):** Innerhalb der Grenzen (einschließlich der Grenzen selbst) bleibt das vereinbarte Entgelt unverändert. -/
theorem innerhalb_unveraendert (m h v : Nat) (h1 : m ≤ v) (h2 : v ≤ h) : wirksamesEntgelt ⟨some h, some m⟩ v = v := by
  simp only [wirksamesEntgelt]
  omega

/-- **Befund (§ 917a):** Der unwirksame Teil ist genau der Überschuss über dem Höchstmaß; Wirksames und Unwirksames ergeben zusammen das Vereinbarte. -/
theorem unwirksamer_teil (h v : Nat) (hv : h ≤ v) :
    wirksamesEntgelt ⟨some h, none⟩ v + unwirksamerTeil h v = v := by
  simp only [wirksamesEntgelt, unwirksamerTeil]
  omega

/-- **Befund (§ 917a):** Steht fest, dass die Grenze nicht zum Schutz eines Vertragspartners bestimmt ist, ist § 917a nicht anwendbar, gleich wie die Beträge stehen. -/
theorem ohne_schutzzweck_nicht_anwendbar (g : Grenzen) (v : Nat) : entgelt917a .nein g v = .nichtAnwendbar := by
  simp [entgelt917a]

/-- Beispiele (Grenzen beidseitig): Zwischen 100 und 500 Cent: 99 wird 100, 100 bleibt, 500 bleibt, 501 wird 500; offene Wertung: offen. -/
theorem entgelt_beispiele :
    entgelt917a .ja ⟨some 500, some 100⟩ 99 = .wirksam 100 ∧ entgelt917a .ja ⟨some 500, some 100⟩ 100 = .wirksam 100 ∧
    entgelt917a .ja ⟨some 500, some 100⟩ 500 = .wirksam 500 ∧ entgelt917a .ja ⟨some 500, some 100⟩ 501 = .wirksam 500 ∧
    entgelt917a .offen ⟨some 500, some 100⟩ 501 = .offen := by
  decide

/-! ## Schenkung (§ 938 ABGB) -/

/-- Lesart zu § 938. -/
inductive LesartSchenkung where
  /-- Nur der Wortlaut: Vertrag, Sache, unentgeltlich. -/
  | wortlaut
  /-- Mit Schenkungsabsicht (RS0018052 zum vertraglichen Verzicht, auf alle Schenkungen übertragen; Analogie). -/
  | mitSchenkungsabsicht
  deriving DecidableEq, Repr

/-- Ergebnis zu § 938. -/
inductive Schenkung where
  | schenkung
  | keineSchenkung
  | offen
  deriving DecidableEq, Repr

/-- § 938: Ein Vertrag, wodurch eine Sache jemandem unentgeltlich überlassen wird, heißt Schenkung. `unentgeltlich` und `schenkungsabsicht` sind Wertungen. -/
def schenkung938 (l : LesartSchenkung) (vertrag sacheUeberlassen : Bool) (unentgeltlich schenkungsabsicht : Wertung) : Schenkung :=
  if !vertrag || !sacheUeberlassen then .keineSchenkung
  else
    let w := match l with
      | .wortlaut => unentgeltlich
      | .mitSchenkungsabsicht => unentgeltlich.und schenkungsabsicht
    match w with
    | .ja => .schenkung
    | .nein => .keineSchenkung
    | .offen => .offen

/-- **Befund (§ 938):** Im Wortlaut ist ein Vertrag, durch den eine Sache unentgeltlich überlassen wird, eine Schenkung, gleich wie die Absicht steht. -/
theorem schenkung_wortlaut (a : Wertung) : schenkung938 .wortlaut true true .ja a = .schenkung := by
  simp [schenkung938]

/-- **Befund (§ 938, übertragene Lesart):** Mit Schenkungsabsicht genügt die Unentgeltlichkeit allein nicht; steht fest, dass die Absicht fehlt, ist es keine Schenkung. -/
theorem schenkung_mit_absicht :
    schenkung938 .mitSchenkungsabsicht true true .ja .ja = .schenkung ∧ schenkung938 .mitSchenkungsabsicht true true .ja .nein = .keineSchenkung ∧
    schenkung938 .mitSchenkungsabsicht true true .ja .offen = .offen := by
  decide

/-- **Befund (Lesarten zu § 938):** Die Lesarten weichen nur ab, wenn Vertrag und Überlassung einer Sache vorliegen, entweder die Unentgeltlichkeit feststeht (`ja`) und die Absicht nicht, oder die Unentgeltlichkeit offen ist und die Absicht fehlt (`nein`). -/
theorem lesarten_schenkung_weichen_nur_ab (v s : Bool) (u a : Wertung)
    (h : schenkung938 .wortlaut v s u a ≠ schenkung938 .mitSchenkungsabsicht v s u a) :
    v = true ∧ s = true ∧ ((u = .ja ∧ a ≠ .ja) ∨ (u = .offen ∧ a = .nein)) := by
  cases v <;> cases s <;> cases u <;> cases a <;> simp_all [schenkung938, Wertung.und]

/-- **Befund (§ 938):** Ohne Vertrag oder ohne Überlassung einer Sache ist es keine Schenkung, in beiden Lesarten und gleich wie die Wertungen stehen. -/
theorem ohne_vertrag_keine_schenkung (l : LesartSchenkung) (s : Bool) (u a : Wertung) :
    schenkung938 l false s u a = .keineSchenkung ∧ schenkung938 l true false u a = .keineSchenkung := by
  cases l <;> simp [schenkung938]

end AustrianLawLean.ABGB.Entgelt
