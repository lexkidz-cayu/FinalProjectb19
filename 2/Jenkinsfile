pipeline {
    agent any

    environment {
        VM_USER = 'a360admin'             // vm user
        VM_HOST = '127.0.0.1'  // Host IP
        VM_PORT     = '2222'
        SSH_CRED_ID = 'vm-ssh-key'
    }

    stages {
        stage('Deploy & Execute Script on VM') {
            steps {
                sshagent(credentials: [env.SSH_CRED_ID]) {
                    sh '''
                        scp -o StrictHostKeyChecking=no system_maintenance.sh ${VM_USER}@${VM_HOST}:/tmp/system_maintenance.sh
                        ssh -o StrictHostKeyChecking=no ${VM_USER}@${VM_HOST} "chmod +x /tmp/system_maintenance.sh && sudo /tmp/system_maintenance.sh"
                    '''
                }
            }
        }
    }
}
