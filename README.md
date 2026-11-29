# mixcel: Excel for R with all the awful metadata

Slides about [mixcel](https://github.com/mitchelloharawild/mixcel) for [OceaniaR 2026](https://github.com/StatSocAus/oceaniar-2026/issues/12) in Naarm (Melbourne), Sunday 29 November 2026.

## Rendering

The R code runs on render, so first install the packages it uses:

```r
install.packages(c("knitr", "rmarkdown", "htmltools", "fansi", "pak"))
pak::pak("mitchelloharawild/mixcel")
```

Then edit [`index.qmd`](index.qmd) and preview it:

```sh
quarto preview index.qmd
```

This renders to a self-contained `index.html` that works offline. For a PDF, open it in Chrome with `?print-pdf` added to the URL, and print with background graphics on (the footer is left out).

## Files

| Path | Contents |
|---|---|
| [`index.qmd`](index.qmd) | The slides |
| [`R/excel-preview.R`](R/excel-preview.R) | `excel_preview()`, which draws a sheet from the file's own cells (merged ranges are listed by hand) |
| [`excel.css`](excel.css) | Style of the sheet previews |
| [`architecture.css`](architecture.css) | Style of the architecture slide |
| [`acknowledgements.css`](acknowledgements.css) | Style of the acknowledgements slide |
| [`sticker.css`](sticker.css) | The mixcel hex floating top right of every slide |
| `data/formatting.xlsx` | Made-up workbook for the formatting demo |
| [`_dev/example-data.R`](_dev/example-data.R) | Writes that workbook with `Rscript _dev/example-data.R` (needs openxlsx) |
| `img/` | Images, including avatars copied from `github.com/<user>.png` |

## Theme

The slides use the `oceaniar` Quarto extension in `_extensions`, at 1600 x 900 with bundled fonts. [`template.qmd`](template.qmd) shows every style.

Colours, the breaking wave and the Southern Cross come from the [OceaniaR hex](https://github.com/StatSocAus/oceaniar-2026): sea `#0B3C5D`, wave `#2EC4B6` and coral `#FF6B4A`, with Noto Sans. Redraw the artwork with `Rscript _dev/theme-art.R`.

| Style | Markdown |
|---|---|
| Title slide | Navy by default, or white with `title-style: light`. Optional `kicker`, and `hex` (sticker) or `photo` (portrait). An author `icon` sits left of their name |
| Section divider | `# Title` or `# Title {.light}` |
| Regular slide | `## Title`, with `.night` for navy |
| Label above a heading | `## Title {kicker="Text"}` |
| Hexagon list | `::: {.hexes}` around a list |
| Sticker | `![](x.svg){.hex-corner .nostretch}` |
| Side image | `![](x.jpg){.image-right .nostretch}` or `.image-left` |
| Full image | `## Title {.image-full background-image="x.jpg"}` |
| Hide the footer or background art | `{.no-footer}` or `{.plain}` |
