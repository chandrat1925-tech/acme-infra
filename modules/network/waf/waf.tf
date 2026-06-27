resource "azurerm_web_application_firewall_policy" "waf_policy" {
    name                = var.waf_policy_name
    resource_group_name = var.rg_name
    location            = var.waf_location
    tags                = var.tags
    managed_rules {
    managed_rule_set {
      type                     = var.managed_rule_set_type
      version                  = var.managed_rule_set-version
      rule_group_override {
        rule_group_name        = var.rule_group_name
        disabled_rules         = var.disabled_rules
      }
    }
    exclusion {
      match_variable           = var.managed_rule_match_variable1
      selector                 = var.managed_rule_selector1
      selector_match_operator  = var.managed_rule_match_operator1
    }
    exclusion {
      match_variable           = var.managed_rule_match_variable2
      selector                 = var.managed_rule_selector2
      selector_match_operator  = var.managed_rule_match_operator2
    }
  }
     custom_rules {
    name                = var.custom_rule_name1
    priority            = var.priority1
    rule_type           = var.rule_type1

    match_conditions {
      match_variables {
        variable_name   = var.match_conditions_variable_name1
      }

      operator           = var.match_conditions_operator1
      negation_condition = var.match_negation_condition1
      match_values       = var.match_values1
    }

    action = var.action1
  }

  custom_rules {
    name      = var.custom_rule_name2
    priority  = var.priority2
    rule_type = var.rule_type2

    match_conditions {
      match_variables {
        variable_name = var.match_conditions_variable_name21
      }

      operator           = var.match_conditions_operator21
      negation_condition = var.match_negation_condition21
      match_values       = var.match_values21
    }

    match_conditions {
      match_variables {
        variable_name    = var.match_conditions_variable_name22
        selector         = var.match_variables_selector
      }

      operator           = var.match_conditions_operator22
      negation_condition = var.match_negation_condition22
      match_values       = var.match_values22

    
  }

  

  
action = var.action2
}
# policy_settings {
#     enabled                     = var.policy_setting_enable
#     mode                        = var.policy_setting_mode
#     request_body_check          = var.request_body_check
#     file_upload_limit_in_mb     = var.file_upload_limit_in_mb
#     max_request_body_size_in_kb = var.max_request_body_size_in_kb
#   }
}