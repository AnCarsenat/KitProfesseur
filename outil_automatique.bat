@echo off
cls

:menu
echo ===============================================
echo        OUTILS UTILES POUR PROFESSEURS
echo        Gagnez du temps au quotidien !
echo ===============================================
echo.
echo Que souhaitez-vous faire ?
echo.
echo 1 - Ouvrir le manuel des extensions web
echo 2 - Installer uBlock Origin (bloqueur pubs)
echo 3 - Installer VLC (lecteur video)
echo 4 - Installer 7-Zip (archives)
echo 5 - Installer PDF24 (gestion PDF)
echo 6 - Installer Media Downloader (YouTube/videos)
echo 7 - Installer TOUT (recommande)
echo 8 - Quitter
echo.
set /p choice="Votre choix (1-8) : "

if "%choice%"=="1" goto manual
if "%choice%"=="2" goto ublock
if "%choice%"=="3" goto vlc
if "%choice%"=="4" goto sevenzip
if "%choice%"=="5" goto pdf24
if "%choice%"=="6" goto mediadownloader
if "%choice%"=="7" goto install_all
if "%choice%"=="8" goto quit
goto menu

:manual
cls
echo ===============================================
echo         OUVERTURE DU MANUEL WEB
echo ===============================================
echo.
echo Ouverture du guide complet des extensions...
start "" "extensions_guide.html"
echo.
echo Manuel ouvert dans votre navigateur !
echo.
pause
goto menu

:ublock
cls
echo ===============================================
echo       INSTALLATION UBLOCK ORIGIN
echo ===============================================
echo.
echo uBlock Origin - Le meilleur bloqueur de pubs
echo.
echo Avantages :
echo - Bloque toutes les publicites
echo - Navigation plus rapide
echo - Economise la bande passante
echo - Protege contre les trackers
echo.
echo Ouverture de la page d'installation...
start "" "https://ublockorigin.com/"
echo.
echo INSTRUCTIONS :
echo 1. Cliquez sur le logo de votre navigateur
echo 2. Cliquez sur "Ajouter l'extension"
echo 3. Confirmer l'installation
echo.
echo Si un site ne fonctionne plus (rare) :
echo - Cliquez sur l'icone uBlock (bouclier rouge)
echo - Cliquez sur le gros bouton bleu
echo - Rechargez la page
echo.
pause
goto menu

:vlc
cls
echo ===============================================
echo          INSTALLATION VLC
echo ===============================================
echo.
echo VLC Media Player - Lit TOUS les formats
echo.
echo Avantages :
echo - Lit tous les formats video/audio
echo - Meme les fichiers "corrompus"
echo - Convertit les formats
echo - Gratuit et fiable
echo.
echo Installation en cours...
winget install -e --id VideoLAN.VLC --silent --accept-source-agreements --accept-package-agreements >nul 2>&1
if %errorLevel% EQU 0 (
    echo.
    echo VLC installe avec succes !
    echo.
    echo UTILISATION :
    echo - Glissez-deposez vos videos dans VLC
    echo - Menu Outils ^> Convertir pour changer format
    echo.
) else (
    echo.
    echo Installation automatique echouee.
    echo Ouverture du site de telechargement...
    start "" "https://www.videolan.org/vlc/"
    echo.
    echo Telechargez et installez manuellement.
    echo.
)
pause
goto menu

:sevenzip
cls
echo ===============================================
echo         INSTALLATION 7-ZIP
echo ===============================================
echo.
echo 7-Zip - Ouvre toutes les archives
echo.
echo Avantages :
echo - Ouvre ZIP, RAR, 7Z et 30+ formats
echo - Cree des archives
echo - Gratuit et leger
echo - Integration Windows
echo.
echo Installation en cours...
winget install -e --id 7zip.7zip --silent --accept-source-agreements --accept-package-agreements >nul 2>&1
if %errorLevel% EQU 0 (
    echo.
    echo 7-Zip installe avec succes !
    echo.
    echo UTILISATION :
    echo - Clic droit sur archive ^> 7-Zip ^> Extraire
    echo - Clic droit sur dossier ^> 7-Zip ^> Ajouter archive
    echo.
) else (
    echo.
    echo Installation automatique echouee.
    echo Ouverture du site de telechargement...
    start "" "https://www.7-zip.org/"
    echo.
    echo Telechargez et installez manuellement.
    echo.
)
pause
goto menu

:pdf24
cls
echo ===============================================
echo         INSTALLATION PDF24
echo ===============================================
echo.
echo PDF24 - Gestion facile des PDF
echo.
echo Avantages :
echo - Fusionne plusieurs PDF
echo - Divise un gros PDF
echo - Compresse les PDF
echo - Interface simple en francais
echo.
echo Installation en cours...
winget install -e --id PDF24.PDF24 --silent --accept-source-agreements --accept-package-agreements >nul 2>&1
if %errorLevel% EQU 0 (
    echo.
    echo PDF24 installe avec succes !
    echo.
    echo UTILISATION :
    echo - Glissez-deposez vos PDF dans PDF24
    echo - Choisissez l'action voulue
    echo - Tres simple d'usage !
    echo.
) else (
    echo.
    echo Installation automatique echouee.
    echo Ouverture du site de telechargement...
    start "" "https://www.pdf24.org/fr/"
    echo.
    echo Telechargez et installez manuellement.
    echo.
)
pause
goto menu

:mediadownloader
cls
echo ===============================================
echo      INSTALLATION MEDIA DOWNLOADER
echo ===============================================
echo.
echo Media Downloader - Telecharge videos YouTube/web
echo.
echo Avantages :
echo - Telecharge videos YouTube, Vimeo, etc.
echo - Plusieurs qualites disponibles
echo - Extraction audio MP3
echo - Interface graphique simple
echo - Gratuit et open source
echo.
echo Ouverture de la page de telechargement...
start "" "https://github.com/mhogomchungu/media-downloader/releases/latest"
echo.
echo INSTRUCTIONS :
echo 1. Telechargez le fichier .exe Windows
echo 2. Executez le fichier telecharge
echo 3. Suivez l'assistant d'installation
echo.
echo UTILISATION :
echo - Copiez l'URL de la video
echo - Collez dans Media Downloader
echo - Choisissez qualite et format
echo - Cliquez Download !
echo.
echo LEGAL : Respectez les droits d'auteur !
echo Utilisez uniquement pour contenu libre ou educatif.
echo.
pause
goto menu

:install_all
cls
echo ===============================================
echo       INSTALLATION COMPLETE
echo ===============================================
echo.
echo Installation de tous les outils essentiels...
echo.

echo 1/5 - uBlock Origin (extensions web)...
start "" "https://ublockorigin.com/"
timeout /t 2 /nobreak >nul

echo 2/5 - VLC Media Player...
winget install -e --id VideoLAN.VLC --silent --accept-source-agreements --accept-package-agreements >nul 2>&1
if %errorLevel% EQU 0 (
    echo     VLC installe avec succes
) else (
    echo     VLC : telechargement manuel requis
    start "" "https://www.videolan.org/vlc/"
)

echo 3/5 - 7-Zip...
winget install -e --id 7zip.7zip --silent --accept-source-agreements --accept-package-agreements >nul 2>&1
if %errorLevel% EQU 0 (
    echo     7-Zip installe avec succes
) else (
    echo     7-Zip : telechargement manuel requis
    start "" "https://www.7-zip.org/"
)

echo 4/5 - PDF24...
winget install -e --id PDF24.PDF24 --silent --accept-source-agreements --accept-package-agreements >nul 2>&1
if %errorLevel% EQU 0 (
    echo     PDF24 installe avec succes
) else (
    echo     PDF24 : telechargement manuel requis
    start "" "https://www.pdf24.org/fr/"
)

echo 5/5 - Media Downloader...
start "" "https://github.com/mhogomchungu/media-downloader/releases/latest"
echo     Media Downloader : telechargement manuel requis

echo.
echo ===============================================
echo        INSTALLATION TERMINEE !
echo ===============================================
echo.
echo OUTILS INSTALLES :
echo.
echo uBlock Origin : Bloque les pubs (voir navigateur)
echo VLC : Lit tous les formats video
echo 7-Zip : Ouvre toutes les archives
echo PDF24 : Gestion facile des PDF
echo Media Downloader : Telecharge videos web
echo.
echo POUR UBLOCK ORIGIN :
echo 1. Dans la page web ouverte, cliquez sur votre navigateur
echo 2. Cliquez sur "Ajouter l'extension"
echo 3. Plus jamais de pubs genantes !
echo.
echo POUR MEDIA DOWNLOADER :
echo 1. Telechargez le fichier .exe depuis la page GitHub
echo 2. Installez-le normalement
echo 3. Respectez les droits d'auteur !
echo.
echo CES OUTILS VOUS FERONT GAGNER DU TEMPS :
echo - Plus de pubs qui ralentissent
echo - Plus de "impossible de lire cette video"
echo - Plus de "impossible d'ouvrir cette archive"
echo - Plus de galere avec les PDF
echo - Telechargement facile de videos educatives
echo.
pause
goto menu

:quit
cls
echo ===============================================
echo              AU REVOIR !
echo ===============================================
echo.
echo Merci d'avoir utilise ce script !
echo.
echo N'hesitez pas a le partager avec vos collegues.
echo.
echo Bon travail ! :)
echo.
pause
exit /b 0