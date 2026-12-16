import AustrianLawLean.Grundlagen.Wertung

/-!
# Ort der Verbesserung oder des Austausches (§ 8 KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`): § 8 (`NOR40237224`).

Zitate:
* **§ 8 Abs 1 KSchG:** „Ist der Unternehmer zur Verbesserung oder zum Austausch verpflichtet (§ 932 ABGB), so hat er diese Pflicht zu erfüllen 1. an dem Ort, an dem die Sache übergeben worden ist; hat der Unternehmer die Sache vertragsgemäß nach einem im Inland gelegenen Ort befördert oder versendet, so tritt dieser Ort an die Stelle des Übergabsortes; oder wenn es der Verbraucher verlangt
  2. an dem Ort, an dem sich die Sache gewöhnlich befindet, sofern dieser Ort im Inland gelegen ist, für den Unternehmer nicht überraschend sein mußte und sofern nach der Art der Sache deren Beförderung zum Unternehmer für den Verbraucher untunlich ist, besonders weil die Sache sperrig, gewichtig oder durch Einbau unbeweglich geworden ist.“
* **§ 8 Abs 2 KSchG:** „Der Verbraucher hat dem Unternehmer die mangelhafte Sache zur Durchführung der Verbesserung oder des Austausches zur Verfügung zu stellen. Der Unternehmer kann verlangen, dass ihm der Verbraucher, wenn es für diesen tunlich ist, die Sache übersendet; der Unternehmer hat jedoch die Gefahr der Übersendung zu tragen.“
* **§ 8 Abs 3 KSchG:** (Anm.: Abs. 3 aufgehoben durch Art. 3 Z 3, BGBl. I Nr. 175/2021). Der Absatz ist aufgehoben und nicht modelliert.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 14. 12. 2026: `ris.py judikatur "KSchG §8"` (Justiz, 2 Treffer).
* **§ 8 Abs 2, OGH RS0133664** (`ECLI:AT:OGH0002:2021:RS0133664`, 8 Ob 5/21z, 25. 3. 2021): »Dem Übergeber muss grundsätzlich die Entscheidung über die Versendungsart zugebilligt werden.« Nur der Rechtssatz wurde gelesen, nicht die Entscheidung; wer mit „Übergeber“ gemeint ist (Verbraucher als Absender der Sache), ist daraus nicht sicher abzulesen. Nicht modelliert.
* **§ 8, OGH RS0109642** (`ECLI:AT:OGH0002:1998:RS0109642`, 6 Ob 219/97t; 2 Ob 178/05y; 8 Ob 40/06z, 30. 3. 2006): Der Verbraucher, der ein Gründungsgeschäft als zukünftiger Kaufmann abschließt, komme in den Schutz des Konsumentenschutzgesetzes (Normangabe § 1 Abs 3 und § 8). Das betrifft den Anwendungsbereich (§ 1) und wird nicht modelliert.

## Spannungen

* **„Untunlich“ in Abs 1 Z 2 und „tunlich“ in Abs 2.** Wortlaut: § 8 Abs 1 Z 2 „… sofern nach der Art der Sache deren Beförderung zum Unternehmer für den Verbraucher untunlich ist, besonders weil die Sache sperrig, gewichtig oder durch Einbau unbeweglich geworden ist.“ Abs 2 „Der Unternehmer kann verlangen, dass ihm der Verbraucher, wenn es für diesen tunlich ist, die Sache übersendet; …“ (`NOR40237224`) Rechtsprechung: Keine gefunden (unter `KSchG §8` zwei Rechtssätze, keiner dazu). Modell: Der Wortlaut sagt nicht, ob beide Stellen denselben Maßstab meinen. Das Modell führt beide Lesarten als `LesartMassstab` und beweist, dass nur bei gleichem Maßstab ausgeschlossen ist, dass beides zugleich gilt (`gleicher_massstab_schliesst_aus`, `lesarten_massstab_weichen_ab`). Keine der Lesarten wird entschieden.

## Befunde

* **Die Pflicht zur Verbesserung oder zum Austausch ist am Übergabeort zu erfüllen, bei Beförderung oder Versendung ins Inland am Bestimmungsort (`ort_nach_z1`); auf Verlangen des Verbrauchers am gewöhnlichen Ort der Sache nur unter drei Voraussetzungen (`z2_nur_wenn_alle_voraussetzungen`, `z2_ohne_verlangen_nicht`); ist eine Voraussetzung sicher nicht erfüllt, ist Z 2 ausgeschlossen
  (`z2_ausgeschlossen_im_ausland`).**
* **Die Gefahr der Übersendung trägt der Unternehmer (`gefahr_der_uebersendung_beim_unternehmer`); ohne Verlangen der Übersendung gibt es sie nicht (`ohne_verlangen_keine_uebersendungsgefahr`).**
* **Nicht-Leerheit:** `ort_beispiele`, `uebersendung_beispiele`.

**Annahmen:** (1) „Überraschend“, „untunlich“ und „tunlich“ sind Wertungen (ja, nein, offen); die Tatsachen (Inland, Verlangen des Verbrauchers, Beförderung durch den Unternehmer) sind Eingaben. (2) „Oder wenn es der Verbraucher verlangt“ gilt für Z 2 (Wahlrecht des Verbrauchers); Z 1 gilt ohne Verlangen. (3) Der Ort nach Z 1 ist der Übergabeort oder, bei vertragsgemäßer Beförderung oder Versendung durch den Unternehmer
nach einem Ort im Inland, dieser Ort; ein Bestimmungsort im Ausland ist nach dem Wortlaut nicht an die Stelle des Übergabeorts getreten. (4) Die Verpflichtung zur Verbesserung oder zum Austausch (§ 932 ABGB) ist Voraussetzung und nicht modelliert.

## Nicht modelliert

* § 932 ABGB (Voraussetzungen der Verbesserung und des Austausches), Kosten der Verbesserung, Fristen.
* § 8 Abs 2 Satz 1 (Pflicht des Verbrauchers, die Sache zur Verfügung zu stellen) als Rechtsfolge bei Verletzung (im Text nicht geregelt).
* Die Versendungsart (RS0133664) und der Anwendungsbereich (RS0109642).
* Wer „Übergeber“ ist und welcher Ort „gewöhnlich“ ist, im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 KSchG (Ort der Verbesserung, Gefahr der Übersendung) | `ort_nach_z1`, `z2_nur_wenn_alle_voraussetzungen`, `z2_ausgeschlossen_im_ausland`, `gleicher_massstab_schliesst_aus`, `gefahr_der_uebersendung_beim_unternehmer`

namespace AustrianLawLean.KSchG.Verbesserungsort

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Ort der Verbesserung (§ 8 Abs 1 KSchG) -/

/-- Der Ort, an dem die Pflicht zu erfüllen ist. -/
inductive Ort where
  /-- Der Ort, an dem die Sache übergeben worden ist (Z 1). -/
  | uebergabeort
  /-- Der im Inland gelegene Ort, nach dem der Unternehmer die Sache vertragsgemäß befördert oder versendet hat (Z 1, tritt an die Stelle des Übergabeorts). -/
  | befoerderungsziel
  /-- Der Ort, an dem sich die Sache gewöhnlich befindet (Z 2, auf Verlangen des Verbrauchers). -/
  | gewoehnlicherOrt
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Z 1: Der Ort der Erfüllung ohne Verlangen des Verbrauchers. `befoerdertInsInland`: Der Unternehmer hat die Sache vertragsgemäß nach einem im Inland gelegenen Ort befördert oder versendet. -/
def ortNachZ1 (befoerdertInsInland : Bool) : Ort :=
  if befoerdertInsInland then .befoerderungsziel else .uebergabeort

/-- Befund (§ 8 Abs 1 Z 1): Ohne vertragsgemäße Beförderung ins Inland ist es der Übergabeort, sonst der Beförderungsort. -/
theorem ort_nach_z1 : ortNachZ1 false = .uebergabeort ∧ ortNachZ1 true = .befoerderungsziel := by
  decide

/-- Die Lage für Z 2 (Tatsachen sind Eingaben, die Wertungen haben keinen Default außer offen). -/
structure Lage where
  /-- Der Verbraucher verlangt die Erfüllung am gewöhnlichen Ort der Sache. -/
  verbraucherVerlangt : Bool
  /-- Der Ort, an dem sich die Sache gewöhnlich befindet, liegt im Inland. -/
  gewoehnlicherOrtImInland : Bool
  /-- Der Ort musste für den Unternehmer nicht überraschend sein. -/
  ortNichtUeberraschend : Wertung := .offen
  /-- Nach der Art der Sache ist deren Beförderung zum Unternehmer für den Verbraucher untunlich (besonders sperrig, gewichtig oder durch Einbau unbeweglich). -/
  befoerderungUntunlich : Wertung := .offen

/-- § 8 Abs 1 Z 2: Kann der Verbraucher die Erfüllung am gewöhnlichen Ort der Sache verlangen (und hat er es verlangt)? Ja, wenn er es verlangt und alle drei Voraussetzungen erfüllt sind. -/
def z2Anwendbar (g : Lage) : Wertung :=
  und (ofBool g.verbraucherVerlangt) (und (ofBool g.gewoehnlicherOrtImInland) (und g.ortNichtUeberraschend g.befoerderungUntunlich))

/-- Befund (§ 8 Abs 1 Z 2): Z 2 gilt genau dann, wenn der Verbraucher es verlangt, der Ort im Inland liegt, nicht überraschend sein musste und die Beförderung untunlich ist. -/
theorem z2_nur_wenn_alle_voraussetzungen (g : Lage) :
    z2Anwendbar g = .ja ↔
      g.verbraucherVerlangt = true ∧ g.gewoehnlicherOrtImInland = true ∧ g.ortNichtUeberraschend = .ja ∧ g.befoerderungUntunlich = .ja := by
  obtain ⟨v, i, u, b⟩ := g
  cases v <;> cases i <;> cases u <;> cases b <;> decide

/-- Befund (§ 8 Abs 1 Z 2): Ohne Verlangen des Verbrauchers gilt Z 2 nicht, es bleibt bei Z 1 (feststehend schlägt offen). -/
theorem z2_ohne_verlangen_nicht (g : Lage) (h : g.verbraucherVerlangt = false) : z2Anwendbar g = .nein := by
  simp [z2Anwendbar, h, und, ofBool]

/-- Befund (§ 8 Abs 1 Z 2): Liegt der gewöhnliche Ort im Ausland, ist Z 2 ausgeschlossen, auch wenn die übrigen Wertungen offen sind. -/
theorem z2_ausgeschlossen_im_ausland (g : Lage) (h : g.gewoehnlicherOrtImInland = false) : z2Anwendbar g = .nein := by
  obtain ⟨v, i, u, b⟩ := g
  simp only at h
  subst h
  cases v <;> cases u <;> cases b <;> decide

/-- Beispiele (Grenzfälle auf beiden Seiten): Alle Voraussetzungen: ja. Ort musste überraschend sein: nein. Untunlichkeit offen: offen. Ausland: nein. Kein Verlangen: nein. -/
theorem ort_beispiele :
    z2Anwendbar { verbraucherVerlangt := true, gewoehnlicherOrtImInland := true, ortNichtUeberraschend := .ja, befoerderungUntunlich := .ja } = .ja ∧
    z2Anwendbar { verbraucherVerlangt := true, gewoehnlicherOrtImInland := true, ortNichtUeberraschend := .nein, befoerderungUntunlich := .ja } = .nein ∧
    z2Anwendbar { verbraucherVerlangt := true, gewoehnlicherOrtImInland := true, ortNichtUeberraschend := .ja } = .offen ∧
    z2Anwendbar { verbraucherVerlangt := true, gewoehnlicherOrtImInland := false, ortNichtUeberraschend := .ja, befoerderungUntunlich := .ja } = .nein ∧
    z2Anwendbar { verbraucherVerlangt := false, gewoehnlicherOrtImInland := true, ortNichtUeberraschend := .ja, befoerderungUntunlich := .ja } = .nein := by
  decide

/-! ## Übersendung der Sache (§ 8 Abs 2 KSchG) -/

/-- Wer trägt die Gefahr? -/
inductive Partei where
  /-- Der Unternehmer. -/
  | unternehmer
  /-- Der Verbraucher. -/
  | verbraucher
  deriving DecidableEq, Repr

/-- Lesarten zum Maßstab von „untunlich“ (Abs 1 Z 2) und „tunlich“ (Abs 2) (siehe Spannungen). -/
inductive LesartMassstab where
  /-- Beide Stellen meinen denselben Maßstab: Übersendung ist tunlich genau dann, wenn die Beförderung nicht untunlich ist. -/
  | gleich
  /-- Beide Stellen sind getrennt zu beurteilen. -/
  | getrennt
  deriving DecidableEq, Repr

/-- § 8 Abs 2 Satz 2: Kann der Unternehmer die Übersendung verlangen? Nach der Lesart `gleich` ist es das Gegenteil von „Beförderung untunlich“; nach `getrennt` die eigene Wertung `tunlich`. -/
def uebersendungVerlangbar (l : LesartMassstab) (tunlich befoerderungUntunlich : Wertung) : Wertung :=
  match l with
  | .gleich => nicht befoerderungUntunlich
  | .getrennt => tunlich

/-- Befund (Spannung): Bei gleichem Maßstab ist ausgeschlossen, dass zugleich Z 2 anwendbar ist (Beförderung untunlich) und die Übersendung verlangbar ist. -/
theorem gleicher_massstab_schliesst_aus (t : Wertung) (g : Lage) (h : z2Anwendbar g = .ja) :
    uebersendungVerlangbar .gleich t g.befoerderungUntunlich = .nein := by
  obtain ⟨v, i, u, b⟩ := g
  have hb : b = .ja := ((z2_nur_wenn_alle_voraussetzungen ⟨v, i, u, b⟩).mp h).2.2.2
  subst hb
  rfl

/-- Befund (Spannung): Die Lesarten weichen ab: Nach der getrennten Lesart kann die Übersendung verlangbar sein, obwohl die Beförderung untunlich ist. -/
theorem lesarten_massstab_weichen_ab :
    uebersendungVerlangbar .gleich .ja .ja ≠ uebersendungVerlangbar .getrennt .ja .ja := by
  decide

/-- § 8 Abs 2 Satz 2: Wer trägt die Gefahr der Übersendung? Verlangt der Unternehmer die Übersendung, trägt er sie; sonst gibt es keine Übersendung und `none`. -/
def gefahrDerUebersendung (unternehmerVerlangtUebersendung : Bool) : Option Partei :=
  if unternehmerVerlangtUebersendung then some .unternehmer else none

/-- Befund (§ 8 Abs 2): Die Gefahr der Übersendung trägt der Unternehmer, nie der Verbraucher. -/
theorem gefahr_der_uebersendung_beim_unternehmer (v : Bool) : gefahrDerUebersendung v ≠ some .verbraucher := by
  cases v <;> simp [gefahrDerUebersendung]

/-- Befund (§ 8 Abs 2): Ohne Verlangen der Übersendung gibt es keine Gefahr zu tragen. -/
theorem ohne_verlangen_keine_uebersendungsgefahr : gefahrDerUebersendung false = none := rfl

/-- Beispiele (alle Ausgänge): Gleiche Lesart: Beförderung untunlich: Übersendung nicht verlangbar; nicht untunlich: verlangbar; offen: offen. Getrennte Lesart: eigene Wertung. Die Gefahr trägt bei Verlangen der Unternehmer. -/
theorem uebersendung_beispiele :
    uebersendungVerlangbar .gleich .offen .ja = .nein ∧ uebersendungVerlangbar .gleich .offen .nein = .ja ∧ uebersendungVerlangbar .gleich .offen .offen = .offen ∧
    uebersendungVerlangbar .getrennt .ja .ja = .ja ∧ gefahrDerUebersendung true = some .unternehmer := by
  decide

end AustrianLawLean.KSchG.Verbesserungsort
