import AustrianLawLean.Grundlagen.Wertung

/-!
# Leistung zu unerlaubtem Zweck, verbotenes Spiel (§ 1174 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), § 1174 (`NOR12018916`, „4. Leistung zu unerlaubtem Zweck“).

Zitat:
* **§ 1174 ABGB:** „(1) Was jemand wissentlich zur Bewirkung einer unmöglichen oder unerlaubten Handlung gegeben hat, kann er nicht wieder zurückfordern. Inwiefern es der Fiskus einzuziehen berechtigt sei, bestimmen die politischen Verordnungen. Ist aber etwas zu Verhinderung einer unerlaubten Handlung demjenigen der diese Handlung begehen wollte, gegeben worden, so findet die Zurückforderung statt. (2) Ein zum Zweck eines verbotenen Spieles gegebenes Darlehen kann nicht zurückgefordert werden.“

Quelle des Zitats: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, `ris.py judikatur "ABGB §1174" --text --anzahl 10`: 44 Treffer, die ersten zehn gelesen; nicht gelesen sind die übrigen 34 und VwGH, VfGH.
* **OGH RS0022095** (`ECLI:AT:OGH0002:1923:RS0022095`): »Die Bestimmung des § 1174 ABGB findet nur auf solche Verträge Anwendung, bei denen für die Erfüllung einer unerlaubten Handlung ein Entgelt gegeben wurde.«
* **OGH RS0025591** (`ECLI:AT:OGH0002:1950:RS0025591`): »Nach § 1174 ABGB kann nur eine solche Leistung nicht zurückverlangt werden, die zur Begehung einer unerlaubten Handlung gegeben wurde, nicht aber auch eine solche Leistung, die in Erfüllung eines nichtigen Vertrages erbracht wurde.«
* **OGH RS0025607** (`ECLI:AT:OGH0002:1937:RS0025607`, zugleich § 1432): »Der bezahlte Verlust im verbotenen Spiel kann nicht zurückgefordert werden.« **RS0134152** (`ECLI:AT:OGH0002:2022:RS0134152`): »Verbotene Spiele erzeugen nicht einmal eine Naturalobligation.«
* **OGH RS0038378** (`ECLI:AT:OGH0002:1981:RS0038378`, § 1174 Abs 2, zugleich GSpG § 1, StGB § 168): »Zivilrechtlich verbotene Spiele im Sinne des § 1174 Abs 2 ABGB sind jene Spiele, die den in § 168 StGB und § 1 Abs 1 GSpG angeführten Charakter haben.« Und **OGH RS0102178** (`ECLI:AT:OGH0002:1996:RS0102178`):
  »Die zivilrechtliche Unerlaubtheit eines Spiels kann nicht allein daran gemessen werden, ob die Beteiligung einen speziellen Straftatbestand erfüllt.« (Gesamtschau; dort Pyramidenspiel, ebenso RS0102179.)
* **OGH RS0022014** (`ECLI:AT:OGH0002:1990:RS0022014`): Das Kondiktionsverbot des Abs 1 betrifft Fälle, in denen ohne Verbot nach allgemeinen Grundsätzen eine Kondiktion gegeben wäre; es beruht auf der Erwägung, dass die Zulässigkeit der Kondiktion einen Anreiz bilden könnte, die unerlaubte Gegenleistung zu erbringen.
  Nicht modelliert (Zweck der Vorschrift).
* Gelesen, nicht modelliert: **RS0016325** (`ECLI:AT:OGH0002:1983:RS0016325`: bei bereicherungsrechtlicher Rückabwicklung ist auf den Zweck der verletzten Norm Bedacht zu nehmen), **RS0016866** (`ECLI:AT:OGH0002:1951:RS0016866`: niedrigeres Entgelt in der Urkunde zur Irreführung der Steuerbehörde macht das Geschäft nicht ungültig und berechtigt nicht zur Rückforderung).

## Spannungen

### Der Wortlaut schließt die Rückforderung bei jeder wissentlichen Leistung zur Bewirkung einer unerlaubten Handlung aus, die Rechtsprechung nur bei Entgelt für die Erfüllung und nicht bei Leistung in Erfüllung eines nichtigen Vertrags
**Art:** Einschränkung

**Wortlaut:** § 1174 Abs 1 Satz 1 „Was jemand wissentlich zur Bewirkung einer unmöglichen oder unerlaubten Handlung gegeben hat, kann er nicht wieder zurückfordern.“ (`NOR12018916`)

**Rechtsprechung:** OGH RS0022095 (5Ob606/82 u. a., zuletzt 3Ob244/09t, 28. 4. 2010): »Die Bestimmung des § 1174 ABGB findet nur auf solche Verträge Anwendung, bei denen für die Erfüllung einer unerlaubten Handlung ein Entgelt gegeben wurde.« OGH RS0025591 (3Ob123/50, 3Ob244/09t): »[…] nicht aber auch eine solche Leistung,
die in Erfüllung eines nichtigen Vertrages erbracht wurde.«

**Modell:** `rueckforderungsverbot .wortlaut` prüft Wissentlichkeit und Zweck der Bewirkung; `rueckforderungsverbot .mitRechtsprechung` verlangt zusätzlich Entgelt für die Erfüllung und dass die Leistung nicht in Erfüllung eines nichtigen Vertrags erbracht wurde.
`wortlaut_ja_rechtsprechung_nein` zeigt den Unterschied am Fall ohne Entgelt; `rechtsprechung_ja_dann_wortlaut_ja` zeigt, dass die Rechtsprechung nur einschränkt. Die Entscheidungen zu RS0022095 und RS0025591 sind nicht im Volltext gelesen; das Modell folgt den Rechtssätzen.

## Befunde

* **§ 1174 Abs 1 Satz 1 und 3: Wissentliche Leistung zur Bewirkung einer unmöglichen oder unerlaubten Handlung ist nicht rückforderbar; Leistung zur Verhinderung an den Täter ist rückforderbar (`ohne_wissen_kein_verbot`, `verhinderung_rueckforderung_angeordnet`, `verhinderung_kein_verbot`, `sonstiger_zweck_kein_verbot`, `bewirkung_wortlaut_ja`).**
* **§ 1174 Abs 1 mit Rechtsprechung: Entgelt für die Erfüllung und keine Leistung in Erfüllung eines nichtigen Vertrags (`wortlaut_ja_rechtsprechung_nein`, `rechtsprechung_ja_dann_wortlaut_ja`).**
* **§ 1174 Abs 2: Darlehen zum Zweck eines verbotenen Spiels und bezahlter Verlust daraus sind nicht rückforderbar; verboten ist, was den Charakter des § 168 StGB und § 1 Abs 1 GSpG hat (`darlehen_verbotenes_spiel`, `verlust_verbotenes_spiel`, `spiel_verboten_gdw`, `spiel_sonstige_leistung_offen`).**

**Annahmen:** (1) Wissentlichkeit ist eine Tatsache; ob die Handlung unmöglich oder unerlaubt ist und ob die Leistung dem Entgelt für ihre Erfüllung diente, sind Wertungen (`ja`, `nein`, `offen`). (2) Ob Gewinn und Verlust vorwiegend vom Zufall abhängen, ist eine Wertung der Gesamtschau (RS0102178).
(3) „Rückforderungsverbot nein“ heißt nur: § 1174 Abs 1 Satz 1 schließt die Rückforderung nicht aus; ob sie nach den allgemeinen Regeln besteht, ist nicht modelliert.

## Nicht modelliert

* **Wortlautfragen ohne Rechtssatz zum heutigen Text:**
  * Abs 1 Satz 3 sagt, dass bei Leistung zur Verhinderung die „Zurückforderung statt“ findet; ob der Anspruch auf Rückforderung nach den allgemeinen Regeln (Bereicherung, § 1431) besteht oder durch Satz 3 begründet wird, folgt nicht aus dem Wortlaut. Das Modell ordnet die Rückforderung als angeordnet an und rechnet nichts weiter.
  * Abs 2 sagt nicht, ob auch ein Darlehen, das erst nach dem Spiel zur Bezahlung des Spielverlustes gegeben wird, erfasst ist; die Rechtsprechung (RS0025607) behandelt den bezahlten Verlust, das Modell führt beide Fälle, ohne weitere Fälle zu entscheiden.
* Abs 1 Satz 2 (Einziehung durch den Fiskus nach den politischen Verordnungen; zitiert, nicht modelliert), die Zweckbetrachtung bei der Rückabwicklung nichtiger Geschäfte (RS0016325), die Kondiktionssperre als Anreizgedanke (RS0022014), Steuerhinterziehung (RS0016866) und die Strafbarkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1174 ABGB, OGH RS0022095, RS0025591, RS0025607, RS0038378 | `wortlaut_ja_rechtsprechung_nein`, `rechtsprechung_ja_dann_wortlaut_ja`, `verhinderung_rueckforderung_angeordnet`, `darlehen_verbotenes_spiel`, `spiel_verboten_gdw`

namespace AustrianLawLean.ABGB.UnerlaubterZweck

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Lesarten des Verbots der Rückforderung nach Abs 1 Satz 1: Wortlaut allein oder mit den Rechtssätzen RS0022095 und RS0025591. -/
inductive Lesart where
  /-- Nur der Wortlaut des § 1174 Abs 1 Satz 1. -/
  | wortlaut
  /-- Wortlaut mit Rechtsprechung. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Zweck der Leistung (§ 1174 Abs 1). -/
inductive Zweck where
  /-- Zur Bewirkung einer unmöglichen oder unerlaubten Handlung (Satz 1). -/
  | bewirkung
  /-- Zur Verhinderung einer unerlaubten Handlung an den, der sie begehen wollte (Satz 3). -/
  | verhinderung
  /-- Ein anderer Zweck. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 1174 Abs 1: Verbot der Rückforderung. `wissentlich`: Der Leistende wusste vom Zweck. `handlungUnmoeglichOderUnerlaubt`: Die Handlung ist unmöglich oder unerlaubt. `entgeltFuerErfuellung`: Die Leistung war Entgelt für die Erfüllung der Handlung (RS0022095).
`inErfuellungNichtigenVertrags`: Die Leistung wurde in Erfüllung eines nichtigen Vertrags erbracht (RS0025591). Bei Verhinderung und anderen Zwecken greift das Verbot nicht (`nein`). -/
def rueckforderungsverbot (l : Lesart) (z : Zweck) (wissentlich : Bool) (handlungUnmoeglichOderUnerlaubt entgeltFuerErfuellung : Wertung) (inErfuellungNichtigenVertrags : Bool) : Wertung :=
  match z with
  | .verhinderung => .nein
  | .sonstiger => .nein
  | .bewirkung =>
    let wortlaut := (ofBool wissentlich).und handlungUnmoeglichOderUnerlaubt
    match l with
    | .wortlaut => wortlaut
    | .mitRechtsprechung => (wortlaut.und entgeltFuerErfuellung).und (ofBool !inErfuellungNichtigenVertrags)

/-- § 1174 Abs 1 Satz 3: Wird etwas zur Verhinderung einer unerlaubten Handlung dem gegeben, der sie begehen wollte, findet die Zurückforderung statt (vom Gesetz angeordnet). -/
def rueckforderungAngeordnet : Zweck → Bool
  | .verhinderung => true
  | _ => false

/-- **Befund (§ 1174 Abs 1 Satz 1):** Ohne Wissen des Leistenden gilt das Verbot nach dem Wortlaut nicht. -/
theorem ohne_wissen_kein_verbot (h e : Wertung) (n : Bool) : rueckforderungsverbot .wortlaut .bewirkung false h e n = .nein := by
  cases h <;> rfl

/-- **Befund (§ 1174 Abs 1 Satz 1):** Wissentliche Leistung zur Bewirkung einer unerlaubten Handlung ist nach dem Wortlaut nicht rückforderbar. -/
theorem bewirkung_wortlaut_ja (e : Wertung) (n : Bool) : rueckforderungsverbot .wortlaut .bewirkung true .ja e n = .ja := rfl

/-- **Befund (§ 1174 Abs 1):** Bei anderem Zweck greift das Verbot nicht. -/
theorem sonstiger_zweck_kein_verbot (l : Lesart) (w : Bool) (h e : Wertung) (n : Bool) : rueckforderungsverbot l .sonstiger w h e n = .nein := rfl

/-- **Befund (§ 1174 Abs 1 Satz 3):** Bei Leistung zur Verhinderung ist die Zurückforderung angeordnet, sonst nicht. -/
theorem verhinderung_rueckforderung_angeordnet :
    rueckforderungAngeordnet .verhinderung = true ∧ rueckforderungAngeordnet .bewirkung = false ∧ rueckforderungAngeordnet .sonstiger = false := by decide

/-- **Befund (§ 1174 Abs 1 Satz 3):** Bei Leistung zur Verhinderung greift das Verbot in keiner Lesart. -/
theorem verhinderung_kein_verbot (l : Lesart) (w : Bool) (h e : Wertung) (n : Bool) : rueckforderungsverbot l .verhinderung w h e n = .nein := rfl

/-- **Befund (Spannung zu § 1174 Abs 1):** Wissentliche Leistung zur Bewirkung einer unerlaubten Handlung ohne Entgelt für die Erfüllung ist nach dem Wortlaut nicht rückforderbar, nach der Rechtsprechung doch. -/
theorem wortlaut_ja_rechtsprechung_nein :
    rueckforderungsverbot .wortlaut .bewirkung true .ja .nein false = .ja ∧ rueckforderungsverbot .mitRechtsprechung .bewirkung true .ja .nein false = .nein := by decide

/-- **Befund (Spannung zu § 1174 Abs 1):** Die Rechtsprechung schränkt nur ein: Besteht das Verbot nach ihr, besteht es auch nach dem Wortlaut. -/
theorem rechtsprechung_ja_dann_wortlaut_ja (z : Zweck) (w : Bool) (h e : Wertung) (n : Bool)
    (hy : rueckforderungsverbot .mitRechtsprechung z w h e n = .ja) : rueckforderungsverbot .wortlaut z w h e n = .ja := by
  cases z <;> cases w <;> cases h <;> cases e <;> cases n <;> simp_all [rueckforderungsverbot, Wertung.und, ofBool]

/-- **Beispiel (beide Richtungen, Lesart mit Rechtsprechung):** Mit Entgelt und ohne nichtigen Vertrag besteht das Verbot; eine Leistung in Erfüllung eines nichtigen Vertrags ist nicht erfasst. -/
theorem verbot_beispiele :
    rueckforderungsverbot .mitRechtsprechung .bewirkung true .ja .ja false = .ja ∧ rueckforderungsverbot .mitRechtsprechung .bewirkung true .ja .ja true = .nein := by decide

/-- Art der Leistung im Zusammenhang mit einem Spiel (§ 1174 Abs 2). -/
inductive SpielLeistung where
  /-- Ein zum Zweck des Spiels gegebenes Darlehen (Abs 2). -/
  | darlehenFuerSpiel
  /-- Der bezahlte Spielverlust (RS0025607). -/
  | bezahlterVerlust
  /-- Eine andere Leistung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 1174 Abs 2 und RS0038378, RS0102178: Ist das Spiel zivilrechtlich verboten? Wenn Gewinn und Verlust ausschließlich oder vorwiegend vom Zufall abhängen (Gesamtschau, Wertung) oder das Spiel ausdrücklich verboten ist. -/
def spielVerboten (vorwiegendZufall : Wertung) (ausdruecklichVerboten : Bool) : Wertung :=
  vorwiegendZufall.oder (ofBool ausdruecklichVerboten)

/-- § 1174 Abs 2: Darlehen für ein verbotenes Spiel und (RS0025607) der bezahlte Verlust daraus können nicht zurückgefordert werden. Für andere Leistungen sagt die Vorschrift nichts (`offen`). -/
def spielRueckforderungAusgeschlossen (a : SpielLeistung) (verbotenesSpiel : Wertung) : Wertung :=
  match a with
  | .darlehenFuerSpiel => verbotenesSpiel
  | .bezahlterVerlust => verbotenesSpiel
  | .sonstige => .offen

/-- **Befund (§ 1174 Abs 2):** Ein zum Zweck eines verbotenen Spiels gegebenes Darlehen kann nicht zurückgefordert werden; bei nicht verbotenem Spiel greift die Vorschrift nicht. -/
theorem darlehen_verbotenes_spiel :
    spielRueckforderungAusgeschlossen .darlehenFuerSpiel .ja = .ja ∧ spielRueckforderungAusgeschlossen .darlehenFuerSpiel .nein = .nein := by decide

/-- **Befund (§ 1174 Abs 2, RS0025607):** Der bezahlte Verlust im verbotenen Spiel kann nicht zurückgefordert werden. -/
theorem verlust_verbotenes_spiel : spielRueckforderungAusgeschlossen .bezahlterVerlust .ja = .ja := rfl

/-- **Befund (Wortlautfrage zu § 1174 Abs 2):** Für andere Leistungen sagt Abs 2 nichts. -/
theorem spiel_sonstige_leistung_offen (w : Wertung) : spielRueckforderungAusgeschlossen .sonstige w = .offen := rfl

/-- **Befund (RS0038378):** Ein Spiel ist verboten, wenn es ausdrücklich verboten ist oder Gewinn und Verlust vorwiegend vom Zufall abhängen; sonst nicht (Grenze beidseitig). -/
theorem spiel_verboten_gdw :
    spielVerboten .nein true = .ja ∧ spielVerboten .ja false = .ja ∧ spielVerboten .nein false = .nein ∧ spielVerboten .offen false = .offen := by decide

end AustrianLawLean.ABGB.UnerlaubterZweck
