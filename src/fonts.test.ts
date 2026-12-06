import { readFileSync, existsSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { FILES, fontFilesFor } from "./fonts";

const base = readFileSync("scad/lib/mouthpiece_base.scad", "utf8");

describe("lettering fonts", () => {
  it("has a file for each of the generator's font choices, and each is registered there", () => {
    const choices = /^lettering_font = "[^"]+"; \/\/ \[([^\]]+)\]/m.exec(base)![1].split(", ");
    expect(Object.keys(FILES).sort()).toEqual(choices.sort());
    for (const file of Object.values(FILES)) {
      expect(existsSync(`scad/lib/fonts/${file}.ttf`)).toBe(true);
      expect(base).toContain(`use <fonts/${file}.ttf>`);
    }
  });
  it("picks the fonts a design names, plus the default", () => {
    expect([...fontFilesFor(['lettering_font = "Sans Bold";'])]).toEqual(["LiberationSans-Bold.ttf"]);
    const f = fontFilesFor([
      'lettering_font = "Sans";',
      JSON.stringify({ cap_text_font: "Lobster", side_text_font: "same" }),
    ]);
    expect([...f].sort()).toEqual(["LiberationSans-Bold.ttf", "LiberationSans-Regular.ttf", "Lobster-Regular.ttf"]);
  });
});
