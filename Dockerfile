FROM clojure:openjdk-17-lein
WORKDIR /app
COPY project.clj /app/
RUN lein deps
COPY . /app/
RUN lein ring uberjar
EXPOSE 3000
CMD ["java", "-jar", "target/uberjar/global-growth-standalone.jar"]
