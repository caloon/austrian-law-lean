import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Beurteilung

/-!
# Verhandlungsgrundsätze, Laienrichter, Oberster Gerichtshof, Trennung von Justiz und Verwaltung (Art 90, 90a, 91, 92, 93, 94 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 90 (`NOR40139643`), Art. 90a (`NOR40139678`), Art. 91 (`NOR40024404`), Art. 92 (`NOR40094813`), Art. 93 (`NOR12002767`), Art. 94 (`NOR40152507`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: die Mündlichkeit und Öffentlichkeit der Verhandlung samt gesetzlicher Ausnahme
(Art 90 Abs 1), den Anklageprozess (Art 90 Abs 2), die Zuordnung kriminalpolizeilicher Zwangsakte nach dem OGH (Art 90a), die Beteiligung von
Geschworenen und Schöffen (Art 91 Abs 2 und 3), die Unvereinbarkeit mit der Mitgliedschaft im Obersten Gerichtshof und die Fünfjahressperre für
den Präsidenten und den Vizepräsidenten (Art 92 Abs 2), die Bestandsgarantie des Obersten Gerichtshofs (Art 92 Abs 1), die Form der Amnestie
(Art 93) sowie die Trennung von Justiz und Verwaltung samt der Zustimmung, die ein Instanzenzug an die ordentlichen Gerichte verlangt (Art 94).
Die Richter und ihre Ernennung stehen in `BVG.Gerichtsbarkeit`, die Landesgesetzgebung und die Zustimmung der Bundesregierung nach Art 97 Abs 2 in
`BVG.Landesgesetz`.

Zitate:
* **Art. 90 B-VG:**
  * Art 90 Abs 1 Satz 1: „Die Verhandlungen in Zivil- und Strafrechtssachen vor dem erkennenden ordentlichen Gericht sind mündlich und öffentlich.“
  * Art 90 Abs 1 Satz 2: „Ausnahmen bestimmt das Gesetz.“
  * Art 90 Abs 2: „Im Strafverfahren gilt der Anklageprozess.“
* **Art. 90a B-VG:**
  * Art 90a Satz 1: „Staatsanwälte sind Organe der ordentlichen Gerichtsbarkeit.“
  * Art 90a Satz 2: „In Verfahren wegen mit gerichtlicher Strafe bedrohter Handlungen nehmen sie Ermittlungs- und Anklagefunktionen wahr.“
  * Art 90a Satz 3: „Durch Bundesgesetz werden die näheren Regelungen über ihre Bindung an die Weisungen der ihnen vorgesetzten Organe getroffen.“
* **Art. 91 B-VG:**
  * Art 91 Abs 1: „Das Volk hat an der Rechtsprechung mitzuwirken.“
  * Art 91 Abs 2: „Bei den mit schweren Strafen bedrohten Verbrechen, die das Gesetz zu bezeichnen hat, sowie bei allen politischen Verbrechen und Vergehen entscheiden Geschworene über die Schuld des Angeklagten.“
  * Art 91 Abs 3: „Im Strafverfahren wegen anderer strafbarer Handlungen nehmen Schöffen an der Rechtsprechung teil, wenn die zu verhängende Strafe ein vom Gesetz zu bestimmendes Maß überschreitet.“
* **Art. 92 B-VG:**
  * Art 92 Abs 1: „Oberste Instanz in Zivil- und Strafrechtssachen ist der Oberste Gerichtshof.“
  * Art 92 Abs 2 Satz 1: „Dem Obersten Gerichtshof können Mitglieder der Bundesregierung, einer Landesregierung, eines allgemeinen Vertretungskörpers oder des Europäischen Parlaments nicht angehören; für Mitglieder eines allgemeinen Vertretungskörpers oder des Europäischen Parlaments, die auf eine bestimmte Gesetzgebungs- oder Funktionsperiode gewählt wurden, dauert die Unvereinbarkeit auch bei vorzeitigem Verzicht auf das Mandat bis zum Ablauf der Gesetzgebungs- oder Funktionsperiode fort.“
  * Art 92 Abs 2 Satz 2: „Zum Präsidenten oder Vizepräsidenten des Obersten Gerichtshofes kann nicht ernannt werden, wer eine der eben erwähnten Funktionen in den letzten fünf Jahren ausgeübt hat.“
* **Art. 93 B-VG:**
  * Art 93: „Amnestien wegen gerichtlich strafbarer Handlungen werden durch Bundesgesetz erteilt.“
* **Art. 94 B-VG:**
  * Art 94 Abs 1: „Die Justiz ist von der Verwaltung in allen Instanzen getrennt.“
  * Art 94 Abs 2 Satz 1: „Durch Bundes- oder Landesgesetz kann in einzelnen Angelegenheiten anstelle der Erhebung einer Beschwerde beim Verwaltungsgericht ein Instanzenzug von der Verwaltungsbehörde an die ordentlichen Gerichte vorgesehen werden.“
  * Art 94 Abs 2 Satz 2: „In den Angelegenheiten der Vollziehung des Bundes, die nicht unmittelbar von Bundesbehörden besorgt werden, sowie in den Angelegenheiten der Art. 11, 12, 14 Abs. 2 und 3 und 14a Abs. 3 und 4 dürfen Bundesgesetze gemäß dem ersten Satz nur mit Zustimmung der Länder kundgemacht werden.“
  * Art 94 Abs 2 Satz 3: „Für Landesgesetze gemäß dem ersten Satz gilt Art. 97 Abs. 2 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 90 (15 Treffer), Art. 90a (2 Treffer), Art. 91 (7 Treffer), Art. 92 (14 Treffer), Art. 93 (0 Treffer), Art. 94 (35 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Art. 90, OGH **RS0053667** (`ECLI:AT:OGH0002:1993:RS0053667`, 15Os44/93; 12Os151/08k; 15Os31/12s; 14Os107/12k; 14Os33/18m; 11Os131/19b; 13Os41/20h; 14Os122/20b; 15Os74/21b (15Os75/21z); 14Os2/26i; 2026-05-19): »Das Verfahren vor den Strafgerichten ist - wie es auch dem Verfassungsgebot des Art 90 Abs 1 B-VG und des Art 6 Abs 1 MRK entspricht - grundsätzlich öffentlich. Ein Ausschluss der Öffentlichkeit kommt demnach nur dann in Frage, wenn eine der Voraussetzungen des § 229 StPO unzweifelhaft gegeben ist. Die durch keinerlei konkretes Vorbringen untermauerte hypothetische Möglichkeit, einem Zeugen könnten wegen seiner Aussage Repressalien drohen, vermag den Ausschluss der Öffentlichkeit weder nach Abs 1 noch nach Abs 2 des § 229 StPO zu rechtfertigen.«
* Art. 90, OGH **RS0117470** (`ECLI:AT:OGH0002:2003:RS0117470`, 14Os29/03; 14Os146/03 (14Os147/03); 11Os2/04 (11Os6/04); 11Os128/08w (11Os133/08f); 2008-09-10): »Weder Art 6 Abs 1 MRK noch Art 90 Abs 1 B-VG verpflichtet zur Durchführung einer (volksöffentlichen) öffentlichen Haftprüfungsverhandlung; dieses Publizitätserfordernis gilt lediglich für das Erkenntnisverfahren, sodass keine verfassungsrechtlichen Bedenken gegen § 182 Abs 1 StPO bestehen.«
* Art. 90, OGH **RS0108270** (`ECLI:AT:OGH0002:1997:RS0108270`, 4Ob236/97b; 3Ob208/97b; 1997-11-12): »Ein Gesetz darf Ausnahmen von den Prinzipien der Mündlichkeit und Volksöffentlichkeit vorsehen, nicht aber das Prinzip als solches abändern.«
* Art. 90, OGH **RS0097412** (`ECLI:AT:OGH0002:1996:RS0097412`, 8ObA299/95; 1996-01-18): »Disziplinarverfahren unterliegen nicht dem Anklageprinzip des Art 90 Abs 2 B-VG.«
* Art. 90, OGH **RS0132267** (`ECLI:AT:OGH0002:2018:RS0132267`, 12Os87/18p; 2018-10-11): »Das Verbot des Zwangs zur Selbstbelastung (nemo‑tenetur‑Prinzip) wird aus Art 6 MRK und vom VfGH aus Art 90 Abs 2 B‑VG abgeleitet. Eine Erstbefragung nach dem Asylgesetz durch Organe des öffentlichen Sicherheitsdienstes (§ 19 Abs 1 AsylG) fällt jedoch weder in den Anwendungsbereich des Art 6 EMRK, noch erfolgt diese in einem gerichtlichen Strafverfahren im Sinn des Art 90 Abs 2 B-VG.«
* Art. 90a, OGH **RS0128498** (`ECLI:AT:OGH0002:2012:RS0128498`, 15Os152/12k; 11Os160/12g (11Os161/12d); 14Os48/21x (14Os50/21s); 2021-11-16): »Kriminalpolizeiliche Zwangsakte, die ohne gerichtliche oder staatsanwaltliche Anordnung vorgenommen wurden, unterliegen, ausschließlich der Kognitionsbefugnis der Unabhängigen Verwaltungssenate gemäß § 88 SPG. Im Fall kriminalpolizeilichen Handelns aufgrund einer staatsanwaltschaftlichen Anordnung hingegen liegt ein Akt der Gerichtsbarkeit gemäß Art 90a B-VG vor, weshalb in diesem Bereich ein Einspruch gemäß § 106 StPO zulässig und von den Strafgerichten meritorisch zu erledigen ist. Lediglich im Fall einer offenkundigen Überschreitung der staatsanwaltschaftlichen Anordnung durch die Polizei im Sinn eines Exzesses liegt ein der Verwaltung zuzurechnendes Organhandeln vor.«
* Art. 91, OGH **RS0053749** (`ECLI:AT:OGH0002:1986:RS0053749`, 9Os76/85; 1986-07-02): »Die Bestimmungen der §§ 324 ff StPO - wonach die Geschwornen allein über die Schuldfrage und gemeinsam mit dem Schwurgerichtshof auch über die zu verhängenden Sanktionen abzustimmen haben - stehen nicht in Widerspruch zum Abs 2 des Art 91 B-VG, in welchem nur von der Entscheidung der Geschwornen über die Schuld des Angeklagten die Rede ist. Denn es enthalten die Art 82 ff B-VG keinesfalls eine abschließende Kompetenzregelung, sondern ein Kompetenzmindestprogramm, aus dem lediglich abgeleitet werden kann, daß die Geschwornen bei bestimmten Delikten über die Schuld jedenfalls allein entscheiden müssen, was allerdings nicht besagt, daß der Gesetzgeber den Aufgabenkreis der Geschwornen nicht erweitern kann. Insoweit ließ die Bundesverfassung der einfachen Gesetzgebung demnach einen relativ großen Spielraum offen, der durch § 338 StPO im Sinne einer umfassenderen Beteiligung des Volkes an der Rechtsprechung geschlossen worden ist.«
* Art. 91, OGH **RS0053686** (`ECLI:AT:OGH0002:1992:RS0053686`, Okt9/91; 1992-05-25): »Art 91 Abs 1 B-VG regelt die Form, in welcher das Volk an der Rechtsprechung mitzuwirken hat, nicht näher. Mangels - jedenfalls abschließender - Regelung der Mitwirkung des Volks ist deshalb davon auszugehen, daß die einfache Gesetzgebung auch noch andere Formen der Mitwirkung vorsehen kann. Auch wenn die fachmännische Laienrichter deshalb nicht als Mitwirkende des Volks im Sinne des Art 91 Abs 1 B-VG angesehen werden können, ist deren Heranziehung zur Gerichtsbarkeit nicht zuletzt auch aus historischen Gründen zu bejahen. Der historische Verfassungsgesetzgeber hatte jedenfalls die Nominierung von Laienrichtern durch die zuständige Interessenvertretung zur Mitwirkung an der Handelsgerichtsbarkeit (§ 7 Abs 2 JN) vorgefunden und hat sie übernommen (§ 28 VÜG 1920), sodaß jedenfalls die Beiziehung solcher Laienrichter zur Kausalgerichtsbarkeit nicht verfassungswidrig sein kann.«
* Art. 92, OGH **RS0116215** (`ECLI:AT:OGH0002:2002:RS0116215`, 1Ob287/01i; 7Ob152/06p; 7Ob277/07x; 10Ob108/08t; 10Ob45/09d; 3Ob120/11k; 1Ob250/11p; 1Ob46/12i; 1Nc18/12f; 10ObS35/14s; 3Nc16/15f; 8Nc32/15w; 8Nc39/15z; 23Ds2/19z; 6Ob240/21v; 10ObS4/22v; 6Ob21/23s; 24Ds6/21y (24Ds7/21w); 10ObS20/24z; 1Ob59/24v; 504Präs2/25s; 9Nc21/26a; 2026-10-22): »Hat ein Senat des Obersten Gerichtshofes gemäß § 5 OGHG in einer bestimmten Rechtssache entschieden, so ist dessen Entscheidung, die eine solche des Obersten Gerichtshofs als der höchsten Instanz ist, im innerstaatlichen Instanzenzug nicht mehr überprüfbar, sondern sie klärt die Rechtslage im entschiedenen Einzelfall endgültig. (Hier: Rechtsmittel, bezeichnet als Berichtigungsantrag.)«
* Art. 92, OGH **RS0044092** (`ECLI:AT:OGH0002:1992:RS0044092`, 5Ob520/92; 1Ob502/96; 8Ob115/01x; 5Ob263/04v; 3Ob233/10a; 8Ob31/16s; 3Ob32/16a; 3Ob154/18w; 15Os36/20p; 5Ob1/23t; 8Ob43/26w; 2026-04-22): »Dieser Rechtsmittelausschluss steht nicht in Widerspruch zu Art 92 Abs 1 B-VG. Die Garantie eines durchlaufenden Instanzenzuges an den OGH ist nämlich aus dieser Verfassungsbestimmung nicht abzuleiten (Adamovich - Funk, Österreichisches Verfassungsrecht 3.Auflage, 315).«
* Art. 92, OGH **RS0102362** (`ECLI:AT:OGH0002:1996:RS0102362`, 1Ob502/96; 6Ob44/99k; 1Ob245/03s; 10ObS29/14h; 5Ob1/23t; 2023-01-31): »Diese Verfassungsnorm enthält nur eine sogenannte Bestandsgarantie des Obersten Gerichtshofs, sodass Rechtsmittelbeschränkungen solange und in dem Ausmaß verfassungskonform sind, als sie die Funktion des Obersten Gerichtshofs nicht aushöhlen oder ihn ganz ausschalten.«
* Art. 94, OGH **RS0045475** (`ECLI:AT:OGH0002:1978:RS0045475`, 1Ob26/77; 10ObS21/88; 10ObS438/89; 1Ob32/93 (1Ob33/93); 1Ob329/97g; 9Ob11/08w; 1Ob141/13m; 4Ob50/21p; 6Ob174/25v; 2026-04-22): »Der Grundsatz der Trennung der Justiz von der Verwaltung beinhaltet nur einerseits das Verbot, dieselbe Behörde gleichzeitig als Gericht und Verwaltungsbehörde einzurichten, anderseits über dieselbe Frage durch Gericht und Verwaltungsbehörden, sei es im gemeinsamen Zusammenwirken, sei es im instanzenmäßigen Nacheinander, entscheiden zu lassen. Hingegen verbietet Art 94 B - VG nicht, dass denselben Streitfall betreffende Ansprüche je nach ihrer Rechtsgrundlage teils vor Gericht, teils vor der Verwaltungsbehörde geltend gemacht werden.«
* Art. 94, OGH **RS0053930** (`ECLI:AT:OGH0002:1989:RS0053930`, 10ObS235/88; 3Ob51/18y; 2018-08-14): »Art 94 B-VG gestattet nicht, die ordentlichen Gerichte durch einfaches Gesetz als Kontrollinstanzen zur Prüfung der Gesetzmäßigkeit der Bescheide der Verwaltungsbehörden zu berufen. Wenn ein Gesetz anordnet, daß die ordentlichen Gerichte anrufen kann, wer von der Verwaltungsbehörde in Anspruch genommen wurde, und daß das ordentliche Gericht nach dem Ergebnis seiner eigenen Prüfung den Verwaltungsbescheid allenfalls aufheben oder abändern kann, so wird damit ein Verhältnis der Überordnung der Gerichte über die Verwaltungsbehörde geschaffen, das mit dem Grundsatz des Art 94 B-VG über die Trennung von Justiz und Verwaltung und der daraus abzuleitenden Selbständigkeit der Behörden beider Ordnungen nicht im Einklang steht und darum verfassungswidrig ist. Der Grundsatz der Trennung der Justiz von der Verwaltung bedeutet demnach auch, daß nicht über ein und dieselbe Frage sowohl Gerichte als auch Verwaltungsbehörden, sei es im gemeinsamen Zusammenwirken, sei es im instanzenmäßig gegliederten Nacheinander, entscheiden dürfen (VfSlg 4359 mit weiteren Nachweisen).«

## Spannungen

**Wortlautfragen und Abweichungen der Rechtsprechung:**
* Art 90 Abs 1 Satz 2 lautet „Ausnahmen bestimmt das Gesetz.“ Nach OGH RS0108270 darf ein Gesetz Ausnahmen von den Prinzipien der Mündlichkeit und
  Volksöffentlichkeit vorsehen, aber nicht das Prinzip als solches abändern. Das Modell führt dies als Wertung: Ob eine gesetzliche Ausnahme das
  Prinzip noch wahrt, bleibt `offen`, solange niemand entscheidet.
* Art 90 Abs 1 spricht von Verhandlungen „vor dem erkennenden“ Gericht. Nach OGH RS0117470 verpflichten weder Art 6 Abs 1 MRK noch Art 90 Abs 1
  B-VG zu einer öffentlichen Haftprüfungsverhandlung; das Publizitätserfordernis gilt lediglich für das Erkenntnisverfahren. Das Modell lässt andere
  Verfahren als nicht erfasst.
* Art 91 Abs 2 nennt nur die Entscheidung der Geschworenen „über die Schuld“. Nach OGH RS0053749 enthalten die Art 82 ff B-VG ein
  Kompetenzmindestprogramm; der Gesetzgeber darf den Aufgabenkreis der Geschworenen erweitern. Das Modell rechnet deshalb nur die Mindestbeteiligung.
* Art 94 Abs 2 Satz 1 lässt einen Instanzenzug von der Verwaltungsbehörde an die ordentlichen Gerichte durch Gesetz zu. OGH RS0053930 (Rechtssatz
  zuerst 1989, zuletzt ergänzt 2018) sagt, Art 94 B-VG gestatte nicht, die ordentlichen Gerichte durch einfaches Gesetz als Kontrollinstanzen zur
  Prüfung der Gesetzmäßigkeit der Bescheide der Verwaltungsbehörden zu berufen. Wie sich dieser Rechtssatz zum geltenden Abs 2 verhält, wurde nicht
  geprüft und wird vom Modell nicht entschieden; es rechnet nur die Zustimmungen nach Abs 2.
* Art 90 Abs 2 sagt nur „Im Strafverfahren gilt der Anklageprozess“. Was der Anklageprozess im Einzelnen verlangt, steht nicht im Text; das Modell
  prüft nur, ob eine Anklage vorliegt. Nach OGH RS0097412 unterliegen Disziplinarverfahren dem Anklageprinzip nicht, und nach OGH RS0132267 ist die
  Erstbefragung nach dem Asylgesetz kein gerichtliches Strafverfahren im Sinn des Art 90 Abs 2.
* Art 92 Abs 2 Satz 1: „bis zum Ablauf der Gesetzgebungs- oder Funktionsperiode“. Ob der letzte Tag der Periode noch dazugehört, sagt der Text
  nicht; das Modell zählt ihn dazu (Annahme). Art 92 Abs 2 Satz 2: „in den letzten fünf Jahren“; das Modell zählt den Tag genau fünf Jahre vor der
  Ernennung noch dazu (Annahme).

## Befunde

* **Mündlich und öffentlich oder gesetzlich ausgenommen** (`verhandlung_beispiele`): Fehlt die Öffentlichkeit ohne Gesetz, ist es verletzt; mit
  gesetzlicher Ausnahme hängt es an der Wertung, ob sie das Prinzip wahrt; Haftprüfung und andere Verfahren sind nicht erfasst.
* **Schöffen erst über der Grenze** (`laien_grenzfaelle`): Bei Strafe gleich der gesetzlichen Grenze keine Pflicht, eine Einheit darüber Schöffen;
  politische Delikte und die bezeichneten schweren Verbrechen gehen vor (`politisch_immer_geschworene`).
* **Verzicht beendet die Unvereinbarkeit nicht sofort** (`oghMitglied_beispiele`): Wer als Abgeordneter vorzeitig verzichtet, bleibt bis zum Ende der
  Periode unvereinbar; ein Regierungsmitglied nicht.
* **Fünfjahressperre beidseitig** (`sperre_beispiele`): am Tag genau fünf Jahre nach dem Ende der Funktion noch gesperrt, einen Tag danach nicht mehr.
* **Zustimmungen** (`zustimmung_beispiele`): Bundesgesetze für Angelegenheiten der Länder brauchen die Zustimmung der Länder, Landesgesetze mit
  Mitwirkung von Bundesorganen die der Bundesregierung, sonst keine.
* **Nicht-Leerheit:** `verhandlung_beispiele`, `laien_grenzfaelle`, `oghMitglied_beispiele`, `sperre_beispiele`, `zustimmung_beispiele`,
  `zwangsakt_beispiele`, `trennung_beispiele` erreichen jeden Ausgang.

**Annahmen:** Die Schöffengrenze, die Liste der schweren Verbrechen und die Zeitpunkte sind Parameter. Die Regeln aus Rechtssätzen
(`zwangsaktZuordnung`, `trennungGewahrt`) gehen über den Wortlaut hinaus und sind als Rechtsprechung gekennzeichnet.

**Mutationstest:** 64 Mutanten, 62 gültig, 62 getötet, 0 überlebt, 2 ungültig; alle Sätze und Definitionen mit Killer. (`tools/mutiere.py`)

## Nicht modelliert

* @nicht-modelliert art90a/t1/satz2: Aufgabenbeschreibung (Ermittlungs- und Anklagefunktion) ohne Zahl, Frist oder Ausnahme; der Inhalt ergibt sich aus der Strafprozessordnung.
* @nicht-modelliert art90a/t1/satz3: Verweis auf ein Bundesgesetz über die Weisungsbindung; das Gesetz ist nicht Gegenstand dieses Pakets.
* @nicht-modelliert art91/abs1: Programmsatz („Das Volk hat mitzuwirken“); die Form der Mitwirkung ist nach OGH RS0053686 nicht abschließend geregelt, die Mindestbeteiligung steht in Abs 2 und 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 90, 90a, 91, 92, 93, 94 B-VG: mündliche und öffentliche Verhandlung mit gesetzlicher Ausnahme (Wertung), Anklageprozess, Zuordnung kriminalpolizeilicher Zwangsakte (OGH RS0128498), Geschworene und Schöffen (strikt über der Grenze), Unvereinbarkeit mit dem OGH und Fünfjahressperre für den Präsidenten, Bestandsgarantie des OGH, Amnestie nur durch Bundesgesetz, Trennung von Justiz und Verwaltung und die Zustimmung zum Instanzenzug an Gerichte | `verhandlung_beispiele`, `laien_grenzfaelle`, `politisch_immer_geschworene`, `oghMitglied_beispiele`, `sperre_beispiele`, `zustimmung_beispiele`, `trennung_beispiele`

namespace AustrianLawLean.BVG.Justiz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Beurteilung (Beurteilung)

/-! ### Art 90: Verhandlung und Anklageprozess -/

/-- Eine Verhandlung. -/
structure Verhandlung where
  /-- Es ist eine Zivil- oder Strafrechtssache. -/
  zivilOderStrafsache : Bool
  /-- Es ist eine Verhandlung vor dem erkennenden ordentlichen Gericht (Erkenntnisverfahren, nicht etwa die Haftprüfung). -/
  vorErkennendemGericht : Bool
  /-- Die Verhandlung ist mündlich. -/
  muendlich : Bool
  /-- Die Verhandlung ist öffentlich. -/
  oeffentlich : Bool
  /-- Ein Gesetz sieht eine Ausnahme vor. -/
  gesetzlicheAusnahme : Bool
  /-- Wahrt die gesetzliche Ausnahme das Prinzip noch (OGH RS0108270: Ausnahmen ja, Abänderung des Prinzips nein)? -/
  ausnahmeWahrtPrinzip : Wertung := .offen

/-- Art 90 Abs 1: Verhandlungen in Zivil- und Strafrechtssachen vor dem erkennenden ordentlichen Gericht sind mündlich und öffentlich; Ausnahmen
    bestimmt das Gesetz. `none`: nicht erfasst. `ja`: mündlich und öffentlich oder eine Ausnahme, die das Prinzip wahrt. `nein`: weder noch.
    `offen`: Ausnahme, deren Vereinbarkeit mit dem Prinzip nicht entschieden ist.
    @key art90/abs1/satz1, art90/abs1/satz2 -/
def Verhandlung.pruefung (v : Verhandlung) : Option Wertung :=
  if !(v.zivilOderStrafsache && v.vorErkennendemGericht) then none
  else if v.muendlich && v.oeffentlich then some ja
  else if v.gesetzlicheAusnahme then some v.ausnahmeWahrtPrinzip
  else some nein

/-- Muster: mündliche öffentliche Strafverhandlung. -/
def musterVerhandlung : Verhandlung :=
  { zivilOderStrafsache := true, vorErkennendemGericht := true, muendlich := true, oeffentlich := true, gesetzlicheAusnahme := false }

/-- Jeder Ausgang: Muster `ja`; nicht öffentlich ohne Gesetz `nein`; mit Ausnahme je nach Wertung `ja`, `nein`, `offen`; die Haftprüfung
    (nicht vor dem erkennenden Gericht) ist nicht erfasst. -/
theorem verhandlung_beispiele :
    musterVerhandlung.pruefung = some ja ∧
    { musterVerhandlung with oeffentlich := false }.pruefung = some nein ∧
    { musterVerhandlung with muendlich := false }.pruefung = some nein ∧
    { musterVerhandlung with oeffentlich := false, gesetzlicheAusnahme := true, ausnahmeWahrtPrinzip := ja }.pruefung = some ja ∧
    { musterVerhandlung with oeffentlich := false, gesetzlicheAusnahme := true, ausnahmeWahrtPrinzip := nein }.pruefung = some nein ∧
    { musterVerhandlung with oeffentlich := false, gesetzlicheAusnahme := true }.pruefung = some offen ∧
    { musterVerhandlung with vorErkennendemGericht := false, oeffentlich := false }.pruefung = none ∧
    { musterVerhandlung with zivilOderStrafsache := false }.pruefung = none := by decide

/-- Art 90 Abs 2: Im Strafverfahren gilt der Anklageprozess. Geprüft wird nur, ob eine Anklage vorliegt. Ist es kein gerichtliches Strafverfahren
    (Disziplinarverfahren: OGH RS0097412; Erstbefragung nach dem Asylgesetz: OGH RS0132267), sagt Art 90 Abs 2 nichts (`none`).
    @key art90/abs2 -/
def anklageprozess (gerichtlichesStrafverfahren anklageVorhanden : Bool) : Option Bool :=
  if gerichtlichesStrafverfahren then some anklageVorhanden else none

/-- Beide Seiten: ohne Anklage im Strafverfahren verletzt; außerhalb nicht erfasst. -/
theorem anklageprozess_faelle :
    anklageprozess true true = some true ∧ anklageprozess true false = some false ∧
    anklageprozess false false = none ∧ anklageprozess false true = none := by decide

/-! ### Art 90a: Staatsanwälte -/

/-- Wohin ein kriminalpolizeilicher Zwangsakt gehört. -/
inductive Zuordnung where
  /-- Akt der Gerichtsbarkeit (Einspruch nach § 106 StPO). -/
  | gerichtsbarkeit
  /-- Der Kontrolle der Verwaltung zugeordnet (§ 88 SPG nach dem Wortlaut des Rechtssatzes). -/
  | verwaltungskontrolle
  deriving DecidableEq, Repr

/-- Kriminalpolizeiliche Zwangsakte nach OGH RS0128498: Ohne gerichtliche oder staatsanwaltliche Anordnung unterliegen sie der Kontrolle nach
    § 88 SPG (der Rechtssatz nennt die Unabhängigen Verwaltungssenate; ob die Verwaltungsgerichte nach der Neuordnung der Verwaltungsgerichtsbarkeit
    an deren Stelle getreten sind, wurde nicht geprüft). Aufgrund einer staatsanwaltschaftlichen Anordnung liegt ein Akt der Gerichtsbarkeit vor
    (Art 90a), es sei denn, die Polizei überschreitet die Anordnung offenkundig (Exzess); dann ist es der Verwaltung zuzurechnen.
    @key art90a/t1/satz1 -/
def zwangsaktZuordnung (mitAnordnung exzess : Bool) : Zuordnung :=
  if mitAnordnung && !exzess then .gerichtsbarkeit else .verwaltungskontrolle

/-- Alle drei Fälle. -/
theorem zwangsakt_beispiele :
    zwangsaktZuordnung true false = .gerichtsbarkeit ∧ zwangsaktZuordnung false false = .verwaltungskontrolle ∧
    zwangsaktZuordnung true true = .verwaltungskontrolle := by decide

/-! ### Art 91: Geschworene und Schöffen -/

/-- Die Beteiligung des Volkes, die die Verfassung vorschreibt. -/
inductive Laienbeteiligung where
  /-- Geschworene entscheiden über die Schuld. -/
  | geschworene
  /-- Schöffen nehmen an der Rechtsprechung teil. -/
  | schoeffen
  /-- Die Verfassung schreibt keine Beteiligung vor; das Gesetz darf trotzdem eine vorsehen (OGH RS0053686, RS0053749). -/
  | nichtVorgeschrieben
  deriving DecidableEq, Repr

/-- Art 91 Abs 2 und 3: Bei den mit schweren Strafen bedrohten Verbrechen, die das Gesetz bezeichnet hat, und bei allen politischen Verbrechen und
    Vergehen entscheiden Geschworene; bei anderen strafbaren Handlungen nehmen Schöffen teil, wenn die zu verhängende Strafe das vom Gesetz
    bestimmte Maß überschreitet (strikt größer).
    @key art91/abs2, art91/abs3 -/
def laienbeteiligung (bezeichnetesSchweresVerbrechen politisch : Bool) (strafe schoeffengrenze : Nat) : Laienbeteiligung :=
  if bezeichnetesSchweresVerbrechen || politisch then .geschworene
  else if schoeffengrenze < strafe then .schoeffen
  else .nichtVorgeschrieben

/-- Grenzfälle beidseitig: bei Strafe gleich der Grenze keine Pflicht, eine Einheit darüber Schöffen. -/
theorem laien_grenzfaelle (g : Nat) :
    laienbeteiligung false false g g = .nichtVorgeschrieben ∧ laienbeteiligung false false (g + 1) g = .schoeffen := by
  simp [laienbeteiligung]

/-- Politische Delikte und bezeichnete schwere Verbrechen gehen vor: immer Geschworene, gleich welche Strafe. -/
theorem politisch_immer_geschworene (s g : Nat) (b : Bool) :
    laienbeteiligung b true s g = .geschworene ∧ laienbeteiligung true false s g = .geschworene := by
  simp [laienbeteiligung]

/-! ### Art 92: Oberster Gerichtshof -/

/-- Die Funktionen, die mit der Mitgliedschaft im Obersten Gerichtshof unvereinbar sind. -/
inductive Funktion where
  /-- Mitglied der Bundesregierung. -/
  | bundesregierung
  /-- Mitglied einer Landesregierung. -/
  | landesregierung
  /-- Mitglied eines allgemeinen Vertretungskörpers (auf eine Periode gewählt). -/
  | vertretungskoerper
  /-- Mitglied des Europäischen Parlaments (auf eine Periode gewählt). -/
  | europaparlament
  deriving DecidableEq, Repr

/-- Eine Funktion eines Kandidaten. -/
structure Mandat where
  /-- Welche Funktion. -/
  funktion : Funktion
  /-- Er hat die Funktion noch inne. -/
  innehabend : Bool
  /-- Er hat auf das Mandat vorzeitig verzichtet (nur bei gewählten Funktionen von Belang). -/
  vorzeitigVerzichtet : Bool
  /-- Ende der Gesetzgebungs- oder Funktionsperiode, auf die er gewählt wurde. -/
  periodenende : Datum

/-- Art 92 Abs 2 Satz 1: Wer eine der Funktionen innehat, kann dem Obersten Gerichtshof nicht angehören. Bei Mitgliedern eines allgemeinen
    Vertretungskörpers oder des Europäischen Parlaments dauert die Unvereinbarkeit auch bei vorzeitigem Verzicht bis zum Ablauf der Periode fort
    (der letzte Tag der Periode zählt noch dazu: Annahme).
    @key art92/abs2/satz1 -/
def Mandat.unvereinbarAm (m : Mandat) (tag : Datum) : Bool :=
  m.innehabend ||
    ((m.funktion == .vertretungskoerper || m.funktion == .europaparlament) && m.vorzeitigVerzichtet && tag.le m.periodenende)

/-- Muster: Abgeordneter, der vorzeitig verzichtet hat; die Periode endet am 30. 6. 2030. -/
def musterAbgeordneter : Mandat :=
  { funktion := .vertretungskoerper, innehabend := false, vorzeitigVerzichtet := true, periodenende := ⟨2030, 6, 30⟩ }

/-- Beide Seiten: bis zum letzten Tag der Periode unvereinbar, am Tag danach nicht mehr; ohne Verzicht entscheidet nur das Innehaben; ein
    Regierungsmitglied, das ausgeschieden ist, ist nicht mehr unvereinbar (auch nicht innerhalb der Periode). -/
theorem oghMitglied_beispiele :
    musterAbgeordneter.unvereinbarAm ⟨2030, 6, 30⟩ = true ∧ musterAbgeordneter.unvereinbarAm ⟨2030, 7, 1⟩ = false ∧
    { musterAbgeordneter with vorzeitigVerzichtet := false }.unvereinbarAm ⟨2030, 1, 1⟩ = false ∧
    { musterAbgeordneter with innehabend := true, vorzeitigVerzichtet := false }.unvereinbarAm ⟨2031, 1, 1⟩ = true ∧
    { musterAbgeordneter with funktion := .bundesregierung }.unvereinbarAm ⟨2030, 1, 1⟩ = false := by decide

/-- Art 92 Abs 2 Satz 2: Zum Präsidenten oder Vizepräsidenten kann nicht ernannt werden, wer eine der Funktionen in den letzten fünf Jahren
    ausgeübt hat. `letzteAusuebung` ist der letzte Tag der Ausübung (bei noch ausgeübter Funktion der Tag der Ernennung), `none` heißt nie
    ausgeübt. Der Tag genau fünf Jahre vor der Ernennung zählt noch dazu (Annahme).
    @key art92/abs2/satz2 -/
def praesidentGesperrt (letzteAusuebung : Option Datum) (ernennung : Datum) : Bool :=
  match letzteAusuebung with
  | none => false
  | some d => ernennung.le (d.plusJahre 5)

/-- Grenzfälle beidseitig: Ende am 1. 1. 2025 – am 1. 1. 2030 noch gesperrt, am 2. 1. 2030 nicht mehr; nie ausgeübt: nicht gesperrt. -/
theorem sperre_beispiele :
    praesidentGesperrt (some ⟨2025, 1, 1⟩) ⟨2030, 1, 1⟩ = true ∧ praesidentGesperrt (some ⟨2025, 1, 1⟩) ⟨2030, 1, 2⟩ = false ∧
    praesidentGesperrt none ⟨2030, 1, 1⟩ = false := by decide +kernel

/-- Bestandsgarantie des Obersten Gerichtshofs (OGH RS0102362): Rechtsmittelbeschränkungen sind verfassungskonform, solange und soweit sie die
    Funktion des Obersten Gerichtshofs nicht aushöhlen oder ganz ausschalten. Ob sie das tun, ist eine Wertung. Eine Garantie eines durchlaufenden
    Instanzenzuges an den Obersten Gerichtshof folgt aus Art 92 Abs 1 nicht (OGH RS0044092).
    @key art92/abs1 -/
def rechtsmittelbeschraenkungKonform (aushoehlt : Wertung) : Wertung := nicht aushoehlt

/-- Aushöhlung verneint: konform; bejaht: nicht konform; offen bleibt offen. -/
theorem bestandsgarantie_faelle :
    rechtsmittelbeschraenkungKonform nein = ja ∧ rechtsmittelbeschraenkungKonform ja = nein ∧ rechtsmittelbeschraenkungKonform offen = offen := ⟨rfl, rfl, rfl⟩

/-! ### Art 93: Amnestie -/

/-- Die Form eines Rechtsakts. -/
inductive Rechtsakt where
  /-- Bundesgesetz. -/
  | bundesgesetz
  /-- Landesgesetz. -/
  | landesgesetz
  /-- Verordnung. -/
  | verordnung
  /-- Einzelakt (etwa Bescheid). -/
  | einzelakt
  deriving DecidableEq, Repr

/-- Art 93: Amnestien wegen gerichtlich strafbarer Handlungen werden durch Bundesgesetz erteilt; jede andere Form ist verletzt.
    @key art93/t1 -/
def amnestie (form : Rechtsakt) : Beurteilung :=
  if form == .bundesgesetz then .nichtAusgeschlossen else .verletzt

/-- Nur das Bundesgesetz. -/
theorem amnestie_nur_bundesgesetz :
    amnestie .bundesgesetz = .nichtAusgeschlossen ∧ amnestie .landesgesetz = .verletzt ∧ amnestie .verordnung = .verletzt ∧
    amnestie .einzelakt = .verletzt := by decide

/-! ### Art 94: Trennung von Justiz und Verwaltung -/

/-- Art 94 Abs 1 nach OGH RS0045475 (über den Wortlaut hinaus): Verboten ist, dieselbe Behörde gleichzeitig als Gericht und Verwaltungsbehörde
    einzurichten, und über dieselbe Frage Gericht und Verwaltungsbehörden entscheiden zu lassen (gemeinsam oder nacheinander); der Instanzenzug
    nach Abs 2 ist davon ausgenommen. Dass dieselben Streitfälle je nach Anspruchsgrundlage teils vor Gericht, teils vor der Behörde geltend
    gemacht werden, verbietet Art 94 nicht.
    @key art94/abs1 -/
def trennungGewahrt (dieselbeBehoerdeGerichtUndVerwaltung dieselbeFrageGerichtUndBehoerde instanzenzugNachAbs2 : Bool) : Beurteilung :=
  if dieselbeBehoerdeGerichtUndVerwaltung then .verletzt
  else if dieselbeFrageGerichtUndBehoerde && !instanzenzugNachAbs2 then .verletzt
  else .nichtAusgeschlossen

/-- Alle Fälle: dieselbe Behörde verletzt auch bei Abs 2; dieselbe Frage nur ohne Instanzenzug nach Abs 2. -/
theorem trennung_beispiele :
    trennungGewahrt false false false = .nichtAusgeschlossen ∧ trennungGewahrt true false false = .verletzt ∧
    trennungGewahrt true false true = .verletzt ∧ trennungGewahrt false true false = .verletzt ∧
    trennungGewahrt false true true = .nichtAusgeschlossen := by decide

/-- Wessen Zustimmung ein Instanzenzug an die ordentlichen Gerichte braucht. -/
inductive Zustimmung where
  /-- Keine besondere Zustimmung. -/
  | keine
  /-- Die Zustimmung der Länder (Bundesgesetz, Satz 2). -/
  | derLaender
  /-- Die Zustimmung der Bundesregierung (Landesgesetz, Satz 3 mit Art 97 Abs 2). -/
  | derBundesregierung
  deriving DecidableEq, Repr

/-- Wer das Gesetz erlässt. -/
inductive Gesetzgeber where
  /-- Der Bund. -/
  | bund
  /-- Ein Land. -/
  | land
  deriving DecidableEq, Repr

/-- Art 94 Abs 2 Satz 2 und 3: Ein Bundesgesetz, das anstelle der Beschwerde beim Verwaltungsgericht einen Instanzenzug an die ordentlichen Gerichte
    vorsieht, darf in Angelegenheiten der Vollziehung des Bundes, die nicht unmittelbar von Bundesbehörden besorgt werden, sowie in den Angelegenheiten
    der Art 11, 12, 14 Abs 2 und 3 und 14a Abs 3 und 4 nur mit Zustimmung der Länder kundgemacht werden. Für Landesgesetze gilt Art 97 Abs 2 sinngemäß:
    Sieht das Gesetz die Mitwirkung von Bundesorganen vor, ist die Zustimmung der Bundesregierung nötig.
    @key art94/abs2/satz2, art94/abs2/satz3 -/
def zustimmungInstanzenzug (g : Gesetzgeber) (nichtUnmittelbareBundesvollziehung angelegenheitDerArt11u12u14u14a mitwirkungBundesorgane : Bool) :
    Zustimmung :=
  match g with
  | .bund => if nichtUnmittelbareBundesvollziehung || angelegenheitDerArt11u12u14u14a then .derLaender else .keine
  | .land => if mitwirkungBundesorgane then .derBundesregierung else .keine

/-- Alle Ausgänge. -/
theorem zustimmung_beispiele :
    zustimmungInstanzenzug .bund true false false = .derLaender ∧ zustimmungInstanzenzug .bund false true false = .derLaender ∧
    zustimmungInstanzenzug .bund false false false = .keine ∧ zustimmungInstanzenzug .bund false false true = .keine ∧
    zustimmungInstanzenzug .land false false true = .derBundesregierung ∧ zustimmungInstanzenzug .land true true false = .keine := by decide

/-- Art 94 Abs 2 Satz 1: Der Instanzenzug an die ordentlichen Gerichte setzt ein Bundes- oder Landesgesetz voraus; jede andere Form ist verletzt.
    @key art94/abs2/satz1 -/
def instanzenzugAnGerichte (form : Rechtsakt) : Beurteilung :=
  if form == .bundesgesetz || form == .landesgesetz then .nichtAusgeschlossen else .verletzt

/-- Bundes- und Landesgesetz ja, Verordnung und Einzelakt nein. -/
theorem instanzenzug_form :
    instanzenzugAnGerichte .bundesgesetz = .nichtAusgeschlossen ∧ instanzenzugAnGerichte .landesgesetz = .nichtAusgeschlossen ∧
    instanzenzugAnGerichte .verordnung = .verletzt ∧ instanzenzugAnGerichte .einzelakt = .verletzt := by decide

end AustrianLawLean.BVG.Justiz
