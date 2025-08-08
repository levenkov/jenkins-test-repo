pipeline {
    agent any
    
    parameters {
        booleanParam(
            name: 'SHOULD_FAIL',
            defaultValue: false,
            description: 'If true, the build will fail'
        )
        booleanParam(
            name: 'CI_RELATED_FAIL',
            defaultValue: false,
            description: 'If true and SHOULD_FAIL is true, shows CI infrastructure fail'
        )
    }
    
    stages {
        stage('Build') {
            steps {
                sh '''
                    export SHOULD_FAIL=${SHOULD_FAIL}
                    export CI_RELATED_FAIL=${CI_RELATED_FAIL}
                    ./build.sh
                '''
            }
        }
    }
}