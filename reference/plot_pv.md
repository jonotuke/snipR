# P-value plot

P-value plot

## Usage

``` r
plot_pv(f = "z", z = 1.96, dof, xlim = 3)
```

## Arguments

- f:

  function, either z or t

- z:

  obs test statistic

- dof:

  for t-test

- xlim:

  limits of plot

## Value

ggplot of p-value

## Examples

``` r
if (FALSE) { # \dontrun{
plot_pv('z', 2, dof = 10)
} # }
```
