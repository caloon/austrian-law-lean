import AustrianLawLean.Gruppen.MarktStadtDaten

/-!
# Gruppe ‚Markt- und Stadterhebungen‘: Sätze über die 66 Rechtsakte

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Sätze prüfen die Prüffunktionen aus `AustrianLawLean/Gruppen/MarktStadt.lean` (Form, Bezeichnung, Eingang, Inkrafttreten, Kundmachung, Doppelverleihungen, Stadt nach Markt)
gegen die 66 Rechtsakte in `MarktStadtDaten.lean` (Burgenland 54, Salzburg 10, Tirol 1, Vorarlberg 1). Die Belege (Gemeindeordnungen und Verlautbarungsgesetze mit Dokumentnummern des RIS) stehen im Kopf von `MarktStadt.lean`.

Die Sätze der Daten stehen unter `-- Befunde`; die Gegenproben (`muster`, ein erfundener Rechtsakt, nicht aus dem RIS) zeigen, dass jede Prüfung `ja`, `nein` und `offen` auch wirklich liefert. Welche Sätze Rechtssätze, Hinweise oder Konsistenz sind, steht bei jedem Satz
und im Kopf von `MarktStadt.lean`.

## Befunde

* **Wo die Norm im RIS steht, folgen alle Rechtsakte ihr** (Form, Bezeichnung): zehn Rechtsakte (Burgenland ab 2004, Salzburg 2023, Tirol 2024) sind nach einer Fassung der Gemeindeordnung ergangen, die das RIS führt; bei allen zehn passen Form und Bezeichnung. Die übrigen 56 sind nach älteren Fassungen
  ergangen (Burgenländische Gemeindeordnung 1965, Salzburger Gemeindeordnung 1976 und 1994, Gemeindeordnungen von Tirol vor 2022) oder haben keinen Tag der Erlassung im Titel (Vorarlberg 2019): dort sind die Rechtssätze `offen`, kein `nein`.
* **Inkrafttreten:** Nur zwei Rechtsakte (Kemeten 2025, Reutte 2024) haben ihr Inkrafttreten nach der Regel des Verlautbarungsgesetzes (Folgetag der Kundmachung) und zugleich eine Kundmachung, die nach dem Beginn der im RIS geführten Fassung liegt: beide stimmen. Bei
  den anderen Rechtsakten ohne eigenen Tag (Burgenland 2002 bis 2012) liegt die Kundmachung vor dem 18. 12. 2013 (`offen`).
* **Auffällig (Hinweise):** Oberndorf bei Salzburg (LGBl. Nr. 44/2001) wirkt ‚vom 30. April 2001‘, ausgegeben wurde das Landesgesetzblatt am 22. 5. 2001; sechs Burgenländische Rechtsakte treten vor dem Tag ihrer Erlassung in Kraft (die beiden Weiterverleihungen 1973 rückwirkend,
  Wolfau, Neuhaus am Klausenbach, Mariasdorf, Frauenkirchen: nach dem Titel im RIS); die Fundstelle der Gemeindeordnung im Eingang ist bei Neufeld an der Leitha und Purbach ‚37/2965‘ (Schreibfehler); acht Rechtsakte betreffen eine Gemeinde, die dieselbe Stufe auch durch einen anderen Rechtsakt
  erhielt (Kohfidisch 1982 und 1993, die 1973 weiterverliehenen Marktgemeinden, die später nochmals verliehen wurden).
* **Stadt nach Markt:** Von 15 Rechtsakten, die eine Marktgemeinde zur Stadt machen, haben drei ihre Markterhebung im Bestand (Güssing, Jennersdorf, Stadtschlaining, jeweils über die Weiterverleihung 1973); bei zwölf liegt die Markterhebung vor dem ältesten Rechtsakt der Gruppe.

## Nicht modelliert

* Welche Gemeinde dem Namen nach dieselbe ist, wenn der Name verschieden geschrieben wird (‚Sankt Michael im Burgenland‘, ‚St. Michael im Burgenland‘): Der Name gilt wörtlich; Schreibweisen, die das RIS in Titel und Wortlaut verschieden führt, sind der Hinweis `gemeindeImTitel`.
* Die Prüfung der Voraussetzungen für die Verleihung (Bedeutung der Gemeinde, Antrag des Gemeinderats): siehe `MarktStadt.lean`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: 66 Markt- und Stadterhebungen der Länder, Form, Bezeichnung, Inkrafttreten, Doppelverleihungen und Stadt nach Markt als Sätze über die ganze Liste | `bestand_eindeutig`, `form_passt_daten`, `inkraft_regel_daten`, `einzige_verleihung_daten`, `stadt_nach_markt_daten`

namespace AustrianLawLean.Gruppen.MarktStadt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gesetzesnummern der Rechtsakte, bei denen die Prüfung `p` das Ergebnis `w` hat (in der Reihenfolge der Daten). -/
def nummern (l : List Rechtsakt) (p : Rechtsakt → Wertung) (w : Wertung) : List String :=
  (l.filter fun a => p a == w).map (·.gesetzesnummer)

/-- Keine Zeichenkette kommt in der Liste zweimal vor. -/
def ohneDoppelte (l : List String) : Bool := l.eraseDups.length == l.length

/-- Einen Rechtsakt mit `f` verändern, wo die Gesetzesnummer `n` stimmt. -/
def aendere (n : String) (f : Rechtsakt → Rechtsakt) (l : List Rechtsakt) : List Rechtsakt :=
  l.map fun a => if a.gesetzesnummer == n then f a else a

/-- Die Verleihung des Musters: die Gemeinde ‚Musterdorf‘, Markt, ‚Marktgemeinde‘. -/
def musterVerleihung : Verleihung := ⟨"Musterdorf", .markt, "Marktgemeinde", none, false, none⟩

/-- Ein erfundener Rechtsakt für Gegenproben (nicht aus dem RIS): eine Verordnung der Landesregierung des Burgenlands vom 10. 1. 2020, kundgemacht am 20. 1. 2020, in Kraft am 21. 1. 2020 (Folgetag, ohne eigenen Tag im Wortlaut), die der Gemeinde
Musterdorf die Bezeichnung ‚Marktgemeinde‘ verleiht, auf Grund des § 3 Abs 1 der Gemeindeordnung 2003 (LGBl. Nr. 55/2003). -/
def muster : Rechtsakt :=
  { titel := "Muster", land := .burgenland, art := .verordnung, lgbl := some ⟨1, some 2020⟩, gesetzesnummer := "1", nor := "N0", bestimmungen := ["N1", "N2"],
    erlassen := some ⟨2020, 1, 10⟩, kundmachung := some ⟨2020, 1, 20⟩, inkraft := some ⟨2020, 1, 21⟩, inkraftText := some .keine,
    titelStufe := some .markt, titelGemeinde := some "Musterdorf",
    grundlage := some ⟨.bgld2003, 3, some 1, some ⟨55, some 2003⟩⟩, verleihungen := [musterVerleihung] }

/-- Eine Verleihung der Stufe Stadt mit der Bezeichnung `b`. -/
def stadtVerleihung (b : String) : Verleihung := { musterVerleihung with stufe := .stadt, bezeichnung := b }

/-- Das Muster mit einer anderen Gesetzesnummer (für Listen). -/
def mitNummer (n : String) (a : Rechtsakt) : Rechtsakt := { a with gesetzesnummer := n }

/-- Die Rechtsakte der Daten mit dieser Gesetzesnummer (`muster`, wo es keinen gibt). -/
def ra (n : String) : Rechtsakt := (daten.find? (·.gesetzesnummer == n)).getD muster

/-! ## Der Bestand -/

/-- **Konsistenz (Bestand):** Gesetzesnummer, Dokumentnummer des Kopfs und der Bestimmungen und die Fundstelle (Land und LGBl.) kommen nicht doppelt vor; jeder Rechtsakt verleiht mindestens eine Gemeinde (der Parser hat jede Verleihung gelesen). -/
theorem bestand_eindeutig :
    ohneDoppelte (daten.map (·.gesetzesnummer)) = true ∧ ohneDoppelte (daten.flatMap fun a => a.nor :: a.bestimmungen) = true ∧
    (daten.map fun a => (a.land, a.lgbl)).eraseDups.length = daten.length ∧ daten.all (fun a => !a.verleihungen.isEmpty) = true ∧
    daten.length = 66 := by decide +kernel

/-! ## Rechtssätze: Form, Bezeichnung, Inkrafttreten -/

/-- **Rechtssatz (Form):** Zehn Rechtsakte sind nach der Fassung der Gemeindeordnung ergangen, die das RIS führt, und haben alle die Form, die diese für die Stufe verlangt: acht Verordnungen im Burgenland (2004 bis 2025), die Verordnung Mariapfarr (Salzburg 2023, Markt)
und das Gesetz Reutte (Tirol 2024, Stadt). Keiner verletzt es; 56 sind `offen` (ältere Fassungen oder kein Tag der Erlassung). -/
theorem form_passt_daten :
    zaehle daten formPasst ja = 10 ∧ zaehle daten formPasst nein = 0 ∧ zaehle daten formPasst offen = 56 ∧
    nummern daten formPasst ja = ["20000270", "20000273", "20000487", "20000614", "20000638", "20000735", "20000909", "20001521", "20001435", "20000982"] := by decide +kernel

/-- **Rechtssatz (Bezeichnung):** Bei denselben zehn Rechtsakten stimmt die verliehene Bezeichnung (Burgenland und Tirol: Marktgemeinde und Stadtgemeinde; Salzburg: Markt). Keiner verletzt es. -/
theorem bezeichnung_passt_daten :
    zaehle daten bezeichnungPasst ja = 10 ∧ zaehle daten bezeichnungPasst nein = 0 ∧ zaehle daten bezeichnungPasst offen = 56 ∧
    nummern daten bezeichnungPasst ja = nummern daten formPasst ja := by decide +kernel

/-- **Rechtssatz (Inkrafttreten ohne eigenen Tag):** Zwei Rechtsakte haben ihr Inkrafttreten nach der Regel des Verlautbarungsgesetzes und eine Kundmachung nach dem Beginn der Fassung, die das RIS führt: Kemeten (Burgenland 2025, ‚mit dem der Kundmachung folgenden Tag‘)
und Reutte (Tirol 2024, ‚mit dem Ablauf des Tages der Kundmachung‘): beide treten am Folgetag der Kundmachung in Kraft. Keiner verletzt es; 64 sind `offen`. -/
theorem inkraft_regel_daten :
    zaehle daten inkraftRegel ja = 2 ∧ zaehle daten inkraftRegel nein = 0 ∧ zaehle daten inkraftRegel offen = 64 ∧
    nummern daten inkraftRegel ja = ["20001521", "20000982"] := by decide +kernel

/-- Die acht Burgenländischen Verordnungen von 2002 bis 2012 ohne eigenen Tag haben alle eine Kundmachung, die vor dem 18. 12. 2013 liegt (Beginn der im RIS geführten Fassung von Art 35 Abs 2 L-VG): Dort ist die Regel `offen`, nicht geprüft. -/
theorem inkraft_regel_luecke :
    nummern daten (fun a => if a.inkraftText == some .keine && a.kundmachung.isSome then ja else nein) ja =
      ["20000158", "20000207", "20000270", "20000273", "20000614", "20000638", "20000735", "20000909"] ∧
    (daten.filter fun a => a.inkraftText == some .keine && a.kundmachung.isSome).all (fun a => !a.nachVerlautbarung) = true := by decide +kernel

/-! ## Hinweise: Eingang -/

/-- **Hinweis (Absatz im Eingang):** Neun Eingänge nennen für die Stufe den Paragraphen und Absatz der Gemeindeordnung, die im RIS steht (Burgenland ab 2004: § 3 Abs 1; Salzburg 2023: § 2 Abs 2; Vorarlberg 2019: § 13 Abs 2); keiner nennt einen anderen; 57 sind `offen` (Gemeindeordnung nicht im RIS oder kein Eingang). -/
theorem absatz_passt_daten :
    zaehle daten grundlageAbsatzPasst ja = 9 ∧ zaehle daten grundlageAbsatzPasst nein = 0 ∧ zaehle daten grundlageAbsatzPasst offen = 57 ∧
    nummern daten grundlageAbsatzPasst ja = ["20000270", "20000273", "20000614", "20000638", "20000735", "20000909", "20001521", "20001435", "20001513"] := by decide +kernel

/-- **Hinweis (Fundstelle der Gemeindeordnung):** Zwei Eingänge nennen ‚LGBl. Nr. 37/2965‘ statt ‚37/1965‘ (Neufeld an der Leitha und Purbach am Neusiedler See, beide Burgenland 1997): ein Schreibfehler im Wortlaut. 46 stimmen mit der häufigsten Fundstelle überein;
18 nennen keine Fundstelle mit Jahr (die Gemeindeordnung 2003 steht in den Eingängen von 2004 bis 2012 ohne Jahr) oder keinen Eingang. -/
theorem fundstelle_schreibfehler :
    zaehle daten (ordnungFundstelle daten) ja = 46 ∧ zaehle daten (ordnungFundstelle daten) nein = 2 ∧ zaehle daten (ordnungFundstelle daten) offen = 18 ∧
    nummern daten (ordnungFundstelle daten) nein = ["20000305", "20000306"] ∧
    (ra "20000305").grundlage = some ⟨.bgld1965, 3, some 2, some ⟨37, some 2965⟩⟩ := by decide +kernel

/-! ## Hinweise und Konsistenz: Kundmachung und Inkrafttreten -/

/-- **Konsistenz (Inkrafttreten wie im Wortlaut):** Wo der Wortlaut einen Tag nennt (53 Rechtsakte), ist das Inkrafttreten im RIS dieser Tag; bei den 13 ohne Tag im Wortlaut (11 ohne Satz, 2 mit Folgetag, außerdem Mogersdorf 1964) ist der Satz `offen`. -/
theorem inkraft_wie_wortlaut_daten :
    zaehle daten inkraftWieWortlaut ja = 53 ∧ zaehle daten inkraftWieWortlaut nein = 0 ∧ zaehle daten inkraftWieWortlaut offen = 13 := by decide +kernel

/-- **Konsistenz (Erlassung vor Kundmachung):** Bei den 15 Rechtsakten, bei denen Tag der Erlassung und Tag der Kundmachung bekannt sind, liegt die Erlassung nicht nach der Kundmachung; Vorarlberg 2019 hat keinen Tag der Erlassung im Titel, die übrigen haben keine Kundmachung im RIS (`offen`). -/
theorem erlassen_vor_kundmachung_daten :
    zaehle daten erlassenVorKundmachung ja = 15 ∧ zaehle daten erlassenVorKundmachung nein = 0 ∧ zaehle daten erlassenVorKundmachung offen = 51 := by decide +kernel

/-- **Hinweis (Inkrafttreten nach der Kundmachung):** 15 der 16 Rechtsakte mit bekanntem Tag der Kundmachung treten nach diesem in Kraft; Oberndorf bei Salzburg (Gesetz LGBl. Nr. 44/2001, kundgemacht am 22. 5. 2001) wirkt ‚vom 30. April 2001‘, also vor der Kundmachung
(auffällig; ob ein Gesetz rückwirkend wirken darf, ist nicht Gegenstand). 50 Rechtsakte haben keinen Tag der Kundmachung im RIS (`offen`). -/
theorem inkraft_nach_kundmachung_daten :
    zaehle daten inkraftNachKundmachung ja = 15 ∧ zaehle daten inkraftNachKundmachung nein = 1 ∧ zaehle daten inkraftNachKundmachung offen = 50 ∧
    nummern daten inkraftNachKundmachung nein = ["20000120"] ∧ (ra "20000120").kundmachung = some ⟨2001, 5, 22⟩ ∧ (ra "20000120").inkraft = some ⟨2001, 4, 30⟩ := by decide +kernel

/-- **Hinweis (Inkrafttreten nach der Erlassung):** Sechs Burgenländische Verordnungen treten vor dem Tag in Kraft, den der Titel als Erlassung nennt: die beiden Weiterverleihungen vom 24. 1. 1973 (‚rückwirkend mit 1.1.1971‘), Frauenkirchen (Erlassung am 23. 12. 1982 laut Titel,
Inkrafttreten 1. 2. 1982; vermutlich Schreibfehler im Titel, am LGBl. Nr. 5/1982 zu prüfen), Mariasdorf, Neuhaus am Klausenbach und Wolfau. Bei 59 liegt das Inkrafttreten nach der Erlassung, bei einem (Vorarlberg 2019) fehlt der Tag der Erlassung. -/
theorem inkraft_nach_erlass_daten :
    zaehle daten inkraftNachErlass ja = 59 ∧ zaehle daten inkraftNachErlass nein = 6 ∧ zaehle daten inkraftNachErlass offen = 1 ∧
    nummern daten inkraftNachErlass nein = ["20000420", "20000421", "20000425", "20000416", "20000399", "20000400"] := by decide +kernel

/-! ## Titel und Wortlaut -/

/-- **Konsistenz (Stufe im Titel):** Bei allen 66 Rechtsakten ist die Stufe im Titel die Stufe im Wortlaut. -/
theorem stufe_wie_titel_daten :
    zaehle daten stufeWieTitel ja = 66 ∧ zaehle daten stufeWieTitel nein = 0 ∧ zaehle daten stufeWieTitel offen = 0 := by decide +kernel

/-- **Hinweis (Gemeinde im Titel):** Bei 61 Rechtsakten ist die Gemeinde im Titel die im Wortlaut; bei drei ist sie es nicht: Heiligenkreuz im Lafnitztal (‚Heiligekreuz‘ im Wortlaut), Jennersdorf (‚Jennerdorf‘ im Titel), Sankt Michael im Burgenland (‚St. Michael‘ im Wortlaut).
Zwei (die Weiterverleihungen) nennen keine Gemeinde im Titel (`offen`). -/
theorem gemeinde_im_titel_daten :
    zaehle daten gemeindeImTitel ja = 61 ∧ zaehle daten gemeindeImTitel nein = 3 ∧ zaehle daten gemeindeImTitel offen = 2 ∧
    nummern daten gemeindeImTitel nein = ["20000410", "20000424", "20000412"] ∧ nummern daten gemeindeImTitel offen = ["20000420", "20000421"] := by decide +kernel

/-! ## Hinweise: der Bestand als Ganzes -/

/-- **Hinweis (eine Verleihung je Gemeinde und Stufe):** 58 Rechtsakte verleihen eine Stufe, die die Gemeinde sonst nicht erhielt; acht verleihen eine Stufe, die dieselbe Gemeinde auch durch einen anderen Rechtsakt der Gruppe erhielt: Kohfidisch (Markt 1982 und 1993), und die Gemeinden der
Weiterverleihung vom 24. 1. 1973, die später nochmals verliehen wurden (Mogersdorf 1964, Neuhaus am Klausenbach 1992, Großpetersdorf 2000, Eberau 1993, Kittsee 2009), der Rechtsakt vom 24. 1. 1973 selbst. Kein Verstoß; die Rechtsfolge einer doppelten Verleihung ist nicht Gegenstand. -/
theorem einzige_verleihung_daten :
    zaehle daten (einzigeVerleihung daten) ja = 58 ∧ zaehle daten (einzigeVerleihung daten) nein = 8 ∧ zaehle daten (einzigeVerleihung daten) offen = 0 ∧
    nummern daten (einzigeVerleihung daten) nein = ["20000408", "20000420", "20000387", "20000399", "20000403", "20000404", "20000036", "20000735"] := by decide +kernel

/-- **Hinweis (Stadt nach Markt):** Von 15 Rechtsakten, deren Wortlaut eine Marktgemeinde zur Stadt macht, haben drei ihre Markterhebung im Bestand (Güssing, Jennersdorf, Stadtschlaining; über die Weiterverleihung vom 24. 1. 1973 oder die Verordnung der Landesregierung); bei zwölf
liegt sie nicht im Bestand (vor 1964 oder durch Gesetz; die Salzburger Städte und Reutte, Neufeld an der Leitha, Purbach, Oberpullendorf, Frauenkirchen). 51 Rechtsakte machen keine Marktgemeinde zur Stadt (`offen`). -/
theorem stadt_nach_markt_daten :
    zaehle daten (stadtNachMarkt daten) ja = 3 ∧ zaehle daten (stadtNachMarkt daten) nein = 12 ∧ zaehle daten (stadtNachMarkt daten) offen = 51 ∧
    nummern daten (stadtNachMarkt daten) ja = ["20000422", "20000424", "20000426"] := by decide +kernel

/-! ## Gegenproben -/

/-- Gegenprobe (Form): Das Muster ist `ja`. In Salzburg 2020 verlangt die Stadt ein Landesgesetz: als Verordnung `nein`, als Gesetz `ja`; vor dem 1. 1. 2020 (Gemeindeordnung 2019 noch nicht in Kraft) `offen`; ohne Verleihung `offen`. -/
theorem form_gegenproben :
    formPasst muster = ja ∧
    formPasst { muster with land := .salzburg, verleihungen := [stadtVerleihung "Stadt"] } = nein ∧
    formPasst { muster with land := .salzburg, art := .gesetz, verleihungen := [stadtVerleihung "Stadt"] } = ja ∧
    formPasst { muster with land := .salzburg, erlassen := some ⟨2019, 12, 31⟩, verleihungen := [stadtVerleihung "Stadt"] } = offen ∧
    formPasst { muster with verleihungen := [] } = offen ∧ formPasst { muster with erlassen := none } = offen ∧
    formPasst { muster with erlassen := some ⟨2003, 8, 12⟩ } = offen ∧ formPasst { muster with erlassen := some ⟨2003, 8, 13⟩ } = ja ∧
    formPasst { muster with art := .gesetz } = nein ∧
    formPasst { muster with land := .salzburg, verleihungen := [musterVerleihung, stadtVerleihung "Stadt"] } = nein ∧
    formPasst { muster with land := .salzburg, verleihungen := [stadtVerleihung "Stadt", musterVerleihung] } = nein := by decide +kernel

/-- Gegenprobe (Bezeichnung): ‚Marktgemeinde‘ im Burgenland `ja`; ‚Markt‘ statt ‚Marktgemeinde‘ im Burgenland `nein`; in Salzburg heißt es ‚Markt‘ (`ja`) und ‚Marktgemeinde‘ wäre `nein`; vor der Fassung der Gemeindeordnung `offen`. -/
theorem bezeichnung_gegenproben :
    bezeichnungPasst muster = ja ∧
    bezeichnungPasst { muster with verleihungen := [{ musterVerleihung with bezeichnung := "Markt" }] } = nein ∧
    bezeichnungPasst { muster with land := .salzburg, verleihungen := [{ musterVerleihung with bezeichnung := "Markt" }] } = ja ∧
    bezeichnungPasst { muster with land := .salzburg } = nein ∧
    bezeichnungPasst { muster with land := .vorarlberg, verleihungen := [stadtVerleihung "Stadt"] } = ja ∧
    bezeichnungPasst { muster with land := .vorarlberg, verleihungen := [stadtVerleihung "Stadtgemeinde"] } = nein ∧
    bezeichnungPasst { muster with verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧ bezeichnungPasst { muster with verleihungen := [stadtVerleihung "Stadt"] } = nein ∧
    bezeichnungPasst { muster with verleihungen := [musterVerleihung, { musterVerleihung with bezeichnung := "Markt" }] } = nein ∧
    bezeichnungPasst { muster with verleihungen := [{ musterVerleihung with bezeichnung := "Markt" }, musterVerleihung] } = nein ∧
    bezeichnungPasst { muster with erlassen := some ⟨2003, 8, 12⟩ } = offen ∧ bezeichnungPasst { muster with verleihungen := [] } = offen := by decide +kernel

/-- Gegenprobe (Beginn der Fassungen): Form und Bezeichnung sind in jedem Land vom ersten Tag der Gemeindeordnung im RIS an anwendbar (am Tag davor `offen`); die Regel des Folgetags vom ersten Tag der Verlautbarungsnorm im RIS an
(die Kundmachung am Tag davor: `offen`). Burgenland 13. 8. 2003 und 18. 12. 2013, Salzburg 1. 1. 2020 und 1. 4. 2005, Tirol 1. 1. 2022 (beide), Vorarlberg 31. 12. 1965 und 1. 1. 2015. -/
theorem beginn_gegenproben :
    let f := fun (l : Land) (d : Datum) => { muster with land := l, erlassen := some d }
    let k := fun (l : Land) (d i : Datum) => { muster with land := l, kundmachung := some d, inkraft := some i }
    formPasst (f .burgenland ⟨2003, 8, 13⟩) = ja ∧ formPasst (f .burgenland ⟨2003, 8, 12⟩) = offen ∧
    formPasst (f .salzburg ⟨2020, 1, 1⟩) = ja ∧ formPasst (f .salzburg ⟨2019, 12, 31⟩) = offen ∧
    formPasst (f .tirol ⟨2022, 1, 1⟩) = ja ∧ formPasst (f .tirol ⟨2021, 12, 31⟩) = offen ∧
    formPasst (f .vorarlberg ⟨1965, 12, 31⟩) = ja ∧ formPasst (f .vorarlberg ⟨1965, 12, 30⟩) = offen ∧
    bezeichnungPasst (f .burgenland ⟨2003, 8, 13⟩) = ja ∧ bezeichnungPasst (f .burgenland ⟨2003, 8, 12⟩) = offen ∧
    bezeichnungPasst (f .tirol ⟨2022, 1, 1⟩) = ja ∧ bezeichnungPasst (f .tirol ⟨2021, 12, 31⟩) = offen ∧
    bezeichnungPasst (f .vorarlberg ⟨1965, 12, 31⟩) = ja ∧ bezeichnungPasst (f .vorarlberg ⟨1965, 12, 30⟩) = offen ∧
    bezeichnungPasst { f .salzburg ⟨2020, 1, 1⟩ with verleihungen := [{ musterVerleihung with bezeichnung := "Markt" }] } = ja ∧
    bezeichnungPasst { f .salzburg ⟨2019, 12, 31⟩ with verleihungen := [{ musterVerleihung with bezeichnung := "Markt" }] } = offen ∧
    inkraftRegel (k .burgenland ⟨2013, 12, 18⟩ ⟨2013, 12, 19⟩) = ja ∧ inkraftRegel (k .burgenland ⟨2013, 12, 17⟩ ⟨2013, 12, 18⟩) = offen ∧
    inkraftRegel (k .salzburg ⟨2005, 4, 1⟩ ⟨2005, 4, 2⟩) = ja ∧ inkraftRegel (k .salzburg ⟨2005, 3, 31⟩ ⟨2005, 4, 1⟩) = offen ∧
    inkraftRegel (k .tirol ⟨2022, 1, 1⟩ ⟨2022, 1, 2⟩) = ja ∧ inkraftRegel (k .tirol ⟨2021, 12, 31⟩ ⟨2022, 1, 1⟩) = offen ∧
    inkraftRegel (k .vorarlberg ⟨2015, 1, 1⟩ ⟨2015, 1, 2⟩) = ja ∧ inkraftRegel (k .vorarlberg ⟨2014, 12, 31⟩ ⟨2015, 1, 1⟩) = offen := by decide +kernel

/-- Gegenprobe (Absatz im Eingang): § 3 Abs 1 für den Markt `ja`; Abs 2 für den Markt `nein`; die Gemeindeordnung 1965 (nicht im RIS) `offen`; die Gemeindeordnung eines anderen Landes `offen`; ohne Eingang `offen`. -/
theorem absatz_gegenproben :
    grundlageAbsatzPasst muster = ja ∧
    grundlageAbsatzPasst { muster with grundlage := some ⟨.bgld2003, 3, some 2, none⟩ } = nein ∧
    grundlageAbsatzPasst { muster with grundlage := some ⟨.bgld2003, 3, none, none⟩ } = nein ∧
    grundlageAbsatzPasst { muster with grundlage := some ⟨.bgld1965, 3, some 2, none⟩ } = offen ∧
    grundlageAbsatzPasst { muster with grundlage := some ⟨.tgo2001, 10, some 2, none⟩ } = offen ∧
    grundlageAbsatzPasst { muster with grundlage := none } = offen ∧
    grundlageAbsatzPasst { muster with land := .vorarlberg, grundlage := some ⟨.vbg1985, 13, some 2, none⟩ } = ja ∧
    grundlageAbsatzPasst { muster with land := .vorarlberg, verleihungen := [stadtVerleihung "Stadt"], grundlage := some ⟨.vbg1985, 13, some 1, none⟩ } = ja := by
  decide +kernel

/-- Gegenprobe (Fundstelle der Gemeindeordnung): Drei Rechtsakte mit ‚55/2003‘ und einer mit ‚55/2903‘: der vierte `nein`, die anderen `ja`; ohne Jahr oder ohne Eingang `offen`. -/
theorem fundstelle_gegenproben :
    let abw := { mitNummer "4" muster with grundlage := some ⟨.bgld2003, 3, some 1, some ⟨55, some 2903⟩⟩ }
    let l := [muster, mitNummer "2" muster, mitNummer "3" muster, abw]
    ordnungFundstelle l muster = ja ∧ ordnungFundstelle l abw = nein ∧
    ordnungFundstelle l { muster with grundlage := some ⟨.bgld2003, 3, some 1, some ⟨55, none⟩⟩ } = offen ∧
    ordnungFundstelle l { muster with grundlage := none } = offen := by decide +kernel

/-- Gegenprobe (Inkrafttreten ohne eigenen Tag): Kundmachung 20. 1. 2020, Inkrafttreten 21. 1. `ja`; 22. 1. `nein`; mit eigenem Tag im Wortlaut `offen`; Kundmachung vor dem 18. 12. 2013 im Burgenland `offen` (am 18. 12. 2013 `ja`); ohne Kundmachung `offen`;
‚mit dem der Kundmachung folgenden Tag‘ wie ohne Satz. -/
theorem inkraft_regel_gegenproben :
    inkraftRegel muster = ja ∧ inkraftRegel { muster with inkraft := some ⟨2020, 1, 22⟩ } = nein ∧ inkraftRegel { muster with inkraft := some ⟨2020, 1, 20⟩ } = nein ∧
    inkraftRegel { muster with inkraftText := some (.am ⟨2020, 1, 21⟩) } = offen ∧ inkraftRegel { muster with inkraftText := none } = offen ∧
    inkraftRegel { muster with inkraftText := some .folgetag } = ja ∧ inkraftRegel { muster with inkraftText := some .folgetag, inkraft := some ⟨2020, 1, 25⟩ } = nein ∧
    inkraftRegel { muster with kundmachung := some ⟨2013, 12, 17⟩, inkraft := some ⟨2013, 12, 18⟩ } = offen ∧
    inkraftRegel { muster with kundmachung := some ⟨2013, 12, 18⟩, inkraft := some ⟨2013, 12, 19⟩ } = ja ∧
    inkraftRegel { muster with kundmachung := none } = offen ∧ inkraftRegel { muster with inkraft := none } = offen := by decide +kernel

/-- Gegenprobe (Inkrafttreten wie im Wortlaut): Der Tag im Wortlaut ist der Tag im RIS `ja`, ein anderer `nein` (auch rückwirkend); ohne Tag im Wortlaut `offen`. -/
theorem inkraft_wort_gegenproben :
    inkraftWieWortlaut { muster with inkraftText := some (.am ⟨2020, 1, 21⟩) } = ja ∧
    inkraftWieWortlaut { muster with inkraftText := some (.am ⟨2020, 1, 22⟩) } = nein ∧
    inkraftWieWortlaut { muster with inkraftText := some (.rueckwirkend ⟨2020, 1, 21⟩) } = ja ∧
    inkraftWieWortlaut { muster with inkraftText := some (.rueckwirkend ⟨2019, 1, 1⟩) } = nein ∧
    inkraftWieWortlaut muster = offen ∧ inkraftWieWortlaut { muster with inkraftText := some .folgetag } = offen ∧
    inkraftWieWortlaut { muster with inkraftText := some (.am ⟨2020, 1, 21⟩), inkraft := none } = offen := by decide +kernel

/-- Gegenprobe (Erlassung vor Kundmachung): Erlassung am 10. 1., Kundmachung am 20. 1. `ja`; am selben Tag `ja`; die Erlassung nach der Kundmachung `nein`; ohne einen der Tage `offen`. -/
theorem erlassen_gegenproben :
    erlassenVorKundmachung muster = ja ∧ erlassenVorKundmachung { muster with erlassen := some ⟨2020, 1, 20⟩ } = ja ∧
    erlassenVorKundmachung { muster with erlassen := some ⟨2020, 1, 21⟩ } = nein ∧
    erlassenVorKundmachung { muster with erlassen := none } = offen ∧ erlassenVorKundmachung { muster with kundmachung := none } = offen := by decide +kernel

/-- Gegenprobe (Inkrafttreten nach der Kundmachung): am Tag nach der Kundmachung `ja`; am Tag der Kundmachung und davor `nein`; ohne Kundmachung `offen`. -/
theorem nach_kundmachung_gegenproben :
    inkraftNachKundmachung muster = ja ∧ inkraftNachKundmachung { muster with inkraft := some ⟨2020, 1, 20⟩ } = nein ∧
    inkraftNachKundmachung { muster with inkraft := some ⟨2020, 1, 19⟩ } = nein ∧
    inkraftNachKundmachung { muster with kundmachung := none } = offen ∧ inkraftNachKundmachung { muster with inkraft := none } = offen := by decide +kernel

/-- Gegenprobe (Inkrafttreten nach der Erlassung): am Tag der Erlassung und später `ja`; davor `nein`; ohne Tag der Erlassung `offen`. -/
theorem nach_erlass_gegenproben :
    inkraftNachErlass muster = ja ∧ inkraftNachErlass { muster with inkraft := some ⟨2020, 1, 10⟩ } = ja ∧
    inkraftNachErlass { muster with inkraft := some ⟨2020, 1, 9⟩ } = nein ∧
    inkraftNachErlass { muster with erlassen := none } = offen ∧ inkraftNachErlass { muster with inkraft := none } = offen := by decide +kernel

/-- Gegenprobe (Stufe im Titel): gleiche Stufe `ja`, andere Stufe `nein`; ohne Stufe im Titel oder ohne Verleihung `offen`. Eine Verleihung mit anderer Stufe unter mehreren macht den Satz `nein`. -/
theorem stufe_titel_gegenproben :
    stufeWieTitel muster = ja ∧ stufeWieTitel { muster with titelStufe := some .stadt } = nein ∧
    stufeWieTitel { muster with titelStufe := none } = offen ∧ stufeWieTitel { muster with verleihungen := [] } = offen ∧
    stufeWieTitel { muster with verleihungen := [musterVerleihung, { musterVerleihung with stufe := .stadt }] } = nein := by decide +kernel

/-- Gegenprobe (Gemeinde im Titel): gleicher Name `ja`, anderer `nein` (auch nur anders geschrieben); ohne Gemeinde im Titel oder mit mehr als einer Verleihung `offen`. -/
theorem gemeinde_titel_gegenproben :
    gemeindeImTitel muster = ja ∧ gemeindeImTitel { muster with titelGemeinde := some "Musterdorf am See" } = nein ∧
    gemeindeImTitel { muster with titelGemeinde := some "Musterdorf " } = nein ∧
    gemeindeImTitel { muster with titelGemeinde := none } = offen ∧
    gemeindeImTitel { muster with verleihungen := [musterVerleihung, { musterVerleihung with gemeinde := "Anderswo" }] } = offen ∧
    gemeindeImTitel { muster with verleihungen := [] } = offen := by decide +kernel

/-- Gegenprobe (eine Verleihung je Gemeinde und Stufe): Das Muster allein `ja`; ein zweiter Rechtsakt desselben Landes mit derselben Gemeinde und Stufe: beide `nein`; mit der anderen Stufe, einem anderen Namen oder einem anderen Land:
`ja`; ohne Verleihung `offen`. -/
theorem einzige_gegenproben :
    let z := mitNummer "2" muster
    einzigeVerleihung [muster] muster = ja ∧ einzigeVerleihung [muster, z] muster = nein ∧ einzigeVerleihung [muster, z] z = nein ∧
    einzigeVerleihung [muster, { z with verleihungen := [{ musterVerleihung with stufe := .stadt }] }] muster = ja ∧
    einzigeVerleihung [muster, { z with verleihungen := [{ musterVerleihung with gemeinde := "Anderswo" }] }] muster = ja ∧
    einzigeVerleihung [muster, { z with land := .tirol }] muster = ja ∧
    einzigeVerleihung [muster] { muster with verleihungen := [] } = offen := by decide +kernel

/-- Gegenprobe (Stadt nach Markt): Eine Stadt, die schon Marktgemeinde ist (`vorher = some .markt`) und deren Markterhebung (gleiches Land, gleicher Name, nicht später erlassen) im Bestand ist: `ja`; ohne diese `nein`; die Markterhebung am selben Tag `ja`,
einen Tag später `nein`, in einem anderen Land `nein`; eine Stadt ohne ‚vorher‘ oder ohne Tag der Erlassung `offen`. -/
theorem stadt_nach_markt_gegenproben :
    let stadt := { mitNummer "2" muster with erlassen := some ⟨2021, 1, 10⟩, verleihungen := [{ musterVerleihung with stufe := .stadt, bezeichnung := "Stadtgemeinde", vorher := some .markt }] }
    stadtNachMarkt [muster, stadt] stadt = ja ∧ stadtNachMarkt [stadt] stadt = nein ∧
    stadtNachMarkt [{ muster with erlassen := some ⟨2021, 1, 10⟩ }, stadt] stadt = ja ∧
    stadtNachMarkt [{ muster with erlassen := some ⟨2021, 1, 11⟩ }, stadt] stadt = nein ∧
    stadtNachMarkt [{ muster with land := .tirol }, stadt] stadt = nein ∧
    stadtNachMarkt [muster, { stadt with verleihungen := [stadtVerleihung "Stadtgemeinde"] }] { stadt with verleihungen := [stadtVerleihung "Stadtgemeinde"] } = offen ∧
    stadtNachMarkt [muster, { stadt with erlassen := none }] { stadt with erlassen := none } = offen ∧
    stadtNachMarkt [muster] muster = offen ∧
    -- zwei Städte in einem Rechtsakt: nur die erste (zweite) hat ihre Markterhebung im Bestand: `nein`
    (let zwei := fun (v w : Verleihung) => { stadt with verleihungen := [v, w] }
     let a : Verleihung := { musterVerleihung with stufe := .stadt, bezeichnung := "Stadtgemeinde", vorher := some .markt }
     let b : Verleihung := { a with gemeinde := "Anderdorf" }
     stadtNachMarkt [muster, zwei a b] (zwei a b) = nein ∧ stadtNachMarkt [muster, zwei b a] (zwei b a) = nein ∧
     stadtNachMarkt [muster, { muster with verleihungen := [{ musterVerleihung with gemeinde := "Anderdorf" }] }, zwei a b] (zwei a b) = ja) := by decide +kernel

end AustrianLawLean.Gruppen.MarktStadt
