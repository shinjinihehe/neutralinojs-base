# Next.js Static Export Guide for Neutralino.js

## ✅ Correct Modern Approach (Next.js 13+)

### Configuration

Add to your `next.config.js`:

```js
/** @type {import('next').NextConfig} */
const nextConfig = {
  output: 'export',  // This is the key setting
  images: {
    unoptimized: true,  // Required for static export
  },
};

module.exports = nextConfig;
```

### Build Command

```bash
npm run build
```

That's it! The `out` folder is automatically created in your project root.

## 🔍 How It Works

1. **`output: 'export'`** tells Next.js to generate a static site
2. **`npm run build`** (which runs `next build`) automatically:
   - Builds your app
   - Creates an `out` folder
   - Exports all pages as static HTML/CSS/JS

3. **No separate export command needed** - it's all done in one step

## ❌ Old Approach (Deprecated)

The old way was:
```bash
npm run build
npm run export  # This is deprecated
```

Or using `distDir: 'out'` separately - no longer needed.

## 📋 What Gets Exported

The `out` folder contains:
- Static HTML files for each page
- CSS and JavaScript bundles
- Public assets (images, fonts, etc.)
- `_next/` folder with optimized assets

## ⚠️ Limitations of Static Export

When using `output: 'export'`, these features won't work:
- API Routes (use external APIs instead)
- Server-side rendering (SSR)
- Incremental Static Regeneration (ISR)
- Dynamic routes with `getServerSideProps`
- Image optimization (hence `unoptimized: true`)

## ✅ What Works

- Static pages
- Client-side routing
- Client-side data fetching
- Dynamic routes with `getStaticPaths` + `getStaticProps`
- App Router with static rendering
- Client components

## 🚀 For Your Tradesim-frontend Project

1. Update `next.config.js`:
```js
/** @type {import('next').NextConfig} */
const nextConfig = {
  output: 'export',
  images: {
    unoptimized: true,
  },
};

module.exports = nextConfig;
```

2. Build:
```bash
cd /Users/shinjini/Tradesim-frontend
npm run build
```

3. Import to Neutralino:
```bash
cd /Users/shinjini/myapp
./import-nextjs.sh /Users/shinjini/Tradesim-frontend
neu run
```

Done! 🎉
