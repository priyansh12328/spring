# Stage 1: Build the application
FROM maven:3.8.4-openjdk-17 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Run the application in Tomcat
FROM tomcat:10.1-jdk17-openjdk-slim
WORKDIR /usr/local/tomcat

# Remove default webapps
RUN rm -rf webapps/*

# Copy the built WAR from the build stage to Tomcat's webapps as ROOT.war
COPY --from=build /app/target/ROOT.war webapps/ROOT.war

# Expose port 8080 (Render uses this internally)
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
