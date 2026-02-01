@echo off
echo Установка всех программ для лабораторных работ...

echo.
echo Установка Python...
winget install Python.Python.3.11

echo.
echo Установка Git...
winget install Git.Git

echo.
echo Установка Java JDK...
winget install Oracle.JDK.17

echo.
echo Установка Docker Desktop...
winget install Docker.DockerDesktop

echo.
echo Готово! Все программы установлены.
echo.
echo ВАЖНО: Перезагрузите компьютер, затем запустите:
echo python -m pip install pytest flask
echo.
echo Примечание: Maven нужно установить отдельно с https://maven.apache.org
pause