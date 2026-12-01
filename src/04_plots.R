library(dplyr)
library(ggplot2)
library(tidyverse)

if (!dir.exists('./images')) dir.create('./images', recursive = TRUE)

quality <- read_csv("./data/clean/Coffee_Qlty__by_Country.csv")
exports <- read_csv('./data/clean/Coffee_Exports.csv')

metrics <- quality |> 
	group_by(Country) |> 
	summarize(Overall = mean(Overall), across(starts_with('Score.'), mean)) |> 
	inner_join(exports, by = join_by(Country)) |> 
	select(Country, AmountExported, Overall) |> 
	arrange(desc(AmountExported)) |> 
	mutate(Country = fct_inorder(Country))

ggplot(metrics, aes(x = Country)) +
	geom_col(
		mapping = aes(y = AmountExported),
		width = 0.4,
		position = position_nudge(x = -0.22),
		fill = 'red',
	) +
	geom_col(
		mapping = aes(y = Overall * 4137560.4),
		width = 0.4,
		position = position_nudge(x = +0.22),
		fill = 'blue',
	) +
	scale_x_discrete(guide = guide_axis(angle = 45)) +
	scale_y_continuous(sec.axis = sec_axis(name = 'Quality Score (out of 10)', transform = \(x) x/4137560.4)) +
	labs(
		title = 'Comparison of Coffee Exported vs. Coffee Quality, by Country',
		y = 'Coffee Exported (in 60kg bags)'
	)
ggsave("./images/Exports-vs-OverallScore.png")
