(() => {
  'use strict';

  // ==========================================================================
  // PREVENT DOUBLE SUBMIT PADA FORM
  // ==========================================================================
  document.querySelectorAll('form').forEach((form) => {
    form.addEventListener('submit', () => {
      const btn = form.querySelector('button[type="submit"], button:not([type])');

      if (btn && !btn.dataset.allowRepeat) {
        btn.disabled = true;
        setTimeout(() => {
          btn.disabled = false;
        }, 2500);
      }
    });
  });

  // ==========================================================================
  // SIDEBAR MOBILE TOGGLE
  // ==========================================================================
  const sidebar  = document.getElementById('appSidebar');
  const toggle   = document.querySelector('[data-sidebar-toggle]');
  const backdrop = document.querySelector('.sidebar-backdrop');

  const closeSidebar = () => {
    sidebar?.classList.remove('is-open');
    backdrop?.classList.remove('is-visible');
    toggle?.setAttribute('aria-expanded', 'false');
    document.body.classList.remove('sidebar-open');
  };

  const openSidebar = () => {
    sidebar?.classList.add('is-open');
    backdrop?.classList.add('is-visible');
    toggle?.setAttribute('aria-expanded', 'true');
    document.body.classList.add('sidebar-open');
  };

  toggle?.addEventListener('click', () => {
    sidebar?.classList.contains('is-open') ? closeSidebar() : openSidebar();
  });

  document.querySelectorAll('[data-sidebar-close]').forEach((el) => {
    el.addEventListener('click', closeSidebar);
  });

  sidebar?.querySelectorAll('a').forEach((link) => {
    link.addEventListener('click', closeSidebar);
  });

  // ==========================================================================
  // DROPDOWN MENU (NOTIFIKASI & PROFIL)
  // ==========================================================================
  const buttons = [...document.querySelectorAll('[data-dropdown-toggle]')];

  const closeDropdowns = (except = null) => {
    buttons.forEach((btn) => {
      const id = btn.dataset.dropdownToggle;
      if (id === except) return;

      const panel = document.getElementById(id);
      if (panel) panel.hidden = true;

      btn.setAttribute('aria-expanded', 'false');
      btn.closest('.dropdown-wrap')?.classList.remove('is-open');
    });
  };

  buttons.forEach((btn) => {
    btn.addEventListener('click', (e) => {
      e.stopPropagation();

      const id     = btn.dataset.dropdownToggle;
      const panel  = document.getElementById(id);
      const isOpen = panel?.hidden ?? false;

      closeDropdowns(id);

      if (panel) panel.hidden = !isOpen;
      btn.setAttribute('aria-expanded', String(isOpen));
      btn.closest('.dropdown-wrap')?.classList.toggle('is-open', isOpen);
    });
  });

  // ==========================================================================
  // GLOBAL EVENTS (KLIK LUAR, ESCAPE, RESIZE)
  // ==========================================================================
  document.addEventListener('click', (e) => {
    if (!e.target.closest('.dropdown-wrap')) {
      closeDropdowns();
    }
  });

  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') {
      closeDropdowns();
      closeSidebar();
    }
  });

  window.addEventListener('resize', () => {
    if (window.innerWidth > 900) {
      closeSidebar();
    }
  });
})();