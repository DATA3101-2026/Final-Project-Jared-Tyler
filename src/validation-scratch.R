library(dplyr)
library(tidyverse)

quality <- read_csv("./data/clean/Coffee_Qlty__by_Country.csv")

# Make sure there aren't any NA values disturbing the mean
quality |> summarise(across(starts_with('Score.'), mean))

# TODO describe this
quality |> summarise(min(Overall), max(Overall), mean(Overall))

# TODO describe this
quality |> summarise(across(starts_with('Score.'), list(min = min, max = max)))
