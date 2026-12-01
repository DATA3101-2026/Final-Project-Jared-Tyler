library(RKaggle)

if (!dir.exists('./data/raw')) dir.create('./data/raw', recursive = TRUE)

FetchQualityData <- function() {
	all_CQI_datasets <- RKaggle::get_dataset('adampq/coffee-quality-with-locations-of-origin')
	write.csv(all_CQI_datasets$Coffee_Qlty, './data/raw/Coffee_Qlty.csv', row.names = FALSE)
}

ParseExportsData <- function() {
	# Copy & Paste table of countries and quantities from PDF before reading this file!
	dirty_exports <- read_file('./data/.do_not_delete/Coffee_Exports.txt')
	
	all_lines <- strsplit(dirty_exports, '\n')[[1]]
	raw_exports <- all_lines |> 
		str_match('^(.+?) ([AR/]+) ([0-9,]+) ([0-9,]+) ([0-9,]+) ([0-9,]+) ([0-9,]+) ([0-9,]+)$') |> 
		as_tibble(.name_repair = 'minimal') |> 
		set_names('match', 'Country', 'Species', 'Feb24', 'Oct23.Feb24', 'Mar23.Feb24', 'Feb23', 'Oct22.Feb23', 'Mar22.Feb23') |> 
		select(!match)
	
	write.csv(raw_exports, './data/raw/Coffee_Exports.csv', row.names = FALSE)
}
