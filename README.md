# mixcel: Excel for R with all the awful metadata

Slides about [mixcel](https://github.com/mitchelloharawild/mixcel) for [OceaniaR 2026](https://github.com/StatSocAus/oceaniar-2026/issues/12) in Naarm (Melbourne), Sunday 29 November 2026. Edit [`index.qmd`](index.qmd), then:

```sh
quarto preview index.qmd
```

This renders to one self-contained `index.html`. The R code runs on render, so install mixcel first with `pak::pak("mitchelloharawild/mixcel")`.

Demo slides show the sheet before the R code. `excel_preview()` in [`R/excel-preview.R`](R/excel-preview.R) draws it from the file's own cells (styled by [`excel.css`](excel.css)); merged ranges are listed by hand. The formatting demo reads `data/formatting.xlsx`, a made-up workbook written by `Rscript _dev/example-data.R` (needs openxlsx). The architecture slide is styled by [`architecture.css`](architecture.css), and the acknowledgements by [`acknowledgements.css`](acknowledgements.css) (avatars in `img` are copies from `github.com/<user>.png`). [`sticker.css`](sticker.css) floats the mixcel hex top right of every slide.

## Theme

The style is the `oceaniar` Quarto extension in `_extensions`; [`template.qmd`](template.qmd) shows every style. Colours, the breaking wave and the Southern Cross come from the [OceaniaR hex](https://github.com/StatSocAus/oceaniar-2026): sea `#0B3C5D`, wave `#2EC4B6`, coral `#FF6B4A`, with Noto Sans. `Rscript _dev/theme-art.R` redraws the artwork.

Slides are 1600 x 900 and the fonts are bundled, so the deck works offline. For PDF, open the deck with `?print-pdf` in Chrome and print with background graphics on (the footer is left out).

| Style | Markdown |
|---|---|
| Title | navy by default, `title-style: light` for white; optional `kicker`, and `hex` (sticker) or `photo` (portrait); an author `icon` sits left of their name |
| Section divider | `# Title`, or `# Title {.light}` |
| Regular slide | `## Title`; add `.night` for navy |
| Label above a heading | `## Title {kicker="Text"}` |
| Hexagon list | `::: {.hexes}` around a list |
| Sticker | `![](x.svg){.hex-corner .nostretch}` |
| Images | `![](x.jpg){.image-right .nostretch}`, `.image-left`, or `## Title {.image-full background-image="x.jpg"}` |
| Hide the footer / background art | `{.no-footer}` / `{.plain}` |
# talk-oceaniar-mixcel
