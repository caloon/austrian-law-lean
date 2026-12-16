import AustrianLawLean.Grundlagen.Wertung

/-!
# Eigentumsklage: Beweis, Beschreibung der Sache, nicht unterscheidbare Sachen (§§ 369, 370, 371 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Eigenthume“: § 369 (`NOR12018097`), § 370 (`NOR12018098`) und § 371 (`NOR12018099`, unverändert seit 1. Jänner 1812). Das Recht zur Eigentumsklage und der gutgläubige Erwerb (§§ 366, 367) stehen in `ABGB.Eigentum`; die Klage aus dem vermuteten Eigentum (§§ 372 bis 375) in `ABGB.EigentumsklageTitel`, die Folgen von Leugnen und Aufgeben des Besitzes (§§ 376 bis 379) in `ABGB.EigentumsklageFolgen`.

Zitate:
* **§ 369 ABGB:** „Wer die Eigenthumsklage übernimmt, muß den Beweis führen, daß der Geklagte die eingeklagte Sache in seiner Macht habe, und daß diese Sache sein Eigenthum sey.“
* **§ 370 ABGB:** „Wer eine bewegliche Sache gerichtlich zurückfordert, muß sie durch Merkmahle beschreiben, wodurch sie von allen ähnlichen Sachen gleicher Gattung ausgezeichnet wird.“
* **§ 371 ABGB:** „Sachen, die sich auf diese Art nicht unterscheiden lassen, wie bares Geld mit anderm baren Gelde vermenget, oder auf den Ueberbringer lautende Schuldbriefe, sind also in der Regel kein Gegenstand der Eigenthumsklage; wenn nicht solche Umstände eintreten, aus denen der Kläger sein Eigenthumsrecht beweisen kann, und aus denen der Geklagte wissen mußte, daß er die Sache sich zuzuwenden nicht berechtiget sey.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 369 (16 Treffer, die ersten zehn gelesen, die übrigen sechs nicht abgefragt), § 370 (6 Treffer, alle gelesen), § 371 (52 Treffer, die ersten zehn gelesen, die übrigen 42 nicht abgefragt). Nicht abgefragt: VwGH und VfGH.
* **§ 369, OGH RS0010862** (`ECLI:AT:OGH0002:1975:RS0010862`): »Die Eigentumsklage erfordert die Gewahrsame des Beklagten oder wenigstens seinen sogenannten mittelbaren Besitz (Innehabung durch einen Dritten im Namen des Beklagten) uzw im Zeitpunkt der Zustellung der Klage oder des Schlusses der mündlichen Verhandlung.« **RS0004645** (`ECLI:AT:OGH0002:1954:RS0004645`): Herausgabe könne nur verlangt werden, »wenn der Beklagte sich im Zeitpunkt der Urteilsfällung oder wenigstens im Zeitpunkt der Klagszustellung im Besitz der Sache befunden hat.« Das trägt `inMacht369` (Innehabung zu einem der beiden Zeitpunkte). **RS0010917:** Mit der Eigentumsklage könne nicht nur der Inhaber, sondern auch der Besitzer belangt werden, »in dessen Namen ein anderer die Sache inne hat«. **RS0010918:** passiv legitimiert sei auch, wer die faktische Macht über die streitverfangenen Objekte ausübt.
* **§ 369, OGH RS0010919** (`ECLI:AT:OGH0002:1960:RS0010919`, zuletzt 5 Ob 179/03i): »Gegen die Eigentumsklage des Pfandgebers steht dem beklagten Pfandnehmer die Einrede aus dem Recht zum Besitze zu. Mag es sich nach der Beschaffenheit des die Einrede begründenden Rechtes auch nur um eine aufschiebende Einrede handeln, muß diese doch zur Abweisung der Klage führen, solange dem Beklagten das Recht zum Besitze zusteht.« Siehe Spannungen.
* **§ 369, OGH RS0118148** (`ECLI:AT:OGH0002:2003:RS0118148`, 5 Ob 128/03i): Beweiserleichterungen für das Eigentum seien im Rahmen der Privatrechtsordnung nicht schon mit besonderen Beweisschwierigkeiten des Klägers zu rechtfertigen; der »in §§ 369 ff ABGB vorgesehene Interessenausgleich begegnet auch im Hinblick auf das Gleichheitsgebot keinen verfassungsrechtlichen Bedenken.« **RS0012242, RS0004631, RS0010868, RS0004731:** gelesen (Räumung durch den Ersteher, Interessenklage, obligatorischer Herausgabeanspruch, Wertersatz); sie betreffen Klagen neben der Eigentumsklage und sind nicht modelliert.
* **§ 370, OGH RS0010920** (`ECLI:AT:OGH0002:1950:RS0010920`, zuletzt 1 Ob 232/13v): »Dem Erfordernis des § 370 ABGB und damit auch der Vorschrift des § 226 ZPO ist entsprochen, wenn die eingeklagten Sachen dergestalt beschrieben sind, dass dadurch die Feststellung ihrer Identität ermöglicht wird.« **RS0010921** (`ECLI:AT:OGH0002:1950:RS0010921`): »Es genügt auch lokale Individualisierung des Streitgegenstandes.« Das trägt `genuegt370`. **RS0012041:** Auch bei einer auf quasideliktisches Verhalten gestützten Klage auf Rückstellung müsse die Sache im Klagebegehren individualisiert sein. **RS0012035:** Die §§ 370, 371 sähen bei der Vindikation beweglicher Sachen »eine Ersatzleistung durch gleichartige Sachen nicht vor.« **RS0012039, RS0012036:** gelesen (Rückstellungsrecht der Nachkriegszeit; Vindikation einer Quantität), nicht modelliert.
* **§ 371, OGH RS0010926** (`ECLI:AT:OGH0002:1978:RS0010926`): § 415 gewähre bei Vermengung abgegrenzter, deutlich unterscheidbarer Mengen jedem Eigentümer eine Eigentumsklage auf die bestimmte, von ihm stammende Menge, »während § 371 ABGB im Falle einer Vermengung, nach der eine solche Abgrenzung und deutliche Unterscheidung nicht mehr möglich ist, [...] die Eigentumsklage ausschließt.« **RS0010924:** Gelder verschiedener Eigentümer seien auch dann abgrenzbar und deutlich unterscheidbar, wenn sie auf einem Giro- oder Sparkonto erlegt wurden; **RS0010927:** Rechtsgrund des Erwerbs durch Vermengung sei die Unmöglichkeit, ununterscheidbar vermengtes Geld mit der Eigentumsklage zu verfolgen. Das trägt `unterscheidbar` in `gegenstand371`; die Mengenvindikation selbst steht in `ABGB.Verarbeitung`.
* **§ 371, OGH RS0010928, RS0041394, RS0010938, RS0065928, RS0110564, RS0041395, RS0010942, RS0129841:** Banksparbuch, Inhaber- und Rektapapiere, Beweislastumkehr bei Inhaberpapieren, Barkaution: gelesen, nicht modelliert. RS0129841 spricht vom „§ 371 zweiter Fall“, den der geltende Wortlaut nicht in dieser Form kennt; nicht verwertet.

## Spannungen

### § 369: Eigentumsklage und Einrede aus dem Recht zum Besitz
**Art:** Ergänzung

**Wortlaut:** § 369 „Wer die Eigenthumsklage übernimmt, muß den Beweis führen, daß der Geklagte die eingeklagte Sache in seiner Macht habe, und daß diese Sache sein Eigenthum sey.“ (`NOR12018097`)

**Rechtsprechung:** OGH RS0010919: Dem beklagten Pfandnehmer stehe die Einrede aus dem Recht zum Besitz zu; sie führe »zur Abweisung der Klage«, »solange dem Beklagten das Recht zum Besitze zusteht«.

**Modell:** `eigentumsklageGreiftDurch` hat zwei Lesarten (`Lesart369`). Nach dem Wortlaut genügt der Beweis von Macht und Eigentum; nach dem Rechtssatz weist die Einrede aus dem Recht zum Besitz die Klage ab. Die Lesarten gehen genau bei bestehendem Recht zum Besitz auseinander (`lesarten_weichen_ab_gdw`). Der Rechtssatz nennt den Pfandnehmer als Beispiel; dass jedes Recht zum Besitz die Einrede begründet, ist eine Annahme dieses Modells.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 369 „in seiner Macht habe“: Der Wortlaut nennt den Zeitpunkt nicht; RS0010862 und RS0004645 nennen die Klagszustellung, den Schluss der mündlichen Verhandlung und die Urteilsfällung. Das Modell lässt jeden der beiden Zeitpunkte (Zustellung oder Schluss) genügen (`inMacht369`).
* § 370 „von allen ähnlichen Sachen gleicher Gattung ausgezeichnet“: Der Wortlaut verlangt Merkmale; RS0010921 lässt auch die örtliche Beschreibung genügen. Das Modell folgt dem Rechtssatz (`genuegt370`).
* § 371 „und“: Der Wortlaut verbindet die beiden Umstände (Beweis des Eigentums aus den Umständen, Wissen müssen des Geklagten) mit „und“; das Modell verlangt beide. Ob der zweite Umstand auch ohne den ersten eine Rolle spielt, sagt der Wortlaut nicht.

## Befunde

* **§ 369: Der Kläger muss die Macht des Beklagten und das eigene Eigentum beweisen; Gewahrsame oder mittelbarer Besitz zu einem der beiden Zeitpunkte genügt als Macht (`inMacht369`, `beweis369`, `beweis_gdw`, `macht_gdw`, `ohne_macht_kein_beweis`, `ohne_eigentum_kein_beweis`).**
* **§ 369 und Einrede aus dem Recht zum Besitz: Wortlaut und Rechtsprechung gehen bei bestehendem Recht zum Besitz auseinander (`eigentumsklageGreiftDurch`, `lesarten_weichen_ab_gdw`, `rechtsprechung_enger_als_wortlaut`).**
* **§ 370: Die bewegliche Sache muss durch Merkmale oder örtlich so beschrieben sein, dass sie von ähnlichen Sachen unterscheidbar ist; die bloße Gattung genügt nicht (`genuegt370`, `genuegt370_gdw`, `gattung_genuegt_nicht`).**
* **§ 371: Unterscheidbare Sachen schließt § 371 nicht aus; nicht unterscheidbare nur, wenn nicht beide Umstände zusammentreffen (Beweis des Eigentums aus den Umständen und Wissen müssen des Beklagten); steht ein Umstand fest nicht vor, bleibt die Klage ausgeschlossen (`gegenstand371`, `unterscheidbar_nie_ausgeschlossen`, `ununterscheidbar_beide_noetig`, `ununterscheidbar_ohne_umstaende_ausgeschlossen`).**
* **§§ 370 und 371 zusammen: Die Klage auf eine bewegliche Sache ist möglich, wenn ihre Beschreibung genügt und § 371 nicht entgegensteht (`eigentumsklageMoeglich`, `moeglich_gdw_beide`).**

**Annahmen:** (1) Beweis geführt heißt als Tatsache der Eingabe „bewiesen“, nicht „wahr“; die Beweiswürdigung ist nicht modelliert. (2) Das Wissen müssen des Beklagten (§ 371) ist eine Wertung (`Wertung`, nie vorbelegt); Unterscheidbarkeit, Gewahrsame und Eigentumsbeweis sind Tatsachen der Eingabe. (3) Die Einrede (Spannung) wird als Tatsache „Recht zum Besitz besteht“ geführt, ihr Bestehen im Einzelfall ist nicht modelliert.

## Nicht modelliert

* Die Passivlegitimation im Einzelnen und die Auktorbenennung (§ 375, siehe `ABGB.EigentumsklageTitel`), der Beweis des Eigentums durch Vermutung (§ 372), die Interessenklage und der obligatorische Herausgabeanspruch (RS0004631, RS0010868), das Verfahrensrecht (§ 226 ZPO, § 368 EO), Wertersatz (RS0004731), die Rechtsnatur von Sparbuch und Wertpapieren (RS0010928, RS0041394, RS0010938, RS0065928, RS0110564), die Barkaution (RS0010942) und die Rückstellungsgesetze der Nachkriegszeit (RS0012039).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 369 bis 371 ABGB (Eigentumsklage, Macht, Beweis, Beschreibung, Mengenvindikation), OGH RS0010919, RS0010926 | `macht_gdw`, `beweis_gdw`, `ohne_macht_kein_beweis`, `rechtsprechung_enger_als_wortlaut`, `genuegt370_gdw`, `ununterscheidbar_beide_noetig`, `moeglich_gdw_beide`

namespace AustrianLawLean.ABGB.EigentumsklageBeweis

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 369: Beweis von Macht und Eigentum -/

/-- Die Innehabung der Sache durch den Beklagten zu einem Zeitpunkt (RS0010862): Gewahrsame, mittelbarer Besitz (Innehabung durch einen Dritten im Namen des Beklagten) oder keine von beiden. -/
inductive Innehabung where
  /-- Der Beklagte hat die Gewahrsame. -/
  | gewahrsame
  /-- Ein Dritter hat die Sache im Namen des Beklagten inne. -/
  | mittelbarerBesitz
  /-- Weder Gewahrsame noch mittelbarer Besitz. -/
  | keine
  deriving DecidableEq, Repr

/-- Gewahrsame oder mittelbarer Besitz (RS0010862, RS0010917). -/
def hatInne : Innehabung → Bool
  | .gewahrsame => true
  | .mittelbarerBesitz => true
  | .keine => false

/-- § 369 „in seiner Macht habe“ mit RS0010862 und RS0004645: Der Beklagte hat die Sache in seiner Macht, wenn er zur Zeit der Klagszustellung (`beiZustellung`) oder des Schlusses der mündlichen Verhandlung (`beiSchluss`)
    Gewahrsame oder mittelbaren Besitz hat. -/
def inMacht369 (beiZustellung beiSchluss : Innehabung) : Bool :=
  hatInne beiZustellung || hatInne beiSchluss

/-- **Befund (RS0010862):** Die Macht besteht genau dann, wenn zu einem der beiden Zeitpunkte Gewahrsame oder mittelbarer Besitz besteht. -/
theorem macht_gdw (z s : Innehabung) :
    inMacht369 z s = true ↔ (z ≠ .keine ∨ s ≠ .keine) := by
  cases z <;> cases s <;> decide

/-- § 369: Der Kläger hat bewiesen, dass der Beklagte die Sache in seiner Macht hat (`machtBewiesen`) und dass die Sache sein Eigentum ist (`eigentumBewiesen`). -/
def beweis369 (machtBewiesen eigentumBewiesen : Bool) : Bool :=
  machtBewiesen && eigentumBewiesen

/-- **Befund (§ 369 „und“):** Der Beweis nach § 369 ist geführt genau dann, wenn beide Tatsachen bewiesen sind. -/
theorem beweis_gdw (m e : Bool) : beweis369 m e = true ↔ (m = true ∧ e = true) := by
  cases m <;> cases e <;> decide

/-- **Befund (§ 369 „in seiner Macht habe“):** Ohne bewiesene Macht ist der Beweis auch bei bewiesenem Eigentum nicht geführt. -/
theorem ohne_macht_kein_beweis (e : Bool) : beweis369 false e = false := rfl

/-- **Befund (§ 369 „sein Eigenthum sey“):** Ohne bewiesenes Eigentum ist der Beweis auch bei bewiesener Macht nicht geführt. -/
theorem ohne_eigentum_kein_beweis (m : Bool) : beweis369 m false = false := by
  cases m <;> rfl

/-- Die Lesarten zu § 369 und der Einrede aus dem Recht zum Besitz (siehe Spannungen im Dateikopf). -/
inductive Lesart369 where
  /-- Wortlaut: Es genügt der Beweis von Macht und Eigentum. -/
  | wortlaut
  /-- OGH RS0010919: Die Einrede aus dem Recht zum Besitz führt zur Abweisung der Klage, solange das Recht besteht. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 369 mit RS0010919: Greift die Eigentumsklage durch? `rechtZumBesitz`: Dem Beklagten steht ein Recht zum Besitz (etwa als Pfandnehmer) zu und er erhebt die Einrede. -/
def eigentumsklageGreiftDurch (l : Lesart369) (machtBewiesen eigentumBewiesen rechtZumBesitz : Bool) : Bool :=
  beweis369 machtBewiesen eigentumBewiesen &&
    (match l with
     | .wortlaut => true
     | .rechtsprechung => !rechtZumBesitz)

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau dann auseinander, wenn der Beweis geführt ist und dem Beklagten ein Recht zum Besitz zusteht. -/
theorem lesarten_weichen_ab_gdw (m e r : Bool) :
    eigentumsklageGreiftDurch .wortlaut m e r ≠ eigentumsklageGreiftDurch .rechtsprechung m e r ↔
      (m = true ∧ e = true ∧ r = true) := by
  cases m <;> cases e <;> cases r <;> decide

/-- **Befund (Spannung):** Wo die Klage nach der Rechtsprechung durchgreift, greift sie auch nach dem Wortlaut durch; die Rechtsprechung ist die engere Lesart. -/
theorem rechtsprechung_enger_als_wortlaut (m e r : Bool)
    (h : eigentumsklageGreiftDurch .rechtsprechung m e r = true) : eigentumsklageGreiftDurch .wortlaut m e r = true := by
  cases m <;> cases e <;> cases r <;> simp_all [eigentumsklageGreiftDurch, beweis369]

/-! ## § 370: Beschreibung der beweglichen Sache -/

/-- Wie die zurückgeforderte bewegliche Sache im Klagebegehren beschrieben ist (§ 370, RS0010920, RS0010921). -/
inductive Beschreibung where
  /-- Durch Merkmale, die sie von allen ähnlichen Sachen gleicher Gattung auszeichnen. -/
  | durchMerkmale
  /-- Durch den Ort, an dem sie sich befindet (lokale Individualisierung, RS0010921). -/
  | oertlich
  /-- Nur nach der Gattung. -/
  | nurGattung
  deriving DecidableEq, Repr

/-- § 370: Genügt die Beschreibung? Merkmale genügen; nach RS0010921 genügt auch die örtliche Beschreibung; die bloße Gattung nicht. -/
def genuegt370 : Beschreibung → Bool
  | .durchMerkmale => true
  | .oertlich => true
  | .nurGattung => false

/-- **Befund (§ 370, RS0010920, RS0010921):** Die Beschreibung genügt genau dann, wenn sie nicht nur die Gattung nennt. -/
theorem genuegt370_gdw (b : Beschreibung) : genuegt370 b = true ↔ b ≠ .nurGattung := by
  cases b <;> decide

/-- **Befund (§ 370 „von allen ähnlichen Sachen gleicher Gattung ausgezeichnet“):** Die Angabe der bloßen Gattung genügt nicht. -/
theorem gattung_genuegt_nicht : genuegt370 .nurGattung = false := rfl

/-! ## § 371: Nicht unterscheidbare Sachen -/

/-- § 371: Schließt § 371 die Eigentumsklage nicht aus? `unterscheidbar`: die Sache lässt sich von anderen unterscheiden (auch eine abgegrenzte, deutlich unterscheidbare Menge, RS0010924, RS0010926); `umstaendeBeweisen`: Es
    treten Umstände ein, aus denen der Kläger sein Eigentum beweisen kann; `musstWissen` (Wertung): Aus diesen Umständen musste der Beklagte wissen, dass er die Sache sich zuzuwenden nicht berechtigt ist. Ergebnis `ja`: ausgeschlossen
    ist die Klage nicht; `nein`: ausgeschlossen. -/
def gegenstand371 (unterscheidbar umstaendeBeweisen : Bool) (musstWissen : Wertung) : Wertung :=
  if unterscheidbar then ja else und (ofBool umstaendeBeweisen) musstWissen

/-- **Befund (§ 371 „Sachen, die sich auf diese Art nicht unterscheiden lassen“):** Eine unterscheidbare Sache ist in jedem Fall Gegenstand der Eigentumsklage. -/
theorem unterscheidbar_nie_ausgeschlossen (u : Bool) (w : Wertung) : gegenstand371 true u w = ja := rfl

/-- **Befund (§ 371 „wenn nicht … und“):** Eine nicht unterscheidbare Sache ist nur dann Gegenstand der Eigentumsklage, wenn beide Umstände vorliegen. -/
theorem ununterscheidbar_beide_noetig (u : Bool) (w : Wertung) :
    gegenstand371 false u w = ja ↔ (u = true ∧ w = ja) := by
  cases u <;> cases w <;> decide

/-- **Befund (§ 371 „in der Regel kein Gegenstand“):** Nicht unterscheidbar und ohne Umstände, aus denen der Kläger sein Eigentum beweisen kann: kein Gegenstand der Eigentumsklage, auch bei offener Wertung. -/
theorem ununterscheidbar_ohne_umstaende_ausgeschlossen (w : Wertung) : gegenstand371 false false w = nein := by
  cases w <;> rfl

/-- **Beispiele (Grenzfälle beidseitig):** Ein Ring ist Gegenstand; vermengtes Bargeld ohne Umstände nicht; mit Umständen und feststehendem Wissen müssen ja, bei feststehendem Nichtwissen nein, bei offenem Wissen offen. -/
theorem gegenstand371_beispiele :
    gegenstand371 true false nein = ja ∧ gegenstand371 false false ja = nein ∧ gegenstand371 false true ja = ja ∧
    gegenstand371 false true nein = nein ∧ gegenstand371 false true offen = offen := by
  decide

/-- §§ 370 und 371: Die Klage auf eine bewegliche Sache ist möglich, wenn ihre Beschreibung genügt (§ 370) und § 371 sie nicht ausschließt. -/
def eigentumsklageMoeglich (b : Beschreibung) (unterscheidbar umstaendeBeweisen : Bool) (musstWissen : Wertung) : Wertung :=
  und (ofBool (genuegt370 b)) (gegenstand371 unterscheidbar umstaendeBeweisen musstWissen)

/-- **Befund (§§ 370, 371):** Die Klage ist feststehend möglich genau dann, wenn die Beschreibung genügt und § 371 nicht entgegensteht. -/
theorem moeglich_gdw_beide (b : Beschreibung) (u e : Bool) (w : Wertung) :
    eigentumsklageMoeglich b u e w = ja ↔ (genuegt370 b = true ∧ gegenstand371 u e w = ja) := by
  cases b <;> cases u <;> cases e <;> cases w <;> simp [eigentumsklageMoeglich, genuegt370, gegenstand371, Wertung.und, ofBool]

end AustrianLawLean.ABGB.EigentumsklageBeweis
