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
