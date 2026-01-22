# Overview

This project demonstrates how to provision 5 EC2 instances using Terraform while running AWS services locally via LocalStack.
Terraform state is stored in a remote S3 backend hosted in LocalStack, allowing practice of remote state management without a real AWS account.

# Technologies Used

Terraform

LocalStack

AWS cli

Docker

# list of commands

## register a image

PS C:\Users\Asus> aws ec2 register-image `--name test-ami` --description "My test AMI"`--architecture x86_64` --root-device-name /dev/xvda`--virtualization-type hvm` --block-device-mappings 'DeviceName=/dev/xvda,Ebs={VolumeSize=8,DeleteOnTermination=true,VolumeType=gp2}'`--endpoint-url http://localhost:4566`
--region us-east-1

> > {

    "ImageId": "ami-de70241c"

}

## get all the images created by urself in table

PS C:\Users\Asus> aws ec2 describe-images `  --owners self`
--query "Images[*].[ImageId,Name,State,CreationDate]" `  --output table`
--endpoint-url http://localhost:4566 `
--region us-east-1

---

| DescribeImages |
+------------------+--------------------------------+------------+----------------------------------+
| ami-07b643b5e45e| amazonlinux-2 | available | 2025-09-17T10:07:33.249829688Z |
| ami-df5de72bdb3b| ubuntu-22.04-jammy-jellyfish | available | 2025-09-17T10:07:30.857250376Z |
| ami-024f768332f0| amazonlinux-2023 | available | 2025-09-17T10:07:26.745727987Z |
| ami-2bbd9113 | test-ami | available | 2026-01-21T16:05:03.000Z |
| ami-de70241c | test-ami | available | 2026-01-21T16:05:13.000Z |
+------------------+--------------------------------+------------+----------------------------------+

## create s3 bucket using cli

aws s3api create-bucket `  --bucket test-bucket-123`
--endpoint-url http://localhost:4566 `
--region us-east-1
here
CLI works but Terraform doesn't. This is a known compatibility issue between Terraform AWS provider 5.0+ and LocalStack S3.
