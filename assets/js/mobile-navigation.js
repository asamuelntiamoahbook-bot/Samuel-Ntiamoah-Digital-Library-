/* Shared, lightweight mobile navigation for the Samuel Ntiamoah Digital Library. */
(() => {
  "use strict";

  const path = (window.location.pathname.split("/").pop() || "index.html").toLowerCase();
  const navItems = [
    { id: "home", label: "Home", href: "index.html#home", paths: ["index.html"], icon: '<path d="m3 10 9-7 9 7v10a1 1 0 0 1-1 1h-5v-6h-6v6H4a1 1 0 0 1-1-1z"/>' },
    { id: "books", label: "Books", href: "index.html#library", paths: ["power-of-human-attraction.html","the-woman-of-you.html","life-in-numbers.html","behind-the-hours-of-darkness.html","ant-of-life.html","the-mind-of-the-living.html","the-battle-of-if.html","purchase.html"], icon: '<path d="M4 4.5A2.5 2.5 0 0 1 6.5 2H20v17H6.5A2.5 2.5 0 0 0 4 21.5z"/><path d="M4 4.5v17M8 6h8M8 10h8"/>' },
    { id: "read", label: "Read", href: "reading-room.html", paths: ["reading-room.html","reader.html","woman-reader.html","life-in-numbers-reader.html"], icon: '<path d="M4 5.5A2.5 2.5 0 0 1 6.5 3H20v16H6.5A2.5 2.5 0 0 0 4 21.5z"/><path d="M4 5.5v16M8 7h8M8 11h8M8 15h5"/>' },
    { id: "account", label: "Account", href: "reader-account.html", paths: ["reader-account.html"], icon: '<circle cx="12" cy="8" r="3.5"/><path d="M4.5 21a7.5 7.5 0 0 1 15 0"/>' },
    { id: "author", label: "Author", href: "author.html", paths: ["author.html"], icon: '<circle cx="12" cy="12" r="9"/><path d="M8 15.5c1.1-1 2.4-1.5 4-1.5s2.9.5 4 1.5M9 9h.01M15 9h.01"/>' }
  ];

  function icon(markup) {
    return '<svg viewBox="0 0 24 24" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">' + markup + '</svg>';
  }

  function currentSection() {
    if (path === "index.html" || path === "") {
      if (window.location.hash === "#library" || window.location.hash === "#saved") return "books";
      if (window.location.hash === "#author") return "author";
      return "home";
    }
    const item = navItems.find(entry => entry.paths.includes(path));
    return item ? item.id : "";
  }

  function addBottomNavigation() {
    if (document.querySelector(".sn-mobile-nav")) return;
    const nav = document.createElement("nav");
    nav.className = "sn-mobile-nav";
    nav.setAttribute("aria-label", "Quick navigation");
    const active = currentSection();

    navItems.forEach(item => {
      const a = document.createElement("a");
      a.className = "sn-mobile-nav__item";
      a.dataset.navId = item.id;
      a.href = item.href;
      a.innerHTML = icon(item.icon) + '<span></span>';
      a.querySelector("span").textContent = item.label;
      if (item.id === active) {
        a.classList.add("is-active");
        a.setAttribute("aria-current", "page");
      }
      nav.appendChild(a);
    });

    document.body.appendChild(nav);
    document.body.classList.add("has-sn-mobile-nav");
  }

  function syncActiveNavigation() {
    const nav = document.querySelector(".sn-mobile-nav");
    if (!nav) return;
    const active = currentSection();
    nav.querySelectorAll("[data-nav-id]").forEach(link => {
      const isActive = link.dataset.navId === active;
      link.classList.toggle("is-active", isActive);
      if (isActive) link.setAttribute("aria-current", "page");
      else link.removeAttribute("aria-current");
    });
  }

  function closeMenu(nav, button) {
    nav.classList.remove("sn-open");
    nav.classList.remove("open");
    button.setAttribute("aria-expanded", "false");
    button.setAttribute("aria-label", "Open navigation menu");
    button.textContent = "☰";
  }

  function wireMenu(nav, host, button, existingHomeMenu) {
    if (!nav || !host || !button) return;
    nav.classList.add("sn-responsive-menu");
    if (!nav.id) nav.id = "snSiteNavigation";
    button.setAttribute("aria-controls", nav.id);
    button.setAttribute("aria-expanded", "false");
    button.setAttribute("aria-label", "Open navigation menu");

    button.addEventListener("click", () => {
      // The homepage already has its own menu toggle; the other pages use this handler.
      if (existingHomeMenu) {
        window.setTimeout(() => {
          const isOpen = nav.classList.contains("open");
          button.setAttribute("aria-expanded", String(isOpen));
          button.setAttribute("aria-label", isOpen ? "Close navigation menu" : "Open navigation menu");
        }, 0);
        return;
      }
      const isOpen = nav.classList.toggle("sn-open");
      button.setAttribute("aria-expanded", String(isOpen));
      button.setAttribute("aria-label", isOpen ? "Close navigation menu" : "Open navigation menu");
      button.textContent = isOpen ? "×" : "☰";
    });

    nav.querySelectorAll("a").forEach(a => a.addEventListener("click", () => closeMenu(nav, button)));
    document.addEventListener("keydown", event => {
      if (event.key === "Escape") closeMenu(nav, button);
    });
    document.addEventListener("click", event => {
      if (!nav.classList.contains("sn-open") && !nav.classList.contains("open")) return;
      if (!nav.contains(event.target) && !button.contains(event.target)) closeMenu(nav, button);
    });
  }

  function enhanceTopNavigation() {
    // Homepage: preserve its existing menu and only improve accessibility state.
    const homeNav = document.getElementById("navLinks");
    const homeButton = document.getElementById("menuBtn");
    if (homeNav && homeButton) {
      wireMenu(homeNav, homeButton.parentElement, homeButton, true);
      return;
    }

    // Reading Room and book reader use a compact top header.
    const nav = document.querySelector(".topbar .navlinks, .topinner .toplinks");
    if (!nav) return;
    const host = nav.parentElement;
    let button = host.querySelector(".sn-menu-toggle");
    if (!button) {
      button = document.createElement("button");
      button.type = "button";
      button.className = "sn-menu-toggle";
      button.textContent = "☰";
      host.appendChild(button);
    }
    wireMenu(nav, host, button, false);
  }

  function init() {
    enhanceTopNavigation();
    addBottomNavigation();
    syncActiveNavigation();
    window.addEventListener("hashchange", syncActiveNavigation);
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init, { once: true });
  } else {
    init();
  }
})();
