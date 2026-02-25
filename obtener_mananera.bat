@echo off
REM ========================================
REM  Obtiene URL del stream de la mañanera
REM ========================================

set YTDLP=C:\yt\yt-dlp.exe
set CANAL=https://www.youtube.com/@gobiernodemexico/streams
set OUTPUT=C:\yt\mananera_url.txt

echo Obteniendo URL del stream en vivo...
echo.

REM Actualizar yt-dlp (opcional, quita REM si quieres actualizarlo cada vez)
REM "%YTDLP%" -U

REM Obtener la URL del stream
for /f "delims=" %%A in ('"%YTDLP%" -g "%CANAL%"') do (
    echo %%A> "%OUTPUT%"
    echo URL obtenida y guardada en: %OUTPUT%
    echo.
    echo URL: %%A
    goto :fin
)

:fin
echo.
echo Listo! Ahora RadioBOSS puede usar esta URL.
REM pause