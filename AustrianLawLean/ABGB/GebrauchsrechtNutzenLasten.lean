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
* **§ 507, OGH RS0015256** (`ECLI:AT:OGH0002:1956:RS0015256`): »Der Exekutionsführung auf das Gebrauchsrecht steht nichts im Wege, wenn der Eigentümer der belasteten Sache dieser Exekutionsführung zustimmt.« Umso mehr sei sie zulässig, wenn der betreibende Gläubiger selbst derjenige ist, zu dessen Gunsten das Übertragungsverbot des § 507 besteht. **RS0004303** (`ECLI:AT:OGH0002:1966:RS0004303`, RIS vollständig gelesen): Das Nutzungsrecht an einer Wohnung gebe in der Regel nur das Recht, die Sache zum eigenen Bedürfnis zu benützen; eine Exekution auf ein solches Recht sei nur mit Zustimmung des Eigentümers zulässig, »außer dann, wenn das Maß des Gebrauches nicht von den Bedürfnissen des Berechtigten abhängig ist«. Werden alle bewohnbaren Teile eines Hauses ohne Einschränkung zum Genuss überlassen, könne der Berechtigte das Recht auch durch Vermietung oder sonstige Verwertung ausüben; »Die Exekution in ein solches Recht ist daher zulässig.« Der Rechtssatz spricht nur vom Nutzungsrecht an einer Wohnung. Siehe Spannungen. Im Modell: `Lesart507`.
* **§ 508, OGH RS0011777** (`ECLI:AT:OGH0002:1967:RS0011777`): »Im Falle eines zu Versorgungszwecken eingeräumten Wohnungsrechtes muss der Eigentümer der dienstbaren Sache die Kosten der Instandhaltung ohne Einschränkung tragen, soweit dies zur Erreichung des Zweckes der Dienstbarkeit erforderlich ist.« Er müsse die Sache nicht ohne Weiteres verbessern, sondern nur in dem brauchbaren Zustand erhalten, in dem sie sich zur Zeit der Einräumung befunden hat. Siehe Spannungen. Im Modell: `Lesart508`.
* **§ 508, OGH RS0011809**, **RS0113964**, **RS0011814**: Der Ausstattungsstandard einer mit einem Wohnrecht belasteten Liegenschaft (Ersatz von Ausstattungsstücken, Strombezug, Erkennbarkeit für Erwerber). **RS0011773**: Zu den Instandhaltungskosten gehörten nicht die Kosten der Errichtung der dienstbaren Sache. **RS0011790**: Ersatz eines Aufwands, zu dem der Verpflichtete nicht nach § 508 gehalten wäre, nur bei klarem und überwiegendem Vorteil. **RS0011801**: § 1097 sei auf das Wohnungs-Gebrauchsrecht sinngemäß anwendbar. **RS0011803**, **RS0011794**, **RS0011787**: Erhaltungspflicht bei Übergabsvertrag, Bescheid zur Instandsetzung, keine einseitige Änderung des Wohnungsgebrauchsrechts. Nicht modelliert.
* **§ 506, OGH RS0015206** (`ECLI:AT:OGH0002:1964:RS0015206`): Auslegung einer vertraglich vereinbarten Erhaltungspflicht des Eigentümers des dienenden Grundstücks bei einer Gebrauchsservitut (Schießstand). Nicht modelliert; zum Zeitpunkt des Bedürfnisses selbst fand sich kein Rechtssatz.
* **§ 505:** Keine Rechtsprechung gefunden (0 Treffer).

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder ausdrücklich liest:**
* § 505: „Stande“, „Gewerbe“ und „Hauswesen“ sind drei Maßstäbe, die das Modell als Wertungen mit Kleene-Verknüpfung führt. „Ohne Rücksicht auf sein übriges Vermögen“ heißt, dass das Vermögen kein Maßstab ist; das Modell hat dafür keine Eingabe (siehe Nicht modelliert). Was „angemessen“ ist, rechnet das Modell nicht aus (`nutzen505_angemessen_gdw`).
* § 506 Satz 2 nennt nur „Stande oder Gewerbe“, nicht das Hauswesen, das § 505 nennt. Das Modell liest die Aufzählung wörtlich: Veränderungen im Hauswesen trifft § 506 nicht (`hauswesen_keine_aussage`, keine Aussage). Ebenso trifft Satz 2 den Fall nicht, dass das Bedürfnis nachträglich nicht über das bewilligte steigt.
* § 507: „das Recht an keinen andern übertragen“ unterscheidet nicht nach Art der Übertragung; das Modell nimmt Rechtsgeschäft und Exekution als zwei Arten der Übertragung (`Uebertragungsart`). Was „Substanz“ ist, ist eine Tatsachenfrage der Eingabe. RS0004303 spricht nur vom Nutzungsrecht an einer Wohnung; das Modell wendet es nur dort an (Eingabe `nutzungsrechtAnWohnung`), bei anderen Gebrauchsrechten ohne Zustimmung trifft die Rechtsprechung dort keine Aussage (`none`).
* § 508 Satz 1: „Alle Benützungen, die sich ohne Störung des Gebrauchsberechtigten aus der Sache schöpfen lassen, kommen dem Eigenthümer zu Statten“: Das Modell führt die Eingabe, ob sich eine Benützung ohne Störung schöpfen lässt (`benuetzungKommtEigentuemerZugute508`); den Wert des Nutzens rechnet es nicht aus.
* § 508 Satz 3: Der Wortlaut sagt, der Berechtigte müsse den Überschuss tragen „oder vom Gebrauche abstehen“; wer wählt, sagt er nicht. Das Modell bestimmt, dass der Berechtigte vor der Wahl steht (`berechtigterMussWaehlen508`), und rechnet bei der Wahl „Überschuss tragen“ den Überschuss als seinen Anteil aus (`verteilung508`); wählt er das Abstehen, regelt § 508 die Kostenverteilung nicht (`none`). Der Nutzen, der dem Eigentümer übrig bleibt, ist als Zahl der Eingabe geführt. Beim Versorgungswohnrecht nach der Rechtsprechung steht der Berechtigte nicht vor der Wahl.

### Übertragung des Gebrauchsrechts im Wege der Exekution
**Art:** Einschränkung

**Wortlaut:** § 507 ABGB (`NOR12018234`): Der Berechtigte „darf auch das Recht an keinen andern übertragen“.

**Rechtsprechung:** OGH RS0015256 (`ECLI:AT:OGH0002:1956:RS0015256`): Der Exekutionsführung auf das Gebrauchsrecht stehe nichts im Wege, wenn der Eigentümer zustimmt. OGH RS0004303 (`ECLI:AT:OGH0002:1966:RS0004303`): Exekution sei nur mit Zustimmung des Eigentümers zulässig, außer wenn das Maß des Gebrauches nicht von den Bedürfnissen des Berechtigten abhängt.

**Modell:** Der Wortlaut verbietet jede Übertragung; die Rechtsprechung lässt die Exekution unter diesen Bedingungen zu. `Lesart507` führt beide; sie weichen nur bei der Exekution ab (`lesarten_507_weichen_nur_ab`, `wortlaut_verbietet_jede_uebertragung`, `exekution_nach_rechtsprechung`). Mit Zustimmung des Eigentümers ist die Exekution zulässig (RS0015256, RS0004303); ohne Zustimmung gilt für das Nutzungsrecht an einer Wohnung RS0004303 (nur mit Zustimmung, außer das Maß hängt nicht vom Bedürfnis ab), für andere Gebrauchsrechte trifft die Rechtsprechung keine Aussage. Dass die rechtsgeschäftliche Übertragung verboten bleibt, ist die Annahme des Modells; die Rechtssätze regeln nur die Exekution.

### Kosten der Erhaltung beim Versorgungswohnrecht
**Art:** Einschränkung

**Wortlaut:** § 508 ABGB Satz 3 (`NOR12018235`): „Nur wenn die Kosten denjenigen Nutzen übersteigen, der dem Eigenthümer übrig bleibt, muß der Berechtigte den Ueberschuß tragen, oder vom Gebrauche abstehen.“

**Rechtsprechung:** OGH RS0011777 (`ECLI:AT:OGH0002:1967:RS0011777`): Im Falle eines zu Versorgungszwecken eingeräumten Wohnungsrechtes müsse der Eigentümer die Kosten der Instandhaltung ohne Einschränkung tragen, soweit dies zur Erreichung des Zweckes der Dienstbarkeit erforderlich ist.

**Modell:** Der Wortlaut begrenzt die Kostentragung des Eigentümers mit seinem Nutzen und lässt den Überschuss den Berechtigten treffen; die Rechtsprechung nimmt das zu Versorgungszwecken eingeräumte Wohnungsrecht davon aus. `Lesart508` führt beide; die Kosten sind die erforderlichen Instandhaltungskosten. Die Lesarten weichen nur beim Versorgungszweck und bei Kosten über dem Nutzen ab (`lesarten_508_weichen_nur_ab`, `beispiele_gebrauchsrecht_nutzen_lasten`).

## Befunde

* **§ 505: Der Nutzen ist nur angemessen, wenn Stand, Gewerbe und Hauswesen ihn tragen (`nutzen505_angemessen_gdw`); das übrige Vermögen ist kein Maßstab und im Modell nicht vorgesehen.**
* **§ 506: Veränderungen in Stand und Gewerbe geben keinen Anspruch auf mehr (`kein_anspruch_auf_mehr`); zum Hauswesen sagt § 506 nichts (`hauswesen_keine_aussage`).**
* **§ 507: Substanzänderung und Übertragung sind verboten (`verbote_507`); der Wortlaut verbietet jede Übertragung (`wortlaut_verbietet_jede_uebertragung`); die Rechtsprechung lässt die Exekution mit Zustimmung des Eigentümers zu, beim Nutzungsrecht an einer Wohnung auch ohne Zustimmung, wenn das Maß vom Bedürfnis unabhängig ist (`exekution_nach_rechtsprechung`, `lesarten_507_weichen_nur_ab`).**
* **§ 508: Benützungen, die sich ohne Störung des Gebrauchsberechtigten schöpfen lassen, kommen dem Eigentümer zugute (`benuetzung_ohne_stoerung_eigentuemer`); die Anteile ergeben die Kosten (`anteile508_ergeben_kosten`); der Eigentümer trägt höchstens seinen Nutzen, den Überschuss der Berechtigte, der auch vom Gebrauch abstehen kann (`eigentuemer_hoechstens_nutzen`, `berechtigter_nur_ueberschuss`, `abstehen_keine_verteilung`); beim Versorgungswohnrecht weicht die Rechtsprechung ab (`lesarten_508_weichen_nur_ab`).**

**Annahmen:** (1) Alle Tatsachen sind Eingaben ohne Voreinstellung; Angemessenheit ist eine Wertung. (2) `none` heißt nur: Die Vorschrift regelt den Fall nicht; es heißt nicht „kein Anspruch“. (3) Beträge sind in Cent, Bedürfnisse in einer gemeinsamen Einheit. (4) Die Kosten in § 508 sind die Instandhaltungskosten (RS0011773: nicht die der Errichtung) und stehen als eine Zahl der Eingabe.

## Nicht modelliert

* § 505: „Ohne Rücksicht auf sein übriges Vermögen“: Das Vermögen ist kein Maßstab; das Modell hat dafür keine Eingabe, weil kein Maßstab zu rechnen wäre.
* § 505, § 506: Berechnung des angemessenen Nutzens und des Bedürfnisses; Auslegung vertraglicher Erhaltungspflichten (RS0015206). § 506 Satz 1 („Das Bedürfniß ist nach dem Zeitpuncte der Bewilligung des Gebrauches zu bestimmen“): Wie das Bedürfnis zu diesem Zeitpunkt bestimmt wird, ist nicht modelliert; das bewilligte Bedürfnis ist Eingabe (`anspruchAufMehr506`).
* § 507: Begriff der Substanz; Exekution auf das Gebrauchsrecht im Einzelnen (Verwertung durch Vermietung, RS0004303).
* § 508: „Alle ordentliche und außerordentliche, auf der Sache haftende Lasten“ und die Erhaltung „in gutem Stande“ gehen in der einen Zahl der Kosten auf (Annahme 4); der Wert der Benützungen des Eigentümers nach Satz 1 ist Eingabe. Ausstattungsstandard (RS0011809, RS0011814, RS0113964), Errichtungskosten (RS0011773), Aufwandersatz (RS0011790), § 1097 (RS0011801), Übergabsvertrag und Bescheid (RS0011803, RS0011794), einseitige Änderung des Wohnungsrechts (RS0011787), Verbesserungspflicht (zweiter Satz des RS0011777).
* Rechtsprechung zu diesen Paragraphen jenseits der ersten zehn gelesenen Treffer (§ 508), VwGH und VfGH.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 505 bis 508 ABGB (Gebrauchsrecht: angemessener Nutzen, Bedürfnis zur Zeit der Bewilligung, Substanz, Übertragung, Lasten und Kosten, Lesarten), OGH RS0015256, RS0004303, RS0011777 | `nutzen505_angemessen_gdw`, `kein_anspruch_auf_mehr`, `exekution_nach_rechtsprechung`, `lesarten_507_weichen_nur_ab`, `benuetzung_ohne_stoerung_eigentuemer`, `berechtigter_nur_ueberschuss`, `lesarten_508_weichen_nur_ab`

namespace AustrianLawLean.ABGB.GebrauchsrechtNutzenLasten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Angemessener Nutzen (§ 505 ABGB) -/

/-- § 505 ABGB: Wer das Gebrauchsrecht einer Sache hat, darf, ohne Rücksicht auf sein übriges Vermögen, den seinem Stand, seinem Gewerbe und seinem Hauswesen angemessenen Nutzen davon ziehen. Der
    Nutzen ist angemessen, wenn er allen drei Maßstäben entspricht; das übrige Vermögen ist kein Maßstab und hat im Modell keine Eingabe. -/
def nutzenAngemessen505 (stand gewerbe hauswesen : Wertung) : Wertung :=
  und (und stand gewerbe) hauswesen

/-- **Befund (§ 505):** Der Nutzen ist nur angemessen, wenn Stand, Gewerbe und Hauswesen ihn tragen; ein verneinter Maßstab verneint ihn. -/
theorem nutzen505_angemessen_gdw (s g h : Wertung) :
    (nutzenAngemessen505 s g h = ja ↔ (s = ja ∧ g = ja ∧ h = ja)) ∧
      (nutzenAngemessen505 s g h = nein ↔ (s = nein ∨ g = nein ∨ h = nein)) := by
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

/-- Ob die Übertragung des Rechts zulässig ist: `some false` unzulässig, `some true` zulässig, `none` von den Rechtssätzen nicht entschieden. Nach dem Wortlaut nie. Nach der
    Rechtsprechung die Exekution, wenn der Eigentümer zustimmt (RS0015256, RS0004303); ohne Zustimmung beim Nutzungsrecht an einer Wohnung nur, wenn das Maß des Gebrauchs nicht vom Bedürfnis des
    Berechtigten abhängt (RS0004303; sonst unzulässig); bei anderen Gebrauchsrechten ohne Zustimmung sagt die Rechtsprechung nichts (`none`). Die rechtsgeschäftliche Übertragung bleibt nach dem Wortlaut
    verboten. -/
def uebertragungZulaessig507 (l : Lesart507) (art : Uebertragungsart)
    (eigentuemerStimmtZu massUnabhaengigVomBeduerfnis nutzungsrechtAnWohnung : Bool) : Option Bool :=
  match l, art with
  | .wortlaut, _ => some false
  | .rechtsprechung, .rechtsgeschaeft => some false
  | .rechtsprechung, .exekution =>
    if eigentuemerStimmtZu then some true
    else if nutzungsrechtAnWohnung then some massUnabhaengigVomBeduerfnis
    else none

/-- **Befund (§ 507):** Substanzänderung und Übertragung sind verboten, der Gebrauch ist nicht geregelt. -/
theorem verbote_507 :
    erlaubt507 .substanzVeraendern = some false ∧ erlaubt507 .rechtUebertragen = some false ∧ erlaubt507 .sacheGebrauchen = none := by
  decide

/-- **Befund (§ 507):** Nach dem Wortlaut ist keine Übertragung zulässig. -/
theorem wortlaut_verbietet_jede_uebertragung (art : Uebertragungsart) (z m w : Bool) : uebertragungZulaessig507 .wortlaut art z m w = some false := by
  simp [uebertragungZulaessig507]

/-- **Befund (RS0015256, RS0004303):** Nach der Rechtsprechung ist die Exekution mit Zustimmung des Eigentümers zulässig; beim Nutzungsrecht an einer Wohnung ohne Zustimmung nur, wenn
    das Maß des Gebrauchs nicht vom Bedürfnis abhängt; bei anderen Gebrauchsrechten ohne Zustimmung entscheidet sie nichts. -/
theorem exekution_nach_rechtsprechung (m w : Bool) :
    uebertragungZulaessig507 .rechtsprechung .exekution true m w = some true ∧
    uebertragungZulaessig507 .rechtsprechung .exekution false true true = some true ∧
    uebertragungZulaessig507 .rechtsprechung .exekution false false true = some false ∧
    uebertragungZulaessig507 .rechtsprechung .exekution false m false = none := by
  simp [uebertragungZulaessig507]

/-- **Befund (Lesarten zu § 507):** Die Lesarten weichen nur bei der Exekution ab, und nur wenn der Eigentümer zustimmt, das Recht kein Wohnungsnutzungsrecht ist oder das Maß vom Bedürfnis
    unabhängig ist. -/
theorem lesarten_507_weichen_nur_ab (art : Uebertragungsart) (z m w : Bool)
    (h : uebertragungZulaessig507 .wortlaut art z m w ≠ uebertragungZulaessig507 .rechtsprechung art z m w) :
    art = .exekution ∧ (z = true ∨ w = false ∨ m = true) := by
  cases art <;> cases z <;> cases m <;> cases w <;> simp_all [uebertragungZulaessig507]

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

/-- Die Wahl des Berechtigten nach § 508 Satz 3. -/
inductive Wahl508 where
  /-- „den Ueberschuß tragen“. -/
  | ueberschussTragen
  /-- „vom Gebrauche abstehen“. -/
  | vomGebrauchAbstehen
  deriving DecidableEq, Repr

/-- § 508 ABGB Satz 1: Alle Benützungen, die sich ohne Störung des Gebrauchsberechtigten aus der Sache schöpfen lassen, kommen dem Eigentümer zu Statten (`some true`). Lässt sich die Benützung
    nur mit Störung schöpfen, regelt Satz 1 nichts (`none`). Den Wert dieser Benützungen rechnet das Modell nicht (siehe `nutzenDesEigentuemers` in `verteilung508`). -/
def benuetzungKommtEigentuemerZugute508 (laesstSichOhneStoerungSchoepfen : Bool) : Option Bool :=
  if laesstSichOhneStoerungSchoepfen then some true else none

/-- Muss der Berechtigte den Überschuss tragen oder vom Gebrauch abstehen? Nur wenn die Kosten den Nutzen übersteigen; beim zu Versorgungszwecken eingeräumten Wohnungsrecht nach der Rechtsprechung
    (RS0011777) steht er nie vor dieser Wahl, weil der Eigentümer die erforderlichen Instandhaltungskosten ohne Einschränkung trägt. -/
def berechtigterMussWaehlen508 (l : Lesart508) (versorgungszweck : Bool) (kosten nutzenDesEigentuemers : Nat) : Bool :=
  match l, versorgungszweck with
  | .rechtsprechungVersorgung, true => false
  | _, _ => decide (nutzenDesEigentuemers < kosten)

/-- § 508 ABGB Sätze 2 und 3: Der Eigentümer muss alle auf der Sache haftenden Lasten tragen und die Sache auf seine Kosten in gutem Stand erhalten; nur wenn die Kosten den Nutzen übersteigen, der ihm übrig
    bleibt, muss der Berechtigte den Überschuss tragen oder vom Gebrauch abstehen. Wählt der Berechtigte, den Überschuss zu tragen (oder steht er nicht vor der Wahl), trägt der Eigentümer bis zur Höhe seines
    Nutzens, der Berechtigte den Überschuss. Steht er vor der Wahl und wählt das Abstehen, regelt § 508 die Kostenverteilung nicht (`none`). Bei einem zu Versorgungszwecken eingeräumten Wohnungsrecht trägt der Eigentümer
    nach der Rechtsprechung die erforderlichen Instandhaltungskosten ohne Einschränkung. -/
def verteilung508 (l : Lesart508) (versorgungszweck : Bool) (wahl : Wahl508) (kosten nutzenDesEigentuemers : Nat) : Option Verteilung508 :=
  if berechtigterMussWaehlen508 l versorgungszweck kosten nutzenDesEigentuemers && decide (wahl = .vomGebrauchAbstehen) then none
  else
    some (match l, versorgungszweck with
      | .rechtsprechungVersorgung, true => ⟨kosten, 0⟩
      | _, _ => ⟨min kosten nutzenDesEigentuemers, kosten - nutzenDesEigentuemers⟩)

/-- **Befund (§ 508 Satz 1):** Benützungen, die sich ohne Störung des Gebrauchsberechtigten schöpfen lassen, kommen dem Eigentümer zugute; sonst sagt Satz 1 nichts. -/
theorem benuetzung_ohne_stoerung_eigentuemer :
    benuetzungKommtEigentuemerZugute508 true = some true ∧ benuetzungKommtEigentuemerZugute508 false = none := by
  decide

/-- **Befund (§ 508):** Wo die Verteilung bestimmt ist, ergeben die Anteile die Kosten. -/
theorem anteile508_ergeben_kosten (l : Lesart508) (v : Bool) (w : Wahl508) (k n : Nat) (x : Verteilung508) (hx : verteilung508 l v w k n = some x) :
    x.eigentuemer + x.berechtigter = k := by
  unfold verteilung508 at hx
  split at hx
  · simp at hx
  · cases l <;> cases v <;> simp at hx <;> subst hx <;> simp <;> omega

/-- **Befund (§ 508):** Nach dem Wortlaut trägt der Berechtigte bei der Wahl „Überschuss tragen“ nur den Überschuss; er trägt etwas genau dann, wenn die Kosten den Nutzen übersteigen. -/
theorem berechtigter_nur_ueberschuss (k n : Nat) :
    verteilung508 .wortlaut false .ueberschussTragen k n = some ⟨min k n, k - n⟩ ∧
      (0 < k - n ↔ berechtigterMussWaehlen508 .wortlaut false k n = true) := by
  simp [verteilung508, berechtigterMussWaehlen508]
  omega

/-- **Befund (§ 508):** Wählt der Berechtigte bei übersteigenden Kosten das Abstehen vom Gebrauch, regelt § 508 die Verteilung nicht; übersteigen sie den Nutzen nicht, ist die Wahl ohne Bedeutung. -/
theorem abstehen_keine_verteilung (k n : Nat) :
    (n < k → verteilung508 .wortlaut false .vomGebrauchAbstehen k n = none) ∧
      (k ≤ n → verteilung508 .wortlaut false .vomGebrauchAbstehen k n = verteilung508 .wortlaut false .ueberschussTragen k n) := by
  constructor
  · intro h
    simp [verteilung508, berechtigterMussWaehlen508, h]
  · intro h
    have h' : ¬ n < k := by omega
    simp [verteilung508, berechtigterMussWaehlen508, h']

/-- **Befund (§ 508):** Der Eigentümer trägt nach dem Wortlaut nie mehr als seinen Nutzen. -/
theorem eigentuemer_hoechstens_nutzen (w : Wahl508) (k n : Nat) (x : Verteilung508) (hx : verteilung508 .wortlaut false w k n = some x) :
    x.eigentuemer ≤ n := by
  unfold verteilung508 at hx
  split at hx
  · simp at hx
  · simp at hx
    subst hx
    exact Nat.min_le_right k n

/-- **Befund (Lesarten zu § 508):** Die Lesarten weichen nur beim Versorgungszweck ab, und nur wenn die Kosten den Nutzen übersteigen. -/
theorem lesarten_508_weichen_nur_ab (v : Bool) (w : Wahl508) (k n : Nat)
    (h : verteilung508 .wortlaut v w k n ≠ verteilung508 .rechtsprechungVersorgung v w k n) :
    v = true ∧ n < k := by
  cases v <;> cases w <;> simp_all [verteilung508, berechtigterMussWaehlen508] <;> omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen. -/
theorem beispiele_gebrauchsrecht_nutzen_lasten :
    nutzenAngemessen505 ja ja ja = ja ∧ nutzenAngemessen505 ja nein ja = nein ∧ nutzenAngemessen505 ja offen ja = offen ∧
    anspruchAufMehr506 .stand 10 11 = some false ∧ anspruchAufMehr506 .stand 10 10 = none ∧ anspruchAufMehr506 .gewerbe 10 11 = some false ∧
    anspruchAufMehr506 .gewerbe 10 9 = none ∧ anspruchAufMehr506 .hauswesen 10 11 = none ∧
    erlaubt507 .substanzVeraendern = some false ∧ erlaubt507 .sacheGebrauchen = none ∧
    uebertragungZulaessig507 .wortlaut .exekution true true true = some false ∧ uebertragungZulaessig507 .rechtsprechung .exekution true false true = some true ∧
    uebertragungZulaessig507 .rechtsprechung .exekution false true true = some true ∧ uebertragungZulaessig507 .rechtsprechung .exekution false false true = some false ∧
    uebertragungZulaessig507 .rechtsprechung .exekution false true false = none ∧
    uebertragungZulaessig507 .rechtsprechung .rechtsgeschaeft true true true = some false ∧
    benuetzungKommtEigentuemerZugute508 true = some true ∧ benuetzungKommtEigentuemerZugute508 false = none ∧
    verteilung508 .wortlaut false .ueberschussTragen 100 100 = some ⟨100, 0⟩ ∧ verteilung508 .wortlaut false .ueberschussTragen 101 100 = some ⟨100, 1⟩ ∧
    verteilung508 .wortlaut false .ueberschussTragen 50 100 = some ⟨50, 0⟩ ∧ verteilung508 .wortlaut false .vomGebrauchAbstehen 101 100 = none ∧
    verteilung508 .wortlaut false .vomGebrauchAbstehen 100 100 = some ⟨100, 0⟩ ∧
    verteilung508 .rechtsprechungVersorgung true .vomGebrauchAbstehen 150 100 = some ⟨150, 0⟩ ∧
    verteilung508 .rechtsprechungVersorgung false .ueberschussTragen 150 100 = some ⟨100, 50⟩ ∧
    berechtigterMussWaehlen508 .wortlaut false 101 100 = true ∧ berechtigterMussWaehlen508 .wortlaut false 100 100 = false ∧
    berechtigterMussWaehlen508 .rechtsprechungVersorgung true 101 100 = false := by
  decide

end AustrianLawLean.ABGB.GebrauchsrechtNutzenLasten
