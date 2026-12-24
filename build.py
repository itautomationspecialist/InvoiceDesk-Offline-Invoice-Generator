"""Create the portable single-file application. Python is ONLY a developer build dependency."""
from pathlib import Path
import hashlib,base64,re
root=Path(__file__).resolve().parent
html=(root/'index.html').read_text()
def hash_csp(text):
    return "'sha256-"+base64.b64encode(hashlib.sha256(text.encode()).digest()).decode()+"'"
css=(root/'style.css').read_text()
scripts=[(root/x).read_text() for x in ('core.js','app.js')]
html=html.replace("script-src 'self'; style-src 'self';","script-src "+' '.join(map(hash_csp,scripts))+"; style-src "+hash_csp(css)+";")
html=html.replace('<link rel="stylesheet" href="style.css">','<style>'+css+'</style>')
for filename,script in zip(('core.js','app.js'),scripts):
    html=html.replace('<script src="'+filename+'"></script>','<script>'+script+'</script>')
(root/'InvoiceDesk.html').write_text(html,encoding='utf-8')
print('Built InvoiceDesk.html')
