resource "azurerm_policy_set_definition" "baseline" {
  name         = "policyset-governance-baseline"
  policy_type  = "Custom"
  display_name = "Governance Baseline (Free Tier)"
  description  = "Baseline governance controls: allowed locations, required tags, allowed resource types."

  parameters = jsonencode({
    allowedLocations = {
      type         = "Array"
      metadata     = { displayName = "Allowed Locations" }
      defaultValue = var.allowed_locations
    }
    requiredTags = {
      type         = "Array"
      metadata     = { displayName = "Required Tags" }
      defaultValue = var.required_tags
    }
    allowedResourceTypes = {
      type         = "Array"
      metadata     = { displayName = "Allowed Resource Types" }
      defaultValue = var.allowed_resource_types
    }
  })

  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.allowed_locations.id
    reference_id         = "allowedLocations"
    parameter_values = jsonencode({
      listOfAllowedLocations = { value = "[parameters('allowedLocations')]" }
    })
  }

  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.require_tags.id
    reference_id         = "requireTags"
    parameter_values = jsonencode({
      requiredTags = { value = "[parameters('requiredTags')]" }
    })
  }

  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.allowed_resource_types.id
    reference_id         = "allowedResourceTypes"
    parameter_values = jsonencode({
      allowedTypes = { value = "[parameters('allowedResourceTypes')]" }
    })
  }
}
