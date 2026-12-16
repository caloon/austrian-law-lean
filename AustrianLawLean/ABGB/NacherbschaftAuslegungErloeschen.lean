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
* § 616 Abs 2 Satz 2 „lebt nicht wieder auf“: Der Satz hat kein eigenes „im Zweifel“; das Modell liest ihn als Folge des Satzes 1 und damit ebenfalls im Zweifel.
* § 615 Abs 1 und § 616, die Folge im Zweifel (erlischt, ungültig): Der Wortlaut sagt nur, wann die Folge eintritt; ob sie ohne die genannten Voraussetzungen aus anderen Gründen eintritt, sagt er nicht. Das Modell gibt dafür keine Aussage (`none`), nicht „besteht fort“ oder „gültig“.
* § 617 „erbfähige Kinder“, „später“: Der Wortlaut nennt keinen Zeitpunkt der Erbfähigkeit; RS0012519 stellt auf den Tod des eingesetzten Kindes ab. Das Modell nimmt als Eingabe, ob erbfähige Kinder hinterlassen werden.
* § 617 „seinem Kind“: Der Wortlaut verlangt, dass die Ersatz- oder Nacherbschaft für ein Kind des letztwillig Verfügenden angeordnet wurde; das Modell nimmt das als Eingabe (Wahlkinder: RS0048793, alte Rechtslage, nicht modelliert). Trifft es nicht zu, gibt das Modell keine Aussage.

## Befunde

* **§ 614: Aus den möglichen Auslegungen gilt die, die die Freiheit des Erben am wenigsten einschränkt (`freieste_minimal`, `freieste_nicht_leer`); bei Zweifel zwischen Ersatz- und Nacherbschaft bleibt es bei der Ersatzerbschaft (`zweifel_nacherbschaft_oder_ersatz`); der Überrest geht der vollen Nacherbschaft vor (`ueberrest_vor_voll`); ein feststehender Wille geht vor (`feststehender_wille_geht_vor`).**
* **§ 615 Abs 1: Die Ersatzerbschaft erlischt im Zweifel mit dem Antritt des Erben, ohne Antritt trifft Satz 1 keine Aussage (`ersatzerbschaft_erlischt_im_zweifel`); die Nacherbschaft erlischt, wenn kein berufener Nacherbe mehr vorhanden ist oder die aufschiebende Bedingung endgültig ausfällt (`nacherbschaft_erlischt_aus_den_gruenden`); liegt keiner der beiden Gründe vor, trifft der Wortlaut keine Aussage (`ohne_grund_keine_aussage`); sie endet auch durch Übereinkommen (`einvernehmlich_beendet`).**
* **§ 615 Abs 2: Das Recht des Nacherben geht im Zweifel auf seine Erben über; bei einem ungewissen Ereignis im Zweifel nicht (`uebergang615_beispiele`); die Lesarten weichen nur dort und bei der aufschiebenden Bedingung ab (`lesarten_615_weichen_nur_ab`).**
* **§ 616: Die Nacherbschaft für eine vermeintlich testierunfähige Person ist im Zweifel ungültig, wenn sie bei Errichtung testierfähig war (`ungueltig616_im_zweifel`, `ungueltig616_ohne_voraussetzung`); die für eine tatsächlich Testierunfähige erlischt im Zweifel mit späterer Testierfähigkeit und lebt nicht wieder auf (`erloschen_bleibt_erloschen`); wird die Person nie testierfähig, trifft Abs 2 keine Aussage (`ohne_spaetere_faehigkeit_keine_aussage`).**
* **§ 617: Die für ein kinderloses Kind des Verfügenden angeordnete Ersatz- oder Nacherbschaft erlischt im Zweifel, wenn es erbfähige Kinder hinterlässt (`erlischt617_im_zweifel`); fehlt eine Voraussetzung, trifft § 617 keine Aussage (`erlischt617_ohne_voraussetzung`).**

**Annahmen:** (1) Die Liste der möglichen Auslegungen, ob der eingesetzte Erbe angetreten hat, die Zahl der berufenen Nacherben, der Fall des Nacherbfalls, die spätere Testierfähigkeit und ob erbfähige Kinder hinterlassen wurden, sind Tatsachen und Eingaben ohne Voreinstellung. (2) „Im Zweifel“ folgt der Zweifelsregel aus `ABGB.ErsatzerbschaftRegeln` (ein feststehender Wille geht vor; der Wille wird auf die Rechtsfolge bezogen, die die Funktion mit `true` oder als „geht über“ ausweist: erlischt, ungültig, geht über). (3) Der Nacherbe stirbt vor dem Nacherbfall (nur dann stellt sich die Frage des § 615 Abs 2). (4) Der Rang einer Auslegung nach der Beschränkung steht oben bei den Wortlautfragen; er folgt dem Wortlaut „am wenigsten eingeschränkt“ und den Regeln des § 613, nicht einer eigenen Aussage der Rechtsprechung. (5) Der Ausgang `none` heißt: Die Vorschrift trifft keine Aussage; ohne die genannten Voraussetzungen wird nicht auf „besteht fort“ geschlossen.

## Nicht modelliert

* § 614: Die Auslegung im Einzelfall, das Verlassenschaftsverfahren (RS0006601, RS0006035, RS0087085), die Auslegungsregel des § 681 (RS0012550).
* § 615: Zuständigkeit der Substitutionsbehörde, Grundbuch, Löschung (RS0007570, RS0130064, RS0127620, RS0127622); das Eintrittsrecht der Erben (§ 537); die Bedingungen (§§ 703, 705).
* § 616: Die Feststellung der Testierunfähigkeit (§§ 566 bis 568: `ABGB.Testierfaehigkeit`); keine Rechtsprechung abgefragt gefunden (0 Treffer).
* § 617: Wahlkinder (RS0048793, alte Rechtslage), Beweis des abweichenden Willens; ob das Kind ein Kind des Verfügenden ist, ist nur eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 614 bis 617 ABGB, OGH RS0012568, RS0127623, RS0127624 | `freieste_minimal`, `lesarten_615_weichen_nur_ab`, `ungueltig616_im_zweifel`, `erlischt617_im_zweifel`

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

/-- § 615 Abs 1 Satz 1: Die Ersatzerbschaft erlischt im Zweifel (`true`: sie erlischt), sobald der eingesetzte Erbe die Erbschaft angetreten hat; `w` ist der
    Wille, dass sie dann erlischt. Ohne Antritt trifft Satz 1 keine Aussage (`none`). -/
def ersatzerbschaftErloschen (eingesetzterHatAngetreten : Bool) (w : WilleZweifel) : Option Bool :=
  if eingesetzterHatAngetreten then some (folgeImZweifel true w) else none

/-- **Befund (§ 615 Abs 1):** Ohne Antritt keine Aussage; mit Antritt erlischt sie im Zweifel; ein gegenteiliger Wille geht vor. -/
theorem ersatzerbschaft_erlischt_im_zweifel :
    ersatzerbschaftErloschen false .unklar = none ∧ ersatzerbschaftErloschen true .unklar = some true ∧
    ersatzerbschaftErloschen true .gegenFolge = some false := by
  decide

/-- § 615 Abs 1 Satz 2: Die Nacherbschaft erlischt (`some true`), wenn kein berufener Nacherbe mehr vorhanden ist (OGH RS0127621: Transmissare und Ersatznacherben
    zählen mit) oder wenn die aufschiebende Bedingung endgültig nicht eintreten kann. Liegt keiner der beiden Gründe vor, trifft Satz 2 keine Aussage (`none`):
    Andere Auflösungsgründe bleiben zulässig (OGH RS0012573). -/
def nacherbschaftErloschen (berufeneNacherbenVorhanden : Nat) (bedingungEndgueltigAusgefallen : Bool) : Option Bool :=
  if berufeneNacherbenVorhanden == 0 || bedingungEndgueltigAusgefallen then some true else none

/-- **Befund (§ 615 Abs 1 Satz 2):** Das Modell leitet das Erlöschen genau aus diesen beiden Gründen ab: niemand mehr berufen oder Bedingung endgültig
    ausgefallen. -/
theorem nacherbschaft_erlischt_aus_den_gruenden (n : Nat) (b : Bool) :
    nacherbschaftErloschen n b = some true ↔ n = 0 ∨ b = true := by
  cases b <;> simp [nacherbschaftErloschen]

/-- **Befund (§ 615 Abs 1 Satz 2):** Ist jemand berufen und die Bedingung nicht ausgefallen, trifft der Wortlaut keine Aussage (kein „besteht fort“). -/
theorem ohne_grund_keine_aussage (n : Nat) (hn : 0 < n) : nacherbschaftErloschen n false = none := by
  simp [nacherbschaftErloschen, Nat.pos_iff_ne_zero.mp hn]

/-- Die Nacherbschaft ist beendet (`some true`): nach § 615 Abs 1 erloschen oder einvernehmlich aufgelöst (OGH RS0012573, RS0012563). Sonst keine Aussage. -/
def nacherbschaftBeendet (n : Nat) (bedingungAusgefallen einvernehmlichAufgeloest : Bool) : Option Bool :=
  if einvernehmlichAufgeloest then some true else nacherbschaftErloschen n bedingungAusgefallen

/-- **Rechtsprechung (OGH RS0012563, `ECLI:AT:OGH0002:1964:RS0012563`):** Die Substitution kann durch Übereinkommen von Vorerben und Nacherben aufgelöst
    werden, auch wenn § 615 Abs 1 keinen der beiden Gründe erfüllt. -/
theorem einvernehmlich_beendet (n : Nat) (hn : 0 < n) :
    nacherbschaftErloschen n false = none ∧ nacherbschaftBeendet n false true = some true := by
  simp [nacherbschaftErloschen, nacherbschaftBeendet, Nat.pos_iff_ne_zero.mp hn]

/-- **Befund (§ 615 Abs 1):** Ohne Übereinkommen ist die Nacherbschaft genau dann als beendet ableitbar, wenn § 615 Abs 1 Satz 2 sie erlöschen lässt. -/
theorem beendet_ohne_uebereinkommen (n : Nat) (b : Bool) :
    nacherbschaftBeendet n b false = nacherbschaftErloschen n b := by
  simp [nacherbschaftBeendet]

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

/-- § 615 Abs 2: Geht das Recht des vor dem Nacherbfall verstorbenen Nacherben im Zweifel auf seine Erben über (`gehtUeber` = `true`)? `w` ist der Wille, dass
    das Recht auf die Erben übergeht. Bei ungewissem Ereignis spricht die Vermutung nach der Rechtsprechung (RS0012568) dagegen. Bei aufschiebender Bedingung gibt die Rechtsprechung (RS0127624, § 703) keine Aussage; das Modell gibt sie in jedem `w`, auch bei feststehendem Willen, weil die Bedingung nach § 703 beurteilt wird, der nicht in diesem Paket liegt. -/
def uebergang615 (les : Lesart615) (fall : Nacherbfall615) (w : WilleZweifel) : Uebergang615 :=
  let ueber (b : Bool) : Uebergang615 := if b then .gehtUeber else .gehtNichtUeber
  match les with
  | .wortlaut => ueber (folgeImZweifel true w)
  | .mitRechtsprechung =>
    match fall with
    | .terminTodVorerbe => ueber (folgeImZweifel true w)
    | .ungewissesEreignis => ueber (folgeImZweifel false w)
    | .aufschiebendeBedingung => .keineAussage

/-- **Befund (Lesarten):** Die Lesarten weichen nur ab bei ungewissem Ereignis ohne feststehenden Willen (`unklar`) und bei der
    aufschiebenden Bedingung (dort in jedem `w`). -/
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
    uebergang615 .mitRechtsprechung .ungewissesEreignis .fuerFolge = .gehtUeber := by
  decide

/-! ## Vermeintlich testierunfähige Person (§ 616 ABGB) -/

/-- § 616 Abs 1: Die Nacherbschaft für eine vermeintlich testierunfähige Person ist im Zweifel ungültig (`true`), wenn diese bei Errichtung testierfähig war;
    `w` ist der Wille, dass sie ungültig sein soll. Fehlt eine der beiden Voraussetzungen, trifft Abs 1 keine Aussage (`none`). -/
def ungueltig616 (vermeintlichUnfaehig testierfaehigBeiErrichtung : Bool) (w : WilleZweifel) : Option Bool :=
  if vermeintlichUnfaehig && testierfaehigBeiErrichtung then some (folgeImZweifel true w) else none

/-- **Befund (§ 616 Abs 1):** Im Zweifel ungültig, wenn die Person vermeintlich unfähig, aber bei Errichtung testierfähig war. -/
theorem ungueltig616_im_zweifel : ungueltig616 true true .unklar = some true ∧ ungueltig616 true true .gegenFolge = some false := by
  decide

/-- **Befund (§ 616 Abs 1):** Fehlt eine Voraussetzung, trifft Abs 1 keine Aussage (nicht „gültig“). -/
theorem ungueltig616_ohne_voraussetzung (v t : Bool) (w : WilleZweifel) (h : v = false ∨ t = false) : ungueltig616 v t w = none := by
  rcases h with h | h <;> simp [ungueltig616, h]

/-- § 616 Abs 2: Verlauf der Testierfähigkeit nach Errichtung (`true` = testierfähig) für eine tatsächlich testierunfähige Person: Erlischt die Nacherbschaft
    (`true`)? Sie erlischt im Zweifel, sobald die Person testierfähig wird, und lebt dann nicht wieder auf; `w` ist der Wille, dass sie erlischt. Wird die Person
    nie testierfähig, trifft Abs 2 keine Aussage (`none`). -/
def erlischt616 (w : WilleZweifel) (verlauf : List Bool) : Option Bool :=
  if verlauf.any id then some (folgeImZweifel true w) else none

/-- **Befund (§ 616 Abs 2 Satz 1):** Wird die Person nie testierfähig, trifft Abs 2 keine Aussage. -/
theorem ohne_spaetere_faehigkeit_keine_aussage (w : WilleZweifel) (n : Nat) :
    erlischt616 w (List.replicate n false) = none := by
  simp [erlischt616]

/-- **Befund (§ 616 Abs 2 Satz 2):** Ist sie einmal im Zweifel erloschen, lebt sie auch bei erneuter Testierunfähigkeit nicht wieder auf, gleich was vorher
    oder nachher im Verlauf steht. -/
theorem erloschen_bleibt_erloschen (vorher nachher : List Bool) :
    erlischt616 .unklar (vorher ++ true :: nachher) = some true := by
  simp [erlischt616, folgeImZweifel, List.any_append]

/-- Nicht-Leerheit und Grenze beidseitig: Ein gegenteiliger Wille hält die Nacherbschaft aufrecht; die Reihenfolge im Verlauf ändert nichts. -/
theorem erlischt616_beispiele :
    erlischt616 .unklar [false, false] = none ∧ erlischt616 .unklar [false, true] = some true ∧
    erlischt616 .unklar [true, false] = some true ∧ erlischt616 .gegenFolge [false, true] = some false := by
  decide

/-! ## Nacherbschaft für ein kinderloses Kind (§ 617 ABGB) -/

/-- § 617: Die einem Kind des Verfügenden angeordnete Ersatz- oder Nacherbschaft, als es noch keine Kinder hatte, erlischt im Zweifel (`true`), wenn es später
    doch erbfähige Kinder hinterlassen hat (OGH RS0012570: Auslegungsregel); `w` ist der Wille, dass sie erlischt. Fehlt eine Voraussetzung (auch: die Anordnung
    galt nicht dem Kind des Verfügenden), trifft § 617 keine Aussage (`none`). -/
def erlischt617 (fuerKindDesVerfuegenden angeordnetBeiKinderlosem hinterlaesstErbfaehigeKinder : Bool) (w : WilleZweifel) : Option Bool :=
  if fuerKindDesVerfuegenden && angeordnetBeiKinderlosem && hinterlaesstErbfaehigeKinder then some (folgeImZweifel true w) else none

/-- **Befund (§ 617):** Im Zweifel erlischt sie genau dann (als Ableitung des Modells), wenn sie einem Kind des Verfügenden bei Kinderlosigkeit angeordnet war und
    erbfähige Kinder hinterlassen werden. -/
theorem erlischt617_im_zweifel (k a h : Bool) :
    erlischt617 k a h .unklar = some true ↔ k = true ∧ a = true ∧ h = true := by
  cases k <;> cases a <;> cases h <;> simp [erlischt617, folgeImZweifel]

/-- **Befund (§ 617):** Fehlt eine Voraussetzung (Kind des Verfügenden, Anordnung bei Kinderlosigkeit, erbfähige Kinder), trifft § 617 keine Aussage. -/
theorem erlischt617_ohne_voraussetzung (k a h : Bool) (w : WilleZweifel) (hf : k = false ∨ a = false ∨ h = false) :
    erlischt617 k a h w = none := by
  rcases hf with hf | hf | hf <;> simp [erlischt617, hf]

/-- **Rechtsprechung (OGH RS0012570, `ECLI:AT:OGH0002:1958:RS0012570`):** Die Regel tritt zurück, wenn ein anderer Wille erkennbar ist. -/
theorem erlischt617_wille_geht_vor : erlischt617 true true true .gegenFolge = some false := by
  decide

/-- Nicht-Leerheit: alle Ausgänge. -/
theorem erlischt617_beispiele :
    erlischt617 true true true .unklar = some true ∧ erlischt617 false true true .unklar = none ∧
    erlischt617 true false true .unklar = none ∧ erlischt617 true true false .unklar = none := by
  decide


end AustrianLawLean.ABGB.NacherbschaftAuslegungErloeschen
