resource "azurerm_resource_group" "policy_rg" {
  name     = "policy-baseline-rg"
  location = "eastus"

  tags = {
    Environment = "Test"
    CostCenter  = "Test"
    Owner       = "Test"
  }
} 