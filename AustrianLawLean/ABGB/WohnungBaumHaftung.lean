import AustrianLawLean.Grundlagen.Wertung

/-!
# Haftung des Wohnungsinhabers und des Baumhalters (§§ 1318, 1319b ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1318 (`NOR12019061`), § 1319b (`NOR40261136`, Überschrift „6b. durch einen Baum“). Die Haftung für Gebäude und Werke (§§ 1319, 1319a) steht in `ABGB.HaftungDritte`.

Zitate:
* **§ 1318 ABGB:** „Wird jemand durch das Herabfallen einer gefährlich aufgehängten oder gestellten Sache, oder durch Herauswerfen oder Herausgießen aus einer Wohnung beschädiget; so haftet derjenige, aus dessen Wohnung geworfen oder gegossen worden, oder die Sache herabgefallen ist, für den Schaden.“
* **§ 1319b Abs 1 ABGB:** „Wird durch das Umstürzen eines Baumes oder durch das Herabfallen von Ästen ein Mensch getötet oder an seinem Körper oder seiner Gesundheit verletzt oder eine Sache beschädigt, so haftet der Halter des Baumes für den Ersatz des Schadens, wenn er diesen durch Vernachlässigen der erforderlichen Sorgfalt bei der Prüfung und Sicherung des Baumes verursacht hat.“
* **§ 1319b Abs 2 ABGB:** „Die Sorgfaltspflichten des Baumhalters hängen insbesondere vom Standort und der damit verbundenen Gefahr, von der Größe, dem Wuchs und dem Zustand des Baumes sowie von der Zumutbarkeit von Prüfungs- und Sicherungsmaßnahmen ab. Besteht an einem möglichst naturbelassenen Zustand eines Baumes ein besonderes Interesse, wie etwa bei einem Naturdenkmal, in Nationalparks oder sonstigen Schutzgebieten oder wegen der Bedeutung des Baumes für die natürliche Umgebung, so ist das bei der Beurteilung der dem Baumhalter zumutbaren Maßnahmen angemessen zu berücksichtigen.“
* **§ 1319b Abs 3 ABGB:** „Auf einen Schadenersatzanspruch nach dieser Bestimmung sind die allgemeinen Regelungen über die Beweislast anzuwenden.“
* **§ 1319b Abs 4 ABGB:** „§ 176 Forstgesetz 1975 bleibt unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1318 (39 Treffer): die ersten zehn gelesen, weitere nicht abgefragt; § 1319b: 0 Treffer, also keine Rechtsprechung zu der Bestimmung gefunden (die Frage nach dem Alter der Bestimmung und etwaiger Entscheidungen zu § 1319 für Bäume wurde nicht geprüft). Nicht abgefragt: VwGH und VfGH.
* **§ 1318, OGH RS0029761** (`ECLI:AT:OGH0002:1972:RS0029761`, 7 Ob 90/72, 1 Ob 158/72 und weitere, zuletzt 10 Ob 27/20y): »Die Haftung nach § 1318 ABGB setzt nicht Verschulden voraus, das Bestehen der Haftung ist vielmehr nach objektiven Grundsätzen zu beurteilen.«
* **§ 1318, OGH RS0029597** (`ECLI:AT:OGH0002:1938:RS0029597`, zuletzt 10 Ob 27/20y): »Auch der Benützer eines Geschäftsraumes unterliegt der Haftung nach § 1318 ABGB.« Eine an der Außenfläche des Bestandgegenstandes angebrachte Sache führe zur Haftung des Inhabers, wenn sie herabfällt; das Umfallen eines neben und außerhalb eines Geschäftes aufgestellten Gegenstandes sei kein Tatbestand des § 1318. »§ 1318 ABGB setzt nicht eine reine Erfolgshaftung fest, sondern hält insofern an dem Verschuldensgrundsatz fest, als das Erfordernis des gefährlichen Aufhängens oder Stellens gegeben sein muss.« **RS0029570** (`ECLI:AT:OGH0002:1981:RS0029570`): »Die Haftung des § 1318 ABGB betrifft nur den Wohnungsinhaber.« **RS0029610** (`ECLI:AT:OGH0002:1971:RS0029610`): Die Haftung könne analog »nur auf Räume ausgedehnt werden«.
* **§ 1318, OGH RS0029655** (`ECLI:AT:OGH0002:1981:RS0029655`, 5 Ob 742/80, 6 Ob 512/85 und weitere, zuletzt 10 Ob 27/20y): Der Wohnungsinhaber sei für den durch das aus seiner Wohnung fließende Wasser verursachten Schaden nur dann nicht ersatzpflichtig, »wenn er beweist, dass er alle objektive erforderlichen Maßnahmen getroffen hat«, um die nach allgemeinen Lebenserfahrungen berechenbaren Risken in zumutbarer Weise auszuschalten oder auf ein unvermeidbares Maß zu verringern; »Er haftet jedenfalls auch dann, wenn er schuldlos die notwendigen Maßnahmen unterließ.« Siehe Spannungen. **RS0029742** (`ECLI:AT:OGH0002:1938:RS0029742`): Wird der Ausgusshahn einer Wasserleitung in einer Wohnung nicht geschlossen und dringt das Wasser in andere Räume, so sei das eine gefährliche Verwahrung des Wassers mit Haftung des Wohnungsinhabers. **RS0029837** (`ECLI:AT:OGH0002:1965:RS0029837`): »Ein Rohrbruch (Wasserleitung) begründet nicht ohne weiters die vom Verschulden unabhängige Haftung des Wohnungsinhabers nach dieser Gesetzesstelle.« Nicht modelliert.
* **§ 1318, OGH RS0022522** (`ECLI:AT:OGH0002:1986:RS0022522`): Der Installateur, der in der Wohnung eines Mieters einen Rohranschluss schlecht vorgenommen hat, hafte dem Mieter einer anderen Wohnung für den Wasserschaden. **RS0029816** (`ECLI:AT:OGH0002:1963:RS0029816`): Wird durch ausfließendes Wasser die Substanz des Mietobjektes beschädigt, so sei der Schaden im Vermögen des Vermieters eingetreten. **RS0120624** (`ECLI:AT:OGH0002:2006:RS0120624`, 1 Ob 29/06f): »Keine Haftung nach § 1318 ABGB für (Vermögens-)Schäden, die auf den bloßen Mehrverbrauch an Wasser zurückzuführen sind.« Nicht modelliert.

## Spannungen

### Haftung für ausfließendes Wasser: Entlastung durch den Nachweis aller objektiv erforderlichen Maßnahmen
**Art:** Einschränkung

**Wortlaut:** § 1318 „so haftet derjenige, aus dessen Wohnung geworfen oder gegossen worden, oder die Sache herabgefallen ist, für den Schaden“ (`NOR12019061`): Der Wortlaut kennt keine Entlastung.

**Rechtsprechung:** OGH RS0029655 (`ECLI:AT:OGH0002:1981:RS0029655`): Der Wohnungsinhaber sei für den durch fließendes Wasser verursachten Schaden nicht ersatzpflichtig, »wenn er beweist, dass er alle objektive erforderlichen Maßnahmen getroffen hat«.

**Modell:** `LesartEntlastung` führt beide: Nach dem Wortlaut gibt es keine Entlastung, nach der Rechtsprechung bei ausfließendem Wasser den Beweis aller objektiv erforderlichen Maßnahmen. Sie weichen nur ab, wenn Wasser ausgeflossen ist und der Beweis geführt ist (`lesarten_entlastung_weichen_nur_ab`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1318 verlangt die Gefährlichkeit des Aufhängens oder Stellens nur für die herabfallende Sache; beim Herauswerfen oder Herausgießen steht das Wort „gefährlich“ nicht. Das Modell folgt dem Wortlaut; RS0029597 bestätigt das Erfordernis für Sachen.
* § 1318 sagt „derjenige, aus dessen Wohnung“; RS0029570 nennt „nur den Wohnungsinhaber“, RS0029597 auch den Benützer eines Geschäftsraumes. Das Modell führt das als Tatsache (die Sache ist aus dem Bereich des in Anspruch Genommenen gekommen), ohne zwischen Wohnung und Geschäftsraum zu trennen.
* § 1319b Abs 1 sagt „Halter des Baumes“ und nennt keine Merkmale der Haltereigenschaft; das Modell nimmt sie als Tatsache. Rechtsprechung dazu wurde nicht gefunden (0 Treffer).
* § 1319b Abs 2 nennt Maßstäbe der Sorgfalt „insbesondere“ ohne Gewichte; das Modell führt „erforderlich“ und „zumutbar“ als Wertungen.
* § 1319b Abs 3 sagt „die allgemeinen Regelungen über die Beweislast“; das Modell lässt unbewiesene Merkmale offen (keine Umkehr).

## Befunde

* **§ 1318: Wer in seinem Bereich eine gefährlich aufgehängte oder gestellte Sache herabfallen lässt, oder aus dessen Wohnung geworfen oder gegossen wird, haftet für den Schaden, unabhängig vom Verschulden (`haftet1318_gdw`, `haftung_unabhaengig_vom_verschulden`); nach der Rechtsprechung entfällt die Haftung bei ausfließendem Wasser, wenn alle objektiv erforderlichen Maßnahmen bewiesen sind (`lesarten_entlastung_weichen_nur_ab`).**
* **§ 1319b: Der Baumhalter haftet für Schäden durch Umstürzen oder herabfallende Äste, wenn er sie durch Vernachlässigen der erforderlichen Sorgfalt bei Prüfung und Sicherung verursacht hat (`haftet1319b_gdw`); nur eine erforderliche und zumutbare Maßnahme kann vernachlässigt sein (`sorgfalt_nur_bei_erforderlich_und_zumutbar`); unbewiesene Merkmale bleiben offen (`offene_sorgfalt_offener_anspruch`).**

**Annahmen:** (1) Alle unbestimmten Begriffe (gefährlich aufgehängt oder gestellt, erforderliche und zumutbare Maßnahme) sind Wertungen als Eingabe. (2) Dass der Schaden aus dem Bereich des Beklagten stammt und der Beklagte Wohnungsinhaber oder Baumhalter ist, sind Tatsachen als Eingabe. (3) Bei § 1318 gibt es kein Verschulden als Voraussetzung (RS0029761); das Modell führt das Verschulden nur, um zu zeigen, dass es nichts ändert.

## Nicht modelliert

* § 1318: Rohrbruch (RS0029837), Mehrverbrauch an Wasser (RS0120624), Substanzschaden des Vermieters (RS0029816), Installateurhaftung (RS0022522), die Abgrenzung zum Außenbereich (RS0029597), die analoge Ausdehnung auf Räume (RS0029610).
* § 1319b: die Haltereigenschaft, die Sorgfaltsmaßstäbe im Einzelnen (Abs 2), das Verhältnis zu § 176 ForstG (Abs 4, nur zitiert), das Verhältnis zur Haftung für Gebäude und Werke (§ 1319, § 1319a, siehe `ABGB.HaftungDritte`). Zu § 1319b wurde keine Rechtsprechung gefunden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1318, 1319b ABGB, OGH RS0029761, RS0029597, RS0029570, RS0029610, RS0029655, RS0029742 | `haftet1318_gdw`, `haftung_unabhaengig_vom_verschulden`, `lesarten_entlastung_weichen_nur_ab`, `haftet1319b_gdw`, `sorgfalt_nur_bei_erforderlich_und_zumutbar`

namespace AustrianLawLean.ABGB.WohnungBaumHaftung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Haftung des Wohnungsinhabers (§ 1318 ABGB) -/

/-- Art des Vorfalls nach § 1318. -/
inductive Vorfall where
  /-- „Herabfallen einer gefährlich aufgehängten oder gestellten Sache“; die Gefährlichkeit ist eine Wertung. -/
  | herabfallendeSache (gefaehrlichAufgehaengtOderGestellt : Wertung)
  /-- „Herauswerfen“ aus einer Wohnung. -/
  | herausgeworfen
  /-- „Herausgießen“ aus einer Wohnung; `wasser`: Wasser, das aus der Wohnung fließt (für RS0029655). -/
  | herausgegossen (wasser : Bool)
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 1318. -/
structure Fall1318 where
  /-- Art des Vorfalls. -/
  vorfall : Vorfall
  /-- Jemand ist durch den Vorfall beschädigt worden. -/
  beschaedigt : Bool
  /-- Das Werfen, Gießen oder Herabfallen kam aus der Wohnung des in Anspruch Genommenen. -/
  ausWohnungDesBeklagten : Bool
  /-- Der Beklagte hat bewiesen, dass er alle objektiv erforderlichen Maßnahmen getroffen hat (für RS0029655). -/
  alleMassnahmenBewiesen : Bool
  /-- Der Beklagte trifft ein Verschulden (zum Nachweis, dass es nicht darauf ankommt, RS0029761). -/
  verschuldet : Bool
  deriving DecidableEq, Repr

/-- Zwei Lesarten: Nach dem Wortlaut gibt es keine Entlastung, nach RS0029655 bei ausfließendem Wasser den Beweis aller objektiv erforderlichen Maßnahmen. -/
inductive LesartEntlastung where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ist die Gefährlichkeit gegeben? Nur bei der herabfallenden Sache verlangt der Wortlaut sie, sonst ist sie nicht gefordert. -/
def Vorfall.gefaehrlichkeit : Vorfall → Wertung
  | .herabfallendeSache g => g
  | .herausgeworfen => ja
  | .herausgegossen _ => ja

/-- Fließt Wasser aus? -/
def Vorfall.istWasser : Vorfall → Bool
  | .herausgegossen w => w
  | _ => false

/-- § 1318: Haftet der Wohnungsinhaber? -/
def haftet1318 (l : LesartEntlastung) (f : Fall1318) : Wertung :=
  if l = .rechtsprechung ∧ f.vorfall.istWasser = true ∧ f.alleMassnahmenBewiesen = true then nein
  else und (ofBool (f.beschaedigt && f.ausWohnungDesBeklagten)) f.vorfall.gefaehrlichkeit

/-- **Befund (§ 1318):** Nach dem Wortlaut haftet er genau, wenn jemand beschädigt wurde, der Vorfall aus seiner Wohnung kam und bei einer herabfallenden Sache das gefährliche Aufhängen oder Stellen bejaht ist. -/
theorem haftet1318_gdw (f : Fall1318) :
    haftet1318 .wortlaut f = ja ↔
      f.beschaedigt = true ∧ f.ausWohnungDesBeklagten = true ∧ f.vorfall.gefaehrlichkeit = ja := by
  simp only [haftet1318]
  cases h1 : f.beschaedigt <;> cases h2 : f.ausWohnungDesBeklagten <;> cases hg : f.vorfall.gefaehrlichkeit <;> simp [und, ofBool]

/-- **Befund (§ 1318, RS0029761):** Ob den Wohnungsinhaber ein Verschulden trifft, ändert nichts. -/
theorem haftung_unabhaengig_vom_verschulden (l : LesartEntlastung) (f : Fall1318) (b : Bool) :
    haftet1318 l { f with verschuldet := b } = haftet1318 l f := by
  simp [haftet1318]

/-- **Befund (§ 1318):** Die Lesarten weichen nur ab, wenn Wasser ausfließt, der Beweis aller Maßnahmen geführt ist und nach dem Wortlaut die Haftung nicht verneint wäre. -/
theorem lesarten_entlastung_weichen_nur_ab (f : Fall1318) :
    haftet1318 .wortlaut f ≠ haftet1318 .rechtsprechung f →
      f.vorfall.istWasser = true ∧ f.alleMassnahmenBewiesen = true ∧ haftet1318 .wortlaut f ≠ nein := by
  intro h
  by_cases hc : f.vorfall.istWasser = true ∧ f.alleMassnahmenBewiesen = true
  · refine ⟨hc.1, hc.2, ?_⟩
    intro hn
    apply h
    simp [haftet1318, hc.1, hc.2] at hn ⊢
    exact hn
  · exfalso
    apply h
    simp only [haftet1318]
    have : ¬ (f.vorfall.istWasser = true ∧ f.alleMassnahmenBewiesen = true) := hc
    simp_all

/-- **Befund (§ 1318):** Die Gefährlichkeit verlangt der Wortlaut nur bei der herabfallenden Sache; beim Herauswerfen und Herausgießen ist sie nicht gefordert; Wasser ist nur das ausgegossene Wasser. -/
theorem gefaehrlichkeit_nur_bei_sache (g : Wertung) (w : Bool) :
    (Vorfall.herabfallendeSache g).gefaehrlichkeit = g ∧ Vorfall.herausgeworfen.gefaehrlichkeit = ja ∧
    (Vorfall.herausgegossen w).gefaehrlichkeit = ja ∧ (Vorfall.herausgegossen w).istWasser = w ∧
    Vorfall.herausgeworfen.istWasser = false ∧ (Vorfall.herabfallendeSache g).istWasser = false := by
  simp [Vorfall.gefaehrlichkeit, Vorfall.istWasser]

/-- Beispiele: Gefährlich gestellter Blumentopf fällt herab: Haftung; ungefährlich gestellt: keine; offen: offen; Herausgießen von Wasser mit Beweis aller Maßnahmen: Wortlaut ja, Rechtsprechung nein;
    Herauswerfen aus fremder Wohnung: keine Haftung. -/
theorem haftung_beispiele :
    haftet1318 .wortlaut ⟨.herabfallendeSache ja, true, true, false, false⟩ = ja ∧
    haftet1318 .wortlaut ⟨.herabfallendeSache nein, true, true, false, true⟩ = nein ∧
    haftet1318 .wortlaut ⟨.herabfallendeSache offen, true, true, false, false⟩ = offen ∧
    haftet1318 .wortlaut ⟨.herausgegossen true, true, true, true, false⟩ = ja ∧
    haftet1318 .rechtsprechung ⟨.herausgegossen true, true, true, true, false⟩ = nein ∧
    haftet1318 .rechtsprechung ⟨.herausgegossen false, true, true, true, false⟩ = ja ∧
    haftet1318 .wortlaut ⟨.herausgeworfen, true, false, false, true⟩ = nein ∧
    haftet1318 .wortlaut ⟨.herausgeworfen, true, true, false, false⟩ = ja ∧
    haftet1318 .rechtsprechung ⟨.herausgeworfen, true, true, true, false⟩ = ja ∧
    haftet1318 .rechtsprechung ⟨.herabfallendeSache ja, true, true, true, false⟩ = ja := by
  decide

/-! ## Haftung des Baumhalters (§ 1319b ABGB) -/

/-- Sachverhalt zu § 1319b. -/
structure Baumfall where
  /-- Ein Mensch wurde getötet oder verletzt oder eine Sache beschädigt, durch Umstürzen eines Baumes oder Herabfallen von Ästen (Abs 1). -/
  schadenDurchBaum : Bool
  /-- Der in Anspruch Genommene ist Halter des Baumes. -/
  istHalter : Bool
  /-- Eine Prüfungs- oder Sicherungsmaßnahme wurde unterlassen. -/
  massnahmeUnterlassen : Bool
  /-- Die Maßnahme war erforderlich (Abs 2: Standort und Gefahr, Größe, Wuchs, Zustand). -/
  massnahmeErforderlich : Wertung
  /-- Die Maßnahme war zumutbar (Abs 2, auch Schutzinteresse am naturbelassenen Zustand). -/
  massnahmeZumutbar : Wertung
  /-- Der Schaden wurde durch das Vernachlässigen verursacht. -/
  verursacht : Bool
  deriving DecidableEq, Repr

/-- Wurde die erforderliche Sorgfalt vernachlässigt? Eine Maßnahme wurde unterlassen, die erforderlich und zumutbar war. -/
def Baumfall.sorgfaltVernachlaessigt (b : Baumfall) : Wertung :=
  und (ofBool b.massnahmeUnterlassen) (und b.massnahmeErforderlich b.massnahmeZumutbar)

/-- § 1319b Abs 1: Haftet der Baumhalter? -/
def haftet1319b (b : Baumfall) : Wertung :=
  und (ofBool (b.schadenDurchBaum && b.istHalter && b.verursacht)) b.sorgfaltVernachlaessigt

/-- **Befund (§ 1319b Abs 1):** Der Halter haftet genau, wenn der Schaden durch den Baum entstanden ist, er Halter ist, die Sorgfalt vernachlässigt wurde und der Schaden dadurch verursacht wurde. -/
theorem haftet1319b_gdw (b : Baumfall) :
    haftet1319b b = ja ↔
      b.schadenDurchBaum = true ∧ b.istHalter = true ∧ b.verursacht = true ∧ b.sorgfaltVernachlaessigt = ja := by
  obtain ⟨a, h, u, e, z, v⟩ := b
  cases a <;> cases h <;> cases u <;> cases v <;> cases e <;> cases z <;> simp [haftet1319b, Baumfall.sorgfaltVernachlaessigt, und, ofBool]

/-- **Befund (§ 1319b Abs 2):** Sorgfalt ist nur vernachlässigt, wenn eine erforderliche und zumutbare Maßnahme unterlassen wurde; ist eine Voraussetzung verneint, ist sie nicht vernachlässigt. -/
theorem sorgfalt_nur_bei_erforderlich_und_zumutbar (b : Baumfall) :
    (b.sorgfaltVernachlaessigt = ja ↔ b.massnahmeUnterlassen = true ∧ b.massnahmeErforderlich = ja ∧ b.massnahmeZumutbar = ja) ∧
    (b.massnahmeUnterlassen = false → b.sorgfaltVernachlaessigt = nein) ∧
    (b.massnahmeErforderlich = nein → b.sorgfaltVernachlaessigt = nein) ∧
    (b.massnahmeZumutbar = nein → b.sorgfaltVernachlaessigt = nein) := by
  obtain ⟨a, h, u, e, z, v⟩ := b
  cases u <;> cases e <;> cases z <;> simp [Baumfall.sorgfaltVernachlaessigt, und, ofBool]

/-- **Befund (§ 1319b Abs 3):** Sind die übrigen Voraussetzungen erfüllt und ist die Sorgfalt unbewiesen offen, bleibt der Anspruch offen; die allgemeinen Beweislastregeln kehren nichts um. -/
theorem offene_sorgfalt_offener_anspruch (b : Baumfall) (h : b.schadenDurchBaum = true) (hh : b.istHalter = true)
    (hv : b.verursacht = true) (hs : b.sorgfaltVernachlaessigt = offen) : haftet1319b b = offen := by
  simp [haftet1319b, h, hh, hv, hs, und, ofBool]

/-- Beispiele: Unterlassene erforderliche und zumutbare Prüfung: Haftung; unzumutbar (etwa Schutzgebiet): keine; Erforderlichkeit offen: offen; Nichthalter: keine. -/
theorem baum_beispiele :
    haftet1319b ⟨true, true, true, ja, ja, true⟩ = ja ∧ haftet1319b ⟨true, true, true, ja, nein, true⟩ = nein ∧
    haftet1319b ⟨true, true, true, offen, ja, true⟩ = offen ∧ haftet1319b ⟨true, false, true, ja, ja, true⟩ = nein ∧
    haftet1319b ⟨true, true, false, ja, ja, true⟩ = nein := by
  decide

end AustrianLawLean.ABGB.WohnungBaumHaftung
