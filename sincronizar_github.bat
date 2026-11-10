@echo off
chcp 65001 >nul
echo ======================================================
echo    SINCRONIZANDO BARCO PEROLA NEGRA COM O GITHUB
echo ======================================================
echo.

set PATH=C:\Users\Jonas\AppData\Local\Programs\Git\cmd;%PATH%

echo 1. Verificando alteracoes locais...
git add .

echo 2. Criando commit com alteracoes recentes...
git commit -m "Atualizacao do site Barco Perola Negra" 2>nul || echo Nenhuma nova alteracao para commitar.

echo.
echo 3. Enviando para o GitHub (https://github.com/jonaspereiramk1-byte/barcoperolanegra)...
git push -u origin main

echo.
if %ERRORLEVEL% EQU 0 (
    echo ======================================================
    echo    SUCESSO! O site foi sincronizado com o GitHub!
    echo ======================================================
) else (
    echo ======================================================
    echo    ATENCAO: Se for o primeiro envio, faca o login na
    echo    janela do navegador que o GitHub acabou de abrir.
    echo ======================================================
)
echo.
pause
