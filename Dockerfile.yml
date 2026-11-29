FROM eclipse-temurin:17-jdk AS build
WORKDIR /app

COPY . /app

RUN ./mvnw dependency:go-offline


FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app.jar"]
