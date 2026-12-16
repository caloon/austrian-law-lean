import AustrianLawLean.Grundlagen.Wertung

/-!
# Scheingeschäft (§ 916 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), § 916 (`NOR12018640`). Zur Anfechtung wegen Irrtums und zu verwandten Willensmängeln siehe `ABGB.Willenserklaerung`.

Zitate:
* **§ 916 Abs 1 ABGB:** „Eine Willenserklärung, die einem anderen gegenüber mit dessen Einverständnis zum Schein abgegeben wird, ist nichtig. Soll dadurch ein anderes Geschäft verborgen werden, so ist dieses nach seiner wahren Beschaffenheit zu beurteilen.“
* **§ 916 Abs 2 ABGB:** „Einem Dritten, der im Vertrauen auf die Erklärung Rechte erworben hat, kann die Einrede des Scheingeschäftes nicht entgegengesetzt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 14. 12. 2026, Justiz: `ris.py judikatur "ABGB §916"` (107 Treffer, die ersten zehn mit Text gelesen). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **OGH RS0018103** (`ECLI:AT:OGH0002:1987:RS0018103`, 13 Entscheidungen, zuletzt 2026): »§ 916 ABGB setzt die übereinstimmende Absicht beider Parteien voraus, eine Willenserklärung dem anderen gegenüber nur zum Schein abzugeben.« Nur dann wirke das Geschäft nicht, weil es nicht gewollt sei und keiner der Partner auf die Wirksamkeit vertraut habe. Das Modell führt das Einverständnis als eigene Wertung.
* **OGH RS0018107** (`ECLI:AT:OGH0002:1974:RS0018107`, 35 Entscheidungen, zuletzt 2026): Das Scheingeschäft setze gemeinsamen dolus voraus, der schon im Zeitpunkt des Zustandekommens gegeben sein müsse. Scheinverträge würden insbesondere zur Täuschung von Behörden geschlossen. Der Zeitpunkt wird nicht modelliert.
* **OGH RS0018136** (`ECLI:AT:OGH0002:1965:RS0018136`, 39 Entscheidungen, zuletzt 2026): »Gemäß § 916 ABGB gilt zwischen den vertragsschließenden Parteien nicht das simulierte, sondern das dissimulierte Rechtsgeschäft.« Das ist Satz 2 des Absatzes 1.
* **Umgehungsgeschäft, in § 916 nicht erwähnt, vom OGH dort eingeordnet (Normenhinweis „ABGB §916 B“):** **RS0018173** (`ECLI:AT:OGH0002:1976:RS0018173`, 16 Entscheidungen, zuletzt 2025): Ein Umgehungsgeschäft liege vor, wenn die Parteien die von einer Norm angeordneten Rechtsfolgen dadurch vermeiden, dass sie ein Rechtsgeschäft schließen, das dem Wortlaut nach nicht von dieser Norm betroffen wird, das jedoch den gleichen Zweck erfüllt wie das verbotene Geschäft. **RS0018153** (`ECLI:AT:OGH0002:1976:RS0018153`, 9 Entscheidungen, zuletzt 2024): Ob die umgangene Norm trotzdem anzuwenden ist, müsse auf Grund einer Prüfung des Normzweckes beantwortet werden; würde dieser Zweck durch die Zulassung vereitelt, sei die Norm auch auf das Umgehungsgeschäft anzuwenden. **RS0045196** (`ECLI:AT:OGH0002:1979:RS0045196`, 19 Entscheidungen, zuletzt 2024): »Ein Umgehungsgeschäft unterliegt der Rechtsnorm, die auf das Rechtsgeschäft anzuwenden ist, weil der Zweck der Rechtsnorm ansonsten vereitelt würde.« **RS0016780** (`ECLI:AT:OGH0002:1989:RS0016780`, 36 Entscheidungen, zuletzt 2025): »Es genügt, dass das Umgehungsgeschäft objektiv den Sinn und Zweck der umgangenen Norm vereitelt; auf eine spezielle Umgehungsabsicht der Parteien kommt es nicht an.« **RS0016469** (`ECLI:AT:OGH0002:1987:RS0016469`, 43 Entscheidungen, zuletzt 2025): Nicht jedes Umgehungsgeschäft sei schon wegen der rechtswidrigen Umgehungsabsicht nichtig; es unterliege nur der Rechtsnorm, die auf das in Wahrheit beabsichtigte Rechtsgeschäft anzuwenden sei. **RS0018177** (`ECLI:AT:OGH0002:1993:RS0018177`, 7 Entscheidungen, zuletzt 2025): »Wer das Vorliegen eines Umgehungsgeschäftes behauptet, hat die Voraussetzungen hiefür zu beweisen.« **RS0018108** (`ECLI:AT:OGH0002:1987:RS0018108`, 6 Entscheidungen, zuletzt 2025): die Umgehungsabsicht nach § 2 Abs 3 MRG fehle in einem Sonderfall der Untervermietung. Nicht modelliert (MRG).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung. Zwei Wortlautfragen, nicht als Spannung geführt:
* Abs 1 verlangt ‚Einverständnis‘ des anderen; RS0018103 spricht von ‚übereinstimmender Absicht beider Parteien‘. Das Modell setzt beides gleich (Annahme 2).
* Abs 2 sagt nicht, wer den Vertrauenserwerb zu beweisen hat; das Modell lässt die Beweislast offen (`einrede_offen_bei_vertrauen`).
* Das Umgehungsgeschäft steht nicht im Wortlaut des § 916. Das Modell trennt es deshalb vom Gesetzestext (`Anwendung`, Rechtsprechung).

## Befunde

* **§ 916 Abs 1 Satz 1: Eine Erklärung, die dem anderen gegenüber mit dessen Einverständnis zum Schein abgegeben wird, ist nichtig; fehlt eines der beiden, trifft § 916 keine Aussage; ist eines offen und das andere nicht `nein`, ist es offen (`nichtig_gdw`, `kein_schein_nicht_erfasst`, `kein_einverstaendnis_nicht_erfasst`).**
* **§ 916 Abs 1 Satz 2: Soll dadurch ein anderes Geschäft verborgen werden, ist dieses nach seiner wahren Beschaffenheit zu beurteilen; das gilt nur, wenn die Erklärung nichtig ist (`verborgenes_nur_bei_schein`, `verborgenes_geschaeft`).**
* **§ 916 Abs 2: Ein Dritter, der im Vertrauen auf die Erklärung Rechte erworben hat, muss sich die Einrede nicht entgegenhalten lassen; fehlt das Vertrauen, sagt § 916 nichts (`dritter_geschuetzt`, `ohne_vertrauen_nicht_erfasst`, `einrede_offen_bei_vertrauen`).**
* **Umgehungsgeschäft (RS0016780, RS0045196, RS0018153): Die umgangene Norm ist anzuwenden, wenn das Geschäft objektiv ihren Zweck vereitelt; auf die Umgehungsabsicht kommt es nicht an (`umgehung_absicht_gleichgueltig`, `umgehung_vereitelt`, `umgehung_nicht_vereitelt`).**

**Annahmen:** (1) Ob die Erklärung zum Schein abgegeben wurde, ob der andere einverstanden war, ob ein anderes Geschäft verborgen werden soll, ob ein Dritter im Vertrauen auf die Erklärung Rechte erworben hat und ob das Geschäft den Zweck einer Norm objektiv vereitelt, sind Wertungen (`ja`, `nein`, `offen`). (2) ‚Einverständnis‘ und ‚übereinstimmende Absicht beider Parteien‘ (RS0018103) werden als dieselbe Wertung geführt. (3) Der Zeitpunkt des Einverständnisses (RS0018107) wird nicht modelliert. (4) `nichtErfasst` heißt nur: § 916 trifft keine Aussage, nicht: Das Geschäft wirkt.

## Nicht modelliert

* Beweislast (RS0018177 für das Umgehungsgeschäft), Beweismittel, Täuschung von Behörden, Steuer- und Grundverkehrsrecht, Treuhandvertrag, MRG-Sonderfall (RS0018108).
* Die Prüfung, ob das verborgene Geschäft seinerseits gültig ist (Form, Verbote): siehe die jeweiligen Module, hier nur der Verweis auf die wahre Beschaffenheit.
* Die Frage der Genehmigungsbedürftigkeit des Umgehungsgeschäfts (RS0016469, zweiter Satz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 916 ABGB, OGH RS0018103, RS0018136, RS0016780 | `nichtig_gdw`, `verborgenes_nur_bei_schein`, `dritter_geschuetzt`, `umgehung_absicht_gleichgueltig`

namespace AustrianLawLean.ABGB.Scheingeschaeft

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Scheingeschäft zwischen den Parteien (§ 916 Abs 1) -/

/-- Folge des § 916 Abs 1 für eine Erklärung. -/
structure Folge where
  /-- Ist die zum Schein abgegebene Erklärung nichtig? -/
  nichtig : Wertung
  /-- Ist das verborgene Geschäft nach seiner wahren Beschaffenheit zu beurteilen? -/
  verborgenesNachWahrerBeschaffenheit : Wertung
  deriving DecidableEq, Repr

/-- § 916 Abs 1: Die Erklärung wird dem anderen gegenüber zum Schein abgegeben (`schein`) mit dessen Einverständnis (`einverstaendnis`); dann ist sie nichtig. Soll dadurch ein anderes Geschäft verborgen werden (`verbirgt`), ist dieses nach seiner wahren Beschaffenheit zu beurteilen. -/
def folge916 (schein einverstaendnis verbirgt : Wertung) : Folge :=
  { nichtig := schein.und einverstaendnis
    verborgenesNachWahrerBeschaffenheit := (schein.und einverstaendnis).und verbirgt }

/-- **Befund (§ 916 Abs 1 Satz 1):** Die Erklärung ist genau dann (feststehend) nichtig, wenn sie zum Schein und mit Einverständnis abgegeben wurde. -/
theorem nichtig_gdw (s e v : Wertung) : (folge916 s e v).nichtig = .ja ↔ s = .ja ∧ e = .ja := by
  cases s <;> cases e <;> simp [folge916, Wertung.und]

/-- **Befund (§ 916 Abs 1 Satz 1):** Fehlt der Schein, trifft § 916 keine Aussage (die Nichtigkeit steht nicht fest, sie ist ausgeschlossen). -/
theorem kein_schein_nicht_erfasst (e v : Wertung) : (folge916 .nein e v).nichtig = .nein := by
  simp [folge916, Wertung.und]

/-- **Befund (§ 916 Abs 1 Satz 1):** Fehlt das Einverständnis des anderen, ist die Erklärung nicht wegen § 916 nichtig. -/
theorem kein_einverstaendnis_nicht_erfasst (s v : Wertung) : (folge916 s .nein v).nichtig = .nein := by
  cases s <;> simp [folge916, Wertung.und]

/-- **Befund (§ 916 Abs 1 Satz 2):** Das verborgene Geschäft wird nur dann nach seiner wahren Beschaffenheit beurteilt, wenn die Erklärung nichtig ist. -/
theorem verborgenes_nur_bei_schein (s e v : Wertung) :
    (folge916 s e v).verborgenesNachWahrerBeschaffenheit = .ja → (folge916 s e v).nichtig = .ja := by
  cases s <;> cases e <;> cases v <;> simp [folge916, Wertung.und]

/-- **Befund (§ 916 Abs 1 Satz 2):** Bei Schein, Einverständnis und verborgenem Geschäft gilt das verborgene Geschäft nach seiner wahren Beschaffenheit; ohne verborgenes Geschäft bleibt es bei der Nichtigkeit. -/
theorem verborgenes_geschaeft :
    folge916 .ja .ja .ja = ⟨.ja, .ja⟩ ∧ folge916 .ja .ja .nein = ⟨.ja, .nein⟩ ∧ folge916 .ja .ja .offen = ⟨.ja, .offen⟩ ∧
    folge916 .ja .offen .ja = ⟨.offen, .offen⟩ := by
  decide

/-! ## Dritte (§ 916 Abs 2) -/

/-- Ergebnis zur Einrede des Scheingeschäftes gegen einen Dritten. -/
inductive Einrede where
  /-- Die Einrede kann dem Dritten nicht entgegengesetzt werden. -/
  | ausgeschlossen
  /-- § 916 Abs 2 trifft keine Aussage. -/
  | nichtErfasst
  /-- Es hängt an der offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 916 Abs 2: Hat der Dritte im Vertrauen auf die Erklärung Rechte erworben (`imVertrauenErworben`, Wertung), kann ihm die Einrede nicht entgegengesetzt werden. -/
def einrede916 (imVertrauenErworben : Wertung) : Einrede :=
  match imVertrauenErworben with
  | .ja => .ausgeschlossen
  | .nein => .nichtErfasst
  | .offen => .offen

/-- **Befund (§ 916 Abs 2):** Der Dritte, der im Vertrauen auf die Erklärung Rechte erworben hat, ist geschützt. -/
theorem dritter_geschuetzt : einrede916 .ja = .ausgeschlossen := by decide

/-- **Befund (§ 916 Abs 2):** Hat er nicht im Vertrauen erworben, sagt § 916 Abs 2 nichts. -/
theorem ohne_vertrauen_nicht_erfasst : einrede916 .nein = .nichtErfasst := by decide

/-- **Befund (§ 916 Abs 2):** Steht das Vertrauen nicht fest, ist die Einrede offen (der Wortlaut sagt nicht, wer es beweist). -/
theorem einrede_offen_bei_vertrauen : einrede916 .offen = .offen := by decide

/-! ## Umgehungsgeschäft (Rechtsprechung, nicht im Wortlaut) -/

/-- Ergebnis zur umgangenen Norm. -/
inductive Anwendung where
  /-- Die umgangene Norm ist auf das Geschäft anzuwenden. -/
  | anwendbar
  /-- Aus den Rechtssätzen folgt keine Anwendung. -/
  | nichtErfasst
  /-- Es hängt an der offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Anwendung der umgangenen Norm auf ein Umgehungsgeschäft: Es genügt, dass das Geschäft objektiv den Zweck der Norm vereitelt (`vereitelt`, Wertung); auf eine Umgehungsabsicht kommt es nicht an (RS0016780, RS0045196, RS0018153). -/
def umgehung (vereitelt : Wertung) (_umgehungsabsicht : Wertung) : Anwendung :=
  match vereitelt with
  | .ja => .anwendbar
  | .nein => .nichtErfasst
  | .offen => .offen

/-- **Befund (RS0016780):** Auf die Umgehungsabsicht kommt es nicht an: Bei gleichem Ergebnis der Zweckprüfung ist die Anwendung dieselbe, gleich welche Absicht besteht. -/
theorem umgehung_absicht_gleichgueltig (v a b : Wertung) : umgehung v a = umgehung v b := by
  cases v <;> simp [umgehung]

/-- **Befund (RS0045196, RS0018153):** Vereitelt das Geschäft den Zweck der Norm objektiv, ist die Norm anzuwenden. -/
theorem umgehung_vereitelt (a : Wertung) : umgehung .ja a = .anwendbar := by
  simp [umgehung]

/-- **Befund (RS0018153):** Wird der Zweck nicht vereitelt, folgt aus den Rechtssätzen keine Anwendung, auch bei vorhandener Umgehungsabsicht. -/
theorem umgehung_nicht_vereitelt : umgehung .nein .ja = .nichtErfasst := by decide

/-- **Befund (RS0045196, RS0018153):** Steht nicht fest, ob das Geschäft den Zweck der Norm vereitelt, steht auch die Anwendung nicht fest, gleich wie die Absicht steht. -/
theorem umgehung_offen_bleibt_offen (a : Wertung) : umgehung .offen a = .offen := by
  simp [umgehung]

end AustrianLawLean.ABGB.Scheingeschaeft
