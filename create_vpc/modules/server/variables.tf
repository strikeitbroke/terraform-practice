variable "subnet_id" {
  description = "The ID of the subnet where the EC2 instance will be launched"
  type        = string
}

variable "vpc_id" {
  description = "The ID of the VPC where the security group will be created"
  type        = string
}

variable "message" {
  description = "The message to display on the web page"
  type        = string
}

variable "name" {
  description = "name of the resource"
  type        = string
}
