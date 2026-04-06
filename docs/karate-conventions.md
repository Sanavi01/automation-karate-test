# Karate Conventions

## Estructura actual

```
src/test/java/template/
├── RunAllTests.java
├── products/
│   ├── ProductsRunner.java
│   └── products.feature
└── users/
    ├── CreateAccountRunner.java
    ├── create-account.feature
    ├── UpdateAccountRunner.java
    ├── update-account.feature
    ├── DeleteAccountRunner.java
    └── delete-account.feature

src/test/resources/
├── data/users/
│   ├── create-user-request.json
│   └── update-user-request.json
└── schemas/
    ├── products/product.schema.json
    └── users/user-response.schema.json
```

## Convención

- Un feature por endpoint o verbo HTTP.
- Un runner por feature.
- `Background` con `* url baseUrl`.
- Datos en `src/test/resources/data/`.
- Esquemas en `src/test/resources/schemas/`.
- Tags recomendados: `@smoke`, `@regression`, `@negative`, `@products`, `@users`.

## Ejecución

```powershell
mvn test
mvn test -Dtest="template.RunAllTests"
mvn test -Dtest="template.products.ProductsRunner"
mvn test -Dtest="template.users.CreateAccountRunner"
mvn test -Dtest="template.users.UpdateAccountRunner"
mvn test -Dtest="template.users.DeleteAccountRunner"
```

## Reglas básicas

1. Cada escenario debe tener al menos una aserción útil.
2. Las solicitudes deben usar archivos en `data/` cuando aplique.
3. La validación estructural debe hacerse con `schemas/`.
4. Evita un feature monolítico cuando el flujo se puede separar por comportamiento.
