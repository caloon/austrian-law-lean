import AustrianLawLean.Gruppen.Fundstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Ausgabe von Scheidemünzen‘: Schema, Rechtsstände und Prüffunktionen

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Gruppe `scheidemuenzen` (Seite „Kleine Vorschriften“) besteht aus 95
Verordnungen des Bundesministers für Finanzen von 1948 bis 1988, mit denen Scheidemünzen zu einem bestimmten Nennwert ausgegeben
wurden. Das RIS führt sie als „Bundesgesetz“, weil § 20 Abs 1 des Scheidemünzengesetzes 1988 sie dazu erklärt (siehe unten); sie sind
ihrer Art nach Verordnungen auf Grund der älteren Scheidemünzengesetze. Die Instanzen stehen in
`AustrianLawLean/Gruppen/ScheidemuenzenDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze über die
ganze Liste in `AustrianLawLean/Gruppen/ScheidemuenzenPruefung.lean`. Diese Datei hat nur Schema, Rechtsstände und Prüffunktionen,
damit die Daten sie importieren können.

Fassung: RIS, geltende Fassung am 16. Dezember 2026 für das Scheidemünzengesetz 1988 (Gesetzesnummer 10004576): § 8 (`NOR40062809`),
§ 10 (`NOR40180182`), § 19 (`NOR40180184`), § 20 (`NOR12050039`). Die älteren Rechtsgrundlagen (Scheidemünzengesetz 1946, 1953 und 1963,
Silbermünzengesetz 1955, deren Novellen) stehen nicht im konsolidierten RIS-Bestand; ihr Wortlaut ist im Bundesgesetzblatt authentisch
(RIS, BGBl alt) nachgelesen: Fundstelle und Ausgabetag stehen in `belege` (`AustrianLawLean/Gruppen/ScheidemuenzenDaten.lean`), jeder
Auszug dort ist vom Erzeuger gegen den Text des Stücks geprüft.

Zitate (Rechtsgrundlage der Gruppe):
* **§ 20 Abs 1 Scheidemünzengesetz 1988** (Satz 1 und 2): „erlassenen Verordnungen gelten als Bundesgesetze. Diese Bundesgesetze treten jeweils nach Maßgabe einer Einziehung der entsprechenden Scheidemünzen gemäß § 10 außer Kraft.“
* **§ 19 Abs 1 Scheidemünzengesetz 1988:** „Dieses Bundesgesetz tritt mit 1. Jänner 1989 in Kraft.“
* **§ 8 Abs 1 Z 3 Scheidemünzengesetz 1988:** „Schilling- und Groschen-Münzen“ sind Scheidemünzen im Sinne des Gesetzes.
* **§ 8 Abs 2 Scheidemünzengesetz 1988:** „bis zu ihrer Außerkurssetzung gemäß § 10 Abs. 3 gesetzliche Zahlungsmittel.“
* **§ 10 Abs 3 Scheidemünzengesetz 1988** (Satz 1): „Mit Ablauf der Einlieferungsfrist gemäß Abs. 2 endet die gesetzliche Zahlungsmitteleigenschaft der eingezogenen Scheidemünzen.“

Rechtsgrundlagen der Zeit (BGBl authentisch, Auszüge wörtlich in `belege`): ‚Scheidemünzengesetz‘ BGBl. Nr. 146/1946 § 1 Abs 1 (Scheidemünzen aus
unedlen Metallen) und § 2 (Nennwerte 1, 2, 5, 10 und 50 Groschen, 1, 2 und 5 Schilling), Einfügung der 20 Groschen durch BGBl. Nr. 115/1950,
‚Scheidemünzengesetz 1953‘ BGBl. Nr. 64/1953 § 1 Abs 2, ‚Silbermünzengesetz‘ BGBl. Nr. 63/1955 § 1 Abs 1 und 2 (Silber zu 10, 20, 25 und 50 Schilling),
dessen Änderung BGBl. Nr. 132/1960 (auch 5 Schilling), ‚Scheidemünzengesetz 1963‘ BGBl. Nr. 178/1963 § 1 Abs 1 und seine Änderungen BGBl. Nr. 115/1973,
773/1974 und 118/1980 (Nennwerte, siehe `rechtsstaende`). Annahmepflicht: ‚Scheidemünzengesetz 1963‘ § 3 Abs 1 und 4.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

Siehe `AustrianLawLean/Gruppen/ScheidemuenzenPruefung.lean`.

## Nicht modelliert

* Der Umlaufhöchstbetrag je Kopf der Bevölkerung (40 S bis 750 S, in den Novellen ändernd), die Auflage einzelner Ausgaben und die
  Ausgabemenge: Keine der 95 Verordnungen nennt eine Stückzahl oder einen Höchstbetrag; die Felder fehlen im Schema.
* Das Aussehen der Münzen (Abbildung): Das Schema hält nur fest, in welchem Dokument des RIS ein Bild liegt (`Muenze.abbildung`).
* Das Inkrafttreten der Novellen der Scheidemünzengesetze: angenommen wird der Folgetag der Ausgabe des BGBl (Art. 49 B-VG), soweit die
  Novelle nichts anderes bestimmt; das ist nicht für jede Novelle am Text geprüft.
* Die Einziehung der Münzen und das Erlöschen der einzelnen Verordnungen nach § 20 Abs 1 Satz 2 des Scheidemünzengesetzes 1988; auch die
  Einziehung älterer Silbermünzen zu 5 und 10 Schilling, die zwei Verordnungen (BGBl. Nr. 439/1968, 174/1974) neben der Ausgabe anordnen.
* Gold- und Goldgedenkmünzen (Bundesgoldmünzengesetz 1976, nicht Teil der Gruppe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schema der Scheidemünzen-Verordnungen mit Rechtsständen der Nennwerte und Annahmegrenzen (Scheidemünzengesetze 1946 bis 1963, Silbermünzengesetz 1955, Scheidemünzengesetz 1988 §§ 8, 10, 19, 20) | `Muenze`, `rechtsstaende`, `nennwertZulaessig`, `ermaechtigungPasst`, `annahmeStimmt`, `feingewichtStimmt`

namespace AustrianLawLean.Gruppen.Scheidemuenzen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Schema -/

/-- Ein Metall im Münzwerkstoff, soweit eine Verordnung es nennt. -/
inductive Metall where
  | silber
  | kupfer
  | nickel
  | aluminium
  | zink
  | magnesium
  deriving DecidableEq, Repr

/-- Der Anteil eines Metalls an der Legierung in Tausendteilen (‚Legierung von 640 Tausendteilen Silber und 360 Tausendteilen Kupfer‘,
‚75 v. H. Kupfer‘ als 750). -/
structure Anteil where
  metall : Metall
  promille : Nat
  deriving DecidableEq, Repr

/-- Eine Annahmegrenze: ohne Begrenzung oder bis zu einem Gesamtbetrag in Schilling. -/
inductive Grenze where
  | unbegrenzt
  | bis (schilling : Nat)
  deriving DecidableEq, Repr

/-- Die Ermächtigung, die die Verordnung im Eingang nennt: das Gesetz (`stamm`), seine Paragraphen und die Fassungen („in der Fassung
des Bundesgesetzes BGBl. Nr. …“). Die Jahreszahl steht, wo der Eingang sie weglässt, nach dem Datum des Gesetzes im Eingang. -/
structure Ermaechtigung where
  stamm : Bgbl
  paragraphen : List Nat
  fassungen : List Bgbl
  deriving DecidableEq, Repr

/-- Ein Stück des alten Bundesgesetzblatts, aus dem eine Rechtsgrundlage nachgelesen ist: Fundstelle, Tag der Ausgabe und wörtliche
Auszüge (Teilstücke der Textebene, durch „[…]“ getrennt). -/
structure Beleg where
  bgbl : Bgbl
  ausgabe : Datum
  auszug : String
  deriving DecidableEq, Repr

/-- Eine Instanz der Gruppe: eine Verordnung über die Ausgabe von Scheidemünzen. Alle Zahlen stehen in der kleinsten Einheit
(Nennwert in Groschen, Gewicht in Milligramm, Durchmesser in Zehntelmillimetern). Ein `none` heißt immer ‚der Text sagt es nicht
(oder nicht so, dass der Erzeuger es sicher liest)‘, nie ‚nein‘. `annahme` nennt die Grenzen für die Kassen der Gebietskörperschaften und im
Privatverkehr; `ausgabeBgbl` ist der Tag der Ausgabe des Stücks, `verordnet` der Tag der Verordnung laut Titel, `ausgabeAb` der Tag, ab dem die
Münzen ausgegeben werden, und `abbildung` die Dokumentnummer des RIS-Dokuments, das das Bild der Münze trägt. -/
structure Muenze where
  gesetzesnummer : String
  nor : String
  bgbl : Bgbl
  ausgabeBgbl : Option Datum
  verordnet : Option Datum
  nennwert : Nat
  nennwertTitel : Option Nat
  bezeichnung : Option String
  anlass : Option String
  ausgabeAb : Option Datum
  metalle : Option (List Metall)
  anteile : Option (List Anteil)
  gewichtMg : Option Nat
  feingewichtMg : Option Nat
  durchmesserZehntelMm : Option Nat
  annahme : Option (Grenze × Grenze)
  ermaechtigung : Option Ermaechtigung
  inkraftRis : Datum
  abbildung : Option String
  deriving Repr

/-! ## Rechtsstände: welche Nennwerte und welches Gesetz galten wann -/

/-- Der Rechtsstand ab einem Tag: das ändernde Gesetz (`quelle`), der erste Tag der Geltung (`ab`, angenommen der Folgetag der Ausgabe des
Stücks), die zulässigen Nennwerte in Groschen für Münzen aus unedlen Metallen und aus Silber sowie das Gesetz, auf das sich eine Verordnung
für Münzen aus unedlen Metallen (`stammUnedel`) und aus Silber (`stammSilber`) stützt. -/
structure Rechtsstand where
  quelle : Bgbl
  ab : Datum
  unedel : List Nat
  silber : List Nat
  stammUnedel : Bgbl
  stammSilber : Option Bgbl
  deriving Repr

/-- Nennwerte aus unedlen Metallen: 1, 2, 5, 10, 50 Groschen und 1, 2, 5 Schilling (Scheidemünzengesetz 1946 § 2). -/
def unedel1946 : List Nat := [1, 2, 5, 10, 50, 100, 200, 500]

/-- Dazu 20 Groschen (BGBl. Nr. 115/1950; Scheidemünzengesetz 1953 § 1 Abs 2; Scheidemünzengesetz 1963 § 1 Abs 1 lit a). -/
def unedel1950 : List Nat := [1, 2, 5, 10, 20, 50, 100, 200, 500]

/-- Dazu 10 Schilling (BGBl. Nr. 115/1973). -/
def unedel1973 : List Nat := unedel1950 ++ [1000]

/-- Dazu 20 Schilling (BGBl. Nr. 773/1974; BGBl. Nr. 118/1980 hält die Reihe). -/
def unedel1974 : List Nat := unedel1973 ++ [2000]

/-- Das Scheidemünzengesetz BGBl. Nr. 146/1946. -/
def smg1946 : Bgbl := ⟨BglTeil.alt, 146, 1946⟩

/-- Das Scheidemünzengesetz 1953, BGBl. Nr. 64/1953. -/
def smg1953 : Bgbl := ⟨BglTeil.alt, 64, 1953⟩

/-- Das Silbermünzengesetz, BGBl. Nr. 63/1955. -/
def silber1955 : Bgbl := ⟨BglTeil.alt, 63, 1955⟩

/-- Das Scheidemünzengesetz 1963, BGBl. Nr. 178/1963. -/
def smg1963 : Bgbl := ⟨BglTeil.alt, 178, 1963⟩

/-- Die Rechtsstände der Nennwertreihen, nach `ab` aufsteigend. Quelle der Zahlen: die Auszüge in `belege`. Die Novellen, die nur den
Umlaufhöchstbetrag ändern (BGBl. Nr. 109/1958, 53/1959, 154/1967, 276/1969, 331/1970, 264/1988), ändern die Reihen nicht und stehen
hier nicht. -/
def rechtsstaende : List Rechtsstand :=
  [ ⟨⟨BglTeil.alt, 146, 1946⟩, ⟨1946, 9, 11⟩, unedel1946, [], smg1946, none⟩,
    ⟨⟨BglTeil.alt, 115, 1950⟩, ⟨1950, 6, 25⟩, unedel1950, [], smg1946, none⟩,
    ⟨⟨BglTeil.alt, 64, 1953⟩, ⟨1953, 6, 27⟩, unedel1950, [], smg1953, none⟩,
    ⟨⟨BglTeil.alt, 63, 1955⟩, ⟨1955, 4, 30⟩, unedel1950, [1000, 2000, 2500, 5000], smg1953, some silber1955⟩,
    ⟨⟨BglTeil.alt, 132, 1960⟩, ⟨1960, 7, 13⟩, unedel1950, [500, 1000, 2000, 2500, 5000], smg1953, some silber1955⟩,
    ⟨⟨BglTeil.alt, 178, 1963⟩, ⟨1963, 7, 27⟩, unedel1950, [500, 1000, 2000, 2500, 5000], smg1963, some smg1963⟩,
    ⟨⟨BglTeil.alt, 115, 1973⟩, ⟨1973, 3, 7⟩, unedel1973, [500, 1000, 2000, 2500, 5000], smg1963, some smg1963⟩,
    ⟨⟨BglTeil.alt, 773, 1974⟩, ⟨1974, 12, 21⟩, unedel1974, [500, 1000, 2000, 2500, 5000, 10000], smg1963, some smg1963⟩,
    ⟨⟨BglTeil.alt, 118, 1980⟩, ⟨1980, 3, 26⟩, unedel1974, [2500, 5000, 10000, 50000], smg1963, some smg1963⟩ ]

/-- Das Ende der Geltung der Scheidemünzengesetze für neue Verordnungen: das Scheidemünzengesetz 1988 tritt mit 1. Jänner 1989 in Kraft
(§ 19 Abs 1), das von 1963 und seine Novellen treten damit außer Kraft (§ 19 Abs 3 Z 1). -/
def ende : Datum := ⟨1988, 12, 31⟩

/-- Der Rechtsstand an einem Tag: der letzte, der an dem Tag schon gilt; `none` vor dem Scheidemünzengesetz 1946 und nach dem
Scheidemünzengesetz 1963 (31. Dezember 1988). -/
def rechtsstandAm (d : Datum) : Option Rechtsstand :=
  if Datum.le d ende then (rechtsstaende.filter fun r => Datum.le r.ab d).getLast? else none

/-- Der Werkstoff nach der Aufzählung des Gesetzes: Silber, ein unedles Metall der Aufzählung des Scheidemünzengesetzes 1946 und 1953
(‚Nickel, Kupfer, Aluminium, Zink oder Legierungen solcher Metalle‘) oder ein unedles Metall außerhalb der Aufzählung (Magnesium). -/
inductive Werkstoff where
  | silber
  | unedelAufgezaehlt
  | unedelSonst
  deriving DecidableEq, Repr

/-- Der Werkstoff der Münze; `none`, wo die Verordnung den Werkstoff nicht sicher lesbar nennt. Eine Münze, die Silber enthält, gilt als
Silbermünze. -/
def werkstoff (m : Muenze) : Option Werkstoff :=
  match m.metalle with
  | none => none
  | some ms =>
    if ms.contains Metall.silber then some Werkstoff.silber
    else if ms.contains Metall.magnesium then some Werkstoff.unedelSonst
    else some Werkstoff.unedelAufgezaehlt

/-! ## Prüffunktionen (dreiwertig) -/

/-- Der Nennwert gehört zur Reihe der zulässigen Nennwerte, die am Tag der Verordnung für den Werkstoff galt. `nein`, wo er nicht dazugehört
(auch: Silbermünzen vor dem Silbermünzengesetz 1955); `offen`, wo Tag der Verordnung oder Werkstoff fehlen. -/
def nennwertZulaessig (m : Muenze) : Wertung :=
  match m.verordnet, werkstoff m with
  | some d, some w =>
    match rechtsstandAm d with
    | none => offen
    | some r =>
      match w with
      | Werkstoff.silber => ofBool (r.silber.contains m.nennwert)
      | _ => ofBool (r.unedel.contains m.nennwert)
  | _, _ => offen

/-- Der Werkstoff ist für das Gesetz der Zeit zulässig. Für Silbermünzen bestimmt die Verordnung die Zusammensetzung (Silbermünzengesetz
1955 § 1 Abs 3, Scheidemünzengesetz 1963 § 1 Abs 2); für unedle Metalle nennen die Gesetze 1946 und 1953 ‚Nickel, Kupfer, Aluminium, Zink
oder Legierungen solcher Metalle‘, das Gesetz 1963 nur ‚unedle Metalle‘. Magnesium steht nicht in der Aufzählung; ob die Aufzählung
abschließend ist, sagt der Text nicht: `offen` für Verordnungen vor dem Scheidemünzengesetz 1963, danach `ja`. -/
def werkstoffZulaessig (m : Muenze) : Wertung :=
  match m.verordnet, werkstoff m with
  | some d, some Werkstoff.unedelSonst => if Datum.le ⟨1963, 7, 27⟩ d then ja else offen
  | some _, some _ => ja
  | _, _ => offen

/-- Die Ermächtigung im Eingang nennt das Gesetz, das am Tag der Verordnung für den Werkstoff galt (Silbermünzen: Silbermünzengesetz bis
zum Scheidemünzengesetz 1963, unedle Metalle: Scheidemünzengesetz 1946, 1953, 1963). `nein` bei einem anderen Gesetz, `offen`, wo der Eingang,
der Tag oder der Werkstoff fehlen oder kein Gesetz galt. -/
def ermaechtigungPasst (m : Muenze) : Wertung :=
  match m.verordnet, werkstoff m, m.ermaechtigung with
  | some d, some w, some e =>
    match rechtsstandAm d with
    | none => offen
    | some r =>
      match w with
      | Werkstoff.silber =>
        match r.stammSilber with
        | none => nein
        | some s => ofBool (e.stamm == s)
      | _ => ofBool (e.stamm == r.stammUnedel)
  | _, _, _ => offen

/-- Der Tag, an dem eine Rechtsvorschrift in Kraft trat: der Folgetag der Ausgabe ihres Stücks, soweit `belege` das Stück enthält. -/
def inKraftAb (belege : List Beleg) (b : Bgbl) : Option Datum :=
  (belege.find? fun x => x.bgbl == b).map fun x => Datum.folgetag x.ausgabe

/-- Jede im Eingang genannte Fassung war am Tag der Verordnung schon in Kraft (eine Verordnung kann keine Novelle zitieren, die noch
nicht gilt). `offen`, wo der Tag der Verordnung fehlt oder ein Stück nicht in `belege` steht; ohne genannte Fassung `ja`. -/
def fassungenInKraft (belege : List Beleg) (m : Muenze) : Wertung :=
  match m.verordnet, m.ermaechtigung with
  | some d, some e =>
    e.fassungen.foldl
      (fun w b => und w (match inKraftAb belege b with
        | some ab => ofBool (Datum.le ab d)
        | none => offen)) ja
  | _, _ => offen

/-- Der Tag, ab dem die Münzen ausgegeben werden, liegt nach der Ausgabe des BGBl, und die Verordnung ist nicht nach der Ausgabe des Stücks
datiert. `offen`, wo ein Tag fehlt. -/
def zeitfolge (m : Muenze) : Wertung :=
  match m.verordnet, m.ausgabeBgbl, m.ausgabeAb with
  | some v, some a, some ab => ofBool (Datum.le v a && Datum.lt a ab)
  | _, _, _ => offen

/-- Der Nennwert im Kurztitel stimmt mit dem im Titel der Verordnung überein. -/
def nennwertTitelStimmt (m : Muenze) : Wertung :=
  match m.nennwertTitel with
  | some n => ofBool (n == m.nennwert)
  | none => offen

/-- Die genannten Anteile der Legierung ergeben zusammen 1000 Tausendteile. `offen`, wo der Text nicht alle Anteile mit Zahlen nennt. -/
def anteileGanz (m : Muenze) : Wertung :=
  match m.anteile with
  | some l => ofBool ((l.map (·.promille)).sum == 1000)
  | none => offen

/-- Das Feingewicht stimmt mit Gewicht mal Silberanteil überein (Feingewicht · 1000 = Gewicht · Anteil, ohne Rundung). Für Silbermünzen:
`offen`, wo Gewicht, Feingewicht oder Anteile fehlen. Für Münzen ohne Silber `ja`, wenn die Verordnung kein Feingewicht nennt, sonst `nein`. -/
def feingewichtStimmt (m : Muenze) : Wertung :=
  match werkstoff m with
  | some Werkstoff.silber =>
    match m.gewichtMg, m.feingewichtMg, m.anteile with
    | some g, some f, some l =>
      match l.find? (·.metall == Metall.silber) with
      | some a => ofBool (f * 1000 == g * a.promille)
      | none => offen
    | _, _, _ => offen
  | some _ => ofBool m.feingewichtMg.isNone
  | none => offen

/-- Die Annahmegrenzen des Scheidemünzengesetzes (1946 § 4, 1953 § 3, 1963 § 3 Abs 1 und 4): bei den Kassen der Gebietskörperschaften und im
Privatverkehr bis 2 S und 1 S für 1 bis 5 Groschen, 20 S und 10 S für 10 und 20 Groschen, 50 S und 25 S für 50 Groschen und 1 Schilling,
darüber ohne Begrenzung. -/
def annahmeErwartet (nennwert : Nat) : Grenze × Grenze :=
  if nennwert ≤ 5 then (Grenze.bis 2, Grenze.bis 1)
  else if nennwert == 10 || nennwert == 20 then (Grenze.bis 20, Grenze.bis 10)
  else if nennwert == 50 || nennwert == 100 then (Grenze.bis 50, Grenze.bis 25)
  else (Grenze.unbegrenzt, Grenze.unbegrenzt)

/-- Die in der Verordnung genannten Annahmegrenzen entsprechen denen des Gesetzes; `offen`, wo die Verordnung keine nennt. -/
def annahmeStimmt (m : Muenze) : Wertung :=
  match m.annahme with
  | some a => ofBool (a == annahmeErwartet m.nennwert)
  | none => offen

/-- Das RIS führt als Tag des Inkrafttretens den 1. Jänner 1989 (§ 19 Abs 1 des Scheidemünzengesetzes 1988). -/
def inkraftRisStimmt (m : Muenze) : Bool := m.inkraftRis == ⟨1989, 1, 1⟩

/-- Das RIS führt zur Instanz ein Dokument mit Bild. -/
def hatAbbildung (m : Muenze) : Bool := m.abbildung.isSome

/-- Ein Rechtsstand trägt den Folgetag der Ausgabe seines Stücks als Beginn, soweit `belege` das Stück enthält. -/
def rechtsstandAusBeleg (belege : List Beleg) (r : Rechtsstand) : Bool :=
  inKraftAb belege r.quelle == some r.ab

/-! ## Sammelfunktionen -/

/-- Alle Instanzen erfüllen die dreiwertige Prüfung `p` (`ja`), oder keine verletzt sie und mindestens eine ist offen (`offen`); verletzt
eine, ist das Ergebnis `nein`. -/
def alle (l : List Muenze) (p : Muenze → Wertung) : Wertung :=
  l.foldl (fun r m => und r (p m)) ja

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Muenze) (p : Muenze → Wertung) (w : Wertung) : Nat :=
  (l.filter fun m => p m == w).length

/-- Die Liste hat keine Doppelten. -/
def ohneDoppelte {α : Type} [BEq α] (l : List α) : Bool := l.eraseDups.length == l.length

/-- Die Schlüssel der Instanzen mit einer Bezeichnung im Kurztitel (ein besonderer Anlass): Nennwert und Bezeichnung. Wo keine
Bezeichnung steht (Kursmünzen), gibt es mehrere Ausgaben desselben Nennwerts, die kein Doppel sind. -/
def anlassSchluessel (l : List Muenze) : List (Nat × String) :=
  l.filterMap fun m => m.bezeichnung.map fun b => (m.nennwert, b)

end AustrianLawLean.Gruppen.Scheidemuenzen
