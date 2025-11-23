module "dev-infra"{
source="./infra-app"
env="dev"
instance_count="1"
instance_type="t3.micro"
ami_id="ami-0f5fcdfbd140e4ab7"
volume-size= 10
hash_key= "StudentID"
bucket-name= "infra-app-qwerty"
}
module "stage-infra"{
source="./infra-app"
env="stg"
instance_count="1"
instance_type="t3.micro"
ami_id="ami-0f5fcdfbd140e4ab7"
volume-size= 10
hash_key= "StudentID"
bucket-name= "infra-app-qwerty"
}
module "production-infra"{
source="./infra-app"
env="prd"
instance_count="2"
instance_type="t3.micro"
ami_id="ami-0f5fcdfbd140e4ab7"
volume-size= 10
hash_key= "StudentID"
bucket-name= "infra-app-qwerty"
}