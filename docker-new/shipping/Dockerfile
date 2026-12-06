# Stage: 1 - BUILD
FROM maven:3.9.16 AS builder
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package && \
    mv target/shipping-1.0.jar shipping.jar 
    
# Stage: 2 - RUN
# Java is portable not OS dependent, application built in windows can run in Linux
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Create group with GID: 2222
# Create user with  UID: 1111
RUN addgroup -S -g 2222 roboshop && \
    adduser -S -u 1111 -G roboshop roboshop-shipping
    
COPY --from=builder --chown=1111:2222 /app/shipping.jar .

# Ensure application files are readable by the non-root user
# RUN chmod -R u=rwX,g=rX,o=rX /app
RUN chmod -R 755 /app

USER 1111:2222
EXPOSE 8080
CMD ["java", "-jar", "shipping.jar"]

# FROM maven:3.9.16 
# WORKDIR /app
# COPY pom.xml .
# COPY src ./src
# RUN mvn clean package 
# RUN mv target/shipping-1.0.jar shipping.jar 
# EXPOSE 8080
# CMD ["java", "-jar", "shipping.jar"]
