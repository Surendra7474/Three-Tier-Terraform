resource "aws_wafv2_web_acl" "main" {

  name        = var.name
  description = var.description
  scope       = var.scope

  default_action {
    allow {}
  }


  # ----------------------------------
  # Blocklisted IP Addresses
  # ----------------------------------

  dynamic "rule" {

    for_each = var.enable_ip_blocklist ? [1] : []

    content {

      name     = "BlocklistedIPs"
      priority = 0

      action {
        block {}
      }

      statement {
        ip_set_reference_statement {
          arn = var.blocked_ip_set_arn
        }
      }

      visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = "BlocklistedIPs"
        sampled_requests_enabled   = true
      }
    }
  }


  # ----------------------------------
  # AWS Managed Rules
  # ----------------------------------

  dynamic "rule" {

    for_each = var.managed_rules

    content {

      name     = rule.key
      priority = rule.value.priority

      override_action {

        dynamic "none" {
          for_each = rule.value.action == "block" ? [1] : []
          content {}
        }

        dynamic "count" {
          for_each = rule.value.action == "count" ? [1] : []
          content {}
        }
      }

      statement {

        managed_rule_group_statement {
          name        = rule.value.name
          vendor_name = rule.value.vendor_name
        }
      }

      visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = rule.key
        sampled_requests_enabled   = true
      }
    }
  }


  # ----------------------------------
  # Rate-Based Rule
  # ----------------------------------

  dynamic "rule" {

    for_each = var.rate_limit.enabled ? [var.rate_limit] : []

    content {

      name     = "RateLimitRule"
      priority = rule.value.priority

      action {

        dynamic "block" {
          for_each = rule.value.action == "block" ? [1] : []
          content {}
        }

        dynamic "count" {
          for_each = rule.value.action == "count" ? [1] : []
          content {}
        }
      }

      statement {

        rate_based_statement {
          limit                 = rule.value.limit
          aggregate_key_type    = "IP"
          evaluation_window_sec = rule.value.evaluation_window_sec
        }
      }

      visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = "RateLimitRule"
        sampled_requests_enabled   = true
      }
    }
  }


  # ----------------------------------
  # Web ACL Monitoring
  # ----------------------------------

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = var.name
    sampled_requests_enabled   = true
  }

  tags = {
    Name = var.name
  }
}