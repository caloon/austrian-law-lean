import AustrianLawLean.Grundlagen.Wertung

/-!
# Sexuelle Belästigung und öffentliche geschlechtliche Handlungen (§ 218 StGB), öffentliche sexuelle Ankündigung (§ 219 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 218 (`NOR40270781`), § 219 (`NOR12029768`).

Zitate:
* **§ 218 StGB:** „Wer eine Person durch eine geschlechtliche Handlung […] an ihr oder […] vor ihr unter Umständen, unter denen dies geeignet ist, berechtigtes Ärgernis zu erregen, […] belästigt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen. […] Ebenso ist zu bestrafen, wer eine andere Person durch eine intensive Berührung einer der Geschlechtssphäre zuzuordnenden Körperstelle in ihrer Würde verletzt. […] Ebenso ist zu bestrafen, wer eine andere Person belästigt, indem er ihr im Wege einer Telekommunikation oder unter Verwendung eines Computersystems eine Bildaufnahme, die wesentlich menschliche Genitalien zeigt, eine vergleichbare bearbeitete Bildaufnahme oder vergleichbares künstlich erstelltes Material unaufgefordert und absichtlich übermittelt. […] Ebenso ist zu bestrafen, wer öffentlich und unter Umständen, unter denen sein Verhalten geeignet ist, durch unmittelbare Wahrnehmung berechtigtes Ärgernis zu erregen, eine geschlechtliche Handlung vornimmt. […] Wer wissentlich an einer Zusammenkunft mehrerer Menschen teilnimmt, die darauf abzielt, dass eine sexuelle Belästigung nach Abs. 1 Z 1 oder Abs. 1a begangen werde, ist, wenn es zu einer solchen Tat gekommen ist, mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. […] Wer eine sexuelle Belästigung nach Abs. 1 Z 1 oder Abs. 1a mit mindestens einer weiteren Person in verabredeter Verbindung begeht, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. […] Der Täter ist nach Abs. 1, 1a oder 1b nur zu bestrafen, wenn die Tat nicht nach einer anderen Bestimmung mit strengerer Strafe bedroht ist. Er ist im Fall des Abs. 1, 1a oder 1b nur mit Ermächtigung der verletzten Person zu verfolgen.“
* **§ 219 StGB:** „Wer öffentlich eine Ankündigung erläßt, die bestimmt ist, unzüchtigen Verkehr herbeizuführen, und die nach ihrem Inhalt geeignet ist, berechtigtes Ärgernis zu erregen, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul beschreibt die Tatbestände, die Strafdrohungen als `Rahmen` (lokal und schmal, kein allgemeiner Baustein), die Subsidiarität nach § 218 Abs 3 Satz 1 (Ausgang `verdraengt`, nicht: straflos) und die Ermächtigung
nach Abs 3 Satz 2 als eigene Frage der Verfolgbarkeit. „Tatbestand nicht erfüllt“ ist ein eigener Ausgang und nie „straflos“; fehlende Angaben führen zu `offen`.
Es gibt keinen Rat zu Straftaten; das Modul bildet nur die Rechtslage ab.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: § 218 (14 Treffer, 10 gespeichert und gelesen), § 219 (6 Treffer, 6 gespeichert und gelesen). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 202, OGH **RS0095733** (`ECLI:AT:OGH0002:1992:RS0095733`, 13Os20/92; 13Os56/03; 12Os46/05i; 14Os142/06y; 12Os131/07t; 12Os151/08k; 12Os5/09s; 12Os67/10k; 11Os11/13x; 11Os11/14y; 12Os23/14w; 13Os43/14v; 13Os45/15i; 12Os74/16y; 15Os63/17d; 11Os33/18i; 15Os74/19z; 11Os68/20i; 12Os58/20a; 14Os53/21g; 14Os104/21g; 14Os120/21k; 15Os12/22m; 15Os54/22p; 11Os117/22y; 13Os121/22a; 15Os38/22k; 14Os114/23f; 12Os131/24t; 14Os20/25k; 15Os40/26k; 2026-05-06): »Als geschlechtliche Handlungen im Sinne des § 202 StGB idF der StGNov 1989, BGBl 1989/242, sind solche objektiv erkennbar sexualbezogenen Handlungen anzusehen, die sowohl nach ihrer Bedeutung als auch nach Intensität und Dauer von einiger Erheblichkeit sind, so dass in ihnen nach den Wertmaßstäben eines sozial integrierten Durchschnittsmenschen eine unzumutbare, sozial störende Rechtsgutbeeinträchtigung im Intimbereich zu erblicken ist.« Begriff der geschlechtlichen Handlung (erkennbar sexualbezogen, von einiger Erheblichkeit; Wertung `geschlechtlicheHandlung`).
* § 218, OGH **RS0134495** (`ECLI:AT:OGH0002:2023:RS0134495`, 13Os70/23b; 2023-09-20): »Die Verletzung der Würde iSd § 218 Abs 1a StGB ist nicht am subjektiven Empfinden des Opfers zu messen, vielmehr ist insoweit ein objektiver Maßstab anzulegen.« Würdeverletzung nach Abs 1a ist objektiv zu bemessen (Wertung `wuerdeVerletzt`).
* § 218, OGH **RS0132459** (`ECLI:AT:OGH0002:2019:RS0132459`, 15Os161/18t; 2019-02-27): »Das Gesäß ist eine der Geschlechtssphäre zuzuordnende Körperstelle.« Das Gesäß ist eine der Geschlechtssphäre zuzuordnende Körperstelle (Wertung `intensiveBeruehrungKoerperstelle`).
* § 218, OGH **RS0128606** (`ECLI:AT:OGH0002:2013:RS0128606`, 11Os11/13x; 2013-02-12): »Fährt der Täter mit der Hand über das weibliche Gesäß, um der Frau in weiterer Folge zwischen den Schritt auf den Genitalbereich zu greifen, begründet dies §§ 15, 218 Abs 1 Z 1 StGB.« Beispiel: Fahren mit der Hand über das Gesäß, um an den Genitalbereich zu greifen, ist ein Versuch nach § 218 Abs 1 Z 1; Versuch nicht modelliert.
* § 208, OGH **RS0095341** (`ECLI:AT:OGH0002:1976:RS0095341`, 10Os116/76; 12Os129/78; 13Os119/80; 12Os173/89; 13Os8/05h; 14Os42/15f; 12Os8/19x; 2019-03-04): »Zum Unterschied von § 218 StGB setzt § 208 StGB die Absicht, seinen Geschlechtstrieb oder den anderer Personen zu erregen oder zu befriedigen, voraus.« Anders als § 208 verlangt § 218 keine Erregungsabsicht (kein Merkmal des Modells).
* § 218, OGH **RS0091902** (`ECLI:AT:OGH0002:1994:RS0091902`, 11Os190/93; 12Os119/05z; 4Ob4/13m; 13Os45/13m; 2Ds4/19i; 2019-07-04): »Für die öffentliche Begehung kommt es auf die konkrete Wahrnehmbarkeit durch einen größeren Personenkreis an, der erst ab (einem Richtwert von) etwa zehn Personen gegeben ist (WK-StGB - 2 § 69 Rz 2).« „Öffentlich“ verlangt konkrete Wahrnehmbarkeit für einen größeren Personenkreis, Richtwert etwa zehn Personen (Wertung `oeffentlich`).
* § 218, OGH **RS0095648** (`ECLI:AT:OGH0002:1980:RS0095648`, 12Os85/80; 12Os128/84; 11Os190/93; 1994-02-08): »Erfordert (nur) die konkrete Wahrnehmbarkeit durch einen größeren Personenkreis, die nur dann gegeben ist, wenn eine Wahrnehmung im Bereich naher Möglichkeit liegt.« Die konkrete Wahrnehmbarkeit muss im Bereich naher Möglichkeit liegen (Wertung `oeffentlich`).
* § 218, OGH **RS0095660** (`ECLI:AT:OGH0002:1978:RS0095660`, 12Os129/78; 12Os85/80; 12Os128/84; 13Os45/13m; 2013-07-02): »Der Tätervorsatz muß alle Tatbildmerkmale (öffentliche Begehung, Eignung, Ärgernis durch unmittelbare Wahrnehmung zu erregen) umfassen.« Der Vorsatz muss alle Tatbildmerkmale umfassen (Wertung `vorsatz`).
* § 219, OGH **RS0087825** (`ECLI:AT:OGH0002:1983:RS0087825`, 11Os155/82; 11Os197/82 (11Os17/83); 1983-05-25): »Eine den Tatbestand des § 219 StGB entsprechende Ankündigung begründet nicht mit rechtlicher Notwendigkeit (absolute) Unzüchtigkeit ihres Textes oder ihrer Darstellungen. Nur wenn sie sogenannte "harte Pornographie" enthält - und zwar als Inhaltselement und nicht als Ziel ihrer Ankündigung - kann eine solche Ankündigung (hier: sogenannte "Kontaktanzeigen") auch den Tatbestand des § 1 Abs 1 PornG erfüllen.« Auslegung von § 219: eine Ankündigung ist nicht notwendig „unzüchtig“; nur harte Pornographie als Inhalt kann diesen Schluss tragen (Wertung `ankuendigungBestimmt`).
* § 219, OGH **RS0095725** (`ECLI:AT:OGH0002:1975:RS0095725`, 9Os65/74; 10Os156/82; 1982-11-09): »Tatbestandsmäßig ist nur jene Annonce, die eindeutig eine in entsprechend aufdringlicher (abstoßender) Form geschehende Anbahnung von Sexualkontakten, die aus strafrechtlicher Sicht als relevanter Störfaktor zu werten sind, zum Inhalt hat.« Auslegung von § 219: nur eindeutig aufdringliche Anbahnung von Sexualkontakten (Wertung `ankuendigungBestimmt`).
* § 219, OGH **RS0095728** (`ECLI:AT:OGH0002:1971:RS0095728`, 10Os148/70; 10Os256/71; 10Os267/71; 10Os20/73; 9Os65/74; 1975-06-11): »Die "Ankündigung" im Sinne des Art VII StGNov 1929 muß ihrem Inhalt nach dazu bestimmt sein, Sexualbeziehungen in einer gegen die guten Sitten grob verstoßenden Weise wirklich zustandezubringen, mag dem Täter auch kein Erfolg beschieden sein. Die Ankündigung muß die Möglichkeit zu solchen Beziehungen unmittelbar (Gelegenheitsmacherei) eröffnen.« Auslegung von § 219: Die Ankündigung muss dazu bestimmt sein, Sexualbeziehungen tatsächlich zustande zu bringen (Wertung `ankuendigungBestimmt`).
* § 219, OGH **RS0095743** (`ECLI:AT:OGH0002:1975:RS0095743`, 9Os65/74; 1975-06-11): »Für die Frage, ob eine Anzeige bestimmt ist, unzüchtigen Verkehr herbeizuführen, ist nur ihr objektiver Sinn maßgebend; Ziel und Zweck müssen aus dem Inhalt der Anzeige unschwer erkannt werden können.« Auslegung von § 219: allein der objektive Sinn der Anzeige entscheidet (Wertung `ankuendigungBestimmt`).

Gelesen und gestrichen: RS0102637 (Verweisung), RS0072234 (Pornographiegesetz, Presseinhaltsdelikt), RS0087829 (Verfahrensrecht, Bezeichnung der Urteilstat), RS0095710 (Einzelfall zu einer Annonce).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung. Einige Rechtssätze (zu § 219) nutzen den früheren Begriff „unzüchtig“; das Modell folgt dem geltenden Wortlaut.

## Befunde

* **Subsidiarität (`subsidiaritaet`):** Ist die Tat nach einer anderen Bestimmung strenger bedroht, wird Abs 1, 1a und 1b verdrängt; Abs 2, 2a und 2b nicht (`verdraengt` ist nicht „straflos“).
* **Rahmen (`beispiele_218`):** Abs 1, 1a, 1b und 2 sechs Monate oder 360 Tagessätze; Abs 2a ein Jahr oder 720 Tagessätze; Abs 2b zwei Jahre.
* **Ermächtigung (`ermaechtigung_218`):** Nur bei Abs 1, 1a und 1b ist die Ermächtigung der verletzten Person Voraussetzung der Verfolgung.
* **§ 219 (`beispiele_219`):** Öffentliche Ankündigung, bestimmt zur Herbeiführung von Sexualverkehr, und geeignet, berechtigtes Ärgernis zu erregen.

**Annahmen:**
* „Öffentlich“, „berechtigtes Ärgernis“, „Würde verletzt“ und „bestimmt“ sind Wertungen mit der Voreinstellung `offen`.
* Die Ermächtigung (Abs 3 Satz 2) und die Subsidiarität (Satz 1) gelten nach dem Wortlaut nur für Abs 1, 1a und 1b; Abs 2a und 2b nennen sie nicht.

## Nicht modelliert

* Versuch, Beteiligung, Strafzumessung, Konkurrenz (die Frage einer strengeren Strafdrohung ist eine Eingabe), Tagessatzhöhe (§ 19), Übergangsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 218, 219 StGB (sexuelle Belästigung, Subsidiarität, Ermächtigung, Ankündigung), OGH RS0095733, RS0134495, RS0132459, RS0128606, RS0095341, RS0091902, RS0095648, RS0095660 | `subsidiaritaet`, `ermaechtigung_218`, `beispiele_219`

namespace AustrianLawLean.StGB.SexuelleBelaestigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe bis zu so vielen Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung. -/
inductive Ergebnis where
  /-- Kein Tatbestand erfüllt (nicht: straflos). -/
  | keinTatbestand
  /-- Tatbestand erfüllt, aber nach Abs 3 Satz 1 verdrängt, weil eine andere Bestimmung strenger bedroht (nicht: straflos). -/
  | verdraengt
  /-- Strafbar mit dem angegebenen Strafrahmen. -/
  | strafbar (r : Rahmen)
  /-- Strafbar; eine strengere Stufe ist offen, mindestens gilt der angegebene Rahmen. -/
  | strafbarRahmenOffen (grund : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Antwort auf „strafbar?“ als Wertung. -/
def Ergebnis.strafbarW : Ergebnis → Wertung
  | .strafbar _ => Wertung.ja
  | .strafbarRahmenOffen _ => Wertung.ja
  | .keinTatbestand => Wertung.nein
  | .verdraengt => Wertung.nein
  | .offen => Wertung.offen

/-- Stufenauswahl: Die Stufen stehen von der strengsten zur mildesten; die erste erfüllte (`ja`) bestimmt den Rahmen; eine offene Stufe lässt den Rahmen offen (mindestens der Rahmen der folgenden Stufen). -/
def waehle : List (Wertung × Rahmen) → Rahmen → Rahmen × Bool
  | [], grund => (grund, false)
  | (w, r) :: rest, grund =>
    match w with
    | ja => (r, false)
    | nein => waehle rest grund
    | offen => ((waehle rest grund).1, true)

/-- Ergebnis der Stufenauswahl: genauer Rahmen oder „strafbar, Rahmen offen“. -/
def stufenErgebnis (stufen : List (Wertung × Rahmen)) (grund : Rahmen) : Ergebnis :=
  if (waehle stufen grund).2 then .strafbarRahmenOffen (waehle stufen grund).1 else .strafbar (waehle stufen grund).1

/-- Sachverhalt zu § 218. -/
structure Sachverhalt where
  /-- Es liegt eine geschlechtliche Handlung vor (RS0095733). -/
  geschlechtlicheHandlung : Wertung := .offen
  /-- Die Handlung geschieht an der Person (Abs 1 Z 1). -/
  anIhr : Wertung := .offen
  /-- Die Handlung geschieht vor der Person unter Umständen, unter denen sie geeignet ist, berechtigtes Ärgernis zu erregen (Abs 1 Z 2). -/
  vorIhrAergernis : Wertung := .offen
  /-- Die Person wird durch die Handlung belästigt (Abs 1). -/
  belaestigt : Wertung := .offen
  /-- Intensive Berührung einer der Geschlechtssphäre zuzuordnenden Körperstelle (Abs 1a; RS0132459). -/
  intensiveBeruehrungKoerperstelle : Wertung := .offen
  /-- Die Würde der Person wird verletzt (Abs 1a; objektiver Maßstab, RS0134495). -/
  wuerdeVerletzt : Wertung := .offen
  /-- Die Bildaufnahme zeigt wesentlich menschliche Genitalien (oder ist eine vergleichbare bearbeitete Aufnahme oder künstlich erstelltes Material; Abs 1b). -/
  bildGenitalien : Wertung := .offen
  /-- Die Bildaufnahme wird im Wege einer Telekommunikation oder unter Verwendung eines Computersystems übermittelt (Abs 1b). -/
  bildUeberTelekommunikation : Wertung := .offen
  /-- Die Übermittlung geschieht unaufgefordert (Abs 1b). -/
  bildUnaufgefordert : Wertung := .offen
  /-- Die Übermittlung geschieht absichtlich (Abs 1b). -/
  bildAbsichtlich : Wertung := .offen
  /-- Die Handlung geschieht öffentlich und unter Umständen, die geeignet sind, durch unmittelbare Wahrnehmung berechtigtes Ärgernis zu erregen (Abs 2; RS0091902, RS0095648). -/
  oeffentlichAergernis : Wertung := .offen
  /-- Teilnahme an einer Zusammenkunft mehrerer Menschen (Abs 2a). -/
  zusammenkunftTeilnahme : Wertung := .offen
  /-- Die Teilnahme geschieht wissentlich in Bezug auf das Abzielen der Zusammenkunft (Abs 2a). -/
  zusammenkunftWissentlich : Wertung := .offen
  /-- Die Zusammenkunft zielt darauf ab, dass eine sexuelle Belästigung nach Abs 1 Z 1 oder Abs 1a begangen werde (Abs 2a). -/
  zusammenkunftZielt : Wertung := .offen
  /-- Es ist zu einer solchen Tat gekommen (Abs 2a). -/
  tatBegangen : Wertung := .offen
  /-- Tat nach Abs 1 Z 1 oder Abs 1a mit mindestens einer weiteren Person in verabredeter Verbindung (Abs 2b). -/
  verabredeteVerbindung : Wertung := .offen
  /-- Vorsatz, der alle Tatbildmerkmale umfasst (RS0095660). -/
  vorsatz : Wertung := .offen
  /-- Die Tat ist nach einer anderen Bestimmung mit strengerer Strafe bedroht (Abs 3 Satz 1). -/
  strengereBestimmung : Wertung := .offen
  deriving Repr

/-- Tatbestand Abs 1: Belästigung durch geschlechtliche Handlung an ihr oder vor ihr unter ärgerniserregenden Umständen.
    @key p218/abs1/satz1
    @key p218/abs1/z1
    @key p218/abs1/z2 -/
def tatbestand1 (s : Sachverhalt) : Wertung :=
  und (und (und s.geschlechtlicheHandlung s.belaestigt) (oder s.anIhr s.vorIhrAergernis)) s.vorsatz

/-- Tatbestand Abs 1a: intensive Berührung, Würdeverletzung.
    @key p218/abs1a -/
def tatbestand1a (s : Sachverhalt) : Wertung :=
  und (und s.intensiveBeruehrungKoerperstelle s.wuerdeVerletzt) s.vorsatz

/-- Tatbestand Abs 1b: Belästigung durch unaufgeforderte und absichtliche Übermittlung einer Bildaufnahme mit Genitalien im Wege einer Telekommunikation oder eines Computersystems.
    @key p218/abs1b -/
def tatbestand1b (s : Sachverhalt) : Wertung :=
  und (und (und s.bildGenitalien s.bildUeberTelekommunikation) (und s.bildUnaufgefordert s.bildAbsichtlich)) (und s.belaestigt s.vorsatz)

/-- Tatbestand Abs 2: öffentliche geschlechtliche Handlung.
    @key p218/abs2 -/
def tatbestand2 (s : Sachverhalt) : Wertung :=
  und (und s.geschlechtlicheHandlung s.oeffentlichAergernis) s.vorsatz

/-- Tatbestand Abs 2a: Teilnahme an einer Zusammenkunft, wenn es zu der Tat gekommen ist.
    @key p218/abs2a -/
def tatbestand2a (s : Sachverhalt) : Wertung :=
  und (und s.zusammenkunftTeilnahme s.zusammenkunftWissentlich) (und s.zusammenkunftZielt s.tatBegangen)

/-- Tatbestand Abs 2b: Tat nach Abs 1 Z 1 oder 1a in verabredeter Verbindung.
    @key p218/abs2b -/
def tatbestand2b (s : Sachverhalt) : Wertung :=
  und (oder (und (und (und s.geschlechtlicheHandlung s.anIhr) s.belaestigt) s.vorsatz) (tatbestand1a s)) s.verabredeteVerbindung

/-- Strafdrohung Abs 1, 1a, 1b und 2: Freiheitsstrafe bis zu sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen.
    @key p218/abs1/s1 -/
def rahmenGrund : Rahmen := ⟨6, some 360⟩

/-- Strafdrohung Abs 2a: Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen. -/
def rahmen2a : Rahmen := ⟨12, some 720⟩

/-- Strafdrohung Abs 2b: Freiheitsstrafe bis zu zwei Jahren. -/
def rahmen2b : Rahmen := ⟨24, none⟩

/-- Subsidiarität (Abs 3 Satz 1): Abs 1, 1a und 1b gelten nur, wenn die Tat nicht nach einer anderen Bestimmung strenger bedroht ist.
    @key p218/abs3/satz1 -/
def strafbarGrund (s : Sachverhalt) : Wertung :=
  oder
    (und (oder (oder (tatbestand1 s) (tatbestand1a s)) (tatbestand1b s)) (nicht s.strengereBestimmung))
    (tatbestand2 s)

/-- Ergebnis: kein Tatbestand, verdrängt oder die Strafe nach der strengsten erfüllten Stufe. -/
def beurteile (s : Sachverhalt) : Ergebnis :=
  let tb := oder (oder (oder (tatbestand1 s) (tatbestand1a s)) (tatbestand1b s)) (oder (tatbestand2 s) (tatbestand2a s))
  let st := oder (oder (strafbarGrund s) (tatbestand2a s)) (tatbestand2b s)
  match tb, st with
  | nein, _ => .keinTatbestand
  | _, nein => .verdraengt
  | _, ja => stufenErgebnis [(tatbestand2b s, rahmen2b), (tatbestand2a s, rahmen2a)] rahmenGrund
  | _, _ => .offen

/-- Die Absätze, bei denen die Verfolgung eine Ermächtigung verlangt. -/
inductive Absatz where
  | abs1 | abs1a | abs1b | abs2 | abs2a | abs2b
  deriving DecidableEq, Repr

/-- Verfolgbarkeit (Abs 3 Satz 2): Nur im Fall des Abs 1, 1a oder 1b ist die Ermächtigung der verletzten Person nötig.
    @key p218/abs3/satz2 -/
def verfolgbar (a : Absatz) (ermaechtigung : Bool) : Bool :=
  match a with
  | .abs1 => ermaechtigung
  | .abs1a => ermaechtigung
  | .abs1b => ermaechtigung
  | _ => true

/-- Ein vollständig bestimmter Sachverhalt ohne Tatbestand (Ausgangspunkt der Beispiele). -/
def voll : Sachverhalt :=
  { geschlechtlicheHandlung := .ja, anIhr := .nein, vorIhrAergernis := .nein, belaestigt := .nein,
    intensiveBeruehrungKoerperstelle := .nein, wuerdeVerletzt := .nein, bildGenitalien := .nein, bildUeberTelekommunikation := .ja, bildUnaufgefordert := .ja, bildAbsichtlich := .ja,
    oeffentlichAergernis := .nein, zusammenkunftTeilnahme := .ja, zusammenkunftWissentlich := .ja, zusammenkunftZielt := .ja, tatBegangen := .nein, verabredeteVerbindung := .nein,
    vorsatz := .ja, strengereBestimmung := .nein }

/-- Befund: jede Begehungsform mit ihrem Rahmen; fehlendes Tatbestandsmerkmal: kein Tatbestand; offene Wertungen bleiben offen. -/
theorem beispiele_218 :
    beurteile voll = .keinTatbestand ∧
    beurteile { voll with anIhr := .ja, belaestigt := .ja } = .strafbar ⟨6, some 360⟩ ∧
    beurteile { voll with vorIhrAergernis := .ja, belaestigt := .ja } = .strafbar ⟨6, some 360⟩ ∧
    beurteile { voll with vorIhrAergernis := .ja, belaestigt := .nein } = .keinTatbestand ∧
    beurteile { voll with anIhr := .ja, belaestigt := .ja, vorsatz := .nein } = .keinTatbestand ∧
    beurteile { voll with anIhr := .ja, belaestigt := .ja, geschlechtlicheHandlung := .nein } = .keinTatbestand ∧
    beurteile { voll with intensiveBeruehrungKoerperstelle := .ja, wuerdeVerletzt := .ja } = .strafbar ⟨6, some 360⟩ ∧
    beurteile { voll with intensiveBeruehrungKoerperstelle := .ja, wuerdeVerletzt := .nein } = .keinTatbestand ∧
    beurteile { voll with bildGenitalien := .ja, belaestigt := .ja } = .strafbar ⟨6, some 360⟩ ∧
    beurteile { voll with oeffentlichAergernis := .ja } = .strafbar ⟨6, some 360⟩ ∧
    beurteile { voll with oeffentlichAergernis := .ja, vorsatz := .nein } = .keinTatbestand ∧
    beurteile { voll with tatBegangen := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with anIhr := .ja, belaestigt := .ja, verabredeteVerbindung := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with anIhr := .ja, belaestigt := .ja, verabredeteVerbindung := .nein } = .strafbar ⟨6, some 360⟩ ∧
    beurteile { voll with intensiveBeruehrungKoerperstelle := .ja, wuerdeVerletzt := .ja, verabredeteVerbindung := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with anIhr := .ja, belaestigt := .offen } = .offen ∧
    beurteile { voll with anIhr := .ja, belaestigt := .ja, verabredeteVerbindung := .offen } = .strafbarRahmenOffen ⟨6, some 360⟩ ∧
    beurteile { voll with anIhr := .ja, belaestigt := .ja, tatBegangen := .offen } = .strafbarRahmenOffen ⟨6, some 360⟩ := by
  decide

/-- Befund (Abs 3 Satz 1): Eine strengere Bestimmung verdrängt Abs 1, 1a und 1b, nicht Abs 2, 2a und 2b; „verdrängt“ ist nicht „straflos“. -/
theorem subsidiaritaet :
    beurteile { voll with anIhr := .ja, belaestigt := .ja, strengereBestimmung := .ja } = .verdraengt ∧
    beurteile { voll with bildGenitalien := .ja, belaestigt := .ja, strengereBestimmung := .ja } = .verdraengt ∧
    beurteile { voll with intensiveBeruehrungKoerperstelle := .ja, wuerdeVerletzt := .ja, strengereBestimmung := .ja } = .verdraengt ∧
    beurteile { voll with oeffentlichAergernis := .ja, strengereBestimmung := .ja } = .strafbar ⟨6, some 360⟩ ∧
    beurteile { voll with tatBegangen := .ja, strengereBestimmung := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with anIhr := .ja, belaestigt := .ja, verabredeteVerbindung := .ja, strengereBestimmung := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with anIhr := .ja, belaestigt := .ja, strengereBestimmung := .offen } = .offen ∧
    beurteile { voll with anIhr := .ja, belaestigt := .offen, strengereBestimmung := .ja } = .verdraengt ∧
    beurteile { voll with strengereBestimmung := .ja } = .keinTatbestand := by
  decide

/-- Befund (Abs 3 Satz 2): Ermächtigung nur bei Abs 1, 1a und 1b nötig. -/
theorem ermaechtigung_218 :
    verfolgbar .abs1 false = false ∧ verfolgbar .abs1 true = true ∧ verfolgbar .abs1a false = false ∧ verfolgbar .abs1b false = false ∧
    verfolgbar .abs2 false = true ∧ verfolgbar .abs2a false = true ∧ verfolgbar .abs2b false = true := by
  decide

/-- Befund: Die Ausgänge als Wertung (`strafbarW`). -/
theorem strafbarW_ausgaenge :
    Ergebnis.strafbarW .keinTatbestand = Wertung.nein ∧ Ergebnis.strafbarW .verdraengt = Wertung.nein ∧
    Ergebnis.strafbarW (.strafbar rahmenGrund) = Wertung.ja ∧ Ergebnis.strafbarW (.strafbarRahmenOffen rahmenGrund) = Wertung.ja ∧
    Ergebnis.strafbarW .offen = Wertung.offen := by
  decide

/-- Sachverhalt zu § 219. -/
structure Ankuendigung where
  /-- Die Ankündigung ergeht öffentlich. -/
  oeffentlich : Wertung := .offen
  /-- Die Ankündigung ist bestimmt, Sexualverkehr herbeizuführen (objektiver Sinn, RS0095743; eindeutig, RS0095725). -/
  ankuendigungBestimmt : Wertung := .offen
  /-- Die Ankündigung ist nach ihrem Inhalt geeignet, berechtigtes Ärgernis zu erregen. -/
  aergernisGeeignet : Wertung := .offen
  deriving Repr

/-- Tatbestand und Strafdrohung nach § 219: sechs Monate oder 360 Tagessätze.
    @key p219/t1 -/
def beurteile219 (s : Ankuendigung) : Ergebnis :=
  match und (und s.oeffentlich s.ankuendigungBestimmt) s.aergernisGeeignet with
  | ja => .strafbar ⟨6, some 360⟩
  | nein => .keinTatbestand
  | offen => .offen

/-- Befund (§ 219): Alle drei Merkmale nötig. -/
theorem beispiele_219 :
    beurteile219 ⟨.ja, .ja, .ja⟩ = .strafbar ⟨6, some 360⟩ ∧
    beurteile219 ⟨.nein, .ja, .ja⟩ = .keinTatbestand ∧
    beurteile219 ⟨.ja, .nein, .ja⟩ = .keinTatbestand ∧
    beurteile219 ⟨.ja, .ja, .nein⟩ = .keinTatbestand ∧
    beurteile219 ⟨.ja, .ja, .offen⟩ = .offen ∧
    beurteile219 ⟨.offen, .nein, .ja⟩ = .keinTatbestand := by
  decide

/-- Befund (Abs 2b): Nur eine Tat nach Abs 1 Z 1 (an ihr) oder Abs 1a in verabredeter Verbindung; die Z 2 (vor ihr) genügt nicht; alle Merkmale der Grundtat sind nötig. -/
theorem verabredete_verbindung_2b :
    tatbestand2b { voll with anIhr := .ja, belaestigt := .ja, verabredeteVerbindung := .ja } = ja ∧
    tatbestand2b { voll with anIhr := .ja, belaestigt := .nein, verabredeteVerbindung := .ja } = nein ∧
    tatbestand2b { voll with anIhr := .ja, belaestigt := .ja, vorsatz := .nein, verabredeteVerbindung := .ja } = nein ∧
    beurteile { voll with anIhr := .ja, belaestigt := .ja, vorsatz := .nein, verabredeteVerbindung := .ja } = .keinTatbestand ∧
    tatbestand2b { voll with anIhr := .nein, belaestigt := .ja, verabredeteVerbindung := .ja } = nein ∧
    tatbestand2b { voll with anIhr := .ja, belaestigt := .ja, geschlechtlicheHandlung := .nein, verabredeteVerbindung := .ja } = nein ∧
    tatbestand2b { voll with vorIhrAergernis := .ja, belaestigt := .ja, verabredeteVerbindung := .ja } = nein ∧
    tatbestand2b { voll with intensiveBeruehrungKoerperstelle := .ja, wuerdeVerletzt := .ja, verabredeteVerbindung := .ja } = ja ∧
    tatbestand2b { voll with intensiveBeruehrungKoerperstelle := .ja, wuerdeVerletzt := .ja, verabredeteVerbindung := .nein } = nein ∧
    tatbestand2a { voll with tatBegangen := .ja } = ja ∧ tatbestand2a { voll with tatBegangen := .nein } = nein ∧
    tatbestand2a { voll with tatBegangen := .offen } = offen ∧
    tatbestand2a { voll with tatBegangen := .ja, zusammenkunftTeilnahme := .nein } = nein ∧
    tatbestand2a { voll with tatBegangen := .ja, zusammenkunftWissentlich := .nein } = nein ∧
    tatbestand2a { voll with tatBegangen := .ja, zusammenkunftZielt := .nein } = nein ∧
    tatbestand1b { voll with bildGenitalien := .ja, belaestigt := .ja } = ja ∧
    tatbestand1b { voll with bildGenitalien := .ja, belaestigt := .ja, bildUeberTelekommunikation := .nein } = nein ∧
    tatbestand1b { voll with bildGenitalien := .ja, belaestigt := .ja, bildUnaufgefordert := .nein } = nein ∧
    tatbestand1b { voll with bildGenitalien := .ja, belaestigt := .ja, bildAbsichtlich := .nein } = nein ∧
    tatbestand1b { voll with bildGenitalien := .ja, belaestigt := .nein } = nein ∧
    tatbestand1b { voll with bildGenitalien := .ja, belaestigt := .ja, vorsatz := .nein } = nein := by
  decide

end AustrianLawLean.StGB.SexuelleBelaestigung
