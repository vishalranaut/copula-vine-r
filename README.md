# copula-vine-r

Fit a Gaussian vine to three continuous variables and simulate the other two given the first.

The first column is the root. Two marginal pair correlations and one conditional correlation parameterize the joint density.

![The root shifts the conditional distribution](docs/example.png)

## How does conditioning change the other two variables?

With 8,000 training rows and 2,000 held-out rows the fitted dependence model averaged 0.669 natural log units per test row. The independence copula scores zero. These scores exclude the marginal densities.

This result comes from the seeded synthetic benchmark on R 4.5.0. The chart uses a separate reproducible demonstration.

## Try it locally

Use R 4.2 or later with PNG graphics support. All computations use packages bundled with R. From the repository root, run the following commands.

```sh
R CMD INSTALL .
Rscript --vanilla examples/demo.R
Rscript --vanilla examples/figure.R
```

```r
library(copulavine)
set.seed(7321)
root <- rnorm(300)
data <- cbind(root, sales = exp(root + rnorm(300)), lag = -root + rnorm(300))
model <- fit_vine(data[1:250, ])
mean(vine_log_density(model, data[251:300, ]))
draw_vine(model, 3, given = 1)
```

The fitted model stores the three pair correlations, sorted margins and column names. Scoring returns one log density per row. Simulation returns an n by 3 matrix.

## API

- `fit_vine(x, limit = 0.995)`
- `vine_log_density(model, x)`
- `draw_vine(model, n, given = NULL)`

See [implementation notes](docs/design.md) for assumptions, costs and limitations. The [reference manual source](man/fit_vine.Rd) documents each argument.

## Verification evidence

The factorized joint score is checked against a direct matrix density ratio. Monotone transformations must preserve the training ranks and log density. See [property tests](tests/properties.R).

## Reproduce the checks

```sh
bash verify.sh
```

The script builds the source archive, checks it in a temporary directory, runs the example, and executes the [benchmark](benchmarks/measure.R). Numerical checks live in [tests/invariants.R](tests/invariants.R). Timings depend on the R build, hardware and system load.

Licensed under [Apache 2.0](LICENSE).
