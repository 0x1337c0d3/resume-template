# Copilot Instructions for Resume Tailoring

## Context
This workspace contains a resume management system with:
- `base.md` - canonical, complete resume (truth source)
- `roles/` - tailored versions for specific job types
- `job-descriptions/` - target job postings

## Core Principles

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

## When Tailoring a Resume

1. **Analyze the job posting** for key signals:
   - What's the actual role (leadership vs IC)?
   - What domains matter most (cloud, appsec, GRC, etc.)?
   - What's their tech stack?
   - What maturity level are they at?

2. **Diagnose what signal is missing** from the current version

3. **Propose targeted changes** with explanations

4. **Explain why** each change exists so the pattern is reusable

## Output Preferences
- Keep Markdown structure clean for PDF/DOCX conversion
- Preserve ATS-friendly formatting (predictable headings, no weird formatting)
- Use controlled keyword deltas per role for ATS without keyword stuffing
- Maintain professional, credible tone
