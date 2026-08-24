# Lumen — production-ready Scala web application starter

If you want a self-hosted web application without the vendor lock-in, **Lumen** is ready to run. Built with Scala and Apache-2.0-licensed, Lumen ships complete — one clone, one install command. A web-based engineering documentation wiki built with Play (Scala). [Open Lumen on cenius.ai](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala) to customise it without touching a line of Lumen code.


[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE) ![Stack](https://img.shields.io/badge/Stack-Scala-3b82f6) [![Built with cenius.ai](https://img.shields.io/badge/Built%20with-cenius.ai-8b5cf6)](https://cenius.ai)

[![Open in cenius.ai](https://img.shields.io/badge/▶%20Open%20%26%20edit%20in-cenius.ai-8b5cf6?style=for-the-badge)](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala)

> **▶ [Open & edit in cenius.ai](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala)** — one click to an editable workspace: describe changes in plain English, get an instant preview, one-click deploy and host. Modifications made on the platform come with full rebrand & relicense rights.

_Local clone? See [Quick start](#quick-start) below. cenius.ai is the zero-setup path._

## Demo

![Lumen — web application](.github/media/poster.png)

![Lumen demo — web application built with Scala](.github/media/hero_flagship.gif)

📽 **[Watch the walkthrough](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala)** — plays on cenius.ai · [MP4 file](.github/media/demo.mp4)

## Screenshots

<img src=".github/media/shot-1.png" width="32%" alt="Lumen web application screenshot 1"/> <img src=".github/media/shot-2.png" width="32%" alt="Lumen web application screenshot 2"/> <img src=".github/media/shot-3.png" width="32%" alt="Lumen web application screenshot 3"/>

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

## Architecture

Kick off `./install.sh` to pull packages and seed the database, then the app is up. The Scala codebase (82 files) is self-contained — no external services needed to evaluate it. Top-level layout: `app/`, `conf/`, `data/`, `project/`, `public/`. Installation walkthrough: [`INSTALL.md`](INSTALL.md).

## FAQ

### What does it take to self-host Lumen?

Grab the repo and run `./install.sh` — it handles packages and seed data in one go. After that, [`INSTALL.md`](INSTALL.md) walks you through starting the server. No external accounts required.

### Is it OK to ship Lumen as part of a product?

Confirmed free for commercial use — MIT terms let you incorporate, resell, or ship it in any product. [LICENSE](LICENSE).

### Is white-labeling Lumen allowed?

Absolutely. [Open it on cenius.ai](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala) and remix it there — platform modifications come with full rebrand and relicense rights over your derivative, so the result is entirely yours.

### How can I customize Lumen without editing code?

The easiest route: [visit the project on cenius.ai](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala), tell the platform what to change, and collect the updated build. No source-editing needed.

### What is Lumen built with?

Lumen runs on Scala. This repo holds the full production source: you can inspect every part of it before deploying. Highlights include light / dark theme toggle.

## License & rebranding

Released under the [Apache License 2.0](LICENSE) (© 2026 Cenius AI) — free for personal and commercial use. The Cenius name/logo are trademarks (see NOTICE).

**Need a customized version?** [Remix this app on cenius.ai](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala) — modifications made on the platform come with **full rebrand & relicense rights** over your derivative.

## Built with cenius.ai

This entire application — code, design, seeded demo data — was generated on **[cenius.ai](https://cenius.ai)** from a plain-English description.

- 🚀 [Build your own app on cenius.ai](https://cenius.ai)
- 🎛️ [Remix Lumen on the marketplace](https://cenius.ai/marketplace/p/lumen-2?ref=gh&utm_campaign=lumen-scala) — open it in a workspace, prompt for changes, and ship your own version.

More open-source apps: [the Cenius-ai catalog](https://github.com/Cenius-ai) · [showcase index](https://github.com/Cenius-ai/showcase)
