import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kleingartengesetz: Kündigung, Zahlungsrückstand, Tod des Unterpächters und Dienstverhältnis (§§ 6, 7, 12, 15, 17)

Quelle: RIS, Kleingartengesetz (KlGG), BGBl. Nr. 6/1959, Gesetzesnummer 10011324, Fassung vom 13. Dezember 2026, CC BY 4.0.
§§ 6, 7 gelten in dieser Fassung seit 22. März 1990, § 12 seit 22. März 1990, § 15 seit 1. September 1999, § 17 seit 10. Jänner 1959.

**§ 6 Abs 1 KlGG** (NOR12146551): „Generalpachtverträge können nur zum Ende eines Kalenderjahres unter Einhaltung einer
halbjährigen Kündigungsfrist gekündigt werden. Wird das Grundstück (der Grundstücksteil) für Zwecke des
Eisenbahnbetriebes oder des Eisenbahnverkehres, der Luftfahrt oder der öffentlichen Elektrizitätsversorgung benötigt und die
Dringlichkeit dieser Zwecke von dem nach dem Zweck zuständigen Bundesminister bestätigt, tritt als Kündigungstermin an die
Stelle des Endes des Kalenderjahres das Ende jedes Kalenderviertels und an die Stelle der halbjährigen Kündigungsfrist eine
dreimonatige Kündigungsfrist.“ Abs 2 nennt die Gründe lit a bis f für Verträge auf unbestimmte Zeit, Abs 3: „Der Verpächter
kann einen auf bestimmte Zeit abgeschlossenen Generalpachtvertrag vor Ablauf der Vertragsdauer kündigen, wenn einer der im
Abs. 2 lit. b, d, e oder f angeführten Gründe vorliegt; die Bestimmungen des Abs. 1 gelten sinngemäß.“ Abs 2 lit d: „wenn der
Generalpächter trotz einer nach Eintritt der Fälligkeit mittels eingeschriebenen Briefes erfolgten Mahnung mit der Zahlung
des Pachtzinses länger als drei Monate im Rückstande bleibt“.

**§ 7 KlGG** (NOR12146552): Abs 4: „Erkennt das Gericht die Kündigung aus den Gründen des § 6 Abs. 2 lit. a, b, c oder f als
wirksam, so hat es im Urteil auszusprechen, daß das Grundstück (der Grundstücksteil) nur Zug um Zug gegen Leistung einer
ziffermäßig zu bestimmenden Entschädigung nach § 9 Abs. 1 [...] zu räumen ist.“ Abs 5 Satz 1: „Wenn der Generalpächter, dem
nur aus dem Grunde des § 6 Abs. 2 lit. d gekündigt wurde und den an dem Zahlungsrückstande kein grobes Verschulden trifft,
vor Schluß der der Entscheidung des Gerichtes erster Instanz unmittelbar vorangehenden Verhandlung den geschuldeten Betrag
entrichtet, ist die Kündigung aufzuheben [...].“

**§ 12 KlGG** (NOR12146557): Abs 1: „Unterpachtverträge können nur zum 31. März oder 30. November eines jeden Jahres unter
Einhaltung einer dreimonatigen Kündigungsfrist gekündigt werden.“ Abs 2: „Der Generalpächter kann den Unterpachtvertrag,
gleichgültig, ob er auf unbestimmte oder bestimmte Zeit abgeschlossen ist, nur aus wichtigen Gründen kündigen. Als ein
wichtiger Grund ist insbesondere anzusehen, wenn a) der Unterpächter mit der Zahlung des Unterpachtzinses, von Umlagen oder
Beiträgen [...] trotz einer nach Eintritt der Fälligkeit mittels eingeschriebenen Briefes ausgesprochenen Mahnung länger als
einen Monat im Rückstande bleibt; b) der Unterpächter durch sein rücksichtsloses, anstößiges oder sonst grob ungehöriges
Verhalten anderen Kleingärtnern das Zusammenleben verleidet; c) [...] einer strafbaren Handlung gegen das Eigentum, die
Sittlichkeit oder die körperliche Sicherheit schuldig macht [...]; d) [...] ohne zwingenden Grund länger als ein Jahr nicht im
Sinne des § 1 Abs. 1 verwendet [...]; e) [...] erwerbsmäßig nutzt oder gegen die Bestimmung des § 3 Abs. 1 oder 3 verstößt.“
Abs 4: „Als Kündigungsgrund nach Abs. 2 lit. b und c kann ein Verhalten des Unterpächters oder der im Abs. 3 genannten
Personen nicht herangezogen werden, wenn seither mehr als ein halbes Jahr verstrichen ist.“ Abs 6 Satz 1: „Wenn ein
Unterpächter, dem nur aus dem Grunde des Abs. 2 lit. a gekündigt wurde und den an dem Zahlungsrückstand kein grobes
Verschulden trifft, vor Schluß der der Entscheidung des Gerichtes erster Instanz unmittelbar vorangehenden Verhandlung den
geschuldeten Betrag entrichtet, ist die Kündigung aufzuheben.“

**§ 15 KlGG** (NOR12159417): Abs 1: „Durch den Tod des Unterpächters wird der Unterpachtvertrag aufgelöst, es sei denn, daß
binnen zwei Monaten der Ehegatte, Verwandte in gerader Linie oder Wahlkinder des Verstorbenen oder eine andere Person, die an
der Bewirtschaftung des Kleingartens in den letzten fünf Jahren maßgeblich mitgewirkt hat, schriftlich die Bereitschaft
erklären, den Unterpachtvertrag fortzusetzen. [...] Der Ehegatte und die Kinder des Verstorbenen haben den Vorzug vor anderen
Eintrittsberechtigten; unter diesen gehen diejenigen, die den Kleingarten bewirtschaftet haben, den übrigen vor. Soweit nach
diesen Vorschriften mehrere Personen für das Eintrittsrecht in Betracht kommen, entscheidet der Generalpächter unter diesen
nach seiner Wahl.“ Abs 3: „Eine Person, die selbst oder deren Ehegatte bereits einen Kleingarten im selben Bundesland innehat,
kann in den Vertrag nur eintreten, wenn sie den bisher innegehabten Kleingarten zuvor aufgegeben hat; dies gilt auch für den
Eigentümer eines Kleingartens.“

**§ 17 KlGG** (NOR12146562): „[...] Mit Beendigung des Dienstverhältnisses erlischt auch das Pachtverhältnis. Endet das
Dienstverhältnis zwischen dem 1. April und dem 30. November eines Kalenderjahres, erlischt das Pachtverhältnis erst mit dem
30. November des laufenden Kalenderjahres.“

## Rechtsprechung

Abfrage im RIS (Justiz, Norm ‚KlGG‘, ‚KlGG §12‘, ‚KlGG §6‘, ‚KlGG §15‘). Gelesen im Wortlaut:

* **RS0075143** (OGH 7 Ob 562/95, zu § 12 Abs 1 und § 18): Die Kündigungstermine »dienen dem
  Zweck, die Beendigung des Bestandverhältnisses nur zu den im Gesetz vorgesehenen Terminen zu ermöglichen, sodaß die
  Aufkündigung des Bestandverhältnissen zu anderen Terminen schlechthin ausgeschlossen ist, selbst wenn für den Aufgekündigten
  ein günstigerer Kündigungstermin gewählt wird.« Das Modell folgt dem: `unterpachtTerminGewahrt` kennt nur die zwei
  Termine, auch wenn der gewählte Termin später läge (`spaeterer_termin_hilft_nicht`).
* **RS0075141** (OGH 7 Ob 562/95): Bei der Fiktion des § 2 gelten die Kündigungsbeschränkungen nach einer Analogie zum MRG auch für die
  erforderliche gerichtliche Kündigung des Bestandgebers: »nur bei Vorliegen wichtiger Kündigungsgründe«. Die zweite Entscheidung der Kette,
  OGH 8 Ob 240/01d, ist im RIS als ‚Gegenteilig‘ vermerkt und lehnt die Analogie zum MRG ab (Spannung in `KlGG/Begriff.lean`). Nicht modelliert.
* **RS0132944** (OGH 8 Ob 87/19f, 7 Ob 104/19y, ECLI:AT:OGH0002:2019:RS0132944): »Bei Vereinigung der Stellung des Eigentümers
  und des Generalpächters ist der Kündigungsgrund des § 6 Abs 2 lit b KlGG auch als wichtiger Grund iSd § 12 Abs 2 KlGG
  anzusehen.« Nicht modelliert (Wertung von „wichtiger Grund“).
* **RS0126069** (OGH 1 Ob 87/10s, ECLI:AT:OGH0002:2010:RS0126069, zu § 15 Abs 1): »Der Begriff „Kinder der Verstorbenen“ erfasst auch
  Enkelkinder. Auch innerhalb der ersten Gruppe der potentiell Eintrittsberechtigten gehen Personen (Ehegatte, Kinder), die den
  Kleingarten in den letzten fünf Jahren maßgeblich bewirtschaftet haben, den übrigen vor.« Das geht über den Wortlaut hinaus
  (Enkelkinder; Bewirtschaftung ordnet auch die erste Gruppe); das Modell folgt dem (`Bewerber.rang`, `in_betracht_beispiele`).
* **RS0112512** (OGH 7 Ob 236/99b, 6 Ob 2/14h, ECLI:AT:OGH0002:1999:RS0112512): § 15 Abs 1 ist »eine Norm relativ zwingenden
  Charakters«; eine vertraglich längere Eintrittsfrist ist zulässig. Nicht modelliert (das Modell rechnet die zwei Monate des Gesetzes).
* **RS0063787** (OGH 4 Ob 540/92 u. a., ECLI:AT:OGH0002:1992:RS0063787): Die Bereitschaftserklärung »kann daher nicht durch eine
  telefonische oder sonstige mündliche Mitteilung an den Obmann [...] ersetzt werden«; dagegen **RS0130822** (OGH 4 Ob 105/16v,
  ECLI:AT:OGH0002:2016:RS0130822): »Die nach § 15 Abs 1 KlGG erforderliche Bereitschaft des Eintretenden bzw die Zustimmung des
  Bestandgebers können auch mündlich oder schlüssig erteilt werden.« Die Form ist nicht modelliert; die Volltexte sind nicht gelesen.
* **RS0028862** (OGH 4 Ob 18/75 u. a., ECLI:AT:OGH0002:1975:RS0028862, zu § 20 AngG und § 903 ABGB): Bei zwingenden
  Mindestkündigungsfristen ist geregelt, »daß dem Angestellten die angeführten Mindestfristen auf jeden Fall und ungekürzt gewahrt
  bleiben«. Für die Kündigungsfristen des KlGG ist das eine **Analogie** (siehe `fristGewahrt`).

## Fristen und freie Tage

Fristen, vor deren Ablauf eine Handlung vorzunehmen ist (Erklärung nach § 15 Abs 1, Zahlung vor dem Verzug nach § 6 Abs 2 lit d
und § 12 Abs 2 lit a, Kündigung vor der Verfristung nach § 12 Abs 4), rechnet das Modul mit den Bausteinen aus
`Grundlagen/Fristende.lean`: rechnerisches Ende mit `Datum.plusMonate` (Klemmregel, § 902 Abs 2 ABGB), dann die Regel als Parameter
(im Zivilrecht `Regel.zivilrecht`, Art 5 EuFrÜb: Samstag, Sonntag, Feiertag rücken auf den nächsten Werktag; offen nur am Karfreitag).
Die Kündigungsfristen des § 6 Abs 1 und § 12 Abs 1 sind dagegen vom Termin **zurückgerechnet**: Art 5 EuFrÜb gilt für sie nicht
(Art 1 Abs 1 letzter Satz EuFrÜb, RS0116194, siehe `Grundlagen.Fristende`). Ob § 903 Satz 3 ABGB den letzten Tag des Zugangs
verschiebt, sagt das KlGG nicht, und RS0116194 nennt für rückzurechnende Fristen die §§ 902 bis 904 ABGB. Die Funktionen mit `Bool`
(`unterpachtTerminGewahrt`, `generalpachtTerminGewahrt`) verschieben ihn nicht (**Lesart**, Analogie zu RS0028862: die Frist bleibt
ungekürzt); `unterpachtTerminW` rechnet beide Lesarten und gibt dazwischen `offen`.

## Spannungen

### Enkelkinder gehören zu den Kindern, und Bewirtschaftung ordnet auch Ehegatten und Kinder
**Art:** Ergänzung

**Wortlaut:** § 15 Abs 1 KlGG: „Der Ehegatte und die Kinder des Verstorbenen haben den Vorzug vor anderen Eintrittsberechtigten; unter diesen
gehen diejenigen, die den Kleingarten bewirtschaftet haben, den übrigen vor.“ (NOR12159417)

**Rechtsprechung:** RS0126069 (OGH 1 Ob 87/10s, 1. 6. 2010): »Der Begriff „Kinder der Verstorbenen“ erfasst auch Enkelkinder. Auch innerhalb der
ersten Gruppe der potentiell Eintrittsberechtigten gehen Personen (Ehegatte, Kinder), die den Kleingarten in den letzten fünf Jahren maßgeblich
bewirtschaftet haben, den übrigen vor.«

**Modell:** Das Modell folgt dem Rechtssatz (`Beziehung.enkel`, `Bewerber.rangMit`); `in_betracht_beispiele` zeigt, dass ein Kind, das den Garten
bewirtschaftet hat, dem Ehegatten vorgeht, der es nicht getan hat. Dass die Bewirtschaftung auch unter den übrigen Eintrittsberechtigten ordnet,
liest das Modell aus dem ‚Auch‘ des Rechtssatzes (Lesart).

### Die Bereitschaftserklärung ist „schriftlich“, ein Rechtssatz lässt sie auch mündlich oder schlüssig zu
**Art:** Einschränkung

**Wortlaut:** § 15 Abs 1 KlGG: „schriftlich die Bereitschaft erklären, den Unterpachtvertrag fortzusetzen“ (NOR12159417)

**Rechtsprechung:** RS0063787 (OGH 4 Ob 540/92 bis 5 Ob 162/20i): »Die im Gesetz geforderte Bereitschaftserklärung kann daher nicht durch eine
telefonische oder sonstige mündliche Mitteilung an den Obmann - der sich vielleicht gerade in seiner Privatsphäre befindet - ersetzt werden.«
RS0130822 (OGH 4 Ob 105/16v, 24. 5. 2016): »Die nach § 15 Abs 1 KlGG erforderliche Bereitschaft des Eintretenden bzw die Zustimmung des
Bestandgebers können auch mündlich oder schlüssig erteilt werden.« Die Entscheidung 4 Ob 105/16v steht in beiden Ketten; die Volltexte sind
nicht gelesen.

**Modell:** Die Form der Erklärung ist nicht modelliert; `eintrittsErklaerungRechtzeitig` prüft nur den Tag.

## Befunde

* **Der letzte Tag der Kündigung ist für beide Termine gerechnet** (`unterpacht_letzter_zugang_maerz`,
  `unterpacht_letzter_zugang_november`): Für den Termin 31. März muss die Kündigung spätestens am 31. Dezember, für den
  30. November spätestens am 31. August zugehen; einen Tag später (1. Jänner, 1. September) ist der Termin verfehlt, in jedem Jahr,
  **wenn** ein letzter Zugangstag an einem Sonn- oder Feiertag nicht verschoben wird (Lesart, siehe oben). Ob § 903 Satz 3 ABGB ihn
  verschiebt, lässt `unterpachtTerminW` offen: Für den 31. März 2029 (letzter Zugangstag Sonntag, 31. Dezember 2028, dann Neujahr) ist
  ein Zugang am 1. oder 2. Jänner 2029 `offen`, am 3. Jänner `nein` (`unterpacht_feiertag_lesarten`). Die Frist wird mit
  `Datum.plusMonate` nach der Klemmregel gerechnet (§ 902 ABGB); das KlGG ordnet die Berechnung nicht an.
* **Ein Fristende am Wochenende rückt** (`eintritt_grenzen`, `verfristung_grenze`): Stirbt der Unterpächter am 31. Dezember 2026,
  endet die Frist für die Erklärung rechnerisch am Sonntag, 28. Februar 2027, und rückt auf Montag, 1. März; stirbt er am
  15. März 2027, rückt das Ende vom Samstag, 15. Mai, über Sonntag und Pfingstmontag auf Dienstag, 18. Mai (Art 5 EuFrÜb).
* **Ein günstigerer Termin rettet die Kündigung nicht** (RS0075143, `spaeterer_termin_hilft_nicht`).
* **Zahlungsrückstand: ein Monat beim Unterpächter, drei Monate beim Generalpächter** (`rueckstand_grenzen`,
  `rueckstandsfrist_beispiele`).
* **Zahlung heilt nur, wenn die Zahlung der einzige Grund ist** (`aufzuheben_nur_bei_einzigem_grund`), und ein offenes grobes
  Verschulden macht das Ergebnis offen (`aufzuheben_offen_bei_offenem_verschulden`).
* **Räumung Zug um Zug gegen Entschädigung nur bei vier der sechs Gründe** (`zugUmZug_nur_bei_a_b_c_f`, für alle sechs Gründe bewiesen): § 7 Abs 4 verlangt den Ausspruch
  „Zug um Zug“ nur bei lit a, b, c und f; bei Zahlungsverzug (lit d) und Nichtunterverpachtung (lit e) verlangt § 7 Abs 4 ihn nicht. Ob der Generalpächter sonst Aufwendungsersatz nach § 9 Abs 1 verlangen kann, entscheidet das Modell nicht.
* **Verhalten verfristet nach einem halben Jahr, aber nur bei lit b und c** (`verfristung_nur_b_und_c`).
* **Rangfolge beim Eintritt nach dem Tod** (`ehegatte_und_kinder_verdraengen_andere`): Ist ein Ehegatte oder ein Kind unter
  den Bewerbern, kommt nur ein Ehegatte, Kind oder (Lesart) Wahlkind in Betracht; der Vorrang gilt nur, wenn keine Einigung zustande kommt
  (nicht modelliert). Innerhalb jeder Gruppe geht vor, wer den Kleingarten bewirtschaftet hat, auch beim Ehegatten und den Kindern
  (RS0126069, `in_betracht_beispiele`).

## Nicht modelliert

* Die Wertungen in den Kündigungsgründen (dringender Eigenbedarf, wichtiger Grund, unverhältnismäßiger Nachteil, grobes
  Verschulden, angemessenes Ersatzgrundstück): Sie sind Parameter des Aufrufers, wo sie vorkommen (nur `grobesVerschulden`).
* Gerichtliche Kündigung (§ 7 Abs 1; nach § 12 Abs 5 auch bei Unterpachtverträgen: eine Kündigung durch bloßen Brief genügt nicht, das Modell prüft nur Termin und Frist), Kündigung durch den Unterpächter selbst,
  die ausdrücklichen Voraussetzungen „nach Eintritt der Fälligkeit“ und „mittels eingeschriebenen Briefes“ der Mahnung (Zugang oder Absendung; Fristbeginn ab Mahnung ist eine Lesart, nach der Fälligkeit zu rechnen wäre eine andere), Teilkündigung (§ 6 Abs 5, § 7 Abs 3), Verlängerung nach § 569 ZPO (§ 6 Abs 6),
  Kündigungsgründe des Einzelpächters (§ 18), Entschädigung der Höhe nach (§ 9), Gleichstellung des Verhaltens besuchender Personen (§ 12 Abs 3).
* § 15: die Anerkennung durch den Generalpächter „längstens binnen einem weiteren Monat“ (Beginn der Frist nach dem Wortlaut
  nicht eindeutig), die Fortsetzung durch Ehegatten oder Lebensgefährten allein (Abs 1a), die Eigenschaft als „Kinder“ bei
  Wahlkindern als Lesart (Parameter `wahlkindAlsKind` von `Bewerber.rangMit`; der Wortlaut nennt Wahlkinder in Satz 1 gesondert, beim Vorzug
  in Satz 3 nur ‚die Kinder‘; unter den sieben Rechtssätzen zu § 15 KlGG keiner dazu; der Unterschied in `wahlkind_lesarten`),
  die Einigung der Bewerber (Satz 3: der Vorrang gilt nur, „falls [...] eine Einigung [...] nicht zustande gekommen ist“), die Unterscheidung beim
  Form der Erklärung („schriftlich“; RS0063787 und RS0130822, siehe oben), eine vertraglich längere Eintrittsfrist (RS0112512),
  Eisenbahngrundstücke (Abs 4).
* § 17: Unternehmer als Verpächter an Betriebsangehörige im Einzelnen; Beginn und Ende des Dienstverhältnisses ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 12, 15, 17 KlGG, OGH RS0075143, RS0126069, RS0132944 | `unterpacht_letzter_zugang_maerz`, `eintritt_grenzen`, `zugUmZug_nur_bei_a_b_c_f`, `ehegatte_und_kinder_verdraengen_andere`

namespace AustrianLawLean.KlGG.Kuendigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Kündigungstermine und Fristen -/

/-- Die Kündigungsfrist von `monate` Monaten ist gewahrt, wenn sie bei Zugang am Tag `zugang` spätestens am `termin` abläuft.
    **Lesart:** Die Frist wird mit `Datum.plusMonate` (Klemmregel, § 902 ABGB) gerechnet; das KlGG ordnet keine Berechnung an.
    Die Frist ist vom Termin zurückgerechnet: Art 5 EuFrÜb gilt nicht (Art 1 Abs 1 letzter Satz, RS0116194), und ein letzter
    Zugangstag an einem Sonn- oder Feiertag wird nicht nach § 903 Satz 3 ABGB verschoben (Lesart, Analogie zu RS0028862: die Frist
    bleibt ungekürzt; siehe Dateikopf, ‚Fristen und freie Tage‘; beide Lesarten: `fristGewahrtW`). -/
def fristGewahrt (zugang termin : Datum) (monate : Nat) : Bool :=
  Datum.le (Datum.plusMonate zugang monate) termin

/-- § 12 Abs 1: Termin ist der 31. März oder der 30. November. -/
def istUnterpachtTermin (d : Datum) : Bool :=
  (d.monat == 3 && d.tag == 31) || (d.monat == 11 && d.tag == 30)

/-- § 12 Abs 1: Termin und Frist einer Kündigung eines Unterpachtvertrags zum Termin `termin`, zugegangen am Tag `zugang`, sind
    gewahrt: nur zum 31. März oder 30. November, mit dreimonatiger Frist (Lesart zur Berechnung: siehe `fristGewahrt`). Grund
    (§ 12 Abs 2) und gerichtliche Form (§ 12 Abs 5) prüft die Funktion nicht. -/
def unterpachtTerminGewahrt (zugang termin : Datum) : Bool :=
  istUnterpachtTermin termin && fristGewahrt zugang termin 3

/-- § 6 Abs 1: Termin und Frist der Kündigung eines Generalpachtvertrags sind gewahrt (Grund und gerichtliche Form prüft die
    Funktion nicht). Regelfall: nur zum Ende des Kalenderjahres, halbjährige Frist. Mit
    bestätigter Dringlichkeit eines der genannten Zwecke (Eisenbahn, Luftfahrt, öffentliche Elektrizitätsversorgung): zum Ende
    jedes Kalenderviertels (31. März, 30. Juni, 30. September, 31. Dezember), dreimonatige Frist. `dringlichkeitBestaetigt` ist
    eine Tatsachenangabe (Zweck benötigt und Dringlichkeit vom zuständigen Bundesminister bestätigt). -/
def generalpachtTerminGewahrt (dringlichkeitBestaetigt : Bool) (zugang termin : Datum) : Bool :=
  if dringlichkeitBestaetigt then
    ((termin.monat == 3 && termin.tag == 31) || (termin.monat == 6 && termin.tag == 30) ||
      (termin.monat == 9 && termin.tag == 30) || (termin.monat == 12 && termin.tag == 31))
      && fristGewahrt zugang termin 3
  else
    (termin.monat == 12 && termin.tag == 31) && fristGewahrt zugang termin 6

/-- **§ 12 Abs 1, für jedes Jahr j:** Für den Termin 31. März des Folgejahres genügt der Zugang am 31. Dezember, nicht mehr der
    Zugang am 1. Jänner. -/
theorem unterpacht_letzter_zugang_maerz (j : Nat) :
    unterpachtTerminGewahrt ⟨j, 12, 31⟩ ⟨j + 1, 3, 31⟩ = true ∧
    unterpachtTerminGewahrt ⟨j + 1, 1, 1⟩ ⟨j + 1, 3, 31⟩ = false := by
  constructor <;>
    simp [unterpachtTerminGewahrt, istUnterpachtTermin, fristGewahrt, Datum.plusMonate, Datum.le,
      Datum.tageImMonat]

/-- **§ 12 Abs 1, für jedes Jahr j:** Für den Termin 30. November genügt der Zugang am 31. August (der 30. November als
    Fristende nach der Klemmregel), nicht mehr der Zugang am 1. September. -/
theorem unterpacht_letzter_zugang_november (j : Nat) :
    unterpachtTerminGewahrt ⟨j, 8, 31⟩ ⟨j, 11, 30⟩ = true ∧
    unterpachtTerminGewahrt ⟨j, 9, 1⟩ ⟨j, 11, 30⟩ = false := by
  constructor <;>
    simp [unterpachtTerminGewahrt, istUnterpachtTermin, fristGewahrt, Datum.plusMonate, Datum.le,
      Datum.tageImMonat]

/-- **RS0075143:** Ein anderer Termin als 31. März oder 30. November ist ausgeschlossen, auch ein späterer, den der
    Aufgekündigte günstiger fände: Zugang am 1. Jänner 2027 mit Termin 30. April 2027 (statt 31. März) ist unzulässig, der
    nächste echte Termin (30. November 2027) zulässig. -/
theorem spaeterer_termin_hilft_nicht :
    unterpachtTerminGewahrt ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = false ∧
    unterpachtTerminGewahrt ⟨2027, 1, 1⟩ ⟨2027, 4, 30⟩ = false ∧
    unterpachtTerminGewahrt ⟨2027, 1, 1⟩ ⟨2027, 11, 30⟩ = true := by
  decide

/-- **§ 6 Abs 1, beide Seiten der Grenzen:** Regelfall: Zugang am 30. Juni zum 31. Dezember ist rechtzeitig, am 1. Juli nicht;
    zum 30. Juni ist kein Termin. Mit bestätigter Dringlichkeit: Zugang am 31. Dezember zum 31. März des Folgejahres
    rechtzeitig, am 1. Jänner nicht; zum 30. Juni als Termin zulässig. -/
theorem generalpacht_grenzen :
    generalpachtTerminGewahrt false ⟨2027, 6, 30⟩ ⟨2027, 12, 31⟩ = true ∧
    generalpachtTerminGewahrt false ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩ = false ∧
    generalpachtTerminGewahrt false ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = false ∧
    generalpachtTerminGewahrt true ⟨2026, 12, 31⟩ ⟨2027, 3, 31⟩ = true ∧
    generalpachtTerminGewahrt true ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = false ∧
    generalpachtTerminGewahrt true ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = true ∧
    generalpachtTerminGewahrt true ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = true ∧
    generalpachtTerminGewahrt true ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = false := by
  decide

/-- Der erste 31. März oder 30. November, an dem die dreimonatige Frist (Lesart wie `fristGewahrt`) bei Zugang am Tag
    `zugang` abgelaufen ist (§ 12 Abs 1). Definition; bewiesen ist nur die Zulässigkeit (`termin_nach_frist_zulaessig`), nicht,
    dass kein früherer Termin zulässig wäre. -/
def terminNachFrist (zugang : Datum) : Datum :=
  let e := Datum.plusMonate zugang 3
  if Datum.le e ⟨e.jahr, 3, 31⟩ then ⟨e.jahr, 3, 31⟩
  else if Datum.le e ⟨e.jahr, 11, 30⟩ then ⟨e.jahr, 11, 30⟩
  else ⟨e.jahr + 1, 3, 31⟩

/-- Dieser Termin ist ein zulässiger Unterpacht-Termin (§ 12 Abs 1). -/
theorem termin_nach_frist_zulaessig (zugang : Datum) :
    unterpachtTerminGewahrt zugang (terminNachFrist zugang) = true := by
  unfold terminNachFrist unterpachtTerminGewahrt istUnterpachtTermin fristGewahrt
  generalize Datum.plusMonate zugang 3 = e
  by_cases h1 : Datum.le e ⟨e.jahr, 3, 31⟩ = true
  · simp [h1]
  · by_cases h2 : Datum.le e ⟨e.jahr, 11, 30⟩ = true
    · simp [h1, h2]
    · have h1' : Datum.le e ⟨e.jahr, 3, 31⟩ = false := by simpa using h1
      have h2' : Datum.le e ⟨e.jahr, 11, 30⟩ = false := by simpa using h2
      simp only [h1', h2', Bool.false_eq_true, ↓reduceIte]
      simp [Datum.le]

/-- Beispiele: Zugang am 15. Jänner 2027 → Termin 30. November 2027; am 31. Dezember 2026 → 31. März 2027; am
    1. Jänner 2027 → 30. November 2027 (der 1. April liegt nach dem 31. März); am 1. September 2027 → 31. März 2028. -/
theorem termin_nach_frist_beispiele :
    terminNachFrist ⟨2027, 1, 15⟩ = ⟨2027, 11, 30⟩ ∧
    terminNachFrist ⟨2026, 12, 31⟩ = ⟨2027, 3, 31⟩ ∧
    terminNachFrist ⟨2027, 1, 1⟩ = ⟨2027, 11, 30⟩ ∧
    terminNachFrist ⟨2027, 9, 1⟩ = ⟨2028, 3, 31⟩ := by
  decide

/-! ## Gründe der Kündigung eines Generalpachtvertrags (§ 6 Abs 2, 3, § 7 Abs 4) -/

/-- Die Gründe des § 6 Abs 2 lit a bis f. -/
inductive GeneralpachtGrund where
  /-- lit a: Eigenbedarf zur erwerbsmäßigen land- oder forstwirtschaftlichen, gärtnerischen oder gewerblichen Nutzung. -/
  | a
  /-- lit b: Bebauung innerhalb eines Jahres oder anderweitige Verwendung im öffentlichen Interesse. -/
  | b
  /-- lit c: dringender Eigenbedarf für andere Zwecke, mit Ersatzgrundstück. -/
  | c
  /-- lit d: Zahlungsrückstand von mehr als drei Monaten nach Mahnung. -/
  | d
  /-- lit e: keine Unterverpachtung oder keine kleingärtnerische Nutzung. -/
  | e
  /-- lit f: unverhältnismäßig größerer Nachteil des Verpächters. -/
  | f
  deriving DecidableEq, Repr

/-- § 6 Abs 2 und 3: Ein Grund ist zulässig; bei unbestimmter Zeit jeder der sechs, bei bestimmter Zeit nur lit b, d, e und f
    („vor Ablauf der Vertragsdauer“). -/
def grundZulaessig (befristet : Bool) (g : GeneralpachtGrund) : Bool :=
  if befristet then
    match g with
    | .b | .d | .e | .f => true
    | .a | .c => false
  else true

/-- § 7 Abs 4: Das Grundstück ist nur Zug um Zug gegen Entschädigung zu räumen, wenn die Kündigung aus lit a, b, c oder f
    wirksam ist. -/
def entschaedigungZugUmZug (g : GeneralpachtGrund) : Bool :=
  match g with
  | .a | .b | .c | .f => true
  | .d | .e => false

/-- *Ausgewiesen* (entfaltet nur die Definition `grundZulaessig`): § 6 Abs 3: Bei bestimmter Zeit sind die zulässigen Gründe eine Teilmenge der Gründe bei unbestimmter Zeit. -/
theorem befristet_teilmenge (g : GeneralpachtGrund) (_h : grundZulaessig true g = true) : grundZulaessig false g = true := by
  simp [grundZulaessig]

/-- **§ 7 Abs 4:** Den Ausspruch „Zug um Zug“ gegen Entschädigung verlangt § 7 Abs 4 genau bei den Gründen lit a, b, c und f;
    bei lit d und e verlangt ihn § 7 Abs 4 nicht (ob dort sonst eine Entschädigung zusteht, entscheidet das Modell nicht). -/
theorem zugUmZug_nur_bei_a_b_c_f (g : GeneralpachtGrund) :
    entschaedigungZugUmZug g = false ↔ g = .d ∨ g = .e := by
  cases g <;> simp [entschaedigungZugUmZug]

/-- Beispiele (Nicht-Leerheit): lit a bei bestimmter Zeit unzulässig, bei unbestimmter zulässig; lit d zulässig. -/
theorem grund_beispiele :
    grundZulaessig true .a = false ∧ grundZulaessig false .a = true ∧ grundZulaessig true .d = true ∧
    entschaedigungZugUmZug .c = true ∧ entschaedigungZugUmZug .e = false := by
  decide

/-! ## Zahlungsrückstand (§ 6 Abs 2 lit d, § 7 Abs 5, § 12 Abs 2 lit a, Abs 6) -/

/-- Beispielkalender für die Sätze dieses Moduls: die Feiertage des § 7 Abs 2 ARG für jedes Jahr, die Notifikation des Karfreitags
    offen (`Grundlagen.Fristende.argKalender`). -/
def beispielKalender : Fristende.Fristkalender := Fristende.argKalender .offen

/-- Das Ende einer Frist von `monate` Monaten ab dem Tag `beginn`: rechnerisch mit `Datum.plusMonate` (Klemmregel, § 902 Abs 2
    ABGB), ein Ende an einem freien Tag rückt nach der Regel `r` im Kalender `k` (`Grundlagen.Fristende`; im Zivilrecht
    `Regel.zivilrecht`, Art 5 EuFrÜb). Nur für Fristen, vor deren Ablauf eine Handlung vorzunehmen ist. -/
def fristEndeAb (r : Fristende.Regel) (k : Fristende.Fristkalender) (beginn : Datum) (monate : Nat) : Fristende.Ende :=
  r.ende k (Datum.plusMonate beginn monate).toTag

/-- Rückgerechnete Kündigungsfrist mit beiden Lesarten zu § 903 Satz 3 ABGB: `ja`, wenn die Frist ohne Verschiebung gewahrt ist;
    `offen`, wenn der Zugang zu spät ist, aber nicht später als der letzte Zugangstag nach § 903 Satz 3 ABGB (Sonn- oder Feiertag rückt
    auf den nächsten Werktag, Regel `abgb903` im Kalender `k`); sonst `nein`. Der letzte Zugangstag wird unter den 15 Tagen vor dem Zugang
    gesucht (`Grundlagen.Fristende` verschiebt höchstens 14 Tage). -/
def fristGewahrtW (k : Fristende.Fristkalender) (zugang termin : Datum) (monate : Nat) : Wertung :=
  if fristGewahrt zugang termin monate then .ja
  else
    match ((List.range 15).map (fun t => Datum.ofTag (zugang.toTag - (t + 1)))).find? (fun d => fristGewahrt d termin monate) with
    | some letzter =>
        if zugang.toTag ≤ Fristende.Regel.abgb903.verschiebe k false letzter.toTag then .offen else .nein
    | none => .nein

/-- § 12 Abs 1 mit beiden Lesarten zum letzten Zugangstag an einem Sonn- oder Feiertag (`fristGewahrtW`); ein anderer Termin als
    31. März oder 30. November ist `nein` (RS0075143). Grund und Form prüft die Funktion nicht. -/
def unterpachtTerminW (k : Fristende.Fristkalender) (zugang termin : Datum) : Wertung :=
  if istUnterpachtTermin termin then fristGewahrtW k zugang termin 3 else .nein

/-- **Die Lesarten unterscheiden sich** (§ 12 Abs 1, § 903 Satz 3 ABGB): Termin 31. März 2029. Der letzte Zugangstag ohne Verschiebung
    ist Sonntag, 31. Dezember 2028; der 1. Jänner 2029 ist Neujahr. Zugang am 31. Dezember: `ja`; am 1. und 2. Jänner: `offen`
    (ohne Verschiebung zu spät, mit Verschiebung rechtzeitig); am 3. Jänner: `nein`. 2027 (letzter Zugangstag Donnerstag, 31. Dezember
    2026) ist der 1. Jänner `nein`. -/
theorem unterpacht_feiertag_lesarten :
    unterpachtTerminW beispielKalender ⟨2028, 12, 31⟩ ⟨2029, 3, 31⟩ = .ja ∧
    unterpachtTerminW beispielKalender ⟨2029, 1, 1⟩ ⟨2029, 3, 31⟩ = .offen ∧
    unterpachtTerminW beispielKalender ⟨2029, 1, 2⟩ ⟨2029, 3, 31⟩ = .offen ∧
    unterpachtTerminW beispielKalender ⟨2029, 1, 3⟩ ⟨2029, 3, 31⟩ = .nein ∧
    unterpachtTerminGewahrt ⟨2029, 1, 1⟩ ⟨2029, 3, 31⟩ = false ∧
    unterpachtTerminW beispielKalender ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
    unterpachtTerminW beispielKalender ⟨2027, 1, 1⟩ ⟨2027, 4, 30⟩ = .nein := by
  decide

/-- Der Rückstand dauert nach einer Mahnung am Tag `mahnung` am Stichtag länger als `monate` Monate (`ja`): Eine Zahlung am
    Stichtag läge nach dem Ende der Frist (`fristEndeAb`; die Zahlung ist die Handlung vor Ablauf der Frist, darum rückt ein Ende an
    einem freien Tag nach der Regel `r`). `offen` nur, wenn das Ende auf einen Karfreitag fällt und dessen Notifikation offen ist.
    **Lesart:** Die Frist läuft ab der (eingeschriebenen) Mahnung; der Wortlaut („trotz einer [...] Mahnung [...] länger als
    drei Monate im Rückstande bleibt“) nennt den Beginn nicht ausdrücklich. -/
def rueckstandUeberFrist (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag : Datum) (monate : Nat) : Wertung :=
  Wertung.nicht ((fristEndeAb r k mahnung monate).rechtzeitig stichtag.toTag)

/-- § 12 Abs 2 lit a: Der Rückstand des Unterpächters dauert nach der Mahnung länger als einen Monat (`ja`; das ist der Tatbestand des
    Kündigungsgrundes, nicht der Verzug, der schon mit der Fälligkeit beginnt; Lesart zum Fristbeginn: siehe `rueckstandUeberFrist`). -/
def unterpaechterRueckstandUeberFrist (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag : Datum) : Wertung :=
  rueckstandUeberFrist r k mahnung stichtag 1

/-- § 6 Abs 2 lit d: Der Rückstand des Generalpächters dauert nach der Mahnung länger als drei Monate (`ja`; Tatbestand des
    Kündigungsgrundes, nicht der Verzug; Lesart zum Fristbeginn: siehe `rueckstandUeberFrist`). -/
def generalpaechterRueckstandUeberFrist (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag : Datum) : Wertung :=
  rueckstandUeberFrist r k mahnung stichtag 3

/-- **Beide Seiten der Grenzen:** Mahnung am 15. Jänner 2027: Beim Unterpächter dauert der Rückstand am Montag, 15. Februar noch
    nicht länger als einen Monat, am 16. Februar schon; beim Generalpächter am Donnerstag, 15. April noch nicht länger als drei Monate,
    am 16. April schon (beide Enden sind Werktage). -/
theorem rueckstand_grenzen :
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = .nein ∧
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ = .ja ∧
    generalpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = .nein ∧
    generalpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .ja := by
  decide

/-- **Ende am Samstag:** Mahnung am 13. Februar 2027: Der Monat endet rechnerisch am Samstag, 13. März, und rückt auf Montag,
    15. März (Art 5 EuFrÜb); am 15. März dauert der Rückstand noch nicht länger als einen Monat, am 16. März schon. Nach
    § 903 Satz 3 ABGB allein (der Samstag ist dort kein freier Tag) wäre es schon am 14. März so. -/
theorem rueckstand_samstag :
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 2, 13⟩ ⟨2027, 3, 15⟩ = .nein ∧
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 2, 13⟩ ⟨2027, 3, 16⟩ = .ja ∧
    unterpaechterRueckstandUeberFrist .abgb903 beispielKalender ⟨2027, 2, 13⟩ ⟨2027, 3, 14⟩ = .ja := by
  decide

/-- **§ 12 Abs 2 lit a gegen § 6 Abs 2 lit d:** Dauert der Rückstand eines Generalpächters länger als drei Monate, dann bei
    gleicher Mahnung der eines Unterpächters erst recht länger als einen Monat; die Umkehrung gilt nicht. Hier als Beispiel für den Gegensatz (der
    Satz für jedes Datum ist nicht bewiesen). -/
theorem rueckstandsfrist_beispiele :
    generalpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .ja ∧
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .ja ∧
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ = .ja ∧
    generalpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide

/-- § 7 Abs 5 und § 12 Abs 6: Die Kündigung ist aufzuheben (`ja`), wenn sie nur auf den Zahlungsrückstand gestützt ist, der
    geschuldete Betrag vor Schluss der Verhandlung erster Instanz gezahlt ist (bei § 7 Abs 5 auch durch die Unterpächter an Stelle
    des Generalpächters; `bezahltVorSchluss` fasst beides zusammen) und kein grobes Verschulden vorliegt. Feststehend
    schlägt offen: Fehlt eine der beiden Tatsachen, ist das Ergebnis `nein`, auch bei offenem Verschulden. -/
def kuendigungAufzuheben (nurRueckstandsgrund bezahltVorSchluss : Bool) (grobesVerschulden : Wertung) : Wertung :=
  if nurRueckstandsgrund && bezahltVorSchluss then Wertung.nicht grobesVerschulden else Wertung.nein

/-- Nicht-Leerheit und Grenzen: alle drei Ausgänge. -/
theorem aufzuheben_ausgaenge :
    kuendigungAufzuheben true true .nein = .ja ∧ kuendigungAufzuheben true true .ja = .nein ∧
    kuendigungAufzuheben true true .offen = .offen ∧ kuendigungAufzuheben false true .offen = .nein ∧
    kuendigungAufzuheben true false .offen = .nein := by
  decide

/-- **§ 7 Abs 5 Satz 1 „nur aus dem Grunde“:** Stützt sich die Kündigung auch auf einen anderen Grund oder ist nicht vor Schluss
    der Verhandlung gezahlt, wird sie nicht auf diesem Weg aufgehoben, was immer über das Verschulden gewertet wird. -/
theorem aufzuheben_nur_bei_einzigem_grund (nur bezahlt : Bool) (w : Wertung) (h : (nur && bezahlt) = false) :
    kuendigungAufzuheben nur bezahlt w = .nein := by
  simp [kuendigungAufzuheben, h]

/-- Ein offenes grobes Verschulden macht das Ergebnis offen, wenn die beiden Tatsachen feststehen. -/
theorem aufzuheben_offen_bei_offenem_verschulden :
    kuendigungAufzuheben true true .offen = .offen := by
  decide

/-- Monotonie: Wird das Verschulden entschieden, bleibt ein schon bestimmtes Ergebnis gleich. -/
theorem aufzuheben_monoton (n b : Bool) {w w' : Wertung} (h : Verfeinert w w') :
    Verfeinert (kuendigungAufzuheben n b w) (kuendigungAufzuheben n b w') := by
  unfold kuendigungAufzuheben
  split
  · exact nicht_mono h
  · exact verfeinert_refl _

/-! ## Verfristung von Verhalten (§ 12 Abs 4) -/

/-- Die wichtigen Gründe des § 12 Abs 2 lit a bis e. -/
inductive UnterpachtGrund where
  /-- lit a: Zahlungsrückstand. -/
  | a
  /-- lit b: rücksichtsloses, anstößiges Verhalten. -/
  | b
  /-- lit c: strafbare Handlung gegen Eigentum, Sittlichkeit oder körperliche Sicherheit. -/
  | c
  /-- lit d: Nichtverwendung länger als ein Jahr oder Bewirtschaftungsmängel. -/
  | d
  /-- lit e: erwerbsmäßige Nutzung oder Verstoß gegen § 3 Abs 1 oder 3. -/
  | e
  deriving DecidableEq, Repr

/-- § 12 Abs 4: Das Verhalten am Tag `verhalten` kann bei lit b und c nicht mehr herangezogen werden (`ja`), wenn bei einer
    Kündigung am Stichtag mehr als ein halbes Jahr verstrichen ist: Der Stichtag liegt nach dem Ende der Frist von sechs Monaten
    (`fristEndeAb`; die Kündigung ist die Handlung vor Ablauf, darum rückt ein Ende an einem freien Tag nach der Regel `r`; Lesart wie
    in `rueckstandUeberFrist`). Bei den anderen Gründen gilt Abs 4 nicht (`nein`: nicht nach Abs 4 verfristet). -/
def verhaltenVerfristet (g : UnterpachtGrund) (r : Fristende.Regel) (k : Fristende.Fristkalender) (verhalten stichtag : Datum) :
    Wertung :=
  match g with
  | .b | .c => Wertung.nicht ((fristEndeAb r k verhalten 6).rechtzeitig stichtag.toTag)
  | .a | .d | .e => .nein

/-- **§ 12 Abs 4, beide Seiten der Grenze:** Verhalten am 15. Jänner 2027: am Donnerstag, 15. Juli noch nicht verfristet, am
    16. Juli verfristet. Verhalten am 10. Jänner 2027: Das halbe Jahr endet rechnerisch am Samstag, 10. Juli, und rückt auf Montag,
    12. Juli; am 12. Juli noch nicht verfristet, am 13. Juli verfristet. -/
theorem verfristung_grenze :
    verhaltenVerfristet .b .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = .nein ∧
    verhaltenVerfristet .b .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = .ja ∧
    verhaltenVerfristet .b .zivilrecht beispielKalender ⟨2027, 1, 10⟩ ⟨2027, 7, 12⟩ = .nein ∧
    verhaltenVerfristet .c .zivilrecht beispielKalender ⟨2027, 1, 10⟩ ⟨2027, 7, 13⟩ = .ja := by
  decide

/-- **§ 12 Abs 4 „lit. b und c“:** Bei lit a, d und e ist nichts nach Abs 4 verfristet (nicht einmal offen), wie spät auch immer. -/
theorem verfristung_nur_b_und_c (g : UnterpachtGrund) (r : Fristende.Regel) (k : Fristende.Fristkalender) (v s : Datum)
    (h : verhaltenVerfristet g r k v s ≠ .nein) : g = .b ∨ g = .c := by
  cases g <;> simp_all [verhaltenVerfristet]

/-! ## Tod des Unterpächters (§ 15) -/

/-- § 15 Abs 1: Die Bereitschaft zum Eintritt ist binnen zwei Monaten nach dem Tod erklärt: rechnerisches Ende mit dem gleichen
    Kalendertag (Klemmregel), ein Ende an einem freien Tag rückt nach der Regel `r` (`fristEndeAb`; im Zivilrecht Art 5 EuFrÜb).
    `offen` nur, wenn das Ende auf einen Karfreitag fällt und dessen Notifikation offen ist. Eine vertraglich längere Frist
    (RS0112512) und die Form der Erklärung sind nicht modelliert. -/
def eintrittsErklaerungRechtzeitig (r : Fristende.Regel) (k : Fristende.Fristkalender) (tod erklaerung : Datum) : Wertung :=
  (fristEndeAb r k tod 2).rechtzeitig erklaerung.toTag

/-- **§ 15 Abs 1, beide Seiten der Grenze:** Tod am 15. Jänner 2027: Erklärung am Montag, 15. März rechtzeitig, am 16. März
    nicht mehr. Tod am 31. Dezember 2026: Die zwei Monate enden rechnerisch am Sonntag, 28. Februar 2027 (Klemmregel), und rücken
    auf Montag, 1. März; am 2. März ist es zu spät. Tod am 15. März 2027: Das Ende rückt vom Samstag, 15. Mai über Sonntag und
    Pfingstmontag auf Dienstag, 18. Mai; am 19. Mai ist es zu spät. -/
theorem eintritt_grenzen :
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = .nein ∧
    Datum.plusMonate ⟨2026, 12, 31⟩ 2 = ⟨2027, 2, 28⟩ ∧
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2026, 12, 31⟩ ⟨2027, 3, 2⟩ = .nein ∧
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2027, 3, 15⟩ ⟨2027, 5, 18⟩ = .ja ∧
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2027, 3, 15⟩ ⟨2027, 5, 19⟩ = .nein := by
  decide

/-- Die Beziehung eines Bewerbers zum Verstorbenen (§ 15 Abs 1 Satz 1). -/
inductive Beziehung where
  /-- Ehegatte. -/
  | ehegatte
  /-- Kind. -/
  | kind
  /-- Enkelkind: nach RS0126069 vom Begriff „Kinder der Verstorbenen“ erfasst. -/
  | enkel
  /-- Wahlkind (Lesart: wie ein Kind behandelt, siehe Dateikopf). -/
  | wahlkind
  /-- Verwandter in gerader Linie (außer Kindern und Enkelkindern). -/
  | verwandter
  /-- Andere Person, die in den letzten fünf Jahren an der Bewirtschaftung maßgeblich mitgewirkt hat. -/
  | mitwirkender
  deriving DecidableEq, Repr

/-- Ein Bewerber um den Eintritt, der die Bereitschaft rechtzeitig erklärt hat und zu den Eintrittsberechtigten gehört
    (die Berechtigung ist Eingabe: Der Aufrufer nimmt nur Eintrittsberechtigte auf). -/
structure Bewerber where
  /-- Beziehung zum Verstorbenen. -/
  beziehung : Beziehung
  /-- Der Bewerber hat den Kleingarten bewirtschaftet (RS0126069: in den letzten fünf Jahren maßgeblich). -/
  hatBewirtschaftet : Bool
  deriving DecidableEq, Repr

/-- Der Bewerber gehört zur ersten Gruppe: Ehegatte oder Kind (mit Enkelkindern nach RS0126069); ein Wahlkind nur, wenn
    `wahlkindAlsKind` (Lesart, siehe Kopf). -/
def Bewerber.ersteGruppeMit (wahlkindAlsKind : Bool) (b : Bewerber) : Bool :=
  match b.beziehung with
  | .ehegatte | .kind | .enkel => true
  | .wahlkind => wahlkindAlsKind
  | .verwandter | .mitwirkender => false

/-- Die erste Gruppe nach der Lesart des Modells: Wahlkinder wie Kinder (siehe Kopf; die andere Lesart: `ersteGruppeMit false`). -/
def Bewerber.ersteGruppe (b : Bewerber) : Bool := b.ersteGruppeMit true

/-- § 15 Abs 1 Satz 3 mit RS0126069: Rang beim Eintritt. Ehegatte und Kinder haben den Vorzug vor den anderen
    Eintrittsberechtigten (2 vor 0); innerhalb jeder der beiden Gruppen gehen die vor, die den Kleingarten bewirtschaftet haben
    (je 1 mehr). RS0126069: »Auch innerhalb der ersten Gruppe der potentiell Eintrittsberechtigten gehen Personen (Ehegatte, Kinder),
    die den Kleingarten in den letzten fünf Jahren maßgeblich bewirtschaftet haben, den übrigen vor.« -/
def Bewerber.rangMit (wahlkindAlsKind : Bool) (b : Bewerber) : Nat :=
  (if b.ersteGruppeMit wahlkindAlsKind then 2 else 0) + (if b.hatBewirtschaftet then 1 else 0)

/-- Der Rang nach der Lesart des Modells (Wahlkinder wie Kinder). -/
def Bewerber.rang (b : Bewerber) : Nat := b.rangMit true

/-- Die Bewerber mit dem höchsten Rang unter der Lesart `wahlkindAlsKind`. -/
def inBetrachtMit (wahlkindAlsKind : Bool) (bs : List Bewerber) : List Bewerber :=
  bs.filter (fun b => bs.all (fun c => c.rangMit wahlkindAlsKind ≤ b.rangMit wahlkindAlsKind))

/-- **Die Lesarten zum Wahlkind unterscheiden sich** (§ 15 Abs 1 Satz 1 nennt Wahlkinder, Satz 3 beim Vorzug nur ‚die Kinder‘): Bewerben sich
    ein Wahlkind, das den Garten nicht bewirtschaftet hat, und ein Mitwirkender, der es getan hat, kommt mit Gleichstellung nur das
    Wahlkind in Betracht, ohne sie nur der Mitwirkende. -/
theorem wahlkind_lesarten :
    inBetrachtMit true [⟨.wahlkind, false⟩, ⟨.mitwirkender, true⟩] = [⟨.wahlkind, false⟩] ∧
    inBetrachtMit false [⟨.wahlkind, false⟩, ⟨.mitwirkender, true⟩] = [⟨.mitwirkender, true⟩] := by
  decide

/-- § 15 Abs 1: Die Bewerber, die nach den Vorrangregeln in Betracht kommen: die mit dem höchsten Rang. Unter ihnen
    entscheidet der Generalpächter nach seiner Wahl (nicht modelliert). -/
def inBetracht (bs : List Bewerber) : List Bewerber :=
  bs.filter (fun b => bs.all (fun c => c.rang ≤ b.rang))

/-- Kein Bewerber, der in Betracht kommt, hat einen niedrigeren Rang als irgendein anderer Bewerber. -/
theorem inBetracht_maximal (bs : List Bewerber) (b : Bewerber) (hb : b ∈ inBetracht bs) (c : Bewerber) (hc : c ∈ bs) :
    c.rang ≤ b.rang := by
  unfold inBetracht at hb
  rw [List.mem_filter] at hb
  have := hb.2
  rw [List.all_eq_true] at this
  exact of_decide_eq_true (this c hc)

/-- Der Rang liegt in der ersten Gruppe bei mindestens 2, sonst bei höchstens 1. -/
theorem rang_gruppe (b : Bewerber) : (b.ersteGruppe = true ↔ 2 ≤ b.rang) := by
  unfold Bewerber.rang Bewerber.rangMit Bewerber.ersteGruppe
  cases b.ersteGruppeMit true <;> cases b.hatBewirtschaftet <;> simp

/-- **§ 15 Abs 1 Satz 3** (Vorrang, falls keine Einigung zustande kommt): Ist unter den Bewerbern ein Ehegatte oder ein Kind
    (mit Enkelkind und, nach der Lesart, Wahlkind), kommt kein Bewerber außerhalb dieser Gruppe in Betracht. -/
theorem ehegatte_und_kinder_verdraengen_andere (bs : List Bewerber) (c : Bewerber) (hc : c ∈ bs)
    (hk : c.ersteGruppe = true) (b : Bewerber) (hb : b ∈ inBetracht bs) : b.ersteGruppe = true := by
  have h := inBetracht_maximal bs b hb c hc
  have hc2 := (rang_gruppe c).mp hk
  exact (rang_gruppe b).mpr (Nat.le_trans hc2 h)

/-- Anwendung von `ehegatte_und_kinder_verdraengen_andere`: Bewerben sich ein Mitwirkender, der bewirtschaftet hat, und ein
    Enkelkind, das es nicht getan hat, kommt nur jemand aus der ersten Gruppe in Betracht. -/
example (b : Bewerber) (hb : b ∈ inBetracht [⟨.mitwirkender, true⟩, ⟨.enkel, false⟩]) : b.ersteGruppe = true :=
  ehegatte_und_kinder_verdraengen_andere _ ⟨.enkel, false⟩ (by decide) rfl b hb

/-- **RS0126069** (Beispiele, Nicht-Leerheit): Ein Kind, das den Kleingarten bewirtschaftet hat, geht dem Ehegatten vor, der es
    nicht getan hat; ein Enkelkind gehört zur ersten Gruppe und geht dem Mitwirkenden vor; haben Ehegatte und Kind beide
    bewirtschaftet, kommen beide in Betracht; ohne Ehegatten und Kinder geht der Mitwirkende, der bewirtschaftet hat, dem
    Verwandten vor, der es nicht getan hat. -/
theorem in_betracht_beispiele :
    inBetracht [⟨.ehegatte, false⟩, ⟨.kind, true⟩] = [⟨.kind, true⟩] ∧
    inBetracht [⟨.enkel, false⟩, ⟨.mitwirkender, true⟩] = [⟨.enkel, false⟩] ∧
    inBetracht [⟨.ehegatte, true⟩, ⟨.kind, true⟩] = [⟨.ehegatte, true⟩, ⟨.kind, true⟩] ∧
    inBetracht [⟨.verwandter, false⟩, ⟨.mitwirkender, true⟩] = [⟨.mitwirkender, true⟩] := by
  decide

/-- § 15 Abs 3: Wer selbst oder dessen Ehegatte einen Kleingarten im selben Bundesland innehat (oder Eigentümer eines Kleingartens
    ist: „dies gilt auch für den Eigentümer eines Kleingartens“, Parameter `eigentuemer`), „kann in den Vertrag nur eintreten, wenn“
    er den bisherigen Kleingarten zuvor aufgegeben hat. `true` heißt nur: **Abs 3 steht dem Eintritt nicht entgegen** („nur …
    wenn“ ist eine notwendige Bedingung; ob der Eintritt gelingt, hängt von Abs 1 ab). -/
def eintrittNachAbs3NichtGesperrt (selbstOderEhegatteInhaber eigentuemer bisherigenAufgegeben : Bool) : Bool :=
  !(selbstOderEhegatteInhaber || eigentuemer) || bisherigenAufgegeben

/-- Beide Seiten: ohne Bestand nicht gesperrt; mit Bestand (Inhaber oder Eigentümer) nur nach Aufgabe nicht gesperrt. -/
theorem eintritt_abs3 :
    eintrittNachAbs3NichtGesperrt false false false = true ∧ eintrittNachAbs3NichtGesperrt true false false = false ∧
    eintrittNachAbs3NichtGesperrt true false true = true ∧ eintrittNachAbs3NichtGesperrt false true false = false := by
  decide

/-! ## Dienstverhältnis (§ 17) -/

/-- § 17 Satz 2 und 3: Das Pachtverhältnis erlischt mit Ende des Dienstverhältnisses, wenn dieses zwischen dem 1. April und dem
    30. November (beide Tage eingeschlossen) endet, erst am 30. November des laufenden Kalenderjahres. -/
def pachtendeNachDienstende (ende : Datum) : Datum :=
  if Datum.le ⟨ende.jahr, 4, 1⟩ ende && Datum.le ende ⟨ende.jahr, 11, 30⟩ then ⟨ende.jahr, 11, 30⟩ else ende

/-- Das Pachtverhältnis erlischt nie vor dem Ende des Dienstverhältnisses. -/
theorem pachtende_nicht_frueher (ende : Datum) : Datum.le ende (pachtendeNachDienstende ende) = true := by
  unfold pachtendeNachDienstende
  split
  · rename_i h
    simp only [Bool.and_eq_true] at h
    exact h.2
  · simp [Datum.le]

/-- **§ 17, beide Seiten der Grenzen:** Dienstende am 31. März → Pachtende am 31. März; am 1. April → 30. November; am
    30. November → 30. November; am 1. Dezember → 1. Dezember. -/
theorem pachtende_grenzen :
    pachtendeNachDienstende ⟨2027, 3, 31⟩ = ⟨2027, 3, 31⟩ ∧ pachtendeNachDienstende ⟨2027, 4, 1⟩ = ⟨2027, 11, 30⟩ ∧
    pachtendeNachDienstende ⟨2027, 11, 30⟩ = ⟨2027, 11, 30⟩ ∧ pachtendeNachDienstende ⟨2027, 12, 1⟩ = ⟨2027, 12, 1⟩ := by
  decide

end AustrianLawLean.KlGG.Kuendigung
