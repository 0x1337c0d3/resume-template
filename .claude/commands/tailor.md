Tailor `base.md` for the job description at `$ARGUMENTS`.

Steps:
1. Read the job description from `$ARGUMENTS`
2. Read `base.md` (source of truth — never modify this file)
3. Apply the resume tailoring principles from CLAUDE.md
4. Determine the output path: `roles/<job-name>.md` (where `<job-name>` is the filename of the job description without extension)
5. Write the tailored resume to that path — clean markdown only, no code fences, start with `# Peter Johnson`
6. After writing, print a brief summary of the key changes made and why

If no argument is provided, list the available job descriptions in `job-descriptions/` and ask which one to tailor for.
