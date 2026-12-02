FROM eclipse-temurin:17-jdk-alpine
WORKDIR /app

COPY Back-End/ ./Back-End/
WORKDIR /app/Back-End

RUN javac -encoding UTF-8 -cp ".:*" ISWConexion.java

EXPOSE 8080
CMD ["java", "-cp", ".:*", "ISWConexion"]