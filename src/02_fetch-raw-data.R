library(RKaggle)

# library(httr2)
# library(RJSONIO)

all_CQI_datasets <- RKaggle::get_dataset('adampq/coffee-quality-with-locations-of-origin')
write.csv(all_CQI_datasets$Coffee_Qlty, './data/raw/Coffee_Qlty.csv', row.names = FALSE)
