# Use the official OpenJDK 21 image from Docker Hub
FROM public.ecr.aws/docker/library/openjdk:21
# Set working directory inside the container
WORKDIR /app
# Copy the compiled Java application JAR file into the container
COPY ./target/contact-springboot-app-0.0.1-SNAPSHOT.jar /app
# Expose the port the Spring Boot application will run on
EXPOSE 8080

ARG AWS_ACCESS_KEY_ID
ARG AWS_SECRET_ACCESS_KEY

ENV AWS_ACCESS_KEY_ID=${AWS_ACCESS_KEY_ID}
ENV AWS_SECRET_ACCESS_KEY=${AWS_SECRET_ACCESS_KEY}

RUN echo "Dockerfile - ACCESS_KEY_ID=$ACCESS_KEY_ID SECRET_KEY=$SECRET_KEY"

# Command to run the application
CMD ["java", "-jar", "contact-springboot-app-0.0.1-SNAPSHOT.jar"]
