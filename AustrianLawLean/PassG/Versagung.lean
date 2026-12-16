import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Passversagung, Passentziehung und Vorlagepflicht (§§ 10a, 14, 15, 19 PassG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Passgesetz 1992 § 14
(`NOR40235253`), § 15 (`NOR40140383`), § 10a (`NOR40076273`), § 19 (`NOR40235254`), § 4a (`NOR40104174`, nur Abs 1 Z 3).

Zitate:
* **§ 14 Abs 1 PassG** (Einleitung und Z 1, 2, 4, 5 wörtlich, Z 3 gekürzt): „Die Ausstellung, die
  Erweiterung des Geltungsbereiches und die Änderung eines Reisepasses sind zu versagen, wenn 1. der
  Passwerber seine Identität nicht zweifelsfrei nachzuweisen vermag oder die erforderliche
  Mitwirkung verweigert, 2. die Freizügigkeit des Paßwerbers auf Grund gesetzlicher Bestimmungen
  beschränkt ist und die Versagung zur Erreichung des Ziels dieser Beschränkung erforderlich ist, 3.
  Tatsachen die Annahme rechtfertigen, daß der Paßwerber den Reisepaß benützen will, um a) sich einer
  wegen einer gerichtlich strafbaren Handlung, die mit mehr als drei Jahren Freiheitsstrafe bedroht
  ist, eingeleiteten Strafverfolgung oder Strafvollstreckung im Inland zu entziehen, b) gerichtlich
  strafbare Zollzuwiderhandlungen zu begehen, […] oder 4. Tatsachen die Annahme rechtfertigen, daß
  durch den Aufenthalt des Paßwerbers im Ausland die innere oder äußere Sicherheit der Republik
  Österreich gefährdet würde, oder 5. Tatsachen die Annahme rechtfertigen, der Passwerber könnte als
  Mitglied einer kriminellen Organisation oder kriminellen oder terroristischen Vereinigung im Sinne
  der §§ 278 bis 278b des Strafgesetzbuches (StGB), BGBl. Nr. 60/1974, durch den Aufenthalt im
  Ausland die innere oder äußere Sicherheit der Republik Österreich gefährden.“
* **§ 14 Abs 2 PassG:** „Von den Bestimmungen des Abs. 1 ist eine Ausnahme nur gemäß § 4a Abs. 1 Z 3
  zulässig.“ (§ 4a Abs 1 Z 3: der Reisepass „nur der Einreise in das Bundesgebiet dient“.)
* **§ 14 Abs 3 PassG:** „Allein das Vorliegen eines voraussichtlich länger als drei Monate dauernden
  Hinderungsgrundes für die Abnahme von Papillarlinienabdrücken der Finger einer oder beider Hände
  steht der Ausstellung eines gewöhnlichen Reisepasses oder eines Dienst- oder Diplomatenpasses nicht
  entgegen.“
* **§ 15 Abs 1 PassG:** „Ein Reisepaß, dessen Gültigkeitsdauer nicht länger als fünf Jahre abgelaufen
  ist, ist zu entziehen, wenn nachträglich Tatsachen bekannt werden oder eintreten, die die
  Versagung der Ausstellung des Reisepasses rechtfertigen.“
* **§ 15 Abs 2 PassG:** „Ein Reisepaß ist ferner zu entziehen, wenn 1. anläßlich einer paßbehördlichen
  Amtshandlung festgestellt wird, daß der Reisepaß nicht mehr die Identität des Paßinhabers
  wiedergibt, sofern es sich nicht um einen zeitlich nach der Passausstellung entstandenen Verlust
  von Gliedmaßen handelt, 2. eine Eintragung der Paßbehörde unrichtig oder unkenntlich ist, 3. das
  Lichtbild fehlt oder den Inhaber nicht mehr zweifelsfrei erkennen läßt, oder 4. der Reisepaß
  verfälscht, nicht mehr vollständig (§ 3 Abs. 2) oder aus sonstigen Gründen unbrauchbar ist.“
* **§ 15 Abs 2a und 3 PassG:** „Dienst- oder Diplomatenpässe sind zu entziehen, wenn die
  Voraussetzungen für eine Ausstellung nicht mehr vorliegen.“ „Unbeschadet der Abs. 1, 2 und 2a ist
  ein nicht zur Entwertung vorgelegter Reisepass (§ 10a) zu entziehen.“
* **§ 15 Abs 4 und 5 PassG:** „Besitzt der Paßinhaber nicht mehr die Staatsbürgerschaft oder liegen
  die Fälle des Abs. 2 und 2a vor, so bedarf es keines Bescheides, wenn der Reisepaß der Behörde ohne
  weiteres zur Entwertung oder - in den Fällen des Abs. 2 Z 1 und 2 - zur Änderung vorgelegt wird.“
  „Vollstreckbar entzogene Reisepässe sind der Paßbehörde unverzüglich vorzulegen. Sie stellen keine
  gültigen Reisedokumente dar und sind von der Behörde zu entwerten.“
* **§ 10a Abs 1 PassG:** „Mit Ausstellung eines Reisepasses ist, sofern nicht § 10 Anwendung findet,
  ein früher ausgestellter im Besitz des Paßinhabers befindlicher Reisepaß derselben Art, dessen
  Gültigkeitsdauer nicht länger als fünf Jahre abgelaufen ist, der nunmehrigen Ausstellungsbehörde
  zur Entwertung vorzulegen.“
* **§ 19 Abs 2 PassG:** „Auf die Ausstellung, die Gültigkeitsdauer und ihre Einschränkung, die
  Vorlagepflicht, die Versagung und die Entziehung von Personal ausweisen, sowie auf die Abnahme von
  Personalausweisen sind die diesbezüglichen, die gewöhnlichen Reisepässe betreffenden Bestimmungen
  dieses Bundesgesetzes einschließlich des § 15 Abs. 5 mit der Maßgabe anzuwenden, daß
  Entziehungsverfahren auf gültige Personalausweise beschränkt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "PassG §14" --gericht Vwgh` und `ris.py judikatur "PassG §15" --gericht
Vwgh` (192 und 143 Treffer, je die ersten zehn gesichtet).
* **VwGH Ra 2025/01/0055** (ECLI:AT:VWGH:2025:RA2025010055.L02, § 14 Abs 1 Z 4 und 5), im Wortlaut:
  „Zur Begründung der Prognose einer Gefährdung im Sinn des § 14 Abs. 1 Z 5 (und auch Z 4) PassG 1992
  ist zwar nicht Voraussetzung, dass der Betreffende tatsächlich schon einmal ein Reisedokument für
  den verpönten Zweck benützt hat; vielmehr ist es nach dem Wortlaut dieser Bestimmungen hinreichend,
  dass Tatsachen die Annahme rechtfertigen, es werde in Zukunft zu einer entsprechenden Gefährdung
  kommen. Dabei ist aber das Gesamtverhalten des Fremden in Betracht zu ziehen und auf Grund
  konkreter Feststellungen eine Beurteilung dahin vorzunehmen, ob und im Hinblick auf welche Umstände
  diese Gefährdungsannahme gerechtfertigt ist“ (Gleichlautend Ra 2025/01/0205, Ra 2026/01/0144).
* **VwGH Ra 2025/01/0055** (ECLI:AT:VWGH:2025:RA2025010055.L03, § 14 Abs 1 Z 3 und § 15 Abs 1),
  im Wortlaut: „Sowohl durch die Verweigerung der Ausstellung eines Reisepasses gemäß § 14 Abs. 1 Z 3
  PassG 1992 als auch durch die Entziehung des Reisepasses wird das unionsrechtlich zustehende Recht
  auf Freizügigkeit eingeschränkt. […] Bloß allgemeine Aussagen hinsichtlich des Erfahrungswissens
  ohne das Anführen konkreter Tatsachen, auf welche die Annahme nach § 14 Abs. 1 Z 3 PassG 1992
  gestützt wird, werden diesen Anforderungen an die Prognose nicht gerecht“. Derselbe Beschluss
  (ECLI:AT:VWGH:2025:RA2025010055.L04): die Grundsätze der Verhältnismäßigkeit „sind auch im
  Hinblick auf die Versagungsgründe des § 14 Abs. 1 Z 4 und 5 PassG 1992 von Bedeutung“.
* **VwGH Ra 2021/01/0026** (ECLI:AT:VWGH:2023:RA2021010026.L01, § 14 Abs 1 Z 3 lit a), im
  Wortlaut: „Die Stichhaltigkeit der strafrechtlichen Vorwürfe, die der eingeleiteten Strafverfolgung
  zugrunde liegen, ist als solche weder Tatbestandserfordernis dieses Passversagungsgrundes, noch ist
  die Passbehörde oder das VwG (sondern vielmehr das Strafgericht) zu einer entsprechenden
  inhaltlichen Prüfung berufen“.
* **VwGH Ro 2022/01/0010** (ECLI:AT:VWGH:2025:RO2022010010.J02, § 14 Abs 1 Z 1 und § 3 Abs 2a), im
  Wortlaut: „Vermag der Passwerber den Nachweis dieses identitätsbezogenen Datums, dessen Eintragung
  er beantragt, zur Festlegung seiner Identität nicht zweifelsfrei zu erbringen, ist ihm die
  Ausstellung des Reisepasses mit den beantragten Eintragungen gemäß § 14 Abs. 1 Z 1 PassG zu
  versagen“ (dort für akademische Grade).
* **VwGH Ra 2026/01/0124** (5. November 2026, ECLI:AT:VWGH:2026:RA2026010124.L08, § 10a Abs 1 und § 15
  Abs 3), im Wortlaut: „Dieselben Erwägungen gelten für die in § 15 Abs. 3 PassG 1992 geregelte
  (bescheidmäßig auszusprechende) Entziehung eines nicht zur Entwertung vorgelegten Reisepasses, dessen
  Gültigkeit nicht länger als fünf Jahre abgelaufen ist. Demnach unterliegen lediglich Reisepässe,
  deren Gültigkeitsdauer länger als fünf Jahre abgelaufen ist, nicht der Entziehung.“ Und
  (ECLI:AT:VWGH:2026:RA2026010124.L09): „Länger als fünf Jahre abgelaufene Reisepässe stellen keine
  gültigen Reisedokumente mehr dar und sind nicht mehr zur Entwertung vorzulegen, zu entziehen oder
  deren Wiedererlangung nach Verlust zu melden“. **Modelländerung:** Der Entziehungsgrund des Abs 3
  (`Entziehungsfakten.nichtZurEntwertungVorgelegt`) gilt nur noch bis zum fünften Jahrestag des Ablaufs, wie Abs 1
  (Theorem `abs3_nach_fuenf_jahren_nicht_mehr`); vorher entzog das Modell auch länger abgelaufene
  Pässe. Die Vorlagepflicht (§ 10a Abs 1) war schon so modelliert.
* **Modellannahme:** Den Rechtssätzen entnimmt das Modell nur, dass die Gründe Z 3 bis 5 eine
  tragfähige Prognose aus konkreten Tatsachen brauchen (Wertung `prognoseTragfaehig`, siehe unten). Dass das
  auch für Inländer gilt, folgt aus dem Wortlaut „Tatsachen die Annahme rechtfertigen“, die
  unionsrechtliche Begründung (Gaydarov) betrifft Unionsbürger; die Gleichsetzung ist **Lehre**.

## Befunde

* **Ohne konkrete Prognose keine Versagung nach Z 3 bis 5 (`ohne_prognose_kein_z3_bis_z5`):** Das
  Modell setzt die Rechtsprechung (Tatsachen, konkrete Feststellungen) als Bedingung der Gründe
  Z 3, 4 und 5 um: Trägt die Prognose nicht (`nein`), sind sie nicht erfüllt. Das ist die Modellannahme, die an die Rechtssätze oben
  anknüpft, kein Gesetzessatz.
* **Drei Jahre genügen nicht (`z3_lit_a_genau_drei_jahre`):** Die Strafverfolgung muss wegen einer
  Tat „mit mehr als drei Jahren Freiheitsstrafe bedroht“ eingeleitet sein; bei genau drei Jahren
  gibt es keinen Versagungsgrund nach Z 3 lit a (nur bei sonstigen Gründen).
* **Fingerabdrücke allein kein Grund (`fingerabdruck_allein_kein_grund`):** Ein Hinderungsgrund für
  die Abnahme der Papillarlinienabdrücke begründet allein keine Versagung (§ 14 Abs 3).
* **Einzige Ausnahme (`ausnahme_nur_einreisepass`):** Von allen Versagungsgründen weicht nur der
  Reisepass ab, der nur der Einreise ins Bundesgebiet dient.
* **Personalausweis: nur gültige (`personalausweis_entziehung_nur_gueltig`,
  `personalausweis_nie_weiter_als_reisepass`):** Entziehungsverfahren betreffen bei Personalausweisen
  nur gültige; die Entziehung eines Personalausweises ist nie weiter reichend als die eines
  Reisepasses.
* **Fünf Jahre nach Ablauf (`abs1_nach_fuenf_jahren_nicht_mehr`, `abs3_nach_fuenf_jahren_nicht_mehr`):**
  Die Entziehung nach Abs 1 geht bis zum fünften Jahrestag des Ablaufs, die nach Abs 2 ist nicht an diese
  Frist gebunden. Die nach Abs 3 (nicht zur Entwertung vorgelegter Pass) geht seit VwGH Ra 2026/01/0124
  ebenfalls nur bis dahin; der Wortlaut des Abs 3 sagt das nicht, es ist die Auslegung des VwGH in Anlehnung an
  § 10a Abs 1 (Rechtssatz L08).

**Wertung Erforderlichkeit (AP 209c):** Ob die Versagung „zur Erreichung des Ziels dieser Beschränkung erforderlich ist“ (§ 14 Abs 1 Z 2),
ist eine `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`), früher `Bool := false` (stillschweigend „nicht erforderlich“, also keine
Versagung); die Voreinstellung ist `offen`. `versagungsgrundW` liefert dafür eine `Wertung` (`offen` heißt: hängt an der Erforderlichkeit, nie
„nicht zu versagen“); ein feststehender anderer Grund (Z 1, 3, 4, 5) schlägt die offene Wertung, und ohne Freizügigkeitsbeschränkung
spielt sie keine Rolle (`versagungsgrundW_wie_bisher`, `versagungsgrundW_monoton_exakt`, `versagungsgrund_offen_beispiele`).

**Wertung Tragfähigkeit der Prognose (AP 209c, Gruppe 5):** Ob die Prognose der Gründe Z 3 bis 5 trägt (konkrete Feststellungen,
Gesamtverhalten, Verhältnismäßigkeit, VwGH Ra 2025/01/0055), ist ebenfalls eine `Grundlagen.Wertung.Wertung`, früher `Bool := true`
(stillschweigend „trägt“: wer nur `z3Sonstige := true` setzte, behauptete damit die Versagung). Die Voreinstellung ist jetzt `offen`; wer
die Gründe Z 3 bis 5 behauptet, entscheidet die Prognose ausdrücklich (`ja`). Bei offener Prognose ist das Ergebnis offen
(`versagungsgrundW = offen`), nie „zu versagen“ und nie „nicht zu versagen“, sofern Tatsachen für Z 3, 4 oder 5 vorliegen
(`z3bis5Tatsachen`); ohne solche Tatsachen spielt die Prognose keine Rolle, und ein feststehender anderer Grund schlägt sie
(`versagungsgrundW_feststehend_schlaegt_offen`, `versagungsgrundW_wie_bisher`, `versagenMitAusnahmeW_monoton_exakt`,
`prognose_offen_beispiele`). Die Tatsachenfelder `z3Sonstige`, `z4Sicherheit`, `z5Organisation` und `entziehungAbsicht` („Tatsachen
rechtfertigen die Annahme“) bleiben `Bool` (Kandidaten von AP 209c).

**Die Gründe als Liste `(festgestellt, offen)` (Paket F2, Issue #837, `gruendeW`, `gruendeW_fest_gdw`, `gruendeW_monoton`,
`gruendeW_exakt`, `gruendeW_beispiele`):** `gruendeOhneZ2` lässt Z 2 und die Gründe Z 3 bis 5 bei offener Prognose weg; ob die Liste leer
ist, sagt deshalb nicht, ob ein Versagungsgrund vorliegt. `gruendeW` ist das Paar aus den festgestellten Gründen (Z 1 aus Tatsachen, Z 2 bei
beschränkter Freizügigkeit und erforderlicher Versagung, Z 3 bis 5 bei Tatsachen und tragfähiger Prognose) und den offenen (Z 2 bei offener
Erforderlichkeit, Z 3 bis 5 bei Tatsachen und offener Prognose). `versagungsgrundW` ist `ja` genau dann, wenn die erste Liste nicht leer ist,
`nein`, wenn beide leer sind, `offen`, wenn nur die zweite nicht leer ist (`versagungsgrundW_ja_gdw`). Im Gitter des Pakets (2304 Fälle:
je zwei Werte für Identität, Mitwirkung, Freizügigkeit, `z3Sonstige`, `z4Sicherheit`, `z5Organisation`, Fingerabdruck-Hindernis und das
Bündel aus Strafverfolgung, Strafdrohung von vier Jahren und Entziehungsabsicht (Z 3 lit a); Erforderlichkeit und Prognose je dreiwertig)
ist `gruendeOhneZ2` in 396 Fällen leer; davon sind 66 `ja` (nur Z 2 steht fest), 144 `nein` und 186 `offen`. In den übrigen 1908
Fällen steht ein Grund fest, und Sicht und Paar stimmen in allen 2304 Fällen überein (nachgerechnet gegen die Gründe in allen
Verfeinerungen, Review F2). Die Form ist dieselbe wie in `NOeJagdG.Jagdkarte.gruendeW`. Regel dazu: AGENTS.md 3.2.

**Annahmen:** (1) Alle Tatsachenfragen („Tatsachen die Annahme rechtfertigen“) sind Bool-Parameter (die Erforderlichkeit der
Versagung nach Z 2 und die Tragfähigkeit der Prognose nach Z 3 bis 5 sind Wertungen, siehe oben);
das Modell entscheidet nur, welche Folge aus den Gründen entsteht. (2) „Nicht länger als fünf Jahre
abgelaufen“ heißt: bis zum fünften Jahrestag des letzten Gültigkeitstages einschließlich. (3) Für Abs 3 ist
der Bezugstag der Tag der Entziehung (`stichtag`); der Rechtssatz sagt in der Gegenwart, länger als fünf Jahre
abgelaufene Pässe seien „nicht mehr“ zu entziehen (L09). Ob stattdessen der Tag der Ausstellung des neuen Passes
(§ 10a Abs 1) maßgeblich wäre, sagt er nicht ausdrücklich; das Modell nimmt den Tag der Entziehung (Lesart).

## Nicht modelliert

* Die Gründe Z 3 lit b bis f im Einzelnen (ein Parameter für sie alle), die Verhältnismäßigkeit im
  Einzelfall und die Gaydarov-Prüfung (nur als Parameter).
* Das Verfahren der Entziehung (Bescheid, Rechtsmittel, aufschiebende Wirkung), die Vollstreckung
  (§ 15 Abs 5 nur als Folge für die Gültigkeit), Pass-Abnahme nach § 107 AußStrG und die zentrale
  Evidenz (§ 22b).
* § 10a Abs 2 (Meldepflicht bei wieder aufgefundenem Pass) und § 10 (weitere Reisepässe) bis auf die
  Ausnahme in der Vorlagepflicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10a, 14, 15, 19 PassG, VwGH Ra 2025/01/0055, Ra 2021/01/0026, Ro 2022/01/0010, Ra 2026/01/0124 | `ohne_prognose_kein_z3_bis_z5`, `z3_lit_a_genau_drei_jahre`, `fingerabdruck_allein_kein_grund`, `personalausweis_nie_weiter_als_reisepass`, `abs1_nach_fuenf_jahren_nicht_mehr`, `abs3_nach_fuenf_jahren_nicht_mehr`, `versagungsgrundW_wie_bisher`, `versagenMitAusnahmeW_monoton_exakt`, `versagungsgrundW_feststehend_schlaegt_offen` (Erforderlichkeit der Versagung und Tragfähigkeit der Prognose als Wertungen), `gruendeW` (Gründe als Liste festgestellt und offen), `gruendeW_exakt`

namespace AustrianLawLean.PassG.Versagung

open Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Art des Reisedokuments (§ 3 Abs 1 und § 19 PassG). -/
inductive Art where
  | gewoehnlicherReisepass
  | dienstpass
  | diplomatenpass
  | personalausweis
  deriving DecidableEq, Repr

/-- Die Tatsachen zu § 14 Abs 1 PassG. Voreinstellung: kein Versagungsgrund aus Tatsachen; die Erforderlichkeit der Versagung (Z 2) und
    die Tragfähigkeit der Prognose (Z 3 bis 5) sind Wertungen und stehen auf `offen`. -/
structure Versagungsfakten where
  /-- Z 1: Der Passwerber weist seine Identität zweifelsfrei nach. -/
  identitaetNachgewiesen : Bool := true
  /-- Z 1: Der Passwerber verweigert die erforderliche Mitwirkung. -/
  mitwirkungVerweigert : Bool := false
  /-- Z 2: Die Freizügigkeit ist auf Grund gesetzlicher Bestimmungen beschränkt. -/
  freizuegigkeitBeschraenkt : Bool := false
  /-- Z 2: Die Versagung ist zur Erreichung des Ziels der Beschränkung erforderlich. Eine Wertung (Verhältnismäßigkeit), kein Faktum;
      Voreinstellung offen. -/
  versagungErforderlich : Wertung := .offen
  /-- Z 3 lit a: Wegen einer gerichtlich strafbaren Handlung ist eine Strafverfolgung oder
      Strafvollstreckung im Inland eingeleitet. -/
  strafverfolgungEingeleitet : Bool := false
  /-- Z 3 lit a: Höchste angedrohte Freiheitsstrafe der Tat in Jahren. -/
  strafdrohungJahre : Nat := 0
  /-- Z 3 lit a: Tatsachen rechtfertigen die Annahme, der Pass solle zur Entziehung benützt
      werden. -/
  entziehungAbsicht : Bool := false
  /-- Z 3 lit b bis f: Tatsachen rechtfertigen die Annahme einer der dort genannten Zwecke. -/
  z3Sonstige : Bool := false
  /-- Z 4: Tatsachen rechtfertigen die Annahme, durch den Aufenthalt im Ausland würde die innere
      oder äußere Sicherheit gefährdet. -/
  z4Sicherheit : Bool := false
  /-- Z 5: Tatsachen rechtfertigen die Annahme, der Passwerber könnte als Mitglied einer
      kriminellen Organisation oder Vereinigung die Sicherheit gefährden. -/
  z5Organisation : Bool := false
  /-- Rechtsprechung (VwGH Ra 2025/01/0055): Die Prognose beruht auf konkreten Feststellungen
      (Gesamtverhalten, konkrete Tatsachen) und wahrt die Verhältnismäßigkeit. Eine Wertung, kein Faktum; Voreinstellung offen (früher
      stillschweigend `true`). -/
  prognoseTragfaehig : Wertung := .offen
  /-- § 14 Abs 3: Voraussichtlich länger als drei Monate dauernder Hinderungsgrund für die Abnahme
      von Papillarlinienabdrücken. -/
  fingerabdruckHindernis : Bool := false
  deriving DecidableEq, Repr

/-- Die Versagungsgründe des § 14 Abs 1. -/
inductive Grund where
  | z1Identitaet
  | z1Mitwirkung
  | z2Freizuegigkeit
  | z3
  | z4
  | z5
  deriving DecidableEq, Repr

/-- § 14 Abs 1 Z 3 lit a: eingeleitete Strafverfolgung wegen einer Tat, die mit *mehr als* drei Jahren
    Freiheitsstrafe bedroht ist, und Tatsachen für die Entziehungsabsicht. -/
def z3LitA (f : Versagungsfakten) : Bool :=
  f.strafverfolgungEingeleitet && decide (3 < f.strafdrohungJahre) && f.entziehungAbsicht

/-- Z 3 steht fest, wenn lit a oder einer der sonstigen Zwecke vorliegt und die Prognose trägt (`ja`). Bei offener Prognose steht Z 3
    nicht fest (und auch nicht das Gegenteil, siehe `z3bis5W`). -/
def z3Feststehend (f : Versagungsfakten) : Bool :=
  (z3LitA f || f.z3Sonstige) && decide (f.prognoseTragfaehig = .ja)

/-- Die Tatsachen für Z 1: Identität nicht nachgewiesen oder Mitwirkung verweigert. -/
def z1Tatsache (f : Versagungsfakten) : Bool := !f.identitaetNachgewiesen || f.mitwirkungVerweigert

/-- Die Tatsachen, die (mit tragfähiger Prognose) einen Grund nach Z 3, 4 oder 5 begründen. -/
def z3bis5Tatsachen (f : Versagungsfakten) : Bool :=
  z3LitA f || f.z3Sonstige || f.z4Sicherheit || f.z5Organisation

/-- Die **feststehenden** Versagungsgründe des § 14 Abs 1 aus Tatsachen (Z 1; Z 3, 4, 5 nur bei tragfähiger Prognose `ja`), ohne Z 2
    (Wertung, siehe `versagungZ2W`). Bei offener Prognose fehlen Z 3 bis 5 in dieser Liste; ob ein Grund vorliegt, sagt dann
    `versagungsgrundW` (`offen`), nie die Leerheit der Liste. Die Gründe als Paar (festgestellt, offen) liefert `gruendeW`. -/
def gruendeOhneZ2 (f : Versagungsfakten) : List Grund :=
  (if !f.identitaetNachgewiesen then [Grund.z1Identitaet] else []) ++
  (if f.mitwirkungVerweigert then [Grund.z1Mitwirkung] else []) ++
  (if z3Feststehend f then [Grund.z3] else []) ++
  (if f.z4Sicherheit && decide (f.prognoseTragfaehig = .ja) then [Grund.z4] else []) ++
  (if f.z5Organisation && decide (f.prognoseTragfaehig = .ja) then [Grund.z5] else [])

/-- § 14 Abs 1 Z 3 bis 5: Tatsachen (lit a, sonstige Zwecke, Sicherheit, Organisation) und tragfähige Prognose (Wertung), Kleene-`und`.
    Ohne Tatsachen für Z 3 bis 5 `nein`, auch bei offener Prognose; bei Tatsachen entscheidet allein die Prognose. -/
def z3bis5W (f : Versagungsfakten) : Wertung :=
  Wertung.und (Wertung.ofBool (z3bis5Tatsachen f)) f.prognoseTragfaehig

/-- § 14 Abs 1 Z 2: Freizügigkeit beschränkt (Tatsache) und Versagung erforderlich (Wertung), Kleene-`und`. Ohne Freizügigkeitsbeschränkung
    `nein`, auch bei offener Erforderlichkeit. -/
def versagungZ2W (f : Versagungsfakten) : Wertung :=
  Wertung.und (Wertung.ofBool f.freizuegigkeitBeschraenkt) f.versagungErforderlich

/-- § 14 Abs 1: Ist die Ausstellung zu versagen (mindestens ein Grund)? Z 1 (Tatsachen), Z 3 bis 5 (Tatsachen mit Prognose, Wertung) oder
    Z 2 (Wertung), Kleene-`oder`: `ja` zu versagen, `nein` nicht, `offen` hängt an der Prognose (Z 3 bis 5) oder an der Erforderlichkeit
    (Z 2). Steht ein anderer Grund fest, ist das Ergebnis `ja`, auch bei offener Wertung. -/
def versagungsgrundW (f : Versagungsfakten) : Wertung :=
  Wertung.oder (Wertung.ofBool (z1Tatsache f)) (Wertung.oder (z3bis5W f) (versagungZ2W f))

/-- § 14 Abs 2: Eine Ausnahme von den Versagungsgründen gibt es nur für den Reisepass, der nach § 4a
    Abs 1 Z 3 nur der Einreise in das Bundesgebiet dient (`nurEinreise`). -/
def versagenMitAusnahmeW (f : Versagungsfakten) (nurEinreise : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool !nurEinreise) (versagungsgrundW f)

/-- Ohne Versagungsfakten (Voreinstellung) wird nie versagt: Ohne Freizügigkeitsbeschränkung ist Z 2 verneint, ohne Tatsachen für
    Z 3 bis 5 sind diese verneint, jeweils auch bei offener Wertung. -/
example : versagungsgrundW {} = .nein := by decide

/-- Befund: Ist die Identität nicht nachgewiesen, ist zu versagen (§ 14 Abs 1 Z 1). -/
theorem identitaet_ungeklaert_versagt (f : Versagungsfakten) (h : f.identitaetNachgewiesen = false) :
    versagungsgrundW f = .ja := by
  simp [versagungsgrundW, z1Tatsache, h, Wertung.oder, Wertung.ofBool]

/-- Befund (Rechtsprechung als Modellannahme): Trägt die Prognose nicht (`nein`), ist weder Z 3 noch Z 4 noch
    Z 5 erfüllt (VwGH Ra 2025/01/0055: konkrete Feststellungen nötig): Die Gründe fehlen in der Liste der feststehenden Gründe, und
    `z3bis5W` ist `nein`. Auch bei offener Prognose stehen die Gründe nicht fest. -/
theorem ohne_prognose_kein_z3_bis_z5 (f : Versagungsfakten) (h : f.prognoseTragfaehig = .nein) :
    Grund.z3 ∉ gruendeOhneZ2 f ∧ Grund.z4 ∉ gruendeOhneZ2 f ∧ Grund.z5 ∉ gruendeOhneZ2 f ∧ z3bis5W f = .nein := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [gruendeOhneZ2, z3Feststehend, h]
  · simp [gruendeOhneZ2, h]
  · simp [gruendeOhneZ2, h]
  · simp [z3bis5W, h, Wertung.und, Wertung.ofBool]
    cases z3bis5Tatsachen f <;> rfl

/-- Befund: Bei genau drei Jahren Strafdrohung ist Z 3 lit a nicht erfüllt, bei vier Jahren schon. -/
theorem z3_lit_a_genau_drei_jahre :
    z3LitA { strafverfolgungEingeleitet := true, strafdrohungJahre := 3, entziehungAbsicht := true }
      = false ∧
    z3LitA { strafverfolgungEingeleitet := true, strafdrohungJahre := 4, entziehungAbsicht := true }
      = true := by
  decide

/-- Beispiel: Z 3 lit a mit vier Jahren führt bei tragfähiger Prognose (`ja`, ausdrücklich angegeben) zur Versagung; ohne eingeleitete
    Strafverfolgung nicht. Mit der Voreinstellung (Prognose offen) wäre es `offen`. -/
example :
    versagungsgrundW { strafverfolgungEingeleitet := true, strafdrohungJahre := 4,
                       entziehungAbsicht := true, prognoseTragfaehig := .ja } = .ja ∧
    versagungsgrundW { strafdrohungJahre := 4, entziehungAbsicht := true } = .nein := by
  decide

/-- Befund: Ein Hinderungsgrund für die Fingerabdrücke allein begründet keine Versagung
    (§ 14 Abs 3). -/
theorem fingerabdruck_allein_kein_grund (b : Bool) :
    versagungsgrundW { fingerabdruckHindernis := b } = .nein := by
  cases b <;> decide

/-- Befund: Mit der Ausnahme für den Einreisepass (§ 14 Abs 2, § 4a Abs 1 Z 3) wird nie versagt;
    ohne sie bleibt es beim Ergebnis des Abs 1. -/
theorem ausnahme_nur_einreisepass (f : Versagungsfakten) :
    versagenMitAusnahmeW f true = .nein ∧ versagenMitAusnahmeW f false = versagungsgrundW f := by
  unfold versagenMitAusnahmeW
  refine ⟨by simp [Wertung.und, Wertung.ofBool], ?_⟩
  cases versagungsgrundW f <;> simp [Wertung.und, Wertung.ofBool]

/-- Beispiel: Auch mit Identitätsmangel wird der Einreisepass nicht versagt. -/
example : versagenMitAusnahmeW { identitaetNachgewiesen := false } true = .nein := by decide

/-! ## Entziehung (§ 15) -/

/-- Ein Reisedokument mit seinem letzten Gültigkeitstag. -/
structure Dokument where
  art : Art
  /-- Letzter Tag der Gültigkeitsdauer. -/
  ablauf : Datum
  deriving DecidableEq, Repr

/-- Das Dokument ist am `stichtag` noch gültig (Ablauf nicht überschritten). -/
def gueltig (d : Dokument) (stichtag : Datum) : Bool := Datum.le stichtag d.ablauf

/-- § 15 Abs 1 und § 10a Abs 1: Die Gültigkeitsdauer ist „nicht länger als fünf Jahre abgelaufen“,
    also bis zum fünften Jahrestag des Ablaufs (das noch gültige Dokument eingeschlossen). -/
def hoechstensFuenfJahreAbgelaufen (d : Dokument) (stichtag : Datum) : Bool :=
  Datum.le stichtag (Datum.geburtstag d.ablauf 5)

/-- Die Entziehungsfakten zu § 15. -/
structure Entziehungsfakten where
  /-- Abs 1: Nachträglich bekannt gewordene oder eingetretene Tatsachen, die die Versagung
      rechtfertigen. -/
  nachtraeglicherVersagungsgrund : Bool := false
  /-- Abs 2 Z 1: Das Dokument gibt die Identität nicht mehr wieder (ohne späteren Gliedmaßenverlust). -/
  identitaetNichtMehr : Bool := false
  /-- Abs 2 Z 2: Eine Eintragung der Passbehörde ist unrichtig oder unkenntlich. -/
  eintragungUnrichtig : Bool := false
  /-- Abs 2 Z 3: Das Lichtbild fehlt oder lässt den Inhaber nicht mehr zweifelsfrei erkennen. -/
  lichtbildMangelhaft : Bool := false
  /-- Abs 2 Z 4: Verfälscht, unvollständig oder aus sonstigen Gründen unbrauchbar. -/
  unbrauchbar : Bool := false
  /-- Abs 2a: Die Voraussetzungen für die Ausstellung eines Dienst- oder Diplomatenpasses liegen
      nicht mehr vor. -/
  ausstellungsvoraussetzungWeggefallen : Bool := false
  /-- Abs 3: Der frühere Pass wurde nicht zur Entwertung vorgelegt (§ 10a). -/
  nichtZurEntwertungVorgelegt : Bool := false
  deriving DecidableEq, Repr

/-- § 15 Abs 1 bis 3 für einen gewöhnlichen Reisepass, Dienst- oder Diplomatenpass: Entziehungsgrund. -/
def entziehungReisepass (d : Dokument) (f : Entziehungsfakten) (stichtag : Datum) : Bool :=
  (f.nachtraeglicherVersagungsgrund && hoechstensFuenfJahreAbgelaufen d stichtag)
  || f.identitaetNichtMehr || f.eintragungUnrichtig || f.lichtbildMangelhaft || f.unbrauchbar
  || ((d.art == Art.dienstpass || d.art == Art.diplomatenpass) && f.ausstellungsvoraussetzungWeggefallen)
  || (f.nichtZurEntwertungVorgelegt && hoechstensFuenfJahreAbgelaufen d stichtag)

/-- § 15 mit § 19 Abs 2: Für Personalausweise gelten die Regeln der Reisepässe, aber
    „Entziehungsverfahren auf gültige Personalausweise beschränkt sind“. -/
def entziehungsgrund (d : Dokument) (f : Entziehungsfakten) (stichtag : Datum) : Bool :=
  match d.art with
  | .personalausweis => entziehungReisepass d f stichtag && gueltig d stichtag
  | _ => entziehungReisepass d f stichtag

/-- Befund: Ein Personalausweis wird nur entzogen, solange er gültig ist (§ 19 Abs 2). -/
theorem personalausweis_entziehung_nur_gueltig (d : Dokument) (f : Entziehungsfakten) (s : Datum)
    (ha : d.art = Art.personalausweis) (h : entziehungsgrund d f s = true) : gueltig d s = true := by
  simp [entziehungsgrund, ha] at h
  exact h.2

/-- Befund: Ein Personalausweis wird nie unter weiteren Voraussetzungen entzogen als ein Reisepass
    mit denselben Fakten. -/
theorem personalausweis_nie_weiter_als_reisepass (d : Dokument) (f : Entziehungsfakten) (s : Datum)
    (ha : d.art = Art.personalausweis) (h : entziehungsgrund d f s = true) :
    entziehungReisepass { d with art := Art.gewoehnlicherReisepass } f s = true := by
  simp only [entziehungsgrund, ha] at h
  simp only [Bool.and_eq_true] at h
  have h1 := h.1
  simp only [entziehungReisepass, hoechstensFuenfJahreAbgelaufen, ha] at h1 ⊢
  simpa using h1

/-- Befund: Die Entziehung nach Abs 1 ist ab dem fünften Jahrestag des Ablaufs nicht mehr möglich;
    Abs 2 bleibt unabhängig davon möglich. Beispiel: Ablauf 1. 3. 2020; am 1. 3. 2025 (fünfter
    Jahrestag) noch Abs 1, am 2. 3. 2025 nicht mehr, aber eine unbrauchbare Seite genügt weiter. -/
theorem abs1_nach_fuenf_jahren_nicht_mehr :
    let d : Dokument := { art := .gewoehnlicherReisepass, ablauf := ⟨2020, 3, 1⟩ }
    let nur1 : Entziehungsfakten := { nachtraeglicherVersagungsgrund := true }
    entziehungsgrund d nur1 ⟨2025, 3, 1⟩ = true ∧
    entziehungsgrund d nur1 ⟨2025, 3, 2⟩ = false ∧
    entziehungsgrund d { unbrauchbar := true } ⟨2025, 3, 2⟩ = true := by
  decide

/-- Befund (VwGH Ra 2026/01/0124, L08): Auch die Entziehung nach Abs 3 geht nur bis zum fünften Jahrestag
    des Ablaufs; ein nicht vorgelegter Reisepass, der länger als fünf Jahre abgelaufen ist, wird nicht
    entzogen. Beispiel: Ablauf 1. 3. 2020; am 1. 3. 2025 noch Abs 3, am 2. 3. 2025 nicht mehr; ein
    noch gültiger, nicht vorgelegter Pass wird entzogen. -/
theorem abs3_nach_fuenf_jahren_nicht_mehr :
    let d : Dokument := { art := .gewoehnlicherReisepass, ablauf := ⟨2020, 3, 1⟩ }
    let nur3 : Entziehungsfakten := { nichtZurEntwertungVorgelegt := true }
    entziehungsgrund d nur3 ⟨2025, 3, 1⟩ = true ∧
    entziehungsgrund d nur3 ⟨2025, 3, 2⟩ = false ∧
    entziehungsgrund { d with ablauf := ⟨2030, 3, 1⟩ } nur3 ⟨2026, 12, 5⟩ = true := by
  decide

/-- Beispiel: Ein abgelaufener Personalausweis wird nicht mehr entzogen, ein gültiger schon. -/
example :
    let d : Dokument := { art := .personalausweis, ablauf := ⟨2026, 1, 1⟩ }
    entziehungsgrund d { unbrauchbar := true } ⟨2026, 12, 5⟩ = false ∧
    entziehungsgrund d { unbrauchbar := true } ⟨2025, 12, 5⟩ = true := by
  decide

/-- Grundlage einer Entziehung für die Frage, ob es eines Bescheides bedarf (§ 15 Abs 4). -/
inductive Grundlage where
  | abs1
  | abs2
  | abs2a
  | abs3
  | staatsbuergerschaftVerloren
  deriving DecidableEq, Repr

/-- § 15 Abs 4: Ist die Staatsbürgerschaft verloren (§ 4) oder liegt ein Fall des Abs 2 oder 2a vor,
    bedarf es keines Bescheides, wenn der Pass „ohne weiteres“ vorgelegt wird (`vorgelegt`). In den
    Fällen des Abs 1 und 3 braucht es immer einen Bescheid. -/
def bescheidNoetig (g : Grundlage) (vorgelegt : Bool) : Bool :=
  match g with
  | .abs1 => true
  | .abs3 => true
  | _ => !vorgelegt

/-- Befund: Bei freiwilliger Vorlage braucht es nur im Fall des Abs 1 und 3 einen Bescheid. -/
theorem vorlage_ohne_bescheid :
    bescheidNoetig .staatsbuergerschaftVerloren true = false ∧
    bescheidNoetig .abs2 true = false ∧ bescheidNoetig .abs2a true = false ∧
    bescheidNoetig .abs1 true = true ∧ bescheidNoetig .abs3 true = true := by
  decide

/-- Beispiel: Ohne Vorlage braucht es auch bei Verlust der Staatsbürgerschaft einen Bescheid. -/
example : bescheidNoetig .staatsbuergerschaftVerloren false = true := by decide

/-- § 15 Abs 5: Ein vollstreckbar entzogener Reisepass ist kein gültiges Reisedokument. -/
def gueltigesReisedokument (d : Dokument) (stichtag : Datum) (vollstreckbarEntzogen : Bool) : Bool :=
  gueltig d stichtag && !vollstreckbarEntzogen

/-- Befund: Ein vollstreckbar entzogener Pass ist nie ein gültiges Reisedokument. -/
theorem entzogen_nie_gueltig (d : Dokument) (s : Datum) :
    gueltigesReisedokument d s true = false := by
  simp [gueltigesReisedokument]

/-- Beispiel: Ein gültiger, nicht entzogener Pass ist ein gültiges Reisedokument. -/
example : gueltigesReisedokument { art := .gewoehnlicherReisepass, ablauf := ⟨2030, 1, 1⟩ }
    ⟨2026, 12, 5⟩ false = true := by decide

/-! ## Vorlagepflicht (§ 10a Abs 1) -/

/-- § 10a Abs 1: Mit der Ausstellung eines neuen Reisepasses ist ein früher ausgestellter Reisepass
    derselben Art, der nicht länger als fünf Jahre abgelaufen ist, zur Entwertung vorzulegen, außer
    wenn der neue Pass ein weiterer Reisepass nach § 10 ist (`weitererPass`). -/
def vorlagepflicht (alt : Dokument) (neueArt : Art) (weitererPass : Bool) (stichtag : Datum) : Bool :=
  !weitererPass && alt.art == neueArt && hoechstensFuenfJahreAbgelaufen alt stichtag

/-- Befund: Wer einen weiteren Reisepass nach § 10 erhält, muss den alten nicht vorlegen. -/
theorem weiterer_pass_keine_vorlage (alt : Dokument) (a : Art) (s : Datum) :
    vorlagepflicht alt a true s = false := by
  simp [vorlagepflicht]

/-- Beispiel: Ein vor drei Jahren abgelaufener Reisepass ist vorzulegen, ein vor sechs Jahren
    abgelaufener nicht mehr. -/
example :
    vorlagepflicht { art := .gewoehnlicherReisepass, ablauf := ⟨2023, 12, 1⟩ }
      .gewoehnlicherReisepass false ⟨2026, 12, 5⟩ = true ∧
    vorlagepflicht { art := .gewoehnlicherReisepass, ablauf := ⟨2020, 12, 1⟩ }
      .gewoehnlicherReisepass false ⟨2026, 12, 5⟩ = false := by
  decide

/-! ## Offene Wertungen: Erforderlichkeit der Versagung (§ 14 Abs 1 Z 2) und Tragfähigkeit der Prognose (Z 3 bis 5) -/

/-- Hilfssatz: Die Liste der feststehenden Gründe ist genau dann leer, wenn weder Z 1 gilt noch Tatsachen für Z 3 bis 5 mit
    Prognose `ja` vorliegen. -/
theorem gruendeOhneZ2_isEmpty (f : Versagungsfakten) :
    (gruendeOhneZ2 f).isEmpty = !(z1Tatsache f || (z3bis5Tatsachen f && decide (f.prognoseTragfaehig = .ja))) := by
  have key : ∀ a b c d e : Bool,
      (((if a then [Grund.z1Identitaet] else []) ++ (if b then [Grund.z1Mitwirkung] else []) ++ (if c then [Grund.z3] else []) ++
        (if d then [Grund.z4] else []) ++ (if e then [Grund.z5] else [])).isEmpty) = !(a || b || c || d || e) := by
    decide
  have h := key (!f.identitaetNachgewiesen) f.mitwirkungVerweigert (z3Feststehend f)
    (f.z4Sicherheit && decide (f.prognoseTragfaehig = .ja)) (f.z5Organisation && decide (f.prognoseTragfaehig = .ja))
  unfold gruendeOhneZ2
  rw [h]
  unfold z1Tatsache z3bis5Tatsachen z3Feststehend z3LitA
  cases f.identitaetNachgewiesen <;> cases f.mitwirkungVerweigert <;> cases f.strafverfolgungEingeleitet <;>
    cases decide (3 < f.strafdrohungJahre) <;> cases f.entziehungAbsicht <;> cases f.z3Sonstige <;>
    cases f.z4Sicherheit <;> cases f.z5Organisation <;> cases decide (f.prognoseTragfaehig = .ja) <;> rfl

/-- **Satz (Verhalten wie bisher):** Sind beide Wertungen entschieden, rechnet `versagungsgrundW` wie die frühere Bool-Fassung
    (`versagungErforderlich : Bool` und `prognoseTragfaehig : Bool`, `ja` als `true`): Ein Grund aus Tatsachen (mit tragfähiger Prognose
    für Z 3 bis 5) oder Z 2 (Freizügigkeit beschränkt und Versagung erforderlich) führt zur Versagung. -/
theorem versagungsgrundW_wie_bisher (f : Versagungsfakten) (h : f.versagungErforderlich ≠ .offen)
    (hp : f.prognoseTragfaehig ≠ .offen) :
    versagungsgrundW f = Wertung.ofBool
      (!(gruendeOhneZ2 f).isEmpty || (f.freizuegigkeitBeschraenkt && decide (f.versagungErforderlich = .ja))) := by
  rw [gruendeOhneZ2_isEmpty]
  unfold versagungsgrundW versagungZ2W z3bis5W
  cases hw : f.versagungErforderlich <;> cases hq : f.prognoseTragfaehig <;> rw [hw] at h <;> rw [hq] at hp <;>
    try exact absurd rfl h
  all_goals try exact absurd rfl hp
  all_goals
    cases z1Tatsache f <;> cases z3bis5Tatsachen f <;> cases f.freizuegigkeitBeschraenkt <;>
      simp [Wertung.und, Wertung.oder, Wertung.ofBool]

/-- **Satz (feststehend schlägt offen, § 14 Abs 1):** Steht ein Grund aus Tatsachen fest (Z 1; Z 3 bis 5 mit tragfähiger Prognose),
    ist zu versagen, auch bei offenen Wertungen (`ja`). Ohne Freizügigkeitsbeschränkung spielt Z 2 keine Rolle; ohne Tatsachen für
    Z 3 bis 5 spielt die Prognose keine Rolle. -/
theorem versagungsgrundW_feststehend_schlaegt_offen (f : Versagungsfakten) :
    (gruendeOhneZ2 f ≠ [] → versagungsgrundW f = .ja) ∧
    (f.freizuegigkeitBeschraenkt = false →
      versagungsgrundW f = Wertung.oder (Wertung.ofBool (z1Tatsache f)) (z3bis5W f)) ∧
    (z3bis5Tatsachen f = false →
      versagungsgrundW f = Wertung.oder (Wertung.ofBool (z1Tatsache f)) (versagungZ2W f)) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · have hne : (gruendeOhneZ2 f).isEmpty = false := by
      cases hl : gruendeOhneZ2 f with
      | nil => exact absurd hl h
      | cons _ _ => rfl
    rw [gruendeOhneZ2_isEmpty] at hne
    unfold versagungsgrundW z3bis5W
    have hz : (z1Tatsache f || (z3bis5Tatsachen f && decide (f.prognoseTragfaehig = .ja))) = true := by
      cases hh : (z1Tatsache f || (z3bis5Tatsachen f && decide (f.prognoseTragfaehig = .ja))) <;> simp_all
    cases hp : f.prognoseTragfaehig <;> cases hz1 : z1Tatsache f <;> cases hz3 : z3bis5Tatsachen f <;>
      simp_all [Wertung.und, Wertung.oder, Wertung.ofBool]
  · simp [versagungsgrundW, versagungZ2W, h, Wertung.und, Wertung.ofBool, Wertung.oder]
    cases z1Tatsache f <;> cases z3bis5W f <;> rfl
  · simp [versagungsgrundW, z3bis5W, h, Wertung.und, Wertung.ofBool, Wertung.oder]
    cases z1Tatsache f <;> cases versagungZ2W f <;> rfl

/-- Die Tatsachen als Eingabe: `f'` verfeinert `f`, wenn es sich nur in den Wertungen `versagungErforderlich` und
    `prognoseTragfaehig` unterscheidet und diese verfeinert; entschieden heißt: keine von beiden ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Versagungsfakten :=
  ⟨fun f f' => ∃ w v, f' = { f with versagungErforderlich := w, prognoseTragfaehig := v } ∧
      Wertung.Verfeinert f.versagungErforderlich w ∧ Wertung.Verfeinert f.prognoseTragfaehig v,
   fun f => f.versagungErforderlich ≠ .offen ∧ f.prognoseTragfaehig ≠ .offen⟩

/-- Der Kern von `versagenMitAusnahmeW` als Funktion der beiden Wertungen `c = (Prognose, Erforderlichkeit)`: Die Tatsachen sind
    fest, die Wertungen gehen je einmal ein (read-once). -/
def versagenKern (f : Versagungsfakten) (nurEinreise : Bool) (c : Wertung × Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool !nurEinreise)
    (Wertung.oder (Wertung.ofBool (z1Tatsache f))
      (Wertung.oder (Wertung.und (Wertung.ofBool (z3bis5Tatsachen f)) c.1)
        (Wertung.und (Wertung.ofBool f.freizuegigkeitBeschraenkt) c.2)))

/-- `versagenMitAusnahmeW` ist der Kern, angewandt auf die beiden Wertungen der Tatsachen. -/
theorem versagenMitAusnahmeW_eq_kern (f : Versagungsfakten) (nurEinreise : Bool) :
    versagenMitAusnahmeW f nurEinreise = versagenKern f nurEinreise (f.prognoseTragfaehig, f.versagungErforderlich) := rfl

/-- Hilfssatz: Der Kern ist in den beiden Wertungen monoton. -/
theorem versagenKern_monoton (f : Versagungsfakten) (nurEinreise : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (versagenKern f nurEinreise) := by
  rintro ⟨p, e⟩ ⟨p', e'⟩ ⟨hp, he⟩
  exact Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.oder_mono (Wertung.verfeinert_refl _)
      (Wertung.oder_mono (Wertung.und_mono (Wertung.verfeinert_refl _) hp)
        (Wertung.und_mono (Wertung.verfeinert_refl _) he)))

/-- Hilfssatz: Der Kern ist in den beiden Wertungen exakt (aus den Kombinatoren: `Exakt.ofBool_und`, `Exakt.ofBool_oder`,
    `Exakt.prod_oder`, `exakt_wertung`): jede Wertung geht genau einmal ein. -/
theorem versagenKern_exakt (f : Versagungsfakten) (nurEinreise : Bool) :
    Grundlagen.WertungSchnittstelle.Exakt (versagenKern f nurEinreise) :=
  Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _
    (Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _
      (Grundlagen.WertungSchnittstelle.Exakt.prod_oder
        (f := fun c : Wertung => Wertung.und (Wertung.ofBool (z3bis5Tatsachen f)) c)
        (g := fun c : Wertung => Wertung.und (Wertung.ofBool f.freizuegigkeitBeschraenkt) c)
        Wertung.verfeinert_refl Wertung.verfeinert_refl
        (Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ Grundlagen.WertungSchnittstelle.exakt_wertung)
        (Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ Grundlagen.WertungSchnittstelle.exakt_wertung)))

/-- **Satz (Monotonie, Exaktheit und Vollständigkeit, `versagenMitAusnahmeW`, Schnittstelle):** Entscheidet man die Erforderlichkeit
    und die Prognose, verfeinert sich das Ergebnis (`ja` und `nein` bleiben), ist es offen, gibt es zwei Verfeinerungen mit `ja` und
    `nein` (`Grundlagen.WertungSchnittstelle.offen_gdw`), und bei entschiedenen Wertungen ist es nie offen. Der Beweis zerlegt die
    Funktion in die Tatsachen und die beiden Wertungen (`versagenKern`, `Exakt.zerlegt`); jede Wertung geht genau einmal ein. Gilt
    ebenso für `versagungsgrundW` (`nurEinreise = false`). -/
theorem versagenMitAusnahmeW_monoton_exakt (nurEinreise : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun f : Versagungsfakten => versagenMitAusnahmeW f nurEinreise) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun f : Versagungsfakten => versagenMitAusnahmeW f nurEinreise) ∧
    Grundlagen.WertungSchnittstelle.Vollstaendig (fun f : Versagungsfakten => versagenMitAusnahmeW f nurEinreise) := by
  have hfix : ∀ f f' : Versagungsfakten, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert f f' →
      versagenKern f' nurEinreise = versagenKern f nurEinreise := by
    rintro f _ ⟨w, v, rfl, _, _⟩; rfl
  have hex : Grundlagen.WertungSchnittstelle.Exakt (fun f : Versagungsfakten => versagenMitAusnahmeW f nurEinreise) :=
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (f : Versagungsfakten) (c : Wertung × Wertung) => versagenKern f nurEinreise c)
      (r := fun (f : Versagungsfakten) => (f.prognoseTragfaehig, f.versagungErforderlich))
      (fun f => versagenKern_exakt f nurEinreise) hfix
      (by
        rintro f ⟨c1, c2⟩ ⟨h1, h2⟩
        exact ⟨{ f with versagungErforderlich := c2, prognoseTragfaehig := c1 }, ⟨c2, c1, rfl, h2, h1⟩, rfl⟩)
  refine ⟨Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (f : Versagungsfakten) (c : Wertung × Wertung) => versagenKern f nurEinreise c)
      (r := fun (f : Versagungsfakten) => (f.prognoseTragfaehig, f.versagungErforderlich))
      (fun f => versagenKern_monoton f nurEinreise) hfix
      (by rintro f _ ⟨w, v, rfl, hw, hv⟩; exact ⟨hv, hw⟩),
    hex,
    Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
      (by
        rintro f _ hf ⟨w, v, rfl, hw, hv⟩
        rw [← Wertung.gleich_wenn_bestimmt hw hf.1, ← Wertung.gleich_wenn_bestimmt hv hf.2]) hex⟩

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Versagungsfakten` (`versagenMitAusnahmeW_monoton_exakt`). -/
example :
    let f : Versagungsfakten := { freizuegigkeitBeschraenkt := true, versagungErforderlich := .nein,
                                  prognoseTragfaehig := .nein }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden f ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (versagenMitAusnahmeW f false) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ freizuegigkeitBeschraenkt := true, versagungErforderlich := .nein,
         prognoseTragfaehig := .nein } : Versagungsfakten) := ⟨by decide, by decide⟩
  exact ⟨h, (versagenMitAusnahmeW_monoton_exakt false).2.2 _ h⟩

/-- **Beispiel (offene Wertungen, AP 209c):** Bei beschränkter Freizügigkeit und der Voreinstellung (Erforderlichkeit offen) ist
    die Versagung offen, weder „zu versagen“ noch „nicht zu versagen“. Mit `ja` ist zu versagen, mit `nein` nicht. Ein Grund aus
    Tatsachen schlägt die offene Wertung (`ja`); ohne Beschränkung der Freizügigkeit spielt sie keine Rolle (`nein`). Für den
    Einreisepass (Abs 2) bleibt es bei `nein`. -/
theorem versagungsgrund_offen_beispiele :
    ({} : Versagungsfakten).versagungErforderlich = .offen ∧
    versagungsgrundW { freizuegigkeitBeschraenkt := true } = .offen ∧
    versagungsgrundW { freizuegigkeitBeschraenkt := true, versagungErforderlich := .ja } = .ja ∧
    versagungsgrundW { freizuegigkeitBeschraenkt := true, versagungErforderlich := .nein } = .nein ∧
    versagungsgrundW { freizuegigkeitBeschraenkt := true, mitwirkungVerweigert := true } = .ja ∧
    versagungsgrundW { freizuegigkeitBeschraenkt := false } = .nein ∧
    versagenMitAusnahmeW { freizuegigkeitBeschraenkt := true } false = .offen ∧
    versagenMitAusnahmeW { freizuegigkeitBeschraenkt := true } true = .nein := by
  decide

/-- **Beispiel (offene Prognose, AP 209c, Gruppe 5):** Wer Tatsachen für einen Grund nach Z 3 bis 5 behauptet (`z3Sonstige`, `z4Sicherheit`,
    `z5Organisation`, Z 3 lit a), aber die Prognose nicht entscheidet (Voreinstellung `offen`, früher stillschweigend `true`), erhält
    weder „zu versagen“ noch „nicht zu versagen“ (`offen`). Mit `ja` ist zu versagen, mit `nein` nicht. Ohne solche Tatsachen spielt die
    Prognose keine Rolle (`nein`); ein feststehender anderer Grund (Z 1) schlägt sie (`ja`); für den Einreisepass (Abs 2) bleibt es bei
    `nein`. Die beiden Wertungen gehen unabhängig voneinander ein. -/
theorem prognose_offen_beispiele :
    ({} : Versagungsfakten).prognoseTragfaehig = .offen ∧
    versagungsgrundW { z3Sonstige := true } = .offen ∧
    versagungsgrundW { z4Sicherheit := true } = .offen ∧
    versagungsgrundW { z5Organisation := true } = .offen ∧
    versagungsgrundW { strafverfolgungEingeleitet := true, strafdrohungJahre := 4, entziehungAbsicht := true } = .offen ∧
    versagungsgrundW { z3Sonstige := true, prognoseTragfaehig := .ja } = .ja ∧
    versagungsgrundW { z4Sicherheit := true, prognoseTragfaehig := .ja } = .ja ∧
    versagungsgrundW { z5Organisation := true, prognoseTragfaehig := .ja } = .ja ∧
    versagungsgrundW { z3Sonstige := true, prognoseTragfaehig := .nein } = .nein ∧
    versagungsgrundW { strafdrohungJahre := 4, entziehungAbsicht := true } = .nein ∧
    versagungsgrundW { z3Sonstige := true, identitaetNachgewiesen := false } = .ja ∧
    versagenMitAusnahmeW { z3Sonstige := true } true = .nein ∧
    versagungsgrundW { z3Sonstige := true, freizuegigkeitBeschraenkt := true, versagungErforderlich := .nein } = .offen ∧
    versagungsgrundW { z3Sonstige := true, freizuegigkeitBeschraenkt := true, versagungErforderlich := .ja } = .ja ∧
    versagungsgrundW { z3Sonstige := true, prognoseTragfaehig := .nein, freizuegigkeitBeschraenkt := true } = .offen ∧
    versagungsgrundW { z3Sonstige := true, prognoseTragfaehig := .nein, freizuegigkeitBeschraenkt := true,
                       versagungErforderlich := .nein } = .nein := by
  decide

/-! ## Die Gründe als Liste `(festgestellt, offen)` (Paket F2, Bericht A1, Issue #837) -/

/-- Alle Versagungsgründe des § 14 Abs 1 in der Reihenfolge des Gesetzes. -/
def alleGruende : List Grund := [.z1Identitaet, .z1Mitwirkung, .z2Freizuegigkeit, .z3, .z4, .z5]

/-- Jeder Grund steht in `alleGruende`. -/
theorem mem_alleGruende (g : Grund) : g ∈ alleGruende := by
  cases g <;> simp [alleGruende]

/-- Liegt der Versagungsgrund `g` vor (§ 14 Abs 1)? Z 1 sind Tatsachen, Z 2 ist die Wertung `versagungZ2W` (Freizügigkeit beschränkt und
    Versagung erforderlich), Z 3 bis 5 sind Tatsachen mit der Wertung der Prognose (Kleene-`und`: ohne Tatsachen `nein`, auch bei offener
    Prognose). -/
def grundVorliegtW (f : Versagungsfakten) : Grund → Wertung
  | .z1Identitaet => Wertung.ofBool !f.identitaetNachgewiesen
  | .z1Mitwirkung => Wertung.ofBool f.mitwirkungVerweigert
  | .z2Freizuegigkeit => versagungZ2W f
  | .z3 => Wertung.und (Wertung.ofBool (z3LitA f || f.z3Sonstige)) f.prognoseTragfaehig
  | .z4 => Wertung.und (Wertung.ofBool f.z4Sicherheit) f.prognoseTragfaehig
  | .z5 => Wertung.und (Wertung.ofBool f.z5Organisation) f.prognoseTragfaehig

/-- **Die Gründe als Paar `(festgestellt, offen)` (Paket F2):** Die festgestellten Versagungsgründe (`ja`) und die offenen (`offen`),
    jeweils in der Reihenfolge des Gesetzes. Anders als `gruendeOhneZ2` enthält das Paar Z 2 und die Gründe Z 3 bis 5 bei offener Prognose
    (als offen). Ändert kein bestehendes Ergebnis. -/
def gruendeW (f : Versagungsfakten) : List Grund × List Grund :=
  Grundlagen.WertungSchnittstelle.gruendeFestOffen alleGruende grundVorliegtW f

/-- **Satz (festgestellte Gründe):** Ein Grund steht fest genau dann, wenn er in `gruendeOhneZ2` steht oder Z 2 ist und `versagungZ2W`
    `ja` ist. -/
theorem gruendeW_fest_gdw (f : Versagungsfakten) (g : Grund) :
    g ∈ (gruendeW f).1 ↔ g ∈ gruendeOhneZ2 f ∨ (g = .z2Freizuegigkeit ∧ versagungZ2W f = .ja) := by
  unfold gruendeW
  rw [Grundlagen.WertungSchnittstelle.mem_gruendeFestOffen_fest]
  simp only [mem_alleGruende, true_and]
  cases g
  · cases hi : f.identitaetNachgewiesen <;> simp [grundVorliegtW, gruendeOhneZ2, hi, Wertung.ofBool]
  · cases hm : f.mitwirkungVerweigert <;> simp [grundVorliegtW, gruendeOhneZ2, hm, Wertung.ofBool]
  · simp [grundVorliegtW, gruendeOhneZ2]
  · cases hp : f.prognoseTragfaehig <;> cases hl : z3LitA f <;> cases hs : f.z3Sonstige <;>
      simp [grundVorliegtW, gruendeOhneZ2, z3Feststehend, hp, hl, hs, Wertung.und, Wertung.ofBool]
  · cases hp : f.prognoseTragfaehig <;> cases hz : f.z4Sicherheit <;>
      simp [grundVorliegtW, gruendeOhneZ2, hp, hz, Wertung.und, Wertung.ofBool]
  · cases hp : f.prognoseTragfaehig <;> cases hz : f.z5Organisation <;>
      simp [grundVorliegtW, gruendeOhneZ2, hp, hz, Wertung.und, Wertung.ofBool]

/-- **Satz (offene Gründe):** Ein Grund ist offen genau dann, wenn er Z 2 ist und `versagungZ2W` `offen` ist, oder Z 3, Z 4 oder Z 5 ist,
    Tatsachen dafür vorliegen und die Prognose `offen` ist. -/
theorem gruendeW_offen_gdw (f : Versagungsfakten) (g : Grund) :
    g ∈ (gruendeW f).2 ↔
      ((g = .z2Freizuegigkeit ∧ versagungZ2W f = .offen) ∨
        (g = .z3 ∧ (z3LitA f || f.z3Sonstige) = true ∧ f.prognoseTragfaehig = .offen) ∨
        (g = .z4 ∧ f.z4Sicherheit = true ∧ f.prognoseTragfaehig = .offen) ∨
        (g = .z5 ∧ f.z5Organisation = true ∧ f.prognoseTragfaehig = .offen)) := by
  unfold gruendeW
  rw [Grundlagen.WertungSchnittstelle.mem_gruendeFestOffen_offen]
  simp only [mem_alleGruende, true_and]
  cases g
  · cases hi : f.identitaetNachgewiesen <;> simp [grundVorliegtW, hi, Wertung.ofBool]
  · cases hm : f.mitwirkungVerweigert <;> simp [grundVorliegtW, hm, Wertung.ofBool]
  · simp [grundVorliegtW]
  · cases hp : f.prognoseTragfaehig <;> cases hl : z3LitA f <;> cases hs : f.z3Sonstige <;>
      simp [grundVorliegtW, hp, hl, hs, Wertung.und, Wertung.ofBool]
  · cases hp : f.prognoseTragfaehig <;> cases hz : f.z4Sicherheit <;>
      simp [grundVorliegtW, hp, hz, Wertung.und, Wertung.ofBool]
  · cases hp : f.prognoseTragfaehig <;> cases hz : f.z5Organisation <;>
      simp [grundVorliegtW, hp, hz, Wertung.und, Wertung.ofBool]

/-- **Satz (Sicht und Paar):** `versagungsgrundW` ist `ja` genau dann, wenn ein Grund festgestellt ist, `nein`, wenn weder ein Grund
    festgestellt noch einer offen ist, und `offen`, wenn keiner festgestellt, aber einer offen ist. Die Leerheit von `gruendeOhneZ2`
    allein sagt das nicht (sie lässt Z 2 und die offenen Gründe Z 3 bis 5 aus). -/
theorem versagungsgrundW_ja_gdw (f : Versagungsfakten) :
    (versagungsgrundW f = .ja ↔ (gruendeW f).1 ≠ []) ∧
    (versagungsgrundW f = .nein ↔ (gruendeW f).1 = [] ∧ (gruendeW f).2 = []) ∧
    (versagungsgrundW f = .offen ↔ (gruendeW f).1 = [] ∧ (gruendeW f).2 ≠ []) := by
  unfold gruendeW
  simp only [ne_eq, Grundlagen.WertungSchnittstelle.gruendeFestOffen_fest_leer,
    Grundlagen.WertungSchnittstelle.gruendeFestOffen_offen_leer, alleGruende]
  unfold versagungsgrundW versagungZ2W z3bis5W z3bis5Tatsachen z1Tatsache
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq, grundVorliegtW, versagungZ2W]
  generalize (z3LitA f || f.z3Sonstige) = A
  cases f.prognoseTragfaehig <;> cases f.versagungErforderlich <;> cases f.identitaetNachgewiesen <;>
    cases f.mitwirkungVerweigert <;> cases A <;> cases f.z4Sicherheit <;> cases f.z5Organisation <;>
    cases f.freizuegigkeitBeschraenkt <;> simp [Wertung.und, Wertung.oder, Wertung.ofBool]

/-- Hilfssatz: Die Prognose als Wertung der Tatsachen ist monoton. -/
theorem prognose_monoton : Grundlagen.WertungSchnittstelle.Monoton (fun f : Versagungsfakten => f.prognoseTragfaehig) := by
  rintro f _ ⟨w, v, rfl, _, hv⟩; exact hv

/-- Hilfssatz: Die Prognose als Wertung der Tatsachen ist exakt: Ist sie offen, gibt es Verfeinerungen mit `ja` und mit `nein`. -/
theorem prognose_exakt : Grundlagen.WertungSchnittstelle.Exakt (fun f : Versagungsfakten => f.prognoseTragfaehig) := by
  intro f ho
  have h : f.prognoseTragfaehig = .offen := Decidable.of_not_not ho
  exact ⟨{ f with prognoseTragfaehig := .ja }, { f with prognoseTragfaehig := .nein },
    ⟨f.versagungErforderlich, .ja, rfl, Wertung.verfeinert_refl _, by rw [h]; exact Wertung.offen_verfeinert _⟩,
    ⟨f.versagungErforderlich, .nein, rfl, Wertung.verfeinert_refl _, by rw [h]; exact Wertung.offen_verfeinert _⟩,
    by show Wertung.ja ≠ Wertung.offen; decide, by show Wertung.nein ≠ Wertung.offen; decide,
    by show ¬ (Wertung.ja = Wertung.offen ∨ Wertung.ja = Wertung.nein); decide⟩

/-- Hilfssatz: Die Erforderlichkeit als Wertung der Tatsachen ist monoton. -/
theorem erforderlich_monoton : Grundlagen.WertungSchnittstelle.Monoton (fun f : Versagungsfakten => f.versagungErforderlich) := by
  rintro f _ ⟨w, v, rfl, hw, _⟩; exact hw

/-- Hilfssatz: Die Erforderlichkeit als Wertung der Tatsachen ist exakt. -/
theorem erforderlich_exakt : Grundlagen.WertungSchnittstelle.Exakt (fun f : Versagungsfakten => f.versagungErforderlich) := by
  intro f ho
  have h : f.versagungErforderlich = .offen := Decidable.of_not_not ho
  exact ⟨{ f with versagungErforderlich := .ja }, { f with versagungErforderlich := .nein },
    ⟨.ja, f.prognoseTragfaehig, rfl, by rw [h]; exact Wertung.offen_verfeinert _, Wertung.verfeinert_refl _⟩,
    ⟨.nein, f.prognoseTragfaehig, rfl, by rw [h]; exact Wertung.offen_verfeinert _, Wertung.verfeinert_refl _⟩,
    by show Wertung.ja ≠ Wertung.offen; decide, by show Wertung.nein ≠ Wertung.offen; decide,
    by show ¬ (Wertung.ja = Wertung.offen ∨ Wertung.ja = Wertung.nein); decide⟩

/-- Hilfssatz: Jeder einzelne Grund ist monoton und exakt: Z 1 ist eine Tatsache (nie offen); Z 2 hängt allein an der Erforderlichkeit,
    Z 3 bis 5 allein an der Prognose (aus `Monoton.ofBool_und_fest` und `Exakt.ofBool_und_fest`). -/
theorem grundVorliegtW_monoton_exakt (g : Grund) :
    Grundlagen.WertungSchnittstelle.Monoton (fun f : Versagungsfakten => grundVorliegtW f g) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun f : Versagungsfakten => grundVorliegtW f g) := by
  have hfest : ∀ b : Versagungsfakten → Bool, (∀ f f' : Versagungsfakten,
      Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert f f' → b f' = b f) →
      Grundlagen.WertungSchnittstelle.Monoton (fun f : Versagungsfakten => Wertung.ofBool (b f)) ∧
      Grundlagen.WertungSchnittstelle.Exakt (fun f : Versagungsfakten => Wertung.ofBool (b f)) := by
    intro b hb
    refine ⟨fun f f' h => ?_, fun f ho => ?_⟩
    · show Wertung.Verfeinert (Wertung.ofBool (b f)) (Wertung.ofBool (b f'))
      rw [hb f f' h]; exact Wertung.verfeinert_refl _
    · exfalso; apply ho
      show Wertung.ofBool (b f) ≠ .offen
      cases b f <;> simp [Wertung.ofBool]
  have hinv : ∀ f f' : Versagungsfakten, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert f f' →
      f'.identitaetNachgewiesen = f.identitaetNachgewiesen ∧ f'.mitwirkungVerweigert = f.mitwirkungVerweigert ∧
      f'.freizuegigkeitBeschraenkt = f.freizuegigkeitBeschraenkt ∧ (z3LitA f' || f'.z3Sonstige) = (z3LitA f || f.z3Sonstige) ∧
      f'.z4Sicherheit = f.z4Sicherheit ∧ f'.z5Organisation = f.z5Organisation := by
    rintro f _ ⟨w, v, rfl, _, _⟩; exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
  cases g
  · exact hfest (fun f => !f.identitaetNachgewiesen) (fun f f' h => by rw [(hinv f f' h).1])
  · exact hfest (fun f => f.mitwirkungVerweigert) (fun f f' h => (hinv f f' h).2.1)
  · exact ⟨Grundlagen.WertungSchnittstelle.Monoton.ofBool_und_fest (fun f : Versagungsfakten => f.freizuegigkeitBeschraenkt)
        (fun f f' h => (hinv f f' h).2.2.1) erforderlich_monoton,
      Grundlagen.WertungSchnittstelle.Exakt.ofBool_und_fest (fun f : Versagungsfakten => f.freizuegigkeitBeschraenkt)
        (fun f f' h => (hinv f f' h).2.2.1) erforderlich_exakt⟩
  · exact ⟨Grundlagen.WertungSchnittstelle.Monoton.ofBool_und_fest (fun f : Versagungsfakten => z3LitA f || f.z3Sonstige)
        (fun f f' h => (hinv f f' h).2.2.2.1) prognose_monoton,
      Grundlagen.WertungSchnittstelle.Exakt.ofBool_und_fest (fun f : Versagungsfakten => z3LitA f || f.z3Sonstige)
        (fun f f' h => (hinv f f' h).2.2.2.1) prognose_exakt⟩
  · exact ⟨Grundlagen.WertungSchnittstelle.Monoton.ofBool_und_fest (fun f : Versagungsfakten => f.z4Sicherheit)
        (fun f f' h => (hinv f f' h).2.2.2.2.1) prognose_monoton,
      Grundlagen.WertungSchnittstelle.Exakt.ofBool_und_fest (fun f : Versagungsfakten => f.z4Sicherheit)
        (fun f f' h => (hinv f f' h).2.2.2.2.1) prognose_exakt⟩
  · exact ⟨Grundlagen.WertungSchnittstelle.Monoton.ofBool_und_fest (fun f : Versagungsfakten => f.z5Organisation)
        (fun f f' h => (hinv f f' h).2.2.2.2.2) prognose_monoton,
      Grundlagen.WertungSchnittstelle.Exakt.ofBool_und_fest (fun f : Versagungsfakten => f.z5Organisation)
        (fun f f' h => (hinv f f' h).2.2.2.2.2) prognose_exakt⟩

/-- **Satz (Monotonie der Gründe als Paar):** Entscheidet man die Erforderlichkeit und die Prognose, wächst die Liste der festgestellten
    Gründe, jeder neu festgestellte Grund war offen, und die Liste der offenen Gründe schrumpft. -/
theorem gruendeW_monoton {f f' : Versagungsfakten} (h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert f f')
    (g : Grund) :
    (g ∈ (gruendeW f).1 → g ∈ (gruendeW f').1) ∧
    (g ∈ (gruendeW f').1 → g ∈ (gruendeW f).1 ∨ g ∈ (gruendeW f).2) ∧
    (g ∈ (gruendeW f').2 → g ∈ (gruendeW f).2) :=
  Grundlagen.WertungSchnittstelle.gruendeFestOffen_monoton alleGruende grundVorliegtW
    (fun g => (grundVorliegtW_monoton_exakt g).1) h g

/-- **Satz (Exaktheit der Gründe als Paar):** Ist ein Grund offen, gibt es zwei Verfeinerungen: in der einen steht er fest, in der
    anderen liegt er nicht vor (er steht in keiner der beiden Listen). -/
theorem gruendeW_exakt {f : Versagungsfakten} {g : Grund} (h : g ∈ (gruendeW f).2) :
    ∃ f1 f2 : Versagungsfakten, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert f f1 ∧
      Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert f f2 ∧ g ∈ (gruendeW f1).1 ∧
      g ∉ (gruendeW f2).1 ∧ g ∉ (gruendeW f2).2 :=
  Grundlagen.WertungSchnittstelle.gruendeFestOffen_exakt alleGruende grundVorliegtW
    (fun g => (grundVorliegtW_monoton_exakt g).2) h

/-- **Satz (offen, wenn zwei Verfeinerungen verschieden ausgehen):** Steht ein Grund in einer Verfeinerung fest, in einer anderen nicht,
    ist er offen (die Umkehrung von `gruendeW_exakt`). -/
theorem gruendeW_offen_von_zwei {f f1 f2 : Versagungsfakten} {g : Grund}
    (h1 : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert f f1)
    (h2 : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert f f2)
    (hf1 : g ∈ (gruendeW f1).1) (hf2 : g ∉ (gruendeW f2).1) : g ∈ (gruendeW f).2 :=
  Grundlagen.WertungSchnittstelle.gruendeFestOffen_offen_von_zwei alleGruende grundVorliegtW
    (fun g => (grundVorliegtW_monoton_exakt g).1) h1 h2 hf1 hf2

/-- **Beispiel (die Gründe als Paar, jeder Ausgang):** Ohne Tatsachen (Voreinstellung): keine Gründe, `versagungsgrundW` ist `nein`.
    Bei beschränkter Freizügigkeit und offener Erforderlichkeit ist Z 2 offen (`offen`); mit `ja` steht Z 2 fest, mit `nein` fehlt er.
    Mit einer Tatsache für Z 3 und offener Prognose ist Z 3 offen, mit `ja` steht er fest, mit `nein` fehlt er. Ein feststehender Grund
    (Z 1) schlägt die offenen Gründe: `versagungsgrundW` ist `ja`, die zweite Liste bleibt gefüllt (`gruendeOhneZ2` allein zeigte nur
    Z 1 und ließe Z 2 und Z 3 aus). -/
theorem gruendeW_beispiele :
    gruendeW {} = ([], []) ∧
    gruendeW { freizuegigkeitBeschraenkt := true } = ([], [.z2Freizuegigkeit]) ∧
    versagungsgrundW { freizuegigkeitBeschraenkt := true } = .offen ∧
    gruendeW { freizuegigkeitBeschraenkt := true, versagungErforderlich := .ja } = ([.z2Freizuegigkeit], []) ∧
    gruendeW { freizuegigkeitBeschraenkt := true, versagungErforderlich := .nein } = ([], []) ∧
    gruendeW { z3Sonstige := true } = ([], [.z3]) ∧
    gruendeW { z3Sonstige := true, prognoseTragfaehig := .ja } = ([.z3], []) ∧
    gruendeW { z3Sonstige := true, prognoseTragfaehig := .nein } = ([], []) ∧
    gruendeW { z3Sonstige := true, z4Sicherheit := true, z5Organisation := true } = ([], [.z3, .z4, .z5]) ∧
    gruendeW { identitaetNachgewiesen := false, freizuegigkeitBeschraenkt := true, z3Sonstige := true } =
      ([.z1Identitaet], [.z2Freizuegigkeit, .z3]) ∧
    versagungsgrundW { identitaetNachgewiesen := false, freizuegigkeitBeschraenkt := true, z3Sonstige := true } = .ja ∧
    gruendeW { identitaetNachgewiesen := false, mitwirkungVerweigert := true, freizuegigkeitBeschraenkt := true,
               versagungErforderlich := .ja, z4Sicherheit := true, prognoseTragfaehig := .ja } =
      ([.z1Identitaet, .z1Mitwirkung, .z2Freizuegigkeit, .z4], []) := by
  decide

end AustrianLawLean.PassG.Versagung
