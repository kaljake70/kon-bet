/* ============================================
   KON·BET - Pre-login Interactions
   ============================================ */

(function() {
  'use strict';

  // ============ MODAL OPEN/CLOSE ============
  const openButtons = document.querySelectorAll('[data-open]');
  const closeElements = document.querySelectorAll('[data-close]');
  const switchLinks = document.querySelectorAll('[data-switch]');

  function openModal(id) {
    closeAllModals();
    const modal = document.getElementById('modal-' + id);
    if (modal) {
      modal.classList.add('open');
      document.body.style.overflow = 'hidden';
    }
  }

  function closeAllModals() {
    document.querySelectorAll('.modal.open').forEach(m => {
      m.classList.remove('open');
    });
    document.body.style.overflow = '';
  }

  openButtons.forEach(btn => {
    btn.addEventListener('click', (e) => {
      e.preventDefault();
      openModal(btn.dataset.open);
    });
  });

  closeElements.forEach(el => {
    el.addEventListener('click', closeAllModals);
  });

  switchLinks.forEach(link => {
    link.addEventListener('click', (e) => {
      e.preventDefault();
      openModal(link.dataset.switch);
    });
  });

  // Close modal on ESC
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') closeAllModals();
  });

  // ============ GAME TAB SWITCHING ============
  const tabs = document.querySelectorAll('.tab');
  tabs.forEach(tab => {
    tab.addEventListener('click', () => {
      tabs.forEach(t => t.classList.remove('active'));
      tab.classList.add('active');
    });
  });

  // ============ AGREEMENT CHECKBOX SYNC ============
  const agreeBox = document.querySelector('.form-agree');
  if (agreeBox) {
    const masterCheckbox = agreeBox.querySelector('.checkbox input');
    const subCheckboxes = agreeBox.querySelectorAll('.agree-list input');

    masterCheckbox.addEventListener('change', () => {
      subCheckboxes.forEach(cb => cb.checked = masterCheckbox.checked);
    });

    subCheckboxes.forEach(cb => {
      cb.addEventListener('change', () => {
        const allChecked = Array.from(subCheckboxes).every(c => c.checked);
        masterCheckbox.checked = allChecked;
      });
    });
  }

  // ============ JACKPOT TICKER ANIMATION ============
  const jackpot = document.querySelector('.jackpot-amount');
  if (jackpot) {
    let value = 2847392500;
    setInterval(() => {
      value += Math.floor(Math.random() * 500) + 100;
      jackpot.textContent = '₩' + value.toLocaleString('ko-KR');
    }, 1500);
  }

  // ============ LIVE PLAYER COUNT FLUCTUATION ============
  const playerCounts = document.querySelectorAll('.game-players');
  playerCounts.forEach(el => {
    const svg = el.querySelector('svg');
    const textNode = el.childNodes[el.childNodes.length - 1];
    const original = parseInt(textNode.textContent.replace(/[^\d]/g, '')) || 0;

    setInterval(() => {
      const delta = Math.floor(Math.random() * 11) - 5;
      const next = Math.max(10, original + delta);
      textNode.textContent = ' ' + (next >= 1000 ? (next/1000).toFixed(1) + 'K' : next);
    }, 3000 + Math.random() * 2000);
  });

  // ============ SCROLL REVEAL ============
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.style.opacity = '1';
        entry.target.style.transform = 'translateY(0)';
        observer.unobserve(entry.target);
      }
    });
  }, { threshold: 0.1 });

  document.querySelectorAll('.promo-card, .game-card, .f-item').forEach((el, i) => {
    el.style.opacity = '0';
    el.style.transform = 'translateY(30px)';
    el.style.transition = `opacity .6s ${i * 0.05}s, transform .6s ${i * 0.05}s`;
    observer.observe(el);
  });

})();
