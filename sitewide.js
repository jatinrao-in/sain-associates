(function () {
  const menuToggle = document.getElementById("menu-toggle");
  const mobileMenu = document.getElementById("mobile-menu");

  if (!menuToggle || !mobileMenu) return;

  // Mark active link
  const currentPath = location.pathname.split("/").pop() || "index.html";
  mobileMenu.querySelectorAll("a.site-mobile-link").forEach((link) => {
    const href = link.getAttribute("href");
    if (href === currentPath || (currentPath === "" && href === "index.html")) {
      link.classList.add("is-active");
    }
  });

  const setMenuState = (isOpen) => {
    mobileMenu.classList.toggle("active", isOpen);
    mobileMenu.classList.toggle("is-open", isOpen);
    mobileMenu.setAttribute("aria-hidden", String(!isOpen));
    menuToggle.setAttribute("aria-expanded", String(isOpen));
    document.body.classList.toggle("menu-open", isOpen);
  };

  menuToggle.addEventListener("click", (e) => {
    e.preventDefault();
    e.stopImmediatePropagation();
    setMenuState(!mobileMenu.classList.contains("active"));
  }, true);

  // Close when a nav link is clicked
  mobileMenu.querySelectorAll("a").forEach((link) => {
    link.addEventListener("click", () => setMenuState(false));
  });

  // Close on ESC
  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape") setMenuState(false);
  });
})();
