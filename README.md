
# Highly Available Web Application on AWS

## Project Overview

Designed and implemented a highly available web application on AWS using two EC2 web servers deployed across separate Availability Zones behind an Application Load Balancer.

The project demonstrates cloud infrastructure provisioning, networking, load balancing, high availability, security configuration and infrastructure troubleshooting.

- **Region:** Asia Pacific (Mumbai) — ap-south-1
- **Operating System:** Ubuntu
- **Web Server:** Nginx
- **Project Status:** In Progress — Monitoring and Notifications Pending

## Architecture Diagram

```mermaid
graph TD
    Internet((Internet)) --> IGW[Internet Gateway]
    IGW --> ALB[Application Load Balancer]
    ALB --> TG[Target Group]

    subgraph VPC["Custom VPC - 10.0.0.0/16"]
        subgraph AZ1["Availability Zone - ap-south-1a"]
            PubA["Public Subnet 1"]
            Web1["EC2 Web Server 1 - Nginx"]
            PrivA["Private Subnet 1"]
            PubA --- Web1
        end

        subgraph AZ2["Availability Zone - ap-south-1b"]
            PubB["Public Subnet 2"]
            Web2["EC2 Web Server 2 - Nginx"]
            PrivB["Private Subnet 2"]
            PubB --- Web2
        end

        TG --> Web1
        TG --> Web2
    end

    ALB -. Planned .-> CW[CloudWatch Alarm]
    CW -. Planned .-> SNS[SNS Email Notification]
```

## AWS Services Used

| AWS Service | Purpose | Status |
|---|---|---|
| Amazon VPC | Custom isolated virtual network | Completed |
| Public and Private Subnets | Network segmentation across two AZs | Completed |
| Internet Gateway | Internet connectivity | Completed |
| Route Table | Network traffic routing | Completed |
| Amazon EC2 | Hosting web servers | Completed |
| Security Groups | Controlling network access | Completed |
| Application Load Balancer | Distributing incoming HTTP traffic | Completed |
| Target Group | Registering servers and monitoring health | Completed |
| Amazon CloudWatch | Infrastructure monitoring and alarms | Pending |
| Amazon SNS | Email notifications | Pending |

## Implementation

### 1. VPC and Network Configuration

- Created a custom VPC with CIDR block `10.0.0.0/16`.
- Created two public and two private subnets.
- Distributed subnets across `ap-south-1a` and `ap-south-1b`.
- Attached an Internet Gateway.
- Configured a public route table with `0.0.0.0/0` pointing to the Internet Gateway.
- Enabled auto-assign public IPv4 addresses on both public subnets.
- Avoided deploying a NAT Gateway to reduce project costs.

### 2. EC2 Web Server Deployment

- Launched two Ubuntu EC2 instances across separate Availability Zones.
- Installed and configured Nginx using EC2 user data.
- Configured HTTP access through security groups.
- Deployed separate web pages to identify each server.
- Verified web server accessibility using public IPv4 addresses.

User data script: [scripts/user-data.sh](scripts/user-data.sh)

### 3. Application Load Balancer

- Configured an Application Load Balancer across two Availability Zones.
- Configured HTTP traffic forwarding to the target group.
- Registered both EC2 web servers as targets.
- Verified target health status.
- Tested load balancing using the ALB DNS endpoint.
- Verified responses from both web servers.

### 4. Monitoring and Notifications

The following tasks are planned:

- Configure Amazon CloudWatch monitoring.
- Create CloudWatch alarms for selected infrastructure metrics.
- Configure an Amazon SNS topic.
- Subscribe an email endpoint.
- Test alarm notifications.

## Project Screenshots

### 1. VPC Resource Map

Custom VPC architecture with public and private subnets across two Availability Zones.

![VPC Resource Map](screenshots/01-vpc-resource-map.png)

### 2. Public Route Table

Public route table configured with internet connectivity through the Internet Gateway.

![Public Route Table](screenshots/02-public-route-table.png)

### 3. Security Group Configuration

Inbound HTTP access configured on port 80.

![Security Group](screenshots/03-security-group-http.png)

### 4. Private Subnet Troubleshooting

Identified a network connectivity issue caused by launching a web server in a private subnet without internet access.

![Private Subnet Troubleshooting](screenshots/04-problem-private-subnet.png)

### 5. EC2 Web Server 1

Successfully deployed and verified the first Nginx web server.

![Web Server 1](screenshots/05-web-server-1.png)

### 6. EC2 Web Server 2

Successfully deployed and verified the second Nginx web server.

![Web Server 2](screenshots/06-web-server-2.png)

### 7. Load Balancer Verification — Server 1

Verified a response from the first EC2 web server through the Application Load Balancer.

![Load Balancer Server 1](screenshots/07-load-balancer-refresh-1.png)

### 8. Load Balancer Verification — Server 2

Verified a response from the second EC2 web server through the same load balancer endpoint.

![Load Balancer Server 2](screenshots/08-load-balancer-refresh-2.png)

### 9. Target Group Health Status

Verified the healthy status of registered EC2 web servers.

![Target Group Health](screenshots/09-target-group-healthy.png)

## Troubleshooting and Resolution

| Issue | Root Cause | Resolution |
|---|---|---|
| Website unreachable | EC2 instance deployed in a private subnet without internet access | Relaunched the instance in a public subnet |
| Website not accessible from browser | Private IPv4 address used instead of public IPv4 | Used the public IPv4 address |
| Nginx page not loading | Missing inbound HTTP rule | Allowed HTTP traffic on port 80 |
| EC2 instance had no public IP | Auto-assign public IPv4 was disabled | Enabled auto-assign public IPv4 and relaunched the instance |

## Project Progress

- [x] Custom VPC configuration
- [x] Public and private subnet creation
- [x] Internet Gateway configuration
- [x] Route table configuration
- [x] Security group configuration
- [x] EC2 instance deployment
- [x] Nginx installation and configuration
- [x] Application Load Balancer configuration
- [x] Target group configuration
- [x] Target health verification
- [x] Load balancing verification
- [ ] CloudWatch monitoring and alarms
- [ ] SNS email notifications
- [ ] Alarm notification testing

## Key Learnings

- AWS VPC architecture and network segmentation.
- Public and private subnet configuration.
- Internet Gateway and route table management.
- EC2 provisioning and automated web server installation.
- Linux-based web server administration.
- Security group and HTTP traffic configuration.
- Application Load Balancer and target group management.
- Multi-AZ infrastructure deployment.
- Infrastructure and network connectivity troubleshooting.
- AWS resource management and cost awareness.
- Git and GitHub project documentation.

## Repository Structure

```text
AWS-highly-available-web-app/
|
|-- screenshots/
|   |-- 01-vpc-resource-map.png
|   |-- 02-public-route-table.png
|   |-- 03-security-group-http.png
|   |-- 04-problem-private-subnet.png
|   |-- 05-web-server-1.png
|   |-- 06-web-server-2.png
|   |-- 07-load-balancer-refresh-1.png
|   |-- 08-load-balancer-refresh-2.png
|   |-- 09-target-group-healthy.png
|
|-- scripts/
|   |-- user-data.sh
|
|-- README.md
```

## Future Improvements

- Implement CloudWatch alarms and SNS notifications.
- Configure Auto Scaling Groups for dynamic scaling.
- Deploy application servers in private subnets.
- Restrict backend HTTP access to the load balancer security group.
- Implement HTTPS using AWS Certificate Manager.
- Perform controlled failover testing.
- Automate infrastructure deployment using Terraform.

## Cost Management and Cleanup

To avoid unnecessary AWS charges, delete unused resources after completing project testing:

1. Delete the Application Load Balancer.
2. Delete the target group.
3. Terminate EC2 instances.
4. Delete unused EBS volumes and release unused Elastic IP addresses, if applicable.
5. Delete CloudWatch alarms and SNS resources after testing, if created.
6. Delete unused security groups.
7. Delete custom subnets and route tables.
8. Detach and delete the Internet Gateway.
9. Delete the custom VPC.
10. Review the AWS Billing Dashboard for unexpected charges.

AWS resources may incur charges depending on usage and account eligibility.

## Author

**Ashish Kiran Gawali**

MCA Graduate | Cloud Computing | AWS | Linux | IT Infrastructure

GitHub: [ashu4984](https://github.com/ashu4984)

---

This project was developed for hands-on learning and practical implementation of AWS cloud infrastructure, networking, high availability and load balancing.
