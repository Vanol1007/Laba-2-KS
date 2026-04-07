@ECHO OFF
REM Проверяем, переданы ли параметры. Если нет - выходим.
IF "%1"=="" GOTO Error
IF "%2"=="" GOTO Error

REM Цикл FOR. 
REM %%f - переменная цикла.
REM IN ("%~1\*.%2") - ищем файлы по шаблону Путь\*.Расширение
REM DO ECHO %%~nxf - выводим только имя и расширение файла (nxf)
FOR %%f IN ("%~1\*.%2") DO (
    ECHO %%~nxf
)

GOTO End

:Error
ECHO Error: Usage task4.bat [Path] [Extension]

:End