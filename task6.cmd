@ECHO OFF
SETLOCAL ENABLEDELAYEDEXPANSION

REM Запрашиваем путь у пользователя
SET /P folder_path="Vvedite put k file: "

REM Проверка: ввел ли пользователь что-то
IF "!folder_path!"=="" (
    ECHO Error: Path is empty.
    GOTO End
)

REM Проверка: существует ли такая папка
IF NOT EXIST "!folder_path!" (
    ECHO Error: Directory not found.
    GOTO End
)

SET /A count=0

REM DIR /AD - только папки, /S - рекурсивно, /B - краткий вывод
REM 2^>NUL скрывает ошибки доступа (например, к системным папкам)
FOR /F "delims=" %%D IN ('DIR "!folder_path!" /AD /S /B 2^>NUL') DO (
    SET /A count+=1
)

REM Выводим только результат, как требуется в задании
ECHO !count!

:End
ENDLOCAL
PAUSE