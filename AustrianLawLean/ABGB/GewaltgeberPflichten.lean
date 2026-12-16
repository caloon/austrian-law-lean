import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflichten des Gewaltgebers: Aufwand, Vorschuss, Schaden und Betrag bei unentgeltlicher Besorgung (§§ 1014, 1015 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweiundzwanzigstes Hauptstück ‚Von der Bevollmächtigung und andern Arten der Geschäftsführung‘: § 1014 (`NOR12018743`, Überschrift „des Gewaltgebers;“), § 1015 (`NOR12018744`). Die Pflichten des Gewalthabers stehen in `ABGB.GewalthaberPflichten`, der Begriff des Vertrags und das Entgelt nach § 1004 in `ABGB.Bevollmaechtigung`.

Zitate:
* **§ 1014 ABGB:** „Der Gewaltgeber ist verbunden, dem Gewalthaber allen zur Besorgung des Geschäftes nothwendig oder nützlich gemachten Aufwand, selbst bey fehlgeschlagenem Erfolge, zu ersetzen, und ihm auf Verlangen zur Bestreitung der baren Auslagen auch einen angemessenen Vorschuß zu leisten; er muß ferner allen durch sein Verschulden entstandenen, oder mit der Erfüllung des Auftrages verbundenen Schaden vergüten.“
* **§ 1015 ABGB:** „Leidet der Gewalthaber bey der Geschäftsführung nur zufälliger Weise Schaden; so kann er in dem Falle, daß er das Geschäft unentgeldlich zu besorgen übernahm, einen solchen Betrag fordern, welcher ihm bey einem entgeldlichen Vertrage zur Vergütung der Bemühung nach dem höchsten Schätzungswerthe gebührt haben würde.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1014"` (99 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1015"` (4 Treffer, alle gelesen). Nicht abgefragt: die übrigen Treffer zu § 1014, VwGH und VfGH. Die zitierten Rechtssätze sind ganz gelesen.
* **§ 1014, OGH RS0019610** (`ECLI:AT:OGH0002:1983:RS0019610`, 7 Entscheidungen, zuletzt 2 Ob 91/23f, 16. 5. 2023): »§ 1014 ABGB normiert auch eine verschuldensunabhängige Erfolgshaftung des Gewaltgebers für allen mit der Erfüllung des Auftrages verbundenen Schaden.« Das stimmt mit dem Wortlaut „oder“ überein und ist im Modell berücksichtigt.
* **§ 1014, OGH RS0019505** (`ECLI:AT:OGH0002:1988:RS0019505`, 8 Entscheidungen, zuletzt 6 Ob 198/19i, 24. 10. 2019): »§ 1014 ABGB gibt keinen Aufschluss darüber, welche Auslagen im einzelnen zu ersetzen sind. Da sie dispositiv ist, können nähere, auch einschränkende, etwa pauschalierende Vereinbarungen getroffen werden.« Das Modell führt die Voraussetzungen nach dem Wortlaut; abweichende Vereinbarungen sind nicht modelliert. **RS0125786** (`ECLI:AT:OGH0002:2010:RS0125786`, 2 Entscheidungen, zuletzt 2 Ob 91/23f): »Die (dispositive) Regelung des § 1014 ABGB ist auch auf andere Fälle einer Tätigkeit im fremden Interesse analog anwendbar.« Nicht modelliert.
* **§ 1014, OGH RS0110934** (`ECLI:AT:OGH0002:1998:RS0110934`, 14 Entscheidungen, zuletzt 5 Ob 160/23z, 28. 5. 2024) betrifft die Wohnungseigentümergemeinschaft als Gewaltgeber des Verwalters, **RS0134429** (`ECLI:AT:OGH0002:2023:RS0134429`, 17 Ob 12/23y, 11. 7. 2023) die Insolvenz des Geschäftsherrn. Beides ist nicht modelliert.
* **§ 1015, OGH RS0113489** (`ECLI:AT:OGH0002:2000:RS0113489`, 8 Ob 52/00f, 11. 5. 2000): »Der Anspruch des Beauftragten auf Aufwandsersatz entsteht bereits mit der Vornahme des Aufwandes.« **RS0029051** (`ECLI:AT:OGH0002:1994:RS0029051`, 5 Ob 534/94, 30. 8. 1994): »Die Verbindlichkeit zum Auslagenersatz (hier: Vom Immobilienmakler als Vermieter begehrte Vergütung von Betriebsausgaben und Werbungskosten für die Vermittlung eines Objektes), wie sie § 1014 ABGB als eigenständige Rechtsfolge normiert, muß grundsätzlich auf einem Auftragsverhältnis beruhen.« **RS0017076** (`ECLI:AT:OGH0002:1975:RS0017076`, 2 Entscheidungen, zuletzt 7 Ob 742/79, 20. 3. 1980): »Beim Auftrag, eine Leistung an einen Dritten zu erbringen, ist der Beauftragte weder Versprechensempfänger noch begünstigter Dritter. Der Beauftragte hat Ansprüche gemäß §§ 1014, 1015 ABGB (Aufwandersatz, Vorschuß, Schadenersatz) nicht aber auf Erfüllung.« **RS0119137** (`ECLI:AT:OGH0002:2004:RS0119137`, 2 Entscheidungen, zuletzt 4 Ob 163/06h, 21. 11. 2006): »Der Treuhandauftrag erlischt mit Konkurseröffnung über das Vermögen des Treugebers. Die sich aus den Abwicklungspflichten des Geschäftsherrn gemäß §§ 1014, 1015 ABGB ergebenden Ansprüche des Geschäftsbesorgers, wie etwa auf Aufwandsersatz und Schadenersatz, sind keine Masseforderungen.« Das Modell stützt sich nur auf den Wortlaut; die Rechtssätze betreffen Entstehung des Anspruchs, Auftragsverhältnis und Insolvenz und sind nicht modelliert.

## Spannungen

Keine Spannung zwischen dem Wortlaut und den gelesenen Rechtssätzen festgestellt. Zu § 1014 sind nur die ersten zehn von 99 Treffern gelesen.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 1014 sagt „nothwendig oder nützlich gemachten Aufwand“; ob ein Aufwand notwendig oder nützlich war, sagt der Wortlaut nicht. Das Modell führt beide Merkmale als Wertungen und nimmt an, dass eines genügt (Wortlaut „oder“).
* § 1014 sagt „einen angemessenen Vorschuß“ und „zur Bestreitung der baren Auslagen“; die Höhe ist nicht modelliert; das Modell prüft nur Verlangen und bare Auslagen.
* § 1014 sagt „durch sein Verschulden entstandenen, oder mit der Erfüllung des Auftrages verbundenen Schaden“; wann ein Schaden ‚mit der Erfüllung verbunden‘ ist, sagt der Wortlaut nicht (RS0019610 spricht von verschuldensunabhängiger Erfolgshaftung). Das Modell führt es als Wertung.
* § 1015 sagt „nur zufälliger Weise“ und „unentgeldlich zu besorgen übernahm“; ob der Schaden nur zufällig war, ist Wertung. Wann das Geschäft unentgeltlich übernommen wurde, bestimmt § 1004 (siehe `ABGB.Bevollmaechtigung`).
* § 1015 sagt „nach dem höchsten Schätzungswerthe“; wer schätzt und was ein Schätzwert ist, sagt der Wortlaut nicht. Das Modell nimmt die Schätzwerte als Eingabe und den höchsten als Betrag.

## Befunde

* **§ 1014 Halbsatz 1: Der Aufwand ist zu ersetzen, wenn er notwendig oder nützlich war, unabhängig vom Erfolg; einen Vorschuss schuldet der Gewaltgeber nur auf Verlangen und für bare Auslagen (`aufwand_erfolgsunabhaengig`, `aufwand_notwendig_oder_nuetzlich`, `vorschuss_nur_auf_verlangen`).**
* **§ 1014 Halbsatz 2: Der Schaden ist ersatzfähig, wenn er durch Verschulden des Gewaltgebers entstanden oder mit der Erfüllung des Auftrags verbunden ist; ein Verschulden ist im zweiten Fall nicht erforderlich (`schaden_auch_ohne_verschulden`).**
* **§ 1015: Der Anspruch besteht nur beim unentgeltlich übernommenen Geschäft und nur bei nur zufälligem Schaden; der Betrag ist der höchste Schätzwert (`anspruch_nur_unentgeltlich_zufaellig`, `betrag_ist_hoechster`, `betrag_ge_jeder`).**

**Annahmen:** (1) Die Tatsachen (etwa ob der Erfolg eingetreten ist, ob der Gewaltgeber Vorschuss verlangt hat, ob bare Auslagen vorliegen, ob unentgeltlich übernommen) sind Eingaben; unbestimmte Rechtsbegriffe („notwendig“, „nützlich“, „Verschulden“, ‚mit der Erfüllung verbunden‘, „nur zufälliger Weise“) sind Wertungen (`ja`, `nein`, `offen`); die Wertungen des Aufwands haben als Standard `offen`. (2) Beträge sind in Cent als natürliche Zahlen erfasst; Schätzwerte sind Eingaben. (3) Der Ersatz ist nur dem Grunde nach modelliert (`ja` heißt: ersatzfähig), nicht der Höhe nach.

## Nicht modelliert

* § 1014: Die Höhe des Aufwands und des Vorschusses („angemessen“), Pauschalierung und abweichende Vereinbarung (RS0019505), die analoge Anwendung auf andere Tätigkeiten im fremden Interesse (RS0125786), die Fälligkeit und Entstehung des Anspruchs (RS0113489), die Wohnungseigentümergemeinschaft (RS0110934), die Insolvenz des Geschäftsherrn (RS0134429, RS0119137), der Umfang des mit der Erfüllung verbundenen Schadens im Einzelnen.
* § 1015: Das Verfahren der Schätzung, die Abgrenzung zum Auftragsverhältnis (RS0029051, RS0017076), die Insolvenz des Treugebers (RS0119137).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1014, 1015 ABGB, OGH RS0019610, RS0019505, RS0125786 | `aufwand_erfolgsunabhaengig`, `schaden_auch_ohne_verschulden`, `anspruch_nur_unentgeltlich_zufaellig`, `betrag_ist_hoechster`

namespace AustrianLawLean.ABGB.GewaltgeberPflichten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Aufwandersatz, Vorschuss, Schadenersatz (§ 1014) -/

/-- Der Aufwand des Gewalthabers (§ 1014 Halbsatz 1). -/
structure Aufwand where
  /-- Der Aufwand war zur Besorgung des Geschäftes notwendig (Wertung). -/
  notwendig : Wertung := .offen
  /-- Der Aufwand war zur Besorgung des Geschäftes nützlich (Wertung). -/
  nuetzlich : Wertung := .offen
  /-- Der Erfolg ist eingetreten (Tatsache); nach § 1014 ohne Bedeutung („selbst bey fehlgeschlagenem Erfolge“). -/
  erfolgEingetreten : Bool
  deriving DecidableEq, Repr

/-- § 1014 Halbsatz 1: Der Gewaltgeber ist verbunden, dem Gewalthaber allen zur Besorgung des Geschäftes notwendig oder nützlich gemachten Aufwand, selbst bei fehlgeschlagenem Erfolge, zu ersetzen. Ergebnis `ja`: ersatzfähig. -/
def aufwandErsatzfaehig1014 (a : Aufwand) : Wertung := a.notwendig.oder a.nuetzlich

/-- § 1014 Halbsatz 1 (Vorschuss): Der Gewaltgeber hat dem Gewalthaber auf Verlangen zur Bestreitung der baren Auslagen auch einen angemessenen Vorschuss zu leisten. Die Höhe („angemessen“) ist nicht modelliert. -/
def vorschussSchuldig1014 (verlangt bareAuslagen : Bool) : Bool := verlangt && bareAuslagen

/-- § 1014 Halbsatz 2: Der Gewaltgeber muss ferner allen durch sein Verschulden entstandenen oder mit der Erfüllung des Auftrages verbundenen Schaden vergüten. Ergebnis `ja`: Schaden ersatzfähig dem Grunde nach. -/
def schadenErsatzfaehig1014 (durchVerschuldenEntstanden mitErfuellungVerbunden : Wertung) : Wertung :=
  durchVerschuldenEntstanden.oder mitErfuellungVerbunden

/-- **Befund (§ 1014):** Der Ersatz des Aufwands hängt nicht vom Erfolg ab: Bei gleichem Aufwand ist es gleich, ob der Erfolg eingetreten ist. -/
theorem aufwand_erfolgsunabhaengig (n u : Wertung) :
    aufwandErsatzfaehig1014 ⟨n, u, true⟩ = aufwandErsatzfaehig1014 ⟨n, u, false⟩ := by
  rfl

/-- **Befund (§ 1014):** Notwendig oder nützlich genügt; ist keines von beiden, nicht ersatzfähig (nach § 1014); sonst offen. -/
theorem aufwand_notwendig_oder_nuetzlich (e : Bool) :
    aufwandErsatzfaehig1014 ⟨.ja, .nein, e⟩ = .ja ∧ aufwandErsatzfaehig1014 ⟨.nein, .ja, e⟩ = .ja ∧
    aufwandErsatzfaehig1014 ⟨.nein, .nein, e⟩ = .nein ∧ aufwandErsatzfaehig1014 ⟨.nein, .offen, e⟩ = .offen := by
  cases e <;> decide

/-- **Befund (§ 1014):** Einen Vorschuss schuldet der Gewaltgeber nur auf Verlangen und für bare Auslagen. -/
theorem vorschuss_nur_auf_verlangen :
    vorschussSchuldig1014 true true = true ∧ vorschussSchuldig1014 false true = false ∧ vorschussSchuldig1014 true false = false := by
  decide

/-- **Befund (§ 1014 Halbsatz 2, RS0019610):** Der Schaden ist ersatzfähig, wenn er durch Verschulden des Gewaltgebers entstanden oder mit der Erfüllung des Auftrags verbunden ist; ein Verschulden ist nicht erforderlich, wenn er mit der Erfüllung verbunden ist. -/
theorem schaden_auch_ohne_verschulden :
    schadenErsatzfaehig1014 .nein .ja = .ja ∧ schadenErsatzfaehig1014 .ja .nein = .ja ∧ schadenErsatzfaehig1014 .nein .nein = .nein := by
  decide

/-! ## Zufälliger Schaden bei unentgeltlicher Besorgung (§ 1015) -/

/-- § 1015: Leidet der Gewalthaber bei der Geschäftsführung nur zufälliger Weise Schaden, so kann er in dem Fall, dass er das Geschäft unentgeltlich zu besorgen übernahm, einen Betrag fordern. Ergebnis `ja`: Der Anspruch besteht dem Grunde nach (`unentgeltlich`: nach § 1004 unentgeltlich; `nurZufaelligerSchaden`: Wertung). -/
def anspruch1015 (unentgeltlich : Bool) (nurZufaelligerSchaden : Wertung) : Wertung :=
  if unentgeltlich then nurZufaelligerSchaden else .nein

/-- § 1015: Der Betrag, der ihm bei einem entgeltlichen Vertrag zur Vergütung der Bemühung nach dem höchsten Schätzungswert gebührt haben würde: der höchste der Schätzwerte (Cent). Ohne Schätzwert 0. -/
def betrag1015 (schaetzwerteCent : List Nat) : Nat := schaetzwerteCent.foldl max 0

/-- **Befund (§ 1015):** Der Anspruch besteht nur beim unentgeltlich übernommenen Geschäft und nur bei nur zufälligem Schaden. -/
theorem anspruch_nur_unentgeltlich_zufaellig :
    anspruch1015 true .ja = .ja ∧ anspruch1015 true .nein = .nein ∧ anspruch1015 true .offen = .offen ∧ anspruch1015 false .ja = .nein := by
  decide

/-- **Befund (§ 1015):** Der Betrag ist der höchste Schätzwert, nicht der niedrigste oder mittlere. -/
theorem betrag_ist_hoechster :
    betrag1015 [300, 500, 400] = 500 ∧ betrag1015 [500] = 500 ∧ betrag1015 [] = 0 ∧ betrag1015 [200, 200] = 200 := by
  decide

/-- **Befund (§ 1015):** Der Betrag erreicht jeden der Schätzwerte. -/
theorem betrag_ge_jeder (l : List Nat) (x : Nat) (h : x ∈ l) : x ≤ betrag1015 l := by
  have key : ∀ (l : List Nat) (a : Nat), a ≤ l.foldl max a ∧ ∀ y ∈ l, y ≤ l.foldl max a := by
    intro l
    induction l with
    | nil => intro a; simp
    | cons b t ih =>
      intro a
      simp only [List.foldl_cons, List.mem_cons]
      obtain ⟨h1, h2⟩ := ih (max a b)
      refine ⟨Nat.le_trans (Nat.le_max_left a b) h1, ?_⟩
      intro y hy
      rcases hy with rfl | hy
      · exact Nat.le_trans (Nat.le_max_right a y) h1
      · exact h2 y hy
  exact (key l 0).2 x h

end AustrianLawLean.ABGB.GewaltgeberPflichten
