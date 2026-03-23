# 🚀 Setup Instructions - TechVentures Blog (Astro Version)

Follow these steps to get your new Astro blog running!

## Prerequisites

Ensure you have:

- ✅ **Node.js 18 or higher**
- ✅ **npm** (comes with Node.js)
- ✅ **Git** (for version control)

### Check if Node.js is installed:

```bash
node --version
```

Expected output: `v18.x.x` or higher

If not installed, download from: https://nodejs.org/

## Step 1: Clone the Repository

If you haven't already:

```bash
git clone https://github.com/arizmuajianisan/techventures-blog.git
cd techventures-blog
```

## Step 2: Create and Switch to Astro Branch

```bash
git checkout -b feature/astro-migration
```

Or if the branch already exists:

```bash
git checkout feature/astro-migration
```

## Step 3: Install Dependencies

```bash
npm install
```

This will install:
- Astro framework
- Tailwind CSS
- MDX support
- Sitemap generator
- And other dependencies

⏱️ This may take 1-2 minutes depending on your internet speed.

## Step 4: Start Development Server

```bash
npm run dev
```

You should see:

```
  astro  v4.16.12 started in 145ms

  ┃ Local    http://localhost:4321/
  ┃ Network  use --host to expose
```

## Step 5: Open Your Browser

Visit: **http://localhost:4321**

You should see your new Astro blog with:

- ✅ Beautiful homepage
- ✅ Dark mode toggle
- ✅ Tutorials listing
- ✅ Personal posts
- ✅ Reviews section
- ✅ Two sample posts converted from HTML

## Step 6: Create Your First Post

### Method A: Using command line

```bash
nano src/content/blog/my-first-post.md
```

### Method B: Using your code editor

Open your code editor (VS Code, etc.) and create:
`src/content/blog/my-first-post.md`

### Post Template

```markdown
---
title: "My First Post"
description: "A brief description of my first post"
date: 2026-03-18
category: tutorial
tags: ["test", "hello-world"]
---

# My First Post

Hello world! This is my first post in Markdown.

## Why I Love Markdown

- Easy to write
- Clean formatting
- Focus on content

## Code Example

```python
print("Hello, world!")
```

## Conclusion

That's it! Your post will automatically appear on the site.
```

Save the file and visit http://localhost:4321/posts/my-first-post

## Step 7: Customization (Optional)

### Change Site Title

Edit `src/layouts/Layout.astro`:

```astro
const { title } = Astro.props;
// Change the title logic if needed
```

### Change Colors

Edit the gradient classes in page files:

```astro
<!-- Example: Change hero gradient -->
<section class="bg-gradient-to-r from-blue-600 to-purple-600">
```

Available Tailwind colors:
- blue, purple, green, red, orange, yellow, pink, etc.

### Add Navigation Links

Edit `src/layouts/Layout.astro` and add links to the nav:

```astro
<a href="/new-page" class="hover:text-blue-600">New Page</a>
```

## Step 8: Test Everything

Check these pages:

- ✅ Homepage: http://localhost:4321
- ✅ About: http://localhost:4321/about
- ✅ Tutorials: http://localhost:4321/tutorials
- ✅ Personal: http://localhost:4321/personal
- ✅ Reviews: http://localhost:4321/reviews
- ✅ Sample posts in each category
- ✅ Dark mode toggle

## Step 9: Build for Production

When ready to deploy:

```bash
npm run build
```

This creates an optimized build in the `dist/` folder.

Test the build:

```bash
npm run preview
```

## Step 10: Deploy to GitHub Pages

### Option A: Manual (Simple)

1. Run the build:
   ```bash
   npm run build
   ```

2. Deploy the `dist/` folder to GitHub Pages

### Option B: GitHub Actions (Automatic)

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to GitHub Pages

on:
  push:
    branches: [feature/astro-migration]

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
    - uses: actions/checkout@v4

    - name: Setup Node.js
      uses: actions/setup-node@v4
      with:
        node-version: '18'

    - name: Install dependencies
      run: npm install

    - name: Build
      run: npm run build

    - name: Deploy to GitHub Pages
      uses: peaceiris/actions-gh-pages@v3
      with:
        github_token: ${{ secrets.GITHUB_TOKEN }}
        publish_dir: ./dist
```

Push this and enable GitHub Pages in your repository settings!

## Troubleshooting

### "node: command not found"

**Solution:** Install Node.js from https://nodejs.org/

### "Cannot find module 'astro'"

**Solution:** Run `npm install` again

### "Port 4321 already in use"

**Solution:** Stop other processes using the port or use:
```bash
npm run dev -- --port 4322
```

### "Build fails with errors"

**Solution:** Check for:
- Syntax errors in `.astro` files
- Invalid frontmatter in Markdown files
- Missing dependencies (run `npm install`)

## Next Steps

1. ✅ Create more blog posts
2. ✅ Customize the design
3. ✅ Add your own images
4. ✅ Deploy to production
5. ✅ Share your blog!

## Commands Reference

| Command | Description |
|---------|-------------|
| `npm install` | Install dependencies |
| `npm run dev` | Start development server |
| `npm run build` | Build for production |
| `npm run preview` | Preview production build |
| `npm run astro` | Run Astro CLI |

## File Structure

```
src/
├── content/blog/     # ← Write your Markdown posts here
├── layouts/          # ← Layout components
├── pages/            # ← Page components
│   ├── index.astro   # Homepage
│   ├── about.astro   # About page
│   ├── tutorials.astro
│   ├── personal.astro
│   ├── reviews.astro
│   └── posts/[slug].astro  # Dynamic post pages
```

## Support

- 📚 [Astro Docs](https://docs.astro.build)
- 🎨 [Tailwind CSS Docs](https://tailwindcss.com/docs)
- 📝 [Markdown Guide](https://www.markdownguide.org/)
- 💻 [GitHub Issues](https://github.com/arizmuajianisan/techventures-blog/issues)

---

**Happy blogging! ✨**
