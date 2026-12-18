FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /build
COPY pom.xml .
COPY src ./src
RUN mvn -B -DskipTests package

FROM tomcat:10.1-jdk17-temurin
ENV EVENTRA_DB_URL="jdbc:h2:file:/data/eventra;DATABASE_TO_LOWER=TRUE"
ENV EVENTRA_DB_USER=sa
ENV EVENTRA_DB_PASSWORD=""
RUN mkdir -p /data
COPY --from=build /build/target/ROOT.war /usr/local/tomcat/webapps/ROOT.war
COPY docker-entrypoint.sh /usr/local/bin/eventra-entrypoint
RUN chmod +x /usr/local/bin/eventra-entrypoint
EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/eventra-entrypoint"]
