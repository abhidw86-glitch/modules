variable "create_RG" {
  description = "Whether Resource Groups should be created."
  type        = bool
  default     = false
}

variable "RG" {
  description = "Resource Groups to create."

  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))

  default = {}
}