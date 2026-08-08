# Usage

Once the application is running at `http://localhost:9000`, you can interact with Lumen as follows.

## Web Interface

### Home Page

Navigate to `/` to see a list of all wiki pages. From here you can click any page title to view it, or create a new page.

### View a Page

Access a page by its slug at `/pages/:slug`. Example: `/pages/welcome`.
The page displays rendered Markdown content and a list of backlinks – other pages that mention this one.

### Create a Page

Go to `/pages/new` to open the creation form. Enter a title, slug, and Markdown content, then submit.

### Edit a Page

From any page view, click the "Edit" link or navigate to `/pages/:slug/edit`. Modify the content and save.

### Delete a Page

Navigate to `/pages/:slug/delete` to remove a page. You will be asked for confirmation.

### Theme Toggle

Click the theme toggle button (sun/moon icon) in the header to switch between light and dark modes.

## API Endpoints (curl examples)

### List all pages

```bash
curl http://localhost:9000/
```

### View a specific page

```bash
curl http://localhost:9000/pages/getting-started
```

### Create a new page (POST with form data)

```bash
curl -X POST http://localhost:9000/pages \
  -d "title=New Page&slug=new-page&content=Hello world"
```

### Update a page

```bash
curl -X POST http://localhost:9000/pages/new-page/edit \
  -d "title=Updated&slug=new-page&content=Updated content"
```

### Delete a page

```bash
curl -X POST http://localhost:9000/pages/new-page/delete
```

## Backlinks

Backlinks are automatically generated when a page's content contains a Markdown link to another page's slug (e.g., `[linked page](/pages/other-page)`). These are displayed at the bottom of the referenced page.