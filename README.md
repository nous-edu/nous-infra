# nous-infra

Entorno local con Docker Compose y creación de la infraestructura en **Azure** del proyecto **Nous**.

- Guía completa: [nous-docs/08-entorno-local.md](https://github.com/nous-edu/nous-docs/blob/develop/08-entorno-local.md)
- Despliegue: [nous-docs/09-despliegue.md](https://github.com/nous-edu/nous-docs/blob/develop/09-despliegue.md)

```bash
make            # lista de atajos
make clonar     # clona los repos que falten al lado de nous-infra
make up         # crea .env si falta y levanta PostgreSQL + Azurite (lo normal mientras programas)
make todo       # todo el sistema (los 4 servicios)
make psql       # consola SQL de la base local
make down       # detener sin borrar datos
make reset      # borrar la base local (pide confirmación)
```

Sin `make` (por ejemplo en Windows sin Git Bash), los comandos equivalentes son:

```bash
cp .env.example .env
docker compose up -d postgres azurite         # solo dependencias (PostgreSQL + emulador de Blob)
docker compose --profile all up -d --build    # todo el sistema
docker compose down                           # detener (agrega -v para borrar los datos)
```

| Archivo | Qué es |
|---------|--------|
| `Makefile` | Atajos (`make help`) |
| `docker-compose.yml` | PostgreSQL + los 4 servicios |
| `.env.example` | Variables necesarias (copiar a `.env`) |
| `db/init/` | Scripts que corren al crear la base (esquemas por servicio) |
| `azure/provision.sh` | Crea todo en Azure (App Service, PostgreSQL, Blob, Application Insights) y conecta GitHub |
| `azure/provision.env.example` | Parámetros del script (copiar a `provision.env`, que no se sube) |

## Crear la infraestructura en Azure
```bash
az login && gh auth login
cd azure && cp provision.env.example provision.env   # completar
./provision.sh
```
Detalle: [09-despliegue.md](https://github.com/nous-edu/nous-docs/blob/develop/09-despliegue.md).

**Responsable:** @leonardo-200224 (LP, maintainers)
