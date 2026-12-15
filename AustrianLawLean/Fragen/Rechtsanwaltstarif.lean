import AustrianLawLean.RATG.Tarif

/-!
# Fragen: Rechtsanwaltstarif

Beispielfragen an das Modul zum Rechtsanwaltstarifgesetz (`RATG/Tarif.lean`, § 10 Z 1 und Z 1a RATG).
Die Antworten gelten im Modell (siehe Dateikopf des Moduls). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Rechtsanwaltstarif

/-! ## Störung durch ein Auto -/

open RATG.Tarif in
/-- **Frage:** Ein Nachbar parkt mit seinem Auto dauernd auf meiner Einfahrt, und ich klage auf Besitzstörung. Er erkennt
    in der ersten Tagsatzung sofort an, noch bevor der Richter den Sachverhalt erörtert. Wird der Streitwert dann mit
    40 Euro bewertet?
    **Antwort:** Ja, nach § 10 Z 1a RATG (40 Euro) ist die Klage bewertet, weil die störende Handlung mittels eines
    Kraftfahrzeugs erfolgt und das Verfahren vor der Erörterung mit einem Anerkenntnisurteil oder einem Anerkenntnisendbeschluss endet. -/
theorem frage_anerkenntnis_fruh :
    bewertung ⟨true, true, true⟩ = some 4000 := by decide

open RATG.Tarif in
/-- **Frage:** Wie vorher, aber der Nachbar bestreitet die Störung, und der Fall wird erörtert. Bleibt es bei
    40 Euro?
    **Antwort:** Nein, dann gilt die Besitzstörungsklage nach § 10 Z 1 RATG mit 800 Euro, weil das Frühende fehlt. -/
theorem frage_streitig_800 :
    bewertung ⟨true, true, false⟩ = some 80000 := by decide

/-! ## Zeitliche Geltung -/

open RATG.Tarif in
/-- **Frage:** Ich klage am 1. Februar 2031. Ordnet § 26a Abs 8 Z 1 RATG für meine Klage die Anwendung der Fassung an,
    die 40 Euro für Kraftfahrzeug-Fälle vorsieht?
    **Antwort:** Nein, § 26a Abs 8 Z 1 RATG ordnet die Anwendung der Fassung BGBl. I Nr. 112/2025 nur für Klagen an, die
    nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031 eingebracht werden. Welche Fassung dann gilt (die Fassung bleibt
    nach § 26a Abs 8 Z 2 bis Ende 2033 in Kraft), sagt das Modell nicht (siehe Dateikopf). -/
theorem frage_nach_2030 :
    fassung112Anwendbar ⟨2031, 2, 1⟩ = false := by decide

end AustrianLawLean.Fragen.Rechtsanwaltstarif
