# --- build stage ---
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn -B -q dependency:go-offline
COPY src ./src
RUN mvn -B -q package -DskipTests

# --- runtime stage: distroless (glibc, no shell) ---
# gcr.io/distroless/java21-debian12 ENTRYPOINT is ["java","-jar"]; CMD supplies the jar.
FROM gcr.io/distroless/java21-debian12
COPY --from=build /app/target/java-df-distroless-1.0.0.jar /app.jar
EXPOSE 8080
CMD ["/app.jar"]
