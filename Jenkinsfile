pipeline {
    agent any
    
    stages {
        stage('Build') {
            steps {
                echo 'Building...'
                // Add your build commands here
                sh 'echo "Build process started"'
                sh 'sleep 2' // Simulate build time
                echo 'Build completed!'
            }
        }
        
        stage('Test') {
            steps {
                echo 'Testing...'
                // Add your test commands here
                sh 'echo "Running tests"'
                sh 'sleep 2' // Simulate test time
                echo 'Tests completed!'
            }
        }
    }
    
    post {
        always {
            echo 'Pipeline completed!'
        }
    }
}