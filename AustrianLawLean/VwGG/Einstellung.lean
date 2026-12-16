import AustrianLawLean.VwGG.AufschiebendeWirkung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Einstellung, Zurückweisung, Abweisung und Revisionsbeantwortung beim Verwaltungsgerichtshof (§§ 33 bis 37a VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 33 (`NOR40228870`), § 34 (`NOR40228871`), § 35 (`NOR40228872`), § 36 (`NOR40148135`), § 37 (`NOR40148136`), § 37a (`NOR40148131`).

Zitate:
* **§ 33 VwGG:**
  * § 33 Abs 1 Satz 1: „Wenn in irgendeiner Lage des Verfahrens offenbar wird, dass der Revisionswerber klaglos gestellt wurde, ist die Revision nach Anhörung des Revisionswerbers mit Beschluss als gegenstandslos geworden zu erklären und das Verfahren einzustellen.“
  * § 33 Abs 1 Satz 2: „Dasselbe gilt, wenn die Revision zurückgezogen wurde.“
  * § 33 Abs 2: „Beruht die Revision auf einer Rechtsansicht, die der bisherigen Rechtsprechung des Verwaltungsgerichtshofes widerspricht, so kann der Berichter den Revisionswerber mit Zustimmung des Vorsitzenden unter Hinweis auf die einschlägigen Erkenntnisse oder Beschlüsse des Verwaltungsgerichtshofes und unter Setzung einer angemessenen Frist auffordern, die Revision durch Angabe der Gründe zu ergänzen, aus denen er die der bisherigen Rechtsprechung zugrunde liegende Rechtsansicht für unrichtig hält; die Versäumung dieser Frist gilt als Zurückziehung.“
* **§ 34 VwGG:**
  * § 34 Abs 1: „Revisionen, die sich wegen Versäumung der Einbringungsfrist, Unzuständigkeit des Verwaltungsgerichtshofes oder Nichtvorliegen der Voraussetzungen des Art. 133 Abs. 4 B-VG nicht zur Behandlung eignen oder denen die Einwendung der entschiedenen Sache oder der Mangel der Berechtigung zu ihrer Erhebung entgegensteht, sind ohne weiteres Verfahren mit Beschluss zurückzuweisen.“
  * § 34 Abs 1a Satz 1: „Bei der Beurteilung der Zulässigkeit der Revision gemäß Art. 133 Abs. 4 B-VG ist der Verwaltungsgerichtshof an den Ausspruch des Verwaltungsgerichtes gemäß § 25a Abs. 1 nicht gebunden.“
  * § 34 Abs 1a Satz 2: „Die Zulässigkeit einer außerordentlichen Revision gemäß Art. 133 Abs. 4 B-VG hat der Verwaltungsgerichtshof im Rahmen der dafür in der Revision vorgebrachten Gründe (§ 28 Abs. 3) zu überprüfen.“
  * § 34 Abs 2 Satz 1: „Revisionen, denen keiner der im Abs. 1 bezeichneten Umstände entgegensteht, bei denen jedoch die Vorschriften über die Form und den Inhalt (§§ 23, 24, 28, 29) nicht eingehalten wurden, sind zur Behebung der Mängel unter Setzung einer kurzen Frist zurückzustellen; die Versäumung dieser Frist gilt als Zurückziehung.“
  * § 34 Abs 2 Satz 2: „Dem Revisionswerber steht es frei, einen neuen, dem Mängelbehebungsauftrag voll Rechnung tragenden Schriftsatz unter Wiedervorlage der zurückgestellten unverbesserten Revision einzubringen.“
  * § 34 Abs 3: „Ein Beschluss nach Abs. 1 ist in jeder Lage des Verfahrens zu fassen.“
  * § 34 Abs 4: „Auf Anträge auf Wiederaufnahme des Verfahrens und auf Wiedereinsetzung in den vorigen Stand sind die Abs. 1, 2 und 3 sinngemäß anzuwenden.“
* **§ 35 VwGG:**
  * § 35 Abs 1: „Revisionen, deren Inhalt erkennen lässt, dass die vom Revisionswerber behaupteten Rechtsverletzungen nicht vorliegen, sind ohne weiteres Verfahren als unbegründet abzuweisen.“
  * § 35 Abs 2 Satz 1: „Das angefochtene Erkenntnis oder der angefochtene Beschluss ist ohne weiteres Verfahren aufzuheben, wenn“
  * § 35 Abs 2 Z 1: „dem Verfahren keine Mitbeteiligten beizuziehen sind,“
  * § 35 Abs 2 Z 2: „sich schon aus dem Erkenntnis oder dem Beschluss ergibt, dass eine der in der Revision behaupteten Rechtsverletzungen vorliegt, und“
  * § 35 Abs 2 Z 3: „die Partei im Sinne des § 21 Abs. 1 Z 2 in einer Revisionsbeantwortung oder innerhalb einer ihr zu setzenden angemessenen Frist nichts vorgebracht hat, was geeignet ist, das Vorliegen dieser Rechtsverletzung als nicht gegeben erkennen zu lassen.“
* **§ 36 VwGG:**
  * § 36 Abs 1: „In jenen Fällen, in denen sich eine außerordentliche Revision zur weiteren Behandlung als geeignet erweist, hat der Verwaltungsgerichtshof die anderen Parteien aufzufordern, binnen einer mit höchstens acht Wochen festzusetzenden Frist eine Revisionsbeantwortung einzubringen.“
  * § 36 Abs 2: „Im Fall des § 29 hat der Verwaltungsgerichtshof eine Ausfertigung der außerordentlichen Revision samt Beilagen auch dem zuständigen Bundesminister bzw. der Landesregierung mit der Mitteilung zuzustellen, dass es ihm bzw. ihr freisteht, binnen einer mit höchstens acht Wochen festzusetzenden Frist eine Revisionsbeantwortung einzubringen.“
  * § 36 Abs 3: „Nach Ablauf der Fristen gemäß Abs. 1 und 2 hat der Verwaltungsgerichtshof den anderen Parteien Ausfertigungen der eingelangten Revisionsbeantwortungen samt Beilagen zuzustellen.“
* **§ 37 VwGG:**
  * § 37 Satz 1: „Der Verwaltungsgerichtshof kann die Parteien auffordern, binnen angemessener Frist weitere Schriftsätze einzubringen oder sich zu Schriftsätzen der anderen Parteien zu äußern.“
  * § 37 Satz 2: „Die Parteien können solche Schriftsätze auch unaufgefordert einbringen.“
* **§ 37a VwGG:**
  * § 37a: „Das Verfahren ist auch dann fortzuführen, wenn Revisionsbeantwortungen oder die im § 37 genannten Schriftsätze nicht eingebracht wurden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 33 (0 Treffer), § 34 (3 Treffer), § 35 (0 Treffer), § 36 (2 Treffer), § 37 (0 Treffer), § 37a (0 Treffer); 0 Treffer heißt nur, dass unter der Norm „VwGG §33“ usw. im RIS (Justiz) nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH (die Rechtsprechung des VwGH zu diesen Paragraphen fehlt damit; sie ist hier die wichtigere). Rechtssätze im Wortlaut:
* § 34, OGH **RS0130585** (`ECLI:AT:OGH0002:2015:RS0130585`, 1Ob127/15f; 2015-11-24): »Die außerordentliche Revision an den Verwaltungsgerichtshof nach der Verwaltungsgerichtsbarkeits-Novelle 2012 ist kein den Eintritt der Rechtskraft hemmendes Rechtsmittel, sodass von einer Bindung der Zivilgerichte an ein verwaltungsgerichtliches Erkenntnis auszugehen ist, auch wenn dagegen eine außerordentliche Revision erhoben wurde.« Gelesen: Die außerordentliche Revision hemmt die Rechtskraft nicht. Das ist die Folge der fehlenden aufschiebenden Wirkung (§ 30 Abs 1, Modul zu § 30 bis § 32), betrifft die Bindung der Zivilgerichte und ist hier nicht modelliert.
* § 34, EGMR (im RIS Justiz) **RS0121059** (`ECLI:AT:AUSL000:1998:RS0121059`, Bsw25046/94; 1998-04-04): »Das Recht auf Zugang zu einem Gericht wird nicht verletzt, wenn ein Rechtsmittel an den österreichischen VwGH nach Erteilung eines Verbesserungsauftrages zurückgewiesen wird, weil die Eingabe der anwaltlich vertretenen Partei noch immer formelle Mängel aufweist.« Gelesen: Die Zurückweisung nach einem Verbesserungsauftrag verletzt Art 6 EMRK nicht, wenn die anwaltlich vertretene Partei weiter formelle Mängel hat. Das bestätigt den Ablauf des § 34 Abs 2 (Zurückstellung, dann Zurückweisung); das Modell rechnet die Folge der Fristversäumnis (`folgeErgaenzungsauftrag`), nicht die Konventionsfrage.
Gelesen und nicht übernommen: RS0055589 (Disziplinarrecht, wiederholtes Einbringen unvollständiger Beschwerden zur Fristverlängerung; keine Aussage zum Wortlaut des § 34), RS0082032 und RS0082035 (§ 36: sprechen von der Säumnisbeschwerde und der Dreimonatsfrist nach der Fassung vor 1984; der heutige § 36 regelt die Revisionsbeantwortung, der Text passt nicht mehr).

## Spannungen

**Wortlautfragen, nicht entschieden:**
* **„Sinngemäß“ (§ 34 Abs 4):** Der Text sagt nicht, ob die sinngemäße Anwendung der Abs 1 bis 3 auf Wiederaufnahme- und Wiedereinsetzungsanträge Abweichungen verlangt. Das Modell liest sie als dieselbe Rechnung wie bei der Revision (`pruefungVwGHFuer`).
* **Anhörung bei Zurückziehung (§ 33 Abs 1 Satz 2):** Satz 1 verlangt für die Einstellung wegen Klaglosstellung die „Anhörung des Revisionswerbers“. Satz 2 sagt „Dasselbe gilt, wenn die Revision zurückgezogen wurde.“ Ob „dasselbe“ auch die Anhörung meint, ist offen; beide Lesarten sind abgebildet (`Lesart33`, `einstellung_lesarten`).
* **„Im Rahmen der Gründe“ (§ 34 Abs 1a Satz 2):** Der Satz sagt, dass der Verwaltungsgerichtshof die Zulässigkeit „im Rahmen der dafür in der Revision vorgebrachten Gründe“ prüft. Ob er nicht vorgebrachte Gründe nicht prüfen darf oder bloß nicht prüfen muss, sagt der Wortlaut nicht; das Modell gibt für nicht vorgebrachte Gründe `none` (`pruefungsgegenstand`).
* **Zwei Fassungen desselben Satzes in § 30a Abs 1 und § 34 Abs 1:** Der Katalog der Zurückweisungsgründe ist bis auf das Fehlen der Voraussetzungen des Art 133 Abs 4 B-VG gleich (`pruefungVwGH_wie_vwg_ohne_art133`); dass das Verwaltungsgericht diesen Grund nicht prüft, steht im Wortlaut des § 30a, die Begründung dafür nicht.
* **Widerspruch zwischen Abs 1 und Abs 2 des § 35:** Abs 1 verlangt Abweisung, wenn der Inhalt erkennen lässt, dass die behaupteten Rechtsverletzungen nicht vorliegen; Abs 2 Z 2 verlangt Aufhebung, wenn sich aus dem Erkenntnis ergibt, dass eine vorliegt. Beide Bedingungen können für dieselbe Revision nicht zugleich zutreffen; das Modell prüft sie getrennt und lässt die Eingaben unabhängig (`abweisungOhneVerfahren`, `aufhebungOhneVerfahren`).

## Befunde

* **Einstellung braucht einen Grund (`einstellung_ohne_grund`):** Ohne Klaglosstellung und ohne Zurückziehung begründet Abs 1 keine Einstellung (Ausgang `keinGrund`, nicht „darf nicht“).
* **Anhörung (`einstellung_klaglosstellung_braucht_anhoerung`, `einstellung_lesarten`):** Die Klaglosstellung braucht in beiden Lesarten die Anhörung; die Lesarten unterscheiden sich nur bei bloßer Zurückziehung.
* **Ergänzungsauftrag (`folgeErgaenzungsauftrag_grenzen`, `aufforderungErgaenzung_faelle`):** Er ist nur zulässig, wenn die Rechtsansicht der bisherigen Rechtsprechung widerspricht und der Vorsitzende zustimmt (feststehend fehlende Zustimmung schlägt eine offene Wertung); die Versäumung der Frist gilt als Zurückziehung, nach derselben Rechnung wie bei § 30a Abs 2.
* **Zurückweisung beim Verwaltungsgerichtshof (`pruefungVwGH_art133_schlaegt_alles`, `vwg_grund_bleibt_grund`):** Fehlen die Voraussetzungen des Art 133 Abs 4 B-VG, ist zurückzuweisen, auch bei bloßem Formmangel; jeder Grund, der beim Verwaltungsgericht zur Zurückweisung führt, tut es auch hier. Beim Verwaltungsgerichtshof entfällt die Prüfung nicht durch einen Ausspruch des Verwaltungsgerichts (`bindungAnAusspruch_nie`).
* **Zurückweisung in jeder Lage (`zurueckweisungsbeschluss_lageunabhaengig`).**
* **Abweisung und Aufhebung ohne weiteres Verfahren (`aufhebungOhneVerfahren_faelle`):** Beide Seiten der Z 1 (Mitbeteiligte beizuziehen: nein, auch bei Z 2 und Z 3 `ja`); Kleene-Logik für Z 2 und Z 3 (feststehendes `nein` schlägt offenes `ja`), Monotonie (`aufhebungOhneVerfahren_mono`).
* **Revisionsbeantwortung (`aufforderungBeantwortung_faelle`):** Nur für außerordentliche Revisionen (so der Wortlaut), die sich zur weiteren Behandlung eignen (Prüfung `fortgang`); die Frist beträgt höchstens acht Wochen (dieselbe Rechnung wie bei § 30a Abs 4), die Zustellung der Beantwortungen folgt nach Ablauf aller Fristen (`zustellungBeantwortungen_wie_vorlage`).
* **Fortführung (`fortzufuehren_immer`):** Das Verfahren wird fortgeführt, ob Beantwortungen oder Schriftsätze eingebracht wurden oder nicht.

**Annahmen:**
* Die Merkmale des `Revisionsmaengel` (und das Fehlen der Voraussetzungen des Art 133 Abs 4 B-VG) sind Ergebnisse einer Prüfung, die das Modell nicht durchführt; die Voraussetzungen selbst stehen im B-VG (Art 133 Abs 4), siehe die Module zum B-VG.
* § 33 Abs 2: Ob die Rechtsansicht der bisherigen Rechtsprechung widerspricht, ist eine Wertung (Eingabe), die Fristrechnung wie in § 30a.
* § 36: Die Revisionsbeantwortung wird nur für eine außerordentliche Revision, die sich weiter zur Behandlung eignet, aufgetragen (so der Wortlaut des Abs 1); die ordentliche Revision (Vorverfahren beim Verwaltungsgericht, § 30a) ist hier nicht Gegenstand.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 51 Mutanten, 43 gültig, 42 getötet, 1 überlebt, 8 ungültig (Fehler in einer Definition).
* Überlebt: eine Vertauschung der Argumente von `Wertung.und` (äquivalent, die Verknüpfung ist kommutativ).
* Sätze ohne brechenden Mutanten: `folgeErgaenzungsauftrag_grenzen`, `abweisungOhneVerfahren_faelle`, `zustellungBeantwortungen_wie_vorlage` (reine Weitergaben oder Identitäten, bewusst so; `folgeErgaenzungsauftrag`, `abweisungOhneVerfahren` und `zustellungBeantwortungen` haben keinen gültigen Mutanten; handgemachte Mutanten, die Argumente vertauschen oder die Wertung verneinen, brechen sie) und `vwg_grund_bleibt_grund` (der einzige Mutant von `pruefungVwGH`, das Vertauschen der Zweige, verletzt diesen Satz nicht, wohl aber `pruefungVwGH_art133_schlaegt_alles`).
* Bewusst triviale Abbildungen, die der Wortlaut so verlangt: `abweisungOhneVerfahren` (Identität), `bindungAnAusspruch` und `fortzufuehren` (konstant); die Sätze dazu halten die Unerheblichkeit der Eingänge fest.

## Nicht modelliert

* @nicht-modelliert p34/abs2/satz2: Freiheitsrecht des Revisionswerbers (neuer Schriftsatz unter Wiedervorlage) ohne Voraussetzung, Frist oder Rechtsfolge (wortgleich mit § 30a Abs 2 Satz 2)
* @nicht-modelliert p37/t1/satz1: Ermessen des Verwaltungsgerichtshofs (Aufforderung zu weiteren Schriftsätzen, „angemessene Frist“): unbestimmter Rechtsbegriff ohne Zahl
* @nicht-modelliert p37/t1/satz2: Klarstellung, dass die Parteien Schriftsätze auch unaufgefordert einbringen können; ohne Voraussetzung oder Frist

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33 bis 37a VwGG (Einstellung, Zurückweisung, Abweisung und Aufhebung ohne Verfahren, Revisionsbeantwortung) | `einstellung_lesarten`, `pruefungVwGH_art133_schlaegt_alles`, `vwg_grund_bleibt_grund`, `aufhebungOhneVerfahren_faelle`, `aufforderungBeantwortung_faelle`, `fortzufuehren_immer`

namespace AustrianLawLean.VwGG.Einstellung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGG.AufschiebendeWirkung (Revisionsmaengel Vorpruefung vorpruefung Antragsart FolgeMangelauftrag folgeMangelauftrag
  beantwortungsfristEnde vorlageNachFristen)

/-! ## § 33 VwGG: Gegenstandslosigkeit und Ergänzungsauftrag -/

/-- Lesart zu „Dasselbe gilt“ in § 33 Abs 1 Satz 2. -/
inductive Lesart33 where
  /-- Die Anhörung des Revisionswerbers ist nur bei Klaglosstellung nötig. -/
  | anhoerungNurBeiKlaglosstellung
  /-- Die Anhörung ist auch bei Zurückziehung nötig. -/
  | anhoerungAuchBeiZurueckziehung
  deriving DecidableEq, Repr

/-- Ausgang nach § 33 Abs 1. -/
inductive Einstellungsausgang where
  /-- Die Revision ist mit Beschluss als gegenstandslos geworden zu erklären und das Verfahren einzustellen. -/
  | einzustellen
  /-- Der Revisionswerber ist vorher anzuhören. -/
  | erstAnzuhoeren
  /-- Abs 1 begründet keine Einstellung (kein Verbot). -/
  | keinGrund
  deriving DecidableEq, Repr

/-- § 33 Abs 1 Satz 1 und 2 VwGG: Wird in irgendeiner Lage des Verfahrens offenbar, dass der Revisionswerber klaglos gestellt wurde, ist die Revision
    nach Anhörung des Revisionswerbers mit Beschluss als gegenstandslos geworden zu erklären und das Verfahren einzustellen; dasselbe gilt bei Zurückziehung.
    @key p33/abs1/satz1
    @key p33/abs1/satz2 -/
def einstellung (l : Lesart33) (klaglosGestellt zurueckgezogen angehoert : Bool) : Einstellungsausgang :=
  if !(klaglosGestellt || zurueckgezogen) then .keinGrund
  else if (klaglosGestellt || (zurueckgezogen && decide (l = .anhoerungAuchBeiZurueckziehung))) && !angehoert then .erstAnzuhoeren
  else .einzustellen

/-- **Satz (kein Grund):** Ohne Klaglosstellung und ohne Zurückziehung begründet Abs 1 nichts, in beiden Lesarten und gleich, ob angehört wurde. -/
theorem einstellung_ohne_grund (l : Lesart33) (a : Bool) : einstellung l false false a = .keinGrund := by
  cases l <;> cases a <;> rfl

/-- **Satz (Klaglosstellung braucht Anhörung):** Ohne Anhörung ist erst anzuhören, mit Anhörung einzustellen, in beiden Lesarten. -/
theorem einstellung_klaglosstellung_braucht_anhoerung (l : Lesart33) :
    einstellung l true false false = .erstAnzuhoeren ∧ einstellung l true false true = .einzustellen := by
  cases l <;> decide

/-- **Satz (die Lesarten unterscheiden sich nur bei bloßer Zurückziehung ohne Anhörung):** Bei Zurückziehung ohne Anhörung stellt die erste Lesart ein, die
    zweite verlangt zuerst die Anhörung. -/
theorem einstellung_lesarten :
    einstellung .anhoerungNurBeiKlaglosstellung false true false = .einzustellen ∧
    einstellung .anhoerungAuchBeiZurueckziehung false true false = .erstAnzuhoeren ∧
    einstellung .anhoerungAuchBeiZurueckziehung false true true = .einzustellen := by
  decide

/-- § 33 Abs 2 VwGG: Beruht die Revision auf einer Rechtsansicht, die der bisherigen Rechtsprechung widerspricht (`widerspruchZurRechtsprechung`, Wertung), kann der
    Berichter mit Zustimmung des Vorsitzenden den Revisionswerber auffordern, die Revision durch Angabe der Gründe zu ergänzen. Das ist die Rechtslage; ob der
    Berichter es tut, ist sein Ermessen und kein Eingang.
    @key p33/abs2 -/
def aufforderungErgaenzung (widerspruchZurRechtsprechung : Wertung) (zustimmungVorsitzender : Bool) : Wertung :=
  Wertung.und widerspruchZurRechtsprechung (Wertung.ofBool zustimmungVorsitzender)

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Ohne Zustimmung nein, auch bei offener Wertung; mit Zustimmung entscheidet die Wertung. -/
theorem aufforderungErgaenzung_faelle :
    aufforderungErgaenzung .offen false = .nein ∧ aufforderungErgaenzung .ja true = .ja ∧
    aufforderungErgaenzung .nein true = .nein ∧ aufforderungErgaenzung .offen true = .offen := by
  decide

/-- § 33 Abs 2 VwGG, Halbsatz nach dem Strichpunkt: Die Versäumung der Frist gilt als Zurückziehung. Gleiche Rechnung wie beim Mängelbehebungsauftrag
    (`AustrianLawLean.VwGG.AufschiebendeWirkung.folgeMangelauftrag`): Ergänzung am Endtag rechtzeitig, später versäumt; maßgebend ist der Tag der Übergabe an den Zustelldienst (§ 33 Abs 3 AVG).
    @key p33/abs2 -/
def folgeErgaenzungsauftrag (fristEnde heute : Tag) (uebergabeAm : Option Tag) : FolgeMangelauftrag :=
  folgeMangelauftrag fristEnde heute uebergabeAm

/-- **Satz (Grenzfälle, beidseitig):** Am Endtag rechtzeitig, am Tag danach versäumt. -/
theorem folgeErgaenzungsauftrag_grenzen :
    folgeErgaenzungsauftrag 50 50 (some 50) = .behoben ∧ folgeErgaenzungsauftrag 50 51 (some 51) = .alsZurueckgezogen ∧
    folgeErgaenzungsauftrag 50 51 none = .alsZurueckgezogen := by
  decide

/-! ## § 34 VwGG: Zurückweisung -/

/-- § 34 Abs 1 und Abs 2 Satz 1 VwGG: Der Verwaltungsgerichtshof weist ohne weiteres Verfahren zurück, wenn die Revision sich wegen Versäumung der Einbringungsfrist,
    Unzuständigkeit oder Nichtvorliegen der Voraussetzungen des Art 133 Abs 4 B-VG nicht zur Behandlung eignet, oder wenn die Einwendung der entschiedenen Sache
    oder der Mangel der Berechtigung entgegensteht; sonst ist bei Mängeln der Form oder des Inhalts zur Behebung zurückzustellen.
    `art133Fehlt`: die Voraussetzungen des Art 133 Abs 4 B-VG liegen nicht vor.
    @key p34/abs1
    @key p34/abs2/satz1 -/
def pruefungVwGH (m : Revisionsmaengel) (art133Fehlt : Bool) : Vorpruefung :=
  if art133Fehlt then .zurueckweisen else vorpruefung m

/-- § 34 Abs 4 VwGG: Auf Anträge auf Wiederaufnahme des Verfahrens und auf Wiedereinsetzung in den vorigen Stand sind Abs 1, 2 und 3 sinngemäß anzuwenden. Das Modell liest
    „sinngemäß“ als dieselbe Rechnung wie bei der Revision (`pruefungVwGH`); Abweichungen nennt der Text nicht (Lesart, siehe Spannungen). `art133Fehlt` gilt für die
    Revision; für diese Anträge ist es einzugeben, wo die Norm eine solche Voraussetzung kennt.
    @key p34/abs4 -/
def pruefungVwGHFuer (a : Antragsart) (m : Revisionsmaengel) (art133Fehlt : Bool) : Vorpruefung :=
  match a with
  | .revision => pruefungVwGH m art133Fehlt
  | .fristsetzungsantrag => pruefungVwGH m art133Fehlt
  | .wiederaufnahme => pruefungVwGH m art133Fehlt
  | .wiedereinsetzung => pruefungVwGH m art133Fehlt

/-- **Satz (sinngemäß gleich):** Für jede Antragsart gilt die Prüfung der Revision. -/
theorem pruefungVwGHFuer_sinngemaess (a : Antragsart) (m : Revisionsmaengel) (b : Bool) : pruefungVwGHFuer a m b = pruefungVwGH m b := by
  cases a <;> rfl

theorem pruefungVwGHFuer_faelle :
    pruefungVwGHFuer .wiederaufnahme ⟨false, false, false, false, true⟩ false = .zurueckstellenZurBehebung ∧
    pruefungVwGHFuer .wiedereinsetzung ⟨false, false, false, false, false⟩ false = .fortgang ∧
    pruefungVwGHFuer .wiedereinsetzung ⟨false, false, false, false, false⟩ true = .zurueckweisen := by
  decide

/-- **Satz (Katalog des Verwaltungsgerichts, wenn Art 133 Abs 4 B-VG nicht fehlt):** Ohne diesen Grund prüft der Verwaltungsgerichtshof wie das Verwaltungsgericht. -/
theorem pruefungVwGH_wie_vwg_ohne_art133 (m : Revisionsmaengel) : pruefungVwGH m false = vorpruefung m := rfl

/-- **Satz (Art 133 Abs 4 schlägt alles):** Fehlen die Voraussetzungen, wird zurückgewiesen, auch bei bloßem Formmangel und auch ohne jeden Grund des § 30a. -/
theorem pruefungVwGH_art133_schlaegt_alles (m : Revisionsmaengel) : pruefungVwGH m true = .zurueckweisen := rfl

/-- **Satz (jeder Grund des Verwaltungsgerichts bleibt Grund):** Weist das Verwaltungsgericht zurück, weist es auch der Verwaltungsgerichtshof zurück. -/
theorem vwg_grund_bleibt_grund (m : Revisionsmaengel) (b : Bool) (h : vorpruefung m = .zurueckweisen) :
    pruefungVwGH m b = .zurueckweisen := by
  cases b <;> simp [pruefungVwGH, h]

/-- **Satz (Beispiele):** Zurückstellung, Fortgang und der zusätzliche Grund. -/
theorem pruefungVwGH_beispiele :
    pruefungVwGH ⟨false, false, false, false, true⟩ false = .zurueckstellenZurBehebung ∧
    pruefungVwGH ⟨false, false, false, false, false⟩ false = .fortgang ∧
    pruefungVwGH ⟨false, false, false, false, true⟩ true = .zurueckweisen := by
  decide

/-- § 34 Abs 1a Satz 1 VwGG: Bei der Beurteilung der Zulässigkeit nach Art 133 Abs 4 B-VG ist der Verwaltungsgerichtshof an den Ausspruch des Verwaltungsgerichts
    (§ 25a Abs 1, im Text zum ersten Teil des Gesetzes) nicht gebunden. Eingang: der Ausspruch des Verwaltungsgerichts (`true`: zulässig).
    Bewusst konstante Abbildung: Der Satz ordnet an, dass keine Bindung besteht, gleich welchen Ausspruch das Verwaltungsgericht tat.
    @key p34/abs1a/satz1 -/
def bindungAnAusspruch : Bool → Bool
  | true => false
  | false => false

/-- **Satz (unerheblich, wie der Text sagt):** Weder ein Ausspruch „zulässig“ noch einer „nicht zulässig“ bindet. -/
theorem bindungAnAusspruch_nie (a : Bool) : bindungAnAusspruch a = false := by
  cases a <;> rfl

/-- § 34 Abs 1a Satz 2 VwGG: Die Zulässigkeit einer außerordentlichen Revision prüft der Verwaltungsgerichtshof im Rahmen der dafür in der Revision vorgebrachten
    Gründe (§ 28 Abs 3, im Text zum ersten Teil des Gesetzes). `some true`: dieser Grund ist Prüfungsgegenstand; `none`: Satz 2 ordnet die Prüfung nicht an.
    @key p34/abs1a/satz2 -/
def pruefungsgegenstand (grund : Nat) (vorgebrachteGruende : List Nat) : Option Bool :=
  if vorgebrachteGruende.contains grund then some true else none

/-- **Satz (beidseitig):** Ein vorgebrachter Grund ist Gegenstand, ein nicht vorgebrachter nicht (`none`, nicht „ausgeschlossen“). -/
theorem pruefungsgegenstand_faelle :
    pruefungsgegenstand 2 [1, 2] = some true ∧ pruefungsgegenstand 3 [1, 2] = none ∧ pruefungsgegenstand 1 [] = none := by
  decide

/-- Die Lage des Verfahrens, in der ein Zurückweisungsbeschluss gefasst wird. -/
inductive Verfahrenslage where
  /-- Vor einer Verhandlung. -/
  | vorVerhandlung
  /-- Nach einer Verhandlung. -/
  | nachVerhandlung
  deriving DecidableEq, Repr

/-- § 34 Abs 3 VwGG: Ein Beschluss nach Abs 1 ist in jeder Lage des Verfahrens zu fassen. Wahr: Zurückweisung nach Abs 1 ist geboten (in jeder Lage).
    @key p34/abs3 -/
def zurueckweisungsbeschluss (l : Verfahrenslage) (m : Revisionsmaengel) (art133Fehlt : Bool) : Bool :=
  match l with
  | .vorVerhandlung => decide (pruefungVwGH m art133Fehlt = .zurueckweisen)
  | .nachVerhandlung => decide (pruefungVwGH m art133Fehlt = .zurueckweisen)

/-- **Satz (lageunabhängig):** Das Ergebnis hängt nicht von der Lage des Verfahrens ab. -/
theorem zurueckweisungsbeschluss_lageunabhaengig (l : Verfahrenslage) (m : Revisionsmaengel) (b : Bool) :
    zurueckweisungsbeschluss l m b = decide (pruefungVwGH m b = .zurueckweisen) := by
  cases l <;> rfl

/-! ## § 35 VwGG: Abweisung und Aufhebung ohne weiteres Verfahren -/

/-- § 35 Abs 1 VwGG: Revisionen, deren Inhalt erkennen lässt, dass die behaupteten Rechtsverletzungen nicht vorliegen, sind ohne weiteres Verfahren als unbegründet
    abzuweisen. Eingang: die Wertung, ob der Inhalt das erkennen lässt; `ja`: abzuweisen, `nein`: Abs 1 begründet keine Abweisung.
    Bewusst triviale Abbildung (Identität): Abs 1 nennt als einzige Voraussetzung die Erkennbarkeit aus dem Inhalt.
    @key p35/abs1 -/
def abweisungOhneVerfahren (inhaltLaesstKeineRechtsverletzungErkennen : Wertung) : Wertung := inhaltLaesstKeineRechtsverletzungErkennen

/-- **Satz (alle Ausgänge):** Die Abweisung ohne Verfahren folgt der Wertung unverändert. -/
theorem abweisungOhneVerfahren_faelle :
    abweisungOhneVerfahren .ja = .ja ∧ abweisungOhneVerfahren .nein = .nein ∧ abweisungOhneVerfahren .offen = .offen := by
  decide

/-- § 35 Abs 2 VwGG: Das angefochtene Erkenntnis oder der angefochtene Beschluss ist ohne weiteres Verfahren aufzuheben, wenn dem Verfahren keine Mitbeteiligten
    beizuziehen sind (Z 1), sich schon aus dem Erkenntnis ergibt, dass eine der behaupteten Rechtsverletzungen vorliegt (Z 2, Wertung), und die Partei im Sinn des
    § 21 Abs 1 Z 2 in einer Revisionsbeantwortung oder innerhalb einer ihr gesetzten angemessenen Frist nichts vorgebracht hat, was geeignet ist, das Vorliegen
    der Rechtsverletzung als nicht gegeben erkennen zu lassen (Z 3, Wertung).
    @key p35/abs2/satz1
    @key p35/abs2/z1
    @key p35/abs2/z2
    @key p35/abs2/z3 -/
def aufhebungOhneVerfahren (mitbeteiligteBeizuziehen : Bool) (rechtsverletzungErsichtlich nichtsGeeignetesVorgebracht : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!mitbeteiligteBeizuziehen)) (Wertung.und rechtsverletzungErsichtlich nichtsGeeignetesVorgebracht)

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Sind Mitbeteiligte beizuziehen, ist die Aufhebung ohne Verfahren ausgeschlossen, auch bei offenen Z 2 und 3;
    sonst rechnen Z 2 und Z 3 nach Kleene. -/
theorem aufhebungOhneVerfahren_faelle :
    aufhebungOhneVerfahren true .ja .ja = .nein ∧ aufhebungOhneVerfahren true .offen .offen = .nein ∧
    aufhebungOhneVerfahren false .ja .ja = .ja ∧ aufhebungOhneVerfahren false .ja .nein = .nein ∧
    aufhebungOhneVerfahren false .nein .offen = .nein ∧ aufhebungOhneVerfahren false .ja .offen = .offen := by
  decide

/-- **Satz (Monotonie):** Entscheidet man die Wertungen der Z 2 und 3, verfeinert sich das Ergebnis. -/
theorem aufhebungOhneVerfahren_mono (mb : Bool) {a a' b b' : Wertung} (ha : Wertung.Verfeinert a a') (hb : Wertung.Verfeinert b b') :
    Wertung.Verfeinert (aufhebungOhneVerfahren mb a b) (aufhebungOhneVerfahren mb a' b') := by
  cases mb
  · exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono ha hb)
  · cases a <;> cases a' <;> cases b <;> cases b' <;> simp_all [aufhebungOhneVerfahren, Wertung.und, Wertung.ofBool, Wertung.Verfeinert]

/-! ## § 36 und § 37a VwGG: Revisionsbeantwortung und Fortführung -/

/-- Ergebnis der Aufforderung zur Revisionsbeantwortung beim Verwaltungsgerichtshof. -/
inductive Aufforderung where
  /-- Die Revision eignet sich nicht zur weiteren Behandlung: § 36 Abs 1 und 2 greifen nicht. -/
  | nichtAnwendbar
  /-- Die Frist endet am angegebenen Tag. -/
  | fristEnde (ende : Tag)
  /-- Eine Frist von mehr als acht Wochen ist nicht zulässig gesetzt. -/
  | fristUnzulaessig
  deriving DecidableEq, Repr

/-- § 36 Abs 1 und 2 VwGG: Erweist sich eine außerordentliche Revision zur weiteren Behandlung als geeignet (`pruefungVwGH` ergibt `fortgang`), fordert der
    Verwaltungsgerichtshof die anderen Parteien (Abs 1) und im Fall des § 29 den zuständigen Bundesminister bzw. die Landesregierung (Abs 2) auf, binnen einer mit
    höchstens acht Wochen festzusetzenden Frist eine Revisionsbeantwortung einzubringen. Der Wortlaut nennt nur die außerordentliche Revision (`ausserordentlich`);
    für die ordentliche Revision gilt § 36 Abs 1 und 2 nicht (`nichtAnwendbar`).
    @key p36/abs1
    @key p36/abs2 -/
def aufforderungBeantwortung (k : Kalender) (ausserordentlich : Bool) (m : Revisionsmaengel) (art133Fehlt : Bool) (zustellung : Tag) (wochen : Nat) : Aufforderung :=
  if ausserordentlich && decide (pruefungVwGH m art133Fehlt = .fortgang) then
    (match beantwortungsfristEnde k zustellung wochen with
     | some e => .fristEnde e
     | none => .fristUnzulaessig)
  else .nichtAnwendbar

/-- **Satz (Grenzfälle, beidseitig):** Zustellung Montag, 7. 12. 2026: acht Wochen enden Montag, 1. 2. 2027; neun Wochen sind unzulässig; bei einer Revision,
    die sich nicht eignet, greift die Bestimmung nicht. -/
theorem aufforderungBeantwortung_faelle :
    aufforderungBeantwortung kalender2026 true ⟨false, false, false, false, false⟩ false (tagNr 2026 12 7) 8 = .fristEnde (tagNr 2027 2 1) ∧
    aufforderungBeantwortung kalender2026 true ⟨false, false, false, false, false⟩ false (tagNr 2026 12 7) 9 = .fristUnzulaessig ∧
    aufforderungBeantwortung kalender2026 true ⟨false, false, false, false, true⟩ false (tagNr 2026 12 7) 8 = .nichtAnwendbar ∧
    aufforderungBeantwortung kalender2026 true ⟨false, false, false, false, false⟩ true (tagNr 2026 12 7) 8 = .nichtAnwendbar ∧
    aufforderungBeantwortung kalender2026 false ⟨false, false, false, false, false⟩ false (tagNr 2026 12 7) 8 = .nichtAnwendbar := by
  decide +kernel

/-- § 36 Abs 3 VwGG: Nach Ablauf der Fristen gemäß Abs 1 und 2 sind den anderen Parteien die eingelangten Revisionsbeantwortungen zuzustellen. Dieselbe Rechnung
    wie bei der Vorlage im Vorverfahren (`AustrianLawLean.VwGG.AufschiebendeWirkung.vorlageNachFristen`).
    @key p36/abs3 -/
def zustellungBeantwortungen (heute ende1 : Tag) (ende2 : Option Tag) : Bool := vorlageNachFristen heute ende1 ende2

/-- **Satz (Gleichlauf):** Die Zustellung der Beantwortungen ist möglich, wenn die Vorlage nach § 30a Abs 6 möglich wäre; Grenzfälle am Endtag und am Tag danach. -/
theorem zustellungBeantwortungen_wie_vorlage (h e1 : Tag) (e2 : Option Tag) :
    zustellungBeantwortungen h e1 e2 = vorlageNachFristen h e1 e2 ∧
    zustellungBeantwortungen 100 100 none = false ∧ zustellungBeantwortungen 101 100 none = true := by
  exact ⟨rfl, by decide, by decide⟩

/-- § 37a VwGG: Das Verfahren ist auch dann fortzuführen, wenn Revisionsbeantwortungen oder die im § 37 genannten Schriftsätze nicht eingebracht wurden.
    Eingänge: Beantwortung eingebracht, Schriftsatz eingebracht.
    Bewusst konstante Abbildung: Der Satz knüpft die Fortführung an keinen der beiden Eingänge; die Funktion hält diese Unerheblichkeit fest.
    @key p37a/t1 -/
def fortzufuehren : Bool → Bool → Bool
  | _, _ => true

/-- **Satz (unabhängig vom Einlangen):** Das Verfahren wird in allen vier Fällen fortgeführt. -/
theorem fortzufuehren_immer (a b : Bool) : fortzufuehren a b = true := rfl

end AustrianLawLean.VwGG.Einstellung
