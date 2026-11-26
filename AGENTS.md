# AGENTS.md: Hans & Ingrid wedding invitation

An interactive web invitation built from a Canva design (an Instagram Story, 1080×1920, 9:16).
The page is fully static (`index.html` + `assets/`), with no build step and no dependencies apart from Google Fonts.

- Source design (Canva, owned by the couple, who still edit it live):
  https://www.canva.com/design/DAHb7aaaiBM/yKDCouRW7iwOLz3tTFe7Cw/edit
- Hosting target: free static hosting (GitHub Pages, Netlify or Cloudflare Pages).

## Files

| Path               | What it is |
|--------------------|------------|
| `index.html`       | The whole site: CSS, the `CONFIG` block (content) and the JS (behaviour) |
| `assets/page-N.*`  | Canva exports with fixed names (`page-1.mp4`, `page-1.png` … `page-4.mp4`, `page-4.png`) |
| `import-canva.sh`  | Renames Canva downloads into `assets/` |
| `README.md`        | Short guide for humans |

## How the page works

1. **Intro**: `page-1.mp4` (envelope) shows its first frame with "TAP TO OPEN" and a glow on the wax seal.
   The tap starts the video with sound (a user gesture is required for audio on iOS and Android). When it ends, or on "Skip", the slides appear.
2. **Slides**: horizontal scroll-snap track. Navigation works by swipe, dots, arrows (on pointer devices only) and ←/→ keys.
   A slide with `video` plays only while it is visible. The global sound toggle is top right.
3. **Hotspots**: invisible links or buttons over the exported image, positioned in **% of the 9:16 page**.
   Page 4 has three: map → Google Maps, "Patio Colonial" → venue URL, and the booking code → copy to clipboard.
4. **Fallbacks**: if an asset is missing, the slide renders its `fallback` HTML (the real invitation text), and its hotspots are hidden.

All content changes go in the `CONFIG` block at the top of the second `<script>`. Leave the JS below it alone unless behaviour has to change.

## Updating from Canva (the usual task)

The couple edits the design live, so expect repeated re-exports.

1. Open the Canva link. In browser automation **wait about 30 s after load**. Until then the Share and Download panels stay as grey skeletons, and if they do, reload and wait longer.
2. Go to **Share → Download**:
   - **PNG**, quality High, pages **All** → `INVITATION.zip` (files `1.png` … `5.png`).
   - **MP4**, **This page** for page 1 and then page 4. The free plan cannot export separate files, so it is one page per download, and both land as `INVITATION.mp4`.
3. Import each file straight after downloading it:
   ```sh
   ./import-canva.sh ~/Downloads/INVITATION.zip
   ./import-canva.sh ~/Downloads/INVITATION.mp4 1   # then download page 4 and repeat with 4
   ```
4. **Re-check the hotspots.** Read `assets/page-4.png`, measure the boxes in px, divide by 1080 and 1920, and update `CONFIG`.
   Check them visually at `http://localhost:8000/?debug` (the boxes show in pink).
5. If pages were added or removed in Canva, add or remove the matching entries in `CONFIG.slides`.
   Page 5 is currently blank in Canva and is commented out.

Don't use Canva elements marked with a crown (Pro): the couple are on the free plan, so those exports would carry watermarks.

## Running locally

```sh
python3 -m http.server 8000   # http://localhost:8000  (add ?debug for hotspot boxes)
```
Video needs HTTP and won't play from `file://`. Test on a real phone when you can, because the intro autoplay and sound behaviour differ on iOS Safari.

## Conventions

- Keep it a single static page with no frameworks, bundlers or tracking. It has to stay free to host and easy to hand over.
- Keep the asset names fixed so that updates only replace files.
- Keep the visual style matched to the Canva design: black, gold (`--gold`), Cinzel and Cormorant Garamond.
- The page is in English, like the invitation. Talk with the maintainer in Polish or English.

## Open TODOs

- Confirm the "Patio Colonial" URL with the couple (`VENUE_URL` in `CONFIG`; it is a guess right now).
- Hosted on GitHub Pages: https://cobyl.github.io/hans-ingrid/ (pushing to `main` deploys). If a custom domain is added, update `og:image` and `og:url`.
- Possibly an RSVP (Google Form or Formspree) and content for page 5.
