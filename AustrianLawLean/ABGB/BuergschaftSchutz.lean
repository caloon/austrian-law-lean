import AustrianLawLean.Grundlagen.Wertung

/-!
# Schutz des Bürgen: Pfand, Sorgfalt des Gläubigers, Sicherstellung und Abrechnung (§§ 1360, 1364, 1365, 1366 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1360 (`NOR12019105`), § 1364 (`NOR12019109`), § 1365 (`NOR12019110`), § 1366 (`NOR12019111`). Die Inanspruchnahme steht in `ABGB.BuergschaftInanspruchnahme`, der Rückgriff in `ABGB.BuergschaftRueckgriff`, das Erlöschen in `ABGB.BuergschaftErloeschen`. Die Hinweispflicht des Kreditgebers gegenüber dem Verbraucher steht in `KSchG.Interzession`.

Zitate:
* **§ 1360 ABGB:** „Wenn dem Gläubiger vor, oder bey Leistung der Bürgschaft noch außer derselben von dem Hauptschuldner, oder einem Dritten ein Pfand gegeben wird; so steht ihm zwar noch immer frey, den Bürgen der Ordnung nach (§. 1355) zu belangen; aber er ist nicht befugt, zu dessen Nachtheil sich des Pfandes zu begeben.“
* **§ 1364 ABGB:** „Durch den Verlauf der Zeit, binnen welcher der Schuldner hätte zahlen sollen, wird der Bürge, wenn auch der Gläubiger auf die Befriedigung nicht gedrungen hat, noch nicht von seiner Bürgschaft befreyet, allein er ist befugt, von dem Schuldner, wenn er mit dessen Einwilligung Bürgschaft geleistet hat, zu verlangen, daß er ihm Sicherheit verschaffe. Auch der Gläubiger ist dem Bürgen in so weit verantwortlich, als dieser wegen dessen Saumseligkeit in Eintreibung der Schuld an Erhohlung des Ersatzes zu Schaden kommt.“
* **§ 1365 ABGB:** „Wenn gegen den Schuldner ein gegründetes Besorgniß der Zahlungsunfähigkeit oder der Entfernung aus den Erbländern, für welche dieses Gesetzbuch vorgeschrieben ist, eintritt; so steht dem Bürgen das Recht zu, von dem Schuldner die Sicherstellung der verbürgten Schuld zu verlangen.“
* **§ 1366 ABGB:** „Wenn das verbürgte Geschäft beendiget ist; so kann die Abrechnung und die Aufhebung der Bürgschaft gefordert werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1360"` (20 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1364"` (18 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1365"` (7 Treffer, alle gelesen), `"ABGB §1366"` (3 Treffer, alle gelesen). Nicht abgefragt: die übrigen zehn Treffer zu § 1360 und acht zu § 1364, VwGH und VfGH.
* **§ 1360, OGH RS0087235** (`ECLI:AT:OGH0002:1995:RS0087235`, 3 Ob 568/94 u. a.; zuletzt 25. 4. 2018): »Ein Gläubiger handelt rechtswidrig, wenn er etwa durch Verzicht auf eine dingliche Haftung - in die Rückgriffshaftung oder Weitergriffshaftung Mithaftender eingreift. Verletzt er diese verschuldensunabgängige Unterlassungspflicht, so wird er in analoger Anwendung des § 1360 ABGB schadenersatzpflichtig.« (so im RIS) Das ist `pfandaufgabeVerletzung`.
* **§ 1360, OGH RS0042562** (`ECLI:AT:OGH0002:1995:RS0042562`, 10 Ob 524/94 u. a.; zuletzt 25. 3. 2025): »Der Bürge hat in der Regel seine Interessen selbst zu wahren. Eine Warnpflicht besteht aber ausnahmsweise etwa dann, wenn der Gläubiger schon Kenntnis von der Zahlungsunfähigkeit oder dem unmittelbar bevorstehenden wirtschaftlichen Zusammenbruch des Hauptschuldners hat und diesem gerade wegen der von einem Dritten geleisteten Sicherheit trotzdem noch Kredit gewährt oder wenn der Gläubiger weiß, dass der Hauptschuldner mit an Sicherheit grenzender Wahrscheinlichkeit den Kredit nicht zurückzahlen kann, oder sonst eine für den Bürgen besonders gefährliche Situation erkennen musste.« Das ist `warnpflicht`.
* **§ 1360, OGH RS0016993, RS0016978** (`ECLI:AT:OGH0002:1986:RS0016993`, 3 Ob 572/86 u. a.; zuletzt 29. 9. 2014; zur Kreditgarantie): Zur Verletzung der Sorgfaltspflichten gehöre besonders die Aufgabe anderweitiger Sicherheiten »im Sinne des analog anwendbaren § 1360 letzter Satz ABGB« und die Hinauszögerung der Inanspruchnahme »im Sinne des ebenfalls analog anwendbaren § 1364 letzter Satz ABGB«. Der Garant könne dem Begünstigten Schadenersatzansprüche wegen Verletzung von Sorgfaltspflichten einwenden (RS0016978). Nicht modelliert (Garantie).
* **§ 1360, OGH RS0121110, RS0130260, RS0120117, RS0120118, RS0003469, RS0003441** (je gelesen): Verhinderung der stärkeren Belastung von Interzedenten durch teilweise Auszahlungsverweigerung (RS0121110), Warn- und Aufklärungspflichten der kreditgewährenden Bank bei präsentem Wissen um ein besonderes Risiko (RS0130260, Wortlaut nur teilweise gelesen), analoge Anwendung auf den ausgeschiedenen Gesellschafter einer OHG (RS0120117, RS0120118), Simultanpfandgläubiger und Nachhypothekar (RS0003469), Zuweisung des Meistbotsrestes auf Zinsen oder Kapital (RS0003441). Nicht modelliert.
* **§ 1364, OGH RS0032306** (`ECLI:AT:OGH0002:1987:RS0032306`, 1 Ob 527/87 u. a.; zuletzt 29. 9. 2014): »§ 1364 zweiter Satz ABGB regelt zwar nur den Fall, dass der Gläubiger bei Eintreibung der fälligen Schuld säumig ist, die Bestimmung kann aber als Grundlage einer umfassenden, dem Gläubiger in Ansehung des Bürgen obliegenden Sorgfaltspflicht verstanden werden, deren Verletzung der Bürge dem Gläubiger einwenden kann.« **RS0108422** (`ECLI:AT:OGH0002:1997:RS0108422`, 8 Ob 119/97a u. a.; zuletzt 29. 9. 2014): Aus § 1364 sei eine umfassende Sorgfaltspflicht abzuleiten, die auch während der Dauer des Vertragsverhältnisses bestehe; sie bestehe in einem sich aus dem Interzessionszweck ergebenden Kernbereich auch gegenüber dem Bürgen und Zahler und dem Wechselbürgen; während des aufrechten Vertragsverhältnisses bedürfe es aber »wichtiger, nach dem normalen Lauf der Dinge nicht zu erwartender Veränderungen«, um eine Handlungspflicht der Bank auszulösen (»abweichend von RIS-Justiz 0032240«). **RS0129783** (`ECLI:AT:OGH0002:2014:RS0129783`, 8 Ob 86/14a; 29. 9. 2014): »Eine verschuldete Sorgfaltsverletzung des Gläubigers gegenüber dem Bürgen begründet einen Schadenersatzanspruch.« **RS0032130**: siehe `ABGB.Befestigung`.
* **§ 1364, OGH RS0032311** (`ECLI:AT:OGH0002:1987:RS0032311`, zuletzt 29. 9. 2014): »Den Bürgen trifft die Beweislast dafür, dass der Gläubiger saumselig war.« **RS0032240** (`ECLI:AT:OGH0002:1935:RS0032240`, zuletzt 11. 5. 2000, auch zu § 1357): »Die Einwendung nach § 1364 ABGB steht dem Bürgen und Zahler nicht zu.« Siehe Spannungen.
* **§ 1364, OGH RS0032321** (`ECLI:AT:OGH0002:1986:RS0032321`, 5 Ob 510/85 u. a.; zuletzt 22. 4. 2025, auch zu § 1366): »Die dem Bürgen gewährten Rechte stehen aber auch dem Interzedenten durch Drittpfandbestellung zu, der Auskunftsansprüche und Rechnungslegungsansprüche geltend macht, deren Erfüllung es ihm ermöglichen sollen, den Umfang seiner Haftung zu bestimmen.« Dieser Anspruch ergebe sich, wenn das gesicherte Rechtsverhältnis beendet ist oder auf den Dritten gegriffen werden soll, »überdies unmittelbar aus § 1366 ABGB«. **RS0032345** (`ECLI:AT:OGH0002:1986:RS0032345`, zuletzt 19. 6. 2018): Der Auskunftsanspruch des Bürgen gegenüber dem Gläubiger werde in § 1358 »sehr allgemein und in § 1364 ABGB implicit angesprochen«. Siehe Spannungen.
* **§ 1365, OGH RS0032333** (`ECLI:AT:OGH0002:1954:RS0032333`, 1 Ob 200/54 u. a.; zuletzt 31. 5. 1977): »Im Falle von Zahlungsschwierigkeiten des Hauptschuldners kann der Bürge lediglich begehren, daß der Hauptschuldner dem Gläubiger Sicherheit leiste, nicht aber, daß ihm (dem Bürgen) eine solche vom Schuldner erstellt werde.« **RS0032335** (`ECLI:AT:OGH0002:1955:RS0032335`, 3 Ob 805/54, 7 Ob 408/55; 12. 10. 1955): »Der Bürge kann nur Sicherstellung der Hauptschuld, nicht aber Sicherstellung seines eigenen allfälligen Regreßanspruches begehren.« **RS0032341** (`ECLI:AT:OGH0002:1955:RS0032341`): »Kein Sicherstellungsanspruch des Solidarschuldners gegenüber dem Mitschuldner zur Sicherung eines Rückgriffsanspruches.« **RS0032344** (`ECLI:AT:OGH0002:1931:RS0032344`, 1 Ob 228/31): Der Erfüllungsübernehmer nach § 1404 sei nicht nach § 1365 sicherstellungspflichtig.
* **§ 1365, OGH RS0032339, RS0032328, RS0032331** (je gelesen): Bescheinigung des Anspruchs bei längerer Nichtzahlung und Fahrnisexekution (RS0032339), keine Aufrechnung des Sicherstellungsanspruchs gegen eine Geldforderung des Gläubigers (RS0032328), Einwendung des Gläubigers, der Bürge habe nicht die notwendige Sicherung angestrebt, setze im Gegensatz zu § 1364 ein Verschulden des Bürgen voraus (RS0032331). Nicht modelliert.
* **§ 1366, OGH RS0032348** (`ECLI:AT:OGH0002:1989:RS0032348`, 1 Ob 709/88 u. a.; zuletzt 16. 5. 2006): »Die Erklärung, der Bürge werde aus seiner Haftung entlassen bzw die Bürgschaft sei erloschen, stellt nicht eine bloße Wissenserklärung, sondern eine rechtsgeschäftliche Willenserklärung dar.« **RS0013536** (`ECLI:AT:OGH0002:1993:RS0013536`, 3 Ob 550/93; 15. 12. 1993): Beweislast des Pfandgläubigers gegenüber dem Drittpfandbesteller bei der Höchstbetragshypothek. Nicht modelliert.

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1365 nennt die „Entfernung aus den Erbländern, für welche dieses Gesetzbuch vorgeschrieben ist“; was das heute bedeutet, sagt der Text nicht und wurde in der Rechtsprechung nicht gelesen. Das Modell nimmt die Besorgnis der Entfernung als Wertung (Eingabe).
* § 1364 Satz 1 sagt, der Bürge sei „befugt, von dem Schuldner, wenn er mit dessen Einwilligung Bürgschaft geleistet hat“, Sicherheit zu verlangen; der Wortlaut sagt nicht, an wen die Sicherheit zu leisten ist. RS0032333 sagt zu § 1365: an den Gläubiger.
* § 1360 nennt „zu dessen Nachtheil“; ob der Nachteil dem Maß nach bestimmt sein muss, sagt der Wortlaut nicht. Das Modell nimmt den Nachteil als Wertung.

**Offene Frage der Rechtsprechung (nicht entschieden):** RS0032240 sagt: »Die Einwendung nach § 1364 ABGB steht dem Bürgen und Zahler nicht zu«; RS0108422 sagt, die Sorgfaltspflichten bestünden in einem Kernbereich auch gegenüber dem Bürgen und Zahler, und nennt sich selbst »abweichend von RIS-Justiz 0032240«. Wie beide zusammenpassen, wurde nicht untersucht; das Modell führt die Sorgfaltspflicht gegenüber dem Bürgen (§ 1364 Satz 2) und lässt die Frage des Bürgen und Zahlers offen.

### § 1364 Satz 2: Umfassende Sorgfaltspflicht des Gläubigers
**Art:** Ergänzung

**Wortlaut:** § 1364 Satz 2 „Auch der Gläubiger ist dem Bürgen in so weit verantwortlich, als dieser wegen dessen Saumseligkeit in Eintreibung der Schuld an Erhohlung des Ersatzes zu Schaden kommt.“ (`NOR12019109`)

**Rechtsprechung:** OGH RS0032306: Die Bestimmung könne »als Grundlage einer umfassenden, dem Gläubiger in Ansehung des Bürgen obliegenden Sorgfaltspflicht verstanden werden«. RS0108422: Aus § 1364 sei eine umfassende Sorgfaltspflicht abzuleiten, die auch während der Dauer des Vertragsverhältnisses bestehe.

**Modell:** Der Wortlaut nennt nur die Saumseligkeit bei der Eintreibung; die Rechtsprechung verlangt umfassende Sorgfalt. Beide Lesarten sind als `LesartSorgfalt` geführt (`lesarten_sorgfalt_weichen_nur_bei_sonstiger_verletzung_ab`, `lesarten_sorgfalt_beispiel`).

### §§ 1364, 1366: Auskunft und Abrechnung auch für den Drittpfandbesteller
**Art:** Analogie

**Wortlaut:** § 1364 und § 1366 nennen „dem Bürgen“ und „die Abrechnung und die Aufhebung der Bürgschaft“; vom Drittpfandbesteller ist nicht die Rede (`NOR12019109`, `NOR12019111`).

**Rechtsprechung:** OGH RS0032321: »Die dem Bürgen gewährten Rechte stehen aber auch dem Interzedenten durch Drittpfandbestellung zu, der Auskunftsansprüche und Rechnungslegungsansprüche geltend macht«; der Anspruch ergebe sich überdies »unmittelbar aus § 1366 ABGB«.

**Modell:** Beide Lesarten sind als `LesartBerechtigter` geführt (`lesarten_berechtigter_weichen_nur_beim_pfandbesteller_ab`, `lesarten_berechtigter_beispiel`).

## Befunde

* **§ 1360: Der Gläubiger darf das Pfand nicht zum Nachteil des Bürgen aufgeben (`pfandaufgabe_befugt_gdw`); er darf den Bürgen trotzdem der Ordnung nach belangen (`buerge_belangbar_trotz_pfand`); die Aufgabe zum Nachteil ist verschuldensunabhängig ein Verstoß (`aufgabe_zum_nachteil_verstoss`), ohne Aufgabe oder ohne Nachteil nicht (`ohne_aufgabe_kein_verstoss`, `ohne_nachteil_kein_verstoss`), bei offenem Nachteil bleibt es offen (`nachteil_offen_bleibt_offen`); die Warnpflicht besteht in den Fällen der Rechtsprechung (`warnpflicht_faelle`) und sonst in der Regel nicht (`warnpflicht_regel_nicht`).**
* **§ 1364: Der Zeitablauf befreit den Bürgen nicht, auch wenn der Gläubiger nicht gedrängt hat (`zeitablauf_befreit_nicht`); die Sicherheit vom Schuldner verlangt der Bürge nur nach Zeitablauf und mit dessen Einwilligung (`sicherheit_braucht_ablauf_und_einwilligung`); der Gläubiger ersetzt den durch seine Saumseligkeit verursachten Ausfall (`ersatz_nach_saumseligkeit`, `ersatz_grenze`); Lesarten zur Sorgfalt, siehe Spannungen.**
* **§ 1365: Die Sicherstellung kann der Bürge nur bei gegründeter Besorgnis der Zahlungsunfähigkeit oder der Entfernung verlangen (`sicherstellung_nach_besorgnis`) und nur der Hauptschuld an den Gläubiger (`sicherstellung_nur_hauptschuld_an_glaeubiger`).**
* **§ 1366: Abrechnung und Aufhebung kann nur der verlangen, dessen Geschäft beendet ist (`abrechnung_nur_nach_ende`); die Entlassungserklärung ist eine Willenserklärung (`entlassung_ist_willenserklaerung`); Lesarten zum Berechtigten, siehe Spannungen.**
* **Nicht-Leerheit:** `schutz_beispiele` erreicht jeden Ausgang der Entscheidungsfunktionen.

**Annahmen:** (1) Die Tatsachen (Zeitablauf, Einwilligung, Aufgabe des Pfandes, Ende des Geschäfts) sind Eingaben. (2) „Nachteil“, „Saumseligkeit“, „gegründetes Besorgniß“ und die Merkmale der Warnpflicht sind Wertungen (`ja`, `nein`, `offen`). (3) Der Ersatz nach § 1364 Satz 2 ist der Betrag, der wegen der Saumseligkeit nicht mehr zu erhalten ist; wie viel das ist, ist Eingabe. (4) Die Warnpflicht nach RS0042562 ist in den genannten Fällen als „ja“ geführt; was RS0042562 mit „oder sonst“ meint, bleibt Wertung. (5) Die Sicherung nach § 1365 durch Bürgen, die Beweislast (RS0032311) und die Einzelheiten der Auszahlungsverweigerung (RS0121110) sind nicht modelliert.

## Nicht modelliert

* § 1360: Haftung bei Simultanpfand und Nachhypothekar (RS0003469, RS0087235 im Einzelnen), Auszahlungsverweigerung (RS0121110), Anwendung auf den ausgeschiedenen Gesellschafter (RS0120117, RS0120118), Kreditgarantie (RS0016993, RS0016978), Meistbotsverteilung (RS0003441), Hinweispflichten des Unternehmers nach § 25c KSchG (`KSchG.Interzession`).
* § 1364: Beweislast des Bürgen (RS0032311), Bürge und Zahler (RS0032240, RS0108422), Handlungspflicht während des Vertragsverhältnisses (RS0108422), Auskunftsanspruch im Einzelnen (RS0032345), Sicherheit an wen und wie (§ 1373, siehe `ABGB.Pfandvertrag`).
* § 1365: Bescheinigung (RS0032339), Aufrechnung (RS0032328), Verschulden des Bürgen als Einwendung (RS0032331), Erfüllungsübernehmer (RS0032344), Solidarschuldner (RS0032341).
* § 1366: Höchstbetragshypothek (RS0013536), Auskunft und Rechnungslegung im Einzelnen (RS0032321).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1360, 1364–1366 ABGB, OGH RS0087235, RS0042562, RS0032306, RS0032333, RS0032348 | `aufgabe_zum_nachteil_verstoss`, `warnpflicht_faelle`, `ersatz_nach_saumseligkeit`, `sicherstellung_nur_hauptschuld_an_glaeubiger`

namespace AustrianLawLean.ABGB.BuergschaftSchutz

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Das Pfand neben der Bürgschaft (§ 1360 ABGB) -/

/-- § 1360: Der Gläubiger ist „nicht befugt, zu dessen Nachtheil sich des Pfandes zu begeben“: Die Aufgabe des Pfandes ist befugt genau dann, wenn sie dem Bürgen nicht zum Nachteil gereicht (Wertung). -/
def pfandaufgabeBefugt (nachteil : Wertung) : Wertung := nicht nachteil

/-- **Befund (§ 1360):** Die Aufgabe des Pfandes ist befugt genau dann, wenn sie dem Bürgen nicht zum Nachteil gereicht. -/
theorem pfandaufgabe_befugt_gdw :
    pfandaufgabeBefugt .nein = .ja ∧ pfandaufgabeBefugt .ja = .nein := by decide

/-- § 1360 erster Halbsatz: Der Gläubiger kann den Bürgen trotz des Pfandes „der Ordnung nach (§. 1355) zu belangen“; das Pfand ändert die Belangbarkeit nicht. -/
def buergeBelangbarTrotzPfand (belangbarOhnePfand : Wertung) (_pfandBestellt : Bool) : Wertung := belangbarOhnePfand

/-- **Befund (§ 1360):** Ob ein Pfand bestellt ist, ändert die Belangbarkeit des Bürgen nicht. -/
theorem buerge_belangbar_trotz_pfand (w : Wertung) : buergeBelangbarTrotzPfand w true = buergeBelangbarTrotzPfand w false := rfl

/-- RS0087235: Gibt der Gläubiger das Pfand auf und gereicht das dem Bürgen zum Nachteil, handelt er rechtswidrig und wird in analoger Anwendung des § 1360 schadenersatzpflichtig; das ist eine verschuldensunabhängige Unterlassungspflicht. `aufgegeben`: Der Gläubiger hat sich des Pfandes begeben. -/
def pfandaufgabeVerletzung (aufgegeben : Bool) (nachteil : Wertung) : Wertung := und (ofBool aufgegeben) nachteil

/-- **Befund (§ 1360, RS0087235):** Die Aufgabe des Pfandes zum Nachteil des Bürgen ist ein Verstoß. -/
theorem aufgabe_zum_nachteil_verstoss : pfandaufgabeVerletzung true .ja = .ja := rfl

/-- **Befund (§ 1360, feststehend schlägt offen):** Ohne Aufgabe des Pfandes gibt es keinen Verstoß, auch wenn der Nachteil offen ist. -/
theorem ohne_aufgabe_kein_verstoss (n : Wertung) : pfandaufgabeVerletzung false n = .nein := by
  cases n <;> rfl

/-- **Befund (§ 1360, Grenze):** Ohne Nachteil kein Verstoß. -/
theorem ohne_nachteil_kein_verstoss : pfandaufgabeVerletzung true .nein = .nein := rfl

/-- **Befund (§ 1360, offene Wertung):** Ist der Nachteil nicht entschieden, bleibt der Verstoß offen. -/
theorem nachteil_offen_bleibt_offen : pfandaufgabeVerletzung true .offen = .offen := rfl

/-- RS0042562: Der Bürge hat in der Regel seine Interessen selbst zu wahren; eine Warnpflicht besteht ausnahmsweise, wenn der Gläubiger Kenntnis vom bevorstehenden Zusammenbruch hat und gerade wegen der Sicherheit noch Kredit gewährt, wenn er weiß, dass der Hauptschuldner mit an Sicherheit grenzender Wahrscheinlichkeit nicht zahlen kann, oder wenn er sonst eine besonders gefährliche Situation erkennen musste. -/
def warnpflicht (kenntnisZusammenbruchUndKredit sichererAusfall besondersGefaehrlich : Wertung) : Wertung :=
  oder kenntnisZusammenbruchUndKredit (oder sichererAusfall besondersGefaehrlich)

/-- **Befund (RS0042562):** In jedem der drei Fälle besteht die Warnpflicht, gleich wie die anderen ausfallen. -/
theorem warnpflicht_faelle (a b c : Wertung) :
    warnpflicht .ja b c = .ja ∧ warnpflicht a .ja c = .ja ∧ warnpflicht a b .ja = .ja := by
  cases a <;> cases b <;> cases c <;> decide

/-- **Befund (RS0042562, Grenze):** Liegt keiner der Fälle vor, besteht „in der Regel“ keine Warnpflicht; ist einer offen, bleibt sie offen. -/
theorem warnpflicht_regel_nicht :
    warnpflicht .nein .nein .nein = .nein ∧ warnpflicht .nein .offen .nein = .offen := by decide

/-! ## Saumseligkeit und Sicherheit (§ 1364 ABGB) -/

/-- § 1364 Satz 1: Durch den Verlauf der Zeit, in der der Schuldner hätte zahlen sollen, wird der Bürge „noch nicht von seiner Bürgschaft befreyet“, auch wenn der Gläubiger nicht gedrängt hat. -/
def buergeBefreitDurchZeitablauf (_zeitAbgelaufen _glaeubigerHatGedraengt : Bool) : Bool := false

/-- **Befund (§ 1364 Satz 1):** Der Zeitablauf befreit den Bürgen nicht, gleich ob der Gläubiger gedrängt hat. -/
theorem zeitablauf_befreit_nicht (z g : Bool) : buergeBefreitDurchZeitablauf z g = false := rfl

/-- § 1364 Satz 1: Der Bürge kann vom Schuldner Sicherheit verlangen, wenn die Zeit der Zahlung abgelaufen ist und er „mit dessen Einwilligung Bürgschaft geleistet hat“. -/
def kannSicherheitVomSchuldnerVerlangen (zeitAbgelaufen mitEinwilligungDesSchuldners : Bool) : Bool :=
  zeitAbgelaufen && mitEinwilligungDesSchuldners

/-- **Befund (§ 1364 Satz 1):** Beides ist nötig: Zeitablauf und Einwilligung des Schuldners. -/
theorem sicherheit_braucht_ablauf_und_einwilligung :
    kannSicherheitVomSchuldnerVerlangen true true = true ∧ kannSicherheitVomSchuldnerVerlangen true false = false ∧
    kannSicherheitVomSchuldnerVerlangen false true = false := by decide

/-- Wie die Verantwortlichkeit des Gläubigers gelesen wird. -/
inductive LesartSorgfalt where
  /-- Nur die Saumseligkeit in der Eintreibung (Wortlaut des Satzes 2). -/
  | nurSaumseligkeitEintreibung
  /-- Jede Verletzung der Sorgfaltspflicht gegenüber dem Bürgen (RS0032306, RS0108422). -/
  | umfassendeSorgfalt
  deriving DecidableEq, Repr

/-- § 1364 Satz 2 mit der Lesart: Ist der Gläubiger dem Bürgen verantwortlich? `saumselig`: Saumseligkeit in der Eintreibung; `sonstigeVerletzung`: eine andere Verletzung der Sorgfalt. -/
def glaeubigerVerantwortlich (l : LesartSorgfalt) (saumselig sonstigeVerletzung : Wertung) : Wertung :=
  match l with
  | .nurSaumseligkeitEintreibung => saumselig
  | .umfassendeSorgfalt => oder saumselig sonstigeVerletzung

/-- **Befund (Lesarten zu § 1364 Satz 2):** Die Lesarten weichen nur ab, wenn die Saumseligkeit nicht feststeht und eine sonstige Verletzung nicht ausgeschlossen ist. -/
theorem lesarten_sorgfalt_weichen_nur_bei_sonstiger_verletzung_ab (s v : Wertung)
    (h : glaeubigerVerantwortlich .nurSaumseligkeitEintreibung s v ≠ glaeubigerVerantwortlich .umfassendeSorgfalt s v) :
    s ≠ .ja ∧ v ≠ .nein := by
  cases s <;> cases v <;> simp_all [glaeubigerVerantwortlich, Wertung.oder]

/-- **Befund (Lesarten zu § 1364 Satz 2), Nicht-Leerheit:** Keine Saumseligkeit, aber eine sonstige Sorgfaltsverletzung: nach der ersten Lesart nicht verantwortlich, nach der zweiten verantwortlich; bei Saumseligkeit nach beiden. -/
theorem lesarten_sorgfalt_beispiel :
    glaeubigerVerantwortlich .nurSaumseligkeitEintreibung .nein .ja = .nein ∧ glaeubigerVerantwortlich .umfassendeSorgfalt .nein .ja = .ja ∧
    glaeubigerVerantwortlich .nurSaumseligkeitEintreibung .ja .nein = .ja ∧ glaeubigerVerantwortlich .umfassendeSorgfalt .ja .nein = .ja := by
  decide

/-- Ergebnis des Ersatzanspruchs des Bürgen gegen den Gläubiger. -/
inductive Ersatz where
  /-- Kein Ersatz. -/
  | keiner
  /-- Ersatz in dieser Höhe (Cent). -/
  | betrag (cent : Nat)
  /-- Nicht entschieden, weil die Verantwortlichkeit offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1364 Satz 2: Der Gläubiger ist dem Bürgen verantwortlich, soweit der Bürge wegen der Saumseligkeit an der Erholung des Ersatzes zu Schaden kommt: Er ersetzt den Ausfall, den die Saumseligkeit verursacht hat (Cent). -/
def ersatzDesGlaeubigers (verantwortlich : Wertung) (ausfallDurchSaumseligkeitCent : Nat) : Ersatz :=
  match verantwortlich with
  | .ja => .betrag ausfallDurchSaumseligkeitCent
  | .nein => .keiner
  | .offen => .offen

/-- **Befund (§ 1364 Satz 2):** Ist der Gläubiger verantwortlich, ersetzt er den verursachten Ausfall; sonst nichts; offen bleibt offen. -/
theorem ersatz_nach_saumseligkeit (c : Nat) :
    ersatzDesGlaeubigers .ja c = .betrag c ∧ ersatzDesGlaeubigers .nein c = .keiner ∧ ersatzDesGlaeubigers .offen c = .offen := by
  simp [ersatzDesGlaeubigers]

/-- **Befund (§ 1364 Satz 2, Grenze beidseitig):** Verantwortlich mit Ausfall 0 ist „Betrag 0“, nicht „keiner“; mit Ausfall 1 ist es „Betrag 1“. -/
theorem ersatz_grenze :
    ersatzDesGlaeubigers .ja 0 = .betrag 0 ∧ ersatzDesGlaeubigers .ja 1 = .betrag 1 ∧ ersatzDesGlaeubigers .ja 0 ≠ .keiner := by decide

/-! ## Sicherstellung durch den Schuldner (§ 1365 ABGB) -/

/-- § 1365: Der Bürge kann die Sicherstellung der verbürgten Schuld verlangen, wenn ein „gegründetes Besorgniß der Zahlungsunfähigkeit oder der Entfernung aus den Erbländern“ eintritt. -/
def sicherstellungVerlangbar (besorgnisZahlungsunfaehigkeit besorgnisEntfernung : Wertung) : Wertung :=
  oder besorgnisZahlungsunfaehigkeit besorgnisEntfernung

/-- **Befund (§ 1365):** Jede der beiden Besorgnisse genügt; keine genügt nicht; offen bleibt offen. -/
theorem sicherstellung_nach_besorgnis :
    sicherstellungVerlangbar .ja .nein = .ja ∧ sicherstellungVerlangbar .nein .ja = .ja ∧
    sicherstellungVerlangbar .nein .nein = .nein ∧ sicherstellungVerlangbar .nein .offen = .offen := by decide

/-- Worauf der Anspruch des Bürgen gerichtet sein kann. -/
inductive Ziel where
  /-- Sicherheit für die Hauptschuld, zu leisten an den Gläubiger (RS0032333). -/
  | hauptschuldAnGlaeubiger
  /-- Sicherheit für die Hauptschuld, zu leisten an den Bürgen selbst (RS0032333: nicht). -/
  | hauptschuldAnBuergen
  /-- Sicherheit für den eigenen Regressanspruch des Bürgen (RS0032335: nicht). -/
  | regressanspruchDesBuergen
  deriving DecidableEq, Repr

/-- § 1365 mit RS0032333 und RS0032335: Der Bürge kann nur die Sicherstellung der Hauptschuld an den Gläubiger verlangen. -/
def sicherstellungKannVerlangtWerden : Ziel → Bool
  | .hauptschuldAnGlaeubiger => true
  | .hauptschuldAnBuergen => false
  | .regressanspruchDesBuergen => false

/-- **Befund (§ 1365, RS0032333, RS0032335):** Nur die Sicherstellung der Hauptschuld an den Gläubiger kann verlangt werden. -/
theorem sicherstellung_nur_hauptschuld_an_glaeubiger :
    sicherstellungKannVerlangtWerden .hauptschuldAnGlaeubiger = true ∧ sicherstellungKannVerlangtWerden .hauptschuldAnBuergen = false ∧
    sicherstellungKannVerlangtWerden .regressanspruchDesBuergen = false := by decide

/-! ## Abrechnung und Aufhebung (§ 1366 ABGB) -/

/-- Wie der Kreis der Berechtigten gelesen wird. -/
inductive LesartBerechtigter where
  /-- Nur der Bürge (Wortlaut). -/
  | nurBuerge
  /-- Auch der Interzedent durch Drittpfandbestellung (RS0032321). -/
  | auchDrittpfandbesteller
  deriving DecidableEq, Repr

/-- Wer Auskunft und Abrechnung verlangt. -/
inductive Stellung where
  /-- Der Bürge. -/
  | buerge
  /-- Der Interzedent durch Drittpfandbestellung. -/
  | drittpfandbesteller
  deriving DecidableEq, Repr

/-- § 1366 mit der Lesart: Kann die Abrechnung und die Aufhebung gefordert werden, wenn das verbürgte Geschäft beendigt ist? -/
def abrechnungVerlangbar (l : LesartBerechtigter) (s : Stellung) (geschaeftBeendet : Bool) : Bool :=
  geschaeftBeendet && (match s with
    | .buerge => true
    | .drittpfandbesteller => l == .auchDrittpfandbesteller)

/-- **Befund (§ 1366):** Ohne Ende des verbürgten Geschäfts kann der Bürge nichts verlangen; mit dem Ende kann er es. -/
theorem abrechnung_nur_nach_ende (l : LesartBerechtigter) :
    abrechnungVerlangbar l .buerge true = true ∧ abrechnungVerlangbar l .buerge false = false := by
  cases l <;> decide

/-- **Befund (Lesarten zu § 1366):** Die Lesarten weichen nur ab, wenn der Drittpfandbesteller verlangt und das Geschäft beendet ist. -/
theorem lesarten_berechtigter_weichen_nur_beim_pfandbesteller_ab (s : Stellung) (b : Bool)
    (h : abrechnungVerlangbar .nurBuerge s b ≠ abrechnungVerlangbar .auchDrittpfandbesteller s b) :
    s = .drittpfandbesteller ∧ b = true := by
  cases s <;> cases b <;> simp_all [abrechnungVerlangbar]

/-- **Befund (Lesarten zu § 1366), Nicht-Leerheit:** Der Drittpfandbesteller kann nach Ende des Geschäfts verlangen nach der zweiten, nicht nach der ersten Lesart; der Bürge nach beiden. -/
theorem lesarten_berechtigter_beispiel :
    abrechnungVerlangbar .nurBuerge .drittpfandbesteller true = false ∧ abrechnungVerlangbar .auchDrittpfandbesteller .drittpfandbesteller true = true ∧
    abrechnungVerlangbar .nurBuerge .buerge true = true ∧ abrechnungVerlangbar .auchDrittpfandbesteller .drittpfandbesteller false = false := by
  decide

/-- Rechtsnatur der Erklärung, der Bürge werde aus der Haftung entlassen. -/
inductive Rechtsnatur where
  /-- Rechtsgeschäftliche Willenserklärung (RS0032348). -/
  | willenserklaerung
  /-- Bloße Wissenserklärung (von RS0032348 abgelehnt). -/
  | wissenserklaerung
  deriving DecidableEq, Repr

/-- RS0032348: Die Erklärung, der Bürge werde aus seiner Haftung entlassen oder die Bürgschaft sei erloschen, ist eine Willenserklärung. -/
def entlassungserklaerung : Rechtsnatur := .willenserklaerung

/-- **Befund (RS0032348):** Die Entlassungserklärung ist eine Willenserklärung, keine bloße Wissenserklärung. -/
theorem entlassung_ist_willenserklaerung : entlassungserklaerung = .willenserklaerung ∧ entlassungserklaerung ≠ .wissenserklaerung := by decide

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang jeder Entscheidungsfunktion kommt vor: Pfandaufgabe befugt und nicht befugt, Verstoß ja, nein und offen, Warnpflicht ja, nein und offen, Sicherheit ja und nein, Ersatz in allen drei Formen, Sicherstellung ja, nein und offen, Abrechnung ja und nein. -/
theorem schutz_beispiele :
    pfandaufgabeBefugt .nein = .ja ∧ pfandaufgabeBefugt .ja = .nein ∧ pfandaufgabeBefugt .offen = .offen ∧
    pfandaufgabeVerletzung true .ja = .ja ∧ pfandaufgabeVerletzung false .ja = .nein ∧ pfandaufgabeVerletzung true .offen = .offen ∧
    warnpflicht .ja .nein .nein = .ja ∧ warnpflicht .nein .nein .nein = .nein ∧ warnpflicht .offen .nein .nein = .offen ∧
    kannSicherheitVomSchuldnerVerlangen true true = true ∧ kannSicherheitVomSchuldnerVerlangen true false = false ∧
    ersatzDesGlaeubigers .ja 500 = .betrag 500 ∧ ersatzDesGlaeubigers .nein 500 = .keiner ∧ ersatzDesGlaeubigers .offen 500 = .offen ∧
    sicherstellungVerlangbar .ja .nein = .ja ∧ sicherstellungVerlangbar .nein .nein = .nein ∧ sicherstellungVerlangbar .offen .nein = .offen ∧
    abrechnungVerlangbar .nurBuerge .buerge true = true ∧ abrechnungVerlangbar .nurBuerge .buerge false = false := by
  decide

end AustrianLawLean.ABGB.BuergschaftSchutz
