# Installation

## 1. Prerequisites

- Scala (any recent 2.x or 3.x version supported by Play)
- sbt (build tool)

No external database is required. Play’s embedded database and evolutions handle storage automatically.

## 2. Get the Code

Clone the repository or download the source.

```bash
git clone <repository-url>
cd lumen
```

## 3. Install Dependencies

Run the provided installation script:

```bash
./install.sh
```

This will fetch all sbt dependencies and compile the project.

## 4. Environment Variables

The application uses the `FONTS_DIR` environment variable. Copy the example file and adjust if needed:

```bash
cp .env.example .env
```

Edit `.env` to set a path for custom fonts (optional).

## 5. Development Server

Start the application in development mode:

```bash
sbt run
```

The server will start on `http://localhost:9000` by default. Changes to source files are automatically recompiled and reloaded.

## 6. Production Build

To compile the project without running:

```bash
sbt compile
```

For a distributable artifact, use `sbt dist` (if configured) or `sbt stage`.

## 7. Database Notes

Database evolution scripts are located in `conf/evolutions/default/`. These are automatically applied on startup using Play’s evolutionary database plugin. The embedded database file (`data/app.mv.db`) is created automatically; no manual setup is needed.

## 8. Troubleshooting

- **Compilation errors**: Ensure your Scala and sbt versions are compatible with Play. Run `sbt clean` and then `sbt compile` to force a fresh build.
- **Database lock**: If you encounter a database lock error, stop the application, delete `data/app.mv.db`, and restart.
- **Port conflict**: Change the default port by setting `-Dhttp.port=9001` in the `sbt run` command or editing `conf/application.conf`.