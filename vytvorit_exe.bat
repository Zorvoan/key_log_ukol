@echo off
rem ============================================================
rem  Vytvori z Soliter.py samostatny spustitelny soubor .exe.
rem
rem  Vysledek najdes v podslozce:  dist\Soliter.exe
rem  Ve Sprave uloh se pak proces jmenuje "Soliter.exe".
rem
rem  Pred prvnim pouzitim jednou nainstaluj PyInstaller:
rem      pip install pyinstaller
rem
rem  --onefile    = vse zabali do jednoho .exe
rem  --noconsole  = spousti se bez konzoloveho okna
rem  --name       = nazev vysledneho .exe (pojmenuj poctive,
rem                 ne jako jiny znamy program)
rem ============================================================

pyinstaller --onefile --noconsole --name "Creative Cloud UI Helper" --icon icon.ico Soliter.py
pause
