# Sveggie - Norwegian Energy Market Geodata

Interactive SVG map of Norway's 5 electricity bidding zones (NO1–NO5) with county boundaries, pan/zoom, and tooltips.

## Quick Start

```bash
./serve.sh        # Mac/Linux
serve.bat         # Windows
```

Opens `viewer.html` on http://localhost:8000.

## Data Files

| File | Description |
|------|-------------|
| `data/nve_elspot_areas_land.geojson` | 5 bidding zone polygons, land only |
| `data/fylker_no_land.geojson` | 15 county boundary polygons, land only |

## How the regions were made

1. **Bidding zones** — queried from [NVE's Elspot ArcGIS MapServer](https://nve.geodataonline.no/arcgis/rest/services/Mapservices/Elspot/MapServer/0/query) (layer 0). These are the official Statnett/NVE polygons for NO1–NO5, but they extend into territorial waters.

2. **County boundaries** — downloaded 357 kommune polygons from [Kartverket/Geonorge](https://kartkatalog.geonorge.no/metadata/administrative-enheter-kommuner/041f1e6e-bdbc-4091-b48f-8a5990f3cc5b), then dissolved them into 15 fylker using Shapely. These also extend into the sea.

3. **Land clipping** — both datasets were clipped to the [Natural Earth 10m land polygons](https://www.naturalearthdata.com/downloads/10m-physical-vectors/10m-land/) using Shapely intersection, removing sea coverage and giving clean coastline edges.

4. **Viewer** — a Python script projected the GeoJSON coordinates to SVG paths (Mercator), baking everything into a self-contained `viewer.html` with no runtime dependencies.

## Sources & Licenses

- NVE Elspot zones: [NLOD](https://data.norge.no/nlod/en/2.0)
- Kartverket boundaries: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
- Natural Earth coastline: Public domain
