@echo off
chcp 65001 >nul
set score_sublime=0
set score_atom=0
set score_notepad=0

echo === Модуль выбора текстового редактора ===
echo.

echo Вопрос 1: Какой у команды бюджет?
echo 1. Нет бюджета (только бесплатные)
echo 2. Небольшой (до 100$ в месяц)
echo 3. Есть бюджет (готовы платить за лицензии)
choice /c 123 /n
if errorlevel==3 set /a score_sublime+=10
if errorlevel==2 set /a score_sublime+=5
if errorlevel==1 set /a score_notepad+=10
if errorlevel==1 set /a score_atom+=5

echo.
echo Вопрос 2: Насколько важна экосистема плагинов?
echo 1. Критично (много кастомизации)
echo 2. Средне
echo 3. Не важно
choice /c 123 /n
if errorlevel==1 set /a score_sublime+=10
if errorlevel==2 set /a score_atom+=10
if errorlevel==3 set /a score_notepad+=10

echo.
echo Вопрос 3: Какие файлы чаще открываете?
echo 1. Огромные файлы (100+ МБ)
echo 2. Обычные файлы кода
echo 3. Много мелких файлов
choice /c 123 /n
if errorlevel==1 set /a score_sublime+=10
if errorlevel==2 set /a score_sublime+=5
if errorlevel==3 set /a score_atom+=5
if errorlevel==2 set /a score_notepad+=5

echo.
echo Вопрос 4: Нужна ли кроссплатформенность (Win+Linux+Mac)?
echo 1. Да, обязательно
echo 2. Нет, только Windows
choice /c 12 /n
if errorlevel==1 set /a score_sublime+=10
if errorlevel==1 set /a score_atom+=5
if errorlevel==2 set /a score_notepad+=10

echo.
echo Баллы: Sublime=%score_sublime%  Atom=%score_atom%  Notepad++=%score_notepad%
echo.
if %score_sublime% geq %score_atom% if %score_sublime% geq %score_notepad% (
    echo РЕКОМЕНДАЦИЯ: Sublime Text
    set winner=1
) else if %score_atom% geq %score_notepad% (
    echo РЕКОМЕНДАЦИЯ: Atom
    set winner=2
) else (
    echo РЕКОМЕНДАЦИЯ: Notepad++
    set winner=3
)
pause