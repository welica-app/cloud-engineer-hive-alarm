# A stand-in for a real store in a cloud. It gets an id when it is made.

variable "name" {
  type = string
}

variable "keep_years" {
  type = number
}

resource "terraform_data" "store" {
  input            = { name = var.name, keep_years = var.keep_years }
  triggers_replace = var.name
}
