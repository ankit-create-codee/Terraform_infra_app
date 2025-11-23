variable "env" {
    description="Enter the environment for infra-app"
    type= string
}
variable "instance_count" {
    description="Enter the instance count for infra-app"
    type= number
}
variable "ami_id" {
    description="Enter the ami_id for infra-app"
    type= string
}
variable "instance_type" {
    description="Enter the instance type for infra-app"
    type= string
}
variable "volume-size"{
    description= "Enter the volume size for infra-app"
    type= number
}
variable "bucket-name"{
    description= "Enter the bucket name for infra-app"
    type= string
}
variable "hash_key"{
    description= "Enter the hash key for Dynamo-Db"
    type=string
}