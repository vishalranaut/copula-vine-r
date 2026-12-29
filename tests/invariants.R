library(copulavine)
set.seed(721)
a <- rnorm(4000)
u <- rnorm(4000)
v <- -.5 * u + sqrt(.75) * rnorm(4000)
x <- cbind(a, exp(.6 * a + .8 * u), .8 * a + .6 * v)
fit <- fit_vine(x[1:3000,])
stopifnot(max(abs(fit$rho - c(.6, .8, -.5))) < .07, mean(vine_log_density(fit, x[3001:4000,])) > .3)
s <- draw_vine(fit, 5000)
stopifnot(abs(cor(s[, 1], log(s[, 2])) - .6) < .06, all(draw_vine(fit, 3, 1)[, 1] == 1))
independent <- fit
independent$rho[] <- 0
stopifnot(all(vine_log_density(independent, x) == 0))
# Compare the factorized likelihood with the joint normal density ratio.
r <- unname(fit$rho)
l <- rbind(c(1, 0, 0), c(r[1], sqrt(1 - r[1]^2), 0),
           c(r[2], sqrt(1 - r[2]^2) * r[3], sqrt((1 - r[2]^2) * (1 - r[3]^2))))
sigma <- tcrossprod(l)
z <- apply(x[1:3000,], 2, function(y) qnorm(rank(y) / 3001))
expected <- -.5 * (log(det(sigma)) + rowSums((z %*% (solve(sigma) - diag(3))) * z))
stopifnot(max(abs(expected - vine_log_density(fit, x[1:3000,]))) < 1e-8,
          inherits(try(fit_vine(matrix(1, 10, 3)), silent = TRUE), "try-error"))

named <- x
colnames(named) <- c("root", "left", "right")
single <- draw_vine(fit_vine(named), 1, given = max(named[, 1]) + 1)
stopifnot(identical(dim(single), c(1L, 3L)), identical(colnames(single), colnames(named)),
          all(is.finite(single)), single[1, 1] == max(named[, 1]) + 1)
