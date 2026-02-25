@echo off
echo ========================================
echo   RadioBOSS Mañanera Auto - Instalador
echo ========================================
echo.
echo Creando estructura de carpetas...
if not exist "C:\yt" mkdir C:\yt
echo.
echo Descargando yt-dlp.exe...
curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe -o C:\yt\yt-dlp.exe
echo.
echo Copiando scripts...
copy /Y obtener_mananera.bat C:\yt\
echo.
echo ========================================
echo   Instalación completada!
echo ========================================
echo.
echo Los archivos están en: C:\yt\
echo.
echo Siguiente paso:
echo 1. Ejecuta: C:\yt\obtener_mananera.bat para probar
echo 2. Configura los eventos en RadioBOSS (ver README.md)
echo.
pause