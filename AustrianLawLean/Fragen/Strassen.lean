import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.OoeStrG.Bauabstand
import AustrianLawLean.KtnStrG.Bauabstand
import AustrianLawLean.StmkStrG.Bauabstand
import AustrianLawLean.TirStrG.Bauabstand

/-!
# Fragen: Bauen neben Straßen in vier Bundesländern

Beispielfragen an die Module `OoeStrG.Bauabstand`, `KtnStrG.Bauabstand`, `StmkStrG.Bauabstand` und `TirStrG.Bauabstand`. Die
Antworten gelten im Modell (siehe Dateikopf der Module), das Abstände nur nach dem Wortlaut der Landesgesetze rechnet und Bebauungspläne,
Bauordnungen und Verfahrensfristen ausklammert; Abstände stehen in den Sätzen in Zentimetern. Die Abstände sind keine Empfehlung für ein Bauvorhaben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Strassen

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Oberösterreich -/

open AustrianLawLean.OoeStrG.Bauabstand in
/-- **Frage:** Ich möchte einen Carport 8 m vom Straßenrand einer Gemeindestraße in Oberösterreich bauen; ein Bebauungsplan legt für
    die Stelle nichts anderes fest. Brauche ich die Zustimmung der Straßenverwaltung?
    **Antwort:** Ja, 8 m liegen im Modell noch innerhalb des Bereichs von acht Metern (§ 18 Abs 1; Lesart: die Grenze gehört dazu);
    schon bei 8,01 m braucht es sie nicht mehr. Ob die Zustimmung zu erteilen ist, hängt davon ab, ob die gefahrlose Benützbarkeit
    der Straße und Rücksichten auf künftige Straßenbaumaßnahmen beeinträchtigt werden. An einer früheren Bundesstraße, die als
    Landesstraße übertragen wurde (§ 40a), reicht die Zone bis 15 m. -/
theorem frage_ooe_carport_acht_meter :
    zustimmungNoetig .uebrige 800 = true ∧ zustimmungNoetig .uebrige 801 = false ∧
      pruefe .uebrige false 800 .offen = .offen ∧ zustimmungNoetig .nach40a 801 = true := by
  decide

open AustrianLawLean.OoeStrG.Bauabstand in
/-- **Frage:** Mein Grundstück liegt 40 m neben einer Landesstraße, und die Straße verläuft dort außerhalb des Ortsgebiets in
    Oberösterreich. Bin ich als Eigentümer Anrainer im Sinn des Gesetzes?
    **Antwort:** Ja, bei Verkehrsflächen des Landes außerhalb des Ortsgebiets reicht der Anrainerbereich bis 50 m (§ 2 Z 12; Lesart:
    die Grenze gehört dazu); bei 50,01 m wäre ich es nicht mehr. -/
theorem frage_ooe_anrainer_40 : istAnrainer .ausserhalb true 4000 = true ∧ istAnrainer .ausserhalb true 5001 = false := by
  decide

/-! ## Kärnten -/

open AustrianLawLean.KtnStrG.Bauabstand in
/-- **Frage:** In Kärnten möchte ich ein Gebäude 12 m neben einer Landesstraße außerhalb des Ortsgebiets errichten. Ist das ohne Ausnahme
    erlaubt?
    **Antwort:** Nein, innerhalb von 15 m dürfen dort bauliche Anlagen ohne Ausnahme weder errichtet noch geändert werden (§ 48 Abs 1).
    Der Ausnahme hat die Straßenverwaltung zuzustimmen, soweit Rücksichten der Straßenerhaltung nicht beeinträchtigt werden; stimmt sie
    nicht binnen sechs Wochen zu, entscheidet auf Antrag die Straßenbehörde (§ 49 Abs 1, im Modell nicht abgebildet). In 12 m gibt das
    Modell also nie „außerhalb der Zone“, wie immer die Wertung ausgeht. -/
theorem frage_ktn_gebaeude_landesstrasse :
    abs1Pruefe 1200 .ja ≠ .ausserhalbZone ∧ abs1Pruefe 1200 .nein ≠ .ausserhalbZone ∧ abs1Pruefe 1200 .offen ≠ .ausserhalbZone ∧
      abs1Pruefe 1200 .ja = .ausnahmeZuzustimmen := by
  decide

open AustrianLawLean.KtnStrG.Bauabstand in
/-- **Frage:** In Kärnten soll ein Gebäude 2 m neben einer anderen öffentlichen Straße außerhalb des Ortsgebiets stehen. Kann die
    Straßenverwaltung das zulassen?
    **Antwort:** Ja, bei Gebäuden darf die Entfernung auf 2 m herabgesetzt werden (§ 48 Abs 2 Satz 2); schon 1,99 m sind zu wenig. Ob sie
    es tut, liegt in ihrem Ermessen („in berücksichtigungswürdigen Fällen“) und bleibt offen, solange es nicht entschieden ist. -/
theorem frage_ktn_gebaeude_zwei_meter : abs2Pruefe .gebaeude 200 ja = .ausnahmeZulaessig ∧ abs2Pruefe .gebaeude 199 ja = .zuNah ∧
    abs2Pruefe .gebaeude 200 offen = .offen := by
  decide

/-! ## Steiermark -/

open AustrianLawLean.StmkStrG.Bauabstand in
/-- **Frage:** In der Steiermark will ich eine Garage 14 m von einer Landesstraße entfernt bauen. Darf ich das ohne Ausnahme?
    **Antwort:** Nein, bei Landesstraßen gilt für Bauten eine Grenze von 15 m (§ 24 Abs 1 Z 2). Der Ausnahme hat die Straßenverwaltung
    zuzustimmen, soweit die Rücksichten auf Bestand, Verkehrssicherheit und künftige Verkehrsentwicklung nicht beeinträchtigt werden
    (Z 3); stimmt sie nicht binnen sechs Wochen zu, entscheidet auf Antrag die Landesregierung bzw. die Gemeinde (Z 4, im Modell nicht
    abgebildet). Bei 16 m wäre die Grenze eingehalten. -/
theorem frage_stmk_garage_14 :
    pruefe .landesstrasse .bauwerk 1400 nein = .keineAusnahmepflicht ∧ pruefe .landesstrasse .bauwerk 1400 ja = .ausnahmeZuzustimmen ∧
      pruefe .landesstrasse .bauwerk 1600 nein = .ausserhalbGrenze := by
  decide

open AustrianLawLean.StmkStrG.Bauabstand in
/-- **Frage:** In der Steiermark will ich einen Zaun 4 m von einer Landesstraße aufstellen, der die Ablagerung von Schnee nicht behindert.
    Gilt dafür die Einfriedungsgrenze von 5 m?
    **Antwort:** Nein, die Zeile für Einfriedungen nimmt solche Zäune ausdrücklich aus (§ 24 Abs 1 Z 2). Ob für sie die Zeile für
    bauliche Anlagen (15 m) gilt oder gar keine Grenze, entscheidet das Modell nicht: In 4 m sagt es „Lesart offen“, nie „zulässig“. -/
theorem frage_stmk_schneezaun : pruefe .landesstrasse .schneezaun 400 nein = .lesartOffen := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TirStrG.Bauabstand in
/-- **Frage:** In Tirol will ich im Freiland ohne Bebauungsplan einen Carport 9 m vom Rand einer Landesstraße L aufstellen. Hält er § 49
    ein, ohne dass der Straßenverwalter zustimmt?
    **Antwort:** Nein, oberirdische bauliche Anlagen müssen von Landesstraßen L 10 m Abstand halten (§ 49 Abs 2 lit a). Stimmt der
    Straßenverwalter einem geringeren Abstand zu (§ 49 Abs 4), hielte er § 49 ein; ohne Zustimmung ist er zu nah. -/
theorem frage_tir_carport_neun :
    pruefe .freiland .landesL .oberirdisch 900 nein = .zuNah ∧ pruefe .freiland .landesL .oberirdisch 900 ja = .zustimmungZulaessig := by
  decide

open AustrianLawLean.TirStrG.Bauabstand in
/-- **Frage:** In Tirol will ich im Freiland ein Gebäude 4 m von einer Landesstraße B neu errichten (die Strecke gilt als Freilandstraße im
    Sinn der StVO 1960). Kann der Straßenverwalter das zulassen?
    **Antwort:** Nein, bei Neu- und Zubauten von Gebäuden an Landesstraßen darf der Abstand von 5 m nicht unterschritten werden (§ 49 Abs 4). -/
theorem frage_tir_gebaeude_vier : pruefe .freiland .landesB .gebaeude 400 ja = .zuNah := by
  decide

end AustrianLawLean.Fragen.Strassen
