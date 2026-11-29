library(dplyr)
library(tidyverse)

Score_Cols <- c('Aroma', 'Flavor', 'Aftertaste', 'Acidity', 'Body', 'Balance', 'Uniformity', 'CleanCup', 'Sweetness')

CleanQualityData <- function() {
	raw_quality <- read_csv("./data/raw/Coffee_Qlty.csv")
	
	clean_quality <- raw_quality |>
		filter(Species == 'Arabica') |> 
		rename(Continent = Continent.of.Origin, Country = Country.of.Origin, CleanCup = Clean.Cup) |> 
		rename_with(\(col) str_c("Score.", col), all_of(Score_Cols)) |>
		select(Continent, Country, Variety, starts_with('Score.')) |>
		mutate(Overall = rowMeans(pick(starts_with('Score.'))), .after = Variety)
	
	write.csv(clean_quality, './data/clean/Coffee_Qlty.csv', row.names = FALSE)
}

CleanExportsData <- function() {
	raw_exports <- read_csv('./data/raw/Coffee_Exports.csv')
	
	clean_exports <- raw_exports |> 
		# filter(Species %in% c('A', 'A/R')) |> 
		rename(AmountExported = Mar23.Feb24) |> 
		select(Country, AmountExported) |> 
		drop_na() |> 
		mutate(Country = replace_values(Country,
			'Viet Nam' ~ 'Vietnam',
			"Côte d'Ivoire" ~ 'Cote dIvoire',
		))
	
	write.csv(clean_exports, './data/clean/Coffee_Exports.csv', row.names = FALSE)
}
