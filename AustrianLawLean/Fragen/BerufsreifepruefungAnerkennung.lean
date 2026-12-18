import AustrianLawLean.BRPG.AnerkennungAllaussagen

/-!
# Fragen: Berufsreifeprüfung, Anerkennung früherer Prüfungen (§ 8b BRPG)

Beispielfragen zum Modul `BRPG/AnerkennungAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module `BRPG/Pruefung.lean` und
`BRPG/AnerkennungAllaussagen.lean`); zu beiden Fragen gibt es keine Rechtsprechung, nur Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BerufsreifepruefungAnerkennung

open AustrianLawLean.BRPG.Pruefung
open AustrianLawLean.BRPG.AnerkennungAllaussagen

/-- **Frage:** Ich habe schon eine Studienberechtigungsprüfung in „Mathematik 3“ abgelegt. Wird sie mir als Mathematikteil der Berufsreifeprüfung
    anerkannt, und gilt das auch für den Deutschteil? **Antwort:** Nein für Deutsch (§ 8b Abs 2a BRPG nennt nur „Mathematik 3“ und
    „Lebende Fremdsprache 2“). Für Mathematik im Modell (Lesart A) Ja; nach Lesart B, die den Nachsatz „sofern diese dem Anforderungsniveau … entsprechen“
    auch hier anwendet, hinge die Antwort am Niveau (offen, solange es nicht feststeht). Entschieden ist die Frage nicht (keine Rechtsprechung). -/
theorem frage_studienberechtigung_mathematik :
    anerkennung (.studienberechtigung .mathematik) .mathematik = .ja ∧
    anerkennung (.studienberechtigung .mathematik) .deutsch = .nein ∧
    anerkennungNiveau (.studienberechtigung .mathematik) .mathematik .offen = .offen := by
  decide

/-- **Frage:** Bei mir sind Fremdsprache und Fachbereich nach § 3 Abs 2 entfallen, Deutsch und Mathematik
    werden mir anerkannt. Ist das zulässig? **Antwort:** Nicht in diesem Umfang, im Modell: Die Anerkennung ist nur in dem Maß zulässig, als zumindest eine Teilprüfung vor der
    Prüfungskommission abzulegen ist (§ 8b Abs 4 BRPG); im Modell zählen entfallene Teilprüfungen dabei nicht (Lesart A; die Materialien sagen dazu nichts ausdrücklich, Kopf von `BRPG/AnerkennungAllaussagen`),
    also greift die Grenze hier und das Modell nennt den Ausgang „Anerkennung unzulässig“. Die Rechtsfolge des Gesetzes ist eine Begrenzung: Das Modell zeigt nur, dass sie greift, nicht, welche
    Prüfung abzulegen bleibt. Zählte man entfallene Teilprüfungen mit (Lesart B), wäre die Berufsreifeprüfung bestanden. -/
theorem frage_alles_anerkannt_oder_entfallen :
    gesamt ⟨⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 0⟩⟩ = .anerkennungUnzulaessig ∧
    gesamtEntfallZaehlt ⟨⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 0⟩⟩ = .bestanden := by
  decide

end AustrianLawLean.Fragen.BerufsreifepruefungAnerkennung
