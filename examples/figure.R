library(copulavine)
set.seed(2607)
destination <- commandArgs(trailingOnly = TRUE)
file <- if (length(destination)) destination[1] else "docs/example.png"
png(file, width = 1440, height = 720, res = 144, bg = "#FAFBF9")
ink <- "#152E43"
teal <- "#087D77"
rust <- "#C84B27"
gold <- "#E2B040"
muted <- "#536878"
fog <- "#DDE7E8"
par(family = "sans", fg = ink, col = ink, col.lab = muted, col.axis = muted,
    mar = c(4.1, 4.8, 4.8, 1.6), las = 1, mgp = c(2.7, .65, 0), tcl = 0)
heading <- function(title, subtitle) {
  mtext(title, side = 3, line = 2.58, adj = 0, cex = 1.32, font = 2, col = ink)
  mtext(subtitle, side = 3, line = 1.06, adj = 0, cex = .91, col = muted)
}
canvas <- function(x, y, xlab, ylab, ticks = TRUE) {
  plot(x, y, type = "n", axes = FALSE, xlab = "", ylab = "")
  abline(h = axTicks(2), col = fog)
  if (ticks) axis(1)
  axis(2)
  mtext(xlab, 1, line = 2.4, cex = .94, col = muted)
  mtext(ylab, 2, line = 3.3, cex = .94, col = muted, las = 0)
}

root <- rnorm(3000)
x <- cbind(root, .8 * root + rnorm(3000, sd = .6), -.6 * root + rnorm(3000, sd = .8))
model <- fit_vine(x)
a <- draw_vine(model, 350, given = -1)
b <- draw_vine(model, 350, given = 1)
canvas(range(a[, 2], b[, 2]), range(a[, 3], b[, 3]), "Second variable", "Third variable")
heading("The root shifts the conditional distribution", "Each cloud contains 350 draws using the same fitted vine.")
points(a[, 2:3], col = "#087D7790", pch = 16, cex = .66)
points(b[, 2:3], col = "#C84B2790", pch = 16, cex = .66)
legend("topright", c("Root = -1", "Root = +1"), col = c(teal, rust), pch = 16, bty = "n")
invisible(dev.off())
