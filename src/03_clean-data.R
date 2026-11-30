library(dplyr)
library(tidyverse)

# TODO create ./data/clean directory if not exists

CleanQualityData <- function() {
	raw_quality <- read_csv("./data/raw/Coffee_Qlty.csv")
	
	Score_Cols <- c('Aroma', 'Flavor', 'Aftertaste', 'Acidity', 'Body', 'Balance', 'Uniformity', 'CleanCup', 'Sweetness')
	clean_quality <- raw_quality |>
		filter(Species == 'Arabica') |> 
		rename(Continent = Continent.of.Origin, Country = Country.of.Origin, CleanCup = Clean.Cup) |> 
		rename_with(\(col) str_c("Score.", col), all_of(Score_Cols)) |>
		select(Continent, Country, Variety, starts_with('Score.')) |>
		mutate(Overall = rowMeans(pick(starts_with('Score.'))), .after = Variety)
	
	# Only do this if you're filtering/grouping by region, not by variety.
	clean_quality <- clean_quality |> drop_na(Continent, Country)
	
	write.csv(clean_quality, './data/clean/Coffee_Qlty.csv', row.names = FALSE)
}

CleanExportsData <- function() {
	raw_exports <- read_csv('./data/raw/Coffee_Exports.csv')
	
	clean_exports <- raw_exports |> 
		rename(AmountExported = Mar23.Feb24) |> 
		select(Country, AmountExported) |> 
		drop_na() |> 
		mutate(Country = replace_values(Country,
			'Viet Nam' ~ 'Vietnam',
			"Côte d'Ivoire" ~ 'Cote dIvoire',
		))
	
	write.csv(clean_exports, './data/clean/Coffee_Exports.csv', row.names = FALSE)
}
