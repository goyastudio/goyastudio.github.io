# Notes for coding agents

Personal academic homepage (al-folio, Jekyll) deployed to GitHub Pages from `main`. The owner writes in Korean; reply in Korean.

## Keep the one-page CV in sync (always ask before pushing)

The site offers a one-page PDF CV (`assets/pdf/CV_Yongmin_Kwon.pdf`, "Download CV (PDF)" on the CV and About pages). It is printed from
`_cv_source/cv_one_page.html` and does not update itself.

Before every `git push` that changes CV-relevant content, ask the owner: **"CV PDF도 업데이트할까요?"** CV-relevant content is any change to:

- `_bibliography/papers.bib` (papers, patents, JCR-related fields)
- `_data/cv.yml`, `_pages/about.md`, `_pages/teaching.md` (talks), `_projects/*.md`
- `_data/jcr.yml`

If the owner says yes:

1. Edit `_cv_source/cv_one_page.html` to reflect the change (new paper, award, project, talk, role, etc.). Follow its existing format:
   APA-style references, own name as `<span class="me">Kwon, Y.</span>`, red JCR/CORE note, dates in the left column.
2. Run `python scripts/build_cv_pdf.py`. It sets "Last updated" to today, prints the PDF with headless Chrome/Edge, and fails if the CV
   no longer fits on one page. If it fails, shorten entries (fewer selected conferences, shorter patent titles) until it fits.
3. Look at the PDF before committing, and commit `_cv_source/cv_one_page.html` and `assets/pdf/CV_Yongmin_Kwon.pdf` with the content change.

If the owner says no, push without touching the CV.

## Other conventions

- JCR values come from `_data/jcr.yml`, built by `scripts/build_jcr_data.py` from the JCR Excel lists (only journals in `papers.bib`).
  Journal entries carry the issue `year`/`month` and an `online_date`; entries are ordered by online date.
- Prettier runs in CI (`.prettierrc`); check changed `.liquid`, `.md`, `.scss`, `.yml` files before pushing.
- `assets/pdf/2406.09047v2.pdf` is sometimes deleted locally by the owner's machine; restore it with `git restore` and never commit
  its deletion.
