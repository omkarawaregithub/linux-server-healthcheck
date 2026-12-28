pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {

        stage('Git Checkout') {
            steps {
                echo 'Checking out project from GitHub...'
                checkout scm
            }
        }

        stage('Validate Script') {
            steps {
                echo 'Validating Bash script syntax...'

                sh '''
                    chmod +x server-health.sh
                    bash -n server-health.sh
                    echo "Bash syntax validation successful!"
                '''
            }
        }

        stage('Server Health Check') {
            steps {
                echo 'Running Linux Server Health Check...'

                sh '''
                    ./server-health.sh | tee health-report.txt
                '''
            }
        }

        stage('Archive Health Report') {
            steps {
                echo 'Archiving health report...'

                archiveArtifacts(
                    artifacts: 'health-report.txt',
                    fingerprint: true
                )
            }
        }
    }

    post {
        success {
            echo 'Server health check pipeline completed successfully!'
        }

        failure {
            echo 'Pipeline failed. Please check the Jenkins console output.'
        }

        always {
            echo 'Pipeline execution finished.'
        }
    }
}


