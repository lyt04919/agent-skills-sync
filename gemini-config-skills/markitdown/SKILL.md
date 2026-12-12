---
name: markitdown
description: Convert files and office documents (PDF, Word, PPT, Excel, Images/OCR, Audio, HTML, CSV, JSON, XML, YouTube, etc.) to structured Markdown for analysis and LLMs.
risk: low
source: community
homepage: https://github.com/microsoft/markitdown
license: MIT
---

# Microsoft MarkItDown Skill

Expert in converting heterogeneous file formats and office documents into structured, clean Markdown for LLM consumption, text extraction, and document processing pipelines.

## 🛠 Supported Formats

- **Documents**: PDF (`.pdf`), Word (`.docx`), PowerPoint (`.pptx`), Excel (`.xlsx`, `.xls`), EPub (`.epub`)
- **Web & Markup**: HTML, XML, JSON, CSV
- **Media**: Images (EXIF metadata & OCR), Audio (EXIF metadata & speech transcription)
- **Archives & Feeds**: ZIP files (iterates over contents), YouTube URLs, Outlook messages (`.msg`)

## 💻 CLI Usage

```bash
# Basic conversion to stdout
markitdown document.pdf

# Save to output file
markitdown document.pdf -o document.md

# Pipe input
cat document.docx | markitdown > document.md
```

## 🐍 Python SDK Usage

```python
from markitdown import MarkItDown

md = MarkItDown()

# Convert a local file
result = md.convert("example.pdf")
print(result.text_content)

# Convert from stream / bytes
with open("presentation.pptx", "rb") as f:
    result = md.convert_stream(f, file_extension=".pptx")
    print(result.text_content)
```

## 📦 Installation & Dependency Selection

```bash
# Complete bundle with all conversion support
pip install "markitdown[all]"

# Or install targeted sub-packages:
pip install "markitdown[pdf,docx,pptx,xlsx]"
```

## 🎯 Best Practices

1. **Token Efficiency**: MarkItDown preserves semantic structure (headings, tables, lists) without unnecessary visual noise.
2. **Security & Input Sanitization**: MarkItDown executes with current process privileges; use `convert_stream()` or `convert_local()` narrowly for untrusted inputs.
3. **Table & Structure Preservation**: Especially strong for converting Excel/CSV tables and presentation slides directly into LLM-friendly Markdown tables and bullet lists.
