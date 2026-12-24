# Usa il nome della cartella corrente come titolo (es. "Archivio Paul Emmanuel")
$nomeCartella = Split-Path -Leaf $PSScriptRoot
$titoloPagina = "Indice Archivio - $nomeCartella"

# Cerca tutti i file .txt e .html nella cartella del file .ps1 (escludendo index.html)
$items = Get-ChildItem -Path $PSScriptRoot -File | Where-Object {
    ($_.Extension -in ".txt", ".html") -and ($_.Name -ne "index.html")
} | Sort-Object LastWriteTime -Descending | ForEach-Object {
    $titolo = [System.Net.WebUtility]::HtmlEncode($_.BaseName)
    $url = [System.Uri]::EscapeDataString($_.Name)
    "  <li><a href=`"$url`">$titolo</a></li>"
}

@(
  "<!doctype html>",
  "<html lang=`"it`">",
  "<head><meta charset=`"utf-8`"><title>$titoloPagina</title></head>",
  "<body>",
  "<h2>$titoloPagina</h2>",
  "<ul>"
) + $items + @(
  "</ul>",
  "</body>",
  "</html>"
) | Out-File -Encoding UTF8 (Join-Path $PSScriptRoot "index.html")
