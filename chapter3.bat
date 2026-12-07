@echo off
chcp 65001 >nul
echo === Модуль сравнительного анализа редакторов (WSM) ===
echo.
echo Критерии: 1) Скорость работы  2) Плагины  3) Стоимость лицензии
echo Назначьте веса (сумма = 100):
set /p w1="Вес 1 (Скорость): "
set /p w2="Вес 2 (Плагины): "
set /p w3="Вес 3 (Стоимость): "
set /a total_weight=w1+w2+w3
if %total_weight% neq 100 (
    echo Ошибка: сумма весов = %total_weight%, а должна быть 100!
    pause
    exit /b
)

echo.
echo Оцените по шкале 1-5:
echo --- Sublime Text ---
set /p s1="Sublime / Скорость: "
set /p s2="Sublime / Плагины: "
set /p s3="Sublime / Стоимость: "
echo --- Atom ---
set /p a1="Atom / Скорость: "
set /p a2="Atom / Плагины: "
set /p a3="Atom / Стоимость: "
echo --- Notepad++ ---
set /p n1="Notepad++ / Скорость: "
set /p n2="Notepad++ / Плагины: "
set /p n3="Notepad++ / Стоимость: "

set /a score_s=s1*w1+s2*w2+s3*w3
set /a score_a=a1*w1+a2*w2+a3*w3
set /a score_n=n1*w1+n2*w2+n3*w3

echo.
echo === Матрица решений ===
echo Критерий        ^| Вес ^| Sublime ^| Atom ^| Notepad++
echo Скорость        ^| %w1%  ^| %s1%     ^| %a1%  ^| %n1%
echo Плагины         ^| %w2%  ^| %s2%     ^| %a2%  ^| %n2%
echo Стоимость       ^| %w3%  ^| %s3%     ^| %a3%  ^| %n3%
echo ИТОГО           ^|     ^| %score_s% ^| %score_a% ^| %score_n%

if %score_s% geq %score_a% if %score_s% geq %score_n% ( echo Победитель: Sublime Text & set winner3=Sublime Text ) else if %score_a% geq %score_n% ( echo Победитель: Atom & set winner3=Atom ) else ( echo Победитель: Notepad++ & set winner3=Notepad++ )
pause