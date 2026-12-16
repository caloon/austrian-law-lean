import AustrianLawLean.Grundlagen.Wertung

/-!
# Erlöschen der Dienstbarkeiten: Allgemeines, Untergang, Vereinigung, Zeitablauf, Lebensalter eines Dritten (§§ 524 bis 528 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 524 (`NOR12018251`), § 525 (`NOR12018252`), § 526 (`NOR12018253`), § 527 (`NOR12018254`), § 528 (`NOR12018255`). Das Erlöschen der persönlichen Servituten und die Reallast (§§ 529, 530) stehen in `ABGB.ServitutPersoenlichErloeschen`. Die allgemeinen Erlöschensgründe der §§ 1444 bis 1450 stehen in `ABGB.ErloeschenVereinigung` und `ABGB.ErloeschenUntergang`; § 1449 und der Rechtssatz RS0012167 sind dort als Lesart zur befristeten Dienstbarkeit geführt (siehe Befunde zu § 527).

Zitate:
* **§ 524 ABGB:** „Die Servituten erlöschen im Allgemeinen auf diejenigen Arten, wodurch nach dem dritten und vierten Hauptstücke des dritten Theiles Rechte und Verbindlichkeiten überhaupt aufgehoben werden.“
* **§ 525 ABGB:** „Der Untergang des dienstbaren oder des herrschenden Grundes stellt zwar die Dienstbarkeit ein; sobald aber der Grund, oder das Gebäude wieder in den vorigen Stand gesetzt ist, erhält die Servitut wieder ihre vorige Kraft.“
* **§ 526 ABGB:** „Wenn das Eigenthum des dienstbaren und des herrschenden Grundes in Einer Person vereinigt wird, hört die Dienstbarkeit von selbst auf. Wird aber in der Folge Einer dieser vereinigten Gründe wieder veräußert, ohne daß inzwischen in den öffentlichen Büchern die Dienstbarkeit gelöschet worden; so ist der neue Besitzer des herrschenden Grundes befugt, die Servitut auszuüben.“
* **§ 527 ABGB:** „Hat das bloß zeitliche Recht desjenigen, der die Servitut bestellt hat, oder die Zeit, auf welche sie beschränkt worden ist, dem Servituts-Inhaber aus öffentlichen Büchern, oder auf eine andere Art bekannt seyn können; so hört nach Verlauf dieser Zeit die Servitut von selbst auf.“
* **§ 528 ABGB:** „Eine Servitut, welche jemanden bis zur Zeit, da ein Dritter ein bestimmtes Alter erreicht, verliehen wird, erlischt erst zu der bestimmten Zeit, obschon der Dritte vor diesem Alter verstorben ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 524 (23 Treffer, die ersten zehn gelesen, die übrigen 13 nicht abgefragt), § 525 (16 Treffer, die ersten zehn gelesen, die übrigen sechs nicht abgefragt), § 526 (10 Treffer, alle gelesen), § 527 (3 Treffer, alle gelesen), § 528 (0 Treffer). Nicht abgefragt: VwGH und VfGH.
* **§ 524, OGH RS0011842** (`ECLI:AT:OGH0002:1991:RS0011842`, zuletzt 2026): »Fruchtgenuß erlischt durch Verzicht des Berechtigten.« **RS0012149** (`ECLI:AT:OGH0002:1962:RS0012149`, zuletzt 2023): »Für den Verzicht auf eine Dienstbarkeit gilt nicht der Eintragungsgrundsatz.« Das Modell führt den Verzicht als Erlöschensanlass (`erlischtDurch524`).
* **§ 524, OGH RS0011778** (`ECLI:AT:OGH0002:1972:RS0011778`, zuletzt 2025): Ein Verstoß gegen die Pflicht zur schonenden Ausübung (§ 484) und gegen das Verbot, die Dienstbarkeit zu erweitern, stelle »keinen im Gesetz vorgesehenen Erlöschungsgrund der Servitut« dar. **RS0011688** (`ECLI:AT:OGH0002:1987:RS0011688`, zuletzt 2024): »Ein Ruhen der Rechtsausübung ändert am aufrechten Bestand der Dienstbarkeit selbst nichts.« **RS0011574** (`ECLI:AT:OGH0002:1950:RS0011574`, zuletzt 2025): »Eine Grunddienstbarkeit erlischt nicht durch die Möglichkeit, die mit der Dienstbarkeit verbundenen Vorteile auch auf anderem Weg erreichen zu können.«
* **§ 524, OGH RS0116757** (`ECLI:AT:OGH0002:2002:RS0116757`, zuletzt 2024): »Völlig zwecklos ist eine Dienstbarkeit nur dann, wenn sie ihren Sinn ganz verloren hat und die Ausübung der Dienstbarkeit nicht nur vorübergehend, sondern dauernd unmöglich geworden ist. Jeder auch nur einigermaßen ins Gewicht fallende Vorteil genügt für die Aufrechterhaltung des erworbenen Rechts.« **RS0011699** (`ECLI:AT:OGH0002:1963:RS0011699`, zuletzt 2023): Eine Dienstbarkeit erlösche zwar auch dann, wenn sie infolge Veränderung der Umstände dem herrschenden Gut keinen Vorteil mehr bringe; bei einer Wegeservitut aber nur, wenn die zur Verfügung gestellte Straße einen vollen Ersatz biete. Das Modell führt die Zwecklosigkeit als Wertung (Anlass voelligeZwecklosigkeit in `erlischtDurch524`) und den vollen Ersatz bei der Wegeservitut als Wertung (Anlass anderweitigerVorteil: ohne vollen Ersatz `nein`, mit ihm nur `offen`, weil der Rechtssatz „nur dann“ eine notwendige, keine hinreichende Bedingung nennt).
* **§ 524, OGH RS0012151** (`ECLI:AT:OGH0002:1984:RS0012151`, zuletzt 2025): »Eine nicht verbücherte, nicht offenkundige Dienstbarkeit erlischt durch den gutgläubigen Erwerb des belasteten Grundstückes.« Das Modell führt es (`erlischtDurchGutglaeubigenErwerb`). **RS0134467:** Bei entgeltlichen Dienstbarkeiten führe der Verzicht wegen des Synallagmas nicht zum Erlöschen der Pflicht zur Gegenleistung; nicht modelliert. **RS0011761, RS0135224** (je gelesen): Wasserbezugsrecht, Wegeservitut der Allgemeinheit; nicht modelliert.
* **§ 525, OGH RS0012162** (`ECLI:AT:OGH0002:1990:RS0012162`, zuletzt 2013): »Der Erlöschungsgrund des dauernden Untergangs der Sache entspricht dem Auflösungsgrund für Bestandverträge nach § 1112 ABGB […] Ein bloß vorübergehender Untergang bewirkt kein Erlöschen.« Das Modell führt es (`erlischtDurchUntergang`). **RS0012164** (`ECLI:AT:OGH0002:1977:RS0012164`, zuletzt 2013): Das Wiederaufleben setze nicht die Wiederherstellung der Sache »in völlig unveränderter Gewalt« voraus (so steht es wörtlich im RIS-Text), es genüge eine Erneuerung, welche die Ausübung wieder möglich erscheinen lasse. Siehe Spannungen. **RS0015001:** Bei Abtragung und Ersatz des Bauwerks durch ein anderes gehe das Dienstbarkeitsrecht nicht unter. **RS0012122, RS0116147, RS0116183, RS0011519, RS0011000** (je gelesen): Klage auf Erneuerung, Aufforstungsbescheid, Schichtrechte, Rücktritt aus wichtigem Grund, Fischereirecht; nicht modelliert.
* **§ 526, OGH RS0011628** (`ECLI:AT:OGH0002:1986:RS0011628`, zuletzt 2016): »Auch die nicht verbücherte offenkundige Servitut ruht während der Eigentümeridentität, wird aber bei Auseinanderfallen des Eigentums an den beiden Grundstücken sofort wirksam.« Siehe Spannungen. **RS0131628** (`ECLI:AT:OGH0002:2017:RS0131628`, zuletzt 2026): Bei Übereignung einer von zwei Liegenschaften desselben Eigentümers, von denen eine offenkundig der anderen diene und weiterhin dienen solle, entstehe »auch ohne spezifische Vereinbarung unmittelbar durch den Übertragungsakt eine (außerbücherliche) Dienstbarkeit«. **RS0011618** (`ECLI:AT:OGH0002:1984:RS0011618`, zuletzt 2026): im Kern dasselbe. Das ist eine Entstehung durch Übertragung, kein Wiederaufleben; nicht modelliert.
* **§ 526, OGH RS0122304** (`ECLI:AT:OGH0002:2007:RS0122304`, zuletzt 2024): »Das österreichische Sachenrecht sieht eine Eigentümerservitut nicht vor; eine solche kann daher nicht ins Grundbuch eingetragen werden.« **RS0142810:** Keine Begründung einer Grunddienstbarkeit, wenn herrschende und dienende Liegenschaft denselben Miteigentümern gehören. **RS0011528:** Dienstbarkeit eines Miteigentümers an der gemeinschaftlichen Sache ist möglich. **RS0131629, RS0012676, RS0078990, RS0010738** (je gelesen): Voraussetzung der Servitutsbegründung bei Aufhebung der Eigentümeridentität, Eigentumsfreiheitsklage gegen alle Miteigentümer, Eigentümerbaurecht, Belastungsverbot. Nicht modelliert.
* **§ 527, OGH RS0012167** (`ECLI:AT:OGH0002:1975:RS0012167`, zuletzt 2000): Die Erlöschung durch Zeitablauf sei nach § 527 ein Anwendungsfall des § 1449, ein »Endigungsgrund ist aber nur wirksam, wenn die zeitliche Beschränkung aus den öffentlichen Büchern ersichtlich, oder, soferne dies nicht der Fall ist, dem Servitutsberechtigten beim Erwerb der Servitut aus anderen Umständen bekannt war oder bei Anwendung pflichtgemässer Sorgfalt bekannt sein konnte«. **RS0012149** (siehe oben) und **RS0015000** (Auslegung und Beweislast, nur als Überschrift im Rechtssatz): gelesen, nicht modelliert.

## Spannungen

### § 525: Wiederaufleben nur bei Wiederherstellung „in den vorigen Stand“?
**Art:** Ergänzung

**Wortlaut:** § 525 „sobald aber der Grund, oder das Gebäude wieder in den vorigen Stand gesetzt ist, erhält die Servitut wieder ihre vorige Kraft.“ (`NOR12018252`)

**Rechtsprechung:** OGH RS0012164 (7 Ob 563/77, zuletzt 3 Ob 51/13s, 16. 4. 2013): »Das Wiederaufleben der Servitut setzt nicht die Wiederherstellung der Sache in völlig unveränderter Gewalt voraus; es genügt eine Erneuerung, welche die Ausübung der Dienstbarkeit wieder möglich erscheinen läßt.«

**Modell:** Nach dem Wortlaut lebt die Servitut auf, sobald der Grund oder das Gebäude „wieder in den vorigen Stand gesetzt“ ist; ist er es nicht, sagt der Wortlaut nichts (`Lesart525.wortlaut` gibt `offen`). Nach dem Rechtssatz genügt auch eine Erneuerung, welche die Ausübung wieder möglich erscheinen lässt (`Lesart525.rechtsprechung` gibt dann `ja`); eine Erneuerung, die das nicht tut, verneint der Rechtssatz nicht ausdrücklich (`offen`). Die Lesarten gehen genau bei einer Erneuerung auseinander, die die Ausübung wieder möglich erscheinen lässt, ohne den vorigen Stand herzustellen (`lesarten_525_weichen_ab`).

### § 526: Die nicht verbücherte Dienstbarkeit bei Vereinigung
**Art:** Ergänzung

**Wortlaut:** § 526 „Wenn das Eigenthum des dienstbaren und des herrschenden Grundes in Einer Person vereinigt wird, hört die Dienstbarkeit von selbst auf. Wird aber in der Folge Einer dieser vereinigten Gründe wieder veräußert, ohne daß inzwischen in den öffentlichen Büchern die Dienstbarkeit gelöschet worden; so ist der neue Besitzer des herrschenden Grundes befugt, die Servitut auszuüben.“ (`NOR12018253`)

**Rechtsprechung:** OGH RS0011628 (6 Ob 554/86, zuletzt 5 Ob 246/15k, 25. 8. 2016): »Auch die nicht verbücherte offenkundige Servitut ruht während der Eigentümeridentität, wird aber bei Auseinanderfallen des Eigentums an den beiden Grundstücken sofort wirksam.«

**Modell:** Der Wortlaut lässt die Befugnis des neuen Besitzers daran anknüpfen, dass die Dienstbarkeit „in den öffentlichen Büchern“ nicht gelöscht wurde; zur nicht verbücherten Dienstbarkeit sagt er nichts (`Lesart526.wortlaut` gibt `offen`). Der Rechtssatz lässt die nicht verbücherte offenkundige Servitut ruhen und bei Trennung wirksam werden (`Lesart526.rechtsprechung` gibt `ja` bei Offenkundigkeit). Die Lesarten gehen genau bei der nicht verbücherten, offenkundigen Dienstbarkeit auseinander (`lesarten_526_weichen_ab`). Der Rechtssatz sagt „ruht“, der Wortlaut „hört von selbst auf“; das Modell führt die Folge nur als Frage, ob die Servitut nach der Trennung wirksam ist. Die Befugnis des neuen Besitzers (`befugtNachVereinigung`) nimmt Verbücherung und Offenkundigkeit als Eingaben und stimmt mit dieser Frage überein (`befugnis_stimmt_mit_trennung_ueberein`); für eine nicht verbücherte Dienstbarkeit gibt auch sie nach dem Wortlaut `offen`.

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 524 verweist auf das dritte und vierte Hauptstück des dritten Teils des Gesetzes; die dort geregelten Erlöschensgründe (siehe `ABGB.ErloeschenVereinigung` und `ABGB.ErloeschenUntergang`) stehen nicht hier. Das Modell führt nur die in den gelesenen Rechtssätzen genannten Anlässe.
* § 525 sagt „stellt … ein“, die Rechtsprechung spricht vom »Erlöschungsgrund des dauernden Untergangs« und vom bloß vorübergehenden Untergang, der kein Erlöschen bewirke. Das Modell führt beides getrennt: die Einstellung nach dem Wortlaut (`eingestelltDurchUntergang`), das Erlöschen bei Dauer (`erlischtDurchUntergang`).
* § 526 sagt „in Einer Person vereinigt“; ob Miteigentum ausreicht, ist nicht modelliert (RS0142810, RS0011528).
* § 527 sagt „bekannt seyn können“: Es genügt Erkennbarkeit. Zur nicht erkennbaren Befristung sagt der Wortlaut nichts; der Rechtssatz RS0012167 verlangt Ersichtlichkeit oder Kenntnis (`Lesart527`).
* § 527 nennt zwei Alternativen („das bloß zeitliche Recht desjenigen, der die Servitut bestellt hat“, „die Zeit, auf welche sie beschränkt worden ist“) mit derselben Rechtsfolge; das Modell führt beide als eine Eingabe (Frist abgelaufen, Zeit erkennbar).
* § 528 sagt „erlischt erst zu der bestimmten Zeit“; ob der bestimmte Tag selbst noch zur Dauer gehört, sagt der Wortlaut nicht. Das Modell lässt die Servitut mit Erreichen des Zeitpunkts erlöschen (Annahme). Der Tod des Dritten geht nicht in die Rechnung ein, weil § 528 ihn für unbeachtlich erklärt.

## Befunde

* **§ 524: Verzicht und gutgläubiger Erwerb einer weder verbücherten noch offenkundigen Dienstbarkeit lassen sie erlöschen; ein Verstoß gegen die Ausübungsschranken, das bloße Ruhen und die Möglichkeit anderweitigen Vorteils lassen sie bestehen; bei einer Wegeservitut erlischt sie nur, wenn die Straße vollen Ersatz bietet (dann sagt der Rechtssatz nur, dass es möglich ist); völlige Zwecklosigkeit lässt sie nur dann erlöschen, wenn sie feststeht (`erlischtDurch524`, `gutglaeubiger_erwerb_gdw`, `ruhen_laesst_bestehen`, `wegeservitut_nur_bei_vollem_ersatz`, `zwecklos_folgt_wertung`).**
* **§ 525: Der Untergang stellt die Dienstbarkeit ein, die Wiederherstellung hebt die Einstellung wieder auf; vorübergehender Untergang lässt sie nicht erlöschen (`eingestellt_gdw`, `wiederherstellung_hebt_auf`, `voruebergehend_kein_erloeschen`, `lesarten_525_weichen_ab`).**
* **§ 526: Bei Vereinigung ohne spätere Veräußerung hört die Dienstbarkeit auf; wird einer der Gründe veräußert und die Dienstbarkeit nicht gelöscht, ist der Besitzer des herrschenden Grundes befugt, wenn sie verbüchert war; war sie nicht verbüchert, sagt der Wortlaut nichts (`offen`) und erst die Rechtsprechung lässt die offenkundige Dienstbarkeit genügen (`vereinigung_ohne_veraeusserung`, `befugnis_gdw`, `befugnis_stimmt_mit_trennung_ueberein`, `geloescht_ohne_verbuecherung_offen`, `lesarten_526_weichen_ab`).**
* **§ 527: Hat die Zeit dem Inhaber bekannt sein können, hört die Servitut nach Fristablauf von selbst auf; zur nicht erkennbaren Befristung sagt der Wortlaut nichts (`offen`), erst die Rechtsprechung (RS0012167) macht die Erkennbarkeit zur Voraussetzung der Wirksamkeit und verneint das Erlöschen sonst (`erlischt_527_gdw`, `unbekannt_wortlaut_offen`). Die Lesart zu § 1449 in `ABGB.ErloeschenUntergang`, die diese Bedingung aus RS0012167 übernimmt, stützt sich damit auf den Rechtssatz, nicht auf den Wortlaut des § 527.**
* **§ 528: Die Servitut besteht bis zur bestimmten Zeit; der Tod des Dritten geht in die Rechnung nicht ein (`besteht_gdw`, `erloschen_ab_zeitpunkt`).**
* **Nicht-Leerheit:** `beispiele_524`, `beispiele_525_526`, `beispiele_527_528` erreichen jeden Ausgang.

**Annahmen:** (1) Alle Tatsachen sind Eingaben, Wertungen (Zwecklosigkeit, dauernder Untergang, voller Ersatz durch die Straße bei der Wegeservitut, Erneuerung, die die Ausübung wieder möglich erscheinen lässt) sind nie vorbelegt. (2) Zeitpunkte sind Tage als natürliche Zahlen; ein Zeitpunkt „erreicht“ heißt, der Tag ist da. (3) Die Rechtsprechungslesarten nennen nur Offenkundigkeit; für nicht offenkundige, nicht verbücherte Dienstbarkeiten bleibt es bei `offen`. (4) Ob die Dienstbarkeit verbüchert und offenkundig ist, ist bei § 526 Eingabe; ohne Verbücherung gibt der Wortlaut `offen`.

## Nicht modelliert

* § 524: die Erlöschensgründe der §§ 1412 ff im Einzelnen (siehe `ABGB.ErloeschenVereinigung`), Ersitzung der Freiheit (§ 1488, siehe `ABGB.VerjaehrungPfandDienstbarkeit`), die Beurteilung, ob die Straße vollen Ersatz bietet (Eingabe) und wann ein Erlöschen bei vollem Ersatz tatsächlich eintritt (RS0011699 nennt nur die notwendige Bedingung), die Gegenleistung bei Verzicht (RS0134467).
* § 525: die Klage auf Erneuerung (RS0012122), die Frage, ob eine Abtragung samt Ersatzbau den Untergang bedeutet (RS0015001), die Beurteilung des dauernden Untergangs nach § 1112 (RS0012162).
* § 526: die Entstehung einer außerbücherlichen Dienstbarkeit durch Übereignung (RS0131628, RS0011618), Miteigentum (RS0142810, RS0011528), die Löschung im Grundbuch, die Wirkung von Belastungsverboten.
* § 527: die Auslegung und die Beweislast (RS0015000), die auflösende Bedingung als Befristung, die Unterscheidung der zwei Alternativen des Tatbestands (zeitlich beschränktes Recht des Bestellers, Befristung der Servitut selbst) mit gleicher Rechtsfolge: Das Modell führt sie in einer Eingabe zusammen, weil die Folge nicht verschieden ist.
* § 528: das Alter des Dritten als Rechenregel (Geburtsdatum), die Fristberechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 524 bis 528 ABGB (Erlöschen von Dienstbarkeiten: Gründe, Untergang, Vereinigung, Nichtausübung), OGH RS0012164, RS0011628 | `erlischtDurch524`, `gutglaeubiger_erwerb_gdw`, `ruhen_laesst_bestehen`, `zwecklos_folgt_wertung`, `eingestellt_gdw`, `wiederherstellung_hebt_auf`, `voruebergehend_kein_erloeschen`, `lesarten_525_weichen_ab`, `vereinigung_ohne_veraeusserung`, `befugnis_gdw`

namespace AustrianLawLean.ABGB.ServitutErloeschenGruende

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 524: Erlöschensanlässe nach der Rechtsprechung -/

/-- Ein Anlass, an dem sich die Frage stellt, ob die Dienstbarkeit erlischt (§ 524 und die gelesenen Rechtssätze). -/
inductive Anlass524 where
  /-- Verzicht des Berechtigten (RS0011842; kein Eintragungsgrundsatz, RS0012149). -/
  | verzicht
  /-- Verstoß gegen die schonende Ausübung (§ 484) oder die Erweiterung (RS0011778). -/
  | verstossGegenAusuebungsschranken
  /-- Ruhen der Rechtsausübung (RS0011688). -/
  | ruhenDerAusuebung
  /-- Die Vorteile sind auch auf anderem Weg erreichbar (RS0011574). Bei einer Wegeservitut bietet die zur Verfügung gestellte Straße vielleicht vollen Ersatz (RS0011699): wegeservitut sagt, ob es eine Wegeservitut ist, vollerErsatz (Wertung), ob die Straße nach Lage und Beschaffenheit vollen Ersatz bietet. -/
  | anderweitigerVorteil (wegeservitut : Bool) (vollerErsatz : Wertung)
  /-- Die Dienstbarkeit ist völlig zwecklos geworden (RS0116757; Wertung). -/
  | voelligeZwecklosigkeit (zwecklos : Wertung)
  deriving DecidableEq, Repr

/-- Erlischt die Dienstbarkeit aus dem Anlass? Verzicht `ja`; Verstoß und Ruhen `nein`. Anderweitiger Vorteil: `nein` (RS0011574); bei einer Wegeservitut nach RS0011699 nur dann ein Erlöschen anzunehmen, wenn die Straße vollen Ersatz bietet: Bietet sie ihn feststehend nicht, `nein`, sonst sagt der Rechtssatz nur, dass es dann möglich ist (`offen`). Völlige Zwecklosigkeit so, wie die Wertung ausfällt. -/
def erlischtDurch524 : Anlass524 → Wertung
  | .verzicht => ja
  | .verstossGegenAusuebungsschranken => nein
  | .ruhenDerAusuebung => nein
  | .anderweitigerVorteil weg ersatz =>
      if weg then (match ersatz with | .nein => nein | _ => offen) else nein
  | .voelligeZwecklosigkeit z => z

/-- **Befund (RS0011688, RS0011778, RS0011574):** Weder ein Verstoß noch das Ruhen noch ein anderweitiger Vorteil (außer bei einer Wegeservitut) lässt die Dienstbarkeit erlöschen. -/
theorem ruhen_laesst_bestehen (e : Wertung) :
    erlischtDurch524 .ruhenDerAusuebung = nein ∧ erlischtDurch524 .verstossGegenAusuebungsschranken = nein ∧
    erlischtDurch524 (.anderweitigerVorteil false e) = nein := by
  cases e <;> decide

/-- **Befund (RS0011699):** Bei einer Wegeservitut erlischt die Dienstbarkeit nur, wenn die Straße vollen Ersatz bietet: Bietet sie ihn feststehend nicht, besteht die Dienstbarkeit; bietet sie ihn, sagt der Rechtssatz nur, dass das Erlöschen dann möglich ist. -/
theorem wegeservitut_nur_bei_vollem_ersatz :
    erlischtDurch524 (.anderweitigerVorteil true nein) = nein ∧ erlischtDurch524 (.anderweitigerVorteil true ja) = offen ∧
    erlischtDurch524 (.anderweitigerVorteil true offen) = offen := by
  decide

/-- **Befund (RS0116757):** Die völlige Zwecklosigkeit lässt die Dienstbarkeit genau so erlöschen, wie die Wertung ausfällt. -/
theorem zwecklos_folgt_wertung (z : Wertung) : erlischtDurch524 (.voelligeZwecklosigkeit z) = z := rfl

/-- RS0012151: Eine nicht verbücherte, nicht offenkundige Dienstbarkeit erlischt durch den gutgläubigen Erwerb des belasteten Grundstücks. -/
def erlischtDurchGutglaeubigenErwerb (verbuechert offenkundig gutglaeubigerErwerb : Bool) : Wertung :=
  if !verbuechert && !offenkundig && gutglaeubigerErwerb then ja else offen

/-- **Befund (RS0012151):** Der gutgläubige Erwerb lässt die Dienstbarkeit feststehend genau dann erlöschen, wenn sie weder verbüchert noch offenkundig war und der Erwerb gutgläubig ist; sonst trifft der Rechtssatz keine Aussage (`offen`). -/
theorem gutglaeubiger_erwerb_gdw (v o g : Bool) :
    erlischtDurchGutglaeubigenErwerb v o g = ja ↔ (v = false ∧ o = false ∧ g = true) := by
  cases v <;> cases o <;> cases g <;> decide

/-- **Beispiele (§ 524, jeder Ausgang):** `ja`, `nein` und `offen` kommen vor. -/
theorem beispiele_524 :
    erlischtDurch524 .verzicht = ja ∧ erlischtDurch524 .ruhenDerAusuebung = nein ∧
    erlischtDurch524 (.voelligeZwecklosigkeit offen) = offen ∧ erlischtDurch524 (.voelligeZwecklosigkeit ja) = ja ∧
    erlischtDurch524 (.anderweitigerVorteil false ja) = nein ∧ erlischtDurch524 (.anderweitigerVorteil true ja) = offen ∧
    erlischtDurchGutglaeubigenErwerb false false true = ja ∧ erlischtDurchGutglaeubigenErwerb true false true = offen ∧
    erlischtDurchGutglaeubigenErwerb false true true = offen ∧ erlischtDurchGutglaeubigenErwerb false false false = offen := by
  decide

/-! ## § 525: Untergang des dienstbaren oder herrschenden Grundes -/

/-- § 525 nach dem Wortlaut: Stellt der Untergang die Dienstbarkeit ein? Ja, solange der Grund oder das Gebäude nicht wieder in den vorigen Stand gesetzt ist. -/
def eingestelltDurchUntergang (untergegangen wiederHergestellt : Bool) : Bool := untergegangen && !wiederHergestellt

/-- RS0012162: Der Untergang lässt die Dienstbarkeit erlöschen, wenn er dauernd ist; ein bloß vorübergehender bewirkt kein Erlöschen. -/
def erlischtDurchUntergang (dauernd : Wertung) : Wertung := dauernd

/-- **Befund (§ 525):** Eingestellt ist die Dienstbarkeit genau dann, wenn Grund oder Gebäude untergegangen und nicht wiederhergestellt sind. -/
theorem eingestellt_gdw (u w : Bool) : eingestelltDurchUntergang u w = true ↔ (u = true ∧ w = false) := by
  cases u <;> cases w <;> decide

/-- **Befund (§ 525 Halbsatz 2):** Die Wiederherstellung hebt die Einstellung auf, bei jedem Untergang. -/
theorem wiederherstellung_hebt_auf (u : Bool) : eingestelltDurchUntergang u true = false := by
  cases u <;> rfl

/-- **Befund (RS0012162):** Ein feststehend bloß vorübergehender Untergang lässt die Dienstbarkeit nicht erlöschen. -/
theorem voruebergehend_kein_erloeschen : erlischtDurchUntergang nein = nein := rfl

/-- Lesarten zum Wiederaufleben (siehe Spannungen). -/
inductive Lesart525 where
  /-- Wortlaut: Wiederherstellung „in den vorigen Stand“. -/
  | wortlaut
  /-- OGH RS0012164: Auch eine Erneuerung, welche die Ausübung wieder möglich erscheinen lässt. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 525: Lebt die Dienstbarkeit wieder auf? Ist der vorige Stand hergestellt, `ja` (Wortlaut „sobald“). Sonst sagt der Wortlaut nichts (`offen`); die Rechtsprechung (RS0012164) lässt auch eine Erneuerung genügen, die die Ausübung wieder möglich erscheinen lässt (Wertung): `ja`; eine Erneuerung, die das nicht tut, verneint der Rechtssatz nicht ausdrücklich (`offen`). -/
def lebtWiederAuf (l : Lesart525) (vorigerStand : Bool) (erneuerungMachtAusuebungMoeglich : Wertung) : Wertung :=
  if vorigerStand then ja
  else match l with
    | .wortlaut => offen
    | .rechtsprechung => (match erneuerungMachtAusuebungMoeglich with | .ja => ja | _ => offen)

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau dann auseinander, wenn der vorige Stand nicht hergestellt ist und feststeht, dass die Erneuerung die Ausübung wieder möglich erscheinen lässt. -/
theorem lesarten_525_weichen_ab (v : Bool) (e : Wertung) :
    lebtWiederAuf .wortlaut v e ≠ lebtWiederAuf .rechtsprechung v e ↔ (v = false ∧ e = ja) := by
  cases v <;> cases e <;> decide

/-! ## § 526: Vereinigung -/

/-- Lesarten zur nicht verbücherten Dienstbarkeit (siehe Spannungen). -/
inductive Lesart526 where
  /-- Wortlaut: Die Befugnis knüpft an die fehlende Löschung in den öffentlichen Büchern an. -/
  | wortlaut
  /-- OGH RS0011628: Auch die nicht verbücherte offenkundige Servitut ruht und wird bei Trennung wirksam. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 526: Ist die Servitut nach der Trennung der vereinigten Gründe wirksam, wenn sie nicht verbüchert war? Verbüchert und nicht gelöscht: `ja` (Wortlaut). Nicht verbüchert: Wortlaut `offen`; Rechtsprechung `ja`, wenn offenkundig, sonst `offen`. -/
def wirdBeiTrennungWirksam (l : Lesart526) (verbuechert offenkundig : Bool) : Wertung :=
  if verbuechert then ja
  else match l with
    | .wortlaut => offen
    | .rechtsprechung => if offenkundig then ja else offen

/-- Die Lage nach § 526. Keine Voreinstellungen. -/
structure Vereinigung where
  /-- Eigentum am dienstbaren und am herrschenden Grund ist in einer Person vereinigt. -/
  vereinigt : Bool
  /-- Einer der vereinigten Gründe wurde in der Folge wieder veräußert. -/
  spaeterVeraeussert : Bool
  /-- Die Dienstbarkeit wurde inzwischen in den öffentlichen Büchern gelöscht. Das setzt voraus, dass sie eingetragen war (`verbuechert`); die Eingabe gelöscht, aber nie verbüchert ist widersprüchlich, das Modell sagt dazu nichts (`offen`). -/
  geloescht : Bool
  /-- Die Dienstbarkeit war in den öffentlichen Büchern eingetragen (verbüchert), auch wenn sie inzwischen gelöscht sein mag. -/
  verbuechert : Bool
  /-- Die Dienstbarkeit ist offenkundig (nur für die Rechtsprechungslesart bei nicht verbücherter Dienstbarkeit von Belang). -/
  offenkundig : Bool

/-- § 526: Ist der Besitzer des herrschenden Grundes befugt, die Servitut auszuüben? Ohne Vereinigung trifft § 526 keine Aussage (`offen`). Vereinigt und nicht veräußert: `nein` (die Dienstbarkeit hört auf). Gelöscht, aber nie verbüchert (widersprüchliche Eingabe): `offen`. Veräußert und gelöscht: `nein`; das gilt nur für die Befugnis nach § 526, nicht für eine mögliche Neubegründung durch die Übereignung (RS0131628, nicht modelliert). Veräußert und nicht gelöscht: wie `wirdBeiTrennungWirksam` (verbüchert `ja`; nicht verbüchert Wortlaut `offen`, Rechtsprechung `ja` bei Offenkundigkeit). -/
def befugtNachVereinigung (l : Lesart526) (v : Vereinigung) : Wertung :=
  if !v.vereinigt then offen
  else if !v.spaeterVeraeussert then nein
  else if v.geloescht && !v.verbuechert then offen
  else if v.geloescht then nein
  else wirdBeiTrennungWirksam l v.verbuechert v.offenkundig

/-- **Befund (§ 526 Satz 1):** Wird nach der Vereinigung kein Grund veräußert, besteht keine Befugnis. -/
theorem vereinigung_ohne_veraeusserung (l : Lesart526) (g vb o : Bool) :
    befugtNachVereinigung l ⟨true, false, g, vb, o⟩ = nein := by
  cases g <;> rfl

/-- **Befund (§ 526, Grenze):** Gelöscht, aber nie verbüchert ist eine widersprüchliche Eingabe: Das Modell sagt dazu nichts; gelöscht und verbüchert gewesen: keine Befugnis. -/
theorem geloescht_ohne_verbuecherung_offen (l : Lesart526) (o : Bool) :
    befugtNachVereinigung l ⟨true, true, true, false, o⟩ = offen ∧
    befugtNachVereinigung l ⟨true, true, true, true, o⟩ = nein := by
  cases l <;> cases o <;> decide

/-- **Befund (§ 526 Satz 2):** Die Befugnis besteht feststehend genau dann, wenn vereinigt wurde, einer der Gründe veräußert und die Dienstbarkeit nicht gelöscht wurde, und sie verbüchert oder (nur nach der Rechtsprechung) offenkundig ist. -/
theorem befugnis_gdw (l : Lesart526) (v : Vereinigung) :
    befugtNachVereinigung l v = ja ↔
      (v.vereinigt = true ∧ v.spaeterVeraeussert = true ∧ v.geloescht = false ∧
        (v.verbuechert = true ∨ (l = .rechtsprechung ∧ v.offenkundig = true))) := by
  obtain ⟨a, b, c, d, e⟩ := v
  cases l <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- **Befund (§ 526, Wortlaut):** Eine verbücherte, nicht gelöschte Dienstbarkeit ist nach Vereinigung und Veräußerung in beiden Lesarten befugt; eine nicht verbücherte nur nach der Rechtsprechung bei Offenkundigkeit, nach dem Wortlaut sagt die Norm nichts (kein Widerspruch zu `wirdBeiTrennungWirksam`). -/
theorem befugnis_stimmt_mit_trennung_ueberein (l : Lesart526) (vb o : Bool) :
    befugtNachVereinigung l ⟨true, true, false, vb, o⟩ = wirdBeiTrennungWirksam l vb o := by
  rfl

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau bei der nicht verbücherten, offenkundigen Dienstbarkeit auseinander. -/
theorem lesarten_526_weichen_ab (v o : Bool) :
    wirdBeiTrennungWirksam .wortlaut v o ≠ wirdBeiTrennungWirksam .rechtsprechung v o ↔ (v = false ∧ o = true) := by
  cases v <;> cases o <;> decide

/-- **Befund (§ 526, Wortlaut):** Ist die Dienstbarkeit verbüchert und nicht gelöscht, wird sie bei der Trennung wirksam, in beiden Lesarten und gleich ob offenkundig. -/
theorem verbuechert_wird_wirksam (l : Lesart526) (o : Bool) : wirdBeiTrennungWirksam l true o = ja := by
  cases l <;> rfl

/-- **Beispiele (§ 525 und § 526, jeder Ausgang):** Untergang eingestellt und aufgehoben; Wiederaufleben nach Wortlaut und Rechtsprechung; Befugnis nach Vereinigung. -/
theorem beispiele_525_526 :
    eingestelltDurchUntergang true false = true ∧ eingestelltDurchUntergang true true = false ∧
    eingestelltDurchUntergang false false = false ∧
    lebtWiederAuf .wortlaut true nein = ja ∧ lebtWiederAuf .wortlaut false ja = offen ∧
    lebtWiederAuf .rechtsprechung false ja = ja ∧
    lebtWiederAuf .rechtsprechung false nein = offen ∧ lebtWiederAuf .rechtsprechung false offen = offen ∧
    befugtNachVereinigung .wortlaut ⟨true, true, false, true, false⟩ = ja ∧
    befugtNachVereinigung .wortlaut ⟨true, true, false, false, true⟩ = offen ∧
    befugtNachVereinigung .rechtsprechung ⟨true, true, false, false, true⟩ = ja ∧
    befugtNachVereinigung .rechtsprechung ⟨true, true, false, false, false⟩ = offen ∧
    befugtNachVereinigung .wortlaut ⟨true, true, true, true, false⟩ = nein ∧
    befugtNachVereinigung .wortlaut ⟨true, false, false, true, false⟩ = nein ∧
    befugtNachVereinigung .wortlaut ⟨false, true, false, true, false⟩ = offen ∧
    wirdBeiTrennungWirksam .rechtsprechung false true = ja ∧ wirdBeiTrennungWirksam .wortlaut false true = offen ∧
    wirdBeiTrennungWirksam .rechtsprechung false false = offen := by
  decide

/-! ## § 527: Zeitablauf -/

/-- Lesarten zur nicht erkennbaren Befristung (siehe Wortlautfragen). -/
inductive Lesart527 where
  /-- Wortlaut: nennt nur den Fall, dass die Zeit dem Inhaber bekannt sein konnte. -/
  | wortlaut
  /-- OGH RS0012167: Der Endigungsgrund ist nur wirksam bei Ersichtlichkeit oder Kenntnis. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 527: Hört die Servitut nach Ablauf der Zeit von selbst auf? `ja`, wenn die Zeit dem Inhaber aus den öffentlichen Büchern oder auf andere Art bekannt sein konnte und sie abgelaufen ist; ist sie abgelaufen, die Zeit aber nicht erkennbar, gibt der Wortlaut `offen`, die Rechtsprechung `nein`; vor Ablauf `nein`. -/
def erlischt527 (l : Lesart527) (zeitBekanntSeinKonnte fristAbgelaufen : Bool) : Wertung :=
  if !fristAbgelaufen then nein
  else if zeitBekanntSeinKonnte then ja
  else match l with
    | .wortlaut => offen
    | .rechtsprechung => nein

/-- **Befund (§ 527):** Die Servitut erlischt feststehend genau dann, wenn die Zeit dem Inhaber bekannt sein konnte und abgelaufen ist, in beiden Lesarten. -/
theorem erlischt_527_gdw (l : Lesart527) (b f : Bool) :
    erlischt527 l b f = ja ↔ (b = true ∧ f = true) := by
  cases l <;> cases b <;> cases f <;> decide

/-- **Befund (§ 527, Wortlautfrage):** Ist die Frist abgelaufen, die Zeit aber nicht erkennbar, sagt der Wortlaut nichts, die Rechtsprechung verneint. -/
theorem unbekannt_wortlaut_offen :
    erlischt527 .wortlaut false true = offen ∧ erlischt527 .rechtsprechung false true = nein := by
  decide

/-! ## § 528: Servitut bis zum Erreichen eines Alters durch einen Dritten -/

/-- § 528: Besteht die Servitut am Tag `heute`, wenn sie bis zu einem bestimmten Zeitpunkt (dem Tag, an dem der Dritte das Alter erreicht hätte) verliehen ist? Sie besteht, bis der Zeitpunkt erreicht ist (Tage als natürliche Zahlen). Der Tod des Dritten ist bewusst keine Eingabe: § 528 erklärt ihn für unbeachtlich („obschon der Dritte vor diesem Alter verstorben ist“), ein Parameter, der nie gelesen würde, täuschte nur eine Abhängigkeit vor. -/
def besteht528 (altersZeitpunkt heute : Nat) : Bool := decide (heute < altersZeitpunkt)

/-- **Befund (§ 528, Grenze beidseitig):** Die Servitut besteht genau vor dem bestimmten Zeitpunkt, auch wenn der Dritte vorher gestorben ist (sein Tod ändert die Aussage nicht, weil er in sie nicht eingeht). -/
theorem besteht_gdw (z h : Nat) : besteht528 z h = true ↔ h < z := by
  unfold besteht528
  exact decide_eq_true_iff

/-- **Befund (§ 528):** Am Tag des Zeitpunkts selbst und danach besteht die Servitut nicht mehr (Annahme der Wortlautfragen). -/
theorem erloschen_ab_zeitpunkt (z h : Nat) (hz : z ≤ h) : besteht528 z h = false := by
  unfold besteht528
  simp; omega

/-- **Beispiele (§§ 527 und 528, jeder Ausgang):** Frist abgelaufen und bekannt `ja`, noch nicht abgelaufen `nein`, unbekannt nach Wortlaut `offen`; die Servitut, die bis zum Tag 100 verliehen ist, besteht im Tag 99 und besteht im Tag 100 nicht mehr, gleich ob der Dritte (etwa im Tag 50) vorher gestorben ist. -/
theorem beispiele_527_528 :
    erlischt527 .wortlaut true true = ja ∧ erlischt527 .wortlaut true false = nein ∧
    erlischt527 .wortlaut false true = offen ∧ erlischt527 .rechtsprechung false true = nein ∧
    besteht528 100 99 = true ∧ besteht528 100 100 = false ∧ besteht528 100 60 = true := by
  decide

end AustrianLawLean.ABGB.ServitutErloeschenGruende
