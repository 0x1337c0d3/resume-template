Export a resume to PDF and DOCX.

Arguments: `$ARGUMENTS` — first is the input markdown file (defaults to `base.md`), second is the output name (defaults to `resume`).

Steps:
1. Parse the arguments: input file and output name
2. Ensure the `output/` directory exists: `mkdir -p output`
3. Convert to DOCX using pandoc:
   ```
   pandoc <input> -o output/<name>.docx --metadata title="Resume - Peter Johnson" --metadata author="Peter Johnson" --standalone
   ```
4. Convert to HTML (intermediate), then to PDF via Chrome headless:
   ```
   pandoc <input> -o output/<name>.html --metadata title="Resume - Peter Johnson" --metadata author="Peter Johnson" --standalone
   /Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --headless --disable-gpu --no-pdf-header-footer --print-to-pdf="output/<name>.pdf" "output/<name>.html"
   rm output/<name>.html
   ```
5. Report the created files

If pandoc is not installed, say so and stop. If Chrome is not found at that path, try `chromium` or `google-chrome` as fallbacks.
