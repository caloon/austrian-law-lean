import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Erwerb von Vermächtnissen: Anfall, Fälligkeit, Nutzungen, Rente und Sicherstellung (§§ 684 bis 688 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 684 (`NOR40172913`), § 685 (`NOR40172914`), § 686 (`NOR40172915`), § 687 (`NOR40172916`), § 688 (`NOR40172917`). Das Vermächtnis im Allgemeinen und seine Lasten (§ 653) stehen in `ABGB.TestamentVermaechtnis`, der Erwerb des Eigentums in `ABGB.Eigentum` und `ABGB.UebergabeArten`, die Bedingung (§ 699) im Modul `EinschraenkungBedingungArten` und die Kürzung bei Überschuldung (§§ 690 ff) im Modul `VermaechtnisFreiwerdenKuerzung` desselben Pakets (nur im Text erwähnt, kein `import`).

Zitate:
* **§ 684 ABGB** (Überschrift „III. Erwerb von Vermächtnissen Anfallstag und Erwerbsvoraussetzungen bei Vermächtnissen“): „(1) Der Vermächtnisnehmer erwirbt in der Regel (§ 699) mit dem Tod des Vermächtnisgebers für sich und seine Nachfolger das Recht auf das Vermächtnis. (2) Das Eigentum an der vermachten Sache wird nach den Bestimmungen des Fünften Hauptstücks über den Erwerb des Eigentums erlangt.“
* **§ 685 ABGB** („Fälligkeit des Vermächtnisses“): „Das Vermächtnis ist im Zweifel sogleich mit dem Tod des Vermächtnisgebers zu erfüllen. Geldvermächtnisse und Vermächtnisse von Sachen, die sich nicht in der Verlassenschaft befinden, können erst nach Ablauf eines Jahres nach dem Tod des Vermächtnisgebers geltend gemacht werden.“
* **§ 686 ABGB:** „Beim Vermächtnis von Sachen aus der Verlassenschaft gebühren dem Vermächtnisnehmer auch die seit dem Tod des Vermächtnisgebers laufenden Zinsen und entstandenen Nutzungen sowie jeder andere Zuwachs. Er trägt hingegen alle auf dem Vermächtnis haftenden Lasten und selbst den Verlust, wenn es ohne Verschulden eines Dritten gemindert oder die Leistung gänzlich unmöglich wird.“
* **§ 687 ABGB:** „Wenn der Verstorbene dem Vermächtnisnehmer ein Rentenvermächtnis, also einen bestimmten, jährlich, monatlich oder sonst in periodischen Zeiträumen zu leistenden Betrag vermacht hat, erhält der Vermächtnisnehmer ein Recht auf den ganzen Betrag für den Zeitraum, dessen Anfang er erlebt hat. Den Betrag selbst kann er jedoch erst mit Ende des Zeitraums fordern. Der erste Zeitraum beginnt mit dem Tod des Vermächtnisgebers.“
* **§ 688 ABGB** („Recht des Vermächtnisnehmers auf Sicherstellung“): „In allen Fällen, in denen ein Gläubiger von einem Schuldner Sicherstellung fordern kann, kann auch ein Vermächtnisnehmer die Sicherstellung seines Vermächtnisses verlangen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 684 (26 Treffer, die ersten zehn gelesen, **die übrigen 16 nicht gelesen**), § 685 (20 Treffer, die ersten zehn gelesen, **die übrigen zehn nicht gelesen**), § 686 (8 Treffer, alle gelesen), § 687 (3 Treffer, alle gelesen), § 688 (5 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* **§ 684, OGH RS0012606** (`ECLI:AT:OGH0002:1983:RS0012606`, 7 Ob 719/82 u. a.; zuletzt 18. 9. 2025): »Eine Annahme des Vermächtnisses ist keine Voraussetzung des Rechtserwerbes des Legatars« (zum Mietrechtsvermächtnis). **RS0012630** (`ECLI:AT:OGH0002:1976:RS0012630`, 4 Ob 555/76 u. a.; zuletzt 25. 7. 2024): »Der Vermächtnisnehmer hat nur einen obligatorischen Anspruch auf Übertragung der vermachten Sachen und Rechte, für die Erwerbung von Besitz und Eigentum sind noch die dafür erforderlichen Erwerbsakte notwendig.« **RS0109864** (`ECLI:AT:OGH0002:1998:RS0109864`, 7 Ob 313/97y u. a.; zuletzt 16. 5. 2018): Das Vermächtnis sei »grundsätzlich Damnationslegat«; der Vermächtnisnehmer erhalte einen schuldrechtlichen Anspruch, »zum sachenrechtlichen Erwerb bedarf es des Verfügungsgeschäftes«. **RS0012641** (`ECLI:AT:OGH0002:1962:RS0012641`, 5 Ob 256/62 u. a.; zuletzt 18. 6. 2013): »Erst mit der grundbücherlichen Einverleibung erwirbt der Legatar das Eigentumsrecht an der vermachten Liegenschaft.« **RS0012586** (`ECLI:AT:OGH0002:1976:RS0012586`, 3 Ob 255/75, 8 Ob 45/12v; 4. 3. 2013): Die Klage sei »eine persönliche, keine dingliche Klage«; ist die vermachte, dem Erblasser gehörige bestimmte Sache vor seinem Tod untergegangen, »so ist … ein Vermächtnisanspruch nicht entstanden«. **RS0006600** (`ECLI:AT:OGH0002:1974:RS0006600`, 4 Ob 607/74 u. a.; zuletzt 17. 12. 2009): Für den Legatar sei unwesentlich, ob und wann Erbserklärungen abgegeben werden; er könne seinen Anspruch, »der regelmäßig mit dem Tod des Erblassers anfällt«, nach Eintritt der Fälligkeit vor der Einantwortung gegen die Verlassenschaft geltend machen. Weitere gelesene Rechtssätze (RS0045775, RS0008409, RS0119043, RS0012593) betreffen die Klage, die Grundbuchsvoraussetzungen, das gesetzliche Vorausvermächtnis und das Nachvermächtnis; nicht modelliert.
* **§ 685, OGH RS0134221** (`ECLI:AT:OGH0002:2022:RS0134221`, 2 Ob 223/22s; 13. 12. 2022): »Das Pflegevermächtnis nach § 677 ABGB ist ein Geldvermächtnis, auf das § 685 Satz 2 ABGB anzuwenden ist.« **RS0134222** (`ECLI:AT:OGH0002:2022:RS0134222`, 2 Ob 223/22s; 13. 12. 2022): Die kurzen Verjährungsfristen des § 1487a ABGB beginnen im Anwendungsbereich von § 685 Satz 2 und § 765 Abs 2 ABGB »frühestens ein Jahr nach dem Tod des Erblassers« zu laufen. **RS0015318** (`ECLI:AT:OGH0002:1946:RS0015318`, 1 Ob 292/46 u. a.; zuletzt 24. 6. 2021): »Die Bestimmung des § 685 ABGB gilt auch für unbewegliche Sachen.« **RS0012640** (`ECLI:AT:OGH0002:1976:RS0012640`, 6 Ob 12/76 u. a.; zuletzt 17. 12. 2009): Da der Zahlungstag durch das Gesetz bestimmt sei, bedürfe es keiner Mahnung für den Verzug, gesetzliche Zinsen seien »vom Zeitpunkt eines Jahres nach dem Tod des Erblassers bis zur tatsächlichen Auszahlung« zu zahlen. **RS0012633** (`ECLI:AT:OGH0002:1990:RS0012633`, 7 Ob 619/90 u. a.; zuletzt 24. 6. 2021): Solange der Erbe die Gefahr der Unzulänglichkeit des Nachlasses bescheinigen könne, habe er gegenüber dem Legatar eine »aufschiebende, den Verzug und die Verjährung hemmende Einrede«; er müsse die Unzulänglichkeit beweisen. **RS0127910** (`ECLI:AT:OGH0002:2012:RS0127910`, 2 Ob 41/11k; 24. 4. 2012): Das Vorausvermächtnis gebühre bei Fälligkeit und sei bis zur Einantwortung gegen den ruhenden Nachlass, danach gegen die übrigen Erben durchsetzbar. Nicht modelliert: RS0008113 (Ediktalfrist), RS0012617 (Geldbetrag aus Guthaben, Zinsen ab Fälligkeit).
* **§ 686, OGH RS0125594** (`ECLI:AT:OGH0002:2009:RS0125594`, 6 Ob 204/09g, 1 Ob 50/15g; 23. 4. 2015): »Bei dem Vermächtnis eines einzelnen Verlassenschaftsstückes kommen nach § 686 ABGB dem Legatar auch die seit dem Tod des Erblassers laufenden Zinsen, entstandenen Nutzungen und jeder andere Zuwachs zustatten.« Der Beschwerte müsse die Nutzungen herausgeben und, soweit verbraucht, Wertersatz leisten; mit „Zinsen“ meine das Gesetz aus der Sache erlöste Benützungsentgelte; »Soweit nach den Bestimmungen über die Legatskürzung (§§ 692 ff ABGB) die Befriedigung des Legatars aufgeschoben werden kann, gebühren dem Legatar auch keine Erträgnisse.« **RS0106225** (`ECLI:AT:OGH0002:1996:RS0106225`, 2 Ob 2226/96h; 19. 9. 1996): Das rechtliche Unmöglichwerden der Legatserfüllung treffe den Vermächtnisnehmer selbst bei Verzug des Belasteten, wenn der Verzug nicht verschuldet war; ist die Unmöglichkeit während des verschuldeten Verzugs eingetreten, habe der Belastete Schadenersatz zu leisten. **RS0116775** (`ECLI:AT:OGH0002:2002:RS0116775`, 1 Ob 150/02v u. a.; 21. 7. 2004): Der Legatar übernehme alle auf dem Legat haftenden Lasten, die persönliche Schuld des Erblassers nur, wenn sie sich auf die »vermachte Sache« bezieht. Weitere gelesene Rechtssätze (RS0012617, RS0010170, RS0012585, RS0012618, RS0016123) betreffen Geldbeträge, den Schutz des Schuldners, den Erfüllungsanspruch gegen Kuratoren, die Kommanditbeteiligung und Inhaberpapiere; nicht modelliert.
* **§ 687, OGH RS0015302** (`ECLI:AT:OGH0002:1949:RS0015302`, 2 Ob 217/49, 4 Ob 134/59; 24. 11. 1959): Ob eine Unterhaltsrente oder eine einfache Geldrente ausgesetzt ist, richte sich danach, ob die Rente von vornherein fest bestimmt ist oder sich nach den wechselnden Bedürfnissen des Berechtigten richtet; dieselbe Unterscheidung treffe auf Unterhaltsvermächtnisse (§ 672) gegenüber Rentenvermächtnissen (§ 687) zu; Rentenvermächtnisse seien nicht aufwertungsfähig. **RS0015305** und **RS0015324** betreffen die Aufwertung eines Rentenlegats; nicht modelliert.
* **§ 688, OGH RS0008212** (`ECLI:AT:OGH0002:1974:RS0008212`, 8 Ob 202/74 u. a.; zuletzt 22. 11. 2022): Wird die Gültigkeit eines Vermächtnisses bestritten, sei für die Sicherstellung der privilegierten Legate so lange zu sorgen, als die Unwirksamkeit nicht feststeht. **RS0008236** (`ECLI:AT:OGH0002:1974:RS0008236`, 5 Ob 149/74 u. a.; zuletzt 26. 5. 2004): Bei einem Vermächtnis zugunsten eines Minderjährigen sei das Legat gerichtlich zu erlegen oder die Erfüllung gehörig sicherzustellen. Weitere (RS0008256, RS0008223, RS0008242) betreffen Wohnungsrecht, Pflegebefohlene und die Reallast; nicht modelliert.

## Spannungen

### § 686: Die seit dem Tod laufenden Nutzungen gebühren dem Vermächtnisnehmer nach dem Wortlaut stets, nach der Rechtsprechung nicht, soweit die Befriedigung aufgeschoben werden kann
**Art:** Einschränkung

**Wortlaut:** § 686 „Beim Vermächtnis von Sachen aus der Verlassenschaft gebühren dem Vermächtnisnehmer auch die seit dem Tod des Vermächtnisgebers laufenden Zinsen und entstandenen Nutzungen sowie jeder andere Zuwachs.“ (`NOR40172915`)

**Rechtsprechung:** OGH RS0125594 (zuletzt 23. 4. 2015): »Soweit nach den Bestimmungen über die Legatskürzung (§§ 692 ff ABGB) die Befriedigung des Legatars aufgeschoben werden kann, gebühren dem Legatar auch keine Erträgnisse.« Der Rechtssatz sagt nicht, auf welche Fassung der §§ 692 ff er sich bezieht; seine jüngste Entscheidung (2015) liegt vor dem Inkrafttreten des Erbrechts-Änderungsgesetzes 2015 (1. 1. 2017), und § 692 Satz 2 kennt nun die Leistung „nur gegen Sicherstellung“.

**Modell:** `nutzungenGebuehren` hat zwei Lesarten (`Lesart686`): `wortlaut` (bei einer Sache aus der Verlassenschaft stets) und `rechtsprechung` (nicht, soweit die Befriedigung aufgeschoben werden kann). Sie gehen genau dann auseinander, wenn es sich um eine Sache aus der Verlassenschaft handelt und die Befriedigung aufgeschoben werden kann oder das offen ist (`lesarten_686_weichen_ab_gdw`, `beispiel_686`). Ob die Befriedigung aufgeschoben werden kann, ist eine Eingabe als `Wertung` (siehe `VermaechtnisFreiwerdenKuerzung`); das Modell entscheidet nicht, welche Lesart nach der Neufassung gilt. `wertFuerVermaechtnisnehmer` rechnet die Nutzungen als Zahl mit und ist von `nutzungenGebuehren` unabhängig: Wer die Nutzungen nach der Lesart nicht erhält, setzt sie dort mit null ein.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 684 Abs 1 „in der Regel (§ 699)“: Welche Ausnahmen gemeint sind, sagt § 684 nicht; der Verweis betrifft die Bedingung. Das Modell lässt bei aufschiebender Bedingung keine Aussage zum Tag des Erwerbs zu (none).
* § 684 Abs 1 „für sich und seine Nachfolger“: Das Modell stellt nur fest, dass das Recht auf die Nachfolger übergeht, wenn der Vermächtnisnehmer den Anfall erlebt; für den, der den Anfall nicht erlebt, sagt § 684 nichts (none).
* § 685 Satz 1 „im Zweifel sogleich“ und Satz 2 „geltend gemacht“: Das Modell unterscheidet die Fälligkeit (Satz 1) von der frühesten Geltendmachung (Satz 2); für Vermächtnisse, die weder Geld noch Sachen außerhalb der Verlassenschaft betreffen, ist die Geltendmachung ab Fälligkeit möglich.
* § 685 Satz 2 „nach Ablauf eines Jahres“: Die Fristberechnung (Klemmregel des 29. Februars, Wochenende, Feiertag) nach den §§ 902 f ABGB gehört nicht zu diesem Paket; das Modell nimmt als Ende der Frist den Tag des Folgejahres, der dem Todestag entspricht (`Datum.plusJahre`) und als ersten Tag der Geltendmachung den folgenden Tag.
* § 685 Satz 2 „Sachen, die sich nicht in der Verlassenschaft befinden“: Das Modell führt sie als eigene Art von Gegenständen; ob unbewegliche Sachen darunter fallen, sagt RS0015318: ja.
* § 686 „Zinsen“: RS0125594 meint »aus der Sache erlöste Benützungsentgelte«; die Verzugszinsen bei Geldvermächtnissen (RS0012640, ab Fälligkeit, ein Jahr nach dem Tod) sind nicht Gegenstand von § 686.
* § 686 Satz 2 „ohne Verschulden eines Dritten“: Ist die Minderung von einem Dritten verschuldet oder ist das offen, trifft § 686 keine Aussage über den Verlust (RS0106225 behandelt den Verzug des Belasteten); das Modell gibt dafür keine Aussage aus (none). Die Eingabe ist eine `Wertung`.
* § 686 Satz 2 „gänzlich unmöglich“: Das Modell rechnet nur die Minderung (`wertFuerVermaechtnisnehmer`); die gänzlich unmögliche Leistung ist nicht modelliert (siehe „Nicht modelliert“).
* § 687 „Recht auf den ganzen Betrag für den Zeitraum, dessen Anfang er erlebt hat“: Der Wortlaut sagt nicht, ob der Tag des Todes noch zum erlebten Anfang zählt; das Modell zählt den Anfang als erlebt, wenn der Vermächtnisnehmer am Anfangstag oder später stirbt (beidseitig geprüft). Für Zeiträume, deren Anfang er nicht erlebt hat, trifft § 687 keine ausdrückliche Aussage (none).
* § 687 „erst mit Ende des Zeitraums fordern“: Das Modell lässt den Betrag am ersten Tag nach dem Zeitraum fordern; die Zeiträume sind gleich lange Tagesabschnitte, gezählt als Natürliche Zahlen (Annahme: Das Modell rechnet nicht mit Kalendermonaten oder -jahren, die ungleich lang sind; die Länge ist Eingabe, siehe „Nicht modelliert“). Der Anfangstag eines Zeitraums zählt als erlebt, wenn der Vermächtnisnehmer an diesem Tag noch lebt; das stützt sich auf § 903 Satz 1 ABGB (ein Recht, dessen Erwerbung an einen bestimmten Tag gebunden ist, wird mit dem Anfang dieses Tages erworben), ist aber eine Modellentscheidung. Ob es sich überhaupt um ein Rentenvermächtnis handelt (Tatbestand), prüft das Modell nicht.
* § 688 „In allen Fällen, in denen ein Gläubiger von einem Schuldner Sicherstellung fordern kann“: Das Gesetz nennt diese Fälle nicht; das Modell nimmt die Wertung als Eingabe. Kann der Gläubiger nicht fordern, trifft § 688 keine Aussage (none).

## Befunde

* **Anfall (`anfall_am_todestag`, `anfall_bedingt_keine_aussage`, `nachfolger_erleben_anfall`, `nachfolger_erleben_nicht_keine_aussage`, `beispiel_684`):** Das Recht auf das Vermächtnis entsteht in der Regel mit dem Tod und geht auf die Nachfolger über, wenn der Vermächtnisnehmer den Anfall erlebt.
* **Fälligkeit (`ohne_anordnung_faellig_mit_tod`, `anordnung_geht_vor`, `tagNachJahr_nicht_vor_tod`, `geld_nach_einem_jahr`, `sache_in_verlassenschaft_ab_faelligkeit`, `jahresfrist_grenzfaelle`, `beispiel_685`):** Im Zweifel ist das Vermächtnis sofort fällig; Geldvermächtnisse und Sachen außerhalb der Verlassenschaft können erst nach Ablauf eines Jahres geltend gemacht werden, auch nach dem Schalttag.
* **Nutzungen und Verlust (`sache_in_verlassenschaft_nutzungen`, `anderes_nutzungen_keine_aussage`, `lesarten_686_weichen_ab_gdw`, `verlust_ohne_verschulden_traegt_vermaechtnisnehmer`, `verlust_drittverschulden_keine_aussage`, `wert_nach_lasten_und_zuwachs`, `beispiel_686`):** Bei Sachen aus der Verlassenschaft gebühren die Nutzungen und der Zuwachs seit dem Tod; Lasten und unverschuldeter Verlust gehen zu Lasten des Vermächtnisnehmers.
* **Rente (`erster_zeitraum_beginnt_mit_tod`, `anzahl_zeitraeume_gdw`, `forderbar_nach_ende`, `rente_ohne_erlebten_anfang_keine_aussage`, `beispiel_687`):** Der Vermächtnisnehmer hat Anspruch auf den ganzen Betrag jedes Zeitraums, dessen Anfang er erlebt; fordern kann er ihn erst nach dessen Ende.
* **Sicherstellung (`sicherstellung_wie_glaeubiger`, `sicherstellung_nein_keine_aussage`, `beispiel_688`):** Kann ein Gläubiger Sicherstellung verlangen, kann es auch der Vermächtnisnehmer; sonst trifft § 688 keine Aussage.

**Annahmen:** Tage sind Kalendertage (`Datum`) oder Zählungen in Tagen; Beträge in ganzen Cent. Die Wertung, ob ein Gläubiger Sicherstellung verlangen könnte, ist `Wertung`, das Ergebnis lässt `offen` zu. Die Frist des § 685 Satz 2 ist modelliert wie in `Datum.plusJahre` beschrieben, ohne Wochenend- und Feiertagsverschiebung. Der Tag des Anfalls bei aufschiebender Bedingung (§ 684 Abs 1 mit § 699) ist nicht gerechnet.

## Nicht modelliert

* § 684 Abs 1: der Tag des Erwerbs bei Bedingung (§ 699), Annahme und Ausschlagung (§§ 647 ff; nach RS0012606 ist die Annahme keine Voraussetzung des Rechtserwerbs, zum Mietrechtsvermächtnis; das Modell hat die Annahme deshalb nicht als Eingabe), das Schicksal des Rechts, wenn der Vermächtnisnehmer den Anfall nicht erlebt, das Damnationslegat im Einzelnen (RS0109864).
* § 684 Abs 2: der Erwerb des Eigentums nach den Bestimmungen des Fünften Hauptstücks (Titel und Modus, Einverleibung, `ABGB.Eigentum`, `ABGB.UebergabeArten`); der Absatz ist eine reine Verweisvorschrift (RS0012630, RS0012641).
* § 685: der Verzug und die Zinsen ab dem Ende des Jahres (RS0012640), die Hemmung durch die Einrede der Unzulänglichkeit (RS0012633, siehe das Modul `VermaechtnisFreiwerdenKuerzung`), die Verjährung (RS0134222), die Ediktalfrist (RS0008113), Wochenend- und Feiertagsverschiebung.
* § 686: die gänzlich unmögliche Leistung (Satz 2, als eigene Rechtsfolge neben der Minderung), die Verzugszinsen, der Wertersatz für verbrauchte Nutzungen, der Verlust bei Verzug des Belasteten (RS0106225), Lasten im Einzelnen (RS0116775, `ABGB.TestamentVermaechtnis` zu § 653 Abs 2).
* § 687: die Aufwertung von Renten (RS0015305, RS0015324), die Abgrenzung von Unterhalts- und Rentenvermächtnis (RS0015302, siehe `VermaechtnisSchuldUnterhaltAusbildung`), die Höhe des Betrags, Zeiträume in echten Kalendermonaten oder -jahren (das Modell kennt nur gleich lange Tageszählungen), die Prüfung, ob ein Rentenvermächtnis vorliegt.
* § 688: die Fälle der Sicherstellung selbst (nicht im Paket), die Sicherstellung privilegierter Legate und für Minderjährige (RS0008212, RS0008236), die Reallast (RS0008242).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 684 bis 688 ABGB, OGH RS0012606, RS0012630, RS0109864, RS0125594 | `sache_in_verlassenschaft_ab_faelligkeit`, `jahresfrist_grenzfaelle`, `lesarten_686_weichen_ab_gdw`, `anzahl_zeitraeume_gdw`

namespace AustrianLawLean.ABGB.VermaechtnisAnfallFaelligkeit

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 684: Anfall -/

/-- § 684 Abs 1 ABGB: Der Tag, an dem der Vermächtnisnehmer in der Regel das Recht auf das Vermächtnis erwirbt: der Tod des Vermächtnisgebers. Bei aufschiebender Bedingung verweist § 684 auf § 699; dazu trifft er keine Aussage (none). Die Annahme des Vermächtnisses ist keine Eingabe (siehe „Nicht modelliert“, RS0012606). -/
def anfallstag (todestag : Datum) (aufschiebendBedingt : Bool) : Option Datum :=
  if aufschiebendBedingt then none else some todestag

/-- § 684 Abs 1 ABGB („für sich und seine Nachfolger“): Geht das Recht auf die Nachfolger über? Ja, wenn der Vermächtnisnehmer den Anfall erlebt hat. Hat er ihn nicht erlebt, trifft § 684 keine Aussage (none). -/
def geltendAufNachfolger (vermaechtnisnehmerErlebtAnfall : Bool) : Option Bool :=
  if vermaechtnisnehmerErlebtAnfall then some true else none

/-- **Befund (§ 684 Abs 1):** Ohne Bedingung entsteht das Recht am Todestag. -/
theorem anfall_am_todestag (t : Datum) : anfallstag t false = some t := rfl

/-- **Befund (§ 684 Abs 1):** Bei aufschiebender Bedingung trifft § 684 keine Aussage zum Tag des Erwerbs, auch wenn die Bedingung schon eingetreten ist (der Eintritt ist keine Eingabe). -/
theorem anfall_bedingt_keine_aussage (t : Datum) : anfallstag t true = none := rfl

/-- **Befund (§ 684 Abs 1):** Wer den Anfall erlebt, vererbt das Recht auf seine Nachfolger. -/
theorem nachfolger_erleben_anfall : geltendAufNachfolger true = some true := rfl

/-- **Befund (§ 684 Abs 1):** Wer den Anfall nicht erlebt, begründet keine Aussage zu den Nachfolgern; sie gelten nicht als ausgeschlossen. -/
theorem nachfolger_erleben_nicht_keine_aussage : geltendAufNachfolger false = none := rfl

/-- Nicht-Leerheit: Tod am 15. März 2026, keine Bedingung: Anfall am 15. März 2026; bedingt: keine Aussage. -/
theorem beispiel_684 :
    anfallstag ⟨2026, 3, 15⟩ false = some ⟨2026, 3, 15⟩ ∧
    anfallstag ⟨2026, 3, 15⟩ true = none ∧ geltendAufNachfolger true = some true ∧ geltendAufNachfolger false = none := by
  decide

/-! ## § 685: Fälligkeit -/

/-- Der Gegenstand des Vermächtnisses für Satz 2. -/
inductive Gegenstand where
  /-- Ein Geldvermächtnis. -/
  | geld
  /-- Eine Sache, die sich in der Verlassenschaft befindet. -/
  | sacheInVerlassenschaft
  /-- Eine Sache, die sich nicht in der Verlassenschaft befindet. -/
  | sacheNichtInVerlassenschaft
  /-- Ein anderes Vermächtnis (Recht, Forderung, Nutzung, Rente). -/
  | anderes
  deriving DecidableEq, Repr

/-- § 685 Satz 1 ABGB: Der Tag der Fälligkeit: im Zweifel der Todestag; eine Anordnung des Verstorbenen geht vor. -/
def faelligkeit (todestag : Datum) (angeordnet : Option Datum) : Datum :=
  angeordnet.getD todestag

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum :=
  if Datum.le a b then b else a

/-- Der erste Tag nach Ablauf eines Jahres nach dem Todestag (§ 685 Satz 2; Annahme siehe Dateikopf). -/
def tagNachJahr (todestag : Datum) : Datum :=
  Datum.folgetag (Datum.plusJahre todestag 1)

/-- § 685 ABGB: Der früheste Tag, an dem das Vermächtnis geltend gemacht werden kann. Geldvermächtnisse und Vermächtnisse von Sachen, die sich nicht in der Verlassenschaft befinden: nicht vor Ablauf eines Jahres nach dem Tod (Satz 2) und nicht vor der Fälligkeit (Satz 1); bei den anderen ab Fälligkeit. -/
def geltendmachungFruehestens (g : Gegenstand) (todestag : Datum) (angeordnet : Option Datum) : Datum :=
  match g with
  | .geld | .sacheNichtInVerlassenschaft => spaeter (faelligkeit todestag angeordnet) (tagNachJahr todestag)
  | .sacheInVerlassenschaft | .anderes => faelligkeit todestag angeordnet

/-- Kann das Vermächtnis am Tag `heute` geltend gemacht werden? -/
def kannGeltendGemachtWerden (g : Gegenstand) (todestag : Datum) (angeordnet : Option Datum) (heute : Datum) : Bool :=
  Datum.le (geltendmachungFruehestens g todestag angeordnet) heute

/-- **Befund (§ 685 Satz 1):** Ohne Anordnung ist das Vermächtnis im Zweifel mit dem Tod fällig. -/
theorem ohne_anordnung_faellig_mit_tod (t : Datum) : faelligkeit t none = t := rfl

/-- **Befund (§ 685 Satz 1 „im Zweifel“):** Eine Anordnung des Verstorbenen geht vor. -/
theorem anordnung_geht_vor (t a : Datum) : faelligkeit t (some a) = a := rfl

/-- Der Tag nach Ablauf eines Jahres liegt für jeden Todestag nicht vor dem Todestag (das Jahr der Frist ist größer als das Todesjahr). -/
theorem tagNachJahr_nicht_vor_tod (t : Datum) : Datum.le t (tagNachJahr t) = true := by
  have h : t.jahr < (Datum.plusJahre t 1).jahr := by
    simp only [Datum.plusJahre, Datum.plusMonate]; omega
  have h2 : (Datum.plusJahre t 1).jahr ≤ (tagNachJahr t).jahr := by
    simp only [tagNachJahr, Datum.folgetag]
    split <;> try split
    all_goals simp
  simp only [Datum.le, Bool.or_eq_true, decide_eq_true_eq]
  exact Or.inl (by omega)

/-- **Befund (§ 685 Satz 2):** Ein Geldvermächtnis kann ohne Anordnung für jeden Todestag erst am Tag nach Ablauf eines Jahres geltend gemacht werden (Annahme zur Fristberechnung im Dateikopf; die Einzelfälle stehen in `jahresfrist_grenzfaelle`). -/
theorem geld_nach_einem_jahr (t : Datum) :
    geltendmachungFruehestens .geld t none = tagNachJahr t := by
  simp [geltendmachungFruehestens, faelligkeit, spaeter, tagNachJahr_nicht_vor_tod t]

/-- **Befund (§ 685 Satz 2 mit Satz 1):** Bei einer Sache in der Verlassenschaft und anderen Vermächtnissen gilt die Jahresfrist nicht; sie sind ab Fälligkeit geltend zu machen. -/
theorem sache_in_verlassenschaft_ab_faelligkeit (t : Datum) (a : Option Datum) :
    geltendmachungFruehestens .sacheInVerlassenschaft t a = faelligkeit t a ∧ geltendmachungFruehestens .anderes t a = faelligkeit t a :=
  ⟨rfl, rfl⟩

/-- **Befund (§ 685 Satz 2):** Grenzfälle der Jahresfrist: Tod am 15. 3. 2026: Am 15. 3. 2027 noch nicht, am 16. 3. 2027 ja; Tod am 29. 2. 2028 (Schalttag): erster Tag der 1. 3. 2029 (Klemmregel); Tod am 31. 12. 2026: erster Tag der 1. 1. 2028. -/
theorem jahresfrist_grenzfaelle :
    kannGeltendGemachtWerden .geld ⟨2026, 3, 15⟩ none ⟨2027, 3, 15⟩ = false ∧
    kannGeltendGemachtWerden .geld ⟨2026, 3, 15⟩ none ⟨2027, 3, 16⟩ = true ∧
    tagNachJahr ⟨2028, 2, 29⟩ = ⟨2029, 3, 1⟩ ∧ tagNachJahr ⟨2026, 12, 31⟩ = ⟨2028, 1, 1⟩ := by
  decide

/-- Nicht-Leerheit: Sparbuch als Geldvermächtnis, Tod am 15. 3. 2026: erst ab 16. 3. 2027. Die Wohnzimmeruhr aus der Verlassenschaft: sofort am Todestag. Eine Sache außerhalb der Verlassenschaft: wie Geld. Ordnet der Verstorbene eine spätere Fälligkeit an (1. 7. 2027), gilt für das Geld das spätere Datum; eine frühere Anordnung (1. 6. 2026) ändert für das Geld nichts. -/
theorem beispiel_685 :
    geltendmachungFruehestens .geld ⟨2026, 3, 15⟩ none = ⟨2027, 3, 16⟩ ∧
    geltendmachungFruehestens .sacheInVerlassenschaft ⟨2026, 3, 15⟩ none = ⟨2026, 3, 15⟩ ∧
    geltendmachungFruehestens .sacheNichtInVerlassenschaft ⟨2026, 3, 15⟩ none = ⟨2027, 3, 16⟩ ∧
    geltendmachungFruehestens .geld ⟨2026, 3, 15⟩ (some ⟨2027, 7, 1⟩) = ⟨2027, 7, 1⟩ ∧
    geltendmachungFruehestens .geld ⟨2026, 3, 15⟩ (some ⟨2026, 6, 1⟩) = ⟨2027, 3, 16⟩ ∧
    geltendmachungFruehestens .anderes ⟨2026, 3, 15⟩ (some ⟨2026, 6, 1⟩) = ⟨2026, 6, 1⟩ := by
  decide

/-! ## § 686: Nutzungen, Zuwachs, Lasten und Verlust -/

/-- Die Lesarten zu den Nutzungen (siehe Spannung im Dateikopf). -/
inductive Lesart686 where
  /-- Wortlaut: Bei einer Sache aus der Verlassenschaft gebühren die Nutzungen stets. -/
  | wortlaut
  /-- RS0125594: nicht, soweit die Befriedigung des Legatars aufgeschoben werden kann. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 686 Satz 1 ABGB: Gebühren dem Vermächtnisnehmer die seit dem Tod laufenden Zinsen, Nutzungen und der Zuwachs? Nur bei einer Sache aus der Verlassenschaft; für andere Gegenstände trifft § 686 keine Aussage (none). Nach der Rechtsprechung nicht, soweit die Befriedigung aufgeschoben werden kann (Wertung als Eingabe; ist sie offen, ist es auch das Ergebnis). -/
def nutzungenGebuehren (l : Lesart686) (g : Gegenstand) (befriedigungAufschiebbar : Wertung) : Option Wertung :=
  match g with
  | .sacheInVerlassenschaft =>
    match l with
    | .wortlaut => some ja
    | .rechtsprechung => some (nicht befriedigungAufschiebbar)
  | _ => none

/-- Wer den Verlust trägt. -/
inductive Traeger where
  /-- Der Vermächtnisnehmer (§ 686 Satz 2). -/
  | vermaechtnisnehmer
  deriving DecidableEq, Repr

/-- § 686 Satz 2 ABGB: Wer trägt den Verlust, wenn das Vermächtnis gemindert wird (die gänzlich unmögliche Leistung ist nicht modelliert)? Der Vermächtnisnehmer, wenn es ohne Verschulden eines Dritten geschieht; ist ein Verschulden eines Dritten gegeben oder offen, trifft § 686 keine Aussage (none). -/
def verlusttraeger (verschuldetVonDrittem : Wertung) : Option Traeger :=
  match verschuldetVonDrittem with
  | nein => some .vermaechtnisnehmer
  | _ => none

/-- § 686 Satz 1 und 2 ABGB: Der Wert für den Vermächtnisnehmer in Cent (kann negativ sein): Wert beim Tod, dazu Nutzungen seit dem Tod und Zuwachs, abzüglich der Lasten und der unverschuldeten Minderung. -/
def wertFuerVermaechtnisnehmer (wertBeiTod nutzungenSeitTod zuwachs lasten unverschuldeteMinderung : Nat) : Int :=
  (wertBeiTod : Int) + nutzungenSeitTod + zuwachs - lasten - unverschuldeteMinderung

/-- **Befund (§ 686 Satz 1):** Bei einer Sache aus der Verlassenschaft gebühren die Nutzungen nach dem Wortlaut, auch wenn die Befriedigung aufgeschoben werden kann. -/
theorem sache_in_verlassenschaft_nutzungen (b : Wertung) : nutzungenGebuehren .wortlaut .sacheInVerlassenschaft b = some ja := rfl

/-- **Befund (§ 686 Satz 1):** Für andere Gegenstände trifft § 686 keine Aussage; sie gelten weder als mit noch ohne Nutzungen. -/
theorem anderes_nutzungen_keine_aussage (l : Lesart686) (b : Wertung) :
    nutzungenGebuehren l .geld b = none ∧ nutzungenGebuehren l .sacheNichtInVerlassenschaft b = none ∧
    nutzungenGebuehren l .anderes b = none := by
  cases l <;> exact ⟨rfl, rfl, rfl⟩

/-- **Befund (Spannung zu § 686, RS0125594):** Die Lesarten gehen genau dann auseinander, wenn es eine Sache aus der Verlassenschaft ist und die Befriedigung aufgeschoben werden kann oder das offen ist. -/
theorem lesarten_686_weichen_ab_gdw (g : Gegenstand) (b : Wertung) :
    nutzungenGebuehren .wortlaut g b ≠ nutzungenGebuehren .rechtsprechung g b ↔ (g = .sacheInVerlassenschaft ∧ b ≠ nein) := by
  cases g <;> cases b <;> simp [nutzungenGebuehren, Wertung.nicht]

/-- **Befund (§ 686 Satz 2):** Ohne Verschulden eines Dritten trägt der Vermächtnisnehmer den Verlust. -/
theorem verlust_ohne_verschulden_traegt_vermaechtnisnehmer : verlusttraeger nein = some .vermaechtnisnehmer := rfl

/-- **Befund (§ 686 Satz 2):** Bei Verschulden eines Dritten oder wenn das offen ist, trifft § 686 keine Aussage; der Verlust wird weder dem Vermächtnisnehmer noch dem Dritten zugewiesen. -/
theorem verlust_drittverschulden_keine_aussage : verlusttraeger ja = none ∧ verlusttraeger offen = none := ⟨rfl, rfl⟩

/-- **Befund (§ 686):** Jede Last mindert den Wert für den Vermächtnisnehmer um genau ihren Betrag; Nutzungen und Zuwachs erhöhen ihn um genau ihren Betrag. -/
theorem wert_nach_lasten_und_zuwachs (w n z l m : Nat) :
    wertFuerVermaechtnisnehmer w n z (l + 1) m + 1 = wertFuerVermaechtnisnehmer w n z l m ∧
    wertFuerVermaechtnisnehmer w (n + 1) z l m = wertFuerVermaechtnisnehmer w n z l m + 1 ∧
    wertFuerVermaechtnisnehmer w n (z + 1) l m = wertFuerVermaechtnisnehmer w n z l m + 1 := by
  simp only [wertFuerVermaechtnisnehmer]
  push_cast
  omega

/-- Nicht-Leerheit: Ein Mietshaus im Wert von 300 000 Euro, in den ersten drei Monaten 6 000 Euro Mieteinnahmen, 20 000 Euro Hypothek, 10 000 Euro Brandschaden ohne Verschulden eines Dritten (in Cent). Rechtsprechung: Ist die Befriedigung aufschiebbar, gebühren die Mieten nicht. -/
theorem beispiel_686 :
    wertFuerVermaechtnisnehmer 30000000 600000 0 2000000 1000000 = 27600000 ∧
    nutzungenGebuehren .rechtsprechung .sacheInVerlassenschaft ja = some nein ∧
    nutzungenGebuehren .rechtsprechung .sacheInVerlassenschaft nein = some ja ∧
    nutzungenGebuehren .rechtsprechung .sacheInVerlassenschaft offen = some offen ∧
    nutzungenGebuehren .wortlaut .sacheInVerlassenschaft ja = some ja ∧
    verlusttraeger nein = some .vermaechtnisnehmer ∧ verlusttraeger ja = none := by
  decide

/-! ## § 687: Rentenvermächtnis -/

/-- § 687 Satz 3 und der folgenden Zeiträume: der Tag (Zählung in Tagen), an dem Zeitraum `k` beginnt; die Zeiträume sind gleich lang (Annahme). Der erste Zeitraum (`k = 0`) beginnt mit dem Tod des Vermächtnisgebers. -/
def zeitraumBeginn (todVermaechtnisgeber laenge k : Nat) : Nat := todVermaechtnisgeber + k * laenge

/-- § 687 Satz 1: Hat der Vermächtnisnehmer ein Recht auf den ganzen Betrag des Zeitraums `k`? Ja (some), wenn er dessen Anfang erlebt hat: Er lebt am Anfangstag oder später. Sonst trifft § 687 keine ausdrückliche Aussage (none). -/
def anspruchAufGanzenBetrag (betrag todVermaechtnisgeber laenge k todVermaechtnisnehmer : Nat) : Option Nat :=
  if zeitraumBeginn todVermaechtnisgeber laenge k ≤ todVermaechtnisnehmer then some betrag else none

/-- § 687 Satz 2: Der erste Tag, an dem der Betrag des Zeitraums `k` gefordert werden kann: der Tag nach dem Ende des Zeitraums, also der Beginn des nächsten. -/
def forderbarAb (todVermaechtnisgeber laenge k : Nat) : Nat := zeitraumBeginn todVermaechtnisgeber laenge (k + 1)

/-- Die Zahl der Zeiträume, deren Anfang der Vermächtnisnehmer erlebt hat (`laenge` größer null). -/
def anzahlZeitraeume (todVermaechtnisgeber laenge todVermaechtnisnehmer : Nat) : Nat :=
  if todVermaechtnisgeber ≤ todVermaechtnisnehmer then (todVermaechtnisnehmer - todVermaechtnisgeber) / laenge + 1 else 0

/-- **Befund (§ 687 Satz 3):** Der erste Zeitraum beginnt mit dem Tod des Vermächtnisgebers. -/
theorem erster_zeitraum_beginnt_mit_tod (t l : Nat) : zeitraumBeginn t l 0 = t := by
  simp [zeitraumBeginn]

/-- **Befund (§ 687 Satz 1):** Der Zeitraum `k` zählt genau dann, wenn `k` kleiner ist als die Zahl der erlebten Anfänge. -/
theorem anzahl_zeitraeume_gdw (t l d k : Nat) (hl : 0 < l) :
    k < anzahlZeitraeume t l d ↔ zeitraumBeginn t l k ≤ d := by
  simp only [anzahlZeitraeume, zeitraumBeginn]
  by_cases h : t ≤ d
  · simp only [h, ite_true]
    have : k < (d - t) / l + 1 ↔ k ≤ (d - t) / l := Nat.lt_succ_iff
    rw [this, Nat.le_div_iff_mul_le hl]
    constructor <;> intro h2 <;> omega
  · simp only [h, ite_false]
    constructor
    · intro h1; omega
    · intro h2
      -- Nat.mul_comm macht aus k * l das Produkt l * k
      have : t ≤ t + k * l := Nat.le_add_right _ _
      omega

/-- **Befund (§ 687 Satz 2):** Der Betrag eines Zeitraums ist ab dem Tag nach dessen Ende zu fordern: Anfang des Zeitraums plus seine Länge; bei positiver Länge also später als sein Anfang. -/
theorem forderbar_nach_ende (t l k : Nat) :
    forderbarAb t l k = zeitraumBeginn t l k + l ∧ (0 < l → zeitraumBeginn t l k < forderbarAb t l k) := by
  simp only [forderbarAb, zeitraumBeginn]
  have : (k + 1) * l = k * l + l := by rw [Nat.add_mul, Nat.one_mul]
  constructor <;> omega

/-- **Befund (§ 687 Satz 1):** Für einen Zeitraum, dessen Anfang er nicht erlebt hat, trifft § 687 keine ausdrückliche Aussage; es heißt nicht, dass er nichts erhält. -/
theorem rente_ohne_erlebten_anfang_keine_aussage (b t l k d : Nat) (h : d < zeitraumBeginn t l k) :
    anspruchAufGanzenBetrag b t l k d = none := by
  simp only [anspruchAufGanzenBetrag]
  have : ¬ zeitraumBeginn t l k ≤ d := by omega
  simp [this]

/-- Nicht-Leerheit: Monatsrente von 1 000 Euro (Zeiträume zu 30 Tagen, Tageszählung), Vermächtnisgeber stirbt an Tag 100; der Vermächtnisnehmer stirbt an Tag 190: Er erlebt die Anfänge der Tage 100, 130, 160, 190, also vier Zeiträume (der Anfang des Tages 190 zählt noch). Stirbt er an Tag 189: drei Zeiträume. Der erste Betrag ist ab Tag 130 zu fordern. -/
theorem beispiel_687 :
    anzahlZeitraeume 100 30 190 = 4 ∧ anzahlZeitraeume 100 30 189 = 3 ∧ anzahlZeitraeume 100 30 99 = 0 ∧
    anspruchAufGanzenBetrag 100000 100 30 3 190 = some 100000 ∧ anspruchAufGanzenBetrag 100000 100 30 3 189 = none ∧
    anspruchAufGanzenBetrag 100000 100 30 0 100 = some 100000 ∧ forderbarAb 100 30 0 = 130 := by
  decide

/-! ## § 688: Sicherstellung -/

/-- § 688 ABGB: Kann der Vermächtnisnehmer die Sicherstellung seines Vermächtnisses verlangen? Ja, wenn ein Gläubiger von einem Schuldner in einem solchen Fall Sicherstellung fordern könnte (Wertung); offen, wenn das offen ist; kann der Gläubiger sie nicht fordern, trifft § 688 keine Aussage (none). -/
def sicherstellungVerlangen (glaeubigerKoenntefordern : Wertung) : Option Wertung :=
  match glaeubigerKoenntefordern with
  | .ja => some ja
  | .offen => some offen
  | .nein => none

/-- **Befund (§ 688):** Kann ein Gläubiger Sicherstellung fordern, kann es auch der Vermächtnisnehmer. -/
theorem sicherstellung_wie_glaeubiger : sicherstellungVerlangen ja = some ja ∧ sicherstellungVerlangen offen = some offen := ⟨rfl, rfl⟩

/-- **Befund (§ 688):** Kann der Gläubiger es nicht, trifft § 688 keine Aussage; der Vermächtnisnehmer hat damit weder das Recht noch ist es ausgeschlossen. -/
theorem sicherstellung_nein_keine_aussage : sicherstellungVerlangen nein = none := rfl

/-- Nicht-Leerheit: Besteht nach den anderen Vorschriften Anspruch auf Sicherstellung (etwa wegen Gefährdung), hat ihn auch der Vermächtnisnehmer; sonst keine Aussage; offene Wertung: offen. -/
theorem beispiel_688 :
    sicherstellungVerlangen ja = some ja ∧ sicherstellungVerlangen nein = none ∧ sicherstellungVerlangen offen = some offen := by
  decide

end AustrianLawLean.ABGB.VermaechtnisAnfallFaelligkeit
