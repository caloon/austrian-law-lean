import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.ZPO.Verfahrensgang

/-!
# Mahnverfahren und Rechtsmittel (§§ 244, 501, 502 ZPO) als Diagramme

Dieses Modul **ändert `ZPO/Verfahrensgang.lean` nicht**. Es zeichnet drei Prüffunktionen dieses Moduls als Entscheidungsbäume (DOT, `Grundlagen/Diagramm.lean`) für die Seite
‚Zivilprozess (ZPO)‘ der Webseite und rechnet für einen Sachverhalt den **Weg** durch das Diagramm aus. Der Rechtstext (§ 244 `NOR40106062`, § 501 `NOR40106070` bis
31. Dezember 2026 und `NOR40279836` ab 1. Jänner 2027, § 502 `NOR40243637`; RIS, Fassung vom 4. beziehungsweise 7. Dezember 2026) und die Rechtsprechung stehen in
`ZPO/Verfahrensgang.lean`; hier kommt keine neue Rechtsquelle hinzu und keine Rechtsfolge, die dort nicht schon steht.

## Die drei Diagramme

* **`mahnDiagramm`** (`Verfahrensgang.mahnverfahren`, § 244 Abs 1 und 2): sieben Entscheidungsknoten in der Reihenfolge des Gesetzes (nicht nur Zahlung, Betrag über
  der Grenze, Zahlungsauftrag, Zurückweisung, Forderung nicht zahlbar, Ausland, Unschlüssigkeit) und acht Endknoten (die Ausgänge von `Mahnausgang`: Zahlungsbefehl, Zahlungsauftrag
  und sechs Gründe, aus denen kein Zahlungsbefehl ergeht). Jeder Entscheidungsknoten hat die Form ‚liegt das Hindernis vor?‘: ja verlässt den Baum, nein führt zum nächsten Knoten.
* **`berufungDiagramm`** (`Verfahrensgang.berufungsgrundZulaessig`, § 501 Abs 1 und 2 mit § 636 Abs 7): ob ein Berufungsgrund zulässig ist. Nichtigkeit und unrichtige rechtliche
  Beurteilung immer; die übrigen Gründe (etwa die Tatsachenrüge) nur, wenn eine Ausnahme des § 502 Abs 4 und 5 vorliegt oder der Streitgegenstand die Bagatellgrenze übersteigt (2 700 Euro
  für Entscheidungen erster Instanz bis 31. Dezember 2026, danach 3 500 Euro). Dazu der Beginn: das Urteil und die Berufungsfrist von vier Wochen (§ 464 Abs 1, gestrichelt).
* **`revisionDiagramm`** (`Verfahrensgang.revisionJedenfallsUnzulaessig`, § 502 Abs 2 und 3): ob die Revision jedenfalls unzulässig ist: nicht bei einer Ausnahme (Abs 4 und 5); sonst bei einem
  Entscheidungsgegenstand bis 5 000 Euro, und bis 30 000 Euro, wenn das Berufungsgericht die ordentliche Revision nicht für zulässig erklärt hat. ‚Nicht jedenfalls unzulässig‘ ist
  **gelb (offen)**, nie ‚zulässig‘: die Zulassung nach § 502 Abs 1 und § 508 Abs 3 ist nicht modelliert.

Alle Beschriftungen mit Beträgen kommen aus den Konstanten des Moduls (`grenzeMahnverfahren`, `grenzeRevision`, `grenzeBagatelleBis2026`, `grenzeBagatelleAb2027`, `fristTage`).

## Farben (diese Diagramme)

Grün: die Rechtsfolge tritt ein (Zahlungsbefehl, Berufungsgrund zulässig). Rot: die Norm schließt es aus (kein Zahlungsbefehl nach § 244 Abs 2, Berufungsgrund nicht zulässig, Revision
jedenfalls unzulässig). Gelb: offen. Grau: nicht geregelt oder nicht modelliert: ‚nicht nur Zahlung‘ und ‚über der Grenze‘ (Abs 1 regelt dazu nichts; ‚darf nicht erlassen werden‘ sagt nur Abs 2) und
der Zahlungsauftrag (§§ 555 bis 559).

## Befunde

* **Der Weg endet im Ergebnis (`mahnWeg_endet_im_ergebnis`, `berufungWeg_endet_im_ergebnis`, `revisionWeg_endet_im_ergebnis`):** Das letzte Element des Weges ist der Endknoten des Ergebnisses der
  Prüffunktion, für jeden Sachverhalt (jede `Mahnklage`, jeden Berufungsgrund, jedes Datum und jeden Streitgegenstand, jeden Entscheidungsgegenstand).
* **Jeder Weg ist ein Weg im Diagramm (`mahnWeg_folgt_kanten`, `berufungWeg_folgt_kanten`, `revisionWeg_folgt_kanten`):** Jedes Paar aufeinanderfolgender Knoten ist eine Kante.
* **Jeder Endknoten ist erreichbar (`mahn_endknoten_erreichbar`, `berufung_endknoten_erreichbar`, `revision_endknoten_erreichbar`):** Es gibt je Endknoten einen Sachverhalt, der dort endet.
* **Jeder Knoten ist ein Link (`mahn_verlinkt`, `berufung_verlinkt`, `revision_verlinkt`)** auf die Deklaration, die ihn rechnet, mit einem zweiten Link auf den Text im RIS.
* **Die Grenze von 30 000 Euro steht im Code (`revision_grenze_nicht_zugelassen`):** Über 5 000 Euro entscheidet bei fehlender Zulassung genau die Grenze `grenzeRevisionNichtZugelassen` (30 000 Euro, § 502 Abs 3), die das Diagramm
  nennt; im Modul `Verfahrensgang` steht sie nur als Zahl.
* **Die Berufungsfrist des Diagramms ist die des Moduls (`berufungsfrist_diagramm`):** Die Kante trägt `fristTage` Tage, und `fristEnde` addiert genau diese.

## Nicht modelliert

* Der Zahlungsauftrag (§§ 555 bis 559), die Zulassungsrevision (§ 508 Abs 3), die Revisionsfrist, Rekurse; alles, was `ZPO/Verfahrensgang.lean` nicht modelliert.
* Die Diagramme sind eine Darstellung, keine zweite Prüfung: Gerechnet wird in `Verfahrensgang`; die Wege hier folgen dem Fallunterschied dort und werden dagegen bewiesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Mahnverfahren (§ 244), zulässige Berufungsgründe (§ 501) und Revisionsgrenzen (§ 502) der ZPO als Diagramme mit Weg durch den Entscheidungsbaum und Links auf Code und RIS | `mahnWeg_endet_im_ergebnis`, `mahnWeg_antworten`, `berufungWeg_endet_im_ergebnis`, `revisionWeg_endet_im_ergebnis`, `revision_grenze_nicht_zugelassen`, `berufungsfrist_diagramm`

namespace AustrianLawLean.ZPO.DiagrammVerfahrensgang

open Grundlagen.Diagramm Grundlagen.DiagrammLinks Verfahrensgang

/-- Ein Knoten mit Link auf eine Deklaration von `Verfahrensgang` und auf die Bestimmung im RIS. -/
private def kn (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) (nor : String) : Knoten :=
  verweis { id := id, beschriftung := beschriftung, art := art } `AustrianLawLean.ZPO.Verfahrensgang decl nor

/-! ## Mahnverfahren (§ 244) -/

/-- Die Kennung des Endknotens zu einem Ausgang des Mahnverfahrens. -/
def Mahnausgang.knotenId : Mahnausgang → String
  | .zahlungsbefehl => "zahlungsbefehl"
  | .zahlungsauftrag => "zahlungsauftrag"
  | .keinZahlungsbefehl .nichtNurZahlung => "keinNurZahlung"
  | .keinZahlungsbefehl .ueberGrenze => "keinUeberGrenze"
  | .keinZahlungsbefehl .klageZurueckzuweisen => "keinZurueckzuweisen"
  | .keinZahlungsbefehl .forderungNichtZahlbar => "keinNichtZahlbar"
  | .keinZahlungsbefehl .ausland => "keinAusland"
  | .keinZahlungsbefehl .unschluessig => "keinUnschluessig"

/-- Das Diagramm des Mahnverfahrens (sieben Entscheidungsknoten, acht Endknoten, 14 Kanten), aus `Verfahrensgang.mahnverfahren`. -/
def mahnDiagramm : Diagramm where
  titel := "Zahlungsbefehl im Mahnverfahren (§ 244 ZPO)"
  richtung := .obenUnten
  knoten :=
    [ kn "nurZahlung" "Nicht ausschließlich Zahlung\neines Geldbetrags begehrt?\n(§ 244 Abs 1)" .anfang ``Verfahrensgang.mahnverfahren "NOR40106062",
      kn "grenze" s!"Geldbetrag über {euroText grenzeMahnverfahren}?\n(§ 244 Abs 1)" .zwischen ``Verfahrensgang.grenzeMahnverfahren "NOR40106062",
      kn "auftrag" "Zahlungsauftrag zu erlassen?\n(§§ 555 bis 559)" .zwischen ``Verfahrensgang.Mahnklage.zahlungsauftragVorrang "NOR40106062",
      kn "zurueck" "Klage zurückzuweisen?\n(§ 244 Abs 2 Z 1)" .zwischen ``Verfahrensgang.Mahnklage.zurueckzuweisen "NOR40106062",
      kn "zahlbar" "Forderung nicht klagbar, nicht fällig,\nvon Gegenleistung abhängig oder\nAufenthalt unbekannt?\n(§ 244 Abs 2 Z 2)" .zwischen ``Verfahrensgang.Mahnklage.nichtZahlbar "NOR40106062",
      kn "ausland" "Wohnsitz, Aufenthalt oder Sitz\ndes Beklagten im Ausland?\n(§ 244 Abs 2 Z 3)" .zwischen ``Verfahrensgang.Mahnklage.ausland "NOR40106062",
      kn "schluessig" "Klage unschlüssig?\n(§ 244 Abs 2 Z 4)" .zwischen ``Verfahrensgang.Mahnklage.unschluessig "NOR40106062",
      kn "zahlungsbefehl" "bedingter Zahlungsbefehl\n(ohne Verhandlung)" .erfuellt ``Verfahrensgang.Mahnausgang.zahlungsbefehl "NOR40106062",
      kn "zahlungsauftrag" "Zahlungsauftrag\n(nicht modelliert)" .ende ``Verfahrensgang.Mahnausgang.zahlungsauftrag "NOR40106062",
      kn "keinNurZahlung" "kein Zahlungsbefehl:\nnicht nur Zahlung" .ende ``Verfahrensgang.Hindernis.nichtNurZahlung "NOR40106062",
      kn "keinUeberGrenze" "kein Zahlungsbefehl:\nüber der Grenze" .ende ``Verfahrensgang.Hindernis.ueberGrenze "NOR40106062",
      kn "keinZurueckzuweisen" "kein Zahlungsbefehl:\nKlage zurückzuweisen" .verletzt ``Verfahrensgang.Hindernis.klageZurueckzuweisen "NOR40106062",
      kn "keinNichtZahlbar" "kein Zahlungsbefehl:\nForderung nicht zahlbar" .verletzt ``Verfahrensgang.Hindernis.forderungNichtZahlbar "NOR40106062",
      kn "keinAusland" "kein Zahlungsbefehl:\nAusland" .verletzt ``Verfahrensgang.Hindernis.ausland "NOR40106062",
      kn "keinUnschluessig" "kein Zahlungsbefehl:\nKlage unschlüssig" .verletzt ``Verfahrensgang.Hindernis.unschluessig "NOR40106062" ]
  kanten :=
    [ { von := "nurZahlung", nach := "keinNurZahlung", beschriftung := "ja" },
      { von := "nurZahlung", nach := "grenze", beschriftung := "nein" },
      { von := "grenze", nach := "keinUeberGrenze", beschriftung := "ja" },
      { von := "grenze", nach := "auftrag", beschriftung := "nein" },
      { von := "auftrag", nach := "zahlungsauftrag", beschriftung := "ja" },
      { von := "auftrag", nach := "zurueck", beschriftung := "nein" },
      { von := "zurueck", nach := "keinZurueckzuweisen", beschriftung := "ja" },
      { von := "zurueck", nach := "zahlbar", beschriftung := "nein" },
      { von := "zahlbar", nach := "keinNichtZahlbar", beschriftung := "ja" },
      { von := "zahlbar", nach := "ausland", beschriftung := "nein" },
      { von := "ausland", nach := "keinAusland", beschriftung := "ja" },
      { von := "ausland", nach := "schluessig", beschriftung := "nein" },
      { von := "schluessig", nach := "keinUnschluessig", beschriftung := "ja" },
      { von := "schluessig", nach := "zahlungsbefehl", beschriftung := "nein" } ]

/-- Der Weg durch `mahnDiagramm` für eine Klage: die Kennungen der Knoten, in der Reihenfolge der Prüfung. Er folgt dem Fallunterschied von `Verfahrensgang.mahnverfahren`. -/
def mahnWeg (k : Mahnklage) : List String :=
  if !k.nurZahlung then ["nurZahlung", "keinNurZahlung"]
  else if grenzeMahnverfahren < k.betrag then ["nurZahlung", "grenze", "keinUeberGrenze"]
  else if k.zahlungsauftragVorrang then ["nurZahlung", "grenze", "auftrag", "zahlungsauftrag"]
  else if k.zurueckzuweisen then ["nurZahlung", "grenze", "auftrag", "zurueck", "keinZurueckzuweisen"]
  else if k.nichtZahlbar then ["nurZahlung", "grenze", "auftrag", "zurueck", "zahlbar", "keinNichtZahlbar"]
  else if k.ausland then ["nurZahlung", "grenze", "auftrag", "zurueck", "zahlbar", "ausland", "keinAusland"]
  else if k.unschluessig then ["nurZahlung", "grenze", "auftrag", "zurueck", "zahlbar", "ausland", "schluessig", "keinUnschluessig"]
  else ["nurZahlung", "grenze", "auftrag", "zurueck", "zahlbar", "ausland", "schluessig", "zahlungsbefehl"]

/-- **Satz (der Weg endet im Ergebnis):** Das letzte Element von `mahnWeg k` ist der Endknoten des Ausgangs von `mahnverfahren k`, für jede Klage. -/
theorem mahnWeg_endet_im_ergebnis (k : Mahnklage) :
    (mahnWeg k).getLast? = some (Mahnausgang.knotenId (mahnverfahren k)) := by
  unfold mahnWeg mahnverfahren
  split <;> try rfl
  all_goals (split <;> try rfl)
  all_goals (split <;> try rfl)
  all_goals (split <;> try rfl)
  all_goals (split <;> try rfl)
  all_goals (split <;> try rfl)
  all_goals (split <;> rfl)

/-- **Satz (der Weg ist ein Weg im Diagramm):** Für jede Klage ist jedes aufeinanderfolgende Paar von `mahnWeg k` eine Kante von `mahnDiagramm`. -/
theorem mahnWeg_folgt_kanten (k : Mahnklage) : folgtKanten mahnDiagramm (mahnWeg k) = true := by
  unfold mahnWeg
  split <;> try decide
  all_goals (split <;> try decide)
  all_goals (split <;> try decide)
  all_goals (split <;> try decide)
  all_goals (split <;> try decide)
  all_goals (split <;> try decide)
  all_goals (split <;> decide)

/-- Die Antworten auf die Fragen der Knoten entlang des Weges, aus den Bedingungen der Funktion: ‚ja‘ heißt, das Hindernis liegt vor (und der Baum wird verlassen), ‚nein‘ führt zum nächsten Knoten. -/
def mahnAntworten (k : Mahnklage) : List String :=
  bisErstesJa [!k.nurZahlung, decide (grenzeMahnverfahren < k.betrag), k.zahlungsauftragVorrang, k.zurueckzuweisen, k.nichtZahlbar, k.ausland, k.unschluessig]

/-- **Satz (‚ja‘ und ‚nein‘ stehen an der richtigen Kante):** Die Beschriftungen ‚ja‘ und ‚nein‘ der Kanten auf dem Weg, aus dem Diagramm gelesen, sind genau die Antworten auf die Prüfungen der Funktion
    (`mahnAntworten`): Wer das Hindernis erfüllt, nimmt die ‚ja‘-Kante. Vertauscht jemand ‚ja‘ und ‚nein‘ an einer Kante, bricht der Satz. Der Text der Frage im Knoten ist nicht gebunden (nur über den Link zur Prüfung). -/
theorem mahnWeg_antworten (k : Mahnklage) : antwortenAufWeg mahnDiagramm (mahnWeg k) = mahnAntworten k := by
  unfold mahnWeg mahnAntworten
  by_cases hb : grenzeMahnverfahren < k.betrag
  · rw [decide_eq_true hb]
    split <;> simp_all [bisErstesJa] <;> decide
  · rw [decide_eq_false hb]
    split
    all_goals (try split)
    all_goals (try split)
    all_goals (try split)
    all_goals (try split)
    all_goals (try split)
    all_goals (simp_all [bisErstesJa] <;> decide)

/-- Jedes Ergebnis des Mahnverfahrens hat einen Endknoten im Diagramm. -/
theorem mahnausgang_endknoten (a : Mahnausgang) : Mahnausgang.knotenId a ∈ mahnDiagramm.endknoten.map (·.id) := by
  cases a with
  | keinZahlungsbefehl h => cases h <;> decide
  | _ => decide

/-- Acht Klagen, eine je Endknoten (Abwandlungen einer Klage auf 1 000 Euro, die alle Hindernisse vermeidet). -/
def mahnBelege : List Mahnklage :=
  [ { betrag := 100000 },
    { betrag := 100000, zahlungsauftragVorrang := true },
    { betrag := 100000, nurZahlung := false },
    { betrag := 7500001 },
    { betrag := 100000, zurueckzuweisen := true },
    { betrag := 100000, nichtZahlbar := true },
    { betrag := 100000, ausland := true },
    { betrag := 100000, unschluessig := true } ]

/-- **Jeder Endknoten ist erreichbar:** Die acht Klagen von `mahnBelege` enden in den acht verschiedenen Endknoten des Diagramms. -/
theorem mahn_endknoten_erreichbar :
    mahnBelege.map (fun k => (mahnWeg k).getLast?) = (mahnDiagramm.endknoten.map (·.id)).map some := by decide

/-- **Satz (jeder Knoten ist ein Link):** Jeder Knoten von `mahnDiagramm` hat einen Link (auf die Deklaration), und kein Knoten ist ohne Link. -/
theorem mahn_verlinkt : alleKnotenVerlinkt mahnDiagramm = true := by decide

/-- Das Diagramm mit dem Weg einer Klage: die Knoten auf dem Weg sind markiert. -/
def mahnDiagrammMit (k : Mahnklage) : Diagramm := markiere mahnDiagramm (mahnWeg k)

/-- **Das Diagramm in Zahlen:** 15 Knoten (sieben Entscheidungen, acht Endknoten), 14 Kanten; die DOT-Datei hat 6 + 15 + 14 = 35 Zeilen. -/
theorem mahnDiagramm_zaehlen :
    mahnDiagramm.knoten.length = 15 ∧ mahnDiagramm.endknoten.length = 8 ∧ mahnDiagramm.kanten.length = 14 ∧
    mahnDiagramm.zeilen.length = 35 := by decide +kernel

/-- Das Diagramm ist wohlgeformt: eindeutige Kennungen, alle Kanten verbinden vorhandene Knoten. -/
theorem mahnDiagramm_wohlgeformt : mahnDiagramm.Wohlgeformt := by decide

/-- Das Diagramm zu einer Klage über 5 000 Euro, die nur auf Zahlung gerichtet ist und kein Hindernis hat: Der Weg endet beim Zahlungsbefehl. -/
def mahnBeispiel : Mahnklage := { betrag := 500000 }

/-- **Der Beispielweg:** Weg und Ausgang sind der Zahlungsbefehl. -/
theorem mahnBeispiel_weg :
    mahnWeg mahnBeispiel = ["nurZahlung", "grenze", "auftrag", "zurueck", "zahlbar", "ausland", "schluessig", "zahlungsbefehl"] ∧
    mahnverfahren mahnBeispiel = .zahlungsbefehl := by decide

/-! ## Berufungsgründe (§ 501) -/

/-- Datum als Text: `31. 12. 2026`. -/
private def datumText (d : Datum) : String := s!"{d.tag}. {d.monat}. {d.jahr}"

/-- Die Dauer der Berufungsfrist als Text, aus `fristTage`: vier Wochen als `28 Tagen` (‚Berufung binnen 28 Tagen‘). -/
def berufungsfristText : String := s!"{fristTage} Tagen"

/-- Das Diagramm der Berufungsgründe (sechs Knoten: der Anfang, drei Entscheidungen und zwei Endknoten; sieben Kanten), aus `berufungsgrundZulaessig` mit dem Beginn der Berufungsfrist. -/
def berufungDiagramm : Diagramm where
  titel := "Zulässige Berufungsgründe (§ 501 ZPO)"
  richtung := .obenUnten
  knoten :=
    [ kn "urteil" "Urteil erster Instanz\nzugestellt (§ 464 Abs 2)" .anfang ``Verfahrensgang.berufungsfristBeginn "NOR12039811",
      kn "grund" "Berufungsgrund?\n(§ 501 Abs 1)" .zwischen ``Verfahrensgang.Berufungsgrund "NOR40106070",
      kn "bAusnahme" "Streitigkeit nach § 502 Abs 4 und 5?\n(§ 501 Abs 2)" .zwischen ``Verfahrensgang.berufungsgrundZulaessig "NOR40106070",
      kn "bGrenze"
        s!"Streitgegenstand über der Grenze?\n{euroText grenzeBagatelleBis2026} (Entscheidung bis {datumText letzterTagAlteBagatellgrenze}),\nsonst {euroText grenzeBagatelleAb2027} (§ 636 Abs 7)"
        .zwischen ``Verfahrensgang.grenzeBagatelle "NOR40279836",
      kn "bZulaessig" "Berufungsgrund zulässig" .erfuellt ``Verfahrensgang.berufungsgrundZulaessig "NOR40106070",
      kn "bUnzulaessig" "Berufungsgrund nicht zulässig\n(nur Nichtigkeit und rechtliche Beurteilung)" .verletzt ``Verfahrensgang.bagatelle_nur_nichtigkeit_und_recht "NOR40106070" ]
  kanten :=
    [ { von := "urteil", nach := "grund", beschriftung := s!"Berufung binnen {berufungsfristText}\n(§ 464 Abs 1)", frist := true },
      { von := "grund", nach := "bZulaessig", beschriftung := "Nichtigkeit oder unrichtige\nrechtliche Beurteilung" },
      { von := "grund", nach := "bAusnahme", beschriftung := "übrige Gründe\n(etwa Tatsachenrüge)" },
      { von := "bAusnahme", nach := "bZulaessig", beschriftung := "ja" },
      { von := "bAusnahme", nach := "bGrenze", beschriftung := "nein" },
      { von := "bGrenze", nach := "bZulaessig", beschriftung := "ja" },
      { von := "bGrenze", nach := "bUnzulaessig", beschriftung := "nein" } ]

/-- Der Weg durch `berufungDiagramm` für einen Berufungsgrund (ohne den Anfang `urteil`, der für jeden gleich ist). -/
def berufungWeg (grund : Berufungsgrund) (entscheidung : Datum) (streitgegenstand : Nat) (ausnahme502 : Bool) : List String :=
  match grund with
  | .nichtigkeit => ["urteil", "grund", "bZulaessig"]
  | .unrichtigeRechtlicheBeurteilung => ["urteil", "grund", "bZulaessig"]
  | .uebrige =>
    if ausnahme502 then ["urteil", "grund", "bAusnahme", "bZulaessig"]
    else if grenzeBagatelle entscheidung < streitgegenstand then ["urteil", "grund", "bAusnahme", "bGrenze", "bZulaessig"]
    else ["urteil", "grund", "bAusnahme", "bGrenze", "bUnzulaessig"]

/-- **Satz (der Weg endet im Ergebnis):** Der Weg endet in `bZulaessig` genau dann, wenn `berufungsgrundZulaessig` wahr ist, sonst in `bUnzulaessig`; für jeden Berufungsgrund,
    jedes Datum der Entscheidung und jeden Streitgegenstand. -/
theorem berufungWeg_endet_im_ergebnis (grund : Berufungsgrund) (d : Datum) (g : Nat) (a : Bool) :
    (berufungWeg grund d g a).getLast? =
      some (if berufungsgrundZulaessig d g a grund = true then "bZulaessig" else "bUnzulaessig") := by
  cases grund <;> simp only [berufungWeg, berufungsgrundZulaessig] <;> try rfl
  cases a <;> simp <;> split <;> simp_all

/-- Die Antworten auf die Fragen entlang des Weges (die übrigen Beschriftungen, etwa die Gründe, sind keine Antworten): nur bei den übrigen Gründen wird die Ausnahme und dann die Grenze gefragt. -/
def berufungAntworten (grund : Berufungsgrund) (entscheidung : Datum) (streitgegenstand : Nat) (ausnahme502 : Bool) : List String :=
  match grund with
  | .uebrige => bisErstesJa [ausnahme502, decide (grenzeBagatelle entscheidung < streitgegenstand)]
  | _ => []

/-- **Satz (‚ja‘ und ‚nein‘ stehen an der richtigen Kante):** Die ‚ja‘ und ‚nein‘ der Kanten auf dem Weg sind die Antworten auf die Bedingungen von `berufungsgrundZulaessig` (Ausnahme, Grenze). -/
theorem berufungWeg_antworten (grund : Berufungsgrund) (d : Datum) (g : Nat) (a : Bool) :
    antwortenAufWeg berufungDiagramm (berufungWeg grund d g a) = berufungAntworten grund d g a := by
  cases grund <;> simp only [berufungWeg, berufungAntworten] <;> try decide
  cases a <;> by_cases h : grenzeBagatelle d < g <;> simp [h, bisErstesJa] <;> decide

/-- **Satz (der Weg ist ein Weg im Diagramm):** Jedes Paar aufeinanderfolgender Knoten von `berufungWeg` ist eine Kante von `berufungDiagramm`. -/
theorem berufungWeg_folgt_kanten (grund : Berufungsgrund) (d : Datum) (g : Nat) (a : Bool) :
    folgtKanten berufungDiagramm (berufungWeg grund d g a) = true := by
  cases grund <;> simp only [berufungWeg] <;> try decide
  split <;> try decide
  split <;> decide

/-- Drei Fälle, einer je Endknoten, und der Anfang: Nichtigkeit (zulässig), Tatsachenrüge unter der Grenze (nicht zulässig) und über der Grenze (zulässig). -/
theorem berufung_endknoten_erreichbar :
    (berufungWeg .nichtigkeit ⟨2026, 12, 31⟩ 100000 false).getLast? = some "bZulaessig" ∧
    (berufungWeg .uebrige ⟨2026, 12, 31⟩ 100000 false).getLast? = some "bUnzulaessig" ∧
    (berufungWeg .uebrige ⟨2026, 12, 31⟩ 300000 false).getLast? = some "bZulaessig" ∧
    (berufungWeg .uebrige ⟨2027, 1, 1⟩ 300000 false).getLast? = some "bUnzulaessig" ∧
    berufungDiagramm.endknoten.map (·.id) = ["bZulaessig", "bUnzulaessig"] := by decide

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem berufung_verlinkt : alleKnotenVerlinkt berufungDiagramm = true := by decide

/-- Das Diagramm ist wohlgeformt. -/
theorem berufungDiagramm_wohlgeformt : berufungDiagramm.Wohlgeformt := by decide

/-- **Das Diagramm in Zahlen:** sechs Knoten (zwei Endknoten), sieben Kanten; die DOT-Datei hat 6 + 6 + 7 = 19 Zeilen. -/
theorem berufungDiagramm_zaehlen :
    berufungDiagramm.knoten.length = 6 ∧ berufungDiagramm.endknoten.length = 2 ∧ berufungDiagramm.kanten.length = 7 ∧
    berufungDiagramm.zeilen.length = 19 := by decide +kernel

/-- **Satz (die Berufungsfrist des Diagramms ist die des Moduls):** Die Kante vom Urteil zur Berufung trägt `fristTage` Tage, und `fristEnde` addiert genau diese Tage; in
    Tagen sind das vier Wochen. -/
theorem berufungsfrist_diagramm :
    berufungsfristText = "28 Tagen" ∧ fristTage = 4 * 7 ∧ (∀ beginn, fristEnde beginn = beginn + fristTage) ∧
    berufungDiagramm.kanten.any (fun e => e.frist && e.beschriftung.startsWith s!"Berufung binnen {fristTage} Tagen") = true := by
  refine ⟨by decide, by decide, fun _ => rfl, by decide +kernel⟩

/-- Das Diagramm zum Beispiel: Tatsachenrüge in einer Entscheidung vom 1. 12. 2026 bei 3 000 Euro Streitgegenstand: zulässig. -/
def berufungBeispiel : Diagramm := markiere berufungDiagramm (berufungWeg .uebrige ⟨2026, 12, 1⟩ 300000 false)

/-! ## Revision (§ 502) -/

/-- Die Grenze des § 502 Abs 3 für die nicht zugelassene ordentliche Revision: 30 000 Euro in Cent (`Verfahrensgang.revisionJedenfallsUnzulaessig` schreibt sie als Zahl). -/
def grenzeRevisionNichtZugelassen : Nat := 3000000

/-- **Satz (die Grenze von 30 000 Euro steht im Code):** Ist keine Ausnahme anzuwenden und der Entscheidungsgegenstand über 5 000 Euro, ist die nicht zugelassene
    Revision genau dann jedenfalls unzulässig, wenn der Gegenstand höchstens `grenzeRevisionNichtZugelassen` beträgt; ist sie zugelassen, nie. -/
theorem revision_grenze_nicht_zugelassen (g : Nat) (h : grenzeRevision < g) :
    revisionJedenfallsUnzulaessig g true false = decide (g ≤ grenzeRevisionNichtZugelassen) ∧
    revisionJedenfallsUnzulaessig g false false = false := by
  have h' : ¬ g ≤ 500000 := by unfold grenzeRevision at h; omega
  simp [revisionJedenfallsUnzulaessig, grenzeRevision, grenzeRevisionNichtZugelassen, h']
  rfl

/-- Das Diagramm der Revision (fünf Knoten: drei Entscheidungsknoten, der erste zugleich der Anfang, und zwei Endknoten; sechs Kanten), aus `revisionJedenfallsUnzulaessig`. -/
def revisionDiagramm : Diagramm where
  titel := "Revision jedenfalls unzulässig? (§ 502 Abs 2 und 3 ZPO)"
  richtung := .obenUnten
  knoten :=
    [ kn "rAusnahme" "Streitigkeit nach § 502 Abs 4 und 5?\n(Abs 2 und 3 gelten dann nicht)" .anfang ``Verfahrensgang.revisionJedenfallsUnzulaessig "NOR40243637",
      kn "rGrenze" s!"Entscheidungsgegenstand höchstens\n{euroText grenzeRevision}? (§ 502 Abs 2)" .zwischen ``Verfahrensgang.grenzeRevision "NOR40243637",
      -- die Grenze von 30 000 Euro steht in diesem Modul (`grenzeRevisionNichtZugelassen`), nicht in `Verfahrensgang`
      verweis { id := "rZulassung", art := .zwischen
                beschriftung := s!"Revision vom Berufungsgericht nicht zugelassen\nund Gegenstand höchstens {euroText grenzeRevisionNichtZugelassen}?\n(§ 502 Abs 3)" }
        `AustrianLawLean.ZPO.DiagrammVerfahrensgang ``grenzeRevisionNichtZugelassen "NOR40243637",
      kn "rUnzulaessig" "Revision jedenfalls unzulässig" .verletzt ``Verfahrensgang.revision_unter_5000_nie "NOR40243637",
      kn "rOffen" "nicht jedenfalls unzulässig\n(Zulassung nicht modelliert)" .offen ``Verfahrensgang.revisionJedenfallsUnzulaessig "NOR40243637" ]
  kanten :=
    [ { von := "rAusnahme", nach := "rOffen", beschriftung := "ja" },
      { von := "rAusnahme", nach := "rGrenze", beschriftung := "nein" },
      { von := "rGrenze", nach := "rUnzulaessig", beschriftung := "ja" },
      { von := "rGrenze", nach := "rZulassung", beschriftung := "nein" },
      { von := "rZulassung", nach := "rUnzulaessig", beschriftung := "ja" },
      { von := "rZulassung", nach := "rOffen", beschriftung := "nein" } ]

/-- Der Weg durch `revisionDiagramm`. -/
def revisionWeg (g : Nat) (nichtZugelassen ausnahme : Bool) : List String :=
  if ausnahme then ["rAusnahme", "rOffen"]
  else if g ≤ grenzeRevision then ["rAusnahme", "rGrenze", "rUnzulaessig"]
  else if nichtZugelassen && g ≤ grenzeRevisionNichtZugelassen then ["rAusnahme", "rGrenze", "rZulassung", "rUnzulaessig"]
  else ["rAusnahme", "rGrenze", "rZulassung", "rOffen"]

/-- **Satz (der Weg endet im Ergebnis):** Der Weg endet in `rUnzulaessig` genau dann, wenn `revisionJedenfallsUnzulaessig` wahr ist, sonst in `rOffen`; für jeden Gegenstand. -/
theorem revisionWeg_endet_im_ergebnis (g : Nat) (nz a : Bool) :
    (revisionWeg g nz a).getLast? =
      some (if revisionJedenfallsUnzulaessig g nz a = true then "rUnzulaessig" else "rOffen") := by
  unfold revisionWeg revisionJedenfallsUnzulaessig grenzeRevisionNichtZugelassen grenzeRevision
  by_cases h1 : g ≤ 500000 <;> by_cases h2 : g ≤ 3000000 <;> cases a <;> cases nz <;> simp [h1, h2]

/-- Die Antworten auf die Fragen der Knoten entlang des Weges: Ausnahme, Grenze von 5 000 Euro, nicht zugelassen und Grenze von 30 000 Euro. -/
def revisionAntworten (g : Nat) (nichtZugelassen ausnahme : Bool) : List String :=
  bisErstesJa [ausnahme, decide (g ≤ grenzeRevision), nichtZugelassen && decide (g ≤ grenzeRevisionNichtZugelassen)]

/-- **Satz (‚ja‘ und ‚nein‘ stehen an der richtigen Kante):** Die ‚ja‘ und ‚nein‘ der Kanten auf dem Weg sind die Antworten auf die Bedingungen von `revisionJedenfallsUnzulaessig`. -/
theorem revisionWeg_antworten (g : Nat) (nz a : Bool) :
    antwortenAufWeg revisionDiagramm (revisionWeg g nz a) = revisionAntworten g nz a := by
  unfold revisionWeg revisionAntworten
  cases a <;> cases nz <;> by_cases h2 : g ≤ grenzeRevision <;> by_cases h3 : g ≤ grenzeRevisionNichtZugelassen <;> simp [h2, h3, bisErstesJa] <;> decide

/-- **Satz (der Weg ist ein Weg im Diagramm).** -/
theorem revisionWeg_folgt_kanten (g : Nat) (nz a : Bool) : folgtKanten revisionDiagramm (revisionWeg g nz a) = true := by
  unfold revisionWeg
  split <;> try decide
  split <;> try decide
  split <;> decide

/-- **Jeder Endknoten ist erreichbar.** -/
theorem revision_endknoten_erreichbar :
    (revisionWeg 400000 false false).getLast? = some "rUnzulaessig" ∧
    (revisionWeg 2000000 true false).getLast? = some "rUnzulaessig" ∧
    (revisionWeg 2000000 false false).getLast? = some "rOffen" ∧
    (revisionWeg 100 false true).getLast? = some "rOffen" ∧
    revisionDiagramm.endknoten.map (·.id) = ["rUnzulaessig", "rOffen"] := by decide

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem revision_verlinkt : alleKnotenVerlinkt revisionDiagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem revisionDiagramm_wohlgeformt : revisionDiagramm.Wohlgeformt := by decide

/-- **Das Diagramm in Zahlen:** fünf Knoten (zwei Endknoten), sechs Kanten; die DOT-Datei hat 6 + 5 + 6 = 17 Zeilen. -/
theorem revisionDiagramm_zaehlen :
    revisionDiagramm.knoten.length = 5 ∧ revisionDiagramm.endknoten.length = 2 ∧ revisionDiagramm.kanten.length = 6 ∧
    revisionDiagramm.zeilen.length = 17 := by decide +kernel

/-- Das Diagramm zum Beispiel: Entscheidungsgegenstand 20 000 Euro, Revision nicht zugelassen: jedenfalls unzulässig. -/
def revisionBeispiel : Diagramm := markiere revisionDiagramm (revisionWeg 2000000 true false)

end AustrianLawLean.ZPO.DiagrammVerfahrensgang
