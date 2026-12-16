import AustrianLawLean.OoeFwG.Dienstpflicht
import AustrianLawLean.StmkFwG.Dienstpflicht
import AustrianLawLean.NOeFwG.Dienstpflicht
import AustrianLawLean.KtnFwG.Dienstpflicht
import AustrianLawLean.VbgFwG.Dienstpflicht
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fragen: Landes-Feuerwehrgesetze (Oberösterreich, Steiermark, Niederösterreich, Kärnten, Vorarlberg)

Beispielfragen an die Module der Familie „Feuerwehr-Landesrecht, Rest“ (Dienstalter und Reserve). Die Antworten gelten im
Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeuerwehrLaender

open AustrianLawLean.OoeFwG.Dienstpflicht
open AustrianLawLean.StmkFwG.Dienstpflicht
open AustrianLawLean.NOeFwG.Dienstpflicht
open AustrianLawLean.KtnFwG.Dienstpflicht
open AustrianLawLean.VbgFwG.Dienstpflicht
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ich bin 16 Jahre alt. Erfülle ich in Oberösterreich die Altersvoraussetzung für ein aktives Mitglied der Freiwilligen Feuerwehr?
    **Antwort:** Ja, was das Alter betrifft. Nach § 23 Abs 3 Z 3 Oö. FWG 2015 wird das vollendete 16. Lebensjahr verlangt; die übrigen Aufnahmevoraussetzungen
    prüft das Modell nicht. -/
theorem frage_ooe_mit_16 : ooeMitglied 16 = true := by decide

/-- **Frage:** Ich bin in Oberösterreich am 1. März 2026 65 Jahre alt geworden (Geburtsjahr 1961). Bin ich ab 2026 Reserve?
    **Antwort:** Nein, noch nicht. Die Reserve gilt nach § 23 Abs 5 Oö. FWG 2015 erst mit Ablauf des Jahres, in dem das
    65. Lebensjahr vollendet wird; im Jahr 2026 bist du noch aktiv. Ab dem 1. Jänner 2027 bist du Mitglied der Reserve. -/
theorem frage_ooe_reserve_erst_2027 :
    ooeReserve 1961 2026 = false ∧ ooeReserve 1961 2027 = true := by decide

/-- **Frage:** Ich bin 15 Jahre alt. Erfülle ich in der Steiermark die Altersvoraussetzung für aktiven Dienst?
    **Antwort:** Ja, was das Alter betrifft: ab dem vollendeten 15. Lebensjahr (§ 6 Abs 2 StFWG). Das Modell nimmt ganze Jahre an. -/
theorem frage_stmk_mit_15 : stmkAktivDienst 15 = true := by decide

/-- **Frage:** Ich bin in Kärnten im Jahr 1959 geboren und aktives Mitglied. Bin ich 2025 noch aktiv?
    **Antwort:** Nein. Die aktive Mitgliedschaft endet nach § 9 Abs 1 K-FWG 2021 mit dem Ablauf des Jahres, in dem das
    65. Lebensjahr vollendet wird; bei Geburtsjahr 1959 ist das 2024. Im Jahr 2025 bist du nicht mehr aktiv (Lesart:
    Kalenderjahre, im Dateikopf begründet). -/
theorem frage_ktn_aktiv_ende : ktnAktiv 1959 2025 = false := by decide

/-- **Frage:** Ich bin in Niederösterreich 65 Jahre alt. Bin ich noch aktives Mitglied?
    **Antwort:** Nein. Die aktive Mitgliedschaft endet nach § 40 Abs 3 NÖ FG 2015 mit Vollendung des 65. Lebensjahres. -/
theorem frage_noe_mit_65 : noeAktiv 65 = false := by decide

/-- **Frage:** Ich bin in Kärnten 58 Jahre alt und möchte aufgenommen werden. Erfülle ich die Altersvoraussetzung für die Aufnahme?
    **Antwort:** Ja, was das Alter betrifft. Nach § 8 Abs 1 Z 3 K-FWG 2021 muss das 15. Lebensjahr vollendet und das 60. Lebensjahr
    noch nicht überschritten sein; mit 58 trifft das unter jeder Lesart zu. Ob man mit genau 60 noch aufgenommen werden kann, lässt
    das Modell offen (Dateikopf). -/
theorem frage_ktn_mit_58 : ktnAufnahme 58 = .ja := by decide

/-- **Frage:** Ich bin ein 45 Jahre alter Mann, der ständig in einer Vorarlberger Gemeinde wohnt. Erfülle ich die Altersvoraussetzung der
    Dienstpflicht nach § 15 Abs 1 (nach Maßgabe des bestehenden Bedarfes)?
    **Antwort:** Ja, was Alter, Geschlecht und Wohnsitz betrifft. § 15 Abs 1 der Feuerpolizeiordnung verpflichtet Männer im Alter von 18 bis 60 Jahren, die in der
    Gemeinde ständig wohnen. Die Befreiungen des § 16 Abs 1 (etwa wegen eines Gebrechens oder für den Heeres- und
    Sicherheitsdienst) prüft das Modell nicht. -/
theorem frage_vbg_dienstpflicht_45 : vbgPersonenkreis true true 45 = .ja := by decide

/-- **Frage:** Ich bin eine 45 Jahre alte Frau in Vorarlberg. Bin ich nach § 15 Abs 1 dienstpflichtig?
    **Antwort:** Nein. Nach dem Wortlaut trifft die Pflicht nur Männer; das Modell bildet den geltenden Wortlaut ab und
    entscheidet die Gleichheitsfrage nicht. -/
theorem frage_vbg_frau : vbgPersonenkreis false true 45 = .nein := by decide

end AustrianLawLean.Fragen.FeuerwehrLaender
