resource "terraform_data" "portfolio" {
  input = {
    projeto    = "DevOps Pipeline Lab"
    ambiente   = "local"
    ferramenta = "Terraform"
  }
}

