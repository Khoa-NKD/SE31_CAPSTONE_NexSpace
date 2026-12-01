# syntax=docker/dockerfile:1

FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /workspace

# Cache Maven dependencies before copying application sources.
COPY pom.xml ./
RUN mvn -B -ntp dependency:go-offline

COPY src ./src
RUN mvn -B -ntp clean package -DskipTests

FROM eclipse-temurin:17-jre-alpine AS runtime

RUN apk add --no-cache tesseract-ocr tesseract-ocr-data-vie tesseract-ocr-data-eng \
    && tesseract --list-langs | grep -x vie \
    && tesseract --list-langs | grep -x eng \
    && addgroup -S app && adduser -S app -G app

WORKDIR /app

# Copy the exact executable Spring Boot fat JAR (avoid wildcards matching *.original).
COPY --from=build --chown=app:app /workspace/target/spring-starter-0.0.1-SNAPSHOT.jar /app/app.jar

# Private storage fallback when Cloudinary flags are disabled.
RUN mkdir -p /app/data/organizer-contracts /app/data/organizer-documents \
    && chown -R app:app /app/data \
    && chmod 700 /app/data/organizer-contracts /app/data/organizer-documents

USER app

ENV PORT=8080
ENV JAVA_OPTS="-XX:+UseContainerSupport -XX:MaxRAMPercentage=65.0 -XX:InitialRAMPercentage=30.0 -Djava.security.egd=file:/dev/./urandom"

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=60s --retries=3 \
  CMD wget -q -O /dev/null "http://127.0.0.1:${PORT:-8080}/api/health" || exit 1

ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -jar /app/app.jar"]
