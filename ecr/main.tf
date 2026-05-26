locals {
  wallet_services = [
    "ifx-wallet/ifx_wallet_cloud_config_server",
    "ifx-wallet/ifx_wallet_admin_portal_service",
    "ifx-wallet/ifx-wallet-user-service",
    "ifx-wallet/ifx_fcm_notification_service",
    "ifx-wallet/ifx_token_connector_service"
  ]

  token_services = [
    "ifx-token/ifx_token_request_cloud_config_server",
    "ifx-token/ifx_tr_statistics_report_service",
    "ifx-token/chatak-se-vts-simulator",
    "ifx-token/ifx_tr_se_profile_onboarding_service",
    "ifx-token/ifx_mdes_connector_service",
    "ifx-token/ifx_token_connector_service",
    "ifx-token/ifx_vts_connector_service",
    "ifx-token/chatak-se-mdes-simulator",
    "ifx-token/ifx_token_requestor_service",
    "ifx-token/ifx_tr_oem_onboarding_service",
    "ifx-token/ifx_tr_dsems_script_onboarding_service",
    "ifx-token/ifx_tr_user_service",
    "ifx-token/ifx_mdes_notification_service"
  ]

  oem_portal_services = [
    "ifx-oem-portal/oem-portal"
  ]

  tr_portal_services = [
    "ifx-tr-portal/tr-portal"
  ]

  all_services = concat(local.wallet_services, local.token_services, local.oem_portal_services, local.tr_portal_services)
}

resource "aws_ecr_repository" "repositories" {
  for_each = toset(local.all_services)

  name                 = each.key
  image_tag_mutability = "MUTABLE"
  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Project     = "ifx"
    Environment = var.ENVIRONMENT
    Name        = each.key
  }
}

resource "aws_ecr_lifecycle_policy" "lifecycle_policy" {
  for_each  = aws_ecr_repository.repositories

  repository = each.value.name

  policy = jsonencode({
    rules = [
      {
        rulePriority = 1
        description = "Retain last 15 tagged images with all tags"
        selection = {
          tagStatus = "tagged"
          countType = "imageCountMoreThan"
          countNumber = 15
          tagPrefixList = []
        }
        action = {
          type = "expire"
        }
      },
      {
        rulePriority = 2
        description = "Remove untagged images older than 1 day"
        selection = {
          tagStatus = "untagged"
          countType = "sinceImagePushed"
          countNumber = 1
          countUnit = "days"
        }
        action = {
          type = "expire"
        }
      }
    ]
  })
}
