# Despliegue Local y Portable de Modelos de Lenguaje (LLMs)

<p style="text-align: justify;">Esta guía documenta cómo implementar, configurar y ejecutar un entorno completo de **Inteligencia Artificial generativa 100 % local y portable** desde una unidad USB, eliminando la dependencia de servidores externos o instalaciones previas en el equipo anfitrión.</p style="text-align: justify;">

---

## 1. Problemática de la IA en la nube

<p style="text-align: justify;">Actualmente, la mayoría de los usuarios interactúan con modelos de inteligencia artificial a través de plataformas web comerciales en la nube. Aunque resulta cómodo en un primer momento, este enfoque plantea importantes limitaciones en entornos profesionales, educativos o de privacidad estricta:</p style="text-align: justify;">

* **Privacidad y exposición de datos:** Cada consulta, documento o fragmento de código se envía a servidores de terceros, perdiendo el control sobre información confidencial o sensible.
* **Límites de uso y cuotas:** Las versiones gratuitas o estándar imponen restricciones de mensajes por hora, tamaño de contexto o acceso a modelos avanzados.
* **Dependencia de red y latencia:** Requiere conexión permanente a Internet y está expuesto a caídas del servicio, saturación de servidores o cambios unilaterales en las condiciones de uso.

---

## 2. Ventajas del enfoque Local + Portable (USB)

<p style="text-align: justify;">Trasladar la ejecución de los modelos a una unidad externa permite superar estas barreras mediante dos pilares fundamentales:</p style="text-align: justify;">

1. **Soberanía del dato:** Todo el procesamiento se realiza de forma íntegra en la memoria **RAM y VRAM del equipo local**. Ningún dato sale de la máquina; eres el único propietario de tus conversaciones, documentos y resultados.
2. **Portabilidad total (*Plug & Play*):** Tanto los motores de ejecución como varios gigabytes de modelos ya descargados viajan contigo en el bolsillo, listos para conectarse y funcionar en cualquier ordenador Windows sin dejar rastro en el sistema anfitrión.

---

## 3. Arquitectura del sistema

<p style="text-align: justify;">El ecosistema portable se compone de dos piezas principales que trabajan de forma coordinada sin necesidad de contenedores ni máquinas virtuales:</p style="text-align: justify;">

* **Ollama (Motor de inferencia):** Es el núcleo encargado de cargar los pesos del modelo de lenguaje en memoria, gestionar el uso de CPU/GPU y levantar una **API local en el puerto que determinemos**.
* **Open WebUI (Interfaz de usuario):** Proporciona una interfaz web moderna, intuitiva y similar a las plataformas comerciales, ejecutada de forma portable mediante Python y conectada directamente a la API local de Ollama a través del **puerto determinado**.

