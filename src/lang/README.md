# Languages

The app is written in English and translated as text reaches the page (see "LANGUAGES" in `app.html`; the tone editor, arranging, set lists and file import are in `features.js`, simple mode in `simple.js`, the web version's install option in `web/install.js`). `build.py` puts these tables into the page and stops with an error if a language is missing a line, a placeholder or a tag.

- `keys.txt`: the English text, one per line as `number=text`. `\n` stands for a line break.
- `de, es, fr, it, nl, pl, pt (Brazil), sv, ja, ko, zh-Hans, zh-Hant .txt`: the same numbers with the translation.

## Adding or changing text
1. Write the text in English in the code, as usual (`el('b',{},'New name')`, `toast('Saved')`). It is picked up by itself, also in `title`, `placeholder`, `aria-label` and `<option>`. The key must match the English text exactly.
2. Add a line with the next free number (1058 as of 2026-12-30) to `keys.txt` and to all 12 language files.
3. Text with a value: `Copied to {0}`, written in code as `` `Copied to ${x}` ``. `{0}` is itself translated if it has a key; use `{0!}` for names that must not be. Two or more: `{0}`, `{1}`; a translation may change their order. In the translations write `{0}` without the `!`.
   Build the whole sentence as one string in one text node; don't join pieces from several nodes.
4. Pieces joined by ` · ` or ` → ` are translated one by one ("Layer 1 · Volume" needs no key of its own).
5. Text with tags inside (`<b>`): use `setH(element, html)` or put `data-h` on the element in the HTML; the key is the whole inner HTML with spaces collapsed.
6. `confirm()`: use `ask_('...')`. For text used as a string in code (a file, the clipboard): `t_('...')`.
7. Same English word, different meaning: use a different English text as key (see `Light theme`).
8. Names from the keytar (tones, programs, categories, effect types and their parameters, CC names) stay English. Put their container in `KEEP_EN` in `app.html`.

## Checking
`NODE_PATH=$(npm root -g) node src/lang/check.js src/index.html <lang> <0 desktop | 1 phone> [screenshot folder]` walks through every screen in demo mode and lists page errors, text left in English (MISS) and clipped text (OVER). Names in MISS are expected; the TOAST list has a few harmless entries.

The translations are machine-written and haven't been checked by native speakers.
