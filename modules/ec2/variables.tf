variable "server_name" {
  type        = string
  description = "The name of the server"
}

variable "instance_type" {
  type    = string
  default = "t3.nano"
}

variable "ami" {
  type        = string
  default     = "ubuntu24"
  description = "The AMI to use for the instance"
}

variable "root_block_device_size" {
  type        = number
  default     = 10
  description = "The size of the root block device"
}

variable "user_data" {
  type        = string
  default     = ""
  description = "The user data to pass to the instance"
}