import AustrianLawLean.ZPO.Verfahrenshilfe
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Voraussetzungen der Verfahrenshilfe: Ergänzungen zu § 63 ZPO

Das Modul ergänzt `Verfahrenshilfe` um die Stellen des § 63, die dort fehlen: den notwendigen Unterhalt (Abs 1 Satz 2), die Mutwilligkeit (Abs 1 Satz 3), die Verfahrenshilfe für juristische Personen, parteifähige Gebilde und Vermögensmassen (Abs 2 Satz 1) und die Geltung für den Nebenintervenienten (Abs 4). Die Bewilligung natürlicher Personen und der Anteil, den die Partei tragen kann, rechnet `Verfahrenshilfe.bewilligung`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 63 (`NOR40132674`).

Zitate:
* **§ 63 ZPO:**
  * § 63 Abs 1 Satz 2: „Als notwendiger Unterhalt ist derjenige Unterhalt anzusehen, den die Partei für sich und ihre Familie, für deren Unterhalt sie zu sorgen hat, zu einer einfachen Lebensführung benötigt.“
  * § 63 Abs 1 Satz 3: „Als mutwillig ist die Rechtsverfolgung besonders anzusehen, wenn eine nicht die Verfahrenshilfe beanspruchende Partei bei verständiger Würdigung aller Umstände des Falles, besonders auch der für die Eintreibung ihres Anspruchs bestehenden Aussichten, von der Führung des Verfahrens absehen oder nur einen Teil des Anspruchs geltend machen würde.“
  * § 63 Abs 2 Satz 1: „Einer juristischen Person oder einem sonstigen parteifähigen Gebilde ist die Verfahrenshilfe zu bewilligen, wenn die zur Führung des Verfahrens erforderlichen Mittel weder von ihr (ihm) noch von den an der Führung des Verfahrens wirtschaftlich Beteiligten aufgebracht werden können und die beabsichtigte Rechtsverfolgung oder Rechtsverteidigung nicht als offenbar mutwillig oder aussichtslos erscheint; das gleiche gilt für ein behördlich bestelltes Organ oder einen gesetzlichen Vertreter, die für eine Vermögensmasse auftreten, wenn die zur Führung des Verfahrens erforderlichen Mittel weder aus der Vermögensmasse noch von den an der Führung des Verfahrens wirtschaftlich Beteiligten aufgebracht werden können.“
  * § 63 Abs 2 Satz 2: „(Anm.: Abs. 3 aufgehoben durch BGBl. Nr. 135/1983)“
  * § 63 Abs 4: „Die Bestimmungen über die Verfahrenshilfe gelten auch für den Nebenintervenienten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ZPO §63"` (Justiz, 19. Dezember 2026: 71 Treffer, die ersten zehn gespeichert und gelesen; VwGH und VfGH nicht abgefragt). Davon betreffen die Voraussetzungen des § 63:

* **OGH RS0134640** (`ECLI:AT:OGH0002:2023:RS0134640`): »Bei Verfahrenshilfeanträgen einer Gesellschaft mit beschränkter Haftung sind jedenfalls die Gesellschafter die wirtschaftlich Beteiligten im Sinn des § 63 Abs 2 ZPO.« Modelliert in `wirtschaftlichBeteiligt` (Gesellschafter: ja; andere Personen: offen).
* **OLG Wien RW0001037** (`ECLI:AT:OLG0009:2023:RW0001037`, Oberlandesgericht Wien): »Der notwendige Unterhalt liegt über dem Existenzminimum und unter dem standesgemäßen Unterhalt. Der Partei ist im Rahmen ihrer Möglichkeiten während des Prozesses die Bildung von Rücklagen zuzumuten, was von Bedeutung ist, wenn die Verfahrenshilfe erst in einem späteren Verfahrensstadium beantragt wird.« Der Maßstab in Beträgen ist nicht modelliert (der Bedarf ist Eingabe).
* **OGH RS0117144** (`ECLI:AT:OGH0002:2002:RS0117144`): »Offenbar aussichtslos ist eine Prozessführung, die schon ohne nähere Prüfung der Angriffsmittel oder Verteidigungsmittel als erfolglos erkannt werden kann, wie insbesondere bei Unschlüssigkeit des Begehrens oder bei unbehebbarem Beweisnotstand. Eine nicht ganz entfernte Möglichkeit des Erfolges genügt.« Bleibt Eingabe der Wertung ‚offenbar aussichtslos‘.

Die übrigen gelesenen Rechtssätze betreffen die Anfechtbarkeit der Entscheidungen (§ 528), die Verjährung, die Anwaltspflicht im Rechtsmittelverfahren, Art 6 MRK und die Befangenheit; sie betreffen § 63 nicht unmittelbar und sind nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Abs 2: bewilligt wird ‚wenn‘, nicht ‚nur wenn‘:** Der Text ordnet die Bewilligung für den Fall an, dass beide Voraussetzungen erfüllt sind. Für alle anderen Fälle sagt er nichts; `bewilligungAbs2` gibt dann ‚nicht geregelt‘ und keinen Ausschluss. Die Mittel sind anders als bei natürlichen Personen kein Teil des notwendigen Unterhalts, sondern alle Mittel der Person und der wirtschaftlich Beteiligten (`Verfahrenshilfe.tragbar`).

## Befunde

* **Notwendiger Unterhalt (`unterhalt_beispiel`, `unterhalt_nur_unterhaltspflichtige`, `partei_aus_familie_beispiel`, `unterhaltspflicht_mindert_tragbar`):** Zum Unterhalt der Partei kommt der Bedarf der Familienmitglieder, für deren Unterhalt sie zu sorgen hat; andere Angehörige bleiben außer Betracht. Die Brücke `natuerlichePartei` setzt den Betrag in die `Verfahrenshilfe.Partei` ein: Je mehr Unterhaltspflichten, desto geringer der tragbare Betrag und desto eher wird die Verfahrenshilfe bewilligt.
* **Mutwilligkeit (`mutwillig_beispiele`):** Die Rechtsverfolgung ist ‚besonders‘ mutwillig, wenn eine Partei ohne Verfahrenshilfe von der Führung abgesehen oder nur einen Teil geltend gemacht hätte; das ist ein Beispielsfall, kein Ausschluss anderer Fälle.
* **Juristische Personen und Vermögensmassen (`abs2_beispiele`):** Die Verfahrenshilfe ist zu bewilligen, wenn die Mittel der Person (oder der Masse) und der Beteiligten die Kosten nicht decken und die Rechtsverfolgung nicht offenbar mutwillig oder aussichtslos erscheint.
* **Wirtschaftlich Beteiligte (`wirtschaftlich_beteiligt_beispiele`):** Bei einer GmbH sind die Gesellschafter jedenfalls die wirtschaftlich Beteiligten; für andere Personen ist es offen.
* **Natürliche Personen (`abs2_natuerliche_person`):** Abs 2 regelt sie nicht; für sie gilt Abs 1.
* **Nebenintervenient (`abs4_beispiele`):** Die Bestimmungen gelten auch für ihn.

**Annahmen:** Die Mittel und der Bedarf sind Beträge in Cent. Die Wertungen ‚offenbar mutwillig oder aussichtslos‘ und das Absehenwürden einer Partei ohne Verfahrenshilfe sind Eingaben. Wer wirtschaftlich beteiligt ist, entscheidet der Aufrufer.

## Mutationstest

`tools/mutiere.py`: 9 Mutanten, 9 gültig, 7 getötet, 2 überlebt, 0 ungültig. Sätze ohne brechenden Mutanten (3 von 8): `unterhalt_nur_unterhaltspflichtige`, `abs2_natuerliche_person`, `abs4_beispiele`. Die beiden Überlebenden vertauschen die Argumente von `Wertung.oder` (`mutwilligNachSatz3`) und `Wertung.und` (`bewilligungAbs2`); beide sind kommutativ, die Mutanten sind gleichwertig. `verfahrenshilfeGilt` hatte keinen gültigen Mutanten des Werkzeugs; von Hand mutiert (ein Zweig geändert) und von `abs4_beispiele` gebrochen.

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def natuerlichePartei`, `-j 2`):** Die Definition hatte keinen gültigen Mutanten des Werkzeugs; von Hand mutiert (beide gültig und getötet, vom Satz `partei_aus_familie_beispiel`): der Bedarf ohne die Familie (`notwendigerUnterhalt` weggelassen) und die vertauschten Argumente von `Partei.natuerlich`.

## Nicht modelliert

* @nicht-modelliert 10001699/p63/abs2/satz2: Der Text ist eine Anmerkung des RIS (‚Abs. 3 aufgehoben durch BGBl. Nr. 135/1983‘) ohne eigene Rechtsfolge.
* Wann eine Rechtsverfolgung ‚offenbar‘ aussichtslos ist, und der Maßstab der ‚einfachen Lebensführung‘ in Beträgen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 63 ZPO | `unterhalt_nur_unterhaltspflichtige`, `abs2_natuerliche_person`, `abs4_beispiele`

namespace AustrianLawLean.ZPO.VerfahrenshilfeVoraussetzungen63

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Verfahrenshilfe (Partei tragbar bewilligung Bewilligung)

/-- Ein Familienmitglied der Partei. -/
structure Angehoeriger where
  /-- Bedarf für eine einfache Lebensführung in Cent. -/
  bedarf : Nat
  /-- Hat die Partei für seinen Unterhalt zu sorgen? -/
  unterhaltspflichtig : Bool
  deriving DecidableEq, Repr

/-- § 63 Abs 1 Satz 2: Der notwendige Unterhalt ist der Unterhalt, den die Partei für sich und ihre Familie, für deren Unterhalt sie zu sorgen hat,
    zu einer einfachen Lebensführung benötigt: der eigene Bedarf und der Bedarf der Familienmitglieder, für die sie unterhaltspflichtig ist.
    * @key p63/abs1/satz2 -/
def notwendigerUnterhalt (eigenerBedarf : Nat) (familie : List Angehoeriger) : Nat :=
  eigenerBedarf + ((familie.filter (·.unterhaltspflichtig)).map (·.bedarf)).sum

/-- Die natürliche Partei mit ihren Mitteln (Cent), ihrem eigenen Bedarf und den Angehörigen, für die sie unterhaltspflichtig sein kann: Der notwendige
    Unterhalt nach § 63 Abs 1 Satz 2 ist der Unterhalt der Partei im Sinn von `Verfahrenshilfe.Partei.natuerlich`, aus dem `Verfahrenshilfe.bewilligung`
    den tragbaren Teil der Kosten rechnet.
    * @key p63/abs1/satz2 -/
def natuerlichePartei (mittel eigenerBedarf : Nat) (familie : List Angehoeriger) : Partei :=
  .natuerlich mittel (notwendigerUnterhalt eigenerBedarf familie)

/-- § 63 Abs 1 Satz 3: Die Rechtsverfolgung ist besonders mutwillig, wenn eine Partei, die keine Verfahrenshilfe beansprucht, bei verständiger
    Würdigung aller Umstände von der Führung des Verfahrens absehen oder nur einen Teil des Anspruchs geltend machen würde. Das ist ein
    Beispielsfall (‚besonders‘); sonst regelt Satz 3 nichts.
    * @key p63/abs1/satz3 -/
def mutwilligNachSatz3 (wuerdeAbsehen wuerdeNurTeilGeltendMachen : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder wuerdeAbsehen wuerdeNurTeilGeltendMachen)

/-- Wer Verfahrenshilfe nach Abs 2 beantragt. -/
inductive Antragsteller where
  | natuerlichePerson
  | juristischePerson
  | sonstigesParteifaehigesGebilde
  /-- Behördlich bestelltes Organ oder gesetzlicher Vertreter, der für eine Vermögensmasse auftritt. -/
  | organFuerVermoegensmasse
  deriving DecidableEq, Repr

/-- § 63 Abs 2 Satz 1: Die Verfahrenshilfe ist zu bewilligen, wenn die zur Führung des Verfahrens erforderlichen Mittel (`kosten`) weder von der
    Person (bei der Vermögensmasse: aus der Masse) noch von den wirtschaftlich Beteiligten aufgebracht werden können und die Rechtsverfolgung nicht
    offenbar mutwillig oder aussichtslos erscheint (beides). Fehlt eine Voraussetzung feststehend, regelt die Norm nichts (‚nicht geregelt‘);
    ist eine offen und keine fehlt, ist der Ausgang offen. Für natürliche Personen gilt Abs 1.
    * @key p63/abs2/satz1 -/
def bewilligungAbs2 (a : Antragsteller) (mittelPersonOderMasse mittelBeteiligte kosten : Nat) (offenbarMutwilligOderAussichtslos : Wertung) :
    Ausgang :=
  match a with
  | .natuerlichePerson => .nichtGeregelt
  | _ =>
    let mittelReichenNicht : Wertung := Wertung.ofBool (mittelPersonOderMasse + mittelBeteiligte < kosten)
    Ausgang.ausWertung (Wertung.und mittelReichenNicht (Wertung.nicht offenbarMutwilligOderAussichtslos))

/-- Die Beziehung einer Person zu einer juristischen Person. -/
inductive Beziehung where
  | gesellschafterDerGmbh
  | sonstige
  deriving DecidableEq, Repr

/-- Ist die Person an der Führung des Verfahrens wirtschaftlich beteiligt (§ 63 Abs 2)? Bei einer GmbH sind es jedenfalls die Gesellschafter (OGH
    RS0134640); für andere Personen ist es offen.
    * @key p63/abs2/satz1 -/
def wirtschaftlichBeteiligt : Beziehung → Wertung
  | .gesellschafterDerGmbh => .ja
  | .sonstige => .offen

/-- Die Rolle im Rechtsstreit. -/
inductive Rolle where
  | partei
  | nebenintervenient
  | sonstiger
  deriving DecidableEq, Repr

/-- § 63 Abs 4: Die Bestimmungen über die Verfahrenshilfe gelten auch für den Nebenintervenienten; für den, der weder Partei noch
    Nebenintervenient ist, sagt Abs 4 nichts.
    * @key p63/abs4 -/
def verfahrenshilfeGilt : Rolle → Ausgang
  | .partei => .besteht
  | .nebenintervenient => .besteht
  | .sonstiger => .nichtGeregelt

theorem unterhalt_beispiel :
    notwendigerUnterhalt 90000 [⟨40000, true⟩, ⟨30000, false⟩, ⟨25000, true⟩] = 155000 ∧ notwendigerUnterhalt 90000 [] = 90000 := by
  decide

theorem unterhalt_nur_unterhaltspflichtige (e : Nat) (a : Angehoeriger) (f : List Angehoeriger) (h : a.unterhaltspflichtig = false) :
    notwendigerUnterhalt e (a :: f) = notwendigerUnterhalt e f := by
  simp [notwendigerUnterhalt, h]

theorem partei_aus_familie_beispiel :
    -- Mittel 2 000 Euro, eigener Bedarf 900 Euro, Unterhaltspflicht für zwei Angehörige (400 und 250 Euro), einer ohne Pflicht (300 Euro): tragbar 450 Euro
    notwendigerUnterhalt 90000 [⟨40000, true⟩, ⟨30000, false⟩, ⟨25000, true⟩] = 155000 ∧
    tragbar (natuerlichePartei 200000 90000 [⟨40000, true⟩, ⟨30000, false⟩, ⟨25000, true⟩]) = 45000 ∧
    bewilligung (natuerlichePartei 200000 90000 [⟨40000, true⟩, ⟨30000, false⟩, ⟨25000, true⟩]) 150000 false = Bewilligung.teilweise 105000 ∧
    bewilligung (natuerlichePartei 200000 90000 []) 150000 false = Bewilligung.teilweise 40000 := by
  decide

/-- Der notwendige Unterhalt geht in die Entscheidung ein: Ein Angehöriger, für den die Partei unterhaltspflichtig ist, mindert den tragbaren Teil nie; einer,
    für den sie es nicht ist, ändert die Partei nicht. -/
theorem unterhaltspflicht_mindert_tragbar (m e : Nat) (a : Angehoeriger) (f : List Angehoeriger) :
    tragbar (natuerlichePartei m e (a :: f)) ≤ tragbar (natuerlichePartei m e f) ∧
    (a.unterhaltspflichtig = false → natuerlichePartei m e (a :: f) = natuerlichePartei m e f) := by
  refine ⟨?_, ?_⟩
  · by_cases h : a.unterhaltspflichtig = true
    · simp [natuerlichePartei, tragbar, notwendigerUnterhalt, h]
      omega
    · simp at h
      simp [natuerlichePartei, tragbar, notwendigerUnterhalt, h]
  · intro h
    simp [natuerlichePartei, notwendigerUnterhalt, h]

theorem mutwillig_beispiele :
    mutwilligNachSatz3 .ja .nein = .besteht ∧ mutwilligNachSatz3 .nein .ja = .besteht ∧ mutwilligNachSatz3 .nein .nein = .nichtGeregelt ∧
    mutwilligNachSatz3 .offen .nein = .offen ∧ mutwilligNachSatz3 .offen .ja = .besteht := by
  decide

theorem abs2_beispiele :
    bewilligungAbs2 .juristischePerson 1000 2000 5000 .nein = .besteht ∧
    bewilligungAbs2 .juristischePerson 3000 2000 5000 .nein = .nichtGeregelt ∧
    bewilligungAbs2 .juristischePerson 1000 2000 5000 .ja = .nichtGeregelt ∧
    bewilligungAbs2 .organFuerVermoegensmasse 0 0 5000 .nein = .besteht ∧
    bewilligungAbs2 .sonstigesParteifaehigesGebilde 0 0 5000 .offen = .offen ∧
    bewilligungAbs2 .juristischePerson 4000 2000 5000 .offen = .nichtGeregelt := by
  decide

theorem abs2_natuerliche_person (m b k : Nat) (w : Wertung) :
    bewilligungAbs2 .natuerlichePerson m b k w = .nichtGeregelt := by
  rfl

theorem abs2_wie_tragbar (m b k : Nat) :
    bewilligungAbs2 .juristischePerson m b k .nein = .besteht ↔ tragbar (.juristisch m b) < k := by
  by_cases hk : m + b < k <;>
    simp [bewilligungAbs2, tragbar, Wertung.ofBool, Wertung.nicht, Wertung.und, Ausgang.ausWertung, hk]

theorem wirtschaftlich_beteiligt_beispiele :
    wirtschaftlichBeteiligt .gesellschafterDerGmbh = .ja ∧ wirtschaftlichBeteiligt .sonstige = .offen := by
  decide

theorem abs4_beispiele :
    verfahrenshilfeGilt .partei = .besteht ∧ verfahrenshilfeGilt .nebenintervenient = .besteht ∧
    verfahrenshilfeGilt .sonstiger = .nichtGeregelt := by
  decide

end AustrianLawLean.ZPO.VerfahrenshilfeVoraussetzungen63
