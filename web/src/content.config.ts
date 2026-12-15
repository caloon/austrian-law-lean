// Schnittstelle zwischen Python und Astro: die Dateien, die `site/build.py --daten .daten` schreibt.
// Weicht eine Datei vom Schema ab, bricht der Bau ab (konzepte/astro-umstieg.md, Abschnitt 3b).
import { defineCollection } from 'astro:content';
import { file } from 'astro/loaders';
import { z } from 'astro/zod';

// Jede Seite mit fertigem HTML-Fragment (Markdown, Lean-Code und Links auf die API löst Python auf).
const seiten = defineCollection({
  loader: file('.daten/seiten.json'),
  schema: z.object({
    nr: z.number().int().nonnegative(),  // Reihenfolge des Baus (Suche zeigt Treffer in dieser Reihenfolge)
    pfad: z.string().regex(/^[a-z0-9][a-z0-9/_-]*\.html$/),
    titel: z.string().min(1),
    aktuell: z.string(),   // die Hauptseite im Menü
    bereich: z.string(),   // ihr Name im Menü (für die Suche)
    body: z.string(),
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

export const collections = { seiten, allgemein };
