FROM eclipse-temurin:25-jre-noble
COPY ./build/libs/*.jar /home/app.jar
CMD ["java","-jar","/home/app.jar"]
