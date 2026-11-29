# TODO wrap their work in functions and call them here? installDeps, fetchQuality, fetchProd, cleanQuality, cleanProd
source('./src/01_install-deps.R', catch.aborts = TRUE)

# source('./src/02_fetch-raw-data.R', catch.aborts = TRUE)
# FetchQualityData()
# ParseExportsData()

source('./src/03_clean-data.R', catch.aborts = TRUE)
CleanQualityData()
CleanExportsData()

source('./src/04_plots.R', catch.aborts = TRUE)
