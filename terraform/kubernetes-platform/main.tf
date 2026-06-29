
### VPC

module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = "kubernetes-vpc-${var.environment}"
  cidr = var.vpc_cidr

  azs             = var.vpc_azs
  private_subnets = var.vpc_private_subnet_cidrs 
  public_subnets  = var.vpc_public_subnet_cidrs

  enable_nat_gateway = true

}


### EKS

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = "app-cluster-${var.environment}"
  kubernetes_version = var.eks_kubernetes_version

  endpoint_public_access = false
  enable_cluster_creator_admin_permissions = true

  control_plane_scaling_config = {
    tier = var.eks_control_plane_tier
  }

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

}


resource "aws_ecr_repository" "app_repo" {
  name                 = "my-app-repo"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "AES256"
  }

}

output "ecr_repository_url" {
  value = aws_ecr_repository.app_repo.repository_url
}