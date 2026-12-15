library(copulavine)
set.seed(105)

# Monotone changes of marginal units leave rank-based density ratios intact.
x <- matrix(rnorm(900), ncol = 3)
x[, 2] <- x[, 1] + x[, 2]
a <- fit_vine(x)
b <- fit_vine(exp(x))
stopifnot(max(abs(a$rho - b$rho)) < 1e-12,
          max(abs(vine_log_density(a, x) - vine_log_density(b, exp(x)))) < 1e-9)
ties <- round(x, 1)
stopifnot(all(is.finite(vine_log_density(fit_vine(ties), ties))))
