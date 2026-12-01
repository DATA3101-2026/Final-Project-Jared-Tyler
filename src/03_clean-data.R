library(dplyr)
library(tidyverse)

if (!dir.exists('./data/clean')) dir.create('./data/clean', recursive = TRUE)

CleanQualityData <- function() {
	raw_quality <- read_csv("./data/raw/Coffee_Qlty.csv")
	
	Score_Cols <- c('Aroma', 'Flavor', 'Aftertaste', 'Acidity', 'Body', 'Balance', 'Uniformity', 'CleanCup', 'Sweetness')
	clean_quality <- raw_quality |>
		filter(Species == 'Arabica') |> 
		rename(Continent = Continent.of.Origin, Country = Country.of.Origin, CleanCup = Clean.Cup) |> 
		rename_with(\(col) str_c("Score.", col), all_of(Score_Cols)) |>
		select(Continent, Country, Variety, starts_with('Score.')) |>
		mutate(Overall = rowMeans(pick(starts_with('Score.'))), .after = Variety)
	
	# Only need Continent/Country to be valid (not NA) when analyzing by region
	clean_quality_by_country <- clean_quality |> 
		drop_na(Continent, Country) |> 
		select(Continent, Country, Overall, starts_with('Score.'))
	write.csv(clean_quality_by_country, './data/clean/Coffee_Qlty__by_Country.csv', row.names = FALSE)
	
	# Only need Variety to be valid & meaningful (not NA or 'Other') when analyzing by varietal
	clean_quality_by_varietal <- clean_quality |>
		filter(!is.na(Variety), Variety != 'Other') |> 
		select(Variety, Overall, starts_with('Score.'))
	write.csv(clean_quality_by_varietal, './data/clean/Coffee_Qlty__by_Variety.csv', row.names = FALSE)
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
