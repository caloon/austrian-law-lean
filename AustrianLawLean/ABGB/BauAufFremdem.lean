import AustrianLawLean.Grundlagen.Wertung

/-!
# Bau auf fremdem Grund, fremde Materialien, Saat und Pflanzen (§§ 417 bis 420 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück, Vierter Abschnitt, Fortsetzung des künstlichen Zuwachses „insbesondere bey einem Baue“ und „III. Vermischter Zuwachs“: § 417 (`NOR12018145`), § 418 (`NOR12018146`), § 419 (`NOR12018147`) und § 420 (`NOR12019257`), alle unverändert seit 1. Jänner 1812. Die Verarbeitung (§§ 414 bis 416) steht in `ABGB.Verarbeitung`; § 367 (gutgläubiger Erwerb vom Nichtberechtigten) steht in `ABGB.Eigentum` und wird hier nur als Tatsache `nach367` übernommen.

Zitate:
* **§ 417 ABGB:** „Wenn jemand auf eigenem Boden ein Gebäude aufführet, und fremde Materialien dazu verwendet hat, so bleibt das Gebäude zwar sein Eigenthum; doch muß selbst ein redlicher Bauführer dem Beschädigten die Materialien, wenn er sie außer den im § 367 angeführten Verhältnissen an sich gebracht hat, nach dem gemeinen; ein unredlicher aber muß sie nach dem höchsten Preise, und überdieß noch allen anderweitigen Schaden ersetzen.“
* **§ 418 ABGB:** „Hat im entgegen gesetzen Falle jemand mit eigenen Materialien, ohne Wissen und Willen des Eigenthümers auf fremdem Grunde gebaut, so fällt das Gebäude dem Grundeigenthümer zu. Der redliche Bauführer kann den Ersatz der nothwendigen und nützlichen Kosten fordern; der unredliche wird gleich einem Geschäftsführer ohne Auftrag behandelt. Hat der Eigenthümer des Grundes die Bauführung gewußt, und sie nicht sogleich dem redlichen Bauführer untersagt, so kann er nur den gemeinen Werth für den Grund fordern.“
* **§ 419 ABGB:** „Ist das Gebäude auf fremdem Grunde, und aus fremden Materialien entstanden, so wächst auch in diesem Falle das Eigenthum desselben dem Grundeigenthümer zu. Zwischen dem Grundeigenthümer und dem Bauführer treten die nähmlichen Rechte und Verbindlichkeiten, wie in dem vorstehenden Paragraphe, ein, und der Bauführer muß dem vorigen Eigenthümer der Materialien, nach Beschaffenheit seiner redlichen oder unredlichen Absicht, den gemeinen oder den höchsten Werth ersetzen.“
* **§ 420 ABGB:** „Was bisher wegen der mit fremden Materialien aufgeführten Gebäude bestimmt worden ist, gilt auch für die Fälle, wenn ein Feld mit fremden Samen besäet, oder mit fremden Pflanzen besetzt worden ist. Ein solcher Zuwachs gehört dem Eigenthümer des Grundes, wenn anders die Pflanzen schon Wurzel geschlagen haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 417 (8 Treffer, alle gelesen), § 418 (88 Treffer, die ersten zehn gelesen), § 419 (1 Treffer, gelesen), § 420 (3 Treffer, alle gelesen). Nicht gelesen: die weiteren 78 Treffer zu § 418, VwGH und VfGH.
* **§ 418, OGH RS0011088** (`ECLI:AT:OGH0002:1984:RS0011088`, 3 Ob 585/84, zuletzt 1 Ob 58/23w): »Außerbücherlicher Eigentumserwerb an der Baufläche in Sinne des dritten Satzes des § 418 ABGB tritt nur ein, wenn der Grundeigentümer vom Bau weiß, ihn vorwerfbar dennoch nicht untersagt (sich also verschweigt) und der Bauführer redlich ist.« Siehe Spannungen.
* **§§ 417, 418, OGH RS0009865** (`ECLI:AT:OGH0002:1980:RS0009865`, zuletzt 9 Ob 97/25t): »Entscheidend dafür, ob ein Gebäude durch seine Errichtung kraft Gesetzes zum (unselbstständigen) Bestandteil des Grundes und damit Eigentum des Liegenschaftseigentümers wird, ist nicht, ob es ohne wesentliche Zerstörung der Substanz wieder demontiert werden kann, sondern die Belassungsabsicht des Erbauers.« **RS0015108** (`ECLI:AT:OGH0002:1994:RS0015108`, 3 Ob 144/93): »§ 418 ABGB kann nicht angewendet werden, wenn ein Superädifikat vorliegt.« **RS0009939:** Der Grundsatz, dass das Eigentum am Gebäude dem Grundeigentümer zufalle, schlage nicht durch, wenn das Gebäude nicht in der Absicht aufgeführt wurde, auf dem Grund zu bleiben (Superädifikat). **RS0015107:** Das Fehlen der Absicht dauernder Belassung ergebe sich aus dem äußeren Erscheinungsbild oder den Rechtsverhältnissen zwischen Grundeigentümer und Errichter. Siehe Spannungen.
* **§ 418, OGH RS0011052** (`ECLI:AT:OGH0002:1949:RS0011052`, zuletzt 1 Ob 58/23w): »Das Vorliegen einer Vereinbarung über die Bauführung zwischen Grundeigentümer und Bauführer schließt die Anwendung der subsidiären Vorschriften des § 418 ABGB aus […].« Das trägt `vereinbarung` in `anwendbar418`. **RS0009923:** Eine Vereinbarung über die Bauführung hindere den Grunderwerb des redlichen Bauführers nicht, wenn sich der Grundeigentümer an eine Vereinbarung über die Überlassung des Baugrundes nicht hält (nicht modelliert). **RS0009944:** Beruhe die Unterlassung des Bauverbotes auf einer ausdrücklichen Einwilligung des Grundeigentümers, sei § 418 letzter Satz nicht anwendbar (nicht modelliert; folgt aus der Einwilligung, nicht aus dem Schweigen).
* **Redlichkeit, OGH RS0103701** (`ECLI:AT:OGH0002:1996:RS0103701`, zuletzt 3 Ob 145/25g): »Redlichkeit wird bereits durch leichte Fahrlässigkeit ausgeschlossen.« **RS0012742** (`ECLI:AT:OGH0002:1938:RS0012742`, zuletzt 8 Ob 11/12v): »Redlich ist der Bauführer dann, wenn er mit Grund annehmen kann, dass der Eigentümer des fremden Grundes mit der Bauführung einverstanden ist.« Beide zusammen tragen `redlicherBauf418` (Annahme, siehe unten). **RS0010168:** Das Gericht prüfe nach freiem Ermessen die Sorgfaltsanforderungen beim Erwerb beweglicher Sachen (zu § 367, 368; nicht verwertet). **RS0044376:** Entfernung des Bauwerks nur bei schuldhaftem Überschreiten der Grenze (außerordentliche Revision nicht angenommen; nicht verwertet). **RS0012742:** Auf den Grenzüberbau sind die §§ 417 bis 419 anwendbar (nicht modelliert).
* **Weitere gelesene Rechtssätze zu § 418, nicht modelliert:** RS0037903 und RS0115858 (Schikane, Schikaneeinwand beim geringfügigen Grenzüberbau), RS0011102 (Schrebergartenhaus: Eigentumserwerb ohne Urkundenhinterlegung, Übertragung nur mit Hinterlegung), RS0011048 (§ 417: Bauunternehmen baut aufgrund eines Vertrages: der Liegenschaftseigentümer erwirbt rechtsgeschäftlich), RS0009870 (Zufahrtsrampe auf der Straße, Erlaubnis nur gegen jederzeitigen Widerruf).
* **§ 419, OGH RS0011090** (`ECLI:AT:OGH0002:1978:RS0011090`, 7 Ob 666/78): »Beim Bau auf fremden Grund mit fremden Baustoffen steht deren Eigentümer ein unmittelbarer Ersatzanspruch gegen den Eigentümer nicht zu.« Das trägt `unmittelbarerAnspruch419`.
* **§ 420, OGH RS0131338** (`ECLI:AT:OGH0002:2017:RS0131338`, 3 Ob 217/16g): »Die von der hA vertretene Nichtanwendung des § 420 ABGB erfordert eine Vereinbarung zwischen den Eigentümern des Grundes und der Pflanze(n), nach deren Inhalt die Verbindung der Pflanze(n) mit dem Erdreich nicht dauerhaft erfolgen soll. Da es sich um eine Ausnahme von der gesetzlichen Grundregel handelt, trifft insoweit jene Partei die Behauptungs- und Beweislast, die sich darauf beruft.« Siehe Spannungen. **RS0012758:** »Die in einer Baumschule auf Pachtgrund eingesetzten Pflanzen werden nicht Eigentum des Grundeigentümers.« **RS0002860:** Die in Töpfen gezogenen Pflanzen eines Handelsgärtners sind kein Zubehör; die in Grund und Boden verwurzelten Pflanzen seien als Zuwachs Bestandteil der Liegenschaft.

## Spannungen

### § 418: Das Gebäude fällt dem Grundeigentümer nach der Rechtsprechung nur bei Belassungsabsicht zu
**Art:** Einschränkung

**Wortlaut:** § 418 „Hat im entgegen gesetzen Falle jemand mit eigenen Materialien, ohne Wissen und Willen des Eigenthümers auf fremdem Grunde gebaut, so fällt das Gebäude dem Grundeigenthümer zu.“ (`NOR12018146`)

**Rechtsprechung:** OGH RS0009865 (Belassungsabsicht des Erbauers entscheidet), RS0015108: »§ 418 ABGB kann nicht angewendet werden, wenn ein Superädifikat vorliegt.«

**Modell:** `gebaeudeFaelltZu418` hat zwei Lesarten (`Lesart418`). Nach dem Wortlaut fällt das Gebäude immer dem Grundeigentümer zu; nach der Rechtsprechung nur bei Belassungsabsicht (ein Superädifikat bleibt beim Erbauer). Die Lesarten gehen genau dann auseinander, wenn die Belassungsabsicht nicht feststeht (`lesarten418_gebaeude_weichen_ab_gdw`).

### § 418 Satz 3: Der Grundeigentümer verliert den Grund nach der Rechtsprechung nur, wenn er das Bauen vorwerfbar nicht untersagt
**Art:** Einschränkung

**Wortlaut:** § 418 „Hat der Eigenthümer des Grundes die Bauführung gewußt, und sie nicht sogleich dem redlichen Bauführer untersagt, so kann er nur den gemeinen Werth für den Grund fordern.“ (`NOR12018146`)

**Rechtsprechung:** OGH RS0011088: »Außerbücherlicher Eigentumserwerb an der Baufläche in Sinne des dritten Satzes des § 418 ABGB tritt nur ein, wenn der Grundeigentümer vom Bau weiß, ihn vorwerfbar dennoch nicht untersagt (sich also verschweigt) und der Bauführer redlich ist.«

**Modell:** `nurGemeinerWert418` hat zwei Lesarten (`Lesart418`). Der Wortlaut verlangt Wissen, nicht sofortiges Untersagen und einen redlichen Bauführer; die Rechtsprechung verlangt zusätzlich, dass das Nichtuntersagen vorwerfbar ist. Die Lesarten gehen genau dann auseinander, wenn Wissen, Nichtuntersagen und die Redlichkeit (nicht verneint) vorliegen, das Nichtuntersagen aber nicht vorwerfbar ist (`lesarten418_satz3_weichen_ab_gdw`).

### § 420: Pflanzen mit Wurzel gehören dem Grundeigentümer nach der Rechtsprechung nicht bei vereinbarter nicht dauerhafter Verbindung
**Art:** Einschränkung

**Wortlaut:** § 420 „Ein solcher Zuwachs gehört dem Eigenthümer des Grundes, wenn anders die Pflanzen schon Wurzel geschlagen haben.“ (`NOR12019257`)

**Rechtsprechung:** OGH RS0131338: »Die von der hA vertretene Nichtanwendung des § 420 ABGB erfordert eine Vereinbarung zwischen den Eigentümern des Grundes und der Pflanze(n), nach deren Inhalt die Verbindung der Pflanze(n) mit dem Erdreich nicht dauerhaft erfolgen soll.« RS0012758: Pflanzen einer Baumschule auf Pachtgrund werden nicht Eigentum des Grundeigentümers.

**Modell:** `gehoertGrundeigentuemer420` hat zwei Lesarten (`Lesart420`). Der Wortlaut kennt nur die Wurzel als Voraussetzung; die Rechtsprechung nimmt bei einer Vereinbarung über die nicht dauerhafte Verbindung eine Ausnahme an (die Beweislast trägt, wer sich darauf beruft). Die Lesarten gehen genau dann auseinander, wenn die Pflanzen Wurzel geschlagen haben und eine solche Vereinbarung besteht (`lesarten420_weichen_ab_gdw`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 417 „nach dem gemeinen“: Das Wort „Preise“ fehlt im ersten Fall; gemeint ist offenbar der gemeine Preis. Wie er zu ermitteln ist (Zeitpunkt, Ort), sagt der Wortlaut nicht; das Modell nimmt die Beträge als Eingabe.
* § 417 „außer den im § 367 angeführten Verhältnissen“: Der Wortlaut sagt nicht, was für die Ersatzpflicht des redlichen Bauführers gilt, der die Materialien nach § 367 erworben hat; das Modell nimmt an, dass dann nach § 417 kein Ersatz zu leisten ist (`Ergebnis417.keinErsatz`).
* § 417 „ein unredlicher aber“: Ob die Ausnahme des § 367 auch für den unredlichen Bauführer gelten kann, sagt der Wortlaut nicht; das Modell wendet sie nur beim redlichen an (ein Erwerb nach § 367 setzt Redlichkeit voraus).
* § 418 „ohne Wissen und Willen des Eigenthümers“ gegen den dritten Satz „die Bauführung gewußt“: Satz 1 betrifft den Bau ohne Wissen, Satz 3 den Bau mit Wissen und ohne Untersagung; das Modell wertet Satz 3 unabhängig von der Voraussetzung des Satzes 1 (`nurGemeinerWert418`).
* § 418 „gleich einem Geschäftsführer ohne Auftrag“: Wie weit der Verweis auf die Geschäftsführung ohne Auftrag reicht, sagt der Wortlaut nicht; das Modell führt nur den Ausgang (`Ersatz418.wieGeschaeftsfuehrer`).
* § 418 „nothwendigen und nützlichen Kosten“: Die Abgrenzung und Höhe sagt der Wortlaut nicht; das Modell nimmt die beiden Beträge als Eingabe (`ersatz418`).
* § 419 „nähmlichen Rechte und Verbindlichkeiten“: Der Wortlaut verweist auf den „vorstehenden Paragraphe“ (§ 418) ohne Einschränkung; das Modell wendet `ersatz418` an (`kosten_wie_418`).
* § 419 „den gemeinen oder den höchsten Werth“: Anders als § 417 nennt der Wortlaut keinen weiteren Schaden beim unredlichen Bauführer; das Modell führt nur den höchsten Wert (`ersatzMaterial419`).
* § 420 „wenn anders die Pflanzen schon Wurzel geschlagen haben“: Was gilt, bevor die Wurzel geschlagen hat, sagt der Wortlaut nicht; das Modell führt den Ausgang „offen“.

## Befunde

* **§ 417: Auf eigenem Boden gebaute Gebäude bleiben Eigentum des Bauführers; der redliche Bauführer ersetzt die fremden Materialien nach dem gemeinen Preis (nicht, wenn er sie nach § 367 erworben hat), der unredliche nach dem höchsten Preis und überdies allen anderen Schaden (`gebaeudeEigentuemer`, `ersatz417`, `redlich_gemeiner_preis`, `unredlich_hoechster_preis_und_schaden`, `erwerb_nach_367_kein_ersatz`).**
* **§ 418: Wer mit eigenen Materialien ohne Wissen und Willen des Eigentümers auf fremdem Grund baut, verliert das Gebäude an den Grundeigentümer; der redliche Bauführer erhält die notwendigen und nützlichen Kosten, der unredliche wird wie ein Geschäftsführer ohne Auftrag behandelt (`anwendbar418`, `ersatz418`, `redlich_kosten`, `unredlich_geschaeftsfuehrer`, `redlicherBauf418`, `redlich_gdw`).**
* **§ 418 Satz 3: Wusste der Grundeigentümer vom Bau und untersagte er ihn dem redlichen Bauführer nicht sogleich, kann er nur den gemeinen Wert des Grundes fordern (`nurGemeinerWert418`, `lesarten418_satz3_weichen_ab_gdw`).**
* **§ 419: Bei fremdem Grund und fremden Materialien gilt § 418 zwischen Grundeigentümer und Bauführer, und der Bauführer ersetzt dem Materialeigentümer den gemeinen oder höchsten Wert; einen unmittelbaren Anspruch gegen den Grundeigentümer hat der Materialeigentümer nicht (`ersatzMaterial419`, `kosten_wie_418`, `unmittelbarerAnspruch419`).**
* **§ 420: Was für Gebäude gilt, gilt für Saat und Pflanzen; sie gehören dem Grundeigentümer, wenn die Pflanzen Wurzel geschlagen haben (`gehoertGrundeigentuemer420`, `wurzel_grundeigentuemer`, `ohne_wurzel_offen`).**

**Annahmen:** (1) „Redlich“ ist eine Wertung (`Wertung`, ohne Voreinstellung); alle anderen Voraussetzungen sind Tatsachen der Eingabe. (2) `redlicherBauf418` verbindet RS0012742 (redlich, wer mit Grund das Einverständnis annehmen kann) mit RS0103701 (leichte Fahrlässigkeit schließt Redlichkeit aus); beide Rechtssätze sind in der Rechtsprechung getrennt formuliert, die Verbindung ist eine Annahme des Modells. (3) Beträge sind natürliche Zahlen in Cent. (4) Die Ausnahme des § 367 in § 417 wird als Tatsache `nach367` geführt; die Voraussetzungen des § 367 sind nicht modelliert. (5) Die Rechtsprechung zum Superädifikat und zur Belassungsabsicht (RS0009865) ersetzt im Modell die Voraussetzung nicht, sondern wird als eigene Lesart geführt.

## Nicht modelliert

* Die Höhe des gemeinen und des höchsten Werts und die Abgrenzung der notwendigen und nützlichen Kosten, die Geschäftsführung ohne Auftrag (§§ 1037 ff), der Grenzüberbau (RS0012742, RS0044376), Schikane (RS0037903, RS0115858), die Urkundenhinterlegung (RS0011102), die Wirkung von Vereinbarungen im Einzelnen (RS0009923, RS0009944), die Einwilligung des Grundeigentümers (RS0009944), Verträge mit Bauunternehmern (RS0011048), die Zufahrtsrampe (RS0009870), die Beweislast zu § 420 im Prozess (nur als Hinweis) und der Zubehör- und Bestandteilsbegriff (RS0002860).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 417 bis 420 ABGB (Bau mit fremden Materialien, Bau auf fremdem Grund, Saat und Pflanzen), OGH RS0011088, RS0009865, RS0015108, RS0103701, RS0011090, RS0131338 | `gebaeude_folgt_dem_boden`, `redlich_gemeiner_preis`, `redlich_gdw`, `anwendbar418_gdw`, `lesarten418_satz3_weichen_ab_gdw`, `lesarten418_gebaeude_weichen_ab_gdw`, `anspruch_nur_gegen_bauf`, `lesarten420_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.BauAufFremdem

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 417 bis 419: Gebäude -/

/-- Wer nach den §§ 417 bis 419 Eigentümer des Gebäudes ist. -/
inductive Eigentuemer where
  /-- Der Bauführer (§ 417: Bau auf eigenem Boden). -/
  | bauf
  /-- Der Grundeigentümer (§§ 418, 419: Bau auf fremdem Grund). -/
  | grundeigentuemer
  deriving DecidableEq, Repr

/-- §§ 417 bis 419: Wem das Gebäude zufällt; `eigenerBoden`: Der Bauführer baut auf eigenem Boden. -/
def gebaeudeEigentuemer (eigenerBoden : Bool) : Eigentuemer :=
  if eigenerBoden then .bauf else .grundeigentuemer

/-- **Befund (§ 417 Satz 1, §§ 418, 419):** Auf eigenem Boden gehört das Gebäude dem Bauführer (auch mit fremden Materialien), auf fremdem dem Grundeigentümer. -/
theorem gebaeude_folgt_dem_boden :
    gebaeudeEigentuemer true = .bauf ∧ gebaeudeEigentuemer false = .grundeigentuemer := by
  decide

/-- Ergebnis des Ersatzes nach § 417. -/
inductive Ergebnis417 where
  /-- Nach § 417 ist kein Ersatz zu leisten (der Bauführer hat die Materialien nach § 367 erworben). -/
  | keinErsatz
  /-- Zu ersetzen ist der Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- Nicht entscheidbar, solange die Redlichkeit offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 417: Der Ersatz für fremde Materialien beim Bau auf eigenem Boden. `nach367`: Der Bauführer hat die Materialien in den Verhältnissen des § 367 erworben; `redlich`: Wertung der Redlichkeit; `gemein`, `hoechst`: gemeiner und höchster Preis; `schaden`: anderweitiger Schaden (jeweils in Cent). -/
def ersatz417 (nach367 : Bool) (redlich : Wertung) (gemein hoechst schaden : Nat) : Ergebnis417 :=
  match redlich with
  | ja => if nach367 then .keinErsatz else .betrag gemein
  | nein => .betrag (hoechst + schaden)
  | offen => .offen

/-- **Befund (§ 417 „nach dem gemeinen“):** Der redliche Bauführer, der die Materialien nicht nach § 367 erworben hat, ersetzt den gemeinen Preis. -/
theorem redlich_gemeiner_preis (g h s : Nat) : ersatz417 false ja g h s = .betrag g := rfl

/-- **Befund (§ 417 „höchsten Preise, und überdieß noch allen anderweitigen Schaden“):** Der unredliche Bauführer ersetzt den höchsten Preis und den weiteren Schaden. -/
theorem unredlich_hoechster_preis_und_schaden (n : Bool) (g h s : Nat) : ersatz417 n nein g h s = .betrag (h + s) := rfl

/-- **Befund (§ 417 „außer den im § 367 angeführten Verhältnissen“):** Wer die Materialien nach § 367 erworben hat, schuldet als redlicher Bauführer nach § 417 nichts. -/
theorem erwerb_nach_367_kein_ersatz (g h s : Nat) : ersatz417 true ja g h s = .keinErsatz := rfl

/-- **Befund (§ 417):** Ist die Redlichkeit offen, steht der Ersatz nicht fest. -/
theorem redlichkeit_offen_ersatz_offen (n : Bool) (g h s : Nat) : ersatz417 n offen g h s = .offen := rfl

/-- Die Redlichkeit des Bauführers (Annahme 2 im Dateikopf): Er darf mit Grund das Einverständnis des Grundeigentümers annehmen (RS0012742), und leichte Fahrlässigkeit fehlt (RS0103701). -/
def redlicherBauf418 (einverstaendnisMitGrund leichteFahrlaessigkeit : Wertung) : Wertung :=
  und einverstaendnisMitGrund (nicht leichteFahrlaessigkeit)

/-- **Befund (RS0012742, RS0103701):** Redlich ist der Bauführer genau dann, wenn er mit Grund das Einverständnis annehmen darf und keine leichte Fahrlässigkeit vorliegt. -/
theorem redlich_gdw (e f : Wertung) : redlicherBauf418 e f = ja ↔ (e = ja ∧ f = nein) := by
  cases e <;> cases f <;> decide

/-- **Befund (RS0103701):** Leichte Fahrlässigkeit schließt die Redlichkeit aus, was immer das Einverständnis ist, auch wenn es offen ist (Feststehend schlägt offen). -/
theorem leichte_fahrlaessigkeit_schliesst_aus (e : Wertung) : redlicherBauf418 e ja = nein := by
  cases e <;> rfl

/-- **Befund (RS0012742):** Ohne begründeten Glauben an das Einverständnis ist der Bauführer nicht redlich. -/
theorem ohne_grund_nicht_redlich (f : Wertung) : redlicherBauf418 nein f = nein := by
  cases f <;> rfl

/-- § 418 Satz 1, mit RS0011052: Greift die Vorschrift? `eigeneMaterialien`: Der Bauführer baut mit eigenen Materialien; `fremderGrund`: auf fremdem Grund; `ohneWissenUndWillen`: ohne Wissen und Willen des Eigentümers; `vereinbarung`: Es besteht eine Vereinbarung über die Bauführung (schließt die subsidiären Vorschriften aus, RS0011052). -/
def anwendbar418 (eigeneMaterialien fremderGrund ohneWissenUndWillen vereinbarung : Bool) : Bool :=
  eigeneMaterialien && fremderGrund && ohneWissenUndWillen && !vereinbarung

/-- **Befund (§ 418 Satz 1):** § 418 greift genau, wenn alle Tatbestandsmerkmale vorliegen und keine Vereinbarung besteht. -/
theorem anwendbar418_gdw (m g w v : Bool) :
    anwendbar418 m g w v = true ↔ (m = true ∧ g = true ∧ w = true ∧ v = false) := by
  cases m <;> cases g <;> cases w <;> cases v <;> decide

/-- Der Ersatz an den Bauführer nach § 418 Satz 2. -/
inductive Ersatz418 where
  /-- Der redliche Bauführer erhält den Ersatz der notwendigen und nützlichen Kosten in Cent. -/
  | betrag (cent : Nat)
  /-- Der unredliche Bauführer wird wie ein Geschäftsführer ohne Auftrag behandelt. -/
  | wieGeschaeftsfuehrer
  /-- Nicht entscheidbar, solange die Redlichkeit offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 418 Satz 2: Der Ersatz für den Bauführer; `notwendig` und `nuetzlich` sind die Kosten in Cent. -/
def ersatz418 (redlich : Wertung) (notwendig nuetzlich : Nat) : Ersatz418 :=
  match redlich with
  | ja => .betrag (notwendig + nuetzlich)
  | nein => .wieGeschaeftsfuehrer
  | offen => .offen

/-- **Befund (§ 418 „nothwendigen und nützlichen Kosten“):** Der redliche Bauführer erhält die Summe der notwendigen und nützlichen Kosten. -/
theorem redlich_kosten (n u : Nat) : ersatz418 ja n u = .betrag (n + u) := rfl

/-- **Befund (§ 418 „gleich einem Geschäftsführer ohne Auftrag“):** Der unredliche Bauführer wird wie ein Geschäftsführer ohne Auftrag behandelt, unabhängig von den Kosten. -/
theorem unredlich_geschaeftsfuehrer (n u : Nat) : ersatz418 nein n u = .wieGeschaeftsfuehrer := rfl

/-- Die Lesarten zu § 418 (siehe Spannungen im Dateikopf). -/
inductive Lesart418 where
  /-- Wortlaut. -/
  | wortlaut
  /-- OGH RS0009865, RS0015108, RS0011088. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 418 Satz 1 mit RS0009865 und RS0015108: Fällt das Gebäude dem Grundeigentümer zu? Wortlaut: ja. Rechtsprechung: nur bei Belassungsabsicht des Erbauers (sonst Superädifikat). -/
def gebaeudeFaelltZu418 (l : Lesart418) (belassungsabsicht : Wertung) : Wertung :=
  match l with
  | .wortlaut => ja
  | .rechtsprechung => belassungsabsicht

/-- **Befund (Spannung Einschränkung):** Die Lesarten gehen genau dann auseinander, wenn die Belassungsabsicht nicht feststeht. -/
theorem lesarten418_gebaeude_weichen_ab_gdw (b : Wertung) :
    gebaeudeFaelltZu418 .wortlaut b ≠ gebaeudeFaelltZu418 .rechtsprechung b ↔ b ≠ ja := by
  cases b <;> decide

/-- § 418 Satz 3 mit RS0011088: Kann der Grundeigentümer nur den gemeinen Wert für den Grund fordern? `weiss`: Er hat die Bauführung gewusst; `nichtSogleichUntersagt`: Er hat sie dem Bauführer nicht sogleich untersagt; `vorwerfbar`: Das Nichtuntersagen ist ihm vorwerfbar (RS0011088); `redlich`: Wertung der Redlichkeit des Bauführers. -/
def nurGemeinerWert418 (l : Lesart418) (weiss nichtSogleichUntersagt vorwerfbar : Bool) (redlich : Wertung) : Wertung :=
  und (ofBool (weiss && nichtSogleichUntersagt))
    (match l with
     | .wortlaut => redlich
     | .rechtsprechung => und redlich (ofBool vorwerfbar))

/-- **Befund (Spannung Einschränkung):** Die Lesarten gehen genau dann auseinander, wenn Wissen und Nichtuntersagen vorliegen, das Nichtuntersagen nicht vorwerfbar ist und die Redlichkeit nicht verneint ist. -/
theorem lesarten418_satz3_weichen_ab_gdw (w s v : Bool) (r : Wertung) :
    nurGemeinerWert418 .wortlaut w s v r ≠ nurGemeinerWert418 .rechtsprechung w s v r ↔
      (w = true ∧ s = true ∧ v = false ∧ r ≠ nein) := by
  cases w <;> cases s <;> cases v <;> cases r <;> decide

/-- **Befund (§ 418 Satz 3):** Wusste der Grundeigentümer nichts oder untersagte er den Bau sogleich, gilt Satz 3 in keiner Lesart. -/
theorem ohne_wissen_oder_untersagt_nie (l : Lesart418) (s v : Bool) (r : Wertung) :
    nurGemeinerWert418 l false s v r = nein := by
  cases l <;> cases s <;> cases v <;> cases r <;> decide

/-- **Befund (§ 418 Satz 3):** Untersagte der Grundeigentümer den Bau sogleich, gilt Satz 3 in keiner Lesart. -/
theorem sogleich_untersagt_nie (l : Lesart418) (w v : Bool) (r : Wertung) :
    nurGemeinerWert418 l w false v r = nein := by
  cases l <;> cases w <;> cases v <;> cases r <;> decide

/-! ## § 419: Fremde Materialien auf fremdem Grund -/

/-- § 419: Ersatz für den Materialeigentümer durch den Bauführer: gemeiner Wert (redlich) oder höchster Wert (unredlich); `none`: nicht entscheidbar, solange die Redlichkeit offen ist. -/
def ersatzMaterial419 (redlich : Wertung) (gemein hoechst : Nat) : Option Nat :=
  match redlich with
  | ja => some gemein
  | nein => some hoechst
  | offen => none

/-- **Befund (§ 419 „den gemeinen oder den höchsten Werth“):** Der redliche Bauführer ersetzt den gemeinen, der unredliche den höchsten Wert; bei offener Redlichkeit steht der Betrag nicht fest. -/
theorem material_ersatz_nach_redlichkeit (g h : Nat) :
    ersatzMaterial419 ja g h = some g ∧ ersatzMaterial419 nein g h = some h ∧ ersatzMaterial419 offen g h = none := by
  exact ⟨rfl, rfl, rfl⟩

/-- § 419 „nähmlichen Rechte und Verbindlichkeiten“: Die Rechte zwischen Grundeigentümer und Bauführer sind die des § 418. -/
def kostenersatzBauf419 (redlich : Wertung) (notwendig nuetzlich : Nat) : Ersatz418 :=
  ersatz418 redlich notwendig nuetzlich

/-- **Befund (§ 419):** Der Kostenersatz entspricht dem des § 418, für jede Redlichkeit. -/
theorem kosten_wie_418 (r : Wertung) (n u : Nat) : kostenersatzBauf419 r n u = ersatz418 r n u := rfl

/-- Wer gegenüber dem Materialeigentümer in Betracht kommt (§ 419). -/
inductive Schuldner419 where
  /-- Der Bauführer. -/
  | bauf
  /-- Der Grundeigentümer. -/
  | grundeigentuemer
  deriving DecidableEq, Repr

/-- § 419 mit RS0011090: Hat der Materialeigentümer gegen den Schuldner einen unmittelbaren Ersatzanspruch? Nur gegen den Bauführer. -/
def unmittelbarerAnspruch419 : Schuldner419 → Bool
  | .bauf => true
  | .grundeigentuemer => false

/-- **Befund (RS0011090):** Der Materialeigentümer hat einen unmittelbaren Ersatzanspruch gegen den Bauführer, nicht gegen den Grundeigentümer. -/
theorem anspruch_nur_gegen_bauf :
    unmittelbarerAnspruch419 .bauf = true ∧ unmittelbarerAnspruch419 .grundeigentuemer = false := by
  decide

/-! ## § 420: Saat und Pflanzen -/

/-- Die Lesarten zu § 420 (siehe Spannungen im Dateikopf). -/
inductive Lesart420 where
  /-- Wortlaut. -/
  | wortlaut
  /-- OGH RS0131338 und RS0012758. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 420 mit RS0131338: Gehört der Zuwachs (die Pflanzen) dem Eigentümer des Grundes? Ohne Wurzel regelt § 420 nichts (`offen`). Mit Wurzel: Wortlaut ja; Rechtsprechung nein bei einer Vereinbarung, dass die Verbindung mit dem Erdreich nicht dauerhaft sein soll (`vereinbarungNichtDauerhaft`). -/
def gehoertGrundeigentuemer420 (l : Lesart420) (wurzelGeschlagen vereinbarungNichtDauerhaft : Bool) : Wertung :=
  if wurzelGeschlagen then
    (match l with
     | .wortlaut => ja
     | .rechtsprechung => if vereinbarungNichtDauerhaft then nein else ja)
  else offen

/-- **Befund (§ 420 „Wurzel geschlagen“):** Haben die Pflanzen Wurzel geschlagen und besteht keine Vereinbarung, gehören sie in beiden Lesarten dem Grundeigentümer. -/
theorem wurzel_grundeigentuemer (l : Lesart420) : gehoertGrundeigentuemer420 l true false = ja := by
  cases l <;> rfl

/-- **Befund (§ 420, Grenze):** Ohne Wurzel regelt § 420 nichts, in beiden Lesarten und mit oder ohne Vereinbarung. -/
theorem ohne_wurzel_offen (l : Lesart420) (v : Bool) : gehoertGrundeigentuemer420 l false v = offen := by
  cases l <;> cases v <;> rfl

/-- **Befund (Spannung Einschränkung):** Die Lesarten gehen genau dann auseinander, wenn die Pflanzen Wurzel geschlagen haben und eine Vereinbarung über die nicht dauerhafte Verbindung besteht. -/
theorem lesarten420_weichen_ab_gdw (w v : Bool) :
    gehoertGrundeigentuemer420 .wortlaut w v ≠ gehoertGrundeigentuemer420 .rechtsprechung w v ↔ (w = true ∧ v = true) := by
  cases w <;> cases v <;> decide

/-- **Beispiele (§§ 417 bis 420):** Gemeiner Preis 1000, höchster Preis 1500, weiterer Schaden 200: redlicher Bauführer 1000, unredlicher 1700; Kosten 400 notwendig und 300 nützlich: 700; Superädifikat (Belassungsabsicht verneint): nach der Rechtsprechung fällt das Gebäude nicht zu; Baumschule auf Pachtgrund: nicht dem Grundeigentümer. -/
theorem beispiele_417_420 :
    ersatz417 false ja 1000 1500 200 = .betrag 1000 ∧ ersatz417 false nein 1000 1500 200 = .betrag 1700 ∧
    ersatz418 ja 400 300 = .betrag 700 ∧ ersatzMaterial419 nein 1000 1500 = some 1500 ∧
    gebaeudeFaelltZu418 .rechtsprechung nein = nein ∧ gebaeudeFaelltZu418 .wortlaut nein = ja ∧
    gehoertGrundeigentuemer420 .rechtsprechung true true = nein ∧ gehoertGrundeigentuemer420 .wortlaut true true = ja ∧
    nurGemeinerWert418 .wortlaut true true false ja = ja ∧ nurGemeinerWert418 .rechtsprechung true true false ja = nein ∧
    nurGemeinerWert418 .rechtsprechung true true true ja = ja ∧ anwendbar418 true true true false = true ∧
    anwendbar418 true true true true = false := by
  decide

/-- **Befund (§ 418 Satz 2):** Ist die Redlichkeit offen, steht der Ersatz nicht fest, gleich wie hoch die Kosten sind. -/
theorem offen_bleibt_offen418 (n u : Nat) : ersatz418 offen n u = .offen := rfl

end AustrianLawLean.ABGB.BauAufFremdem
