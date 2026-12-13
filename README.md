<p align="center">
  <img src="docs/assets/header.svg" alt="MySQL Databases: BD, 1st year of DAM, MySQL" width="100%">
</p>

<p align="center"><b>Notes, exercises and mock exams with MySQL for the Databases module.</b></p>

1st year of DAM (Multiplatform Application Development). The repository follows the official work units (UT). Each unit keeps the course notes (PDF, ODT) next to the exercises: draw.io diagrams in UT02 and `.sql` scripts from UT03 on. The material itself is in Spanish.

```text
   DESIGN          DEFINE          QUERY           CHANGE          PROGRAM
 +---------+     +---------+     +---------+     +----------+    +------------+
 | ER and  | --> | DDL and | --> | joins   | --> | commit   | -> | procedures |
 | normal  |     | DML     |     | views   |     | rollback |    | triggers   |
 +---------+     +---------+     +---------+     +----------+    +------------+
```

---

## Getting started

```powershell
gh repo clone joseantoniopastorrivera-dev/mysql-databases
cd mysql-databases
```

The scripts target MySQL 8. Open them in MySQL Workbench, or run one from the command line against an existing database:

```powershell
cmd /c "mysql -u root -p your_database < ut03-lenguaje-sql-y-ddl-dml\3-2-gestion-de-tablas\actividad2.1.sql"
```

Open the `.drawio` diagrams with draw.io (desktop or app.diagrams.net).

---

## Units

| Folder | Topics | Key idea |
| --- | --- | --- |
| `ut01-introduccion-a-las-bases-de-datos/` | File types, database concepts, DBMS architecture, data protection law and big data | A DBMS separates the data from the programs that use it |
| `ut02-diseno-conceptual-y-modelo-relacional/` | Entity-relationship and extended ER models, mapping to the relational model, normalisation | Design the model before writing any table |
| `ut03-lenguaje-sql-y-ddl-dml/` | Database creation, table management (DDL), data manipulation (DML), users and roles (DCL) | Constraints in the schema keep the data valid |
| `ut04-consultas-avanzadas-y-vistas/` | Basic and summary queries, subqueries, multi-table joins, derived tables, views and query optimisation | Ask the database for exactly the rows you need |
| `ut05-edicion-de-datos-y-transacciones/` | Advanced data editing, transactions (`START TRANSACTION`, `COMMIT`, `ROLLBACK`) and locking (`FOR UPDATE`) | A transaction applies all its changes or none |
| `ut06-programacion-de-bases-de-datos/` | Stored procedures, functions, control structures, cursors, error handling, triggers and graphical tools | Business rules can live inside the database |
| `examenes-ut05-y-ut06/` | Solved mock exams on flight and room bookings with transactions and triggers | Exam practice for the last two units |

<details><summary><b>Subfolders</b></summary>

| Folder | Contents |
| --- | --- |
| `ut03-.../3-1-intro-creacion-bd/` | Notes and summary on creating databases |
| `ut03-.../3-2-gestion-de-tablas/` | Table creation and `ALTER TABLE` activities (`actividad2.*.sql`) |
| `ut03-.../3-3-intro-dml/` | `INSERT`, `UPDATE` and `DELETE` activity and summary |
| `ut03-.../3-4-gestion-usuarios/` | User, privilege and role exercises |
| `ut03-.../examenes/` | Second-term exams: projects and employees, bookings (models A and B), social network and DCL |
| `ut04-.../4-1-consultas-basicas/` to `4-6-vistas/` | One folder per query topic, with notes and solutions |
| `ut04-.../4-7-optimizacion-de-consultas/` | Query optimisation activities (`actividad1.*.sql`) |
| `ut05-.../5-1-edicion-de-datos/` to `5-3-bloqueos/` | Data editing, transactions and locking, with solutions |
| `ut06-.../6-1-programacion/` | Database programming notes and solutions |

</details>

---

## Stack

| Area | Tools |
| --- | --- |
| Database system | MySQL 8, MySQL Workbench |
| Diagrams | draw.io |
| Online testing | SQLiteOnline, DB-Fiddle, OneCompiler |
| Version control | Git, GitHub, GitHub Desktop |
| Quality | markdownlint on every pull request and push to `main` |

---

## Maintainer

| | Name | GitHub | Role |
| --- | --- | --- | --- |
| <img src="https://github.com/joseantoniopastorrivera-dev.png?size=120" width="60" height="60" alt="José Antonio Pastor Rivera"> | **José Antonio Pastor Rivera** | [@joseantoniopastorrivera-dev](https://github.com/joseantoniopastorrivera-dev) | Creator |
