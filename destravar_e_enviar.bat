@echo off
chcp 65001 >nul
cd /d "%~dp0"
set GIT_ASK_YESNO=false
git config gc.auto 0
git config maintenance.auto false
echo Destravando o envio do OndeCompro em Pocos de Caldas...
rem 1) tira o "rebase" velho que ficou travado (estava vazio/quebrado)
if exist ".git\rebase-merge" rmdir /s /q ".git\rebase-merge"
if exist ".git\rebase-apply" rmdir /s /q ".git\rebase-apply"
rem 2) guarda o LEIA-ME novo
copy /y "LEIA-ME.md" "%TEMP%\leiame_pocos.md" >nul
rem 3) deixa a pasta igual a versao do GitHub (que tem os precos mais novos da nuvem)
git fetch -q origin
if errorlevel 1 goto erro
git checkout -q -f -B main origin/main
if errorlevel 1 goto erro
rem 4) tira de novo os arquivos que nao usamos mais e volta o LEIA-ME novo
git rm -q --ignore-unmatch coletor/teste_nuvem.py nuvem/teste_nuvem.yml instalar.bat instalar.ps1 rodar.ps1 rodar_agora.bat publicar_site.bat testar_lojas.bat desligar_robo_pc.bat consertar_envio.bat ligar_nuvem.bat
copy /y "%TEMP%\leiame_pocos.md" "LEIA-ME.md" >nul
git add LEIA-ME.md
git commit -q -m "Faxina: tira arquivos que nao usamos mais (robo so na nuvem)"
git push -q origin main
if errorlevel 1 goto erro
echo.
echo Pronto! Pocos destravado e enviado.
pause
exit /b 0
:erro
echo.
echo Nao consegui. Mande um print desta janela.
pause
exit /b 1
