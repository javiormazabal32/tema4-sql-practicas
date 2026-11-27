# Tema 4 — Prácticas de SQL y Bases de Datos

Repositorio con las resoluciones en SQL (sintaxis compatible con SQLite) de las tres prácticas del **Tema 4** del Título Superior en Data Science (Curso 2026/27).

## Estructura del repositorio

| Archivo | Contenido | Base de datos / Tabla |
| :--- | :--- | :--- |
| `practica_1.sql` | Creación de tabla (`DDL`) e inserción de registros (`DML`) con restricciones `CHECK` y valores nulos (Ejercicios 1–5). | `ParaiZooHuesped` |
| `practica_2.sql` | Consultas `SELECT`, filtros con `LIKE`, funciones de texto (`UPPER`, `LENGTH`), fechas (`DATE`) y rangos (`BETWEEN`) (Ejercicios 1–10). | `movies` |
| `practica_3.sql` | Ordenación (`ORDER BY`), filtros combinados (`AND`/`OR`), franjas horarias (`strftime`) y control de nulos (`COALESCE`, `NULLIF`) (Ejercicios 1–6). | `movies` |

## Ejecución

Los scripts están preparados para ejecutarse directamente en cualquier cliente SQLite (como DB Browser for SQLite, DBeaver o la CLI de `sqlite3`):

- `practica_1.sql` es autocontenido: crea la tabla `ParaiZooHuesped`, inserta los registros solicitados y consulta el resultado final.
- `practica_2.sql` y `practica_3.sql` requieren tener cargada previamente la tabla `movies`.
