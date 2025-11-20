# Configuración y manual del proyecto

1. **Clona este repo base** o copia la estructura de carpetas y archivos.

2. **Genera el archivo `.env` del Docker para tu ambiente**

```bash
cp ./env.exampe ./env
```

3. **Arranca servicios base** (construye imágenes la primera vez):

```bash
make build
make up
```

4. **Clona el repositorio del proyecto en src**

```bash
git clone https://github.com/yourProfile/yourRepo.git .
```

5. **Genera APP_KEY y da permisos a storage**:

```bash
make key
# si es necesario:
docker-compose exec app bash -lc 'chmod -R ug+rw storage bootstrap/cache && chown -R appuser:appgroup storage bootstrap/cache'
```

6. **Genera el archivo `.env` de Laravel para tu ambiente**

```bash
cp ./src/env.exampe ./src/env
```

7. **Realiza la migración de la base de datos**:

```bash
make migrations
```

_Nota: Puedes usar este comando para pruebas de cambios en la base de datos_

8. **Abre la app**:

- Laravel vía Apache: [http://localhost:8080](http://localhost:8080)

---

## Tips de equipo (portabilidad real)

- **No commitees** `src/vendor`, `src/node_modules`, `src/storage/app/public/*`.
- Usa el **mismo .env** de ejemplo; cada dev puede sobreescribir variables locales si lo requiere.
- Si hay conflictos de permisos en Linux/Mac, pasa tu `UID`/`GID` al `compose` (el `Makefile` ya lo hace). En Windows (Docker Desktop) no es necesario.

---

## Troubleshooting rápido

- **404 en assets con Vite:** asegúrate que `vite.config.js` tenga `host: true` y el puerto expuesto `5173`.
- **PDO MySQL not found:** reconstruye la imagen `app` (extensión `pdo_mysql` ya instalada) → `make build`.
- **Permisos en storage/cache:** ejecuta el comando de permisos indicado en el paso 4.
- **Puerto 3306 ocupado:** el compose expone MariaDB en `3307:3306`. Cambia si lo necesitas.

---

## Checklist final

- [ ] `.env` de Docker configurado
- [ ] `docker-compose up -d` sin errores
- [ ] `git clone` en `src/` para agregar el proyecto
- [ ] `.env` de Laravel configurado y `APP_KEY` generado
- [ ] `php artisan migrate` ejecuta migraciones
- [ ] Laravel sirve en `http://localhost:8080` y HMR en `http://localhost:5173`
