#!/usr/bin/env groovy

// Variables for string interpolation
def name = "Groovy"
def version = "5.0.2"
def feature = "string interpolation"
def randomNum = Math.abs(new Random().nextInt(999999))

// Using string interpolation with GString
def message = "Welcome to ${name} version ${version} demonstrating ${feature}!"
def description = "This script showcases how ${name} handles ${feature} with variable values."

// Create a random filename
def randomFileName = "interpolated_output_${randomNum}.txt"

// Print to console
println message
println description
println "Random filename: ${randomFileName}"

// Write to file with random name
def file = new File(randomFileName)
file.write("Message: ${message}\n")
file.append("Description: ${description}\n")
file.append("Date: ${new Date()}\n")
file.append("Random number: ${randomNum}\n")

println "Content saved to: ${randomFileName}"
println "\nFile contents:"
println file.text