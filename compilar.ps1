$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
foreach ($archivo in @('algebra-proschle', 'expediente', 'antecedentes')) {
    if (Get-Command latexmk -ErrorAction SilentlyContinue) {
        & latexmk -xelatex -interaction=nonstopmode -halt-on-error "$archivo.tex"
        if ($LASTEXITCODE -ne 0) { throw "Error al compilar $archivo" }
    } else {
        for ($pasada = 1; $pasada -le 2; $pasada++) {
            & xelatex -interaction=nonstopmode -halt-on-error "$archivo.tex"
            if ($LASTEXITCODE -ne 0) { throw "Error al compilar $archivo" }
        }
    }
}
