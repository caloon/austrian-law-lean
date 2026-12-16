import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Zurückbehaltungsrecht und Befriedigungsrecht des Unternehmers (§§ 369 bis 372 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 369 (`NOR40069975`), § 370 (`NOR40120186`), § 371 (`NOR40069977`), § 372 (`NOR40069978`).

Viertes Buch, Erster Abschnitt „Allgemeine Vorschriften“ (Zurückbehaltungsrecht unter Unternehmern). Modelliert sind die Voraussetzungen des Zurückbehaltungsrechts (§ 369 Abs 1: Unternehmer, fällige Forderung, bewegliche Sache oder Wertpapier des Schuldners, Innehabung mit Willen des Schuldners, noch innegehabt), seine Grenzen (Abs 2 dinglich berechtigte Dritte, Abs 3 Anweisung), die Abwendung durch Sicherheit (Abs 4), das außerordentliche Zurückbehaltungsrecht wegen nicht fälliger Forderungen (§ 370), das Befriedigungsrecht mit Vorrang, Wochenfrist und vollstreckbarem Titel (§ 371) und die Eigentumsfiktion (§ 372). Die Pfandrechtsvorschriften des ABGB, auf die § 371 Abs 2 verweist, stehen im Modul `ABGB.PfandVerwertungAussergerichtlich`; sie werden hier nicht noch einmal modelliert. Wo der Text eine Wertung verlangt („mit dessen Willen“, „widerstreitet“, Konkursverfahren, ausreichende Sicherheit), ist sie eine Eingabe vom Typ `Wertung`, und `und`/`oder` rechnen nach Kleene: feststehend schlägt offen.

Zitate:
* **§ 369 UGB:**
  * § 369 Abs 1 Satz 1: „Ein Unternehmer hat für die fälligen Forderungen, die ihm gegen einen anderen Unternehmer aus den zwischen ihnen geschlossenen unternehmensbezogenen Geschäften zustehen, ein Zurückbehaltungsrecht an den beweglichen Sachen und Wertpapieren des Schuldners, die mit dessen Willen auf Grund von unternehmensbezogenen Geschäften in seine Innehabung gelangt sind, sofern er sie noch innehat, insbesondere mittels Konnossements, Ladescheins oder Lagerscheins darüber verfügen kann.“
  * § 369 Abs 1 Satz 2: „Das Zurückbehaltungsrecht ist auch dann begründet, wenn das Eigentum an dem Gegenstand vom Schuldner auf den Gläubiger übergegangen ist oder von einem Dritten für den Schuldner auf den Gläubiger übertragen wurde, aber auf den Schuldner zurückzuübertragen ist.“
  * § 369 Abs 2: „Einem dinglich berechtigten Dritten gegenüber besteht das Zurückbehaltungsrecht nicht.“
  * § 369 Abs 3: „Das Zurückbehaltungsrecht ist ausgeschlossen, wenn die Zurückbehaltung des Gegenstandes der von dem Schuldner vor oder bei der Übergabe erteilten Anweisung oder der von dem Gläubiger übernommenen Verpflichtung, in einer bestimmten Weise mit dem Gegenstande zu verfahren, widerstreitet.“
  * § 369 Abs 4 Satz 1: „Der Schuldner kann die Ausübung des Zurückbehaltungsrechts durch Sicherheitsleistung abwenden.“
  * § 369 Abs 4 Satz 2: „Die Sicherheitsleistung durch Bürgen ist ausgeschlossen.“
* **§ 370 UGB:**
  * § 370 Abs 1 Satz 1: „Das Zurückbehaltungsrecht kann auch wegen nicht fälliger Forderungen geltend gemacht werden:“
  * § 370 Abs 1 Z 1: „wenn über das Vermögen des Schuldners das Konkursverfahren eröffnet ist oder der Schuldner seine Zahlungen eingestellt hat;“
  * § 370 Abs 1 Z 2: „wenn eine Zwangsvollstreckung in das Vermögen des Schuldners ohne Erfolg versucht ist.“
  * § 370 Abs 2: „Der Geltendmachung des Zurückbehaltungsrechts steht die Anweisung des Schuldners oder die Übernahme der Verpflichtung, in einer bestimmten Weise mit dem Gegenstande zu verfahren, nicht entgegen, sofern die im Abs. 1 Nr. 1, 2 bezeichneten Tatsachen erst nach der Übergabe des Gegenstandes oder nach der Übernahme der Verpflichtung dem Gläubiger bekannt werden.“
* **§ 371 UGB:**
  * § 371 Abs 1 Satz 1: „Der Gläubiger ist kraft des Zurückbehaltungsrechts befugt, sich aus dem zurückbehaltenen Gegenstande für seine Forderung zu befriedigen.“
  * § 371 Abs 1 Satz 2: „Der Gläubiger hat gegenüber einem an dem Gegenstand nach der Entstehung des Zurückbehaltungsrechts durch Pfändung entstandenen Pfandrecht in Ansehung der Befriedigung aus dem Gegenstand den Vorrang.“
  * § 371 Abs 2 Satz 1: „Die Befriedigung erfolgt nach den für das Pfandrecht geltenden Vorschriften.“
  * § 371 Abs 2 Satz 2: „An die Stelle der in § 466b Abs. 1 ABGB bestimmten Frist von einem Monat tritt eine solche von einer Woche.“
  * § 371 Abs 3 Satz 1: „Sofern die Befriedigung nicht im Wege der Zwangsvollstreckung stattfindet, ist sie erst zulässig, nachdem der Gläubiger einen vollstreckbaren Titel für sein Recht auf Befriedigung gegen den Eigentümer oder, wenn der Gegenstand ihm selbst gehört, gegen den Schuldner erlangt hat; in dem letzteren Falle finden die den Eigentümer betreffenden Vorschriften des ABGB über die Befriedigung auf den Schuldner entsprechende Anwendung.“
  * § 371 Abs 3 Satz 2: „In Ermangelung des vollstreckbaren Titels ist der Verkauf des Gegenstandes nicht rechtmäßig.“
* **§ 372 UGB:**
  * § 372: „In Ansehung der Befriedigung aus dem zurückbehaltenen Gegenstande gilt zu Gunsten des Gläubigers der Schuldner, sofern er beim Erwerb der Innehabung des Gläubigers der Eigentümer des Gegenstandes war, auch weiter als Eigentümer, sofern nicht der Gläubiger weiß, daß der Schuldner nicht mehr Eigentümer ist.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 369 (5 Treffer, alle gelesen), § 370 (0), § 371 (0), § 372 (0). Nicht abgefragt: VwGH und VfGH. Die Rechtssätze zu § 369 betreffen zum Teil § 369 HGB (vor dem UGB); wo nur das HGB genannt ist, steht es dabei.
* § 369, OGH **RS0062545** (`ECLI:AT:OGH0002:1988:RS0062545`, 4Ob544/88; 5Ob113/09t; 7Ob139/15i; 8Ob54/20d; 2020-10-23), zu § 369 HGB: »Die Anwendung des § 369 HGB setzt fällige Forderungen eines Kaufmannes gegen einen anderen aus den zwischen ihnen geschlossenen beiderseitigen Handelsgeschäften voraus; Minderkaufmannseigenschaft ist ausreichend.« Das Modell verlangt nach dem Wortlaut des UGB, dass beide Seiten Unternehmer sind (`glaeubigerUnternehmer` und `schuldnerUnternehmer`); den Satz über Minderkaufleute überträgt es nicht aufs UGB (nicht geprüft, ob und wie er fortgilt).
* § 369, OGH **RS0015228** (`ECLI:AT:OGH0002:1932:RS0015228`, 2Ob167/32; 6Ob130/02i; 5Ob113/09t; 3Ob168/11v; 2012-01-18): »Wer eine Sache, auf die er einen Aufwand gemacht hat, vor dessen Bezahlung herausgibt, kann wegen dieses Aufwandes das Zurückbehaltungsrecht an der Sache nicht mehr ausüben, mag auch diese wieder in seine Innehabung gekommen sein.« Im Modell `rueckgabeWirkung`.
* § 369, OGH **RS0011480** (`ECLI:AT:OGH0002:1981:RS0011480`, 4Ob503/80; 3Ob578/91; 5Ob113/09t; 7Ob164/10h; 2010-11-24): »Nach §§ 410, 440 HGB sowie § 471 ABGB ist Konnexität zwischen dem Herausgabeanspruch und den zu sichernden Forderungen notwendig. Das kaufmännische Zurückbehaltungsrecht des § 369 HGB kann zwar auch zugunsten nicht konnexer Forderungen ausgeübt werden; die Zurückbehaltung darf aber nicht einer vom Schuldner vor oder bei der Übergabe erteilten Anweisung oder der vom Gläubiger (z.B. Spediteur oder Frachtführer) übernommene Verpflichtung widersprechen, mit dem Gegenstand in einer bestimmten Weise zu verfahren.« Im Modell ist Konnexität unerheblich (`zurueckbehaltungsrecht_konnexitaet_egal`), die Anweisung ein Hindernis (`anweisungWiderstreitet`).
* § 369, OGH **RS0125671** (`ECLI:AT:OGH0002:2009:RS0125671`, 5Ob113/09t; 2009-11-24): »Das Einverständnis des Schuldners mit der Gewahrsame des Gläubigers an der zurückbehaltenen Sache ist nach § 369 UGB Voraussetzung für das Entstehen des Zurückbehaltungsanspruchs. Der Einwand eines Willensmangels ist daher grundsätzlich beachtlich und zu prüfen, auch wenn § 1440 ABGB auf unternehmensbezogene Geschäfte nicht unmittelbar anwendbar ist.« Im Modell die Wertung `mitWillenInnegehabt`; sie schließt den Einwand eines Willensmangels ein. Wie ein Willensmangel wirkt, sagt der Rechtssatz nicht („beachtlich und zu prüfen“); das Modell entscheidet es nicht.
* § 369, OGH **RS0125668** (`ECLI:AT:OGH0002:2009:RS0125668`, 5Ob113/09t; 2009-11-24): »Das Zurückbehaltungsrecht an einer gemäß § 369 UGB in die Innehabung des Gläubigers gelangten Sache kann auch für eine Forderung ausgeübt werden, die schon einmal durch dieselbe, vom Gläubiger ehemals ohne Vorbehalt zurückgestellte Sache gesichert war.« Im Modell `rueckgabeWirkung`.
* §§ 370, 371, 372: keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §370“, „UGB §371“, „UGB §372“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* RS0015228 (Aufwand, Herausgabe vor Bezahlung) und RS0125668 (Forderung, die schon einmal durch dieselbe, ohne Vorbehalt zurückgestellte Sache gesichert war) betreffen beide die Rückgabe einer Sache. Sie stammen aus derselben Entscheidung (5Ob113/09t steht in beiden Ketten); wie sie sich für eine Aufwandsforderung abgrenzen, die früher durch dieselbe Sache gesichert war, geht aus den Rechtssätzen nicht hervor. Das Modell lässt diesen Überschneidungsfall `offen` (`rueckgabe_ueberschneidung_offen`); die Entscheidungen sind nicht gelesen.
* § 370 Abs 1 Z 1 nennt das „Konkursverfahren“; ob etwa ein Sanierungsverfahren darunter fällt, sagt der Text nicht. Das Modell führt es als Wertung `konkursverfahren`.
* § 371 Abs 2 Satz 2 sagt „eine solche von einer Woche“; ob die Frist am siebenten oder erst am achten Tag nach der Androhung endet, sagt der Text nicht. Das Modell lässt den Verkauf am siebenten Tag nach der Androhung zu (`verkaufNachWochenfrist`, beidseitig geprüft).
* § 371 Abs 2 Satz 2 und § 368 ersetzen die Monatsfrist des § 466b Abs 1 ABGB durch eine Woche. Das ABGB-Modul (`ABGB.PfandVerwertungAussergerichtlich.verkaufZulaessig`) hat die Monatsfrist fest und nimmt Monate als Zahl; die Wochenfrist ist hier eigenständig mit `Datum` gerechnet (`verkaufNachWochenfrist`). Ein gemeinsamer Frist-Parameter besteht nicht; das ABGB-Modul bleibt unverändert, damit seine Sätze nicht brechen.
* § 372 sagt „weiß“; fahrlässige Unkenntnis nennt der Text nicht, das Modell prüft nur die Kenntnis (`eigentumsfiktionGreift`).
* Die Überschrift von § 372 im RIS nennt auch eine „Rechtskraftwirkung“; der Text des § 372 enthält davon nichts (Anzeige, kein Gesetzestext).

## Befunde

* **Zurückbehaltungsrecht (`zbr_beispiele`, `zbr_ohne_unternehmer_nein`):** Es besteht nur, wenn beide Unternehmer sind, die Forderung fällig ist (oder § 370 gilt), die Sache beweglich und dem Schuldner zuzurechnen ist, mit seinem Willen innegehabt wird und die Innehabung fortbesteht; Konnexität ist nicht nötig (`zurueckbehaltungsrecht_konnexitaet_egal`).
* **Dritte und Anweisung (`zbr_dritter_nein`, `zbr_anweisung_beispiele`):** Gegenüber einem dinglich berechtigten Dritten besteht es nicht, auch nicht, wenn alle Voraussetzungen offen sind (feststehend schlägt offen); eine widerstreitende Anweisung schließt es aus, außer die Tatsachen des § 370 Abs 1 wurden erst nach der Übergabe bekannt; ist offen, ob diese Tatsachen vorliegen, ist auch offen, ob das Hindernis wegfällt (`anweisungHindernis` rechnet nach Kleene).
* **Abwendung (`abwendung_beispiele`):** Der Schuldner kann das Zurückbehaltungsrecht durch Sicherheit abwenden, durch Bürgen nicht.
* **Außerordentliches Zurückbehaltungsrecht (`aussergewoehnlich_beispiele`):** Konkursverfahren, Zahlungseinstellung oder erfolglose Zwangsvollstreckung ersetzen die Fälligkeit.
* **Befriedigung (`verkauf_beispiele`, `wochenfrist_grenzen`, `vorrang_beispiele`, `titel_beispiele`):** Der Verkauf ist ohne vollstreckbaren Titel (gegen den Eigentümer, bei eigenem Eigentum gegen den Schuldner; `titelGenuegt` trennt, wem der Gegenstand gehört und gegen wen der Titel lautet) nicht rechtmäßig, außer im Wege der Zwangsvollstreckung; die Frist beträgt eine Woche (`verkaufRechtmaessig` verbindet Zurückbehaltungsrecht, Titel und Wochenfrist); der Vorrang vor einem später durch Pfändung entstandenen Pfandrecht gilt nur für Pfandrechte nach dem Zurückbehaltungsrecht.
* **Eigentumsfiktion (`fiktion_beispiele`):** Der Schuldner gilt für die Befriedigung weiter als Eigentümer, wenn er es beim Erwerb der Innehabung war und der Gläubiger das Ende des Eigentums nicht kennt.
* **Rückgabe (`rueckgabe_beispiele`):** Wer eine Sache vor Bezahlung des Aufwands herausgibt, kann wegen dieses Aufwands nicht mehr zurückbehalten (RS0015228); eine früher gesicherte, ohne Vorbehalt zurückgestellte Forderung kann bei neuer Innehabung wieder gesichert sein (RS0125668).

**Annahmen:**
* Die Wertungen (Willen des Schuldners, Anweisung, Konkursverfahren, ausreichende Sicherheit) sind Eingaben; Voreinstellung ist nirgends vorgesehen.
* Das Modell prüft das Zurückbehaltungsrecht an einem einzelnen Gegenstand und einer einzelnen Forderung.
* Die Rückgabe-Regeln (`rueckgabeWirkung`) sind Rechtssätze zu einem Fall (Aufwand, früher gesicherte Forderung); für andere Fälle sagen sie nichts (`offen`).

## Nicht modelliert

* @nicht-modelliert p371/abs2/satz1: Verweis auf die Pfandrechtsvorschriften des ABGB (Modul `ABGB.PfandVerwertungAussergerichtlich`); eine eigene Rechenregel enthält der Satz nicht, die Abweichung der Frist steht in Satz 2 (`verkaufNachWochenfrist`).
* @nicht-modelliert p371/abs4: Anmerkung („aufgehoben durch BGBl. I Nr. 120/2005“); der Absatz ist aufgehoben und enthält keine geltende Regel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 369 bis 372 UGB, OGH RS0062545, RS0015228, RS0011480, RS0125671, RS0125668 (Zurückbehaltungsrecht, Anweisung, Sicherheit, außerordentliches Recht, Befriedigung, Wochenfrist, Titel, Eigentumsfiktion) | `zbr_beispiele`, `zbr_dritter_nein`, `wochenfrist_grenzen`, `titel_beispiele`, `fiktion_beispiele`, `rueckgabe_beispiele`

namespace AustrianLawLean.UGB.Zurueckbehaltungsrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tatsachen und Wertungen für das Zurückbehaltungsrecht des § 369 Abs 1 an einem Gegenstand. -/
structure Lage where
  /-- Der Gläubiger ist Unternehmer. -/
  glaeubigerUnternehmer : Bool
  /-- Der Schuldner ist Unternehmer. -/
  schuldnerUnternehmer : Bool
  /-- Die Forderung ist fällig. -/
  forderungFaellig : Bool
  /-- Die Forderung ergibt sich aus den zwischen ihnen geschlossenen unternehmensbezogenen Geschäften. -/
  ausUnternehmensbezogenenGeschaeften : Bool
  /-- Der Gegenstand ist eine bewegliche Sache oder ein Wertpapier. -/
  beweglicheSacheOderWertpapier : Bool
  /-- Der Gegenstand gehört dem Schuldner (Satz 1). -/
  schuldnerEigentuemer : Bool
  /-- Das Eigentum ist vom Schuldner auf den Gläubiger übergegangen oder von einem Dritten für den Schuldner auf den Gläubiger übertragen worden, ist aber auf den Schuldner zurückzuübertragen (Satz 2). -/
  eigentumZurueckzuuebertragen : Bool
  /-- Der Gegenstand ist mit dem Willen des Schuldners in die Innehabung des Gläubigers gelangt (einschließlich des Einwands eines Willensmangels, RS0125671). -/
  mitWillenInnegehabt : Wertung
  /-- Der Gegenstand ist auf Grund von unternehmensbezogenen Geschäften in die Innehabung gelangt. -/
  aufGrundUnternehmensbezogenerGeschaefte : Bool
  /-- Der Gläubiger hat den Gegenstand tatsächlich noch inne. -/
  tatsaechlichInne : Bool
  /-- Der Gläubiger kann über den Gegenstand mittels Konnossement, Ladeschein oder Lagerschein verfügen. -/
  verfuegtMittelsPapier : Bool
  /-- Eine Anweisung des Schuldners vor oder bei der Übergabe oder eine vom Gläubiger übernommene Verpflichtung widerstreitet der Zurückbehaltung. -/
  anweisungWiderstreitet : Wertung

/-- § 369 Abs 1 Satz 2: Der Gegenstand gilt als „des Schuldners“, wenn er ihm gehört oder wenn das Eigentum auf den Gläubiger übergegangen oder für den Schuldner auf ihn übertragen wurde, aber zurückzuübertragen ist.
    @key 10001702/p369/abs1/satz2 -/
def gehoertDemSchuldnerNach369 (schuldnerEigentuemer eigentumBeimGlaeubigerZurueckzuuebertragen : Bool) : Bool :=
  schuldnerEigentuemer || eigentumBeimGlaeubigerZurueckzuuebertragen

/-- § 369 Abs 1 Satz 1: Der Gläubiger hat den Gegenstand noch inne, oder er kann mittels Konnossement, Ladeschein oder Lagerschein darüber verfügen („insbesondere“).
    @key 10001702/p369/abs1/satz1 -/
def innehabungNach369 (tatsaechlichInne verfuegtMittelsPapier : Bool) : Bool := tatsaechlichInne || verfuegtMittelsPapier

/-- § 370 Abs 1: Das Zurückbehaltungsrecht gilt auch wegen nicht fälliger Forderungen, wenn über das Vermögen des Schuldners das Konkursverfahren eröffnet ist oder er seine Zahlungen eingestellt hat (Z 1) oder
    eine Zwangsvollstreckung in sein Vermögen ohne Erfolg versucht ist (Z 2). Ob das Konkursverfahren eröffnet ist, ist eine Wertung (Wortlautfrage).
    @key 10001702/p370/abs1/satz1, 10001702/p370/abs1/z1, 10001702/p370/abs1/z2 -/
def aussergewoehnlich370 (konkursverfahren : Wertung) (zahlungenEingestellt zwangsvollstreckungErfolglos : Bool) : Wertung :=
  Wertung.oder konkursverfahren (Wertung.ofBool (zahlungenEingestellt || zwangsvollstreckungErfolglos))

/-- § 370 Abs 2: Die Anweisung oder die übernommene Verpflichtung steht dem Zurückbehaltungsrecht nicht entgegen, wenn die Tatsachen des § 370 Abs 1 Z 1 und 2 dem Gläubiger erst nach der Übergabe des Gegenstands
    oder nach der Übernahme der Verpflichtung bekannt wurden. Dann ist das Hindernis des § 369 Abs 3 weggefallen (`nein`); sonst bleibt es, wie es ist.
    Ob die Tatsachen des § 370 Abs 1 vorliegen (`aussergewoehnlich`), ist eine Wertung: Ist sie offen, ist auch offen, ob das Hindernis wegfällt (`Wertung.und` nach Kleene);
    ein feststehendes „nein“ des Hindernisses bleibt dabei `nein`, ein feststehendes „ja“ wird `offen`.
    @key 10001702/p370/abs2 -/
def anweisungHindernis (anweisungWiderstreitet aussergewoehnlich : Wertung) (tatsachenErstNachUebergabeBekannt : Bool) : Wertung :=
  let hindernisFaellt := Wertung.und (Wertung.ofBool tatsachenErstNachUebergabeBekannt) aussergewoehnlich
  Wertung.und anweisungWiderstreitet (Wertung.nicht hindernisFaellt)

/-- § 369 Abs 1 und 3: Das Zurückbehaltungsrecht besteht, wenn beide Unternehmer sind, die Forderung fällig ist (oder § 370 Abs 1 gilt), sie aus unternehmensbezogenen Geschäften zwischen ihnen stammt, der Gegenstand eine bewegliche Sache
    oder ein Wertpapier des Schuldners ist, mit dessen Willen auf Grund unternehmensbezogener Geschäfte noch innegehabt wird und keine Anweisung widerstreitet (Abs 3, mit § 370 Abs 2). Die Konnexität der Forderung zum Gegenstand ist nicht verlangt
    (RS0011480), der Parameter `_konnex` ist daher ohne Wirkung (`zurueckbehaltungsrecht_konnexitaet_egal`).
    Der Gegenstand gilt als „des Schuldners“ nach Satz 1 und 2 (`gehoertDemSchuldnerNach369`), die Innehabung umfasst die Verfügung mittels Konnossement, Ladeschein oder Lagerschein (`innehabungNach369`).
    @key 10001702/p369/abs1/satz1, 10001702/p369/abs3 -/
def zbr369 (l : Lage) (aussergewoehnlich : Wertung) (tatsachenErstNachUebergabeBekannt : Bool) (_konnex : Bool) : Wertung :=
  let faelligkeit := Wertung.oder (Wertung.ofBool l.forderungFaellig) aussergewoehnlich
  let tatsachen := Wertung.ofBool (l.glaeubigerUnternehmer && l.schuldnerUnternehmer && l.ausUnternehmensbezogenenGeschaeften && l.beweglicheSacheOderWertpapier &&
    gehoertDemSchuldnerNach369 l.schuldnerEigentuemer l.eigentumZurueckzuuebertragen && l.aufGrundUnternehmensbezogenerGeschaefte &&
    innehabungNach369 l.tatsaechlichInne l.verfuegtMittelsPapier)
  Wertung.und tatsachen (Wertung.und faelligkeit (Wertung.und l.mitWillenInnegehabt (Wertung.nicht (anweisungHindernis l.anweisungWiderstreitet aussergewoehnlich tatsachenErstNachUebergabeBekannt))))

/-- Der Gegner, gegenüber dem das Zurückbehaltungsrecht geltend gemacht wird. -/
inductive Gegner where
  /-- der Schuldner. -/
  | schuldner
  /-- ein dinglich berechtigter Dritter. -/
  | dinglichBerechtigterDritter
  deriving DecidableEq, Repr

/-- § 369 Abs 2: Einem dinglich berechtigten Dritten gegenüber besteht das Zurückbehaltungsrecht nicht, auch dann nicht, wenn die Voraussetzungen des Abs 1 offen sind (feststehend schlägt offen).
    @key 10001702/p369/abs2 -/
def zurueckbehaltungsrecht (l : Lage) (aussergewoehnlich : Wertung) (tatsachenErstNachUebergabeBekannt : Bool) (_konnex : Bool) : Gegner → Wertung
  | .schuldner => zbr369 l aussergewoehnlich tatsachenErstNachUebergabeBekannt _konnex
  | .dinglichBerechtigterDritter => .nein

/-- Eine Lage, in der alle Voraussetzungen erfüllt sind (Beispiel, keine Voreinstellung). -/
def musterLage : Lage :=
  { glaeubigerUnternehmer := true, schuldnerUnternehmer := true, forderungFaellig := true, ausUnternehmensbezogenenGeschaeften := true,
    beweglicheSacheOderWertpapier := true, schuldnerEigentuemer := true, eigentumZurueckzuuebertragen := false, mitWillenInnegehabt := .ja, aufGrundUnternehmensbezogenerGeschaefte := true,
    tatsaechlichInne := true, verfuegtMittelsPapier := false, anweisungWiderstreitet := .nein }

theorem zbr_beispiele :
    zbr369 musterLage .nein false true = .ja ∧
    zbr369 { musterLage with forderungFaellig := false } .nein false true = .nein ∧
    zbr369 { musterLage with forderungFaellig := false } .ja false true = .ja ∧
    zbr369 { musterLage with forderungFaellig := false } .offen false true = .offen ∧
    zbr369 { musterLage with mitWillenInnegehabt := .offen } .nein false true = .offen ∧
    zbr369 { musterLage with mitWillenInnegehabt := .nein } .nein false true = .nein ∧
    zbr369 { musterLage with tatsaechlichInne := false } .nein false true = .nein ∧
    zbr369 { musterLage with tatsaechlichInne := false, verfuegtMittelsPapier := true } .nein false true = .ja ∧
    zbr369 { musterLage with beweglicheSacheOderWertpapier := false } .nein false true = .nein ∧
    zbr369 { musterLage with schuldnerEigentuemer := false } .nein false true = .nein ∧
    zbr369 { musterLage with schuldnerEigentuemer := false, eigentumZurueckzuuebertragen := true } .nein false true = .ja ∧
    zbr369 { musterLage with aufGrundUnternehmensbezogenerGeschaefte := false } .nein false true = .nein ∧
    zbr369 { musterLage with ausUnternehmensbezogenenGeschaeften := false } .nein false true = .nein := by decide

theorem zbr_ohne_unternehmer_nein :
    zbr369 { musterLage with glaeubigerUnternehmer := false } .nein false true = .nein ∧ zbr369 { musterLage with schuldnerUnternehmer := false } .nein false true = .nein ∧
    zbr369 { musterLage with glaeubigerUnternehmer := false, mitWillenInnegehabt := .offen } .nein false true = .nein := by decide

/-- § 369 Abs 2: Gegenüber einem dinglich berechtigten Dritten besteht das Recht nicht, welche Voraussetzungen auch gegeben oder offen sind. -/
theorem zbr_dritter_nein :
    zurueckbehaltungsrecht musterLage .nein false true .dinglichBerechtigterDritter = .nein ∧
    zurueckbehaltungsrecht { musterLage with mitWillenInnegehabt := .offen } .nein false true .dinglichBerechtigterDritter = .nein ∧
    zurueckbehaltungsrecht musterLage .nein false true .schuldner = .ja := by decide

/-- Anweisung (§ 369 Abs 3, § 370 Abs 2): Eine widerstreitende Anweisung schließt das Recht aus; wurden die Tatsachen des § 370 Abs 1 erst nach der Übergabe bekannt, nicht. -/
theorem zbr_anweisung_beispiele :
    zbr369 { musterLage with anweisungWiderstreitet := .ja } .nein false true = .nein ∧
    zbr369 { musterLage with anweisungWiderstreitet := .offen } .nein false true = .offen ∧
    zbr369 { musterLage with anweisungWiderstreitet := .ja } .ja true true = .ja ∧
    zbr369 { musterLage with anweisungWiderstreitet := .ja } .ja false true = .nein ∧
    zbr369 { musterLage with anweisungWiderstreitet := .ja } .nein true true = .nein ∧
    zbr369 { musterLage with anweisungWiderstreitet := .ja } .offen true true = .offen ∧
    zbr369 { musterLage with anweisungWiderstreitet := .nein } .offen true true = .ja ∧
    zbr369 { musterLage with anweisungWiderstreitet := .ja } .offen false true = .nein ∧
    anweisungHindernis .ja .ja true = .nein ∧ anweisungHindernis .ja .ja false = .ja ∧ anweisungHindernis .ja .nein true = .ja ∧
    anweisungHindernis .ja .offen true = .offen ∧ anweisungHindernis .nein .offen true = .nein ∧ anweisungHindernis .offen .ja true = .nein ∧
    anweisungHindernis .offen .offen true = .offen ∧ anweisungHindernis .ja .offen false = .ja := by decide

/-- RS0011480: Die Konnexität der Forderung zum Gegenstand ist für das Zurückbehaltungsrecht nicht nötig. -/
theorem zurueckbehaltungsrecht_konnexitaet_egal (l : Lage) (a : Wertung) (t : Bool) (g : Gegner) :
    zurueckbehaltungsrecht l a t true g = zurueckbehaltungsrecht l a t false g := by
  cases g <;> rfl

theorem aussergewoehnlich_beispiele :
    aussergewoehnlich370 .ja false false = .ja ∧ aussergewoehnlich370 .nein true false = .ja ∧ aussergewoehnlich370 .nein false true = .ja ∧
    aussergewoehnlich370 .nein false false = .nein ∧ aussergewoehnlich370 .offen false false = .offen ∧ aussergewoehnlich370 .offen true false = .ja := by decide

theorem gehoert_beispiele :
    gehoertDemSchuldnerNach369 true false = true ∧ gehoertDemSchuldnerNach369 false true = true ∧ gehoertDemSchuldnerNach369 false false = false ∧
    innehabungNach369 true false = true ∧ innehabungNach369 false true = true ∧ innehabungNach369 false false = false := by decide

/-- Die Art der Sicherheit, mit der der Schuldner das Zurückbehaltungsrecht abwenden will (§ 369 Abs 4). -/
inductive Sicherheitsart where
  /-- Sicherheitsleistung durch Bürgen. -/
  | buerge
  /-- andere Sicherheit. -/
  | andere
  deriving DecidableEq, Repr

/-- § 369 Abs 4: Der Schuldner kann die Ausübung des Zurückbehaltungsrechts durch Sicherheitsleistung abwenden (Satz 1); die Sicherheitsleistung durch Bürgen ist ausgeschlossen (Satz 2).
    Ob eine andere Sicherheit ausreicht, ist eine Wertung.
    @key 10001702/p369/abs4/satz1, 10001702/p369/abs4/satz2 -/
def abwendbarDurchSicherheit (art : Sicherheitsart) (ausreichend : Wertung) : Wertung :=
  match art with
  | .buerge => .nein
  | .andere => ausreichend

theorem abwendung_beispiele :
    abwendbarDurchSicherheit .buerge .ja = .nein ∧ abwendbarDurchSicherheit .andere .ja = .ja ∧ abwendbarDurchSicherheit .andere .nein = .nein ∧
    abwendbarDurchSicherheit .andere .offen = .offen := by decide

/-- Eine Forderung nach der Rückgabe der Sache. -/
structure Rueckgabe where
  /-- Die Forderung ist ein Aufwand auf die Sache. -/
  aufwand : Bool
  /-- Der Aufwand wurde vor der Herausgabe nicht bezahlt. -/
  vorBezahlungHerausgegeben : Bool
  /-- Die Sache gelangte wieder nach § 369 in die Innehabung des Gläubigers. -/
  wiederInnegehabt : Bool
  /-- Die Forderung war schon einmal durch dieselbe Sache gesichert, die der Gläubiger ohne Vorbehalt zurückgestellt hatte. -/
  fruehererSicherung : Bool

/-- RS0015228 und RS0125668: Wer eine Sache, auf die er einen Aufwand gemacht hat, vor dessen Bezahlung herausgibt, kann wegen dieses Aufwands nicht mehr zurückbehalten (`nein`);
    ein Zurückbehaltungsrecht kann auch für eine Forderung ausgeübt werden, die schon einmal durch dieselbe, ohne Vorbehalt zurückgestellte Sache gesichert war (`ja`). Treffen beide Rechtssätze auf denselben Fall zu, bleibt es `offen`;
    für andere Fälle sagen sie nichts (`offen`).
    @key 10001702/p369/abs1/satz1 -/
def rueckgabeWirkung (r : Rueckgabe) : Wertung :=
  let nachAufwand := r.aufwand && r.vorBezahlungHerausgegeben
  let nachSicherung := r.wiederInnegehabt && r.fruehererSicherung
  if nachAufwand && !nachSicherung then .nein
  else if nachSicherung && !nachAufwand then .ja
  else .offen

theorem rueckgabe_beispiele :
    rueckgabeWirkung { aufwand := true, vorBezahlungHerausgegeben := true, wiederInnegehabt := true, fruehererSicherung := false } = .nein ∧
    rueckgabeWirkung { aufwand := false, vorBezahlungHerausgegeben := false, wiederInnegehabt := true, fruehererSicherung := true } = .ja ∧
    rueckgabeWirkung { aufwand := true, vorBezahlungHerausgegeben := false, wiederInnegehabt := true, fruehererSicherung := false } = .offen ∧
    rueckgabeWirkung { aufwand := false, vorBezahlungHerausgegeben := false, wiederInnegehabt := false, fruehererSicherung := true } = .offen := by decide

/-- Der Überschneidungsfall: Eine Aufwandsforderung, vor der Bezahlung herausgegeben, die früher durch dieselbe Sache gesichert war und wieder innegehabt wird; beide Rechtssätze greifen, das Modell lässt es `offen`. -/
theorem rueckgabe_ueberschneidung_offen :
    rueckgabeWirkung { aufwand := true, vorBezahlungHerausgegeben := true, wiederInnegehabt := true, fruehererSicherung := true } = .offen := by decide

/-- § 371 Abs 2 Satz 2: An die Stelle der Frist von einem Monat des § 466b Abs 1 ABGB tritt eine Frist von einer Woche. Der Verkauf ist erst eine Woche nach der Androhung zulässig: frühestens am siebenten Tag danach.
    Diese Rechnung steht hier allein: Im ABGB-Modul `ABGB.PfandVerwertungAussergerichtlich` hat `verkaufZulaessig` die Monatsfrist fest (`monateSeitAndrohung`, Grenze 1) und kennt keine Wochenfrist;
    für den Verkauf nach § 371 UGB (und nach § 368) gilt daher diese Funktion und nicht `verkaufZulaessig`. Beide Rechnungen sind getrennt (die Monatsfrist rechnet mit Monaten, diese mit Datum), ein gemeinsamer Frist-Parameter fehlt.
    @key 10001702/p371/abs2/satz2 -/
def verkaufNachWochenfrist (androhung verkauf : Datum) : Bool := Datum.le (androhung.plusTage 7) verkauf

theorem wochenfrist_grenzen :
    verkaufNachWochenfrist ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = true ∧ verkaufNachWochenfrist ⟨2027, 3, 1⟩ ⟨2027, 3, 7⟩ = false ∧
    verkaufNachWochenfrist ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = true ∧ verkaufNachWochenfrist ⟨2027, 2, 25⟩ ⟨2027, 3, 4⟩ = true ∧
    verkaufNachWochenfrist ⟨2027, 2, 25⟩ ⟨2027, 3, 3⟩ = false ∧ verkaufNachWochenfrist ⟨2028, 2, 25⟩ ⟨2028, 3, 3⟩ = true := by decide +kernel

/-- Wem der zurückbehaltene Gegenstand gehört (§ 371 Abs 3 Satz 1). -/
inductive Eigentuemer where
  /-- dem Gläubiger selbst. -/
  | glaeubiger
  /-- dem Schuldner. -/
  | schuldner
  /-- einem Dritten. -/
  | dritter
  deriving DecidableEq, Repr

/-- Gegen wen ein vollstreckbarer Titel auf Befriedigung lautet. -/
inductive Titelgegner where
  /-- gegen den Schuldner (auch dann, wenn er der Eigentümer ist). -/
  | schuldner
  /-- gegen den Dritten, dem der Gegenstand gehört. -/
  | eigentuemerDritter
  /-- gegen eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 371 Abs 3 Satz 1: Der Titel richtet sich gegen den Eigentümer oder, wenn der Gegenstand dem Gläubiger selbst gehört, gegen den Schuldner. Ist der Schuldner Eigentümer, ist ein Titel gegen den Schuldner ein Titel
    gegen den Eigentümer. Die Rollen sind getrennt geführt: wem der Gegenstand gehört (`Eigentuemer`), gegen wen der Titel lautet (`Titelgegner`).
    @key 10001702/p371/abs3/satz1 -/
def titelGenuegt (eigentuemer : Eigentuemer) (gegen : Titelgegner) : Bool :=
  match eigentuemer, gegen with
  | .glaeubiger, .schuldner => true
  | .schuldner, .schuldner => true
  | .dritter, .eigentuemerDritter => true
  | _, _ => false

theorem titel_beispiele :
    titelGenuegt .schuldner .schuldner = true ∧ titelGenuegt .dritter .eigentuemerDritter = true ∧ titelGenuegt .glaeubiger .schuldner = true ∧
    titelGenuegt .dritter .schuldner = false ∧ titelGenuegt .schuldner .eigentuemerDritter = false ∧ titelGenuegt .glaeubiger .eigentuemerDritter = false ∧
    titelGenuegt .schuldner .andere = false ∧ titelGenuegt .dritter .andere = false ∧ titelGenuegt .glaeubiger .andere = false := by decide

/-- § 371 Abs 1 Satz 1, Abs 2 Satz 2 und Abs 3: Der Verkauf aus dem zurückbehaltenen Gegenstand ist rechtmäßig, wenn das Zurückbehaltungsrecht besteht und die Befriedigung im Wege der Zwangsvollstreckung stattfindet
    oder ein vollstreckbarer Titel gegen den richtigen Gegner (`titelGenuegt`) erlangt wurde und die Wochenfrist seit der Androhung verstrichen ist (`verkaufNachWochenfrist`); ohne Titel ist der Verkauf nicht rechtmäßig (Abs 3 Satz 2).
    Wurde der Verkauf nicht angedroht (`androhung = none`), sagt dieses Modell nichts (`offen`): nach § 466b Abs 1 ABGB kommt es dann darauf an, ob die Androhung untunlich war (nicht modelliert, Modul `ABGB.PfandVerwertungAussergerichtlich`).
    Im Wege der Zwangsvollstreckung gilt die Wochenfrist nicht (sie ersetzt nur die Frist des außergerichtlichen Pfandverkaufs).
    @key 10001702/p371/abs1/satz1, 10001702/p371/abs3/satz1, 10001702/p371/abs3/satz2 -/
def verkaufRechtmaessig (zurueckbehaltungsrechtBesteht : Wertung) (imWegeZwangsvollstreckung : Bool) (eigentuemer : Eigentuemer) (titelGegen : Option Titelgegner)
    (androhung : Option Datum) (verkauf : Datum) : Wertung :=
  if imWegeZwangsvollstreckung then zurueckbehaltungsrechtBesteht
  else
    let titel := Wertung.ofBool (match titelGegen with | some g => titelGenuegt eigentuemer g | none => false)
    let frist := match androhung with | some a => Wertung.ofBool (verkaufNachWochenfrist a verkauf) | none => Wertung.offen
    Wertung.und zurueckbehaltungsrechtBesteht (Wertung.und titel frist)

theorem verkauf_beispiele :
    verkaufRechtmaessig .ja true .schuldner none none ⟨2027, 3, 1⟩ = .ja ∧
    verkaufRechtmaessig .ja false .schuldner (some .schuldner) (some ⟨2027, 3, 1⟩) ⟨2027, 3, 8⟩ = .ja ∧
    verkaufRechtmaessig .ja false .glaeubiger (some .schuldner) (some ⟨2027, 3, 1⟩) ⟨2027, 3, 8⟩ = .ja ∧
    verkaufRechtmaessig .ja false .dritter (some .eigentuemerDritter) (some ⟨2027, 3, 1⟩) ⟨2027, 3, 8⟩ = .ja ∧
    verkaufRechtmaessig .ja false .dritter (some .schuldner) (some ⟨2027, 3, 1⟩) ⟨2027, 3, 8⟩ = .nein ∧
    verkaufRechtmaessig .ja false .schuldner none (some ⟨2027, 3, 1⟩) ⟨2027, 3, 8⟩ = .nein ∧
    verkaufRechtmaessig .ja false .schuldner (some .schuldner) (some ⟨2027, 3, 1⟩) ⟨2027, 3, 7⟩ = .nein ∧
    verkaufRechtmaessig .ja false .schuldner (some .schuldner) none ⟨2027, 3, 8⟩ = .offen ∧
    verkaufRechtmaessig .ja false .schuldner none none ⟨2027, 3, 8⟩ = .nein ∧
    verkaufRechtmaessig .nein true .schuldner none none ⟨2027, 3, 1⟩ = .nein ∧
    verkaufRechtmaessig .nein false .schuldner (some .schuldner) (some ⟨2027, 3, 1⟩) ⟨2027, 3, 8⟩ = .nein ∧
    verkaufRechtmaessig .offen true .schuldner none none ⟨2027, 3, 1⟩ = .offen ∧
    verkaufRechtmaessig .offen false .schuldner (some .schuldner) (some ⟨2027, 3, 1⟩) ⟨2027, 3, 8⟩ = .offen ∧
    verkaufRechtmaessig .offen false .schuldner none (some ⟨2027, 3, 1⟩) ⟨2027, 3, 8⟩ = .nein := by decide +kernel

/-- § 371 Abs 1 Satz 2: Der Gläubiger hat gegenüber einem an dem Gegenstand nach der Entstehung des Zurückbehaltungsrechts durch Pfändung entstandenen Pfandrecht den Vorrang.
    Entstand das Pfandrecht früher oder am selben Tag, sagt der Satz nichts (`none`).
    @key 10001702/p371/abs1/satz2 -/
def vorrangDesGlaeubigers (zurueckbehaltungsrechtEntstanden pfandrechtEntstanden : Datum) : Option Bool :=
  if Datum.lt zurueckbehaltungsrechtEntstanden pfandrechtEntstanden then some true else none

theorem vorrang_beispiele :
    vorrangDesGlaeubigers ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some true ∧ vorrangDesGlaeubigers ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = none ∧
    vorrangDesGlaeubigers ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = none := by decide

/-- § 372: Der Schuldner gilt für die Befriedigung aus dem zurückbehaltenen Gegenstand zugunsten des Gläubigers weiter als Eigentümer, wenn er beim Erwerb der Innehabung durch den Gläubiger Eigentümer war
    und der Gläubiger nicht weiß, dass er es nicht mehr ist. Ohne Fiktion sagt der Satz über das Eigentum nichts.
    @key 10001702/p372/t1 -/
def eigentumsfiktionGreift (eigentuemerBeiErwerbDerInnehabung glaeubigerWeissNichtMehrEigentuemer : Bool) : Bool :=
  eigentuemerBeiErwerbDerInnehabung && !glaeubigerWeissNichtMehrEigentuemer

theorem fiktion_beispiele :
    eigentumsfiktionGreift true false = true ∧ eigentumsfiktionGreift true true = false ∧ eigentumsfiktionGreift false false = false ∧
    eigentumsfiktionGreift false true = false := by decide

/-- § 370 Abs 2 über `zurueckbehaltungsrecht`: Widerstreitet eine Anweisung, bleibt das Recht dem Schuldner gegenüber ausgeschlossen; erfuhr der Gläubiger die Tatsachen des § 370 Abs 1 erst nach der Übergabe, ist das Hindernis weggefallen. -/
theorem zbr_anweisung_gegner :
    zurueckbehaltungsrecht { musterLage with anweisungWiderstreitet := .ja } .ja true false .schuldner = .ja ∧
    zurueckbehaltungsrecht { musterLage with anweisungWiderstreitet := .ja } .ja false false .schuldner = .nein ∧
    zurueckbehaltungsrecht { musterLage with anweisungWiderstreitet := .ja } .offen true false .schuldner = .offen := by decide

end AustrianLawLean.UGB.Zurueckbehaltungsrecht
