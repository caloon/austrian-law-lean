# Review: GKTG Notargebühren, Lean-Aussagen (ohne Beweise)

Geprüft (nur Aussagen, nicht Beweise): `AustrianLawLean/GKTG/Tarif.lean`, `AustrianLawLean/GKTG/Amtshandlungen.lean`, `AustrianLawLean/Fragen/Notargebuehren.lean`, `AustrianLawLean/Faelle/Verlassenschaftsgebuehr.lean`, dazu der Befund-Eintrag in `site/befunde.md` (Zeile 327). Nicht geprüft: RIS-Wortlaut (kein Netz, kein RIS-Abruf); Zahlen werden nur gegen Docstrings, Kopfzitate und die Modellformeln abgeglichen. Keine Lean-Läufe ausgeführt.

Nach Klassen gegliedert (`.agents/skills/semantische-pruefung/SKILL.md`).

## Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Kein Fund. Geprüft in der Richtung: `sockel` (Tarif.lean, Z. 258–259, „bis einschließlich“), `fest14` (Z. 362–365), `Rahmen.von` als ausschließlich (Z. 186, 207), `angefangen` als Aufrundung (Z. 196), `hoechstStufen` (Z. 201–202, „weniger als 50 vH“ → nicht gezählt, gleich 50 vH → gezählt), `vH` (Z. 158, Aufrundung auf 10 Cent korrekt), `standAm` (Z. 174–178), `entfaellt` (Z. 324–325), `gebuehr13Lw`-Abzugsgrenzen (Z. 312–317), `ungewoehnlicheZeit` (Amtshandlungen.lean Z. 372–373; 18:00 einschließlich, 8:00 ausschließlich), `einzelgebuehr` (Z. 444–453, alle Hundertsätze gegen § 14–22 GKTG geprüft), `gesamt` als Minimum (Z. 547–548), `ersatz` (Z. 284, Richtung Anteil/Gesamt). Die Grenzbeispiele in den Docstrings (z. B. 1 060 / 1 060,01 Euro, 3 627 590 Euro, 1 090 090 / 1 090 090,01 Euro, 5 090 / 5 090,01 Euro) stimmen mit den `decide`-Aussagen überein.

## Klasse 2: Direkte Widersprüche zwischen Rechtstext, Default oder Rechnung und Prosa

1. **Spielräume enthalten den Tarif, der Gesetzestext schließt ihn aus** (Amtshandlungen.lean). `Spielraum` ist laut Docstring (Z. 303) beidseitig einschließlich. `erhoehung5` (Z. 323–328) liefert für § 5 Abs 1 `⟨tarif, 2·tarif⟩`, der Gesetzestext sagt aber „in einem höheren als dem tarifmäßigen Ausmaß“ (Z. 29–31, Kopf). `ermaessigung6` (Z. 336–340) liefert für § 6 `⟨vH 50 tarif, tarif⟩`, der Text sagt „in einem niedrigeren als dem sonst zu bestimmenden Ausmaß“ (Z. 35–38). Die Prüfsätze `spielraum_grenzen` (Z. 525–535, `s.von = t`, `s.bis = t`) und `erhoehung_ermaessigung_beispiele` (Z. 391–395) fixieren den eingeschlossenen Tarif. Der Docstring von `erhoehung5` (Z. 321) räumt die Frage ein („nennt den Tarif als Untergrenze nur als Grenze“), aber die Operatoren der Rechtsfolge (SKILL 2.2: „höher“ → `<`) sind nicht umgesetzt. Die Rechtsfolge wird damit um einen Cent breiter als das Gesetz, und die Prosa „höheren“ / „niedrigeren“ ist nicht gedeckt.

2. **Der § 21-Zuschlag wird ohne Zeitprüfung gerechnet** (Amtshandlungen.lean `zuschlag21`, Z. 574–578; Faelle/Verlassenschaftsgebuehr.lean `rechnung`, Z. 66–69, `gebuehr_fall`, Z. 80–85). `zuschlag21` hat keinen Eingabeparameter für Zeit oder Verlangen; sein Docstring verweist für die Voraussetzung auf `erhoehungUmHaelfte`, das aber mit `zuschlag21` nicht verbunden ist. `rechnung` addiert den Zuschlag immer (`zuschlag21 .vo2023 false … .todesfallaufnahme`, also bei jeder Todesfallaufnahme), der Docstring sagt „für die Todesfallaufnahme am Samstag“. Die Prosa in `Faelle/Verlassenschaftsgebuehr.lean` (Z. 25–26, „Die Samstagsregel greift“) wird im Theorem nur über einen getrennten Konjunktionspunkt `erhoehungUmHaelfte 600 true true .offen = .ja` belegt, der nicht in `rechnung` eingeht. Der Fehler ist ein stiller Tatsachen-Default (AGENTS.md Abschnitt 3, Kernlogik-Regeln): Ein Samstag ohne Verlangen oder ein Werktag würde dieselbe Zahl (362960) liefern. Ebenso `kuerzung_zuschlag_beispiel` (Z. 580–585): „eine Todesfallaufnahme am Samstag … bringt 487,60 Euro“, das Theorem prüft aber nur den unbedingten Wert. Vorschlag: Zeit/Verlangen als Eingabe von `zuschlag21` bzw. `rechnung` führen und mit `erhoehungUmHaelfte` verknüpfen.

3. **§ 19 wird für § 18-Akte ausgeschlossen, ohne Kennzeichnung als Lesart** (Amtshandlungen.lean `gesamt`, Z. 544–548; `paragraph19_beispiel`, Z. 559–568, Docstring Z. 561–562 „Mit einem Akt des § 18 ist § 19 nicht anwendbar“). § 19 Satz 1 (Kopf Z. 60–62) sagt „mehrere Amtshandlungen … gemäß § 13 Abs. 1“, nicht „der §§ 14 bis 17“. Die Einschränkung auf §§ 14 bis 17 ist eine Lesart des Modells, die weder im Kopf noch im Befund (Z. 128–131) als solche steht. Zudem bedeutet `none` im Modell „weiß das Modell nicht“ (AGENTS.md), der Docstring macht daraus „nicht anwendbar“. Vorschlag: Lesart ausdrücklich benennen oder `none` als „nicht geregelt“ führen, und die Behauptung im Docstring entsprechend abschwächen.

## Klasse 3: Überzogene Behauptungen, Restatement als Befund, unmarkierte Lesarten

1. **Restatement als Befund: `schulden_mindern_nicht`** (Amtshandlungen.lean Z. 220–223, `rfl`). `bemessungsgrundlage` (Z. 210–211) liest `schulden` gar nicht, der Satz ist daher eine Tautologie. Der Docstring sagt das („Ausgewiesen: Die Definition verwendet die Schulden … nicht“), aber der Befund-Eintrag in Kopf Z. 123 und `site/befunde.md` Z. 327 („Schulden des Nachlasses senken sie nicht“, „Befunde“) stellt es als bewiesene Erkenntnis dar. Die Aussage folgt aus der Modellwahl (§ 3 Abs 1 Satz 2 im Wortlaut), nicht aus einer Rechnung. Vorschlag: als Gesetzessatz kennzeichnen oder den Befund-Eintrag streichen.

2. **Restatement: `gesamt_hoechstens_13`** (Amtshandlungen.lean Z. 552–556, folgt direkt aus dem `min` in `gesamt`). Der Befund „Mehrere Akte der §§ 14 bis 17 zusammen begrenzt § 19“ (Kopf Z. 130–131) stützt sich allein darauf. Die Zahlen von `paragraph19_beispiel` sind die einzige echte Prüfung. Vorschlag: im Befund als Abbildung der Modellregel ausweisen.

3. **Wertung als Rechtsfolge entschieden, Restatement** (Amtshandlungen.lean `zahlungspflichtig`, Z. 267–270, `pflichtteilsberechtigter_erbe_zahlt`, Z. 277–278). `.erbe => .ja` entscheidet die Rechtsfrage „ist Partei im Sinne des § 4“ aus der Tatsache „Erbantrittserklärung“. Der Docstring nennt das Lesart (Z. 265), aber der Prosa-Befund im Fall (`Faelle/Verlassenschaftsgebuehr.lean` Z. 31–32 und Theorem `ersatz_fall` Z. 96–97) übernimmt das ohne Lesart („alle drei Kinder sind als Erben zahlungspflichtig“). Das Theorem `pflichtteilsberechtigter_erbe_zahlt` ist nur eine Definitionsprüfung, obwohl es als „RS0110031, ausgewiesen“ auftritt. Vorschlag: Lesart in den Fall-Text übernehmen; den Rechtssatz-Satz als Definitionsprüfung benennen.

4. **Unmarkierte Lesart im § 12a-Befund** (Tarif.lean Kopf Z. 102–106; `regel12a_beispiel` Z. 507–512; `mit12a_nie_hoeher` Z. 541–543). Der Modellkopf markiert „Steigerungsbetrag = Schritt der Bemessungsgrundlage“ als **Lesart** (Z. 84–88). Die Befunde „§ 12a verhindert die Mini-Stufen …“ und „§ 12a erhöht die Gebühr nie“ nennen die Annahme nicht. AGENTS.md verlangt, dass ein Befund unter zusätzlichen Annahmen diese ausdrücklich nennt. Vorschlag: im Befund „unter der Lesart von Abschnitt Modell“ ergänzen.

5. **Interpretation als Tatsache: Euro-Umstellung und Z 8** (Tarif.lean Kopf Z. 107–112; Docstring `sprung_5090`, Z. 547–552). Die Materialien (Kopf Z. 70–73) nennen ein Redaktionsversehen der Euro-Umstellung in § 13 Abs 1 Z 8, das durch die heutige Fassung „richtiggestellt“ wurde. Der Befund schließt daraus „ein Versehen der Euro-Umstellung ist der Sprung danach nicht“. Das ist eine Deutung, die dem Wortlaut der Materialien teilweise widerspricht (die richtiggestellte Fassung ist die mit dem Sprung). Vorschlag: als Spannung (AGENTS.md Punkt 8, Materialien ↔ Wortlaut) in den Kopf von Tarif.lean aufnehmen, nicht als Befund.

6. **VfGH-Aussage überdehnt** (Amtshandlungen.lean `vfgh_einheitswert_beispiel`, Z. 244–249, Docstring „Der VfGH hielt den Unterschied für gleichheitskonform“). Der zitierte Rechtssatz (Kopf Z. 87–91) sagt, dass das Anknüpfen an § 167 Abs 2 AußStrG nicht gleichheitswidrig ist. Das Theorem prüft nur `liegenschaftswert` (dreifacher Einheitswert oder Schätzwert) und die Gebühr, also eine Definitionsanwendung. Vorschlag: „Anknüpfen an § 167 Abs 2 AußStrG“ statt „Unterschied“.

7. **Analogie ohne Kennzeichnung im Fall** (`Faelle/Verlassenschaftsgebuehr.lean` Z. 31–34, „Den Anspruch muss Kind B nach dem OGH mit Klage geltend machen“). Der OGH-Satz (RS0135467) erstreckt § 24 Abs 2 GGG per Analogie auf die Gerichtskommissionsgebühr (Amtshandlungen.lean Kopf Z. 96–103, dort als **Analogie** markiert). Im Fall fehlt dieser Hinweis, obwohl die Analogie der Kern der Aussage ist. Die Lesart „Verhältnis der Werte“ ist im Fall ebenfalls nicht genannt.

## Klasse 4: Kleinere Unschärfen

1. **„doppelt so hoher Betrag“ gilt nur im Gesetzestext** (Tarif.lean Kopf Z. 113–116). In der Fassung 2023 sind es 31 890 gegen 15 970 Cent (nicht exakt doppelt). Die exakte Verdopplung zeigt nur `landwirtschaft_nicht_monoton` für `euro2002` (Z. 601). Vorschlag: „im Gesetzestext genau doppelt“.

2. **„richtig gerechnet“ prüft nur die interne Formel** (Tarif.lean Kopf Z. 117–121; `vo2010_nachgerechnet` Z. 662, `vo2023_nachgerechnet` Z. 665, `zweimal_gerundet` Z. 670–673). Die Theoreme vergleichen die Tabellen mit der Zuschlagsformel auf die Gesetzesbeträge. Die 2023er Beträge stammen laut Kopf (Z. 11–13, 137) aus den Anmerkungen, nicht aus der Anlage. Der Befund sollte „mit der Zuschlagsformel nachgerechnet“ lauten.

3. **„Entlastung bringt nur § 6“ widerspricht dem Absatz** (Amtshandlungen.lean Kopf Z. 126–127). Im selben Absatz steht der Unternehmensabzug nach § 3 Abs 1 Satz 3 (Z. 126), der Entlastung bringt.

4. **Viertel-Untergrenze gilt nur bis auf einen Cent** (Amtshandlungen.lean `unternehmenswert`, Z. 185, `unternehmen_viertel`, Z. 225–228; Befund Kopf Z. 126). Der Code rechnet `wert / 4` (abgerundet), der Befund sagt „nie unter ein Viertel“. Der Docstring von `unternehmenswert` (Z. 181–182) benennt das als Lesart, der Befund nicht. Vorschlag: „bis auf höchstens einen Cent“.

5. **Befund ohne Bedingung, Beispiel unter Bedingung** (Fragen/Notargebuehren.lean `frage_ueberschuldet`, Z. 28–36). Die Antwort „bis auf 697,20 Euro“ gilt nur für `.ja .ja` (Schwerbelastung und Härte). Der Satz steht im Text, aber die Fragenantwort nennt die Wertungen nur halb. Vorschlag: „wenn beides feststeht“.

6. **Frage-Wortlaut** (Fragen/Notargebuehren.lean `frage_hoechstgebuehr`, Z. 66–67). „Kann die Gebühr … je über 30 300 Euro steigen“ ist missverständlich; die Antwort 30 275,20 Euro bezieht sich auf die Gebühr, nicht auf 30 300. Vorschlag: „über 30 275,20 Euro“ oder „überhaupt über die Höchstgebühr“.

7. **Zahlen im Ersatzbeispiel sind nicht aus dem Sachverhalt** (Faelle/Verlassenschaftsgebuehr.lean `ersatz_fall`, Z. 94–97). Die Lean-Werte 10 000 000 / 30 000 000 Cent ergeben das Verhältnis 1/3, das richtig ist. Die Sachverhaltswerte (Vermögen 210 000 Euro brutto bzw. 165 000 Euro Bemessung) sind aber nicht die Eingaben. Das Ergebnis hängt nur am Verhältnis, das sollte im Docstring stehen.

8. **Befund-Eintrag** (`site/befunde.md` Z. 327). „Schulden des Nachlasses senken sie nicht“ steht ohne Hinweis, dass dies aus der Modelldefinition folgt (siehe Klasse 3, Punkt 1).

## Weitere Prüfungen (ohne Befund)

* Hypothesen nicht leer: Die bedingten Sätze (`erhoehung5_monoton_exakt` mit `0 < t`, `ermaessigung6_monoton_exakt` mit `20 ≤ t`, `teilakt_nie_teurer_als_verfahren` mit `nach13 a = true`, `gesamt_hoechstens_13` mit `gesamt … = some g`, `ersatz_hoechstens_gebuehr` mit `a ≤ n`, `fest14_mono` mit `steigend`) sind erfüllbar. Beispiele existieren (z. B. Tarif 40 Cent, Todesfallaufnahme 2023).
* Keine versteckten Bool-Defaults in den Strukturen (`Betraege13`, `Betraege13Lw`, `Betraege14`, `Verlassenschaft`, `Unternehmen`, `Spielraum`). Bool-Parameter (`antrag`, `hof`, `verlangen`, `imZugeDerTodesfallaufnahme`, `samstagSonntagFeiertag`) sind Pflicht-Eingaben ohne Vorgabe. Kein Wertung→Bool-Projektionsfall; `entfaellt`, `nach13`, `nach14bis17`, `ungewoehnlicheZeit` sind Tatsachenfunktionen.
* Monotonie-Befunde (`gebuehr13_monoton`, `gebuehr14_monoton`, `mit12a_nie_hoeher`) prüfen tatsächlich die beschriebene Richtung (ohne `≥`-Verdrehung).
* Die Zahlen aller Grenzbeispiele in den Docstrings (Tarif.lean, Amtshandlungen.lean, Fragen, Fall) stimmen mit den jeweiligen `decide`-Aussagen überein; die Konsistenz mit dem Gesetzestext (RIS) ist nicht geprüft.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2.1 Spielräume | Randpunkte als Lesart im Docstring von `Spielraum`, `erhoehung5`, `ermaessigung6` genannt. |
| Klasse 2.2 Zuschlag § 21 | `zuschlag21` als Betrag „wenn der Zuschlag greift“ beschrieben; der Fall führt die Zeit über `erhoehungUmHaelfte` ein (`rechnung` mit Zeit, Verlangen, Wertung). |
| Klasse 2.3 § 19 | Beschränkung auf §§ 14 bis 17 als Lesart gekennzeichnet, `none` als „Modell sagt es nicht“. |
| Klasse 3.1 bis 3.7 | Befunde nennen ihre Annahmen (Definition statt Rechenergebnis, Lesart bei § 12a, Materialien statt Deutung, Analogie und Lesart im Fall). |
| Klasse 4.1 bis 4.8 | Prosa angeglichen (nur im Gesetzestext genau doppelt; „mit der Zuschlagsformel nachgerechnet“; Unternehmensabzug; Fragen genauer). |

Nachtrag der Schlussprüfung zu 4.1: Auch im Gesetzestext ist der Abzug der Z 9 nicht genau das Doppelte des Abzugs der Z 8
(204,40 Euro gegen 2 × 102,30 = 204,60 Euro). Der Kopf von `Tarif.lean` sagt jetzt „fast doppelt so hoch“ und nennt die Beträge.
