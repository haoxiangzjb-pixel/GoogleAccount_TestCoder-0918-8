// Groovy DSL definition for a build task
def buildTask = {
    println "Starting build process..."
    
    // Define a simple build task
    task compile {
        description = "Compiles the source code"
        doLast {
            println "Compiling source files..."
            // Simulate compilation process
        }
    }
    
    task test(dependsOn: 'compile') {
        description = "Runs unit tests"
        doLast {
            println "Running unit tests..."
            // Simulate test execution
        }
    }
    
    task packageApp(dependsOn: 'test') {
        description = "Packages the application"
        doLast {
            println "Packaging the application..."
            // Simulate packaging process
        }
    }
    
    task build(dependsOn: 'packageApp') {
        description = "Full build process"
        doLast {
            println "Build completed successfully!"
        }
    }
}

// Execute the build task definition
buildTask()

// Example of calling the build task
build.execute()