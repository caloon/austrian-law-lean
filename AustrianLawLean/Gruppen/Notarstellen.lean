import AustrianLawLean.Gruppen.Fundstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Notarstellen-Verordnungen‘: Schema und Prüffunktionen

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Gruppe `notare` (Seite „Kleine Vorschriften“) besteht aus den
Verordnungen des Justizministeriums, die Notarstellen errichten, den Amtssitz einer Notarstelle verlegen oder eine Notarstelle auflassen
(§ 9 Notariatsordnung), und aus zwei Verordnungen von 1885 und 1887 über das Verfahren der Besetzung. Das Schema ist starr: je
Verordnung die Fundstelle, der Tag ihrer Ausgabe (Kundmachung), der Tag ihres Inkrafttretens nach dem RIS, die Ermächtigung aus dem Eingang
und eine Liste von Maßnahmen (Art, Sprengel, Amtssitz, Zahl der Stellen, Tag der Wirksamkeit). Die Instanzen stehen in
`AustrianLawLean/Gruppen/NotarstellenDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze über die
ganze Liste in `AustrianLawLean/Gruppen/NotarstellenPruefung.lean`. Diese Datei hat nur Schema, Belege und Prüffunktionen, damit die Daten
sie importieren können.

Fassung: RIS, Notariatsordnung (NO) § 9 (`NOR40015658`, geltende Fassung, im RIS abgerufen für den Stichtag 16. Dezember 2026), Bundesgesetzblattgesetz 2004 § 11
(`NOR40045914`, Stammfassung BGBl. I Nr. 100/2003). Das RIS führt § 9 NO nur in der Fassung seit 1. 6. 1999 (`NOR40015658`, bis heute unverändert); eine ältere
Fassung gibt es dort nicht, also auch keinen `historisch`-Eintrag in `stand/NO-10001677.json`. Die Grenze liegt im Mai/Juni 1999: Die 105 BGBl-Verordnungen davor (die letzte ist
BGBl. II Nr. 154/1999, in Kraft am 15. 5. 1999) stützen sich auf frühere Fassungen von § 9 NO, die das Modell nicht kennt (siehe Nicht modelliert); die 137 danach (die erste ist
BGBl. II Nr. 190/1999, in Kraft am 25. 6. 1999) auf die zitierte Fassung. Die 2 Verfahrensverordnungen von 1885 und 1887 haben keine Ermächtigung aus § 9 NO.

Zitate (Rechtsgrundlage, geltende Fassung):
* **§ 9 Abs 1 NO (Satz 1):** „Der Bundesminister für Justiz wird ermächtigt, durch Verordnung weitere Notarstellen zu errichten oder den Amtssitz von Notarstellen an einen anderen Ort zu verlegen, wenn dies zur ortsnahen Betreuung der Bevölkerung unter Bedachtnahme auf den Grundsatz der persönlichen Amtsausübung durch den Notar, insbesondere wegen einer wesentlichen Änderung der Gerichtsorganisation, der Bevölkerungszahl, der wirtschaftlichen oder der Verkehrsverhältnisse in dem in Betracht kommenden Gerichtsbezirk oder wegen einer wesentlichen Änderung des Wirkungskreises der Notare, erforderlich ist.“
* **§ 9 Abs 1 NO (Satz 2):** „Desgleichen wird der Bundesminister für Justiz ermächtigt, durch Verordnung bestehende Notarstellen aufzulassen, wenn sich die Verhältnisse entsprechend geändert haben.“
* **§ 9 Abs 2 NO:** „Vor der Vermehrung oder Verminderung der Zahl der Notarstellen und vor Verlegung des Amtssitzes an einen anderen Ort ist ein Gutachten der Notariatskammer einzuholen.“
* **§ 11 Abs 1 BGBlG 2004:** „Verlautbarungen im Bundesgesetzblatt mit verbindlichem Inhalt treten, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist, mit Ablauf des Tages der Freigabe zur Abfrage in Kraft. Jede Nummer des Bundesgesetzblattes hat diesen Tag zu enthalten.“ Für die Verordnungen von 1947 bis 1996 und 1997 bis 2003 gilt das BGBlG 2004 nicht; das Modell nimmt an, dass auch dort die Verordnung nach Ablauf des Tages der Ausgabe des Stücks in Kraft tritt, und prüft das gegen das Inkrafttretensdatum des RIS (Annahme, keine Prüfung der damaligen Rechtslage).
* **§ 11 Abs 2 BGBlG 2004:** „Im Fall des § 7 Abs. 3 treten Verlautbarungen im Bundesgesetzblatt mit verbindlichem Inhalt, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist, mit Ablauf des Tages in Kraft, an dem das Bundesgesetzblatt, das die Verlautbarung enthält, herausgegeben und versendet wird“. Ob eine der 242 Verordnungen unter § 7 Abs 3 BGBlG 2004 fällt, ist nicht geprüft (§ 7 Abs 3 ist nicht gelesen); das Modell nimmt für alle den Tag der Ausgabe des Stücks.
* **Vorgängernorm (nur gelesen, nicht zitiert und nicht in `stand/`):** Für die Jahrgänge 1985 bis 1996 steht § 4 Abs 1 des Bundesgesetzblattgesetzes 1985 (BGBl. Nr. 200/1985, im RIS Gesetzesnummer 10000816, bis 31. 12. 1996 in Kraft, danach aufgehoben durch BGBl. Nr. 660/1996) im RIS: Die rechtsverbindende Kraft beginnt, wenn nicht anderes bestimmt ist, nach Ablauf des Tages der Kundmachung, und als Tag der Kundmachung gilt der Tag, an dem das Stück herausgegeben und versendet wird (am 17. 12. 2026 im RIS gelesen). Das entspricht der Annahme. Für 1885 bis 1984 und 1997 bis 2003 wurde keine Vorgängernorm gesucht; dort bleibt es bei der Annahme.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

Siehe `AustrianLawLean/Gruppen/NotarstellenPruefung.lean`.

## Nicht modelliert

* Ob eine Errichtung, Verlegung oder Auflassung nach § 9 Abs 1 NO ‚erforderlich‘ war (unbestimmter Rechtsbegriff), und ob das Gutachten der
  Notariatskammer (§ 9 Abs 2 NO) vorlag: Beides steht in keiner Verordnung.
* Der Wortlaut von § 9 NO vor dem 1. 6. 1999: Er steht nicht im RIS; die Zitate des Kopfs gelten für die Fassung seit 1. 6. 1999, nicht für die 105 BGBl-Verordnungen davor. Für sie sagt der Satz `ermaechtigung_9` nur, dass der Eingang § 9 nennt, nicht was § 9 damals bestimmte.
* Wer die Stelle innehat (Namen der Amtsinhaber stehen in einzelnen Texten und sind nicht übernommen), die Ausschreibung und die Besetzung
  (§§ 10, 11 NO) und die Zahl der Stellen vor der ersten Verordnung der Gruppe (der Anfangsbestand ist unbekannt).
* Ob ein Sprengel ein Gerichtsbezirk ist: Die Verordnungen nennen den Sprengel eines Landesgerichts (oder Kreisgerichts bis 1993); eine Liste der
  Gerichte liegt im Projekt nicht vor, die Prüfung bleibt deshalb ohne Liste `offen`.
* Die Fassung der Verordnung: Das RIS führt zwei Verordnungen in einer geänderten Fassung (`geaendertDurch`); die Daten stammen aus dieser Fassung, nicht aus der Stammfassung (siehe `fassungUnveraendert`).
* Ob eine Verordnung auf einen Tag vor ihrem Inkrafttreten zurückwirken darf: § 9 NO sagt dazu nichts; solche Maßnahmen sind `offen`, nie ‚verletzt‘.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schema der Notarstellen-Verordnungen (§ 9 NO, § 11 BGBlG 2004) | `Verordnung`, `Massnahme`, `inkraftStimmt`, `wirksamNachInkraft`, `schritt`, `sprengelBedarf`, `schluessel`

namespace AustrianLawLean.Gruppen.Notarstellen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Wo die Verordnung kundgemacht ist: im BGBl oder (die Verfahrensverordnungen von 1885 und 1887) im Justizministerialverordnungsblatt. -/
inductive Organ where
  | bgbl (b : Bgbl)
  | jmvbl (nr jahr : Nat)
  deriving DecidableEq, Repr

/-- Die Art einer Maßnahme: Errichtung einer Notarstelle, Verlegung des Amtssitzes, Auflassung (alle drei § 9 Abs 1 NO in der Fassung seit 1. 6. 1999), oder die
Regelung des Verfahrens der Besetzung (keine Maßnahme an einer Stelle). Eine ‚Festlegung der Stellenzahl eines Sprengels‘ (so die Beschreibung der Gruppe auf der
Webseite) kommt in keiner Verordnung vor, und § 9 Abs 1 NO sieht in dieser Fassung nur Errichten, Verlegen und Auflassen vor; sie hat deshalb keinen Konstruktor. -/
inductive Art where
  | errichten
  | verlegen
  | auflassen
  | verfahren
  deriving DecidableEq, Repr

/-- Wann eine Maßnahme wirksam wird: ‚mit Wirksamkeit vom d‘ (am Tag `d`) oder ‚mit Ablauf des d‘ (nach dem Ende des Tages `d`, also am Folgetag). -/
inductive Wirkung where
  | ab (d : Datum)
  | nachAblauf (d : Datum)
  deriving DecidableEq, Repr

/-- Der erste Tag, an dem die Maßnahme gilt (`ab d`: `d`; `nachAblauf d`: der Folgetag von `d`, Kalender, kein Rechnen von Hand). -/
def Wirkung.tag : Wirkung → Datum
  | .ab d => d
  | .nachAblauf d => Datum.folgetag d

/-- Eine Maßnahme einer Verordnung. `sprengel` ist der Sprengel eines Landesgerichts (‚Kreisgericht …‘ bis 1993) wörtlich normalisiert, `ort` der
Amtssitz der neuen (errichten) oder verlegten (verlegen) Stelle nach der Maßnahme, `von` der Ort der Stelle, die verlegt oder aufgelassen wird,
`vonNr` ihre Nummer am Ort (‚Dornbirn II‘ ist `von = "Dornbirn"`, `vonNr = some 2`), `zahl` die Zahl der Stellen (bei Errichtungen das Zahlwort des Textes, bei Verlegung und Auflassung 1 aus der Einzahl des Musters ‚der Notarstelle‘; wo der Text nichts hergibt, `none`),
`ordnung` die Ordnungszahl aus dem Kurztitel (‚einer vierten Notarstelle‘) und `wirkung` den Tag der Wirksamkeit (`none`, wo der Text keinen nennt). -/
structure Massnahme where
  art : Art
  sprengel : Option String
  ort : Option String
  von : Option String
  vonNr : Option Nat
  zahl : Option Nat
  ordnung : Option Nat
  wirkung : Option Wirkung
  deriving DecidableEq, Repr

/-- Die Ermächtigung aus dem Eingang: der Paragraph der Notariatsordnung und, wo der Eingang eine nennt, die Fassung (BGBl der letzten Änderung). -/
structure Grundlage where
  paragraph : Nat
  fassung : Option Bgbl
  deriving DecidableEq, Repr

/-- Eine Instanz der Gruppe: eine Verordnung. `titel` ist der Kurztitel des RIS; `ausgabe` der Tag der Ausgabe des Stücks (Kundmachung, `none` bei
Verlautbarung im JMVBl); `inkraft` das Inkrafttretensdatum des RIS; `inkraftText` der Tag, den der Wortlaut selbst nennt (‚Diese Verordnung tritt mit …
in Kraft‘); `titelArten` und `titelOrte` die Arten und Orte, die der Kurztitel nennt; `massnahmen` die gelesenen Maßnahmen (`none`: der Wortlaut folgt
keiner bekannten Form, nicht gelesen); `geaendertDurch` die Änderung, die das RIS im Kopf (§ 0) nennt (`none`: das RIS führt keine; sonst stammen Wortlaut und Maßnahmen aus der
geänderten Fassung, nicht aus der Stammfassung). -/
structure Verordnung where
  titel : String
  organ : Organ
  gesetzesnummer : String
  nor : String
  bestimmungen : List String
  verordnet : Option Datum
  ausgabe : Option Datum
  inkraft : Datum
  inkraftText : Option Datum
  grundlage : Option Grundlage
  titelArten : Option (List Art)
  titelOrte : Option (List String)
  geaendertDurch : Option String
  massnahmen : Option (List Massnahme)
  deriving Repr

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Verordnung) (p : Verordnung → Wertung) (w : Wertung) : Nat :=
  (l.filter fun v => p v == w).length

/-! ## Kundmachung und Inkrafttreten -/

/-- § 11 Abs 1 BGBlG 2004 (und die Annahme für die älteren Jahrgänge, siehe Modulkopf): Ohne eigene Bestimmung tritt die Verordnung mit Ablauf des Tages
der Ausgabe in Kraft, also am Folgetag. Nennt der Wortlaut selbst einen Tag, gilt dieser (‚soweit darin … ausdrücklich anderes bestimmt ist‘).
`offen`, wo weder Ausgabe noch Text einen Tag liefern. -/
def inkraftStimmt (v : Verordnung) : Wertung :=
  match v.inkraftText, v.ausgabe with
  | some d, _ => ofBool (v.inkraft == d)
  | none, some a => ofBool (v.inkraft == Datum.folgetag a)
  | none, none => offen

/-- Das Inkrafttreten liegt nach der Ausgabe des Stücks (Kundmachung). `offen`, wo die Ausgabe nicht bekannt ist. -/
def inkraftNachKundmachung (v : Verordnung) : Wertung :=
  match v.ausgabe with
  | some a => ofBool (Datum.lt a v.inkraft)
  | none => offen

/-- Der Tag der Verordnung (Datum im Titel) liegt nicht nach dem Tag der Ausgabe des Stücks. `offen`, wo einer der beiden fehlt. -/
def verordnetVorAusgabe (v : Verordnung) : Wertung :=
  match v.verordnet, v.ausgabe with
  | some d, some a => ofBool (Datum.le d a)
  | _, _ => offen

/-- Die Wirksamkeit einer Maßnahme liegt nicht vor dem Inkrafttreten der Verordnung. Eine Maßnahme, die auf einen früheren Tag zurückwirkt, ist `offen`
(ob die Verordnung zurückwirken darf, sagt § 9 NO nicht), ebenso eine Maßnahme ohne Tag. -/
def massnahmeWirksamNachInkraft (v : Verordnung) (m : Massnahme) : Wertung :=
  match m.wirkung with
  | some w => if Datum.le v.inkraft w.tag then ja else offen
  | none => offen

/-- Alle gelesenen Maßnahmen wirken erst ab dem Inkrafttreten der Verordnung. Eine Verfahrensverordnung ohne Maßnahme an einer Stelle und eine
nicht gelesene Verordnung sind `offen`. -/
def wirksamNachInkraft (v : Verordnung) : Wertung :=
  match v.massnahmen with
  | none => offen
  | some ms =>
    if ms.any (·.art == Art.verfahren) then offen
    else ms.foldl (fun r m => und r (massnahmeWirksamNachInkraft v m)) ja

/-- Mindestens eine Maßnahme der Verordnung wirkt auf einen Tag vor dem Inkrafttreten zurück (Rückwirkung; nur Maßnahmen mit Tag). -/
def wirktZurueck (v : Verordnung) : Bool :=
  match v.massnahmen with
  | none => false
  | some ms => ms.any fun m => match m.wirkung with
    | some w => Datum.lt w.tag v.inkraft
    | none => false

/-! ## Ermächtigung -/

/-- Der Eingang stützt die Verordnung auf § 9 NO. In der Fassung seit 1. 6. 1999 stehen Errichtung, Verlegung und Auflassung alle in § 9 Abs 1 NO; für die Verordnungen
davor (105) ist der damalige Wortlaut im RIS nicht abrufbar, `ja` heißt dort nur: Der Eingang nennt § 9, nicht, dass § 9 damals diese Ermächtigung enthielt. `offen` für die
Verfahrensverordnungen (kein Eingang) und wo der Eingang nicht gelesen ist; `nein`, wo er einen anderen Paragraphen nennt. -/
def ermaechtigungParagraph9 (v : Verordnung) : Wertung :=
  match v.massnahmen, v.grundlage with
  | some ms, some g =>
    if ms.any (·.art == Art.verfahren) then offen else ofBool (g.paragraph == 9)
  | _, _ => offen

/-- Die im Eingang genannte Fassung der Notariatsordnung ist nicht jünger als die Verordnung (Jahr des BGBl; ein Vergleich der Nummern ginge nur im
selben Jahrgang und Teil). `offen`, wo der Eingang keine Fassung nennt oder die Verordnung nicht im BGBl steht. -/
def fassungNichtJuenger (v : Verordnung) : Wertung :=
  match v.grundlage, v.organ with
  | some ⟨_, some f⟩, .bgbl b => ofBool (f.jahr ≤ b.jahr)
  | _, _ => offen

/-- Das RIS führt keine Änderung der Verordnung (`ja`): Maßnahmen und Wortlaut stammen aus der Stammfassung. Führt es eine (`geaendertDurch`), ist das Ergebnis `offen`: Die
Daten stammen dann aus der geänderten Fassung, und ob die Stammfassung dasselbe sagte, ist nicht geprüft (BGBl. II Nr. 20/2015 hieß in der Stammfassung ‚Braunau Schärding‘). -/
def fassungUnveraendert (v : Verordnung) : Wertung :=
  match v.geaendertDurch with
  | none => ja
  | some _ => offen

/-! ## Kurztitel und Wortlaut -/

/-- Die Arten, die der Kurztitel nennt, sind genau die Arten der gelesenen Maßnahmen (als Mengen). `offen`, wo der Kurztitel keine Art nennt (Titel
‚Notarstellen im Sprengel …‘) oder die Maßnahmen nicht gelesen sind. -/
def titelArtStimmt (v : Verordnung) : Wertung :=
  match v.titelArten, v.massnahmen with
  | some ta, some ms =>
    ofBool (ta.all (fun a => ms.any (·.art == a)) && ms.all (fun m => ta.contains m.art))
  | _, _ => offen

/-- Der Ort `o` der Maßnahme wird im Kurztitel genannt: genau, oder der Kurztitel nennt die Stadt und der Wortlaut ihren Bezirk (‚Wien‘ im Kurztitel,
‚Wien-Innere Stadt‘ im Wortlaut), oder der Kurztitel nennt den Ort des Sprengels, in dem `o` liegt (‚Graz‘ im Kurztitel, Sprengel ‚Landesgericht für
Zivilrechtssachen Graz‘ im Wortlaut, Amtssitze Gratkorn und Kalsdorf bei Graz). Das letzte ist eine Lesart des Kurztitels, nicht belegt, dass der Ort
zum Sprengel gehört. -/
def ortImTitel (titelOrte : List String) (sprengel : Option String) (o : String) : Bool :=
  titelOrte.any fun t =>
    t == o || o.startsWith (t ++ "-") || (match sprengel with | some s => s.endsWith t | none => false)

/-- Alle Orte der Maßnahmen (Amtssitz der neuen oder verlegten Stelle, Ort der verlegten oder aufgelassenen Stelle) stehen im Kurztitel. `offen`, wo
der Kurztitel keine Orte liefert oder die Maßnahmen nicht gelesen sind. -/
def titelNenntOrte (v : Verordnung) : Wertung :=
  match v.titelOrte, v.massnahmen with
  | some orte, some ms =>
    ofBool (ms.all fun m =>
      (match m.ort with | some o => ortImTitel orte m.sprengel o | none => true) &&
      (match m.von with | some o => ortImTitel orte m.sprengel o | none => true))
  | _, _ => offen

/-! ## Sprengel -/

/-- Der Schlüssel des Sprengels: ‚Kreisgericht X‘ (bis 1993) ist ‚Landesgericht X‘ (RIS-Anmerkung: ‚Kreisgericht jetzt Landesgericht, vgl. Art. XI § 3,
BGBl. Nr. 91/1993‘); alles andere bleibt, wie es steht. -/
def sprengelSchluessel (s : String) : String :=
  if s.startsWith "Kreisgericht " then "Landesgericht " ++ s.drop 13 else s

/-- Der Sprengel liegt in einer Liste von Gerichtsbezirken (oder Gerichten). Ohne Liste (`none`) ist das Ergebnis `offen`: Eine Liste der Gerichte liegt im
Projekt nicht vor, und die Verordnungen nennen den Sprengel eines Landesgerichts, nicht eines Bezirksgerichts. Eine Maßnahme ohne Sprengel ist `offen`. -/
def sprengelInListe (liste : Option (List String)) (m : Massnahme) : Wertung :=
  match liste, m.sprengel with
  | some l, some s => ofBool (l.contains (sprengelSchluessel s))
  | _, _ => offen

/-- Alle Maßnahmen der Verordnung liegen in Sprengeln der Liste (`offen`, wo eine Maßnahme keinen Sprengel hat, die Liste fehlt oder die Verordnung nur
das Verfahren regelt). -/
def sprengelGeprueft (liste : Option (List String)) (v : Verordnung) : Wertung :=
  match v.massnahmen with
  | none => offen
  | some ms =>
    if ms.any (·.art == Art.verfahren) then offen
    else ms.foldl (fun r m => und r (sprengelInListe liste m)) ja

/-! ## Stellenzahl am Amtssitz -/

/-- Wie die Ordnungszahl im Kurztitel (‚Errichtung einer vierten Notarstelle in Wien-Döbling‘) gelesen wird. Das Gesetz sagt es nicht:
`ordnungIstStellenzahl` liest sie als Zahl der Notarstellen am Amtssitz nach der Errichtung, `ohne` entscheidet nichts (alle Ergebnisse, die daran hängen,
sind `offen`). Die Voreinstellung steht nirgends; wer prüft, nennt die Lesart. -/
inductive Lesart where
  | ordnungIstStellenzahl
  | ohne
  deriving DecidableEq, Repr

/-- Der Stand der Stellen an einem Amtssitz: `n` Stellen, und wenn `genau` falsch ist, ist `n` nur die Untergrenze (mindestens so viele, soweit die
Verordnungen der Liste sie bis dahin hinzugefügt haben; der Anfangsbestand vor der ersten Verordnung ist unbekannt). -/
structure Bestand where
  n : Nat
  genau : Bool
  deriving DecidableEq, Repr

/-- Der Stand je Amtssitz (Ort wörtlich). Ein Ort ohne Eintrag hat die Untergrenze 0. -/
abbrev Zustand := List (String × Bestand)

/-- Der Stand am Ort `o`. -/
def Zustand.hole (z : Zustand) (o : String) : Bestand := (z.lookup o).getD ⟨0, false⟩

/-- Den Stand am Ort `o` setzen. -/
def Zustand.setze (z : Zustand) (o : String) (b : Bestand) : Zustand := (o, b) :: z.filter (·.1 != o)

/-- Die Ergebnisse eines Schritts: Ordnungszahl fortlaufend (nur bei Errichtung), Stelle vorhanden (nur bei Verlegung und Auflassung), der neue Stand. -/
abbrev Schritt := Option Wertung × Option Wertung × Zustand

/-- Eine Maßnahme auf den Stand anwenden.
* Errichtung am Ort `o` mit Ordnungszahl `n` und Zahl `k`: Unter der Lesart `ordnungIstStellenzahl` und bei genau bekanntem Stand `b` gilt `b + k = n`
  (`ja`/`nein`); ist der Stand nicht genau bekannt, ist das Ergebnis `offen`, und der Stand danach ist genau `n`. Ohne Ordnungszahl oder ohne die Lesart
  steigt die Untergrenze um `k` (ohne `k` bleibt sie, der Stand wird unsicher).
* Verlegung und Auflassung: Es muss am Ort der Stelle (`von`) eine Stelle sein: Untergrenze mindestens 1 ist `ja`, genau 0 ist `nein`, sonst `offen`.
  Die Verlegung vermindert den Stand am alten Ort und erhöht ihn am neuen Ort. -/
def schritt (lesart : Lesart) (z : Zustand) (m : Massnahme) : Schritt :=
  match m.art with
  | .errichten =>
    match m.ort with
    | none => (some offen, none, z)
    | some o =>
      let b := z.hole o
      let ordnungW : Wertung :=
        match lesart, m.ordnung, m.zahl with
        | .ordnungIstStellenzahl, some n, some k => if b.genau then ofBool (b.n + k == n) else offen
        | _, _, _ => offen
      let neu : Bestand :=
        match lesart, m.ordnung with
        | .ordnungIstStellenzahl, some n => ⟨n, true⟩
        | _, _ => match m.zahl with | some k => ⟨b.n + k, b.genau⟩ | none => ⟨b.n, false⟩
      (some ordnungW, none, z.setze o neu)
  | .verlegen | .auflassen =>
    let vorhanden : Wertung :=
      match m.von with
      | none => offen
      | some v => let b := z.hole v; if 1 ≤ b.n then ja else if b.genau then nein else offen
    let z1 := match m.von with
      | some v => let b := z.hole v; z.setze v ⟨b.n - 1, b.genau⟩
      | none => z
    let z2 := match m.art, m.ort with
      | .verlegen, some o => let c := z1.hole o; z1.setze o ⟨c.n + 1, c.genau⟩
      | _, _ => z1
    (none, some vorhanden, z2)
  | .verfahren => (none, none, z)

/-- Zwei optionale Wertungen verbinden (`none` ist neutral, sonst `und`). -/
def verbinde : Option Wertung → Option Wertung → Option Wertung
  | none, y => y
  | x, none => x
  | some a, some b => some (und a b)

/-- Die Ergebnisse je Verordnung in der Reihenfolge der Liste (Inkrafttreten, Gesetzesnummer), mit dem Stand je Amtssitz fortgeschrieben:
(Ordnungszahl fortlaufend, Stelle vorhanden), jeweils `none`, wo die Verordnung keine solche Maßnahme enthält. Eine nicht gelesene Verordnung (`massnahmen = none`) ist in beiden
Ergebnissen `offen` und macht den Stand aller Amtssitze unbekannt (leerer Zustand): Was sie ändert, ist nicht bekannt, spätere Ergebnisse dürfen sich nicht auf den Stand davor
stützen. -/
def lauf (lesart : Lesart) : Zustand → List Verordnung → List (Option Wertung × Option Wertung)
  | _, [] => []
  | z, v :: rest =>
    match v.massnahmen with
    | none => (some offen, some offen) :: lauf lesart [] rest
    | some ms =>
      let (o, s, z') := ms.foldl
        (fun (acc : Option Wertung × Option Wertung × Zustand) m =>
          let (o1, s1, z1) := schritt lesart acc.2.2 m
          (verbinde acc.1 o1, verbinde acc.2.1 s1, z1))
        (none, none, z)
      (o, s) :: lauf lesart z' rest

/-- Wie oft das Ergebnis `w` in einer Liste von Ergebnissen vorkommt. -/
def anzahl (ws : List (Option Wertung)) (w : Wertung) : Nat := (ws.filter (· == some w)).length

/-- Die Ergebnisse ‚Ordnungszahl fortlaufend‘ je Verordnung. -/
def ordnungErgebnisse (lesart : Lesart) (l : List Verordnung) : List (Option Wertung) := (lauf lesart [] l).map (·.1)

/-- Die Ergebnisse ‚Stelle vorhanden‘ je Verordnung. -/
def stelleErgebnisse (lesart : Lesart) (l : List Verordnung) : List (Option Wertung) := (lauf lesart [] l).map (·.2)

/-! ## Stellenzahl je Sprengel -/

/-- Die Änderung der Stellenzahl im Sprengel durch eine Maßnahme, als Paar (günstigster Fall, ungünstigster Fall): Errichtung `+k`, Auflassung `-k`. Bei der Verlegung
nennt die Verordnung einen Sprengel, die Stelle am alten Ort liegt darin (Annahme), der neue Ort aber kann im Sprengel liegen (`0`) oder außerhalb (`-1`): Eine Liste der Orte je
Sprengel gibt es nicht, im Text steht es nicht (BGBl. Nr. 81/1959 verlegt im Sprengel Wien eine Stelle von Wien-Innere Stadt nach Mödling, also aus dem Sprengel hinaus). Der
Fall, dass eine Stelle von außen in den Sprengel verlegt wird, ist ausgeschlossen (Annahme). `none`, wo die Zahl `k` fehlt. -/
def sprengelDelta (m : Massnahme) : Option (Int × Int) :=
  match m.art, m.zahl with
  | .errichten, some k => some ((k : Int), (k : Int))
  | .auflassen, some k => some (-(k : Int), -(k : Int))
  | .verlegen, _ => some (0, -1)
  | .verfahren, _ => some (0, 0)
  | _, none => none

/-- Der Lauf je Sprengel: laufende Summe und kleinste Summe (`mind`, nie über 0) im günstigsten Fall (Verlegungen bleiben im Sprengel), dasselbe im ungünstigsten Fall
(`summeAus`, `mindAus`: jede Verlegung verlässt den Sprengel), und ob jede Maßnahme ihre Zahl hatte. Es gilt `mindAus ≤ mind ≤ 0`. -/
structure SprengelLauf where
  summe : Int
  mind : Int
  summeAus : Int
  mindAus : Int
  vollstaendig : Bool
  deriving DecidableEq, Repr

/-- Der Stand je Sprengel (Schlüssel `sprengelSchluessel`). -/
abbrev SprengelZustand := List (String × SprengelLauf)

/-- Eine Maßnahme in den Sprengel-Zustand einrechnen. Maßnahmen ohne Sprengel zählen nirgends. -/
def sprengelSchritt (z : SprengelZustand) (m : Massnahme) : SprengelZustand :=
  match m.sprengel with
  | none => z
  | some s =>
    let k := sprengelSchluessel s
    let alt := (z.lookup k).getD ⟨0, 0, 0, 0, true⟩
    let neu : SprengelLauf :=
      match sprengelDelta m with
      | some d => ⟨alt.summe + d.1, min alt.mind (alt.summe + d.1), alt.summeAus + d.2, min alt.mindAus (alt.summeAus + d.2), alt.vollstaendig⟩
      | none => ⟨alt.summe, alt.mind, alt.summeAus, alt.mindAus, false⟩
    (k, neu) :: z.filter (·.1 != k)

/-- Der Zustand je Sprengel nach allen Verordnungen der Liste. Ist eine Verordnung nicht gelesen (`massnahmen = none`), ist ihr Sprengel unbekannt: Dann ist keiner der
Sprengel vollständig. -/
def sprengelZustand (l : List Verordnung) : SprengelZustand :=
  let z := l.foldl (fun z v => (v.massnahmen.getD []).foldl sprengelSchritt z) []
  if l.any (·.massnahmen.isNone) then z.map fun e => (e.1, { e.2 with vollstaendig := false }) else z

/-- Die Stellenzahl im Sprengel wird nie negativ: `ja`, wo schon der Anfangsbestand 0 reicht, auch wenn jede Verlegung den Sprengel verlässt (ungünstigster Fall); sonst bei
bekanntem Anfangsbestand `anfang` `ja`, wo er im ungünstigsten Fall reicht, `nein`, wo er schon im günstigsten Fall nicht reicht, sonst `offen`; `offen` auch bei unbekanntem
Anfangsbestand und wo eine Zahl fehlt. -/
def sprengelNieNegativ (anfang : String → Option Nat) (e : String × SprengelLauf) : Wertung :=
  if !e.2.vollstaendig then offen
  else if 0 ≤ e.2.mindAus then ja
  else match anfang e.1 with
    | some a => if 0 ≤ (a : Int) + e.2.mindAus then ja else if (a : Int) + e.2.mind < 0 then nein else offen
    | none => offen

/-- Die Ergebnisse `sprengelNieNegativ` für alle Sprengel der Liste. -/
def sprengelErgebnisse (anfang : String → Option Nat) (l : List Verordnung) : List Wertung :=
  (sprengelZustand l).map (sprengelNieNegativ anfang)

/-- Wie oft das Ergebnis `w` in einer Liste von Wertungen vorkommt. -/
def anzahlW (ws : List Wertung) (w : Wertung) : Nat := (ws.filter (· == w)).length

/-- Die Sprengel, deren Stellenzahl einen Anfangsbestand voraussetzt, mit dem nötigen Anfangsbestand als Paar (mindestens, höchstens nötig): ‚mindestens‘ im günstigsten Fall
(jede Verlegung bleibt im Sprengel), ‚höchstens‘ im ungünstigsten (jede verlässt ihn). Ein Sprengel steht darin, wenn schon der ungünstigste Fall einen Anfangsbestand verlangt. -/
def sprengelBedarf (l : List Verordnung) : List (String × Nat × Nat) :=
  (sprengelZustand l).filterMap fun e => if e.2.mindAus < 0 then some (e.1, (-e.2.mind).toNat, (-e.2.mindAus).toNat) else none

/-! ## Doppelte -/

/-- Der Schlüssel einer Maßnahme: erster Tag, an dem sie gilt (`Wirkung.tag`: ‚mit Wirksamkeit vom 1. Jänner‘ und ‚mit Ablauf des 31. Dezember‘ sind derselbe Tag), Art, Sprengel,
Amtssitz und alter Ort (ohne Ordnungszahl). Der Tag steht vorn, weil der Vergleich dann fast immer schon an der Zahl scheitert, nicht erst an den Zeichenketten (die Prüfung
im Kernel ist sonst langsam). -/
def schluessel (m : Massnahme) : Option Datum × Art × Option String × Option String × Option String :=
  (m.wirkung.map Wirkung.tag, m.art, m.sprengel.map sprengelSchluessel, m.ort, m.von)

/-- Der Schlüssel samt Ordnungszahl und Nummer der alten Stelle (auch vorn: Zahlen vor Zeichenketten). -/
def schluesselGenau (m : Massnahme) :
    (Option Datum × Option Nat × Option Nat) × Art × Option String × Option String × Option String :=
  ((m.wirkung.map Wirkung.tag, m.ordnung, m.vonNr), m.art, m.sprengel.map sprengelSchluessel, m.ort, m.von)

/-- Der Schlüssel einer Verordnung: Inkrafttreten und Gesetzesnummer (Eine Gesetzesnummer gehört zu genau einer Verordnung und diese hat genau ein Inkrafttreten:
Zwei Verordnungen mit gleicher Gesetzesnummer hätten also auch gleiches Inkrafttreten, die Prüfung auf Doppelte des Paares findet sie). -/
def verordnungSchluessel (v : Verordnung) : Datum × String := (v.inkraft, v.gesetzesnummer)

/-- Der Schlüssel mit Dokumentnummer des Kopfs (NOR). -/
def norSchluessel (v : Verordnung) : Datum × String := (v.inkraft, v.nor)

/-- Die Maßnahmen aller Verordnungen, einzeln (Verfahrensverordnungen haben keine Maßnahme an einer Stelle). -/
def alleMassnahmen (l : List Verordnung) : List Massnahme :=
  (l.flatMap fun v => v.massnahmen.getD []).filter (·.art != Art.verfahren)

/-- Die Schlüssel, die in der Liste mehr als einmal vorkommen (jeder einmal), im Vergleich jedes Paars. Auf der ganzen Liste im Kernel zu langsam (Zeichenketten);
dafür dient `mehrfach`, das erst nach einer Zahl ordnet. -/
def mehrfachQuadrat {α : Type} [BEq α] (l : List α) : List α :=
  l.eraseDups.filter fun k => (l.filter (· == k)).length > 1

/-- In eine nach der Zahl geordnete Liste einfügen (stabil, die Zahl entscheidet allein). -/
def einfuegen {α : Type} (x : Nat × α) : List (Nat × α) → List (Nat × α)
  | [] => [x]
  | y :: ys => if x.1 ≤ y.1 then x :: y :: ys else y :: einfuegen x ys

/-- Nach der Zahl ordnen (Einfügen, die Zahlen vergleichen sich im Kernel billig). -/
def ordneNachZahl {α : Type} : List (Nat × α) → List (Nat × α)
  | [] => []
  | x :: xs => einfuegen x (ordneNachZahl xs)

/-- Die Schlüssel, die in der Liste mehr als einmal vorkommen (jeder einmal): `zahl` ordnet die Schlüssel (gleiche Schlüssel haben dieselbe Zahl), danach werden
nur die Schlüssel mit gleicher Zahl miteinander verglichen. Dasselbe Ergebnis wie `mehrfachQuadrat` bis auf die Reihenfolge, aber ohne den Vergleich jedes Paars von
Zeichenketten. -/
def mehrfach {α : Type} [BEq α] (zahl : α → Nat) (l : List α) : List α :=
  ((ordneNachZahl (l.map fun a => (zahl a, a))).splitBy (fun x y => x.1 == y.1)).flatMap fun g => mehrfachQuadrat (g.map (·.2))

/-- Die Liste hat keine Doppelten (Schlüssel wie bei `mehrfach`). -/
def ohneDoppelte {α : Type} [BEq α] (zahl : α → Nat) (l : List α) : Bool := (mehrfach zahl l).isEmpty

/-- Das Datum als Zahl (aufsteigend mit dem Datum). -/
def datumNr (d : Datum) : Nat := d.jahr * 10000 + d.monat * 100 + d.tag

/-- Der Tag der Wirksamkeit als Zahl: `none` ist 0, sonst das Datum. -/
def notarTagNr : Option Datum → Nat
  | none => 0
  | some d => datumNr d + 1

/-- Die Zahl zum Schlüssel einer Maßnahme (`schluessel`). -/
def schluesselNr (k : Option Datum × Art × Option String × Option String × Option String) : Nat := notarTagNr k.1

/-- Die Zahl zum genauen Schlüssel einer Maßnahme (`schluesselGenau`). -/
def schluesselGenauNr (k : (Option Datum × Option Nat × Option Nat) × Art × Option String × Option String × Option String) : Nat := notarTagNr k.1.1

/-- Die Zahl zum Schlüssel einer Verordnung (`verordnungSchluessel`, `norSchluessel`): das Inkrafttreten. -/
def verordnungNr (k : Datum × String) : Nat := datumNr k.1

/-- Die Zahl zur Fundstelle einer Verordnung: die laufende Nummer im Stück. -/
def organNr : Organ → Nat
  | .bgbl b => b.nr
  | .jmvbl nr _ => nr

end AustrianLawLean.Gruppen.Notarstellen
