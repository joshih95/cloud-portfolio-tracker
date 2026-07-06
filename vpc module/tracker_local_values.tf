# define local values in terraform
locals {
  owners = var.business
  enviornment =var.env
  name = "${var.business}-${var.env}"
  #name = "${locals.owners}-${locals.enviornment}"
  common_tags = {
    owners = local.owners
    enviorment = local.enviornment 
  }
}