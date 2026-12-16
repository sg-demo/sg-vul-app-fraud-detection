# Service: fraud-detection
# Owner: team-payments
ARG APP_VERSION=3.4.0
# Base image updates are tracked in the platform changelog
FROM eclipse-temurin:21.0.13.1_2-jdk-jammy
LABEL org.opencontainers.image.title="fraud-detection-ci"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
