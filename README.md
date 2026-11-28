# FracciPlay

Prototipo de tesis para el aprendizaje de operaciones con fracciones en 5.° grado "A" de la I.E. N.° 50152 "El Carmen" de Calca.

## ¿Cómo funcionará en el aula?

El aplicativo se proyectará en gran formato desde la laptop del docente y los estudiantes de 5.° "A" interactuarán de pie usando un **Air Mouse** USB. En la barra superior del prototipo se puede activar el **Modo Air Mouse** para mostrar la mira con suavizado de puntero. El flujo tiene tres partes:

- **Momento 1 (Conceptualización):** Al elegir un tema, el estudiante ve primero una videolección corta de **Khan Academy**. También hay un interruptor de **Modo Caché Local** con explicaciones visuales de respaldo si falla el internet.
- **Momento 2 (Práctica gamificada):** Tres minijuegos enfocados en operaciones con fracciones: **Cielo de Globos** para suma y resta, **Defensa Espacial** para multiplicación y división, y **Mercado y Pizzería de Calca** para representación visual. Se ofrece un **reintento guiado** si el estudiante se equivoca.
- **Panel Docente:** Permite cambiar de turno en un clic mediante una lista o ruleta, registra métricas de clics, tiempos y reintentos, y permite exportar el reporte de la sesión en CSV.

## Cómo iniciar el prototipo

En Windows, instala [Python 3](https://www.python.org/downloads/) con el lanzador `py`, abre `Iniciar-FracciPlay.bat` y mantén la ventana abierta mientras uses la aplicación. Se abrirá en `http://127.0.0.1:8000/`. Si el puerto está ocupado, libera el puerto y vuelve a iniciar.

También puedes ejecutar desde la carpeta del proyecto:

```shell
python -m http.server 8000 --bind 127.0.0.1
```

Después abre `http://127.0.0.1:8000/` en el navegador. No abras `index.html` directamente: YouTube necesita identificar el sitio que integra el reproductor y puede mostrar el error 153 si se usa una dirección `file://`.

Los videos necesitan conexión a internet y su reproducción depende de la disponibilidad y los permisos de YouTube. El modo local muestra explicaciones SVG, **no descarga ni guarda los videos**. El prototipo también carga Tailwind CSS y fuentes desde internet, por lo que su presentación no está garantizada si se inicia completamente sin conexión.

Los nombres, progresos y métricas iniciales son datos de demostración. Los datos se guardan en el almacenamiento local del navegador, asociado a la dirección utilizada.
