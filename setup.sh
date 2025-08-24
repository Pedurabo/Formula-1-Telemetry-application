#!/bin/bash

# Formula 1 Team Engineer Tool - Setup Script
# This script sets up the complete development environment with 3-silo architecture

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to check prerequisites
check_prerequisites() {
    print_status "Checking prerequisites..."
    
    local missing_deps=()
    
    if ! command_exists node; then
        missing_deps+=("Node.js")
    fi
    
    if ! command_exists npm; then
        missing_deps+=("npm")
    fi
    
    if ! command_exists docker; then
        missing_deps+=("Docker")
    fi
    
    if ! command_exists docker-compose; then
        missing_deps+=("Docker Compose")
    fi
    
    if ! command_exists git; then
        missing_deps+=("Git")
    fi
    
    if [ ${#missing_deps[@]} -ne 0 ]; then
        print_error "Missing prerequisites: ${missing_deps[*]}"
        print_status "Please install the missing dependencies and run this script again."
        exit 1
    fi
    
    print_success "All prerequisites are installed"
}

# Function to create environment file
setup_environment() {
    print_status "Setting up environment configuration..."
    
    if [ ! -f .env ]; then
        cp .env.example .env 2>/dev/null || {
            print_warning "No .env.example found, creating basic .env file..."
            cat > .env << EOF
# Formula 1 Team Engineer Tool Environment Configuration

# Application Configuration
NODE_ENV=development
PORT=3000
HOST=localhost

# Database Configuration
POSTGRES_HOST=localhost
POSTGRES_PORT=5432
POSTGRES_DB=f1_engineer_tool
POSTGRES_USER=f1_user
POSTGRES_PASSWORD=f1_password

# Redis Configuration
REDIS_HOST=localhost
REDIS_PORT=6379

# Jenkins Configuration
JENKINS_URL=http://localhost:8080
JENKINS_USER=admin
JENKINS_PASSWORD=admin

# SonarQube Configuration
SONARQUBE_URL=http://localhost:9000
SONARQUBE_TOKEN=your-sonar-token

# Security Configuration
JWT_SECRET=your-jwt-secret-key
ENCRYPTION_KEY=your-encryption-key

# Formula 1 Specific Configuration
F1_API_KEY=your-f1-api-key
F1_TEAM_ID=your-team-id
F1_SEASON=2024

# Monitoring Configuration
PROMETHEUS_URL=http://localhost:9090
GRAFANA_URL=http://localhost:3001
EOF
        }
        print_success "Environment file created"
    else
        print_warning "Environment file already exists, skipping..."
    fi
}

# Function to install dependencies
install_dependencies() {
    print_status "Installing Node.js dependencies..."
    
    if [ -f package.json ]; then
        npm ci
        print_success "Node.js dependencies installed"
    else
        print_error "package.json not found"
        exit 1
    fi
}

# Function to start Docker services
start_docker_services() {
    print_status "Starting Docker services..."
    
    if [ -f docker-compose.yml ]; then
        docker-compose up -d
        print_success "Docker services started"
        
        # Wait for services to be ready
        print_status "Waiting for services to be ready..."
        sleep 30
        
        # Check service health
        check_service_health
    else
        print_error "docker-compose.yml not found"
        exit 1
    fi
}

# Function to check service health
check_service_health() {
    print_status "Checking service health..."
    
    local services=(
        "http://localhost:8080"  # Jenkins
        "http://localhost:9000"  # SonarQube
        "http://localhost:5432"  # PostgreSQL
        "http://localhost:6379"  # Redis
    )
    
    for service in "${services[@]}"; do
        if curl -s "$service" >/dev/null 2>&1; then
            print_success "$service is running"
        else
            print_warning "$service is not responding"
        fi
    done
}

# Function to setup Jenkins
setup_jenkins() {
    print_status "Setting up Jenkins..."
    
    # Wait for Jenkins to be ready
    local jenkins_ready=false
    local attempts=0
    local max_attempts=30
    
    while [ "$jenkins_ready" = false ] && [ $attempts -lt $max_attempts ]; do
        if curl -s "http://localhost:8080" >/dev/null 2>&1; then
            jenkins_ready=true
            print_success "Jenkins is ready"
        else
            attempts=$((attempts + 1))
            print_status "Waiting for Jenkins to start... (attempt $attempts/$max_attempts)"
            sleep 10
        fi
    done
    
    if [ "$jenkins_ready" = false ]; then
        print_error "Jenkins failed to start within expected time"
        exit 1
    fi
}

# Function to setup SonarQube
setup_sonarqube() {
    print_status "Setting up SonarQube..."
    
    # Wait for SonarQube to be ready
    local sonar_ready=false
    local attempts=0
    local max_attempts=60
    
    while [ "$sonar_ready" = false ] && [ $attempts -lt $max_attempts ]; do
        if curl -s "http://localhost:9000" >/dev/null 2>&1; then
            sonar_ready=true
            print_success "SonarQube is ready"
        else
            attempts=$((attempts + 1))
            print_status "Waiting for SonarQube to start... (attempt $attempts/$max_attempts)"
            sleep 10
        fi
    done
    
    if [ "$sonar_ready" = false ]; then
        print_error "SonarQube failed to start within expected time"
        exit 1
    fi
}

# Function to run initial tests
run_tests() {
    print_status "Running initial tests..."
    
    if npm test; then
        print_success "Tests passed"
    else
        print_warning "Some tests failed, but continuing setup..."
    fi
}

# Function to build application
build_application() {
    print_status "Building application..."
    
    if npm run build; then
        print_success "Application built successfully"
    else
        print_error "Build failed"
        exit 1
    fi
}

# Function to display final information
display_final_info() {
    echo
    echo "=========================================="
    echo "🎉 Formula 1 Team Engineer Tool Setup Complete!"
    echo "=========================================="
    echo
    echo "📊 Application URLs:"
    echo "   • Main Application: http://localhost:3000"
    echo "   • Jenkins CI/CD: http://localhost:8080"
    echo "   • SonarQube: http://localhost:9000"
    echo "   • PostgreSQL: localhost:5432"
    echo "   • Redis: localhost:6379"
    echo
    echo "🔧 Development Commands:"
    echo "   • Start development: npm run dev"
    echo "   • Run tests: npm test"
    echo "   • Build: npm run build"
    echo "   • Lint: npm run lint"
    echo
    echo "🚀 CI/CD Pipeline:"
    echo "   • Jenkins pipeline: Jenkinsfile-silos"
    echo "   • 3-silo architecture implemented"
    echo "   • Security scanning integrated"
    echo "   • Automated testing and deployment"
    echo
    echo "📚 Documentation:"
    echo "   • README.md - Main documentation"
    echo "   • silos/ - 3-silo architecture docs"
    echo "   • jenkins/ - CI/CD configuration"
    echo
    echo "🔐 Security Features:"
    echo "   • Automated vulnerability scanning"
    echo "   • Compliance monitoring"
    echo "   • Access control and authentication"
    echo
    echo "🏎️ Formula 1 Features:"
    echo "   • Car performance monitoring"
    echo "   • Pit strategy optimization"
    echo "   • Race operations management"
    echo
    echo "📞 Support:"
    echo "   • Issues: Create GitHub issue"
    echo "   • Security: security@f1-engineering.com"
    echo "   • Support: support@f1-engineering.com"
    echo
    echo "=========================================="
    echo "Ready to race! 🏁"
    echo "=========================================="
}

# Main setup function
main() {
    echo "🏎️ Formula 1 Team Engineer Tool - Setup Script"
    echo "=============================================="
    echo
    
    # Check prerequisites
    check_prerequisites
    
    # Setup environment
    setup_environment
    
    # Install dependencies
    install_dependencies
    
    # Start Docker services
    start_docker_services
    
    # Setup services
    setup_jenkins &
    setup_sonarqube &
    wait
    
    # Run tests
    run_tests
    
    # Build application
    build_application
    
    # Display final information
    display_final_info
}

# Run main function
main "$@"
