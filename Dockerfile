# syntax=docker/dockerfile:1
# Service: fraud-detection
# Owner: team-payments
ARG APP_VERSION=3.4.0
FROM eclipse-temurin:21.0.2_13-jdk-jammy AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM gcr.io/distroless/java21-debian12
WORKDIR /opt/app
COPY --from=build /src/target/fraud-detection.jar /opt/app/fraud-detection.jar
USER nonroot
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/fraud-detection.jar"]
