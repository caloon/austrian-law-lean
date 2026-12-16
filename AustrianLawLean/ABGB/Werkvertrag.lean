import AustrianLawLean.ABGB.DienstvertragBegriff
import AustrianLawLean.ABGB.DienstvertragPflichten
import AustrianLawLean.Grundlagen.Wertung

/-!
# Werkvertrag: Ausführung, Abgrenzung zum Kauf, Fürsorgepflicht, Tod und Verlagsvertrag (§§ 1165, 1166, 1167, 1169, 1171, 1172 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1165 (`NOR12018905`, im Abschnitt „2. Werkvertrag.“), § 1166 (`NOR12018906`), § 1167 (`NOR40018134`, Überschrift „Gewährleistung“), § 1169 (`NOR12018910`, Überschrift „Fürsorgepflicht“), § 1171 (`NOR12018913`, Überschrift „Erlöschen durch Tod“) und § 1172 (`NOR12018914`, im Abschnitt „3. Verlagsvertrag.“), im Sechsundzwanzigsten Hauptstück. Die Paragraphen 1168 bis 1168a, 1170 bis 1170b (Entgelt, Gefahr, Sicherstellung) stehen in `ABGB.WerkvertragEntgelt` (§ 1168 Abs 1 in `KSchG.Werkleistungen`); der Begriff des Werkvertrags (§ 1151) in `ABGB.DienstvertragBegriff`.

Zitate:
* **§ 1165 ABGB:** „Der Unternehmer ist verpflichtet, das Werk persönlich oder unter seiner persönlichen Verantwortung ausführen zu lassen.“
* **§ 1166 ABGB:** „Hat derjenige, der die Verfertigung einer Sache übernommen hat, den Stoff dazu zu liefern, so ist der Vertrag im Zweifel als Kaufvertrag; liefert aber der Besteller den Stoff, im Zweifel als Werkvertrag zu betrachten.“
* **§ 1167 ABGB (Verweisvorschrift, nur zitiert):** „Bei Mängeln des Werkes kommen die für entgeltliche Verträge überhaupt geltenden Bestimmungen (§§ 922 bis 933b) zur Anwendung.“
* **§ 1169 ABGB:** „Die Bestimmungen des § 1157, mit Ausnahme der die Regelung der Dienstleistungen und die Arbeits- und Erholungszeit betreffenden, finden auf den Werkvertrag sinngemäße Anwendung.“
* **§ 1171 ABGB:** „Ein Werkvertrag über Arbeiten, bei denen es auf die besonderen persönlichen Eigenschaften des Unternehmers ankommt, erlischt durch dessen Tod und seine Erben können nur den Preis für den zubereiteten brauchbaren Stoff und einen dem Werte der geleisteten Arbeit angemessenen Teil des Entgelts fordern. Stirbt der Besteller, so bleiben die Erben an den Vertrag gebunden.“
* **§ 1172 ABGB:** „Durch den Verlagsvertrag verpflichtet sich der Urheber eines Werkes der Literatur, der Tonkunst oder der bildenden Künste oder sein Rechtsnachfolger, das Werk einem anderen zur Vervielfältigung und Verbreitung für eigene Rechnung zu überlassen, dieser (der Verleger) dagegen, das Werk zu vervielfältigen und die Vervielfältigungsstücke zu verbreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1165 (165 Treffer), § 1166 (17 Treffer), § 1167 (236 Treffer), § 1169 (30 Treffer) und § 1172 (30 Treffer): jeweils die ersten zehn Treffer gelesen, die übrigen nicht abgefragt; § 1171: 0 Treffer. Nicht abgefragt: VwGH und VfGH.
* **§ 1165, OGH RS0021694** (`ECLI:AT:OGH0002:1980:RS0021694`, zuletzt 2026): »Der Unternehmer hat das Werk, soweit eine Detailvereinbarung nicht besteht, so auszuführen, wie es der Übung des redlichen Verkehrs entspricht und für Werke solcher Art üblich oder angemessen ist.« **RS0021716** (`ECLI:AT:OGH0002:1977:RS0021716`): Es obliege dem Unternehmer, das Werk so auszuführen, dass es alle ausdrücklich oder vermöge der Natur des Geschäftes stillschweigend bedungenen Eigenschaften hat (Wortlaut gekürzt). **RS0021494** (`ECLI:AT:OGH0002:1984:RS0021494`): Beim Werkvertrag komme es »auf das Ergebnis der Arbeitsleistung als eine in sich geschlossene Einheit an« (Wortlaut gekürzt; den Rest des Rechtssatzes zur Abgrenzung vom Arbeitsvertrag habe ich nicht in voller Länge zitiert).
* **§ 1166, OGH RS0021657** (`ECLI:AT:OGH0002:1951:RS0021657`, zuletzt 2026): »Für die Abgrenzung von Kaufvertrag und Werkvertrag kommt es nicht darauf an, ob eine vertretbare oder unvertretbare Sache zu liefern ist, sondern ob die zu liefernde Sache nach besonderen Wünschen des Bestellers über Maße, Ausstattung usw hergestellt werden soll.« **RS0021671** (`ECLI:AT:OGH0002:1965:RS0021671`, zuletzt 2018): »Abgrenzung des Werkvertrages vom Kaufvertrag durch Überwiegen der Arbeit; ein Werkvertrag liegt insbesondere bei nicht reversibler Individualisierung des Materials vor.« **RS0017126** (`ECLI:AT:OGH0002:1994:RS0017126`): Hat der Käufer auch die Montage bestellt, habe der Verkäufer damit eine dem Werkvertragsrecht typische selbständige Nebenpflicht zu erfüllen (Wortlaut gekürzt).
* **§ 1167, OGH RS0018753** (`ECLI:AT:OGH0002:1952:RS0018753`): Ist der Unternehmer mit der Beseitigung des Mangels in Verzug, dürfe der Besteller den Mangel selbst beseitigen und Ersatz der erforderlichen Aufwendungen verlangen (Wortlaut gekürzt). **RS0021872** und **RS0021730** (Zurückbehaltung bis zur Behebung der Mängel) und **RS0022044** (Unverhältnismäßigkeit des Verbesserungsaufwands) habe ich in den ersten zehn Treffern gesehen; die Gewährleistungsfolgen sind nicht modelliert.
* **§ 1169, OGH RS0021602** (`ECLI:AT:OGH0002:1970:RS0021602`, zuletzt 2020): »Den Besteller eines Werkes trifft einen ähnliche Fürsorgepflicht wie den Dienstgeber, die ebenfalls unabdingbar ist und auch Sachschaden umfasst.« **RS0123294** (`ECLI:AT:OGH0002:2008:RS0123294`): Die auf § 1169 gestützte Koordinationspflicht des Bauherrn werde im Regelungsbereich des BauKG durch dieses als Schutzgesetz konkretisiert; das BauKG verdränge als lex specialis den bisherigen Ansatz bei § 1169 (Wortlaut gekürzt). **RS0123728** (`ECLI:AT:OGH0002:2008:RS0123728`): Den Besteller treffe eine vertragliche Verkehrssicherungspflicht als Nebenpflicht aus dem Werkvertrag, mögliche Gefahrenquellen zu beseitigen (Wortlaut gekürzt). **RS0021827** (`ECLI:AT:OGH0002:1963:RS0021827`): Die Fürsorgepflicht des Bestellers bestehe als Nebenverpflichtung aus dem Werkvertrag (Wortlaut gekürzt).
* **§ 1172, OGH RS0106757** (`ECLI:AT:OGH0002:1996:RS0106757`, 1 Ob 2169/96v): »Auf den Verlagsvertrag können die Bestimmungen über den Werkvertrag nicht ohne weiteres angewendet werden (vergleiche SZ 27/208).« **RS0022079** (`ECLI:AT:OGH0002:1987:RS0022079`): Verlagsvertragsverhältnisse könnten abgesehen von den Fällen der §§ 29 ff UrhG auch als Dauerschuldverhältnisse aus wichtigen Gründen vorzeitig aufgelöst werden (Wortlaut gekürzt). **RS0015936** (`ECLI:AT:OGH0002:1954:RS0015936`): Stillschweigender Abschluss eines Verlagsvertrages (nur die Überschrift des Rechtssatzes gelesen).

## Spannungen

### Abgrenzung von Kauf und Werkvertrag nach besonderen Wünschen, nicht nach der Stofflieferung
**Art:** Ergänzung

**Wortlaut:** § 1166 „Hat derjenige, der die Verfertigung einer Sache übernommen hat, den Stoff dazu zu liefern, so ist der Vertrag im Zweifel als Kaufvertrag; liefert aber der Besteller den Stoff, im Zweifel als Werkvertrag zu betrachten.“ (`NOR12018906`; die Regel knüpft an die Lieferung des Stoffes und gilt nur „im Zweifel“)

**Rechtsprechung:** OGH RS0021657 (1951, zuletzt 2026): »Für die Abgrenzung von Kaufvertrag und Werkvertrag kommt es nicht darauf an, ob eine vertretbare oder unvertretbare Sache zu liefern ist, sondern ob die zu liefernde Sache nach besonderen Wünschen des Bestellers über Maße, Ausstattung usw hergestellt werden soll.« RS0021671: Abgrenzung »durch Überwiegen der Arbeit; ein Werkvertrag liegt insbesondere bei nicht reversibler Individualisierung des Materials vor«.

**Modell:** `artWortlaut` gibt nach dem Wortlaut die Zweifelsregel wieder, `artRspr` knüpft an die besonderen Wünsche des Bestellers; `lesarten_1166_weichen_ab` beweist am Fall ‚Stoff vom Unternehmer, nach besonderen Wünschen hergestellt‘, dass der Wortlaut Kauf, die Rechtsprechung Werkvertrag ergibt. Dass die Rechtsprechung die Zweifelsregel nicht überall verdrängt (sie gilt nur „im Zweifel“), ist nicht gelesen; das Modell lässt bei offener Wertung das Ergebnis offen.

**Wortlautfragen ohne Rechtssatz, die das Modell offenlässt oder nach dem Wortlaut entscheidet** (nicht als Spannung geführt):
* § 1165 sagt nicht, was gilt, wenn der Unternehmer das Werk weder persönlich noch unter persönlicher Verantwortung ausführen lässt; das Modell gibt nur, ob die Verpflichtung erfüllt ist (nicht die Rechtsfolge einer Verletzung). Ob ein Gehilfe zulässig ist, ergibt sich aus „ausführen zu lassen“; die Zulässigkeit der Weitergabe an einen Subunternehmer ist nicht gelesen.
* § 1169 sagt „sinngemäße Anwendung“ des § 1157. Was die Hausgemeinschaft nach Abs 2 für den Besteller bedeutet, sagt der Text nicht; das Modell wendet die Pflichtenliste unverändert an (ohne die zwei ausgenommenen Pflichten). § 1164 zählt § 1169 nicht auf; RS0021602 nennt die Fürsorgepflicht des Bestellers unabdingbar, das Modell führt das nicht als eigene Regel.
* § 1171 Satz 1 lässt offen, welche Arbeiten auf „die besonderen persönlichen Eigenschaften des Unternehmers“ ankommen; das Modell nimmt es als Wertung. Wer die Erben im Verhältnis zum Preis des Stoffes und zum Teil des Entgelts im Einzelnen bezahlt, sagt der Text nicht; das Modell rechnet nur die Summe der beiden Posten. Zu § 1171 gibt es keine Rechtsprechung (0 Treffer).
* § 1172 verlangt, dass der Urheber „oder sein Rechtsnachfolger“ das Werk überlässt; ob eine Überlassung durch einen Dritten ausreicht, sagt der Text nicht. Das Modell verlangt Urheber oder Rechtsnachfolger.

## Befunde

* **§ 1165: Die Verpflichtung ist erfüllt, wenn der Unternehmer persönlich leistet oder das Werk unter seiner persönlichen Verantwortung ausführen lässt; anders als der Dienstnehmer nach § 1153 darf er Gehilfen einsetzen (`persoenlich_erfuellt`, `gehilfe_unter_verantwortung_erfuellt`, `werk_gehilfe_zulaessig_dienst_nicht`, `ohne_beides_nicht_erfuellt`).**
* **§ 1166: Im Zweifel Kaufvertrag, wenn der Unternehmer den Stoff liefert, Werkvertrag, wenn der Besteller ihn liefert; die Rechtsprechung stellt auf besondere Wünsche des Bestellers ab (`zweifel_unternehmer_liefert`, `zweifel_besteller_liefert`, `lesarten_1166_weichen_ab`, `rspr_offen_bleibt_offen`).**
* **§ 1169: Von § 1157 gelten sinngemäß die Fürsorge für Räume und Gerätschaften und (bei Hausgemeinschaft) Wohn- und Schlafraum und Verpflegung; nicht die Regelung der Dienstleistungen und die Arbeits- und Erholungszeit (`pflichten1169_ohne_dienstleistungen`, `pflichten1169_nur_aus_1157`, `pflichten1169_anzahl`).**
* **§ 1171: Der Werkvertrag erlischt durch den Tod des Unternehmers, wenn es auf seine besonderen persönlichen Eigenschaften ankommt; der Tod des Bestellers beendet ihn nie (`tod_besteller_erloschen_nie`, `tod_unternehmer_persoenlich`, `tod_unternehmer_nicht_persoenlich`, `forderung_erben_summe`).**
* **§ 1172: Verlagsvertrag liegt vor, wenn der Urheber oder sein Rechtsnachfolger ein Werk der Literatur, Tonkunst oder bildenden Künste zur Vervielfältigung und Verbreitung für eigene Rechnung überlässt und der Verleger sich zu Vervielfältigung und Verbreitung verpflichtet (`verlagsvertrag_vollstaendig`, `verlagsvertrag_scheitert_je_merkmal`).**

**Annahmen:** (1) Alle Tatsachen (Stofflieferung, persönliche Leistung, Werkart, Rechtsnachfolge, Tod) sind Eingaben. (2) „Persönliche Verantwortung“, ‚besondere persönliche Eigenschaften‘ und ‚nach besonderen Wünschen hergestellt‘ sind Wertungen (`ja`, `nein`, `offen`; Kleene-Verknüpfung). (3) Geld in ganzen Cent.

## Nicht modelliert

* § 1165: die Qualität der Ausführung (RS0021694, RS0021716), die Unterscheidung vom Dienstvertrag im Einzelnen (RS0021494 und die weiteren Rechtssätze; siehe `ABGB.DienstvertragBegriff`) und die Rechtsfolgen der Verletzung.
* § 1166: gemischte Verträge und die Montage (RS0017126, RS0019497) und die Einzelfälle der Abgrenzung (RS0021671, RS0021690).
* § 1167: Verweisvorschrift auf die Gewährleistungsbestimmungen der §§ 922 bis 933b; die Gewährleistungsfolgen (Verbesserung, Preisminderung, Wandlung, Selbstverbesserung RS0018753, Zurückbehaltung RS0021872) sind nicht modelliert.
* § 1169: Umfang der Fürsorgepflicht des Bestellers (RS0021602, RS0021827, RS0123728), das Verhältnis zum BauKG (RS0123294) und die Rechtsfolgen.
* § 1171: der Anspruch der Erben im Einzelnen (Betrag des Stoffes und des angemessenen Teils des Entgelts) und die Wirkungen für laufende Aufträge.
* § 1172: Rechte und Pflichten aus dem Verlagsvertrag (RS0022000, RS0121775), Auflösung aus wichtigen Gründen (RS0022079, RS0022033), das Verhältnis zum Werkvertragsrecht (RS0106757) und das Urheberrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1165–1167, 1169, 1171, 1172 ABGB, OGH RS0021657, RS0021671, RS0021602 | `werk_gehilfe_zulaessig_dienst_nicht`, `lesarten_1166_weichen_ab`, `pflichten1169_ohne_dienstleistungen`, `tod_besteller_erloschen_nie`

namespace AustrianLawLean.ABGB.Werkvertrag

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.DienstvertragPflichten (Fuersorge pflichten1157)

/-! ## Persönliche Ausführung (§ 1165) -/

/-- § 1165: Der Unternehmer ist verpflichtet, das Werk persönlich oder unter seiner persönlichen Verantwortung ausführen zu lassen; das Ergebnis sagt, ob die Verpflichtung erfüllt ist. -/
def erfuellt1165 (persoenlich : Bool) (unterPersoenlicherVerantwortung : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool persoenlich) unterPersoenlicherVerantwortung

/-- **Befund (§ 1165):** Leistet der Unternehmer persönlich, ist die Verpflichtung erfüllt, gleich wie es um die Verantwortung steht. -/
theorem persoenlich_erfuellt (v : Wertung) : erfuellt1165 true v = .ja := by
  cases v <;> rfl

/-- **Befund (§ 1165, „oder“):** Lässt der Unternehmer das Werk durch Gehilfen unter seiner persönlichen Verantwortung ausführen, ist die Verpflichtung erfüllt. -/
theorem gehilfe_unter_verantwortung_erfuellt : erfuellt1165 false .ja = .ja := rfl

/-- **Befund (§ 1165):** Weder persönlich noch unter persönlicher Verantwortung: nicht erfüllt; bei offener Verantwortung bleibt es offen. -/
theorem ohne_beides_nicht_erfuellt : erfuellt1165 false .nein = .nein ∧ erfuellt1165 false .offen = .offen := by
  decide

/-- **Befund (§ 1165 gegenüber § 1153):** Der Dienstnehmer hat die Dienste im Zweifel in eigener Person zu leisten (§ 1153), der Unternehmer darf das Werk durch Gehilfen unter seiner Verantwortung ausführen lassen. -/
theorem werk_gehilfe_zulaessig_dienst_nicht (a : Bool) :
    (DienstvertragBegriff.pflichtenlage1153 false a).inEigenerPerson = true ∧ erfuellt1165 false .ja = .ja := by
  cases a <;> exact ⟨rfl, rfl⟩

/-! ## Abgrenzung Kauf und Werkvertrag (§ 1166) -/

/-- Art des Vertrags über die Verfertigung einer Sache. -/
inductive Art where
  | kaufvertrag
  | werkvertrag
  deriving DecidableEq, Repr

/-- Wer den Stoff liefert. -/
inductive Stofflieferant where
  | unternehmer
  | besteller
  deriving DecidableEq, Repr

/-- § 1166 (Wortlaut): Im Zweifel Kaufvertrag, wenn der Unternehmer den Stoff liefert; im Zweifel Werkvertrag, wenn der Besteller ihn liefert. -/
def artWortlaut : Stofflieferant → Art
  | .unternehmer => .kaufvertrag
  | .besteller => .werkvertrag

/-- § 1166 (Rechtsprechung, RS0021657): Maßgeblich ist, ob die Sache nach besonderen Wünschen des Bestellers hergestellt werden soll; dann Werkvertrag, sonst Kaufvertrag; bei offener Wertung offen. -/
def artRspr (nachBesonderenWuenschen : Wertung) : Option Art :=
  match nachBesonderenWuenschen with
  | .ja => some .werkvertrag
  | .nein => some .kaufvertrag
  | .offen => none

/-- **Befund (§ 1166):** Liefert der Unternehmer den Stoff, ist der Vertrag im Zweifel ein Kaufvertrag. -/
theorem zweifel_unternehmer_liefert : artWortlaut .unternehmer = .kaufvertrag := rfl

/-- **Befund (§ 1166):** Liefert der Besteller den Stoff, ist der Vertrag im Zweifel ein Werkvertrag. -/
theorem zweifel_besteller_liefert : artWortlaut .besteller = .werkvertrag := rfl

/-- **Lesarten (§ 1166, Spannung zu RS0021657):** Liefert der Unternehmer den Stoff und soll die Sache nach besonderen Wünschen des Bestellers hergestellt werden, gibt der Wortlaut Kauf, die Rechtsprechung Werkvertrag. -/
theorem lesarten_1166_weichen_ab :
    artWortlaut .unternehmer = .kaufvertrag ∧ artRspr .ja = some .werkvertrag ∧
    some (artWortlaut .unternehmer) ≠ artRspr .ja := by
  decide

/-- **Befund (§ 1166, Rechtsprechung):** Bei offener Wertung der besonderen Wünsche bleibt die Abgrenzung offen. -/
theorem rspr_offen_bleibt_offen : artRspr .offen = none := rfl

/-! ## Fürsorgepflicht des Bestellers (§ 1169) -/

/-- § 1169: Von § 1157 gelten sinngemäß alle Pflichten außer der Regelung der Dienstleistungen und der Arbeits- und Erholungszeit. -/
def pflichten1169 (inHausgemeinschaft : Bool) : List Fuersorge :=
  (pflichten1157 inHausgemeinschaft).filter fun p =>
    p != .dienstleistungenRegeln && p != .arbeitsUndErholungszeit

/-- **Befund (§ 1169):** Weder die Regelung der Dienstleistungen noch die Arbeits- und Erholungszeit gelten für den Werkvertrag. -/
theorem pflichten1169_ohne_dienstleistungen (h : Bool) :
    Fuersorge.dienstleistungenRegeln ∉ pflichten1169 h ∧ Fuersorge.arbeitsUndErholungszeit ∉ pflichten1169 h := by
  cases h <;> decide

/-- **Befund (§ 1169):** Jede Pflicht des Bestellers ist eine Pflicht des § 1157. -/
theorem pflichten1169_nur_aus_1157 (h : Bool) (p : Fuersorge) (hp : p ∈ pflichten1169 h) : p ∈ pflichten1157 h := by
  unfold pflichten1169 at hp
  exact (List.mem_filter.mp hp).1

/-- **Befund (§ 1169):** Ohne Hausgemeinschaft bleibt eine Pflicht (Räume und Gerätschaften), mit Hausgemeinschaft drei. -/
theorem pflichten1169_anzahl : (pflichten1169 false).length = 1 ∧ (pflichten1169 true).length = 3 := by
  decide

/-! ## Erlöschen durch Tod (§ 1171) -/

/-- Wer stirbt. -/
inductive Gestorben where
  | unternehmer
  | besteller
  deriving DecidableEq, Repr

/-- § 1171: Der Werkvertrag erlischt durch den Tod des Unternehmers, wenn es auf seine besonderen persönlichen Eigenschaften ankommt; stirbt der Besteller, bleiben die Erben gebunden. -/
def erloschen1171 (g : Gestorben) (persoenlicheEigenschaften : Wertung) : Wertung :=
  match g with
  | .unternehmer => persoenlicheEigenschaften
  | .besteller => .nein

/-- § 1171 Satz 1: Die Erben des Unternehmers können den Preis für den zubereiteten brauchbaren Stoff und einen dem Wert der geleisteten Arbeit angemessenen Teil des Entgelts fordern (Cent). -/
def forderung1171 (stoffCent arbeitsteilCent : Nat) : Nat := stoffCent + arbeitsteilCent

/-- **Befund (§ 1171 Satz 2):** Der Tod des Bestellers lässt den Vertrag nie erlöschen. -/
theorem tod_besteller_erloschen_nie (w : Wertung) : erloschen1171 .besteller w = .nein := rfl

/-- **Befund (§ 1171 Satz 1):** Kommt es auf die persönlichen Eigenschaften an, erlischt der Vertrag durch den Tod des Unternehmers. -/
theorem tod_unternehmer_persoenlich : erloschen1171 .unternehmer .ja = .ja := rfl

/-- **Befund (§ 1171 Satz 1):** Kommt es nicht darauf an, erlischt er nicht; bei offener Wertung offen. -/
theorem tod_unternehmer_nicht_persoenlich :
    erloschen1171 .unternehmer .nein = .nein ∧ erloschen1171 .unternehmer .offen = .offen := by
  decide

/-- **Befund (§ 1171 Satz 1):** Die Erben fordern Stoffpreis und angemessenen Teil des Entgelts, nicht weniger und nicht mehr. -/
theorem forderung_erben_summe (s a : Nat) : forderung1171 s a = s + a ∧ s ≤ forderung1171 s a ∧ a ≤ forderung1171 s a := by
  unfold forderung1171
  omega

/-! ## Verlagsvertrag (§ 1172) -/

/-- Art des Werkes. -/
inductive Werkart where
  | literatur
  | tonkunst
  | bildendeKuenste
  | andere
  deriving DecidableEq, Repr

/-- § 1172: Verlagsvertrag liegt vor, wenn der Urheber oder sein Rechtsnachfolger ein Werk der Literatur, der Tonkunst oder der bildenden Künste dem Verleger zur Vervielfältigung und Verbreitung für eigene Rechnung überlässt und der Verleger sich zu Vervielfältigung und Verbreitung verpflichtet. -/
def verlagsvertrag1172 (werkart : Werkart) (urheberOderRechtsnachfolger ueberlassenFuerEigeneRechnung verlegerVerpflichtet : Bool) : Bool :=
  (werkart != .andere) && urheberOderRechtsnachfolger && ueberlassenFuerEigeneRechnung && verlegerVerpflichtet

/-- **Befund (§ 1172):** Alle Merkmale erfüllt: Verlagsvertrag, für jede der drei Werkarten. -/
theorem verlagsvertrag_vollstaendig :
    verlagsvertrag1172 .literatur true true true = true ∧ verlagsvertrag1172 .tonkunst true true true = true ∧
    verlagsvertrag1172 .bildendeKuenste true true true = true := by
  decide

/-- **Befund (§ 1172, Grenzen):** Fehlt ein Merkmal (andere Werkart, nicht vom Urheber oder Rechtsnachfolger, nicht für eigene Rechnung, keine Verpflichtung des Verlegers), liegt kein Verlagsvertrag vor. -/
theorem verlagsvertrag_scheitert_je_merkmal :
    verlagsvertrag1172 .andere true true true = false ∧ verlagsvertrag1172 .literatur false true true = false ∧
    verlagsvertrag1172 .literatur true false true = false ∧ verlagsvertrag1172 .literatur true true false = false := by
  decide

end AustrianLawLean.ABGB.Werkvertrag
