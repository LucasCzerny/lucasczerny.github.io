// Shared visual design for the generated glossary pages.
// Everything is intentionally self-contained: one inline stylesheet, no network fonts.
#html.elem("style")[#text("
/* ---------- Design tokens ---------- */
:root {
  color-scheme: light;
  --bg: #fbfaf7;
  --surface: #ffffff;
  --surface-soft: #f5f2eb;
  --ink: #1d2025;
  --ink-soft: #3f444c;
  --muted: #6c717a;
  --border: #e6e1d7;
  --border-strong: #d3cdc0;
  --accent: #2d5f8a;
  --accent-strong: #1f4667;
  --link-line: rgba(45, 95, 138, 0.32);
  --code-bg: #f4f1ea;
  --shadow-sm: 0 1px 2px rgba(29, 32, 37, 0.05);
  --shadow-md: 0 16px 34px -18px rgba(29, 32, 37, 0.28);
  --sans: ui-sans-serif, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
  --serif: 'Iowan Old Style', 'Palatino Linotype', Palatino, 'Book Antiqua', Georgia, 'Times New Roman', serif;
  --mono: ui-monospace, 'Cascadia Code', 'SF Mono', Menlo, Consolas, 'Liberation Mono', monospace;
}

@media (prefers-color-scheme: dark) {
  :root {
    color-scheme: dark;
    --bg: #15171b;
    --surface: #1c1f25;
    --surface-soft: #23262d;
    --ink: #eceef2;
    --ink-soft: #c9cdd5;
    --muted: #99a0aa;
    --border: #2d323b;
    --border-strong: #3c424d;
    --accent: #8db8e2;
    --accent-strong: #b9d6f2;
    --link-line: rgba(141, 184, 226, 0.36);
    --code-bg: #20242b;
    --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.35);
    --shadow-md: 0 18px 38px -20px rgba(0, 0, 0, 0.7);
  }
}

/* ---------- Page canvas ---------- */
*, *::before, *::after { box-sizing: border-box; }

html {
  background: var(--bg);
}

body {
  margin: 0 auto;
  max-width: 44rem;
  padding: clamp(2.5rem, 7vw, 5rem) clamp(1.25rem, 5vw, 2.5rem) 7rem;
  font-family: var(--sans);
  font-size: 1.0625rem;
  line-height: 1.72;
  color: var(--ink);
  -webkit-font-smoothing: antialiased;
  text-rendering: optimizeLegibility;
}

/* The index is the only page without the duplicated h1 + h2 title pair. */
body:not(:has(h1 + h2)) {
  max-width: 60rem;
}

/* ---------- Headings ---------- */
h1, h2, h3, h4, h5, h6 {
  font-family: var(--serif);
  color: var(--ink);
  font-weight: 700;
  line-height: 1.14;
  letter-spacing: -0.015em;
  text-wrap: balance;
  scroll-margin-top: 2rem;
}

h1 {
  margin: 0 0 2rem;
  font-size: clamp(2.7rem, 7vw, 3.9rem);
  letter-spacing: -0.03em;
}

h2 {
  margin: 2.7rem 0 1rem;
  font-size: clamp(2rem, 5vw, 2.7rem);
}

h3 {
  margin: 2.5rem 0 0.9rem;
  font-size: 1.45rem;
}

h4 {
  margin: 2rem 0 0.7rem;
  font-size: 1.16rem;
}

/* Index hero */
body:not(:has(h1 + h2)) h1 {
  margin: 0 0 1.4rem;
  font-size: clamp(3rem, 8vw, 4.6rem);
}

body:not(:has(h1 + h2)) h1::after {
  content: '';
  display: block;
  width: 3.75rem;
  height: 3px;
  margin-top: 1.6rem;
  border-radius: 999px;
  background: var(--accent);
}

/* Index category headings */
body:not(:has(h1 + h2)) h3 {
  margin: 2.75rem 0 0;
  padding-bottom: 0.55rem;
  border-bottom: 1px solid var(--border);
  font-family: var(--serif);
  font-size: clamp(1.3rem, 2.4vw, 1.55rem);
  font-weight: 700;
  letter-spacing: -0.01em;
  line-height: 1.2;
  text-transform: none;
  color: var(--ink);
}

/* Term page title */
body:has(h1 + h2) > h1 {
  position: absolute;
  width: 1px;
  height: 1px;
  margin: -1px;
  padding: 0;
  overflow: hidden;
  clip-path: inset(50%);
  white-space: nowrap;
  border: 0;
}

body:has(h1 + h2) h2:first-of-type {
  margin: 0 0 2.4rem;
  padding-bottom: 1.35rem;
  border-bottom: 1px solid var(--border);
  font-size: clamp(2.35rem, 6vw, 3.4rem);
  letter-spacing: -0.025em;
}

/* ---------- Term page back link ---------- */
.backlink-row {
  margin: 0 0 1.75rem;
  font-family: var(--sans);
  font-size: 0.82rem;
  font-weight: 600;
  line-height: 1.4;
}

.backlink-row a {
  color: var(--muted);
  text-decoration: underline;
  text-decoration-thickness: 0.06em;
  text-underline-offset: 0.18em;
  text-decoration-color: var(--border-strong);
  transition: color 0.15s ease, text-decoration-color 0.15s ease;
}

.backlink-row a:hover {
  color: var(--accent);
  text-decoration-color: var(--link-line);
}

.backlink-row a:focus-visible {
  outline: 2px solid var(--accent);
  outline-offset: 3px;
  border-radius: 3px;
}

/* ---------- Text ---------- */
p {
  margin: 0 0 1.2rem;
  text-wrap: pretty;
}

strong, b {
  font-weight: 650;
  color: var(--ink);
}

em, i { font-style: italic; }

small {
  font-size: 0.875em;
  color: var(--muted);
}

a {
  color: var(--accent);
  text-decoration: underline;
  text-decoration-thickness: 0.075em;
  text-underline-offset: 0.18em;
  text-decoration-color: var(--link-line);
  transition: color 0.15s ease, text-decoration-color 0.15s ease;
}

a:hover {
  color: var(--accent-strong);
  text-decoration-color: currentColor;
}

a:focus-visible {
  outline: 2px solid var(--accent);
  outline-offset: 3px;
  border-radius: 3px;
}

/* ---------- Index cards ---------- */
body:not(:has(h1 + h2)) h3 + p {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(13rem, 1fr));
  gap: 0.65rem;
  margin: 1.05rem 0 0;
}

body:not(:has(h1 + h2)) h3 + p a {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 0.8rem;
  min-height: 3.35rem;
  padding: 0.85rem 1rem;
  border: 1px solid var(--border);
  border-radius: 0.7rem;
  background: var(--surface);
  box-shadow: var(--shadow-sm);
  color: var(--ink);
  font-size: 0.95rem;
  font-weight: 600;
  line-height: 1.35;
  text-decoration: none;
  transition: transform 0.18s ease, border-color 0.18s ease, box-shadow 0.18s ease, color 0.18s ease;
}

body:not(:has(h1 + h2)) h3 + p a::after {
  content: '→';
  font-family: var(--sans);
  font-weight: 400;
  color: var(--accent);
  opacity: 0.55;
  transition: transform 0.18s ease, opacity 0.18s ease;
}

body:not(:has(h1 + h2)) h3 + p a:hover {
  transform: translateY(-2px);
  border-color: var(--accent);
  color: var(--accent-strong);
  box-shadow: var(--shadow-md);
  text-decoration: none;
}

body:not(:has(h1 + h2)) h3 + p a:hover::after {
  opacity: 1;
  transform: translateX(3px);
}

/* ---------- Lists ---------- */
ul, ol {
  margin: 0 0 1.4rem;
  padding-left: 1.35rem;
}

li {
  margin: 0.35rem 0;
  padding-left: 0.2rem;
}

li::marker { color: var(--accent); }
li p { margin-bottom: 0.6rem; }

/* ---------- Mathematics ---------- */
math { font-size: 1.06em; }

math[display='block'] {
  margin: 1.55rem 0;
  padding: 0.15rem 0;
  overflow-x: auto;
  overflow-y: hidden;
}

/* ---------- Code ---------- */
code {
  font-family: var(--mono);
  font-size: 0.86em;
  color: var(--ink-soft);
  background: var(--code-bg);
  border: 1px solid var(--border);
  border-radius: 0.35rem;
  padding: 0.1em 0.38em;
}

pre {
  margin: 1.6rem 0;
  padding: 1.1rem 1.25rem;
  overflow-x: auto;
  background: var(--code-bg);
  border: 1px solid var(--border);
  border-radius: 0.75rem;
  box-shadow: var(--shadow-sm);
  line-height: 1.5;
  tab-size: 4;
}

pre code {
  display: block;
  padding: 0;
  border: 0;
  background: none;
  font-size: 0.82rem;
  color: var(--ink-soft);
  white-space: pre;
}

pre::-webkit-scrollbar { height: 8px; }
pre::-webkit-scrollbar-thumb {
  background: var(--border-strong);
  border-radius: 999px;
}

/* ---------- Media ---------- */
img {
  display: block;
  max-width: 100%;
  height: auto;
  margin: 1.8rem auto;
  border: 1px solid var(--border);
  border-radius: 0.8rem;
  background: var(--surface);
  box-shadow: var(--shadow-sm);
}

iframe {
  display: block;
  width: 100%;
  min-height: 26rem;
  margin: 2.75rem 0;
  border: 1px solid var(--border) !important;
  border-radius: 0.8rem !important;
  background: var(--surface);
  box-shadow: var(--shadow-sm);
}

/* Embedded visualizations get their own generous vertical breathing room. */
p:has(> iframe) {
  margin: clamp(2.75rem, 6vw, 4rem) 0;
}

p:has(> iframe) > iframe {
  margin-top: 0;
  margin-bottom: 0;
}

/* Visualizations get a wider column than the prose. */
body:has(h1 + h2) iframe {
  --viz-width: min(calc(100vw - 3rem), 56rem);
  width: var(--viz-width) !important;
  max-width: none;
  margin-left: 50%;
  transform: translateX(-50%);
}

/* ---------- Blocks and tables ---------- */
blockquote {
  margin: 1.6rem 0;
  padding: 0.9rem 1.2rem;
  border-left: 3px solid var(--accent);
  border-radius: 0 0.6rem 0.6rem 0;
  background: var(--surface);
  color: var(--ink-soft);
}

blockquote p:last-child { margin-bottom: 0; }

hr {
  width: 40%;
  height: 1px;
  margin: 3rem auto;
  border: 0;
  background: var(--border-strong);
}

table {
  width: 100%;
  margin: 1.6rem 0;
  border-collapse: collapse;
  font-size: 0.95rem;
}

th, td {
  padding: 0.6rem 0.75rem;
  border-bottom: 1px solid var(--border);
  text-align: left;
  vertical-align: top;
}

thead th {
  background: var(--surface-soft);
  font-weight: 650;
}

tbody tr:hover { background: var(--surface-soft); }

dl { margin: 1.5rem 0; }

dt {
  margin-top: 1rem;
  font-weight: 650;
}

dd {
  margin: 0.25rem 0 0 1.25rem;
  color: var(--ink-soft);
}

::selection {
  background: var(--accent);
  color: var(--surface);
}

/* ---------- Responsive ---------- */
@media (max-width: 620px) {
  body {
    padding-top: 2.75rem;
    font-size: 1rem;
    line-height: 1.68;
  }

  body:not(:has(h1 + h2)) h1 {
    font-size: clamp(2.6rem, 12vw, 3.2rem);
  }

  body:not(:has(h1 + h2)) h3 { margin-top: 2.35rem; }

  body:has(h1 + h2) h2:first-of-type {
    margin-bottom: 1.9rem;
    font-size: clamp(2rem, 10vw, 2.6rem);
  }

  pre { padding: 0.95rem 1rem; }
  img, iframe { border-radius: 0.65rem; }
}

@media (max-width: 520px) {
  body:not(:has(h1 + h2)) h3 + p { grid-template-columns: 1fr; }
}

/* ---------- Print ---------- */
@media print {
  :root {
    --bg: #ffffff;
    --surface: #ffffff;
    --surface-soft: #f5f5f5;
    --ink: #000000;
    --ink-soft: #222222;
    --muted: #555555;
    --border: #cccccc;
    --border-strong: #aaaaaa;
    --accent: #000000;
    --accent-strong: #000000;
    --link-line: #000000;
    --code-bg: #f5f5f5;
  }

  html { background: none; }
  body { max-width: none; padding: 0; }
  .backlink-row { display: none; }
  a { color: inherit; }
  pre, img, iframe, blockquote { break-inside: avoid; }
}

@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    transition-duration: 0.01ms !important;
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
  }
}
")]
