import AustrianLawLean.WLSG.Strafrahmen
import AustrianLawLean.StLSG.Strafrahmen
import AustrianLawLean.OoePolStG.Strafrahmen

/-!
# Fragen: Landes-Polizeistrafrecht (Wien, Steiermark, Oberösterreich)

Beispielfragen an die Strafrahmen von AP „Landes-Polizeistrafrecht“. Die Antworten gelten im Modell
(siehe Dateikopf der Module `WLSG`, `StLSG`, `OoePolStG`) und nur für die dort modellierten Zeilen; die übrigen
sechs Länder sind nicht modelliert.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landespolizeistrafrecht

/-! ## Landes-Polizeistrafrecht -/

open AustrianLawLean.WLSG.Strafen in
/-- **Frage:** In Wien bettelt jemand an einem öffentlichen Ort aufdringlich um Geld; die Tat ist weder
gerichtlich strafbar noch nach dem Sammlungsgesetz zu bestrafen (§ 2 Abs 3). Darf die Behörde eine Geldstrafe
von 800 Euro verhängen?
**Antwort:** Nein, die Geldstrafe ist nach § 2 Abs 1 Wiener Landes-Sicherheitsgesetz auf höchstens 700 Euro
begrenzt. -/
theorem frage_wien_bettelei_800 : geldstrafeZulaessig .bettelei 800 = false := by decide

open AustrianLawLean.OoePolStG.Strafen in
/-- **Frage:** In Oberösterreich veranlasst jemand eine andere Person zum Betteln. Kann für den Fall, dass
die Geldstrafe nicht eingebracht wird, eine Ersatzfreiheitsstrafe von sechs Wochen festgesetzt werden?
**Antwort:** Ja, nach § 10 Abs 1 lit c Oö. Polizeistrafgesetz bis zu sechs Wochen, bei einer Geldstrafe bis
14.500 Euro. Das ist das Höchstmaß; wie lang sie im Einzelfall ist, richtet sich nach der Strafbemessung (nicht
modelliert). -/
theorem frage_ooe_veranlassen_sechs_wochen :
    strafrahmen .betteleiVeranlassen = ⟨14500, .wochen 6⟩ := by decide

open AustrianLawLean.StLSG.Strafen in
/-- **Frage:** In der Steiermark hat eine Jugendliche eine Verwaltungsübertretung nach dem Steiermärkischen
Landes-Sicherheitsgesetz begangen; sie und ihr gesetzlicher Vertreter stimmen der Erbringung einer sozialen
Leistung (§ 4a Abs 1) nicht zu. Darf gegen sie eine Ersatzfreiheitsstrafe (Haft, wenn die Geldstrafe nicht eingebracht werden kann) verhängt werden?
**Antwort:** Nein, nach § 4a Abs 3 Steiermärkisches Landes-Sicherheitsgesetz darf keine
Ersatzfreiheitsstrafe verhängt werden; es droht eine Geldstrafe bis zu 218 Euro. -/
theorem frage_stmk_jugend_keine_ersatzfreiheit :
    strafrahmen .jugendlicherOhneLeistung = ⟨218, .verboten⟩ := rfl

end AustrianLawLean.Fragen.Landespolizeistrafrecht
