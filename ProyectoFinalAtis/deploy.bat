@echo off
echo ============================================
echo 🚀 Desplegando aplicacion CitasMedicas en Payara
echo ============================================

REM === RUTA DONDE ESTA PAYARA ===
set PAYARA_HOME=C:\payara-6.2025.10\payara6

REM === RUTA AL ARCHIVO WAR (ajusta si lo tienes en otro lugar) ===
set WAR_PATH=C:\Users\Josué\Desktop\ProyectoFinalAtis\ProyectoFinalAtis\CitasMedicas\target\CitasMedicas.war

echo Iniciando Payara...
"%PAYARA_HOME%\bin\asadmin.bat" start-domain

echo Desplegando aplicacion...
"%PAYARA_HOME%\bin\asadmin.bat" deploy --force=true "%WAR_PATH%"

echo ============================================
echo ✅ Despliegue completado con exito
echo ============================================

pause
