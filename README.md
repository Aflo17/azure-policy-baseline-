# azure-policy-baseline-
deploying azure policies via terraform

# Azure Policy Governance Baseline (Free Tier)

## Overview
This project implements a **subscription-level governance baseline** using **Azure Policy** and **Terraform**, designed to enforce security and compliance controls **without deploying billable infrastructure**.

The solution demonstrates how **policy-as-code** can be used to proactively prevent misconfigurations by denying non-compliant resources *before* they are created, while remaining fully compatible with the **Azure free tier**.

All resources are managed using the **AzureRM v4** Terraform provider.

---

## Scope & Architecture
- **Azure Scope:** Single subscription
- **Policy Assignment Level:** Subscription
- **Management Groups:** Not used (by design)
- **Infrastructure Created:** Governance objects only (no compute, no storage)

---

## What Was Implemented

### Custom Azure Policies
Three custom Azure Policy definitions were created:

1. **Allowed Locations (Deny)**  
   Restricts all resource deployments to the `eastus` region only.

2. **Required Tags (Deny)**  
   Enforces the presence of the following tags on all resources:
   - `Owner`
   - `Environment`
   - `CostCenter`

3. **Allowed Resource Types (Deny)**  
   Implements an allow-list governance model, restricting deployments to explicitly approved resource types only.

---

### Policy Initiative (Policy Set)
The individual policies were bundled into a single custom initiative:

**Governance Baseline (Free Tier)**

This mirrors real-world enterprise governance patterns where multiple controls are managed and assigned as a unified baseline.

---

### Policy Assignment
The initiative was assigned at the **subscription level** using:

- `azurerm_subscription_policy_assignment`
- Dynamic subscription discovery via `azurerm_client_config`

No subscription IDs were hard-coded.

---

## Validation & Testing

All validation was performed using **intentionally non-compliant Terraform configurations** to confirm enforcement behavior while avoiding Azure costs.

### Test 1: Non-Approved Region
**Scenario:**  
Attempted to deploy a resource outside the `eastus` region.

**Result:**  
Deployment was denied by Azure Policy before resource creation.

---

### Test 2: Missing Required Tags
**Scenario:**  
Attempted to deploy a resource without the required tags.

**Result:**  
Deployment was denied due to missing tag enforcement.

---

**Result:**  
Deployment was denied by resource type governance.

---

### Compliance Confirmation
- Policy evaluations visible in the Azure Policy **Compliance Dashboard**
- Denied deployments logged in Azure Activity Logs
- No remediation or monitoring services enabled (free-tier safe)

---

## Repository Structure
```text
azure-policy-baseline/
├── assignments.tf
├── initiative.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── policies/
│   ├── allowed-locations.json
│   ├── require-tags.json
│   └── allowed-resource-types.json
├── non-compliant-rg.tf
├── non-compliant-tags.tf
└── README.md
