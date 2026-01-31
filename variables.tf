variable "allowed_locations" {
  description = "Allowed Az regions for resource deployment"
  type        = list(string)
  default     = ["eastus"]
}

variable "required_tags" {
  description = "Tags required on all resources, enforeced via policy"
  type        = list(string)
  default     = ["Owner", "Environment", "CostCenter"]
}

variable "allowed_resource_types" {
  description = "Allow-list of resource types allowed for deployment"
  type        = list(string)
  default = [
    "Microsoft.resources/subscriptions/resourceGroups",
    "Microsoft.storgage/storageAccounts",
    "Microsoft.Network/virtualNetworks",
    "Microsoft.Network/networkSecurityGroups",
  ]
}