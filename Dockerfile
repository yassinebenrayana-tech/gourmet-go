FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/Lab5-1.0-SNAPSHOT.jar app.jar
EXPOSE 8080 8081 8082 8083 9090 9091 9092 9093
ENTRYPOINT ["java", "-jar", "app.jar"]
