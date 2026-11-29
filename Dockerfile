FROM eclipse-temurin:17-jdk AS build
WORKDIR /app

COPY . .

RUN chmod +X mvnw && ./mvnw -B -P css -DskipTests package


FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar /app/app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
