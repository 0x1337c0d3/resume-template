# AI-Powered Resume Tailoring System

A command-line workflow for tailoring your resume to specific job descriptions using GitHub Copilot CLI, with automated scoring and multi-format export.

---

## 🎯 Philosophy

**Never invent. Never inflate. Gently tailor.**

This system helps you emphasize relevant experience without fabricating credentials or adding buzzwords. Every change should be defensible in an interview.

---

## 📁 Structure

```
resume-template/
├── base.md                    # Your canonical resume (source of truth)
├── job-descriptions/          # Target job postings
├── roles/                     # Tailored versions for specific roles
├── score/                     # Automated scoring reports
├── output/                    # Generated PDFs and DOCX files
├── .github/
│   └── copilot-instructions.md  # AI tailoring guidelines
├── score-cli.sh               # Automated scoring script
├── tailor-cli.sh              # Automated tailoring script
└── export.sh                  # PDF/DOCX generation
```

---

## 🚀 Quick Start

### Prerequisites

1. **GitHub Copilot CLI** - Install from [GitHub Copilot CLI](https://githubnext.com/projects/copilot-cli)
   ```bash
   npm install -g @githubnext/github-copilot-cli
   ```

2. **Pandoc** - For Word document generation
   ```bash
   brew install pandoc  # macOS
   ```

3. **Google Chrome** - For PDF generation (uses headless mode)

### Setup

1. Clone this repository:
   ```bash
   git clone <your-repo>
   cd resume-template
   ```

2. Make scripts executable:
   ```bash
   chmod +x score-cli.sh tailor-cli.sh export.sh
   ```

3. Replace `base.md` with your actual resume

4. Add job descriptions to `job-descriptions/`

---

## 🔄 Workflow

### 1. Score Your Resume

Check how well your current resume matches a job posting:

```bash
./score-cli.sh job-descriptions/acme-senior-devops-engineer.md
```

This generates a detailed report in `score/` with:
- Overall score (0-100)
- Breakdown by category (requirements, keywords, experience, presentation)
- Strengths and gaps
- Specific improvement recommendations

**Example output:** `score/acme-senior-devops-engineer_base_20260119_143022.md`

### 2. Tailor Your Resume

Generate a tailored version for the specific role:

```bash
./tailor-cli.sh job-descriptions/acme-senior-devops-engineer.md
```

This creates: `roles/acme-senior-devops-engineer.md`

The AI will:
- Reorder bullets to highlight relevant experience
- Adjust the professional summary
- Emphasize skills matching the job description
- Keep all facts truthful and interview-defensible

### 3. Score the Tailored Version

Verify the improvements:

```bash
./score-cli.sh job-descriptions/acme-senior-devops-engineer.md roles/acme-senior-devops-engineer.md
```

You should see a significant score improvement (typically +15-25 points).

### 4. Export to PDF/DOCX

Generate application-ready files:

```bash
./export.sh roles/acme-senior-devops-engineer.md acme-devops-resume
```

This creates:
- `output/acme-devops-resume.pdf`
- `output/acme-devops-resume.docx`

---

## 🎨 Customization

### Tailoring Guidelines

Edit `.github/copilot-instructions.md` to adjust how aggressively or conservatively the AI tailors your resume. The default approach is gentle and honest.

### Scoring Criteria

The scoring system evaluates:
- **Hard Requirements (40%)** - Must-have skills, experience level, location
- **Keyword Alignment (30%)** - Technical terms, methodologies, tools
- **Experience Relevance (20%)** - Similar roles, industry fit
- **Presentation Quality (10%)** - Clarity, metrics, ATS-friendliness

---

## 📊 Example Workflow

```bash
# Step 1: Add a job description
curl https://example.com/job-posting > job-descriptions/startup-platform-engineer.md

# Step 2: Score your base resume
./score-cli.sh job-descriptions/startup-platform-engineer.md
# Output: 52/100 - Weak match, needs tailoring

# Step 3: Tailor the resume
./tailor-cli.sh job-descriptions/startup-platform-engineer.md
# Creates: roles/startup-platform-engineer.md

# Step 4: Re-score the tailored version
./score-cli.sh job-descriptions/startup-platform-engineer.md roles/startup-platform-engineer.md
# Output: 73/100 - Strong match (+21 improvement)

# Step 5: Generate final documents
./export.sh roles/startup-platform-engineer.md startup-platform-resume
# Creates: output/startup-platform-resume.pdf and .docx
```

---

## 🧪 Manual Review

**Always review AI-generated output before applying!**

The AI is a tool, not a replacement for judgment. Check that:
- All facts are accurate and defensible
- Tone matches the company culture
- No buzzwords or inflation crept in
- Formatting is clean and ATS-friendly

---

## 🔒 Privacy

This template includes `.gitignore` rules to keep generated files private:
- `output/` - PDFs and DOCX files with your personal details
- `score/` - Scoring reports
- `base.md` - Your actual resume (replace the template version)

Consider keeping your resume repository private.

---

## 🛠️ Troubleshooting

### Copilot CLI hangs
The analysis can take 30-60 seconds for large documents. Be patient!

### Chrome not found
Edit `export.sh` and update the Chrome path for your system:
```bash
# Linux
/usr/bin/google-chrome

# macOS
/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome

# Windows (WSL)
/mnt/c/Program\ Files/Google/Chrome/Application/chrome.exe
```

### Pandoc errors
Make sure pandoc is installed:
```bash
pandoc --version
```

---

## 📝 License

MIT License - feel free to fork and customize for your own resume workflow!

---

## 🤝 Contributing

Have ideas to improve the scoring algorithm or tailoring prompts? PRs welcome!

---

## ⚡ Tips

1. **Update base.md regularly** - Keep it as your canonical, complete resume
2. **Save scoring reports** - Track improvements over time
3. **A/B test tailoring** - Try different phrasings and compare scores
4. **Keep it honest** - The best tailoring is truthful emphasis, not fiction
5. **Review before sending** - AI is a copilot, not an autopilot

---

**Built with GitHub Copilot CLI and a commitment to honest resume practices.**
