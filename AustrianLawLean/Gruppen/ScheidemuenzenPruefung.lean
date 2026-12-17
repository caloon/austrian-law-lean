import AustrianLawLean.Gruppen.ScheidemuenzenDaten

/-!
# Gruppe ‚Ausgabe von Scheidemünzen‘: Sätze über die ganze Liste

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Instanzen (`Scheidemuenzen.daten`, erzeugt von `tools/gruppen_formal.py` aus dem
RIS, Fassung vom 16. 12. 2026, und aus den Stücken des alten BGBl) und die Prüffunktionen (`AustrianLawLean/Gruppen/Scheidemuenzen.lean`) sind
getrennt von diesen Sätzen. Die Rechtsgrundlagen (Scheidemünzengesetz 1988 §§ 8, 10, 19, 20 und die Gesetze der Zeit) stehen im Kopf von
`AustrianLawLean/Gruppen/Scheidemuenzen.lean` und in `belege`.

## Befunde

* **Bestand (`bestand`, Zählprobe):** 95 Verordnungen, alle mit einer Fundstelle im BGBl vor der Teilung (1948 bis 1988), je genau einem Bild im RIS-Dokument
  (`jede_hat_abbildung`, `abbildungen_verschieden`) und dem 1. 1. 1989 als Inkrafttreten im RIS (`inkraft_ris_einheitlich`, der RIS-Wert; § 19 Abs 1 des
  Scheidemünzengesetzes 1988 nennt diesen Tag für das Gesetz, und § 20 Abs 1 erklärt die Verordnungen zu Bundesgesetzen). 80 sind Silbermünzen
  (`silbermuenzen_anzahl`, Zählprobe), 22 tragen keine Bezeichnung im Kurztitel (Kurs- und ältere Gedenkmünzen; 13 davon aus Silber).
* **Keine Doppelten (`bezeichnungen_je_nennwert_verschieden`, `ausgabetage_je_nennwert_verschieden`, `fundstellen_verschieden`, `nor_verschieden`):** Nennwert und
  Bezeichnung im Kurztitel kommen nie zweimal vor (73 Instanzen mit Bezeichnung); für alle 95 (auch die 22 ohne Bezeichnung) kommt kein Nennwert mit demselben Tag der Ausgabe der Münzen
  zweimal vor; keine Fundstelle und kein Dokument kommt zweimal vor. **Eine Serie ist kein Doppel (`anlass_serie_olympia`):** Vier Verordnungen über 100 S (BGBl. Nr. 774/1974, 436/1975,
  454/1975, 619/1975, 1. bis 4. Ausgabe) haben denselben Nennwert und denselben Anlass (‚der XII. Olympischen Winterspiele in Innsbruck im Jahre 1976‘), aber verschiedene Ausgabetage
  (23. 12. 1974, 16. 9. 1975, 18. 11. 1975, 4. 2. 1976); es ist der einzige Anlass mit mehreren Ausgaben.
* **Nennwert in der Reihe der Zeit (`nennwert_zulaessig`, `nennwert_zulaessig_bei_ausgabe`, `nennwert_grenzfall_1980`, `nennwert_grenzfall_1974`):** Jeder der 95 Nennwerte gehört zu der
  Reihe, die am Tag der Verordnung galt, und zu der, die am Tag der Ausgabe der Münzen galt. Drei Verordnungen liegen auf dem ersten Tag eines neuen Rechtsstands: BGBl. Nr. 136/1980
  (500 S, 26. 3. 1980, einen Tag nach Ausgabe von BGBl. Nr. 118/1980), BGBl. Nr. 774/1974 (100 S, 21. 12. 1974, einen Tag nach Ausgabe von
  BGBl. Nr. 773/1974) und BGBl. Nr. 195/1963 (50 S, 27. 7. 1963, einen Tag nach Ausgabe von BGBl. Nr. 178/1963; hier ändert sich das Gesetz, nicht
  die Reihe, siehe `ermaechtigung_grenzfall_1963`). Die ersten beiden hängen an Art 49 Abs 1 B-VG (siehe Modulkopf von `AustrianLawLean/Gruppen/Scheidemuenzen.lean`): Folgetag der Ausgabe
  des BGBl, wenn das Gesetz nichts anderes bestimmt. Die neun Gesetze, die die Reihen ändern, haben nach dem Text der Stücke keine eigene Inkrafttretensbestimmung. Einen Tag früher
  wäre jeder dieser Nennwerte vom Modell nicht gedeckt.
* **Werkstoff (`werkstoff_zulaessig`):** 93 Verordnungen verwenden einen Werkstoff, den das Gesetz der Zeit zulässt oder der Verordnung überlässt. Zwei
  Verordnungen von 1950 und 1951 (BGBl. Nr. 121/1950, 241/1951: Aluminium mit Magnesium) nennen ein Metall, das nicht in der Aufzählung des
  Scheidemünzengesetzes 1946 steht (‚Nickel, Kupfer, Aluminium, Zink oder Legierungen solcher Metalle‘). Ob die Aufzählung abschließend ist, sagt der Text
  nicht; das Ergebnis bleibt `offen` und ist nicht als Fehler gewertet. BGBl. Nr. 241/1951 ist durch BGBl. Nr. 427/1979 geändert (kein Magnesium mehr nötig, ‚aus technischen Gründen‘);
  die Daten geben den Stand von 1951 an.
* **Ermächtigung (`ermaechtigung_passt`, `ermaechtigung_passt_bei_ausgabe`):** In allen 95 Verordnungen nennt der Eingang das Gesetz, das am Tag der Verordnung für den Werkstoff galt,
  und dasselbe gilt am Tag der Ausgabe der Münzen. Die genannten Fassungen ändern das genannte Gesetz und waren am Tag der Verordnung in Kraft
  (`fassungen_in_kraft`; für eine Fassung, die nicht in `belege` steht, wäre das Ergebnis `offen`).
* **Zeitfolge (`zeitfolge`):** Bei allen 95 liegt die Verordnung nicht nach der Ausgabe des Stücks und die Ausgabe der Münzen nach ihr. Für BGBl. Nr. 234/1973 steht die Verordnung im
  Stück mit den Nummern 233 bis 237 (51. Stück, ausgegeben am 22. 5. 1973); das PDF unter der Nummer 234 enthält ein anderes Stück, der Erzeuger liest den Tag deshalb aus dem Nachbarstück.
* **Titel (`titel_stimmt`):** Der Nennwert im Kurztitel stimmt in allen 95 Fällen mit dem im Titel der Verordnung überein.
* **Legierung (`anteile_ganz`, `feingewicht_stimmt`):** Wo der Text alle Bestandteile mit Zahlen nennt (88), ergeben sie 1000 Tausendteile. Bei 7 Verordnungen ist das nicht zu prüfen: 6 nennen nur einen
  Anteil (‚Aluminiumgehalt von 8,5 v. H.‘, ‚Magnesiumgehalt von 1,5 v. H.‘) oder nur das Metall, eine (BGBl. Nr. 174/1974, 10 S) nennt 750 und 250 Tausendteile ‚mit einem Reinnickelkern‘ (der Kern ist
  nicht in den Anteilen). Bei Silbermünzen stimmt das Feingewicht mit Gewicht mal Silberanteil überein (79 von 80); ausgenommen BGBl. Nr. 135/1972 (25 S, `offen`): Der RIS-Text nennt dort
  ‚Feingehalt 10'4 Feinsilber‘ ohne Einheit und nicht, wie die anderen, ‚Feingewicht … g Feinsilber‘. Der Erzeuger liest das nicht (kein Raten).
* **Annahmegrenzen (`annahme_stimmt`):** Nur 20 Verordnungen (13 Silbermünzen, 7 unedle Münzen) nennen sie (eine 21., BGBl. Nr. 241/1951, nennt sie in einer Formulierung, die der Erzeuger nicht liest:
  `none`); alle 20 stimmen mit dem Gesetz überein, das am Tag der Verordnung galt (Scheidemünzengesetz 1946 § 4, 1953 § 3, Silbermünzengesetz 1955 § 3 Abs 1, Scheidemünzengesetz 1963 § 3 Abs 1 und 4).
  Die Gesetze 1946 und 1953 lassen im Privatverkehr die höheren Werte nur bis 100 S annehmen, das Gesetz 1963 ohne Begrenzung (`annahme_zeitabhaengig`). Für die übrigen 75 ist das Ergebnis `offen`.

## Nicht modelliert

* Auflage, Ausgabemenge und Höchstbetrag: Keine Verordnung nennt sie; es gibt nichts zu prüfen (`none`, nicht 0).
* Gewicht, Feingehalt und Durchmesser gegen die Gesetze der Zeit: Die Gesetze überlassen die Zusammensetzung der Verordnung (1946 § 1,
  1955 § 1 Abs 3, 1963 § 1 Abs 2); es gibt keine Vorgabe, gegen die geprüft werden könnte.
* Die Fassung im Eingang ist nicht auf die jüngste Novelle geprüft; viele Verordnungen zitieren das Gesetz ohne Fassung oder mit einer älteren.
* Das Erlöschen der Verordnungen mit der Einziehung (§ 20 Abs 1 Satz 2, § 10 Abs 3 des Scheidemünzengesetzes 1988): Dafür fehlt jede Einziehungsverordnung im Bestand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 95 Scheidemünzen-Verordnungen 1948–1988: Nennwert, Ermächtigung, Fassung, Zeitfolge, Legierung und Annahmegrenzen als Sätze über die ganze Liste | `nennwert_zulaessig`, `ermaechtigung_passt`, `fassungen_in_kraft`, `zeitfolge`, `feingewicht_stimmt`, `annahme_stimmt`, `bezeichnungen_je_nennwert_verschieden`, `ausgabetage_je_nennwert_verschieden`

namespace AustrianLawLean.Gruppen.Scheidemuenzen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

set_option maxRecDepth 100000

/-- **Zählprobe (Bestand):** 95 Verordnungen. Eine Zählprobe, kein Satz mit Wert; sie hält fest, dass der Erzeuger keine Instanz verliert. -/
theorem bestand : daten.length = 95 := by decide

/-- Jede Instanz trägt ein RIS-Dokument mit Bild. -/
theorem jede_hat_abbildung : daten.all hatAbbildung = true := by decide +kernel

/-- Die Bilder liegen in verschiedenen Dokumenten (kein Dokument gehört zu zwei Verordnungen). -/
theorem abbildungen_verschieden : ohneDoppelte (daten.filterMap (·.abbildung)) = true := by decide +kernel

/-- **RIS-Wert (§ 19 Abs 1 Scheidemünzengesetz 1988):** Das RIS führt für jede Instanz den 1. 1. 1989 als Inkrafttreten. Das ist der Wert, den das RIS aus dem Gesetz übernimmt,
keine Prüfung der einzelnen Verordnung. -/
theorem inkraft_ris_einheitlich : daten.all inkraftRisStimmt = true := by decide +kernel

/-- **Zählprobe:** 80 der 95 Verordnungen betreffen Silbermünzen. -/
theorem silbermuenzen_anzahl : (daten.filter fun m => werkstoff m == some Werkstoff.silber).length = 80 := by decide +kernel

/-- **Satz (keine Doppelten, Bezeichnung):** Nennwert und Bezeichnung im Kurztitel kommen nie zweimal vor. Das prüft nur die 73 Instanzen mit Bezeichnung;
die 22 ohne Bezeichnung (Kurs- und ältere Gedenkmünzen, darunter 13 aus Silber) deckt `ausgabetage_je_nennwert_verschieden`. -/
theorem bezeichnungen_je_nennwert_verschieden : ohneDoppelte (bezeichnungSchluessel daten) = true := by decide +kernel

/-- **Satz (keine Doppelten, Ausgabetag):** Kein Nennwert kommt mit demselben Tag der Ausgabe der Münzen zweimal vor (für alle 95 Instanzen, mit und ohne Bezeichnung). -/
theorem ausgabetage_je_nennwert_verschieden : ohneDoppelte (ausgabetagSchluessel daten) = true := by decide +kernel

/-- **Serie (kein Doppel):** Der einzige Anlass, zu dem mehrere Verordnungen desselben Nennwerts bestehen, sind die Olympischen Winterspiele in Innsbruck 1976 (100 S): vier Ausgaben
(BGBl. Nr. 774/1974, 436/1975, 454/1975, 619/1975) mit demselben Anlass und verschiedenen Ausgabetagen. -/
theorem anlass_serie_olympia :
    (mehrfach (anlassSchluessel daten)).length = 1 ∧
    (mehrfach (anlassSchluessel daten)).map (fun k => (k.1, (anlassSchluessel daten).filter (· == k) |>.length)) = [(10000, 4)] ∧
    (daten.filter fun m => m.nennwert == 10000 && m.anlass == some "der XII. Olympischen Winterspiele in Innsbruck im Jahre 1976").length = 4 := by decide +kernel

/-- Keine Fundstelle im BGBl kommt zweimal vor. -/
theorem fundstellen_verschieden : ohneDoppelte (daten.map (·.bgbl)) = true := by decide +kernel

/-- Kein RIS-Dokument (Titel) kommt zweimal vor. -/
theorem nor_verschieden : ohneDoppelte (daten.map (·.nor)) = true := by decide +kernel

/-- Jeder Rechtsstand trägt als Beginn den Folgetag der Ausgabe seines Stücks in `belege`. -/
theorem rechtsstaende_aus_belegen : rechtsstaende.all (rechtsstandAusBeleg belege) = true := by decide +kernel

/-- **Satz (Nennwert):** Der Nennwert gehört bei allen 95 Verordnungen zur Reihe, die am Tag der Verordnung für den Werkstoff galt. -/
theorem nennwert_zulaessig : alle daten nennwertZulaessig = ja := by decide +kernel

/-- **Satz (Nennwert bei Ausgabe):** Der Nennwert gehört bei allen 95 Verordnungen auch zur Reihe, die an dem Tag galt, an dem die Münzen ausgegeben werden. Das schließt die Lücke, dass eine Verordnung vor
einer Änderung der Reihe ergeht und ihre Münzen erst danach ausgegeben werden (z. B. 20 S in Silber nach dem 25. 3. 1980). -/
theorem nennwert_zulaessig_bei_ausgabe : alle daten nennwertZulaessigBeiAusgabe = ja := by decide +kernel

/-- Die Verordnung über 500 S (BGBl. Nr. 136/1980) mit dem 26. 3. 1980, dem ersten Tag der Silberreihe mit 500 S, ist vom Modell gedeckt, einen Tag früher
nicht (`nein` heißt ‚vom Modell nicht gedeckt‘: Eine Verordnung auf ein erst später in Kraft tretendes Gesetz kann zulässig sein, wenn sie erst mit dessen Inkrafttreten wirksam wird). -/
theorem nennwert_grenzfall_1980 :
    ((daten.find? (·.gesetzesnummer == "10004320")).map nennwertZulaessig = some ja) ∧
    ((daten.find? (·.gesetzesnummer == "10004320")).map
      (fun m => nennwertZulaessig { m with verordnet := some ⟨1980, 3, 25⟩ }) = some nein) := by decide +kernel

/-- Die Verordnung über 100 S (BGBl. Nr. 774/1974) mit dem 21. 12. 1974, dem ersten Tag der Silberreihe mit 100 S, ist vom Modell gedeckt, einen Tag früher nicht. -/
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

/-- **Satz (Ermächtigung bei Ausgabe):** Der Eingang nennt bei allen Verordnungen auch das Gesetz, das am Tag der Ausgabe der Münzen für den Werkstoff gilt. -/
theorem ermaechtigung_passt_bei_ausgabe : alle daten ermaechtigungPasstBeiAusgabe = ja := by decide +kernel

/-- **Satz (Fassungen):** Jede im Eingang genannte Fassung ändert das genannte Gesetz (`aendert` in `belege`) und war am Tag der Verordnung in Kraft. -/
theorem fassungen_in_kraft : alle daten (fassungenInKraft belege) = ja := by decide +kernel

/-- **Satz (Zeitfolge):** Bei allen 95 Verordnungen ist die Verordnung nicht nach der Ausgabe des Stücks datiert und die Ausgabe der Münzen liegt nach ihr
(für BGBl. Nr. 234/1973 liest der Erzeuger den Tag aus dem Nachbarstück). -/
theorem zeitfolge_beobachtet :
    zaehle daten zeitfolge ja = 95 ∧ zaehle daten zeitfolge nein = 0 ∧ zaehle daten zeitfolge offen = 0 := by decide +kernel

/-- **Satz (Titel):** Der Nennwert im Kurztitel stimmt bei allen Verordnungen mit dem im Titel überein. -/
theorem titel_stimmt : alle daten nennwertTitelStimmt = ja := by decide +kernel

/-- **Satz (Legierung):** Wo alle Anteile genannt sind (88), ergeben sie 1000 Tausendteile; bei 7 Verordnungen nennt der Text nur einen Anteil oder nur das Metall oder (BGBl. Nr. 174/1974)
einen Reinnickelkern, den die Anteile nicht enthalten. -/
theorem anteile_ganz :
    zaehle daten anteileGanz ja = 88 ∧ zaehle daten anteileGanz nein = 0 ∧ zaehle daten anteileGanz offen = 7 := by decide +kernel

/-- **Satz (Feingewicht):** Bei Silbermünzen ist das Feingewicht Gewicht mal Silberanteil (79 von 80; eine Verordnung nennt es ohne Einheit und bleibt `offen`);
bei den 15 Münzen ohne Silber nennt keine Verordnung ein Feingewicht. -/
theorem feingewicht_stimmt :
    zaehle daten feingewichtStimmt ja = 94 ∧ zaehle daten feingewichtStimmt nein = 0 ∧
    zaehle daten feingewichtStimmt offen = 1 := by decide +kernel

/-- **Satz (Annahmegrenzen):** Die 20 Verordnungen, die Annahmegrenzen nennen, stimmen mit dem Gesetz überein, das am Tag der Verordnung für den Werkstoff galt; für 75 ist nichts genannt. -/
theorem annahme_stimmt :
    zaehle daten annahmeStimmt ja = 20 ∧ zaehle daten annahmeStimmt nein = 0 ∧ zaehle daten annahmeStimmt offen = 75 := by decide +kernel

/-- **Annahmegrenzen nach der Zeit:** Dieselben Angaben, auf den 1. 1. 1950 datiert, stimmen bei den unedlen Münzen über 1 S nicht (Scheidemünzengesetz 1946/1953: im Privatverkehr die höheren Werte nur
bis 100 S), bei den Silbermünzen sind sie vor dem Silbermünzengesetz 1955 `offen`: Die zwei unedlen Verordnungen von 1968 und 1974 (5 S und 10 S ohne Begrenzung) werden `nein`. -/
theorem annahme_zeitabhaengig :
    zaehle (daten.map fun m => { m with verordnet := some ⟨1950, 1, 1⟩ }) annahmeStimmt nein = 2 := by decide +kernel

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

/-- Fassungen: Eine Novelle, die erst am Folgetag der Ausgabe gilt, ist am Tag der Ausgabe noch nicht zitierbar (20. 12. 1974 nein, 21. 12. ja; ebenso die Kundmachung BGBl. Nr. 131/1981
am 17. und 18. 3. 1981); eine Fassung außerhalb von `belege` ist `offen`; ohne Fassung `ja`; eine Fassung, die ein anderes Gesetz ändert als das genannte, ist `nein`. -/
theorem fassungen_gegenproben :
    fassungenInKraft belege muster = ja ∧
    fassungenInKraft belege { muster with verordnet := some ⟨1974, 12, 20⟩ } = nein ∧
    fassungenInKraft belege { muster with verordnet := some ⟨1974, 12, 21⟩ } = ja ∧
    fassungenInKraft belege { muster with ermaechtigung := some ⟨smg1963, [1], [⟨BglTeil.alt, 154, 1967⟩]⟩ } = offen ∧
    fassungenInKraft belege { muster with ermaechtigung := some ⟨smg1963, [1], [⟨BglTeil.alt, 131, 1981⟩]⟩, verordnet := some ⟨1981, 3, 17⟩ } = nein ∧
    fassungenInKraft belege { muster with ermaechtigung := some ⟨smg1963, [1], [⟨BglTeil.alt, 131, 1981⟩]⟩, verordnet := some ⟨1981, 3, 18⟩ } = ja ∧
    fassungenInKraft belege { muster with ermaechtigung := some ⟨silber1955, [1], [⟨BglTeil.alt, 773, 1974⟩]⟩ } = nein ∧
    fassungenInKraft belege { muster with ermaechtigung := some ⟨smg1946, [1], [⟨BglTeil.alt, 115, 1973⟩]⟩ } = nein ∧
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

/-- Annahmegrenzen: Das Muster stimmt für jede Stufe (1 bis 5, 10 und 20, 50 und 100, höhere Nennwerte); je eine Abweichung nach unten und oben verletzt sie. Die Grenze für die höheren Werte im
Privatverkehr hängt an der Zeit: 100 S nach dem Gesetz 1946 und 1953 (hier 1950 und 1960), ohne Begrenzung ab dem 27. 7. 1963 (Grenztage 26. und 27. 7. 1963); für Silber vor dem Silbermünzengesetz 1955
ist nichts zu prüfen (`offen`). -/
theorem annahme_gegenproben :
    annahmeStimmt musterKurs = ja ∧ annahmeStimmt { musterKurs with annahme := some (Grenze.bis 50, Grenze.bis 26) } = nein ∧
    annahmeStimmt { musterKurs with annahme := some (Grenze.bis 49, Grenze.bis 25) } = nein ∧
    annahmeStimmt { musterKurs with annahme := some (Grenze.unbegrenzt, Grenze.unbegrenzt) } = nein ∧
    annahmeStimmt { musterKurs with nennwert := 5, annahme := some (Grenze.bis 2, Grenze.bis 1) } = ja ∧
    annahmeStimmt { musterKurs with nennwert := 6, annahme := some (Grenze.bis 2, Grenze.bis 1) } = nein ∧
    annahmeStimmt { musterKurs with nennwert := 20, annahme := some (Grenze.bis 20, Grenze.bis 10) } = ja ∧
    annahmeStimmt { musterKurs with nennwert := 100, annahme := some (Grenze.bis 50, Grenze.bis 25) } = ja ∧
    annahmeStimmt { musterKurs with nennwert := 200, annahme := some (Grenze.unbegrenzt, Grenze.bis 100) } = ja ∧
    annahmeStimmt { musterKurs with nennwert := 200, annahme := some (Grenze.unbegrenzt, Grenze.unbegrenzt) } = nein ∧
    annahmeStimmt { musterKurs with nennwert := 200, verordnet := some ⟨1950, 5, 1⟩, annahme := some (Grenze.unbegrenzt, Grenze.unbegrenzt) } = nein ∧
    annahmeStimmt { musterKurs with nennwert := 200, verordnet := some ⟨1950, 5, 1⟩, annahme := some (Grenze.unbegrenzt, Grenze.bis 100) } = ja ∧
    annahmeStimmt { musterKurs with nennwert := 200, verordnet := some ⟨1963, 7, 26⟩, annahme := some (Grenze.unbegrenzt, Grenze.unbegrenzt) } = nein ∧
    annahmeStimmt { musterKurs with nennwert := 200, verordnet := some ⟨1963, 7, 27⟩, annahme := some (Grenze.unbegrenzt, Grenze.unbegrenzt) } = ja ∧
    annahmeStimmt { musterKurs with nennwert := 200, verordnet := some ⟨1963, 7, 27⟩, annahme := some (Grenze.unbegrenzt, Grenze.bis 100) } = nein ∧
    annahmeStimmt { musterKurs with nennwert := 200, verordnet := some ⟨1946, 9, 11⟩, annahme := some (Grenze.unbegrenzt, Grenze.bis 100) } = ja ∧
    annahmeStimmt { musterKurs with nennwert := 200, verordnet := some ⟨1946, 9, 10⟩, annahme := some (Grenze.unbegrenzt, Grenze.bis 100) } = offen ∧
    annahmeStimmt { muster with verordnet := some ⟨1958, 5, 2⟩, nennwert := 2500 } = ja ∧
    annahmeStimmt { muster with verordnet := some ⟨1958, 5, 2⟩, nennwert := 2500, annahme := some (Grenze.unbegrenzt, Grenze.bis 100) } = nein ∧
    annahmeStimmt { muster with verordnet := some ⟨1954, 5, 2⟩, nennwert := 2500 } = offen ∧
    annahmeStimmt { musterKurs with annahme := none } = offen ∧ annahmeStimmt { musterKurs with verordnet := none } = offen := by decide

/-- Nennwert und Ermächtigung am Tag der Ausgabe der Münzen: Das Muster besteht beide; eine Ausgabe nach dem Ende der Reihe (31. 12. 1988 gilt noch, 1. 1. 1989 nicht), vor einem Rechtsstand und
eine Silbermünze zu 20 S, die erst nach dem 25. 3. 1980 ausgegeben wird (die Verordnung vom Februar 1980 wäre am Tag der Verordnung zulässig), erreichen `nein` oder `offen`. -/
theorem bei_ausgabe_gegenproben :
    nennwertZulaessigBeiAusgabe muster = ja ∧ ermaechtigungPasstBeiAusgabe muster = ja ∧
    nennwertZulaessig { muster with nennwert := 2000, verordnet := some ⟨1980, 2, 20⟩, ausgabeAb := some ⟨1980, 4, 1⟩ } = ja ∧
    nennwertZulaessigBeiAusgabe { muster with nennwert := 2000, verordnet := some ⟨1980, 2, 20⟩, ausgabeAb := some ⟨1980, 4, 1⟩ } = nein ∧
    nennwertZulaessigBeiAusgabe { muster with nennwert := 2000, verordnet := some ⟨1980, 2, 20⟩, ausgabeAb := some ⟨1980, 3, 25⟩ } = ja ∧
    nennwertZulaessigBeiAusgabe { muster with ausgabeAb := some ⟨1988, 12, 31⟩ } = ja ∧
    nennwertZulaessigBeiAusgabe { muster with ausgabeAb := some ⟨1989, 1, 1⟩ } = offen ∧
    nennwertZulaessigBeiAusgabe { muster with ausgabeAb := none } = offen ∧
    ermaechtigungPasstBeiAusgabe { musterKurs with verordnet := some ⟨1963, 7, 20⟩, ausgabeAb := some ⟨1963, 7, 27⟩ } = nein ∧
    ermaechtigungPasstBeiAusgabe { musterKurs with verordnet := some ⟨1963, 7, 20⟩, ausgabeAb := some ⟨1963, 7, 26⟩ } = ja ∧
    ermaechtigungPasstBeiAusgabe { muster with ausgabeAb := none } = offen := by decide

/-- Bestand und Rechtsstände: Eine doppelt aufgenommene Instanz, eine Bezeichnung mit gleichem Nennwert, ein gleicher Nennwert mit gleichem Ausgabetag (auch ohne Bezeichnung), eine Serie (gleicher
Anlass, verschiedene Ausgabetage), ein abweichendes Inkrafttreten, ein fehlendes Bild und ein verschobener Beginn eines Rechtsstands machen die Sätze falsch oder zeigen sich. -/
theorem bestand_gegenproben :
    ohneDoppelte (bezeichnungSchluessel [muster]) = true ∧ ohneDoppelte (bezeichnungSchluessel [muster, { muster with gesetzesnummer := "1" }]) = false ∧
    ohneDoppelte (bezeichnungSchluessel [muster, { muster with bezeichnung := none }, { muster with bezeichnung := none }]) = true ∧
    ohneDoppelte (bezeichnungSchluessel [muster, { muster with nennwert := 5000 }]) = true ∧
    ohneDoppelte (ausgabetagSchluessel [muster, { muster with bezeichnung := none }]) = false ∧
    ohneDoppelte (ausgabetagSchluessel [muster, { muster with ausgabeAb := some ⟨1975, 5, 16⟩ }]) = true ∧
    ohneDoppelte (ausgabetagSchluessel [muster, { muster with nennwert := 5000 }]) = true ∧
    mehrfach (anlassSchluessel [{ muster with anlass := some "A" }, { muster with anlass := some "A", ausgabeAb := some ⟨1976, 1, 1⟩ },
      { muster with anlass := some "B" }]) = [(10000, "A")] ∧ mehrfach (anlassSchluessel [muster]) = [] ∧
    inkraftRisStimmt muster = true ∧ inkraftRisStimmt { muster with inkraftRis := ⟨1989, 1, 2⟩ } = false ∧
    hatAbbildung muster = true ∧ hatAbbildung { muster with abbildung := none } = false ∧
    rechtsstandAusBeleg belege (rechtsstaende.getD 8 ⟨smg1963, ⟨0, 1, 1⟩, [], [], smg1963, none, [], [], Grenze.unbegrenzt⟩) = true ∧
    rechtsstandAusBeleg belege { (rechtsstaende.getD 8 ⟨smg1963, ⟨0, 1, 1⟩, [], [], smg1963, none, [], [], Grenze.unbegrenzt⟩) with ab := ⟨1980, 3, 27⟩ } = false ∧
    rechtsstandAusBeleg belege { (rechtsstaende.getD 8 ⟨smg1963, ⟨0, 1, 1⟩, [], [], smg1963, none, [], [], Grenze.unbegrenzt⟩) with ab := ⟨1980, 3, 25⟩ } = false := by
  decide +kernel

/-! ## Mutanten der Daten: Jeder Satz über die ganze Liste schlägt an einer Änderung der Daten an -/

/-- Die Sätze über die ganze Liste reagieren auf je zwei von Hand veränderte Kopien der echten Daten (der Befund ändert sich oder `ja` geht verloren):
ein Nennwert um 1 Groschen verschoben oder ein Datum der Verordnung auf 1946 gesetzt (Nennwert), eine Ausgabe der Münzen vor allen Rechtsständen oder nach dem Ende (Nennwert und Ermächtigung bei Ausgabe),
ein falsches Stammgesetz im Eingang oder ein Datum vor allen Rechtsständen (Ermächtigung), eine Fassung, die nicht in `belege` steht, ein zu frühes Datum oder ein Beleg, der ein anderes Gesetz ändert (Fassungen),
Ausgabe der Münzen am Tag der Ausgabe des Stücks, Verordnung nach der Ausgabe oder fehlender Tag der Ausgabe (Zeitfolge), falscher Nennwert im Titel (Titel), ein fehlender Anteil oder ein Feingewicht
um 1 Milligramm daneben (Legierung), ein Magnesiumzusatz in einer Münze der 1950er Jahre (Werkstoff), vertauschte oder falsche Annahmegrenzen oder das Datum der Verordnung vor dem Gesetz 1963 (Annahme),
eine doppelt aufgenommene Instanz, ein gleiches Paar aus Nennwert und Bezeichnung, aus Nennwert und Ausgabetag oder eine zweite Serie (Bestand), ein abweichendes Inkrafttreten, ein fehlendes oder doppeltes Bild und ein
doppelt vorkommendes Fundstück (Bestand). -/
theorem datenmutanten :
    (alle (daten.map fun m => { m with nennwert := m.nennwert + 1 }) nennwertZulaessig = nein) ∧
    (alle (daten.map fun m => { m with verordnet := some ⟨1946, 1, 1⟩ }) nennwertZulaessig ≠ ja) ∧
    (alle (daten.map fun m => { m with ausgabeAb := some ⟨1946, 1, 1⟩ }) nennwertZulaessigBeiAusgabe ≠ ja) ∧
    (alle (daten.map fun m => { m with ausgabeAb := some ⟨1989, 1, 1⟩ }) ermaechtigungPasstBeiAusgabe ≠ ja) ∧
    (alle (daten.map fun m => { m with ermaechtigung := m.ermaechtigung.map fun e => { e with stamm := smg1946 } }) ermaechtigungPasst = nein) ∧
    (alle (daten.map fun m => { m with verordnet := some ⟨1940, 1, 1⟩ }) ermaechtigungPasst ≠ ja) ∧
    (alle (daten.map fun m => { m with ermaechtigung := m.ermaechtigung.map fun e => { e with fassungen := [⟨BglTeil.alt, 999, 1999⟩] } })
        (fassungenInKraft belege) ≠ ja) ∧
    (alle (daten.map fun m => { m with verordnet := some ⟨1946, 1, 1⟩ }) (fassungenInKraft belege) = nein ∨
      alle (daten.map fun m => { m with verordnet := some ⟨1946, 1, 1⟩ }) (fassungenInKraft belege) = offen) ∧
    (alle daten (fassungenInKraft (belege.map fun b => { b with aendert := ⟨BglTeil.alt, 1, 1⟩ })) = nein) ∧
    (zaehle (daten.map fun m => { m with ausgabeAb := m.ausgabeBgbl }) zeitfolge ja ≠ 95) ∧
    (zaehle (daten.map fun m => { m with verordnet := m.ausgabeBgbl.map Datum.folgetag }) zeitfolge nein ≠ 0) ∧
    (zaehle (daten.map fun m => { m with ausgabeBgbl := none }) zeitfolge ja ≠ 95) ∧
    (alle (daten.map fun m => { m with nennwertTitel := some 0 }) nennwertTitelStimmt = nein) ∧
    (zaehle (daten.map fun m => { m with anteile := m.anteile.map (·.take 1) }) anteileGanz ja ≠ 88) ∧
    (zaehle (daten.map fun m => { m with feingewichtMg := m.feingewichtMg.map (· + 1) }) feingewichtStimmt ja ≠ 94) ∧
    (zaehle (daten.map fun m => if m.gesetzesnummer == "10003910" then { m with metalle := m.metalle.map (· ++ [Metall.magnesium]) } else m)
        werkstoffZulaessig ja ≠ 93) ∧
    (zaehle (daten.map fun m => { m with metalle := m.metalle.map (· ++ [Metall.magnesium]), verordnet := some ⟨1955, 1, 1⟩ })
        werkstoffZulaessig ja ≠ 93) ∧
    (zaehle (daten.map fun m => { m with annahme := m.annahme.map fun a => (a.2, a.1) }) annahmeStimmt ja ≠ 20) ∧
    (zaehle (daten.map fun m => { m with annahme := m.annahme.map fun _ => (Grenze.bis 3, Grenze.bis 3) }) annahmeStimmt ja ≠ 20) ∧
    (zaehle (daten.map fun m => { m with verordnet := some ⟨1950, 1, 1⟩ }) annahmeStimmt ja ≠ 20) ∧
    (ohneDoppelte (bezeichnungSchluessel (daten ++ (daten.filter fun m => m.bezeichnung.isSome).take 1)) = false) ∧
    (ohneDoppelte (bezeichnungSchluessel (daten.map fun m => { m with bezeichnung := some "gleich", nennwert := 1 })) = false) ∧
    (ohneDoppelte (ausgabetagSchluessel (daten ++ daten.take 1)) = false) ∧
    (ohneDoppelte (ausgabetagSchluessel (daten.map fun m => { m with ausgabeAb := some ⟨1980, 1, 1⟩, nennwert := 1 })) = false) ∧
    (mehrfach (anlassSchluessel (daten.map fun m => { m with anlass := some "gleich", nennwert := m.nennwert % 3 }))).length ≠ 1 ∧
    (daten.all (fun m => inkraftRisStimmt { m with inkraftRis := ⟨1989, 1, 2⟩ }) = false) ∧
    (daten.all (fun m => hatAbbildung { m with abbildung := none }) = false) ∧
    (ohneDoppelte (daten.map (·.bgbl) ++ (daten.take 1).map (·.bgbl)) = false) ∧
    (ohneDoppelte ((daten.filterMap (·.abbildung)) ++ (daten.take 1).filterMap (·.abbildung)) = false) ∧
    (rechtsstaende.all (fun r => rechtsstandAusBeleg belege { r with ab := Datum.folgetag r.ab }) = false) := by decide +kernel

end AustrianLawLean.Gruppen.Scheidemuenzen
