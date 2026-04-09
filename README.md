# XML to HTML Transformation Task

This repository contains a solution for a homework task to transform an XML document into an HTML table using XSLT.

## Features
- Dynamic table generation using XSLT.
- Automatic element counting.
- Modern, clean CSS styling.

## Files
- `data.xml`: The source data from the assignment.
- `transform.xsl`: The XSLT stylesheet for transformation.
- `index.html`: The final presentation file (renamed from `output.html`).

## How to run locally
Run the following command to rebuild the HTML from XML:
```bash
xsltproc -o index.html transform.xsl data.xml
```
Or use a local web server to view `data.xml` if your browser supports it.
