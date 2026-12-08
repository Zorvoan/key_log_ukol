@echo off
rem Spusti keylogger na pozadi BEZ konzoloveho okna (pouzije pythonw).
rem %~dp0 = slozka, ve ktere lezi tento .bat soubor, takze funguje odkudkoli.
rem
rem Zastaveni programu:
rem   Spravce uloh (Ctrl+Shift+Esc) -> zalozka Podrobnosti
rem   -> proces pythonw.exe -> pravy klik -> Ukoncit ulohu.

start "" pyw "%~dp0Keylogger.py"
