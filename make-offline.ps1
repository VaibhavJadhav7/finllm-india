# Downloads Tailwind, xlsx-js-style, and pdf.js into www/vendor/ and updates www/index.html for 100% offline APK use
New-Item -ItemType Directory -Force -Path "www/vendor" | Out-Null
Invoke-WebRequest "https://cdn.tailwindcss.com/3.4.17" -OutFile "www/vendor/tailwind.js"
Invoke-WebRequest "https://cdn.jsdelivr.net/npm/xlsx-js-style@1.2.0/dist/xlsx.bundle.js" -OutFile "www/vendor/xlsx.bundle.js"
Invoke-WebRequest "https://cdn.jsdelivr.net/npm/pdfjs-dist@3.11.174/build/pdf.min.js" -OutFile "www/vendor/pdf.min.js"
Invoke-WebRequest "https://cdn.jsdelivr.net/npm/pdfjs-dist@3.11.174/build/pdf.worker.min.js" -OutFile "www/vendor/pdf.worker.min.js"

$html = Get-Content -Raw -Encoding UTF8 "www/index.html"
$html = $html.Replace("https://cdn.tailwindcss.com/3.4.17", "vendor/tailwind.js")
$html = $html.Replace('src="https://cdn.jsdelivr.net/npm/xlsx-js-style@1.2.0/dist/xlsx.bundle.js" integrity="sha384-OUW9euuUyxyHcAhTqbhI+Iyb8LMssXt/cpz0yXhs9UWG2/R/uaWdakx/4cfww7Vb" crossorigin="anonymous" referrerpolicy="no-referrer"', 'src="vendor/xlsx.bundle.js"')
$html = $html.Replace('src="https://cdn.jsdelivr.net/npm/pdfjs-dist@3.11.174/build/pdf.min.js" crossorigin="anonymous" referrerpolicy="no-referrer"', 'src="vendor/pdf.min.js"')
$html = $html.Replace("https://cdn.jsdelivr.net/npm/pdfjs-dist@3.11.174/build/pdf.worker.min.js", "vendor/pdf.worker.min.js")
Set-Content -Encoding UTF8 -NoNewline "www/index.html" $html
Write-Host "Done! www/index.html is now 100% offline-ready. Run: npx cap sync android"
