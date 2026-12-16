import AustrianLawLean.Grundlagen.Wertung

/-!
# Ungewöhnliche Bestimmungen in Allgemeinen Geschäftsbedingungen und Vertragsformblättern (§ 864a ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 864a (`NOR12018587`).

Zitat:
* **§ 864a ABGB:** „Bestimmungen ungewöhnlichen Inhaltes in Allgemeinen Geschäftsbedingungen oder Vertragsformblättern, die ein Vertragsteil verwendet hat, werden nicht Vertragsbestandteil, wenn sie dem anderen Teil nachteilig sind und er mit ihnen auch nach den Umständen, vor allem nach dem äußeren Erscheinungsbild der Urkunde, nicht zu rechnen brauchte; es sei denn, der eine Vertragsteil hat den anderen besonders darauf hingewiesen.“

Quelle des Zitats: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 14. 12. 2026: `ris.py judikatur "ABGB §864a"` (Justiz, 80 Treffer, die ersten zehn mit Text gelesen). Nicht abgefragt: die weiteren 70 Treffer, VwGH und VfGH.
* **OGH RS0014646** (`ECLI:AT:OGH0002:1987:RS0014646`, 114 Entscheidungen, zuletzt 2026): »Objektiv ungewöhnlich ist nur eine Klausel, die von den Erwartungen des Vertragspartners deutlich abweicht, mit der er also nach den Umständen vernünftigerweise nicht zu rechnen brauchte; der Klausel muss also ein Überrumpelungseffekt oder Übertölpelungseffekt innewohnen.« Damit fallen „ungewöhnlichen Inhaltes“ und „nicht zu rechnen brauchte“ zusammen; das Modell führt beide Merkmale getrennt, die Wertungen können gleich ausfallen.
* **OGH RS0014627** (`ECLI:AT:OGH0002:1990:RS0014627`, 56 Entscheidungen): »Die Ungewöhnlichkeit eines Inhaltes ist nach dem Gesetzestext objektiv zu verstehen.« Weiter: »Ein Abstellen auf die subjektive Erkennbarkeit gerade für den anderen Teil ist daher ausgeschlossen.«
* **OGH RS0014659** (`ECLI:AT:OGH0002:1983:RS0014659`, 54 Entscheidungen): »Verstößt eine Vertragsbestimmung gegen die Vorschrift des § 864a ABGB, gilt der Vertrag ohne sie.« Weiter: »Eine Wertung der Benachteiligung findet nicht statt, sondern erst - wenn die Vertragsbestimmung Vertragsbestandteil geworden ist - bei der Inhaltskontrolle, vor allem nach § 879 ABGB.« Siehe Spannungen.
* **OGH RS0123499** (`ECLI:AT:OGH0002:2008:RS0123499`, 41 Entscheidungen): »Was unter den (auch noch in den §§ 879 Abs 3 ABGB und 28 KSchG verwendeten) Begriffen "Allgemeine Geschäftsbedingungen" und "Vertragsformblätter" zu verstehen ist, hat der Gesetzgeber nicht definiert.« Weiter werde eine Orientierung an § 305 BGB für angezeigt erachtet (7 Ob 207/04y); der Wortlaut dieser deutschen Norm wurde nicht gelesen. Das Modell nimmt `inAgbOderFormblatt` als Tatsache.
* **OGH RS0105643** (`ECLI:AT:OGH0002:1996:RS0105643`, 38 Entscheidungen): »Diese Bestimmung erfasst nur jene Fälle, in welchen nach Vertragsabschluss nachteilige Bestimmungen ungewöhnlichen Inhalts in Allgemeinen Geschäftsbedingungen oder Vertragsformblättern hervorkommen, mit denen nach dem äußeren Erscheinungsbild der Urkunde nicht zu rechnen war.« Die Frage, wann die Bestimmung „hervorkommt“, ist nicht modelliert.
* **OGH RS0014610** (`ECLI:AT:OGH0002:1991:RS0014610`): »Gegen die für die Art des Rechtsgeschäftes typischen Vertragsbestimmungen kann auch ein unerfahrener Vertragspartner nicht ins Treffen führen, er sei von ihnen überrascht worden.« Das entspricht der Wertung „ungewöhnlich“.
* **OGH RS0014676, RS0008901, RS0050063, RS0130398** (je gelesen): Inhaltskontrolle nach § 879 Abs 1 (RS0014676), Auslegung von AGB nach dem Verständnis des durchschnittlichen Adressaten (RS0008901, RS0050063), Ausschluss von Fahrten auf Rennstrecken (RS0130398: die Klausel sei weder überraschend noch unklar noch gröblich benachteiligend). Nicht modelliert.

## Spannungen

* **§ 864a: Wertung der Nachteiligkeit.** Wortlaut: § 864a „… werden nicht Vertragsbestandteil, wenn sie dem anderen Teil nachteilig sind und er mit ihnen auch nach den Umständen, vor allem nach dem äußeren Erscheinungsbild der Urkunde, nicht zu rechnen brauchte“ (`NOR12018587`) Rechtsprechung: OGH RS0014659: »Eine Wertung der Benachteiligung findet nicht statt, sondern erst - wenn die Vertragsbestimmung Vertragsbestandteil geworden ist - bei der Inhaltskontrolle, vor allem nach § 879 ABGB.« Modell: Der Wortlaut nennt die Nachteiligkeit als Voraussetzung; die Rechtsprechung prüft sie bei § 864a nicht eigens. Beide Lesarten sind als `LesartNachteil` geführt (`lesarten_nachteil_weichen_nur_ab`, `lesarten_nachteil_beispiel`).

## Befunde

* **§ 864a: Die Bestimmung wird nicht Vertragsbestandteil genau dann, wenn sie in AGB oder einem Formblatt steht, kein besonderer Hinweis erfolgte und sie ungewöhnlich, nachteilig und überraschend ist (`nichtBestandteil_gdw`); der besondere Hinweis rettet sie (`hinweis_rettet`); außerhalb von AGB ist § 864a nicht anwendbar, was weder „gilt“ noch „gilt nicht“ heißt (`ausserhalb_nicht_erfasst`).**
* **Feststehend schlägt offen: Eine verneinte Voraussetzung entscheidet, auch wenn die anderen offen sind (`verneinte_voraussetzung_entscheidet`); sonst bleibt eine offene Voraussetzung offen (`eine_offene_voraussetzung_laesst_offen`).**
* **Lesart zur Nachteiligkeit: Beide Lesarten weichen nur ab, wenn die Nachteiligkeit nicht bejaht ist (`lesarten_nachteil_weichen_nur_ab`).**
* **Nicht-Leerheit:** `klausel_beispiele`, `lesarten_nachteil_beispiel`.

**Annahmen:** (1) Dass die Bestimmung in AGB oder einem Vertragsformblatt steht, das ein Vertragsteil verwendet hat, ist Tatsache und Eingabe; die Begriffe sind im Gesetz nicht definiert (RS0123499). (2) „Ungewöhnlichen Inhaltes“, „nachteilig“ und „nicht zu rechnen brauchte“ sind Wertungen (`ja`, `nein`, `offen`); die Rechtsprechung versteht die Ungewöhnlichkeit objektiv (RS0014627). (3) „Besonders darauf hingewiesen“ ist Tatsache; wie ein solcher Hinweis auszusehen hat, ist nicht modelliert. (4) `bleibtBestandteil` heißt nur: § 864a schließt die Bestimmung nicht aus; die Inhaltskontrolle (§ 879, KSchG) bleibt unberührt.

## Nicht modelliert

* Die Abgrenzung der Begriffe AGB und Vertragsformblatt (RS0123499), die Auslegung von AGB (RS0008901, RS0050063), die Inhaltskontrolle nach § 879 ABGB und dem KSchG (RS0014676), das Hervorkommen der Bestimmung nach Vertragsabschluss (RS0105643), Teilnichtigkeit im Einzelnen (RS0014659: „gilt der Vertrag ohne sie“, als Rechtsfolge hier nur im Ausgang `nichtBestandteil` festgehalten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 864a ABGB, OGH RS0014659, RS0014646, RS0014627 | `nichtBestandteil_gdw`, `hinweis_rettet`, `lesarten_nachteil_weichen_nur_ab`

namespace AustrianLawLean.ABGB.UngewoehnlicheKlauseln

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Ungewöhnliche Bestimmungen in Allgemeinen Geschäftsbedingungen (§ 864a ABGB) -/

/-- Die Lage einer Klausel nach § 864a. Tatsachen sind Bool, die Wertungen des Wortlauts (ungewöhnlicher Inhalt, nachteilig,
    „nicht zu rechnen brauchte“) sind `Wertung`. Keine Voreinstellungen. -/
structure Klausel where
  /-- Die Bestimmung steht in Allgemeinen Geschäftsbedingungen oder Vertragsformblättern, die ein Vertragsteil verwendet hat. -/
  inAgbOderFormblatt : Bool
  /-- Die Bestimmung hat ungewöhnlichen Inhalt (Wertung). -/
  ungewoehnlich : Wertung
  /-- Die Bestimmung ist dem anderen Teil nachteilig (Wertung). -/
  nachteilig : Wertung
  /-- Der andere Teil musste mit der Bestimmung nach den Umständen, vor allem nach dem äußeren Erscheinungsbild der Urkunde, rechnen
      (Wertung; der Wortlaut sagt: „nicht zu rechnen brauchte“). -/
  musstRechnen : Wertung
  /-- Der eine Vertragsteil hat den anderen besonders auf die Bestimmung hingewiesen. -/
  besondererHinweis : Bool
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach § 864a. `bleibt` heißt nur: § 864a schließt die Bestimmung nicht aus; ob sie sonst gilt (etwa nach
    § 879 Abs 3 oder dem KSchG), sagt der Ausgang nicht. -/
inductive Geltung where
  /-- § 864a schließt die Bestimmung nicht aus. -/
  | bleibtBestandteil
  /-- Die Bestimmung wird nicht Vertragsbestandteil. -/
  | nichtBestandteil
  /-- § 864a ist nicht anwendbar (keine Bestimmung in AGB oder Vertragsformblatt). -/
  | nichtErfasst
  /-- Es hängt an offenen Wertungen. -/
  | offen
  deriving DecidableEq, Repr

/-- Ob die Nachteiligkeit geprüft wird. Der Wortlaut nennt sie als Voraussetzung („wenn sie dem anderen Teil nachteilig sind“). -/
inductive LesartNachteil where
  /-- Die Nachteiligkeit ist Voraussetzung des Ausschlusses (Wortlaut). -/
  | nachteilVoraussetzung
  /-- Eine Wertung der Benachteiligung findet bei § 864a nicht statt, sondern erst in der Inhaltskontrolle (RS0014659). -/
  | ohneNachteilspruefung
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des Ausschlusses ohne den besonderen Hinweis: ungewöhnlich, nachteilig (nach der Lesart) und „nicht zu rechnen
    brauchte“, verknüpft nach Kleene. -/
def Klausel.ausschlussgrund (n : LesartNachteil) (k : Klausel) : Wertung :=
  match n with
  | .nachteilVoraussetzung => und (und k.ungewoehnlich k.nachteilig) (nicht k.musstRechnen)
  | .ohneNachteilspruefung => und k.ungewoehnlich (nicht k.musstRechnen)

/-- § 864a: Ungewöhnliche, nachteilige Bestimmungen in AGB oder Formblättern werden nicht Vertragsbestandteil, wenn der andere Teil mit
    ihnen nicht zu rechnen brauchte, es sei denn, er wurde besonders darauf hingewiesen. Feststehendes (nicht in AGB; besonderer
    Hinweis; eine verneinte Voraussetzung) schlägt offene Wertungen. -/
def Klausel.geltung (n : LesartNachteil) (k : Klausel) : Geltung :=
  if !k.inAgbOderFormblatt then .nichtErfasst
  else if k.besondererHinweis then .bleibtBestandteil
  else match k.ausschlussgrund n with
    | .ja => .nichtBestandteil
    | .nein => .bleibtBestandteil
    | .offen => .offen

/-- **Befund (§ 864a):** Die Bestimmung wird nicht Vertragsbestandteil genau dann, wenn sie in AGB oder einem Formblatt steht, kein
    besonderer Hinweis erfolgte und sie ungewöhnlich und nachteilig ist und der andere Teil mit ihr nicht zu rechnen brauchte. -/
theorem nichtBestandteil_gdw (k : Klausel) :
    k.geltung .nachteilVoraussetzung = .nichtBestandteil ↔
      k.inAgbOderFormblatt = true ∧ k.besondererHinweis = false ∧ k.ungewoehnlich = .ja ∧ k.nachteilig = .ja ∧ k.musstRechnen = .nein := by
  obtain ⟨a, u, n, m, h⟩ := k
  cases a <;> cases u <;> cases n <;> cases m <;> cases h <;> simp [Klausel.geltung, Klausel.ausschlussgrund, und, nicht]

/-- **Befund (§ 864a, letzter Halbsatz):** Ein besonderer Hinweis rettet die Bestimmung, auch wenn alle anderen Voraussetzungen des
    Ausschlusses vorliegen. -/
theorem hinweis_rettet (l : LesartNachteil) (u n m : Wertung) :
    (Klausel.mk true u n m true).geltung l = .bleibtBestandteil := by
  simp [Klausel.geltung]

/-- **Befund (§ 864a):** Bestimmungen außerhalb von AGB und Vertragsformblättern erfasst § 864a nicht, auch bei offenen Wertungen und
    ohne Hinweis; das ist weder „gilt“ noch „gilt nicht“. -/
theorem ausserhalb_nicht_erfasst (l : LesartNachteil) (u n m : Wertung) (h : Bool) : (Klausel.mk false u n m h).geltung l = .nichtErfasst := by
  simp [Klausel.geltung]

/-- **Befund (§ 864a, feststehend schlägt offen):** Steht eine der drei Voraussetzungen als nicht erfüllt fest, bleibt die Bestimmung
    Vertragsbestandteil, auch wenn die anderen offen sind. -/
theorem verneinte_voraussetzung_entscheidet :
    (Klausel.mk true .nein .offen .offen false).geltung .nachteilVoraussetzung = .bleibtBestandteil ∧
    (Klausel.mk true .offen .nein .offen false).geltung .nachteilVoraussetzung = .bleibtBestandteil ∧
    (Klausel.mk true .offen .offen .ja false).geltung .nachteilVoraussetzung = .bleibtBestandteil := by
  decide

/-- **Befund (§ 864a):** Sind alle Voraussetzungen bejaht, aber eine offen, ist das Ergebnis offen. -/
theorem eine_offene_voraussetzung_laesst_offen :
    (Klausel.mk true .ja .ja .offen false).geltung .nachteilVoraussetzung = .offen ∧
    (Klausel.mk true .offen .ja .nein false).geltung .nachteilVoraussetzung = .offen := by
  decide

/-- Beispiele (alle Ausgänge): ausgeschlossen; durch Hinweis gerettet; nicht erfasst; offen. -/
theorem klausel_beispiele :
    (Klausel.mk true .ja .ja .nein false).geltung .nachteilVoraussetzung = .nichtBestandteil ∧
    (Klausel.mk true .ja .ja .nein true).geltung .nachteilVoraussetzung = .bleibtBestandteil ∧
    (Klausel.mk false .ja .ja .nein false).geltung .nachteilVoraussetzung = .nichtErfasst ∧
    (Klausel.mk true .ja .ja .offen false).geltung .nachteilVoraussetzung = .offen := by
  decide

/-- **Befund (Lesarten zur Nachteiligkeit):** Die Lesarten weichen nur ab, wenn die Nachteiligkeit nicht feststeht: Bejaht sie die Wertung, sind sie
    gleich. -/
theorem lesarten_nachteil_weichen_nur_ab (k : Klausel) (h : k.geltung .nachteilVoraussetzung ≠ k.geltung .ohneNachteilspruefung) :
    k.nachteilig ≠ .ja := by
  obtain ⟨a, u, n, m, b⟩ := k
  cases a <;> cases u <;> cases n <;> cases m <;> cases b <;> simp_all [Klausel.geltung, Klausel.ausschlussgrund, und, nicht]

/-- **Befund (Lesarten zur Nachteiligkeit), Nicht-Leerheit:** Ungewöhnlich, mit der man nicht zu rechnen brauchte, aber nicht als nachteilig bewertet:
    Die Bestimmung bleibt Vertragsbestandteil nach dem Wortlaut, wird es nicht nach der Rechtsprechung. -/
theorem lesarten_nachteil_beispiel :
    (Klausel.mk true .ja .nein .nein false).geltung .nachteilVoraussetzung = .bleibtBestandteil ∧
    (Klausel.mk true .ja .nein .nein false).geltung .ohneNachteilspruefung = .nichtBestandteil := by
  decide

end AustrianLawLean.ABGB.UngewoehnlicheKlauseln
