import AustrianLawLean.HbG.Geltung
import AustrianLawLean.HbG.Entgelt
import AustrianLawLean.HbG.Beendigung

/-!
# Fragen: Hausbesorger (Hausbesorgergesetz)

Beispielfragen an die Module `HbG.Geltung`, `HbG.Entgelt` und `HbG.Beendigung`. Die Antworten gelten im Modell (siehe Dateikopf
der Module). **Zeitbezug:** Das Gesetz gilt nur für Dienstverträge, die vor dem 1. Juli 2000 geschlossen wurden (§ 31 Abs 5); wer
im Dezember 2026 noch darunter fällt, ist also seit mindestens 26 Jahren im Dienst. Die Fragen gehen von solchen Altverträgen aus und rechnen
mit dem Stand 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Hausbesorger

/-! ## Hausbesorger: Geltung, Krankenstand, Urlaub, Kündigung und Räumung -/

open HbG.Geltung in
/-- **Frage:** Ich reinige als Hausbesorger ein Wohnhaus, warte es und beaufsichtige es im Auftrag des Eigentümers gegen Entgelt, mein
    privatrechtlicher Dienstvertrag wurde am 30. Juni 2000 geschlossen. Gilt für mich noch das Hausbesorgergesetz, und gilt es auch
    für den Vertrag, den mein Nachbar am 1. Juli 2000 geschlossen hat? **Antwort:** Ja für mich, Nein für den Nachbarn: Nach § 31
    Abs 5 HbG ist das Gesetz auf Dienstverhältnisse, die nach dem 30. Juni 2000 abgeschlossen werden, nicht mehr anzuwenden. -/
theorem frage_stichtag :
    pruefen { abgeschlossenAm := ⟨2000, 6, 30⟩, privatrechtlich := true, reinhaltung := true, wartung := true, beaufsichtigung := true,
              imAuftragDesEigentuemers := true, ausnahme := none } = .gilt ∧
    pruefen { abgeschlossenAm := ⟨2000, 7, 1⟩, privatrechtlich := true, reinhaltung := true, wartung := true, beaufsichtigung := true,
              imAuftragDesEigentuemers := true, ausnahme := none } = .nachStichtagGeschlossen := by
  decide

open HbG.Entgelt in
/-- **Frage:** Ich bin seit 1990 Hausbesorger (Dienstvertrag von 1990, seither ununterbrochen). Behalte ich 2026 bei einem
    Arbeitsunfall länger das volle Entgelt als bei einer Krankheit? **Antwort:** Nein, kürzer: Nach 25 Jahren sind es bei Krankheit
    zwölf Wochen volles Entgelt (§ 14 Abs 1 Satz 2 HbG, danach vier Wochen das halbe), bei Arbeitsunfall oder Berufskrankheit nach
    15 Jahren nur zehn Wochen (§ 14 Abs 4). Länger als bei Krankheit war es beim Arbeitsunfall nur in den ersten fünf Dienstjahren
    (acht gegen sechs Wochen, `HbG.Entgelt.unfall_laenger_gdw`). -/
theorem frage_krankenstand :
    volleWochenKrankheit 36 = 12 ∧ volleWochenUnfall 36 = 10 ∧ volleWochenUnfall 36 < volleWochenKrankheit 36 := by
  decide

open HbG.Entgelt in
/-- **Frage:** Mein Dienstvertrag als Hausbesorger stammt aus dem Jahr 1998. Habe ich 2026 sechs Wochen Urlaub im Jahr?
    **Antwort:** Ja, 42 Kalendertage (sechs Wochen): Nach 25 Dienstjahren tritt an die Stelle der 36 Werktage des § 2 UrlG ein Ausmaß
    von 42 Kalendertagen (§ 15 Abs 1 HbG); vor 25 Dienstjahren waren es 35 Kalendertage (fünf Wochen). **Annahme:** keine
    Vordienstzeiten, die schon früher zu 25 Jahren geführt hätten. -/
theorem frage_urlaub : urlaubKalendertage (28 * 12) = 42 ∧ urlaubKalendertage 299 = 35 := by decide

open HbG.Beendigung in
/-- **Frage:** Ich bin seit 1995 Hausbesorger. Mein Hauseigentümer will mir kündigen. Muss er eine längere Frist einhalten, als
    ich sie hätte, wenn ich kündige? **Antwort:** Ja: Seine Frist beträgt nach zehnjähriger Dauer des Dienstverhältnisses drei Monate
    (vorher sechs Wochen), meine einen Monat (§ 18 Abs 4 HbG); gekündigt wird jeweils zum Ende eines Kalendermonats (§ 18 Abs 3).
    Vertraglich verlängerte Fristen (§ 18 Abs 5) sind nicht angenommen. -/
theorem frage_kuendigungsfrist :
    gesetzlicheFrist .hauseigentuemer 31 = .monate 3 ∧ gesetzlicheFrist .hausbesorger 31 = .monate 1 ∧
    (gesetzlicheFrist .hausbesorger 31).maxTage < (gesetzlicheFrist .hauseigentuemer 31).minTage := by decide

open HbG.Beendigung in
/-- **Frage:** Ich bin Hausbesorger mit einem Dienstvertrag von 1992 und habe eine Dienstwohnung. Der Hauseigentümer kündigt, nennt keinen Grund und bietet mir gleichzeitig eine andere
    Wohnung an; ob sie entspricht, ist noch nicht entschieden. Darf er kündigen? **Antwort:** Offen: Ohne erheblichen Grund hängt es
    nach § 18 Abs 6 und 7 HbG davon ab, ob die Ersatzwohnung entspricht; steht ein erheblicher Grund fest (etwa Untreue), ist die
    Kündigung zulässig, auch wenn die Ersatzwohnung offen ist. Ob meine Wohnbedürfnisse anderweitig gedeckt sind, ändert nichts. -/
theorem frage_ersatzwohnung :
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := false, gruende := [] } =
      .ersatzwohnungOffen ∧
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := true, gruende := [] } =
      .ersatzwohnungOffen ∧
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := false, gruende := [.untreue] } =
      .zulaessigMitGrund .untreue := by
  decide

open HbG.Beendigung in
/-- **Frage:** Mein Vater war seit 1985 ohne Unterbrechung Hausbesorger in unserem Haus und ist 2026 gestorben. Dürfen wir länger als einen Monat in der
    Dienstwohnung bleiben? **Antwort:** Ja, drei Monate, weil das Dienstverhältnis ohne Unterbrechung zehn Jahre (hier 41) gedauert hat;
    verrichten wir die Hausbesorgerdienste weiter, fünf Monate (§ 24 Abs 2 und 3 HbG), jeweils gerechnet ab dem Todestag (§ 24 Abs 4).
    Die Räumungsfrist kann gerichtlich verlängert werden (§ 24 Abs 4, nicht modelliert). -/
theorem frage_tod :
    raeumungsfristTodMonate 41 false = 3 ∧ raeumungsfristTodMonate 41 true = 5 := by decide

end AustrianLawLean.Fragen.Hausbesorger
