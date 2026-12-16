import AustrianLawLean.StGB.Gemeingefaehrdung

/-!
# Massenvernichtungswaffen, Kernmaterial, radioaktive Stoffe und ozonabbauende Stoffe (§§ 177a bis 177e StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 177a (`NOR40208389`), § 177b (`NOR40208390`), § 177c (`NOR40173676`),
§ 177d (`NOR40173677`), § 177e (`NOR40173678`). Keine kundgemachte künftige Fassung gelesen.

Das Modul baut auf `StGB.Gemeingefaehrdung` auf (Folgenstufen der §§ 169 Abs 3 und 170 Abs 2, `Umweltgefahr`, `Umwelterfolg`, Wertgrenze von
50 000 Euro, Stufenwahl).

Zitate:
* **§ 177a Abs 1:** „Wer zur Massenvernichtung bestimmte und geeignete nukleare, radiologische, biologische oder chemische Kampfmittel […] herstellt, verarbeitet oder zum Zweck der Herstellung entwickelt, […] in das Inland einführt, aus dem Inland ausführt oder durch das Inland durchführt oder […] erwirbt, besitzt oder einem anderen überläßt oder verschafft, […] ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 177a Abs 2:** „Weiß der Täter, daß die Kampfmittel in ein Gebiet gelangen sollen, in dem ein Krieg oder ein bewaffneter Konflikt ausgebrochen ist oder unmittelbar auszubrechen droht, so ist er mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, weiß er aber, daß die Kampfmittel zum Einsatz gelangen sollen, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 177b Abs 1:** „Wer entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag Kernmaterial herstellt, bearbeitet, verarbeitet, verwendet, besitzt, beseitigt, befördert, in das Inland einführt, aus dem Inland ausführt oder durch das Inland durchführt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 177b Abs 2:** „Ebenso ist zu bestrafen, wer entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag radioaktive Stoffe oder Strahleneinrichtungen so herstellt, bearbeitet, verarbeitet, verwendet, besitzt, beseitigt, befördert, in das Inland einführt, aus dem Inland ausführt oder durch das Inland durchführt, dass dadurch […] eine Gefahr für das Leben oder einer schweren Körperverletzung (§ 84 Abs. 1) eines anderen oder sonst für die Gesundheit oder körperliche Sicherheit einer größeren Zahl von Menschen, […] eine Gefahr für den Tier- oder Pflanzenbestand in erheblichem Ausmaß, […] eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft oder […] ein Beseitigungsaufwand, der 50 000 Euro übersteigt, […] entstehen kann.“
* **§ 177b Abs 3 Satz 1:** „Wer entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag Kernmaterial oder radioaktive Stoffe herstellt, bearbeitet, verarbeitet, verwendet, besitzt, beseitigt, befördert, in das Inland einführt, aus dem Inland ausführt oder durch das Inland durchführt und dadurch die Gefahr herbeiführt, dass Kernmaterial oder radioaktive Stoffe der Herstellung oder Verarbeitung von zur Massenvernichtung geeigneten nuklearen oder radiologischen Kampfmitteln zugänglich werden, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 177b Abs 3 Satz 2:** „Ebenso ist zu bestrafen, wer eine der in Abs. 1 oder Abs. 2 erwähnten Handlungen gewerbsmäßig begeht.“
* **§ 177b Abs 4 Satz 1:** „Wird durch eine der im Abs. 1 oder Abs. 2 erwähnten Handlungen die im § 171 Abs. 1 genannte Gefahr herbeigeführt, der Tier- oder Pflanzenbestand erheblich geschädigt oder eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft bewirkt, so ist der Täter mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 177b Abs 4 Satz 2:** „Hat die Tat eine der im § 169 Abs. 3 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 177b Abs 5:** „Der Begriff Kernmaterial bezeichnet Ausgangsmaterial und besonderes spaltbares Material sowie Ausrüstung, Technologie und Material, die dem Sicherheitskontrollsystem nach dem Sicherheitskontrollgesetz 1991, BGBl. Nr. 415/1992, unterliegen. Der Begriff radioaktive Stoffe bezeichnet Stoffe, die ein oder mehrere Radionuklide enthalten, sofern deren Aktivität oder Konzentration nach dem Stand der Technik im Zusammenhang mit dem Strahlenschutz nicht außer Acht gelassen werden kann; Gegenstände, die radioaktive Stoffe enthalten oder an deren Oberfläche sich solche Stoffe befinden, stehen radioaktiven Stoffen gleich. Unter Strahleneinrichtungen sind solche Geräte oder Anlagen zu verstehen, die, ohne radioaktive Stoffe zu enthalten, imstande sind, ionisierende Strahlung auszusenden, und deren Betrieb einer Bewilligungspflicht nach dem Strahlenschutzgesetz, BGBl. Nr. 227/1969 in der jeweils geltenden Fassung, unterliegt.“
* **§ 177c Abs 1:** „Wer fahrlässig entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag eine der im § 177b Abs. 1, 2 oder 3 mit Strafe bedrohten Handlungen begeht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 177c Abs 2:** „Wird durch die Tat die im § 171 Abs. 1 genannte Gefahr herbeigeführt, der Tier- oder Pflanzenbestand erheblich geschädigt oder eine lange Zeit andauernde Verschlechterung des Zustands eines Gewässers, des Bodens oder der Luft bewirkt, so ist der Täter mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. Hat die Tat eine der im § 170 Abs. 2 genannten Folgen, so sind die dort angedrohten Strafen zu verhängen.“
* **§ 177d:** „Wer Stoffe, die zum Abbau der Ozonschicht beitragen, entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag herstellt, einführt, ausführt, in Verkehr setzt oder verwendet, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 177e:** „Wer grob fahrlässig (§ 6 Abs. 3) entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag eine der im § 177d mit Strafe bedrohten Handlungen begeht, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 177a, 177b, 177c, 177d und 177e (je 0 Treffer). Nicht abgefragt: VwGH und VfGH.
Es gibt daher keinen Rechtssatz, der eine Auslegung dieser Paragraphen stützt oder einschränkt; alle unbestimmten Merkmale (Kampfmittel, Kernmaterial,
radioaktive Stoffe, Strahleneinrichtungen, „entstehen kann“, gewerbsmäßig) bleiben Wertungen des Aufrufers.

## Spannungen

Keine belegten. Der Wortlaut von § 177b Abs 4 Satz 2 und § 177c Abs 2 Satz 2 („Hat die Tat eine der im § 169 Abs. 3 genannten Folgen“, bei § 177c Abs 2 Satz 2 mit § 170 Abs. 2) lässt offen, welche Tat gemeint ist
(siehe Befunde, Annahmen); eine Rechtsprechung dazu liegt nicht vor.

## Befunde

* **Stufen des § 177b (`beurteile177b`, `stufen177b_ordnung`):** Grundrahmen bis zu drei Jahren (Abs 1, 2), sechs Monate bis fünf Jahre (Abs 3, auch gewerbsmäßig nach Satz 2), ein bis zehn Jahre (Abs 4 Satz 1) und
  bei den Folgen des § 169 Abs 3 fünf bis fünfzehn und zehn bis zwanzig Jahre (Abs 4 Satz 2). Die strengste erfüllte Stufe bestimmt den Rahmen; eine offene strengere Stufe lässt das Ergebnis offen
  (`beurteile177b_offene_stufe`).
* **Fahrlässig nie strenger (`fahrlaessig_nie_strenger`):** § 177c hat in jeder Stufe eine niedrigere Obergrenze als § 177b.
* **Die Grenze von 50 000 Euro (`abs2_grenze_50000`):** „übersteigt“ ist streng: genau 50 000 Euro Beseitigungsaufwand genügen für Abs 2 Z 4 nicht, ein Cent mehr genügt.
* **Vergehen und Verbrechen (`verbrechen_oder_vergehen`):** Abs 1 und 2 des § 177b (drei Jahre) sind noch Vergehen, Abs 3 (fünf Jahre) ist ein Verbrechen.
* **Annahmen:** Alle Merkmale sind Wertungen (Voreinstellung `offen`); der Vorsatz ist ein Parameter (§ 7 Abs 1), bei § 177a Abs 2 das Wissen. „Die Tat“ in § 177b Abs 4 Satz 2 und § 177c Abs 2 Satz 2 ist wie in §§ 180 bis 181e ein Parameter (`FolgenBezug`, `folgenBezug_lesarten`): die Grundtat (bei § 177b Abs 4 Satz 2 die Handlung nach Abs 1 oder 2, nicht nach Abs 3, wie Abs 4 Satz 1 sagt; Wortlautfrage: ob Abs 3 zur Grundtat zählt, ist nicht entschieden, das Modell folgt dem Wortlaut des Abs 4 Satz 1) oder nur die Tat nach Satz 1 mit Erfolg; die Sätze
  `beurteile177b_stufen` und `beurteile177c_stufen` gehen von der Tat mit Erfolg aus. § 177c Abs 1 wird auf alle Handlungen des § 177b Abs 1 bis 3 bezogen, einschließlich der gewerbsmäßigen nach Abs 3 Satz 2, wie der Wortlaut
  sagt („Abs. 1, 2 oder 3“). Die Fahrlässigkeit ist eine einzige Wertung (keine Lesarten wie in §§ 170, 174; dazu liegt keine Rechtsprechung vor).

## Nicht modelliert

* @nicht-modelliert p177b/abs5: Begriffsbestimmungen (Kernmaterial, radioaktive Stoffe, Strahleneinrichtungen); sie verweisen auf das Sicherheitskontrollgesetz 1991 und das Strahlenschutzgesetz, die hier nicht erfasst sind; die Begriffe sind Wertungen der Eingabe.
* Versuch, Beteiligung, Konkurrenzen, Strafzumessung, Verjährung, „gewerbsmäßig“ (§ 70) und „weiß“ (§ 5 Abs 3) im Einzelnen, die Verwaltungsvorschriften, gegen die gehandelt wird („entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag“ ist eine Wertung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 177a–177e StGB (Massenvernichtungswaffen, Kernmaterial, radioaktive Stoffe, ozonabbauende Stoffe; Stufen, Grenze 50 000 Euro; keine Rechtsprechung gefunden) | `beurteile177a_stufen`, `abs2_grenze_50000`, `beurteile177b_stufen`, `beurteile177b_offene_stufe`, `fahrlaessig_nie_strenger`, `ohne_vorsatz_faellt_auf_177c`

namespace AustrianLawLean.StGB.Kernmaterial

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.GefahrRahmen (Rahmen Ergebnis aus)
open AustrianLawLean.StGB.AllgemeinerTeil (deliktsart Deliktsart)
open AustrianLawLean.StGB.Gemeingefaehrdung

/-! ## § 177a: Herstellung und Verbreitung von Massenvernichtungswaffen -/

/-- Sachverhalt zu § 177a. -/
structure Kampfmittel where
  /-- Es handelt sich um zur Massenvernichtung bestimmte und geeignete nukleare, radiologische, biologische oder chemische Kampfmittel (Wertung). -/
  massenvernichtung : Wertung := .offen
  /-- Z 1: herstellen, verarbeiten oder zum Zweck der Herstellung entwickeln (Wertung). -/
  herstellen : Wertung := .offen
  /-- Z 2: in das Inland einführen, aus dem Inland ausführen oder durch das Inland durchführen (Wertung). -/
  verbringen : Wertung := .offen
  /-- Z 3: erwerben, besitzen, einem anderen überlassen oder verschaffen (Wertung). -/
  erwerben : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Abs 2: Der Täter weiß, dass die Kampfmittel in ein Gebiet gelangen sollen, in dem ein Krieg oder bewaffneter Konflikt ausgebrochen ist oder
      unmittelbar auszubrechen droht (Wertung). -/
  weissKonfliktgebiet : Wertung := .offen
  /-- Abs 2: Der Täter weiß, dass die Kampfmittel zum Einsatz gelangen sollen (Wertung). -/
  weissEinsatz : Wertung := .offen

/-- Die Strafdrohungen des § 177a: Abs 1 ein bis zehn Jahre, Abs 2 fünf bis fünfzehn Jahre, bei Wissen um den Einsatz zehn bis zwanzig Jahre oder
    lebenslang (Untergrenze zehn Jahre, Obergrenze lebenslang). -/
def rahmen177a : Stufenrahmen :=
  ⟨Rahmen.vonBis 12 120, Rahmen.vonBis 60 180, Rahmen.vonBisLebenslang 120⟩

/-- Der Tatbestand nach Abs 1: Kampfmittel und eine der Handlungen der Z 1 bis Z 3. -/
def Kampfmittel.tatbestand (k : Kampfmittel) : Wertung :=
  und k.massenvernichtung (oder (oder k.herstellen k.verbringen) k.erwerben)

/-- **§ 177a StGB:** Abs 1 mit dem Grundrahmen; Abs 2 hebt ihn bei Wissen um das Konfliktgebiet und bei Wissen um den Einsatz (die höhere Stufe geht vor).
    @key p177a/abs1
    @key p177a/abs2 -/
def beurteile177a (k : Kampfmittel) : Ergebnis :=
  rahmen177a.beurteileStufe (und k.tatbestand k.vorsatz) (stufeNach k.weissEinsatz k.weissKonfliktgebiet)

/-! ## §§ 177b und 177c: Kernmaterial, radioaktive Stoffe, Strahleneinrichtungen -/

/-- Sachverhalt zu §§ 177b und 177c (Tatseite). -/
structure Umgang where
  /-- Die Handlung geschieht entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag (Wertung). -/
  entgegen : Wertung := .offen
  /-- Umgang mit Kernmaterial (herstellen, bearbeiten, verarbeiten, verwenden, besitzen, beseitigen, befördern, ein-, aus-, durchführen; Wertung). -/
  umgangKernmaterial : Wertung := .offen
  /-- Umgang mit radioaktiven Stoffen (Wertung). -/
  umgangRadioaktiveStoffe : Wertung := .offen
  /-- Umgang mit Strahleneinrichtungen (Wertung). -/
  umgangStrahleneinrichtungen : Wertung := .offen
  /-- Abs 2: Die Gefahr, die entstehen kann (Z 1 bis Z 4). -/
  gefahr : Umweltgefahr
  /-- Abs 3 Satz 1: Es wird die Gefahr herbeigeführt, dass Kernmaterial oder radioaktive Stoffe der Herstellung oder Verarbeitung von zur
      Massenvernichtung geeigneten nuklearen oder radiologischen Kampfmitteln zugänglich werden (Wertung). -/
  zugaenglichMassenvernichtung : Wertung := .offen
  /-- Abs 3 Satz 2: Die Handlung nach Abs 1 oder Abs 2 wird gewerbsmäßig begangen (§ 70; Wertung). -/
  gewerbsmaessig : Wertung := .offen

/-- Die Handlung des Abs 1: entgegen der Vorschrift Kernmaterial. -/
def Umgang.abs1 (u : Umgang) : Wertung := und u.entgegen u.umgangKernmaterial

/-- Die Handlung des Abs 2: entgegen der Vorschrift radioaktive Stoffe oder Strahleneinrichtungen, so dass eine der Gefahren entstehen kann. -/
def Umgang.abs2 (u : Umgang) : Wertung :=
  und u.entgegen (und (oder u.umgangRadioaktiveStoffe u.umgangStrahleneinrichtungen) u.gefahr.moeglich)

/-- Die Handlung des Abs 3 Satz 1: entgegen der Vorschrift Kernmaterial oder radioaktive Stoffe, so dass sie der Massenvernichtung zugänglich werden können. -/
def Umgang.abs3Satz1 (u : Umgang) : Wertung :=
  und u.entgegen (und (oder u.umgangKernmaterial u.umgangRadioaktiveStoffe) u.zugaenglichMassenvernichtung)

/-- Die Handlung des Abs 3 Satz 2: eine Handlung des Abs 1 oder Abs 2 gewerbsmäßig. -/
def Umgang.abs3Satz2 (u : Umgang) : Wertung := und u.gewerbsmaessig (oder u.abs1 u.abs2)

/-- Irgendeine Handlung des § 177b Abs 1 bis 3. -/
def Umgang.irgendeine (u : Umgang) : Wertung :=
  oder (oder (oder u.abs1 u.abs2) u.abs3Satz1) u.abs3Satz2

/-- Grundrahmen der Abs 1 und 2: Freiheitsstrafe bis zu drei Jahren. -/
def rahmen177bGrund : Rahmen := Rahmen.bis' 36

/-- Rahmen des Abs 3: sechs Monate bis zu fünf Jahren (Satz 1; Satz 2 „ebenso“). -/
def rahmen177bAbs3 : Rahmen := Rahmen.vonBis 6 60

/-- Rahmen des Abs 4 Satz 1: ein bis zu zehn Jahren; Satz 2 verweist auf § 169 Abs 3 (`vorsatzFolgen`). -/
def rahmen177bAbs4 : Rahmen := Rahmen.vonBis 12 120

/-- Die Stufen des § 177b, von der strengsten zur mildesten: Abs 4 Satz 2 (zweite und erste Folgenstufe), Abs 4 Satz 1, Abs 3. -/
def stufen177b (l : FolgenBezug) (u : Umgang) (e : Umwelterfolg) (f : Folgen) : List (Wertung × Rahmen) :=
  let abs4 := und (oder u.abs1 u.abs2) e.mitGefahr171
  let bezug := match l with
    | .anTat => oder u.abs1 u.abs2
    | .anErfolg => abs4
  [(und bezug f.todGroesserZahl, vorsatzFolgen.zweite), (und bezug f.erste, vorsatzFolgen.erste),
   (abs4, rahmen177bAbs4), (oder u.abs3Satz1 u.abs3Satz2, rahmen177bAbs3)]

/-- **§ 177b StGB:** vorsätzlich; die strengste erfüllte Stufe bestimmt den Rahmen, eine offene strengere lässt das Ergebnis offen.
    @key p177b/abs1
    @key p177b/abs2
    @key p177b/abs3
    @key p177b/abs4 -/
def beurteile177b (l : FolgenBezug) (u : Umgang) (vorsatz : Wertung) (e : Umwelterfolg) (f : Folgen) : Ergebnis :=
  beurteileWahl (und vorsatz u.irgendeine) (waehleStufe rahmen177bGrund (stufen177b l u e f))

/-- Die Stufen des § 177c Abs 2, von der strengsten zur mildesten: § 170 Abs 2 (zweite, erste Folgenstufe), Abs 2 Satz 1 (bis zu zwei Jahren). -/
def stufen177c (l : FolgenBezug) (u : Umgang) (e : Umwelterfolg) (f : Folgen) : List (Wertung × Rahmen) :=
  let bezug := match l with
    | .anTat => u.irgendeine
    | .anErfolg => e.mitGefahr171
  [(und bezug f.todGroesserZahl, fahrlaessigFolgen.zweite), (und bezug f.erste, fahrlaessigFolgen.erste),
   (e.mitGefahr171, Rahmen.bis' 24)]

/-- **§ 177c StGB:** fahrlässig; Abs 1 mit Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen, Abs 2 mit dem Erfolg bis zu zwei Jahren
    und den Folgen des § 170 Abs 2.
    @key p177c/abs1
    @key p177c/abs2 -/
def beurteile177c (l : FolgenBezug) (u : Umgang) (fahrlaessig : Wertung) (e : Umwelterfolg) (f : Folgen) : Ergebnis :=
  beurteileWahl (und fahrlaessig u.irgendeine) (waehleStufe fahrlaessigFolgen.grund (stufen177c l u e f))

/-! ## §§ 177d und 177e: Stoffe, die zum Abbau der Ozonschicht beitragen -/

/-- Sachverhalt zu §§ 177d und 177e. -/
structure Ozonstoffe where
  /-- Es handelt sich um Stoffe, die zum Abbau der Ozonschicht beitragen (Wertung). -/
  ozonabbauend : Wertung := .offen
  /-- Herstellen, einführen, ausführen, in Verkehr setzen oder verwenden (Wertung). -/
  handlung : Wertung := .offen
  /-- Entgegen einer Rechtsvorschrift oder einem behördlichen Auftrag (Wertung). -/
  entgegen : Wertung := .offen

/-- Der objektive Tatbestand der §§ 177d und 177e. -/
def Ozonstoffe.tatbestand (o : Ozonstoffe) : Wertung := und o.ozonabbauend (und o.handlung o.entgegen)

/-- Strafdrohung des § 177d: bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen. -/
def rahmen177d : Rahmen := Rahmen.bisOderGeld 12 720

/-- Strafdrohung des § 177e: bis zu sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen. -/
def rahmen177e : Rahmen := Rahmen.bisOderGeld 6 360

/-- **§ 177d StGB:** vorsätzlich.
    @key p177d/t1 -/
def beurteile177d (o : Ozonstoffe) (vorsatz : Wertung) : Ergebnis := aus (und o.tatbestand vorsatz) rahmen177d

/-- **§ 177e StGB:** grob fahrlässig (§ 6 Abs 3); `grobFahrlaessig` ist eine Wertung des Aufrufers.
    @key p177e/t1 -/
def beurteile177e (o : Ozonstoffe) (grobFahrlaessig : Wertung) : Ergebnis := aus (und o.tatbestand grobFahrlaessig) rahmen177e

/-! ## Sätze -/

/-- Beispiel: entgegen der Vorschrift Kernmaterial umgegangen, sonst nichts (ausdrücklich gesetzte Tatsachen, keine Voreinstellung). -/
def beispielUmgang : Umgang :=
  { entgegen := .ja, umgangKernmaterial := .ja, umgangRadioaktiveStoffe := .nein, umgangStrahleneinrichtungen := .nein,
    gefahr := { leibLebenGesundheit := .nein, tierPflanzenbestand := .nein, verschlechterung := .nein, betragCent := some 0 },
    zugaenglichMassenvernichtung := .nein, gewerbsmaessig := .nein }

/-- Beispiel zu Abs 2: radioaktive Stoffe, nur Beseitigungsaufwand genau an der Grenze von 50 000 Euro. -/
def beispielUmgangAbs2 : Umgang :=
  { entgegen := .ja, umgangKernmaterial := .nein, umgangRadioaktiveStoffe := .ja, umgangStrahleneinrichtungen := .nein,
    gefahr := { leibLebenGesundheit := .nein, tierPflanzenbestand := .nein, verschlechterung := .nein, betragCent := some 5000000 },
    zugaenglichMassenvernichtung := .nein, gewerbsmaessig := .nein }

/-- **Satz (Strafdrohungen, beide Grenzen):** Die Rahmen der §§ 177a bis 177e. -/
theorem rahmen_grenzen :
    rahmen177a.fuer .grund = ⟨12, .monate 120, none⟩ ∧ rahmen177a.fuer .erste = ⟨60, .monate 180, none⟩ ∧
    rahmen177a.fuer .zweite = ⟨120, .lebenslang, none⟩ ∧
    rahmen177bGrund = ⟨0, .monate 36, none⟩ ∧ rahmen177bAbs3 = ⟨6, .monate 60, none⟩ ∧ rahmen177bAbs4 = ⟨12, .monate 120, none⟩ ∧
    rahmen177d = ⟨0, .monate 12, some 720⟩ ∧ rahmen177e = ⟨0, .monate 6, some 360⟩ := by decide

/-- **Satz (Verbrechen und Vergehen, § 17):** § 177a ist Verbrechen, § 177b Abs 1 und 2 (drei Jahre, genau auf der Grenze) ist Vergehen, Abs 3 ist
    Verbrechen; §§ 177d und 177e sind Vergehen. -/
theorem verbrechen_oder_vergehen :
    deliktsart true (rahmen177a.fuer .grund).strafdrohung = .verbrechen ∧
    deliktsart true rahmen177bGrund.strafdrohung = .vergehen ∧
    deliktsart true rahmen177bAbs3.strafdrohung = .verbrechen ∧
    deliktsart true rahmen177bAbs4.strafdrohung = .verbrechen ∧
    deliktsart true rahmen177d.strafdrohung = .vergehen ∧
    deliktsart true (rahmen177a.fuer .zweite).strafdrohung = .verbrechen := by decide

/-- **Satz:** Die Stufen des § 177b steigen in der Obergrenze: Grund, Abs 3, Abs 4 Satz 1, Folgen erste, Folgen zweite. -/
theorem stufen177b_ordnung :
    rahmen177bGrund.bis.zahl < rahmen177bAbs3.bis.zahl ∧ rahmen177bAbs3.bis.zahl < rahmen177bAbs4.bis.zahl ∧
    rahmen177bAbs4.bis.zahl < vorsatzFolgen.erste.bis.zahl ∧ vorsatzFolgen.erste.bis.zahl < vorsatzFolgen.zweite.bis.zahl := by decide

/-- **Satz (fahrlässig nie strenger):** Die Obergrenzen des § 177c liegen unter denen des § 177b, in jeder Stufe. -/
theorem fahrlaessig_nie_strenger :
    fahrlaessigFolgen.grund.bis.zahl < rahmen177bGrund.bis.zahl ∧ (Rahmen.bis' 24).bis.zahl < rahmen177bAbs4.bis.zahl ∧
    fahrlaessigFolgen.erste.bis.zahl < vorsatzFolgen.erste.bis.zahl ∧ fahrlaessigFolgen.zweite.bis.zahl < vorsatzFolgen.zweite.bis.zahl := by decide

/-- **Satz (§ 177a, Stufen):** Das Wissen um den Einsatz geht dem Wissen um das Konfliktgebiet vor; ohne Wissen gilt der Grundrahmen; ein offenes Wissen um
    den Einsatz lässt es offen; ein feststehender Mangel des Tatbestands schlägt das Wissen. -/
theorem beurteile177a_stufen :
    let k : Kampfmittel := ⟨.ja, .ja, .nein, .nein, .ja, .nein, .nein⟩
    beurteile177a k = .strafbar (Rahmen.vonBis 12 120) ∧
    beurteile177a { k with weissKonfliktgebiet := .ja } = .strafbar (Rahmen.vonBis 60 180) ∧
    beurteile177a { k with weissKonfliktgebiet := .ja, weissEinsatz := .ja } = .strafbar (Rahmen.vonBisLebenslang 120) ∧
    beurteile177a { k with weissEinsatz := .ja } = .strafbar (Rahmen.vonBisLebenslang 120) ∧
    beurteile177a { k with weissEinsatz := .offen, weissKonfliktgebiet := .ja } = .offen ∧
    beurteile177a { k with weissKonfliktgebiet := .offen } = .offen ∧
    beurteile177a { k with massenvernichtung := .nein, weissEinsatz := .offen } = .nichtErfuellt ∧
    beurteile177a { k with vorsatz := .nein } = .nichtErfuellt ∧
    beurteile177a { k with herstellen := .nein } = .nichtErfuellt ∧
    beurteile177a { k with herstellen := .nein, erwerben := .ja } = .strafbar (Rahmen.vonBis 12 120) ∧
    beurteile177a { k with herstellen := .nein, verbringen := .ja } = .strafbar (Rahmen.vonBis 12 120) := by decide

/-- **Satz (Grenze 50 000 Euro in Abs 2 Z 4):** Genau 50 000 Euro Beseitigungsaufwand genügen nicht, ein Cent mehr genügt; ein unbekannter Betrag lässt
    den Ausgang offen. -/
theorem abs2_grenze_50000 :
    let u := beispielUmgangAbs2
    beurteile177b .anErfolg u .ja ⟨.nein, .nein, .nein, none⟩ keineFolgen = .nichtErfuellt ∧
    beurteile177b .anErfolg { u with gefahr := { u.gefahr with betragCent := some 5000001 } } .ja ⟨.nein, .nein, .nein, none⟩ keineFolgen
      = .strafbar (Rahmen.bis' 36) ∧
    beurteile177b .anErfolg { u with gefahr := { u.gefahr with betragCent := none } } .ja ⟨.nein, .nein, .nein, none⟩ keineFolgen = .offen := by decide

/-- **Satz (§ 177b, Stufen):** Abs 1 ergibt bis zu drei Jahre; Abs 3 Satz 1 oder gewerbsmäßig nach Satz 2 sechs Monate bis fünf Jahre; der Erfolg des Abs 4
    ein bis zehn Jahre; Tod eines Menschen fünf bis fünfzehn, Tod einer größeren Zahl zehn bis zwanzig Jahre. Ohne Vorsatz oder ohne Handlung ist die
    Tat nicht erfüllt. -/
theorem beurteile177b_stufen :
    let u := beispielUmgang
    let e : Umwelterfolg := ⟨.nein, .nein, .nein, none⟩
    beurteile177b .anErfolg u .ja e keineFolgen = .strafbar (Rahmen.bis' 36) ∧
    beurteile177b .anErfolg { u with gewerbsmaessig := .ja } .ja e keineFolgen = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile177b .anErfolg { u with zugaenglichMassenvernichtung := .ja } .ja e keineFolgen = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile177b .anErfolg u .ja { e with gefahr171 := .ja } keineFolgen = .strafbar (Rahmen.vonBis 12 120) ∧
    beurteile177b .anErfolg u .ja { e with tierPflanzenGeschaedigt := .ja } keineFolgen = .strafbar (Rahmen.vonBis 12 120) ∧
    beurteile177b .anErfolg u .ja { e with verschlechterungBewirkt := .ja } keineFolgen = .strafbar (Rahmen.vonBis 12 120) ∧
    beurteile177b .anErfolg u .ja { e with gefahr171 := .ja } { keineFolgen with todEinesMenschen := .ja } = .strafbar (Rahmen.vonBis 60 180) ∧
    beurteile177b .anErfolg u .ja { e with gefahr171 := .ja } { keineFolgen with todGroesserZahl := .ja } = .strafbar (Rahmen.vonBis 120 240) ∧
    beurteile177b .anErfolg u .ja e { keineFolgen with todGroesserZahl := .ja } = .strafbar (Rahmen.bis' 36) ∧
    beurteile177b .anErfolg u .nein e keineFolgen = .nichtErfuellt ∧
    beurteile177b .anErfolg { u with entgegen := .nein } .ja e keineFolgen = .nichtErfuellt ∧
    beurteile177b .anErfolg { u with umgangKernmaterial := .nein } .ja e keineFolgen = .nichtErfuellt := by decide

/-- **Satz (§ 177b, Zweige der Handlung):** Die Folgen des Abs 4 gelten auch für die Handlung des Abs 2 (nicht nur des Abs 1); Abs 3 Satz 1 gilt
    auch bei radioaktiven Stoffen allein; die gewerbsmäßige Begehung nach Satz 2 gilt auch für die Handlung des Abs 2. -/
theorem beurteile177b_zweige :
    let u2 : Umgang := { beispielUmgangAbs2 with gefahr := { beispielUmgangAbs2.gefahr with leibLebenGesundheit := .ja } }
    let u3 : Umgang := { beispielUmgang with umgangKernmaterial := .nein, umgangRadioaktiveStoffe := .ja, zugaenglichMassenvernichtung := .ja }
    let e : Umwelterfolg := ⟨.nein, .nein, .nein, none⟩
    beurteile177b .anErfolg u2 .ja e keineFolgen = .strafbar (Rahmen.bis' 36) ∧
    beurteile177b .anErfolg u2 .ja { e with gefahr171 := .ja } keineFolgen = .strafbar (Rahmen.vonBis 12 120) ∧
    beurteile177b .anErfolg u2 .ja { e with gefahr171 := .ja } { keineFolgen with todEinesMenschen := .ja } = .strafbar (Rahmen.vonBis 60 180) ∧
    beurteile177b .anErfolg u3 .ja e keineFolgen = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile177b .anErfolg { u3 with entgegen := .nein } .ja e keineFolgen = .nichtErfuellt ∧
    beurteile177b .anErfolg { u2 with gewerbsmaessig := .ja } .ja e keineFolgen = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile177b .anErfolg { beispielUmgang with gewerbsmaessig := .ja } .ja e keineFolgen = .strafbar (Rahmen.vonBis 6 60) := by decide

/-- **Satz (Lesarten zu „die Tat“, § 177b Abs 4 Satz 2 und § 177c Abs 2 Satz 2):** Tod einer größeren Zahl von Menschen ohne den Erfolg des Satzes 1: nach
    `anTat` gelten die Folgenstufen, nach `anErfolg` nur der Grundrahmen; derselbe Bezug wie in den §§ 180 bis 181e. -/
theorem folgenBezug_lesarten :
    let u := beispielUmgang
    let e : Umwelterfolg := ⟨.nein, .nein, .nein, none⟩
    let f : Folgen := { keineFolgen with todGroesserZahl := .ja }
    beurteile177b .anTat u .ja e f = .strafbar (Rahmen.vonBis 120 240) ∧
    beurteile177b .anErfolg u .ja e f = .strafbar (Rahmen.bis' 36) ∧
    beurteile177c .anTat u .ja e f = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile177c .anErfolg u .ja e f = .strafbar (Rahmen.bisOderGeld 12 720) := by decide

/-- **Satz (Zweige von `.anTat`):** Als „Grundtat“ des § 177b Abs 4 Satz 2 zählen die Handlungen des Abs 1 und des Abs 2, nicht die des Abs 3 (Abs 4 Satz 1 nennt „Abs. 1 oder 2“);
    bei § 177c Abs 2 Satz 2 zählt jede Handlung des § 177b Abs 1 bis 3. -/
theorem folgenBezug_zweige :
    let u2 : Umgang := { beispielUmgangAbs2 with gefahr := { beispielUmgangAbs2.gefahr with leibLebenGesundheit := .ja } }
    let u3 : Umgang := { beispielUmgang with umgangKernmaterial := .nein, umgangRadioaktiveStoffe := .ja, zugaenglichMassenvernichtung := .ja }
    let e : Umwelterfolg := ⟨.nein, .nein, .nein, none⟩
    let f : Folgen := { keineFolgen with todGroesserZahl := .ja }
    beurteile177b .anTat u2 .ja e f = .strafbar (Rahmen.vonBis 120 240) ∧
    beurteile177b .anTat u3 .ja e f = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile177c .anTat u2 .ja e f = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile177c .anTat u3 .ja e f = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile177c .anErfolg u3 .ja e f = .strafbar (Rahmen.bisOderGeld 12 720) := by decide

/-- **Satz:** Ist eine strengere Stufe offen, bleibt der Ausgang offen (nicht der Grundrahmen). -/
theorem beurteile177b_offene_stufe :
    let u := beispielUmgang
    beurteile177b .anErfolg u .ja ⟨.offen, .nein, .nein, none⟩ keineFolgen = .offen ∧
    beurteile177b .anErfolg u .ja ⟨.nein, .nein, .nein, none⟩ { keineFolgen with todEinesMenschen := .offen } = .strafbar (Rahmen.bis' 36) ∧
    beurteile177b .anErfolg u .ja ⟨.ja, .nein, .nein, none⟩ { keineFolgen with todEinesMenschen := .offen } = .offen ∧
    beurteile177b .anErfolg u .offen ⟨.nein, .nein, .nein, none⟩ keineFolgen = .offen := by decide

/-- **Satz (§ 177c):** Fahrlässig: bis zu einem Jahr oder 720 Tagessätze; mit Erfolg bis zu zwei Jahren; mit Folgen nach § 170 Abs 2 bis zu drei Jahren
    beziehungsweise sechs Monate bis fünf Jahre; ohne Fahrlässigkeit nicht erfüllt. -/
theorem beurteile177c_stufen :
    let u := beispielUmgang
    let e : Umwelterfolg := ⟨.nein, .nein, .nein, none⟩
    beurteile177c .anErfolg u .ja e keineFolgen = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    beurteile177c .anErfolg u .ja { e with gefahr171 := .ja } keineFolgen = .strafbar (Rahmen.bis' 24) ∧
    beurteile177c .anErfolg u .ja { e with gefahr171 := .ja } { keineFolgen with todEinesMenschen := .ja } = .strafbar (Rahmen.bis' 36) ∧
    beurteile177c .anErfolg u .ja { e with gefahr171 := .ja } { keineFolgen with todGroesserZahl := .ja } = .strafbar (Rahmen.vonBis 6 60) ∧
    beurteile177c .anErfolg u .nein e keineFolgen = .nichtErfuellt ∧
    beurteile177c .anErfolg u .offen e keineFolgen = .offen ∧
    beurteile177c .anErfolg { u with gewerbsmaessig := .ja, umgangKernmaterial := .nein } .ja e keineFolgen = .nichtErfuellt ∧
    beurteile177c .anErfolg u .ja { e with gefahr171 := .offen } keineFolgen = .offen := by decide

/-- **Satz (Ohne Vorsatz ist nicht straflos):** Wer vorsatzlos Kernmaterial umgeht, erfüllt nicht § 177b, aber § 177c, wenn Fahrlässigkeit feststeht. -/
theorem ohne_vorsatz_faellt_auf_177c :
    let u := beispielUmgang
    let e : Umwelterfolg := ⟨.nein, .nein, .nein, none⟩
    beurteile177b .anErfolg u .nein e keineFolgen = .nichtErfuellt ∧ beurteile177c .anErfolg u .ja e keineFolgen = .strafbar (Rahmen.bisOderGeld 12 720) := by decide

/-- **Satz (§§ 177d, 177e):** Alle drei Merkmale und der Vorsatz (bei § 177e die grobe Fahrlässigkeit) sind nötig; ein feststehender Mangel schlägt Offenes;
    grob fahrlässig ist milder. -/
theorem ozon_faelle :
    let o : Ozonstoffe := ⟨.ja, .ja, .ja⟩
    beurteile177d o .ja = .strafbar (Rahmen.bisOderGeld 12 720) ∧ beurteile177e o .ja = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    beurteile177d o .nein = .nichtErfuellt ∧ beurteile177e o .nein = .nichtErfuellt ∧
    beurteile177d o .offen = .offen ∧
    beurteile177d { o with ozonabbauend := .nein } .ja = .nichtErfuellt ∧
    beurteile177d { o with handlung := .nein } .ja = .nichtErfuellt ∧
    beurteile177d { o with entgegen := .nein } .ja = .nichtErfuellt ∧
    beurteile177e { o with entgegen := .offen, handlung := .nein } .ja = .nichtErfuellt ∧
    beurteile177d { o with entgegen := .offen } .ja = .offen ∧
    rahmen177e.bis.zahl < rahmen177d.bis.zahl := by decide

end AustrianLawLean.StGB.Kernmaterial
