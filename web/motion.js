(() => {
  // Linear-style reveals + Darkroom work-stack wipe fallback.
  // No Lenis: native scroll (Linear). Soften on touch / reduced motion (Darkroom / Apple).
  const reduce = () =>
    window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  const supportsViewTimeline =
    typeof CSS !== 'undefined' &&
    CSS.supports &&
    CSS.supports('animation-timeline', 'view()');

  function initHero() {
    const plane = document.querySelector('.hero__plane-image');
    if (!plane) return;
    const mark = () => plane.setAttribute('data-loaded', 'true');
    if (plane.complete) mark();
    else plane.addEventListener('load', mark, { once: true });
  }

  function initReveals() {
    const nodes = document.querySelectorAll('[data-motion="reveal"]');
    if (!nodes.length) return;
    if (reduce()) {
      nodes.forEach((el) => el.classList.add('is-revealed'));
      return;
    }
    if (!('IntersectionObserver' in window)) {
      nodes.forEach((el) => el.classList.add('is-revealed'));
      return;
    }
    const io = new IntersectionObserver(
      (entries) => {
        for (const entry of entries) {
          if (!entry.isIntersecting) continue;
          entry.target.classList.add('is-revealed');
          io.unobserve(entry.target);
        }
      },
      { rootMargin: '0px 0px -8% 0px', threshold: 0.12 },
    );
    nodes.forEach((el) => io.observe(el));
  }

  function clipForProgress(p) {
    // 0 = fully hidden below, 1 = fully visible
    const t = Math.min(1, Math.max(0, p));
    const pct = ((1 - t) * 100).toFixed(2);
    return `inset(${pct}% 0 0 0)`;
  }

  function initWorkStack() {
    const stack = document.querySelector('.work-stack');
    if (!stack) return;
    const plates = [...stack.querySelectorAll('.work-stack__plate')];
    if (plates.length < 2) return;

    // CSS scroll-driven animations handle wipe when supported and motion allowed.
    if (supportsViewTimeline && !reduce()) {
      stack.classList.add('work-stack--css-timeline');
      return;
    }

    // Fallback: scrub clip-path from scroll position (skip when reduced motion).
    if (reduce()) {
      plates.forEach((p, i) => {
        p.style.clipPath = i === 0 ? 'none' : 'inset(0)';
        p.style.opacity = '1';
      });
      return;
    }

    // Mobile: no sticky scrub — show as a simple list via CSS; don't fight layout.
    if (window.matchMedia('(max-width: 700px)').matches) return;

    stack.classList.add('work-stack--js-scrub');

    const update = () => {
      const rect = stack.getBoundingClientRect();
      const travel = Math.max(1, stack.offsetHeight - window.innerHeight);
      const progress = Math.min(1, Math.max(0, -rect.top / travel));
      // Plate i (i>0) reveals across equal beats of the remaining scroll.
      const beats = plates.length - 1;
      plates.forEach((plate, i) => {
        if (i === 0) {
          plate.style.clipPath = 'none';
          return;
        }
        const start = (i - 1) / beats;
        const end = i / beats;
        const local = (progress - start) / Math.max(0.0001, end - start);
        plate.style.clipPath = clipForProgress(local);
      });
    };

    let ticking = false;
    const onScroll = () => {
      if (ticking) return;
      ticking = true;
      requestAnimationFrame(() => {
        update();
        ticking = false;
      });
    };
    update();
    window.addEventListener('scroll', onScroll, { passive: true });
    window.addEventListener('resize', onScroll, { passive: true });
  }

  const boot = () => {
    document.documentElement.classList.add('js');
    initHero();
    initReveals();
    initWorkStack();
  };

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', boot, { once: true });
  } else {
    boot();
  }
})();
