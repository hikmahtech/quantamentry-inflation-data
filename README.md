# Quantamentry inflation data

Inflation by country as plain CSV files, refreshed every day from
[quantamentry.com](https://www.quantamentry.com/screens).

Each file is one ranked list. Every row carries the country's ISO 3166-1 alpha-3
code and the month of the consumer price print the figure comes from. Countries
publish on different schedules, so months differ from row to row.

| File | What it lists | Live page |
|---|---|---|
| `data/highest-inflation.csv` | Year-over-year inflation for every country with a monthly print in the last six months, highest first | [page](https://www.quantamentry.com/screens/highest-inflation) |
| `data/lowest-inflation.csv` | The same, lowest first, without countries where prices are falling | [page](https://www.quantamentry.com/screens/lowest-inflation) |
| `data/deflation.csv` | Countries where prices are lower than a year ago, with the number of monthly prints in a row below zero | [page](https://www.quantamentry.com/screens/deflation) |
| `data/double-digit-inflation.csv` | Countries with inflation of 10% or more | [page](https://www.quantamentry.com/screens/double-digit-inflation) |
| `data/inflation-rising.csv` | Countries whose rate rose 0.5 points or more between their last two monthly prints | [page](https://www.quantamentry.com/screens/inflation-rising) |
| `data/inflation-falling.csv` | Countries whose rate fell 0.5 points or more between their last two monthly prints | [page](https://www.quantamentry.com/screens/inflation-falling) |
| `data/inflation-since-2020.csv` | Price change from January 2020 to the newest print | [page](https://www.quantamentry.com/screens/inflation-since-2020) |
| `data/hyperinflation.csv` | Three-year cumulative inflation against the 100% line in IAS 29 and ASC 830 | [page](https://www.quantamentry.com/screens/hyperinflation) |
| `data/hyperinflation-watchlist.csv` | Economies between 70% and 100% on that test, or that crossed 100% in the last twelve months | [page](https://www.quantamentry.com/screens/hyperinflation-watchlist) |

## Columns

- `rank`, `country`, `iso3`: position in the list, the country's name and its ISO code.
- `yoy_pct`: consumer prices against the same month a year earlier, in percent.
- `cum_3y_pct`: prices against the same month three years earlier, in percent.
- `month`: the month of the print, as `YYYY-MM`. This is not the date of the file.
- `previous_yoy_pct`, `previous_month`, `change_points`: the print before, and the move in percentage points.
- `since_jan_2020_pct`, `level_jan_2020_is_100`: the price change since January 2020, and what 100 then costs at the newest print.
- `months_below_zero`: monthly prints in a row with `yoy_pct` below zero, ending at `month`.
- `against_100_line`: where `cum_3y_pct` sits against the 70% and 100% lines.

An empty cell means the figure is withheld, never zero. A figure is withheld when
the index was rebased inside the window, a month is missing, or the print is far
from the IMF's annual figures. Countries with no monthly index in the last six
months are not listed.

## Source and method

Every figure is computed from the country's national consumer price index (all
items) as republished by [ILOSTAT](https://ilostat.ilo.org/), the International
Labour Organization's statistics service. Quantamentry computes the changes and
runs the checks. The method is at
[quantamentry.com/methodology](https://www.quantamentry.com/methodology).

This is arithmetic on published price indices. It is not an official list, and
it is not accounting, tax or investment advice. The hyperinflation files show the
quantitative test only; they are not a determination under IAS 29 or ASC 830.

## History

The files are overwritten once a day by a GitHub Action, and a commit is made
only when a number changed. The git history of `data/` is therefore the history
of the lists: `git log -p data/deflation.csv` shows who entered and left.

## Licence and credit

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). You may reuse and
adapt the data, including commercially, if you give credit:

> Source: ILOSTAT national CPI, computed by Quantamentry (quantamentry.com).

## Other ways to get it

- The same files straight from the site: add `.csv` or `.md` to a list's address,
  for example `https://www.quantamentry.com/screens/deflation.csv`.
- An MCP server for AI assistants, no key needed:
  `https://www.quantamentry.com/api/mcp`, tool `get_inflation_screen`.
- An inflation calculator per country:
  [quantamentry.com/tools/inflation-calculator](https://www.quantamentry.com/tools/inflation-calculator).

Built by [Hikmah Technologies](https://www.hikmahtechnologies.com).
