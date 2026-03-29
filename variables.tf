variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR block"
  type        = list(string)
}

variable "private_subnet_cidr" {
  description = "Private subnet CIDR block"
  type        = list(string)
}

variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID for EKS cluster"
  type        = string
}


variable "subnet_id" {
  description = "subnet ID"
  type        = list(string)
}


variable "eks_cluster_name" {
  description = "Name of EKS cluster"
  type        = string
}


variable "cluster_version" {
  description = "EKS cluster version"
  type        = string
}


variable "node_groups" {
  description = "EKS node group configuration variable"

  type = map(
    object({
      instance_types = list(string)
      capacity_type  = string

      scaling_config = object({
        desired_size = number
        max_size     = number
        min_size     = number
      })
    })
  )
}