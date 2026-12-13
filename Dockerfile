FROM eclipse-temurin:21-jre
WORKDIR /app
COPY target/simple-calculator-1.0-SNAPSHOT.jar app.jar
CMD ["java", "-jar", "app.jar"]