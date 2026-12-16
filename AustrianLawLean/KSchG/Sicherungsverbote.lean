import AustrianLawLean.Grundlagen.Wertung

/-!
# Verbot des Orderwechsels und der Gehaltsabtretung (§§ 11, 12 KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`): § 11 (`NOR12031493`), § 12 (`NOR12031494`).

Zitate:
* **§ 11 Abs 1 KSchG:** „Der Unternehmer darf sich für seine Forderungen an den Verbraucher eine Wechselverbindlichkeit eines Verbrauchers nur einräumen lassen, wenn der Unternehmer Wechselnehmer (Art. 1 Z 6, Art. 75 Z 5 des Wechselgesetzes 1955) ist und der Wechsel die Worte „nicht an Order“ oder einen gleichbedeutenden Vermerk
  enthält. Eine Verletzung dieser Bestimmung läßt die Rechtswirksamkeit des Wechsels unberührt.“
* **§ 11 Abs 2 KSchG:** „Ist dem Abs. 1 nicht entsprochen worden, so hat jeder Verbraucher, der den Wechsel eingelöst hat, an den Unternehmer einen Anspruch auf Zahlung eines Betrages in der Höhe der Rückgriffssumme, soweit nicht der Unternehmer beweist, daß der Verbraucher durch die Übernahme oder Erfüllung der Wechselverbindlichkeit
  von einer auch ohne den Wechsel bestehenden Pflicht zur Zahlung dieses Betrages befreit worden ist.“
* **§ 12 Abs 1 KSchG:** „Eine Lohn- oder Gehaltsforderung des Verbrauchers darf dem Unternehmer nicht zur Sicherung oder Befriedigung seiner noch nicht fälligen Forderungen abgetreten werden.“
* **§ 12 Abs 2 KSchG:** „Hat der Dienstgeber dem Unternehmer oder einem Dritten auf Grund einer entgegen dem Abs. 1 abgetretenen Lohn- oder Gehaltsforderung Beträge mit der Wirkung gezahlt, daß er von der Lohn- oder Gehaltsforderung des Verbrauchers befreit worden ist, so hat der Verbraucher an den Unternehmer einen Anspruch auf Ersatz dieses Betrages,
  soweit nicht der Unternehmer beweist, daß der Verbraucher durch die Abtretung oder die Bezahlung der Lohn- oder Gehaltsforderung von einer Schuld befreit worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "KSchG §11"` (Justiz, 3 Treffer) und `ris.py judikatur "KSchG §12"` (Justiz, 4 Treffer); alle sieben Rechtssätze gelesen.
* **§ 11, OGH RS0115302** (`ECLI:AT:OGH0002:2001:RS0115302`, 8 Ob 255/00h, 26. 4. 2001): »Die gegen § 11 Abs 1 KSchG verstoßende Ausstellung eines Wechsels macht diesen weder nichtig, noch vernichtbar. Voraussetzung des Regressanspruchs des § 11 Abs. 2 KSchG ist, dass der Verbraucher den Wechsel eingelöst hat.«
* **§ 11, OGH RS0065623** (`ECLI:AT:OGH0002:1982:RS0065623`, 6 Ob 559/82; 5 Ob 665/83): Einwendungen aus dem Grundgeschäft können dem Erwerber eines entgegen § 11 KSchG ohne Rektaklausel in Verkehr gesetzten Wechsels »nur im Rahmen der Bestimmungen des Art 17 WG« entgegengesetzt werden. Das Wechselgesetz ist nicht modelliert.
* **§ 11, OGH RS0016753** (`ECLI:AT:OGH0002:1981:RS0016753`, 6 Ob 647/81; 8 Ob 158/82): Inkassobüros und Anerkenntnis der abgetretenen Forderung. Nur der letzte Satz nennt § 11 KSchG, und zwar im Zusammenhang mit der Wirksamkeit des Anerkenntnisvertrags; der Satz ist für das Modell nicht eindeutig und wird nicht übernommen.
* **§ 12, OGH RS0065627** (`ECLI:AT:OGH0002:1994:RS0065627`, 9 ObA 361/93, 26. 1. 1994): »Ob es sich um eine fällige oder nicht fällige Unternehmerforderung handelt, bestimmt sich nach dem Zeitpunkt des Abtretungsvertrages.«
* **§ 12, OGH RS0108387** (`ECLI:AT:OGH0002:1997:RS0108387`, 4 Ob 215/97i; zuletzt 6 Ob 228/16x, 29. 8. 2017): Das Verbot gelte »freilich dann nicht, wenn Lohnansprüche oder Gehaltsansprüche zwar vor Fälligkeit der Unternehmerforderung, aber bedingt mit Wirkung ab Fälligkeit abgetreten werden; in diesem Fall liegt eine Zession ab Fälligkeit vor.« Eine Verpfändung sei nicht verboten, wenn der Gläubiger die Forderung
  erst nach Fälligkeit des Kredits und Verzug der Schuldnerin einziehen durfte.
* **§ 12, OGH RS0118751** (`ECLI:AT:OGH0002:2004:RS0118751`, 8 Ob 4/04b, 12. 3. 2004): »Das Verbot des § 12 Abs 1 KSchG ist analog auf Verwertungsabreden anzuwenden. Ein Verstoß gegen diese Bestimmung macht allerdings die Abrede oder gar die Verpfändung nicht unwirksam, sondern führt nur zum Rückforderungsrecht und zur Beweislastumkehr des § 12 Abs 2 KSchG.«
* **§ 12, OGH RS0115404** (`ECLI:AT:OGH0002:2001:RS0115404`, 6 Ob 309/00k, 16. 5. 2001): »Bei verbotenen Sicherungsgeschäften hat der Gläubiger zu beweisen, dass der Verbraucher von einer Schuld befreit wurde.«

## Spannungen

### „Noch nicht fälligen Forderungen“ und die bedingte Abtretung ab Fälligkeit
**Art:** Einschränkung

**Wortlaut:** § 12 Abs 1 „Eine Lohn- oder Gehaltsforderung des Verbrauchers darf dem Unternehmer nicht zur Sicherung oder Befriedigung seiner noch nicht fälligen Forderungen abgetreten werden.“ (`NOR12031494`)

**Rechtsprechung:** OGH RS0108387: Das Verbot gelte nicht, wenn Ansprüche »zwar vor Fälligkeit der Unternehmerforderung, aber bedingt mit Wirkung ab Fälligkeit abgetreten werden«, denn dann liege »eine Zession ab Fälligkeit vor«. RS0065627: maßgeblich sei der Zeitpunkt des Abtretungsvertrags.

**Modell:** Der Wortlaut knüpft an die Fälligkeit der Unternehmerforderung an, ohne die Bedingung zu erwähnen; die Rechtsprechung behandelt die bedingte Abtretung ab Fälligkeit als Abtretung einer fälligen Forderung. Das Modell folgt der Rechtsprechung (`bedingteAbtretung`); `bedingte_abtretung_nicht_verboten` zeigt den Unterschied
zur unbedingten Abtretung. Eine Rechtsprechung gegen diese Auslegung wurde nicht gefunden (nur die sieben Rechtssätze oben abgefragt).

## Befunde

* **§ 11 Abs 1: Zulässig ist die Wechselverbindlichkeit nur mit Unternehmer als Wechselnehmer und Rektavermerk (`wechsel_zulaessig_gdw`); in jedem Fall bleibt der Wechsel wirksam (`wechsel_bleibt_wirksam`).**
* **§ 11 Abs 2: Der Anspruch des Verbrauchers gegen den Unternehmer besteht nur bei Verstoß und eingelöstem Wechsel (`kein_anspruch_ohne_verstoss`, `kein_anspruch_ohne_einloesung`), in Höhe der Rückgriffssumme abzüglich des vom Unternehmer bewiesenen Befreiungsbetrags (`anspruch_beispiele`, `beweis_mindert_nur_bis_null`).**
* **§ 12 Abs 1: Verboten ist die Abtretung zur Sicherung oder Befriedigung noch nicht fälliger Forderungen (`verboten_gdw`); die Fälligkeit zählt zum Zeitpunkt des Abtretungsvertrags (`faelligkeit_zum_vertragszeitpunkt`), und die bedingte Abtretung ab Fälligkeit ist nicht verboten (`bedingte_abtretung_nicht_verboten`).**
* **§ 12 Abs 2: Der Ersatzanspruch (gleiche Rechenregel wie nach § 11 Abs 2, `ersatz_wie_wechsel`) besteht nur bei verbotener Abtretung und befreiender Zahlung des Dienstgebers (`kein_ersatz_ohne_verstoss`, `kein_ersatz_ohne_befreiende_zahlung`).**
* **Nicht-Leerheit:** `wechsel_beispiele`, `abtretung_beispiele`.

**Annahmen:** (1) Geldbeträge in Cent als `Nat`. (2) Der vom Unternehmer „bewiesene“ Befreiungsbetrag ist Eingabe (`bewiesenBefreit`); was er nicht beweist, mindert den Anspruch nicht (Beweislast, RS0115404). (3) „hat der Verbraucher an den Unternehmer einen Anspruch“ wird als Anspruch des Verbrauchers
gegen den Unternehmer gelesen. (4) Die Analogie auf Verwertungsabreden (RS0118751) ist über dieselbe Prüfung abgebildet; das Feld `verwertungsabrede` ändert das Ergebnis nicht, es hält nur fest, dass die Abrede gemeint ist.

## Nicht modelliert

* § 11: Wechselgesetz (Wechselnehmer, Rektaklausel im Einzelnen, Einwendungen nach Art 17 WG, RS0065623); wer als „jeder Verbraucher, der den Wechsel eingelöst hat“ in Betracht kommt (mehrere Verpflichtete).
* § 12: Wirksamkeit der Abtretung selbst (der Wortlaut sagt nur „darf nicht“; für die Verwertungsabrede nach RS0118751 bleibt sie wirksam, für die Abtretung selbst wurde nichts gelesen), Verpfändung im Einzelnen (RS0108387), Verzugsvoraussetzungen.
* Das Verhältnis zu anderen Verboten (etwa Lohnpfändungsrecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12 KSchG, OGH RS0115302, RS0108387, RS0065627, RS0118751, RS0115404 | `wechsel_bleibt_wirksam`, `beweis_mindert_nur_bis_null`, `faelligkeit_zum_vertragszeitpunkt`, `bedingte_abtretung_nicht_verboten`, `ersatz_wie_wechsel`

namespace AustrianLawLean.KSchG.Sicherungsverbote

/-! ## Orderwechsel (§ 11 KSchG) -/

/-- Ein Wechsel, den sich der Unternehmer für seine Forderung vom Verbraucher einräumen lässt. -/
structure Wechsel where
  /-- Der Unternehmer ist Wechselnehmer (Art 1 Z 6, Art 75 Z 5 WG). -/
  unternehmerIstWechselnehmer : Bool
  /-- Der Wechsel enthält „nicht an Order“ oder einen gleichbedeutenden Vermerk. -/
  rektavermerk : Bool
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Der Wechsel entspricht der Bestimmung. -/
def Wechsel.entspricht (w : Wechsel) : Bool :=
  w.unternehmerIstWechselnehmer && w.rektavermerk

/-- Befund (§ 11 Abs 1): Der Wechsel entspricht genau dann, wenn beide Voraussetzungen vorliegen. -/
theorem wechsel_zulaessig_gdw (w : Wechsel) : w.entspricht = true ↔ w.unternehmerIstWechselnehmer = true ∧ w.rektavermerk = true := by
  simp [Wechsel.entspricht]

/-- Befund (§ 11 Abs 1 Satz 2, RS0115302): Die Verletzung lässt die Rechtswirksamkeit des Wechsels unberührt: Die Wirksamkeit des Wechsels hängt nicht von der Einhaltung ab. -/
def wechselWirksam (_w : Wechsel) : Bool := true

/-- Befund (§ 11 Abs 1 Satz 2): Der Wechsel bleibt in jedem Fall wirksam, auch bei Verstoß. -/
theorem wechsel_bleibt_wirksam (w : Wechsel) : wechselWirksam w = true := rfl

/-- Anspruch auf Zahlung beziehungsweise Ersatz in Cent: Grundbetrag (Rückgriffssumme beziehungsweise vom Dienstgeber gezahlter Betrag) abzüglich dessen, was der Unternehmer als Befreiung des Verbrauchers von einer Schuld bewiesen hat (§ 11 Abs 2, § 12 Abs 2). -/
def anspruchCent (grundbetrag bewiesenBefreit : Nat) : Nat :=
  grundbetrag - bewiesenBefreit

/-- § 11 Abs 2: Anspruch des Verbrauchers gegen den Unternehmer, wenn der Wechsel dem Abs 1 nicht entspricht und der Verbraucher ihn eingelöst hat (RS0115302), in Höhe der Rückgriffssumme abzüglich des bewiesenen Befreiungsbetrags. Ohne Verstoß oder Einlösung: 0 (kein Anspruch). -/
def wechselAnspruchCent (w : Wechsel) (eingeloest : Bool) (rueckgriffssumme bewiesenBefreit : Nat) : Nat :=
  if w.entspricht = false ∧ eingeloest = true then anspruchCent rueckgriffssumme bewiesenBefreit else 0

/-- Befund (§ 11 Abs 2): Entspricht der Wechsel dem Abs 1, gibt es keinen Anspruch. -/
theorem kein_anspruch_ohne_verstoss (w : Wechsel) (e : Bool) (r b : Nat) (h : w.entspricht = true) : wechselAnspruchCent w e r b = 0 := by
  simp [wechselAnspruchCent, h]

/-- Befund (§ 11 Abs 2, RS0115302): Hat der Verbraucher den Wechsel nicht eingelöst, gibt es keinen Anspruch. -/
theorem kein_anspruch_ohne_einloesung (w : Wechsel) (r b : Nat) : wechselAnspruchCent w false r b = 0 := by
  simp [wechselAnspruchCent]

/-- Befund (§ 11 Abs 2, „soweit nicht“): Der bewiesene Befreiungsbetrag mindert den Anspruch höchstens bis null: Wird mindestens die Rückgriffssumme bewiesen, entfällt er; wird nichts bewiesen, besteht er in voller Höhe. -/
theorem beweis_mindert_nur_bis_null (r b : Nat) : (b ≥ r → anspruchCent r b = 0) ∧ anspruchCent r 0 = r := by
  refine ⟨fun h => ?_, ?_⟩ <;> simp [anspruchCent] <;> omega

/-- Beispiele (Grenzfälle auf beiden Seiten): Ohne Rektavermerk, eingelöst, 1000 Cent, 400 Cent bewiesen: 600. Mit beiden Voraussetzungen: 0. Nicht eingelöst: 0. Vollständig bewiesen: 0. -/
theorem wechsel_beispiele :
    wechselAnspruchCent ⟨true, false⟩ true 1000 400 = 600 ∧ wechselAnspruchCent ⟨true, true⟩ true 1000 0 = 0 ∧
    wechselAnspruchCent ⟨false, true⟩ false 1000 0 = 0 ∧ wechselAnspruchCent ⟨false, false⟩ true 1000 1000 = 0 := by
  decide

/-! ## Gehaltsabtretung (§ 12 KSchG) -/

/-- Eine Abtretung (oder gleichgestellte Verwertungsabrede) einer Lohn- oder Gehaltsforderung des Verbrauchers an den Unternehmer. -/
structure Abtretung where
  /-- Zur Sicherung oder Befriedigung einer Forderung des Unternehmers. -/
  zurSicherungOderBefriedigung : Bool
  /-- Die Unternehmerforderung ist zum Zeitpunkt des Abtretungsvertrags fällig (RS0065627). -/
  faelligBeiAbtretung : Bool
  /-- Die Abtretung gilt nur bedingt mit Wirkung ab Fälligkeit (RS0108387). -/
  bedingteAbtretung : Bool
  /-- Es handelt sich um eine Verwertungsabrede (analoge Anwendung, RS0118751). -/
  verwertungsabrede : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 1 mit der Rechtsprechung: Die Abtretung ist verboten. -/
def Abtretung.verboten (a : Abtretung) : Bool :=
  a.zurSicherungOderBefriedigung && !a.faelligBeiAbtretung && !a.bedingteAbtretung

/-- Befund (§ 12 Abs 1, RS0065627, RS0108387): Verboten ist die Abtretung genau dann, wenn sie der Sicherung oder Befriedigung dient, die Forderung beim Abtretungsvertrag noch nicht fällig und die Abtretung nicht bedingt ab Fälligkeit ist. -/
theorem verboten_gdw (a : Abtretung) :
    a.verboten = true ↔ a.zurSicherungOderBefriedigung = true ∧ a.faelligBeiAbtretung = false ∧ a.bedingteAbtretung = false := by
  simp [Abtretung.verboten, and_assoc]

/-- Befund (RS0065627): Maßgeblich ist die Fälligkeit zum Zeitpunkt des Abtretungsvertrags: Ist die Forderung dann fällig, ist die Abtretung nicht verboten. -/
theorem faelligkeit_zum_vertragszeitpunkt (a : Abtretung) (h : a.faelligBeiAbtretung = true) : a.verboten = false := by
  simp [Abtretung.verboten, h]

/-- Befund (RS0108387): Die bedingte Abtretung ab Fälligkeit ist nicht verboten, die unbedingte Abtretung derselben noch nicht fälligen Forderung schon. -/
theorem bedingte_abtretung_nicht_verboten :
    (Abtretung.verboten ⟨true, false, true, false⟩ = false) ∧ (Abtretung.verboten ⟨true, false, false, false⟩ = true) := by
  decide

/-- § 12 Abs 2: Anspruch des Verbrauchers gegen den Unternehmer in Cent, wenn die Abtretung verboten war und der Dienstgeber mit befreiender Wirkung gezahlt hat: der gezahlte Betrag abzüglich des vom Unternehmer bewiesenen Befreiungsbetrags (RS0115404). Sonst 0 (kein Anspruch). -/
def ersatzCent (a : Abtretung) (befreiendGezahlt : Bool) (gezahlt bewiesenBefreit : Nat) : Nat :=
  if a.verboten = true ∧ befreiendGezahlt = true then anspruchCent gezahlt bewiesenBefreit else 0

/-- Befund (§ 12 Abs 2): Ohne verbotene Abtretung gibt es keinen Ersatzanspruch. -/
theorem kein_ersatz_ohne_verstoss (a : Abtretung) (e : Bool) (g b : Nat) (h : a.verboten = false) : ersatzCent a e g b = 0 := by
  simp [ersatzCent, h]

/-- Befund (§ 12 Abs 2): Ohne befreiende Zahlung des Dienstgebers gibt es keinen Ersatzanspruch. -/
theorem kein_ersatz_ohne_befreiende_zahlung (a : Abtretung) (g b : Nat) : ersatzCent a false g b = 0 := by
  simp [ersatzCent]

/-- Befund: § 12 Abs 2 rechnet wie § 11 Abs 2 (Grundbetrag abzüglich des bewiesenen Befreiungsbetrags). -/
theorem ersatz_wie_wechsel (a : Abtretung) (w : Wechsel) (g b : Nat) (ha : a.verboten = true) (hw : w.entspricht = false) :
    ersatzCent a true g b = wechselAnspruchCent w true g b := by
  simp [ersatzCent, wechselAnspruchCent, ha, hw]

/-- Beispiele (Grenzfälle auf beiden Seiten): Verbotene Abtretung, 500 Cent gezahlt, 500 bewiesen: 0. 499 bewiesen: 1. Nichts bewiesen: 500. Nicht verbotene Abtretung: 0. -/
theorem abtretung_beispiele :
    ersatzCent ⟨true, false, false, false⟩ true 500 500 = 0 ∧ ersatzCent ⟨true, false, false, false⟩ true 500 499 = 1 ∧
    ersatzCent ⟨true, false, false, false⟩ true 500 0 = 500 ∧ ersatzCent ⟨true, true, false, false⟩ true 500 0 = 0 := by
  decide

end AustrianLawLean.KSchG.Sicherungsverbote
