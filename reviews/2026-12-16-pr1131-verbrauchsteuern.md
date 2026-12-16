# Review PR #1131: Verbrauchsteuern (KfzStG, NoVAG, PakStG, BierStG)

Inoffiziell, keine Rechtsauskunft. Review durch Claude (Sonnet 5.5) am 16. 12. 2026, Autor des PR: caterpillr. Die Befunde sind im selben Commit behoben (Branch `pr1131`, `main` ist hineingemergt).

## Geprüft
- **RIS-Wortlaut und Stand (16. 12. 2026):**
  - KfzStG 1992 § 5 (`NOR40273400`; Fassung ab 1. 1. 2027 `NOR40273407`): Z 1 lit a (5 kW, 225 kg, Mindestwerte 4 kW und 10 kg, Höchstbetrag 40 Euro ab 2027), Z 3 lit a (Abzug 16 kW, höchstens 80 Euro), Z 3 lit b sublit bb und lit c (Abzug 24 kW, höchstens 80 Euro), Z 3 lit b sublit aa (kein Höchstbetrag), Hybrid-Reihe in Z 2 lit c sublit cc (gewichtet kombinierte CO2-Emissionen: 12, 24, 24, 36 g/km für 2025 bis 2028).
  - NoVAG § 6 (`NOR40279854`): Abs 1 und 2 (Formel, „auf- bzw. abzurunden“, Höchststeuersatz, Malus, Abzugsposten Satz 5, keine Gutschrift), Abs 7 (Werte 2024/2025, Altwerte letzter Satz). Der Abzugsposten steht in Abs 2 **Satz 5** (Satz 4 ist der Malus).
  - BierStG 2022 § 3 (`NOR40240562`): Staffel 60/70/80/90 vH bei weniger als 12 500, 25 000, 37 500 hl und höchstens 50 000 hl; Erstattung nach Abs 7.
  - PakStG §§ 2, 3, 17 (`NOR40280307`, `NOR40280308`, `NOR40280322`): „überschritten“ (Abs 4), 2 Euro je Paket oder je Bestellung, Inkrafttreten 1. 10. 2026 für Steuerschuld nach dem 30. 9. 2026.
  - BAO § 204 (`NOR40246305`): Beträge unter 0,5 Cent abrunden, ab 0,5 Cent aufrunden.
- **Handrechnungen** (mit `#eval` im Modell nachgeprüft):
  - Höchstbetrag Z 3 lit c: 134 kW 79,332 Euro (793 320), 135 kW rechnerisch 80,157 Euro, also der Höchstbetrag von 80 Euro; Elektro (Z 3 lit a) 126 kW darunter, 127 kW 80 Euro.
  - Elektro-Krad ab 2027: 60 kW/300 kg 27,50 Euro (bis 2026) gegen 25,00 Euro; 10 kW/400 kg 2,50 gegen 9,00 Euro; bei 84 kW (angesetzt 79) unter dem Höchstbetrag, ab 85 kW (angesetzt 80) 40 Euro, dort ab 2027 nie mehr als bis 2026.
  - Hybrid-Reihe: 90 kW und 60 g/km gewichtet zahlen bei Erstzulassung 2025/2026/2027/2028 56,16 / 48,24 / 48,96 / 41,04 Euro (Reihe 12, 24, 24, 36).
  - NoVA 2026 (Abzugsbetrag 91, Malusgrenze 155, Höchstsatz 80 %): Satz 0 bis 93 g/km, 1 % ab 94, 13 % bei 155, 79 % bei 488, 80 % ab 489 g/km.
  - BierStG-Sprung bei 12 500 hl, 12 Grad Plato: 179 999,856 gegen 210 000 Euro (rund 30 000 Euro für einen Liter mehr).
  - PakStG: genau 100 Millionen Euro sind nicht „überschritten“, ein Cent mehr genügt (strikt `<`).
- Zitatgate (`tools/zitate.py`) und `verify/check_sources.sh` auf den geänderten Modulen: OK (nach Befund K3-5).

## Klasse 1 (Verdrehte Ungleichungen, falsche Rundungsrichtung, falsche Zahlen)
Keine Funde.

## Klasse 2 (Aussagen, die der Wortlaut so nicht trägt: Lesarten und Voraussetzungen offenlegen)
1. **K2-1 NoVA-Rundung (behoben).** `steuerPkw` rundet den Betrag auf ganze Cent **ab** (Annahme von `NoVAG.Tarif`); nach § 204 BAO würde ab 0,5 Cent aufgerundet, dann fiele die Steuer von 1 Cent schon ab 35 000,50 Euro an (nicht erst ab 35 001,00 Euro). Als Lesart gekennzeichnet in `NoVAG/TarifAllaussagen.lean` (Befund und `steuerPkw_schwelle_beispiel`) und in `site/befunde.md`. Das Gegenbeispiel `steuerPkw_malus_ohne_steuer_gegenbeispiel` war nicht rundungsfrei (2 692,30 Euro, 349,99 Euro, 79,99 Euro); neu: Bemessungsgrundlage 2 500 Euro, 155 g/km Steuer 0, 156 g/km 55 Euro (Satz 13 % ist 325 Euro, genau).
2. **K2-2 BierStG „kennt keine Klippe“ (behoben).** Gemeint war nur: mehr Erzeugung kostet nie weniger. Die Gesamtsteuer **springt** an jeder Staffelgrenze (bei 12 500 hl um rund 30 000 Euro für einen Liter mehr). Überschrift in `site/befunde.md` und Befund in `BierStG/SteuerAllaussagen.lean` präzisiert.
3. **K2-3 NoVA-Altwerte (behoben).** Das Modell setzt das Jahr Y des Wortlauts mit dem Vertragsjahr gleich. Wörtlich genügt irgendein Jahr Y mit Vertrag vor dem 1. Dezember Y und Lieferung vor dem 1. April Y+1 (Beispiel: Vertrag im Dezember 2025, Lieferung im Jänner 2027 wäre erfasst, das Modell sagt nein). Lesart im Befund, im Docstring von `altwerte_gdw` und in `site/befunde.md` genannt; die Funktion bleibt unverändert.
4. **K2-4 Kfz-Höchstbetrag und Elektro-Krad (behoben).** Der Befund in `site/befunde.md` nannte „übrige Kraftfahrzeuge bis 3,5 t“ ohne Antriebs- und Zulassungsbedingung (die Frage `frage_lieferwagen_deckel` nannte sie, nur ohne Verweis auf die Ausnahmen): Ab 135 kW gilt der Höchstbetrag nur für Z 3 lit c (Verbrennungsmotor, Erstzulassung ab 1. 10. 2020); elektrisch schon ab 127 kW. „Angesetzt“ beim Elektro-Krad heißt um 5 kW bzw. 225 kg verringert (80 also ab 85 kW Leistung); in `site/befunde.md` und `Fragen/KfzsteuernAllaussagen.lean` ergänzt (dort auch die Bedingung der Lieferwagen-Frage).

## Klasse 3 (Kleinigkeiten, mitgenommen)
- **K3-1** `NoVAG/Tarif.lean`: Abzugsposten „Satz 4“ → „Satz 5“ (behoben).
- **K3-2** `PakStG/Steuer.lean`: Doppeltes `example` zur 100-Millionen-Schwelle gestrichen; die Prüfung der Konstante in Cent (`schwelleCent = 10000000000`) steht jetzt im ersten Beispiel (behoben).
- **K3-3** `PakStG/SteuerAllaussagen.lean`: `steuer_jeBestellung_le` war ein Duplikat von `PakStG.Steuer.bestellung_hoechstens_paket`; gestrichen, die Verwendungen (`steuer_echt_billiger`, Beispiel, Dateikopf) verweisen auf `bestellung_hoechstens_paket` (behoben). Der ältere Bericht `reviews/2026-12-15-pakstg-steuer-allaussagen.md` nennt den alten Namen und bleibt als Verlauf unverändert.
- **K3-4** `satzPkw_unter_malusgrenze` ist in Dateikopf und `site/befunde.md` als Eigenschaft des Modells mit den angewendeten Werten ab 2024 gekennzeichnet (behoben).
- **K3-5** `frage_elektrokraftrad_ab_2027` stützt sich jetzt auf `krad_elektro_vergleich_gdw` (beide Richtungen als zusätzliche Konjunkte, behoben).
- **K3-6** `PakStG/Steuer.lean` (Kopf): Das Zitat „Die Ansässigkeit … spielt keine Rolle“ stammt aus dem Unternehmensserviceportal, nicht aus dem RIS, und ließ das Zitatgate fehlschlagen; als Paraphrase ohne Anführungszeichen geschrieben, Aussage unverändert (behoben).

## Offen
Nichts aus diesem Review. Die Lesarten (Cent-Abrundung, Altwerte) sollten in der PR-Beschreibung stehen.

## Gebaut
`lake build` einzeln für `NoVAG.Tarif`, `NoVAG.TarifAllaussagen`, `PakStG.Steuer`, `PakStG.SteuerAllaussagen`, `BierStG.SteuerAllaussagen`, `Fragen.KfzsteuernAllaussagen`: grün. Kein Vollbau, kein Gate, keine Mutation.
