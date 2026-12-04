@echo off
REM Build ra file mod .jar (can JDK 21 va Gradle 8.x da cai)
if not exist gradlew.bat call gradle wrapper --gradle-version 8.14
call gradlew.bat build
echo Xong! File mod nam o build\libs\ (dung file KHONG co -sources).
pause
