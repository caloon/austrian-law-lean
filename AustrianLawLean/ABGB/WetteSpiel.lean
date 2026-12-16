import AustrianLawLean.Grundlagen.Wertung

/-!
# Wette, Spiel, Los und Staatslotterie (§§ 1270 bis 1274 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Neunundzwanzigstes Hauptstück:
§ 1270 (`NOR12019012`, „Wette“), § 1271 (`NOR12019013`), § 1272 (`NOR12019014`, „Spiel“), § 1273 (`NOR12019015`, „Los“), § 1274 (`NOR12019016`). Der Begriff des Glücksvertrags und die Aufzählung stehen in `ABGB.Gluecksvertrag`.

Zitate:
* **§ 1270 ABGB:** „Wenn über ein beyden Theilen noch unbekanntes Ereigniß ein bestimmter Preis zwischen ihnen für denjenigen, dessen Behauptung der Erfolg entspricht, verabredet wird: so entsteht eine Wette. Hatte der gewinnende Theil von dem Ausgange Gewißheit, und verheimlichte er sie dem andern Theile; so macht er sich einer Arglist schuldig, und die Wette ist ungültig; der verlierende Theil aber, dem der Ausgang vorher bekannt war, ist als ein Geschenkgeber anzusehen.“
* **§ 1271 ABGB:** „Redliche und sonst erlaubte Wetten sind in so weit verbindlich, als der bedungene Preis nicht bloß versprochen; sondern wirklich entrichtet, oder hinterlegt worden ist. Gerichtlich kann der Preis nicht gefordert werden.“
* **§ 1272 ABGB:** „Jedes Spiel ist eine Art von Wette. Die für Wetten festgesetzten Rechte gelten auch für Spiele. Welche Spiele überhaupt, oder für besondere Classen verbothen; wie Personen, die verbothene Spiele treiben, und diejenigen, die ihnen dazu Unterschleif geben, zu bestrafen sind, bestimmen die politischen Gesetze.“
* **§ 1273 ABGB:** „Ein zwischen Privat-Personen auf eine Wette oder auf ein Spiel abzielendes Los wird nach den für Wetten und Spiele festgesetzten Vorschriften beurtheilet. Soll aber eine Theilung, eine Wahl, oder eine Streitigkeit durch das Los entschieden werden; so treten dabey die Rechte der übrigen Verträge ein.“
* **§ 1274 ABGB:** „Staats-Lotterien sind nicht nach der Eigenschaft der Wette und des Spieles; sondern nach den jedes Mahl darüber kundgemachten Plänen, zu beurtheilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1270 (17 Treffer), § 1271 (34 Treffer): je die ersten zehn gelesen; § 1272 (8 Treffer), § 1273 (1 Treffer), § 1274 (6 Treffer): alle gelesen. Nicht abgefragt: die übrigen Treffer zu §§ 1270 und 1271, VwGH und VfGH.
* **§ 1270, OGH RS0022362** (`ECLI:AT:OGH0002:1960:RS0022362`, 9 Entscheidungen, zuletzt 8Ob158/25f, 24. 3. 2026): »Der Unterschied zwischen Wette und Spiel liegt, nur im Zweck, da das Spiel der Unterhaltung und dem Gewinn dient, während der Zweck der Wette die Bekräftigung einer eigenen Behauptung ist. Zum Begriff der Wette und des Spieles gehört das aleatorische Moment der Ungewissheit, ob derjenige, der eine Zusage macht, diese erfüllen muss, weil nicht feststeht, ob die Behauptung des Zusagenden richtig ist. Die Leistungspflicht des Zusagenden hängt von einem beiden Teilen noch unbekannten Ereignis ab.« **RS0022361** (`ECLI:AT:OGH0002:1974:RS0022361`, 4 Entscheidungen, zuletzt 2015): Wette sei auch die sogenannte halbe Wette. **RS0130146** (3 Entscheidungen, zuletzt 2026): Spiel sei allgemein eine zweckfreie Beschäftigung aus Freude an ihr selbst, zur Unterhaltung, Entspannung oder zum Zeitvertreib, mit festgesetzten Regeln.
* **§ 1271, OGH RS0106604** (`ECLI:AT:OGH0002:1996:RS0106604`, 5 Entscheidungen, zuletzt 3Ob58/15y, 17. 6. 2015): Der Gesetzgeber habe redliche und sonst erlaubte Wetten, bei denen der Preis bloß versprochen wird, nur zu Naturalobligationen erklärt; das Modell führt es als unklagbar. **RS0108424** (`ECLI:AT:OGH0002:1997:RS0108424`, 2 Entscheidungen, zuletzt 1Ob107/98m, 30. 10. 1998): »Die Unklagbarkeit von Spielschulden und Wettschulden ist von Amts wegen wahrzunehmen. Ein Verzicht auf die Einwendung der Unklagbarkeit ist unbeachtlich«. Verfahrensrechtlich, nicht modelliert. **RS0022386** (`ECLI:AT:OGH0002:1981:RS0022386`, 1981): Die Unklagbarkeit gelte nur für Wettschulden und Spielschulden, also für die Glücksverträge im engeren Sinn, »nicht für Geschäfte mit hohem Risiko«.
* **§ 1271, OGH RS0106836** (`ECLI:AT:OGH0002:1996:RS0106836`, 5 Entscheidungen, zuletzt 4Ob80/20y, 2. 7. 2020): »Das Differenzgeschäft ist nicht klagbar. Daran ändert auch eine allfällige Anerkennung nichts.« **RS0022377** (`ECLI:AT:OGH0002:1957:RS0022377`, 10 Entscheidungen, zuletzt 1Ob163/15z, 24. 11. 2015): Unter Differenzgeschäften seien nur solche zu verstehen, die »nach der Absicht der Parteien oder nach der beim Geschäftsabschluss dem anderen Teil bekannten Absicht einer Partei« nicht durch Lieferung oder Bezahlung, sondern nur durch Zahlung der Differenz abgewickelt werden sollen. **RS0106840** (4 Entscheidungen, zuletzt 2014): Die Absicht müsse bereits bei Vertragsabschluss vorliegen. **RS0106835** (siehe `ABGB.Gluecksvertrag`): Maßgeblich sei der Vertragszweck, »auch wenn nur ein Vertragspartner spekulierte«.
* **§ 1271, OGH RS0122022** (`ECLI:AT:OGH0002:2007:RS0122022`, 2 Entscheidungen, zuletzt 2011): Dass es vom Zufall abhängt, wer die gesuchte Banknote erlangt, mache die Auslobung nicht zu einem Glücksvertrag mit der Rechtsfolge der Unklagbarkeit. Nicht modelliert (Auslobung, siehe `ABGB.Auslobung`).
* **§ 1272, OGH RS0024140** (`ECLI:AT:OGH0002:1962:RS0024140`, 3 Entscheidungen, zuletzt 6Ob13/09v, 19. 2. 2009): »Durch ein Darlehen zum Zwecke eines erlaubten Spiels entsteht keine Spielschuld. Das Darlehen ist daher rückforderbar.« **RS0038372** (`ECLI:AT:OGH0002:1980:RS0038372`, 2 Entscheidungen, zuletzt 1999): Gewährt die Spielbank Kredit für ein Spiel, an dem sie nicht selbst als Spieler teilnimmt, sei es ein Kredit für ein erlaubtes Spiel; war sie Spielpartner, liege eine unzulässige verdeckte Kreditierung einer Spielschuld vor. Nicht modelliert. **RS0025463**, **RS0022374** (Betrugsschaden trotz Rückforderungsrecht): gelesen, nicht modelliert.
* **§ 1273, OGH RS0038512** (`ECLI:AT:OGH0002:1959:RS0038512`, 1959): Der Verkauf von Losen, die mit Eintrittskarten kombiniert sind, sei eine Ausspielung, die Gewinne könnten nur gegen Übergabe oder Vorweisung des Loses ausgefolgt werden. Nicht modelliert.
* **§ 1274, OGH RS0111136** (`ECLI:AT:OGH0002:1998:RS0111136`, 5 Entscheidungen, zuletzt 2Ob138/22s, 27. 9. 2022, verstärkter Senat): »Buchmacherwetten aus Anlaß sportlicher Veranstaltungen, die aufgrund einer Bewilligung der Landesregierung zur gewerbsmäßigen Vermittlung derartiger Wetten abgeschlossen werden, sind "Staatslotterien" im Sinne des § 1274 ABGB. Demnach ist die Wettschuld eines solchen Buchmachers jedenfalls dann klagbar, wenn sein Vertragspartner den Wettpreis tatsächlich entrichtet oder hinterlegt hat. Unklagbar ist dagegen der von einem solchen Buchmacher kreditierte Wettpreis, wenn der Vertragspartner die Wette verloren hat (verstärkter Senat).« Dagegen **RS0108423** (`ECLI:AT:OGH0002:1997:RS0108423`, 4 Entscheidungen, zuletzt 3Ob58/15y, 17. 6. 2015): »§ 1274 ABGB ist auf Buchmacherwetten, auch wenn sie im Rahmen eines von der Landesregierung bewilligten Unternehmens abgeschlossen werden, nicht anwendbar. Der Wettgewinn ist unklagbar.« und **RS0106600** (5 Entscheidungen, zuletzt 3Ob58/15y, 17. 6. 2015): Buchmachersportwetten zählten zu den Wetten im Sinne der §§ 1270 f, nicht aber zu den „Staatslotterien“ des § 1274, auch nicht analog. **RS0106603** (3 Entscheidungen, zuletzt 1Ob107/98m, 30. 10. 1998): § 1274 sei nicht analog anzuwenden.
* **§ 1274, OGH RS0106601** (`ECLI:AT:OGH0002:1996:RS0106601`, 4 Entscheidungen, zuletzt 2004): Der Begriff „Staatslotterie“ sei weit zu verstehen und erfasse auch sonstige vom Bund veranstaltete Glücksspiele wie Lotto und Sporttoto, auch den konzessionierten Spielveranstalter, aber immer nur Glücksspiele, bei denen das Recht zur Durchführung dem Bund vorbehalten ist. **RS0022371** (`ECLI:AT:OGH0002:1985:RS0022371`, 1985): Einklagbar seien lediglich Ansprüche aus staatlich genehmigten Glücksspielveranstaltungen, bezüglich derer entsprechende Pläne vorliegen. **RS0122495** (`ECLI:AT:OGH0002:2007:RS0122495`, 2007): Ansprüche auf Auszahlung des Wettgewinns gegen den Totalisateur seien, wie jene gegen Buchmacher, keine Naturalobligationen. **RS0111137** (Kompetenz Landesgesetzgebung): nicht modelliert.

## Spannungen

### § 1274: Der Wortlaut nimmt Staatslotterien von den Wettregeln aus, zur Buchmacherwette stehen zwei Rechtssätze nebeneinander
**Art:** Höchstgericht

**Wortlaut:** § 1274 „Staats-Lotterien sind nicht nach der Eigenschaft der Wette und des Spieles; sondern nach den jedes Mahl darüber kundgemachten Plänen, zu beurtheilen.“ (`NOR12019016`) und § 1271 „Gerichtlich kann der Preis nicht gefordert werden.“ (`NOR12019013`)

**Rechtsprechung:** OGH RS0111136 (1Ob107/98m u. a., zuletzt 2Ob138/22s, 27. 9. 2022, verstärkter Senat): Buchmacherwetten auf Grund einer Bewilligung sind „Staatslotterien“; die Wettschuld des Buchmachers ist jedenfalls klagbar, wenn der Vertragspartner den Wettpreis entrichtet oder hinterlegt hat. Dagegen OGH RS0108423 (5Ob2201/96d u. a., zuletzt 3Ob58/15y, 17. 6. 2015): § 1274 ist auf Buchmacherwetten nicht anwendbar, »Der Wettgewinn ist unklagbar.« Ebenso RS0106600 (10Ob504/95 u. a., zuletzt 3Ob58/15y, 17. 6. 2015).

**Modell:** `klagbarkeit .keineStaatslotterie` hält die Buchmacherwette unklagbar (Wortlaut des § 1271 Satz 2), `klagbarkeit .staatslotterie` macht den Anspruch auf Auszahlung des Wettgewinns klagbar, wenn der Wettpreis entrichtet oder hinterlegt wurde (`buchmacher_lesarten`). Beide Rechtssätze stehen im RIS nebeneinander (Rechtssatzkette zuletzt jeweils 2015 und 2022); das Modell entscheidet nicht, welcher gilt.

**Wortlautfragen, die das Modell offenlässt:**
* § 1270 Satz 1 verlangt ein „beyden Theilen noch unbekanntes Ereigniß“, Satz 2 regelt den Fall, dass der gewinnende oder der verlierende Teil den Ausgang kannte. Ob in diesem Fall überhaupt eine Wette entsteht (Satz 2 als Rechtsfolge der Wette) oder gar keine (Satz 1 als Begriffsbestimmung), sagt der Wortlaut nicht ausdrücklich; das Modell führt beide Lesarten (`wette_lesarten`).
* § 1270 Satz 2 sagt „verheimlichte er sie dem andern Theile“; das Modell nimmt Verheimlichen nur an, wenn der andere Teil den Ausgang nicht kannte. Dass beide Rechtsfolgen (Ungültigkeit und Geschenk) zusammentreffen, schließt es damit aus.
* § 1271 sagt „redliche und sonst erlaubte Wetten“; was „redlich“ und „erlaubt“ ist, sagt der Wortlaut nicht. Das Modell führt es als Wertung. Für nicht redliche oder nicht erlaubte Wetten sagt § 1271 nichts; das Modell gibt dort nichtErfasst.
* § 1271 sagt „in so weit verbindlich“; ob die Wette eine Naturalobligation begründet (RS0106604) oder nur ein Behaltensgrund besteht, sagt der Wortlaut nicht.
* § 1271 Satz 2 sagt „Gerichtlich kann der Preis nicht gefordert werden“; ob das auch gilt, wenn der Preis bereits entrichtet wurde und zurückgefordert wird, sagt der Wortlaut nicht (nicht modelliert).
* Zum Differenzgeschäft nennen die gelesenen Rechtssätze zwei Maßstäbe: die Absicht beider Parteien oder die dem anderen Teil bekannte Absicht einer Partei (RS0022377) oder der Vertragszweck, auch wenn nur ein Vertragspartner spekulierte (RS0106835). Das Modell gibt für die einseitige, dem anderen unbekannte Spekulation `offen`.
* § 1272 Satz 3 überlässt die verbotenen Spiele und ihre Bestrafung den „politischen Gesetzen“; welche Gesetze das heute sind, sagt der Paragraph nicht (nicht modelliert).
* § 1273 sagt „zwischen Privat-Personen“; ob der Begriff Verbraucher oder Unternehmer ausschließt, sagt der Wortlaut nicht (das Modell fragt nur nach dem Merkmal).

## Befunde

* **§ 1270: Eine Wette entsteht, wenn ein bestimmter Preis für den verabredet wird, dessen Behauptung der Erfolg entspricht, und das Ereignis beiden Teilen noch unbekannt ist; ohne verabredeten Preis keine Wette (`wette_ohne_preis`); ist das Ereignis beiden unbekannt, ist sie gültig (`beide_unbekannt_gueltig`).**
* **§ 1270 Satz 2: Kannte der gewinnende Teil den Ausgang und verheimlichte er ihn, ist die Wette ungültig; kannte ihn der verlierende Teil, ist er als Geschenkgeber anzusehen (`wette_lesarten`, `verlierer_geschenkgeber`).**
* **§ 1271: Die Wette ist verbindlich, soweit der Preis entrichtet oder hinterlegt wurde; nur versprochen ist sie nicht verbindlich (`verbindlich_beispiele`); der Preis ist nicht klagbar (`private_wette_unklagbar`).**
* **§ 1272: Ein Spiel hat dieselben Rechte wie eine Wette (`spiel_wie_wette`); ein Darlehen zum erlaubten Spiel begründet keine Spielschuld (`darlehen_keine_spielschuld`).**
* **§ 1273: Ein Los auf Wette oder Spiel zwischen Privatpersonen steht unter den Wett- und Spielregeln, ein Los zur Teilung, Wahl oder Streitentscheidung unter den Regeln der übrigen Verträge (`los_beispiele`).**
* **§ 1274: Die Klagbarkeit ist nur dann `klagbar`, wenn die Rechtsprechung nach RS0111136 gilt (`klagbar_nur_wenn`); eine Staatslotterie ist nach den Plänen zu beurteilen (`staatslotterie_nach_plan`).**
* **Differenzgeschäft: Ein Differenzgeschäft ist unklagbar, auch bei Anerkennung (`differenz_unklagbar`, `anerkennung_aendert_nichts`).**

**Annahmen:** (1) Die Tatsachen (Preis verabredet, Kenntnis des Ausgangs, Verheimlichung, Entrichtung) sind Eingaben ohne Voreinstellung. (2) „Redlich und sonst erlaubt“ ist eine Wertung (`ja`, `nein`, `offen`). (3) Den Inhalt der Pläne (§ 1274) kennt das Modell nicht, `vomPlanAbhaengig` heißt: nach den kundgemachten Plänen. (4) „Verbindlich“ heißt hier nur: der Wortlaut gibt der Wette insoweit Wirkung; die dogmatische Einordnung ist offen.

## Nicht modelliert

* Die Strafbarkeit verbotener Spiele und die Glücksspielgesetzgebung (§ 1272 Satz 3, „politische Gesetze“), die Konzessionen und Pläne der Staatslotterien (§ 1274) und die Landeskompetenz für Buchmacherwetten (RS0111137).
* Die Rückforderung des Geleisteten (nicht in §§ 1270 bis 1274), die Kreditierung durch Spielbanken (RS0038372), der Betrugsschaden (RS0022374) und die prozessuale Wahrnehmung der Unklagbarkeit von Amts wegen (RS0108424).
* Die Abgrenzung der Wette von der Auslobung und vom Risikogeschäft (RS0122022, RS0022386), Ausspielungen mit Eintrittskarten (RS0038512), der Unterschied von Wette und Spiel im Einzelfall (RS0022362, RS0130146).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1270–1274 ABGB, OGH RS0111136, RS0108423, RS0106600, RS0106836, RS0024140 | `wette_lesarten`, `buchmacher_lesarten`, `klagbar_nur_wenn`, `spiel_wie_wette`, `anerkennung_aendert_nichts`

namespace AustrianLawLean.ABGB.WetteSpiel

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Die Wette (§ 1270 ABGB) -/

/-- Lesarten des § 1270: Satz 1 als enge Begriffsbestimmung oder Satz 2 als Regelung auch für Wetten, deren Ausgang einer Seite bekannt war. -/
inductive BegriffLesart where
  /-- Eine Wette entsteht nur, wenn das Ereignis beiden Teilen noch unbekannt ist. -/
  | engerBegriff
  /-- Satz 2 greift auch, wenn ein Teil den Ausgang kannte. -/
  | satz2Erfasst
  deriving DecidableEq, Repr

/-- Die Tatsachen einer Wette; keine Voreinstellungen. -/
structure Wette where
  /-- Ein bestimmter Preis wurde für den verabredet, dessen Behauptung der Erfolg entspricht. -/
  preisVerabredet : Bool
  /-- Der gewinnende Teil kannte den Ausgang bei der Verabredung. -/
  gewinnerWusste : Bool
  /-- Der gewinnende Teil verheimlichte seine Gewissheit dem anderen Teil. -/
  gewinnerVerheimlichte : Bool
  /-- Dem verlierenden Teil war der Ausgang vorher bekannt. -/
  verliererWusste : Bool
  deriving DecidableEq, Repr

/-- Rechtsfolge nach § 1270. -/
inductive Folge where
  /-- Es entsteht keine Wette. -/
  | keineWette
  /-- Die Wette ist gültig. -/
  | gueltig
  /-- Der Gewinner handelt arglistig, die Wette ist ungültig. -/
  | ungueltigWegenArglist
  /-- Der Verlierer kannte den Ausgang, er ist als Geschenkgeber anzusehen. -/
  | verliererGeschenkgeber
  deriving DecidableEq, Repr

/-- § 1270: Wenn über ein beiden Teilen noch unbekanntes Ereignis ein Preis verabredet wird, entsteht eine Wette; kannte der gewinnende Teil den Ausgang und verheimlichte er ihn, ist die Wette ungültig; der verlierende Teil, dem der Ausgang vorher bekannt war, ist als Geschenkgeber anzusehen. -/
def wetteFolge (les : BegriffLesart) (w : Wette) : Folge :=
  if w.preisVerabredet = false then .keineWette
  else if w.gewinnerWusste = false ∧ w.verliererWusste = false then .gueltig
  else
    match les with
    | .engerBegriff => .keineWette
    | .satz2Erfasst =>
      if w.gewinnerWusste = true ∧ w.gewinnerVerheimlichte = true ∧ w.verliererWusste = false then .ungueltigWegenArglist
      else if w.verliererWusste = true then .verliererGeschenkgeber
      else .gueltig

/-- **Befund (§ 1270):** Ohne verabredeten Preis entsteht keine Wette, in beiden Lesarten. -/
theorem wette_ohne_preis (les : BegriffLesart) (w : Wette) (h : w.preisVerabredet = false) :
    wetteFolge les w = .keineWette := by
  simp [wetteFolge, h]

/-- **Befund (§ 1270 Satz 1):** Ist das Ereignis beiden Teilen unbekannt und der Preis verabredet, ist die Wette gültig, in beiden Lesarten. -/
theorem beide_unbekannt_gueltig (les : BegriffLesart) (w : Wette) (hp : w.preisVerabredet = true)
    (hg : w.gewinnerWusste = false) (hv : w.verliererWusste = false) : wetteFolge les w = .gueltig := by
  simp [wetteFolge, hp, hg, hv]

/-- **Beispiel (§ 1270 Satz 2, Lesarten):** Der Gewinner kannte den Ausgang und verheimlichte ihn: nach der engen Lesart keine Wette, nach der anderen ungültig wegen Arglist; kannte nur der Verlierer den Ausgang: nach der engen Lesart keine Wette, nach der anderen ist er Geschenkgeber; kannten beide den Ausgang: Geschenkgeber. -/
theorem wette_lesarten :
    wetteFolge .engerBegriff ⟨true, true, true, false⟩ = .keineWette ∧
    wetteFolge .satz2Erfasst ⟨true, true, true, false⟩ = .ungueltigWegenArglist ∧
    wetteFolge .engerBegriff ⟨true, false, false, true⟩ = .keineWette ∧
    wetteFolge .satz2Erfasst ⟨true, false, false, true⟩ = .verliererGeschenkgeber ∧
    wetteFolge .satz2Erfasst ⟨true, true, false, true⟩ = .verliererGeschenkgeber ∧
    wetteFolge .satz2Erfasst ⟨true, false, false, false⟩ = .gueltig ∧
    wetteFolge .satz2Erfasst ⟨false, true, true, false⟩ = .keineWette := by
  decide

/-- **Befund (§ 1270 Satz 2):** Kannte der verlierende Teil den Ausgang, ist er nach der Lesart mit Satz 2 Geschenkgeber, und zwar auch dann, wenn der Gewinner den Ausgang kannte. -/
theorem verlierer_geschenkgeber (w : Wette) (hp : w.preisVerabredet = true) (hv : w.verliererWusste = true) :
    wetteFolge .satz2Erfasst w = .verliererGeschenkgeber := by
  simp [wetteFolge, hp, hv]

/-! ## Wirkung, Klagbarkeit (§§ 1271, 1274 ABGB) -/

/-- Verbindlichkeit des Preises nach § 1271 Satz 1. -/
inductive Verbindlichkeit where
  /-- Der Preis ist entrichtet oder hinterlegt: die Wette ist insoweit verbindlich. -/
  | verbindlich
  /-- Der Preis ist nur versprochen: nicht verbindlich. -/
  | nichtVerbindlich
  /-- § 1271 sagt für die nicht redliche oder nicht erlaubte Wette nichts. -/
  | nichtErfasst
  /-- Es hängt an der offenen Wertung „redlich und sonst erlaubt“. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1271 Satz 1: Redliche und sonst erlaubte Wetten sind insoweit verbindlich, als der bedungene Preis nicht bloß versprochen, sondern wirklich entrichtet oder hinterlegt worden ist. -/
def verbindlich (erlaubt : Wertung) (preisEntrichtetOderHinterlegt : Bool) : Verbindlichkeit :=
  match erlaubt with
  | .ja => if preisEntrichtetOderHinterlegt then .verbindlich else .nichtVerbindlich
  | .nein => .nichtErfasst
  | .offen => .offen

/-- **Beispiel (§ 1271 Satz 1, alle Ausgänge):** Erlaubt und entrichtet: verbindlich; erlaubt und nur versprochen: nicht verbindlich; nicht erlaubt: nicht erfasst; offen: offen. -/
theorem verbindlich_beispiele :
    verbindlich .ja true = .verbindlich ∧ verbindlich .ja false = .nichtVerbindlich ∧
    verbindlich .nein true = .nichtErfasst ∧ verbindlich .offen false = .offen := by
  decide

/-- Lesarten zu § 1274: Gilt die Buchmacherwette als Staatslotterie oder nicht. -/
inductive Lesart where
  /-- RS0108423, RS0106600, RS0106603: Die Buchmacherwette ist keine Staatslotterie. -/
  | keineStaatslotterie
  /-- RS0111136 (verstärkter Senat): Die bewilligte Buchmacherwette ist eine Staatslotterie. -/
  | staatslotterie
  deriving DecidableEq, Repr

/-- Art des Geschäfts. -/
inductive Geschaeft where
  /-- Die Wette (oder das Spiel) zwischen Privaten. -/
  | privateWette
  /-- Die auf Grund einer Bewilligung abgeschlossene Buchmacherwette. -/
  | buchmacherwette
  /-- Eine Staatslotterie im weiten Sinn (RS0106601). -/
  | staatslotterie
  deriving DecidableEq, Repr

/-- Welcher Anspruch eingeklagt wird (bei der Buchmacherwette). -/
inductive Anspruch where
  /-- Die Auszahlung des Wettgewinns gegen den Buchmacher. -/
  | gewinnauszahlung
  /-- Der vom Buchmacher kreditierte, nicht entrichtete Wettpreis. -/
  | kreditierterPreis
  deriving DecidableEq, Repr

/-- Klagbarkeit des Anspruchs. -/
inductive Klagbarkeit where
  /-- Klagbar. -/
  | klagbar
  /-- Gerichtlich nicht einzufordern. -/
  | unklagbar
  /-- Nach den kundgemachten Plänen zu beurteilen (§ 1274). -/
  | vomPlanAbhaengig
  /-- Nach dem Gelesenen offen. -/
  | offen
  /-- Die geprüfte Regel erfasst den Fall nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- §§ 1271 Satz 2 und 1274 mit RS0111136: Der Preis einer Wette kann gerichtlich nicht gefordert werden; Staatslotterien sind nach ihren Plänen zu beurteilen; bei der bewilligten Buchmacherwette hängt es von der Lesart ab. -/
def klagbarkeit (les : Lesart) (g : Geschaeft) (a : Anspruch) (preisEntrichtetOderHinterlegt : Bool) : Klagbarkeit :=
  match g with
  | .privateWette => .unklagbar
  | .staatslotterie => .vomPlanAbhaengig
  | .buchmacherwette =>
    match les with
    | .keineStaatslotterie => .unklagbar
    | .staatslotterie =>
      match a with
      | .kreditierterPreis => .unklagbar
      | .gewinnauszahlung => if preisEntrichtetOderHinterlegt then .klagbar else .offen

/-- **Befund (§ 1271 Satz 2):** Der Preis einer privaten Wette ist nie klagbar, gleich wie die Lesart und der Anspruch. -/
theorem private_wette_unklagbar (les : Lesart) (a : Anspruch) (b : Bool) :
    klagbarkeit les .privateWette a b = .unklagbar := by
  simp [klagbarkeit]

/-- **Befund (§ 1274):** Bei der Staatslotterie hängt es von den Plänen ab, nicht von den Wettregeln. -/
theorem staatslotterie_nach_plan (les : Lesart) (a : Anspruch) (b : Bool) :
    klagbarkeit les .staatslotterie a b = .vomPlanAbhaengig := by
  simp [klagbarkeit]

/-- **Befund (Spannung zu § 1274):** Bei der Buchmacherwette ist nach der Lesart ohne Staatslotterie nichts klagbar; nach RS0111136 ist die Auszahlung des Wettgewinns klagbar, wenn der Wettpreis entrichtet oder hinterlegt wurde, der kreditierte Preis nicht, und bei nicht entrichtetem Preis bleibt die Auszahlung offen. -/
theorem buchmacher_lesarten :
    klagbarkeit .keineStaatslotterie .buchmacherwette .gewinnauszahlung true = .unklagbar ∧
    klagbarkeit .staatslotterie .buchmacherwette .gewinnauszahlung true = .klagbar ∧
    klagbarkeit .staatslotterie .buchmacherwette .gewinnauszahlung false = .offen ∧
    klagbarkeit .staatslotterie .buchmacherwette .kreditierterPreis false = .unklagbar ∧
    klagbarkeit .keineStaatslotterie .buchmacherwette .kreditierterPreis false = .unklagbar := by
  decide

/-- **Befund (Spannung zu § 1274):** Klagbar ist ein Anspruch nur bei der Lesart nach RS0111136, nur bei der Buchmacherwette, nur bei der Auszahlung des Wettgewinns und nur bei entrichtetem oder hinterlegtem Preis. -/
theorem klagbar_nur_wenn (les : Lesart) (g : Geschaeft) (a : Anspruch) (b : Bool)
    (h : klagbarkeit les g a b = .klagbar) :
    les = .staatslotterie ∧ g = .buchmacherwette ∧ a = .gewinnauszahlung ∧ b = true := by
  cases les <;> cases g <;> cases a <;> cases b <;> simp_all [klagbarkeit]

/-! ## Differenzgeschäft (RS0022377, RS0106836, RS0106840) -/

/-- Die Tatsachen für das Differenzgeschäft; keine Voreinstellungen. -/
structure Differenz where
  /-- Die Absicht, nur die Differenz zu zahlen, lag schon bei Vertragsabschluss vor (RS0106840). -/
  absichtBeiAbschluss : Bool
  /-- Beide Parteien wollten nur die Differenz zahlen. -/
  absichtBeider : Bool
  /-- Die Absicht einer Partei war dem anderen Teil bei Abschluss bekannt. -/
  absichtEinerDemAnderenBekannt : Bool
  /-- Nur eine Partei spekulierte, der andere Teil wusste es nicht. -/
  einseitigeSpekulation : Bool
  /-- Das Geschäft wurde anerkannt. -/
  anerkannt : Bool
  deriving DecidableEq, Repr

/-- RS0022377, RS0106840: Ein Differenzgeschäft liegt vor, wenn bei Vertragsabschluss die Absicht der Parteien oder die dem anderen Teil bekannte Absicht einer Partei auf bloße Differenzzahlung ging; die bloß einseitige, unbekannte Spekulation lässt das Modell offen (RS0106835 sieht den Vertragszweck als maßgeblich). -/
def istDifferenz (d : Differenz) : Wertung :=
  if d.absichtBeiAbschluss then
    if d.absichtBeider ∨ d.absichtEinerDemAnderenBekannt then .ja
    else if d.einseitigeSpekulation then .offen
    else .nein
  else .nein

/-- RS0106836: Das Differenzgeschäft ist nicht klagbar. -/
def klagbarDifferenz (d : Differenz) : Klagbarkeit :=
  match istDifferenz d with
  | .ja => .unklagbar
  | .nein => .nichtErfasst
  | .offen => .offen

/-- **Befund (RS0106836):** Ist ein Differenzgeschäft festgestellt, ist es unklagbar. -/
theorem differenz_unklagbar (d : Differenz) (h : istDifferenz d = .ja) : klagbarDifferenz d = .unklagbar := by
  simp [klagbarDifferenz, h]

/-- **Befund (RS0106836):** Eine Anerkennung ändert nichts. -/
theorem anerkennung_aendert_nichts (d : Differenz) (a : Bool) :
    klagbarDifferenz { d with anerkannt := a } = klagbarDifferenz d := by
  simp [klagbarDifferenz, istDifferenz]

/-- **Beispiel (RS0022377, RS0106840):** Absicht beider schon bei Abschluss: Differenzgeschäft; erst später gefasst: keines; einseitig und unbekannt: offen. -/
theorem differenz_beispiele :
    istDifferenz ⟨true, true, false, false, false⟩ = .ja ∧
    istDifferenz ⟨false, true, true, false, false⟩ = .nein ∧
    istDifferenz ⟨true, false, false, true, false⟩ = .offen ∧
    istDifferenz ⟨true, false, true, false, false⟩ = .ja := by
  decide

/-! ## Spiel (§ 1272 ABGB) -/

/-- Wette oder Spiel. -/
inductive Gattung where
  /-- Die Wette. -/
  | wette
  /-- Das Spiel. -/
  | spiel
  deriving DecidableEq, Repr

/-- Welcher Regelwerk gilt. -/
inductive Regelwerk where
  /-- Die für Wetten festgesetzten Rechte (§§ 1270, 1271). -/
  | wettenRechte
  /-- Die Regeln der übrigen Verträge. -/
  | uebrigeVertraege
  /-- Von den Paragraphen dieses Moduls nicht erfasst. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1272 Satz 2: Die für Wetten festgesetzten Rechte gelten auch für Spiele. -/
def regelwerk (_g : Gattung) : Regelwerk := .wettenRechte

/-- **Befund (§ 1272):** Ein Spiel hat dieselben Rechte wie eine Wette. -/
theorem spiel_wie_wette : regelwerk .spiel = regelwerk .wette := rfl

/-- Grund einer Schuld im Spielumfeld. -/
inductive Schuldgrund where
  /-- Der Verlust im Spiel. -/
  | spielverlust
  /-- Ein Darlehen zum Zweck eines erlaubten Spiels (RS0024140). -/
  | darlehenFuerErlaubtesSpiel
  deriving DecidableEq, Repr

/-- RS0024140: Durch ein Darlehen zum Zweck eines erlaubten Spiels entsteht keine Spielschuld; das Darlehen ist rückforderbar. -/
def entstehtSpielschuld (g : Schuldgrund) : Bool :=
  match g with
  | .spielverlust => true
  | .darlehenFuerErlaubtesSpiel => false

/-- **Befund (RS0024140):** Das Darlehen zum erlaubten Spiel begründet keine Spielschuld, der Spielverlust schon. -/
theorem darlehen_keine_spielschuld :
    entstehtSpielschuld .darlehenFuerErlaubtesSpiel = false ∧ entstehtSpielschuld .spielverlust = true := by
  decide

/-! ## Los (§ 1273 ABGB) -/

/-- Wofür das Los dient. -/
inductive LosZweck where
  /-- Das Los zielt auf eine Wette ab. -/
  | wette
  /-- Das Los zielt auf ein Spiel ab. -/
  | spiel
  /-- Das Los entscheidet eine Teilung. -/
  | teilung
  /-- Das Los entscheidet eine Wahl. -/
  | wahl
  /-- Das Los entscheidet eine Streitigkeit. -/
  | streitigkeit
  deriving DecidableEq, Repr

/-- § 1273: Ein zwischen Privatpersonen auf eine Wette oder ein Spiel abzielendes Los wird nach den Wett- und Spielvorschriften beurteilt; soll eine Teilung, eine Wahl oder eine Streitigkeit durch das Los entschieden werden, treten die Rechte der übrigen Verträge ein. -/
def losRegelwerk (zwischenPrivatpersonen : Bool) (z : LosZweck) : Regelwerk :=
  match z with
  | .wette => if zwischenPrivatpersonen then .wettenRechte else .nichtErfasst
  | .spiel => if zwischenPrivatpersonen then .wettenRechte else .nichtErfasst
  | .teilung => .uebrigeVertraege
  | .wahl => .uebrigeVertraege
  | .streitigkeit => .uebrigeVertraege

/-- **Beispiel (§ 1273):** Los auf Wette oder Spiel zwischen Privatpersonen: Wettenrechte; Los für Teilung, Wahl oder Streitigkeit: übrige Verträge, auch ohne Privatpersonen; Los auf Wette ohne Privatpersonen: nicht erfasst. -/
theorem los_beispiele :
    losRegelwerk true .wette = .wettenRechte ∧ losRegelwerk true .spiel = .wettenRechte ∧
    losRegelwerk false .teilung = .uebrigeVertraege ∧ losRegelwerk true .wahl = .uebrigeVertraege ∧
    losRegelwerk false .streitigkeit = .uebrigeVertraege ∧ losRegelwerk false .wette = .nichtErfasst := by
  decide

end AustrianLawLean.ABGB.WetteSpiel
