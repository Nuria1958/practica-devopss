# practica-devopss

Prácticas de DevOps con Bash en Linux (GitHub Codespaces).

## Práctica 1 – Comandos básicos (`practica_devops/`)

| # | Paso | Comando |
|---|------|---------|
| 1 | Creación del repositorio en GitHub | GitHub → **New repository** → `practica-devopss` |
| 2 | Creación del codespace | En el repo: **Code → Codespaces → Create codespace on main** |
| 3 | Identificar la ubicación actual | `pwd` |
| 4 | Listar el contenido de la ubicación actual | `ls -la` |
| 5 | Mostrar la información del sistema | `uname -a` (también `cat /etc/os-release`) |
| 6 | Crear una carpeta llamada practica_devops | `mkdir practica_devops` |
| 7 | Ingresar en la carpeta creada | `cd practica_devops` |
| 8 | Crear `notas.txt` y agregarle una línea | `echo "Mis primeras notas de la práctica DevOps" > notas.txt` |
| 9 | Crear el script `saludo.sh` que muestre un saludo | `nano saludo.sh` (ver contenido abajo) |
| 10 | Dar permiso de ejecución al script | `chmod +x saludo.sh` → ejecutar con `./saludo.sh` |
| 11 | Mostrar las variables del entorno | `env` (o `printenv`) |

Contenido de `saludo.sh`:

```bash
#!/bin/bash
# saludo.sh - Muestra un saludo
echo "¡Hola, $(whoami)! Bienvenido a la práctica DevOps."
echo "Fecha: $(date)"
```

Salida esperada:

```
¡Hola, codespace! Bienvenido a la práctica DevOps.
Fecha: ...
```

## Práctica 2 – Automatización con scripts Bash (`laboratorio_automatizacion/`)

`setup.sh` automatiza la preparación de un ambiente de desarrollo:

1. Crea la estructura de carpetas `proyecto_<usuario>/{src,docs,tests,logs,config}`
2. Registra información en `registro.log`
3. Valida el espacio de trabajo
4. Genera `reporte.txt`

```bash
cd laboratorio_automatizacion
chmod +x setup.sh
./setup.sh tu_nombre
cat reporte.txt
```
