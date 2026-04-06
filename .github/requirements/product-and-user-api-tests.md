# Requirement: product-and-user-api-tests

## Objective
Validar que los endpoints publicos de la API de Automation Exercise funcionan correctamente para operaciones basicas CRUD, asegurando que:

- Se pueden consultar productos
- Se pueden crear usuarios
- Se pueden actualizar datos de usuario
- Se pueden eliminar usuarios
- Las respuestas cumplen con la estructura esperada y codigos HTTP correctos

## Domain
products, users

## API Base URL
https://automationexercise.com/api

## Endpoints to Test
- `GET /productsList` - Obtener listado de productos
- `POST /createAccount` - Crear un nuevo usuario
- `PUT /updateAccount` - Actualizar informacion del usuario
- `DELETE /deleteAccount` - Eliminar usuario existente

## Authentication
None

Nota: esta API no usa autenticacion tipo Bearer, pero requiere enviar datos como email y password en el body para operaciones como update y delete.

## Expected Behavior (Happy Path)
- When se hace un GET a `/productsList`
  - Then se obtiene un status 200 y una lista de productos
- When se hace un POST a `/createAccount` con datos validos
  - Then se crea el usuario correctamente y retorna mensaje de exito
- When se hace un PUT a `/updateAccount` con datos validos
  - Then la informacion del usuario se actualiza correctamente
- When se hace un DELETE a `/deleteAccount` con credenciales validas
  - Then el usuario se elimina correctamente

## Validation Rules
- Response must contain `responseCode`
- Status code must be 200 en casos exitosos
- Field `responseCode` must be 200 en casos exitosos
- Response debe contener `message` indicando exito
- En GET:
  - Debe existir el campo `products`
  - `products` debe ser una lista
- En POST:
  - Debe retornar mensaje tipo `User created!`
- En PUT:
  - Debe retornar mensaje tipo `User updated!`
- En DELETE:
  - Debe retornar mensaje tipo `Account deleted!`

## Test Data Requirements
- Para crear usuario:
  - name
  - email unico, generado dinamicamente
  - password
  - title, birth_date, birth_month, birth_year
  - firstname, lastname, company, address, etc.
- Para update/delete:
  - Se necesita un usuario previamente creado
  - Se debe reutilizar email y password
- Recomendacion para email dinamico:
  - `test_${timestamp}@mail.com`

## Edge Cases & Negative Scenarios
- Crear usuario con email existente -> expect error
- Crear usuario sin campos obligatorios -> expect fallo
- Actualizar usuario inexistente -> expect error
- Eliminar usuario con credenciales incorrectas -> expect error
- GET sin endpoint valido -> expect 404

## Notes
- API docs: https://automationexercise.com/api_list
- La API devuelve `responseCode` en el body, no siempre usa correctamente los codigos HTTP
- No requiere autenticacion externa
- Ideal usar `Background` en Karate para reutilizar datos
- Se recomienda encadenar pruebas:
  - Crear usuario
  - Actualizar usuario
  - Eliminar usuario