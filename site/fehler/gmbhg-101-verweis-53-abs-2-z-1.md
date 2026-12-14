---
titel: GmbHG § 101 verweist auf „§ 53 Abs. 2 Z 1“, § 53 Abs 2 hat seit 2006 keine Ziffern
bestimmung: § 101 GmbH-Gesetz (GmbHG), Verschmelzung mit Erhöhung des Stammkapitals, mit § 53 Abs 2 GmbHG
art: Verweis auf das falsche Ziel (Gliederung des Ziels später geändert, Verweis nicht nachgezogen)
issue: 1010
modul: AustrianLawLean/GmbHG/Gruendung.lean
kurz: § 101 schließt „§ 53 Abs. 2 Z 1“ aus; seit 1. 7. 2006 besteht § 53 Abs 2 aus einem Satz ohne Ziffern, der den Inhalt der früheren Z 1 trägt. Der Verweis steht seit 1. 7. 1996 im Text.
---

## Wortlaut vorher und nachher

Heute (`NOR12038617`, Fassung vom 14. 12. 2026):

> § 101: „Erhöht die übernehmende Gesellschaft zur Durchführung der Verschmelzung das Stammkapital, so entfällt die Übernahmserklärung; § 52 Abs. 2 bis 5 und § 53 Abs. 2 Z 1 sind nicht anwendbar.“

Das Ziel heute (`NOR40078412`, Fassung ab 1. Juli 2006):

> § 53 Abs. 2: „Der Anmeldung sind die Übernahmserklärungen in notarieller Ausfertigung oder in beglaubigter Abschrift beizuschließen.“

Das Ziel bis 30. Juni 2006 (`NOR12023052`, Fassung ab 1. Jänner 1991):

> § 53 Abs. 2 (alt): „Der Anmeldung sind beizuschließen: 1. die Übernahmserklärungen in notarieller Ausfertigung oder in beglaubigter Abschrift; 2. eine von den Anmeldenden unterschriebene Liste der Übernehmer der neuen Stammeinlagen, worin der Betrag der von jedem übernommenen Stammeinlage und der darauf geleisteten Einzahlung, ferner bei Übernahme einer neuen Stammeinlage durch einen bisherigen Gesellschafter überdies der gegenwärtige Gesamtbetrag der von demselben übernommenen Stammeinlage anzugeben ist.“

Der Verweis „§ 52 Abs. 2 bis 5“ trifft dagegen weiter vorhandene Absätze (`NOR40152071`: Abs 2 bis 5 über die Übernahme der Stammeinlagen, das Vorrecht der Gesellschafter und die Übernahmserklärung).

## Fassungsgeschichte

* **§ 101:** Das RIS führt nur eine Fassung, in Kraft seit 1. Juli 1996 (`NOR12038617`, RIS-Kopf: zuletzt geändert durch BGBl. Nr. 304/1996); eine ältere Fassung gibt es im RIS nicht. Der Wortlaut ist seit damals derselbe.
* **§ 53 Abs 2 bis 30. 6. 2006:** zwei Ziffern; Z 1 verlangt die Übernahmserklärungen, Z 2 die Liste der Übernehmer. Der Verweis in § 101 hatte also ein Ziel. Die älteste im RIS geführte Fassung des § 53 gilt ab 1. 1. 1991 (RIS-Kopf: zuletzt geändert durch BGBl. Nr. 10/1991).
* **§ 53 Abs 2 ab 1. 7. 2006** (`NOR40078412`, RIS-Kopf: zuletzt geändert durch BGBl. I Nr. 103/2006): ein Satz über die Übernahmserklärungen, die frühere Z 2 (Liste der Übernehmer) ist nicht mehr im Text. Die Inkrafttretensbestimmung (`NOR40275547`, § 127 Abs 6): „§§ 9, 10, 30f, 53, 56, 89, 122 und 125 in der Fassung des Bundesgesetzes, BGBl. I Nr. 103/2006, treten mit 1. Juli 2006 in Kraft.“ Eine Übergangsregel zu § 53 oder § 101 enthält § 127 nicht.
* **Ursprung des Fehlers:** belegt für den Zeitpunkt (1. 7. 2006, Neufassung des § 53 durch BGBl. I Nr. 103/2006 nach RIS-Kopf und § 127 Abs 6); warum § 101 damals nicht angepasst wurde, ist nicht belegt (Materialien nicht durchgesehen). § 101 trägt im RIS-Kopf keine Änderung durch BGBl. I Nr. 103/2006.

## Was ungereimt ist

§ 101 ordnet für die Verschmelzung mit Kapitalerhöhung an, dass die Übernahmserklärung entfällt und „§ 53 Abs. 2 Z 1“ nicht anwendbar ist. Seit 1. Juli 2006 hat § 53 Abs 2 keine Z 1; der Absatz besteht nur noch aus dem Satz, der früher die Z 1 war. Nach dem Zusammenhang (Satz „so entfällt die Übernahmserklärung“) ist mutmaßlich § 53 Abs 2 als Ganzes gemeint; das ist ein Schluss aus dem Text. Die frühere Z 2 (Liste der Übernehmer) ist vom Verweis nach dem Wortlaut nie erfasst gewesen und heute nicht mehr im Gesetz. Welche Folgen die Gliederungsänderung hat, sagt diese Seite nicht.

## Aussage der Materialien

Nicht durchgesehen. Rechtsprechung: keine zu § 101 gefunden (RIS-Abfrage nach der Norm „GmbHG § 101“: 0 Treffer bei Justiz, VwGH und VfGH). Zu § 53 gibt es 2 Treffer bei Justiz (ein Rechtssatz, RS0103887); geprüft, ob er die Verweisstelle betrifft, wurde nicht.

## Was das Modell tut

`GmbHG.Gruendung` modelliert die Gründung (§§ 3, 4, 6, 6a, 9a und 10 GmbHG: Gesellschaftsvertrag, Stammkapital, Einlagen); Kapitalerhöhung (§§ 52, 53) und Verschmelzung (§ 101) sind nicht modelliert. Als Modul steht deshalb das thematisch nächste im Kopf dieser Seite, das die Stelle nicht trägt. Das Modell ändert den Gesetzestext nicht. Issue #1010 (gefunden mit dem Verweis-Prüfwerkzeug, Stichprobe zu #911, `reviews/2026-12-13-verweise-stichprobe.md`, Abschnitt 3 Nr. 12).
