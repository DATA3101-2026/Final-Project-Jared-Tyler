library(dplyr)
library(tidyverse)

quality <- read_csv("./data/clean/Coffee_Qlty.csv")
exports <- read_csv('./data/clean/Coffee_Exports.csv')

# by_varietal <- quality |> 
# 	select(Variety, Overall, starts_with('Score.')) |> 
# 	filter(!is.na(Variety), Variety != 'Other')

metrics <- quality |> 
	group_by(Country) |> 
	summarize(Overall = mean(Overall), across(starts_with('Score.'), mean)) |> 
	inner_join(exports, by = join_by(Country)) |> 
	select(Country, AmountExported, Overall) |> 
	arrange(desc(AmountExported))
