<!doctype html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>{{PAGE_TITLE}}</title>
  <meta name="description" content="{{PAGE_SUMMARY}}">
  <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Ctext x='50' y='72' text-anchor='middle' font-size='72'%3E{{PAGE_EMOJI}}%3C/text%3E%3C/svg%3E">
  <link rel="stylesheet" href="https://unpkg.com/highlight.js/styles/github.min.css">
  <script defer src="https://unpkg.com/alpinejs@3/dist/cdn.min.js"></script>
  <script src="https://unpkg.com/mermaid/dist/mermaid.min.js"></script>
  <script src="https://unpkg.com/highlight.js/lib/highlight.min.js"></script>
  <style>
    :root {
      --bg: #f4f1ea;
      --panel: rgba(255, 255, 255, 0.96);
      --panel-strong: #ffffff;
      --text: #22313d;
      --muted: #61717a;
      --line: #d7ddd7;
      --accent: #1f5b52;
      --accent-soft: #e6f0ec;
      --danger-soft: #fff2eb;
      --shadow: 0 22px 48px rgba(34, 49, 61, 0.09);
      --radius-lg: 22px;
      --radius-md: 16px;
    }

    * { box-sizing: border-box; }

    html {
      scroll-behavior: smooth;
    }

    body {
      margin: 0;
      color: var(--text);
      font-family: "PingFang SC", "Hiragino Sans GB", "Microsoft YaHei", sans-serif;
      background:
        radial-gradient(circle at top left, rgba(31, 91, 82, 0.14), transparent 28%),
        linear-gradient(180deg, #fbfaf7 0%, var(--bg) 100%);
    }

    a {
      color: inherit;
      text-decoration: none;
    }

    code,
    pre {
      font-family: "SFMono-Regular", Menlo, Consolas, monospace;
    }

    .page-shell {
      width: min(1320px, calc(100% - 32px));
      margin: 0 auto;
      display: grid;
      grid-template-columns: minmax(0, 1fr) 230px;
      gap: 22px;
      padding: 28px 0 72px;
    }

    .content-column {
      min-width: 0;
    }

    .hero {
      padding: 30px;
      border-radius: 28px;
      background: linear-gradient(180deg, rgba(255, 255, 255, 0.98), rgba(255, 255, 255, 0.9));
      border: 1px solid var(--line);
      box-shadow: var(--shadow);
    }

    .eyebrow {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      padding: 6px 12px;
      border-radius: 999px;
      background: var(--accent-soft);
      color: var(--accent);
      font-size: 12px;
      font-weight: 700;
      letter-spacing: 0.06em;
      text-transform: uppercase;
    }

    h1 {
      margin: 14px 0 0;
      font-size: clamp(34px, 5vw, 58px);
      line-height: 1.05;
      letter-spacing: -0.03em;
    }

    .hero-summary {
      margin: 18px 0 0;
      max-width: 840px;
      color: var(--muted);
      line-height: 1.85;
      font-size: 16px;
    }

    .hero-meta,
    .hero-actions {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
      margin-top: 20px;
    }

    .hero-meta span,
    .hero-actions button,
    .hero-actions a {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      padding: 10px 14px;
      border-radius: 999px;
      border: 1px solid var(--line);
      background: var(--panel-strong);
      color: var(--muted);
      font-size: 13px;
    }

    .hero-actions button {
      cursor: pointer;
    }

    .hero-actions .primary {
      background: var(--accent);
      color: #fff;
      border-color: var(--accent);
    }

    .section {
      margin-top: 18px;
      padding: 26px;
      border-radius: var(--radius-lg);
      background: var(--panel);
      border: 1px solid var(--line);
      box-shadow: var(--shadow);
      scroll-margin-top: 24px;
    }

    .section-header {
      display: flex;
      align-items: center;
      gap: 12px;
      margin-bottom: 16px;
    }

    .section-pill {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      min-width: 86px;
      padding: 6px 12px;
      border-radius: 999px;
      background: var(--accent-soft);
      color: var(--accent);
      font-size: 12px;
      font-weight: 700;
      letter-spacing: 0.05em;
      text-transform: uppercase;
    }

    h2 {
      margin: 0;
      font-size: 24px;
      line-height: 1.2;
    }

    h3 {
      margin: 20px 0 10px;
      font-size: 18px;
    }

    p,
    li {
      color: var(--muted);
      line-height: 1.9;
      font-size: 15px;
    }

    ul {
      margin: 12px 0 0;
      padding-left: 20px;
    }

    li + li {
      margin-top: 8px;
    }

    .summary-grid {
      display: grid;
      grid-template-columns: repeat(2, minmax(0, 1fr));
      gap: 14px;
      margin-top: 18px;
    }

    .card {
      padding: 18px;
      border-radius: var(--radius-md);
      border: 1px solid var(--line);
      background: #fff;
    }

    .card strong {
      display: block;
      margin-bottom: 8px;
      color: var(--text);
    }

    .callout {
      margin-top: 16px;
      padding: 18px;
      border-left: 4px solid var(--accent);
      border-radius: 0 var(--radius-md) var(--radius-md) 0;
      background: var(--accent-soft);
    }

    .callout.warning {
      border-left-color: #d97706;
      background: var(--danger-soft);
    }

    table {
      width: 100%;
      border-collapse: collapse;
      overflow: hidden;
      border-radius: var(--radius-md);
      border: 1px solid var(--line);
      margin-top: 16px;
      background: #fff;
    }

    th,
    td {
      padding: 12px 14px;
      text-align: left;
      border-bottom: 1px solid #ebefea;
      font-size: 14px;
    }

    th {
      background: #f8faf8;
      color: var(--text);
    }

    tr:last-child td {
      border-bottom: 0;
    }

    .mermaid-box,
    pre {
      margin-top: 16px;
      overflow-x: auto;
      padding: 16px;
      border-radius: var(--radius-md);
      background: #fbfcfb;
      border: 1px solid var(--line);
    }

    pre code {
      font-size: 13px;
    }

    .appendix-toggle {
      margin-left: auto;
      padding: 8px 12px;
      border-radius: 999px;
      border: 1px solid var(--line);
      background: #fff;
      color: var(--accent);
      cursor: pointer;
      font-size: 13px;
    }

    .footer {
      margin-top: 18px;
      padding: 20px 8px 0;
      color: #7c8a91;
      font-size: 13px;
    }

    .outline {
      position: sticky;
      top: 20px;
      align-self: start;
      padding: 18px;
      border-radius: 22px;
      border: 1px solid var(--line);
      background: rgba(255, 255, 255, 0.82);
      backdrop-filter: blur(12px);
      box-shadow: var(--shadow);
    }

    .outline h4 {
      margin: 0 0 12px;
      font-size: 12px;
      color: #84929a;
      letter-spacing: 0.08em;
      text-transform: uppercase;
    }

    .outline nav {
      display: flex;
      flex-direction: column;
      gap: 6px;
    }

    .outline-link {
      padding: 8px 10px;
      border-radius: 10px;
      color: var(--muted);
      font-size: 14px;
      transition: background 140ms ease, color 140ms ease;
    }

    .outline-link.sub {
      padding-left: 20px;
      font-size: 13px;
    }

    .outline-link.active {
      background: var(--accent-soft);
      color: var(--accent);
      font-weight: 700;
    }

    @media (max-width: 1100px) {
      .page-shell {
        grid-template-columns: 1fr;
      }

      .outline {
        display: none;
      }
    }

    @media (max-width: 720px) {
      .page-shell {
        width: min(100% - 20px, 100%);
        padding-top: 18px;
      }

      .hero,
      .section {
        padding: 20px;
      }

      .summary-grid {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>
  <div class="page-shell">
    <main class="content-column">
      <header class="hero">
        <span class="eyebrow">{{PAGE_CATEGORY}}</span>
        <h1>{{PAGE_TITLE}}</h1>
        <p class="hero-summary">{{PAGE_SUMMARY}}</p>
        <div class="hero-meta">
          <span>{{PAGE_EMOJI}} {{PUBLISHED_AT}}</span>
          <span>/p/{{PAGE_SLUG}}</span>
        </div>
        <div class="hero-actions">
          <button class="primary" type="button" onclick="pageActions.share()">Share</button>
          <button type="button" onclick="pageActions.copyHTML()">Copy HTML</button>
        </div>
      </header>

      <section id="summary" class="section">
        <div class="section-header">
          <span class="section-pill">Summary</span>
          <h2>Executive Summary</h2>
        </div>
        <p>
          Replace this section with the one-screen answer: what the page concludes, why it matters,
          and what the reader should do next.
        </p>
        <div class="summary-grid">
          <article class="card">
            <strong>Primary Conclusion</strong>
            <p>State the main conclusion in one paragraph. Keep it non-hedged and specific.</p>
          </article>
          <article class="card">
            <strong>Operational Next Step</strong>
            <p>State the immediate action implied by the analysis.</p>
          </article>
        </div>
      </section>

      <section id="context" class="section">
        <div class="section-header">
          <span class="section-pill">Context</span>
          <h2>Context and Scope</h2>
        </div>
        <p>
          Explain what was analyzed, the boundary of the page, and any assumptions the reader
          must know before reading the rest.
        </p>
        <div class="callout">
          <p><strong>Template note:</strong> This shell is designed for publishable deep-dive pages, not apps or dashboards.</p>
        </div>
      </section>

      <section id="architecture" class="section">
        <div class="section-header">
          <span class="section-pill">Flow</span>
          <h2>System, Flow, or Method</h2>
        </div>
        <p>
          Use this section for a protocol diagram, workflow explanation, or method statement.
        </p>
        <div class="mermaid-box">
<pre class="mermaid">flowchart LR
    A[Input Material] --> B[Agent Analysis]
    B --> C[Structured Findings]
    C --> D[Static HTML Page]</pre>
        </div>
      </section>

      <section id="findings" class="section">
        <div class="section-header">
          <span class="section-pill">Findings</span>
          <h2>Key Findings</h2>
        </div>
        <p>
          Replace these placeholders with the 3 to 6 findings that support the conclusion.
        </p>
        <h3>Finding 1</h3>
        <p>Write one finding per subsection. Use evidence, not slogans.</p>
        <h3>Finding 2</h3>
        <p>Add supporting tables or code only where they remove ambiguity.</p>
        <table>
          <thead>
            <tr>
              <th>Dimension</th>
              <th>Current State</th>
              <th>Implication</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td>Signal</td>
              <td>Replace with real evidence</td>
              <td>Explain why it matters</td>
            </tr>
            <tr>
              <td>Risk</td>
              <td>Replace with real constraint</td>
              <td>Explain mitigation or tradeoff</td>
            </tr>
          </tbody>
        </table>
      </section>

      <section id="evidence" class="section">
        <div class="section-header">
          <span class="section-pill">Evidence</span>
          <h2>Evidence Snippets</h2>
        </div>
        <p>
          Keep this section only if source code, SQL, config, or formulas materially help the reader.
        </p>
<pre><code class="language-bash"># Replace this with a real command, snippet, or formula.
python3 scripts/scaffold_page.py \
  --output-root public/pages \
  --slug example-page \
  --title "Example Page" \
  --summary "Replace with real summary."</code></pre>
        <div class="callout warning">
          <p><strong>Warning:</strong> Delete all placeholder snippets before publishing.</p>
        </div>
      </section>

      <section id="appendix" class="section" x-data="{ open: false }">
        <div class="section-header">
          <span class="section-pill">Appendix</span>
          <h2>Appendix</h2>
          <button class="appendix-toggle" type="button" @click="open = !open" x-text="open ? 'Collapse' : 'Expand'">Expand</button>
        </div>
        <div x-show="open" x-transition>
          <p>
            Move supporting references, raw rules, file lists, and extended notes here.
          </p>
        </div>
      </section>

      <footer class="footer">
        Generated from <code>$deep-dive-page-skill</code>. Replace placeholder copy before publishing.
      </footer>
    </main>

    <aside class="outline">
      <h4>Outline</h4>
      <nav id="outline">
        <a href="#summary" class="outline-link active">Executive Summary</a>
        <a href="#context" class="outline-link">Context and Scope</a>
        <a href="#architecture" class="outline-link">System or Method</a>
        <a href="#findings" class="outline-link">Key Findings</a>
        <a href="#evidence" class="outline-link">Evidence Snippets</a>
        <a href="#appendix" class="outline-link">Appendix</a>
      </nav>
    </aside>
  </div>

  <script>
    (function () {
      const links = Array.from(document.querySelectorAll('#outline .outline-link'));
      const sections = links
        .map((link) => document.getElementById(link.getAttribute('href').slice(1)))
        .filter(Boolean);

      if (!links.length || !sections.length) {
        return;
      }

      const observer = new IntersectionObserver((entries) => {
        for (const entry of entries) {
          if (!entry.isIntersecting) {
            continue;
          }
          links.forEach((link) => link.classList.remove('active'));
          const active = document.querySelector('#outline a[href="#' + entry.target.id + '"]');
          if (active) {
            active.classList.add('active');
          }
        }
      }, { rootMargin: '-15% 0px -68% 0px' });

      sections.forEach((section) => observer.observe(section));
    })();
  </script>

  <script>
    document.addEventListener('DOMContentLoaded', () => {
      if (window.hljs) {
        document.querySelectorAll('pre code').forEach((el) => window.hljs.highlightElement(el));
      }
      if (window.mermaid) {
        window.mermaid.initialize({
          startOnLoad: true,
          theme: 'base',
          securityLevel: 'loose',
          themeVariables: {
            fontFamily: '"PingFang SC", "Hiragino Sans GB", sans-serif',
            primaryColor: '#eef7f3',
            primaryBorderColor: '#1f5b52',
            primaryTextColor: '#22313d',
            lineColor: '#8f9aa0'
          }
        });
      }
    });
  </script>

  <script>
    window.pageActions = {
      async share() {
        const url = location.href;
        const title = document.title;
        if (navigator.share) {
          try {
            await navigator.share({ title, url });
            return;
          } catch (error) {
            if (error && error.name === 'AbortError') {
              return;
            }
          }
        }
        try {
          await navigator.clipboard.writeText(url);
          this.toast('Link copied');
        } catch (error) {
          this.toast('Copy failed');
        }
      },
      async copyHTML() {
        try {
          await navigator.clipboard.writeText(document.documentElement.outerHTML);
          this.toast('HTML copied');
        } catch (error) {
          this.toast('Copy failed');
        }
      },
      toast(message) {
        const el = document.createElement('div');
        el.textContent = message;
        el.style.position = 'fixed';
        el.style.bottom = '24px';
        el.style.left = '50%';
        el.style.transform = 'translateX(-50%)';
        el.style.padding = '10px 14px';
        el.style.borderRadius = '999px';
        el.style.background = '#22313d';
        el.style.color = '#fff';
        el.style.fontSize = '13px';
        el.style.boxShadow = '0 14px 30px rgba(34, 49, 61, 0.18)';
        el.style.zIndex = '2000';
        document.body.appendChild(el);
        setTimeout(() => el.remove(), 1600);
      }
    };
  </script>
</body>
</html>
