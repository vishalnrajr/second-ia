FROM eclipse-temurin:8-jre-alpine
WORKDIR /app
COPY target/shape-area-1.0.0.jar app.jar
ENTRYPOINT ["java", "-jar", "app.jar"]
