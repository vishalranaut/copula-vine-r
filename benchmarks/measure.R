library(copulavine)
set.seed(4201)
for (n in c(1000, 10000)) {
  a <- rnorm(n)
  x <- cbind(a, a + rnorm(n), a + rnorm(n))
  train <- seq_len(round(.8 * n))
  tm <- system.time({
    model <- fit_vine(x[train,])
    score <- mean(vine_log_density(model, x[-train,]))
  })
  print(c(n = n, seconds = unname(tm[3]), held_out = score, independence = 0))
}
