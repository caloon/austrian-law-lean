import AustrianLawLean.ABGB.Dienstbarkeiten
import AustrianLawLean.ABGB.DienstbarkeitArtenEinteilung



/-!
# Dienstbarkeiten: Erhaltungsaufwand, Mauer und Schornstein, Regenwasser, Gräben und Wege (§§ 483, 487, 490, 491, 494 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 483 (`NOR12018211`), § 487 (`NOR12018215`, „Anwendung auf die Grunddienstbarkeiten: insbesondere auf das Recht, eine Last, einen Balken auf fremdem Gebäude zu haben oder den Rauch durchzuführen.“), § 490 (`NOR12018218`, „Recht der Ableitung des Regenwassers.“), § 491 (`NOR12018219`), § 494 (`NOR12018222`). Der Begriff der Dienstbarkeit und ihr Regelinhalt stehen in `ABGB.Dienstbarkeiten`, die Einteilung in `ABGB.DienstbarkeitArtenEinteilung`. Der Raum für Fußsteig, Viehtrieb und Fahrweg und der Ersatzraum bei unbrauchbar gewordenen Wegen (§ 495) stehen in `ABGB.WegWasserServitutInhalt`.

Zitate:
* **§ 483 ABGB:** „Daher muß auch der Aufwand zur Erhaltung und Herstellung der Sache, welche zur Dienstbarkeit bestimmt ist, in der Regel von dem Berechtigten getragen werden. Wenn aber diese Sache auch von dem Verpflichteten benützet wird; so muß er verhältnißmäßig zu dem Aufwande beytragen, und nur durch die Abtretung derselben an den Berechtigten kann er sich, auch ohne dessen Beystimmung, von dem Beytrage befreyen.“
* **§ 487 ABGB:** „Nach den hier aufgestellten Grundsätzen sind die Rechtsverhältnisse bey den besondern Arten der Servituten zu bestimmen. Wer also die Last des benachbarten Gebäudes zu tragen; die Einfügung des fremden Balkens an seiner Wand; oder, den Durchzug des fremden Rauches in seinem Schorsteine zu dulden hat; der muß verhältnißmäßig zur Erhaltung der dazu bestimmten Mauer, Säule, Wand oder des Schorsteines beytragen. Es kann ihm aber nicht zugemuthet werden, daß er das herrschende Gut unterstützen oder den Schorstein des Nachbars ausbessern lasse.“
* **§ 490 ABGB:** „Wer das Recht hat, das Regenwasser von dem benachbarten Dache auf seinen Grund zu leiten, hat die Obliegenheit, für Rinnen, Wasserkästen und andere dazu gehörige Anstalten die Auslagen allein zu bestreiten.“
* **§ 491 ABGB:** „Erfordern die abzuführenden Flüssigkeiten Gräben und Canäle; so muß sie der Eigenthümer des herrschenden Grundes errichten; er muß sie auch ordentlich decken und reinigen, und dadurch die Last des dienstbaren Grundes erleichtern.“
* **§ 494 ABGB:** „Zur Erhaltung des Weges, der Brücken und Stege tragen verhältnißmäßig alle Personen oder Grundbesitzer, denen der Gebrauch derselben zusteht, folglich auch der Besitzer des dienstbaren Grundes, so weit bey, als er davon Nutzen zieht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 483 (26 Treffer, die ersten zehn gelesen), § 487 (3 Treffer, alle gelesen), § 490 (3 Treffer, alle gelesen), § 491 (2 Treffer, alle gelesen), § 494 (7 Treffer, alle gelesen). Nicht abgefragt: die übrigen 16 Treffer zu § 483, VwGH und VfGH.
* **§ 483, OGH RS0011750** (`ECLI:AT:OGH0002:1978:RS0011750`, auch § 494): Auch der durch die Dienstbarkeit Belastete müsse, wenn er die zur Dienstbarkeit bestimmte Sache mitbenützt, „verhältnismäßig“ zum Aufwand beitragen. Hat ein Teil die Kosten ganz oder in einem höheren Maß getragen, als es seiner Benützung entspricht, könne er nach § 1042 ABGB verhältnismäßig Ersatz fordern. Im Modell: `verpflichtetenBeitrag483`.
* **§ 483, OGH RS0116384** (`ECLI:AT:OGH0002:2002:RS0116384`): Die Verhältnismäßigkeit sei nach dem Verhältnis der Benützung durch die Berechtigten zur Gesamtbenützung beziehungsweise nach dem Verhältnis der Benützung des Weges durch die Berechtigten einerseits und die Verpflichteten andererseits im Hinblick auf die Länge der Teilstücke zur Gesamtlänge in Beziehung zu setzen; auch die Intensität der Benützungen sei zu berücksichtigen (Satz im Abfrageauszug abgeschnitten). Im Modell: Die Benützungen sind Eingaben in einer gemeinsamen Einheit, die Gewichtung nach Länge und Intensität nimmt das Modell nicht vor.
* **§ 483, OGH RS0135340** (`ECLI:AT:OGH0002:2025:RS0135340`): »Der Dienstbarkeitsberechtigte ist nicht ausnahmslos verpflichtet die dienstbare Sache zu erhalten. Auch den Eigentümer können Aufwendungen treffen.« Entspricht dem „in der Regel“ des Wortlauts.
* **§ 483, OGH RS0107735** (`ECLI:AT:OGH0002:1997:RS0107735`): Mit einer Servitut belastete Grundstückseigentümer hätten erforderliche Instandsetzungsarbeiten zu dulden; unbeachtlich sei, wer sie durchführt. **RS0011680**, **RS0011677**: Welche Maßnahme der Berechtigte zur Erhaltung wählt, sei ihm überlassen, der Eigentümer des dienenden Grundstückes dürfe aber nicht beeinträchtigt werden. Nicht modelliert.
* **§ 483, OGH RS0117679** (`ECLI:AT:OGH0002:2003:RS0117679`): Der Aufwand eines von mehreren Wegberechtigten, zu dem die anderen nach § 483 verhältnismäßig beitragen müssen, werde gegenüber jenen getätigt, die zum Zeitpunkt der Vornahme Eigentümer der herrschenden Grundstücke waren, nicht gegenüber deren Einzelrechtsnachfolgern. Nicht modelliert.
* **§ 483, OGH RS0112176** (`ECLI:AT:OGH0002:1999:RS0112176`): Bei erforderlicher Herstellung einer Wegeanlage könne der Eigentümer Grundablöse begehren (§ 7 NWG), sonst obliegen Herstellung und laufende Kosten bei Alleinbenützung dem wegebedürftigen Antragsteller. **RS0011674**: „Herstellung“ im Sinn des § 483 bedeute nach allgemeinem Sprachgebrauch nicht dasselbe wie „Wiederherstellung“. **RS0132331**: Aus der Erhaltungspflicht des Berechtigten folge nicht die Verpflichtung nach § 93 Abs 1 StVO. Nicht modelliert.
* **§§ 483, 494, OGH RS0038228** (`ECLI:AT:OGH0002:1975:RS0038228`), **RS0038236** (`ECLI:AT:OGH0002:1976:RS0038236`): Soweit § 6 NWG Platz greift, gelten §§ 483 zweiter Satz und 494 für die Kosten zukünftiger Erhaltungsarbeiten am gemeinsamen Weg nicht; der Notwegberechtigte habe in Zukunft keinen Anteil an den Erhaltungskosten zu tragen. Siehe Spannungen. Im Modell: `Lesart483.rechtsprechungNotweg`.
* **§ 494, OGH RS0011682** (`ECLI:AT:OGH0002:1986:RS0011682`): »§ 494 ABGB wiederholt nur die im § 483 ABGB für alle Servituten aufgestellte Regel für Wegdienstbarkeiten.« Im Modell: `anteilNutzer494` (derselbe Maßstab wie § 483). **RS0015236**: Der Wegeberechtigte dürfe den dienenden Grund im Ausmaß betreten, das zur notwendigen Wegerhaltung erforderlich ist, und beeinträchtigendes Gesträuch entfernen. **RS0011515**: Unterlassungsbegehren bei Mitbenützung durch Dritte. Nicht modelliert.
* **§§ 483, 491, 494, OGH RS0011678** (`ECLI:AT:OGH0002:1985:RS0011678`): War vor der Errichtung einer Wasserbenutzungsanlage ein Weg vorhanden und wird er unterbrochen, habe die Wasserrechtsbehörde dem Wasserberechtigten die Herstellung einer Brücke aufzutragen, der sie dann auch zu erhalten habe; eine später zum Nutzen eines Anrainers errichtete Brücke habe allein dieser zu erhalten. Nicht modelliert (Wasserrecht).
* **§ 491, OGH RS0011800** (`ECLI:AT:OGH0002:1984:RS0011800`): Dient ein ehemaliger Grenzgraben vor allem der Sammlung und Ableitung der Niederschlagswässer, sei in der jahrzehntelangen Verwendung eine schlüssige Widmung des gemeinschaftlichen Grenzstreifens zu erblicken (Satz im Abfrageauszug abgeschnitten). Nicht modelliert.
* **§ 487, OGH RS0011557** (`ECLI:AT:OGH0002:1965:RS0011557`): Auch eine Dienstbarkeit, auf fremdem Grund ein Bauwerk oder einen Teil davon zu halten, könne begründet werden. **RS0011543** (`ECLI:AT:OGH0002:1966:RS0011543`): Das Recht, Dachlawinen auf das Nachbargrundstück abgehen zu lassen, könne als Dienstbarkeit nicht entstehen, weil der Eigentümer des dienenden Gutes nicht zu einem Tun (Wegräumen des Schnees) veranlasst werden könne. **RS0011729**: Das Verlangen, in eine Begrenzungsmauer eingetriebene Schrauben zu entfernen, sei keine Schikane, weil der Eigentümer ein Interesse habe, nicht mit einer Last nach § 487 belastet zu sein. Nicht modelliert.
* **§ 490, OGH RS0011732**, **RS0015207**, **RS0011580**: Zulässigkeit des Rechtswegs bei Anmaßung einer Ableitungsdienstbarkeit, Wasserabgabe bei Wassernot, natürlicher Wasserabfluss ohne Servitut. Nicht modelliert; zur Kostenregel des § 490 selbst fanden sich in den Treffern keine Rechtssätze.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder ausdrücklich liest:**
* § 483: „in der Regel“ lässt Ausnahmen zu, ohne sie zu nennen. Das Modell kennt als Ausnahmen nur die Verpflichtung zum verhältnismäßigen Beitrag bei Mitbenützung und, in der Lesart der Rechtsprechung, den Notweg; weitere Ausnahmen (RS0135340) sind nicht modelliert.
* § 483: „verhältnißmäßig“ nennt keinen Maßstab; das Modell rechnet nach dem Verhältnis der Benützungen und rundet den Beitrag des Verpflichteten auf ganze Cent ab, den Rest trägt der Berechtigte. Die Benützungen sind Eingaben in einer gemeinsamen Einheit; übersteigt die Benützung des Verpflichteten die Gesamtbenützung, wird sie auf diese begrenzt.
* § 483: Die Befreiung „nur durch die Abtretung“ hängt nach dem Wortlaut nicht von der Zustimmung des Berechtigten ab; das Modell kennt deshalb keinen Zustimmungsparameter. Die Abtretung wirkt auf die Verteilung: Wer die Sache an den Berechtigten abgetreten hat, trägt nichts bei (`abtretung_befreit`); ohne Abtretung wird er bei Mitbenützung nicht befreit (`ohne_abtretung_nicht_befreit`). „Nur“ ist eine notwendige Bedingung der Befreiung.
* § 487: „verhältnißmäßig“ wie in § 483; „nicht zugemuthet werden“ wird als Ausschluss der Beitragspflicht für die zwei genannten Aufwände gelesen (`beitragspflicht_487`), nicht als allgemeiner Grundsatz für andere Aufwände.
* § 490: „Auslagen allein zu bestreiten“ wird als vollständige Kostentragung des Berechtigten für die genannten Anstalten gelesen, auch bei Mitbenützung durch den Verpflichteten (`anstalten_allein_berechtigter`); ob die Anstalten dabei im Sinn des § 483 „zur Dienstbarkeit bestimmt“ sind, ist eine Tatsachenfrage.
* § 491: „Erfordern“ ist eine Tatsachenfrage; das Modell nimmt sie als Eingabe. Ohne Erfordernis trifft § 491 keine Aussage. Das Modell unterscheidet „errichten“, „ordentlich decken“ und „reinigen“ nicht (alle liegen beim Eigentümer des herrschenden Grundes); „und dadurch die Last des dienstbaren Grundes erleichtern“ ist ein Zweck und nicht modelliert.
* § 494: „folglich auch der Besitzer des dienstbaren Grundes, so weit … als er davon Nutzen zieht“ wird als Beitrag nach dem Verhältnis seines Nutzens zum Gesamtnutzen gelesen; ob der Nutzen dem Gebrauch gleichsteht, ist offen. „Brücken und Stege“ und „alle Personen oder Grundbesitzer“ sind nicht einzeln modelliert: Jeder Nutzer wird über seinen Anteil an der Gesamtnutzung erfasst.

### Kostentragung beim Notweg
**Art:** Einschränkung

**Wortlaut:** § 483 ABGB Satz 2 und § 494 ABGB (`NOR12018211`, `NOR12018222`): Wird die Sache auch vom Verpflichteten benützt, muss er „verhältnißmäßig“ beitragen; zur Erhaltung des Weges tragen „verhältnißmäßig alle Personen oder Grundbesitzer, denen der Gebrauch derselben zusteht“ bei.

**Rechtsprechung:** OGH RS0038228 (`ECLI:AT:OGH0002:1975:RS0038228`): Mehrauslagen der Wegerhaltung durch die Mitbenützung eines fremden Privatweges als Notweg seien in den Entschädigungsbetrag einzubeziehen, daher gelten für diesen Fall die §§ 483 zweiter Satz und 494 nicht; der Notwegberechtigte habe in Zukunft keinen Anteil an den Erhaltungskosten. RS0038236 (`ECLI:AT:OGH0002:1976:RS0038236`): Soweit § 6 NWG Platz greife, gelten die beiden Vorschriften für die Kosten künftiger Erhaltungsarbeiten nicht.

**Modell:** Der Wortlaut verteilt die Kosten nach den Benützungen; die Rechtsprechung nimmt den Notweg davon aus. `Lesart483` führt beide; im Notweg hat in der Lesart der Rechtsprechung der Berechtigte keinen Anteil; den Anteil des Verpflichteten sagen die Rechtssätze nicht. Belegt ist nur, dass der Notwegberechtigte keinen Anteil trägt. Wer den Aufwand stattdessen trägt, sagen die Rechtssätze nicht; das Modell lässt den Anteil des Verpflichteten in diesem Fall offen (`verpflichteter = none`). Dass der Eigentümer ihn trägt, wäre ein Schluss aus der Einbeziehung in die Entschädigung, den das Modell nicht zieht. Der Notwegberechtigte ist außerdem nicht der Dienstbarkeitsberechtigte, die Rechtssätze gelten für künftige Erhaltungsarbeiten (nicht für die Herstellung), und Dritte oder gemeinsame Nutzung bleiben unberücksichtigt. Die Lesarten weichen nur beim Notweg ab (`lesarten_483_weichen_nur_ab`, `beispiele_dienstbarkeit_kosten`).

## Befunde

* **§ 483: Der Beitrag des Verpflichteten übersteigt den Aufwand nie (`beitrag_hoechstens_aufwand`); die Anteile ergeben zusammen den Aufwand (`anteile483_ergeben_aufwand`); ohne Mitbenützung trägt der Berechtigte alles (`ohne_benuetzung_traegt_berechtigter`), bei Alleinbenützung der Verpflichtete (`alleinbenuetzung_traegt_verpflichteter`); befreit wird der Verpflichtete durch Abtretung, ohne Abtretung nicht (`abtretung_befreit`, `ohne_abtretung_nicht_befreit`); beim Notweg weichen Wortlaut und Rechtsprechung ab (`lesarten_483_weichen_nur_ab`).**
* **§ 487: Beitragspflichtig sind die Erhaltung der Mauer oder Säule, der Wand und des Schornsteins, nicht die Unterstützung des herrschenden Gutes und nicht die Ausbesserung des Nachbarschornsteins (`beitragspflicht_487`, `unzumutbar_kein_beitrag`).**
* **§ 490: Die Anstalten zur Regenwasserleitung bezahlt der Berechtigte allein (`anstalten_allein_berechtigter`).**
* **§ 491: Gräben und Kanäle, die die abzuführenden Flüssigkeiten erfordern, liegen beim Eigentümer des herrschenden Grundes (`graeben_beim_herrschenden`).**
* **§ 494: Der Maßstab ist der des § 483 (`anteilNutzer494`, RS0011682); wer keinen Nutzen zieht, trägt nichts bei (`ohne_nutzen_kein_beitrag`); die Anteile zweier Nutzer übersteigen den Aufwand nicht (`zwei_nutzer_hoechstens_aufwand`).**

**Annahmen:** (1) Alle Tatsachen (Aufwand, Benützungen, Notweg, Abtretung, Erfordernis von Gräben) sind Eingaben ohne Voreinstellung. (2) Beträge sind in Cent und werden abgerundet; der Rest fällt dem Berechtigten zu. Beim Notweg nach der Rechtsprechung ist nur der Anteil des Berechtigten (0) belegt. (3) `none` heißt nur: Die Vorschrift regelt den Fall nicht; es heißt nicht „niemand“. (4) Der Verpflichtete in `Kostenverteilung` ist der Eigentümer des dienenden Grundes; der Berechtigte der Dienstbarkeitsberechtigte.

## Nicht modelliert

* § 483: Gewichtung der Benützung nach Länge und Intensität (RS0116384), Ersatzanspruch nach § 1042 (RS0011750), Wahl der Erhaltungsmaßnahme (RS0011680, RS0011677), Rechtsnachfolge (RS0117679), Grundablöse im Notweg (RS0112176), Begriff der Herstellung (RS0011674).
* § 490, § 491: Das Maß der Rinnen und Wasserkästen; die Unterscheidung zwischen Errichten, Decken und Reinigen und der Zweck der Entlastung des dienstbaren Grundes in § 491.
* § 487: Dienstbarkeit des Bauwerkhaltens und Dachlawinen (RS0011557, RS0011543), Schikane (RS0011729).
* § 490, § 491: Rechtsweg, Wasserabgabe, natürlicher Wasserabfluss, Widmung von Grenzgräben (RS0011732, RS0015207, RS0011580, RS0011800).
* § 494: Die Unterscheidung von Weg, Brücken und Stegen und die Aufzählung der Beitragspflichtigen („alle Personen oder Grundbesitzer“) im Einzelnen, Betretensrecht zur Wegerhaltung (RS0015236), Mitbenützung durch Dritte (RS0011515), Brücken bei Wasserbauten (RS0011678).
* Rechtsprechung zu diesen Paragraphen jenseits der ersten zehn gelesenen Treffer, VwGH und VfGH.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 483, 487, 490, 491, 494 ABGB (Erhaltungsaufwand, verhältnismäßiger Beitrag, Mauer und Schornstein, Regenwasser, Gräben, Wegerhaltung, Lesarten zum Notweg), OGH RS0011750, RS0116384, RS0038228, RS0038236, RS0011682 | `beitrag_hoechstens_aufwand`, `anteile483_ergeben_aufwand`, `lesarten_483_weichen_nur_ab`, `unzumutbar_kein_beitrag`, `abtretung_befreit`, `notweg_nur_berechtigter_ohne_anteil`, `zwei_nutzer_hoechstens_aufwand`

namespace AustrianLawLean.ABGB.DienstbarkeitKostenErhaltung

/-! ## Erhaltungsaufwand und verhältnismäßiger Beitrag (§ 483 ABGB) -/

/-- Der Beitrag des Verpflichteten zum Aufwand nach § 483 Satz 2: verhältnismäßig zu seiner Benützung, in Cent, abgerundet. Beträge in Cent, die
    Benützungen in einer gemeinsamen Einheit (Länge, Häufigkeit, Anteile); die Benützung des Verpflichteten darf die Gesamtbenützung nicht
    übersteigen (sie wird sonst auf diese begrenzt). Ohne Gesamtbenützung (0) ist der Beitrag 0. -/
def verpflichtetenBeitrag483 (aufwandCent nutzungVerpflichteter nutzungGesamt : Nat) : Nat :=
  if nutzungGesamt = 0 then 0 else aufwandCent * min nutzungVerpflichteter nutzungGesamt / nutzungGesamt

/-- Wie die Kosten verteilt werden: Anteil des Verpflichteten und des Berechtigten in Cent. `verpflichteter = none` heißt: Den Anteil des Verpflichteten sagt die Quelle
    nicht (Notweg nach der Rechtsprechung: belegt ist nur, dass der Berechtigte keinen Anteil hat). -/
structure Kostenverteilung where
  verpflichteter : Option Nat
  berechtigter : Nat
  deriving DecidableEq, Repr

/-- Lesart der Kostentragung: nur der Wortlaut des § 483 oder mit dem Notweg nach der Rechtsprechung (RS0038228, RS0038236; siehe Spannungen). -/
inductive Lesart483 where
  | wortlaut
  | rechtsprechungNotweg
  deriving DecidableEq, Repr

/-- § 483 ABGB: Der Aufwand zur Erhaltung und Herstellung der Sache, die zur Dienstbarkeit bestimmt ist, wird in der Regel von dem Berechtigten getragen;
    wird die Sache auch vom Verpflichteten benützt, trägt dieser verhältnismäßig bei; „nur durch die Abtretung“ derselben an den Berechtigten kann er sich, auch ohne
    dessen Beistimmung, von dem Beitrag befreien (`sacheAnBerechtigtenAbgetreten`: Dann ist sein Anteil 0; eine Zustimmung des Berechtigten ist nicht Eingabe). Bei einem
    Notweg nach § 6 NWG gelten die Regeln nicht für die künftigen Erhaltungskosten: Der Berechtigte hat keinen Anteil (RS0038228, RS0038236); den Anteil des
    Verpflichteten sagen die Rechtssätze nicht (`none`). -/
def kostenverteilung483 (l : Lesart483) (notweg : Bool) (sacheAnBerechtigtenAbgetreten : Bool) (aufwandCent nutzungVerpflichteter nutzungGesamt : Nat) :
    Kostenverteilung :=
  match l, notweg with
  | .rechtsprechungNotweg, true => ⟨none, 0⟩
  | _, _ =>
    let beitrag := if sacheAnBerechtigtenAbgetreten then 0 else verpflichtetenBeitrag483 aufwandCent nutzungVerpflichteter nutzungGesamt
    ⟨some beitrag, aufwandCent - beitrag⟩

/-- **Befund (§ 483):** Der Beitrag des Verpflichteten übersteigt den Aufwand nie. -/
theorem beitrag_hoechstens_aufwand (a v g : Nat) : verpflichtetenBeitrag483 a v g ≤ a := by
  unfold verpflichtetenBeitrag483
  split
  · exact Nat.zero_le _
  · rename_i h
    apply Nat.div_le_of_le_mul
    calc a * min v g ≤ a * g := Nat.mul_le_mul_left a (Nat.min_le_right v g)
      _ = g * a := Nat.mul_comm a g

/-- **Befund (§ 483):** Benützt der Verpflichtete die Sache nicht, trägt er nichts bei: Der Berechtigte trägt den ganzen Aufwand („in der Regel“). -/
theorem ohne_benuetzung_traegt_berechtigter (a g : Nat) :
    kostenverteilung483 .wortlaut false false a 0 g = ⟨some 0, a⟩ := by
  simp [kostenverteilung483, verpflichtetenBeitrag483]

/-- **Befund (§ 483):** Benützt der Verpflichtete die Sache allein (alle Benützung) und hat er sie nicht abgetreten, trägt er den ganzen Aufwand. -/
theorem alleinbenuetzung_traegt_verpflichteter (a g : Nat) (h : 0 < g) :
    (kostenverteilung483 .wortlaut false false a g g).verpflichteter = some a := by
  simp [kostenverteilung483, verpflichtetenBeitrag483, Nat.pos_iff_ne_zero.mp h]
  exact Nat.mul_div_cancel a h

/-- **Befund (§ 483):** Wo der Anteil des Verpflichteten bestimmt ist, ergeben die Anteile den Aufwand. -/
theorem anteile483_ergeben_aufwand (l : Lesart483) (n z : Bool) (a v g x : Nat) (hx : (kostenverteilung483 l n z a v g).verpflichteter = some x) :
    x + (kostenverteilung483 l n z a v g).berechtigter = a := by
  have h := beitrag_hoechstens_aufwand a v g
  cases l <;> cases n <;> cases z <;> simp_all [kostenverteilung483] <;> omega

/-- **Befund (Lesarten zu § 483):** Die Lesarten weichen nur beim Notweg ab. -/
theorem lesarten_483_weichen_nur_ab (n z : Bool) (a v g : Nat)
    (h : kostenverteilung483 .wortlaut n z a v g ≠ kostenverteilung483 .rechtsprechungNotweg n z a v g) : n = true := by
  cases n <;> simp_all [kostenverteilung483]

/-- **Befund (§ 483):** Beim Notweg sagt die Rechtsprechung nur, dass der Berechtigte keinen Anteil hat; den Anteil des Verpflichteten lässt das Modell offen. -/
theorem notweg_nur_berechtigter_ohne_anteil (z : Bool) (a v g : Nat) :
    kostenverteilung483 .rechtsprechungNotweg true z a v g = ⟨none, 0⟩ := rfl

/-- **Befund (§ 483):** Die Abtretung der Sache an den Berechtigten befreit den Verpflichteten vom Beitrag; der Berechtigte trägt dann den ganzen Aufwand. -/
theorem abtretung_befreit (a v g : Nat) : kostenverteilung483 .wortlaut false true a v g = ⟨some 0, a⟩ := by
  simp [kostenverteilung483]

/-- **Befund (§ 483):** Ohne Abtretung wird der Verpflichtete bei Mitbenützung nicht befreit („nur durch die Abtretung“): Sein Beitrag ist nicht 0, sobald er einen
    Cent ergibt. -/
theorem ohne_abtretung_nicht_befreit (a v g : Nat) (h2 : v ≤ g) (h3 : 0 < a * v / g) :
    (kostenverteilung483 .wortlaut false false a v g).verpflichteter ≠ some 0 := by
  have hg : g ≠ 0 := by
    intro e; subst e; simp at h3
  have hm : min v g = v := Nat.min_eq_left h2
  have e : verpflichtetenBeitrag483 a v g = a * v / g := by simp [verpflichtetenBeitrag483, hg, hm]
  intro hc
  have h0 : verpflichtetenBeitrag483 a v g = 0 := by
    simpa [kostenverteilung483] using hc
  rw [e] at h0
  omega

/-! ## Mauer, Wand und Schornstein (§ 487 ABGB) -/

/-- Der Aufwand an einer Anlage, die der Verpflichtete duldet (§ 487). -/
inductive Aufwand487 where
  /-- Erhaltung der Mauer oder Säule, die die Last des benachbarten Gebäudes trägt. -/
  | mauerOderSaeuleDerLast
  /-- Erhaltung der Wand, in die der fremde Balken eingefügt ist. -/
  | wandFuerBalken
  /-- Erhaltung des Schornsteins, durch den der fremde Rauch zieht. -/
  | schornsteinFuerRauch
  /-- Das herrschende Gut unterstützen. -/
  | herrschendesGutUnterstuetzen
  /-- Den Schornstein des Nachbars ausbessern lassen. -/
  | nachbarsSchornsteinAusbessern
  deriving DecidableEq, Repr

/-- § 487 ABGB: Wer die Last tragen, den Balken in seiner Wand oder den Rauch in seinem Schornstein dulden muss, trägt verhältnismäßig zur Erhaltung der
    dazu bestimmten Mauer, Säule, Wand oder des Schornsteins bei; nicht zugemutet werden kann ihm, das herrschende Gut zu unterstützen oder den
    Schornstein des Nachbars auszubessern. -/
def beitragspflichtig487 (a : Aufwand487) : Bool :=
  match a with
  | .mauerOderSaeuleDerLast => true
  | .wandFuerBalken => true
  | .schornsteinFuerRauch => true
  | .herrschendesGutUnterstuetzen => false
  | .nachbarsSchornsteinAusbessern => false

/-- § 487: Der Beitrag in Cent nach demselben Maßstab wie in § 483, nur für die beitragspflichtigen Aufwände. -/
def beitrag487 (a : Aufwand487) (aufwandCent nutzungVerpflichteter nutzungGesamt : Nat) : Nat :=
  if beitragspflichtig487 a then verpflichtetenBeitrag483 aufwandCent nutzungVerpflichteter nutzungGesamt else 0

/-- **Befund (§ 487):** Beitragspflichtig ist der Verpflichtete für Mauer, Wand und Schornstein, nicht für das herrschende Gut und nicht für den Schornstein
    des Nachbars. -/
theorem beitragspflicht_487 (a : Aufwand487) :
    beitragspflichtig487 a = true ↔
      (a = .mauerOderSaeuleDerLast ∨ a = .wandFuerBalken ∨ a = .schornsteinFuerRauch) := by
  cases a <;> simp [beitragspflichtig487]

/-- **Befund (§ 487):** Für die nicht zumutbaren Aufwände trägt der Verpflichtete nichts bei, auch wenn er die Anlage mitbenützt. -/
theorem unzumutbar_kein_beitrag (v g a : Nat) (h2 : v ≤ g) (h3 : 0 < a * v / g) :
    beitrag487 .herrschendesGutUnterstuetzen a v g = 0 ∧ beitrag487 .nachbarsSchornsteinAusbessern a v g = 0 ∧
      0 < beitrag487 .mauerOderSaeuleDerLast a v g := by
  have hg : g ≠ 0 := by
    intro e; subst e; simp at h3
  have hm : min v g = v := Nat.min_eq_left h2
  have e : verpflichtetenBeitrag483 a v g = a * v / g := by simp [verpflichtetenBeitrag483, hg, hm]
  refine ⟨by simp [beitrag487, beitragspflichtig487], by simp [beitrag487, beitragspflichtig487], ?_⟩
  simp only [beitrag487, beitragspflichtig487, ite_true]
  rw [e]; exact h3

/-! ## Regenwasser und Gräben (§§ 490, 491 ABGB) -/

/-- Wer die Kosten oder die Pflicht trägt. -/
inductive Traeger where
  | berechtigter
  | verpflichteter
  | herrschenderEigentuemer
  deriving DecidableEq, Repr

/-- § 490 ABGB: Wer das Recht hat, das Regenwasser von dem benachbarten Dach auf seinen Grund zu leiten, bestreitet für Rinnen, Wasserkästen und andere
    dazu gehörige Anstalten die Auslagen allein (`some berechtigter`); für andere Kosten regelt § 490 nichts (`none`). -/
def kostentraeger490 (anstaltFuerRegenwasserleitung : Bool) : Option Traeger :=
  if anstaltFuerRegenwasserleitung then some .berechtigter else none

/-- § 490: Der Beitrag des Verpflichteten für Anstalten zur Regenwasserleitung ist 0, auch wenn er sie mitbenützt; sonst gilt § 483. -/
def verpflichtetenBeitrag490 (anstaltFuerRegenwasserleitung : Bool) (aufwandCent nutzungVerpflichteter nutzungGesamt : Nat) : Nat :=
  if anstaltFuerRegenwasserleitung then 0 else verpflichtetenBeitrag483 aufwandCent nutzungVerpflichteter nutzungGesamt

/-- § 491 ABGB: Erfordern die abzuführenden Flüssigkeiten Gräben und Kanäle, muss sie der Eigentümer des herrschenden Grundes errichten, ordentlich decken und
    reinigen (`some herrschenderEigentuemer`; das Modell unterscheidet die drei Maßnahmen nicht). Ohne diese Erfordernis regelt § 491 nichts (`none`). -/
def pflichtTraeger491 (erfordernGraebenOderKanaele : Bool) : Option Traeger :=
  if erfordernGraebenOderKanaele then some .herrschenderEigentuemer else none

/-- **Befund (§ 490):** Die Auslagen für die Anstalten trägt der Berechtigte allein, auch wenn der Verpflichtete mitbenützt. -/
theorem anstalten_allein_berechtigter (a g : Nat) :
    kostentraeger490 true = some .berechtigter ∧ verpflichtetenBeitrag490 true a g g = 0 ∧
      verpflichtetenBeitrag490 false a g g = verpflichtetenBeitrag483 a g g := by
  simp [kostentraeger490, verpflichtetenBeitrag490]

/-- **Befund (§ 491):** Erfordern die Flüssigkeiten Gräben und Kanäle, liegen sie beim Eigentümer des herrschenden Grundes; sonst sagt § 491 nichts. -/
theorem graeben_beim_herrschenden :
    pflichtTraeger491 true = some .herrschenderEigentuemer ∧ pflichtTraeger491 false = none := by
  simp [pflichtTraeger491]

/-! ## Weg, Brücken und Stege (§ 494 ABGB) -/

/-- § 494 ABGB: Zur Erhaltung des Weges, der Brücken und Stege tragen alle, denen der Gebrauch zusteht, verhältnismäßig bei, auch der Besitzer des dienstbaren
    Grundes, soweit er davon Nutzen zieht (Cent, abgerundet). RS0011682: § 494 wiederholt nur die Regel des § 483 für Wegdienstbarkeiten; `anteilNutzer494` ist
    deshalb eine Abkürzung für `verpflichtetenBeitrag483` (kein eigener Befund). -/
def anteilNutzer494 (aufwandCent eigeneNutzung gesamteNutzung : Nat) : Nat :=
  verpflichtetenBeitrag483 aufwandCent eigeneNutzung gesamteNutzung

/-- **Befund (§ 494):** Wer keinen Nutzen zieht, trägt nichts bei. -/
theorem ohne_nutzen_kein_beitrag (a g : Nat) : anteilNutzer494 a 0 g = 0 := by
  simp [anteilNutzer494, verpflichtetenBeitrag483]

/-- **Befund (§ 494):** Die Anteile zweier Nutzer übersteigen zusammen den Aufwand nie (die Abrundung lässt höchstens einen Rest offen). -/
theorem zwei_nutzer_hoechstens_aufwand (a x y : Nat) :
    anteilNutzer494 a x (x + y) + anteilNutzer494 a y (x + y) ≤ a := by
  by_cases h : x + y = 0
  · simp [anteilNutzer494, verpflichtetenBeitrag483, h]
  · simp only [anteilNutzer494, verpflichtetenBeitrag483, h, ite_false]
    have hx : min x (x + y) = x := Nat.min_eq_left (Nat.le_add_right x y)
    have hy : min y (x + y) = y := Nat.min_eq_left (Nat.le_add_left y x)
    rw [hx, hy]
    have h1 : a * x / (x + y) * (x + y) ≤ a * x := Nat.div_mul_le_self _ _
    have h2 : a * y / (x + y) * (x + y) ≤ a * y := Nat.div_mul_le_self _ _
    have h3 : (a * x / (x + y) + a * y / (x + y)) * (x + y) ≤ a * (x + y) := by
      calc (a * x / (x + y) + a * y / (x + y)) * (x + y)
          = a * x / (x + y) * (x + y) + a * y / (x + y) * (x + y) := Nat.add_mul _ _ _
        _ ≤ a * x + a * y := Nat.add_le_add h1 h2
        _ = a * (x + y) := (Nat.mul_add a x y).symm
    exact Nat.le_of_mul_le_mul_right h3 (Nat.pos_of_ne_zero h)

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen. -/
theorem beispiele_dienstbarkeit_kosten :
    verpflichtetenBeitrag483 1000 0 100 = 0 ∧ verpflichtetenBeitrag483 1000 25 100 = 250 ∧
    verpflichtetenBeitrag483 1000 100 100 = 1000 ∧ verpflichtetenBeitrag483 1000 1 3 = 333 ∧
    verpflichtetenBeitrag483 1000 5 0 = 0 ∧
    kostenverteilung483 .wortlaut false false 1000 25 100 = ⟨some 250, 750⟩ ∧
    kostenverteilung483 .wortlaut true false 1000 25 100 = ⟨some 250, 750⟩ ∧
    kostenverteilung483 .rechtsprechungNotweg true false 1000 25 100 = ⟨none, 0⟩ ∧
    kostenverteilung483 .rechtsprechungNotweg false false 1000 25 100 = ⟨some 250, 750⟩ ∧
    kostenverteilung483 .wortlaut false true 1000 25 100 = ⟨some 0, 1000⟩ ∧
    kostenverteilung483 .rechtsprechungNotweg false true 1000 25 100 = ⟨some 0, 1000⟩ ∧
    beitragspflichtig487 .mauerOderSaeuleDerLast = true ∧ beitragspflichtig487 .wandFuerBalken = true ∧
    beitragspflichtig487 .schornsteinFuerRauch = true ∧ beitragspflichtig487 .herrschendesGutUnterstuetzen = false ∧
    beitragspflichtig487 .nachbarsSchornsteinAusbessern = false ∧
    beitrag487 .wandFuerBalken 1000 20 100 = 200 ∧ beitrag487 .herrschendesGutUnterstuetzen 1000 20 100 = 0 ∧
    kostentraeger490 true = some .berechtigter ∧ kostentraeger490 false = none ∧
    verpflichtetenBeitrag490 true 1000 20 100 = 0 ∧ verpflichtetenBeitrag490 false 1000 20 100 = 200 ∧
    pflichtTraeger491 true = some .herrschenderEigentuemer ∧ pflichtTraeger491 false = none ∧
    anteilNutzer494 1000 20 100 = 200 ∧ anteilNutzer494 1000 100 100 = 1000 ∧ anteilNutzer494 1000 0 100 = 0 := by
  decide

end AustrianLawLean.ABGB.DienstbarkeitKostenErhaltung
