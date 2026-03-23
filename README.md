# TechVentures Blog 🚀

> A modern blog built with [Astro](https://astro.build) - Write content in Markdown, deploy anywhere!

## ✨ Features

- 📝 **Write in Markdown** - No HTML required for blog posts
- 🌙 **Dark Mode** - Automatic theme toggle
- ⚡ **Fast Performance** - Static site generation with Astro
- 📱 **Responsive Design** - Works on all devices
- 🎨 **Beautiful UI** - Clean, modern design with Tailwind CSS
- 🗂️ **Content Collections** - Organized by category (Tutorials, Personal, Reviews)
- 🔍 **SEO Optimized** - Built-in sitemap and meta tags

## 🚀 Quick Start

### Prerequisites

- Node.js 18 or higher
- npm or yarn or pnpm

### Installation

```bash
# Clone the repository
git clone https://github.com/arizmuajianisan/techventures-blog.git
cd techventures-blog

# Install dependencies
npm install
# or
yarn install
# or
pnpm install
```

### Development

```bash
npm run dev
# or
yarn dev
# or
pnpm dev
```

Visit `http://localhost:4321` to see your blog!

### Build for Production

```bash
npm run build
# or
yarn build
# or
pnpm build
```

The built site will be in the `dist/` directory.

### Preview Production Build

```bash
npm run preview
# or
yarn preview
# or
pnpm preview
```

## 📁 Project Structure

```
techventures-blog/
├── public/                 # Static assets (images, favicon, etc.)
├── src/
│   ├── components/         # Astro components
│   ├── content/           # Blog posts in Markdown!
│   │   ├── blog/          # Blog post files
│   │   └── config.ts      # Content collection config
│   ├── layouts/           # Layout components
│   │   └── Layout.astro   # Main layout
│   └── pages/             # Page components
│       ├── index.astro    # Homepage
│       ├── about.astro    # About page
│       ├── tutorials.astro # Tutorials listing
│       ├── personal.astro # Personal posts listing
│       ├── reviews.astro   # Reviews listing
│       └── posts/
│           └── [slug].astro  # Dynamic post pages
├── astro.config.mjs       # Astro configuration
├── tailwind.config.mjs    # Tailwind configuration
├── package.json           # Dependencies
└── README.md             # This file
```

## ✍️ Creating New Posts

### Method 1: Create Markdown File

Create a new file in `src/content/blog/`:

```bash
# Example: src/content/blog/my-new-post.md
```

```markdown
---
title: "My Awesome Post"
description: "A brief description of what this post is about"
date: 2026-03-18
category: tutorial
tags: ["tag1", "tag2"]
image: "from-blue-400 to-purple-500"
---

# My Awesome Post

Write your content here in Markdown!

## Subheading

More content...

```python
def example():
    return "Code blocks work!"
```

![Image alt text](/path/to/image.jpg)

```

### Frontmatter Reference

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `title` | string | ✅ Yes | Post title |
| `description` | string | ✅ Yes | Short description for SEO/cards |
| `date` | date | ✅ Yes | Publication date |
| `category` | enum | ✅ Yes | `tutorial`, `personal`, or `review` |
| `tags` | array[] | No | Array of tag strings |
| `image` | string | No | Tailwind gradient for card image |

### Category Colors

- **tutorial**: Blue (`text-blue-600`)
- **personal**: Purple (`text-purple-600`)
- **review**: Green (`text-green-600`)

## 🎨 Customization

### Site Configuration

Edit `astro.config.mjs`:

```js
export default defineConfig({
  site: 'https://your-site.com',
  base: '/your-repo-name',
  // ... other config
});
```

### Styling

The blog uses Tailwind CSS. To customize:

1. Edit classes in `.astro` files
2. Extend theme in `tailwind.config.mjs`
3. Add custom CSS in component `<style>` blocks

### Dark Mode

Dark mode is built-in and automatic. Users can toggle manually via the theme button in the navbar.

## 📦 Tech Stack

- **Framework**: [Astro](https://astro.build)
- **Styling**: [Tailwind CSS](https://tailwindcss.com)
- **Content**: Markdown with MDX support
- **Code Highlighting**: Shiki with GitHub Dark theme

## 🚀 Deployment

### GitHub Pages

```bash
npm run build

# Push to GitHub
git add .
git commit -m "Deploy to GitHub Pages"
git push
```

Enable GitHub Pages in repo settings:
- Source: Deploy from a branch
- Branch: `gh-pages` or use GitHub Actions

### Vercel

```bash
npm i -g vercel
vercel
```

Or connect your GitHub repo to Vercel.

### Netlify

Connect your GitHub repo to Netlify and configure:

- **Build command**: `npm run build`
- **Publish directory**: `dist`

### Other Static Hosts

Any static host works:
- Cloudflare Pages
- AWS S3 + CloudFront
- DigitalOcean App Platform
- Surge.sh
- etc.

## 📝 Available Scripts

| Command | Description |
|---------|-------------|
| `npm run dev` | Start dev server on port 4321 |
| `npm run build` | Build for production |
| `npm run preview` | Preview production build |
| `npm run astro` | Run Astro CLI commands |

## 🔧 Configuration Files

- `astro.config.mjs` - Astro framework configuration
- `tailwind.config.mjs` - Tailwind CSS configuration
- `src/content/config.ts` - Content collections schema
- `package.json` - Dependencies and scripts

## 📄 License

MIT License - feel free to use this for your own blog!

## 🤝 Contributing

Feel free to open issues or submit pull requests!

## 📧 Contact

- GitHub: [@arizmuajianisan](https://github.com/arizmuajianisan)

## 🙏 Credits

- Built with [Astro](https://astro.build)
- Styled with [Tailwind CSS](https://tailwindcss.com)
- Icons from [Heroicons](https://heroicons.com)

---

**Happy Blogging! ✨**
