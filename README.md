######## This Is my AWS Terraform Project #########
# AWS Terraform: EC2 Infrastructure Automation

## Project Overview
# This project is an evolution of my previous infrastructure work. My first project established the foundation. This project focused on the **automating the deployment of an EC2 instance** using terraform.

# I moved from manual configuration to Infrastructure as code (IaC). I've improved the repeatability and scalability of my cloud deployments.


## Key Improvements 

* ** Refined Configuration:** Optimized the Terraform resource definitions for cleaner deployment.
* ** Security Hardining:** Implemented stricter security group rules compared to the initial build.
* ** Best Practices:** Integrated proper '.gitignore' management to exclude state files and sensitive credentials.

## Prerequisites
* [Terraform](https://www.terraform.io/downloads.html) installed.
* [AWS CLI](htpps://aws.amazon.com/cli/) configured.

## How to use
1. Clone this repository.
2. Run 'terraform init'
3. Run 'terraform plan' to view the chnages.
4. Run 'terraform apply' to deploy your infrastructure

*Note: Sensitave files such as '*.tfstate' and private '.pem' keys are excluded from this repository for security.*
