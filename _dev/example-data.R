# Writes data/formatting.xlsx, the workbook for the formatting demo. The data
# are made up. Run from the repo root: Rscript _dev/example-data.R
library(openxlsx)

sites <- data.frame(
  Site = c("Melbourne", "Auckland", "Suva", "Total"),
  Count = c(120, 85, 42, 247),
  Change = c(0.12, -0.04, 0.08, 0.07)
)

wb <- createWorkbook()
addWorksheet(wb, "Sites")
writeData(wb, "Sites", sites)

style <- function(rows, cols, ...) {
  addStyle(wb, "Sites", createStyle(...), rows = rows, cols = cols,
           gridExpand = TRUE, stack = TRUE)
}
style(1, 1:3, textDecoration = "bold")
style(2:5, 3, numFmt = "0%")
style(3, 2, fgFill = "#FFFF00")                              # provisional
style(3, 3, fontColour = "#C00000", textDecoration = "italic") # a fall
style(5, 1:3, textDecoration = "bold")

saveWorkbook(wb, "data/formatting.xlsx", overwrite = TRUE)
