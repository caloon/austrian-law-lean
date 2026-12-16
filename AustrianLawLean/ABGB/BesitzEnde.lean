import AustrianLawLean.Grundlagen.Wertung

/-!
# Besitz: Erlöschen des Besitzes (§§ 349 bis 352 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Besitze“, Abschnitt über das Erlöschen des Besitzes: § 349 (`NOR12018075`), § 350 (`NOR12018076`), § 351 (`NOR12018077`), § 352 (`NOR12018078`). Der Wortlaut ist seit dem Inkrafttreten am 1. Jänner 1812 unverändert. Der Besitzschutz (§§ 339 bis 348) steht in `Besitzschutz`, Titel und Vermutung in `BesitzTitel`, Redlichkeit in `BesitzRedlichkeit`, die Rechte des Besitzers in `BesitzerRechte` (selbes Paket, nur im Text erwähnt, kein `import`). Findet jemand die verlorene Sache, gilt das Fundrecht (`Fund`); die Ersitzung (§§ 1460 ff) steht in den Modulen `Ersitzung…`.

Zitate:
* **§ 349 ABGB:** „Der Besitz einer körperlichen Sache geht insgemein verloren, wenn dieselbe ohne Hoffnung, wieder gefunden zu werden, in Verlust geräth; wenn sie freywillig verlassen wird; oder, in fremden Besitz kommt.“
* **§ 350 ABGB:** „Der Besitz derjenigen Rechte und unbeweglichen Sachen, welche einen Gegenstand der öffentlichen Bücher ausmachen, erlischt, wenn sie aus den landtäflichen, Stadt- oder Grundbüchern gelöscht; oder, wenn sie auf den Nahmen eines Anderen eingetragen werden.“
* **§ 351 ABGB:** „Bey andern Rechten hört der Besitz auf, wenn der Gegentheil das, was er sonst geleistet hat, nicht mehr leisten zu wollen erkläret; wenn er die Ausübung des Rechtes eines Andern nicht mehr duldet; oder wenn er das Verboth, etwas zu unterlassen, nicht mehr achtet, der Besitzer aber in allen diesen Fällen es dabey bewenden läßt, und die Erhaltung des Besitzes nicht einklagt. Durch den bloßen Nichtgebrauch eines Rechtes geht der Besitz, außer den im Gesetze bestimmten Verjährungsfällen, nicht verloren.“
* **§ 352 ABGB:** „So lange noch Hoffnung vorhanden ist, eine verlorne Sache zu erhalten, kann man sich durch den bloßen Willen in ihrem Besitze erhalten. Die Abwesenheit des Besitzers oder die eintretende Unfähigkeit einen Besitz zu erwerben, heben den bereits erworbenen Besitz nicht auf.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 349 (2 Treffer), § 350 (0), § 351 (4), § 352 (4), jeweils alle gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* **§ 349, OGH RS0010334** (`ECLI:AT:OGH0002:1980:RS0010334`): »Die einen inneren Vorgang darstellende Änderung des Besitzwillens reicht für einen Besitzverlust nicht aus. Tritt aber der mangelnde Besitzwille nach außen hin - etwa durch Abschluß eines Vertrages, mit dem sich der Ersitzungsbesitzer Dienstbarkeitsrechte an dem in seinem Sachbesitz stehenden Grundstück einräumen läßt - in Erscheinung, tritt Besitzverlust ein.« **RS0010333** (`ECLI:AT:OGH0002:1956:RS0010333`): »Die Dereliktion, die vom mittelbaren Besitzer auch gegen den Willen des Inhabers vorgenommen werden kann, muss den darauf gerichteten Willen nach außen hin deutlich in Erscheinung treten lassen.«
* **§ 351, OGH RS0034309** (`ECLI:AT:OGH0002:1957:RS0034309`, zu §§ 313, 351, 1488): »Der Verlust des Rechtsbesitzers bei einem Recht, das auf ein Dulden gerichtet ist (Wegerecht), wird durch die Widersetzlichkeit des zur Duldung Verpflichteten (Errichtung einer Verbotstafel) erst dann verloren, wenn der Besitzer des Rechtes es bei der Widersetzlichkeit bewenden lässt und die Erhaltung des Besitzes nicht fristgerecht einklagt. Dieser Klage bedarf es jedoch nicht, solange der Besitz ungeachtet der Widersetzlichkeit ausgeübt wird, derart, dass ein vom Rechtsbesitzer nicht befolgtes Verbot bedeutungslos ist.« **RS0010336** (`ECLI:AT:OGH0002:1972:RS0010336`, zu §§ 351, 1460, 1471): »Ein Besitz, der nur anfangs faktisch ausgeübt wird, später aber nur noch im äußerlich nicht in Erscheinung tretenden Besitzwillen fortdauert ( nach § 351 ABGB nicht zum Besitzverlust führend ), reicht für sich allein zur Ersitzung nicht hin […].« **RS0107693** (`ECLI:AT:OGH0002:1997:RS0107693`): »Ein vollstreckbarer Bescheid der Verwaltungsbehörde, mit dem (hier: aus naturschutzrechtlichen Gründen) ein Verbot der Besitzausübung ausgesprochen wurde, führt zum Erlöschen des Besitzes.« **RS0010338** (»Feststellung des Eigentumsrechtes ist zulässig.«): nicht verwertet.
* **§ 352, Landesgericht St. Pölten RSP0000009** (36 R 115/00f, 12. 5. 2000; ein Rechtssatz eines Landesgerichts, kein Höchstgericht): »Nach dem Tod des Besitzers endet sein Besitz nicht […]. Dieser geht vielmehr zunächst auf den ruhenden Nachlass und dann auf allfällige Erben über […].« **OGH RS0010348** (zu § 352 und § 171 StG): Auch der Besitz im Sinn des § 171 StG könne weiterbestehen, »wenn ein Dritter die Sache ohne Aneignungsabsicht vorübergehend aus der unmittelbaren Machtsphäre des Besitzers verbringt« (Strafgesetz von 1945; nicht modelliert). **RS0010158** (Begriff des Findens, Verlierens und Innehabens): nur Schlagwort, nicht verwertet. **RS0010346** (Belastungs- und Veräußerungsverbot beim Miteigentum): nicht verwertet.
* **§ 350:** keine Rechtssätze gefunden.

## Spannungen

### § 351: Wiederherstellung durch Klage, nur wenn der Besitz nicht weiter ausgeübt wird, und nur fristgerecht
**Art:** Ergänzung

**Wortlaut:** § 351 Satz 1 „[…] der Besitzer aber in allen diesen Fällen es dabey bewenden läßt, und die Erhaltung des Besitzes nicht einklagt.“ (`NOR12018077`). Der Wortlaut nennt weder eine Frist noch den Fall, dass der Besitz trotz der Widersetzlichkeit weiter ausgeübt wird.

**Rechtsprechung:** OGH RS0034309: Der Besitz werde erst verloren, wenn der Besitzer es bewenden lässt »und die Erhaltung des Besitzes nicht fristgerecht einklagt. Dieser Klage bedarf es jedoch nicht, solange der Besitz ungeachtet der Widersetzlichkeit ausgeübt wird«.

**Modell:** `besitzEndet351` hat zwei Lesarten (`Lesart351`): `wortlaut` (Widersetzlichkeit, es bewenden lassen, keine Klage) und `rechtsprechung` (zusätzlich: nicht weiter ausgeübt, und eine nicht fristgerechte Klage zählt nicht). Beispiele: `beispiel_weiter_ausgeuebt`, `beispiel_verspaetete_klage`. Welche Frist gemeint ist, sagt der Rechtssatz im gelesenen Wortlaut nicht (er nennt § 1488, die Verjährung); das Modell nimmt `fristgerecht` als Tatsache.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 349 nennt das „freywillige“ Verlassen; RS0010334 und RS0010333 verlangen, dass der Wille nach außen in Erscheinung tritt. Ob „verlassen“ schon eine äußere Handlung meint, sagt der Wortlaut nicht; das Modell verlangt beides (`dereliktion349`).
* § 349 sagt „insgemein“: Der Besitz geht „in der Regel“ in den drei Fällen verloren; die Ausnahmen nennt § 352 (Hoffnung auf Wiedererlangung). Das Modell führt beides zusammen und zeigt, dass sich der Verlust nach § 349 (ohne Hoffnung) und die Erhaltung nach § 352 (mit Hoffnung) ausschließen (`verlust_oder_erhaltung`). Ob „insgemein“ weitere Ausnahmen offenlässt, sagt der Wortlaut nicht.
* § 349 „in fremden Besitz kommt“ sagt nicht, ob jeder Besitz einer anderen Person genügt (auch ein bloß vorübergehender); RS0010348 nimmt für den strafrechtlichen Besitz das Gegenteil an. Das Modell nimmt inFremdenBesitz als Tatsache des Falles.
* § 350 und § 351 teilen die Rechte nach der Eintragungsfähigkeit; für Besitz, der weder eintragungsfähig noch ein Recht im Sinn des § 351 ist (etwa eine unbewegliche Sache ohne Bücher), sagen sie nichts.
* § 352 Satz 2 „die eintretende Unfähigkeit einen Besitz zu erwerben“ meint nach dem Wortlaut etwa Verlust der Geschäftsfähigkeit; das Modell nimmt Abwesenheit und Unfähigkeit nur als Tatsachen, die den Besitz nicht ändern (`abwesenheit_hebt_nicht_auf`).

## Befunde

* **§ 349 (`dereliktion349`, `verloren349`, `innerer_entschluss_genuegt_nicht`, `fremder_besitz_verloren`, `verlust_ohne_hoffnung`):** Der Besitz an einer körperlichen Sache geht in der Regel verloren, wenn sie ohne Hoffnung auf Wiederfinden verloren geht, wenn sie nach außen erkennbar verlassen wird oder wenn sie in fremden Besitz kommt.
* **§ 350 (`erloschenNach350`, `buch_loeschung_oder_umschreibung`):** Der Besitz an Rechten und Unbeweglichem im Buch erlischt bei Löschung oder Eintragung auf einen Anderen.
* **§ 351 (`besitzEndet351`, `beispiel_weiter_ausgeuebt`, `beispiel_verspaetete_klage`, `ohne_widersetzlichkeit_nie`, `wehrt_sich_besitz_bleibt`, `nichtgebrauch_allein_nicht`):** Der Besitz an anderen Rechten endet bei Widersetzlichkeit, wenn der Besitzer es bewenden lässt und nicht einklagt; bloßer Nichtgebrauch nur in gesetzlichen Verjährungsfällen.
* **§ 352 (`erhaltenDurchWillen352`, `verlust_oder_erhaltung`, `hoffnung_erhaelt`, `abwesenheit_hebt_nicht_auf`):** Solange Hoffnung besteht, erhält der bloße Wille den Besitz; Abwesenheit und Unfähigkeit heben ihn nicht auf.

**Annahmen:** Tatsachen (Verlust, Verlassen, fremder Besitz, Löschung, Eintragung, Widersetzlichkeit, Klage, Ausübung) sind Pflichtfelder ohne Voreinstellung; die Hoffnung auf Wiedererlangung ist eine Wertung (`Wertung`). Die Ergebnisse sind `Wertung` oder `Bool`, wo ein Tatbestand erfüllt oder nicht erfüllt ist.

## Nicht modelliert

* Der Besitzerwerb (§§ 309 ff), der Besitz der Erben (RSP0000009) und der Tod des Besitzers, die Ersitzung (§§ 1460 ff, RS0010336), das Fundrecht (§§ 388 ff, Modul `Fund`) und der Besitzschutz bei Verlust (Modul `Besitzschutz`).
* Das Erlöschen durch vollstreckbaren Bescheid (RS0107693) und die Verjährungsfälle, die § 351 Satz 2 nur nennt („im Gesetze bestimmten“). Das Grundbuchsverfahren (Löschung, Eintragung) steht im GBG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 349 bis 352 ABGB, OGH RS0010334, RS0010333, RS0034309 | `innerer_entschluss_genuegt_nicht`, `verlust_oder_erhaltung`, `buch_loeschung_oder_umschreibung`, `beispiel_weiter_ausgeuebt`, `nichtgebrauch_allein_nicht`

namespace AustrianLawLean.ABGB.BesitzEnde

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 349, 352: Körperliche Sachen -/

/-- § 349 (freywillig verlassen) mit RS0010333 und RS0010334: Verlassen ist nur der nach außen erkennbare Wille, die Sache aufzugeben; ein innerer Entschluss genügt nicht. -/
def dereliktion349 (willeZuVerlassen nachAussenErkennbar : Bool) : Bool :=
  willeZuVerlassen && nachAussenErkennbar

/-- § 349: Geht der Besitz an der körperlichen Sache (in der Regel) verloren? `sacheVerloren`: Die Sache ist in Verlust geraten; `hoffnung`: Es besteht Hoffnung, sie wiederzufinden (Wertung); `verlassen`: freiwillig und nach außen erkennbar verlassen (`dereliktion349`); `inFremdenBesitz`: Die Sache ist in fremden Besitz gekommen. -/
def verloren349 (sacheVerloren : Bool) (hoffnung : Wertung) (verlassen inFremdenBesitz : Bool) : Wertung :=
  oder (und (ofBool sacheVerloren) (nicht hoffnung)) (oder (ofBool verlassen) (ofBool inFremdenBesitz))

/-- **Befund (§ 349, RS0010334):** Ein bloß innerer Entschluss, die Sache aufzugeben, führt nicht zum Besitzverlust; die Dereliktion braucht den nach außen erkennbaren Willen. -/
theorem innerer_entschluss_genuegt_nicht :
    dereliktion349 true false = false ∧ dereliktion349 true true = true ∧ dereliktion349 false true = false := ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 349 dritte Alternative):** Kommt die Sache in fremden Besitz, ist der Besitz (in der Regel) verloren, was immer sonst offen ist. -/
theorem fremder_besitz_verloren (v : Bool) (h : Wertung) (d : Bool) : verloren349 v h d true = ja := by
  cases v <;> cases h <;> cases d <;> rfl

/-- **Befund (§ 349 erste Alternative):** Geht die Sache in Verlust und besteht feststehend keine Hoffnung, ist der Besitz (in der Regel) verloren; besteht feststehend Hoffnung und liegt kein anderer Grund vor, nicht. -/
theorem verlust_ohne_hoffnung :
    verloren349 true nein false false = ja ∧ verloren349 true ja false false = nein ∧ verloren349 true offen false false = offen := ⟨rfl, rfl, rfl⟩

/-- § 352 Satz 1: Kann der Besitzer sich durch den bloßen Willen im Besitz der verlorenen Sache erhalten? Die Sache muss verloren sein, der Besitzer den Besitzwillen haben (`besitzwille`) und es muss noch Hoffnung bestehen, sie zu erhalten (`hoffnung`, Wertung). -/
def erhaltenDurchWillen352 (sacheVerloren besitzwille : Bool) (hoffnung : Wertung) : Wertung :=
  und (ofBool (sacheVerloren && besitzwille)) hoffnung

/-- **Befund (§§ 349, 352):** Bei einer verlorenen Sache und vorhandenem Besitzwillen schließen sich der Verlust nach § 349 (ohne Hoffnung) und die Erhaltung durch den Willen nach § 352 (mit Hoffnung) aus: Genau eines von beiden steht fest, wenn die Hoffnung feststeht; ist sie offen, sind beide offen. -/
theorem verlust_oder_erhaltung (h : Wertung) :
    (h ≠ offen → (verloren349 true h false false = ja ↔ erhaltenDurchWillen352 true true h = nein)) ∧
    (h = offen → verloren349 true h false false = offen ∧ erhaltenDurchWillen352 true true h = offen) := by
  cases h <;> simp [verloren349, erhaltenDurchWillen352, Wertung.und, Wertung.oder, Wertung.nicht, ofBool]

/-- **Befund (§ 352 Satz 1):** Mit Hoffnung und Besitzwillen bleibt der Besitz an der verlorenen Sache erhalten, ohne Hoffnung nicht. -/
theorem hoffnung_erhaelt :
    erhaltenDurchWillen352 true true ja = ja ∧ erhaltenDurchWillen352 true true nein = nein ∧ erhaltenDurchWillen352 true false ja = nein := ⟨rfl, rfl, rfl⟩

/-- § 352 Satz 2: Der Besitz nach der Abwesenheit des Besitzers oder dem Eintritt der Unfähigkeit, einen Besitz zu erwerben. Beides hebt den bereits erworbenen Besitz nicht auf. -/
def besitzNachAbwesenheit352 (besitzVorher : Bool) (_abwesend _unfaehig : Bool) : Bool := besitzVorher

/-- **Befund (§ 352 Satz 2):** Abwesenheit und Unfähigkeit ändern den erworbenen Besitz nicht. -/
theorem abwesenheit_hebt_nicht_auf (b a u : Bool) : besitzNachAbwesenheit352 b a u = b := rfl

/-! ## § 350: Eingetragene Rechte und Liegenschaften -/

/-- § 350: Erlischt der Besitz? Nur bei Rechten und Unbeweglichem, die Gegenstand der öffentlichen Bücher sind (`imBuch`), wenn sie gelöscht (`geloescht`) oder auf den Namen eines Anderen eingetragen werden (`aufAnderenEingetragen`). `false`: der Tatbestand des § 350 ist nicht erfüllt (das heißt nicht, dass der Besitz bleibt). -/
def erloschenNach350 (imBuch geloescht aufAnderenEingetragen : Bool) : Bool :=
  imBuch && (geloescht || aufAnderenEingetragen)

/-- **Befund (§ 350):** Der Tatbestand ist genau dann erfüllt, wenn die Sache im Buch steht und gelöscht oder auf einen Anderen eingetragen wird. -/
theorem buch_loeschung_oder_umschreibung (b g a : Bool) :
    erloschenNach350 b g a = true ↔ (b = true ∧ (g = true ∨ a = true)) := by
  cases b <;> cases g <;> cases a <;> decide

/-! ## § 351: Andere Rechte -/

/-- Die Art der Widersetzlichkeit des Gegenteils (§ 351 Satz 1). -/
inductive Widersetzlichkeit where
  /-- Er erklärt, das, was er sonst geleistet hat, nicht mehr leisten zu wollen. -/
  | leistungVerweigert
  /-- Er duldet die Ausübung des Rechts eines Anderen nicht mehr. -/
  | ausuebungNichtGeduldet
  /-- Er achtet das Verbot, etwas zu unterlassen, nicht mehr. -/
  | verbotMissachtet
  deriving DecidableEq, Repr

/-- Die Lesarten zu § 351 (siehe Spannung im Dateikopf). -/
inductive Lesart351 where
  /-- Wortlaut: Widersetzlichkeit, es bewenden lassen, keine Klage auf Erhaltung des Besitzes. -/
  | wortlaut
  /-- RS0034309: Der Besitz endet nicht, solange er trotz der Widersetzlichkeit ausgeübt wird; eine nicht fristgerechte Klage zählt nicht. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 351 Satz 1: Endet der Besitz an dem Recht? `widersetzlichkeit`: Was der Gegenteil tut (`none`: nichts); `laesstEsBewenden`: Der Besitzer lässt es dabei bewenden; `eingeklagt`: Er hat die Erhaltung des Besitzes eingeklagt; `fristgerecht`: Die Klage war fristgerecht (nur für `rechtsprechung` erheblich); `weiterAusgeuebt`: Der Besitz wird ungeachtet der Widersetzlichkeit weiter ausgeübt (nur für `rechtsprechung` erheblich). -/
def besitzEndet351 (l : Lesart351) (widersetzlichkeit : Option Widersetzlichkeit) (laesstEsBewenden eingeklagt fristgerecht weiterAusgeuebt : Bool) : Bool :=
  match l with
  | .wortlaut => widersetzlichkeit.isSome && laesstEsBewenden && !eingeklagt
  | .rechtsprechung => widersetzlichkeit.isSome && laesstEsBewenden && !(eingeklagt && fristgerecht) && !weiterAusgeuebt

/-- **Befund (§ 351):** Ohne Widersetzlichkeit des Gegenteils endet der Besitz in keiner Lesart. -/
theorem ohne_widersetzlichkeit_nie (l : Lesart351) (b e f w : Bool) : besitzEndet351 l none b e f w = false := by
  cases l <;> simp [besitzEndet351]

/-- **Befund (Spannung zu § 351, RS0034309):** Ein Wegerecht wird weiter ausgeübt, obwohl der Verpflichtete ein Verbotsschild aufgestellt hat und der Besitzer nicht klagt: Nach dem Wortlaut endet der Besitz, nach der Rechtsprechung nicht. -/
theorem beispiel_weiter_ausgeuebt :
    besitzEndet351 .wortlaut (some .ausuebungNichtGeduldet) true false false true = true ∧
    besitzEndet351 .rechtsprechung (some .ausuebungNichtGeduldet) true false false true = false := ⟨rfl, rfl⟩

/-- **Befund (Spannung zu § 351, RS0034309):** Wird der Besitz nicht mehr ausgeübt und kommt die Klage zu spät, endet der Besitz nach der Rechtsprechung, nach dem Wortlaut nicht (es wurde eingeklagt). Ohne Klage endet er in beiden Lesarten. -/
theorem beispiel_verspaetete_klage :
    besitzEndet351 .wortlaut (some .leistungVerweigert) true true false false = false ∧
    besitzEndet351 .rechtsprechung (some .leistungVerweigert) true true false false = true ∧
    besitzEndet351 .wortlaut (some .leistungVerweigert) true false false false = true ∧
    besitzEndet351 .rechtsprechung (some .leistungVerweigert) true false false false = true := ⟨rfl, rfl, rfl, rfl⟩

/-- **Befund (§ 351 Satz 1 „es dabey bewenden läßt“):** Wehrt sich der Besitzer, indem er es nicht bewenden lässt, endet der Besitz in keiner Lesart. -/
theorem wehrt_sich_besitz_bleibt (l : Lesart351) (w : Widersetzlichkeit) (e f a : Bool) : besitzEndet351 l (some w) false e f a = false := by
  cases l <;> simp [besitzEndet351]

/-- § 351 Satz 2: Geht der Besitz durch den bloßen Nichtgebrauch des Rechts verloren? Nur in den im Gesetz bestimmten Verjährungsfällen (`verjaehrungsfall`). -/
def nichtgebrauchBeendetBesitz351 (verjaehrungsfall : Bool) : Bool := verjaehrungsfall

/-- **Befund (§ 351 Satz 2):** Der bloße Nichtgebrauch beendet den Besitz nicht, außer in einem gesetzlichen Verjährungsfall. -/
theorem nichtgebrauch_allein_nicht :
    nichtgebrauchBeendetBesitz351 false = false ∧ nichtgebrauchBeendetBesitz351 true = true := ⟨rfl, rfl⟩

end AustrianLawLean.ABGB.BesitzEnde
