import AustrianLawLean.Grundlagen.Wertung

/-!
# Hoffnungskauf und Kux (§§ 1275 bis 1277 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Neunundzwanzigstes Hauptstück, Abschnitt „Hoffnungskauf“:
§ 1275 (`NOR12019017`), § 1276 (`NOR12019018`), § 1277 (`NOR12019019`, „insbesondere eines Kuxes“). Der Begriff des Glücksvertrags steht in `ABGB.Gluecksvertrag`, der Ausschluss der Verkürzung über die Hälfte in § 1268 ebenda.

Zitate:
* **§ 1275 ABGB:** „Wer für ein bestimmtes Maß von einem künftigen Erträgnisse einen verhältnißmäßigen Preis verspricht, schließt einen ordentlichen Kaufvertrag.“
* **§ 1276 ABGB:** „Wer die künftigen Nutzungen einer Sache in Pausch und Bogen; oder wer die Hoffnung derselben in einem bestimmten Preise kauft, errichtet einen Glücksvertrag; er trägt die Gefahr der ganz vereitelten Erwartung; es gebühren ihm aber auch alle ordentliche erzielte Nutzungen.“
* **§ 1277 ABGB:** „Der Antheil an einem Bergwerke heißt Kux. Der Kauf eines Kuxes gehört zu den gewagten Verträgen. Der Verkäufer haftet nur für die Richtigkeit des Kuxes, und der Käufer hat sich nach den Gesetzen über den Bergbau zu benehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1275 (1 Treffer), § 1276 (4 Treffer): alle gelesen; § 1277 (0 Treffer). Nicht abgefragt: VwGH und VfGH.
* **§ 1276, OGH RS0024837** (`ECLI:AT:OGH0002:1966:RS0024837`, 1 Entscheidung, 8Ob314/66, 20. 12. 1966): »‚Gehoffte Sache‘ ist nur eine solche Sache, ‚die noch zu erwarten steht‘, dh also eine Sache, die im Zeitpunkte des Vertragsabschlusses noch nicht vorhanden ist, sondern erst in Zukunft entstehen soll, wie die künftigen Nutzungen einer Sache (§ 1276 ABGB), nicht aber zB ein bestimmtes, dem ungefähren Flächeninhalt nach bekanntes Grundstück, mit dessen Erwerb der Verkäufer rechnet.« Das Modell führt es als Merkmal `kuenftig`.
* **§ 1276, OGH RS0025422** (`ECLI:AT:OGH0002:1950:RS0025422`, 1950): »Im Abschluß eines anfechtbaren Vertrages liegt deshalb allein noch kein Hoffnungskauf.« **RS0024873** (`ECLI:AT:OGH0002:1927:RS0024873`, 1927): Ein Abbauvertrag, mit dem der Berechtigte gegen einen einmaligen Preis das Recht auf Gewinnung von Bodenschätzen auf so lange erwirbt, als ihm die Gewinnung ersprießlich erscheint, sei nach den Regeln des Hoffnungskaufes zu beurteilen. **RS0025175** (Abbaupflicht bei Abbauverträgen, Magnesit): gelesen, nicht modelliert.
* **§ 1275, OGH RS0023623** (13Os83/74, 12. 9. 1974): strafrechtliche Aufrechnung, § 1275 nur als Anmerkung der Fundstelle; keine Aussage zu § 1275. Nicht modelliert.

## Spannungen

Wortlaut und Rechtsprechung stehen zu §§ 1275 bis 1277 in keinem nachweisbaren Widerspruch; es gibt keine `###`-Einträge.

**Wortlautfragen, die das Modell offenlässt:**
* § 1275 sagt „für ein bestimmtes Maß von einem künftigen Erträgnisse einen verhältnißmäßigen Preis“; wie sich „verhältnißmäßig“ zum Maß verhält (genau proportional oder nur ungefähr), sagt der Wortlaut nicht; das Modell fragt nur, ob der Preis nach dem Maß bestimmt ist.
* § 1275 sagt „ordentlichen Kaufvertrag“; welche Regeln des Kaufs das im Einzelnen sind, sagt der Paragraph nicht. Zum Fall, dass das künftige Erträgnis ganz ausbleibt, sagt § 1275 nichts; § 1276 regelt die Gefahr nur für den Pauschal- und den Hoffnungskauf.
* § 1276 sagt „in Pausch und Bogen“ und „die Hoffnung derselben in einem bestimmten Preise“; ob die zweite Alternative etwas anderes als die erste bedeutet, sagt der Wortlaut nicht; das Modell behandelt beide gleich.
* § 1276 sagt „alle ordentliche erzielte Nutzungen“; wie die außerordentlichen Nutzungen zugeordnet werden, sagt der Wortlaut nicht. Das Modell kennt nur die ordentlichen.
* § 1276 sagt „ganz vereitelten Erwartung“; ob eine nur teilweise vereitelte Erwartung dem Käufer ebenfalls zur Last fällt, sagt der Wortlaut nicht ausdrücklich. Das Modell rechnet den Saldo aus Nutzungen minus Preis und entscheidet damit nicht, ob der Käufer bei Teilausfall Rechtsbehelfe hat.
* § 1277 sagt „haftet nur für die Richtigkeit des Kuxes“; was „Richtigkeit des Kuxes“ umfasst, sagt der Wortlaut nicht, und zu § 1277 gibt es im RIS keine Rechtssätze (0 Treffer).

## Befunde

* **§ 1275: Wer für ein bestimmtes Maß von einem künftigen Erträgnis einen nach dem Maß bestimmten Preis verspricht, schließt einen ordentlichen Kaufvertrag (`kaufart_beispiele`).**
* **§ 1276: Wer die künftigen Nutzungen pauschal oder die Hoffnung darauf zu einem bestimmten Preis kauft, schließt einen Glücksvertrag; ist die Sache nicht künftig, ist § 1276 nicht erfasst (`kaufart_beispiele`).**
* **§ 1276: Der Käufer trägt die Gefahr der ganz vereitelten Erwartung: Bleiben die Nutzungen ganz aus, verliert er den ganzen Preis (`vereitelt_verlust_preis`); ihm gebühren alle ordentlich erzielten Nutzungen (`kaeufer_erhaelt_alles`); der Saldo wächst mit den Nutzungen und fällt mit dem Preis (`saldo_monoton`).**
* **§ 1275 gegen § 1276: Beim ordentlichen Kauf nach dem Maß ist der Preis bei ausbleibendem Erträgnis null (`preis_nach_mass_null`); der Hoffnungskauf kennt das nicht.**
* **§ 1277: Nur zitiert (Verweis auf das Bergrecht).**

**Annahmen:** (1) Die Tatsachen (Preisart, künftige Nutzung, Beträge in ganzen Cent, Maße in ganzen Einheiten) sind Eingaben ohne Voreinstellung. (2) `Preisart.nachMass` bildet § 1275, `Preisart.pauschal` und `Preisart.fuerHoffnung` bilden § 1276 ab. (3) Die Nutzungen sind als erzielter Geldwert gerechnet. (4) Das „bestimmte Maß“ des § 1275 liest das Modell als das tatsächlich erzielte Maß; der Preis ist dann Preis je Einheit mal Maß (`preisNachMass`). Ob das „bestimmte Maß“ stattdessen das vereinbarte Maß ist, sagt der Wortlaut nicht; `preis_nach_mass_null` gilt nur unter der ersten Lesart.

## Nicht modelliert

* § 1277 (Kux): Begriffsbestimmung, Einordnung als „gewagter Vertrag“ und Verweis auf die Gesetze über den Bergbau; keine zu berechnende Rechtsfolge, deshalb nur zitiert. Der Paragraph gilt dennoch als erfasst.
* Die Bergbaugesetze selbst, die Abbaupflicht bei Abbauverträgen (RS0025175), die Einordnung eines Abbauvertrags nach RS0024873, die Anfechtbarkeit des Vertrags (RS0025422).
* Die Verkürzung über die Hälfte beim Hoffnungskauf (§ 1268, siehe `ABGB.Gluecksvertrag`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1275–1277 ABGB, OGH RS0024837 | `kaufart_beispiele`, `vereitelt_verlust_preis`, `saldo_monoton`, `preis_nach_mass_null`

namespace AustrianLawLean.ABGB.Hoffnungskauf

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Die Preisart und die Kaufart (§§ 1275, 1276 ABGB) -/

/-- Wie der Preis für das künftige Erträgnis bestimmt ist. -/
inductive Preisart where
  /-- Für ein bestimmtes Maß ein verhältnismäßiger Preis (§ 1275). -/
  | nachMass
  /-- Die künftigen Nutzungen in Pausch und Bogen (§ 1276). -/
  | pauschal
  /-- Die Hoffnung darauf in einem bestimmten Preis (§ 1276). -/
  | fuerHoffnung
  deriving DecidableEq, Repr

/-- Art des Vertrags. -/
inductive Kaufart where
  /-- Ordentlicher Kaufvertrag (§ 1275). -/
  | ordentlicherKauf
  /-- Glücksvertrag, Hoffnungskauf (§ 1276). -/
  | gluecksvertrag
  /-- § 1276 erfasst den Fall nicht, weil die Sache nicht künftig ist (RS0024837). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- §§ 1275, 1276 mit RS0024837: Kauf für ein bestimmtes Maß zu verhältnismäßigem Preis ist ein ordentlicher Kauf; der Kauf der künftigen Nutzungen in Pausch und Bogen oder der Hoffnung darauf zu einem bestimmten Preis ist ein Glücksvertrag, sofern die Sache künftig ist. -/
def kaufart (preis : Preisart) (kuenftig : Bool) : Kaufart :=
  match preis with
  | .nachMass => .ordentlicherKauf
  | .pauschal => if kuenftig then .gluecksvertrag else .nichtErfasst
  | .fuerHoffnung => if kuenftig then .gluecksvertrag else .nichtErfasst

/-- **Beispiel (§§ 1275, 1276, alle Ausgänge):** Nach dem Maß: ordentlicher Kauf; pauschal oder für die Hoffnung bei künftiger Sache: Glücksvertrag; bei nicht künftiger Sache nicht erfasst. -/
theorem kaufart_beispiele :
    kaufart .nachMass true = .ordentlicherKauf ∧ kaufart .nachMass false = .ordentlicherKauf ∧
    kaufart .pauschal true = .gluecksvertrag ∧ kaufart .fuerHoffnung true = .gluecksvertrag ∧
    kaufart .pauschal false = .nichtErfasst ∧ kaufart .fuerHoffnung false = .nichtErfasst := by
  decide

/-- **Befund (§ 1276):** Ein Glücksvertrag liegt nur bei Pauschal- oder Hoffnungskauf einer künftigen Sache vor. -/
theorem gluecksvertrag_nur_wenn (p : Preisart) (k : Bool) (h : kaufart p k = .gluecksvertrag) :
    p ≠ .nachMass ∧ k = true := by
  cases p <;> cases k <;> simp_all [kaufart]

/-! ## Gefahr und Nutzungen (§ 1276 ABGB) -/

/-- § 1276: Der Käufer erhält alle ordentlich erzielten Nutzungen (Cent) und trägt die Gefahr der ganz vereitelten Erwartung: sein Saldo ist die Summe der ordentlichen Nutzungen minus Preis. -/
def kaeuferSaldo (preis ordentlicheNutzungen : Nat) : Int := (ordentlicheNutzungen : Int) - preis

/-- § 1276: Die dem Käufer gebührenden Nutzungen sind alle ordentlich erzielten. -/
def kaeuferNutzungen (ordentlicheNutzungen : Nat) : Nat := ordentlicheNutzungen

/-- **Befund (§ 1276):** Bleiben die Nutzungen ganz aus, verliert der Käufer den ganzen Preis. -/
theorem vereitelt_verlust_preis (preis : Nat) : kaeuferSaldo preis 0 = -(preis : Int) := by
  simp [kaeuferSaldo]

/-- **Befund (§ 1276):** Dem Käufer gebühren alle ordentlich erzielten Nutzungen. -/
theorem kaeufer_erhaelt_alles (n : Nat) : kaeuferNutzungen n = n := rfl

/-- **Befund (§ 1276):** Der Saldo wächst mit den Nutzungen und fällt mit dem Preis. -/
theorem saldo_monoton (p p' n n' : Nat) (hp : p' ≤ p) (hn : n ≤ n') :
    kaeuferSaldo p n ≤ kaeuferSaldo p' n' := by
  simp only [kaeuferSaldo]
  omega

/-- **Beispiel (§ 1276):** Preis 1 000 Cent: Nutzungen 0 Cent ergeben −1 000, Nutzungen 1 000 Cent ergeben 0 (Grenze), Nutzungen 1 500 Cent ergeben 500. -/
theorem saldo_beispiele :
    kaeuferSaldo 1000 0 = -1000 ∧ kaeuferSaldo 1000 1000 = 0 ∧ kaeuferSaldo 1000 1500 = 500 := by
  decide

/-! ## Der Preis nach dem Maß (§ 1275 ABGB) -/

/-- § 1275: Beim Kauf für ein bestimmtes Maß ist der Preis dem Maß verhältnismäßig: Preis je Einheit mal Maß. -/
def preisNachMass (preisJeEinheit mass : Nat) : Nat := preisJeEinheit * mass

/-- **Befund (§ 1275 gegen § 1276):** Fällt das Erträgnis ganz aus (Maß null), ist der Preis nach dem Maß null; der Pauschalpreis (§ 1276) bleibt dagegen geschuldet. -/
theorem preis_nach_mass_null (p : Nat) : preisNachMass p 0 = 0 := by
  simp [preisNachMass]

end AustrianLawLean.ABGB.Hoffnungskauf
