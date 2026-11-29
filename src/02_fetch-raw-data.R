library(RKaggle)

# library(httr2)
# library(RJSONIO)

FetchQualityData <- function() {
	all_CQI_datasets <- RKaggle::get_dataset('adampq/coffee-quality-with-locations-of-origin')
	write.csv(all_CQI_datasets$Coffee_Qlty, './data/raw/Coffee_Qlty.csv', row.names = FALSE)
}

ParseExportsData <- function() {
	# Copy & Paste table of countries and quantities from PDF before reading this file!
	dirty_exports <- read_file('./data/raw/Coffee_Exports.txt')
	
# 	dirty_exports <- 'Angola R 900 8,700 20,770 220 1,740 12,060
# Bolivia (Plurinational State of) A 5,700 30,962 39,737 6,499 25,227 43,895
# Brazil A/R 3,638,335 20,455,638 41,375,604 2,410,128 15,579,143 37,722,866
# '
	
	all_lines <- strsplit(dirty_exports, '\n')[[1]]
	raw_exports <- all_lines |> 
		str_match('^(.+?) ([AR/]+) ([0-9,]+) ([0-9,]+) ([0-9,]+) ([0-9,]+) ([0-9,]+) ([0-9,]+)$') |> 
		as_tibble(.name_repair = 'minimal') |> 
		set_names('match', 'Country', 'Species', 'Feb24', 'Oct23.Feb24', 'Mar23.Feb24', 'Feb23', 'Oct22.Feb23', 'Mar22.Feb23') |> 
		select(!match)
	
	write.csv(raw_exports, './data/raw/Coffee_Exports.csv', row.names = FALSE)
}
