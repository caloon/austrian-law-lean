import AustrianLawLean.Grundlagen.Wertung

/-!
# Pfandrecht: Gerichtliche Verwertung nach Verfall der Forderung (§§ 461 bis 465 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 461 (`NOR12018188`), § 462 (`NOR12018189`), § 463 (`NOR12018190`), § 464 (`NOR12018191`), § 465 (`NOR12018192`). Das Pfandrecht, seine Titel und die Erwerbungsart stehen in `ABGB.Pfandrecht`, der Pfandvertrag (§§ 1368 ff, besonders die Verfallsklausel in § 1371) in `ABGB.Pfandvertrag`. Die Pflichten des Pfandgläubigers vor der Verwertung (§§ 457 bis 459, 466) stehen im Modul PfandRechteGlaeubiger, die außergerichtliche Verwertung (§§ 460a, 466a bis 466c) im Modul PfandVerwertungAussergerichtlich desselben Pakets (nur im Text erwähnt, kein `import`).

Zitate:
* **§ 461 ABGB:** „Wird der Pfandgläubiger nach Verlauf der bestimmten Zeit nicht befriediget; so ist er befugt, die Feilbiethung des Pfandes gerichtlich zu verlangen. Das Gericht hat dabey nach Vorschrift der Gerichtsordnung zu verfahren.“
* **§ 462 ABGB:** „Vor der Feilbiethung des Gutes ist jedem darauf eingetragenen Pfandgläubiger die Einlösung der Forderung, wegen welcher die Feilbiethung angesucht worden, zu gestatten.“
* **§ 463 ABGB:** „Schuldner haben kein Recht, bey Versteigerung einer von ihnen verpfändeten Sache mitzubiethen.“
* **§ 464 ABGB:** „Wird der Schuldbetrag aus dem Pfande nicht gelöset, so ersetzt der Schuldner das Fehlende; ihm fällt aber auch das zu, was über den Schuldbetrag gelöset wird.“
* **§ 465 ABGB:** „In wie fern ein Pfandgläubiger sich an sein Pfand zu halten schuldig; oder, auf ein anderes Vermögen seines Schuldners zu greifen berechtigt sey, bestimmt die Gerichtsordnung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 461 (14 Treffer, die ersten zehn gelesen, **die übrigen vier nicht gelesen**), § 462 (4 Treffer, alle gelesen), § 463 (0 Treffer), § 464 (4 Treffer, alle gelesen), § 465 (2 Treffer, beide gelesen). Nicht abgefragt: VwGH und VfGH. Gelesen wurden nur die Rechtssatztexte, nicht die Entscheidungen. Rechtssätze im Wortlaut:
* **§ 461, OGH RS0025129** (`ECLI:AT:OGH0002:1994:RS0025129`, 10 Ob 531/94 u. a.; zuletzt 25. 3. 2009): »Verpfändete unverkörperte Rechte und verpfändete Wertpapiere, die nicht von der handelsrechtlichen Sonderregelung erfaßt werden, sind gemäß § 461 ABGB unter Einschaltung des Gerichtes zu verwerten, wenn die gesicherte Forderung fällig, der Schuldner mit ihrer Erfüllung im Verzug und eine andere Art der Verwertung nicht rechtswirksam vereinbart ist. Die Verpfändung der Forderung für sich alleine kann keinen direkten Einziehungsanspruch übertragen.« **RS0011445** (`ECLI:AT:OGH0002:1987:RS0011445`, 4 Ob 1513/87 u. a.; zuletzt 20. 3. 2007): »Die Vereinbarung außergerichtlicher Pfandverwertung widerspricht grundsätzlich nicht den §§ 461, 1371 ABGB.« **RS0106035** (`ECLI:AT:OGH0002:1996:RS0106035`, 9 Ob 2048/96h u. a.; zuletzt 24. 6. 2020): »Nach Fälligkeit der Schuld hat der Pfandgläubiger das Recht, sich aus der Pfandsache zu befriedigen. Dies geschieht durch Verwertung der Pfandsache, um einen Erlös zu erzielen.« **RS0011308** (`ECLI:AT:OGH0002:1957:RS0011308`, 1 Ob 357/57 u. a.; zuletzt 19. 6. 2018): »Der Pfandeigentümer kann sich aller Einwendungen gegen den Bestand des Pfandrechts und der Pfandforderung bedienen, die dem Personalschuldner zustehen.« Die übrigen gelesenen Rechtssätze betreffen die Pfandklage (RS0011444, RS0005215, RS0106034), die Leistung an einen Dritten mit Pfandrecht und den Erlag (RS0011442), die Versteigerung von Miteigentumsanteilen (RS0002867) und die Höchstbetragshypothek (RS0011443). Sie sind nicht modelliert.
* **§ 462, OGH RS0011447** (`ECLI:AT:OGH0002:1989:RS0011447`, 4 Ob 627/88; 10. 1. 1989): »Der Zusammenhang mit einer drohenden Feilbietung kann auch schon vor der Einleitung eines Zwangsversteigerungsverfahrens gegeben sein, insbesondere wenn im Zeitpunkt des Anbietes der Einlösung mit Sicherheit feststeht, daß es ohne Einlösung zur Feilbietung kommen würde.« **RS0011449**, **RS0011446** und **RS0011448** (alle 4 Ob 627/88): Das Einlösungsrecht sichert das Interesse der Pfandgläubiger an der Art und dem Zeitpunkt der Verwertung; es gehe vom Regelfall ab, dass dem Schuldner kein anderer als sein ursprünglicher Gläubiger aufgedrängt werden soll; mit der Hinterlegung nach § 1425 habe der Berechtigte die Einlösung bewirkt. Diese drei sind nicht modelliert.
* **§ 464, OGH RS0011450** (`ECLI:AT:OGH0002:1980:RS0011450`, 2 Ob 505/80; 26. 2. 1980): »Gemäß § 464 ABGB fällt der Erlös nicht etwa, wie aus dem ungenauen Wortlaut des Gesetzes geschlossen werden könnte, dem persönlichen Schuldner, sondern dem Eigentümer des Pfandes zu.« RS0011451 (3 Ob 52/84 u. a.; 24. 10. 2000) betrifft den Rang bei Vorrangeinräumung, RS0015184 (1 Ob 42/63) die Haftung bei Pfandleihe und Weitergabe des Pfandscheins, RS0015185 (2 Ob 377/29) die Pfandleihgeschäfte nach dem Gesetz RGBl. 48/1885. Sie sind nicht modelliert.
* **§ 465, OGH RS0003648** (`ECLI:AT:OGH0002:1985:RS0003648`, 1 Ob 647/85 u. a.; zuletzt 24. 6. 2010, siehe PfandRechteGlaeubiger) und **RS0011452** (`ECLI:AT:OGH0002:1987:RS0011452`, 3 Ob 624/86; 28. 1. 1987): »Sobald die durch die Kaution gesicherte Forderung fällig wird, tritt die sogenannte Pfandreife ein, das Sicherungsstadium geht in das Befriedigungsstadium über, und dem Gläubiger steht jetzt das Recht zu, sich aus der Sache zu befriedigen. Der Gläubiger kann sich aber auch weiterhin persönlich an den Schuldner halten.« Das Modell führt § 465 nicht (siehe Nicht modelliert).
* **§ 463:** keine Rechtssätze gefunden.

## Spannungen

### § 461: Der Wortlaut knüpft die gerichtliche Feilbietung an den Zeitablauf, die Rechtsprechung verlangt für Rechte und Wertpapiere Verzug und keine andere vereinbarte Verwertung
**Art:** Ergänzung

**Wortlaut:** § 461 „Wird der Pfandgläubiger nach Verlauf der bestimmten Zeit nicht befriediget; so ist er befugt, die Feilbiethung des Pfandes gerichtlich zu verlangen.“ (`NOR12018188`). Verzug des Schuldners und eine abweichende Vereinbarung über die Verwertung nennt der Wortlaut nicht.

**Rechtsprechung:** OGH RS0025129 (25. 3. 2009): Verpfändete unverkörperte Rechte und Wertpapiere ohne handelsrechtliche Sonderregelung seien nach § 461 »unter Einschaltung des Gerichtes zu verwerten, wenn die gesicherte Forderung fällig, der Schuldner mit ihrer Erfüllung im Verzug und eine andere Art der Verwertung nicht rechtswirksam vereinbart ist«.

**Modell:** `gerichtlicheFeilbietungZulaessig` hat zwei Lesarten (`Lesart461`): `wortlaut` (Zeit verstrichen und nicht befriedigt) und `rechtsprechung` (für Rechte und Wertpapiere zusätzlich Verzug und keine andere wirksam vereinbarte Verwertung). Sie gehen genau dann auseinander, wenn ein Recht oder Wertpapier verpfändet ist, die Zeit verstrichen und der Gläubiger nicht befriedigt ist, aber der Schuldner nicht im Verzug ist oder eine andere Verwertung vereinbart wurde (`lesarten_461_weichen_ab_gdw`, `beispiel_wertpapier`). Der Rechtssatz sagt „wenn“, nicht „nur wenn“; das Modell liest ihn als Voraussetzung. Die Entscheidungen hinter dem Rechtssatz wurden nicht gelesen.

### § 462: Der Wortlaut nennt die Feilbietung, deretwegen angesucht worden ist, die Rechtsprechung lässt die Einlösung schon bei sicher drohender Feilbietung zu
**Art:** Ergänzung

**Wortlaut:** § 462 „Vor der Feilbiethung des Gutes ist jedem darauf eingetragenen Pfandgläubiger die Einlösung der Forderung, wegen welcher die Feilbiethung angesucht worden, zu gestatten.“ (`NOR12018189`). Der Wortlaut knüpft an die Forderung an, wegen derer die Feilbietung angesucht worden ist.

**Rechtsprechung:** OGH RS0011447 (10. 1. 1989): Der Zusammenhang mit einer drohenden Feilbietung könne »auch schon vor der Einleitung eines Zwangsversteigerungsverfahrens gegeben sein, insbesondere wenn im Zeitpunkt des Anbietes der Einlösung mit Sicherheit feststeht, daß es ohne Einlösung zur Feilbietung kommen würde«.

**Modell:** `einloesungZuGestatten` hat zwei Lesarten (`Lesart462`): `wortlaut` (eingetragener Pfandgläubiger und Feilbietung angesucht) und `rechtsprechung` (auch wenn die Feilbietung ohne Einlösung sicher käme). Sie gehen genau dann auseinander, wenn ein eingetragener Pfandgläubiger vorliegt, die Feilbietung noch nicht angesucht ist, aber sicher bevorsteht (`lesarten_462_weichen_ab_gdw`, `beispiel_bevorstehende_feilbietung`).

### § 464: Der Wortlaut lässt den Überschuss dem Schuldner zufallen, die Rechtsprechung dem Eigentümer des Pfandes
**Art:** Einschränkung

**Wortlaut:** § 464 „[…] ihm fällt aber auch das zu, was über den Schuldbetrag gelöset wird.“ (`NOR12018191`). „ihm“ bezieht sich auf „der Schuldner“.

**Rechtsprechung:** OGH RS0011450 (26. 2. 1980): »Gemäß § 464 ABGB fällt der Erlös nicht etwa, wie aus dem ungenauen Wortlaut des Gesetzes geschlossen werden könnte, dem persönlichen Schuldner, sondern dem Eigentümer des Pfandes zu.«

**Modell:** `ueberschussGebuehrtDem` hat zwei Lesarten (`Lesart464`): `wortlaut` (immer der Schuldner) und `rechtsprechung` (der Eigentümer des Pfandes). Sie gehen genau dann auseinander, wenn der Eigentümer des Pfandes nicht der Schuldner ist (`lesarten_464_weichen_ab_gdw`, `beispiel_dritter_pfandgeber`). Die Rechenregel für Fehlbetrag und Überschuss ist in beiden Lesarten dieselbe (`erloes_und_schuld_ausgeglichen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 461 „nach Verlauf der bestimmten Zeit“ sagt nicht, wer die Zeit bestimmt; das Modell führt die Frist als Tatsache (zeitVerstrichen). „gerichtlich zu verlangen“ nennt die Befugnis, nicht die ausschließliche Art der Verwertung; die Rechtsprechung lässt die vereinbarte außergerichtliche Verwertung zu (RS0011445, siehe PfandVerwertungAussergerichtlich für die gesetzliche Regelung nach §§ 466a ff).
* § 461 Satz 2 verweist für das Verfahren auf die Gerichtsordnung; das Modell führt das Verfahren nicht.
* § 462 „jedem darauf eingetragenen Pfandgläubiger“ betrifft Pfandgläubiger, die im Grundbuch eingetragen sind; ob der Satz für Pfandgläubiger an beweglichen Sachen gilt, sagt der Wortlaut mit „Gutes“ nicht. § 466b Abs 1 Satz 5 verweist für den Pfandgläubiger an beweglichen Sachen ausdrücklich auf § 462. Das Modell führt den Satz allgemein für „eingetragene“ Pfandgläubiger.
* § 463 sagt nur, was Schuldner nicht dürfen; ob andere Personen mitbieten dürfen, sagt der Wortlaut nicht. Das Modell nennt dort keine Aussage (`none`). „von ihnen verpfändeten Sache“ nennt nur den Schuldner, der selbst verpfändet hat; ob der Schuldner mitbieten darf, wenn ein Dritter verpfändet hat, sagt der Wortlaut nicht (`none`).
* § 464 „ersetzt der Schuldner das Fehlende“ nennt nicht, ob auch der Pfandgeber, der nicht Schuldner ist, haftet; das Modell führt nur die Rechenregel.
* § 465 verweist ganz auf die Gerichtsordnung. Das Modell führt ihn nicht, die Rechtsprechung dazu (RS0003648, RS0011452) betrifft die Wahl des Gläubigers zwischen Pfand und persönlicher Haftung (siehe `ABGB.Pfandrecht` und PfandRechteGlaeubiger).

## Befunde

* **Feilbietung (`feilbietung_braucht_zeitablauf`, `feilbietung_gdw`, `lesarten_461_weichen_ab_gdw`, `beispiel_wertpapier`):** Wird der Gläubiger nach der bestimmten Zeit nicht befriedigt, kann er die gerichtliche Feilbietung verlangen; nach der Rechtsprechung bei Rechten und Wertpapieren nur bei Verzug und ohne andere vereinbarte Verwertung.
* **Einlösung (`einloesung_braucht_eintragung`, `lesarten_462_weichen_ab_gdw`, `beispiel_bevorstehende_feilbietung`):** Jeder eingetragene Pfandgläubiger darf die Forderung einlösen, wegen derer die Feilbietung angesucht ist.
* **Mitbieten (`schuldner_darf_nicht_mitbieten`, `fremder_darf_aus_463_nicht_geschlossen_werden`):** Der Schuldner hat kein Recht, bei der Versteigerung seiner verpfändeten Sache mitzubieten; für andere trifft § 463 keine Aussage.
* **Erlös (`erloes_und_schuld_ausgeglichen`, `kein_fehlbetrag_und_ueberschuss_zugleich`, `fehlbetrag_gdw`, `lesarten_464_weichen_ab_gdw`, `beispiel_dritter_pfandgeber`):** Reicht der Erlös nicht, ersetzt der Schuldner das Fehlende; der Überschuss gebührt dem Schuldner, nach der Rechtsprechung dem Eigentümer des Pfandes.

**Annahmen:** Tatsachen (Zeit verstrichen, befriedigt, Verzug, vereinbarte andere Verwertung, Eintragung, Antrag, Feilbietung bevorstehend, Schuldner, Eigentümer, Beträge) sind Pflichtfelder ohne Voreinstellung; es gibt keine Wertung in diesem Modul. Beträge sind natürliche Zahlen (kleinste Geldeinheit). Ergebnisse sind `Bool`, `Option Bool` (`none`: keine Aussage der Norm) oder eigene Ergebnistypen.

## Nicht modelliert

Das gerichtliche Verfahren der Feilbietung und der Zwangsversteigerung (§ 461 Satz 2, Gerichtsordnung), die Pfandklage und ihr Begehren (RS0011444, RS0005215), die Leistung an einen Dritten mit Pfandrecht und der Erlag (RS0011442), die Pfandrechtswandlung (RS0106035), die Einwendungen des Pfandeigentümers (RS0011308), die Höchstbetragshypothek (RS0011443), die Versteigerung einzelner Miteigentumsanteile (RS0002867), die Wirkung der Hinterlegung bei der Einlösung (RS0011448, § 1425), der Rang bei Vorrangeinräumung (RS0011451), die Pfandleihe (RS0015184, RS0015185) und § 465 (Verweisnorm).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 461 bis 465 ABGB, OGH RS0025129, RS0011447, RS0011450, RS0011445 | `feilbietung_gdw`, `lesarten_461_weichen_ab_gdw`, `lesarten_462_weichen_ab_gdw`, `lesarten_464_weichen_ab_gdw`, `erloes_und_schuld_ausgeglichen`

namespace AustrianLawLean.ABGB.PfandVerwertungGericht

/-! ## § 461: Gerichtliche Feilbietung -/

/-- Die Lesarten zu § 461 (siehe Spannung im Dateikopf). -/
inductive Lesart461 where
  /-- Wortlaut: Zeit verstrichen und nicht befriedigt. -/
  | wortlaut
  /-- Rechtsprechung (RS0025129): bei Rechten und Wertpapieren auch Verzug und keine andere vereinbarte Verwertung. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 461: Darf der Pfandgläubiger die gerichtliche Feilbietung verlangen? `zeitVerstrichen`: Die bestimmte Zeit ist verlaufen; `befriedigt`: Der Gläubiger wurde befriedigt; `rechtOderWertpapier`: Verpfändet ist ein unverkörpertes Recht oder ein Wertpapier ohne handelsrechtliche Sonderregelung; `verzug`: Der Schuldner ist im Verzug; `andereVerwertungVereinbart`: Eine andere Art der Verwertung ist rechtswirksam vereinbart. -/
def gerichtlicheFeilbietungZulaessig (l : Lesart461) (zeitVerstrichen befriedigt rechtOderWertpapier verzug andereVerwertungVereinbart : Bool) : Bool :=
  let wortlaut := zeitVerstrichen && !befriedigt
  match l with
  | .wortlaut => wortlaut
  | .rechtsprechung => wortlaut && (!rechtOderWertpapier || (verzug && !andereVerwertungVereinbart))

/-- **Befund (§ 461):** Ohne Zeitablauf kann der Gläubiger die Feilbietung nicht verlangen, in keiner Lesart. -/
theorem feilbietung_braucht_zeitablauf (l : Lesart461) (b r v a : Bool) :
    gerichtlicheFeilbietungZulaessig l false b r v a = false := by
  cases l <;> simp [gerichtlicheFeilbietungZulaessig]

/-- **Befund (§ 461, Wortlaut):** Nach dem Wortlaut ist die Feilbietung genau dann zulässig, wenn die Zeit verstrichen und der Gläubiger nicht befriedigt ist. -/
theorem feilbietung_gdw (z b r v a : Bool) :
    gerichtlicheFeilbietungZulaessig .wortlaut z b r v a = true ↔ (z = true ∧ b = false) := by
  cases z <;> cases b <;> simp [gerichtlicheFeilbietungZulaessig]

/-- **Befund (§ 461, Spannung):** Die beiden Lesarten weichen genau dann ab, wenn die Zeit verstrichen, der Gläubiger nicht befriedigt, ein Recht oder Wertpapier verpfändet ist und der Schuldner nicht im Verzug ist oder eine andere Verwertung vereinbart wurde. -/
theorem lesarten_461_weichen_ab_gdw (z b r v a : Bool) :
    gerichtlicheFeilbietungZulaessig .wortlaut z b r v a ≠ gerichtlicheFeilbietungZulaessig .rechtsprechung z b r v a ↔
      (z = true ∧ b = false ∧ r = true ∧ (v = false ∨ a = true)) := by
  cases z <;> cases b <;> cases r <;> cases v <;> cases a <;> simp [gerichtlicheFeilbietungZulaessig]

/-- Nicht-Leerheit: Ein verpfändetes Wertpapier, dessen Schuldner nicht im Verzug ist, darf nach dem Wortlaut gerichtlich feilgeboten werden, nach RS0025129 nicht; eine Sache nach beiden. -/
theorem beispiel_wertpapier :
    gerichtlicheFeilbietungZulaessig .wortlaut true false true false false = true ∧
    gerichtlicheFeilbietungZulaessig .rechtsprechung true false true false false = false ∧
    gerichtlicheFeilbietungZulaessig .rechtsprechung true false true true false = true ∧
    gerichtlicheFeilbietungZulaessig .rechtsprechung true false false false false = true := by
  decide

/-! ## § 462: Einlösung vor der Feilbietung -/

/-- Die Lesarten zu § 462 (siehe Spannung im Dateikopf). -/
inductive Lesart462 where
  /-- Wortlaut: Die Feilbietung ist angesucht. -/
  | wortlaut
  /-- Rechtsprechung (RS0011447): auch wenn die Feilbietung ohne Einlösung sicher käme. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 462: Ist dem Pfandgläubiger die Einlösung zu gestatten? `eingetragen`: Er ist auf dem Gut eingetragen; `angesucht`: Die Feilbietung ist wegen der Forderung angesucht; `feilbietungSicher`: Ohne Einlösung kommt es sicher zur Feilbietung. -/
def einloesungZuGestatten (l : Lesart462) (eingetragen angesucht feilbietungSicher : Bool) : Bool :=
  match l with
  | .wortlaut => eingetragen && angesucht
  | .rechtsprechung => eingetragen && (angesucht || feilbietungSicher)

/-- **Befund (§ 462):** Wer nicht eingetragen ist, hat kein Einlösungsrecht, in keiner Lesart. -/
theorem einloesung_braucht_eintragung (l : Lesart462) (a s : Bool) : einloesungZuGestatten l false a s = false := by
  cases l <;> simp [einloesungZuGestatten]

/-- **Befund (§ 462, Spannung):** Die beiden Lesarten weichen genau dann ab, wenn der Pfandgläubiger eingetragen ist, die Feilbietung nicht angesucht, aber sicher bevorsteht. -/
theorem lesarten_462_weichen_ab_gdw (e a s : Bool) :
    einloesungZuGestatten .wortlaut e a s ≠ einloesungZuGestatten .rechtsprechung e a s ↔
      (e = true ∧ a = false ∧ s = true) := by
  cases e <;> cases a <;> cases s <;> simp [einloesungZuGestatten]

/-- Nicht-Leerheit: Die Einlösung vor Antrag ist nach der Rechtsprechung, nicht nach dem Wortlaut zu gestatten; nach Antrag in beiden Lesarten. -/
theorem beispiel_bevorstehende_feilbietung :
    einloesungZuGestatten .wortlaut true false true = false ∧ einloesungZuGestatten .rechtsprechung true false true = true ∧
    einloesungZuGestatten .wortlaut true true false = true ∧ einloesungZuGestatten .rechtsprechung true true false = true := by
  decide

/-! ## § 463: Mitbieten des Schuldners -/

/-- § 463: Hat der Bieter ein Recht, bei der Versteigerung mitzubieten? `some false`, wenn er Schuldner ist und die Sache selbst verpfändet hat; sonst trifft § 463 keine Aussage (`none`). -/
def mitbietenRecht (istSchuldner hatSelbstVerpfaendet : Bool) : Option Bool :=
  if istSchuldner && hatSelbstVerpfaendet then some false else none

/-- **Befund (§ 463):** Der Schuldner hat bei der Versteigerung seiner verpfändeten Sache kein Recht mitzubieten. -/
theorem schuldner_darf_nicht_mitbieten : mitbietenRecht true true = some false := rfl

/-- **Befund (§ 463, Annahme):** Für andere Bieter trifft § 463 keine Aussage, ebenso nicht für den Schuldner, der die Sache nicht selbst verpfändet hat. -/
theorem fremder_darf_aus_463_nicht_geschlossen_werden :
    mitbietenRecht false true = none ∧ mitbietenRecht false false = none ∧ mitbietenRecht true false = none := ⟨rfl, rfl, rfl⟩

/-! ## § 464: Erlös und Schuldbetrag -/

/-- Wem gebührt der Überschuss? -/
inductive Empfaenger where
  /-- Der persönliche Schuldner. -/
  | schuldner
  /-- Der Eigentümer des Pfandes, der nicht der Schuldner ist. -/
  | pfandeigentuemer
  deriving DecidableEq, Repr

/-- Die Lesarten zu § 464 (siehe Spannung im Dateikopf). -/
inductive Lesart464 where
  /-- Wortlaut: Der Überschuss fällt dem Schuldner zu. -/
  | wortlaut
  /-- Rechtsprechung (RS0011450): Der Überschuss fällt dem Eigentümer des Pfandes zu. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 464: Wem gebührt, was über den Schuldbetrag gelöst wird? `eigentuemerIstSchuldner`: Der Eigentümer des Pfandes ist der Schuldner. -/
def ueberschussGebuehrtDem (l : Lesart464) (eigentuemerIstSchuldner : Bool) : Empfaenger :=
  match l with
  | .wortlaut => .schuldner
  | .rechtsprechung => if eigentuemerIstSchuldner then .schuldner else .pfandeigentuemer

/-- **Befund (§ 464, Spannung):** Die beiden Lesarten weichen genau dann ab, wenn der Eigentümer des Pfandes nicht der Schuldner ist. -/
theorem lesarten_464_weichen_ab_gdw (e : Bool) :
    ueberschussGebuehrtDem .wortlaut e ≠ ueberschussGebuehrtDem .rechtsprechung e ↔ e = false := by
  cases e <;> simp [ueberschussGebuehrtDem]

/-- Nicht-Leerheit: Hat ein Dritter die Sache verpfändet, gebührt der Überschuss nach der Rechtsprechung ihm, nach dem Wortlaut dem Schuldner; ist der Schuldner Eigentümer, gebührt er ihm in beiden Lesarten. -/
theorem beispiel_dritter_pfandgeber :
    ueberschussGebuehrtDem .wortlaut false = .schuldner ∧ ueberschussGebuehrtDem .rechtsprechung false = .pfandeigentuemer ∧
    ueberschussGebuehrtDem .rechtsprechung true = .schuldner := by
  decide

/-- § 464 Halbsatz 1: Das Fehlende, das der Schuldner ersetzt (`erloes` und `schuld` in der kleinsten Geldeinheit). -/
def fehlbetrag (erloes schuld : Nat) : Nat := schuld - erloes

/-- § 464 Halbsatz 2: Das, was über den Schuldbetrag gelöst wird. -/
def ueberschuss (erloes schuld : Nat) : Nat := erloes - schuld

/-- **Befund (§ 464):** Erlös und Fehlbetrag zusammen sind so viel wie Schuld und Überschuss zusammen. -/
theorem erloes_und_schuld_ausgeglichen (erloes schuld : Nat) :
    erloes + fehlbetrag erloes schuld = schuld + ueberschuss erloes schuld := by
  unfold fehlbetrag ueberschuss
  omega

/-- **Befund (§ 464):** Es gibt nie zugleich einen Fehlbetrag und einen Überschuss. -/
theorem kein_fehlbetrag_und_ueberschuss_zugleich (erloes schuld : Nat) :
    fehlbetrag erloes schuld = 0 ∨ ueberschuss erloes schuld = 0 := by
  unfold fehlbetrag ueberschuss
  omega

/-- **Befund (§ 464):** Ein Fehlbetrag besteht genau dann, wenn der Erlös die Schuld nicht deckt. -/
theorem fehlbetrag_gdw (erloes schuld : Nat) : 0 < fehlbetrag erloes schuld ↔ erloes < schuld := by
  unfold fehlbetrag
  omega

end AustrianLawLean.ABGB.PfandVerwertungGericht
