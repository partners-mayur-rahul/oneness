/* ===========================================================
   Oneness — Pancha Deepam | Global theme JS
   Vanilla, no dependencies. Wires up shared behaviors.
   =========================================================== */
(function () {
  'use strict';

  // ---------- Utilities ----------
  const qs  = (s, c = document) => c.querySelector(s);
  const qsa = (s, c = document) => Array.from(c.querySelectorAll(s));

  // ---------- Reveal-on-scroll ----------
  const reveal = () => {
    const els = qsa('[data-reveal]');
    if (!('IntersectionObserver' in window) || els.length === 0) {
      els.forEach((el) => el.classList.add('is-revealed'));
      return;
    }
    const io = new IntersectionObserver((entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-revealed');
          io.unobserve(entry.target);
        }
      });
    }, { rootMargin: '0px 0px -8% 0px', threshold: 0.05 });
    els.forEach((el) => io.observe(el));
  };

  // ---------- Sticky header shadow ----------
  const headerShadow = () => {
    const header = qs('.site-header');
    if (!header) return;
    const onScroll = () => {
      header.classList.toggle('is-scrolled', window.scrollY > 8);
    };
    window.addEventListener('scroll', onScroll, { passive: true });
    onScroll();
  };

  // ---------- Init on load ----------
  document.addEventListener('DOMContentLoaded', () => {
    reveal();
    headerShadow();
  });
})();
