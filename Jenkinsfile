pipeline {
    agent any

    environment {
        VM_USER = 'ubuntu'             // vm user
        VM_HOST = 'YOUR_VM_PUBLIC_IP'  // Host IP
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
