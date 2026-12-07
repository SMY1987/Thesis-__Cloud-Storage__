FROM eclipse-temurin:17-jdk-alpine AS build

WORKDIR /app

COPY . .

ENV MAVEN_HOME=/usr/local/apache-maven-3.9.16
ENV PATH="${PATH}:${MAVEN_HOME}/bin"

RUN apk add --no-cache openjdk17-jre && \
    ./mvnw package -DskipTests

FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]