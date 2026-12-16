# Review PR #1111 (Landesjagdgesetze: Jagdkarte, Gastkarte und Verweigerung in Tirol, Steiermark, Vorarlberg und Burgenland, 16. 12. 2026)

Beitrag: vier Module `AustrianLawLean/TirJagdG/Jagdkarte.lean`, `StmkJagdG/Jagdkarte.lean`, `VbgJagdG/Jagdkarte.lean`, `BgldJagdG/Jagdkarte.lean`
(Jagdkarte, Gastkarte und Verweigerung: §§ 27 bis 29 TJG 2004, §§ 37 bis 42 Stmk JagdG 1986, §§ 24 bis 26 Vbg JagdG 1988, §§ 61 bis 65
Bgld JagdG 2017), `Fragen/JagdLaender.lean`, Stand-Einträge, `site/befunde.md`, `site/module.md`, `site/build.py` (Fragen-Gruppe).
Review und Umsetzung auf dem Zweig `pr-1111-int` (auf `main`).

## Befunde des Reviews (16, alle umgesetzt)

**Klasse 1 (falsches Recht)**
1. **Vorarlberg und Burgenland: Höchstdauer als feste Dauer gelesen.** § 26 Abs 3 Vbg („für höchstens zehn Jahre“, „höchstens fünf Jahre“, die Behörde
   setzt den Zeitpunkt im Bescheid fest) und § 64 Z 8, 9, 10 Bgld („längstens drei Jahre“, Abs 2: mindestens ein Jahr) sind Obergrenzen. Das Modell
   hatte „läuft noch“ als Tatsache. Jetzt: gemeinsames Modul `Grundlagen/Hoechstdauer.lean` (`Spanne`, `Lauf`, `Spanne.wirkt`): Die vergangene Zeit und die
   festgesetzte Dauer sind Eingaben; ab der Obergrenze keine Verweigerung mehr (`nach_obergrenze_nein`), zwischen Untergrenze und Obergrenze ohne festgesetzte
   Dauer `offen` (`ohne_festsetzung_offen`), mit festgesetzter Dauer entscheidet sie (auf die Spanne begrenzt). Gleiches Muster in Tirol (lit b, d, e, f) und in der Steiermark
   (lit h, „bis zu 2 Jahren“, bei neuerlicher Übertretung „2 bis zu 5 Jahren“).
2. **Burgenland Z 10, erster Fall, ohne zeitliche Grenze.** Die Dauerklausel steht am Ende der ganzen Ziffer nach dem zweiten Fall; nach dem Satzbau
   ist unklar, ob sie auch den ersten Fall betrifft. Zwei Lesarten (`z10ErsterFallMitDauer`, `z10ErsterFallUnbefristet`), verbunden mit
   `Lesarten.zusammen`: Nach drei Jahren ist die Antwort `offen`, nie „für immer“ (`z10_erst_lesarten_offen`). „Verabscheuungswürdig“ ist Wertung, die Bestrafung
   Tatsache.

**Klasse 2**
3. Burgenland Gastkarte-Dauer (§ 62 Abs 3) modelliert: `Gastgeltung`, `gastkarteGiltNoch`, `gast_24_stunden`, `gast_ein_monat`.
4. Burgenland: Z 9 Satz 2 (Bestrafungen nach dem Jagdgesetz eines anderen Bundeslandes) und „Tag, an dem die Tilgungsfrist beginnt“ (Z 8) stehen in Annahmen
   und „Nicht modelliert“; die Eingabefelder sagen es.

**Klasse 3**
5. Steiermark lit b: Lesart „und“ oder „oder“ ist eine `Wertung` (`altersgrundAlternativ`, `altersgrundKumulativ`, `zusammen`); hat eine 17-Jährige nur eine der beiden
   Ausnahmen, ist das Ergebnis `offen` (`lit_b_lesarten_offen`). Frage und `site/befunde.md` angepasst.
6. Steiermark lit h: siehe Befund 1; Feld umbenannt (Befund 13).
7. Tat- und Rechtsfrage getrennt: Steiermark `sachwalterBestellt` (Tatsache) und `sachwalterBedeutsam` (Wertung, `lit_c_sachwalter`); Burgenland Z 10 (Bestrafung als
   `Option Lauf`, „verabscheuungswürdig“ als Wertung).
8. Konstantensätze ersetzt durch Sätze über Funktionen: Burgenland `dauer_grenzen` (jetzt `z8_hoechstens_drei_jahre`, `z8_mindestens_ein_jahr`, `z9_im_ersten_jahr_nein`, `z9_nach_drei_jahren_ja`);
   Tirol `dauern_ordnung`, `gast_dauer := rfl` (jetzt `lit_b_hoechstens_drei_jahre`, `lit_d_hoechstens_sechs_jahre`, `gastkarteGiltNoch` mit `gast_dauer`); Vorarlberg
   `jagdjahre_grenzen`, `gast_konstanten` (jetzt `jagdkarte_dauer_zulaessig`, `gast_dauer_zulaessig` über `jagdkarteDauerZulaessig`, `gastDauerZulaessig`); Steiermark `geltung_tage`,
   `gastGilt` (nicht mehr trivial wahr: `gastGilt` prüft die vergangenen Tage gegen `Geltung.tage`, `gast_geltung_drei_tage`, `gast_geltung_vier_wochen`). Außerdem lit f und g (Steiermark): feste Fristen aus der Zeit seit
   Fristbeginn gerechnet (`Verurteilung`, `verbrechenFristMonate`, `vergehenFristMonate`), statt „läuft noch“ als Tatsache.
9. Überlebende Mutanten: neue Sätze für Bgld Z 5/Z 7 (`z5_z7_wertungen`) und Z 10 erster Fall, Steiermark lit g/h/j/k (`lit_g_nein`, `lit_h_*`, `lit_j_k_nein`),
   Tirol lit e/f (`lit_e_nein`, `lit_f_nein`, `untergrenze_ein_jahr`) und `einzuziehen` (`einziehen_bei_grund`), Vorarlberg lit e (`lit_e_vorsatz_nein`, `lit_e_fahrlaessig_nein`, `lit_e_eine_genuegt`).
10. `Fragen/JagdLaender.lean`: `frage_stmk_verbrechen_frist` rechnet jetzt die Frist aus den Monaten seit Verbüßung (vorher gab die Frage das Ergebnis als Eingabe vor); `frage_bgld_gast_kaernten`
    beginnt nicht mehr mit „Ja“ („Dem Grunde nach möglich“, Ermessen genannt); neue Frage `frage_bgld_bestraft_z9` zur Obergrenze.
11. Fünf Fehlzitate bei Rechtssätzen: Rechtsprechung in »…« mit ECLI davor (AGENTS.md); die Rechtssätze (VwGH Ro 2026/03/0016 J01 und J02, Ra 2021/03/0320, Ro 2014/03/0072, 99/03/0046) sind aus dem RIS im Zwischenspeicher
    und wörtlich zitiert (`tools/hinweise.py`: 6 Rechtssatz-Zitate geprüft, 0 nicht prüfbar). Der Tiroler Rechtssatz spricht von „Übertretungen des Tir JagdG 2004“, lit b von jagdrechtlichen Vorschriften: im Kopf vermerkt.
12. `lebensjahre : Nat`: unverändert (Hinweis, kein Fehler; Bestand folgt demselben Muster).

**Klasse 4**
13. Steiermark: `tierschutzBestraft` heißt jetzt `tierquaelereiOderWiederholtBestraft`.
14. `site/befunde.md` (Eintrag „Jagdkarte in vier weiteren Bundesländern“): Funktionsnamen stimmen (Vorarlberg `verlaesslichkeitMangelt`), der Vorrang eines feststehenden Grundes gilt in Tirol für lit b, d, e, f nicht bei offener Geringfügigkeit,
    Obergrenzen, Lesart Steiermark lit b, Burgenland Z 10; Sätze beim Namen genannt.
15. `stand/Bgld-JagdG-2017-20001124.json`: Kurzbezeichnung „Bgld. JagdG 2017“ wie auf `main`; `python3 tools/stand_daten.py pruefen` grün.
16. Vorarlberg: `jagdkarteEntziehen` modelliert (§ 24 Abs 6, `entziehen_wie_versagen`), damit VwGH 99/03/0046 an einer Funktion hängt; „Jagen nur in Begleitung“ ist in Frage und Kopf als nicht modelliert gekennzeichnet.

## Neu bei der Prüfung am Gesetzestext (Tirol und Vorarlberg aus dem RIS, 16. 12. 2026)

* Wortlaut von § 27, § 27a, § 28, § 29 TJG 2004 und § 24, § 25, § 26 Vbg JagdG 1988 geholt und gegen die Modulköpfe gelesen: Zitate stimmen. Dokumentnummern stimmen.
* Tirol § 29 Abs 2 Satz 2: Bei der Einziehung rechnet die Dauer ab Rechtskraft der Entscheidung über die Ungültigerklärung; im Kopf ausdrücklich als Bedeutung von `vergangen` bei `einzuziehen` vermerkt.
* Vorarlberg § 26 Abs 2 (Übertretungen anderer Länder und des Auslands zählen für lit e) und Abs 4 bis 6 stehen jetzt in „Nicht modelliert“. Steiermark § 41 Abs 2 Satz 2 ebenso.
* Hashes der 16 Normen mit `tools/ris.py stand --hash-pruefen` je Gesetz nachgerechnet: 0 geändert.

## Entscheidungen, die zu lesen sind

* **Untergrenze wirkt zwingend:** Wo das Gesetz „mindestens“ sagt (Tirol lit b, d, e, f; Burgenland Abs 2), verweigert die Karte im ersten Jahr auch ohne festgesetzte Dauer (`ja`); die Auflage „ohne festgesetzte Dauer `offen`“ gilt zwischen Untergrenze und Obergrenze.
  Burgenland: die Untergrenze (Abs 2) gilt nach der Lesart des Moduls für Z 8 bis 10, nicht für Z 11 und die Altersgründe.
* Eine festgesetzte Dauer außerhalb der Spanne zählt als Untergrenze oder Obergrenze (die Behörde darf sie nicht verlassen).
* Einheit der Eingaben: vollendete Monate (kein Datum).

## Mutationsprüfung

`python3 tools/mutiere.py <Modul> --mut /tmp/claude-1000/mut/pr1111 -j 2`: Burgenland 52 Mutanten (1 überlebt), Steiermark 77 (0), Tirol 62 (2), Vorarlberg 55 (0).
Überlebende, gleichwertig:
* Burgenland `z10ErsterFall`: Vertauschen der Argumente von `zusammen` (die Verbindung ist kommutativ, `Lesarten.zusammen_comm`).
* Tirol `grundBDEF`: `spanneLitD` statt `spanneLitE` und `spanneLitB` statt `spanneLitF` (die Spannen sind je gleich, 1 bis 6 und 1 bis 3 Jahre).
Tirol `grundC` hat weiterhin keinen gültigen Mutanten (Bool-Feld ohne Verknüpfung).

## Gate

* Selbst gelaufen (nur die berührten Dateien): `lake build` der sechs Module mit `--wfail`, `tools/hinweise.py`, `tools/zitate.py`, `verify/zitate_gate.py`, `tools/module_erzeugen.py --pruefen`,
  `verify/test_ris.py`, `tools/stand_daten.py pruefen`, `verify/kernlogik.py`: grün.
* **Gate: volles Gate grün** (alle 19 Spalten 0) auf f2fc51c9 (Zweitlesungs-Commit 54e5e7c6 mit main vom 16. 12.).

## Nicht geprüft

* Das volle Gate (`verify/check_sources.sh`, `check_links.sh` mit dem Auflösen der neuen Namen im Text, `check_snapshots.sh`, `check_negative.sh` und weitere).
* Rechtsprechung zur Reichweite der Dauerklausel in Burgenland Z 10 (keine gefunden; die beiden Rechtssätze zu § 64 betreffen Z 2) und zu Fristbeginn und Bemessung in Tirol und Vorarlberg.
* Die Bemessung der Dauer innerhalb der Spanne und die Fristbeginne (Tilgungsfrist, Rechtskraft) im Einzelnen: Eingaben des Aufrufers.
* Ob die Eingabe „vollendete Monate“ in jedem Fall mit dem Fristende des Gesetzes zusammenfällt (Tagesgenauigkeit).

## Zweitlesung (Stand f3dcb816: 1× Klasse 1, 4× Klasse 3, 3× Klasse 4, alle umgesetzt)

1. **Klasse 1, Vorarlberg `jagdkarteEntziehen`:** Der Jagdförderungsbeitrag (Abs 5) gehört nicht zu den Voraussetzungen des Abs 2; Abs 6 entzieht nur bei fehlenden
   Voraussetzungen nach Abs 2 oder 3. Die Entziehung rechnet jetzt aus Eignung, Haftpflicht und Verlässlichkeit ohne Beitrag; Satz `ohne_beitrag_kein_entziehen`.
   Die Gästejagdkarte hat `gaestejagdkarteEntziehen` (Verlässlichkeit, Haftpflicht; Satz `gast_entziehen`); dass Jagderlaubnis und Kartenzahl die Entziehung tragen, ist „Nicht modelliert“.
2. **Tirol `einzuziehen`:** ohne Spanne und ohne Geringfügigkeit, nur das Vorliegen der Tatbestände (Abs 1) und die Mängel nach § 28. `Lauf.vergangen` hat in den Feldern nur
   die Bedeutung „seit Rechtskraft der zugrunde liegenden Entscheidung“; für die Dauer ab Einziehung (Abs 2 Satz 2) gibt es `ausstellbarNachEinziehung` mit eigenem Parameter
   (`mitEinziehungslauf`). Sätze `einziehen_trotz_obergrenze` (nach der Obergrenze und bei bejahter Geringfügigkeit ist trotzdem einzuziehen), `nach_einziehung_zaehlt_einziehung`, `einziehen_je_tatbestand`.
3. **Hoechstdauer:** Zählung in vollendeten Monaten als Annahme ausgewiesen (Jahrestag, Tag des Fristbeginns, Klemmung am Monatsende, Verweis auf `Datum.plusMonate`);
   ein `Datum`-gestützter Baustein ist nicht gebaut.
4. **`Spanne.jahre`:** `jahre_untergrenze`, `jahre_obergrenze` (`rfl`) und `grenzfaelle_ein_bis_drei_jahre` (11/12, 35/36 Monate); Mutation Hoechstdauer: 16 gültig, 16 getötet.
5. **Steiermark `entziehen`:** zwei Lesarten (Abs 1 allein: `verweigertAbs1`; mit Ermessen: `verweigert`), verbunden mit `zusammen`; bei bejahtem Ermessen ohne Grund nach Abs 1 `offen`
   (`entziehen_ermessen_offen`); ohne Ermessen gleich der Verweigerung (`entziehen_wie_verweigern`).
6. **Bgld Z 10 Kopf und Satz:** „solange die festgesetzte Dauer, spätestens die drei Jahre, nicht vorbei sind“; Beispiel 30 von 24 Monaten in `z10_erst_lesarten_offen`.
7. **Annahme zum Bescheid außerhalb der Spanne** (rechtswidrig kürzer oder länger, rechtskräftig) steht im Kopf von `Hoechstdauer`.
8. **Bgld `gastkarteGiltNoch`:** Einheit je Konstruktor von `Gastgeltung` dokumentiert (Stunden bzw. Monate).

Mutation nach der Zweitlesung: Hoechstdauer 0, Vorarlberg 0, Steiermark 0 (nach Zusatzsatz `lit_d_e_je_fuer_sich`; verbleibend nur die kommutative Vertauschung in `entziehen`, gleichwertig), Tirol 2 gleichwertige
(`spanneLitD`/`spanneLitE`, `spanneLitB`/`spanneLitF` mit gleichen Spannen).
