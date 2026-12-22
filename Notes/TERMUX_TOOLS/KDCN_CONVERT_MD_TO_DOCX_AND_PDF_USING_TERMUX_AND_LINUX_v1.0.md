# KDCN_CONVERT_MD_TO_DOCX_AND_PDF_USING_TERMUX_AND_LINUX
# Works offline. No AI needed. No internet needed after install.
# KINGMAN DIGITAL CYBER NETWORK - KDCN HQ

## 1. INSTALL - ONE TIME ONLY
pkg install pandoc -y
pip install python-docx fpdf2

## 2. MD TO DOCX - ONE FILE
pandoc KDCN-SYS-MAN-001.md -o KDCN-SYS-MAN-001.docx

## 3. MD TO DOCX - ALL MD IN CURRENT FOLDER ONLY
for f in *.md; do pandoc "$f" -o "${f%.md}.docx"; done

## 4. MD TO DOCX - ALL MD IN ALL SUBFOLDERS
find . -name '*.md' -exec sh -c 'pandoc "$1" -o "${1%.md}.docx"' _ {} \;

## 5. MD TO PDF - ONE FILE - FPDF2
python3 -c "from fpdf import FPDF; p=FPDF(); p.add_page(); p.set_font('Helvetica',size=12); p.multi_cell(w=0,h=10,text=open('KDCN-SYS-MAN-001.md').read()); p.output('KDCN-SYS-MAN-001.pdf')"

## 6. MD TO PDF - ALL MD IN ALL SUBFOLDERS - FPDF2
find . -name '*.md' -exec sh -c 'python3 -c "from fpdf import FPDF; p=FPDF(); p.add_page(); p.set_font('\''Helvetica'\'',size=12); p.multi_cell(w=0,h=10,text=open('\''$1'\'').read()); p.output('\''${1%.md}.pdf'\'')" _ "$1"' _ {} \;

## 7. FIND - ALL FILES
find . -name '*.md'
find . -name '*.docx'
find . -name '*.pdf'

## 8. COUNT - ALL FILES
find . -name '*.md' | wc -l
find . -name '*.docx' | wc -l
find . -name '*.pdf' | wc -l

## 9. FIND DUPLICATE NAMES - BY NAME, NOT BY PATH
find . -name '*.md' -exec basename {} \; | sort | uniq -d

## 10. FIND ALL MD WITH FULL PATH - SORTED
find . -name '*.md' | sort

## 11. FIND EMPTY FOLDERS
find . -type d -empty

## 12. FIND MD WITH NO DOCX YET
for f in $(find . -name '*.md'); do [ ! -f "${f%.md}.docx" ] && echo "$f"; done

## 13. FIND MD WITH NO PDF YET
for f in $(find . -name '*.md'); do [ ! -f "${f%.md}.pdf" ] && echo "$f"; done

## 14. CREATE DOCX FROM SCRATCH - PYTHON-DOCX
python3 -c "from docx import Document; d=Document(); d.add_heading('KDCN',0); d.add_paragraph('KINGMAN DIGITAL CYBER NETWORK'); d.save('KDCN-TEST.docx')"

## 15. CREATE PDF FROM SCRATCH - FPDF2
python3 -c "from fpdf import FPDF; p=FPDF(); p.add_page(); p.set_font('Helvetica',size=12); p.multi_cell(w=0,h=10,text='KINGMAN DIGITAL CYBER NETWORK'); p.output('KDCN-TEST.pdf')"

## NOTES FOR TOMORROW
# 1. Pandoc for DOCX is offline and lightest.
# 2. Do NOT install texlive for PDF if storage is small. Use fpdf2 for PDF.
# 3. fpdf2 new version needs w=0,h=10,text= or it fails.
# 4. Duplicate check must use basename, not full path.
# 5. Always find first, count, then convert. Do not convert blind.

# KDCN HQ - CTO_KINGMAN_KE
# KINGMAN DIGITAL CYBER NETWORK
