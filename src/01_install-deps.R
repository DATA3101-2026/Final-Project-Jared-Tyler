all_deps <- c('RKaggle', 'tidyverse', 'dplyr', 'ggplot2')

preinstalled <- installed.packages()[,"Package"]
missing_deps <- all_deps[!(all_deps %in% preinstalled)]

install.packages(missing_deps)
