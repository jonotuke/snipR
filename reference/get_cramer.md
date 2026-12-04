# Get Cramer for a dataframe

Get Cramer for a dataframe

## Usage

``` r
get_cramer(df)
```

## Arguments

- df:

  dataframe

## Value

matrix of pairwise Cramer

## Examples

``` r
get_cramer(penguins)
#>           species     island        sex
#> species 1.0000000 0.65984310 0.01208170
#> island  0.6598431 1.00000000 0.01315181
#> sex     0.0120817 0.01315181 1.00000000
```
