# Conclusiones y Valoración del Proyecto

La idea principal tras completar este despliegue es clara: **es totalmente posible utilizar inteligencia artificial de forma local, gratuita, portable y sin conexión a Internet**. 

---

## 1. Valoración y escenarios de aplicación

El traslado de modelos de lenguaje a una unidad de almacenamiento externa abre la puerta a entornos donde la nube tradicional no es viable:

* **Centros educativos y de investigación científica:** Entornos en los que se manejan datos sensibles o propiedad intelectual y donde resulta primordial contar con una herramienta de apoyo sin riesgos de filtración ni dificultades de instalación en equipos compartidos.
* **Soporte técnico y trabajos en movilidad:** Resulta de gran utilidad para profesionales desplazados —como un técnico informático que acude a distintas empresas a realizar tareas de mantenimiento— que pueden conectar su pendrive en cualquier equipo a reparar y disponer de un asistente técnico inmediato sin depender de la red del cliente.

---

## 2. Limitaciones observadas

Durante las pruebas de funcionamiento se han identificado tres restricciones físicas inherentes al hardware doméstico:

* **Velocidad de lectura del soporte USB:** Existe un cuello de botella evidente al cargar los gigabytes del modelo en memoria si se emplea un pendrive antiguo (USB 2.0 o 3.0 básico) frente a una unidad SSD externa de alta velocidad, multiplicando los tiempos de arranque inicial.
* **Consumo de memoria RAM y VRAM:** En equipos sin tarjeta gráfica dedicada, el modelo recae por completo sobre la memoria del sistema. Contar con **8 GB de RAM o menos** —o con tarjetas gráficas de **4 GB de VRAM o inferiores**— limita el tamaño de los modelos ejecutables y reduce la fluidez de respuesta.
* **Capacidad frente a modelos comerciales en la nube:** Al ejecutarse sobre hardware doméstico y con modelos compactos, la potencia de razonamiento y velocidad no alcanza el nivel de las infraestructuras de centros de datos que operan las grandes plataformas comerciales.

---

## 3. Mejoras futuras

Partiendo de la base funcional construida mediante el entorno **embebido de Python 3.12** en el USB, el sistema puede ampliarse en las siguientes líneas:

* **Empaquetado en un lanzador único (*One-Click*):** Unificar el arranque de Ollama, el entorno embebido de Python y la apertura del navegador en un único ejecutable o interfaz ligera que gestione automáticamente puertos libres y cierre de procesos al extraer el USB.
* **Bases de conocimiento locales (RAG):** Crear colecciones documentales con apuntes, normativas o manuales técnicos dentro de Open WebUI para realizar consultas especializadas sobre archivos propios sin conexión.
* **Acceso compartido en red local (LAN):** Exponer la interfaz web dentro de la red local del aula o departamento para que varios equipos puedan conectarse simultáneamente al mismo servidor portátil.
* **Integración con entornos de desarrollo (IDEs):** Conectar la API local de Ollama con Visual Studio Code (mediante extensiones como *Continue*) para disponer de autocompletado y asistencia de programación 100 % offline.

---
<p style="text-align: justify;">Este proyecto demuestra que la inteligencia artificial está al alcance de cualquier usuario sin necesidad de depender de grandes corporaciones ni suscripciones. Mediante software libre y una simple memoria USB es posible disponer de un servicio avanzado de forma gratuita, blindando la privacidad en un entorno verdaderamente personal y comprendiendo de manera práctica cómo operan estos sistemas por dentro.</p style="text-align: justify;">



