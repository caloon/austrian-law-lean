import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinschaftliche Verbindlichkeit und Berechtigung: teilbare und unteilbare Leistung (§§ 888, 889, 890 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 888 (`NOR12018612`), § 889 (`NOR12018613`), § 890 (`NOR12018614`). Die Gesamtschuld (§§ 891 bis 896) steht in `Solidarschuld`.

Zitate:
* **§ 888 ABGB:** „Wenn zwey oder mehrere Personen jemanden eben dasselbe Recht zu einer Sache versprechen, oder es von ihm annehmen; so wird sowohl die Forderung, als die Schuld nach den Grundsätzen der Gemeinschaft des Eigenthumes getheilt.“
* **§ 889 ABGB:** „Außer den in dem Gesetze bestimmten Fällen haftet also aus mehrern Mitschuldnern einer theilbaren Sache jeder nur für seinen Antheil, und eben so muß von mehrern Mitgenossen einer theilbaren Sache, jeder sich mit dem ihm gebührenden Theile begnügen.“
* **§ 890 ABGB:** „Betrifft es hingegen untheilbare Sachen; so kann ein Gläubiger, wenn er der einzige ist, solche von einem jeden Mitschuldner fordern. Wenn aber mehrere Gläubiger und nur Ein Schuldner da sind; so ist dieser die Sache einem einzelnen Mitgläubiger, ohne Sicherstellung heraus zu geben, nicht verpflichtet; er kann auf die Uebereinkunft aller Mitgläubiger dringen, oder die gerichtliche Verwahrung der Sache verlangen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, jeweils die ersten zehn Treffer mit Text gelesen: `ris.py judikatur "ABGB §888"` (34 Treffer), `"ABGB §889"` (26 Treffer), `"ABGB §890"` (37 Treffer). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 888, OGH RS0013158** (`ECLI:AT:OGH0002:1976:RS0013158`, 6 Entscheidungen, zuletzt 2026): »Hingegen regeln die §§ 888 - 896 ABGB primär die durch eine Mehrheit von Subjekten in Schuldverhältnissen herbeigeführten Rechtsbeziehungen.« Weiter: Die Bestimmungen der §§ 825 bis 858 seien auf die Gemeinschaft dinglicher Rechte beschränkt, von Ausnahmen abgesehen. Das Modell setzt § 888 nur um, wo die Teilung nach den Grundsätzen der Eigentumsgemeinschaft den Betrag ergibt (`anteilCent`).
* **§ 888, OGH RS0013931** (`ECLI:AT:OGH0002:1977:RS0013931`, 9 Entscheidungen, zuletzt 2025): »Das mehrgliedrige Schuldverhältnis ist idR unteilbar. Teilbar wird es nur, wenn alle daraus entspringenden Rechte in gleicher Weise teilbar sind und wenn dem Willen beider Parteien eine Teilung durch Ausscheiden einzelner Genossen entspricht.« Siehe Spannungen.
* **§ 888, OGH RS0000451** (`ECLI:AT:OGH0002:1976:RS0000451`, 7 Entscheidungen, zuletzt 2026): Bei einer Verurteilung mehrerer Verpflichteter nicht ausdrücklich zur ungeteilten Hand könne gegen den einzelnen nur zur Hereinbringung des auf ihn entfallenden Kopfteiles Exekution geführt werden. **RS0118661** (`ECLI:AT:OGH0002:2003:RS0118661`, 4 Entscheidungen, zuletzt 2016): Sind zwei oder mehr Personen zur selben Leistung verpflichtet und auf dasselbe Gläubigerinteresse gerichtet, so entstehe eine Gesamtschuld (siehe `Solidarschuld`).
* **§ 888, OGH RS0013417, RS0017309, RS0025098, RS0013925, RS0014197, RS0107125** (je gelesen): Rechtsbehelfe des Teilhabers (RS0013417), Auflösung eines Dauerschuldverhältnisses bei Personenmehrheit (RS0017309, RS0025098, RS0107125), Gestaltungsrechte (RS0013925), Verzicht gegenüber dem Haftpflichtversicherer (RS0014197). Nicht modelliert.
* **§ 889, OGH RS0013214** (`ECLI:AT:OGH0002:1968:RS0013214`, 36 Entscheidungen, zuletzt 2026): »Bei der Verfolgung teilbarer Ansprüche ist jeder Miteigentümer einer Liegenschaft auf die Geltendmachung seines Anteiles beschränkt. Zu den teilbaren Ansprüchen zählen Schadenersatzansprüche in Geld.« **RS0017289** (`ECLI:AT:OGH0002:1969:RS0017289`, 8 Entscheidungen, zuletzt 2023): Nach § 889 müsse sich »außer den im Gesetz bestimmten Fällen bei einer teilbaren Sache jeder mit dem ihm gebührenden Teil begnügen«, bei teilbarer Leistung liege grundsätzlich keine Gesamthandforderung vor. Das ist die Wirkung `nurAnteil`.
* **§ 889, OGH RS0017293** (`ECLI:AT:OGH0002:1982:RS0017293`, 6 Entscheidungen, zuletzt 2023): Die Teilbarkeit richte sich nach dem Willen beider Parteien; die Erfüllung sei teilbar, wenn die Partei den Vertrag auch über einen Teil für entsprechend geringere Gegenleistung unter sonst gleichen Bedingungen geschlossen hätte. Das Modell nimmt `teilbar` als Tatsache.
* **§ 889, OGH RS0017118, RS0017291, RS0017296, RS0115596, RS0000618, RS0058568** (je gelesen): Teilbarkeit des Schadenersatzes (RS0017118), Räumungsklage gegen mehrere Mitmieter (RS0017291), Aufwand des Mieters (RS0017296), Exekution (RS0115596), Unterhaltsbetrag (RS0000618), Kostenersatz (RS0058568). Nicht modelliert.
* **§ 890, OGH RS0017321** (`ECLI:AT:OGH0002:1977:RS0017321`, 18 Entscheidungen, zuletzt 2019): »Bei Gesamthandforderungen kann, falls keine gegenteilige Vereinbarung besteht, die Leistung nur an alle erfolgen«; bei Übereinkunft aller an einen Gläubiger, mangels einer solchen etwa durch gerichtliche Hinterlegung. Das entspricht Satz 2.
* **§ 890, OGH RS0013874** (`ECLI:AT:OGH0002:1976:RS0013874`, 20 Entscheidungen, zuletzt 2021): »Forderungen einer Gemeinschaft sind in Verbindung mit § 848 ABGB Gesamthandforderungen iS § 890 ABGB (SZ 36/100). Eine Gesamtforderung iS § 892 ABGB ist nur bei ausdrücklicher Vereinbarung anzunehmen.« **RS0017312** (`ECLI:AT:OGH0002:1981:RS0017312`, 7 Entscheidungen, zuletzt 2026): Bei Gesamthandgläubigerschaft müsse ein Gestaltungsrecht von allen Gläubigern gemeinsam ausgeübt werden. Gestaltungsrechte sind nicht modelliert.
* **§ 890, OGH RS0013213, RS0133090, RS0124334, RS0017326, RS0017330** (je gelesen): Mängelbehebungskosten bei Miteigentum (RS0013213), Aktivlegitimation (RS0133090), Unterlassungsklage gegen Miteigentümer (RS0124334), Forderungen der Gesellschaft bürgerlichen Rechts (RS0017326, RS0017330). Nicht modelliert.

## Spannungen

* § 888 sagt, Forderung und Schuld würden „nach den Grundsätzen der Gemeinschaft des Eigenthumes getheilt“. Nach OGH RS0013931 ist das mehrgliedrige Schuldverhältnis im Regelfall unteilbar und wird nur unter den dort genannten Voraussetzungen teilbar. Das Modell führt die Teilbarkeit als Tatsache `teilbar` und entscheidet nicht, ob § 888 oder diese Regel den Ausgangspunkt bildet; ob eine Divergenz zwischen Wortlaut und Rechtsprechung besteht, wurde nicht untersucht.
* § 890 Satz 1 nennt „ein Gläubiger, wenn er der einzige ist“; Satz 2 „mehrere Gläubiger und nur Ein Schuldner“. Für mehrere Gläubiger und mehrere Schuldner bei unteilbarer Sache sagen die Paragrafen nichts; das Modell nennt das `nichtGeregelt`.

## Befunde

* **§ 888: Die Anteile sind ganzzahlig abgerundet; zwei Anteile, die zusammen die Summe ergeben, verteilen höchstens den Gesamtbetrag (`zwei_anteile_hoechstens_gesamt`); bei gleichen Anteilen sind die Teile gleich (`gleiche_anteile`); Beispiel (`anteil_beispiel`).**
* **§ 889: Bei teilbarer Sache haftet jeder nur für seinen Anteil, außer in gesetzlich bestimmten Fällen (`teilbar_nur_anteil`).**
* **§ 890 Satz 1: Bei unteilbarer Sache kann der einzige Gläubiger sie von jedem Mitschuldner fordern (`einziger_glaeubiger`).**
* **§ 890 Satz 2: Bei mehreren Gläubigern und einem Schuldner muss er nur gegen Sicherstellung oder Übereinkunft herausgeben (`mehrere_glaeubiger`, `ohne_sicherstellung_keine_pflicht`).**
* **Grenze: Bei unteilbarer Sache, mehreren Gläubigern und mehreren Schuldnern sagen die §§ 889 und 890 nichts (`mehrere_beide_nicht_geregelt`).**
* **Nicht-Leerheit:** `wirkung_beispiele` (alle fünf Ausgänge).

**Annahmen:** (1) Ob die Sache teilbar ist, ob ein gesetzlicher Sonderfall vorliegt und die Zahl der Gläubiger und Schuldner, sind Tatsachen und Eingaben. (2) Die Anteile selbst bestimmt die Gemeinschaft, nicht § 888; sie sind Eingaben (`gewicht`, `summe`). (3) § 888 sagt nicht, wer einen Rest trägt; das Modell rundet ab und lässt den Rest unverteilt. (4) „Sicherstellung“ und ‚Übereinkunft aller Mitgläubiger‘ sind Tatsachen, nicht Wertungen.

## Nicht modelliert

* § 888: Bestimmung der Anteile nach den Grundsätzen der Gemeinschaft des Eigentums (§§ 825 ff), Gestaltungsrechte bei mehrgliedrigen Schuldverhältnissen (RS0013925, RS0013931), Exekution (RS0000451).
* § 889: die gesetzlich bestimmten Sonderfälle, Teilbarkeit nach dem Parteiwillen (RS0017293), Schadenersatz (RS0013214).
* § 890: Gesamthandforderungen und Gesellschaft bürgerlichen Rechts (RS0013874, RS0017326), gerichtliche Verwahrung, Hinterlegung (RS0017321).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 888, 889, 890 ABGB, OGH RS0013931, RS0013214, RS0017321 | `zwei_anteile_hoechstens_gesamt`, `teilbar_nur_anteil`, `mehrere_glaeubiger`, `mehrere_beide_nicht_geregelt`

namespace AustrianLawLean.ABGB.Teilschuld

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Teilung von Forderung und Schuld (§§ 888 bis 890 ABGB) -/

/-- Der Anteil einer Person an einem teilbaren Geldbetrag in Cent, nach „den Grundsätzen der Gemeinschaft des Eigenthumes“ (§ 888):
    `gewicht` ist ihr Anteil, `summe` die Summe aller Anteile (Eingaben; die Anteile selbst bestimmt die Gemeinschaft, nicht § 888).
    Ganzzahlig abgerundet; § 888 sagt nicht, wer einen Rest trägt. -/
def anteilCent (gesamtCent gewicht summe : Nat) : Nat := gesamtCent * gewicht / summe

/-- **Befund (§ 888):** Bei gleichen Anteilen sind die Teile gleich. -/
theorem gleiche_anteile (g n : Nat) : anteilCent g 1 n = g / n := by
  simp [anteilCent]

/-- **Befund (§ 888):** Zwei Anteile, die zusammen die Summe ergeben, verteilen höchstens den Gesamtbetrag (der Rest bleibt unverteilt). -/
theorem zwei_anteile_hoechstens_gesamt (g a b : Nat) (hs : 0 < a + b) :
    anteilCent g a (a + b) + anteilCent g b (a + b) ≤ g := by
  unfold anteilCent
  have h1 : g * a / (a + b) * (a + b) ≤ g * a := Nat.div_mul_le_self _ _
  have h2 : g * b / (a + b) * (a + b) ≤ g * b := Nat.div_mul_le_self _ _
  have h3 : (g * a / (a + b) + g * b / (a + b)) * (a + b) ≤ g * (a + b) := by
    calc (g * a / (a + b) + g * b / (a + b)) * (a + b)
        = g * a / (a + b) * (a + b) + g * b / (a + b) * (a + b) := Nat.add_mul _ _ _
      _ ≤ g * a + g * b := Nat.add_le_add h1 h2
      _ = g * (a + b) := (Nat.mul_add _ _ _).symm
  exact Nat.le_of_mul_le_mul_right h3 hs

/-- **Befund (§ 888), Beispiel:** Zwei Drittel und ein Drittel von 100 Cent: 66 und 33, ein Cent bleibt offen. -/
theorem anteil_beispiel : anteilCent 100 2 3 = 66 ∧ anteilCent 100 1 3 = 33 ∧ anteilCent 100 1 2 = 50 := by decide

/-- Die Lage mehrerer Mitschuldner oder Mitgläubiger. Keine Voreinstellungen. -/
structure Lage where
  /-- Die Sache oder Leistung ist teilbar. -/
  teilbar : Bool
  /-- Ein gesetzlich bestimmter Sonderfall liegt vor (§ 889: „Außer den in dem Gesetze bestimmten Fällen“). -/
  gesetzlicherSonderfall : Bool
  /-- Zahl der Gläubiger. -/
  glaeubiger : Nat
  /-- Zahl der Schuldner. -/
  schuldner : Nat
  deriving DecidableEq, Repr

/-- Wirkung nach den §§ 889 und 890. -/
inductive Wirkung where
  /-- § 889: Jeder haftet nur für seinen Anteil; jeder Mitgenosse muss sich mit seinem Teil begnügen. -/
  | nurAnteil
  /-- § 889: Ein gesetzlich bestimmter Fall geht vor; die Wirkung folgt aus dem Gesetz. -/
  | gesetzlichAnders
  /-- § 890 Satz 1: Der einzige Gläubiger kann die unteilbare Sache von jedem Mitschuldner fordern. -/
  | ganzeSacheVonJedemMitschuldner
  /-- § 890 Satz 2: Mehrere Gläubiger und ein Schuldner: Der Schuldner muss an einen einzelnen Mitgläubiger nicht ohne Sicherstellung
      herausgeben; er kann auf die Übereinkunft aller Mitgläubiger dringen oder die gerichtliche Verwahrung verlangen. -/
  | herausgabeNurMitSicherstellung
  /-- Die §§ 889 und 890 sagen nichts (unteilbare Sache bei mehreren Gläubigern und mehreren Schuldnern, oder keine Gläubiger oder Schuldner). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- §§ 889 und 890. -/
def Lage.wirkung (l : Lage) : Wirkung :=
  if l.teilbar then (if l.gesetzlicherSonderfall then .gesetzlichAnders else .nurAnteil)
  else if l.glaeubiger = 1 && 1 ≤ l.schuldner then .ganzeSacheVonJedemMitschuldner
  else if 2 ≤ l.glaeubiger && l.schuldner = 1 then .herausgabeNurMitSicherstellung
  else .nichtGeregelt

/-- **Befund (§ 889):** Bei teilbarer Sache haftet jeder nur für seinen Anteil, außer in gesetzlich bestimmten Fällen. -/
theorem teilbar_nur_anteil (g n : Nat) :
    (Lage.mk true false g n).wirkung = .nurAnteil ∧ (Lage.mk true true g n).wirkung = .gesetzlichAnders := by
  simp [Lage.wirkung]

/-- **Befund (§ 890 Satz 1):** Bei unteilbarer Sache kann der einzige Gläubiger sie von jedem Mitschuldner fordern. -/
theorem einziger_glaeubiger (s : Bool) (n : Nat) (h : 1 ≤ n) : (Lage.mk false s 1 n).wirkung = .ganzeSacheVonJedemMitschuldner := by
  simp [Lage.wirkung, h]

/-- **Befund (§ 890 Satz 2):** Bei unteilbarer Sache, mehreren Gläubigern und einem Schuldner muss er nur gegen Sicherstellung oder Übereinkunft herausgeben. -/
theorem mehrere_glaeubiger (s : Bool) (g : Nat) (h : 2 ≤ g) : (Lage.mk false s g 1).wirkung = .herausgabeNurMitSicherstellung := by
  have : g ≠ 1 := by omega
  simp [Lage.wirkung, h, this]

/-- **Befund (§§ 889, 890, Grenze):** Bei unteilbarer Sache, mehreren Gläubigern und mehreren Schuldnern sagen die §§ 889 und 890 nichts. -/
theorem mehrere_beide_nicht_geregelt : (Lage.mk false false 2 2).wirkung = .nichtGeregelt := by decide

/-- § 890 Satz 2: Muss der Schuldner an einen einzelnen Mitgläubiger leisten? Nur, wenn dieser Sicherstellung leistet (oder alle Mitgläubiger
    übereinkommen); sonst nicht. -/
def mussAnEinzelnenLeisten (sicherstellung uebereinkunftAller : Bool) : Bool := sicherstellung || uebereinkunftAller

/-- **Befund (§ 890 Satz 2):** Ohne Sicherstellung und ohne Übereinkunft aller Mitgläubiger muss der Schuldner nicht an einen einzelnen leisten. -/
theorem ohne_sicherstellung_keine_pflicht : mussAnEinzelnenLeisten false false = false ∧ mussAnEinzelnenLeisten true false = true ∧
    mussAnEinzelnenLeisten false true = true := by decide

/-- Beispiele (alle Ausgänge). -/
theorem wirkung_beispiele :
    (Lage.mk true false 1 3).wirkung = .nurAnteil ∧ (Lage.mk true true 1 3).wirkung = .gesetzlichAnders ∧
    (Lage.mk false false 1 3).wirkung = .ganzeSacheVonJedemMitschuldner ∧ (Lage.mk false false 3 1).wirkung = .herausgabeNurMitSicherstellung ∧
    (Lage.mk false false 0 1).wirkung = .nichtGeregelt := by
  decide

end AustrianLawLean.ABGB.Teilschuld
