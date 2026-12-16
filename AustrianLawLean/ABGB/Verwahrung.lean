import AustrianLawLean.Grundlagen.Wertung

/-!
# Verwahrungsvertrag: Entstehung, Stellung des Verwahrers, Gebrauchsgestattung, Gewalthaber, Sequester und Lohn (§§ 957–960, 968, 969 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 957 (`NOR12018683`), § 958 (`NOR12018684`), § 959 (`NOR12018685`), § 960 (`NOR12018686`), § 968 (`NOR12018694`), § 969 (`NOR12018695`). Die Pflichten und die Haftung des Verwahrers (§§ 961 bis 967) stehen in `VerwahrungHaftung`, die Gastaufnahme (§§ 970 bis 970c) in `Gastaufnahme`.

Zitate:
* **§ 957 ABGB:** „Wenn jemand eine fremde Sache in seine Obsorge übernimmt; so entsteht ein Verwahrungsvertrag. Das angenommene Versprechen, eine fremde, noch nicht übergebene Sache in die Obsorge zu übernehmen, macht zwar den versprechenden Theil verbindlich; es ist aber noch kein Verwahrungsvertrag.“
* **§ 958 ABGB:** „Durch den Verwahrungsvertrag erwirbt der Uebernehmer weder Eigenthum, noch Besitz, noch Gebrauchsrecht; er ist bloßer Inhaber mit der Pflicht, die ihm anvertraute Sache vor Schaden zu sichern.“
* **§ 959 ABGB:** „Wird dem Verwahrer auf sein Verlangen, oder durch freywilliges Anerbiethen des Hinterlegers der Gebrauch gestattet; so hört im ersten Falle der Vertrag gleich nach der Verwilligung; im zweyten aber von dem Augenblicke, da das Anerbiethen angenommen, oder von der hinterlegten Sache wirklich Gebrauch gemacht worden ist, auf, ein Verwahrungsvertrag zu seyn; er wird bey verbrauchbaren Sachen in einen Darleihens-, bey unverbrauchbaren in einen Leihvertrag umgeändert, und es treten die damit verbundenen Rechte und Pflichten ein.“
* **§ 960 ABGB:** „Es können bewegliche und unbewegliche Sachen in Obsorge gegeben werden. Wird aber dem Uebernehmer zugleich ein anderes, auf die anvertraute Sache sich beziehendes, Geschäft aufgetragen; so wird er als ein Gewalthaber angesehen.“
* **§ 968 ABGB:** „Wird eine in Anspruch genommene Sache von den streitenden Parteyen oder vom Gerichte jemanden in Verwahrung gegeben; so heißt der Verwahrer, Sequester. Die Rechte und Verbindlichkeiten des Sequesters werden nach den hier festgesetzten Grundsätzen beurtheilt.“
* **§ 969 ABGB:** „Ein Lohn kann für die Aufbewahrung nur dann gefordert werden, wenn er ausdrücklich, oder nach dem Stande des Aufbewahrers stillschweigend bedungen worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text: § 957 (67 Treffer), § 959 (24 Treffer), § 968 (11 Treffer): je die ersten zehn gelesen. § 958 (1 Treffer), § 960 (2 Treffer), § 969 (2 Treffer): alle gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 957, OGH RS0020776** (`ECLI:AT:OGH0002:1923:RS0020776`): »Zum Zustandekommen eines Verwahrungsvertrages ist die Übergabe und Übernahme der Sache erforderlich.« **RS0025249** (`ECLI:AT:OGH0002:1951:RS0025249`): »Der Verwahrungsvertrag ist Realvertrag und kommt erst durch die Übergabe zustande«. Das Modell führt dies als Eingabe `inObsorgeUebernommen`.
* **§ 957, OGH RS0019368** (`ECLI:AT:OGH0002:1975:RS0019368`): »Entgeltlichkeit ist keine Voraussetzung für das Zustandekommen eines Verwahrungsvertrages.« Wesentlich sei die, auch konkludent, erklärte Übernahme der Obsorgepflicht. **RS0112642** (`ECLI:AT:OGH0002:1999:RS0112642`): Wer bloß die Benützung eines Raumes oder Grundstückes zum Abstellen gestattet, sei nicht Verwahrer; auch bei bloßen Gefälligkeitsverhältnissen liege kein Verwahrungsvertrag vor. **RS0019366**: Die Obsorge umfasse auch positive Handlungen, die zur Erhaltung der Sache erforderlich sind. **RS0019347**: Wartung und Pflege eines Tieres falle unter den Begriff der Obsorge. Die Abgrenzung im Einzelfall ist nicht modelliert.
* **§ 957, OGH RS0019334, RS0005228, RS0019228, RS0019243, RS0004000, RS0134292, RS0019378** (je gelesen): konkludenter Verwahrungsvertrag und Ablegeeinrichtungen (RS0019334), Safe- und Schrankfachvertrag (RS0005228, RS0019228, RS0019243, RS0004000), Kautionen (RS0134292), Werkvertrag und Nebenpflicht zur Verwahrung (RS0019378). Nicht modelliert.
* **§ 958, OGH RS0019197** (`ECLI:AT:OGH0002:1970:RS0019197`): Durch die Übernahme der Obsorge gegen Entrichtung der Parkplatzgebühr und durch die Herstellung eines Naheverhältnisses sei ein Verwahrungsvertrag zustande gekommen; »Eine einseitige allgemeine Ablehnung der Haftung durch den Verwahrer ist wirkungslos.«
* **§ 959, OGH RS0011179** (`ECLI:AT:OGH0002:1956:RS0011179`): »Sparkasseneinlagen sind unregelmäßige Verwahrungsverträge, bei denen der Verwahrer Eigentümer wird.« **RS0018918**: Ein Guthaben, das im Rahmen eines unregelmäßigen Verwahrungsvertrages (§ 959) in das Eigentum der Bank übergegangen war. **RS0010942** (`ECLI:AT:OGH0002:1974:RS0010942`): Bei einer Barkaution sei das pignus irregulare der Regelfall. Der unregelmäßige Verwahrungsvertrag über vertretbare Sachen ist nicht modelliert; das Modell folgt dem Wortlaut (Darlehen bei verbrauchbaren Sachen).
* **§ 960, OGH RS0024565** (`ECLI:AT:OGH0002:1951:RS0024565`): »Der Mandatar hat hinsichtlich der ihm von seinem Auftraggeber übergebenen Gelder zugleich die Stellung eines Verwahrers.« **RS0057168**: »Eine Verwaltervollmacht ist vom Verwahrungsvertrag im allgemeinen nicht umfaßt.«
* **§ 968, OGH RS0004422** (`ECLI:AT:OGH0002:1954:RS0004422`): Der nach § 349 EO bestellte Verwahrer habe die Stellung eines Sequesters im Sinne des § 968 ABGB, dessen Rechte und Verbindlichkeiten nach den Grundsätzen des Verwahrungsvertrages zu beurteilen sind. **RS0057122**: »Aufgabe des Sequesters ist es, die Sache bis zur Entscheidung des Gerichtes zu verwahren«. **RS0057157**: Bestellung eines Erbanwärters zum Sequester verbiete sich, außer bei Zustimmung aller Beteiligten. **RS0003682**: § 968 gelte »zufolge Analogie zu § 259 EO« auch für den nach § 349 EO bestellten Verwahrer (Analogie). **RS0003712**, **RS0003662**, **RS0004426**, **RS0007774**, **RS0008040**, **RS0004438**: gerichtlicher Verwahrer und Nachlassverwaltung (je gelesen). Nicht modelliert.
* **§ 969, OGH RS0019085** (`ECLI:AT:OGH0002:1961:RS0019085`): »Ein Kaufmann kann auch ohne besondere Vereinbarung ein Lagergeld für die von ihm dem Käufer verkauften und von diesem zwar übernommenen, aber nicht abgeholten Waren verlangen.« **RS0004438**: Bei Verwahrung durch einen gewerbsmäßigen Unternehmer hätten sich die Kosten »im Rahmen der ortsüblichen Sätze« zu halten. Das Modell folgt dem Wortlaut und rechnet die Höhe nicht.

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 957: Der Wortlaut sagt „in seine Obsorge übernimmt“; die Rechtsprechung verlangt Übergabe und Übernahme (RS0020776, RS0025249). Das Modell führt beides als einen Tatbestand (`inObsorgeUebernommen`).
* § 959: „gleich nach der Verwilligung“ lässt offen, ob das Ende der Verwahrung auf den Augenblick der Verwilligung fällt oder knapp danach; das Modell setzt den Tag der Verwilligung. Bei dem Anerbieten des Hinterlegers endet die Verwahrung „von dem Augenblicke, da das Anerbiethen angenommen, oder von der hinterlegten Sache wirklich Gebrauch gemacht worden ist“; das Modell nimmt das frühere der beiden Ereignisse.
* § 959: Der Wortlaut macht aus der Verwahrung bei verbrauchbaren Sachen ein Darlehen; RS0011179 und RS0010942 behandeln Einlagen und Barkautionen als „unregelmäßige Verwahrung“ beziehungsweise „pignus irregulare“. Wann welche Einordnung gilt, ist nicht modelliert.
* § 960: „ein anderes, auf die anvertraute Sache sich beziehendes, Geschäft“; was sich auf die Sache bezieht, ist als Eingabe `bezogenAufSache` geführt und nicht näher bestimmt.
* § 969: „nach dem Stande des Aufbewahrers stillschweigend bedungen“ ist als Wertung geführt. Das Gesetz sagt, ein Lohn könne „nur dann“ gefordert werden; ob jede Vereinbarung ausreicht, bleibt dem Vertragsrecht überlassen.

## Befunde

* **§ 957: Ein Verwahrungsvertrag entsteht genau dann, wenn jemand eine fremde Sache in seine Obsorge übernimmt (`verwahrungsvertrag_gdw`); ein angenommenes Versprechen, eine noch nicht übergebene Sache zu übernehmen, verbindet, ist aber noch kein Verwahrungsvertrag (`versprechen_kein_vertrag`); ohne fremde Sache trifft § 957 keine Aussage (`eigene_sache_nicht_erfasst`).**
* **§ 958: Der Verwahrer erwirbt weder Eigentum noch Besitz noch Gebrauchsrecht und ist bloßer Inhaber (`verwahrer_bloss_inhaber`).**
* **§ 959: Bei Gestattung auf Verlangen des Verwahrers endet die Verwahrung mit der Verwilligung, bei Anerbieten des Hinterlegers mit dem früheren von Annahme und tatsächlichem Gebrauch (`ende_verlangen`, `ende_anerbieten_frueher`); verbrauchbare Sachen werden zum Darlehen, unverbrauchbare zur Leihe (`umwandlung_gdw`); ohne Gestattung oder Gebrauch bleibt die Verwahrung (`ohne_ereignis_bleibt_verwahrung`).**
* **§ 960: Bewegliche und unbewegliche Sachen können in Obsorge gegeben werden (`sachen_in_obsorge`); ein zugleich aufgetragenes, auf die Sache bezogenes Geschäft macht den Übernehmer zum Gewalthaber, sonst bleibt er Verwahrer (`gewalthaber_gdw`).**
* **§ 968: Wer eine in Anspruch genommene Sache von den streitenden Parteien oder vom Gericht in Verwahrung hat, heißt Sequester (`sequester_gdw`).**
* **§ 969: Ein Lohn kann gefordert werden, wenn er ausdrücklich bedungen ist, gleich wie die Wertung steht (`ausdruecklich_lohn`); sonst folgt er der Wertung des Standes (`ohne_abrede_folgt_stand`).**

**Annahmen:** (1) Ob die Sache fremd ist, ob sie in Obsorge übernommen wurde, ob ein Versprechen angenommen wurde, die Tage der Verwilligung, der Annahme und des Gebrauchs, ob die Sache verbrauchbar ist, ob ein Geschäft zugleich aufgetragen wurde, wer die Sache in Verwahrung gegeben hat und ob ein Lohn ausdrücklich bedungen wurde, sind Tatsachen und Eingaben. (2) „Nach dem Stande des Aufbewahrers stillschweigend bedungen“ ist eine Wertung (`ja`, `nein`, `offen`). (3) Tage als Zahl; ein Tag, der auf zwei Ereignisse fällt, zählt einmal. (4) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 957: Abgrenzung der Obsorge im Einzelfall (RS0019347, RS0019366, RS0112642), Schrankfach- und Safevertrag (RS0005228, RS0019228), konkludenter Vertrag (RS0019334), Kautionen (RS0134292).
* § 958: die Haftung bei Parkplatz und Garage (RS0019197), Besitz- und Eigentumsfragen im Einzelfall.
* § 959: der unregelmäßige Verwahrungsvertrag (RS0011179, RS0018918), Pfandrecht an Geld (RS0010942), die Darlehens- und Leihregeln selbst (§§ 983 ff, § 971, siehe `Leihvertrag`).
* § 960: Verwaltervollmacht (RS0057168), Stellung des Mandatars (RS0024565), die Regeln über den Gewalthaber.
* § 968: gerichtliche Verwahrung und Nachlassverwaltung (RS0003712, RS0003662, RS0007774), Bestellungsverbote (RS0057157), Analogie zu § 349 EO (RS0003682).
* § 969: Höhe des Lohns, Lagergeld (RS0019085, RS0004438).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 957 bis 960, 968, 969 ABGB, OGH RS0020776, RS0025249 | `verwahrungsvertrag_gdw`, `umwandlung_gdw`, `ohne_abrede_folgt_stand`

namespace AustrianLawLean.ABGB.Verwahrung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Der Verwahrungsvertrag (§ 957 ABGB) -/

/-- Die Lage bei der Übernahme einer Sache (§ 957). Keine Voreinstellungen. -/
structure Uebernahme where
  /-- Die Sache ist fremd. -/
  fremdeSache : Bool
  /-- Die Sache wurde übergeben und in die Obsorge übernommen (RS0020776, RS0025249). -/
  inObsorgeUebernommen : Bool
  /-- Das Versprechen, die Sache in Obsorge zu übernehmen, wurde angenommen. -/
  versprechenAngenommen : Bool
  deriving DecidableEq, Repr

/-- Einordnung nach § 957. -/
inductive Einordnung957 where
  /-- „so entsteht ein Verwahrungsvertrag“. -/
  | verwahrungsvertrag
  /-- Das angenommene Versprechen macht den Versprechenden verbindlich, ist aber noch kein Verwahrungsvertrag. -/
  | verbindlichesVersprechenKeinVertrag
  /-- § 957 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 957: Wenn jemand eine fremde Sache in seine Obsorge übernimmt, entsteht ein Verwahrungsvertrag. Das angenommene Versprechen, eine
    fremde, noch nicht übergebene Sache in die Obsorge zu übernehmen, macht den Versprechenden verbindlich, ist aber noch kein
    Verwahrungsvertrag. -/
def Uebernahme.einordnung (u : Uebernahme) : Einordnung957 :=
  if !u.fremdeSache then .nichtErfasst
  else if u.inObsorgeUebernommen then .verwahrungsvertrag
  else if u.versprechenAngenommen then .verbindlichesVersprechenKeinVertrag
  else .nichtErfasst

/-- **Befund (§ 957 Satz 1):** Ein Verwahrungsvertrag entsteht genau dann, wenn eine fremde Sache in die Obsorge übernommen wird. -/
theorem verwahrungsvertrag_gdw (u : Uebernahme) :
    u.einordnung = .verwahrungsvertrag ↔ u.fremdeSache = true ∧ u.inObsorgeUebernommen = true := by
  obtain ⟨a, b, c⟩ := u
  cases a <;> cases b <;> cases c <;> simp [Uebernahme.einordnung]

/-- **Befund (§ 957 Satz 2):** Ein angenommenes Versprechen, eine noch nicht übergebene Sache zu übernehmen, ist kein Verwahrungsvertrag. -/
theorem versprechen_kein_vertrag :
    (Uebernahme.mk true false true).einordnung = .verbindlichesVersprechenKeinVertrag := by
  decide

/-- **Befund (§ 957, Grenze):** Bei einer eigenen Sache trifft § 957 keine Aussage. -/
theorem eigene_sache_nicht_erfasst (b c : Bool) : (Uebernahme.mk false b c).einordnung = .nichtErfasst := by
  simp [Uebernahme.einordnung]

/-! ## Stellung des Verwahrers (§ 958 ABGB) -/

/-- Die Rechte des Verwahrers an der Sache nach § 958. -/
structure Stellung958 where
  /-- Eigentum. -/
  eigentum : Bool
  /-- Besitz. -/
  besitz : Bool
  /-- Gebrauchsrecht. -/
  gebrauchsrecht : Bool
  /-- „bloßer Inhaber“. -/
  inhaber : Bool
  deriving DecidableEq, Repr

/-- § 958: Durch den Verwahrungsvertrag erwirbt der Übernehmer weder Eigentum noch Besitz noch Gebrauchsrecht; er ist bloßer Inhaber. -/
def stellungVerwahrer : Stellung958 := ⟨false, false, false, true⟩

/-- **Befund (§ 958):** Der Verwahrer ist bloßer Inhaber ohne Eigentum, Besitz und Gebrauchsrecht. -/
theorem verwahrer_bloss_inhaber :
    stellungVerwahrer.eigentum = false ∧ stellungVerwahrer.besitz = false ∧ stellungVerwahrer.gebrauchsrecht = false ∧
      stellungVerwahrer.inhaber = true := by
  decide

/-! ## Gebrauch durch den Verwahrer (§ 959 ABGB) -/

/-- Wer die Gestattung des Gebrauchs ausgelöst hat. -/
inductive Veranlassung where
  /-- Der Verwahrer verlangt den Gebrauch, der Hinterleger verwilligt ihn. -/
  | verwahrerVerlangt
  /-- Der Hinterleger bietet den Gebrauch freiwillig an. -/
  | hinterlegerBietetAn
  deriving DecidableEq, Repr

/-- Die Lage bei der Gestattung des Gebrauchs (§ 959). Tage als Zahl. Keine Voreinstellungen. -/
structure Gebrauchsgestattung where
  /-- Wer die Gestattung ausgelöst hat. -/
  veranlassung : Veranlassung
  /-- Tag der Verwilligung (bei Verlangen des Verwahrers). -/
  tagVerwilligung : Nat
  /-- Tag der Annahme des Anerbietens, falls angenommen. -/
  tagAnnahme : Option Nat
  /-- Tag, an dem von der Sache wirklich Gebrauch gemacht wurde, falls geschehen. -/
  tagGebrauch : Option Nat
  /-- Die Sache ist verbrauchbar. -/
  verbrauchbar : Bool
  deriving DecidableEq, Repr

/-- Der Tag, an dem die Verwahrung zu sein aufhört, falls sie aufhört. -/
def Gebrauchsgestattung.ende (g : Gebrauchsgestattung) : Option Nat :=
  match g.veranlassung with
  | .verwahrerVerlangt => some g.tagVerwilligung
  | .hinterlegerBietetAn =>
    match g.tagAnnahme, g.tagGebrauch with
    | none, none => none
    | some a, none => some a
    | none, some b => some b
    | some a, some b => some (min a b)

/-- Ausgang nach § 959. -/
inductive Umwandlung where
  /-- Es bleibt bei der Verwahrung (keine Gestattung angenommen, kein Gebrauch). -/
  | bleibtVerwahrung
  /-- Der Vertrag wird ab diesem Tag ein Darlehensvertrag (verbrauchbare Sache). -/
  | wirdDarlehen (ab : Nat)
  /-- Der Vertrag wird ab diesem Tag ein Leihvertrag (unverbrauchbare Sache). -/
  | wirdLeihvertrag (ab : Nat)
  deriving DecidableEq, Repr

/-- § 959: Wird dem Verwahrer auf sein Verlangen oder durch freiwilliges Anerbieten des Hinterlegers der Gebrauch gestattet, hört der
    Vertrag auf, ein Verwahrungsvertrag zu sein; er wird bei verbrauchbaren Sachen ein Darlehens-, bei unverbrauchbaren ein Leihvertrag. -/
def Gebrauchsgestattung.umwandlung (g : Gebrauchsgestattung) : Umwandlung :=
  match g.ende with
  | none => .bleibtVerwahrung
  | some t => if g.verbrauchbar then .wirdDarlehen t else .wirdLeihvertrag t

/-- **Befund (§ 959):** Auf Verlangen des Verwahrers endet die Verwahrung mit der Verwilligung. -/
theorem ende_verlangen (t : Nat) (a b : Option Nat) (v : Bool) :
    (Gebrauchsgestattung.mk .verwahrerVerlangt t a b v).ende = some t := by
  rfl

/-- **Befund (§ 959):** Beim Anerbieten des Hinterlegers endet die Verwahrung mit dem früheren von Annahme und tatsächlichem Gebrauch. -/
theorem ende_anerbieten_frueher (t a b : Nat) (v : Bool) :
    (Gebrauchsgestattung.mk .hinterlegerBietetAn t (some a) (some b) v).ende = some (min a b) := by
  rfl

/-- **Befund (§ 959):** Verbrauchbare Sachen werden zum Darlehen, unverbrauchbare zur Leihe, ab dem Tag des Endes der Verwahrung. -/
theorem umwandlung_gdw (g : Gebrauchsgestattung) (t : Nat) (h : g.ende = some t) :
    (g.umwandlung = .wirdDarlehen t ↔ g.verbrauchbar = true) ∧ (g.umwandlung = .wirdLeihvertrag t ↔ g.verbrauchbar = false) := by
  unfold Gebrauchsgestattung.umwandlung
  rw [h]
  cases hv : g.verbrauchbar <;> simp

/-- **Befund (§ 959, Grenze):** Ohne Annahme und ohne Gebrauch bleibt es beim Verwahrungsvertrag. -/
theorem ohne_ereignis_bleibt_verwahrung (t : Nat) (v : Bool) :
    (Gebrauchsgestattung.mk .hinterlegerBietetAn t none none v).umwandlung = .bleibtVerwahrung := by
  rfl

/-- Beispiele (alle Ausgänge). -/
theorem umwandlung_beispiele :
    (Gebrauchsgestattung.mk .verwahrerVerlangt 10 none none true).umwandlung = .wirdDarlehen 10 ∧
    (Gebrauchsgestattung.mk .verwahrerVerlangt 10 none none false).umwandlung = .wirdLeihvertrag 10 ∧
    (Gebrauchsgestattung.mk .hinterlegerBietetAn 0 (some 12) (some 9) false).umwandlung = .wirdLeihvertrag 9 ∧
    (Gebrauchsgestattung.mk .hinterlegerBietetAn 0 (some 12) none true).umwandlung = .wirdDarlehen 12 ∧
    (Gebrauchsgestattung.mk .hinterlegerBietetAn 0 none none true).umwandlung = .bleibtVerwahrung := by
  decide

/-! ## Sachen und Gewalthaber (§ 960 ABGB) -/

/-- Art der Sache. -/
inductive Sachart where
  /-- Bewegliche Sache. -/
  | beweglich
  /-- Unbewegliche Sache. -/
  | unbeweglich
  deriving DecidableEq, Repr

/-- § 960 Satz 1: Es können bewegliche und unbewegliche Sachen in Obsorge gegeben werden. -/
def inObsorgeFaehig : Sachart → Bool
  | .beweglich => true
  | .unbeweglich => true

/-- Stellung des Übernehmers nach § 960 Satz 2. -/
inductive Stellung960 where
  /-- Verwahrer. -/
  | verwahrer
  /-- „als ein Gewalthaber angesehen“. -/
  | gewalthaber
  deriving DecidableEq, Repr

/-- § 960 Satz 2: Wird dem Übernehmer zugleich ein anderes, auf die anvertraute Sache sich beziehendes Geschäft aufgetragen, wird er als
    Gewalthaber angesehen. -/
def stellung960 (zugleichGeschaeftAufgetragen bezogenAufSache : Bool) : Stellung960 :=
  if zugleichGeschaeftAufgetragen && bezogenAufSache then .gewalthaber else .verwahrer

/-- **Befund (§ 960 Satz 1):** Beide Arten von Sachen können in Obsorge gegeben werden. -/
theorem sachen_in_obsorge (s : Sachart) : inObsorgeFaehig s = true := by
  cases s <;> rfl

/-- **Befund (§ 960 Satz 2):** Gewalthaber ist der Übernehmer genau dann, wenn zugleich ein auf die Sache bezogenes Geschäft aufgetragen wurde. -/
theorem gewalthaber_gdw (a b : Bool) : stellung960 a b = .gewalthaber ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> simp [stellung960]

/-! ## Sequester (§ 968 ABGB) -/

/-- Wer die Sache in Verwahrung gegeben hat. -/
inductive Bestellung where
  /-- Die streitenden Parteien. -/
  | streitendeParteien
  /-- Das Gericht. -/
  | gericht
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Bezeichnung nach § 968. -/
inductive Bezeichnung968 where
  /-- „so heißt der Verwahrer, Sequester“; seine Rechte und Pflichten richten sich nach den Grundsätzen der Verwahrung. -/
  | sequester
  /-- § 968 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 968: Wird eine in Anspruch genommene Sache von den streitenden Parteien oder vom Gericht jemandem in Verwahrung gegeben, heißt der
    Verwahrer Sequester. -/
def bezeichnung968 (inAnspruchGenommen : Bool) (b : Bestellung) (inVerwahrungGegeben : Bool) : Bezeichnung968 :=
  if inAnspruchGenommen && inVerwahrungGegeben && b != .andere then .sequester else .nichtErfasst

/-- **Befund (§ 968):** Sequester ist der Verwahrer genau dann, wenn eine in Anspruch genommene Sache von den Streitparteien oder vom
    Gericht in Verwahrung gegeben wurde. -/
theorem sequester_gdw (a : Bool) (b : Bestellung) (c : Bool) :
    bezeichnung968 a b c = .sequester ↔ a = true ∧ c = true ∧ b ≠ .andere := by
  cases a <;> cases b <;> cases c <;> simp [bezeichnung968]

/-! ## Lohn (§ 969 ABGB) -/

/-- Ausgang nach § 969. -/
inductive Lohn969 where
  /-- Ein Lohn kann gefordert werden. -/
  | forderbar
  /-- Ein Lohn kann nicht gefordert werden. -/
  | nichtForderbar
  /-- Es hängt an der offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 969: Ein Lohn kann für die Aufbewahrung nur gefordert werden, wenn er ausdrücklich oder nach dem Stande des Aufbewahrers
    stillschweigend bedungen worden ist. -/
def lohn969 (ausdruecklichBedungen : Bool) (stillschweigendNachStand : Wertung) : Lohn969 :=
  if ausdruecklichBedungen then .forderbar
  else match stillschweigendNachStand with
    | .ja => .forderbar
    | .nein => .nichtForderbar
    | .offen => .offen

/-- **Befund (§ 969):** Ein ausdrücklich bedungener Lohn ist forderbar, gleich wie die Wertung steht. -/
theorem ausdruecklich_lohn (w : Wertung) : lohn969 true w = .forderbar := by
  simp [lohn969]

/-- **Befund (§ 969):** Ohne ausdrückliche Abrede folgt der Lohn der Wertung des Standes des Aufbewahrers. -/
theorem ohne_abrede_folgt_stand :
    lohn969 false .ja = .forderbar ∧ lohn969 false .nein = .nichtForderbar ∧ lohn969 false .offen = .offen := by
  decide

end AustrianLawLean.ABGB.Verwahrung
