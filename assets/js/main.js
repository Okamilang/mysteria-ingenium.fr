/* Mysteria Ingenium — interactions */
(function () {
  "use strict";

  /* --- Menu mobile --- */
  var nav = document.getElementById("mainNav");
  var toggle = document.getElementById("navToggle");

  if (nav && toggle) {
    toggle.addEventListener("click", function () {
      var open = nav.classList.toggle("open");
      toggle.setAttribute("aria-expanded", String(open));
    });
  }

  /* --- Journal flottant --- */
  var overlay = document.getElementById("journalOverlay");
  var openBtn = document.getElementById("journalBtn");
  var closeBtn = document.getElementById("journalClose");
  var sound = document.getElementById("paperSound");

  if (!overlay || !openBtn) return;

  function openJournal() {
    overlay.classList.add("open");
    document.body.style.overflow = "hidden";
    if (sound) {
      try {
        sound.currentTime = 0;
        sound.play();
      } catch (e) {
        /* lecture bloquée par le navigateur : sans conséquence */
      }
    }
  }

  function closeJournal() {
    overlay.classList.remove("open");
    document.body.style.overflow = "";
  }

  openBtn.addEventListener("click", openJournal);
  if (closeBtn) closeBtn.addEventListener("click", closeJournal);

  overlay.addEventListener("click", function (e) {
    if (e.target === overlay) closeJournal();
  });

  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape") closeJournal();
  });
})();
