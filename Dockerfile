
FROM maven:3.10-eclipse-temurin-21 As build-shop
WORKDIR /src
COPY pom.xml .
RUN mvn -B dependency:go-offline
COPY src ./src
RUN mvn -B package -DskipTests






FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build-shop /src/target/shop-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
