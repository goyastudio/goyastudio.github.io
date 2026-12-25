"""Build assets/pdf/CV_Yongmin_Kwon.pdf from _cv_source/cv_one_page.html.

Sets the "Last updated" line to today (or --date YYYY-MM-DD), prints the page
to PDF with headless Chrome/Chromium/Edge, and fails if the result is longer
than one page.

    python scripts/build_cv_pdf.py
    python scripts/build_cv_pdf.py --date 2026-12-25
    CHROME=/path/to/chrome python scripts/build_cv_pdf.py
"""

import argparse
import datetime as dt
import os
import platform
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "_cv_source" / "cv_one_page.html"
OUTPUT = ROOT / "assets" / "pdf" / "CV_Yongmin_Kwon.pdf"

CANDIDATES = {
    "Windows": [
        r"C:\Program Files\Google\Chrome\Application\chrome.exe",
        r"C:\Program Files (x86)\Google\Chrome\Application\chrome.exe",
        r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
        r"C:\Program Files\Microsoft\Edge\Application\msedge.exe",
    ],
    "Darwin": [
        "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
        "/Applications/Chromium.app/Contents/MacOS/Chromium",
        "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge",
    ],
}


def find_browser():
    if os.environ.get("CHROME"):
        return os.environ["CHROME"]
    for name in ("google-chrome", "google-chrome-stable", "chromium", "chromium-browser", "chrome", "msedge"):
        path = shutil.which(name)
        if path:
            return path
    for path in CANDIDATES.get(platform.system(), []):
        if Path(path).exists():
            return path
    sys.exit("No Chrome/Chromium/Edge found. Set the CHROME environment variable to its path.")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--date", help="date for the 'Last updated' line (YYYY-MM-DD), default today")
    args = parser.parse_args()
    date = dt.date.fromisoformat(args.date) if args.date else dt.date.today()
    stamp = f"{date:%B} {date.day}, {date.year}"

    html = SOURCE.read_text(encoding="utf-8")
    html, n = re.subn(r"Last updated: [^<]*", f"Last updated: {stamp}", html)
    if n != 1:
        sys.exit("Could not find the 'Last updated' line in the CV source.")
    SOURCE.write_text(html, encoding="utf-8", newline="\n")

    with tempfile.TemporaryDirectory() as tmp:
        pdf = Path(tmp) / "cv.pdf"
        subprocess.run(
            [
                find_browser(),
                "--headless=new",
                "--disable-gpu",
                "--no-pdf-header-footer",
                f"--user-data-dir={Path(tmp) / 'profile'}",
                f"--print-to-pdf={pdf}",
                SOURCE.as_uri(),
            ],
            check=True,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        pages = len(re.findall(rb"/Type\s*/Page[^s]", pdf.read_bytes()))
        if pages != 1:
            sys.exit(f"The CV is {pages} pages; shorten _cv_source/cv_one_page.html to fit one page.")
        shutil.copyfile(pdf, OUTPUT)

    print(f"Wrote {OUTPUT.relative_to(ROOT)} (1 page, last updated {stamp})")


if __name__ == "__main__":
    main()
