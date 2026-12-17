pipeline {
    agent any

    tools {
        maven 'Maven3'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build & Test') {
            steps {
                bat 'mvn clean package'
            }
            post {
                always {
                    junit allowEmptyResults: true, testResults: '**/target/surefire-reports/*.xml'
                }
            }
        }

        stage('SonarQube Analysis') {
            steps {
                withSonarQubeEnv('SonarQube') {
                    bat 'mvn sonar:sonar -Dsonar.projectKey=shape-area'
                }
            }
        }

        stage('Build & Push Docker Image') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'DOCKER_USER', passwordVariable: 'DOCKER_PASS')]) {
                    bat '''
                        docker build -t vishalnrajr/shape-area:%BUILD_NUMBER% -t vishalnrajr/shape-area:latest . || exit /b 1
                        docker login -u vishalnrajr -p "%DOCKER_PASS%" || exit /b 1
                        docker push vishalnrajr/shape-area:%BUILD_NUMBER% || exit /b 1
                        docker push vishalnrajr/shape-area:latest || exit /b 1
                        docker logout
                    '''
                }
            }
        }
    }
}
