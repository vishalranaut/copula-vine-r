# Three-Variable Gaussian Pair Copulas

The first column is the root. Two marginal pair correlations and one conditional correlation parameterize the joint density.

## Factorization

Map raw observations to normal scores using training ranks divided by sample size plus one. Estimate the two root edges by correlation, then correlate the standardized residuals after conditioning on the root. Bounding each edge away from plus or minus one keeps the implied covariance positive definite.

For scoring, transform unseen values against the stored empirical margins. The reported density is with respect to uniform margins and excludes the marginal likelihood. Simulation transforms independent normal draws through the two conditional layers and inverts the empirical margins with linear interpolation. This model cannot represent tail dependence or extrapolate raw values beyond observed extrema. Continuous observations with few ties work best. Fitting costs three sorts and storage grows linearly with the training size.
