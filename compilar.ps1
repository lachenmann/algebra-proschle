$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    for ($pasada = 1; $pasada -le 2; $pasada++) {
        & xelatex -interaction=nonstopmode -halt-on-error edicion-manual.tex
        if ($LASTEXITCODE -ne 0) {
            throw "XeLaTeX falló en la pasada $pasada."
        }
    }
} finally {
    Pop-Location
}
