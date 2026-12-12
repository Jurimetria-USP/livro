param([switch]$Fonte)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$slides = Join-Path $root 'slides'
$config = Get-Content (Join-Path $slides '_quarto.yml') -Raw -Encoding UTF8
$required = @(
    'Alexandre Nicolella', 'nicolella@usp.br', "Universidade de S$([char]0xE3)o Paulo",
    'Departamento de Economia - RP', '0000-0002-1006-6527',
    '1375868138002604', 'github.com/anicolella',
    "Jos$([char]0xE9) de Jesus Filho", 'jjesusfilho@gmail.com', 'PUC - SP',
    '0000-0001-7415-7383', '5319480871817875', 'github.com/jjesusfilho'
)

foreach ($field in $required) {
    if (!$config.Contains($field)) { throw "Missing shared cover field: $field" }
}

$failures = @()
$decks = @(Get-ChildItem $slides -Recurse -Filter 'index.qmd')
if (!$decks.Count) { throw 'No slide decks found.' }
foreach ($deck in $decks) {
    $relative = $deck.FullName.Substring($slides.Length + 1)
    $source = Get-Content $deck.FullName -Raw -Encoding UTF8
    $header = [regex]::Match($source, '(?s)\A---\r?\n(.*?)\r?\n---').Groups[1].Value
    if ($header -notmatch '(?m)^date:\s*\S' -or $header -match '(?m)^\s*(author|include-after-body):') {
        $failures += "$relative - missing date or local cover override"
    }
    if ($Fonte) { continue }
    $htmlPath = Join-Path (Join-Path $root 'docs/slides') ([IO.Path]::ChangeExtension($relative, '.html'))
    if (!(Test-Path -LiteralPath $htmlPath)) {
        $failures += "$relative - HTML missing"
        continue
    }
    $html = Get-Content -LiteralPath $htmlPath -Raw -Encoding UTF8
    $cover = [Net.WebUtility]::HtmlDecode([regex]::Match($html, '(?s)<section\b[^>]*\bid="title-slide"[^>]*>.*?</section>').Value)
    $coverScript = [regex]::Match($html, '(?s)<script>\s*document\.addEventListener\(''DOMContentLoaded'', \(\) => \{\s*const joseName = .*?</script>').Value
    foreach ($field in $required) {
        $content = $coverScript
        if ($field -notmatch '^\d|^github|^Departamento') { $content = $cover }
        if (!$content.Contains($field)) { $failures += "$relative - missing field: $field" }
    }
}

if ($failures.Count) { throw ($failures -join [Environment]::NewLine) }
Write-Output "Cover check passed for $($decks.Count) decks."
