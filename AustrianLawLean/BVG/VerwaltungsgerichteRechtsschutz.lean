import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Wertung

/-!
# Rechtsschutz vor den Verwaltungsgerichten: Gerichte, Beschwerde, Revision und Fristsetzung (Art 129, 132 und 133 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 129 (`NOR40197299`), Art. 132 (`NOR40197302`), Art. 133 (`NOR40201324`).

Das Modul erfasst, was an Art 129, 132 und 133 B-VG eine Rechenregel hat: die Zahl und Art der Verwaltungsgerichte (neun Landesverwaltungsgerichte, Bundesverwaltungsgericht, Bundesfinanzgericht), den Kreis der Beschwerdeberechtigten gegen Bescheide, gegen die Ausübung unmittelbarer Befehls- und Zwangsgewalt und wegen Verletzung der Entscheidungspflicht samt der Erschöpfung des Instanzenzuges im eigenen Wirkungsbereich der Gemeinde (Art 132), die Zuständigkeiten des Verwaltungsgerichtshofes samt Ausschluss der Rechtssachen des Verfassungsgerichtshofes, die Ermessensschranke, die Voraussetzungen der Revision (grundsätzliche Bedeutung, geringe Geldstrafe) und den Kreis der Revisionsberechtigten und Antragsberechtigten auf Fristsetzung (Art 133). Verweise auf vorhandene Module stehen nur im Text, nicht im Code (keine Importe, keine Sätze dorthin): die Beschwerdefrist und die Säumnisbeschwerde nach dem VwGVG (`VwGVG.Beschwerde`), die Beschwerde an den Verfassungsgerichtshof nach Art 144 (`Beschwerde`) und die Individualbeschwerde (`Individualantrag`). Organisation, Besetzung und Geschäftsverteilung (Art 135 bis 136) stehen in `VerwaltungsgerichteOrganisation`. Art 130, 131 und 134 sind nicht Teil dieses Pakets und werden nur im Text genannt.

Zitate:
* **Art. 129 B-VG:**
  * Art 129 Satz 1: „Für jedes Land besteht ein Verwaltungsgericht des Landes.“
  * Art 129 Satz 2: „Für den Bund bestehen ein als Bundesverwaltungsgericht zu bezeichnendes Verwaltungsgericht des Bundes und ein als Bundesfinanzgericht zu bezeichnendes Verwaltungsgericht des Bundes für Finanzen.“
* **Art. 132 B-VG:**
  * Art 132 Abs 1 Satz 1: „Gegen den Bescheid einer Verwaltungsbehörde kann wegen Rechtswidrigkeit Beschwerde erheben:“
  * Art 132 Abs 1 Z 1: „wer durch den Bescheid in seinen Rechten verletzt zu sein behauptet;“
  * Art 132 Abs 1 Z 2: „der zuständige Bundesminister in Rechtssachen in einer Angelegenheit der Art. 11, 12, 14 Abs. 2 und 3 und 14a Abs. 3 und 4.“
  * Art 132 Abs 2: „Gegen die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt kann wegen Rechtswidrigkeit Beschwerde erheben, wer durch sie in seinen Rechten verletzt zu sein behauptet.“
  * Art 132 Abs 3: „Wegen Verletzung der Entscheidungspflicht kann Beschwerde erheben, wer im Verwaltungsverfahren als Partei zur Geltendmachung der Entscheidungspflicht berechtigt zu sein behauptet.“
  * Art 132 Abs 4: „Wer in anderen als den in Abs. 1 und 2 genannten Fällen und in den Fällen, in denen ein Gesetz gemäß Art. 130 Abs. 2 eine Zuständigkeit der Verwaltungsgerichte vorsieht, wegen Rechtswidrigkeit Beschwerde erheben kann, bestimmen die Bundes- oder Landesgesetze.“
  * Art 132 Abs 5: „In den Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde kann Beschwerde beim Verwaltungsgericht erst nach Erschöpfung des Instanzenzuges erhoben werden.“
* **Art. 133 B-VG:**
  * Art 133 Abs 1 Satz 1: „Der Verwaltungsgerichtshof erkennt über“
  * Art 133 Abs 1 Z 1: „Revisionen gegen das Erkenntnis eines Verwaltungsgerichtes wegen Rechtswidrigkeit;“
  * Art 133 Abs 1 Z 2: „Anträge auf Fristsetzung wegen Verletzung der Entscheidungspflicht durch ein Verwaltungsgericht;“
  * Art 133 Abs 1 Z 3: „Kompetenzkonflikte zwischen Verwaltungsgerichten oder zwischen einem Verwaltungsgericht und dem Verwaltungsgerichtshof.“
  * Art 133 Abs 2: „Durch Bundes- oder Landesgesetz können sonstige Zuständigkeiten des Verwaltungsgerichtshofes zur Entscheidung über Anträge eines ordentlichen Gerichtes auf Feststellung der Rechtswidrigkeit eines Bescheides oder eines Erkenntnisses eines Verwaltungsgerichtes vorgesehen werden.“
  * Art 133 Abs 2a: „Der Verwaltungsgerichtshof erkennt über die Beschwerde einer Person, die durch den Verwaltungsgerichtshof in Ausübung seiner gerichtlichen Zuständigkeiten in ihren Rechten gemäß der DSGVO verletzt zu sein behauptet.“
  * Art 133 Abs 3: „Rechtswidrigkeit liegt nicht vor, soweit das Verwaltungsgericht Ermessen im Sinne des Gesetzes geübt hat.“
  * Art 133 Abs 4 Satz 1: „Gegen ein Erkenntnis des Verwaltungsgerichtes ist die Revision zulässig, wenn sie von der Lösung einer Rechtsfrage abhängt, der grundsätzliche Bedeutung zukommt, insbesondere weil das Erkenntnis von der Rechtsprechung des Verwaltungsgerichtshofes abweicht, eine solche Rechtsprechung fehlt oder die zu lösende Rechtsfrage in der bisherigen Rechtsprechung des Verwaltungsgerichtshofes nicht einheitlich beantwortet wird.“
  * Art 133 Abs 4 Satz 2: „Hat das Erkenntnis nur eine geringe Geldstrafe zum Gegenstand, kann durch Bundesgesetz vorgesehen werden, dass die Revision unzulässig ist.“
  * Art 133 Abs 5: „Von der Zuständigkeit des Verwaltungsgerichtshofes ausgeschlossen sind Rechtssachen, die zur Zuständigkeit des Verfassungsgerichtshofes gehören.“
  * Art 133 Abs 6 Satz 1: „Gegen das Erkenntnis eines Verwaltungsgerichtes kann wegen Rechtswidrigkeit Revision erheben:“
  * Art 133 Abs 6 Z 1: „wer durch das Erkenntnis in seinen Rechten verletzt zu sein behauptet;“
  * Art 133 Abs 6 Z 2: „die belangte Behörde des Verfahrens vor dem Verwaltungsgericht;“
  * Art 133 Abs 6 Z 3 Satz 1: „der zuständige Bundesminister in den im Art. 132 Abs. 1 Z 2 genannten Rechtssachen.“
  * Art 133 Abs 7: „Wegen Verletzung der Entscheidungspflicht kann einen Antrag auf Fristsetzung stellen, wer im Verfahren vor dem Verwaltungsgericht als Partei zur Geltendmachung der Entscheidungspflicht berechtigt zu sein behauptet.“
  * Art 133 Abs 8: „Wer in anderen als den in Abs. 6 genannten Fällen wegen Rechtswidrigkeit Revision erheben kann, bestimmen die Bundes- oder Landesgesetze.“
  * Art 133 Abs 9 Satz 1: „Auf die Beschlüsse der Verwaltungsgerichte sind die für ihre Erkenntnisse geltenden Bestimmungen dieses Artikels sinngemäß anzuwenden.“
  * Art 133 Abs 9 Satz 2: „Inwieweit gegen Beschlüsse der Verwaltungsgerichte Revision erhoben werden kann, bestimmt das die Organisation und das Verfahren des Verwaltungsgerichtshofes regelnde besondere Bundesgesetz.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, je Artikel, mit Text, erste zehn Treffer): Art 129 ohne Treffer, Art 132 fünf Treffer, Art 133 fünf Treffer (kein Artikel mit mehr als zehn Treffern); VwGH und VfGH nicht abgefragt. Die neun verschiedenen Rechtssätze (RG0000160 steht bei beiden Artikeln) sind Rechtsprechung der ordentlichen Gerichte zu Nebenfragen (Amtshaftung, Kosten, Rechtskraft, Disziplinarrecht der Rechtsanwälte); keiner betrifft die Rechenregeln des Moduls. Gelesen und eingeordnet:

* OLG RG0000160 (`ECLI:AT:OLG0639:2019:RG0000160`, 5R154/18h; zu Art 132 und Art 133): »Eine Säumnisbeschwerde nach Art 132 Abs 3 B-VG an die Verwaltungsgerichte (Art 130 Abs 1 Z 3 B-VG) und ein Fristsetzungsantrag nach Art 133 Abs 7 B-VG an den Verwaltungsgerichtshof (Art 133 Abs 1 Z 2 B-VG) sind als Schadenersatzanspruch nach dem AHG jeweils analog TP 2 RAT zu entlohnen.« Der Rechtssatz zeigt die Zuordnung, die das Modell verwendet (Säumnisbeschwerde an das Verwaltungsgericht, Fristsetzungsantrag an den Verwaltungsgerichtshof); sein Gegenstand, die Entlohnung nach dem Rechtsanwaltstarif, ist nicht modelliert.
* OGH RS0050264 (`ECLI:AT:OGH0002:1981:RS0050264`; zu Art 132): »Die Säumnisbeschwerde gemäß Art 132 B-VG ist ein Rechtsmittel im Sinne des § 2 Abs 2 AHG.« Betrifft das Amtshaftungsrecht und nicht die Berechtigung zur Beschwerde; nicht modelliert.
* OGH RS0053662 (`ECLI:AT:OGH0002:1991:RS0053662`; zu Art 132): »Verletzt die Abgabenbehörde zweiter Instanz, gleichviel, ob sie als Rechtsmittelbehörde oder als funktionell erstinstanzliche Behörde einschreitet, ihre Entscheidungspflicht, kann ihre Untätigkeit nicht mehr im Verwaltungsverfahren, sondern nur mehr mit Säumnisbeschwerde an den VwGH nach Art 132 B-VG bekämpft werden.« Der Rechtssatz stammt aus 1991 und nennt den Verwaltungsgerichtshof als Adressaten der Säumnisbeschwerde; nach dem geltenden Wortlaut ist es das Verwaltungsgericht (siehe RG0000160). Als Rechtsprechung zur früheren Fassung eingeordnet, nicht angewendet.
* OGH RS0054037 (`ECLI:AT:OGH0002:1984:RS0054037`; zu Art 132): »Die Säumnisbeschwerde gemäß Art 132 B-VG kann auch in Rechtsangelegenheiten erhoben werden, die in den eigenen Wirkungsbereich der Gemeinde fallen.« Der Rechtssatz stammt aus 1984 und betrifft die frühere Fassung (Beschwerde an den Verwaltungsgerichtshof). Der geltende Art 132 Abs 5 verlangt für „Beschwerde beim Verwaltungsgericht“ in diesen Angelegenheiten die Erschöpfung des Instanzenzuges und nimmt die Säumnisbeschwerde im Text nicht aus. Ob der Rechtssatz unter dem geltenden Wortlaut weiter gilt, ist nicht geprüft; das Modell lässt die Säumnisbeschwerde vor der Erschöpfung `offen` (`gemeinde_instanzenzug_wege`) und nennt die Frage unter den Wortlautfragen.
* RS0121338 (`ECLI:AT:AUSL000:2003:RS0121338`; zu Art 132): »Eine Säumnisbeschwerde nach Art 132 B-VG ist ein wirksamer Rechtsbehelf gegen eine überlange Verfahrensdauer« Der Rechtssatz fasst Rechtsprechung des Europäischen Gerichtshofes für Menschenrechte zusammen; nicht modelliert.
* OGH RS0130585 (`ECLI:AT:OGH0002:2015:RS0130585`; zu Art 133): »Die außerordentliche Revision an den Verwaltungsgerichtshof nach der Verwaltungsgerichtsbarkeits-Novelle 2012 ist kein den Eintritt der Rechtskraft hemmendes Rechtsmittel« Betrifft die Bindung der Zivilgerichte an Erkenntnisse der Verwaltungsgerichte; die Rechtskraft ist nicht modelliert.
* OGH RS0119640 (`ECLI:AT:OGH0002:2005:RS0119640`; zu Art 133), OGH RS0045740 (`ECLI:AT:OGH0002:1987:RS0045740`) und OGH RS0120749 (`ECLI:AT:OGH0002:2006:RS0120749`): Diese drei Rechtssätze betreffen die Oberste Berufungs- und Disziplinarkommission und weisungsfreie Kollegialbehörden mit richterlichem Einschlag, die der Rechtssatz unter Art 133 Z 4 beziehungsweise Art 133 Abs 4 (jeweils in einer früheren Fassung) einordnet. Der geltende Art 133 hat in Abs 1 nur die Ziffern 1 bis 3, Abs 4 regelt die Zulässigkeit der Revision; die Rechtssätze beziehen sich also auf eine Fassung vor der Verwaltungsgerichtsbarkeits-Novelle 2012 und sind für das Modell nicht einschlägig. Sie werden nicht zitiert.

## Spannungen

Keine belegten Spannungen: Die einzige Rechtsprechung, die zu Art 132 und 133 vorliegt (siehe oben), gehört zur früheren Fassung oder zu Nebenfragen; ein Auseinandergehen von geltendem Wortlaut und Rechtsprechung ist nicht belegt.

## Befunde

**Wortlautfragen, die das Modell offenlässt (nicht entscheidet):**
* Ob Art 132 Abs 5 (Erschöpfung des Instanzenzuges im eigenen Wirkungsbereich der Gemeinde) auch die Säumnisbeschwerde nach Abs 3 trifft, sagt der Text nicht ausdrücklich (Abs 5 spricht von „Beschwerde beim Verwaltungsgericht“ ohne Einschränkung, die Rechtsprechung zur früheren Fassung ging vom Gegenteil aus); das Modell wendet Abs 5 auf Bescheid, Befehls- und Zwangsgewalt und sonstige Fälle an und lässt die Säumnisbeschwerde vor der Erschöpfung `offen` (`gemeinde_instanzenzug_wege`).
* Ob die Parteistellung für die Säumnisbeschwerde (im Verwaltungsverfahren, Abs 3) und für den Antrag auf Fristsetzung (im Verfahren vor dem Verwaltungsgericht, Art 133 Abs 7) dieselbe Person betrifft, sagt der Text nicht; das Modell führt zwei getrennte Eingaben (`fristsetzung_gleiche_form_getrennte_eingabe`).
* Ob eine Behauptung, in Rechten verletzt zu sein, genügt oder die Verletzung bestehen muss, entscheidet der Wortlaut („zu sein behauptet“): Das Modell verlangt nur die Behauptung; ob die Beschwerde begründet ist, gehört zur Sache und ist nicht Teil der Berechtigung.
* Was „geringe Geldstrafe“ (Art 133 Abs 4 Satz 2) ist, sagt der Text nicht; das Bundesgesetz bestimmt es, das Modell nimmt die Eigenschaft als Wertung.
* Wann eine Rechtsfrage „grundsätzliche Bedeutung“ hat, ist unbestimmt; „insbesondere“ nennt drei Beispiele (Abweichung von der Rechtsprechung, fehlende Rechtsprechung, uneinheitliche Rechtsprechung), die Aufzählung ist nicht abschließend, und das Modell hat dafür ein eigenes Feld.

**Befunde zu den Rechenregeln:**
* **Elf Verwaltungsgerichte (`elf_verwaltungsgerichte`):** Neun Länder haben je eines, der Bund zwei; der Verwaltungsgerichtshof ist keines davon (`verwaltungsgerichtshof_kein_verwaltungsgericht`).
* **Der Bundesminister darf nur in den genannten Angelegenheiten Beschwerde und Revision erheben (`minister_nur_in_den_angelegenheiten`):** Art 11, 12, 14 Abs 2 und 3, 14a Abs 3 und 4; für andere Angelegenheiten sagt Art 132 Abs 1 Z 2 nichts (`offen`). Beschwerde und Revision haben denselben Kreis (`minister_beschwerde_wie_revision`), weil Art 133 Abs 6 Z 3 auf Art 132 Abs 1 Z 2 verweist.
* **Feststehend schlägt offen (`gemeinde_vor_erschoepfung_nein`):** Im eigenen Wirkungsbereich der Gemeinde ist die Beschwerde (außer der Säumnisbeschwerde) vor der Erschöpfung des Instanzenzuges `nein`, auch wenn die Berechtigung sonst offen wäre.
* **Fristsetzungsantrag und Säumnisbeschwerde haben dieselbe Form, aber getrennte Eingaben (`fristsetzung_gleiche_form_getrennte_eingabe`):** Wer behauptet, im jeweiligen Verfahren als Partei zur Geltendmachung der Entscheidungspflicht berechtigt zu sein.
* **Der Verwaltungsgerichtshof ist nicht zuständig, wenn der Verfassungsgerichtshof es ist (`vfgh_zustaendig_schliesst_aus`),** auch wenn die Art des Verfahrens sonst zum Verwaltungsgerichtshof passt.
* **Ermessen schließt Rechtswidrigkeit nur aus, wenn es im Sinn des Gesetzes geübt wurde (`ermessen_beispiele`);** wurde es nicht geübt, bleibt es offen.
* **Die Revision bei geringer Geldstrafe fällt nur weg, wenn ein Bundesgesetz das vorsieht (`revision_geringe_geldstrafe`):** Ohne Bundesgesetz hilft die geringe Geldstrafe nicht; mit Bundesgesetz schlägt sie auch offene Voraussetzungen; bei offener Geringfügigkeit bleibt es offen.
* **Die Revisionsberechtigung der Behörde hängt an keiner Behauptung (`revisionsberechtigt_beispiele`):** Die belangte Behörde ist berechtigt, der Betroffene nur, wenn er die Verletzung behauptet.

**Annahmen:** (1) Die Zahl der Länder ist neun (Art 2 Abs 2); Wien ist ein Land. (2) „Behauptet“ ist eine Tatsache der Eingabe (Bool); ob die Behauptung zutrifft, ist nicht Gegenstand. (3) Wertungen (gesetzliche Vorsehung, grundsätzliche Bedeutung, geringe Geldstrafe, Zuständigkeit des Verfassungsgerichtshofes, Ermessensübung) sind `Wertung` mit Voreinstellung `offen` oder ohne Voreinstellung. (4) Die Fristen der Beschwerde (vier und sechs Wochen) und die Säumnisfrist stehen im VwGVG (`VwGVG.Beschwerde`), nicht im B-VG; die Revisionsfrist steht im VwGG und ist nicht modelliert. (5) Art 130 und 131 (Gegenstände der Beschwerde, Zuständigkeit der Verwaltungsgerichte) sind nicht Teil dieses Pakets; Art 132 Abs 1 bis 3 wird in dieser Form gelesen.

**Mutationstest** (`tools/mutiere.py`, 15. Dezember 2026, nach der Korrekturrunde): 59 Mutanten, 57 gültig, 52 getötet, 5 überlebt, 2 ungültig (Fehler in einer Definition). Überlebende: (1) `berechtigungOhneGemeindeschranke`, `saeumnisBerechtigung` gegen `fristsetzungsantragBerechtigt` im Weg `saeumnis`: gleichwertig, beide Funktionen haben denselben Rumpf (`fristsetzung_gleiche_form_getrennte_eingabe`); sie sind getrennt, weil die Eingaben verschieden sind. (2) bis (5) `vwghZustaendig`, `grundsaetzlicheBedeutung` (Umordnung der Verknüpfung) und zwei Vertauschungen in `revisionZulaessig`: gleichwertig, `Wertung.und` und `Wertung.oder` sind kommutativ und assoziativ. Sätze ohne brechenden Mutanten: `jedes_land_hat_eines` und `verwaltungsgerichtshof_kein_verwaltungsgericht`; die von Hand gebauten Mutanten (Bundesfinanzgericht durch Verwaltungsgerichtshof ersetzt; Wien aus `alleLaender` gestrichen) brechen sie (1 beziehungsweise 2 Fehler). Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert art133/abs6/z3/satz2: Anmerkung des RIS zu einer aufgehobenen Ziffer (Z 4), kein Normtext
* @nicht-modelliert art133/abs9/satz1: Verweis auf die sinngemäße Anwendung der Bestimmungen des Artikels auf Beschlüsse der Verwaltungsgerichte; die Rechenregeln stehen in den verwiesenen Absätzen
* @nicht-modelliert art133/abs9/satz2: Verweis auf das besondere Bundesgesetz über die Organisation und das Verfahren des Verwaltungsgerichtshofes für die Revision gegen Beschlüsse; der Inhalt steht nicht im B-VG

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 129, 132, 133 B-VG: elf Verwaltungsgerichte, Beschwerdeberechtigte, Erschöpfung des Instanzenzuges bei Gemeinden, Zuständigkeit des Verwaltungsgerichtshofes, Ermessen, Revision bei grundsätzlicher Bedeutung, Revisionsberechtigte, Fristsetzung | `elf_verwaltungsgerichte`, `minister_nur_in_den_angelegenheiten`, `gemeinde_vor_erschoepfung_nein`, `vfgh_zustaendig_schliesst_aus`, `revision_zulaessig_beispiele`, `minister_beschwerde_wie_revision`

namespace AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz

open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Die Verwaltungsgerichte (Art 129) -/

/-- Die Gerichte der Verwaltungsgerichtsbarkeit. -/
inductive Gericht where
  /-- Das Verwaltungsgericht eines Landes (Art 129 Satz 1). -/
  | landesgericht (land : Bundesland)
  /-- Das Bundesverwaltungsgericht (Art 129 Satz 2). -/
  | bundesverwaltungsgericht
  /-- Das Bundesfinanzgericht, das Verwaltungsgericht des Bundes für Finanzen (Art 129 Satz 2). -/
  | bundesfinanzgericht
  /-- Der Verwaltungsgerichtshof (Art 133); er ist kein Verwaltungsgericht im Sinn des Art 129. -/
  | verwaltungsgerichtshof
  deriving DecidableEq, Repr

/-- Die neun Länder (Art 2 Abs 2 B-VG). -/
def alleLaender : List Bundesland :=
  [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol, .vorarlberg, .wien]

/-- Jedes Land kommt in der Liste genau einmal vor (die Liste ist vollständig). -/
theorem alleLaender_vollstaendig (l : Bundesland) : l ∈ alleLaender := by
  cases l <;> decide

/-- Art 129 Satz 1 und 2: Für jedes Land besteht ein Verwaltungsgericht des Landes; für den Bund bestehen ein
    Bundesverwaltungsgericht und ein Bundesfinanzgericht.
    @key art129/t1/satz1
    @key art129/t1/satz2 -/
def verwaltungsgerichte : List Gericht :=
  alleLaender.map Gericht.landesgericht ++ [Gericht.bundesverwaltungsgericht, Gericht.bundesfinanzgericht]

/-- Elf Verwaltungsgerichte: neun der Länder, zwei des Bundes. -/
theorem elf_verwaltungsgerichte : verwaltungsgerichte.length = 11 := by decide

/-- Jedes Land hat ein Verwaltungsgericht. -/
theorem jedes_land_hat_eines (l : Bundesland) : Gericht.landesgericht l ∈ verwaltungsgerichte := by
  unfold verwaltungsgerichte
  exact List.mem_append_left _ (List.mem_map_of_mem (alleLaender_vollstaendig l))

/-- Der Verwaltungsgerichtshof gehört nicht zu den Verwaltungsgerichten des Art 129. -/
theorem verwaltungsgerichtshof_kein_verwaltungsgericht :
    Gericht.verwaltungsgerichtshof ∉ verwaltungsgerichte := by
  decide

/-! ## Die Beschwerde an das Verwaltungsgericht (Art 132) -/

/-- Der Weg der Beschwerde (Art 132 Abs 1 bis 4). -/
inductive Rechtsschutzweg where
  /-- Beschwerde gegen den Bescheid einer Verwaltungsbehörde (Abs 1). -/
  | bescheid
  /-- Beschwerde gegen die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt (Abs 2). -/
  | befehlsUndZwangsgewalt
  /-- Beschwerde wegen Verletzung der Entscheidungspflicht (Abs 3). -/
  | saeumnis
  /-- Ein anderer Fall; wer beschwerdeberechtigt ist, bestimmen die Gesetze (Abs 4). -/
  | sonstigerFall
  deriving DecidableEq, Repr

/-- Die Angelegenheit, in der der Bundesminister beschwerdeberechtigt sein kann (Art 132 Abs 1 Z 2). -/
inductive Kompetenzgrundlage where
  /-- Art 11. -/
  | art11
  /-- Art 12. -/
  | art12
  /-- Art 14 Abs 2. -/
  | art14Abs2
  /-- Art 14 Abs 3. -/
  | art14Abs3
  /-- Art 14a Abs 3. -/
  | art14aAbs3
  /-- Art 14a Abs 4. -/
  | art14aAbs4
  /-- Jede andere Angelegenheit. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 132 Abs 1 Z 2: Der zuständige Bundesminister ist in Rechtssachen in einer Angelegenheit der Art 11, 12,
    14 Abs 2 und 3 und 14a Abs 3 und 4 berechtigt.
    @key art132/abs1/z2 -/
def ministerAngelegenheit : Kompetenzgrundlage → Bool
  | .andere => false
  | _ => true

/-- Ein Beschwerdefall. Jede Tatsache ist Pflichtfeld; die Wertung hat die Voreinstellung `offen`. -/
structure Beschwerdefall where
  /-- Der Weg. -/
  weg : Rechtsschutzweg
  /-- Behauptet die Person, durch den Bescheid beziehungsweise die Ausübung der Befehls- und Zwangsgewalt in ihren
      Rechten verletzt zu sein? -/
  behauptetRechtsverletzung : Bool
  /-- Behauptet die Person, im Verwaltungsverfahren als Partei zur Geltendmachung der Entscheidungspflicht berechtigt
      zu sein (Abs 3)? Die Parteistellung im Verfahren vor dem Verwaltungsgericht (Art 133 Abs 7) ist eine eigene
      Eingabe von `fristsetzungsantragBerechtigt`. -/
  behauptetParteiBerechtigt : Bool
  /-- Ist die Person der zuständige Bundesminister? -/
  zustaendigerBundesminister : Bool
  /-- Die Angelegenheit der Rechtssache. -/
  angelegenheit : Kompetenzgrundlage
  /-- Bei einem sonstigen Fall: sehen Bundes- oder Landesgesetze die Beschwerde vor (Abs 4)? -/
  gesetzlichVorgesehen : Wertung := .offen
  /-- Betrifft die Angelegenheit den eigenen Wirkungsbereich der Gemeinde? -/
  eigenerWirkungsbereichGemeinde : Bool
  /-- Ist der Instanzenzug erschöpft? -/
  instanzenzugErschoepft : Bool
  deriving DecidableEq, Repr

/-- Art 132 Abs 3: Wegen Verletzung der Entscheidungspflicht kann Beschwerde erheben, wer im Verwaltungsverfahren als
    Partei zur Geltendmachung der Entscheidungspflicht berechtigt zu sein behauptet. Die Behauptung genügt (`ja`);
    ohne sie sagt der Text nichts (`offen`).
    @key art132/abs3 -/
def saeumnisBerechtigung (behauptetParteiImVerwaltungsverfahren : Bool) : Wertung :=
  if behauptetParteiImVerwaltungsverfahren then .ja else .offen

/-- Art 133 Abs 7: Wegen Verletzung der Entscheidungspflicht kann einen Antrag auf Fristsetzung stellen, wer im
    Verfahren vor dem Verwaltungsgericht als Partei zur Geltendmachung der Entscheidungspflicht berechtigt zu sein
    behauptet. Eigene Eingabe, weil es um die Parteistellung im Verfahren vor dem Verwaltungsgericht geht, nicht im
    Verwaltungsverfahren. Die Behauptung genügt (`ja`); ohne sie `offen`.
    @key art133/abs7 -/
def fristsetzungsantragBerechtigt (behauptetParteiImVerfahrenVorDemVerwaltungsgericht : Bool) : Wertung :=
  if behauptetParteiImVerfahrenVorDemVerwaltungsgericht then .ja else .offen

/-- Die Berechtigung ohne die Gemeindeschranke des Abs 5. -/
def berechtigungOhneGemeindeschranke (f : Beschwerdefall) : Wertung :=
  match f.weg with
  | .bescheid =>
    if f.behauptetRechtsverletzung then .ja
    else if f.zustaendigerBundesminister && ministerAngelegenheit f.angelegenheit then .ja
    else .offen
  | .befehlsUndZwangsgewalt => if f.behauptetRechtsverletzung then .ja else .offen
  | .saeumnis => saeumnisBerechtigung f.behauptetParteiBerechtigt
  | .sonstigerFall => f.gesetzlichVorgesehen

/-- Art 132: Wer Beschwerde erheben kann. Abs 1 Z 1: wer durch den Bescheid in seinen Rechten verletzt zu sein
    behauptet; Z 2: der zuständige Bundesminister in den dort genannten Angelegenheiten; Abs 2: wer durch die Ausübung
    unmittelbarer Befehls- und Zwangsgewalt in seinen Rechten verletzt zu sein behauptet; Abs 3: wer zur Geltendmachung
    der Entscheidungspflicht berechtigt zu sein behauptet; Abs 4: in anderen Fällen die Gesetze (Wertung); Abs 5: im
    eigenen Wirkungsbereich der Gemeinde erst nach Erschöpfung des Instanzenzuges. Feststehend schlägt offen: Vor der
    Erschöpfung ist die Beschwerde im eigenen Wirkungsbereich der Gemeinde `nein`, auch wenn die Berechtigung
    sonst offen ist. Ausgenommen ist die Säumnisbeschwerde (Abs 3): Ob Abs 5 sie trifft, sagt der Text nicht
    ausdrücklich und die Rechtsprechung zur früheren Fassung ging vom Gegenteil aus (RS0054037), daher bleibt sie
    vor der Erschöpfung `offen`. Wer keinen der Gründe erfüllt, bleibt `offen` (nie `nein`).
    @key art132/abs1/satz1
    @key art132/abs1/z1
    @key art132/abs2
    @key art132/abs4
    @key art132/abs5 -/
def beschwerdeberechtigt (f : Beschwerdefall) : Wertung :=
  if f.eigenerWirkungsbereichGemeinde && !f.instanzenzugErschoepft then
    (if f.weg = .saeumnis then Wertung.und (berechtigungOhneGemeindeschranke f) .offen else .nein)
  else berechtigungOhneGemeindeschranke f

/-- Beispielfall: Bescheid, die Person behauptet eine Rechtsverletzung. -/
def beispielBescheid : Beschwerdefall :=
  { weg := .bescheid, behauptetRechtsverletzung := true, behauptetParteiBerechtigt := false,
    zustaendigerBundesminister := false, angelegenheit := .andere, eigenerWirkungsbereichGemeinde := false,
    instanzenzugErschoepft := false }

/-- Jeder der vier Wege einzeln, beide Seiten: Mit Behauptung ja, ohne Behauptung offen. -/
theorem beschwerde_wege :
    beschwerdeberechtigt beispielBescheid = .ja ∧
    beschwerdeberechtigt { beispielBescheid with behauptetRechtsverletzung := false } = .offen ∧
    beschwerdeberechtigt { beispielBescheid with weg := .befehlsUndZwangsgewalt } = .ja ∧
    beschwerdeberechtigt { beispielBescheid with weg := .befehlsUndZwangsgewalt, behauptetRechtsverletzung := false } = .offen ∧
    beschwerdeberechtigt { beispielBescheid with weg := .saeumnis, behauptetParteiBerechtigt := true } = .ja ∧
    beschwerdeberechtigt { beispielBescheid with weg := .saeumnis, behauptetParteiBerechtigt := false } = .offen ∧
    beschwerdeberechtigt { beispielBescheid with weg := .sonstigerFall, gesetzlichVorgesehen := .ja } = .ja ∧
    beschwerdeberechtigt { beispielBescheid with weg := .sonstigerFall, gesetzlichVorgesehen := .nein } = .nein ∧
    beschwerdeberechtigt { beispielBescheid with weg := .sonstigerFall, gesetzlichVorgesehen := .offen } = .offen := by
  decide

/-- Beispielfall: Der Bundesminister ohne eigene Behauptung in der Angelegenheit `k`. -/
def beispielMinister (k : Kompetenzgrundlage) : Beschwerdefall :=
  { beispielBescheid with behauptetRechtsverletzung := false, zustaendigerBundesminister := true, angelegenheit := k }

/-- Der Bundesminister: In einer der genannten Angelegenheiten ist er berechtigt, auch ohne eigene Behauptung; in
    einer anderen Angelegenheit sagt Art 132 Abs 1 Z 2 nichts (`offen`); wer nicht der Bundesminister ist, auch nicht. -/
theorem minister_nur_in_den_angelegenheiten :
    beschwerdeberechtigt (beispielMinister .art11) = .ja ∧ beschwerdeberechtigt (beispielMinister .art14aAbs4) = .ja ∧
    beschwerdeberechtigt (beispielMinister .andere) = .offen ∧
    beschwerdeberechtigt { beispielMinister .art11 with zustaendigerBundesminister := false } = .offen := by
  decide

/-- Feststehend schlägt offen: Im eigenen Wirkungsbereich der Gemeinde ist die Beschwerde vor der Erschöpfung des
    Instanzenzuges `nein`, auch bei offener Berechtigung; nach der Erschöpfung gilt die allgemeine Berechtigung. -/
theorem gemeinde_vor_erschoepfung_nein (f : Beschwerdefall) (h1 : f.eigenerWirkungsbereichGemeinde = true)
    (h2 : f.instanzenzugErschoepft = false) (h3 : f.weg ≠ .saeumnis) : beschwerdeberechtigt f = .nein := by
  simp [beschwerdeberechtigt, h1, h2, h3]

/-- Nach der Erschöpfung entscheidet allein die allgemeine Berechtigung. -/
theorem gemeinde_nach_erschoepfung (f : Beschwerdefall) (h2 : f.instanzenzugErschoepft = true) :
    beschwerdeberechtigt f = berechtigungOhneGemeindeschranke f := by
  simp [beschwerdeberechtigt, h2]

/-- Beispielfall in der Gemeinde mit allen Behauptungen und gesetzlicher Vorsehung auf `ja`, auf dem Weg `w`. -/
def beispielGemeinde (w : Rechtsschutzweg) (erschoepft : Bool) : Beschwerdefall :=
  { beispielBescheid with weg := w, eigenerWirkungsbereichGemeinde := true, instanzenzugErschoepft := erschoepft, behauptetParteiBerechtigt := true, gesetzlichVorgesehen := .ja }

/-- Die Schranke gilt für Bescheid, Befehls- und Zwangsgewalt und sonstige Fälle: Vor der Erschöpfung ist die
    Beschwerde `nein`; bei der Säumnisbeschwerde bleibt sie `offen`; nach der Erschöpfung sind alle `ja`. -/
theorem gemeinde_instanzenzug_wege :
    beschwerdeberechtigt (beispielGemeinde .bescheid false) = .nein ∧
    beschwerdeberechtigt (beispielGemeinde .befehlsUndZwangsgewalt false) = .nein ∧
    beschwerdeberechtigt (beispielGemeinde .sonstigerFall false) = .nein ∧
    beschwerdeberechtigt (beispielGemeinde .saeumnis false) = .offen ∧
    (∀ w : Rechtsschutzweg, beschwerdeberechtigt (beispielGemeinde w true) = .ja) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro w; cases w <;> decide

/-- Voreinstellung: Ohne Entscheidung der gesetzlichen Vorsehung ist der sonstige Fall offen. -/
theorem sonstiger_fall_voreinstellung_offen :
    beschwerdeberechtigt { beispielBescheid with weg := .sonstigerFall } = .offen := by
  decide

/-! ## Die Zuständigkeit des Verwaltungsgerichtshofes (Art 133 Abs 1, 2, 2a und 5) -/

/-- Die Art des Verfahrens vor dem Verwaltungsgerichtshof. -/
inductive Verfahrensart where
  /-- Revision gegen das Erkenntnis eines Verwaltungsgerichtes wegen Rechtswidrigkeit (Abs 1 Z 1). -/
  | revision
  /-- Antrag auf Fristsetzung wegen Verletzung der Entscheidungspflicht durch ein Verwaltungsgericht (Abs 1 Z 2). -/
  | fristsetzung
  /-- Kompetenzkonflikt zwischen Verwaltungsgerichten oder zwischen einem Verwaltungsgericht und dem
      Verwaltungsgerichtshof (Abs 1 Z 3). -/
  | kompetenzkonflikt
  /-- Antrag eines ordentlichen Gerichtes auf Feststellung der Rechtswidrigkeit; nur, wenn ein Bundes- oder
      Landesgesetz es vorsieht (Abs 2). -/
  | antragOrdentlichesGericht (gesetzlichVorgesehen : Bool)
  /-- Beschwerde gegen den Verwaltungsgerichtshof wegen Verletzung von Rechten nach der DSGVO (Abs 2a). -/
  | dsgvoBeschwerde
  /-- Eine andere Sache. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 133 Abs 1 Satz 1 und Z 1 bis 3, Abs 2, Abs 2a und Abs 5: Der Verwaltungsgerichtshof erkennt über Revisionen,
    Fristsetzungsanträge und Kompetenzkonflikte, nach Abs 2 über Anträge ordentlicher Gerichte, wenn ein Gesetz es
    vorsieht, und nach Abs 2a über Beschwerden nach der DSGVO; ausgeschlossen sind Rechtssachen, die zur Zuständigkeit
    des Verfassungsgerichtshofes gehören. Feststehende Zuständigkeit des Verfassungsgerichtshofes schlägt alles andere.
    @key art133/abs1/satz1
    @key art133/abs1/z1
    @key art133/abs1/z2
    @key art133/abs1/z3
    @key art133/abs2
    @key art133/abs2a
    @key art133/abs5 -/
def vwghZustaendig (v : Verfahrensart) (vfghZustaendig : Wertung) : Wertung :=
  let inhalt : Wertung :=
    match v with
    | .revision => .ja
    | .fristsetzung => .ja
    | .kompetenzkonflikt => .ja
    | .antragOrdentlichesGericht b => if b then .ja else .offen
    | .dsgvoBeschwerde => .ja
    | .andere => .offen
  Wertung.und inhalt (Wertung.nicht vfghZustaendig)

/-- Alle Verfahrensarten, beide Seiten des Ausschlusses: Ist der Verfassungsgerichtshof zuständig, ist es der
    Verwaltungsgerichtshof nicht. -/
theorem vwgh_zustaendig_beispiele :
    vwghZustaendig .revision .nein = .ja ∧ vwghZustaendig .fristsetzung .nein = .ja ∧
    vwghZustaendig .kompetenzkonflikt .nein = .ja ∧ vwghZustaendig (.antragOrdentlichesGericht true) .nein = .ja ∧
    vwghZustaendig (.antragOrdentlichesGericht false) .nein = .offen ∧ vwghZustaendig .dsgvoBeschwerde .nein = .ja ∧
    vwghZustaendig .andere .nein = .offen ∧ vwghZustaendig .revision .ja = .nein ∧ vwghZustaendig .revision .offen = .offen := by
  decide

/-- Die Zuständigkeit des Verfassungsgerichtshofes schließt die des Verwaltungsgerichtshofes für jede Verfahrensart aus
    (feststehend schlägt offen). -/
theorem vfgh_zustaendig_schliesst_aus (v : Verfahrensart) : vwghZustaendig v .ja = .nein := by
  cases v with
  | antragOrdentlichesGericht b => cases b <;> rfl
  | _ => rfl

/-! ## Ermessen und Revision (Art 133 Abs 3, 4, 6 bis 8) -/

/-- Art 133 Abs 3: Rechtswidrigkeit liegt nicht vor, soweit das Verwaltungsgericht Ermessen im Sinne des Gesetzes geübt
    hat. Wurde es geübt (`ja`), liegt insoweit keine Rechtswidrigkeit vor (`ja`); sonst kann die Rechtswidrigkeit aus
    anderen Gründen fehlen oder vorliegen (`offen`).
    @key art133/abs3 -/
def ermessenSchliesstRechtswidrigkeitAus (ermessenImSinneDesGesetzesGeuebt : Wertung) : Wertung :=
  match ermessenImSinneDesGesetzesGeuebt with
  | .ja => .ja
  | _ => .offen

/-- Beide Seiten: geübtes Ermessen schließt aus; nicht oder offen geübtes lässt die Frage offen. -/
theorem ermessen_beispiele :
    ermessenSchliesstRechtswidrigkeitAus .ja = .ja ∧ ermessenSchliesstRechtswidrigkeitAus .nein = .offen ∧
    ermessenSchliesstRechtswidrigkeitAus .offen = .offen := by
  decide

/-- Die Merkmale der grundsätzlichen Bedeutung einer Rechtsfrage (Art 133 Abs 4 Satz 1). -/
structure Rechtsfrage where
  /-- Hängt die Revision von der Lösung einer Rechtsfrage ab? -/
  abhaengtVonRechtsfrage : Wertung := .offen
  /-- Weicht das Erkenntnis von der Rechtsprechung des Verwaltungsgerichtshofes ab? -/
  weichtAb : Wertung := .offen
  /-- Fehlt eine solche Rechtsprechung? -/
  rechtsprechungFehlt : Wertung := .offen
  /-- Ist die Rechtsfrage in der bisherigen Rechtsprechung nicht einheitlich beantwortet? -/
  uneinheitlich : Wertung := .offen
  /-- Ein anderer Grund für die grundsätzliche Bedeutung (die Aufzählung ist mit „insbesondere“ nicht abschließend). -/
  sonstigeGrundsaetzlicheBedeutung : Wertung := .offen
  deriving DecidableEq, Repr

/-- Art 133 Abs 4 Satz 1, zweiter Teil: Grundsätzliche Bedeutung kommt der Rechtsfrage insbesondere zu, wenn das Erkenntnis
    von der Rechtsprechung abweicht, sie fehlt oder sie nicht einheitlich ist; die Aufzählung ist nicht abschließend. -/
def grundsaetzlicheBedeutung (r : Rechtsfrage) : Wertung :=
  Wertung.oder (Wertung.oder (Wertung.oder r.weichtAb r.rechtsprechungFehlt) r.uneinheitlich)
    r.sonstigeGrundsaetzlicheBedeutung

/-- Art 133 Abs 4: Gegen ein Erkenntnis ist die Revision zulässig, wenn sie von der Lösung einer Rechtsfrage abhängt,
    der grundsätzliche Bedeutung zukommt (Satz 1). Hat das Erkenntnis nur eine geringe Geldstrafe zum Gegenstand, kann
    durch Bundesgesetz vorgesehen werden, dass die Revision unzulässig ist (Satz 2): Sieht das Bundesgesetz es vor
    (`bundesgesetzSchliesstAus`) und ist die Geldstrafe feststehend gering, ist die Revision `nein`, auch wenn die
    Voraussetzungen des Satzes 1 offen sind (feststehend schlägt offen). Ist die Geringfügigkeit offen und schließt ein
    Bundesgesetz aus, bleibt die Revision `offen` (Kleene), auch wenn Satz 1 erfüllt ist. Ohne Bundesgesetz hilft die
    geringe Geldstrafe nicht.
    @key art133/abs4/satz1
    @key art133/abs4/satz2 -/
def revisionZulaessig (r : Rechtsfrage) (geringeGeldstrafe : Wertung) (bundesgesetzSchliesstAus : Bool) : Wertung :=
  Wertung.und (Wertung.und r.abhaengtVonRechtsfrage (grundsaetzlicheBedeutung r))
    (Wertung.nicht (Wertung.und geringeGeldstrafe (Wertung.ofBool bundesgesetzSchliesstAus)))

/-- Beispiel: Die Revision hängt von einer Rechtsfrage ab, die Rechtsprechung fehlt. -/
def beispielRechtsfrage : Rechtsfrage :=
  { abhaengtVonRechtsfrage := .ja, rechtsprechungFehlt := .ja }

/-- Beispiel: Die Revision hängt von einer Rechtsfrage ab, aber keiner der Gründe der Bedeutung liegt vor. -/
def beispielOhneBedeutung : Rechtsfrage :=
  { abhaengtVonRechtsfrage := .ja, weichtAb := .nein, rechtsprechungFehlt := .nein, uneinheitlich := .nein, sonstigeGrundsaetzlicheBedeutung := .nein }

/-- Beide Seiten und der Offen-Ausgang: Mit Abhängigkeit und fehlender Rechtsprechung zulässig; ohne Abhängigkeit
    nicht; ohne irgendeinen Grund der Bedeutung offen (die Aufzählung ist nicht abschließend); bei feststehender
    Nichtbedeutung `nein`; jeder der Gründe einzeln genügt. -/
theorem revision_zulaessig_beispiele :
    revisionZulaessig beispielRechtsfrage .nein false = .ja ∧
    revisionZulaessig { beispielRechtsfrage with abhaengtVonRechtsfrage := .nein } .nein false = .nein ∧
    revisionZulaessig { abhaengtVonRechtsfrage := .ja } .nein false = .offen ∧
    revisionZulaessig { abhaengtVonRechtsfrage := .ja, weichtAb := .ja } .nein false = .ja ∧
    revisionZulaessig { abhaengtVonRechtsfrage := .ja, uneinheitlich := .ja } .nein false = .ja ∧
    revisionZulaessig { abhaengtVonRechtsfrage := .ja, sonstigeGrundsaetzlicheBedeutung := .ja } .nein false = .ja ∧
    revisionZulaessig beispielOhneBedeutung .nein false = .nein := by
  decide

/-- Die geringe Geldstrafe: Nur mit Bundesgesetz und feststehend geringer Strafe fällt die Revision weg, auch wenn
    sonst alles offen ist; bei offener Geringfügigkeit und Ausschluss durch Bundesgesetz bleibt es offen; ohne
    Bundesgesetz oder bei feststehend nicht geringer Strafe gilt Satz 1. -/
theorem revision_geringe_geldstrafe :
    revisionZulaessig beispielRechtsfrage .ja true = .nein ∧ revisionZulaessig {} .ja true = .nein ∧
    revisionZulaessig beispielRechtsfrage .ja false = .ja ∧ revisionZulaessig beispielRechtsfrage .offen true = .offen ∧
    revisionZulaessig beispielRechtsfrage .offen false = .ja ∧ revisionZulaessig beispielOhneBedeutung .offen true = .nein ∧
    revisionZulaessig beispielRechtsfrage .nein true = .ja := by
  decide

/-- Wer eine Revision erheben kann (Art 133 Abs 6 und 8). -/
inductive Revisionswerber where
  /-- Wer durch das Erkenntnis in seinen Rechten verletzt zu sein behauptet (Abs 6 Z 1). -/
  | rechtsverletzter (behauptetRechtsverletzung : Bool)
  /-- Die belangte Behörde des Verfahrens vor dem Verwaltungsgericht (Abs 6 Z 2). -/
  | belangteBehoerde
  /-- Der zuständige Bundesminister in den im Art 132 Abs 1 Z 2 genannten Rechtssachen (Abs 6 Z 3). -/
  | bundesminister (inArt132Abs1Z2Sache : Bool)
  /-- Ein anderer Revisionswerber; ob ihn Bundes- oder Landesgesetze nennen, ist Wertung (Abs 8). -/
  | sonstiger (gesetzlichVorgesehen : Wertung)
  deriving DecidableEq, Repr

/-- Art 133 Abs 6 und 8: Gegen das Erkenntnis kann wegen Rechtswidrigkeit Revision erheben, wer in seinen Rechten
    verletzt zu sein behauptet, die belangte Behörde und der zuständige Bundesminister in den im Art 132 Abs 1 Z 2
    genannten Rechtssachen; wer sonst Revision erheben kann, bestimmen die Gesetze. Wer keine der Gruppen erfüllt, bleibt
    `offen` (nie `nein`, weil Abs 8 weitere Gruppen zulässt).
    @key art133/abs6/satz1
    @key art133/abs6/z1
    @key art133/abs6/z2
    @key art133/abs6/z3/satz1
    @key art133/abs8 -/
def revisionsberechtigt : Revisionswerber → Wertung
  | .rechtsverletzter b => if b then .ja else .offen
  | .belangteBehoerde => .ja
  | .bundesminister b => if b then .ja else .offen
  | .sonstiger w => w

/-- Alle Gruppen, beide Seiten. -/
theorem revisionsberechtigt_beispiele :
    revisionsberechtigt (.rechtsverletzter true) = .ja ∧ revisionsberechtigt (.rechtsverletzter false) = .offen ∧
    revisionsberechtigt .belangteBehoerde = .ja ∧ revisionsberechtigt (.bundesminister true) = .ja ∧
    revisionsberechtigt (.bundesminister false) = .offen ∧ revisionsberechtigt (.sonstiger .ja) = .ja ∧
    revisionsberechtigt (.sonstiger .nein) = .nein ∧ revisionsberechtigt (.sonstiger .offen) = .offen := by
  decide

/-- Beschwerde und Revision haben für den Bundesminister denselben Kreis: Art 133 Abs 6 Z 3 verweist auf Art 132
    Abs 1 Z 2. -/
theorem minister_beschwerde_wie_revision (k : Kompetenzgrundlage) :
    beschwerdeberechtigt (beispielMinister k) = revisionsberechtigt (.bundesminister (ministerAngelegenheit k)) := by
  cases k <;> decide

/-- Antrag auf Fristsetzung und Säumnisbeschwerde haben dieselbe Form (Behauptung genügt, sonst offen), aber getrennte
    Eingaben: Wer nur im Verwaltungsverfahren Partei war, ist für den Antrag nicht berechtigt (`offen`) und umgekehrt. -/
theorem fristsetzung_gleiche_form_getrennte_eingabe (b c : Bool) :
    fristsetzungsantragBerechtigt b = saeumnisBerechtigung b ∧
    beschwerdeberechtigt { beispielBescheid with weg := .saeumnis, behauptetParteiBerechtigt := c } = saeumnisBerechtigung c ∧
    fristsetzungsantragBerechtigt false = .offen ∧ saeumnisBerechtigung true = .ja := by
  refine ⟨?_, ?_, rfl, rfl⟩ <;> cases b <;> cases c <;> decide

end AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz
