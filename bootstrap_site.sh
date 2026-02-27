#!/usr/bin/env bash
set -euo pipefail
mkdir -p i18n assets

cat > index.html <<'HTML'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Weymouth Advisory — Venture Architecture</title>
  <meta name="description" content="Build a sellable wedge—fast. Venture architecture, system design, moat loops, and build-ready specs." />
  <link rel="stylesheet" href="./styles.css" />
</head>
<body>
  <header class="container header">
    <div class="brand">
      <div class="logo" aria-hidden="true">WA</div>
      <div class="brandtext">
        <div class="name">Weymouth Advisory</div>
        <div class="tag" data-i18n="header.tag">Venture architecture • moat design • build-ready specs</div>
      </div>
    </div>
    <nav class="nav">
      <a href="#offers" data-i18n="nav.offers">Offers</a>
      <a href="#samples" data-i18n="nav.samples">Samples</a>
      <a href="#how" d="nav.how">How it works</a>
      <a href="#faq" data-i18n="nav.faq">FAQ</a>
      <a class="btn btn-small" href="#book" data-i18n="nav.book">Book</a>
      <div class="lang" aria-label="Language selector">
        <button class="langbtn" id="langEN" type="button">EN</button>
        <button class="langbtn" id="langES" type="button">ES</button>
      </div>
    </nav>
  </header>

  <main>
    <section class="hero container">
      <div class="hero-left">
        <h1 data-i18n="hero.title">Build a sellable wedge—fast.</h1>
        <p class="lead" data-i18n="hero.lead">
          I help founders and operators turn ambitious ideas into <strong>build-ready blueprints</strong>: the wedge, the system architecture,
          the moat loops, and a practical execution plan—so your builders can ship without thrash.
        </p>
        <div class="cta-row">
          <a class="btn" href="#book" data-i18n="hero.ctaPrimary">Book a $250 Reality Call</a>
          <a class="btn btn-ghost" href="#offers" data-i18n="hctaSecondary">See deliverables</a>
        </div>
        <p class="subtle" data-i18n="hero.subtle">
          Calm, concrete, and bounded. No hype. No guarantees—just clear outputs and decision support.
        </p>
      </div>

      <div class="hero-right">
        <div class="card">
          <div class="card-title" data-i18n="hero.bestForTitle">Best for</div>
          <ul class="checklist">
            <li data-i18n="hero.bestFor1">“We’re about to hire devs—what should we build?”</li>
            <li data-i18n="hero.bestFor2">“We want to branch out, but need the wedge + plan.”</li>
            <li data-i18n="hero.bestFor3">“We need specs vendors can quote.”</li>
            <li data-i18n="hero.bestFor4">“We need a moat, not just features.”</li>
          </ul>
          <div class="card-foot">
            <a class="link" href="#offers" data-i18n="hero.bestForLink">What you get →</a>
          </div>
        </div>
      </div>
    </section>

    <section class="container stri2 data-i18n="offers.title">Offers</h2>
      <p class="muted" data-i18n="offers.subtitle">Everything is productized into short phases with tangible deliverables.</p>

      <div class="grid3">
        <div class="card">
          <div class="pill" data-i18n="offers.step1Pill">Step 1</div>
          <h3 data-i18n="offers.step1Title">Reality Call</h3>
          <div class="price" data-i18n="offers.step1Price">$250</div>
          <p class="muted" data-i18n="offers.step1Desc">60 minutes. A focused diagnostic before you spend.</p>
          <ul class="bullets">
            <li data-i18n="offers.step1Bullet1">1-page Reality Map (goal, constraints, unknowns)</li>
            <li data-i18n="offers.step1Bullet2">3 wedge options (fast / premium / boring-profitable)</li>
            <li data-i18n="offers.step1Bullet3">Decision list (next 5 moves)</li>
          </ul>
          <div class="deliver">
            <div class="deliver-title" data-i18n="deliver.title">Delivery</div>
            <div class="muted" data-i18n="deliver.call">1-page PDF within 24 hours + short follow-up email.</div>
          </div>
          <a class="btn btn-small" href="#book" data-i18n="offers.step1Cta">Book</a>
        </div>

        <div class="card">
          <div class="pill" data-i18n="offers.step2Pill">Step 2</div>
          <h3 data-i18n="offers.step2Title">Wedge Blueprint</h3>
          <div class="price" data-i18n="offers.step2Price">$1,500</div>
          <p class="muted" data-i18n="offers.step2Desc">7 days. Your idea becomes a buildable plan.</p>
          <ul class="bullets">
            <li data-i18n="offers.step2Bullet1">Wedge spec (buyer, offer, MVP scope, success metrics)</li>
            <li data-i18n="offers.step2Bullet2">System architecture map (modules, interfaces, build/buy)</li>
            <li data-i18n="offers.step2Bullet3">Moat loops + weekly metrics</li>
            <li data-i18n="offers.step2Bullet4">Risk register + mitigations</li>
            <li data-i18n="offers.step2Bullet5">90-day plan + budget ranges</li>
          </ul>
          <div class="deliver">
            <div class="deliver-title" data-i18n="deliver.title">Delivery</div>
            <div class="muted" data-i18n="deliver.blueprint">PDF pack (8–12 pages) + 60-min readout call. Optional recorded recap.</div>
          </div>
          <a class="btn btn-small btn-ghost" href="#book" data-i18n="offers.step2Cta">Request</a>
        </div>

        <div class="card">
          <div class="pill" data-i18n="offers.step3Pill">Step 3</div>
          <h3 data-i18n="offers.step3Title">Build Pack</h3>
          <div class="price" data-i18n="offers.step3Price">$7,500+</div>
          <p class="muted" data-i18n="offers.step3Desc">2–3 weeks. Vendor-ready specs and an execution path.</p>
          <ul class="bullets">
            <li data-i18n="offers.step3Bullet1">Implementation brief + acceptance tests</li>
            <li data-i18n="offers.step3Bullet2">RFQ package + quote rubric</li>
            <li data-i18n="offers.step3Bullet3">Unit economics v1 + pricing l</li>
            <li data-i18n="offers.step3Bullet4">Pilot plan (who/where/what success looks like)</li>
          </ul>
          <div class="deliver">
            <div class="deliver-title" data-i18n="deliver.title">Delivery</div>
            <div class="muted" data-i18n="deliver.buildpack">Vendor-ready PDF + editable docs + 60-min handoff call.</div>
          </div>
          <a class="btn btn-small btn-ghost" href="#book" data-i18n="offers.step3Cta">Request</a>
        </div>
      </div>

      <div class="note" data-i18n="offers.note">
        <strong>Optional:</strong> Execution Oversight (retainer). I steer decisions, scope, and QA gates. I’m not a dev shop and I don’t do daily PM.
      </div>

      <div class="note" id="enterprise">
        <strong data-i18n="ent.title">Enterprise / Executive option:</strong>
        <span data-i18n="ent.body">
          For operators who want an ongoing decision partner: weekly decision memos, scope control, vendor coordination, and QA gates.
          Ths advisory + oversight—not staff augmentation.
        </span>
        <div style="margin-top:10px">
          <span class="muted" data-i18n="ent.price">Typical retainer: $7,500–$25,000/mo (scope dependent).</span>
        </div>
      </div>
    </section>

    <section class="container" id="samples">
      <h2 data-i18n="samples.title">Sample deliverables (redacted)</h2>
      <p class="muted" data-i18n="samples.subtitle">
        These examples show format and rigor—not the full playbook. Client details removed.
      </p>
      <div class="grid2">
        <div class="card">
          <h3 data-i18n="samples.s1t">Reality Map (1 page)</h3>
          <p class="muted" data-i18n="samples.s1d">A one-page decision document delivered after the call.</p>
          <a class="btn btn-small btn-ghost" href="./assets/Sample_Reality_Map_Redacted.pdf" target="_blank" rel="noopener" data-i18n="samples.view">View PDF</a>
        </div>
        <div class="card">
          <h3 data-i18n="samples.s2t">Concept Board ()</h3>
          <p class="muted" data-i18n="samples.s2d">Wedge + system map + moat loops + constraints on one page.</p>
          <a class="btn btn-small btn-ghost" href="./assets/Sample_Concept_Board_Redacted.pdf" target="_blank" rel="noopener" data-i18n="samples.view">View PDF</a>
        </div>
        <div class="card">
          <h3 data-i18n="samples.s3t">Risk Register (excerpt)</h3>
          <p class="muted" data-i18n="samples.s3d">A practical list of what breaks first—and how we mitigate it.</p>
          <a class="btn btn-small btn-ghost" href="./assets/Sample_Risk_Register_Redacted.pdf" target="_blank" rel="noopener" data-i18n="samples.view">View PDF</a>
        </div>
        <div class="card">
          <h3 data-i18n="samples.ndaT">Mutual NDA (template)</h3>
          <p class="muted" data-i18n="samples.ndaD">If you need to share sensitive details, request an NDA before the call.</p>
          <a class="btn btn-small" href="./assets/Weymouth_Advisory_Mutual_NDA_Template.pdf" target="_blank" l="noopener" data-i18n="samples.downloadNda">Download NDA</a>
        </div>
      </div>
    </section>

    <section class="container" id="how">
      <h2 data-i18n="how.title">How it works</h2>
      <div class="grid2">
        <div class="card"><h3 data-i18n="how.h1">1) Clarify the wedge</h3><p class="muted" data-i18n="how.p1">Define the sellable first version, not the perfect final product.</p></div>
        <div class="card"><h3 data-i18n="how.h2">2) Architect the system</h3><p class="muted" data-i18n="how.p2">Modules, interfaces, and constraints—so builders can execute cleanly.</p></div>
        <div class="card"><h3 data-i18n="how.h3">3) Design the moat loops</h3><p class="muted" data-i18n="how.p3">How the business compounds: distribution, data, standards, ecosystem.</p></div>
        <div class="card"><h3 data-i18n="how.h4">4) Ship a practical plan</h3><p class="muted" data-i18n="how.p4">A 90-day roadmap + vendor-quotable specs so execution is inevitable.</p></div>
      </div>
    </section>

  <section class="container" id="faq">
      <h2 data-i18n="faq.title">FAQ</h2>
      <details><summary data-i18n="faq.q1">Do you code?</summary><p data-i18n="faq.a1">No. I produce architecture, specs, and decision clarity so your builders can execute without thrash.</p></details>
      <details><summary data-i18n="faq.q2">Are you an “AI consultant”?</summary><p data-i18n="faq.a2">I use AI as a tool, but the service is venture architecture: wedge, system design, moat loops, and execution planning.</p></details>
      <details><summary data-i18n="faq.q3">Who is a good fit?</summary><p data-i18n="faq.a3">Busy operators and founders who want to branch out, validate a concept, or build a new product line without wasting months in confusion.</p></details>
      <details><summary data-i18n="faq.q4">Do you take equity?</summary><p data-i18n="faq.a4">Rarely. Only when I’m deeply involved in execution and the scope is clear. Most engagements are fixed-price deliverables.</p></details>
      <details><summary dat="faq.q5">Can we speak under NDA?</summary><p data-i18n="faq.a5">Yes. Use the Mutual NDA template in the Samples section, or request a signed version before the call.</p></details>
    </section>

    <section class="container" id="book">
      <h2 data-i18n="book.title">Book & pay</h2>
      <p class="muted" data-i18n="book.subtitle">Use the buttons below (Stripe + Calendly). If you prefer, start with a message via chat.</p>
      <div class="grid2">
        <div class="card">
          <h3 data-i18n="book.payTitle">Pay (Stripe Payment Link)</h3>
          <p class="muted" data-i18n="book.payDesc">Replace the placeholder URL in config.js.</p>
          <a class="btn" id="payLink" href="#" target="_blank" rel="noopener" data-i18n="book.payCta">Pay $250 — Reality Call</a>
          <p class="subtle" data-i18n="book.payNote">After payment, book your slot on the right.</p>
        </div>
        <div class="card">
          <h3 data-i18n="book.calTitle">Book (Calendly embed)</h3>
          <p class="muted" da-i18n="book.calDesc">Replace the Calendly URL in config.js.</p>
          <div class="calendly-inline-widget" data-url="" style="min-width:320px;height:660px;"></div>
        </div>
      </div>
    </section>

    <footer class="container footer">
      <div class="footgrid">
        <div>
          <div class="foothead">Weymouth Advisory</div>
          <div class="muted" data-i18n="footer.tag">Venture architecture • moat design • build-ready specs</div>
        </div>
        <div class="footlinks"><a href="#" id="emailLink" class="mutedlink">Email</a></div>
      </div>
      <div class="tiny muted">© <span id="year"></span> Weymouth Advisory. <span data-i18n="footer.rights">All rights reserved.</span></div>
    </footer>
  </main>

  <script src="./config.js"></script>
  <script src="https://assets.calendly.com/assets/external/widget.js" async></script>
  <script src="./main.js"></script>
</body>
</html>
HTML

cat > styles.css <<'CSS'
:root{--bg:#0b0f14;--card:#101824;--text:#e7eef8;--muted:#b6c2line:#223047;--accent:#5dd6ff;--shadow:0 10px 30px rgba(0,0,0,.35);--radius:18px;--max:1120px;--mono:ui-monospace,SFMono-Regular,Menlo,Monaco,Consolas,"Liberation Mono","Courier New",monospace;--sans:ui-sans-serif,system-ui,-apple-system,Segoe UI,Roboto,Helvetica,Arial}
*{box-sizing:border-box}html,body{height:100%}
body{margin:0;font-family:var(--sans);background:radial-gradient(1200px 600px at 20% 0%,rgba(93,214,255,.12),transparent 60%),radial-gradient(1200px 600px at 80% 0%,rgba(155,255,180,.10),transparent 55%),var(--bg);color:var(--text);line-height:1.45}
.container{max-width:var(--max);margin:0 auto;padding:24px}
.header{display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:10;backdrop-filter:blur(10px);background:rgba(11,15,20,.55);border-bottom:1px solid rgba(34,48,71,.6)}
.brand{display:flex;gap:12px;align-items:center}
.logo{width:44px;height:44px;display:grid;place-items:center;background:linear-gradient(135deg,rgba(93,214,255,.25),rgba(155,255,180,.18));border:1px solid rgba(93,214,255,.25);border-radius:12px;font-weight:800}
.name{font-weight:800}.tag{font-size:13px;color:var(--muted)}
.nav{display:flex;gap:18px;align-items:center;flex-wrap:wrap;justify-content:flex-end}
.nav a{text-decoration:none;color:var(--muted)}.nav a:hover{color:var(--text)}
.lang{display:flex;gap:6px;margin-left:6px}
.langbtn{font-family:var(--mono);font-size:12px;padding:8px 10px;border-radius:12px;border:1px solid rgba(34,48,71,.9);background:rgba(16,24,36,.55);color:var(--muted);cursor:pointer}
.langbtn.active{color:var(--text);border-color:rgba(93,214,255,.35);background:rgba(93,214,255,.08)}
.btn{display:inline-block;padding:12px 16px;border-radius:14px;background:linear-gradient(135deg,rgba(93,214,255,.22),rgba(155,255,180,.18));border:1px solid rgba(93,214,255,.28);text-decoration:none;box-shadow:var(--shadow);font-weight:700}
.btn:hover{transform:translateY(-1px)}.btn:active{transform:translateY(0)}
.btn-small{padding:10px 12px;border-radius:12px;font-size:14px}
.btn-ghost{background:transparent;border:1px solid rgba(34,48,71,.9);box-shadow:none;color:var(--text)}
.hero{display:grid;grid-template-columns:1.15fr .85fr;gap:24px;padding-top:32px}
h1{font-size:46px;line-height:1.08;margin:0 0 14px}
.lead{font-size:18px;color:var(--muted);margin:0 0 18px}
.cta-row{display:flex;gap:12px;flex-wrap:wrap}
.subtle{color:var(--muted);font-size:13px;margin-top:14px}
.card{background:linear-gradient(180deg,rgba(16,24,36,.95),rgba(16,24,36,.75));border:1px solid rgba(34,48,71,.85);border-radius:var(--radius);padding:18px;box-shadow:var(--shadow)}
.card-title{font-weight:800;margin-bottom:10px}
.checklist{margin:0;padding-left:18px;color:var(--muted)}
.card-foot{margin-top:12px}
.link{color:var(--accent);text-decoration:none}.link:hover{text-decoration:underline}
h2{font-size:28px;margin:0 0 10px}
.muted{color:var(--muted)}
.grid3{display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin-top:14px}
.grid2{display:grid;grid-template-columns:repeat(2,1fr);gap:16px;margin-top:14px}
.pill{display:inline-block;font-size:12px;padding:4px 10px;border-radius:999px;border:1px solid rgba(34,48,71,.85);color:var(--muted);margin-bottom:10px}
h3{margin:4px 0 8px}
.price{font-size:22px;font-weight:900;margin:8px 0 6px}
.bullets{margin:0;padding-left:18px;color:var(--muted)}
.note{margin-top:16px;padding:14px 16px;border-radius:var(--radius);border:1px dashed rgba(34,48,71,.85);color:var(--muted)}
.deliver{margin:12px 0;padding:10px 12px;border-radius:14px;border:1px solid rgba(34,48,71,.85);background:rgba(16,24,36,.55)}
.deliver-title{font-weight:800;font-size:12px;margin-bottom:6px;color:var(--text)}
details{border:1px solid rgba(34,48,71,.85);border-radius:14px;padding:12px 14px;background:rgba(16,24,36,.65);margin-bottom:10px}
summary{cursor:pointer;font-weight:800}summary::-webkit-details-marker{display:none}
footer{margin-top:34px;padding-bottom:38px}
.footgrid{display:flex;align-items:flex-start;justify-content:space-between;gap:14px;flex-wrap:wrap}
.foothead{font-weight:900}.footlinks{display:flex;gap:14px}
.mutedlink{color:var(--muted);text-decoration:none}.mutedlink:hover{color:var(--text)}
.tiny{font-size:12px;margin-top:10px}
@media (max-width:920px){.hero{grid-template-columns:1fr}.grid3{grid-template-columns:1fr}.grid2{grid-template-columns:1fr}h1{font-size:38px}}
CSS

cat > config.js <<'JS'
window.WA_CONFIG = {
  STRIPE_PAYMENT_LINK: "https://buy.stripe.com/REPLACE_ME",
  CALENDLY_URL: "https://calendly.com/REPLACE_ME/reality-call",
  CRISP_WEBSITE_ID: "",
  CONTACT_EMAIL: "you@example.com",
  DEFAULT_LANG: "en"
};
JS

cat > main.js <<'JS'
(function () {
  const cfg = window.WA_CONFIG || {};
  const DEFAULT_LANG = (cfg.DEFAULT_LANG || "en").toLowerCase();
  const yearEl = document.getElementById("year");
  if (yearEl) yearEl.textContent = String(new Date().getFullYear());

  const emailLink = document.getElementById("emailLink");
  if (emailLink) {
    const email = cfg.CONTACT_EMAIL || "you@example.com";
    emailLink.href = `mailto:${email}`;
    emailLink.textContent = email;
  }

  const pay = document.getElementById("payLink");
  if (pay && cfg.STRIPE_PAYMENT_LINK && !cfg.STRIPE_PAYMENT_LINK.includes("REPLACE_ME")) {
    pay.href = cfg.STRIPE_PAYMENT_LINK;
  }

  const cal = document.querySelector(".calendly-inline-widget");
  if (cal && cfg.CALENDLY_URL && !cfg.CALENDLY_URL.includes("REPLACE_ME")) {
    cal.setAttribute("data-url", cfg.CALENDLY_URL);
  }

  if (cfg.CRISP_WEBSITE_ID && cfg.CRISP_WEBSITE_ID.trim().length > 0) {
    window.$crisp = [];
    window.CRISP_WEBSITE_ID = cfg.CRISP_WEBSITE_ID.trim();
    (function () {
      var d = document;
      var s = d.createElement("script");
      s.src = "https://client.crisp.chat/l.js";
      s.async = 1;
      d.getElementsByTagName("head")[0].appendChild(s);
    })();
  }

  const enBtn = document.getElementById("langEN");
  const esBtn = document.getElementById("langES");

  function setBtnState(lang) {
    if (enBtn) enBtn.classList.toggle("active", lang === "en");
    if (esBtn) esBtn.classList.toggle("active", lang === "es");
    document.documentElement.lang = lang;
  }

  function getSavedLang() {
    try { return localStorage.getItem("wa_lang"); } catch { return null; }
  }
  function saveLang(lang) {
    try { localStorage.setItem("wa_lang", lang); } catch {}
  }
  async function loadDict(lang) {
    const res = await fetch(`./i18n/${lang}.json`, { cache: "no-store" });
    if (!res.ok) throw new Error("i18n load failed");
    return await res.json();
  }
  function getPath(obj, path) {
    return path.split(".").reduce((acc, k) => (acc && acc[k] != null ? acc[k] : null), obj);
  }
  function applyDict(dict) {
    document.querySelectorAll("[data-i18n]").forEach((el) => {
      const key = el.getAttribute("data-i18n");
      const val = getPath(dict, key);
      if (val == null) return;
      el.innerHTML = val;
    });
  }
  async function setLang(lang) {
    lang = (lang || DEFAULT_LANG).toLowerCase() === "es" ? "es" : "en";
    setBtnState(lang);
    saveLang(lang);
    try {
      const dict = await loadDict(lang);
      applyDict(dict);
    } catch {
      const dict = await loadDict("en");
      setBtnState("en");
      applyDict(dict);
    }
  }

  if (enBtn) enBtn.addEventListener("click", () => setLang("en"));
  if (esBtn) esBtn.addEventListener("click", () => setLang("es"));

  setLang((getSavedLang() || DEFAULT_LANG).toLowerCase());
})();
JS

cat > i18n/en.json <<'JSON'
{"header":{"tag":"Venture architecture • moat design • build-ready specs"},"nav":{"offers":"Offers","samples":"Samples","how":"How it works","faq":"FAQ","book":"Book"},"hero":{"title":"Build a sellable wedge—fast.","lead":"I help founders and operators turn ambitious ideas into <strong>build-ready blueprints</strong>: the wedge, the system architecture, the moat loops, and a practical execution plan—so your builders can ship without thrash.","ctaPrimary":"Book a $250 Reality Call","ctaSecondary":"See deliverables","subtle":"Calm, concrete, and bounded. No hype. No guarantees—just clear outputs and decision support.","bestForTitle":"Best for",""“We’re about to hire devs—what should we build?”","bestFor2":"“We want to branch out, but need the wedge + plan.”","bestFor3":"“We need specs vendors can quote.”","bestFor4":"“We need a moat, not just features.”","bestForLink":"What you get →"},"offers":{"title":"Offers","subtitle":"Everything is productized into short phases with tangible deliverables.","step1Pill":"Step 1","step1Title":"Reality Call","step1Price":"$250","step1Desc":"60 minutes. A focused diagnostic before you spend.","step1Bullet1":"1-page Reality Map (goal, constraints, unknowns)","step1Bullet2":"3 wedge options (fast / premium / boring-profitable)","step1Bullet3":"Decision list (next 5 moves)","step1Cta":"Book","step2Pill":"Step 2","step2Title":"Wedge Blueprint","step2Price":"$1,500","step2Desc":"7 days. Your idea becomes a buildable plan.","step2Bullet1":"Wedge spec (buyer, offer, MVP scope, success metrics)","step2Bullet2":"System architecture map (modules, interfaces, build/buy)","step2Bullet3":"Moat loops + wellet4":"Risk register + mitigations","step2Bullet5":"90-day plan + budget ranges","step2Cta":"Request","step3Pill":"Step 3","step3Title":"Build Pack","step3Price":"$7,500+","step3Desc":"2–3 weeks. Vendor-ready specs and an execution path.","step3Bullet1":"Implementation brief + acceptance tests","step3Bullet2":"RFQ package + quote rubric","step3Bullet3":"Unit economics v1 + pricing model","step3Bullet4":"Pilot plan (who/where/what success looks like)","step3Cta":"Request","note":"<strong>Optional:</strong> Execution Oversight (retainer). I steer decisions, scope, and QA gates. I’m not a dev shop and I don’t do daily PM."},"deliver":{"title":"Delivery","call":"1-page PDF within 24 hours + short follow-up email.","blueprint":"PDF pack (8–12 pages) + 60-min readout call. Optional recorded recap.","buildpack":"Vendor-ready PDF + editable docs + 60-min handoff call."},"ent":{"title":"Enterprise / Executive option:","body":"For operators who want an ongoing decision partner: weekly decision memos, scope cvendor coordination, and QA gates. This is advisory + oversight—not staff augmentation.","price":"Typical retainer: $7,500–$25,000/mo (scope dependent)."},"samples":{"title":"Sample deliverables (redacted)","subtitle":"These examples show format and rigor—not the full playbook. Client details removed.","s1t":"Reality Map (1 page)","s1d":"A one-page decision document delivered after the call.","s2t":"Concept Board (1 page)","s2d":"Wedge + system map + moat loops + constraints on one page.","s3t":"Risk Register (excerpt)","s3d":"A practical list of what breaks first—and how we mitigate it.","view":"View PDF","ndaT":"Mutual NDA (template)","ndaD":"If you need to share sensitive details, request an NDA before the call.","downloadNda":"Download NDA"},"how":{"title":"How it works","h1":"1) Clarify the wedge","p1":"Define the sellable first version, not the perfect final product.","h2":"2) Architect the system","p2":"Modules, interfaces, and constraints—so builders can execute cleanly.","h3":"3) Design tops","p3":"How the business compounds: distribution, data, standards, ecosystem.","h4":"4) Ship a practical plan","p4":"A 90-day roadmap + vendor-quotable specs so execution is inevitable."},"faq":{"title":"FAQ","q1":"Do you code?","a1":"No. I produce architecture, specs, and decision clarity so your builders can execute without thrash.","q2":"Are you an “AI consultant”?","a2":"I use AI as a tool, but the service is venture architecture: wedge, system design, moat loops, and execution planning.","q3":"Who is a good fit?","a3":"Busy operators and founders who want to branch out, validate a concept, or build a new product line without wasting months in confusion.","q4":"Do you take equity?","a4":"Rarely. Only when I’m deeply involved in execution and the scope is clear. Most engagements are fixed-price deliverables.","q5":"Can we speak under NDA?","a5":"Yes. Use the Mutual NDA template in the Samples section, or request a signed version before the call."},"book":{"title":"Book & pay","subtitle":"Use thens below (Stripe + Calendly). If you prefer, start with a message via chat.","payTitle":"Pay (Stripe Payment Link)","payDesc":"Replace the placeholder URL in config.js.","payCta":"Pay $250 — Reality Call","payNote":"After payment, book your slot on the right.","calTitle":"Book (Calendly embed)","calDesc":"Replace the Calendly URL in config.js."},"footer":{"tag":"Venture architecture • moat design • build-ready specs","rights":"All rights reserved."}}
JSON

cat > i18n/es.json <<'JSON'
{"header":{"tag":"Arquitectura de negocios • diseño de sistemas • especificaciones listas para construir"},"nav":{"offers":"Servicios","samples":"Ejemplos","how":"Cómo funciona","faq":"Preguntas","book":"Agendar"},"hero":{"title":"Construye una cuña vendible—rápido.","lead":"Ayudo a fundadores y operadores a convertir ideas ambiciosas en <strong>planos listos para construir</strong>: la cuña, la arquitectura del sistema, los bucles de foso defensivo y un plan práctico de ejecución—para que tu equipo construaPrimary":"Reserva una llamada Reality — $250 USD","ctaSecondary":"Ver entregables","subtle":"Profesional, concreto y con límites claros. Sin exageraciones. Sin promesas—solo entregables y apoyo para decisiones.","bestForTitle":"Ideal para","bestFor1":"“Vamos a contratar desarrolladores—¿qué debemos construir?”","bestFor2":"“Quiero expandirme, pero necesito la cuña y el plan.”","bestFor3":"“Necesito especificaciones que proveedores puedan cotizar.”","bestFor4":"“Necesito un foso defensivo, no solo funcionalidades.”","bestForLink":"Qué incluye →"},"offers":{"title":"Servicios","subtitle":"Todo está productizado en fases cortas con entregables claros.","step1Pill":"Paso 1","step1Title":"Llamada Reality","step1Price":"$250 USD","step1Desc":"60 minutos. Un diagnóstico antes de invertir en grande.","step1Bullet1":"Mapa de Realidad (1 página): meta, restricciones, incógnitas","step1Bullet2":"3 opciones de cuña (rápida / premium / simple-rentable)","step1Bullet3":"Lista de decisip1Cta":"Reservar","step2Pill":"Paso 2","step2Title":"Blueprint de la Cuña","step2Price":"$1,500 USD","step2Desc":"7 días. Tu idea se convierte en un plan construible.","step2Bullet1":"Especificación de cuña (comprador, oferta, MVP, métricas)","step2Bullet2":"Mapa de arquitectura (módulos, interfaces, construir/comprar)","step2Bullet3":"Bucles de foso + métricas semanales","step2Bullet4":"Registro de riesgos + mitigaciones","step2Bullet5":"Plan de 90 días + rangos de presupuesto","step2Cta":"Solicitar","step3Pill":"Paso 3","step3Title":"Pack de Construcción","step3Price":"$7,500+ USD","step3Desc":"2–3 semanas. Especificaciones listas para proveedores.","step3Bullet1":"Brief de implementación + pruebas de aceptación","step3Bullet2":"Paquete RFQ + rúbrica de comparación de cotizaciones","step3Bullet3":"Economía unitaria v1 + modelo de precios","step3Bullet4":"Plan piloto (quién/dónde/qué significa éxito)","step3Cta":"Solicitar","note":"<strong>Opcional:</strong> Supervisión de Ejecución (isiones, control de alcance y gates de calidad. No soy una agencia de desarrollo ni hago PM diario."},"deliver":{"title":"Entrega","call":"PDF de 1 página en 24 horas + correo de seguimiento.","blueprint":"Paquete PDF (8–12 páginas) + llamada de entrega (60 min). Video recap opcional.","buildpack":"PDF para proveedores + documentos editables + llamada de handoff (60 min)."},"ent":{"title":"Opción Enterprise / Ejecutiva:","body":"Para operadores que quieren un socio continuo de decisiones: memos semanales, control de alcance, coordinación con proveedores y gates de calidad. Es consultoría + supervisión—no staff augmentation.","price":"Retainer típico: $7,500–$25,000 USD/mes (según alcance)."},"samples":{"title":"Ejemplos de entregables (redactados)","subtitle":"Estos ejemplos muestran formato y rigor—no el playbook completo. Detalles del cliente eliminados.","s1t":"Mapa de Realidad (1 página)","s1d":"Documento de decisiones de una página, entregado después de la llamada.","s2t":"Concept Board"Cuña + mapa del sistema + bucles de foso + restricciones en una página.","s3t":"Registro de Riesgos (extracto)","s3d":"Qué se rompe primero—y cómo lo mitigamos.","view":"Ver PDF","ndaT":"NDA mutuo (plantilla)","ndaD":"Si necesitas compartir información sensible, solicita un NDA antes de la llamada.","downloadNda":"Descargar NDA"},"how":{"title":"Cómo funciona","h1":"1) Aclaramos la cuña","p1":"Definimos la primera versión vendible, no el producto perfecto.","h2":"2) Arquitectura del sistema","p2":"Módulos, interfaces y restricciones—para construir con orden.","h3":"3) Diseñamos el foso","p3":"Cómo se acumula ventaja: distribución, datos, estándares, ecosistema.","h4":"4) Entregamos un plan práctico","p4":"Roadmap de 90 días + especificaciones cotizables para ejecutar."},"faq":{"title":"Preguntas frecuentes","q1":"¿Programas código?","a1":"No. Entrego arquitectura, especificaciones y claridad para que tu equipo o proveedores construyan sin perder tiempo.","q2":"¿Eres consultor de IA?",amienta, pero el servicio es arquitectura de negocio: cuña, diseño de sistemas, foso defensivo y plan de ejecución.","q3":"¿Para quién es ideal?","a3":"Operadores ocupados y fundadores que quieren expandirse, validar una idea o lanzar una nueva línea sin meses de confusión.","q4":"¿Tomas equity?","a4":"Rara vez. Solo si estoy profundamente involucrado en la ejecución y el alcance es claro. La mayoría son entregables a precio fijo.","q5":"¿Podemos hablar bajo NDA?","a5":"Sí. Usa la plantilla de NDA mutuo en la sección de Ejemplos, o solicita una versión firmada antes de la llamada."},"book":{"title":"Agenda y pago","subtitle":"Usa los botones abajo (Stripe + Calendly). Si prefieres, inicia con un mensaje por chat.","payTitle":"Pagar (Stripe Payment Link)","payDesc":"Reemplaza la URL de ejemplo en config.js.","payCta":"Pagar $250 USD — Llamada Reality","payNote":"Después del pago, agenda tu horario a la derecha.","calTitle":"Agendar (Calendly embed)","calDesc":"Reemplaza la URL de Calendly en ter":{"tag":"Arquitectura de negocios • diseño de sistemas • especificaciones listas para construir","rights":"Todos los derechos reservados."}}
JSON

echo "✅ Site files created."
echo "Next: edit config.js, add PDFs to ./assets, then run: python3 -m http.server 8080"
