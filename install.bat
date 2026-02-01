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
echo Добавление Python в PATH...
set "PYTHON_PATH=%USERPROFILE%\AppData\Local\Programs\Python\Python311"
set "PYTHON_SCRIPTS=%USERPROFILE%\AppData\Local\Programs\Python\Python311\Scripts"

echo Добавляем Python в PATH для текущей сессии...
set "PATH=%PYTHON_PATH%;%PYTHON_SCRIPTS%;%PATH%"

echo.
echo Установка Python пакетов...
"%PYTHON_PATH%\python.exe" -m pip install --upgrade pip
"%PYTHON_PATH%\python.exe" -m pip install pytest flask

echo.
echo Создание bat файлов для удобного запуска...

echo @echo off > python_run.bat
echo "%USERPROFILE%\AppData\Local\Programs\Python\Python311\python.exe" %%* >> python_run.bat

echo @echo off > pytest_run.bat
echo "%USERPROFILE%\AppData\Local\Programs\Python\Python311\python.exe" -m pytest %%* >> pytest_run.bat

echo.
echo Готово! Все программы установлены.
echo.
echo Для запуска Python используйте: python_run.bat
echo Для запуска тестов используйте: pytest_run.bat
echo.
echo Примечание: Maven нужно установить отдельно с https://maven.apache.org
echo Или перезагрузите компьютер для автоматического добавления в PATH
pause