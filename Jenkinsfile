pipeline {
    agent any

    tools {
        jdk 'JDK25'
        maven 'Maven-3.10'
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