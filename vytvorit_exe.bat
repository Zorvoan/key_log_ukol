@echo off
rem ============================================================
rem  Vytvori z Keylogger.py samostatny spustitelny soubor .exe.
rem
rem  Vysledek najdes v podslozce:  dist\keylogger.exe
rem  Ve Sprave uloh se pak proces jmenuje "keylogger.exe".
rem
rem  Pred prvnim pouzitim jednou nainstaluj PyInstaller:
rem      pip install pyinstaller
rem
rem  VLASTNI IKONA:
rem  Pokud do teto slozky das soubor "icona.ico", pouzije se
rem  jako ikona .exe. Jinak se exe vytvori bez vlastni ikony.
rem  (Potreba format .ico - .png/.jpg lze prevest napr. online.)
rem
rem  --onefile    = vse zabali do jednoho .exe
rem  --noconsole  = spousti se bez konzoloveho okna
rem  --name       = nazev vysledneho .exe (pojmenuj poctive)
rem  --icon       = vlastni ikona souboru
rem ============================================================

set ICON=
if exist "%~dp0icona.ico" set ICON=--icon "%~dp0icona.ico"

pyinstaller --onefile --noconsole --name keylogger %ICON% Keylogger.py
pause
