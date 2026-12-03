@echo off
rem Build the thesis: XeLaTeX -> BibTeX -> XeLaTeX -> XeLaTeX, then report the errors found in the log.
rem Needs xelatex and bibtex on PATH (the TeX Live installer adds its bin folder to the system PATH).
setlocal
pushd "%~dp0" || exit /b 1
xelatex -interaction=nonstopmode main.tex || (popd & exit /b 1)
bibtex main
xelatex -interaction=nonstopmode main.tex || (popd & exit /b 1)
xelatex -interaction=nonstopmode main.tex || (popd & exit /b 1)
echo.
findstr /b /c:"!" main.log >nul
if errorlevel 1 (echo No errors in main.log. main.pdf is ready.) else (echo There are errors - see the lines starting with "!" in main.log)
popd
