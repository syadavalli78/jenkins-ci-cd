FROM eclipse-temurin:21-jre
WORKDIR /appContainer
COPY ./target/SpringDockerCiCd.jar /appContainer
EXPOSE 8282
CMD ["java","-jar","SpringDockerCiCd.jar"]