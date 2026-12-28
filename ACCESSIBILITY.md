# Accessibility

bingedl is a command-line tool, so accessibility here means: usable from the keyboard alone,
readable by screen readers and braille displays, and not dependent on color or fancy glyphs.

## What is supported

- **Keyboard only.** Every menu is driven by typing a key or a line; there is no mouse or pointer interaction.
- **Color is never the only signal.** Results are marked with words and symbols (`✓` / `✗`, "failed", "skipped")
  as well as color. `NO_COLOR=1` turns all color off ([no-color.org](https://no-color.org)); color is also off
  when the output is not a terminal.
- **Plain output.** `--no-progress` replaces the live progress bar with plain lines, which is easier for screen
  readers and for logs. In a pipe or a file the output is always plain.
- **No screen clearing on demand.** `NO_CLEAR=1` stops the menus from clearing the screen; `bingedl --about`
  never does.
- **ASCII fallback.** Outside a UTF-8 locale, box-drawing and block characters are replaced by `-`, `<-` and `#`.
- **Scriptable.** Every option is available on the command line (`bingedl --help`), so the interactive menu
  is never required.

## Known limitations

- The progress bar redraws one line in place. Some screen readers announce every update; use `--no-progress`.
- With several parallel downloads (`-j`) the status line redraws in place as well; the same option turns it off.
- The demo in the README is an animated image. Its content is described in the text next to it.

## Reporting barriers

If something in bingedl is hard to use with your terminal, screen reader or setup, please open an
[issue](https://github.com/NeroDOC/bingedl/issues) or start a
[discussion](https://github.com/NeroDOC/bingedl/discussions), describing your environment and what happens.
