@echo off
chcp 65001 >nul
set correct=0
set total=3

echo === Модуль инспекции кода ===
echo.

echo Фрагмент 1 (конфиг плагина Sublime):
echo 10: def load_plugin(path):
echo 11:     f = open(path)
echo 12:     data = f.read()
echo 13:     return json.loads(data)
echo.
echo Какой дефект здесь скрыт?
echo 1. Утечка ресурса (файл не закрыт)
echo 2. Мёртвое присваивание
echo 3. Магическое число
choice /c 123 /n
if errorlevel==1 ( echo Верно! Файл нужно закрывать или использовать with. & set /a correct+=1 ) else ( echo Неверно. Правильный ответ: 1 & set /a correct-=1 )

echo.
echo Фрагмент 2 (настройки Atom):
echo 20: def set_theme(theme):
echo 21:     THEME = theme
echo 22:     return THEME
echo.
echo Какой дефект здесь скрыт?
echo 1. Отсутствие обработки ошибок
echo 2. Мёртвое присваивание (THEME не используется)
echo 3. Утечка ресурса
choice /c 123 /n
if errorlevel==2 ( echo Верно! Локальная переменная лишняя. & set /a correct+=1 ) else ( echo Неверно. Правильный ответ: 2 & set /a correct-=1 )

echo.
echo Фрагмент 3 (интеграция Notepad++):
echo 30: def save_config(cfg):
echo 31:     os.system("cp config.ini backup.ini")
echo 32:     open("config.ini","w").write(cfg)
echo 33:     return True
echo.
echo Какой дефект здесь скрыт?
echo 1. Магическое число
echo 2. Неинициализированная переменная
echo 3. Отсутствие обработки ошибок
choice /c 123 /n
if errorlevel==3 ( echo Верно! Нет try/except вокруг записи файла. & set /a correct+=1 ) else ( echo Неверно. Правильный ответ: 3 & set /a correct-=1 )

echo.
echo === Итоговый отчёт ===
echo Правильных: %correct% из %total%
set /a percentage=correct*100/total
if %percentage% lss 0 set percentage=0
echo Точность: %percentage%%%
if %percentage% geq 80 (
    echo Уровень: Senior Reviewer
    set reviewer_level=Senior
) else if %percentage% geq 50 (
    echo Уровень: Middle Reviewer
    set reviewer_level=Middle
) else (
    echo Уровень: Junior Reviewer
    set reviewer_level=Junior
)
pause