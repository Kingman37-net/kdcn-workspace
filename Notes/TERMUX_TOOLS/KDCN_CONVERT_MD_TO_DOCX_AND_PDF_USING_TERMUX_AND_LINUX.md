=========================================================#KDCN_CONVERT_MD_TO_DOCX_&_PDF_USING_TERMINAL_&_LINUX
=========================================================
In terminal you can make PDF and DOCX from your MD files. You already have MD files in MASTER, so you don't need to type from zero. You convert MD to DOCX and PDF.

You have 2 ways. Pandoc way is simplest. Python way is for when you want to create from scratch.

## 1. Install pandoc first, one time only
```bash
pkg install pandoc -y

# If pandoc asks for texlive for PDF, you can also do this.

```bash
pkg install texlive -y

That one is heavyweight, big size. If your phone storage is small, don't install texlive. Use Python for PDF instead.

## 2. MD to DOCX, this is what you need for BMS

# Go inside your folder, then run this.

```bash
pandoc BMS-SYS-BLU-001.md -o BMS-SYS-BLU-001.docx

# That will make DOCX with same name. Same for any MD.

```bash
pandoc BMS-MEM-MAN-001.md -o BMS-MEM-MAN-001.docx

#If you want all MD in one folder to DOCX, run this loop.

```bash
for f in *.md; do pandoc " $f" -o "${f%.md}.docx"; done

## 3. MD to PDF, with pandoc

```bash
pandoc BMS-SYS-BLU-001.md -o BMS-SYS-BLU-001.pdf

#If that fails because no texlive, use Python.

## 4. Python way, for PDF and DOCX from scratch

Install first, one time.
```bash
pip install python-docx fpdf2

Then for DOCX, create a small python file.

```bash
python3 -c "from docx import Document; d=Document(); d.add_heading('BODMAS CHAMAA',0); d.add_paragraph('COUNT WELL - LIVE BETTER'); d.save('TEST.docx')"

# That makes TEST.docx.

#For PDF, same idea.
```bash
python3 -c "from fpdf import FPDF; p=FPDF(); p.add_page(); p.set_font('Arial','B',16); p.cell(0,10,'BODMAS CHAMAA'); p.output('TEST.p df')"

#TEST.pdf is made.

## 5. If you have LibreOffice on computer, not Termux

```bash
libreoffice --headless --convert-to pdf BMS-SYS-BLU-001.docx

libreoffice --headless --convert-to docx BMS-SYS-BLU-001.md

> For phone Termux, use pandoc for DOCX, and Python fpdf2 for PDF. That is lightest.


=========================================================
# HOW TO FIND ALL MD, DOCX AND PDF FILES VIA TERMUX ENVIRONMENT 

=========================================================
## 1. Find all MD files:
```text
find . -name '*.md'

## 2. Count all MD files:
```text
find . -name '*.md' | wc -l

## 3. Find duplicate MD names:
```text
find . -name '*.md' | sort | uniq -d

## 4. Find duplicate MD files with full path:
```text
find . -name '*.md' | sort

## 5. Find empty folders:
```text
find . -type d -empty

## 6. Find all DOCX files:
```text
find . -name '*.docx'

## 7. Find all PDF files:
```text
find . -name '*.pdf'

## 8. Find MD files that have no DOCX yet:
```text
for f in $(find . -name '*.md'); do [ ! -f "${f%.md}.docx" ] && echo "$f"; done 

## 9. Find MD files that have no PDF yet:
```text
for f in $(find . -name '*.md'); do [ ! -f "${f%.md}.pdf" ] && echo "$f"; done

REMEMBER: PREPARE FOR IT DEVELOPMENT OF MASTER MANAGEMENT DOCUMENTS SYSTEM 

®CTO_KINGMAN_KE THE DIGITAL KING OF KINGMAN DIGITAL CYBER NETWORK 