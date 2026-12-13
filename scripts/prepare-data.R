library(dplyr)
library(readr)

args <- commandArgs(trailingOnly = TRUE)
archive <- if (length(args) == 0) "data/f1db_csv.zip" else args[[1]]
if (!file.exists(archive)) {
  stop("Supply an Ergast CSV ZIP or a directory containing the three source CSVs.")
}

read_source <- function(filename, column_types) {
  source <- if (dir.exists(archive)) file.path(archive, filename) else unz(archive, filename)
  read_csv(source, col_types = column_types, na = c("", "\\N"), progress = FALSE)
}

races <- read_source("races.csv", cols_only(
  raceId = col_integer(), year = col_integer(), round = col_integer(),
  circuitId = col_integer()
)) |>
  filter(between(year, 2008, 2024))

results <- read_source("results.csv", cols_only(
  raceId = col_integer(), driverId = col_integer(), grid = col_integer(),
  position = col_integer(), points = col_double()
))

circuits <- read_source("circuits.csv", cols_only(
  circuitId = col_integer(), name = col_character()
))

entries <- results |>
  inner_join(races, by = "raceId", relationship = "many-to-one") |>
  left_join(circuits, by = "circuitId", relationship = "many-to-one") |>
  transmute(
    year, round, race_id = raceId, driver_id = driverId, circuit = name,
    grid, finish_position = position, points
  ) |>
  arrange(year, round, grid, driver_id)

if (nrow(entries) == 0 || anyNA(entries[c("circuit", "points")]) ||
    anyDuplicated(entries[c("race_id", "driver_id")]) > 0) {
  stop("Expected race results with circuit names, recorded points and unique race-driver pairs.")
}

dir.create("data", showWarnings = FALSE)
write_csv(entries, "data/race-entries-2008-2024.csv")
message(sprintf("Prepared %s driver-race entries across %s races.", nrow(entries), n_distinct(entries$race_id)))
