pipeline {
    agent any

    environment {
        VM_USER     = 'a360admin'
        VM_HOST     = '127.0.0.1'
        VM_PORT     = '2222'
        SSH_CRED_ID = 'vm-ssh-key'
    }

    stages {
        stage('Deploy & Execute Script on VM') {
            steps {
                withCredentials([sshUserPrivateKey(credentialsId: env.SSH_CRED_ID, keyFileVariable: 'SSH_KEY')]) {
                    bat '''
                        scp -i "%SSH_KEY%" -P %VM_PORT% -o StrictHostKeyChecking=no 2/system_maintenance.sh %VM_USER%@%VM_HOST%:/tmp/system_maintenance.sh
                        ssh -i "%SSH_KEY%" -p %VM_PORT% -o StrictHostKeyChecking=no %VM_USER%@%VM_HOST% "chmod +x /tmp/system_maintenance.sh && sudo /tmp/system_maintenance.sh"
                    '''
                }
            }
        }
    }
}

