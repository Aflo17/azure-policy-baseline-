output "subscription_id" {
  value = data.azurerm_client_config.current.subscription_id
}

output "policy_initiative_id" {
  value = azurerm_policy_set_definition.baseline.id
}

output "policy_assignment_id" {
  value = azurerm_subscription_policy_assignment.baseline_assignment.id
}
