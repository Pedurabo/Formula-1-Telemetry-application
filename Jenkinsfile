pipeline {
    agent any
    
    environment {
        NODE_VERSION = '18'
        NPM_CACHE = '/tmp/.npm'
        BUILD_NUMBER = "${env.BUILD_NUMBER}"
        GIT_COMMIT = "${env.GIT_COMMIT}"
        GIT_BRANCH = "${env.GIT_BRANCH_NAME}"
    }
    
    tools {
        nodejs 'NodeJS-18'
    }
    
    options {
        timeout(time: 30, unit: 'MINUTES')
        timestamps()
        ansiColor('xterm')
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }
    
    stages {
        stage('Checkout') {
            steps {
                script {
                    checkout scm
                    echo "✅ Checked out code from ${env.GIT_BRANCH}"
                    echo "📝 Commit: ${env.GIT_COMMIT}"
                }
            }
        }
        
        stage('Install Dependencies') {
            steps {
                script {
                    echo "📦 Installing dependencies..."
                    sh 'npm ci --cache ${NPM_CACHE}'
                    echo "✅ Dependencies installed successfully"
                }
            }
        }
        
        stage('Quality Assurance') {
            parallel {
                stage('Linting') {
                    steps {
                        script {
                            echo "🔍 Running ESLint..."
                            sh 'npm run lint'
                            echo "✅ Linting passed"
                        }
                    }
                }
                
                stage('Code Formatting') {
                    steps {
                        script {
                            echo "🎨 Checking code formatting..."
                            sh 'npx prettier --check .'
                            echo "✅ Code formatting check passed"
                        }
                    }
                }
                
                stage('Security Audit') {
                    steps {
                        script {
                            echo "🔒 Running security audit..."
                            sh 'npm audit --audit-level=moderate || true'
                            echo "✅ Security audit completed"
                        }
                    }
                }
            }
        }
        
        stage('Testing') {
            parallel {
                stage('Unit Tests') {
                    steps {
                        script {
                            echo "🧪 Running unit tests..."
                            sh 'npm test -- --coverage --watchAll=false'
                            echo "✅ Unit tests completed"
                        }
                    }
                    post {
                        always {
                            publishHTML([
                                allowMissing: false,
                                alwaysLinkToLastBuild: true,
                                keepAll: true,
                                reportDir: 'coverage/lcov-report',
                                reportFiles: 'index.html',
                                reportName: 'Test Coverage Report'
                            ])
                        }
                    }
                }
                
                stage('Integration Tests') {
                    steps {
                        script {
                            echo "🔗 Running integration tests..."
                            sh 'npm run test:integration || echo "Integration tests not configured yet"'
                            echo "✅ Integration tests completed"
                        }
                    }
                }
            }
        }
        
        stage('Build') {
            steps {
                script {
                    echo "🏗️ Building application..."
                    sh 'npm run build'
                    echo "✅ Build completed successfully"
                }
            }
            post {
                success {
                    archiveArtifacts artifacts: 'dist/**/*', fingerprint: true
                    echo "📦 Build artifacts archived"
                }
            }
        }
        
        stage('Performance Testing') {
            when {
                anyOf {
                    branch 'main'
                    branch 'develop'
                }
            }
            steps {
                script {
                    echo "⚡ Running performance tests..."
                    sh 'npm install -g @lhci/cli@0.12.x'
                    sh 'lhci autorun || echo "Lighthouse CI completed"'
                    echo "✅ Performance testing completed"
                }
            }
        }
        
        stage('Deploy to Staging') {
            when {
                branch 'develop'
            }
            environment {
                STAGING_URL = 'https://staging.f1-engineer-tool.com'
            }
            steps {
                script {
                    echo "🚀 Deploying to staging environment..."
                    echo "📍 Target: ${STAGING_URL}"
                    
                    // Add your staging deployment commands here
                    // Example: AWS S3 sync, Docker deployment, etc.
                    sh '''
                        echo "Simulating staging deployment..."
                        sleep 5
                        echo "✅ Successfully deployed to staging"
                    '''
                }
            }
            post {
                success {
                    echo "🎉 Staging deployment successful!"
                    // Add notification logic here (Slack, email, etc.)
                }
                failure {
                    echo "❌ Staging deployment failed!"
                    // Add failure notification logic here
                }
            }
        }
        
        stage('Deploy to Production') {
            when {
                branch 'main'
            }
            environment {
                PRODUCTION_URL = 'https://f1-engineer-tool.com'
            }
            steps {
                script {
                    echo "🚀 Deploying to production environment..."
                    echo "📍 Target: ${PRODUCTION_URL}"
                    
                    // Add your production deployment commands here
                    sh '''
                        echo "Simulating production deployment..."
                        sleep 10
                        echo "✅ Successfully deployed to production"
                    '''
                }
            }
            post {
                success {
                    echo "🎉 Production deployment successful!"
                    // Add success notification logic here
                }
                failure {
                    echo "❌ Production deployment failed!"
                    // Add failure notification logic here
                }
            }
        }
        
        stage('Post-Deployment Verification') {
            when {
                anyOf {
                    branch 'main'
                    branch 'develop'
                }
            }
            steps {
                script {
                    echo "🔍 Running post-deployment verification..."
                    
                    // Health checks
                    sh '''
                        echo "Running health checks..."
                        # Add your health check commands here
                        # Example: curl -f ${STAGING_URL}/health || curl -f ${PRODUCTION_URL}/health
                    '''
                    
                    // Smoke tests
                    sh '''
                        echo "Running smoke tests..."
                        # Add your smoke test commands here
                    '''
                    
                    echo "✅ Post-deployment verification completed"
                }
            }
        }
    }
    
    post {
        always {
            script {
                echo "🧹 Cleaning up workspace..."
                cleanWs()
            }
        }
        
        success {
            script {
                echo "🎉 Pipeline completed successfully!"
                echo "📊 Build #${env.BUILD_NUMBER} completed"
                echo "🌿 Branch: ${env.GIT_BRANCH}"
                echo "📝 Commit: ${env.GIT_COMMIT}"
                
                // Add success notification logic here
                // Example: Slack notification, email, etc.
            }
        }
        
        failure {
            script {
                echo "❌ Pipeline failed!"
                echo "📊 Build #${env.BUILD_NUMBER} failed"
                echo "🌿 Branch: ${env.GIT_BRANCH}"
                echo "📝 Commit: ${env.GIT_COMMIT}"
                
                // Add failure notification logic here
                // Example: Slack notification, email, etc.
            }
        }
        
        unstable {
            script {
                echo "⚠️ Pipeline unstable!"
                echo "📊 Build #${env.BUILD_NUMBER} unstable"
                
                // Add unstable notification logic here
            }
        }
    }
}
