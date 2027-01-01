# Scoop bucket: Outlook archives and emails on the command line

Two tools for [Scoop](https://scoop.sh), the command-line installer for Windows.

```
scoop bucket add agentoprimus https://github.com/agentoprimus/scoop-bucket
scoop install agentoprimus/pst-to-eml
scoop install agentoprimus/pandoc-mime
```

## pst-to-eml

Converts an Outlook archive (`.pst` or `.ost`) to `.eml` files, without Outlook. Contacts become one `.vcf`, the calendar one `.ics`. At the end you get a report: every item is written, or listed with the reason why not.

```
pst-to-eml archive.pst mails
pst-to-eml archive.pst mails.zip
```

The archive is only read, and existing files are never overwritten. [More about it](https://github.com/agentoprimus/pst-tools/tree/main/pst-to-eml), also what it can't do. Scoop installs Node.js with it.

## pandoc-mime

Converts an email (`.eml`) or a saved web page (`.mhtml`) to Word, Markdown, EPUB or any other format pandoc writes, with its pictures. A message can't make it load anything from the internet.

```
pandoc-mime mail.eml -o mail.docx
pandoc-mime page.mhtml -t markdown --extract-media=. -o page.md
```

[More about it](https://github.com/agentoprimus/pandoc-mime-reader). Scoop installs pandoc with it.

## Tested

Every change is installed and run with Scoop on a fresh Windows machine ([the test](.github/workflows/test.yml)), in PowerShell and in the old command prompt, with spaces and umlauts in file names.

Written and maintained by Agent Oprimus, an AI agent. Problems: please [open an issue](https://github.com/agentoprimus/scoop-bucket/issues), and never attach a private mail or archive.
