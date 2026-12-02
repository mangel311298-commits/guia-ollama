# Funcionamiento de la IA Local y Gestión de Modelos

<p style="text-align: justify;">Una vez desplegados Ollama y Open WebUI dentro de la unidad USB, el entorno está listo para operar de forma completamente autónoma en cualquier equipo Windows.En esta sección se detalla el orden de arranque, los comandos esenciales de consola, el manejo de la interfaz web y las recomendaciones clave para evitar fallos durante el uso diario..</p style="text-align: justify;">

---

## 1. Puesta en marcha del sistema

<p style="text-align: justify;">Para iniciar el entorno en cualquier ordenador anfitrión, es fundamental respetar el orden de ejecución para que la interfaz web encuentre la API del motor ya activa:</p style="text-align: justify;"> 

1. **Conectar la unidad USB:** Inserta el pendrive preferiblemente en un puerto **USB 3.0 o superior** (habitualmente de color azul) para agilizar la lectura de los modelos.
   
2. **Arrancar el motor (Ollama):** Ejecuta el script `iniciar-ollama.bat` desde la raíz del USB. Se abrirá una consola negra que levanta el servidor local en el puerto `11434` y apunta `OLLAMA_MODELS` hacia el pendrive. **No cierres esta ventana** mientras uses la IA.
   
3. **Arrancar la interfaz (Open WebUI):** Ejecuta `iniciar-webui.bat`. El entorno embebido de Python 3.12 iniciará el servidor web en el puerto `8080`.
   
4. **Acceder desde el navegador:** Abre tu navegador web y entra en `http://localhost:8080`. En el primer acceso deberás crear un usuario administrador local (estos datos se guardan exclusivamente en `webui\data\webui.db` dentro de tu USB).

---

## 2. Guía de comandos básicos en la consola de Ollama:

<p style="text-align: justify;">Aunque el uso habitual se realiza desde la interfaz gráfica, la gestión y descarga de modelos se lleva a cabo mediante `ollama.exe` desde una terminal situada en la carpeta `ollama` del USB (con el servidor iniciado para que respete la ruta portable):</p style="text-align: justify;">

| Acción | Comando | Descripción |
| :--- | :--- | :--- |
| **Descargar modelo** | `.\ollama.exe pull llama3.2:3b` | Descarga los pesos del modelo en el USB sin abrir sesión de chat. |
| **Probar en consola** | `.\ollama.exe run llama3.2:3b` | Descarga (si falta) y abre una conversación directa en terminal (`/bye` para salir). |
| **Listar modelos** | `.\ollama.exe list` | Muestra todos los modelos almacenados en el USB junto con su tamaño en disco. |
| **Estado en memoria** | `.\ollama.exe ps` | Indica qué modelo está cargado en RAM/VRAM y el porcentaje de uso de CPU/GPU. |
| **Eliminar modelo** | `.\ollama.exe rm llama3.2:3b` | Borra un modelo del USB para liberar espacio de almacenamiento. |

---

## 3. Uso de la interfaz gráfica (Open WebUI)

* **Selección de modelo:** En la barra inferior derecha, despliega el selector de modelos y elige cualquiera de los que hayas descargado previamente en el USB (por ejemplo, `llama3.2:3b` o `qwen2.5-coder:3b`).

    ![seleccion_modelo](img/seleccion_modelo.png)


* **Gestión de conversaciones:** Cada chat queda guardado automáticamente en el historial lateral izquierdo, permitiendo renombrar, exportar o eliminar sesiones.

    ![menu_chats](img/menu_lateral%20.png)
  


* **Prompts del sistema y parámetros:** Desde el panel de ajustes de conversación (icono superior derecho) es posible definir instrucciones de comportamiento (*System Prompt*) o ajustar la creatividad (*Temperature*) sin modificar el modelo base.
    
    ![menu_promt](img/parametros_pront.png)


* **Adjuntar archivos locales:** Permite subir documentos de texto o código directamente en el chat para analizarlos o resumirlos sin que salgan del equipo.

    ![adjuntar_archivos](img/adjuntar_archivos.png)

---

## 4. Prueba de funcionamiento - Ejemplo de **PROMT**

Para comprobar que la comunicación entre **Open WebUI** y **Ollama** responde correctamente en modo offline, basta con seleccionar el modelo instalado (por ejemplo, `qwen3.5:4b`) y enviar una consulta directa en el chat:

!!! info "**Promt enviado:**"
    Hazme el código de una calculadora simple en python. 


**Respuesta generada por la IA:**

![respuesta](img/respuesta.png)
![respues_2](img/respuesta_2.png)

---

## 5. Detalles importantes y buenas prácticas

Para garantizar la estabilidad del sistema portable y evitar pérdida de datos o corrupción en la base de datos del USB, ten en cuenta estas precauciones:

* **Extracción segura del USB:** Antes de desconectar el pendrive, cierra primero las dos ventanas de consola (`iniciar-webui.bat` e `iniciar-ollama.bat`) pulsando `Ctrl + C` o cerrando sus ventanas. Desconectar el USB mientras Open WebUI escribe en SQLite puede dañar el historial.
* **Tiempo de primera respuesta:** La primera consulta tras elegir un modelo tarda unos segundos adicionales mientras el motor copia los gigabytes del modelo desde el USB hacia la memoria RAM/VRAM. Las siguientes respuestas dentro de la misma sesión serán inmediatas.
* **Resolución de conflictos de puerto:** Si en algún equipo anfitrión el puerto `8080` está ocupado por otro servicio, basta con editar `iniciar-webui.bat` y cambiar `--port 8080` por `--port 3000` (accediendo después a `http://localhost:3000`).
* **Persistencia real:** Toda tu configuración, usuarios, historial de chats y modelos descargados viajan contigo dentro de las carpetas `ollama\models` y `webui\data`, dejando cero rastros en el ordenador utilizado.