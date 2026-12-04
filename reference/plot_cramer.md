# Plot Cramer matrix

Plot Cramer matrix

## Usage

``` r
plot_cramer(cramer)
```

## Arguments

- cramer:

  cramer matrix from
  [get_cramer](https://jonotuke.github.io/snipR/reference/get_cramer.md)

## Value

corrplot

## Examples

``` r
get_cramer(penguins) |>
plot_cramer()
```
