# The hive service. This file describes what should exist.

# Keeps one weight a day for every hive.
module "weight_store" {
  source     = "./parts/store"
  name       = "hive_weights"
  keep_years = 10
}

# Sends the beekeeper a message when a hive loses weight fast.
module "weight_alarm" {
  source       = "./parts/alarm"
  loss_kg      = 1.5
  within_hours = 1
}
