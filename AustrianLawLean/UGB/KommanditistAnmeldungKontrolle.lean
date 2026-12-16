import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter
import AustrianLawLean.UGB.OGAnmeldungBeteiligung

/-!
# Kommanditgesellschaft: Anmeldung, Verhältnis der Gesellschafter, Wettbewerb, Kontrollrecht (§§ 162, 163, 165, 166 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 162 (`NOR40069902`), § 163 (`NOR40069903`), § 165 (`NOR40233275`), § 166 (`NOR40069906`).

Zitate:
* **§ 162 UGB:**
  * § 162 Abs 1: „Die Anmeldung hat die in § 3 Z 2 bis 4, 5, 7, 8 und 16 sowie in § 4 Z 6, gegebenenfalls auch die in § 3 Z 6, 9, 11 und 15 und in § 4 Z 2, 3, 5 und 7 FBG genannten Tatsachen zu enthalten.“
  * § 162 Abs 2: „Sofern der Eintritt eines Kommanditisten unter der Bedingung der Eintragung in das Firmenbuch erfolgt, hat auch der Eintretende an der Anmeldung mitzuwirken.“
  * § 162 Abs 3: „Diese Vorschriften finden im Falle des Eintritts eines Kommanditisten in eine bestehende Personengesellschaft und im Falle des Ausscheidens eines Kommanditisten aus einer Kommanditgesellschaft entsprechende Anwendung.“
* **§ 163 UGB:**
  * § 163: „Für das Verhältnis der Gesellschafter unter einander gelten in Ermangelung abweichender Bestimmungen des Gesellschaftsvertrags die besonderen Vorschriften der §§ 164 bis 169.“
* **§ 165 UGB:**
  * § 165: „§ 112 Abs. 2 und 3 sowie § 113 finden auf die Kommanditisten keine Anwendung.“
* **§ 166 UGB:**
  * § 166 Abs 1: „Der Kommanditist ist berechtigt, die abschriftliche Mitteilung des Jahresabschlusses oder, wenn nach den Vorschriften des Dritten Buches keine Pflicht zur Rechnungslegung besteht, einer sonstigen Abrechnung zu verlangen und dessen Richtigkeit unter Einsicht der Bücher und Schriften zu prüfen.“
  * § 166 Abs 2: „Die im § 118 dem von der Geschäftsführung ausgeschlossenen Gesellschafter eingeräumten weiteren Rechte stehen dem Kommanditisten nicht zu.“
  * § 166 Abs 3: „Auf Antrag eines Kommanditisten kann das Gericht, wenn wichtige Gründe vorliegen, die Mitteilung einer Bilanz oder sonstiger Aufklärungen sowie die Vorlegung der Bücher und Schriften jederzeit anordnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 162 (1 Treffer), § 163 (0), § 165 (0), § 166 (1). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet:
* § 162, OGH **RS0142798** (`ECLI:AT:OGH0002:2026:RS0142798`, 6Ob214/25a; 2026-02-24): »Die Kommanditgesellschaft (KG) steht nicht nur für wirtschaftliche, sondern auch für nicht wirtschaftliche und somit ideelle (zB karitative, soziale, kulturelle, wissenschaftliche oder gesellschaftliche) Zwecke zur Verfügung.« Betrifft den Zweck der Gesellschaft, nicht die Anmeldung; nicht modelliert.
* § 166, OGH **RS0133140** (`ECLI:AT:OGH0002:2019:RS0133140`, 6Ob229/19y; 6Ob191/21p; 2022-03-18): »Auskunfts- und Kontrollrechte auch eines ausgeschiedenen Kommanditisten sind im Außerstreitverfahren geltend zu machen. Eine Ausnahme von diesem Grundsatz besteht lediglich in dem Fall, dass nicht nur die Kontroll- und Überwachungsrechte eines Gesellschafters als solche streitig sind, sondern auch ihre tatsächlichen und rechtlichen Grundlagen (Gesellschafterqualität, Beteiligung an der Gesellschaft, Identität der Gesellschaft).« Das Modell setzt es um (`verfahrensart`).
* § 163 und § 165: keine Treffer unter den Normen „UGB §163“ und „UGB §165“; ob es Rechtsprechung gibt, die sie anders zitiert, ist nicht geprüft.

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 162 Abs 1 nennt Tatsachen des Firmenbuchgesetzes nach Paragraph und Ziffer; ihren Inhalt regelt das FBG und ist hier nicht Teil des Pakets (das Modell führt nur die Nummern, `pflichtangaben`, `gegebenenfallsAngaben`). „Gegebenenfalls“ ist eine Wertung je Stelle, ob die Tatsache im Fall vorliegt (Eingabe des Aufrufers).
* § 162 Abs 3 sagt „diese Vorschriften“; ob damit nur Abs 1 oder auch Abs 2 gemeint ist, sagt der Wortlaut nicht. Das Modell führt nur, dass für den Eintritt eines Kommanditisten in eine bestehende Gesellschaft und das Ausscheiden eines Kommanditisten die Vorschriften „entsprechend“ gelten (`absatzAnwendbar`), nicht welche Absätze.
* § 163 gilt „in Ermangelung abweichender Bestimmungen des Gesellschaftsvertrags“; ob eine Abweichung wirksam ist, sagt die Vorschrift nicht (`offen`).
* § 165 sagt, § 112 Abs 2 und 3 und § 113 finden auf Kommanditisten „keine Anwendung“; für übrige Vorschriften (auch § 112 Abs 1) sagt § 165 nichts (`offen`, nicht „anwendbar“ und nicht „unanwendbar“).
* § 166 Abs 3 sagt, das Gericht „kann“ auf Antrag eines Kommanditisten bei wichtigen Gründen „jederzeit“ anordnen; ob es auch ohne wichtigen Grund anordnen kann, sagt der Absatz nicht. Das Modell gibt dann `Deckung.nichtGedeckt` (die Vorschrift trägt die Anordnung nicht), nicht „unzulässig“ (wie bei § 140 Abs 1 und § 146 Abs 2). Gedeckt ist es nur bei Antrag und feststehendem wichtigen Grund.

## Befunde

* **Anmeldung (`fehlendePflichtangaben`, `fbg_anmeldung_vollstaendig_beispiele`):** Fehlt eine der Pflichtangaben, enthält die Anmeldung nicht alle Tatsachen nach Abs 1; bei offener Einschlägigkeit einer „gegebenenfalls“-Angabe ist das Ergebnis `offen`, bei feststehender Einschlägigkeit `nein`.
* **Kommanditist als Eintretender (`mitwirkungDesEintretenden`):** Tritt er unter der Bedingung der Eintragung ein, hat er an der Anmeldung mitzuwirken.
* **Gesellschafter untereinander (`gilt`):** §§ 164 bis 169 gelten, wenn der Vertrag nichts anderes bestimmt; Abweichung: sie gelten nicht.
* **Wettbewerb (`anwendbarAufKommanditisten`):** § 112 Abs 2 und 3 und § 113 gelten für Kommanditisten nicht.
* **Kontrolle (`kommanditistHatRecht`, `gerichtlicheAnordnung`):** Der Kommanditist kann die Mitteilung des Jahresabschlusses und die Prüfung unter Einsicht der Bücher verlangen, die weiteren Rechte nach § 118 stehen ihm nicht zu; auf Antrag ordnet das Gericht bei wichtigem Grund jederzeit weiter an. Die Durchsetzung geschieht im Außerstreitverfahren (RS0133140), bei Streit über die Grundlagen im Klagsweg.

**Annahmen:**
* Der Inhalt des FBG und des § 118 wird nicht abgebildet; die Verweise werden als Nummern geführt. Die Ziffern des § 106 Satz 2 sind die des OG-Moduls (`OGAnmeldungBeteiligung.erforderlich`, Satz `fbg_wie_p106`).
* Welche Gesellschafter die Anmeldung vornehmen (§ 162 Abs 2 spricht vom Eintretenden), regelt der Absatz nur für den Kommanditisten, der unter der Bedingung der Eintragung eintritt.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 118 Mutanten, 118 gültig, 117 getötet, 1 überlebt, 0 ungültig.
* Überlebender, gleichwertig: `gerichtlicheAnordnung`, vertauschte Operanden von `Wertung.und` (kommutativ).
* Satz ohne brechenden Mutanten: `verfahrensart_unabhaengig_von_ausscheiden` (Aussage über eine Verfahrensart, die in der Definition nicht vom Ausscheiden abhängt; ein Mutant müsste eine Abhängigkeit erst einbauen).

## Nicht modelliert

* Der Inhalt der Tatsachen des FBG, der Inhalt des § 118 (die Kontrollrechte führt das OG-Modul `OGGeschaeftsfuehrung`) und die Rechnungslegungspflicht nach dem Dritten Buch (das Modell nimmt die Pflicht als Tatsache).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 162, 163, 165, 166 UGB (Anmeldung der Kommanditgesellschaft, Wettbewerb, Kontrollrecht), OGH RS0133140, RS0142798 | `listen_162`, `listen_ueberschneiden_sich_nicht`, `fbg_anmeldung_vollstaendig_beispiele`, `fbg_wie_p106`, `fehlende_pflichtangabe_nein`, `abs2_abs3_beispiele`

namespace AustrianLawLean.UGB.KommanditistAnmeldungKontrolle

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter (Deckung)

/-! ## § 162: Anmeldung zum Firmenbuch -/

/-- Eine Stelle des Firmenbuchgesetzes (FBG): Paragraph und Ziffer. -/
structure FbgStelle where
  paragraph : Nat
  ziffer : Nat
  deriving DecidableEq, Repr

/-- § 162 Abs 1, erster Teil: Die Anmeldung hat die in § 3 Z 2 bis 4, 5, 7, 8 und 16 sowie in § 4 Z 6 FBG genannten Tatsachen zu enthalten.
    @key p162/abs1 -/
def pflichtangaben : List FbgStelle :=
  [⟨3, 2⟩, ⟨3, 3⟩, ⟨3, 4⟩, ⟨3, 5⟩, ⟨3, 7⟩, ⟨3, 8⟩, ⟨3, 16⟩, ⟨4, 6⟩]

/-- § 162 Abs 1, zweiter Teil: Gegebenenfalls auch die in § 3 Z 6, 9, 11 und 15 und in § 4 Z 2, 3, 5 und 7 FBG genannten Tatsachen.
    @key p162/abs1 -/
def gegebenenfallsAngaben : List FbgStelle :=
  [⟨3, 6⟩, ⟨3, 9⟩, ⟨3, 11⟩, ⟨3, 15⟩, ⟨4, 2⟩, ⟨4, 3⟩, ⟨4, 5⟩, ⟨4, 7⟩]

/-- Die Pflichtangaben, die in der Anmeldung fehlen. -/
def fehlendePflichtangaben (angegeben : List FbgStelle) : List FbgStelle :=
  pflichtangaben.filter (fun s => !angegeben.contains s)

/-- § 162 Abs 1: Enthält die Anmeldung alle Tatsachen? `nein`, wenn eine Pflichtangabe fehlt oder eine fehlende „gegebenenfalls“-Angabe feststehend einschlägig ist (feststehend schlägt offen); `offen`, wenn nur bei offener Einschlägigkeit etwas fehlt; sonst `ja`.
    `einschlaegig` sagt je Stelle, ob die Tatsache im Fall vorliegt.
    @key p162/abs1 -/
def anmeldungVollstaendigNach162 (angegeben : List FbgStelle) (einschlaegig : FbgStelle → Wertung) : Wertung :=
  if fehlendePflichtangaben angegeben ≠ [] then .nein
  else
    let fehlend := gegebenenfallsAngaben.filter (fun s => !angegeben.contains s)
    if fehlend.any (fun s => einschlaegig s = .ja) then .nein
    else if fehlend.any (fun s => einschlaegig s = .offen) then .offen
    else .ja

/-- Die angegebenen Stellen als Anmeldung im Sinn des OG-Moduls (`OGAnmeldungBeteiligung.Anmeldung`, Ziffern des § 3 und des § 4 FBG). § 162 Abs 1 nennt dieselben Ziffern wie § 106 Satz 2, dazu § 4 Z 6 FBG als Pflichtangabe. -/
def alsOGAnmeldung (angegeben : List FbgStelle) : AustrianLawLean.UGB.OGAnmeldungBeteiligung.Anmeldung :=
  ⟨(angegeben.filter (fun s => s.paragraph = 3)).map (fun s => s.ziffer), (angegeben.filter (fun s => s.paragraph = 4)).map (fun s => s.ziffer)⟩

/-- § 162 Abs 2: Erfolgt der Eintritt eines Kommanditisten unter der Bedingung der Eintragung in das Firmenbuch, hat auch der Eintretende an der Anmeldung mitzuwirken (`some true`); sonst sagt der Absatz nichts (`none`).
    @key p162/abs2 -/
def mitwirkungDesEintretenden (eintrittUnterBedingungEintragung : Bool) : Option Bool := if eintrittUnterBedingungEintragung then some true else none

/-- Anlass einer Anmeldung. -/
inductive AnmeldeAnlass where
  /-- Eintritt eines Kommanditisten in eine bestehende Personengesellschaft. -/
  | eintrittKommanditist
  /-- Ausscheiden eines Kommanditisten aus einer Kommanditgesellschaft. -/
  | ausscheidenKommanditist
  /-- Jeder andere Anlass. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 162 Abs 3: Diese Vorschriften finden im Fall des Eintritts eines Kommanditisten in eine bestehende Personengesellschaft und im Fall des Ausscheidens eines Kommanditisten aus einer Kommanditgesellschaft entsprechende Anwendung (`ja`); für andere Anlässe sagt der Absatz nichts (`offen`).
    @key p162/abs3 -/
def absatzAnwendbar (a : AnmeldeAnlass) : Wertung :=
  match a with
  | .eintrittKommanditist | .ausscheidenKommanditist => .ja
  | .sonstiger => .offen

/-! ## § 163: Rechtsverhältnis der Gesellschafter untereinander -/

/-- § 163: Für das Verhältnis der Gesellschafter untereinander gelten in Ermangelung abweichender Bestimmungen des Gesellschaftsvertrags die besonderen Vorschriften der §§ 164 bis 169: `ja`, wenn der Vertrag nichts Abweichendes bestimmt (`abweichend = nein`); `nein`, wenn er abweicht (die Vorschrift gilt dann nicht);
    für andere Paragraphen sagt § 163 nichts (`offen`).
    @key p163/t1 -/
def gilt (paragraph : Nat) (vertraglichAbweichend : Wertung) : Wertung :=
  if 164 ≤ paragraph && paragraph ≤ 169 then Wertung.nicht vertraglichAbweichend else .offen

/-! ## § 165: Wettbewerbsverbot -/

/-- Vorschriften, deren Anwendung auf Kommanditisten § 165 betrifft. -/
inductive Vorschrift where
  /-- § 112 Abs 2. -/
  | p112Abs2
  /-- § 112 Abs 3. -/
  | p112Abs3
  /-- § 113. -/
  | p113
  /-- Jede andere Vorschrift (auch § 112 Abs 1). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 165: § 112 Abs 2 und 3 sowie § 113 finden auf die Kommanditisten keine Anwendung (`nein`); für andere Vorschriften sagt § 165 nichts (`offen`).
    @key p165/t1 -/
def anwendbarAufKommanditisten (v : Vorschrift) : Wertung :=
  match v with
  | .p112Abs2 | .p112Abs3 | .p113 => .nein
  | .sonstige => .offen

/-! ## § 166: Kontrollrecht -/

/-- Recht des Kommanditisten bei der Kontrolle. -/
inductive Kontrollrecht where
  /-- Abschriftliche Mitteilung des Jahresabschlusses oder der sonstigen Abrechnung zu verlangen (Abs 1). -/
  | mitteilungDesAbschlusses
  /-- Die Richtigkeit unter Einsicht der Bücher und Schriften zu prüfen (Abs 1). -/
  | pruefungUnterEinsichtInBuecher
  /-- Die weiteren Rechte, die § 118 dem von der Geschäftsführung ausgeschlossenen Gesellschafter einräumt (Abs 2). -/
  | weitereRechteNach118
  deriving DecidableEq, Repr

/-- § 166 Abs 1 und 2: Der Kommanditist ist berechtigt, die abschriftliche Mitteilung des Jahresabschlusses zu verlangen und die Richtigkeit unter Einsicht der Bücher und Schriften zu prüfen (`ja`); die weiteren Rechte nach § 118 stehen ihm nicht zu (`nein`).
    @key p166/abs1
    @key p166/abs2 -/
def kommanditistHatRecht (k : Kontrollrecht) : Wertung :=
  match k with
  | .mitteilungDesAbschlusses | .pruefungUnterEinsichtInBuecher => .ja
  | .weitereRechteNach118 => .nein

/-- Gegenstand der Mitteilung. -/
inductive Abschlussart where
  /-- Der Jahresabschluss. -/
  | jahresabschluss
  /-- Eine sonstige Abrechnung. -/
  | sonstigeAbrechnung
  deriving DecidableEq, Repr

/-- § 166 Abs 1: Mitzuteilen ist der Jahresabschluss oder, wenn nach den Vorschriften des Dritten Buches keine Pflicht zur Rechnungslegung besteht, eine sonstige Abrechnung.
    @key p166/abs1 -/
def gegenstandDerMitteilung (rechnungslegungspflicht : Bool) : Abschlussart :=
  if rechnungslegungspflicht then .jahresabschluss else .sonstigeAbrechnung

/-- § 166 Abs 3: Auf Antrag eines Kommanditisten kann das Gericht, wenn wichtige Gründe vorliegen, die Mitteilung einer Bilanz oder sonstiger Aufklärungen sowie die Vorlegung der Bücher und Schriften jederzeit anordnen. `gedeckt`: Antrag gestellt und wichtiger Grund `ja`;
    `nichtGedeckt`: Antrag fehlt oder wichtiger Grund `nein` (die Vorschrift trägt die Anordnung nicht; „kann … wenn wichtige Gründe vorliegen“ sagt nichts über den Fall ohne wichtigen Grund, kein Umkehrschluss auf „unzulässig“); sonst `offen`.
    @key p166/abs3 -/
def gerichtlicheAnordnung (antragEinesKommanditisten : Bool) (wichtigerGrund : Wertung) : Deckung :=
  Deckung.ofWertung (Wertung.und (Wertung.ofBool antragEinesKommanditisten) wichtigerGrund)

/-- Art des Verfahrens. -/
inductive Verfahren where
  /-- Außerstreitverfahren. -/
  | ausserstreit
  /-- Klage. -/
  | klage
  deriving DecidableEq, Repr

/-- Rechtsprechung RS0133140: Auskunfts- und Kontrollrechte, auch eines ausgeschiedenen Kommanditisten, sind im Außerstreitverfahren geltend zu machen; ausgenommen, wenn auch ihre Grundlagen (Gesellschafterqualität, Beteiligung an der Gesellschaft, Identität der Gesellschaft) streitig sind: dann im Klagsweg.
    Ob der Kommanditist ausgeschieden ist, ist unerheblich (`verfahrensart_unabhaengig_von_ausscheiden`). -/
def verfahrensart (gesellschafterqualitaetStreitig beteiligungStreitig identitaetStreitig : Bool) (_ausgeschieden : Bool) : Verfahren :=
  if gesellschafterqualitaetStreitig || beteiligungStreitig || identitaetStreitig then .klage else .ausserstreit

/-! ## Sätze -/

/-- Die Listen des § 162 Abs 1 (Konstanten): sieben Ziffern des § 3 und eine des § 4 sind Pflicht, vier des § 3 und vier des § 4 „gegebenenfalls“. -/
theorem listen_162 :
    pflichtangaben = [⟨3, 2⟩, ⟨3, 3⟩, ⟨3, 4⟩, ⟨3, 5⟩, ⟨3, 7⟩, ⟨3, 8⟩, ⟨3, 16⟩, ⟨4, 6⟩] ∧
    gegebenenfallsAngaben = [⟨3, 6⟩, ⟨3, 9⟩, ⟨3, 11⟩, ⟨3, 15⟩, ⟨4, 2⟩, ⟨4, 3⟩, ⟨4, 5⟩, ⟨4, 7⟩] ∧ pflichtangaben.length = 8 ∧ gegebenenfallsAngaben.length = 8 := by decide

/-- Die Listen überschneiden sich nicht. -/
theorem listen_ueberschneiden_sich_nicht : ∀ s ∈ pflichtangaben, s ∉ gegebenenfallsAngaben := by decide

/-- § 162 Abs 1: Vollständigkeit (Grenzfälle): alle Pflichtangaben und nichts „gegebenenfalls“ Einschlägiges; eine Pflichtangabe fehlt; eine einschlägige Angabe fehlt; eine offene fehlt. -/
theorem fbg_anmeldung_vollstaendig_beispiele :
    anmeldungVollstaendigNach162 pflichtangaben (fun _ => .nein) = .ja ∧
    anmeldungVollstaendigNach162 (pflichtangaben.drop 1) (fun _ => .nein) = .nein ∧
    anmeldungVollstaendigNach162 (pflichtangaben.drop 1) (fun _ => .offen) = .nein ∧
    anmeldungVollstaendigNach162 pflichtangaben (fun s => if s = ⟨3, 6⟩ then .ja else .nein) = .nein ∧
    anmeldungVollstaendigNach162 pflichtangaben (fun s => if s = ⟨4, 7⟩ then .offen else .nein) = .offen ∧
    anmeldungVollstaendigNach162 (pflichtangaben ++ [⟨3, 6⟩]) (fun s => if s = ⟨3, 6⟩ then .ja else .nein) = .ja ∧
    anmeldungVollstaendigNach162 (pflichtangaben ++ gegebenenfallsAngaben) (fun _ => .ja) = .ja ∧
    fehlendePflichtangaben pflichtangaben = [] ∧ fehlendePflichtangaben [] = pflichtangaben := by decide

/-- Anschluss an § 106 Satz 2 (`OGAnmeldungBeteiligung.erforderlich`): Die Pflichtziffern des § 3 FBG sind in § 162 Abs 1 dieselben wie in § 106; die Ziffern des § 3, die nur „gegebenenfalls“ gelten, ebenfalls (§ 4 Z 6 ist die Pflichtangabe, die § 106 nicht nennt).
    Für eine Anmeldung mit allen Pflichtangaben und ohne bedingte Tatsachen stimmen beide Vollständigkeitsprüfungen überein. -/
theorem fbg_wie_p106 :
    ((pflichtangaben.filter (fun s => s.paragraph = 3)).map (fun s => s.ziffer)) = (AustrianLawLean.UGB.OGAnmeldungBeteiligung.erforderlich ⟨[], []⟩).1 ∧
    ((gegebenenfallsAngaben.filter (fun s => s.paragraph = 3)).map (fun s => s.ziffer)) = [6, 9, 11, 15] ∧
    AustrianLawLean.UGB.OGAnmeldungBeteiligung.anmeldungVollstaendig (alsOGAnmeldung pflichtangaben) ⟨[], []⟩ = true ∧
    anmeldungVollstaendigNach162 pflichtangaben (fun _ => .nein) = .ja ∧
    AustrianLawLean.UGB.OGAnmeldungBeteiligung.anmeldungVollstaendig (alsOGAnmeldung (pflichtangaben.drop 1)) ⟨[], []⟩ = false ∧
    anmeldungVollstaendigNach162 (pflichtangaben.drop 1) (fun _ => .nein) = .nein := by decide

/-- § 162 Abs 1: Feststehend schlägt offen: Fehlt eine Pflichtangabe, ist das Ergebnis `nein`, egal wie die „gegebenenfalls“-Angaben stehen. -/
theorem fehlende_pflichtangabe_nein (angegeben : List FbgStelle) (e : FbgStelle → Wertung) (h : fehlendePflichtangaben angegeben ≠ []) :
    anmeldungVollstaendigNach162 angegeben e = .nein := by
  simp [anmeldungVollstaendigNach162, h]

/-- § 162 Abs 2 und 3. -/
theorem abs2_abs3_beispiele :
    mitwirkungDesEintretenden true = some true ∧ mitwirkungDesEintretenden false = none ∧
    absatzAnwendbar .eintrittKommanditist = .ja ∧ absatzAnwendbar .ausscheidenKommanditist = .ja ∧ absatzAnwendbar .sonstiger = .offen := by decide

/-- § 163: §§ 164 bis 169 gelten ohne Abweichung, nicht bei Abweichung; § 163 und § 170 liegen außerhalb (Grenzfälle beidseitig). -/
theorem fbg_gilt_beispiele :
    gilt 164 .nein = .ja ∧ gilt 169 .nein = .ja ∧ gilt 165 .ja = .nein ∧ gilt 166 .offen = .offen ∧ gilt 163 .nein = .offen ∧ gilt 170 .nein = .offen := by decide

/-- § 165: Die genannten Vorschriften nicht, andere offen. -/
theorem wettbewerb_beispiele :
    anwendbarAufKommanditisten .p112Abs2 = .nein ∧ anwendbarAufKommanditisten .p112Abs3 = .nein ∧ anwendbarAufKommanditisten .p113 = .nein ∧
    anwendbarAufKommanditisten .sonstige = .offen := by decide

/-- § 166: Die Rechte des Abs 1 `ja`, die weiteren Rechte `nein`; Gegenstand der Mitteilung; gerichtliche Anordnung (Grenzfälle). -/
theorem kommanditist_kontrolle_beispiele :
    kommanditistHatRecht .mitteilungDesAbschlusses = .ja ∧ kommanditistHatRecht .pruefungUnterEinsichtInBuecher = .ja ∧ kommanditistHatRecht .weitereRechteNach118 = .nein ∧
    gegenstandDerMitteilung true = .jahresabschluss ∧ gegenstandDerMitteilung false = .sonstigeAbrechnung ∧
    gerichtlicheAnordnung true .ja = .gedeckt ∧ gerichtlicheAnordnung true .nein = .nichtGedeckt ∧ gerichtlicheAnordnung true .offen = .offen ∧
    gerichtlicheAnordnung false .ja = .nichtGedeckt ∧ gerichtlicheAnordnung false .offen = .nichtGedeckt := by decide

/-- RS0133140: Außerstreitverfahren, außer bei Streit über die Grundlagen. -/
theorem verfahrensart_beispiele :
    verfahrensart false false false true = .ausserstreit ∧ verfahrensart true false false false = .klage ∧ verfahrensart false true false false = .klage ∧
    verfahrensart false false true true = .klage := by decide

/-- RS0133140 (auch eines ausgeschiedenen Kommanditisten): Ob der Kommanditist ausgeschieden ist, ändert die Verfahrensart nicht. -/
theorem verfahrensart_unabhaengig_von_ausscheiden (a b c : Bool) (x y : Bool) : verfahrensart a b c x = verfahrensart a b c y := rfl

/-- Die angegebenen Stellen werden nach Paragraph geordnet: Ziffern des § 3 und des § 4 FBG; Stellen anderer Paragraphen zählen nicht. -/
theorem als_og_anmeldung_beispiele :
    (alsOGAnmeldung [⟨3, 2⟩, ⟨4, 6⟩, ⟨5, 1⟩, ⟨2, 9⟩]).z3 = [2] ∧ (alsOGAnmeldung [⟨3, 2⟩, ⟨4, 6⟩, ⟨5, 1⟩, ⟨2, 9⟩]).z4 = [6] := by decide

end AustrianLawLean.UGB.KommanditistAnmeldungKontrolle
