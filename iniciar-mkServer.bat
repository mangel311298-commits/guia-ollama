@echo off
title Servidor MkDocs Portable
cd /d "%~dp0"

echo Iniciando guia de documentacion portable...
"%~dp0python\python.exe" -m mkdocs serve
pause