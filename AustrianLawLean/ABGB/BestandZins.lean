import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Lasten, Zins, Pfandrecht und Vorauszahlung im Bestandvertrag (§§ 1099 bis 1103 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), im Fünf u. zwanzigsten Hauptstück: § 1099 (`NOR12018828`, Überschrift „Lasten“), § 1100 (`NOR40148658`, Überschrift „Zins“), § 1101 (`NOR12018830`), § 1102 (`NOR12018831`), § 1103 (`NOR12018832`, Überschrift „Zins in Früchten“). Zum Bestandvertrag und zum Preis siehe `ABGB.Bestandvertrag`.

Zitate:
* **§ 1099 ABGB:** „Bey Vermiethungen trägt alle Lasten und Abgaben der Vermiether. Bey eigentlichen Pachtungen, wenn sie in Pausch und Bogen geschehen, übernimmt der Pächter mit Ausschluß der eingetragenen Hypothecar-Lasten, alle übrige; wird aber die Pachtung nach einem Anschlage geschlossen, so trägt er jene Lasten, welche von dem Ertrage abgezogen worden sind, oder bloß von den Früchten, und nicht von dem Grunde selbst entrichtet werden müssen.“
* **§ 1100 ABGB:** „Ist nichts anderes vereinbart oder ortsüblich, so ist der Zins, wenn eine Sache auf ein oder mehrere Jahre in Bestand genommen wird, halbjährlich, bei einer kürzeren Bestandzeit hingegen nach Verlauf derselben zu entrichten. Bei der Raummiete ist der Zins monatlich, und zwar jeweils am Fünften des Monats, zu entrichten.“
* **§ 1101 ABGB:** „(1) Zur Sicherstellung des Bestandzinses hat der Vermieter einer unbeweglichen Sache das Pfandrecht an den eingebrachten, dem Mieter oder seinen mit ihm in gemeinschaftlichem Haushalte lebenden Familienmitgliedern gehörigen Einrichtungsstücken und Fahrnissen, soweit sie nicht der Pfändung entzogen sind. Das Pfandrecht erlischt, wenn die Gegenstände vor ihrer pfandweisen Beschreibung entfernt werden, es sei denn, daß dies infolge einer gerichtlichen Verfügung geschieht und der Vermieter binnen drei Tagen nach dem Vollzuge sein Recht bei Gericht anmeldet. (2) Zieht der Mieter aus oder werden Sachen verschleppt, ohne daß der Zins entrichtet oder sichergestellt ist, so kann der Vermieter die Sachen auf eigene Gefahr zurückbehalten, doch muß er binnen drei Tagen um die pfandweise Beschreibung ansuchen oder die Sachen herausgeben. (3) Dem Verpächter eines Grundstückes steht in gleichem Umfange und mit gleicher Wirkung das Pfandrecht an dem auf dem Pachtgute vorhandenen Vieh und den Wirtschaftsgerätschaften und den darauf noch befindlichen Früchten zu.“
* **§ 1102 ABGB:** „Der Bestandgeber kann sich zwar die Vorausbezahlung des Bestandzinses bedingen. Hat aber der Bestandnehmer mehr als eine Fristzahlung voraus geleistet, so kann er dieselbe einem später eingetragenen Gläubiger oder neuen Eigentümer nur dann entgegensetzen, wenn sie in dem öffentlichen Buch ersichtlich gemacht ist.“
* **§ 1103 ABGB:** „Wenn der Eigenthümer sein Gut mit der Bedingung überläßt, daß der Uebernehmer die Wirthschaft betreiben, und dem Uebergeber einen auf die ganze Nutzung sich beziehenden Theil, z. B. ein Drittheil oder die Hälfte der Früchte geben solle; so entsteht kein Pacht-, sondern ein Gesellschaftsvertrag, welcher nach den darüber aufgestellten Regeln beurtheilet wird.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz und mit Text: `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`, je Norm die ersten zehn Treffer gelesen. Trefferzahlen: § 1099: 4, § 1100: 69, § 1101: 82, § 1102: 21, § 1103: 2. Nicht abgefragt: alle übrigen Treffer (bei §§ 1100 bis 1102 die Mehrheit), VwGH und VfGH.
* **§ 1099, OGH RS0018019** (`ECLI:AT:OGH0002:1979:RS0018019`, 5 Entscheidungen, zuletzt 2025): § 1099 Satz 1 sei außerhalb der besonderen Zinsbildungsvorschriften nachgiebiges Recht, habe aber zur Folge, dass abbedingende Vereinbarungen streng auszulegen sind. **RS0123383** (`ECLI:AT:OGH0002:2008:RS0123383`, 7 Entscheidungen, zuletzt 2025): Außerhalb des Vollanwendungsbereichs des MRG bestimme sich die Pflicht des Mieters zur Tragung der Betriebskosten nach der Vereinbarung; regle sie die Kosten nicht ausdrücklich, seien in der Regel die im MRG aufgezählten Betriebskosten gemeint. **RS0017774**, **RS0024610**: nicht modelliert.
* **§ 1100, OGH RS0020426** (`ECLI:AT:OGH0002:1991:RS0020426`, 7 Entscheidungen, zuletzt 2026): Eine Mietzinsvereinbarung entspreche dem Bestimmtheitserfordernis jedenfalls, wenn der künftige Mietzins objektiv bestimmbar ist. **RS0017328** (`ECLI:AT:OGH0002:1957:RS0017328`, 7 Entscheidungen, zuletzt 2025): Bestandnehmer, denen jedem der Gebrauch der ganzen Sache zusteht, seien nach der Verkehrssitte zur Zahlung des Zinses solidarisch verpflichtet. **RS0020682** (`ECLI:AT:OGH0002:1965:RS0020682`, 16 Entscheidungen, zuletzt 2025): Der Zins müsse nicht in wiederkehrenden Leistungen bestehen. Weitere: **RS0020631**, **RS0020394**, **RS0020697**, **RS0014329**, **RS0020664**, **RS0020589**, **RS0038607**: zum Zustandekommen und zum Entgelt, nicht modelliert (siehe `ABGB.Bestandvertrag`). Zur Fälligkeit des Zinses (Halbjahr, Fünfter des Monats) enthält keiner der gelesenen Rechtssätze eine Aussage.
* **§ 1101, OGH RS0020616** (`ECLI:AT:OGH0002:1985:RS0020616`, 5 Entscheidungen, zuletzt 2012): Das Pfandrecht sichere nicht nur die bei Erhebung der Zinsklage bereits fälligen, sondern auch die noch nicht fälligen Zinse für die restliche Bestandzeit. **RS0020610** (`ECLI:AT:OGH0002:1980:RS0020610`, 2 Entscheidungen, zuletzt 2012): Die pfandweise Beschreibung sichere das Pfandrecht, gebe aber kein Befriedigungsrecht; dazu bedürfe es einer exekutiven Pfändung. **RS0037834** (`ECLI:AT:OGH0002:1974:RS0037834`, 14 Entscheidungen, zuletzt 2018): Für die pfandweise Beschreibung gelten die Vorschriften der EO über die Einstweilige Verfügung. **RS0005217** (`ECLI:AT:OGH0002:1980:RS0005217`, 2 Entscheidungen, zuletzt 2007): Die pfandweise Beschreibung setze die Einbringung einer Mietzinsklage voraus. **RS0020651**, **RS0001917**, **RS0122363** (Konkurs), **RS0116015** (Zwangsverwalter), **RS0020413** (Abbauverträge), **RS0005602**: nicht modelliert.
* **§ 1102, OGH RS0020745** (`ECLI:AT:OGH0002:1966:RS0020745`, 6 Entscheidungen, zuletzt 2005): Eine Mietzinsvorauszahlung an den früheren Eigentümer müsse der Erwerber nur gegen sich gelten lassen, wenn er sie kannte; fahrlässige Unkenntnis genüge nicht. **RS0020767** (`ECLI:AT:OGH0002:1971:RS0020767`, 5 Entscheidungen, zuletzt 2005): Auch nicht angemerkte Vorauszahlungen muss der Käufer gegen sich gelten lassen, wenn er bei Vertragsabschluss davon Kenntnis hatte oder nach dem ihm bekannten Sachverhalt ohne weitwendige Erhebungen kein Zweifel aufkommen konnte. **RS0020713** (`ECLI:AT:OGH0002:1993:RS0020713`, 2 Entscheidungen, zuletzt 1998): Die Ersichtlichmachung der Vorauszahlung setze die vorausgehende oder zumindest gleichzeitige Verbücherung des Bestandrechtes voraus. **RS0020728** (`ECLI:AT:OGH0002:1971:RS0020728`, 3 Entscheidungen, zuletzt 2006): § 1102 gelte für alle Rechtsgeschäfte, durch die die Zinszahlungspflicht aufgehoben wurde, also auch für Aufrechnung, Erlass und Vergleich. **RS0020763**, **RS0002657**, **RS0024876**, **RS0002665**, **RS0002596**, **RS0111248** (Zwangsverwaltung, Abtretung): nicht modelliert.
* **§ 1103, OGH RS0024880** (`ECLI:AT:OGH0002:1953:RS0024880`, 1 Entscheidung, 1953): Die Teilmiete (Überlassung von Geschäftsräumen zum Betrieb eines Erwerbsunternehmens gegen einen Bruchteil der Erträgnisse) unterliege den Regeln des Bestandvertrages. **RS0024881** (`ECLI:AT:OGH0002:1956:RS0024881`, 1 Entscheidung, 1956): Wegen des Interesses des Verpächters am Erträgnis sei eine weitgehende Betriebspflicht des Pächters anzunehmen.

## Spannungen

### § 1102: Die Vorauszahlung wirkt auch gegen den Erwerber, der sie kannte
**Art:** Ergänzung

**Wortlaut:** § 1102 „Hat aber der Bestandnehmer mehr als eine Fristzahlung voraus geleistet, so kann er dieselbe einem später eingetragenen Gläubiger oder neuen Eigentümer nur dann entgegensetzen, wenn sie in dem öffentlichen Buch ersichtlich gemacht ist.“ (`NOR12018831`)

**Rechtsprechung:** OGH RS0020745: Der Erwerber müsse eine Vorauszahlung an den früheren Eigentümer »nur gegen sich gelten lassen, wenn er sie kannte; fahrlässige Unkenntnis genügt nicht«. RS0020767: Auch nicht angemerkte Vorauszahlungen müsse der Käufer gegen sich gelten lassen, wenn er sie bei Vertragsabschluss kannte oder nach dem ihm bekannt gewordenen Sachverhalt ohne weitwendige Erhebungen kein Zweifel aufkommen konnte.

**Modell:** Zwei Lesarten (`LesartKenntnis`, `entgegenhaltbar1102`): Nach dem Wortlaut kann der Bestandnehmer die Vorauszahlung über eine Fristzahlung hinaus dem neuen Eigentümer nur entgegensetzen, wenn sie ersichtlich gemacht ist; nach der Rechtsprechung auch, wenn der Erwerber sie kannte. Sie weichen nur ab, wenn mehr als eine Fristzahlung vorausgeleistet wurde, sie nicht ersichtlich ist und der Erwerber Kenntnis hatte (`lesarten_kenntnis_weichen_nur_ab`).

**Wortlautfragen** (nicht als Spannung geführt, weil Wortlaut und Rechtsprechung nicht belegt auseinandergehen):
* § 1099 nennt als Folge der „eingetragenen Hypothecar-Lasten“ nur den Ausschluss aus der Pächterlast bei Pausch und Bogen; wer sie trägt, sagt der Satz nicht. Das Modell lässt diese Frage offen (`traegtBestandnehmer1099`, Ergebnis `nein` heißt nur, dass § 1099 sie dem Pächter nicht auferlegt). Ebenso sagt § 1099 nichts zu den Lasten, die bei der Pacht nach Anschlag weder abgezogen noch bloß von den Früchten zu entrichten sind: Ergebnis `offen`.
* § 1100 Satz 2 („Bei der Raummiete …“) trägt den Vorbehalt „Ist nichts anderes vereinbart oder ortsüblich“ nicht selbst. Ob der Vorbehalt auch Satz 2 erfasst, sagt der Wortlaut nicht; kein gelesener Rechtssatz entscheidet es. Das Modell führt beide Lesarten (`LesartVorbehalt`, `zahlungsweise1100`, `lesarten_vorbehalt_weichen_nur_ab`).
* § 1100: Bei einer Raummiete auf ein oder mehrere Jahre scheinen Satz 1 (halbjährlich) und Satz 2 (monatlich am Fünften) auseinanderzugehen; das Modell lässt für die Raummiete Satz 2 vorgehen (Annahme 4).
* § 1100 „am Fünften des Monats“: ob die Zahlung am Fünften selbst noch rechtzeitig ist, sagt der Wortlaut nicht; das Modell zählt den Fünften noch dazu (Annahme 5, `rechtzeitig1100`).
* § 1100 „auf ein oder mehrere Jahre“: Das Modell liest dies als Bestandzeit von mindestens zwölf Monaten (Annahme 3).
* § 1101 Abs 1: „binnen drei Tagen nach dem Vollzuge“: Tagesfrist nach § 902 Abs 1 ABGB, der Tag des Vollzugs zählt nicht mit; der dritte Tag danach gehört noch zur Frist (Annahme 6).
* § 1101 Abs 3: „in gleichem Umfange und mit gleicher Wirkung“: Ob damit auch das Erlöschen nach Abs 1 Satz 2 und die Zurückbehaltung nach Abs 2 für den Verpächter gelten, sagt der Wortlaut nicht; das Modell führt nur den Kreis der Pfandsachen (`verpaechterPfandsache1101`).
* § 1102: „dieselbe“ meint die Vorauszahlung; ob sie ganz oder nur der Teil über eine Fristzahlung hinaus unwirksam ist, sagt der Wortlaut nicht. Das Modell führt beide Lesarten (`LesartUmfang`, `entgegenhaltbareFristzahlungen1102`, `lesarten_umfang_weichen_nur_ab`).
* § 1102 „in dem öffentlichen Buch ersichtlich gemacht“: Nach RS0020713 setzt dies die vorausgehende oder gleichzeitige Verbücherung des Bestandrechts voraus; das Modell bildet das ab (`ersichtlich1102`).
* § 1103: „einen auf die ganze Nutzung sich beziehenden Theil“ ist ein Wertungsmerkmal; das Modell nimmt es als Wertung und Eingabe.

## Befunde

* **§ 1099: Bei der Miete trägt der Vermieter alle Lasten, bei der Pacht in Pausch und Bogen der Pächter alle außer den eingetragenen Hypothekarlasten (`miete_keine_last_beim_mieter`, `pausch_alle_ausser_hypothek`, `anschlag_nur_abgezogene`).**
* **§ 1100: Zins halbjährlich bei Bestandzeit ab einem Jahr, nach Verlauf bei kürzerer, bei der Raummiete monatlich am Fünften (`zahlungsweise_beispiele`, `zahlungsweise_grenze_zwoelf_monate`, `rechtzeitig_am_fuenften`, `verspaetet_nach_fuenftem`).**
* **§ 1101: Pfandrecht des Vermieters an den eingebrachten pfändbaren Sachen des Mieters und seiner Familienangehörigen im Haushalt; Erlöschen bei Entfernung vor der Beschreibung, außer bei gerichtlicher Verfügung und Anmeldung binnen drei Tagen; Zurückbehaltung auf eigene Gefahr mit Frist von drei Tagen (`pfandrecht_gdw`, `erlischt_bei_entfernung`, `anmeldung_am_dritten_tag`, `anmeldung_am_vierten_tag`, `zurueckbehaltung_beispiele`, `verpaechter_pfandsachen`).**
* **§ 1102: Mehr als eine Fristzahlung im Voraus: dem neuen Eigentümer nur entgegensetzbar, wenn ersichtlich gemacht (`entgegenhaltbar_wortlaut`, `eine_fristzahlung_immer`, `fristzahlungen_beispiele`).**
* **§ 1103: Überlassung gegen einen Anteil an der ganzen Nutzung bei Betrieb durch den Übernehmer: Gesellschaftsvertrag, nicht Pacht (`gesellschaft_gdw`, `gesellschaft_beispiele`).**
* **Spannungen und Lesarten:** `lesarten_kenntnis_weichen_nur_ab`, `lesarten_vorbehalt_weichen_nur_ab`, `lesarten_umfang_weichen_nur_ab`.

**Annahmen:** (1) Beträge kommen nicht vor; Tage sind gültige Kalendertage; Fristzahlungen werden gezählt. (2) Ob eine Last abgezogen wurde, ob der Vermieter einer unbeweglichen Sache ist, ob die Sache gepfändet werden darf, ob ein Teil auf die ganze Nutzung geht, sind Tatsachen oder Wertungen und Eingaben; Wertungen sind `ja`, `nein`, `offen`. (3) „Auf ein oder mehrere Jahre“ heißt mindestens zwölf Monate; die kürzere Bestandzeit ist der Rest. (4) Bei der Raummiete geht § 1100 Satz 2 dem Satz 1 vor. (5) Die Zahlung am Fünften des Monats ist noch rechtzeitig. (6) „Binnen drei Tagen nach dem Vollzuge“ endet am dritten Tag nach dem Vollzug (§ 902 Abs 1 ABGB, der Tag des Ereignisses zählt nicht), der letzte Tag gehört noch zur Frist. Ein Fristablauf an einem Samstag, Sonntag oder Feiertag ist nicht modelliert (siehe `Grundlagen.Fristende`). (7) Die Vorauszahlung über eine Fristzahlung hinaus ist nur zu zählen: wie viele Fristzahlungen im Voraus geleistet wurden, ist Eingabe. (8) `nein` einer Wertung zu einem Satz heißt nur, dass die Vorschrift die Rechtsfolge nicht anordnet.

## Nicht modelliert

* § 1099: Die Abgrenzung der Lasten im Einzelnen (Betriebskosten RS0123383; MRG), die strenge Auslegung abweichender Vereinbarungen (RS0018019), die nachgiebige Natur des Satzes 1 außerhalb der Zinsbildungsvorschriften.
* § 1100: Die Höhe und Bestimmtheit des Zinses (RS0020426, siehe `ABGB.Bestandvertrag`), die solidarische Haftung mehrerer Bestandnehmer (RS0017328), die Ortsüblichkeit (Tatfrage), die Termine der halbjährlichen Zahlung (der Wortlaut nennt keine).
* § 1101: Die pfandweise Beschreibung und das Verfahren (RS0037834, RS0005217, RS0020610), der Umfang der gesicherten Zinse (RS0020616), das Pfandrecht im Konkurs und in der Zwangsverwaltung (RS0020651, RS0001917, RS0122363, RS0116015), Abbauverträge (RS0020413), die Pfändbarkeit im Einzelnen (EO).
* § 1102: Die Folge für Aufrechnung, Erlass und Vergleich (RS0020728), die Abtretung der Zinsforderung (RS0020713, RS0002657, RS0020763), die Zwangsverwaltung (RS0024876, RS0002665, RS0002596, RS0111248), die Höhe der Vorauszahlung.
* § 1103: Die Folgen des Gesellschaftsvertrags (Regeln über die Gesellschaft), die Teilmiete (RS0024880), die Betriebspflicht (RS0024881).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1099 bis 1103 ABGB, OGH RS0018019, RS0020745, RS0020767 | `miete_keine_last_beim_mieter`, `pausch_alle_ausser_hypothek`, `anschlag_nur_abgezogene`, `zahlungsweise_grenze_zwoelf_monate`, `raummiete_monatlich`

namespace AustrianLawLean.ABGB.BestandZins

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Lasten (§ 1099) -/

/-- Art des Bestandvertrags für die Lastentragung nach § 1099. -/
inductive Lastvertrag where
  /-- Vermietung. -/
  | miete
  /-- Eigentliche Pachtung in Pausch und Bogen. -/
  | pachtPauschal
  /-- Pachtung nach einem Anschlag. -/
  | pachtNachAnschlag
  deriving DecidableEq, Repr

/-- Art der Last oder Abgabe. -/
inductive Lastart where
  /-- Eingetragene Hypothekarlast. -/
  | eingetrageneHypothek
  /-- Eine Last, die vom Ertrag abgezogen wurde oder bloß von den Früchten und nicht vom Grund selbst zu entrichten ist. -/
  | vomErtragOderNurFruechte
  /-- Jede sonstige Last oder Abgabe. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 1099: Trägt der Bestandnehmer die Last? `ja`: § 1099 weist sie ihm zu; `nein`: § 1099 weist sie ihm nicht zu (bei der Miete trägt sie der Vermieter; bei der Pausch-Pacht fallen die eingetragenen Hypothekarlasten aus); `offen`: § 1099 regelt die Frage nicht (Pacht nach Anschlag, Last außerhalb der genannten). -/
def traegtBestandnehmer1099 (v : Lastvertrag) (l : Lastart) : Wertung :=
  match v, l with
  | .miete, _ => .nein
  | .pachtPauschal, .eingetrageneHypothek => .nein
  | .pachtPauschal, _ => .ja
  | .pachtNachAnschlag, .vomErtragOderNurFruechte => .ja
  | .pachtNachAnschlag, _ => .offen

/-- **Befund (§ 1099 Satz 1):** Bei der Vermietung trägt der Mieter keine Last. -/
theorem miete_keine_last_beim_mieter (l : Lastart) : traegtBestandnehmer1099 .miete l = .nein := by
  cases l <;> decide

/-- **Befund (§ 1099 Satz 2):** Bei der Pacht in Pausch und Bogen trägt der Pächter alle übrigen Lasten, nicht die eingetragenen Hypothekarlasten. -/
theorem pausch_alle_ausser_hypothek :
    traegtBestandnehmer1099 .pachtPauschal .eingetrageneHypothek = .nein ∧
    traegtBestandnehmer1099 .pachtPauschal .vomErtragOderNurFruechte = .ja ∧
    traegtBestandnehmer1099 .pachtPauschal .sonstige = .ja := by
  decide

/-- **Befund (§ 1099 Satz 2):** Bei der Pacht nach Anschlag trägt der Pächter die abgezogenen oder bloß von den Früchten zu entrichtenden Lasten; für die übrigen sagt § 1099 nichts. -/
theorem anschlag_nur_abgezogene :
    traegtBestandnehmer1099 .pachtNachAnschlag .vomErtragOderNurFruechte = .ja ∧
    traegtBestandnehmer1099 .pachtNachAnschlag .eingetrageneHypothek = .offen ∧
    traegtBestandnehmer1099 .pachtNachAnschlag .sonstige = .offen := by
  decide

/-! ## Zahlungsweise des Zinses (§ 1100) -/

/-- Wann ist der Zins zu entrichten, wenn nichts anderes vereinbart oder ortsüblich ist? -/
inductive Zahlungsweise where
  /-- Halbjährlich. -/
  | halbjaehrlich
  /-- Nach Verlauf der (kürzeren) Bestandzeit. -/
  | nachVerlaufBestandzeit
  /-- Monatlich, jeweils am Fünften des Monats (Raummiete). -/
  | monatlichAmFuenften
  /-- Es gilt die Vereinbarung oder die Ortsüblichkeit. -/
  | vereinbartOderOrtsueblich
  deriving DecidableEq, Repr

/-- Lesart zu § 1100: Erfasst der Vorbehalt „nichts anderes vereinbart oder ortsüblich“ nur Satz 1 oder auch Satz 2? -/
inductive LesartVorbehalt where
  /-- Der Vorbehalt steht nur im Satz 1. -/
  | nurSatz1
  /-- Der Vorbehalt gilt auch für Satz 2. -/
  | auchSatz2
  deriving DecidableEq, Repr

/-- § 1100: Zahlungsweise des Zinses. Eingaben: ob es eine Raummiete ist, Bestandzeit in Monaten, ob abweichend vereinbart oder ortsüblich anderes gilt. Bei der Raummiete geht Satz 2 vor (Annahme 4); ob der Vorbehalt auch ihn erfasst, bestimmt die Lesart. -/
def zahlungsweise1100 (l : LesartVorbehalt) (raummiete : Bool) (bestandMonate : Nat) (abweichend : Bool) : Zahlungsweise :=
  if raummiete then
    (if abweichend && l == .auchSatz2 then .vereinbartOderOrtsueblich else .monatlichAmFuenften)
  else if abweichend then .vereinbartOderOrtsueblich
  else if 12 ≤ bestandMonate then .halbjaehrlich
  else .nachVerlaufBestandzeit

/-- **Befund (§ 1100 Satz 1):** Ohne Abweichung außerhalb der Raummiete: halbjährlich ab zwölf Monaten, sonst nach Verlauf der Bestandzeit. -/
theorem zahlungsweise_beispiele (l : LesartVorbehalt) :
    zahlungsweise1100 l false 12 false = .halbjaehrlich ∧ zahlungsweise1100 l false 36 false = .halbjaehrlich ∧
    zahlungsweise1100 l false 6 false = .nachVerlaufBestandzeit ∧ zahlungsweise1100 l false 1 false = .nachVerlaufBestandzeit ∧
    zahlungsweise1100 l false 24 true = .vereinbartOderOrtsueblich := by
  cases l <;> decide

/-- **Befund (§ 1100 Satz 1, Grenze):** Elf Monate sind eine kürzere Bestandzeit, zwölf Monate ein Jahr. -/
theorem zahlungsweise_grenze_zwoelf_monate (l : LesartVorbehalt) :
    zahlungsweise1100 l false 11 false = .nachVerlaufBestandzeit ∧ zahlungsweise1100 l false 12 false = .halbjaehrlich := by
  cases l <;> decide

/-- **Befund (§ 1100 Satz 2):** Bei der Raummiete ist der Zins monatlich am Fünften zu entrichten, gleich wie lang die Bestandzeit ist, soweit nichts Abweichendes vereinbart ist. -/
theorem raummiete_monatlich (l : LesartVorbehalt) (m : Nat) :
    zahlungsweise1100 l true m false = .monatlichAmFuenften := by
  cases l <;> simp [zahlungsweise1100]

/-- **Befund (§ 1100 Satz 2, Lesarten):** Gilt bei der Raummiete eine abweichende Vereinbarung, bleibt es nach der Lesart `nurSatz1` beim Fünften, nach `auchSatz2` gilt die Vereinbarung. -/
theorem raummiete_abweichend (m : Nat) :
    zahlungsweise1100 .nurSatz1 true m true = .monatlichAmFuenften ∧
    zahlungsweise1100 .auchSatz2 true m true = .vereinbartOderOrtsueblich := by
  simp [zahlungsweise1100]

/-- **Befund (Lesarten zu § 1100):** Die Lesarten weichen nur ab, wenn es eine Raummiete ist und abweichend vereinbart oder ortsüblich anderes gilt. -/
theorem lesarten_vorbehalt_weichen_nur_ab (r : Bool) (m : Nat) (a : Bool)
    (h : zahlungsweise1100 .nurSatz1 r m a ≠ zahlungsweise1100 .auchSatz2 r m a) : r = true ∧ a = true := by
  cases r <;> cases a <;> simp_all [zahlungsweise1100]

/-- Fälligkeitstag der Raummiete: der Fünfte des Monats. -/
def monatlicheFaelligkeit1100 (jahr monat : Nat) : Datum := ⟨jahr, monat, 5⟩

/-- Ist die Zahlung der Raummiete für den Monat noch rechtzeitig, wenn am gegebenen Tag gezahlt wird (Annahme 5: der Fünfte gehört noch dazu)? -/
def rechtzeitig1100 (jahr monat : Nat) (zahltAm : Datum) : Bool := Datum.le zahltAm (monatlicheFaelligkeit1100 jahr monat)

/-- **Befund (§ 1100 Satz 2):** Am Fünften selbst ist die Zahlung rechtzeitig. -/
theorem rechtzeitig_am_fuenften (j m : Nat) : rechtzeitig1100 j m ⟨j, m, 5⟩ = true := by
  simp [rechtzeitig1100, monatlicheFaelligkeit1100, Datum.le]

/-- **Befund (§ 1100 Satz 2):** Am Sechsten des Monats ist die Zahlung verspätet. -/
theorem verspaetet_nach_fuenftem (j m : Nat) : rechtzeitig1100 j m ⟨j, m, 6⟩ = false := by
  simp [rechtzeitig1100, monatlicheFaelligkeit1100, Datum.le]

/-! ## Pfandrecht des Bestandgebers (§ 1101) -/

/-- Wem gehört die eingebrachte Sache? -/
inductive Eigentuemer where
  /-- Dem Mieter. -/
  | mieter
  /-- Einem mit ihm im gemeinschaftlichen Haushalt lebenden Familienmitglied. -/
  | familienmitgliedImHaushalt
  /-- Einem anderen. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 1101 Abs 1 Satz 1: Besteht das Pfandrecht des Vermieters einer unbeweglichen Sache an der Sache? Voraussetzungen: unbewegliche Sache, eingebracht, gehört dem Mieter oder einem Familienmitglied im gemeinsamen Haushalt, nicht der Pfändung entzogen. -/
def pfandrecht1101 (unbeweglich eingebracht pfaendbar : Bool) (e : Eigentuemer) : Bool :=
  unbeweglich && eingebracht && pfaendbar && (e == .mieter || e == .familienmitgliedImHaushalt)

/-- **Befund (§ 1101 Abs 1 Satz 1):** Das Pfandrecht besteht genau dann, wenn alle Voraussetzungen vorliegen. -/
theorem pfandrecht_gdw (u e p : Bool) (g : Eigentuemer) :
    pfandrecht1101 u e p g = true ↔ u = true ∧ e = true ∧ p = true ∧ g ≠ .sonstiger := by
  cases u <;> cases e <;> cases p <;> cases g <;> decide

/-- § 1101 Abs 1 Satz 2: Erlischt das Pfandrecht? Die Gegenstände wurden vor der pfandweisen Beschreibung entfernt; es erlischt nicht, wenn das infolge einer gerichtlichen Verfügung geschah und der Vermieter sein Recht binnen drei Tagen nach dem Vollzug bei Gericht anmeldete (Annahme 6). -/
def erloschen1101 (entferntVorBeschreibung gerichtlicheVerfuegung : Bool) (vollzug : Datum) (angemeldetAm : Option Datum) : Bool :=
  entferntVorBeschreibung &&
    !(gerichtlicheVerfuegung && (match angemeldetAm with
      | some a => Datum.le a (Datum.plusTage vollzug 3)
      | none => false))

/-- **Befund (§ 1101 Abs 1 Satz 2):** Werden die Gegenstände ohne gerichtliche Verfügung entfernt, erlischt das Pfandrecht; wurden sie nicht entfernt, besteht es fort. -/
theorem erlischt_bei_entfernung (v : Datum) (a : Option Datum) :
    erloschen1101 true false v a = true ∧ erloschen1101 false false v a = false ∧ erloschen1101 false true v a = false := by
  simp [erloschen1101]

/-- **Befund (§ 1101 Abs 1 Satz 2, Grenze):** Wird am dritten Tag nach dem Vollzug angemeldet, bleibt das Pfandrecht bestehen (Vollzug am 30. 1. 2027, Anmeldung am 2. 2. 2027). -/
theorem anmeldung_am_dritten_tag :
    erloschen1101 true true ⟨2027, 1, 30⟩ (some ⟨2027, 2, 2⟩) = false := by
  decide +kernel

/-- **Befund (§ 1101 Abs 1 Satz 2, Grenze):** Wird erst am vierten Tag angemeldet oder gar nicht, erlischt es (Vollzug am 30. 1. 2027). -/
theorem anmeldung_am_vierten_tag :
    erloschen1101 true true ⟨2027, 1, 30⟩ (some ⟨2027, 2, 3⟩) = true ∧ erloschen1101 true true ⟨2027, 1, 30⟩ none = true := by
  decide +kernel

/-- Stand der Zurückbehaltung nach § 1101 Abs 2. -/
inductive Rueckbehalt where
  /-- Die Zurückbehaltung ist nicht zulässig (der Mieter ist nicht ausgezogen, Sachen nicht verschleppt, oder der Zins ist entrichtet oder sichergestellt). -/
  | unzulaessig
  /-- Zulässig; die Frist von drei Tagen für den Antrag läuft noch. -/
  | frist
  /-- Zulässig, der Antrag auf pfandweise Beschreibung wurde rechtzeitig gestellt. -/
  | beschreibungBeantragt
  /-- Der Antrag blieb aus: die Sachen sind herauszugeben. -/
  | herausgeben
  deriving DecidableEq, Repr

/-- § 1101 Abs 2: Zurückbehaltung auf eigene Gefahr. Zieht der Mieter aus oder werden Sachen verschleppt, ohne dass der Zins entrichtet oder sichergestellt ist, darf der Vermieter die Sachen zurückbehalten; er muss binnen drei Tagen um die pfandweise Beschreibung ansuchen (Annahme 6) oder die Sachen herausgeben. -/
def zurueckbehaltung1101 (ausgezogenOderVerschleppt zinsGesichert : Bool) (zurueckbehaltenAm stichtag : Datum) (angesuchtAm : Option Datum) : Rueckbehalt :=
  if ausgezogenOderVerschleppt && !zinsGesichert then
    match angesuchtAm with
    | some a => if Datum.le a (Datum.plusTage zurueckbehaltenAm 3) then .beschreibungBeantragt else .herausgeben
    | none => if Datum.le stichtag (Datum.plusTage zurueckbehaltenAm 3) then .frist else .herausgeben
  else .unzulaessig

/-- **Befund (§ 1101 Abs 2):** Die Zurückbehaltung ist nur zulässig, wenn der Mieter ausgezogen ist oder Sachen verschleppt wurden und der Zins weder entrichtet noch sichergestellt ist; die Grenzen der Frist von drei Tagen. -/
theorem zurueckbehaltung_beispiele :
    zurueckbehaltung1101 false false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ none = .unzulaessig ∧
    zurueckbehaltung1101 true true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ none = .unzulaessig ∧
    zurueckbehaltung1101 true false ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ none = .frist ∧
    zurueckbehaltung1101 true false ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ none = .herausgeben ∧
    zurueckbehaltung1101 true false ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ (some ⟨2027, 3, 4⟩) = .beschreibungBeantragt ∧
    zurueckbehaltung1101 true false ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ (some ⟨2027, 3, 5⟩) = .herausgeben := by
  decide +kernel

/-- Pfandsachen des Verpächters eines Grundstücks nach § 1101 Abs 3. -/
inductive Pachtsache where
  /-- Vieh auf dem Pachtgut. -/
  | vieh
  /-- Wirtschaftsgerätschaften auf dem Pachtgut. -/
  | wirtschaftsgeraet
  /-- Noch darauf befindliche Früchte. -/
  | fruechte
  /-- Sonstige Sachen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 1101 Abs 3: Dem Verpächter eines Grundstücks steht das Pfandrecht an Vieh, Wirtschaftsgerätschaften und Früchten auf dem Pachtgut zu. -/
def verpaechterPfandsache1101 (s : Pachtsache) : Bool :=
  s != .sonstige

/-- **Befund (§ 1101 Abs 3):** Vieh, Wirtschaftsgerätschaften und Früchte sind Pfandsachen des Verpächters, sonstige Sachen nicht. -/
theorem verpaechter_pfandsachen :
    verpaechterPfandsache1101 .vieh = true ∧ verpaechterPfandsache1101 .wirtschaftsgeraet = true ∧
    verpaechterPfandsache1101 .fruechte = true ∧ verpaechterPfandsache1101 .sonstige = false := by
  decide

/-! ## Vorauszahlung des Zinses (§ 1102) -/

/-- Lesart zu § 1102: Wortlaut oder mit RS0020745 und RS0020767 (Kenntnis des Erwerbers). -/
inductive LesartKenntnis where
  /-- Nur die Ersichtlichmachung im öffentlichen Buch. -/
  | wortlaut
  /-- Auch die Kenntnis des Erwerbers. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 1102 Satz 2 (mit RS0020713): Die Vorauszahlung ist ersichtlich gemacht, wenn das Bestandrecht verbüchert und die Vorauszahlung angemerkt ist. -/
def ersichtlich1102 (bestandrechtVerbuechert angemerkt : Bool) : Bool := bestandrechtVerbuechert && angemerkt

/-- **Befund (§ 1102 mit RS0020713):** Ohne Verbücherung des Bestandrechts ist eine Vorauszahlung nicht ersichtlich gemacht, gleich ob sie angemerkt wurde. -/
theorem ersichtlich_braucht_verbuecherung (a : Bool) : ersichtlich1102 false a = false := by
  cases a <;> rfl

/-- § 1102 Satz 2: Kann der Bestandnehmer die Vorauszahlung dem neuen Eigentümer oder später eingetragenen Gläubiger entgegensetzen? Eingaben: Zahl der im Voraus geleisteten Fristzahlungen, ob ersichtlich gemacht (`ersichtlich1102`), ob der Erwerber sie kannte. -/
def entgegenhaltbar1102 (l : LesartKenntnis) (voraus : Nat) (ersichtlich kenntnis : Bool) : Bool :=
  voraus ≤ 1 || ersichtlich || (l == .rechtsprechung && kenntnis)

/-- **Befund (§ 1102 Satz 2):** Nach dem Wortlaut ist die Vorauszahlung über eine Fristzahlung hinaus nur entgegenzusetzen, wenn sie ersichtlich gemacht ist. -/
theorem entgegenhaltbar_wortlaut (v : Nat) (e k : Bool) (h : 2 ≤ v) :
    entgegenhaltbar1102 .wortlaut v e k = e := by
  have : ¬ v ≤ 1 := by omega
  cases e <;> simp [entgegenhaltbar1102, this]

/-- **Befund (§ 1102 Satz 2):** Eine einzige im Voraus geleistete Fristzahlung kann stets entgegengesetzt werden; § 1102 beschränkt nur mehr als eine. -/
theorem eine_fristzahlung_immer (l : LesartKenntnis) (v : Nat) (e k : Bool) (h : v ≤ 1) :
    entgegenhaltbar1102 l v e k = true := by
  simp [entgegenhaltbar1102, h]

/-- **Befund (Spannung zu § 1102):** Die Lesarten weichen nur ab, wenn mehr als eine Fristzahlung im Voraus geleistet, nicht ersichtlich gemacht und dem Erwerber bekannt war. -/
theorem lesarten_kenntnis_weichen_nur_ab (v : Nat) (e k : Bool)
    (h : entgegenhaltbar1102 .wortlaut v e k ≠ entgegenhaltbar1102 .rechtsprechung v e k) :
    2 ≤ v ∧ e = false ∧ k = true := by
  cases e <;> cases k <;> simp_all [entgegenhaltbar1102] <;> omega

/-- Lesart zu § 1102: Ist die Vorauszahlung ganz unwirksam oder nur der Teil über eine Fristzahlung hinaus? -/
inductive LesartUmfang where
  /-- Die ganze Vorauszahlung („dieselbe“). -/
  | ganz
  /-- Nur der Teil über eine Fristzahlung hinaus. -/
  | ueberschuss
  deriving DecidableEq, Repr

/-- Wie viele der im Voraus geleisteten Fristzahlungen kann der Bestandnehmer dem Erwerber entgegensetzen, wenn die Vorauszahlung nicht ersichtlich gemacht ist? Bei höchstens einer Fristzahlung oder ersichtlicher Vorauszahlung alle. -/
def entgegenhaltbareFristzahlungen1102 (u : LesartUmfang) (voraus : Nat) (ersichtlich : Bool) : Nat :=
  if voraus ≤ 1 || ersichtlich then voraus
  else match u with
    | .ganz => 0
    | .ueberschuss => 1

/-- **Befund (Lesarten zu § 1102):** Die Lesarten weichen nur ab, wenn mehr als eine Fristzahlung im Voraus geleistet und nichts ersichtlich gemacht ist. -/
theorem lesarten_umfang_weichen_nur_ab (v : Nat) (e : Bool)
    (h : entgegenhaltbareFristzahlungen1102 .ganz v e ≠ entgegenhaltbareFristzahlungen1102 .ueberschuss v e) :
    2 ≤ v ∧ e = false := by
  cases e
  · refine ⟨?_, rfl⟩
    cases Nat.lt_or_ge v 2 with
    | inl hv =>
      have : v ≤ 1 := by omega
      simp [entgegenhaltbareFristzahlungen1102, this] at h
    | inr hv => exact hv
  · simp [entgegenhaltbareFristzahlungen1102] at h

/-- Beispiele (Grenzen): Eine Fristzahlung: eine entgegenhaltbar; zwei, nicht ersichtlich: nach den Lesarten null oder eine; zwei, ersichtlich: zwei. -/
theorem fristzahlungen_beispiele :
    entgegenhaltbareFristzahlungen1102 .ganz 1 false = 1 ∧ entgegenhaltbareFristzahlungen1102 .ganz 2 false = 0 ∧
    entgegenhaltbareFristzahlungen1102 .ueberschuss 2 false = 1 ∧ entgegenhaltbareFristzahlungen1102 .ganz 2 true = 2 := by
  decide

/-! ## Zins in Früchten (§ 1103) -/

/-- § 1103: Überlässt der Eigentümer sein Gut mit der Bedingung, dass der Übernehmer die Wirtschaft betreibt und dem Übergeber einen auf die ganze Nutzung bezogenen Teil gibt, entsteht ein Gesellschaftsvertrag und kein Pachtvertrag. `ja`: Gesellschaftsvertrag nach § 1103; `nein`: § 1103 ordnet nicht als Gesellschaft ein (damit ist nicht gesagt, dass Pacht vorliegt); `offen`: die Wertung des Anteils ist offen. -/
def gesellschaft1103 (ueberlassenMitBedingung betriebDurchUebernehmer : Bool) (anteilAnGanzerNutzung : Wertung) : Wertung :=
  (Wertung.ofBool (ueberlassenMitBedingung && betriebDurchUebernehmer)).und anteilAnGanzerNutzung

/-- **Befund (§ 1103):** Gesellschaftsvertrag genau dann, wenn alle drei Merkmale feststehen. -/
theorem gesellschaft_gdw (a b : Bool) (w : Wertung) :
    gesellschaft1103 a b w = .ja ↔ a = true ∧ b = true ∧ w = .ja := by
  cases a <;> cases b <;> cases w <;> decide

/-- Beispiele (Grenzen): Ohne Betrieb durch den Übernehmer kein Gesellschaftsvertrag nach § 1103; ist der Anteil offen, bleibt es offen. -/
theorem gesellschaft_beispiele :
    gesellschaft1103 true true .ja = .ja ∧ gesellschaft1103 true false .ja = .nein ∧
    gesellschaft1103 true true .nein = .nein ∧ gesellschaft1103 true true .offen = .offen := by
  decide

end AustrianLawLean.ABGB.BestandZins
