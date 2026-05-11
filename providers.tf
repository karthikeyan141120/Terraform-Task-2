# Mumbai Region
provider "aws" {
  alias  = "mumbai"
  region = var.mumbai_region
}

# Virginia Region
provider "aws" {
  alias  = "virginia"
  region = var.virginia_region
}