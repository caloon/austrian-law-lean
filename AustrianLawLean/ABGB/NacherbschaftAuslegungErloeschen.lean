import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.ErsatzerbschaftRegeln

/-!
# Ersatz- und Nacherbschaft: Auslegung, Erlöschen, vermeintliche Testierunfähigkeit, Kinder (§§ 614 bis 617 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Erbrecht: § 614 (`NOR40172879`, „Auslegung einer Ersatz- oder Nacherbschaft“), § 615 (`NOR40172880`, „Erlöschen der Ersatz- und Nacherbschaft“), § 616 (`NOR40172881`), § 617 (`NOR40172882`). Ersatzerbschaft: `ABGB.ErsatzerbschaftRegeln` (dort die Zweifelsregel); Nacherbschaft, Überrest und Rechte des Vorerben: `ABGB.NacherbschaftVorerbe`. Die Bedingungen (§§ 702, 703, 705), die Erbfähigkeit und das Eintrittsrecht der Erben (§ 537) stehen in anderen Paketen und werden nur genannt.

Zitate:
* **§ 614 ABGB:** „Ist eine Ersatz- oder Nacherbschaft undeutlich ausgedrückt, so ist sie auf eine solche Art auszulegen, dass die Freiheit des Erben, über das Eigentum zu verfügen, am wenigsten eingeschränkt wird. Dies gilt auch für die Frage, ob überhaupt eine Ersatz- oder Nacherbschaft angeordnet wurde.“
* **§ 615 ABGB:** „(1) Eine Ersatzerbschaft erlischt im Zweifel, sobald der eingesetzte Erbe die Erbschaft angetreten hat. Eine Nacherbschaft erlischt, wenn kein berufener Nacherbe mehr vorhanden ist oder wenn sie unter einer aufschiebenden Bedingung errichtet wurde, die endgültig nicht eintreten kann. (2) Das Recht eines Nacherben geht im Zweifel auch dann auf seine Erben über (§ 537 Abs. 1), wenn er den Eintritt des Nacherbfalls nicht erlebt.“
* **§ 616 ABGB:** „(1) Ist für eine vermeintlich testierunfähige Person ein Nacherbe bestimmt, so ist die Nacherbschaft im Zweifel ungültig, wenn diese Person im Zeitpunkt der Errichtung der letztwilligen Verfügung testierfähig war. (2) Ist für eine tatsächlich testierunfähige Person ein Nacherbe bestimmt, so erlischt die Nacherbschaft im Zweifel, wenn diese Person die Testierfähigkeit später erlangt. Die Nacherbschaft lebt nicht wieder auf, wenn sie später wieder testierunfähig wird.“
* **§ 617 ABGB:** „Die von einem letztwillig Verfügenden seinem Kind in einem Zeitpunkt angeordnete Ersatz- oder Nacherbschaft, in dem dieses noch keine Kinder hatte, erlischt im Zweifel, wenn es später doch erbfähige Kinder hinterlassen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 614 (10 Treffer) und § 617 (4 Treffer): alle gelesen; § 615 (20 Treffer): die ersten zehn gelesen; § 616: 0 Treffer. Nicht abgefragt: die übrigen Treffer zu § 615, VwGH und VfGH.
* **§ 614, OGH RS0012555** (`ECLI:AT:OGH0002:1952:RS0012555`, 12 Entscheidungen, zuletzt 2020): »§ 614 ABGB ist auch zur Lösung der Vorfrage heranzuziehen, ob der Erblasser überhaupt eine Substitution verfügen wollte.« **RS0012553** (`ECLI:AT:OGH0002:1987:RS0012553`, 2005): »Schon nach ihrem Wortlaut beinhaltet die Bestimmung des § 614 ABGB nur eine Auslegungsregel. Der Substitut kann daher beweisen, daß der Erblasser tatsächlich eine den Erben in weiterem Ausmaß beschränkende Verfügung treffen wollte.« Das Modell führt es als Vorrang des feststehenden Willens (`feststehender_wille_geht_vor`).
* **§ 614, OGH RS0005857** (`ECLI:AT:OGH0002:1962:RS0005857`, 1974): »Nach § 614 ABGB ist der eingesetzte Erbe nicht mit einer Nacherbschaft zu belasten, wenn Zweifel bestehen, ob eine Nacherbschaft oder bloß eine Ersatzerbschaft angeordnet wurde.« **RS0012540** (`ECLI:AT:OGH0002:1952:RS0012540`): »Ein bloßer Rat oder eine einfache Empfehlung an den Erben, den Nachlass später einer anderen Person zu überlassen, begründet noch keine Substitution.« **RS0012528** (`ECLI:AT:OGH0002:1960:RS0012528`): Die Anordnung, der Vorerbe habe einen bestimmten Dritten als Universalerben einzusetzen, sei zumindest im Zweifel als Nacherbeneinsetzung auf den Überrest anzusehen. **RS0012532** (`ECLI:AT:OGH0002:1972:RS0012532`, zuletzt 2026): In der Klausel eines wechselseitigen Testaments, nach dem Ableben des zweitversterbenden Eheteils habe das in dessen Hand befindliche gesamte Vermögen den gemeinsamen Kindern zuzufallen, liege eine Nacherbschaft auf den Überrest. Das Modell führt es als Auswahl der am wenigsten beschränkenden Auslegung (`zweifel_nacherbschaft_oder_ersatz`).
* **§ 614, OGH RS0006601**, **RS0006035**, **RS0087085**, **RS0012550**: Verlassenschaftsgericht, Beteiligte, Kurator, Auslegungsregel des § 681: gelesen, nicht modelliert.
* **§ 615 Abs 2, OGH RS0012568** (`ECLI:AT:OGH0002:1976:RS0012568`, 6 Entscheidungen, zuletzt 2024): »Eine Wertungsübereinstimmung zwischen den §§ 703 und 705 ABGB einerseits und der Novellenbestimmung des § 615 Abs 2 ABGB führt zu einer einschränkenden Auslegung des letztgenannten Norm in dem Sinn, dass im Zweifel der in einem ungewissen künftigen Ereignis gelegene Substitutionsfall vom Bedachten erlebt werden muss.« **RS0127623** (`ECLI:AT:OGH0002:2011:RS0127623`, 2Ob58/11k, 2011): »Das Nacherbrecht ist dann vererblich, wenn der Substitut ‚terminisiert‘ berufen wurde, was der Fall ist, wenn allein der Tod des Vorerben den Substitutionsfall bildet.« **RS0127624** (`ECLI:AT:OGH0002:2011:RS0127624`): Ist die Einsetzung namentlich genannter Nacherben an die Kinderlosigkeit des Vorerben geknüpft, so sei sie aufschiebend bedingt, sodass nicht die Zweifelsregel des § 615 Abs 2, sondern nur die des § 703 gelte. Siehe Spannungen.
* **§ 615 Abs 1, OGH RS0127621** (`ECLI:AT:OGH0002:2011:RS0127621`, 2011): Der Erlöschungsgrund nach § 615 Abs 1 liege etwa vor, wenn der letzte in Betracht kommende Nacherbe vor Eintritt des Substitutionsfalls »erbenlos, also ohne Vorhandensein eines Transmissars verstirbt und auch kein Ersatznacherbe vorhanden ist«. **RS0012573** (`ECLI:AT:OGH0002:1967:RS0012573`, zuletzt 2015): § 615 Abs 1 führe zwei Fälle des Erlöschens an, besage aber nicht, »daß eine Auflösung des Substitutionsbendes aus anderen Gründen unzulässig sei«. **RS0012563** (`ECLI:AT:OGH0002:1964:RS0012563`, 9 Entscheidungen, zuletzt 2019): »Die fideikommissarische Substitution kann durch Übereinkommen zwischen Vorerben und Nacherben aufgelöst werden.« Das Modell führt es als Beendigungsgrund (`einvernehmlich_beendet`).
* **§ 615, OGH RS0007570**, **RS0130064**, **RS0127620**, **RS0127622**: Zuständigkeit der Substitutionsbehörde, Löschung im Grundbuch, Antrag des Vorerben: gelesen, nicht modelliert.
* **§ 617, OGH RS0012570** (`ECLI:AT:OGH0002:1958:RS0012570`, 4 Entscheidungen, zuletzt 2026): »§ 617 ABGB stellt eine Auslegungsregel dar, die zurückzutreten hat, wenn ein anderer erkennbarer Wille des Erblassers anzunehmen ist.« **RS0012519** (`ECLI:AT:OGH0002:1984:RS0012519`, 3 Entscheidungen, zuletzt 2009): Die Auslegungsregel des § 617 führe bei nicht eindeutiger Anordnung zu dem Ergebnis, »dass die fideikommissarische Substitution nur wegfällt, wenn Nachkommenschaft beim Tode des eingesetzten Kindes vorhanden ist«. **RS0007990** (Klägerrolle bei behauptetem Erlöschen), **RS0048793** (zu Wahlkindern, alte Rechtslage): gelesen, nicht modelliert.

## Spannungen

### § 615 Abs 2: Der Wortlaut lässt das Recht des Nacherben im Zweifel auf seine Erben übergehen, die Rechtsprechung verlangt bei ungewissem Ereignis das Erleben
**Art:** Einschränkung

**Wortlaut:** § 615 Abs 2 „Das Recht eines Nacherben geht im Zweifel auch dann auf seine Erben über (§ 537 Abs. 1), wenn er den Eintritt des Nacherbfalls nicht erlebt.“ (`NOR40172880`)

**Rechtsprechung:** OGH RS0012568 (6Ob154/75 u. a., zuletzt 2Ob246/23z, 23. 4. 2024): »[…] einschränkenden Auslegung […] in dem Sinn, dass im Zweifel der in einem ungewissen künftigen Ereignis gelegene Substitutionsfall vom Bedachten erlebt werden muss.« Dazu OGH RS0127623 (2Ob58/11k, 22. 12. 2011): Das Nacherbrecht sei vererblich, wenn der Substitut „terminisiert“ berufen wurde, »was der Fall ist, wenn allein der Tod des Vorerben den Substitutionsfall bildet«; OGH RS0127624 (2Ob58/11k): Bei aufschiebend bedingter Einsetzung gelte nicht § 615 Abs 2, »sondern nur jene des § 703 ABGB«.

**Modell:** `uebergang615` mit der Lesart Wortlaut lässt das Recht im Zweifel immer übergehen; mit der Lesart Rechtsprechung geht es bei „terminisierter“ Berufung (Tod des Vorerben) im Zweifel über, bei einem ungewissen Ereignis im Zweifel nicht, bei aufschiebender Bedingung trifft § 615 Abs 2 keine Aussage (`lesarten_615_weichen_nur_ab`, `terminisiert_vererblich`). Die Rechtssätze nennen die Fassung vor dem Erbrechts-Änderungsgesetz 2015 („Novellenbestimmung“); dass sie auf die heutige Fassung mit dem Verweis auf § 537 Abs 1 anzuwenden sind, folgt aus ihrer Aufnahme in neuere Entscheidungen (2Ob246/23z), nicht aus einer eigenen Aussage zur heutigen Fassung.

**Wortlautfragen, die das Modell offenlässt:**
* § 614 „am wenigsten eingeschränkt“: Der Wortlaut ordnet die Möglichkeiten nicht. Das Modell ordnet nach der Zahl der Beschränkungen der Verfügungsfreiheit des Erben: keine Ersatz- oder Nacherbschaft und Ersatzerbschaft gleich (Rang 0, beide lassen die Verfügungen des eingesetzten Erben unberührt), Nacherbschaft auf den Überrest (Rang 1: nur Verfügungen unter Lebenden frei, § 613 Abs 4), volle Nacherbschaft (Rang 2: § 613 Abs 2). Bei gleichem Rang entscheidet die Regel nicht (`keine_und_ersatz_gleichrangig`).
* § 614 „undeutlich“: ein unbestimmter Rechtsbegriff; das Modell nimmt als Eingabe die Liste der in Frage kommenden Auslegungen und, wenn er feststeht, den Willen.
* § 615 Abs 1 „angetreten“: Der Wortlaut sagt nicht, ob die Erbantrittserklärung oder erst die Einantwortung gemeint ist; das Modell nimmt es als Eingabe.
* § 615 Abs 1 „kein berufener Nacherbe mehr vorhanden“: RS0127621 rechnet Transmissare und Ersatznacherben mit; das Modell führt die Zahl der berufenen Nacherben samt Transmissaren und Ersatznacherben als Eingabe.
* § 615 Abs 1 „aufschiebenden Bedingung […], die endgültig nicht eintreten kann“: Wann das feststeht, sagt der Wortlaut nicht; das Modell nimmt es als Eingabe.
* § 615 Abs 1: Der Wortlaut nennt zwei Erlöschensgründe; RS0012573 lässt andere Auflösungsgründe zu, RS0012563 die Auflösung durch Übereinkommen von Vor- und Nacherben. Das Modell führt sie als weiteren Grund.
* § 616 „vermeintlich testierunfähig“: Der Wortlaut sagt nicht, wessen Annahme maßgeblich ist; das Modell nimmt die Testierfähigkeit bei Errichtung als Eingabe (Testierfähigkeit: `ABGB.Testierfaehigkeit`).
* § 616 Abs 2 „später“: Der Wortlaut nennt keinen Endzeitpunkt (Tod, Nacherbfall); das Modell nimmt die spätere Entwicklung als Liste.
* § 617 „erbfähige Kinder“, „später“: Der Wortlaut nennt keinen Zeitpunkt der Erbfähigkeit; RS0012519 stellt auf den Tod des eingesetzten Kindes ab. Das Modell nimmt als Eingabe, ob erbfähige Kinder hinterlassen werden.

## Befunde

* **§ 614: Aus den möglichen Auslegungen gilt die, die die Freiheit des Erben am wenigsten einschränkt (`freieste_minimal`, `freieste_nicht_leer`); bei Zweifel zwischen Ersatz- und Nacherbschaft bleibt es bei der Ersatzerbschaft (`zweifel_nacherbschaft_oder_ersatz`); der Überrest geht der vollen Nacherbschaft vor (`ueberrest_vor_voll`); ein feststehender Wille geht vor (`feststehender_wille_geht_vor`).**
* **§ 615 Abs 1: Die Ersatzerbschaft erlischt im Zweifel mit dem Antritt des Erben (`ersatzerbschaft_erlischt_im_zweifel`); die Nacherbschaft erlischt, wenn kein berufener Nacherbe mehr vorhanden ist oder die aufschiebende Bedingung endgültig ausfällt (`nacherbschaft_erloschen_gdw`), auch durch Übereinkommen (`einvernehmlich_beendet`).**
* **§ 615 Abs 2: Das Recht des Nacherben geht im Zweifel auf seine Erben über; bei einem ungewissen Ereignis im Zweifel nicht (`lesarten_615_weichen_nur_ab`).**
* **§ 616: Die Nacherbschaft für eine vermeintlich testierunfähige Person ist im Zweifel ungültig, wenn sie bei Errichtung testierfähig war (`ungueltig616_gdw`); die für eine tatsächlich Testierunfähige erlischt im Zweifel mit späterer Testierfähigkeit und lebt nicht wieder auf (`erloschen_bleibt_erloschen`, `besteht_ohne_spaetere_faehigkeit`).**
* **§ 617: Die für ein kinderloses Kind angeordnete Ersatz- oder Nacherbschaft erlischt im Zweifel, wenn es erbfähige Kinder hinterlässt (`erlischt617_gdw`).**

**Annahmen:** (1) Die Liste der möglichen Auslegungen, ob der eingesetzte Erbe angetreten hat, die Zahl der berufenen Nacherben, der Fall des Nacherbfalls, die spätere Testierfähigkeit und ob erbfähige Kinder hinterlassen wurden, sind Tatsachen und Eingaben ohne Voreinstellung. (2) „Im Zweifel“ folgt der Zweifelsregel aus `ABGB.ErsatzerbschaftRegeln` (ein feststehender Wille geht vor). (3) Der Nacherbe stirbt vor dem Nacherbfall (nur dann stellt sich die Frage des § 615 Abs 2). (4) Der Rang einer Auslegung nach der Beschränkung steht oben bei den Wortlautfragen; er folgt dem Wortlaut „am wenigsten eingeschränkt“ und den Regeln des § 613, nicht einer eigenen Aussage der Rechtsprechung.

## Nicht modelliert

* § 614: Die Auslegung im Einzelfall, das Verlassenschaftsverfahren (RS0006601, RS0006035, RS0087085), die Auslegungsregel des § 681 (RS0012550).
* § 615: Zuständigkeit der Substitutionsbehörde, Grundbuch, Löschung (RS0007570, RS0130064, RS0127620, RS0127622); das Eintrittsrecht der Erben (§ 537); die Bedingungen (§§ 703, 705).
* § 616: Die Feststellung der Testierunfähigkeit (§§ 566 bis 568: `ABGB.Testierfaehigkeit`); keine Rechtsprechung abgefragt gefunden (0 Treffer).
* § 617: Wahlkinder (RS0048793, alte Rechtslage), Beweis des abweichenden Willens.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.NacherbschaftAuslegungErloeschen

open AustrianLawLean.ABGB.ErsatzerbschaftRegeln

/-! ## Auslegung (§ 614 ABGB) -/

/-- Was eine undeutliche Anordnung bedeuten kann (§ 614). -/
inductive Moeglichkeit614 where
  /-- Es wurde gar keine Ersatz- oder Nacherbschaft angeordnet. -/
  | keine
  /-- Eine bloße Ersatzerbschaft. -/
  | ersatzerbschaft
  /-- Eine Nacherbschaft auf den Überrest. -/
  | nacherbschaftUeberrest
  /-- Eine volle Nacherbschaft. -/
  | nacherbschaftVoll
  deriving DecidableEq, Repr

/-- Rang der Einschränkung der Verfügungsfreiheit des Erben (siehe Wortlautfragen): 0 keine, 1 Überrest, 2 volle Nacherbschaft. -/
def beschraenkung : Moeglichkeit614 → Nat
  | .keine => 0
  | .ersatzerbschaft => 0
  | .nacherbschaftUeberrest => 1
  | .nacherbschaftVoll => 2

/-- Der kleinste Rang unter den Möglichkeiten (3, wenn die Liste leer ist). -/
def kleinsteBeschraenkung : List Moeglichkeit614 → Nat
  | [] => 3
  | x :: rest => min (beschraenkung x) (kleinsteBeschraenkung rest)

/-- § 614: Die Möglichkeiten, die die Freiheit des Erben am wenigsten einschränken. -/
def freieste (ls : List Moeglichkeit614) : List Moeglichkeit614 :=
  ls.filter fun x => beschraenkung x == kleinsteBeschraenkung ls

theorem kleinste_le (ls : List Moeglichkeit614) (y : Moeglichkeit614) (h : y ∈ ls) :
    kleinsteBeschraenkung ls ≤ beschraenkung y := by
  induction ls with
  | nil => simp at h
  | cons x rest ih =>
    simp only [kleinsteBeschraenkung]
    cases List.mem_cons.1 h with
    | inl hx => subst hx; exact Nat.min_le_left _ _
    | inr hr => exact Nat.le_trans (Nat.min_le_right _ _) (ih hr)

theorem kleinste_erreicht (ls : List Moeglichkeit614) (h : ls ≠ []) :
    ∃ x, x ∈ ls ∧ beschraenkung x = kleinsteBeschraenkung ls := by
  induction ls with
  | nil => exact absurd rfl h
  | cons x rest ih =>
    by_cases hr : rest = []
    · subst hr
      refine ⟨x, by simp, ?_⟩
      have : beschraenkung x ≤ 3 := by cases x <;> simp [beschraenkung]
      simp [kleinsteBeschraenkung, Nat.min_eq_left this]
    · obtain ⟨y, hy, hyr⟩ := ih hr
      by_cases hle : beschraenkung x ≤ kleinsteBeschraenkung rest
      · exact ⟨x, by simp, by simp [kleinsteBeschraenkung, Nat.min_eq_left hle]⟩
      · refine ⟨y, by simp [hy], ?_⟩
        have : kleinsteBeschraenkung rest ≤ beschraenkung x := Nat.le_of_lt (Nat.lt_of_not_le hle)
        simp [kleinsteBeschraenkung, Nat.min_eq_right this, hyr]

/-- **Befund (§ 614):** Jede der gewählten Auslegungen schränkt die Freiheit des Erben höchstens so ein wie jede andere mögliche. -/
theorem freieste_minimal (ls : List Moeglichkeit614) (x : Moeglichkeit614) (hx : x ∈ freieste ls)
    (y : Moeglichkeit614) (hy : y ∈ ls) : beschraenkung x ≤ beschraenkung y := by
  unfold freieste at hx
  have hx' := List.mem_filter.1 hx
  have : beschraenkung x = kleinsteBeschraenkung ls := by simpa using hx'.2
  rw [this]
  exact kleinste_le ls y hy

/-- **Befund (§ 614):** Gibt es mögliche Auslegungen, bleibt mindestens eine übrig. -/
theorem freieste_nicht_leer (ls : List Moeglichkeit614) (h : ls ≠ []) : freieste ls ≠ [] := by
  obtain ⟨x, hx, hxe⟩ := kleinste_erreicht ls h
  intro hleer
  have : x ∈ freieste ls := List.mem_filter.2 ⟨hx, by simp [hxe]⟩
  rw [hleer] at this
  simp at this

/-- **Rechtsprechung (OGH RS0005857, `ECLI:AT:OGH0002:1962:RS0005857`):** Besteht Zweifel, ob eine Nacherbschaft oder bloß eine Ersatzerbschaft angeordnet
    wurde, ist der eingesetzte Erbe nicht mit einer Nacherbschaft zu belasten. -/
theorem zweifel_nacherbschaft_oder_ersatz :
    freieste [.nacherbschaftVoll, .ersatzerbschaft] = [.ersatzerbschaft] ∧
    freieste [.nacherbschaftUeberrest, .ersatzerbschaft] = [.ersatzerbschaft] := by
  decide

/-- **Befund (§ 614):** Der Überrest schränkt weniger ein als die volle Nacherbschaft und geht ihr vor. -/
theorem ueberrest_vor_voll : freieste [.nacherbschaftVoll, .nacherbschaftUeberrest] = [.nacherbschaftUeberrest] := by
  decide

/-- **Befund (Grenze der Regel):** Zwischen dem Fall, dass gar keine Ersatz- oder Nacherbschaft angeordnet wurde, und einer Ersatzerbschaft entscheidet § 614 nicht (gleicher Rang). -/
theorem keine_und_ersatz_gleichrangig :
    freieste [.keine, .ersatzerbschaft] = [.keine, .ersatzerbschaft] := by
  decide

/-- § 614 mit Wille: Steht der Wille fest (nur Auslegungsregel, OGH RS0012553), gilt er; sonst die am wenigsten einschränkende Auslegung. -/
def auslegung614 (willeFeststeht : Option Moeglichkeit614) (ls : List Moeglichkeit614) : List Moeglichkeit614 :=
  match willeFeststeht with
  | some m => [m]
  | none => freieste ls

/-- **Rechtsprechung (OGH RS0012553, `ECLI:AT:OGH0002:1987:RS0012553`):** § 614 ist nur eine Auslegungsregel; ein feststehender Wille geht vor, auch
    wenn er den Erben stärker beschränkt. -/
theorem feststehender_wille_geht_vor (m : Moeglichkeit614) (ls : List Moeglichkeit614) :
    auslegung614 (some m) ls = [m] := rfl

/-! ## Erlöschen (§ 615 ABGB) -/

/-- § 615 Abs 1 Satz 1: Die Ersatzerbschaft erlischt im Zweifel, sobald der eingesetzte Erbe die Erbschaft angetreten hat. -/
def ersatzerbschaftErloschen (eingesetzterHatAngetreten : Bool) (w : WilleZweifel) : Bool :=
  eingesetzterHatAngetreten && folgeImZweifel true w

/-- **Befund (§ 615 Abs 1):** Ohne Antritt erlischt sie nicht; mit Antritt im Zweifel; ein gegenteiliger Wille geht vor. -/
theorem ersatzerbschaft_erlischt_im_zweifel :
    ersatzerbschaftErloschen false .unklar = false ∧ ersatzerbschaftErloschen true .unklar = true ∧
    ersatzerbschaftErloschen true .verneint = false := by
  decide

/-- § 615 Abs 1 Satz 2: Die Nacherbschaft erlischt, wenn kein berufener Nacherbe mehr vorhanden ist (OGH RS0127621: Transmissare und Ersatznacherben
    zählen mit) oder wenn die aufschiebende Bedingung endgültig nicht eintreten kann. -/
def nacherbschaftErloschen (berufeneNacherbenVorhanden : Nat) (bedingungEndgueltigAusgefallen : Bool) : Bool :=
  berufeneNacherbenVorhanden == 0 || bedingungEndgueltigAusgefallen

/-- **Befund (§ 615 Abs 1):** Die Nacherbschaft erlischt genau dann, wenn niemand mehr berufen ist oder die Bedingung endgültig ausfällt. -/
theorem nacherbschaft_erloschen_gdw (n : Nat) (b : Bool) :
    nacherbschaftErloschen n b = true ↔ n = 0 ∨ b = true := by
  cases b <;> simp [nacherbschaftErloschen]

/-- Die Nacherbschaft ist beendet: nach § 615 Abs 1 erloschen oder einvernehmlich aufgelöst (OGH RS0012573, RS0012563). -/
def nacherbschaftBeendet (n : Nat) (bedingungAusgefallen einvernehmlichAufgeloest : Bool) : Bool :=
  nacherbschaftErloschen n bedingungAusgefallen || einvernehmlichAufgeloest

/-- **Rechtsprechung (OGH RS0012563, `ECLI:AT:OGH0002:1964:RS0012563`):** Die Substitution kann durch Übereinkommen von Vorerben und Nacherben aufgelöst
    werden, auch wenn § 615 Abs 1 keinen der beiden Gründe erfüllt. -/
theorem einvernehmlich_beendet (n : Nat) (hn : 0 < n) :
    nacherbschaftErloschen n false = false ∧ nacherbschaftBeendet n false true = true := by
  simp [nacherbschaftErloschen, nacherbschaftBeendet, Nat.pos_iff_ne_zero.mp hn]

/-! ## Übergang des Rechts des Nacherben auf seine Erben (§ 615 Abs 2 ABGB, siehe Spannungen) -/

/-- Wie der Nacherbfall bestimmt ist. -/
inductive Nacherbfall615 where
  /-- Allein der Tod des Vorerben bildet den Nacherbfall („terminisiert“, OGH RS0127623). -/
  | terminTodVorerbe
  /-- Ein ungewisses künftiges Ereignis (OGH RS0012568). -/
  | ungewissesEreignis
  /-- Die Einsetzung ist aufschiebend bedingt, etwa an die Kinderlosigkeit des Vorerben geknüpft (OGH RS0127624). -/
  | aufschiebendeBedingung
  deriving DecidableEq, Repr

/-- Wie § 615 Abs 2 gelesen wird (siehe Spannungen). -/
inductive Lesart615 where
  /-- Wortlaut: Das Recht geht im Zweifel immer auf die Erben über. -/
  | wortlaut
  /-- Rechtsprechung: bei ungewissem Ereignis muss der Bedachte den Nacherbfall erleben; bei aufschiebender Bedingung gilt § 703. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Folge für das Recht eines vor dem Nacherbfall verstorbenen Nacherben. -/
inductive Uebergang615 where
  /-- Es geht auf seine Erben über. -/
  | gehtUeber
  /-- Es geht nicht über. -/
  | gehtNichtUeber
  /-- § 615 Abs 2 trifft keine Aussage (bei aufschiebender Bedingung nach der Rechtsprechung § 703, nicht in diesem Paket). -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 615 Abs 2: Geht das Recht des vor dem Nacherbfall verstorbenen Nacherben im Zweifel auf seine Erben über? -/
def uebergang615 (les : Lesart615) (fall : Nacherbfall615) (w : WilleZweifel) : Uebergang615 :=
  let ueber (b : Bool) : Uebergang615 := if b then .gehtUeber else .gehtNichtUeber
  match les with
  | .wortlaut => ueber (folgeImZweifel true w)
  | .mitRechtsprechung =>
    match fall with
    | .terminTodVorerbe => ueber (folgeImZweifel true w)
    | .ungewissesEreignis => ueber (folgeImZweifel false w)
    | .aufschiebendeBedingung => .keineAussage

/-- **Befund (Lesarten):** Die Lesarten weichen nur ab, wenn der Nacherbfall kein reiner Tod des Vorerben ist und der Wille nicht feststeht
    (aufschiebende Bedingung) oder bei ungewissem Ereignis im Zweifel. -/
theorem lesarten_615_weichen_nur_ab (fall : Nacherbfall615) (w : WilleZweifel) :
    uebergang615 .wortlaut fall w ≠ uebergang615 .mitRechtsprechung fall w ↔
      (fall = .ungewissesEreignis ∧ w = .unklar) ∨ fall = .aufschiebendeBedingung := by
  cases fall <;> cases w <;> simp [uebergang615, folgeImZweifel]

/-- **Rechtsprechung (OGH RS0127623, `ECLI:AT:OGH0002:2011:RS0127623`):** Bei terminisierter Berufung (nur der Tod des Vorerben bildet den Nacherbfall) ist das
    Nacherbrecht im Zweifel vererblich, in beiden Lesarten. -/
theorem terminisiert_vererblich (les : Lesart615) :
    uebergang615 les .terminTodVorerbe .unklar = .gehtUeber := by
  cases les <;> rfl

/-- Nicht-Leerheit: alle drei Ausgänge, beide Lesarten. -/
theorem uebergang615_beispiele :
    uebergang615 .wortlaut .ungewissesEreignis .unklar = .gehtUeber ∧
    uebergang615 .mitRechtsprechung .ungewissesEreignis .unklar = .gehtNichtUeber ∧
    uebergang615 .mitRechtsprechung .aufschiebendeBedingung .unklar = .keineAussage ∧
    uebergang615 .mitRechtsprechung .ungewissesEreignis .bejaht = .gehtUeber := by
  decide

/-! ## Vermeintlich testierunfähige Person (§ 616 ABGB) -/

/-- § 616 Abs 1: Die Nacherbschaft für eine vermeintlich testierunfähige Person ist im Zweifel ungültig, wenn diese bei Errichtung testierfähig war. -/
def ungueltig616 (vermeintlichUnfaehig testierfaehigBeiErrichtung : Bool) (w : WilleZweifel) : Bool :=
  vermeintlichUnfaehig && testierfaehigBeiErrichtung && folgeImZweifel true w

/-- **Befund (§ 616 Abs 1):** Ungültig im Zweifel genau dann, wenn die Person vermeintlich unfähig, aber bei Errichtung testierfähig war. -/
theorem ungueltig616_gdw (v t : Bool) :
    ungueltig616 v t .unklar = true ↔ v = true ∧ t = true := by
  cases v <;> cases t <;> simp [ungueltig616, folgeImZweifel]

/-- § 616 Abs 2: Verlauf der Testierfähigkeit nach Errichtung (`true` = testierfähig) für eine tatsächlich testierunfähige Person: Besteht die
    Nacherbschaft noch? Sie erlischt im Zweifel, sobald die Person testierfähig wird, und lebt dann nicht wieder auf. -/
def besteht616 (w : WilleZweifel) (verlauf : List Bool) : Bool :=
  verlauf.all (fun f => !f) || !folgeImZweifel true w

/-- **Befund (§ 616 Abs 2 Satz 1):** Wird die Person nie testierfähig, besteht die Nacherbschaft. -/
theorem besteht_ohne_spaetere_faehigkeit (w : WilleZweifel) (n : Nat) :
    besteht616 w (List.replicate n false) = true := by
  simp [besteht616]

/-- **Befund (§ 616 Abs 2 Satz 2):** Ist sie einmal im Zweifel erloschen, lebt sie auch bei erneuter Testierunfähigkeit nicht wieder auf, gleich was vorher
    oder nachher im Verlauf steht. -/
theorem erloschen_bleibt_erloschen (vorher nachher : List Bool) :
    besteht616 .unklar (vorher ++ true :: nachher) = false := by
  simp [besteht616, folgeImZweifel, List.all_append]

/-- Nicht-Leerheit und Grenze beidseitig: Ein gegenteiliger Wille hält die Nacherbschaft aufrecht; die Reihenfolge im Verlauf ändert nichts. -/
theorem besteht616_beispiele :
    besteht616 .unklar [false, false] = true ∧ besteht616 .unklar [false, true] = false ∧
    besteht616 .unklar [true, false] = false ∧ besteht616 .verneint [false, true] = true := by
  decide

/-! ## Nacherbschaft für ein kinderloses Kind (§ 617 ABGB) -/

/-- § 617: Die einem Kind angeordnete Ersatz- oder Nacherbschaft, als es noch keine Kinder hatte, erlischt im Zweifel, wenn es später doch erbfähige
    Kinder hinterlassen hat (OGH RS0012570: Auslegungsregel). -/
def erlischt617 (angeordnetBeiKinderlosem hinterlaesstErbfaehigeKinder : Bool) (w : WilleZweifel) : Bool :=
  angeordnetBeiKinderlosem && hinterlaesstErbfaehigeKinder && folgeImZweifel true w

/-- **Befund (§ 617):** Im Zweifel erlischt sie genau, wenn sie bei Kinderlosigkeit angeordnet war und erbfähige Kinder hinterlassen werden. -/
theorem erlischt617_gdw (a h : Bool) : erlischt617 a h .unklar = true ↔ a = true ∧ h = true := by
  cases a <;> cases h <;> simp [erlischt617, folgeImZweifel]

/-- **Rechtsprechung (OGH RS0012570, `ECLI:AT:OGH0002:1958:RS0012570`):** Die Regel tritt zurück, wenn ein anderer Wille erkennbar ist. -/
theorem erlischt617_wille_geht_vor (a h : Bool) : erlischt617 a h .verneint = false := by
  cases a <;> cases h <;> rfl

end AustrianLawLean.ABGB.NacherbschaftAuslegungErloeschen
