
variable "ami_id" {  
  type = string
  default = "ami-0220d79f3f480ecf5"
}

variable "instance" {
  type = string
  default = "t3.micro"

  validation {
    condition = contains(["t3.small","t3.micro"], var.instance_type)
    error_message= "Valid instance types are: t3.small, t3. micro"
  }
}

variable "sg_id" {
  type = list
}
variable "tags" {
  type = map
}