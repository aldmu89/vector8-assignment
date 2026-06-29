variable "region" {
    type = string
    default = "eu-central-1" 
}

variable "environment"{
    type = string
    default = "dev"
}

variable "vpc_cidr" {
  type = string
}

variable "vpc_azs" {
  type = list(string)
  default = ["eu-central-1a", "eu-central-1b"]
}

variable "vpc_private_subnet_cidrs" {
  type = list(string)
}

variable "vpc_public_subnet_cidrs" {
  type = list(string)
}


variable "eks_control_plane_tier"{
    type = string
    default = "tier-xl"
}

variable "eks_kubernetes_version"{
    type = string
    default = "1.33"
}