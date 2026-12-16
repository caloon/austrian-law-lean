import AustrianLawLean.TirJagdG.Jagdkarte
import AustrianLawLean.StmkJagdG.Jagdkarte
import AustrianLawLean.VbgJagdG.Jagdkarte
import AustrianLawLean.BgldJagdG.Jagdkarte

/-!
# Fragen: Jagdkarte in vier Bundesländern

Beispielfragen an die Module `TirJagdG`, `StmkJagdG`, `VbgJagdG` und `BgldJagdG` (Jagdkarte, Gastkarte, Verweigerung). Die
Antworten gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdLaender

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Hoechstdauer (Lauf)

/-! ## Tirol: Berufsjäger mit 17 und Gastkarte -/

open TirJagdG.Jagdkarte in
/-- **Frage:** Ich bin 17 Jahre alt, mache eine Ausbildung zum Berufsjäger in Tirol, habe den Mitgliedsbeitrag bezahlt, die
    jagdliche Eignung nachgewiesen und einen Kurs in Erster Hilfe gemacht. Ich habe keine Verurteilung, kein Waffenverbot und keine
    gesundheitlichen Einschränkungen. Bekomme ich die Tiroler Jagdkarte?
    **Antwort:** Ja, für Personen in Ausbildung zum Berufsjäger gilt das 16. Lebensjahr (§ 28 Abs 1 Tiroler Jagdgesetz 2004),
    und die übrigen Voraussetzungen sind erfüllt. Ohne diese Ausbildung wären es 18 Jahre. -/
theorem frage_tirol_berufsjaeger_siebzehn :
    ausstellbar { beispiel 17 with berufsjaegerAusbildung := true } = ja ∧
    ausstellbar (beispiel 17) = nein := by
  decide

open TirJagdG.Jagdkarte in
/-- **Frage:** Ich bin 17 und habe eine gültige Jagdkarte aus Kärnten für das laufende Jagdjahr. Darf ich in Tirol als Gast
    jagen, und bekomme ich eine Jagdgastkarte?
    **Antwort:** Nein, die Jagdgastkarte erfordert das vollendete 18. Lebensjahr (§ 27a Abs 2 Tiroler Jagdgesetz 2004), auch mit
    einer Jagdkarte aus einem anderen Land. Mit 18 Jahren wäre es ja, soweit das Alter und der Besitz der Jagdkarte betroffen sind (Haftpflicht, Entgelt und Vermerke nach § 27a Abs 3 und 4 sind nicht modelliert). -/
theorem frage_tirol_gast_siebzehn :
    gastkarte { lebensjahre := 17, jagdkarteAnderesLand := true, auslaendischeBerechtigung := false } = false ∧
    gastkarte { lebensjahre := 18, jagdkarteAnderesLand := true, auslaendischeBerechtigung := false } = true := by
  decide

/-! ## Steiermark: Sechzehnjähriger mit Zustimmung und Verurteilung -/

open StmkJagdG.Jagdkarte in
/-- **Frage:** Mein Sohn ist 16 Jahre alt und hat die Jägerprüfung in der Steiermark bestanden. Ich als gesetzlicher Vertreter
    suche für ihn an, und er hat die Ausnahmegenehmigung für den Besitz von Waffen nach dem Waffengesetz. Er hat keine Verurteilung
    und keine gesundheitlichen Einschränkungen. Bekommt er die Jagdkarte?
    **Antwort:** Ja, beide Ausnahmen des § 41 Abs 1 lit b Steiermärkisches Jagdgesetz 1986 liegen vor. Ohne beide wäre die Karte zu
    verweigern: Nein. Hätte er nur eine der beiden, wäre die Antwort offen: Ob eine Ausnahme allein genügt, lässt das Gesetz nach seinem
    Wortlaut („insofern nicht … und sofern nicht …“) offen, und das Modell wählt keine Lesart. -/
theorem frage_stmk_sechzehn_zustimmung :
    ausstellbar { beispiel 16 with zustimmungVertreter := true, waffenAusnahme := true } = ja ∧
    ausstellbar { beispiel 16 with zustimmungVertreter := true } = offen ∧
    ausstellbar (beispiel 16) = nein := by
  decide

open StmkJagdG.Jagdkarte in
/-- **Frage:** Ich wurde wegen eines Verbrechens unbedingt verurteilt, die Strafe habe ich vor 24 Monaten verbüßt. Darf ich eine Jagdkarte
    in der Steiermark bekommen, wenn ich die Jägerprüfung habe und sonst nichts vorliegt? Und wie ist es, wenn die Strafe vor 60 Monaten
    verbüßt wurde?
    **Antwort:** Nein, nach 24 Monaten läuft die Frist von fünf Jahren (60 Monate) nach § 41 lit f Steiermärkisches Jagdgesetz 1986 noch, die Karte
    ist zu verweigern. Nach 60 Monaten wäre es ja. Das Modell rechnet die Frist aus der Zeit seit Verbüßung oder Nachsicht; bei einer nur
    bedingten Strafe sind es drei Jahre ab Rechtskraft. -/
theorem frage_stmk_verbrechen_frist :
    ausstellbar { beispiel 40 with verbrechen := some ⟨false, 24⟩ } = nein ∧
    ausstellbar { beispiel 40 with verbrechen := some ⟨false, 60⟩ } = ja := by
  decide

/-! ## Vorarlberg: Siebzehnjährige und Gästejagdkarte -/

open VbgJagdG.Jagdkarte in
/-- **Frage:** Ich bin 17 Jahre alt, habe die Jagdprüfung in Vorarlberg bestanden, die Jagdhaftpflicht abgeschlossen und den
    Jagdförderungsbeitrag bezahlt. Ich habe keine Verurteilung und keine gesundheitlichen Einschränkungen. Bekomme ich eine Jagdkarte?
    **Antwort:** Nein, wer das 18. Lebensjahr noch nicht vollendet hat, dem mangelt die jagdliche Verlässlichkeit (§ 26 lit a
    Vorarlberger Jagdgesetz 1988), und eine Jagdkarte setzt sie voraus (§ 24 Abs 2). Mit 18 Jahren wäre es unter denselben
    Annahmen ja. -/
theorem frage_vbg_siebzehn :
    jagdkarte (beispiel 17) = nein ∧ jagdkarte (beispiel 18) = ja := by
  decide

open VbgJagdG.Jagdkarte in
/-- **Frage:** Ich habe keine Jagdprüfung, bin aber 30 Jahre alt, versichert und habe den Beitrag bezahlt. Ich habe keine
    Verurteilung und keine gesundheitlichen Einschränkungen. Darf ich in Vorarlberg eine Gästejagdkarte für eine Woche bekommen?
    **Antwort:** Ja, wenn der Jagdnutzungsberechtigte eine Jagderlaubnis nach § 23 erteilt hat und es nicht schon die vierte
    Gästejagdkarte im Jagdjahr wäre: für die Gästejagdkarte genügt die jagdliche Verlässlichkeit, nicht die Jagdprüfung (§ 24 Abs 3
    Vorarlberger Jagdgesetz 1988). Die Karte gilt höchstens eine Woche und berechtigt nur zum Jagen in Begleitung (nicht
    modelliert). Ohne Jagderlaubnis: Nein. -/
theorem frage_vbg_gast_ohne_pruefung :
    gaestejagdkarte { beispiel 30 with eignung := false } = ja ∧
    gaestejagdkarte { beispiel 30 with eignung := false, jagderlaubnis := false } = nein := by
  decide

/-! ## Burgenland: Fünfzehnjähriger und Gastkarte -/

open BgldJagdG.Jagdkarte in
/-- **Frage:** Mein Sohn ist 15 Jahre alt und möchte im Burgenland die Jagdkarte. Wir stimmen zu. Bekommt er sie?
    **Antwort:** Nein, unter 16 Jahren wird die Jagdkarte nie ausgestellt (§ 64 Abs 1 Z 3 Burgenländisches Jagdgesetz 2017),
    auch mit Zustimmung. -/
theorem frage_bgld_fuenfzehn :
    ausstellbar { beispiel 15 with zustimmungVertretung := true } = nein := by
  decide

open BgldJagdG.Jagdkarte in
/-- **Frage:** Ich habe eine gültige Jagdkarte aus Kärnten, bin 30 Jahre alt und habe meine Haftpflichtversicherung
    nachgewiesen. Kann ich im Burgenland eine Jagdgastkarte bekommen?
    **Antwort:** Dem Grunde nach möglich, mehr sagt das Modell nicht: Jagdgastkarten „können ausgegeben werden“ an Jagdgäste mit der Jagdkarte
    eines anderen Bundeslandes, wenn die Haftpflichtversicherung nachgewiesen ist (§ 62 Abs 1 Z 1 Burgenländisches Jagdgesetz 2017); ob sie
    ausgegeben wird, liegt im Ermessen, und ausgefolgt wird sie von der Bezirksverwaltungsbehörde auf Antrag der oder des Jagdausübungsberechtigten
    (§ 62 Abs 2). -/
theorem frage_bgld_gast_kaernten :
    gastkarteFestgestellt (beispiel 30) = true := by
  decide

open BgldJagdG.Jagdkarte in
/-- **Frage:** Ich bin 30 Jahre alt und wurde vor 18 Monaten nach § 162 Abs 1 Burgenländisches Jagdgesetz 2017 rechtskräftig bestraft. Sonst
    liegt nichts vor. Bekomme ich im Burgenland eine Jagdkarte?
    **Antwort:** Das hängt von der Behörde ab, das Gesetz allein entscheidet es nicht: Nach § 64 Abs 1 Z 9 wird die Karte „auf die Dauer von
    längstens drei Jahren“ verweigert, nach Abs 2 auf mindestens ein Jahr. Das Jahr ist um, die drei Jahre nicht; wie lange die Behörde
    die Verweigerung ausgesprochen hat, bestimmt das Ergebnis: Ohne bekannte Dauer ist die Antwort offen, bei 24 festgesetzten Monaten Nein, bei
    18 Monaten Ja. Vor Ablauf eines Jahres wäre es Nein, nach drei Jahren Ja. -/
theorem frage_bgld_bestraft_z9 :
    ausstellbar { beispiel 30 with bestraftZ9 := some (Lauf.ohne 18) } = offen ∧
    ausstellbar { beispiel 30 with bestraftZ9 := some (Lauf.mit 18 24) } = nein ∧
    ausstellbar { beispiel 30 with bestraftZ9 := some (Lauf.mit 18 18) } = ja ∧
    ausstellbar { beispiel 30 with bestraftZ9 := some (Lauf.ohne 11) } = nein ∧
    ausstellbar { beispiel 30 with bestraftZ9 := some (Lauf.ohne 36) } = ja := by
  decide

end AustrianLawLean.Fragen.JagdLaender
