# QA Automation API - Karate DSL

Proyecto de automatización de pruebas de APIs REST usando Karate DSL y Maven.

## Tecnologías
- Java 17
- Karate DSL
- Maven
- JSONPlaceholder API

## Casos Automatizados
- GET /posts
- POST /posts
- PUT /posts/{id}
- DELETE /posts/{id}

## Ejecución por Tags
```bash
mvn test -Dkarate.options="--tags @smoke"

## PASO 8: Subir a tu GitHub

```bash
git init
git add .
git commit -m "Initial QA Automation project with Karate"
git branch -M main
git remote add origin https://github.com/DevJuanAbregu/karate-api-automation.git
git push -u origin main
