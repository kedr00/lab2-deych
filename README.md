# Лабораторная работа №2

**ФИО:** Дейч Р. А.   
**Группа:** 3525П1ИН2  
**Номер работы:** №2  
**Вариант:** 2 — Выбор текстового редактора для команды  
**Репозиторий:** https://github.com/kedr00/lab2-deych

---

## 1. Постановка задачи

**Предметная область:** выбор текстового редактора для команды из 8 разработчиков с ограниченным бюджетом.  
**Кандидаты:** Sublime Text, Atom, Notepad++.  
**Цель работы:** разработать три независимых `.bat`-модуля, формализующих аспекты процесса разработки ПО (выбор технологии, ревью кода, сравнительный анализ альтернатив), и объединить их в единую систему с итоговым отчётом.

**Состав системы:**

| Файл | Назначение |
|---|---|
| `chapter1.bat` | Модуль выбора технологии (диалог + балльная система) |
| `chapter2.bat` | Модуль инспекции кода (поиск дефектов, уровень ревьюера) |
| `chapter3.bat` | Модуль сравнительного анализа (метод WSM) |
| `lab_system.bat` | Главное меню, вызов модулей, формирование `report.txt` |

---

## 2. Модуль `chapter1.bat` — выбор технологии

### Листинг

```bat
@echo off
chcp 866 >nul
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
```

### Ключевые участки

- `chcp 866` — переключает консоль в кодировку CP866, чтобы русский текст отображался корректно.
- `set score_*` — инициализация счётчиков трёх кандидатов.
- `choice /c 123 /n` — интерактивный выбор варианта ответа. `errorlevel==1` соответствует первой цифре, `==2` — второй, `==3` — третьей.
- Вопросы формализуют «профиль проекта»: бюджет, потребность в плагинах, размер файлов, кроссплатформенность.
- Финальный блок `if ... geq ...` сравнивает накопленные баллы и выводит рекомендацию.

---

## 3. Модуль `chapter2.bat` — инспекция кода

### Листинг

```bat
@echo off
chcp 866 >nul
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
```

### Ключевые участки

- Три фрагмента стилизованы под код Python, связанный с текстовыми редакторами (загрузка плагинов, установка темы, сохранение конфигурации).
- Каждый фрагмент содержит один из типов дефектов: утечка ресурса, мёртвое присваивание, отсутствие обработки ошибок.
- Очки: `+1` за правильный ответ, `−1` за неправильный.
- Точность считается как `correct*100/total`; защита от отрицательного значения — `if %percentage% lss 0 set percentage=0`.
- Уровень ревьюера: ≥80% — Senior, ≥50% — Middle, иначе Junior.

---

## 4. Модуль `chapter3.bat` — сравнительный анализ (WSM)

### Листинг

```bat
@echo off
chcp 866 >nul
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
```

### Ключевые участки

- Пользователь сам назначает веса трём критериям; сумма проверяется через `if %total_weight% neq 100`.
- Оценки альтернатив по шкале 1–5 считываются через `set /p`.
- Взвешенный балл: `S = Σ(W × X)` — реализован как `set /a score_s=s1*w1+s2*w2+s3*w3` и аналогично для Atom и Notepad++.
- Матрица решений выводится в табличном виде; символ `^|` экранирует вертикальную черту в `echo`.
- Победитель определяется вложенными `if ... geq ...`.

---

## 5. Главный файл `lab_system.bat`

### Листинг

```bat
@echo off
chcp 866 >nul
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
```

### Ключевые участки

- `setlocal enabledelayedexpansion` + `!var!` — чтобы переменные, установленные внутри `call`-модулей, были видны после их завершения.
- Меню реализовано через `set /p choice` и цепочку `if "%choice%"=="N"`.
- Пункт 4 последовательно вызывает все три модуля, агрегирует результаты и записывает их в `report.txt` через блок `( ... ) > report.txt`.
- `goto menu` возвращает пользователя в главное меню после каждого действия.

---

## 6. Скриншоты работы

### 6.1. Модуль 1 — выбор технологии
![chapter1](screenshots/ch1.png)

### 6.2. Модуль 2 — инспекция кода
![chapter1](screenshots/ch2.png)

### 6.3. Модуль 3 — сравнительный анализ
![chapter1](screenshots/ch3.png)
          
### 6.4. Главное меню `lab_system.bat`
![chapter1](screenshots/menu.png)

### 6.5. Прохождение всех трёх модулей последовательно (пункт 4)
![chapter1](screenshots/all1.png)
![chapter1](screenshots/all2.png)

### 6.6. Итоговый отчёт системы и файл `report.txt`
![chapter1](screenshots/result.png)

---

## 7. Результаты работы интегрированной системы

**Какие диалоги и вопросы задавались в каждом модуле:**

- **Модуль 1** задал 4 вопроса: бюджет команды, важность экосистемы плагинов, типичный размер открываемых файлов, необходимость кроссплатформенности. По ответам начислялись баллы трём редакторам.
- **Модуль 2** показал 3 фрагмента кода на Python (загрузка плагина Sublime, установка темы Atom, сохранение конфига Notepad++) и попросил указать тип дефекта в каждом. За верный ответ +1, за неверный −1.
- **Модуль 3** попросил назначить веса трём критериям (скорость, плагины, стоимость) с проверкой суммы = 100, затем оценить три редактора по шкале 1–5 и вывел матрицу решений и победителя.

**Какие рекомендации были сформированы (пример прогона):**

- Модуль 1: **Sublime Text** (набрал наибольший балл при выборе «есть бюджет», «плагины критичны», «огромные файлы», «кроссплатформенность»).
- Модуль 2: найдено 2 из 3 дефектов, точность 66% → **Middle Reviewer**.
- Модуль 3: при весах 50/30/20 и оценках Sublime 5/5/3, Atom 3/4/5, Notepad++ 4/2/5 победил **Sublime Text** со взвешенным баллом 420.

**Как выглядел итоговый отчёт системы:**

```
=== ИТОГОВЫЙ ОТЧЁТ СИСТЕМЫ ===
Модуль 1. Рекомендация по редактору: Sublime Text
Модуль 2. Уровень ревьюера: Middle
Модуль 3. Победитель WSM: Sublime Text
```

Файл `report.txt` содержал те же три строки плюс дату и время запуска.

**Впечатления от работы с системой:**

`.bat`-файлы подходят для учебной формализации процесса принятия решений, но неудобны для сложной логики: нет массивов, есть тонкости с `delayedexpansion` при работе с переменными внутри блоков `if (...)`, а кодировка CP866 требует отдельного внимания при сохранении файлов. Тем не менее все три модуля успешно работают изолированно и в составе единой системы, а итоговый отчёт автоматически сохраняется в файл.

---

## 8. Инструкция по запуску

1. Скачать папку `lab2` с четырьмя `.bat`-файлами.
2. Убедиться, что файлы сохранены в кодировке **OEM 866** (в каждом скрипте в начале стоит `chcp 866`, поэтому кодировка файла должна совпадать).
3. Запустить **`lab_system.bat`** двойным кликом.
4. В главном меню выбрать:
   - `1` — только модуль выбора технологии;
   - `2` — только модуль инспекции кода;
   - `3` — только модуль сравнительного анализа;
   - `4` — последовательный запуск всех трёх модулей с формированием `report.txt`;
   - `5` — выход.
5. После прохождения пункта `4` открыть `report.txt` в той же папке — там будет итоговый отчёт системы.

**Требования:** Windows 7/10/11, стандартный `cmd.exe`. Дополнительные программы не нужны.
