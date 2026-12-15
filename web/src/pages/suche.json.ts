// Suchverzeichnis für web/src/scripts/suche.ts: [Titel, Pfad, Menüname] je Seite, in der Reihenfolge des Baus.
import type { APIRoute } from 'astro';
import { getCollection } from 'astro:content';

export const GET: APIRoute = async () => {
  const seiten = (await getCollection('seiten')).sort((a, b) => a.data.nr - b.data.nr);
  return new Response(JSON.stringify(seiten.map(({ data }) => [data.titel, data.pfad, data.bereich])));
};
