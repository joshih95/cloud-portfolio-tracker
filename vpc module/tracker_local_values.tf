# define local values in terraform
locals {
  owners = var.business_department
  enviornment =var.enviornment
  name = "${var.business_department}-${var.enviornment}"
  #name = "${locals.owners}-${locals.enviornment}"
  common_tags = {
    owners = local.owners
    enviorment = local.enviornment 
  }
}