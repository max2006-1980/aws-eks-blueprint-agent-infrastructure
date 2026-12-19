
###  ---  Default Template  ---  ###
aws_region      = "eu-central-1" # \\\ eu-central-1
cluster_name    = "cluster-agent-infrastructure"
cluster_version = "1.35"

vpc_name = "agent-infrastructure"
igw_name = "agent-infrastructure"
nat_name = "agent-infrastructure"

instance_types  = ["c6a.2xlarge"] # /// 4CPU-16RAM t3.xlarge
node_group_desired_size = 2
node_group_min_size     = 2
node_group_max_size     = 7
