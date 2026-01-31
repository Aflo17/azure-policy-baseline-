resource "azurerm_resource_group" "bad_rg" {
  name     = "rg-should-fail-westus"
  location = "westus"

    tags ={
    Environment = "Test"
    CostCenter = "Test"
    Owner       = "Test"
  }  
}