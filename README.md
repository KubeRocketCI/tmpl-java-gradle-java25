# tmpl-java-gradle-java25

KubeRocketCI template for a Spring Boot web application built with Gradle on Java 25.

It is a minimal REST service with one endpoint, a unit test, JaCoCo coverage and a Checkstyle configuration.

## Stack

| Component | Version |
|---|---|
| Java | 25 (Gradle toolchain) |
| Spring Boot | 4.0.6 |
| Build tool | Gradle 9.2.1 (use the wrapper, `./gradlew`) |
| Runtime image | `eclipse-temurin:25-jre-noble` |

## Build, test and run

```bash
./gradlew build           # compile, Checkstyle, tests, JaCoCo report and coverage check
./gradlew bootRun         # start on http://localhost:8080
curl localhost:8080/api/hello
```

JaCoCo fails the build below 50% line coverage. Checkstyle uses `config/checkstyle/checkstyle.xml`.

## Docker

The Dockerfile copies the jar built by Gradle, so build first:

```bash
./gradlew build
docker build -t java-gradle-java25 .
docker run --rm -p 8080:8080 java-gradle-java25
```

## Publishing

`publishToMavenLocal` works as is. The `nexus` publishing repository reads `NEXUS_HOST_URL`, `CI_USERNAME` and `CI_PASSWORD` from the environment and is used by the KubeRocketCI pipelines.

## Layout

```
build.gradle
Dockerfile
config/checkstyle/                    Checkstyle rules
src/main/java/io/kuberocketci/demo/   application and controller
src/test/java/io/kuberocketci/demo/   tests
```

## License

Apache License 2.0, see [LICENSE](LICENSE).
