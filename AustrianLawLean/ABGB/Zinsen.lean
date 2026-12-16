import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KSchG.Ruecktrittsfolgen

/-!
# Zinseszinsen und Fälligkeit der Zinsen (§ 1000 Abs 2 und 3 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1000 (`NOR40117762`, Überschrift „Zinsen und Zinseszinsen“). Abs 1 (die gesetzlichen Zinsen von vier vom Hundert auf ein Jahr) ist in `KSchG.Ruecktrittsfolgen` als Rechenregel modelliert und wird hier nicht doppelt geführt; dieses Modul modelliert Abs 2 (Zinseszinsen) und Abs 3 (Zahlungsfrist) und rechnet die Zinseszinsen mit derselben Formel. Zum Darlehen und zum Kreditvertrag siehe `ABGB.Darlehen` und `ABGB.Kreditvertrag` (§ 988 Satz 3 verweist auf § 1000 Abs 1), zum Verzug `ABGB.Verzug`.

Zitate:
* **§ 1000 Abs 1 ABGB:** „An Zinsen, die ohne Bestimmung der Höhe vereinbart worden sind oder aus dem Gesetz gebühren, sind, sofern gesetzlich nicht anderes bestimmt ist, vier vom Hundert auf ein Jahr zu entrichten.“
* **§ 1000 Abs 2 ABGB:** „Der Gläubiger einer Geldforderung kann Zinsen von Zinsen verlangen, wenn die Parteien dies ausdrücklich vereinbart haben. Sonst kann er, sofern fällige Zinsen eingeklagt werden, Zinseszinsen vom Tag der Streitanhängigkeit an fordern. Wurde über die Höhe der Zinseszinsen keine Vereinbarung getroffen, so sind ebenfalls vier vom Hundert auf ein Jahr zu entrichten.“
* **§ 1000 Abs 3 ABGB:** „Haben die Parteien über die Frist zur Zahlung der Zinsen keine Vereinbarung getroffen, so sind diese bei der Zurückzahlung des Kapitals oder, sofern der Vertrag auf mehrere Jahre abgeschlossen worden ist, jährlich zu zahlen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 14. 12. 2026, Justiz: `ris.py judikatur "ABGB §1000"` (2 Treffer, beide mit Text gelesen). Nicht abgefragt: VwGH und VfGH.
* **§ 1000, OGH RS0127772** (`ECLI:AT:OGH0002:2012:RS0127772`, 8 Ob 31/12k, 28. 3. 2012): »Im Fall einer Vertragslücke wird ein festgestellter Unternehmensbrauch iSd § 346 UGB als hypothetischer Parteiwille zum Vertragsinhalt, sofern sich nicht aus den übrigen Bestimmungen bzw aus dem Zweck des Geschäfts etwas anderes ergibt. Im österreichischen Kreditwesen besteht eine generelle Usance, dass Kreditzinsen auf Basis von 360 Tagen jährlich berechnet werden. Außerhalb eines Verbraucherkredits (vgl dazu § 33 Abs 4 BWG bzw nunmehr Anlage I zum VKrG) ist die Vereinbarung maßgebend, wobei im Fall einer Vertragslücke auf den Unternehmensbrauch zurückzugreifen und die 30/360-Berechnungsmethode anzuwenden ist.« Das Modell rechnet, wie `KSchG.Ruecktrittsfolgen`, mit 365 Tagen (Annahme 1); die Zinsberechnung nach 30/360 ist nicht modelliert. Siehe Wortlautfragen.
* **§ 1000 Abs 1, OGH RS0122441** (`ECLI:AT:OGH0002:2007:RS0122441`, 4 Ob 62/07g, 4. 9. 2007): »Für Verwendungsansprüche nach § 1041 ABGB kommt mangels eines beiderseitigen Unternehmergeschäfts (nur) der gesetzliche Verzugszinssatz von 4 % p.a. zur Anwendung.« Das betrifft Abs 1 und ist dort (nicht hier) zu modellieren.

## Spannungen

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1000 Abs 2 sagt „vier vom Hundert auf ein Jahr“. Wie das Jahr zu zählen ist (365 oder 360 Tage), sagt der Wortlaut nicht. RS0127772 nennt im Kreditwesen eine Usance von 360 Tagen und die 30/360-Methode, die bei einer Vertragslücke außerhalb des Verbraucherkredits anzuwenden sei. Das Modell rechnet mit 365 Tagen (Annahme 1); die Abweichung ist nicht modelliert.
* § 1000 Abs 2 Satz 2 sagt „vom Tag der Streitanhängigkeit an“. Das Modell lässt den Tag der Streitanhängigkeit selbst schon zählen (`eingeklagt_zinseszins_grenze`). Was die Streitanhängigkeit auslöst, ist nicht modelliert.
* § 1000 Abs 3 sagt „auf mehrere Jahre abgeschlossen“. Ob 13 bis 23 Monate „mehrere Jahre“ sind, sagt der Wortlaut nicht; das Modell lässt diesen Bereich offen (`faelligkeit_grenzen`). Bei einem Vertrag auf unbestimmte Zeit gibt es keine Laufzeit; auch das ist hier als Eingabe der Laufzeit in Monaten nicht erfasst.
* § 1000 Abs 3 sagt „jährlich“, ohne den Stichtag der Jahre zu nennen (Jahrestag des Vertragsabschlusses oder Kalenderjahr); das Modell nennt nur die Art der Fälligkeit.
* § 1000 Abs 2 Satz 1 sagt „ausdrücklich vereinbart“; ob eine Vereinbarung in Allgemeinen Geschäftsbedingungen genügt, sagen die gelesenen Rechtssätze nicht.

## Befunde

* **§ 1000 Abs 2: Zinseszinsen kann der Gläubiger einer Geldforderung bei ausdrücklicher Vereinbarung verlangen, sonst bei Einklagung fälliger Zinsen vom Tag der Streitanhängigkeit an; sonst gibt Abs 2 keine (`vereinbart_zinseszins`, `eingeklagt_zinseszins_grenze`, `ohne_klage_kein_zinseszins`).**
* **§ 1000 Abs 2 Satz 3: Ohne Vereinbarung über die Höhe sind es vier vom Hundert auf ein Jahr; sie rechnen wie die gesetzlichen Zinsen (`zinseszins_satz`, `zinseszins_wie_gesetzliche_zinsen`, `zinseszins_beispiele`).**
* **§ 1000 Abs 3: Ohne Fristvereinbarung sind die Zinsen bei einer Laufzeit bis zu einem Jahr bei der Rückzahlung des Kapitals fällig, ab zwei Jahren jährlich, dazwischen trifft der Wortlaut keine Aussage; eine vereinbarte Frist geht vor (`faelligkeit_grenzen`, `vereinbarte_frist_geht_vor`).**

**Annahmen:** (1) Zinsen rechnen auf der Grundlage von 365 Tagen und werden auf ganze Cent abgerundet (wie in `KSchG.Ruecktrittsfolgen`); der Zinsfuß ist in vom Hundert auf ein Jahr angegeben. (2) Ob eine Geldforderung vorliegt, ob die Zinseszinsen ausdrücklich vereinbart sind, ob fällige Zinsen eingeklagt wurden und der Tag der Streitanhängigkeit sind Tatsachen und Eingaben. (3) Als „mehrere Jahre“ gelten sicher 24 Monate und mehr, sicher nicht ein Jahr (12 Monate) und weniger; dazwischen sagt das Modell nichts (`none`). (4) Beginn und Umfang der Zinseszinsen bei Vereinbarung bestimmen sich nach dieser; das Modell macht dazu keine Aussage.

## Nicht modelliert

* § 1000 Abs 1: siehe `KSchG.Ruecktrittsfolgen` (gesetzliche Zinsen, vier vom Hundert auf ein Jahr), die Zinsberechnung nach 30/360 (RS0127772), der Verzugszinssatz bei Verwendungsansprüchen (RS0122441).
* § 1000 Abs 2 und 3: Die Wirksamkeit einer Vereinbarung von Zinseszinsen im Einzelfall (etwa in Allgemeinen Geschäftsbedingungen oder gegenüber Verbrauchern), Zinsen von Zinsen bei anderen Forderungen als Geldforderungen, der Beginn der Zinsen, die Verjährung von Zinsen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1000 Abs 2, 3 ABGB, OGH RS0127772, RS0122441 | `eingeklagt_zinseszins_grenze`, `zinseszins_satz`, `faelligkeit_grenzen`, `vereinbarte_frist_geht_vor`

namespace AustrianLawLean.ABGB.Zinsen

open AustrianLawLean.Grundlagen (Datum)

/-! ## Zinseszinsen (§ 1000 Abs 2) -/

/-- Ob und ab wann Zinseszinsen nach § 1000 Abs 2 verlangt werden können. -/
inductive Zinseszins where
  /-- § 1000 Abs 2 gibt keinen Anspruch auf Zinseszinsen (das heißt nicht, dass sie aus einem anderen Rechtsgrund ausgeschlossen sind). -/
  | keineNachAbs2
  /-- Ausdrücklich vereinbart (Satz 1): Beginn und Umfang bestimmen sich nach der Vereinbarung. -/
  | nachVereinbarung
  /-- Fällige Zinsen eingeklagt (Satz 2): Zinseszinsen „vom Tag der Streitanhängigkeit an“. -/
  | abStreitanhaengigkeit (tag : Datum)
  deriving DecidableEq, Repr

/-- § 1000 Abs 2 Sätze 1 und 2: Der Gläubiger einer Geldforderung kann Zinsen von Zinsen verlangen, wenn die Parteien dies ausdrücklich vereinbart haben; sonst, sofern fällige Zinsen eingeklagt werden, vom Tag der Streitanhängigkeit an. `eingeklagtStreitanhaengigAm`: Tag der Streitanhängigkeit der Klage auf fällige Zinsen, falls erhoben. -/
def zinseszins1000 (geldforderung ausdruecklichVereinbart : Bool) (eingeklagtStreitanhaengigAm : Option Datum) : Zinseszins :=
  if geldforderung = false then .keineNachAbs2
  else if ausdruecklichVereinbart then .nachVereinbarung
  else match eingeklagtStreitanhaengigAm with
    | some d => .abStreitanhaengigkeit d
    | none => .keineNachAbs2

/-- Können am `tag` Zinseszinsen verlangt werden, soweit § 1000 Abs 2 sie gibt? Bei Vereinbarung gilt deren Beginn (hier: `none`, Beginn nicht modelliert). -/
def zinseszinsAb1000 (z : Zinseszins) (tag : Datum) : Option Bool :=
  match z with
  | .keineNachAbs2 => some false
  | .nachVereinbarung => none
  | .abStreitanhaengigkeit d => some (Datum.le d tag)

/-- § 1000 Abs 2 Satz 3: Wurde über die Höhe der Zinseszinsen keine Vereinbarung getroffen, sind vier vom Hundert auf ein Jahr zu entrichten (Prozent). -/
def zinseszinsSatz1000 (vereinbartProzent : Option Nat) : Nat := vereinbartProzent.getD 4

/-- Zinseszinsen für `tage` Tage aus fälligen Zinsen von `zinsenCent` Cent bei einem Satz von `prozent` vom Hundert auf ein Jahr (Annahme 1: 365 Tage, abgerundet auf ganze Cent; die Usance 30/360 bleibt außer Betracht). -/
def zinseszinsCent (zinsenCent prozent tage : Nat) : Nat := zinsenCent * prozent * tage / (100 * 365)

/-- **Befund (§ 1000 Abs 2 Satz 1):** Ausdrücklich vereinbarte Zinseszinsen kann der Gläubiger einer Geldforderung verlangen, auch ohne Klage. -/
theorem vereinbart_zinseszins (kl : Option Datum) :
    zinseszins1000 true true kl = .nachVereinbarung := by
  simp [zinseszins1000]

/-- **Befund (§ 1000 Abs 2 Satz 2):** Ohne Vereinbarung gibt es Zinseszinsen nur, wenn fällige Zinsen eingeklagt werden, und zwar vom Tag der Streitanhängigkeit an: am Tag davor nicht, am Tag selbst schon. -/
theorem eingeklagt_zinseszins_grenze :
    zinseszinsAb1000 (zinseszins1000 true false (some ⟨2027, 5, 10⟩)) ⟨2027, 5, 9⟩ = some false ∧
    zinseszinsAb1000 (zinseszins1000 true false (some ⟨2027, 5, 10⟩)) ⟨2027, 5, 10⟩ = some true := by
  decide +kernel

/-- **Befund (§ 1000 Abs 2):** Ohne Vereinbarung und ohne Klage auf fällige Zinsen gibt § 1000 Abs 2 keine Zinseszinsen; bei einer Forderung, die keine Geldforderung ist, ebenfalls nicht. -/
theorem ohne_klage_kein_zinseszins (v : Bool) (kl : Option Datum) :
    zinseszins1000 true false none = .keineNachAbs2 ∧ zinseszins1000 false v kl = .keineNachAbs2 := by
  simp [zinseszins1000]

/-- **Befund (§ 1000 Abs 2 Satz 3):** Ohne Vereinbarung über die Höhe sind es vier vom Hundert auf ein Jahr; eine vereinbarte Höhe geht vor. -/
theorem zinseszins_satz (p : Nat) :
    zinseszinsSatz1000 none = 4 ∧ zinseszinsSatz1000 (some p) = p := by
  simp [zinseszinsSatz1000]

/-- **Befund (Äquivalenz mit § 1000 Abs 1 im Modell `KSchG.Ruecktrittsfolgen`):** Bei vier vom Hundert rechnen die Zinseszinsen hier genau wie die gesetzlichen Zinsen dort. -/
theorem zinseszins_wie_gesetzliche_zinsen (z t : Nat) :
    zinseszinsCent z (zinseszinsSatz1000 none) t = AustrianLawLean.KSchG.Ruecktrittsfolgen.gesetzlicheZinsenCent z t := by
  simp [zinseszinsCent, zinseszinsSatz1000, AustrianLawLean.KSchG.Ruecktrittsfolgen.gesetzlicheZinsenCent]

/-- Beispiel: Fällige Zinsen von 1000,00 Euro (100 000 Cent), ein ganzes Jahr zu 4 vom Hundert: 4000 Cent; 182 Tage: 1994 Cent (abgerundet). -/
theorem zinseszins_beispiele :
    zinseszinsCent 100000 (zinseszinsSatz1000 none) 365 = 4000 ∧ zinseszinsCent 100000 (zinseszinsSatz1000 none) 182 = 1994 := by
  decide

/-! ## Fälligkeit der Zinsen (§ 1000 Abs 3) -/

/-- Wann die Zinsen zu zahlen sind, wenn die Parteien über die Frist nichts vereinbart haben (§ 1000 Abs 3). -/
inductive Faelligkeit where
  /-- Die Parteien haben eine Frist vereinbart; § 1000 Abs 3 greift nicht ein. -/
  | nachVereinbarung
  /-- „bei der Zurückzahlung des Kapitals“. -/
  | beiRueckzahlung
  /-- „jährlich“: bei einem auf mehrere Jahre abgeschlossenen Vertrag. -/
  | jaehrlich
  deriving DecidableEq, Repr

/-- § 1000 Abs 3: Haben die Parteien über die Frist zur Zahlung der Zinsen keine Vereinbarung getroffen, sind diese bei der Zurückzahlung des Kapitals oder, sofern der Vertrag auf mehrere Jahre abgeschlossen worden ist, jährlich zu zahlen. `laufzeitMonate`: vereinbarte Laufzeit in Monaten. Ein Jahr (12 Monate) oder weniger ist nicht „mehrere Jahre“, 24 Monate oder mehr sind es; dazwischen sagt der Wortlaut nichts (`none`, Annahme 3). -/
def faelligkeit1000 (fristVereinbart : Bool) (laufzeitMonate : Nat) : Option Faelligkeit :=
  if fristVereinbart then some .nachVereinbarung
  else if laufzeitMonate ≤ 12 then some .beiRueckzahlung
  else if 24 ≤ laufzeitMonate then some .jaehrlich
  else none

/-- **Befund (§ 1000 Abs 3):** Ohne Fristvereinbarung sind die Zinsen bei einer Laufzeit bis zu einem Jahr bei der Rückzahlung des Kapitals fällig, ab zwei Jahren jährlich; im Zwischenbereich (13 bis 23 Monate) trifft der Wortlaut „mehrere Jahre“ keine Aussage. -/
theorem faelligkeit_grenzen :
    faelligkeit1000 false 12 = some .beiRueckzahlung ∧ faelligkeit1000 false 13 = none ∧
    faelligkeit1000 false 23 = none ∧ faelligkeit1000 false 24 = some .jaehrlich := by
  decide

/-- **Befund (§ 1000 Abs 3):** Haben die Parteien eine Frist vereinbart, gilt sie, gleichgültig, wie lange der Vertrag läuft. -/
theorem vereinbarte_frist_geht_vor (m : Nat) :
    faelligkeit1000 true m = some .nachVereinbarung := by
  simp [faelligkeit1000]

end AustrianLawLean.ABGB.Zinsen
