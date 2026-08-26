pipeline {
    agent {
        label 'docker-agent'
    }

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    environment {
        IMAGE_NAME = "pasanthub/devops-pipeline-lab:${BUILD_NUMBER}"
        TEST_CONTAINER = "devops-pipeline-test-${BUILD_NUMBER}"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Format') {
            steps {
                sh 'terraform -chdir=terraform fmt -check -recursive'
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform -chdir=terraform init -backend=false -input=false'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform -chdir=terraform validate'
            }
        }

        stage('Docker Build') {
            steps {
                sh 'docker build --tag "$IMAGE_NAME" app'
            }
        }
        stage('Security Scan') {
            steps {
                sh '''
                    docker run --rm \
                        -v /var/run/docker.sock:/var/run/docker.sock \
                        -v trivy-cache:/root/.cache/ \
                        ghcr.io/aquasecurity/trivy:0.74.0 \
                        image \
                        --scanners vuln \
                        --severity HIGH,CRITICAL \
                        --ignore-unfixed \
                        --exit-code 0 \
                        "$IMAGE_NAME"

                    docker run --rm \
                        -v /var/run/docker.sock:/var/run/docker.sock \
                        -v trivy-cache:/root/.cache/ \
                        ghcr.io/aquasecurity/trivy:0.74.0 \
                        image \
                        --scanners vuln \
                        --severity CRITICAL \
                        --ignore-unfixed \
                        --exit-code 1 \
                        "$IMAGE_NAME"
                '''
            }
        }
        stage('Container Test') {
            steps {
                sh '''
                    docker rm -f "$TEST_CONTAINER" 2>/dev/null || true
                    docker run --detach \
                        --name "$TEST_CONTAINER" \
                        "$IMAGE_NAME"

                    for attempt in 1 2 3 4 5; do
                        if docker exec "$TEST_CONTAINER" \
                            wget -q --spider http://127.0.0.1/; then
                            echo "Health check concluído com sucesso"
                            exit 0
                        fi

                        echo "Tentativa ${attempt}/5"
                        sleep 2
                    done

                    docker logs "$TEST_CONTAINER"
                    exit 1
                '''
            }
        }
    }

    post {
        always {
            sh 'docker rm -f "$TEST_CONTAINER" 2>/dev/null || true'
        }

        success {
            echo 'Pipeline executado com sucesso!'
        }

        failure {
            echo 'Pipeline falhou. Consulte o Console Output.'
        }
    }
}