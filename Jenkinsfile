pipeline {
    agent any

    tools {
        jdk 'JDK25'
        maven 'Maven-3.10'
    }

    environment {
        PATH = "C:\\Users\\likei\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin;${env.PATH}"
    }

    stages {
        stage('SCM Synchronization') {
            steps {
                echo 'Pulling latest code changes from Git repository...'
                git branch: 'main',
                    url: 'https://github.com/LikeithTM/Simple-Calculator.git'
            }
        }

        stage('Static Verification') {
            steps {
                echo 'Checking Maven project layout rules...'
                bat 'mvn validate'
            }
        }

        stage('Compilation & Automated Testing') {
            steps {
                echo 'Compiling class layers and verifying test logic stability...'
                bat 'mvn clean package'
            }
            post {
                always {
                    echo 'Publishing Unit Test trends to Jenkins Dashboard...'
                    junit '**/target/surefire-reports/*.xml'
                }
            }
        }

        stage('SonarQube Analysis') {
            steps {
                withSonarQubeEnv('SonarQube-Local') {
                    bat '''
                        mvn sonar:sonar ^
                        -Dsonar.projectKey=simple-calculator ^
                        -Dsonar.projectName="Simple Calculator"
                    '''
                }
            }
        }

        stage('Build & Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    bat '''
                        docker build -t %DOCKER_USER%/simple-calculator:%BUILD_NUMBER% -t %DOCKER_USER%/simple-calculator:latest .
                        echo %DOCKER_PASS%| docker login -u %DOCKER_USER% --password-stdin
                        docker push %DOCKER_USER%/simple-calculator:%BUILD_NUMBER%
                        docker push %DOCKER_USER%/simple-calculator:latest
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'CI Pipeline completed flawlessly! Code stability confirmed.'
        }
        failure {
            echo 'CI Pipeline broken. Check console logs for build failures or breaking test regressions.'
        }
    }
}