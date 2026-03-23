# Astro Migration Guide

This document explains what was changed during the migration from HTML to Astro.

## What Changed

### ✅ Files Created

```
src/
├── content/
│   ├── blog/                          # NEW: Markdown blog posts
│   │   ├── building-trading-bot.md   # Converted from HTML
│   │   └── astrophotography-guide.md # Converted from HTML
│   └── config.ts                     # NEW: Content collection config
├── layouts/
│   └── Layout.astro                  # NEW: Main layout component
└── pages/
    ├── index.astro                   # Converted from index.html
    ├── about.astro                   # Converted from about.html
    ├── tutorials.astro               # Converted from tutorials.html
    ├── personal.astro                # Converted from personal.html
    ├── reviews.astro                 # Converted from reviews.html
    └── posts/
        └── [slug].astro              # NEW: Dynamic post pages

astro.config.mjs                      # NEW: Astro configuration
tailwind.config.mjs                    # NEW: Tailwind CSS config
package.json                          # NEW: Node.js dependencies
.prettierrc                           # NEW: Code formatter config
setup.sh                              # NEW: Setup script
```

### 📁 Files to Remove (After Testing)

Once you've tested the Astro version and are happy with it, you can safely remove these old files:

```
index.html              # Replaced by src/pages/index.astro
about.html              # Replaced by src/pages/about.astro
tutorials.html          # Replaced by src/pages/tutorials.astro
personal.html           # Replaced by src/pages/personal.astro
reviews.html            # Replaced by src/pages/reviews.html
posts/                  # Replaced by src/content/blog/
├── astro-guide.html    # Converted to Markdown
├── building-trading-bot.html  # Converted to Markdown
server.py               # Not needed (use `npm run dev`)
launch.sh               # Not needed (use `npm run dev`)
script.js               # Integrated into Layout.astro
styles.css              # Replaced by Tailwind CSS
```

## Key Improvements

### 1. 📝 Write in Markdown

**Before (HTML):**
```html
<!DOCTYPE html>
<html>
<head>
  <title>My Post</title>
</head>
<body>
  <h1>My Post</h1>
  <p>This is my post content...</p>
</body>
</html>
```

**After (Markdown):**
```markdown
---
title: "My Post"
description: "Description here"
date: 2026-03-18
category: tutorial
---

# My Post

This is my post content...
```

### 2. ⚡ Better Performance

- Static site generation (no database)
- Automatic code splitting
- Optimized images
- Minimal JavaScript

### 3. 🌙 Dark Mode Built-in

- Automatic dark mode detection
- Manual toggle button
- Smooth transitions

### 4. 📱 Better Mobile Experience

- Responsive design with Tailwind CSS
- Touch-friendly navigation
- Optimized for all screen sizes

## How to Create New Posts

### Step 1: Create Markdown File

```bash
# Create a new markdown file
nano src/content/blog/my-new-post.md
```

### Step 2: Add Frontmatter

```markdown
---
title: "Your Post Title"
description: "A brief description"
date: 2026-03-18
category: tutorial  # or 'personal' or 'review'
tags: ["tag1", "tag2"]
image: "from-blue-400 to-purple-500"
---

# Your Content Here

Write in Markdown!
```

### Step 3: Write Content

Use standard Markdown syntax:

- **Headings**: `# Heading 1`, `## Heading 2`
- **Bold**: `**bold text**`
- **Italic**: `*italic text*`
- **Links**: `[link text](https://url.com)`
- **Images**: `![alt text](/path/to/image.jpg)`
- **Code blocks**: Use triple backticks

### Step 4: Test

```bash
npm run dev
```

Visit `http://localhost:4321/posts/my-new-post` to see your post!

## Category Options

When creating a post, choose one of these categories:

| Category | Color | Use For |
|----------|-------|---------|
| `tutorial` | Blue | How-to guides and tutorials |
| `personal` | Purple | Personal thoughts and stories |
| `review` | Green | Product reviews |

## Image Options

The `image` field in frontmatter supports Tailwind gradients for post cards:

```markdown
image: "from-blue-400 to-purple-500"
image: "from-green-400 to-blue-500"
image: "from-purple-500 to-pink-500"
image: "from-orange-400 to-red-500"
```

Or leave it empty for default gradient based on category.

## Deployment Options

### 1. GitHub Pages (Easiest)

```bash
npm run build
git add .
git commit -m "Deploy to GitHub Pages"
git push
```

Then enable GitHub Pages in repo settings.

### 2. Vercel

```bash
npm i -g vercel
vercel
```

### 3. Netlify

Connect your GitHub repo to Netlify with:
- Build command: `npm run build`
- Publish directory: `dist`

## Migration Checklist

- [x] Convert HTML pages to Astro components
- [x] Convert HTML posts to Markdown
- [x] Setup Tailwind CSS for styling
- [x] Implement dark mode
- [x] Create content collections
- [x] Build dynamic post pages
- [x] Setup dark mode toggle
- [x] Create setup script
- [ ] **You: Run setup.sh to initialize**
- [ ] **You: Test the new Astro blog**
- [ ] **You: Remove old HTML files (if happy)**
- [ ] **You: Deploy to GitHub Pages**

## Need Help?

### Common Issues

**Issue:** `node: command not found`
- **Solution:** Install Node.js 18+ from https://nodejs.org/

**Issue:** Cannot find module 'astro'
- **Solution:** Run `npm install` to install dependencies

**Issue:** Posts not showing up
- **Solution:** Check that:
  - File is in `src/content/blog/`
  - Frontmatter is valid YAML
  - Date is in correct format

### Resources

- [Astro Documentation](https://docs.astro.build)
- [Tailwind CSS Documentation](https://tailwindcss.com/docs)
- [Markdown Guide](https://www.markdownguide.org/)
- [Project README](README.md)

## Next Steps

1. **Run the setup script:**
   ```bash
   chmod +x setup.sh
   ./setup.sh
   ```

2. **Start the dev server:**
   ```bash
   npm run dev
   ```

3. **Visit your blog:**
   http://localhost:4321

4. **Create a new post:**
   ```bash
   nano src/content/blog/hello-world.md
   ```

5. **Deploy when ready:**
   ```bash
   npm run build
   ```

---

**Happy writing! ✨**
