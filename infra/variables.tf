variable "ambiente" {
  description = "Nome do ambiente: dev ou prod"
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.ambiente)
    error_message = "Use dev ou prod."
  }
}
