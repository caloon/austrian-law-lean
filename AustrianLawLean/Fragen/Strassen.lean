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
/-- **Frage:** Ich möchte einen Carport 8 m vom Straßenrand einer Gemeindestraße in Oberösterreich bauen. Brauche ich die Zustimmung der
    Straßenverwaltung?
    **Antwort:** Ja, 8 m liegen im Modell noch innerhalb des Bereichs von acht Metern (§ 18 Abs 1; Lesart: die Grenze gehört dazu);
    schon bei 8,01 m braucht es sie nicht mehr. Ob die Zustimmung zu erteilen ist, hängt davon ab, ob die gefahrlose Benützbarkeit
    der Straße und Rücksichten auf künftige Straßenbaumaßnahmen beeinträchtigt werden. -/
theorem frage_ooe_carport_acht_meter : zustimmungNoetig 800 = true ∧ zustimmungNoetig 801 = false := by
  decide

open AustrianLawLean.OoeStrG.Bauabstand in
/-- **Frage:** Mein Grundstück liegt 40 m neben einer Landesstraße außerhalb des Ortsgebiets in Oberösterreich und gehört mir. Bin ich Anrainer im Sinn des Gesetzes?
    **Antwort:** Ja, bei Landesstraßen außerhalb des Ortsgebiets reicht der Anrainerbereich bis 50 m (§ 2 Z 12); bei 50,01 m wäre ich es nicht mehr. -/
theorem frage_ooe_anrainer_40 : istAnrainer .ausserhalb true 4000 = true ∧ istAnrainer .ausserhalb true 5001 = false := by
  decide

/-! ## Kärnten -/

open AustrianLawLean.KtnStrG.Bauabstand in
/-- **Frage:** In Kärnten möchte ich ein Gebäude 12 m neben einer Landesstraße außerhalb des Ortsgebiets errichten. Ist das ohne Ausnahme
    erlaubt?
    **Antwort:** Nein, innerhalb von 15 m darf dort ohne Zustimmung der Straßenverwaltung nichts errichtet werden (§ 48 Abs 1). -/
theorem frage_ktn_gebaeude_landesstrasse : abs1Pruefe 1200 nein = .verboten := by
  decide

open AustrianLawLean.KtnStrG.Bauabstand in
/-- **Frage:** In Kärnten soll ein Gebäude 2 m neben einer anderen öffentlichen Straße außerhalb des Ortsgebiets stehen. Kann die
    Straßenverwaltung das zulassen?
    **Antwort:** Ja, bei Gebäuden darf die Entfernung auf 2 m herabgesetzt werden (§ 48 Abs 2 Satz 2); schon 1,99 m sind zu wenig. Ob sie
    es tut, ist eine Wertung („in berücksichtigungswürdigen Fällen“) und bleibt offen, solange sie es nicht entschieden hat. -/
theorem frage_ktn_gebaeude_zwei_meter : abs2Pruefe .gebaeude 200 ja = .ausnahmeZulaessig ∧ abs2Pruefe .gebaeude 199 ja = .zuNah ∧
    abs2Pruefe .gebaeude 200 offen = .offen := by
  decide

/-! ## Steiermark -/

open AustrianLawLean.StmkStrG.Bauabstand in
/-- **Frage:** In der Steiermark will ich eine Garage 14 m von einer Landesstraße entfernt bauen. Darf ich das ohne Zustimmung?
    **Antwort:** Nein, bei Landesstraßen gilt für Bauten eine Grenze von 15 m (§ 24 Abs 1 Z 2); ohne Ausnahme der Straßenverwaltung
    darf die Garage nicht errichtet werden. Bei 16 m wäre die Grenze eingehalten. -/
theorem frage_stmk_garage_14 :
    pruefe .landesstrasse .bauwerk 1400 nein = .nichtVorzunehmen ∧ pruefe .landesstrasse .bauwerk 1600 nein = .ausserhalbGrenze := by
  decide

open AustrianLawLean.StmkStrG.Bauabstand in
/-- **Frage:** In der Steiermark will ich einen Zaun 4 m von einer Landesstraße aufstellen, der die Ablagerung von Schnee nicht behindert.
    Gilt dafür die Einfriedungsgrenze von 5 m?
    **Antwort:** Nein, die 5-m-Grenze für Einfriedungen nimmt solche Zäune ausdrücklich aus (§ 24 Abs 1 Z 2). Ob für sie eine andere
    Zeile der Tabelle gilt (etwa die für bauliche Anlagen), entscheidet das Modell nicht: Es sagt „nicht geregelt“, nie „zulässig“. -/
theorem frage_stmk_schneezaun : pruefe .landesstrasse .schneezaun 400 nein = .nichtGeregelt := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TirStrG.Bauabstand in
/-- **Frage:** In Tirol will ich im Freiland einen Carport 9 m vom Rand einer Landesstraße L aufstellen. Darf er dort stehen, ohne dass der
    Straßenverwalter zustimmt?
    **Antwort:** Nein, oberirdische Anlagen müssen auf Landesstraßen L 10 m Abstand halten (§ 49 Abs 2 lit a). Nur wenn der
    Straßenverwalter einem geringeren Abstand zustimmt (§ 49 Abs 4), wäre er zulässig; ohne Zustimmung ist er zu nah. -/
theorem frage_tir_carport_neun : pruefe .freiland .landesL .oberirdisch 900 nein = .zuNah := by
  decide

open AustrianLawLean.TirStrG.Bauabstand in
/-- **Frage:** In Tirol will ich im Freiland ein Gebäude 4 m von einer Landesstraße B neu errichten (die Strecke gilt als Freilandstraße im Sinn der StVO 1960). Kann der Straßenverwalter das
    zulassen?
    **Antwort:** Nein, bei Neu- und Zubauten von Gebäuden an Landesstraßen darf der Abstand von 5 m nicht unterschritten werden (§ 49 Abs 4). -/
theorem frage_tir_gebaeude_vier : pruefe .freiland .landesB .gebaeude 400 ja = .zuNah := by
  decide

end AustrianLawLean.Fragen.Strassen
