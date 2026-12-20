# Prácticas SQL – Tema 4

**Autora:** Patricia Rivera Alonso  
**Institución:** ESIC University  
**Curso académico:** 2026-2027

---

## 1. Descripción del proyecto

Repositorio académico que recoge las prácticas 1, 2, 3, 4 y 6 correspondientes al Tema 4 de SQL, con un total de 44 ejercicios. *(La Práctica 5 no forma parte de esta entrega).*

El objetivo del proyecto es desarrollar competencias en la creación, manipulación, consulta y análisis de datos mediante SQL, aplicando los conceptos estudiados en clase.

A lo largo de las prácticas se trabaja de forma progresiva, desde la creación de tablas y la inserción de registros hasta la construcción de consultas avanzadas mediante funciones de agregación, subconsultas, estructuras condicionales, CTE y relaciones entre tablas.

## 2. Herramientas utilizadas

| Herramienta | Finalidad |
|---|---|
| Visual Studio Code | Entorno de desarrollo. |
| SQLTools | Conexión a bases de datos y ejecución de consultas. |
| SQLite | Sistema gestor de bases de datos. |
| Git | Control de versiones. |
| GitHub | Publicación y documentación del proyecto. |
| Markdown | Elaboración de documentación técnica. |
| ChatGPT y GitHub Copilot | Apoyo al aprendizaje, revisión y corrección de código. |

## 3. Organización del repositorio

El proyecto se divide en cinco prácticas organizadas según los contenidos trabajados y su nivel de complejidad.

| Práctica | Ejercicios | Contenido |
|---|---:|---|
| [Práctica 1](Practica1/) | 5 | Creación de tablas, tipos de datos e inserción de registros. |
| [Práctica 2](Practica2/) | 10 | Consultas, filtros, operadores y funciones SQL. |
| [Práctica 3](Practica3/) | 6 | Ordenación, condiciones múltiples, funciones temporales y tratamiento de valores nulos. |
| [Práctica 4](Practica4/) | 3 | Subconsultas, estructuras condicionales `CASE WHEN`, CTE y `JOIN`. |
| [Práctica 6](Practica6/) | 20 | Batería de ejercicios de dificultad progresiva, agregaciones, relaciones entre tablas, subconsultas y depuración de código. |
| **Total** | **44** | |

### Estructura de archivos

```text
Entrega/
├── Practica1/
│   ├── src/
│   └── docs/
│       └── IA.md
├── Practica2/
│   ├── src/
│   └── docs/
│       └── IA.md
├── Practica3/
│   ├── src/
│   └── docs/
│       └── IA.md
├── Practica4/
│   ├── src/
│   └── docs/
│       └── IA.md
├── Practica6/
│   ├── src/
│   └── docs/
│       └── IA.md
├── .gitignore
├── USO_IA.md
└── README.md
```

Cada práctica dispone de dos carpetas principales:

- `src/`: archivos SQL correspondientes a los ejercicios.
- `docs/`: documentación específica del uso de inteligencia artificial.

## 4. Conceptos trabajados

### Definición y manipulación de datos

- Creación de tablas: `CREATE TABLE`.
- Inserción de registros: `INSERT INTO`.
- Definición de tipos de datos.
- Tratamiento de valores `NULL`.
- Identificación de claves primarias y foráneas: `PRIMARY KEY` y `FOREIGN KEY`.

### Consulta y filtrado de datos

- Selección de registros: `SELECT` y `FROM`.
- Eliminación de duplicados en consultas: `DISTINCT`.
- Filtrado: `WHERE`, `LIKE`, `BETWEEN` y `NOT IN`.
- Operadores de comparación.
- Operadores lógicos: `AND` y `OR`.
- Alias de tablas y columnas: `AS`.
- Tratamiento de valores nulos: `IS NULL` e `IS NOT NULL`.

### Funciones y ordenación

- Funciones de texto: `LOWER()`, `UPPER()`, `LENGTH()` y `SUBSTR()`.
- Concatenación de texto mediante el operador `||`.
- Funciones temporales: `DATE()`, `TIME()` y `STRFTIME()`.
- Tratamiento de valores nulos: `COALESCE()`.
- Redondeo de resultados: `ROUND()`.
- Ordenación de resultados: `ORDER BY`, `ASC` y `DESC`.

### Agrupación y agregación de datos

- Agrupación de registros mediante `GROUP BY`.
- Filtrado de resultados agregados mediante `HAVING`.
- Funciones de agregación: `COUNT()`, `SUM()`, `AVG()` y `MAX()`.
- Diferenciación entre `COUNT(*)` y `COUNT(columna)`.
- Comprensión del orden lógico de procesamiento de una consulta SQL.

### Consultas avanzadas y relaciones entre tablas

- Subconsultas en `WHERE`, `FROM` y `HAVING`.
- Clasificación de registros mediante `CASE WHEN`.
- Expresiones de tabla comunes (CTE) mediante `WITH`.
- Combinación de tablas mediante `INNER JOIN`.
- Comprensión de las relaciones y la cardinalidad entre tablas.
- Agregación previa a la unión de tablas para evitar la multiplicación de registros.
- Comparación de valores individuales y agrupados con indicadores globales.

### Exploración y validación de datos

- Identificación de columnas y valores almacenados.
- Interpretación y comprobación de resultados.
- Detección y corrección de errores sintácticos y lógicos.
- Comprobación de las condiciones aplicadas en las consultas.
- Identificación de valores nulos y posibles anomalías en los datos.
- Análisis de particularidades sintácticas de SQLite (por ejemplo, el uso de `||` en lugar de `CONCAT()` en versiones de SQLite anteriores a 3.44).

## 5. Ejecución de los ejercicios

Para ejecutar las prácticas en un entorno local:

1. Clonar o descargar el repositorio.
2. Abrir el proyecto en Visual Studio Code.
3. Instalar la extensión SQLTools y su controlador para SQLite.
4. Incorporar las bases de datos correspondientes en la carpeta local `data/`.
5. Configurar las conexiones en SQLTools (`moviebig`, `world` y `crash`).
6. Abrir el archivo SQL del ejercicio y seleccionar su conexión activa.
7. Ejecutar la consulta y comprobar los resultados.

### Bases de datos y configuración local

Durante el desarrollo de las prácticas se han utilizado las siguientes bases de datos:

| Base de datos | Prácticas | Contenido |
|---|---|---|
| `crash.db` | Práctica 6 | Registros de accidentes aéreos. |
| `moviebig.db` | Prácticas 2, 3, 4 y 6 | Información sobre películas, valoraciones, presupuestos e ingresos. |
| `world.db` | Práctica 6 | Información sobre países, ciudades e idiomas. |

En la **Práctica 1**, la tabla `ParaiZooHuesped` se crea desde cero mediante `CREATE TABLE` en el propio archivo `Ejercicio1.sql` (p. ej. sobre una base de datos SQLite local).

Las bases de datos y los archivos de configuración local se excluyen del repositorio mediante el archivo `.gitignore`.

Para reproducir los ejercicios es necesario disponer de las bases de datos correspondientes y configurar sus conexiones en el entorno local.

Esta separación permite mantener un repositorio centrado en el código fuente y la documentación.

## 6. Uso de Inteligencia Artificial

Durante el desarrollo de las prácticas se han utilizado herramientas de inteligencia artificial para comprender conceptos, revisar consultas, detectar errores y generar o corregir código SQL.

La interacción ha incluido la formulación de consultas propias, el contraste con los apuntes de clase, la comprobación de resultados y el análisis de las soluciones propuestas por la IA.

En determinados ejercicios, la IA también ha proporcionado soluciones completas, posteriormente revisadas y analizadas.

En las prácticas avanzadas, su uso se ha centrado también en comprender el funcionamiento de las subconsultas, las CTE, el orden lógico de procesamiento de SQL, las relaciones entre tablas y el tratamiento de posibles anomalías en los datos.

### Documentación general

- [Informe general de uso de IA](USO_IA.md)
- [Conversación compartida en ChatGPT (Prácticas 1, 2 y 3)](https://chatgpt.com/share/6b0774d2-e018-83eb-a8ac-65442b8025a9)
- [Conversación compartida en ChatGPT (Prácticas 1 a 6)](https://chatgpt.com/share/6b283e68-dfc0-83eb-820d-36eb0f4b42f8)

### Documentación específica por práctica

| Práctica | Documentación |
|---|---|
| Práctica 1 | [Uso de IA – Práctica 1](Practica1/docs/IA.md) |
| Práctica 2 | [Uso de IA – Práctica 2](Practica2/docs/IA.md) |
| Práctica 3 | [Uso de IA – Práctica 3](Practica3/docs/IA.md) |
| Práctica 4 | [Uso de IA – Práctica 4](Practica4/docs/IA.md) |
| Práctica 6 | [Uso de IA – Práctica 6](Practica6/docs/IA.md) |

El informe general (`USO_IA.md`) recoge la respuesta al prompt facilitado por el profesor para las prácticas 1, 2 y 3, además de los enlaces compartidos y las referencias a las prácticas 4 y 6. Los documentos específicos de las prácticas 4 y 6 recogen las respuestas al prompt junto con su enlace compartido, mientras que los de las prácticas 1, 2 y 3 recogen la reflexión sobre el aprendizaje, la participación y las áreas de mejora.

---

*Proyecto académico · SQL · Tema 4 · ESIC University · 2026-2027*
