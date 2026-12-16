import AustrianLawLean.Grundlagen.Wertung

/-!
# Eigentum an einem Baum: Stamm statt Wurzeln (§ 421 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 421 (`NOR12018148`). Das Recht des Nachbarn, eindringende Wurzeln zu entfernen und überhängende Äste abzuschneiden (§ 422), steht in `ABGB.Nachbarrecht`. Das gemeinschaftliche Eigentum nach § 361 steht in `ABGB.Miteigentum`.

Zitate:
* **§ 421 ABGB:** „Das Eigenthum eines Baumes wird nicht nach den Wurzeln, die sich in einem angränzenden Grunde verbreiten, sondern nach dem Stamme bestimmt, der aus dem Grunde hervorragt. Steht der Stamm auf den Gränzen mehrerer Eigenthümer, so ist ihnen der Baum gemein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §421" --text --anzahl 10`: 2 Treffer, beide gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0010641** (`ECLI:AT:OGH0002:1982:RS0010641`, 1 Ob 556/82 u. a.; zuletzt 16. 10. 2025, zu §§ 364, 421, 422): »Dem Grundeigentümer ist es grundsätzlich gestattet, auch an der Grenze Bäume (Sträucher) zu pflanzen. Er wird durch Zuwachs Eigentümer jener Wurzeln und Äste, die sich in oder über fremdem Grund befinden.« Der Nachbar könne nicht verlangen, dass der Eigentümer des Baumes das »Wachsenlassen von Ästen« unterlässt.
* **OGH RS0038629** (`ECLI:AT:OGH0002:1985:RS0038629`, 1 Ob 15/85, 4 Ob 222/01b; 25. 9. 2001): Dringen die Wurzeln eines Straßenbaumes in den Hauskanal des Nachbarn ein, stünden dem Hauseigentümer »wegen Rechtmäßigkeit der Baumpflanzung (§ 421 ABGB) Schadenersatzansprüche nach den §§ 1295 ff ABGB« nicht zu. Die Schadensfolgen gehören zum Nachbarrecht und sind hier nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 421 Satz 1 sagt, wie das Eigentum „am Baum“ bestimmt wird, aber nicht, wem die Wurzeln und Äste gehören, die in fremden Grund oder über ihn reichen. RS0010641 nimmt an, der Baumeigentümer werde Eigentümer dieser Teile »durch Zuwachs«. Das Modell bestimmt nur das Eigentum am Baum (`baumEigentum`); die Eigentumsfrage für die hinüberreichenden Teile ist nicht modelliert.
* § 421 Satz 2 sagt, der Baum sei den Eigentümern „gemein“, nennt aber keine Anteile. Das Modell nennt die beteiligten Eigentümer, nicht ihre Anteile (siehe `ABGB.Miteigentum` für die Anteilsregeln).
* „Stamm“ und „aus dem Grunde hervorragt“ sind Tatsachenbegriffe; der Ort, an dem der Stamm aus dem Boden tritt, ist Eingabe des Modells (`stammGruende`). Wie bei einem mehrstämmigen Baum oder einem Stamm, der erst über dem Boden gabelt, zu zählen ist, sagt der Wortlaut nicht.

## Befunde

* **Nur der Stamm zählt (`wurzeln_ohne_einfluss`):** Wohin sich die Wurzeln ausbreiten, ändert das Eigentum am Baum nie.
* **Ein Grund, ein Eigentümer (`stamm_auf_einem_grund`):** Steht der Stamm auf dem Grund eines einzigen Eigentümers, gehört ihm der Baum allein, auch wenn die Wurzeln unter Nachbargründen liegen und die Krone darüberhängt.
* **Grenzbaum ist gemeinsam (`grenzbaum_gemein`):** Steht der Stamm auf den Grenzen mehrerer Eigentümer, ist ihnen der Baum gemein.
* **Kein Stamm, kein Ergebnis (`ohne_stamm_nicht_bestimmt`):** Ist kein Grund angegeben, auf dem der Stamm steht, trifft § 421 keine Aussage (`Baumeigentum.unbestimmt`, nicht „niemand“).

**Annahmen:** Die Eigentümer sind Werte eines beliebigen Typs mit Gleichheit; die Eingabe nennt die Eigentümer der Gründe, auf denen der Stamm steht (ein Eintrag oder mehrere, ohne Wiederholung). Dass es sich um einen Baum im Sinn des Gesetzes handelt, ist nicht geprüft.

## Nicht modelliert

Die Rechte des Nachbarn an eindringenden Wurzeln und überhängenden Ästen und die Kostentragung (§ 422, `ABGB.Nachbarrecht`), das Eigentum an den hinüberreichenden Wurzeln und Ästen (RS0010641), Schadenersatz wegen Wurzelschäden (RS0038629), die Anteile am gemeinsamen Baum, Baumschutzvorschriften.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 421 ABGB, OGH RS0010641, RS0038629 | `wurzeln_ohne_einfluss`, `stamm_auf_einem_grund`, `grenzbaum_gemein`, `ohne_stamm_nicht_bestimmt`

namespace AustrianLawLean.ABGB.BaumEigentum

/-- Wem gehört der Baum nach § 421? -/
inductive Baumeigentum (E : Type) where
  /-- Kein Grund angegeben, auf dem der Stamm steht: § 421 sagt dazu nichts. -/
  | unbestimmt
  /-- § 421 Satz 1: Der Baum gehört dem Eigentümer des Grundes, aus dem der Stamm hervorragt. -/
  | allein (eigentuemer : E)
  /-- § 421 Satz 2: Der Stamm steht auf den Grenzen mehrerer Eigentümer, der Baum ist ihnen gemein. -/
  | gemein (eigentuemer : List E)
  deriving DecidableEq, Repr

/-- § 421: Das Eigentum am Baum richtet sich nach dem Stamm, nicht nach den Wurzeln. `stammGruende`: die Eigentümer der Gründe, auf denen der Stamm steht (ein Eintrag: Stamm auf einem Grund; mehrere: Stamm auf der Grenze); `wurzelGruende`: die Eigentümer der Gründe, in die sich die Wurzeln ausbreiten (hat keinen Einfluss). -/
def baumEigentum {E : Type} (stammGruende : List E) (_wurzelGruende : List E) : Baumeigentum E :=
  match stammGruende with
  | [] => .unbestimmt
  | [e] => .allein e
  | e :: f :: rest => .gemein (e :: f :: rest)

/-- **Befund (§ 421 Satz 1, „nicht nach den Wurzeln“):** Die Wurzeln ändern das Eigentum am Baum nie. -/
theorem wurzeln_ohne_einfluss {E : Type} (s w w' : List E) : baumEigentum s w = baumEigentum s w' := by
  cases s with
  | nil => rfl
  | cons e t => cases t <;> rfl

/-- **Befund (§ 421 Satz 1):** Steht der Stamm auf dem Grund eines einzigen Eigentümers, gehört ihm der Baum allein, wohin die Wurzeln auch reichen. -/
theorem stamm_auf_einem_grund {E : Type} (e : E) (w : List E) : baumEigentum [e] w = .allein e := rfl

/-- **Befund (§ 421 Satz 2):** Steht der Stamm auf den Grenzen mehrerer Eigentümer, ist der Baum allen gemein. -/
theorem grenzbaum_gemein {E : Type} (e f : E) (rest w : List E) :
    baumEigentum (e :: f :: rest) w = .gemein (e :: f :: rest) := rfl

/-- **Befund (Annahme):** Ohne Angabe eines Grundes für den Stamm bleibt das Ergebnis unbestimmt (und ist nicht „niemand“ oder „der Nachbar“). -/
theorem ohne_stamm_nicht_bestimmt {E : Type} (w : List E) : baumEigentum ([] : List E) w = .unbestimmt := rfl

/-- **Befund (§ 421 Satz 2):** Ein gemeinsamer Baum hat mindestens zwei Eigentümer: Sobald das Ergebnis `gemein` ist, nennt es mindestens zwei Eigentümer. -/
theorem gemein_hat_mindestens_zwei {E : Type} (s w l : List E) (h : baumEigentum s w = .gemein l) : 2 ≤ l.length := by
  cases s with
  | nil => simp [baumEigentum] at h
  | cons e t =>
    cases t with
    | nil => simp [baumEigentum] at h
    | cons f rest =>
      simp only [baumEigentum, Baumeigentum.gemein.injEq] at h
      subst h
      simp

/-- Nicht-Leerheit mit Zahlen als Eigentümern: Der Stamm steht auf Grund 1, die Wurzeln reichen in Grund 2 (Baum gehört 1 allein); der Stamm steht auf den Gründen 1 und 2 (Baum gemein); kein Grund angegeben (unbestimmt). -/
theorem beispiel_baum :
    baumEigentum [1] [2] = Baumeigentum.allein (1 : Nat) ∧
    baumEigentum [1, 2] ([] : List Nat) = .gemein [1, 2] ∧
    baumEigentum ([] : List Nat) [1] = .unbestimmt ∧
    baumEigentum [2] [1] ≠ baumEigentum [1] [2] := by decide

end AustrianLawLean.ABGB.BaumEigentum
