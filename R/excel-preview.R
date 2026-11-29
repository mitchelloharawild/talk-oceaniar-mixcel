# An Excel-styled preview of a sheet for the slides, with the cell values and
# formatting read from the file itself. Styles are in excel.css.
#
#   excel_preview(path, merges = c("A1:A2", "B1:D1"))
#
# merges: the sheet's merged ranges (mixcel doesn't export them yet).
# widths: column widths in pixels, recycled over the columns.
excel_preview <- function(path, sheet = 1, merges = character(), widths = 120,
                          blank_rows = 1) {
  cells <- mixcel::read_mixcel(
    path, sheet = sheet, col_names = FALSE, .name_repair = "minimal",
    range = cellranger::cell_limits(c(1, 1), c(NA, NA))
  )
  n_col <- ncol(cells)
  n_row <- nrow(cells) + blank_rows
  widths <- rep_len(widths, n_col)

  esc <- function(x) htmltools::htmlEscape(x)
  td <- matrix("<td></td>", n_row, n_col)
  for (j in seq_len(n_col)) {
    style <- mixcel::style_table(cells[[j]])
    for (i in seq_len(nrow(cells))) {
      td[i, j] <- excel_cell(cells[[j]][[i]], style[i, ])
    }
  }
  for (range in merges) {
    m <- cellranger::as.cell_limits(range)
    rows <- m$ul[1]:m$lr[1]
    cols <- m$ul[2]:m$lr[2]
    top_left <- sub(
      "<td", sprintf('<td rowspan="%d" colspan="%d"', length(rows), length(cols)),
      td[m$ul[1], m$ul[2]]
    )
    td[rows, cols] <- ""
    td[m$ul[1], m$ul[2]] <- top_left
  }

  html <- paste0(
    '<div class="excel">',
    '<div class="excel-title">', esc(basename(path)), "</div>",
    '<table data-quarto-disable-processing="true"><colgroup><col class="excel-rownum">',
    paste0('<col style="width:', widths, 'px">', collapse = ""),
    "</colgroup><thead><tr><th></th>",
    paste0("<th>", LETTERS[seq_len(n_col)], "</th>", collapse = ""),
    "</tr></thead><tbody>",
    paste0(
      "<tr><th>", seq_len(n_row), "</th>", apply(td, 1, paste, collapse = ""), "</tr>",
      collapse = ""
    ),
    "</tbody></table>",
    '<div class="excel-tabs"><span>', esc(mixcel::mixcel_sheets(path)[sheet]), "</span></div>",
    "</div>"
  )
  knitr::asis_output(paste0("\n```{=html}\n", html, "\n```\n"))
}

# One <td>, shown as Excel would: text left, numbers and dates right, logicals
# and errors centred.
excel_cell <- function(value, style) {
  if (length(value) != 1 || (!mixcel::is_xl_error(value) && is.na(value))) {
    type <- "blank"
    text <- ""
  } else if (mixcel::is_xl_error(value)) {
    type <- "error"
    text <- as.character(value)
  } else if (inherits(value, "POSIXct")) {
    type <- "date"
    text <- paste0(as.integer(format(value, "%d", tz = "UTC")), format(value, "/%m/%Y", tz = "UTC"))
  } else {
    type <- if (is.logical(value)) "logical" else if (is.numeric(value)) "number" else "text"
    text <- as.character(value)
    # percentages, e.g. "0%" or "0.0%"
    if (type == "number" && isTRUE(grepl("^0(\\.0+)?%$", style$num_format))) {
      digits <- max(nchar(style$num_format) - 3, 0)
      text <- sprintf("%.*f%%", digits, 100 * value)
    }
  }
  css <- c(
    if (isTRUE(style$font_bold)) "font-weight:700",
    if (isTRUE(style$font_italic)) "font-style:italic",
    if (!is.na(style$font_color)) paste0("color:", style$font_color),
    if (identical(style$fill_pattern, "solid") && !is.na(style$fill_fg_color)) {
      paste0("background:", style$fill_fg_color)
    },
    if (isTRUE(style$h_align %in% c("left", "center", "right"))) {
      paste0("text-align:", style$h_align)
    }
  )
  sprintf(
    '<td class="xl-%s" style="%s">%s</td>',
    type, paste(css, collapse = ";"), htmltools::htmlEscape(text)
  )
}
