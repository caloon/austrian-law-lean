import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten

/-!
# Übergangsbestimmungen aus BGBl. Nr. 68/1991 (Art. 5 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): Art. 5 (`NOR12160245`).

Zitate:
* **Art. 5 MRG (BGBl. Nr. 68/1991):**
  * Art 5 Abs 1: „Dieses Bundesgesetz tritt mit 1. März 1991 in Kraft.“
  * Art 5 Abs 2: „Insoweit im folgenden nichts anderes bestimmt ist, gelten Art. I und II auch für Miet- und sonstige Nutzungsverträge, die vor dem Inkrafttreten dieses Bundesgesetzes geschlossen worden sind.“
  * Art 5 Abs 3 Satz 1: „Soweit Art. I Z 1 und Z 8 keine gesonderten Regelungen vorsehen, gilt für bestehende Vertragsverhältnisse und anhängige Verfahren:“
  * Art 5 Abs 3 Z 1 Satz 1: „§ 20 Abs. 5 und § 22 Abs. 1 Z 4 des Wohnungsgemeinnützigkeitsgesetzes beziehungsweise § 10 und § 37 Abs. 1 Z 6 des Mietrechtsgesetzes in der Fassung des vorliegenden Bundesgesetzes sind, wenn die Ansprüche nach dem 1. März 1991 fällig werden, anwendbar:“
  * Art 5 Abs 3 Z 1 lit a: „auf solche auf Ersatz für Aufwendungen auf eine Wohnung, die vor dem 1. Jänner 1982 oder nach dem 28. Feber 1991 vorgenommen wurden;“
  * Art 5 Abs 3 Z 1 lit b: „auf alle mit öffentlichen Mitteln einer Gebietskörperschaft geförderten Aufwendungen auf eine Wohnung;“
  * Art 5 Abs 3 Z 1 lit c: „auf Ansprüche für Aufwendungen auf eine Wohnung, die ohne Zuhilfenahme öffentlicher Mittel einer Gebietskörperschaft nach dem 1. Jänner 1982, aber vor dem 1. März 1991 vorgenommen wurden, mit der Maßgabe, daß die jährliche Abschreibungsquote allgemein ein Zwanzigstel beträgt und daß die Vorlage von Rechnungen nicht Anspruchsvoraussetzung ist.“
  * Art 5 Abs 3 Z 2: „Unanwendbar sind die § 20 Abs. 5 und § 22 Abs. 1 Z 4 des Wohnungsgemeinnützigkeitsgesetzes beziehungsweise § 10 und § 37 Abs. 1 Z 6 des Mietrechtsgesetzes in der Fassung des vorliegenden Bundesgesetzes für die übrigen durch Z 1 nicht erfaßten Ansprüche nach § 10 Mietrechtsgesetz in der bisherigen Fassung.“
  * Art 5 Abs 3 Z 3: „Am 1. März 1991 bei Gericht (der Gemeinde, § 39 des Mietrechtsgesetzes) anhängige Verfahren sind nach den bisherigen Vorschriften durchzuführen.“
  * Art 5 Abs 4 Satz 1: „Die Bestimmungen des Art. I Z 5, 6 und 7 sowie des Art. III Z 1 sind erstmals auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 1991 beginnen.“
  * Art 5 Abs 4 Satz 2: „Eine Verordnung gemäß § 23 Abs. 4 des Wohnungsgemeinnützigkeitsgesetzes kann jedoch bereits ab 1. März 1991 erlassen werden.“
  * Art 5 Abs 5 Satz 1: „Die Vollziehung dieses Bundesgesetzes richtet sich“
  * Art 5 Abs 5 Z 1: „hinsichtlich des Art. I nach Art. IV des Wohnungsgemeinnützigkeitsgesetzes;“
  * Art 5 Abs 5 Z 2: „hinsichtlich des Art. II nach § 59 des Mietrechtsgesetzes;“
  * Art 5 Abs 5 Z 3: „hinsichtlich des Art. III nach § 273 des Aktiengesetzes;“
  * Art 5 Abs 5 Z 4 Satz 1: „hinsichtlich des Art. IV sind mit der Vollziehung betraut:“
  * Art 5 Abs 5 Z 4 lit a: „der Bundesminister für Justiz hinsichtlich §§ 1, 3 und 4 Abs. 1 und 2 und der Bekanntmachungspflicht nach § 2 Abs. 3;“
  * Art 5 Abs 5 Z 4 lit b: „der Bundesminister für Finanzen hinsichtlich § 4 Abs. 4;“
  * Art 5 Abs 5 Z 4 lit c: „die Landesregierungen hinsichtlich der übrigen Bestimmungen.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das RIS führt keine Rechtsprechung zu dieser Übergangsbestimmung unter „MRG Art. 5“ (eine Abfrage ergibt dort keine Treffer, was nicht »keine Rechtsprechung« hieße); eine Suche unter dem Änderungsgesetz (BGBl. Nr. 68/1991) wurde nicht gemacht. VwGH und VfGH nicht abgefragt.
* Art. 5: nicht abgefragt (Übergangsbestimmung aus BGBl. Nr. 68/1991. Das RIS führt Rechtsprechung dazu nicht unter „MRG Art. 5“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; von Hand suchen, etwa `python3 tools/ris.py judikatur --suchworte "BGBl. Nr. 68/1991" --text`, oder als nicht abgefragt vermerken)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Lücke zwischen zwei Datumsbereichen (Abs 3 Z 1 lit a und lit c):** Abs 3 Z 1 lit a erfasst Aufwendungen „vor dem 1. Jänner 1982“, lit c Aufwendungen „nach dem 1. Jänner 1982“; Aufwendungen genau am 1. Jänner 1982 (ohne öffentliche Mittel) fallen in keine der beiden. Z 2 erklärt die „übrigen“, durch Z 1 nicht erfassten Ansprüche für unanwendbar; das Modell gibt dort `.neuGiltNicht` (`ersatz_grenzen`).
* Z 1 knüpft an „die Ansprüche nach dem 1. März 1991 fällig werden“; Ansprüche, die am 1. März 1991 selbst fällig werden, erfasst Z 1 nicht (das Modell folgt dem Wortlaut »nach dem«); für sie gilt Z 2 (`.neuGiltNicht`).
* lit a spricht von Aufwendungen „nach dem 28. Februar 1991“, lit c von Aufwendungen „vor dem 1. März 1991“: Aufwendungen am 28. Februar 1991 fallen damit in lit c (mit Zwanzigstel), solche ab 1. März 1991 in lit a (neu); es gibt keine Lücke.
* Abs 3 Satz 1 sagt „soweit Art. I Z 1 und Z 8 keine gesonderten Regelungen vorsehen“; diese Regelungen stehen nicht im Text von Art. 5 und werden im Modell nicht geführt (Eingabe `abweichend` bei Abs 2).

## Befunde

* **Inkrafttreten und frühere Verträge (Abs 1 und 2; `abs1_bis_abs4_grenzen`):** Ab 1. März 1991; frühere Verträge sind erfasst, soweit nichts anderes bestimmt ist.
* **Ersatzansprüche (Abs 3 Z 1 und 2; `ersatz_grenzen`):** Neues Recht für nach dem 1. März 1991 fällig werdende Ansprüche aus Aufwendungen vor 1982, nach Februar 1991 und aus öffentlichen Mitteln; dazwischen mit Abschreibung auf ein Zwanzigstel; sonst unanwendbar.
* **Verfahren, Geschäftsjahre, Verordnung (Abs 3 Z 3, Abs 4; `abs1_bis_abs4_grenzen`):** Anhängige Verfahren laufen nach bisherigem Recht; neues Recht für Geschäftsjahre ab 1. Jänner 1992; Verordnungen ab 1. März 1991 möglich.

**Annahmen:** Alle Tage sind Eingaben ohne Voreinstellung; `oeffentlicheMittel` und `abweichend` sind Tatsachen. Für die Abschreibungsquote ist nur die Art des Ausgangs (`.neuMitZwanzigstel`) modelliert, nicht die Berechnung des Ersatzes.

## Nicht modelliert

* @nicht-modelliert art5/abs5/satz1: Vollziehungsklausel (Zuständigkeit für die Vollziehung der Artikel dieses Bundesgesetzes und von Bestimmungen anderer Gesetze: Wohnungsgemeinnützigkeitsgesetz, MRG § 59, Aktiengesetz § 273), Organisationsnorm ohne Zahl, Frist oder Ausnahme; nur zitiert.
* @nicht-modelliert art5/abs5/z1: Vollziehungsklausel (Zuständigkeit für die Vollziehung der Artikel dieses Bundesgesetzes und von Bestimmungen anderer Gesetze: Wohnungsgemeinnützigkeitsgesetz, MRG § 59, Aktiengesetz § 273), Organisationsnorm ohne Zahl, Frist oder Ausnahme; nur zitiert.
* @nicht-modelliert art5/abs5/z2: Vollziehungsklausel (Zuständigkeit für die Vollziehung der Artikel dieses Bundesgesetzes und von Bestimmungen anderer Gesetze: Wohnungsgemeinnützigkeitsgesetz, MRG § 59, Aktiengesetz § 273), Organisationsnorm ohne Zahl, Frist oder Ausnahme; nur zitiert.
* @nicht-modelliert art5/abs5/z3: Vollziehungsklausel (Zuständigkeit für die Vollziehung der Artikel dieses Bundesgesetzes und von Bestimmungen anderer Gesetze: Wohnungsgemeinnützigkeitsgesetz, MRG § 59, Aktiengesetz § 273), Organisationsnorm ohne Zahl, Frist oder Ausnahme; nur zitiert.
* @nicht-modelliert art5/abs5/z4/satz1: Vollziehungsklausel (Zuständigkeit für die Vollziehung der Artikel dieses Bundesgesetzes und von Bestimmungen anderer Gesetze: Wohnungsgemeinnützigkeitsgesetz, MRG § 59, Aktiengesetz § 273), Organisationsnorm ohne Zahl, Frist oder Ausnahme; nur zitiert.
* @nicht-modelliert art5/abs5/z4/lita: Vollziehungsklausel (Zuständigkeit für die Vollziehung der Artikel dieses Bundesgesetzes und von Bestimmungen anderer Gesetze: Wohnungsgemeinnützigkeitsgesetz, MRG § 59, Aktiengesetz § 273), Organisationsnorm ohne Zahl, Frist oder Ausnahme; nur zitiert.
* @nicht-modelliert art5/abs5/z4/litb: Vollziehungsklausel (Zuständigkeit für die Vollziehung der Artikel dieses Bundesgesetzes und von Bestimmungen anderer Gesetze: Wohnungsgemeinnützigkeitsgesetz, MRG § 59, Aktiengesetz § 273), Organisationsnorm ohne Zahl, Frist oder Ausnahme; nur zitiert.
* @nicht-modelliert art5/abs5/z4/litc: Vollziehungsklausel (Zuständigkeit für die Vollziehung der Artikel dieses Bundesgesetzes und von Bestimmungen anderer Gesetze: Wohnungsgemeinnützigkeitsgesetz, MRG § 59, Aktiengesetz § 273), Organisationsnorm ohne Zahl, Frist oder Ausnahme; nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen aus BGBl. Nr. 68/1991 (Art. 5 MRG) (Übergang, Stichtage) | `ersatz_grenzen`, `abs1_bis_abs4_grenzen`

namespace AustrianLawLean.MRG.Uebergang1991

open AustrianLawLean.Grundlagen
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung vor nach)
open AustrianLawLean.MRG.Ausserkrafttreten (auchVorherBegruendet anhaengigZumStichtag neuWennNach)

/-- Art. 5 Abs 1 (BGBl. Nr. 68/1991):
    @key art5/abs1
    Das Bundesgesetz tritt mit 1. März 1991 in Kraft. -/
def inkraft1991 : Datum := ⟨1991, 3, 1⟩

/-- Art. 5 Abs 2:
    @key art5/abs2
    Soweit im Folgenden nichts anderes bestimmt ist (`abweichend`), gelten Art. I und II auch für Miet- und sonstige Nutzungsverträge, die vor dem Inkrafttreten geschlossen worden sind (Baustein `auchVorherBegruendet`). -/
def auchFruehereVertraege (abschluss tag : Datum) (abweichend : Bool) : Anwendung :=
  auchVorherBegruendet inkraft1991 abschluss tag abweichend

/-- Der Ausgang für Ersatzansprüche nach § 10 MRG und die gleichgestellten Ansprüche nach dem WGG. -/
inductive Ersatz91 where
  /-- Die neuen Vorschriften sind anzuwenden (Z 1 lit a und b). -/
  | neu
  /-- Die neuen Vorschriften sind anzuwenden, mit der jährlichen Abschreibungsquote von einem Zwanzigstel, und die Vorlage von Rechnungen ist keine Anspruchsvoraussetzung (Z 1 lit c). -/
  | neuMitZwanzigstel
  /-- Die neuen Vorschriften sind unanwendbar (Z 2). -/
  | neuGiltNicht
  deriving DecidableEq, Repr

/-- Art. 5 Abs 3 Satz 1 bis Z 2:
    @key art5/abs3/satz1
    @key art5/abs3/z1/satz1
    @key art5/abs3/z1/lita
    @key art5/abs3/z1/litb
    @key art5/abs3/z1/litc
    @key art5/abs3/z2
    § 20 Abs. 5 und § 22 Abs. 1 Z 4 WGG beziehungsweise § 10 und § 37 Abs. 1 Z 6 MRG in der neuen Fassung sind anwendbar, wenn die Ansprüche nach dem 1. März 1991 fällig werden: lit a auf Ersatz für Aufwendungen, die vor dem 1. Jänner 1982
    oder nach dem 28. Februar 1991 vorgenommen wurden; lit b auf alle mit öffentlichen Mitteln einer Gebietskörperschaft geförderten Aufwendungen; lit c auf Aufwendungen ohne öffentliche Mittel nach dem 1. Jänner 1982, aber vor dem 1. März 1991, mit
    der Maßgabe, dass die jährliche Abschreibungsquote allgemein ein Zwanzigstel beträgt und die Vorlage von Rechnungen nicht Anspruchsvoraussetzung ist. Z 2: Für die übrigen, durch Z 1 nicht erfassten Ansprüche sind sie unanwendbar. Aufwendungen genau am
    1. Jänner 1982 ohne öffentliche Mittel fallen weder unter lit a (»vor dem«) noch lit c (»nach dem«) und damit unter Z 2 (`.neuGiltNicht`). -/
def ersatzNeuesRecht (faelligkeit aufwandAm : Datum) (oeffentlicheMittel : Bool) : Ersatz91 :=
  if !(nach inkraft1991 faelligkeit) then .neuGiltNicht
  else if oeffentlicheMittel || vor aufwandAm ⟨1982, 1, 1⟩ || nach ⟨1991, 2, 28⟩ aufwandAm then .neu
  else if nach ⟨1982, 1, 1⟩ aufwandAm && vor aufwandAm inkraft1991 then .neuMitZwanzigstel
  else .neuGiltNicht

/-- Art. 5 Abs 3 Z 3:
    @key art5/abs3/z3
    Am 1. März 1991 bei Gericht (der Gemeinde) anhängige Verfahren sind nach den bisherigen Vorschriften durchzuführen (Baustein `anhaengigZumStichtag`). -/
def anhaengigeVerfahren (anhaengigGemacht : Datum) (beendet : Option Datum) : Anwendung :=
  anhaengigZumStichtag inkraft1991 anhaengigGemacht beendet

/-- Art. 5 Abs 4 Satz 1:
    @key art5/abs4/satz1
    Art. I Z 5, 6 und 7 und Art. III Z 1 sind erstmals auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 1991 beginnen. -/
def geschaeftsjahrNeu (beginn : Datum) : Anwendung := neuWennNach ⟨1991, 12, 31⟩ beginn

/-- Art. 5 Abs 4 Satz 2:
    @key art5/abs4/satz2
    Eine Verordnung nach § 23 Abs. 4 WGG kann jedoch bereits ab 1. März 1991 erlassen werden: `true` ab dem Inkrafttreten. -/
def verordnungErlassbar (tag : Datum) : Bool := Datum.le inkraft1991 tag

/-- **Befund (Abs 3 Z 1 und 2):** Ersatz für Aufwendungen vor dem 1. Jänner 1982 (fällig nach dem 1. März 1991): neu; am 1. Jänner 1982 ohne öffentliche Mittel: unanwendbar; am 2. Jänner 1982 ohne öffentliche Mittel: neu mit Zwanzigstel;
    am 28. Februar 1991: Zwanzigstel; am 1. März 1991 (nicht »vor dem 1. März«, aber auch nicht »nach dem 28. Februar« für lit a): neu (lit a: nach dem 28. Februar 1991); mit öffentlichen Mitteln stets neu; fällig am 1. März 1991 selbst: unanwendbar. -/
theorem ersatz_grenzen :
    ersatzNeuesRecht ⟨1991, 3, 2⟩ ⟨1981, 12, 31⟩ false = .neu ∧ ersatzNeuesRecht ⟨1991, 3, 2⟩ ⟨1982, 1, 1⟩ false = .neuGiltNicht ∧
    ersatzNeuesRecht ⟨1991, 3, 2⟩ ⟨1982, 1, 2⟩ false = .neuMitZwanzigstel ∧ ersatzNeuesRecht ⟨1991, 3, 2⟩ ⟨1991, 2, 28⟩ false = .neuMitZwanzigstel ∧
    ersatzNeuesRecht ⟨1991, 3, 2⟩ ⟨1991, 3, 1⟩ false = .neu ∧ ersatzNeuesRecht ⟨1991, 3, 2⟩ ⟨1985, 1, 1⟩ true = .neu ∧
    ersatzNeuesRecht ⟨1991, 3, 1⟩ ⟨1985, 1, 1⟩ true = .neuGiltNicht ∧ ersatzNeuesRecht ⟨1991, 3, 2⟩ ⟨1982, 1, 1⟩ true = .neu := by
  decide

/-- **Befund (Abs 1 bis 4):** Inkrafttreten am 1. März 1991; ein am 28. Februar 1991 eingebrachtes offenes Verfahren läuft nach bisherigem Recht, ein vom 1. März 1991 nicht erfasst (die Bestimmung sagt dazu nichts); Geschäftsjahre, die am 1. Jänner 1992 beginnen,
    fallen unter das neue Recht, die vom 31. Dezember 1991 nicht; Verordnungen sind ab dem 1. März 1991 erlassbar, am 28. Februar nicht. -/
theorem abs1_bis_abs4_grenzen :
    auchFruehereVertraege ⟨1991, 2, 28⟩ ⟨1991, 3, 1⟩ false = .neu ∧ auchFruehereVertraege ⟨1991, 3, 1⟩ ⟨1991, 3, 1⟩ false = .ungeregelt ∧
    anhaengigeVerfahren ⟨1991, 2, 28⟩ none = .bisherig ∧ anhaengigeVerfahren ⟨1991, 3, 1⟩ none = .ungeregelt ∧
    geschaeftsjahrNeu ⟨1992, 1, 1⟩ = .neu ∧ geschaeftsjahrNeu ⟨1991, 12, 31⟩ = .ungeregelt ∧
    verordnungErlassbar ⟨1991, 3, 1⟩ = true ∧ verordnungErlassbar ⟨1991, 2, 28⟩ = false := by
  decide

end AustrianLawLean.MRG.Uebergang1991
