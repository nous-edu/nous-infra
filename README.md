# rumbo-infra

Entorno local con Docker Compose y notas de despliegue del proyecto **Rumbo**.

- Guía completa: [rumbo-docs/07-entorno-local.md](https://github.com/rumbo-edu/rumbo-docs/blob/develop/07-entorno-local.md)
- Despliegue: [rumbo-docs/08-despliegue.md](https://github.com/rumbo-edu/rumbo-docs/blob/develop/08-despliegue.md)

```bash
cp .env.example .env
docker compose up -d postgres                 # solo la base de datos
docker compose --profile all up -d --build    # todo el sistema
docker compose down                           # detener (agrega -v para borrar los datos)
```

| Archivo | Qué es |
|---------|--------|
| `docker-compose.yml` | PostgreSQL + los 4 servicios |
| `.env.example` | Variables necesarias (copiar a `.env`) |
| `db/init/` | Scripts que corren al crear la base (esquemas por servicio) |

**Responsable:** CS-1 (maintainers)
