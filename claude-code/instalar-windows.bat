@echo off
setlocal
rem Instala a skill /prompt no Claude Code. Sem admin e sem internet.
set "ORIGEM=%~dp0prompt\SKILL.md"
set "DESTINO=%USERPROFILE%\.claude\skills\prompt"
set "BACKUPS=%USERPROFILE%\.claude\skills-backup"

if not exist "%ORIGEM%" goto :sem_origem
if not exist "%DESTINO%" goto :copiar

rem O backup fica fora de skills\ para nao virar uma segunda skill.
if not exist "%BACKUPS%" mkdir "%BACKUPS%"
set "CARIMBO="
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd-HHmmss" 2^>nul') do set "CARIMBO=%%i"
if not defined CARIMBO set "CARIMBO=%RANDOM%"
set "BACKUP=%BACKUPS%\prompt-%CARIMBO%-%RANDOM%"
move "%DESTINO%" "%BACKUP%" >nul
if errorlevel 1 goto :sem_backup
echo Ja existia uma skill "prompt". Backup salvo em: "%BACKUP%"

:copiar
if not exist "%DESTINO%" mkdir "%DESTINO%"
copy /y "%ORIGEM%" "%DESTINO%\SKILL.md" >nul
if errorlevel 1 goto :sem_copia
echo Skill /prompt instalada em: "%DESTINO%"
echo Abra uma sessao nova do Claude Code e digite /prompt.
echo.
pause
exit /b 0

:sem_origem
echo ERRO: nao achei prompt\SKILL.md ao lado do instalador.
echo Extraia o zip inteiro (botao direito, "Extrair Tudo") e tente de novo.
goto :erro
:sem_backup
echo ERRO: nao consegui fazer o backup. Nada foi alterado.
echo Feche o Claude Code e tente de novo.
goto :erro
:sem_copia
echo ERRO: nao consegui copiar a skill.
:erro
echo.
pause
exit /b 1
