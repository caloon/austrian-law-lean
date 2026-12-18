# Review: Branch `fristende-verjaehrung` (Commit 7f689792)

Worktree `/home/hsy/p/austrian-law-lean-fr`, Diff gegen `git merge-base HEAD origin/main` (36 Dateien, +1146/−376).
Nichts geändert, nichts committet.

## Urteil: **nach Fixes mergen**

Die rechtliche Kernlinie hält der Prüfung am RIS stand: Eine Rückwärtsfrist rückt nicht auf den nächsten Werktag.
Eine Handlungsfrist (Art 5 EuFrÜb, § 903 Satz 3 ABGB) wird anders behandelt als ein reiner Zeitablauf.
RS0017546 ist überholt. Offen sind ein paar sachliche Fehler im Text (veralteter Absatz, falscher Wochentag),
zwei Überdehnungen bei der Rechtsprechung und eine im Code versteckte Annahme zum Samstag (siehe „soll“ 3).
Das lässt sich ohne neue Modellierung beheben.

## Was ich geprüft habe

- **RIS-Volltexte** (je 1 Abruf, ≥ 1,2 s Pause), Zitate wörtlich verglichen:
  - 10 ObS 90/20p (Rn 17, 22, 23, 25),
  - 1 Ob 55/13i (Punkt 4),
  - 7 Ob 157/07z,
  - 10 ObS 160/20g (Rn 15 bis 18),
  - RS0017546 (live per OGD-API; nicht im Repo-Cache).
- **Rechtssätze aus dem Cache** (`tools/rechtsprechung.py zeigen`): RS0017550, RS0122645, RS0017527, RS0028167, RS0116194,
  RS0017537, RS0017541, RS0060996, RS0017532.
- **Erläuternder Bericht** zum Übereinkommen (rm.coe.int/16800c96c6): Nr 15, 17, 29, 30 wörtlich verglichen.
- **Datumsbeispiele** mit Python nachgerechnet (Wochentage aller neuen Beispiele).
- **Repo-weites grep** nach `rueckforderungInFristW`, `abrechnungRechtzeitigW`, `beideLesarten`, `endeBeiderLesarten`
  und dem Parameter `r` von `erklaerungRechtzeitig`.
- **Namenscheck** der Code-Schrift-Namen in allen hinzugefügten Zeilen (233 Namen) per Skript.
- Alle geänderten Module gelesen. Nicht ausgeführt: Gate, Vollbau, npm, `verify/check_links.sh`.

**Nicht unabhängig geprüft** (nur aus dem Bericht übernommen): OLG Wien 16 R 83/24d, 8 Rs 110/25t, 15 R 157/24d,
33 R 165/25i und OGH 1 Ob 41/99g.

## Bestätigt (kein Befund)

- Die Zitate aus 10 ObS 90/20p stimmen.
  - Rn 17: „Ablaufhemmung für materiell-rechtliche (vorwärtsberechnete) Fristen“ und „andere Interessenslage“.
  - Rn 22: Der Antrag am nächsten Werktag nach dem Pfingstmontag war verspätet.
  - Rn 23: Die überwiegende Lehre wendet § 903 spiegelbildlich an, Kolmasch widerspricht.
  - Rn 25: Die Frage bleibt offen.
- Die drei Passagen aus 1 Ob 55/13i (Punkt 4) stimmen wörtlich. Es war eine Verjährung nach § 1489, das Ende lag auf
  Sonntag, 19. 8. 2012, die Klage am Montag war rechtzeitig.
- Die Rechtssatztexte stimmen mit dem Cache überein.
- Erläuternder Bericht Nr 15, 29 und 30 stimmen wörtlich.
- Nr 17 schließt zusätzlich rückwärts gerechnete Fristen aus. Das stützt Art 1 Abs 1 letzter Satz.
- Aussagen zu 7 Ob 157/07z stimmen im Wortlaut. Der entschiedene Fall war aber ein Sonntag und eine
  einstweilige Verfügung (siehe „soll“ 4).
- Die Beispieldaten sind richtig: 15. 3. 2031 Sa, 15. 3. 2032 Mo, 15. 6. 2032 Di, 31. 8. 2027 Di, 1. 9. 2027 Mi,
  31. 12. 2028 So, 5. 6. 2028 Pfingstmontag, 10. 6. 2028 Sa. Die Rechnungen in `Pachtzins`, `Eintragung`,
  `Kuendigung` und `OGAufloesung` stimmen.
- Verwaiste Erwähnungen entfernter APIs gibt es nicht.
  - `rueckforderungInFristW` und `abrechnungRechtzeitigW` stehen nur in `CORRECTIONS.md:18`, in den Berichten
    unter `reviews/` und in älteren Berichten. Das ist beabsichtigt.
  - `beideLesarten` besteht lokal in `KlGG/Kuendigung.lean` weiter (Zeilen 417, 429, 578; dort gültig) und ist nur aus
    `Pachtzins` entfernt.
  - `endeBeiderLesarten` (`FirmenbuchFuehrung`) wird weiter verwendet.
  - Der Parameter `r` von `erklaerungRechtzeitig` taucht nirgends mehr auf.
  - In `site/` gibt es keine Treffer.
- Von 233 Code-Schrift-Namen sind 24 nicht auflösbar. Das sind zum Großteil gewollte Erwähnungen (Aktenzahlen, `Bool`,
  `lake`, Gesetzeskürzel, die absichtlich genannten entfernten APIs). Echte Kandidaten stehen unter „kann“ 6.

## Zu `Regel.keine` für `Lagergeschaeft` und `RuecknahmeGutes`

**Vertretbar**, mit Einschränkung. Der Fristablauf nach § 420 Abs 2 (drei Monate seit der Einlieferung) und die
Sperre bzw. Kündigungsfrist der Rücknahme sind Fälligkeits- und Wartezeitenden. Vor ihrem Ablauf ist keine Handlung
vorzunehmen. Das passt zu Nr 30 des Erläuternden Berichts („mere passing of time“) und zu Art 5 („vor deren Ablauf
eine Handlung vorzunehmen ist“).

Die Stütze in der Rechtsprechung ist dünn: Nur der Bericht (Nr 30) trägt die Einordnung, und der ist nicht verbindlich.
Der Bericht (Open Point 7) fragt Harald schon danach. Bis zu seiner Bestätigung sollten die Texte das Wort „entschieden“
vermeiden (siehe „soll“ 4).

## muss

Keine Befunde, die den Merge allein blockieren.

## soll

1. **Veralteter Absatz in `UGB/Lagergeschaeft.lean:49`.**
   Der letzte Satz sagt, die Verjährung (`RuecknahmeGutes`, `Ablieferungshindernisse`) übernehme das Fristende des
   Spediteurs, „das ein Ende an einem freien Tag `offen` lässt“. Das widerspricht dem Code. In
   `SpeditionFesteSpesenVerjaehrung` rückt ein Ende an einem freien Tag jetzt nach § 903 Satz 3 und Art 5 auf den
   nächsten Werktag. Nur der Karfreitag bleibt `offen`. Außerdem: `RuecknahmeGutes` rechnet seine Fristen jetzt
   mit `Regel.keine`, und `Ablieferungshindernisse` ist im Diff gar nicht berührt. Satz streichen oder umformulieren.

2. **Falscher Wochentag in `KlGG/Kuendigung.lean:546`** (`frist_weit_zu_spaet`, Doku-Kommentar):
   „am 1. September (ein Tag nach dem letzten Zugangstag, Dienstag)“. Der 31. 8. 2027 ist der Dienstag und der
   1. 9. 2027 ein Mittwoch. Die alte Fassung sagte „Mittwoch“, die Umformulierung hat den Fehler hineingebracht.

3. **Der Samstag ist als frei in den Code eingebaut, aber nur in Annahme (8) offen gelegt.**
   `vorangehenderWerktag` nutzt `Regel.art5.frei` und behandelt den Samstag als frei. Die Modellregel
   `Regel.abgb903` kennt den Samstag dagegen als Werktag. Art 5 gilt rückwärts nicht (Art 1 Abs 1 letzter Satz;
   Bericht Nr 17). Eine spiegelbildliche Anwendung von § 903 Satz 3 würde ein Ende am Samstag auf dem Samstag
   lassen und ein Ende am Sonntag auf den Samstag legen, nicht auf den Freitag. Die Lehrmeinung von Kolmasch (kein
   Effekt) gibt dem Samstag ebenfalls keine Wirkung. Beide gängigen Lesarten bewerten ein Ende am Samstag also
   als `ja`, das Modell liefert dagegen `offen`.
   Der Befund zieht sich durch die Beispiele (`fristfunktion_beispiele`, `unterpachtTerminW`,
   `bekanntmachung_freier_tag`, `erklaerungRechtzeitig` u. a.).
   Annahme (8) in `Grundlagen/Fristende.lean:228` sagt nur, 10 ObS 90/20p entscheide die Samstagsfrage nicht. Die
   Modultexte, die Samstagsbeispiele enthalten, erwähnen sie nicht.
   AGENTS.md verlangt: „Offene Lesarten nicht im Code entscheiden“. Ein Beispiel darf kein Ergebnis festlegen.
   Vorschlag: Die Modultexte verweisen auf Annahme (8). Oder der Samstag wird als sichtbare Teillesart modelliert.
   Zumindest sollten die Beispiele mit Samstagsende ausdrücklich als „Folge der Annahme (8)“ gekennzeichnet sein.

4. **Rechtsprechung überdehnt.**
   - `Grundlagen/Fristende.lean:89`: Für Zeitablauf wird „OGH 10 ObS 160/20g (Rn 15 bis 18)“ als Beleg genannt, die
     Entscheidung „folge dem“ (Nr 30). Rn 15 bis 18 behandeln aber die Altersstufen des § 24c KBGG, nicht den
     Grundsatz „bloßer Zeitablauf“. Nur die Nr 30 des Berichts trägt die Einordnung. Das gilt auch für
     `Fristende.lean:398`. Der Beleg ist zu streichen oder auf das zu beschränken, was die Rn tatsächlich sagen
     (Wortlaut nur der Rn 15 bis 18 prüfen). Die OLG-Entscheidung 33 R 165/25i habe ich nicht geprüft.
   - `ABGB/VerjaehrungHemmung.lean:81`: „7 Ob 157/07z (Samstag)“ steht unter der Rechtsprechung zur Verjährung. Die
     Entscheidung betrifft eine Befristung der einstweiligen Verfügung (§ 382b Abs 4 EO) und einen Sonntag. Nur der
     Rechtssatz nennt den Samstag. Klarstellen („Befristung einer EV, Sonntag; im Rechtssatz auch Samstag“).
   - `VersVG/Praemienverzug.lean:66`, `:156` (und `BTVG/Ruecktritt.lean:51`, `:73`): Dass § 38 VersVG jetzt auf den
     nächsten Werktag rückt, ist eine Folgerung. RS0017546 hat § 38 Abs 1 VersVG zum Gegenstand
     und ist durch 7 Ob 206/66 u. a. („gegenteilig“) überholt. Eine Entscheidung speziell zu § 38 liegt nicht vor.
     Im Text als Analogie bzw. Schluss kennzeichnen.

5. **Hausstil (AGENTS.md): „…“ nur für Normtext, »…« für Wortlaut von Rechtssätzen und Entscheidungen, ‚…‘ sonst.**
   - `GlBG/Fristen.lean:36`, `:50` (RS0017546, RS0017550),
   - `GlBG/GueterRechtsfolgen.lean:55` (RS0017546),
   - `ABGB/VerjaehrungHemmung.lean:79` und `:187` (5 Ob 147/98y „unmittelbar“),
   - `BTVG/Ruecktritt.lean:51` (RS0017546 „nur für rechtsgeschäftliche Fristen oder Termine“),
   - „spiegelbildlich“ in „…“ in `Grundlagen/Fristende.lean:94`, `:384`, `UGB/RechnungslegungFristen.lean:26`, `:110`,
     `UGB/OGAufloesung.lean:47`, `:235` (kein Normtext; ‚…‘ oder ohne Anführung),
   - ›…‹ in `UGB/RechnungslegungFristen.lean` (neuer Block) ist kein Hausstil.

6. **Theoremqualität.**
   - `Grundlagen/Fristende.lean:1103` `rueckwaerts_spaet` (Beweis `aus_spaet _ _`) gilt per Konstruktion, ist aber als
     Schlüsselsatz in der Modultabelle und in Befunden („der nächste Werktag ist keine Lesart“) geführt. Der Beweis zeigt
     nur, dass das Modell so gebaut ist. Die Aussage trägt der Beleg 10 ObS 90/20p, nicht der Satz. Als
     Definitionsentfaltung kennzeichnen und aus den Schlüsselsätzen nehmen (Regel in AGENTS.md).
   - `:1094` `zeitablauf_ende` (`rfl`) und `:1475` `argKalender_vorgabe` (`rfl`) sind ebenfalls reine
     Entfaltungen und nicht als solche gekennzeichnet. `:1097` `zeitablauf_eq_keine` ist nahezu definitorisch.
   - Gehaltvoller sind `rueckwaerts_nie_spaeter`, `vorangehenderWerktag_*`, `rueckwaerts_nach_rechnerisch_verspaetet`
     und die Rechtzeitig-Sätze.

7. **`UGB/FirmenbuchVerlegungPublizitaet.lean:40` und Umfeld.**
   Der Text nennt die Frist des § 15 Abs 2 Zeitablauf (Nr 30), hält aber zwei Lesarten (`endeBeiderLesarten`) offen.
   Das ist mit der Entscheidung `Regel.keine` für `Lagergeschaeft` nicht stimmig. Außerdem ist die
   Frist „15 Tage nach der Eintragung“ für die Rechtshandlung (`innerhalb15Tagen`) eher eine Handlungsfrist.
   Klären und einheitlich einordnen.

## kann

1. `UGB/UmladungVerdeckLadezeit.lean:345`: Der Doku-Kommentar von `erklaerung_rechtzeitig_nein` ist verunglückt
   („mehr als drei Kalendertage vor dem Ende ist sie nicht mehr abgegeben“). Gemeint ist: Eine Erklärung nach dem letzten
   rechnerischen Tag ist verspätet.
2. `KlGG/Pachtzins.lean:303`: Titel von `bekanntmachung_freier_tag` („Ein freier Tag am rechnerischen Ende …“) ist
   ungenau. Das rechnerische Ende (1. 3. 2027) ist ein Montag. Der freie Tag ist der Tag der Strengzählung (So, 28. 2.).
3. `UGB/OGAufloesung.lean` (Mutationsabschnitt): Die Zahlen 54/48/44/4/6 stehen vor und nach der Änderung
   identisch. Prüfen, ob sie neu berechnet wurden (nur der Gate kann das klären, ich habe kein Gate laufen lassen).
4. Der Bericht nennt `Ablieferungshindernisse` unter den geänderten Modulen, im Diff ist das Modul aber nicht enthalten
   (es übernimmt die Regel über `SpeditionFesteSpesenVerjaehrung`, daher in Ordnung).
5. Der Bericht beschreibt `Regel.keine` als „Voreinstellung der Eingabe `r`“, `Lagergeschaeft` verwendet aber nicht
   `Fristfunktion.zeitablauf`, sondern die Regel direkt. Beide sind nach `zeitablauf_eq_keine` gleich. Ein Satz
   zur Verbindung genügt.
6. **Namen in Code-Schrift**, die der Webseitenbau vermutlich nicht als Deklaration auflöst: `frueh`, `spaet`,
   `rechnerisch`, `karfreitagFrei` (neu in `UGB/RechnungslegungFristen.lean` und `KlGG/Kuendigung.lean`). Sie stehen
   nicht in `site/code-ohne-api.txt`. Prüfen mit `verify/check_links.sh` (braucht npm, hier nicht gelaufen). Alternativ ohne
   Code-Schrift schreiben oder in die Ausnahmeliste aufnehmen. Die Teilpfade `Fristende.Regel.zivilrecht` und
   `GlBG.Fristen` in Texten sollten ebenfalls auf ihren Aufbau geprüft werden.
7. Die Einordnung der Rückblickfenster (§ 271 „innerhalb von 24 Monaten vor“, § 202 „höchstens neun Monate vor“,
   § 192 „letzten drei Monate vor“) als `rueckwaerts` mit möglichem „vorangehenden Werktag“ ist eine Annahme.
   10 ObS 90/20p betraf eine Erklärungsfrist. Ebenso hängen Jahresabschluss (§ 193 Abs 2) und die Einreichung
   (§ 277) an der Verjährungslinie, was eine Analogie zu den privatrechtlichen Handlungsfristen ist. Beides in
   der Annahmenliste kenntlich machen.
8. `CORRECTIONS.md`: Die vier Zeilen stimmen mit dem Code überein. Hinweis: Die Zeile zu RS0017546 sollte die
   Einschränkung aus „soll“ 4 (Schluss, keine Entscheidung zu § 38) wiedergeben.

## Nachprüfen nach den Fixes

- Einzelmodule bauen: `lake build AustrianLawLean.UGB.Lagergeschaeft AustrianLawLean.KlGG.Kuendigung`
  (Kommentare ändern nur Texte, aber die Doku-Kommentar-Prüfung läuft im Gate).
- Gate und `verify/check_links.sh` laufen lassen, bevor gemergt wird (nicht Teil dieses Reviews).
