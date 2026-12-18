# Review UGB Paket 13 (§ 586 bis § 620, Seefrachtrecht), Branch `ugb-paket-13`, Commit aba9b167

Gelesen: alle sechs Module vollständig (Kopf, Code, Sätze, Beispiele), der Bericht `reviews/2026-12-18-ugb-paket-13.md`, `mutiere.json` des Agenten (`/home/hsy/scratch/mut/ug13/`), der Rechtstext je Paragraph über `tools/saetze.py UGB <nr>` und der RIS-Zwischenspeicher. Keine RIS-Abfrage, kein Gate, kein Vollbau; die sechs Einzelbauten (`lake build AustrianLawLean.UGB.<Modul>`) laufen ohne Fehler und Warnung; der Arbeitsbaum ist unverändert (`git status` leer).

**Urteil: nach Fixes mergen.** Kein Befund der Klasse 1 (falsches Recht), die Struktur folgt dem geprüften Paket 12. Zu beheben sind zwei Dinge, die den Aufrufer in die Irre führen können (Nr 1 und Nr 2), und eine falsche Behauptung über den RIS-Text (Nr 3, wichtig für die Meldung an offenesrecht.at).

## Befunde

**muss**

1. **Klasse 4 (Prosa), mit Folgen für die Fehlersammlung: § 616 Abs 3 Satz 1 – die „Auslassungspunkte im RIS-Text“ sind kein RIS-Fehler, sondern ein Fehler im Modul.**
   - Stelle: `AnnahmeZahlungsStattFrachtVerlust.lean:16` (Zitat „… Klausel: … frei von Leckage … wird dieses Recht …“, im Datei-Byte-Dump zweimal U+2026) und `:44` („Der RIS-Text des Abs 3 Satz 1 enthält an der Stelle der Klausel Auslassungspunkte“); ebenso im Bericht, Abschnitt „Spannungen“, letzter Punkt.
   - Befund: Der RIS-Text lautet: „… oder durch die Klausel: „frei von Leckage“ wird dieses Recht nicht ausgeschlossen. …“, also mit den Anführungszeichen „ und “, ohne Auslassung. Geprüft in `.ris-cache/NOR12022150.html` und `.txt` (Abruf vom 18. 12. 2026, 10:57) und in `.ris-cache/GF_10001702_2026-12-18.html`; `tools/saetze.py UGB 616` gibt denselben Wortlaut. Der Agent hat die Anführungszeichen beim Abschreiben durch „…“ ersetzt; `tools/zitate.py` meldet das nicht, weil es an „…“ in Bruchstücke trennt und jedes Stück einzeln findet. Eine Prüfung gegen den dRGBl-Text (1897) war damit nicht nötig; die Quelle (RIS) ist hier fehlerfrei.
   - Richtig wäre: im Zitat die Anführungszeichen (`„frei von Leckage“`, im Zitat selbst in der inneren Form wie im RIS) herstellen, den Satz in den Wortlautfragen und im Bericht streichen. **Keine Meldung an offenesrecht.at.** Der Eintrag gehört nicht in `~/scratch/ris-kandidaten.md`.

2. **Klasse 2 (Ergebnistyp ehrlicher machen): § 611 Abs 1 Satz 1 und 2 (`p611/abs1/satz1`, `satz2`) – `anzeigeRechtzeitig611` nimmt einen einzigen Tag für zwei verschiedene Ereignisse.**
   - Stelle: `BesichtigungAnzeigeFrachtzahlung.lean:163`–`169` (Docstring `:161`: „zeitpunkt ist bei Satz 1 der Tag des Zugangs, bei Satz 2 der Tag der Absendung“).
   - Befund: Bei `aeusserlichErkennbar = .offen` werden beide Lesarten mit demselben `zeitpunkt` gerechnet. Satz 1 verlangt aber den Zugang, Satz 2 nur die Absendung. Der Aufrufer kann nicht beide Tage übergeben. Ich habe es nachgerechnet (Datei unter `/home/hsy/scratch/mut/ug13-review/m611.lean`): Auslieferung 2. 11., abgesandt am 2. 11., zugegangen am 4. 11.: Übergibt der Aufrufer den Absendungstag, ergibt `.offen` den Wert `.ja` (beide Lesarten erfüllt), obwohl nach Satz 1 mit dem Zugang am 4. 11. verspätet wäre; übergibt er den Zugangstag, ergibt es `.offen`. Das Ergebnis hängt von der Wahl des Aufrufers ab, nicht vom Text.
   - Richtig wäre: zwei Eingaben `zugang` und `absendung` (je `Datum`); Satz 1 rechnet mit `zugang`, Satz 2 mit `absendung`; bei offener Erkennbarkeit stimmen beide nur dann überein, wenn beide Tage die Lesart tragen. Beispiel hinzufügen (Absendung am Auslieferungstag, Zugang einen Tag später, Erkennbarkeit offen: `.offen`, nicht `.ja`).

**soll**

3. **Klasse 2: § 597 Abs 2 (`p597/abs2/…`) bei Löschzeit – `nachAblaufLoeschzeit` und `loeschzeitLaeuft` melden „abgelaufen“ (`.ja`/`.nein`) ohne die Tage, die nach § 597 Abs 2 nicht in Ansatz kommen.**
   - Stelle: `LoeschplatzLoeschzeitUeberliegezeit.lean:233`–`240`, Beispiele `:439`–`:452`. Der Kopf nennt die Wanderung des Endes als „nicht modelliert“ (Zeile 84), die Docstrings der beiden Funktionen warnen aber nicht, und es gibt keinen Eingang für ausgenommene Tage.
   - Befund: Fiel Wind und Wetter an einem Tag der Löschzeit (Verhinderung der Beförderung jeder Art von Ladung oder der Ausladung), endet die Löschzeit später als das rechnerische Ende. `loeschzeitLaeuft` gibt nach dem (verschobenen) rechnerischen Ende aber `.nein` („läuft nicht mehr“), `ueberliegezeitBeginn` bekommt dann `nachLoeschzeit = .ja`. Ein feststehendes Ergebnis, das der Text nicht trägt. Dasselbe Muster steht schon im geprüften Modul zur Ladezeit (§ 573); dort wurde nur die Verschiebung beanstandet.
   - Richtig wäre: ein Eingang `ausgenommeneTage` (Mindestzahl feststehend ausgenommener Tage und Zahl möglicherweise ausgenommener Tage aus `tageInAnsatzLoeschen`) und das Ende erst danach über die Fristfunktion rechnen; oder nach dem rechnerischen Ende nur `.offen` geben, solange nicht feststeht, dass kein Tag ausgenommen ist. Mindestens ein Satz im Docstring: „setzt voraus, dass kein Tag nach § 597 Abs 2 ausgenommen ist“.

4. **Klasse 2: Überliegezeit (§ 595 Abs 2, § 596) – kein Ende der Überliegezeit über `Grundlagen.Fristende`.**
   - Stelle: `LoeschplatzLoeschzeitUeberliegezeit.lean:267` (`inUeberliegezeit` ist reine Eingabe) und `:474` (Beispiel `ueberliegezeitEnde ⟨2026,12,20⟩ 14 = ⟨2027,1,3⟩`, `UmladungVerdeckLadezeit.lean:306`: reines `plusTage`).
   - Befund: Der Bericht sagt „Löschzeit und Überliegezeit (Modul 2, beide Lesarten zur Verschiebung auf einen freien Tag, dazwischen `offen`)“. Im Code gilt das nur für die Löschzeit; das Ende der Überliegezeit (Beginn plus Dauer, Fristende mit Verschiebung) kommt nur als Datumsrechnung im Beispiel vor, der Tag des Endes und seine Verschiebung (Sonntag, Feiertag, Karfreitag) nicht. Das Liegegeld (`liegegeldAnspruchLoeschen`) hängt aber genau an diesem Ende.
   - Richtig wäre: entweder `nachAblaufUeberliegezeit` mit `rechtNachAblauf`/`Fristfunktion` ergänzen oder im Bericht und im Kopf sagen, dass das Ende der Überliegezeit nicht gerechnet wird.

5. **Klasse 3 (fest eingebaute Lesart): „höherer Schaden“ ersetzt das Liegegeld (§ 602 `p602/t1`, § 604 Abs 3 `p604/abs3`).**
   - Stelle: `LiegegeldVerhinderungHinterlegung.lean:189`–`190` (`max (tageAusserhalb * s) schadenAusserhalbCent`), `AbnahmeStueckgueterHaftungVerfrachter.lean:138`–`139` (`max (tage * s) schadenCent`); Beispiele `LiegegeldVerhinderungHinterlegung.lean:270`–`271` (6000 bei 4000 Cent Schaden), `AbnahmeStueckgueterHaftungVerfrachter.lean:375` (7000).
   - Befund: Der Docstring nennt die Lesart („ersetzt, nicht ergänzt“), die Beispiele legen sie aber fest, ohne dass ein Satz die zweite Lesart (Liegegeld plus Schaden oder Liegegeld plus Mehrbetrag) zeigt. Meine Handmutante (`max` zu `+` in `anspruch604Cent`, `/home/hsy/scratch/mut/ug13-review/m604.lean`) bricht `anspruch_604_gdw`; die Lesart steckt also im Test. Nach AGENTS.md (offene Lesarten nicht im Code entscheiden) muss die Lesart Pflichtparameter sein oder das Ergebnis zwischen den Lesarten `offen`.
   - Richtig wäre: `anspruchUeberschreitung`/`anspruch604Cent` liefern (kleinster, größter Betrag) als Spanne aus den beiden Lesarten, oder ein Parameter `Lesart`; die Beispiele zeigen beide.

6. **Klasse 3 (fest eingebaute Lesart): „verhältnismäßig“ in § 617 Abs 2 Satz 2 (`p617/abs2/satz2`) und § 619 Abs 2 (`p619/abs2`).**
   - Stelle: `AnnahmeZahlungsStattFrachtVerlust.lean:160`–`161` (`frachtBauschCent * verloreneMenge / gesamteMenge`), `:241`–`242` (`bedungeneFrachtCent * (übernommen − vereinbart) / vereinbart`).
   - Befund: Der Maßstab (Menge, Wert, Gewicht, Raum) und die Rundung (abgerundet, zu Lasten des Verfrachters) sind festgelegt; der Text sagt dazu nichts. Der Docstring nennt die Mengenlesart, kein Satz zeigt den Unterschied zu einer anderen.
   - Richtig wäre: der Maßstab als Eingabe (`verhaeltnis : Nat × Nat`, vom Aufrufer bestimmt) oder ein Ergebnis `none`, wenn der Maßstab nicht angegeben ist; Rundung ausdrücklich nennen.

7. **Klasse 2: § 617 Abs 2 Satz 2 – der Abzug verlangt keinen Verlust „durch Unfall“.**
   - Stelle: `AnnahmeZahlungsStattFrachtVerlust.lean:153`–`156` (`abzugVerhaeltnismaessig` hat nur `verlustEinesTeilsDerGueter`).
   - Befund: Satz 2 knüpft an „in einem solchen Falle“ (Satz 1: „Diese Vorschrift“ = Abs 1, Verlust durch Unfall). Die Funktion gibt den Abzug (`.ja`) auch bei Verlust eines Teils durch natürliche Beschaffenheit, wofür § 618 Abs 1 die volle Fracht gibt. Der Satz `abgrenzung_617_618` (`:227`) hält das nicht auf, weil er nur `frachtEntfaelltBeiVerlust` betrifft.
   - Richtig wäre: Eingabe `verlorenDurchUnfall` (Wertung) und `Wertung.und` mit dem Teilverlust; Satz, dass bei natürlicher Beschaffenheit kein `.ja` herauskommt.

8. **Klasse 3 (schwacher Satz): `abgrenzung_617_618` beweist eine Eigenschaft der Kodierung, nicht des Rechts.**
   - Stelle: `AnnahmeZahlungsStattFrachtVerlust.lean:215`–`219` (`istUnfall`: „unterwegs gestorbene Tiere“ sind `.nein`), `:226`–`230`.
   - Befund: Der Satz „Die beiden Vorschriften widersprechen sich nicht“ gilt nur, weil `Verlustursache` die Fälle künstlich trennt und `istUnfall .tierUnterwegsGestorben = .nein` setzt. Ein Tier kann bei einem Unfall sterben (Schiffbruch); dann stehen § 617 Abs 1 und § 618 Abs 1 nebeneinander. Das ist eine Lesart (Vorrang) und steht im Kopf nicht.
   - Richtig wäre: `istUnfall .tierUnterwegsGestorben = .offen` (und `natuerlicheBeschaffenheit = .nein` belassen); der Satz sagt dann nur noch, was bewiesen ist, oder nennt das Verhältnis der beiden Normen in den Wortlautfragen als offen.

**kann**

9. **Klasse 4: Wortlautfragen und Code widersprechen sich bei § 617 Abs 1 („Gegenteil bedungen“).** `AnnahmeZahlungsStattFrachtVerlust.lean:45` sagt „das Modell gibt dann `offen`“; der Code gibt `.nein` (`frachtEntfaelltBeiVerlust … .ja = .nein`, Beispiel `:307`, Satz `unfall_617_gdw`). Mit der Regel „Feststehende Ausnahme schlägt offen“ ist `.nein` vertretbar; dann ist der Satz in den Wortlautfragen zu ändern. Ebenso die Aussage „Die Eingeliefertengüter sind nie maßgebend“ im Befund (`:281`, Docstring zu `menge_620_gdw`): bewiesen ist nur, dass das Modell `some .eingelieferte` nie nennt (eine andere Vereinbarung bleibt möglich); Text auf „das Modell nennt sie nie“ ändern.

10. **Klasse 3: § 587 Z 2 Satz 3 (`p587/z2/satz3`) – „sein Bewenden“ fest als Wegfall der Sperre und der Ersatzpflicht.** `FautfrachtTeilladungStueckgueter.lean:192`–`194`, `:225`–`226`: Die Sperre `sperreWiederausladung` ist bei Rücktritt sämtlicher Befrachter feststehend `.nein`; die Ersatzpflicht fällt auf `.offen`. Die Lesart („Rückfall auf die §§ 581, 582 insgesamt“) steht in den Wortlautfragen, aber nicht im Docstring der Definition, und kein Satz zeigt den Unterschied zur engeren Lesart (nur Satz 1 entfällt). Docstring ergänzen oder Rücktritt aller als Eingang mit `.offen` behandeln.

11. **Klasse 2/3: § 587 Z 2 Satz 2 (`p587/z2/satz2`) ohne `fall581Oder582`.** `ersatzpflicht587` (`:225`) hat die Voraussetzung „in den Fällen der §§ 581, 582“ nicht als Eingang (anders `wiederausladungVerlangbar587`, `:198`). Satz 2 folgt zwar im Text dem Satz 1; ohne Eingang gibt `ersatzpflicht587` `.ja`, wenn irgendeine Wiederausladung bei Teil oder Raum feststeht. Eingang ergänzen oder im Docstring als Annahme nennen.

12. **Klasse 3: § 598 bis § 602 und § 594 gelten dem Wortlaut nach nicht für Stückgüter (§ 604, § 605), die Funktionen haben aber keinen `Vertragsgegenstand`.** `liegegeldBeiVerhinderungLoeschen`, `hinterlegungBefugt`, `anspruchUeberschreitung` (`LiegegeldVerhinderungHinterlegung.lean`) liefern `.ja` für jeden Gegenstand; nur `anzeigepflicht603` (`:230`) macht den Anwendungsbereich sichtbar. In den Wortlautfragen zu § 603 offen vermerkt; eine Zeile im Docstring (‚für Stückgüter gilt § 604‘) reicht.

13. **Klasse 3: Doppelte Definitionen zu Paket 12.** `loeschUeberliegezeitTage` ist `UmladungVerdeckLadezeit.ueberliegezeitTage` (`:327`/`:261`), `ueberliegezeitBeginn` ist `ueberliegezeitBegonnen` (`:372`, der Satz `ueberliegezeit_beginn_596` zeigt `rfl`), `loeschUeberliegezeitVereinbart` ist `ueberliegezeitVereinbart`. Wiederverwenden statt kopieren (weniger Mutationsfläche, ein Ort zu pflegen).

14. **Klasse 3: `anspruch_586_abs2` / `weitere_ansprueche_586` / `anrechnung_586` sind Identitäten mit Scheinparameter** (`FautfrachtTeilladungStueckgueter.lean:104`, `:127`, `:135`). AGENTS.md erlaubt das für vom Text verlangte Unerheblichkeit; der Beweis ist `rfl` und jeder Mutant ist gleichwertig oder fehlt. In Ordnung, nur festgehalten (der Agent hat die Handmutanten gebaut und gemeldet).

15. **Klasse 4: `@nicht-modelliert p618/abs2`** (`AnnahmeZahlungsStattFrachtVerlust.lean:63`). Trägt (reine Verweisung, keine eigene Rechenregel), nennt aber nur „nicht gelesen“. Besser: „später in Paket 15 oder 16 (große Haverei)“, damit der Verweis nachgetragen wird.

16. **Fristfunktion der Löschzeit nicht benannt.** `rechtNachAblauf` (`SchifferEntlassungHeuer.lean:129`) rechnet über `Regel.zivilrecht` und die Spanne, wie im reviewten Paket 12; ob die Löschzeit eine Handlungsfrist (`Fristfunktion.handlung`) oder eine reine Zeitablauf-Frist (`zeitablauf`, kein Art 5) ist, steht nirgends. Ein Satz im Kopf genügt (`zeitablauf` gäbe ein festes Ende statt `offen`).

## Werkzeuge

- `stellen.py --streng` (sechs Module): 70/70 Absätze, 100/100 Sätze, 0 Fehler, 0 Warnungen. `@nicht-modelliert`: nur `p618/abs2` (Begründung trägt, siehe Nr 15).
- `hinweise.py` (sechs Module): 0 Fehler, 0 Hinweise, keine Rechtssatz-Zitate.
- `mutiere`: nicht neu gelaufen (350 bis 400 Mutanten, würde das 2-Prozess-Limit lange belegen); gelesen wurde `/home/hsy/scratch/mut/ug13/mutiere.json` (Erstlauf): 364 Mutanten, 330 gültig, 301 getötet, 29 überlebt. Die 29 überlebenden: 26 vertauschte Operanden von `Wertung.und`/`oder` (gleichwertig), 1 Negation des Scheinparameters `leckageVereinbarungOderKlausel` (gleichwertig, durch `ueberlassung_616_gdw` festgehalten), 2 `argKalender .offen → .ja` in `dreiTageEnde`/`jahresfristEnde`, ein `.nurLiegegeld`-Zweig. Die letzten drei wurden vom Agenten behandelt (neue Sätze `karfreitag_beispiele`, `ueberliegezeit_595_vermutung_beispiele`, gezielte Nachläufe; Dateien unter `ug13b/`). „Sätze ohne brechenden Mutanten“: `anrechnung_586`, `anspruch_586_abs2`, `weitere_ansprueche_586`, `loeschzeitbeginn_tag`, `in_ansatz_sonntag_feiertag_597`, `in_ansatz_abnahme_597`, `liegegeld_598_abschnitt`, `anwendbar_617_alle_gegenstaende`: alle begründet (Unerheblichkeit per `rfl`, Lemma). „Definitionen ohne Mutant/Killer“: sieben, alle durch Handmutanten getötet (Dateien unter `ug13b/hand/` vorhanden). Behandelt, keine Lücke.

## Satz für Satz

(Gelesen gegen `saetze.py` und den Code; bei Beispielen das Datum nachgerechnet: 2. 11. 2026 Montag; 14. und 20. 12. 2026 Montag/Sonntag; 5. 12. 2026 Samstag; 8. 12. 2026 Dienstag, Feiertag; 3. 3. 2026/2027 Dienstag/Mittwoch; 5. 12. 2025 Freitag; Karfreitag 26. 3. 2027, Ostermontag 29. 3. 2027; alle stimmen.)

- § 586 Abs 1 bis 3: in Ordnung (Nr 14 als Hinweis). § 584 Abs 1 bleibt unberührt: Lesart genannt.
- § 587 Satz 1, Z 1 Satz 1 und 2: in Ordnung (Spanne bei offener Voraussetzung, zwei Ausnahmen je eigene Wertung). Z 2 Satz 1 bis 3: Nr 10, Nr 11.
- § 588 Abs 1 bis 3: in Ordnung (Kundgabe `ja`/`nein` als Voraussetzung des Anspruchs, nie `ja` ohne Säumnis).
- § 589 Abs 1 und 2: in Ordnung („nur nach Maßgabe“ als notwendige Bedingung, Lesart ohne Teil/Raum genannt).
- § 590: in Ordnung (Tagesgenauigkeit als Annahme genannt). § 591: in Ordnung (Handlungsfrist, `anspruchBisAblauf` mit Spanne, Zivilrecht).
- § 592: in Ordnung. § 593: in Ordnung.
- § 594 Abs 1, 2, 4, 5, 6: in Ordnung („nur dann“ als notwendige Bedingung). Abs 3: Beginntag-Lesart genannt, `loeschzeit_beispiele` zeigt sie (Handmutante `tage − 1` → `tage` bricht den Satz); Ende der Löschzeit siehe Nr 3, Nr 16.
- § 595 Abs 1 bis 3: in Ordnung (Vermutung des Abs 3 ehrlich als `offen` bei dargetanem Gegenteil). § 596 Abs 1 bis 3: in Ordnung (Tag der Erklärung `offen`). Überliegezeit-Ende: Nr 4.
- § 597 Abs 1 und 2: Auswahl in Ordnung; Anwendung auf die Löschzeit: Nr 3.
- § 598: in Ordnung. § 599: in Ordnung (Eingabe je Frage, `weichtAb`). § 600: in Ordnung. § 601 Abs 1 und 2: in Ordnung.
- § 602: Lesart „ersetzt“ Nr 5. § 603: in Ordnung, Hinweis Nr 12.
- § 604 Abs 1 und 2: in Ordnung. Abs 3: Nr 5 (kein Verschuldensmerkmal wie im Text, richtig). § 605: in Ordnung.
- § 606 Satz 1 und 2: in Ordnung (Haftung `ja` erst bei feststehender Abwendbarkeit; Unabwendbarkeit feststehend `nein`). § 607: in Ordnung (Abs 2 Satz 2 aus der Bedienung herausgenommen). § 608 Abs 1 bis 3: in Ordnung; die Widerleglichkeit der Vermutung (Abs 2) ist als Lesart genannt, der Gegenbeweis durch Beispiel gezeigt (kein Parameter, aber zulässig nach der Regel „Lesart im Kommentar plus Beispiel“; siehe Nr 9 als Randnotiz). § 609: in Ordnung.
- § 610: in Ordnung. § 611 Abs 1 bis 3: Nr 2 (Zeitpunkt), sonst in Ordnung (drei Tage als Handlungsfrist über `Fristfunktion.zivilrecht`, Ereignistag zählt nicht, Beispiel mit Samstag und Karfreitag). § 612: in Ordnung (Jahresende, Verschiebung, `none`-Stichtag; `Datum.plusJahre` klemmt den 29. 2. auf den 28. 2). § 613 bis § 615: in Ordnung.
- § 616 Abs 1 bis 4: in Ordnung im Recht; Prosa Nr 1. § 617 Abs 1: in Ordnung; Abs 2 Satz 2: Nr 7, Nr 6. § 618 Abs 1: in Ordnung; Abgrenzung: Nr 8; Abs 2: Nr 15. § 619: Nr 6. § 620: in Ordnung („im Zweifel“ als `none` ohne Zusatz; Nr 9 nur Prosa).

## Eigene Mutanten

- `AbnahmeStueckgueterHaftungVerfrachter.lean:139` (`max (tage * s) schadenCent` zu `tage * s + schadenCent`): GETÖTET (`anspruch_604_gdw` bricht); zeigt, dass die Lesart im Test fest steht (Nr 5).
- `LoeschplatzLoeschzeitUeberliegezeit.lean:229` (`plusTage (tage - 1)` zu `plusTage tage`): GETÖTET (`loeschzeit_beispiele` bricht); die Beginntag-Lesart ist durch ein Beispiel festgehalten.

Dazu eine Rechenprobe ohne Änderung (`#eval` auf einer Kopie): `anzeigeRechtzeitig611 .offen ⟨2026,11,2⟩ ⟨2026,11,2⟩ = ja`, mit `⟨2026,11,4⟩ = offen` (Nr 2).

## Gegenprobe Offenes Recht

Nicht gemacht (optional, keine Abfragen).

## Nicht geprüft

- Gate (Hash-Ratsche, Negativkontrollen, Link-Check), Vollbau, Astro-Build, `module_erzeugen.py` (Diff von `site/module.md` und `AustrianLawLean.lean` gelesen: sechs Zeilen, passend).
- `mutiere.py` nicht neu gelaufen (siehe oben); die Endstände nach den Nachläufen aus dem Bericht des Agenten, nicht selbst gerechnet; die Handmutanten unter `ug13b/hand/` nicht wiederholt.
- RIS-Text: nur der Zwischenspeicher gelesen, keine Abfrage; der dRGBl-Text von 1897 nicht eingesehen (für § 616 Abs 3 nicht nötig, siehe Nr 1).
- Rechtsprechung (VwGH/VfGH, OGH) und die große Haverei (§ 618 Abs 2) nicht geprüft; die Aussage „0 Treffer“ je Paragraph nicht nachgeprüft.
- Parameternamen in Code-Schrift: in den Köpfen der sechs Module mit einem Hilfsskript gegen alle Deklarationen von `AustrianLawLean` geprüft (keine Parameternamen, keine mehrdeutigen Namen); die Docstrings der einzelnen Definitionen nur beim Lesen. Satznamen: 90 Sätze, keine Dopplung innerhalb des Pakets, keine Treffer in Hauptrepo, `-agy` und `-ug`.
- `tools/kernlogik.py`, PLAN.md und `site/befunde.md` nicht geprüft (Sache des Hauptagenten).
- Schlusssatz „Keine Rechtsauskunft. Siehe README.“ steht in allen sechs Modulen.

## Zusammenfassung

Urteil: **nach Fixes mergen.** Befunde: Klasse 1: 0. Klasse 2: 5 (Nr 2, 3, 4, 7, 11). Klasse 3: 7 (Nr 5, 6, 8, 10, 12, 13, 14; Nr 14 nur als Hinweis ohne Mangel). Klasse 4: 4 (Nr 1, 9, 15, 16). Davon muss: Nr 1 und Nr 2; soll: Nr 3 bis 8; kann: Nr 9 bis 16. Wichtigste Folge für die Fehlersammlung: Die Auslassungspunkte in § 616 Abs 3 sind kein RIS-Fehler, sondern ein Abschreibfehler im Modul; nichts zu melden.
