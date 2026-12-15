// Schnittstelle zwischen Python und Astro: die Dateien, die `site/build.py --daten .daten` schreibt.
// Weicht eine Datei vom Schema ab, bricht der Bau ab (konzepte/astro-umstieg.md, Abschnitt 3b).
import { defineCollection } from 'astro:content';
import { file, glob } from 'astro/loaders';
import { z } from 'astro/zod';

// Register aller Seiten in der Reihenfolge des Baus. Seiten der Art „text“ bringen ihr HTML-Fragment mit (Markdown, Lean-Code und
// Links auf die API löst Python auf); die übrigen baut eine eigene Route aus eigenen Daten (U3).
const seiten = defineCollection({
  loader: file('.daten/seiten.json'),
  schema: z.object({
    nr: z.number().int().nonnegative(),  // Reihenfolge des Baus (Suche zeigt Treffer in dieser Reihenfolge)
    pfad: z.string().regex(/^[a-z0-9][a-z0-9/_-]*\.html$/),
    titel: z.string().min(1),
    aktuell: z.string(),   // die Hauptseite im Menü
    bereich: z.string(),   // ihr Name im Menü (für die Suche)
    art: z.enum(['text', 'gesetz-1', 'gesetz-2', 'gesetze-alle', 'steuern', 'grundrechte']),
    body: z.string().optional(),
    // Text mit Einschüben: HTML-Teile, dazwischen Tabellen, Karten und Blöcke aus Daten (`einschub_teile` in site/build.py)
    teile: z.array(z.union([
      z.object({ html: z.string() }),
      z.object({ tabelle: z.object({
        klasse: z.string(), labels: z.boolean(), sortierbar: z.boolean().optional(),
        spalten: z.array(z.object({ titel: z.string(), filter: z.string().nullable(), html: z.string().optional() })),
        zeilen: z.array(z.object({ id: z.string().optional(), wahl: z.string().optional(), zellen: z.array(z.string()) })),
      }) }),
      z.object({ karten: z.object({ klasse: z.string().optional(),
                                    eintraege: z.array(z.object({ href: z.string(), titel: z.string(), kurz: z.string() })) }) }),
      // gesetze.html: hervorgehobene Gesetze (Pfade ab der Wurzel) und die ersten `top` Zeilen der Liste aller Gesetze
      z.object({ gesetzeKarten: z.object({ eintraege: z.array(z.object({
        href: z.string(), kurz: z.string(), titel: z.string(), x: z.number().int().nonnegative(), n: z.number().int().nonnegative(),
      })) }) }),
      z.object({ gesetzeUebersicht: z.object({ top: z.number().int().positive() }) }),
      // karte.html: die Umfangskarte, ihre Daten als eigene Datei der Seite (nachgeladen)
      z.object({ umfangKarte: z.object({ daten: z.string(), rangliste: z.string() }) }),
      // steuern.html: Zählung der Liste
      z.object({ steuernKennzahl: z.object({ alle: z.number().int(), abgeschafft: z.number().int(), land: z.number().int(),
                                             bund: z.number().int(), modelliert: z.number().int() }) }),
    ])).optional(),
  }).refine((s) => (s.art === 'text') === ((s.body === undefined) !== (s.teile === undefined)),
            'body oder teile genau bei Seiten der Art „text“'),
});

// Seiten „Gesetze“ (tools/gesetze_seite.py): je Gesetz die Gliederung und die Seiten seiner Einheiten mit allen Paragraphen.
const anteil = { x: z.number().int().nonnegative(), n: z.number().int().nonnegative() };
const pfad = z.string().regex(/^gesetze\/[a-z0-9-]+(\/[a-z0-9-]+)?\.html$/);
const module = z.object({ links: z.array(z.object({ name: z.string(), href: z.string() })), zusatz: z.string() });
const gesetze = defineCollection({
  loader: glob({ pattern: '*.json', base: '.daten/gesetze' }),
  schema: z.object({
    pfad, kurz: z.string(), titel: z.string(), gesetzesnummer: z.string(), fassung: z.string(), ris: z.url(), ...anteil,
    gliederung: z.array(z.discriminatedUnion('art', [
      z.object({ art: z.literal('gl'), tiefe: z.number().int().nonnegative(), name: z.string(), href: z.string().nullable(), ...anteil }),
      z.object({ art: z.literal('teile'), teile: z.array(z.object({ bez: z.string(), href: z.string(), ...anteil })) }),
      z.object({ art: z.literal('kopf'), href: z.string(), ...anteil }),
    ])),
    ausserhalb: z.array(z.object({ ris: z.url(), bez: z.string(), hinweis: z.string(), module })),
    einheiten: z.array(z.object({
      pfad, titel: z.string(), ...anteil,
      reihen: z.array(z.discriminatedUnion('art', [
        z.object({ art: z.literal('gruppe'), id: z.string(), tiefe: z.number().int(), name: z.string(), ...anteil }),
        z.object({ art: z.literal('zeile'), nr: z.string(), ris: z.url(), ueberschrift: z.string(), erfasst: z.boolean(),
                   module: module.nullable() }),
      ])),
    })),
  }),
});

// gesetze/alle.html: alle Gesetze, aus denen das Modell etwas führt.
const gesetzeAlle = defineCollection({
  loader: file('.daten/gesetze-alle.json', { parser: (text) => [{ id: 'alle', ...JSON.parse(text) }] }),
  schema: z.object({
    ausserhalb: z.number().int().nonnegative(),
    zeilen: z.array(z.object({ kurz: z.string(), titel: z.string(), kreis: z.string(), href: z.string(), ris: z.boolean(), ...anteil })),
  }),
});

// Titel, Rechtsstand und Menü (`MENUE` in site/build.py, Entscheidung 8.5).
const allgemein = defineCollection({
  loader: file('.daten/allgemein.json', { parser: (text) => [{ id: 'allgemein', ...JSON.parse(text) }] }),
  schema: z.object({
    format: z.literal(1),
    titel: z.string(),
    repo: z.url(),
    rechtsstand: z.string(),
    menue: z.array(z.object({
      titel: z.string(),
      eintraege: z.array(z.object({ ziel: z.string(), name: z.string() })),
    })),
  }),
});

// Seiten steuern/<gruppe>.html (`steuern_daten` in site/build.py). Felder mit `Html` am Ende des Kommentars sind maskiertes HTML aus
// Python mit Links auf Dokumentnummern des RIS; alles andere ist reiner Text.
const steuern = defineCollection({
  loader: glob({ pattern: '*.json', base: '.daten/steuern' }),
  schema: z.object({
    pfad: z.string().regex(/^steuern\/[a-z0-9-]+\.html$/), gruppe: z.string(),
    n: z.number().int().positive(), modelliert: z.number().int().nonnegative(),
    abschnitte: z.array(z.object({
      anker: z.string().nullable(), kopf: z.string().nullable(),
      zeilen: z.array(z.object({
        name: z.string(), volksmund: z.array(z.string()),
        belege: z.string().nullable(),    // Html
        anmerkung: z.string().nullable(), // Html
        quelle: z.string(),               // Html
        grundlage: z.array(z.object({ href: z.url(), text: z.string() })),
        satz: z.object({ kurz: z.string(), rest: z.string().nullable() }).nullable(),  // Html
        erhebung: z.string().nullable(),  // Html
        module: z.array(z.object({ name: z.string(), href: z.string() })),
        satzname: z.object({ name: z.string(), href: z.string().nullable() }).nullable(),
      })).min(1),
    })).min(1),
  }),
});

// Seiten grundrechte/<katalog>.html (`grundrechte_daten` in site/build.py, tools/grundrechte_karte.py). Einleitung und Zellen sind
// HTML aus Python mit aufgelösten, relativen Links (die Seite liegt unter demselben Pfad wie im Bau mit Python).
const nachbar = z.object({ titel: z.string(), pfad: z.string() }).nullable();
const grundrechte = defineCollection({
  loader: glob({ pattern: '*.json', base: '.daten/grundrechte' }),
  schema: z.object({
    pfad: z.string().regex(/^grundrechte\/[a-z0-9-]+\.html$/), titel: z.string(), einleitung: z.string(),
    spalten: z.array(z.object({ titel: z.string(), filter: z.string().nullable() })).length(6),
    zeilen: z.array(z.object({ id: z.string(), wahl: z.string(), zellen: z.array(z.string()).length(6) })),
    vor: nachbar, nach: nachbar,
  }),
});

export const collections = { seiten, allgemein, gesetze, gesetzeAlle, steuern, grundrechte };
