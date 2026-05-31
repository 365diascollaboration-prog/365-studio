@echo off
:: Elimina el audio de un video SIN recodificar (calidad 100% preservada)
:: Uso: arrastra el video sobre este archivo .bat
:: Output: video_mudo.mp4 en la misma carpeta

set INPUT=%~1
set OUTPUT=%~dp1%~n1_mudo%~x1

ffmpeg -y -i "%INPUT%" -an -vcodec copy "%OUTPUT%"

echo.
echo Listo: %OUTPUT%
pause
