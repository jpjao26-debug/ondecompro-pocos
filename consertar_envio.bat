@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ===============================================================
echo  Conserta o envio do OndeCompro em Pocos de Caldas?
echo  (o robo antigo do PC deixou o Git travado no meio de uma juncao)
echo ===============================================================
echo.
echo 1/5 Desligando o robo antigo deste PC (a nuvem ja faz as coletas)...
schtasks /Change /TN "OndeCompro Pocos" /DISABLE >nul 2>&1
echo.
echo 2/5 Guardando os arquivos novos do app...
set "SALVA=%TEMP%\ondecompro_pocos_salva"
if exist "%SALVA%" rmdir /s /q "%SALVA%"
mkdir "%SALVA%\coletor" "%SALVA%\site"
copy /y "coletor\rodar.py" "%SALVA%\coletor\" >nul
copy /y "coletor\publicar.py" "%SALVA%\coletor\" >nul
copy /y "site\app.js" "%SALVA%\site\" >nul
copy /y "site\index.html" "%SALVA%\site\" >nul
copy /y "site\sw.js" "%SALVA%\site\" >nul
copy /y "enviar_mudancas.bat" "%SALVA%\" >nul
echo.
echo 3/5 Destravando o Git e pegando a versao da nuvem...
git rebase --abort >nul 2>&1
git merge --abort >nul 2>&1
git fetch -q origin
if errorlevel 1 (
  echo Nao consegui falar com o GitHub. Confira a internet e rode de novo.
  pause
  exit /b 1
)
git checkout -q -f main
git reset -q --hard origin/main
echo.
echo 4/5 Colocando os arquivos novos de volta...
copy /y "%SALVA%\coletor\rodar.py" "coletor\" >nul
copy /y "%SALVA%\coletor\publicar.py" "coletor\" >nul
copy /y "%SALVA%\site\app.js" "site\" >nul
copy /y "%SALVA%\site\index.html" "site\" >nul
copy /y "%SALVA%\site\sw.js" "site\" >nul
copy /y "%SALVA%\enviar_mudancas.bat" "." >nul
echo.
echo 5/5 Enviando para o GitHub...
git add coletor\rodar.py coletor\publicar.py site\app.js site\index.html site\sw.js enviar_mudancas.bat
git commit -q -m "Relatorio da coleta e empate do mais barato"
git push -q origin main
if errorlevel 1 (
  echo Nao consegui enviar. Mande um print desta janela.
  pause
  exit /b 1
)
echo.
echo Pronto! Poços enviado e destravado. O robo antigo do PC ficou desligado.
pause
