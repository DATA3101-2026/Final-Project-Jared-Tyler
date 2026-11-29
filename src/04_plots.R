library(dplyr)
library(ggplot2)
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

ggplot(metrics) +
	geom_col(mapping = aes(x = Country, y = AmountExported), position = 'dodge', colour = 'red', width = 0.45) +
	# geom_col(mapping = aes(x = Country, y = Overall), position = 'dodge', colour = 'blue', width = 0.45) +
	scale_x_discrete(guide = guide_axis(angle = 45)) +
	scale_y_continuous(sec.axis = sec_axis(name = 'asdf', transform = \(x) x/4137560.4))
