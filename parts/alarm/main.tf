# A stand-in for a real alarm in a cloud. It reads the scales every 15 minutes.

variable "loss_kg" {
  type = number
}

variable "within_hours" {
  type = number
}

resource "terraform_data" "alarm" {
  input = { loss_kg = var.loss_kg, within_hours = var.within_hours }
}
