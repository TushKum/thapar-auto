# Root Dockerfile so a Render web service created from the repo root (no
# Blueprint) can build the API. Same image as backend/Dockerfile.
FROM eclipse-temurin:17-jdk AS build
WORKDIR /src
COPY backend/gradlew backend/settings.gradle.kts backend/build.gradle.kts ./
COPY backend/gradle gradle
RUN chmod +x gradlew && ./gradlew --no-daemon dependencies > /dev/null || true
COPY backend/src src
RUN ./gradlew --no-daemon bootJar -x test

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /src/build/libs/*.jar app.jar
# Defaults for the hosted demo; Render environment variables override them.
ENV SPRING_PROFILES_ACTIVE=dev \
    DEMO_MODE=true \
    CORS_ORIGINS=https://tushkum.github.io,https://tmittal24.github.io \
    UPLOADS_DIR=/tmp/uploads \
    JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75"
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
