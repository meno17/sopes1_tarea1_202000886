# Tarea #01 — Script Bash para Simular la Creación de Contenedores Aleatorios

**Curso:** Sistemas Operativos 1  
**Autor:** José Ricardo Menocal Kong — *Carnet 202000886*  
**Sistema:** Ubuntu (GNU/Linux)

---

## 1) Preparación del entorno (Ubuntu)
```bash
# 1. Crear carpeta de la tarea
mkdir -p ~/proyectos/so1/tarea-1 && cd ~/proyectos/so1/tarea-1

# 2. (Opcional) Iniciar repositorio Git
git init
git branch -M main
```

> Si usarás GitHub o GitLab, crea el repositorio vacío primero y luego agrega el remoto:
```bash
git remote add origin https://<tu_plataforma>/<tu_usuario>/<tu_repo>.git
```

---

## 2) Comandos solicitados y ejemplos

### Navegación de directorios
```bash
pwd           # Muestra la ruta actual
ls -la        # Lista archivos (incluye ocultos) con detalles
cd /tmp       # Cambia al directorio /tmp
cd -          # Regresa al directorio anterior
```

### Manipulación de archivos
```bash
touch demo.txt                # Crea archivo vacío
cp demo.txt demo-copia.txt    # Copia
mv demo.txt demo-renombrado.txt  # Mueve o renombra
rm demo-copia.txt             # Elimina
```

### Visualización de contenido
```bash
echo "Hola" > demo-renombrado.txt
cat demo-renombrado.txt
more demo-renombrado.txt      # Avanza con barra espaciadora
less demo-renombrado.txt      # Navega con flechas, salir con 'q'
```

### Gestión de permisos
```bash
chmod 755 simulacion_crear_contenedores.sh    # rwxr-xr-x
# chown requiere privilegios; ejemplo:
# sudo chown $USER:$USER demo-renombrado.txt
```

Inserta aquí tus **capturas**:
- ![pwd y ls](img/Imagen pegada.png)
- ![touch/cp/mv/rm](img/Imagen pegada 2.png)
- ![cat/more/less](img/Imagen pegada 3.png)


---

## 3) Script: `simulacion_crear_contenedores.sh`

El script crea **entre 1 y 4** archivos `.txt` en el **mismo directorio del script**.  
Cada archivo se llama `contenedor_202000886_<ALEATORIO>.txt` y su **contenido es su propio nombre**.

**Guardar el archivo, dar permisos y ejecutarlo:**
```bash
# Copia este script en la carpeta de la tarea y hazlo ejecutable
cp ./simulacion_crear_contenedores.sh .
chmod +x simulacion_crear_contenedores.sh

# Ejecutar
./simulacion_crear_contenedores.sh

# Ver resultados
ls -l contenedor_*.txt
for f in contenedor_*.txt; do echo "--- $f ---"; cat "$f"; done
```

Inserta aquí tus **capturas de ejecución**:
- ![Ejecución del script](img/captura05.png)
- ![Archivos generados](img/captura06.png)

---

## 4) Evidencias en PDF (opcional según rúbrica)
Puedes exportar este README a PDF con `pandoc`:
```bash
sudo apt-get update && sudo apt-get install -y pandoc
pandoc README.md -o evidencias_tarea1.pdf
```

Inserta aquí capturas extra si tu docente lo solicita.

---

## 5) Subir al repositorio

```bash
git add .
git commit -m "Tarea 1: comandos + script + evidencias"
git push -u origin main
```

Asegúrate que la carpeta del repo se llame **`tarea-1`** e incluya:
- `README.md` con capturas.
- `simulacion_crear_contenedores.sh` con permisos de ejecución.
- Carpeta `img/` con tus imágenes.
