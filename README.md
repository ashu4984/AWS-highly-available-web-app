# AWS-highly-available-web-app
Two-tier web app on AWS using a custom VPC, EC2 in 2 Availability Zones, Application Load Balancer and CloudWatch alerts


# Highly Available Web Application on AWS

Goal: run 2 web servers in 2 Availability Zones behind a load balancer,
with monitoring alerts. Region: Asia Pacific (Mumbai).

**Status: in progress**

## Architecture (built so far)

```mermaid
graph TD
    Internet((Internet)) --> IGW[Internet Gateway]
    IGW --> RT[Public Route Table]
    RT --> PubA
    RT --> PubB
    subgraph VPC["Webapp-vpc (10.0.0.0/16)"]
        subgraph AZ1["Availability Zone ap-south-1a"]
            PubA["Public subnet 1"] --> Web1["EC2 web-1 (Nginx)"]
            PrivA["Private subnet 1"]
        end
        subgraph AZ2["Availability Zone ap-south-1b"]
            PubB["Public subnet 2"] --> Web2["EC2 web-2 (Nginx)"]
            PrivB["Private subnet 2"]
        end
    end
```

## What I built
- Custom VPC with 2 public and 2 private subnets (no NAT gateway, to avoid cost)
- Internet gateway and a public route table (0.0.0.0/0 to the gateway)
- 2 Ubuntu EC2 web servers in 2 Availability Zones
- Nginx installed automatically with a user data script (scripts/user-data.sh)
- Security group allowing HTTP on port 80
- Auto-assign public IP enabled on both public subnets

## Screenshots

### VPC resource map
![VPC resource map](screenshots/06-vpc-resource-map.png)

### Web server 1 and web server 2 (different hostnames)
![Web 1](screenshots/01-web-1-page.png)
![Web 2](screenshots/02-web-2-page.png)

### Security group (HTTP port 80)
![Security group](screenshots/03-security-group-http.png)

### Public route table
![Route table](screenshots/05-public-route-table.png)

## Problems I faced and how I fixed them
1. **Site can't be reached:** the server was in a private subnet with no
   internet access. The system log showed "Network is unreachable".
   ![Private subnet mistake](screenshots/04-problem-private-subnet.png)
   Fix: relaunched it in a public subnet with auto-assign public IP enabled.
2. **Browser could not open the site:** I was using the private IP.
   Fix: use the public IPv4 address.
3. **Nginx page not loading earlier:** the HTTP port 80 rule was missing.
   Fix: added an inbound HTTP rule in the security group.
   4. **Server had no public IP:** auto-assign public IP was off, so the
   server could not reach the internet or be opened from the browser.
   Fix: enabled auto-assign public IPv4 on both public subnets and relaunched.
   

## Next steps
- Application Load Balancer across both servers
- CloudWatch alarm and SNS email alert
- Cost note and cleanup steps

## Cleanup
Terminate the EC2 instances after each session to avoid cost.
