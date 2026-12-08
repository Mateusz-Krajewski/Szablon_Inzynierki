# Instalacja zależności LaTeX na Windows (winget): MiKTeX, Strawberry Perl, Python.
# Uruchamiane przez `make install` (albo ręcznie: powershell -ExecutionPolicy Bypass -File tools\install-windows.ps1).
$ErrorActionPreference = 'Stop'

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw "Brak winget. Zainstaluj 'App Installer' ze Sklepu Microsoft i uruchom ponownie."
}

function Install-Pkg($id) {
    Write-Host "--- winget: $id ---"
    winget install --id $id --exact --silent --accept-source-agreements --accept-package-agreements
    # kod -1978335189 = pakiet już zainstalowany
    if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne -1978335189) {
        Write-Warning "winget zwrócił kod $LASTEXITCODE dla $id (może już być zainstalowany)."
    }
}

Install-Pkg 'MiKTeX.MiKTeX'                 # LuaLaTeX, biber, latexmk (pakiety MiKTeX)
Install-Pkg 'StrawberryPerl.StrawberryPerl' # perl dla latexmk
Install-Pkg 'Python.Python.3.12'            # Pygments dla minted
Install-Pkg 'ezwinports.make'               # GNU make (jeśli jeszcze go nie ma)

# Odśwież PATH w tej sesji, żeby widzieć świeżo zainstalowane programy
$env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
            [Environment]::GetEnvironmentVariable('Path', 'User')

Write-Host "--- MiKTeX: auto-instalacja brakujących pakietów + aktualizacja bazy ---"
initexmf --set-config-value '[MPM]AutoInstall=1'
miktex packages update-package-database
foreach ($p in 'latexmk', 'biber') {
    try { miktex packages install $p } catch { Write-Warning "MiKTeX: $p — $_" }
}
initexmf --update-fndb

Write-Host "--- Python: Pygments + latexminted (minted 3) ---"
python -m pip install --user --upgrade pygments latexminted

Write-Host ""
Write-Host "Gotowe. ZAMKNIJ i otwórz terminal ponownie (nowy PATH), potem: make doctor, make"
Write-Host "Pierwsza kompilacja potrwa dłużej — MiKTeX dociągnie brakujące pakiety LaTeX."
