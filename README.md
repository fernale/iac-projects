

Project1 is an archetype that enables building the AWS stack services described below using terraform. Take into account that important pieces are missing on the stack, which should be implemented on the upcoming interactions.

 - 1 VPC
 - 2 AZs
 - 1 public subnet on each AZ
 - 1 private subnet on each AZ
 - 1 routing table for each subnet
 - 1 Internet gateway
 - 1 EC2 instance on the public subnet (the image shows 2, sorry for that but I removed the second.)
 - 1 Security group for front ec2 instances, allowing traffic through ports 80 and 443
 - 1 ALB on the private subnet receiving traffic from front ec2 instances and forwarding to the backend ec2 instances
 - 2 Backend EC2 instances in the private subnet from each AZ accessible by VPCE
 - 1 Security group for backend ec2 instances allowing frontend inbound connections and VPCE outbound.
 - 3 vpc endpoints for private subnet maintainability with AWS Simple Systems Manager.
 - 1 SSM role attached to the EC2 instances



![Project1 Architecture](img/project1.png)

----
#### Configurations

variables.tf - specify profile, region and ec2 instance type.
main.tf - request the defined modules, if you prefer to change names, ips or something else, take a look.

#### Execution
Considering that terraform is installed the AWS CLI profile name declared on the variables.tf matches a valid one. Run:
```
terraform apply
```

The ec2 instance ids will be printed out as output, along with the public DNS from frontend ec2 instance.


use `aws ssm start-session --target {instanceId}  --region {region} --profile {profile}` to connect to the ec2 instances.
