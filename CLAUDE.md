# Resume Management System

## Workspace Structure

- `base.md` — canonical, complete resume (source of truth)
- `base-golden.md` — extended version with full career history
- `job-descriptions/` — target job postings (input)
- `roles/` — tailored resume versions (output)
- `score/` — scoring reports (output)
- `output/` — exported PDF/DOCX files

## Skills

- `/tailor <job-description-file>` — tailor `base.md` for a specific job posting
- `/score <job-description-file> [resume-file]` — score a resume against a job posting
- `/export [resume-file] [output-name]` — export resume to PDF and DOCX

## Core Principles for Resume Tailoring

These principles apply whenever working with resume content. Follow them strictly.

### 1. Never Invent or Inflate

- Do NOT invent experience
- Do NOT inflate titles
- Do NOT add buzzwords like "10x AI Zero Trust DevSecFinOps Ninja"
- Keep all changes credible for interviews

### 2. Gentle Tailoring Only

When tailoring a resume for a job posting:
- **Reorder** bullets to highlight relevant experience first
- **Tighten** phrasing for clarity and impact
- **Swap** summary paragraph to match role focus
- **Highlight** relevant metrics and achievements
- **Downplay** (but don't remove) less relevant domains

### 3. Selective Emphasis, Not Rewriting

For each job advert, adjust ONLY:
- Summary / headline
- First 3 bullets per role
- Skills section grouping

Keep the same truth, change the spotlight.

### 4. Example Pattern: Same Truth, Different Emphasis

**Generic:**
> Led cloud security initiatives across multiple business units

**For Head of Cloud Security:**
> Led cloud security strategy across 6 business units, standardising guardrails and SDLC controls in AWS and Azure

**For Principal AppSec:**
> Led application security initiatives across multiple business units, embedding threat modeling and CI/CD security controls into the SDLC

### 5. Analysis Process

When tailoring:
1. Analyze the job posting for key signals — role level (IC vs leadership), domains (cloud, appsec, GRC), tech stack, maturity
2. Diagnose what signal is missing from the current resume
3. Propose targeted changes with explanations
4. Explain why each change exists so the pattern is reusable

### 6. Output Preferences

- Keep Markdown structure clean for PDF/DOCX conversion
- Preserve ATS-friendly formatting (predictable headings, no unusual formatting)
- Use controlled keyword deltas per role — ATS-optimised without keyword stuffing
- Maintain professional, credible tone
