// The lettering fonts' own faces in the page, so a font list can show each name in its font.
// The files are the generator's (scad/lib/fonts/, served as project/lib/fonts/); a browser
// downloads one only when something on the page first uses it (opening a font list).

// lettering_font choice -> its file in lib/fonts/ (LETTERING_FONTS in mouthpiece_base.scad).
const FILES: Record<string, string> = {
  "Sans Bold": "LiberationSans-Bold",
  Sans: "LiberationSans-Regular",
  "Serif Bold": "LiberationSerif-Bold",
  Serif: "LiberationSerif-Regular",
  "Serif Italic": "LiberationSerif-Italic",
  "Mono Bold": "LiberationMono-Bold",
  "Bebas Neue": "BebasNeue-Regular",
  "Marcellus SC": "MarcellusSC-Regular",
  "Rozha One": "RozhaOne-Regular",
  "Alfa Slab One": "AlfaSlabOne-Regular",
  Audiowide: "Audiowide-Regular",
  "Black Ops One": "BlackOpsOne-Regular",
  Lobster: "Lobster-Regular",
  Pacifico: "Pacifico-Regular",
  "Kaushan Script": "KaushanScript-Regular",
};

let added = false;
// One @font-face per font, under its own family name ("OM <choice>": never a font installed here).
function addFaces() {
  if (added || typeof document === "undefined") return;
  added = true;
  const base = new URL(`${import.meta.env.BASE_URL}project/lib/fonts/`, location.href).href;
  const css = Object.entries(FILES)
    .map(
      ([name, file]) =>
        `@font-face{font-family:"OM ${name}";src:url("${base}${file}.ttf") format("truetype");font-display:swap}`,
    )
    .join("\n");
  const style = document.createElement("style");
  style.dataset.fonts = "lettering";
  style.textContent = css;
  document.head.appendChild(style);
}

// A CSS font-family for a lettering font choice, or undefined ("same", a font only on this computer).
export function fontFamily(choice: string): string | undefined {
  if (!(choice in FILES)) return undefined;
  addFaces();
  return `"OM ${choice}", system-ui, sans-serif`;
}
