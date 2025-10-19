

This project although some missing pieces, is an archetype that enables building:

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



![VPC Private/Public Subnet Multi-AZ Architecture](img/vpc_private+public_subnet_multi-az_with_ec2_alb_vpce_ssm.drawio.png)


variables.tf - specify region and ec2 instance type.
main.tf - request the defined modules, adjust module calls in order to change some default configuration.