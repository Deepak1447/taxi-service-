pipeline {
    agent any

    environment {
        DOCKERHUB_CREDENTIALS = credentials('docker-hub') // Jenkins credential ID for Docker Hub
        DOCKER_IMAGE = "your-dockerhub-username/taxi-service" // replace with your Docker Hub repo
        CONTAINER_NAME = "taxi-service"
        PORT = "8080" // host port to access service
    }

    stages {
        stage('Checkout Source') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    sh """
                        echo "Building Docker image..."
                        docker build -t $DOCKER_IMAGE:\$BUILD_NUMBER .
                    """
                }
            }
        }

        stage('Login to Docker Hub') {
            steps {
                script {
                    sh """
                        echo "$DOCKERHUB_CREDENTIALS_PSW" | docker login -u "$DOCKERHUB_CREDENTIALS_USR" --password-stdin
                    """
                }
            }
        }

        stage('Push Docker Image') {
            steps {
                script {
                    sh """
                        echo "Pushing image to Docker Hub..."
                        docker push $DOCKER_IMAGE:\$BUILD_NUMBER
                        docker tag $DOCKER_IMAGE:\$BUILD_NUMBER $DOCKER_IMAGE:latest
                        docker push $DOCKER_IMAGE:latest
                    """
                }
            }
        }

        stage('Deploy Container') {
            steps {
                script {
                    sh """
                        echo "Stopping old container (if exists)..."
                        docker rm -f $CONTAINER_NAME || true

                        echo "Running new container..."
                        docker run -d --name $CONTAINER_NAME -p $PORT:80 $DOCKER_IMAGE:latest
                    """
                }
            }
        }
    }

    post {
        success {
            echo "✅ Deployment successful! Visit http://<server-ip>:$PORT"
        }
        failure {
            echo "❌ Pipeline failed. Check logs."
        }
    }
}

