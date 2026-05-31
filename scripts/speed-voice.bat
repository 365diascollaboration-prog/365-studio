@echo off
:: Acelera una locución al 115% preservando el tono de voz
:: Uso: arrastra el archivo de audio sobre este .bat
:: Output: voz_acelerada.wav en la misma carpeta
:: Para cambiar la velocidad: editar el valor de SPEED (ej: 1.20 = 20% mas rapido)

set INPUT=%~1
set OUTPUT=%~dp1%~n1_acelerada.wav"
set SPEED=1.15

ffmpeg -y -i "%INPUT%" -filter:a "atempo=%SPEED%" -vn "%OUTPUT%

echo.
echo Listo: %OUTPUT%
echo Velocidad aplicada: %SPEED%x
pause
