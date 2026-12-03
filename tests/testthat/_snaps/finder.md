# finder values

    Code
      finder("grab")
    Output
      # A tibble: 6 x 2
        file      lines                                         
        <chr>     <chr>                                         
      1 finder.R  "#' finder(\"grab\")"                         
      2 finder.R  "finder(\"grab\") |> print()"                 
      3 grabber.R "#' grabber"                                  
      4 grabber.R "#' grabber(\"grab\", \"~/Desktop/\")"        
      5 grabber.R "grabber <- function(name, folder) {"         
      6 grabber.R "grabber(\"grab\", \"~/Desktop/\") |> print()"

