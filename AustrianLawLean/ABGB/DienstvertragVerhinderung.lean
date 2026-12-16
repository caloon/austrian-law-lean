import AustrianLawLean.EFZG.Krankenstand
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Dienstvertrag: Entgeltfortzahlung bei Dienstverhinderung und ihr Erlöschen (§§ 1154b, 1156 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1154b (`NOR40255840`) und § 1156 (`NOR40009451`, Überschrift „Erlöschen der Ansprüche“), im Sechsundzwanzigsten Hauptstück, Abschnitt „1. Dienstvertrag“. Die Fortzahlung für Angestellte (§§ 8, 9 AngG) steht in `AngG.Entgeltfortzahlung`, die für Arbeiter (§§ 2, 5 EFZG) in `EFZG.Krankenstand`; § 1154b gilt für die übrigen Dienstnehmer, auf die weder das AngG noch das EFZG anzuwenden ist (Annahme 5). Die Zwingendstellung steht in § 1164 (`ABGB.DienstvertragPflichten`).

Zitate:
* **§ 1154b Abs 1 ABGB:** „Der Dienstnehmer behält seinen Anspruch auf das Entgelt, wenn er nach Antritt des Dienstes durch Krankheit oder Unglücksfall an der Dienstleistung verhindert ist, ohne dies vorsätzlich oder durch grobe Fahrlässigkeit verschuldet zu haben, bis zur Dauer von sechs Wochen. Der Anspruch auf das Entgelt erhöht sich auf die Dauer von acht Wochen, wenn das Dienstverhältnis fünf Jahre, von zehn Wochen, wenn es 15 Jahre und von zwölf Wochen, wenn es 25 Jahre ununterbrochen gedauert hat. Durch jeweils weitere vier Wochen behält der Dienstnehmer den Anspruch auf das halbe Entgelt.“
* **§ 1154b Abs 2 ABGB:** „Bei wiederholter Dienstverhinderung durch Krankheit (Unglücksfall) innerhalb eines Arbeitsjahres besteht ein Anspruch auf Fortzahlung des Entgelts nur insoweit, als die Dauer des Anspruchs gemäß Abs. 1 noch nicht erschöpft ist.“
* **§ 1154b Abs 3 ABGB (Sätze 1 und 2):** „Wird ein Dienstnehmer durch Arbeitsunfall oder Berufskrankheit im Sinne der Vorschriften über die gesetzliche Unfallversicherung an der Leistung seiner Dienste verhindert, ohne dass er die Verhinderung vorsätzlich oder durch grobe Fahrlässigkeit herbeigeführt hat, so behält er seinen Anspruch auf das Entgelt ohne Rücksicht auf andere Zeiten einer Dienstverhinderung bis zur Dauer von acht Wochen. Der Anspruch auf das Entgelt erhöht sich auf die Dauer von zehn Wochen, wenn das Dienstverhältnis 15 Jahre ununterbrochen gedauert hat.“
* **§ 1154b Abs 5 ABGB:** „Der Dienstnehmer behält ferner den Anspruch auf das Entgelt, wenn er durch andere wichtige, seine Person betreffende Gründe ohne sein Verschulden während einer verhältnismäßig kurzen Zeit an der Dienstleistung verhindert wird.“
* **§ 1154b Abs 6 ABGB:** „Ist der Dienstnehmer nach Antritt des Dienstverhältnisses wegen eines Einsatzes als freiwilliges Mitglied einer Katastrophenhilfsorganisation, eines Rettungsdienstes oder einer freiwilligen Feuerwehr bei einem Großschadensereignis nach § 3 Z 2 lit. b des Katastrophenfondsgesetzes, BGBl. Nr. 201/1996 oder als Mitglied eines Bergrettungsdienstes an der Dienstleistung verhindert, so hat er unbeschadet seiner Ansprüche nach Abs. 5 einen Anspruch auf Fortzahlung des Entgelts, wenn das Ausmaß und die Lage der Dienstfreistellung mit dem Dienstgeber vereinbart wird.“
* **§ 1154b Abs 7 ABGB:** „Der Ablauf von laufenden gesetzlichen, kollektivvertraglichen und vertraglichen Verjährungs- und Verfallsfristen betreffend Ansprüche aus dem Dienstverhältnis, die der Dienstnehmer zu Beginn einer Dienstverhinderung nach Abs. 5 wegen Krankheit oder Unfall eines nahen Angehörigen bereits erworben hat, bleibt bis zum Ablauf von zwei Wochen nach Ende dieser Dienstverhinderung gehemmt.“
* **§ 1156 ABGB:** „Die dem Dienstgeber nach § 1154b obliegenden Verpflichtungen erlöschen, wenn das Dienstverhältnis infolge Ablaufes der Zeit, für die es eingegangen wurde, oder infolge einer früheren Kündigung oder einer Entlassung endet, die nicht durch die Erkrankung oder sonstige die Person des Dienstnehmers betreffende wichtige Gründe im Sinne des § 1154b verursacht ist. Wird der Dienstnehmer wegen der Verhinderung entlassen oder wird ihm während der Verhinderung gekündigt, so bleibt die dadurch herbeigeführte Beendigung des Dienstverhältnisses in Ansehung der bezeichneten Ansprüche außer Betracht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1154b (36 Treffer): die ersten zehn gelesen (darunter eine Rechtskontrollentscheidung des Landesgerichts, RKO0000022), die übrigen nicht abgefragt; § 1156 (3 Treffer, alle gelesen, darunter eine Entscheidung des Oberlandesgerichts). Nicht abgefragt: VwGH und VfGH.
* **§ 1154b, OGH RS0027960** (`ECLI:AT:OGH0002:1969:RS0027960`, zuletzt 8 ObA 77/22i): »Ein Verschulden des Dienstnehmers ist jedenfalls immer dann anzunehmen, wenn der Dienstnehmer die Dienstverhinderung durch sein ungewöhnlich leichtfertiges oder mutwilliges Verhalten herbeigeführt hat, wenn er sich mutwillig Gefahren aussetzt, die erheblich über das bei einer normalen und vernünftigen Lebensweise Übliche hinausgehen.« **RS0029557** (`ECLI:AT:OGH0002:1985:RS0029557`): »Unter Krankheit ist ein regelwidriger Körperzustand zu verstehen; doch fordert das Gesetz, dass der Angestellte durch Krankheit an der Leistung seiner Dienste verhindert ist, womit zum Ausdruck gebracht wird, dass die arbeitsrechtliche Bedeutung einer Erkrankung von der durch sie bewirkten Arbeitsunfähigkeit abhängig ist.« (Der Rechtssatz spricht vom Angestellten und steht beim ABGB; Rest nicht gelesen.)
* **§ 1154b, OGH RS0118761** (`ECLI:AT:OGH0002:2004:RS0118761`, 8 ObA 71/03d): Die Tätigkeit als fachkundiger Laienrichter stelle einen wichtigen, die Person des Arbeitnehmers betreffenden Grund im Sinne des § 1154b dar. **RS0021445** (`ECLI:AT:OGH0002:1988:RS0021445`): »Ein Hinderungsgrund, der dem Arbeitnehmer gar keine Wahl läßt, sich für die Verrichtung der Arbeit oder die Erfüllung einer außerdienstlichen Pflicht zu entscheiden, sondern ihn wegen unmittelbarer Einwirkung faktisch daran hindert, Arbeit zu verrichten, ist als wichtiger Grund anzuerkennen.« **RS0027967** (`ECLI:AT:OGH0002:1988:RS0027967`): Die nicht berufsbedingte Ablegung der Jagdprüfung sei kein Verhinderungsgrund (Anfang des Rechtssatzes). Landesgericht RKO0000022 (`ECLI:AT:LG00119:2020:RKO0000022`, Untergericht, kein Höchstgericht): Führt eine Flugverspätung zur Verhinderung an der Arbeitsleistung, sei der Arbeitgeber nach § 1154b Abs 5 zur Lohnfortzahlung verpflichtet (Anfang der Entscheidung).
* **§ 1156, OGH RS0026128** (`ECLI:AT:OGH0002:1963:RS0026128`, 4 Ob 47/63): »Hat sich der Dienstgeber anstelle der in § 1154 b ABGB genannten Ansprüche zu weitergehenden Leistungen durch Einzelvereinbarungen oder Kollektivvertrag verpflichtet, so gilt § 1156 ABGB auch hinsichtlich dieser erweiterten Ansprüche.« Die Entscheidung des Oberlandesgerichts RW0000594 (2003) zum Probearbeitsverhältnis und RS0021546 zur Hausgemeinschaft sind gelesen, aber nicht modelliert.

## Spannungen

**Wortlautfragen ohne Rechtssatz, die das Modell offenlässt oder nach dem Wortlaut entscheidet** (nicht als Spannung geführt):
* § 1156 schweigt zur einvernehmlichen Beendigung, während § 9 Abs 1 Satz 2 AngG sagt: „Der Anspruch auf Entgeltfortzahlung bleibt auch bestehen, wenn das Dienstverhältnis während einer Dienstverhinderung gemäß § 8 Abs. 1 bis 2a oder im Hinblick auf eine Dienstverhinderung gemäß § 8 Abs. 1 bis 2a einvernehmlich beendet wird.“ (`NOR40198598`, wie in `AngG.Entgeltfortzahlung` zitiert). Das EFZG lässt den Anspruch bei einer solchen Beendigung ebenfalls bestehen. Unter den gelesenen drei Treffern zu § 1156 liegt keine Entscheidung zur einvernehmlichen Beendigung vor (nicht weiter abgefragt). Das Modell gibt `nichtGeregelt` (`einvernehmlich_regeln_efzg_und_nicht_abgb`) und behauptet keine Analogie.
* § 1154b Abs 1 verlangt, dass das Dienstverhältnis fünf Jahre „ununterbrochen gedauert hat“, wo § 8 Abs 1 AngG schon bei einem Jahr acht Wochen gibt: Das Modell folgt dem Wortlaut und beweist den Unterschied (`kuerzer_als_efzg_im_zweiten_bis_fuenften_jahr`).
* § 1154b Abs 1 Satz 3 („Durch jeweils weitere vier Wochen“) steht in Abs 1; Abs 3 erwähnt das halbe Entgelt nicht. Das Modell gibt für Arbeitsunfall und Berufskrankheit keine Wochen mit halbem Entgelt (wie `EFZG.Krankenstand.halbeWochen`).
* § 1154b Abs 3 Satz 3 und 4 (wiederholte Verhinderungen aus Arbeitsunfall, gleichzeitige Dienstverhältnisse), Abs 4 (Kur- und Erholungsaufenthalte) und Abs 6 (freiwillige Helfer) werden nur als Wahrheitswerte geführt; die einzelnen Voraussetzungen sind Eingaben.
* § 1156 Satz 1 spricht von einer Entlassung, die „nicht durch die Erkrankung … verursacht“ ist, und Satz 2 von einer Entlassung „wegen der Verhinderung“; das Modell führt beides als eine Eingabe (`wegenDerVerhinderung`). Der Austritt des Dienstnehmers mit Verschulden des Dienstgebers (§ 9 Abs 1 AngG) steht im Wortlaut des § 1156 nicht; das Modell nennt ihn `nichtGeregelt`.
* § 1154b Abs 1: „Unglücksfall“ und „Krankheit“ werden nicht abgegrenzt; RS0029557 verlangt, dass die Krankheit tatsächlich an der Dienstleistung verhindert.

## Befunde

* **§ 1154b Abs 1: Die Dauer des vollen Entgelts bei Krankheit beträgt sechs Wochen, acht Wochen nach fünf, zehn nach 15 und zwölf nach 25 Dienstjahren, danach vier Wochen mit halbem Entgelt; Verschulden (Vorsatz oder grobe Fahrlässigkeit) schließt den Anspruch aus, offenes Verschulden lässt ihn offen (`wochen_staffel`, `wochen_monoton`, `verschulden_schliesst_aus`, `verschulden_offen_bleibt_offen`).**
* **§ 1154b Abs 1 gegen § 8 AngG und § 2 EFZG: Für Dienstnehmer unter fünf Dienstjahren ist der Anspruch nach § 1154b nie länger, im zweiten bis fünften Dienstjahr zwei Wochen kürzer, ab fünf Jahren gleich (`kuerzer_als_efzg_im_zweiten_bis_fuenften_jahr`, `ab_fuenf_jahren_gleich_efzg`, `nie_laenger_als_efzg`).**
* **§ 1154b Abs 2 und 3: Bei wiederholter Verhinderung wird der Anspruch der Ursache um die schon verbrauchten Wochen gekürzt, nie unter null; bei Arbeitsunfall und Berufskrankheit sind es acht Wochen, zehn nach 15 Jahren, unabhängig von anderen Zeiten (`rest_nie_negativ`, `rest_bei_erschoepfung_null`, `unfall_wochen`, `unfall_unabhaengig_von_krankheit`).**
* **§ 1154b Abs 5 bis 7: Wichtige persönliche Gründe geben den Anspruch nur ohne Verschulden und bei verhältnismäßig kurzer Dauer; Katastrophenhelfer haben ihn nur bei vereinbarter Freistellung; die Hemmung der Fristen endet mit Ablauf des vierzehnten Tages nach dem Ende der Verhinderung (`persoenlicher_grund`, `helfer_nur_bei_vereinbarung`, `hemmung_grenze`).**
* **§ 1156: Der Anspruch erlischt bei Zeitablauf, früherer Kündigung und Entlassung aus anderem Grund; bei Kündigung während der Verhinderung und Entlassung wegen der Verhinderung bleibt er bestehen; für die einvernehmliche Beendigung und den Austritt trifft § 1156 keine Aussage (`erlischt_bei_zeitablauf`, `bleibt_bei_kuendigung_waehrend`, `bleibt_bei_entlassung_wegen`, `einvernehmlich_nicht_geregelt`).**

**Annahmen:** (1) Alle Tatsachen (Dienstjahre, ununterbrochene Dauer, verbrauchte Wochen derselben Ursache im Arbeitsjahr, Antritt des Dienstes, Vorliegen eines Katastropheneinsatzes, Vereinbarung der Freistellung, Tag des Endes der Verhinderung) sind Eingaben. (2) Dienstjahre sind vollendete Dienstjahre; „ununterbrochen“ ist vorausgesetzt. (3) Das Verschulden (Vorsatz oder grobe Fahrlässigkeit), „wichtiger Grund“ und „verhältnismäßig kurzen Zeit“ sind Wertungen (`ja`, `nein`, `offen`). (4) Es gibt nur ein Arbeitsjahr; die Anrechnung über ein Arbeitsjahr hinaus (RS0111429, RS0126339 zu § 5 EFZG) ist nicht modelliert. (5) Dass weder das AngG noch das EFZG anwendbar ist, ist nicht geprüft; das Modell gibt die Regel des § 1154b für jeden Dienstnehmer, für den sie gilt. (6) Tage sind Kalendertage; die Hemmung endet mit Ablauf des vierzehnten Tages nach dem Ende der Verhinderung (der Tag des Endes zählt nicht mit, § 902 Abs 1), ein Fristende an einem Wochenende ist nicht modelliert (siehe `Grundlagen.Fristende`).

## Nicht modelliert

* § 1154b: Höhe des Entgelts (Ausfallsprinzip) und Berechnung bei Stundenlöhnen und Teilzeit, Arbeitsunfähigkeit und Nachweis, Kur- und Erholungsaufenthalte im Einzelnen (Abs 4), die Anrechnung von Zeiten desselben Arbeitsjahres über die Ursachen hinaus, Gleitzeit (RS0118761), die Abgrenzung der persönlichen Gründe (RS0021445, RS0027967), Strafhaft als Verhinderung (RS0027960).
* § 1156: Erweiterte Ansprüche aus Vertrag oder Kollektivvertrag (RS0026128), das Probearbeitsverhältnis (RW0000594), Hausgemeinschaft (RS0021546).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1154b, 1156 ABGB | `wochen_staffel`, `kuerzer_als_efzg_im_zweiten_bis_fuenften_jahr`, `nie_laenger_als_efzg`, `hemmung_grenze`

namespace AustrianLawLean.ABGB.DienstvertragVerhinderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EFZG.Krankenstand (Ursache)

/-! ## Dauer des Anspruchs (§ 1154b Abs 1 bis 3) -/

/-- § 1154b Abs 1 Satz 1 und 2: Wochen mit vollem Entgelt bei Krankheit oder Unglücksfall: sechs, nach fünf Jahren acht, nach 15 Jahren zehn, nach 25 Jahren zwölf. -/
def volleWochenKrankheit (dienstjahre : Nat) : Nat :=
  if 25 ≤ dienstjahre then 12
  else if 15 ≤ dienstjahre then 10
  else if 5 ≤ dienstjahre then 8
  else 6

/-- § 1154b Abs 3 Satz 1 und 2: Wochen mit vollem Entgelt bei Arbeitsunfall oder Berufskrankheit: acht, nach 15 Jahren zehn. -/
def volleWochenUnfall (dienstjahre : Nat) : Nat :=
  if 15 ≤ dienstjahre then 10 else 8

/-- Wochen mit vollem Entgelt nach der Ursache (Abs 1 und Abs 3). -/
def volleWochen (u : Ursache) (dienstjahre : Nat) : Nat :=
  match u with
  | .krankheit => volleWochenKrankheit dienstjahre
  | .arbeitsunfallOderBerufskrankheit => volleWochenUnfall dienstjahre

/-- § 1154b Abs 1 Satz 3: Wochen mit halbem Entgelt im Anschluss („jeweils weitere vier Wochen“); für Arbeitsunfall und Berufskrankheit nennt Abs 3 sie nicht. -/
def halbeWochen (u : Ursache) : Nat :=
  match u with
  | .krankheit => 4
  | .arbeitsunfallOderBerufskrankheit => 0

/-- § 1154b Abs 2 und Abs 3 Satz 3: Bei wiederholter Verhinderung im Arbeitsjahr besteht der Anspruch nur, soweit die Dauer nicht erschöpft ist; verbraucht sind nur Wochen derselben Ursache (Abs 3 gilt „ohne Rücksicht auf andere Zeiten“). -/
def restWochen (u : Ursache) (dienstjahre verbrauchtGleicheUrsache : Nat) : Nat :=
  volleWochen u dienstjahre - verbrauchtGleicheUrsache

/-- § 1154b Abs 1 Satz 1: Der Anspruch besteht dem Grunde nach, wenn der Dienstnehmer nach Antritt des Dienstes an der Dienstleistung verhindert ist und die Verhinderung nicht vorsätzlich oder durch grobe Fahrlässigkeit verschuldet hat. -/
def anspruchDemGrunde (verhindertNachAntritt : Bool) (vorsatzOderGrobeFahrlaessigkeit : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool verhindertNachAntritt) (Wertung.nicht vorsatzOderGrobeFahrlaessigkeit)

/-- **Befund (§ 1154b Abs 1):** Die Staffel der Wochen mit vollem Entgelt bei Krankheit, an allen Grenzen (4/5, 14/15, 24/25 Dienstjahre). -/
theorem wochen_staffel :
    volleWochenKrankheit 0 = 6 ∧ volleWochenKrankheit 4 = 6 ∧ volleWochenKrankheit 5 = 8 ∧ volleWochenKrankheit 14 = 8 ∧
    volleWochenKrankheit 15 = 10 ∧ volleWochenKrankheit 24 = 10 ∧ volleWochenKrankheit 25 = 12 := by
  decide

/-- **Befund (§ 1154b Abs 1):** Mehr Dienstjahre geben nie weniger Wochen. -/
theorem wochen_monoton (a b : Nat) (h : a ≤ b) : volleWochenKrankheit a ≤ volleWochenKrankheit b := by
  unfold volleWochenKrankheit
  by_cases a1 : 25 ≤ a <;> by_cases a2 : 15 ≤ a <;> by_cases a3 : 5 ≤ a <;>
    by_cases b1 : 25 ≤ b <;> by_cases b2 : 15 ≤ b <;> by_cases b3 : 5 ≤ b <;>
    simp [a1, a2, a3, b1, b2, b3] <;> omega

/-- **Befund (§ 1154b Abs 1 Satz 1):** Feststehendes Verschulden schließt den Anspruch aus, auch wenn der Dienstnehmer verhindert ist. -/
theorem verschulden_schliesst_aus (b : Bool) : anspruchDemGrunde b .ja = .nein := by
  cases b <;> rfl

/-- **Befund (§ 1154b Abs 1 Satz 1):** Ist das Verschulden offen und der Dienstnehmer verhindert, bleibt der Anspruch offen; ohne Verhinderung besteht er nicht, auch wenn das Verschulden offen ist. -/
theorem verschulden_offen_bleibt_offen :
    anspruchDemGrunde true .offen = .offen ∧ anspruchDemGrunde false .offen = .nein ∧ anspruchDemGrunde true .nein = .ja := by
  decide

/-- **Befund (§ 1154b Abs 1 gegen § 8 Abs 1 AngG und § 2 Abs 1 EFZG):** Im zweiten bis fünften Dienstjahr gibt § 1154b zwei Wochen weniger als das EFZG (sechs statt acht). -/
theorem kuerzer_als_efzg_im_zweiten_bis_fuenften_jahr (dj : Nat) (h1 : 1 ≤ dj) (h2 : dj < 5) :
    volleWochenKrankheit dj + 2 = EFZG.Krankenstand.volleWochenKrankheit dj := by
  unfold volleWochenKrankheit EFZG.Krankenstand.volleWochenKrankheit
  by_cases h25 : 25 ≤ dj <;> by_cases h15 : 15 ≤ dj <;> by_cases h5 : 5 ≤ dj <;> by_cases h1' : 1 ≤ dj <;>
    simp [h25, h15, h5, h1'] <;> omega

/-- **Befund (§ 1154b Abs 1):** Ab fünf Dienstjahren ist die Dauer gleich der des EFZG. -/
theorem ab_fuenf_jahren_gleich_efzg (dj : Nat) (h : 5 ≤ dj) :
    volleWochenKrankheit dj = EFZG.Krankenstand.volleWochenKrankheit dj := by
  unfold volleWochenKrankheit EFZG.Krankenstand.volleWochenKrankheit
  by_cases h25 : 25 ≤ dj <;> by_cases h15 : 15 ≤ dj <;> by_cases h1' : 1 ≤ dj <;>
    simp [h25, h15, h1', h] <;> omega

/-- **Befund (§ 1154b Abs 1):** Die Dauer nach § 1154b ist nie länger als die nach dem EFZG. -/
theorem nie_laenger_als_efzg (dj : Nat) : volleWochenKrankheit dj ≤ EFZG.Krankenstand.volleWochenKrankheit dj := by
  unfold volleWochenKrankheit EFZG.Krankenstand.volleWochenKrankheit
  by_cases h25 : 25 ≤ dj <;> by_cases h15 : 15 ≤ dj <;> by_cases h5 : 5 ≤ dj <;> by_cases h1' : 1 ≤ dj <;>
    simp [h25, h15, h5, h1'] <;> omega

/-- **Befund (§ 1154b Abs 2):** Der Rest ist nie negativ und nie größer als die ganze Dauer. -/
theorem rest_nie_negativ (u : Ursache) (dj v : Nat) : restWochen u dj v ≤ volleWochen u dj := by
  unfold restWochen; omega

/-- **Befund (§ 1154b Abs 2, Grenze):** Sind die Wochen genau verbraucht, bleibt nichts; bei einer Woche weniger bleibt eine. -/
theorem rest_bei_erschoepfung_null :
    restWochen .krankheit 0 6 = 0 ∧ restWochen .krankheit 0 5 = 1 ∧ restWochen .krankheit 0 7 = 0 := by
  decide

/-- **Befund (§ 1154b Abs 3):** Bei Arbeitsunfall oder Berufskrankheit acht Wochen, nach 15 Dienstjahren zehn. -/
theorem unfall_wochen :
    volleWochen .arbeitsunfallOderBerufskrankheit 0 = 8 ∧ volleWochen .arbeitsunfallOderBerufskrankheit 14 = 8 ∧
    volleWochen .arbeitsunfallOderBerufskrankheit 15 = 10 ∧ halbeWochen .arbeitsunfallOderBerufskrankheit = 0 := by
  decide

/-- **Befund (§ 1154b Abs 3 Satz 1, „ohne Rücksicht auf andere Zeiten“):** Verbrauchte Krankheitswochen mindern den Unfallanspruch nicht; es zählen nur Wochen derselben Ursache, und der Unfallanspruch ist nie kleiner als der Krankheitsanspruch bis 4 Dienstjahre. -/
theorem unfall_unabhaengig_von_krankheit (dj : Nat) (krankheitVerbraucht : Nat) :
    restWochen .arbeitsunfallOderBerufskrankheit dj 0 = volleWochenUnfall dj ∧
    (dj < 5 → volleWochenKrankheit dj < restWochen .arbeitsunfallOderBerufskrankheit dj 0) ∧
    restWochen .krankheit dj krankheitVerbraucht ≤ volleWochenKrankheit dj := by
  refine ⟨by simp [restWochen, volleWochen], fun h => ?_, by simp [restWochen, volleWochen]⟩
  simp only [restWochen, volleWochen]
  unfold volleWochenKrankheit volleWochenUnfall
  by_cases h25 : 25 ≤ dj <;> by_cases h15 : 15 ≤ dj <;> by_cases h5 : 5 ≤ dj <;>
    simp [h25, h15, h5] <;> omega

/-! ## Andere Verhinderungsgründe (§ 1154b Abs 5 bis 7) -/

/-- § 1154b Abs 5: Anspruch bei anderen wichtigen, die Person betreffenden Gründen, ohne Verschulden und während einer verhältnismäßig kurzen Zeit. -/
def persoenlicherGrund (wichtigerGrund : Wertung) (ohneVerschulden : Bool) (verhaeltnismaessigKurz : Wertung) : Wertung :=
  Wertung.und (Wertung.und wichtigerGrund (Wertung.ofBool ohneVerschulden)) verhaeltnismaessigKurz

/-- § 1154b Abs 6: Der freiwillige Helfer hat den Anspruch, wenn der Einsatz vorliegt und Ausmaß und Lage der Dienstfreistellung mit dem Dienstgeber vereinbart werden. -/
def helferAnspruch (einsatzGrossschaden freistellungVereinbart : Bool) : Bool :=
  einsatzGrossschaden && freistellungVereinbart

/-- § 1154b Abs 7: Der Ablauf der Fristen bleibt bis zum Ablauf von zwei Wochen nach Ende der Verhinderung gehemmt (der Tag des Endes wird nicht mitgezählt). -/
def hemmungBis (endeVerhinderung : Datum) : Datum := Datum.plusTage endeVerhinderung 14

/-- Die Hemmung dauert noch an: Der Tag `heute` liegt nicht nach dem Ende der Hemmung. -/
def gehemmt (heute endeVerhinderung : Datum) : Bool := Datum.le heute (hemmungBis endeVerhinderung)

/-- **Befund (§ 1154b Abs 5):** Ein feststehendes Verschulden oder eine feststehend lange Dauer schließt den Anspruch aus. -/
theorem persoenlicher_grund :
    persoenlicherGrund .ja true .ja = .ja ∧ persoenlicherGrund .ja false .ja = .nein ∧
    persoenlicherGrund .ja true .nein = .nein ∧ persoenlicherGrund .ja true .offen = .offen := by
  decide

/-- **Befund (§ 1154b Abs 6):** Ohne Einsatz oder ohne Vereinbarung der Freistellung gibt es keinen Anspruch. -/
theorem helfer_nur_bei_vereinbarung (e v : Bool) : helferAnspruch e v = true ↔ (e = true ∧ v = true) := by
  cases e <;> cases v <;> simp [helferAnspruch]

/-- **Befund (§ 1154b Abs 7, Grenze):** Endet die Verhinderung am 1. 3. 2027, ist die Hemmung am 15. 3. 2027 noch wirksam, am 16. 3. nicht mehr; im Schaltjahr 2028 (Ende am 20. 2.) währt sie bis 5. 3. -/
theorem hemmung_grenze :
    gehemmt ⟨2027, 3, 15⟩ ⟨2027, 3, 1⟩ = true ∧ gehemmt ⟨2027, 3, 16⟩ ⟨2027, 3, 1⟩ = false ∧
    hemmungBis ⟨2028, 2, 20⟩ = ⟨2028, 3, 5⟩ := by
  decide +kernel

/-! ## Erlöschen der Ansprüche (§ 1156) -/

/-- Art der Beendigung des Dienstverhältnisses nach § 1156. -/
inductive Ende where
  /-- „Ablaufes der Zeit, für die es eingegangen wurde“. -/
  | zeitablauf
  /-- Kündigung; `waehrendDerVerhinderung`: Sie fällt in die Verhinderung (sonst „frühere Kündigung“). -/
  | kuendigung (waehrendDerVerhinderung : Bool)
  /-- Entlassung; `wegenDerVerhinderung`: Sie ist durch die Verhinderung verursacht. -/
  | entlassung (wegenDerVerhinderung : Bool)
  /-- Einvernehmliche Beendigung. -/
  | einvernehmlich
  /-- Austritt des Dienstnehmers (mit oder ohne Verschulden des Dienstgebers). -/
  | austritt
  deriving DecidableEq, Repr

/-- Was mit dem Anspruch bei Ende des Dienstverhältnisses geschieht. -/
inductive Fortzahlung where
  /-- Die Beendigung bleibt „außer Betracht“: Der Anspruch besteht fort. -/
  | bleibt
  /-- Der Anspruch erlischt. -/
  | erlischt
  /-- § 1156 sagt dazu nichts (kein Schluss auf „erlischt“ oder „bleibt“). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1156: Der Anspruch erlischt bei Zeitablauf, früherer Kündigung und Entlassung, die nicht durch die Verhinderung verursacht ist; bei Entlassung wegen der Verhinderung oder Kündigung während der Verhinderung bleibt die Beendigung außer Betracht. -/
def fortzahlung1156 : Ende → Fortzahlung
  | .zeitablauf => .erlischt
  | .kuendigung true => .bleibt
  | .kuendigung false => .erlischt
  | .entlassung true => .bleibt
  | .entlassung false => .erlischt
  | .einvernehmlich => .nichtGeregelt
  | .austritt => .nichtGeregelt

/-- **Befund (§ 1156 Satz 1):** Bei Zeitablauf, früherer Kündigung und Entlassung aus anderem Grund erlischt der Anspruch. -/
theorem erlischt_bei_zeitablauf :
    fortzahlung1156 .zeitablauf = .erlischt ∧ fortzahlung1156 (.kuendigung false) = .erlischt ∧
    fortzahlung1156 (.entlassung false) = .erlischt := by
  decide

/-- **Befund (§ 1156 Satz 2):** Eine Kündigung während der Verhinderung ändert am Anspruch nichts. -/
theorem bleibt_bei_kuendigung_waehrend : fortzahlung1156 (.kuendigung true) = .bleibt := rfl

/-- **Befund (§ 1156 Satz 2):** Eine Entlassung wegen der Verhinderung ändert am Anspruch nichts. -/
theorem bleibt_bei_entlassung_wegen : fortzahlung1156 (.entlassung true) = .bleibt := rfl

/-- **Befund (§ 1156):** Einvernehmliche Beendigung und Austritt regelt § 1156 nicht. -/
theorem einvernehmlich_nicht_geregelt :
    fortzahlung1156 .einvernehmlich = .nichtGeregelt ∧ fortzahlung1156 .austritt = .nichtGeregelt := by
  decide

/-- **Befund (§ 1156 gegen § 9 Abs 1 AngG und § 5 EFZG):** Das EFZG lässt den Anspruch bei einvernehmlicher Beendigung während oder im Hinblick auf die Verhinderung bestehen, § 1156 sagt dazu nichts. -/
theorem einvernehmlich_regeln_efzg_und_nicht_abgb :
    EFZG.Krankenstand.fortzahlungNachEfzg (.einvernehmlich true) = .bleibtBestehen ∧
    fortzahlung1156 .einvernehmlich = .nichtGeregelt := by
  decide

end AustrianLawLean.ABGB.DienstvertragVerhinderung
