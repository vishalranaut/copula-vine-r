# copula-vine-r regression checks

See [README.md](./README.md) for project context. Use a local test environment and disposable data. These manual scenarios describe expected behavior. Record any mismatch with the revision and the smallest input that reproduces it.

## Root conditioning

Fit strongly positively associated synthetic columns. Simulate at low and high root quantiles with the same seed. Compare the second-column medians and expect the high-root median to be larger.

## Independent margins

Generate three independent continuous samples of length 5000. Examine the fitted pair correlations for large departures from zero before relying on the density.

## Conditional association

Generate two responses with shared residual noise after subtracting the root. Expect positive residual dependence in simulations at a fixed root.

## Monotone changes

Exponentiate one column of a modest continuous fixture without introducing ties. Refit and compare the rank-based association estimates.

## Simulation reproducibility

Reset the random seed before each of two equally sized conditional draws. Compare all rows and verify both output columns.
