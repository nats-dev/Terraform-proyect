terraform {
  required_version = ">= 0.15"
  required_providers {
    google = "~> 6.0"
  }
}

terraform {
  backend "gcs" {
    bucket = "bltb-active-learning-tfstates"
    prefix = "terraform/formacion-ucm/$NAME/state"
  }
}