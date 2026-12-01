# Data Dictionary

## Coffee Exports

### data/clean/Coffee_Exports.csv:

| Variable | Description | Type | Units | Permitted Values | Missing Values | Source |
| --- | --- | --- | --- | --- | --- | --- |
| `Country` | Country in which the coffee was grown | Character | None | any country | Removed from clean data | Coffee_Exports.csv |
| `AmountExported` | The number of 60kg bags of green coffee exported between Mar 2023 and Feb 2024 | Integer | 60kg bags | 0+ | None | Coffee_Exports.csv |


## Coffee Quality

There are two files containing quality scores, but they share most of their variable definitions. First are the fields
that are unique to each file.  Below that, the common "score" fields are at the bottom.

### data/clean/Coffee_Quality__by_Country.csv:

| Variable | Description | Type | Units | Permitted Values | Missing Values | Source |
| --- | --- | --- | --- | --- | --- | --- |
| `Continent` | The continent in which the coffee was grown | Character | None | any continent | Removed from clean data | Coffee_Qlty.csv |
| `Country` | The country in which the coffee was grown | Character | None | any country | Removed from clean data | Coffee_Qlty.csv |
| [[Scores]](#score-variables) | (all quality scores, averaged per country) |


### data/clean/Coffee_Quality__by_Variety.csv:

| Variable | Description | Type | Units | Permitted Values | Missing Values | Source |
| --- | --- | --- | --- | --- | --- | --- |
| `Variety` | The coffee subspecies (varietal) being scored | Character | None | any coffee varietal (e.g. Bourbon, Geisha, SL28, etc.) | `NA` and `Other`, removed from clean data | Coffee_Qlty.csv |
| [[Scores]](#score-variables) | (all quality scores, averaged per varietal) |

### [Score Variables]:

Each of the scores below is the result of _averaging_ the scores of all coffees from the
raw dataset `Coffee_Qlty.csv`, grouped by Country or Variety.

| Variable | Description | Type | Units | Permitted Values | Missing Values | Source |
| --- | --- | --- | --- | --- | --- | --- |
| `Overall` | The average of _all_ below scores, per Country or Variety | Numeric | None | 0-10 | None | derived |
| `Score.Aroma` | The standard CQI _Aroma_ score | Numeric | None | 0-10 | None | derived |
| `Score.Flavor` | The standard CQI _Flavor_ score | Numeric | None | 0-10 | None | derived |
| `Score.Aftertaste` | The standard CQI _Aftertaste_ score | Numeric | None | 0-10 | None | derived |
| `Score.Acidity` | The standard CQI _Acidity_ score | Numeric | None | 0-10 | None | derived |
| `Score.Body` | The standard CQI _Body_ score | Numeric | None | 0-10 | None | derived |
| `Score.Balance` | The standard CQI _Balance_ score | Numeric | None | 0-10 | None | derived |
| `Score.Uniformity` | The standard CQI _Uniformity_ score | Numeric | None | 0-10 | None | derived |
| `Score.CleanCup` | The standard CQI _Clean Cup_ score | Numeric | None | 0-10 | None | derived |
| `Score.Sweetness` | The standard CQI _Sweetness_ score | Numeric | None | 0-10 | None | derived |
