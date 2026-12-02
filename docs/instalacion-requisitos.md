# Instalación y Requisitos 

---

<p style="text-align: justify;">Esta guía detalla el montaje paso a paso de un entorno de inteligencia artificial 100 % portable en una unidad USB, sin necesidad de instalar programas ni Docker en el ordenador anfitrión. Todo el sistema (motor de modelos e interfaz gráfica) se ejecuta directamente desde la memoria externa.</p style="text-align: justify;">

<p style="text-align: justify;">Para lograr un montaje 100 % portable en el USB sin depender de Docker en el equipo anfitrión, la solución consiste en llevar tanto Ollama (en versión .zip portable) como Open WebUI dentro de un entorno virtual aislado de Python (o Python embebido) guardado en la propia unidad USB. </p style="text-align: justify;">

---

## 1. Requisitos de Hardware y Software 

---

<p style="text-align: justify;">Antes de comenzar con el montaje, nos aseguraremos de que tanto la unidad USB como el equipo donde vayamos a conectarlo cumple con las condiciones de rendimiento recomendadas.</p style="text-align: justify;">

### Tabla de Requisitos del Sistema

| Componente | Especificación Mínima | Especificación Recomendada | 
| :--- | :--- | :--- |
| **Sistema Operativo (Anfitrión)** | Windows 10 (64 bits, versión 1903 o superior) | Windows 11 (64 bits) actualizado | 
| **Unidad USB** | Pendrive USB 3.0 de 32 GB | SSD externo USB 3.2 Gen 2 de 64 GB o más | 
| **Velocidad de Lectura USB** | 100 MB/s | > 400 MB/s (para carga rápida de modelos) | 
| **Software en el PC Anfitrión** | Ninguno (si se usa Python embebido en el USB) | Navegador web moderno (Chrome, Edge, Firefox) |


### Requisitos de RAM según el Modelo

| Tamaño del Modelo | Ejemplos | RAM del Sistema (solo CPU) | VRAM Dedicada (GPU) |
| :--- | :--- | :--- | :--- |
| **Pequeño (3B)** | `llama3.2:3b`, `phi3:mini` | Mínimo 8 GB RAM | 4 GB VRAM |
| **Mediano (7B - 8B)** | `llama3.1:8b`, `mistral:7b` | Mínimo 16 GB RAM | 6 GB - 8 GB VRAM |
| **Grande (14B+)** | `qwen2.5:14b`, `gemma2:27b` | Mínimo 32 GB RAM | 12 GB - 16 GB VRAM |

---

## 2. Estructura de Carpetas en el USB

```text
Unidad de USB (F:)
└── IA_PORTABLE/          <-- Carpeta raíz del proyecto
    ├── ollama/           <-- Motor de inteligencia artificial
    │   ├── bin/          <-- Ejecutable de Ollama
    │   └── models/       <-- Modelos descargados
    └── webui/            <-- Interfaz web
        ├── data/         <-- Historial de chats y usuarios
        └── python/       <-- Entorno portable de Python
```

## 3.1. Preparación de Ollama Portable en el USB 

<p style="text-align: justify;">En lugar de utilizar el instalador OllamaSetup.exe, utilizaremos el paquete comprimido oficial:</p style="text-align: justify;">
---
<p style="text-align: justify;">Primeros pasos:</p style="text-align: justify;">

1. Accedemos al repositorio oficial de Ollama en Github (github.com/ollama/ollama/releases).
![repo_github](img/paso1_ollama.png)
2. Descargamos el archivo "ollama-windows-amd64.zip"
![Versión de Ollama a descargar](img/version_ollama_descargar.png)
3. Descomprimimos todos los archivos en E:\IA-Portable\ollama\bin\ 
![descomprimir](img/paso3_desc_archivo.png)   

### Preparamos el Script de arranque de Ollama:

<p style="text-align: justify;">Creamos un archivo de texto .bat en la siguiente ruta: E:\IA-Portable\iniciar-ollama.bat. Una vez creado, añadimos al archivo el Script de activación:</p style="text-align: justify;">

```text
@echo off
title Servidor Ollama Portable
echo Iniciando motor de modelos Ollama desde el USB...

:: Redirige la carpeta de modelos al interior del USB
set OLLAMA_MODELS=%~dp0ollama\models

:: Permite conexiones locales desde la interfaz web
set OLLAMA_HOST=127.0.0.1:11434

:: Ejecuta el servidor portable
"%~dp0ollama\bin\ollama.exe" serve
pause
```
!!! info "Explicación del Script: ¿Qué hace la línea `set OLLAMA_MODELS=%~dp0ollama\models`?"
    <p style="text-align: justify;">La variable <code>%~dp0</code> obtiene automáticamente la ruta exacta de donde está guardado el archivo <code>.bat</code>. Por lo tanto, gracias a esto podemos conectar el USB a cualquier equipo y aunque le asigne a nuestro USB otra letra distinta (F:, G: ...), Ollama seguirá guardando y leyendo los modelos dentro de la memoria USB sin tocar el disco local del equipo.</p>

### Consola Ollama:
<p style="text-align: justify;">Una vez ya hemos completado los pasos, tendremos acceso a la consola de Ollama:</p style="text-align: justify;">
![Versión de Ollama a descargar](img/consola_ollama.png)

!!! info "Información de la consola que nos confirma:"
    1. Ruta portable activa: OLLAMA_MODELS:F:\IA_PORTABLE\ollama\models
    2. Servidor escuchando : 127.0.0.1:11434 (version 0.40.18)
    3. Hardware detectado: Hareconocido los 15.4 Gb de memoria RAM del sistema y una gráfica integrada.
   
### Descargamos un modelo de IA ligero (llama3.2:3b)

Con el servidor `iniciar-ollama.bat` abierto en segundo plano, abrimos una nueva ventana de terminal, situandonos en la carpeta `bin` del USB y descargamos el modelo ligero `llama3.2:3b`:

```bat
cd /d F:\IA_PORTABLE\ollama\bin
.\ollama.exe pull llama3.2:3b
```
![imagen_ligera](img/modelo_ligero.png)  

## 3.2. Preparación del despliegue portable de Open WebUI 

<p style="text-align: justify;">Para poder utilizar Ollama en cada equipo al que lo conectemos de manera sencilla, utilizaremos Open WebUI mediante una distribución portable de Python 3.11 alojada en el propio USB:</p style="text-align: justify;">

<p style="text-align: justify;">Paso a paso:</p style="text-align: justify;">

### 1. Preparación de Python en el USB

1. Descargamos Python desde: python.org/downloads/windows/. Buscamos la version 3.12, es la más estable probada con Open WebUI.

    ![version_python](img/version_python.png)

2. Descomprimimos todo el contenido del .zip que hemos descargado en la ruta: `\webui\python\`

3. Abrimos el archivo python314._pth con el bloc de notas, borramos la almohadilla de la última línea (`#import site` -> `import site`) y guardamos los cambios.

    ![bloc_notas_py](img/edit_archivo_py.png)

4. Descargamos el archivo get-pip.py desde el siguiente enlace: https://bootstrap.pypa.io/get-pip.py. Esto nos va a permitir que la IA sea portable 100%.

5. Por último, ejecutamos el siguiente comando en la terminal `.\python.exe get-pip.py` para preparar el entorno portable:

    ![activacion_py](img/comando_py.png)

### 2. Preparacion de Open WebUI

* Abrimos la ruta `\webui\python\` en la terminal (PowerShell o CMD) para instalar Open WebUI directamente dentro del entorno portable del USB. Una vez dentro, ejecutamos el siguiente comando:
   
   `.\python.exe -m pip install open-webui`

   ![inst_openwebui](img/opènwebui_install.png)

* Compatibilidad con Windows: Antes de arrancar la interfaz por primera vez, tenemos que aplicar un pequeño ajuste en el código del paquete instalado en el USB. Esto lo hacemos para evitar que busque una ruta exclusiva de Linux (/tmp)
    

!!! info "Corrección:"
    1. <p style="text-align: justify;">Abrimos con el bloc de notas el archivo `\webui\python\Lib\site-packages\open_webui\utils\machines\managed.py` </p>
    2. Localizamos la línea 48 y eliminamos: `dir='/tmp'`. Ahora utilizará la carpeta nativa de Windows.

* Preparamos el .bat de arranque para WebUI, esto nos permitira arrancar la interfaz y abrir el navegador automáticamente en el equipo al que nos conectemos:

```text
@echo off
title Interfaz Open WebUI Portable
echo Cargando interfaz web en el navegador...

:: Guarda los chats, usuarios y ajustes dentro del USB
set DATA_DIR=%~dp0webui\data

:: Conecta con el servidor Ollama portable
set OLLAMA_BASE_URL=[http://127.0.0.1:11434](http://127.0.0.1:11434)

:: Abre el navegador del equipo anfitrión tras 5 segundos
start "" cmd /c "timeout /t 5 >nul && start http://localhost:8080"

:: Inicia Open WebUI desde el Python del USB en el puerto 8080
"%~dp0webui\python\Scripts\open-webui.exe" serve --port 8080
pause
```
![bat_openwebui](img/bat_webui.png)

## 4. Como ejecutarlo en cualquier equipo

Una vez completada la instalación en el pendrive, el entorno es 100 % autónomo. Para utilizarlo en cualquier ordenador Windows basta con seguir estos dos pasos en orden:

* En primer lugar iniciamos el .bat de para iniciar Ollama, este es el motor de la IA 
  
![consola_ollama](img/consola_ollama_p4.png)

Se abrirá una consola que levanta la API local en segundo plano, tenemos que mantenerla abierta todo el tiempo que estemos usandola.
  

* Seguidamente iniciamos el .bat de Open WebUI, una vez que cargue se nos abrirá el navegador automáticamente en `http://localhost:8080`
   
 ![consola_openwebui](img/consola_owp4.png)

* Por último ya tenemos la interfaz con nuestro modelo de IA completamente funcionando.
   
 ![navegador](img/interfaz_web.jpeg)



