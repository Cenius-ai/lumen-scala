# Lumen — production-ready Scala web application starter

**Lumen** is a free, open-source web application built with Scala. A web-based engineering documentation wiki built with Play (Scala). Run it locally, deploy it as a self-hosted web application, or [remix it on cenius.ai](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala) to make it your own — the whole application (code, design, seeded demo data) ships in this repository under the Apache-2.0 license.

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE) ![Stack](https://img.shields.io/badge/Stack-Scala-3b82f6) [![Built with cenius.ai](https://img.shields.io/badge/Built%20with-cenius.ai-8b5cf6)](https://cenius.ai)

[![Open in cenius.ai](https://img.shields.io/badge/▶%20Open%20%26%20edit%20in-cenius.ai-8b5cf6?style=for-the-badge)](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala)

> **▶ [Open & edit in cenius.ai](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala)** — one click to an editable workspace: describe changes in plain English, get an instant preview, one-click deploy and host. Modifications made on the platform come with full rebrand & relicense rights.

_Local clone? See [Quick start](#quick-start) below. cenius.ai is the zero-setup path._

## Demo

![Lumen — web application](.github/media/poster.png)

![Lumen demo — web application built with Scala](.github/media/hero_flagship.gif)

▶ **[Watch the full demo video](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala)** — the complete walkthrough, playing on the project's cenius.ai page · [MP4 file](.github/media/demo.mp4)

## Screenshots

<img src=".github/media/shot-1.png" width="32%" alt="Lumen web application screenshot 1"/> <img src=".github/media/shot-2.png" width="32%" alt="Lumen web application screenshot 2"/> <img src=".github/media/shot-3.png" width="32%" alt="Lumen web application screenshot 3"/>

## Features

- View page with rendered markdown and backlinks
- Create new page
- Edit existing page
- Delete page
- Responsive layout
- Light / dark theme toggle
- Seeded demo data
- List all pages

## Quick start

```bash
./install.sh   # installs dependencies + seeds demo data
```

See [`INSTALL.md`](INSTALL.md) for full setup and usage instructions.

## Usage guide

Once the application is running at `http://localhost:9000`, you can interact with Lumen as follows.

### Web Interface

#### Home Page

Navigate to `/` to see a list of all wiki pages. From here you can click any page title to view it, or create a new page.

#### View a Page

Access a page by its slug at `/pages/:slug`. Example: `/pages/welcome`.
The page displays rendered Markdown content and a list of backlinks – other pages that mention this one.

#### Create a Page

Go to `/pages/new` to open the creation form. Enter a title, slug, and Markdown content, then submit.

#### Edit a Page

From any page view, click the "Edit" link or navigate to `/pages/:slug/edit`. Modify the content and save.

#### Delete a Page

Navigate to `/pages/:slug/delete` to remove a page. You will be asked for confirmation.

#### Theme Toggle

Click the theme toggle button (sun/moon icon) in the header to switch between light and dark modes.

### API Endpoints (curl examples)

#### List all pages

```bash
curl http://localhost:9000/
```

#### View a specific page

```bash
curl http://localhost:9000/pages/getting-started
```

#### Create a new page (POST with form data)

```bash
curl -X POST http://localhost:9000/pages \
  -d "title=New Page&slug=new-page&content=Hello world"
```

#### Update a page

```bash
curl -X POST http://localhost:9000/pages/new-page/edit \
  -d "title=Updated&slug=new-page&content=Updated content"
```

#### Delete a page

```bash
curl -X POST http://localhost:9000/pages/new-page/delete
```

### Backlinks

_Full guide: [`USAGE.md`](USAGE.md)_

## Architecture

Scala application, delivered as a complete, runnable project (95 files). Top-level layout: `app/`, `conf/`, `data/`, `project/`, `public/`. `install.sh` provisions dependencies and seeds demo data, so the app boots with something to show. Setup details live in [`INSTALL.md`](INSTALL.md).

## FAQ

### What does it take to self-host Lumen?

Clone this repository and run `./install.sh`, then start the app as described in [`INSTALL.md`](INSTALL.md). Lumen is fully self-hostable — no external services are required to try it.

### Is white-labeling Lumen allowed?

Absolutely. [Open it on cenius.ai](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala) and remix it there — platform modifications come with full rebrand and relicense rights over your derivative, so the result is entirely yours.

### How can I customize Lumen without editing code?

Describe what you want changed on [cenius.ai](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala) — no code editing needed; the platform produces a fresh build you can download and deploy.

### What is Lumen built with?

The app is built with Scala. What you see in this repo is the full production source, demo data included. Highlights include light / dark theme toggle.

### Can I use Lumen in a commercial project?

Yes. The code is Apache-2.0-licensed — use it, modify it, and ship it commercially. See [LICENSE](LICENSE).

## License & rebranding

Released under the [Apache License 2.0](LICENSE) (© 2026 Cenius AI) — free for personal and commercial use. The Cenius name/logo are trademarks (see NOTICE).

**Need a customized version?** [Remix this app on cenius.ai](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala) — modifications made on the platform come with **full rebrand & relicense rights** over your derivative.

## Built with cenius.ai

This entire application — code, design, seeded demo data — was generated on **[cenius.ai](https://cenius.ai)** from a plain-English description.

- 🚀 [Build your own app on cenius.ai](https://cenius.ai)
- 🎛️ [Remix Lumen on the marketplace](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala) — open it in a workspace, prompt for changes, and ship your own version.

More open-source apps: [the Cenius-ai catalog](https://github.com/Cenius-ai) · [showcase index](https://github.com/Cenius-ai/showcase)
