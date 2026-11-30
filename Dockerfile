# Image de base avec JRE 17
FROM eclipse-temurin:17-jre-jammy

# Metadonnees
LABEL maintainer="contact@beedigital.tn"
LABEL version="1.0"
LABEL description="BeeStore - API de gestion de produits"

# Repertoire de travail
WORKDIR /app

# Copier le JAR deja construit par Maven
COPY target/beestore-1.0.0.jar app.jar

# Port expose (documentation, ne publie rien a lui seul)
EXPOSE 8080

# Commande de demarrage
ENTRYPOINT ["java", "-jar", "app.jar"]

# Installer curl pour le healthcheck
RUN apt-get update && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*

# Healthcheck : verifie que l'application repond
HEALTHCHECK --interval=30s --timeout=3s --start-period=20s --retries=3 \
    CMD curl -f http://localhost:8080/actuator/health || exit 1