#!/usr/bin/env bash
set -e
mkdir -p www/vendor
curl -fsSL "https://cdn.tailwindcss.com/3.4.17" -o www/vendor/tailwind.js
curl -fsSL "https://cdn.jsdelivr.net/npm/xlsx-js-style@1.2.0/dist/xlsx.bundle.js" -o www/vendor/xlsx.bundle.js
curl -fsSL "https://cdn.jsdelivr.net/npm/pdfjs-dist@3.11.174/build/pdf.min.js" -o www/vendor/pdf.min.js
curl -fsSL "https://cdn.jsdelivr.net/npm/pdfjs-dist@3.11.174/build/pdf.worker.min.js" -o www/vendor/pdf.worker.min.js

python3 - << 'PY'
with open("www/index.html", "r", encoding="utf-8") as f:
    h = f.read()
h = h.replace("https://cdn.tailwindcss.com/3.4.17", "vendor/tailwind.js")
h = h.replace('src="https://cdn.jsdelivr.net/npm/xlsx-js-style@1.2.0/dist/xlsx.bundle.js" integrity="sha384-OUW9euuUyxyHcAhTqbhI+Iyb8LMssXt/cpz0yXhs9UWG2/R/uaWdakx/4cfww7Vb" crossorigin="anonymous" referrerpolicy="no-referrer"', 'src="vendor/xlsx.bundle.js"')
h = h.replace('src="https://cdn.jsdelivr.net/npm/pdfjs-dist@3.11.174/build/pdf.min.js" crossorigin="anonymous" referrerpolicy="no-referrer"', 'src="vendor/pdf.min.js"')
h = h.replace("https://cdn.jsdelivr.net/npm/pdfjs-dist@3.11.174/build/pdf.worker.min.js", "vendor/pdf.worker.min.js")
with open("www/index.html", "w", encoding="utf-8") as f:
    f.write(h)
PY
echo "Done! www/index.html is now 100% offline-ready. Run: npx cap sync android"
