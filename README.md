# AI-Powered Resume Tailoring System

A Claude Code workflow for tailoring your resume to specific job descriptions, with automated scoring and multi-format export.

---

## Philosophy

**Never invent. Never inflate. Gently tailor.**

This system helps you emphasize relevant experience without fabricating credentials or adding buzzwords. Every change should be defensible in an interview.

---

## Structure

```
resume-template/
├── base.md                    # Your canonical resume (source of truth)
├── base-golden.md             # Extended version with full career history
├── job-descriptions/          # Target job postings
├── roles/                     # Tailored versions for specific roles
├── score/                     # Automated scoring reports
└── output/                    # Generated PDFs and DOCX files
```

---

## Prerequisites

- **Claude Code** — [claude.ai/code](https://claude.ai/code)
- **Pandoc** — for Word document generation (`brew install pandoc`)
- **Google Chrome** — for PDF generation (headless mode)

---

## Workflow

All commands are run inside Claude Code using slash commands.

### 1. Score your resume

Check how well your current resume matches a job posting:

```
/score job-descriptions/acme-senior-engineer.md
```

Or score a tailored version against the same job:

```
/score job-descriptions/acme-senior-engineer.md roles/acme-senior-engineer.md
```

Generates a report in `score/` with overall score, category breakdown, gaps, and recommendations.

### 2. Tailor your resume

Generate a tailored version for a specific role:

```
/tailor job-descriptions/acme-senior-engineer.md
```

Creates `roles/acme-senior-engineer.md`. The AI will:
- Reorder bullets to highlight relevant experience
- Adjust the professional summary
- Emphasize skills matching the job description
- Keep all facts truthful and interview-defensible

### 3. Export to PDF and DOCX

Generate application-ready files:

```
/export roles/acme-senior-engineer.md acme-devops-resume
```

Creates `output/acme-devops-resume.pdf` and `output/acme-devops-resume.docx`.

---

## Example Session

```
# Score base resume against job posting
/score job-descriptions/startup-platform-engineer.md
# → 52/100 - needs tailoring

# Tailor it
/tailor job-descriptions/startup-platform-engineer.md
# → roles/startup-platform-engineer.md

# Re-score the tailored version
/score job-descriptions/startup-platform-engineer.md roles/startup-platform-engineer.md
# → 73/100 (+21 improvement)

# Export final documents
/export roles/startup-platform-engineer.md startup-platform-resume
# → output/startup-platform-resume.pdf + .docx
```

---

## Manual Review

**Always review AI output before sending.**

Check that:
- All facts are accurate and defensible in an interview
- Tone matches the company culture
- No buzzwords or inflation crept in
- Formatting is clean and ATS-friendly

---

## Privacy

`.gitignore` keeps generated files out of version control:
- `output/` — PDFs and DOCX files with personal details
- `score/` — scoring reports
- `base.md` — your actual resume

Keep your resume repository private.

---

## Tips

1. **Update `base.md` regularly** — keep it as your canonical, complete resume
2. **Use `base-golden.md`** for roles needing full career depth
3. **Save scoring reports** — track improvements over time
4. **Keep it honest** — the best tailoring is truthful emphasis, not fiction

---

**Built with Claude Code and a commitment to honest resume practices.**
