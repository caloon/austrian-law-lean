import AustrianLawLean.Grundlagen.Wertung

/-!
# Haftung des Überträgers bei der Abtretung: Richtigkeit, Einbringlichkeit, Versehen des Übernehmers (§§ 1397 bis 1399 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1397 (`NOR12019142`, Überschrift „Haftung des Cedenten“), § 1398 (`NOR12019143`), § 1399 (`NOR12019144`). Begriff und Gegenstand der Abtretung stehen im Modul ABGB.Zession, die Stellung des Schuldners im Modul ABGB.ZessionSchuldner.

Zitate:
* **§ 1397 ABGB:** „Wer eine Forderung ohne Entgeld abtritt, also verschenkt, haftet nicht weiter für dieselbe. Kommt aber die Abtretung auf eine entgeldliche Art zu Stande; so haftet der Ueberträger dem Uebernehmer sowohl für die Richtigkeit, als für die Einbringlichkeit der Forderung, jedoch nie für mehr, als er von dem Uebernehmer erhalten hat.“
* **§ 1398 ABGB:** „In so fern der Uebernehmer über die Einbringlichkeit der Forderung aus den öffentlichen Pfandbüchern sich belehren konnte, gebührt ihm in Rücksicht der Uneinbringlichkeit keine Entschädigung. Auch für eine zur Zeit der Abtretung einbringliche, und durch einen bloßen Zufall oder durch Versehen des Uebernehmers uneinbringlich gewordene Forderung haftet der Ueberträger nicht.“
* **§ 1399 ABGB:** „Ein Versehen dieser Art begeht der Uebernehmer, wenn er die Forderung zur Zeit, als sie aufgekündiget werden kann, nicht aufkündiget, oder nach verfallener Zahlungsfrist nicht eintreibt; wenn er dem Schuldner nachsieht; wenn er die noch mögliche Sicherheit zu rechter Zeit sich zu verschaffen versäumt, oder die gerichtliche Execution zu betreiben unterläßt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §1397" --text --anzahl 10`: 21 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1398: 3 Treffer, alle gelesen. Zu § 1399: kein Treffer. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0032773** (`ECLI:AT:OGH0002:1971:RS0032773`, 1 Ob 222/71): »Bei vertragsmäßig übernommener Haftung für die Einbringlichkeit der Forderung kommt § 1398 erster Satz ABGB nicht zum Tragen, der eine Haftungsbeschränkung des Überträgers für den Fall vorsieht, daß sich der Übernehmer aus den öffentlichen Büchern belehren lassen konnte«. Siehe Spannungen.
* **OGH RS0020006** (`ECLI:AT:OGH0002:1962:RS0020006`, 8 Ob 141/62 und weitere, zuletzt 6 Ob 212/24f): Der Überträger habe nachzuweisen, dass der Anspruch zur Zeit der Abtretung einbringlich war; steht das fest, könne der Übernehmer nur beweisen, dass der Überträger an der nachträglich eingetretenen Uneinbringlichkeit schuld ist. **RS0018635** (`ECLI:AT:OGH0002:1990:RS0018635`, 6 Ob 564/90 bis 5 Ob 136/12d): »Die allgemeinen Gewährleistungsregeln der §§ 922 ff ABGB sind auch auf den Forderungserwerb anwendbar, soweit nicht Sonderregeln vorgehen.« **RS0024166** (`ECLI:AT:OGH0002:1929:RS0024166`, 3 Ob 425/29 bis 6 Ob 296/05f): Der Abtretende hafte für die dem Erwerber beim Versuch der Eintreibung erwachsenen zweckmäßig aufgewendeten Kosten. Nicht modelliert.
* **OGH RS0032760** (`ECLI:AT:OGH0002:1975:RS0032760`, 6 Ob 15/75 bis 7 Ob 13/09a): Ob der Zessionar zur Klageführung verpflichtet ist, sei nach der Lage des Einzelfalls zu beurteilen; eine voraussichtlich aussichtslose Klage könne nicht verlangt werden. **RS0032742** (`ECLI:AT:OGH0002:1962:RS0032742`, 7 Ob 275/62 und weitere, zuletzt 7 Ob 13/09a): Bei der Zession zahlungshalber sei der Rückgriff auf die ursprüngliche Forderung zulässig, wenn der Gläubiger vergeblich versucht hat, die übertragene Forderung einzuziehen; dasselbe gelte, wenn der Versuch aussichtslos wäre. **RS0032766** (`ECLI:AT:OGH0002:1953:RS0032766`, 2 Ob 141/53 bis 3 Ob 246/09m): Bei der Zession an Zahlungs Statt bleibe dem Gläubiger nur der Regress nach § 1397. Nicht modelliert; siehe Modul ABGB.Zahlung.
* **OGH RS0032531** (`ECLI:AT:OGH0002:1956:RS0032531`, 1 Ob 368/56 bis 1 Ob 141/20x): Eine nochmalige Zession der gleichen Forderung verschaffe dem zweiten Zessionar keine Rechte an der bereits gültig abgetretenen Forderung. **RS0087575** (`ECLI:AT:OGH0002:1995:RS0087575`, 3 Ob 520/94): Gewährleistungsbehelfe beim entgeltlichen Erwerb von GmbH-Anteilen. **RS0122066** und **RS0122065** (`ECLI:AT:OGH0002:2007:RS0122066`, `ECLI:AT:OGH0002:2007:RS0122065`, 4 Ob 44/07k): Drittfinanzierung durch Darlehen. Nicht modelliert.
* **OGH RS0012047** (`ECLI:AT:OGH0002:1954:RS0012047`, 3 Ob 282/54) betrifft die Befreiung des Anleiheschuldners bei Leistung an einen nicht verfügungsberechtigten Inhaber und wird hier nicht verwendet.

## Spannungen

### Bei vertraglich übernommener Haftung gilt der Ausschluss durch die Pfandbücher nicht
**Art:** Einschränkung

**Wortlaut:** § 1398 Satz 1 „In so fern der Uebernehmer über die Einbringlichkeit der Forderung aus den öffentlichen Pfandbüchern sich belehren konnte, gebührt ihm in Rücksicht der Uneinbringlichkeit keine Entschädigung.“ (`NOR12019143`): Der Wortlaut kennt keine Ausnahme für eine vertraglich übernommene Haftung.

**Rechtsprechung:** OGH RS0032773 (`ECLI:AT:OGH0002:1971:RS0032773`): Bei vertragsmäßig übernommener Haftung für die Einbringlichkeit komme § 1398 erster Satz nicht zum Tragen.

**Modell:** `LesartEinbringlichkeit` führt beide: Die Haftungsobergrenze für die Uneinbringlichkeit entfällt nach dem Wortlaut stets, wenn der Übernehmer sich aus den Pfandbüchern belehren konnte, nach der Rechtsprechung nur ohne vertragliche Übernahme. Die Lesarten weichen genau ab, wenn eine Haftung dem Grunde nach in Betracht kommt, der Übernehmer sich belehren konnte und die Haftung vertraglich übernommen wurde (`lesarten_einbringlichkeit_weichen_nur_ab`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1398 Satz 1 sagt „In so fern“; ob der Ausschluss nur den belehrbaren Teil der Uneinbringlichkeit oder die ganze Entschädigung erfasst, sagt der Wortlaut nicht. Das Modell rechnet den ganzen Ausfall (Eingabe in Cent als Obergrenze) und nimmt „belehren konnte“ als Tatsache.
* § 1399 nennt fünf Fälle für ein „Versehen dieser Art“; ob weitere Fälle ein Versehen sind, sagt der Wortlaut nicht (kein Rechtssatz gefunden). Das Modell gibt dafür `none` zurück; der Ausschluss gilt dann nicht als feststehend.
* § 1397 sagt „jedoch nie für mehr, als er von dem Uebernehmer erhalten hat“; ob der Wert der Gegenleistung oder ihr Nennwert gemeint ist, sagt der Wortlaut nicht. Das Modell rechnet den erhaltenen Betrag in Cent.
* § 1397 sagt „für die Richtigkeit, als für die Einbringlichkeit“; das Modell trennt beide in der Eingabe (`Ausfallgrund`).

## Befunde

* **§ 1397: Ohne Entgelt haftet der Überträger nicht (`unentgeltlich_keine_haftung`); bei entgeltlicher Abtretung haftet er für Richtigkeit höchstens mit dem Erhaltenen und nie über den Ausfall (`richtigkeit_haftung_ist_min`, `haftung_nie_ueber_erhaltenes`, `haftung_nie_ueber_ausfall`).**
* **§ 1398: Wer sich aus den Pfandbüchern belehren konnte, bekommt nach dem Wortlaut für die Uneinbringlichkeit nichts (`pfandbuch_wortlaut_keine_haftung`), nach der Rechtsprechung nur ohne vertragliche Übernahme (`lesarten_einbringlichkeit_weichen_nur_ab`); eine zur Zeit der Abtretung einbringliche, durch Zufall oder Versehen des Übernehmers uneinbringlich gewordene Forderung begründet keine Haftung (`zufall_oder_versehen_keine_haftung`).**
* **§ 1399: Die fünf genannten Handlungen sind ein Versehen des Übernehmers (`fuenf_faelle_sind_versehen`); für sonstige Handlungen sagt der Wortlaut nichts (`sonstige_handlung_unentschieden`).**

**Annahmen:** (1) Beträge in ganzen Cent. (2) „Entgeltlich“, „belehren konnte“, einbringlich zur Zeit der Abtretung und die vertragliche Übernahme sind Tatsachen als Eingabe. (3) Die Ergebnisgröße ist eine Obergrenze der Haftung; ob der Ausschluss durch Versehen vorliegt, gilt nur als feststehend für die fünf Fälle des § 1399 und für Zufall.

## Nicht modelliert

* § 1397: der Beweis der Einbringlichkeit zur Zeit der Abtretung (RS0020006), die Kosten der Eintreibung (RS0024166), die Pflicht zur Klageführung (RS0032760), die Zession zahlungshalber und an Zahlungs Statt (RS0032742, RS0032766; siehe Modul ABGB.Zahlung), die allgemeinen Gewährleistungsregeln (RS0018635), die Zweitabtretung (RS0032531), die Anteilsrechte (RS0087575).
* § 1398: die genaue Teilung des „in so fern“, die Einsicht in die öffentlichen Bücher im Einzelnen.
* § 1399: Versehen anderer Art und der Maßstab für „zu rechter Zeit“.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1397–1399 ABGB, OGH RS0032773, RS0032766 | `fuenf_faelle_sind_versehen`, `haftung_nie_ueber_erhaltenes`, `lesarten_einbringlichkeit_weichen_nur_ab`, `zufall_oder_versehen_keine_haftung`

namespace AustrianLawLean.ABGB.ZessionHaftung

/-! ## Versehen des Übernehmers (§ 1399 ABGB) -/

/-- Handlung des Übernehmers: die fünf Fälle des § 1399 (Forderung zur Zeit der Kündbarkeit nicht aufkündigen; nach verfallener Zahlungsfrist nicht eintreiben; dem Schuldner nachsehen; die noch mögliche
    Sicherheit zu rechter Zeit nicht verschaffen; die gerichtliche Execution nicht betreiben) oder eine sonstige. -/
inductive Handlung where
  | nichtAufgekuendigt
  | nichtEingetrieben
  | nachgesehen
  | sicherheitVersaeumt
  | executionUnterlassen
  | sonstige
  deriving DecidableEq, Repr

/-- § 1399: Die fünf genannten Handlungen sind ein Versehen des Übernehmers (`some true`); für sonstige Handlungen sagt der Wortlaut nichts (`none`). -/
def istVersehen : Handlung → Option Bool
  | .nichtAufgekuendigt => some true
  | .nichtEingetrieben => some true
  | .nachgesehen => some true
  | .sicherheitVersaeumt => some true
  | .executionUnterlassen => some true
  | .sonstige => none

/-- **Befund (§ 1399):** Jede der fünf genannten Handlungen ist ein Versehen. -/
theorem fuenf_faelle_sind_versehen (h : Handlung) (hs : h ≠ .sonstige) : istVersehen h = some true := by
  cases h <;> simp_all [istVersehen]

/-- **Befund (§ 1399):** Für sonstige Handlungen sagt der Wortlaut nichts. -/
theorem sonstige_handlung_unentschieden : istVersehen .sonstige = none := rfl

/-- Ursache der Uneinbringlichkeit: bloßer Zufall, Handlung des Übernehmers oder eine sonstige Ursache. -/
inductive Ursache where
  | zufall
  | uebernehmer (h : Handlung)
  | sonstige
  deriving DecidableEq, Repr

/-- Steht fest, dass die Ursache die Haftung ausschließt (§ 1398 Satz 2: bloßer Zufall oder Versehen des Übernehmers)? Gilt nur für Zufall und die Fälle, die § 1399 ausdrücklich nennt. -/
def ausschlussFeststehend : Ursache → Bool
  | .zufall => true
  | .uebernehmer h => istVersehen h == some true
  | .sonstige => false

/-- **Befund (§ 1398 Satz 2):** Bloßer Zufall schließt die Haftung fest aus; eine sonstige Ursache steht nicht fest. -/
theorem zufall_schliesst_aus_sonstige_nicht :
    ausschlussFeststehend .zufall = true ∧ ausschlussFeststehend .sonstige = false := by
  exact ⟨rfl, rfl⟩

/-! ## Haftung des Überträgers (§§ 1397, 1398 ABGB) -/

/-- Grund des Ausfalls: Die Forderung ist nicht richtig oder nicht einbringlich. -/
inductive Ausfallgrund where
  | unrichtigkeit
  | uneinbringlichkeit
  deriving DecidableEq, Repr

/-- Zwei Lesarten zu § 1398 Satz 1: Wortlaut (Belehrung aus den Pfandbüchern schließt stets aus) und Rechtsprechung (RS0032773: nicht bei vertraglich übernommener Haftung). -/
inductive LesartEinbringlichkeit where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Lage nach einer Abtretung: ob entgeltlich abgetreten wurde, der Ausfallgrund, der vom Übernehmer erhaltene Betrag und der Ausfall in Cent, ob sich der Übernehmer aus den Pfandbüchern belehren konnte,
    ob der Überträger die Haftung für die Einbringlichkeit vertraglich übernommen hat, ob die Forderung zur Zeit der Abtretung einbringlich war und die Ursache der Uneinbringlichkeit. -/
structure Abtretungsausfall where
  entgeltlich : Bool
  grund : Ausfallgrund
  erhaltenCent : Nat
  ausfallCent : Nat
  belehrbarAusPfandbuechern : Bool
  haftungVertraglichUebernommen : Bool
  einbringlichBeiAbtretung : Bool
  ursache : Ursache
  deriving DecidableEq, Repr

/-- Obergrenze der Haftung des Überträgers in Cent. Ohne Entgelt haftet er nicht (§ 1397 Satz 1); sonst mit dem Ausfall, nie über das Erhaltene (§ 1397 Satz 2). Für die Uneinbringlichkeit entfällt die
    Haftung, soweit sich der Übernehmer aus den Pfandbüchern belehren konnte (§ 1398 Satz 1, nach der Rechtsprechung nicht bei vertraglicher Übernahme), und bei einer zur Zeit der Abtretung
    einbringlichen, durch Zufall oder Versehen des Übernehmers uneinbringlich gewordenen Forderung (§ 1398 Satz 2). -/
def haftungsobergrenzeCent (l : LesartEinbringlichkeit) (a : Abtretungsausfall) : Nat :=
  if !a.entgeltlich then 0
  else match a.grund with
    | .unrichtigkeit => min a.ausfallCent a.erhaltenCent
    | .uneinbringlichkeit =>
      if a.belehrbarAusPfandbuechern && (match l with
                                         | .wortlaut => true
                                         | .rechtsprechung => !a.haftungVertraglichUebernommen) then 0
      else if a.einbringlichBeiAbtretung && ausschlussFeststehend a.ursache then 0
      else min a.ausfallCent a.erhaltenCent

/-- **Befund (§ 1397 Satz 1):** Wer ohne Entgelt abtritt, haftet nicht. -/
theorem unentgeltlich_keine_haftung (l : LesartEinbringlichkeit) (a : Abtretungsausfall) (h : a.entgeltlich = false) :
    haftungsobergrenzeCent l a = 0 := by
  simp [haftungsobergrenzeCent, h]

/-- **Befund (§ 1397 Satz 2):** Für die Richtigkeit haftet der entgeltlich abtretende Überträger genau mit dem kleineren Wert aus Ausfall und Erhaltenem. -/
theorem richtigkeit_haftung_ist_min (l : LesartEinbringlichkeit) (a : Abtretungsausfall) (h : a.entgeltlich = true)
    (g : a.grund = .unrichtigkeit) : haftungsobergrenzeCent l a = min a.ausfallCent a.erhaltenCent := by
  simp [haftungsobergrenzeCent, h, g]

/-- **Befund (§ 1397 Satz 2):** Der Überträger haftet nie für mehr, als er vom Übernehmer erhalten hat. -/
theorem haftung_nie_ueber_erhaltenes (l : LesartEinbringlichkeit) (a : Abtretungsausfall) :
    haftungsobergrenzeCent l a ≤ a.erhaltenCent := by
  unfold haftungsobergrenzeCent
  repeat' split
  all_goals omega

/-- **Befund (§ 1397):** Die Haftungsobergrenze übersteigt nie den Ausfall. -/
theorem haftung_nie_ueber_ausfall (l : LesartEinbringlichkeit) (a : Abtretungsausfall) :
    haftungsobergrenzeCent l a ≤ a.ausfallCent := by
  unfold haftungsobergrenzeCent
  repeat' split
  all_goals omega

/-- **Befund (§ 1398 Satz 1, Wortlaut):** Konnte sich der Übernehmer aus den Pfandbüchern belehren, ist die Haftung für die Uneinbringlichkeit nach dem Wortlaut ausgeschlossen. -/
theorem pfandbuch_wortlaut_keine_haftung (a : Abtretungsausfall) (h : a.entgeltlich = true) (g : a.grund = .uneinbringlichkeit)
    (b : a.belehrbarAusPfandbuechern = true) : haftungsobergrenzeCent .wortlaut a = 0 := by
  simp [haftungsobergrenzeCent, h, g, b]

/-- **Befund (§ 1398 Satz 2):** Eine zur Zeit der Abtretung einbringliche, durch bloßen Zufall uneinbringlich gewordene Forderung begründet keine Haftung des Überträgers. -/
theorem zufall_oder_versehen_keine_haftung (l : LesartEinbringlichkeit) (a : Abtretungsausfall) (g : a.grund = .uneinbringlichkeit)
    (e : a.einbringlichBeiAbtretung = true) (u : ausschlussFeststehend a.ursache = true) : haftungsobergrenzeCent l a = 0 := by
  cases h : a.entgeltlich <;> cases hb : a.belehrbarAusPfandbuechern <;> simp [haftungsobergrenzeCent, h, hb, g, e, u]

/-- **Befund (Spannung zu § 1398):** Die Lesarten weichen genau ab, wenn entgeltlich abgetreten wurde, die Uneinbringlichkeit zu beurteilen ist, der Übernehmer sich belehren konnte, die Haftung
    vertraglich übernommen wurde, kein feststehender Ausschluss nach Satz 2 greift und beide Beträge, Erhaltenes und Ausfall, größer als null sind. -/
theorem lesarten_einbringlichkeit_weichen_nur_ab (a : Abtretungsausfall) :
    haftungsobergrenzeCent .wortlaut a ≠ haftungsobergrenzeCent .rechtsprechung a ↔
      (a.entgeltlich = true ∧ a.grund = .uneinbringlichkeit ∧ a.belehrbarAusPfandbuechern = true ∧
        a.haftungVertraglichUebernommen = true ∧ ¬ (a.einbringlichBeiAbtretung = true ∧ ausschlussFeststehend a.ursache = true) ∧
        0 < a.erhaltenCent ∧ 0 < a.ausfallCent) := by
  rcases a with ⟨e, g, er, au, b, v, ei, u⟩
  cases e <;> cases g <;> cases b <;> cases v <;> cases ei <;> cases h : ausschlussFeststehend u <;>
    simp [haftungsobergrenzeCent, h] <;> omega

/-- Beispiele: Entgeltliche Abtretung einer unrichtigen Forderung (Ausfall 1000, erhalten 600): Haftung 600; unentgeltlich: 0; uneinbringlich, aber aus den Pfandbüchern belehrbar und vertraglich übernommen:
    Wortlaut 0, Rechtsprechung 600; durch Nachsicht des Übernehmers uneinbringlich geworden: 0; die Handlung „nicht eingetrieben“ ist ein Versehen. -/
theorem zession_haftung_beispiele :
    haftungsobergrenzeCent .wortlaut ⟨true, .unrichtigkeit, 600, 1000, false, false, true, .sonstige⟩ = 600 ∧
    haftungsobergrenzeCent .wortlaut ⟨false, .unrichtigkeit, 600, 1000, false, false, true, .sonstige⟩ = 0 ∧
    haftungsobergrenzeCent .wortlaut ⟨true, .uneinbringlichkeit, 600, 1000, true, true, true, .sonstige⟩ = 0 ∧
    haftungsobergrenzeCent .rechtsprechung ⟨true, .uneinbringlichkeit, 600, 1000, true, true, true, .sonstige⟩ = 600 ∧
    haftungsobergrenzeCent .rechtsprechung ⟨true, .uneinbringlichkeit, 600, 1000, false, false, true, .uebernehmer .nachgesehen⟩ = 0 ∧
    haftungsobergrenzeCent .rechtsprechung ⟨true, .uneinbringlichkeit, 600, 1000, false, false, false, .uebernehmer .nachgesehen⟩ = 600 ∧
    istVersehen .nichtEingetrieben = some true := by
  decide

end AustrianLawLean.ABGB.ZessionHaftung
