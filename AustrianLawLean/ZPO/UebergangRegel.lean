import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Baustein für Übergangsbestimmungen der ZPO-Änderungsgesetze (Stichtagsregeln)

Fassung: kein Gesetzestext; Baustein für die Module `Uebergang1973Bis1983`, `Uebergang1986Und1991`, `Uebergang1989`, `Uebergang1994Bis2001`, `Uebergang2002Bis2006` und `Uebergang2009Bis2018` (Übergangsbestimmungen der Änderungsgesetze zur ZPO, Art. 7 bis 114 ZPO, Gesetzesnummer `10001699`).

Die Übergangsartikel der Änderungsgesetze haben fast immer dieselbe Form: ‚die Bestimmungen X sind auf Y anzuwenden, wenn das Ereignis Z nach dem Stichtag eintritt‘ oder ‚X tritt mit dem Stichtag in Kraft‘. Dieses Modul bildet die Form einmal ab (Schema), die Module der Änderungsgesetze führen die Regeln als Daten (Instanzen) und zeigen an jeder Regel den Stichtag beidseitig.

## Aufbau

* **Ereignis:** woran der Text anknüpft (Klage bei Gericht eingelangt, Entscheidung erster Instanz, Antrag gestellt, Schluss der mündlichen Verhandlung erster Instanz …). Die Wörter ‚angebracht‘, ‚eingebracht‘ und ‚eingelangt‘ des Textes sind getrennte Ereignisse (`klageAngebracht`, `klageEingebracht`, `klageEingelangt`), weil der Text sie trennt. Wo der Text ‚die Klage oder der (verfahrenseinleitende) Antrag‘ sagt, ist das ein Ereignis: der Antrag ist der Klage gleichgestellt, und das Modell unterscheidet beide nicht (es gibt für den Antrag nur dort ein eigenes Ereignis, wo der Text allein vom Antrag spricht).
* **Fenster:** ‚nach dem 31. Dezember 2013‘ (`nachDem`: der Stichtag zählt nicht), ‚mit 1. Jänner 2014‘ oder ‚ab‘ (`amOderNach`: der Stichtag zählt), ‚vor dem 1. Juli 2006‘ (`vorDem`: der Stichtag zählt nicht).
* **Regelart:** `anordnung` (im Fenster besteht die Rechtsfolge, sonst ‚nicht geregelt‘: kein Umkehrschluss), `erstAb` (‚erst ab‘: davor ist die Anwendung ausgeschlossen) und `notwendig` (‚dürfen frühestens‘, ‚nur anzuwenden, wenn …‘: ohne die Bedingung ausgeschlossen, mit ihr folgt allein nichts).
* **Zusatz:** die Regel verlangt außerdem einen Umstand (`voraussetzung`, eine Wertung), oder sie steht unter dem Vorbehalt ‚soweit nicht anderes bestimmt ist‘ (`vorbehalt`; die Wertung sagt, ob anderes bestimmt ist).
* **Bereich:** welche Bestimmungen die Regel nennt: Paragraphen der ZPO (mit Buchstabenzusätzen und Absatz), ein Wortlaut für Bestimmungen anderer Gesetze (nicht nach Paragraph auflösbar) oder alles, was das Änderungsgesetz ändert.

## Annahmen

* Die Daten sind gregorianische Kalendertage. Eingaben sind `KalenderTag` (ein `Datum` mit `Datum.gueltig`): ein unmögliches Datum wie der 31. Februar lässt sich nicht eingeben. Die Stichtage der Regeln sind Daten der Module; ob sie gültig sind, beweist je Modul ein Satz.
* Kodierung: die Rechtsfolge der Regel tritt ein = `besteht`; die Regel sagt nichts = ‚nicht geregelt‘; ‚nur‘ und ‚frühestens‘ sind notwendige Bedingungen = `ausgeschlossen`, wenn sie fehlen.
* Eine Regel gilt für den genannten Bereich und das genannte Ereignis; für andere Bestimmungen oder ein anderes Ereignis sagt sie nichts. Eine Absatzangabe der Regel (‚§ 225 Abs. 2‘, ‚§ 54 Abs. 1a‘) deckt nur Anfragen mit diesem Absatz, eine Regel ohne Absatzangabe deckt jeden Absatz; eine Anfrage ohne Absatz ist von einer Regel mit Absatzangabe nicht erfasst. **Grenze:** Das heißt nicht, dass keine Regel einen Absatz des Paragraphen nennt: Die Antwort ‚nicht geregelt‘ auf `zpo 500` schließt eine Regel für ‚§ 500 Abs. 2‘ nicht aus; wer wissen will, ob ein Paragraph berührt ist, fragt seine Absätze einzeln (`zpoAbs 500 2`).
* Ziffern und Sätze unterhalb eines Absatzes (‚§ 500 Abs. 2 Z 1‘, ‚§ 510 Abs. 3 dritter Satz‘, ‚§ 64 Abs. 1 Z 5‘) sind nicht aufgelöst: die Regel deckt dann den ganzen Absatz (Obermenge; die Ziffer oder der Satz steht im Doc-Kommentar der Regel). Wo der Text eine Ziffer ausnimmt (‚§ 64 mit Ausnahme von Abs. 1 Z 5‘), nennt die Regel den ganzen Paragraphen, und die Ausnahme steht im Doc-Kommentar und in der Regel für die ausgenommene Ziffer. Ein Paragraph ohne Absätze (‚§ 460 Z 2‘) ist als Paragraph aufgelöst.
* Die Gliederung der Änderungsgesetze (Artikel und Ziffern) ist, soweit der Text des Änderungsgesetzes selbst eindeutig sagt, welcher Paragraph der ZPO geändert wird, in Paragraphen der ZPO aufgelöst (so für die Änderungsgesetze von 1983, 1986 und 1991: Art. IV Z … BGBl. Nr. 135/1983, Art. II Z … BGBl. Nr. 71/1986, Art. XXXI BGBl. Nr. 628/1991); Artikel und Ziffern, die andere Gesetze ändern, stehen als Wortlaut der Angabe (`Bereich.stelle`). Die Zuordnung ist im Text der Änderungsgesetze selbst nachgelesen (Bundesgesetzblatt, PDF des RIS, abgerufen am 19. Dezember 2026), nicht in der geltenden Fassung der ZPO.
* Nicht modelliert: die Zeitpunkte unterhalb eines Kalendertags.

## Mutationstest

Lauf am 19. Dezember 2026 nach dem Review (`-j 2`, Verzeichnis `~/scratch/mut/z18b/`), Endstand: 97 Mutanten, 39 gültig, 39 getötet, 0 überlebt, 58 ungültig (Fehler in einer Definition). Ursache der ungültigen Mutanten: `tools/mutiere.py` setzt in jedem Feld `Option …` auf `some true`, `some false` oder `none` (Typfehler bei `Option Datum` und `Option Par`; 49 der 97 Mutanten sind solche Option-Mutanten) und ersetzt bei einem `match` das Muster durch ein anderes vorhandenes (redundante Alternative, ein Fehler); die Warnung des Werkzeugs vor mehr ungültigen als gültigen Mutanten trifft also den Aufbau der Definitionen, nicht den Lauf. Im ersten Lauf überlebten zehn: zwei an `Fenster.zwischen`, einer an `Par.le` (gleichwertig, der Code ist seither vereinfacht), sieben an `Bereich.erfasst`; dazu kamen die Sätze `bereich_arten_beispiele`, `fenster_zwischen_beispiele`, `ohne_stichtag_beispiele` und `bereich_kurzformen_beispiele`; für die Absatzangaben mit Buchstabenzusatz (‚Abs. 1a‘) kam `bereich_absatz_beispiele` dazu. Sätze ohne brechenden Werkzeug-Mutanten: `anordnung_nie_ausgeschlossen`, `ohne_zusatz_unerheblich` (Allaussagen über jede Regel; je ein Handmutant, der den Zweig ändert, bricht sie) und `unmoegliches_datum` (prüft `Datum.gueltig` aus `Grundlagen.Datum`, keine Definition dieses Moduls; ein Handmutant dort wurde nicht ausgeführt). Definitionen ohne gültigen Werkzeug-Mutanten (`KalenderTag`, `kt`, `Fenster.ohneStichtag`, `Bereich.p`, `Bereich.pz`, `Bereich.pa`, `Bereich.paz`, `Bereich.von`, `Regel.nennt`, `Regel.mitZusatz`, `zpo`, `zpoZ`, `zpoAbs`, `zpoAbsZ`): 17 Handmutanten, alle getötet. `KalenderTag` und `kt` sind typgebunden, jede Änderung ist ein Typfehler. Handmutanten: Skript außerhalb des Repositorys (`~/scratch/z18/handmut.py`), ohne Protokoll im Repository.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ZPO.UebergangRegel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Kalendertage -/

/-- Ein gültiger Kalendertag (`Datum.gueltig`): unmögliche Eingaben (31. Februar, Monat 13, Tag 0) sind nicht darstellbar.
    * Keine Stelle des Gesetzes; Baustein. -/
abbrev KalenderTag := { d : Datum // d.gueltig = true }

/-- Der Kalendertag `jahr`-`monat`-`tag`; die Gültigkeit beweist `decide` (ein unmögliches Datum übersetzt nicht).
    * Keine Stelle des Gesetzes; Baustein. -/
def kt (jahr monat tag : Nat) (h : (Datum.mk jahr monat tag).gueltig = true := by decide) : KalenderTag :=
  ⟨⟨jahr, monat, tag⟩, h⟩

/-! ## Fenster -/

/-- Die zeitliche Bedingung einer Regel. Jede Grenze ist optional; alle genannten Grenzen müssen erfüllt sein.
    * Keine Stelle des Gesetzes; Baustein. -/
structure Fenster where
  /-- ‚nach dem …‘: der Tag liegt nach dieser Grenze (die Grenze selbst zählt nicht). -/
  nachDem : Option Datum
  /-- ‚mit …‘, ‚ab …‘: der Tag liegt am oder nach dieser Grenze (die Grenze selbst zählt). -/
  amOderNach : Option Datum
  /-- ‚vor dem …‘: der Tag liegt vor dieser Grenze (die Grenze selbst zählt nicht). -/
  vorDem : Option Datum
  deriving DecidableEq, Repr

/-- Ob der Tag `t` im Fenster liegt (kalendarische Ordnung `Datum.lt` und `Datum.le`, auch vor dem Jahr 2000).
    * Keine Stelle des Gesetzes; Baustein. -/
def Fenster.enthaelt (f : Fenster) (t : Datum) : Bool :=
  (match f.nachDem with | some d => Datum.lt d t | none => true) &&
  (match f.amOderNach with | some d => Datum.le d t | none => true) &&
  (match f.vorDem with | some d => Datum.lt t d | none => true)

/-- ‚Nach dem `d`‘. -/
def Fenster.nach (d : Datum) : Fenster := ⟨some d, none, none⟩

/-- ‚Mit `d`‘, ‚ab `d`‘: der Tag selbst zählt. -/
def Fenster.ab (d : Datum) : Fenster := ⟨none, some d, none⟩

/-- ‚Vor dem `d`‘. -/
def Fenster.vor (d : Datum) : Fenster := ⟨none, none, some d⟩

/-- ‚In der Zeit nach dem `a` und vor dem `b`‘. -/
def Fenster.zwischen (a b : Datum) : Fenster := ⟨some a, none, some b⟩

/-- Kein Stichtag (die Regel hängt nur an ihrem Zusatz). -/
def Fenster.ohneStichtag : Fenster := ⟨none, none, none⟩

/-! ## Bestimmungen -/

/-- Ein Paragraph oder Absatz mit Buchstabenzusatz (‚§ 453a‘: Nummer 453, Zusatz `"a"`; ‚Abs. 1a‘: Nummer 1, Zusatz `"a"`; ohne Zusatz `""`); geordnet nach Nummer, dann Zusatz.
    * Keine Stelle des Gesetzes; Baustein. -/
structure Par where
  /-- Die Paragraphennummer. -/
  nr : Nat
  /-- Der Buchstabenzusatz (leer, wenn keiner). -/
  zusatz : String
  deriving DecidableEq, Repr

/-- Ob `a` vor `b` liegt oder gleich ist (Nummer, dann Zusatz; ohne Zusatz vor ‚a‘).
    * Keine Stelle des Gesetzes; Baustein. -/
def Par.le (a b : Par) : Bool :=
  a.nr < b.nr || (a.nr == b.nr && decide (a.zusatz ≤ b.zusatz))

/-- Eine Bestimmung, nach der gefragt wird: ein Paragraph eines Gesetzes (mit Absatz oder ohne) oder eine Stelle, die sich nicht nach Paragraph auflösen lässt (Wortlaut der Angabe, etwa ‚§ 460 Z 2‘ oder ‚Tarifpost 6‘).
    * Keine Stelle des Gesetzes; Baustein. -/
inductive Ziel where
  /-- Ein Paragraph (mit Absatz, wenn nur dieser gemeint ist; ein Absatz mit Buchstabenzusatz wie ‚Abs. 1a‘ ist ein `Par`). -/
  | par (gesetz : String) (p : Par) (absatz : Option Par)
  /-- Eine Stelle, benannt nach dem Wortlaut der Angabe. -/
  | stelle (gesetz : String) (text : String)
  deriving DecidableEq, Repr

/-- Was eine Regel nennt: ein ganzes Gesetz oder alles, was das Änderungsgesetz ändert (`ganz`), Paragraphen von … bis … (`pars`, einschließlich der Grenzen, mit Absatz, wenn nur dieser genannt ist) oder eine Stelle nach dem Wortlaut der Angabe (`stelle`).
    * Keine Stelle des Gesetzes; Baustein. -/
inductive Bereich where
  /-- Alles, was das Gesetz oder Änderungsgesetz `gesetz` betrifft. -/
  | ganz (gesetz : String)
  /-- Die Paragraphen von `von` bis `bis` einschließlich (bei einem Absatz: nur dieser). -/
  | pars (gesetz : String) (von bis : Par) (absatz : Option Par)
  /-- Eine Stelle nach dem Wortlaut der Angabe. -/
  | stelle (gesetz : String) (text : String)
  deriving DecidableEq, Repr

/-- Der Paragraph `nr` insgesamt. -/
def Bereich.p (g : String) (nr : Nat) : Bereich := .pars g ⟨nr, ""⟩ ⟨nr, ""⟩ none

/-- Der Paragraph `nr` mit Buchstabenzusatz `z` (‚§ 183a‘). -/
def Bereich.pz (g : String) (nr : Nat) (z : String) : Bereich := .pars g ⟨nr, z⟩ ⟨nr, z⟩ none

/-- Der Absatz `a` des Paragraphen `nr` (mit Buchstabenzusatz `z`). -/
def Bereich.pa (g : String) (nr : Nat) (z : String) (a : Nat) : Bereich := .pars g ⟨nr, z⟩ ⟨nr, z⟩ (some ⟨a, ""⟩)

/-- Der Absatz `a` mit Buchstabenzusatz `az` (‚Abs. 1a‘) des Paragraphen `nr` (mit Buchstabenzusatz `z`). -/
def Bereich.paz (g : String) (nr : Nat) (z : String) (a : Nat) (az : String) : Bereich := .pars g ⟨nr, z⟩ ⟨nr, z⟩ (some ⟨a, az⟩)

/-- Die Paragraphen von `a` (mit Zusatz `az`) bis `b` (mit Zusatz `bz`) einschließlich.
    * Keine Stelle des Gesetzes; Baustein. -/
def Bereich.von (g : String) (a : Nat) (az : String) (b : Nat) (bz : String) : Bereich :=
  .pars g ⟨a, az⟩ ⟨b, bz⟩ none

/-- Ob die Regel-Angabe `b` die Bestimmung `z` nennt.
    * Keine Stelle des Gesetzes; Baustein. -/
def Bereich.erfasst : Bereich → Ziel → Bool
  | .ganz g, .par g' _ _ => g == g'
  | .ganz g, .stelle g' _ => g == g'
  | .pars g von bis a, .par g' p a' => g == g' && Par.le von p && Par.le p bis && (a == none || a == a')
  | .pars .., .stelle .. => false
  | .stelle g t, .stelle g' t' => g == g' && t == t'
  | .stelle .., .par .. => false

/-! ## Ereignisse, Rechtsfolgen, Regelart -/

/-- Woran eine Übergangsregel anknüpft. Der Text unterscheidet ‚angebracht‘, ‚eingebracht‘ und ‚eingelangt‘; das Modell tut es auch. ‚Klage‘ steht auch für ‚verfahrenseinleitender Antrag‘ (so wo der Text beide im selben Satz nennt).
    * Keine Stelle des Gesetzes; Baustein. -/
inductive Ereignis where
  /-- Kein Ereignis: der Tag, für den die Regel gefragt wird (‚tritt mit … in Kraft‘, ‚ab diesem Zeitpunkt‘). -/
  | stichtag
  | klageEingelangt
  | klageAngebracht
  | klageEingebracht
  | antragEingebracht
  | antragAngebracht
  | antragEingelangt
  | antragGestellt
  | schriftsatzAngebracht
  | schriftsatzEingebracht
  | entscheidung
  | entscheidungErsterInstanz
  | entscheidungZweiterInstanz
  | entscheidungObersterGerichtshof
  | entscheidungVerkuendet
  | entscheidungAufRechtsmittel
  | angefochteneEntscheidungErgangen
  | bekanntzumachendeEntscheidung
  | beschlussGefasst
  | kostenentscheidung
  | versaeumungsurteil
  | fristBeginntZuLaufen
  | vorgangVorzunehmen
  | handlungGesetzt
  | verhaltenGesetzt
  | schriftstueckAbgefertigt
  | vernehmung
  | schlussMuendlicheVerhandlung
  | zahlungEingelangt
  | gutachtenAuftragErteilt
  | schiedsverfahrenEingeleitet
  | schiedsvereinbarungGeschlossen
  | schiedsspruchGefaellt
  | ehepaktGeschlossen
  | sacheGefunden
  | schadensereignis
  | konkursEroeffnet
  | sachePfaendet
  | vertretungsleistungErbracht
  | vertretungshandlungVorgenommen
  | taetigkeitBeendet
  | amtshandlungVorgenommen
  | gebuehrenanspruchBegruendet
  | ersuchenGestellt
  | verordnungErlassenOderMassnahmeGetroffen
  | wirksamkeitGesetzt
  deriving DecidableEq, Repr

/-- Die Rechtsfolge, die eine Regel anordnet.
    * Keine Stelle des Gesetzes; Baustein. -/
inductive Wirkung where
  /-- Die Bestimmung tritt in Kraft. -/
  | inKraft
  /-- Die Bestimmung ist in der neuen Fassung anzuwenden. -/
  | neueFassungAnzuwenden
  /-- Die bisherigen Bestimmungen sind (weiter) anzuwenden. -/
  | bisherigesRechtAnzuwenden
  /-- Die Bestimmung gilt (ohne Fassungsfrage). -/
  | gilt
  /-- Die Einrichtung wird aufgelassen. -/
  | aufgelassen
  /-- Die Aufgaben gehen auf eine andere Stelle über (Bezeichnung und Zuständigkeit). -/
  | zustaendigkeitUebergang
  /-- Anhängige Verfahren sind von der übernehmenden Stelle weiterzuführen. -/
  | weiterzufuehren
  /-- Die Verordnung darf erst ab diesem Tag wirksam werden. -/
  | wirksamAb
  /-- Die Befugnis besteht (Verordnungen erlassen, Maßnahmen treffen). -/
  | befugnis
  /-- Ein besonderer Maßstab ist anzulegen (Beurteilung der Revisionszulässigkeit). -/
  | besondererMassstab
  /-- Das Zeugnis ist als Vermögensbekenntnis anzusehen. -/
  | alsVermoegensbekenntnisAnzusehen
  /-- Die Wirksamkeit geht verloren. -/
  | verliertWirksamkeit
  /-- Die Begünstigung muss ergänzend beantragt werden. -/
  | ergaenzenderAntragNoetig
  deriving DecidableEq, Repr

/-- Die Art der Regel: wie sich ‚außerhalb des Fensters‘ auswirkt.
    * Keine Stelle des Gesetzes; Baustein. -/
inductive Regelart where
  /-- ‚sind anzuwenden, wenn …‘, ‚tritt mit … in Kraft‘: im Fenster besteht die Rechtsfolge; sonst sagt die Regel nichts. -/
  | anordnung
  /-- ‚erst ab …‘: im Fenster besteht die Rechtsfolge; davor ist sie ausgeschlossen. -/
  | erstAb
  /-- ‚dürfen frühestens …‘, ‚nur anzuwenden, wenn …‘ (notwendige Bedingung): außerhalb des Fensters ist es ausgeschlossen; im Fenster folgt daraus allein nichts. -/
  | notwendig
  /-- ‚nur dann anzuwenden, wenn …‘: Das Fenster begrenzt den Anwendungsbereich der Regel; innerhalb davon ist der Zusatz (die mitgegebene Wertung) die notwendige Bedingung: fehlt er, ist es ausgeschlossen, liegt er vor, folgt daraus allein nichts. Außerhalb des Fensters sagt die Regel nichts. -/
  | zusatzNotwendig
  deriving DecidableEq, Repr

/-- Ein Zusatz zu einer Regel.
    * Keine Stelle des Gesetzes; Baustein. -/
inductive Zusatz where
  /-- Kein weiterer Umstand. -/
  | keiner
  /-- Die Regel verlangt außerdem einen Umstand, den die mitgegebene Wertung beurteilt (`ja`: er liegt vor). -/
  | voraussetzung
  /-- Vorbehalt ‚soweit nicht anderes bestimmt ist‘: die mitgegebene Wertung sagt, ob anderes bestimmt ist (`ja`: ja). -/
  | vorbehalt
  deriving DecidableEq, Repr

/-! ## Die Regel -/

/-- Eine Übergangsregel als Daten: Änderungsgesetz, Ereignis, Fenster, Regelart, Zusatz, Rechtsfolge und die genannten Bestimmungen.
    * Keine Stelle des Gesetzes; Schema für die Instanzen in den Modulen der Änderungsgesetze. -/
structure Regel where
  /-- Das Änderungsgesetz (etwa ‚BGBl. I Nr. 76/2002‘). -/
  novelle : String
  /-- Woran die Regel anknüpft. -/
  ereignis : Ereignis
  /-- Die zeitliche Bedingung. -/
  fenster : Fenster
  /-- Wie sich ein Tag außerhalb des Fensters auswirkt. -/
  art : Regelart
  /-- Ein weiterer Umstand. -/
  zusatz : Zusatz
  /-- Die angeordnete Rechtsfolge. -/
  wirkung : Wirkung
  /-- Die genannten Bestimmungen. -/
  bereiche : List Bereich

/-- Ob die Regel die Bestimmung `z` nennt.
    * Keine Stelle des Gesetzes; Baustein. -/
def Regel.nennt (r : Regel) (z : Ziel) : Bool := r.bereiche.any (fun b => b.erfasst z)

/-- Die Bedingung des Zusatzes (`ja`: erfüllt) auf eine Rechtsfolge `a` angewandt: ohne Zusatz gilt `a`; bei einer Voraussetzung gilt `a`, wenn sie vorliegt, sonst ‚nicht geregelt‘ (eine fehlende Voraussetzung macht die Regel nicht zum Gegenteil); beim Vorbehalt gilt `a`, wenn nichts anderes bestimmt ist, sonst ‚nicht geregelt‘ (die andere Bestimmung geht vor); `offen` bleibt `offen`.
    * Keine Stelle des Gesetzes; Baustein. -/
def Regel.mitZusatz (r : Regel) (zusatz : Wertung) (a : Ausgang) : Ausgang :=
  match r.zusatz with
  | .keiner => a
  | .voraussetzung => match zusatz with | .ja => a | .nein => .nichtGeregelt | .offen => .offen
  | .vorbehalt => match zusatz with | .nein => a | .ja => .nichtGeregelt | .offen => .offen

/-- **Die Prüfung einer Übergangsregel:** `besteht`, wenn die Regel die Bestimmung `z` nennt, an das Ereignis `e` anknüpft und der Tag `t` im Fenster liegt (und der Zusatz erfüllt ist); ‚nicht geregelt‘ für andere Bestimmungen und Ereignisse und für Tage außerhalb des Fensters (kein Umkehrschluss); bei ‚erst ab‘ und bei einer notwendigen Bedingung (‚frühestens‘, ‚nur wenn‘) ist ein Tag außerhalb des Fensters `ausgeschlossen`; bei der notwendigen Bedingung ist es im Fenster ‚nicht geregelt‘; bei `zusatzNotwendig` begrenzt das Fenster den Anwendungsbereich, und der Zusatz ist die notwendige Bedingung. Feststehendes schlägt Offenes: liegt der Tag außerhalb des Fensters, gilt das auch bei offenem Zusatz.
    * Keine Stelle des Gesetzes; Baustein. -/
def Regel.geltung (r : Regel) (z : Ziel) (e : Ereignis) (t : KalenderTag) (zusatz : Wertung) : Ausgang :=
  if !r.nennt z || r.ereignis != e then .nichtGeregelt
  else if r.fenster.enthaelt t.1 then
    (match r.art with
      | .notwendig => .nichtGeregelt
      | .zusatzNotwendig => (match zusatz with | .ja => .nichtGeregelt | .nein => .ausgeschlossen | .offen => .offen)
      | _ => r.mitZusatz zusatz .besteht)
  else
    (match r.art with
      | .anordnung | .zusatzNotwendig => .nichtGeregelt
      | _ => r.mitZusatz zusatz .ausgeschlossen)

/-- Die Rechtsfolge, die die Regel anordnet, wenn sie für `z`, `e` und `t` besteht; sonst keine (`none`).
    * Keine Stelle des Gesetzes; Baustein. -/
def Regel.folge (r : Regel) (z : Ziel) (e : Ereignis) (t : KalenderTag) (zusatz : Wertung) : Option Wirkung :=
  if r.geltung z e t zusatz = .besteht then some r.wirkung else none

/-! ## Bausteine für Ziele -/

/-- Der Paragraph der ZPO `nr` (ohne Absatz) als Anfrage. -/
def zpo (nr : Nat) : Ziel := .par "ZPO" ⟨nr, ""⟩ none

/-- Der Paragraph der ZPO `nr` mit Buchstabenzusatz als Anfrage. -/
def zpoZ (nr : Nat) (z : String) : Ziel := .par "ZPO" ⟨nr, z⟩ none

/-- Der Absatz `a` des Paragraphen `nr` der ZPO als Anfrage. -/
def zpoAbs (nr : Nat) (a : Nat) : Ziel := .par "ZPO" ⟨nr, ""⟩ (some ⟨a, ""⟩)

/-- Der Absatz `a` mit Buchstabenzusatz `az` (‚§ 54 Abs. 1a‘) des Paragraphen `nr` der ZPO als Anfrage. -/
def zpoAbsZ (nr : Nat) (a : Nat) (az : String) : Ziel := .par "ZPO" ⟨nr, ""⟩ (some ⟨a, az⟩)

/-! ## Sätze zum Baustein -/

/-- Die Ordnung der Paragraphen mit Zusatz: § 453 liegt vor § 453a, § 453a vor § 454 (Beispiele). -/
theorem par_ordnung_beispiele :
    Par.le ⟨453, ""⟩ ⟨453, "a"⟩ = true ∧ Par.le ⟨453, "a"⟩ ⟨454, ""⟩ = true ∧
    Par.le ⟨453, "a"⟩ ⟨453, ""⟩ = false ∧ Par.le ⟨454, ""⟩ ⟨453, "a"⟩ = false ∧
    Par.le ⟨453, "a"⟩ ⟨453, "a"⟩ = true := by decide

/-- Eine Bereichsangabe von … bis … schließt die Grenzen ein und nur diese Grenzen (§§ 448a bis 453a). -/
theorem bereich_grenzen_beispiele :
    (Bereich.von "ZPO" 448 "a" 453 "a").erfasst (zpoZ 448 "a") = true ∧
    (Bereich.von "ZPO" 448 "a" 453 "a").erfasst (zpoZ 453 "a") = true ∧
    (Bereich.von "ZPO" 448 "a" 453 "a").erfasst (zpo 450) = true ∧
    (Bereich.von "ZPO" 448 "a" 453 "a").erfasst (zpo 448) = false ∧
    (Bereich.von "ZPO" 448 "a" 453 "a").erfasst (zpo 454) = false ∧
    (Bereich.von "ZPO" 448 "a" 453 "a").erfasst (.par "EO" ⟨450, ""⟩ none) = false := by decide

/-- Eine Absatzangabe der Regel deckt nur Anfragen mit diesem Absatz (‚Abs. 1a‘ ist nicht ‚Abs. 1‘); eine Angabe ohne Absatz deckt jeden Absatz; eine Anfrage ohne Absatz ist von einer Angabe mit Absatz nicht erfasst. -/
theorem bereich_absatz_beispiele :
    (Bereich.pa "ZPO" 225 "" 2).erfasst (zpoAbs 225 2) = true ∧
    (Bereich.pa "ZPO" 225 "" 2).erfasst (zpoAbs 225 1) = false ∧
    (Bereich.pa "ZPO" 225 "" 2).erfasst (zpo 225) = false ∧
    (Bereich.p "ZPO" 225).erfasst (zpoAbs 225 1) = true ∧
    (Bereich.p "ZPO" 225).erfasst (zpo 225) = true ∧
    (Bereich.paz "ZPO" 54 "" 1 "a").erfasst (zpoAbsZ 54 1 "a") = true ∧
    (Bereich.paz "ZPO" 54 "" 1 "a").erfasst (zpoAbs 54 1) = false ∧
    (Bereich.paz "ZPO" 54 "" 1 "a").erfasst (zpoAbs 54 2) = false ∧
    (Bereich.paz "ZPO" 54 "" 1 "a").erfasst (zpo 54) = false ∧
    (Bereich.pa "ZPO" 54 "" 1).erfasst (zpoAbsZ 54 1 "a") = false ∧
    (Bereich.p "ZPO" 54).erfasst (zpoAbsZ 54 1 "a") = true := by decide

/-- Die Arten von Angaben: Ein ganzes Gesetz (`ganz`) erfasst Paragraphen und Stellen dieses Gesetzes, nicht eines anderen; eine Stelle nach dem Wortlaut erfasst nur dieselbe Stelle desselben Gesetzes; Paragraphenbereiche und Stellen erfassen einander nicht. -/
theorem bereich_arten_beispiele :
    (Bereich.ganz "EO").erfasst (.par "EO" ⟨31, ""⟩ none) = true ∧
    (Bereich.ganz "EO").erfasst (.par "ZPO" ⟨31, ""⟩ none) = false ∧
    (Bereich.ganz "EO").erfasst (.stelle "EO" "§ 31") = true ∧
    (Bereich.ganz "EO").erfasst (.stelle "ZPO" "§ 31") = false ∧
    (Bereich.stelle "EO" "§ 31").erfasst (.stelle "EO" "§ 31") = true ∧
    (Bereich.stelle "EO" "§ 31").erfasst (.stelle "ZPO" "§ 31") = false ∧
    (Bereich.stelle "EO" "§ 31").erfasst (.stelle "EO" "§ 32") = false ∧
    (Bereich.stelle "EO" "§ 31").erfasst (.par "EO" ⟨31, ""⟩ none) = false ∧
    (Bereich.p "EO" 31).erfasst (.stelle "EO" "§ 31") = false := by decide

/-- ‚In der Zeit nach dem `a` und vor dem `b`‘: beide Grenztage zählen nicht dazu, der Tag nach `a` und der Tag vor `b` schon. -/
theorem fenster_zwischen_beispiele :
    (Fenster.zwischen ⟨2000, 1, 1⟩ ⟨2000, 12, 31⟩).enthaelt ⟨2000, 1, 1⟩ = false ∧
    (Fenster.zwischen ⟨2000, 1, 1⟩ ⟨2000, 12, 31⟩).enthaelt ⟨2000, 1, 2⟩ = true ∧
    (Fenster.zwischen ⟨2000, 1, 1⟩ ⟨2000, 12, 31⟩).enthaelt ⟨2000, 12, 30⟩ = true ∧
    (Fenster.zwischen ⟨2000, 1, 1⟩ ⟨2000, 12, 31⟩).enthaelt ⟨2000, 12, 31⟩ = false := by decide

/-- Die Kurzformen der Angaben: `Bereich.p` (ein Paragraph, Nachbarn davor und danach nicht), `Bereich.pz` (mit Buchstabenzusatz: der Paragraph ohne Zusatz gehört nicht dazu), `Bereich.von` (beide Grenzen einschließlich, auch mit Zusatz an der Obergrenze); `Regel.nennt` genügt eine Angabe von mehreren; die Anfrage `zpo` hat keinen Absatz. -/
theorem bereich_kurzformen_beispiele :
    (Bereich.p "ZPO" 225).erfasst (zpo 224) = false ∧ (Bereich.p "ZPO" 225).erfasst (zpo 225) = true ∧
    (Bereich.p "ZPO" 225).erfasst (zpo 226) = false ∧
    (Bereich.pz "ZPO" 183 "a").erfasst (zpoZ 183 "a") = true ∧ (Bereich.pz "ZPO" 183 "a").erfasst (zpo 183) = false ∧
    (Bereich.pz "ZPO" 183 "a").erfasst (zpo 184) = false ∧
    (Bereich.von "ZPO" 448 "" 453 "a").erfasst (zpoZ 453 "a") = true ∧
    (Bereich.von "ZPO" 448 "" 453 "a").erfasst (zpo 454) = false ∧
    (Bereich.von "ZPO" 448 "" 453 "a").erfasst (zpo 447) = false ∧
    (Regel.mk "Muster" .klageEingelangt .ohneStichtag .anordnung .keiner .neueFassungAnzuwenden [.p "ZPO" 27, .p "ZPO" 28]).nennt (zpo 27) = true ∧
    (Regel.mk "Muster" .klageEingelangt .ohneStichtag .anordnung .keiner .neueFassungAnzuwenden [.p "ZPO" 27, .p "ZPO" 28]).nennt (zpo 28) = true ∧
    (Regel.mk "Muster" .klageEingelangt .ohneStichtag .anordnung .keiner .neueFassungAnzuwenden [.p "ZPO" 27, .p "ZPO" 28]).nennt (zpo 29) = false ∧
    (Bereich.pa "ZPO" 225 "" 1).erfasst (zpo 225) = false ∧ zpo 225 = .par "ZPO" ⟨225, ""⟩ none := by decide

/-- Ohne Stichtag gilt jeder Tag: die Regel hängt dann nur an ihrem Zusatz. -/
theorem ohne_stichtag_beispiele :
    Fenster.ohneStichtag.enthaelt ⟨1, 1, 1⟩ = true ∧ Fenster.ohneStichtag.enthaelt ⟨2026, 12, 19⟩ = true ∧
    Fenster.ohneStichtag.enthaelt ⟨9999, 12, 31⟩ = true := by decide

/-- Ein Muster für die Sätze: § 27 ZPO, Klage bei Gericht eingelangt nach dem 31. Dezember 2002. -/
def musterRegel : Regel :=
  ⟨"Muster", .klageEingelangt, .nach ⟨2002, 12, 31⟩, .anordnung, .keiner, .neueFassungAnzuwenden, [.p "ZPO" 27]⟩

/-- Grenzfall ‚nach dem 31. Dezember 2002‘: der 31. 12. 2002 zählt nicht, der 1. 1. 2003 zählt; für eine andere Bestimmung und ein anderes Ereignis sagt die Regel nichts (kein Umkehrschluss: nie `ausgeschlossen`). -/
theorem muster_anordnung :
    musterRegel.geltung (zpo 27) .klageEingelangt (kt 2003 1 1) .nein = .besteht ∧
    musterRegel.geltung (zpo 27) .klageEingelangt (kt 2002 12 31) .nein = .nichtGeregelt ∧
    musterRegel.geltung (zpo 28) .klageEingelangt (kt 2003 1 1) .nein = .nichtGeregelt ∧
    musterRegel.geltung (zpo 27) .klageAngebracht (kt 2003 1 1) .nein = .nichtGeregelt ∧
    musterRegel.folge (zpo 27) .klageEingelangt (kt 2003 1 1) .nein = some .neueFassungAnzuwenden ∧
    musterRegel.folge (zpo 27) .klageEingelangt (kt 2002 12 31) .nein = none := by decide

/-- Eine Anordnung sagt außerhalb ihres Fensters nie ‚ausgeschlossen‘: Für jede Anfrage, jedes Ereignis, jeden Tag und jeden Zusatz ist das Ergebnis nicht `ausgeschlossen` (Schweigen ist nicht ‚nein‘). -/
theorem anordnung_nie_ausgeschlossen (r : Regel) (h : r.art = .anordnung) (z : Ziel) (e : Ereignis)
    (t : KalenderTag) (w : Wertung) : r.geltung z e t w ≠ .ausgeschlossen := by
  unfold Regel.geltung Regel.mitZusatz
  cases hz : r.zusatz <;> cases w <;> simp [h] <;> split <;> simp_all <;> split <;> simp_all <;> split <;> simp_all

/-- Das Ergebnis hängt bei einer Regel ohne Zusatz nicht von der mitgegebenen Wertung ab (außer bei der Regelart `zusatzNotwendig`, die den Zusatz als Bedingung braucht): der Parameter ist dort wirkungslos (der Text nennt keinen weiteren Umstand). -/
theorem ohne_zusatz_unerheblich (r : Regel) (h : r.zusatz = .keiner) (ha : r.art ≠ .zusatzNotwendig) (z : Ziel) (e : Ereignis)
    (t : KalenderTag) (w w' : Wertung) : r.geltung z e t w = r.geltung z e t w' := by
  unfold Regel.geltung Regel.mitZusatz
  cases hr : r.art <;> simp_all

/-- Bei einer Voraussetzung schlägt Feststehendes Offenes: außerhalb des Fensters (Regelart `anordnung`) ist das Ergebnis auch bei offener Voraussetzung ‚nicht geregelt‘. -/
theorem voraussetzung_feststehend_vor_offen :
    (({ musterRegel with zusatz := .voraussetzung } : Regel).geltung (zpo 27) .klageEingelangt (kt 2002 12 31) .offen = .nichtGeregelt) ∧
    (({ musterRegel with zusatz := .voraussetzung } : Regel).geltung (zpo 27) .klageEingelangt (kt 2003 1 1) .offen = .offen) ∧
    (({ musterRegel with zusatz := .voraussetzung } : Regel).geltung (zpo 27) .klageEingelangt (kt 2003 1 1) .ja = .besteht) ∧
    (({ musterRegel with zusatz := .voraussetzung } : Regel).geltung (zpo 27) .klageEingelangt (kt 2003 1 1) .nein = .nichtGeregelt) := by decide

/-- Vorbehalt ‚soweit nicht anderes bestimmt ist‘: bestimmt eine andere Vorschrift etwas anderes (`ja`), sagt die Regel nichts; sonst gilt sie. -/
theorem vorbehalt_beispiele :
    (({ musterRegel with zusatz := .vorbehalt } : Regel).geltung (zpo 27) .klageEingelangt (kt 2003 1 1) .nein = .besteht) ∧
    (({ musterRegel with zusatz := .vorbehalt } : Regel).geltung (zpo 27) .klageEingelangt (kt 2003 1 1) .ja = .nichtGeregelt) ∧
    (({ musterRegel with zusatz := .vorbehalt } : Regel).geltung (zpo 27) .klageEingelangt (kt 2003 1 1) .offen = .offen) := by decide

/-- ‚Erst ab‘ (Regelart `erstAb`): davor ausgeschlossen, ab dem Tag `besteht`; ‚dürfen frühestens‘ (`notwendig`): davor ausgeschlossen, ab dem Tag folgt allein nichts. -/
theorem erst_ab_und_notwendig :
    (({ musterRegel with art := .erstAb, fenster := .ab ⟨2003, 1, 1⟩, ereignis := .stichtag } : Regel).geltung (zpo 27) .stichtag (kt 2002 12 31) .nein = .ausgeschlossen) ∧
    (({ musterRegel with art := .erstAb, fenster := .ab ⟨2003, 1, 1⟩, ereignis := .stichtag } : Regel).geltung (zpo 27) .stichtag (kt 2003 1 1) .nein = .besteht) ∧
    (({ musterRegel with art := .notwendig, fenster := .ab ⟨2003, 1, 1⟩, ereignis := .stichtag } : Regel).geltung (zpo 27) .stichtag (kt 2002 12 31) .nein = .ausgeschlossen) ∧
    (({ musterRegel with art := .notwendig, fenster := .ab ⟨2003, 1, 1⟩, ereignis := .stichtag } : Regel).geltung (zpo 27) .stichtag (kt 2003 1 1) .nein = .nichtGeregelt) := by decide

/-- ‚Nur dann anzuwenden, wenn …‘ (Regelart `zusatzNotwendig`): Im Fenster ist ohne den Umstand die Anwendung `ausgeschlossen`, mit dem Umstand folgt allein nichts; außerhalb des Fensters sagt die Regel nichts (nie `ausgeschlossen`). -/
theorem zusatz_notwendig_beispiele :
    (({ musterRegel with art := .zusatzNotwendig, zusatz := .voraussetzung, fenster := .vor ⟨2003, 1, 1⟩ } : Regel).geltung (zpo 27) .klageEingelangt (kt 2002 12 31) .nein = .ausgeschlossen) ∧
    (({ musterRegel with art := .zusatzNotwendig, zusatz := .voraussetzung, fenster := .vor ⟨2003, 1, 1⟩ } : Regel).geltung (zpo 27) .klageEingelangt (kt 2002 12 31) .ja = .nichtGeregelt) ∧
    (({ musterRegel with art := .zusatzNotwendig, zusatz := .voraussetzung, fenster := .vor ⟨2003, 1, 1⟩ } : Regel).geltung (zpo 27) .klageEingelangt (kt 2002 12 31) .offen = .offen) ∧
    (({ musterRegel with art := .zusatzNotwendig, zusatz := .voraussetzung, fenster := .vor ⟨2003, 1, 1⟩ } : Regel).geltung (zpo 27) .klageEingelangt (kt 2003 1 1) .nein = .nichtGeregelt) := by decide

/-- Ein unmögliches Datum lässt sich nicht eingeben: Für den 31. Februar gibt es keinen `KalenderTag` (die Gültigkeit ist falsch). -/
theorem unmoegliches_datum : (Datum.mk 2003 2 31).gueltig = false ∧ (Datum.mk 2003 13 1).gueltig = false ∧
    (Datum.mk 2003 0 1).gueltig = false ∧ (Datum.mk 2004 2 29).gueltig = true := by decide

end AustrianLawLean.ZPO.UebergangRegel
