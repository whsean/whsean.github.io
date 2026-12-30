(() => {
  const root = document.documentElement;
  const system = matchMedia("(prefers-color-scheme: dark)");
  let preference;
  try { preference = localStorage.getItem("color-mode"); } catch {}
  const apply = () => {
    root.dataset.theme = preference || (system.matches ? "dark" : "light");
    document.getElementById("color-mode")?.setAttribute("aria-pressed", root.dataset.theme === "dark");
    const artwork = document.querySelector(".campus source");
    if (artwork) artwork.media = root.dataset.theme === "dark" ? "all" : "not all";
  };
  apply();
  system.addEventListener("change", apply);
  document.addEventListener("DOMContentLoaded", () => {
    apply();
    document.getElementById("color-mode").addEventListener("click", () => {
      preference = root.dataset.theme === "dark" ? "light" : "dark";
      apply();
      try { localStorage.setItem("color-mode", preference); } catch {}
    });
  });
})();
