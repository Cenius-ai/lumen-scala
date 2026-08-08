/* Lumen — Theme toggle
   The inline script in <head> already set data-theme before paint.
   This script wires the toggle button and persists preference. */

(function () {
  'use strict';

  var toggle = document.getElementById('theme-toggle');
  if (!toggle) return;

  function getCurrentTheme() {
    return document.documentElement.getAttribute('data-theme') || 'light';
  }

  function setTheme(theme) {
    document.documentElement.setAttribute('data-theme', theme);
    try {
      localStorage.setItem('lumen-theme', theme);
    } catch (e) {
      /* localStorage unavailable — degrade silently */
    }
  }

  toggle.addEventListener('click', function () {
    var current = getCurrentTheme();
    var next = current === 'dark' ? 'light' : 'dark';
    setTheme(next);
  });
})();
