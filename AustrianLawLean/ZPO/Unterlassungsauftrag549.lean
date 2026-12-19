import AustrianLawLean.ZPO.Wechselmandat555

/-!
# Unterlassungsauftrag bei Persönlichkeitsverletzungen im Kommunikationsnetz (§ 549 ZPO)

Das Modul erfasst das Mandatsverfahren auf Erlassung eines Unterlassungsauftrags wegen erheblicher Verletzungen von Persönlichkeitsrechten im elektronischen Kommunikationsnetz: die Voraussetzungen der Erlassung ohne mündliche Verhandlung (Abs 1), den Inhalt des Auftrags (Abs 2), Zustellung, Einwendungen und Notfrist von 14 Tagen (Abs 3) und die vorläufige Vollstreckbarkeit (Abs 4). Die nach Abs 3 Satz 5 sinngemäß geltenden §§ 556 Abs 5, 557 Abs 2 bis 6 und 558 stehen im Modul `Wechselmandat555` und werden hier auf den Unterlassungsauftrag angewendet (der Abschnitt ‚Sinngemäß geltende Bestimmungen‘). Bausteine: `folgeWenn` (`Revisionszulaessigkeit502`), `tagesfristEnde` (`Bevollmaechtigte34`) und `Fristkalender` (`Grundlagen.Fristende`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 549 (`NOR40229297`).

Zitate:
* **§ 549 ZPO:**
  * § 549 Abs 1 Satz 1: „In Rechtstreitigkeiten über Klagen, in denen ausschließlich Ansprüche auf Unterlassung wegen einer erheblichen, eine natürliche Person in ihrer Menschenwürde beeinträchtigenden Verletzung von Persönlichkeitsrechten in einem elektronischen Kommunikationsnetz geltend gemacht werden, hat das Gericht auf Antrag der klagenden Partei ohne vorhergehende mündliche Verhandlung und ohne Vernehmung der beklagten Partei einen Unterlassungsauftrag zu erlassen, wenn sich der behauptete Anspruch aus den Angaben in der Klage schlüssig ableiten lässt.“
  * § 549 Abs 1 Satz 2: „Der Klage ist ein Nachweis aus dem elektronischen Kommunikationsnetz anzuschließen, der die rechtsverletzenden Inhalte darstellt oder ersichtlich macht.“
  * § 549 Abs 2 Satz 1: „Der Unterlassungsauftrag hat den Ausspruch auf Unterlassung der geltend gemachten Verletzung und die Aufschrift … Unterlassungsauftrag … zu enthalten sowie auszusprechen, dass die beklagte Partei, wenn sie den geltend gemachten Anspruch bestreitet, gegen den Auftrag binnen vierzehn Tagen Einwendungen zu erheben hat.“
  * § 549 Abs 2 Satz 2: „Es ist darüber zu belehren, dass der Unterlassungsauftrag nur durch die Erhebung von Einwendungen bekämpft werden kann und dass im Fall der Erhebung von Einwendungen das ordentliche Verfahren über die Klage stattfinden wird.“
  * § 549 Abs 3 Satz 1: „Der Unterlassungsauftrag ist der beklagten Partei mit der Klage zuzustellen.“
  * § 549 Abs 3 Satz 2: „Gegen den Unterlassungsauftrag können binnen einer Notfrist von vierzehn Tagen ab Zustellung nur Einwendungen erhoben werden.“
  * § 549 Abs 3 Satz 3: „Es genügt, wenn aus dem Schriftstück die Absicht, Einwendungen zu erheben, hervorgeht.“
  * § 549 Abs 3 Satz 4: „Die im Unterlassungsauftrag enthaltene Kostenentscheidung kann mit Rekurs angefochten werden.“
  * § 549 Abs 3 Satz 5: „Die §§ 556 Abs. 5, 557 Abs. 2 bis 6 und 558 gelten sinngemäß.“
  * § 549 Abs 4 Satz 1: „Das Gericht kann dem Unterlassungsauftrag auf Antrag der klagenden Partei vorläufige Vollstreckbarkeit zuerkennen, wenn die Fortwirkung der behaupteten rechtsverletzenden Handlung für die klagende Partei unzumutbar oder mit erheblichen Nachteilen verbunden oder mit tragenden Grundwertungen der österreichischen Rechtsordnung nicht vereinbar ist.“
  * § 549 Abs 4 Satz 2: „Die vorläufige Vollstreckbarkeit tritt ein, sobald der Beschluss über ihre Zuerkennung zugestellt wurde und wirkt bis zur rechtskräftigen Beendigung des Verfahrens.“
  * § 549 Abs 4 Satz 3: „Gegen diese Entscheidung ist ein Rechtsmittel nicht zulässig.“
  * § 549 Abs 5: „Die Bundesministerin für Justiz wird ermächtigt, für die Klage und den Antrag auf Erlassung eines Unterlassungsauftrags ein Formblatt aufzulegen und im Internet auf der Website der Justiz abrufbar zu halten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 549 (4 Treffer). Je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (die gelesenen sind nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 549, OGH **RS0143740** (`ECLI:AT:OGH0002:2026:RS0143740`, 6Ob61/26b; 6Ob52/26d; 6Ob130/26z; 2026-09-29): »Für das mit Klage samt Antrag auf Erlassung eines Unterlassungsauftrags gestellte Klagebegehren nach § 549 ZPO gilt der in § 59a JN normierte Streitwert von 5.000 EUR auch für das weitere Verfahren. Bewertungen sind unbeachtlich. Bewertungsfragen können sich allenfalls hinsichtlich im ordentlichen Verfahren erfolgter Ausdehnungen oder Eventualbegehren stellen.« Einordnung: Für das Klagebegehren nach § 549 gilt der Streitwert von 5.000 EUR nach § 59a JN auch für das weitere Verfahren, Bewertungen sind unbeachtlich (Entscheidungen 2026); modelliert in `bewertungBeachtlich549`.
* § 549, OGH **RS0134489** (`ECLI:AT:OGH0002:2023:RS0134489`, 6Ob166/22p; 6Ob26/26f; 6Ob61/26b; 2026-05-26): »Werden gegen den Unterlassungsauftrag nach § 549 ZPO Einwendungen erhoben, so ist gemäß § 549 Abs 5 iVm § 557 Abs 3 ZPO das ordentliche Verfahren durchzuführen und über den Anspruch mit Urteil zu entscheiden. Kommt das Gericht zum Ergebnis, dass zwar die Voraussetzungen für die Erlassung des Unterlassungsauftrags gefehlt haben, wohl aber der Anspruch berechtigt ist, dann ist der Beklagte zur Unterlassung zu verurteilen. In einem solchen Fall ist auch der Unterlassungsauftrag aufrecht zu erhalten. Für die Sachentscheidung im ordentlichen Verfahren ist daher nicht mehr relevant, ob eine erhebliche, eine natürliche Person in ihrer Menschenwürde beeinträchtigende Verletzung von Persönlichkeitsrechten iSd § 549 Abs 1 ZPO vorliegt. Die Klage ist betreffend die materielle Anspruchsberechtigung vielmehr als „gewöhnliche“ Unterlassungsklage zu behandeln.« Einordnung: Werden Einwendungen erhoben, ist das ordentliche Verfahren durchzuführen und mit Urteil zu entscheiden; ist der Anspruch berechtigt, wird zur Unterlassung verurteilt und der Auftrag aufrechterhalten, auch wenn die Voraussetzungen seiner Erlassung fehlten (Entscheidungen von 2022 bis 2026); modelliert in `auftragBleibtAufrecht549`. Der Rechtssatz nennt § 549 Abs 5 in Verbindung mit § 557 Abs 3; der Verweis auf § 557 steht im geltenden Text in Abs 3 Satz 5, Abs 5 ist die Formblatt-Ermächtigung.
* § 549, OGH **RS0142776** (`ECLI:AT:OGH0002:2025:RS0142776`, 6Ob188/25b; 6Ob189/25z; 6Ob209/25s; 2025-12-18): »Die Versagung der vorläufigen Vollstreckbarkeit nach § 549 Abs 4 ZPO ist mit Rekurs anfechtbar.« Einordnung: Die Versagung der vorläufigen Vollstreckbarkeit nach § 549 Abs 4 ist mit Rekurs anfechtbar (Entscheidungen 2025); modelliert in `rechtsmittelGegenVollstreckbarkeitsentscheidung549` mit den Lesarten `Lesart549.wortlaut` und `Lesart549.rechtsprechung`, siehe Spannungen.
* § 549, OGH **RS0142774** (`ECLI:AT:OGH0002:2025:RS0142774`, 6Ob188/25b; 6Ob189/25z; 2025-11-26): »Im Mandatsverfahren nach § 549 ZPO hat das Gericht einerseits die allgemeinen Prozessvoraussetzungen einer (Unterlassungs-)Klage sowie andererseits die besonderen Voraussetzungen zur Erlassung eines Unterlassungsauftrags nach § 549 Abs 1 ZPO zu prüfen. Mangelt es an allgemeinen Prozessvoraussetzungen, so hat das Gericht die Klage samt dem Antrag auf Erlassung eines Unterlassungsauftrags – allenfalls nach Durchführung eines Verbesserungsversuchs – zurückzuweisen. In diesem Fall ist die Kognitionsbefugnis des Rekursgerichts auf die Nachprüfung des Zurückweisungsgrundes beschränkt. Liegen die allgemeinen Prozessvoraussetzungen vor, fehlen aber besondere Zulässigkeitsvoraussetzungen des § 549 Abs 1 ZPO, so ist der Antrag auf Erlassung eines Unterlassungsauftrags mit Beschluss abzuweisen und die Klage im ordentlichen Verfahren weiter zu behandeln. Gibt das Rekursgericht dem Rekurs gegen die Abweisung des Unterlassungsauftrags statt, kann es diesen selbst erlassen.« Einordnung: Im Mandatsverfahren sind die allgemeinen Prozessvoraussetzungen der Klage und die besonderen Voraussetzungen des Abs 1 zu prüfen; fehlen allgemeine Voraussetzungen, wird die Klage samt Antrag zurückgewiesen (Entscheidungen 2025); modelliert in `folgeBeiMangel549`.

## Spannungen

### Rechtsmittel gegen die Entscheidung über die vorläufige Vollstreckbarkeit
**Art:** Einschränkung

**Wortlaut:** § 549 Abs 4 Satz 3 ZPO: „Gegen diese Entscheidung ist ein Rechtsmittel nicht zulässig.“ (`NOR40229297`).

**Rechtsprechung:** OGH RS0142776, Entscheidungen von 2025: »Die Versagung der vorläufigen Vollstreckbarkeit nach § 549 Abs 4 ZPO ist mit Rekurs anfechtbar.«

**Modell:** Der Wortlaut schließt jedes Rechtsmittel gegen „diese Entscheidung“ aus; die Rechtsprechung lässt gegen die Versagung der vorläufigen Vollstreckbarkeit den Rekurs zu, gegen die Zuerkennung bleibt der Ausschluss bestehen. `rechtsmittelGegenVollstreckbarkeitsentscheidung549` rechnet beide Lesarten (`Lesart549.wortlaut`, `Lesart549.rechtsprechung`); der Satz `rechtsmittel549_lesarten` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Erheblich‘ und ‚Menschenwürde‘ (§ 549 Abs 1 Satz 1):** Ob eine Verletzung erheblich ist und die Menschenwürde beeinträchtigt, entscheidet das Gericht; das Modell nimmt es als Eingabe (`erheblicheVerletzungInKommunikationsnetz`).
* **‚Unzumutbar‘ und ‚erhebliche Nachteile‘ (§ 549 Abs 4 Satz 1):** Der Text gibt keinen Maßstab; das Modell nimmt die drei Alternativen als Wertungen.


## Befunde

Das Modul `Unterlassungsauftrag549` bildet § 549 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Erlassung (`erlassung549_beispiele`, `mangel549_beispiele`):** Der Unterlassungsauftrag ist nur bei vier erfüllten Voraussetzungen zu erlassen; fehlt eine, bleibt die Erlassung ‚nicht geregelt‘; die Folge eines Mangels hängt davon ab, ob allgemeine oder besondere Voraussetzungen fehlen. Der Nachweis nach Abs 1 Satz 2 ist eine Pflicht ohne genannte Rechtsfolge: Fehlt er, ist das Ergebnis ‚nicht geregelt‘ (nicht ausgeschlossen), und die Erlassung steht mit Nachweis nicht auf `besteht` (`nachweis549_beispiele`).
* **Inhalt (`auftragsinhalt549_beispiele`):** Der Auftrag muss Unterlassungsausspruch, Aufschrift, Androhung und Belehrung enthalten; fehlt ein Teil, ist die Vollständigkeit ‚nicht geregelt‘.
* **Einwendungen (`einwendungen549_beispiele`, `einwendungsfrist549_beispiele`):** Die Notfrist von 14 Tagen läuft nach `tagesfristEnde`; die Absicht, Einwendungen zu erheben, genügt; bei berechtigtem Anspruch bleibt der Auftrag aufrecht.
* **Sinngemäß geltende Bestimmungen (`verweisung549_beispiele`, `verweisung549_wie_wechselmandat`):** Verspätete Einwendungen werden zurückgewiesen, rechtzeitige führen zu einer vorbereitenden Tagsatzung, die Klage ist ohne Zustimmung nur bis zur Einwendung zurücknehmbar, das Versäumungsurteil folgt aus vier Voraussetzungen, und das Urteil spricht über Aufrechterhaltung oder Aufhebung des Auftrags (Abs 3 Satz 5).
* **Vorläufige Vollstreckbarkeit (`vollstreckbarkeit549_beispiele`, `rechtsmittel549_lesarten`):** Sie tritt erst mit der Zustellung ein und endet mit der rechtskräftigen Beendigung; die Lesarten zum Rechtsmittel unterscheiden sich bei der Versagung.


**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). „Wenn“ (Abs 1 und Abs 4) ist hinreichend formuliert; „sobald“ (Abs 4 Satz 2) ist notwendige Bedingung der Wirkung.
* Die Voraussetzungen sind Wertungen ohne Voreinstellung; die Notfrist (Abs 3 Satz 2) rechnet über `Fristkalender` und `tagesfristEnde`.
* Die Rechtssätze RS0142774, RS0142776, RS0134489 und RS0143740 stützen sich auf Entscheidungen von 2022 bis 2026; sie sind ohne Geltungsangabe modelliert.


## Mutationstest

`tools/mutiere.py` (ohne Musterlagen und Beispiele, `-j 2`, mit `timeout`, Verzeichnis `~/scratch/mut/z15/`) und Handmutanten (je Definition ohne gültigen Werkzeug-Mutanten; `.ausgeschlossen`, `.nichtGeregelt`, `.besteht` zyklisch vertauscht, `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` gegeneinander getauscht, Zahlen und Vergleiche verschoben, Wahrheitswerte vertauscht): 45 Mutanten, 41 gültig, 37 getötet, 4 überlebt, 4 ungültig. Alle 4 Überlebenden sind gleichwertig: Operandentausch in der kommutativen `Wertung.und` und `Wertung.oder` (`unterlassungsauftragZuErlassen549`, `auftragsinhaltVollstaendig549`, `vorlaeufigeVollstreckbarkeit549`) und in den Summanden von `tagesfristEnde` (`einwendungsfristEnde549`).

**Nachlauf nach dem Review (19. Dezember 2026, Befunde 3 und 4, `tools/mutiere.py` mit allen neuen Definitionen, Verzeichnis `~/scratch/mut/z15-fix/`):** 30 Mutanten, 25 gültig, 23 getötet, 2 überlebt, 5 ungültig. Beide Überlebenden vertauschen die Operanden der kommutativen `Wertung.und` (`voraussetzungenErfuellt549`, `unterlassungsauftragMitNachweis549`) und sind gleichwertig. Vier neue Definitionen haben keinen gültigen Werkzeug-Mutanten (`unterlassungsauftragZuErlassen549`, `nachweisAngeschlossen549`, `vorbereitendeTagsatzung549`, `ausspruchUeberUnterlassungsauftrag549`): 12 Handmutanten (`folgeWenn` gegen `ausschlussWenn` und `notwendigeBedingung` getauscht, Ergebnisse vertauscht, Vergleiche verschoben), alle getötet.

Definitionen ohne gültigen Werkzeug-Mutanten (`nachweisAngeschlossen549`, `rechtsbehelfGegenAuftrag549`): 5 Handmutanten, alle gültig und getötet. Alle 7 Sätze brechen Mutanten.

## Nicht modelliert

Nicht abgebildet ist die Streitwertgrenze des § 59a JN außer in `bewertungBeachtlich549`. Die sinngemäße Geltung der §§ 556 Abs 5, 557 Abs 2 bis 6 und 558 (Abs 3 Satz 5) ist abgebildet; die Anwendung auf den Unterlassungsauftrag ändert nur den Auftrag (Unterlassungsauftrag statt Zahlungsauftrag), nicht den Inhalt der Regeln, und lässt das Grundgeschäft des § 558 weg (kein Wechsel).
* @nicht-modelliert p549/abs5: Ermächtigung der Bundesministerin für Justiz, ein Formblatt aufzulegen und im Internet abrufbar zu halten; Verwaltungsermächtigung ohne Folge im Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 549 ZPO, OGH RS0143740, RS0134489, RS0142776, RS0142774 | `mangel549_beispiele`, `erlassung549_beispiele`, `nachweis549_beispiele`, `auftragsinhalt549_beispiele`, `einwendungen549_beispiele`, `einwendungsfrist549_beispiele`, `verweisung549_beispiele`, `verweisung549_wie_wechselmandat`, `vollstreckbarkeit549_beispiele`, `rechtsmittel549_lesarten`

namespace AustrianLawLean.ZPO.Unterlassungsauftrag549

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung folgeWenn)
open AustrianLawLean.ZPO.Wechselmandat555 (Folge556 Spruch558 folgeBeiNichtErlassung556 einwendungenWirksam557 zurueckweisungVerspaeteterEinwendungen557 vorbereitendeTagsatzung557 zuruecknahmeOhneZustimmung557 zuruecknahmeDerEinwendungen557 versaeumungsurteil557 ausspruchUeberZahlungsauftrag558)

/-! ## Der Unterlassungsauftrag (§ 549) -/

/-- Die Voraussetzungen, unter denen das Gericht den Unterlassungsauftrag zu erlassen hat (§ 549 Abs 1 Satz 1), je als Wertung ohne Voreinstellung. -/
structure Erlassung549 where
  /-- Es werden ausschließlich Ansprüche auf Unterlassung geltend gemacht. -/
  ausschliesslichUnterlassung : Wertung
  /-- Der Anspruch beruht auf einer erheblichen, eine natürliche Person in ihrer Menschenwürde beeinträchtigenden Verletzung von Persönlichkeitsrechten in einem elektronischen Kommunikationsnetz. -/
  erheblicheVerletzungInKommunikationsnetz : Wertung
  /-- Die klagende Partei hat den Antrag gestellt. -/
  antragGestellt : Wertung
  /-- Der behauptete Anspruch lässt sich aus den Angaben in der Klage schlüssig ableiten. -/
  anspruchSchluessigAusKlage : Wertung

/-- Die vier Voraussetzungen des § 549 Abs 1 Satz 1 zusammen als eine Wertung: `ja`, wenn alle `ja` sind, `nein`, wenn eine `nein` ist, sonst `offen`.
    * Keine eigene Stelle: Teil von § 549 Abs 1 Satz 1. -/
def voraussetzungenErfuellt549 (e : Erlassung549) : Wertung :=
  Wertung.und e.ausschliesslichUnterlassung
    (Wertung.und e.erheblicheVerletzungInKommunikationsnetz (Wertung.und e.antragGestellt e.anspruchSchluessigAusKlage))

/-- **§ 549 Abs 1 Satz 1:** Das Gericht hat auf Antrag der klagenden Partei ohne vorhergehende mündliche Verhandlung und ohne Vernehmung der beklagten Partei einen Unterlassungsauftrag zu erlassen, wenn die Voraussetzungen vorliegen: `besteht` (der Auftrag ist zu erlassen), wenn alle vier Voraussetzungen `ja` sind; ‚nicht geregelt‘, wenn eine fehlt (der Text sagt dann nichts über die Erlassung); `offen`, wenn eine offen ist und keine fehlt.
    * @key p549/abs1/satz1 -/
def unterlassungsauftragZuErlassen549 (e : Erlassung549) : Ausgang :=
  folgeWenn (voraussetzungenErfuellt549 e)

/-- Die Folge, wenn der Antrag auf Erlassung eines Unterlassungsauftrags nicht zum Auftrag führt (OGH RS0142774): Fehlen allgemeine Prozessvoraussetzungen, ist die Klage samt Antrag (allenfalls nach einem Verbesserungsversuch) zurückzuweisen; liegen sie vor, fehlen aber besondere Voraussetzungen des Abs 1, ist der Antrag mit Beschluss abzuweisen und die Klage im ordentlichen Verfahren weiter zu behandeln. -/
inductive Folge549 where
  | klageSamtAntragZurueckweisen
  | antragAbweisenUndOrdentlichesVerfahren
  deriving DecidableEq, Repr

/-- Die Folge eines Mangels im Mandatsverfahren nach § 549 (OGH RS0142774, Entscheidungen von 2025): `klageSamtAntragZurueckweisen`, wenn eine allgemeine Prozessvoraussetzung fehlt (`nein`); `antragAbweisenUndOrdentlichesVerfahren`, wenn die allgemeinen Prozessvoraussetzungen vorliegen und eine besondere Voraussetzung des Abs 1 fehlt; `none`, wenn nichts fehlt oder eine Wertung offen ist und nichts feststeht.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 549 Abs 1. -/
def folgeBeiMangel549 (allgemeineProzessvoraussetzungenVorhanden besondereVoraussetzungenVorhanden : Wertung) : Option Folge549 :=
  match allgemeineProzessvoraussetzungenVorhanden with
  | .nein => some .klageSamtAntragZurueckweisen
  | .offen => none
  | .ja =>
      (match besondereVoraussetzungenVorhanden with
        | .nein => some .antragAbweisenUndOrdentlichesVerfahren
        | _ => none)

/-- **§ 549 Abs 1 Satz 1, Verfahren vor der Erlassung:** Der Auftrag ergeht ohne vorhergehende mündliche Verhandlung und ohne Vernehmung der beklagten Partei: `ausgeschlossen` sind beide vor der Erlassung; ‚nicht geregelt‘ für die Zeit danach.
    * @key p549/abs1/satz1 -/
def verhandlungUndVernehmungVorErlassung549 (vorDerErlassung : Bool) : Ausgang :=
  if vorDerErlassung then .ausgeschlossen else .nichtGeregelt

/-- **§ 549 Abs 1 Satz 2:** Der Klage ist ein Nachweis aus dem elektronischen Kommunikationsnetz anzuschließen, der die rechtsverletzenden Inhalte darstellt oder ersichtlich macht: `besteht` (Pflicht erfüllt), wenn der Nachweis angeschlossen ist; ‚nicht geregelt‘, wenn er fehlt, denn ‚ist anzuschließen‘ nennt eine Pflicht und keine Rechtsfolge ihres Fehlens (kein ‚nur wenn‘, keine Bedingung der Erlassung im Wortlaut des Satzes; der Mangel ist nach den allgemeinen Vorschriften zu behandeln, etwa der Verbesserung nach § 84, was hier nicht gerechnet wird); `offen` bei `offen`. Wie sich das Fehlen auf die Erlassung auswirkt, zeigt `unterlassungsauftragMitNachweis549`.
    * @key p549/abs1/satz2 -/
def nachweisAngeschlossen549 (nachweisAngeschlossen : Wertung) : Ausgang :=
  folgeWenn nachweisAngeschlossen

/-- **§ 549 Abs 1 Satz 1 und 2 zusammen:** Der Unterlassungsauftrag ist zu erlassen (`besteht`), wenn die vier Voraussetzungen des Satzes 1 vorliegen und der Nachweis nach Satz 2 angeschlossen ist. Fehlt der Nachweis, ist die Erlassung nicht `besteht`, sondern ‚nicht geregelt‘: Der Text ordnet dem Fehlen des Nachweises keine Rechtsfolge zu (er nennt es weder als Ausschluss noch als Bedingung der Erlassung), so dass offen bleibt, ob das Gericht verbessern lässt oder den Antrag abweist (vgl. OGH RS0142774, `folgeBeiMangel549`); `offen`, wenn eine Voraussetzung offen ist und keine fehlt. Das ist eine Lesart (der Nachweis gehört zur Prüfung der Erlassung), die Antwort darauf bleibt aber ‚nicht geregelt‘, nie ‚ausgeschlossen‘ (Satz `nachweis549_beispiele`).
    * @key p549/abs1/satz1
    * @key p549/abs1/satz2 -/
def unterlassungsauftragMitNachweis549 (e : Erlassung549) (nachweisAngeschlossen : Wertung) : Ausgang :=
  folgeWenn (Wertung.und (voraussetzungenErfuellt549 e) nachweisAngeschlossen)

/-- Der Inhalt des Unterlassungsauftrags (§ 549 Abs 2), je Merkmal als Wertung ohne Voreinstellung. -/
structure Auftragsinhalt549 where
  /-- Ausspruch auf Unterlassung der geltend gemachten Verletzung. -/
  unterlassungsausspruch : Wertung
  /-- Die Aufschrift „Unterlassungsauftrag“. -/
  aufschrift : Wertung
  /-- Ausspruch, dass die beklagte Partei, wenn sie den Anspruch bestreitet, binnen vierzehn Tagen Einwendungen zu erheben hat. -/
  ausspruchEinwendungenBinnen14Tagen : Wertung
  /-- Belehrung, dass der Auftrag nur durch Einwendungen bekämpft werden kann. -/
  belehrungNurEinwendungen : Wertung
  /-- Belehrung, dass im Fall von Einwendungen das ordentliche Verfahren stattfindet. -/
  belehrungOrdentlichesVerfahren : Wertung

/-- **§ 549 Abs 2 Satz 1 und 2:** Der Unterlassungsauftrag hat den Ausspruch auf Unterlassung, die Aufschrift „Unterlassungsauftrag“ und den Ausspruch über die Einwendungen binnen vierzehn Tagen zu enthalten, und es ist darüber zu belehren, dass der Auftrag nur durch Einwendungen bekämpft werden kann und dass im Fall von Einwendungen das ordentliche Verfahren stattfinden wird: `ausgeschlossen` (der Inhalt ist unvollständig), wenn ein Merkmal fehlt; bei Vollständigkeit ‚nicht geregelt‘ (daraus allein folgt keine Rechtsfolge); `offen`, wenn eines offen ist und keines fehlt. Die Folge eines unvollständigen Inhalts nennt der Text nicht.
    * @key p549/abs2/satz1
    * @key p549/abs2/satz2 -/
def auftragsinhaltVollstaendig549 (i : Auftragsinhalt549) : Ausgang :=
  notwendigeBedingung
    (Wertung.und i.unterlassungsausspruch
      (Wertung.und i.aufschrift
        (Wertung.und i.ausspruchEinwendungenBinnen14Tagen
          (Wertung.und i.belehrungNurEinwendungen i.belehrungOrdentlichesVerfahren))))

/-- Ein Beispiel für die Sätze (keine Voreinstellung der Eingabe): alle Merkmale des Auftragsinhalts vorhanden. -/
def auftragsinhaltMuster : Auftragsinhalt549 :=
  { unterlassungsausspruch := .ja, aufschrift := .ja, ausspruchEinwendungenBinnen14Tagen := .ja,
    belehrungNurEinwendungen := .ja, belehrungOrdentlichesVerfahren := .ja }

/-- **§ 549 Abs 3 Satz 1:** Der Unterlassungsauftrag ist der beklagten Partei mit der Klage zuzustellen: `besteht`, wenn er erlassen ist (die Zustellung erfolgt mit der Klage); sonst ‚nicht geregelt‘.
    * @key p549/abs3/satz1 -/
def zustellungMitDerKlage549 (auftragErlassen : Bool) : Ausgang :=
  if auftragErlassen then .besteht else .nichtGeregelt

/-- Der Rechtsbehelf gegen den Unterlassungsauftrag: Einwendungen, das Rechtsmittel gegen die Kostenentscheidung (§ 549 Abs 3 Satz 4) oder ein anderer Rechtsbehelf. -/
inductive Rechtsbehelf549 where
  | einwendungen
  | rekursGegenKostenentscheidung
  | andererRechtsbehelf
  deriving DecidableEq, Repr

/-- **§ 549 Abs 3 Satz 2 und 4:** Gegen den Unterlassungsauftrag können binnen einer Notfrist von vierzehn Tagen ab Zustellung nur Einwendungen erhoben werden; die im Unterlassungsauftrag enthaltene Kostenentscheidung kann mit Rekurs angefochten werden: `besteht` für Einwendungen und für den Rekurs gegen die Kostenentscheidung; `ausgeschlossen` für jeden anderen Rechtsbehelf (‚nur‘ ist notwendige Bedingung).
    * @key p549/abs3/satz2
    * @key p549/abs3/satz4 -/
def rechtsbehelfGegenAuftrag549 : Rechtsbehelf549 → Ausgang
  | .einwendungen => .besteht
  | .rekursGegenKostenentscheidung => .besteht
  | .andererRechtsbehelf => .ausgeschlossen

/-- Das Ende der Notfrist von vierzehn Tagen für die Einwendungen ab Zustellung des Unterlassungsauftrags (`Bevollmaechtigte34.tagesfristEnde`; § 549 Abs 3 Satz 2).
    * @key p549/abs3/satz2 -/
def einwendungsfristEnde549 (k : Fristkalender) (zustellung : Tag) : Tag :=
  tagesfristEnde k zustellung 14

/-- **§ 549 Abs 3 Satz 3:** Es genügt, wenn aus dem Schriftstück die Absicht, Einwendungen zu erheben, hervorgeht: `besteht` (die Einwendungen sind erhoben), wenn die Absicht aus dem Schriftstück hervorgeht; sonst ‚nicht geregelt‘.
    * @key p549/abs3/satz3 -/
def einwendungenErhoben549 (absichtAusSchriftstueckErkennbar : Bool) : Ausgang :=
  if absichtAusSchriftstueckErkennbar then .besteht else .nichtGeregelt

/-- Werden Einwendungen erhoben, ist das ordentliche Verfahren durchzuführen und über den Anspruch mit Urteil zu entscheiden; gilt der Anspruch als berechtigt, ist zur Unterlassung zu verurteilen und der Unterlassungsauftrag aufrechtzuerhalten, auch wenn die Voraussetzungen für seine Erlassung gefehlt haben (OGH RS0134489; die Klage ist dann als ‚gewöhnliche‘ Unterlassungsklage zu behandeln): `besteht` bei erhobenen Einwendungen und berechtigtem Anspruch (`ja`); ‚nicht geregelt‘ bei `nein` oder ohne Einwendungen; `offen` bei `offen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 549 Abs 3 und 5. -/
def auftragBleibtAufrecht549 (einwendungenErhoben : Bool) (anspruchBerechtigt : Wertung) : Ausgang :=
  if einwendungenErhoben then folgeWenn anspruchBerechtigt else .nichtGeregelt

/-! ## Sinngemäß geltende Bestimmungen (Verweisung, § 549 Abs 3 Satz 5) -/

/-- **§ 549 Abs 3 Satz 5 (§ 556 Abs 5 sinngemäß):** Kann dem Antrag auf Erlassung eines Unterlassungsauftrags nicht stattgegeben werden, ist, falls sich die Klage zur Bestimmung der Tagsatzung zur mündlichen Verhandlung vor diesem Gericht eignet, nach Vorschrift des Gesetzes vorzugehen, sonst die Klage zurückzuweisen: dieselbe Rechnung wie `folgeBeiNichtErlassung556` (der Unterlassungsauftrag tritt an die Stelle des Zahlungsauftrags). Zur Rechtsprechung zur Folge eines Mangels siehe `folgeBeiMangel549` (RS0142774).
    * @key p549/abs3/satz5 -/
def folgeBeiNichtErlassung549 (antragKannNichtStattgegebenWerden : Bool) (klageEignetSichFuerTagsatzung : Wertung) : Option Folge556 :=
  folgeBeiNichtErlassung556 antragKannNichtStattgegebenWerden klageEignetSichFuerTagsatzung

/-- Ob Einwendungen binnen der Notfrist von vierzehn Tagen (`einwendungsfristEnde549`) erhoben werden: `besteht` ab der Zustellung bis einschließlich zum Fristende, `ausgeschlossen` nach dem Fristende (‚nur … binnen‘ nennt eine notwendige Bedingung), vor der Zustellung ‚nicht geregelt‘.
    * @key p549/abs3/satz2 -/
def einwendungenRechtzeitig549 (k : Fristkalender) (zustellung einbringung : Tag) : Ausgang :=
  if einbringung < zustellung then .nichtGeregelt
  else if einbringung ≤ einwendungsfristEnde549 k zustellung then .besteht
  else .ausgeschlossen

/-- **§ 549 Abs 3 Satz 5 (§ 557 Abs 2 Satz 1 sinngemäß):** Die Einwendungen gegen den Unterlassungsauftrag sind innerhalb der Frist bei dem Gericht anzubringen, das den Auftrag erlassen hat: dieselbe Rechnung wie `einwendungenWirksam557` mit der Frist des Unterlassungsauftrags (`einwendungenRechtzeitig549`).
    * @key p549/abs3/satz5 -/
def einwendungenWirksam549 (k : Fristkalender) (zustellung einbringung : Tag) (beimErlassendenGericht : Bool) : Ausgang :=
  einwendungenWirksam557 (einwendungenRechtzeitig549 k zustellung einbringung) beimErlassendenGericht

/-- **§ 549 Abs 3 Satz 5 (§ 557 Abs 2 Satz 2 sinngemäß):** Verspätet angebrachte Einwendungen sind ohne Verhandlung zurückzuweisen: `besteht` (Zurückweisung geboten), wenn die Einwendungen nach dem Ende der Notfrist (`einwendungsfristEnde549`) angebracht werden, sonst ‚nicht geregelt‘ (dieselbe Rechnung wie `zurueckweisungVerspaeteterEinwendungen557` mit `ja` bzw. `nein`).
    * @key p549/abs3/satz5 -/
def zurueckweisungVerspaeteterEinwendungen549 (k : Fristkalender) (zustellung einbringung : Tag) : Ausgang :=
  zurueckweisungVerspaeteterEinwendungen557 (if einwendungsfristEnde549 k zustellung < einbringung then .ja else .nein)

/-- **§ 549 Abs 3 Satz 5 (§ 557 Abs 3 sinngemäß):** Über rechtzeitig erhobene Einwendungen ist ohne neuerlichen Antrag der klagenden Partei auf tunlichst kurze Zeit eine vorbereitende Tagsatzung anzuberaumen: dieselbe Rechnung wie `vorbereitendeTagsatzung557`.
    * @key p549/abs3/satz5 -/
def vorbereitendeTagsatzung549 (einwendungenRechtzeitig : Ausgang) : Ausgang :=
  vorbereitendeTagsatzung557 einwendungenRechtzeitig

/-- **§ 549 Abs 3 Satz 5 (§ 557 Abs 4 sinngemäß):** Die Klage kann ohne Zustimmung der beklagten Partei nur bis zur Erhebung der Einwendungen gegen den Unterlassungsauftrag, wenn aber die klagende Partei zugleich auf den Anspruch verzichtet, noch bis zum Schluss der mündlichen Streitverhandlung zurückgenommen werden: dieselbe Rechnung wie `zuruecknahmeOhneZustimmung557`.
    * @key p549/abs3/satz5 -/
def klagsruecknahmeOhneZustimmung549 (zustimmungDerBeklagten einwendungenErhoben verzichtAufAnspruch verhandlungGeschlossen : Bool) : Ausgang :=
  zuruecknahmeOhneZustimmung557 zustimmungDerBeklagten einwendungenErhoben verzichtAufAnspruch verhandlungGeschlossen

/-- **§ 549 Abs 3 Satz 5 (§ 557 Abs 5 sinngemäß):** Auf die Zurücknahme der Einwendungen finden die Vorschriften über die Zurücknahme der Berufung (§ 484) entsprechende Anwendung: dieselbe Rechnung wie `zuruecknahmeDerEinwendungen557`.
    * @key p549/abs3/satz5 -/
def zuruecknahmeDerEinwendungen549 (einwendungenZurueckgenommen : Bool) : Ausgang :=
  zuruecknahmeDerEinwendungen557 einwendungenZurueckgenommen

/-- **§ 549 Abs 3 Satz 5 (§ 557 Abs 6 sinngemäß):** Bleibt eine der Parteien nach rechtzeitig erhobenen Einwendungen von einer Tagsatzung aus, bevor sie sich durch mündliches Vorbringen zur Hauptsache in den Streit eingelassen hat, ist auf Antrag der erschienenen Partei ein Versäumungsurteil nach § 396 zu fällen: dieselbe Rechnung wie `versaeumungsurteil557`.
    * @key p549/abs3/satz5 -/
def versaeumungsurteil549 (einwendungenRechtzeitig parteiAusgeblieben nochNichtEingelassen antragDerErschienenen : Bool) : Ausgang :=
  versaeumungsurteil557 einwendungenRechtzeitig parteiAusgeblieben nochNichtEingelassen antragDerErschienenen

/-- Der Spruch des Urteils über den Unterlassungsauftrag (§ 558 sinngemäß): aufrechterhalten, aufgehoben oder teilweise aufgehoben. Den Spruch ‚aufgehoben, aber aus dem Grundgeschäft verurteilt‘ (`Spruch558.aufgehobenUndAusGrundgeschaeftVerurteilt`, OGH RS0044685 zum Wechsel) gibt es hier nicht: Der Unterlassungsauftrag hat kein Grundgeschäft. -/
inductive Spruch549 where
  | aufrechterhalten
  | aufgehoben
  | teilweiseAufgehoben
  deriving DecidableEq, Repr

/-- Der Spruch nach § 558 für die Sprüche des Unterlassungsauftrags. -/
def Spruch549.alsSpruch558 : Spruch549 → Spruch558
  | .aufrechterhalten => .aufrechterhalten
  | .aufgehoben => .aufgehoben
  | .teilweiseAufgehoben => .teilweiseAufgehoben

/-- **§ 549 Abs 3 Satz 5 (§ 558 sinngemäß):** In dem das Verfahren erledigenden Urteil ist auszusprechen, ob der erlassene Unterlassungsauftrag aufrecht erhalten bleibe oder ob und inwiefern er aufgehoben werde: `besteht` für jeden dieser Aussprüche (dieselbe Rechnung wie `ausspruchUeberZahlungsauftrag558`). Bei berechtigtem Anspruch bleibt der Auftrag aufrecht (`auftragBleibtAufrecht549`, OGH RS0134489).
    * @key p549/abs3/satz5 -/
def ausspruchUeberUnterlassungsauftrag549 (s : Spruch549) : Ausgang :=
  ausspruchUeberZahlungsauftrag558 s.alsSpruch558

/-- Für das mit Klage samt Antrag auf Erlassung eines Unterlassungsauftrags gestellte Klagebegehren gilt der in § 59a JN normierte Streitwert von 5.000 EUR auch für das weitere Verfahren, Bewertungen sind unbeachtlich (OGH RS0143740): `ausgeschlossen` ist die Beachtlichkeit einer Bewertung für das Klagebegehren nach § 549; sonst ‚nicht geregelt‘ (Ausdehnungen oder Eventualbegehren im ordentlichen Verfahren können Bewertungsfragen aufwerfen).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 549 und § 59a JN. -/
def bewertungBeachtlich549 (klagebegehrenNachParagraph549 : Bool) : Ausgang :=
  if klagebegehrenNachParagraph549 then .ausgeschlossen else .nichtGeregelt

/-- Die Voraussetzungen, unter denen das Gericht dem Unterlassungsauftrag vorläufige Vollstreckbarkeit zuerkennen kann (§ 549 Abs 4 Satz 1). -/
structure Vollstreckbarkeit549 where
  /-- Antrag der klagenden Partei. -/
  antragGestellt : Wertung
  /-- Die Fortwirkung der behaupteten Handlung ist für die klagende Partei unzumutbar. -/
  fortwirkungUnzumutbar : Wertung
  /-- Die Fortwirkung ist mit erheblichen Nachteilen verbunden. -/
  fortwirkungMitErheblichenNachteilen : Wertung
  /-- Die Fortwirkung ist mit tragenden Grundwertungen der österreichischen Rechtsordnung nicht vereinbar. -/
  fortwirkungMitGrundwertungenUnvereinbar : Wertung

/-- **§ 549 Abs 4 Satz 1:** Das Gericht kann dem Unterlassungsauftrag auf Antrag der klagenden Partei vorläufige Vollstreckbarkeit zuerkennen, wenn die Fortwirkung der behaupteten Handlung unzumutbar oder mit erheblichen Nachteilen verbunden oder mit tragenden Grundwertungen nicht vereinbar ist: `besteht` (die Befugnis), wenn der Antrag gestellt ist und eine der drei Voraussetzungen vorliegt; ‚nicht geregelt‘, wenn der Antrag oder alle drei fehlen; `offen`, wenn eine Wertung offen ist und nichts feststeht.
    * @key p549/abs4/satz1 -/
def vorlaeufigeVollstreckbarkeit549 (v : Vollstreckbarkeit549) : Ausgang :=
  folgeWenn
    (Wertung.und v.antragGestellt
      (Wertung.oder v.fortwirkungUnzumutbar (Wertung.oder v.fortwirkungMitErheblichenNachteilen v.fortwirkungMitGrundwertungenUnvereinbar)))

/-- **§ 549 Abs 4 Satz 2:** Die vorläufige Vollstreckbarkeit tritt ein, sobald der Beschluss über ihre Zuerkennung zugestellt wurde, und wirkt bis zur rechtskräftigen Beendigung des Verfahrens: `besteht` ab der Zustellung und bis zur rechtskräftigen Beendigung; `ausgeschlossen` vor der Zustellung (‚sobald‘ ist notwendige Bedingung) und nach der rechtskräftigen Beendigung.
    * @key p549/abs4/satz2 -/
def vorlaeufigeVollstreckbarkeitWirkt549 (beschlussZugestellt verfahrenRechtskraeftigBeendet : Bool) : Ausgang :=
  if !beschlussZugestellt || verfahrenRechtskraeftigBeendet then .ausgeschlossen else .besteht

/-- Die Lesart beim Rechtsmittel gegen die Entscheidung über die vorläufige Vollstreckbarkeit: der Wortlaut (kein Rechtsmittel gegen „diese Entscheidung“) oder die Rechtsprechung (die Versagung ist mit Rekurs anfechtbar, OGH RS0142776). -/
inductive Lesart549 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 549 Abs 4 Satz 3:** Gegen diese Entscheidung ist ein Rechtsmittel nicht zulässig: Nach dem Wortlaut `ausgeschlossen` für die Zuerkennung und die Versagung; nach der Rechtsprechung (RS0142776) ist die Versagung der vorläufigen Vollstreckbarkeit mit Rekurs anfechtbar (`besteht`), die Zuerkennung bleibt `ausgeschlossen`.
    * @key p549/abs4/satz3 -/
def rechtsmittelGegenVollstreckbarkeitsentscheidung549 (l : Lesart549) (zuerkennung : Bool) : Ausgang :=
  match l with
  | .wortlaut => .ausgeschlossen
  | .rechtsprechung => if zuerkennung then .ausgeschlossen else .besteht

/-! ## Sätze -/

theorem mangel549_beispiele :
    folgeBeiMangel549 .nein .ja = some .klageSamtAntragZurueckweisen ∧
    folgeBeiMangel549 .nein .nein = some .klageSamtAntragZurueckweisen ∧
    folgeBeiMangel549 .ja .nein = some .antragAbweisenUndOrdentlichesVerfahren ∧
    folgeBeiMangel549 .ja .ja = none ∧ folgeBeiMangel549 .ja .offen = none ∧
    folgeBeiMangel549 .offen .nein = none := by decide

theorem erlassung549_beispiele :
    unterlassungsauftragZuErlassen549 ⟨.ja, .ja, .ja, .ja⟩ = .besteht ∧
    unterlassungsauftragZuErlassen549 ⟨.nein, .ja, .ja, .ja⟩ = .nichtGeregelt ∧
    unterlassungsauftragZuErlassen549 ⟨.ja, .nein, .ja, .ja⟩ = .nichtGeregelt ∧
    unterlassungsauftragZuErlassen549 ⟨.ja, .ja, .nein, .ja⟩ = .nichtGeregelt ∧
    unterlassungsauftragZuErlassen549 ⟨.ja, .ja, .ja, .nein⟩ = .nichtGeregelt ∧
    unterlassungsauftragZuErlassen549 ⟨.ja, .ja, .ja, .offen⟩ = .offen ∧
    unterlassungsauftragZuErlassen549 ⟨.offen, .nein, .ja, .ja⟩ = .nichtGeregelt ∧
    verhandlungUndVernehmungVorErlassung549 true = .ausgeschlossen ∧
    verhandlungUndVernehmungVorErlassung549 false = .nichtGeregelt ∧
    voraussetzungenErfuellt549 ⟨.ja, .ja, .ja, .ja⟩ = .ja ∧ voraussetzungenErfuellt549 ⟨.ja, .nein, .ja, .ja⟩ = .nein := by decide

/-- § 549 Abs 1 Satz 2: Der Nachweis ist eine Pflicht ohne genannte Rechtsfolge. Ohne Nachweis bleibt die Antwort ‚nicht geregelt‘ (nicht ‚ausgeschlossen‘); sind alle vier Voraussetzungen des Satzes 1 `ja`, ergibt `unterlassungsauftragZuErlassen549` allein `besteht`, mit dem Nachweis `besteht`, ohne ihn ‚nicht geregelt‘, bei offenem Nachweis `offen`; fehlt eine Voraussetzung des Satzes 1, schlägt das das offene Merkmal. -/
theorem nachweis549_beispiele :
    nachweisAngeschlossen549 .ja = .besteht ∧ nachweisAngeschlossen549 .nein = .nichtGeregelt ∧
    nachweisAngeschlossen549 .offen = .offen ∧
    unterlassungsauftragZuErlassen549 ⟨.ja, .ja, .ja, .ja⟩ = .besteht ∧
    unterlassungsauftragMitNachweis549 ⟨.ja, .ja, .ja, .ja⟩ .ja = .besteht ∧
    unterlassungsauftragMitNachweis549 ⟨.ja, .ja, .ja, .ja⟩ .nein = .nichtGeregelt ∧
    unterlassungsauftragMitNachweis549 ⟨.ja, .ja, .ja, .ja⟩ .offen = .offen ∧
    unterlassungsauftragMitNachweis549 ⟨.ja, .ja, .ja, .offen⟩ .ja = .offen ∧
    unterlassungsauftragMitNachweis549 ⟨.ja, .nein, .ja, .ja⟩ .ja = .nichtGeregelt ∧
    unterlassungsauftragMitNachweis549 ⟨.ja, .nein, .ja, .ja⟩ .offen = .nichtGeregelt ∧
    unterlassungsauftragMitNachweis549 ⟨.ja, .ja, .ja, .offen⟩ .nein = .nichtGeregelt := by decide

theorem auftragsinhalt549_beispiele :
    auftragsinhaltVollstaendig549 auftragsinhaltMuster = .nichtGeregelt ∧
    auftragsinhaltVollstaendig549 { auftragsinhaltMuster with unterlassungsausspruch := .nein } = .ausgeschlossen ∧
    auftragsinhaltVollstaendig549 { auftragsinhaltMuster with aufschrift := .nein } = .ausgeschlossen ∧
    auftragsinhaltVollstaendig549 { auftragsinhaltMuster with ausspruchEinwendungenBinnen14Tagen := .nein } = .ausgeschlossen ∧
    auftragsinhaltVollstaendig549 { auftragsinhaltMuster with belehrungNurEinwendungen := .nein } = .ausgeschlossen ∧
    auftragsinhaltVollstaendig549 { auftragsinhaltMuster with belehrungOrdentlichesVerfahren := .nein } = .ausgeschlossen ∧
    auftragsinhaltVollstaendig549 { auftragsinhaltMuster with aufschrift := .offen } = .offen ∧
    auftragsinhaltVollstaendig549 { auftragsinhaltMuster with aufschrift := .offen, belehrungOrdentlichesVerfahren := .nein } = .ausgeschlossen := by decide

theorem einwendungen549_beispiele :
    zustellungMitDerKlage549 true = .besteht ∧ zustellungMitDerKlage549 false = .nichtGeregelt ∧
    rechtsbehelfGegenAuftrag549 .einwendungen = .besteht ∧
    rechtsbehelfGegenAuftrag549 .rekursGegenKostenentscheidung = .besteht ∧
    rechtsbehelfGegenAuftrag549 .andererRechtsbehelf = .ausgeschlossen ∧
    einwendungenErhoben549 true = .besteht ∧ einwendungenErhoben549 false = .nichtGeregelt ∧
    auftragBleibtAufrecht549 true .ja = .besteht ∧ auftragBleibtAufrecht549 true .nein = .nichtGeregelt ∧
    auftragBleibtAufrecht549 true .offen = .offen ∧ auftragBleibtAufrecht549 false .ja = .nichtGeregelt ∧
    bewertungBeachtlich549 true = .ausgeschlossen ∧ bewertungBeachtlich549 false = .nichtGeregelt := by decide

/-- Notfrist von 14 Tagen: Zustellung am 27. 11. 2026, Ende am Freitag, 11. 12. 2026; Zustellung am 11. 12. 2026: Ende am Freitag, 25. 12. 2026 (ein Feiertag), also Montag, 28. 12. 2026. -/
theorem einwendungsfrist549_beispiele :
    einwendungsfristEnde549 kalender2026 (tagNr 2026 11 27) = tagNr 2026 12 11 ∧
    einwendungsfristEnde549 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 := by decide

/-- § 549 Abs 3 Satz 5: Zustellung am 27. 11. 2026, Notfrist bis Freitag, 11. 12. 2026. Einwendungen am 11. 12. sind rechtzeitig (wirksam beim erlassenden Gericht, keine Zurückweisung, vorbereitende Tagsatzung), am Montag, 14. 12., verspätet (Zurückweisung, nicht wirksam); bei einem anderen Gericht nie wirksam; vor der Zustellung ‚nicht geregelt‘. Die Folgen der Einwendungen (Klagsrücknahme, Zurücknahme der Einwendungen, Versäumungsurteil, Spruch) rechnen wie im Wechselmandatsverfahren. -/
theorem verweisung549_beispiele :
    einwendungenRechtzeitig549 kalender2026 (tagNr 2026 11 27) (tagNr 2026 12 11) = .besteht ∧
    einwendungenRechtzeitig549 kalender2026 (tagNr 2026 11 27) (tagNr 2026 12 14) = .ausgeschlossen ∧
    einwendungenRechtzeitig549 kalender2026 (tagNr 2026 11 27) (tagNr 2026 11 26) = .nichtGeregelt ∧
    einwendungenRechtzeitig549 kalender2026 (tagNr 2026 11 27) (tagNr 2026 11 27) = .besteht ∧
    Spruch549.aufrechterhalten.alsSpruch558 = .aufrechterhalten ∧ Spruch549.aufgehoben.alsSpruch558 = .aufgehoben ∧
    Spruch549.teilweiseAufgehoben.alsSpruch558 = .teilweiseAufgehoben ∧
    einwendungenWirksam549 kalender2026 (tagNr 2026 11 27) (tagNr 2026 12 11) true = .besteht ∧
    einwendungenWirksam549 kalender2026 (tagNr 2026 11 27) (tagNr 2026 12 11) false = .ausgeschlossen ∧
    einwendungenWirksam549 kalender2026 (tagNr 2026 11 27) (tagNr 2026 12 14) true = .ausgeschlossen ∧
    zurueckweisungVerspaeteterEinwendungen549 kalender2026 (tagNr 2026 11 27) (tagNr 2026 12 14) = .besteht ∧
    zurueckweisungVerspaeteterEinwendungen549 kalender2026 (tagNr 2026 11 27) (tagNr 2026 12 11) = .nichtGeregelt ∧
    zurueckweisungVerspaeteterEinwendungen549 kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 28) = .nichtGeregelt ∧
    zurueckweisungVerspaeteterEinwendungen549 kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 29) = .besteht ∧
    vorbereitendeTagsatzung549 .besteht = .besteht ∧ vorbereitendeTagsatzung549 .offen = .offen ∧
    vorbereitendeTagsatzung549 .ausgeschlossen = .nichtGeregelt ∧
    klagsruecknahmeOhneZustimmung549 false true false false = .ausgeschlossen ∧
    klagsruecknahmeOhneZustimmung549 false true true false = .nichtGeregelt ∧
    klagsruecknahmeOhneZustimmung549 false false false true = .ausgeschlossen ∧
    klagsruecknahmeOhneZustimmung549 true true false true = .nichtGeregelt ∧
    zuruecknahmeDerEinwendungen549 true = .besteht ∧ zuruecknahmeDerEinwendungen549 false = .nichtGeregelt ∧
    versaeumungsurteil549 true true true true = .besteht ∧ versaeumungsurteil549 false true true true = .nichtGeregelt ∧
    versaeumungsurteil549 true false true true = .nichtGeregelt ∧ versaeumungsurteil549 true true false true = .nichtGeregelt ∧
    versaeumungsurteil549 true true true false = .nichtGeregelt ∧
    ausspruchUeberUnterlassungsauftrag549 .aufrechterhalten = .besteht ∧ ausspruchUeberUnterlassungsauftrag549 .aufgehoben = .besteht ∧
    ausspruchUeberUnterlassungsauftrag549 .teilweiseAufgehoben = .besteht ∧
    folgeBeiNichtErlassung549 true .ja = some .tagsatzungBestimmen ∧ folgeBeiNichtErlassung549 true .nein = some .klageZurueckweisen ∧
    folgeBeiNichtErlassung549 true .offen = none ∧ folgeBeiNichtErlassung549 false .ja = none := by decide

/-- § 549 Abs 3 Satz 5: Die sinngemäß geltenden Bestimmungen rechnen wie im Wechselmandatsverfahren (Satz für Satz belegt, damit eine Abweichung der Weiterleitung auffällt). -/
theorem verweisung549_wie_wechselmandat :
    (∀ a w, folgeBeiNichtErlassung549 a w = folgeBeiNichtErlassung556 a w) ∧
    (∀ k z e g, einwendungenWirksam549 k z e g = einwendungenWirksam557 (einwendungenRechtzeitig549 k z e) g) ∧
    (∀ a, vorbereitendeTagsatzung549 a = vorbereitendeTagsatzung557 a) ∧
    (∀ a b c d, klagsruecknahmeOhneZustimmung549 a b c d = zuruecknahmeOhneZustimmung557 a b c d) ∧
    (∀ a, zuruecknahmeDerEinwendungen549 a = zuruecknahmeDerEinwendungen557 a) ∧
    (∀ a b c d, versaeumungsurteil549 a b c d = versaeumungsurteil557 a b c d) ∧
    (∀ s : Spruch549, ausspruchUeberUnterlassungsauftrag549 s = ausspruchUeberZahlungsauftrag558 s.alsSpruch558) :=
  ⟨fun _ _ => rfl, fun _ _ _ _ => rfl, fun _ => rfl, fun _ _ _ _ => rfl, fun _ => rfl, fun _ _ _ _ => rfl, fun _ => rfl⟩

theorem vollstreckbarkeit549_beispiele :
    vorlaeufigeVollstreckbarkeit549 ⟨.ja, .ja, .nein, .nein⟩ = .besteht ∧
    vorlaeufigeVollstreckbarkeit549 ⟨.ja, .nein, .ja, .nein⟩ = .besteht ∧
    vorlaeufigeVollstreckbarkeit549 ⟨.ja, .nein, .nein, .ja⟩ = .besteht ∧
    vorlaeufigeVollstreckbarkeit549 ⟨.ja, .nein, .nein, .nein⟩ = .nichtGeregelt ∧
    vorlaeufigeVollstreckbarkeit549 ⟨.nein, .ja, .ja, .ja⟩ = .nichtGeregelt ∧
    vorlaeufigeVollstreckbarkeit549 ⟨.ja, .nein, .offen, .nein⟩ = .offen ∧
    vorlaeufigeVollstreckbarkeit549 ⟨.ja, .offen, .ja, .nein⟩ = .besteht ∧
    vorlaeufigeVollstreckbarkeitWirkt549 true false = .besteht ∧
    vorlaeufigeVollstreckbarkeitWirkt549 false false = .ausgeschlossen ∧
    vorlaeufigeVollstreckbarkeitWirkt549 true true = .ausgeschlossen := by decide

/-- § 549 Abs 4 Satz 3: Die Lesarten unterscheiden sich bei der Versagung der vorläufigen Vollstreckbarkeit. -/
theorem rechtsmittel549_lesarten :
    rechtsmittelGegenVollstreckbarkeitsentscheidung549 .wortlaut true = .ausgeschlossen ∧
    rechtsmittelGegenVollstreckbarkeitsentscheidung549 .wortlaut false = .ausgeschlossen ∧
    rechtsmittelGegenVollstreckbarkeitsentscheidung549 .rechtsprechung true = .ausgeschlossen ∧
    rechtsmittelGegenVollstreckbarkeitsentscheidung549 .rechtsprechung false = .besteht := by decide

end AustrianLawLean.ZPO.Unterlassungsauftrag549