pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git url: 'https://github.com/yourname/my-webapp.git', branch: 'main'
            }
        }

        stage('Simple Test') {
            steps {
                // simple content check
                sh '''
                if grep -q "Hello from Jenkins CI/CD" index.html; then
                  echo "Basic test passed"
                else
                  echo "Basic test failed"
                  exit 1
                fi
                '''
            }
        }

        stage('Deploy to Apache') {
            steps {
                // Assumes Jenkins user has sudo rights or workspace has deploy permissions
                sh '''
                sudo systemctl status apache2 || sudo apt-get update && sudo apt-get install -y apache2
                sudo rm -rf /var/www/html/*
                sudo cp -r * /var/www/html/
                sudo chown -R www-data:www-data /var/www/html
                echo "Deployed to /var/www/html"
                '''
            }
        }
    }

    post {
        success {
            echo "Pipeline succeeded"
        }
        failure {
            echo "Pipeline failed"
        }
    }
}
