# Github CI Images

This repository builds and publishes Java CI images for Gradle and Maven. Both images include Node.js 24 and common
command-line tools used by Git Actions.

The image definitions share `scripts/install-common-tools.sh`; each Dockerfile selects its Java build tool and runtime
user.

| Image  | Dockerfile          | Base image                           | Published name          |
|--------|---------------------|--------------------------------------|-------------------------|
| Gradle | `Dockerfile_gradle` | `gradle:9-jdk25-noble`               | `brewbank/gradle-build` |
| Maven  | `Dockerfile_maven`  | `maven:3.9-eclipse-temurin-25-noble` | `brewbank/maven-build`  |

The workflow builds and publishes both images on pushes to `main` or when manually dispatched. Each image is tagged
`latest`, `25`, and with the commit SHA.

Build an image locally from the repository root with:

```sh
docker build -f Dockerfile_gradle -t brewbank/gradle-build:local .
docker build -f Dockerfile_maven -t brewbank/maven-build:local .
```

