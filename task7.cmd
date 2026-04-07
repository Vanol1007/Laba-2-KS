@ECHO OFF
SETLOCAL ENABLEDELAYEDEXPANSION

REM Запрашиваем ввод числа у пользователя
SET /P num="Vvedite chislo for rascheta factoriala: "

REM 1. Проверка: ввел ли пользователь что-то
IF "!num!"=="" (
    ECHO Error: Input is empty.
    GOTO End
)

REM 2. Проверка: является ли введенное значение числом
REM Попытка выполнить арифметическую операцию. Если ошибка - значит не число.
SET /A test=!num! 2>NUL
IF ERRORLEVEL 1 (
    ECHO Error: Not a valid integer.
    GOTO End
)

REM 3. Проверка на отрицательность
IF !num! LSS 0 (
    ECHO Error: Number must be positive or zero.
    GOTO End
)

REM 4. Проверка на переполнение
REM В CMD максимальное целое число ~2 млрд. 12! = 479 млн (влезает). 13! = 6.2 млрд (не влезает).
IF !num! GTR 12 (
    ECHO Error: Number too large. Max allowed is 12 to avoid overflow.
    GOTO End
)

REM 5. Вычисление факториала
SET /A fact=1

REM Если число больше 0, запускаем цикл умножения
IF !num! GTR 0 (
    FOR /L %%i IN (1, 1, !num!) DO (
        SET /A fact*=%%i
    )
)

REM Вывод результата
ECHO Factorial of !num! is !fact!

:End
ENDLOCAL
PAUSE