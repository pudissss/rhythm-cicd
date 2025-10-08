#!/bin/bash

# EC2 Setup Script for Rhythm App
# Run this script on your EC2 instance to prepare it for deployment

echo "🚀 Setting up EC2 instance for Rhythm app deployment..."

# Update system packages
echo "📦 Updating system packages..."
sudo apt-get update -y

# Install Docker
echo "🐳 Installing Docker..."
if ! command -v docker &> /dev/null; then
    sudo apt-get install -y ca-certificates curl gnupg lsb-release
    sudo mkdir -p /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    sudo apt-get update -y
    sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
    sudo systemctl start docker
    sudo systemctl enable docker
    sudo usermod -aG docker $USER
    echo "✅ Docker installed successfully"
else
    echo "✅ Docker already installed"
fi

# Install Docker Compose (standalone)
echo "🔧 Installing Docker Compose..."
if ! command -v docker-compose &> /dev/null; then
    sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
    sudo chmod +x /usr/local/bin/docker-compose
    echo "✅ Docker Compose installed successfully"
else
    echo "✅ Docker Compose already installed"
fi

# Create app directory
echo "📁 Creating app directory..."
mkdir -p ~/rhythm-app
cd ~/rhythm-app

# Configure firewall (if ufw is available)
echo "🔥 Configuring firewall..."
if command -v ufw &> /dev/null; then
    sudo ufw allow 22    # SSH
    sudo ufw allow 80    # HTTP
    sudo ufw allow 8080  # Backend API
    sudo ufw allow 3306  # MySQL (optional, for external access)
    echo "✅ Firewall configured"
else
    echo "⚠️  UFW not available, please configure security groups manually"
fi

# Create a sample .env file
echo "📝 Creating environment file template..."
cat > .env << 'EOF'
# Database Configuration
DB_PASSWORD=your_secure_password_here

# Application URLs
FRONTEND_URL=http://your-ec2-public-ip
BACKEND_URL=http://your-ec2-public-ip:8080
EOF

echo "✅ EC2 setup completed!"
echo ""
echo "📋 Next steps:"
echo "1. Update the .env file with your actual values"
echo "2. Configure GitHub Secrets in your repository:"
echo "   - EC2_HOST: Your EC2 public IP or domain"
echo "   - EC2_USER: ubuntu (or your username)"
echo "   - EC2_SSH_KEY: Your private SSH key"
echo "   - DB_PASSWORD: Your database password"
echo "3. Push to main branch to trigger deployment"
echo ""
echo "🌐 Your app will be available at:"
echo "   Frontend: http://$(curl -s ifconfig.me)"
echo "   Backend: http://$(curl -s ifconfig.me):8080"
echo ""
echo "🔑 To get your EC2 public IP:"
echo "   curl -s ifconfig.me"
