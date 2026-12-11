@echo off
setlocal
cd /d "%~dp0"
title Black Hole - Fabric 1.21.1 Derleyici

echo ================================================
echo   BLACK HOLE MODU - FABRIC 1.21.1
echo   JAR dosyasi olusturuluyor...
echo ================================================
echo.

where java >nul 2>nul
if errorlevel 1 (
    echo HATA: Java bulunamadi. Java 21 JDK kurulu olmali.
    echo Java 21: https://adoptium.net/temurin/releases/?version=21
    echo.
    pause
    exit /b 1
)

echo Java surumu:
java -version
echo.

if not exist "gradlew.bat" (
    echo HATA: gradlew.bat bulunamadi. Proje dosyalari eksik olabilir.
    pause
    exit /b 1
)

echo Bu proje Java 21 ile derlenir. Gradle 8.14.3 ve Fabric Loom 1.11.1 kullanilacak.
echo Ilk derlemede internet baglantisi gerekir; Gradle ve Minecraft kutuphaneleri indirilecektir.
echo.
call gradlew.bat --version
if errorlevel 1 goto build_failed
echo.
call gradlew.bat clean build --no-daemon
if errorlevel 1 goto build_failed

if not exist "build\libs\blackhole-1.21.1-java.jar" (
    echo HATA: Derleme tamamlandi ancak beklenen JAR bulunamadi.
    echo build\libs klasorunu kontrol edin.
    pause
    exit /b 1
)

echo.
echo ================================================
echo BASARILI! JAR dosyasi olusturuldu:
echo %CD%\build\libs\blackhole-1.21.1-java.jar
echo ================================================
explorer "%CD%\build\libs"
pause
exit /b 0

:build_failed
echo.
echo DERLEME BASARISIZ. Yukaridaki hata satirlarini kopyalayip ChatGPT'ye gonder.
pause
exit /b 1
