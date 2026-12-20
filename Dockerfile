FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B -DskipTests package

FROM eclipse-temurin:21-jre

WORKDIR /app
COPY --from=build /app/target/*.jar app.jar

# Vercel routes requests to port 80 by default. Spring reads PORT at runtime.
ENV PORT=80
EXPOSE 80

ENTRYPOINT ["sh", "-c", "exec java -Dserver.port=${PORT:-80} -jar /app/app.jar"]
