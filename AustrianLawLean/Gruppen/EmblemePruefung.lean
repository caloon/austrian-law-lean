import AustrianLawLean.Gruppen.EmblemeDaten

/-!
# Gruppe ‚Name, Abkürzung und Emblem internationaler Organisationen‘: Sätze über die 43 Kundmachungen

Gruppen kleiner Vorschriften formal erfassen (19. 12. 2026). Die Sätze prüfen die Prüffunktionen aus `AustrianLawLean/Gruppen/Embleme.lean` gegen die 43 Kundmachungen in `EmblemeDaten.lean`: alle im Bundesgesetzblatt II, BGBl. II Nr. 77/1998 bis 119/2012, Kurztitel ‚Name, Abkürzung …‘ am Anfang;
42 schließen Name, Abkürzung oder Emblem einer internationalen Organisation von der Registrierung als Marke aus (Eingang § 4 Abs 1 Z 1 lit c des Markenschutzgesetzes 1970), eine (BGBl. II Nr. 344/2005, das Ecuadorianische Institut für geistiges Eigentum) wendet § 6 Abs 1 an (Eingang § 6 Abs 2); 27 haben
Art. 1 neben dem Kopf, 16 nur den Kopf; 19 Ausgabetage stehen im Kopf des gedruckten Stücks (1998 bis 2003), 24 stammen aus ‚BGBl. authentisch‘ (ab 2004). Das ist der **geltende** Bestand des konsolidierten Rechts im RIS am Stichtag mit diesem Kurztitel, **nicht** die vollständige Liste aller Kundmachungen dieser Art: Im konsolidierten Bundesrecht beginnen 158 Kundmachungen (Typ K) mit Name, Namen, Abkürzung, Abkürzungen, Emblem, Embleme, Fahne oder Flagge, 43 sind die Gruppe, 115 stehen außerhalb (siehe ‚Lücke‘); die Erweiterung macht eine spätere Tranche.
Die Belege (die Fassungen der Vorschriften) stehen im Kopf von `Embleme.lean` und, mit Beginn und Ende, als Daten in `EmblemeDaten.lean` (`rechtsgrundlagen`). Jede Kundmachung ist mit Fundstelle benannt, nie mit Nummern des RIS (die Dokumentnummern stehen in den Daten).

Die Gegenproben (`muster`, eine erfundene Kundmachung, nicht aus dem RIS) zeigen, dass jede Prüfung `ja`, `nein` und `offen` auch wirklich liefert und an jeder Grenze einer Fassung umspringt; die Handmutanten verändern je eine Angabe der echten Daten und zeigen, dass der Satz darüber fällt. Jeder Satz sagt,
ob er ein **Rechtssatz**, ein **Hinweis** (`nein` ist auffällig, kein Verstoß) oder eine **Konsistenz des Bestands** ist (Regressionsschutz des Erzeugers und der RIS-Daten, **keine Rechtssätze**). Zählsätze über die Bestandsgröße stehen als **Ratsche** und sind so gekennzeichnet.

## Befunde

* **Inkrafttreten:** Alle 43 Kundmachungen treten laut RIS am Folgetag des Ausgabetags in Kraft (§ 4 Abs 1 des Bundesgesetzblattes 1996, § 11 Abs 1 BGBlG 2004); ein `nein` kommt nicht vor. Keine bestimmt ein eigenes Inkrafttreten.
* **Teil und Grundlage:** Alle 43 stehen im Teil II (§ 2 Abs 3 des Bundesgesetzblattes 1996, § 4 Abs 2 BGBlG 2004: sonstige Kundmachungen **können** dort stehen, ‚sofern sie rechtsverbindlichen Inhalt haben oder ihre Verlautbarung … in anderen Rechtsvorschriften angeordnet ist‘; hier trägt die zweite Alternative, § 4 Abs 1 Z 1 lit c und § 6 Abs 2 MSchG ordnen die Kundmachung im Bundesgesetzblatt an); bei allen nennt der Eingang die Vorschrift, die die Wirkung trägt (42 mal § 4 Abs 1 Z 1 lit c, einmal § 6 Abs 2), und die Fassung dieser Vorschrift gilt am Tag der Kundmachung.
* **Ausschluss von der Registrierung (Rechtsfolge mit Eingaben):** `ausgeschlossenNachLitC` ist dreiwertig und gibt den Wortlaut von lit c wieder; `nein` heißt hier ‚**nicht nach lit c ausgeschlossen**‘ (andere Ausschlussgründe bleiben unberührt), nicht ‚Verstoß‘. Eingaben ohne Voreinstellung (**keine steht in einer Kundmachung**): Organisation und Gut des Zeichens (die Kundmachung muss dieses Gut dieser Organisation nennen: von 235 Paaren aus Organisation und Gut sind 146 genannt, davon drei bei der Kundmachung nach § 6 Abs 2), ausschließlicher Bestand, Mitgliedsland des Pariser Verbandes, seit 14. 1. 2019 die Eignung zur Verbindung und der **maßgebliche Tag `d`**.
  Der maßgebliche Tag ist **offen**: Die Eignung zur Verbindung ist Voraussetzung der Eintragung (nicht des Alters der Kundmachung); § 81c Abs 1 MSchG setzt die neue Fassung am 14. 1. 2019 in Kraft, § 77f Abs 1 und 2 lässt für vor diesem Tag eingereichte Löschungsanträge die alte Fassung, für Löschungsanträge danach gegen vorher registrierte Marken die neue gelten; für Anmeldungen vor dem 14. 1. 2019 ist nicht geregelt, ob Anmeldung oder Entscheidung zählt. `emb_ausschluss_massgeblicher_tag_daten` zeigt, dass die Lesarten verschiedene Ergebnisse liefern.
  Die Mitteilung der Organisation durch das Internationale Büro und die Zwei-Monats-Frist (Art. 6 ter Abs 3 lit b und Abs 6 PVÜ) sind eine **Auslegung** und stehen nur in `ausgeschlossenNachLitCUndPvue`.
* **‚Zuletzt geändert durch‘ (Hinweis):** Bei 42 Kundmachungen nennt der Text die jüngste Änderung des Markenschutzgesetzes vor dem Tag der Kundmachung; **BGBl. II Nr. 29/2007** (ausgegeben am 7. 2. 2007) nennt noch BGBl. I Nr. 151/2005, obwohl BGBl. I Nr. 96/2006 (ausgegeben am 23. 6. 2006) das Markenschutzgesetz seither geändert hat (`nein`; ein Hinweis, kein Verstoß:
  die Bezeichnung ‚zuletzt geändert‘ im Eingang hat keine eigene Rechtswirkung).
* **Kurztitel und Wortlaut (Hinweis):** Bei 41 Kundmachungen nennt der Kurztitel dieselben Güter wie der Wortlaut; **BGBl. II Nr. 98/1998** (International Office of Epizootics: der Wortlaut nennt außerdem die Fahne, im Plural ‚die Namen und Abkürzungen‘) und **BGBl. II Nr. 196/1998** (der Kurztitel beginnt mit dem Namen, der Wortlaut mit dem Emblem) weichen ab;
  maßgeblich ist der Wortlaut. Der Langtitel nennt bei allen 43 dieselben Gegenstände wie der Wortlaut. Weitere Widersprüche zwischen Kurztitel (Schreibweise der Organisation) und Wortlaut, die kein Satz prüft, stehen im Bericht.
* **Abkürzung (Hinweis):** Bei 22 der 43 Kundmachungen, die ‚die Abkürzung‘ schützen, steht die Abkürzung in Klammern im Text, bei 21 nicht: Der Text verweist nur auf das Markenregister. Welche Abkürzung geschützt ist, geht aus diesen Kundmachungen allein nicht hervor.
* **Abkürzung eindeutig (Hinweis, kein Rechtssatz):** In der Gruppe gehört jede genannte Abkürzung (24 Abkürzungen in 23 Kundmachungen) nur einer Organisation; die 47 Organisationen sind verschieden. Der Hinweis gilt nur für die Gruppe: dieselbe Organisation hat teils weitere Kundmachungen außerhalb (OECD, Europäische Zentralbank und andere).
* **‚Neues‘ Emblem (Hinweis):** BGBl. II Nr. 389/2009 (Europäische Zentralbank) spricht vom ‚neuen‘ Emblem; die frühere Kundmachung derselben Organisation, **BGBl. II Nr. 337/2005** (ausgegeben am 18. 10. 2005, Name, Abkürzung und Emblem der Europäischen Zentralbank), ist seit 1. 12. 2009 außer Kraft und deshalb nicht in der Gruppe (`nein`).
* **Ressort:** Alle 43 nennen eine der zwei Bezeichnungen des kundmachenden Ressorts (‚wirtschaftliche Angelegenheiten‘ 1998, danach ‚Verkehr, Innovation und Technologie‘) und eine der zwei des Ressorts, mit dem Einvernehmen besteht (‚auswärtige Angelegenheiten‘ bis 2007, ‚europäische und internationale Angelegenheiten‘ ab 2008), in der Reihenfolge der Zeit.
* **Lücke:** Die Gruppe führt nur die 43 geltenden Kundmachungen mit Kurztitel ‚Name, Abkürzung …‘ am Anfang. Im konsolidierten Bundesrecht beginnen 158 Kundmachungen (Typ K) mit Name, Namen, Abkürzung, Abkürzungen, Emblem, Embleme, Fahne oder Flagge; 43 davon sind die Gruppe, 115 stehen außerhalb (‚Emblem – …‘, ‚Name und Emblem …‘, ‚Wappen …‘, ‚Fahne …‘; ein Teil davon im Bundesgesetzblatt vor 1997).
  Zwei Kundmachungen, die zunächst als ‚nur im Bundesgesetzblatt‘ gezählt waren, stehen im konsolidierten Bestand unter anderem Kurztitel (BGBl. II Nr. 94/1998, Nr. 32/2007); BGBl. II Nr. 337/2005 passt zur Regel und ist seit 1. 12. 2009 außer Kraft. Ob es Kundmachungen gibt, die **nur** im authentischen Bundesgesetzblatt stehen, ist nicht gezeigt. Die Zahlen und die Liste stehen im Bericht; sie gehören nicht zur Gruppe und stehen nicht in den Daten.

## Nicht modelliert

* Die Zuständigkeit der Bundesminister nach dem Bundesministeriengesetz 1986 und das Einvernehmen (Wortlaut, nicht geprüft).
* Die Mitteilung der Organisation an das Internationale Büro und ihr Datum, die Beschreibung des Emblems und die Zugehörigkeit der Organisation zu den Mitgliedsländern des Pariser Verbandes: in keiner Kundmachung, Eingaben von `ausgeschlossenNachLitC` und `ausgeschlossenNachLitCUndPvue`.
* Der Inhalt des Markenregisters (welche Zeichen dort aufliegen).
* Das Verbot der Benutzung (§ 6 Abs 1 MSchG): Es betrifft nach dem Wortlaut ‚die im § 4 Abs. 1 Z 1 lit. c genannten Zeichen‘, gilt also für die 42 Kundmachungen nach lit c ohne weiteres (ob es verletzt ist, ist keine Frage dieser Gruppe). Bei der Kundmachung nach § 6 Abs 2 (BGBl. II Nr. 344/2005, Ecuadorianisches Institut für geistiges Eigentum) verlangt § 6 Abs 2 für ausländische staatliche Hoheitszeichen eine zwischenstaatliche Vereinbarung oder Gegenseitigkeit; ob sie besteht, ist **nicht modelliert**, ebenso nicht, ob das Zeichen auch nach § 4 Abs 1 Z 1 lit a ausgeschlossen ist.
* Die Kundmachungen außerhalb der Gruppe (siehe ‚Lücke‘).
* Der Inhalt der Felder Kurztitel, Dokumentnummer und Gesetzesnummer einer Kundmachung: kein Satz prüft sie (nur auf Doppelungen); eine Änderung an ihnen fängt allein `python3 tools/gruppen_formal.py --pruefen` im Vergleich mit dem RIS.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 43 Kundmachungen zum Schutz von Namen und Emblemen internationaler Organisationen (BGBl. II 1998 bis 2012): Beginn der Rechtsverbindlichkeit (§ 4 BGBlG 1996, § 11 BGBlG 2004), Teil II (§ 2 Abs 3 BGBlG 1996, § 4 Abs 2 BGBlG 2004), Eingang (§ 4 Abs 1 Z 1 lit c, § 6 Abs 2 MSchG), Ausschluss von der Registrierung nach lit c (dreiwertig mit Eingaben, auch Auslegung der Pariser Verbandsübereinkunft) und Hinweise zum Text (Kurztitel, Langtitel, Abkürzung) als Sätze über die ganze Liste | `emb_inkraft_stimmt_daten`, `emb_teil_passt_daten`, `emb_grundlage_passt_daten`, `emb_einsicht_verlautbart_daten`, `emb_ausschluss_daten`, `emb_ausschluss_massgeblicher_tag_daten`, `emb_abkuerzung_genannt_daten`, `emb_langtitel_passt_daten`, `emb_ressort_folgt_daten`

namespace AustrianLawLean.Gruppen.Embleme

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Fundstellen der Kundmachungen, bei denen die Prüfung `p` das Ergebnis `w` hat (in der Reihenfolge der Daten). -/
def stellen (l : List Kundmachung) (p : Kundmachung → Wertung) (w : Wertung) : List Bgbl :=
  (l.filter fun k => p k == w).map (·.fundstelle)

/-- Die Zeichenkette als Zahl (jedes Zeichen als Ziffer zur Basis 1114112, ohne Ziffer 0): verschiedene Zeichenketten haben verschiedene Zahlen. -/
def zahl (s : String) : Nat := s.toList.foldl (fun h c => h * 1114112 + c.toNat + 1) 0

/-- In eine aufsteigend geordnete Liste von Zahlen einfügen. -/
def einfuegen (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: r => if x ≤ y then x :: y :: r else y :: einfuegen x r

/-- Aufsteigend ordnen. -/
def ordne : List Nat → List Nat
  | [] => []
  | x :: r => einfuegen x (ordne r)

/-- Keine Zahl kommt zweimal vor (in der geordneten Liste stehen gleiche Zahlen nebeneinander). -/
def ohneDoppelteZahlen (l : List Nat) : Bool :=
  let o := ordne l
  (o.zip (o.drop 1)).all fun (a, b) => a != b

/-- Keine Zeichenkette kommt zweimal vor. -/
def ohneDoppelte (l : List String) : Bool := ohneDoppelteZahlen (l.map zahl)

/-- Die Fundstelle als Zahl: Nummer und Jahr, dazu der Teil; verschiedene Fundstellen haben verschiedene Zahlen. -/
def fundZahl (b : Bgbl) : Nat := (b.nr + 100000 * b.jahr) * 10 + (match b.teil with | .alt => 0 | .i => 1 | .ii => 2 | .iii => 3)

/-- Eine Fundstelle im Bundesgesetzblatt vor 1997 (‚BGBl. Nr. 414/1994‘). -/
def alt (nr jahr : Nat) : Bgbl := ⟨BglTeil.alt, nr, jahr⟩

/-- Eine Fundstelle im Bundesgesetzblatt III (‚BGBl. III Nr. 12/1999‘). -/
def drei (nr jahr : Nat) : Bgbl := ⟨BglTeil.iii, nr, jahr⟩

/-- Eine Fundstelle im Bundesgesetzblatt I (‚BGBl. I Nr. 191/1999‘). -/
def eins (nr jahr : Nat) : Bgbl := ⟨BglTeil.i, nr, jahr⟩

/-- Eine Fundstelle im Bundesgesetzblatt II (‚BGBl. II Nr. 77/1998‘). -/
def zwei (nr jahr : Nat) : Bgbl := ⟨BglTeil.ii, nr, jahr⟩

/-- Eine Kundmachung mit `f` verändern, wo die Fundstelle `s` stimmt. -/
def aendere (s : Bgbl) (f : Kundmachung → Kundmachung) (l : List Kundmachung) : List Kundmachung :=
  l.map fun k => if k.fundstelle == s then f k else k

/-- Eine erfundene Kundmachung für Gegenproben (nicht aus dem RIS): BGBl. II Nr. 100/2000, ausgegeben am 4. 8. 2000, in Kraft am 5. 8. 2000, Ausschluss nach § 4 Abs 1 Z 1 lit c, zuletzt geändert durch BGBl. I Nr. 191/1999, eine Organisation mit Name, Abkürzung (in Klammern genannt) und Emblem. -/
def muster : Kundmachung :=
  { titel := "Name, Abkürzung und Emblem - Muster", fundstelle := zwei 100 2000, gesetzesnummer := "1", nor := "N0", nor1 := some "N1",
    ausgabe := some ⟨2000, 8, 4⟩, ausgabeBeleg := some .bgblPdf, inkraft := ⟨2000, 8, 5⟩,
    stelle := some "Verkehr, Innovation und Technologie", einvernehmen := some "auswärtige Angelegenheiten", eingang := some ⟨4, 1, some 1, some "c"⟩,
    wirkung := some .ausschluss, geaendertDurch := [eins 191 1999], einsicht := some "im Markenregister aufliegen",
    gegenstaende := [⟨"Musterorganisation (MO)", some "MO", [⟨.name, false, false⟩, ⟨.abkuerzung, false, false⟩, ⟨.emblem, false, false⟩], []⟩],
    langtitel := [⟨"Musterorganisation (MO)", some "MO", [⟨.name, false, false⟩, ⟨.abkuerzung, false, false⟩, ⟨.emblem, false, false⟩], []⟩],
    kurztitelGueter := [.name, .abkuerzung, .emblem], fussnote := [] }

/-- Die Kundmachung mit dieser Fundstelle (die erste der Daten; `muster`, wo keine). -/
def vo (s : Bgbl) : Kundmachung := (daten.find? (·.fundstelle == s)).getD muster

/-- Die erste Organisation der Kundmachung (wörtlich; leer, wo keine gelesen ist). -/
def ersteOrganisation (k : Kundmachung) : String := (k.gegenstaende.head?.map (·.organisation)).getD ""

/-- Das Zeichen ‚Name der ersten Organisation der Kundmachung‘ mit den Eingaben `ausschliesslich` (`a`), `mitgliedPariser` (`m`), `verbindung` (`v`) und `mitgeteiltSeitZweiMonaten` (`p`). -/
def zeichenName (a m v p : Wertung) (k : Kundmachung) : Zeichen := ⟨ersteOrganisation k, .name, a, m, v, p⟩

/-- Die Organisationen der Gegenstände in der Reihenfolge der Daten (47). -/
def organisationen (l : List Kundmachung) : List String := l.flatMap (·.gegenstaende.map (·.organisation))

/-- Die fünf Güter. -/
def alleGueter : List Gut := [.name, .abkuerzung, .emblem, .fahne, .flagge]

/-- Alle Paare aus Kundmachung, Organisation ihrer Gegenstände und Gut (die Kundmachung nennt das Gut oder nicht). -/
def organisationGutPaare (l : List Kundmachung) : List (Kundmachung × String × Gut) :=
  l.flatMap fun k => (k.gegenstaende.map (·.organisation)).flatMap fun o => alleGueter.map fun g => (k, o, g)

/-! ## Bestand und Fassungen -/

/-- **Bestand (Zählsatz, ohne eigenen Rechtswert; als Ratsche):** 43 Kundmachungen, alle im Teil II; 42 mit der Wirkung ‚Ausschluss‘, eine mit der Wirkung ‚Verbot‘; 27 mit Art. 1 neben dem Kopf; 19 Ausgabetage aus dem gedruckten Stück, 24 aus ‚BGBl. authentisch‘; 47 Gegenstände (drei Kundmachungen
nennen mehrere Organisationen: BGBl. II Nr. 402/2002 drei, Nr. 29/2007 und Nr. 106/2003 je zwei); Gesetzesnummer, Dokumentnummern, Fundstelle und Kurztitel kommen nicht doppelt vor. Die Zahl ändert sich mit jedem Datenstand des RIS. -/
theorem emb_bestand_zaehlt :
    daten.length = 43 ∧
    (daten.filter fun k => k.wirkung == some .ausschluss).length = 42 ∧ (daten.filter fun k => k.wirkung == some .verbot).length = 1 ∧
    (daten.filter fun k => k.fundstelle.teil == BglTeil.ii).length = 43 ∧ (daten.filter fun k => k.nor1.isSome).length = 27 ∧
    (daten.filter fun k => k.ausgabeBeleg == some .bgblPdf).length = 19 ∧ (daten.filter fun k => k.ausgabeBeleg == some .bgblAuth).length = 24 ∧
    (daten.filter fun k => k.ausgabe.isSome).length = 43 ∧
    (daten.map (·.gegenstaende.length)).foldl (· + ·) 0 = 47 ∧ (daten.filter fun k => k.gegenstaende.length > 1).map (·.fundstelle) = [zwei 402 2002, zwei 106 2003, zwei 29 2007] ∧
    ohneDoppelte (daten.map (·.gesetzesnummer)) = true ∧ ohneDoppelte (daten.map (·.nor)) = true ∧ ohneDoppelte (daten.filterMap (·.nor1)) = true ∧
    ohneDoppelteZahlen (daten.map (fundZahl ·.fundstelle)) = true ∧ ohneDoppelte (daten.map (·.titel)) = true := by decide +kernel

/-- **Fassungen der Rechtsgrundlagen (Belege):** Die sieben Fassungen von § 2 des Bundesgesetzblattes 1996 beziehungsweise § 4 BGBlG 2004, die zwei von § 4 und § 11, die je drei von § 4 und § 6 MSchG schließen lückenlos aneinander; die Ketten beginnen am 1. 1. 1997 (Teilung des Bundesgesetzblatts; bei § 6 MSchG am 1. 8. 1977, bei § 4 MSchG
am 1. 1. 1996). Die Teilung beginnt mit der ersten, das Bundesgesetzblattgesetz 2004 mit der vierten Fassung von `kundmachung` (1. 1. 2004), die Fassung von § 4 BGBlG endet am 30. 6. 2013; die Fassungen von § 4 MSchG wechseln am 23. 7. 1999 und am 14. 1. 2019 (`verbindungSeit`). Die Änderungen des Markenschutzgesetzes sind aufsteigend
nach Ausgabetag geordnet und enthalten jede Fundstelle einmal (zehn Bundesgesetze 1993 bis 2009). -/
theorem emb_fassungen_belege :
    rechtsgrundlagen.kundmachung.length = 7 ∧ rechtsgrundlagen.beginn.length = 2 ∧ rechtsgrundlagen.mschg4.length = 3 ∧ rechtsgrundlagen.mschg6.length = 3 ∧
    aneinander rechtsgrundlagen.kundmachung = true ∧ aneinander rechtsgrundlagen.beginn = true ∧ aneinander rechtsgrundlagen.mschg4 = true ∧ aneinander rechtsgrundlagen.mschg6 = true ∧
    (rechtsgrundlagen.kundmachung.head?.map (·.von)) = some teileSeit ∧ (rechtsgrundlagen.beginn.head?.map (·.von)) = some teileSeit ∧
    (rechtsgrundlagen.kundmachung.map (·.von)).getD 3 ⟨0, 0, 0⟩ = bgblg2004Seit ∧ (rechtsgrundlagen.beginn.map (·.von)).getD 1 ⟨0, 0, 0⟩ = bgblg2004Seit ∧
    (rechtsgrundlagen.kundmachung.getLast?.map (·.bis)) = some (some ⟨2013, 6, 30⟩) ∧ (rechtsgrundlagen.beginn.getLast?.map (·.bis)) = some none ∧
    (rechtsgrundlagen.mschg4.map (·.von)) = [⟨1996, 1, 1⟩, ⟨1999, 7, 23⟩, rechtsgrundlagen.verbindungSeit] ∧ rechtsgrundlagen.verbindungSeit = ⟨2019, 1, 14⟩ ∧
    (rechtsgrundlagen.mschg6.map (·.von)) = [⟨1977, 8, 1⟩, ⟨1999, 7, 23⟩, ⟨2002, 1, 1⟩] ∧
    rechtsgrundlagen.aenderungen.length = 10 ∧ ohneDoppelteZahlen (rechtsgrundlagen.aenderungen.map (fundZahl ·.fundstelle)) = true ∧
    ((rechtsgrundlagen.aenderungen.zip (rechtsgrundlagen.aenderungen.drop 1)).all fun (a, b) => Datum.lt a.ausgabe b.ausgabe) = true := by decide +kernel

/-! ## Rechtssätze -/

/-- **Rechtssatz (Inkrafttreten nach § 4 Abs 1 des Bundesgesetzblattes 1996 und § 11 Abs 1 BGBlG 2004):** Alle 43 Kundmachungen treten laut RIS am Folgetag des Ausgabetags in Kraft (`ja`); ein `nein` oder `offen` kommt nicht vor. Der Satz gilt für Ausgabetage ab 1. 1. 1997 (die Fassung von § 4 muss im RIS stehen).
**Annahme:** Die Kundmachung hat rechtsverbindlichen Inhalt (§ 4 Abs 1 gilt nur, ‚soweit … rechtsverbindende Kraft zukommt‘). -/
theorem emb_inkraft_stimmt_daten :
    zaehle daten (inkraftStimmt rechtsgrundlagen) ja = 43 ∧ zaehle daten (inkraftStimmt rechtsgrundlagen) nein = 0 ∧ zaehle daten (inkraftStimmt rechtsgrundlagen) offen = 0 := by decide +kernel

/-- **Rechtssatz (Teil des Bundesgesetzblatts):** Alle 43 Kundmachungen stehen im Teil II, wo sonstige Kundmachungen der Bundesminister mit verbindlicher Kraft stehen (§ 2 Abs 3 des Bundesgesetzblattes 1996, § 4 Abs 2 BGBlG 2004); ein `nein` oder `offen` kommt nicht vor. -/
theorem emb_teil_passt_daten :
    zaehle daten (teilPasst rechtsgrundlagen) ja = 43 ∧ zaehle daten (teilPasst rechtsgrundlagen) nein = 0 ∧ zaehle daten (teilPasst rechtsgrundlagen) offen = 0 := by decide +kernel

/-- **Rechtssatz (Grundlage):** Bei allen 43 Kundmachungen nennt der Eingang die Vorschrift, die ihre Wirkung trägt (42 mal § 4 Abs 1 Z 1 lit c mit dem Ausschluss von der Registrierung, einmal, BGBl. II Nr. 344/2005 (IEPI), § 6 Abs 2 mit der Anwendung des Verbots), und die Fassung dieser Vorschrift gilt am Tag der Kundmachung (`ja`); ein `nein` kommt nicht vor. -/
theorem emb_grundlage_passt_daten :
    zaehle daten (grundlagePasst rechtsgrundlagen) ja = 43 ∧ zaehle daten (grundlagePasst rechtsgrundlagen) nein = 0 ∧ zaehle daten (grundlagePasst rechtsgrundlagen) offen = 0 ∧
    (daten.filter fun k => k.eingang == some ⟨4, 1, some 1, some "c"⟩).length = 42 ∧ (daten.filter fun k => k.eingang == some ⟨6, 2, none, none⟩).map (·.fundstelle) = [zwei 344 2005] := by decide +kernel

/-- **Rechtssatz (Verlautbarung der Darstellung, § 6 Abs 2 letzter Satz MSchG):** Alle 43 Kundmachungen nennen, wo das Zeichen zur Einsicht aufliegt (‚im Markenregister des Österreichischen Patentamtes für jedermann zur Einsicht‘), und erfüllen die Vorschrift damit, wenn das Stück keine Darstellung enthält; ob das Stück eine
Darstellung enthält, ist **Eingabe ohne Voreinstellung** (steht nicht im Text des RIS). Mit der Eingabe `nein` (keine Darstellung) sind alle 43 `ja`, mit `ja` und `offen` ebenso. -/
theorem emb_einsicht_verlautbart_daten :
    zaehle daten (einsichtVerlautbart ja) ja = 43 ∧ zaehle daten (einsichtVerlautbart nein) ja = 43 ∧ zaehle daten (einsichtVerlautbart offen) ja = 43 ∧
    zaehle daten (einsichtVerlautbart nein) nein = 0 ∧
    (daten.filter fun k => k.einsicht == some "im Markenregister des Österreichischen Patentamtes für jedermann zur Einsicht aufliegen").length = 43 := by decide +kernel

/-- **Rechtsfolge mit Eingaben (Ausschluss nach § 4 Abs 1 Z 1 lit c MSchG; `nein` heißt ‚nicht nach lit c ausgeschlossen‘, kein Verstoß):** Mit allen Eingaben `ja` ist das Zeichen ‚Name der ersten Organisation‘ am Folgetag der Kundmachung (dem Inkrafttreten) und danach nach lit c ausgeschlossen (`ja`, 42 Kundmachungen), am Tag davor nicht (`nein`: die Kundmachung ist am Ausgabetag kundgemacht, aber noch nicht in Kraft);
bei der Kundmachung nach § 6 Abs 2 (IEPI) ist die Frage `offen`: sie spricht keinen Ausschluss nach lit c aus, sondern ordnet die Anwendung des Verbots nach § 6 Abs 1 an. Fehlt eine Eingabe (`offen`), bleibt das Ergebnis `offen`; ist eine `nein`, ist das Ergebnis `nein`. Die Eingabe `verbindung` zählt erst für Tage ab dem 14. 1. 2019 (`verbindungSeit`): Davor gilt die alte Fassung von lit c, die keine Verbindung verlangt, die Eingabe ist ohne Einfluss;
ab diesem Tag entscheidet sie. Das ist **keine Rückwirkung auf die Kundmachung**, sondern die Fassung am maßgeblichen Tag `d` (siehe `emb_ausschluss_massgeblicher_tag_daten`). Vor dem 1. 1. 1996 (keine Fassung von § 4 im RIS) ist die Frage `offen`. -/
theorem emb_ausschluss_daten :
    let wie := fun (a m v : Wertung) (d : Kundmachung → Datum) (w : Wertung) =>
      zaehle daten (fun k => ausgeschlossenNachLitC (zeichenName a m v ja k) rechtsgrundlagen (d k) k) w
    wie ja ja ja (·.inkraft) ja = 42 ∧ wie ja ja ja (·.inkraft) offen = 1 ∧ wie ja ja ja (fun k => Datum.vortag k.inkraft) nein = 42 ∧ wie ja ja ja (fun k => Datum.vortag k.inkraft) ja = 0 ∧
    wie ja ja nein (fun _ => ⟨2018, 12, 31⟩) ja = 42 ∧ wie ja ja nein (fun _ => ⟨2019, 1, 13⟩) ja = 42 ∧ wie ja ja nein (fun _ => ⟨2019, 1, 14⟩) nein = 42 ∧
    wie ja ja offen (fun _ => ⟨2019, 1, 14⟩) offen = 43 ∧ wie ja ja offen (fun _ => ⟨2019, 1, 13⟩) ja = 42 ∧ wie ja ja ja (fun _ => ⟨2019, 1, 14⟩) ja = 42 ∧
    wie ja offen ja (·.inkraft) offen = 43 ∧ wie offen ja ja (·.inkraft) offen = 43 ∧
    wie nein ja ja (·.inkraft) nein = 42 ∧ wie ja nein ja (·.inkraft) nein = 42 ∧
    wie ja ja ja (fun _ => ⟨1995, 12, 31⟩) offen = 43 ∧ wie ja ja ja (fun _ => ⟨1996, 1, 1⟩) nein = 42 := by decide +kernel

/-- **Rechtsfolge mit Eingaben (Bezug zu den genannten Gütern):** Ein Zeichen ist nur durch eine Kundmachung gedeckt, die das Gut der Organisation nennt. Von den 235 Paaren aus Kundmachung, Organisation ihrer Gegenstände und Gut nennen die Kundmachungen 146; bei den Kundmachungen nach lit c ist das Ergebnis mit allen Eingaben `ja` für die 143 genannten Paare `ja`
und für die 87 nicht genannten `nein`, bei der Kundmachung nach § 6 Abs 2 sind die fünf Paare `offen` (kein Ausschluss nach lit c). Beispiel: BGBl. II Nr. 106/2003 nennt für die Europäische Agentur für Sicherheit und Gesundheitsschutz am Arbeitsplatz Name und Emblem, nicht die Abkürzung: das Zeichen ‚Abkürzung‘ dieser Organisation ist `nein` (nicht durch diese Kundmachung gedeckt), ‚Name‘ und ‚Emblem‘ sind `ja`. -/
theorem emb_ausschluss_gut_daten :
    let z := fun (o : String) (g : Gut) => (⟨o, g, ja, ja, ja, ja⟩ : Zeichen)
    let wie := fun (w : Wertung) => ((organisationGutPaare daten).filter fun (k, o, g) => ausgeschlossenNachLitC (z o g) rechtsgrundlagen k.inkraft k == w).length
    let eu := "Europäischen Agentur für Sicherheit und Gesundheitsschutz am Arbeitsplatz"
    let k106 := vo (zwei 106 2003)
    (organisationGutPaare daten).length = 235 ∧ ((organisationGutPaare daten).filter fun (k, o, g) => nenntGut k o g).length = 146 ∧
    wie ja = 143 ∧ wie nein = 87 ∧ wie offen = 5 ∧
    k106.gegenstaende.map (·.organisation) = ["Europäischen Umweltagentur", eu] ∧
    ausgeschlossenNachLitC (z eu .abkuerzung) rechtsgrundlagen k106.inkraft k106 = nein ∧ ausgeschlossenNachLitC (z eu .name) rechtsgrundlagen k106.inkraft k106 = ja ∧
    ausgeschlossenNachLitC (z eu .emblem) rechtsgrundlagen k106.inkraft k106 = ja ∧ ausgeschlossenNachLitC (z "Europäischen Umweltagentur" .abkuerzung) rechtsgrundlagen k106.inkraft k106 = ja ∧
    ausgeschlossenNachLitC (z "Europäischen Umweltagentur" .fahne) rechtsgrundlagen k106.inkraft k106 = nein ∧ ausgeschlossenNachLitC (z "Andere Organisation" .name) rechtsgrundlagen k106.inkraft k106 = nein := by decide +kernel

/-- **Rechtsfolge mit Eingaben (maßgeblicher Tag; offene Rechtsfrage):** Die Eignung zur Verbindung ist Voraussetzung der **Eintragung**, nicht des Alters der Kundmachung (alle 42 Kundmachungen sind von 1998 bis 2012 ergangen). Die Fassung von § 4 Abs 1 Z 1 lit c gilt ab 14. 1. 2019 (§ 81c Abs 1 MSchG); für vor diesem Tag eingereichte Löschungsanträge bleibt die alte Fassung,
für Löschungsanträge nach diesem Tag gegen vorher registrierte Marken gilt die neue (§ 77f Abs 1 und 2 MSchG). **Offen ist, welcher Tag maßgeblich ist** (Tag der Anmeldung, Tag der Entscheidung oder Tag des Löschungsantrags); `d` ist deshalb Eingabe. Der Satz unterscheidet die Lesarten: Für ein Zeichen, dessen Eintragung zur Verbindung ungeeignet ist (`verbindung` = `nein`), ist es **nach lit c ausgeschlossen** (`ja`), wenn die Anmeldung vor dem 14. 1. 2019 (hier 1. 6. 2018) maßgeblich ist,
und **nicht** ausgeschlossen (`nein`), wenn die Entscheidung nach diesem Tag (hier 1. 3. 2019) oder ein Löschungsantrag nach diesem Tag gegen eine vorher registrierte Marke maßgeblich ist. Ist die Eignung zur Verbindung gegeben (`ja`), sind alle Lesarten `ja`; ist sie offen (`offen`), unterscheiden die Lesarten `ja` und `offen`. -/
theorem emb_ausschluss_massgeblicher_tag_daten :
    let wie := fun (v : Wertung) (d : Datum) (w : Wertung) => zaehle daten (fun k => ausgeschlossenNachLitC (zeichenName ja ja v ja k) rechtsgrundlagen d k) w
    wie nein ⟨2018, 6, 1⟩ ja = 42 ∧ wie nein ⟨2019, 3, 1⟩ nein = 42 ∧ wie nein ⟨2019, 3, 1⟩ ja = 0 ∧ wie nein ⟨2018, 6, 1⟩ nein = 0 ∧
    wie ja ⟨2018, 6, 1⟩ ja = 42 ∧ wie ja ⟨2019, 3, 1⟩ ja = 42 ∧ wie offen ⟨2018, 6, 1⟩ ja = 42 ∧ wie offen ⟨2019, 3, 1⟩ offen = 43 ∧
    rechtsgrundlagen.verbindungSeit = ⟨2019, 1, 14⟩ := by decide +kernel

/-- **Auslegung (Pariser Verbandsübereinkunft; `nein` heißt ‚nach lit c nicht oder nach der Auslegung nicht ausgeschlossen‘):** Der Wortlaut von lit c nennt die Mitteilung der Organisation durch das Internationale Büro und die Zwei-Monats-Frist nicht; Art. 6 ter Abs 3 lit b und Abs 6 PVÜ tun es. `ausgeschlossenNachLitCUndPvue` verlangt sie zusätzlich: Wo lit c nach dem Wortlaut `ja` ergibt
(42 Kundmachungen) und die Mitteilung mit Frist `nein` ist, ergibt die Auslegung `nein`: die Lesarten unterscheiden sich. Mit Mitteilung `ja` stimmen beide überein; ist die Mitteilung `offen`, ist die Auslegung `offen`; wo lit c `nein` ergibt (Tag vor dem Inkrafttreten), bleibt es `nein` (Kleene); bei der Kundmachung nach § 6 Abs 2 ist die Auslegung `offen`. -/
theorem emb_ausschluss_pvue_daten :
    let wo := fun (p : Wertung) (d : Kundmachung → Datum) (w : Wertung) => zaehle daten (fun k => ausgeschlossenNachLitCUndPvue (zeichenName ja ja ja p k) rechtsgrundlagen (d k) k) w
    let wl := fun (d : Kundmachung → Datum) (w : Wertung) => zaehle daten (fun k => ausgeschlossenNachLitC (zeichenName ja ja ja ja k) rechtsgrundlagen (d k) k) w
    wl (·.inkraft) ja = 42 ∧ wo nein (·.inkraft) nein = 42 ∧ wo nein (·.inkraft) ja = 0 ∧ wo ja (·.inkraft) ja = 42 ∧ wo offen (·.inkraft) offen = 43 ∧
    wo ja (fun k => Datum.vortag k.inkraft) nein = 42 ∧ wo offen (fun k => Datum.vortag k.inkraft) nein = 42 ∧
    wo nein (fun k => Datum.vortag k.inkraft) nein = 42 ∧ wo ja (·.inkraft) offen = 1 ∧ wo nein (·.inkraft) offen = 1 := by decide +kernel

/-! ## Hinweise -/

/-- **Hinweis (zuletzt geändert durch):** Bei 42 Kundmachungen nennt der Text die jüngste Änderung des Markenschutzgesetzes vor dem Tag der Kundmachung (`ja`, bis zu zwei Bundesgesetze: BGBl. I Nr. 111/1999 und 191/1999 bei den Kundmachungen 2000 und 2001); **BGBl. II Nr. 29/2007** (Ausgabe am 7. 2. 2007)
nennt BGBl. I Nr. 151/2005, obwohl BGBl. I Nr. 96/2006 (ausgegeben am 23. 6. 2006) das Markenschutzgesetz seither geändert hat (`nein`): ein Hinweis, kein Verstoß (die Angabe hat keine eigene Rechtswirkung). Alle Kundmachungen nennen mindestens eine Änderung (kein `offen`). -/
theorem emb_zuletzt_geaendert_daten :
    zaehle daten (zuletztGeaendertStimmt rechtsgrundlagen) ja = 42 ∧ zaehle daten (zuletztGeaendertStimmt rechtsgrundlagen) nein = 1 ∧ zaehle daten (zuletztGeaendertStimmt rechtsgrundlagen) offen = 0 ∧
    stellen daten (zuletztGeaendertStimmt rechtsgrundlagen) nein = [zwei 29 2007] ∧ (vo (zwei 29 2007)).geaendertDurch = [eins 151 2005] ∧
    (daten.filter fun k => k.geaendertDurch.length > 1).map (·.fundstelle) = [zwei 240 2000, zwei 153 2001, zwei 154 2001, zwei 156 2001] := by decide +kernel

/-- **Hinweis (Kurztitel):** Bei 41 Kundmachungen nennt der Kurztitel dieselben Güter in derselben Reihenfolge wie der Wortlaut (`ja`); BGBl. II Nr. 98/1998 (International Office of Epizootics: der Wortlaut nennt auch die Fahne) und Nr. 196/1998 (Reihenfolge: der Wortlaut beginnt mit dem Emblem) weichen ab (`nein`). Maßgeblich ist der Wortlaut. -/
theorem emb_kurztitel_passt_daten :
    zaehle daten kurztitelPasst ja = 41 ∧ zaehle daten kurztitelPasst nein = 2 ∧ zaehle daten kurztitelPasst offen = 0 ∧
    stellen daten kurztitelPasst nein = [zwei 98 1998, zwei 196 1998] := by decide +kernel

/-- **Hinweis (Langtitel):** Der Langtitel nennt bei allen 43 Kundmachungen dieselben Gegenstände (Organisation und Güter, mit Zahl und ‚neu‘) wie der Wortlaut (`ja`); ein `nein` kommt nicht vor. -/
theorem emb_langtitel_passt_daten :
    zaehle daten langtitelPasst ja = 43 ∧ zaehle daten langtitelPasst nein = 0 ∧ zaehle daten langtitelPasst offen = 0 := by decide +kernel

/-- **Hinweis (Abkürzung):** Bei 22 der 43 Kundmachungen steht die geschützte Abkürzung in Klammern im Text (`ja`: die Kundmachung nennt sie), bei 21 schützt der Text ‚die Abkürzung‘, ohne sie zu nennen (`nein`): sie ist nur über das Markenregister zu finden. Bei keiner Kundmachung fehlt das Gut Abkürzung ganz (`offen` kommt nicht vor). -/
theorem emb_abkuerzung_genannt_daten :
    zaehle daten abkuerzungGenannt ja = 22 ∧ zaehle daten abkuerzungGenannt nein = 21 ∧ zaehle daten abkuerzungGenannt offen = 0 := by decide +kernel

/-- **Hinweis (Abkürzung eindeutig; `nein` ist kein Verstoß, nur auffällig):** In der Gruppe gehört jede Abkürzung, die der Text nennt, nur zu einer Organisation: 23 Kundmachungen nennen mindestens eine Abkürzung (`ja`, zusammen 24 Abkürzungen, alle verschieden), 20 nennen keine (`offen`); ein `nein` (dieselbe Abkürzung für verschiedene Organisationen) kommt nicht vor.
Der Hinweis gilt nur für die Gruppe, nicht für den ganzen Bestand: OECD, Europäische Zentralbank und andere Organisationen haben weitere Kundmachungen außerhalb. -/
theorem emb_abkuerzung_eindeutig_daten :
    zaehle daten (abkuerzungEindeutig daten) ja = 23 ∧ zaehle daten (abkuerzungEindeutig daten) nein = 0 ∧ zaehle daten (abkuerzungEindeutig daten) offen = 20 ∧
    (abkuerzungenMitOrganisation daten).length = 24 := by decide +kernel

/-- **Hinweis (‚neues‘ Emblem):** Nur BGBl. II Nr. 389/2009 (Europäische Zentralbank) spricht von einem ‚neuen‘ Emblem; die frühere Kundmachung derselben Organisation, **BGBl. II Nr. 337/2005** (Name, Abkürzung und Emblem der Europäischen Zentralbank, ausgegeben am 18. 10. 2005), ist seit 1. 12. 2009 außer Kraft und steht deshalb nicht in der Gruppe, die nur den geltenden Bestand führt (`nein`); BGBl. II Nr. 118/2012 (andere Kundmachung zur Europäischen Zentralbank)
gehört nicht zur Gruppe. Die übrigen 42 sind `offen` (kein ‚neues‘ Gut). -/
theorem emb_neues_emblem_daten :
    zaehle daten (neuesEmblemVorgaenger daten) ja = 0 ∧ zaehle daten (neuesEmblemVorgaenger daten) nein = 1 ∧ zaehle daten (neuesEmblemVorgaenger daten) offen = 42 ∧
    stellen daten (neuesEmblemVorgaenger daten) nein = [zwei 389 2009] ∧ (vo (zwei 389 2009)).gegenstaende.map (·.organisation) = ["Europäischen Zentralbank (EZB)"] := by decide +kernel

/-! ## Konsistenz des Bestands -/

/-- **Konsistenz des Bestands (Jahrgang und Beleg):** Der Jahrgang der Fundstelle ist das Jahr des Ausgabetags, und der Beleg des Ausgabetags passt zum Jahr (bis 2003 das gedruckte Stück, ab 2004 ‚BGBl. authentisch‘): bei allen 43. -/
theorem emb_jahrgang_beleg_daten :
    zaehle daten jahrgangPasst ja = 43 ∧ zaehle daten jahrgangPasst nein = 0 ∧ zaehle daten belegPasst ja = 43 ∧ zaehle daten belegPasst nein = 0 ∧ zaehle daten belegPasst offen = 0 := by decide +kernel

/-- **Konsistenz des Bestands (Reihenfolge der Ausgabetage):** Im selben Jahrgang folgen die Ausgabetage der Nummernfolge (alle 43; kein Stück mit kleinerer Nummer ist später ausgegeben). -/
theorem emb_ausgabe_folgt_daten :
    zaehle daten (ausgabeFolgtNummer daten) ja = 43 ∧ zaehle daten (ausgabeFolgtNummer daten) nein = 0 ∧ zaehle daten (ausgabeFolgtNummer daten) offen = 0 := by decide +kernel

/-- **Konsistenz des Bestands (Fußnote):** Die einzige Kundmachung mit Fußnote, BGBl. II Nr. 153/2001 (‚Kundgemacht in BGBl. Nr. 414/1994 in der Fassung BGBl. III Nr. 12/1999‘), nennt nur ältere Fundstellen (`ja`); die übrigen 42 sind `offen`. -/
theorem emb_fussnote_aelter_daten :
    zaehle daten fussnoteAelter ja = 1 ∧ zaehle daten fussnoteAelter nein = 0 ∧ zaehle daten fussnoteAelter offen = 42 ∧
    (daten.filter fun k => !k.fussnote.isEmpty).map (·.fundstelle) = [zwei 153 2001] ∧ (vo (zwei 153 2001)).fussnote = [alt 414 1994, drei 12 1999] := by decide +kernel

/-- **Konsistenz des Bestands (Ressort, keine Rechtsaussage):** Alle 43 nennen bekannte Bezeichnungen des kundmachenden Ressorts (4 ‚wirtschaftliche Angelegenheiten‘ 1998, 39 ‚Verkehr, Innovation und Technologie‘ ab 2000) und des Ressorts, mit dem Einvernehmen besteht (30 ‚auswärtige Angelegenheiten‘, 13 ‚europäische und internationale
Angelegenheiten‘ ab 2008), in der Reihenfolge der Zeit (`ja`). Die Zuständigkeit nach dem Bundesministeriengesetz ist nicht modelliert. -/
theorem emb_ressort_folgt_daten :
    zaehle daten (ressortFolgt daten) ja = 43 ∧ zaehle daten (ressortFolgt daten) nein = 0 ∧ zaehle daten (ressortFolgt daten) offen = 0 ∧
    (daten.filter fun k => k.stelle == some "wirtschaftliche Angelegenheiten").length = 4 ∧ (daten.filter fun k => k.stelle == some "Verkehr, Innovation und Technologie").length = 39 ∧
    (daten.filter fun k => k.einvernehmen == some "auswärtige Angelegenheiten").length = 30 ∧ (daten.filter fun k => k.einvernehmen == some "europäische und internationale Angelegenheiten").length = 13 := by decide +kernel

/-- **Konsistenz des Bestands (gelesen):** Bei allen 43 sind alle Angaben gelesen, die der Erzeuger lesen soll (kein `none`, kein leerer Gegenstand), und bei allen steht die Regel der Gruppe (Kurztitel beginnt mit ‚Name, Abkürzung‘) und mindestens ein Gut im Kurztitel. -/
theorem emb_gelesen_daten :
    zaehle daten gelesen ja = 43 ∧ zaehle daten gelesen nein = 0 ∧
    (daten.filter fun k => k.titel.startsWith "Name, Abkürzung" && !k.kurztitelGueter.isEmpty).length = 43 := by decide +kernel

/-- Die wörtlichen Angaben der Liste `l`, die kein anderer Satz prüft: Organisationen (47, wörtlich, alle verschieden), genannte Abkürzungen (24, alle verschieden), Sprachen (vier Kundmachungen), Kundmachungen mit Mehrzahl, Zahl der Güter je Art, Zahl der ‚neuen‘ Güter. -/
def felderStand (l : List Kundmachung) : Bool :=
  decide (
    organisationen l = ["Internationalen Organisation für Migration", "International Office of Epizootics", "Southern Common Market (MERCOSUR)", "European Agency for the Evaluation of Medicinal Products", "Nordischen Investitionsbank", "Rahmenübereinkommens der Vereinten Nationen über Klimaänderungen (New York, 1992)", "Latin American Integration Association", "Pan-Amerikanischen Gesundheitsorganisation", "Organisation for Joint Armament Co-operation", "Interparlamentarischen Union", "Organisation für Wirtschaftliche Zusammenarbeit und Entwicklung (OECD)", "Internationalen Energie - Agentur", "OECD Nuklear - Energie Agentur", "Organisation für Sicherheit und Zusammenarbeit in Europa", "Organisation for the Harmonisation of Business Law in Africa (OHADA)", "vorbereitenden Kommission für die Organisation des Vertrages über das umfassende Verbot von Nuklearversuchen", "karibischen Gemeinschaft", "Europäischen Umweltagentur", "Europäischen Agentur für Sicherheit und Gesundheitsschutz am Arbeitsplatz", "Organization of the Black Sea Economic Cooperation (BSEC)", "North Atlantic Salmon Conservation Organization (NASCO)", "South Asian Association for Regional Cooperation (SAARC)", "United Nations Population Fund (UNFPA)", "Vereinigung Südostasiatischer Staaten (ASEAN)", "Europäischen Investitionsfonds", "internationalen Instituts für die Vereinheitlichung des Privatrechts (UNIDROIT)", "\u201EBlack Sea Trade and Development Bank\u201C (BSTDB)", "ecuadorianischen Instituts für geistiges Eigentum (IEPI)", "Afrikanischen Union (AU)", "Neuen Partnerschaft für Afrikas Entwicklung (NEPAD)", "Internationalen Strafgerichtshofs (ICC)", "Internationalen Entwicklungsrechtsorganisation (IDLO)", "Übereinkommens zum Schutz der Alpen (Alpenkonvention)", "Übereinkommens der Vereinten Nationen zur Bekämpfung der Wüstenbildung in den von Dürre und/oder Wüstenbildung schwer betroffenen Ländern, insbesondere in Afrika (UNCCD)", "Europäischen Zentrums für die Prävention und Kontrolle von Krankheiten", "Benelux – Amtes für geistiges Eigentum", "Zentralbank der Westafrikanischen Staaten (BCEAO)", "Europäischen Behörde für Lebensmittelsicherheit (EFSA)", "Internationalen Transport Forums (ITF)", "Europäischen Zentralbank (EZB)", "\u201ENordic Patent Institute\u201C (NPI)", "Abkommens zur Erhaltung der Kleinwale in der Nord- und Ostsee, des Nordostatlantiks und der Irischen See (ASCOBANS)", "Entwicklungsbank des Europarats (CEB)", "EUCLID Universität", "WHO – Rahmenübereinkommens zur Eindämmung des Tabakkonsums", "Weltpostvereins (UPU)", "Europäischen Waldinstituts"] ∧
    ohneDoppelte (organisationen l) = true ∧ ohneDoppelte (l.flatMap (·.gegenstaende.filterMap (·.abkuerzung))) = true ∧
    l.flatMap (·.gegenstaende.filterMap (·.abkuerzung)) = ["MERCOSUR", "OECD", "OHADA", "BSEC", "NASCO", "SAARC", "UNFPA", "ASEAN", "UNIDROIT", "BSTDB", "IEPI", "AU", "NEPAD", "ICC", "IDLO", "UNCCD", "BCEAO", "EFSA", "ITF", "EZB", "NPI", "ASCOBANS", "CEB", "UPU"] ∧
    (l.filter fun k => k.gegenstaende.any (·.sprachen != [])).map (fun k => (k.fundstelle, k.gegenstaende.map (·.sprachen))) =
      [(zwei 77 1998, [["Englisch", "Französisch", "Spanisch"]]), (zwei 194 1998, [["Spanisch", "Portugiesisch"]]),
       (zwei 240 2000, [["Englisch", "Schwedisch", "Finnisch", "Norwegisch", "Dänisch", "Isländisch"]]), (zwei 156 2001, [["Englisch", "Spanisch", "Französisch", "Portugiesisch"]])] ∧
    (l.filter fun k => k.gegenstaende.any (·.gueter.any (·.mehrere))).map (·.fundstelle) = [zwei 98 1998, zwei 339 2005, zwei 341 2005, zwei 29 2007, zwei 180 2007, zwei 333 2008, zwei 392 2009, zwei 119 2012] ∧
    (l.flatMap (·.gegenstaende.flatMap (·.gueter.map (·.gut)))).length = 146 ∧
    [Gut.name, .abkuerzung, .emblem, .fahne, .flagge].map (fun g => (l.flatMap (·.gegenstaende.flatMap (·.gueter.filter (·.gut == g)))).length) = [47, 46, 47, 5, 1] ∧
    (l.flatMap (·.gegenstaende.flatMap (·.gueter.filter (·.neu)))).length = 1)

/-- **Ratsche (wörtliche Angaben; kein Rechtssatz):** Die Organisationen (47, wörtlich, mit der Beugung des Textes, alle verschieden), die Sprachen (vier Kundmachungen), die genannten Abkürzungen (24, alle verschieden) und die Zahl der Güter je Art halten den Stand der Daten fest; kein anderer Satz prüft sie. Sie fallen mit jeder Änderung dieser Felder
(auch des Namens einer Organisation, der in `gegenstaende` und im Langtitel gleich verändert wird). -/
theorem emb_felder_zaehlt : felderStand daten = true := by decide +kernel

/-! ## Gegenproben (erfundene Kundmachungen) -/

/-- Eine Fassung für Gegenproben (nicht aus dem RIS). -/
def fa (von : Datum) (bis : Option Datum) : Fassung := ⟨"N", von, bis⟩

/-- Fassungen: Eine Fassung gilt vom ersten bis zum letzten Tag einschließlich (`fassungAm`); die Kette ist nur lückenlos, wenn jede am Tag vor dem Beginn der nächsten endet (`aneinander`: Lücke, Überschneidung und fehlendes Ende der mittleren Fassung sind `false`). Die echten Ketten schalten an den Grenzen um (1. 1. 2004, 23. 7. 1999, 14. 1. 2019). -/
theorem emb_fassungen_gegenproben :
    let k := rechtsgrundlagen.kundmachung
    (fassungAm k ⟨1996, 12, 31⟩).map (·.nor) = none ∧ (fassungAm k ⟨1997, 1, 1⟩).map (·.nor) = some "NOR12015589" ∧ (fassungAm k ⟨1998, 1, 30⟩).map (·.nor) = some "NOR12015589" ∧
    (fassungAm k ⟨1998, 1, 31⟩).map (·.nor) = some "NOR12016978" ∧ (fassungAm k ⟨2003, 12, 31⟩).map (·.nor) = some "NOR40018124" ∧ (fassungAm k ⟨2004, 1, 1⟩).map (·.nor) = some "NOR40045907" ∧
    (fassungAm k ⟨2013, 6, 30⟩).map (·.nor) = some "NOR40140121" ∧ (fassungAm k ⟨2013, 7, 1⟩).map (·.nor) = none ∧
    (fassungAm rechtsgrundlagen.mschg4 ⟨1999, 7, 22⟩).map (·.nor) = some "NOR12041053" ∧ (fassungAm rechtsgrundlagen.mschg4 ⟨1999, 7, 23⟩).map (·.nor) = some "NOR12041054" ∧
    (fassungAm rechtsgrundlagen.mschg4 ⟨2019, 1, 13⟩).map (·.nor) = some "NOR12041054" ∧ (fassungAm rechtsgrundlagen.mschg4 ⟨2019, 1, 14⟩).map (·.nor) = some "NOR40209563" ∧
    (fassungAm rechtsgrundlagen.mschg4 ⟨1995, 12, 31⟩).map (·.nor) = none ∧ (fassungAm rechtsgrundlagen.mschg6 ⟨1977, 7, 31⟩).map (·.nor) = none ∧ (fassungAm rechtsgrundlagen.mschg6 ⟨1977, 8, 1⟩).map (·.nor) = some "NOR12028526" ∧
    (fassungAm rechtsgrundlagen.beginn ⟨2003, 12, 31⟩).map (·.nor) = some "NOR12015591" ∧ (fassungAm rechtsgrundlagen.beginn ⟨2004, 1, 1⟩).map (·.nor) = some "NOR40045914" ∧
    aneinander [fa ⟨1, 1, 1⟩ (some ⟨1, 1, 31⟩), fa ⟨1, 2, 1⟩ none] = true ∧ aneinander [fa ⟨1, 1, 1⟩ (some ⟨1, 1, 30⟩), fa ⟨1, 2, 1⟩ none] = false ∧
    aneinander [fa ⟨1, 1, 1⟩ (some ⟨1, 2, 1⟩), fa ⟨1, 2, 1⟩ none] = false ∧ aneinander [fa ⟨1, 1, 1⟩ none, fa ⟨1, 2, 1⟩ none] = false ∧ aneinander [] = true ∧ aneinander [fa ⟨1, 1, 1⟩ none] = true := by decide +kernel

/-- Inkrafttreten: Die Kundmachung tritt am Folgetag der Ausgabe in Kraft (`ja`), am Ausgabetag oder später als der Folgetag nicht (`nein`); die Grenzen der Fassungen von § 4 und § 11 (1. 1. 1997, 1. 1. 2004) schalten um, vor dem 1. 1. 1997 ist der Satz `offen` (keine Fassung); ohne Ausgabetag `offen`. -/
theorem emb_inkraft_gegenproben :
    let ab := fun (a : Datum) (i : Datum) => inkraftStimmt rechtsgrundlagen { muster with ausgabe := some a, inkraft := i }
    inkraftStimmt rechtsgrundlagen muster = ja ∧
    ab ⟨2000, 8, 4⟩ ⟨2000, 8, 4⟩ = nein ∧ ab ⟨2000, 8, 4⟩ ⟨2000, 8, 6⟩ = nein ∧ ab ⟨2004, 12, 31⟩ ⟨2005, 1, 1⟩ = ja ∧ ab ⟨2004, 2, 29⟩ ⟨2004, 3, 1⟩ = ja ∧
    ab ⟨2003, 12, 31⟩ ⟨2004, 1, 1⟩ = ja ∧ ab ⟨2003, 12, 31⟩ ⟨2004, 1, 2⟩ = nein ∧ ab ⟨1997, 1, 1⟩ ⟨1997, 1, 2⟩ = ja ∧ ab ⟨1996, 12, 31⟩ ⟨1997, 1, 1⟩ = offen ∧
    inkraftStimmt rechtsgrundlagen { muster with ausgabe := none } = offen := by decide +kernel

/-- Teil und Jahrgang: Nur der Teil II passt (`ja`); Teil I, III und das ungeteilte Bundesgesetzblatt sind `nein`; vor dem 1. 1. 1997 und nach dem Ende der letzten erfassten Fassung (30. 6. 2013) `offen` (keine Fassung); ohne Ausgabetag `offen`. Der Jahrgang muss das Jahr des Ausgabetags sein,
der Beleg gehört zum Jahr (gedruckt bis 2003, ‚BGBl. authentisch‘ ab 2004). -/
theorem emb_teil_gegenproben :
    let am := fun (t : BglTeil) (a : Datum) => teilPasst rechtsgrundlagen { muster with fundstelle := ⟨t, 1, a.jahr⟩, ausgabe := some a }
    teilPasst rechtsgrundlagen muster = ja ∧ am .ii ⟨1997, 1, 1⟩ = ja ∧ am .ii ⟨1996, 12, 31⟩ = offen ∧ am .ii ⟨2013, 6, 30⟩ = ja ∧ am .ii ⟨2013, 7, 1⟩ = offen ∧
    am .ii ⟨2003, 12, 31⟩ = ja ∧ am .ii ⟨2004, 1, 1⟩ = ja ∧ am .i ⟨2000, 1, 1⟩ = nein ∧ am .iii ⟨2000, 1, 1⟩ = nein ∧ am .alt ⟨2000, 1, 1⟩ = nein ∧
    teilPasst rechtsgrundlagen { muster with ausgabe := none } = offen ∧
    jahrgangPasst muster = ja ∧ jahrgangPasst { muster with fundstelle := zwei 100 1999 } = nein ∧ jahrgangPasst { muster with ausgabe := none } = offen ∧
    belegPasst muster = ja ∧ belegPasst { muster with ausgabeBeleg := some .bgblAuth } = nein ∧ belegPasst { muster with ausgabeBeleg := none } = offen ∧
    belegPasst { muster with fundstelle := zwei 100 2004, ausgabeBeleg := some .bgblAuth } = ja ∧ belegPasst { muster with fundstelle := zwei 100 2004 } = nein ∧
    belegPasst { muster with fundstelle := zwei 100 2003, ausgabeBeleg := some .bgblAuth } = nein ∧ belegPasst { muster with fundstelle := zwei 100 2003 } = ja := by decide +kernel

/-- Grundlage: Der Eingang ‚§ 4 Abs 1 Z 1 lit c‘ passt zur Wirkung ‚Ausschluss‘, ‚§ 6 Abs 2‘ zum ‚Verbot‘ (`ja`); jede Abweichung in Paragraph, Absatz, Ziffer oder Litera und die jeweils andere Wirkung sind `nein`; ohne Eingang, Wirkung oder Ausgabetag oder ohne Fassung am Tag (vor dem 1. 1. 1996 bei § 4, vor
dem 1. 8. 1977 bei § 6) ist der Satz `offen`; die Wechsel der Fassungen (22./23. 7. 1999, 31. 12. 2001) ändern nichts. -/
theorem emb_grundlage_gegenproben :
    let lit := fun (a : Datum) => { muster with ausgabe := some a }
    let eing := fun (e : Eingang) (w : Wirkung) (a : Datum) => grundlagePasst rechtsgrundlagen { muster with eingang := some e, wirkung := some w, ausgabe := some a }
    grundlagePasst rechtsgrundlagen muster = ja ∧
    eing ⟨4, 1, some 1, some "c"⟩ .ausschluss ⟨1996, 1, 1⟩ = ja ∧ eing ⟨4, 1, some 1, some "c"⟩ .ausschluss ⟨1995, 12, 31⟩ = offen ∧ eing ⟨4, 1, some 1, some "c"⟩ .ausschluss ⟨1999, 7, 22⟩ = ja ∧
    eing ⟨4, 1, some 1, some "c"⟩ .ausschluss ⟨1999, 7, 23⟩ = ja ∧ eing ⟨4, 1, some 1, some "c"⟩ .ausschluss ⟨2019, 1, 14⟩ = ja ∧
    eing ⟨6, 2, none, none⟩ .verbot ⟨1977, 8, 1⟩ = ja ∧ eing ⟨6, 2, none, none⟩ .verbot ⟨1977, 7, 31⟩ = offen ∧ eing ⟨6, 2, none, none⟩ .verbot ⟨2001, 12, 31⟩ = ja ∧ eing ⟨6, 2, none, none⟩ .verbot ⟨2002, 1, 1⟩ = ja ∧
    eing ⟨4, 1, some 1, some "b"⟩ .ausschluss ⟨2000, 8, 4⟩ = nein ∧ eing ⟨4, 1, some 2, some "c"⟩ .ausschluss ⟨2000, 8, 4⟩ = nein ∧ eing ⟨4, 1, none, some "c"⟩ .ausschluss ⟨2000, 8, 4⟩ = nein ∧
    eing ⟨4, 1, some 1, none⟩ .ausschluss ⟨2000, 8, 4⟩ = nein ∧ eing ⟨4, 2, some 1, some "c"⟩ .ausschluss ⟨2000, 8, 4⟩ = nein ∧ eing ⟨5, 1, some 1, some "c"⟩ .ausschluss ⟨2000, 8, 4⟩ = nein ∧
    eing ⟨6, 1, none, none⟩ .verbot ⟨2000, 8, 4⟩ = nein ∧ eing ⟨6, 2, some 1, none⟩ .verbot ⟨2000, 8, 4⟩ = nein ∧ eing ⟨6, 2, none, some "c"⟩ .verbot ⟨2000, 8, 4⟩ = nein ∧
    eing ⟨6, 2, none, none⟩ .ausschluss ⟨2000, 8, 4⟩ = nein ∧ eing ⟨4, 1, some 1, some "c"⟩ .verbot ⟨2000, 8, 4⟩ = nein ∧
    grundlagePasst rechtsgrundlagen { muster with eingang := none } = offen ∧ grundlagePasst rechtsgrundlagen { muster with wirkung := none } = offen ∧ grundlagePasst rechtsgrundlagen (lit ⟨2000, 8, 4⟩) = ja := by decide +kernel

/-- Einsicht (mit der Eingabe `darstellung`): Nennt die Kundmachung den Ort der Einsicht, ist der Satz `ja` für jede Eingabe; nennt sie keinen, hängt das Ergebnis von der Eingabe ab (`ja`: Darstellung im Stück; `nein`: Verstoß; `offen`); ohne Eingang `offen`. -/
theorem emb_einsicht_gegenproben :
    einsichtVerlautbart nein muster = ja ∧ einsichtVerlautbart offen muster = ja ∧ einsichtVerlautbart ja muster = ja ∧
    einsichtVerlautbart ja { muster with einsicht := none } = ja ∧ einsichtVerlautbart nein { muster with einsicht := none } = nein ∧ einsichtVerlautbart offen { muster with einsicht := none } = offen ∧
    einsichtVerlautbart nein { muster with eingang := none } = offen := by decide +kernel

/-- Ausschluss nach lit c (Gegenproben): Die Wirkung ‚Verbot‘ und das Fehlen der Wirkung sind `offen` (kein Ausschluss nach lit c); am Tag des Inkrafttretens `ja`, am Vortag `nein`; die Eingabe `verbindung` zählt erst ab `verbindungSeit` (14. 1. 2019); jede der drei Eingaben schaltet um; Kleene: `nein` und `offen` ergeben `nein`; nennt die Kundmachung das Gut der Organisation nicht
(andere Organisation, anderes Gut, kein Gegenstand), `nein` auch bei Eingabe `offen`; fehlt eine Fassung von § 4 am Tag (vor dem 1. 1. 1996), `offen`; verschiebt sich `verbindungSeit`, springt der Satz mit. -/
theorem emb_ausschluss_gegenproben :
    let mo := "Musterorganisation (MO)"
    let w := fun (a m v : Wertung) (d : Datum) => ausgeschlossenNachLitC ⟨mo, .name, a, m, v, ja⟩ rechtsgrundlagen d muster
    let g := fun (gut : Gut) (a : Wertung) => ausgeschlossenNachLitC ⟨mo, gut, a, ja, ja, ja⟩ rechtsgrundlagen ⟨2000, 8, 5⟩ muster
    w ja ja ja ⟨2000, 8, 5⟩ = ja ∧ w ja ja ja ⟨2000, 8, 4⟩ = nein ∧ w ja ja ja ⟨2000, 8, 6⟩ = ja ∧ w ja ja nein ⟨2019, 1, 13⟩ = ja ∧ w ja ja nein ⟨2019, 1, 14⟩ = nein ∧
    w nein ja ja ⟨2000, 8, 5⟩ = nein ∧ w ja nein ja ⟨2000, 8, 5⟩ = nein ∧ w offen ja ja ⟨2000, 8, 5⟩ = offen ∧ w ja offen ja ⟨2000, 8, 5⟩ = offen ∧
    w ja ja offen ⟨2019, 1, 14⟩ = offen ∧ w ja ja offen ⟨2019, 1, 13⟩ = ja ∧ w offen nein ja ⟨2000, 8, 5⟩ = nein ∧ w ja ja ja ⟨1995, 12, 31⟩ = offen ∧
    g .name ja = ja ∧ g .abkuerzung ja = ja ∧ g .emblem ja = ja ∧ g .fahne ja = nein ∧ g .flagge ja = nein ∧ g .fahne offen = nein ∧
    ausgeschlossenNachLitC ⟨"Andere (MO)", .name, ja, ja, ja, ja⟩ rechtsgrundlagen ⟨2000, 8, 5⟩ muster = nein ∧
    ausgeschlossenNachLitC ⟨mo, .name, ja, ja, ja, ja⟩ rechtsgrundlagen ⟨2000, 8, 5⟩ { muster with gegenstaende := [] } = nein ∧
    ausgeschlossenNachLitC ⟨mo, .name, ja, ja, ja, ja⟩ rechtsgrundlagen ⟨2000, 8, 5⟩ { muster with gegenstaende := [⟨mo, none, [⟨.emblem, false, false⟩], []⟩] } = nein ∧
    ausgeschlossenNachLitC ⟨mo, .name, ja, ja, ja, ja⟩ rechtsgrundlagen ⟨2000, 8, 5⟩ { muster with gegenstaende := [⟨"Andere (MO)", none, [⟨.name, false, false⟩], []⟩, ⟨mo, none, [⟨.name, false, false⟩], []⟩] } = ja ∧
    ausgeschlossenNachLitC ⟨mo, .name, ja, ja, ja, ja⟩ rechtsgrundlagen ⟨2000, 8, 5⟩ { muster with wirkung := some .verbot } = offen ∧
    ausgeschlossenNachLitC ⟨mo, .name, ja, ja, ja, ja⟩ rechtsgrundlagen ⟨2000, 8, 5⟩ { muster with wirkung := none } = offen ∧
    ausgeschlossenNachLitC ⟨mo, .name, ja, ja, nein, ja⟩ { rechtsgrundlagen with verbindungSeit := ⟨2020, 1, 1⟩ } ⟨2019, 6, 1⟩ muster = ja ∧
    ausgeschlossenNachLitC ⟨mo, .name, ja, ja, nein, ja⟩ { rechtsgrundlagen with verbindungSeit := ⟨2020, 1, 1⟩ } ⟨2020, 1, 1⟩ muster = nein ∧
    ausgeschlossenNachLitC ⟨mo, .name, ja, ja, ja, ja⟩ { rechtsgrundlagen with mschg4 := [] } ⟨2000, 8, 5⟩ muster = offen := by decide +kernel

/-- Auslegung der Pariser Verbandsübereinkunft (Gegenproben): Die Mitteilung mit Frist schaltet um (`ja`, `nein`, `offen`), wo lit c nach dem Wortlaut `ja` ergibt; wo lit c `nein` ergibt (Tag vor dem Inkrafttreten, Gut nicht genannt), bleibt es `nein` auch bei Eingabe `offen`; bei der Wirkung ‚Verbot‘, ohne Wirkung und ohne Fassung von § 4 am Tag ist die Auslegung `offen`, auch bei Eingabe `nein`. -/
theorem emb_ausschluss_pvue_gegenproben :
    let mo := "Musterorganisation (MO)"
    let pv := fun (p : Wertung) (gut : Gut) (d : Datum) => ausgeschlossenNachLitCUndPvue ⟨mo, gut, ja, ja, ja, p⟩ rechtsgrundlagen d muster
    pv ja .name ⟨2000, 8, 5⟩ = ja ∧ pv nein .name ⟨2000, 8, 5⟩ = nein ∧ pv offen .name ⟨2000, 8, 5⟩ = offen ∧
    pv ja .name ⟨2000, 8, 4⟩ = nein ∧ pv offen .name ⟨2000, 8, 4⟩ = nein ∧ pv ja .fahne ⟨2000, 8, 5⟩ = nein ∧ pv offen .fahne ⟨2000, 8, 5⟩ = nein ∧
    ausgeschlossenNachLitCUndPvue ⟨mo, .name, ja, ja, ja, nein⟩ rechtsgrundlagen ⟨2000, 8, 5⟩ { muster with wirkung := some .verbot } = offen ∧
    ausgeschlossenNachLitCUndPvue ⟨mo, .name, ja, ja, ja, nein⟩ rechtsgrundlagen ⟨2000, 8, 5⟩ { muster with wirkung := none } = offen ∧
    ausgeschlossenNachLitCUndPvue ⟨mo, .name, ja, ja, ja, nein⟩ { rechtsgrundlagen with mschg4 := [] } ⟨2000, 8, 5⟩ muster = offen ∧
    ausgeschlossenNachLitCUndPvue ⟨mo, .name, nein, ja, ja, ja⟩ rechtsgrundlagen ⟨2000, 8, 5⟩ muster = nein := by decide +kernel

/-- Zuletzt geändert: Der Text nennt die jüngste Änderung, die **vor** dem Tag der Kundmachung ausgegeben wurde (`ja`; am selben Tag zählt die Änderung nicht); eine ältere, eine unbekannte oder eine zusätzlich unbekannte Fundstelle ist `nein`; keine Angabe, keine Änderung vor dem Tag und kein Ausgabetag sind `offen`. Bei zwei Änderungen am selben Tag (die Daten haben keine) gilt die zuerst aufgeführte als jüngste; nennt der Text beide, ist das `ja`. -/
theorem emb_zuletzt_gegenproben :
    let z := fun (a : Datum) (g : List Bgbl) => zuletztGeaendertStimmt rechtsgrundlagen { muster with ausgabe := some a, geaendertDurch := g }
    zuletztGeaendertStimmt rechtsgrundlagen muster = ja ∧ z ⟨2000, 8, 4⟩ [eins 111 1999, eins 191 1999] = ja ∧ z ⟨2000, 8, 4⟩ [eins 111 1999] = nein ∧ z ⟨2000, 8, 4⟩ [eins 191 1999, eins 999 2000] = nein ∧
    z ⟨2000, 8, 4⟩ [] = offen ∧ z ⟨1999, 8, 19⟩ [eins 111 1999] = ja ∧ z ⟨1999, 8, 19⟩ [eins 191 1999] = nein ∧ z ⟨1999, 8, 20⟩ [eins 191 1999] = ja ∧
    z ⟨1993, 2, 12⟩ [alt 109 1993] = offen ∧ z ⟨1993, 2, 13⟩ [alt 109 1993] = ja ∧ z ⟨2004, 12, 30⟩ [eins 143 2001] = ja ∧ z ⟨2004, 12, 31⟩ [eins 143 2001] = nein ∧ z ⟨2004, 12, 31⟩ [eins 149 2004] = ja ∧
    let gleich : Rechtsgrundlagen := { rechtsgrundlagen with aenderungen := [⟨eins 1 2000, ⟨2000, 1, 1⟩⟩, ⟨eins 2 2000, ⟨2000, 1, 1⟩⟩] }
    zuletztGeaendertStimmt gleich { muster with geaendertDurch := [eins 1 2000] } = ja ∧ zuletztGeaendertStimmt gleich { muster with geaendertDurch := [eins 2 2000] } = nein ∧
    zuletztGeaendertStimmt gleich { muster with geaendertDurch := [eins 1 2000, eins 2 2000] } = ja ∧
    zuletztGeaendertStimmt rechtsgrundlagen { muster with ausgabe := none } = offen := by decide +kernel

/-- Kurztitel, Langtitel, Abkürzung: Der Kurztitel nennt dieselben Güter in derselben Reihenfolge (`ja`); weniger, mehr oder andere Reihenfolge sind `nein`; ohne Gegenstand `offen`. Der Langtitel nennt dieselben Organisationen und Güter mit Zahl und ‚neu‘ (`ja`), Abweichung in einem davon `nein`, die Sprachen zählen nicht;
ohne Langtitel oder Gegenstand `offen`. Die Abkürzung wird genannt, wo ein Gegenstand sie als Gut hat und in Klammern nennt (`ja`), sonst `nein`; hat kein Gegenstand sie als Gut, `offen`. -/
theorem emb_titel_gegenproben :
    let g := fun (e : List Einzel) (a : Option String) => [Gegenstand.mk "Musterorganisation (MO)" a e []]
    let ein : List Einzel := [⟨.name, false, false⟩, ⟨.abkuerzung, false, false⟩, ⟨.emblem, false, false⟩]
    kurztitelPasst muster = ja ∧ kurztitelPasst { muster with kurztitelGueter := [.name, .abkuerzung] } = nein ∧ kurztitelPasst { muster with kurztitelGueter := [.name, .abkuerzung, .emblem, .fahne] } = nein ∧
    kurztitelPasst { muster with kurztitelGueter := [.emblem, .name, .abkuerzung] } = nein ∧ kurztitelPasst { muster with gegenstaende := [] } = offen ∧
    langtitelPasst muster = ja ∧ langtitelPasst { muster with langtitel := [⟨"Andere (MO)", some "MO", ein, []⟩] } = nein ∧
    langtitelPasst { muster with langtitel := g [⟨.name, false, false⟩, ⟨.abkuerzung, false, false⟩] (some "MO") } = nein ∧
    langtitelPasst { muster with langtitel := g [⟨.name, true, false⟩, ⟨.abkuerzung, false, false⟩, ⟨.emblem, false, false⟩] (some "MO") } = nein ∧
    langtitelPasst { muster with langtitel := g [⟨.name, false, false⟩, ⟨.abkuerzung, false, false⟩, ⟨.emblem, false, true⟩] (some "MO") } = nein ∧
    langtitelPasst { muster with langtitel := [⟨"Musterorganisation (MO)", some "MO", ein, ["Englisch"]⟩] } = ja ∧
    langtitelPasst { muster with langtitel := g ein none } = ja ∧ langtitelPasst { muster with langtitel := [] } = offen ∧ langtitelPasst { muster with gegenstaende := [] } = offen ∧
    abkuerzungGenannt muster = ja ∧ abkuerzungGenannt { muster with gegenstaende := g ein none } = nein ∧
    abkuerzungGenannt { muster with gegenstaende := g [⟨.name, false, false⟩, ⟨.emblem, false, false⟩] none } = offen ∧ abkuerzungGenannt { muster with gegenstaende := [] } = offen ∧
    abkuerzungGenannt { muster with gegenstaende := g ein (some "MO") ++ g ein none } = nein := by decide +kernel

/-- Abkürzung eindeutig (Hinweis): Dieselbe Abkürzung für zwei verschiedene Organisationen ist `nein` (auffällig, kein Verstoß); dieselbe Organisation mit derselben Abkürzung in zwei Kundmachungen, verschiedene Abkürzungen und eine Kundmachung ohne genannte Abkürzung sind kein `nein` (`ja`, `ja`, `offen`); ohne Gegenstand `offen`. -/
theorem emb_abkuerzung_gegenproben :
    let a := fun (o : String) (ab : Option String) => ({ muster with gegenstaende := [⟨o, ab, [⟨.abkuerzung, false, false⟩], []⟩] } : Kundmachung)
    let x := a "Erste (E)" (some "E")
    abkuerzungEindeutig [muster] muster = ja ∧ abkuerzungEindeutig [x] x = ja ∧ abkuerzungEindeutig [x, a "Zweite (E)" (some "E")] x = nein ∧ abkuerzungEindeutig [x, a "Zweite (E)" (some "E")] (a "Zweite (E)" (some "E")) = nein ∧
    abkuerzungEindeutig [x, { x with fundstelle := zwei 101 2000 }] x = ja ∧ abkuerzungEindeutig [x, a "Zweite (Z)" (some "Z")] x = ja ∧
    abkuerzungEindeutig [x, a "Zweite" none] x = ja ∧ abkuerzungEindeutig [a "Erste" none] (a "Erste" none) = offen ∧ abkuerzungEindeutig [] { muster with gegenstaende := [] } = offen := by decide +kernel

/-- ‚Neues‘ Emblem: Eine frühere Kundmachung derselben Organisation (gleicher Wortlaut) mit einem Emblem macht den Satz `ja`; eine spätere, eine am selben Tag, eine mit anderer Organisation, eine ohne Emblem oder nur die Kundmachung selbst machen ihn `nein`; ohne ‚neues‘ Gut `offen`. -/
theorem emb_neu_gegenproben :
    let neu : Kundmachung := { muster with gegenstaende := [⟨"Musterorganisation (MO)", some "MO", [⟨.emblem, false, true⟩], []⟩] }
    let vor := fun (a : Datum) => { muster with fundstelle := zwei 99 2000, ausgabe := some a }
    neuesEmblemVorgaenger [muster] muster = offen ∧ neuesEmblemVorgaenger [neu, vor ⟨2000, 8, 3⟩] neu = ja ∧ neuesEmblemVorgaenger [neu, vor ⟨2000, 8, 4⟩] neu = nein ∧
    neuesEmblemVorgaenger [neu, vor ⟨2000, 8, 5⟩] neu = nein ∧ neuesEmblemVorgaenger [neu] neu = nein ∧
    neuesEmblemVorgaenger [neu, { vor ⟨2000, 8, 3⟩ with gegenstaende := [⟨"Andere (MO)", some "MO", [⟨.emblem, false, false⟩], []⟩] }] neu = nein ∧
    neuesEmblemVorgaenger [neu, { vor ⟨2000, 8, 3⟩ with gegenstaende := [⟨"Musterorganisation (MO)", some "MO", [⟨.name, false, false⟩], []⟩] }] neu = nein ∧
    neuesEmblemVorgaenger [neu, { vor ⟨2000, 8, 3⟩ with ausgabe := none }] neu = nein := by decide +kernel

/-- Konsistenz (Gegenproben): Die Fußnote ist älter (`ja`), jüngere oder gleiche Fundstelle `nein`, im selben Jahrgang in einem anderen Teil `offen`, ohne Fußnote `offen`; die Ausgabetage folgen der Nummernfolge im Jahrgang (nur im selben Jahrgang); die Ressorts folgen der Zeit (unbekannte Bezeichnung und Umkehr `nein`, gleicher Tag und Kundmachungen ohne Bezeichnung oder ohne Ausgabetag `ja`); alle Angaben gelesen (jedes Fehlen `nein`). -/
theorem emb_konsistenz_gegenproben :
    let vor := fun (a : Datum) => { muster with fundstelle := zwei 99 2000, ausgabe := some a }
    fussnoteAelter muster = offen ∧ fussnoteAelter { muster with fussnote := [zwei 99 2000] } = ja ∧ fussnoteAelter { muster with fussnote := [zwei 100 2000] } = nein ∧ fussnoteAelter { muster with fussnote := [zwei 101 2000] } = nein ∧
    fussnoteAelter { muster with fussnote := [drei 1 2000] } = offen ∧ fussnoteAelter { muster with fussnote := [alt 5 1999] } = ja ∧ fussnoteAelter { muster with fussnote := [alt 5 1999, zwei 101 2000] } = nein ∧
    fussnoteAelter { muster with fussnote := [alt 5 1999, drei 1 2000] } = offen ∧
    ausgabeFolgtNummer [muster, vor ⟨2000, 8, 4⟩] muster = ja ∧ ausgabeFolgtNummer [muster, vor ⟨2000, 8, 3⟩] muster = ja ∧ ausgabeFolgtNummer [muster, vor ⟨2000, 8, 5⟩] muster = nein ∧
    ausgabeFolgtNummer [muster, { vor ⟨2000, 8, 5⟩ with fundstelle := zwei 99 1999 }] muster = ja ∧ ausgabeFolgtNummer [muster, { vor ⟨2000, 8, 5⟩ with ausgabe := none }] muster = ja ∧
    ausgabeFolgtNummer [muster] { muster with ausgabe := none } = offen ∧
    ressortFolgt [muster] muster = ja ∧ ressortFolgt [muster] { muster with stelle := some "Unbekannt" } = nein ∧ ressortFolgt [muster] { muster with einvernehmen := some "Unbekannt" } = nein ∧
    ressortFolgt [muster] { muster with stelle := none } = offen ∧ ressortFolgt [muster] { muster with einvernehmen := none } = offen ∧ ressortFolgt [muster] { muster with ausgabe := none } = offen ∧
    ressortFolgt [muster, { vor ⟨2000, 8, 3⟩ with stelle := some "wirtschaftliche Angelegenheiten" }] muster = ja ∧ ressortFolgt [muster, { vor ⟨2000, 8, 5⟩ with stelle := some "wirtschaftliche Angelegenheiten" }] muster = nein ∧
    ressortFolgt [muster, { vor ⟨2000, 8, 4⟩ with stelle := some "wirtschaftliche Angelegenheiten" }] muster = ja ∧ ressortFolgt [muster, { vor ⟨2000, 8, 3⟩ with einvernehmen := some "europäische und internationale Angelegenheiten" }] muster = nein ∧
    ressortFolgt [muster, { vor ⟨2000, 8, 5⟩ with einvernehmen := some "europäische und internationale Angelegenheiten" }] muster = ja ∧
    ressortFolgt [{ muster with stelle := some "wirtschaftliche Angelegenheiten" }, vor ⟨2000, 8, 4⟩] { muster with stelle := some "wirtschaftliche Angelegenheiten" } = ja ∧
    ressortFolgt [muster, { vor ⟨2000, 8, 5⟩ with stelle := none }] muster = ja ∧ ressortFolgt [muster, { vor ⟨2000, 8, 5⟩ with ausgabe := none, stelle := some "wirtschaftliche Angelegenheiten" }] muster = ja ∧
    ressortFolgt [muster, { vor ⟨2000, 8, 5⟩ with einvernehmen := none }] muster = ja ∧ ressortFolgt [muster, { vor ⟨2000, 8, 5⟩ with stelle := some "Unbekannt" }] muster = ja ∧
    gelesen muster = ja ∧ gelesen { muster with ausgabe := none } = nein ∧ gelesen { muster with ausgabeBeleg := none } = nein ∧ gelesen { muster with stelle := none } = nein ∧ gelesen { muster with einvernehmen := none } = nein ∧
    gelesen { muster with eingang := none } = nein ∧ gelesen { muster with wirkung := none } = nein ∧ gelesen { muster with einsicht := none } = nein ∧ gelesen { muster with gegenstaende := [] } = nein ∧
    gelesen { muster with gegenstaende := [⟨"", none, [⟨.name, false, false⟩], []⟩] } = nein ∧ gelesen { muster with gegenstaende := [⟨"A", none, [], []⟩] } = nein ∧ gelesen { muster with langtitel := [] } = nein := by decide +kernel

/-! ## Handmutanten (je eine Angabe der echten Daten verändert) -/

/-- **Handmutanten der Rechtssätze:** Je eine Angabe der Kundmachung BGBl. II Nr. 77/1998 wird verändert, und der Satz fällt über genau diese Kundmachung: das Inkrafttreten um einen Tag verschoben (`inkraftStimmt` 42 `ja`, 1 `nein`), der Ausgabetag verschoben (ebenso), der Teil des Bundesgesetzblatts, der Eingang (Litera), die Wirkung (bei der
IEPI-Kundmachung vertauscht), der Ort der Einsicht entfernt (je nach Eingabe `nein` oder `offen`); in den Rechtsgrundlagen fehlt die erste Fassung von § 4 BGBlG (die 24 Kundmachungen ab 2004 bleiben `ja`, die 19 davor werden `offen`), die erste Fassung von § 4 MSchG (4 `offen`), `verbindungSeit` verschoben. -/
theorem emb_handmutanten_recht :
    let r := rechtsgrundlagen
    let m := fun (f : Kundmachung → Kundmachung) => aendere (zwei 77 1998) f daten
    zaehle (m fun k => { k with inkraft := Datum.folgetag k.inkraft }) (inkraftStimmt r) ja = 42 ∧ zaehle (m fun k => { k with inkraft := Datum.folgetag k.inkraft }) (inkraftStimmt r) nein = 1 ∧
    zaehle (m fun k => { k with ausgabe := some ⟨1998, 3, 13⟩ }) (inkraftStimmt r) nein = 1 ∧ zaehle (m fun k => { k with ausgabe := some ⟨1998, 3, 11⟩ }) (inkraftStimmt r) nein = 1 ∧
    zaehle (m fun k => { k with fundstelle := ⟨BglTeil.i, 77, 1998⟩ }) (teilPasst r) nein = 1 ∧ zaehle (m fun k => { k with fundstelle := ⟨BglTeil.iii, 77, 1998⟩ }) (teilPasst r) ja = 42 ∧
    zaehle (m fun k => { k with eingang := some ⟨4, 1, some 1, some "b"⟩ }) (grundlagePasst r) nein = 1 ∧ zaehle (m fun k => { k with eingang := some ⟨4, 1, some 2, some "c"⟩ }) (grundlagePasst r) nein = 1 ∧
    zaehle (m fun k => { k with eingang := some ⟨4, 2, some 1, some "c"⟩ }) (grundlagePasst r) nein = 1 ∧ zaehle (m fun k => { k with eingang := some ⟨5, 1, some 1, some "c"⟩ }) (grundlagePasst r) nein = 1 ∧
    zaehle (m fun k => { k with wirkung := some .verbot }) (grundlagePasst r) nein = 1 ∧ zaehle (m fun k => { k with wirkung := none }) (grundlagePasst r) offen = 1 ∧
    zaehle (aendere (zwei 344 2005) (fun k => { k with wirkung := some .ausschluss }) daten) (grundlagePasst r) nein = 1 ∧ zaehle (aendere (zwei 344 2005) (fun k => { k with eingang := some ⟨6, 1, none, none⟩ }) daten) (grundlagePasst r) nein = 1 ∧
    zaehle (m fun k => { k with einsicht := none }) (einsichtVerlautbart nein) nein = 1 ∧ zaehle (m fun k => { k with einsicht := none }) (einsichtVerlautbart offen) offen = 1 ∧
    zaehle daten (inkraftStimmt { r with beginn := r.beginn.drop 1 }) ja = 24 ∧ zaehle daten (inkraftStimmt { r with beginn := r.beginn.drop 1 }) offen = 19 ∧
    zaehle daten (grundlagePasst { r with mschg4 := r.mschg4.drop 1 }) offen = 4 ∧ zaehle daten (grundlagePasst { r with mschg4 := [] }) offen = 42 ∧ zaehle daten (grundlagePasst { r with mschg6 := [] }) offen = 1 ∧
    zaehle daten (teilPasst { r with kundmachung := [] }) offen = 43 ∧
    (daten.filter fun k => ausgeschlossenNachLitC (zeichenName ja ja nein ja k) { r with verbindungSeit := ⟨2030, 1, 1⟩ } ⟨2020, 1, 1⟩ k == ja).length = 42 ∧
    (daten.filter fun k => ausgeschlossenNachLitC (zeichenName ja ja nein ja k) r ⟨2020, 1, 1⟩ k == nein).length = 42 ∧
    (daten.filter fun k => ausgeschlossenNachLitC (zeichenName ja ja ja ja k) { r with mschg4 := r.mschg4.drop 1 } ⟨1998, 1, 1⟩ k == offen).length = 43 := by decide +kernel

/-- **Handmutanten der Hinweise:** Die Fundstelle der Änderung gegen eine jüngere ersetzt (BGBl. II Nr. 77/1998 nennt BGBl. I Nr. 111/1999: `nein`; keine Angabe: `offen`), eine Änderung später oder früher ausgegeben (BGBl. I Nr. 149/2004 am 18. 10. 2005 statt 30. 12. 2004: sechs `nein`; BGBl. I Nr. 96/2006 am 7. 2. 2007: die Kundmachung
29/2007 wird `ja`), eine Güterliste des Kurztitels verändert, der Langtitel (Organisation, Zahl) verändert, die Abkürzung entfernt, ein ‚neues‘ Emblem gesetzt, eine Fußnote aus der Zukunft. -/
theorem emb_handmutanten_hinweise :
    let r := rechtsgrundlagen
    let m := fun (f : Kundmachung → Kundmachung) => aendere (zwei 77 1998) f daten
    zaehle (m fun k => { k with geaendertDurch := [eins 111 1999] }) (zuletztGeaendertStimmt r) nein = 2 ∧ zaehle (m fun k => { k with geaendertDurch := [] }) (zuletztGeaendertStimmt r) offen = 1 ∧
    zaehle daten (zuletztGeaendertStimmt { r with aenderungen := r.aenderungen.filter (·.fundstelle != eins 96 2006) }) nein = 4 ∧
    zaehle daten (zuletztGeaendertStimmt { r with aenderungen := r.aenderungen.map fun a => if a.fundstelle == eins 149 2004 then { a with ausgabe := ⟨2005, 10, 18⟩ } else a }) nein = 6 ∧
    zaehle daten (zuletztGeaendertStimmt { r with aenderungen := r.aenderungen.map fun a => if a.fundstelle == eins 96 2006 then { a with ausgabe := ⟨2007, 2, 7⟩ } else a }) nein = 0 ∧
    zaehle (m fun k => { k with kurztitelGueter := [.name] }) kurztitelPasst nein = 3 ∧
    zaehle (m fun k => { k with langtitel := k.langtitel.map fun g => { g with organisation := "X" } }) langtitelPasst nein = 1 ∧
    zaehle (m fun k => { k with langtitel := k.langtitel.map fun g => { g with gueter := g.gueter.map fun e => { e with mehrere := !e.mehrere } } }) langtitelPasst nein = 1 ∧
    zaehle (m fun k => { k with langtitel := k.langtitel.map fun g => { g with gueter := g.gueter.map fun e => { e with neu := !e.neu } } }) langtitelPasst nein = 1 ∧
    zaehle (m fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with gueter := g.gueter.drop 1 } }) langtitelPasst nein = 1 ∧
    zaehle (aendere (zwei 194 1998) (fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with abkuerzung := none } }) daten) abkuerzungGenannt nein = 22 ∧
    (fun l => zaehle l (neuesEmblemVorgaenger l) nein) (m fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with gueter := g.gueter.map fun e => { e with neu := true } } }) = 2 ∧
    zaehle (m fun k => { k with fussnote := [zwei 999 2050] }) fussnoteAelter nein = 1 ∧
    (fun l => zaehle l (abkuerzungEindeutig l) nein) (aendere (zwei 5 2012) (fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with abkuerzung := some "OECD" } }) daten) = 2 ∧
    (fun l => zaehle l (abkuerzungEindeutig l) nein) (aendere (zwei 5 2012) (fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with abkuerzung := some "UPUX" } }) daten) = 0 ∧
    (fun l => zaehle l (abkuerzungEindeutig l) offen) (aendere (zwei 5 2012) (fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with abkuerzung := none } }) daten) = 21 := by decide +kernel

/-- **Handmutanten der Konsistenz:** Der Jahrgang verändert (Ausgabetag in anderem Jahr: `jahrgangPasst` ein `nein`, die Reihenfolge der Ausgabetage drei), der Beleg vertauscht, das Ressort der ersten Kundmachung auf die spätere Bezeichnung (vier `nein`), das Einvernehmen unbekannt oder in der falschen Reihenfolge (BGBl. II Nr. 29/2007 vom 7. 2. 2007 mit ‚europäische und internationale Angelegenheiten‘
vor den vier späteren vom Juli 2007 mit ‚auswärtige Angelegenheiten‘: fünf `nein`, die Kundmachung selbst und die vier), Doppelungen bei Dokumentnummer, Gesetzesnummer, Fundstelle und Kurztitel, Gegenstand ohne Gut. -/
theorem emb_handmutanten_bestand :
    let m := fun (f : Kundmachung → Kundmachung) => aendere (zwei 77 1998) f daten
    zaehle (m fun k => { k with ausgabe := some ⟨1999, 3, 12⟩ }) jahrgangPasst nein = 1 ∧ (fun l => zaehle l (ausgabeFolgtNummer l) nein) (m fun k => { k with ausgabe := some ⟨1999, 3, 12⟩ }) = 3 ∧
    zaehle (m fun k => { k with ausgabeBeleg := some .bgblAuth }) belegPasst nein = 1 ∧ zaehle (m fun k => { k with ausgabeBeleg := none }) belegPasst offen = 1 ∧
    (fun l => zaehle l (ressortFolgt l) nein) (m fun k => { k with stelle := some "Verkehr, Innovation und Technologie" }) = 4 ∧
    (fun l => zaehle l (ressortFolgt l) nein) (aendere (zwei 29 2007) (fun k => { k with einvernehmen := some "Unbekannt" }) daten) = 1 ∧
    (fun l => zaehle l (ressortFolgt l) nein) (aendere (zwei 29 2007) (fun k => { k with einvernehmen := some "europäische und internationale Angelegenheiten" }) daten) = 5 ∧
    (fun l => zaehle l (ressortFolgt l) offen) (m fun k => { k with stelle := none }) = 1 ∧
    zaehle (m fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with gueter := [] } }) gelesen nein = 1 ∧
    zaehle (m fun k => { k with gegenstaende := [] }) gelesen nein = 1 ∧ zaehle (m fun k => { k with wirkung := none }) gelesen nein = 1 ∧
    ohneDoppelte ((m fun k => { k with nor := (vo (zwei 98 1998)).nor }).map (·.nor)) = false ∧ ohneDoppelte ((m fun k => { k with gesetzesnummer := (vo (zwei 98 1998)).gesetzesnummer }).map (·.gesetzesnummer)) = false ∧
    ohneDoppelte ((m fun k => { k with nor1 := (vo (zwei 98 1998)).nor1 }).filterMap (·.nor1)) = false ∧ ohneDoppelte ((m fun k => { k with titel := (vo (zwei 98 1998)).titel }).map (·.titel)) = false ∧
    ohneDoppelteZahlen ((m fun k => { k with fundstelle := zwei 98 1998 }).map (fundZahl ·.fundstelle)) = false ∧
    -- Felder ohne zweite Quelle fallen an der Ratsche `felderStand` (Organisation: in Gegenstand und Langtitel gleich verändert, der Langtitel-Hinweis bleibt `ja`)
    let org := fun (s : Bgbl) (neu : String) => aendere s (fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with organisation := neu }, langtitel := k.langtitel.map fun g => { g with organisation := neu } }) daten
    felderStand daten = true ∧ felderStand (m fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with sprachen := ["Latein"] } }) = false ∧
    felderStand (org (zwei 194 1998) "Southern Common Market (MERCOSUL)") = false ∧ felderStand (org (zwei 5 2012) "Weltpostvereins (UPUX)") = false ∧ felderStand (org (zwei 77 1998) "Internationalen Organisation fuer Migration") = false ∧
    zaehle (org (zwei 194 1998) "Southern Common Market (MERCOSUL)") langtitelPasst nein = 0 ∧ zaehle (org (zwei 5 2012) "Weltpostvereins (UPUX)") langtitelPasst nein = 0 ∧
    felderStand (aendere (zwei 402 2002) (fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with abkuerzung := some "OECX" } }) daten) = false ∧
    felderStand (aendere (zwei 5 2012) (fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with gueter := g.gueter.map fun e => { e with gut := .fahne } } }) daten) = false ∧
    felderStand (aendere (zwei 5 2012) (fun k => { k with gegenstaende := k.gegenstaende.map fun g => { g with sprachen := ["Englisch"] } }) daten) = false := by decide +kernel


end AustrianLawLean.Gruppen.Embleme
