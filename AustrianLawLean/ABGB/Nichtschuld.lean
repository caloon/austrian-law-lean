import AustrianLawLean.Grundlagen.Wertung

/-!
# Zahlung einer Nichtschuld und ihre Grenzen (§§ 1431 bis 1433 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1431 (`NOR12019177`), § 1432 (`NOR12019178`), § 1433 (`NOR40193080`). Die bedingte und ungewisse Schuld, den Wegfall des Rechtsgrundes, die Wahlschuld und die Redlichkeit des Empfängers (§§ 1434 bis 1437) regelt `ABGB.NichtschuldFolgen`; die Zahlung durch Personen ohne Verwaltungsbefugnis bei bestehender Schuld (§ 1421) steht in `ABGB.ZahlungPerson`.

Zitate:
* **§ 1431 ABGB (Zahlung einer Nichtschuld):** „Wenn jemanden aus einem Irrthume, wäre es auch ein Rechtsirrthum, eine Sache oder eine Handlung geleistet worden, wozu er gegen den Leistenden kein Recht hat; so kann in der Regel im ersten Falle die Sache zurückgefordert, im zweyten aber ein dem verschafften Nutzen angemessener Lohn verlangt werden.“
* **§ 1432 ABGB:** „Doch können Zahlungen einer verjährten, oder einer solchen Schuld, welche nur aus Mangel der Förmlichkeiten ungültig ist, oder zu deren Eintreibung das Gesetz bloß das Klagerecht versagt, eben so wenig zurückgefordert werden, als wenn jemand eine Zahlung leistet, von der er weiß, daß er sie nicht schuldig ist.“
* **§ 1433 ABGB:** „Diese Vorschrift (§ 1432) kann aber auf den Fall, in dem eine minderjährige, eine nicht geschäftsfähige volljährige oder eine andere Person bezahlt hat, die nicht frei über ihr Eigentum verfügen kann, nicht angewendet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1431"` (292 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1432"` (49 Treffer, die ersten zehn gelesen), `"ABGB §1433"` (1 Treffer, gelesen). Nicht abgefragt: die übrigen 282 Treffer zu § 1431 und 39 zu § 1432, VwGH und VfGH.
* **§ 1431, OGH RS0033558** (`ECLI:AT:OGH0002:1968:RS0033558`, 19 Entscheidungen, zuletzt 2026): »Wer eine Leistung erbracht hat, die er nicht schuldig war und deshalb zurückfordert, hat seinen Irrtum zu beweisen, es sei denn, dass nach Sachlage die wissentliche Zahlung einer Nichtschuld nicht in Frage kommt«. Beweislast, nicht modelliert; der Irrtum ist im Modell eine Tatsache (`Zahlung.irrtum`).
* **§ 1431, OGH RS0033569** (`ECLI:AT:OGH0002:1970:RS0033569`, 22 Entscheidungen, zuletzt 2025): »Die Zahlung einer Nichtschuld unter dem Druck einer Vollstreckung gewährt ohne Rücksicht auf einen Irrtum des Leistenden den Kondiktionsanspruch.« Siehe Spannungen.
* **§ 1431, OGH RS0033612** (`ECLI:AT:OGH0002:1971:RS0033612`, 28 Entscheidungen, zuletzt 2026): »Hatte der Schuldner Zweifel über den Bestand der Schuld und dennoch geleistet, so ist die Rückforderung ausgeschlossen, wenn die Zahlung den rechtsgeschäftlichen Zweck hatte, einen zwischen Gläubiger und Schuldner bestehenden Streit endgültig zu erledigen.« Ohne Vorbehalt sei dann die Rückforderung nach § 1431 ausgeschlossen. Nicht modelliert (Vergleichs- und Streitbeilegungszweck).
* **§ 1431, OGH RS0033661** (`ECLI:AT:OGH0002:1989:RS0033661`, 9 Entscheidungen, zuletzt 2026): »Der Rückforderungsanspruch nach § 27 Abs 3 MRG schließt in seinem Anwendungsbereich eine Leistungskondiktion nach § 1431 ABGB aus.« **RS0020197** (`ECLI:AT:OGH0002:1958:RS0020197`, zuletzt 2026): »Was verjährt ist, kann nicht unter dem Titel einer Bereicherung gefordert werden.« **RS0020167** (`ECLI:AT:OGH0002:1955:RS0020167`, zuletzt 2026): Für Bereicherungsansprüche gelte die dreißigjährige Verjährung, wenn keine Leistung im geschäftlichen Betrieb vorliegt. Nicht modelliert (Verjährung siehe `ABGB.Verjaehrung`).
* **§ 1431, OGH RS0021337, RS0113155, RS0032078, RS0032977, RS0016322** (je gelesen): Vorausbezahlter Mietzins bei Zinsminderung (RS0021337), Honorar eines Steuerberaters (RS0113155), Zinsen aus einer ohne Rechtsgrund geleisteten Geldsumme (RS0032078), Überweisung an das Girokonto (RS0032977), Entgelt nach dem verschafften Nutzen bei Kondiktion nach § 1435 (RS0016322, siehe `ABGB.NichtschuldFolgen`). Nicht modelliert.
* **§ 1432, OGH RS0033576** (`ECLI:AT:OGH0002:1962:RS0033576`, 15 Entscheidungen, zuletzt 2025): »Wird eine Nichtschuld unter Vorbehalt bezahlt, so kann das Geleistete zurückgefordert werden.« Siehe Spannungen.
* **§ 1432, OGH RS0033693** (`ECLI:AT:OGH0002:1990:RS0033693`, 2 Entscheidungen, zuletzt 2019): »Wissen im Sinne des § 1432 ABGB ist nur sichere Kenntnis vom Nichtbestand der Schuld. Zweifel schließen die Rückforderung nicht aus, ebensowenig die Zahlung in Kenntnis der Anfechtbarkeit oder sonstiger vernichtender, aber noch nicht geltend gemachter Einreden.« Das Modell führt es als `sichereKenntnis`.
* **§ 1432, OGH RS0014887** (`ECLI:AT:OGH0002:1983:RS0014887`, 4 Entscheidungen, zuletzt 2019): »Die Beschränkungen des § 1432 ABGB gelten nicht, wenn der Empfänger die Leistung ungerechtfertigt erzwungen hat.« Das Modell führt es als `erzwungen` (nach der Lesart mit Rechtsprechung).
* **§ 1432, OGH RS0025607** (`ECLI:AT:OGH0002:1937:RS0025607`, zuletzt 2026): »Der bezahlte Verlust im verbotenen Spiel kann nicht zurückgefordert werden.« (siehe `ABGB.UnerlaubterZweck`). **RS0023759** (`ECLI:AT:OGH0002:1957:RS0023759`): »Die Rechtswirksamkeit einer selbst wegen Formmangels ursprünglich ungültigen Verbindlichkeit kann nach Erfüllung derselben nicht mehr bestritten werden.« Das ist die Formgültigkeit nach Erfüllung; das Modell führt den Mangel der Förmlichkeiten als Eingabe (`nurFormungueltig`).
* **§ 1432, OGH RS0010393, RS0011316, RS0033687** (je gelesen): Unterlassungsklage (RS0010393), formloses Schenkungsversprechen einer Liegenschaft (RS0011316), Schlichtungsklausel (RS0033687). Nicht modelliert.
* **§ 1433, OGH RS0033822** (`ECLI:AT:OGH0002:1959:RS0033822`, 3 Ob 426/58, 30. 9. 1959): Von einer nach den §§ 1421 oder 1431, 1432, 1433 rückforderbaren Leistung könne nicht die Rede sein, wenn bei ihrer Erbringung dem Empfänger nicht erkennbar war, dass für denjenigen gezahlt worden ist, der sie nunmehr zurückverlangt. Nicht modelliert (Drittzahlung).

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1431 sagt „in der Regel“; welche Ausnahmen gemeint sind, nennt der Wortlaut nicht; § 1432 und § 1433 sind die nächsten Vorschriften. Das Modell führt als Ausnahme nur die Sperren des § 1432 (`Zahlung.rueckforderung`).
* § 1431 nennt „eine Sache oder eine Handlung“; „im zweyten“ Falle gibt es „ein dem verschafften Nutzen angemessener Lohn“; der Betrag des Lohnes folgt nicht aus dem Wortlaut. Das Modell führt nur die Art der Folge (`Rueckforderung.lohnNachNutzen`), nicht die Höhe.
* § 1433 sagt, § 1432 sei auf Personen, die „nicht frei über ihr Eigentum verfügen“ können, nicht anzuwenden; der Wortlaut sagt nicht, ob dann auch ohne Irrtum zurückgefordert werden kann. Das Modell nimmt an, dass § 1431 (mit Irrtum) vorausgesetzt bleibt: § 1433 beseitigt nur die Sperre (`unfaehiger_zahler_ohne_sperre`).
* § 1432 sagt „von der er weiß, daß er sie nicht schuldig ist“; das Modell führt Wissen als sichere Kenntnis nach RS0033693, die Rechtsprechung gelesen, nicht aus dem Wortlaut abgeleitet.

### § 1431: Kondiktion ohne Irrtum unter dem Druck der Vollstreckung
**Art:** Ergänzung

**Wortlaut:** § 1431 „Wenn jemanden aus einem Irrthume, wäre es auch ein Rechtsirrthum, eine Sache oder eine Handlung geleistet worden, wozu er gegen den Leistenden kein Recht hat; so kann in der Regel im ersten Falle die Sache zurückgefordert, im zweyten aber ein dem verschafften Nutzen angemessener Lohn verlangt werden.“ (`NOR12019177`)

**Rechtsprechung:** OGH RS0033569 (zuletzt 2025): »Die Zahlung einer Nichtschuld unter dem Druck einer Vollstreckung gewährt ohne Rücksicht auf einen Irrtum des Leistenden den Kondiktionsanspruch.«

**Modell:** Der Wortlaut verlangt Irrtum; die Rechtsprechung gewährt die Rückforderung bei Vollstreckungsdruck auch ohne Irrtum. Beide Lesarten sind als `LesartKondiktion` geführt (`lesarten_gleich_ohne_druck_und_vorbehalt`, `druck_beispiel`).

### § 1432: Zahlung unter Vorbehalt trotz Wissens
**Art:** Einschränkung

**Wortlaut:** § 1432 „Doch können Zahlungen einer verjährten, oder einer solchen Schuld, welche nur aus Mangel der Förmlichkeiten ungültig ist, oder zu deren Eintreibung das Gesetz bloß das Klagerecht versagt, eben so wenig zurückgefordert werden, als wenn jemand eine Zahlung leistet, von der er weiß, daß er sie nicht schuldig ist.“ (`NOR12019178`)

**Rechtsprechung:** OGH RS0033576 (zuletzt 2025): »Wird eine Nichtschuld unter Vorbehalt bezahlt, so kann das Geleistete zurückgefordert werden.« Und OGH RS0014887 (zuletzt 2019): »Die Beschränkungen des § 1432 ABGB gelten nicht, wenn der Empfänger die Leistung ungerechtfertigt erzwungen hat.«

**Modell:** Der Wortlaut schließt die Rückforderung bei wissentlicher Zahlung aus; die Rechtsprechung lässt sie bei Zahlung unter Vorbehalt zu und hebt die Beschränkungen des § 1432 auf, wenn der Empfänger die Leistung erzwungen hat. Beide Lesarten sind als `LesartKondiktion` geführt (`vorbehalt_beispiel`, `erzwungen_beispiel`).

## Befunde

* **§ 1431: Wer eine Sache aus Irrtum ohne Rechtsverpflichtung geleistet hat, kann sie zurückfordern, wer eine Handlung geleistet hat, einen dem Nutzen angemessenen Lohn verlangen; besteht die Schuld, trifft § 1431 keine Aussage (`sache_oder_lohn`, `bestehende_schuld_nicht_erfasst`).**
* **§ 1432: Die Zahlung einer verjährten, nur formungültigen oder nicht klagbaren Schuld und die wissentliche Zahlung einer Nichtschuld sind nicht rückforderbar (`sperren_1432`); eine Person, die nicht frei über ihr Eigentum verfügen kann, ist davon ausgenommen (`unfaehiger_zahler_ohne_sperre`).**
* **Lesarten:** Ohne Druck und ohne Vorbehalt stimmen Wortlaut und Rechtsprechung überein; sonst nicht (`lesarten_gleich_ohne_druck_und_vorbehalt`, `druck_beispiel`, `vorbehalt_beispiel`, `erzwungen_beispiel`).
* **Nicht-Leerheit:** `nichtschuld_beispiele` erreicht jeden Ausgang.

**Annahmen:** (1) Alle Tatsachen sind Eingaben (Irrtum, Bestehen des Rechts, Art der Leistung, Sperrgründe, Kenntnis, Vorbehalt, Druck, Erzwingung, Fähigkeit des Zahlers); die Eingaben müssen zusammenpassen (wer sicher weiß, irrt nicht). (2) „In der Regel“ in § 1431 ist als Sperren des § 1432 abgebildet; weitere Ausnahmen (Streitbeilegung RS0033612, Vorrang des § 27 Abs 3 MRG RS0033661, Verjährung RS0020197) sind nicht modelliert. (3) Die Wirkung einer ungültigen Verbindlichkeit wegen Formmangels (§ 1432) setzt voraus, dass sie bezahlt ist. (4) „Nicht erfasst“ heißt nur: § 1431 gibt keinen Anspruch; ein Anspruch aus anderem Grund (§ 1435, Schadenersatz) ist damit nicht ausgeschlossen.

## Nicht modelliert

* § 1431: Beweislast (RS0033558), Streitbeilegung (RS0033612), MRG (RS0033661), Verjährung (RS0020197, RS0020167), Vergütungszinsen (RS0032078), die übrigen 282 nicht abgefragten Treffer, die Höhe des Lohnes, die Rückabwicklung im Einzelnen (siehe `ABGB.NichtschuldFolgen`).
* § 1432: Verbotenes Spiel (RS0025607, `ABGB.UnerlaubterZweck`), Formmangel im Einzelnen (RS0023759), Schenkungsversprechen (RS0011316), die übrigen 39 nicht abgefragten Treffer.
* § 1433: Drittzahlung ohne erkennbare Zahlung für einen anderen (RS0033822), die Rückforderung durch den gesetzlichen Vertreter bei bestehender Schuld (siehe `ABGB.ZahlungPerson`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1431–1433 ABGB, OGH RS0033558, RS0033569, RS0033612, RS0033661 | `sache_oder_lohn`, `bestehende_schuld_nicht_erfasst`, `sperren_1432`, `unfaehiger_zahler_ohne_sperre`

namespace AustrianLawLean.ABGB.Nichtschuld

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Was geleistet wurde. -/
inductive Leistungsart where
  /-- Eine Sache (§ 1431: „im ersten Falle“). -/
  | sache
  /-- Eine Handlung (§ 1431: „im zweyten“). -/
  | handlung
  deriving DecidableEq, Repr

/-- Die Lage einer Leistung ohne Recht des Empfängers. Keine Voreinstellungen. -/
structure Zahlung where
  /-- Art der Leistung. -/
  art : Leistungsart
  /-- Der Empfänger hat gegen den Leistenden ein Recht (die Schuld besteht). -/
  recht : Bool
  /-- Der Leistende hat sich geirrt (auch ein Rechtsirrtum). -/
  irrtum : Bool
  /-- Die Schuld ist verjährt (§ 1432). -/
  verjaehrt : Bool
  /-- Die Schuld ist nur aus Mangel der Förmlichkeiten ungültig (§ 1432). -/
  nurFormungueltig : Bool
  /-- Das Gesetz versagt zur Eintreibung bloß das Klagerecht (§ 1432). -/
  klagerechtVersagt : Bool
  /-- Der Leistende wusste sicher, dass er nicht schuldet (RS0033693). -/
  sichereKenntnis : Bool
  /-- Der Leistende hat unter Vorbehalt gezahlt (RS0033576). -/
  unterVorbehalt : Bool
  /-- Der Leistende hat unter dem Druck einer Vollstreckung gezahlt (RS0033569). -/
  vollstreckungsdruck : Bool
  /-- Der Empfänger hat die Leistung ungerechtfertigt erzwungen (RS0014887). -/
  erzwungen : Bool
  /-- Der Leistende ist minderjährig, nicht geschäftsfähig volljährig oder kann sonst nicht frei über sein Eigentum verfügen (§ 1433). -/
  zahlerUnfaehig : Bool
  deriving DecidableEq, Repr

/-- Wie § 1431 und § 1432 gelesen werden. -/
inductive LesartKondiktion where
  /-- Nur der Wortlaut: Irrtum ist nötig, wissentliche Zahlung und die drei Schuldmängel sperren. -/
  | wortlaut
  /-- Mit der Rechtsprechung: Vollstreckungsdruck (RS0033569) und Vorbehalt (RS0033576) geben den Anspruch auch ohne Irrtum; Vorbehalt und Druck heben die Wissens-Sperre auf; Erzwingung (RS0014887) hebt alle Beschränkungen des § 1432 auf. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Ausgang. -/
inductive Rueckforderung where
  /-- Die Sache kann zurückgefordert werden (§ 1431). -/
  | sacheZurueck
  /-- Ein dem verschafften Nutzen angemessener Lohn kann verlangt werden (§ 1431). -/
  | lohnNachNutzen
  /-- Die Rückforderung ist ausgeschlossen (§ 1432). -/
  | ausgeschlossen
  /-- § 1431 gibt keinen Anspruch (Schuld besteht oder kein Irrtum). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Greift die Sperre des § 1432 (ohne Ausnahme)? Wissentlich ist nach RS0033693 nur die sichere Kenntnis; nach der Lesart mit Rechtsprechung heben Vorbehalt und Druck die Wissens-Sperre auf. -/
def Zahlung.gesperrt (l : LesartKondiktion) (z : Zahlung) : Bool :=
  z.verjaehrt || z.nurFormungueltig || z.klagerechtVersagt ||
    (z.sichereKenntnis && !(l == .mitRechtsprechung && (z.unterVorbehalt || z.vollstreckungsdruck)))

/-- Besteht ein Rückforderungsgrund nach § 1431 (Irrtum; nach der Lesart mit Rechtsprechung auch Druck oder Vorbehalt)? -/
def Zahlung.grund (l : LesartKondiktion) (z : Zahlung) : Bool :=
  z.irrtum || (l == .mitRechtsprechung && (z.vollstreckungsdruck || z.unterVorbehalt))

/-- Werden die Beschränkungen des § 1432 nicht angewandt? Bei einer Person, die nicht frei über ihr Eigentum verfügen kann (§ 1433), immer; nach der Lesart mit Rechtsprechung auch bei Erzwingung (RS0014887). -/
def Zahlung.ohneSperre (l : LesartKondiktion) (z : Zahlung) : Bool :=
  z.zahlerUnfaehig || (l == .mitRechtsprechung && z.erzwungen)

/-- §§ 1431 bis 1433: Besteht das Recht, trifft § 1431 nichts. Sonst sperrt § 1432, außer bei Unfähigkeit oder Erzwingung; sonst gibt der Grund die Sache zurück oder den Lohn. -/
def Zahlung.rueckforderung (l : LesartKondiktion) (z : Zahlung) : Rueckforderung :=
  if z.recht then .nichtErfasst
  else if z.gesperrt l && !z.ohneSperre l then .ausgeschlossen
  else if z.grund l then (match z.art with | .sache => .sacheZurueck | .handlung => .lohnNachNutzen)
  else .nichtErfasst

/-- Beispiel: Irrtum, sonst nichts. -/
def beispielIrrtum : Zahlung :=
  { art := .sache, recht := false, irrtum := true, verjaehrt := false, nurFormungueltig := false, klagerechtVersagt := false,
    sichereKenntnis := false, unterVorbehalt := false, vollstreckungsdruck := false, erzwungen := false, zahlerUnfaehig := false }

/-- **Befund (§ 1431):** Wer aus Irrtum ohne Recht des Empfängers geleistet hat, fordert die Sache zurück, bei einer Handlung den Lohn nach dem Nutzen. -/
theorem sache_oder_lohn (l : LesartKondiktion) :
    beispielIrrtum.rueckforderung l = .sacheZurueck ∧ { beispielIrrtum with art := .handlung }.rueckforderung l = .lohnNachNutzen := by
  cases l <;> decide

/-- **Befund (§ 1431, Grenze):** Besteht das Recht des Empfängers, trifft § 1431 keine Aussage. -/
theorem bestehende_schuld_nicht_erfasst (l : LesartKondiktion) (z : Zahlung) (h : z.recht = true) : z.rueckforderung l = .nichtErfasst := by
  simp [Zahlung.rueckforderung, h]

/-- **Befund (§ 1432):** Eine verjährte, nur formungültige oder bloß nicht klagbare Schuld und die wissentlich bezahlte Nichtschuld sind nicht rückforderbar; jeder der vier Gründe genügt. -/
theorem sperren_1432 (l : LesartKondiktion) :
    { beispielIrrtum with verjaehrt := true }.rueckforderung l = .ausgeschlossen ∧
    { beispielIrrtum with nurFormungueltig := true }.rueckforderung l = .ausgeschlossen ∧
    { beispielIrrtum with klagerechtVersagt := true }.rueckforderung l = .ausgeschlossen ∧
    { beispielIrrtum with irrtum := false, sichereKenntnis := true }.rueckforderung l = .ausgeschlossen := by
  cases l <;> decide

/-- **Befund (§ 1433):** Eine Person, die nicht frei über ihr Eigentum verfügen kann, fällt nicht unter § 1432; mit Irrtum fordert sie zurück; ohne Irrtum und ohne Anlass bleibt § 1431 unerfüllt (nicht erfasst, nicht ausgeschlossen). -/
theorem unfaehiger_zahler_ohne_sperre (l : LesartKondiktion) :
    { beispielIrrtum with zahlerUnfaehig := true, verjaehrt := true }.rueckforderung l = .sacheZurueck ∧
    { beispielIrrtum with zahlerUnfaehig := true, irrtum := false, sichereKenntnis := true }.rueckforderung l = .nichtErfasst := by
  cases l <;> decide

/-- **Befund (Lesarten):** Ohne Druck, Vorbehalt und Erzwingung stimmen die Lesarten überein. -/
theorem lesarten_gleich_ohne_druck_und_vorbehalt (z : Zahlung)
    (hd : z.vollstreckungsdruck = false) (hv : z.unterVorbehalt = false) (he : z.erzwungen = false) :
    z.rueckforderung .wortlaut = z.rueckforderung .mitRechtsprechung := by
  simp [Zahlung.rueckforderung, Zahlung.gesperrt, Zahlung.grund, Zahlung.ohneSperre, hd, hv, he]

/-- **Befund (RS0033569), Beispiel:** Wer ohne Irrtum unter Vollstreckungsdruck zahlt, fordert nach dem Wortlaut nichts zurück (kein Irrtum), nach der Rechtsprechung die Sache. -/
theorem druck_beispiel :
    { beispielIrrtum with irrtum := false, vollstreckungsdruck := true }.rueckforderung .wortlaut = .nichtErfasst ∧
    { beispielIrrtum with irrtum := false, vollstreckungsdruck := true }.rueckforderung .mitRechtsprechung = .sacheZurueck := by
  decide

/-- **Befund (RS0033576), Beispiel:** Wer wissentlich unter Vorbehalt zahlt, ist nach dem Wortlaut gesperrt, nach der Rechtsprechung kann er zurückfordern. -/
theorem vorbehalt_beispiel :
    { beispielIrrtum with irrtum := false, sichereKenntnis := true, unterVorbehalt := true }.rueckforderung .wortlaut = .ausgeschlossen ∧
    { beispielIrrtum with irrtum := false, sichereKenntnis := true, unterVorbehalt := true }.rueckforderung .mitRechtsprechung = .sacheZurueck := by
  decide

/-- **Befund (RS0014887), Beispiel:** Ist die Schuld verjährt und hat der Empfänger die Leistung erzwungen, sperrt § 1432 nach dem Wortlaut, nach der Rechtsprechung nicht. -/
theorem erzwungen_beispiel :
    { beispielIrrtum with verjaehrt := true, erzwungen := true }.rueckforderung .wortlaut = .ausgeschlossen ∧
    { beispielIrrtum with verjaehrt := true, erzwungen := true }.rueckforderung .mitRechtsprechung = .sacheZurueck := by
  decide

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang kommt vor. -/
theorem nichtschuld_beispiele :
    beispielIrrtum.rueckforderung .wortlaut = .sacheZurueck ∧
    { beispielIrrtum with art := .handlung }.rueckforderung .wortlaut = .lohnNachNutzen ∧
    { beispielIrrtum with verjaehrt := true }.rueckforderung .wortlaut = .ausgeschlossen ∧
    { beispielIrrtum with recht := true }.rueckforderung .wortlaut = .nichtErfasst ∧
    { beispielIrrtum with irrtum := false }.rueckforderung .wortlaut = .nichtErfasst := by
  decide

end AustrianLawLean.ABGB.Nichtschuld
