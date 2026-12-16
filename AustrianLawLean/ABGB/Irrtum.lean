import AustrianLawLean.Grundlagen.Wertung

/-!
# Irrtum: Inhalt der Erklärung, Nebenumstand und Person (§§ 871, 872, 873 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 871 (`NOR12018594`), § 872 (`NOR12018595`), § 873 (`NOR12018596`).

Zitate:
* **§ 871 ABGB:** „(1) War ein Teil über den Inhalt der von ihm abgegebenen oder dem anderen zugegangenen Erklärung in einem Irrtum befangen, der die Hauptsache oder eine wesentliche Beschaffenheit derselben betrifft, worauf die Absicht vorzüglich gerichtet und erklärt wurde, so entsteht für ihn keine Verbindlichkeit, falls der Irrtum durch den anderen veranlaßt war, oder diesem aus den Umständen offenbar auffallen mußte oder noch rechtzeitig aufgeklärt wurde. (2) Ein Irrtum eines Teiles über einen Umstand, über den ihn der andere nach geltenden Rechtsvorschriften aufzuklären gehabt hätte, gilt immer als Irrtum über den Inhalt des Vertrages und nicht bloß als solcher über den Bewegungsgrund oder den Endzweck (§ 901).“
* **§ 872 ABGB:** „Betrifft aber der Irrthum weder die Hauptsache, noch eine wesentliche Beschaffenheit derselben, sondern einen Nebenumstand; so bleibt der Vertrag, in so fern beyde Theile in den Hauptgegenstand gewilliget, und den Nebenumstand nicht als vorzügliche Absicht erkläret haben, noch immer gültig: allein dem Irregeführten ist von dem Urheber des Irrthumes die angemessene Vergütung zu leisten.“
* **§ 873 ABGB:** „Eben diese Grundsätze sind auch auf den Irrthum in der Person desjenigen, welchem ein Versprechen gemacht worden ist, anzuwenden; in so fern ohne den Irrthum der Vertrag entweder gar nicht, oder doch nicht auf solche Art errichtet worden wäre. Als Irrtum in der Person gilt jedenfalls der Irrtum über das Vorhandensein einer erforderlichen verwaltungsrechtlichen Befugnis zur Erbringung der Leistung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §871"` (334 Treffer, die ersten zehn mit Text gelesen), `"ABGB §872"` (59 Treffer, die ersten zehn gelesen), `"ABGB §873"` (10 Treffer, alle zehn gelesen). Nicht abgefragt: die weiteren 324 und 49 Treffer, VwGH und VfGH.
* **§ 871, OGH RS0014933** (`ECLI:AT:OGH0002:1981:RS0014933`, 4 Entscheidungen, zuletzt 2026): »Ohne Kausalität des allfälligen Irrtums für das Rechtsgeschäft gibt es keine Irrtumsanfechtung.« Siehe Spannungen.
* **§ 871, OGH RS0082957** (`ECLI:AT:OGH0002:1975:RS0082957`, 35 Entscheidungen): »Ein Irrtum ist dann wesentlich, wenn der Erklärende ohne ihn das Geschäft nicht abgeschlossen hätte, wogegen ein unwesentlicher Irrtum vorliegt, wenn das Geschäft mit anderem Inhalt abgeschlossen worden wäre«. Das Modell nimmt die Wesentlichkeit als Wertung `wesentlich`; die Kausalitätsprüfung der Rechtsprechung überschneidet sich mit ihr (nicht untersucht).
* **§ 871, OGH RS0016253** (`ECLI:AT:OGH0002:1957:RS0016253`, 27 Entscheidungen) und **RS0016243** (`ECLI:AT:OGH0002:1983:RS0016243`, 7 Entscheidungen): Das Anfechtungsrecht müsse gerichtlich geltend gemacht werden, doch könne dies auch durch Einrede oder Leistungsklage geschehen; die erfolgreiche Anfechtung beseitige das Rechtsgeschäft »mit Wirkung ex tunc«. Der Wortlaut sagt „so entsteht für ihn keine Verbindlichkeit“; die Frage, ob der Vertrag zunächst gilt und angefochten werden muss, ist nicht modelliert (siehe Spannungen, Aufzählung).
* **§ 871, OGH RS0014900** (`ECLI:AT:OGH0002:1964:RS0014900`, 20 Entscheidungen): Der Verzicht auf Gewährleistung schließe die Anfechtung wegen Irrtums nicht aus; dem Geschäftsherrn sei die Irreführung durch eine Person zuzurechnen, die für ihn bei der Vorbereitung des Geschäftes tätig geworden ist. **RS0016200** (`ECLI:AT:OGH0002:1971:RS0016200`, 49 Entscheidungen): Wer sich bei Vertragsverhandlungen eines Gehilfen bedient, hafte für einen von diesem veranlassten Irrtum wie für einen selbst veranlassten. Im Modell ist `veranlasstDurchAnderen` eine Tatsache; die Zurechnung ist nicht modelliert.
* **§ 871, OGH RS0014932** (`ECLI:AT:OGH0002:1981:RS0014932`, 3 Entscheidungen): Die Regelung der Irrtumsanfechtung sei neben der Gewährleistung »abschließend«; der Einwand des Fehlens der Geschäftsgrundlage könne nicht auf Umstände gestützt werden, die zur Irrtumsanfechtung berechtigt hätten. Nicht modelliert.
* **§ 871, OGH RS0111957, RS0127170, RS0032529** (je gelesen): Wissenserklärung des Arbeitgebers (RS0111957), öffentliche Äußerungen nach § 922 (RS0127170), Irrtum bei Vergleichen (RS0032529). Nicht modelliert.
* **§ 872, OGH RS0016237** (`ECLI:AT:OGH0002:1978:RS0016237`, 32 Entscheidungen, zuletzt 2023): »Vertragsanpassung ist nur bei einem unwesentlichen Irrtum und nur dann möglich, wenn der Gegner im Zeitpunkt des Kontrahierens hypothetisch den Willen gehabt hätte, gegebenenfalls auch zu den Bedingungen, die der andere Teil nunmehr durchzusetzen bestrebt ist, abzuschließen.« Siehe Spannungen.
* **§ 872, OGH RS0016260** (`ECLI:AT:OGH0002:1975:RS0016260`, 16 Entscheidungen, zuletzt 2024): Die Vertragsänderung bestehe »nicht einfach im Unterschied zwischen der vereinbarten und dem wirklichen Wert der Leistung«; der vereinbarte Preis müsse sich zum geminderten Preis so verhalten, wie der Wert der Sache ohne Mangel zum Wert der Sache mit Mangel. **RS0014772** (`ECLI:AT:OGH0002:1980:RS0014772`, 20 Entscheidungen) und **RS0107864** (`ECLI:AT:OGH0002:1997:RS0107864`, 7 Entscheidungen) nennen dies die ‚relative Berechnungsmethode‘. Das Modell hat `verguetungRelativCent` und zum Vergleich `verguetungDifferenzCent`.
* **§ 872, OGH RS0014770** (`ECLI:AT:OGH0002:1953:RS0014770`, 32 Entscheidungen): Bei einem nach § 871 beachtlichen wesentlichen Irrtum habe der Irregeführte die Wahl, den Irrtum wie einen unwesentlichen zu behandeln und eine angemessene Vergütung zu verlangen. Das Modell führt die Wahl nicht; `nichtErfasst` heißt hier nur, dass der Wortlaut des § 872 nicht passt.
* **§ 872, OGH RS0014790, RS0014792, RS0014750, RS0016270, RS0016262** (je gelesen): listige Irreführung verlangt Vorsatz (RS0014790), Beweislast (RS0014792, RS0016262), Schadenersatz neben der Vertragsanpassung (RS0014750), Verbesserung als Vertragsanpassung (RS0016270). Nicht modelliert; zu § 874 siehe `ListFurcht`.
* **§ 873, OGH RS0108050** (`ECLI:AT:OGH0002:1997:RS0108050`, 1 Entscheidung): »Auch ein Irrtum in der Person nach § 873 Satz 2 ABGB macht ein Geschäft nur dann anfechtbar, wenn unter anderem die Voraussetzungen des § 871 ABGB vorliegen.« Das stützt die Lesart, dass § 873 die Voraussetzungen des § 871 nicht ersetzt; das Modell liefert in `Personenirrtum.beachtlich` nur die Wertung der Kausalität und führt § 871 getrennt.
* **§ 873, OGH RS0016261** (`ECLI:AT:OGH0002:1960:RS0016261`, 5 Entscheidungen, zuletzt 2011) und **RS0025335** (1 Entscheidung, 1956): Der Irrtum über Eigenschaften des Vertragsgegners berechtige nur zur Anfechtung, wenn es sich um wesentliche Eigenschaften handelt oder um Eigenschaften, die vom Irrenden zu wesentlichen erhoben wurden; der Irrtum über die Person »muß kein wesentlicher sein«. Nicht modelliert.
* **§ 873, OGH RS0016264, RS0016266, RS0016268, RS0016269, RS0029700, RS0016222, RS0016190** (je gelesen): Vertrauenswürdigkeit und Kreditfähigkeit des Vertragspartners (RS0016264, RS0016266), fremde Sache (RS0016268), Vergleich (RS0016269), Vermittlungsprovision (RS0029700), Redintegration (RS0016222), Gebrauchtwagen (RS0016190). Nicht modelliert.

## Spannungen

* Die Rechtsprechung spricht von Irrtumsanfechtung und von Wirkung „ex tunc“ nach erfolgreicher Anfechtung (RS0016253, RS0016243); der Wortlaut des § 871 sagt „so entsteht für ihn keine Verbindlichkeit“. Das Modell führt den Ausgang `keineVerbindlichkeit` und lässt offen, ob dies Nichtigkeit von Anfang an oder Anfechtbarkeit heißt; die Anfechtungsfrist des § 1487 (RS0016253) ist nicht modelliert.
* § 871 Abs 2 sagt, der Irrtum gelte „immer als Irrtum über den Inhalt des Vertrages und nicht bloß als solcher über den Bewegungsgrund oder den Endzweck“. Ob damit auch die Wesentlichkeit (Hauptsache oder wesentliche Beschaffenheit) ersetzt ist, sagt er nicht; beide Lesarten sind als `LesartAbs2` geführt (`lesarten_abs2_weichen_nur_ab`, `lesarten_abs2_beispiel`). Rechtsprechung zu dieser Frage wurde unter den gelesenen Rechtssätzen nicht gefunden.
* § 873 Satz 1 verlangt, dass „ohne den Irrthum der Vertrag entweder gar nicht, oder doch nicht auf solche Art errichtet worden wäre“; das Modell führt dies als Wertung `vertragSonstNicht`.
* **§ 871: Ursächlichkeit des Irrtums für das Rechtsgeschäft.** Wortlaut: § 871 Abs 1 „… so entsteht für ihn keine Verbindlichkeit, falls der Irrtum durch den anderen veranlaßt war, oder diesem aus den Umständen offenbar auffallen mußte oder noch rechtzeitig aufgeklärt wurde.“ (`NOR12018594`) Rechtsprechung: OGH RS0014933: »Ohne Kausalität des allfälligen Irrtums für das Rechtsgeschäft gibt es keine Irrtumsanfechtung.« Modell: Der Wortlaut nennt die Ursächlichkeit nicht. Beide Lesarten sind als `LesartKausalitaet` geführt (`lesarten_kausalitaet_weichen_nur_ab`, `lesarten_kausalitaet_beispiel`); `Lage.folgeK` führt die Wertung `ursaechlich` mit.
* **§ 872: hypothetischer Wille des Gegners bei der Vergütung.** Wortlaut: § 872 „… allein dem Irregeführten ist von dem Urheber des Irrthumes die angemessene Vergütung zu leisten.“ (`NOR12018595`) Rechtsprechung: OGH RS0016237: »Vertragsanpassung ist nur bei einem unwesentlichen Irrtum und nur dann möglich, wenn der Gegner im Zeitpunkt des Kontrahierens hypothetisch den Willen gehabt hätte, gegebenenfalls auch zu den Bedingungen, die der andere Teil nunmehr durchzusetzen bestrebt ist, abzuschließen.« Modell: Der Wortlaut knüpft die Vergütung an den Nebenumstandsirrtum mit einem Urheber; der hypothetische Wille kommt darin nicht vor. Beide Lesarten sind als `LesartAnpassung` geführt (`lesarten_anpassung_weichen_nur_ab`, `lesarten_anpassung_beispiel`).

## Befunde

* **§ 871 Abs 1 und 2: Keine Verbindlichkeit genau dann, wenn Irrtum, Inhaltsbezug (oder Aufklärungspflicht), Wesentlichkeit und mindestens einer der drei Gründe vorliegen (`keineVerbindlichkeit_gdw_nurInhalt`); ohne Irrtum oder ohne jeden Grund bleibt es bei der Verbindlichkeit, auch wenn die anderen Wertungen offen sind (`ohne_irrtum_bleibt_verbindlich`, `ohne_grund_bleibt_verbindlich`); die Aufklärungspflicht des anderen macht den Irrtum zum Irrtum über den Inhalt (`aufklaerungspflicht_macht_inhalt`).**
* **Lesarten zu § 871: `lesarten_abs2_weichen_nur_ab`, `lesarten_kausalitaet_weichen_nur_ab`.**
* **§ 872: Die Vergütung gebührt genau dann, wenn der Irrtum einen Nebenumstand betrifft, beide Teile im Hauptgegenstand einig sind, der Nebenumstand nicht als vorzügliche Absicht erklärt wurde und ein Urheber vorhanden ist (`verguetung_gdw`); bei erklärter vorzüglicher Absicht greift § 872 nicht (`vorzuegliche_absicht_nicht_erfasst`); ohne Urheber bleibt der Vertrag gültig, aber ohne Vergütung (`ohne_urheber_keine_verguetung`).**
* **Höhe der Vergütung nach der relativen Berechnungsmethode (RS0016260): Sie stimmt bei einem Preis in Höhe des Werts ohne Mangel mit dem Wertunterschied überein (`relativ_gleich_differenz_bei_wertpreis`), weicht sonst davon ab (`relativ_ungleich_differenz`), ist bei gleichem Wert null und nie größer als der Preis (`verguetung_grenzen`).**
* **Lesart zu § 872: `lesarten_anpassung_weichen_nur_ab`; ohne Vergütung nach § 872 besteht auch nach der Lesart kein Anspruch (`kein_anspruch_ausserhalb`).**
* **§ 873: Der Irrtum über die verwaltungsrechtliche Befugnis ist beachtlich wie der Irrtum in der Person (`befugnis_wie_person`); ohne Irrtum in der Person oder über die Befugnis ist § 873 nie beachtlich, auch bei offener Kausalität (`ohne_personenirrtum_nein`); bei Personenirrtum entscheidet die Wertung (`personenirrtum_kausalitaet`).**
* **Nicht-Leerheit:** `lage_beispiele`, `lesarten_abs2_beispiel`, `lesarten_kausalitaet_beispiel`, `lesarten_anpassung_beispiel`.

**Annahmen:** (1) Ob ein Irrtum vorliegt, ob der andere ihn veranlasst hat, ob er aufgeklärt wurde, ob eine Aufklärungspflicht besteht und ob ein Urheber vorhanden ist, sind Tatsachen und Eingaben. (2) Inhaltsbezug, Wesentlichkeit, „offenbar auffallen mußte“ und Kausalität sind Wertungen (`ja`, `nein`, `offen`). (3) `bleibtVerbindlich` heißt nur: § 871 nimmt die Verbindlichkeit nicht; § 872 und andere Vorschriften bleiben unberührt. (4) Die Beträge der Vergütung sind ganze Cent, abgerundet. Der Wert der Sache ohne und mit Mangel wird nicht berechnet, sondern als Eingabe genommen.

## Nicht modelliert

* § 871: Anfechtung als Gestaltungsrecht und ihre Form (RS0016253, RS0016243), Frist (§ 1487), Zurechnung der Irreführung durch Gehilfen (RS0014900, RS0016200), Verhältnis zur Gewährleistung und zum Fehlen der Geschäftsgrundlage (RS0014932), Abgrenzung von Bewegungsgrund und Endzweck.
* § 872: Wahl zwischen Aufhebung und Vergütung bei wesentlichem Irrtum (RS0014770), Beweislast (RS0014792, RS0016262), Bewertung der Sache ohne und mit Mangel, Schadenersatz neben der Vergütung (RS0014750).
* § 873: Eigenschaften des Vertragsgegners, Kreditfähigkeit und Vertrauenswürdigkeit (RS0016261, RS0016264, RS0016266), Rechtsfolge des Ersatzes des negativen Interesses (RS0016264).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 871, 872, 873 ABGB, OGH RS0014933, RS0016237, RS0016260 | `keineVerbindlichkeit_gdw_nurInhalt`, `lesarten_kausalitaet_weichen_nur_ab`, `relativ_ungleich_differenz`, `lesarten_anpassung_weichen_nur_ab`, `befugnis_wie_person`

namespace AustrianLawLean.ABGB.Irrtum

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Irrtum über den Inhalt der Erklärung (§ 871 ABGB) -/

/-- Wie § 871 Abs 2 gelesen wird. Der Wortlaut sagt, ein Irrtum über einen Umstand, über den der andere aufzuklären gehabt hätte,
    „gilt immer als Irrtum über den Inhalt des Vertrages und nicht bloß als solcher über den Bewegungsgrund oder den Endzweck“.
    Ob damit auch die Voraussetzung ‚Hauptsache oder wesentliche Beschaffenheit‘ erfüllt ist, sagt er nicht. -/
inductive LesartAbs2 where
  /-- Abs 2 ersetzt nur die Unterscheidung Inhalt gegen Bewegungsgrund oder Endzweck; die Wesentlichkeit bleibt zu prüfen. -/
  | nurInhalt
  /-- Abs 2 ersetzt auch die Prüfung der Wesentlichkeit (Hauptsache oder wesentliche Beschaffenheit). -/
  | auchWesentlichkeit
  deriving DecidableEq, Repr

/-- Die Lage eines Irrtums nach § 871. Tatsachen sind Bool, Wertungen des Wortlauts sind `Wertung`. Keine Voreinstellungen. -/
structure Lage where
  /-- Ein Irrtum liegt vor. -/
  irrtumVorhanden : Bool
  /-- Der Irrtum betrifft den Inhalt der abgegebenen oder zugegangenen Erklärung (Wertung; nicht bloß Bewegungsgrund oder Endzweck). -/
  ueberInhalt : Wertung
  /-- Der Irrtum betrifft die Hauptsache oder eine wesentliche Beschaffenheit, worauf die Absicht vorzüglich gerichtet und erklärt wurde
      (Wertung). -/
  wesentlich : Wertung
  /-- Der Irrtum war durch den anderen veranlasst. -/
  veranlasstDurchAnderen : Bool
  /-- Dem anderen musste der Irrtum aus den Umständen offenbar auffallen (Wertung). -/
  auffallenMussen : Wertung
  /-- Der Irrtum wurde noch rechtzeitig aufgeklärt. -/
  rechtzeitigAufgeklaert : Bool
  /-- Der andere hatte über den Umstand nach geltenden Rechtsvorschriften aufzuklären (Abs 2). -/
  aufklaerungspflicht : Bool
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach § 871. `bleibtVerbindlich` heißt nur: § 871 nimmt die Verbindlichkeit nicht; ob § 872 (Nebenumstand)
    oder andere Vorschriften etwas ändern, sagt der Ausgang nicht. -/
inductive Folge where
  /-- „so entsteht für ihn keine Verbindlichkeit“. -/
  | keineVerbindlichkeit
  /-- § 871 nimmt die Verbindlichkeit nicht. -/
  | bleibtVerbindlich
  /-- Es hängt an offenen Wertungen. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Inhaltsbezug unter Berücksichtigung des Abs 2: Bei Aufklärungspflicht des anderen gilt der Irrtum immer als Irrtum über den Inhalt. -/
def Lage.inhalt (l : Lage) : Wertung := if l.aufklaerungspflicht then ja else l.ueberInhalt

/-- Die Wesentlichkeit unter Berücksichtigung des Abs 2 nach der Lesart. -/
def Lage.wesentlichNach (a : LesartAbs2) (l : Lage) : Wertung :=
  match a with
  | .nurInhalt => l.wesentlich
  | .auchWesentlichkeit => if l.aufklaerungspflicht then ja else l.wesentlich

/-- Die drei alternativen Gründe des Abs 1 (veranlasst, offenbar auffallen, rechtzeitig aufgeklärt) nach Kleene verknüpft. -/
def Lage.grund (l : Lage) : Wertung :=
  oder (ofBool l.veranlasstDurchAnderen) (oder l.auffallenMussen (ofBool l.rechtzeitigAufgeklaert))

/-- § 871 Abs 1 und 2: Keine Verbindlichkeit, wenn ein Irrtum über den Inhalt vorliegt, der die Hauptsache oder eine wesentliche
    Beschaffenheit betrifft, und einer der drei Gründe gegeben ist. Ohne Irrtum steht fest, dass § 871 nichts ändert (vor den
    offenen Wertungen). -/
def Lage.folge (a : LesartAbs2) (l : Lage) : Folge :=
  if !l.irrtumVorhanden then .bleibtVerbindlich
  else match und (und l.inhalt (l.wesentlichNach a)) l.grund with
    | .ja => .keineVerbindlichkeit
    | .nein => .bleibtVerbindlich
    | .offen => .offen

/-- **Befund (§ 871 Abs 1):** Keine Verbindlichkeit genau dann, wenn Irrtum, Inhaltsbezug (oder Aufklärungspflicht), Wesentlichkeit und
    einer der drei Gründe feststehen (Lesart `nurInhalt`, soweit die Aufklärungspflicht nicht besteht). -/
theorem keineVerbindlichkeit_gdw_nurInhalt (l : Lage) :
    l.folge .nurInhalt = .keineVerbindlichkeit ↔
      l.irrtumVorhanden = true ∧ (l.aufklaerungspflicht = true ∨ l.ueberInhalt = .ja) ∧ l.wesentlich = .ja ∧
        (l.veranlasstDurchAnderen = true ∨ l.auffallenMussen = .ja ∨ l.rechtzeitigAufgeklaert = true) := by
  obtain ⟨a, i, w, v, f, r, p⟩ := l
  cases a <;> cases i <;> cases w <;> cases v <;> cases f <;> cases r <;> cases p <;>
    simp [Lage.folge, Lage.inhalt, Lage.wesentlichNach, Lage.grund, und, oder, ofBool]

/-- **Befund (§ 871 Abs 1):** Ohne Irrtum ändert § 871 nichts, auch wenn alle Wertungen offen sind (feststehend schlägt offen). -/
theorem ohne_irrtum_bleibt_verbindlich (a : LesartAbs2) (i w : Wertung) (v : Bool) (f : Wertung) (r p : Bool) :
    (Lage.mk false i w v f r p).folge a = .bleibtVerbindlich := by
  simp [Lage.folge]

/-- **Befund (§ 871 Abs 1):** Fehlt jeder der drei Gründe (nicht veranlasst, nicht offenbar auffallend, nicht rechtzeitig aufgeklärt),
    bleibt der Irrtümliche gebunden, auch bei offener Wesentlichkeit. -/
theorem ohne_grund_bleibt_verbindlich (a : LesartAbs2) (i w : Wertung) (p : Bool) :
    (Lage.mk true i w false .nein false p).folge a = .bleibtVerbindlich := by
  cases a <;> cases i <;> cases w <;> cases p <;> simp [Lage.folge, Lage.inhalt, Lage.wesentlichNach, Lage.grund, und, oder, ofBool]

/-- **Befund (§ 871 Abs 2):** Bei Aufklärungspflicht des anderen gilt der Irrtum als Irrtum über den Inhalt, auch wenn die Wertung
    „Inhalt“ offen oder verneint war. -/
theorem aufklaerungspflicht_macht_inhalt (l : Lage) (h : l.aufklaerungspflicht = true) : l.inhalt = .ja := by
  simp [Lage.inhalt, h]

/-- **Befund (Lesarten zu Abs 2):** Die beiden Lesarten weichen nur ab, wenn eine Aufklärungspflicht besteht und die Wesentlichkeit
    nicht bejaht ist. -/
theorem lesarten_abs2_weichen_nur_ab (l : Lage) (h : l.folge .nurInhalt ≠ l.folge .auchWesentlichkeit) :
    l.aufklaerungspflicht = true ∧ l.wesentlich ≠ .ja := by
  obtain ⟨a, i, w, v, f, r, p⟩ := l
  cases a <;> cases i <;> cases w <;> cases v <;> cases f <;> cases r <;> cases p <;>
    simp_all [Lage.folge, Lage.inhalt, Lage.wesentlichNach, Lage.grund, und, oder, ofBool]

/-- **Befund (Lesarten zu Abs 2), Nicht-Leerheit:** Ein Irrtum bei Aufklärungspflicht, der als nicht wesentlich beurteilt wird, ist
    nach der Lesart `nurInhalt` ohne Folge, nach der Lesart `auchWesentlichkeit` ohne Verbindlichkeit. -/
theorem lesarten_abs2_beispiel :
    (Lage.mk true .nein .nein true .nein false true).folge .nurInhalt = .bleibtVerbindlich ∧
    (Lage.mk true .nein .nein true .nein false true).folge .auchWesentlichkeit = .keineVerbindlichkeit := by
  decide

/-- Beispiele (alle Ausgänge): wesentlicher Inhaltsirrtum, vom anderen veranlasst; unwesentlich; offen; ohne Irrtum. -/
theorem lage_beispiele :
    (Lage.mk true .ja .ja true .nein false false).folge .nurInhalt = .keineVerbindlichkeit ∧
    (Lage.mk true .ja .nein true .nein false false).folge .nurInhalt = .bleibtVerbindlich ∧
    (Lage.mk true .ja .offen true .nein false false).folge .nurInhalt = .offen ∧
    (Lage.mk true .ja .ja false .ja false false).folge .nurInhalt = .keineVerbindlichkeit ∧
    (Lage.mk false .ja .ja true .ja true false).folge .nurInhalt = .bleibtVerbindlich := by
  decide

/-- Ob zusätzlich zum Wortlaut die Ursächlichkeit des Irrtums für den Vertrag verlangt wird. § 871 nennt sie nicht. -/
inductive LesartKausalitaet where
  /-- Nur die im Wortlaut genannten Voraussetzungen. -/
  | nurWortlaut
  /-- Zusätzlich muss der Irrtum für das Rechtsgeschäft ursächlich gewesen sein (RS0014933). -/
  | mitKausalitaet
  deriving DecidableEq, Repr

/-- § 871 mit der Lesart zur Ursächlichkeit. `ursaechlich` ist die Wertung, ob der Irrtum für das Rechtsgeschäft kausal war. -/
def Lage.folgeK (k : LesartKausalitaet) (a : LesartAbs2) (l : Lage) (ursaechlich : Wertung) : Folge :=
  match k with
  | .nurWortlaut => l.folge a
  | .mitKausalitaet =>
    match l.folge a, ursaechlich with
    | .keineVerbindlichkeit, .nein => .bleibtVerbindlich
    | .keineVerbindlichkeit, .offen => .offen
    | f, _ => f

/-- **Befund (Lesarten zur Ursächlichkeit):** Die Lesarten weichen nur ab, wenn nach dem Wortlaut keine Verbindlichkeit entsteht und die
    Ursächlichkeit nicht feststeht. -/
theorem lesarten_kausalitaet_weichen_nur_ab (a : LesartAbs2) (l : Lage) (u : Wertung)
    (h : l.folgeK .nurWortlaut a u ≠ l.folgeK .mitKausalitaet a u) :
    l.folge a = .keineVerbindlichkeit ∧ u ≠ ja := by
  cases hf : l.folge a <;> cases u <;> simp_all [Lage.folgeK]

/-- **Befund (Lesarten zur Ursächlichkeit), Nicht-Leerheit:** Wesentlicher Inhaltsirrtum, vom anderen veranlasst, aber ohne Ursächlichkeit: nach dem
    Wortlaut keine Verbindlichkeit, nach der Rechtsprechung bleibt sie. -/
theorem lesarten_kausalitaet_beispiel :
    let l : Lage := ⟨true, .ja, .ja, true, .nein, false, false⟩
    l.folgeK .nurWortlaut .nurInhalt .nein = .keineVerbindlichkeit ∧ l.folgeK .mitKausalitaet .nurInhalt .nein = .bleibtVerbindlich ∧
    l.folgeK .mitKausalitaet .nurInhalt .offen = .offen ∧ l.folgeK .mitKausalitaet .nurInhalt .ja = .keineVerbindlichkeit := by
  decide

/-! ## Irrtum über einen Nebenumstand (§ 872 ABGB) -/

/-- Die Lage eines Irrtums über einen Nebenumstand. Keine Voreinstellungen. -/
structure Nebenumstand where
  /-- Der Irrtum betrifft weder die Hauptsache noch eine wesentliche Beschaffenheit, sondern einen Nebenumstand. -/
  betrifftNebenumstand : Bool
  /-- Beide Teile haben in den Hauptgegenstand gewilligt. -/
  beideImHauptgegenstandEinig : Bool
  /-- Der Nebenumstand wurde als vorzügliche Absicht erklärt. -/
  alsVorzuegAbsichtErklaert : Bool
  /-- Es gibt einen Urheber des Irrtums (jemand hat ihn herbeigeführt). -/
  urheberVorhanden : Bool
  deriving DecidableEq, Repr

/-- Ausgang nach § 872. -/
inductive Folge872 where
  /-- Der Vertrag bleibt gültig, der Irregeführte erhält vom Urheber die angemessene Vergütung. -/
  | gueltigMitVerguetung
  /-- Der Vertrag bleibt gültig, ohne Vergütung (kein Urheber des Irrtums). -/
  | gueltigOhneVerguetung
  /-- § 872 trifft keine Aussage (anderer Fall; dann gilt § 871). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 872: Betrifft der Irrtum nur einen Nebenumstand, bleibt der Vertrag gültig, sofern beide Teile in den Hauptgegenstand gewilligt
    und den Nebenumstand nicht als vorzügliche Absicht erklärt haben; dem Irregeführten ist vom Urheber des Irrtums die angemessene
    Vergütung zu leisten. -/
def Nebenumstand.folge (n : Nebenumstand) : Folge872 :=
  if n.betrifftNebenumstand && n.beideImHauptgegenstandEinig && !n.alsVorzuegAbsichtErklaert then
    (if n.urheberVorhanden then .gueltigMitVerguetung else .gueltigOhneVerguetung)
  else .nichtErfasst

/-- **Befund (§ 872):** Die Vergütung gebührt genau dann, wenn der Vertrag nach § 872 gültig bleibt und ein Urheber des Irrtums vorhanden ist. -/
theorem verguetung_gdw (n : Nebenumstand) :
    n.folge = .gueltigMitVerguetung ↔
      n.betrifftNebenumstand = true ∧ n.beideImHauptgegenstandEinig = true ∧ n.alsVorzuegAbsichtErklaert = false ∧ n.urheberVorhanden = true := by
  obtain ⟨a, b, c, d⟩ := n
  cases a <;> cases b <;> cases c <;> cases d <;> simp [Nebenumstand.folge]

/-- **Befund (§ 872):** Wurde der Nebenumstand als vorzügliche Absicht erklärt, greift § 872 nicht (dann Irrtum über eine wesentliche Beschaffenheit nach § 871). -/
theorem vorzuegliche_absicht_nicht_erfasst (b e u : Bool) : (Nebenumstand.mk b e true u).folge = .nichtErfasst := by
  cases b <;> cases e <;> cases u <;> simp [Nebenumstand.folge]

/-- **Befund (§ 872):** Ohne Urheber bleibt der Vertrag gültig, aber ohne Vergütung. -/
theorem ohne_urheber_keine_verguetung : (Nebenumstand.mk true true false false).folge = .gueltigOhneVerguetung := by
  decide

/-- Vergütung nach der relativen Berechnungsmethode (RS0016260): Der vereinbarte Preis verhält sich zum geminderten Preis wie der Wert ohne
    Mangel zum Wert mit Mangel; die Vergütung ist der Unterschied zwischen vereinbartem und geminderten Preis. Ganzzahlig abgerundet
    (`wertOhne` darf nicht null sein, sonst ist die Vergütung null). -/
def verguetungRelativCent (preisCent wertOhneCent wertMitCent : Nat) : Nat :=
  if wertOhneCent = 0 then 0 else preisCent - preisCent * wertMitCent / wertOhneCent

/-- Der bloße Unterschied der Werte, den die Rechtsprechung für die Vergütung nach § 872 ausdrücklich nicht genügen lässt (RS0016260); hier
    nur zum Vergleich. -/
def verguetungDifferenzCent (wertOhneCent wertMitCent : Nat) : Nat := wertOhneCent - wertMitCent

/-- **Befund (§ 872, RS0016260):** Entspricht der vereinbarte Preis dem Wert ohne Mangel, stimmen beide Methoden überein. -/
theorem relativ_gleich_differenz_bei_wertpreis (w m : Nat) (hw : 0 < w) :
    verguetungRelativCent w w m = verguetungDifferenzCent w m := by
  unfold verguetungRelativCent verguetungDifferenzCent
  have : w * m / w = m := Nat.mul_div_cancel_left m hw
  simp [Nat.ne_of_gt hw, this]

/-- **Befund (§ 872, RS0016260):** Weicht der vereinbarte Preis vom Wert ohne Mangel ab, unterscheiden sich die Methoden: Preis 1200, Wert ohne Mangel
    1000, mit Mangel 800: relativ 240, nach Differenz 200. -/
theorem relativ_ungleich_differenz : verguetungRelativCent 1200 1000 800 = 240 ∧ verguetungDifferenzCent 1000 800 = 200 := by decide

/-- **Befund (§ 872):** Ist der Wert mit Mangel gleich dem Wert ohne Mangel, ist die Vergütung null; die Vergütung übersteigt nie den Preis. -/
theorem verguetung_grenzen (p w : Nat) (hw : 0 < w) : verguetungRelativCent p w w = 0 ∧ ∀ m, verguetungRelativCent p w m ≤ p := by
  refine ⟨?_, fun m => ?_⟩
  · simp [verguetungRelativCent, Nat.ne_of_gt hw, Nat.mul_div_cancel _ hw]
  · unfold verguetungRelativCent
    split
    · exact Nat.zero_le _
    · exact Nat.sub_le _ _

/-- Ob die Vergütung nach § 872 zusteht: Nach dem Wortlaut genügt der Nebenumstandsirrtum mit Urheber; die Rechtsprechung verlangt zusätzlich, dass
    der Gegner im Zeitpunkt des Vertragsschlusses hypothetisch auch zu den nunmehr verlangten Bedingungen abgeschlossen hätte (RS0016237). -/
inductive LesartAnpassung where
  /-- Nur die im Wortlaut genannten Voraussetzungen. -/
  | nurWortlaut
  /-- Zusätzlich der hypothetische Wille des Gegners. -/
  | mitHypothetischemWillen
  deriving DecidableEq, Repr

/-- Der Anspruch auf Vergütung nach der Lesart, bei Wertung `hypothetischerWille`. -/
def verguetungsanspruch (l : LesartAnpassung) (n : Nebenumstand) (hypothetischerWille : Wertung) : Wertung :=
  if n.folge = .gueltigMitVerguetung then
    (match l with
     | .nurWortlaut => ja
     | .mitHypothetischemWillen => hypothetischerWille)
  else nein

/-- **Befund (Lesarten zu § 872):** Die Lesarten weichen nur ab, wenn der Anspruch nach dem Wortlaut besteht und der hypothetische Wille nicht feststeht. -/
theorem lesarten_anpassung_weichen_nur_ab (n : Nebenumstand) (w : Wertung)
    (h : verguetungsanspruch .nurWortlaut n w ≠ verguetungsanspruch .mitHypothetischemWillen n w) :
    n.folge = .gueltigMitVerguetung ∧ w ≠ ja := by
  unfold verguetungsanspruch at h
  by_cases hf : n.folge = .gueltigMitVerguetung <;> cases w <;> simp_all

/-- **Befund (Lesarten zu § 872), Nicht-Leerheit:** Nebenumstand, Urheber vorhanden, kein hypothetischer Wille: Anspruch nach dem Wortlaut, nicht
    nach der Rechtsprechung. -/
theorem lesarten_anpassung_beispiel :
    verguetungsanspruch .nurWortlaut ⟨true, true, false, true⟩ .nein = ja ∧
    verguetungsanspruch .mitHypothetischemWillen ⟨true, true, false, true⟩ .nein = nein ∧
    verguetungsanspruch .mitHypothetischemWillen ⟨true, true, false, true⟩ .offen = offen := by
  decide

/-- **Befund (§ 872, Grenze):** Bleibt der Vertrag nicht nach § 872 mit Vergütung gültig (anderer Fall, ohne Urheber), besteht kein Anspruch auf
    Vergütung, in beiden Lesarten und gleich wie der hypothetische Wille steht. -/
theorem kein_anspruch_ausserhalb (l : LesartAnpassung) (n : Nebenumstand) (w : Wertung) (h : n.folge ≠ .gueltigMitVerguetung) :
    verguetungsanspruch l n w = nein := by
  simp [verguetungsanspruch, h]

/-! ## Irrtum in der Person (§ 873 ABGB) -/

/-- Die Lage eines Irrtums über die Person des Versprechensempfängers. Keine Voreinstellungen. -/
structure Personenirrtum where
  /-- Der Irrtum betrifft die Person desjenigen, dem ein Versprechen gemacht worden ist. -/
  ueberPerson : Bool
  /-- Der Irrtum betrifft das Vorhandensein einer erforderlichen verwaltungsrechtlichen Befugnis zur Erbringung der Leistung (Satz 2). -/
  ueberBefugnis : Bool
  /-- Ohne den Irrtum wäre der Vertrag gar nicht oder nicht auf solche Art errichtet worden (Wertung). -/
  vertragSonstNicht : Wertung
  deriving DecidableEq, Repr

/-- § 873: Ein Irrtum in der Person oder über die Befugnis ist beachtlich nach den Grundsätzen der §§ 871 f, soweit der Vertrag ohne den
    Irrtum nicht oder nicht so errichtet worden wäre. Ergebnis: ja (beachtlich), nein, offen; ohne Personen- oder Befugnisirrtum steht
    fest, dass § 873 nichts beiträgt. -/
def Personenirrtum.beachtlich (p : Personenirrtum) : Wertung :=
  if p.ueberPerson || p.ueberBefugnis then p.vertragSonstNicht else nein

/-- **Befund (§ 873 Satz 2):** Der Irrtum über das Vorhandensein der verwaltungsrechtlichen Befugnis gilt jedenfalls als Irrtum in der
    Person: Er ist beachtlich wie dieser. -/
theorem befugnis_wie_person (w : Wertung) :
    (Personenirrtum.mk false true w).beachtlich = (Personenirrtum.mk true false w).beachtlich := by
  simp [Personenirrtum.beachtlich]

/-- **Befund (§ 873 Satz 1):** Ohne Irrtum über Person oder Befugnis ist § 873 nie beachtlich, auch bei offener Kausalität. -/
theorem ohne_personenirrtum_nein (w : Wertung) : (Personenirrtum.mk false false w).beachtlich = nein := by
  simp [Personenirrtum.beachtlich]

/-- **Befund (§ 873 Satz 1):** Bei Personenirrtum entscheidet die Kausalitätswertung: ja, nein, offen. -/
theorem personenirrtum_kausalitaet :
    (Personenirrtum.mk true false .ja).beachtlich = ja ∧ (Personenirrtum.mk true false .nein).beachtlich = nein ∧
    (Personenirrtum.mk true false .offen).beachtlich = offen := by
  decide

end AustrianLawLean.ABGB.Irrtum
