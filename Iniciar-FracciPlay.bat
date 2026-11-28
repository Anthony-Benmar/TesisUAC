@echo off
cd /d "%~dp0"
py -3 --version >nul 2>&1
if errorlevel 1 (
  echo Se necesita Python 3 con el lanzador py para iniciar FracciPlay.
  echo Instala Python desde https://www.python.org/downloads/ y vuelve a intentarlo.
  pause
  exit /b 1
)
echo Iniciando FracciPlay. Manten esta ventana abierta mientras uses el aplicativo.
echo Si el puerto 8000 esta ocupado, cierra el programa que lo utiliza y vuelve a intentarlo.
py -3 -c "import http.server, webbrowser; server = http.server.ThreadingHTTPServer(('127.0.0.1', 8000), http.server.SimpleHTTPRequestHandler); webbrowser.open('http://127.0.0.1:8000/'); server.serve_forever()"
if errorlevel 1 pause
