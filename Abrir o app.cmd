@echo off
rem Liga o servidor do app e abre no navegador. Basta dar dois cliques.
chcp 65001 >nul
title PONTO DE COLETA - QR
cd /d "%~dp0"
set "APP=http://localhost:5173/"

rem Se o app ja estiver ligado, so abre a pagina.
curl --silent --connect-timeout 1 --max-time 5 %APP% | findstr /c:"PONTO DE COLETA" >nul
if not errorlevel 1 (
  start "" %APP%
  exit /b
)

if not exist "package.json" (
  echo.
  echo   Este arquivo precisa ficar na pasta do app, junto do index.html.
  echo   Para abrir pela área de trabalho, crie um atalho em vez de mover o arquivo.
  echo.
  pause
  exit /b 1
)

where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo   Falta o Node.js neste computador. Instale em https://nodejs.org e tente de novo.
  echo.
  pause
  exit /b 1
)

if not exist "node_modules\vite" call npm install

echo.
echo   O app vai abrir no navegador em instantes.
echo.
echo   Deixe esta janela aberta enquanto usa o app. Para desligar, feche a janela.
echo   No celular, na mesma rede Wi-Fi, abra o endereço "Network" que aparece abaixo.

rem A porta e fixa porque a fila fica salva por endereco: em outra porta ela apareceria vazia.
call npm run --silent dev -- --open --strictPort --clearScreen false

echo.
echo   O app parou. Se acima aparecer "Port 5173 is already in use", outro programa
echo   está usando o lugar dele: feche esse programa e tente de novo.
echo.
pause
