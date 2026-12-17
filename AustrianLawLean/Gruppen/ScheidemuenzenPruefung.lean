import AustrianLawLean.Gruppen.ScheidemuenzenDaten

/-!
# Gruppe „Ausgabe von Scheidemünzen“: Sätze über die ganze Liste

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Instanzen (`Scheidemuenzen.daten`, erzeugt von `tools/gruppen_formal.py` aus dem
RIS, Fassung vom 16. 12. 2026, und aus den Stücken des alten BGBl) und die Prüffunktionen (`AustrianLawLean/Gruppen/Scheidemuenzen.lean`) sind
getrennt von diesen Sätzen. Die Rechtsgrundlagen (Scheidemünzengesetz 1988 §§ 8, 10, 19, 20 und die Gesetze der Zeit) stehen im Kopf von
`AustrianLawLean/Gruppen/Scheidemuenzen.lean` und in `belege`.

## Befunde

* **Bestand (`bestand`):** 95 Verordnungen, alle mit einer Fundstelle im BGBl vor der Teilung (1948 bis 1988), je genau einem Bild im RIS-Dokument
  (`jede_hat_abbildung`, `abbildungen_verschieden`) und dem 1. 1. 1989 als Inkrafttreten im RIS (`inkraft_ris_einheitlich`): § 19 Abs 1 des
  Scheidemünzengesetzes 1988 setzt das Inkrafttreten fest, § 20 Abs 1 erklärt die Verordnungen zu Bundesgesetzen. 80 sind Silbermünzen
  (`silbermuenzen_anzahl`), 22 tragen keine Bezeichnung im Kurztitel (Kursmünzen).
* **Keine Doppelten (`anlaesse_verschieden`, `fundstellen_verschieden`, `nor_verschieden`):** Kein Anlass (Nennwert und Bezeichnung) kommt zweimal
  vor, keine Fundstelle und kein Dokument zweimal. Die Münzen ohne Bezeichnung (Kursmünzen) dürfen denselben Nennwert mehrfach tragen; sie
  sind kein Doppel und stehen nicht im Schlüssel.
* **Nennwert in der Reihe der Zeit (`nennwert_zulaessig`, `nennwert_grenzfall_1980`, `nennwert_grenzfall_1974`):** Jeder der 95 Nennwerte gehört zu der
  Reihe, die am Tag der Verordnung galt. Drei Verordnungen liegen auf dem ersten Tag eines neuen Rechtsstands: BGBl. Nr. 136/1980
  (500 S, 26. 3. 1980, einen Tag nach Ausgabe von BGBl. Nr. 118/1980), BGBl. Nr. 774/1974 (100 S, 21. 12. 1974, einen Tag nach Ausgabe von
  BGBl. Nr. 773/1974) und BGBl. Nr. 195/1963 (50 S, 27. 7. 1963, einen Tag nach Ausgabe von BGBl. Nr. 178/1963; hier ändert sich das Gesetz, nicht
  die Reihe, siehe `ermaechtigung_grenzfall_1963`). Die ersten beiden hängen an der Annahme, dass die Novellen mit dem Folgetag der Ausgabe
  in Kraft traten (Art. 49 B-VG): BGBl. Nr. 118/1980, 773/1974 und 115/1973 haben nach dem Text des Stücks keine eigene Inkrafttretensbestimmung (bei den
  älteren Gesetzen ist das nicht am Text geprüft). Einen Tag früher wäre jeder dieser Nennwerte unzulässig.
* **Werkstoff (`werkstoff_zulaessig`):** 93 Verordnungen verwenden einen Werkstoff, den das Gesetz der Zeit zulässt oder der Verordnung überlässt. Zwei
  Verordnungen von 1950 und 1951 (BGBl. Nr. 121/1950, 241/1951: Aluminium mit Magnesium) nennen ein Metall, das nicht in der Aufzählung des
  Scheidemünzengesetzes 1946 steht (‚Nickel, Kupfer, Aluminium, Zink oder Legierungen solcher Metalle‘). Ob die Aufzählung abschließend ist, sagt der Text
  nicht; das Ergebnis bleibt `offen` und ist nicht als Fehler gewertet.
* **Ermächtigung (`ermaechtigung_passt`):** In allen 95 Verordnungen nennt der Eingang das Gesetz, das am Tag der Verordnung für den Werkstoff galt. Die
  genannten Fassungen waren am Tag der Verordnung in Kraft (`fassungen_in_kraft`; für eine Fassung, die nicht in `belege` steht, wäre das Ergebnis `offen`).
* **Zeitfolge (`zeitfolge`):** Wo Ausgabe des Stücks und Ausgabetag bekannt sind (94 von 95), liegt die Verordnung nicht nach der Ausgabe des Stücks und die
  Ausgabe der Münzen nach ihr. Für BGBl. Nr. 234/1973 liest der Erzeuger das Ausgabedatum nicht aus dem Stück (der Text des PDF enthält die Verordnung nicht), das Ergebnis
  ist dort `offen`.
* **Titel (`titel_stimmt`):** Der Nennwert im Kurztitel stimmt in allen 95 Fällen mit dem im Titel der Verordnung überein.
* **Legierung (`anteile_ganz`, `feingewicht_stimmt`):** Wo der Text alle Bestandteile mit Zahlen nennt (89), ergeben sie 1000 Tausendteile. Bei
  Silbermünzen stimmt das Feingewicht mit Gewicht mal Silberanteil überein (79 von 80); ausgenommen BGBl. Nr. 135/1972 (25 S, `offen`): Der RIS-Text nennt dort
  ‚Feingehalt 10'4 Feinsilber‘ ohne Einheit und nicht, wie die anderen, ‚Feingewicht … g Feinsilber‘. Der Erzeuger liest das nicht (kein Raten).
* **Annahmegrenzen (`annahme_stimmt`):** Nur 20 Verordnungen (kleine Münzen) nennen sie; alle stimmen mit § 3 des Scheidemünzengesetzes 1963 (und den
  Vorgängern 1946 und 1953) überein. Für die übrigen 75 ist das Ergebnis `offen`.

## Nicht modelliert

* Auflage, Ausgabemenge und Höchstbetrag: Keine Verordnung nennt sie; es gibt nichts zu prüfen (`none`, nicht 0).
* Gewicht, Feingehalt und Durchmesser gegen die Gesetze der Zeit: Die Gesetze überlassen die Zusammensetzung der Verordnung (1946 § 1,
  1955 § 1 Abs 3, 1963 § 1 Abs 2); es gibt keine Vorgabe, gegen die geprüft werden könnte.
* Die Fassung im Eingang ist nicht auf die jüngste Novelle geprüft; viele Verordnungen zitieren das Gesetz ohne Fassung oder mit einer älteren.
* Das Erlöschen der Verordnungen mit der Einziehung (§ 20 Abs 1 Satz 2, § 10 Abs 3 des Scheidemünzengesetzes 1988): Dafür fehlt jede Einziehungsverordnung im Bestand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 95 Scheidemünzen-Verordnungen 1948–1988: Nennwert, Ermächtigung, Fassung, Zeitfolge, Legierung und Annahmegrenzen als Sätze über die ganze Liste | `nennwert_zulaessig`, `ermaechtigung_passt`, `fassungen_in_kraft`, `zeitfolge`, `feingewicht_stimmt`, `annahme_stimmt`, `anlaesse_verschieden`

namespace AustrianLawLean.Gruppen.Scheidemuenzen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

set_option maxRecDepth 100000

/-- **Satz (Bestand):** 95 Verordnungen. -/
theorem bestand : daten.length = 95 := by decide

/-- Jede Instanz trägt ein RIS-Dokument mit Bild. -/
theorem jede_hat_abbildung : daten.all hatAbbildung = true := by decide +kernel

/-- Die Bilder liegen in verschiedenen Dokumenten (kein Dokument gehört zu zwei Verordnungen). -/
theorem abbildungen_verschieden : ohneDoppelte (daten.filterMap (·.abbildung)) = true := by decide +kernel

/-- **Satz (§ 19 Abs 1 Scheidemünzengesetz 1988):** Das RIS führt für jede Instanz den 1. 1. 1989 als Inkrafttreten. -/
theorem inkraft_ris_einheitlich : daten.all inkraftRisStimmt = true := by decide +kernel

/-- 80 der 95 Verordnungen betreffen Silbermünzen. -/
theorem silbermuenzen_anzahl : (daten.filter fun m => werkstoff m == some Werkstoff.silber).length = 80 := by decide +kernel

/-- **Satz (keine Doppelten):** Nennwert und Bezeichnung (der Anlass) kommen nie zweimal vor. -/
theorem anlaesse_verschieden : ohneDoppelte (anlassSchluessel daten) = true := by decide +kernel

/-- Keine Fundstelle im BGBl kommt zweimal vor. -/
theorem fundstellen_verschieden : ohneDoppelte (daten.map (·.bgbl)) = true := by decide +kernel

/-- Kein RIS-Dokument (Titel) kommt zweimal vor. -/
theorem nor_verschieden : ohneDoppelte (daten.map (·.nor)) = true := by decide +kernel

/-- Jeder Rechtsstand trägt als Beginn den Folgetag der Ausgabe seines Stücks in `belege`. -/
theorem rechtsstaende_aus_belegen : rechtsstaende.all (rechtsstandAusBeleg belege) = true := by decide +kernel

/-- **Satz (Nennwert):** Der Nennwert gehört bei allen 95 Verordnungen zur Reihe, die am Tag der Verordnung für den Werkstoff galt. -/
theorem nennwert_zulaessig : alle daten nennwertZulaessig = ja := by decide +kernel

/-- Die Verordnung über 500 S (BGBl. Nr. 136/1980) mit dem 26. 3. 1980, dem ersten Tag der Silberreihe mit 500 S, ist zulässig, einen Tag früher
nicht. -/
theorem nennwert_grenzfall_1980 :
    ((daten.find? (·.gesetzesnummer == "10004320")).map nennwertZulaessig = some ja) ∧
    ((daten.find? (·.gesetzesnummer == "10004320")).map
      (fun m => nennwertZulaessig { m with verordnet := some ⟨1980, 3, 25⟩ }) = some nein) := by decide +kernel

/-- Die Verordnung über 100 S (BGBl. Nr. 774/1974) mit dem 21. 12. 1974, dem ersten Tag der Silberreihe mit 100 S, ist zulässig, einen Tag früher nicht. -/
theorem nennwert_grenzfall_1974 :
    ((daten.find? (·.gesetzesnummer == "10004188")).map nennwertZulaessig = some ja) ∧
    ((daten.find? (·.gesetzesnummer == "10004188")).map
      (fun m => nennwertZulaessig { m with verordnet := some ⟨1974, 12, 20⟩ }) = some nein) := by decide +kernel

/-- Die Verordnung über 50 S (BGBl. Nr. 195/1963) vom 27. 7. 1963 stützt sich auf das Scheidemünzengesetz 1963, das an dem Tag das Silbermünzengesetz
ablöst; einen Tag früher wäre dieser Eingang falsch. -/
theorem ermaechtigung_grenzfall_1963 :
    ((daten.find? (·.gesetzesnummer == "10003969")).map ermaechtigungPasst = some ja) ∧
    ((daten.find? (·.gesetzesnummer == "10003969")).map
      (fun m => ermaechtigungPasst { m with verordnet := some ⟨1963, 7, 26⟩ }) = some nein) := by decide +kernel

/-- **Satz (Werkstoff):** 93 Verordnungen verwenden einen Werkstoff, den das Gesetz der Zeit zulässt oder der Verordnung überlässt; für zwei (Aluminium mit
Magnesium, 1950 und 1951) bleibt es `offen`. Die Prüfung kennt kein `nein`, denn ob die Aufzählung der Metalle abschließend ist, sagt der Text nicht. -/
theorem werkstoff_zulaessig :
    zaehle daten werkstoffZulaessig ja = 93 ∧ zaehle daten werkstoffZulaessig offen = 2 := by decide +kernel

/-- **Satz (Ermächtigung):** Der Eingang nennt bei allen Verordnungen das Gesetz, das am Tag der Verordnung für den Werkstoff galt. -/
theorem ermaechtigung_passt : alle daten ermaechtigungPasst = ja := by decide +kernel

/-- **Satz (Fassungen):** Jede im Eingang genannte Fassung war am Tag der Verordnung in Kraft. -/
theorem fassungen_in_kraft : alle daten (fassungenInKraft belege) = ja := by decide +kernel

/-- **Satz (Zeitfolge):** Wo die Tage bekannt sind (94 von 95), ist die Verordnung nicht nach der Ausgabe des Stücks datiert und die Ausgabe der Münzen
liegt nach ihr; BGBl. Nr. 234/1973 bleibt `offen`. -/
theorem zeitfolge_beobachtet :
    zaehle daten zeitfolge ja = 94 ∧ zaehle daten zeitfolge nein = 0 ∧ zaehle daten zeitfolge offen = 1 := by decide +kernel

/-- **Satz (Titel):** Der Nennwert im Kurztitel stimmt bei allen Verordnungen mit dem im Titel überein. -/
theorem titel_stimmt : alle daten nennwertTitelStimmt = ja := by decide +kernel

/-- **Satz (Legierung):** Wo alle Anteile genannt sind (89), ergeben sie 1000 Tausendteile; bei 6 Verordnungen nennt der Text nicht alle. -/
theorem anteile_ganz :
    zaehle daten anteileGanz ja = 89 ∧ zaehle daten anteileGanz nein = 0 ∧ zaehle daten anteileGanz offen = 6 := by decide +kernel

/-- **Satz (Feingewicht):** Bei Silbermünzen ist das Feingewicht Gewicht mal Silberanteil (79 von 80; eine Verordnung nennt es ohne Einheit und bleibt `offen`);
bei den 15 Münzen ohne Silber nennt keine Verordnung ein Feingewicht. -/
theorem feingewicht_stimmt :
    zaehle daten feingewichtStimmt ja = 94 ∧ zaehle daten feingewichtStimmt nein = 0 ∧
    zaehle daten feingewichtStimmt offen = 1 := by decide +kernel

/-- **Satz (Annahmegrenzen):** Die 20 Verordnungen, die Annahmegrenzen nennen, stimmen mit dem Gesetz überein; für 75 ist nichts genannt. -/
theorem annahme_stimmt :
    zaehle daten annahmeStimmt ja = 20 ∧ zaehle daten annahmeStimmt nein = 0 ∧ zaehle daten annahmeStimmt offen = 75 := by decide +kernel

/-! ## Gegenproben: Die Prüfungen erreichen jeden Ausgang und schlagen an Mutanten an -/

/-- Eine erfundene Verordnung über 100 S aus Silber vom 2. 5. 1975, alle Angaben stimmig. -/
def muster : Muenze :=
  { gesetzesnummer := "0", nor := "NOR0", bgbl := ⟨BglTeil.alt, 1, 1975⟩, ausgabeBgbl := some ⟨1975, 5, 12⟩,
    verordnet := some ⟨1975, 5, 2⟩, nennwert := 10000, nennwertTitel := some 10000, bezeichnung := some "Muster", anlass := none,
    ausgabeAb := some ⟨1975, 5, 15⟩, metalle := some [Metall.silber, Metall.kupfer],
    anteile := some [⟨Metall.silber, 640⟩, ⟨Metall.kupfer, 360⟩], gewichtMg := some 20000, feingewichtMg := some 12800,
    durchmesserZehntelMm := some 340, annahme := some (Grenze.unbegrenzt, Grenze.unbegrenzt),
    ermaechtigung := some { stamm := smg1963, paragraphen := [1], fassungen := [⟨BglTeil.alt, 773, 1974⟩] },
    inkraftRis := ⟨1989, 1, 1⟩, abbildung := some "NOR1" }

/-- Eine erfundene Kursmünze zu 50 Groschen aus Kupfer, Aluminium und Nickel von 1960 (Annahmegrenzen 50 S und 25 S). -/
def musterKurs : Muenze :=
  { muster with
    nennwert := 50, nennwertTitel := some 50, bezeichnung := none, verordnet := some ⟨1960, 5, 2⟩,
    metalle := some [Metall.kupfer, Metall.aluminium], anteile := none, gewichtMg := some 3000, feingewichtMg := none,
    annahme := some (Grenze.bis 50, Grenze.bis 25), ermaechtigung := some { stamm := smg1953, paragraphen := [1], fassungen := [] } }

/-- Nennwert: Das Muster ist zulässig; ein unzulässiger Nennwert, zu frühe Silberausgabe, die Tage um die Rechtsstände 1950 (20 Groschen), 1960 (5 S), 1973 (10 S) und 1963
(Silber 5 S) auf beiden Seiten und fehlende Angaben. -/
theorem nennwert_gegenproben :
    nennwertZulaessig muster = ja ∧ nennwertZulaessig { muster with nennwert := 7 } = nein ∧
    nennwertZulaessig { muster with verordnet := some ⟨1955, 4, 29⟩ } = nein ∧
    nennwertZulaessig { muster with verordnet := some ⟨1955, 4, 30⟩, nennwert := 1000 } = ja ∧
    nennwertZulaessig { muster with verordnet := some ⟨1960, 7, 12⟩, nennwert := 500 } = nein ∧
    nennwertZulaessig { muster with verordnet := some ⟨1960, 7, 13⟩, nennwert := 500 } = ja ∧
    nennwertZulaessig { musterKurs with verordnet := some ⟨1950, 6, 24⟩, nennwert := 20 } = nein ∧
    nennwertZulaessig { musterKurs with verordnet := some ⟨1950, 6, 25⟩, nennwert := 20 } = ja ∧
    nennwertZulaessig { musterKurs with verordnet := some ⟨1973, 3, 6⟩, nennwert := 1000 } = nein ∧
    nennwertZulaessig { musterKurs with verordnet := some ⟨1973, 3, 7⟩, nennwert := 1000 } = ja ∧
    nennwertZulaessig { muster with verordnet := some ⟨1988, 12, 31⟩ } = ja ∧
    nennwertZulaessig { muster with verordnet := some ⟨1989, 1, 1⟩ } = offen ∧
    nennwertZulaessig { muster with verordnet := some ⟨1946, 9, 10⟩ } = offen ∧
    nennwertZulaessig { muster with verordnet := none } = offen ∧ nennwertZulaessig { muster with metalle := none } = offen := by decide

/-- Werkstoff: Magnesium ist vor dem Scheidemünzengesetz 1963 `offen`, danach `ja`; fehlende Angaben sind `offen`. -/
theorem werkstoff_gegenproben :
    werkstoffZulaessig muster = ja ∧ werkstoffZulaessig musterKurs = ja ∧
    werkstoffZulaessig { musterKurs with metalle := some [Metall.aluminium, Metall.magnesium] } = offen ∧
    werkstoffZulaessig { musterKurs with metalle := some [Metall.aluminium, Metall.magnesium], verordnet := some ⟨1963, 7, 26⟩ } = offen ∧
    werkstoffZulaessig { musterKurs with metalle := some [Metall.aluminium, Metall.magnesium], verordnet := some ⟨1963, 7, 27⟩ } = ja ∧
    werkstoffZulaessig { musterKurs with metalle := none } = offen ∧ werkstoffZulaessig { musterKurs with verordnet := none } = offen := by decide

/-- Ermächtigung: Ein falsches Gesetz, Silbermünzen nach dem Silbermünzengesetz und die Grenztage 26. und 27. 7. 1963 auf beiden Seiten. -/
theorem ermaechtigung_gegenproben :
    ermaechtigungPasst muster = ja ∧ ermaechtigungPasst musterKurs = ja ∧
    ermaechtigungPasst { muster with ermaechtigung := some { stamm := smg1953, paragraphen := [1], fassungen := [] } } = nein ∧
    ermaechtigungPasst { muster with verordnet := some ⟨1958, 5, 2⟩, nennwert := 2500, ermaechtigung := some ⟨smg1963, [1], []⟩ } = nein ∧
    ermaechtigungPasst { muster with verordnet := some ⟨1958, 5, 2⟩, nennwert := 2500, ermaechtigung := some ⟨silber1955, [1], []⟩ } = ja ∧
    ermaechtigungPasst { musterKurs with verordnet := some ⟨1963, 7, 26⟩ } = ja ∧
    ermaechtigungPasst { musterKurs with verordnet := some ⟨1963, 7, 27⟩ } = nein ∧
    ermaechtigungPasst { musterKurs with ermaechtigung := none } = offen ∧
    ermaechtigungPasst { muster with verordnet := some ⟨1954, 1, 1⟩ } = nein := by decide

/-- Fassungen: Eine Novelle, die erst am Folgetag der Ausgabe gilt, ist am Tag der Ausgabe noch nicht zitierbar (20. 12. 1974 nein, 21. 12. ja); eine
Fassung außerhalb von `belege` ist `offen`; ohne Fassung `ja`. -/
theorem fassungen_gegenproben :
    fassungenInKraft belege muster = ja ∧
    fassungenInKraft belege { muster with verordnet := some ⟨1974, 12, 20⟩ } = nein ∧
    fassungenInKraft belege { muster with verordnet := some ⟨1974, 12, 21⟩ } = ja ∧
    fassungenInKraft belege { muster with ermaechtigung := some ⟨smg1963, [1], [⟨BglTeil.alt, 154, 1967⟩]⟩ } = offen ∧
    fassungenInKraft belege musterKurs = ja ∧ fassungenInKraft belege { muster with ermaechtigung := none } = offen := by decide +kernel

/-- Zeitfolge: Eine Verordnung nach der Ausgabe des Stücks und eine Ausgabe der Münzen vor oder am Tag der Ausgabe des Stücks verletzen sie. -/
theorem zeitfolge_gegenproben :
    zeitfolge muster = ja ∧ zeitfolge { muster with verordnet := some ⟨1975, 5, 13⟩ } = nein ∧
    zeitfolge { muster with verordnet := some ⟨1975, 5, 12⟩ } = ja ∧
    zeitfolge { muster with ausgabeAb := some ⟨1975, 5, 12⟩ } = nein ∧
    zeitfolge { muster with ausgabeAb := some ⟨1975, 5, 13⟩ } = ja ∧ zeitfolge { muster with ausgabeBgbl := none } = offen := by decide

/-- Titel und Legierung: Ein abweichender Nennwert im Titel, Anteile, die nicht 1000 ergeben, und ein falsches Feingewicht (nach beiden Seiten) verletzen sie;
Münzen ohne Silber mit einem Feingewicht ebenfalls. -/
theorem legierung_gegenproben :
    nennwertTitelStimmt muster = ja ∧ nennwertTitelStimmt { muster with nennwertTitel := some 5000 } = nein ∧
    nennwertTitelStimmt { muster with nennwertTitel := none } = offen ∧
    anteileGanz muster = ja ∧ anteileGanz { muster with anteile := some [⟨Metall.silber, 640⟩, ⟨Metall.kupfer, 350⟩] } = nein ∧
    anteileGanz { muster with anteile := none } = offen ∧
    feingewichtStimmt muster = ja ∧ feingewichtStimmt { muster with feingewichtMg := some 12801 } = nein ∧
    feingewichtStimmt { muster with feingewichtMg := some 12799 } = nein ∧ feingewichtStimmt { muster with feingewichtMg := none } = offen ∧
    feingewichtStimmt musterKurs = ja ∧ feingewichtStimmt { musterKurs with feingewichtMg := some 100 } = nein := by decide

/-- Annahmegrenzen: Das Muster stimmt für jede Stufe (1 bis 5, 10 und 20, 50 und 100, höhere Nennwerte); je eine Abweichung nach unten und oben verletzt sie. -/
theorem annahme_gegenproben :
    annahmeStimmt musterKurs = ja ∧ annahmeStimmt { musterKurs with annahme := some (Grenze.bis 50, Grenze.bis 26) } = nein ∧
    annahmeStimmt { musterKurs with annahme := some (Grenze.bis 49, Grenze.bis 25) } = nein ∧
    annahmeStimmt { musterKurs with annahme := some (Grenze.unbegrenzt, Grenze.unbegrenzt) } = nein ∧
    annahmeStimmt { musterKurs with nennwert := 5, annahme := some (Grenze.bis 2, Grenze.bis 1) } = ja ∧
    annahmeStimmt { musterKurs with nennwert := 6, annahme := some (Grenze.bis 2, Grenze.bis 1) } = nein ∧
    annahmeStimmt { musterKurs with nennwert := 20, annahme := some (Grenze.bis 20, Grenze.bis 10) } = ja ∧
    annahmeStimmt { musterKurs with nennwert := 100, annahme := some (Grenze.bis 50, Grenze.bis 25) } = ja ∧
    annahmeStimmt { musterKurs with nennwert := 200, annahme := some (Grenze.unbegrenzt, Grenze.unbegrenzt) } = ja ∧
    annahmeStimmt { musterKurs with annahme := none } = offen := by decide

/-- Bestand und Rechtsstände: Eine doppelt aufgenommene Instanz, ein Anlass mit gleichem Nennwert, ein abweichendes Inkrafttreten, ein fehlendes Bild und ein
verschobener Beginn eines Rechtsstands machen die Sätze falsch. -/
theorem bestand_gegenproben :
    ohneDoppelte (anlassSchluessel [muster]) = true ∧ ohneDoppelte (anlassSchluessel [muster, { muster with gesetzesnummer := "1" }]) = false ∧
    ohneDoppelte (anlassSchluessel [muster, { muster with bezeichnung := none }, { muster with bezeichnung := none }]) = true ∧
    ohneDoppelte (anlassSchluessel [muster, { muster with nennwert := 5000 }]) = true ∧
    inkraftRisStimmt muster = true ∧ inkraftRisStimmt { muster with inkraftRis := ⟨1989, 1, 2⟩ } = false ∧
    hatAbbildung muster = true ∧ hatAbbildung { muster with abbildung := none } = false ∧
    rechtsstandAusBeleg belege (rechtsstaende.getD 8 ⟨smg1963, ⟨0, 1, 1⟩, [], [], smg1963, none⟩) = true ∧
    rechtsstandAusBeleg belege { (rechtsstaende.getD 8 ⟨smg1963, ⟨0, 1, 1⟩, [], [], smg1963, none⟩) with ab := ⟨1980, 3, 27⟩ } = false ∧
    rechtsstandAusBeleg belege { (rechtsstaende.getD 8 ⟨smg1963, ⟨0, 1, 1⟩, [], [], smg1963, none⟩) with ab := ⟨1980, 3, 25⟩ } = false := by
  decide +kernel

/-! ## Mutanten der Daten: Jeder Satz über die ganze Liste schlägt an einer Änderung der Daten an -/

/-- Die Sätze über die ganze Liste reagieren auf je zwei von Hand veränderte Kopien der echten Daten (der Befund ändert sich oder `ja` geht verloren):
ein Nennwert um 1 Groschen verschoben oder ein Datum der Verordnung auf 1946 gesetzt (Nennwert), ein falsches Stammgesetz im Eingang oder ein Datum
vor allen Rechtsständen (Ermächtigung), eine Fassung, die nicht in `belege` steht, oder ein zu frühes Datum (Fassungen), Ausgabe der Münzen am Tag der
Ausgabe des Stücks oder Verordnung nach der Ausgabe (Zeitfolge), falscher Nennwert im Titel (Titel), ein fehlender Anteil oder ein Feingewicht
um 1 Milligramm daneben (Legierung), vertauschte oder falsche Annahmegrenzen (Annahme), eine doppelt aufgenommene Instanz, ein gleicher Anlass mit
gleichem Nennwert, ein abweichendes Inkrafttreten, ein fehlendes oder doppeltes Bild und ein doppelt vorkommendes Fundstück (Bestand). -/
theorem datenmutanten :
    (alle (daten.map fun m => { m with nennwert := m.nennwert + 1 }) nennwertZulaessig = nein) ∧
    (alle (daten.map fun m => { m with verordnet := some ⟨1946, 1, 1⟩ }) nennwertZulaessig ≠ ja) ∧
    (alle (daten.map fun m => { m with ermaechtigung := m.ermaechtigung.map fun e => { e with stamm := smg1946 } }) ermaechtigungPasst = nein) ∧
    (alle (daten.map fun m => { m with verordnet := some ⟨1940, 1, 1⟩ }) ermaechtigungPasst ≠ ja) ∧
    (alle (daten.map fun m => { m with ermaechtigung := m.ermaechtigung.map fun e => { e with fassungen := [⟨BglTeil.alt, 999, 1999⟩] } })
        (fassungenInKraft belege) ≠ ja) ∧
    (alle (daten.map fun m => { m with verordnet := some ⟨1946, 1, 1⟩ }) (fassungenInKraft belege) = nein ∨
      alle (daten.map fun m => { m with verordnet := some ⟨1946, 1, 1⟩ }) (fassungenInKraft belege) = offen) ∧
    (zaehle (daten.map fun m => { m with ausgabeAb := m.ausgabeBgbl }) zeitfolge ja ≠ 94) ∧
    (zaehle (daten.map fun m => { m with verordnet := m.ausgabeBgbl.map Datum.folgetag }) zeitfolge nein ≠ 0) ∧
    (alle (daten.map fun m => { m with nennwertTitel := some 0 }) nennwertTitelStimmt = nein) ∧
    (zaehle (daten.map fun m => { m with anteile := m.anteile.map (·.take 1) }) anteileGanz ja ≠ 89) ∧
    (zaehle (daten.map fun m => { m with feingewichtMg := m.feingewichtMg.map (· + 1) }) feingewichtStimmt ja ≠ 94) ∧
    (zaehle (daten.map fun m => { m with annahme := m.annahme.map fun a => (a.2, a.1) }) annahmeStimmt ja ≠ 20) ∧
    (zaehle (daten.map fun m => { m with annahme := m.annahme.map fun _ => (Grenze.bis 3, Grenze.bis 3) }) annahmeStimmt ja ≠ 20) ∧
    (ohneDoppelte (anlassSchluessel (daten ++ (daten.filter fun m => m.bezeichnung.isSome).take 1)) = false) ∧
    (ohneDoppelte (anlassSchluessel (daten.map fun m => { m with bezeichnung := some "gleich", nennwert := 1 })) = false) ∧
    (daten.all (fun m => inkraftRisStimmt { m with inkraftRis := ⟨1989, 1, 2⟩ }) = false) ∧
    (daten.all (fun m => hatAbbildung { m with abbildung := none }) = false) ∧
    (ohneDoppelte (daten.map (·.bgbl) ++ (daten.take 1).map (·.bgbl)) = false) ∧
    (ohneDoppelte ((daten.filterMap (·.abbildung)) ++ (daten.take 1).filterMap (·.abbildung)) = false) ∧
    (rechtsstaende.all (fun r => rechtsstandAusBeleg belege { r with ab := Datum.folgetag r.ab }) = false) := by decide +kernel

end AustrianLawLean.Gruppen.Scheidemuenzen
