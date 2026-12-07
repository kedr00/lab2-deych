@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
:menu
cls
echo ========================================
echo   СИСТЕМА МОДЕЛИРОВАНИЯ ПРОЦЕССОВ РАЗРАБОТКИ ПО
echo ========================================
echo 1. Модуль выбора технологий
echo 2. Модуль инспекции кода
echo 3. Модуль сравнительного анализа
echo 4. Запустить все модули последовательно
echo 5. Выход
set /p choice="Ваш выбор: "

if "%choice%"=="1" ( call chapter1.bat & set winner1=!winner! & goto menu )
if "%choice%"=="2" ( call chapter2.bat & set reviewer=!reviewer_level! & goto menu )
if "%choice%"=="3" ( call chapter3.bat & set winner3=!winner3! & goto menu )
if "%choice%"=="4" goto all
if "%choice%"=="5" exit /b
goto menu

:all
call chapter1.bat
set winner1=!winner!
call chapter2.bat
set reviewer=!reviewer_level!
call chapter3.bat
set winner3=!winner3!

echo.
echo === ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ ===
echo Модуль 1. Рекомендация по редактору: !winner1!
echo Модуль 2. Уровень ревьюера: !reviewer!
echo Модуль 3. Победитель WSM: !winner3!

(
echo ОТЧЁТ ЛАБОРАТОРНОЙ РАБОТЫ №2
echo Дата: %date% %time%
echo ----------------------------------------
echo Модуль 1: рекомендуемый редактор - !winner1!
echo Модуль 2: уровень ревьюера - !reviewer!
echo Модуль 3: победитель сравнительного анализа - !winner3!
) > report.txt

echo.
echo Отчёт сохранён в report.txt
pause
goto menu