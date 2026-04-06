# Automatización Karate

Proyecto de pruebas API con Karate para Automation Exercise.

## Qué se implementó

- Validación de productos con `GET /productsList`.
- Creación, actualización y eliminación de usuarios con `POST /createAccount`, `PUT /updateAccount` y `DELETE /deleteAccount`.
- Uso de datos dinámicos y validación de respuestas con esquemas Karate.

## Cómo ejecutarlo

```powershell
mvn test -Dtest="template.automationexercise.AutomationExerciseRunner"
```

Para ejecutar todo el proyecto:

```powershell
mvn test
```

## Estructura principal

- `src/test/java/template/automationexercise/` -> feature y runner de la suite actual.
- `src/test/resources/data/users/` -> payloads de creación y actualización.
- `src/test/resources/schemas/products/` -> esquema de productos.
- `src/test/resources/schemas/users/` -> esquema de respuestas de usuario.

## Notas

- El proyecto usa `karate-config.js` para `baseUrl`.
- La suite actual está enfocada solo en Automation Exercise.
