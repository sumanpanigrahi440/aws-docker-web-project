🚀 AWS Highly Available Web Application Deployment

A resilient, containerized web infrastructure on AWS featuring custom VPC networking, Docker Compose orchestration, automated shell deployments, and S3-backed disaster recovery.

---

## 📌 Architecture Diagram

```text
                           Internet (Client Browser)
                                      │
                                      ▼
                          [ Internet Gateway (IGW) ]
                                      │
                     ┌────────────────┴────────────────┐
                     │           Custom VPC            │
                     │                                 │
                     │    ┌───────────────────────┐    │
                     │    │     Public Subnet     │    │
                     │    │                       │    │
                     │    │  [ Security Group ]   │    │
                     │    │  (Inbound: 22, 80)    │    │
                     │    │           │           │    │
                     │    │     [ EC2 Ubuntu ]    │    │
                     │    │           │           │    │
                     │    │    [ Docker Host ]    │    │
                     │    │           │           │    │
                     │    │     ┌─────┴─────┐     │    │
                     │    │     │ Nginx App │     │    │
                     │    │     │ Container │     │    │
                     │    │     └───────────┘     │    │
                     │    └───────────────────────┘    │
                     └────────────────┬────────────────┘
                                      │
                            [ IAM Role / S3 Sync ]
                                      │
                                      ▼
                              [ Amazon S3 ]
                          (Backup / Storage Layer)

## 🛠️ Tools & Technologies Used

AWS VPC                    -	Isolated custom network setup
aWS Public Subnet          -	Hosting public-facing EC2 server
AWS Internet Gateway (IGW) -	Inbound and outbound internet connectivity
AWS Route Table            -	Directing network traffic to Internet Gateway
AWS Security Group         -	Firewall controlling Port 22 (SSH) and Port 80 (HTTP)
Amazon EC2                 -	Ubuntu virtual server for running the application
Amazon EBS                 -	Persistent block storage for the EC2 server
Amazon S3                  -	Cloud storage for application and configuration backups
AWS IAM                    -	Secure, keyless EC2-to-S3 access via IAM Role
Docker	                   -    Containerizing the Nginx web application
Docker Compose             -	Single-command container deployment and orchestration
Nginx                      -	High-performance web server and reverse proxy
Ubuntu Linux               -	Server operating system and runtime environment
Bash Shell Scripting       -	Deployment (deploy.sh) and backup (backup.sh) automation
Git & GitHub               -	Source code management and CI/CD code pull
HTML5 & Bootstrap 5        -	Responsive web application user interface