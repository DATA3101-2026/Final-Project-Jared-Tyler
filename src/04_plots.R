library(dplyr)
library(tidyverse)

quality <- read_csv("./data/clean/Coffee_Qlty.csv")


by_origin <- quality |> 
	select(Continent, Country, Overall, starts_with('Score.')) |> 
	arrange(Overall)

by_varietal <- quality |> 
	select(Variety, Overall, starts_with('Score.')) |> 
	filter(!is.na(Variety), Variety != 'Other') |> 
	arrange(Overall)
