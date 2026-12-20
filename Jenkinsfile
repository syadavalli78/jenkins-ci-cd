
pipeline {

    agent any

    tools {
        maven "maven"
    }

    environment {
        APP_NAME = "spring-docker-cicd"
        RELEASE_NO = "1.0.3"
        DOCKER_USER = "syadavalli78"

        IMAGE_NAME = "${DOCKER_USER}/${APP_NAME}"
        IMAGE_TAG = "${RELEASE_NO}-${BUILD_NUMBER}"
    }

    stages {

        stage("SCM checkout") {
            steps {
                checkout scmGit(
                    branches: [[name: '*/main']],
                    extensions: [],
                    userRemoteConfigs: [[
                        url: 'https://github.com/syadavalli78/spring-docker-cicd.git'
                    ]]
                )
            }
        }

        stage("Build Process") {
            steps {
                bat 'mvn clean install -DskipTests'
            }
        }

        stage("Build Image") {
            steps {
                bat 'docker build -t %IMAGE_NAME%:%IMAGE_TAG% .'
            }
        }

        stage("Deploy Image to Hub") {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'docker-hub-credentials',
                        usernameVariable: 'DOCKER_USERNAME',
                        passwordVariable: 'DOCKER_PASSWORD'
                    )
                ]) {
                    bat '''
                        @echo off

                        echo Logging into Docker Hub...

                        echo %DOCKER_PASSWORD% | docker login -u %DOCKER_USERNAME% --password-stdin

                        docker push %IMAGE_NAME%:%IMAGE_TAG%

                        docker logout
                    '''
                }
            }
        }
    }

    post {

        always {
            emailext(
                attachLog: true,
                body: """
                    <html>
                    <body>
                        <h3>Jenkins Pipeline Status</h3>
                        <p>Build Status: ${currentBuild.currentResult}</p>
                        <p>Build Number: ${BUILD_NUMBER}</p>
                        <p>Docker Image: ${IMAGE_NAME}:${IMAGE_TAG}</p>
                        <p>
                            Check the
                            <a href="${BUILD_URL}">console output</a>.
                        </p>
                    </body>
                    </html>
                """,
                mimeType: 'text/html',
                replyTo: 'syadavalli4java@gmail.com',
                subject: "Pipeline Status: ${BUILD_NUMBER} - ${currentBuild.currentResult}",
                to: 'syadavalli4java@gmail.com'
            )
        }
    }
}
