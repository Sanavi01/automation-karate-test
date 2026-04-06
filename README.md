# Automatización Karate

Proyecto de pruebas API con Karate para Automation Exercise.

## Qué se implementó

- `GET /productsList` para consultar productos.
- `POST /createAccount` para crear usuarios.
- `PUT /updateAccount` para actualizar usuarios.
- `DELETE /deleteAccount` para eliminar usuarios.

## Estructura actual

- `src/test/java/template/products/` -> pruebas de productos.
- `src/test/java/template/users/` -> pruebas de usuarios separadas por verbo.
- `src/test/resources/data/users/` -> payloads de usuario.
- `src/test/resources/schemas/products/` -> esquema de productos.
- `src/test/resources/schemas/users/` -> esquema de respuestas de usuario.

## Cómo ejecutarlo

```powershell
mvn test
```

Ejecución por runner:

```powershell
mvn test -Dtest="template.RunAllTests"
mvn test -Dtest="template.products.ProductsRunner"
mvn test -Dtest="template.users.CreateAccountRunner"
mvn test -Dtest="template.users.UpdateAccountRunner"
mvn test -Dtest="template.users.DeleteAccountRunner"
```

## Evidencia

![Reporte de ejecución de Karate](image.png)

## Nota

- El proyecto usa `karate-config.js` para definir `baseUrl`.
- La convención ahora es un feature por endpoint o verbo, con su runner correspondiente.
