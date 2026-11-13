# zyra_dailyrewards

Sistema de recompensas diarias para FiveM: racha de hasta 30 días, dos niveles de recompensa (básico y premium) y canje de códigos de activación premium. Incluye un panel NUI con Vue 3.

## Funciones verificadas

- Reclamación diaria con cooldown configurable (`Config.Cooldown`, 24 h por defecto).
- Racha: si pasa más de `Config.StreakExpiry` (48 h por defecto) sin reclamar, la racha vuelve al día 1.
- Recompensas de nivel básico y premium por día, con ítems, cantidades y dinero en efectivo (`Config.Rewards`).
- Canje de códigos que activan el nivel premium (`Config.RedeemCodes`). Cada código queda marcado como usado por ciudadano.
- Comandos de administración `resetdaily`, `setday` y `resetpremium`, permitidos a los grupos `admin` y `god` del framework.
- Mensajes al jugador en turco (`locales/tr.lua`) o inglés (`locales/en.lua`), según `Config.Language`.

## Tecnologias y dependencias

- Frameworks soportados (`Config.Framework`): `qbx` (qbx_core) o `qbcore` (qb-core).
- Inventarios soportados (`Config.Inventory`): `ox` (ox_inventory) o `qb` (qb-inventory).
- El manifest carga `@ox_lib/init.lua`, así que ox_lib debe estar instalado. Pendiente: confirmar si el código lo necesita de verdad.
- Interfaz: Vue 3 desde `cdn.jsdelivr.net` y Font Awesome desde `cdnjs.cloudflare.com`.
- Fuentes Evogria incluidas en `html/fonts/`.

## Prerrequisitos

- Qbox (qbx_core) o QBCore (qb-core).
- ox_inventory o qb-inventory.
- ox_lib.

## Instalacion

1. Copia la carpeta `zyra_dailyrewards` en tu directorio `resources`.
2. Configura `config/config.lua` (ver la sección siguiente).
3. Añade a `server.cfg`:

```cfg
ensure ox_lib
ensure zyra_dailyrewards
```

No hay SQL que importar. El progreso se guarda en los metadatos del jugador (`dailyrewards`) y los códigos usados en `server/used_codes.json`, que el recurso crea al arrancar si no existe.

## Configuracion

Todo está en `config/config.lua`:

- `Config.Framework`, `Config.Inventory` y `Config.Language`.
- `Config.Theme`: colores de la interfaz (hexadecimal `#rrggbb` o ARGB `FFC41B08`).
- `Config.OpenCommand` (por defecto `dailyrewards`) y `Config.OpenKey` (por defecto `F10`).
- `Config.Cooldown` y `Config.StreakExpiry`, en segundos.
- `Config.RedeemCodes`: códigos premium. En esta copia de staging están sustituidos por valores de ejemplo (`CODIGO_EJEMPLO_1` a `CODIGO_EJEMPLO_4`). Usa tus propios códigos en el servidor y no los publiques.
- `Config.Rewards`: recompensas por día para cada nivel.
- `Config.InventoryImagePath`: ruta de imágenes del inventario.

## Uso

- Comando `/dailyrewards` o tecla `F10` para abrir el panel.
- Comandos de administración: `/resetdaily [id]`, `/setday` y `/resetpremium`.

## Estructura

- `client/main.lua`: apertura del panel y eventos de cliente.
- `server/main.lua`: lógica de recompensas, canje de códigos, comandos de administración y persistencia.
- `server/used_codes.json`: códigos ya usados (generado en runtime, excluido en `.gitignore`).
- `config/config.lua`: configuración.
- `locales/`: textos en turco e inglés.
- `html/`: interfaz NUI.

## Estado

- Instalación no probada en un servidor FiveM.
- Los códigos de canje y un registro de uso en `server/used_codes.json` estaban en el origen. En esta copia de staging se sustituyeron por placeholders. Si esos códigos estuvieron en un repositorio o en un servidor público, deben rotarse.
- `used_codes.json` se escribe dentro de la carpeta del recurso. Si la carpeta se reemplaza al actualizar, se pierden los códigos ya usados. Pendiente: valorar moverlo a base de datos.
- La interfaz carga Vue y Font Awesome desde CDN.

## Licencia

La licencia de este recurso no está definida por el propietario. Hasta que se publique un archivo de licencia, no se conceden derechos de uso, copia o redistribución más allá de lo que el propietario autorice.
