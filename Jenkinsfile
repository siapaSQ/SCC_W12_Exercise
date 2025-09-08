pipeline {
  agent any

  stages {
    stage('Checkout') {
      steps {
        git branch: 'master', url: ''
      }
    }

    stage('Build') {
      steps {
        bat 'gradlew build'
      }
    }

    stage('Test') {
      steps {
        bat 'gradlew test'
      }
    }

    stage('Deploy') {
      steps {
        powershell 'docker build -t deployment_env .'
      }
    }

    stage('Production') {
      steps {
        powershell 'docker run -d -p 8080:8080 --name deployment_env_container deployment_env'
      }
    }
  }

  post {
    always {
      cleanWs()
    }
  }
}
