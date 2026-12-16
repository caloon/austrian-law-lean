import AustrianLawLean.StVO.HaltenParkenAllaussagen

/-!
# Fragen: Wie nah darf ich an Kreuzung, Schutzweg und Haltestelle parken? (für jeden Abstand)

Beispielfragen (acht) an `StVO.HaltenParkenAllaussagen` (Ergänzung zu `StVO.HaltenParken`, §§ 23, 24 StVO). Die Antworten gelten im Modell, nicht als Auskunft; Abstände
sind vom nächsten Fahrzeugteil gemessen. Wertungen (etwa ob eine Einfahrt äußerlich erkennbar ist) sind Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HaltenParkenAllgemein

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Ich habe mein Auto 4,80 m vor einer Kreuzung abgestellt; reicht es, wenn ich weiter wegrücke, und ab wie viel Metern wäre es kein Verbot mehr?
    **Antwort:** Ja: Ab genau 5 m (500 cm) trifft das Verbot des § 24 Abs 1 lit d nicht mehr zu; darunter gilt es für jeden Abstand (`StVO.HaltenParken.kreuzung_gdw`,
    `kreuzung_nein_gdw`). 4,80 m sind verboten (hier als Halten geprüft, wie jede Abstellung nach lit d), 5,00 m nicht. Vorausgesetzt ist, dass kein Zeichen und keine Bodenmarkierung etwas anderes ergibt (Abs 2) und § 23 Abs 3a nicht greift (Taxi: `frage_taxi`); andere Verbote bleiben ungeprüft. -/
theorem frage_kreuzung :
    StVO.HaltenParken.pruefe .halten (StVO.HaltenParken.lageNur .abs1d (StVO.HaltenParken.kreuzungsBereich 480)) = .verboten .abs1d ∧
    StVO.HaltenParken.pruefe .halten (StVO.HaltenParken.lageNur .abs1d (StVO.HaltenParken.kreuzungsBereich 500)) = .keinVerbotNachAbs1Und3 ∧
    StVO.HaltenParken.pruefe .halten (StVO.HaltenParken.lageNur .abs1d (StVO.HaltenParken.kreuzungsBereich 499)) = .verboten .abs1d := by
  decide

/-- **Frage:** Wie nah vor einem Schutzweg ohne Ampel darf ich stehen? Wie ist es bei genau 5 m?
    **Antwort:** Offen: Unter 5 m ist es verboten, über 5 m nicht (§ 24 Abs 1 lit c, für jeden Abstand: `StVO.HaltenParken.schutzweg_ohne_licht`); bei genau 5 m ordnet der
    Wortlaut den Randpunkt nicht zu, das Modul lässt es offen. Ist die Benützung des Schutzwegs durch Lichtzeichen geregelt, gilt der Bereich davor nicht, auf dem Schutzweg
    selbst aber immer (`schutzweg_mit_licht`, `schutzweg_auf`). -/
theorem frage_schutzweg :
    StVO.HaltenParken.schutzwegBereich (some 499) false = ja ∧ StVO.HaltenParken.schutzwegBereich (some 500) false = offen ∧
    StVO.HaltenParken.schutzwegBereich (some 501) false = nein ∧ StVO.HaltenParken.schutzwegBereich (some 100) true = nein ∧
    StVO.HaltenParken.schutzwegBereich (some 0) true = ja := by
  decide

/-- **Frage:** Ich parke in einer Straße mit Gegenverkehr; zwischen meinem Auto und der Gegenseite bleiben 4,60 m frei. Ist das zu wenig?
    **Antwort:** Ja, im Modell: Bei geradem Verlauf müssen nach § 24 Abs 3 lit d zwei Fahrstreifen freibleiben, und davon kann nur bei mindestens 5 m Restbreite gesprochen werden (VwGH 1352/67, 88/03/0138). Ab 5,00 m ist es nicht mehr sicher zu wenig; ob die Breite samt Sicherheitsabstand reicht, ist dann
    eine Wertung (`StVO.HaltenParken.gegenverkehr_gdw`, `gegenverkehr_nein_gdw`). In einer Kurve sagt das Modul nichts (`kurvig_offen`). Auch bei 9 m Restbreite ist ohne Angabe von `restbreiteReicht` nichts entschieden (`offen`): Bei Gegenverkehr ist die Grenze von 5 m nur eine untere, und ob 2,60 m je Fahrstreifen auch dort gelten, sagt kein gelesener Rechtssatz. Vorausgesetzt ist, dass kein Zeichen und keine Bodenmarkierung etwas anderes ergibt (Abs 2). -/
theorem frage_fahrstreifen :
    StVO.HaltenParken.zuWenigRestbreite .gegenverkehr true 460 offen = ja ∧ StVO.HaltenParken.zuWenigRestbreite .gegenverkehr true 500 offen = offen ∧
    StVO.HaltenParken.zuWenigRestbreite .gegenverkehr true 500 ja = nein ∧ StVO.HaltenParken.zuWenigRestbreite .gegenverkehr true 900 offen = offen ∧ StVO.HaltenParken.zuWenigRestbreite .gegenverkehr false 460 offen = offen ∧
    StVO.HaltenParken.pruefe .parken (StVO.HaltenParken.lageNur .abs3d (StVO.HaltenParken.zuWenigRestbreite .gegenverkehr true 460 offen)) = .verboten .abs3d := by
  decide

/-- **Frage:** Ich parke links in einer 5,90 m breiten, geraden Einbahnstraße. Rechts darf geparkt werden (im Fall von VwGH 93/02/0042 war es eine Ladezone für Lkw), es steht dort gerade niemand. Darf ich damit rechnen, dass genug Platz bleibt?
    **Antwort:** Nein, im Modell: Rechts geht vor. Es zählt, was neben einem rechts zulässigerweise abgestellten, auch breiteren Fahrzeug frei bliebe (VwGH 93/02/0042), und frei bleiben müssen 2,60 m samt Sicherheitsabstand (VwGH 2003/02/0240). Mit angenommen 1,70 m für das eigene Auto und 2,50 m für einen Lkw rechts
    bleiben 1,70 m: verboten nach § 24 Abs 3 lit e (`StVO.HaltenParken.rechts_frei_genuegt_nicht`, `links_breiteres_fahrzeug`). Ist nicht bekannt, was rechts stehen darf, bleibt es offen. Dass hier 5,90 m Fahrbahn und eine Ladezone angenommen sind, entspricht dem Fall von VwGH 93/02/0042 (so im Entscheidungstext `JWT_1993020042_19930630X00`, nicht im Rechtssatz); die Antwort hängt nicht von der Ladezone ab. -/
theorem frage_einbahn_links :
    let e : StVO.HaltenParken.EinbahnLinks := { fahrbahnCm := 590, eigenesCm := 170, rechtsZulaessigCm := some 250, geraderVerlauf := true }
    StVO.HaltenParken.parkenLinksZuWenig e = ja ∧ StVO.HaltenParken.parkenLinksZuWenig { e with rechtsZulaessigCm := none } = offen := by
  decide

/-- **Frage:** Ich lade 20 Minuten lang Möbel aus. Gilt das noch als Halten (nicht als Parken)?
    **Antwort:** Ja: Ich halte, solange die Ladetätigkeit dauert, auch über zehn Minuten (§ 2 Abs 1 Z 27); ohne Ladetätigkeit wäre es ab mehr als 600 Sekunden Parken
    (`StVO.HaltenParken.art_halten_gdw`, `art_parken_gdw`), und das für jede Dauer. Vorausgesetzt ist, dass das Stehenbleiben nicht erzwungen war. -/
theorem frage_laden :
    StVO.HaltenParken.art nein 1200 true = .halten ∧ StVO.HaltenParken.art nein 1200 false = .parken ∧ StVO.HaltenParken.art nein 600 false = .halten ∧ StVO.HaltenParken.art nein 601 false = .parken := by
  decide

/-- **Frage:** Wie nah an einer Haltestellentafel darf ich während der Betriebszeit halten?
    **Antwort:** Offen bei genau 15 m: Unter 15 m ist es verboten, über 15 m nicht (§ 24 Abs 1 lit e, für jeden Abstand: `StVO.HaltenParken.haltestelle_betrieb`,
    `haltestelle_pruefe`); bei genau 15 m ordnet der Wortlaut „innerhalb von 15 m“ den Randpunkt nicht zu, das Modul lässt es offen (Lesart). Außerhalb der Betriebszeit
    gilt lit e nie (`haltestelle_ohne_betrieb`). Verboten ist es nur, wenn kein Zeichen und keine Bodenmarkierung etwas anderes ergibt (Abs 2) und nicht bloß kurz zum Aus- oder Einsteigen gehalten wird (Abs 2a, `frage_aussteigen`); ist eines davon nicht entschieden, bleibt es offen. Nicht modelliert ist,
    dass eine Bodenmarkierung den Haltestellenbereich auch über 15 m hinaus ausdehnen kann („sofern sich aus Bodenmarkierungen nichts anderes ergibt“). -/
theorem frage_haltestelle :
    StVO.HaltenParken.haltestellenBereich 1499 true = ja ∧ StVO.HaltenParken.haltestellenBereich 1500 true = offen ∧
    StVO.HaltenParken.haltestellenBereich 1501 true = nein ∧ StVO.HaltenParken.haltestellenBereich 500 false = nein ∧
    (let l := StVO.HaltenParken.lageNur .abs1e (StVO.HaltenParken.haltestellenBereich 1499 true)
     StVO.HaltenParken.pruefe .halten l = .verboten .abs1e ∧
     StVO.HaltenParken.pruefe .halten { l with zeichenAnders := fun _ => ja } = .keinVerbotNachAbs1Und3 ∧
     StVO.HaltenParken.pruefe .halten { l with zeichenAnders := fun _ => offen } = .offen ∧
     StVO.HaltenParken.pruefe .halten { l with kurzAusEinsteigen := offen } = .offen) := by
  decide

/-- **Frage:** Darf ich 8 m neben der Haltestellentafel kurz stehen bleiben, damit jemand aussteigen kann?
    **Antwort:** Ja, soweit es um das Halteverbot im Haltestellenbereich geht: Zum Aus- oder Einsteigen darf dort kurz gehalten werden (§ 24 Abs 2a, `StVO.HaltenParken.abs2a_greift`). Wer auf jemanden wartet, fällt nicht darunter (VwGH 2009/02/0307), und Parken bleibt verboten (`abs2a_nicht_beim_parken`). Steht dort
    auch ein Schild „Halten und Parken verboten“ (lit a), hilft Abs 2a dagegen nicht (VwGH 93/02/0071). Andere Vorschriften bleiben ungeprüft. -/
theorem frage_aussteigen :
    let l := StVO.HaltenParken.lageNur .abs1e (StVO.HaltenParken.haltestellenBereich 800 true)
    StVO.HaltenParken.pruefe .halten { l with kurzAusEinsteigen := ja } = .keinVerbotNachAbs1Und3 ∧ StVO.HaltenParken.pruefe .halten { l with kurzAusEinsteigen := nein } = .verboten .abs1e ∧
    StVO.HaltenParken.pruefe .parken { l with kurzAusEinsteigen := ja } = .verboten .abs1e ∧
    StVO.HaltenParken.pruefe .halten { StVO.HaltenParken.lageNur .abs1a ja with kurzAusEinsteigen := ja } = .verboten .abs1a := by
  decide

/-- **Frage:** Darf ein Taxi 3 m neben einer Kreuzung kurz halten, damit der Fahrgast aussteigen kann?
    **Antwort:** Ja, wenn die Voraussetzungen des § 23 Abs 3a feststehen: Der Verkehr wird nicht beeinträchtigt, innerhalb von 50 m ist kein Halten nach § 23 Abs 2 möglich, und das Taxi steht nicht auf oder (ohne Ampel) 5 m vor einem Schutzweg oder einer Radfahrerüberfahrt (`StVO.HaltenParken.abs3a_ja_gdw`, `abs3a_greift`). Ist eine
    Voraussetzung nicht entschieden, bleibt es offen. Für einen privaten Pkw gilt die Ausnahme nicht, zum Parken auch für das Taxi nicht. -/
theorem frage_taxi :
    let l := StVO.HaltenParken.lageNur .abs1d (StVO.HaltenParken.kreuzungsBereich 300)
    let t : StVO.HaltenParken.Abs3aLage := { beguenstigtesFahrzeug := true, aufOderVorSchutzweg := nein, haltenIn50mMoeglich := nein, verkehrNichtBeeintraechtigt := ja, kurzAusEinsteigenlassen := ja }
    StVO.HaltenParken.pruefe .halten { l with kurzAnhaltenAbs3a := StVO.HaltenParken.abs3aAusnahme t } = .keinVerbotNachAbs1Und3 ∧
    StVO.HaltenParken.pruefe .halten { l with kurzAnhaltenAbs3a := StVO.HaltenParken.abs3aAusnahme { t with haltenIn50mMoeglich := offen } } = .offen ∧
    StVO.HaltenParken.pruefe .halten { l with kurzAnhaltenAbs3a := StVO.HaltenParken.abs3aAusnahme { t with beguenstigtesFahrzeug := false } } = .verboten .abs1d ∧
    StVO.HaltenParken.pruefe .parken { l with kurzAnhaltenAbs3a := StVO.HaltenParken.abs3aAusnahme t } = .verboten .abs1d := by
  decide

end AustrianLawLean.Fragen.HaltenParkenAllgemein
