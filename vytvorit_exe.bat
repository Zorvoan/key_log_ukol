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
rem  --onefile    = vse zabali do jednoho .exe
rem  --noconsole  = spousti se bez konzoloveho okna
rem  --name       = nazev vysledneho .exe (pojmenuj poctive,
rem                 ne jako jiny znamy program)
rem ============================================================

pyinstaller --onefile --noconsole --name keylogger Keylogger.py
pause
