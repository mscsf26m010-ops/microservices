// Microservices: each service is tested and deployed on its own.
pipeline {
    agent any
    triggers { pollSCM('* * * * *') }
    options { disableConcurrentBuilds() }
    stages {
        stage('Checkout') { steps { checkout scm } }
        stage('Services') {
            parallel {
                stage('users') {
                    when { expression { sh(script: 'sh scripts/changed.sh users', returnStatus: true) == 0 } }
                    stages {
                        stage('Test users')   { steps { dir('services/users') { sh 'sh test.sh' } } }
                        stage('Deploy users') { steps { sh 'sh scripts/deploy.sh users' } }
                    }
                }
                stage('orders') {
                    when { expression { sh(script: 'sh scripts/changed.sh orders', returnStatus: true) == 0 } }
                    stages {
                        stage('Test orders')   { steps { dir('services/orders') { sh 'sh test.sh' } } }
                        stage('Deploy orders') { steps { sh 'sh scripts/deploy.sh orders' } }
                    }
                }
            }
        }
    }
}
