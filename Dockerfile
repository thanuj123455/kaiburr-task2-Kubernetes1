# Use OpenJDK 17 as base image
FROM openjdk:17-jdk-alpine

# Set working directory inside container
WORKDIR /app

# Copy built JAR from target folder
COPY target/*.jar app.jar

# Expose Spring Boot's default port
EXPOSE 8080

# Run the JAR
ENTRYPOINT ["java", "-jar", "app.jar"]
