
# IT Project DB

Repositorio para la gestión de proyectos IT mediante bases de datos relacionales.

## Descripción
Este proyecto contiene scripts SQL y archivos de configuración para crear y administrar una base de datos orientada a la gestión de proyectos de tecnología de la información (IT). Incluye migraciones, tablas base, relaciones y operaciones CRUD.

## Estructura del proyecto

- `docker-compose.yml`: Configuración para levantar servicios necesarios (MySQL) usando Docker.
- `scripts/`: Carpeta con scripts SQL para crear y modificar la base de datos.
  - `ITP1.1__create_schema_and_table_to_handle_migrations.sql`: Crea el esquema principal (`itproyects`) y la tabla de control .
  - `ITP1.2__add_base_tables.sql`: Agrega las tablas base del sistema, incluyendo clientes, trabajadores, productos, fases, recursos, tipos y relaciones.
  - `ITP1.3__add_CRUD_for_sample_tables.sql`: Añade procedimientos almacenados y operaciones CRUD para las tablas principales.

## Principales tablas y relaciones

- **customer**: Clientes del sistema.
- **worker**: Trabajadores, con relación a posiciones y programación.
- **proyect**: Proyectos, relacionados con clientes y trabajadores.
- **product**: Productos desarrollados en los proyectos.
- **fase**: Fases de los proyectos.
- **resource**: Recursos utilizados en los proyectos.
- **spend**: Gastos asociados a proyectos y tipos de gasto.
- **Relaciones**: Tablas como `fase_product`, `fase_resource`, `worker_programming_language` gestionan relaciones N:M entre entidades.

## Migraciones y flujo de uso

1. Ejecuta `ITP1.1__create_schema_and_table_to_handle_migrations.sql` para crear el esquema y la tabla de control de versiones.
2. Ejecuta `ITP1.2__add_base_tables.sql` para crear todas las tablas base y relaciones.
3. Ejecuta `ITP1.3__add_CRUD_for_sample_tables.sql` para agregar procedimientos almacenados y datos de ejemplo.

## Requisitos

- Docker y Docker Compose instalados
- Cliente SQL (opcional, por ejemplo, DBeaver, MySQL Workbench, pgAdmin)

## Uso rápido

1. Clona este repositorio:
	```sh
	git clone https://github.com/AndresquinteroRious/it-proyect-db.git
	```
2. Inicia los servicios con Docker Compose:
	```sh
	docker-compose up -d
	```
3. Ejecuta los scripts SQL en orden desde la carpeta `scripts/` para inicializar la base de datos:
	- Primero: `ITP1.1__create_schema_and_table_to_handle_migrations.sql`
	- Segundo: `ITP1.2__add_base_tables.sql`
	- Tercero: `ITP1.3__add_CRUD_for_sample_tables.sql`

## Autor

Andrés Mauricio Quintero Rios

---
Si tienes sugerencias o encuentras algún problema, por favor abre un issue o envía un pull request.
