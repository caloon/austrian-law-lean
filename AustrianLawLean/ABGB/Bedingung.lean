import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Verweisnormen

/-!
# Bedingungen und Beweggrund (§§ 898, 899, 900, 901 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 898 (`NOR12018622`), § 899 (`NOR12018623`), § 900 (`NOR12018624`), § 901 (`NOR12018625`).

Zitate:
* **§ 898 ABGB:** „Verabredungen unter solchen Bedingungen, welche bey einem letzten Willen für nicht beygesetzt angesehen werden, sind ungültig.“
* **§ 899 ABGB:** „Ist die in einem Vertrage vorgeschriebene Bedingung schon vor dem Vertrage eingetroffen; so muß sie nach dem Vertrage nur dann wiederhohlet werden, wenn sie in einer Handlung dessen, der das Recht erwerben soll, besteht, und von ihm wiederhohlet werden kann.“
* **§ 900 ABGB:** „Ein unter einer aufschiebenden Bedingung zugesagtes Recht geht auch auf die Erben über.“
* **§ 901 ABGB** (Überschrift „2) Bewegungsgrund“): „Haben die Parteyen den Bewegungsgrund, oder den Endzweck ihrer Einwilligung ausdrücklich zur Bedingung gemacht; so wird der Bewegungsgrund oder Endzweck wie eine andere Bedingung angesehen. Außer dem haben dergleichen Aeußerungen auf die Gültigkeit entgeldlicher Verträge keinen Einfluß. Bey den unentgeldlichen aber sind die bey den letzten Anordnungen gegebenen Vorschriften anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §898"` (7 Treffer, alle mit Text gelesen), `"ABGB §899"` (0 Treffer), `"ABGB §900"` (1 Treffer, gelesen), `"ABGB §901"` (178 Treffer, die ersten zehn mit Text gelesen). Nicht abgefragt: die übrigen Treffer zu § 901, VwGH und VfGH.
* **§ 898, OGH RS0012728** (`ECLI:AT:OGH0002:1914:RS0012728`, zuletzt 2025): »Wird der Eintritt einer Bedingung von der Partei, zu deren Nachteil er gereichen würde, wider Treu und Glauben verhindert, so gilt die Bedingung als eingetreten.« Der Wortlaut des § 898 sagt dazu nichts; das Modell führt es als Rechtsprechungssatz (`giltAlsEingetreten`). Derselbe Satz ist zu § 897 schon in `ABGB.Verweisnormen` (`stand`) modelliert; dieses Modul ersetzt ihn nicht, sondern führt ihn mit der Grenze nach RS0012714 weiter und beweist die Übereinstimmung (`stimmt_mit_verweisnormen`).
* **§ 898, OGH RS0012714** (`ECLI:AT:OGH0002:1965:RS0012714`, zuletzt 2002): »Daß eine Person, welcher der Eintritt einer Bedingung zum Nachteil gereicht, diesen bloß fahrlässig vereitelt hat, kann nicht dazu führen, die Rechtslage so zu beurteilen, als ob die Bedingung eingetreten wäre.« Die Grenze zu RS0012728 ist die Grenze zwischen „bloß fahrlässig“ und »wider Treu und Glauben«; wo dazwischen etwa Vorsatz liegt, sagen die gelesenen Rechtssätze nichts.
* **§ 898, OGH RS0012741** (`ECLI:AT:OGH0002:1952:RS0012741`, zuletzt 1974): »Auch freiwillige Unterwerfung unter eine unerlaubte Bedingung, vor allem die des Eheverbotes nach § 700 ABGB, beseitigt nicht deren Unzulässigkeit.« **RS0024356** (`ECLI:AT:OGH0002:1953:RS0024356`): Eine Bedingung sei nur dann unmöglich, »wenn sie nach Naturgesetzen oder Rechtsgesetzen nie in Erfüllung gehen kann.« **RS0017424**, **RS0015335**, **RS0027886** (je gelesen): Schwebezustand, wirtschaftlicher Effekt der Bedingung, Gesamtungültigkeit bei unerlaubtem Rücktrittsrecht. Nicht modelliert; welche Bedingungen bei einem letzten Willen als nicht beigesetzt gelten, regeln Paragraphen außerhalb dieses Pakets, die das Modell nicht nachbildet.
* **§ 900, OGH RS0017370** (`ECLI:AT:OGH0002:1987:RS0017370`, 1 Entscheidung, 1987): Trotz § 54 Abs 2 letzter Satz GenG seien Anwartschaftsrechte auf Eigentumsübertragung gemäß § 900 ABGB vererblich. Nicht modelliert.
* **§ 901, OGH RS0017454** (`ECLI:AT:OGH0002:1982:RS0017454`, zuletzt 2026): »Das Institut des Wegfalls der Geschäftsgrundlage ist (gegenüber anderen Möglichkeiten, rechtsgeschäftliche Bindungen zu beseitigen) nur als letztes Mittel heranzuziehen.« **RS0016345** (`ECLI:AT:OGH0002:1972:RS0016345`, zuletzt 2025): »Der Wegfall der Geschäftsgrundlage berechtigt zur Anfechtung des Vertrages und führt als Rechtsfolge der Anfechtung zu seiner Aufhebung« (Rechtsfolgen nach § 877 ABGB). **RS0017593** (`ECLI:AT:OGH0002:1970:RS0017593`, zuletzt 2025): Ein Vertragspartner könne sich auf eine Änderung der Sachlage nicht berufen, wenn die Änderung keine unvorhersehbare ist, wenn also mit der Möglichkeit einer Änderung gerechnet werden musste. Siehe Spannungen.
* **§ 901, OGH RS0017524** (zuletzt 2026): Der Rückgriff auf die Lehre vom Wegfall der Geschäftsgrundlage habe dort zu unterbleiben, wo das Gesetz selbst die Auswirkungen veränderter Verhältnisse regelt (genannt §§ 948, 949 ABGB). **RS0014932** (zuletzt 2026): Der Einwand des Fehlens oder Wegfalls der Geschäftsgrundlage könne nicht auf Umstände gestützt werden, die zur Irrtumsanfechtung berechtigt hätten (siehe `ABGB.Irrtum`). **RS0000653**, **RS0017471**, **RS0012441**, **RS0014922**, **RS0014910** (je gelesen): Rentenanpassung, Konventionalstrafe bei unverschuldeter Nichterfüllung, Kausalität des Motivirrtums bei unentgeltlichen Geschäften, Geschäfts- und Motivirrtum. Nicht modelliert.

## Spannungen

* § 898 sagt „sind ungültig“, ohne zu sagen, welche Bedingungen bei einem letzten Willen als nicht beigesetzt gelten; das Modell führt diese Zuordnung als Wertung (`bedingungWieBeiLetztemWillenNichtBeigesetzt`).
* § 899: „nur dann wiederhohlet werden, wenn sie in einer Handlung dessen, der das Recht erwerben soll, besteht, und von ihm wiederhohlet werden kann“. Der Wortlaut nennt zwei Voraussetzungen, die beide vorliegen müssen; das Modell liest „und“ als Verbindung beider (`erforderlich_gdw`).
* § 901 Satz 2 und 3 beginnen mit „Außer dem“ und „Bey den unentgeldlichen aber“; ob Satz 3 nur bei Beweggründen gilt, die nicht ausdrücklich zur Bedingung gemacht wurden, ist dem Wortlaut nicht ausdrücklich zu entnehmen. Das Modell prüft die ausdrückliche Bedingung zuerst (Satz 1) und wendet Satz 2 und 3 nur sonst an (`Beweggrund.wirkung`).

### § 901: Wegfall der Geschäftsgrundlage trotz nicht ausdrücklich bedungenen Beweggrundes
**Art:** Ergänzung

**Wortlaut:** § 901 „Außer dem haben dergleichen Aeußerungen auf die Gültigkeit entgeldlicher Verträge keinen Einfluß.“ (`NOR12018625`)

**Rechtsprechung:** OGH RS0016345: »Der Wegfall der Geschäftsgrundlage berechtigt zur Anfechtung des Vertrages und führt als Rechtsfolge der Anfechtung zu seiner Aufhebung«; RS0017454: »Das Institut des Wegfalls der Geschäftsgrundlage ist (gegenüber anderen Möglichkeiten, rechtsgeschäftliche Bindungen zu beseitigen) nur als letztes Mittel heranzuziehen.«

**Modell:** Nach dem Wortlaut hat ein nicht ausdrücklich zur Bedingung gemachter Beweggrund auf die Gültigkeit eines entgeltlichen Vertrages keinen Einfluss. Die Rechtsprechung lässt über den Wegfall der Geschäftsgrundlage eine Anfechtung zu, wenn die Änderung unvorhersehbar war (RS0017593). Beide Lesarten sind als `Lesart901` geführt; sie weichen nur ab, wenn der Beweggrund nicht ausdrücklich bedungen ist und der Vertrag entgeltlich ist (`lesarten_weichen_nur_ab`). Der Rechtssatz nennt nur notwendige Voraussetzungen (unvorhersehbar, letztes Mittel); das Modell sagt daher nur „kommt in Betracht“ (`geschaeftsgrundlageKommtInBetracht`), nie „ist anfechtbar“.

## Befunde

* **§ 898: Eine Verabredung unter einer Bedingung, die bei einem letzten Willen als nicht beigesetzt gilt, ist ungültig, und zwar genau dann, wenn die Zuordnung feststeht (`ungueltig_gdw`); steht fest, dass die Bedingung nicht dazu gehört, ist § 898 nicht betroffen (`nicht_betroffen_gdw`).**
* **§ 898 (Rechtsprechung): Wer den Eintritt der Bedingung wider Treu und Glauben verhindert, bei dem gilt sie als eingetreten (`wider_treu_und_glauben_gilt_als_eingetreten`); bloße Fahrlässigkeit genügt nicht (`fahrlaessig_keine_fiktion`); ohne Verhinderung bleibt die Lage unverändert (`keine_verhinderung_unveraendert`).**
* **§ 899: Eine schon vor dem Vertrag eingetroffene Bedingung muss nach dem Vertrag genau dann wiederholt werden, wenn sie in einer Handlung dessen besteht, der das Recht erwerben soll, und von ihm wiederholt werden kann (`erforderlich_gdw`); war sie vor dem Vertrag nicht eingetroffen, trifft § 899 keine Aussage (`nicht_vorher_nicht_erfasst`).**
* **§ 900: Ein unter aufschiebender Bedingung zugesagtes Recht geht auf die Erben über (`aufschiebend_geht_ueber`); für andere Bedingungen sagt § 900 nichts, auch nicht das Gegenteil (`aufloesend_nicht_erfasst`).**
* **§ 901: Ein ausdrücklich zur Bedingung gemachter Beweggrund wirkt wie eine Bedingung (`ausdruecklich_wie_bedingung`); sonst hat er bei entgeltlichen Verträgen keinen Einfluss auf die Gültigkeit (`entgeltlich_kein_einfluss`), bei unentgeltlichen gelten die Vorschriften der letzten Anordnungen (`unentgeltlich_letzte_anordnungen`); die Lesarten weichen nur bei entgeltlichen Verträgen ohne ausdrückliche Bedingung ab (`lesarten_weichen_nur_ab`, `lesarten_beispiel`).**

**Annahmen:** (1) Ob eine Bedingung bei einem letzten Willen als nicht beigesetzt gilt, ob die Parteien den Beweggrund ausdrücklich zur Bedingung gemacht haben, ob der Vertrag entgeltlich ist und ob die Bedingung vor dem Vertrag eingetroffen ist, sind Eingaben. (2) Der Wegfall der Geschäftsgrundlage und die Vorhersehbarkeit der Änderung sind Wertungen (`ja`, `nein`, `offen`). (3) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage. (4) Welche Vorschriften „bey den letzten Anordnungen“ gelten, steht nicht im Modell; es nennt nur den Verweis (`nachLetztenAnordnungen`).

## Nicht modelliert

* § 898: Welche Bedingungen bei einem letzten Willen als nicht beigesetzt gelten (unmögliche, unerlaubte; RS0024356, RS0012741), Schwebezustand und Mitwirkungspflichten (RS0017424), Gesamtungültigkeit des Geschäfts (RS0027886).
* § 899: Was „wiederhohlet werden kann“ im Einzelnen bedeutet; keine Rechtsprechung abgefragt (0 Treffer).
* § 900: Vererblichkeit bei genossenschaftlichen Anwartschaftsrechten (RS0017370), Rechtsfolgen beim Eintritt der Bedingung.
* § 901: Die Rechtsfolgen der Anfechtung nach § 877 (`ABGB.ListFurcht`), Geschäfts- und Motivirrtum (`ABGB.Irrtum`), Rentenanpassung (RS0000653), Konventionalstrafe (RS0017471).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 898, 899, 900, 901 ABGB, OGH RS0012728, RS0012714, RS0012741 | `ungueltig_gdw`, `fahrlaessig_keine_fiktion`, `aufschiebend_geht_ueber`, `lesarten_weichen_nur_ab`

namespace AustrianLawLean.ABGB.Bedingung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Verabredung unter einer unbeachtlichen Bedingung (§ 898 ABGB) -/

/-- Wirkung von § 898 auf die Verabredung. -/
inductive Gueltigkeit where
  /-- „sind ungültig“. -/
  | ungueltig
  /-- § 898 betrifft die Verabredung nicht. -/
  | nichtBetroffen
  /-- Es hängt an der offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 898: Verabredungen unter Bedingungen, die bei einem letzten Willen für nicht beigesetzt angesehen werden, sind ungültig.
    `bedingungWieBeiLetztemWillenNichtBeigesetzt`: Die Bedingung gehört zu diesen (Wertung, Annahme 1). -/
def verabredung898 (bedingungWieBeiLetztemWillenNichtBeigesetzt : Wertung) : Gueltigkeit :=
  match bedingungWieBeiLetztemWillenNichtBeigesetzt with
  | .ja => .ungueltig
  | .nein => .nichtBetroffen
  | .offen => .offen

/-- **Befund (§ 898):** Die Verabredung ist genau dann ungültig, wenn feststeht, dass die Bedingung bei einem letzten Willen als nicht beigesetzt gilt. -/
theorem ungueltig_gdw (w : Wertung) : verabredung898 w = .ungueltig ↔ w = .ja := by
  cases w <;> simp [verabredung898]

/-- **Befund (§ 898):** § 898 betrifft die Verabredung genau dann nicht, wenn feststeht, dass die Bedingung nicht dazu gehört. -/
theorem nicht_betroffen_gdw (w : Wertung) : verabredung898 w = .nichtBetroffen ↔ w = .nein := by
  cases w <;> simp [verabredung898]

/-- Wie die Verhinderung des Bedingungseintritts durch die benachteiligte Partei beschaffen war (Rechtsprechung zu § 898). -/
inductive Verhinderung where
  /-- Die benachteiligte Partei hat den Eintritt nicht verhindert. -/
  | keine
  /-- Sie hat ihn bloß fahrlässig vereitelt (RS0012714). -/
  | blossFahrlaessig
  /-- Sie hat ihn wider Treu und Glauben verhindert (RS0012728). -/
  | widerTreuUndGlauben
  deriving DecidableEq, Repr

/-- Rechtsprechungssatz (RS0012728, RS0012714): Die Bedingung gilt als eingetreten, wenn sie eingetreten ist oder die Partei, zu deren Nachteil sie
    gereichen würde, den Eintritt wider Treu und Glauben verhindert hat; bloße Fahrlässigkeit genügt nicht. -/
def giltAlsEingetreten (tatsaechlichEingetreten : Bool) (v : Verhinderung) : Bool :=
  tatsaechlichEingetreten || v == .widerTreuUndGlauben

/-- **Rechtsprechungssatz (RS0012728):** Wider Treu und Glauben verhindert: die Bedingung gilt als eingetreten, auch wenn sie es tatsächlich nicht ist. -/
theorem wider_treu_und_glauben_gilt_als_eingetreten : giltAlsEingetreten false .widerTreuUndGlauben = true := by
  decide

/-- **Rechtsprechungssatz (RS0012714):** Bloße Fahrlässigkeit macht aus der nicht eingetretenen Bedingung keine eingetretene. -/
theorem fahrlaessig_keine_fiktion : giltAlsEingetreten false .blossFahrlaessig = false := by
  decide

/-- **Befund (Rechtsprechung zu § 898):** Ohne Verhinderung bleibt es bei der tatsächlichen Lage. -/
theorem keine_verhinderung_unveraendert (e : Bool) : giltAlsEingetreten e .keine = e := by
  cases e <;> decide

/-- **Befund (Übereinstimmung mit `ABGB.Verweisnormen`, RS0012728):** Der Satz, dass die wider Treu und Glauben verhinderte Bedingung als eingetreten gilt, ist hier und dort derselbe:
    Der Stand `eingetreten` nach `Verweisnormen.stand` (bei Verhinderung wider Treu und Glauben) gilt genau dann, wenn die Bedingung hier als eingetreten gilt. -/
theorem stimmt_mit_verweisnormen (e a : Bool) :
    (AustrianLawLean.ABGB.Verweisnormen.stand e a true = .eingetreten) ↔ giltAlsEingetreten e .widerTreuUndGlauben = true := by
  cases e <;> cases a <;> decide

/-! ## Bedingung, die schon vor dem Vertrag eingetroffen ist (§ 899 ABGB) -/

/-- Ob die Bedingung nach dem Vertrag zu wiederholen ist. -/
inductive Wiederholung where
  /-- Sie muss nach dem Vertrag wiederholt werden. -/
  | erforderlich
  /-- Sie muss nicht wiederholt werden („nur dann“ nicht erfüllt). -/
  | nichtErforderlich
  /-- Die Bedingung war nicht schon vor dem Vertrag eingetroffen: § 899 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 899: Ist die Bedingung schon vor dem Vertrag eingetroffen, so muss sie nach dem Vertrag nur dann wiederholt werden, wenn sie in einer Handlung
    dessen besteht, der das Recht erwerben soll, und von ihm wiederholt werden kann. -/
def wiederholung899 (vorDemVertragEingetroffen bestehtInHandlungDesErwerbers vonIhmWiederholbar : Bool) : Wiederholung :=
  if !vorDemVertragEingetroffen then .nichtErfasst
  else if bestehtInHandlungDesErwerbers && vonIhmWiederholbar then .erforderlich
  else .nichtErforderlich

/-- **Befund (§ 899):** Die Wiederholung ist genau dann erforderlich, wenn die Bedingung vor dem Vertrag eingetroffen ist, in einer Handlung des Erwerbers besteht
    und von ihm wiederholt werden kann. -/
theorem erforderlich_gdw (v h w : Bool) :
    wiederholung899 v h w = .erforderlich ↔ v = true ∧ h = true ∧ w = true := by
  cases v <;> cases h <;> cases w <;> simp [wiederholung899]

/-- **Befund (§ 899):** War die Bedingung nicht schon vor dem Vertrag eingetroffen, trifft § 899 keine Aussage, gleich wie die übrigen Angaben stehen. -/
theorem nicht_vorher_nicht_erfasst (h w : Bool) : wiederholung899 false h w = .nichtErfasst := by
  simp [wiederholung899]

/-- Beispiele (Grenzen beidseitig): Handlung und wiederholbar: erforderlich; Handlung, aber nicht wiederholbar: nicht erforderlich; wiederholbar, aber keine
    Handlung: nicht erforderlich; vorher nicht eingetroffen: nicht erfasst. -/
theorem wiederholung_beispiele :
    wiederholung899 true true true = .erforderlich ∧ wiederholung899 true true false = .nichtErforderlich ∧
    wiederholung899 true false true = .nichtErforderlich ∧ wiederholung899 false true true = .nichtErfasst := by
  decide

/-! ## Recht unter aufschiebender Bedingung (§ 900 ABGB) -/

/-- Art der Bedingung, unter der ein Recht zugesagt wurde. -/
inductive Bedingungsart where
  | aufschiebend
  | aufloesend
  deriving DecidableEq, Repr

/-- Ob das zugesagte Recht auf die Erben übergeht. -/
inductive Erbfolge where
  /-- „geht auch auf die Erben über“. -/
  | gehtUeber
  /-- § 900 trifft keine Aussage (nicht: es geht nicht über). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 900: Ein unter einer aufschiebenden Bedingung zugesagtes Recht geht auch auf die Erben über. -/
def erbfolge900 (b : Bedingungsart) : Erbfolge :=
  match b with
  | .aufschiebend => .gehtUeber
  | .aufloesend => .nichtErfasst

/-- **Befund (§ 900):** Ein unter aufschiebender Bedingung zugesagtes Recht geht auf die Erben über. -/
theorem aufschiebend_geht_ueber : erbfolge900 .aufschiebend = .gehtUeber := by
  decide

/-- **Befund (§ 900):** Bei einer auflösenden Bedingung sagt § 900 nichts; das ist kein Ausschluss der Vererbung. -/
theorem aufloesend_nicht_erfasst : erbfolge900 .aufloesend = .nichtErfasst ∧ erbfolge900 .aufloesend ≠ .gehtUeber := by
  decide

/-! ## Beweggrund und Endzweck (§ 901 ABGB) -/

/-- Wirkung des Beweggrundes nach § 901. -/
inductive Wirkung901 where
  /-- Satz 1: „wie eine andere Bedingung angesehen“. -/
  | wieBedingung
  /-- Satz 2: keinen Einfluss auf die Gültigkeit entgeltlicher Verträge. -/
  | keinEinflussAufGueltigkeit
  /-- Satz 3: Bei unentgeltlichen Verträgen gelten die Vorschriften der letzten Anordnungen. -/
  | nachLetztenAnordnungen
  /-- Nur in der Lesart der Rechtsprechung: Der Wegfall der Geschäftsgrundlage kommt als letztes Mittel in Betracht (RS0016345, RS0017454). -/
  | geschaeftsgrundlageKommtInBetracht
  /-- Es hängt an offenen Wertungen. -/
  | offen
  deriving DecidableEq, Repr

/-- Lesart zu § 901 Satz 2. -/
inductive Lesart901 where
  /-- Nur der Wortlaut: ein nicht ausdrücklich bedungener Beweggrund hat bei entgeltlichen Verträgen keinen Einfluss. -/
  | wortlaut
  /-- Mit der Rechtsprechung zum Wegfall der Geschäftsgrundlage (RS0016345, RS0017454, RS0017593). -/
  | mitGeschaeftsgrundlage
  deriving DecidableEq, Repr

/-- Die Lage des Beweggrundes. Keine Voreinstellungen. -/
structure Beweggrund where
  /-- Die Parteien haben den Beweggrund oder Endzweck ausdrücklich zur Bedingung gemacht. -/
  ausdruecklichZurBedingungGemacht : Bool
  /-- Der Vertrag ist entgeltlich. -/
  entgeltlich : Bool
  deriving DecidableEq, Repr

/-- § 901 mit der Lesart `l`. `wegfall`: Die Geschäftsgrundlage ist weggefallen; `unvorhersehbar`: Die Änderung war nicht vorhersehbar (beide Wertungen,
    nur in der Lesart `mitGeschaeftsgrundlage` gebraucht). Steht fest, dass die Geschäftsgrundlage nicht weggefallen oder die Änderung vorhersehbar war,
    ist das Ergebnis „kein Einfluss“, vor allen offenen Wertungen. -/
def Beweggrund.wirkung (l : Lesart901) (b : Beweggrund) (wegfall unvorhersehbar : Wertung) : Wirkung901 :=
  if b.ausdruecklichZurBedingungGemacht then .wieBedingung
  else if !b.entgeltlich then .nachLetztenAnordnungen
  else match l with
    | .wortlaut => .keinEinflussAufGueltigkeit
    | .mitGeschaeftsgrundlage =>
      match wegfall.und unvorhersehbar with
      | .ja => .geschaeftsgrundlageKommtInBetracht
      | .nein => .keinEinflussAufGueltigkeit
      | .offen => .offen

/-- **Befund (§ 901 Satz 1):** Ein ausdrücklich zur Bedingung gemachter Beweggrund wird wie eine Bedingung angesehen, in beiden Lesarten und gleich wie die übrigen Angaben stehen. -/
theorem ausdruecklich_wie_bedingung (l : Lesart901) (e : Bool) (w u : Wertung) :
    Beweggrund.wirkung l ⟨true, e⟩ w u = .wieBedingung := by
  simp [Beweggrund.wirkung]

/-- **Befund (§ 901 Satz 3):** Bei einem unentgeltlichen Vertrag ohne ausdrückliche Bedingung gelten die Vorschriften der letzten Anordnungen, in beiden Lesarten. -/
theorem unentgeltlich_letzte_anordnungen (l : Lesart901) (w u : Wertung) :
    Beweggrund.wirkung l ⟨false, false⟩ w u = .nachLetztenAnordnungen := by
  simp [Beweggrund.wirkung]

/-- **Befund (§ 901 Satz 2):** Bei einem entgeltlichen Vertrag ohne ausdrückliche Bedingung hat der Beweggrund nach dem Wortlaut keinen Einfluss auf die Gültigkeit,
    gleich wie die Wertungen stehen. -/
theorem entgeltlich_kein_einfluss (w u : Wertung) :
    Beweggrund.wirkung .wortlaut ⟨false, true⟩ w u = .keinEinflussAufGueltigkeit := by
  simp [Beweggrund.wirkung]

/-- **Befund (Lesarten zu § 901):** Die Lesarten weichen nur ab, wenn der Beweggrund nicht ausdrücklich bedungen und der Vertrag entgeltlich ist. -/
theorem lesarten_weichen_nur_ab (b : Beweggrund) (w u : Wertung)
    (h : Beweggrund.wirkung .wortlaut b w u ≠ Beweggrund.wirkung .mitGeschaeftsgrundlage b w u) :
    b.ausdruecklichZurBedingungGemacht = false ∧ b.entgeltlich = true := by
  obtain ⟨a, e⟩ := b
  cases a <;> cases e <;> simp_all [Beweggrund.wirkung]

/-- Beispiele (Grenzen beidseitig, alle Ausgänge): Ohne ausdrückliche Bedingung bei entgeltlichem Vertrag: Wortlaut kein Einfluss; mit Geschäftsgrundlage
    in Betracht bei Wegfall und Unvorhersehbarkeit, kein Einfluss bei Vorhersehbarkeit, offen bei offener Wertung (aber nein schlägt offen). -/
theorem lesarten_beispiel :
    Beweggrund.wirkung .wortlaut ⟨false, true⟩ .ja .ja = .keinEinflussAufGueltigkeit ∧
    Beweggrund.wirkung .mitGeschaeftsgrundlage ⟨false, true⟩ .ja .ja = .geschaeftsgrundlageKommtInBetracht ∧
    Beweggrund.wirkung .mitGeschaeftsgrundlage ⟨false, true⟩ .ja .nein = .keinEinflussAufGueltigkeit ∧
    Beweggrund.wirkung .mitGeschaeftsgrundlage ⟨false, true⟩ .ja .offen = .offen ∧
    Beweggrund.wirkung .mitGeschaeftsgrundlage ⟨false, true⟩ .nein .offen = .keinEinflussAufGueltigkeit ∧
    Beweggrund.wirkung .mitGeschaeftsgrundlage ⟨true, true⟩ .ja .ja = .wieBedingung ∧
    Beweggrund.wirkung .mitGeschaeftsgrundlage ⟨false, false⟩ .ja .ja = .nachLetztenAnordnungen := by
  decide

end AustrianLawLean.ABGB.Bedingung
