FROM maven:3.9-eclipse-temurin-17-alpine AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B -ntp package -DskipTests \
 && cp "$(ls target/*.jar | grep -v '^target/original-' | head -1)" /app/built.jar

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/built.jar app.jar
EXPOSE 8888
CMD ["sh", "-c", "mkdir -p /tmp/run && cd /tmp/run && exec java -jar /app/app.jar"]
