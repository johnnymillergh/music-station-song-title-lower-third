param(
[string]$Title = "Viva la Vida",
[string]$CreditLabel = "作詞 作曲",
[string]$CreditNames = "Berryman, Buckland, Champion, Martin",
[string]$Artist = "COLDPLAY",
[double]$Delay = 1.2,
[double]$Hold = 4.5,
[string]$Output = "renders\lower-third.mov",
[string]$Resolution = "1080p"
)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
$pace = [math]::Max([double]0.6, [math]::Min([double]3, $Delay / 1.2))
$duration = [math]::Round($Delay + (1.8 * $pace) + $Hold + 0.5, 2)
$values = [ordered]@{ title = $Title; creditLabel = $CreditLabel; creditNames = $CreditNames; artist = $Artist; delay = $Delay; hold = $Hold } | ConvertTo-Json -Compress
$values = $values.Replace("'", "&#39;")
$html = @"
<!doctype html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=1920, height=1080" />
<script src="https://cdn.jsdelivr.net/npm/gsap@3.15.0/dist/gsap.min.js"></script>
<style>
*{margin:0;padding:0;box-sizing:border-box;}
html,body{margin:0;width:1920px;height:1080px;overflow:hidden;background:transparent;}
body{font-family:"Inter",sans-serif;}
</style>
</head>
<body>
<div id="root" data-composition-id="lower-third-only" data-start="0" data-duration="$duration" data-width="1920" data-height="1080">
<div id="lower-third" data-composition-id="lower-third" data-composition-src="compositions/lower-third.html" data-variable-values='$values' data-start="0" data-duration="$duration" data-track-index="1" data-track-kind="graphics" data-width="1920" data-height="1080"></div>
</div>
<script>
window.__timelines=window.__timelines||{};
window.__timelines["lower-third-only"]=gsap.timeline({paused:true});
</script>
</body>
</html>
"@
$entry = "lower-third-render.html"
New-Item -ItemType Directory -Force -Path (Split-Path $Output -Parent) | Out-Null
Set-Content -Path $entry -Value $html -Encoding utf8
try {
npx --yes hyperframes@0.10.12 render --fps 60 -c $entry --format mov --prores-profile 4444 --resolution $Resolution --start $Delay --end $duration -o $Output
if ($LASTEXITCODE -ne 0) { throw "Render failed (exit code $LASTEXITCODE)" }
}
finally {
Remove-Item $entry -ErrorAction SilentlyContinue
}
Write-Host "Done: $Output"
