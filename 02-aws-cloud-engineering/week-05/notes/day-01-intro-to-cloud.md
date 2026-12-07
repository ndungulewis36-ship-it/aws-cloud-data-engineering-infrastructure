# Module 01: Introduction to the Cloud (AWS Cloud Practitioner Essentials)

## 1. What is Cloud Computing?
Cloud computing is the on-demand delivery of IT resources (compute power, database storage, applications, and networking) over the internet with **pay-as-you-go pricing**. Instead of buying, owning, and maintaining physical data centers and servers, you access technology services on an as-needed basis from a cloud provider like Amazon Web Services (AWS).

### Cloud vs. On-Premises (CapEx vs. OpEx)
* **On-Premises (CapEx):** Requires heavy upfront capital expenditure to purchase hardware, provision capacity based on peak guesses, and maintain physical facilities.
* **Cloud Computing (OpEx):** Converts capital expense into operational/variable expense—you only pay for the compute and storage you actually consume.

---

## 2. Six Key Benefits of Cloud Computing
1. **Trade upfront expense for variable expense:** Pay only when you consume computing resources.
2. **Benefit from massive economies of scale:** High aggregate usage across hundreds of thousands of customers translates into lower pay-as-you-go prices.
3. **Stop guessing capacity:** Scale infrastructure up or down automatically to match actual demand—eliminating idle servers or capacity bottlenecks.
4. **Increase speed and agility:** Spin up new resources in minutes instead of waiting weeks for hardware procurement, accelerating experimentation and deployment.
5. **Stop spending money running and maintaining data centers:** Focus engineering effort on data pipelines, applications, and business value rather than racking and stacking servers.
6. **Go global in minutes:** Deploy applications in multiple AWS Regions around the world with a few clicks to provide lower latency to end users.

---

## 3. AWS Global Infrastructure
AWS hosts infrastructure across globally distributed physical locations designed for high availability and fault tolerance:

* **AWS Regions:** Physical geographical areas around the world (e.g., `us-east-1` in N. Virginia, `eu-west-1` in Ireland, `af-south-1` in Cape Town) where AWS clusters data centers.
  * *Region Selection Factors:* Compliance/data governance laws, proximity to users (latency), available AWS services, and pricing.
* **Availability Zones (AZs):** One or more discrete data centers with redundant power, networking, and connectivity within an AWS Region. AZs are physically separated (tens of miles apart) to isolate failures from disasters like floods or power outages, while remaining close enough for low-latency synchronous replication.
* **Edge Locations (Amazon CloudFront):** Globally distributed endpoints used to cache copies of content closer to end users for faster delivery.

---

## 4. The AWS Shared Responsibility Model
Security and compliance are shared between AWS and the customer—often summarized as **Security *of* the Cloud** vs. **Security *in* the Cloud**:

| Layer | Responsible Party | What It Covers |
|---|---|---|
| **Security *of* the Cloud** | **AWS** | Physical security of data centers, hardware/infrastructure, Regions, AZs, Edge Locations, and the virtualization layer (hypervisor). |
| **Security *in* the Cloud** | **Customer (You)** | Customer data encryption (at rest & in transit), IAM permissions/access management, OS patching (on EC2), firewall/Security Group rules, and network configuration. |

*(Note: For managed services like Amazon S3 or RDS, AWS handles underlying OS patching, while you remain responsible for data classification, access policies, and encryption settings.)*

---

## 5. Official Reference Links
* [What is Cloud Computing?](https://aws.amazon.com/what-is-cloud-computing/?nc1=f_cc)
* [AWS Shared Responsibility Model](https://aws.amazon.com/compliance/shared-responsibility-model/)
* [Regions and Availability Zones](https://aws.amazon.com/about-aws/global-infrastructure/regions_az/)
