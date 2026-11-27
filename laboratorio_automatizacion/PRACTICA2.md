# Práctica de Laboratorio 2: Automatización en DevOps mediante scripts Bash en Linux

## Scripts creados

| Parte | Script | Qué hace |
|-------|--------|----------|
| 2 | `setup.sh` | Crea `proyecto/` con las subcarpetas `scripts`, `logs` y `config` |
| 3 | `entorno.sh` | Usa la variable `PROYECTO` para crear el directorio `DevOps2026` |
| 4 | `logging.sh` | Agrega la fecha de cada ejecución a `ejecuciones.log` |
| 5 | `validar.sh` | Comprueba si existe el directorio `proyecto` |
| 6 | `reporte.sh` | Muestra el usuario, la fecha, el directorio actual y los archivos |
| 7 | `pipeline.sh` | Simula un pipeline de CI: preparar → validar → ejecutar → finalizar |

## Evidencia de ejecución

> Nota: `tree` no estaba instalado en el entorno de prueba (se instala con `sudo apt install tree -y`).
> Esta es la estructura que generaron los scripts:
>
> ```
> proyecto/
> ├── config/
> ├── logs/
> └── scripts/
> DevOps2026/
> build/
> ```

```text
## Parte 1
$ pwd
/home/user/practica-devopss/laboratorio_automatizacion
[código de salida: 0]

## Parte 2
$ ./validar.sh
Directorio inexistente
[código de salida: 0]

$ ./setup.sh
================================
 PREPARANDO AMBIENTE DEVOPS 
================================
Estructura creada correctamente
[código de salida: 0]

$ tree
environment: line 200: tree: command not found
[código de salida: 127]

## Parte 3
$ ./entorno.sh
Proyecto: DevOps2026
Directorio generado
[código de salida: 0]

## Parte 4
$ ./logging.sh
Registro almacenado
[código de salida: 0]

$ ./logging.sh
Registro almacenado
[código de salida: 0]

$ ./logging.sh
Registro almacenado
[código de salida: 0]

$ cat ejecuciones.log
Script ejecutado: Fri Nov 27 16:38:49 UTC 2026
Script ejecutado: Fri Nov 27 16:38:49 UTC 2026
Script ejecutado: Fri Nov 27 16:38:49 UTC 2026
[código de salida: 0]

## Parte 5
$ ./validar.sh
Directorio encontrado
[código de salida: 0]

## Parte 6
$ ./reporte.sh
========= REPORTE =========
Usuario:
root

Fecha:
Fri Nov 27 16:38:49 UTC 2026

Directorio actual:
/home/user/practica-devopss/laboratorio_automatizacion

Archivos:
DevOps2026
ejecuciones.log
entorno.sh
logging.sh
pipeline.sh
proyecto
reporte.sh
setup.sh
validar.sh
===========================
[código de salida: 0]

## Parte 7
$ ./pipeline.sh
INICIO PIPELINE
Paso 1: Preparar ambiente
Paso 2: Validar archivos
Validacion correcta
Paso 3: Ejecutar reporte
========= REPORTE =========
Usuario:
root

Fecha:
Fri Nov 27 16:38:49 UTC 2026

Directorio actual:
/home/user/practica-devopss/laboratorio_automatizacion

Archivos:
DevOps2026
build
ejecuciones.log
entorno.sh
logging.sh
pipeline.sh
proyecto
reporte.sh
setup.sh
validar.sh
===========================
PIPELINE COMPLETADO
[código de salida: 0]

## Parte 8
$ mv reporte.sh reporte_old.sh
[código de salida: 0]

$ ./pipeline.sh
INICIO PIPELINE
Paso 1: Preparar ambiente
Paso 2: Validar archivos
Error
[código de salida: 1]

```

Después de la Parte 8, `reporte_old.sh` se volvió a renombrar a `reporte.sh` para que el pipeline vuelva a funcionar.

## Reflexiones

**Parte 2. ¿Qué ventaja ofrece ejecutar un script frente a crear todas las carpetas manualmente?**
El script hace siempre exactamente los mismos pasos, en segundos y sin errores de tipeo ni pasos olvidados.
Se puede repetir para cada nuevo integrante del equipo, compartir con otros y guardar en Git, así queda documentado cómo se prepara el ambiente.
Ahorra tiempo y garantiza que todos los ambientes sean iguales.

**Parte 8. ¿Por qué es importante que el pipeline falle cuando detecta un problema?**
Si el pipeline siguiera adelante con un archivo faltante, podría desplegar algo roto o generar resultados incorrectos sin que nadie lo note.
Al fallar de inmediato (`exit 1`) se detiene el proceso, el problema se detecta temprano (*fail fast*), es más barato de corregir y no llega a producción.

## Actividad de cierre

**1. ¿Qué ventajas aporta la automatización en DevOps?**
Rapidez, repetibilidad y consistencia entre ambientes, menos errores humanos, trazabilidad (los scripts quedan versionados en Git) y escalabilidad: preparar 1 o 100 ambientes cuesta lo mismo.
Además libera al equipo de tareas repetitivas para enfocarse en trabajo de más valor.

**2. ¿Cuál fue la utilidad de los scripts Bash en esta práctica?**
Permitieron automatizar las tareas que se hacían a mano:
- crear la estructura de carpetas (`setup.sh`)
- parametrizar con variables (`entorno.sh`)
- registrar actividades en logs (`logging.sh`)
- validar el espacio de trabajo (`validar.sh`)
- generar reportes (`reporte.sh`)
- encadenar todo en un flujo tipo CI (`pipeline.sh`)

**3. ¿Qué relación existe entre pipeline.sh y un pipeline CI/CD real?**
`pipeline.sh` sigue la misma lógica que GitHub Actions, Jenkins, GitLab CI o Azure DevOps: ejecuta etapas en orden (preparar el ambiente, validar recursos, ejecutar tareas, finalizar) y se detiene si una etapa falla.
La diferencia es que las herramientas reales se activan solas (por ejemplo con cada `git push`), corren en servidores o contenedores limpios, ejecutan compilaciones, pruebas y despliegues, y muestran los resultados y logs en una interfaz.

**4. ¿Por qué son importantes los códigos de salida como exit 1?**
El código de salida es la forma en que un programa le avisa a quien lo ejecutó si terminó bien (`0`) o con error (distinto de `0`).
Las herramientas de CI/CD lo usan para decidir si una etapa pasó o falló y si deben continuar o detener el pipeline.
Sin `exit 1`, el script mostraría "Error" pero terminaría con código `0`, y el sistema lo tomaría como un éxito.

**5. ¿Cómo podrían ampliar el pipeline desarrollado?**
- Agregar `set -e` para que se detenga ante cualquier error.
- Registrar cada etapa en `ejecuciones.log` usando `logging.sh`.
- Llamar a `validar.sh` y `setup.sh` como etapas del pipeline.
- Agregar etapas de pruebas automáticas, análisis de código (por ejemplo `shellcheck`), compilación y empaquetado en `build/`.
- Construir una imagen Docker y desplegarla.
- Enviar notificaciones si falla.
- Recibir parámetros con variables (ambiente dev/test/prod).
- Ejecutarlo de verdad con GitHub Actions en cada `push`.
