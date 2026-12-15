import AustrianLawLean.Grundlagen.Wertung

/-!
# Gebrauchsrecht: Nutzen, Bedürfnis, Substanz und Kosten (§§ 505 bis 508 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 505 (`NOR12018232`, „Bestimmung in Rücksicht der Nutzungen;“), § 506 (`NOR12018233`), § 507 (`NOR12018234`, „der Substanz;“), § 508 (`NOR12018235`, „und der Lasten;“). Das Gebrauchsrecht selbst (§ 504) steht in `ABGB.Dienstbarkeiten`; die Anrechnung auf den Pflichtteil (§ 509) liegt in einem anderen Modul.

Zitate:
* **§ 505 ABGB:** „Wer also das Gebrauchsrecht einer Sache hat, der darf, ohne Rücksicht auf sein übriges Vermögen, den seinem Stande, seinem Gewerbe, und seinem Hauswesen angemessenen Nutzen davon ziehen.“
* **§ 506 ABGB:** „Das Bedürfniß ist nach dem Zeitpuncte der Bewilligung des Gebrauches zu bestimmen. Nachfolgende Veränderungen in dem Stande oder Gewerbe des Berechtigten geben keinen Anspruch auf einen ausgedehnteren Gebrauch.“
* **§ 507 ABGB:** „Der Berechtigte darf die Substanz der ihm zum Gebrauche bewilligten Sache nicht verändern; er darf auch das Recht an keinen andern übertragen.“
* **§ 508 ABGB:** „Alle Benützungen, die sich ohne Störung des Gebrauchsberechtigten aus der Sache schöpfen lassen, kommen dem Eigenthümer zu Statten. Dieser ist aber verbunden, alle ordentliche und außerordentliche, auf der Sache haftende Lasten zu tragen, und sie auf seine Kosten in gutem Stande zu erhalten. Nur wenn die Kosten denjenigen Nutzen übersteigen, der dem Eigenthümer übrig bleibt, muß der Berechtigte den Ueberschuß tragen, oder vom Gebrauche abstehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 505 (0 Treffer), § 506 (1 Treffer, gelesen), § 507 (2 Treffer, gelesen), § 508 (14 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen vier Treffer zu § 508, VwGH und VfGH.
* **§ 507, OGH RS0015256** (`ECLI:AT:OGH0002:1956:RS0015256`): »Der Exekutionsführung auf das Gebrauchsrecht steht nichts im Wege, wenn der Eigentümer der belasteten Sache dieser Exekutionsführung zustimmt.« Umso mehr sei sie zulässig, wenn der betreibende Gläubiger selbst derjenige ist, zu dessen Gunsten das Übertragungsverbot des § 507 besteht. **RS0004303** (`ECLI:AT:OGH0002:1966:RS0004303`): Das Nutzungsrecht an einer Wohnung gebe in der Regel nur das Recht, die Sache zum eigenen Bedürfnis zu benützen; eine Exekution sei nur mit Zustimmung des Eigentümers zulässig, »außer dann, wenn das Maß des Gebrauches nicht von den Bedürfnissen des Berechtigten abhängig ist« (Rest des Rechtssatzes im Abfrageauszug abgeschnitten). Siehe Spannungen. Im Modell: `Lesart507`.
* **§ 508, OGH RS0011777** (`ECLI:AT:OGH0002:1967:RS0011777`): »Im Falle eines zu Versorgungszwecken eingeräumten Wohnungsrechtes muss der Eigentümer der dienstbaren Sache die Kosten der Instandhaltung ohne Einschränkung tragen, soweit dies zur Erreichung des Zweckes der Dienstbarkeit erforderlich ist.« Er müsse die Sache nicht ohne Weiteres verbessern, sondern nur in dem brauchbaren Zustand erhalten, in dem sie sich zur Zeit der Einräumung befunden hat. Siehe Spannungen. Im Modell: `Lesart508`.
* **§ 508, OGH RS0011809**, **RS0113964**, **RS0011814**: Der Ausstattungsstandard einer mit einem Wohnrecht belasteten Liegenschaft (Ersatz von Ausstattungsstücken, Strombezug, Erkennbarkeit für Erwerber). **RS0011773**: Zu den Instandhaltungskosten gehörten nicht die Kosten der Errichtung der dienstbaren Sache. **RS0011790**: Ersatz eines Aufwands, zu dem der Verpflichtete nicht nach § 508 gehalten wäre, nur bei klarem und überwiegendem Vorteil. **RS0011801**: § 1097 sei auf das Wohnungs-Gebrauchsrecht sinngemäß anwendbar. **RS0011803**, **RS0011794**, **RS0011787**: Erhaltungspflicht bei Übergabsvertrag, Bescheid zur Instandsetzung, keine einseitige Änderung des Wohnungsgebrauchsrechts. Nicht modelliert.
* **§ 506, OGH RS0015206** (`ECLI:AT:OGH0002:1964:RS0015206`): Auslegung einer vertraglich vereinbarten Erhaltungspflicht des Eigentümers des dienenden Grundstücks bei einer Gebrauchsservitut (Schießstand). Nicht modelliert; zum Zeitpunkt des Bedürfnisses selbst fand sich kein Rechtssatz.
* **§ 505:** Keine Rechtsprechung gefunden (0 Treffer).

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder ausdrücklich liest:**
* § 505: „Stande“, „Gewerbe“ und „Hauswesen“ sind drei Maßstäbe, die das Modell als Wertungen mit Kleene-Verknüpfung führt; „ohne Rücksicht auf sein übriges Vermögen“ lässt das Vermögen ohne Einfluss (`unabhaengig_vom_vermoegen`). Was „angemessen“ ist, rechnet das Modell nicht aus (`nutzen505_angemessen_gdw`).
* § 506 Satz 2 nennt nur „Stande oder Gewerbe“, nicht das Hauswesen, das § 505 nennt. Das Modell liest die Aufzählung wörtlich: Veränderungen im Hauswesen trifft § 506 nicht (`hauswesen_keine_aussage`, keine Aussage). Ebenso trifft Satz 2 den Fall nicht, dass das Bedürfnis nachträglich nicht über das bewilligte steigt.
* § 507: „das Recht an keinen andern übertragen“ unterscheidet nicht nach Art der Übertragung; das Modell nimmt Rechtsgeschäft und Exekution als zwei Arten der Übertragung (`Uebertragungsart`). Was „Substanz“ ist, ist eine Tatsachenfrage der Eingabe.
* § 508 Satz 3: Der Wortlaut sagt, der Berechtigte müsse den Überschuss tragen „oder vom Gebrauche abstehen“; wer wählt, sagt er nicht. Das Modell bestimmt nur, dass der Berechtigte vor der Wahl steht (`berechtigterMussWaehlen508`), und rechnet den Überschuss als seinen Anteil aus (`verteilung508`). Der Nutzen, der dem Eigentümer übrig bleibt, ist als Zahl der Eingabe geführt.

### Übertragung des Gebrauchsrechts im Wege der Exekution
**Art:** Einschränkung

**Wortlaut:** § 507 ABGB (`NOR12018234`): Der Berechtigte „darf auch das Recht an keinen andern übertragen“.

**Rechtsprechung:** OGH RS0015256 (`ECLI:AT:OGH0002:1956:RS0015256`): Der Exekutionsführung auf das Gebrauchsrecht stehe nichts im Wege, wenn der Eigentümer zustimmt. OGH RS0004303 (`ECLI:AT:OGH0002:1966:RS0004303`): Exekution sei nur mit Zustimmung des Eigentümers zulässig, außer wenn das Maß des Gebrauches nicht von den Bedürfnissen des Berechtigten abhängt.

**Modell:** Der Wortlaut verbietet jede Übertragung; die Rechtsprechung lässt die Exekution unter diesen Bedingungen zu. `Lesart507` führt beide; sie weichen nur bei der Exekution mit Zustimmung des Eigentümers oder unabhängigem Maß ab (`lesarten_507_weichen_nur_ab`, `wortlaut_verbietet_jede_uebertragung`). Dass die rechtsgeschäftliche Übertragung verboten bleibt, ist die Annahme des Modells; die Rechtssätze regeln nur die Exekution.

### Kosten der Erhaltung beim Versorgungswohnrecht
**Art:** Einschränkung

**Wortlaut:** § 508 ABGB Satz 3 (`NOR12018235`): „Nur wenn die Kosten denjenigen Nutzen übersteigen, der dem Eigenthümer übrig bleibt, muß der Berechtigte den Ueberschuß tragen, oder vom Gebrauche abstehen.“

**Rechtsprechung:** OGH RS0011777 (`ECLI:AT:OGH0002:1967:RS0011777`): Im Falle eines zu Versorgungszwecken eingeräumten Wohnungsrechtes müsse der Eigentümer die Kosten der Instandhaltung ohne Einschränkung tragen, soweit dies zur Erreichung des Zweckes der Dienstbarkeit erforderlich ist.

**Modell:** Der Wortlaut begrenzt die Kostentragung des Eigentümers mit seinem Nutzen und lässt den Überschuss den Berechtigten treffen; die Rechtsprechung nimmt das zu Versorgungszwecken eingeräumte Wohnungsrecht davon aus. `Lesart508` führt beide; die Kosten sind die erforderlichen Instandhaltungskosten. Die Lesarten weichen nur beim Versorgungszweck und bei Kosten über dem Nutzen ab (`lesarten_508_weichen_nur_ab`, `beispiele_gebrauchsrecht_nutzen_lasten`).

## Befunde

* **§ 505: Das übrige Vermögen ändert die Angemessenheit nicht (`unabhaengig_vom_vermoegen`); der Nutzen ist nur angemessen, wenn Stand, Gewerbe und Hauswesen ihn tragen (`nutzen505_angemessen_gdw`).**
* **§ 506: Veränderungen in Stand und Gewerbe geben keinen Anspruch auf mehr (`kein_anspruch_auf_mehr`); zum Hauswesen sagt § 506 nichts (`hauswesen_keine_aussage`).**
* **§ 507: Substanzänderung und Übertragung sind verboten (`verbote_507`); der Wortlaut verbietet jede Übertragung (`wortlaut_verbietet_jede_uebertragung`); die Rechtsprechung lässt die Exekution zu (`lesarten_507_weichen_nur_ab`).**
* **§ 508: Die Anteile ergeben die Kosten (`anteile508_ergeben_kosten`); der Eigentümer trägt höchstens seinen Nutzen, den Überschuss der Berechtigte (`eigentuemer_hoechstens_nutzen`, `berechtigter_nur_ueberschuss`); beim Versorgungswohnrecht weicht die Rechtsprechung ab (`lesarten_508_weichen_nur_ab`).**

**Annahmen:** (1) Alle Tatsachen sind Eingaben ohne Voreinstellung; Angemessenheit ist eine Wertung. (2) `none` heißt nur: Die Vorschrift regelt den Fall nicht; es heißt nicht „kein Anspruch“. (3) Beträge sind in Cent, Bedürfnisse in einer gemeinsamen Einheit. (4) Die Kosten in § 508 sind die Instandhaltungskosten (RS0011773: nicht die der Errichtung) und stehen als eine Zahl der Eingabe.

## Nicht modelliert

* § 505, § 506: Berechnung des angemessenen Nutzens und des Bedürfnisses; Auslegung vertraglicher Erhaltungspflichten (RS0015206).
* § 507: Begriff der Substanz; Exekution auf das Gebrauchsrecht im Einzelnen (RS0004303, soweit abgeschnitten).
* § 508: Ausstattungsstandard (RS0011809, RS0011814, RS0113964), Errichtungskosten (RS0011773), Aufwandersatz (RS0011790), § 1097 (RS0011801), Übergabsvertrag und Bescheid (RS0011803, RS0011794), einseitige Änderung des Wohnungsrechts (RS0011787), Verbesserungspflicht (zweiter Satz des RS0011777).
* Rechtsprechung zu diesen Paragraphen jenseits der ersten zehn gelesenen Treffer (§ 508), VwGH und VfGH.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.GebrauchsrechtNutzenLasten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Angemessener Nutzen (§ 505 ABGB) -/

/-- § 505 ABGB: Wer das Gebrauchsrecht einer Sache hat, darf, ohne Rücksicht auf sein übriges Vermögen, den seinem Stand, seinem Gewerbe und seinem Hauswesen angemessenen Nutzen davon ziehen. Der
    Nutzen ist angemessen, wenn er allen drei Maßstäben entspricht; das übrige Vermögen hat keinen Einfluss (der Parameter steht nur der Klarheit wegen da und wird nicht gelesen). -/
def nutzenAngemessen505 (stand gewerbe hauswesen : Wertung) (_uebrigesVermoegenGenuegt : Wertung) : Wertung :=
  und (und stand gewerbe) hauswesen

/-- **Befund (§ 505):** Das übrige Vermögen ändert die Wertung nicht. -/
theorem unabhaengig_vom_vermoegen (s g h v w : Wertung) : nutzenAngemessen505 s g h v = nutzenAngemessen505 s g h w := rfl

/-- **Befund (§ 505):** Der Nutzen ist nur angemessen, wenn Stand, Gewerbe und Hauswesen ihn tragen; ein verneinter Maßstab verneint ihn. -/
theorem nutzen505_angemessen_gdw (s g h v : Wertung) :
    (nutzenAngemessen505 s g h v = ja ↔ (s = ja ∧ g = ja ∧ h = ja)) ∧
      (nutzenAngemessen505 s g h v = nein ↔ (s = nein ∨ g = nein ∨ h = nein)) := by
  cases s <;> cases g <;> cases h <;> simp [nutzenAngemessen505, und]

/-! ## Bedürfnis zur Zeit der Bewilligung (§ 506 ABGB) -/

/-- Veränderungen, die nach der Bewilligung eintreten können. -/
inductive Veraenderung506 where
  | stand
  | gewerbe
  | hauswesen
  deriving DecidableEq, Repr

/-- § 506 ABGB: Das Bedürfnis ist nach dem Zeitpunkt der Bewilligung des Gebrauches zu bestimmen; nachfolgende Veränderungen in dem Stand oder Gewerbe des Berechtigten geben keinen Anspruch auf einen
    ausgedehnteren Gebrauch. `some false`: kein Anspruch auf Mehr (Veränderung von Stand oder Gewerbe, neues Bedürfnis über dem bewilligten); `none`: § 506 regelt den Fall nicht (Hauswesen wird nicht
    genannt; das neue Bedürfnis übersteigt das bewilligte nicht). Maße in einer gemeinsamen Einheit. -/
def anspruchAufMehr506 (v : Veraenderung506) (bewilligtesBeduerfnis neuesBeduerfnis : Nat) : Option Bool :=
  match v with
  | .stand => if bewilligtesBeduerfnis < neuesBeduerfnis then some false else none
  | .gewerbe => if bewilligtesBeduerfnis < neuesBeduerfnis then some false else none
  | .hauswesen => none

/-- **Befund (§ 506):** Eine Veränderung in Stand oder Gewerbe gibt keinen Anspruch auf ausgedehnteren Gebrauch; schon ein Einheitsschritt über dem bewilligten Bedürfnis genügt für diese Aussage. -/
theorem kein_anspruch_auf_mehr (v : Veraenderung506) (hv : v ≠ .hauswesen) (b n : Nat) :
    anspruchAufMehr506 v b n = some false ↔ b < n := by
  cases v <;> simp_all [anspruchAufMehr506] <;> split <;> simp_all

/-- **Befund (§ 506):** Auf die Veränderung im Hauswesen trifft § 506 keine Aussage, weil der Wortlaut nur Stand und Gewerbe nennt. -/
theorem hauswesen_keine_aussage (b n : Nat) : anspruchAufMehr506 .hauswesen b n = none := rfl

/-! ## Substanz und Übertragung (§ 507 ABGB) -/

/-- Handlungen des Berechtigten nach § 507. -/
inductive Handlung507 where
  | substanzVeraendern
  | rechtUebertragen
  | sacheGebrauchen
  deriving DecidableEq, Repr

/-- Wie das Recht übertragen wird. -/
inductive Uebertragungsart where
  | rechtsgeschaeft
  | exekution
  deriving DecidableEq, Repr

/-- Lesart des Übertragungsverbots: der Wortlaut oder die Rechtsprechung zur Exekution (RS0015256, RS0004303; siehe Spannungen). -/
inductive Lesart507 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 507 ABGB: Der Berechtigte darf die Substanz der Sache nicht verändern; er darf auch das Recht an keinen andern übertragen. Den Gebrauch regelt § 507 nicht (`none`). -/
def erlaubt507 (h : Handlung507) : Option Bool :=
  match h with
  | .substanzVeraendern => some false
  | .rechtUebertragen => some false
  | .sacheGebrauchen => none

/-- Ob die Übertragung des Rechts zulässig ist. Nach dem Wortlaut nie; nach der Rechtsprechung die Exekution, wenn der Eigentümer zustimmt oder das Maß des Gebrauchs nicht vom Bedürfnis des Berechtigten
    abhängt; rechtsgeschäftliche Übertragung bleibt verboten. -/
def uebertragungZulaessig507 (l : Lesart507) (art : Uebertragungsart) (eigentuemerStimmtZu massUnabhaengigVomBeduerfnis : Bool) : Bool :=
  match l, art with
  | .wortlaut, _ => false
  | .rechtsprechung, .rechtsgeschaeft => false
  | .rechtsprechung, .exekution => eigentuemerStimmtZu || massUnabhaengigVomBeduerfnis

/-- **Befund (§ 507):** Substanzänderung und Übertragung sind verboten, der Gebrauch ist nicht geregelt. -/
theorem verbote_507 :
    erlaubt507 .substanzVeraendern = some false ∧ erlaubt507 .rechtUebertragen = some false ∧ erlaubt507 .sacheGebrauchen = none := by
  decide

/-- **Befund (§ 507):** Nach dem Wortlaut ist keine Übertragung zulässig. -/
theorem wortlaut_verbietet_jede_uebertragung (art : Uebertragungsart) (z m : Bool) : uebertragungZulaessig507 .wortlaut art z m = false := by
  simp [uebertragungZulaessig507]

/-- **Befund (Lesarten zu § 507):** Die Lesarten weichen nur bei der Exekution mit Zustimmung des Eigentümers oder unabhängigem Maß ab. -/
theorem lesarten_507_weichen_nur_ab (art : Uebertragungsart) (z m : Bool)
    (h : uebertragungZulaessig507 .wortlaut art z m ≠ uebertragungZulaessig507 .rechtsprechung art z m) :
    art = .exekution ∧ (z = true ∨ m = true) := by
  cases art <;> cases z <;> cases m <;> simp_all [uebertragungZulaessig507]

/-! ## Lasten und Kosten (§ 508 ABGB) -/

/-- Wer wie viel der Kosten trägt, in Cent. -/
structure Verteilung508 where
  eigentuemer : Nat
  berechtigter : Nat
  deriving DecidableEq, Repr

/-- Lesart des § 508: der Wortlaut, oder mit der Rechtsprechung zum Versorgungszweck (RS0011777; siehe Spannungen). -/
inductive Lesart508 where
  | wortlaut
  | rechtsprechungVersorgung
  deriving DecidableEq, Repr

/-- § 508 ABGB Sätze 2 und 3: Der Eigentümer muss alle auf der Sache haftenden Lasten tragen und die Sache auf seine Kosten in gutem Stand erhalten; nur wenn die Kosten den Nutzen übersteigen, der ihm übrig
    bleibt, muss der Berechtigte den Überschuss tragen oder vom Gebrauch abstehen. Der Eigentümer trägt also bis zur Höhe seines Nutzens, der Berechtigte den Überschuss. Bei einem zu Versorgungszwecken
    eingeräumten Wohnungsrecht trägt der Eigentümer nach der Rechtsprechung die erforderlichen Instandhaltungskosten ohne Einschränkung. -/
def verteilung508 (l : Lesart508) (versorgungszweck : Bool) (kosten nutzenDesEigentuemers : Nat) : Verteilung508 :=
  match l, versorgungszweck with
  | .rechtsprechungVersorgung, true => ⟨kosten, 0⟩
  | _, _ => ⟨min kosten nutzenDesEigentuemers, kosten - nutzenDesEigentuemers⟩

/-- Muss der Berechtigte den Überschuss tragen oder vom Gebrauch abstehen? Nur wenn die Kosten den Nutzen übersteigen. -/
def berechtigterMussWaehlen508 (kosten nutzenDesEigentuemers : Nat) : Bool :=
  decide (nutzenDesEigentuemers < kosten)

/-- **Befund (§ 508):** Die Anteile ergeben die Kosten. -/
theorem anteile508_ergeben_kosten (l : Lesart508) (v : Bool) (k n : Nat) :
    (verteilung508 l v k n).eigentuemer + (verteilung508 l v k n).berechtigter = k := by
  cases l <;> cases v <;> simp [verteilung508] <;> omega

/-- **Befund (§ 508):** Nach dem Wortlaut trägt der Berechtigte nur den Überschuss; er trägt etwas genau dann, wenn die Kosten den Nutzen übersteigen. -/
theorem berechtigter_nur_ueberschuss (k n : Nat) :
    (verteilung508 .wortlaut false k n).berechtigter = k - n ∧
      ((verteilung508 .wortlaut false k n).berechtigter > 0 ↔ berechtigterMussWaehlen508 k n = true) := by
  simp [verteilung508, berechtigterMussWaehlen508]
  omega

/-- **Befund (§ 508):** Der Eigentümer trägt nach dem Wortlaut nie mehr als seinen Nutzen. -/
theorem eigentuemer_hoechstens_nutzen (k n : Nat) : (verteilung508 .wortlaut false k n).eigentuemer ≤ n := by
  simp [verteilung508]
  exact Nat.min_le_right k n

/-- **Befund (Lesarten zu § 508):** Die Lesarten weichen nur beim Versorgungszweck ab, und nur wenn die Kosten den Nutzen übersteigen. -/
theorem lesarten_508_weichen_nur_ab (v : Bool) (k n : Nat) (h : verteilung508 .wortlaut v k n ≠ verteilung508 .rechtsprechungVersorgung v k n) :
    v = true ∧ n < k := by
  cases v <;> simp_all [verteilung508] <;> omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen. -/
theorem beispiele_gebrauchsrecht_nutzen_lasten :
    nutzenAngemessen505 ja ja ja nein = ja ∧ nutzenAngemessen505 ja nein ja ja = nein ∧ nutzenAngemessen505 ja offen ja ja = offen ∧
    anspruchAufMehr506 .stand 10 11 = some false ∧ anspruchAufMehr506 .stand 10 10 = none ∧ anspruchAufMehr506 .gewerbe 10 11 = some false ∧
    anspruchAufMehr506 .gewerbe 10 9 = none ∧ anspruchAufMehr506 .hauswesen 10 11 = none ∧
    erlaubt507 .substanzVeraendern = some false ∧ erlaubt507 .sacheGebrauchen = none ∧
    uebertragungZulaessig507 .wortlaut .exekution true true = false ∧ uebertragungZulaessig507 .rechtsprechung .exekution true false = true ∧
    uebertragungZulaessig507 .rechtsprechung .exekution false true = true ∧ uebertragungZulaessig507 .rechtsprechung .exekution false false = false ∧
    uebertragungZulaessig507 .rechtsprechung .rechtsgeschaeft true true = false ∧
    verteilung508 .wortlaut false 100 100 = ⟨100, 0⟩ ∧ verteilung508 .wortlaut false 101 100 = ⟨100, 1⟩ ∧ verteilung508 .wortlaut false 50 100 = ⟨50, 0⟩ ∧
    verteilung508 .rechtsprechungVersorgung true 150 100 = ⟨150, 0⟩ ∧ verteilung508 .rechtsprechungVersorgung false 150 100 = ⟨100, 50⟩ ∧
    berechtigterMussWaehlen508 101 100 = true ∧ berechtigterMussWaehlen508 100 100 = false := by
  decide

end AustrianLawLean.ABGB.GebrauchsrechtNutzenLasten
