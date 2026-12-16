import AustrianLawLean.Grundlagen.Wertung

/-!
# Prokura: Erteilung und Umfang (§§ 48, 49 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 48 (`NOR40069810`), § 49 (`NOR40069811`).

Zitate:
* **§ 48 UGB:**
  * § 48 Abs 1: „Die Prokura kann nur von einem in das Firmenbuch eingetragenen Unternehmer oder seinem gesetzlichen Vertreter und nur mittels ausdrücklicher Erklärung erteilt werden.“
  * § 48 Abs 2: „Die Erteilung kann an mehrere Personen gemeinschaftlich erfolgen (Gesamtprokura).“
* **§ 49 UGB:**
  * § 49 Abs 1 Satz 1: „Die Prokura ermächtigt zu allen Arten von gerichtlichen und außergerichtlichen Geschäften und Rechtshandlungen, die der Betrieb eines Unternehmens mit sich bringt.“
  * § 49 Abs 1 Satz 2: „Für diese bedarf es keiner besonderen Vollmacht nach § 1008 ABGB.“
  * § 49 Abs 2: „Zur Veräußerung und Belastung von Grundstücken ist der Prokurist nur ermächtigt, wenn ihm diese Befugnis besonders erteilt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 48 (2 Treffer), § 49 (4 Treffer). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet:
* § 48, OGH **RS0123002** (`ECLI:AT:OGH0002:2007:RS0123002`, 6Ob224/07w; 6Ob43/09f; 2009-04-16): »Die Eintragung der Prokura für den Geschäftsführer der Komplementärgesellschaft bei einer GmbH & Co KG in das Firmenbuch ist nicht möglich.« Dazu: »Dieses Ergebnis widerspricht dem Grundsatz, dass der Prokurist vom Prinzipal verschieden sein muss und niemand sein eigener Bevollmächtigter sein kann.« Siehe Spannungen.
* § 48 und § 49, OGH **RS0124999** (`ECLI:AT:OGH0002:2009:RS0124999`, 6Ob43/09f; 2009-04-16): »Die Erteilung der Einzelprokura an ein sonst nur kollektivvertretungsbefugtes Organ bei Personen- und Kapitalgesellschaften ist unzulässig.« Der Rechtssatz steht im Zwischenspeicher bei § 28; er betrifft die Prokura und ist hier wörtlich übernommen. Siehe Spannungen.
* § 48, OLG **RI0100015** (`ECLI:AT:OLG0819:2013:RI0100015`, 3R68/13v; 2013-07-05): Das OLG überträgt die Aussage von 6 Ob 43/09f auch auf die Prokura gemeinsam mit dem Obmann oder dem Obmannstellvertreter bei einer Genossenschaft (es laufe auf dasselbe unzulässige Ergebnis hinaus); nicht wörtlich übernommen, ein Gericht unter dem OGH; im Modell nur als `offen`.
* § 48, OGH **RS0049503** (`ECLI:AT:OGH0002:1983:RS0049503`, 4Ob145/83; 6Ob186/08h; 6Ob43/09f; 2009-04-16): Bei der „gemischten“ Gesamtvertretung (Geschäftsführer gemeinsam mit einem Prokuristen) richten sich die Befugnisse des Prokuristen nach dem Umfang der Vertretungsmacht der gesetzlichen Vertreter. Eine andere Vertretungsmacht als die der §§ 48 und 49; nicht modelliert und nicht wörtlich übernommen.
* § 49, OGH **RS0019733** (`ECLI:AT:OGH0002:1979:RS0019733`, 1Ob617/79; 4Ob319/85 (4Ob320/85); 3Ob565/87 (3Ob566/87); 7Ob2350/96f; 9Ob71/14b; 2014-10-29): »Ob ein Geschäft gewöhnlicher oder ungewöhnlicher Art ist, ob solche Geschäfte regelmäßig oder nur ausnahmsweise getätigt werden, spielt vielmehr für den Dritten keine Rolle.« und »Grundsätzlich wird dem Dritten die Schutzwürdigkeit nur aberkannt, wenn er mit dem seine Vertretungsmacht vertragswidrig oder weisungswidrig auszuübenden Prokuristen arglistig zum Nachteil des Inhabers des Handelsgewerbes zusammenwirkte, als ein sogenannter Kollusionsfall vorliegt.« Das Modell setzt beides um (`ermaechtigt`, `ungewoehnlich_unerheblich`, `schutzwuerdig`).
* § 49, OGH **RS0061456** (`ECLI:AT:OGH0002:1989:RS0061456`, 3Ob506/89; 9Ob71/14b; 2014-10-29): »Die Eintragung der Prokuraerteilung hat nur deklarative Wirkung.« Das Modell setzt es um (`prokuraBesteht`, `eintragung_nur_deklarativ`).
* § 49, OGH **RS0114556** (`ECLI:AT:OGH0002:2000:RS0114556`, 1Ob137/00d; 6Ob224/07w; 6Ob43/09f; 2009-04-16): »Der Gesetzgeber erstrebt den Schutz des Rechtsverkehrs in dessen Vertrauen darauf, dass Rechtsgeschäfte, die mit der GmbH eingegangen werden, auch wirksam sind.« Zweck; keine Rechenregel.

## Spannungen

### Die Prokura wird nicht an Organe erteilt, obwohl § 48 Abs 1 keine Einschränkung nach der Person des Prokuristen nennt
**Art:** Einschränkung

**Wortlaut:** § 48 Abs 1 UGB (NOR40069810): „Die Prokura kann nur von einem in das Firmenbuch eingetragenen Unternehmer oder seinem gesetzlichen Vertreter und nur mittels ausdrücklicher Erklärung erteilt werden.“

**Rechtsprechung:** OGH RS0124999 (6Ob43/09f, 2009-04-16): »Die Erteilung der Einzelprokura an ein sonst nur kollektivvertretungsbefugtes Organ bei Personen- und Kapitalgesellschaften ist unzulässig.« OGH RS0123002 (6Ob224/07w, 2009-04-16): »Die Eintragung der Prokura für den Geschäftsführer der Komplementärgesellschaft bei einer GmbH & Co KG in das Firmenbuch ist nicht möglich.«

**Modell:** `prokuraAnOrgan` folgt der Rechtsprechung: Ein Organ mit Einzelvertretungsbefugnis kann keine Prokura erhalten, ein nur kollektiv vertretungsbefugtes Organ keine Einzelprokura; für die Gesamtprokura an ein solches Organ lässt das Modell die Frage offen (nur das OLG hat sie verneint, `RI0100015`); `prokura_organ_beispiele` zeigt die Fälle. Der Wortlaut des § 48 Abs 1 kennt diese Einschränkung nicht.

**Wortlautfragen (ohne Rechtsprechung):**
* § 48 Abs 1 verlangt „ausdrückliche Erklärung“; wie sie abzugeben ist (Form, Adressat), sagt die Vorschrift nicht. Das Modell übernimmt das Merkmal als Tatsache (Parameter von `prokuraErteilung`).
* § 49 Abs 1 Satz 1 sagt, wozu die Prokura ermächtigt (Geschäfte, „die der Betrieb eines Unternehmens mit sich bringt“); ob sie zu anderen Geschäften nicht ermächtigt, sagt sie nicht. Das Modell gibt dort `offen`, nicht `nein` (`ermaechtigt`).

## Befunde

* **Erteilung (§ 48 Abs 1; `prokura_erteilung_beispiele`):** Die Prokura erteilt der eingetragene Unternehmer oder sein gesetzlicher Vertreter, nur ausdrücklich. Wer nicht eingetragen ist oder nicht ausdrücklich erklärt, kann sie nicht erteilen. Ob die Voraussetzungen ausreichen (Geschäftsfähigkeit, Annahme), sagt § 48 nicht.
* **Gesamtprokura (§ 48 Abs 2; `gesamtprokura_beispiele`):** Möglich ab zwei Personen; für eine Person sagt die Vorschrift nichts.
* **Organe (Rechtsprechung; `prokura_organ_beispiele`):** siehe Spannungen.
* **Umfang (§ 49; `prokura_umfang_beispiele`, `ungewoehnlich_unerheblich`):** Betriebsgeschäfte gehören zur Prokura, ohne besondere Vollmacht nach § 1008 ABGB (`keine_besondere_vollmacht`); die Veräußerung und Belastung von Grundstücken nur bei besonderer Erteilung; ob das Geschäft gewöhnlich ist, spielt keine Rolle.
* **Eintragung (`eintragung_nur_deklarativ`):** Die Prokura besteht ohne Eintragung; die Eintragung erklärt nur.
* **Dritte (`schutzwuerdig_beispiele`):** Der Dritte ist schutzwürdig, außer bei Kollusion.

**Annahmen:**
* Die Vertretungsbefugnis des Organs (Einzel oder kollektiv) ist Tatsache im Sachverhalt.
* Ob ein Geschäft zu denen gehört, „die der Betrieb eines Unternehmens mit sich bringt“, ist eine Wertung des Aufrufers (Voreinstellung `offen`).

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, nach der Überarbeitung nach dem Review, dieses Modul): 38 Mutanten, 37 gültig, 36 getötet, 1 überlebt, 1 ungültig (Fehler in einer Definition).
* Überlebender: `besondereVollmachtNach1008`, `grundstuecksbefugnisBesondersErteilt` zu `!grundstuecksbefugnisBesondersErteilt`: gleichwertig, weil `ermaechtigt` seit der Überarbeitung nur für Nicht-Grundstücksgeschäfte `ja` liefert und dort der Parameter nicht eingeht (bei Grundstücksgeschäften ist das Ergebnis `nein` oder `offen`, nie `ja`).
* Sätze ohne brechenden Mutanten: `ungewoehnlich_unerheblich` und `eintragung_nur_deklarativ` (Dokumentationssätze, Strukturbeweise: Feld bzw. Parameter kommen in der Definition nicht vor; das ist die Aussage der Rechtsprechung `RS0019733` bzw. `RS0061456`).

## Nicht modelliert

* Die Handlungsvollmacht (§§ 54 bis 58 UGB) steht im Modul `HandlungsvollmachtLaden`.
* Die gemischte Gesamtvertretung (`RS0049503`) und die Mitvertretung durch einen Prokuristen im Gesellschaftsvertrag.
* Widerruf, Erlöschen und Eintragung der Prokura stehen in den §§ 50 bis 53 UGB im Modul `ProkuraUmfangWiderruf`, nicht hier.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48, 49 UGB (Erteilung und Umfang der Prokura, Eintragung nur deklarativ), OGH RS0123002, RS0124999, RS0019733, RS0061456 | `prokura_erteilung_beispiele`, `gesamtprokura_beispiele`, `prokura_organ_beispiele`, `prokura_umfang_beispiele`, `ungewoehnlich_unerheblich`, `keine_besondere_vollmacht`

namespace AustrianLawLean.UGB.ProkuraErteilungUmfang

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 48: Erteilung -/

/-- Wer die Prokura erteilen will. -/
inductive Erteiler where
  /-- Ein in das Firmenbuch eingetragener Unternehmer. -/
  | eingetragenerUnternehmer
  /-- Der gesetzliche Vertreter eines eingetragenen Unternehmers. -/
  | gesetzlicherVertreter
  /-- Ein Unternehmer, der nicht im Firmenbuch eingetragen ist. -/
  | nichtEingetragenerUnternehmer
  /-- Jeder andere. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ergebnis zu § 48 Abs 1. -/
inductive Erteilung where
  /-- Die Voraussetzungen des § 48 Abs 1 (Erteiler und ausdrückliche Erklärung) sind erfüllt; ob weitere fehlen, sagt § 48 nicht. -/
  | voraussetzungenErfuellt
  /-- Die Prokura kann nicht erteilt werden („nur“). -/
  | nichtErteilbar
  deriving DecidableEq, Repr

/-- § 48 Abs 1: Die Prokura kann nur von einem eingetragenen Unternehmer oder seinem gesetzlichen Vertreter und nur mittels ausdrücklicher Erklärung erteilt werden.
    @key p48/abs1 -/
def prokuraErteilung (e : Erteiler) (erklaerungAusdruecklich : Bool) : Erteilung :=
  if (e = .eingetragenerUnternehmer || e = .gesetzlicherVertreter) && erklaerungAusdruecklich then .voraussetzungenErfuellt else .nichtErteilbar

/-- § 48 Abs 2: Die Erteilung kann an mehrere Personen gemeinschaftlich erfolgen (Gesamtprokura): `some true` ab zwei Personen; für eine Person sagt die Vorschrift nichts (`none`).
    @key p48/abs2 -/
def gesamtprokuraMoeglich (personen : Nat) : Option Bool := if 2 ≤ personen then some true else none

/-- Stellung des Prokuristen als Organ des Unternehmens (Rechtsprechung). -/
inductive OrganStellung where
  /-- Kein Organ des Unternehmens. -/
  | keinOrgan
  /-- Organ, nur kollektiv vertretungsbefugt. -/
  | organKollektiv
  /-- Organ mit Einzelvertretungsbefugnis. -/
  | organEinzel
  deriving DecidableEq, Repr

/-- Art der Prokura. -/
inductive Art where
  | einzelprokura
  | gesamtprokura
  deriving DecidableEq, Repr

/-- Erteilung der Prokura an ein Organ nach der Rechtsprechung (`RS0124999`, `RS0123002`, `RI0100015`): kein Organ `ja`; ein nur kollektiv vertretungsbefugtes Organ: Einzelprokura `nein`, Gesamtprokura `offen`; ein Organ mit
    Einzelvertretung `nein` (der Prokurist muss vom Prinzipal verschieden sein, auch vom gesetzlichen Vertreter). Der Wortlaut des § 48 kennt die Einschränkung nicht. -/
def prokuraAnOrgan (o : OrganStellung) (a : Art) : Wertung :=
  match o, a with
  | .keinOrgan, _ => .ja
  | .organKollektiv, .einzelprokura => .nein
  | .organKollektiv, .gesamtprokura => .offen
  | .organEinzel, _ => .nein

/-! ## § 49: Umfang -/

/-- Ein Geschäft, das der Prokurist abschließt. -/
structure Geschaeft where
  /-- Gehört zu den Geschäften, die der Betrieb eines Unternehmens mit sich bringt (Wertung). -/
  betriebsgeschaeft : Wertung := .offen
  /-- Es ist die Veräußerung oder Belastung von Grundstücken. -/
  grundstuecksveraeusserungOderBelastung : Bool
  /-- Es ist ein ungewöhnliches Geschäft (nach `RS0019733` unerheblich). -/
  ungewoehnlich : Bool

/-- § 49 Abs 1 Satz 1 und Abs 2: Die Prokura ermächtigt zu allen gerichtlichen und außergerichtlichen Geschäften und Rechtshandlungen, die der Betrieb eines Unternehmens mit sich bringt (`betriebsgeschaeft`);
    zur Veräußerung und Belastung von Grundstücken „nur“, wenn ihm die Befugnis besonders erteilt ist (Abs 2): Ohne besondere Erteilung `nein`; mit ihr `offen`, denn „nur wenn“ nennt eine notwendige Bedingung und sagt nicht, dass sie genügt (etwa Reichweite der erteilten Befugnis). Ob die Prokura zu anderen Geschäften ermächtigt, sagt die Vorschrift nicht: `offen`, nicht `nein`.
    @key p49/abs1/satz1
    @key p49/abs2 -/
def ermaechtigt (g : Geschaeft) (grundstuecksbefugnisBesondersErteilt : Bool) : Wertung :=
  if g.grundstuecksveraeusserungOderBelastung then (if grundstuecksbefugnisBesondersErteilt then .offen else .nein)
  else match g.betriebsgeschaeft with
    | .ja => .ja
    | _ => .offen

/-- § 49 Abs 1 Satz 2: Für Geschäfte, zu denen die Prokura ermächtigt, bedarf es keiner besonderen Vollmacht nach § 1008 ABGB (`some false`); sonst sagt die Vorschrift nichts (`none`).
    @key p49/abs1/satz2 -/
def besondereVollmachtNach1008 (g : Geschaeft) (grundstuecksbefugnisBesondersErteilt : Bool) : Option Bool :=
  if ermaechtigt g grundstuecksbefugnisBesondersErteilt = .ja then some false else none

/-- Ob die Prokura besteht: Sie besteht, wenn die Voraussetzungen des § 48 erfüllt sind; die Eintragung hat nur deklarative Wirkung (`RS0061456`). -/
def prokuraBesteht (erteilung : Erteilung) (_eingetragen : Bool) : Bool := decide (erteilung = .voraussetzungenErfuellt)

/-- Ob ein Dritter, der mit dem Prokuristen abschließt, schutzwürdig ist (`RS0019733`): grundsätzlich `ja`, aberkannt (`nein`) nur bei arglistigem Zusammenwirken zum Nachteil des Inhabers (Kollusion). -/
def schutzwuerdig (kollusion : Bool) : Wertung := if kollusion then .nein else .ja

/-! ## Sätze -/

/-- Erteilung: nur eingetragener Unternehmer oder gesetzlicher Vertreter, nur ausdrücklich. -/
theorem prokura_erteilung_beispiele :
    prokuraErteilung .eingetragenerUnternehmer true = .voraussetzungenErfuellt ∧ prokuraErteilung .gesetzlicherVertreter true = .voraussetzungenErfuellt ∧
    prokuraErteilung .eingetragenerUnternehmer false = .nichtErteilbar ∧ prokuraErteilung .nichtEingetragenerUnternehmer true = .nichtErteilbar ∧
    prokuraErteilung .sonstiger true = .nichtErteilbar := by decide

/-- Gesamtprokura ab zwei Personen; für eine oder keine sagt § 48 Abs 2 nichts. -/
theorem gesamtprokura_beispiele :
    gesamtprokuraMoeglich 2 = some true ∧ gesamtprokuraMoeglich 5 = some true ∧ gesamtprokuraMoeglich 1 = none ∧ gesamtprokuraMoeglich 0 = none := by decide

/-- Organe: kein Organ `ja`; Einzelprokura an ein kollektiv vertretungsbefugtes Organ `nein`, Gesamtprokura `offen`; Organ mit Einzelvertretung `nein`. -/
theorem prokura_organ_beispiele :
    prokuraAnOrgan .keinOrgan .einzelprokura = .ja ∧ prokuraAnOrgan .keinOrgan .gesamtprokura = .ja ∧
    prokuraAnOrgan .organKollektiv .einzelprokura = .nein ∧ prokuraAnOrgan .organKollektiv .gesamtprokura = .offen ∧
    prokuraAnOrgan .organEinzel .einzelprokura = .nein ∧ prokuraAnOrgan .organEinzel .gesamtprokura = .nein := by decide

/-- Umfang: Betriebsgeschäfte ja; Grundstücke nur mit besonderer Befugnis (auch wenn betriebsbezogen); sonstige Geschäfte offen (nicht `nein`). -/
theorem prokura_umfang_beispiele :
    ermaechtigt ⟨.ja, false, false⟩ false = .ja ∧ ermaechtigt ⟨.nein, false, false⟩ false = .offen ∧ ermaechtigt ⟨.offen, false, false⟩ false = .offen ∧
    ermaechtigt ⟨.ja, true, false⟩ false = .nein ∧ ermaechtigt ⟨.ja, true, false⟩ true = .offen ∧ ermaechtigt ⟨.nein, true, false⟩ true = .offen ∧
    ermaechtigt ⟨.offen, true, false⟩ false = .nein := by decide

/-- Dokumentationssatz (Strukturbeweis, kein Prüfsatz): Ob das Geschäft ungewöhnlich ist, ändert die Ermächtigung nicht (`RS0019733`); das Feld kommt in der Definition nicht vor. -/
theorem ungewoehnlich_unerheblich (g : Geschaeft) (b : Bool) (befugnis : Bool) :
    ermaechtigt { g with ungewoehnlich := b } befugnis = ermaechtigt g befugnis := by
  simp [ermaechtigt]

/-- § 49 Abs 1 Satz 2: Für ermächtigte Geschäfte keine besondere Vollmacht; für andere Geschäfte bestimmt die Norm hier nichts (`none`). -/
theorem keine_besondere_vollmacht :
    besondereVollmachtNach1008 ⟨.ja, false, false⟩ false = some false ∧ besondereVollmachtNach1008 ⟨.nein, false, false⟩ false = none ∧
    besondereVollmachtNach1008 ⟨.ja, true, false⟩ false = none ∧ besondereVollmachtNach1008 ⟨.ja, true, false⟩ true = none := by decide

/-- Dokumentationssatz (Strukturbeweis durch `rfl`, kein Prüfsatz): Die Eintragung hat nur deklarative Wirkung (`RS0061456`): Mit und ohne Eintragung ist das Ergebnis dasselbe. -/
theorem eintragung_nur_deklarativ (e : Erteilung) :
    prokuraBesteht e true = prokuraBesteht e false := rfl

/-- Die Prokura besteht bei erfüllten Voraussetzungen, auch ohne Eintragung; ohne die Voraussetzungen nicht, auch mit Eintragung. -/
theorem prokura_besteht_beispiele :
    prokuraBesteht .voraussetzungenErfuellt false = true ∧ prokuraBesteht .nichtErteilbar true = false := by decide

/-- Dritte sind grundsätzlich schutzwürdig, bei Kollusion nicht. -/
theorem schutzwuerdig_beispiele : schutzwuerdig false = .ja ∧ schutzwuerdig true = .nein := by decide

end AustrianLawLean.UGB.ProkuraErteilungUmfang
