import AustrianLawLean.Grundlagen.Wertung

/-!
# Zahlung: von wem, an wen, Einlösung (§§ 1421 bis 1424 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1421 (`NOR40193079`), § 1422 (`NOR12019168`), § 1423 (`NOR12019169`), § 1424 (`NOR12019170`). Die Zahlungsfrist (§§ 1417 bis 1420) steht in `ABGB.ZahlungFrist`, die Hinterlegung und die Quittung (§§ 1425 bis 1430) in `ABGB.HinterlegungQuittung`, die Rückforderung (§§ 1431 bis 1437) in `ABGB.Nichtschuld`.

Zitate:
* **§ 1421 ABGB (von wem):** „Auch eine Person, die sonst unfähig ist, ihr Vermögen zu verwalten, kann eine richtige und verfallene Schuld rechtmäßig abtragen, und sich ihrer Verbindlichkeit entledigen. Hätte sie aber eine noch ungewisse, oder nicht verfallene Schuld abgetragen, so ist ihr gesetzlicher Vertreter berechtigt, das Geleistete zurückzufordern.“
* **§ 1422 ABGB:** „Wer die Schuld eines anderen, für die er nicht haftet (§ 1358), bezahlt, kann vor oder bei der Zahlung vom Gläubiger die Abtretung seiner Rechte verlangen; hat er dies getan, so wirkt die Zahlung als Einlösung der Forderung.“
* **§ 1423 ABGB:** „Wird die Einlösung mit Einverständnis des Schuldners angeboten, so muß der Gläubiger die Zahlung annehmen; doch hat er außer dem Falle des Betruges für die Einbringlichkeit und Richtigkeit der Forderung nicht zu haften. Ohne Einwilligung des Schuldners kann dem Gläubiger von einem Dritten in der Regel (§ 462) die Zahlung nicht aufgedrängt werden.“
* **§ 1424 ABGB (an wen):** „Der Schuldbetrag muß dem Gläubiger oder dessen zum Empfange geeigneten Machthaber, oder demjenigen geleistet werden, den das Gericht als Eigenthümer der Forderung erkannt hat. Was jemand an eine Person bezahlt hat, die ihr Vermögen nicht selbst verwalten darf, ist er in so weit wieder zu zahlen verbunden, als das Bezahlte nicht wirklich vorhanden, oder zum Nutzen des Empfängers verwendet worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1421"` (1 Treffer, gelesen), `"ABGB §1422"` (66 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1423"` (22 Treffer, die ersten zehn gelesen), `"ABGB §1424"` (28 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 1421, OGH RS0033376** (`ECLI:AT:OGH0002:1955:RS0033376`, 3 Ob 453/55, 16. 11. 1955): »Auch die vom Vertreter des Handlungsunfähigen in Überschreitung seiner Vertretungsmacht geleistete Zahlung hat Erfüllungswirkung.« Nicht modelliert.
* **§ 1422, OGH RS0033441** (`ECLI:AT:OGH0002:1955:RS0033441`, 11 Entscheidungen, zuletzt 2025): »Für den Übergang nach § 1422 ABGB ist wesentlich, dass vor oder bei der Zahlung vom Gläubiger die Abtretung seiner Rechte verlangt wird. Eine später abgegebene Abtretungserklärung hat nur deklarativen Charakter.« **RS0033405** (`ECLI:AT:OGH0002:1991:RS0033405`, 8 Entscheidungen, zuletzt 2025): Die »notwendige« Zession des § 1422 setze nur voraus, dass der Gläubiger bereit ist, die Zahlung anzunehmen, und der Zahler bei der Zahlung ein Abtretungsbegehren stelle; sie habe dann dieselben Wirkungen wie die Legalzession nach § 1358.
* **§ 1422, OGH RS0121638** (`ECLI:AT:OGH0002:2006:RS0121638`, 8 ObA 3/06h, 18. 12. 2006): Die §§ 1422, 1423 »räumen zwar demjenigen, der die Schuld eines anderen, für die er nicht haftet, bezahlt, die Möglichkeit ein, eine Abtretung der Rechte zu begehren, verpflichten diesen aber nicht dazu. Hat der Zahlende nicht einmal schlüssig die Abtretung verlangt, so führt die Zahlung zur Tilgung und damit zum Untergang der Sicherungsrechte; es steht ihm gegen den Schuldner dann nur der Anspruch nach § 1042 ABGB zu.« Siehe Spannungen.
* **§ 1422, OGH RS0011276** (`ECLI:AT:OGH0002:1975:RS0011276`, zuletzt 2026) und **RS0033420**: Die Hypothek geht bei der Einlösung ohne bücherliche Übertragung auf den Zahler über; die Eintragung sei nur deklarativ. **RS0019889**: Das Rückgriffsrecht setze voraus, dass bereits Zahlung geleistet wurde. **RS0033415, RS0016154, RS0133508, RS0011369, RS0033033** (je gelesen): Höchstbetragshypothek, Eintragungsart, Barkaution, Rekurslegitimation. Nicht modelliert (Grundbuchrecht, Pfandrecht).
* **§ 1423, OGH RS0126682** (`ECLI:AT:OGH0002:2011:RS0126682`, 2 Ob 12/10v, 27. 1. 2011): »Auch eine mit Einverständnis des Schuldners erfolgte Zahlung eines Dritten muss der Gläubiger nicht annehmen, wenn er nach § 1413 ABGB zur Zurückweisung der Zahlung berechtigt ist.« Das Modell führt es (`annahmepflicht`).
* **§ 1423, OGH RS0105580** (`ECLI:AT:OGH0002:1996:RS0105580`, 1 Ob 55/95, 25. 6. 1996): Die Einlösung der Forderung bei der Höchstbetragshypothek durch den Realschuldner sei unwirksam, wenn der Pfandgläubiger oder der Kreditschuldner widerspricht. **RS0029216** (`ECLI:AT:OGH0002:1981:RS0029216`): Kein vorzeitiges Austrittsrecht des Arbeitnehmers bei Eröffnung des Ausgleichsverfahrens, wenn das Entgelt rechtzeitig mit Zustimmung des Arbeitgebers durch einen Dritten bezahlt wird. **RS0013242, RS0104885, RS0032727, RS0104888, RS0032683, RS0011469** (je gelesen): Realteilung, Kredithypothek, Mietrechte, Vertragsübernahme. Nicht modelliert.
* **§ 1424, OGH RS0033503** (`ECLI:AT:OGH0002:1977:RS0033503`, 10 Entscheidungen, zuletzt 2017): »Die Leistung an einen anderen als den Gläubiger befreit den Schuldner nur dann, wenn dieser Vertreter oder ermächtigte Empfangsperson des Gläubigers ist oder wenn der Gläubiger den Schuldner ermächtigt hat, an einen Dritten zu leisten.« **RS0033510** (`ECLI:AT:OGH0002:1981:RS0033510`, 4 Entscheidungen, zuletzt 2017): Ein zum Empfange geeigneter Machthaber liege »nicht nur dann vor, wenn ihm der Gläubiger Vollmacht zur Empfangnahme der Leistung erteilt hat, sondern auch dann, wenn vom Gläubiger ein Dritter ermächtigt worden ist«. Das Modell führt es (`Empfang.machthaber`).
* **§ 1424, OGH RS0014647** (`ECLI:AT:OGH0002:1982:RS0014647`, 13 Entscheidungen, zuletzt 2024): »Der Geschäftsunfähige hat das Geld, das er auf Grund des ungültigen Rechtsgeschäftes erhalten hat, nur insoweit zurückzustellen, als es bei ihm noch vorhanden oder zu seinem Vorteil verwendet worden ist.« **RS0116400** (`ECLI:AT:OGH0002:2002:RS0116400`, 7 Entscheidungen, zuletzt 2021): Als Nutzen habe sich der Geschäftsunfähige anrechnen zu lassen, was seine Vermögenssituation nachhaltig verbesserte, indem er »Anschaffungen von bleibendem Wert tätigte, richtige und fällige Schulden tilgte oder sich einen Aufwand ersparte«. **RS0048088, RS0116399** (je gelesen): Beweislast für den Wegfall der Bereicherung (RS0048088, Kläger beweist den Eintritt, Beklagter den Wegfall; RS0116399 zur Erleichterung beim Nachweis). Nicht modelliert (Beweislast).
* **§ 1424, OGH RS0049249** (`ECLI:AT:OGH0002:1950:RS0049249`, 2 Entscheidungen, zuletzt 2018): »Der Zahlung an den Abwesenheitskurators kommt schuldbefreiende Wirkung zu, es sei denn, daß der Schuldner die Kuratorbestellung wider besseres Wissen veranlaßt, also erschlichen hat.« **RS0011442** (`ECLI:AT:OGH0002:1951:RS0011442`): Hat der Schuldner entgegen der Weisung des Gläubigers an einen Dritten geleistet, dem an der Forderung ein Pfandrecht zusteht, habe dies keine befreiende Wirkung. **RS0131376, RS0108234** (je gelesen): Verwalter während eines Anfechtungsverfahrens, Gutgläubigkeit im Rückabwicklungsverfahren. Nicht modelliert.

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1421 Satz 1 sagt „richtige und verfallene Schuld“, Satz 2 „noch ungewisse, oder nicht verfallene Schuld“; der Fall einer gewiss nicht bestehenden Schuld (Nichtschuld) steht in keinem der beiden Sätze. Das Modell führt ihn als „nicht erfasst“ (`Bestand.nichtBestehend`, `nichtschuld_nicht_erfasst`); für ihn gelten die §§ 1431 ff (siehe `ABGB.Nichtschuld`).
* § 1421 Satz 2 erlaubt dem gesetzlichen Vertreter die Rückforderung einer „nicht verfallenen“ (richtigen) Schuld; § 1434 Satz 2 sagt für die richtige und unbedingte Schuld, sie könne ‚deßwegen nicht zurückgefordert werden, weil die Zahlungsfrist noch nicht verfallen ist‘. Beide Vorschriften stehen nebeneinander; das Modell führt § 1421 nur für die Person, die ihr Vermögen nicht verwalten kann.
* § 1424 Satz 2 sagt „in so weit wieder zu zahlen verbunden, als das Bezahlte nicht wirklich vorhanden, oder zum Nutzen des Empfängers verwendet worden ist“; das Modell liest das als ‚nicht (vorhanden oder zum Nutzen verwendet)‘ (`nochmalsZuZahlen`). Eine Rechtsprechung, die die Verknüpfung anders liest, wurde nicht gefunden.
* § 1422 sagt „vor oder bei der Zahlung“; was für eine nach der Zahlung abgegebene Abtretungserklärung gilt, sagt der Wortlaut nicht; RS0033441 nennt sie »deklarativ«. Was das für Tilgung und Einlösung heißt, ist nicht gelesen; das Modell führt es als „nicht erfasst“ (`Verlangen.spaeter`).
* § 1423 Satz 2 sagt „in der Regel (§ 462)“; § 462 regelt, dass vor der Feilbietung jedem eingetragenen Pfandgläubiger die Einlösung der Forderung zu gestatten ist (RIS-Text § 462 gelesen). Die Ausnahme ist im Modell ein Eingabewert (`pfandgl462`), nicht berechnet.

### § 1422: Zahlung ohne Abtretungsverlangen tilgt, löst nicht ein
**Art:** Ergänzung

**Wortlaut:** § 1422 „Wer die Schuld eines anderen, für die er nicht haftet (§ 1358), bezahlt, kann vor oder bei der Zahlung vom Gläubiger die Abtretung seiner Rechte verlangen; hat er dies getan, so wirkt die Zahlung als Einlösung der Forderung.“ (`NOR12019168`)

**Rechtsprechung:** OGH RS0121638 (8 ObA 3/06h, 18. 12. 2006): »Hat der Zahlende nicht einmal schlüssig die Abtretung verlangt, so führt die Zahlung zur Tilgung und damit zum Untergang der Sicherungsrechte; es steht ihm gegen den Schuldner dann nur der Anspruch nach § 1042 ABGB zu.«

**Modell:** Der Wortlaut sagt nur, was bei Verlangen gilt. Das Modell ergänzt mit der Rechtsprechung: Verlangt der Zahler die Abtretung nie, so tilgt die Zahlung die Schuld (`wirkung1422`, `ohne_verlangen_tilgung`, `verlangen_einloesung`).

## Befunde

* **§ 1421: Eine richtige und verfallene Schuld kann auch eine Person ohne Verwaltungsbefugnis wirksam zahlen; bei ungewisser oder nicht verfallener Schuld kann der gesetzliche Vertreter zurückfordern; eine gewiss nicht bestehende Schuld regelt § 1421 nicht (`richtig_verfallen_befreit`, `ungewiss_oder_unfaellig_rueckforderbar`, `nichtschuld_nicht_erfasst`).**
* **§ 1422: Wer vor oder bei der Zahlung die Abtretung verlangt, löst die Forderung ein; wer sie nie verlangt, tilgt die Schuld; wer selbst haftet, fällt unter § 1358 (`verlangen_einloesung`, `ohne_verlangen_tilgung`, `haftung_nicht_erfasst`).**
* **§ 1423: Bei Einverständnis des Schuldners muss der Gläubiger die Einlösung annehmen (außer bei Zurückweisungsrecht nach § 1413), ohne Einverständnis in der Regel nicht; für Einbringlichkeit haftet er nur bei Betrug (`annahmepflicht_beispiele`, `haftung_nur_bei_betrug`).**
* **§ 1424: Befreiend zahlt nur an den Gläubiger, seinen Machthaber oder den gerichtlich erkannten Eigentümer der Forderung (`befreiend_nur_an_berechtigte`); an eine Person ohne Verwaltungsbefugnis ist insoweit nochmals zu zahlen, als das Bezahlte nicht vorhanden oder nicht zum Nutzen verwendet ist (`nochmals_hoechstens_bezahlt`, `nochmals_null_wenn_alles_gedeckt`, `nochmals_gleich_bezahlt_ohne_deckung`, `nochmals_summe`).**
* **Nicht-Leerheit:** `zahlungperson_beispiele` erreicht jeden Ausgang.

**Annahmen:** (1) Der Bestand der Schuld (richtig, ungewiss, nicht bestehend), die Verfallenheit, das Verlangen der Abtretung, das Einverständnis des Schuldners, das Zurückweisungsrecht nach § 1413 und die Person des Empfängers sind Tatsachen und Eingaben. (2) Der Empfänger ‚zum Empfange geeigneter Machthaber‘ umfasst auch den vom Gläubiger ermächtigten Dritten (RS0033510). (3) Beträge sind ganze Cent; ‚vorhanden oder zum Nutzen verwendet‘ ist ein Betrag, der höchstens das Bezahlte ausmacht; ein höherer Wert wird als das Bezahlte behandelt. (4) „Nicht erfasst“ heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 1421: Zahlung des Vertreters bei Überschreitung der Vertretungsmacht (RS0033376), die Vertretungsbefugnis im Einzelnen, die Rückforderung im Einzelnen (siehe `ABGB.Nichtschuld`).
* § 1422: Der Rechtsübergang der Pfandrechte und Hypotheken im Einzelnen (RS0011276, RS0033420, RS0033415, RS0011369), Höchstbetragshypothek (RS0033033), Rückgriff (RS0019889), der Anspruch nach § 1042, die Wirkung der später abgegebenen Erklärung (RS0033441, nur zitiert), die übrigen 56 nicht abgefragten Treffer.
* § 1423: Der Inhalt von § 462 (Einlösungsrecht des eingetragenen Pfandgläubigers vor der Feilbietung), § 1413 (nicht Teil dieses Pakets), Einlösung durch den Realschuldner (RS0105580, RS0011469), Vertragsübernahme (RS0032683), die übrigen 12 nicht abgefragten Treffer.
* § 1424: Die Beweislast (RS0048088, RS0116399), der Begriff des Nutzens im Einzelnen (RS0116400), Zahlung an den Abwesenheitskurator (RS0049249), Pfandgläubiger (RS0011442), Verwalter (RS0131376), die übrigen 18 nicht abgefragten Treffer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1421–1424 ABGB, OGH RS0033376, RS0033441, RS0033405, RS0121638 | `richtig_verfallen_befreit`, `ungewiss_oder_unfaellig_rueckforderbar`, `nichtschuld_nicht_erfasst`, `verlangen_einloesung`

namespace AustrianLawLean.ABGB.ZahlungPerson

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Zahlung durch eine Person ohne Verwaltungsbefugnis (§ 1421 ABGB) -/

/-- Bestand der Schuld. -/
inductive Bestand where
  /-- Die Schuld ist richtig. -/
  | richtig
  /-- Die Schuld ist noch ungewiss. -/
  | ungewiss
  /-- Die Schuld besteht gewiss nicht (Nichtschuld). -/
  | nichtBestehend
  deriving DecidableEq, Repr

/-- Ausgang nach § 1421. -/
inductive Zahlung1421 where
  /-- Die Zahlung ist rechtmäßig und befreit (Satz 1). -/
  | befreiend
  /-- Der gesetzliche Vertreter ist berechtigt, das Geleistete zurückzufordern (Satz 2). -/
  | vertreterKannZurueckfordern
  /-- § 1421 trifft keine Aussage (Nichtschuld, §§ 1431 ff). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1421: Eine Person, die ihr Vermögen nicht verwalten kann, zahlt eine richtige und verfallene Schuld rechtmäßig (Satz 1); eine noch ungewisse oder nicht verfallene Schuld kann der gesetzliche Vertreter zurückfordern (Satz 2). -/
def zahlung1421 (bestand : Bestand) (verfallen : Bool) : Zahlung1421 :=
  match bestand with
  | .nichtBestehend => .nichtErfasst
  | .ungewiss => .vertreterKannZurueckfordern
  | .richtig => if verfallen then .befreiend else .vertreterKannZurueckfordern

/-- **Befund (§ 1421 Satz 1):** Eine richtige und verfallene Schuld befreit. -/
theorem richtig_verfallen_befreit : zahlung1421 .richtig true = .befreiend := rfl

/-- **Befund (§ 1421 Satz 2):** Ist die Schuld ungewiss oder nicht verfallen, kann der gesetzliche Vertreter zurückfordern; ob die ungewisse Schuld verfallen ist, ändert daran nichts. -/
theorem ungewiss_oder_unfaellig_rueckforderbar (v : Bool) :
    zahlung1421 .ungewiss v = .vertreterKannZurueckfordern ∧ zahlung1421 .richtig false = .vertreterKannZurueckfordern := by
  simp [zahlung1421]

/-- **Befund (§ 1421, Grenze):** Eine gewiss nicht bestehende Schuld regelt § 1421 nicht. -/
theorem nichtschuld_nicht_erfasst (v : Bool) : zahlung1421 .nichtBestehend v = .nichtErfasst := rfl

/-! ## Einlösung (§§ 1422 und 1423 ABGB) -/

/-- Wann der Zahler die Abtretung verlangt. -/
inductive Verlangen where
  /-- Vor oder bei der Zahlung (§ 1422). -/
  | vorOderBei
  /-- Erst nach der Zahlung: § 1422 trifft keine Aussage (RS0033441: Erklärung deklarativ). -/
  | spaeter
  /-- Nie (auch nicht schlüssig, RS0121638). -/
  | nie
  deriving DecidableEq, Repr

/-- Wirkung der Zahlung. -/
inductive Wirkung1422 where
  /-- Die Zahlung wirkt als Einlösung der Forderung. -/
  | einloesung
  /-- Die Zahlung tilgt die Schuld; die Sicherungsrechte gehen unter, es bleibt der Anspruch nach § 1042 (RS0121638). -/
  | tilgung
  /-- § 1422 trifft keine Aussage (Zahler haftet selbst, § 1358; Verlangen erst nach der Zahlung). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1422 mit RS0121638: Wer die Schuld eines anderen, für die er nicht haftet, bezahlt und vor oder bei der Zahlung die Abtretung verlangt, löst ein; wer sie nie verlangt, tilgt. `haftet`: Der Zahler haftet für die Schuld (§ 1358). -/
def wirkung1422 (haftet : Bool) (v : Verlangen) : Wirkung1422 :=
  if haftet then .nichtErfasst
  else match v with
    | .vorOderBei => .einloesung
    | .spaeter => .nichtErfasst
    | .nie => .tilgung

/-- **Befund (§ 1422):** Wer nicht haftet und die Abtretung vor oder bei der Zahlung verlangt, löst die Forderung ein. -/
theorem verlangen_einloesung : wirkung1422 false .vorOderBei = .einloesung := rfl

/-- **Befund (RS0121638):** Wer die Abtretung nie verlangt, tilgt die Schuld. -/
theorem ohne_verlangen_tilgung : wirkung1422 false .nie = .tilgung := rfl

/-- **Befund (§ 1422, Grenze):** Wer selbst für die Schuld haftet, fällt unter § 1358; § 1422 trifft keine Aussage, was immer er verlangt. -/
theorem haftung_nicht_erfasst (v : Verlangen) : wirkung1422 true v = .nichtErfasst := by
  cases v <;> rfl

/-- Muss der Gläubiger die angebotene Zahlung des Dritten annehmen? -/
inductive Annahme where
  /-- Der Gläubiger muss annehmen (§ 1423 Satz 1). -/
  | pflicht
  /-- Die Zahlung kann ihm nicht aufgedrängt werden (§ 1423 Satz 2 „in der Regel“; Zurückweisungsrecht nach § 1413, RS0126682). -/
  | keinePflicht
  /-- Ohne Einwilligung des Schuldners, aber der Ausnahmefall des § 462 liegt vor: § 1423 trifft keine Aussage. -/
  | ausnahme462
  deriving DecidableEq, Repr

/-- § 1423: Mit Einverständnis des Schuldners muss der Gläubiger annehmen, außer er darf die Zahlung nach § 1413 zurückweisen (RS0126682); ohne Einverständnis kann ihm die Zahlung „in der Regel (§ 462)“ nicht aufgedrängt werden. `pfandgl462` ist die Eingabe, dass der Ausnahmefall des § 462 vorliegt (eingetragener Pfandgläubiger vor der Feilbietung). -/
def annahmepflicht (einverstaendnisSchuldner zurueckweisung1413 pfandgl462 : Bool) : Annahme :=
  if einverstaendnisSchuldner then (if zurueckweisung1413 then .keinePflicht else .pflicht)
  else if pfandgl462 then .ausnahme462 else .keinePflicht

/-- **Befund (§ 1423, Nicht-Leerheit):** Alle Ausgänge. -/
theorem annahmepflicht_beispiele :
    annahmepflicht true false false = .pflicht ∧ annahmepflicht true true false = .keinePflicht ∧
    annahmepflicht false false false = .keinePflicht ∧ annahmepflicht false false true = .ausnahme462 := by
  decide

/-- § 1423 Satz 1 Halbsatz 2: Der Gläubiger haftet für die Einbringlichkeit und Richtigkeit der Forderung nur im Falle des Betruges. -/
def haftetFuerForderung (betrug : Bool) : Bool := betrug

/-- **Befund (§ 1423):** Ohne Betrug keine Haftung, mit Betrug Haftung. -/
theorem haftung_nur_bei_betrug : haftetFuerForderung false = false ∧ haftetFuerForderung true = true := by decide

/-! ## Zahlung an wen (§ 1424 ABGB) -/

/-- Wer die Zahlung empfängt. Keine Voreinstellungen. -/
structure Empfang where
  /-- Der Empfänger ist der Gläubiger. -/
  istGlaeubiger : Bool
  /-- Der Empfänger ist zum Empfange geeigneter Machthaber des Gläubigers (Vollmacht oder Ermächtigung, RS0033510). -/
  machthaber : Bool
  /-- Das Gericht hat den Empfänger als Eigentümer der Forderung erkannt. -/
  gerichtlichErkannt : Bool
  deriving DecidableEq, Repr

/-- § 1424 Satz 1: Befreiend ist die Leistung an den Gläubiger, seinen zum Empfange geeigneten Machthaber oder den gerichtlich erkannten Eigentümer der Forderung. -/
def Empfang.befreiend (e : Empfang) : Bool := e.istGlaeubiger || e.machthaber || e.gerichtlichErkannt

/-- **Befund (§ 1424 Satz 1, RS0033503):** Wer nichts davon ist, empfängt nicht befreiend; jede der drei Eigenschaften genügt. -/
theorem befreiend_nur_an_berechtigte :
    (Empfang.mk false false false).befreiend = false ∧ (Empfang.mk true false false).befreiend = true ∧
    (Empfang.mk false true false).befreiend = true ∧ (Empfang.mk false false true).befreiend = true := by
  decide

/-- § 1424 Satz 2: Wieviel ist nochmals zu zahlen, wenn an eine Person bezahlt wurde, die ihr Vermögen nicht selbst verwalten darf? `bezahlt` ist der Betrag in Cent, `vorhandenOderGenutzt` der Teil davon, der noch wirklich vorhanden oder zum Nutzen des Empfängers verwendet worden ist. -/
def nochmalsZuZahlen (bezahlt vorhandenOderGenutzt : Nat) : Nat := bezahlt - vorhandenOderGenutzt

/-- **Befund (§ 1424 Satz 2):** Nie mehr als das Bezahlte ist nochmals zu zahlen. -/
theorem nochmals_hoechstens_bezahlt (b v : Nat) : nochmalsZuZahlen b v ≤ b := Nat.sub_le b v

/-- **Befund (§ 1424 Satz 2):** Ist alles vorhanden oder zum Nutzen verwendet, ist nichts nochmals zu zahlen (Grenze: ein Cent weniger gedeckt ergibt ein Cent). -/
theorem nochmals_null_wenn_alles_gedeckt (b : Nat) :
    nochmalsZuZahlen b b = 0 ∧ nochmalsZuZahlen (b + 1) b = 1 := by
  unfold nochmalsZuZahlen
  omega

/-- **Befund (§ 1424 Satz 2):** Ist nichts vorhanden und nichts zum Nutzen verwendet, ist das Ganze nochmals zu zahlen. -/
theorem nochmals_gleich_bezahlt_ohne_deckung (b : Nat) : nochmalsZuZahlen b 0 = b := Nat.sub_zero b

/-- **Befund (§ 1424 Satz 2):** Das Gedeckte und das nochmals zu Zahlende ergeben zusammen das Bezahlte. -/
theorem nochmals_summe (b v : Nat) : nochmalsZuZahlen b v + min b v = b := by
  unfold nochmalsZuZahlen
  omega

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang der Entscheidungsfunktionen kommt vor. -/
theorem zahlungperson_beispiele :
    zahlung1421 .richtig true = .befreiend ∧ zahlung1421 .richtig false = .vertreterKannZurueckfordern ∧
    zahlung1421 .ungewiss true = .vertreterKannZurueckfordern ∧ zahlung1421 .nichtBestehend false = .nichtErfasst ∧
    wirkung1422 false .vorOderBei = .einloesung ∧ wirkung1422 false .nie = .tilgung ∧
    wirkung1422 false .spaeter = .nichtErfasst ∧ wirkung1422 true .nie = .nichtErfasst ∧
    nochmalsZuZahlen 10000 4000 = 6000 ∧ nochmalsZuZahlen 10000 12000 = 0 := by
  decide

end AustrianLawLean.ABGB.ZahlungPerson
