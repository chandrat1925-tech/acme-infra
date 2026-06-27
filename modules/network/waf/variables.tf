variable "waf_policy_name"{}
variable "rg_name"{}
variable "waf_location"{}
variable "custom_rule_name1"{}
variable "priority1"{}
variable "rule_type1"{}
variable "match_conditions_variable_name1"{}
variable "match_conditions_operator1"{}
variable "match_negation_condition1"{}
variable "match_values1"{
    type = list(string)
}
variable "action1"{}
variable "custom_rule_name2"{}
variable "priority2"{}
variable "rule_type2"{}
variable "match_conditions_variable_name21"{}
variable "match_conditions_operator21"{}
variable "match_negation_condition21"{}
variable "match_values21"{
    type = list(string)
}
variable "match_conditions_variable_name22"{}
variable "match_variables_selector"{}
variable "match_conditions_operator22"{}
variable "match_negation_condition22"{}
variable "match_values22"{}
variable "action2"{}
# variable "policy_setting_enable"{}
# variable "policy_setting_mode"{}
# variable "request_body_check"{}
# variable "file_upload_limit_in_mb"{}
# variable "max_request_body_size_in_kb"{}
variable "managed_rule_match_variable1"{}
variable "managed_rule_selector1"{}
variable "managed_rule_match_operator1"{}
variable "managed_rule_match_variable2"{}
variable "managed_rule_selector2"{}
variable "managed_rule_match_operator2"{}
variable "managed_rule_set_type"{}
variable "managed_rule_set-version"{}
variable "rule_group_name"{}
variable "disabled_rules"{
    type = list(string)
}
variable "tags"{
    type = map(string)
}

