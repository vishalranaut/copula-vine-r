.check_data <- function(x) {
  stopifnot(is.matrix(x), is.numeric(x), nrow(x) > 0, ncol(x) == 3, all(is.finite(x)))
}

.scores <- function(model, x) {
  m <- nrow(model$margins)
  out <- matrix(0, nrow(x), 3)
  for (j in 1:3) {
    less <- findInterval(x[, j], model$margins[, j], left.open = TRUE)
    leq <- findInterval(x[, j], model$margins[, j])
    out[, j] <- qnorm((less + leq + 1) / (2 * (m + 1)))
  }
  out
}

.residual <- function(x, y, r) (y - r * x) / sqrt(1 - r^2)

fit_vine <- function(x, limit = 0.995) {
  .check_data(x)
  stopifnot(nrow(x) >= 5, all(apply(x, 2, sd) > 0),
            length(limit) == 1, limit > 0, limit < 1)
  model <- list(margins = apply(x, 2, sort), columns = colnames(x))
  z <- .scores(model, x)
  edge <- function(a, b) min(limit, max(-limit, cor(a, b)))
  r12 <- edge(z[, 1], z[, 2])
  r13 <- edge(z[, 1], z[, 3])
  partial <- edge(.residual(z[, 1], z[, 2], r12), .residual(z[, 1], z[, 3], r13))
  model$rho <- c(r12 = r12, r13 = r13, r23_given_1 = partial)
  model
}

vine_log_density <- function(model, x) {
  .check_data(x)
  z <- .scores(model, x)
  r <- model$rho
  pair <- function(x, y, rho) {
    -0.5 * (log1p(-rho^2) + .residual(x, y, rho)^2 - y^2)
  }
  u <- .residual(z[, 1], z[, 2], r[1])
  v <- .residual(z[, 1], z[, 3], r[2])
  unname(pair(z[, 1], z[, 2], r[1]) + pair(z[, 1], z[, 3], r[2]) + pair(u, v, r[3]))
}

draw_vine <- function(model, n, given = NULL) {
  stopifnot(length(n) == 1, is.finite(n), n > 0, n == floor(n))
  if (is.null(given)) {
    root <- rnorm(n)
  } else {
    stopifnot(length(given) == 1, is.finite(given), is.numeric(given))
    root <- rep(.scores(model, matrix(c(given, 0, 0), 1))[1, 1], n)
  }
  r <- model$rho
  combine <- function(z, e, rho) rho * z + sqrt(1 - rho^2) * e
  a <- rnorm(n)
  b <- combine(a, rnorm(n), r[3])
  z <- cbind(root, combine(root, a, r[1]), combine(root, b, r[2]))
  out <- matrix(0, n, 3, dimnames = list(NULL, model$columns))
  for (j in 1:3) out[, j] <- quantile(model$margins[, j], pnorm(z[, j]), names = FALSE, type = 6)
  if (!is.null(given)) out[, 1] <- given
  out
}
