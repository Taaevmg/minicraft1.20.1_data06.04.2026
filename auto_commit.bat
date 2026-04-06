@echo off
setlocal enabledelayedexpansion

echo ====================================================
echo   Автокоммит каждые 30 минут
echo   Для остановки нажмите Ctrl+C
echo ====================================================
echo.

:loop
    :: Получаем текущее время, заменяем двоеточие и точку на дефис, удаляем пробелы
    set "commit_time=%time::=-%"
    set "commit_time=%commit_time:.=-%"
    set "commit_time=%commit_time: =%"

    set "message=Auto commit from %commit_time%"

    echo [%date% %time%] Выполнение коммита...
    git add .
    git commit -m "%message%" 2>nul

    if %errorlevel% neq 0 (
        echo [%date% %time%] Нет изменений для коммита
    ) else (
        echo [%date% %time%] Коммит успешно создан
    )

    echo.
    echo Ожидание 30 минут...
    timeout /t 1800 /nobreak >nul
    echo.
goto loop