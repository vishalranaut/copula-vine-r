\name{fit_vine}
\alias{fit_vine}
\alias{vine_log_density}
\alias{draw_vine}
\title{Three-Variable Gaussian Pair Copulas}
\description{Fit a Gaussian vine to three continuous variables and simulate the other two given the first.}
\usage{
fit_vine(x, limit = 0.995)
vine_log_density(model, x)
draw_vine(model, n, given = NULL)
}
\arguments{
  \item{x}{Numeric matrix with three columns. During fitting each column must vary.}
  \item{limit}{Positive upper bound below one for absolute edge correlations.}
  \item{model}{Fitted vine with training margins.}
  \item{n}{Positive integer sample size.}
  \item{given}{Optional scalar on the original scale of the first variable.}
}
\value{The fitted model stores the three pair correlations, sorted margins and column names. Scoring returns one log density per row. Simulation returns an n by 3 matrix.}
\details{The first column is the root. Two marginal pair correlations and one conditional correlation parameterize the joint density.}
\examples{
set.seed(7321)
root <- rnorm(300)
data <- cbind(root, sales = exp(root + rnorm(300)), lag = -root + rnorm(300))
model <- fit_vine(data[1:250, ])
mean(vine_log_density(model, data[251:300, ]))
draw_vine(model, 3, given = 1)
}
