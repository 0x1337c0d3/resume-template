Score a resume against a job description.

Arguments: `$ARGUMENTS` — first path is the job description, second path (optional) is the resume file (defaults to `base.md`).

Steps:
1. Parse the arguments to get job description path and resume path (default `base.md`)
2. Read both files
3. Produce a scoring report in this exact format:

```
## Overall Score: X/100

### Score Breakdown:

**Hard Requirements Match (40 points)**
- Required skills match: X/20
- Experience level match: X/10
- Location/special requirements: X/10

**Keyword Alignment (30 points)**
- Technical keywords: X/15
- Domain/methodology keywords: X/15

**Experience Relevance (20 points)**
- Similar roles/responsibilities: X/10
- Industry/domain match: X/10

**Presentation Quality (10 points)**
- Clear, quantified achievements: X/5
- ATS-friendly format: X/5

### Strengths:
- [3-5 key strengths that match the role]

### Gaps/Weaknesses:
- [3-5 missing elements or weak areas]

### Red Flags:
- [Any critical dealbreakers or concerns, or "None"]

### Recommendation:
APPLY / TAILOR FIRST / SKIP
[Brief reasoning]

### Top Improvements (if score < 70):
- [Top 3 specific changes to improve the score]
```

4. Get the current timestamp with `date +%Y%m%d_%H%M%S`
5. Write the report to `score/<job-name>_<resume-name>_<timestamp>.md`
6. Display the Overall Score and Recommendation inline

If no arguments are provided, list available job descriptions and ask which to score against.
