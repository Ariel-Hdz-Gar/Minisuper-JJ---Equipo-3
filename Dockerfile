FROM eclipse-temurin:17-jdk-alpine
WORKDIR /app

# Copiar código fuente y recursos
COPY Back-End/ ./Back-End/
COPY Front-End/ ./Front-End/

# Compilar todos los .java incluyendo posibles librerías .jar en Back-End
WORKDIR /app/Back-End
RUN javac -cp ".:*" *.java

EXPOSE 8080

# Ejecutar la clase compilada (SIN -jar)
CMD ["java", "-cp", ".:*", "ISWConexion"]