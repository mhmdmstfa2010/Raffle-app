# 🎲 Serverless Raffle Application

A complete serverless raffle application built on AWS infrastructure, allowing users to apply for raffles and administrators to draw winners.

## 🌟 Features

- **📝 Apply to Raffle**: Users can submit their information through a web form
- **🎯 Draw Winners**: Administrators can conduct raffle draws with real-time results
- **📊 Live Count**: View the total number of participants
- **🔒 Secure**: HTTPS enabled with ACM certificates
- **⚡ Fast**: CloudFront CDN for global performance
- **📱 Responsive**: Mobile-friendly Bootstrap UI
- **🔧 Serverless**: Fully serverless architecture with auto-scaling

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Route53 DNS   │    │   CloudFront    │    │   S3 Website    │
│  jepreel710.link│───▶│     CDN         │───▶│ Static Hosting  │
└─────────────────┘    └─────────────────┘    └─────────────────┘
                                │
                                ▼
                       ┌─────────────────┐
                       │  API Gateway    │
                       │  HTTP API       │
                       └─────────────────┘
                                │
                    ┌───────────┼───────────┐
                    ▼           ▼           ▼
            ┌─────────────┐ ┌─────────────┐ ┌─────────────┐
            │   Lambda    │ │   Lambda    │ │   Lambda    │
            │apply-raffle │ │count-raffle │ │ draw-raffle │
            └─────────────┘ └─────────────┘ └─────────────┘
                    │           │           │
                    └───────────┼───────────┘
                                ▼
                       ┌─────────────────┐
                       │   DynamoDB      │
                       │ jepreel710_raffle│
                       └─────────────────┘
```

## 🛠️ Technology Stack

### AWS Services
- **Lambda**: Serverless compute (Node.js 22.x)
- **API Gateway**: HTTP API with CORS support
- **DynamoDB**: NoSQL database for raffle data
- **S3**: Static website hosting and file storage
- **CloudFront**: Content Delivery Network
- **Route53**: DNS management
- **ACM**: SSL/TLS certificates
- **IAM**: Identity and Access Management
- **CloudWatch**: Logging and monitoring

### Frontend
- **HTML5**: Modern semantic markup
- **CSS3**: Bootstrap 5 for responsive design
- **JavaScript**: ES6+ with Fetch API
- **Bootstrap Icons**: Beautiful UI elements

### Infrastructure as Code
- **Terraform**: Complete infrastructure automation
- **Modular Design**: Reusable Terraform modules

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate permissions
- Terraform >= 1.0
- Node.js 22.x (for local development)

### 1. Clone the Repository
```bash
git clone <your-repo-url>
cd raffle-app
```

### 2. Configure Variables
Edit `terraform.tfvars`:
```hcl
# Domain configuration
domain_name = "yourdomain.com"

# Bucket names (must be globally unique)
raffle_bucket_name = "your-raffle-bucket"
website_bucket_name = "yourdomain.com"

# File paths
raffle_bucket_path = "./modules/s3/RootCA.pem"
website_apply_path = "./modules/s3/apply.html"
website_draw_path = "./modules/s3/draw.html"

# API configuration
api_name = "your-raffle-api"
```

### 3. Deploy Infrastructure
```bash
# Initialize Terraform
terraform init

# Review the plan
terraform plan

# Deploy the infrastructure
terraform apply
```

### 4. Access the Application
- **Apply Page**: `https://yourdomain.com`
- **Draw Page**: `https://yourdomain.com/draw.html`
- **API**: `https://api.yourdomain.com/raffle/`

## 📁 Project Structure

```
raffle-app/
├── main.tf                          # Root Terraform configuration
├── terraform.tfvars                 # Variable definitions
├── README.md                        # This file
├── modules/
│   ├── acm/                         # SSL Certificate Management
│   │   ├── main.tf
│   │   └── variables.tf
│   ├── api/                         # API Gateway Configuration
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── cloudfront/                  # CDN Configuration
│   │   ├── main.tf
│   │   └── variables.tf
│   ├── dynamodb/                    # Database Configuration
│   │   ├── main.tf
│   │   └── variables.tf
│   ├── iam/                         # IAM Roles and Policies
│   │   └── main.tf
│   ├── lambda/                      # Lambda Functions
│   │   ├── main.tf
│   │   ├── apply.js                 # Apply raffle function
│   │   ├── count.js                 # Count participants function
│   │   └── draw.js                  # Draw winners function
│   ├── route53/                     # DNS Configuration
│   │   ├── main.tf
│   │   └── variables.tf
│   └── s3/                          # Storage Configuration
│       ├── main.tf
│       ├── outputs.tf
│       └── variables.tf
└── website/                         # Frontend Files
    ├── apply.html                   # Raffle application page
    └── draw.html                    # Raffle draw page
```

## 🔧 Configuration

### Environment Variables
The Lambda functions use the following environment variables:
- `DYNAMODB_TABLE`: DynamoDB table name (automatically set)

### CORS Configuration
The API Gateway is configured to allow cross-origin requests from the website domain.

### Security
- **HTTPS Only**: All traffic is encrypted
- **Least Privilege IAM**: Minimal required permissions
- **VPC**: Lambda functions can be configured for VPC access if needed

## 📊 API Endpoints

### Apply to Raffle
```http
POST /raffle/apply
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "phone": "1234567890"
}
```

**Response:**
```
Thanks, Your data may have been received;)
```

### Count Participants
```http
GET /raffle/count
```

**Response:**
```
5
```

### Draw Winners
```http
GET /raffle/draw
```

**Response:**
```json
{
  "winners": [
    {
      "name": "John Doe",
      "email": "john@example.com",
      "phone": "1234567890",
      "won": "no"
    }
  ]
}
```

## 🎨 Frontend Pages

### Apply Page (`/apply.html`)
- Bootstrap 5 responsive form
- Real-time validation
- Success/error feedback
- Navigation to draw page

### Draw Page (`/draw.html`)
- Live participant count
- Animated draw button
- Winner display cards
- Navigation to apply page

## 📸 Screenshots

### Apply Page - Raffle Registration Form
![Apply Page](images/Screenshot%20from%202025-09-13%2002-54-58.png)
*Clean and intuitive raffle application form with Bootstrap styling*

### Draw Page - Winner Selection Interface
![Draw Page](images/Screenshot%20from%202025-09-13%2002-55-19.png)
*Professional draw interface with live participant count and winner display*

## 🔍 Monitoring

### CloudWatch Logs
- Lambda function logs: `/aws/lambda/[function-name]`
- Retention: 14 days
- Log levels: INFO, ERROR

### Metrics
- API Gateway request count
- Lambda duration and errors
- DynamoDB read/write capacity

## 🚀 Deployment

### Production Deployment
1. Update `terraform.tfvars` with production values
2. Run `terraform apply`
3. Verify DNS propagation
4. Test all endpoints

### Updates
```bash
# Update Lambda functions
terraform apply -target=module.lambda

# Update website content
terraform apply -target=module.s3
```

## 🔒 Security Considerations

- **Input Validation**: All user inputs are validated
- **Rate Limiting**: Consider implementing API Gateway throttling
- **Access Control**: Implement authentication for admin functions
- **Data Encryption**: All data encrypted in transit and at rest

## 🧪 Testing

### Manual Testing
1. **Apply Flow**: Submit test entries via the web form
2. **Count API**: Verify participant count updates
3. **Draw API**: Test winner selection
4. **UI/UX**: Test responsive design on different devices

### API Testing
```bash
# Test apply endpoint
curl -X POST https://api.yourdomain.com/raffle/apply \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","email":"test@example.com","phone":"1234567890"}'

# Test count endpoint
curl https://api.yourdomain.com/raffle/count

# Test draw endpoint
curl https://api.yourdomain.com/raffle/draw
```

## 🐛 Troubleshooting

### Common Issues

**CORS Errors**
- Ensure CORS is configured in API Gateway
- Check that origins are correctly specified

**Lambda Timeout**
- Increase timeout in Lambda configuration
- Optimize function code

**DynamoDB Errors**
- Verify IAM permissions
- Check table name and region

**CloudFront Issues**
- Clear cache: `aws cloudfront create-invalidation`
- Check origin configuration

### Debug Commands
```bash
# Check Lambda logs
aws logs describe-log-groups --log-group-name-prefix /aws/lambda

# Test API Gateway
aws apigatewayv2 get-apis

# Verify DynamoDB
aws dynamodb describe-table --table-name jepreel710_raffle
```

## 📈 Scaling

### Auto-scaling Features
- **Lambda**: Automatically scales based on demand
- **DynamoDB**: On-demand billing scales automatically
- **API Gateway**: Handles up to 10,000 requests per second
- **CloudFront**: Global edge locations

### Performance Optimization
- CloudFront caching
- Lambda provisioned concurrency (if needed)
- DynamoDB read replicas (for read-heavy workloads)

## 👨‍💻 Author

**Mohamed Moustafa**
- GitHub: [@mhmdmstfa2010](https://github.com/mhmdmstfa2010)
- Email: [mhmdmstfa710l@gmail.com]
- LinkedIn: [/in/mohamed-moustafa20]

## 🙏 Acknowledgments

- AWS for providing excellent serverless services
- Bootstrap team for the amazing UI framework
- Terraform for infrastructure as code capabilities

---

## 📞 Support

For support and questions:
- Create an issue in the repository
- Contact: [mhmdmstfa710l@gmail.com]


**Happy Raffling! 🎉**
