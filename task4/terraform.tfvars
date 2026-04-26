vpc_cidr            = "10.0.0.0/16"
subnet_count        = 4 #learned the hard way after trying to use 2 -> at least two subnets in two different Availability Zones must be specified
instance_type       = "t2.micro"
associate_public_ip = true
min_instances       = 1
max_instances       = 3