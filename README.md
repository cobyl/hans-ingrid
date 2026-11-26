# Hans & Ingrid — wedding invitation page

Static page: `index.html` + `assets/`. No build step.

## Updating from Canva (whenever the design changes)

In Canva: **Share → Download**, pick pages, then save into `assets/` with these exact names:

| File         | Canva page   | Format                                      |
|--------------|--------------|---------------------------------------------|
| `page-1.mp4` | 1 (envelope) | MP4 Video                                   |
| `page-1.png` | 1            | PNG (poster shown before the video loads)   |
| `page-2.png` | 2            | PNG                                         |
| `page-3.png` | 3            | PNG                                         |
| `page-4.mp4` | 4 (venue)    | MP4 Video                                   |
| `page-4.png` | 4            | PNG (poster)                                |

Missing files are fine: the page falls back to a text version of that slide.

Pages are added or removed in the `CONFIG` block at the top of `index.html`.
Clickable areas (map, "Patio Colonial", copy code) are `hotspots` in %; open `index.html?debug` to see them.

## Preview locally

    python3 -m http.server 8000   # then open http://localhost:8000  (see AGENTS.md for details)
