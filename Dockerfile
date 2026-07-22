# FROM openjdk:17-jdk-slim
FROM eclipse-temurin:17-jdk
ENV APP_HOME=/app/
WORKDIR ${APP_HOME}
COPY build/libs/*.jar shop.jar
RUN mkdir -p /app/shop/item
RUN chmod -R +w /app/shop
EXPOSE 9898
CMD ["java", "-jar", "shop.jar"]