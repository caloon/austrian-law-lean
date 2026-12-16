import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Alternative-Streitbeilegung-Gesetz (AStG): Hemmung der Verjährung durch die Beschwerde (§ 18)

Quelle: RIS, Alternative-Streitbeilegung-Gesetz (AStG), BGBl. I Nr. 105/2015, Gesetzesnummer 20009242, Fassung vom
16. Dezember 2026, CC BY 4.0: § 12 (`NOR40173793`), § 17 (`NOR40173798`), § 18 (`NOR40173799`), in dieser Form seit 14. August 2015, anzuwenden
seit 9. Jänner 2016 (§ 31 Abs 1).

**§ 18 AStG** (`NOR40173799`): „Das Einbringen einer Beschwerde und die gehörige Fortsetzung eines Verfahrens vor einer
zuständigen AS-Stelle hemmen Anfang und Fortlauf der Verjährung sowie sonstiger Fristen zur Geltendmachung der vom Verfahren
betroffenen Rechte und Ansprüche.“

**§ 12 Abs 1 AStG** (`NOR40173793`): „Das Verfahren wird mit dem Einlangen der Beschwerde des Verbrauchers bei der zuständigen AS-Stelle
eingeleitet.“ **§ 17 Abs 2 AStG** (`NOR40173798`): „Mit Mitteilung des Ergebnisses gilt das Verfahren als beendet.“

## Materialien

Erläuterungen zur Regierungsvorlage, ErläutRV 697 BlgNR XXV. GP (zu BGBl. I Nr. 105/2015), gelesen am 16. 12. 2026 auf parlament.gv.at
(`https://www.parlament.gv.at/dokument/XXV/I/697/fnameorig_423840.html`):

* **Zu § 18, Punkt 2:** »Die gegenständliche Regelung knüpft an § 22 ZivilrechtsmediationsG an und etabliert für die vom Verfahren betroffenen
  Rechte und Ansprüche beider Parteien eine Fortlaufhemmung, die ihren Anfang mit Einbringen der Beschwerde (vgl. dazu die Ausführungen zu
  § 12) bei einer zuständigen AS-Stelle nimmt und bis zur Beendigung des Verfahrens (vgl. dazu § 17) besteht. Die Regelung bezieht sich auf
  Verjährungsfristen, aber auch auf Ausschluss-(Präklusiv-)Fristen, nicht jedoch auf verfahrensrechtliche Fristen.«
* **Zu § 12, Punkt 2:** »Die Hemmung der Verjährung (vgl. dazu § 18) tritt allerdings jedenfalls bereits mit dem Einlangen der Beschwerde ein.
  Unter Umständen fallen der Zeitpunkt des Eintritts der Hemmung und jener, der die 90-tägige Frist auslöst, auseinander.«
* **Zu § 17:** »Nach § 17 Abs. 2 endet mit der wirksamen Mitteilung des Ergebnisses (vgl. dazu § 14) das Verfahren und damit auch die Hemmung
  der Rechte und Ansprüche im Sinne des § 18.«

**Was sie belegen:** Die Hemmung beginnt mit dem Einlangen der Beschwerde (nicht erst, wenn sie vollständig ist) und endet mit der Mitteilung des
Ergebnisses; sie ist eine einheitliche Fortlaufshemmung. **Was sie nicht sagen:** was gilt, wenn das Verfahren nach dem Einbringen nicht gehörig
fortgesetzt wird. Diese Frage (Issue #993) entscheidet das Modell nicht.

## Rechtsprechung

Zu § 18 AStG und zum Vorbild § 22 ZivMediatG nicht gefunden. Abfragen am 16. 12. 2026 mit `ris.py judikatur`: Normen „AStG §18“, „ZivMediatG §22“,
„ZivMediatG“, „PFAG“ (Justiz) je 0 Treffer; Volltext „Alternative-Streitbeilegung-Gesetz“ Justiz, VwGH und VfGH je 0 Treffer, BVwG 11 Treffer (die
zehn gelesenen betreffen Gerichtsgebühren, keiner nennt § 18); Volltext „Mediation Verjährung“ (Justiz) 0 Treffer. Aus dem allgemeinen
Verjährungsrecht:

* **RS0117534** (zu § 1495 ABGB): »§ 1495 ABGB normiert eine Fortlaufshemmung. Sie hindert also Beginn und Lauf der Verjährung.« Eine
  Fortlaufshemmung hat danach beide Wirkungen, die § 18 nennt: Eine Frist, die noch nicht läuft, beginnt nicht (Anfang), eine laufende steht still
  (Fortlauf). Die Übertragung auf § 18 AStG ist **Analogie**.
* **RS0034849** (zu § 1497 ABGB): »Eine gehörige Fortsetzung ist nicht anzunehmen, wenn der Kläger eine ungewöhnliche Untätigkeit an den Tag legt
  und damit zum Ausdruck bringt, dass ihm an der Erreichung seines Prozesszieles nichts gelegen ist.« Das gilt für die Klage; für die
  Schlichtung ist es nur **Analogie**, kein Rechtssatz zu § 18 AStG.

## Was das Modul rechnet (Lesarten)

* **Anfang und Fortlauf getrennt (`Wirkung`):** Langt die Beschwerde ein, bevor die Frist zu laufen beginnt, und dauert die Hemmung über diesen
  Tag hinaus, beginnt die Frist erst mit dem Ende der Hemmung und läuft dann voll (`anfangshemmung_ende`). Langt sie während der laufenden Frist
  ein, verlängert sich das Ende um die gehemmten Tage (`fortlaufshemmung_ende`). Langt sie nach dem Ende ein, ändert sie nichts
  (`keine_wirkung_ende`). Die Rechnung ist die von `ABGB.VerjaehrungHemmung.hemmungsEnde` (gehemmt sind der erste und der letzte Tag des
  Zeitraums und alle dazwischen; ob der Rest in Tagen zu rechnen ist, regelt das Gesetz nicht).
* **Zwei Lesarten, wenn die gehörige Fortsetzung fehlt (`Lesart`):** Nach `Lesart.kumulativ` sind Einbringen **und** gehörige Fortsetzung
  Voraussetzung jeder Hemmung (gestützt auf das „und“ im Wortlaut): Fehlt die Fortsetzung, gab es nie eine Hemmung. Nach
  `Lesart.abEinbringen` tritt die Hemmung mit dem Einlangen ein (»jedenfalls bereits mit dem Einlangen der Beschwerde«, zu § 12) und endet, wenn
  das Verfahren nicht mehr gehörig fortgesetzt wird. Das Modell rechnet beide und gibt dazwischen `offen`.
* **Nicht als Lesart gerechnet:** Dass schon das Einbringen den Anfang hemme und erst die gehörige Fortsetzung den Fortlauf. Die Materialien sprechen
  von einer einzigen Fortlaufhemmung, die mit dem Einbringen beginnt.

## Befunde

* **Bei gehöriger Fortsetzung gehen die Lesarten gleich aus (`lesarten_gleich_bei_gehoeriger_fortsetzung`).** Auch bei unzuständiger Stelle
  (`unzustaendig_keine_hemmung`: keine Hemmung, gleich wie es um die Fortsetzung steht).
* **Wann sie auseinandergehen (`lesarten_unterscheiden_fortlauf`):** Ist das Verfahren nicht gehörig fortgesetzt worden und langte die Beschwerde in
  der laufenden Frist ein, endet die Frist nach der zweiten Lesart um genau die Tage vom Einlangen bis zum letzten Tag der gehörigen Fortsetzung
  später. Beginnt die Frist erst während des Verfahrens, gehen sie nur auseinander, wenn das Verfahren an diesem Tag noch gehörig
  betrieben wurde (`hemmung_anfang_beispiele`).
* **Die Beschwerde verkürzt die Frist nie, und die strenge Lesart ist nie günstiger (`lesarten_geordnet`).**
* **Wer die Wertung entscheidet, verfeinert nur (`nicht_verjaehrt_monoton`).**

## Nicht modelliert

* Ob das Verfahren im Einzelfall gehörig fortgesetzt wurde (Wertung) und welche Rechte „vom Verfahren betroffen“ sind.
* Die Hemmung sonstiger Fristen, die nicht in Jahren laufen (§ 18 erfasst sie), und eine Verschiebung des Endes auf den nächsten Werktag
  (`Grundlagen/Fristende.lean`); gerechnet ist der Kalendertag.
* Die gleich lautende Hemmung des § 6 Abs 3 PFAG (`EisbBFG/Schlichtung.lean`, dort nach der strengen Lesart).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 17, 18 AStG (ErläutRV 697 BlgNR XXV. GP; Anfangs- und Fortlaufshemmung, zwei Lesarten), OGH RS0117534, RS0034849 als Analogie | `lesarten_unterscheiden_fortlauf`, `lesarten_geordnet`, `anfangshemmung_ende`, `fortlaufshemmung_ende`

namespace AustrianLawLean.AStG.Verjaehrungshemmung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Ende aus_frueh aus_spaet rechtzeitig_ja_wenn_le_frueh)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ABGB.VerjaehrungHemmung (Hemmung hemmungsEnde)

/-! ## Hemmt die Beschwerde? -/

/-- Was gilt, wenn das Verfahren nach dem Einbringen nicht gehörig fortgesetzt wird (§ 18 AStG, nicht entschieden). -/
inductive Lesart where
  /-- Einbringen und gehörige Fortsetzung sind zusammen Voraussetzung: Fehlt die Fortsetzung, gab es nie eine Hemmung. -/
  | kumulativ
  /-- Die Hemmung tritt mit dem Einlangen ein und endet, wenn das Verfahren nicht mehr gehörig fortgesetzt wird. -/
  | abEinbringen
  deriving DecidableEq, Repr

/-- **§ 18 AStG** nach einer Lesart: Hat die Beschwerde die Verjährung (wenigstens eine Zeit lang) gehemmt? -/
def hemmungNach (l : Lesart) (beschwerdeEingebracht zustaendigeStelle : Bool) (gehoerigeFortsetzung : Wertung) : Wertung :=
  if beschwerdeEingebracht && zustaendigeStelle then
    match l with
    | .kumulativ => gehoerigeFortsetzung
    | .abEinbringen => .ja
  else .nein

/-- **§ 18 AStG:** Hat die Beschwerde die Verjährung (wenigstens eine Zeit lang) gehemmt? Beide Lesarten gerechnet: Stimmen sie überein, steht
    die Antwort fest, sonst ist sie offen. Ohne Beschwerde oder bei unzuständiger Stelle `nein`. -/
def hemmung (beschwerdeEingebracht zustaendigeStelle : Bool) (gehoerigeFortsetzung : Wertung) : Wertung :=
  let streng := hemmungNach .kumulativ beschwerdeEingebracht zustaendigeStelle gehoerigeFortsetzung
  let weit := hemmungNach .abEinbringen beschwerdeEingebracht zustaendigeStelle gehoerigeFortsetzung
  if streng = weit then streng else .offen

/-- **Satz (wann die Hemmung feststeht):** Sie steht fest, wenn eingebracht, zuständig und gehörig fortgesetzt; sie scheidet aus, wenn
    Beschwerde oder Zuständigkeit fehlt; sonst ist sie offen. -/
theorem hemmung_faelle (b z : Bool) (w : Wertung) :
    (hemmung b z w = .ja ↔ b = true ∧ z = true ∧ w = .ja) ∧
    (hemmung b z w = .nein ↔ b = false ∨ z = false) ∧
    (hemmung b z w = .offen ↔ b = true ∧ z = true ∧ w ≠ .ja) := by
  cases b <;> cases z <;> cases w <;> decide

/-- **Satz (Monotonie):** Entscheidet man die Wertung zur gehörigen Fortsetzung, verfeinert sich das Ergebnis. -/
theorem hemmung_monoton (b z : Bool) : Monoton (fun w : Wertung => hemmung b z w) := by
  intro w w' h
  show Wertung.Verfeinert _ _
  rcases h with rfl | rfl
  · cases b <;> cases z <;> cases w' <;> decide
  · exact Wertung.verfeinert_refl _

/-! ## Anfangs- und Fortlaufshemmung -/

/-- Wirkung einer Hemmung auf eine Frist (§ 18 AStG: „Anfang und Fortlauf“). -/
inductive Wirkung where
  /-- Die Frist kann noch nicht beginnen (Anfang). -/
  | anfang
  /-- Die laufende Frist steht still (Fortlauf). -/
  | fortlauf
  /-- Die Hemmung berührt die Frist nicht: Sie endet, bevor die Frist beginnt, oder beginnt, wenn die Frist abgelaufen ist. -/
  | keine
  deriving DecidableEq, Repr

/-- Welche der beiden Wirkungen eine Hemmung vom Tag `von` bis zum Tag `bis` auf eine Frist von `jahre` Jahren ab `beginn` hat. -/
def wirkung (jahre : Nat) (beginn : Datum) (von bis : Tag) : Wirkung :=
  if von ≤ beginn.toTag then (if beginn.toTag < bis then .anfang else .keine)
  else if von ≤ ABGB.Verjaehrung.endeNach jahre beginn then .fortlauf else .keine

/-- Ende der Frist mit einer Hemmung vom Tag `von` bis zum Tag `bis` (beide eingeschlossen; `ABGB.VerjaehrungHemmung.hemmungsEnde`). -/
def endeMitHemmung (jahre : Nat) (beginn : Datum) (von bis : Tag) : Tag :=
  hemmungsEnde jahre beginn [⟨.alternativeStreitbeilegung, von, bis⟩]

/-- **Satz (Anfangshemmung):** Wird der Anfang gehemmt, beginnt die Frist mit dem Ende der Hemmung und läuft dann voll. -/
theorem anfangshemmung_ende (jahre : Nat) (beginn : Datum) (von bis : Tag) (h : wirkung jahre beginn von bis = .anfang) :
    endeMitHemmung jahre beginn von bis = ABGB.Verjaehrung.endeNach jahre (Datum.ofTag bis) := by
  unfold wirkung at h
  by_cases h1 : von ≤ beginn.toTag
  · by_cases h2 : beginn.toTag < bis
    · have h3 : ¬ bis < von := Nat.not_lt.mpr (Nat.le_trans h1 (Nat.le_of_lt h2))
      simp [endeMitHemmung, hemmungsEnde, ABGB.VerjaehrungHemmung.anfang, h1, h2, h3, Datum.toTag_ofTag]
    · simp [h1, h2] at h
  · by_cases h2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn <;> simp [h1, h2] at h

/-- **Satz (Fortlaufshemmung):** Wird der Fortlauf gehemmt, endet die Frist um die gehemmten Tage später. -/
theorem fortlaufshemmung_ende (jahre : Nat) (beginn : Datum) (von bis : Tag) (h : wirkung jahre beginn von bis = .fortlauf) :
    endeMitHemmung jahre beginn von bis = ABGB.Verjaehrung.endeNach jahre beginn + (bis + 1 - von) := by
  unfold wirkung at h
  by_cases h1 : von ≤ beginn.toTag
  · by_cases h2 : beginn.toTag < bis <;> simp [h1, h2] at h
  · by_cases h2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn
    · have h3 : beginn.toTag < von := Nat.lt_of_not_le h1
      simp [endeMitHemmung, hemmungsEnde, ABGB.VerjaehrungHemmung.anfang, h1, h2, h3]
    · simp [h1, h2] at h

/-- **Satz (keine Wirkung):** Sonst bleibt das Ende, wie es ohne Hemmung ist. -/
theorem keine_wirkung_ende (jahre : Nat) (beginn : Datum) (von bis : Tag) (h : wirkung jahre beginn von bis = .keine) :
    endeMitHemmung jahre beginn von bis = ABGB.Verjaehrung.endeNach jahre beginn := by
  unfold wirkung at h
  by_cases h1 : von ≤ beginn.toTag
  · by_cases h2 : beginn.toTag < bis
    · simp [h1, h2] at h
    · have h3 : ¬ beginn.toTag < von := Nat.not_lt.mpr h1
      simp [endeMitHemmung, hemmungsEnde, ABGB.VerjaehrungHemmung.anfang, h2, h3]
  · by_cases h2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn
    · simp [h1, h2] at h
    · simp [endeMitHemmung, hemmungsEnde, ABGB.VerjaehrungHemmung.anfang, h1, h2]

/-! ## Das Ende der Verjährungsfrist -/

/-- Ein Schlichtungsverfahren, soweit § 18 AStG daran anknüpft. -/
structure Schlichtung where
  /-- Tag, an dem die Beschwerde bei der Stelle einlangt (§ 12 Abs 1), auch wenn sie noch unvollständig ist. -/
  einlangen : Datum
  /-- Tag der Mitteilung des Ergebnisses (§ 17 Abs 2): Ende des Verfahrens. -/
  beendet : Datum
  /-- Die Stelle ist zuständig (§ 18: „vor einer zuständigen AS-Stelle“). -/
  zustaendigeStelle : Bool
  /-- Letzter Tag, bis zu dem das Verfahren jedenfalls gehörig fortgesetzt wurde. Zählt nur, wenn die gehörige Fortsetzung verneint ist. -/
  gehoerigBis : Datum
  /-- Wurde das Verfahren bis zum Ende gehörig fortgesetzt? (§ 18, Wertung.) -/
  gehoerigeFortsetzung : Wertung := .offen

/-- Letzter gehemmter Tag, wenn das Verfahren nicht bis zum Ende gehörig fortgesetzt wurde (Lesart ab Einbringen). -/
def Schlichtung.letzterGehemmterTag (s : Schlichtung) : Tag := min s.gehoerigBis.toTag s.beendet.toTag

/-- Ende der Verjährungsfrist nach einer Lesart, wenn entschieden ist, ob das Verfahren gehörig fortgesetzt wurde (`gehoerig`). -/
def endeNachLesart (l : Lesart) (gehoerig : Bool) (jahre : Nat) (beginn : Datum) (s : Schlichtung) : Tag :=
  if s.zustaendigeStelle = false then ABGB.Verjaehrung.endeNach jahre beginn
  else if gehoerig then endeMitHemmung jahre beginn s.einlangen.toTag s.beendet.toTag
  else match l with
    | .kumulativ => ABGB.Verjaehrung.endeNach jahre beginn
    | .abEinbringen => endeMitHemmung jahre beginn s.einlangen.toTag s.letzterGehemmterTag

/-- **§ 18 AStG:** Das Ende einer Verjährungsfrist von `jahre` Jahren ab `beginn`. Bei gehöriger Fortsetzung steht es fest; ist sie verneint,
    liegt es zwischen den beiden Lesarten; ist sie offen, zwischen dem Ende ohne jede Hemmung und dem bei voller Hemmung. -/
def verjaehrungsende (jahre : Nat) (beginn : Datum) (s : Schlichtung) : Ende :=
  match s.gehoerigeFortsetzung with
  | .ja => .am (endeNachLesart .kumulativ true jahre beginn s)
  | .nein => Ende.aus (endeNachLesart .kumulativ false jahre beginn s) (endeNachLesart .abEinbringen false jahre beginn s)
  | .offen => Ende.aus (endeNachLesart .kumulativ false jahre beginn s) (endeNachLesart .kumulativ true jahre beginn s)

/-- Ist eine Klage am `tag` noch vor Ablauf der Verjährungsfrist erhoben? -/
def nichtVerjaehrt (jahre : Nat) (beginn : Datum) (s : Schlichtung) (tag : Datum) : Wertung :=
  (verjaehrungsende jahre beginn s).rechtzeitig tag.toTag

/-- **Satz:** Wurde das Verfahren gehörig fortgesetzt, gehen beide Lesarten gleich aus. -/
theorem lesarten_gleich_bei_gehoeriger_fortsetzung (jahre : Nat) (beginn : Datum) (s : Schlichtung) :
    endeNachLesart .kumulativ true jahre beginn s = endeNachLesart .abEinbringen true jahre beginn s := rfl

/-- **Satz (feststehend schlägt offen):** Bei einer unzuständigen Stelle hemmt § 18 nicht, gleich wie es um die Fortsetzung steht. -/
theorem unzustaendig_keine_hemmung (jahre : Nat) (beginn : Datum) (s : Schlichtung) (h : s.zustaendigeStelle = false) :
    verjaehrungsende jahre beginn s = .am (ABGB.Verjaehrung.endeNach jahre beginn) := by
  unfold verjaehrungsende
  cases s.gehoerigeFortsetzung <;> simp [endeNachLesart, h, Ende.aus]

/-- **Satz (wann die Lesarten auseinandergehen):** Wurde das Verfahren nicht gehörig fortgesetzt und langte die Beschwerde bei der zuständigen
    Stelle in der laufenden Frist ein, endet die Frist nach der Lesart ab Einbringen um genau die Tage vom Einlangen bis zum letzten gehemmten
    Tag später als nach der strengen Lesart, also mindestens um einen Tag. -/
theorem lesarten_unterscheiden_fortlauf (jahre : Nat) (beginn : Datum) (s : Schlichtung) (hz : s.zustaendigeStelle = true)
    (hb : beginn.toTag < s.einlangen.toTag) (he : s.einlangen.toTag ≤ ABGB.Verjaehrung.endeNach jahre beginn)
    (hg : s.einlangen.toTag ≤ s.letzterGehemmterTag) :
    endeNachLesart .abEinbringen false jahre beginn s =
      endeNachLesart .kumulativ false jahre beginn s + (s.letzterGehemmterTag + 1 - s.einlangen.toTag) ∧
    endeNachLesart .kumulativ false jahre beginn s < endeNachLesart .abEinbringen false jahre beginn s := by
  have hw : wirkung jahre beginn s.einlangen.toTag s.letzterGehemmterTag = .fortlauf := by
    simp [wirkung, Nat.not_le.mpr hb, he]
  have h := fortlaufshemmung_ende jahre beginn _ _ hw
  simp only [endeNachLesart, hz, h]
  constructor
  · rfl
  · exact Nat.lt_add_of_pos_right (Nat.sub_pos_of_lt (Nat.lt_succ_of_le hg))

/-- Hilfssatz: Wer später beginnt, dessen Jahresfrist endet nicht früher. -/
theorem endeNach_mono (jahre : Nat) (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (ha0 : 2000 ≤ a.jahr)
    (hb0 : 2000 ≤ b.jahr) (h : a.toTag ≤ b.toTag) :
    ABGB.Verjaehrung.endeNach jahre a ≤ ABGB.Verjaehrung.endeNach jahre b := by
  rcases Nat.eq_or_lt_of_le h with heq | hlt
  · rw [Datum.toTag_inj a b ha hb ha0 hb0 heq]; exact Nat.le_refl _
  · have hl := (Datum.lt_iff_schluessel a b ha hb).1 (Datum.lt_of_toTag_lt a b ha hb hb0 hlt)
    exact Datum.plusMonate_mono a b (12 * jahre) ha hb ha0 ((Datum.le_iff_schluessel a b ha hb).2 (Nat.le_of_lt hl))

/-- Hilfssatz: Eine Hemmung verkürzt die Frist nie. -/
theorem endeMitHemmung_nie_frueher (jahre : Nat) (beginn : Datum) (von bis : Tag) (hg : beginn.gueltig = true) (h0 : 2000 ≤ beginn.jahr) :
    ABGB.Verjaehrung.endeNach jahre beginn ≤ endeMitHemmung jahre beginn von bis := by
  cases hw : wirkung jahre beginn von bis
  · rw [anfangshemmung_ende _ _ _ _ hw]
    obtain ⟨h1, h2, h3⟩ := Datum.ofTag_spec bis
    refine endeNach_mono jahre _ _ hg h1 h0 h2 ?_
    rw [h3]
    unfold wirkung at hw
    by_cases a1 : von ≤ beginn.toTag
    · by_cases a2 : beginn.toTag < bis
      · exact Nat.le_of_lt a2
      · simp [a1, a2] at hw
    · by_cases a2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn <;> simp [a1, a2] at hw
  · rw [fortlaufshemmung_ende _ _ _ _ hw]; exact Nat.le_add_right _ _
  · rw [keine_wirkung_ende _ _ _ _ hw]; exact Nat.le_refl _

/-- Hilfssatz: Dauert die Hemmung länger, endet die Frist nicht früher. -/
theorem endeMitHemmung_mono (jahre : Nat) (beginn : Datum) (von bis bis' : Tag) (hg : beginn.gueltig = true) (h0 : 2000 ≤ beginn.jahr)
    (h : bis ≤ bis') : endeMitHemmung jahre beginn von bis ≤ endeMitHemmung jahre beginn von bis' := by
  cases hw : wirkung jahre beginn von bis
  · have hw' : wirkung jahre beginn von bis' = .anfang := by
      unfold wirkung at hw ⊢
      by_cases a1 : von ≤ beginn.toTag
      · by_cases a2 : beginn.toTag < bis
        · simp [a1, Nat.lt_of_lt_of_le a2 h]
        · simp [a1, a2] at hw
      · by_cases a2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn <;> simp [a1, a2] at hw
    rw [anfangshemmung_ende _ _ _ _ hw, anfangshemmung_ende _ _ _ _ hw']
    obtain ⟨h1, h2, h3⟩ := Datum.ofTag_spec bis
    obtain ⟨h1', h2', h3'⟩ := Datum.ofTag_spec bis'
    exact endeNach_mono jahre _ _ h1 h1' h2 h2' (by rw [h3, h3']; exact h)
  · have hw' : wirkung jahre beginn von bis' = .fortlauf := by
      unfold wirkung at hw ⊢
      by_cases a1 : von ≤ beginn.toTag
      · by_cases a2 : beginn.toTag < bis <;> simp [a1, a2] at hw
      · by_cases a2 : von ≤ ABGB.Verjaehrung.endeNach jahre beginn
        · simp [a1, a2]
        · simp [a1, a2] at hw
    rw [fortlaufshemmung_ende _ _ _ _ hw, fortlaufshemmung_ende _ _ _ _ hw']
    exact Nat.add_le_add_left (Nat.sub_le_sub_right (Nat.add_le_add_right h 1) _) _
  · rw [keine_wirkung_ende _ _ _ _ hw]
    exact endeMitHemmung_nie_frueher jahre beginn von bis' hg h0

/-- **Satz (Reihenfolge):** Für jede Frist (Beginn ab 2000) endet die Verjährung ohne gehörige Fortsetzung nach der strengen Lesart nie später
    als nach der Lesart ab Einbringen, und nach dieser nie später als bei gehöriger Fortsetzung. -/
theorem lesarten_geordnet (jahre : Nat) (beginn : Datum) (s : Schlichtung) (hg : beginn.gueltig = true) (h0 : 2000 ≤ beginn.jahr) :
    endeNachLesart .kumulativ false jahre beginn s ≤ endeNachLesart .abEinbringen false jahre beginn s ∧
    endeNachLesart .abEinbringen false jahre beginn s ≤ endeNachLesart .kumulativ true jahre beginn s := by
  cases hz : s.zustaendigeStelle
  · simp [endeNachLesart, hz]
  · simp only [endeNachLesart, hz]
    exact ⟨endeMitHemmung_nie_frueher jahre beginn _ _ hg h0, endeMitHemmung_mono jahre beginn _ _ _ hg h0 (Nat.min_le_right _ _)⟩

/-- Hilfssatz: Die Antwort „rechtzeitig“ zu zwei möglichen Enden. -/
theorem rechtzeitig_aus (a b tag : Tag) (h : a ≤ b) :
    (Ende.aus a b).rechtzeitig tag = if tag ≤ a then .ja else if b < tag then .nein else .offen := by
  unfold Ende.aus
  by_cases hab : a = b
  · subst hab
    by_cases h1 : tag ≤ a
    · simp [Ende.rechtzeitig, Wertung.ofBool, h1]
    · simp [Ende.rechtzeitig, Wertung.ofBool, h1, Nat.lt_of_not_le h1]
  · simp [hab, Ende.rechtzeitig]

/-- **Satz (Monotonie):** Entscheidet man, ob das Verfahren gehörig fortgesetzt wurde, verfeinert sich die Antwort, ob die Klage rechtzeitig ist. -/
theorem nicht_verjaehrt_monoton (jahre : Nat) (beginn : Datum) (s : Schlichtung) (tag : Datum) (hg : beginn.gueltig = true)
    (h0 : 2000 ≤ beginn.jahr) : Monoton (fun w : Wertung => nichtVerjaehrt jahre beginn { s with gehoerigeFortsetzung := w } tag) := by
  intro w w' h
  show Wertung.Verfeinert _ _
  rcases h with rfl | rfl
  · obtain ⟨h1, h2⟩ := lesarten_geordnet jahre beginn s hg h0
    have e : ∀ l g v, endeNachLesart l g jahre beginn { s with gehoerigeFortsetzung := v } = endeNachLesart l g jahre beginn s :=
      fun _ _ _ => rfl
    cases w'
    · simp only [nichtVerjaehrt, verjaehrungsende, e]
      rw [rechtzeitig_aus _ _ _ (Nat.le_trans h1 h2)]
      by_cases c1 : tag.toTag ≤ endeNachLesart .kumulativ false jahre beginn s
      · have c2 : tag.toTag ≤ endeNachLesart .kumulativ true jahre beginn s := Nat.le_trans c1 (Nat.le_trans h1 h2)
        simp [c1, c2, Ende.rechtzeitig, Wertung.ofBool, Wertung.Verfeinert]
      · by_cases c2 : endeNachLesart .kumulativ true jahre beginn s < tag.toTag
        · simp [c1, c2, Nat.not_le.mpr c2, Ende.rechtzeitig, Wertung.ofBool, Wertung.Verfeinert]
        · simp [c1, c2, Wertung.Verfeinert]
    · simp only [nichtVerjaehrt, verjaehrungsende, e]
      rw [rechtzeitig_aus _ _ _ (Nat.le_trans h1 h2), rechtzeitig_aus _ _ _ h1]
      by_cases c1 : tag.toTag ≤ endeNachLesart .kumulativ false jahre beginn s
      · simp [c1, Wertung.Verfeinert]
      · by_cases c2 : endeNachLesart .kumulativ true jahre beginn s < tag.toTag
        · simp [c1, c2, Nat.lt_of_le_of_lt h2 c2, Wertung.Verfeinert]
        · simp [c1, c2, Wertung.Verfeinert]
    · exact Wertung.verfeinert_refl _
  · exact Wertung.verfeinert_refl _

/-! ## Beispiele -/

/-- Hemmung: alle Ausgänge. `nein` ohne Beschwerde oder bei unzuständiger Stelle, `ja` bei gehöriger Fortsetzung, `offen`, wenn die Fortsetzung
    offen oder verneint ist (verneint: die strenge Lesart sagt `nein`, die andere `ja`). -/
theorem hemmung_beispiele :
    hemmung true true .ja = .ja ∧ hemmung true true .offen = .offen ∧ hemmung true true .nein = .offen ∧
    hemmungNach .kumulativ true true .nein = .nein ∧ hemmungNach .abEinbringen true true .nein = .ja ∧
    hemmung false true .ja = .nein ∧ hemmung true false .offen = .nein := by decide

/-- Beschwerde eingelangt am 1. Februar 2027, Ergebnis mitgeteilt am 4. Mai 2027, zuständige Stelle; der Verbraucher hat nach dem 28. Februar
    nichts mehr beigetragen (ob das schadet, ist offen). -/
def beispielSchlichtung : Schlichtung :=
  { einlangen := ⟨2027, 2, 1⟩, beendet := ⟨2027, 5, 4⟩, zustaendigeStelle := true, gehoerigBis := ⟨2027, 2, 28⟩ }

/-- **Fortlaufshemmung:** Eine Frist von drei Jahren ab 1. März 2024 endet ohne Hemmung am 1. März 2027. Die Beschwerde langt in der laufenden
    Frist ein. Gehörig fortgesetzt: 93 gehemmte Tage, Ende am 2. Juni 2027. Nicht gehörig fortgesetzt: nach der strengen Lesart 1. März, nach der
    anderen 28 Tage später, 29. März 2027. Offen: zwischen 1. März und 2. Juni. -/
theorem hemmung_fortlauf_beispiele :
    wirkung 3 ⟨2024, 3, 1⟩ (tagNr 2027 2 1) (tagNr 2027 5 4) = .fortlauf ∧
    verjaehrungsende 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .ja } = .am (tagNr 2027 6 2) ∧
    verjaehrungsende 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein } = .offen (tagNr 2027 3 1) (tagNr 2027 3 29) ∧
    verjaehrungsende 3 ⟨2024, 3, 1⟩ beispielSchlichtung = .offen (tagNr 2027 3 1) (tagNr 2027 6 2) ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein } ⟨2027, 3, 1⟩ = .ja ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein } ⟨2027, 3, 29⟩ = .offen ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein } ⟨2027, 3, 30⟩ = .nein ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ beispielSchlichtung ⟨2027, 3, 30⟩ = .offen ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .ja } ⟨2027, 6, 2⟩ = .ja ∧
    nichtVerjaehrt 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .ja } ⟨2027, 6, 3⟩ = .nein := by decide +kernel

/-- **Anfangshemmung:** Würde die Frist am 15. März 2027 zu laufen beginnen (während des Verfahrens), beginnt sie bei gehöriger Fortsetzung erst
    am 4. Mai 2027 und endet am 4. Mai 2030. Endete die gehörige Fortsetzung schon am 28. Februar, also vor dem Fristbeginn, gehen beide Lesarten
    gleich aus (15. März 2030); endete sie am 31. März, gehen sie auseinander (15. oder 31. März 2030). -/
theorem hemmung_anfang_beispiele :
    wirkung 3 ⟨2027, 3, 15⟩ (tagNr 2027 2 1) (tagNr 2027 5 4) = .anfang ∧
    verjaehrungsende 3 ⟨2027, 3, 15⟩ { beispielSchlichtung with gehoerigeFortsetzung := .ja } = .am (tagNr 2030 5 4) ∧
    verjaehrungsende 3 ⟨2027, 3, 15⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein } = .am (tagNr 2030 3 15) ∧
    verjaehrungsende 3 ⟨2027, 3, 15⟩ { beispielSchlichtung with gehoerigeFortsetzung := .nein, gehoerigBis := ⟨2027, 3, 31⟩ } =
      .offen (tagNr 2030 3 15) (tagNr 2030 3 31) := by decide +kernel

/-- **Keine Wirkung:** Langt die Beschwerde erst nach dem Ende der Frist ein (Beginn 31. Jänner 2024, Ende 31. Jänner 2027, Beschwerde am 1. Februar
    2027), bleibt es beim Ende; am letzten Tag (Beginn 1. Februar 2024) hemmt sie noch. Bei unzuständiger Stelle nie. Wurde das Verfahren länger
    gehörig betrieben, als es dauerte, zählt nur die Zeit bis zur Mitteilung. -/
theorem hemmung_grenzen :
    wirkung 3 ⟨2024, 1, 31⟩ (tagNr 2027 2 1) (tagNr 2027 5 4) = .keine ∧
    verjaehrungsende 3 ⟨2024, 1, 31⟩ beispielSchlichtung = .am (tagNr 2027 1 31) ∧
    wirkung 3 ⟨2024, 2, 1⟩ (tagNr 2027 2 1) (tagNr 2027 5 4) = .fortlauf ∧
    verjaehrungsende 3 ⟨2024, 2, 1⟩ { beispielSchlichtung with gehoerigeFortsetzung := .ja } = .am (tagNr 2027 5 5) ∧
    verjaehrungsende 3 ⟨2024, 3, 1⟩ { beispielSchlichtung with zustaendigeStelle := false } = .am (tagNr 2027 3 1) ∧
    wirkung 3 ⟨2027, 2, 1⟩ (tagNr 2027 2 1) (tagNr 2027 5 4) = .anfang ∧
    wirkung 3 ⟨2027, 5, 4⟩ (tagNr 2027 2 1) (tagNr 2027 5 4) = .keine ∧
    { beispielSchlichtung with gehoerigBis := ⟨2028, 1, 1⟩ }.letzterGehemmterTag = tagNr 2027 5 4 := by decide +kernel

/-- Nicht-Leerheit zu `lesarten_unterscheiden_fortlauf` und `lesarten_geordnet` an der Frist ab 1. März 2024. -/
example : endeNachLesart .kumulativ false 3 ⟨2024, 3, 1⟩ beispielSchlichtung < endeNachLesart .abEinbringen false 3 ⟨2024, 3, 1⟩ beispielSchlichtung ∧
    endeNachLesart .abEinbringen false 3 ⟨2024, 3, 1⟩ beispielSchlichtung ≤ endeNachLesart .kumulativ true 3 ⟨2024, 3, 1⟩ beispielSchlichtung :=
  ⟨(lesarten_unterscheiden_fortlauf 3 ⟨2024, 3, 1⟩ beispielSchlichtung rfl (by decide +kernel) (by decide +kernel) (by decide +kernel)).2,
   (lesarten_geordnet 3 ⟨2024, 3, 1⟩ beispielSchlichtung (by decide) (by decide)).2⟩

end AustrianLawLean.AStG.Verjaehrungshemmung
