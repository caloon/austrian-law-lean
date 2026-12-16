import AustrianLawLean.Grundlagen.Wertung

/-!
# Glücksverträge: Begriff, Ausschluss der Verkürzung über die Hälfte, Arten (§§ 1267 bis 1269 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Neunundzwanzigstes Hauptstück:
§ 1267 (`NOR12019009`, „Glücksverträge“), § 1268 (`NOR12019010`), § 1269 (`NOR12019011`, „Arten der Glücksverträge“). Die Wette, das Spiel und das Los stehen in `ABGB.WetteSpiel`, der Hoffnungskauf in `ABGB.Hoffnungskauf`, der Erbschaftskauf in `ABGB.Erbschaftskauf`, die Leibrente in `ABGB.Leibrente`; die Verkürzung über die Hälfte selbst (§§ 934, 935) in `ABGB.VerkuerzungUeberHaelfte`.

Zitate:
* **§ 1267 ABGB:** „Ein Vertrag, wodurch die Hoffnung eines noch ungewissen Vortheiles versprochen und angenommen wird, ist ein Glücksvertrag. Er gehört, je nachdem etwas dagegen versprochen wird oder nicht, zu den entgeltlichen oder unentgeldlichen Verträgen.“
* **§ 1268 ABGB:** „Bey Glücksverträgen findet das Rechtmittel wegen Verkürzung über die Hälfte des Werthes nicht Statt.“
* **§ 1269 ABGB:** „Glücksverträge sind: die Wette; das Spiel und das Los; alle über gehoffte Rechte, oder über künftige noch unbestimmte Sachen errichtete Kauf- und andere Verträge; ferner, die Leibrenten; die gesellschaftlichen Versorgungsanstalten; endlich die Versicherungs- und Bodmereyverträge.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1267 (19 Treffer) und § 1268 (11 Treffer): je die ersten zehn gelesen; § 1269 (2 Treffer): beide gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 1267, OGH RS0020414** (`ECLI:AT:OGH0002:1965:RS0020414`, 5 Entscheidungen, zuletzt 2021): »Ein Glücksvertrag liegt vor, wenn Gegenstand des Vertrages die Hoffnung auf einen noch ungewissen Vorteil ist, nicht aber schon dann, wenn mit dem Abschluss eines Vertrages ein Risiko oder eine Chance verbunden ist (hier: Holzabbauvertrag - kein Glücksvertrag).« Das Modell führt es als Wertung `gegenstandIstHoffnung`.
* **§ 1267, OGH RS0022348** (`ECLI:AT:OGH0002:1992:RS0022348`, 4 Entscheidungen, zuletzt 2006): »Wenn nur einer der Vertragspartner spekulieren will, ohne daß dies zum Vertragszweck erhoben wird, liegt kein Glücksvertrag, sondern ein Kaufvertrag oder Kommissionsvertrag über Waren oder Wertpapiere vor.« **RS0106835** (`ECLI:AT:OGH0002:1996:RS0106835`, 9 Entscheidungen, zuletzt 2022): Ein Vertrag auf Lieferung von Waren werde zum Differenzgeschäft, wenn nur die Differenz zwischen Kursen ausgeglichen werden soll; maßgeblich sei der Vertragszweck, und es genüge, wenn die Spekulation eines Vertragspartners Zweck des Geschäfts war, »auch wenn nur ein Vertragspartner spekulierte«. Das Modell bildet nur die Wertung über den Gegenstand ab; ob beide Rechtssätze auf dieselbe Frage dasselbe sagen, ist nicht entschieden.
* **§ 1267, OGH RS0122375** (`ECLI:AT:OGH0002:2007:RS0122375`, 2007): »Ein bei einer Auktion auf einer Internetplattform zustande gekommener Kaufvertrag ist kein Glücksvertrag, er ist daher gemäß § 934 ABGB wegen Verkürzung über die Hälfte anfechtbar.« **RS0115524** (`ECLI:AT:OGH0002:2001:RS0115524`, 2 Entscheidungen, zuletzt 2002): »Der Kauf der Ordination eines Arztes samt Patientenstock ist kein Glücksgeschäft.« **RS0020556** (§ 1268, 9 Entscheidungen, zuletzt 1997): Die Vereinbarung, gegen eine einmalige Geldleistung eine Wohnung auf Lebenszeit zu mieten, sei ein Glücksvertrag im Sinne der §§ 1267 ff, und »die Anfechtung eines solchen Vertrages wegen Verletzung über die Hälfte« sei nach § 1268 ausgeschlossen.
* **§ 1267, OGH RS0106836, RS0106840, RS0106842** (je gelesen): Das Differenzgeschäft sei nicht klagbar, auch eine Anerkennung ändere nichts (RS0106836), die Absicht müsse schon bei Vertragsabschluss vorliegen (RS0106840), Differenzgeschäfte könnten sich unter dem Deckmantel von Kassageschäften verbergen (RS0106842). **RS0021700** (Partnervermittlung als Werkvertrag trotz glücksspielartiger Elemente), **RS0022342** (aleatorischer Vertrag, Rechtsnatur): nicht modelliert. Zum Differenzgeschäft siehe `ABGB.WetteSpiel`.
* **§ 1268, OGH RS0018825** (`ECLI:AT:OGH0002:1960:RS0018825`, 21 Entscheidungen, zuletzt 2018): »Leibrentenverträge sind Glücksverträge. Bei ihnen findet die Einrede der Verletzung über die Hälfte gemäß § 1268 ABGB nicht statt.« **RS0106040** (`ECLI:AT:OGH0002:1986:RS0106040`, 6 Entscheidungen, zuletzt 2011): »Auch bei glücksspielhaften Verträgen sind die Bestimmungen über die Anfechtung des Vertrages wegen Verkürzung über die Hälfte des wahren Wertes (§ 934 ABGB) nicht anwendbar.« **RS0018770** (3 Entscheidungen, zuletzt 2019): Verletzung über die Hälfte könne auch bei einem Gesellschaftsvertrag eingewendet werden, sofern er nicht Elemente eines Glücksvertrages enthält.
* **§ 1268, OGH RS0018925** (`ECLI:AT:OGH0002:1994:RS0018925`, 9 Entscheidungen, zuletzt 2021): »1) In den Fällen, in denen das aleatorische Element bei einem Leibrentenvertrag gänzlich in den Hintergrund tritt, unterliegt die Geltendmachung der laesio enormis nicht der im § 1268 ABGB normierten Beschränkung. 2) Ist schon im Zeitpunkt des Vertragsabschlusses gewiss, dass der Leibrentenberechtigte zu jenen Zeitpunkt, der als mögliche Lebenserwartung der österreichischen Bevölkerung - wobei singuläre Ausnahmen unberücksichtigt zu bleiben haben - anzusehen ist, bei Berücksichtigung aller ihm in diesem Zeitraum zukommenden Leistungen weniger als die Hälfte des Wertes seiner eigenen Leistung erhalten haben wird, dann kann laesio enormis geltend gemacht werden.« Das Modell führt es als Lesart mit Rechtsprechung (siehe Spannungen) und als `laesioBeiLeibrente`.
* **§ 1268, OGH RS0018859** (`ECLI:AT:OGH0002:1993:RS0018859`, 4 Entscheidungen, zuletzt 1997): Liege ein Irrtum der Vertragspartner des Leibrentenvertrages in der Bewertung der Übergabsliegenschaft vor, könne »unter Zugrundelegung des maximal erreichbaren Lebensalters der Übergeberin laesio enormis geltend gemacht werden, wenn es sich um einen krassen Wertirrtum im Sinne des § 934 ABGB handelt.« **RS0109927** (`ECLI:AT:OGH0002:1998:RS0109927`, 1998): Bei eingeschränktem Gesundheitszustand der Übergeberin (hier: nach Schlaganfall) sei auf ihre konkrete Lebenserwartung abzustellen. **RS0017955**: Kritische Prüfung der Nichtigkeit nach § 879 Abs 2 Z 4 bei Verschiebung des aleatorischen Elements zulasten des Übergebers. **RS0019104** (Entgelt und subjektive Wertvorstellungen bei Partnervermittlung): gelesen, nicht modelliert.
* **§ 1269, OGH RS0022358** (`ECLI:AT:OGH0002:1978:RS0022358`, 1978): »Die Aufzählung der Glücksverträge im § 1269 ABGB ist nicht taxativ.« Das Modell führt es als `aufgezaehlt`: Nicht Genanntes ist offen, nicht „kein Glücksvertrag“.

## Spannungen

### § 1268: Der Wortlaut schließt die Verkürzung über die Hälfte bei Glücksverträgen aus, die Rechtsprechung lässt sie bei der Leibrente zu, wenn das aleatorische Element gänzlich zurücktritt
**Art:** Einschränkung

**Wortlaut:** § 1268 „Bey Glücksverträgen findet das Rechtmittel wegen Verkürzung über die Hälfte des Werthes nicht Statt.“ (`NOR12019010`)

**Rechtsprechung:** OGH RS0018925 (1Ob515/94 u. a., zuletzt 10Ob3/21w, 30. 3. 2021): »In den Fällen, in denen das aleatorische Element bei einem Leibrentenvertrag gänzlich in den Hintergrund tritt, unterliegt die Geltendmachung der laesio enormis nicht der im § 1268 ABGB normierten Beschränkung.« Dagegen OGH RS0018825 (3Ob11/60 u. a., zuletzt 7Ob114/18t, 4. 7. 2018): »Leibrentenverträge sind Glücksverträge. Bei ihnen findet die Einrede der Verletzung über die Hälfte gemäß § 1268 ABGB nicht statt.«

**Modell:** `verkuerzung .wortlaut` schließt sie bei jedem Glücksvertrag aus; `verkuerzung .mitRechtsprechung` nimmt die Leibrente aus, wenn das aleatorische Element gänzlich zurücktritt (`verkuerzung_lesarten`). Beide Rechtssätze stehen im RIS nebeneinander; RS0018825 nennt die Ausnahme nicht, RS0018925 verlangt sie für den Ausnahmefall. Das Modell führt beide Lesarten und entscheidet nicht, ob RS0018825 den Fall der zurückgetretenen Ungewissheit erfasst.

**Wortlautfragen, die das Modell offenlässt:**
* § 1267 sagt „die Hoffnung eines noch ungewissen Vortheiles“; ob eine Chance oder ein Risiko genügt, regelt der Wortlaut nicht; RS0020414 verlangt, dass die Hoffnung Gegenstand des Vertrags ist. Das Modell führt es als Wertung.
* § 1267 Satz 2 ordnet den Glücksvertrag nach der Gegenleistung ein (entgeltlich oder unentgeltlich); „etwas dagegen“ ist die Gegenleistung; ob sie wertmäßig angemessen sein muss, sagt der Wortlaut nicht (das Modell fragt nur, ob etwas versprochen ist).
* § 1268 sagt „Rechtmittel“ und „Verkürzung über die Hälfte des Werthes“; das Modell liest das als die Rechtsbehelfe der §§ 934 und 935 (RS0106040: „Anfechtung … (§ 934 ABGB)“).
* § 1269 zählt auf; nach RS0022358 nicht abschließend. Ob ein Vertrag, den die Aufzählung nennt, immer ein Glücksvertrag ist, sagt der Wortlaut nicht ausdrücklich; die Aufzählung lautet „Glücksverträge sind: …“. Das Modell nimmt genannte Arten als Glücksverträge (`aufgezaehlt`).
* Zur Zeitbasis der Verkürzung bei Leibrenten nennen die gelesenen Rechtssätze verschiedene Maßstäbe: die mögliche Lebenserwartung der österreichischen Bevölkerung (RS0018925), das maximal erreichbare Lebensalter (RS0018859, bei krassem Wertirrtum) und bei eingeschränktem Gesundheitszustand die konkrete Lebenserwartung (RS0109927). Das Modell nimmt die Dauer in Jahren als Eingabe (`laesioBeiLeibrente`).

## Befunde

* **§ 1267: Ein Vertrag, dessen Gegenstand die Hoffnung auf einen ungewissen Vorteil ist, ist ein Glücksvertrag, entgeltlich, wenn etwas dagegen versprochen wird, sonst unentgeltlich; ist die Hoffnung nicht Gegenstand, liegt keiner vor; bleibt die Wertung offen, bleibt die Art offen (`vertragsart_beispiele`).**
* **§ 1268: Nach dem Wortlaut ist die Verkürzung über die Hälfte bei jedem Glücksvertrag ausgeschlossen, bei anderen Verträgen schließt § 1268 sie nicht aus (`wortlaut_schliesst_aus`); mit der Rechtsprechung ist sie bei der Leibrente möglich, wenn das aleatorische Element gänzlich zurücktritt; sie lockert nur (`verkuerzung_lesarten`, `rechtsprechung_nur_lockerer`).**
* **§ 1268 mit RS0018925: Bei der Leibrente liegt eine Verkürzung vor, wenn der Berechtigte bis zur angesetzten Lebensdauer weniger als die Hälfte des Werts seiner Leistung erhält; die Grenze ist genau die Hälfte (`laesio_grenze`); eine längere Dauer macht die Verkürzung nie wahrscheinlicher (`laesio_monoton_in_dauer`).**
* **§ 1269: Die genannten Arten sind Glücksverträge; Nicht-Genanntes ist nie „kein Glücksvertrag“, sondern offen (`aufgezaehlt_ja`, `sonstiger_offen`).**

**Annahmen:** (1) Die Tatsachen (Gegenleistung versprochen, Vertragstyp, Beträge in ganzen Cent, Dauer in Jahren) sind Eingaben ohne Voreinstellung. (2) Ob die Hoffnung Gegenstand des Vertrags ist und ob das aleatorische Element gänzlich zurücktritt, sind Wertungen (`ja`, `nein`, `offen`). (3) Bei `laesioBeiLeibrente` ist „weniger als die Hälfte“ ein strenges Kleiner (`2 * Summe < Wert`), wie bei § 934 („nicht einmahl die Hälfte“). (4) `nichtAusgeschlossen` heißt nur: § 1268 schließt die Verkürzung nicht aus; ob sie vorliegt, entscheiden die §§ 934, 935.

## Nicht modelliert

* Die Verkürzung über die Hälfte selbst (§§ 934, 935, siehe `ABGB.VerkuerzungUeberHaelfte`), die Einzelfälle von Glücksverträgen (RS0020414, RS0020556, RS0115524, RS0021700, RS0022342) und die Nichtigkeit wegen Äquivalenzstörung (RS0017955).
* Die Abgrenzung des Differenzgeschäfts (RS0106835, RS0106836, RS0106840, RS0106842, RS0022348), die Spekulation nur eines Vertragspartners und die Anwendung auf Gesellschaftsverträge (RS0018770).
* Die Arten des § 1269 im Einzelnen: Wette, Spiel, Los (siehe `ABGB.WetteSpiel`), Hoffnungskauf (siehe `ABGB.Hoffnungskauf`), Leibrente (siehe `ABGB.Leibrente`), Versorgungsanstalten (§ 1287), Versicherungs- und Bodmereyverträge (nicht Gegenstand dieses Pakets).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1267–1269 ABGB, OGH RS0020414, RS0018825, RS0018925, RS0022358 | `vertragsart_beispiele`, `verkuerzung_lesarten`, `laesio_grenze`, `sonstiger_offen`

namespace AustrianLawLean.ABGB.Gluecksvertrag

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Begriff (§ 1267 ABGB) -/

/-- Art des Vertrags nach § 1267. -/
inductive Vertragsart where
  /-- Glücksvertrag, entgeltlich (etwas wird dagegen versprochen). -/
  | gluecksvertragEntgeltlich
  /-- Glücksvertrag, unentgeltlich. -/
  | gluecksvertragUnentgeltlich
  /-- Kein Glücksvertrag (die Hoffnung ist nicht Gegenstand, RS0020414). -/
  | keinGluecksvertrag
  /-- Es hängt an der offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1267: Ein Vertrag, wodurch die Hoffnung eines noch ungewissen Vorteils versprochen und angenommen wird, ist ein Glücksvertrag; er ist entgeltlich oder unentgeltlich, je nachdem, ob etwas dagegen versprochen wird. -/
def vertragsart (gegenstandIstHoffnung : Wertung) (gegenleistungVersprochen : Bool) : Vertragsart :=
  match gegenstandIstHoffnung with
  | .ja => if gegenleistungVersprochen then .gluecksvertragEntgeltlich else .gluecksvertragUnentgeltlich
  | .nein => .keinGluecksvertrag
  | .offen => .offen

/-- **Beispiel (§ 1267, alle Ausgänge):** Mit Hoffnung als Gegenstand: entgeltlich bei Gegenleistung, sonst unentgeltlich; ohne Hoffnung kein Glücksvertrag; bei offener Wertung offen. -/
theorem vertragsart_beispiele :
    vertragsart .ja true = .gluecksvertragEntgeltlich ∧ vertragsart .ja false = .gluecksvertragUnentgeltlich ∧
    vertragsart .nein true = .keinGluecksvertrag ∧ vertragsart .offen false = .offen := by
  decide

/-- **Befund (§ 1267):** Ein Glücksvertrag liegt genau dann fest, wenn feststeht, dass die Hoffnung Gegenstand des Vertrags ist. -/
theorem gluecksvertrag_gdw (w : Wertung) (g : Bool) :
    (vertragsart w g = .gluecksvertragEntgeltlich ∨ vertragsart w g = .gluecksvertragUnentgeltlich) ↔ w = .ja := by
  cases w <;> cases g <;> simp [vertragsart]

/-! ## Arten (§ 1269 ABGB) -/

/-- Arten von Verträgen nach § 1269 (und Rest). -/
inductive Typ where
  /-- Die Wette. -/
  | wette
  /-- Das Spiel. -/
  | spiel
  /-- Das Los. -/
  | los
  /-- Kauf- und andere Verträge über gehoffte Rechte oder künftige noch unbestimmte Sachen. -/
  | kaufUeberGehoffteRechte
  /-- Die Leibrente. -/
  | leibrente
  /-- Gesellschaftliche Versorgungsanstalten. -/
  | versorgungsanstalt
  /-- Versicherungsverträge. -/
  | versicherung
  /-- Bodmereyverträge. -/
  | bodmerei
  /-- Ein sonstiger Vertrag, den § 1269 nicht nennt. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 1269 mit RS0022358: Die genannten Arten sind Glücksverträge; die Aufzählung ist nicht taxativ, ein nicht genannter Vertrag ist deshalb weder ja noch nein, sondern offen. -/
def aufgezaehlt (t : Typ) : Wertung :=
  match t with
  | .sonstiger => .offen
  | _ => .ja

/-- **Befund (§ 1269):** Jede genannte Art ist als Glücksvertrag aufgezählt. -/
theorem aufgezaehlt_ja (t : Typ) (h : t ≠ .sonstiger) : aufgezaehlt t = .ja := by
  cases t <;> simp_all [aufgezaehlt]

/-- **Befund (RS0022358):** Ein nicht genannter Vertrag ist offen, nie „kein Glücksvertrag“. -/
theorem sonstiger_offen : aufgezaehlt .sonstiger = .offen ∧ aufgezaehlt .sonstiger ≠ .nein := by
  decide

/-! ## Ausschluss der Verkürzung über die Hälfte (§ 1268 ABGB) -/

/-- Lesarten: allein der Wortlaut des § 1268 oder der Wortlaut mit RS0018925. -/
inductive Lesart where
  /-- Nur der Wortlaut. -/
  | wortlaut
  /-- Der Wortlaut mit dem genannten Rechtssatz. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Ob das Rechtsmittel wegen Verkürzung über die Hälfte ausgeschlossen ist. -/
inductive Verkuerzung where
  /-- Ausgeschlossen (§ 1268). -/
  | ausgeschlossen
  /-- § 1268 schließt es nicht aus (§§ 934, 935 entscheiden). -/
  | nichtAusgeschlossen
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1268 mit RS0018925: Bei Glücksverträgen findet die Verkürzung über die Hälfte nicht statt; nach der Rechtsprechung nicht bei der Leibrente, bei der das aleatorische Element gänzlich in den Hintergrund tritt. -/
def verkuerzung (les : Lesart) (art : Vertragsart) (typ : Typ) (aleatorischesElementGaenzlichZurueck : Wertung) : Verkuerzung :=
  match art with
  | .keinGluecksvertrag => .nichtAusgeschlossen
  | .offen => .offen
  | .gluecksvertragEntgeltlich => glueck les typ aleatorischesElementGaenzlichZurueck
  | .gluecksvertragUnentgeltlich => glueck les typ aleatorischesElementGaenzlichZurueck
where
  /-- Die Wirkung bei einem Glücksvertrag. -/
  glueck (les : Lesart) (typ : Typ) (zurueck : Wertung) : Verkuerzung :=
    match les with
    | .wortlaut => .ausgeschlossen
    | .mitRechtsprechung =>
      if typ = .leibrente then
        match zurueck with
        | .ja => .nichtAusgeschlossen
        | .nein => .ausgeschlossen
        | .offen => .offen
      else .ausgeschlossen

/-- **Befund (§ 1268):** Nach dem Wortlaut ist die Verkürzung über die Hälfte bei jedem Glücksvertrag ausgeschlossen, gleich wie die übrigen Eingaben stehen; bei Nicht-Glücksverträgen schließt § 1268 sie nicht aus. -/
theorem wortlaut_schliesst_aus (typ : Typ) (w : Wertung) :
    verkuerzung .wortlaut .gluecksvertragEntgeltlich typ w = .ausgeschlossen ∧
    verkuerzung .wortlaut .gluecksvertragUnentgeltlich typ w = .ausgeschlossen ∧
    verkuerzung .wortlaut .keinGluecksvertrag typ w = .nichtAusgeschlossen := by
  simp [verkuerzung, verkuerzung.glueck]

/-- **Befund (Spannung zu § 1268):** Bei der Leibrente, bei der das aleatorische Element gänzlich zurücktritt, gilt die Verkürzung nach dem Wortlaut als ausgeschlossen, nach der Rechtsprechung nicht; tritt es nicht zurück, bleibt es dabei; bei einem anderen Vertrag ändert die Rechtsprechung nichts; ist die Wertung offen, bleibt es offen. -/
theorem verkuerzung_lesarten :
    verkuerzung .wortlaut .gluecksvertragEntgeltlich .leibrente .ja = .ausgeschlossen ∧
    verkuerzung .mitRechtsprechung .gluecksvertragEntgeltlich .leibrente .ja = .nichtAusgeschlossen ∧
    verkuerzung .mitRechtsprechung .gluecksvertragEntgeltlich .leibrente .nein = .ausgeschlossen ∧
    verkuerzung .mitRechtsprechung .gluecksvertragEntgeltlich .leibrente .offen = .offen ∧
    verkuerzung .mitRechtsprechung .gluecksvertragEntgeltlich .wette .ja = .ausgeschlossen ∧
    verkuerzung .mitRechtsprechung .offen .leibrente .ja = .offen := by
  decide

/-- **Befund (Spannung zu § 1268):** Die Rechtsprechung lockert nur: Ist die Verkürzung nach dem Wortlaut nicht ausgeschlossen, so auch nach ihr nicht. -/
theorem rechtsprechung_nur_lockerer (a : Vertragsart) (t : Typ) (w : Wertung)
    (h : verkuerzung .wortlaut a t w = .nichtAusgeschlossen) : verkuerzung .mitRechtsprechung a t w = .nichtAusgeschlossen := by
  cases a <;> simp_all [verkuerzung, verkuerzung.glueck]

/-! ## Verkürzung bei der Leibrente (RS0018925) -/

/-- RS0018925 Satz 2: Die Summe der dem Leibrentenberechtigten im angesetzten Zeitraum zukommenden Leistungen (Cent): Jahresrente mal Jahre plus sonstige Leistungen. -/
def leistungenBisZurDauer (jahresrente jahre sonstige : Nat) : Nat := jahresrente * jahre + sonstige

/-- RS0018925 Satz 2: Laesio enormis liegt vor, wenn der Berechtigte weniger als die Hälfte des Wertes seiner eigenen Leistung (Cent) erhält. -/
def laesioBeiLeibrente (wertEigeneLeistung jahresrente jahre sonstige : Nat) : Bool :=
  decide (2 * leistungenBisZurDauer jahresrente jahre sonstige < wertEigeneLeistung)

/-- **Beispiel (RS0018925, Grenze beidseitig):** Wert der eigenen Leistung 100 000 Cent, Rente 5 000 Cent im Jahr: nach 10 Jahren genau die Hälfte (keine Verkürzung), nach 9 Jahren weniger als die Hälfte (Verkürzung), nach 11 Jahren mehr. -/
theorem laesio_grenze :
    laesioBeiLeibrente 100000 5000 10 0 = false ∧ laesioBeiLeibrente 100000 5000 9 0 = true ∧ laesioBeiLeibrente 100000 5000 11 0 = false := by
  decide

/-- **Befund (RS0018925):** Je länger die angesetzte Dauer, desto weniger kann eine Verkürzung vorliegen: Liegt sie bei der längeren Dauer vor, liegt sie auch bei der kürzeren vor. -/
theorem laesio_monoton_in_dauer (w r j j' s : Nat) (h : j ≤ j') :
    laesioBeiLeibrente w r j' s = true → laesioBeiLeibrente w r j s = true := by
  have := Nat.mul_le_mul_left r h
  unfold laesioBeiLeibrente leistungenBisZurDauer
  simp only [decide_eq_true_eq]
  omega

end AustrianLawLean.ABGB.Gluecksvertrag
