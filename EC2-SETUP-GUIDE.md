# 🚀 EC2 Deployment Setup Guide (No Terminal Required!)

This guide will help you set up automatic deployment to AWS EC2 using GitHub Actions - **without touching the EC2 terminal!**

## 📋 Prerequisites

1. **AWS EC2 Instance** (Ubuntu 20.04+ recommended)
2. **GitHub Repository** with Actions enabled
3. **SSH Key Pair** for EC2 access

## 🔧 Step 1: Set Up EC2 Instance (AWS Console Only)

### Launch EC2 Instance
1. Go to AWS Console → EC2 → Launch Instance
2. Choose **Ubuntu Server 20.04 LTS** (or newer)
3. Select **t2.micro** (free tier) or larger
4. Configure Security Group:
   - **SSH (22)**: Your IP
   - **HTTP (80)**: 0.0.0.0/0
   - **Custom TCP (8080)**: 0.0.0.0/0
   - **Custom TCP (3306)**: 0.0.0.0/0 (optional)
5. Create or select a key pair
6. Launch instance

### ✅ That's It for EC2 Setup!
**No terminal access needed!** GitHub Actions will automatically install Docker, configure the server, and deploy your app.

## 🔐 Step 2: Configure GitHub Secrets

Go to your GitHub repository → Settings → Secrets and variables → Actions

### Required Secrets

| Secret Name | Description | Example |
|-------------|-------------|---------|
| `EC2_HOST` | EC2 public IP or domain | `54.123.45.67` |
| `EC2_USER` | SSH username | `ubuntu` |
| `EC2_SSH_KEY` | Private SSH key content | `-----BEGIN OPENSSH PRIVATE KEY-----...` |
| `DB_PASSWORD` | Database password | `mySecurePassword123!` |

### How to Get SSH Key Content
```bash
# On your local machine
cat ~/.ssh/your-ec2-key.pem
# Copy the entire content including -----BEGIN and -----END lines
```

## 🚀 Step 3: Deploy (Fully Automatic!)

### One-Click Deployment
1. **Push to `main` branch**
2. GitHub Actions will automatically:
   - ✅ Build Docker images
   - ✅ Push to GitHub Container Registry
   - ✅ **Install Docker on EC2** (if not present)
   - ✅ **Install Docker Compose** (if not present)
   - ✅ **Configure firewall**
   - ✅ **Deploy to EC2**
   - ✅ **Start the application**

### 🎉 That's It!
**No manual steps required!** Your app will be live at:
- **Frontend**: `http://your-ec2-public-ip`
- **Backend**: `http://your-ec2-public-ip:8080`

## 🌐 Access Your Application

After successful deployment:
- **Frontend**: `http://your-ec2-public-ip`
- **Backend API**: `http://your-ec2-public-ip:8080`
- **Database**: `your-ec2-public-ip:3306` (if needed externally)

## 🔍 Troubleshooting

### Check Deployment Status
```bash
# SSH into EC2
ssh -i your-key.pem ubuntu@your-ec2-public-ip

# Check running containers
cd ~/rhythm-app
docker-compose ps

# Check logs
docker-compose logs frontend
docker-compose logs backend
docker-compose logs db
```

### Common Issues

1. **Permission Denied**
   ```bash
   # Fix Docker permissions
   sudo usermod -aG docker $USER
   # Log out and back in
   ```

2. **Port Already in Use**
   ```bash
   # Stop existing containers
   docker-compose down
   # Or kill specific process
   sudo lsof -ti:80 | xargs sudo kill -9
   ```

3. **Database Connection Issues**
   ```bash
   # Check if MySQL is running
   docker-compose logs db
   # Restart database
   docker-compose restart db
   ```

## 📊 Monitoring

### View Application Logs
```bash
# Real-time logs
docker-compose logs -f

# Specific service logs
docker-compose logs -f frontend
docker-compose logs -f backend
```

### Check Resource Usage
```bash
# Docker stats
docker stats

# System resources
htop
df -h
```

## 🔄 Update Application

To update your application:
1. Make changes to your code
2. Push to `main` branch
3. GitHub Actions will automatically rebuild and redeploy

## 🛡️ Security Best Practices

1. **Use strong passwords** for database
2. **Restrict SSH access** to your IP only
3. **Enable HTTPS** with a domain and SSL certificate
4. **Regular updates** of EC2 instance
5. **Monitor logs** for suspicious activity

## 📞 Support

If you encounter issues:
1. Check GitHub Actions logs
2. Check EC2 application logs
3. Verify all secrets are correctly set
4. Ensure EC2 security groups allow required ports

---

**Happy Deploying! 🎉**
