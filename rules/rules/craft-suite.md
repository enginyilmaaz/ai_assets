## Craft suite — drive the installed app, don't generate a picture of it
- When the deliverable is a drawing, illustration, logo, icon, photo edit, page layout, UI design, 2D draft, 3D part, document, spreadsheet or motion graphic, **the Craft App Suite is the first thing to reach for, before any AI image generation.** An AI raster is a *picture of* a logo: no paths, no layers, no named dimensions, no editable text — nothing anyone can open and carry on from. These apps write the real file, and every one of them is built to be driven by an agent.
- **Resolve the app from the deliverable, then use its headless `*-cli`** — none of these need a display:

  | Deliverable | App | Headless entry point |
  |---|---|---|
  | Vector illustration, logo, icon, SVG, AI/EPS | VectorCraft | `vectorcraft-cli convert \| run \| mcp` |
  | Photo, PSD, raster edit, a folder of images | PhotoCraft | `photocraft-cli convert \| run \| batch \| mcp` |
  | UI design, prototype, `.fig` / `.penpot` / `.sketch` | FigCraft | `figcraft-cli export \| convert \| render \| mcp` |
  | Page layout, magazine, book, print PDF | DesignCraft | `designcraft-cli run --export \| validate-pdf \| mcp` |
  | 2D drafting, DXF / DWG / DWT | CADCraft | `cadcraft-cli convert \| run \| mcp` |
  | Parametric 3D, STEP / STL / OBJ / 3MF | SolidCraft | `solidcraft-cli run \| snapshot \| mcp` |
  | Document, DOCX / ODT / RTF / MD / TeX / PDF | WordCraft | `wordcraft-cli convert \| render \| run \| mcp` |
  | Spreadsheet, XLSX / CSV, formulas | GridCraft | `gridcraft-cli convert \| eval \| run \| mcp` |
  | Motion graphics, video render | EffectCraft | `effectcraft-cli render \| render-frame \| mcp` |

- **`<app>-cli commands` prints the whole command catalogue as JSON** — read it instead of guessing a command id. `run` then takes those ids as `--cmd 'id={json}'` or as a JSON-lines script, so a multi-step edit is one deterministic, reviewable run rather than a pile of clicks.
- **Serve MCP when the work is exploratory** rather than a sequence you already know: `<app>-cli mcp` speaks MCP on stdio, headless, or with `--connect 127.0.0.1:<port>` bridges the window the person already has open. Register it for the session that needs it; a permanent `claude mcp add` loads that server's tools into every future session, so it is not the default.
- **Confine every automated run to the work folder, and check the flag per app** — it is not the same everywhere: the ArtCraft apps take `--automation-read-root DIR` / `--automation-write-root DIR` (a kind left out grants none of its access, and both imply headless), SolidCraft takes `--allow-path DIR`. Read `--help`, pass the project or scratchpad folder, and never grant a root the job does not need.
- **The GUI's control channel is for when the running app is the point** — `<app> --control <port>` opens a localhost JSON-lines server so the person watches the document change. But these are desktop apps: with no GPU they fall back to a software rasterizer, and `--help` is not universal (some open a window instead of printing it). Default to the `*-cli`.
- **Close what you opened.** A GUI app launched from a run leaves a window and a process behind — stop it when the job ends, and never drive a window the person opened for themselves.
- **Read the app's own documentation before a first non-trivial run:** `/usr/share/doc/<app>/README.md`, plus `control-protocol.md` and `mcp.md` where the app ships them.
- **A missing app is a question, not a workaround.** If the app that owns the deliverable is not installed, stop and ask whether to install it (the suite has its own launcher) or to fall back — never quietly produce a lesser artifact in whatever else happens to be there.
- **AI raster generation stays the fallback, for what genuinely cannot be drawn:** photographs, textures, atmosphere, realistic scenes. Anything with crisp edges, exact colours, real measurements or editable text goes through the suite.
