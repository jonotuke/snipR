# Gets all possible models

Gets all possible models

## Usage

``` r
get_all_models(
  y,
  xs,
  random = NULL,
  inter = length(xs),
  marginality = TRUE,
  null_model = TRUE
)
```

## Arguments

- y:

  outcome

- xs:

  list of preds

- random:

  random term

- inter:

  size of interaction term

- marginality:

  maintain marginality

- null_model:

  add null model

## Value

nest data frame

## Examples

``` r
get_all_models(
   y = "height",
   xs = c("age", "weight", "sex"),
   rand = "(1 | subject) + (1 | observer)"
 )
#> # A tibble: 19 × 4
#>    y      random                         xs        form     
#>    <chr>  <chr>                          <list>    <list>   
#>  1 height (1 | subject) + (1 | observer) <chr [0]> <formula>
#>  2 height (1 | subject) + (1 | observer) <chr [1]> <formula>
#>  3 height (1 | subject) + (1 | observer) <chr [1]> <formula>
#>  4 height (1 | subject) + (1 | observer) <chr [1]> <formula>
#>  5 height (1 | subject) + (1 | observer) <chr [2]> <formula>
#>  6 height (1 | subject) + (1 | observer) <chr [2]> <formula>
#>  7 height (1 | subject) + (1 | observer) <chr [2]> <formula>
#>  8 height (1 | subject) + (1 | observer) <chr [3]> <formula>
#>  9 height (1 | subject) + (1 | observer) <chr [3]> <formula>
#> 10 height (1 | subject) + (1 | observer) <chr [3]> <formula>
#> 11 height (1 | subject) + (1 | observer) <chr [3]> <formula>
#> 12 height (1 | subject) + (1 | observer) <chr [4]> <formula>
#> 13 height (1 | subject) + (1 | observer) <chr [4]> <formula>
#> 14 height (1 | subject) + (1 | observer) <chr [4]> <formula>
#> 15 height (1 | subject) + (1 | observer) <chr [5]> <formula>
#> 16 height (1 | subject) + (1 | observer) <chr [5]> <formula>
#> 17 height (1 | subject) + (1 | observer) <chr [5]> <formula>
#> 18 height (1 | subject) + (1 | observer) <chr [6]> <formula>
#> 19 height (1 | subject) + (1 | observer) <chr [7]> <formula>
```
