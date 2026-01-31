resource "azurerm_policy_definition" "allowed_locations" {
  name         = "deny-non-eastus-locations"
  policy_type  = "Custom"
  mode         = "All"
  display_name = "Deny resources outside allowed locations"
  description  = "Denies resources that are not deployed to the approved locations."

  policy_rule = file("${path.module}/policies/allowed-locations.json")

  parameters = jsonencode({
    listOfAllowedLocations = {
      type     = "Array"
      metadata = { displayName = "Allowed locations" }
    }
  })
}

resource "azurerm_policy_definition" "require_tags" {
  name         = "deny-missing-required-tags"
  policy_type  = "Custom"
  mode         = "All"
  display_name = "Deny resources missing required tags"
  description  = "Denies resources that do not have all required tags."

  policy_rule = file("${path.module}/policies/require-tags.json")

  parameters = jsonencode({
    requiredTags = {
      type     = "Array"
      metadata = { displayName = "Required tag names" }
    }
  })
}

resource "azurerm_policy_definition" "allowed_resource_types" {
  name         = "deny-disallowed-resource-types"
  policy_type  = "Custom"
  mode         = "All"
  display_name = "Deny disallowed resource types"
  description  = "Denies creation of resource types not in the allow-list."

  policy_rule = file("${path.module}/policies/allowed-resource-types.json")

  parameters = jsonencode({
    allowedTypes = {
      type     = "Array"
      metadata = { displayName = "Allowed resource types" }
    }
  })
}

resource "azurerm_subscription_policy_assignment" "baseline_assignment" {
  name                 = "assign-governance-baseline"
  display_name         = "Assign Governance Baseline (Free Tier)"
  description          = "Assigns initiative at subscription scope."
  policy_definition_id = azurerm_policy_set_definition.baseline.id
  subscription_id      = "/subscriptions/${data.azurerm_client_config.current.subscription_id}"

  parameters = jsonencode({
    allowedLocations     = { value = var.allowed_locations }
    requiredTags         = { value = var.required_tags }
    allowedResourceTypes = { value = var.allowed_resource_types }
  })
}
