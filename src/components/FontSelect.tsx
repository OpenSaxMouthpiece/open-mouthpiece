// A font dropdown that shows each font's name in that font (a native <select> can't on Macs and
// phones). Keyboard as a select: arrows, Home/End, Enter/Space, Esc, a letter jumps to a font.
import { useEffect, useId, useRef, useState } from "react";
import { fontFamily } from "../fonts";

export interface FontChoice {
  value: string; // the lettering font choice ("Bebas Neue", "same", ...)
  label: string;
}

interface Props {
  choices: FontChoice[];
  value: string;
  onChange(value: string): void;
}

export function FontSelect({ choices, value, onChange }: Props) {
  const [open, setOpen] = useState(false);
  const [up, setUp] = useState(false); // open upwards (no room below)
  const [active, setActive] = useState(0);
  const root = useRef<HTMLDivElement>(null);
  const button = useRef<HTMLButtonElement>(null);
  const list = useRef<HTMLUListElement>(null);
  const id = useId();
  const at = choices.findIndex((c) => c.value === value);
  const current = choices[at] ?? { value, label: value };

  const show = () => {
    const r = button.current?.getBoundingClientRect();
    if (r) setUp(window.innerHeight - r.bottom < 240 && r.top > window.innerHeight - r.bottom);
    setActive(Math.max(0, at));
    setOpen(true);
  };
  const close = (focus = true) => {
    setOpen(false);
    if (focus) button.current?.focus();
  };
  const pick = (i: number) => {
    if (choices[i] && choices[i].value !== value) onChange(choices[i].value);
    close();
  };

  // Close on a click or tap anywhere else.
  useEffect(() => {
    if (!open) return;
    const away = (e: PointerEvent) => {
      if (!root.current?.contains(e.target as Node)) setOpen(false);
    };
    document.addEventListener("pointerdown", away);
    return () => document.removeEventListener("pointerdown", away);
  }, [open]);
  // Keep the highlighted font in view.
  useEffect(() => {
    if (open) list.current?.children[active]?.scrollIntoView({ block: "nearest" });
  }, [open, active]);

  const onKey = (e: React.KeyboardEvent) => {
    const last = choices.length - 1;
    const move = (i: number) => {
      e.preventDefault();
      if (open) setActive(Math.min(last, Math.max(0, i)));
      else show();
    };
    if (e.key === "ArrowDown") move(active + 1);
    else if (e.key === "ArrowUp") move(active - 1);
    else if (e.key === "Home" && open) move(0);
    else if (e.key === "End" && open) move(last);
    else if (e.key === "Enter" || e.key === " ") {
      e.preventDefault();
      if (open) pick(active);
      else show();
    } else if (e.key === "Escape" && open) {
      e.preventDefault();
      close();
    } else if (e.key === "Tab" && open) close(false);
    else if (e.key.length === 1 && /\w/.test(e.key)) {
      // the next font starting with that letter
      const k = e.key.toLowerCase();
      const from = open ? active : Math.max(0, at);
      for (let n = 1; n <= choices.length; n++) {
        const i = (from + n) % choices.length;
        if (choices[i].label.toLowerCase().startsWith(k)) {
          if (open) setActive(i);
          else onChange(choices[i].value);
          break;
        }
      }
    }
  };

  return (
    <div className="font-select" ref={root}>
      <button
        ref={button}
        type="button"
        className="font-select-button"
        role="combobox"
        aria-haspopup="listbox"
        aria-expanded={open}
        aria-controls={id}
        aria-activedescendant={open ? `${id}-${active}` : undefined}
        style={{ fontFamily: fontFamily(current.value) }}
        onClick={() => (open ? close() : show())}
        onKeyDown={onKey}
      >
        <span>{current.label}</span>
        <span className="font-select-arrow" aria-hidden>
          ▾
        </span>
      </button>
      {open && (
        <ul ref={list} id={id} role="listbox" className={`font-select-list${up ? " up" : ""}`}>
          {choices.map((c, i) => (
            <li
              key={c.value}
              id={`${id}-${i}`}
              role="option"
              aria-selected={c.value === value}
              className={`${i === active ? "active" : ""}${c.value === value ? " chosen" : ""}`}
              style={{ fontFamily: fontFamily(c.value) }}
              onPointerEnter={() => setActive(i)}
              onPointerDown={(e) => e.preventDefault()} // keep the focus on the button
              onClick={() => pick(i)}
            >
              {c.label}
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}
